import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Galaxies: each dot is the center of a rotationally-symmetric region.
// Tap cells to cycle galaxy assignment. Win when board matches solution.

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_61_wins';
  static const _n = 6;
  int _wins = 0;

  late List<_Dot> _dots;
  late List<List<int>> _board;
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
    _solution = List.generate(_n, (_) => List.filled(_n, -1));
    _dots = [];

    final unassigned = [
      for (int r = 0; r < _n; r++) for (int c = 0; c < _n; c++) [r, c]
    ]..shuffle(_rng);

    for (final cell in unassigned) {
      final r = cell[0], c = cell[1];
      if (_solution[r][c] != -1) continue;
      final dotId = _dots.length;
      _dots.add(_Dot(r: r, c: c));
      _solution[r][c] = dotId;
      final frontier = [[r, c]];
      bool grew = true;
      while (grew) {
        grew = false;
        final toAdd = <List<int>>[];
        for (final fc in frontier) {
          for (final d in const [[-1,0],[1,0],[0,-1],[0,1]]) {
            final nr = fc[0] + d[0], nc = fc[1] + d[1];
            if (nr < 0 || nr >= _n || nc < 0 || nc >= _n) continue;
            if (_solution[nr][nc] != -1) continue;
            final mr = 2 * r - nr, mc = 2 * c - nc;
            if (mr < 0 || mr >= _n || mc < 0 || mc >= _n) continue;
            if (_solution[mr][mc] != -1 && _solution[mr][mc] != dotId) continue;
            toAdd.add([nr, nc]);
          }
        }
        toAdd.shuffle(_rng);
        for (final cell2 in toAdd.take(2)) {
          final nr = cell2[0], nc = cell2[1];
          if (_solution[nr][nc] != -1) continue;
          final mr = 2 * r - nr, mc = 2 * c - nc;
          if (mr < 0 || mr >= _n || mc < 0 || mc >= _n) continue;
          if (_solution[mr][mc] != -1 && _solution[mr][mc] != dotId) continue;
          _solution[nr][nc] = dotId;
          if (mr != nr || mc != nc) _solution[mr][mc] = dotId;
          frontier.add([nr, nc]);
          grew = true;
        }
      }
    }
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_solution[r][c] != -1) continue;
        int best = 0;
        double bestD = double.infinity;
        for (int i = 0; i < _dots.length; i++) {
          final d = ((_dots[i].r - r).abs() + (_dots[i].c - c).abs()).toDouble();
          if (d < bestD) { bestD = d; best = i; }
        }
        _solution[r][c] = best;
      }
    }
    _board = List.generate(_n, (_) => List.filled(_n, -1));
  }

  void _tapCell(int r, int c) {
    if (_won) return;
    setState(() {
      final cur = _board[r][c];
      _board[r][c] = cur < _dots.length - 1 ? cur + 1 : -1;
      _checkWin();
    });
  }

  void _checkWin() {
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_board[r][c] != _solution[r][c]) return;
      }
    }
    _won = true;
    _wins++;
    _saveWins();
  }

  static const _palette = [
    Color(0xFFEF9A9A), Color(0xFFA5D6A7), Color(0xFF90CAF9), Color(0xFFFFF176),
    Color(0xFFCE93D8), Color(0xFFFFCC80), Color(0xFF80DEEA), Color(0xFFF48FB1),
    Color(0xFFBCAAA4), Color(0xFFB0BEC5),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Galaxies'),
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
              'Tap cells to assign them to a galaxy. Each galaxy must be 180° symmetric around its dot.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey[700]),
            ),
          ),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: _buildGrid(),
                ),
              ),
            ),
          ),
          _buildLegend(),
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
          painter: _GalaxyPainter(
            n: _n, board: _board, dots: _dots, palette: _palette,
          ),
        ),
      );
    });
  }

  Widget _buildLegend() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Wrap(
        spacing: 8,
        children: List.generate(_dots.length, (i) => Chip(
          backgroundColor: _palette[i % _palette.length],
          label: Text('G${i + 1}', style: const TextStyle(fontSize: 12)),
        )),
      ),
    );
  }
}

class _Dot { final int r, c; const _Dot({required this.r, required this.c}); }

class _GalaxyPainter extends CustomPainter {
  final int n;
  final List<List<int>> board;
  final List<_Dot> dots;
  final List<Color> palette;

  _GalaxyPainter({required this.n, required this.board, required this.dots, required this.palette});

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / n;
    final paint = Paint();
    for (int r = 0; r < n; r++) {
      for (int c = 0; c < n; c++) {
        final idx = board[r][c];
        paint.color = idx >= 0 ? palette[idx % palette.length].withValues(alpha: 0.7) : Colors.grey[200]!;
        canvas.drawRect(Rect.fromLTWH(c * cell, r * cell, cell, cell), paint);
      }
    }
    paint..color = Colors.grey[400]!..strokeWidth = 0.5..style = PaintingStyle.stroke;
    for (int i = 0; i <= n; i++) {
      canvas.drawLine(Offset(i * cell, 0), Offset(i * cell, size.height), paint);
      canvas.drawLine(Offset(0, i * cell), Offset(size.width, i * cell), paint);
    }
    paint..color = Colors.black..style = PaintingStyle.fill;
    for (final dot in dots) {
      canvas.drawCircle(Offset((dot.c + 0.5) * cell, (dot.r + 0.5) * cell), cell * 0.15, paint);
    }
  }

  @override
  bool shouldRepaint(_GalaxyPainter old) => true;
}
