import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// N-Queens — place N queens so none attacks another, and collect every
/// answer.
///
/// Presentation only; the rules live in [QueensGame].
class GameScreen extends StatefulWidget {
  /// Starting board size. Tests use this.
  final int size;

  const GameScreen({super.key, this.size = 8});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective:
      'Place N queens on an N×N board so that no two share a row, '
      'a column or a diagonal — then find all the other ways.',
  rules: [
    'Tap a square to place a queen; tap it again to take it away.',
    'Queens that attack each other turn red. Shaded squares are under '
        'attack.',
    'Each size has a fixed number of answers: 2 on a 4×4, 92 on an 8×8. '
        'Every answer you find is kept.',
  ],
  tips: [
    'One queen per row and per column — start from the top row and work '
        'down.',
    'A queen in a corner blocks a whole diagonal.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  late QueensGame _game = QueensGame(widget.size);

  /// Answers found so far, by size.
  final Map<int, Set<String>> _found = {};
  bool _showAttacked = true;
  bool _usedHint = false;
  bool _handled = false;
  String? _notice;

  @override
  void initState() {
    super.initState();
    _load();
  }

  String _listKey(int n) => 'game_86_solutions_$n';
  String _bestKey(int n) => 'game_86_bestscore_$n';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      for (final n in kQueenSizes) {
        _found[n] = {...?prefs.getStringList(_listKey(n))};
      }
    });
  }

  Future<void> _save(int n) async {
    final prefs = await SharedPreferences.getInstance();
    final list = _found[n]!.toList()..sort();
    await prefs.setStringList(_listKey(n), list);
    await prefs.setInt(_bestKey(n), list.length);
  }

  Set<String> get _foundHere => _found[_game.n] ??= {};

  void _setSize(int n) {
    if (n == _game.n) return;
    setState(() {
      _game = QueensGame(n);
      _usedHint = false;
      _handled = false;
      _notice = null;
    });
  }

  void _clear() => setState(() {
    _game.clear();
    _usedHint = false;
    _handled = false;
    _notice = null;
  });

  void _after() {
    GameFeel.tick();
    final key = _game.solutionKey;
    if (key == null) {
      _handled = false;
      return;
    }
    if (_handled) return;
    _handled = true;
    GameFeel.success();
    if (_usedHint) {
      _notice = 'Solved with a hint — not added to your collection.';
    } else if (_foundHere.add(key)) {
      _notice = null;
      _save(_game.n);
    } else {
      _notice =
          'You have found this one before. Clear the board and try '
          'another.';
    }
  }

  void _tap(int r, int c) {
    if (_game.isSolved && !_game.hasQueen(r, c)) return;
    setState(() {
      _notice = null;
      if (_game.toggle(r, c)) _after();
    });
  }

  void _hint() {
    setState(() {
      final placed = _game.hint(avoid: _foundHere);
      if (placed == null) {
        _notice = 'No answer keeps these queens — take one away.';
        return;
      }
      _usedHint = true;
      _notice = null;
      _after();
    });
  }

  String get _status {
    if (_notice != null) return _notice!;
    if (_game.isSolved) return 'No queen attacks another.';
    final wrong = _game.conflicts.length;
    if (wrong > 0) {
      return '$wrong ${wrong == 1 ? "queen is" : "queens are"} under attack.';
    }
    final left = _game.n - _game.queenCount;
    return '$left ${left == 1 ? "queen" : "queens"} left to place.';
  }

  @override
  Widget build(BuildContext context) {
    final n = _game.n;
    final found = _foundHere.length;
    final total = _game.solutionCount;
    final conflicts = _game.conflicts;
    final key = _game.solutionKey;
    final newOne = key != null && !_usedHint && _notice == null;

    return GameScaffold(
      title: 'N-Queens',
      rules: _rules,
      onRestart: _clear,
      confirmRestart: false,
      actions: [
        IconButton(
          icon: Icon(_showAttacked ? Icons.visibility : Icons.visibility_off),
          tooltip: _showAttacked
              ? 'Hide attacked squares'
              : 'Show attacked squares',
          onPressed: () => setState(() => _showAttacked = !_showAttacked),
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Queens',
            value: '${_game.queenCount}/$n',
            highlighted: true,
          ),
          ScorePill(
            label: 'Found',
            value: '$found/$total',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: newOne
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'A new answer!',
              detail: found == total
                  ? 'You have found all $total for $n×$n.'
                  : '$found of $total found for $n×$n.',
              isNewRecord: true,
              onPlayAgain: _clear,
              playAgainLabel: 'Find Another',
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Insets.md),
            child: SegmentedButton<int>(
              segments: [
                for (final s in kQueenSizes)
                  ButtonSegment(value: s, label: Text('$s')),
              ],
              selected: {n},
              onSelectionChanged: (v) => _setSize(v.first),
              showSelectedIcon: false,
            ),
          ),
          Expanded(
            child: GameBoard(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final side = min(constraints.maxWidth, constraints.maxHeight);
                  return Center(
                    child: SizedBox.square(
                      dimension: side,
                      child: Column(
                        children: [
                          for (var r = 0; r < n; r++)
                            Expanded(
                              child: Row(
                                children: [
                                  for (var c = 0; c < n; c++)
                                    Expanded(
                                      child: _Square(
                                        size: n,
                                        row: r,
                                        col: c,
                                        queen: _game.hasQueen(r, c),
                                        attacked:
                                            _showAttacked &&
                                            _game.isAttacked(r, c),
                                        wrong: conflicts.contains((r, c)),
                                        onTap: () => _tap(r, c),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _status,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: Insets.xs),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: Insets.sm,
            children: [
              OutlinedButton.icon(
                onPressed: _game.isSolved ? null : _hint,
                icon: const Icon(Icons.lightbulb_outline, size: 18),
                label: const Text('Hint'),
              ),
              OutlinedButton.icon(
                onPressed: _game.queenCount == 0 ? null : _clear,
                icon: const Icon(Icons.clear_all, size: 18),
                label: const Text('Clear'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Square extends StatelessWidget {
  /// Squares a side, for the coordinates.
  final int size;
  final int row;
  final int col;
  final bool queen;
  final bool attacked;
  final bool wrong;
  final VoidCallback onTap;

  const _Square({
    required this.size,
    required this.row,
    required this.col,
    required this.queen,
    required this.attacked,
    required this.wrong,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final light = (row + col).isEven;
    // The comic chessboard of Chess Puzzles, the same by day and night.
    final base = light ? ChessSquares.light : ChessSquares.dark;
    return Semantics(
      label:
          'Row ${row + 1} column ${col + 1}, '
          '${queen ? "queen" : "empty"}'
          '${wrong ? ", under attack" : ""}'
          '${!queen && attacked ? ", attacked" : ""}',
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: motion(context, Motion.instant),
          color: attacked ? Color.lerp(base, GameColors.ink, 0.35) : base,
          // The drawing must fill the square: a CustomPaint with no child
          // takes no height of its own in a Row, which collapsed every
          // queen's square to a line until the render check showed it.
          // The square's name in its corner, under whatever stands on it.
          child: SizedBox.expand(
            child: Stack(
              children: [
                BoardCoordinates(row: row, col: col, size: size),
                Center(
                  child: queen
                      ? Pop(
                          child: SizedBox.expand(
                            child: CustomPaint(
                              painter: _QueenPainter(
                                wrong
                                    ? GameColors.danger
                                    : context.look.colors.accent,
                              ),
                            ),
                          ),
                        )
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A queen: a crown of five points on a band.
class _QueenPainter extends CustomPainter {
  final Color color;

  const _QueenPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final path = Path()
      ..moveTo(w * 0.2, h * 0.75)
      ..lineTo(w * 0.15, h * 0.35)
      ..lineTo(w * 0.33, h * 0.55)
      ..lineTo(w * 0.5, h * 0.25)
      ..lineTo(w * 0.67, h * 0.55)
      ..lineTo(w * 0.85, h * 0.35)
      ..lineTo(w * 0.8, h * 0.75)
      ..close();
    // A crown drawn in ink: each part filled, then outlined.
    final fill = Paint()..color = color;
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = max(1.5, w * 0.045)
      ..color = GameColors.ink;
    final band = RRect.fromRectAndRadius(
      Rect.fromLTRB(w * 0.18, h * 0.76, w * 0.82, h * 0.85),
      const Radius.circular(2),
    );
    for (final x in [0.15, 0.5, 0.85]) {
      final c = Offset(w * x, h * (x == 0.5 ? 0.22 : 0.32));
      canvas.drawCircle(c, w * 0.06, fill);
      canvas.drawCircle(c, w * 0.06, line);
    }
    canvas.drawPath(path, fill);
    canvas.drawPath(path, line);
    canvas.drawRRect(band, fill);
    canvas.drawRRect(band, line);
  }

  @override
  bool shouldRepaint(_QueenPainter old) => old.color != color;
}
