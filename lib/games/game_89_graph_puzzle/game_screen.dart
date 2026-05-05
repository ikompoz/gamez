import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_89_wins';
  int _wins = 0;
  int _puzzleIdx = 0;

  // Euler path: trace all edges exactly once
  // nodes: list of [x, y] (normalized 0-1)
  // edges: list of [from, to]
  static const _puzzles = [
    {
      'nodes': [
        [0.20, 0.25], [0.80, 0.25],
        [0.20, 0.75], [0.80, 0.75],
        [0.50, 0.50],
      ],
      'edges': [
        [0, 1], [0, 2], [0, 4],
        [1, 3], [1, 4],
        [2, 3], [2, 4],
        [3, 4],
      ],
    },
    {
      'nodes': [
        [0.50, 0.15],
        [0.15, 0.50], [0.85, 0.50],
        [0.30, 0.85], [0.70, 0.85],
      ],
      'edges': [
        [0, 1], [0, 2],
        [1, 2], [1, 3], [1, 4],
        [2, 3], [2, 4],
        [3, 4],
      ],
    },
    {
      'nodes': [
        [0.20, 0.20], [0.80, 0.20],
        [0.50, 0.50],
        [0.20, 0.80], [0.80, 0.80],
      ],
      'edges': [
        [0, 1], [0, 2], [0, 3],
        [1, 2], [1, 4],
        [2, 3], [2, 4],
        [3, 4],
      ],
    },
  ];

  late List<List<double>> _nodes;
  late List<List<int>> _edges;
  late List<bool> _edgeUsed;
  late List<int> _path; // sequence of node indices
  int? _lastNode;
  bool _won = false;
  bool _stuck = false;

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
    _stuck = false;
    _lastNode = null;
    _path = [];
    final puzzle = _puzzles[_puzzleIdx % _puzzles.length];
    _nodes = (puzzle['nodes'] as List)
        .map((n) => List<double>.from((n as List).map((v) => (v as num).toDouble())))
        .toList();
    _edges = (puzzle['edges'] as List)
        .map((e) => List<int>.from(e as List))
        .toList();
    _edgeUsed = List.filled(_edges.length, false);
  }

  List<int> _availableEdges(int node) {
    final result = <int>[];
    for (int i = 0; i < _edges.length; i++) {
      if (!_edgeUsed[i] &&
          (_edges[i][0] == node || _edges[i][1] == node)) {
        result.add(i);
      }
    }
    return result;
  }

  void _onNodeTap(int nodeIdx) {
    if (_won || _stuck) return;
    setState(() {
      if (_lastNode == null) {
        // Start
        _lastNode = nodeIdx;
        _path = [nodeIdx];
      } else if (_lastNode == nodeIdx) {
        // Deselect if no edges used yet
        if (_path.length == 1) {
          _lastNode = null;
          _path = [];
        }
      } else {
        // Find edge between _lastNode and nodeIdx
        int? edgeIdx;
        for (int i = 0; i < _edges.length; i++) {
          if (!_edgeUsed[i] &&
              ((_edges[i][0] == _lastNode && _edges[i][1] == nodeIdx) ||
                  (_edges[i][1] == _lastNode && _edges[i][0] == nodeIdx))) {
            edgeIdx = i;
            break;
          }
        }
        if (edgeIdx == null) return; // no edge
        _edgeUsed[edgeIdx] = true;
        _path.add(nodeIdx);
        _lastNode = nodeIdx;

        if (_edgeUsed.every((u) => u)) {
          _won = true;
          _wins++;
          _saveWins();
        } else if (_availableEdges(nodeIdx).isEmpty) {
          _stuck = true;
        }
      }
    });
  }

  void _undoLast() {
    if (_path.length <= 1 || _won) return;
    setState(() {
      _stuck = false;
      _path.removeLast();
      _lastNode = _path.last;
      // Re-enable last used edge
      final prev = _path.last;
      final cur = _lastNode!;
      for (int i = _edges.length - 1; i >= 0; i--) {
        if (_edgeUsed[i] &&
            ((_edges[i][0] == prev && _edges[i][1] == cur) ||
                (_edges[i][1] == prev && _edges[i][0] == cur))) {
          _edgeUsed[i] = false;
          break;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final usedCount = _edgeUsed.where((u) => u).length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Euler Path'),
        actions: [
          Center(
              child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Text('Wins: $_wins',
                      style: const TextStyle(fontSize: 16)))),
          IconButton(
              icon: const Icon(Icons.undo),
              onPressed: _path.length > 1 ? _undoLast : null),
          IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () => setState(() {
                    _puzzleIdx++;
                    _newGame();
                  })),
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
              child: const Text('All edges traced! 🎉',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
            ),
          if (_stuck && !_won)
            Container(
              color: Colors.red[700],
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              child: const Text('Stuck! Undo or restart.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 16)),
            ),
          const Padding(
            padding: EdgeInsets.all(8),
            child: Text(
                'Tap a starting node, then tap connected nodes to trace all edges exactly once.',
                textAlign: TextAlign.center),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Text('Edges traced: $usedCount / ${_edges.length}',
                style: const TextStyle(fontSize: 14, color: Colors.white70)),
          ),
          Expanded(
            child: LayoutBuilder(builder: (context, constraints) {
              final size = constraints.biggest;
              return GestureDetector(
                onTapUp: (details) {
                  final pos = details.localPosition;
                  final nx = pos.dx / size.width;
                  final ny = pos.dy / size.height;
                  double best = double.infinity;
                  int bestIdx = -1;
                  for (int i = 0; i < _nodes.length; i++) {
                    final dx = nx - _nodes[i][0];
                    final dy = ny - _nodes[i][1];
                    final d = dx * dx + dy * dy;
                    if (d < best) {
                      best = d;
                      bestIdx = i;
                    }
                  }
                  if (bestIdx >= 0 && best < 0.02) _onNodeTap(bestIdx);
                },
                child: CustomPaint(
                  size: size,
                  painter: _GraphPainter(
                    nodes: _nodes,
                    edges: _edges,
                    edgeUsed: _edgeUsed,
                    path: _path,
                    lastNode: _lastNode,
                  ),
                ),
              );
            }),
          ),
        ],
      ),
        ),
    );
  }
}

