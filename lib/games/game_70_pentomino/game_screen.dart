import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Pentomino Fit: place a subset of pentominoes to fill a 5×10 rectangle.
// Player selects a piece then taps a cell to place it.

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_70_wins';
  static const _rows = 5;
  static const _cols = 10;
  int _wins = 0;

  static const _pentominoes = {
    'F': [[0,1],[0,2],[1,0],[1,1],[2,1]],
    'I': [[0,0],[1,0],[2,0],[3,0],[4,0]],
    'L': [[0,0],[1,0],[2,0],[3,0],[3,1]],
    'P': [[0,0],[0,1],[1,0],[1,1],[2,0]],
    'N': [[0,1],[1,0],[1,1],[2,0],[3,0]],
    'T': [[0,0],[0,1],[0,2],[1,1],[2,1]],
    'U': [[0,0],[0,2],[1,0],[1,1],[1,2]],
    'V': [[0,0],[1,0],[2,0],[2,1],[2,2]],
    'W': [[0,0],[1,0],[1,1],[2,1],[2,2]],
    'X': [[0,1],[1,0],[1,1],[1,2],[2,1]],
    'Y': [[0,1],[1,0],[1,1],[2,1],[3,1]],
    'Z': [[0,0],[0,1],[1,1],[2,1],[2,2]],
  };

  static const _colors = [
    Color(0xFFE53935), Color(0xFF43A047), Color(0xFF1E88E5),
    Color(0xFFFB8C00), Color(0xFF8E24AA), Color(0xFF00ACC1),
    Color(0xFFFFD600), Color(0xFF6D4C41), Color(0xFF546E7A),
    Color(0xFFAD1457), Color(0xFF00897B), Color(0xFF3949AB),
  ];

  late List<List<int>> _board; // -1=empty, 0..11=piece index
  late List<String> _pieceNames;
  late List<bool> _placed;
  int? _selected;
  bool _won = false;

  @override
  void initState() {
    super.initState();
    _loadWins();
    _newGame();
  }

  Future<void> _loadWins() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _wins = p.getInt(_prefsKey) ?? 0);
  }

  Future<void> _saveWins() async {
    final p = await SharedPreferences.getInstance();
    await p.setInt(_prefsKey, _wins);
  }

  void _newGame() {
    _won = false;
    _selected = null;
    _board = List.generate(_rows, (_) => List.filled(_cols, -1));
    _pieceNames = _pentominoes.keys.toList();
    _placed = List.filled(_pieceNames.length, false);
  }

  List<List<int>> _getShape(int idx) {
    return _pentominoes[_pieceNames[idx]]!
        .map((c) => List<int>.from(c))
        .toList();
  }

  bool _canPlace(List<List<int>> shape, int row, int col) {
    for (final cell in shape) {
      final r = row + cell[0], c = col + cell[1];
      if (r < 0 || r >= _rows || c < 0 || c >= _cols) return false;
      if (_board[r][c] != -1) return false;
    }
    return true;
  }

  void _tapCell(int row, int col) {
    if (_won || _selected == null) return;
    final idx = _selected!;
    final shape = _getShape(idx);
    if (!_canPlace(shape, row, col)) return;
    setState(() {
      for (final cell in shape) { _board[row+cell[0]][col+cell[1]] = idx; }
      _placed[idx] = true;
      _selected = null;
      _checkWin();
    });
  }

  void _removeAt(int row, int col) {
    final idx = _board[row][col];
    if (idx == -1) return;
    setState(() {
      for (int r = 0; r < _rows; r++) {
        for (int c = 0; c < _cols; c++) {
          if (_board[r][c] == idx) _board[r][c] = -1;
        }
      }
      _placed[idx] = false;
    });
  }

  void _checkWin() {
    for (int r = 0; r < _rows; r++) {
      for (int c = 0; c < _cols; c++) {
        if (_board[r][c] == -1) return;
      }
    }
    _won = true;
    _wins++;
    _saveWins();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pentomino Fit'),
        actions: [
          Center(child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text('Wins: $_wins', style: const TextStyle(fontSize: 16)))),
          IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame)),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          if (_won)
            Container(color: Colors.green, width: double.infinity,
                padding: const EdgeInsets.all(8),
                child: const Text('Solved! 🎉', textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              'Select a piece below, tap the grid to place it. Long-press a placed piece to remove it.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey[700]),
            ),
          ),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: _buildGrid(),
              ),
            ),
          ),
          _buildTray(),
          const SizedBox(height: 8),
        ],
      ),
        ),
    );
  }

  Widget _buildGrid() {
    return LayoutBuilder(builder: (_, constraints) {
      final cellW = constraints.maxWidth / _cols;
      final cellH = cellW; // square cells
      final gridH = cellH * _rows;
      return GestureDetector(
        onTapUp: (d) {
          final c = (d.localPosition.dx / cellW).floor().clamp(0, _cols - 1);
          final r = (d.localPosition.dy / cellH).floor().clamp(0, _rows - 1);
          _tapCell(r, c);
        },
        onLongPressStart: (d) {
          final c = (d.localPosition.dx / cellW).floor().clamp(0, _cols - 1);
          final r = (d.localPosition.dy / cellH).floor().clamp(0, _rows - 1);
          _removeAt(r, c);
        },
        child: CustomPaint(
          size: Size(constraints.maxWidth, gridH),
          painter: _PentoBoardPainter(
            rows: _rows, cols: _cols, board: _board, colors: _colors,
          ),
        ),
      );
    });
  }

  Widget _buildTray() {
    return SizedBox(
      height: 90,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        children: List.generate(_pieceNames.length, (i) {
          final placed = _placed[i];
          final selected = _selected == i;
          final shape = _getShape(i);
          int maxR = 0, maxC = 0;
          for (final cell in shape) {
            if (cell[0] > maxR) maxR = cell[0];
            if (cell[1] > maxC) maxC = cell[1];
          }
          const cs = 11.0;
          return GestureDetector(
            onTap: placed ? null : () => setState(() => _selected = selected ? null : i),
            child: Container(
              margin: const EdgeInsets.all(4),
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                border: Border.all(
                  color: selected ? Colors.orange : Colors.grey,
                  width: selected ? 2 : 1,
                ),
                borderRadius: BorderRadius.circular(6),
                color: placed ? Colors.grey[300] : _colors[i % _colors.length].withValues(alpha: 0.15),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(_pieceNames[i], style: const TextStyle(fontSize: 10)),
                  SizedBox(
                    width: (maxC + 1) * cs,
                    height: (maxR + 1) * cs,
                    child: CustomPaint(
                      painter: _MiniShapePainter(shape: shape, color: _colors[i % _colors.length], cellSize: cs),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _PentoBoardPainter extends CustomPainter {
  final int rows, cols;
  final List<List<int>> board;
  final List<Color> colors;
  _PentoBoardPainter({required this.rows, required this.cols, required this.board, required this.colors});

  @override
  void paint(Canvas canvas, Size size) {
    final cellW = size.width / cols;
    final cellH = size.height / rows;
    final paint = Paint();
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        final idx = board[r][c];
        paint
          ..color = idx >= 0 ? colors[idx % colors.length].withValues(alpha: 0.85) : Colors.grey[200]!
          ..style = PaintingStyle.fill;
        canvas.drawRRect(
          RRect.fromRectAndRadius(Rect.fromLTWH(c*cellW+1, r*cellH+1, cellW-2, cellH-2), const Radius.circular(3)),
          paint,
        );
      }
    }
    paint..color = Colors.grey[400]!..strokeWidth = 0.5..style = PaintingStyle.stroke;
    for (int i = 0; i <= rows; i++) {
      canvas.drawLine(Offset(0, i*cellH), Offset(size.width, i*cellH), paint);
    }
    for (int i = 0; i <= cols; i++) {
      canvas.drawLine(Offset(i*cellW, 0), Offset(i*cellW, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(_PentoBoardPainter old) => true;
}

class _MiniShapePainter extends CustomPainter {
  final List<List<int>> shape;
  final Color color;
  final double cellSize;
  _MiniShapePainter({required this.shape, required this.color, required this.cellSize});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color..style = PaintingStyle.fill;
    for (final cell in shape) {
      canvas.drawRect(Rect.fromLTWH(cell[1]*cellSize, cell[0]*cellSize, cellSize-1, cellSize-1), paint);
    }
  }

  @override
  bool shouldRepaint(_MiniShapePainter old) => false;
}
