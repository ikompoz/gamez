import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_86_wins';
  int _wins = 0;
  int _n = 6;

  late List<List<int>> _board; // 0=empty, 1=queen, 2=attacked (X)
  bool _won = false;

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
    _board = List.generate(_n, (_) => List.filled(_n, 0));
  }

  int _queenCount() {
    int count = 0;
    for (final row in _board) {
      for (final cell in row) {
        if (cell == 1) count++;
      }
    }
    return count;
  }

  bool _conflicts(int r, int c) {
    for (int i = 0; i < _n; i++) {
      if (i != c && _board[r][i] == 1) return true;
      if (i != r && _board[i][c] == 1) return true;
    }
    for (int dr = -_n; dr <= _n; dr++) {
      final nr = r + dr, nc = c + dr;
      if (dr != 0 && nr >= 0 && nr < _n && nc >= 0 && nc < _n && _board[nr][nc] == 1) return true;
      final nr2 = r + dr, nc2 = c - dr;
      if (dr != 0 && nr2 >= 0 && nr2 < _n && nc2 >= 0 && nc2 < _n && _board[nr2][nc2] == 1) return true;
    }
    return false;
  }

  void _onTap(int r, int c) {
    if (_won) return;
    setState(() {
      if (_board[r][c] == 1) {
        _board[r][c] = 0;
      } else {
        _board[r][c] = 1;
        _checkWin();
      }
    });
  }

  void _checkWin() {
    if (_queenCount() != _n) return;
    // Check no conflicts
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_board[r][c] == 1 && _conflicts(r, c)) return;
      }
    }
    _won = true;
    _wins++;
    _saveWins();
  }

  bool _isAttacked(int r, int c) {
    if (_board[r][c] == 1) return false;
    // Check if attacked by any queen
    for (int qr = 0; qr < _n; qr++) {
      for (int qc = 0; qc < _n; qc++) {
        if (_board[qr][qc] == 1) {
          if (qr == r || qc == c || (qr - r).abs() == (qc - c).abs()) return true;
        }
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('N-Queens ($_n×$_n)'),
        actions: [
          Center(
              child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Text('Wins: $_wins',
                      style: const TextStyle(fontSize: 16)))),
          PopupMenuButton<int>(
            icon: const Icon(Icons.tune),
            onSelected: (v) => setState(() {
              _n = v;
              _newGame();
            }),
            itemBuilder: (_) => [6, 7, 8]
                .map((v) => PopupMenuItem(value: v, child: Text('$v×$v')))
                .toList(),
          ),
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
              child: const Text('All queens placed safely! 🎉',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
            ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
                'Place $_n queens so none attack each other. Queens attack in rows, columns, and diagonals.',
                textAlign: TextAlign.center),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Text('Queens placed: ${_queenCount()} / $_n',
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
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: _n),
                    itemCount: _n * _n,
                    itemBuilder: (_, i) {
                      final r = i ~/ _n, c = i % _n;
                      final hasQueen = _board[r][c] == 1;
                      final attacked = !hasQueen && _isAttacked(r, c);
                      final isLight = (r + c) % 2 == 0;
                      Color bg;
                      if (hasQueen) {
                        bg = _conflicts(r, c) ? Colors.red[700]! : Colors.green[700]!;
                      } else if (attacked) {
                        bg = isLight ? Colors.red[200]! : Colors.red[300]!;
                      } else {
                        bg = isLight ? Colors.brown[200]! : Colors.brown[700]!;
                      }
                      return GestureDetector(
                        onTap: () => _onTap(r, c),
                        child: Container(
                          color: bg,
                          child: Center(
                            child: hasQueen
                                ? const Text('♛',
                                    style: TextStyle(
                                        fontSize: 28, color: Colors.white))
                                : attacked
                                    ? const Text('×',
                                        style: TextStyle(
                                            fontSize: 18,
                                            color: Colors.red,
                                            fontWeight: FontWeight.bold))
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
