import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

enum _Phase { playing, gameOver }

const _words = ['RED', 'BLUE', 'GREEN', 'YELLOW', 'PURPLE'];
const _colors = [Colors.red, Colors.blue, Colors.green, Colors.yellow, Colors.purple];

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_97_best';
  final _rng = Random();
  int _best = 0;
  int _score = 0;
  late String _word;
  late Color _inkColor;
  late int _correctColorIndex;
  _Phase _phase = _Phase.playing;
  int _timeLeft = 10;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _load();
    _nextQuestion();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _best = p.getInt(_prefsKey) ?? 0);
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setInt(_prefsKey, _best);
  }

  void _nextQuestion() {
    _timer?.cancel();
    final wordIdx = _rng.nextInt(_words.length);
    _correctColorIndex = _rng.nextInt(_colors.length);
    while (_correctColorIndex == wordIdx) {
      _correctColorIndex = _rng.nextInt(_colors.length);
    }
    setState(() {
      _word = _words[wordIdx];
      _inkColor = _colors[_correctColorIndex];
      _timeLeft = 10;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      setState(() => _timeLeft--);
      if (_timeLeft <= 0) {
        t.cancel();
        _endGame();
      }
    });
  }

  void _onTap(int colorIdx) {
    if (_phase == _Phase.gameOver) return;
    if (colorIdx == _correctColorIndex) {
      _score++;
      if (_score > _best) {
        _best = _score;
        _save();
      }
      _nextQuestion();
    } else {
      _endGame();
    }
  }

  void _endGame() {
    _timer?.cancel();
    setState(() => _phase = _Phase.gameOver);
  }

  void _restart() {
    setState(() {
      _score = 0;
      _phase = _Phase.playing;
    });
    _nextQuestion();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        backgroundColor: Colors.grey[850],
        title: const Text('Stroop Challenge', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: _phase == _Phase.gameOver ? _buildGameOver() : _buildPlaying(),
        ),
    );
  }

  Widget _buildPlaying() {
    final wordFontSize = (MediaQuery.sizeOf(context).width * 0.15).clamp(32.0, 64.0);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _chip('Score', '$_score'),
              _chip('Best', '$_best'),
              _chip('Time', '$_timeLeft'),
            ],
          ),
        ),
        const Spacer(),
        Text(
          _word,
          style: TextStyle(
            color: _inkColor,
            fontSize: wordFontSize,
            fontWeight: FontWeight.bold,
            letterSpacing: 4,
          ),
        ),
        const SizedBox(height: 8),
        const Text('Tap the INK COLOR', style: TextStyle(color: Colors.white54, fontSize: 14)),
        const Spacer(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(_colors.length, (i) {
              return GestureDetector(
                onTap: () => _onTap(i),
                child: Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: _colors[i],
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white24, width: 2),
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildGameOver() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Game Over!', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          _chip('Score', '$_score'),
          const SizedBox(height: 8),
          _chip('Best', '$_best'),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: _restart,
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey, padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16)),
            child: const Text('Play Again', style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, String val) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(color: Colors.grey[850], borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          Text(val, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(color: Colors.white54, fontSize: 11)),
        ],
      ),
    );
  }
}
