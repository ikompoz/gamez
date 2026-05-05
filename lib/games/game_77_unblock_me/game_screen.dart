import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_77_wins';
  static const _size = 5;
  int _wins = 0;
  int _puzzleIdx = 0;

  static const _puzzles = [
    [
      {'row': 2, 'col': 0, 'length': 2, 'horizontal': true,  'isTarget': true},
      {'row': 0, 'col': 1, 'length': 3, 'horizontal': false, 'isTarget': false},
      {'row': 0, 'col': 3, 'length': 2, 'horizontal': true,  'isTarget': false},
      {'row': 1, 'col': 4, 'length': 3, 'horizontal': false, 'isTarget': false},
      {'row': 3, 'col': 1, 'length': 2, 'horizontal': true,  'isTarget': false},
      {'row': 3, 'col': 3, 'length': 2, 'horizontal': false, 'isTarget': false},
    ],
    [
      {'row': 1, 'col': 0, 'length': 2, 'horizontal': true,  'isTarget': true},
      {'row': 0, 'col': 0, 'length': 2, 'horizontal': false, 'isTarget': false},
      {'row': 0, 'col': 2, 'length': 3, 'horizontal': true,  'isTarget': false},
      {'row': 2, 'col': 3, 'length': 3, 'horizontal': false, 'isTarget': false},
      {'row': 3, 'col': 0, 'length': 3, 'horizontal': true,  'isTarget': false},
      {'row': 3, 'col': 1, 'length': 2, 'horizontal': false, 'isTarget': false},
    ],
  ];

  late List<Map<String, dynamic>> _blocks;
  int? _selBlock;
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
    _selBlock = null;
    final puzzle = _puzzles[_puzzleIdx % _puzzles.length];
    _blocks = puzzle.map((b) => Map<String, dynamic>.from(b)).toList();
  }

  List<List<int>> _buildGrid() {
    final grid = List.generate(_size, (_) => List.filled(_size, -1));
    for (int i = 0; i < _blocks.length; i++) {
      final b = _blocks[i];
      final r = b['row'] as int, c = b['col'] as int, len = b['length'] as int;
      final h = b['horizontal'] as bool;
      for (int j = 0; j < len; j++) {
        if (h) { grid[r][c + j] = i; } else { grid[r + j][c] = i; }
      }
    }
    return grid;
  }

  void _onTap(int r, int c) {
    if (_won) return;
    final grid = _buildGrid();
    final bid = grid[r][c];
    if (_selBlock == null) {
      if (bid >= 0) setState(() => _selBlock = bid);
    } else {
      if (bid == _selBlock) {
        setState(() => _selBlock = null);
      } else if (bid >= 0) {
        setState(() => _selBlock = bid);
      } else {
        _tryMove(_selBlock!, r, c, grid);
      }
    }
  }

  void _tryMove(int bid, int tr, int tc, List<List<int>> grid) {
    final b = _blocks[bid];
    final h = b['horizontal'] as bool;
    final br = b['row'] as int, bc = b['col'] as int, len = b['length'] as int;
    if (h) {
      if (tr != br) { setState(() => _selBlock = null); return; }
      final destC = tc < bc ? tc : tc - len + 1;
      if (destC < 0 || destC + len > _size) { setState(() => _selBlock = null); return; }
      bool ok = true;
      if (destC < bc) {
        for (int i = destC; i < bc; i++) { if (grid[br][i] != -1) { ok = false; break; } }
      } else {
        for (int i = bc + len; i < destC + len; i++) { if (grid[br][i] != -1) { ok = false; break; } }
      }
      if (ok) {
        setState(() { b['col'] = destC; _selBlock = null; _checkWin(); });
      } else { setState(() => _selBlock = null); }
    } else {
      if (tc != bc) { setState(() => _selBlock = null); return; }
      final destR = tr < br ? tr : tr - len + 1;
      if (destR < 0 || destR + len > _size) { setState(() => _selBlock = null); return; }
      bool ok = true;
      if (destR < br) {
        for (int i = destR; i < br; i++) { if (grid[i][bc] != -1) { ok = false; break; } }
      } else {
        for (int i = br + len; i < destR + len; i++) { if (grid[i][bc] != -1) { ok = false; break; } }
      }
      if (ok) {
        setState(() { b['row'] = destR; _selBlock = null; _checkWin(); });
      } else { setState(() => _selBlock = null); }
    }
  }

  void _checkWin() {
    final target = _blocks.firstWhere((b) => b['isTarget'] == true);
    final c = target['col'] as int, len = target['length'] as int;
    if (c + len == _size) {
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
        title: const Text('Unblock Me'),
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
                child: const Text('Unblocked! 🎉', textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
          Padding(padding: const EdgeInsets.all(8),
              child: Text('Tap a block to select, tap an empty cell to slide it. Free the orange block!',
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.grey[700]))),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.brown[100],
                      border: Border.all(color: Colors.brown[600]!, width: 3),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: _size),
                      itemCount: _size * _size,
                      itemBuilder: (_, i) {
                        final r = i ~/ _size, c = i % _size;
                        final bid = grid[r][c];
                        Color? cellColor;
                        if (bid >= 0) {
                          final isTarget = _blocks[bid]['isTarget'] as bool;
                          cellColor = isTarget
                              ? (_selBlock == bid ? Colors.deepOrange : Colors.orange)
                              : (_selBlock == bid ? Colors.blueAccent : const Color(0xFF8D6E63));
                        }
                        return GestureDetector(
                          onTap: () => _onTap(r, c),
                          child: Container(
                            margin: const EdgeInsets.all(1),
                            decoration: BoxDecoration(
                              color: cellColor ?? Colors.brown[50],
                              borderRadius: BorderRadius.circular(4),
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
