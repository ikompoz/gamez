import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Snake — eat food, grow, avoid the walls and yourself.
///
/// Presentation and the game loop only; the rules live in [SnakeGame].
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Eat as much food as you can without crashing.',
  rules: [
    'Swipe, or use the arrow keys, to steer the snake.',
    'Each piece of food scores 10 points and makes the snake longer.',
    'The snake speeds up as it grows.',
    'Hitting a wall or your own body ends the run.',
  ],
  tips: [
    'You can safely follow your own tail — it moves out of the way.',
    'Keep to the edges early on and leave the middle open.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_04_bestscore';

  late SnakeGame _game;
  final FocusNode _focusNode = FocusNode();

  Timer? _timer;
  bool _running = false;
  int _best = 0;

  @override
  void initState() {
    super.initState();
    _game = SnakeGame();
    _loadBest();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _best = prefs.getInt(_bestScoreKey) ?? 0);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _newGame() {
    _timer?.cancel();
    setState(() {
      _game.reset();
      _running = false;
    });
  }

  void _start() {
    if (_running || _game.isOver) return;
    setState(() => _running = true);
    _scheduleTick();
  }

  void _pause() {
    _timer?.cancel();
    setState(() => _running = false);
  }

  /// Rescheduled every tick, since the interval shortens as the snake grows.
  void _scheduleTick() {
    _timer?.cancel();
    _timer = Timer(_game.tickInterval, _onTick);
  }

  void _onTick() {
    if (!_running || !mounted) return;

    final result = _game.tick();

    switch (result) {
      case TickResult.ate:
        GameFeel.tick();
      case TickResult.died:
        GameFeel.error();
        _endRun();
      case TickResult.won:
        GameFeel.success();
        _endRun();
      case TickResult.moved:
      case TickResult.idle:
        break;
    }

    setState(() {});
    if (!_game.isOver) _scheduleTick();
  }

  void _endRun() {
    _timer?.cancel();
    _running = false;
    if (_game.score > _best) {
      _best = _game.score;
      _saveBest(_best);
    }
  }

  /// Steers the snake, starting the run on the first input.
  void _steer(Direction direction) {
    if (_game.isOver) return;
    _game.turn(direction);
    if (!_running) _start();
  }

  void _handleKey(KeyEvent event) {
    if (event is! KeyDownEvent) return;

    if (event.logicalKey == LogicalKeyboardKey.space) {
      _running ? _pause() : _start();
      return;
    }

    final direction = switch (event.logicalKey) {
      LogicalKeyboardKey.arrowUp => Direction.up,
      LogicalKeyboardKey.arrowDown => Direction.down,
      LogicalKeyboardKey.arrowLeft => Direction.left,
      LogicalKeyboardKey.arrowRight => Direction.right,
      _ => null,
    };
    if (direction != null) _steer(direction);
  }

  void _handleSwipe(DragEndDetails details) {
    final velocity = details.velocity.pixelsPerSecond;
    if (velocity.distance < 80) return;

    if (velocity.dx.abs() > velocity.dy.abs()) {
      _steer(velocity.dx > 0 ? Direction.right : Direction.left);
    } else {
      _steer(velocity.dy > 0 ? Direction.down : Direction.up);
    }
  }

  Widget? _buildBanner() {
    if (!_game.isOver) return null;

    final isRecord = _game.score >= _best && _game.score > 0;
    if (_game.hasWon) {
      return WinBanner(
        outcome: GameOutcome.won,
        message: 'Perfect run — you filled the board!',
        isNewRecord: isRecord,
        onPlayAgain: _newGame,
      );
    }
    return WinBanner(
      outcome: GameOutcome.lost,
      message: 'Game over',
      detail: 'Length ${_game.length} · Score ${_game.score}',
      isNewRecord: isRecord,
      onPlayAgain: _newGame,
    );
  }

  @override
  Widget build(BuildContext context) {
    return KeyboardListener(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: _handleKey,
      child: GameScaffold(
        title: 'Snake',
        rules: _rules,
        onRestart: _newGame,
        confirmRestart: _running && _game.score > 0,
        actions: [
          if (!_game.isOver)
            IconButton(
              icon: Icon(_running ? Icons.pause : Icons.play_arrow),
              tooltip: _running ? 'Pause' : 'Play',
              onPressed: _running ? _pause : _start,
            ),
        ],
        statusBar: ScoreBar(
          pills: [
            ScorePill.number(
              label: 'Score',
              value: _game.score,
              highlighted: true,
            ),
            ScorePill.number(label: 'Length', value: _game.length),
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
          child: Stack(
            children: [
              GameBoard(
                innerPadding: const EdgeInsets.all(Insets.xs),
                // New food grows in where it lands.
                child: FreshBuilder<Point>(
                  items: {_game.food},
                  duration: Motion.quick,
                  builder: (context, fresh, t, child) => CustomPaint(
                    painter: _SnakePainter(
                      game: _game,
                      foodGrowth: fresh.isEmpty ? 1 : t,
                      bodyColor: GameColors.successLight,
                      foodColor: GameColors.danger,
                      ink: ComicInk.of(context),
                      gridColor: GameSurface.of(
                        context,
                      ).gridLine.withValues(alpha: 0.25),
                    ),
                    child: child,
                  ),
                  child: const SizedBox.expand(),
                ),
              ),
              // A start prompt is clearer than a board that sits still.
              if (!_running && !_game.isOver)
                Positioned.fill(child: _StartOverlay(onStart: _start)),
            ],
          ),
        ),
        footer: Text(
          _running ? 'Swipe to steer.' : 'Swipe or press play to begin.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ),
    );
  }
}

/// Prompts the player before the run starts.
class _StartOverlay extends StatelessWidget {
  final VoidCallback onStart;

  const _StartOverlay({required this.onStart});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FilledButton.icon(
        onPressed: onStart,
        icon: const Icon(Icons.play_arrow),
        label: const Text('Start'),
      ),
    );
  }
}

/// Draws the snake, its food, and a faint grid.
///
/// Painted rather than built from widgets: at 20×20 that would be 400 widgets
/// rebuilt several times a second.
class _SnakePainter extends CustomPainter {
  /// How far the food has grown in, 0 to 1.
  final double foodGrowth;

  final SnakeGame game;
  final Color bodyColor;
  final Color foodColor;
  final Color gridColor;
  final ComicInk ink;

  const _SnakePainter({
    required this.ink,
    this.foodGrowth = 1,
    required this.game,
    required this.bodyColor,
    required this.foodColor,
    required this.gridColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cellWidth = size.width / game.cols;
    final cellHeight = size.height / game.rows;

    final grid = Paint()
      ..color = gridColor
      ..strokeWidth = 0.5;

    for (var c = 1; c < game.cols; c++) {
      final x = c * cellWidth;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (var r = 1; r < game.rows; r++) {
      final y = r * cellHeight;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }

    Rect cellRect(Point p, {double inset = 1}) {
      final (row, col) = p;
      return Rect.fromLTWH(
        col * cellWidth + inset,
        row * cellHeight + inset,
        cellWidth - inset * 2,
        cellHeight - inset * 2,
      );
    }

    final line = (cellWidth < cellHeight ? cellWidth : cellHeight) < 14
        ? 1.5
        : 2.0;

    // Food is an inked comic disc so it reads differently from the body.
    final foodRadius =
        ((cellWidth < cellHeight ? cellWidth : cellHeight) / 2 - 1.5) *
        foodGrowth;
    if (foodRadius > line) {
      ink.paintDisc(
        canvas,
        cellRect(game.food).center,
        foodRadius,
        fill: foodColor,
        width: line,
        depth: 1.5,
      );
    }

    // Inked segments, lightening toward the tail so the direction of travel
    // is obvious.
    final snake = game.snake;
    final tailColor = Color.lerp(bodyColor, const Color(0xFFFFFBF0), 0.55)!;
    for (var i = snake.length - 1; i >= 0; i--) {
      final t = snake.length == 1 ? 0.0 : i / snake.length;
      ink.paintTile(
        canvas,
        cellRect(snake[i], inset: 0.5),
        fill: Color.lerp(bodyColor, tailColor, t)!,
        radius: 3,
        width: line,
        depth: 0,
      );
    }

    _paintEyes(canvas, cellRect(snake.first));
  }

  /// Two eyes on the head, offset toward the direction of travel.
  void _paintEyes(Canvas canvas, Rect head) {
    final white = Paint()..color = const Color(0xFFFFFBF0);
    final pupil = Paint()..color = GameColors.ink;
    final radius = head.width * 0.13;
    final along = head.width * 0.2;
    final across = head.width * 0.22;

    final isVertical =
        game.direction == Direction.up || game.direction == Direction.down;
    final forward = switch (game.direction) {
      Direction.up || Direction.left => -along,
      Direction.down || Direction.right => along,
    };

    for (final side in [-across, across]) {
      final offset = isVertical ? Offset(side, forward) : Offset(forward, side);
      canvas.drawCircle(head.center + offset, radius, white);
      canvas.drawCircle(head.center + offset, radius * 0.55, pupil);
    }
  }

  @override
  bool shouldRepaint(_SnakePainter oldDelegate) => true;
}
