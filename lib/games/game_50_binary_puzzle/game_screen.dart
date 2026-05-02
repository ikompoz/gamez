import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// -1 = empty, 0 = zero, 1 = one
class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_50_wins';

  // Difficulty => grid size
  static const _difficulties = ['Easy', 'Medium', 'Hard'];
  static const _sizes = [6, 8, 10];

  int _diffIndex = 0;
  int get _size => _sizes[_diffIndex];

  late List<List<int>> _given;  // given mask: 1 = given, 0 = player cell
  late List<List<int>> _board; // current player board (-1, 0, 1)

  bool _won = false;
  int _wins = 0;

  @override
  void initState() {
    super.initState();
    _loadWins();
    _newGame();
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

  // ── Board generation ──────────────────────────────────────────────────────

  /// Attempt to build a valid solved board using backtracking.
  List<List<int>>? _generateSolution(int n, Random rng) {
    final board = List.generate(n, (_) => List.filled(n, -1));
    if (_solveFill(board, 0, 0, n, rng)) return board;
    return null;
  }

  bool _solveFill(List<List<int>> b, int row, int col, int n, Random rng) {
    if (row == n) return _allColumnsValid(b, n);
    final nextRow = col == n - 1 ? row + 1 : row;
    final nextCol = col == n - 1 ? 0 : col + 1;
    final vals = rng.nextBool() ? [0, 1] : [1, 0];
    for (final v in vals) {
      b[row][col] = v;
      if (_cellOk(b, row, col, n)) {
        if (_solveFill(b, nextRow, nextCol, n, rng)) return true;
      }
    }
    b[row][col] = -1;
    return false;
  }

  bool _cellOk(List<List<int>> b, int r, int c, int n) {
    // No 3 consecutive in row
    if (c >= 2 && b[r][c - 1] == b[r][c] && b[r][c - 2] == b[r][c]) return false;
    // No 3 consecutive in column
    if (r >= 2 && b[r - 1][c] == b[r][c] && b[r - 2][c] == b[r][c]) return false;
    // Row balance: count placed cells
    final rowVals = b[r].where((v) => v != -1).toList();
    final ones = rowVals.where((v) => v == 1).length;
    final zeros = rowVals.where((v) => v == 0).length;
    if (ones > n ~/ 2 || zeros > n ~/ 2) return false;
    // Column balance
    int colOnes = 0, colZeros = 0;
    for (int i = 0; i <= r; i++) {
      if (b[i][c] == 1) colOnes++;
      if (b[i][c] == 0) colZeros++;
    }
    if (colOnes > n ~/ 2 || colZeros > n ~/ 2) return false;
    return true;
  }

  bool _allColumnsValid(List<List<int>> b, int n) {
    // Check no duplicate rows/columns
    final rows = <String>{};
    for (int r = 0; r < n; r++) {
      final key = b[r].join();
      if (!rows.add(key)) return false;
    }
    final cols = <String>{};
    for (int c = 0; c < n; c++) {
      final key = List.generate(n, (r) => b[r][c]).join();
      if (!cols.add(key)) return false;
    }
    return true;
  }

  void _newGame() {
    final rng = Random();
    final n = _size;
    List<List<int>>? sol;
    for (int attempt = 0; attempt < 100; attempt++) {
      sol = _generateSolution(n, rng);
      if (sol != null) break;
    }
    sol ??= _generateFallback(n);

    // Remove ~40% of cells as blanks
    final given = List.generate(n, (_) => List.filled(n, 1));
    final cells = [for (int r = 0; r < n; r++) for (int c = 0; c < n; c++) [r, c]]
      ..shuffle(rng);
    final toRemove = (n * n * 0.40).round();
    for (int i = 0; i < toRemove; i++) {
      given[cells[i][0]][cells[i][1]] = 0;
    }

    _given = given;
    _board = List.generate(n, (r) => List.generate(n, (c) => given[r][c] == 1 ? sol![r][c] : -1));
    _won = false;
    setState(() {});
  }

  /// Deterministic fallback for small grids if backtracking fails.
  List<List<int>> _generateFallback(int n) {
    // Simple pattern: alternating rows shifted
    final board = List.generate(n, (r) => List.generate(n, (c) => (r + c) % 2));
    return board;
  }

  // ── Conflict detection ────────────────────────────────────────────────────

  Set<String> _computeConflicts() {
    final conflicts = <String>{};
    final n = _size;

    void markCell(int r, int c) => conflicts.add('$r,$c');

    // Check rows
    for (int r = 0; r < n; r++) {
      final row = _board[r];
      // Consecutive 3+
      for (int c = 0; c <= n - 3; c++) {
        if (row[c] != -1 && row[c] == row[c + 1] && row[c] == row[c + 2]) {
          for (int k = c; k < n && row[k] == row[c]; k++) { markCell(r, k); }
        }
      }
      // Balance
      final ones = row.where((v) => v == 1).length;
      final zeros = row.where((v) => v == 0).length;
      if (ones > n ~/ 2 || zeros > n ~/ 2) {
        for (int c = 0; c < n; c++) { markCell(r, c); }
      }
    }

    // Check columns
    for (int c = 0; c < n; c++) {
      final col = List.generate(n, (r) => _board[r][c]);
      // Consecutive 3+
      for (int r = 0; r <= n - 3; r++) {
        if (col[r] != -1 && col[r] == col[r + 1] && col[r] == col[r + 2]) {
          for (int k = r; k < n && col[k] == col[r]; k++) { markCell(k, c); }
        }
      }
      // Balance
      final ones = col.where((v) => v == 1).length;
      final zeros = col.where((v) => v == 0).length;
      if (ones > n ~/ 2 || zeros > n ~/ 2) {
        for (int r = 0; r < n; r++) { markCell(r, c); }
      }
    }

    // Duplicate rows (only among fully filled rows)
    final rowMap = <String, List<int>>{};
    for (int r = 0; r < n; r++) {
      if (_board[r].every((v) => v != -1)) {
        final key = _board[r].join();
        rowMap.putIfAbsent(key, () => []).add(r);
      }
    }
    for (final group in rowMap.values) {
      if (group.length > 1) {
        for (final r in group) {
          for (int c = 0; c < n; c++) { markCell(r, c); }
        }
      }
    }

    // Duplicate columns
    final colMap = <String, List<int>>{};
    for (int c = 0; c < n; c++) {
      final col = List.generate(n, (r) => _board[r][c]);
      if (col.every((v) => v != -1)) {
        final key = col.join();
        colMap.putIfAbsent(key, () => []).add(c);
      }
    }
    for (final group in colMap.values) {
      if (group.length > 1) {
        for (final c in group) {
          for (int r = 0; r < n; r++) { markCell(r, c); }
        }
      }
    }

    return conflicts;
  }

  bool _checkWin() {
    if (_board.any((row) => row.any((v) => v == -1))) return false;
    return _computeConflicts().isEmpty;
  }

  // ── Interaction ───────────────────────────────────────────────────────────

  void _tapCell(int r, int c) {
    if (_won) return;
    if (_given[r][c] == 1) return;
    setState(() {
      final cur = _board[r][c];
      _board[r][c] = cur == -1 ? 0 : cur == 0 ? 1 : -1;
      if (_checkWin()) {
        _won = true;
        _incrementWins();
      }
    });
  }

  // ── UI ────────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final conflicts = _won ? <String>{} : _computeConflicts();
    final n = _size;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Binary Puzzle'),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Center(child: Text('Wins: $_wins', style: const TextStyle(fontSize: 16))),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'New Game',
            onPressed: _newGame,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),
            _buildDifficultySelector(),
            const SizedBox(height: 12),
            if (_won)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check_circle, color: Colors.green),
                    SizedBox(width: 8),
                    Text('Puzzle solved!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
                  ],
                ),
              ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: _buildGrid(n, conflicts),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(
                'Tap empty cells to toggle 0 / 1',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDifficultySelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_difficulties.length, (i) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: ChoiceChip(
            label: Text(_difficulties[i]),
            selected: _diffIndex == i,
            onSelected: (_) {
              if (_diffIndex != i) {
                setState(() => _diffIndex = i);
                _newGame();
              }
            },
          ),
        );
      }),
    );
  }

  Widget _buildGrid(int n, Set<String> conflicts) {
    return LayoutBuilder(builder: (context, constraints) {
      final cellSize = constraints.maxWidth / n;
      return Stack(
        children: [
          // Grid lines background
          CustomPaint(
            size: Size(constraints.maxWidth, constraints.maxHeight),
            painter: _GridPainter(n, cellSize),
          ),
          // Cells
          for (int r = 0; r < n; r++)
            for (int c = 0; c < n; c++)
              Positioned(
                left: c * cellSize,
                top: r * cellSize,
                width: cellSize,
                height: cellSize,
                child: _buildCell(r, c, cellSize, conflicts),
              ),
        ],
      );
    });
  }

  Widget _buildCell(int r, int c, double size, Set<String> conflicts) {
    final value = _board[r][c];
    final isGiven = _given[r][c] == 1;
    final hasConflict = conflicts.contains('$r,$c');

    Color bgColor;
    Color textColor;
    FontWeight fontWeight;

    if (hasConflict && value != -1) {
      bgColor = Colors.red.shade100;
      textColor = Colors.red.shade800;
      fontWeight = isGiven ? FontWeight.bold : FontWeight.normal;
    } else if (isGiven) {
      bgColor = Colors.blueGrey.shade100;
      textColor = Colors.blueGrey.shade900;
      fontWeight = FontWeight.bold;
    } else {
      bgColor = Colors.white;
      textColor = Colors.black87;
      fontWeight = FontWeight.normal;
    }

    final label = value == -1 ? '' : value.toString();

    return GestureDetector(
      onTap: () => _tapCell(r, c),
      child: Container(
        margin: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: hasConflict && value != -1 ? Colors.red.shade400 : Colors.grey.shade400,
            width: hasConflict && value != -1 ? 1.5 : 0.5,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: size * 0.45,
              fontWeight: fontWeight,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  final int n;
  final double cellSize;

  _GridPainter(this.n, this.cellSize);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey.shade300
      ..strokeWidth = 0.5;

    for (int i = 0; i <= n; i++) {
      final pos = i * cellSize;
      canvas.drawLine(Offset(pos, 0), Offset(pos, size.height), paint);
      canvas.drawLine(Offset(0, pos), Offset(size.width, pos), paint);
    }

    // Thicker border around entire grid
    final borderPaint = Paint()
      ..color = Colors.grey.shade600
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), borderPaint);
  }

  @override
  bool shouldRepaint(_GridPainter oldDelegate) => false;
}
