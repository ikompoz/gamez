import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

typedef _Shape = List<List<bool>>;

_Shape _rotate90(_Shape s) {
  final n = s.length;
  return List.generate(n, (r) => List.generate(n, (c) => s[n - 1 - c][r]));
}

_Shape _mirror(_Shape s) {
  return s.map((row) => row.reversed.toList()).toList();
}

final List<_Shape> _baseShapes = [
  [
    [true, false, false, false],
    [true, false, false, false],
    [true, true, false, false],
    [false, false, false, false],
  ],
  [
    [false, true, false, false],
    [true, true, false, false],
    [false, true, false, false],
    [false, false, false, false],
  ],
  [
    [true, true, false, false],
    [true, false, false, false],
    [true, false, false, false],
    [false, false, false, false],
  ],
  [
    [false, false, false, false],
    [true, true, true, false],
    [false, true, false, false],
    [false, false, false, false],
  ],
  [
    [true, false, false, false],
    [true, true, false, false],
    [false, true, false, false],
    [false, false, false, false],
  ],
];

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_96_streak';
  final _rng = Random();
  int _streak = 0;
  int _bestStreak = 0;
  late _Shape _reference;
  late List<_Shape> _options;
  late int _correctIndex;
  int _selected = -1;
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    _load();
    _newRound();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _bestStreak = p.getInt(_prefsKey) ?? 0);
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setInt(_prefsKey, _bestStreak);
  }

  void _newRound() {
    final base = _baseShapes[_rng.nextInt(_baseShapes.length)];
    int refRot = _rng.nextInt(4);
    _reference = base;
    for (int i = 0; i < refRot; i++) {
      _reference = _rotate90(_reference);
    }
    _correctIndex = _rng.nextInt(4);
    int correctRot = _rng.nextInt(3) + 1;
    _Shape correct = _reference;
    for (int i = 0; i < correctRot; i++) {
      correct = _rotate90(correct);
    }
    _options = [];
    for (int i = 0; i < 4; i++) {
      if (i == _correctIndex) {
        _options.add(correct);
      } else {
        _Shape wrong;
        if (_rng.nextBool()) {
          wrong = _mirror(_baseShapes[_rng.nextInt(_baseShapes.length)]);
        } else {
          final other = _baseShapes[_rng.nextInt(_baseShapes.length)];
          wrong = other;
          int rot = _rng.nextInt(4);
          for (int r = 0; r < rot; r++) {
            wrong = _rotate90(wrong);
          }
        }
        _options.add(wrong);
      }
    }
    _selected = -1;
    _answered = false;
  }

  void _onTap(int idx) {
    if (_answered) return;
    setState(() {
      _selected = idx;
      _answered = true;
      if (idx == _correctIndex) {
        _streak++;
        if (_streak > _bestStreak) {
          _bestStreak = _streak;
          _save();
        }
      } else {
        _streak = 0;
      }
    });
  }

  void _next() {
    setState(() => _newRound());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        backgroundColor: Colors.grey[850],
        title: const Text('Mental Rotation', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _statChip('Streak', '$_streak'),
                _statChip('Best', '$_bestStreak'),
              ],
            ),
          ),
          const Text('Reference shape:', style: TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 8),
          Center(
            child: SizedBox(
              width: 100,
              height: 100,
              child: CustomPaint(painter: _ShapePainter(_reference, Colors.cyanAccent)),
            ),
          ),
          const SizedBox(height: 16),
          const Text('Which option is a ROTATION (not flipped)?',
              style: TextStyle(color: Colors.white70, fontSize: 13)),
          const SizedBox(height: 12),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(16),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: List.generate(4, (i) {
                Color border = Colors.grey[700]!;
                if (_answered) {
                  if (i == _correctIndex) {
                    border = Colors.green;
                  } else if (i == _selected) {
                    border = Colors.red;
                  }
                }
                return GestureDetector(
                  onTap: () => _onTap(i),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[850],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: border, width: 2),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: CustomPaint(painter: _ShapePainter(_options[i], Colors.orangeAccent)),
                  ),
                );
              }),
            ),
          ),
          if (_answered)
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                children: [
                  Text(
                    _selected == _correctIndex ? 'Correct!' : 'Wrong!',
                    style: TextStyle(
                      color: _selected == _correctIndex ? Colors.greenAccent : Colors.redAccent,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: _next,
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey),
                    child: const Text('Next Round'),
                  ),
                ],
              ),
            ),
        ],
      ),
        ),
    );
  }

  Widget _statChip(String label, String val) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(val, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(color: Colors.white54, fontSize: 12)),
        ],
      ),
    );
  }
}

class _ShapePainter extends CustomPainter {
  final _Shape shape;
  final Color color;
  const _ShapePainter(this.shape, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final n = shape.length;
    final cell = size.width / n;
    final paint = Paint()..color = color;
    final borderPaint = Paint()
      ..color = Colors.white12
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5;
    for (int r = 0; r < n; r++) {
      for (int c = 0; c < n; c++) {
        final rect = Rect.fromLTWH(c * cell, r * cell, cell, cell);
        if (shape[r][c]) {
          canvas.drawRect(rect.deflate(1), paint);
        }
        canvas.drawRect(rect, borderPaint);
      }
    }
  }

  @override
  bool shouldRepaint(_ShapePainter old) => old.shape != shape;
}
