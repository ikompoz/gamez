import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const int _gridSize = 6;

  static const List<Color> _dotColors = [
    Color(0xFFE53935),
    Color(0xFF1E88E5),
    Color(0xFF43A047),
    Color(0xFFFDD835),
    Color(0xFF8E24AA),
  ];

  static const List<List<List<int>>> _puzzles = [
    [
      [0, 0], [0, 5],
      [1, 0], [3, 4],
      [2, 1], [5, 4],
      [3, 0], [5, 2],
      [0, 2], [4, 5],
    ],
    [
      [0, 0], [5, 5],
      [0, 3], [3, 0],
      [1, 1], [4, 4],
      [0, 5], [5, 0],
      [2, 2], [3, 3],
    ],
    [
      [0, 1], [5, 4],
      [0, 4], [5, 1],
      [1, 2], [4, 3],
      [2, 0], [2, 5],
      [3, 1], [3, 4],
    ],
    [
      [0, 0], [4, 3],
      [0, 2], [2, 5],
      [1, 0], [5, 3],
      [3, 0], [3, 5],
      [0, 4], [5, 1],
    ],
  ];

  int _puzzleIndex = 0;
  int _moves = 0;
  int _bestScore = 0;
  bool _won = false;

  late List<List<int?>> _cellColor;
  late List<List<List<int>>> _paths;
  late List<List<int>> _endpoints;

  int? _activeDot;
  List<List<int>> _activePath = [];

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _bestScore = prefs.getInt('game_13_bestscore') ?? 0);
  }

  Future<void> _saveBest(int score) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_13_bestscore', score);
  }

  void _newGame() {
    _won = false;
    _moves = 0;
    _activeDot = null;
    _activePath = [];
    _cellColor = List.generate(_gridSize, (_) => List.filled(_gridSize, null));
    _paths = List.generate(_dotColors.length, (_) => []);
    _endpoints = [];

    final puzzle = _puzzles[_puzzleIndex % _puzzles.length];
    for (int i = 0; i < _dotColors.length; i++) {
      final start = puzzle[i * 2];
      final end = puzzle[i * 2 + 1];
      _endpoints.add(start);
      _endpoints.add(end);
      _cellColor[start[0]][start[1]] = i;
      _cellColor[end[0]][end[1]] = i;
    }
  }

  int? _dotColorAt(int r, int c) {
    final puzzle = _puzzles[_puzzleIndex % _puzzles.length];
    for (int i = 0; i < _dotColors.length; i++) {
      final start = puzzle[i * 2];
      final end = puzzle[i * 2 + 1];
      if ((start[0] == r && start[1] == c) || (end[0] == r && end[1] == c)) return i;
    }
    return null;
  }

  bool _adjacent(List<int> a, List<int> b) {
    return (a[0] == b[0] && (a[1] - b[1]).abs() == 1) ||
        (a[1] == b[1] && (a[0] - b[0]).abs() == 1);
  }

  void _onCellTap(int r, int c) {
    if (_won) return;
    setState(() {
      final tappedColor = _dotColorAt(r, c);

      if (_activeDot == null) {
        if (tappedColor != null) {
          _startPath(tappedColor, r, c);
        }
        return;
      }

      final activeColor = _activeDot!;
      final lastCell = _activePath.last;

      if (r == lastCell[0] && c == lastCell[1]) {
        _cancelPath();
        return;
      }

      if (!_adjacent(lastCell, [r, c])) {
        if (tappedColor != null) {
          _startPath(tappedColor, r, c);
        }
        return;
      }

      final existingPathIdx = _activePath.indexWhere((cell) => cell[0] == r && cell[1] == c);
      if (existingPathIdx != -1) {
        _activePath = _activePath.sublist(0, existingPathIdx + 1);
        _rebuildCellColors();
        return;
      }

      if (_cellColor[r][c] != null && _cellColor[r][c] != activeColor) {
        if (_dotColorAt(r, c) != activeColor) {
          return;
        }
      }

      if (_cellColor[r][c] != null && _cellColor[r][c] != activeColor) {
        return;
      }

      _activePath.add([r, c]);
      _cellColor[r][c] = activeColor;

      if (tappedColor == activeColor && !(r == _activePath[0][0] && c == _activePath[0][1])) {
        _commitPath();
      }
    });
  }

  void _startPath(int colorIdx, int r, int c) {
    for (int row = 0; row < _gridSize; row++) {
      for (int col = 0; col < _gridSize; col++) {
        if (_cellColor[row][col] == colorIdx && _dotColorAt(row, col) == null) {
          _cellColor[row][col] = null;
        }
      }
    }
    _paths[colorIdx] = [];
    _activeDot = colorIdx;
    _activePath = [[r, c]];
    _cellColor[r][c] = colorIdx;
  }

  void _cancelPath() {
    if (_activeDot == null) return;
    final colorIdx = _activeDot!;
    for (final cell in _activePath) {
      if (_dotColorAt(cell[0], cell[1]) == null) {
        _cellColor[cell[0]][cell[1]] = null;
      }
    }
    _paths[colorIdx] = [];
    _activeDot = null;
    _activePath = [];
  }

  void _commitPath() {
    if (_activeDot == null) return;
    _paths[_activeDot!] = List.from(_activePath);
    _moves++;
    _activeDot = null;
    _activePath = [];
    _checkWin();
  }

  void _rebuildCellColors() {
    for (int row = 0; row < _gridSize; row++) {
      for (int col = 0; col < _gridSize; col++) {
        if (_dotColorAt(row, col) != null) continue;
        _cellColor[row][col] = null;
      }
    }
    for (int i = 0; i < _dotColors.length; i++) {
      for (final cell in _paths[i]) {
        if (_dotColorAt(cell[0], cell[1]) == null) {
          _cellColor[cell[0]][cell[1]] = i;
        }
      }
    }
    for (final cell in _activePath) {
      _cellColor[cell[0]][cell[1]] = _activeDot;
    }
  }

  void _checkWin() {
    for (int i = 0; i < _dotColors.length; i++) {
      if (_paths[i].length < 2) return;
    }
    for (int r = 0; r < _gridSize; r++) {
      for (int c = 0; c < _gridSize; c++) {
        if (_cellColor[r][c] == null) return;
      }
    }
    _won = true;
    if (_bestScore == 0 || _moves < _bestScore) {
      _bestScore = _moves;
      _saveBest(_moves);
    }
    Future.delayed(const Duration(milliseconds: 300), _showWinDialog);
  }

  void _showWinDialog() {
    if (!mounted) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Solved!'),
        content: Text(
          'Completed in $_moves moves!${_moves == _bestScore ? "\nNew Best!" : _bestScore > 0 ? "\nBest: $_bestScore" : ""}',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _puzzleIndex++;
                _newGame();
              });
            },
            child: const Text('Next Puzzle'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(_newGame);
            },
            child: const Text('Replay'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flow Free – Puzzle ${_puzzleIndex % _puzzles.length + 1}'),
        actions: [
          if (_bestScore > 0)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Center(
                child: Text('Best: $_bestScore', style: const TextStyle(color: Colors.white)),
              ),
            ),
          IconButton(
            icon: const Icon(Icons.skip_next),
            tooltip: 'Next puzzle',
            onPressed: () => setState(() { _puzzleIndex++; _newGame(); }),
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
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              _won ? 'Solved in $_moves moves!' : 'Moves: $_moves',
              style: TextStyle(
                fontSize: 16,
                color: _won ? Colors.greenAccent : Colors.white70,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: _buildGrid(),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              'Tap a dot to start, tap adjacent cells to extend path.\nFill all cells to win.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ),
        ],
      ),
        ),
    );
  }

  Widget _buildGrid() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        children: List.generate(_gridSize, (r) => Expanded(
          child: Row(
            children: List.generate(_gridSize, (c) {
              return Expanded(child: _buildCell(r, c));
            }),
          ),
        )),
      ),
    );
  }

  Widget _buildCell(int r, int c) {
    final colorIdx = _cellColor[r][c];
    final dotColor = _dotColorAt(r, c);
    final isDot = dotColor != null;
    final isActive = _activeDot != null &&
        _activePath.isNotEmpty &&
        _activePath.last[0] == r &&
        _activePath.last[1] == c;

    Color bgColor;
    if (colorIdx != null) {
      bgColor = _dotColors[colorIdx].withAlpha(isDot ? 255 : 120);
    } else {
      bgColor = const Color(0xFF1A1A2E);
    }

    return GestureDetector(
      onTap: () => _onCellTap(r, c),
      child: Container(
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: isActive ? Colors.white : Colors.white12,
            width: isActive ? 2 : 1,
          ),
        ),
        child: isDot
            ? Center(
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  margin: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: _dotColors[dotColor],
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: _dotColors[dotColor].withAlpha(180),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
              )
            : null,
      ),
    );
  }
}
