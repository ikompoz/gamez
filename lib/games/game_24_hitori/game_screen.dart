import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Hitori: shade cells so no number appears twice in any row/column,
// shaded cells don't touch orthogonally, and unshaded cells are all connected.
// 4×4 fixed puzzle with known valid solution.

const _n = 4;

const List<List<int>> _puzzle = [
  [1, 2, 3, 4],
  [3, 1, 2, 3],
  [2, 4, 1, 3],
  [4, 3, 2, 1],
];

// Shaded cells (row, col) in the solution
const Set<(int, int)> _shadedSolution = {
  (1, 3),
  (3, 2),
};

class _GameScreenState extends State<GameScreen> {
  late Set<(int, int)> _shaded;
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
    setState(() => _bestScore = p.getInt('game_24_bestscore') ?? 0);
  }

  Future<void> _saveBest(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('game_24_bestscore', v);
  }

  void _newGame() {
    _shaded = {};
    _won = false;
  }

  void _toggle(int r, int c) {
    if (_won) { return; }
    setState(() {
      final key = (r, c);
      if (_shaded.contains(key)) {
        _shaded.remove(key);
      } else {
        _shaded.add(key);
      }
    });
    _checkWin();
  }

  void _checkWin() {
    if (_shaded.length != _shadedSolution.length) { return; }
    for (final cell in _shadedSolution) {
      if (!_shaded.contains(cell)) { return; }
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
        title: const Text('Hitori'),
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
              'Tap to shade cells.\nNo duplicate in any row/col.\nShaded cells may not touch.\nAll unshaded cells connected.',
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
                  final shaded = _shaded.contains((r, c));
                  return GestureDetector(
                    onTap: () => _toggle(r, c),
                    child: Container(
                      decoration: BoxDecoration(
                        color: shaded ? Colors.blueGrey.shade900 : Colors.blueGrey.shade600,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Center(
                        child: Text(
                          shaded ? '' : '${_puzzle[r][c]}',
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
