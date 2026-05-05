import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_87_wins';
  static const _n = 6;
  int _wins = 0;

  // -1 = unvisited, 0+ = move order
  late List<List<int>> _board;
  int _knightR = 0, _knightC = 0;
  int _moveCount = 0;
  bool _won = false;
  bool _stuck = false;

  static const _knightMoves = [
    [-2, -1], [-2, 1], [-1, -2], [-1, 2],
    [1, -2], [1, 2], [2, -1], [2, 1],
  ];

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
    _moveCount = 0;
    _knightR = 0;
    _knightC = 0;
    _board = List.generate(_n, (_) => List.filled(_n, -1));
    _board[0][0] = 0;
  }

  bool _isValidMove(int r, int c) {
    return r >= 0 && r < _n && c >= 0 && c < _n && _board[r][c] == -1;
  }

  List<List<int>> _validMoves(int r, int c) {
    final moves = <List<int>>[];
    for (final m in _knightMoves) {
      final nr = r + m[0], nc = c + m[1];
      if (_isValidMove(nr, nc)) moves.add([nr, nc]);
    }
    return moves;
  }

  bool _canReach(int r, int c) {
    for (final m in _knightMoves) {
      final pr = r + m[0], pc = c + m[1];
      if (pr == _knightR && pc == _knightC) return true;
    }
    return false;
  }

  void _onTap(int r, int c) {
    if (_won || _stuck) return;
    if (!_canReach(r, c) || _board[r][c] != -1) return;
    setState(() {
      _moveCount++;
      _knightR = r;
      _knightC = c;
      _board[r][c] = _moveCount;
      if (_moveCount == _n * _n - 1) {
        _won = true;
        _wins++;
        _saveWins();
      } else if (_validMoves(r, c).isEmpty) {
        _stuck = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Knight's Tour"),
        actions: [
          Center(
              child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Text('Wins: $_wins',
                      style: const TextStyle(fontSize: 16)))),
          IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () => setState(_newGame)),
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
              child: const Text('Tour complete! 🎉',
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
              child: const Text('No more moves! Tap refresh to try again.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 16)),
            ),
          const Padding(
            padding: EdgeInsets.all(8),
            child: Text(
                'Move the knight (♞) to every square exactly once. Tap a reachable square.',
                textAlign: TextAlign.center),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Text('Moves: $_moveCount / ${_n * _n - 1}',
                style: const TextStyle(fontSize: 14, color: Colors.white70)),
          ),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: _n),
                    itemCount: _n * _n,
                    itemBuilder: (_, i) {
                      final r = i ~/ _n, c = i % _n;
                      final isKnight = r == _knightR && c == _knightC;
                      final visited = _board[r][c] >= 0;
                      final reachable = !visited &&
                          !isKnight &&
                          _canReach(r, c) &&
                          _board[r][c] == -1;
                      final isLight = (r + c) % 2 == 0;

                      Color bg;
                      if (isKnight) {
                        bg = Colors.amber[700]!;
                      } else if (visited) {
                        bg = isLight ? Colors.blueGrey[300]! : Colors.blueGrey[600]!;
                      } else if (reachable) {
                        bg = isLight ? Colors.green[300]! : Colors.green[600]!;
                      } else {
                        bg = isLight ? Colors.brown[200]! : Colors.brown[700]!;
                      }

                      return GestureDetector(
                        onTap: () => _onTap(r, c),
                        child: Container(
                          color: bg,
                          child: Center(
                            child: isKnight
                                ? const Text('♞',
                                    style: TextStyle(fontSize: 26, color: Colors.black))
                                : visited
                                    ? Text('${_board[r][c]}',
                                        style: const TextStyle(
                                            fontSize: 14,
                                            color: Colors.white70))
                                    : reachable
                                        ? const Text('·',
                                            style: TextStyle(
                                                fontSize: 24,
                                                color: Colors.white))
                                        : null,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
        ),
    );
  }
}
