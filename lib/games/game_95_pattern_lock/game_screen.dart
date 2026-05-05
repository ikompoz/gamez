import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

enum _Phase { showing, input, correct, wrong }

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_95_max_level';
  final _rng = Random();

  int _maxLevel = 0;
  int _level = 3;
  List<int> _sequence = [];
  List<int> _playerInput = [];
  _Phase _phase = _Phase.showing;
  int _highlightedDot = -1;

  @override
  void initState() {
    super.initState();
    _loadMax();
    _startRound();
  }

  Future<void> _loadMax() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _maxLevel = p.getInt(_prefsKey) ?? 0);
  }

  Future<void> _saveMax(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt(_prefsKey, v);
  }

  void _startRound() {
    final all = List.generate(9, (i) => i)..shuffle(_rng);
    _sequence = all.take(_level).toList();
    _playerInput = [];
    _phase = _Phase.showing;
    _highlightedDot = -1;
    _showSequence();
  }

  void _showSequence() async {
    await Future.delayed(const Duration(milliseconds: 400));
    for (int i = 0; i < _sequence.length; i++) {
      if (!mounted) return;
      setState(() => _highlightedDot = _sequence[i]);
      await Future.delayed(const Duration(milliseconds: 600));
      if (!mounted) return;
      setState(() => _highlightedDot = -1);
      await Future.delayed(const Duration(milliseconds: 200));
    }
    if (!mounted) return;
    setState(() => _phase = _Phase.input);
  }

  void _tapDot(int idx) {
    if (_phase != _Phase.input) return;
    final expected = _sequence[_playerInput.length];
    setState(() {
      _playerInput.add(idx);
      _highlightedDot = idx;
    });
    Future.delayed(const Duration(milliseconds: 200), () {
      if (!mounted) return;
      setState(() => _highlightedDot = -1);
    });
    if (idx != expected) {
      setState(() => _phase = _Phase.wrong);
      Future.delayed(const Duration(milliseconds: 1000), () {
        if (mounted) setState(() => _restartGame());
      });
      return;
    }
    if (_playerInput.length == _sequence.length) {
      setState(() => _phase = _Phase.correct);
      if (_level > _maxLevel) {
        _maxLevel = _level;
        _saveMax(_maxLevel);
      }
      Future.delayed(const Duration(milliseconds: 800), () {
        if (!mounted) return;
        setState(() {
          _level++;
          _startRound();
        });
      });
    }
  }

  void _restartGame() {
    _level = 3;
    _startRound();
  }

  Color _dotColor(int idx) {
    if (_phase == _Phase.wrong && _playerInput.isNotEmpty && _playerInput.last == idx) {
      return Colors.redAccent;
    }
    if (_phase == _Phase.correct && _playerInput.contains(idx)) {
      return Colors.greenAccent;
    }
    if (_highlightedDot == idx) return Colors.amberAccent;
    if (_phase == _Phase.input && _playerInput.contains(idx)) return Colors.blue[300]!;
    return Colors.grey[700]!;
  }

  @override
  Widget build(BuildContext context) {
    String statusText;
    switch (_phase) {
      case _Phase.showing:
        statusText = 'Watch the sequence...';
        break;
      case _Phase.input:
        statusText = 'Your turn! (${_playerInput.length}/${_sequence.length})';
        break;
      case _Phase.correct:
        statusText = 'Correct! Next level...';
        break;
      case _Phase.wrong:
        statusText = 'Wrong! Starting over...';
        break;
    }

    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        backgroundColor: Colors.grey[850],
        title: const Text('Pattern Lock', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text('Best: $_maxLevel', style: const TextStyle(color: Colors.white70)),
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
          children: [
            Text('Level: $_level', style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(statusText, style: TextStyle(
              color: _phase == _Phase.wrong ? Colors.redAccent :
                     _phase == _Phase.correct ? Colors.greenAccent : Colors.white70,
              fontSize: 16,
            )),
            const Spacer(),
            SizedBox(
              width: 280,
              height: 280,
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 24,
                  crossAxisSpacing: 24,
                ),
                itemCount: 9,
                itemBuilder: (context, idx) => GestureDetector(
                  onTap: () => _tapDot(idx),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _dotColor(idx),
                    ),
                  ),
                ),
              ),
            ),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey[700]),
              onPressed: () => setState(() => _restartGame()),
              child: const Text('Restart', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
        ),
    );
  }
}
