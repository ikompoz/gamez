import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Picross Slice — carve a grid until every row and column matches its clue.
///
/// Presentation only; the rules live in [SliceGame].
class GameScreen extends StatefulWidget {
  /// Seeded deal, injected by tests so a board is reproducible.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g29Objective,
  rules: [l.g29Rule1, l.g29Rule2, l.g29Rule3, l.g29Rule4],
  tips: [l.g29Tip1, l.g29Tip2],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_29_bestscore';

  late SliceGame _game;
  SliceLevel _level = SliceLevel.medium;

  /// Boards completed, persisted across sessions.
  int _solvedCount = 0;

  /// Counted once per board, so replaying does not inflate the total.
  bool _counted = false;

  @override
  void initState() {
    super.initState();
    _game = SliceGame(level: _level, random: widget.random);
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

  void _newGame([SliceLevel? level]) {
    setState(() {
      if (level != null && level != _level) {
        _level = level;
        _game = SliceGame(level: _level, random: widget.random);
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

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final unsatisfied = _game.unsatisfiedLines;

    return GameScaffold(
      title: l.game29Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.filledCount > 0 && !_game.isSolved,
      actions: [
        PopupMenuButton<SliceLevel>(
          icon: const Icon(Icons.tune),
          tooltip: l.commonBoardSize,
          initialValue: _level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in SliceLevel.values)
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
          tooltip: l.g29SettleOne,
          onPressed: _game.isSolved ? null : _onHint,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.commonFilled,
            value: '${_game.filledCount}/${_game.requiredCount}',
            highlighted: true,
          ),
          ScorePill(label: l.g29Lines, value: '$unsatisfied'),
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
              message: l.g29Won,
              onPlayAgain: _newGame,
              playAgainLabel: l.g29NewShape,
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.sm),
        child: _Board(game: _game, onTap: _onTap),
      ),
      footer: Text(
        unsatisfied == 0 ? l.commonSolved : l.g29ToMatch(unsatisfied),
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
        textDirection: context.languageDirection,
      ),
    );
  }
}

/// The grid, with row clues down the left and column clues across the top.
///
/// The clue tracks are sized as a fraction of the grid rather than fixed, so
/// a 6×6 board with three-number clues still fits a narrow phone.
class _Board extends StatelessWidget {
  final SliceGame game;
  final ValueChanged<Cell> onTap;

  const _Board({required this.game, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final n = game.size;

    return AspectRatio(
      aspectRatio: 1,
      child: Column(
        children: [
          // Column clues along the top.
          Expanded(
            flex: 3,
            child: Row(
              children: [
                const Spacer(flex: 3),
                for (var c = 0; c < n; c++)
                  Expanded(
                    flex: 4,
                    child: _Clue(
                      runs: game.clueFor(LineAxis.column, c).runs,
                      vertical: true,
                      satisfied: game.isLineSatisfied(LineAxis.column, c),
                      over: game.isLineOverfilled(LineAxis.column, c),
                      semanticLabel: context.l10n.g29ColumnClue(
                        c + 1,
                        _describeRuns(
                          context.l10n,
                          game.clueFor(LineAxis.column, c).runs,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          for (var r = 0; r < n; r++)
            Expanded(
              flex: 4,
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: _Clue(
                      runs: game.clueFor(LineAxis.row, r).runs,
                      vertical: false,
                      satisfied: game.isLineSatisfied(LineAxis.row, r),
                      over: game.isLineOverfilled(LineAxis.row, r),
                      semanticLabel: context.l10n.g29RowClue(
                        r + 1,
                        _describeRuns(
                          context.l10n,
                          game.clueFor(LineAxis.row, r).runs,
                        ),
                      ),
                    ),
                  ),
                  for (var c = 0; c < n; c++)
                    Expanded(
                      flex: 4,
                      child: _Square(game: game, cell: (r, c), onTap: onTap),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  static String _describeRuns(AppLocalizations l, List<int> runs) =>
      runs.isEmpty ? l.g29Zero : runs.join(', ');
}

/// One row or column clue.
class _Clue extends StatelessWidget {
  final List<int> runs;
  final bool vertical;
  final bool satisfied;
  final bool over;
  final String semanticLabel;

  const _Clue({
    required this.runs,
    required this.vertical,
    required this.satisfied,
    required this.over,
    required this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Green once the line reads correctly, red once it holds too many, so
    // the clues double as progress.
    final color = over
        ? GameColors.danger
        : satisfied
        ? GameColors.success
        : theme.colorScheme.onSurfaceVariant;

    final text = runs.isEmpty ? '0' : runs.join(vertical ? '\n' : ' ');

    return Semantics(
      label: semanticLabel,
      excludeSemantics: true,
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Padding(
            padding: const EdgeInsets.all(2),
            child: Text(
              text,
              textAlign: vertical ? TextAlign.center : TextAlign.right,
              style: theme.textTheme.labelMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.bold,
                height: 1.1,
              ),
              textDirection: context.languageDirection,
            ),
          ),
        ),
      ),
    );
  }
}

/// A single cell: filled, carved away, or undecided.
class _Square extends StatelessWidget {
  final SliceGame game;
  final Cell cell;
  final ValueChanged<Cell> onTap;

  const _Square({required this.game, required this.cell, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final mark = game.markAt(cell);

    return Semantics(
      label: _describe(context.l10n, mark),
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
              // Filled squares are solid ink, as in Nonogram.
              color: switch (mark) {
                CellMark.filled => ComicInk.of(context).line,
                CellMark.empty => surface.board,
                CellMark.unknown => surface.cell,
              },
              borderRadius: BorderRadius.circular(Corners.sm),
              border: Border.all(color: surface.gridLine, width: 0.75),
            ),
            child: mark == CellMark.empty
                // A small cross marks a cell the player has ruled out, so it
                // reads differently from one not yet considered.
                ? Center(
                    child: FractionallySizedBox(
                      widthFactor: 0.4,
                      heightFactor: 0.4,
                      child: FittedBox(
                        child: Icon(Icons.close, color: GameColors.danger),
                      ),
                    ),
                  )
                : null,
          ),
        ),
      ),
    );
  }

  String _describe(AppLocalizations l, CellMark mark) {
    final (row, col) = cell;
    final state = switch (mark) {
      CellMark.unknown => l.commonUndecided,
      CellMark.filled => l.g29FilledState,
      CellMark.empty => l.g29Carved,
    };

    return l.commonCellState(l.commonCellAt(row + 1, col + 1), state);
  }
}
