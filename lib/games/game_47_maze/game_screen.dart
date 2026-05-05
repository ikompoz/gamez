import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Directions
enum Dir { north, south, east, west }

Dir _opposite(Dir d) {
  switch (d) {
    case Dir.north:
      return Dir.south;
    case Dir.south:
      return Dir.north;
    case Dir.east:
      return Dir.west;
    case Dir.west:
      return Dir.east;
  }
}

// dx, dy for each direction (col, row)
const _dc = {Dir.north: 0, Dir.south: 0, Dir.east: 1, Dir.west: -1};
const _dr = {Dir.north: -1, Dir.south: 1, Dir.east: 0, Dir.west: 0};

class _Cell {
  final Set<Dir> open = {}; // open passages from this cell
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKeyBase = 'game_47_best';

  static const _sizes = [11, 15, 19];
  int _size = 15;

  late List<List<_Cell>> _maze;
  int _playerRow = 0;
  int _playerCol = 0;
  int _steps = 0;
  int _best = 0; // 0 = no best
  bool _won = false;

  final _rng = Random();

  @override
  void initState() {
    super.initState();
    _generateMaze();
    _loadBest();
  }

  String get _prefsKey => _size == 15 ? _prefsKeyBase : '${_prefsKeyBase}_$_size';

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _best = prefs.getInt(_prefsKey) ?? 0);
  }

  Future<void> _saveBest(int steps) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_prefsKey, steps);
  }

  void _generateMaze() {
    final n = _size;
    _maze = List.generate(n, (_) => List.generate(n, (_) => _Cell()));
    final visited = List.generate(n, (_) => List.filled(n, false));

    void dfs(int row, int col) {
      visited[row][col] = true;
      final dirs = Dir.values.toList()..shuffle(_rng);
      for (final d in dirs) {
        final nr = row + _dr[d]!;
        final nc = col + _dc[d]!;
        if (nr >= 0 && nr < n && nc >= 0 && nc < n && !visited[nr][nc]) {
          _maze[row][col].open.add(d);
          _maze[nr][nc].open.add(_opposite(d));
          dfs(nr, nc);
        }
      }
    }

    dfs(0, 0);

    setState(() {
      _playerRow = 0;
      _playerCol = 0;
      _steps = 0;
      _won = false;
    });
  }

  void _move(Dir d) {
    if (_won) return;
    final cell = _maze[_playerRow][_playerCol];
    if (!cell.open.contains(d)) return;
    setState(() {
      _playerRow += _dr[d]!;
      _playerCol += _dc[d]!;
      _steps++;
      if (_playerRow == _size - 1 && _playerCol == _size - 1) {
        _won = true;
        if (_best == 0 || _steps < _best) {
          _best = _steps;
          _saveBest(_steps);
        }
      }
    });
  }

  void _newGame() {
    _generateMaze();
  }

  void _changeSize(int size) {
    setState(() => _size = size);
    _loadBest().then((_) => _generateMaze());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Maze'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _newGame,
            tooltip: 'New Maze',
          ),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          _buildHeader(),
          _buildSizeSelector(),
          Expanded(child: _buildMaze()),
          if (_won) _buildWinBanner(),
          _buildDPad(),
          const SizedBox(height: 12),
        ],
      ),
        ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _statChip(Icons.directions_walk, 'Steps', '$_steps'),
          _statChip(
            Icons.emoji_events,
            'Best',
            _best == 0 ? '--' : '$_best',
          ),
        ],
      ),
    );
  }

  Widget _statChip(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 6),
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildSizeSelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: _sizes
            .map(
              (s) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: ChoiceChip(
                  label: Text('${s}x$s'),
                  selected: _size == s,
                  onSelected: (_) => _changeSize(s),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildMaze() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final side = min(constraints.maxWidth, constraints.maxHeight);
          final cellSize = side / _size;
          return Center(
            child: SizedBox(
              width: side,
              height: side,
              child: CustomPaint(
                painter: _MazePainter(
                  maze: _maze,
                  size: _size,
                  cellSize: cellSize,
                  playerRow: _playerRow,
                  playerCol: _playerCol,
                  won: _won,
                  wallColor: Theme.of(context).colorScheme.onSurface,
                  playerColor: Theme.of(context).colorScheme.primary,
                  goalColor: Theme.of(context).colorScheme.tertiary,
                  bgColor: Theme.of(context).colorScheme.surface,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildWinBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.green.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.star, color: Colors.amber),
          const SizedBox(width: 8),
          Text(
            'Solved in $_steps steps!  Best: $_best',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.green,
            ),
          ),
          const SizedBox(width: 8),
          TextButton(onPressed: _newGame, child: const Text('New Maze')),
        ],
      ),
    );
  }

  Widget _buildDPad() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          _arrowBtn(Icons.arrow_upward, Dir.north),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _arrowBtn(Icons.arrow_back, Dir.west),
              const SizedBox(width: 48, height: 48),
              _arrowBtn(Icons.arrow_forward, Dir.east),
            ],
          ),
          _arrowBtn(Icons.arrow_downward, Dir.south),
        ],
      ),
    );
  }

  Widget _arrowBtn(IconData icon, Dir dir) {
    return SizedBox(
      width: 56,
      height: 56,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: () => _move(dir),
        child: Icon(icon, size: 28),
      ),
    );
  }
}

