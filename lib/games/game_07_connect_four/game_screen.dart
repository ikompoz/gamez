import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const int _rows = 6;
  static const int _cols = 7;

  // 0=empty, 1=player, 2=AI
  late List<List<int>> _board;
  bool _playerTurn = true;
  String? _winner; // 'Player', 'AI', or 'Draw'
  bool _vsAI = true;
  int _playerWins = 0;
  int _aiWins = 0;

  @override
  void initState() {
    super.initState();
    _newGame();
    _loadBest();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _playerWins = prefs.getInt('game_07_bestscore') ?? 0;
    });
  }

  Future<void> _saveWin() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_07_bestscore', _playerWins);
  }

  void _newGame() {
    _board = List.generate(_rows, (_) => List.filled(_cols, 0));
    _playerTurn = true;
    _winner = null;
  }

  void _dropDisc(int col) {
    if (_winner != null) return;
    if (!_playerTurn && _vsAI) return;
    final row = _lowestEmpty(col);
    if (row == -1) return;
    setState(() {
      _board[row][col] = _playerTurn ? 1 : 2;
      final won = _checkWin(row, col, _board[row][col]);
      if (won) {
        _winner = _playerTurn ? 'Player' : (_vsAI ? 'AI' : 'Player 2');
        if (_playerTurn) {
          _playerWins++;
          _saveWin();
        } else if (_vsAI) {
          _aiWins++;
        }
      } else if (_isFull()) {
        _winner = 'Draw';
      } else {
        _playerTurn = !_playerTurn;
      }
    });
    if (_winner == null && _vsAI && !_playerTurn) {
      Future.delayed(const Duration(milliseconds: 400), _aiMove);
    }
  }

  int _lowestEmpty(int col) {
    for (int r = _rows - 1; r >= 0; r--) {
      if (_board[r][col] == 0) return r;
    }
    return -1;
  }

  bool _isFull() {
    for (int c = 0; c < _cols; c++) {
      if (_board[0][c] == 0) return false;
    }
    return true;
  }

  bool _checkWin(int row, int col, int player) {
    const dirs = [
      [0, 1], [1, 0], [1, 1], [1, -1]
    ];
    for (final d in dirs) {
      int count = 1;
      for (int sign = -1; sign <= 1; sign += 2) {
        int r = row + d[0] * sign;
        int c = col + d[1] * sign;
        while (r >= 0 && r < _rows && c >= 0 && c < _cols && _board[r][c] == player) {
          count++;
          r += d[0] * sign;
          c += d[1] * sign;
        }
      }
      if (count >= 4) return true;
    }
    return false;
  }

  void _aiMove() {
    if (_winner != null) return;
    // Try to win, then block, then center, then random
    final col = _pickAICol();
    final row = _lowestEmpty(col);
    if (row == -1) return;
    setState(() {
      _board[row][col] = 2;
      final won = _checkWin(row, col, 2);
      if (won) {
        _winner = 'AI';
        _aiWins++;
      } else if (_isFull()) {
        _winner = 'Draw';
      } else {
        _playerTurn = true;
      }
    });
  }

  int _pickAICol() {
    // Win
    for (int c = 0; c < _cols; c++) {
      final r = _lowestEmpty(c);
      if (r == -1) continue;
      _board[r][c] = 2;
      if (_checkWin(r, c, 2)) { _board[r][c] = 0; return c; }
      _board[r][c] = 0;
    }
    // Block
    for (int c = 0; c < _cols; c++) {
      final r = _lowestEmpty(c);
      if (r == -1) continue;
      _board[r][c] = 1;
      if (_checkWin(r, c, 1)) { _board[r][c] = 0; return c; }
      _board[r][c] = 0;
    }
    // Center preferred
    const preferred = [3, 2, 4, 1, 5, 0, 6];
    for (final c in preferred) {
      if (_lowestEmpty(c) != -1) return c;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Connect Four'),
        actions: [
          TextButton(
            onPressed: () => setState(() { _vsAI = !_vsAI; _newGame(); }),
            child: Text(_vsAI ? 'vs AI' : '2P', style: const TextStyle(color: Colors.white)),
          ),
          IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame)),
        ],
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
                _ScoreChip(label: 'You', value: _playerWins, color: const Color(0xFFFFCC02)),
                if (_vsAI) _ScoreChip(label: 'AI', value: _aiWins, color: const Color(0xFFEF233C)),
              ],
            ),
          ),
          if (_winner != null)
            Container(
              color: Colors.green.shade100,
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Center(
                child: Text(
                  _winner == 'Draw' ? 'Draw!' : '$_winner wins!',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(
                _playerTurn ? "Your turn (Yellow)" : (_vsAI ? "AI thinking…" : "Player 2's turn (Red)"),
                style: const TextStyle(fontSize: 16),
              ),
            ),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: _cols / _rows,
                child: Container(
                  margin: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1565C0),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: List.generate(_rows, (r) => Expanded(
                      child: Row(
                        children: List.generate(_cols, (c) => Expanded(
                          child: GestureDetector(
                            onTap: () => _dropDisc(c),
                            child: Padding(
                              padding: const EdgeInsets.all(4),
                              child: _CellPainter(value: _board[r][c]),
                            ),
                          ),
                        )),
                      ),
                    )),
                  ),
                ),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(_cols, (c) => Expanded(
              child: IconButton(
                icon: const Icon(Icons.arrow_drop_down),
                onPressed: _winner == null ? () => _dropDisc(c) : null,
              ),
            )),
          ),
          const SizedBox(height: 8),
        ],
      ),
        ),
    );
  }
}

class _CellPainter extends StatelessWidget {
  final int value;
  const _CellPainter({required this.value});

  @override
  Widget build(BuildContext context) {
    final color = value == 0
        ? Colors.grey.shade900
        : value == 1
            ? const Color(0xFFFFCC02)
            : const Color(0xFFEF233C);
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          boxShadow: value != 0 ? [BoxShadow(color: color.withAlpha(120), blurRadius: 4)] : null,
        ),
      ),
    );
  }
}

class _ScoreChip extends StatelessWidget {
  final String label;
  final int value;
  final Color color;
  const _ScoreChip({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: CircleAvatar(backgroundColor: color, radius: 8),
      label: Text('$label: $value', style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}
