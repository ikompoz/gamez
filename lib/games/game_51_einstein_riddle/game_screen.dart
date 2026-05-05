import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Einstein's Riddle (Zebra Puzzle) – 5 houses, 5 attributes.
// The classic puzzle: player fills a 5×5 grid using the given clues.

const _attrNames = ['Nationality', 'Color', 'Drink', 'Smoke', 'Pet'];

const _options = [
  ['Brit', 'Swede', 'Dane', 'Norwegian', 'German'],
  ['Red', 'Green', 'White', 'Yellow', 'Blue'],
  ['Tea', 'Coffee', 'Milk', 'Beer', 'Water'],
  ['Marlboro', 'Dunhill', 'Blend', 'BlueMaster', 'Prince'],
  ['Dog', 'Bird', 'Cat', 'Horse', 'Fish'],
];

// Canonical Zebra puzzle solution (houses 1-5, zero-indexed 0-4)
// House:        1(h0)      2(h1)      3(h2)     4(h3)      5(h4)
// Nationality: Norwegian  Brit       Dane       Swede      German
// Color:       Yellow     Red        Blue       Green      White
// Drink:       Water      Tea        Milk       Coffee     Beer
// Smoke:       Dunhill    Marlboro   Blend      Prince     BlueMaster
// Pet:         Cat        Bird       Horse      Dog        Fish
const List<List<int>> _canonicalAnswer = [
  [3, 0, 2, 1, 4], // Nationality option index per house
  [3, 0, 4, 2, 1], // Color option index per house
  [4, 0, 2, 1, 3], // Drink option index per house
  [1, 0, 2, 4, 3], // Smoke option index per house
  [2, 0, 3, 4, 1], // Pet option index per house
];

const _clues = [
  'The Brit lives in the Red house.',
  'The Swede keeps Dogs.',
  'The Dane drinks Tea.',
  'The Green house is immediately to the left of the White house.',
  'The owner of the Green house drinks Coffee.',
  'The person who smokes Marlboro keeps Birds.',
  'The owner of the Yellow house smokes Dunhill.',
  'The man living in the center house drinks Milk.',
  'The Norwegian lives in the first house.',
  'The man who smokes Blend lives next to the Cat keeper.',
  'The man who keeps Horses lives next to the Dunhill smoker.',
  'The BlueMaster smoker drinks Beer.',
  'The German smokes Prince.',
  'The Norwegian lives next to the Blue house.',
  'The man who smokes Blend has a neighbor who drinks Water.',
];

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_51_wins';
  int _wins = 0;

  // board[attr][house] = selected option index, or -1 for empty
  late List<List<int>> _board;
  bool _won = false;
  bool _showClues = false;

  @override
  void initState() {
    super.initState();
    _newGame();
    _loadWins();
  }

  Future<void> _loadWins() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _wins = prefs.getInt(_prefsKey) ?? 0);
  }

  Future<void> _incrementWins() async {
    final prefs = await SharedPreferences.getInstance();
    _wins++;
    await prefs.setInt(_prefsKey, _wins);
  }

  void _newGame() {
    _board = List.generate(5, (_) => List.filled(5, -1));
    _won = false;
  }

  void _cycleCell(int attr, int house) {
    if (_won) return;
    setState(() {
      _board[attr][house] = _board[attr][house] + 1 >= 5 ? -1 : _board[attr][house] + 1;
      _checkWin();
    });
  }

  void _checkWin() {
    for (int a = 0; a < 5; a++) {
      for (int h = 0; h < 5; h++) {
        if (_board[a][h] != _canonicalAnswer[a][h]) return;
      }
    }
    _won = true;
    _incrementWins();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Einstein's Riddle"),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text('Wins: $_wins', style: const TextStyle(fontSize: 16)),
            ),
          ),
          IconButton(
            icon: Icon(_showClues ? Icons.grid_on : Icons.help_outline),
            tooltip: _showClues ? 'Show Grid' : 'Show Clues',
            onPressed: () => setState(() => _showClues = !_showClues),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => setState(_newGame),
          ),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: _showClues ? _buildClues() : _buildGrid(),
        ),
    );
  }

  Widget _buildClues() {
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: _clues.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (_, i) => ListTile(
        leading: CircleAvatar(child: Text('${i + 1}')),
        title: Text(_clues[i]),
        dense: true,
      ),
    );
  }

  Widget _buildGrid() {
    return Column(
      children: [
        if (_won)
          Container(
            color: Colors.green,
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            child: const Text('Solved! 🎉',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              const SizedBox(width: 90),
              for (int h = 0; h < 5; h++)
                Expanded(
                  child: Center(
                    child: Text('H${h + 1}',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: 5,
            itemBuilder: (_, attr) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 8, 8, 2),
                    child: Text(_attrNames[attr],
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 13)),
                  ),
                  SizedBox(
                    height: 48,
                    child: Row(
                      children: [
                        const SizedBox(width: 8),
                        for (int h = 0; h < 5; h++)
                          Expanded(child: _buildCell(attr, h)),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                ],
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            'Tap a cell to cycle through options. Use clues (?) to deduce the solution.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey[600], fontSize: 12),
          ),
        ),
      ],
    );
  }

  Widget _buildCell(int attr, int house) {
    final val = _board[attr][house];
    Color? bg;
    if (_won && val == _canonicalAnswer[attr][house]) bg = Colors.green[100];

    return GestureDetector(
      onTap: () => _cycleCell(attr, house),
      child: Container(
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: bg ?? Colors.blue[50],
          border: Border.all(color: Colors.blue[200]!),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Center(
          child: Text(
            val == -1 ? '?' : _options[attr][val],
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w600,
              color: val == -1 ? Colors.grey : Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
