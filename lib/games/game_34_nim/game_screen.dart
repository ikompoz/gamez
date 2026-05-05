import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Nim: take turns removing 1–3 objects from a pile.
// The player who takes the last object wins.
// AI uses optimal nim strategy.

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _maxPile = 15;
  int _pile = _maxPile;
  bool _playerTurn = true;
  bool _over = false;
  String _message = '';
  int _wins = 0;
  int _best = 0;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _best = p.getInt('game_34_bestscore') ?? 0);
  }

  Future<void> _saveBest(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('game_34_bestscore', v);
  }

  void _newGame() {
    _pile = _maxPile;
    _playerTurn = true;
    _over = false;
    _message = 'Your turn — take 1, 2 or 3 objects.';
  }

  void _take(int n) {
    if (!_playerTurn || _over || n > _pile || n < 1) return;
    setState(() {
      _pile -= n;
      if (_pile == 0) {
        _over = true;
        _wins++;
        if (_wins > _best) {
          _best = _wins;
          _saveBest(_best);
        }
        _message = 'You took the last one — You Win! 🎉';
        return;
      }
      _playerTurn = false;
      _message = 'You took $n. AI thinking…';
    });
    Future.delayed(const Duration(milliseconds: 600), _aiMove);
  }

  void _aiMove() {
    if (_over) return;
    // Optimal: leave opponent at a multiple of 4
    final rem = _pile % 4;
    final take = rem == 0 ? Random().nextInt(3) + 1 : rem;
    setState(() {
      _pile -= take;
      if (_pile == 0) {
        _over = true;
        _wins = 0;
        _message = 'AI took $take — AI Wins! Better luck next time.';
        return;
      }
      _playerTurn = true;
      _message = 'AI took $take. Your turn — take 1, 2 or 3.';
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nim'),
        actions: [IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame))],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _scorebox('Wins', '$_wins', cs),
                _scorebox('Best streak', '$_best', cs),
                _scorebox('Pile', '$_pile', cs),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(_message,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: cs.onSurface.withValues(alpha: 0.8))),
          const SizedBox(height: 24),
          // Object display
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: List.generate(_pile, (i) => Icon(Icons.circle, size: 36, color: cs.primary)),
              ),
            ),
          ),
          if (!_over && _playerTurn) ...[
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [1, 2, 3].map((n) {
                  final enabled = n <= _pile;
                  return ElevatedButton(
                    onPressed: enabled ? () => _take(n) : null,
                    child: Text('Take $n'),
                  );
                }).toList(),
              ),
            ),
          ],
          if (_over)
            Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(
                onPressed: () => setState(_newGame),
                child: const Text('Play Again'),
              ),
            ),
          const SizedBox(height: 16),
        ],
      ),
        ),
    );
  }

  Widget _scorebox(String label, String val, ColorScheme cs) => Column(children: [
        Text(val, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: cs.primary)),
        Text(label, style: TextStyle(fontSize: 11, color: cs.onSurface.withValues(alpha: 0.6))),
      ]);
}
