import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_93_streak';
  final _rng = Random();
  final _controller = TextEditingController();

  int _streak = 0;
  int _bestStreak = 0;
  List<int> _terms = [];
  int _answer = 0;
  String? _feedback;
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    _loadStreak();
    _newQuestion();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _loadStreak() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _bestStreak = p.getInt(_prefsKey) ?? 0);
  }

  Future<void> _saveStreak(int s) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt(_prefsKey, s);
  }

  void _newQuestion() {
    _controller.clear();
    _feedback = null;
    _answered = false;
    final type = _rng.nextInt(6);
    switch (type) {
      case 0:
        final start = _rng.nextInt(20) + 1;
        final diff = _rng.nextInt(10) + 1;
        _terms = List.generate(5, (i) => start + i * diff);
        _answer = start + 5 * diff;
        break;
      case 1:
        final start = _rng.nextInt(3) + 1;
        final ratio = _rng.nextInt(3) + 2;
        _terms = List.generate(5, (i) => start * pow(ratio, i).toInt());
        _answer = start * pow(ratio, 5).toInt();
        break;
      case 2:
        final a = _rng.nextInt(5) + 1;
        final b = a + _rng.nextInt(5) + 1;
        final seq = [a, b];
        while (seq.length < 6) { seq.add(seq[seq.length - 1] + seq[seq.length - 2]); }
        _terms = seq.sublist(0, 5);
        _answer = seq[5];
        break;
      case 3:
        final start = _rng.nextInt(4) + 1;
        _terms = List.generate(5, (i) => pow(start + i, 2).toInt());
        _answer = pow(start + 5, 2).toInt();
        break;
      case 4:
        final start = _rng.nextInt(3) + 1;
        _terms = List.generate(5, (i) => pow(start + i, 3).toInt());
        _answer = pow(start + 5, 3).toInt();
        break;
      default:
        final even = _rng.nextBool();
        final base = even ? _rng.nextInt(10) * 2 + 2 : _rng.nextInt(10) * 2 + 1;
        final step = even ? 2 : 2;
        _terms = List.generate(5, (i) => base + i * step);
        _answer = base + 5 * step;
    }
  }

  void _submit() {
    final input = int.tryParse(_controller.text.trim());
    if (input == null) return;
    setState(() {
      _answered = true;
      if (input == _answer) {
        _streak++;
        if (_streak > _bestStreak) {
          _bestStreak = _streak;
          _saveStreak(_bestStreak);
        }
        _feedback = 'Correct!';
      } else {
        _feedback = 'Wrong! Answer was $_answer';
        _streak = 0;
      }
    });
  }

  void _next() {
    setState(() => _newQuestion());
  }

  @override
  Widget build(BuildContext context) {
    final termsText = _terms.map((t) => t.toString()).join(', ');
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        backgroundColor: Colors.grey[850],
        title: const Text('Sequence Guess', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text('Best: $_bestStreak', style: const TextStyle(color: Colors.white70)),
            ),
          ),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Streak: $_streak', style: const TextStyle(color: Colors.white70, fontSize: 18)),
            const SizedBox(height: 32),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.grey[850],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                '$termsText, ?',
                style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 32),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              enabled: !_answered,
              style: const TextStyle(color: Colors.white, fontSize: 22),
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: 'Enter next number',
                hintStyle: TextStyle(color: Colors.grey[600]),
                filled: true,
                fillColor: Colors.grey[850],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey[700]!),
                ),
              ),
              onSubmitted: (_) => _answered ? null : _submit(),
            ),
            const SizedBox(height: 16),
            if (_feedback != null)
              Text(
                _feedback!,
                style: TextStyle(
                  color: _feedback!.startsWith('Correct') ? Colors.greenAccent : Colors.redAccent,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            const SizedBox(height: 24),
            if (!_answered)
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0277BD),
                  minimumSize: const Size(160, 48),
                ),
                onPressed: _submit,
                child: const Text('Submit', style: TextStyle(color: Colors.white, fontSize: 18)),
              )
            else
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0277BD),
                  minimumSize: const Size(160, 48),
                ),
                onPressed: _next,
                child: const Text('Next', style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
          ],
        ),
      ),
        ),
    );
  }
}
