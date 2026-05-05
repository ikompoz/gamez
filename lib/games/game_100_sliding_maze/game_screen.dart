import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _gridSize = 7;

class _MazeLayout {
  final String name;
  final Set<String> walls;
  const _MazeLayout(this.name, this.walls);
}

String _w(int r, int c, String dir) => '$r,$c,$dir';

final List<_MazeLayout> _mazes = [
  _MazeLayout('Maze 1', {
    _w(0, 0, 'R'), _w(0, 1, 'D'), _w(0, 2, 'R'), _w(0, 3, 'D'), _w(0, 4, 'R'), _w(0, 5, 'D'),
    _w(1, 0, 'D'), _w(1, 1, 'R'), _w(1, 2, 'D'), _w(1, 3, 'R'), _w(1, 4, 'D'), _w(1, 5, 'R'),
    _w(2, 0, 'R'), _w(2, 2, 'R'), _w(2, 3, 'D'), _w(2, 4, 'R'), _w(2, 5, 'D'),
    _w(3, 0, 'D'), _w(3, 1, 'R'), _w(3, 2, 'D'), _w(3, 4, 'D'), _w(3, 5, 'R'),
    _w(4, 0, 'R'), _w(4, 1, 'D'), _w(4, 2, 'R'), _w(4, 3, 'D'), _w(4, 5, 'D'),
    _w(5, 0, 'D'), _w(5, 1, 'R'), _w(5, 3, 'R'), _w(5, 4, 'D'), _w(5, 5, 'R'),
  }),
  _MazeLayout('Maze 2', {
    _w(0, 1, 'D'), _w(0, 3, 'R'), _w(0, 4, 'D'),
    _w(1, 0, 'R'), _w(1, 2, 'D'), _w(1, 4, 'R'), _w(1, 5, 'D'),
    _w(2, 1, 'R'), _w(2, 2, 'D'), _w(2, 3, 'R'), _w(2, 5, 'R'),
    _w(3, 0, 'D'), _w(3, 2, 'R'), _w(3, 4, 'D'), _w(3, 5, 'D'),
    _w(4, 1, 'D'), _w(4, 2, 'R'), _w(4, 3, 'D'), _w(4, 4, 'R'),
    _w(5, 0, 'R'), _w(5, 1, 'D'), _w(5, 3, 'D'), _w(5, 5, 'R'),
  }),
  _MazeLayout('Maze 3', {
    _w(0, 0, 'D'), _w(0, 2, 'R'), _w(0, 3, 'D'), _w(0, 5, 'R'),
    _w(1, 1, 'R'), _w(1, 2, 'D'), _w(1, 4, 'D'), _w(1, 5, 'D'),
    _w(2, 0, 'R'), _w(2, 2, 'R'), _w(2, 3, 'D'), _w(2, 5, 'R'),
    _w(3, 1, 'D'), _w(3, 2, 'D'), _w(3, 4, 'R'), _w(3, 5, 'D'),
    _w(4, 0, 'D'), _w(4, 1, 'R'), _w(4, 3, 'D'), _w(4, 4, 'D'),
    _w(5, 0, 'R'), _w(5, 2, 'D'), _w(5, 3, 'R'), _w(5, 5, 'R'),
  }),
];

