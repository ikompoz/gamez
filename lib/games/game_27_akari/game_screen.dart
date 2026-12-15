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

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g27Objective,
  rules: [l.g27Rule1, l.g27Rule2, l.g27Rule3, l.g27Rule4],
  tips: [l.g27Tip1, l.g27Tip2],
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
  String _status(AppLocalizations l) {
    final violations = _game.violations();
    if (violations.isEmpty) return l.commonSolved;

    if (violations.contains(AkariViolation.bulbsSeeEachOther)) {
      return l.g27SeeEachOther;
    }
    if (violations.contains(AkariViolation.wrongClue)) {
      return l.g27WrongClue;
    }
    return l.g27Dark(_game.darkCells.length);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return GameScaffold(
      title: l.game27Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.bulbCount > 0 && !_game.isSolved,
      actions: [
        PopupMenuButton<AkariLevel>(
          icon: const Icon(Icons.tune),
          tooltip: l.commonBoardSize,
          initialValue: _level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in AkariLevel.values)
              PopupMenuItem(
                value: level,
                child: Text(
                  l.commonLevelWithSize(
                    levelName(l, level),
                    level.size,
                    level.size,
                  ),
                  textDirection: context.languageDirection,
                ),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: l.g27PlaceOne,
          onPressed: _game.isSolved ? null : _onHint,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.g27Bulbs,
            value: '${_game.bulbCount}',
            highlighted: true,
          ),
          ScorePill(label: l.g27DarkPill, value: '${_game.darkCells.length}'),
          ScorePill(
            label: l.commonSolved,
            value: '$_solvedCount',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.g27Won,
              onPlayAgain: _newGame,
              playAgainLabel: l.commonNewBoard,
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.sm),
        child: _Grid(game: _game, onTap: _onTap),
      ),
      footer: Text(
        _status(l),
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
        textDirection: context.languageDirection,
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
        label: _describeWall(context.l10n, clue),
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
      label: _describeWhite(context.l10n, mark: mark, isConflict: isConflict),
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

  String _describeWall(AppLocalizations l, int? clue) {
    final (row, col) = cell;
    return l.commonCellState(
      l.commonCellAt(row + 1, col + 1),
      clue == null ? l.commonWall : l.g27WallNeeding(clue),
    );
  }

  String _describeWhite(
    AppLocalizations l, {
    required CellMark mark,
    required bool isConflict,
  }) {
    final (row, col) = cell;
    final state = switch (mark) {
      CellMark.none => isLit ? l.g27Lit : l.g27DarkState,
      CellMark.bulb => l.g27Bulb,
      CellMark.cross => l.commonCrossed,
    };

    return l.commonCellState(
      l.commonCellAt(row + 1, col + 1),
      isConflict ? '$state, ${l.commonConflict}' : state,
    );
  }
}
