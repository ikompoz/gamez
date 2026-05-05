import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Nurikabe: paint cells black (sea) or white (island).
// Number clues = island size. Islands must be exactly that size.
// Sea cells must all be connected. No 2×2 block of sea.
// 5×5 fixed puzzle.

const _n = 5;

// Clue cells: (row, col) -> island size
const Map<(int, int), int> _clues = {
  (0, 0): 2,
  (0, 3): 3,
  (2, 2): 1,
  (4, 1): 2,
  (4, 4): 2,
};

// Solution: true = sea (black), false = island (white)
const List<List<bool>> _solution = [
  [false, false, true,  false, false],
  [true,  true,  true,  false, true ],
  [true,  true,  false, true,  true ],
  [true,  false, true,  true,  true ],
  [true,  false, true,  false, false],
];

class _GameScreenState extends State<GameScreen> {
  late List<List<bool?>> _grid; // null=unset, true=sea, false=island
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
    setState(() => _bestScore = p.getInt('game_25_bestscore') ?? 0);
  }

  Future<void> _saveBest(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('game_25_bestscore', v);
  }

  void _newGame() {
    _grid = List.generate(_n, (_) => List.filled(_n, null));
    _won = false;
  }

  void _toggle(int r, int c) {
    if (_won || _clues.containsKey((r, c))) { return; }
    setState(() {
      final cur = _grid[r][c];
      _grid[r][c] = cur == null ? true : (cur == true ? false : null);
    });
    _checkWin();
  }

  void _checkWin() {
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        final expected = _solution[r][c];
        final actual = _clues.containsKey((r, c)) ? false : _grid[r][c];
        if (actual != expected) { return; }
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
        title: const Text('Solved!'),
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
        title: const Text('Nurikabe'),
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
              'Tap: empty → sea (blue) → island (white) → empty.\nNumbers show island sizes. Sea must be connected. No 2×2 sea.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13),
            ),
          ),
          Center(
            child: SizedBox(
              width: 280, height: 280,
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: _n, mainAxisSpacing: 3, crossAxisSpacing: 3,
                ),
                itemCount: _n * _n,
                itemBuilder: (_, idx) {
                  final r = idx ~/ _n, c = idx % _n;
                  final clue = _clues[(r, c)];
                  final state = clue != null ? false : _grid[r][c];
                  Color bg;
                  if (clue != null) {
                    bg = Colors.white12;
                  } else if (state == true) {
                    bg = Colors.blue.shade900;
                  } else if (state == false) {
                    bg = Colors.white24;
                  } else {
                    bg = Colors.blueGrey.shade700;
                  }
                  return GestureDetector(
                    onTap: () => _toggle(r, c),
                    child: Container(
                      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(4)),
                      child: Center(
                        child: Text(
                          clue != null ? '$clue' : '',
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
        ),
    );
  }
}
