import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const int _size = 5;
  late List<List<bool>> _grid;
  int _moves = 0;
  bool _solved = false;
  int _bestMoves = 0;
  final _rng = Random();

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _bestMoves = prefs.getInt('game_10_bestscore') ?? 0);
  }

  Future<void> _saveBest(int moves) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_10_bestscore', moves);
  }

  void _newGame() {
    _solved = false;
    _moves = 0;
    // Start from all-off and apply random presses to guarantee solvability
    _grid = List.generate(_size, (_) => List.filled(_size, false));
    for (int i = 0; i < 15; i++) {
      _applyToggle(_rng.nextInt(_size), _rng.nextInt(_size));
    }
    // Ensure not already solved
    if (_isSolved()) _newGame();
  }

  void _applyToggle(int r, int c) {
    const dirs = [[0, 0], [-1, 0], [1, 0], [0, -1], [0, 1]];
    for (final d in dirs) {
      final nr = r + d[0];
      final nc = c + d[1];
      if (nr >= 0 && nr < _size && nc >= 0 && nc < _size) {
        _grid[nr][nc] = !_grid[nr][nc];
      }
    }
  }

  void _tap(int r, int c) {
    if (_solved) return;
    setState(() {
      _applyToggle(r, c);
      _moves++;
      if (_isSolved()) {
        _solved = true;
        if (_bestMoves == 0 || _moves < _bestMoves) {
          _bestMoves = _moves;
          _saveBest(_moves);
        }
      }
    });
  }

  bool _isSolved() {
    for (final row in _grid) {
      for (final cell in row) {
        if (cell) return false;
      }
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lights Out'),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Center(
              child: Text(
                'Moves: $_moves${_bestMoves > 0 ? "  Best: $_bestMoves" : ""}',
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
          IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame)),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          if (_solved)
            Container(
              color: Colors.green.shade200,
              padding: const EdgeInsets.all(10),
              child: Center(
                child: Text(
                  'Solved in $_moves moves!${_moves == _bestMoves ? " (New Best!)" : ""}',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: List.generate(_size, (r) => Expanded(
                      child: Row(
                        children: List.generate(_size, (c) => Expanded(
                          child: GestureDetector(
                            onTap: () => _tap(r, c),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 150),
                              margin: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: _grid[r][c]
                                    ? const Color(0xFFF9A825)
                                    : const Color(0xFF37474F),
                                boxShadow: _grid[r][c]
                                    ? [const BoxShadow(
                                        color: Color(0xFFF9A825),
                                        blurRadius: 12,
                                        spreadRadius: 2,
                                      )]
                                    : null,
                              ),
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
          const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: Text(
              'Tap a cell to toggle it and its neighbors.\nTurn all lights off to win.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
        ),
    );
  }
}
