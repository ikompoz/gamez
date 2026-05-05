import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_88_wins';
  int _wins = 0;
  int _puzzleIdx = 0;

  // Each puzzle: list of regions with polygon points (normalized 0-1),
  // adjacency list, and a label
  static const _puzzles = [
    {
      'regions': [
        {'label': 'A', 'cx': 0.20, 'cy': 0.25},
        {'label': 'B', 'cx': 0.55, 'cy': 0.20},
        {'label': 'C', 'cx': 0.80, 'cy': 0.35},
        {'label': 'D', 'cx': 0.20, 'cy': 0.60},
        {'label': 'E', 'cx': 0.55, 'cy': 0.60},
        {'label': 'F', 'cx': 0.80, 'cy': 0.70},
        {'label': 'G', 'cx': 0.40, 'cy': 0.85},
      ],
      'adjacency': [
        [0, 1], [1, 2], [0, 3], [1, 3], [1, 4], [2, 4], [2, 5],
        [3, 4], [4, 5], [3, 6], [4, 6], [5, 6],
      ],
    },
    {
      'regions': [
        {'label': '1', 'cx': 0.15, 'cy': 0.20},
        {'label': '2', 'cx': 0.45, 'cy': 0.15},
        {'label': '3', 'cx': 0.75, 'cy': 0.20},
        {'label': '4', 'cx': 0.15, 'cy': 0.50},
        {'label': '5', 'cx': 0.45, 'cy': 0.50},
        {'label': '6', 'cx': 0.75, 'cy': 0.50},
        {'label': '7', 'cx': 0.15, 'cy': 0.80},
        {'label': '8', 'cx': 0.45, 'cy': 0.80},
        {'label': '9', 'cx': 0.75, 'cy': 0.80},
      ],
      'adjacency': [
        [0, 1], [1, 2], [0, 3], [1, 3], [1, 4], [1, 5], [2, 5],
        [3, 4], [4, 5], [3, 6], [4, 6], [4, 7], [5, 7], [5, 8],
        [6, 7], [7, 8],
      ],
    },
    {
      'regions': [
        {'label': 'N', 'cx': 0.50, 'cy': 0.15},
        {'label': 'W', 'cx': 0.20, 'cy': 0.45},
        {'label': 'C', 'cx': 0.50, 'cy': 0.45},
        {'label': 'E', 'cx': 0.80, 'cy': 0.45},
        {'label': 'SW', 'cx': 0.25, 'cy': 0.75},
        {'label': 'SE', 'cx': 0.70, 'cy': 0.75},
      ],
      'adjacency': [
        [0, 1], [0, 2], [0, 3],
        [1, 2], [2, 3],
        [1, 4], [2, 4], [2, 5], [3, 5],
        [4, 5],
      ],
    },
  ];

  static const _palette = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.yellow,
  ];
  late List<int> _colors; // -1 = uncolored
  late List<List<int>> _adjacency;
  late List<Map<String, dynamic>> _regions;
  int _selectedColor = 0;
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
    _selectedColor = 0;
    final puzzle = _puzzles[_puzzleIdx % _puzzles.length];
    _regions = (puzzle['regions'] as List)
        .map((r) => Map<String, dynamic>.from(r as Map))
        .toList();
    _adjacency = (puzzle['adjacency'] as List)
        .map((a) => List<int>.from(a as List))
        .toList();
    _colors = List.filled(_regions.length, -1);
  }

  void _onRegionTap(int idx) {
    if (_won) return;
    setState(() {
      _colors[idx] = _selectedColor;
      _checkWin();
    });
  }

  bool _hasConflict(int idx) {
    if (_colors[idx] < 0) return false;
    for (final edge in _adjacency) {
      if (edge[0] == idx && _colors[edge[1]] == _colors[idx]) return true;
      if (edge[1] == idx && _colors[edge[0]] == _colors[idx]) return true;
    }
    return false;
  }

  void _checkWin() {
    if (_colors.any((c) => c < 0)) return;
    for (int i = 0; i < _regions.length; i++) {
      if (_hasConflict(i)) return;
    }
    _won = true;
    _wins++;
    _saveWins();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Map Coloring'),
        actions: [
          Center(
              child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Text('Wins: $_wins',
                      style: const TextStyle(fontSize: 16)))),
          IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () => setState(() {
                    _puzzleIdx++;
                    _newGame();
                  })),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          if (_won)
            Container(
              color: Colors.green,
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              child: const Text('Map colored! 🎉',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
            ),
          const Padding(
            padding: EdgeInsets.all(8),
            child: Text(
                'Color the map so no two adjacent regions share a color. Use at most 4 colors.',
                textAlign: TextAlign.center),
          ),
          // Color picker
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_palette.length, (i) {
                return GestureDetector(
                  onTap: () => setState(() => _selectedColor = i),
                  child: Container(
                    width: 44,
                    height: 44,
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    decoration: BoxDecoration(
                      color: _palette[i],
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: _selectedColor == i
                              ? Colors.white
                              : Colors.transparent,
                          width: 3),
                    ),
                  ),
                );
              }),
            ),
          ),
          Expanded(
            child: LayoutBuilder(builder: (context, constraints) {
              final size = constraints.biggest;
              return GestureDetector(
                onTapUp: (details) {
                  // Find which region was tapped
                  final pos = details.localPosition;
                  final nx = pos.dx / size.width;
                  final ny = pos.dy / size.height;
                  double best = double.infinity;
                  int bestIdx = -1;
                  for (int i = 0; i < _regions.length; i++) {
                    final cx = _regions[i]['cx'] as double;
                    final cy = _regions[i]['cy'] as double;
                    final d = (nx - cx) * (nx - cx) + (ny - cy) * (ny - cy);
                    if (d < best) {
                      best = d;
                      bestIdx = i;
                    }
                  }
                  if (bestIdx >= 0) _onRegionTap(bestIdx);
                },
                child: CustomPaint(
                  size: size,
                  painter: _MapPainter(
                      regions: _regions,
                      adjacency: _adjacency,
                      colors: _colors,
                      palette: _palette,
                      conflicts: List.generate(
                          _regions.length, (i) => _hasConflict(i))),
                ),
              );
            }),
          ),
        ],
      ),
        ),
    );
  }
}

