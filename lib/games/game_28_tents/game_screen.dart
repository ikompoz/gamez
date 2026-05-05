import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Tents: place tents adjacent to trees (one tent per tree).
// Tents may not touch each other (even diagonally).
// Row/col counts show number of tents in that row/col.

const _n = 5;

// Grid: true = tree
const List<List<bool>> _trees = [
  [false, true,  false, false, false],
  [false, false, false, true,  false],
  [true,  false, false, false, false],
  [false, false, true,  false, false],
  [false, false, false, false, true ],
];

// Solution tents

const Set<(int, int)> _solution = {(0, 0), (0, 3), (2, 2), (3, 0), (4, 3)};
const List<int> _rowCounts = [2, 0, 1, 1, 1];
const List<int> _colCounts = [2, 0, 1, 2, 0];

class _GameScreenState extends State<GameScreen> {
  Set<(int, int)> _tents = {};
  int _bestScore = 0;
  bool _won = false;

  @override
  void initState() {
    super.initState();
    _loadBest();
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _bestScore = p.getInt('game_28_bestscore') ?? 0);
  }

  Future<void> _saveBest(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('game_28_bestscore', v);
  }

  void _newGame() {
    _tents = {};
    _won = false;
  }

  void _toggle(int r, int c) {
    if (_won || _trees[r][c]) { return; }
    setState(() {
      final key = (r, c);
      if (_tents.contains(key)) {
        _tents.remove(key);
      } else {
        _tents.add(key);
      }
    });
    _checkWin();
  }

  void _checkWin() {
    if (_tents.length != _solution.length) { return; }
    for (final t in _solution) {
      if (!_tents.contains(t)) { return; }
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
        title: const Text('All camped!'),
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
        title: const Text('Tents'),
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
              'Tap to place tents (⛺). One tent per tree (🌲), adjacent (not diagonal).\nTents may not touch each other. Match row/col counts.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13),
            ),
          ),
          Center(
            child: Column(
              children: [
                // Col count header
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(width: 46),
                    ...List.generate(_n, (c) => SizedBox(width: 46, child: Center(child: Text('${_colCounts[c]}', style: const TextStyle(fontWeight: FontWeight.bold))))),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: List.generate(_n, (r) => SizedBox(height: 46, child: Center(child: Text('${_rowCounts[r]}', style: const TextStyle(fontWeight: FontWeight.bold))))),
                    ),
                    SizedBox(
                      width: 230, height: 230,
                      child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: _n, mainAxisSpacing: 3, crossAxisSpacing: 3,
                        ),
                        itemCount: _n * _n,
                        itemBuilder: (_, idx) {
                          final r = idx ~/ _n, c = idx % _n;
                          final isTree = _trees[r][c];
                          final isTent = _tents.contains((r, c));
                          return GestureDetector(
                            onTap: () => _toggle(r, c),
                            child: Container(
                              decoration: BoxDecoration(
                                color: isTree ? Colors.green.shade800 : Colors.blueGrey.shade700,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Center(
                                child: Text(
                                  isTree ? '🌲' : (isTent ? '⛺' : ''),
                                  style: const TextStyle(fontSize: 20),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
        ),
    );
  }
}
