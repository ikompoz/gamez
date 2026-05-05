import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_81_wins';
  int _wins = 0;
  int _puzzleIdx = 0;

  // Mirrors: 0=empty, 1=forward(/), 2=back(\)
  // Puzzle: fixed mirrors, clues (laser entry/exit pairs)
  // Laser enters from top (row -1, col c, going down) or left (row r, col -1, going right)
  // Clues: list of [entryEdge, exitEdge] where edge = side*n + index
  // sides: 0=top, 1=right, 2=bottom, 3=left

  static const _puzzles = [
    {
      'size': 5,
      'mirrors': <List<int>>[
        [1, 1, 1],
        [2, 3, 2],
        [1, 2, 2],
        [3, 4, 1],
      ],
      // laser clues: [entry, exit] using edge encoding
      'clues': <List<int>>[
        [0, 9],  // top col0 -> right row4
        [3, 6],  // left row3 -> bottom col1
      ],
    },
    {
      'size': 5,
      'mirrors': <List<int>>[
        [0, 0, 1],
        [1, 4, 2],
        [3, 2, 1],
        [4, 1, 2],
      ],
      'clues': <List<int>>[
        [2, 12],
        [1, 17],
      ],
    },
    {
      'size': 5,
      'mirrors': <List<int>>[
        [0, 2, 2],
        [2, 0, 1],
        [2, 4, 2],
        [4, 2, 1],
        [3, 3, 2],
      ],
      'clues': <List<int>>[
        [0, 14],
        [5, 19],
      ],
    },
  ];

  late List<List<int>> _grid;
  late List<List<int>> _clues;
  late List<List<int>> _fixedMirrors;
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
    final size = puzzle['size'] as int;
    _grid = List.generate(size, (_) => List.filled(size, 0));
    _fixedMirrors = List<List<int>>.from(
        (puzzle['mirrors'] as List<List<int>>).map((m) => List<int>.from(m)));
    for (final m in _fixedMirrors) {
      _grid[m[0]][m[1]] = m[2];
    }
    _clues = List<List<int>>.from(
        (puzzle['clues'] as List<List<int>>).map((c) => List<int>.from(c)));
  }

  bool _isFixed(int r, int c) =>
      _fixedMirrors.any((m) => m[0] == r && m[1] == c);

  void _onTap(int r, int c) {
    if (_won || _isFixed(r, c)) return;
    setState(() {
      _grid[r][c] = (_grid[r][c] + 1) % 3;
      _checkWin();
    });
  }

  // Trace laser from an edge. Returns exit edge or -1.
  // Edge encoding: side*n + index
  // side 0=top(col), 1=right(row), 2=bottom(col), 3=left(row)
  int _traceLaser(int entry) {
    final n = _grid.length;
    int r, c, dr, dc;
    final side = entry ~/ n;
    final idx = entry % n;
    switch (side) {
      case 0: r = 0; c = idx; dr = 1; dc = 0; break;
      case 1: r = idx; c = n - 1; dr = 0; dc = -1; break;
      case 2: r = n - 1; c = idx; dr = -1; dc = 0; break;
      case 3: r = idx; c = 0; dr = 0; dc = 1; break;
      default: return -1;
    }

    for (int step = 0; step < n * n + 4; step++) {
      if (r < 0 || r >= n || c < 0 || c >= n) {
        // Exited grid - compute exit edge
        if (r < 0) return 0 * n + c;
        if (c >= n) return 1 * n + r;
        if (r >= n) return 2 * n + c;
        if (c < 0) return 3 * n + r;
        return -1;
      }
      final cell = _grid[r][c];
      if (cell == 1) {
        // forward mirror /: (dr,dc) -> (-dc,-dr)
        final tmp = dr;
        dr = -dc;
        dc = -tmp;
      } else if (cell == 2) {
        // back mirror \: (dr,dc) -> (dc,dr)
        final tmp = dr;
        dr = dc;
        dc = tmp;
      }
      r += dr;
      c += dc;
    }
    return -1;
  }

  void _checkWin() {
    for (final clue in _clues) {
      final exit = _traceLaser(clue[0]);
      if (exit != clue[1]) return;
    }
    _won = true;
    _wins++;
    _saveWins();
  }

  String _edgeLabel(int edge) {
    final n = _grid.length;
    final side = edge ~/ n;
    final idx = edge % n;
    const sides = ['T', 'R', 'B', 'L'];
    return '${sides[side]}${idx + 1}';
  }

  @override
  Widget build(BuildContext context) {
    final n = _grid.length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Laser Box'),
        actions: [
          Center(
              child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Text('Wins: $_wins',
                      style: const TextStyle(fontSize: 16)))),
          IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () => setState(() {
                    _puzzleIdx++;
                    _newGame();
                  })),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          if (_won)
            Container(
              color: Colors.green,
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              child: const Text('Lasers aligned! 🎉',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
            ),
          const Padding(
            padding: EdgeInsets.all(8),
            child: Text(
                'Tap cells to place/rotate mirrors (/ or \\). Make lasers exit at the marked edges.',
                textAlign: TextAlign.center),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Wrap(
              spacing: 8,
              children: _clues
                  .map((c) =>
                      Chip(label: Text('${_edgeLabel(c[0])}→${_edgeLabel(c[1])}')))
                  .toList(),
            ),
          ),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: n),
                    itemCount: n * n,
                    itemBuilder: (_, i) {
                      final r = i ~/ n, c = i % n;
                      final cell = _grid[r][c];
                      final fixed = _isFixed(r, c);
                      return GestureDetector(
                        onTap: () => _onTap(r, c),
                        child: Container(
                          margin: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: fixed
                                ? Colors.grey[700]
                                : Colors.grey[850],
                            border: Border.all(color: Colors.grey[600]!),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Center(
                            child: Text(
                              cell == 1
                                  ? '/'
                                  : cell == 2
                                      ? '\\'
                                      : '',
                              style: TextStyle(
                                  fontSize: 24,
                                  color: fixed
                                      ? Colors.yellow[300]
                                      : Colors.white,
                                  fontWeight: FontWeight.bold),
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
