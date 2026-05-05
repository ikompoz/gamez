import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const int _codeLength = 4;
  static const int _maxAttempts = 10;
  static const List<Color> _colors = [
    Color(0xFFE53935),
    Color(0xFF1E88E5),
    Color(0xFF43A047),
    Color(0xFFFDD835),
    Color(0xFFFB8C00),
    Color(0xFF8E24AA),
  ];
  static const List<String> _colorNames = [
    'Red', 'Blue', 'Green', 'Yellow', 'Orange', 'Purple',
  ];

  late List<int> _secret;
  late List<List<int>> _guesses;
  late List<List<int>> _feedback;
  late List<int> _currentGuess;
  int _selectedSlot = 0;
  bool _won = false;
  bool _lost = false;
  int _bestScore = 0;
  final _rng = Random();

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _bestScore = prefs.getInt('game_11_bestscore') ?? 0);
  }

  Future<void> _saveBest(int score) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_11_bestscore', score);
  }

  void _newGame() {
    _secret = List.generate(_codeLength, (_) => _rng.nextInt(_colors.length));
    _guesses = [];
    _feedback = [];
    _currentGuess = List.filled(_codeLength, -1);
    _selectedSlot = 0;
    _won = false;
    _lost = false;
  }

  List<int> _calcFeedback(List<int> guess) {
    int blacks = 0;
    int whites = 0;
    final secretCopy = List<int>.from(_secret);
    final guessCopy = List<int>.from(guess);

    for (int i = 0; i < _codeLength; i++) {
      if (guessCopy[i] == secretCopy[i]) {
        blacks++;
        secretCopy[i] = -1;
        guessCopy[i] = -2;
      }
    }
    for (int i = 0; i < _codeLength; i++) {
      if (guessCopy[i] == -2) continue;
      final idx = secretCopy.indexOf(guessCopy[i]);
      if (idx != -1) {
        whites++;
        secretCopy[idx] = -1;
      }
    }
    return [blacks, whites];
  }

  void _selectColor(int colorIdx) {
    if (_won || _lost) return;
    setState(() {
      _currentGuess[_selectedSlot] = colorIdx;
      if (_selectedSlot < _codeLength - 1) _selectedSlot++;
    });
  }

  void _selectSlot(int slot) {
    if (_won || _lost) return;
    setState(() => _selectedSlot = slot);
  }

  void _submitGuess() {
    if (_won || _lost) return;
    if (_currentGuess.any((c) => c == -1)) return;

    setState(() {
      final guess = List<int>.from(_currentGuess);
      final fb = _calcFeedback(guess);
      _guesses.add(guess);
      _feedback.add(fb);

      if (fb[0] == _codeLength) {
        _won = true;
        final attemptsLeft = _maxAttempts - _guesses.length;
        final score = attemptsLeft * 10;
        if (score > _bestScore) {
          _bestScore = score;
          _saveBest(score);
        }
      } else if (_guesses.length >= _maxAttempts) {
        _lost = true;
      } else {
        _currentGuess = List.filled(_codeLength, -1);
        _selectedSlot = 0;
      }
    });

    if (_won || _lost) {
      Future.delayed(const Duration(milliseconds: 300), _showEndDialog);
    }
  }

  void _showEndDialog() {
    if (!mounted) return;
    final attemptsLeft = _maxAttempts - _guesses.length;
    final score = _won ? attemptsLeft * 10 : 0;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: Text(_won ? 'You cracked it!' : 'Game Over'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_won) Text('Score: $score${score == _bestScore ? "  (New Best!)" : ""}'),
            if (_lost) ...[
              const Text('The secret code was:'),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: _secret.map((c) => Container(
                  width: 28,
                  height: 28,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: _colors[c],
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white38),
                  ),
                )).toList(),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(_newGame);
            },
            child: const Text('Play Again'),
          ),
        ],
      ),
    );
  }

  Widget _buildPegDot(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white30),
      ),
    );
  }

  Widget _buildFeedbackPegs(List<int> fb) {
    final blacks = fb[0];
    final whites = fb[1];
    final dots = <Widget>[];
    for (int i = 0; i < blacks; i++) {
      dots.add(_buildPegDot(Colors.black, 10));
    }
    for (int i = 0; i < whites; i++) {
      dots.add(_buildPegDot(Colors.white, 10));
    }
    while (dots.length < _codeLength) {
      dots.add(_buildPegDot(Colors.grey.shade800, 10));
    }
    return SizedBox(
      width: 48,
      child: Wrap(
        spacing: 2,
        runSpacing: 2,
        children: dots,
      ),
    );
  }

  Widget _buildGuessRow(List<int> guess, List<int> fb, {bool isCurrent = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ...List.generate(_codeLength, (i) {
            final isSelected = isCurrent && i == _selectedSlot;
            final colorIdx = guess[i];
            final color = colorIdx >= 0 ? _colors[colorIdx] : Colors.grey.shade800;
            return GestureDetector(
              onTap: isCurrent ? () => _selectSlot(i) : null,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: 40,
                height: 40,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected ? Colors.white : Colors.white30,
                    width: isSelected ? 3 : 1,
                  ),
                  boxShadow: isSelected
                      ? [const BoxShadow(color: Colors.white30, blurRadius: 8, spreadRadius: 1)]
                      : null,
                ),
              ),
            );
          }),
          const SizedBox(width: 12),
          isCurrent
              ? SizedBox(
                  width: 48,
                  child: ElevatedButton(
                    onPressed: _currentGuess.any((c) => c == -1) ? null : _submitGuess,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                      minimumSize: Size.zero,
                    ),
                    child: const Text('OK', style: TextStyle(fontSize: 12)),
                  ),
                )
              : _buildFeedbackPegs(fb),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mastermind'),
        actions: [
          if (_bestScore > 0)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Center(
                child: Text('Best: $_bestScore', style: const TextStyle(color: Colors.white)),
              ),
            ),
          IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame)),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              'Attempt ${_guesses.length + (_won || _lost ? 0 : 1)} / $_maxAttempts',
              style: const TextStyle(fontSize: 16, color: Colors.white70),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              reverse: true,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  ...List.generate(_guesses.length, (i) =>
                      _buildGuessRow(_guesses[i], _feedback[i])),
                  if (!_won && !_lost)
                    _buildGuessRow(_currentGuess, [], isCurrent: true),
                ],
              ),
            ),
          ),
          if (!_won && !_lost) ...[
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Choose a color:', style: TextStyle(color: Colors.white70, fontSize: 13)),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(_colors.length, (i) => GestureDetector(
                      onTap: () => _selectColor(i),
                      child: Tooltip(
                        message: _colorNames[i],
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: _colors[i],
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white30, width: 2),
                            boxShadow: [BoxShadow(color: _colors[i].withAlpha(100), blurRadius: 6)],
                          ),
                        ),
                      ),
                    )),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 8),
        ],
      ),
        ),
    );
  }
}
