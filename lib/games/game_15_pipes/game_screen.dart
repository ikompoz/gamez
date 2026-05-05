import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

enum _PipeShape { end, straight, bend, tee, cross }

class _Tile {
  final _PipeShape shape;
  int rotation;
  bool isSource;
  bool isSink;

  _Tile({
    required this.shape,
    this.rotation = 0,
    this.isSource = false,
    this.isSink = false,
  });

  _Tile copy() => _Tile(
        shape: shape,
        rotation: rotation,
        isSource: isSource,
        isSink: isSink,
      );

  Set<int> get openDirs {
    const baseDirs = {
      _PipeShape.end: [0],
      _PipeShape.straight: [0, 2],
      _PipeShape.bend: [0, 1],
      _PipeShape.tee: [0, 1, 3],
      _PipeShape.cross: [0, 1, 2, 3],
    };
    return baseDirs[shape]!.map((d) => (d + rotation) % 4).toSet();
  }
}

class _GameScreenState extends State<GameScreen> {
  static const int _size = 5;
  final _rng = Random();

  late List<List<_Tile>> _grid;
  int _rotations = 0;
  int _bestScore = 0;
  bool _won = false;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _bestScore = prefs.getInt('game_15_bestscore') ?? 0);
  }

  Future<void> _saveBest(int score) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_15_bestscore', score);
  }

  void _newGame() {
    _rotations = 0;
    _won = false;
    _generatePuzzle();
  }

  void _generatePuzzle() {
    _grid = List.generate(_size, (_) => List.generate(_size, (_) => _Tile(shape: _PipeShape.end)));

    const int sr = 0, sc = 0;
    const int er = _size - 1, ec = _size - 1;

    final path = _buildPath(sr, sc, er, ec);

    for (int r = 0; r < _size; r++) {
      for (int c = 0; c < _size; c++) {
        _grid[r][c] = _Tile(shape: _PipeShape.end, rotation: _rng.nextInt(4));
      }
    }

    for (int i = 0; i < path.length; i++) {
      final pos = path[i];
      final r = pos[0], c = pos[1];
      final incoming = i == 0 ? null : _dirFrom(path[i - 1], pos);
      final outgoing = i == path.length - 1 ? null : _dirFrom(pos, path[i + 1]);

      _Tile tile;
      if (incoming == null) {
        tile = _Tile(shape: _PipeShape.end, rotation: outgoing!, isSource: true);
      } else if (outgoing == null) {
        tile = _Tile(shape: _PipeShape.end, rotation: (incoming + 2) % 4, isSink: true);
      } else {
        final dirs = {incoming, (outgoing + 2) % 4};
        if (dirs.length == 1) {
          tile = _Tile(shape: _PipeShape.end, rotation: incoming);
        } else if ((dirs.contains(0) && dirs.contains(2)) || (dirs.contains(1) && dirs.contains(3))) {
          tile = _Tile(shape: _PipeShape.straight, rotation: dirs.contains(0) ? 0 : 1);
        } else {
          final rotation = _bendRotation(dirs);
          tile = _Tile(shape: _PipeShape.bend, rotation: rotation);
        }
      }
      _grid[r][c] = tile;
    }

    for (int r = 0; r < _size; r++) {
      for (int c = 0; c < _size; c++) {
        if (_grid[r][c].rotation == 0 && !_grid[r][c].isSource && !_grid[r][c].isSink) {
          _grid[r][c].rotation = _rng.nextInt(4);
        }
      }
    }

    for (final pos in path) {
      final tile = _grid[pos[0]][pos[1]];
      if (!tile.isSource && !tile.isSink) {
        tile.rotation = (tile.rotation + 1 + _rng.nextInt(3)) % 4;
      }
    }
  }

  List<List<int>> _buildPath(int sr, int sc, int er, int ec) {
    final path = <List<int>>[];
    final visited = List.generate(_size, (_) => List.filled(_size, false));
    path.add([sr, sc]);
    visited[sr][sc] = true;

    int r = sr, c = sc;
    while (r != er || c != ec) {
      final dr = (er - r).sign;
      final dc = (ec - c).sign;

      final candidates = <List<int>>[];
      if (dr != 0 && r + dr >= 0 && r + dr < _size && !visited[r + dr][c]) {
        candidates.add([r + dr, c]);
      }
      if (dc != 0 && c + dc >= 0 && c + dc < _size && !visited[r][c + dc]) {
        candidates.add([r, c + dc]);
      }

      final allDirs = [[r - 1, c], [r, c + 1], [r + 1, c], [r, c - 1]];
      for (final next in allDirs) {
        if (next[0] >= 0 && next[0] < _size && next[1] >= 0 && next[1] < _size &&
            !visited[next[0]][next[1]] && !candidates.any((x) => x[0] == next[0] && x[1] == next[1])) {
          candidates.add(next);
        }
      }

      if (candidates.isEmpty) break;
      final next = candidates[_rng.nextInt(min(candidates.length, candidates.isEmpty ? 1 : 2))];
      r = next[0];
      c = next[1];
      visited[r][c] = true;
      path.add([r, c]);
    }

    return path;
  }

  int _dirFrom(List<int> from, List<int> to) {
    final dr = to[0] - from[0];
    final dc = to[1] - from[1];
    if (dr == -1) return 0;
    if (dc == 1) return 1;
    if (dr == 1) return 2;
    return 3;
  }

  int _bendRotation(Set<int> dirs) {
    final sorted = dirs.toList()..sort();
    if (sorted[0] == 0 && sorted[1] == 1) return 0;
    if (sorted[0] == 1 && sorted[1] == 2) return 1;
    if (sorted[0] == 2 && sorted[1] == 3) return 2;
    return 3;
  }

  void _rotate(int r, int c) {
    if (_won) return;
    setState(() {
      _grid[r][c].rotation = (_grid[r][c].rotation + 1) % 4;
      _rotations++;
      _checkWin();
    });
  }

  void _checkWin() {
    final visited = List.generate(_size, (_) => List.filled(_size, false));
    final queue = <List<int>>[];
    queue.add([0, 0]);
    visited[0][0] = true;

    const dr = [-1, 0, 1, 0];
    const dc = [0, 1, 0, -1];
    const opposite = [2, 3, 0, 1];

    while (queue.isNotEmpty) {
      final pos = queue.removeAt(0);
      final r = pos[0], c = pos[1];
      final tile = _grid[r][c];

      for (int d = 0; d < 4; d++) {
        if (!tile.openDirs.contains(d)) continue;
        final nr = r + dr[d];
        final nc = c + dc[d];
        if (nr < 0 || nr >= _size || nc < 0 || nc >= _size) continue;
        final neighbor = _grid[nr][nc];
        if (!neighbor.openDirs.contains(opposite[d])) continue;
        if (visited[nr][nc]) continue;
        visited[nr][nc] = true;
        queue.add([nr, nc]);
      }
    }

    for (int r = 0; r < _size; r++) {
      for (int c = 0; c < _size; c++) {
        if (!visited[r][c]) return;
      }
    }

    final sinkTile = _grid[_size - 1][_size - 1];
    if (!visited[_size - 1][_size - 1] || !sinkTile.isSink) return;

    _won = true;
    if (_bestScore == 0 || _rotations < _bestScore) {
      _bestScore = _rotations;
      _saveBest(_rotations);
    }
    Future.delayed(const Duration(milliseconds: 300), _showWinDialog);
  }

  void _showWinDialog() {
    if (!mounted) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Connected!'),
        content: Text(
          'Solved in $_rotations rotations!${_rotations == _bestScore ? "\nNew Best!" : _bestScore > 0 ? "\nBest: $_bestScore" : ""}',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(_newGame);
            },
            child: const Text('New Puzzle'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pipes'),
        actions: [
          if (_bestScore > 0)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Center(
                child: Text('Best: $_bestScore', style: const TextStyle(color: Colors.white)),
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
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              _won ? 'Solved in $_rotations rotations!' : 'Rotations: $_rotations',
              style: TextStyle(
                fontSize: 16,
                color: _won ? Colors.greenAccent : Colors.white70,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: _buildGrid(),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: const Text(
              'Tap a tile to rotate it. Connect source to sink.',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ),
        ],
      ),
        ),
    );
  }

  Widget _buildGrid() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        children: List.generate(_size, (r) => Expanded(
          child: Row(
            children: List.generate(_size, (c) => Expanded(
              child: GestureDetector(
                onTap: () => _rotate(r, c),
                child: Container(
                  margin: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: _tileColor(r, c),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: CustomPaint(
                    painter: _PipePainter(
                      tile: _grid[r][c],
                      connected: _isTileConnected(r, c),
                    ),
                  ),
                ),
              ),
            )),
          ),
        )),
      ),
    );
  }

  Color _tileColor(int r, int c) {
    final tile = _grid[r][c];
    if (tile.isSource) return const Color(0xFF1A3A4A);
    if (tile.isSink) return const Color(0xFF3A1A4A);
    return const Color(0xFF1E1E2E);
  }

  bool _isTileConnected(int r, int c) {
    final visited = List.generate(_size, (_) => List.filled(_size, false));
    final queue = <List<int>>[[0, 0]];
    visited[0][0] = true;

    const dr = [-1, 0, 1, 0];
    const dc = [0, 1, 0, -1];
    const opposite = [2, 3, 0, 1];

    while (queue.isNotEmpty) {
      final pos = queue.removeAt(0);
      final pr = pos[0], pc = pos[1];
      for (int d = 0; d < 4; d++) {
        if (!_grid[pr][pc].openDirs.contains(d)) continue;
        final nr = pr + dr[d], nc = pc + dc[d];
        if (nr < 0 || nr >= _size || nc < 0 || nc >= _size) continue;
        if (!_grid[nr][nc].openDirs.contains(opposite[d])) continue;
        if (visited[nr][nc]) continue;
        visited[nr][nc] = true;
        queue.add([nr, nc]);
      }
    }
    return visited[r][c];
  }
}

class _PipePainter extends CustomPainter {
  final _Tile tile;
  final bool connected;

  _PipePainter({required this.tile, required this.connected});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = connected ? const Color(0xFF00BCD4) : const Color(0xFF607D8B)
      ..strokeWidth = size.width * 0.2
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final cx = size.width / 2;
    final cy = size.height / 2;
    const dirs = [
      [0.5, 0.0],
      [1.0, 0.5],
      [0.5, 1.0],
      [0.0, 0.5],
    ];

    for (final d in tile.openDirs) {
      final ex = dirs[d][0] * size.width;
      final ey = dirs[d][1] * size.height;
      canvas.drawLine(Offset(cx, cy), Offset(ex, ey), paint);
    }

    final dotPaint = Paint()
      ..color = tile.isSource
          ? Colors.cyanAccent
          : tile.isSink
              ? Colors.purpleAccent
              : (connected ? const Color(0xFF00BCD4) : const Color(0xFF607D8B))
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(cx, cy), size.width * 0.12, dotPaint);
  }

  @override
  bool shouldRepaint(_PipePainter old) =>
      old.tile.rotation != tile.rotation || old.connected != connected;
}
