import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  // 3 sizes: 3×3 (8-puzzle), 4×4 (15-puzzle), 5×5 (24-puzzle)
  int _size = 4;
  late List<int> _tiles; // 0 = blank
  int _moves = 0;
  bool _solved = false;
  int _best = 0; // best move count, 0 = no best yet
  final _random = Random();

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _best = prefs.getInt('game_06_bestscore') ?? 0);
  }

  Future<void> _saveBest() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_06_bestscore', _best);
  }

  void _newGame() {
    _moves = 0;
    _solved = false;
    _tiles = _generateSolvable(_size);
  }

  List<int> _generateSolvable(int size) {
    final n = size * size;
    List<int> tiles;
    do {
      tiles = List.generate(n, (i) => i)..shuffle(_random);
    } while (!_isSolvable(tiles, size));
    return tiles;
  }

  bool _isSolvable(List<int> tiles, int size) {
    final n = size * size;
    int inversions = 0;
    for (var i = 0; i < n; i++) {
      if (tiles[i] == 0) continue;
      for (var j = i + 1; j < n; j++) {
        if (tiles[j] == 0) continue;
        if (tiles[i] > tiles[j]) inversions++;
      }
    }
    if (size.isOdd) return inversions.isEven;
    // even grid: solvability depends on blank row from bottom
    final blankRow = (tiles.indexOf(0)) ~/ size;
    final blankFromBottom = size - blankRow;
    if (blankFromBottom.isOdd) return inversions.isEven;
    return inversions.isOdd;
  }

  void _onTileTap(int index) {
    if (_solved) return;
    final blankIdx = _tiles.indexOf(0);
    final row = index ~/ _size;
    final col = index % _size;
    final br = blankIdx ~/ _size;
    final bc = blankIdx % _size;

    // slide a whole row segment or column segment toward blank
    if (row == br && col != bc) {
      // slide along row
      final step = col < bc ? 1 : -1;
      setState(() {
        var b = blankIdx;
        while (b != index) {
          final next = b - step;
          _tiles[b] = _tiles[next];
          b = next;
        }
        _tiles[index] = 0;
        _moves++;
        _checkSolved();
      });
    } else if (col == bc && row != br) {
      // slide along column
      final step = row < br ? _size : -_size;
      setState(() {
        var b = blankIdx;
        while (b != index) {
          final next = b - step;
          _tiles[b] = _tiles[next];
          b = next;
        }
        _tiles[index] = 0;
        _moves++;
        _checkSolved();
      });
    }
  }

  void _checkSolved() {
    for (var i = 0; i < _tiles.length - 1; i++) {
      if (_tiles[i] != i + 1) return;
    }
    if (_tiles.last == 0) {
      _solved = true;
      if (_best == 0 || _moves < _best) { _best = _moves; _saveBest(); }
    }
  }

  int get _optimalMoves {
    // Manhattan distance heuristic as "par"
    int dist = 0;
    for (var i = 0; i < _tiles.length; i++) {
      final v = _tiles[i];
      if (v == 0) continue;
      final goalIdx = v - 1;
      dist += ((i ~/ _size) - (goalIdx ~/ _size)).abs() +
          ((i % _size) - (goalIdx % _size)).abs();
    }
    return dist;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('15 Puzzle'),
        actions: [
          PopupMenuButton<int>(
            icon: const Icon(Icons.tune),
            initialValue: _size,
            onSelected: (s) => setState(() {
              _size = s;
              _newGame();
            }),
            itemBuilder: (_) => const [
              PopupMenuItem(value: 3, child: Text('3×3 (8-Puzzle)')),
              PopupMenuItem(value: 4, child: Text('4×4 (15-Puzzle)')),
              PopupMenuItem(value: 5, child: Text('5×5 (24-Puzzle)')),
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
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _Stat(label: 'MOVES', value: '$_moves'),
                _Stat(label: 'MANHATTAN', value: '$_optimalMoves'),
                if (_best > 0) _Stat(label: 'BEST', value: '$_best'),
              ],
            ),
          ),
          if (_solved)
            Container(
              color: Colors.green.withValues(alpha: 0.2),
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check_circle, color: Colors.green),
                  const SizedBox(width: 8),
                  Text('Solved in $_moves moves!',
                      style: const TextStyle(
                          color: Colors.green, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: _size,
                      crossAxisSpacing: 6,
                      mainAxisSpacing: 6,
                    ),
                    itemCount: _size * _size,
                    itemBuilder: (_, i) {
                      final val = _tiles[i];
                      final isBlank = val == 0;
                      final isInPlace = !isBlank && val == i + 1;
                      return GestureDetector(
                        onTap: () => _onTileTap(i),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 80),
                          decoration: BoxDecoration(
                            color: isBlank
                                ? Colors.transparent
                                : isInPlace
                                    ? cs.primary.withValues(alpha: 0.85)
                                    : cs.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: isBlank
                                ? null
                                : [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: 0.3),
                                      blurRadius: 4,
                                      offset: const Offset(1, 3),
                                    )
                                  ],
                          ),
                          child: isBlank
                              ? null
                              : Center(
                                  child: Text(
                                    '$val',
                                    style: TextStyle(
                                      fontSize: _size <= 4 ? 24 : 18,
                                      fontWeight: FontWeight.bold,
                                      color: isInPlace
                                          ? cs.onPrimary
                                          : cs.onSurface,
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
          if (_solved)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: FilledButton(
                onPressed: () => setState(_newGame),
                child: const Text('New Game'),
              ),
            ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              'Tap any tile in the same row or column as the blank to slide.',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 12,
                  color: cs.onSurface.withValues(alpha: 0.4)),
            ),
          ),
        ],
      ),
        ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label, value;
  const _Stat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Colors.white54)),
        Text(value,
            style: const TextStyle(
                fontSize: 22, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
