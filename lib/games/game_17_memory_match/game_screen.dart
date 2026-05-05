import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';
import 'dart:math';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _Card {
  final String emoji;
  bool faceUp;
  bool matched;
  _Card({required this.emoji}) : faceUp = false, matched = false;
}

class _GameScreenState extends State<GameScreen> {
  static const List<String> _emojis = ['🐶', '🐱', '🐭', '🐹', '🐰', '🦊', '🐻', '🐼'];

  final _rng = Random();
  List<_Card> _cards = [];
  final List<int> _flipped = [];
  bool _checking = false;
  int _moves = 0;
  int _pairs = 0;
  int _bestScore = 0;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _bestScore = prefs.getInt('game_17_bestscore') ?? 0);
  }

  Future<void> _saveBest(int moves) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_17_bestscore', moves);
  }

  void _newGame() {
    final deck = [..._emojis, ..._emojis];
    deck.shuffle(_rng);
    setState(() {
      _cards = deck.map((e) => _Card(emoji: e)).toList();
      _flipped.clear();
      _checking = false;
      _moves = 0;
      _pairs = 0;
    });
  }

  void _onTap(int index) {
    if (_checking) return;
    final card = _cards[index];
    if (card.faceUp || card.matched) return;
    if (_flipped.length == 2) return;

    setState(() {
      card.faceUp = true;
      _flipped.add(index);
    });

    if (_flipped.length == 2) {
      _moves++;
      _checking = true;
      Future.delayed(const Duration(milliseconds: 900), _checkMatch);
    }
  }

  void _checkMatch() {
    if (!mounted) return;
    final a = _flipped[0];
    final b = _flipped[1];
    setState(() {
      if (_cards[a].emoji == _cards[b].emoji) {
        _cards[a].matched = true;
        _cards[b].matched = true;
        _pairs++;
        if (_pairs == 8) {
          if (_bestScore == 0 || _moves < _bestScore) {
            _bestScore = _moves;
            _saveBest(_bestScore);
          }
          Future.delayed(const Duration(milliseconds: 300), _showWinDialog);
        }
      } else {
        _cards[a].faceUp = false;
        _cards[b].faceUp = false;
      }
      _flipped.clear();
      _checking = false;
    });
  }

  void _showWinDialog() {
    if (!mounted) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('You Win!'),
        content: Text('Pairs matched in $_moves moves.\nBest: $_bestScore moves'),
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
        title: const Text('Memory Match'),
        actions: [
          if (_bestScore > 0)
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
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
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text('Moves: $_moves', style: const TextStyle(fontSize: 16, color: Colors.white70)),
                Text('Pairs: $_pairs / 8', style: const TextStyle(fontSize: 16, color: Colors.white70)),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                ),
                itemCount: 16,
                itemBuilder: (context, i) => _buildCard(i),
              ),
            ),
          ),
        ],
      ),
        ),
    );
  }

  Widget _buildCard(int i) {
    final card = _cards[i];
    final revealed = card.faceUp || card.matched;
    return GestureDetector(
      onTap: () => _onTap(i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: card.matched
              ? const Color(0xFF2E7D32)
              : revealed
                  ? const Color(0xFF37474F)
                  : const Color(0xFF1565C0),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: card.matched ? Colors.green : Colors.white24,
            width: 1.5,
          ),
        ),
        child: Center(
          child: revealed
              ? Text(card.emoji, style: const TextStyle(fontSize: 30))
              : const Text('?', style: TextStyle(fontSize: 28, color: Colors.white54)),
        ),
      ),
    );
  }
}
