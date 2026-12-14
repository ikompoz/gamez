import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// 2048 — swipe to merge equal tiles.
///
/// This widget is presentation only: all rules live in [Game2048] so they can
/// be tested directly.
class GameScreen extends StatefulWidget {
  /// Fixes the tiles. Tests use this.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Merge tiles to create a tile worth 2048.',
  rules: [
    'Swipe (or use the arrow keys) to slide every tile in one direction.',
    'Two tiles with the same number merge into one worth double.',
    'A new 2 or 4 appears after every move that changes the board.',
    'The game ends when the board is full and no merges remain.',
  ],
  tips: [
    'Keep your largest tile in a corner and build a row toward it.',
    'Avoid swiping in the direction that would move your biggest tile away.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  /// Board sizes and the tile each aims for; 4×4 to 2048 is the classic.
  static const _boards = [(3, 512), (4, 2048), (5, 4096)];

  int _size = 4;

  /// 4×4 keeps the key it always had.
  String get _bestScoreKey =>
      _size == 4 ? 'game_01_bestscore' : 'game_01_bestscore_$_size';

  late Game2048 _game;
  final FocusNode _focusNode = FocusNode();

  int _best = 0;

  /// Cells that merged on the last move, used to pop them once.
  Set<Cell> _justMerged = {};

  @override
  void initState() {
    super.initState();
    _game = Game2048(random: widget.random);
    _loadBest();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _loadBest() async {
    final key = _bestScoreKey;
    final prefs = await SharedPreferences.getInstance();
    // The widget can be disposed before this resolves.
    if (!mounted || key != _bestScoreKey) return;
    setState(() => _best = prefs.getInt(key) ?? 0);
  }

  void _setSize(int size) {
    if (size == _size) return;
    final (_, target) = _boards.firstWhere((b) => b.$1 == size);
    setState(() {
      _size = size;
      _game = Game2048(size: size, winningTile: target, random: widget.random);
      _justMerged = {};
      _best = 0;
    });
    _loadBest();
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _newGame() {
    setState(() {
      _game.reset();
      _justMerged = {};
    });
  }

  void _move(Move move) {
    if (_game.isGameOver) return;

    final result = _game.applyMove(move);
    if (!result.moved) return;

    if (result.merged.isNotEmpty) {
      GameFeel.tick();
    }
    if (_game.score > _best) {
      _best = _game.score;
      _saveBest(_best);
    }

    setState(() => _justMerged = result.merged.toSet());
  }

  void _handleKey(KeyEvent event) {
    if (event is! KeyDownEvent) return;
    final move = switch (event.logicalKey) {
      LogicalKeyboardKey.arrowUp => Move.up,
      LogicalKeyboardKey.arrowDown => Move.down,
      LogicalKeyboardKey.arrowLeft => Move.left,
      LogicalKeyboardKey.arrowRight => Move.right,
      _ => null,
    };
    if (move != null) _move(move);
  }

  void _handleSwipe(DragEndDetails details) {
    final velocity = details.velocity.pixelsPerSecond;
    if (velocity.distance < 100) return;

    if (velocity.dx.abs() > velocity.dy.abs()) {
      _move(velocity.dx > 0 ? Move.right : Move.left);
    } else {
      _move(velocity.dy > 0 ? Move.down : Move.up);
    }
  }

  Widget? _buildBanner() {
    if (_game.shouldAnnounceWin) {
      return WinBanner(
        outcome: GameOutcome.won,
        message: 'You reached ${_game.winningTile}!',
        isNewRecord: _game.score >= _best && _game.score > 0,
        detail: 'Keep going for a higher score.',
        playAgainLabel: 'Keep Playing',
        onPlayAgain: () => setState(_game.acknowledgeWin),
      );
    }
    if (_game.isGameOver) {
      return WinBanner(
        outcome: GameOutcome.lost,
        message: 'No moves left',
        isNewRecord: _game.score >= _best && _game.score > 0,
        detail: 'Final score: ${_game.score}',
        onPlayAgain: _newGame,
      );
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return KeyboardListener(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: _handleKey,
      child: GameScaffold(
        title: '2048',
        rules: _rules,
        onRestart: _newGame,
        confirmRestart: _game.score > 0 && !_game.isGameOver,
        actions: [
          PopupMenuButton<int>(
            icon: const Icon(Icons.tune),
            tooltip: 'Board size',
            initialValue: _size,
            onSelected: _setSize,
            itemBuilder: (_) => [
              for (final (n, target) in _boards)
                PopupMenuItem(
                  value: n,
                  child: Text(
                    '$n×$n to $target${n == 3
                        ? " — harder"
                        : n == 5
                        ? " — roomier"
                        : ""}',
                  ),
                ),
            ],
          ),
        ],
        statusBar: ScoreBar(
          pills: [
            ScorePill.number(
              label: 'Score',
              value: _game.score,
              highlighted: true,
            ),
            ScorePill.number(
              label: 'Best',
              value: _best,
              icon: Icons.emoji_events,
            ),
          ],
        ),
        banner: _buildBanner(),
        body: GestureDetector(
          onHorizontalDragEnd: _handleSwipe,
          onVerticalDragEnd: _handleSwipe,
          child: GameBoard(
            // A new key per size, so a resized board is built afresh
            // rather than reusing tiles laid out for another grid.
            child: _TileGrid(
              key: ValueKey(_game.size),
              grid: _game.grid,
              size: _game.size,
              justMerged: _justMerged,
            ),
          ),
        ),
        footer: Text(
          'Swipe to move the tiles.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ),
    );
  }
}

/// The 4×4 grid of tiles.
class _TileGrid extends StatelessWidget {
  final List<List<int>> grid;
  final int size;
  final Set<Cell> justMerged;

  const _TileGrid({
    super.key,
    required this.grid,
    required this.size,
    required this.justMerged,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: size,
        crossAxisSpacing: Insets.sm,
        mainAxisSpacing: Insets.sm,
      ),
      itemCount: size * size,
      itemBuilder: (context, index) {
        final row = index ~/ size;
        final col = index % size;
        return _Tile(
          value: grid[row][col],
          merged: justMerged.contains((row: row, col: col)),
        );
      },
    );
  }
}

/// A single tile. Empty tiles render as a recessed slot.
class _Tile extends StatelessWidget {
  final int value;
  final bool merged;

  const _Tile({required this.value, required this.merged});

  /// The comic ramp: paper, then the comic hues climbing to gold.
  static const _tileColors = <int, Color>{
    2: Color(0xFFFFFBF0),
    4: Color(0xFFFFEFB3),
    8: Color(0xFFFFD60A),
    16: Color(0xFFFF9F43),
    32: Color(0xFFFF7A1A),
    64: Color(0xFFFF3B3B),
    128: Color(0xFFFF9EDB),
    256: Color(0xFF995EF9),
    512: Color(0xFF2D7FF9),
    1024: Color(0xFF00B8D9),
    2048: Color(0xFF20C05C),
  };

  Color get _background =>
      // Beyond 2048 the ramp tops out on navy.
      _tileColors[value] ?? const Color(0xFF1F3A93);

  /// Longer numbers need to step down so they never overflow the tile.
  double get _fontSize => switch (value) {
    < 100 => 32,
    < 1000 => 28,
    < 10000 => 24,
    _ => 20,
  };

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final ink = ComicInk.of(context);
    final isEmpty = value == 0;

    return TweenAnimationBuilder<double>(
      // A merged tile pops from 0.8 to 1.0; everything else sits at 1.0.
      key: ValueKey(merged ? 'merged-$value' : 'tile-$value'),
      tween: Tween(begin: merged ? 0.8 : 1.0, end: 1.0),
      duration: motion(context, Motion.quick),
      curve: Motion.emphasized,
      builder: (context, scale, child) =>
          Transform.scale(scale: scale, child: child),
      child: AnimatedContainer(
        duration: motion(context, Motion.instant),
        curve: Motion.standard,
        // Empty slots are faint inked wells; tiles are raised comic pieces.
        decoration: isEmpty
            ? BoxDecoration(
                color: surface.cell,
                borderRadius: Corners.smAll,
                border: Border.all(color: surface.gridLine, width: 1.5),
              )
            : ink.tile(fill: _background, radius: 6, width: 2.5, depth: 3),
        child: isEmpty
            ? null
            : Center(
                child: Semantics(
                  label: '$value',
                  excludeSemantics: true,
                  child: FittedBox(
                    child: Padding(
                      padding: const EdgeInsets.all(Insets.xs),
                      child: Text(
                        '$value',
                        style: AppTypography.numeric(
                          size: _fontSize,
                          color: ink.on(_background),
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