bool _hasWall(Set<String> walls, int r, int c, String dir) {
  return walls.contains(_w(r, c, dir));
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_100_wins';
  int _wins = 0;
  int _mazeIdx = 0;
  int _ballRow = 0;
  int _ballCol = 0;
  bool _won = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _wins = p.getInt(_prefsKey) ?? 0);
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setInt(_prefsKey, _wins);
  }

  void _reset() {
    setState(() {
      _ballRow = 0;
      _ballCol = 0;
      _won = false;
    });
  }

  void _nextMaze() {
    setState(() {
      _mazeIdx = (_mazeIdx + 1) % _mazes.length;
      _ballRow = 0;
      _ballCol = 0;
      _won = false;
    });
  }

  void _move(String dir) {
    if (_won) return;
    final walls = _mazes[_mazeIdx].walls;
    int r = _ballRow;
    int c = _ballCol;
    while (true) {
      int nr = r, nc = c;
      if (dir == 'U') nr = r - 1;
      if (dir == 'D') nr = r + 1;
      if (dir == 'L') nc = c - 1;
      if (dir == 'R') nc = c + 1;
      if (nr < 0 || nr >= _gridSize || nc < 0 || nc >= _gridSize) break;
      bool blocked = false;
      if (dir == 'R' && _hasWall(walls, r, c, 'R')) blocked = true;
      if (dir == 'L' && _hasWall(walls, r, nc, 'R')) blocked = true;
      if (dir == 'D' && _hasWall(walls, r, c, 'D')) blocked = true;
      if (dir == 'U' && _hasWall(walls, nr, c, 'D')) blocked = true;
      if (blocked) break;
      r = nr;
      c = nc;
    }
    setState(() {
      _ballRow = r;
      _ballCol = c;
      if (_ballRow == _gridSize - 1 && _ballCol == _gridSize - 1) {
        _won = true;
        _wins++;
        _save();
      }
    });
  }

  void _onPanEnd(DragEndDetails d) {
    final dx = d.velocity.pixelsPerSecond.dx;
    final dy = d.velocity.pixelsPerSecond.dy;
    if (dx.abs() > dy.abs()) {
      _move(dx > 0 ? 'R' : 'L');
    } else {
      _move(dy > 0 ? 'D' : 'U');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        backgroundColor: Colors.grey[850],
        title: const Text('Sliding Maze', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          TextButton(
            onPressed: _reset,
            child: const Text('Reset', style: TextStyle(color: Colors.white70)),
          ),
          TextButton(
            onPressed: _nextMaze,
            child: const Text('Next', style: TextStyle(color: Colors.white70)),
          ),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _chip('Wins', '$_wins'),
                _chip('Maze', '${_mazeIdx + 1}/${_mazes.length}'),
              ],
            ),
          ),
          if (_won)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.green[800], borderRadius: BorderRadius.circular(12)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('You Win!', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  ElevatedButton(
                    onPressed: _nextMaze,
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green[600]),
                    child: const Text('Next Maze'),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 8),
          Expanded(
            child: Center(
              child: GestureDetector(
                onPanEnd: _onPanEnd,
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: CustomPaint(
                      painter: _MazePainter(
                        walls: _mazes[_mazeIdx].walls,
                        ballRow: _ballRow,
                        ballCol: _ballCol,
                        gridSize: _gridSize,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _arrowBtn(Icons.arrow_upward, () => _move('U')),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _arrowBtn(Icons.arrow_back, () => _move('L')),
                    const SizedBox(width: 8),
                    _arrowBtn(Icons.arrow_downward, () => _move('D')),
                    const SizedBox(width: 8),
                    _arrowBtn(Icons.arrow_forward, () => _move('R')),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
        ),
    );
  }

  Widget _arrowBtn(IconData icon, VoidCallback cb) {
    return IconButton(
      onPressed: cb,
      icon: Icon(icon, color: Colors.white70, size: 32),
      style: IconButton.styleFrom(
        backgroundColor: Colors.grey[800],
        padding: const EdgeInsets.all(12),
      ),
    );
  }

  Widget _chip(String label, String val) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(color: Colors.grey[850], borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          Text(val, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(color: Colors.white54, fontSize: 11)),
        ],
      ),
    );
  }
}

class _MazePainter extends CustomPainter {
  final Set<String> walls;
  final int ballRow;
  final int ballCol;
  final int gridSize;

  const _MazePainter({
    required this.walls,
    required this.ballRow,
    required this.ballCol,
    required this.gridSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / gridSize;
    final wallPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;
    final borderPaint = Paint()
      ..color = Colors.white24
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;
    final goalPaint = Paint()..color = Colors.green.withValues(alpha: 0.4);
    final ballPaint = Paint()..color = Colors.cyanAccent;

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), Paint()..color = const Color(0xFF212121));

    canvas.drawRect(
      Rect.fromLTWH((gridSize - 1) * cell, (gridSize - 1) * cell, cell, cell),
      goalPaint,
    );

    for (int r = 0; r < gridSize; r++) {
      for (int c = 0; c < gridSize; c++) {
        final rect = Rect.fromLTWH(c * cell, r * cell, cell, cell);
        canvas.drawRect(rect, borderPaint);
        if (walls.contains('$r,$c,R') && c < gridSize - 1) {
          canvas.drawLine(
            Offset((c + 1) * cell, r * cell),
            Offset((c + 1) * cell, (r + 1) * cell),
            wallPaint,
          );
        }
        if (walls.contains('$r,$c,D') && r < gridSize - 1) {
          canvas.drawLine(
            Offset(c * cell, (r + 1) * cell),
            Offset((c + 1) * cell, (r + 1) * cell),
            wallPaint,
          );
        }
      }
    }

    final outerPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), outerPaint);

    final bx = (ballCol + 0.5) * cell;
    final by = (ballRow + 0.5) * cell;
    canvas.drawCircle(Offset(bx, by), cell * 0.35, ballPaint);
  }

  @override
  bool shouldRepaint(_MazePainter old) =>
      old.ballRow != ballRow || old.ballCol != ballCol || old.walls != walls;
}
