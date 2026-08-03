import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

const _rules = GameRules(
  objective:
      'Paint the grid so each number sits on an island of that size, '
      'and the rest is one connected sea.',
  rules: [
    'Tap a cell to cycle it: empty → sea → island → empty.',
    'Every island holds exactly one number, equal to its size.',
    'Islands never touch each other side by side.',
    'The sea is all one piece and contains no 2×2 block.',
  ],
  tips: [
    'A cell between two numbers must be sea — it cannot belong to both.',
    'Start with the 1s: every neighbour of a 1 is sea.',
  ],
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

  /// What is still wrong, or an invitation when nothing is decided yet.
  String get _status {
    final violations = _game.violations();
    if (violations.isEmpty) return 'Solved';

    // Ordered by what a player can act on soonest.
    if (violations.contains(NurikabeViolation.seaPool)) {
      return 'A 2×2 block is all sea.';
    }
    if (violations.contains(NurikabeViolation.seaSplit)) {
      return 'The sea is split into separate parts.';
    }
    if (violations.contains(NurikabeViolation.badIsland)) {
      return 'An island is the wrong size.';
    }
    return '${_game.unknownCount} cells still undecided.';
  }

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Nurikabe',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.seaCells.isNotEmpty && !_game.isSolved,
      actions: [
        PopupMenuButton<NurikabeLevel>(
          icon: const Icon(Icons.tune),
          tooltip: 'Board size',
          initialValue: _level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in NurikabeLevel.values)
              PopupMenuItem(
                value: level,
                child: Text('${level.label} · ${level.size}×${level.size}'),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: 'Paint one cell',
          onPressed: _game.isSolved ? null : _onHint,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Sea',
            value: '${_game.seaCells.length}/${_game.requiredSea}',
            highlighted: true,
          ),
          ScorePill(label: 'Left', value: '${_game.unknownCount}'),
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
              message: 'Every island is the right size',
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
      CellState.sea => scheme.onSurface.withValues(alpha: 0.82),
      CellState.island => surface.cell,
      CellState.unknown => surface.board,
    };

    return Semantics(
      label: _describe(clue: clue, state: state, isConflict: isConflict),
      button: clue == null,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => onTap(cell),
        child: Padding(
          padding: const EdgeInsets.all(1),
          child: AnimatedContainer(
            duration: Motion.quick,
            curve: Motion.standard,
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(Corners.sm),
              border: Border.all(
                color: isConflict ? GameColors.danger : surface.gridLine,
                width: isConflict ? 2 : 0.5,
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
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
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
                          color: scheme.onSurface.withValues(alpha: 0.35),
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

  String _describe({
    required int? clue,
    required CellState state,
    required bool isConflict,
  }) {
    final (row, col) = cell;
    final position = 'Row ${row + 1}, column ${col + 1}';

    if (clue != null) return '$position, island of $clue';

    final label = switch (state) {
      CellState.sea => 'sea',
      CellState.island => 'island',
      CellState.unknown => 'undecided',
    };
    return '$position, $label${isConflict ? ', conflict' : ''}';
  }
}
