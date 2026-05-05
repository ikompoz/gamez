import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Thermometers puzzle: a grid with thermometer shapes.
// Mercury fills from the bulb end continuously. Row/col clue = # filled cells.

class _Thermo {
  final List<({int r, int c})> cells; // ordered bulb→tip
  _Thermo(this.cells);
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_53_wins';
  static const _n = 7;
  int _wins = 0;

  late List<_Thermo> _thermos;
  late List<int> _rowClues;
  late List<int> _colClues;
  // fill[i] = how many cells filled from bulb in thermo i (0..len)
  late List<int> _fill;
  // solution fill
  late List<int> _solFill;
  bool _won = false;

  final _rng = Random();

  @override
  void initState() {
    super.initState();
    _newGame();
    _loadWins();
  }

  Future<void> _loadWins() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _wins = prefs.getInt(_prefsKey) ?? 0);
  }

  Future<void> _incrementWins() async {
    final prefs = await SharedPreferences.getInstance();
    _wins++;
    await prefs.setInt(_prefsKey, _wins);
  }

  void _newGame() {
    _won = false;
    _generatePuzzle();
    _fill = List.filled(_thermos.length, 0);
  }

  void _generatePuzzle() {
    // Place ~8 thermometers of length 2-5 on a 7×7 grid
    final occupied = List.generate(_n, (_) => List.filled(_n, -1));
    _thermos = [];
    final dirs = [
      [0, 1], [1, 0], [0, -1], [-1, 0],
      [1, 1], [1, -1], [-1, 1], [-1, -1],
    ];
    const attempts = 200;
    int thermoIdx = 0;
    for (int attempt = 0; attempt < attempts && _thermos.length < 8; attempt++) {
      final r = _rng.nextInt(_n);
      final c = _rng.nextInt(_n);
      if (occupied[r][c] != -1) continue;
      final dir = dirs[_rng.nextInt(dirs.length)];
      final len = 2 + _rng.nextInt(3);
      final cells = <({int r, int c})>[];
      bool ok = true;
      for (int i = 0; i < len; i++) {
        final nr = r + dir[0] * i;
        final nc = c + dir[1] * i;
        if (nr < 0 || nr >= _n || nc < 0 || nc >= _n || occupied[nr][nc] != -1) {
          ok = false;
          break;
        }
        cells.add((r: nr, c: nc));
      }
      if (!ok) continue;
      for (final cell in cells) {
        occupied[cell.r][cell.c] = thermoIdx;
      }
      _thermos.add(_Thermo(cells));
      thermoIdx++;
    }
    // Assign random solution fills
    _solFill = List.generate(_thermos.length, (i) => _rng.nextInt(_thermos[i].cells.length + 1));
    // Compute clues
    _rowClues = List.filled(_n, 0);
    _colClues = List.filled(_n, 0);
    for (int i = 0; i < _thermos.length; i++) {
      final t = _thermos[i];
      for (int j = 0; j < _solFill[i]; j++) {
        _rowClues[t.cells[j].r]++;
        _colClues[t.cells[j].c]++;
      }
    }
  }

  void _tapThermo(int thermoIdx) {
    if (_won) return;
    setState(() {
      final maxFill = _thermos[thermoIdx].cells.length;
      _fill[thermoIdx] = (_fill[thermoIdx] + 1) % (maxFill + 1);
      _checkWin();
    });
  }

  void _checkWin() {
    for (int i = 0; i < _thermos.length; i++) {
      if (_fill[i] != _solFill[i]) return;
    }
    _won = true;
    _incrementWins();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thermometers'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text('Wins: $_wins', style: const TextStyle(fontSize: 16)),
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
          if (_won)
            Container(
              color: Colors.green,
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              child: const Text('Solved! 🌡️',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              'Tap thermometers to fill/empty. Row and column numbers show how many cells must be filled.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey[700]),
            ),
          ),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: _buildBoard(),
                ),
              ),
            ),
          ),
        ],
      ),
        ),
    );
  }

  Widget _buildBoard() {
    return LayoutBuilder(builder: (_, constraints) {
      final boardSize = constraints.maxWidth;
      final cell = boardSize / (_n + 1);
      final gridOffset = cell; // offset for clue labels

      // Build cell fill map
      final filled = List.generate(_n, (_) => List.filled(_n, false));
      final thermoOf = List.generate(_n, (_) => List.filled(_n, -1));
      for (int i = 0; i < _thermos.length; i++) {
        final t = _thermos[i];
        for (int j = 0; j < _fill[i]; j++) {
          filled[t.cells[j].r][t.cells[j].c] = true;
        }
        for (final c in t.cells) {
          thermoOf[c.r][c.c] = i;
        }
      }

      return Stack(
        children: [
          // Column clues
          for (int c = 0; c < _n; c++)
            Positioned(
              left: gridOffset + c * cell + cell / 4,
              top: 0,
              child: SizedBox(
                width: cell / 2,
                height: cell,
                child: Center(
                  child: Text('${_colClues[c]}',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                ),
              ),
            ),
          // Row clues
          for (int r = 0; r < _n; r++)
            Positioned(
              left: 0,
              top: gridOffset + r * cell + cell / 4,
              child: SizedBox(
                width: cell,
                height: cell / 2,
                child: Center(
                  child: Text('${_rowClues[r]}',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                ),
              ),
            ),
          // Cells
          for (int r = 0; r < _n; r++)
            for (int c = 0; c < _n; c++)
              Positioned(
                left: gridOffset + c * cell,
                top: gridOffset + r * cell,
                width: cell,
                height: cell,
                child: GestureDetector(
                  onTap: thermoOf[r][c] != -1 ? () => _tapThermo(thermoOf[r][c]) : null,
                  child: Container(
                    margin: const EdgeInsets.all(1),
                    decoration: BoxDecoration(
                      color: filled[r][c]
                          ? Colors.red[400]
                          : thermoOf[r][c] != -1
                              ? Colors.grey[200]
                              : Colors.white,
                      border: Border.all(
                        color: thermoOf[r][c] != -1 ? Colors.grey[600]! : Colors.grey[300]!,
                        width: thermoOf[r][c] != -1 ? 1.5 : 0.5,
                      ),
                      borderRadius: BorderRadius.circular(thermoOf[r][c] != -1 ? 6 : 2),
                    ),
                  ),
                ),
              ),
        ],
      );
    });
  }
}
