import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _words = [
  'FLUTTER', 'WIDGET', 'STATE', 'BUILD', 'COLUMN',
  'RENDER', 'PAINT', 'STACK', 'ALIGN', 'THEME',
  'BORDER', 'CANVAS', 'FOCUS', 'ROUTE', 'SCROLL',
  'ASYNC', 'STREAM', 'FUTURE', 'ENUM', 'CLASS',
];

const _gridSize = 10;

class _GameScreenState extends State<GameScreen> {
  final Random _rng = Random();
  List<List<String>> _grid = [];
  List<String> _hiddenWords = [];
  List<Set<int>> _wordCells = [];
  Set<int> _foundCells = {};
  List<bool> _wordFound = [];
  bool _dragging = false;
  int? _dragStart;
  int? _dragEnd;
  int _elapsed = 0;
  int _bestTime = 0;
  bool _won = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _bestTime = prefs.getInt('game_20_bestscore') ?? 0;
    });
  }

  Future<void> _saveBest() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_20_bestscore', _bestTime);
  }

  void _newGame() {
    _timer?.cancel();
    final words = List<String>.from(_words)..shuffle(_rng);
    _hiddenWords = words.take(8).toList();
    _grid = List.generate(_gridSize, (_) => List.filled(_gridSize, ''));
    _wordCells = List.generate(_hiddenWords.length, (_) => {});
    _foundCells = {};
    _wordFound = List.filled(_hiddenWords.length, false);
    _dragging = false;
    _dragStart = null;
    _dragEnd = null;
    _elapsed = 0;
    _won = false;

    for (int w = 0; w < _hiddenWords.length; w++) {
      _placeWord(w, _hiddenWords[w]);
    }
    _fillRandom();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!_won) setState(() => _elapsed++);
    });
  }

  bool _placeWord(int wi, String word) {
    final directions = [
      [0, 1],
      [1, 0],
    ];
    final dirs = List.from(directions)..shuffle(_rng);
    for (final d in dirs) {
      final dr = d[0] as int;
      final dc = d[1] as int;
      final maxR = _gridSize - dr * (word.length - 1);
      final maxC = _gridSize - dc * (word.length - 1);
      if (maxR <= 0 || maxC <= 0) continue;
      final rows = List.generate(maxR, (i) => i)..shuffle(_rng);
      for (final r in rows) {
        final cols = List.generate(maxC, (i) => i)..shuffle(_rng);
        for (final c in cols) {
          bool ok = true;
          for (int i = 0; i < word.length; i++) {
            final cr = r + dr * i;
            final cc = c + dc * i;
            final existing = _grid[cr][cc];
            if (existing != '' && existing != word[i]) {
              ok = false;
              break;
            }
          }
          if (ok) {
            final cells = <int>{};
            for (int i = 0; i < word.length; i++) {
              final cr = r + dr * i;
              final cc = c + dc * i;
              _grid[cr][cc] = word[i];
              cells.add(cr * _gridSize + cc);
            }
            _wordCells[wi] = cells;
            return true;
          }
        }
      }
    }
    return false;
  }

  void _fillRandom() {
    const letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    for (int r = 0; r < _gridSize; r++) {
      for (int c = 0; c < _gridSize; c++) {
        if (_grid[r][c] == '') {
          _grid[r][c] = letters[_rng.nextInt(letters.length)];
        }
      }
    }
  }

  Set<int> _cellsOnLine(int startIdx, int endIdx) {
    final sr = startIdx ~/ _gridSize;
    final sc = startIdx % _gridSize;
    final er = endIdx ~/ _gridSize;
    final ec = endIdx % _gridSize;
    final dr = er - sr;
    final dc = ec - sc;
    final isDiag = false;
    if (!isDiag && dr != 0 && dc != 0) return {startIdx};
    final steps = max(dr.abs(), dc.abs());
    if (steps == 0) return {startIdx};
    final stepR = dr ~/ steps;
    final stepC = dc ~/ steps;
    final cells = <int>{};
    for (int i = 0; i <= steps; i++) {
      cells.add((sr + stepR * i) * _gridSize + (sc + stepC * i));
    }
    return cells;
  }

  void _onPanStart(int idx) {
    setState(() {
      _dragging = true;
      _dragStart = idx;
      _dragEnd = idx;
    });
  }

  void _onPanUpdate(int idx) {
    if (!_dragging) return;
    setState(() => _dragEnd = idx);
  }

  void _onPanEnd() {
    if (_dragStart == null || _dragEnd == null) return;
    final selected = _cellsOnLine(_dragStart!, _dragEnd!);
    final selectedStr = selected.map((c) => _grid[c ~/ _gridSize][c % _gridSize]).join();
    final revStr = selectedStr.split('').reversed.join();
    for (int w = 0; w < _hiddenWords.length; w++) {
      if (!_wordFound[w]) {
        if (selectedStr == _hiddenWords[w] || revStr == _hiddenWords[w]) {
          setState(() {
            _wordFound[w] = true;
            _foundCells.addAll(_wordCells[w]);
          });
          if (_wordFound.every((f) => f)) _onWin();
          break;
        }
      }
    }
    setState(() {
      _dragging = false;
      _dragStart = null;
      _dragEnd = null;
    });
  }

  void _onWin() {
    _timer?.cancel();
    _won = true;
    if (_bestTime == 0 || _elapsed < _bestTime) {
      _bestTime = _elapsed;
      _saveBest();
    }
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('You Win!'),
        content: Text('Time: ${_fmtTime(_elapsed)}\nBest: ${_fmtTime(_bestTime)}'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() => _newGame());
            },
            child: const Text('Play Again'),
          ),
        ],
      ),
    );
  }

  String _fmtTime(int s) => '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final selectedCells = (_dragStart != null && _dragEnd != null)
        ? _cellsOnLine(_dragStart!, _dragEnd!)
        : <int>{};

    return Scaffold(
      appBar: AppBar(
        title: const Text('Word Search'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => setState(() => _newGame()),
          ),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Time: ${_fmtTime(_elapsed)}', style: const TextStyle(fontSize: 16)),
                Text('Best: ${_bestTime > 0 ? _fmtTime(_bestTime) : '--:--'}', style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),
          Expanded(
            child: LayoutBuilder(builder: (ctx, constraints) {
              final size = min(constraints.maxWidth, constraints.maxHeight);
              final cellSize = size / _gridSize;
              return GestureDetector(
                onPanStart: (d) {
                  final col = (d.localPosition.dx / cellSize).floor().clamp(0, _gridSize - 1);
                  final row = (d.localPosition.dy / cellSize).floor().clamp(0, _gridSize - 1);
                  _onPanStart(row * _gridSize + col);
                },
                onPanUpdate: (d) {
                  final col = (d.localPosition.dx / cellSize).floor().clamp(0, _gridSize - 1);
                  final row = (d.localPosition.dy / cellSize).floor().clamp(0, _gridSize - 1);
                  _onPanUpdate(row * _gridSize + col);
                },
                onPanEnd: (_) => _onPanEnd(),
                child: SizedBox(
                  width: size,
                  height: size,
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _gridSize * _gridSize,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: _gridSize),
                    itemBuilder: (ctx, idx) {
                      final isFound = _foundCells.contains(idx);
                      final isSelected = selectedCells.contains(idx);
                      Color bg = Colors.transparent;
                      if (isFound) bg = Colors.green.withValues(alpha: 0.5);
                      if (isSelected) bg = Colors.blue.withValues(alpha: 0.5);
                      return Container(
                        margin: const EdgeInsets.all(1),
                        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(4)),
                        child: Center(
                          child: Text(
                            _grid[idx ~/ _gridSize][idx % _gridSize],
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: cellSize * 0.45,
                              color: isFound || isSelected ? Colors.white : Colors.white70,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              );
            }),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Wrap(
              spacing: 8,
              runSpacing: 4,
              children: List.generate(_hiddenWords.length, (i) {
                return Chip(
                  label: Text(
                    _hiddenWords[i],
                    style: TextStyle(
                      decoration: _wordFound[i] ? TextDecoration.lineThrough : null,
                      color: _wordFound[i] ? Colors.grey : Colors.white,
                    ),
                  ),
                  backgroundColor: _wordFound[i] ? Colors.green.shade900 : Colors.blueGrey.shade800,
                );
              }),
            ),
          ),
        ],
      ),
        ),
    );
  }
}
