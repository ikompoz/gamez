import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _Tile {
  final String symbol;
  final String type;
  bool removed;

  _Tile({required this.symbol, required this.type}) : removed = false;
}

class _GameScreenState extends State<GameScreen> {
  static const int _cols = 8;
  static const int _rows = 8;

  // 32 pairs = 64 tiles
  static const List<Map<String, String>> _tileTypes = [
    {'type': 'c1', 'symbol': '①'},
    {'type': 'c2', 'symbol': '②'},
    {'type': 'c3', 'symbol': '③'},
    {'type': 'c4', 'symbol': '④'},
    {'type': 'c5', 'symbol': '⑤'},
    {'type': 'c6', 'symbol': '⑥'},
    {'type': 'c7', 'symbol': '⑦'},
    {'type': 'c8', 'symbol': '⑧'},
    {'type': 'c9', 'symbol': '⑨'},
    {'type': 'b1', 'symbol': '🎋'},
    {'type': 'b2', 'symbol': '🎍'},
    {'type': 'b3', 'symbol': '🎑'},
    {'type': 'b4', 'symbol': '🎎'},
    {'type': 'b5', 'symbol': '🎏'},
    {'type': 'b6', 'symbol': '🎐'},
    {'type': 'b7', 'symbol': '🏮'},
    {'type': 'b8', 'symbol': '🎴'},
    {'type': 'b9', 'symbol': '🀄'},
    {'type': 'wE', 'symbol': '東'},
    {'type': 'wS', 'symbol': '南'},
    {'type': 'wW', 'symbol': '西'},
    {'type': 'wN', 'symbol': '北'},
    {'type': 'dR', 'symbol': '中'},
    {'type': 'dG', 'symbol': '發'},
    {'type': 'dW', 'symbol': '白'},
    {'type': 'f1', 'symbol': '梅'},
    {'type': 'f2', 'symbol': '蘭'},
    {'type': 'f3', 'symbol': '菊'},
    {'type': 'f4', 'symbol': '竹'},
    {'type': 's1', 'symbol': '春'},
    {'type': 's2', 'symbol': '夏'},
    {'type': 's3', 'symbol': '秋'},
  ];

  final _rng = Random();
  // Grid: null means empty cell
  List<_Tile?> _grid = List.filled(_cols * _rows, null);
  int? _selectedIndex;
  int _wins = 0;
  bool _gameOver = false;
  bool _won = false;

  @override
  void initState() {
    super.initState();
    _newGame();
    _loadWins();
  }

