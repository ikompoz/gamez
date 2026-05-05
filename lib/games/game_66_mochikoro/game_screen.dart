import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Mochikoro (Heyawake-lite): shade cells so that:
//   - Each rectangular white island contains exactly one number clue
//     equal to the island's area.
//   - Shaded cells are all orthogonally connected.
//   - No 2×2 block of shaded cells.

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_66_wins';
  static const _n = 6;
  int _wins = 0;

  late List<List<int>> _clues;    // number clue at cell, or -1
  late List<List<int>> _solution; // 0=white island, 1=shaded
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

  void _generatePuzzle() {
    _solution = List.generate(_n, (_) => List.filled(_n, 1)); // start all shaded
    _clues = List.generate(_n, (_) => List.filled(_n, -1));

    // Place random white rectangles
    final rng = _rng;
    for (int attempt = 0; attempt < 20; attempt++) {
      final r1 = rng.nextInt(_n);
      final c1 = rng.nextInt(_n);
      final h = 1 + rng.nextInt(min(3, _n - r1));
      final w = 1 + rng.nextInt(min(3, _n - c1));
      final r2 = r1 + h - 1, c2 = c1 + w - 1;
      // Check no overlap with existing islands
      bool overlap = false;
      for (int r = r1; r <= r2 && !overlap; r++) {
        for (int c = c1; c <= c2 && !overlap; c++) {
          if (_solution[r][c] == 0) overlap = true;
        }
      }
      if (overlap) continue;
      final area = h * w;
      for (int r = r1; r <= r2; r++) {
        for (int c = c1; c <= c2; c++) {
          _solution[r][c] = 0;
        }
      }
      // Place clue in center of rectangle
      final cr = r1 + h ~/ 2, cc = c1 + w ~/ 2;
      _clues[cr][cc] = area;
    }

    _board = List.generate(_n, (_) => List.filled(_n, -1));
  }

  void _tapCell(int r, int c) {
    if (_won || _clues[r][c] != -1) return;
    setState(() {
      final cur = _board[r][c];
      _board[r][c] = cur == -1 ? 1 : cur == 1 ? 0 : -1;
      _checkWin();
    });
  }

  bool _isConnected(List<List<int>> grid, int value) {
    int sr = -1, sc = -1, count = 0;
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (grid[r][c] == value) {
          count++;
          if (sr == -1) { sr = r; sc = c; }
        }
      }
    }
    if (count == 0) return true;
    final vis = List.generate(_n, (_) => List.filled(_n, false));
    final q = [[sr, sc]];
    vis[sr][sc] = true;
    int found = 1;
    while (q.isNotEmpty) {
      final cur = q.removeLast();
      for (final d in const [[-1,0],[1,0],[0,-1],[0,1]]) {
        final nr = cur[0]+d[0], nc = cur[1]+d[1];
        if (nr<0||nr>=_n||nc<0||nc>=_n||vis[nr][nc]||grid[nr][nc]!=value) continue;
        vis[nr][nc] = true; found++; q.add([nr, nc]);
      }
    }
    return found == count;
  }

  void _checkWin() {
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_board[r][c] == -1) return;
      }
    }
    if (!_isConnected(_board, 1)) return;
    // No 2×2 shaded
    for (int r = 0; r < _n-1; r++) {
      for (int c = 0; c < _n-1; c++) {
        if (_board[r][c]==1 && _board[r+1][c]==1 && _board[r][c+1]==1 && _board[r+1][c+1]==1) return;
      }
    }
    // Board matches solution
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_board[r][c] != _solution[r][c]) return;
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
        title: const Text('Mochikoro'),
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
              'Shade cells: each white island must be rectangular with area = its number. Shaded cells connect; no 2×2 shaded block.',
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
          painter: _MochikoPainter(n: _n, board: _board, clues: _clues),
        ),
      );
    });
  }
}

class _MochikoPainter extends CustomPainter {
  final int n;
  final List<List<int>> board, clues;
  _MochikoPainter({required this.n, required this.board, required this.clues});

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / n;
    final paint = Paint();
    final tp = TextPainter(textDirection: TextDirection.ltr);

    for (int r = 0; r < n; r++) {
      for (int c = 0; c < n; c++) {
        final isClue = clues[r][c] != -1;
        paint
          ..color = isClue ? Colors.white : board[r][c] == 1 ? Colors.grey[800]! : board[r][c] == 0 ? Colors.white : Colors.grey[200]!
          ..style = PaintingStyle.fill;
        canvas.drawRect(Rect.fromLTWH(c*cell, r*cell, cell, cell), paint);
        if (isClue) {
          tp.text = TextSpan(
            text: '${clues[r][c]}',
            style: TextStyle(fontSize: cell * 0.4, color: Colors.black, fontWeight: FontWeight.bold),
          );
          tp.layout();
          tp.paint(canvas, Offset(c*cell + (cell-tp.width)/2, r*cell + (cell-tp.height)/2));
        }
      }
    }
    paint..color = Colors.grey[400]!..strokeWidth = 1..style = PaintingStyle.stroke;
    for (int i = 0; i <= n; i++) {
      canvas.drawLine(Offset(i*cell, 0), Offset(i*cell, size.height), paint);
      canvas.drawLine(Offset(0, i*cell), Offset(size.width, i*cell), paint);
    }
  }

  @override
  bool shouldRepaint(_MochikoPainter old) => true;
}
