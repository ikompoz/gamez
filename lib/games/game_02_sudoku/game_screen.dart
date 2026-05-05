import 'dart:math';
import 'package:flutter/material.dart';

enum Difficulty { easy, medium, hard }

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const int _n = 9;
  late List<List<int>> _solution;
  late List<List<int>> _board;
  late List<List<bool>> _given;
  int _selected = -1;
  bool _solved = false;
  Difficulty _difficulty = Difficulty.easy;
  final _random = Random();

  @override
  void initState() {
    super.initState();
    _newGame();
  }

  void _newGame() {
    _solution = _generateSolved();
    _board = List.generate(_n, (r) => List<int>.from(_solution[r]));
    _given = List.generate(_n, (_) => List.filled(_n, true));
    _selected = -1;
    _solved = false;
    final toRemove = switch (_difficulty) {
      Difficulty.easy => 36,
      Difficulty.medium => 46,
      Difficulty.hard => 54,
    };
    _removeClues(toRemove);
  }

  List<List<int>> _generateSolved() {
    final board = List.generate(_n, (_) => List.filled(_n, 0));
    _fillBoard(board);
    return board;
  }

  bool _fillBoard(List<List<int>> board) {
    for (var r = 0; r < _n; r++) {
      for (var c = 0; c < _n; c++) {
        if (board[r][c] != 0) continue;
        final nums = List.generate(_n, (i) => i + 1)..shuffle(_random);
        for (final n in nums) {
          if (_isValid(board, r, c, n)) {
            board[r][c] = n;
            if (_fillBoard(board)) return true;
            board[r][c] = 0;
          }
        }
        return false;
      }
    }
    return true;
  }

  bool _isValid(List<List<int>> board, int row, int col, int num) {
    for (var i = 0; i < _n; i++) {
      if (board[row][i] == num || board[i][col] == num) return false;
    }
    final br = (row ~/ 3) * 3, bc = (col ~/ 3) * 3;
    for (var r = br; r < br + 3; r++) {
      for (var c = bc; c < bc + 3; c++) {
        if (board[r][c] == num) return false;
      }
    }
    return true;
  }

  void _removeClues(int count) {
    final cells = List.generate(_n * _n, (i) => i)..shuffle(_random);
    var removed = 0;
    for (final idx in cells) {
      if (removed >= count) break;
      final r = idx ~/ _n, c = idx % _n;
      _board[r][c] = 0;
      _given[r][c] = false;
      removed++;
    }
  }

  bool _hasConflict(int row, int col) {
    final val = _board[row][col];
    if (val == 0) return false;
    for (var i = 0; i < _n; i++) {
      if (i != col && _board[row][i] == val) return true;
      if (i != row && _board[i][col] == val) return true;
    }
    final br = (row ~/ 3) * 3, bc = (col ~/ 3) * 3;
    for (var r = br; r < br + 3; r++) {
      for (var c = bc; c < bc + 3; c++) {
        if ((r != row || c != col) && _board[r][c] == val) return true;
      }
    }
    return false;
  }

  void _checkSolved() {
    for (var r = 0; r < _n; r++) {
      for (var c = 0; c < _n; c++) {
        if (_board[r][c] != _solution[r][c]) return;
      }
    }
    _solved = true;
  }

  void _onCellTap(int idx) => setState(() => _selected = idx);

  void _onNumber(int num) {
    if (_selected < 0) return;
    final r = _selected ~/ _n, c = _selected % _n;
    if (_given[r][c]) return;
    setState(() {
      _board[r][c] = num;
      _checkSolved();
    });
  }

  @override
  Widget build(BuildContext context) {
    final selRow = _selected ~/ _n;
    final selCol = _selected % _n;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sudoku'),
        actions: [
          PopupMenuButton<Difficulty>(
            icon: const Icon(Icons.tune),
            initialValue: _difficulty,
            onSelected: (d) => setState(() {
              _difficulty = d;
              _newGame();
            }),
            itemBuilder: (_) => [
              const PopupMenuItem(value: Difficulty.easy, child: Text('Easy')),
              const PopupMenuItem(value: Difficulty.medium, child: Text('Medium')),
              const PopupMenuItem(value: Difficulty.hard, child: Text('Hard')),
            ],
          ),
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
          if (_solved)
            Container(
              color: Colors.green.withValues(alpha: 0.2),
              padding: const EdgeInsets.all(8),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle, color: Colors.green),
                  SizedBox(width: 8),
                  Text('Solved!', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: _n,
                    ),
                    itemCount: _n * _n,
                    itemBuilder: (_, idx) {
                      final r = idx ~/ _n, c = idx % _n;
                      final val = _board[r][c];
                      final isSelected = idx == _selected;
                      final isSameGroup = _selected >= 0 &&
                          (r == selRow ||
                              c == selCol ||
                              (r ~/ 3 == selRow ~/ 3 && c ~/ 3 == selCol ~/ 3));
                      final conflict = _hasConflict(r, c);
                      final cs = Theme.of(context).colorScheme;

                      Color bg;
                      if (isSelected) {
                        bg = cs.primary.withValues(alpha: 0.4);
                      } else if (isSameGroup) {
                        bg = cs.primary.withValues(alpha: 0.1);
                      } else {
                        bg = cs.surfaceContainerHighest.withValues(alpha: 0.4);
                      }

                      final border = Border(
                        right: BorderSide(
                          color: c % 3 == 2 ? cs.onSurface : cs.outline.withValues(alpha: 0.3),
                          width: c % 3 == 2 ? 1.5 : 0.5,
                        ),
                        bottom: BorderSide(
                          color: r % 3 == 2 ? cs.onSurface : cs.outline.withValues(alpha: 0.3),
                          width: r % 3 == 2 ? 1.5 : 0.5,
                        ),
                        top: BorderSide(
                          color: r % 3 == 0 ? cs.onSurface : cs.outline.withValues(alpha: 0.3),
                          width: r % 3 == 0 ? 1.5 : 0.5,
                        ),
                        left: BorderSide(
                          color: c % 3 == 0 ? cs.onSurface : cs.outline.withValues(alpha: 0.3),
                          width: c % 3 == 0 ? 1.5 : 0.5,
                        ),
                      );

                      return GestureDetector(
                        onTap: () => _onCellTap(idx),
                        child: Container(
                          decoration: BoxDecoration(color: bg, border: border),
                          child: Center(
                            child: val == 0
                                ? null
                                : Text(
                                    '$val',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: _given[r][c]
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                      color: conflict
                                          ? Colors.red
                                          : _given[r][c]
                                              ? cs.onSurface
                                              : cs.primary,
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
          _NumberPad(onNumber: _onNumber),
          const SizedBox(height: 16),
        ],
      ),
        ),
    );
  }
}

class _NumberPad extends StatelessWidget {
  final ValueChanged<int> onNumber;

  const _NumberPad({required this.onNumber});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        for (var i = 1; i <= 9; i++)
          SizedBox(
            width: 36,
            height: 44,
            child: FilledButton.tonal(
              style: FilledButton.styleFrom(padding: EdgeInsets.zero),
              onPressed: () => onNumber(i),
              child: Text('$i', style: const TextStyle(fontSize: 16)),
            ),
          ),
        SizedBox(
          width: 36,
          height: 44,
          child: IconButton.filledTonal(
            icon: const Icon(Icons.backspace_outlined, size: 16),
            onPressed: () => onNumber(0),
          ),
        ),
      ],
    );
  }
}
