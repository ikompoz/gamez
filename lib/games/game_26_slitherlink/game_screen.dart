import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Slitherlink — draw one closed loop that satisfies every number.
///
/// Presentation only; the rules live in [SlitherlinkGame].
class GameScreen extends StatefulWidget {
  /// Seeded deal, injected by tests so a board is reproducible.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Draw a single closed loop along the dots.',
  rules: [
    'Tap between two dots to cycle: nothing → line → cross → nothing.',
    'A number says how many of that cell’s four sides the loop uses.',
    'The loop never branches or crosses itself.',
    'All the lines must form one loop, not several.',
  ],
  tips: [
    'A 0 means none of its sides are used — cross all four straight away.',
    'Crosses are as useful as lines: ruling an edge out narrows the rest.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_26_bestscore';

  late SlitherlinkGame _game;
  SlitherLevel _level = SlitherLevel.easy;

  /// Boards completed, persisted across sessions.
  int _solvedCount = 0;

  /// Counted once per board, so replaying does not inflate the total.
  bool _counted = false;

  @override
  void initState() {
    super.initState();
    _game = SlitherlinkGame(level: _level, random: widget.random);
    _loadBest();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _solvedCount = prefs.getInt(_bestScoreKey) ?? 0);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _newGame([SlitherLevel? level]) {
    setState(() {
      if (level != null && level != _level) {
        _level = level;
        _game = SlitherlinkGame(level: _level, random: widget.random);
      } else {
        _game.newGame();
      }
      _counted = false;
    });
  }

  void _onEdgeTap(Edge edge) {
    if (!_game.cycle(edge)) return;

    GameFeel.tick();
    setState(_recordIfSolved);
  }

  void _onHint() {
    if (!_game.applyHint()) return;

    GameFeel.tap();
    setState(_recordIfSolved);
  }

  void _recordIfSolved() {
    if (!_game.isSolved || _counted) return;

    _counted = true;
    GameFeel.success();
    _solvedCount++;
    _saveBest(_solvedCount);
  }

  /// What is still wrong, ordered by what a player can act on soonest.
  String get _status {
    final violations = _game.violations();
    if (violations.isEmpty) return 'Solved';

    if (violations.contains(SlitherViolation.empty)) {
      return 'Tap between two dots to draw a line.';
    }
    if (violations.contains(SlitherViolation.branch)) {
      return 'A dot has more than two lines.';
    }
    if (violations.contains(SlitherViolation.wrongClue)) {
      return 'A number does not match its sides.';
    }
    if (violations.contains(SlitherViolation.looseEnd)) {
      return 'The line has a loose end.';
    }
    return 'There is more than one loop.';
  }

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Slitherlink',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.drawnCount > 0 && !_game.isSolved,
      actions: [
        PopupMenuButton<SlitherLevel>(
          icon: const Icon(Icons.tune),
          tooltip: 'Board size',
          initialValue: _level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in SlitherLevel.values)
              PopupMenuItem(
                value: level,
                child: Text('${level.label} · ${level.size}×${level.size}'),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: 'Draw one line',
          onPressed: _game.isSolved ? null : _onHint,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Lines',
            value: '${_game.drawnCount}',
            highlighted: true,
          ),
          ScorePill(label: 'Needed', value: '${_game.requiredCount}'),
          ScorePill(
            label: 'Solved',
            value: '$_solvedCount',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'One clean loop',
              onPlayAgain: _newGame,
              playAgainLabel: 'New Board',
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.lg),
        child: _Lattice(game: _game, onEdgeTap: _onEdgeTap),
      ),
      footer: Text(
        _status,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}

/// The dot lattice, its clues, and the drawn loop.
///
/// Painted as one surface with a single hit-test rather than a widget per
/// edge: edges are thin, so each needs a generous tap zone around it, and
/// those zones overlap.
class _Lattice extends StatelessWidget {
  final SlitherlinkGame game;
  final ValueChanged<Edge> onEdgeTap;

  const _Lattice({required this.game, required this.onEdgeTap});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return AspectRatio(
      aspectRatio: 1,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final n = game.size;
          final step = constraints.maxWidth / n;

          Edge? edgeAt(Offset position) {
            // Work out which cell the touch landed in, then which of its
            // four sides is nearest.
            final col = (position.dx / step).floor().clamp(0, n - 1);
            final row = (position.dy / step).floor().clamp(0, n - 1);

            final dx = position.dx - col * step;
            final dy = position.dy - row * step;

            final distances = <Edge, double>{
              Edge(EdgeKind.horizontal, (row, col)): dy,
              Edge(EdgeKind.horizontal, (row + 1, col)): step - dy,
              Edge(EdgeKind.vertical, (row, col)): dx,
              Edge(EdgeKind.vertical, (row, col + 1)): step - dx,
            };

            var best = distances.entries.first;
            for (final entry in distances.entries) {
              if (entry.value < best.value) best = entry;
            }

            // Taps well inside a cell hit nothing, so a stray touch does
            // not draw a line the player did not mean.
            return best.value <= step * 0.34 ? best.key : null;
          }

          return GestureDetector(
            // Each square or edge carries its own labelled node; the board-wide
            // detector would only add an unlabelled tap for screen readers.
            excludeFromSemantics: true,
            onTapDown: (details) {
              final edge = edgeAt(details.localPosition);
              if (edge != null) onEdgeTap(edge);
            },
            // A line just drawn grows from its first dot.
            child: FreshBuilder<Edge>(
              items: {
                for (final e in game.allEdges)
                  if (game.markAt(e) == EdgeMark.line) e,
              },
              builder: (context, fresh, t, child) => CustomPaint(
                painter: _LatticePainter(
                  game: game,
                  fresh: fresh,
                  grow: t,
                  dotColor: ComicInk.of(context).line,
                  casingColor: ComicInk.of(context).line,
                  lineColor: scheme.primary,
                  crossColor: scheme.onSurfaceVariant.withValues(alpha: 0.5),
                  clueColor: scheme.onSurface,
                  satisfiedColor: GameColors.success,
                  brokenColor: GameColors.danger,
                  textDirection: Directionality.of(context),
                ),
                child: child,
              ),
              child: _EdgeSemantics(game: game, onEdgeTap: onEdgeTap),
            ),
          );
        },
      ),
    );
  }
}

