import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Reversi (Othello): 8×8 board. Flip opponent discs by sandwiching them.
// Player = black (1), AI = white (2).

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _n = 8;
  late List<List<int>> _board;
  bool _playerTurn = true;
  bool _over = false;
  int _wins = 0, _best = 0;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _best = p.getInt('game_38_bestscore') ?? 0);
  }

  Future<void> _saveBest(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('game_38_bestscore', v);
  }

  void _newGame() {
    _board = List.generate(_n, (_) => List.filled(_n, 0));
    _board[3][3] = 2; _board[3][4] = 1;
    _board[4][3] = 1; _board[4][4] = 2;
    _playerTurn = true;
    _over = false;
  }

  static const _dirs = [(-1,-1),(-1,0),(-1,1),(0,-1),(0,1),(1,-1),(1,0),(1,1)];

  List<(int,int)> _flips(List<List<int>> b, int r, int c, int player) {
    if (b[r][c] != 0) return [];
    final opp = 3 - player;
    final result = <(int,int)>[];
    for (final (dr,dc) in _dirs) {
      final line = <(int,int)>[];
      int nr = r + dr, nc = c + dc;
      while (nr >= 0 && nr < _n && nc >= 0 && nc < _n && b[nr][nc] == opp) {
        line.add((nr,nc)); nr += dr; nc += dc;
      }
      if (line.isNotEmpty && nr >= 0 && nr < _n && nc >= 0 && nc < _n && b[nr][nc] == player) {
        result.addAll(line);
      }
    }
    return result;
  }

  List<(int,int)> _validMoves(List<List<int>> b, int player) {
    final moves = <(int,int)>[];
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_flips(b, r, c, player).isNotEmpty) moves.add((r,c));
      }
    }
    return moves;
  }

  void _place(int r, int c) {
    if (!_playerTurn || _over) return;
    final flips = _flips(_board, r, c, 1);
    if (flips.isEmpty) return;
    setState(() {
      _board[r][c] = 1;
      for (final (fr,fc) in flips) { _board[fr][fc] = 1; }
      _afterMove();
    });
  }

  void _afterMove() {
    final aiMoves = _validMoves(_board, 2);
    final playerMoves = _validMoves(_board, 1);
    if (aiMoves.isEmpty && playerMoves.isEmpty) {
      _endGame(); return;
    }
    if (aiMoves.isEmpty) { _playerTurn = true; return; }
    _playerTurn = false;
    Future.delayed(const Duration(milliseconds: 400), _aiMove);
  }

  void _aiMove() {
    if (_over) return;
    final moves = _validMoves(_board, 2);
    if (moves.isEmpty) { setState(() { _playerTurn = true; }); return; }
    // Prefer corners, then max flips
    const corners = [(0,0),(0,7),(7,0),(7,7)];
    (int,int)? best;
    int bestScore = -1;
    for (final m in moves) {
      if (corners.contains(m)) { best = m; break; }
      final s = _flips(_board, m.$1, m.$2, 2).length;
      if (s > bestScore) { bestScore = s; best = m; }
    }
    final pick = best ?? moves.first;
    setState(() {
      final flips = _flips(_board, pick.$1, pick.$2, 2);
      _board[pick.$1][pick.$2] = 2;
      for (final (fr,fc) in flips) { _board[fr][fc] = 2; }
      final pm = _validMoves(_board, 1);
      final am = _validMoves(_board, 2);
      if (pm.isEmpty && am.isEmpty) { _endGame(); return; }
      _playerTurn = pm.isNotEmpty;
      if (!_playerTurn) { Future.delayed(const Duration(milliseconds: 400), _aiMove); }
    });
  }

  void _endGame() {
    _over = true;
    int black = 0, white = 0;
    for (final row in _board) {
      for (final v in row) {
        if (v == 1) { black++; } else if (v == 2) { white++; }
      }
    }
    if (black > white) {
      _wins++;
      if (_wins > _best) { _best = _wins; _saveBest(_best); }
    } else {
      _wins = 0;
    }
  }

  int get _blackCount => _board.expand((r) => r).where((v) => v == 1).length;
  int get _whiteCount => _board.expand((r) => r).where((v) => v == 2).length;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final validMoves = _playerTurn && !_over ? _validMoves(_board, 1).toSet() : <(int,int)>{};
    final status = _over
        ? (_blackCount > _whiteCount ? 'You win! 🎉' : _blackCount < _whiteCount ? 'AI wins!' : 'Draw!')
        : (_playerTurn ? 'Your turn (●)' : 'AI thinking…');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reversi'),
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
                _scorebox('● Black', '$_blackCount', Colors.white70, cs),
                _scorebox('○ White', '$_whiteCount', cs.onSurface, cs),
                _scorebox('Wins', '$_wins', cs.primary, cs),
                _scorebox('Best', '$_best', cs.secondary, cs),
              ],
            ),
          ),
          Text(status, style: TextStyle(fontSize: 14, color: cs.onSurface.withValues(alpha: 0.8))),
          const SizedBox(height: 4),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF1B5E20),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(4),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: _n, crossAxisSpacing: 2, mainAxisSpacing: 2),
                      itemCount: _n * _n,
                      itemBuilder: (_, i) {
                        final r = i ~/ _n, c = i % _n;
                        final v = _board[r][c];
                        final isValid = validMoves.contains((r,c));
                        return GestureDetector(
                          onTap: () => _place(r, c),
                          child: Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFF2E7D32),
                              borderRadius: BorderRadius.circular(2),
                            ),
                            child: Center(
                              child: v == 0
                                  ? (isValid ? Container(
                                      width: 10, height: 10,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(alpha: 0.4),
                                        shape: BoxShape.circle,
                                      ),
                                    ) : null)
                                  : Container(
                                      margin: const EdgeInsets.all(3),
                                      decoration: BoxDecoration(
                                        color: v == 1 ? Colors.black : Colors.white,
                                        shape: BoxShape.circle,
                                        boxShadow: const [BoxShadow(blurRadius: 2, color: Colors.black38)],
                                      ),
                                    ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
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

  Widget _scorebox(String label, String val, Color color, ColorScheme cs) => Column(children: [
        Text(val, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
        Text(label, style: TextStyle(fontSize: 10, color: cs.onSurface.withValues(alpha: 0.6))),
      ]);
}
