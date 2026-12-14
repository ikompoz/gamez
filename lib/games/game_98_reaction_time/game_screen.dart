import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Reaction Time — tap the moment the screen turns green.
///
/// Presentation only; the rules live in [ReactionSession].
class GameScreen extends StatefulWidget {
  /// Fixes the waits. Tests use this.
  final Random? random;

  /// Milliseconds since some fixed point. Tests pass a fake clock.
  final int Function()? now;

  const GameScreen({super.key, this.random, this.now});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Tap as soon as the panel turns green.',
  rules: [
    'Tap the panel to begin. Wait while it is dark — the wait is random.',
    'When it turns green, tap as fast as you can.',
    'Tapping before green, or within ${ReactionSession.minHumanMs} ms of it '
        '(faster than anyone can react, so a guess), is a false start: the '
        'round is run again.',
    'Ten rounds; your score is the average.',
  ],
  tips: [
    'Rest a finger just above the panel.',
    'Watch the panel, not the finger.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestKey = 'game_98_bestscore';

  late final Random _random = widget.random ?? Random();
  final Stopwatch _stopwatch = Stopwatch()..start();
  late final int Function() _now =
      widget.now ?? () => _stopwatch.elapsedMilliseconds;
  ReactionSession _session = ReactionSession();

  /// Best average in milliseconds; lower is better.
  int? _best;
  bool _green = false;
  Timer? _wait;

  @override
  void initState() {
    super.initState();
    _loadBest();
  }

  @override
  void dispose() {
    _wait?.cancel();
    super.dispose();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _best = prefs.getInt(_bestKey));
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey, value);
  }

  void _armWait() {
    _wait?.cancel();
    _green = false;
    _wait = Timer(Duration(milliseconds: ReactionSession.delay(_random)), () {
      if (!mounted) return;
      setState(() => _green = true);
      // Time from the frame that shows green, not from asking for it.
      SchedulerBinding.instance.addPostFrameCallback((_) {
        _session.go(_now());
      });
    });
  }

  void _tap() {
    final t = _now();
    setState(() {
      final phase = _session.tap(t);
      switch (phase) {
        case ReactionPhase.waiting:
          _armWait();
        case ReactionPhase.tooSoon:
          _wait?.cancel();
          _green = false;
          GameFeel.error();
        case ReactionPhase.result:
          _green = false;
          GameFeel.tick();
        case ReactionPhase.done:
          _green = false;
          GameFeel.success();
          final avg = _session.average!;
          if (_best == null || avg < _best!) {
            _best = avg;
            _saveBest(avg);
          }
        case ReactionPhase.idle || ReactionPhase.go:
          break;
      }
    });
  }

  void _restart() {
    _wait?.cancel();
    setState(() {
      _session = ReactionSession();
      _green = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = _session;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final done = s.phase == ReactionPhase.done;
    final round = min(s.times.length + 1, ReactionSession.rounds);

    final (Color panel, String title, String sub) = switch (s.phase) {
      ReactionPhase.idle => (
        context.look.colors.accent,
        'Tap to start',
        '${ReactionSession.rounds} rounds',
      ),
      ReactionPhase.waiting ||
      ReactionPhase.go when _green => (GameColors.success, 'TAP!', ''),
      ReactionPhase.waiting => (
        GameSurface.of(context).board,
        'Wait for green…',
        'Round $round of ${ReactionSession.rounds}',
      ),
      ReactionPhase.go => (GameColors.success, 'TAP!', ''),
      ReactionPhase.tooSoon => (
        GameColors.warning,
        'Too soon!',
        'Tap to try round $round again',
      ),
      ReactionPhase.result => (
        context.look.colors.accent,
        '${s.last} ms',
        'Tap for round $round',
      ),
      ReactionPhase.done => (
        scheme.primaryContainer,
        '${s.average} ms',
        'Average of ${ReactionSession.rounds}',
      ),
    };

    return GameScaffold(
      title: 'Reaction Time',
      rules: _rules,
      onRestart: _restart,
      confirmRestart: s.times.isNotEmpty && !done,
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Avg ms',
            value: s.average == null ? '—' : '${s.average}',
            highlighted: true,
          ),
          ScorePill(
            label: 'Round',
            value: '${s.times.length}/${ReactionSession.rounds}',
          ),
          ScorePill(
            label: 'Best ms',
            value: _best == null ? '—' : '$_best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: done
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'Average ${s.average} ms',
              detail:
                  'Fastest ${s.fastest} ms, slowest ${s.slowest} ms, '
                  '${s.falseStarts} false '
                  '${s.falseStarts == 1 ? "start" : "starts"}',
              isNewRecord: _best == s.average,
              onPlayAgain: _restart,
            )
          : null,
      body: Padding(
        padding: const EdgeInsets.all(Insets.md),
        child: Semantics(
          label: '$title. $sub',
          button: !done,
          liveRegion: true,
          excludeSemantics: true,
          onTap: done ? null : _tap,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: done ? null : (_) => _tap(),
            child: AnimatedContainer(
              // Green must appear at once; other changes may ease.
              duration: _green ? Duration.zero : motion(context, Motion.quick),
              // A big inked panel on a hard shadow.
              decoration: ComicInk.of(
                context,
              ).tile(fill: panel, radius: Corners.lg, width: 3, depth: 5),
              padding: const EdgeInsets.all(Insets.sm),
              // Scales down when the summary banner leaves little room.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: ComicInk.of(context).on(panel),
                      ),
                    ),
                    if (sub.isNotEmpty) ...[
                      const SizedBox(height: Insets.sm),
                      Text(
                        sub,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: ComicInk.of(context).on(panel),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      footer: SizedBox(height: 64, child: _Bars(times: s.times)),
    );
  }
}

/// One bar per round, taller for slower.
class _Bars extends StatelessWidget {
  final List<int> times;

  const _Bars({required this.times});

  @override
  Widget build(BuildContext context) {
    final top = times.isEmpty ? 1 : max(400, times.reduce(max));
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (var i = 0; i < ReactionSession.rounds; i++)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: i < times.length
                  ? Tooltip(
                      message: '${times[i]} ms',
                      child: Container(
                        height: 8 + 52 * times[i] / top,
                        decoration: BoxDecoration(
                          color: GameColors.info,
                          borderRadius: Corners.smAll,
                          border: Border.all(
                            color: ComicInk.of(context).line,
                            width: 2,
                          ),
                        ),
                      ),
                    )
                  : Container(
                      height: 4,
                      color: ComicInk.of(context).line.withValues(alpha: 0.3),
                    ),
            ),
          ),
      ],
    );
  }
}
