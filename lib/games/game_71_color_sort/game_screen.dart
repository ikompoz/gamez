import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_71_wins';
  static const _tubeCount = 5;
  static const _tubeCapacity = 4;
  static const _colorCount = 4;
  int _wins = 0;

  static const _palette = [
    Color(0xFFE53935), Color(0xFF43A047), Color(0xFF1E88E5), Color(0xFFFB8C00),
  ];

  // Each tube is a list of color indices (bottom to top)
  late List<List<int>> _tubes;
  int? _selected;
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
    _selected = null;
    // Build 16 segments: 4 of each color
    final rng = Random();
    final segments = <int>[];
    for (int c = 0; c < _colorCount; c++) {
      for (int i = 0; i < _tubeCapacity; i++) { segments.add(c); }
    }
    segments.shuffle(rng);
    // Distribute into 4 tubes of 4, plus 1 empty
    _tubes = List.generate(_tubeCount, (i) {
      if (i < _colorCount) {
        return segments.sublist(i * _tubeCapacity, (i + 1) * _tubeCapacity);
      }
      return <int>[];
    });
  }

  int _topRun(int tubeIdx) {
    final t = _tubes[tubeIdx];
    if (t.isEmpty) return 0;
    int count = 0;
    final top = t.last;
    for (int i = t.length - 1; i >= 0 && t[i] == top; i--) { count++; }
    return count;
  }

  void _onTap(int idx) {
    if (_won) return;
    if (_selected == null) {
      if (_tubes[idx].isEmpty) return;
      setState(() => _selected = idx);
    } else {
      if (_selected == idx) {
        setState(() => _selected = null);
        return;
      }
      _pour(_selected!, idx);
      setState(() => _selected = null);
    }
  }

  void _pour(int from, int to) {
    if (from == to) return;
    final src = _tubes[from];
    final dst = _tubes[to];
    if (src.isEmpty) return;
    if (dst.length >= _tubeCapacity) return;
    final topSrc = src.last;
    if (dst.isNotEmpty && dst.last != topSrc) return;
    // Pour as many matching top segments as fit
    setState(() {
      final run = _topRun(from);
      final space = _tubeCapacity - dst.length;
      final amount = min(run, space);
      for (int i = 0; i < amount; i++) {
        dst.add(src.removeLast());
      }
      _checkWin();
    });
  }

  void _checkWin() {
    for (final tube in _tubes) {
      if (tube.isEmpty) continue;
      if (tube.length != _tubeCapacity) return;
      if (tube.toSet().length != 1) return;
    }
    _won = true;
    _wins++;
    _saveWins();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Color Sort'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text('Wins: $_wins', style: const TextStyle(fontSize: 16)),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => setState(_newGame),
          ),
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
              child: const Text(
                'Sorted! 🎉',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              'Tap a tube to select, tap another to pour. Sort all colors!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey[700]),
            ),
          ),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: List.generate(_tubeCount, (i) => _buildTube(i)),
                ),
              ),
            ),
          ),
        ],
      ),
        ),
    );
  }

  Widget _buildTube(int idx) {
    final isSelected = _selected == idx;
    final tubeWidth = 48.0;
    final segHeight = 40.0;
    final tube = _tubes[idx];

    return GestureDetector(
      onTap: () => _onTap(idx),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: EdgeInsets.only(bottom: isSelected ? 12 : 0),
        child: CustomPaint(
          size: Size(tubeWidth, segHeight * _tubeCapacity + 8),
          painter: _TubePainter(
            segments: tube,
            capacity: _tubeCapacity,
            palette: _palette,
            selected: isSelected,
            segHeight: segHeight,
            tubeWidth: tubeWidth,
          ),
        ),
      ),
    );
  }
}

class _TubePainter extends CustomPainter {
  final List<int> segments;
  final int capacity;
  final List<Color> palette;
  final bool selected;
  final double segHeight;
  final double tubeWidth;

  _TubePainter({
    required this.segments,
    required this.capacity,
    required this.palette,
    required this.selected,
    required this.segHeight,
    required this.tubeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    final borderColor = selected ? Colors.orange : Colors.grey[600]!;
    final borderWidth = selected ? 3.0 : 1.5;

    // Draw filled segments bottom-up
    for (int i = 0; i < segments.length; i++) {
      final top = size.height - (i + 1) * segHeight;
      paint
        ..color = palette[segments[i] % palette.length]
        ..style = PaintingStyle.fill;
      final rect = Rect.fromLTWH(2, top, tubeWidth - 4, segHeight - 1);
      if (i == 0) {
        // bottom rounded
        canvas.drawRRect(RRect.fromRectAndCorners(rect, bottomLeft: const Radius.circular(8), bottomRight: const Radius.circular(8)), paint);
      } else {
        canvas.drawRect(rect, paint);
      }
    }

    // Tube outline
    final path = Path();
    final left = 0.0;
    final right = tubeWidth;
    final top = 0.0;
    final bottom = size.height;
    path.moveTo(left + 2, top);
    path.lineTo(left + 2, bottom - 8);
    path.quadraticBezierTo(left + 2, bottom, left + 10, bottom);
    path.lineTo(right - 10, bottom);
    path.quadraticBezierTo(right - 2, bottom, right - 2, bottom - 8);
    path.lineTo(right - 2, top);

    paint
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth;
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_TubePainter old) => true;
}
