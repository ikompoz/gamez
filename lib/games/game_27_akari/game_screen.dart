import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Akari (Light Up) — place bulbs so the whole board is lit.
///
/// Presentation only; the rules live in [AkariGame].
class GameScreen extends StatefulWidget {
  /// Seeded deal, injected by tests so a board is reproducible.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective:
      'Light every white square without any two bulbs shining on each other.',
  rules: [
    'Tap a white square to cycle: empty → bulb → cross → empty.',
    'A bulb lights its own square and shines along the row and column '
        'until a wall stops it.',
    'No bulb may shine on another bulb.',
    'A numbered wall must touch exactly that many bulbs.',
  ],
  tips: [
    'A 0 rules out all four squares beside it — cross them straight away.',
    'A 4 fills all four; a 3 in a corner is nearly as forced.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_27_bestscore';

  late AkariGame _game;
  AkariLevel _level = AkariLevel.easy;

  /// Boards completed, persisted across sessions.
  int _solvedCount = 0;

  /// Counted once per board, so replaying does not inflate the total.
  bool _counted = false;

  @override
  void initState() {
    super.initState();
    _game = AkariGame(level: _level, random: widget.random);
    _loadBest();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _solvedCount = prefs.getInt(_bestScoreKey) ?? 0);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _newGame([AkariLevel? level]) {
    setState(() {
      if (level != null && level != _level) {
        _level = level;
        _game = AkariGame(level: _level, random: widget.random);
      } else {
        _game.newGame();
      }
      _counted = false;
    });
  }

  void _onTap(Cell cell) {
    if (!_game.cycle(cell)) return;

    GameFeel.tick();
    setState(_recordIfSolved);
  }

  void _onHint() {
    if (!_game.applyHint()) return;

    GameFeel.tap();
    setState(_recordIfSolved);
  }

  void _recordIfSolved() {
    if (!_game.isSolved || _counted) return;

    _counted = true;
    GameFeel.success();
    _solvedCount++;
    _saveBest(_solvedCount);
  }

  /// What is still wrong, ordered by what a player can act on soonest.
  String get _status {
    final violations = _game.violations();
    if (violations.isEmpty) return 'Solved';

    if (violations.contains(AkariViolation.bulbsSeeEachOther)) {
      return 'Two bulbs are shining on each other.';
    }
    if (violations.contains(AkariViolation.wrongClue)) {
      return 'A numbered wall has the wrong bulb count.';
    }
    return '${_game.darkCells.length} squares still dark.';
  }

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Akari',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.bulbCount > 0 && !_game.isSolved,
      actions: [
        PopupMenuButton<AkariLevel>(
          icon: const Icon(Icons.tune),
          tooltip: 'Board size',
          initialValue: _level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in AkariLevel.values)
              PopupMenuItem(
                value: level,
                child: Text('${level.label} · ${level.size}×${level.size}'),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: 'Place one bulb',
          onPressed: _game.isSolved ? null : _onHint,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Bulbs',
            value: '${_game.bulbCount}',
            highlighted: true,
          ),
          ScorePill(label: 'Dark', value: '${_game.darkCells.length}'),
          ScorePill(
            label: 'Solved',
            value: '$_solvedCount',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'Every square is lit',
              onPlayAgain: _newGame,
              playAgainLabel: 'New Board',
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.sm),
        child: _Grid(game: _game, onTap: _onTap),
      ),
      footer: Text(
        _status,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}

/// The Akari grid.
class _Grid extends StatelessWidget {
  final AkariGame game;
  final ValueChanged<Cell> onTap;

  const _Grid({required this.game, required this.onTap});

  @override
  Widget build(BuildContext context) {
    // Computed once per build rather than per square: lighting sweeps every
    // bulb, so doing it n² times over would be wasteful.
    final lit = game.litCells;

    return AspectRatio(
      aspectRatio: 1,
      child: Column(
        children: [
          for (var row = 0; row < game.size; row++)
            Expanded(
              child: Row(
                children: [
                  for (var col = 0; col < game.size; col++)
                    Expanded(
                      child: _Square(
                        game: game,
                        cell: (row, col),
                        isLit: lit.contains((row, col)),
                        onTap: onTap,
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// A single square: wall, numbered wall, or white.
class _Square extends StatelessWidget {
  final AkariGame game;
  final Cell cell;
  final bool isLit;
  final ValueChanged<Cell> onTap;

  const _Square({
    required this.game,
    required this.cell,
    required this.isLit,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final surface = GameSurface.of(context);

    if (game.isWall(cell)) {
      final clue = game.clueAt(cell);
      final satisfied = clue != null && game.isClueSatisfied(cell);
      final broken = clue != null && game.isConflictAt(cell);

      return Semantics(
        label: _describeWall(clue),
        excludeSemantics: true,
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: surface.block,
              borderRadius: BorderRadius.circular(Corners.sm),
            ),
            child: clue == null
                ? null
                : Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Text(
                          '$clue',
                          style: AppTypography.numeric(
                            size: 18,
                            weight: FontWeight.w900,
                            // Green once met, red once overshot, so progress
                            // reads straight off the walls.
                            color: broken
                                ? GameColors.danger
                                : satisfied
                                ? GameColors.successLight
                                : surface.onBlock,
                          ),
                        ),
                      ),
                    ),
                  ),
          ),
        ),
      );
    }

    final mark = game.markAt(cell);
    final isConflict = game.isConflictAt(cell);

    return Semantics(
      label: _describeWhite(mark: mark, isConflict: isConflict),
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => onTap(cell),
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: AnimatedContainer(
            duration: motion(context, Motion.quick),
            curve: Motion.standard,
            decoration: BoxDecoration(
              // Lit squares glow warm and dark ones stay plain, which is
              // the whole feedback loop of the game.
              color: isLit
                  ? Color.alphaBlend(
                      const Color(0xFFFFD60A).withValues(alpha: 0.55),
                      surface.cell,
                    )
                  : surface.cell,
              borderRadius: BorderRadius.circular(Corners.sm),
              border: Border.all(
                color: isConflict ? GameColors.danger : surface.gridLine,
                width: isConflict ? 3 : 0.75,
              ),
            ),
            child: Center(
              child: switch (mark) {
                CellMark.bulb => FractionallySizedBox(
                  widthFactor: 0.66,
                  heightFactor: 0.66,
                  child: FittedBox(
                    child: Icon(
                      Icons.lightbulb,
                      color: isConflict
                          ? GameColors.danger
                          : ComicInk.of(context).line,
                      shadows: const [
                        Shadow(color: Color(0xFFFFD60A), offset: Offset(1, 1)),
                      ],
                    ),
                  ),
                ),
                CellMark.cross => FractionallySizedBox(
                  widthFactor: 0.4,
                  heightFactor: 0.4,
                  child: FittedBox(
                    child: Icon(
                      Icons.close,
                      color: scheme.onSurfaceVariant.withValues(alpha: 0.55),
                    ),
                  ),
                ),
                CellMark.none => null,
              },
            ),
          ),
        ),
      ),
    );
  }

  String _describeWall(int? clue) {
    final (row, col) = cell;
    final position = 'Row ${row + 1}, column ${col + 1}';
    return clue == null ? '$position, wall' : '$position, wall needing $clue';
  }

  String _describeWhite({required CellMark mark, required bool isConflict}) {
    final (row, col) = cell;
    final state = switch (mark) {
      CellMark.none => isLit ? 'lit' : 'dark',
      CellMark.bulb => 'bulb',
      CellMark.cross => 'crossed',
    };

    return 'Row ${row + 1}, column ${col + 1}, $state'
        '${isConflict ? ', conflict' : ''}';
  }
}