/// Per-edge semantics so screen readers can address individual edges, which
/// a single painted surface would otherwise hide.
class _EdgeSemantics extends StatelessWidget {
  final SlitherlinkGame game;
  final ValueChanged<Edge> onEdgeTap;

  const _EdgeSemantics({required this.game, required this.onEdgeTap});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        for (final edge in game.allEdges)
          Semantics(
            label: _describe(edge),
            button: true,
            excludeSemantics: true,
            onTap: () => onEdgeTap(edge),
            child: const SizedBox.shrink(),
          ),
      ],
    );
  }

  String _describe(Edge edge) {
    final orientation = edge.kind == EdgeKind.horizontal ? 'across' : 'down';
    final state = switch (game.markAt(edge)) {
      EdgeMark.none => 'blank',
      EdgeMark.line => 'line',
      EdgeMark.cross => 'crossed',
    };

    return 'Edge $orientation from row ${edge.from.$1 + 1}, '
        'column ${edge.from.$2 + 1}, $state';
  }
}

/// Draws the dots, clues, lines and crosses.
class _LatticePainter extends CustomPainter {
  /// Lines just drawn, shown [grow] of the way from their first dot.
  final Set<Edge> fresh;
  final double grow;

  final SlitherlinkGame game;
  final Color dotColor;
  final Color lineColor;
  final Color crossColor;
  final Color clueColor;
  final Color satisfiedColor;
  final Color brokenColor;
  final TextDirection textDirection;

  const _LatticePainter({
    this.fresh = const {},
    this.grow = 1,
    required this.game,
    required this.dotColor,
    required this.lineColor,
    required this.crossColor,
    required this.clueColor,
    required this.satisfiedColor,
    required this.brokenColor,
    required this.textDirection,
    required this.casingColor,
  });

  /// The ink around the loop.
  final Color casingColor;

  @override
  void paint(Canvas canvas, Size size) {
    final n = game.size;
    final step = size.width / n;

    Offset dotAt(int row, int col) => Offset(col * step, row * step);

    // Clue numbers, coloured by whether they are met, so progress shows
    // without counting sides by eye.
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        final clue = game.clueAt(r, c);
        if (clue == null) continue;

        final color = game.isClueBroken(r, c)
            ? brokenColor
            : game.isClueSatisfied(r, c)
            ? satisfiedColor
            : clueColor;

        final painter = TextPainter(
          text: TextSpan(
            text: '$clue',
            style: AppTypography.numeric(
              size: step * 0.46,
              color: color,
              weight: FontWeight.w900,
            ),
          ),
          textDirection: textDirection,
        )..layout();

        painter.paint(
          canvas,
          Offset(
            (c + 0.5) * step - painter.width / 2,
            (r + 0.5) * step - painter.height / 2,
          ),
        );
      }
    }

    // The loop is inked: an ink casing first, its colour inside.
    final casingPaint = Paint()
      ..color = casingColor
      ..strokeWidth = step * 0.09 + 5
      ..strokeCap = StrokeCap.round;
    final linePaint = Paint()
      ..color = lineColor
      ..strokeWidth = step * 0.09
      ..strokeCap = StrokeCap.round;

    for (final paint in [casingPaint, linePaint]) {
      for (final edge in game.allEdges) {
        if (game.markAt(edge) != EdgeMark.line) continue;

        final from = dotAt(edge.from.$1, edge.from.$2);
        final to = dotAt(edge.to.$1, edge.to.$2);
        canvas.drawLine(
          from,
          fresh.contains(edge) ? Offset.lerp(from, to, grow)! : to,
          paint,
        );
      }
    }

    // Crosses, drawn small at the midpoint of the edge they rule out.
    final crossPaint = Paint()
      ..color = crossColor
      ..strokeWidth = step * 0.045
      ..strokeCap = StrokeCap.round;

    for (final edge in game.allEdges) {
      if (game.markAt(edge) != EdgeMark.cross) continue;

      final from = dotAt(edge.from.$1, edge.from.$2);
      final to = dotAt(edge.to.$1, edge.to.$2);
      final mid = Offset((from.dx + to.dx) / 2, (from.dy + to.dy) / 2);
      final arm = step * 0.07;

      canvas.drawLine(
        mid.translate(-arm, -arm),
        mid.translate(arm, arm),
        crossPaint,
      );
      canvas.drawLine(
        mid.translate(arm, -arm),
        mid.translate(-arm, arm),
        crossPaint,
      );
    }

    // Dots last, so they sit on top of the lines.
    final dotPaint = Paint()..color = dotColor;
    for (var r = 0; r <= n; r++) {
      for (var c = 0; c <= n; c++) {
        canvas.drawCircle(dotAt(r, c), step * 0.065, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(_LatticePainter oldDelegate) => true;
}
