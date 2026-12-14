import 'dart:async';
import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Euler Path — trace every line once without lifting the pen.
///
/// Presentation only; the rules live in [EulerGame].
class GameScreen extends StatefulWidget {
  final EulerDifficulty difficulty;

  /// Fixes the deals. Tests use this.
  final Random? random;

  const GameScreen({
    super.key,
    this.difficulty = EulerDifficulty.easy,
    this.random,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Draw over every line exactly once without lifting the pen.',
  rules: [
    'Touch a dot to put the pen down, then drag along the lines — or tap '
        'one ringed dot after another.',
    'A line can be drawn only once. Undo takes back the last line.',
    'If the lines left can no longer all be drawn, you are told at once.',
  ],
  tips: [
    'Count the lines at each dot. If two dots have an odd number, start '
        'at one of them — the drawing ends at the other.',
    'Avoid crossing a line that is the only way back to lines you have '
        'not drawn yet.',
  ],
);

String _clock(int s) => '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}';

class _GameScreenState extends State<GameScreen> {
  late final Random _random = widget.random ?? Random();
  late EulerDifficulty _difficulty = widget.difficulty;
  late EulerGame _game = _deal();
  final Map<EulerDifficulty, int> _bests = {};

  int _seconds = 0;
  bool _recorded = false;
  bool _usedHint = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _loadBests();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_game.isComplete || !_game.started) return;
      setState(() => _seconds++);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _bestKey(EulerDifficulty d) => 'game_89_besttime_${d.name}';

  Future<void> _loadBests() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      for (final d in EulerDifficulty.values) {
        final v = prefs.getInt(_bestKey(d));
        if (v != null) _bests[d] = v;
      }
    });
  }

  Future<void> _saveBest(EulerDifficulty d, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey(d), value);
  }

  EulerGame _deal() => EulerGame(
    makeDrawing(_difficulty, _random.nextInt(1 << 30)),
    random: _random,
  );

  void _clear() {
    _seconds = 0;
    _recorded = false;
    _usedHint = false;
  }

  void _newDrawing() => setState(() {
    _game = _deal();
    _clear();
  });

  /// Lifts the pen and wipes the lines, keeping the clock.
  void _reset() => setState(() => _game.reset());

  void _setDifficulty(EulerDifficulty d) {
    if (d == _difficulty) return;
    _difficulty = d;
    _newDrawing();
  }

  void _undo() => setState(() => _game.undo());

  void _after() {
    GameFeel.tick();
    if (!_game.isComplete || _recorded) return;
    _recorded = true;
    GameFeel.success();
    if (_usedHint) return;
    final best = _bests[_difficulty];
    if (best == null || _seconds < best) {
      _bests[_difficulty] = _seconds;
      _saveBest(_difficulty, _seconds);
    }
  }

  /// A dot touched by a tap or a drag. Returns whether anything happened.
  bool _touch(int dot) {
    if (_game.isComplete) return false;
    final changed = !_game.started ? _game.start(dot) : _game.move(dot);
    if (changed) setState(_after);
    return changed;
  }

  void _hint() => setState(() {
    if (_game.hint() == null) return;
    _usedHint = true;
    _after();
  });

  String get _status {
    final g = _game;
    if (g.isComplete) return 'Every line drawn!';
    if (!g.started) return 'Touch a dot to put the pen down.';
    if (g.isStuck) return 'No line left from this dot — undo.';
    if (!g.canFinish) {
      return 'The lines left can no longer all be drawn — undo.';
    }
    return '${g.linesLeft} lines left.';
  }

  @override
  Widget build(BuildContext context) {
    final game = _game;
    final best = _bests[_difficulty];
    final total = game.graph.lines.length;
    final trouble = game.started && !game.isComplete && !game.canFinish;

    return GameScaffold(
      title: 'Euler Path',
      rules: _rules,
      onRestart: _newDrawing,
      confirmRestart: game.drawn.isNotEmpty && !game.isComplete,
      actions: [
        IconButton(
          icon: const Icon(Icons.undo),
          tooltip: 'Undo',
          onPressed: game.started && !game.isComplete ? _undo : null,
        ),
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: 'Start this drawing again',
          onPressed: game.started && !game.isComplete ? _reset : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(label: 'Time', value: _clock(_seconds), highlighted: true),
          ScorePill(label: 'Lines', value: '${game.drawn.length}/$total'),
          ScorePill(
            label: 'Best',
            value: best == null ? '—' : _clock(best),
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: game.isComplete
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'Drawn in ${_clock(_seconds)}',
              detail: _usedHint
                  ? 'Not recorded — you used a hint'
                  : '${_difficulty.label}, ${_difficulty.summary}',
              isNewRecord: !_usedHint && best == _seconds,
              onPlayAgain: _newDrawing,
              playAgainLabel: 'New Drawing',
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Insets.md),
            child: SegmentedButton<EulerDifficulty>(
              segments: [
                for (final d in EulerDifficulty.values)
                  ButtonSegment(value: d, label: Text(d.label)),
              ],
              selected: {_difficulty},
              onSelectionChanged: (v) => _setDifficulty(v.first),
              showSelectedIcon: false,
            ),
          ),
          Expanded(
            child: GameBoard(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final g = game.graph;
                  final unit = min(
                    constraints.maxWidth / g.cols,
                    constraints.maxHeight / g.rows,
                  );
                  return Center(
                    child: SizedBox(
                      width: unit * g.cols,
                      height: unit * g.rows,
                      child: _Drawing(game: game, unit: unit, onTouch: _touch),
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
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: trouble || game.isStuck ? GameColors.danger : null,
            ),
          ),
          const SizedBox(height: Insets.xs),
          OutlinedButton.icon(
            onPressed: game.isComplete || trouble ? null : _hint,
            icon: const Icon(Icons.lightbulb_outline, size: 18),
            label: const Text('Hint'),
          ),
        ],
      ),
    );
  }
}

