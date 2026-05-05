import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Dots & Boxes: 4×4 grid of dots. Players take turns drawing edges.
// Completing the 4th side of a box captures it. Most boxes wins.
// Player vs simple AI.

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _dots = 5; // dots per side → 4×4 boxes
  static const _boxes = 4;

  // Horizontal edges: [row][col] row 0..4, col 0..3
  late List<List<bool>> _hEdges;
  // Vertical edges: [row][col] row 0..3, col 0..4
  late List<List<bool>> _vEdges;
  // Owner: 0=none, 1=player, 2=AI
  late List<List<int>> _owner;

  bool _playerTurn = true;
  int _playerScore = 0;
  int _aiScore = 0;
  bool _over = false;
  int _wins = 0;
  int _best = 0;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _best = p.getInt('game_35_bestscore') ?? 0);
  }

  Future<void> _saveBest(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('game_35_bestscore', v);
  }

  void _newGame() {
    _hEdges = List.generate(_dots, (_) => List.filled(_boxes, false));
    _vEdges = List.generate(_boxes, (_) => List.filled(_dots, false));
    _owner = List.generate(_boxes, (_) => List.filled(_boxes, 0));
    _playerTurn = true;
    _playerScore = 0;
    _aiScore = 0;
    _over = false;
  }

  // Returns count of newly completed boxes for the given player.
  int _claimBoxes(int player) {
    int count = 0;
    for (int r = 0; r < _boxes; r++) {
      for (int c = 0; c < _boxes; c++) {
        if (_owner[r][c] == 0 &&
            _hEdges[r][c] && _hEdges[r + 1][c] &&
            _vEdges[r][c] && _vEdges[r][c + 1]) {
          _owner[r][c] = player;
          count++;
        }
      }
    }
    return count;
  }

  void _checkOver() {
    if (_playerScore + _aiScore == _boxes * _boxes) {
      _over = true;
      if (_playerScore > _aiScore) {
        _wins++;
        if (_wins > _best) {
          _best = _wins;
          _saveBest(_best);
        }
      } else {
        _wins = 0;
      }
    }
  }

  void _placeHEdge(int row, int col) {
    if (!_playerTurn || _over || _hEdges[row][col]) return;
    setState(() {
      _hEdges[row][col] = true;
      final gained = _claimBoxes(1);
      _playerScore += gained;
      _checkOver();
      if (!_over && gained == 0) {
        _playerTurn = false;
        Future.delayed(const Duration(milliseconds: 400), _aiMove);
      }
    });
  }

  void _placeVEdge(int row, int col) {
    if (!_playerTurn || _over || _vEdges[row][col]) return;
    setState(() {
      _vEdges[row][col] = true;
      final gained = _claimBoxes(1);
      _playerScore += gained;
      _checkOver();
      if (!_over && gained == 0) {
        _playerTurn = false;
        Future.delayed(const Duration(milliseconds: 400), _aiMove);
      }
    });
  }

  void _aiMove() {
    if (_over) return;
    // Greedy: try to complete a box; else pick any free edge.
    bool moved = false;
    setState(() {
      // First try completing boxes
      for (int r = 0; r < _boxes && !moved; r++) {
        for (int c = 0; c < _boxes && !moved; c++) {
          if (_owner[r][c] != 0) continue;
          final sides = (_hEdges[r][c] ? 1 : 0) + (_hEdges[r + 1][c] ? 1 : 0) +
              (_vEdges[r][c] ? 1 : 0) + (_vEdges[r][c + 1] ? 1 : 0);
          if (sides == 3) {
            if (!_hEdges[r][c]) { _hEdges[r][c] = true; moved = true; }
            else if (!_hEdges[r + 1][c]) { _hEdges[r + 1][c] = true; moved = true; }
            else if (!_vEdges[r][c]) { _vEdges[r][c] = true; moved = true; }
            else if (!_vEdges[r][c + 1]) { _vEdges[r][c + 1] = true; moved = true; }
          }
        }
      }
      // Else pick first free edge
      if (!moved) {
        outer:
        for (int r = 0; r <= _boxes; r++) {
          for (int c = 0; c < _boxes; c++) {
            if (!_hEdges[r][c]) { _hEdges[r][c] = true; moved = true; break outer; }
          }
        }
      }
      if (!moved) {
        outer2:
        for (int r = 0; r < _boxes; r++) {
          for (int c = 0; c <= _boxes; c++) {
            if (!_vEdges[r][c]) { _vEdges[r][c] = true; moved = true; break outer2; }
          }
        }
      }
      final gained = _claimBoxes(2);
      _aiScore += gained;
      _checkOver();
      if (!_over && gained > 0) {
        // AI gets another turn
        Future.delayed(const Duration(milliseconds: 400), _aiMove);
      } else {
        _playerTurn = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final status = _over
        ? (_playerScore > _aiScore ? 'You win! 🎉' : _playerScore < _aiScore ? 'AI wins!' : 'Draw!')
        : (_playerTurn ? 'Your turn' : 'AI thinking…');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dots & Boxes'),
        actions: [IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame))],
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
                _scorebox('You', '$_playerScore', cs.primary, cs),
                _scorebox('AI', '$_aiScore', cs.error, cs),
                _scorebox('Wins', '$_wins', cs.secondary, cs),
              ],
            ),
          ),
          Text(status, style: TextStyle(fontSize: 14, color: cs.onSurface.withValues(alpha: 0.7))),
          const SizedBox(height: 8),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: CustomPaint(
                    painter: _BoardPainter(
                      hEdges: _hEdges,
                      vEdges: _vEdges,
                      owner: _owner,
                      dots: _dots,
                      boxes: _boxes,
                      cs: cs,
                    ),
                    child: GestureDetector(onTapUp: (d) => _onTap(d.localPosition, context)),
                  ),
                ),
              ),
            ),
          ),
          if (_over)
            Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(onPressed: () => setState(_newGame), child: const Text('Play Again')),
            ),
          const SizedBox(height: 8),
        ],
      ),
        ),
    );
  }

  void _onTap(Offset pos, BuildContext context) {
    if (!_playerTurn || _over) return;
    final size = (context.findRenderObject() as RenderBox).size;
    final w = size.width - 32;
    final cellW = w / _boxes;
    // Determine if near h or v edge
    final col = (pos.dx / cellW).floor().clamp(0, _boxes - 1);
    final row = (pos.dy / cellW).floor().clamp(0, _boxes - 1);
    final fx = pos.dx - col * cellW;
    final fy = pos.dy - row * cellW;
    // If closer to top/bottom edge → horizontal; left/right → vertical
    if (fy < cellW / 2) {
      _placeHEdge(row, col);
    } else if (fy > cellW / 2) {
      _placeHEdge(row + 1, col);
    } else if (fx < cellW / 2) {
      _placeVEdge(row, col);
    } else {
      _placeVEdge(row, col + 1);
    }
  }

  Widget _scorebox(String label, String val, Color color, ColorScheme cs) => Column(children: [
        Text(val, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
        Text(label, style: TextStyle(fontSize: 11, color: cs.onSurface.withValues(alpha: 0.6))),
      ]);
}

