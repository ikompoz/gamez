import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_73_wins';
  static const _tubeCount = 5;
  static const _tubeCapacity = 4;
  static const _colorCount = 4;
  int _wins = 0;

  static const _palette = [
    Color(0xFFE53935), Color(0xFF43A047), Color(0xFF1E88E5), Color(0xFFFB8C00),
  ];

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
    final rng = Random();
    final segments = <int>[];
    for (int c = 0; c < _colorCount; c++) {
      for (int i = 0; i < _tubeCapacity; i++) { segments.add(c); }
    }
    segments.shuffle(rng);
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
      if (_selected == idx) { setState(() => _selected = null); return; }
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
    setState(() {
      final run = _topRun(from);
      final space = _tubeCapacity - dst.length;
      final amount = min(run, space);
      for (int i = 0; i < amount; i++) { dst.add(src.removeLast()); }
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
        title: const Text('Ball Sort'),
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
                child: const Text('Sorted! 🎉', textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
          Padding(padding: const EdgeInsets.all(8),
              child: Text('Tap a tube to select, tap another to move balls. Sort all colors!',
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.grey[700]))),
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
    const ballDiameter = 44.0;
    const padding = 4.0;
    final tube = _tubes[idx];
    final tubeWidth = ballDiameter + padding * 2;
    final tubeHeight = (ballDiameter + 2) * _tubeCapacity + 12;
    return GestureDetector(
      onTap: () => _onTap(idx),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: EdgeInsets.only(bottom: isSelected ? 12 : 0),
        child: CustomPaint(
          size: Size(tubeWidth, tubeHeight),
          painter: _BallTubePainter(
            segments: tube, capacity: _tubeCapacity, palette: _palette,
            selected: isSelected, ballDiameter: ballDiameter, padding: padding,
          ),
        ),
      ),
    );
  }
}

class _BallTubePainter extends CustomPainter {
  final List<int> segments;
  final int capacity;
  final List<Color> palette;
  final bool selected;
  final double ballDiameter;
  final double padding;
  _BallTubePainter({required this.segments, required this.capacity, required this.palette,
    required this.selected, required this.ballDiameter, required this.padding});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    final ballStep = ballDiameter + 2;
    // Tube background
    final tubePath = Path();
    tubePath.moveTo(padding, 0);
    tubePath.lineTo(padding, size.height - ballDiameter / 2);
    tubePath.arcToPoint(Offset(padding + ballDiameter, size.height - ballDiameter / 2),
        radius: Radius.circular(ballDiameter / 2), clockwise: false);
    tubePath.lineTo(padding + ballDiameter, 0);
    paint..color = Colors.grey[200]!..style = PaintingStyle.fill;
    canvas.drawPath(tubePath, paint);

    // Balls (bottom to top)
    for (int i = 0; i < segments.length; i++) {
      final cy = size.height - (i + 1) * ballStep + ballDiameter / 2;
      paint..color = palette[segments[i] % palette.length]..style = PaintingStyle.fill;
      canvas.drawCircle(Offset(size.width / 2, cy), ballDiameter / 2 - 2, paint);
      paint..color = Colors.white.withValues(alpha: 0.3)..style = PaintingStyle.fill;
      canvas.drawCircle(Offset(size.width / 2 - ballDiameter / 6, cy - ballDiameter / 6),
          ballDiameter / 6, paint);
    }

    // Tube outline
    paint
      ..color = selected ? Colors.orange : Colors.grey[600]!
      ..style = PaintingStyle.stroke
      ..strokeWidth = selected ? 3.0 : 1.5;
    canvas.drawPath(tubePath, paint);
  }

  @override
  bool shouldRepaint(_BallTubePainter old) => true;
}
