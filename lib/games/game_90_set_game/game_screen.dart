import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Each card: [number(0-2), color(0-2), shape(0-2), shading(0-2)]
class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_90_wins';
  int _wins = 0;

  late List<List<int>> _deck;
  late List<List<int>> _hand; // 12 cards on table
  List<int> _selected = []; // indices into _hand
  int _setsFound = 0;
  String? _message;
  bool _won = false;
  final _rng = Random();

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
    _setsFound = 0;
    _selected = [];
    _message = null;
    // Build full 81-card deck
    _deck = [];
    for (int a = 0; a < 3; a++) {
      for (int b = 0; b < 3; b++) {
        for (int c = 0; c < 3; c++) {
          for (int d = 0; d < 3; d++) {
            _deck.add([a, b, c, d]);
          }
        }
      }
    }
    _deck.shuffle(_rng);
    _hand = _deck.sublist(0, 12).map((c) => List<int>.from(c)).toList();
    _deck = _deck.sublist(12);
  }

  bool _isSet(List<int> a, List<int> b, List<int> c) {
    for (int i = 0; i < 4; i++) {
      final s = a[i] + b[i] + c[i];
      if (s % 3 != 0) return false;
    }
    return true;
  }

  bool _hasSetOnTable() {
    for (int i = 0; i < _hand.length; i++) {
      for (int j = i + 1; j < _hand.length; j++) {
        for (int k = j + 1; k < _hand.length; k++) {
          if (_isSet(_hand[i], _hand[j], _hand[k])) return true;
        }
      }
    }
    return false;
  }

  void _onCardTap(int idx) {
    if (_won) return;
    setState(() {
      _message = null;
      if (_selected.contains(idx)) {
        _selected.remove(idx);
        return;
      }
      _selected.add(idx);
      if (_selected.length == 3) {
        final a = _hand[_selected[0]];
        final b = _hand[_selected[1]];
        final c = _hand[_selected[2]];
        if (_isSet(a, b, c)) {
          _setsFound++;
          _message = 'SET! ✓';
          // Replace found cards with deck cards or remove
          final toRemove = List<int>.from(_selected)..sort((x, y) => y.compareTo(x));
          for (final i in toRemove) {
            if (_deck.isNotEmpty) {
              _hand[i] = _deck.removeLast();
            } else {
              _hand.removeAt(i);
            }
          }
          _selected = [];
          if (!_hasSetOnTable() && _deck.isEmpty) {
            _won = true;
            _wins++;
            _saveWins();
          }
        } else {
          _message = 'Not a SET ✗';
          _selected = [];
        }
      }
    });
  }

  static const _colors = [Colors.red, Colors.green, Colors.purple];
  static const _shapeNames = ['●', '■', '▲'];

  Widget _buildCard(List<int> card, bool selected) {
    final number = card[0] + 1;
    final color = _colors[card[1]];
    final shape = _shapeNames[card[2]];
    final shading = card[3]; // 0=solid,1=striped,2=open

    return Container(
      decoration: BoxDecoration(
        color: selected ? Colors.amber[800] : Colors.grey[850],
        border: Border.all(
            color: selected ? Colors.amber : Colors.white24, width: selected ? 3 : 1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(number, (_) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 1),
            child: Text(
              shape,
              style: TextStyle(
                fontSize: 20,
                color: shading == 0
                    ? color
                    : shading == 1
                        ? color.withAlpha(140)
                        : Colors.transparent,
                shadows: shading == 2
                    ? [Shadow(color: color, blurRadius: 0, offset: const Offset(0, 0))]
                    : null,
                foreground: shading == 2
                    ? (Paint()
                      ..style = PaintingStyle.stroke
                      ..strokeWidth = 1.5
                      ..color = color)
                    : null,
              ),
            ),
          );
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SET'),
        actions: [
          Center(
              child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Text('Wins: $_wins',
                      style: const TextStyle(fontSize: 16)))),
          IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () => setState(_newGame)),
        ],
      ),
      body: Column(
        children: [
          if (_won)
            Container(
              color: Colors.green,
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              child: const Text('All SETs found! 🎉',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
            ),
          const Padding(
            padding: EdgeInsets.all(6),
            child: Text(
                'Find groups of 3 cards where each attribute (count, color, shape, fill) is all-same or all-different.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Sets found: $_setsFound',
                    style: const TextStyle(fontSize: 14, color: Colors.white70)),
                Text('Deck: ${_deck.length}',
                    style: const TextStyle(fontSize: 14, color: Colors.white70)),
                if (_message != null)
                  Text(_message!,
                      style: TextStyle(
                          fontSize: 14,
                          color: _message!.contains('✓')
                              ? Colors.green
                              : Colors.red,
                          fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 0.75,
                    mainAxisSpacing: 6,
                    crossAxisSpacing: 6),
                itemCount: _hand.length,
                itemBuilder: (_, i) => GestureDetector(
                  onTap: () => _onCardTap(i),
                  child: _buildCard(_hand[i], _selected.contains(i)),
                ),
              ),
            ),
          ),
          if (!_hasSetOnTable() && !_won)
            Padding(
              padding: const EdgeInsets.all(8),
              child: ElevatedButton(
                onPressed: _deck.isNotEmpty
                    ? () => setState(() {
                          _hand.addAll(_deck.take(3).map((c) => List<int>.from(c)));
                          _deck.removeRange(0, min(3, _deck.length));
                        })
                    : null,
                child: const Text('Add 3 more cards'),
              ),
            ),
        ],
      ),
    );
  }
}
