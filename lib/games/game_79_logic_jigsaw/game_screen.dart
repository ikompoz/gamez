import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Logic Jigsaw — place and turn pieces so every touching edge matches.
///
/// Presentation only; the rules live in [JigsawGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests so deals are predictable.
  final Random? random;

  /// Starting difficulty. Tests use this.
  final Difficulty? difficulty;

  const GameScreen({super.key, this.random, this.difficulty});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective:
      'Place and turn the pieces so that every pair of touching '
      'edges matches, with the flat edges all round the outside.',
  rules: [
    'Tap a piece to turn it a quarter clockwise.',
    'Drag a piece onto another to swap them — or long-press one, then tap '
        'where it should go.',
    'Edges match when they have the same colour and symbol.',
  ],
  tips: [
    'Pieces with two flat edges are corners; one flat edge, a side.',
    'Build the border first, then work inwards.',
  ],
);

/// Edge kinds: a colour and a symbol, so colour is never the only cue.
const _kindColors = [
  Color(0xFFE53935),
  Color(0xFF1E88E5),
  Color(0xFFFDD835),
  Color(0xFF43A047),
];
const _kindNames = [
  'red circle',
  'blue triangle',
  'yellow square',
  'green diamond',
];

class _GameScreenState extends State<GameScreen> {
  late JigsawGame _game;
  int _best = -1;
  bool _recorded = false;
  bool _usedHint = false;
  bool _checkWork = true;
  (int, int)? _held;

  @override
  void initState() {
    super.initState();
    _game = JigsawGame(
      difficulty: widget.difficulty ?? Difficulty.medium,
      random: widget.random,
    );
    _loadBest();
  }

