import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_80_wins';
  static const _n = 6;
  int _wins = 0;
  int _puzzleIdx = 0;

  // Cell states: 0=empty, 1=forward mirror (/), 2=back mirror (\), 3=fixed mirror (/), 4=fixed mirror (\)
  static const _puzzles = [
    {
      'fixed': [[1, 2, 4], [3, 4, 1]],
      'target': [5, 5],
      'entry': 0,
    },
    {
      'fixed': [[0, 3, 3], [2, 2, 4], [4, 1, 3]],
      'target': [5, 4],
      'entry': 0,
    },
  ];

  late List<List<int>> _grid;
  late List<int> _target;
  late int _entryRow;
  bool _won = false;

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
    final puzzle = _puzzles[_puzzleIdx % _puzzles.length];
    _grid = List.generate(_n, (_) => List.filled(_n, 0));
    for (final f in (puzzle['fixed'] as List)) {
      _grid[f[0] as int][f[1] as int] = f[2] as int;
    }
    _target = List<int>.from(puzzle['target'] as List);
    _entryRow = puzzle['entry'] as int;
  }

  void _onTap(int r, int c) {
    if (_won) return;
    final v = _grid[r][c];
    if (v == 3 || v == 4) return; // fixed
    setState(() {
      _grid[r][c] = (v + 1) % 3; // 0→1→2→0
      _checkWin();
    });
  }

  List<List<int>> _traceLaser() {
    final path = <List<int>>[];
    int r = _entryRow, c = 0;
    int dr = 0, dc = 1;
    final visited = <String>{};
    while (r >= 0 && r < _n && c >= 0 && c < _n) {
      final key = '$r,$c,$dr,$dc';
      if (visited.contains(key)) break;
      visited.add(key);
      path.add([r, c]);
      final cell = _grid[r][c];
      if (cell == 1 || cell == 3) { // / mirror
        final tmp = dr; dr = -dc; dc = -tmp;
      } else if (cell == 2 || cell == 4) { // \ mirror
        final tmp = dr; dr = dc; dc = tmp;
      }
      r += dr; c += dc;
    }
    return path;
  }

  void _checkWin() {
    final path = _traceLaser();
    if (path.isEmpty) return;
    final last = path.last;
    if (last[0] == _target[0] && last[1] == _target[1]) {
      _won = true;
      _wins++;
      _puzzleIdx++;
      _saveWins();
    }
  }

  @override
  Widget build(BuildContext context) {
    final laserPath = _traceLaser();
    final laserCells = {for (final p in laserPath) '${p[0]},${p[1]}'};
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mirror Maze'),
        actions: [
          Center(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text('Wins: $_wins', style: const TextStyle(fontSize: 16)))),
          IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame)),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          if (_won)
            Container(color: Colors.green, width: double.infinity, padding: const EdgeInsets.all(8),
                child: const Text('Target hit! 🎉', textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
          Padding(padding: const EdgeInsets.all(8),
              child: Text('Tap empty cells to place / \\ mirrors. Direct the laser (→) to the target (★).',
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.grey[700]))),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: _n, mainAxisSpacing: 2, crossAxisSpacing: 2),
                    itemCount: _n * _n,
                    itemBuilder: (_, i) {
                      final r = i ~/ _n, c = i % _n;
                      final isTarget = r == _target[0] && c == _target[1];
                      final isEntry = r == _entryRow && c == 0;
                      final inPath = laserCells.contains('$r,$c');
                      final cell = _grid[r][c];
                      return GestureDetector(
                        onTap: () => _onTap(r, c),
                        child: Container(
                          decoration: BoxDecoration(
                            color: isTarget
                                ? Colors.amber[200]
                                : inPath
                                    ? Colors.yellow[100]
                                    : Colors.grey[200],
                            border: Border.all(color: Colors.grey[400]!, width: 0.5),
                          ),
                          child: Center(
                            child: Text(
                              isTarget
                                  ? '★'
                                  : isEntry
                                      ? '→'
                                      : cell == 1 || cell == 3
                                          ? '/'
                                          : cell == 2 || cell == 4
                                              ? '\\'
                                              : '',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: cell == 3 || cell == 4
                                    ? Colors.brown[700]
                                    : cell >= 1
                                        ? Colors.blue[700]
                                        : isTarget
                                            ? Colors.orange[800]
                                            : Colors.grey[500],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
        ),
    );
  }
}