class _MapPainter extends CustomPainter {
  final List<Map<String, dynamic>> regions;
  final List<List<int>> adjacency;
  final List<int> colors;
  final List<Color> palette;
  final List<bool> conflicts;

  _MapPainter({
    required this.regions,
    required this.adjacency,
    required this.colors,
    required this.palette,
    required this.conflicts,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final edgePaint = Paint()
      ..color = Colors.white30
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    // Draw edges
    for (final edge in adjacency) {
      final a = regions[edge[0]];
      final b = regions[edge[1]];
      final p1 = Offset((a['cx'] as double) * size.width,
          (a['cy'] as double) * size.height);
      final p2 = Offset((b['cx'] as double) * size.width,
          (b['cy'] as double) * size.height);
      canvas.drawLine(p1, p2, edgePaint);
    }

    // Draw region circles
    for (int i = 0; i < regions.length; i++) {
      final r = regions[i];
      final center = Offset(
          (r['cx'] as double) * size.width, (r['cy'] as double) * size.height);
      final fillPaint = Paint()
        ..color = colors[i] >= 0
            ? palette[colors[i]]
            : Colors.grey[700]!
        ..style = PaintingStyle.fill;
      final borderPaint = Paint()
        ..color = conflicts[i] ? Colors.red : Colors.white
        ..strokeWidth = conflicts[i] ? 3 : 1.5
        ..style = PaintingStyle.stroke;

      canvas.drawCircle(center, 28, fillPaint);
      canvas.drawCircle(center, 28, borderPaint);

      final tp = TextPainter(
        text: TextSpan(
            text: r['label'] as String,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold)),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas,
          center - Offset(tp.width / 2, tp.height / 2));
    }
  }

  @override
  bool shouldRepaint(_MapPainter old) => true;
}
