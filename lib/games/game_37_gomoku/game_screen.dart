import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Gomoku: first to connect 5 in a row on a 15×15 board.
// Player (black) vs AI (white). AI uses a simple threat-score heuristic.

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _n = 15;
  // 0=empty, 1=black(player), 2=white(AI)
  late List<List<int>> _board;
  bool _playerTurn = true;
  bool _over = false;
  String _msg = '';
  int _wins = 0, _best = 0;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _best = p.getInt('game_37_bestscore') ?? 0);
  }

  Future<void> _saveBest(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('game_37_bestscore', v);
  }

  void _newGame() {
    _board = List.generate(_n, (_) => List.filled(_n, 0));
    _playerTurn = true;
    _over = false;
    _msg = 'Your turn (●)';
  }

  bool _check5(int r, int c, int player) {
    const dirs = [(0,1),(1,0),(1,1),(1,-1)];
    for (final (dr,dc) in dirs) {
      int count = 1;
      for (int i = 1; i < 5; i++) {
        final nr = r + dr * i; final nc = c + dc * i;
        if (nr < 0 || nr >= _n || nc < 0 || nc >= _n || _board[nr][nc] != player) break;
        count++;
      }
      for (int i = 1; i < 5; i++) {
        final nr = r - dr * i; final nc = c - dc * i;
        if (nr < 0 || nr >= _n || nc < 0 || nc >= _n || _board[nr][nc] != player) break;
        count++;
      }
      if (count >= 5) return true;
    }
    return false;
  }

  void _place(int r, int c) {
    if (!_playerTurn || _over || _board[r][c] != 0) return;
    setState(() {
      _board[r][c] = 1;
      if (_check5(r, c, 1)) { _endGame(1); return; }
      _playerTurn = false;
      _msg = 'AI thinking…';
    });
    Future.delayed(const Duration(milliseconds: 300), _aiMove);
  }

  // Simple heuristic: score each empty cell for both players.
  int _scoreCell(int r, int c, int player) {
    const dirs = [(0,1),(1,0),(1,1),(1,-1)];
    int total = 0;
    for (final (dr,dc) in dirs) {
      int count = 0;
      for (int i = 1; i < 5; i++) {
        final nr = r + dr * i; final nc = c + dc * i;
        if (nr < 0 || nr >= _n || nc < 0 || nc >= _n) break;
        if (_board[nr][nc] == player) { count++; }
        else { break; }
      }
      for (int i = 1; i < 5; i++) {
        final nr = r - dr * i; final nc = c - dc * i;
        if (nr < 0 || nr >= _n || nc < 0 || nc >= _n) break;
        if (_board[nr][nc] == player) { count++; }
        else { break; }
      }
      total += count * count;
    }
    return total;
  }

  void _aiMove() {
    if (_over) return;
    int bestScore = -1;
    final candidates = <(int,int)>[];
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_board[r][c] != 0) continue;
        final s = _scoreCell(r, c, 2) * 2 + _scoreCell(r, c, 1);
        if (s > bestScore) { bestScore = s; candidates.clear(); candidates.add((r,c)); }
        else if (s == bestScore) { candidates.add((r,c)); }
      }
    }
    if (candidates.isEmpty) return;
    final pick = candidates[Random().nextInt(min(candidates.length, 3))];
    setState(() {
      _board[pick.$1][pick.$2] = 2;
      if (_check5(pick.$1, pick.$2, 2)) { _endGame(2); return; }
      _playerTurn = true;
      _msg = 'Your turn (●)';
    });
  }

  void _endGame(int w) {
    _over = true;
    if (w == 1) {
      _wins++;
      if (_wins > _best) { _best = _wins; _saveBest(_best); }
      _msg = 'You win! 🎉';
    } else {
      _wins = 0;
      _msg = 'AI wins!';
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gomoku'),
        actions: [IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame))],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _scorebox('Wins', '$_wins', cs),
                _scorebox('Best', '$_best', cs),
              ],
            ),
          ),
          Text(_msg, style: TextStyle(fontSize: 14, color: cs.onSurface.withValues(alpha: 0.8))),
          const SizedBox(height: 4),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: LayoutBuilder(builder: (_, box) {
                    final cell = box.maxWidth / _n;
                    return GestureDetector(
                      onTapUp: (d) {
                        final c = (d.localPosition.dx / cell).floor().clamp(0, _n - 1);
                        final r = (d.localPosition.dy / cell).floor().clamp(0, _n - 1);
                        _place(r, c);
                      },
                      child: CustomPaint(
                        size: Size(box.maxWidth, box.maxWidth),
                        painter: _BoardPainter(_board, _n, cs),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),
          if (_over)
            Padding(
              padding: const EdgeInsets.all(12),
              child: ElevatedButton(onPressed: () => setState(_newGame), child: const Text('Play Again')),
            ),
          const SizedBox(height: 8),
        ],
      ),
        ),
    );
  }

  Widget _scorebox(String label, String val, ColorScheme cs) => Column(children: [
        Text(val, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: cs.primary)),
        Text(label, style: TextStyle(fontSize: 11, color: cs.onSurface.withValues(alpha: 0.6))),
      ]);
}

class _BoardPainter extends CustomPainter {
  final List<List<int>> board;
  final int n;
  final ColorScheme cs;
  _BoardPainter(this.board, this.n, this.cs);

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / n;
    final half = cell / 2;

    final linePaint = Paint()
      ..color = cs.outline.withValues(alpha: 0.5)
      ..strokeWidth = 0.8;

    for (int i = 0; i < n; i++) {
      final x = i * cell + half;
      final y = i * cell + half;
      canvas.drawLine(Offset(x, half), Offset(x, size.height - half), linePaint);
      canvas.drawLine(Offset(half, y), Offset(size.width - half, y), linePaint);
    }

    for (int r = 0; r < n; r++) {
      for (int c = 0; c < n; c++) {
        if (board[r][c] == 0) continue;
        final cx = c * cell + half;
        final cy = r * cell + half;
        final color = board[r][c] == 1 ? Colors.black : Colors.white;
        canvas.drawCircle(Offset(cx, cy), half * 0.85,
            Paint()..color = color);
        canvas.drawCircle(Offset(cx, cy), half * 0.85,
            Paint()..color = cs.outline ..style = PaintingStyle.stroke ..strokeWidth = 1);
      }
    }
  }

  @override
  bool shouldRepaint(_BoardPainter old) => true;
}
