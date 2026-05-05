import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Numbrix: like Hidato but only orthogonal adjacency (no diagonals).
// Fill 1..N² in an N×N grid so consecutive numbers are orthogonally adjacent.

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_58_wins';
  static const _n = 5; // 5×5 = 1..25
  int _wins = 0;

  late List<List<int>> _solution;
  late List<List<int>> _given;
  late List<List<int>> _board;
  bool _won = false;
  int? _selR, _selC;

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
    final path = _generatePath();
    _solution = List.generate(_n, (_) => List.filled(_n, 0));
    for (int i = 0; i < path.length; i++) {
      _solution[path[i][0]][path[i][1]] = i + 1;
    }

    _given = List.generate(_n, (_) => List.filled(_n, 0));

    // Reveal ~35% including endpoints
    final cells = List.of(path);
    cells.shuffle(_rng);
    final reveal = max(5, (cells.length * 0.35).round());
    _given[path.first[0]][path.first[1]] = 1;
    _given[path.last[0]][path.last[1]] = _n * _n;
    for (int i = 0; i < reveal - 2 && i < cells.length; i++) {
      _given[cells[i][0]][cells[i][1]] = _solution[cells[i][0]][cells[i][1]];
    }
    _board = List.generate(_n, (r) => List.of(_given[r]));
  }

  List<List<int>> _generatePath() {
    const dirs = [[-1,0],[1,0],[0,-1],[0,1]];
    final visited = List.generate(_n, (_) => List.filled(_n, false));
    final path = <List<int>>[];
    int r = _rng.nextInt(_n), c = _rng.nextInt(_n);
    visited[r][c] = true;
    path.add([r, c]);

    for (int step = 0; step < _n * _n - 1; step++) {
      final neighbors = <List<int>>[];
      for (final d in dirs) {
        final nr = r + d[0], nc = c + d[1];
        if (nr >= 0 && nr < _n && nc >= 0 && nc < _n && !visited[nr][nc]) {
          neighbors.add([nr, nc]);
        }
      }
      if (neighbors.isEmpty) break;
      neighbors.shuffle(_rng);
      r = neighbors.first[0];
      c = neighbors.first[1];
      visited[r][c] = true;
      path.add([r, c]);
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
        title: const Text('Numbrix'),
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
              'Place 1–${_n * _n}. Each consecutive pair must be orthogonally adjacent (no diagonals).',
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
        final val = _board[r][c];
        final isGiven = _given[r][c] != 0;
        final isSelected = r == _selR && c == _selC;
        final isWrong = val != 0 && _solution[r][c] != 0 && val != _solution[r][c];
        return GestureDetector(
          onTap: () => _selectCell(r, c),
          child: Container(
            margin: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: isSelected
                  ? Colors.blue[100]
                  : isGiven
                      ? Colors.blue[200]
                      : Colors.white,
              border: Border.all(
                color: isSelected ? Colors.blue : Colors.grey[400]!,
                width: isSelected ? 2 : 1,
              ),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Center(
              child: val == 0
                  ? null
                  : Text(
                      '$val',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: isWrong ? Colors.red : isGiven ? Colors.blue[900] : Colors.black87,
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNumPad() {
    const perRow = 5;
    final maxNum = _n * _n;
    final rows = <Widget>[];
    for (int start = 1; start <= maxNum; start += perRow) {
      final end = min(start + perRow - 1, maxNum);
      rows.add(Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (int v = start; v <= end; v++)
            Padding(
              padding: const EdgeInsets.all(2),
              child: SizedBox(
                width: 42,
                height: 40,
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
            height: 40,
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