  Future<void> _loadWins() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _wins = prefs.getInt('game_41_wins') ?? 0;
    });
  }

  Future<void> _saveWins() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_41_wins', _wins);
  }

  void _newGame() {
    // Build 64 tiles: 32 pairs from the list (one pair each)
    final List<_Tile> tiles = [];
    for (int i = 0; i < 32; i++) {
      final t = _tileTypes[i];
      tiles.add(_Tile(symbol: t['symbol']!, type: t['type']!));
      tiles.add(_Tile(symbol: t['symbol']!, type: t['type']!));
    }
    tiles.shuffle(_rng);
    setState(() {
      _grid = tiles;
      _selectedIndex = null;
      _gameOver = false;
      _won = false;
    });
  }

  int get _remaining => _grid.where((t) => t != null).length;

  bool _isFree(int index) {
    if (_grid[index] == null) return false;
    final int row = index ~/ _cols;
    final int col = index % _cols;

    // Check left
    bool leftFree = true;
    for (int c = col - 1; c >= 0; c--) {
      if (_grid[row * _cols + c] != null) {
        leftFree = false;
        break;
      }
    }

    // Check right
    bool rightFree = true;
    for (int c = col + 1; c < _cols; c++) {
      if (_grid[row * _cols + c] != null) {
        rightFree = false;
        break;
      }
    }

    return leftFree || rightFree;
  }

  List<int> _freeTileIndices() {
    final List<int> free = [];
    for (int i = 0; i < _grid.length; i++) {
      if (_isFree(i)) free.add(i);
    }
    return free;
  }

  bool _hasValidMoves() {
    final free = _freeTileIndices();
    final Map<String, List<int>> byType = {};
    for (final i in free) {
      final type = _grid[i]!.type;
      byType[type] = (byType[type] ?? [])..add(i);
    }
    return byType.values.any((list) => list.length >= 2);
  }

  void _onTileTap(int index) {
    if (_gameOver || _won) return;
    if (_grid[index] == null) return;
    if (!_isFree(index)) return;

    setState(() {
      if (_selectedIndex == null) {
        _selectedIndex = index;
      } else if (_selectedIndex == index) {
        _selectedIndex = null;
      } else {
        final sel = _selectedIndex!;
        if (_grid[sel]!.type == _grid[index]!.type) {
          // Match
          _grid[sel] = null;
          _grid[index] = null;
          _selectedIndex = null;
          if (_remaining == 0) {
            _won = true;
            _wins++;
            _saveWins();
          } else if (!_hasValidMoves()) {
            _gameOver = true;
          }
        } else {
          _selectedIndex = index;
        }
      }
    });
  }

  void _shuffle() {
    final List<int> occupied = [];
    for (int i = 0; i < _grid.length; i++) {
      if (_grid[i] != null) occupied.add(i);
    }
    final List<_Tile> tiles = occupied.map((i) => _grid[i]!).toList();
    tiles.shuffle(_rng);
    setState(() {
      for (int j = 0; j < occupied.length; j++) {
        _grid[occupied[j]] = tiles[j];
      }
      _selectedIndex = null;
      _gameOver = false;
    });
  }

  Color _tileColor(String type) {
    if (type.startsWith('c')) return const Color(0xFFB3E5FC); // circles - light blue
    if (type.startsWith('b')) return const Color(0xFFC8E6C9); // bamboo - light green
    if (type.startsWith('w')) return const Color(0xFFFFF9C4); // winds - yellow
    if (type.startsWith('d')) return const Color(0xFFFFCDD2); // dragons - pink
    if (type.startsWith('f')) return const Color(0xFFE1BEE7); // flowers - purple
    if (type.startsWith('s')) return const Color(0xFFFFE0B2); // seasons - orange
    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mahjong Solitaire'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text('Wins: $_wins', style: const TextStyle(fontSize: 16)),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'New Game',
            onPressed: _newGame,
          ),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          const SizedBox(height: 8),
          Text('Tiles remaining: $_remaining',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          if (_won)
            const Text('You Win! 🎉',
                style: TextStyle(fontSize: 22, color: Colors.green, fontWeight: FontWeight.bold)),
          if (_gameOver && !_won)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: ElevatedButton.icon(
                onPressed: _shuffle,
                icon: const Icon(Icons.shuffle),
                label: const Text('No moves! Shuffle?'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              ),
            ),
          const SizedBox(height: 8),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: _cols,
                  crossAxisSpacing: 3,
                  mainAxisSpacing: 3,
                  childAspectRatio: 0.75,
                ),
                itemCount: _cols * _rows,
                itemBuilder: (context, index) {
                  final tile = _grid[index];
                  if (tile == null) {
                    return const SizedBox.shrink();
                  }
                  final free = _isFree(index);
                  final selected = _selectedIndex == index;
                  return GestureDetector(
                    onTap: free ? () => _onTileTap(index) : null,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      decoration: BoxDecoration(
                        color: selected
                            ? Colors.amber
                            : free
                                ? _tileColor(tile.type)
                                : _tileColor(tile.type).withAlpha(140),
                        border: Border.all(
                          color: selected
                              ? Colors.orange
                              : free
                                  ? Colors.grey.shade600
                                  : Colors.grey.shade300,
                          width: selected ? 2.5 : 1,
                        ),
                        borderRadius: BorderRadius.circular(4),
                        boxShadow: free
                            ? [
                                BoxShadow(
                                  color: Colors.black.withAlpha(50),
                                  blurRadius: 2,
                                  offset: const Offset(1, 1),
                                )
                              ]
                            : null,
                      ),
                      child: Center(
                        child: FittedBox(
                          child: Text(
                            tile.symbol,
                            style: TextStyle(
                              fontSize: 20,
                              color: free ? Colors.black87 : Colors.black38,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: _newGame,
            child: const Text('New Game'),
          ),
          const SizedBox(height: 12),
        ],
      ),
        ),
    );
  }
}
