import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Flow Free — connect matching dots without crossing.
///
/// Presentation only; the rules live in [FlowFreeGame].
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Connect each pair of matching dots and fill every square.',
  rules: [
    'Drag from one dot to its partner to draw a pipe.',
    'Pipes may not cross — drawing over another pipe cuts it short.',
    'Drag back along a pipe to undo part of it.',
    'The puzzle is solved only when every square is covered.',
  ],
  tips: [
    'Start with dots in corners and along edges — they have fewer routes.',
    'If a square can only be reached by one colour, that colour must use it.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_13_bestscore';

  late FlowFreeGame _game;

  /// Colour currently being dragged, if any.
  int? _dragging;

  int _solved = 0;

  @override
  void initState() {
    super.initState();
    _game = FlowFreeGame();
    _loadSolved();
  }

  Future<void> _loadSolved() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _solved = prefs.getInt(_bestScoreKey) ?? 0);
  }

  Future<void> _saveSolved() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, _solved);
  }

  void _newGame([FlowLevel? level]) {
    setState(() {
      if (level == null || level == _game.level) {
        _game.newGame();
      } else {
        _game = FlowFreeGame(level: level);
      }
      _dragging = null;
    });
  }

  /// Converts a local drag position to a board cell.
  Cell? _cellAt(Offset local, Size boardSize) {
    final cellSize = boardSize.width / _game.size;
    if (cellSize <= 0) return null;

    final cell = ((local.dy / cellSize).floor(), (local.dx / cellSize).floor());
    return _game.inBounds(cell) ? cell : null;
  }

  void _startDrag(Cell cell) {
    if (_game.isSolved) return;

    // Starting on a dot begins that colour; starting on a pipe picks it up.
    final color = _game.endpointColorAt(cell) ?? _game.pathColorAt(cell);
    if (color == null) return;

    setState(() {
      _dragging = color;
      if (_game.endpointColorAt(cell) == color) {
        _game.beginPath(color, cell);
      }
    });
  }

  void _continueDrag(Cell cell) {
    final color = _dragging;
    if (color == null) return;
    if (!_game.extendPath(color, cell)) return;

    GameFeel.tick();
    setState(() {});
  }

  void _endDrag() {
    final color = _dragging;
    if (color == null) return;

    setState(() {
      _game.endPath(color);
      _dragging = null;

      if (!_game.isSolved) return;

      GameFeel.success();
      _solved++;
      _saveSolved();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Flow Free',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.connectedCount > 0 && !_game.isSolved,
      actions: [
        PopupMenuButton<FlowLevel>(
          icon: const Icon(Icons.tune),
          tooltip: 'Difficulty',
          initialValue: _game.level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in FlowLevel.values)
              PopupMenuItem(
                value: level,
                child: Text('${level.label} · ${level.size}×${level.size}'),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.backspace_outlined),
          tooltip: 'Clear all pipes',
          onPressed: _game.isSolved ? null : () => setState(_game.clearAll),
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Pairs',
            value: '${_game.connectedCount}/${_game.colorCount}',
            highlighted: true,
          ),
          ScorePill(
            label: 'Filled',
            value: '${_game.filledCount}/${_game.size * _game.size}',
          ),
          ScorePill.number(
            label: 'Solved',
            value: _solved,
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'Every pipe connected',
              detail: 'Board filled with ${_game.colorCount} colours.',
              onPlayAgain: _newGame,
              playAgainLabel: 'Next Puzzle',
            )
          : null,
      body: _Board(
        game: _game,
        cellAt: _cellAt,
        onDragStart: _startDrag,
        onDragUpdate: _continueDrag,
        onDragEnd: _endDrag,
      ),
      footer: Text(
        'Drag from a dot to its matching pair.',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}

/// The draggable board.
class _Board extends StatelessWidget {
  final FlowFreeGame game;
  final Cell? Function(Offset local, Size boardSize) cellAt;
  final ValueChanged<Cell> onDragStart;
  final ValueChanged<Cell> onDragUpdate;
  final VoidCallback onDragEnd;

  const _Board({
    required this.game,
    required this.cellAt,
    required this.onDragStart,
    required this.onDragUpdate,
    required this.onDragEnd,
  });

  @override
  Widget build(BuildContext context) {
    return GameBoard(
      innerPadding: EdgeInsets.zero,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final boardSize = Size(constraints.maxWidth, constraints.maxHeight);

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onPanStart: (details) {
              final cell = cellAt(details.localPosition, boardSize);
              if (cell != null) onDragStart(cell);
            },
            onPanUpdate: (details) {
              final cell = cellAt(details.localPosition, boardSize);
              if (cell != null) onDragUpdate(cell);
            },
            onPanEnd: (_) => onDragEnd(),
            onPanCancel: onDragEnd,
            // A flow that has just joined rings out from both its ends.
            child: FreshBuilder<int>(
              items: {
                for (var c = 0; c < game.colorCount; c++)
                  if (game.paths[c].isNotEmpty) c,
              },
              duration: Motion.slow,
              builder: (context, fresh, t, child) => CustomPaint(
                painter: _FlowPainter(
                  game: game,
                  joined: fresh,
                  pulse: t,
                  gridColor: GameSurface.of(context).gridLine,
                  cellColor: GameSurface.of(context).cell,
                  ink: ComicInk.of(context),
                ),
                child: child,
              ),
              child: const SizedBox.expand(),
            ),
          );
        },
      ),
    );
  }
}

