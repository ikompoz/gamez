import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Akari (Light Up): place bulbs on white cells.
// Bulbs illuminate entire row/col until blocked by a black cell.
// No two bulbs may illuminate each other.
// Black cells with numbers = exactly that many adjacent bulbs.
// All white cells must be illuminated.

const _n = 5;

// -1 = white, -2 = black no clue, 0..4 = black with clue
const List<List<int>> _grid = [
  [-2,  -1,  -2,  -1,  -2],
  [-1,  -1,  -1,  -1,  -1],
  [-1,   1,  -1,   1,  -1],
  [-1,  -1,  -1,  -1,  -1],
  [-2,  -1,  -2,  -1,  -2],
];

// Solution bulb positions
const Set<(int, int)> _bulbSolution = {
  (0, 1), (0, 3),
  (1, 0), (1, 4),
  (2, 2),
  (3, 0), (3, 4),
  (4, 1), (4, 3),
};

class _GameScreenState extends State<GameScreen> {
  Set<(int, int)> _bulbs = {};
  int _bestScore = 0;
  bool _won = false;

  @override
  void initState() {
    super.initState();
    _loadBest();
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _bestScore = p.getInt('game_27_bestscore') ?? 0);
  }

  Future<void> _saveBest(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('game_27_bestscore', v);
  }

  void _newGame() {
    _bulbs = {};
    _won = false;
  }

  bool _isBlack(int r, int c) => _grid[r][c] >= -2 && _grid[r][c] != -1;

  Set<(int, int)> _lit() {
    final lit = <(int, int)>{};
    for (final (br, bc) in _bulbs) {
      lit.add((br, bc));
      for (int r = br - 1; r >= 0 && !_isBlack(r, bc); r--) { lit.add((r, bc)); }
      for (int r = br + 1; r < _n && !_isBlack(r, bc); r++) { lit.add((r, bc)); }
      for (int c = bc - 1; c >= 0 && !_isBlack(br, c); c--) { lit.add((br, c)); }
      for (int c = bc + 1; c < _n && !_isBlack(br, c); c++) { lit.add((br, c)); }
    }
    return lit;
  }

  void _toggle(int r, int c) {
    if (_won || _isBlack(r, c)) { return; }
    setState(() {
      final key = (r, c);
      if (_bulbs.contains(key)) {
        _bulbs.remove(key);
      } else {
        _bulbs.add(key);
      }
    });
    _checkWin();
  }

  void _checkWin() {
    if (_bulbs.length != _bulbSolution.length) { return; }
    for (final b in _bulbSolution) {
      if (!_bulbs.contains(b)) { return; }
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
        title: const Text('All lit up!'),
        content: Text('Wins: $_bestScore'),
        actions: [
          TextButton(onPressed: () { Navigator.pop(context); setState(_newGame); }, child: const Text('Play Again')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final litCells = _lit();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Akari'),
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
              'Tap white cells to place bulbs (💡).\nBulbs illuminate rows & cols. Numbers = adjacent bulbs required.\nIlluminate every white cell.',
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
                  final black = _isBlack(r, c);
                  final hasBulb = _bulbs.contains((r, c));
                  final isLit = litCells.contains((r, c));
                  final clueVal = _grid[r][c];
                  Color bg;
                  if (black) {
                    bg = Colors.black;
                  } else if (hasBulb) {
                    bg = Colors.yellow.shade700;
                  } else if (isLit) {
                    bg = Colors.yellow.shade900.withValues(alpha: 0.5);
                  } else {
                    bg = Colors.blueGrey.shade700;
                  }
                  return GestureDetector(
                    onTap: () => _toggle(r, c),
                    child: Container(
                      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(4)),
                      child: Center(
                        child: Text(
                          black && clueVal >= 0 ? '$clueVal' : (hasBulb ? '💡' : ''),
                          style: const TextStyle(fontSize: 18),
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
