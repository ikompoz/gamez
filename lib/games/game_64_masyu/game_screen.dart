import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Masyu: draw a single closed loop through all circles.
// White circle: pass straight through, must turn on at least one adjacent cell.
// Black circle: must turn, go straight on both adjacent cells.
// Player draws edges between adjacent cells by tapping near edge midpoints.

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_64_wins';
  static const _n = 6;
  int _wins = 0;

  // circles: 0=none, 1=white, 2=black
  late List<List<int>> _circles;
  // edges: hEdge[r][c] = edge from (r,c)→(r,c+1); vEdge[r][c] = (r,c)→(r+1,c)
  late List<List<bool>> _hEdge, _vEdge;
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
    _circles = List.generate(_n, (_) => List.filled(_n, 0));
    _hEdge = List.generate(_n, (_) => List.filled(_n - 1, false));
    _vEdge = List.generate(_n - 1, (_) => List.filled(_n, false));

    final loopEdgesH = List.generate(_n, (_) => List.filled(_n - 1, false));
    final loopEdgesV = List.generate(_n - 1, (_) => List.filled(_n, false));

    final loop = _buildLoop();
    for (int i = 0; i < loop.length; i++) {
      final a = loop[i], b = loop[(i + 1) % loop.length];
      if (a[0] == b[0]) {
        loopEdgesH[a[0]][min(a[1], b[1])] = true;
      } else {
        loopEdgesV[min(a[0], b[0])][a[1]] = true;
      }
    }

    for (final cell in loop) {
      final r = cell[0], c = cell[1];
      final up    = r > 0 && loopEdgesV[r-1][c];
      final down  = r < _n-1 && loopEdgesV[r][c];
      final left  = c > 0 && loopEdgesH[r][c-1];
      final right = c < _n-1 && loopEdgesH[r][c];
      final isTurn = (up || down) && (left || right);
      if (_rng.nextDouble() < 0.25) {
        _circles[r][c] = isTurn ? 2 : 1;
      }
    }
  }

  List<List<int>> _buildLoop() {
    final loop = <List<int>>[];
    for (int r = 0; r < _n; r++) {
      if (r % 2 == 0) {
        for (int c = 0; c < _n; c++) { loop.add([r, c]); }
      } else {
        for (int c = _n - 1; c >= 0; c--) { loop.add([r, c]); }
      }
    }
    return loop;
  }

  void _tapEdge(int r1, int c1, int r2, int c2) {
    if (_won) return;
    setState(() {
      if (r1 == r2) {
        final c = min(c1, c2);
        _hEdge[r1][c] = !_hEdge[r1][c];
      } else {
        final r = min(r1, r2);
        _vEdge[r][c1] = !_vEdge[r][c1];
      }
      _checkWin();
    });
  }

  List<int> _neighbors(int r, int c) {
    final result = <int>[];
    if (r > 0 && _vEdge[r-1][c]) result.add((r-1)*_n+c);
    if (r < _n-1 && _vEdge[r][c]) result.add((r+1)*_n+c);
    if (c > 0 && _hEdge[r][c-1]) result.add(r*_n+c-1);
    if (c < _n-1 && _hEdge[r][c]) result.add(r*_n+c+1);
    return result;
  }

  void _checkWin() {
    int startR = -1, startC = -1;
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_neighbors(r, c).length != 2) return;
        if (startR == -1) { startR = r; startC = c; }
      }
    }
    int count = 1;
    int prevNode = startR * _n + startC;
    int curNode = _neighbors(startR, startC)[0];
    while (curNode != startR * _n + startC) {
      final r = curNode ~/ _n, c = curNode % _n;
      final ns = _neighbors(r, c);
      final next = ns[0] == prevNode ? ns[1] : ns[0];
      prevNode = curNode;
      curNode = next;
      count++;
      if (count > _n * _n) return;
    }
    if (count != _n * _n) return;
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_circles[r][c] == 0) continue;
        final up    = r > 0 && _vEdge[r-1][c];
        final down  = r < _n-1 && _vEdge[r][c];
        final left  = c > 0 && _hEdge[r][c-1];
        final right = c < _n-1 && _hEdge[r][c];
        final isTurn = (up || down) && (left || right);
        if (_circles[r][c] == 2 && !isTurn) return;
        if (_circles[r][c] == 1 && isTurn) return;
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
        title: const Text('Masyu'),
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
              'Tap near an edge to draw/erase it. White ○: go straight (turn nearby). Black ●: turn here (go straight both sides).',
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
          final x = d.localPosition.dx, y = d.localPosition.dy;
          final c = (x / cell).floor().clamp(0, _n - 1);
          final r = (y / cell).floor().clamp(0, _n - 1);
          final cx = (c + 0.5) * cell, cy = (r + 0.5) * cell;
          final dx = x - cx, dy = y - cy;
          if (dx.abs() > dy.abs()) {
            if (dx > 0 && c < _n - 1) { _tapEdge(r, c, r, c + 1); }
            else if (dx < 0 && c > 0) { _tapEdge(r, c, r, c - 1); }
          } else {
            if (dy > 0 && r < _n - 1) { _tapEdge(r, c, r + 1, c); }
            else if (dy < 0 && r > 0) { _tapEdge(r, c, r - 1, c); }
          }
        },
        child: CustomPaint(
          size: Size(constraints.maxWidth, constraints.maxWidth),
          painter: _MasyuPainter(n: _n, circles: _circles, hEdge: _hEdge, vEdge: _vEdge),
        ),
      );
    });
  }
}

class _MasyuPainter extends CustomPainter {
  final int n;
  final List<List<int>> circles;
  final List<List<bool>> hEdge, vEdge;
  _MasyuPainter({required this.n, required this.circles, required this.hEdge, required this.vEdge});

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / n;
    final paint = Paint();

    paint..color = Colors.grey[100]!..style = PaintingStyle.fill;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);

    paint..color = Colors.grey[400]!..style = PaintingStyle.fill;
    for (int r = 0; r < n; r++) {
      for (int c = 0; c < n; c++) {
        canvas.drawCircle(Offset((c+0.5)*cell, (r+0.5)*cell), 2, paint);
      }
    }

    paint..color = Colors.blue[700]!..strokeWidth = 3..style = PaintingStyle.stroke;
    for (int r = 0; r < n; r++) {
      for (int c = 0; c < n - 1; c++) {
        if (hEdge[r][c]) {
          canvas.drawLine(Offset((c+0.5)*cell, (r+0.5)*cell),
              Offset((c+1.5)*cell, (r+0.5)*cell), paint);
        }
      }
    }
    for (int r = 0; r < n - 1; r++) {
      for (int c = 0; c < n; c++) {
        if (vEdge[r][c]) {
          canvas.drawLine(Offset((c+0.5)*cell, (r+0.5)*cell),
              Offset((c+0.5)*cell, (r+1.5)*cell), paint);
        }
      }
    }

    for (int r = 0; r < n; r++) {
      for (int c = 0; c < n; c++) {
        if (circles[r][c] == 0) continue;
        final center = Offset((c+0.5)*cell, (r+0.5)*cell);
        final rad = cell * 0.3;
        if (circles[r][c] == 1) {
          paint..color = Colors.white..style = PaintingStyle.fill;
          canvas.drawCircle(center, rad, paint);
          paint..color = Colors.black..strokeWidth = 2..style = PaintingStyle.stroke;
          canvas.drawCircle(center, rad, paint);
        } else {
          paint..color = Colors.black..style = PaintingStyle.fill;
          canvas.drawCircle(center, rad, paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_MasyuPainter old) => true;
}