  String get _bestKey => 'game_79_bestscore_${_game.difficulty.name}';

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _best = prefs.getInt(_bestKey) ?? -1);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey, value);
  }

  void _clear() {
    _recorded = false;
    _usedHint = false;
    _held = null;
  }

  void _newGame() => setState(() {
    _game.deal();
    _clear();
  });

  void _restart() => setState(() {
    _game.restart();
    _clear();
  });

  void _setDifficulty(Difficulty value) {
    if (value == _game.difficulty) return;
    setState(() {
      _game.setDifficulty(value);
      _clear();
      _best = -1;
    });
    _loadBest();
  }

  void _afterMove() {
    GameFeel.tick();
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    _held = null;
    GameFeel.success();
    if (_usedHint) return;
    if (_best < 0 || _game.moves < _best) {
      _best = _game.moves;
      _saveBest(_best);
    }
  }

  void _tap(int r, int c) {
    if (_game.isSolved) return;
    setState(() {
      final held = _held;
      if (held != null) {
        _held = null;
        if (held != (r, c) && _game.swap(held, (r, c))) _afterMove();
        return;
      }
      if (_game.rotate(r, c)) _afterMove();
    });
  }

  void _hold(int r, int c) {
    if (_game.isSolved) return;
    setState(() => _held = _held == (r, c) ? null : (r, c));
  }

  void _drop((int, int) from, (int, int) to) {
    setState(() {
      _held = null;
      if (_game.swap(from, to)) _afterMove();
    });
  }

  void _hint() => setState(() {
    if (_game.hint() == null) return;
    _usedHint = true;
    _held = null;
    _afterMove();
  });

  String get _status {
    if (_game.isSolved) return 'Every edge matches.';
    if (_held != null) return 'Tap where this piece should go.';
    if (_checkWork) {
      final wrong = _game.mismatches.length;
      final rough = _game.roughBorder.length;
      if (wrong + rough > 0) {
        return '$wrong ${wrong == 1 ? "edge does" : "edges do"} not match; '
            '$rough shaped ${rough == 1 ? "edge is" : "edges are"} on the '
            'border.';
      }
    }
    return 'Tap to turn, drag to swap.';
  }

  @override
  Widget build(BuildContext context) {
    final n = _game.size;
    final wrong = _checkWork && !_game.isSolved
        ? _game.mismatches
        : const <(int, int, int)>{};

    return GameScaffold(
      title: 'Logic Jigsaw',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      actions: [
        IconButton(
          icon: Icon(_checkWork ? Icons.visibility : Icons.visibility_off),
          tooltip: _checkWork ? 'Hide mismatches' : 'Show mismatches',
          onPressed: () => setState(() => _checkWork = !_checkWork),
        ),
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: 'Start this deal again',
          onPressed: _game.moves > 0 ? _restart : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: 'Moves',
            value: _game.moves,
            highlighted: true,
          ),
          ScorePill(
            label: 'Best',
            value: _best < 0 ? '—' : '$_best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'Solved in ${_game.moves} moves',
              detail: _usedHint
                  ? 'Not recorded — you used a hint'
                  : _game.difficulty.summary,
              isNewRecord: !_usedHint && _best == _game.moves,
              onPlayAgain: _newGame,
              playAgainLabel: 'New Puzzle',
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Insets.md),
            child: SegmentedButton<Difficulty>(
              segments: [
                for (final d in Difficulty.values)
                  ButtonSegment(value: d, label: Text(d.summary)),
              ],
              selected: {_game.difficulty},
              onSelectionChanged: (v) => _setDifficulty(v.first),
              showSelectedIcon: false,
            ),
          ),
          Expanded(
            child: GameBoard(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final side = min(constraints.maxWidth, constraints.maxHeight);
                  final cell = side / n;
                  return Center(
                    child: SizedBox(
                      width: side,
                      height: side,
                      child: Stack(
                        children: [
                          for (var r = 0; r < n; r++)
                            for (var c = 0; c < n; c++)
                              Positioned(
                                left: c * cell,
                                top: r * cell,
                                width: cell,
                                height: cell,
                                child: _Square(
                                  row: r,
                                  col: c,
                                  edges: _game.edgesAt(r, c),
                                  held: _held == (r, c),
                                  size: cell,
                                  onTap: () => _tap(r, c),
                                  onHold: () => _hold(r, c),
                                  onDrop: (from) => _drop(from, (r, c)),
                                ),
                              ),
                          IgnorePointer(
                            child: CustomPaint(
                              size: Size.square(side),
                              painter: _MismatchPainter(wrong, cell),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _status,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: Insets.xs),
          OutlinedButton.icon(
            onPressed: _game.isSolved ? null : _hint,
            icon: const Icon(Icons.lightbulb_outline, size: 18),
            label: const Text('Place a piece'),
          ),
        ],
      ),
    );
  }
}

String _describe(int kind) => kind == kFlat ? 'flat' : _kindNames[kind];

class _Square extends StatelessWidget {
  final int row;
  final int col;
  final Edges edges;
  final bool held;
  final double size;
  final VoidCallback onTap;
  final VoidCallback onHold;
  final ValueChanged<(int, int)> onDrop;

  const _Square({
    required this.row,
    required this.col,
    required this.edges,
    required this.held,
    required this.size,
    required this.onTap,
    required this.onHold,
    required this.onDrop,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final piece = _Turning(
      edges: edges,
      child: CustomPaint(
        size: Size.square(size),
        painter: _PiecePainter(edges: edges, flat: surface.cell, held: held),
      ),
    );

    return Semantics(
      label:
          'Row ${row + 1} column ${col + 1}, piece with '
          'north ${_describe(edges[0])}, east ${_describe(edges[1])}, '
          'south ${_describe(edges[2])}, west ${_describe(edges[3])}'
          '${held ? ", picked up" : ""}',
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      onLongPress: onHold,
      child: DragTarget<(int, int)>(
        onWillAcceptWithDetails: (d) => d.data != (row, col),
        onAcceptWithDetails: (d) => onDrop(d.data),
        builder: (context, candidates, _) => Draggable<(int, int)>(
          data: (row, col),
          feedback: Opacity(opacity: 0.85, child: piece),
          childWhenDragging: Opacity(opacity: 0.3, child: piece),
          child: GestureDetector(
            onTap: onTap,
            onLongPress: onHold,
            child: Container(
              foregroundDecoration: candidates.isNotEmpty
                  ? BoxDecoration(
                      border: Border.all(color: Colors.white, width: 3),
                    )
                  : null,
              child: piece,
            ),
          ),
        ),
      ),
    );
  }
}

/// Turns a piece the last quarter into place when its edges become the
/// old ones turned clockwise — so a tap visibly rotates the piece.
class _Turning extends StatefulWidget {
  final Edges edges;
  final Widget child;

  const _Turning({required this.edges, required this.child});

  @override
  State<_Turning> createState() => _TurningState();
}

class _TurningState extends State<_Turning>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: Motion.quick,
    value: 1,
  );

  @override
  void didUpdateWidget(_Turning old) {
    super.didUpdateWidget(old);
    if (listEquals(turned(old.edges, 1), widget.edges) &&
        !listEquals(old.edges, widget.edges)) {
      if (reduceMotion(context)) return;
      _c.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RotationTransition(
    turns: Tween(
      begin: -0.25,
      end: 0.0,
    ).animate(CurvedAnimation(parent: _c, curve: Motion.standard)),
    child: widget.child,
  );
}

class _PiecePainter extends CustomPainter {
  final Edges edges;
  final Color flat;
  final bool held;

  const _PiecePainter({
    required this.edges,
    required this.flat,
    required this.held,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final inset = w * 0.03;
    final rect = Rect.fromLTWH(inset, inset, w - inset * 2, w - inset * 2);
    final centre = rect.center;
    final corners = [
      rect.topLeft,
      rect.topRight,
      rect.bottomRight,
      rect.bottomLeft,
    ];

    for (var side = 0; side < 4; side++) {
      final a = corners[side];
      final b = corners[(side + 1) % 4];
      final kind = edges[side];
      final color = kind == kFlat
          ? flat
          : _kindColors[kind].withValues(alpha: 0.85);
      canvas.drawPath(
        Path()..addPolygon([a, b, centre], true),
        Paint()..color = color,
      );
      canvas.drawPath(
        Path()..addPolygon([a, b, centre], true),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = Colors.black26,
      );
      if (kind != kFlat) {
        _symbol(
          canvas,
          kind,
          Offset.lerp((a + b) / 2, centre, 0.42)!,
          w * 0.09,
        );
      }
    }
    if (held) {
      canvas.drawRect(
        rect,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4
          ..color = Colors.white,
      );
    }
  }

  void _symbol(Canvas canvas, int kind, Offset at, double r) {
    final paint = Paint()..color = Colors.white.withValues(alpha: 0.9);
    switch (kind) {
      case 0:
        canvas.drawCircle(at, r, paint);
      case 1:
        canvas.drawPath(
          Path()..addPolygon([
            at + Offset(0, -r),
            at + Offset(r, r * 0.8),
            at + Offset(-r, r * 0.8),
          ], true),
          paint,
        );
      case 2:
        canvas.drawRect(
          Rect.fromCenter(center: at, width: r * 1.7, height: r * 1.7),
          paint,
        );
      default:
        canvas.drawPath(
          Path()..addPolygon([
            at + Offset(0, -r * 1.2),
            at + Offset(r * 1.2, 0),
            at + Offset(0, r * 1.2),
            at + Offset(-r * 1.2, 0),
          ], true),
          paint,
        );
    }
  }

  @override
  bool shouldRepaint(_PiecePainter old) =>
      old.edges.join() != edges.join() || old.held != held || old.flat != flat;
}

class _MismatchPainter extends CustomPainter {
  final Set<(int, int, int)> wrong;
  final double cell;

  const _MismatchPainter(this.wrong, this.cell);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = GameColors.danger
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    for (final (r, c, side) in wrong) {
      if (side == 1) {
        final x = (c + 1) * cell;
        canvas.drawLine(
          Offset(x, r * cell + 4),
          Offset(x, (r + 1) * cell - 4),
          paint,
        );
      } else {
        final y = (r + 1) * cell;
        canvas.drawLine(
          Offset(c * cell + 4, y),
          Offset((c + 1) * cell - 4, y),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_MismatchPainter old) =>
      old.cell != cell ||
      old.wrong.length != wrong.length ||
      !old.wrong.containsAll(wrong);
}
