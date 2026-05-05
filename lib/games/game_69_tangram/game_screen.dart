import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Tangram: place 7 classic tangram pieces to fill a silhouette.
// Simplified: pieces snap to a grid. Tap a piece then tap destination.

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_69_wins';
  int _wins = 0;

  // Grid is 8×8. Pieces are defined as sets of (r,c) cells.
  static const _pieceShapes = [
    // 0: large triangle 1 (4 cells diagonal)
    [[0,0],[0,1],[1,0],[1,1],[2,0],[2,1],[3,0]], // 7 cells approx
    // Actually use simpler shapes:
    [[0,0],[0,1],[1,0]], // small triangle
    [[0,0],[0,1],[1,1]], // small triangle 2
    [[0,0],[0,1],[0,2],[1,1]], // T-ish
    [[0,0],[1,0],[1,1],[2,1]], // S-ish
    [[0,1],[1,0],[1,1],[2,0]], // Z-ish
    [[0,0],[0,1],[1,0],[1,1]], // square
  ];

  static const _colors = [
    Color(0xFFE53935), Color(0xFF43A047), Color(0xFF1E88E5),
    Color(0xFFFB8C00), Color(0xFF8E24AA), Color(0xFF00ACC1), Color(0xFFFFD600),
  ];

  static const _gridSize = 8;
  late List<List<int>> _board; // -1=empty, 0-6=piece index
  late List<_PiecePlacement> _placements;
  late List<List<int>> _solution;
  int? _selectedPiece;
  bool _won = false;
  final _rng = Random();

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
    _selectedPiece = null;
    _generatePuzzle();
  }

  void _generatePuzzle() {
    _board = List.generate(_gridSize, (_) => List.filled(_gridSize, -1));
    _solution = List.generate(_gridSize, (_) => List.filled(_gridSize, -1));
    _placements = List.generate(7, (i) => _PiecePlacement(pieceIdx: i, r: 0, c: 0, placed: false));

    // Place pieces randomly on the solution board
    final cells = [for (int r=0;r<_gridSize;r++) for (int c=0;c<_gridSize;c++) [r,c]]..shuffle(_rng);
    for (int i = 0; i < _pieceShapes.length; i++) {
      for (final origin in cells) {
        final or_ = origin[0], oc = origin[1];
        final shape = _pieceShapes[i];
        bool fits = true;
        for (final cell in shape) {
          final nr = or_+cell[0], nc = oc+cell[1];
          if (nr>=_gridSize||nc>=_gridSize||_solution[nr][nc]!=-1) { fits=false; break; }
        }
        if (fits) {
          for (final cell in shape) { _solution[or_+cell[0]][oc+cell[1]] = i; }
          break;
        }
      }
    }
  }

  void _tapBoard(int r, int c) {
    if (_won || _selectedPiece == null) return;
    final pi = _selectedPiece!;
    final shape = _pieceShapes[pi];
    // Check fit
    bool fits = true;
    for (final cell in shape) {
      final nr = r+cell[0], nc = c+cell[1];
      if (nr>=_gridSize||nc>=_gridSize||_board[nr][nc]!=-1) { fits=false; break; }
    }
    if (!fits) return;
    setState(() {
      for (final cell in shape) { _board[r+cell[0]][c+cell[1]] = pi; }
      _placements[pi] = _PiecePlacement(pieceIdx: pi, r: r, c: c, placed: true);
      _selectedPiece = null;
      _checkWin();
    });
  }

  void _checkWin() {
    for (int r = 0; r < _gridSize; r++) {
      for (int c = 0; c < _gridSize; c++) {
        if (_solution[r][c] != -1 && _board[r][c] != _solution[r][c]) return;
      }
    }
    // Check all pieces placed
    if (_placements.any((p) => !p.placed)) return;
    _won = true;
    _wins++;
    _saveWins();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tangram'),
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
              'Select a piece below, then tap where to place it on the grid.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey[700]),
            ),
          ),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(padding: const EdgeInsets.all(8), child: _buildGrid()),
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
      final cell = constraints.maxWidth / _gridSize;
      return GestureDetector(
        onTapUp: (d) {
          final c = (d.localPosition.dx / cell).floor().clamp(0, _gridSize - 1);
          final r = (d.localPosition.dy / cell).floor().clamp(0, _gridSize - 1);
          _tapBoard(r, c);
        },
        child: CustomPaint(
          size: Size(constraints.maxWidth, constraints.maxWidth),
          painter: _TangramBoardPainter(
            size: _gridSize, board: _board, solution: _solution, colors: _colors,
          ),
        ),
      );
    });
  }

  Widget _buildTray() {
    return SizedBox(
      height: 80,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        children: List.generate(7, (i) {
          final placed = _placements[i].placed;
          final selected = _selectedPiece == i;
          return GestureDetector(
            onTap: placed ? null : () => setState(() => _selectedPiece = selected ? null : i),
            child: Container(
              margin: const EdgeInsets.all(4),
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                border: Border.all(color: selected ? Colors.orange : Colors.grey, width: selected ? 2 : 1),
                borderRadius: BorderRadius.circular(6),
                color: placed ? Colors.grey[300] : _colors[i].withValues(alpha: 0.15),
              ),
              child: _buildMiniPiece(i),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildMiniPiece(int i) {
    final shape = _pieceShapes[i];
    int maxR = 0, maxC = 0;
    for (final cell in shape) {
      if (cell[0] > maxR) maxR = cell[0];
      if (cell[1] > maxC) maxC = cell[1];
    }
    final cellSize = 10.0;
    return SizedBox(
      width: (maxC + 1) * cellSize,
      height: (maxR + 1) * cellSize,
      child: CustomPaint(
        painter: _MiniPiecePainter(shape: shape, color: _colors[i], cellSize: cellSize),
      ),
    );
  }
}

class _PiecePlacement {
  final int pieceIdx, r, c;
  final bool placed;
  _PiecePlacement({required this.pieceIdx, required this.r, required this.c, required this.placed});
}

class _TangramBoardPainter extends CustomPainter {
  final int size;
  final List<List<int>> board, solution;
  final List<Color> colors;
  _TangramBoardPainter({required this.size, required this.board, required this.solution, required this.colors});

  @override
  void paint(Canvas canvas, Size s) {
    final cell = s.width / size;
    final paint = Paint();

    for (int r = 0; r < size; r++) {
      for (int c = 0; c < size; c++) {
        final inSol = solution[r][c] != -1;
        final placed = board[r][c] != -1;
        paint
          ..color = placed ? colors[board[r][c] % colors.length].withValues(alpha: 0.85)
              : inSol ? Colors.grey[300]!
              : Colors.white
          ..style = PaintingStyle.fill;
        canvas.drawRect(Rect.fromLTWH(c*cell, r*cell, cell, cell), paint);
      }
    }
    paint..color = Colors.grey[400]!..strokeWidth = 0.5..style = PaintingStyle.stroke;
    for (int i = 0; i <= size; i++) {
      canvas.drawLine(Offset(i*cell, 0), Offset(i*cell, s.height), paint);
      canvas.drawLine(Offset(0, i*cell), Offset(s.width, i*cell), paint);
    }
  }

  @override
  bool shouldRepaint(_TangramBoardPainter old) => true;
}

class _MiniPiecePainter extends CustomPainter {
  final List<List<int>> shape;
  final Color color;
  final double cellSize;
  _MiniPiecePainter({required this.shape, required this.color, required this.cellSize});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color..style = PaintingStyle.fill;
    for (final cell in shape) {
      canvas.drawRect(Rect.fromLTWH(cell[1]*cellSize, cell[0]*cellSize, cellSize-1, cellSize-1), paint);
    }
  }

  @override
  bool shouldRepaint(_MiniPiecePainter old) => false;
}
