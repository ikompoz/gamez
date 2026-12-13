import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Number Cross — cross out numbers until every row and column adds up,
/// with no digit twice.
///
/// Presentation only; the rules live in [NumberCrossGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests so puzzles are predictable.
  final Random? random;

  /// Starting difficulty. Tests use this.
  final Difficulty? difficulty;

  const GameScreen({super.key, this.random, this.difficulty});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective:
      'Cross out numbers so the ones left in each row and column '
      'add up to the clue beside it — with no digit twice in a row or '
      'column.',
  rules: [
    'Tap a number to cross it out; tap again to bring it back.',
    'Long-press a number to circle it as one you are sure to keep.',
    'The clue on the right is the row\'s target; the one below, the '
        'column\'s. Each puzzle has exactly one answer.',
  ],
  tips: [
    'Two equal digits in a row: at least one must go.',
    'A row whose numbers add up to its clue already keeps them all.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  late NumberCrossGame _game;
  int _best = -1;
  bool _recorded = false;
  bool _usedHint = false;
  bool _checkWork = true;

  @override
  void initState() {
    super.initState();
    _game = NumberCrossGame(
      difficulty: widget.difficulty ?? Difficulty.easy,
      random: widget.random,
    );
    _loadBest();
  }

  String get _bestKey => 'game_82_bestscore_${_game.difficulty.name}';

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _best = prefs.getInt(_bestKey) ?? -1);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey, value);
  }

  void _clear() {
    _recorded = false;
    _usedHint = false;
  }

  void _newGame() => setState(() {
    _game.deal();
    _clear();
  });

  void _restart() => setState(() {
    _game.restart();
    _clear();
  });

  void _setDifficulty(Difficulty value) {
    if (value == _game.difficulty) return;
    setState(() {
      _game.setDifficulty(value);
      _clear();
      _best = -1;
    });
    _loadBest();
  }

  void _after() {
    HapticFeedback.selectionClick();
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    HapticFeedback.mediumImpact();
    if (_usedHint) return;
    if (_best < 0 || _game.moves < _best) {
      _best = _game.moves;
      _saveBest(_best);
    }
  }

  void _tap(int r, int c) => setState(() {
    if (_game.toggleCross(r, c)) _after();
  });

  void _hold(int r, int c) => setState(() {
    if (_game.toggleCircle(r, c)) _after();
  });

  void _hint() => setState(() {
    if (_game.hint() == null) return;
    _usedHint = true;
    _after();
  });

  String get _status {
    if (_game.isSolved) return 'Every sum is met, with no repeats.';
    final conflicts = _game.conflicts.length;
    if (_checkWork && conflicts > 0) {
      return '$conflicts ${conflicts == 1 ? "number repeats" : "numbers repeat"} '
          'in a finished row or column.';
    }
    var met = 0;
    for (var i = 0; i < _game.size; i++) {
      if (_game.rowSum(i) == _game.rowTarget(i)) met++;
      if (_game.colSum(i) == _game.colTarget(i)) met++;
    }
    return '$met of ${_game.size * 2} sums met.';
  }

  @override
  Widget build(BuildContext context) {
    final n = _game.size;
    final repeats = _checkWork && !_game.isSolved
        ? _game.conflicts
        : const <(int, int)>{};

    return GameScaffold(
      title: 'Number Cross',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      actions: [
        IconButton(
          icon: Icon(_checkWork ? Icons.visibility : Icons.visibility_off),
          tooltip: _checkWork ? 'Hide repeats' : 'Show repeats',
          onPressed: () => setState(() => _checkWork = !_checkWork),
        ),
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: 'Start this puzzle again',
          onPressed: _game.moves > 0 ? _restart : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: 'Moves',
            value: _game.moves,
            highlighted: true,
          ),
          ScorePill(
            label: 'Best',
            value: _best < 0 ? '—' : '$_best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'Solved in ${_game.moves} moves',
              detail: _usedHint
                  ? 'Not recorded — you used a hint'
                  : _game.difficulty.summary,
              isNewRecord: !_usedHint && _best == _game.moves,
              onPlayAgain: _newGame,
              playAgainLabel: 'New Puzzle',
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Insets.md),
            child: SegmentedButton<Difficulty>(
              segments: [
                for (final d in Difficulty.values)
                  ButtonSegment(value: d, label: Text(d.summary)),
              ],
              selected: {_game.difficulty},
              onSelectionChanged: (v) => _setDifficulty(v.first),
              showSelectedIcon: false,
            ),
          ),
          Expanded(
            child: GameBoard(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final side = min(constraints.maxWidth, constraints.maxHeight);
                  final cell = side / (n + 1);
                  return Center(
                    child: SizedBox(
                      width: side,
                      height: side,
                      child: Column(
                        children: [
                          for (var r = 0; r < n; r++)
                            SizedBox(
                              height: cell,
                              child: Row(
                                children: [
                                  for (var c = 0; c < n; c++)
                                    SizedBox(
                                      width: cell,
                                      child: _Number(
                                        row: r,
                                        col: c,
                                        value: _game.numberAt(r, c),
                                        mark: _game.markAt(r, c),
                                        repeated: repeats.contains((r, c)),
                                        onTap: () => _tap(r, c),
                                        onHold: () => _hold(r, c),
                                      ),
                                    ),
                                  SizedBox(
                                    width: cell,
                                    child: _Clue(
                                      what: 'Row ${r + 1}',
                                      sum: _game.rowSum(r),
                                      target: _game.rowTarget(r),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          SizedBox(
                            height: cell,
                            child: Row(
                              children: [
                                for (var c = 0; c < n; c++)
                                  SizedBox(
                                    width: cell,
                                    child: _Clue(
                                      what: 'Column ${c + 1}',
                                      sum: _game.colSum(c),
                                      target: _game.colTarget(c),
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
            onPressed: _game.isSolved ? null : _hint,
            icon: const Icon(Icons.lightbulb_outline, size: 18),
            label: const Text('Hint'),
          ),
        ],
      ),
    );
  }
}

class _Number extends StatelessWidget {
  final int row;
  final int col;
  final int value;
  final Mark mark;
  final bool repeated;
  final VoidCallback onTap;
  final VoidCallback onHold;

  const _Number({
    required this.row,
    required this.col,
    required this.value,
    required this.mark,
    required this.repeated,
    required this.onTap,
    required this.onHold,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final scheme = Theme.of(context).colorScheme;
    final crossed = mark == Mark.crossed;

    return Semantics(
      label:
          'Row ${row + 1} column ${col + 1}, $value'
          '${switch (mark) {
            Mark.crossed => ", crossed out",
            Mark.circled => ", circled",
            Mark.none => "",
          }}'
          '${repeated ? ", repeats in a finished line" : ""}',
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      onLongPress: onHold,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        onLongPress: onHold,
        child: Container(
          margin: const EdgeInsets.all(1.5),
          decoration: BoxDecoration(
            color: crossed
                ? surface.cell.withValues(alpha: 0.35)
                : surface.cell,
            borderRadius: BorderRadius.circular(4),
            border: mark == Mark.circled
                ? Border.all(color: scheme.primary, width: 2.5)
                : null,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              FittedBox(
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Text(
                    '$value',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: crossed
                          ? scheme.onSurface.withValues(alpha: 0.3)
                          : repeated
                          ? GameColors.danger
                          : scheme.onSurface,
                    ),
                  ),
                ),
              ),
              if (crossed)
                FractionallySizedBox(
                  widthFactor: 0.7,
                  heightFactor: 0.7,
                  child: CustomPaint(painter: _CrossPainter(scheme.onSurface)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CrossPainter extends CustomPainter {
  final Color color;

  const _CrossPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.55)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    canvas
      ..drawLine(Offset.zero, Offset(size.width, size.height), paint)
      ..drawLine(Offset(size.width, 0), Offset(0, size.height), paint);
  }

  @override
  bool shouldRepaint(_CrossPainter old) => old.color != color;
}

class _Clue extends StatelessWidget {
  final String what;
  final int sum;
  final int target;

  const _Clue({required this.what, required this.sum, required this.target});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = sum == target
        ? const Color(0xFF66BB6A)
        : sum < target
        ? GameColors.danger
        : scheme.onSurface.withValues(alpha: 0.8);
    return Semantics(
      label: '$what, target $target, now $sum',
      excludeSemantics: true,
      child: Center(
        child: FittedBox(
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$target',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
                ),
                Text(
                  '$sum',
                  style: TextStyle(
                    fontSize: 11,
                    color: scheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
