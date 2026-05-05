import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Rush Hour: slide cars to free the red car to the right exit (row 2, col 5)
class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_76_wins';
  static const _size = 6;
  int _wins = 0;

  late List<Map<String, dynamic>> _cars;
  int? _selectedCar;
  bool _won = false;

  static const _puzzles = [
    // Puzzle 0
    [
      {'id': 0, 'row': 2, 'col': 0, 'length': 2, 'horizontal': true, 'color': 0xFFE53935},
      {'id': 1, 'row': 0, 'col': 1, 'length': 2, 'horizontal': false, 'color': 0xFF1E88E5},
      {'id': 2, 'row': 0, 'col': 3, 'length': 3, 'horizontal': false, 'color': 0xFF43A047},
      {'id': 3, 'row': 1, 'col': 0, 'length': 2, 'horizontal': true,  'color': 0xFFFB8C00},
      {'id': 4, 'row': 3, 'col': 1, 'length': 3, 'horizontal': true,  'color': 0xFF8E24AA},
      {'id': 5, 'row': 4, 'col': 0, 'length': 2, 'horizontal': false, 'color': 0xFF00ACC1},
      {'id': 6, 'row': 4, 'col': 3, 'length': 2, 'horizontal': true,  'color': 0xFFFFD600},
    ],
    // Puzzle 1
    [
      {'id': 0, 'row': 2, 'col': 1, 'length': 2, 'horizontal': true, 'color': 0xFFE53935},
      {'id': 1, 'row': 0, 'col': 0, 'length': 3, 'horizontal': false, 'color': 0xFF1E88E5},
      {'id': 2, 'row': 0, 'col': 2, 'length': 2, 'horizontal': true,  'color': 0xFF43A047},
      {'id': 3, 'row': 1, 'col': 4, 'length': 3, 'horizontal': false, 'color': 0xFFFB8C00},
      {'id': 4, 'row': 3, 'col': 0, 'length': 2, 'horizontal': true,  'color': 0xFF8E24AA},
      {'id': 5, 'row': 4, 'col': 2, 'length': 2, 'horizontal': false, 'color': 0xFF00ACC1},
      {'id': 6, 'row': 5, 'col': 3, 'length': 3, 'horizontal': true,  'color': 0xFFFFD600},
    ],
  ];

  int _puzzleIdx = 0;

  @override
  void initState() {
    super.initState();
    _loadWins();
    _newGame();
  }

  Future<void> _loadWins() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _wins = p.getInt(_prefsKey) ?? 0);
  }

  Future<void> _saveWins() async {
    final p = await SharedPreferences.getInstance();
    await p.setInt(_prefsKey, _wins);
  }

  void _newGame() {
    _won = false;
    _selectedCar = null;
    final puzzle = _puzzles[_puzzleIdx % _puzzles.length];
    _cars = puzzle.map((c) => Map<String, dynamic>.from(c)).toList();
  }

  List<List<int>> _buildGrid() {
    final grid = List.generate(_size, (_) => List.filled(_size, -1));
    for (final car in _cars) {
      final r = car['row'] as int, c = car['col'] as int;
      final len = car['length'] as int;
      final h = car['horizontal'] as bool;
      final id = car['id'] as int;
      for (int i = 0; i < len; i++) {
        if (h) { grid[r][c + i] = id; } else { grid[r + i][c] = id; }
      }
    }
    return grid;
  }

  void _onTap(int r, int c) {
    if (_won) return;
    final grid = _buildGrid();
    final carId = grid[r][c];
    if (_selectedCar == null) {
      if (carId >= 0) setState(() => _selectedCar = carId);
    } else {
      if (carId == _selectedCar) {
        setState(() => _selectedCar = null);
      } else if (carId >= 0) {
        setState(() => _selectedCar = carId);
      } else {
        _tryMove(_selectedCar!, r, c, grid);
      }
    }
  }

  void _tryMove(int carId, int tr, int tc, List<List<int>> grid) {
    final car = _cars.firstWhere((c) => c['id'] == carId);
    final h = car['horizontal'] as bool;
    final cr = car['row'] as int, cc = car['col'] as int, len = car['length'] as int;
    if (h) {
      if (tr != cr) { setState(() => _selectedCar = null); return; }
      bool ok = true;
      if (tc > cc + len - 1) {
        for (int i = cc + len; i <= tc; i++) { if (grid[cr][i] != -1) { ok = false; break; } }
      } else {
        for (int i = tc; i < cc; i++) { if (grid[cr][i] != -1) { ok = false; break; } }
      }
      if (ok) {
        setState(() {
          car['col'] = tc < cc ? tc : tc - len + 1;
          _selectedCar = null;
          _checkWin();
        });
      } else {
        setState(() => _selectedCar = null);
      }
    } else {
      if (tc != cc) { setState(() => _selectedCar = null); return; }
      bool ok = true;
      if (tr > cr + len - 1) {
        for (int i = cr + len; i <= tr; i++) { if (grid[i][cc] != -1) { ok = false; break; } }
      } else {
        for (int i = tr; i < cr; i++) { if (grid[i][cc] != -1) { ok = false; break; } }
      }
      if (ok) {
        setState(() {
          car['row'] = tr < cr ? tr : tr - len + 1;
          _selectedCar = null;
          _checkWin();
        });
      } else {
        setState(() => _selectedCar = null);
      }
    }
  }

  void _checkWin() {
    final red = _cars.firstWhere((c) => c['id'] == 0);
    if ((red['col'] as int) + (red['length'] as int) == _size) {
      _won = true;
      _wins++;
      _puzzleIdx++;
      _saveWins();
    }
  }

  @override
  Widget build(BuildContext context) {
    final grid = _buildGrid();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rush Hour'),
        actions: [
          Center(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text('Wins: $_wins', style: const TextStyle(fontSize: 16)))),
          IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame)),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          if (_won)
            Container(color: Colors.green, width: double.infinity, padding: const EdgeInsets.all(8),
                child: const Text('Escaped! 🎉', textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
          Padding(padding: const EdgeInsets.all(8),
              child: Text('Tap a car to select, tap an empty cell to slide it. Move the red car to the right!',
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.grey[700]))),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          border: Border.all(color: Colors.grey[600]!, width: 2),
                        ),
                        child: GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: _size),
                          itemCount: _size * _size,
                          itemBuilder: (_, i) {
                            final r = i ~/ _size, c = i % _size;
                            return GestureDetector(
                              onTap: () => _onTap(r, c),
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey[300]!, width: 0.5),
                                  color: grid[r][c] >= 0
                                      ? Color(_cars.firstWhere((car) => car['id'] == grid[r][c])['color'] as int).withValues(alpha: _selectedCar == grid[r][c] ? 1.0 : 0.85)
                                      : Colors.transparent,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
        ),
    );
  }
}
