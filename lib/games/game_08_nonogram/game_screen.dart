import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// 0=unknown, 1=filled, 2=marked-empty
class _GameScreenState extends State<GameScreen> {
  static const int _size = 10;
  late List<List<int>> _solution;
  late List<List<int>> _board;
  late List<List<int>> _rowClues;
  late List<List<int>> _colClues;
  bool _solved = false;
  int _bestSolves = 0;
  final _rng = Random();

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _bestSolves = prefs.getInt('game_08_bestscore') ?? 0);
  }

  Future<void> _saveBest() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_08_bestscore', _bestSolves);
  }

  void _newGame() {
    _solved = false;
    _solution = List.generate(_size, (_) =>
        List.generate(_size, (_) => _rng.nextBool() ? 1 : 0));
    _board = List.generate(_size, (_) => List.filled(_size, 0));
    _rowClues = List.generate(_size, (r) => _computeClue(_solution[r]));
    _colClues = List.generate(_size, (c) =>
        _computeClue(List.generate(_size, (r) => _solution[r][c])));
  }

  List<int> _computeClue(List<int> line) {
    final clues = <int>[];
    int run = 0;
    for (final v in line) {
      if (v == 1) {
        run++;
      } else if (run > 0) {
        clues.add(run);
        run = 0;
      }
    }
    if (run > 0) clues.add(run);
    return clues.isEmpty ? [0] : clues;
  }

  void _toggle(int r, int c) {
    if (_solved) return;
    setState(() {
      _board[r][c] = (_board[r][c] + 1) % 3;
      _checkSolved();
    });
  }

  void _checkSolved() {
    for (int r = 0; r < _size; r++) {
      for (int c = 0; c < _size; c++) {
        final filled = _board[r][c] == 1;
        final correct = _solution[r][c] == 1;
        if (filled != correct) return;
      }
    }
    _solved = true;
    _bestSolves++;
    _saveBest();
  }

  @override
  Widget build(BuildContext context) {
    const clueSize = 36.0;
    const cellSize = 28.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nonogram'),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Center(child: Text('Solved: $_bestSolves', style: const TextStyle(color: Colors.white))),
          ),
          IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame)),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: SingleChildScrollView(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_solved)
                  Container(
                    padding: const EdgeInsets.all(8),
                    color: Colors.green.shade200,
                    child: const Text('Solved! Tap refresh for a new puzzle.',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                const SizedBox(height: 4),
                // Column clues row
                Row(
                  children: [
                    SizedBox(width: clueSize * 2),
                    ...List.generate(_size, (c) => SizedBox(
                      width: cellSize,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: _colClues[c].map((n) => Text(
                          '$n',
                          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        )).toList(),
                      ),
                    )),
                  ],
                ),
                const SizedBox(height: 2),
                // Grid rows with row clues
                ...List.generate(_size, (r) => Row(
                  children: [
                    SizedBox(
                      width: clueSize * 2,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: _rowClues[r].map((n) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          child: Text('$n', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                        )).toList(),
                      ),
                    ),
                    ...List.generate(_size, (c) => GestureDetector(
                      onTap: () => _toggle(r, c),
                      child: Container(
                        width: cellSize,
                        height: cellSize,
                        margin: const EdgeInsets.all(1),
                        decoration: BoxDecoration(
                          color: _cellColor(r, c),
                          border: Border.all(color: Colors.grey.shade400),
                        ),
                        child: _board[r][c] == 2
                            ? const Center(child: Text('×', style: TextStyle(fontSize: 14, color: Colors.grey)))
                            : null,
                      ),
                    )),
                  ],
                )),
                const SizedBox(height: 12),
                const Padding(
                  padding: EdgeInsets.only(left: 8),
                  child: Text('Tap: fill → mark-empty → clear', style: TextStyle(fontSize: 12, color: Colors.grey)),
                ),
              ],
            ),
          ),
        ),
      ),
        ),
    );
  }

  Color _cellColor(int r, int c) {
    switch (_board[r][c]) {
      case 1: return Colors.grey.shade900;
      case 2: return Colors.grey.shade100;
      default: return Colors.white;
    }
  }
}
