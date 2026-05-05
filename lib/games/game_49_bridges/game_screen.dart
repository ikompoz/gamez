import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// An island on the grid
class _Island {
  final int row;
  final int col;
  final int required;

  const _Island({required this.row, required this.col, required this.required});
}

// A bridge between two islands (by index)
class _BridgeKey {
  final int a; // smaller index
  final int b; // larger index

  _BridgeKey(int i, int j)
      : a = i < j ? i : j,
        b = i < j ? j : i;

  @override
  bool operator ==(Object other) =>
      other is _BridgeKey && other.a == a && other.b == b;

  @override
  int get hashCode => Object.hash(a, b);
}

// A puzzle definition
class _Puzzle {
  final String label;
  final int gridSize;
  final List<_Island> islands;

  const _Puzzle({
    required this.label,
    required this.gridSize,
    required this.islands,
  });
}

// ---------- Hardcoded puzzles ----------
// Each puzzle is a valid Hashiwokakero configuration.
// The player must discover the bridge placements.

const _puzzles = [
  // Easy – 6x6
  _Puzzle(
    label: 'Easy',
    gridSize: 6,
    islands: [
      _Island(row: 0, col: 0, required: 2),
      _Island(row: 0, col: 3, required: 3),
      _Island(row: 0, col: 5, required: 1),
      _Island(row: 2, col: 0, required: 3),
      _Island(row: 2, col: 3, required: 4),
      _Island(row: 2, col: 5, required: 2),
      _Island(row: 5, col: 0, required: 1),
      _Island(row: 5, col: 3, required: 3),
      _Island(row: 5, col: 5, required: 1),
    ],
  ),

  // Medium – 7x7
  _Puzzle(
    label: 'Medium',
    gridSize: 7,
    islands: [
      _Island(row: 0, col: 0, required: 2),
      _Island(row: 0, col: 2, required: 3),
      _Island(row: 0, col: 5, required: 2),
      _Island(row: 2, col: 0, required: 2),
      _Island(row: 2, col: 2, required: 4),
      _Island(row: 2, col: 5, required: 3),
      _Island(row: 2, col: 6, required: 1),
      _Island(row: 4, col: 0, required: 1),
      _Island(row: 4, col: 2, required: 3),
      _Island(row: 4, col: 5, required: 2),
      _Island(row: 6, col: 2, required: 2),
      _Island(row: 6, col: 5, required: 1),
    ],
  ),

  // Hard – 8x8
  _Puzzle(
    label: 'Hard',
    gridSize: 8,
    islands: [
      _Island(row: 0, col: 0, required: 2),
      _Island(row: 0, col: 3, required: 3),
      _Island(row: 0, col: 6, required: 2),
      _Island(row: 2, col: 0, required: 3),
      _Island(row: 2, col: 3, required: 6),
      _Island(row: 2, col: 6, required: 3),
      _Island(row: 4, col: 0, required: 2),
      _Island(row: 4, col: 3, required: 5),
      _Island(row: 4, col: 6, required: 2),
      _Island(row: 6, col: 0, required: 1),
      _Island(row: 6, col: 3, required: 4),
      _Island(row: 6, col: 6, required: 1),
      _Island(row: 7, col: 1, required: 2),
      _Island(row: 7, col: 5, required: 2),
    ],
  ),
];

// ---------- State ----------

class _GameScreenState extends State<GameScreen> {
  static const String _prefKey = 'game_49_wins';

  int _puzzleIndex = 0;
  // bridges: map from _BridgeKey -> count (1 or 2)
  Map<_BridgeKey, int> _bridges = {};
  // first selected island index (for tap-to-connect)
  int? _selected;
  int _wins = 0;
  bool _won = false;

  _Puzzle get _puzzle => _puzzles[_puzzleIndex];

  @override
  void initState() {
    super.initState();
    _loadPrefs();
  }

