import 'package:flutter/material.dart';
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

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g06Objective,
  rules: [l.g06Rule1, l.g06Rule2, l.g06Rule3],
  tips: [l.g06Tip1, l.g06Tip2],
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
    setState(
      () => _bestMoves = (stored == null || stored == 0) ? null : stored,
    );
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _newGame() => setState(_puzzle.newGame);

  void _tap(int index) {
    if (_puzzle.isSolved) return;
    if (_puzzle.move(index).isEmpty) return;

    GameFeel.tick();
    setState(() {
      if (!_puzzle.isSolved) return;

      GameFeel.success();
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
    final l = context.l10n;
    return GameScaffold(
      title: l.game06Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _puzzle.moves > 0 && !_puzzle.isSolved,
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.commonMoves,
            value: _puzzle.moves,
            highlighted: true,
          ),
          ScorePill(
            label: l.g06Placed,
            value: '${_puzzle.tilesHome}/${_puzzle.cellCount - 1}',
          ),
          ScorePill(
            label: l.commonBest,
            value: _bestMoves == null ? '—' : '$_bestMoves',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _puzzle.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.commonSolvedInMoves(_puzzle.moves),
              isNewRecord: _isNewRecord,
              onPlayAgain: _newGame,
            )
          : null,
      body: GameBoard(
        child: _TileGrid(puzzle: _puzzle, onTap: _tap),
      ),
      footer: Text(
        l.g06Footer,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
        textDirection: context.languageDirection,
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
        crossAxisSpacing: Insets.sm,
        mainAxisSpacing: Insets.sm,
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

    final ink = ComicInk.of(context);

    // Settled tiles are lit in comic yellow so progress reads at a glance;
    // a solved board turns green. Movable tiles stand raised on a deep
    // shadow, the rest sit low.
    final background = switch (true) {
      _ when solved => GameColors.successLight,
      _ when isHome => context.look.colors.accent,
      _ => scheme.surface,
    };
    final movable = canMove && !solved;

    final (row, col) = position;

    return Semantics(
      label: canMove
          ? context.l10n.g06TileMovable(value, row + 1, col + 1)
          : context.l10n.g06Tile(value, row + 1, col + 1),
      button: canMove,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: motion(context, Motion.quick),
          curve: Motion.standard,
          decoration: ink.tile(
            fill: background,
            radius: 6,
            width: movable ? 3 : 2,
            depth: movable ? 4 : 1.5,
          ),
          child: Center(
            child: FittedBox(
              child: Padding(
                padding: const EdgeInsets.all(Insets.sm),
                child: Text(
                  '$value',
                  style: AppTypography.numeric(
                    size: 26,
                    color: ink.on(background),
                    weight: FontWeight.w900,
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
