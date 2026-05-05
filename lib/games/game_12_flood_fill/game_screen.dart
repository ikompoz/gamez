import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const int _size = 12;
  static const int _numColors = 6;
  static const int _maxMoves = 25;
  static const List<Color> _colors = [
    Color(0xFFE53935),
    Color(0xFF1E88E5),
    Color(0xFF43A047),
    Color(0xFFFDD835),
    Color(0xFFFB8C00),
    Color(0xFF8E24AA),
  ];

  late List<List<int>> _grid;
  late Set<int> _owned;
  int _moves = 0;
  bool _won = false;
  bool _lost = false;
  int _bestScore = 0;
  final _rng = Random();

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _bestScore = prefs.getInt('game_12_bestscore') ?? 0);
  }

  Future<void> _saveBest(int score) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_12_bestscore', score);
  }

  void _newGame() {
    _grid = List.generate(_size, (_) => List.generate(_size, (_) => _rng.nextInt(_numColors)));
    _owned = {0};
    _moves = 0;
    _won = false;
    _lost = false;
    _expandOwned(_grid[0][0]);
  }

  int _idx(int r, int c) => r * _size + c;

  void _expandOwned(int color) {
    final queue = List<int>.from(_owned);
    while (queue.isNotEmpty) {
      final idx = queue.removeLast();
      final r = idx ~/ _size;
      final c = idx % _size;
      for (final delta in [[-1, 0], [1, 0], [0, -1], [0, 1]]) {
        final nr = r + delta[0];
        final nc = c + delta[1];
        if (nr < 0 || nr >= _size || nc < 0 || nc >= _size) continue;
        final nIdx = _idx(nr, nc);
        if (!_owned.contains(nIdx) && _grid[nr][nc] == color) {
          _owned.add(nIdx);
          queue.add(nIdx);
        }
      }
    }
  }

  void _flood(int colorIdx) {
    if (_won || _lost) return;
    final currentColor = _grid[0][0];
    if (colorIdx == currentColor) return;

    setState(() {
      _moves++;
      for (final idx in _owned) {
        final r = idx ~/ _size;
        final c = idx % _size;
        _grid[r][c] = colorIdx;
      }
      _expandOwned(colorIdx);

      if (_owned.length == _size * _size) {
        _won = true;
        if (_bestScore == 0 || _moves < _bestScore) {
          _bestScore = _moves;
          _saveBest(_moves);
        }
      } else if (_moves >= _maxMoves) {
        _lost = true;
      }
    });

    if (_won || _lost) {
      Future.delayed(const Duration(milliseconds: 300), _showEndDialog);
    }
  }

  void _showEndDialog() {
    if (!mounted) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: Text(_won ? 'You win!' : 'Out of moves!'),
        content: Text(
          _won
              ? 'Flooded in $_moves moves!${_moves == _bestScore ? "\nNew Best!" : _bestScore > 0 ? "\nBest: $_bestScore" : ""}'
              : 'You used all $_maxMoves moves.\nTry again!',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(_newGame);
            },
            child: const Text('Play Again'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final movesLeft = _maxMoves - _moves;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flood Fill'),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Center(
              child: Text(
                'Moves: $_moves / $_maxMoves${_bestScore > 0 ? "  Best: $_bestScore" : ""}',
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
          IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame)),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Text(
              _won ? 'Flooded! 🎉' : _lost ? 'Out of moves!' : '$movesLeft moves left',
              style: TextStyle(
                fontSize: 16,
                color: _won ? Colors.greenAccent : _lost ? Colors.redAccent : Colors.white70,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: CustomPaint(
                    painter: _GridPainter(
                      grid: _grid,
                      owned: _owned,
                      colors: _colors,
                      size: _size,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(_numColors, (i) => GestureDetector(
                onTap: () => _flood(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 100),
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: _colors[i],
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _grid[0][0] == i ? Colors.white : Colors.white30,
                      width: _grid[0][0] == i ? 3 : 1,
                    ),
                    boxShadow: [BoxShadow(color: _colors[i].withAlpha(80), blurRadius: 6)],
                  ),
                ),
              )),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
        ),
    );
  }
}

class _GridPainter extends CustomPainter {
  final List<List<int>> grid;
  final Set<int> owned;
  final List<Color> colors;
  final int size;

  _GridPainter({required this.grid, required this.owned, required this.colors, required this.size});

  @override
  void paint(Canvas canvas, Size canvasSize) {
    final cellW = canvasSize.width / size;
    final cellH = canvasSize.height / size;
    final paint = Paint();

    for (int r = 0; r < size; r++) {
      for (int c = 0; c < size; c++) {
        final idx = r * size + c;
        final baseColor = colors[grid[r][c]];
        paint.color = owned.contains(idx) ? baseColor : baseColor.withAlpha(200);
        final rect = Rect.fromLTWH(c * cellW + 1, r * cellH + 1, cellW - 2, cellH - 2);
        final rRect = RRect.fromRectAndRadius(rect, const Radius.circular(2));
        canvas.drawRRect(rRect, paint);
        if (owned.contains(idx)) {
          paint.color = Colors.white.withAlpha(40);
          paint.style = PaintingStyle.stroke;
          paint.strokeWidth = 1;
          canvas.drawRRect(rRect, paint);
          paint.style = PaintingStyle.fill;
        }
      }
    }
  }

  @override
  bool shouldRepaint(_GridPainter old) => true;
}
