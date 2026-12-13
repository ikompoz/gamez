import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Shakashaka — place triangles so every white area is a rectangle.
///
/// Presentation only; the rules live in [ShakashakaGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests so a puzzle is generated predictably.
  final Random? random;

  /// Starting difficulty. Tests use this to skip the picker.
  final Difficulty? difficulty;

  const GameScreen({super.key, this.random, this.difficulty});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Place black triangles in the white cells so that every white '
      'area left over is a rectangle — upright, or tilted 45°.',
  rules: [
    'A triangle fills half a cell, cut corner to corner. At most one per '
        'cell.',
    'A number on a black wall counts the triangles in the cells directly '
        'beside it.',
    'Tap near a corner of a cell to put a triangle in that corner; tap '
        'the same corner again to remove it.',
    'Tap the middle of a cell to dot it, a note to yourself that no '
        'triangle goes there.',
  ],
  tips: [
    'A 0 means every cell beside it stays fully white.',
    'Tilted rectangles are built from triangles all the way round their '
        'rim — four make the smallest diamond.',
    'A white corner can never be pointed: if an area would end in a 45° '
        'wedge, something is wrong nearby.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  late ShakashakaGame _game;

  /// Fewest moves used to solve at this size. -1 means none yet.
  int _best = -1;
  bool _recorded = false;
  bool _usedHint = false;

  /// Whether mistakes should be marked.
  bool _checkWork = true;

  @override
  void initState() {
    super.initState();
    _game = ShakashakaGame(
      difficulty: widget.difficulty ?? Difficulty.easy,
      random: widget.random,
    );
    _loadBest();
  }

  /// Best moves are kept per size — a 10×10 has nearly three times the
  /// cells of a 6×6, so one number would only ever record the smallest.
  String get _bestKey => 'game_67_bestscore_${_game.difficulty.name}';

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _best = prefs.getInt(_bestKey) ?? -1);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey, value);
  }

  void _newGame() {
    setState(() {
      _game.newGame();
      _recorded = false;
      _usedHint = false;
    });
  }

  void _setDifficulty(Difficulty value) {
    if (value == _game.difficulty) return;
    setState(() {
      _game.setDifficulty(value);
      _recorded = false;
      _usedHint = false;
      _best = -1;
    });
    _loadBest();
  }

  void _reset() {
    setState(() {
      _game.reset();
      _recorded = false;
      _usedHint = false;
    });
  }

  void _place(int row, int col, int state) {
    if (_game.isSolved) return;
    setState(() {
      if (_game.toggle(row, col, state)) HapticFeedback.selectionClick();
      _recordIfSolved();
    });
  }

  void _cycle(int row, int col) {
    if (_game.isSolved) return;
    setState(() {
      if (_game.cycle(row, col)) HapticFeedback.selectionClick();
      _recordIfSolved();
    });
  }

  void _hint() {
    setState(() {
      if (_game.revealCell() == null) return;
      _usedHint = true;
      HapticFeedback.mediumImpact();
      _recordIfSolved();
    });
  }

  void _recordIfSolved() {
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    HapticFeedback.mediumImpact();

    if (_usedHint) return;
    if (_best < 0 || _game.moves < _best) {
      _best = _game.moves;
      _saveBest(_best);
    }
  }

  String get _status {
    if (_game.isSolved) return 'Every white area is a rectangle.';

    if (_checkWork) {
      final broken = _game.brokenClues.length;
      if (broken > 0) {
        return '$broken ${broken == 1 ? "number cannot" : "numbers cannot"} '
            'be met now.';
      }
      if (_game.badPoints.isNotEmpty) {
        return 'A white area can no longer be a rectangle.';
      }
    }

    final placed = _game.triangleCount;
    if (placed == 0) return 'Tap a corner of a cell to place a triangle.';
    return '$placed ${placed == 1 ? "triangle" : "triangles"} placed.';
  }

  @override
  Widget build(BuildContext context) {
    final showMistakes = _checkWork && !_game.isSolved;

    return GameScaffold(
      title: 'Shakashaka',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      actions: [
        IconButton(
          icon: Icon(_checkWork ? Icons.visibility : Icons.visibility_off),
          tooltip: _checkWork ? 'Hide mistakes' : 'Show mistakes',
          onPressed: () => setState(() => _checkWork = !_checkWork),
        ),
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: 'Clear my triangles',
          onPressed: _game.moves > 0 ? _reset : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: 'Triangles',
            value: _game.triangleCount,
            highlighted: true,
          ),
          ScorePill.number(label: 'Moves', value: _game.moves),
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
          _DifficultyPicker(
            selected: _game.difficulty,
            onChanged: _setDifficulty,
          ),
          Expanded(
            child: _Board(
              game: _game,
              showMistakes: showMistakes,
              onPlace: _place,
              onCycle: _cycle,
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
            label: const Text('Reveal a cell'),
          ),
        ],
      ),
    );
  }
}

