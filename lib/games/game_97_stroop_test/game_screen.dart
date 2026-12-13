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

const _rules = GameRules(
  objective:
      'Tap the name of the colour the word is printed in — not the word '
      'itself.',
  rules: [
    'BLUE printed in red ink: tap RED.',
    'Sometimes the word matches its ink, so you cannot just avoid it.',
    'You have ${StroopSession.seconds} seconds. Each wrong answer costs '
        '${StroopSession.penalty} of them and ends your streak.',
    'At the end you see your own Stroop effect: how much longer you took '
        'when the word and ink disagreed.',
  ],
  tips: [
    'Look at the colour, not the letters — blur your eyes slightly.',
    'Accuracy matters: a mistake costs more time than a careful answer.',
  ],
);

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

  String _effectText(StroopSession s) {
    final e = s.stroopEffect;
    if (e == null) {
      return '${s.mistakes} mistakes, best streak ${s.bestStreak}.';
    }
    final ms = e.round();
    final effect = ms >= 0
        ? 'Mismatched words slowed you by $ms ms'
        : 'You were ${-ms} ms faster on mismatched words';
    return '$effect. ${s.mistakes} mistakes, best streak ${s.bestStreak}.';
  }

  @override
  Widget build(BuildContext context) {
    final s = _session;
    final theme = Theme.of(context);
    final over = _started && s.isOver;
    final secondsLeft = (s.msLeft / 1000).ceil();

    return GameScaffold(
      title: 'Stroop Challenge',
      rules: _rules,
      onRestart: _start,
      confirmRestart: _started && !over && s.score > 0,
      statusBar: ScoreBar(
        pills: [
          ScorePill(label: 'Time', value: '${secondsLeft}s', highlighted: true),
          ScorePill.number(label: 'Score', value: s.score),
          ScorePill.number(
            label: 'Best',
            value: _best,
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: over
          ? WinBanner(
              outcome: GameOutcome.won,
              message: '${s.score} right',
              detail: _effectText(s),
              isNewRecord: s.score == _best && s.score > 0,
              onPlayAgain: _start,
              playAgainLabel: 'Play Again',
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
                          'Name the INK colour,\nnot the word.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleLarge,
                        ),
                        const SizedBox(height: Insets.lg),
                        FilledButton.icon(
                          onPressed: _start,
                          icon: const Icon(Icons.play_arrow),
                          label: const Text('Start'),
                        ),
                      ],
                    )
                  : Semantics(
                      label:
                          'The word ${s.trial.word.word} in '
                          '${s.trial.ink.word.toLowerCase()} ink',
                      excludeSemantics: true,
                      child: Pop(
                        trigger: s.trial,
                        child: FittedBox(
                          child: Padding(
                            padding: const EdgeInsets.all(Insets.lg),
                            child: Text(
                              s.trial.word.word,
                              style: TextStyle(
                                fontSize: 64,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 4,
                                color: _inkColours[s.trial.ink],
                              ),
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
                        ? 'Right — streak ${s.streak}'
                        : 'Wrong — −${StroopSession.penalty}s',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: _last! ? GameColors.success : GameColors.danger,
                      fontWeight: FontWeight.w600,
                    ),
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
                    child: Text(
                      ink.word,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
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
