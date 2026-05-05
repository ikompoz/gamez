import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Dominosa: a grid of numbers hides a complete set of dominoes.
// Find and mark each domino exactly once. Uses a 0-6 set (28 dominoes)
// on a 7×8 grid, but we simplify to 0-4 (15 dominoes) on a 5×6 grid.

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_63_wins';
  static const _maxVal = 4; // 0..4 → 15 dominoes
  static const _rows = 5;
  static const _cols = 6;
  int _wins = 0;

  late List<List<int>> _grid;   // number at each cell
  late List<List<int>> _domino; // which domino pair index (-1=unassigned)
  late Map<int, List<List<int>>> _solution; // domino id → [cell1, cell2]
  int? _selR, _selC;
  bool _won = false;
  final _rng = Random();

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
    _generatePuzzle();
  }

  void _generatePuzzle() {
    // Build all dominoes (a,b) with a<=b, 0<=a<=b<=_maxVal
    final dominoes = <List<int>>[];
    for (int a = 0; a <= _maxVal; a++) {
      for (int b = a; b <= _maxVal; b++) {
        dominoes.add([a, b]);
      }
    }
    // We need exactly _rows*_cols/2 dominoes. We have 15 dominoes for a 5×6=30 cells grid.
    assert(dominoes.length == _rows * _cols ~/ 2);

    _solution = {};
    _grid = List.generate(_rows, (_) => List.filled(_cols, -1));

    // Place dominoes one by one onto the grid
    final shuffled = [...dominoes]..shuffle(_rng);
    bool placeDominoes(int idx) {
      if (idx == shuffled.length) return true;
      // Find first empty cell
      for (int r = 0; r < _rows; r++) {
        for (int c = 0; c < _cols; c++) {
          if (_grid[r][c] != -1) continue;
          final dom = shuffled[idx];
          // Try horizontal
          if (c + 1 < _cols && _grid[r][c+1] == -1) {
            _grid[r][c] = dom[0]; _grid[r][c+1] = dom[1];
            _solution[idx] = [[r,c],[r,c+1]];
            if (placeDominoes(idx + 1)) return true;
            _grid[r][c] = -1; _grid[r][c+1] = -1;
            // Try reversed
            _grid[r][c] = dom[1]; _grid[r][c+1] = dom[0];
            _solution[idx] = [[r,c],[r,c+1]];
            if (placeDominoes(idx + 1)) return true;
            _grid[r][c] = -1; _grid[r][c+1] = -1;
          }
          // Try vertical
          if (r + 1 < _rows && _grid[r+1][c] == -1) {
            _grid[r][c] = dom[0]; _grid[r+1][c] = dom[1];
            _solution[idx] = [[r,c],[r+1,c]];
            if (placeDominoes(idx + 1)) return true;
            _grid[r][c] = -1; _grid[r+1][c] = -1;
            _grid[r][c] = dom[1]; _grid[r+1][c] = dom[0];
            _solution[idx] = [[r,c],[r+1,c]];
            if (placeDominoes(idx + 1)) return true;
            _grid[r][c] = -1; _grid[r+1][c] = -1;
          }
          return false; // couldn't place this domino from this cell
        }
      }
      return false;
    }

    placeDominoes(0);
    _domino = List.generate(_rows, (_) => List.filled(_cols, -1));
  }

  void _tapCell(int r, int c) {
    if (_won) return;
    setState(() {
      if (_selR == null) {
        _selR = r; _selC = c;
        return;
      }
      final pr = _selR!, pc = _selC!;
      if (pr == r && pc == c) { _selR = null; _selC = null; return; }
      // Must be adjacent
      final adj = (pr == r && (pc - c).abs() == 1) || (pc == c && (pr - r).abs() == 1);
      if (!adj) { _selR = r; _selC = c; return; }

      // Toggle: if already paired together, unpair; else pair
      if (_domino[pr][pc] != -1 && _domino[pr][pc] == _domino[r][c]) {
        final id = _domino[pr][pc];
        for (final cell in _solution[id] ?? []) { _domino[cell[0]][cell[1]] = -1; }
        // Actually unmark just these two
        _domino[pr][pc] = -1; _domino[r][c] = -1;
      } else {
        // Assign a new domino id
        final id = _nextId();
        _domino[pr][pc] = id; _domino[r][c] = id;
      }
      _selR = null; _selC = null;
      _checkWin();
    });
  }

  int _nextId() {
    int maxId = -1;
    for (int r = 0; r < _rows; r++) {
      for (int c = 0; c < _cols; c++) {
        if (_domino[r][c] > maxId) maxId = _domino[r][c];
      }
    }
    return maxId + 1;
  }

  void _checkWin() {
    // Every cell assigned and each domino pair matches a valid solution domino
    for (int r = 0; r < _rows; r++) {
      for (int c = 0; c < _cols; c++) {
        if (_domino[r][c] == -1) return;
      }
    }
    // Check pairs match solution dominoes
    final groups = <int, List<List<int>>>{};
    for (int r = 0; r < _rows; r++) {
      for (int c = 0; c < _cols; c++) {
        groups.putIfAbsent(_domino[r][c], () => []).add([r,c]);
      }
    }
    // Build used set of (min,max) pairs
    final used = <String>{};
    for (final cells in groups.values) {
      if (cells.length != 2) return;
      final a = _grid[cells[0][0]][cells[0][1]];
      final b = _grid[cells[1][0]][cells[1][1]];
      final key = '${min(a,b)},${max(a,b)}';
      if (used.contains(key)) return;
      used.add(key);
    }
    _won = true;
    _wins++;
    _saveWins();
  }

  static const _colors = [
    Color(0xFFEF9A9A), Color(0xFFA5D6A7), Color(0xFF90CAF9), Color(0xFFFFF176),
    Color(0xFFCE93D8), Color(0xFFFFCC80), Color(0xFF80DEEA), Color(0xFFF48FB1),
    Color(0xFFBCAAA4), Color(0xFFB0BEC5), Color(0xFFFFAB91), Color(0xFF80CBC4),
    Color(0xFFB39DDB), Color(0xFFAED581), Color(0xFF4FC3F7),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dominosa'),
        actions: [
          Center(child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text('Wins: $_wins', style: const TextStyle(fontSize: 16)))),
          IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame)),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          if (_won)
            Container(color: Colors.green, width: double.infinity,
                padding: const EdgeInsets.all(8),
                child: const Text('Solved! 🎉', textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              'Tap two adjacent cells to pair them as a domino. Each domino (0-0 to 4-4) appears exactly once.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey[700]),
            ),
          ),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: _buildGrid(),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
        ),
    );
  }

  Widget _buildGrid() {
    return LayoutBuilder(builder: (_, constraints) {
      final cellW = constraints.maxWidth / _cols;
      final cellH = constraints.maxWidth * _rows / _cols / _rows;
      return SizedBox(
        width: constraints.maxWidth,
        height: cellH * _rows,
        child: GestureDetector(
          onTapUp: (d) {
            final c = (d.localPosition.dx / cellW).floor().clamp(0, _cols - 1);
            final r = (d.localPosition.dy / cellH).floor().clamp(0, _rows - 1);
            _tapCell(r, c);
          },
          child: CustomPaint(
            size: Size(constraints.maxWidth, cellH * _rows),
            painter: _DominosaPainter(
              rows: _rows, cols: _cols, grid: _grid, domino: _domino,
              selR: _selR, selC: _selC, colors: _colors,
            ),
          ),
        ),
      );
    });
  }
}

