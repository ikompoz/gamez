import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Each tile has 4 edge values (N, E, S, W). Adjacent edges must match.
class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_79_wins';
  static const _n = 4;
  int _wins = 0;

  late List<List<List<int>>> _tiles;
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
    final rng = Random();
    final hEdge = List.generate(_n, (_) => List.generate(_n + 1, (_) => rng.nextInt(4)));
    final vEdge = List.generate(_n + 1, (_) => List.generate(_n, (_) => rng.nextInt(4)));
    final solution = List.generate(_n, (r) => List.generate(_n, (c) => [
      vEdge[r][c],     // N
      hEdge[r][c + 1], // E
      vEdge[r + 1][c], // S
      hEdge[r][c],     // W
    ]));
    _tiles = List.generate(_n, (r) => List.generate(_n, (c) {
      final rot = rng.nextInt(4);
      return _rotate(solution[r][c], rot);
    }));
  }

  List<int> _rotate(List<int> tile, int times) {
    var t = List<int>.from(tile);
    for (int i = 0; i < times; i++) {
      t = [t[3], t[0], t[1], t[2]];
    }
    return t;
  }

  void _onTap(int r, int c) {
    if (_won) return;
    setState(() {
      _tiles[r][c] = _rotate(_tiles[r][c], 1);
      _checkWin();
    });
  }

  void _checkWin() {
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (c + 1 < _n && _tiles[r][c][1] != _tiles[r][c + 1][3]) return;
        if (r + 1 < _n && _tiles[r][c][2] != _tiles[r + 1][c][0]) return;
      }
    }
    _won = true;
    _wins++;
    _saveWins();
  }

  static const _edgeColors = [
    Color(0xFFE53935), Color(0xFF43A047), Color(0xFF1E88E5), Color(0xFFFB8C00),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Logic Jigsaw'),
        actions: [
          Center(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 8),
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
            Container(color: Colors.green, width: double.infinity, padding: const EdgeInsets.all(8),
                child: const Text('All matched! 🎉', textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
          Padding(padding: const EdgeInsets.all(8),
              child: Text('Tap tiles to rotate. Match edge colors between neighbors.',
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.grey[700]))),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: _n, mainAxisSpacing: 4, crossAxisSpacing: 4),
                    itemCount: _n * _n,
                    itemBuilder: (_, i) {
                      final r = i ~/ _n, c = i % _n;
                      return GestureDetector(
                        onTap: () => _onTap(r, c),
                        child: CustomPaint(
                          painter: _TilePainter(tile: _tiles[r][c], edgeColors: _edgeColors),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
        ),
    );
  }
}

class _TilePainter extends CustomPainter {
  final List<int> tile; // [N, E, S, W]
  final List<Color> edgeColors;
  _TilePainter({required this.tile, required this.edgeColors});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    paint.color = Colors.grey[100]!;
    canvas.drawRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height), const Radius.circular(4)), paint);

    const thickness = 10.0;
    // N
    paint.color = edgeColors[tile[0] % edgeColors.length];
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, thickness), paint);
    // E
    paint.color = edgeColors[tile[1] % edgeColors.length];
    canvas.drawRect(Rect.fromLTWH(size.width - thickness, 0, thickness, size.height), paint);
    // S
    paint.color = edgeColors[tile[2] % edgeColors.length];
    canvas.drawRect(Rect.fromLTWH(0, size.height - thickness, size.width, thickness), paint);
    // W
    paint.color = edgeColors[tile[3] % edgeColors.length];
    canvas.drawRect(Rect.fromLTWH(0, 0, thickness, size.height), paint);

    // Border
    paint..color = Colors.grey[400]!..style = PaintingStyle.stroke..strokeWidth = 1;
    canvas.drawRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height), const Radius.circular(4)), paint);
  }

  @override
  bool shouldRepaint(_TilePainter old) => true;
}
