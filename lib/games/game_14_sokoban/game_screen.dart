import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

enum _Cell { wall, floor, goal }

class _State {
  final List<List<_Cell>> grid;
  final int pr, pc;
  final List<List<int>> boxes;
  _State(this.grid, this.pr, this.pc, this.boxes);

  _State copy() => _State(
        List.generate(grid.length, (r) => List.from(grid[r])),
        pr,
        pc,
        boxes.map((b) => List<int>.from(b)).toList(),
      );
}

class _GameScreenState extends State<GameScreen> {
  static const List<String> _rawLevels = [
    '7,7,'
        'WWWWWWW,'
        'W.....W,'
        'W.B.B.W,'
        'W.P...W,'
        'W..G.GW,'
        'W.....W,'
        'WWWWWWW',
    '5,7,'
        'WWWWW,'
        'W.G.W,'
        'W.B.W,'
        'W.P.W,'
        'W.B.W,'
        'W.G.W,'
        'WWWWW',
    '6,6,'
        'WWWWWW,'
        'W....W,'
        'W.BG.W,'
        'W.GB.W,'
        'WP...W,'
        'WWWWWW',
    '7,7,'
        'WWWWWWW,'
        'W..P..W,'
        'W.....W,'
        'W.BBB.W,'
        'W.GGG.W,'
        'W.....W,'
        'WWWWWWW',
  ];

  int _levelIndex = 0;
  int _moves = 0;
  int _bestScore = 0;
  bool _won = false;

