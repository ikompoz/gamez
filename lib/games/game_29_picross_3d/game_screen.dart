import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Picross Slice: three independent 5-cell strip nonograms (row, column, depth).
// Each strip has clues and you fill/empty cells to match.
// Solving all three strips wins the game.

const _stripLen = 5;

class _Strip {
  final String label;
  final List<int> clues; // run lengths
  final List<bool> solution;
  const _Strip({required this.label, required this.clues, required this.solution});
}

const _strips = [
  _Strip(label: 'Row',   clues: [2, 1], solution: [true,  true,  false, true,  false]),
  _Strip(label: 'Col',   clues: [1, 2], solution: [false, true,  false, true,  true ]),
  _Strip(label: 'Depth', clues: [3],    solution: [false, true,  true,  true,  false]),
];

class _GameScreenState extends State<GameScreen> {
  late List<List<bool?>> _grids;
  int _bestScore = 0;
  bool _won = false;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _bestScore = p.getInt('game_29_bestscore') ?? 0);
  }

  Future<void> _saveBest(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('game_29_bestscore', v);
  }

  void _newGame() {
    _grids = List.generate(_strips.length, (_) => List.filled(_stripLen, null));
    _won = false;
  }

  void _toggle(int stripIdx, int cellIdx) {
    if (_won) { return; }
    setState(() {
      final cur = _grids[stripIdx][cellIdx];
      _grids[stripIdx][cellIdx] = cur == null ? true : (cur == true ? false : null);
    });
    _checkWin();
  }

  void _checkWin() {
    for (int s = 0; s < _strips.length; s++) {
      for (int c = 0; c < _stripLen; c++) {
        if (_grids[s][c] != _strips[s].solution[c]) { return; }
      }
    }
    setState(() {
      _won = true;
      _bestScore++;
    });
    _saveBest(_bestScore);
    WidgetsBinding.instance.addPostFrameCallback((_) => _showWin());
  }

  void _showWin() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('All strips solved!'),
        content: Text('Wins: $_bestScore'),
        actions: [
          TextButton(onPressed: () { Navigator.pop(context); setState(_newGame); }, child: const Text('Play Again')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Picross Slice'),
        actions: [
          if (_bestScore > 0) Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: Center(child: Text('Wins: $_bestScore'))),
          IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame)),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              'Tap: empty → filled → empty.\nMatch the clue numbers (run lengths) for each strip.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13),
            ),
          ),
          ...List.generate(_strips.length, (s) => _buildStrip(s)),
        ],
      ),
        ),
    );
  }

  Widget _buildStrip(int s) {
    final strip = _strips[s];
    final clueStr = strip.clues.join(' ');
    final stripSolved = List.generate(_stripLen, (c) => _grids[s][c] == strip.solution[c]).every((v) => v);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
      child: Row(
        children: [
          SizedBox(
            width: 60,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(strip.label, style: const TextStyle(fontSize: 12, color: Colors.white54)),
                Text(clueStr, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          ...List.generate(_stripLen, (c) {
            final state = _grids[s][c];
            Color bg;
            if (state == true) {
              bg = stripSolved ? Colors.green.shade700 : Colors.deepPurple.shade400;
            } else if (state == false) {
              bg = Colors.black26;
            } else {
              bg = Colors.blueGrey.shade700;
            }
            return GestureDetector(
              onTap: () => _toggle(s, c),
              child: Container(
                width: 44, height: 44,
                margin: const EdgeInsets.all(3),
                decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(6)),
                child: state == false ? const Center(child: Text('✕', style: TextStyle(color: Colors.white38))) : null,
              ),
            );
          }),
          const SizedBox(width: 8),
          Icon(stripSolved ? Icons.check_circle : Icons.radio_button_unchecked, color: stripSolved ? Colors.green : Colors.white24, size: 20),
        ],
      ),
    );
  }
}