class _Drawing extends StatelessWidget {
  final EulerGame game;
  final double unit;
  final bool Function(int dot) onTouch;

  const _Drawing({
    required this.game,
    required this.unit,
    required this.onTouch,
  });

  Offset _at(int dot) {
    final (x, y) = game.graph.dots[dot];
    return Offset((x + 0.5) * unit, (y + 0.5) * unit);
  }

  /// The dot under [p], within [reach] lattice units.
  int? _dotAt(Offset p, double reach) {
    int? best;
    var bestD = reach * unit;
    for (var i = 0; i < game.graph.dots.length; i++) {
      final d = (_at(i) - p).distance;
      if (d <= bestD) {
        bestD = d;
        best = i;
      }
    }
    return best;
  }

  @override
  Widget build(BuildContext context) {
    final reach = game.reachable.toSet();
    final g = game.graph;
    return GestureDetector(
      // Each square or edge carries its own labelled node; the board-wide
      // detector would only add an unlabelled tap for screen readers.
      excludeFromSemantics: true,
      behavior: HitTestBehavior.opaque,
      dragStartBehavior: DragStartBehavior.down,
      onTapUp: (d) {
        final dot = _dotAt(d.localPosition, 0.45);
        if (dot != null) onTouch(dot);
      },
      onPanStart: (d) {
        final dot = _dotAt(d.localPosition, 0.45);
        if (dot != null && dot != game.pen) onTouch(dot);
      },
      // While dragging, a dot counts once the finger is well inside it, so
      // passing near a dot on the way to another does not draw to it.
      onPanUpdate: (d) {
        final dot = _dotAt(d.localPosition, 0.3);
        if (dot != null && dot != game.pen) onTouch(dot);
      },
      child: Stack(
        children: [
          SizedBox.expand(
            // The line just drawn grows from the dot the pen left.
            child: FreshBuilder<int>(
              items: game.drawn.toSet(),
              duration: Motion.quick,
              builder: (context, fresh, t, _) => CustomPaint(
                painter: _DrawingPainter(
                  game: game,
                  unit: unit,
                  drawn: game.drawn.length,
                  grow: fresh.isEmpty ? 1 : t,
                  ink: ComicInk.of(context).line,
                  // The pen's trail is comic blue, kept apart from the red
                  // of a mistake.
                  trace: GameColors.info,
                  paper: GameSurface.of(context).cell,
                ),
              ),
            ),
          ),
          for (var i = 0; i < g.dots.length; i++)
            Positioned(
              left: _at(i).dx - unit * 0.3,
              top: _at(i).dy - unit * 0.3,
              width: unit * 0.6,
              height: unit * 0.6,
              child: Semantics(
                label:
                    'Dot ${i + 1}, ${game.linesLeftAt(i)} of '
                    '${g.degree[i]} lines left'
                    '${game.pen == i ? ", pen here" : ""}'
                    '${reach.contains(i) ? ", can draw to" : ""}',
                button: true,
                excludeSemantics: true,
                onTap: () => onTouch(i),
                child: const SizedBox.expand(),
              ),
            ),
        ],
      ),
    );
  }
}

