import 'dart:math';

import 'package:flutter/material.dart';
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

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g22Objective,
  rules: [l.g22Rule1, l.g22Rule2, l.g22Rule3],
  tips: [l.g22Tip1, l.g22Tip2],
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

    GameFeel.tick();
    setState(() {
      if (!_game.isSolved) return;

      GameFeel.success();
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
    final l = context.l10n;
    return GameScaffold(
      title: l.game22Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.commonMoves,
            value: _game.moves,
            highlighted: true,
          ),
          // The optimal count turns a solve into a target worth beating.
          ScorePill(label: l.commonTarget, value: '$_optimalMoves'),
          ScorePill(
            label: l.commonBest,
            value: _bestMoves == null ? '—' : '$_bestMoves',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: _isPerfect
                  ? l.g22Perfect
                  : l.g22Solved(_game.moves, _optimalMoves),
              isNewRecord: _isNewRecord,
              onPlayAgain: _newGame,
              playAgainLabel: l.commonNewBoard,
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.sm),
        child: _TileGrid(game: _game, onTap: _onTap),
      ),
      footer: Text(
        l.g22Hint,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
        textDirection: context.languageDirection,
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
        label: context.l10n.g22Gap,
        excludeSemantics: true,
        child: Padding(
          padding: const EdgeInsets.all(Insets.xs),
          child: DecoratedBox(
            // The gap is an empty inked well.
            decoration: BoxDecoration(
              color: surface.cell,
              borderRadius: BorderRadius.circular(Corners.md),
              border: Border.all(color: surface.gridLine, width: 2),
            ),
          ),
        ),
      );
    }

    final isHome = game.isHome(index);
    final canMove = game.canMove(index);

    return Semantics(
      label: _describe(
        context.l10n,
        value: value,
        isHome: isHome,
        canMove: canMove,
      ),
      button: canMove,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: () => onTap(index),
        child: Padding(
          padding: const EdgeInsets.all(Insets.xs),
          child: AnimatedContainer(
            duration: motion(context, Motion.quick),
            curve: Motion.standard,
            // Comic tiles: those already in place are green, those that can
            // slide stand raised on a deep shadow, the rest sit low.
            decoration: ComicInk.of(context).tile(
              fill: isHome ? GameColors.successLight : scheme.surface,
              radius: Corners.md,
              width: canMove ? 3 : 2,
              depth: canMove ? 4 : 1.5,
            ),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Padding(
                  padding: const EdgeInsets.all(Insets.xs),
                  child: Text(
                    '$value',
                    style: AppTypography.numeric(
                      size: 30,
                      color: isHome ? GameColors.ink : scheme.onSurface,
                      weight: FontWeight.w900,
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

  String _describe(
    AppLocalizations l, {
    required int value,
    required bool isHome,
    required bool canMove,
  }) {
    final (row, col) = game.positionOf(index);
    return [
      l.g22Tile(value, row + 1, col + 1),
      if (isHome) l.g22InPlace,
      if (canMove) l.g22CanMove,
    ].join(', ');
  }
}
