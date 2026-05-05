import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_78_wins';
  static const _size = 6;
  int _wins = 0;
  int _puzzleIdx = 0;

  static const _puzzles = [
    [
      {'row': 0, 'col': 0, 'length': 2, 'color': 0xFF1E88E5},
      {'row': 1, 'col': 3, 'length': 3, 'color': 0xFF43A047},
      {'row': 2, 'col': 1, 'length': 2, 'color': 0xFFE53935},
      {'row': 3, 'col': 0, 'length': 3, 'color': 0xFFFB8C00},
      {'row': 4, 'col': 2, 'length': 2, 'color': 0xFF8E24AA},
      {'row': 5, 'col': 4, 'length': 2, 'color': 0xFF00ACC1},
    ],
    [
      {'row': 0, 'col': 2, 'length': 2, 'color': 0xFF1E88E5},
      {'row': 1, 'col': 0, 'length': 3, 'color': 0xFF43A047},
      {'row': 2, 'col': 3, 'length': 2, 'color': 0xFFE53935},
      {'row': 3, 'col': 1, 'length': 2, 'color': 0xFFFB8C00},
      {'row': 4, 'col': 0, 'length': 2, 'color': 0xFF8E24AA},
      {'row': 5, 'col': 3, 'length': 3, 'color': 0xFF00ACC1},
    ],
  ];

  late List<Map<String, dynamic>> _cars;
  int? _selCar;
  bool _won = false;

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
    _selCar = null;
    final puzzle = _puzzles[_puzzleIdx % _puzzles.length];
    _cars = puzzle.map((c) => {...Map<String, dynamic>.from(c), 'exited': false}).toList();
  }

  List<List<int>> _buildGrid() {
    final grid = List.generate(_size, (_) => List.filled(_size, -1));
    for (int i = 0; i < _cars.length; i++) {
      final car = _cars[i];
      if (car['exited'] == true) continue;
      final r = car['row'] as int, c = car['col'] as int, len = car['length'] as int;
      for (int j = 0; j < len; j++) {
        if (c + j < _size) { grid[r][c + j] = i; }
      }
    }
    return grid;
  }

  void _onTap(int r, int c) {
    if (_won) return;
    final grid = _buildGrid();
    final cid = grid[r][c];
    if (_selCar == null) {
      if (cid >= 0) setState(() => _selCar = cid);
    } else {
      if (cid == _selCar) {
        setState(() => _selCar = null);
      } else if (cid >= 0) {
        setState(() => _selCar = cid);
      } else {
        _tryMove(_selCar!, r, c, grid);
      }
    }
  }

  void _tryMove(int cid, int tr, int tc, List<List<int>> grid) {
    final car = _cars[cid];
    final cr = car['row'] as int, cc = car['col'] as int, len = car['length'] as int;
    if (tr != cr) { setState(() => _selCar = null); return; }
    final destC = tc < cc ? tc : tc - len + 1;
    if (destC < 0 || destC + len > _size) { setState(() => _selCar = null); return; }
    bool ok = true;
    if (destC < cc) {
      for (int i = destC; i < cc; i++) { if (grid[cr][i] != -1) { ok = false; break; } }
    } else {
      for (int i = cc + len; i < destC + len; i++) { if (grid[cr][i] != -1) { ok = false; break; } }
    }
    if (ok) {
      setState(() { car['col'] = destC; _selCar = null; });
      if ((car['col'] as int) + len == _size) {
        setState(() {
          car['exited'] = true;
          _checkWin();
        });
      }
    } else {
      setState(() => _selCar = null);
    }
  }

  void _checkWin() {
    if (_cars.every((c) => c['exited'] == true)) {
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
        title: const Text('Parking Jam'),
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
                child: const Text('Parking cleared! 🎉', textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
          Padding(padding: const EdgeInsets.all(8),
              child: Text('Slide cars right to exit. Move all cars out of the lot!',
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.grey[700]))),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      border: Border.all(color: Colors.grey[700]!, width: 2),
                    ),
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: _size),
                      itemCount: _size * _size,
                      itemBuilder: (_, i) {
                        final r = i ~/ _size, c = i % _size;
                        final cid = grid[r][c];
                        Color? cellColor;
                        if (cid >= 0) {
                          cellColor = Color(_cars[cid]['color'] as int)
                              .withValues(alpha: _selCar == cid ? 1.0 : 0.8);
                        }
                        return GestureDetector(
                          onTap: () => _onTap(r, c),
                          child: Container(
                            margin: const EdgeInsets.all(1),
                            decoration: BoxDecoration(
                              color: cellColor ?? Colors.grey[100],
                              borderRadius: BorderRadius.circular(3),
                              border: _selCar == cid && cid >= 0
                                  ? Border.all(color: Colors.white, width: 2)
                                  : null,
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
        ],
      ),
        ),
    );
  }
}
