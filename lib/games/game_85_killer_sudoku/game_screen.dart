import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_85_wins';
  static const _n = 6;
  int _wins = 0;
  int _puzzleIdx = 0;

  // Killer Sudoku 6x6: cages with sum constraints, no repeats in cage
  // cages: list of {sum, cells: [[r,c],...]}
  static const _puzzles = [
    {
      'given': [
        [0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
      ],
      'solution': [
        [1, 2, 3, 4, 5, 6],
        [4, 5, 6, 1, 2, 3],
        [2, 3, 4, 5, 6, 1],
        [5, 6, 1, 2, 3, 4],
        [3, 4, 5, 6, 1, 2],
        [6, 1, 2, 3, 4, 5],
      ],
      'cages': [
        {'sum': 3, 'cells': [[0,0],[0,1]]},
        {'sum': 7, 'cells': [[0,2],[0,3]]},
        {'sum': 11, 'cells': [[0,4],[0,5],[1,5]]},
        {'sum': 9, 'cells': [[1,0],[1,1]]},
        {'sum': 7, 'cells': [[1,2],[1,3],[1,4]]},
        {'sum': 5, 'cells': [[2,0],[2,1]]},
        {'sum': 9, 'cells': [[2,2],[2,3]]},
        {'sum': 7, 'cells': [[2,4],[2,5]]},
        {'sum': 11, 'cells': [[3,0],[3,1],[3,2]]},
        {'sum': 5, 'cells': [[3,3],[3,4]]},
        {'sum': 4, 'cells': [[3,5],[4,5]]},
        {'sum': 7, 'cells': [[4,0],[4,1]]},
        {'sum': 11, 'cells': [[4,2],[4,3],[4,4]]},
        {'sum': 9, 'cells': [[5,0],[5,1],[5,2]]},
        {'sum': 7, 'cells': [[5,3],[5,4],[5,5]]},
      ],
    },
    {
      'given': [
        [0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
      ],
      'solution': [
        [2, 1, 4, 3, 6, 5],
        [3, 6, 5, 2, 1, 4],
        [1, 4, 3, 6, 5, 2],
        [6, 5, 2, 1, 4, 3],
        [4, 3, 6, 5, 2, 1],
        [5, 2, 1, 4, 3, 6],
      ],
      'cages': [
        {'sum': 3, 'cells': [[0,0],[0,1]]},
        {'sum': 7, 'cells': [[0,2],[0,3]]},
        {'sum': 11, 'cells': [[0,4],[0,5]]},
        {'sum': 9, 'cells': [[1,0],[1,1],[1,2]]},
        {'sum': 3, 'cells': [[1,3],[1,4]]},
        {'sum': 4, 'cells': [[1,5],[2,5]]},
        {'sum': 5, 'cells': [[2,0],[2,1]]},
        {'sum': 9, 'cells': [[2,2],[2,3],[2,4]]},
        {'sum': 11, 'cells': [[3,0],[3,1],[3,2]]},
        {'sum': 5, 'cells': [[3,3],[3,4],[3,5]]},
        {'sum': 7, 'cells': [[4,0],[4,1]]},
        {'sum': 11, 'cells': [[4,2],[4,3],[4,4]]},
        {'sum': 1, 'cells': [[4,5],[5,5]]},
        {'sum': 9, 'cells': [[5,0],[5,1],[5,2]]},
        {'sum': 7, 'cells': [[5,3],[5,4]]},
      ],
    },
  ];

  late List<List<int>> _board;
  late List<List<int>> _solution;
  late List<Map<String, dynamic>> _cages;
  late List<List<int>> _cellCage; // which cage index each cell belongs to
  int? _selR, _selC;
  bool _won = false;

  static const _cageColors = [
    Color(0xFF1A237E), Color(0xFF004D40), Color(0xFF4A148C),
    Color(0xFF880E4F), Color(0xFF1B5E20), Color(0xFF3E2723),
    Color(0xFF006064), Color(0xFF33691E), Color(0xFFBF360C),
    Color(0xFF263238), Color(0xFF37474F), Color(0xFF4E342E),
    Color(0xFF01579B), Color(0xFF558B2F), Color(0xFF6A1B9A),
  ];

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
    _board = (puzzle['given'] as List).map((r) => List<int>.from(r as List)).toList();
    _solution = (puzzle['solution'] as List).map((r) => List<int>.from(r as List)).toList();
    _cages = (puzzle['cages'] as List).map((c) {
      final m = c as Map;
      return <String, dynamic>{
        'sum': m['sum'] as int,
        'cells': (m['cells'] as List).map((cell) => List<int>.from(cell as List)).toList(),
      };
    }).toList();
    _cellCage = List.generate(_n, (_) => List.filled(_n, -1));
    for (int i = 0; i < _cages.length; i++) {
      for (final cell in _cages[i]['cells'] as List<List<int>>) {
        _cellCage[cell[0]][cell[1]] = i;
      }
    }
  }

  void _onCellTap(int r, int c) {
    if (_won) return;
    setState(() {
      if (_selR == r && _selC == c) {
        _selR = null; _selC = null;
      } else {
        _selR = r; _selC = c;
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

  String? _cageLabel(int r, int c) {
    final ci = _cellCage[r][c];
    if (ci < 0) return null;
    final cells = _cages[ci]['cells'] as List<List<int>>;
    // Show label only in top-left cell of cage
    final topLeft = cells.reduce((a, b) =>
        a[0] < b[0] || (a[0] == b[0] && a[1] < b[1]) ? a : b);
    if (topLeft[0] == r && topLeft[1] == c) {
      return '${_cages[ci]['sum']}';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Killer Sudoku'),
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
                'Fill 1-6 in each row/column. Each cage\'s sum is shown; no repeats in a cage.',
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
                      final isSelected = _selR == r && _selC == c;
                      final isError = _isError(r, c);
                      final ci = _cellCage[r][c];
                      final cageColor = ci >= 0
                          ? _cageColors[ci % _cageColors.length]
                          : Colors.grey[850]!;
                      final label = _cageLabel(r, c);
                      return GestureDetector(
                        onTap: () => _onCellTap(r, c),
                        child: Container(
                          margin: const EdgeInsets.all(1),
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.amber[700] : cageColor,
                            border: Border.all(color: Colors.white24, width: 0.5),
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: Stack(
                            children: [
                              if (label != null)
                                Positioned(
                                  top: 2,
                                  left: 3,
                                  child: Text(label,
                                      style: const TextStyle(
                                          fontSize: 9,
                                          color: Colors.white70)),
                                ),
                              Center(
                                child: _board[r][c] == 0
                                    ? null
                                    : Text(
                                        '${_board[r][c]}',
                                        style: TextStyle(
                                            fontSize: 20,
                                            color: isError
                                                ? Colors.red[300]
                                                : Colors.white,
                                            fontWeight: FontWeight.bold),
                                      ),
                              ),
                            ],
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
