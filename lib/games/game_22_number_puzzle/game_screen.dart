import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _n = 3;
  static const _goal = [1, 2, 3, 4, 5, 6, 7, 8, 0];
  late List<int> _tiles;
  int _moves = 0;
  int _bestMoves = 0;
  bool _won = false;
  final _rng = Random();

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _bestMoves = p.getInt('game_22_bestscore') ?? 0);
  }

  Future<void> _saveBest(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('game_22_bestscore', v);
  }

  void _newGame() {
    _tiles = List<int>.from(_goal);
    // shuffle with valid moves only
    int blank = 8;
    for (int i = 0; i < 200; i++) {
      final neighbors = _neighbors(blank);
      final next = neighbors[_rng.nextInt(neighbors.length)];
      _tiles[blank] = _tiles[next];
      _tiles[next] = 0;
      blank = next;
    }
    _moves = 0;
    _won = false;
  }

  List<int> _neighbors(int idx) {
    final r = idx ~/ _n, c = idx % _n;
    final result = <int>[];
    if (r > 0) { result.add((r - 1) * _n + c); }
    if (r < _n - 1) { result.add((r + 1) * _n + c); }
    if (c > 0) { result.add(r * _n + c - 1); }
    if (c < _n - 1) { result.add(r * _n + c + 1); }
    return result;
  }

  void _tap(int idx) {
    if (_won) { return; }
    final blank = _tiles.indexOf(0);
    if (!_neighbors(blank).contains(idx)) { return; }
    setState(() {
      _tiles[blank] = _tiles[idx];
      _tiles[idx] = 0;
      _moves++;
      if (_listEq(_tiles, _goal)) {
        _won = true;
        if (_bestMoves == 0 || _moves < _bestMoves) {
          _bestMoves = _moves;
          _saveBest(_bestMoves);
        }
        WidgetsBinding.instance.addPostFrameCallback((_) => _showWin());
      }
    });
  }

  bool _listEq(List<int> a, List<int> b) {
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) { return false; }
    }
    return true;
  }

  void _showWin() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Solved!'),
        content: Text('Moves: $_moves\nBest: $_bestMoves'),
        actions: [
          TextButton(onPressed: () { Navigator.pop(context); setState(_newGame); }, child: const Text('Play Again')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('8 Puzzle'),
        actions: [
          if (_bestMoves > 0) Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: Center(child: Text('Best: $_bestMoves'))),
          IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame)),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Moves: $_moves', style: const TextStyle(fontSize: 20)),
          const SizedBox(height: 24),
          Center(
            child: SizedBox(
              width: 240, height: 240,
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: _n, mainAxisSpacing: 4, crossAxisSpacing: 4),
                itemCount: _n * _n,
                itemBuilder: (_, idx) {
                  final val = _tiles[idx];
                  if (val == 0) { return const SizedBox(); }
                  return GestureDetector(
                    onTap: () => _tap(idx),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.deepPurple.shade700,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(child: Text('$val', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold))),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
        ),
    );
  }
}
