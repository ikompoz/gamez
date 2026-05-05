import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ── Piece definitions ───────────────────────────────────────────────────────

const _pieces = [
  // I
  [
    [(0, 0), (0, 1), (0, 2), (0, 3)],
    [(0, 0), (1, 0), (2, 0), (3, 0)],
  ],
  // O
  [
    [(0, 0), (0, 1), (1, 0), (1, 1)],
  ],
  // T
  [
    [(0, 0), (0, 1), (0, 2), (1, 1)],
    [(0, 0), (1, 0), (2, 0), (1, 1)],
    [(1, 0), (1, 1), (1, 2), (0, 1)],
    [(0, 1), (1, 1), (2, 1), (1, 0)],
  ],
  // S
  [
    [(0, 1), (0, 2), (1, 0), (1, 1)],
    [(0, 0), (1, 0), (1, 1), (2, 1)],
  ],
  // Z
  [
    [(0, 0), (0, 1), (1, 1), (1, 2)],
    [(0, 1), (1, 0), (1, 1), (2, 0)],
  ],
  // J
  [
    [(0, 0), (1, 0), (1, 1), (1, 2)],
    [(0, 0), (0, 1), (1, 0), (2, 0)],
    [(0, 0), (0, 1), (0, 2), (1, 2)],
    [(0, 1), (1, 1), (2, 0), (2, 1)],
  ],
  // L
  [
    [(0, 2), (1, 0), (1, 1), (1, 2)],
    [(0, 0), (1, 0), (2, 0), (2, 1)],
    [(0, 0), (0, 1), (0, 2), (1, 0)],
    [(0, 0), (0, 1), (1, 1), (2, 1)],
  ],
];

const _pieceColors = [
  Color(0xFF00BCD4), // I — cyan
  Color(0xFFFFEB3B), // O — yellow
  Color(0xFF9C27B0), // T — purple
  Color(0xFF4CAF50), // S — green
  Color(0xFFF44336), // Z — red
  Color(0xFF2196F3), // J — blue
  Color(0xFFFF9800), // L — orange
];

// ── State ────────────────────────────────────────────────────────────────────

class _Piece {
  final int type;
  int rotation;
  int row, col;

  _Piece({required this.type, required this.rotation, required this.row, required this.col});

  List<(int, int)> get cells {
    return _pieces[type][rotation % _pieces[type].length]
        .map((c) => (c.$1 + row, c.$2 + col))
        .toList();
  }

  _Piece copyWith({int? rotation, int? row, int? col}) => _Piece(
        type: type,
        rotation: rotation ?? this.rotation,
        row: row ?? this.row,
        col: col ?? this.col,
      );
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const int _rows = 20;
  static const int _cols = 10;

