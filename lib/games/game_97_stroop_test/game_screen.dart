import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Stroop Challenge — name the ink, not the word.
///
/// Presentation only; the rules live in [StroopSession].
class GameScreen extends StatefulWidget {
  /// Fixes the trials. Tests use this.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g97Objective,
  rules: [
    l.g97Rule1,
    l.g97Rule2,
    l.g97Rule3(StroopSession.seconds, StroopSession.penalty),
    l.g97Rule4,
  ],
  tips: [l.g97Tip1, l.g97Tip2],
);

/// The colour's name in the player's language.
String inkName(AppLocalizations l, InkColour c) => switch (c) {
  InkColour.red => l.commonColorRed,
  InkColour.blue => l.commonColorBlue,
  InkColour.green => l.commonColorGreen,
  InkColour.yellow => l.commonColorYellow,
};

const Map<InkColour, Color> _inkColours = {
  InkColour.red: Color(0xFFD1495B),
  InkColour.blue: Color(0xFF4A7FE0),
  InkColour.green: Color(0xFF2E9E6B),
  InkColour.yellow: Color(0xFFE8C21A),
};

/// The clock ticks this often.
const int _tickMs = 100;

class _GameScreenState extends State<GameScreen> {
  static const _bestKey = 'game_97_bestscore';

  late final Random _random = widget.random ?? Random();
  late StroopSession _session = StroopSession(random: _random);
  bool _started = false;
  int _best = 0;
  bool? _last;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _loadBest();
  }

  @override
  void dispose() {
    _timer?.cancel();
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

  void _start() {
    _timer?.cancel();
    setState(() {
      _session = StroopSession(random: _random);
      _started = true;
      _last = null;
    });
    _timer = Timer.periodic(const Duration(milliseconds: _tickMs), (_) {
      setState(() => _session.elapse(_tickMs));
      if (_session.isOver) _finish();
    });
  }

  void _finish() {
    _timer?.cancel();
    GameFeel.success();
    if (_session.score > _best) {
      _best = _session.score;
      _saveBest(_best);
    }
  }

  void _answer(InkColour ink) {
    if (!_started || _session.isOver) return;
    setState(() {
      _last = _session.answer(ink);
      if (_last == true) {
        GameFeel.tick();
      } else {
        GameFeel.error();
      }
    });
    if (_session.isOver) _finish();
  }

  String _effectText(AppLocalizations l, StroopSession s) {
    final summary = l.g97Summary(s.mistakes, s.bestStreak);
    final e = s.stroopEffect;
    if (e == null) return summary;
    final ms = e.round();
    final effect = ms >= 0 ? l.g97Slowed(ms) : l.g97Faster(-ms);
    return l.g97Effect(effect, summary);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final s = _session;
    final theme = Theme.of(context);
    final over = _started && s.isOver;
    final secondsLeft = (s.msLeft / 1000).ceil();

    return GameScaffold(
      title: l.game97Name,
      rules: _rules(l),
      onRestart: _start,
      confirmRestart: _started && !over && s.score > 0,
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.commonTime,
            value: l.g97SecondsShort(secondsLeft),
            highlighted: true,
          ),
          ScorePill.number(label: l.commonScore, value: s.score),
          ScorePill.number(
            label: l.commonBest,
            value: _best,
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: over
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.commonRightCount(s.score),
              detail: _effectText(l, s),
              isNewRecord: s.score == _best && s.score > 0,
              onPlayAgain: _start,
              playAgainLabel: l.commonPlayAgain,
            )
          : null,
      body: Column(
        children: [
          SizedBox(
            width: 280,
            child: LinearProgressIndicator(
              value: s.msLeft / (StroopSession.seconds * 1000),
              color: secondsLeft <= 10 ? GameColors.danger : null,
            ),
          ),
          Expanded(
            child: Center(
              child: !_started
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          l.g97NameInk,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleLarge,
                          textDirection: context.languageDirection,
                        ),
                        const SizedBox(height: Insets.lg),
                        FilledButton.icon(
                          onPressed: _start,
                          icon: const Icon(Icons.play_arrow),
                          label: Text(
                            l.commonStart,
                            textDirection: context.languageDirection,
                          ),
                        ),
                      ],
                    )
                  : Semantics(
                      label: l.g97WordInInk(
                        context.capitals(inkName(l, s.trial.word)),
                        inkName(l, s.trial.ink),
                      ),
                      excludeSemantics: true,
                      child: Pop(
                        trigger: s.trial,
                        child: FittedBox(
                          child: Padding(
                            padding: const EdgeInsets.all(Insets.lg),
                            child: Text(
                              context.capitals(inkName(l, s.trial.word)),
                              style: TextStyle(
                                fontSize: 64,
                                fontWeight: FontWeight.w900,
                                letterSpacing: context.letterSpacing(4),
                                color: _inkColours[s.trial.ink],
                              ),
                              textDirection: context.languageDirection,
                            ),
                          ),
                        ),
                      ),
                    ),
            ),
          ),
        ],
      ),
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 22,
            child: _last == null || over
                ? null
                : Text(
                    _last!
                        ? l.g97RightStreak(s.streak)
                        : l.g97WrongPenalty(StroopSession.penalty),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: _last! ? GameColors.success : GameColors.danger,
                      fontWeight: FontWeight.w600,
                    ),
                    textDirection: context.languageDirection,
                  ),
          ),
          const SizedBox(height: Insets.xs),
          // Colour names in plain ink, always in the same places.
          Wrap(
            alignment: WrapAlignment.center,
            spacing: Insets.sm,
            runSpacing: Insets.sm,
            children: [
              for (final ink in InkColour.values)
                SizedBox(
                  width: 140,
                  height: 52,
                  child: OutlinedButton(
                    onPressed: _started && !over ? () => _answer(ink) : null,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        context.capitals(inkName(l, ink)),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          letterSpacing: context.letterSpacing(1),
                        ),
                        textDirection: context.languageDirection,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
