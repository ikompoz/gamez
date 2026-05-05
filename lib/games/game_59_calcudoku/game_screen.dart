import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Calcudoku (KenKen lite): fill an N×N Latin square.
// Cells are grouped into cages with a target and operation (+, -, ×, ÷).

enum _Op { add, sub, mul, div, given }

class _Cage {
  final List<({int r, int c})> cells;
  final int target;
  final _Op op;
  const _Cage(this.cells, this.target, this.op);

  String get label {
    switch (op) {
      case _Op.add: return '$target+';
      case _Op.sub: return '$target−';
      case _Op.mul: return '$target×';
      case _Op.div: return '$target÷';
      case _Op.given: return '$target';
    }
  }
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_59_wins';
  static const _sizes = [4, 5, 6];
  static const _sizeLabels = ['4×4', '5×5', '6×6'];
  int _sizeIdx = 0;
  int get _n => _sizes[_sizeIdx];
  int _wins = 0;

  late List<List<int>> _solution;
  late List<List<int>> _board;
  late List<_Cage> _cages;
  late List<List<int>> _cageOf; // cageOf[r][c] = cage index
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
    _solution = _genLatinSquare(_n);
    _buildCages();
    _board = List.generate(_n, (_) => List.filled(_n, 0));
    // Fill in single-cell given cages
    for (final cage in _cages) {
      if (cage.op == _Op.given) {
        _board[cage.cells.first.r][cage.cells.first.c] = cage.target;
      }
    }
  }

  List<List<int>> _genLatinSquare(int n) {
    final g = List.generate(n, (_) => List.filled(n, 0));
    _solveLS(g, 0, n);
    return g;
  }

  bool _solveLS(List<List<int>> g, int pos, int n) {
    if (pos == n * n) return true;
    final r = pos ~/ n, c = pos % n;
    final vals = List.generate(n, (i) => i + 1)..shuffle(_rng);
    for (final v in vals) {
      bool ok = true;
      for (int i = 0; i < n; i++) {
        if (g[r][i] == v || g[i][c] == v) { ok = false; break; }
      }
      if (ok) {
        g[r][c] = v;
        if (_solveLS(g, pos + 1, n)) return true;
        g[r][c] = 0;
      }
    }
    return false;
  }

  void _buildCages() {
    final n = _n;
    _cageOf = List.generate(n, (_) => List.filled(n, -1));
    _cages = [];
    // Build cages by BFS grouping
    final cells = [for (int r = 0; r < n; r++) for (int c = 0; c < n; c++) [r, c]];
    cells.shuffle(_rng);
    int cageIdx = 0;
    for (final startCell in cells) {
      if (_cageOf[startCell[0]][startCell[1]] != -1) continue;
      final cageSize = 1 + _rng.nextInt(min(3, n - 1));
      final cageCells = [startCell];
      _cageOf[startCell[0]][startCell[1]] = cageIdx;
      for (int expand = 1; expand < cageSize; expand++) {
        final last = cageCells.last;
        final dirs = [[-1,0],[1,0],[0,-1],[0,1]]..shuffle(_rng);
        bool added = false;
        for (final d in dirs) {
          final nr = last[0] + d[0], nc = last[1] + d[1];
          if (nr >= 0 && nr < n && nc >= 0 && nc < n && _cageOf[nr][nc] == -1) {
            _cageOf[nr][nc] = cageIdx;
            cageCells.add([nr, nc]);
            added = true;
            break;
          }
        }
        if (!added) break;
      }
      final cells2 = cageCells.map((cell) => (r: cell[0], c: cell[1])).toList();
      final vals = cells2.map((cell) => _solution[cell.r][cell.c]).toList();
      final cage = _buildCage(cells2, vals);
      _cages.add(cage);
      cageIdx++;
    }
  }

  _Cage _buildCage(List<({int r, int c})> cells, List<int> vals) {
    if (cells.length == 1) return _Cage(cells, vals.first, _Op.given);
    final ops = [_Op.add, _Op.mul];
    if (cells.length == 2) ops.addAll([_Op.sub, _Op.div]);
    ops.shuffle(_rng);
    for (final op in ops) {
      final target = _computeTarget(vals, op);
      if (target != null) return _Cage(cells, target, op);
    }
    return _Cage(cells, vals.reduce((a, b) => a + b), _Op.add);
  }

  int? _computeTarget(List<int> vals, _Op op) {
    switch (op) {
      case _Op.add: return vals.reduce((a, b) => a + b);
      case _Op.mul: return vals.reduce((a, b) => a * b);
      case _Op.sub:
        if (vals.length != 2) return null;
        return (vals[0] - vals[1]).abs();
      case _Op.div:
        if (vals.length != 2) return null;
        final a = max(vals[0], vals[1]), b = min(vals[0], vals[1]);
        if (b == 0 || a % b != 0) return null;
        return a ~/ b;
      case _Op.given: return vals.first;
    }
  }

  void _selectCell(int r, int c) {
    if (_won) return;
    final cageIdx = _cageOf[r][c];
    if (cageIdx >= 0 && _cages[cageIdx].op == _Op.given) return;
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calcudoku'),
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
              child: const Text('Solved! 🧮',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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

  static const _cageColors = [
    Color(0xFFFFCDD2), Color(0xFFC8E6C9), Color(0xFFBBDEFB), Color(0xFFFFF9C4),
    Color(0xFFE1BEE7), Color(0xFFFFCCBC), Color(0xFFB2DFDB), Color(0xFFF8BBD9),
    Color(0xFFD7CCC8), Color(0xFFB2EBF2), Color(0xFFDCEDC8), Color(0xFFFFE082),
  ];

  Widget _buildGrid() {
    return LayoutBuilder(builder: (_, constraints) {
      final cell = constraints.maxWidth / _n;
      return Stack(
        children: [
          // Cage backgrounds
          for (int i = 0; i < _cages.length; i++)
            for (final c in _cages[i].cells)
              Positioned(
                left: c.c * cell,
                top: c.r * cell,
                width: cell,
                height: cell,
                child: Container(
                  decoration: BoxDecoration(
                    color: _cageColors[i % _cageColors.length].withValues(alpha: 0.6),
                    border: Border(
                      top: _showBorder(i, c.r - 1, c.c),
                      bottom: _showBorder(i, c.r + 1, c.c),
                      left: _showBorder(i, c.r, c.c - 1),
                      right: _showBorder(i, c.r, c.c + 1),
                    ),
                  ),
                ),
              ),
          // Cage labels (top-left of each cage)
          for (int i = 0; i < _cages.length; i++)
            Positioned(
              left: _cages[i].cells.first.c * cell + 2,
              top: _cages[i].cells.first.r * cell + 1,
              child: Text(
                _cages[i].label,
                style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold),
              ),
            ),
          // Cell values & selection
          for (int r = 0; r < _n; r++)
            for (int c = 0; c < _n; c++)
              Positioned(
                left: c * cell,
                top: r * cell,
                width: cell,
                height: cell,
                child: GestureDetector(
                  onTap: () => _selectCell(r, c),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[400]!, width: 0.5),
                      color: r == _selR && c == _selC
                          ? Colors.blue[100]!.withValues(alpha: 0.7)
                          : Colors.transparent,
                    ),
                    child: Align(
                      alignment: Alignment.center,
                      child: _board[r][c] == 0
                          ? null
                          : Text(
                              '${_board[r][c]}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: cell * 0.42,
                                color: _board[r][c] != _solution[r][c]
                                    ? Colors.red
                                    : _cages[_cageOf[r][c]].op == _Op.given
                                        ? Colors.black
                                        : Colors.blue[900],
                              ),
                            ),
                    ),
                  ),
                ),
              ),
        ],
      );
    });
  }

  BorderSide _showBorder(int cageIdx, int nr, int nc) {
    if (nr < 0 || nr >= _n || nc < 0 || nc >= _n) {
      return const BorderSide(color: Colors.black, width: 2);
    }
    if (_cageOf[nr][nc] != cageIdx) {
      return const BorderSide(color: Colors.black, width: 2);
    }
    return BorderSide.none;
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
