import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Yin-Yang: color every cell black or white so that:
//   1. Both colors form a single connected region (orthogonally).
//   2. No 2×2 square is all the same color.
// Some cells are pre-filled as clues.

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_62_wins';
  static const _n = 6;
  int _wins = 0;

  late List<List<int>> _given;   // 0=white, 1=black, -1=empty
  late List<List<int>> _board;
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
    _generatePuzzle();
  }

  bool _isConnected(List<List<int>> grid, int color) {
    int sr = -1, sc = -1;
    int count = 0;
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (grid[r][c] == color) {
          count++;
          if (sr == -1) { sr = r; sc = c; }
        }
      }
    }
    if (count == 0) return true;
    final visited = List.generate(_n, (_) => List.filled(_n, false));
    final queue = [[sr, sc]];
    visited[sr][sc] = true;
    int found = 1;
    while (queue.isNotEmpty) {
      final cur = queue.removeLast();
      for (final d in const [[-1,0],[1,0],[0,-1],[0,1]]) {
        final nr = cur[0]+d[0], nc = cur[1]+d[1];
        if (nr<0||nr>=_n||nc<0||nc>=_n||visited[nr][nc]||grid[nr][nc]!=color) continue;
        visited[nr][nc] = true;
        found++;
        queue.add([nr, nc]);
      }
    }
    return found == count;
  }

  bool _noTwoByTwo(List<List<int>> grid) {
    for (int r = 0; r < _n - 1; r++) {
      for (int c = 0; c < _n - 1; c++) {
        final v = grid[r][c];
        if (v >= 0 && grid[r+1][c] == v && grid[r][c+1] == v && grid[r+1][c+1] == v) return false;
      }
    }
    return true;
  }

  bool _isValid(List<List<int>> grid) =>
      _isConnected(grid, 0) && _isConnected(grid, 1) && _noTwoByTwo(grid);

  void _generatePuzzle() {
    List<List<int>> solution = List.generate(_n, (r) => List.generate(_n, (c) => (r+c) % 2));

    for (int attempt = 0; attempt < 100; attempt++) {
      final grid = List.generate(_n, (_) => List.generate(_n, (_) => _rng.nextBool() ? 1 : 0));
      for (int iter = 0; iter < 200; iter++) {
        bool ok = true;
        for (int r = 0; r < _n - 1; r++) {
          for (int c = 0; c < _n - 1; c++) {
            final v = grid[r][c];
            if (grid[r+1][c]==v && grid[r][c+1]==v && grid[r+1][c+1]==v) {
              final pick = _rng.nextInt(4);
              if (pick == 0) { grid[r][c] = 1 - v; }
              else if (pick == 1) { grid[r+1][c] = 1 - v; }
              else if (pick == 2) { grid[r][c+1] = 1 - v; }
              else { grid[r+1][c+1] = 1 - v; }
              ok = false;
            }
          }
        }
        if (ok) break;
      }
      if (_isValid(grid)) { solution = grid; break; }
    }

    _given = List.generate(_n, (_) => List.filled(_n, -1));
    final cells = [for (int r=0;r<_n;r++) for (int c=0;c<_n;c++) [r,c]]..shuffle(_rng);
    final reveal = max(8, (_n * _n * 0.3).round());
    for (int i = 0; i < reveal; i++) {
      _given[cells[i][0]][cells[i][1]] = solution[cells[i][0]][cells[i][1]];
    }
    _board = List.generate(_n, (r) => List.of(_given[r]));
  }

  void _tapCell(int r, int c) {
    if (_won || _given[r][c] != -1) return;
    setState(() {
      final cur = _board[r][c];
      _board[r][c] = cur == -1 ? 0 : cur == 0 ? 1 : -1;
      _checkWin();
    });
  }

  void _checkWin() {
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_board[r][c] == -1) return;
      }
    }
    if (!_isValid(_board)) return;
    _won = true;
    _wins++;
    _saveWins();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Yin-Yang'),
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
              'Tap to cycle: empty → white → black → empty. Both colors must be connected; no 2×2 block of one color.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey[700]),
            ),
          ),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(padding: const EdgeInsets.all(16), child: _buildGrid()),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
        ),
    );
  }

  Widget _buildGrid() {
    return LayoutBuilder(builder: (_, constraints) {
      final cell = constraints.maxWidth / _n;
      return GestureDetector(
        onTapUp: (d) {
          final c = (d.localPosition.dx / cell).floor().clamp(0, _n - 1);
          final r = (d.localPosition.dy / cell).floor().clamp(0, _n - 1);
          _tapCell(r, c);
        },
        child: CustomPaint(
          size: Size(constraints.maxWidth, constraints.maxWidth),
          painter: _YinYangPainter(n: _n, board: _board, given: _given),
        ),
      );
    });
  }
}

class _YinYangPainter extends CustomPainter {
  final int n;
  final List<List<int>> board, given;
  _YinYangPainter({required this.n, required this.board, required this.given});

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / n;
    final paint = Paint();
    for (int r = 0; r < n; r++) {
      for (int c = 0; c < n; c++) {
        final v = board[r][c];
        final isGiven = given[r][c] != -1;
        paint
          ..color = v == 1 ? Colors.black : v == 0 ? Colors.white : Colors.grey[300]!
          ..style = PaintingStyle.fill;
        canvas.drawRect(Rect.fromLTWH(c*cell, r*cell, cell, cell), paint);
        if (isGiven) {
          paint.color = Colors.blue.withValues(alpha: 0.25);
          canvas.drawRect(Rect.fromLTWH(c*cell+2, r*cell+2, cell-4, cell-4), paint);
        }
      }
    }
    paint..color = Colors.grey[500]!..strokeWidth = 1..style = PaintingStyle.stroke;
    for (int i = 0; i <= n; i++) {
      canvas.drawLine(Offset(i*cell, 0), Offset(i*cell, size.height), paint);
      canvas.drawLine(Offset(0, i*cell), Offset(size.width, i*cell), paint);
    }
  }

  @override
  bool shouldRepaint(_YinYangPainter old) => true;
}