class _DominosaPainter extends CustomPainter {
  final int rows, cols;
  final List<List<int>> grid, domino;
  final int? selR, selC;
  final List<Color> colors;

  _DominosaPainter({required this.rows, required this.cols, required this.grid,
      required this.domino, required this.selR, required this.selC, required this.colors});

  @override
  void paint(Canvas canvas, Size size) {
    final cellW = size.width / cols;
    final cellH = size.height / rows;
    final paint = Paint();
    final tp = TextPainter(textDirection: TextDirection.ltr);

    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        final id = domino[r][c];
        paint
          ..color = id >= 0 ? colors[id % colors.length].withValues(alpha: 0.8) : Colors.white
          ..style = PaintingStyle.fill;
        canvas.drawRect(Rect.fromLTWH(c*cellW, r*cellH, cellW, cellH), paint);

        if (selR == r && selC == c) {
          paint.color = Colors.orange.withValues(alpha: 0.5);
          canvas.drawRect(Rect.fromLTWH(c*cellW, r*cellH, cellW, cellH), paint);
        }

        tp.text = TextSpan(
          text: '${grid[r][c]}',
          style: TextStyle(fontSize: cellW * 0.45, color: Colors.black, fontWeight: FontWeight.bold),
        );
        tp.layout();
        tp.paint(canvas, Offset(c*cellW + (cellW-tp.width)/2, r*cellH + (cellH-tp.height)/2));
      }
    }
    paint..color = Colors.grey[400]!..strokeWidth = 1..style = PaintingStyle.stroke;
    for (int i = 0; i <= rows; i++) {
      canvas.drawLine(Offset(0, i*cellH), Offset(size.width, i*cellH), paint);
    }
    for (int i = 0; i <= cols; i++) {
      canvas.drawLine(Offset(i*cellW, 0), Offset(i*cellW, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(_DominosaPainter old) => true;
}
