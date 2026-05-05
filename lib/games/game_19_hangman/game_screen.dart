import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const List<String> _wordList = [
    'flutter', 'widget', 'scaffold', 'android', 'kotlin',
    'python', 'javascript', 'database', 'network', 'algorithm',
    'variable', 'function', 'library', 'package', 'framework',
    'compiler', 'runtime', 'interface', 'abstract', 'iterator',
    'keyboard', 'monitor', 'browser', 'program', 'software',
    'hardware', 'computer', 'internet', 'protocol', 'security',
  ];

  final _rng = Random();

  late String _word;
  final Set<String> _guessed = {};
  int _wrongCount = 0;
  int _winStreak = 0;
  int _bestStreak = 0;
  bool _gameOver = false;
  bool _won = false;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _bestStreak = prefs.getInt('game_19_bestscore') ?? 0);
  }

  Future<void> _saveBest() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_19_bestscore', _bestStreak);
  }

  void _newGame() {
    setState(() {
      _word = _wordList[_rng.nextInt(_wordList.length)];
      _guessed.clear();
      _wrongCount = 0;
      _gameOver = false;
      _won = false;
    });
  }

  void _guess(String letter) {
    if (_gameOver || _guessed.contains(letter)) return;
    setState(() {
      _guessed.add(letter);
      if (!_word.contains(letter)) {
        _wrongCount++;
        if (_wrongCount >= 6) {
          _gameOver = true;
          _won = false;
          _winStreak = 0;
        }
      } else {
        final revealed = _word.split('').every((c) => _guessed.contains(c));
        if (revealed) {
          _gameOver = true;
          _won = true;
          _winStreak++;
          if (_winStreak > _bestStreak) {
            _bestStreak = _winStreak;
            _saveBest();
          }
        }
      }
    });
  }

  List<String> get _wrongLetters =>
      _guessed.where((l) => !_word.contains(l)).toList()..sort();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hangman'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text('Best: $_bestStreak', style: const TextStyle(color: Colors.white)),
            ),
          ),
          IconButton(icon: const Icon(Icons.refresh), onPressed: _newGame),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text('Streak: $_winStreak', style: const TextStyle(color: Colors.white70, fontSize: 14)),
                Text('Wrong: $_wrongCount / 6', style: const TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),
          SizedBox(
            height: 200,
            child: CustomPaint(
              size: const Size(200, 200),
              painter: _HangmanPainter(_wrongCount),
            ),
          ),
          const SizedBox(height: 16),
          _buildWordDisplay(),
          const SizedBox(height: 8),
          if (_wrongLetters.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Wrong: ${_wrongLetters.join(', ')}',
                style: const TextStyle(color: Colors.red, fontSize: 13),
              ),
            ),
          const SizedBox(height: 12),
          if (_gameOver)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  Text(
                    _won ? '🎉 Correct! Streak: $_winStreak' : '💀 The word was: $_word',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: _won ? Colors.green : Colors.red,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(onPressed: _newGame, child: const Text('Next Word')),
                ],
              ),
            )
          else
            Expanded(child: _buildKeyboard()),
        ],
      ),
        ),
    );
  }

  Widget _buildWordDisplay() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Wrap(
        spacing: 8,
        children: _word.split('').map((c) {
          final revealed = _guessed.contains(c);
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                revealed ? c.toUpperCase() : ' ',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              Container(height: 2, width: 18, color: Colors.white54),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildKeyboard() {
    const rows = ['qwertyuiop', 'asdfghjkl', 'zxcvbnm'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: rows.map((row) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: row.split('').map((letter) {
              final isGuessed = _guessed.contains(letter);
              final isWrong = isGuessed && !_word.contains(letter);
              final isCorrect = isGuessed && _word.contains(letter);
              return Padding(
                padding: const EdgeInsets.all(2),
                child: GestureDetector(
                  onTap: isGuessed ? null : () => _guess(letter),
                  child: Container(
                    width: 30,
                    height: 36,
                    decoration: BoxDecoration(
                      color: isWrong
                          ? Colors.red.shade900
                          : isCorrect
                              ? Colors.green.shade800
                              : const Color(0xFF37474F),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Text(
                        letter.toUpperCase(),
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: isGuessed ? Colors.white38 : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          );
        }).toList(),
      ),
    );
  }
}

class _HangmanPainter extends CustomPainter {
  final int wrongCount;
  _HangmanPainter(this.wrongCount);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white70
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final cx = size.width / 2;

    // Gallows
    canvas.drawLine(Offset(20, size.height - 10), Offset(size.width - 20, size.height - 10), paint);
    canvas.drawLine(Offset(50, size.height - 10), const Offset(50, 10), paint);
    canvas.drawLine(const Offset(50, 10), Offset(cx, 10), paint);
    canvas.drawLine(Offset(cx, 10), Offset(cx, 40), paint);

    if (wrongCount >= 1) {
      // Head
      canvas.drawCircle(Offset(cx, 55), 15, paint);
    }
    if (wrongCount >= 2) {
      // Body
      canvas.drawLine(Offset(cx, 70), Offset(cx, 120), paint);
    }
    if (wrongCount >= 3) {
      // Left arm
      canvas.drawLine(Offset(cx, 80), Offset(cx - 25, 105), paint);
    }
    if (wrongCount >= 4) {
      // Right arm
      canvas.drawLine(Offset(cx, 80), Offset(cx + 25, 105), paint);
    }
    if (wrongCount >= 5) {
      // Left leg
      canvas.drawLine(Offset(cx, 120), Offset(cx - 25, 150), paint);
    }
    if (wrongCount >= 6) {
      // Right leg
      canvas.drawLine(Offset(cx, 120), Offset(cx + 25, 150), paint);
    }
  }

  @override
  bool shouldRepaint(_HangmanPainter old) => old.wrongCount != wrongCount;
}
