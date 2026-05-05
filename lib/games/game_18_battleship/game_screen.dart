import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

enum _CellState { empty, ship, hit, miss }

enum _GamePhase { playing, won, lost }

class _Ship {
  final int length;
  final List<_Pos> cells;
  _Ship({required this.length, required this.cells});
  bool get sunk => cells.every((p) => p.hit);
}

class _Pos {
  final int r, c;
  bool hit;
  _Pos(this.r, this.c) : hit = false;
  @override
  bool operator ==(Object other) => other is _Pos && other.r == r && other.c == c;
  @override
  int get hashCode => r * 10 + c;
}

class _GameScreenState extends State<GameScreen> {
  static const int _size = 10;
  static const List<int> _shipLengths = [5, 4, 3, 3, 2];

  final _rng = Random();

  late List<List<_CellState>> _playerGrid;
  late List<List<_CellState>> _enemyGrid;
  late List<_Ship> _playerShips;
  late List<_Ship> _enemyShips;

  final List<_Pos> _aiHitQueue = [];
  final List<_Pos> _aiShotHistory = [];

  int _wins = 0;
  _GamePhase _phase = _GamePhase.playing;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _wins = prefs.getInt('game_18_bestscore') ?? 0);
  }

  Future<void> _saveBest() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_18_bestscore', _wins);
  }

  List<List<_CellState>> _emptyGrid() =>
      List.generate(_size, (_) => List.filled(_size, _CellState.empty));

  List<_Ship> _placeShips(List<List<_CellState>> grid) {
    final ships = <_Ship>[];
    for (final len in _shipLengths) {
      while (true) {
        final horiz = _rng.nextBool();
        final r = _rng.nextInt(horiz ? _size : _size - len + 1);
        final c = _rng.nextInt(horiz ? _size - len + 1 : _size);
        final cells = <_Pos>[];
        bool ok = true;
        for (int i = 0; i < len; i++) {
          final nr = horiz ? r : r + i;
          final nc = horiz ? c + i : c;
          if (grid[nr][nc] == _CellState.ship) {
            ok = false;
            break;
          }
          cells.add(_Pos(nr, nc));
        }
        if (!ok) continue;
        for (final p in cells) { grid[p.r][p.c] = _CellState.ship; }
        ships.add(_Ship(length: len, cells: cells));
        break;
      }
    }
    return ships;
  }

  void _newGame() {
    _playerGrid = _emptyGrid();
    _enemyGrid = _emptyGrid();
    _playerShips = _placeShips(_playerGrid);
    _enemyShips = _placeShips(_enemyGrid);
    _aiHitQueue.clear();
    _aiShotHistory.clear();
    setState(() => _phase = _GamePhase.playing);
  }

  void _fireAt(int r, int c) {
    if (_phase != _GamePhase.playing) return;
    if (_enemyGrid[r][c] == _CellState.hit || _enemyGrid[r][c] == _CellState.miss) return;

    setState(() {
      final isHit = _enemyGrid[r][c] == _CellState.ship;
      _enemyGrid[r][c] = isHit ? _CellState.hit : _CellState.miss;
      if (isHit) {
        for (final ship in _enemyShips) {
          for (final cell in ship.cells) {
            if (cell.r == r && cell.c == c) cell.hit = true;
          }
        }
      }
      if (_enemyShips.every((s) => s.sunk)) {
        _phase = _GamePhase.won;
        _wins++;
        _saveBest();
        return;
      }
    });

    if (_phase == _GamePhase.playing) _aiTurn();
  }

  void _aiTurn() {
    _Pos target;
    if (_aiHitQueue.isNotEmpty) {
      target = _aiHitQueue.removeAt(0);
      while (_aiShotHistory.contains(target) && _aiHitQueue.isNotEmpty) {
        target = _aiHitQueue.removeAt(0);
      }
      if (_aiShotHistory.contains(target)) {
        target = _randomAiShot();
      }
    } else {
      target = _randomAiShot();
    }

    _aiShotHistory.add(target);
    final r = target.r;
    final c = target.c;

    setState(() {
      final isHit = _playerGrid[r][c] == _CellState.ship;
      _playerGrid[r][c] = isHit ? _CellState.hit : _CellState.miss;
      if (isHit) {
        for (final ship in _playerShips) {
          for (final cell in ship.cells) {
            if (cell.r == r && cell.c == c) cell.hit = true;
          }
        }
        for (final d in [[-1, 0], [1, 0], [0, -1], [0, 1]]) {
          final nr = r + d[0];
          final nc = c + d[1];
          if (nr >= 0 && nr < _size && nc >= 0 && nc < _size) {
            final p = _Pos(nr, nc);
            if (!_aiShotHistory.contains(p) && !_aiHitQueue.contains(p)) {
              _aiHitQueue.add(p);
            }
          }
        }
      }
      if (_playerShips.every((s) => s.sunk)) {
        _phase = _GamePhase.lost;
      }
    });
  }

  _Pos _randomAiShot() {
    _Pos p;
    do {
      p = _Pos(_rng.nextInt(_size), _rng.nextInt(_size));
    } while (_aiShotHistory.contains(p));
    return p;
  }

  int get _enemyShipsRemaining => _enemyShips.where((s) => !s.sunk).length;
  int get _playerShipsRemaining => _playerShips.where((s) => !s.sunk).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Battleship'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text('Wins: $_wins', style: const TextStyle(color: Colors.white)),
            ),
          ),
          IconButton(icon: const Icon(Icons.refresh), onPressed: _newGame),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: _phase != _GamePhase.playing
          ? _buildResultOverlay()
          : SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  _buildLabel('Enemy Fleet', 'Ships remaining: $_enemyShipsRemaining', Colors.red.shade300),
                  const SizedBox(height: 6),
                  _buildGrid(_enemyGrid, isEnemy: true),
                  const SizedBox(height: 16),
                  _buildLabel('Your Fleet', 'Ships remaining: $_playerShipsRemaining', Colors.blue.shade300),
                  const SizedBox(height: 6),
                  _buildGrid(_playerGrid, isEnemy: false),
                ],
              ),
            ),
      ),
    );
  }

  Widget _buildResultOverlay() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _phase == _GamePhase.won ? '🎉 You Win!' : '💀 You Lose!',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: _phase == _GamePhase.won ? Colors.green : Colors.red,
            ),
          ),
          const SizedBox(height: 16),
          Text('Total Wins: $_wins', style: const TextStyle(fontSize: 18, color: Colors.white70)),
          const SizedBox(height: 24),
          ElevatedButton(onPressed: _newGame, child: const Text('Play Again')),
        ],
      ),
    );
  }

  Widget _buildLabel(String title, String sub, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
        Text(sub, style: const TextStyle(fontSize: 13, color: Colors.white54)),
      ],
    );
  }

  Widget _buildGrid(List<List<_CellState>> grid, {required bool isEnemy}) {
    return AspectRatio(
      aspectRatio: 1,
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: _size,
          mainAxisSpacing: 2,
          crossAxisSpacing: 2,
        ),
        itemCount: _size * _size,
        itemBuilder: (context, i) {
          final r = i ~/ _size;
          final c = i % _size;
          final cell = grid[r][c];
          return GestureDetector(
            onTap: isEnemy ? () => _fireAt(r, c) : null,
            child: Container(
              decoration: BoxDecoration(
                color: _cellColor(cell, isEnemy),
                borderRadius: BorderRadius.circular(2),
              ),
              child: Center(child: _cellWidget(cell)),
            ),
          );
        },
      ),
    );
  }

  Color _cellColor(_CellState cell, bool isEnemy) {
    switch (cell) {
      case _CellState.hit:
        return Colors.red.shade800;
      case _CellState.miss:
        return Colors.blueGrey.shade700;
      case _CellState.ship:
        return isEnemy ? const Color(0xFF1A2744) : Colors.blueGrey.shade600;
      case _CellState.empty:
        return const Color(0xFF1A2744);
    }
  }

  Widget? _cellWidget(_CellState cell) {
    switch (cell) {
      case _CellState.hit:
        return const Text('✕', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold));
      case _CellState.miss:
        return const Text('·', style: TextStyle(color: Colors.white54, fontSize: 14));
      default:
        return null;
    }
  }
}
