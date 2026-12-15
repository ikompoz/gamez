import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Pattern Lock — watch a lock pattern drawn, then draw it from memory.
///
/// Presentation only; the rules live in [LockRun] and [PatternDraw].
class GameScreen extends StatefulWidget {
  /// Fixes the patterns. Tests use this.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g95Objective,
  rules: [l.g95Rule1, l.g95Rule2, l.g95Rule3, l.g95Rule4],
  tips: [l.g95Tip1, l.g95Tip2],
);

/// Each line takes this long to draw.
const Duration _perLine = Duration(milliseconds: 450);

/// The whole pattern stays up this long before it is hidden.
const Duration _hold = Duration(milliseconds: 900);

enum _Phase { showing, drawing, result }

class _GameScreenState extends State<GameScreen>
    with SingleTickerProviderStateMixin {
  static const _bestKey = 'game_95_bestscore';

  late final Random _random = widget.random ?? Random();
  late LockRun _run = LockRun(random: _random);
  final PatternDraw _draw = PatternDraw();
  late final AnimationController _show = AnimationController(vsync: this)
    ..addListener(() => setState(() {}))
    ..addStatusListener((s) {
      if (s == AnimationStatus.completed && _phase == _Phase.showing) {
        setState(() => _phase = _Phase.drawing);
      }
    });
  _Phase _phase = _Phase.showing;
  int _best = 0;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _play();
  }

  @override
  void dispose() {
    _show.dispose();
    super.dispose();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _best = max(_best, prefs.getInt(_bestKey) ?? 0));
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey, value);
  }

  /// Plays the current pattern from the start. One controller drives it,
  /// so starting again never leaves an old playback running.
  void _play() {
    _draw.clear();
    _phase = _Phase.showing;
    _show.duration = _perLine * (_run.pattern.length - 1) + _hold;
    _show.forward(from: 0);
  }

  /// How much of the pattern is drawn: lines finished plus a fraction.
  double get _shown {
    final total = _show.duration!.inMicroseconds;
    final drawing = (_perLine * (_run.pattern.length - 1)).inMicroseconds;
    return (_show.value * total / drawing).clamp(0, 1) *
        (_run.pattern.length - 1);
  }

  void _newRun() => setState(() {
    _run = LockRun(random: _random);
    _play();
  });

  void _next() => setState(() {
    _run.next();
    _play();
  });

  void _touch(int dot) {
    if (_phase != _Phase.drawing) return;
    if (_draw.touch(dot).isNotEmpty) {
      GameFeel.tick();
      setState(() {});
    }
  }

  void _submit() {
    if (_phase != _Phase.drawing || _draw.isEmpty) return;
    setState(() {
      final right = _run.submit(_draw.dots);
      _phase = _Phase.result;
      if (right) {
        GameFeel.success();
        if (_run.score > _best) {
          _best = _run.score;
          _saveBest(_best);
        }
      } else {
        GameFeel.error();
      }
    });
  }

  void _tapDot(int dot) {
    _touch(dot);
    if (_draw.dots.length >= _run.pattern.length) _submit();
  }

  String _status(AppLocalizations l) => switch (_phase) {
    _Phase.showing => l.g95Watch,
    _Phase.drawing =>
      _draw.isEmpty
          ? l.g95DrawNow(_run.pattern.length)
          : l.g95DotsOf(_draw.dots.length, _run.pattern.length),
    _Phase.result => _run.lastRight == true ? l.commonRight : l.g95NotQuite,
  };

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final run = _run;
    final theme = Theme.of(context);

    return GameScaffold(
      title: l.game95Name,
      rules: _rules(l),
      onRestart: _newRun,
      confirmRestart: run.score > 0 && !run.isOver,
      actions: [
        IconButton(
          icon: const Icon(Icons.replay),
          tooltip: l.g95ClearDrawing,
          onPressed: _phase == _Phase.drawing && !_draw.isEmpty
              ? () => setState(_draw.clear)
              : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.commonScore,
            value: run.score,
            highlighted: true,
          ),
          ScorePill(
            label: l.commonLives,
            value:
                '${'♥' * run.livesLeft}${'♡' * (LockRun.lives - run.livesLeft)}',
          ),
          ScorePill.number(
            label: l.commonBest,
            value: _best,
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: run.isOver
          ? WinBanner(
              outcome: GameOutcome.lost,
              message: l.commonOutOfLives,
              detail: l.g95PatternsRight(run.score),
              isNewRecord: run.score == _best && run.score > 0,
              onPlayAgain: _newRun,
              playAgainLabel: l.commonNewRun,
            )
          : null,
      body: Column(
        children: [
          Text(
            l.g95DotPattern(run.pattern.length),
            style: theme.textTheme.titleMedium,
            textDirection: context.languageDirection,
          ),
          Expanded(
            child: GameBoard(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final side = min(constraints.maxWidth, constraints.maxHeight);
                  return Center(
                    child: SizedBox.square(
                      dimension: side,
                      child: _Pad(
                        side: side,
                        phase: _phase,
                        pattern: run.pattern,
                        shown: _shown,
                        drawn: _draw.dots,
                        right: run.lastRight,
                        onTouch: _touch,
                        onTapDot: _tapDot,
                        onLift: _submit,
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
            _status(l),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: _phase == _Phase.result
                  ? (run.lastRight == true
                        ? GameColors.success
                        : GameColors.danger)
                  : null,
              fontWeight: FontWeight.w600,
            ),
            textDirection: context.languageDirection,
          ),
          if (_phase == _Phase.result && !run.isOver) ...[
            const SizedBox(height: Insets.sm),
            FilledButton.icon(
              onPressed: _next,
              icon: const Icon(Icons.arrow_forward, size: 18),
              label: Text(
                l.g95NextPattern,
                textDirection: context.languageDirection,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Pad extends StatelessWidget {
  final double side;
  final _Phase phase;
  final List<int> pattern;
  final double shown;
  final List<int> drawn;
  final bool? right;
  final void Function(int dot) onTouch;
  final void Function(int dot) onTapDot;
  final VoidCallback onLift;

  const _Pad({
    required this.side,
    required this.phase,
    required this.pattern,
    required this.shown,
    required this.drawn,
    required this.right,
    required this.onTouch,
    required this.onTapDot,
    required this.onLift,
  });

  Offset _at(int dot) =>
      Offset((dot % 3 + 0.5) * side / 3, (dot ~/ 3 + 0.5) * side / 3);

  /// The dot under [p], if the finger is well inside one.
  int? _dotAt(Offset p) {
    for (var d = 0; d < 9; d++) {
      if ((_at(d) - p).distance < side / 3 * 0.32) return d;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final drawing = phase == _Phase.drawing;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      dragStartBehavior: DragStartBehavior.down,
      onPanStart: drawing
          ? (d) {
              final dot = _dotAt(d.localPosition);
              if (dot != null) onTouch(dot);
            }
          : null,
      onPanUpdate: drawing
          ? (d) {
              final dot = _dotAt(d.localPosition);
              if (dot != null) onTouch(dot);
            }
          : null,
      onPanEnd: drawing ? (_) => onLift() : null,
      onTapUp: drawing
          ? (d) {
              final dot = _dotAt(d.localPosition);
              if (dot != null) onTapDot(dot);
            }
          : null,
      child: Stack(
        children: [
          SizedBox.expand(
            child: CustomPaint(
              painter: _PadPainter(
                phase: phase,
                pattern: pattern,
                shown: shown,
                drawn: drawn,
                right: right,
                ink: scheme.onSurface,
                accent: scheme.primary,
              ),
            ),
          ),
          for (var d = 0; d < 9; d++)
            Positioned(
              left: _at(d).dx - side / 9,
              top: _at(d).dy - side / 9,
              width: side / 4.5,
              height: side / 4.5,
              child: Semantics(
                label: joinStates(l, [
                  l.commonDot(d + 1),
                  if (drawn.contains(d)) l.g95Drawn(drawn.indexOf(d) + 1),
                  if (phase != _Phase.drawing && pattern.contains(d))
                    l.g95PatternOrder(pattern.indexOf(d) + 1),
                ]),
                button: drawing,
                excludeSemantics: true,
                onTap: drawing ? () => onTapDot(d) : null,
                child: const SizedBox.expand(),
              ),
            ),
        ],
      ),
    );
  }
}

class _PadPainter extends CustomPainter {
  final _Phase phase;
  final List<int> pattern;
  final double shown;
  final List<int> drawn;
  final bool? right;
  final Color ink;
  final Color accent;

  const _PadPainter({
    required this.phase,
    required this.pattern,
    required this.shown,
    required this.drawn,
    required this.right,
    required this.ink,
    required this.accent,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / 3;
    Offset at(int d) => Offset((d % 3 + 0.5) * cell, (d ~/ 3 + 0.5) * cell);
    Paint line(Color c) => Paint()
      ..color = c
      ..strokeWidth = cell * 0.08
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    void trail(List<int> dots, Color c, {double upTo = double.infinity}) {
      if (dots.isEmpty) return;
      final path = Path()..moveTo(at(dots[0]).dx, at(dots[0]).dy);
      for (var i = 1; i < dots.length && i - 1 < upTo; i++) {
        final t = min(1.0, upTo - (i - 1));
        final p = Offset.lerp(at(dots[i - 1]), at(dots[i]), t)!;
        path.lineTo(p.dx, p.dy);
      }
      canvas.drawPath(path, line(c));
    }

    final lit = <int, Color>{};
    switch (phase) {
      case _Phase.showing:
        trail(pattern, accent, upTo: shown);
        for (var i = 0; i < pattern.length && i <= shown; i++) {
          lit[pattern[i]] = accent;
        }
        if (pattern.isNotEmpty) {
          canvas.drawCircle(
            at(pattern.first),
            cell * 0.22,
            line(accent)..strokeWidth = 3,
          );
        }
      case _Phase.drawing:
        trail(drawn, accent);
        for (final d in drawn) {
          lit[d] = accent;
        }
      case _Phase.result:
        if (right == true) {
          trail(drawn, GameColors.success);
          for (final d in drawn) {
            lit[d] = GameColors.success;
          }
        } else {
          trail(drawn, GameColors.danger.withValues(alpha: 0.7));
          trail(pattern, GameColors.success);
          for (final d in pattern) {
            lit[d] = GameColors.success;
          }
          canvas.drawCircle(
            at(pattern.first),
            cell * 0.22,
            line(GameColors.success)..strokeWidth = 3,
          );
        }
    }

    for (var d = 0; d < 9; d++) {
      final c = lit[d];
      canvas.drawCircle(
        at(d),
        cell * (c == null ? 0.09 : 0.13),
        Paint()..color = c ?? ink.withValues(alpha: 0.55),
      );
    }
  }

  @override
  bool shouldRepaint(_PadPainter old) => true;
}
