import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Nurikabe — divide the grid into a sea and numbered islands.
///
/// Presentation only; the rules live in [NurikabeGame].
class GameScreen extends StatefulWidget {
  /// Seeded deal, injected by tests so a board is reproducible.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g25Objective,
  rules: [l.g25Rule1, l.g25Rule2, l.g25Rule3, l.g25Rule4],
  tips: [l.g25Tip1, l.g25Tip2],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_25_bestscore';

  late NurikabeGame _game;
  NurikabeLevel _level = NurikabeLevel.easy;

  /// Boards completed, persisted across sessions.
  int _solvedCount = 0;

  /// Counted once per board, so replaying does not inflate the total.
  bool _counted = false;

  @override
  void initState() {
    super.initState();
    _game = NurikabeGame(level: _level, random: widget.random);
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

  void _newGame([NurikabeLevel? level]) {
    setState(() {
      if (level != null && level != _level) {
        _level = level;
        _game = NurikabeGame(level: _level, random: widget.random);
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

  /// What is still wrong, or an invitation when nothing is decided yet.
  String _status(AppLocalizations l) {
    final violations = _game.violations();
    if (violations.isEmpty) return l.commonSolved;

    // Ordered by what a player can act on soonest.
    if (violations.contains(NurikabeViolation.seaPool)) {
      return l.g25Pool;
    }
    if (violations.contains(NurikabeViolation.seaSplit)) {
      return l.g25SeaSplit;
    }
    if (violations.contains(NurikabeViolation.badIsland)) {
      return l.g25BadIsland;
    }
    return l.g25Undecided(_game.unknownCount);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return GameScaffold(
      title: l.game25Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.seaCells.isNotEmpty && !_game.isSolved,
      actions: [
        PopupMenuButton<NurikabeLevel>(
          icon: const Icon(Icons.tune),
          tooltip: l.commonBoardSize,
          initialValue: _level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in NurikabeLevel.values)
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
          tooltip: l.g25PaintOne,
          onPressed: _game.isSolved ? null : _onHint,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.g25Sea,
            value: '${_game.seaCells.length}/${_game.requiredSea}',
            highlighted: true,
          ),
          ScorePill(label: l.g25Left, value: '${_game.unknownCount}'),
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
              message: l.g25Won,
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

/// The Nurikabe grid.
class _Grid extends StatelessWidget {
  final NurikabeGame game;
  final ValueChanged<Cell> onTap;

  const _Grid({required this.game, required this.onTap});

  @override
  Widget build(BuildContext context) {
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

/// A single cell: sea, island, clue, or undecided.
class _Square extends StatelessWidget {
  final NurikabeGame game;
  final Cell cell;
  final ValueChanged<Cell> onTap;

  const _Square({required this.game, required this.cell, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final surface = GameSurface.of(context);

    final clue = game.clueAt(cell);
    final state = game.stateAt(cell);
    final isConflict = game.isConflictAt(cell);

    // Sea is the dark wall, island the light land, undecided in between —
    // the three states have to be tellable apart at a glance.
    final background = switch (state) {
      CellState.sea => surface.block,
      CellState.island => surface.cell,
      CellState.unknown => surface.board,
    };

    return Semantics(
      label: _describe(
        context.l10n,
        clue: clue,
        state: state,
        isConflict: isConflict,
      ),
      button: clue == null,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => onTap(cell),
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: AnimatedContainer(
            duration: motion(context, Motion.quick),
            curve: Motion.standard,
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(Corners.sm),
              border: Border.all(
                color: isConflict ? GameColors.danger : surface.gridLine,
                width: isConflict ? 3 : 0.75,
              ),
            ),
            child: Center(
              child: clue != null
                  ? FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Text(
                          '$clue',
                          style: AppTypography.numeric(
                            size: 18,
                            weight: FontWeight.w900,
                            color: scheme.onSurface,
                          ),
                        ),
                      ),
                    )
                  : state == CellState.island
                  // A small dot marks a cell the player has decided is
                  // land, so it reads differently from an untouched one.
                  ? FractionallySizedBox(
                      widthFactor: 0.22,
                      heightFactor: 0.22,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: ComicInk.of(context).line,
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  : null,
            ),
          ),
        ),
      ),
    );
  }

  String _describe(
    AppLocalizations l, {
    required int? clue,
    required CellState state,
    required bool isConflict,
  }) {
    final (row, col) = cell;
    final position = l.commonCellAt(row + 1, col + 1);

    if (clue != null) return l.commonCellState(position, l.g25IslandOf(clue));

    final label = switch (state) {
      CellState.sea => l.g25SeaState,
      CellState.island => l.g25IslandState,
      CellState.unknown => l.commonUndecided,
    };
    return l.commonCellState(
      position,
      isConflict ? '$label, ${l.commonConflict}' : label,
    );
  }
}