class _DifficultyPicker extends StatelessWidget {
  final Difficulty selected;
  final ValueChanged<Difficulty> onChanged;

  const _DifficultyPicker({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Insets.md),
      child: SegmentedButton<Difficulty>(
        segments: [
          for (final difficulty in Difficulty.values)
            ButtonSegment(value: difficulty, label: Text(difficulty.summary)),
        ],
        selected: {selected},
        onSelectionChanged: (values) => onChanged(values.first),
        showSelectedIcon: false,
      ),
    );
  }
}

class _Board extends StatelessWidget {
  final ShakashakaGame game;
  final bool showMistakes;
  final void Function(int row, int col, int state) onPlace;
  final void Function(int row, int col) onCycle;

  const _Board({
    required this.game,
    required this.showMistakes,
    required this.onPlace,
    required this.onCycle,
  });

  @override
  Widget build(BuildContext context) {
    final mistakes = showMistakes ? game.mistakes : const <(int, int)>{};
    final broken = showMistakes ? game.brokenClues : const <(int, int)>{};
    final satisfied = game.satisfiedClues;

    return GameBoard(
      innerPadding: const EdgeInsets.all(Insets.sm),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final step = min(
            constraints.maxWidth / game.size,
            constraints.maxHeight / game.size,
          );
          return Center(
            child: SizedBox(
              width: step * game.size,
              height: step * game.size,
              child: Column(
                children: [
                  for (var r = 0; r < game.size; r++)
                    Row(
                      children: [
                        for (var c = 0; c < game.size; c++)
                          SizedBox(
                            width: step,
                            height: step,
                            child: game.isWall(r, c)
                                ? _Wall(
                                    row: r,
                                    col: c,
                                    clue: game.clueAt(r, c),
                                    broken: broken.contains((r, c)),
                                    satisfied: satisfied.contains((r, c)),
                                  )
                                : _Cell(
                                    row: r,
                                    col: c,
                                    state: game.stateAt(r, c),
                                    wrong: mistakes.contains((r, c)),
                                    onPlace: (state) => onPlace(r, c, state),
                                    onCycle: () => onCycle(r, c),
                                  ),
                          ),
                      ],
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// A black wall, perhaps numbered.
class _Wall extends StatelessWidget {
  final int row;
  final int col;
  final int clue;
  final bool broken;
  final bool satisfied;

  const _Wall({
    required this.row,
    required this.col,
    required this.clue,
    required this.broken,
    required this.satisfied,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final Color numberColor = broken
        ? GameColors.danger
        : satisfied
            ? scheme.primary
            : Colors.white;

    return Semantics(
      label: 'Row ${row + 1} column ${col + 1}, wall'
          '${clue == kNoClue ? "" : " numbered $clue"}'
          '${broken ? ", cannot be met" : ""}'
          '${satisfied && clue != kNoClue ? ", satisfied" : ""}',
      excludeSemantics: true,
      child: Container(
        margin: const EdgeInsets.all(0.5),
        color: const Color(0xFF0B0B0F),
        alignment: Alignment.center,
        child: clue == kNoClue
            ? null
            : FittedBox(
                fit: BoxFit.scaleDown,
                child: Padding(
                  padding: const EdgeInsets.all(2),
                  child: Text(
                    '$clue',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: numberColor,
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}

/// A white cell: empty, dotted, or holding a triangle.
///
/// Where the tap lands decides what it does: the middle fifth dots the
/// cell, anywhere else places the triangle for the nearest corner.
class _Cell extends StatelessWidget {
  final int row;
  final int col;
  final int state;
  final bool wrong;
  final ValueChanged<int> onPlace;
  final VoidCallback onCycle;

  const _Cell({
    required this.row,
    required this.col,
    required this.state,
    required this.wrong,
    required this.onPlace,
    required this.onCycle,
  });

  static String describe(int state) => switch (state) {
        kTriNE => 'triangle in the north-east corner',
        kTriSE => 'triangle in the south-east corner',
        kTriSW => 'triangle in the south-west corner',
        kTriNW => 'triangle in the north-west corner',
        kDot => 'dotted',
        _ => 'empty',
      };

  /// The state a tap at [local] in a cell of [size] asks for.
  static int stateForTap(Offset local, Size size) {
    final dx = local.dx / size.width - 0.5;
    final dy = local.dy / size.height - 0.5;
    if (dx.abs() < 0.2 && dy.abs() < 0.2) return kDot;
    if (dy < 0) return dx < 0 ? kTriNW : kTriNE;
    return dx < 0 ? kTriSW : kTriSE;
  }

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final scheme = Theme.of(context).colorScheme;

    return Semantics(
      label: 'Row ${row + 1} column ${col + 1}, ${describe(state)}'
          '${wrong ? ", breaks a rectangle" : ""}',
      button: true,
      excludeSemantics: true,
      onTap: onCycle,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = constraints.biggest;
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapUp: (details) =>
                onPlace(stateForTap(details.localPosition, size)),
            child: Container(
              margin: const EdgeInsets.all(0.5),
              decoration: BoxDecoration(
                color: surface.cell,
                border: Border.all(
                  color: wrong
                      ? GameColors.danger
                      : surface.gridLine.withValues(alpha: 0.6),
                  width: wrong ? 2 : 0.5,
                ),
              ),
              child: CustomPaint(
                painter: _TrianglePainter(
                  state: state,
                  fill: wrong
                      ? GameColors.danger.withValues(alpha: 0.85)
                      : const Color(0xFF0B0B0F),
                  dot: scheme.onSurface.withValues(alpha: 0.4),
                ),
                size: Size.infinite,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _TrianglePainter extends CustomPainter {
  final int state;
  final Color fill;
  final Color dot;

  const _TrianglePainter({
    required this.state,
    required this.fill,
    required this.dot,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    if (state == kDot) {
      canvas.drawCircle(
        Offset(w / 2, h / 2),
        max(2.0, w * 0.06),
        Paint()..color = dot,
      );
      return;
    }

    final corners = switch (state) {
      kTriNE => [Offset(0, 0), Offset(w, 0), Offset(w, h)],
      kTriSE => [Offset(w, 0), Offset(w, h), Offset(0, h)],
      kTriSW => [Offset(0, 0), Offset(w, h), Offset(0, h)],
      kTriNW => [Offset(0, 0), Offset(w, 0), Offset(0, h)],
      _ => null,
    };
    if (corners == null) return;

    final path = Path()..addPolygon(corners, true);
    canvas.drawPath(path, Paint()..color = fill);
  }

  @override
  bool shouldRepaint(_TrianglePainter old) =>
      old.state != state || old.fill != fill || old.dot != dot;
}
