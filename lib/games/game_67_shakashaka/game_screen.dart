import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Shakashaka: place right triangles in white cells so all remaining white
// space forms axis-aligned rectangles. Black cells have number clues = how
// many adjacent white cells contain a triangle.
// Simplified: tap white cells to cycle through triangle orientations (none/4 dirs).

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_67_wins';
  static const _n = 6;
  int _wins = 0;

  late List<List<int>> _black;   // 1=black cell, 0=white
  late List<List<int>> _clues;   // clue on black cell, -1=none
  late List<List<int>> _board;   // 0=empty, 1=tri-NE, 2=tri-NW, 3=tri-SW, 4=tri-SE
  late List<List<int>> _solution;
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
    _black = List.generate(_n, (_) => List.filled(_n, 0));
    _clues = List.generate(_n, (_) => List.filled(_n, -1));
    _solution = List.generate(_n, (_) => List.filled(_n, 0));

    // Place some random black cells (~20%)
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_rng.nextDouble() < 0.2) _black[r][c] = 1;
      }
    }

    // Assign random triangles to white cells as solution
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_black[r][c] == 0) {
          _solution[r][c] = _rng.nextInt(5); // 0-4
        }
      }
    }

    // Compute clues for black cells
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_black[r][c] == 0) continue;
        int count = 0;
        for (final d in const [[-1,0],[1,0],[0,-1],[0,1]]) {
          final nr = r+d[0], nc = c+d[1];
          if (nr>=0&&nr<_n&&nc>=0&&nc<_n&&_black[nr][nc]==0&&_solution[nr][nc]>0) count++;
        }
        if (_rng.nextDouble() < 0.6) _clues[r][c] = count;
      }
    }

    _board = List.generate(_n, (_) => List.filled(_n, 0));
  }

  void _tapCell(int r, int c) {
    if (_won || _black[r][c] == 1) return;
    setState(() {
      _board[r][c] = (_board[r][c] + 1) % 5;
      _checkWin();
    });
  }

  void _checkWin() {
    // Check board matches solution
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_black[r][c] == 0 && _board[r][c] != _solution[r][c]) return;
      }
    }
    // Verify clues
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_clues[r][c] == -1) continue;
        int count = 0;
        for (final d in const [[-1,0],[1,0],[0,-1],[0,1]]) {
          final nr = r+d[0], nc = c+d[1];
          if (nr>=0&&nr<_n&&nc>=0&&nc<_n&&_black[nr][nc]==0&&_board[nr][nc]>0) count++;
        }
        if (count != _clues[r][c]) return;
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
        title: const Text('Shakashaka'),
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
              'Tap white cells to place/rotate triangles (NE/NW/SW/SE). Black cell numbers = adjacent triangles.',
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
          painter: _ShakaPainter(n: _n, black: _black, clues: _clues, board: _board),
        ),
      );
    });
  }
}

class _ShakaPainter extends CustomPainter {
  final int n;
  final List<List<int>> black, clues, board;
  _ShakaPainter({required this.n, required this.black, required this.clues, required this.board});

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / n;
    final paint = Paint();
    final tp = TextPainter(textDirection: TextDirection.ltr);

    for (int r = 0; r < n; r++) {
      for (int c = 0; c < n; c++) {
        final rect = Rect.fromLTWH(c*cell, r*cell, cell, cell);
        if (black[r][c] == 1) {
          paint..color = Colors.black..style = PaintingStyle.fill;
          canvas.drawRect(rect, paint);
          if (clues[r][c] != -1) {
            tp.text = TextSpan(
              text: '${clues[r][c]}',
              style: TextStyle(fontSize: cell*0.4, color: Colors.white, fontWeight: FontWeight.bold),
            );
            tp.layout();
            tp.paint(canvas, Offset(c*cell+(cell-tp.width)/2, r*cell+(cell-tp.height)/2));
          }
        } else {
          paint..color = Colors.white..style = PaintingStyle.fill;
          canvas.drawRect(rect, paint);
          final tri = board[r][c];
          if (tri > 0) {
            paint.color = Colors.blue[200]!;
            final path = Path();
            final l = c*cell, t = r*cell, rt = (c+1)*cell, b = (r+1)*cell;
            if (tri == 1) { path.moveTo(rt, t); path.lineTo(rt, b); path.lineTo(l, b); }       // NE
            else if (tri == 2) { path.moveTo(l, t); path.lineTo(rt, b); path.lineTo(l, b); }   // NW
            else if (tri == 3) { path.moveTo(l, t); path.lineTo(rt, t); path.lineTo(l, b); }   // SW
            else { path.moveTo(l, t); path.lineTo(rt, t); path.lineTo(rt, b); }                 // SE
            path.close();
            canvas.drawPath(path, paint);
          }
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
  bool shouldRepaint(_ShakaPainter old) => true;
}