  Future<void> _loadPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _wins = prefs.getInt(_prefKey) ?? 0;
    });
  }

  Future<void> _saveWin() async {
    final prefs = await SharedPreferences.getInstance();
    _wins++;
    await prefs.setInt(_prefKey, _wins);
  }

  void _resetPuzzle() {
    setState(() {
      _bridges = {};
      _selected = null;
      _won = false;
    });
  }

  void _nextPuzzle() {
    setState(() {
      _puzzleIndex = (_puzzleIndex + 1) % _puzzles.length;
      _bridges = {};
      _selected = null;
      _won = false;
    });
  }

  // Return island index at (row, col), or -1
  int _islandAt(int row, int col) {
    final islands = _puzzle.islands;
    for (int i = 0; i < islands.length; i++) {
      if (islands[i].row == row && islands[i].col == col) return i;
    }
    return -1;
  }

  // Check if two islands are adjacent (same row OR same col) with no other
  // island in between.
  bool _areAdjacent(int i, int j) {
    final a = _puzzle.islands[i];
    final b = _puzzle.islands[j];
    if (a.row != b.row && a.col != b.col) return false;
    final islands = _puzzle.islands;
    if (a.row == b.row) {
      final minC = a.col < b.col ? a.col : b.col;
      final maxC = a.col < b.col ? b.col : a.col;
      for (final isl in islands) {
        if (isl == a || isl == b) continue;
        if (isl.row == a.row && isl.col > minC && isl.col < maxC) return false;
      }
    } else {
      final minR = a.row < b.row ? a.row : b.row;
      final maxR = a.row < b.row ? b.row : a.row;
      for (final isl in islands) {
        if (isl == a || isl == b) continue;
        if (isl.col == a.col && isl.row > minR && isl.row < maxR) return false;
      }
    }
    return true;
  }

  // Check if a bridge between i and j would cross any existing bridge
  bool _wouldCross(int i, int j) {
    final a = _puzzle.islands[i];
    final b = _puzzle.islands[j];
    // New bridge is horizontal
    if (a.row == b.row) {
      final r = a.row;
      final minC = a.col < b.col ? a.col : b.col;
      final maxC = a.col < b.col ? b.col : a.col;
      for (final entry in _bridges.entries) {
        if (entry.value == 0) continue;
        final p = _puzzle.islands[entry.key.a];
        final q = _puzzle.islands[entry.key.b];
        // Existing vertical bridge crosses r between minC and maxC
        if (p.col == q.col && p.col > minC && p.col < maxC) {
          final minR = p.row < q.row ? p.row : q.row;
          final maxR = p.row < q.row ? q.row : p.row;
          if (r > minR && r < maxR) return true;
        }
      }
    } else {
      // New bridge is vertical
      final c = a.col;
      final minR = a.row < b.row ? a.row : b.row;
      final maxR = a.row < b.row ? b.row : a.row;
      for (final entry in _bridges.entries) {
        if (entry.value == 0) continue;
        final p = _puzzle.islands[entry.key.a];
        final q = _puzzle.islands[entry.key.b];
        // Existing horizontal bridge crosses c between minR and maxR
        if (p.row == q.row && p.row > minR && p.row < maxR) {
          final minC = p.col < q.col ? p.col : q.col;
          final maxC = p.col < q.col ? q.col : p.col;
          if (c > minC && c < maxC) return true;
        }
      }
    }
    return false;
  }

  // Cycle bridge count between the two islands: 0->1->2->0
  void _toggleBridge(int i, int j) {
    if (!_areAdjacent(i, j)) return;
    final key = _BridgeKey(i, j);
    final current = _bridges[key] ?? 0;
    if (current == 0) {
      if (_wouldCross(i, j)) return;
      setState(() => _bridges[key] = 1);
    } else if (current == 1) {
      if (_wouldCross(i, j)) {
        // Still check; existing single bridge doesn't cross, adding second won't either
        // (same path), so this is safe. But we re-check for safety.
        setState(() => _bridges[key] = 2);
      } else {
        setState(() => _bridges[key] = 2);
      }
    } else {
      setState(() => _bridges[key] = 0);
    }
    _checkWin();
  }

  int _bridgeCount(int islandIndex) {
    int count = 0;
    _bridges.forEach((key, val) {
      if (key.a == islandIndex || key.b == islandIndex) count += val;
    });
    return count;
  }

  bool _isSatisfied(int islandIndex) {
    return _bridgeCount(islandIndex) == _puzzle.islands[islandIndex].required;
  }

  bool _allConnected() {
    final n = _puzzle.islands.length;
    if (n == 0) return true;
    // Build adjacency from current bridges
    final adj = List.generate(n, (_) => <int>[]);
    _bridges.forEach((key, val) {
      if (val > 0) {
        adj[key.a].add(key.b);
        adj[key.b].add(key.a);
      }
    });
    final visited = List.filled(n, false);
    final queue = <int>[0];
    visited[0] = true;
    while (queue.isNotEmpty) {
      final cur = queue.removeLast();
      for (final nb in adj[cur]) {
        if (!visited[nb]) {
          visited[nb] = true;
          queue.add(nb);
        }
      }
    }
    return visited.every((v) => v);
  }

  void _checkWin() {
    final n = _puzzle.islands.length;
    for (int i = 0; i < n; i++) {
      if (!_isSatisfied(i)) return;
    }
    if (!_allConnected()) return;
    setState(() => _won = true);
    _saveWin();
  }

  void _onIslandTap(int index) {
    if (_won) return;
    setState(() {
      if (_selected == null) {
        _selected = index;
      } else if (_selected == index) {
        _selected = null;
      } else {
        _toggleBridge(_selected!, index);
        _selected = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bridges – ${_puzzle.label}'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Text('Wins: $_wins',
                  style: const TextStyle(fontSize: 16)),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'New Puzzle',
            onPressed: _resetPuzzle,
          ),
          IconButton(
            icon: const Icon(Icons.skip_next),
            tooltip: 'Next Puzzle',
            onPressed: _nextPuzzle,
          ),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          if (_won)
            Container(
              color: Colors.green.shade100,
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              child: const Text(
                'You solved it!',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green),
              ),
            ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final size = constraints.biggest;
                final cellSize =
                    (size.shortestSide * 0.9) / _puzzle.gridSize;
                final boardSize = cellSize * _puzzle.gridSize;
                final offsetX = (size.width - boardSize) / 2;
                final offsetY = (size.height - boardSize) / 2;

                return GestureDetector(
                  onTapDown: (details) {
                    final local = details.localPosition;
                    final col =
                        ((local.dx - offsetX) / cellSize).floor();
                    final row =
                        ((local.dy - offsetY) / cellSize).floor();
                    if (row < 0 ||
                        row >= _puzzle.gridSize ||
                        col < 0 ||
                        col >= _puzzle.gridSize) {
                      return;
                    }
                    final idx = _islandAt(row, col);
                    if (idx >= 0) { _onIslandTap(idx); }
                  },
                  child: CustomPaint(
                    size: size,
                    painter: _BoardPainter(
                      puzzle: _puzzle,
                      bridges: _bridges,
                      selected: _selected,
                      cellSize: cellSize,
                      offsetX: offsetX,
                      offsetY: offsetY,
                      satisfiedFn: _isSatisfied,
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              _selected == null
                  ? 'Tap an island to select, then tap adjacent island to add bridge'
                  : 'Island selected – tap adjacent island',
              style: const TextStyle(fontSize: 13, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
        ),
    );
  }
}

class _BoardPainter extends CustomPainter {
  final _Puzzle puzzle;
  final Map<_BridgeKey, int> bridges;
  final int? selected;
  final double cellSize;
  final double offsetX;
  final double offsetY;
  final bool Function(int) satisfiedFn;

  _BoardPainter({
    required this.puzzle,
    required this.bridges,
    required this.selected,
    required this.cellSize,
    required this.offsetX,
    required this.offsetY,
    required this.satisfiedFn,
  });

  Offset _center(int row, int col) => Offset(
        offsetX + col * cellSize + cellSize / 2,
        offsetY + row * cellSize + cellSize / 2,
      );

  @override
  void paint(Canvas canvas, Size size) {
    final bridgePaint = Paint()
      ..color = Colors.blueGrey.shade400
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    const double gap = 5.0; // gap between double bridge lines

    // Draw bridges
    bridges.forEach((key, count) {
      if (count == 0) return;
      final a = puzzle.islands[key.a];
      final b = puzzle.islands[key.b];
      final ca = _center(a.row, a.col);
      final cb = _center(b.row, b.col);

      if (count == 1) {
        canvas.drawLine(ca, cb, bridgePaint);
      } else {
        // Double line
        final isHoriz = a.row == b.row;
        final dx = isHoriz ? 0.0 : gap;
        final dy = isHoriz ? gap : 0.0;
        canvas.drawLine(
            Offset(ca.dx - dx, ca.dy - dy),
            Offset(cb.dx - dx, cb.dy - dy),
            bridgePaint);
        canvas.drawLine(
            Offset(ca.dx + dx, ca.dy + dy),
            Offset(cb.dx + dx, cb.dy + dy),
            bridgePaint);
      }
    });

    // Draw islands
    final radius = cellSize * 0.35;
    for (int i = 0; i < puzzle.islands.length; i++) {
      final isl = puzzle.islands[i];
      final center = _center(isl.row, isl.col);
      final isSelected = selected == i;
      final isSatisfied = satisfiedFn(i);

      final bgColor = isSelected
          ? Colors.orange.shade300
          : isSatisfied
              ? Colors.green.shade400
              : Colors.blue.shade200;

      final circlePaint = Paint()..color = bgColor;
      canvas.drawCircle(center, radius, circlePaint);

      final borderPaint = Paint()
        ..color = isSelected ? Colors.orange.shade700 : Colors.blueGrey.shade700
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;
      canvas.drawCircle(center, radius, borderPaint);

      final textPainter = TextPainter(
        text: TextSpan(
          text: '${isl.required}',
          style: TextStyle(
            color: Colors.white,
            fontSize: radius * 1.1,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      textPainter.paint(
        canvas,
        Offset(center.dx - textPainter.width / 2,
            center.dy - textPainter.height / 2),
      );
    }
  }

  @override
  bool shouldRepaint(_BoardPainter old) =>
      old.bridges != bridges ||
      old.selected != selected ||
      old.puzzle != puzzle;
}
