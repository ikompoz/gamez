import 'dart:async';
import 'dart:collection';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const int _rows = 15;
  static const int _cols = 15;
  static const String _prefKey = 'game_48_solved';

  static const int _startRow = 0;
  static const int _startCol = 0;
  static const int _endRow = _rows - 1;
  static const int _endCol = _cols - 1;

  // Cell states
  static const int _empty = 0;
  static const int _wall = 1;
  static const int _visited = 2;
  static const int _path = 3;

  late List<List<int>> _grid;
  bool _useAStar = false;
  bool _isRunning = false;
  bool _pathFound = false;
  bool _searchDone = false;
  int _pathLength = 0;
  int _solvedCount = 0;

  final _rng = Random();
  Timer? _animTimer;

  @override
  void initState() {
    super.initState();
    _initGrid();
    _loadPrefs();
  }

  @override
  void dispose() {
    _animTimer?.cancel();
    super.dispose();
  }

  void _initGrid() {
    _grid = List.generate(_rows, (_) => List.filled(_cols, _empty));
    _pathFound = false;
    _searchDone = false;
    _pathLength = 0;
  }

  Future<void> _loadPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _solvedCount = prefs.getInt(_prefKey) ?? 0;
    });
  }

  Future<void> _incrementSolved() async {
    final prefs = await SharedPreferences.getInstance();
    _solvedCount++;
    await prefs.setInt(_prefKey, _solvedCount);
  }

  bool _isStart(int r, int c) => r == _startRow && c == _startCol;
  bool _isEnd(int r, int c) => r == _endRow && c == _endCol;
  bool _isFixed(int r, int c) => _isStart(r, c) || _isEnd(r, c);

  void _toggleWall(int r, int c) {
    if (_isRunning || _isFixed(r, c)) return;
    setState(() {
      // Clear any visualization before toggling
      _clearVisualization();
      _grid[r][c] = _grid[r][c] == _wall ? _empty : _wall;
    });
  }

  void _clearVisualization() {
    for (int r = 0; r < _rows; r++) {
      for (int c = 0; c < _cols; c++) {
        if (_grid[r][c] == _visited || _grid[r][c] == _path) {
          _grid[r][c] = _empty;
        }
      }
    }
    _pathFound = false;
    _searchDone = false;
    _pathLength = 0;
  }

  void _clear() {
    _animTimer?.cancel();
    _isRunning = false;
    setState(() {
      _initGrid();
    });
  }

  void _randomMaze() {
    if (_isRunning) return;
    _animTimer?.cancel();
    setState(() {
      _initGrid();
      for (int r = 0; r < _rows; r++) {
        for (int c = 0; c < _cols; c++) {
          if (!_isFixed(r, c) && _rng.nextDouble() < 0.30) {
            _grid[r][c] = _wall;
          }
        }
      }
    });
  }

  // BFS: returns (visitedOrder, parentMap)
  ({List<(int, int)> visited, Map<int, int> parent, bool found}) _runBFS() {
    final visited = <(int, int)>[];
    final parent = <int, int>{};
    final seen = <int>{};
    final queue = Queue<(int, int)>();

    final startKey = _startRow * _cols + _startCol;
    queue.add((_startRow, _startCol));
    seen.add(startKey);

    const dr = [-1, 1, 0, 0];
    const dc = [0, 0, -1, 1];

    bool found = false;

    while (queue.isNotEmpty) {
      final (r, c) = queue.removeFirst();
      if (!_isStart(r, c)) visited.add((r, c));

      if (_isEnd(r, c)) {
        found = true;
        break;
      }

      for (int i = 0; i < 4; i++) {
        final nr = r + dr[i];
        final nc = c + dc[i];
        if (nr < 0 || nr >= _rows || nc < 0 || nc >= _cols) continue;
        if (_grid[nr][nc] == _wall) continue;
        final key = nr * _cols + nc;
        if (seen.contains(key)) continue;
        seen.add(key);
        parent[key] = r * _cols + c;
        queue.add((nr, nc));
      }
    }

    return (visited: visited, parent: parent, found: found);
  }

  // A* with Manhattan heuristic
  ({List<(int, int)> visited, Map<int, int> parent, bool found}) _runAStar() {
    final visited = <(int, int)>[];
    final parent = <int, int>{};
    final gScore = <int, double>{};
    final fScore = <int, double>{};
    final seen = <int>{};

    int heuristic(int r, int c) => (r - _endRow).abs() + (c - _endCol).abs();

    final startKey = _startRow * _cols + _startCol;
    gScore[startKey] = 0;
    fScore[startKey] = heuristic(_startRow, _startCol).toDouble();

    // Min-heap via sorted set simulation with a priority queue
    // Using a simple list-based priority queue
    final open = <(double, int, int)>[];
    open.add((fScore[startKey]!, _startRow, _startCol));

    const dr = [-1, 1, 0, 0];
    const dc = [0, 0, -1, 1];

    bool found = false;

    while (open.isNotEmpty) {
      // Find min f
      int minIdx = 0;
      for (int i = 1; i < open.length; i++) {
        if (open[i].$1 < open[minIdx].$1) minIdx = i;
      }
      final (_, r, c) = open.removeAt(minIdx);
      final key = r * _cols + c;
      if (seen.contains(key)) continue;
      seen.add(key);

      if (!_isStart(r, c)) visited.add((r, c));

      if (_isEnd(r, c)) {
        found = true;
        break;
      }

      for (int i = 0; i < 4; i++) {
        final nr = r + dr[i];
        final nc = c + dc[i];
        if (nr < 0 || nr >= _rows || nc < 0 || nc >= _cols) continue;
        if (_grid[nr][nc] == _wall) continue;
        final nKey = nr * _cols + nc;
        if (seen.contains(nKey)) continue;
        final tentG = (gScore[key] ?? double.infinity) + 1;
        if (tentG < (gScore[nKey] ?? double.infinity)) {
          gScore[nKey] = tentG;
          fScore[nKey] = tentG + heuristic(nr, nc);
          parent[nKey] = key;
          open.add((fScore[nKey]!, nr, nc));
        }
      }
    }

    return (visited: visited, parent: parent, found: found);
  }

  List<(int, int)> _reconstructPath(Map<int, int> parent) {
    final path = <(int, int)>[];
    int key = _endRow * _cols + _endCol;
    while (parent.containsKey(key)) {
      final r = key ~/ _cols;
      final c = key % _cols;
      if (!_isEnd(r, c) && !_isStart(r, c)) path.add((r, c));
      key = parent[key]!;
    }
    return path;
  }

  void _findPath() {
    if (_isRunning) return;
    _animTimer?.cancel();

    // Reset visualization
    setState(() {
      _clearVisualization();
      _isRunning = true;
    });

    final result = _useAStar ? _runAStar() : _runBFS();
    final visitedOrder = result.visited;
    final parent = result.parent;
    final found = result.found;

    int step = 0;
    _animTimer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
      if (step < visitedOrder.length) {
        final (r, c) = visitedOrder[step];
        setState(() {
          if (!_isEnd(r, c)) _grid[r][c] = _visited;
        });
        step++;
      } else {
        timer.cancel();
        // Highlight path
        if (found) {
          final path = _reconstructPath(parent);
          setState(() {
            for (final (r, c) in path) {
              _grid[r][c] = _path;
            }
            _pathLength = path.length + 2; // include start and end
            _pathFound = true;
            _searchDone = true;
            _isRunning = false;
          });
          _incrementSolved();
        } else {
          setState(() {
            _pathFound = false;
            _searchDone = true;
            _isRunning = false;
          });
        }
      }
    });
  }

  Color _cellColor(int r, int c) {
    if (_isStart(r, c)) return Colors.green;
    if (_isEnd(r, c)) return Colors.red;
    switch (_grid[r][c]) {
      case _wall:
        return const Color(0xFF37474F);
      case _visited:
        return const Color(0xFF81D4FA); // light blue
      case _path:
        return const Color(0xFFFFA726); // orange
      default:
        return Colors.white;
    }
  }

  void _handlePanUpdate(DragUpdateDetails details, double cellSize) {
    final localPos = details.localPosition;
    final r = (localPos.dy / cellSize).floor();
    final c = (localPos.dx / cellSize).floor();
    if (r >= 0 && r < _rows && c >= 0 && c < _cols) {
      if (!_isFixed(r, c) && _grid[r][c] != _wall) {
        setState(() {
          _clearVisualization();
          _grid[r][c] = _wall;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Path Finder'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          _buildControls(),
          _buildStatus(),
          Expanded(child: _buildGrid()),
          _buildLegend(),
          const SizedBox(height: 8),
        ],
      ),
        ),
    );
  }

  Widget _buildControls() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                onPressed: _isRunning ? null : _findPath,
                icon: const Icon(Icons.play_arrow),
                label: const Text('Find Path'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                ),
              ),
              ElevatedButton.icon(
                onPressed: _isRunning ? null : _randomMaze,
                icon: const Icon(Icons.shuffle),
                label: const Text('Random'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),
              ),
              ElevatedButton.icon(
                onPressed: _isRunning ? null : _clear,
                icon: const Icon(Icons.clear),
                label: const Text('Clear'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[700],
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('BFS', style: TextStyle(fontWeight: FontWeight.bold)),
              Switch(
                value: _useAStar,
                onChanged: _isRunning
                    ? null
                    : (v) => setState(() {
                          _useAStar = v;
                          _clearVisualization();
                        }),
                activeThumbColor: Colors.deepOrange,
              ),
              const Text('A*', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(width: 8),
              Chip(
                label: Text(
                  _useAStar ? 'A* (Manhattan)' : 'BFS',
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
                backgroundColor: _useAStar ? Colors.deepOrange : Colors.indigo,
                padding: EdgeInsets.zero,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatus() {
    String message;
    Color color;

    if (_isRunning) {
      message = 'Searching...';
      color = Colors.blue;
    } else if (_searchDone) {
      if (_pathFound) {
        message = 'Path found! Length: $_pathLength  |  Paths found: $_solvedCount';
        color = Colors.green[700]!;
      } else {
        message = 'No path exists!';
        color = Colors.red;
      }
    } else {
      message = 'Tap cells to place walls, then press Find Path';
      color = Colors.grey[600]!;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: Text(
        message,
        style: TextStyle(color: color, fontWeight: FontWeight.w600),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildGrid() {
    return LayoutBuilder(builder: (context, constraints) {
      final cellSize = min(
        constraints.maxWidth / _cols,
        constraints.maxHeight / _rows,
      );
      final gridWidth = cellSize * _cols;
      final gridHeight = cellSize * _rows;

      return Center(
        child: GestureDetector(
          onTapDown: (details) {
            final r = (details.localPosition.dy / cellSize).floor();
            final c = (details.localPosition.dx / cellSize).floor();
            if (r >= 0 && r < _rows && c >= 0 && c < _cols) {
              _toggleWall(r, c);
            }
          },
          onPanUpdate: (details) => _handlePanUpdate(details, cellSize),
          child: SizedBox(
            width: gridWidth,
            height: gridHeight,
            child: CustomPaint(
              painter: _GridPainter(
                grid: _grid,
                rows: _rows,
                cols: _cols,
                cellSize: cellSize,
                cellColorFn: _cellColor,
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _buildLegend() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 12,
        children: [
          _legendItem(Colors.green, 'Start'),
          _legendItem(Colors.red, 'End'),
          _legendItem(const Color(0xFF37474F), 'Wall'),
          _legendItem(const Color(0xFF81D4FA), 'Visited'),
          _legendItem(const Color(0xFFFFA726), 'Path'),
        ],
      ),
    );
  }

  Widget _legendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: color,
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _GridPainter extends CustomPainter {
  final List<List<int>> grid;
  final int rows;
  final int cols;
  final double cellSize;
  final Color Function(int r, int c) cellColorFn;

  _GridPainter({
    required this.grid,
    required this.rows,
    required this.cols,
    required this.cellSize,
    required this.cellColorFn,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final fillPaint = Paint()..style = PaintingStyle.fill;
    final borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = Colors.grey[300]!
      ..strokeWidth = 0.5;

    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        final rect = Rect.fromLTWH(
          c * cellSize,
          r * cellSize,
          cellSize,
          cellSize,
        );
        fillPaint.color = cellColorFn(r, c);
        canvas.drawRect(rect, fillPaint);
        canvas.drawRect(rect, borderPaint);
      }
    }
  }

  @override
  bool shouldRepaint(_GridPainter old) => true;
}
