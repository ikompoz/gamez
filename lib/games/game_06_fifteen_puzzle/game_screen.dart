import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// 15 Puzzle — slide the tiles back into order.
///
/// Presentation only; the rules live in [SlidingPuzzle].
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Slide the tiles until they read 1 to 15, with the gap last.',
  rules: [
    'Tap any tile in the same row or column as the empty space.',
    'The whole row or column between the tile and the gap slides at once.',
    'Tiles already in the right place are highlighted.',
  ],
  tips: [
    'Solve the top row first, then the left column, and work inward.',
    'Every board dealt is guaranteed solvable.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_06_bestscore';

  late SlidingPuzzle _puzzle;
  int? _bestMoves;

  @override
  void initState() {
    super.initState();
    _puzzle = SlidingPuzzle();
    _loadBest();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    final stored = prefs.getInt(_bestScoreKey);
    setState(() => _bestMoves = (stored == null || stored == 0) ? null : stored);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _newGame() => setState(_puzzle.newGame);

  void _tap(int index) {
    if (_puzzle.isSolved) return;
    if (_puzzle.move(index).isEmpty) return;

    HapticFeedback.selectionClick();
    setState(() {
      if (!_puzzle.isSolved) return;

      HapticFeedback.mediumImpact();
      final moves = _puzzle.moves;
      if (_bestMoves == null || moves < _bestMoves!) {
        _bestMoves = moves;
        _saveBest(moves);
      }
    });
  }

  bool get _isNewRecord => _puzzle.isSolved && _bestMoves == _puzzle.moves;

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: '15 Puzzle',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _puzzle.moves > 0 && !_puzzle.isSolved,
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: 'Moves',
            value: _puzzle.moves,
            highlighted: true,
          ),
          ScorePill(
            label: 'Placed',
            value: '${_puzzle.tilesHome}/${_puzzle.cellCount - 1}',
          ),
          ScorePill(
            label: 'Best',
            value: _bestMoves == null ? '—' : '$_bestMoves',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _puzzle.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'Solved in ${_puzzle.moves} moves',
              isNewRecord: _isNewRecord,
              onPlayAgain: _newGame,
            )
          : null,
      body: GameBoard(child: _TileGrid(puzzle: _puzzle, onTap: _tap)),
      footer: Text(
        'Tap an outlined tile to slide it.',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}

/// The grid of numbered tiles.
class _TileGrid extends StatelessWidget {
  final SlidingPuzzle puzzle;
  final ValueChanged<int> onTap;

  const _TileGrid({required this.puzzle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: puzzle.size,
        crossAxisSpacing: Insets.xs,
        mainAxisSpacing: Insets.xs,
      ),
      itemCount: puzzle.cellCount,
      itemBuilder: (context, index) {
        final value = puzzle.tiles[index];
        // The gap renders as nothing at all.
        if (value == 0) return const SizedBox.shrink();

        return _Tile(
          value: value,
          isHome: puzzle.isHome(index),
          canMove: puzzle.canMove(index),
          solved: puzzle.isSolved,
          position: puzzle.positionOf(index),
          onTap: () => onTap(index),
        );
      },
    );
  }
}

/// A single numbered tile.
class _Tile extends StatelessWidget {
  final int value;
  final bool isHome;
  final bool canMove;
  final bool solved;
  final (int row, int col) position;
  final VoidCallback onTap;

  const _Tile({
    required this.value,
    required this.isHome,
    required this.canMove,
    required this.solved,
    required this.position,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    // Settled tiles are tinted so progress reads at a glance. Movable tiles
    // get a visible border rather than a slightly different fill — at tile
    // size, a small alpha difference is not perceptible.
    final background = switch (true) {
      _ when solved => GameColors.success.withValues(alpha: 0.55),
      _ when isHome => scheme.primary.withValues(alpha: 0.42),
      _ => scheme.surfaceContainerHighest,
    };
    final border = canMove && !solved
        ? Border.all(color: scheme.primary.withValues(alpha: 0.9), width: 2)
        : null;

    final (row, col) = position;

    return Semantics(
      label: 'Tile $value, row ${row + 1}, column ${col + 1}'
          '${canMove ? ', can move' : ''}',
      button: canMove,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: Motion.quick,
          curve: Motion.standard,
          decoration: BoxDecoration(
            color: background,
            borderRadius: Corners.smAll,
            border: border,
          ),
          child: Center(
            child: FittedBox(
              child: Padding(
                padding: const EdgeInsets.all(Insets.sm),
                child: Text(
                  '$value',
                  style: AppTypography.numeric(
                    size: 26,
                    color: scheme.onSurface,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
