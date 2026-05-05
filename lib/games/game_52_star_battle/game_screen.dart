import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Star Battle: 8×8 grid divided into 8 regions. Place exactly 2 stars per row,
// column, and region. Stars may not touch (including diagonally).

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_52_wins';
  static const _n = 8;
  static const _starsPerLine = 2;
  int _wins = 0;

  // Region map: each cell belongs to a region 0..7
  late List<List<int>> _regions;
  // Player state: 0=empty, 1=star, 2=X (eliminated)
  late List<List<int>> _board;
  // Solution
  late List<List<bool>> _solution;
  bool _won = false;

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
    _generatePuzzle();
    _board = List.generate(_n, (_) => List.filled(_n, 0));
  }

  void _generatePuzzle() {
    // Generate a valid star placement then build regions around it
    while (true) {
      final stars = _placeStars();
      if (stars != null) {
        _solution = stars;
        _buildRegions(stars);
        return;
      }
    }
  }

  List<List<bool>>? _placeStars() {
    final grid = List.generate(_n, (_) => List.filled(_n, false));
    final rows = List.generate(_n, (i) => i)..shuffle(_rng);
    if (!_solveStars(grid, rows, 0, List.filled(_n, 0), List.filled(_n, 0))) {
      return null;
    }
    return grid;
  }

  bool _solveStars(List<List<bool>> grid, List<int> rows, int rowIdx,
      List<int> colCount, List<int> rowCount) {
    if (rowIdx == _n) {
      for (int i = 0; i < _n; i++) {
        if (rowCount[i] != _starsPerLine || colCount[i] != _starsPerLine) return false;
      }
      return true;
    }
    final r = rows[rowIdx];
    int placed = 0;
    final colOrder = List.generate(_n, (i) => i)..shuffle(_rng);
    for (final c in colOrder) {
      if (colCount[c] < _starsPerLine && _noAdjacent(grid, r, c)) {
        grid[r][c] = true;
        colCount[c]++;
        rowCount[r]++;
        placed++;
        if (placed == _starsPerLine) {
          if (_solveStars(grid, rows, rowIdx + 1, colCount, rowCount)) return true;
          break;
        }
      }
    }
    // undo
    for (int c = 0; c < _n; c++) {
      if (grid[r][c]) {
        grid[r][c] = false;
        colCount[c]--;
        rowCount[r]--;
      }
    }
    return false;
  }

  bool _noAdjacent(List<List<bool>> grid, int r, int c) {
    for (int dr = -1; dr <= 1; dr++) {
      for (int dc = -1; dc <= 1; dc++) {
        if (dr == 0 && dc == 0) continue;
        final nr = r + dr;
        final nc = c + dc;
        if (nr >= 0 && nr < _n && nc >= 0 && nc < _n && grid[nr][nc]) return false;
      }
    }
    return true;
  }

  void _buildRegions(List<List<bool>> stars) {
    _regions = List.generate(_n, (_) => List.filled(_n, -1));
    // Seed one star cell per region
    final starCells = <List<int>>[];
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (stars[r][c]) starCells.add([r, c]);
      }
    }
    // We have 16 star cells, pick 8 seeds (one per region)
    starCells.shuffle(_rng);
    final seeds = starCells.take(_n).toList();
    for (int i = 0; i < _n; i++) {
      _regions[seeds[i][0]][seeds[i][1]] = i;
    }
    // BFS expand regions
    final queue = List.of(seeds);
    final unassigned = <List<int>>[];
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_regions[r][c] == -1) unassigned.add([r, c]);
      }
    }
    for (int iter = 0; iter < _n * _n * 4 && unassigned.isNotEmpty; iter++) {
      queue.shuffle(_rng);
      for (final cell in List.of(queue)) {
        final region = _regions[cell[0]][cell[1]];
        const dirs = [[-1,0],[1,0],[0,-1],[0,1]];
        for (final d in dirs) {
          final nr = cell[0] + d[0];
          final nc = cell[1] + d[1];
          if (nr >= 0 && nr < _n && nc >= 0 && nc < _n && _regions[nr][nc] == -1) {
            _regions[nr][nc] = region;
            queue.add([nr, nc]);
            unassigned.remove([nr, nc]);
          }
        }
      }
    }
    // Fill any remaining unassigned cells
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_regions[r][c] == -1) {
          const dirs = [[-1,0],[1,0],[0,-1],[0,1]];
          for (final d in dirs) {
            final nr = r + d[0];
            final nc = c + d[1];
            if (nr >= 0 && nr < _n && nc >= 0 && nc < _n && _regions[nr][nc] != -1) {
              _regions[r][c] = _regions[nr][nc];
              break;
            }
          }
          if (_regions[r][c] == -1) _regions[r][c] = 0;
        }
      }
    }
  }

  void _tap(int r, int c) {
    if (_won) return;
    setState(() {
      _board[r][c] = (_board[r][c] + 1) % 3;
      _checkWin();
    });
  }

  void _checkWin() {
    // All solution stars must be marked as star (1) in board
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        final isStarSolution = _solution[r][c];
        final isStarBoard = _board[r][c] == 1;
        if (isStarSolution != isStarBoard) return;
      }
    }
    _won = true;
    _incrementWins();
  }

  static const _regionColors = [
    Color(0xFFFFCDD2), Color(0xFFC8E6C9), Color(0xFFBBDEFB), Color(0xFFFFF9C4),
    Color(0xFFE1BEE7), Color(0xFFFFCCBC), Color(0xFFB2DFDB), Color(0xFFF8BBD9),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Star Battle'),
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
              child: const Text('Solved! ⭐⭐',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              'Tap to cycle: empty → ⭐ → ✗\nPlace exactly 2 stars per row, column, and region. Stars cannot touch.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey[700]),
            ),
          ),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(8),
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
    return LayoutBuilder(builder: (_, constraints) {
      final cellSize = constraints.maxWidth / _n;
      return Stack(
        children: [
          for (int r = 0; r < _n; r++)
            for (int c = 0; c < _n; c++)
              Positioned(
                left: c * cellSize,
                top: r * cellSize,
                width: cellSize,
                height: cellSize,
                child: _buildCell(r, c, cellSize),
              ),
        ],
      );
    });
  }

  Widget _buildCell(int r, int c, double size) {
    final region = _regions[r][c];
    final val = _board[r][c];
    final bg = _regionColors[region % _regionColors.length];
    return GestureDetector(
      onTap: () => _tap(r, c),
      child: Container(
        decoration: BoxDecoration(
          color: bg,
          border: Border.all(color: Colors.black38, width: 0.5),
        ),
        child: Center(
          child: val == 1
              ? const Text('⭐', style: TextStyle(fontSize: 18))
              : val == 2
                  ? Text('✗', style: TextStyle(fontSize: 16, color: Colors.red[700]))
                  : null,
        ),
      ),
    );
  }
}
