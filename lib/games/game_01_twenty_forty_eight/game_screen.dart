import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const int _size = 4;
  late List<List<int>> _board;
  int _score = 0;
  int _best = 0;
  bool _won = false;
  bool _over = false;
  final _random = Random();

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _best = prefs.getInt('game_01_bestscore') ?? 0);
  }

  Future<void> _saveBest() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_01_bestscore', _best);
  }

  void _newGame() {
    _board = List.generate(_size, (_) => List.filled(_size, 0));
    _score = 0;
    _won = false;
    _over = false;
    _addTile();
    _addTile();
  }

  void _addTile() {
    final empty = <(int, int)>[];
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (_board[r][c] == 0) empty.add((r, c));
      }
    }
    if (empty.isEmpty) return;
    final (r, c) = empty[_random.nextInt(empty.length)];
    _board[r][c] = _random.nextInt(10) < 9 ? 2 : 4;
  }

  List<int> _mergeLine(List<int> line) {
    final nonZero = line.where((v) => v != 0).toList();
    final merged = <int>[];
    var i = 0;
    while (i < nonZero.length) {
      if (i + 1 < nonZero.length && nonZero[i] == nonZero[i + 1]) {
        final val = nonZero[i] * 2;
        merged.add(val);
        _score += val;
        if (val == 2048) _won = true;
        i += 2;
      } else {
        merged.add(nonZero[i]);
        i++;
      }
    }
    while (merged.length < _size) {
      merged.add(0);
    }
    return merged;
  }

  bool _move(int dr, int dc) {
    final prev = _board.map((r) => List<int>.from(r)).toList();
    if (dr == 0) {
      for (var r = 0; r < _size; r++) {
        var line = List.generate(_size, (c) => _board[r][c]);
        if (dc == 1) line = line.reversed.toList();
        line = _mergeLine(line);
        if (dc == 1) line = line.reversed.toList();
        for (var c = 0; c < _size; c++) { _board[r][c] = line[c]; }
      }
    } else {
      for (var c = 0; c < _size; c++) {
        var line = List.generate(_size, (r) => _board[r][c]);
        if (dr == 1) line = line.reversed.toList();
        line = _mergeLine(line);
        if (dr == 1) line = line.reversed.toList();
        for (var r = 0; r < _size; r++) { _board[r][c] = line[r]; }
      }
    }
    final changed = !_boardsEqual(prev, _board);
    if (changed) {
      _addTile();
      if (_score > _best) { _best = _score; _saveBest(); }
      _over = !_hasMovesLeft();
    }
    return changed;
  }

  bool _boardsEqual(List<List<int>> a, List<List<int>> b) {
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (a[r][c] != b[r][c]) return false;
      }
    }
    return true;
  }

  bool _hasMovesLeft() {
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (_board[r][c] == 0) return true;
        if (c + 1 < _size && _board[r][c] == _board[r][c + 1]) return true;
        if (r + 1 < _size && _board[r][c] == _board[r + 1][c]) return true;
      }
    }
    return false;
  }

  void _handleSwipe(DragEndDetails d) {
    final dx = d.velocity.pixelsPerSecond.dx;
    final dy = d.velocity.pixelsPerSecond.dy;
    if (dx.abs() > dy.abs()) {
      setState(() => _move(0, dx > 0 ? 1 : -1));
    } else {
      setState(() => _move(dy > 0 ? 1 : -1, 0));
    }
  }

  void _handleKey(KeyEvent e) {
    if (e is! KeyDownEvent) return;
    int dr = 0, dc = 0;
    if (e.logicalKey == LogicalKeyboardKey.arrowUp) dr = -1;
    if (e.logicalKey == LogicalKeyboardKey.arrowDown) dr = 1;
    if (e.logicalKey == LogicalKeyboardKey.arrowLeft) dc = -1;
    if (e.logicalKey == LogicalKeyboardKey.arrowRight) dc = 1;
    if (dr != 0 || dc != 0) setState(() => _move(dr, dc));
  }

  Color _tileColor(int value) {
    const colors = {
      0: Color(0xFF3C3A32),
      2: Color(0xFFEEE4DA),
      4: Color(0xFFEDE0C8),
      8: Color(0xFFF2B179),
      16: Color(0xFFF59563),
      32: Color(0xFFF67C5F),
      64: Color(0xFFF65E3B),
      128: Color(0xFFEDCF72),
      256: Color(0xFFEDCC61),
      512: Color(0xFFEDC850),
      1024: Color(0xFFEDC53F),
      2048: Color(0xFFEDC22E),
    };
    return colors[value] ?? const Color(0xFF3C3A32);
  }

  Color _textColor(int value) =>
      value <= 4 ? const Color(0xFF776E65) : const Color(0xFFF9F6F2);

  @override
  Widget build(BuildContext context) {
    return KeyboardListener(
      focusNode: FocusNode()..requestFocus(),
      onKeyEvent: _handleKey,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('2048'),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () => setState(_newGame),
            ),
          ],
        ),
        body: SafeArea(
          bottom: true,
          top: false,
          child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _ScoreBox(label: 'SCORE', value: _score),
                  _ScoreBox(label: 'BEST', value: _best),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: GestureDetector(
                    onHorizontalDragEnd: _handleSwipe,
                    onVerticalDragEnd: _handleSwipe,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFBBADA0),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.all(8),
                        child: GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: _size,
                            crossAxisSpacing: 8,
                            mainAxisSpacing: 8,
                          ),
                          itemCount: _size * _size,
                          itemBuilder: (_, i) {
                            final val = _board[i ~/ _size][i % _size];
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 80),
                              decoration: BoxDecoration(
                                color: _tileColor(val),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: val == 0
                                    ? null
                                    : FittedBox(
                                        child: Text(
                                          '$val',
                                          style: TextStyle(
                                            color: _textColor(val),
                                            fontWeight: FontWeight.bold,
                                            fontSize: 28,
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
            ),
            if (_won || _over)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      _won ? 'You reached 2048!' : 'Game Over',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () => setState(_newGame),
                      child: const Text('New Game'),
                    ),
                  ],
                ),
              ),
          ],
        ),
          ),
      ),
    );
  }
}

class _ScoreBox extends StatelessWidget {
  final String label;
  final int value;

  const _ScoreBox({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFBBADA0),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(label,
              style: const TextStyle(
                  color: Color(0xFFEEE4DA),
                  fontSize: 12,
                  fontWeight: FontWeight.bold)),
          Text('$value',
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
