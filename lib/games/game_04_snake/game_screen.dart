import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum _Dir { up, down, left, right }

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const int _cols = 20;
  static const int _rows = 20;

  late List<(int, int)> _snake; // head first
  late (int, int) _food;
  _Dir _dir = _Dir.right;
  _Dir _nextDir = _Dir.right;
  bool _running = false;
  bool _over = false;
  int _score = 0;
  int _best = 0;
  Timer? _timer;
  final _random = Random();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _best = prefs.getInt('game_04_bestscore') ?? 0);
  }

  Future<void> _saveBest() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_04_bestscore', _best);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _focusNode.dispose();
    super.dispose();
  }

  void _newGame() {
    _timer?.cancel();
    _snake = [(10, 10), (10, 9), (10, 8)];
    _dir = _Dir.right;
    _nextDir = _Dir.right;
    _score = 0;
    _over = false;
    _running = false;
    _placeFood();
  }

  void _placeFood() {
    final occupied = _snake.toSet();
    (int, int) pos;
    do {
      pos = (_random.nextInt(_rows), _random.nextInt(_cols));
    } while (occupied.contains(pos));
    _food = pos;
  }

  void _start() {
    _running = true;
    _scheduleTick();
  }

  int get _intervalMs {
    final len = _snake.length;
    if (len < 10) return 200;
    if (len < 20) return 160;
    if (len < 35) return 130;
    return 100;
  }

  void _scheduleTick() {
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: _intervalMs), _tick);
  }

  void _tick() {
    if (!_running || _over) return;
    setState(() {
      _dir = _nextDir;
      final (hr, hc) = _snake.first;
      final (nr, nc) = switch (_dir) {
        _Dir.up => (hr - 1, hc),
        _Dir.down => (hr + 1, hc),
        _Dir.left => (hr, hc - 1),
        _Dir.right => (hr, hc + 1),
      };

      if (nr < 0 || nr >= _rows || nc < 0 || nc >= _cols || _snake.contains((nr, nc))) {
        _over = true;
        _running = false;
        if (_score > _best) { _best = _score; _saveBest(); }
        return;
      }

      _snake.insert(0, (nr, nc));
      if ((nr, nc) == _food) {
        _score += 10;
        _placeFood();
      } else {
        _snake.removeLast();
      }
    });
    _scheduleTick();
  }

  void _handleKey(KeyEvent e) {
    if (e is! KeyDownEvent) return;
    if (e.logicalKey == LogicalKeyboardKey.space) {
      if (_over) {
        setState(_newGame);
      } else if (!_running) {
        setState(_start);
      }
      return;
    }
    final newDir = switch (e.logicalKey) {
      LogicalKeyboardKey.arrowUp => _Dir.up,
      LogicalKeyboardKey.arrowDown => _Dir.down,
      LogicalKeyboardKey.arrowLeft => _Dir.left,
      LogicalKeyboardKey.arrowRight => _Dir.right,
      _ => null,
    };
    if (newDir == null) return;
    final blocked = switch (newDir) {
      _Dir.up => _dir == _Dir.down,
      _Dir.down => _dir == _Dir.up,
      _Dir.left => _dir == _Dir.right,
      _Dir.right => _dir == _Dir.left,
    };
    if (!blocked) {
      _nextDir = newDir;
      if (!_running && !_over) setState(_start);
    }
  }

  void _swipe(DragEndDetails d) {
    final dx = d.velocity.pixelsPerSecond.dx;
    final dy = d.velocity.pixelsPerSecond.dy;
    _Dir newDir;
    if (dx.abs() > dy.abs()) {
      newDir = dx > 0 ? _Dir.right : _Dir.left;
    } else {
      newDir = dy > 0 ? _Dir.down : _Dir.up;
    }
    final blocked = switch (newDir) {
      _Dir.up => _dir == _Dir.down,
      _Dir.down => _dir == _Dir.up,
      _Dir.left => _dir == _Dir.right,
      _Dir.right => _dir == _Dir.left,
    };
    if (!blocked) {
      setState(() {
        _nextDir = newDir;
        if (!_running && !_over) _start();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return KeyboardListener(
      focusNode: _focusNode..requestFocus(),
      onKeyEvent: _handleKey,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Snake'),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () => setState(_newGame),
            ),
          ],
        ),
        body: SafeArea(
          bottom: true,
          top: false,
          child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _Stat(label: 'SCORE', value: '$_score'),
                  _Stat(label: 'BEST', value: '$_best'),
                  _Stat(label: 'LENGTH', value: '${_snake.length}'),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: AspectRatio(
                  aspectRatio: _cols / _rows,
                  child: GestureDetector(
                    onHorizontalDragEnd: _swipe,
                    onVerticalDragEnd: _swipe,
                    onTap: () {
                      if (_over) {
                        setState(_newGame);
                      } else if (!_running) {
                        setState(_start);
                      }
                    },
                    child: CustomPaint(
                      painter: _SnakePainter(
                        snake: _snake,
                        food: _food,
                        rows: _rows,
                        cols: _cols,
                        snakeColor: cs.primary,
                        foodColor: Colors.redAccent,
                        bgColor: cs.surfaceContainerHighest,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            _DPad(
              onDir: (d) {
                final blocked = switch (d) {
                  _Dir.up => _dir == _Dir.down,
                  _Dir.down => _dir == _Dir.up,
                  _Dir.left => _dir == _Dir.right,
                  _Dir.right => _dir == _Dir.left,
                };
                if (!blocked) {
                  setState(() {
                    _nextDir = d;
                    if (!_running && !_over) _start();
                  });
                }
              },
            ),
            const SizedBox(height: 12),
            if (!_running && !_over)
              Text('Tap or swipe to start',
                  style: TextStyle(color: cs.onSurface.withValues(alpha: 0.5))),
            if (_over)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Column(
                  children: [
                    const Text('Game Over!',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    FilledButton(
                      onPressed: () => setState(_newGame),
                      child: const Text('Play Again'),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 8),
          ],
        ),
          ),
      ),
    );
  }
}

class _SnakePainter extends CustomPainter {
  final List<(int, int)> snake;
  final (int, int) food;
  final int rows, cols;
  final Color snakeColor, foodColor, bgColor;

  _SnakePainter({
    required this.snake,
    required this.food,
    required this.rows,
    required this.cols,
    required this.snakeColor,
    required this.foodColor,
    required this.bgColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cw = size.width / cols;
    final ch = size.height / rows;
    final gap = 1.0;

    canvas.drawRect(Offset.zero & size, Paint()..color = bgColor);

    final bgPaint = Paint()..color = bgColor.withValues(alpha: 0.3);
    for (var r = 0; r < rows; r++) {
      for (var c = 0; c < cols; c++) {
        canvas.drawRect(
          Rect.fromLTWH(c * cw + gap, r * ch + gap, cw - gap * 2, ch - gap * 2),
          bgPaint,
        );
      }
    }

    for (var i = 0; i < snake.length; i++) {
      final (r, c) = snake[i];
      final alpha = 1.0 - (i / snake.length) * 0.5;
      final paint = Paint()
        ..color = snakeColor.withValues(alpha: alpha)
        ..style = PaintingStyle.fill;
      final rr = RRect.fromRectAndRadius(
        Rect.fromLTWH(c * cw + gap, r * ch + gap, cw - gap * 2, ch - gap * 2),
        const Radius.circular(3),
      );
      canvas.drawRRect(rr, paint);
      if (i == 0) {
        canvas.drawRRect(
          rr,
          Paint()
            ..color = Colors.white.withValues(alpha: 0.3)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5,
        );
      }
    }

    final (fr, fc) = food;
    final foodPaint = Paint()..color = foodColor;
    canvas.drawOval(
      Rect.fromLTWH(
        fc * cw + gap + 2,
        fr * ch + gap + 2,
        cw - gap * 2 - 4,
        ch - gap * 2 - 4,
      ),
      foodPaint,
    );
  }

  @override
  bool shouldRepaint(_SnakePainter old) => true;
}

class _DPad extends StatelessWidget {
  final void Function(_Dir) onDir;
  const _DPad({required this.onDir});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconButton.filledTonal(
          icon: const Icon(Icons.keyboard_arrow_up),
          onPressed: () => onDir(_Dir.up),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton.filledTonal(
              icon: const Icon(Icons.keyboard_arrow_left),
              onPressed: () => onDir(_Dir.left),
            ),
            const SizedBox(width: 48),
            IconButton.filledTonal(
              icon: const Icon(Icons.keyboard_arrow_right),
              onPressed: () => onDir(_Dir.right),
            ),
          ],
        ),
        IconButton.filledTonal(
          icon: const Icon(Icons.keyboard_arrow_down),
          onPressed: () => onDir(_Dir.down),
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  final String label, value;
  const _Stat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white54)),
        Text(value,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
