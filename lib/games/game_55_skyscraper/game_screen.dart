import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Skyscrapers: fill an N×N grid with 1..N (Latin square).
// Clues on each side tell how many buildings are visible from that edge.

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_55_wins';
  static const _sizes = [4, 5, 6];
  static const _sizeLabels = ['4×4', '5×5', '6×6'];
  int _sizeIdx = 0;
  int get _n => _sizes[_sizeIdx];
  int _wins = 0;

  late List<List<int>> _solution;
  late List<List<int>> _board; // 0 = empty
  late List<int> _clueTop, _clueBottom, _clueLeft, _clueRight;
  late List<List<int>> _given;
  bool _won = false;
  int? _selectedR, _selectedC;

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
    _selectedR = null;
    _selectedC = null;
    _solution = _generateLatinSquare(_n);
    _computeClues();
    _given = _maskSolution(_solution, _n);
    _board = List.generate(_n, (r) => List.of(_given[r]));
  }

  List<List<int>> _generateLatinSquare(int n) {
    final grid = List.generate(n, (_) => List.filled(n, 0));
    _fillLatin(grid, 0, n);
    return grid;
  }

  bool _fillLatin(List<List<int>> g, int pos, int n) {
    if (pos == n * n) return true;
    final r = pos ~/ n;
    final c = pos % n;
    final vals = List.generate(n, (i) => i + 1)..shuffle(_rng);
    for (final v in vals) {
      if (_canPlace(g, r, c, v, n)) {
        g[r][c] = v;
        if (_fillLatin(g, pos + 1, n)) return true;
        g[r][c] = 0;
      }
    }
    return false;
  }

  bool _canPlace(List<List<int>> g, int r, int c, int v, int n) {
    for (int i = 0; i < n; i++) {
      if (g[r][i] == v || g[i][c] == v) return false;
    }
    return true;
  }

  int _visible(List<int> line) {
    int count = 0, maxH = 0;
    for (final h in line) {
      if (h > maxH) { count++; maxH = h; }
    }
    return count;
  }

  void _computeClues() {
    final n = _n;
    _clueTop = List.generate(n, (c) => _visible(List.generate(n, (r) => _solution[r][c])));
    _clueBottom = List.generate(n, (c) => _visible(List.generate(n, (r) => _solution[n-1-r][c])));
    _clueLeft = List.generate(n, (r) => _visible(_solution[r]));
    _clueRight = List.generate(n, (r) => _visible(_solution[r].reversed.toList()));
  }

  List<List<int>> _maskSolution(List<List<int>> sol, int n) {
    final puzzle = List.generate(n, (r) => List.of(sol[r]));
    final cells = [for (int r = 0; r < n; r++) for (int c = 0; c < n; c++) [r, c]]..shuffle(_rng);
    final removeCount = (n * n * 0.6).round();
    for (int i = 0; i < removeCount; i++) {
      puzzle[cells[i][0]][cells[i][1]] = 0;
    }
    return puzzle;
  }

  void _selectCell(int r, int c) {
    if (_won || _given[r][c] != 0) return;
    setState(() {
      _selectedR = r;
      _selectedC = c;
    });
  }

  void _placeNumber(int v) {
    if (_selectedR == null || _won) return;
    setState(() {
      _board[_selectedR!][_selectedC!] = v == _board[_selectedR!][_selectedC!] ? 0 : v;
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
    _incrementWins();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Skyscrapers'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text('Wins: $_wins', style: const TextStyle(fontSize: 16)),
            ),
          ),
          PopupMenuButton<int>(
            icon: const Icon(Icons.tune),
            onSelected: (i) => setState(() { _sizeIdx = i; _newGame(); }),
            itemBuilder: (_) => [
              for (int i = 0; i < _sizeLabels.length; i++)
                PopupMenuItem(value: i, child: Text(_sizeLabels[i])),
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
              child: const Text('Solved! 🏙️',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: _buildBoard(),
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

  Widget _buildBoard() {
    return LayoutBuilder(builder: (_, constraints) {
      final size = min(constraints.maxWidth, constraints.maxHeight);
      final cell = size / (_n + 2);
      return SizedBox(
        width: size,
        height: size,
        child: Stack(
          children: [
            // Top clues
            for (int c = 0; c < _n; c++)
              Positioned(
                left: (c + 1) * cell,
                top: 0,
                width: cell,
                height: cell,
                child: _clueCell(_clueTop[c]),
              ),
            // Bottom clues
            for (int c = 0; c < _n; c++)
              Positioned(
                left: (c + 1) * cell,
                top: (_n + 1) * cell,
                width: cell,
                height: cell,
                child: _clueCell(_clueBottom[c]),
              ),
            // Left clues
            for (int r = 0; r < _n; r++)
              Positioned(
                left: 0,
                top: (r + 1) * cell,
                width: cell,
                height: cell,
                child: _clueCell(_clueLeft[r]),
              ),
            // Right clues
            for (int r = 0; r < _n; r++)
              Positioned(
                left: (_n + 1) * cell,
                top: (r + 1) * cell,
                width: cell,
                height: cell,
                child: _clueCell(_clueRight[r]),
              ),
            // Grid cells
            for (int r = 0; r < _n; r++)
              for (int c = 0; c < _n; c++)
                Positioned(
                  left: (c + 1) * cell,
                  top: (r + 1) * cell,
                  width: cell,
                  height: cell,
                  child: _gridCell(r, c, cell),
                ),
          ],
        ),
      );
    });
  }

  Widget _clueCell(int v) {
    return Center(
      child: Text('$v',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.blue)),
    );
  }

  Widget _gridCell(int r, int c, double size) {
    final val = _board[r][c];
    final isGiven = _given[r][c] != 0;
    final isSelected = r == _selectedR && c == _selectedC;
    final isWrong = val != 0 && val != _solution[r][c];
    return GestureDetector(
      onTap: () => _selectCell(r, c),
      child: Container(
        margin: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.blue[100]
              : isGiven
                  ? Colors.grey[200]
                  : Colors.white,
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Center(
          child: val == 0
              ? null
              : Text(
                  '$val',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: size * 0.45,
                    color: isWrong ? Colors.red : isGiven ? Colors.black : Colors.blue[800],
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildNumPad() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (int v = 1; v <= _n; v++)
            Padding(
              padding: const EdgeInsets.all(4),
              child: SizedBox(
                width: 44,
                height: 44,
                child: ElevatedButton(
                  onPressed: () => _placeNumber(v),
                  style: ElevatedButton.styleFrom(padding: EdgeInsets.zero),
                  child: Text('$v', style: const TextStyle(fontSize: 18)),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(4),
            child: SizedBox(
              width: 44,
              height: 44,
              child: ElevatedButton(
                onPressed: () => _placeNumber(0),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.zero,
                  backgroundColor: Colors.grey,
                ),
                child: const Icon(Icons.backspace, size: 18, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
