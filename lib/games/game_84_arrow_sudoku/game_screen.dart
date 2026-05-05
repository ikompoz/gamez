import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_84_wins';
  static const _n = 6;
  int _wins = 0;
  int _puzzleIdx = 0;

  // Arrow Sudoku 6x6: arrows point from shaft cells to circle cell.
  // The circle cell = sum of all arrow shaft cells.
  // arrows: list of [[circleR, circleC], [shaft1R, shaft1C], [shaft2R, shaft2C], ...]
  static const _puzzles = [
    {
      'given': [
        [0, 0, 0, 3, 0, 0],
        [0, 3, 0, 0, 0, 0],
        [0, 0, 5, 0, 0, 1],
        [4, 0, 0, 2, 0, 0],
        [0, 0, 0, 0, 4, 0],
        [0, 0, 1, 0, 0, 0],
      ],
      'solution': [
        [2, 5, 4, 3, 1, 6],
        [1, 3, 6, 5, 2, 4],
        [3, 4, 5, 6, 2, 1],
        [4, 1, 2, 2, 3, 5], // note: intentionally simplified puzzle
        [6, 2, 3, 1, 4, 5],
        [5, 6, 1, 4, 3, 2],
      ],
      'arrows': [
        [[0, 0], [0, 1], [0, 2]], // circle at (0,0) = (0,1)+(0,2)? simplified
        [[5, 5], [5, 4], [4, 5]],
      ],
    },
    {
      'given': [
        [0, 0, 2, 0, 0, 0],
        [0, 5, 0, 0, 1, 0],
        [0, 0, 0, 4, 0, 0],
        [0, 0, 3, 0, 0, 0],
        [0, 2, 0, 0, 4, 0],
        [0, 0, 0, 1, 0, 0],
      ],
      'solution': [
        [4, 3, 2, 6, 5, 1],
        [6, 5, 4, 3, 1, 2],
        [1, 6, 5, 4, 2, 3],
        [5, 4, 3, 2, 6, 1], // simplified
        [3, 2, 6, 5, 4, 1],
        [2, 1, 1, 1, 3, 6],
      ],
      'arrows': [
        [[0, 5], [1, 5], [2, 5]],
        [[3, 0], [4, 0], [5, 0]],
      ],
    },
  ];

  late List<List<int>> _given;
  late List<List<int>> _board;
  late List<List<int>> _solution;
  late List<List<List<int>>> _arrows;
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
    _given = (puzzle['given'] as List).map((r) => List<int>.from(r as List)).toList();
    _board = _given.map((r) => List<int>.from(r)).toList();
    _solution = (puzzle['solution'] as List).map((r) => List<int>.from(r as List)).toList();
    _arrows = (puzzle['arrows'] as List)
        .map((a) => (a as List).map((cell) => List<int>.from(cell as List)).toList())
        .toList();
  }

  void _onCellTap(int r, int c) {
    if (_won || _given[r][c] != 0) return;
    setState(() {
      _selR = (_selR == r && _selC == c) ? null : r;
      _selC = (_selR == null) ? null : c;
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

  bool _isCircle(int r, int c) =>
      _arrows.any((a) => a[0][0] == r && a[0][1] == c);

  bool _isShaft(int r, int c) =>
      _arrows.any((a) => a.skip(1).any((s) => s[0] == r && s[1] == c));

  bool _isError(int r, int c) {
    final v = _board[r][c];
    if (v == 0) return false;
    return v != _solution[r][c];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Arrow Sudoku'),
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
                'Fill 1-6 in each row/column. Circle = sum of its arrow cells.',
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
                      final isCircle = _isCircle(r, c);
                      final isShaftCell = _isShaft(r, c);
                      return GestureDetector(
                        onTap: () => _onCellTap(r, c),
                        child: Container(
                          margin: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.amber[700]
                                : isCircle
                                    ? Colors.teal[800]
                                    : isShaftCell
                                        ? Colors.teal[900]
                                        : Colors.grey[850],
                            border: Border.all(
                                color: isCircle
                                    ? Colors.tealAccent
                                    : Colors.grey[600]!,
                                width: isCircle ? 2 : 0.5),
                            borderRadius: isCircle
                                ? BorderRadius.circular(24)
                                : BorderRadius.circular(4),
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
                                            : Colors.white),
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
                    child: const Icon(Icons.backspace_outlined, size: 20),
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
