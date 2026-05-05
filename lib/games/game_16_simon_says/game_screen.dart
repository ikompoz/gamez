import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';
import 'dart:math';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

enum _Phase { idle, showing, input, gameOver }

class _GameScreenState extends State<GameScreen> {
  static const List<Color> _colors = [
    Color(0xFFE53935),
    Color(0xFF1E88E5),
    Color(0xFF43A047),
    Color(0xFFFDD835),
  ];
  static const List<String> _labels = ['Red', 'Blue', 'Green', 'Yellow'];

  final _rng = Random();
  final List<int> _sequence = [];
  int _playerIndex = 0;
  int _level = 0;
  int _bestScore = 0;
  _Phase _phase = _Phase.idle;
  int? _highlighted;

  @override
  void initState() {
    super.initState();
    _loadBest();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _bestScore = prefs.getInt('game_16_bestscore') ?? 0);
  }

  Future<void> _saveBest(int score) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_16_bestscore', score);
  }

  void _newGame() {
    setState(() {
      _sequence.clear();
      _playerIndex = 0;
      _level = 0;
      _highlighted = null;
      _phase = _Phase.idle;
    });
  }

  void _startRound() {
    _sequence.add(_rng.nextInt(4));
    _level = _sequence.length;
    _playerIndex = 0;
    _phase = _Phase.showing;
    _playSequence();
  }

  Duration get _showDuration {
    final speed = (_level / 5).floor();
    return Duration(milliseconds: max(300, 800 - speed * 100));
  }

  Duration get _pauseDuration {
    final speed = (_level / 5).floor();
    return Duration(milliseconds: max(200, 400 - speed * 50));
  }

  Future<void> _playSequence() async {
    await Future.delayed(const Duration(milliseconds: 600));
    for (final idx in _sequence) {
      if (!mounted || _phase != _Phase.showing) return;
      setState(() => _highlighted = idx);
      await Future.delayed(_showDuration);
      if (!mounted) return;
      setState(() => _highlighted = null);
      await Future.delayed(_pauseDuration);
    }
    if (!mounted) return;
    setState(() => _phase = _Phase.input);
  }

  void _onButtonTap(int idx) {
    if (_phase != _Phase.input) return;

    setState(() => _highlighted = idx);
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) setState(() => _highlighted = null);
    });

    if (idx != _sequence[_playerIndex]) {
      _endGame();
      return;
    }

    _playerIndex++;
    if (_playerIndex == _sequence.length) {
      if (_level > _bestScore) {
        _bestScore = _level;
        _saveBest(_bestScore);
      }
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) _startRound();
      });
    }
  }

  void _endGame() {
    setState(() => _phase = _Phase.gameOver);
    Future.delayed(const Duration(milliseconds: 400), _showGameOverDialog);
  }

  void _showGameOverDialog() {
    if (!mounted) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Game Over!'),
        content: Text(
          'You reached level $_level!\nBest: $_bestScore',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _newGame();
            },
            child: const Text('Play Again'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simon Says'),
        actions: [
          if (_bestScore > 0)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Center(
                child: Text('Best: $_bestScore', style: const TextStyle(color: Colors.white)),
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
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              children: [
                Text(
                  _phase == _Phase.idle
                      ? 'Press Start to play'
                      : _phase == _Phase.showing
                          ? 'Watch the sequence...'
                          : _phase == _Phase.input
                              ? 'Your turn! (${_sequence.length - _playerIndex} left)'
                              : 'Game Over!',
                  style: const TextStyle(fontSize: 16, color: Colors.white70),
                ),
                const SizedBox(height: 4),
                Text(
                  'Level: $_level',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: _buildButtons(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 32),
            child: _phase == _Phase.idle
                ? ElevatedButton(
                    onPressed: _startRound,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                      backgroundColor: Colors.white12,
                    ),
                    child: const Text('Start', style: TextStyle(fontSize: 18)),
                  )
                : Text(
                    _phase == _Phase.showing ? 'Memorize...' : '',
                    style: const TextStyle(color: Colors.grey),
                  ),
          ),
        ],
      ),
        ),
    );
  }

  Widget _buildButtons() {
    return GridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: List.generate(4, (i) {
        final isHighlighted = _highlighted == i;
        final isInteractive = _phase == _Phase.input;

        return GestureDetector(
          onTap: isInteractive ? () => _onButtonTap(i) : null,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 100),
            decoration: BoxDecoration(
              color: isHighlighted
                  ? _colors[i]
                  : _colors[i].withAlpha(isInteractive ? 180 : 80),
              borderRadius: BorderRadius.circular(16),
              boxShadow: isHighlighted
                  ? [
                      BoxShadow(
                        color: _colors[i].withAlpha(200),
                        blurRadius: 20,
                        spreadRadius: 4,
                      )
                    ]
                  : [],
            ),
            child: Center(
              child: Text(
                _labels[i],
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: isHighlighted ? Colors.white : Colors.white54,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
