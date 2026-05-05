import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_83_wins';
  static const _n = 6;
  int _wins = 0;
  int _puzzleIdx = 0;

  // 6x6 Jigsaw Sudoku with 6 irregular regions (0-5)
  // regionMap[r][c] = region index
  static const _regionMaps = [
    [
      [0, 0, 1, 1, 2, 2],
      [0, 0, 1, 2, 2, 3],
      [4, 0, 1, 2, 3, 3],
      [4, 4, 5, 5, 3, 3],
      [4, 4, 5, 5, 5, 3],
      [4, 4, 5, 5, 5, 5],
    ],
  ];

  static const _puzzles = [
    {
      'regionMap': 0,
      'given': [
        [0, 0, 0, 0, 0, 6],
        [0, 2, 0, 0, 5, 0],
        [0, 0, 4, 0, 0, 0],
        [0, 0, 0, 2, 0, 0],
        [0, 3, 0, 0, 1, 0],
        [4, 0, 0, 0, 0, 0],
      ],
      'solution': [
        [3, 4, 2, 5, 1, 6],
        [1, 2, 6, 3, 5, 4],
        [6, 5, 4, 1, 2, 3],
        [5, 6, 3, 2, 4, 1],
        [2, 3, 1, 4, 6, 5],
        [4, 1, 5, 6, 3, 2],
      ],
    },
    {
      'regionMap': 0,
      'given': [
        [0, 0, 3, 0, 0, 0],
        [0, 0, 0, 4, 0, 0],
        [2, 0, 0, 0, 0, 5],
        [1, 0, 0, 0, 0, 4],
        [0, 0, 5, 0, 0, 0],
        [0, 0, 0, 2, 0, 0],
      ],
      'solution': [
        [5, 4, 3, 1, 6, 2],
        [6, 1, 2, 4, 5, 3],
        [2, 3, 4, 6, 1, 5],
        [1, 5, 6, 3, 2, 4],
        [4, 6, 5, 2, 3, 1],
        [3, 2, 1, 5, 4, 6],
      ],
    },
  ];

  late List<List<int>> _given;
  late List<List<int>> _board;
  late List<List<int>> _solution;
  late List<List<int>> _regionMap;
  int? _selR, _selC;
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
    _selR = null;
    _selC = null;
    final puzzle = _puzzles[_puzzleIdx % _puzzles.length];
    final givenRaw = puzzle['given'] as List;
    _given = givenRaw.map((r) => List<int>.from(r as List)).toList();
    _board = _given.map((r) => List<int>.from(r)).toList();
    final solRaw = puzzle['solution'] as List;
    _solution = solRaw.map((r) => List<int>.from(r as List)).toList();
    final rmi = puzzle['regionMap'] as int;
    final rmRaw = _regionMaps[rmi];
    _regionMap = rmRaw.map((r) => List<int>.from(r)).toList();
  }

  void _onCellTap(int r, int c) {
    if (_won || _given[r][c] != 0) return;
    setState(() {
      if (_selR == r && _selC == c) {
        _selR = null;
        _selC = null;
      } else {
        _selR = r;
        _selC = c;
      }
    });
  }

  void _onNumber(int n) {
    if (_selR == null || _selC == null || _won) return;
    setState(() {
      _board[_selR!][_selC!] = n;
      _checkWin();
    });
  }

  void _checkWin() {
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_board[r][c] != _solution[r][c]) return;
      }
    }
    _won = true;
    _wins++;
    _saveWins();
  }

  bool _isError(int r, int c) {
    final v = _board[r][c];
    if (v == 0) return false;
    return v != _solution[r][c];
  }

  static const _regionColors = [
    Color(0xFF1A237E),
    Color(0xFF004D40),
    Color(0xFF4A148C),
    Color(0xFF880E4F),
    Color(0xFF1B5E20),
    Color(0xFF3E2723),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jigsaw Sudoku'),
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
              child: const Text('Solved! 🎉',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
            ),
          const Padding(
            padding: EdgeInsets.all(8),
            child: Text(
                'Fill 1-6 in each row, column, and colored region exactly once.',
                textAlign: TextAlign.center),
          ),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: _n),
                    itemCount: _n * _n,
                    itemBuilder: (_, i) {
                      final r = i ~/ _n, c = i % _n;
                      final isGiven = _given[r][c] != 0;
                      final isSelected = _selR == r && _selC == c;
                      final isError = _isError(r, c);
                      final regionColor = _regionColors[_regionMap[r][c]];
                      return GestureDetector(
                        onTap: () => _onCellTap(r, c),
                        child: Container(
                          margin: const EdgeInsets.all(1),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.amber[700]
                                : regionColor,
                            border: Border.all(
                                color: Colors.white24, width: 0.5),
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: Center(
                            child: _board[r][c] == 0
                                ? null
                                : Text(
                                    '${_board[r][c]}',
                                    style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: isGiven
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                        color: isError
                                            ? Colors.red[300]
                                            : isGiven
                                                ? Colors.white
                                                : Colors.yellow[300]),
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
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ...List.generate(
                    _n,
                    (i) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: ElevatedButton(
                            onPressed: () => _onNumber(i + 1),
                            style: ElevatedButton.styleFrom(
                                minimumSize: const Size(44, 44),
                                padding: EdgeInsets.zero),
                            child: Text('${i + 1}',
                                style: const TextStyle(fontSize: 18)),
                          ),
                        )),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ElevatedButton(
                    onPressed: () => _onNumber(0),
                    style: ElevatedButton.styleFrom(
                        minimumSize: const Size(44, 44),
                        padding: EdgeInsets.zero),
                    child:
                        const Icon(Icons.backspace_outlined, size: 20),
                  ),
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
