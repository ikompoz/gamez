import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Tic-Tac-Toe: classic 3×3, player vs AI (minimax).

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  // 0=empty, 1=X(player), 2=O(AI)
  late List<int> _board;
  bool _playerTurn = true;
  bool _over = false;
  String _msg = '';
  int _wins = 0, _losses = 0, _draws = 0;
  int _best = 0;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _best = p.getInt('game_36_bestscore') ?? 0);
  }

  Future<void> _saveBest(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('game_36_bestscore', v);
  }

  void _newGame() {
    _board = List.filled(9, 0);
    _playerTurn = true;
    _over = false;
    _msg = 'Your turn (X)';
  }

  int? _checkWinner(List<int> b) {
    const lines = [[0,1,2],[3,4,5],[6,7,8],[0,3,6],[1,4,7],[2,5,8],[0,4,8],[2,4,6]];
    for (final l in lines) {
      if (b[l[0]] != 0 && b[l[0]] == b[l[1]] && b[l[1]] == b[l[2]]) return b[l[0]];
    }
    return null;
  }

  bool _isFull(List<int> b) => b.every((v) => v != 0);

  void _tap(int idx) {
    if (!_playerTurn || _over || _board[idx] != 0) return;
    setState(() {
      _board[idx] = 1;
      final w = _checkWinner(_board);
      if (w != null || _isFull(_board)) {
        _endGame(w);
        return;
      }
      _playerTurn = false;
      _msg = 'AI thinking…';
    });
    Future.delayed(const Duration(milliseconds: 300), _aiMove);
  }

  void _aiMove() {
    if (_over) return;
    final best = _minimax(_board, false);
    setState(() {
      _board[best.move] = 2;
      final w = _checkWinner(_board);
      if (w != null || _isFull(_board)) {
        _endGame(w);
        return;
      }
      _playerTurn = true;
      _msg = 'Your turn (X)';
    });
  }

  void _endGame(int? w) {
    _over = true;
    if (w == 1) {
      _wins++;
      if (_wins > _best) { _best = _wins; _saveBest(_best); }
      _msg = 'You win! 🎉';
    } else if (w == 2) {
      _losses++;
      _wins = 0;
      _msg = 'AI wins!';
    } else {
      _draws++;
      _msg = 'Draw!';
    }
  }

  ({int score, int move}) _minimax(List<int> b, bool isMax) {
    final w = _checkWinner(b);
    if (w == 2) return (score: 10, move: -1);
    if (w == 1) return (score: -10, move: -1);
    if (_isFull(b)) return (score: 0, move: -1);
    int bestScore = isMax ? -999 : 999;
    int bestMove = -1;
    for (int i = 0; i < 9; i++) {
      if (b[i] != 0) continue;
      final nb = List<int>.from(b)..[i] = isMax ? 2 : 1;
      final res = _minimax(nb, !isMax);
      if (isMax ? res.score > bestScore : res.score < bestScore) {
        bestScore = res.score;
        bestMove = i;
      }
    }
    return (score: bestScore, move: bestMove);
  }

  List<int>? _winLine() {
    const lines = [[0,1,2],[3,4,5],[6,7,8],[0,3,6],[1,4,7],[2,5,8],[0,4,8],[2,4,6]];
    for (final l in lines) {
      if (_board[l[0]] != 0 && _board[l[0]] == _board[l[1]] && _board[l[1]] == _board[l[2]]) return l;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final winLine = _winLine();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tic-Tac-Toe'),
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
                _scorebox('Wins', '$_wins', cs.primary, cs),
                _scorebox('Draws', '$_draws', cs.secondary, cs),
                _scorebox('Losses', '$_losses', cs.error, cs),
                _scorebox('Best', '$_best', cs.tertiary, cs),
              ],
            ),
          ),
          Text(_msg, style: TextStyle(fontSize: 16, color: cs.onSurface.withValues(alpha: 0.8))),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 48),
            child: AspectRatio(
              aspectRatio: 1,
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3, crossAxisSpacing: 6, mainAxisSpacing: 6),
                itemCount: 9,
                itemBuilder: (_, i) {
                  final highlight = winLine != null && winLine.contains(i);
                  return GestureDetector(
                    onTap: () => _tap(i),
                    child: Container(
                      decoration: BoxDecoration(
                        color: highlight
                            ? cs.primary.withValues(alpha: 0.3)
                            : cs.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          _board[i] == 1 ? 'X' : _board[i] == 2 ? 'O' : '',
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: _board[i] == 1 ? cs.primary : cs.error,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const Spacer(),
          if (_over)
            Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(onPressed: () => setState(_newGame), child: const Text('Play Again')),
            ),
          const SizedBox(height: 16),
        ],
      ),
        ),
    );
  }

  Widget _scorebox(String label, String val, Color color, ColorScheme cs) => Column(children: [
        Text(val, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        Text(label, style: TextStyle(fontSize: 11, color: cs.onSurface.withValues(alpha: 0.6))),
      ]);
}
