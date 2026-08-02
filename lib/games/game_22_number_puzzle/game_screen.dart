import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// 8 Puzzle — the 3×3 sibling of the 15 Puzzle.
///
/// Presentation only; the board lives in [SlidingPuzzle] and the optimal
/// solution in [EightPuzzleSolver].
class GameScreen extends StatefulWidget {
  /// Seeded deal, injected by tests so a board is reproducible.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Slide the tiles until they read 1 to 8 with the gap last.',
  rules: [
    'Tap a tile next to the gap to slide it in.',
    'Tiles further along a row or column slide as a group.',
    'Every deal is guaranteed solvable.',
  ],
  tips: [
    'Finish the top row first, then the left column — then the rest is a '
        '2×2 puzzle.',
    'The target shows the fewest moves possible from your starting board.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_22_bestscore';

  late SlidingPuzzle _game;
  int? _bestMoves;

  /// Fewest moves that solve the board as dealt, from a full BFS.
  int _optimalMoves = 0;

  @override
  void initState() {
    super.initState();
    _game = SlidingPuzzle(size: kEightPuzzleSize, random: widget.random);
    _computeOptimal();
    _loadBest();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    final stored = prefs.getInt(_bestScoreKey);
    setState(
      () => _bestMoves = (stored == null || stored == 0) ? null : stored,
    );
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  /// The 3×3 state space is small, so this is a full search rather than an
  /// estimate — the spec asks for the BFS-optimal count.
  void _computeOptimal() {
    _optimalMoves = EightPuzzleSolver.optimalMoves(_game.tiles) ?? 0;
  }

  void _newGame() {
    setState(() {
      _game.newGame();
      _computeOptimal();
    });
  }

  void _onTap(int index) {
    if (_game.move(index).isEmpty) return;

    HapticFeedback.selectionClick();
    setState(() {
      if (!_game.isSolved) return;

      HapticFeedback.mediumImpact();
      if (_bestMoves == null || _game.moves < _bestMoves!) {
        _bestMoves = _game.moves;
        _saveBest(_game.moves);
      }
    });
  }

  bool get _isNewRecord => _game.isSolved && _bestMoves == _game.moves;

  /// True when the player matched the shortest possible solution.
  bool get _isPerfect => _game.isSolved && _game.moves == _optimalMoves;

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: '8 Puzzle',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: 'Moves',
            value: _game.moves,
            highlighted: true,
          ),
          // The optimal count turns a solve into a target worth beating.
          ScorePill(label: 'Target', value: '$_optimalMoves'),
          ScorePill(
            label: 'Best',
            value: _bestMoves == null ? '—' : '$_bestMoves',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: _isPerfect
                  ? 'Perfect — solved in the fewest possible moves'
                  : 'Solved in ${_game.moves} moves '
                      '(best possible was $_optimalMoves)',
              isNewRecord: _isNewRecord,
              onPlayAgain: _newGame,
              playAgainLabel: 'New Board',
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.sm),
        child: _TileGrid(game: _game, onTap: _onTap),
      ),
      footer: Text(
        'Tap a tile beside the gap to slide it.',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}

/// The 3×3 grid of tiles.
class _TileGrid extends StatelessWidget {
  final SlidingPuzzle game;
  final ValueChanged<int> onTap;

  const _TileGrid({required this.game, required this.onTap});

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
                      child: _Tile(
                        index: row * game.size + col,
                        game: game,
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

/// A single numbered tile, or the gap.
class _Tile extends StatelessWidget {
  final int index;
  final SlidingPuzzle game;
  final ValueChanged<int> onTap;

  const _Tile({required this.index, required this.game, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final surface = GameSurface.of(context);
    final value = game.tiles[index];

    if (value == 0) {
      return Semantics(
        label: 'Gap',
        excludeSemantics: true,
        child: Padding(
          padding: const EdgeInsets.all(Insets.xs),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: surface.board,
              borderRadius: BorderRadius.circular(Corners.md),
            ),
          ),
        ),
      );
    }

    final isHome = game.isHome(index);
    final canMove = game.canMove(index);

    return Semantics(
      label: _describe(value: value, isHome: isHome, canMove: canMove),
      button: canMove,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => onTap(index),
        child: Padding(
          padding: const EdgeInsets.all(Insets.xs),
          child: AnimatedContainer(
            duration: Motion.quick,
            curve: Motion.standard,
            decoration: BoxDecoration(
              // Tiles already in place settle back so the ones still to
              // sort stand out.
              color: isHome
                  ? GameColors.success.withValues(alpha: 0.32)
                  : scheme.primary.withValues(alpha: canMove ? 0.9 : 0.55),
              borderRadius: BorderRadius.circular(Corners.md),
              border: canMove
                  ? Border.all(color: scheme.primary, width: 2)
                  : null,
            ),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Padding(
                  padding: const EdgeInsets.all(Insets.xs),
                  child: Text(
                    '$value',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isHome ? scheme.onSurface : scheme.onPrimary,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _describe({
    required int value,
    required bool isHome,
    required bool canMove,
  }) {
    final (row, col) = game.positionOf(index);
    return 'Tile $value, row ${row + 1}, column ${col + 1}'
        '${isHome ? ', in place' : ''}'
        '${canMove ? ', can move' : ''}';
  }
}
