import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Magic Square: arrange numbers 1–N² in an N×N grid so every row,
// column, and both diagonals sum to the same magic constant.
// Player selects a cell then taps a number to place it.

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _n = 3;
  static const _magic = 15; // 3×3 magic constant
  late List<int?> _grid; // length n*n, null = empty
  int? _sel;
  int _solved = 0;
  int _best = 0;
  bool _won = false;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _best = p.getInt('game_32_bestscore') ?? 0);
  }

  Future<void> _saveBest(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('game_32_bestscore', v);
  }

  // Generate a random valid 3×3 magic square by taking the known solution
  // and applying a random symmetry (rotate/reflect).
  static const _base = [2, 7, 6, 9, 5, 1, 4, 3, 8];

  List<int> _randomMagicSquare() {
    final r = Random();
    var g = List<int>.from(_base);
    final ops = r.nextInt(8);
    for (int i = 0; i < (ops & 3); i++) { g = _rotate90(g); }
    if (ops & 4 != 0) { g = _reflect(g); }
    return g;
  }

  List<int> _rotate90(List<int> g) {
    final r = List<int>.filled(9, 0);
    for (int row = 0; row < _n; row++) {
      for (int col = 0; col < _n; col++) {
        r[col * _n + (_n - 1 - row)] = g[row * _n + col];
      }
    }
    return r;
  }

  List<int> _reflect(List<int> g) {
    final r = List<int>.filled(9, 0);
    for (int row = 0; row < _n; row++) {
      for (int col = 0; col < _n; col++) {
        r[row * _n + (_n - 1 - col)] = g[row * _n + col];
      }
    }
    return r;
  }

  late List<int> _solution;
  late Set<int> _given; // indices pre-filled as hints

  void _newGame() {
    _solution = _randomMagicSquare();
    // Give 2–3 random hints
    final r = Random();
    _given = {};
    final indices = List.generate(9, (i) => i)..shuffle(r);
    for (int i = 0; i < 3; i++) { _given.add(indices[i]); }
    _grid = List.generate(9, (i) => _given.contains(i) ? _solution[i] : null);
    _sel = null;
    _won = false;
  }

  void _onCellTap(int idx) {
    if (_given.contains(idx)) return;
    setState(() => _sel = _sel == idx ? null : idx);
  }

  void _onNumber(int n) {
    if (_sel == null) return;
    setState(() {
      // Remove n from any other cell
      for (int i = 0; i < 9; i++) {
        if (!_given.contains(i) && _grid[i] == n) _grid[i] = null;
      }
      _grid[_sel!] = n;
      _sel = null;
      _checkWin();
    });
  }

  void _checkWin() {
    if (_grid.any((v) => v == null)) return;
    // Check all rows, cols, diagonals
    for (int i = 0; i < _n; i++) {
      int rs = 0, cs = 0;
      for (int j = 0; j < _n; j++) {
        rs += _grid[i * _n + j]!;
        cs += _grid[j * _n + i]!;
      }
      if (rs != _magic || cs != _magic) return;
    }
    int d1 = 0, d2 = 0;
    for (int i = 0; i < _n; i++) {
      d1 += _grid[i * _n + i]!;
      d2 += _grid[i * _n + (_n - 1 - i)]!;
    }
    if (d1 != _magic || d2 != _magic) return;
    setState(() {
      _won = true;
      _solved++;
      if (_solved > _best) {
        _best = _solved;
        _saveBest(_best);
      }
    });
  }

  Color _cellColor(int idx, ColorScheme cs) {
    if (_given.contains(idx)) return cs.primaryContainer;
    if (_sel == idx) return cs.primary;
    return cs.surfaceContainerHighest;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magic Square'),
        actions: [IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame))],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _scorebox('Solved', '$_solved', cs),
                _scorebox('Magic Sum', '$_magic', cs),
                _scorebox('Best', '$_best', cs),
              ],
            ),
          ),
          Text('Each row, column & diagonal must sum to $_magic',
              style: TextStyle(color: cs.onSurface.withValues(alpha: 0.6), fontSize: 12)),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 48),
            child: AspectRatio(
              aspectRatio: 1,
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: _n, crossAxisSpacing: 4, mainAxisSpacing: 4),
                itemCount: 9,
                itemBuilder: (_, idx) {
                  final val = _grid[idx];
                  final given = _given.contains(idx);
                  return GestureDetector(
                    onTap: () => _onCellTap(idx),
                    child: Container(
                      decoration: BoxDecoration(
                        color: _cellColor(idx, cs),
                        borderRadius: BorderRadius.circular(8),
                        border: _sel == idx ? Border.all(color: cs.primary, width: 2) : null,
                      ),
                      child: Center(
                        child: Text(
                          val != null ? '$val' : '',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: given
                                ? cs.onPrimaryContainer
                                : (_sel == idx ? cs.onPrimary : cs.onSurface),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 20),
          // Number buttons 1–9
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: List.generate(9, (i) {
                final n = i + 1;
                final used = _grid.contains(n);
                return GestureDetector(
                  onTap: () => _onNumber(n),
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: used ? cs.surfaceContainerHighest.withValues(alpha: 0.4) : cs.secondaryContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text('$n', style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: used ? cs.onSurface.withValues(alpha: 0.4) : cs.onSecondaryContainer,
                      )),
                    ),
                  ),
                );
              }),
            ),
          ),
          const Spacer(),
          if (_won)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text('Magic! All sums = $_magic 🎉',
                      style: TextStyle(fontSize: 20, color: cs.primary, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  ElevatedButton(onPressed: () => setState(_newGame), child: const Text('New Puzzle')),
                ],
              ),
            )
          else
            const SizedBox(height: 16),
        ],
      ),
        ),
    );
  }

  Widget _scorebox(String label, String val, ColorScheme cs) => Column(children: [
        Text(val, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: cs.primary)),
        Text(label, style: TextStyle(fontSize: 11, color: cs.onSurface.withValues(alpha: 0.6))),
      ]);
}
