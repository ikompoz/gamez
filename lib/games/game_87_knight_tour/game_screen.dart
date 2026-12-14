import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Knight's Tour — land a knight on every square exactly once.
///
/// Presentation only; the rules live in [KnightTour].
class GameScreen extends StatefulWidget {
  /// Starting board size. Tests use this.
  final int size;

  const GameScreen({super.key, this.size = 5});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective:
      'Move the knight so it lands on every square of the board '
      'exactly once.',
  rules: [
    'Tap a square to put the knight there to start. On a 5×5 only the '
        'marked squares can begin a tour.',
    'Then tap a highlighted square: a knight moves two squares one way '
        'and one square the other.',
    'Undo takes back a move. A number shows when each square was visited.',
  ],
  tips: [
    'Visit squares with few ways out first — corners and edges.',
    'Always moving to the square with the fewest onward moves almost '
        'always finds a tour.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  late KnightTour _tour = KnightTour(widget.size);
  final Map<int, int> _bests = {};
  bool _recorded = false;
  bool _usedHint = false;
  String? _notice;

  @override
  void initState() {
    super.initState();
    _loadBests();
  }

  String _bestKey(int n) => 'game_87_bestscore_$n';

  Future<void> _loadBests() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      for (final n in kTourSizes) {
        final v = prefs.getInt(_bestKey(n));
        if (v != null) _bests[n] = v;
      }
    });
  }

  Future<void> _saveBest(int n, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey(n), value);
  }

  void _setSize(int n) {
    if (n == _tour.n) return;
    setState(() {
      _tour = KnightTour(n);
      _clear();
    });
  }

  void _clear() {
    _recorded = false;
    _usedHint = false;
    _notice = null;
  }

  void _reset() => setState(() {
    _tour.reset();
    _clear();
  });

  void _undo() => setState(() {
    _tour.undo();
    _recorded = false;
    _notice = null;
  });

  /// Records the furthest the knight got, once the tour ends.
  void _after() {
    GameFeel.tick();
    if (!(_tour.isComplete || _tour.isStuck) || _recorded) return;
    _recorded = true;
    GameFeel.success();
    if (_usedHint) return;
    final best = _bests[_tour.n] ?? 0;
    if (_tour.visited > best) {
      _bests[_tour.n] = _tour.visited;
      _saveBest(_tour.n, _tour.visited);
    }
  }

  void _tap(int r, int c) {
    if (_tour.isComplete) return;
    setState(() {
      _notice = null;
      if (!_tour.started) {
        if (_tour.start(r, c)) {
          _after();
        } else {
          _notice = 'No tour can start there — pick a marked square.';
          GameFeel.tap();
        }
        return;
      }
      if (_tour.move(r, c)) {
        _after();
      } else {
        _notice =
            'A knight moves two squares one way and one the other, '
            'to a square not yet visited.';
        GameFeel.tap();
      }
    });
  }

  void _hint() {
    setState(() {
      if (!_tour.started) {
        _notice = 'Tap a marked square to start.';
        return;
      }
      if (_tour.hint() == null) {
        _notice = _tour.lastSearchExhausted
            ? 'No tour found quickly from here — try undoing.'
            : 'No tour can be finished from here — undo some moves.';
        return;
      }
      _usedHint = true;
      _notice = null;
      _after();
    });
  }

  String get _status {
    if (_tour.isComplete) return 'Every square visited!';
    if (_notice != null) return _notice!;
    if (!_tour.started) return 'Tap a square to place the knight.';
    if (_tour.isStuck) {
      return 'No moves left after ${_tour.visited} squares — undo to try '
          'another way.';
    }
    return '${_tour.n * _tour.n - _tour.visited} squares left.';
  }

  @override
  Widget build(BuildContext context) {
    final n = _tour.n;
    final best = _bests[n];
    final reach = _tour.reachable.toSet();
    final over = _tour.isComplete || _tour.isStuck;

    return GameScaffold(
      title: "Knight's Tour",
      rules: _rules,
      onRestart: _reset,
      confirmRestart: _tour.visited > 1 && !over,
      actions: [
        IconButton(
          icon: const Icon(Icons.undo),
          tooltip: 'Undo',
          onPressed: _tour.started && !_tour.isComplete ? _undo : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Visited',
            value: '${_tour.visited}/${n * n}',
            highlighted: true,
          ),
          ScorePill(
            label: 'Best',
            value: best == null ? '—' : '$best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: over
          ? WinBanner(
              outcome: _tour.isComplete ? GameOutcome.won : GameOutcome.lost,
              message: _tour.isComplete
                  ? 'A full tour!'
                  : 'Stuck after ${_tour.visited} squares',
              detail: _usedHint
                  ? 'Not recorded — you used a hint'
                  : _tour.isComplete
                  ? 'All ${n * n} squares, each once.'
                  : 'Undo to find another way.',
              isNewRecord: !_usedHint && best == _tour.visited,
              onPlayAgain: _reset,
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Insets.md),
            child: SegmentedButton<int>(
              segments: [
                for (final s in kTourSizes)
                  ButtonSegment(value: s, label: Text('$s×$s')),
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
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  for (var c = 0; c < n; c++)
                                    Expanded(
                                      child: _Square(
                                        size: n,
                                        row: r,
                                        col: c,
                                        order: _tour.orderOf(r, c),
                                        knight: _tour.knight == (r, c),
                                        reachable: reach.contains((r, c)),
                                        startable:
                                            !_tour.started &&
                                            _tour.canStartOn(r, c),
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
          OutlinedButton.icon(
            onPressed: over ? null : _hint,
            icon: const Icon(Icons.lightbulb_outline, size: 18),
            label: const Text('Hint'),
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
  final int order;
  final bool knight;
  final bool reachable;
  final bool startable;
  final VoidCallback onTap;

  const _Square({
    required this.size,
    required this.row,
    required this.col,
    required this.order,
    required this.knight,
    required this.reachable,
    required this.startable,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final light = (row + col).isEven;
    // The comic chessboard of Chess Puzzles; the trail is comic blue and
    // the squares the knight can reach glow green.
    final base = light ? ChessSquares.light : ChessSquares.dark;
    final visited = order > 0;
    final color = visited && !knight
        ? Color.lerp(base, GameColors.info, 0.45)!
        : reachable
        ? Color.lerp(base, GameColors.success, 0.6)!
        : base;

    return Semantics(
      label:
          'Row ${row + 1} column ${col + 1}, '
          '${knight
              ? "knight, move $order"
              : visited
              ? "visited on move $order"
              : "not visited"}'
          '${reachable ? ", knight can jump here" : ""}'
          '${startable ? ", a tour can start here" : ""}',
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: motion(context, Motion.quick),
          color: color,
          alignment: Alignment.center,
          // The square's name in its corner, under whatever stands on it.
          child: SizedBox.expand(
            child: Stack(
              children: [
                BoardCoordinates(row: row, col: col, size: size),
                Center(
                  child: knight
                      ? Pop(
                          child: SizedBox.expand(
                            child: CustomPaint(
                              painter: _KnightPainter(
                                context.look.colors.accent,
                              ),
                            ),
                          ),
                        )
                      : visited
                      ? FittedBox(
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: Text(
                              '$order',
                              style: AppTypography.numeric(
                                size: 20,
                                weight: FontWeight.w900,
                                color: GameColors.ink,
                              ),
                            ),
                          ),
                        )
                      : startable
                      ? Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: GameColors.ink.withValues(alpha: 0.45),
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

/// A knight: a horse's head in profile.
class _KnightPainter extends CustomPainter {
  final Color color;

  const _KnightPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final path = Path()
      ..moveTo(w * 0.28, h * 0.85)
      ..lineTo(w * 0.72, h * 0.85)
      ..lineTo(w * 0.68, h * 0.55)
      ..quadraticBezierTo(w * 0.72, h * 0.25, w * 0.45, h * 0.15)
      ..lineTo(w * 0.4, h * 0.22)
      ..quadraticBezierTo(w * 0.25, h * 0.32, w * 0.22, h * 0.48)
      ..lineTo(w * 0.3, h * 0.55)
      ..lineTo(w * 0.45, h * 0.45)
      ..lineTo(w * 0.36, h * 0.68)
      ..close();
    // Filled, outlined in ink, with an ink eye.
    canvas.drawPath(path, Paint()..color = color);
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = w * 0.045
        ..color = GameColors.ink,
    );
    canvas.drawCircle(
      Offset(w * 0.5, h * 0.3),
      w * 0.04,
      Paint()..color = GameColors.ink,
    );
  }

  @override
  bool shouldRepaint(_KnightPainter old) => old.color != color;
}
