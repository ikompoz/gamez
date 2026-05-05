import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Binairo (Takuzu): Fill a grid with 0s and 1s.
// Rules: no 3 consecutive same, equal count per row/col, no duplicate rows/cols.

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_54_wins';
  static const _difficulties = ['6×6', '8×8', '10×10'];
  static const _sizes = [6, 8, 10];
  int _diffIndex = 0;
  int get _size => _sizes[_diffIndex];
  int _wins = 0;

  late List<List<int>> _given;  // -1=empty, 0/1=given
  late List<List<int>> _board;  // player's board
  bool _won = false;
  late List<List<int>> _solution;

  final _rng = Random();

  @override
  void initState() {
    super.initState();
    _newGame();
    _loadWins();
  }

  Future<void> _loadWins() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _wins = prefs.getInt(_prefsKey) ?? 0);
  }

  Future<void> _incrementWins() async {
    final prefs = await SharedPreferences.getInstance();
    _wins++;
    await prefs.setInt(_prefsKey, _wins);
  }

  void _newGame() {
    _won = false;
    _solution = _generateSolution(_size);
    _given = _createPuzzle(_solution, _size);
    _board = List.generate(_size, (r) => List.of(_given[r]));
  }

  List<List<int>> _generateSolution(int n) {
    for (int attempt = 0; attempt < 1000; attempt++) {
      final grid = List.generate(n, (_) => List.filled(n, -1));
      if (_fillGrid(grid, 0, 0, n)) return grid;
    }
    return List.generate(n, (_) => List.filled(n, 0));
  }

  bool _fillGrid(List<List<int>> g, int r, int c, int n) {
    if (r == n) return _allUnique(g, n);
    final nextR = c + 1 == n ? r + 1 : r;
    final nextC = c + 1 == n ? 0 : c + 1;
    final vals = _rng.nextBool() ? [0, 1] : [1, 0];
    for (final v in vals) {
      g[r][c] = v;
      if (_valid(g, r, c, n) && _fillGrid(g, nextR, nextC, n)) return true;
    }
    g[r][c] = -1;
    return false;
  }

  bool _valid(List<List<int>> g, int r, int c, int n) {
    // No 3 consecutive in row
    if (c >= 2 && g[r][c] != -1 && g[r][c-1] == g[r][c] && g[r][c-2] == g[r][c]) return false;
    // No 3 consecutive in col
    if (r >= 2 && g[r][c] != -1 && g[r-1][c] == g[r][c] && g[r-2][c] == g[r][c]) return false;
    // Count balance (partial check)
    final rowOnes = g[r].where((v) => v == 1).length;
    final rowZeros = g[r].where((v) => v == 0).length;
    if (rowOnes > n ~/ 2 || rowZeros > n ~/ 2) return false;
    final colOnes = [for (int i = 0; i <= r; i++) g[i][c]].where((v) => v == 1).length;
    final colZeros = [for (int i = 0; i <= r; i++) g[i][c]].where((v) => v == 0).length;
    if (colOnes > n ~/ 2 || colZeros > n ~/ 2) return false;
    return true;
  }

  bool _allUnique(List<List<int>> g, int n) {
    final rows = <String>{};
    final cols = <String>{};
    for (int i = 0; i < n; i++) {
      final r = g[i].join();
      final col = [for (int j = 0; j < n; j++) g[j][i]].join();
      if (!rows.add(r) || !cols.add(col)) return false;
    }
    return true;
  }

  List<List<int>> _createPuzzle(List<List<int>> sol, int n) {
    final puzzle = List.generate(n, (r) => List.of(sol[r]));
    final cells = [for (int r = 0; r < n; r++) for (int c = 0; c < n; c++) [r, c]]..shuffle(_rng);
    final removeCount = (n * n * 0.55).round();
    for (int i = 0; i < removeCount; i++) {
      puzzle[cells[i][0]][cells[i][1]] = -1;
    }
    return puzzle;
  }

  void _tap(int r, int c) {
    if (_won || _given[r][c] != -1) return;
    setState(() {
      _board[r][c] = _board[r][c] == -1 ? 0 : _board[r][c] == 0 ? 1 : -1;
      _checkWin();
    });
  }

  void _checkWin() {
    for (int r = 0; r < _size; r++) {
      for (int c = 0; c < _size; c++) {
        if (_board[r][c] != _solution[r][c]) return;
      }
    }
    _won = true;
    _incrementWins();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Binairo'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text('Wins: $_wins', style: const TextStyle(fontSize: 16)),
            ),
          ),
          PopupMenuButton<int>(
            icon: const Icon(Icons.tune),
            onSelected: (i) => setState(() { _diffIndex = i; _newGame(); }),
            itemBuilder: (_) => [
              for (int i = 0; i < _difficulties.length; i++)
                PopupMenuItem(value: i, child: Text(_difficulties[i])),
            ],
          ),
          IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame)),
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
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              'Tap to toggle 0/1. No 3 consecutive same digits. Equal 0s and 1s per row/col.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey[700]),
            ),
          ),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: _buildGrid(),
                ),
              ),
            ),
          ),
        ],
      ),
        ),
    );
  }

  Widget _buildGrid() {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: _size),
      itemCount: _size * _size,
      itemBuilder: (_, idx) {
        final r = idx ~/ _size;
        final c = idx % _size;
        final val = _board[r][c];
        final isGiven = _given[r][c] != -1;
        return GestureDetector(
          onTap: () => _tap(r, c),
          child: Container(
            margin: const EdgeInsets.all(1),
            decoration: BoxDecoration(
              color: isGiven
                  ? (val == 1 ? Colors.blue[700] : Colors.grey[800])
                  : val == 1
                      ? Colors.blue[200]
                      : val == 0
                          ? Colors.grey[300]
                          : Colors.white,
              border: Border.all(color: Colors.grey[400]!),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Center(
              child: val == -1
                  ? null
                  : Text(
                      '$val',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: _size <= 6 ? 20 : _size <= 8 ? 16 : 13,
                        color: isGiven ? Colors.white : Colors.black87,
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }
}
