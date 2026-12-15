import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Tents — pitch one tent beside each tree.
///
/// Presentation only; the rules live in [TentsGame].
class GameScreen extends StatefulWidget {
  /// Seeded deal, injected by tests so a board is reproducible.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g28Objective,
  rules: [l.g28Rule1, l.g28Rule2, l.g28Rule3, l.g28Rule4],
  tips: [l.g28Tip1, l.g28Tip2],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_28_bestscore';

  late TentsGame _game;
  TentsLevel _level = TentsLevel.easy;

  /// Boards completed, persisted across sessions.
  int _solvedCount = 0;

  /// Counted once per board, so replaying does not inflate the total.
  bool _counted = false;

  @override
  void initState() {
    super.initState();
    _game = TentsGame(level: _level, random: widget.random);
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

  void _newGame([TentsLevel? level]) {
    setState(() {
      if (level != null && level != _level) {
        _level = level;
        _game = TentsGame(level: _level, random: widget.random);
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

    if (violations.contains(TentsViolation.tentsTouch)) {
      return l.g28Touching;
    }
    if (violations.contains(TentsViolation.noPairing)) {
      return l.g28NoPairing;
    }
    if (violations.contains(TentsViolation.wrongCount)) {
      return l.g28WrongCount;
    }
    final left = _game.treeCount - _game.tentCount;
    return l.g28Left(left);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return GameScaffold(
      title: l.game28Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.tentCount > 0 && !_game.isSolved,
      actions: [
        PopupMenuButton<TentsLevel>(
          icon: const Icon(Icons.tune),
          tooltip: l.commonBoardSize,
          initialValue: _level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in TentsLevel.values)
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
          tooltip: l.g28PitchOne,
          onPressed: _game.isSolved ? null : _onHint,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.g28Tents,
            value: '${_game.tentCount}/${_game.treeCount}',
            highlighted: true,
          ),
          ScorePill(label: l.g28Trees, value: '${_game.treeCount}'),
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
              message: l.g28Won,
              onPlayAgain: _newGame,
              playAgainLabel: l.commonNewBoard,
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.sm),
        child: _Board(game: _game, onTap: _onTap),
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

/// The grid plus its row and column counts.
///
/// The counts occupy one extra track on each axis, sized as a fraction of a
/// cell rather than a fixed width, so a 10×10 board still fits a narrow
/// phone.
class _Board extends StatelessWidget {
  final TentsGame game;
  final ValueChanged<Cell> onTap;

  const _Board({required this.game, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final n = game.size;

    return AspectRatio(
      // One extra track on each axis for the counts.
      aspectRatio: 1,
      child: Column(
        children: [
          // Column counts along the top.
          Expanded(
            child: Row(
              children: [
                const Spacer(),
                for (var c = 0; c < n; c++)
                  Expanded(
                    flex: 2,
                    child: _Count(
                      value: game.colCounts[c],
                      satisfied: game.isColumnSatisfied(c),
                      over: game.isColumnOver(c),
                      semanticLabel: context.l10n.g28ColumnNeeds(
                        game.colCounts[c],
                        c + 1,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          for (var r = 0; r < n; r++)
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  Expanded(
                    child: _Count(
                      value: game.rowCounts[r],
                      satisfied: game.isRowSatisfied(r),
                      over: game.isRowOver(r),
                      semanticLabel: context.l10n.g28RowNeeds(
                        game.rowCounts[r],
                        r + 1,
                      ),
                    ),
                  ),
                  for (var c = 0; c < n; c++)
                    Expanded(
                      flex: 2,
                      child: _Square(game: game, cell: (r, c), onTap: onTap),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// One row or column count.
class _Count extends StatelessWidget {
  final int value;
  final bool satisfied;
  final bool over;
  final String semanticLabel;

  const _Count({
    required this.value,
    required this.satisfied,
    required this.over,
    required this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      label: semanticLabel,
      excludeSemantics: true,
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Padding(
            padding: const EdgeInsets.all(2),
            child: Text(
              '$value',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                // Green once met and red once exceeded, so the counts
                // double as progress.
                color: over
                    ? GameColors.danger
                    : satisfied
                    ? GameColors.success
                    : theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A single square: tree, tent, grass, or empty.
class _Square extends StatelessWidget {
  final TentsGame game;
  final Cell cell;
  final ValueChanged<Cell> onTap;

  const _Square({required this.game, required this.cell, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);

    final isTree = game.isTree(cell);
    final mark = game.markAt(cell);
    final isConflict = game.isConflictAt(cell);

    return Semantics(
      label: _describe(
        context.l10n,
        isTree: isTree,
        mark: mark,
        isConflict: isConflict,
      ),
      button: !isTree,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => onTap(cell),
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: AnimatedContainer(
            duration: motion(context, Motion.quick),
            curve: Motion.standard,
            decoration: BoxDecoration(
              color: isTree
                  ? Color.alphaBlend(
                      GameColors.successLight.withValues(alpha: 0.35),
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
              child: FractionallySizedBox(
                widthFactor: 0.7,
                heightFactor: 0.7,
                child: FittedBox(
                  child: isTree
                      // Comic icons carry a hard ink shadow.
                      ? Icon(
                          Icons.park,
                          color: GameColors.success,
                          shadows: [
                            Shadow(
                              color: ComicInk.of(context).shadow,
                              offset: const Offset(1, 1),
                            ),
                          ],
                        )
                      : switch (mark) {
                          CellMark.tent => Icon(
                            Icons.cabin,
                            color: isConflict
                                ? GameColors.danger
                                : const Color(0xFFFF7A1A),
                            shadows: [
                              Shadow(
                                color: ComicInk.of(context).shadow,
                                offset: const Offset(1, 1),
                              ),
                            ],
                          ),
                          // Grass is a small dot rather than an icon, so it
                          // reads as a note rather than a placement.
                          CellMark.grass => Icon(
                            Icons.circle,
                            size: 6,
                            color: ComicInk.of(
                              context,
                            ).line.withValues(alpha: 0.5),
                          ),
                          CellMark.none => const SizedBox.shrink(),
                        },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _describe(
    AppLocalizations l, {
    required bool isTree,
    required CellMark mark,
    required bool isConflict,
  }) {
    final (row, col) = cell;
    final position = l.commonCellAt(row + 1, col + 1);

    if (isTree) return l.commonCellState(position, l.g28Tree);

    final state = switch (mark) {
      CellMark.none => l.commonEmpty,
      CellMark.tent => l.g28Tent,
      CellMark.grass => l.g28Grass,
    };
    return l.commonCellState(
      position,
      isConflict ? '$state, ${l.commonConflict}' : state,
    );
  }
}