class _BoardPainter extends CustomPainter {
  final List<List<bool>> hEdges;
  final List<List<bool>> vEdges;
  final List<List<int>> owner;
  final int dots;
  final int boxes;
  final ColorScheme cs;

  _BoardPainter({required this.hEdges, required this.vEdges, required this.owner,
      required this.dots, required this.boxes, required this.cs});

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / boxes;
    final dotR = cell * 0.07;

    // Box fills
    for (int r = 0; r < boxes; r++) {
      for (int c = 0; c < boxes; c++) {
        if (owner[r][c] != 0) {
          final color = owner[r][c] == 1 ? cs.primary.withValues(alpha: 0.3) : cs.error.withValues(alpha: 0.3);
          canvas.drawRect(
            Rect.fromLTWH(c * cell, r * cell, cell, cell),
            Paint()..color = color,
          );
        }
      }
    }

    // Edges
    final activePaint = Paint()..strokeWidth = 3 ..strokeCap = StrokeCap.round;
    final inactivePaint = Paint()..color = cs.outline.withValues(alpha: 0.3) ..strokeWidth = 1.5 ..strokeCap = StrokeCap.round ..style = PaintingStyle.stroke;

    for (int r = 0; r < dots; r++) {
      for (int c = 0; c < boxes; c++) {
        final x1 = c * cell;
        final x2 = (c + 1) * cell;
        final y = r * cell;
        if (r < dots && hEdges[r][c]) {
          activePaint.color = cs.primary;
          canvas.drawLine(Offset(x1, y), Offset(x2, y), activePaint);
        } else {
          canvas.drawLine(Offset(x1, y), Offset(x2, y), inactivePaint);
        }
      }
    }
    for (int r = 0; r < boxes; r++) {
      for (int c = 0; c < dots; c++) {
        final y1 = r * cell;
        final y2 = (r + 1) * cell;
        final x = c * cell;
        if (vEdges[r][c]) {
          activePaint.color = cs.secondary;
          canvas.drawLine(Offset(x, y1), Offset(x, y2), activePaint);
        } else {
          canvas.drawLine(Offset(x, y1), Offset(x, y2), inactivePaint);
        }
      }
    }

    // Dots
    final dotPaint = Paint()..color = cs.onSurface;
    for (int r = 0; r < dots; r++) {
      for (int c = 0; c < dots; c++) {
        canvas.drawCircle(Offset(c * cell, r * cell), dotR, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(_BoardPainter old) => true;
}
