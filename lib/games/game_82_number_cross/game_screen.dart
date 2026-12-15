import 'dart:math';

import 'package:flutter/material.dart';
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

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g82Objective,
  rules: [l.g82Rule1, l.g82Rule2, l.g82Rule3],
  tips: [l.g82Tip1, l.g82Tip2],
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
    GameFeel.tick();
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    GameFeel.success();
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

  String _status(AppLocalizations l) {
    if (_game.isSolved) return l.g82AllMet;
    final conflicts = _game.conflicts.length;
    if (_checkWork && conflicts > 0) {
      return l.g82Repeats(conflicts);
    }
    var met = 0;
    for (var i = 0; i < _game.size; i++) {
      if (_game.rowSum(i) == _game.rowTarget(i)) met++;
      if (_game.colSum(i) == _game.colTarget(i)) met++;
    }
    return l.g82SumsMet(met, _game.size * 2);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final n = _game.size;
    final repeats = _checkWork && !_game.isSolved
        ? _game.conflicts
        : const <(int, int)>{};

    return GameScaffold(
      title: l.game82Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      actions: [
        IconButton(
          icon: Icon(_checkWork ? Icons.visibility : Icons.visibility_off),
          tooltip: _checkWork ? l.g82HideRepeats : l.g82ShowRepeats,
          onPressed: () => setState(() => _checkWork = !_checkWork),
        ),
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: l.commonRestartPuzzle,
          onPressed: _game.moves > 0 ? _restart : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.commonMoves,
            value: _game.moves,
            highlighted: true,
          ),
          ScorePill(
            label: l.commonBest,
            value: _best < 0 ? '—' : '$_best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.commonSolvedInMoves(_game.moves),
              detail: _usedHint
                  ? l.commonNotRecordedHint
                  : _game.difficulty.summary,
              isNewRecord: !_usedHint && _best == _game.moves,
              onPlayAgain: _newGame,
              playAgainLabel: l.commonNewPuzzle,
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Insets.md),
            child: SegmentedButton<Difficulty>(
              segments: [
                for (final d in Difficulty.values)
                  ButtonSegment(
                    value: d,
                    label: Text(
                      d.summary,
                      textDirection: context.languageDirection,
                    ),
                  ),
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
                                      what: l.commonRowNumber(r + 1),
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
                                      what: l.commonColumn(c + 1),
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
            _status(l),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
            textDirection: context.languageDirection,
          ),
          const SizedBox(height: Insets.xs),
          OutlinedButton.icon(
            onPressed: _game.isSolved ? null : _hint,
            icon: const Icon(Icons.lightbulb_outline, size: 18),
            label: Text(l.commonHint, textDirection: context.languageDirection),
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

    final l = context.l10n;
    return Semantics(
      label: joinStates(l, [
        l.commonCellAt(row + 1, col + 1),
        '$value',
        if (mark == Mark.crossed) l.g82CrossedOut,
        if (mark == Mark.circled) l.g82Circled,
        if (repeated) l.g82RepeatsLine,
      ]),
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      onLongPress: onHold,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        onLongPress: onHold,
        child: AnimatedContainer(
          duration: motion(context, Motion.quick),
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
      label: context.l10n.g82Clue(what, target, sum),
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