  late List<List<int>> _board; // -1 = empty, 0-6 = piece color index
  late _Piece _current;
  _Piece? _held;
  bool _holdUsed = false;
  late List<int> _bag;
  int _bagIndex = 0;
  bool _running = false;
  bool _over = false;
  int _score = 0;
  int _best = 0;
  int _lines = 0;
  int _level = 1;
  Timer? _timer;
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _best = prefs.getInt('game_05_bestscore') ?? 0);
  }

  Future<void> _saveBest() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_05_bestscore', _best);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _focusNode.dispose();
    super.dispose();
  }

  List<int> _newBag() {
    final bag = List.generate(7, (i) => i)..shuffle();
    return bag;
  }

  int _nextFromBag() {
    if (_bagIndex >= _bag.length) {
      _bag = _newBag();
      _bagIndex = 0;
    }
    return _bag[_bagIndex++];
  }

  _Piece _spawnPiece(int type) => _Piece(type: type, rotation: 0, row: 0, col: _cols ~/ 2 - 2);

  void _newGame() {
    _timer?.cancel();
    _board = List.generate(_rows, (_) => List.filled(_cols, -1));
    _bag = _newBag();
    _bagIndex = 0;
    _current = _spawnPiece(_nextFromBag());
    _held = null;
    _holdUsed = false;
    _running = false;
    _over = false;
    _score = 0;
    _lines = 0;
    _level = 1;
  }

  int get _dropIntervalMs {
    const intervals = [800, 720, 630, 550, 470, 380, 300, 220, 130, 100, 80];
    return intervals[(_level - 1).clamp(0, intervals.length - 1)];
  }

  void _startGame() {
    _running = true;
    _scheduleTimer();
  }

  void _scheduleTimer() {
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: _dropIntervalMs), () {
      if (!_running || _over) return;
      setState(() => _tryMove(1, 0));
      _scheduleTimer();
    });
  }

  bool _isValid(_Piece p) {
    for (final (r, c) in p.cells) {
      if (r < 0 || r >= _rows || c < 0 || c >= _cols) return false;
      if (_board[r][c] != -1) return false;
    }
    return true;
  }

  void _tryMove(int dr, int dc) {
    final moved = _current.copyWith(row: _current.row + dr, col: _current.col + dc);
    if (_isValid(moved)) {
      _current = moved;
    } else if (dr == 1 && dc == 0) {
      _lockPiece();
    }
  }

  void _tryRotate() {
    final rotated = _current.copyWith(rotation: _current.rotation + 1);
    if (_isValid(rotated)) {
      _current = rotated;
      return;
    }
    // wall kick: try ±1 col
    for (final kick in [-1, 1, -2, 2]) {
      final kicked = rotated.copyWith(col: rotated.col + kick);
      if (_isValid(kicked)) {
        _current = kicked;
        return;
      }
    }
  }

  void _hardDrop() {
    while (true) {
      final dropped = _current.copyWith(row: _current.row + 1);
      if (_isValid(dropped)) {
        _current = dropped;
        _score += 2;
      } else {
        break;
      }
    }
    _lockPiece();
    _scheduleTimer();
  }

  void _holdPiece() {
    if (_holdUsed) return;
    _holdUsed = true;
    final heldType = _held?.type;
    _held = _Piece(type: _current.type, rotation: 0, row: 0, col: 0);
    _current = _spawnPiece(heldType ?? _nextFromBag());
  }

  void _lockPiece() {
    for (final (r, c) in _current.cells) {
      if (r < 0) {
        _over = true;
        _running = false;
        _timer?.cancel();
        if (_score > _best) { _best = _score; _saveBest(); }
        return;
      }
      _board[r][c] = _current.type;
    }
    _clearLines();
    _holdUsed = false;
    _current = _spawnPiece(_nextFromBag());
    if (!_isValid(_current)) {
      _over = true;
      _running = false;
      _timer?.cancel();
      if (_score > _best) { _best = _score; _saveBest(); }
    }
  }

  void _clearLines() {
    final full = <int>[];
    for (var r = 0; r < _rows; r++) {
      if (_board[r].every((c) => c != -1)) full.add(r);
    }
    if (full.isEmpty) return;
    for (final r in full) {
      _board.removeAt(r);
      _board.insert(0, List.filled(_cols, -1));
    }
    _lines += full.length;
    const pts = [0, 100, 300, 500, 800];
    _score += pts[full.length.clamp(0, 4)] * _level;
    _level = (_lines ~/ 10) + 1;
  }

  _Piece get _ghost {
    var g = _current;
    while (true) {
      final next = g.copyWith(row: g.row + 1);
      if (_isValid(next)) {
        g = next;
      } else {
        break;
      }
    }
    return g;
  }

  void _handleKey(KeyEvent e) {
    if (e is! KeyDownEvent) return;
    if (_over) {
      if (e.logicalKey == LogicalKeyboardKey.space) setState(_newGame);
      return;
    }
    if (!_running) {
      if (e.logicalKey == LogicalKeyboardKey.space) setState(_startGame);
      return;
    }
    setState(() {
      switch (e.logicalKey) {
        case LogicalKeyboardKey.arrowLeft:
          _tryMove(0, -1);
        case LogicalKeyboardKey.arrowRight:
          _tryMove(0, 1);
        case LogicalKeyboardKey.arrowDown:
          _tryMove(1, 0);
          _score++;
        case LogicalKeyboardKey.arrowUp:
          _tryRotate();
        case LogicalKeyboardKey.space:
          _hardDrop();
        case LogicalKeyboardKey.keyC:
          _holdPiece();
        default:
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return KeyboardListener(
      focusNode: _focusNode..requestFocus(),
      onKeyEvent: _handleKey,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Tetris'),
          actions: [
            IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: () => setState(_newGame)),
          ],
        ),
        body: SafeArea(
          bottom: true,
          top: false,
          child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // side panel
            SizedBox(
              width: 70,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  children: [
                    _PanelLabel('HOLD'),
                    _MiniPiece(piece: _held, dim: _holdUsed),
                    const SizedBox(height: 16),
                    _PanelLabel('LEVEL'),
                    Text('$_level', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    _PanelLabel('LINES'),
                    Text('$_lines', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    _PanelLabel('SCORE'),
                    Text('$_score', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    _PanelLabel('BEST'),
                    Text('$_best', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            // board
            Expanded(
              child: Center(
                child: AspectRatio(
                  aspectRatio: _cols / _rows,
                  child: GestureDetector(
                    onTap: () {
                      if (_over) {
                        setState(_newGame);
                      } else if (!_running) {
                        setState(_startGame);
                      } else {
                        setState(_tryRotate);
                      }
                    },
                    onHorizontalDragEnd: (d) {
                      if (!_running) return;
                      setState(() => _tryMove(0, d.velocity.pixelsPerSecond.dx > 0 ? 1 : -1));
                    },
                    onVerticalDragEnd: (d) {
                      if (!_running) return;
                      if (d.velocity.pixelsPerSecond.dy > 0) setState(_hardDrop);
                    },
                    child: CustomPaint(
                      painter: _BoardPainter(
                        board: _board,
                        current: _current,
                        ghost: _ghost,
                        rows: _rows,
                        cols: _cols,
                        bgColor: cs.surfaceContainerHighest,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // right controls hint
            SizedBox(
              width: 70,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton.filledTonal(
                      icon: const Icon(Icons.rotate_right),
                      onPressed: () => _running ? setState(_tryRotate) : null,
                    ),
                    const SizedBox(height: 8),
                    IconButton.filledTonal(
                      icon: const Icon(Icons.vertical_align_bottom),
                      onPressed: () => _running ? setState(_hardDrop) : null,
                    ),
                    const SizedBox(height: 8),
                    IconButton.filledTonal(
                      icon: const Icon(Icons.swap_horiz),
                      tooltip: 'Hold (C)',
                      onPressed: () => _running ? setState(_holdPiece) : null,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
          ),
      ),
    );
  }
}

class _BoardPainter extends CustomPainter {
  final List<List<int>> board;
  final _Piece current;
  final _Piece ghost;
  final int rows, cols;
  final Color bgColor;

  _BoardPainter({
    required this.board,
    required this.current,
    required this.ghost,
    required this.rows,
    required this.cols,
    required this.bgColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cw = size.width / cols;
    final ch = size.height / rows;
    const gap = 1.0;
    const r = Radius.circular(2);

    canvas.drawRect(Offset.zero & size, Paint()..color = bgColor);

    // grid
    final gridPaint = Paint()..color = bgColor.withValues(alpha: 0.5);
    for (var row = 0; row < rows; row++) {
      for (var col = 0; col < cols; col++) {
        canvas.drawRect(
          Rect.fromLTWH(col * cw + gap, row * ch + gap, cw - gap * 2, ch - gap * 2),
          gridPaint,
        );
      }
    }

    // locked cells
    for (var row = 0; row < rows; row++) {
      for (var col = 0; col < cols; col++) {
        final t = board[row][col];
        if (t == -1) continue;
        _drawCell(canvas, row, col, cw, ch, gap, r, _pieceColors[t], 1.0);
      }
    }

    // ghost
    for (final (gr, gc) in ghost.cells) {
      _drawCell(canvas, gr, gc, cw, ch, gap, r,
          _pieceColors[current.type].withValues(alpha: 0.25), 0.25);
    }

    // current
    for (final (cr, cc) in current.cells) {
      _drawCell(canvas, cr, cc, cw, ch, gap, r, _pieceColors[current.type], 1.0);
    }
  }

  void _drawCell(Canvas canvas, int row, int col, double cw, double ch,
      double gap, Radius r, Color color, double alpha) {
    final rect =
        Rect.fromLTWH(col * cw + gap, row * ch + gap, cw - gap * 2, ch - gap * 2);
    canvas.drawRRect(RRect.fromRectAndRadius(rect, r), Paint()..color = color);
    if (alpha == 1.0) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect.deflate(1), r),
        Paint()
          ..color = Colors.white.withValues(alpha: 0.2)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
    }
  }

  @override
  bool shouldRepaint(_BoardPainter old) => true;
}

class _PanelLabel extends StatelessWidget {
  final String text;
  const _PanelLabel(this.text);

  @override
  Widget build(BuildContext context) => Text(
        text,
        style: const TextStyle(
            fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white54),
      );
}

class _MiniPiece extends StatelessWidget {
  final _Piece? piece;
  final bool dim;
  const _MiniPiece({required this.piece, required this.dim});

  @override
  Widget build(BuildContext context) {
    const size = 50.0;
    if (piece == null) {
      return SizedBox(width: size, height: size);
    }
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _MiniPiecePainter(piece: piece!, dim: dim),
      ),
    );
  }
}

class _MiniPiecePainter extends CustomPainter {
  final _Piece piece;
  final bool dim;
  const _MiniPiecePainter({required this.piece, required this.dim});

  @override
  void paint(Canvas canvas, Size size) {
    final cells = _pieces[piece.type][0];
    final minR = cells.map((c) => c.$1).reduce((a, b) => a < b ? a : b);
    final minC = cells.map((c) => c.$2).reduce((a, b) => a < b ? a : b);
    final maxR = cells.map((c) => c.$1).reduce((a, b) => a > b ? a : b);
    final maxC = cells.map((c) => c.$2).reduce((a, b) => a > b ? a : b);
    final gridW = maxC - minC + 1;
    final gridH = maxR - minR + 1;
    final cw = size.width / gridW.toDouble().clamp(1, 4);
    final ch = size.height / gridH.toDouble().clamp(1, 4);
    final color = _pieceColors[piece.type]
        .withValues(alpha: dim ? 0.3 : 1.0);
    final paint = Paint()..color = color;
    for (final (r, c) in cells) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
              (c - minC) * cw + 1, (r - minR) * ch + 1, cw - 2, ch - 2),
          const Radius.circular(2),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_MiniPiecePainter old) => true;
}