  late List<List<_Cell>> _grid;
  late int _pr, _pc;
  late List<List<int>> _boxes;
  late int _rows, _cols;
  final List<_State> _history = [];

  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _bestScore = prefs.getInt('game_14_bestscore') ?? 0);
  }

  Future<void> _saveBest(int score) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_14_bestscore', score);
  }

  void _newGame() {
    _history.clear();
    _won = false;
    _moves = 0;
    _parseLevel(_rawLevels[_levelIndex % _rawLevels.length]);
  }

  void _parseLevel(String raw) {
    final parts = raw.split(',');
    _cols = int.parse(parts[0]);
    _rows = int.parse(parts[1]);
    _grid = [];
    _boxes = [];
    int playerRow = 0, playerCol = 0;

    for (int r = 0; r < _rows; r++) {
      final rowStr = parts[2 + r];
      final rowCells = <_Cell>[];
      for (int c = 0; c < _cols; c++) {
        final ch = rowStr[c];
        if (ch == 'W') {
          rowCells.add(_Cell.wall);
        } else if (ch == 'G') {
          rowCells.add(_Cell.goal);
        } else {
          rowCells.add(_Cell.floor);
        }
        if (ch == 'P') {
          playerRow = r;
          playerCol = c;
        } else if (ch == 'B') {
          _boxes.add([r, c]);
        }
      }
      _grid.add(rowCells);
    }
    _pr = playerRow;
    _pc = playerCol;
  }

  bool _isBox(int r, int c) => _boxes.any((b) => b[0] == r && b[1] == c);
  int _boxIndex(int r, int c) => _boxes.indexWhere((b) => b[0] == r && b[1] == c);

  void _move(int dr, int dc) {
    if (_won) return;
    final nr = _pr + dr;
    final nc = _pc + dc;
    if (nr < 0 || nr >= _rows || nc < 0 || nc >= _cols) return;
    if (_grid[nr][nc] == _Cell.wall) return;

    if (_isBox(nr, nc)) {
      final br = nr + dr;
      final bc = nc + dc;
      if (br < 0 || br >= _rows || bc < 0 || bc >= _cols) return;
      if (_grid[br][bc] == _Cell.wall) return;
      if (_isBox(br, bc)) return;

      _history.add(_currentState());
      final idx = _boxIndex(nr, nc);
      setState(() {
        _boxes[idx] = [br, bc];
        _pr = nr;
        _pc = nc;
        _moves++;
        _checkWin();
      });
    } else {
      _history.add(_currentState());
      setState(() {
        _pr = nr;
        _pc = nc;
        _moves++;
      });
    }
  }

  _State _currentState() => _State(
        List.generate(_grid.length, (r) => List.from(_grid[r])),
        _pr,
        _pc,
        _boxes.map((b) => List<int>.from(b)).toList(),
      );

  void _undo() {
    if (_history.isEmpty || _won) return;
    final prev = _history.removeLast();
    setState(() {
      _grid = prev.grid;
      _pr = prev.pr;
      _pc = prev.pc;
      _boxes = prev.boxes;
      _moves = (_moves - 1).clamp(0, 99999);
    });
  }

  void _checkWin() {
    final allOnGoal = _boxes.every((b) => _grid[b[0]][b[1]] == _Cell.goal);
    if (!allOnGoal) return;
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
        title: const Text('Level Complete!'),
        content: Text(
          'Solved in $_moves moves!${_moves == _bestScore ? "\nNew Best!" : _bestScore > 0 ? "\nBest: $_bestScore" : ""}',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _levelIndex++;
                _newGame();
              });
            },
            child: const Text('Next Level'),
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

  void _handleKey(KeyEvent event) {
    if (event is! KeyDownEvent) return;
    switch (event.logicalKey) {
      case LogicalKeyboardKey.arrowUp:
      case LogicalKeyboardKey.keyW:
        _move(-1, 0);
      case LogicalKeyboardKey.arrowDown:
      case LogicalKeyboardKey.keyS:
        _move(1, 0);
      case LogicalKeyboardKey.arrowLeft:
      case LogicalKeyboardKey.keyA:
        _move(0, -1);
      case LogicalKeyboardKey.arrowRight:
      case LogicalKeyboardKey.keyD:
        _move(0, 1);
      case LogicalKeyboardKey.keyZ:
        _undo();
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeyboardListener(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: _handleKey,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Sokoban – Level ${_levelIndex % _rawLevels.length + 1}'),
          actions: [
            if (_bestScore > 0)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Center(
                  child: Text('Best: $_bestScore', style: const TextStyle(color: Colors.white)),
                ),
              ),
            IconButton(
              icon: const Icon(Icons.undo),
              tooltip: 'Undo (Z)',
              onPressed: _undo,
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
                  aspectRatio: _cols / _rows,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: _buildGrid(),
                  ),
                ),
              ),
            ),
            _buildDpad(),
            const SizedBox(height: 16),
          ],
        ),
          ),
      ),
    );
  }

  Widget _buildGrid() {
    return Column(
      children: List.generate(_rows, (r) => Expanded(
        child: Row(
          children: List.generate(_cols, (c) => Expanded(child: _buildCell(r, c))),
        ),
      )),
    );
  }

  Widget _buildCell(int r, int c) {
    final cell = _grid[r][c];
    final isPlayer = r == _pr && c == _pc;
    final hasBox = _isBox(r, c);
    final isBoxOnGoal = hasBox && cell == _Cell.goal;

    Color bg;
    String content = '';
    double fontSize = 14;

    if (cell == _Cell.wall) {
      bg = const Color(0xFF37474F);
    } else if (cell == _Cell.goal) {
      bg = const Color(0xFF3E3E28);
    } else {
      bg = const Color(0xFF2E2E2E);
    }

    if (isPlayer) {
      content = '🧍';
      fontSize = 16;
    } else if (isBoxOnGoal) {
      content = '📦';
      bg = const Color(0xFF2E7D32);
    } else if (hasBox) {
      content = '📦';
      bg = const Color(0xFF5D4037);
    } else if (cell == _Cell.goal) {
      content = '·';
      fontSize = 20;
    }

    return Container(
      decoration: BoxDecoration(
        color: bg,
        border: Border.all(color: Colors.black26, width: 0.5),
      ),
      child: Center(
        child: content.isNotEmpty
            ? Text(content, style: TextStyle(fontSize: fontSize))
            : null,
      ),
    );
  }

  Widget _buildDpad() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _dpadButton(Icons.arrow_upward, () => _move(-1, 0)),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _dpadButton(Icons.arrow_back, () => _move(0, -1)),
              const SizedBox(width: 48),
              _dpadButton(Icons.arrow_forward, () => _move(0, 1)),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _dpadButton(Icons.arrow_downward, () => _move(1, 0)),
            ],
          ),
          const SizedBox(height: 8),
          TextButton.icon(
            onPressed: _undo,
            icon: const Icon(Icons.undo),
            label: const Text('Undo'),
          ),
        ],
      ),
    );
  }

  Widget _dpadButton(IconData icon, VoidCallback onTap) {
    return SizedBox(
      width: 56,
      height: 56,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: const CircleBorder(),
          backgroundColor: Colors.white12,
        ),
        child: Icon(icon, color: Colors.white70),
      ),
    );
  }
}
