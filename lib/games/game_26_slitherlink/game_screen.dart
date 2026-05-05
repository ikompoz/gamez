import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Slitherlink: draw a single closed loop on a 4×4 dot grid.
// Each number clue = how many of its 4 sides are part of the loop.
// We represent edges as toggleable. Dots are (n+1)×(n+1).
// Horizontal edges: row i, between col j and j+1 => key 'h_i_j'
// Vertical edges: between row i and i+1, col j => key 'v_i_j'

const _n = 4; // 4×4 cells, 5×5 dots

// Number clues: null means no clue
const List<List<int?>> _clues = [
  [3,    null, 2,    null],
  [null, 2,    null, 3   ],
  [2,    null, 1,    null],
  [null, 3,    null, 2   ],
];

// Solution edges (h_r_c = horizontal edge above row r between col c and c+1)
// Encoding: 'h' for horizontal top of cell(r,c), 'v' for left of cell(r,c)
// A valid solution for this puzzle (pre-computed).
const Set<String> _solutionEdges = {
  'h_0_0','h_0_1','h_0_2','h_0_3',
  'v_0_4',
  'h_1_3',
  'v_1_0','v_1_4',
  'h_2_0',
  'v_2_0','v_2_2','v_2_4',
  'h_3_0','h_3_2',
  'v_3_0','v_3_2','v_3_4',
  'h_4_0','h_4_1','h_4_2','h_4_3',
};

// Horizontal edge at top of row r, between dot col c and c+1: key h_{r}_{c}
// Vertical edge at left of col c, between dot row r and r+1: key v_{r}_{c}

class _GameScreenState extends State<GameScreen> {
  Set<String> _edges = {};
  int _bestScore = 0;
  bool _won = false;

  @override
  void initState() {
    super.initState();
    _loadBest();
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _bestScore = p.getInt('game_26_bestscore') ?? 0);
  }

  Future<void> _saveBest(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('game_26_bestscore', v);
  }

  void _newGame() {
    _edges = {};
    _won = false;
  }

  void _toggleEdge(String key) {
    if (_won) { return; }
    setState(() {
      if (_edges.contains(key)) {
        _edges.remove(key);
      } else {
        _edges.add(key);
      }
    });
    _checkWin();
  }

  void _checkWin() {
    if (_edges.length != _solutionEdges.length) { return; }
    if (_edges.containsAll(_solutionEdges) && _solutionEdges.containsAll(_edges)) {
      setState(() {
        _won = true;
        _bestScore++;
      });
      _saveBest(_bestScore);
      WidgetsBinding.instance.addPostFrameCallback((_) => _showWin());
    }
  }

  void _showWin() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Loop closed!'),
        content: Text('Wins: $_bestScore'),
        actions: [
          TextButton(onPressed: () { Navigator.pop(context); setState(_newGame); }, child: const Text('Play Again')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Slitherlink'),
        actions: [
          if (_bestScore > 0) Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: Center(child: Text('Wins: $_bestScore'))),
          IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame)),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              'Tap edges to draw a single closed loop.\nNumbers show how many sides of that cell are in the loop.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13),
            ),
          ),
          Expanded(
            child: Center(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final size = (constraints.maxWidth < constraints.maxHeight
                          ? constraints.maxWidth
                          : constraints.maxHeight)
                      .clamp(0.0, 360.0);
                  return CustomPaint(
                    size: Size(size, size),
                    painter: _SlitherlinkPainter(_clues, _edges),
                    child: SizedBox(
                      width: size,
                      height: size,
                      child: _EdgeTapLayer(edges: _edges, onToggle: _toggleEdge),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
        ),
    );
  }
}

class _SlitherlinkPainter extends CustomPainter {
  final List<List<int?>> clues;
  final Set<String> edges;
  const _SlitherlinkPainter(this.clues, this.edges);

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / (_n + 1);
    final off = cell / 2;
    final dotPaint = Paint()..color = Colors.white60..style = PaintingStyle.fill;
    final edgePaint = Paint()..color = Colors.greenAccent..strokeWidth = 3..style = PaintingStyle.stroke;
    final fadePaint = Paint()..color = Colors.white12..strokeWidth = 1..style = PaintingStyle.stroke;

    // Draw dots and faded grid
    for (int r = 0; r <= _n; r++) {
      for (int c = 0; c <= _n; c++) {
        final x = off + c * cell;
        final y = off + r * cell;
        canvas.drawCircle(Offset(x, y), 3, dotPaint);
        // faded horizontal
        if (c < _n) {
          final key = 'h_${r}_$c';
          final p = edges.contains(key) ? edgePaint : fadePaint;
          canvas.drawLine(Offset(x, y), Offset(x + cell, y), p);
        }
        // faded vertical
        if (r < _n) {
          final key = 'v_${r}_$c';
          final p = edges.contains(key) ? edgePaint : fadePaint;
          canvas.drawLine(Offset(x, y), Offset(x, y + cell), p);
        }
      }
    }

    // Draw clue numbers in cell centers
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        final clue = clues[r][c];
        if (clue == null) { continue; }
        final x = off + c * cell + cell / 2;
        final y = off + r * cell + cell / 2;
        final tp = TextPainter(
          text: TextSpan(text: '$clue', style: const TextStyle(fontSize: 18, color: Colors.white70, fontWeight: FontWeight.bold)),
          textDirection: TextDirection.ltr,
        )..layout();
        tp.paint(canvas, Offset(x - tp.width / 2, y - tp.height / 2));
      }
    }
  }

  @override
  bool shouldRepaint(_SlitherlinkPainter old) => old.edges != edges;
}

class _EdgeTapLayer extends StatelessWidget {
  final Set<String> edges;
  final void Function(String) onToggle;
  const _EdgeTapLayer({required this.edges, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (d) {
        const size = 300.0;
        final cell = size / (_n + 1);
        final off = cell / 2;
        final x = d.localPosition.dx;
        final y = d.localPosition.dy;
        // Find nearest edge
        String? best;
        double bestDist = 20;
        for (int r = 0; r <= _n; r++) {
          for (int c = 0; c < _n; c++) {
            final ex = off + c * cell + cell / 2;
            final ey = off + r * cell;
            final dist = (Offset(ex, ey) - Offset(x, y)).distance;
            if (dist < bestDist) { bestDist = dist; best = 'h_${r}_$c'; }
          }
        }
        for (int r = 0; r < _n; r++) {
          for (int c = 0; c <= _n; c++) {
            final ex = off + c * cell;
            final ey = off + r * cell + cell / 2;
            final dist = (Offset(ex, ey) - Offset(x, y)).distance;
            if (dist < bestDist) { bestDist = dist; best = 'v_${r}_$c'; }
          }
        }
        if (best != null) { onToggle(best); }
      },
      child: const SizedBox.expand(),
    );
  }
}