class _GraphPainter extends CustomPainter {
  final List<List<double>> nodes;
  final List<List<int>> edges;
  final List<bool> edgeUsed;
  final List<int> path;
  final int? lastNode;

  _GraphPainter({
    required this.nodes,
    required this.edges,
    required this.edgeUsed,
    required this.path,
    required this.lastNode,
  });

  Offset _pos(int i, Size size) =>
      Offset(nodes[i][0] * size.width, nodes[i][1] * size.height);

  @override
  void paint(Canvas canvas, Size size) {
    // Draw unused edges
    final unusedPaint = Paint()
      ..color = Colors.white38
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;
    final usedPaint = Paint()
      ..color = Colors.tealAccent
      ..strokeWidth
      = 4
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < edges.length; i++) {
      final p1 = _pos(edges[i][0], size);
      final p2 = _pos(edges[i][1], size);
      canvas.drawLine(p1, p2, edgeUsed[i] ? usedPaint : unusedPaint);
    }

    // Draw nodes
    for (int i = 0; i < nodes.length; i++) {
      final center = _pos(i, size);
      final isLast = lastNode == i;
      final fillPaint = Paint()
        ..color = isLast ? Colors.amber : Colors.blueGrey[600]!
        ..style = PaintingStyle.fill;
      final borderPaint = Paint()
        ..color = Colors.white
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke;
      canvas.drawCircle(center, 20, fillPaint);
      canvas.drawCircle(center, 20, borderPaint);

      final tp = TextPainter(
        text: TextSpan(
            text: '${i + 1}',
            style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, center - Offset(tp.width / 2, tp.height / 2));
    }
  }

  @override
  bool shouldRepaint(_GraphPainter old) => true;
}
