import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

const _rules = GameRules(
  objective: 'Fill the cells so every row and column matches its clue.',
  rules: [
    'Tap a cell to cycle: unknown → filled → carved away → unknown.',
    'A clue lists the lengths of the filled runs along that line, in order.',
    'Runs are separated by at least one carved cell.',
    'The shape is found when every row and column reads correctly.',
  ],
  tips: [
    'A clue equal to the line length fills the whole line.',
    'Carving a cell away is as useful as filling one — it splits the runs.',
  ],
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

    HapticFeedback.selectionClick();
    setState(_recordIfSolved);
  }

  void _onHint() {
    if (!_game.applyHint()) return;

    HapticFeedback.lightImpact();
    setState(_recordIfSolved);
  }

  void _recordIfSolved() {
    if (!_game.isSolved || _counted) return;

    _counted = true;
    HapticFeedback.mediumImpact();
    _solvedCount++;
    _saveBest(_solvedCount);
  }

  @override
  Widget build(BuildContext context) {
    final unsatisfied = _game.unsatisfiedLines;

    return GameScaffold(
      title: 'Picross Slice',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.filledCount > 0 && !_game.isSolved,
      actions: [
        PopupMenuButton<SliceLevel>(
          icon: const Icon(Icons.tune),
          tooltip: 'Board size',
          initialValue: _level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in SliceLevel.values)
              PopupMenuItem(
                value: level,
                child: Text('${level.label} · ${level.size}×${level.size}'),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: 'Settle one cell',
          onPressed: _game.isSolved ? null : _onHint,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Filled',
            value: '${_game.filledCount}/${_game.requiredCount}',
            highlighted: true,
          ),
          ScorePill(label: 'Lines', value: '$unsatisfied'),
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
              message: 'The shape reads correctly',
              onPlayAgain: _newGame,
              playAgainLabel: 'New Shape',
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.sm),
        child: _Board(game: _game, onTap: _onTap),
      ),
      footer: Text(
        unsatisfied == 0
            ? 'Solved'
            : '$unsatisfied ${unsatisfied == 1 ? 'line' : 'lines'} still '
                'to match.',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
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
                      semanticLabel: 'Column ${c + 1} clue '
                          '${_describeRuns(game.clueFor(LineAxis.column, c).runs)}',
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
                      semanticLabel: 'Row ${r + 1} clue '
                          '${_describeRuns(game.clueFor(LineAxis.row, r).runs)}',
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

  static String _describeRuns(List<int> runs) =>
      runs.isEmpty ? 'zero' : runs.join(', ');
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

  const _Square({
    required this.game,
    required this.cell,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final surface = GameSurface.of(context);
    final mark = game.markAt(cell);

    return Semantics(
      label: _describe(mark),
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => onTap(cell),
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: AnimatedContainer(
            duration: Motion.quick,
            curve: Motion.standard,
            decoration: BoxDecoration(
              color: switch (mark) {
                CellMark.filled => scheme.primary,
                CellMark.empty => surface.board,
                CellMark.unknown => surface.cell,
              },
              borderRadius: BorderRadius.circular(Corners.sm),
              border: Border.all(color: surface.gridLine, width: 0.5),
            ),
            child: mark == CellMark.empty
                // A small cross marks a cell the player has ruled out, so it
                // reads differently from one not yet considered.
                ? Center(
                    child: FractionallySizedBox(
                      widthFactor: 0.4,
                      heightFactor: 0.4,
                      child: FittedBox(
                        child: Icon(
                          Icons.close,
                          color:
                              scheme.onSurfaceVariant.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                  )
                : null,
          ),
        ),
      ),
    );
  }

  String _describe(CellMark mark) {
    final (row, col) = cell;
    final state = switch (mark) {
      CellMark.unknown => 'undecided',
      CellMark.filled => 'filled',
      CellMark.empty => 'carved',
    };

    return 'Row ${row + 1}, column ${col + 1}, $state';
  }
}