class _DrawingPainter extends CustomPainter {
  final EulerGame game;
  final double unit;

  /// How many lines are drawn, so a repaint follows each move.
  final int drawn;

  /// How far the newest line is drawn, 0 to 1.
  final double grow;
  final Color ink;
  final Color trace;
  final Color paper;

  _DrawingPainter({
    required this.game,
    required this.unit,
    required this.drawn,
    this.grow = 1,
    required this.ink,
    required this.trace,
    required this.paper,
  });

  Offset _at(int dot) {
    final (x, y) = game.graph.dots[dot];
    return Offset((x + 0.5) * unit, (y + 0.5) * unit);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final g = game.graph;
    final open = Paint()
      ..color = ink.withValues(alpha: 0.35)
      ..strokeWidth = max(2.0, unit * 0.05)
      ..strokeCap = StrokeCap.round;
    final done = Paint()
      ..color = trace
      ..strokeWidth = max(4.0, unit * 0.11)
      ..strokeCap = StrokeCap.round;
    // A drawn line is inked: an ink stroke with the trail laid inside it.
    final doneLine = Paint()
      ..color = ink
      ..strokeWidth = done.strokeWidth + 4
      ..strokeCap = StrokeCap.round;

    for (var i = 0; i < g.lines.length; i++) {
      if (game.isUsed(i)) continue;
      canvas.drawLine(_at(g.lines[i].$1), _at(g.lines[i].$2), open);
    }
    final order = game.drawn;
    final trail = game.trail;
    for (var k = 0; k < order.length; k++) {
      final i = order[k];
      if (k == order.length - 1 && grow < 1) {
        // Drawn from the dot the pen left towards where it is now.
        final from = _at(trail[trail.length - 2]);
        final to = _at(trail.last);
        final tip = Offset.lerp(from, to, grow)!;
        canvas.drawLine(from, to, open);
        canvas.drawLine(from, tip, doneLine);
        canvas.drawLine(from, tip, done);
      } else {
        canvas.drawLine(_at(g.lines[i].$1), _at(g.lines[i].$2), doneLine);
        canvas.drawLine(_at(g.lines[i].$1), _at(g.lines[i].$2), done);
      }
    }

    final reach = game.reachable.toSet();
    final r = unit * 0.14;
    final outline = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..color = ink;
    for (var i = 0; i < g.dots.length; i++) {
      final c = _at(i);
      final finished = game.linesLeftAt(i) == 0;
      // Dots are inked discs: paper while lines remain, blue when done.
      canvas.drawCircle(c, r, Paint()..color = finished ? trace : paper);
      canvas.drawCircle(c, r - 1.25, outline);
      if (reach.contains(i)) {
        canvas.drawCircle(
          c,
          r * 1.7,
          Paint()
            ..color = GameColors.successLight
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.5,
        );
      }
    }
    final pen = game.pen;
    if (pen != null) {
      final c = _at(pen);
      canvas.drawCircle(c, r * 1.6, Paint()..color = trace);
      canvas.drawCircle(c, r * 1.6 - 1.25, outline);
      canvas.drawCircle(c, r * 0.7, Paint()..color = paper);
    }
    if (game.trail.isNotEmpty && game.trail.first != pen) {
      // The start, so a closed drawing shows where it must end.
      canvas.drawCircle(
        _at(game.trail.first),
        r * 1.5,
        Paint()
          ..color = trace
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    }
  }

  @override
  bool shouldRepaint(_DrawingPainter old) => true;
}
