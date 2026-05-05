import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Block Puzzle: drag polyomino pieces onto a 8×8 grid. When a row or column
// is fully filled it clears. Score points. Game ends when no piece fits.

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_68_best';
  static const _size = 8;
  int _best = 0;
  int _score = 0;

  late List<List<int>> _grid; // 0=empty, 1=filled
  late List<List<List<int>>?> _pieces; // 3 current pieces, null=used
  bool _gameOver = false;
  final _rng = Random();

  static const _allPieces = [
    [[1,1,1]], // horizontal 3
    [[1],[1],[1]], // vertical 3
    [[1,1],[1,1]], // square
    [[1,1,1,1]], // horizontal 4
    [[1],[1],[1],[1]], // vertical 4
    [[1,1,1],[1,0,0]], // L
    [[1,1,1],[0,0,1]], // J
    [[1,1,0],[0,1,1]], // S
    [[0,1,1],[1,1,0]], // Z
    [[0,1,0],[1,1,1]], // T
    [[1,1],[1,0]], // small L
    [[1,1],[0,1]], // small J
    [[1]], // single
    [[1,1]], // domino H
    [[1],[1]], // domino V
  ];

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _best = p.getInt(_prefsKey) ?? 0);
  }

  Future<void> _saveBest() async {
    final p = await SharedPreferences.getInstance();
    await p.setInt(_prefsKey, _best);
  }

  void _newGame() {
    _grid = List.generate(_size, (_) => List.filled(_size, 0));
    _score = 0;
    _gameOver = false;
    _dealPieces();
  }

  void _dealPieces() {
    _pieces = List.generate(3, (_) {
      final shape = _allPieces[_rng.nextInt(_allPieces.length)];
      return shape.map((r) => List<int>.from(r)).toList();
    });
  }

  bool _canPlace(List<List<int>> piece, int row, int col) {
    for (int r = 0; r < piece.length; r++) {
      for (int c = 0; c < piece[r].length; c++) {
        if (piece[r][c] == 0) continue;
        final gr = row + r, gc = col + c;
        if (gr < 0 || gr >= _size || gc < 0 || gc >= _size) return false;
        if (_grid[gr][gc] != 0) return false;
      }
    }
    return true;
  }

  void _placePiece(int pieceIdx, int row, int col) {
    final piece = _pieces[pieceIdx]!;
    if (!_canPlace(piece, row, col)) return;
    setState(() {
      for (int r = 0; r < piece.length; r++) {
        for (int c = 0; c < piece[r].length; c++) {
          if (piece[r][c] == 1) _grid[row+r][col+c] = 1;
        }
      }
      _pieces[pieceIdx] = null;
      _clearLines();
      if (_pieces.every((p) => p == null)) _dealPieces();
      _checkGameOver();
    });
  }

  void _clearLines() {
    final rowsToClear = <int>[];
    final colsToClear = <int>[];
    for (int r = 0; r < _size; r++) {
      if (_grid[r].every((v) => v == 1)) rowsToClear.add(r);
    }
    for (int c = 0; c < _size; c++) {
      if (List.generate(_size, (r) => _grid[r][c]).every((v) => v == 1)) colsToClear.add(c);
    }
    for (final r in rowsToClear) {
      for (int c = 0; c < _size; c++) { _grid[r][c] = 0; }
    }
    for (final c in colsToClear) {
      for (int r = 0; r < _size; r++) { _grid[r][c] = 0; }
    }
    _score += rowsToClear.length * _size + colsToClear.length * _size;
    if (_score > _best) { _best = _score; _saveBest(); }
  }

  void _checkGameOver() {
    for (int i = 0; i < 3; i++) {
      final piece = _pieces[i];
      if (piece == null) continue;
      for (int r = 0; r < _size; r++) {
        for (int c = 0; c < _size; c++) {
          if (_canPlace(piece, r, c)) return;
        }
      }
    }
    _gameOver = true;
  }

  static const _pieceColors = [
    Color(0xFF1976D2), Color(0xFF388E3C), Color(0xFFD32F2F),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Block Puzzle'),
        actions: [
          Center(child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text('Best: $_best', style: const TextStyle(fontSize: 16)))),
          IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame)),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text('Score: $_score', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ]),
          ),
          if (_gameOver)
            Container(color: Colors.red[700], width: double.infinity,
                padding: const EdgeInsets.all(8),
                child: const Text('Game Over! Tap ↺ to restart.', textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: _buildBoard(),
                ),
              ),
            ),
          ),
          if (!_gameOver) _buildPieceTray(),
          const SizedBox(height: 8),
        ],
      ),
        ),
    );
  }

  Widget _buildBoard() {
    return LayoutBuilder(builder: (_, constraints) {
      final cell = constraints.maxWidth / _size;
      return Stack(children: [
        CustomPaint(
          size: Size(constraints.maxWidth, constraints.maxWidth),
          painter: _BlockBoardPainter(size: _size, grid: _grid, cell: cell),
        ),
      ]);
    });
  }

  Widget _buildPieceTray() {
    return SizedBox(
      height: 100,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(3, (i) {
          final piece = _pieces[i];
          if (piece == null) return const SizedBox(width: 80);
          return GestureDetector(
            onTap: () {
              for (int r = 0; r < _size; r++) {
                for (int c = 0; c < _size; c++) {
                  if (_canPlace(piece, r, c)) {
                    _placePiece(i, r, c);
                    return;
                  }
                }
              }
            },
            child: _buildPieceWidget(piece, _pieceColors[i], 14),
          );
        }),
      ),
    );
  }

  Widget _buildPieceWidget(List<List<int>> piece, Color color, double cellSize) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: piece.map((row) => Row(
        mainAxisSize: MainAxisSize.min,
        children: row.map((v) => Container(
          width: cellSize, height: cellSize,
          decoration: BoxDecoration(
            color: v == 1 ? color : Colors.transparent,
            border: v == 1 ? Border.all(color: Colors.white, width: 0.5) : null,
          ),
        )).toList(),
      )).toList(),
    );
  }
}

class _BlockBoardPainter extends CustomPainter {
  final int size;
  final List<List<int>> grid;
  final double cell;
  _BlockBoardPainter({required this.size, required this.grid, required this.cell});

  @override
  void paint(Canvas canvas, Size s) {
    final paint = Paint();
    for (int r = 0; r < size; r++) {
      for (int c = 0; c < size; c++) {
        paint
          ..color = grid[r][c] == 1 ? Colors.blue[700]! : Colors.grey[200]!
          ..style = PaintingStyle.fill;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(c*cell+1, r*cell+1, cell-2, cell-2),
            const Radius.circular(3),
          ),
          paint,
        );
      }
    }
    paint..color = Colors.grey[400]!..strokeWidth = 0.5..style = PaintingStyle.stroke;
    for (int i = 0; i <= size; i++) {
      canvas.drawLine(Offset(i*cell, 0), Offset(i*cell, s.height), paint);
      canvas.drawLine(Offset(0, i*cell), Offset(s.width, i*cell), paint);
    }
  }

  @override
  bool shouldRepaint(_BlockBoardPainter old) => true;
}
