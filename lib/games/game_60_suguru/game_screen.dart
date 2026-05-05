import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Suguru: divide a grid into regions. Fill each region of size K with 1..K.
// No two adjacent cells (including diagonally) may share the same digit.

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_60_wins';
  static const _n = 6;
  int _wins = 0;

  late List<List<int>> _regions; // region id per cell
  late List<int> _regionSizes;   // size of each region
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
    _buildRegions();
    _buildSolution();
    _buildGiven();
    _board = List.generate(_n, (r) => List.of(_given[r]));
  }

  void _buildRegions() {
    _regions = List.generate(_n, (_) => List.filled(_n, -1));
    int regionId = 0;
    final cells = [for (int r = 0; r < _n; r++) for (int c = 0; c < _n; c++) [r, c]]..shuffle(_rng);
    for (final start in cells) {
      if (_regions[start[0]][start[1]] != -1) continue;
      final size = 2 + _rng.nextInt(3); // regions of size 2-4
      final region = [start];
      _regions[start[0]][start[1]] = regionId;
      const dirs = [[-1,0],[1,0],[0,-1],[0,1]];
      for (int i = 1; i < size; i++) {
        final candidates = <List<int>>[];
        for (final cell in region) {
          for (final d in dirs) {
            final nr = cell[0] + d[0], nc = cell[1] + d[1];
            if (nr >= 0 && nr < _n && nc >= 0 && nc < _n && _regions[nr][nc] == -1) {
              candidates.add([nr, nc]);
            }
          }
        }
        if (candidates.isEmpty) break;
        candidates.shuffle(_rng);
        final next = candidates.first;
        _regions[next[0]][next[1]] = regionId;
        region.add(next);
      }
      regionId++;
    }
    // Fill any remaining unassigned cells
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_regions[r][c] == -1) {
          const dirs = [[-1,0],[1,0],[0,-1],[0,1]];
          for (final d in dirs) {
            final nr = r + d[0], nc = c + d[1];
            if (nr >= 0 && nr < _n && nc >= 0 && nc < _n && _regions[nr][nc] != -1) {
              _regions[r][c] = _regions[nr][nc];
              break;
            }
          }
          if (_regions[r][c] == -1) {
            _regions[r][c] = regionId++;
          }
        }
      }
    }
    // Compute region sizes
    final maxId = _regions.expand((row) => row).reduce(max) + 1;
    _regionSizes = List.filled(maxId, 0);
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        _regionSizes[_regions[r][c]]++;
      }
    }
  }

  void _buildSolution() {
    _solution = List.generate(_n, (_) => List.filled(_n, 0));
    // Track which numbers used per region
    final maxId = _regionSizes.length;
    final usedInRegion = List.generate(maxId, (i) => <int>{});
    final cells = [for (int r = 0; r < _n; r++) for (int c = 0; c < _n; c++) [r, c]];
    _fillSuguru(_solution, cells, 0, usedInRegion);
  }

  bool _fillSuguru(List<List<int>> sol, List<List<int>> cells, int idx,
      List<Set<int>> usedInRegion) {
    if (idx == cells.length) return true;
    final r = cells[idx][0], c = cells[idx][1];
    final reg = _regions[r][c];
    final size = _regionSizes[reg];
    final nums = List.generate(size, (i) => i + 1)..shuffle(_rng);
    for (final v in nums) {
      if (usedInRegion[reg].contains(v)) continue;
      if (!_noAdjacentSame(sol, r, c, v)) continue;
      sol[r][c] = v;
      usedInRegion[reg].add(v);
      if (_fillSuguru(sol, cells, idx + 1, usedInRegion)) return true;
      sol[r][c] = 0;
      usedInRegion[reg].remove(v);
    }
    return false;
  }

  bool _noAdjacentSame(List<List<int>> sol, int r, int c, int v) {
    for (int dr = -1; dr <= 1; dr++) {
      for (int dc = -1; dc <= 1; dc++) {
        if (dr == 0 && dc == 0) continue;
        final nr = r + dr, nc = c + dc;
        if (nr >= 0 && nr < _n && nc >= 0 && nc < _n && sol[nr][nc] == v) return false;
      }
    }
    return true;
  }

  void _buildGiven() {
    _given = List.generate(_n, (r) => List.generate(_n, (c) => 0));
    final cells = [for (int r = 0; r < _n; r++) for (int c = 0; c < _n; c++) [r, c]]..shuffle(_rng);
    final revealCount = max(8, (_n * _n * 0.3).round());
    for (int i = 0; i < revealCount; i++) {
      _given[cells[i][0]][cells[i][1]] = _solution[cells[i][0]][cells[i][1]];
    }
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
        if (_board[r][c] != _solution[r][c]) return;
      }
    }
    _won = true;
    _incrementWins();
  }

  static const _regionColors = [
    Color(0xFFFFCDD2), Color(0xFFC8E6C9), Color(0xFFBBDEFB), Color(0xFFFFF9C4),
    Color(0xFFE1BEE7), Color(0xFFFFCCBC), Color(0xFFB2DFDB), Color(0xFFF8BBD9),
    Color(0xFFD7CCC8), Color(0xFFB2EBF2), Color(0xFFDCEDC8), Color(0xFFFFE082),
    Color(0xFFCFD8DC), Color(0xFFF0F4C3), Color(0xFFE8EAF6), Color(0xFFFBE9E7),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Suguru'),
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
              'Fill each region (size K) with 1–K. No same digit may be adjacent (including diagonally).',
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
    return LayoutBuilder(builder: (_, constraints) {
      final cell = constraints.maxWidth / _n;
      return Stack(
        children: [
          for (int r = 0; r < _n; r++)
            for (int c = 0; c < _n; c++)
              Positioned(
                left: c * cell,
                top: r * cell,
                width: cell,
                height: cell,
                child: _buildCell(r, c, cell),
              ),
        ],
      );
    });
  }

  Widget _buildCell(int r, int c, double size) {
    final reg = _regions[r][c];
    final val = _board[r][c];
    final isGiven = _given[r][c] != 0;
    final isSelected = r == _selR && c == _selC;
    final isWrong = val != 0 && val != _solution[r][c];
    final bg = _regionColors[reg % _regionColors.length];

    return GestureDetector(
      onTap: () => _selectCell(r, c),
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? Colors.purple[100] : bg,
          border: Border(
            top: _borderSide(r, c, r - 1, c),
            bottom: _borderSide(r, c, r + 1, c),
            left: _borderSide(r, c, r, c - 1),
            right: _borderSide(r, c, r, c + 1),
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
                    color: isWrong ? Colors.red : isGiven ? Colors.black : Colors.purple[800],
                  ),
                ),
        ),
      ),
    );
  }

  BorderSide _borderSide(int r, int c, int nr, int nc) {
    if (nr < 0 || nr >= _n || nc < 0 || nc >= _n) {
      return const BorderSide(color: Colors.black, width: 2.5);
    }
    if (_regions[r][c] != _regions[nr][nc]) {
      return const BorderSide(color: Colors.black, width: 2.5);
    }
    return const BorderSide(color: Colors.grey, width: 0.5);
  }

  Widget _buildNumPad() {
    final maxK = _regionSizes.isEmpty ? 4 : _regionSizes.reduce(max);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (int v = 1; v <= maxK; v++)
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
                    padding: EdgeInsets.zero, backgroundColor: Colors.grey),
                child: const Icon(Icons.backspace, size: 18, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
