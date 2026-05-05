import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Hidato: fill a grid with consecutive integers 1..N such that each number
// is adjacent (including diagonally) to the next.

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_57_wins';
  static const _n = 6; // 6×6 grid
  int _wins = 0;

  late List<List<int>> _solution; // 0 = blocked, 1..N = number
  late List<List<int>> _given;    // 0 = empty player cell, -1 = blocked
  late List<List<int>> _board;
  bool _won = false;
  int? _selR, _selC;
  int _maxNum = 0;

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
    _selR = null;
    _selC = null;
    _generatePuzzle();
  }

  void _generatePuzzle() {
    // Generate a random Hamiltonian-like path on the grid
    final path = _generatePath();
    _maxNum = path.length;
    _solution = List.generate(_n, (_) => List.filled(_n, 0));
    for (int i = 0; i < path.length; i++) {
      _solution[path[i][0]][path[i][1]] = i + 1;
    }

    // Create puzzle: reveal ~40% of cells
    _given = List.generate(_n, (r) => List.generate(_n, (c) => _solution[r][c] == 0 ? -1 : 0));
    final cells = [for (int i = 0; i < path.length; i++) path[i]];
    cells.shuffle(_rng);
    final reveal = max(4, (cells.length * 0.4).round());
    // Always reveal 1 and maxNum
    _given[path[0][0]][path[0][1]] = 1;
    _given[path.last[0]][path.last[1]] = _maxNum;
    for (int i = 0; i < reveal - 2; i++) {
      final cell = cells[i];
      _given[cell[0]][cell[1]] = _solution[cell[0]][cell[1]];
    }
    _board = List.generate(_n, (r) => List.of(_given[r]));
  }

  List<List<int>> _generatePath() {
    const dirs = [[-1,-1],[-1,0],[-1,1],[0,-1],[0,1],[1,-1],[1,0],[1,1]];
    final visited = List.generate(_n, (_) => List.filled(_n, false));
    final path = <List<int>>[];
    final startR = _rng.nextInt(_n);
    final startC = _rng.nextInt(_n);
    visited[startR][startC] = true;
    path.add([startR, startC]);

    // Greedy random walk
    for (int step = 0; step < _n * _n - 1; step++) {
      final cur = path.last;
      final neighbors = <List<int>>[];
      for (final d in dirs) {
        final nr = cur[0] + d[0];
        final nc = cur[1] + d[1];
        if (nr >= 0 && nr < _n && nc >= 0 && nc < _n && !visited[nr][nc]) {
          neighbors.add([nr, nc]);
        }
      }
      if (neighbors.isEmpty) break;
      neighbors.shuffle(_rng);
      final next = neighbors.first;
      visited[next[0]][next[1]] = true;
      path.add(next);
    }
    return path;
  }

  void _selectCell(int r, int c) {
    if (_won || _given[r][c] != 0) return;
    setState(() { _selR = r; _selC = c; });
  }

  void _placeNumber(int v) {
    if (_selR == null || _won) return;
    setState(() {
      _board[_selR!][_selC!] = v == _board[_selR!][_selC!] ? 0 : v;
      _checkWin();
    });
  }

  void _checkWin() {
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_solution[r][c] > 0 && _board[r][c] != _solution[r][c]) return;
      }
    }
    _won = true;
    _incrementWins();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hidato'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text('Wins: $_wins', style: const TextStyle(fontSize: 16)),
            ),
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
              'Place 1–$_maxNum so each number is adjacent (including diagonally) to the next.',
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
          _buildNumPad(),
          const SizedBox(height: 8),
        ],
      ),
        ),
    );
  }

  Widget _buildGrid() {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: _n),
      itemCount: _n * _n,
      itemBuilder: (_, idx) {
        final r = idx ~/ _n, c = idx % _n;
        return _buildCell(r, c);
      },
    );
  }

  Widget _buildCell(int r, int c) {
    final sol = _solution[r][c];
    final val = _board[r][c];
    final isGiven = _given[r][c] > 0;
    final isBlocked = sol == 0;
    final isSelected = r == _selR && c == _selC;
    final isWrong = !isBlocked && val > 0 && val != sol;

    return GestureDetector(
      onTap: isBlocked ? null : () => _selectCell(r, c),
      child: Container(
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: isBlocked
              ? Colors.grey[400]
              : isSelected
                  ? Colors.green[100]
                  : isGiven
                      ? Colors.green[200]
                      : Colors.white,
          border: Border.all(
            color: isSelected ? Colors.green : Colors.grey[400]!,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Center(
          child: isBlocked
              ? null
              : val == 0 || val == -1
                  ? null
                  : Text(
                      '$val',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: isWrong ? Colors.red : isGiven ? Colors.green[800] : Colors.black87,
                      ),
                    ),
        ),
      ),
    );
  }

  Widget _buildNumPad() {
    final rows = <Widget>[];
    const perRow = 8;
    for (int start = 1; start <= _maxNum; start += perRow) {
      final end = min(start + perRow - 1, _maxNum);
      rows.add(Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (int v = start; v <= end; v++)
            Padding(
              padding: const EdgeInsets.all(2),
              child: SizedBox(
                width: 38,
                height: 38,
                child: ElevatedButton(
                  onPressed: () => _placeNumber(v),
                  style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero, textStyle: const TextStyle(fontSize: 14)),
                  child: Text('$v'),
                ),
              ),
            ),
        ],
      ));
    }
    rows.add(Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.all(2),
          child: SizedBox(
            width: 80,
            height: 38,
            child: ElevatedButton(
              onPressed: () => _placeNumber(0),
              style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.zero, backgroundColor: Colors.grey),
              child: const Icon(Icons.backspace, size: 18, color: Colors.white),
            ),
          ),
        ),
      ],
    ));
    return Column(mainAxisSize: MainAxisSize.min, children: rows);
  }
}
