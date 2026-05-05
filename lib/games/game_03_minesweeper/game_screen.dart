import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum _Level { easy, medium, hard }

class _Config {
  final int rows, cols, mines;
  const _Config(this.rows, this.cols, this.mines);
}

const _configs = {
  _Level.easy: _Config(9, 9, 10),
  _Level.medium: _Config(16, 16, 40),
  _Level.hard: _Config(16, 30, 99),
};

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  _Level _level = _Level.easy;
  late _Config _cfg;
  late List<bool> _mines;
  late List<bool> _revealed;
  late List<bool> _flagged;
  bool _started = false;
  bool _dead = false;
  bool _won = false;
  int _flagCount = 0;
  final _sw = Stopwatch();
  final _random = Random();
  int _bestTime = 0; // seconds, 0 = no best yet

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _bestTime = prefs.getInt('game_03_besttime') ?? 0);
  }

  Future<void> _saveBest(int secs) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_03_besttime', secs);
  }

  void _newGame() {
    _cfg = _configs[_level]!;
    final n = _cfg.rows * _cfg.cols;
    _mines = List.filled(n, false);
    _revealed = List.filled(n, false);
    _flagged = List.filled(n, false);
    _started = false;
    _dead = false;
    _won = false;
    _flagCount = 0;
    _sw.reset();
  }

  void _placeMines(int safeIdx) {
    final n = _cfg.rows * _cfg.cols;
    var placed = 0;
    while (placed < _cfg.mines) {
      final idx = _random.nextInt(n);
      if (!_mines[idx] && idx != safeIdx) {
        _mines[idx] = true;
        placed++;
      }
    }
  }

  int _adjacentMines(int idx) {
    int count = 0;
    final r = idx ~/ _cfg.cols, c = idx % _cfg.cols;
    for (var dr = -1; dr <= 1; dr++) {
      for (var dc = -1; dc <= 1; dc++) {
        if (dr == 0 && dc == 0) continue;
        final nr = r + dr, nc = c + dc;
        if (nr >= 0 && nr < _cfg.rows && nc >= 0 && nc < _cfg.cols) {
          if (_mines[nr * _cfg.cols + nc]) count++;
        }
      }
    }
    return count;
  }

  void _reveal(int idx) {
    if (_revealed[idx] || _flagged[idx]) return;
    _revealed[idx] = true;
    if (_mines[idx]) {
      _dead = true;
      _sw.stop();
      // reveal all mines
      for (var i = 0; i < _mines.length; i++) {
        if (_mines[i]) _revealed[i] = true;
      }
      return;
    }
    if (_adjacentMines(idx) == 0) {
      final r = idx ~/ _cfg.cols, c = idx % _cfg.cols;
      for (var dr = -1; dr <= 1; dr++) {
        for (var dc = -1; dc <= 1; dc++) {
          if (dr == 0 && dc == 0) continue;
          final nr = r + dr, nc = c + dc;
          if (nr >= 0 && nr < _cfg.rows && nc >= 0 && nc < _cfg.cols) {
            _reveal(nr * _cfg.cols + nc);
          }
        }
      }
    }
  }

  void _checkWon() {
    final n = _cfg.rows * _cfg.cols;
    for (var i = 0; i < n; i++) {
      if (!_mines[i] && !_revealed[i]) return;
    }
    _won = true;
    _sw.stop();
    final secs = _sw.elapsed.inSeconds;
    if (_bestTime == 0 || secs < _bestTime) {
      _bestTime = secs;
      _saveBest(secs);
    }
  }

  void _onTap(int idx) {
    if (_dead || _won || _flagged[idx] || _revealed[idx]) return;
    setState(() {
      if (!_started) {
        _placeMines(idx);
        _started = true;
        _sw
          ..reset()
          ..start();
      }
      _reveal(idx);
      _checkWon();
    });
  }

  void _onLongPress(int idx) {
    if (_dead || _won || _revealed[idx]) return;
    setState(() {
      if (_flagged[idx]) {
        _flagged[idx] = false;
        _flagCount--;
      } else {
        _flagged[idx] = true;
        _flagCount++;
      }
    });
  }

  Color _cellBg(int idx, ColorScheme cs) {
    if (_revealed[idx]) {
      if (_mines[idx]) return Colors.red.shade700;
      return cs.surfaceContainerHighest;
    }
    return cs.surfaceContainer;
  }

  Color _numberColor(int n) {
    const colors = [
      Colors.transparent,
      Color(0xFF1565C0),
      Color(0xFF2E7D32),
      Color(0xFFC62828),
      Color(0xFF1A237E),
      Color(0xFFB71C1C),
      Color(0xFF006064),
      Color(0xFF212121),
      Color(0xFF546E7A),
    ];
    return n >= 0 && n < colors.length ? colors[n] : Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final cellSize = (MediaQuery.of(context).size.width - 24) / _cfg.cols;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Minesweeper'),
        actions: [
          PopupMenuButton<_Level>(
            icon: const Icon(Icons.tune),
            initialValue: _level,
            onSelected: (l) => setState(() {
              _level = l;
              _newGame();
            }),
            itemBuilder: (_) => const [
              PopupMenuItem(value: _Level.easy, child: Text('Easy 9×9')),
              PopupMenuItem(value: _Level.medium, child: Text('Medium 16×16')),
              PopupMenuItem(value: _Level.hard, child: Text('Hard 16×30')),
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
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(children: [
                  const Icon(Icons.flag, color: Colors.red, size: 20),
                  const SizedBox(width: 4),
                  Text('${_cfg.mines - _flagCount}',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ]),
                if (_dead)
                  const Text('💀 Game Over',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                if (_won)
                  Text('🎉 You Win!${_bestTime > 0 ? "  Best: ${_bestTime}s" : ""}',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                _TimerWidget(sw: _sw, running: _started && !_dead && !_won),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: List.generate(_cfg.rows, (r) {
                      return Row(
                        children: List.generate(_cfg.cols, (c) {
                          final idx = r * _cfg.cols + c;
                          final adj = _revealed[idx] && !_mines[idx]
                              ? _adjacentMines(idx)
                              : 0;
                          return GestureDetector(
                            onTap: () => _onTap(idx),
                            onLongPress: () => _onLongPress(idx),
                            child: Container(
                              width: cellSize.clamp(24.0, 40.0),
                              height: cellSize.clamp(24.0, 40.0),
                              margin: const EdgeInsets.all(1),
                              decoration: BoxDecoration(
                                color: _cellBg(idx, cs),
                                borderRadius: BorderRadius.circular(3),
                                border: Border.all(
                                  color: cs.outline.withValues(alpha: 0.3),
                                  width: 0.5,
                                ),
                              ),
                              child: Center(
                                child: _revealed[idx]
                                    ? (_mines[idx]
                                        ? const Text('💣',
                                            style: TextStyle(fontSize: 14))
                                        : adj > 0
                                            ? Text(
                                                '$adj',
                                                style: TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.bold,
                                                  color: _numberColor(adj),
                                                ),
                                              )
                                            : null)
                                    : _flagged[idx]
                                        ? const Text('🚩',
                                            style: TextStyle(fontSize: 12))
                                        : null,
                              ),
                            ),
                          );
                        }),
                      );
                    }),
                  ),
                ),
              ),
            ),
          ),
          if (_dead || _won)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: FilledButton(
                onPressed: () => setState(_newGame),
                child: const Text('New Game'),
              ),
            ),
        ],
      ),
        ),
    );
  }
}

class _TimerWidget extends StatefulWidget {
  final Stopwatch sw;
  final bool running;

  const _TimerWidget({required this.sw, required this.running});

  @override
  State<_TimerWidget> createState() => _TimerWidgetState();
}

class _TimerWidgetState extends State<_TimerWidget>
    with SingleTickerProviderStateMixin {
  late final _ticker = createTicker((_) => setState(() {}));

  @override
  void initState() {
    super.initState();
    if (widget.running) _ticker.start();
  }

  @override
  void didUpdateWidget(_TimerWidget old) {
    super.didUpdateWidget(old);
    if (widget.running && !_ticker.isActive) {
      _ticker.start();
    } else if (!widget.running && _ticker.isActive) {
      _ticker.stop();
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final secs = widget.sw.elapsed.inSeconds;
    return Row(children: [
      const Icon(Icons.timer_outlined, size: 18),
      const SizedBox(width: 4),
      Text('${secs}s',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    ]);
  }
}
