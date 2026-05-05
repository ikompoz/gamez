import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_82_wins';
  int _wins = 0;
  int _puzzleIdx = 0;

  // Each puzzle: grid of numbers, rowTargets, colTargets (sums of kept numbers)
  static const _puzzles = [
    {
      'grid': [
        [3, 5, 2, 4],
        [1, 6, 3, 5],
        [4, 2, 7, 1],
        [5, 3, 4, 2],
      ],
      'rowTargets': [7, 6, 8, 5],
      'colTargets': [8, 5, 6, 7],
    },
    {
      'grid': [
        [2, 4, 1, 3],
        [5, 2, 6, 1],
        [3, 7, 2, 4],
        [1, 3, 5, 2],
      ],
      'rowTargets': [6, 7, 9, 5],
      'colTargets': [7, 6, 7, 7],
    },
    {
      'grid': [
        [1, 3, 5, 2],
        [4, 1, 2, 6],
        [2, 5, 3, 1],
        [6, 2, 4, 3],
      ],
      'rowTargets': [8, 7, 5, 9],
      'colTargets': [7, 8, 7, 7],
    },
  ];

  late List<List<int>> _grid;
  late List<int> _rowTargets;
  late List<int> _colTargets;
  late List<List<bool>> _crossed; // true = crossed out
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
    final raw = puzzle['grid'] as List;
    _grid = raw.map((row) => List<int>.from(row as List)).toList();
    _rowTargets = List<int>.from(puzzle['rowTargets'] as List);
    _colTargets = List<int>.from(puzzle['colTargets'] as List);
    final n = _grid.length;
    _crossed = List.generate(n, (_) => List.filled(n, false));
  }

  void _onTap(int r, int c) {
    if (_won) return;
    setState(() {
      _crossed[r][c] = !_crossed[r][c];
      _checkWin();
    });
  }

  int _rowSum(int r) {
    int s = 0;
    for (int c = 0; c < _grid[r].length; c++) {
      if (!_crossed[r][c]) s += _grid[r][c];
    }
    return s;
  }

  int _colSum(int c) {
    int s = 0;
    for (int r = 0; r < _grid.length; r++) {
      if (!_crossed[r][c]) s += _grid[r][c];
    }
    return s;
  }

  void _checkWin() {
    final n = _grid.length;
    for (int r = 0; r < n; r++) {
      if (_rowSum(r) != _rowTargets[r]) return;
    }
    for (int c = 0; c < n; c++) {
      if (_colSum(c) != _colTargets[c]) return;
    }
    _won = true;
    _wins++;
    _saveWins();
  }

  Color _rowColor(int r) {
    final s = _rowSum(r);
    if (s == _rowTargets[r]) return Colors.green;
    if (s > _rowTargets[r]) return Colors.red;
    return Colors.grey;
  }

  Color _colColor(int c) {
    final s = _colSum(c);
    if (s == _colTargets[c]) return Colors.green;
    if (s > _colTargets[c]) return Colors.red;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    final n = _grid.length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Number Cross'),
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
              child: const Text('Perfect sums! 🎉',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
            ),
          const Padding(
            padding: EdgeInsets.all(8),
            child: Text(
                'Cross out numbers so remaining ones sum to target (green = correct).',
                textAlign: TextAlign.center),
          ),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Column targets header
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(width: 44),
                        ...List.generate(
                            n,
                            (c) => SizedBox(
                                  width: 56,
                                  child: Center(
                                    child: Text('${_colTargets[c]}',
                                        style: TextStyle(
                                            color: _colColor(c),
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16)),
                                  ),
                                )),
                      ],
                    ),
                    ...List.generate(n, (r) {
                      return Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 44,
                            child: Center(
                              child: Text('${_rowTargets[r]}',
                                  style: TextStyle(
                                      color: _rowColor(r),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16)),
                            ),
                          ),
                          ...List.generate(n, (c) {
                            final crossed = _crossed[r][c];
                            return GestureDetector(
                              onTap: () => _onTap(r, c),
                              child: Container(
                                width: 56,
                                height: 56,
                                margin: const EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                  color: crossed
                                      ? Colors.grey[800]
                                      : Colors.blueGrey[700],
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Center(
                                  child: crossed
                                      ? Text('${_grid[r][c]}',
                                          style: TextStyle(
                                              fontSize: 20,
                                              color: Colors.grey[600],
                                              decoration:
                                                  TextDecoration.lineThrough))
                                      : Text('${_grid[r][c]}',
                                          style: const TextStyle(
                                              fontSize: 20,
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold)),
                                ),
                              ),
                            );
                          }),
                        ],
                      );
                    }),
                  ],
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