class _MazePainter extends CustomPainter {
  final List<List<_Cell>> maze;
  final int size;
  final double cellSize;
  final int playerRow;
  final int playerCol;
  final bool won;
  final Color wallColor;
  final Color playerColor;
  final Color goalColor;
  final Color bgColor;

  const _MazePainter({
    required this.maze,
    required this.size,
    required this.cellSize,
    required this.playerRow,
    required this.playerCol,
    required this.won,
    required this.wallColor,
    required this.playerColor,
    required this.goalColor,
    required this.bgColor,
  });

  @override
  void paint(Canvas canvas, Size canvasSize) {
    final wallPaint = Paint()
      ..color = wallColor
      ..strokeWidth = (cellSize * 0.08).clamp(1.0, 3.0)
      ..strokeCap = StrokeCap.square;

    final bgPaint = Paint()..color = bgColor;

    // Background
    canvas.drawRect(
      Rect.fromLTWH(0, 0, canvasSize.width, canvasSize.height),
      bgPaint,
    );

    // Draw walls for each cell
    for (int r = 0; r < size; r++) {
      for (int c = 0; c < size; c++) {
        final cell = maze[r][c];
        final left = c * cellSize;
        final top = r * cellSize;
        final right = left + cellSize;
        final bottom = top + cellSize;

        // North wall
        if (!cell.open.contains(Dir.north)) {
          canvas.drawLine(Offset(left, top), Offset(right, top), wallPaint);
        }
        // South wall
        if (!cell.open.contains(Dir.south)) {
          canvas.drawLine(
            Offset(left, bottom),
            Offset(right, bottom),
            wallPaint,
          );
        }
        // West wall
        if (!cell.open.contains(Dir.west)) {
          canvas.drawLine(Offset(left, top), Offset(left, bottom), wallPaint);
        }
        // East wall
        if (!cell.open.contains(Dir.east)) {
          canvas.drawLine(
            Offset(right, top),
            Offset(right, bottom),
            wallPaint,
          );
        }
      }
    }

    // Draw goal (bottom-right)
    final goalCx = (size - 1) * cellSize + cellSize / 2;
    final goalCy = (size - 1) * cellSize + cellSize / 2;
    final goalPaint = Paint()..color = goalColor.withValues(alpha: 0.25);
    canvas.drawCircle(
      Offset(goalCx, goalCy),
      cellSize * 0.38,
      goalPaint,
    );
    // Star icon via text painter
    final tp = TextPainter(
      text: TextSpan(
        text: '★',
        style: TextStyle(
          fontSize: cellSize * 0.5,
          color: goalColor,
          height: 1,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(
      canvas,
      Offset(goalCx - tp.width / 2, goalCy - tp.height / 2),
    );

    // Draw player
    if (!won) {
      final px = playerCol * cellSize + cellSize / 2;
      final py = playerRow * cellSize + cellSize / 2;
      final playerPaint = Paint()..color = playerColor;
      canvas.drawCircle(Offset(px, py), cellSize * 0.32, playerPaint);
      // White center dot
      canvas.drawCircle(
        Offset(px, py),
        cellSize * 0.12,
        Paint()..color = Colors.white,
      );
    }
  }

  @override
  bool shouldRepaint(_MazePainter old) =>
      old.playerRow != playerRow ||
      old.playerCol != playerCol ||
      old.size != size ||
      old.won != won;
}
