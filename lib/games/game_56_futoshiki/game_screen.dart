import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Futoshiki: fill an N×N Latin square with 1..N.
// Inequality constraints between adjacent cells must be satisfied.

class _Constraint {
  final int r1, c1, r2, c2; // cell1 < cell2
  const _Constraint(this.r1, this.c1, this.r2, this.c2);
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_56_wins';
  static const _sizes = [4, 5, 6];
  static const _sizeLabels = ['4×4', '5×5', '6×6'];
  int _sizeIdx = 0;
  int get _n => _sizes[_sizeIdx];
  int _wins = 0;

  late List<List<int>> _solution;
  late List<List<int>> _given;
  late List<List<int>> _board;
  late List<_Constraint> _constraints;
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
    _constraints = _genConstraints(_solution, _n);
    _given = _maskSolution(_solution, _n);
    _board = List.generate(_n, (r) => List.of(_given[r]));
  }

  List<List<int>> _genLatinSquare(int n) {
    final g = List.generate(n, (_) => List.filled(n, 0));
    _solveLatinSquare(g, 0, n);
    return g;
  }

  bool _solveLatinSquare(List<List<int>> g, int pos, int n) {
    if (pos == n * n) return true;
    final r = pos ~/ n, c = pos % n;
    final vals = List.generate(n, (i) => i + 1)..shuffle(_rng);
    for (final v in vals) {
      if (_canPlace(g, r, c, v, n)) {
        g[r][c] = v;
        if (_solveLatinSquare(g, pos + 1, n)) return true;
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

  List<_Constraint> _genConstraints(List<List<int>> sol, int n) {
    final all = <_Constraint>[];
    for (int r = 0; r < n; r++) {
      for (int c = 0; c < n - 1; c++) {
        if (sol[r][c] < sol[r][c + 1]) {
          all.add(_Constraint(r, c, r, c + 1));
        } else {
          all.add(_Constraint(r, c + 1, r, c));
        }
      }
    }
    for (int r = 0; r < n - 1; r++) {
      for (int c = 0; c < n; c++) {
        if (sol[r][c] < sol[r + 1][c]) {
          all.add(_Constraint(r, c, r + 1, c));
        } else {
          all.add(_Constraint(r + 1, c, r, c));
        }
      }
    }
    all.shuffle(_rng);
    return all.take(max(n, n * n ~/ 4)).toList();
  }

  List<List<int>> _maskSolution(List<List<int>> sol, int n) {
    final puzzle = List.generate(n, (r) => List.of(sol[r]));
    final cells = [for (int r = 0; r < n; r++) for (int c = 0; c < n; c++) [r, c]]..shuffle(_rng);
    final keep = max(n, n * n ~/ 3);
    for (int i = keep; i < n * n; i++) {
      puzzle[cells[i][0]][cells[i][1]] = 0;
    }
    return puzzle;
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Futoshiki'),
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
              child: const Text('Solved! 🎉',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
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
      final n = _n;
      // Each cell + gap for constraint arrows between cells
      final totalCols = n * 2 - 1;
      final cell = constraints.maxWidth / totalCols;
      return SizedBox(
        width: constraints.maxWidth,
        height: cell * (n * 2 - 1),
        child: Stack(children: [
          // Cells
          for (int r = 0; r < n; r++)
            for (int c = 0; c < n; c++)
              Positioned(
                left: c * 2 * cell,
                top: r * 2 * cell,
                width: cell,
                height: cell,
                child: _cellWidget(r, c, cell),
              ),
          // Horizontal constraints
          for (final con in _constraints)
            if (con.r1 == con.r2)
              Positioned(
                left: min(con.c1, con.c2) * 2 * cell + cell,
                top: con.r1 * 2 * cell + cell / 4,
                width: cell,
                height: cell / 2,
                child: _hConstraintWidget(con),
              ),
          // Vertical constraints
          for (final con in _constraints)
            if (con.c1 == con.c2)
              Positioned(
                left: con.c1 * 2 * cell + cell / 4,
                top: min(con.r1, con.r2) * 2 * cell + cell,
                width: cell / 2,
                height: cell,
                child: _vConstraintWidget(con),
              ),
        ]),
      );
    });
  }

  Widget _cellWidget(int r, int c, double size) {
    final val = _board[r][c];
    final isGiven = _given[r][c] != 0;
    final isSelected = r == _selR && c == _selC;
    final isWrong = val != 0 && val != _solution[r][c];
    return GestureDetector(
      onTap: () => _selectCell(r, c),
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? Colors.purple[100] : isGiven ? Colors.grey[200] : Colors.white,
          border: Border.all(
            color: isSelected ? Colors.purple : Colors.grey,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Center(
          child: val == 0 ? null : Text(
            '$val',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: size * 0.5,
              color: isWrong ? Colors.red : isGiven ? Colors.black : Colors.purple[800],
            ),
          ),
        ),
      ),
    );
  }

  Widget _hConstraintWidget(_Constraint con) {
    // con.c1 < con.c2 means cell at c1 < cell at c2
    // So arrow from left cell to right: if con.c1 < con.c2, small < symbol
    final leftIsSmaller = con.c1 < con.c2;
    return Center(
      child: Text(
        leftIsSmaller ? '<' : '>',
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.orange),
      ),
    );
  }

  Widget _vConstraintWidget(_Constraint con) {
    // con.r1 < con.r2 means cell at r1 < cell at r2
    final topIsSmaller = con.r1 < con.r2;
    return Center(
      child: Text(
        topIsSmaller ? '^' : 'v',
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.orange),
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
