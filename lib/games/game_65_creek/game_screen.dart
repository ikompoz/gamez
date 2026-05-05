import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Creek: shade some cells. Clues sit on grid corners (intersections).
// A corner clue N means exactly N of the 4 adjacent cells are shaded.
// All unshaded cells must form a single connected region.

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_65_wins';
  static const _n = 6;
  int _wins = 0;

  // clues[r][c] = clue at corner (r,c), -1 if no clue. Corners are (n+1)×(n+1).
  late List<List<int>> _clues;
  late List<List<int>> _board;    // -1=empty, 0=unshaded, 1=shaded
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

  void _generatePuzzle() {
    List<List<int>> solution = List.generate(_n, (_) => List.filled(_n, 0));

    for (int attempt = 0; attempt < 50; attempt++) {
      final grid = List.generate(_n, (_) => List.generate(_n, (_) => _rng.nextBool() ? 1 : 0));
      if (_isConnected(grid, 0)) { solution = grid; break; }
    }

    // Compute corner clues
    _clues = List.generate(_n + 1, (_) => List.filled(_n + 1, -1));
    for (int r = 0; r <= _n; r++) {
      for (int c = 0; c <= _n; c++) {
        int count = 0;
        for (final dr in [-1, 0]) {
          for (final dc in [-1, 0]) {
            final cr = r + dr, cc = c + dc;
            if (cr >= 0 && cr < _n && cc >= 0 && cc < _n && solution[cr][cc] == 1) count++;
          }
        }
        if (_rng.nextDouble() < 0.4) _clues[r][c] = count;
      }
    }
    _board = List.generate(_n, (_) => List.filled(_n, -1));
  }

  void _tapCell(int r, int c) {
    if (_won) return;
    setState(() {
      final cur = _board[r][c];
      _board[r][c] = cur == -1 ? 1 : cur == 1 ? 0 : -1;
      _checkWin();
    });
  }

  void _checkWin() {
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_board[r][c] == -1) return;
      }
    }
    for (int r = 0; r <= _n; r++) {
      for (int c = 0; c <= _n; c++) {
        if (_clues[r][c] == -1) continue;
        int count = 0;
        for (final dr in [-1, 0]) {
          for (final dc in [-1, 0]) {
            final cr = r + dr, cc = c + dc;
            if (cr >= 0 && cr < _n && cc >= 0 && cc < _n && _board[cr][cc] == 1) count++;
          }
        }
        if (count != _clues[r][c]) return;
      }
    }
    if (!_isConnected(_board, 0)) return;
    _won = true;
    _wins++;
    _saveWins();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Creek'),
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
              'Tap to shade/unshade cells. Corner numbers = shaded adjacent cells. Unshaded cells must stay connected.',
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
          painter: _CreekPainter(n: _n, board: _board, clues: _clues),
        ),
      );
    });
  }
}

class _CreekPainter extends CustomPainter {
  final int n;
  final List<List<int>> board, clues;
  _CreekPainter({required this.n, required this.board, required this.clues});

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / n;
    final paint = Paint();
    final tp = TextPainter(textDirection: TextDirection.ltr);

    for (int r = 0; r < n; r++) {
      for (int c = 0; c < n; c++) {
        paint
          ..color = board[r][c] == 1 ? Colors.blueGrey[700]! : board[r][c] == 0 ? Colors.white : Colors.grey[200]!
          ..style = PaintingStyle.fill;
        canvas.drawRect(Rect.fromLTWH(c*cell, r*cell, cell, cell), paint);
      }
    }
    paint..color = Colors.grey[400]!..strokeWidth = 1..style = PaintingStyle.stroke;
    for (int i = 0; i <= n; i++) {
      canvas.drawLine(Offset(i*cell, 0), Offset(i*cell, size.height), paint);
      canvas.drawLine(Offset(0, i*cell), Offset(size.width, i*cell), paint);
    }
    for (int r = 0; r <= n; r++) {
      for (int c = 0; c <= n; c++) {
        if (clues[r][c] == -1) continue;
        final x = c * cell, y = r * cell;
        paint..color = Colors.white..style = PaintingStyle.fill;
        canvas.drawCircle(Offset(x, y), cell * 0.18, paint);
        paint..color = Colors.black..strokeWidth = 1..style = PaintingStyle.stroke;
        canvas.drawCircle(Offset(x, y), cell * 0.18, paint);
        tp.text = TextSpan(
          text: '${clues[r][c]}',
          style: TextStyle(fontSize: cell * 0.22, color: Colors.black, fontWeight: FontWeight.bold),
        );
        tp.layout();
        tp.paint(canvas, Offset(x - tp.width/2, y - tp.height/2));
      }
    }
  }

  @override
  bool shouldRepaint(_CreekPainter old) => true;
}