/// Draws the grid, the pipes, and the endpoint dots.
class _FlowPainter extends CustomPainter {
  /// Colours that have just joined, ringed as [pulse] goes 0 to 1.
  final Set<int> joined;
  final double pulse;

  final FlowFreeGame game;
  final Color gridColor;
  final Color cellColor;
  final ComicInk ink;

  const _FlowPainter({
    required this.ink,
    this.joined = const {},
    this.pulse = 1,
    required this.game,
    required this.gridColor,
    required this.cellColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / game.size;

    Offset centerOf(Cell c) => Offset((c.$2 + 0.5) * cell, (c.$1 + 0.5) * cell);

    final background = Paint()..color = cellColor;
    final grid = Paint()
      ..color = gridColor.withValues(alpha: 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (var r = 0; r < game.size; r++) {
      for (var c = 0; c < game.size; c++) {
        final rect = Rect.fromLTWH(c * cell, r * cell, cell, cell).deflate(1);
        final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(3));
        canvas.drawRRect(rrect, background);
        canvas.drawRRect(rrect, grid);
      }
    }

    // Pipes as thick rounded strokes, so corners read cleanly.
    for (var color = 0; color < game.colorCount; color++) {
      final path = game.paths[color];
      if (path.length < 2) continue;

      final line = Path()
        ..moveTo(centerOf(path.first).dx, centerOf(path.first).dy);
      for (final c in path.skip(1)) {
        line.lineTo(centerOf(c).dx, centerOf(c).dy);
      }

      // An inked pipe: the ink casing first, the colour inside it.
      Paint stroke(Color c, double width) => Paint()
        ..color = c
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      canvas.drawPath(line, stroke(ink.line, cell * 0.34 + 5));
      canvas.drawPath(line, stroke(GameColors.paletteAt(color), cell * 0.34));
    }

    // Endpoint dots sit above the pipes so they stay visible.
    for (var color = 0; color < game.colorCount; color++) {
      final (a, b) = game.endpoints[color];
      for (final dot in [a, b]) {
        ink.paintDisc(
          canvas,
          centerOf(dot),
          cell * 0.34,
          fill: GameColors.paletteAt(color),
          width: 2.5,
          depth: 2,
        );
        if (joined.contains(color) && pulse < 1) {
          canvas.drawCircle(
            centerOf(dot),
            cell * 0.32 * (1 + 0.8 * pulse),
            Paint()
              ..color = GameColors.paletteAt(
                color,
              ).withValues(alpha: 0.6 * (1 - pulse))
              ..style = PaintingStyle.stroke
              ..strokeWidth = 3,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(_FlowPainter oldDelegate) => true;
}
