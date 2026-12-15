import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Sequence Guess — give the next number in a sequence.
///
/// Presentation only; the rules live in [SequenceQuestion].
class GameScreen extends StatefulWidget {
  final SeqLevel level;

  /// Fixes the questions. Tests use this.
  final Random? random;

  const GameScreen({super.key, this.level = SeqLevel.easy, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g93Objective,
  rules: [l.g93Rule1, l.g93Rule2, l.g93Rule3],
  tips: [l.g93Tip1, l.g93Tip2, l.g93Tip3],
);

/// A sequence's rule in words, from its family and numbers.
String seqRule(AppLocalizations l, SequenceCase c) {
  final a = c.args;
  return switch (c.family) {
    'add' => l.g93SeqAdd(a[0]),
    'takeAway' => l.g93SeqTakeAway(a[0]),
    'doubleEach' => l.g93SeqDoubleEach,
    'triple' => l.g93SeqTriple,
    'timesTen' => l.g93SeqTimesTen,
    'halve' => l.g93SeqHalve,
    'squares' => l.g93SeqSquares,
    'twoSteps' => l.g93SeqTwoSteps(a[0], a[1]),
    'eachTwice' => l.g93SeqEachTwice,
    'triangles' => l.g93SeqTriangles,
    'cubes' => l.g93SeqCubes,
    'addTwoBefore' => l.g93SeqAddTwoBefore,
    'timesFour' => l.g93SeqTimesFour,
    'timesFive' => l.g93SeqTimesFive,
    'stepGrowsOne' => l.g93SeqStepGrowsOne(a[0], a[1], a[2]),
    'stepGrowsMore' => l.g93SeqStepGrowsMore(a[0], a[1], a[2], a[3]),
    'squaresPlus' => l.g93SeqSquaresPlus(a[0]),
    'squaresMinusOne' => l.g93SeqSquaresMinusOne,
    'doubleAdd' => l.g93SeqDoubleAdd(a[0]),
    'doubleTakeAway' => l.g93SeqDoubleTakeAway(a[0]),
    'tripleTakeAway' => l.g93SeqTripleTakeAway(a[0]),
    'primes' => l.g93SeqPrimes,
    'oblong' => l.g93SeqOblong,
    'stepDoubles' => l.g93SeqStepDoubles(a[0], a[1], a[2]),
    'oddSquares' => l.g93SeqOddSquares,
    'squaresDown' => l.g93SeqSquaresDown,
    'upDown' => l.g93SeqUpDown(a[0], a[1]),
    'twoSequences' => l.g93SeqTwoSequences(a[0], a[1]),
    'powersMinusOne' => l.g93SeqPowersMinusOne,
    'doubleAddTurn' => l.g93SeqDoubleAddTurn(a[0]),
    'timesOneMore' => l.g93SeqTimesOneMore,
    'addThreeBefore' => l.g93SeqAddThreeBefore,
    'doubleAddBefore' => l.g93SeqDoubleAddBefore,
    'stepsSquares' => l.g93SeqStepsSquares,
    'stepsPrimes' => l.g93SeqStepsPrimes,
    'tetrahedral' => l.g93SeqTetrahedral,
    'cubesPlusOne' => l.g93SeqCubesPlusOne,
    'centredSquares' => l.g93SeqCentredSquares,
    'powersPlusN' => l.g93SeqPowersPlusN,
    'collatz' => l.g93SeqCollatz,
    'addDigits' => l.g93SeqAddDigits,
    'oneMoreDigit' => l.g93SeqOneMoreDigit(a[0]),
    'nextDigit' => l.g93SeqNextDigit,
    'timesMinusTwo' => l.g93SeqTimesMinusTwo,
    'takeAwayMore' => l.g93SeqTakeAwayMore(a[0], a[1], a[2]),
    'divideThree' => l.g93SeqDivideThree,
    'timesTwoThree' => l.g93SeqTimesTwoThree,
    'primeSquares' => l.g93SeqPrimeSquares,
    'sumBefore' => l.g93SeqSumBefore,
    'addDouble' => l.g93SeqAddDouble(a[0]),
    _ => throw ArgumentError.value(c.family),
  };
}

class _GameScreenState extends State<GameScreen> {
  late final Random _random = widget.random ?? Random();
  late SeqLevel _level = widget.level;
  late SequenceQuestion _q = _ask();
  final Set<String> _recent = {};
  final Map<SeqLevel, int> _bests = {};
  int _streak = 0;
  String _entry = '';
  String Function(AppLocalizations l)? _notice;

  @override
  void initState() {
    super.initState();
    _loadBests();
  }

  String _bestKey(SeqLevel l) => 'game_93_bestscore_${l.name}';

  Future<void> _loadBests() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      for (final l in SeqLevel.values) {
        final v = prefs.getInt(_bestKey(l));
        if (v != null) _bests[l] = max(v, _bests[l] ?? 0);
      }
    });
  }

  Future<void> _saveBest(SeqLevel l, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey(l), value);
  }

  SequenceQuestion _ask() {
    final c = pickCase(_random, _level, recent: _recent);
    _recent.add(c.key);
    if (_recent.length > 30) _recent.remove(_recent.first);
    return SequenceQuestion(c);
  }

  void _next() => setState(() {
    _q = _ask();
    _entry = '';
    _notice = null;
  });

  /// A new question; leaving one unanswered ends the streak.
  void _skip() {
    if (!_q.isOver) _streak = 0;
    _next();
  }

  void _setLevel(SeqLevel l) {
    if (l == _level) return;
    setState(() {
      _level = l;
      _streak = 0;
    });
    _next();
  }

  void _key(String k) {
    if (_q.isOver) return;
    setState(() {
      _notice = null;
      if (k == '⌫') {
        if (_entry.isNotEmpty) _entry = _entry.substring(0, _entry.length - 1);
      } else if (k == '−') {
        _entry = _entry.startsWith('-') ? _entry.substring(1) : '-$_entry';
      } else if (_entry.replaceAll('-', '').length < 7) {
        _entry += k;
      }
    });
  }

  void _check() {
    final value = int.tryParse(_entry);
    if (value == null || _q.isOver) return;
    setState(() {
      switch (_q.guess(value)) {
        case GuessResult.correct:
          GameFeel.success();
          if (!_q.hinted) {
            _streak++;
            final best = _bests[_level] ?? 0;
            if (_streak > best) {
              _bests[_level] = _streak;
              _saveBest(_level, _streak);
            }
          }
        case GuessResult.tryAgain:
          GameFeel.error();
          _notice = (l) => l.g93NotValue(value);
          _entry = '';
        case GuessResult.wrong:
          GameFeel.error();
          _streak = 0;
        case GuessResult.ignored:
          break;
      }
    });
  }

  void _hint() => setState(() {
    _q.hint();
  });

  void _giveUp() => setState(() {
    _q.reveal();
    _streak = 0;
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final q = _q;
    final best = _bests[_level] ?? 0;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final c = q.sequence;

    return GameScaffold(
      title: l.game93Name,
      rules: _rules(l),
      onRestart: _skip,
      confirmRestart: _streak > 0 && !q.isOver,
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.commonStreak,
            value: _streak,
            highlighted: true,
          ),
          ScorePill(
            label: l.g93Tries,
            value: q.isOver ? '—' : '${q.triesLeft}',
          ),
          ScorePill.number(
            label: l.commonBest,
            value: best,
            icon: Icons.emoji_events,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Insets.md),
              child: SegmentedButton<SeqLevel>(
                segments: [
                  for (final level in SeqLevel.values)
                    ButtonSegment(
                      value: level,
                      label: Text(
                        levelName(l, level),
                        textDirection: context.languageDirection,
                      ),
                    ),
                ],
                selected: {_level},
                onSelectionChanged: (v) => _setLevel(v.first),
                showSelectedIcon: false,
              ),
            ),
            const SizedBox(height: Insets.lg),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Insets.md),
              child: Semantics(
                label: [
                  l.g93SeqLabel(c.shown.join(', ')),
                  if (_entry.isNotEmpty) l.g93YourAnswer(_entry),
                ].join(' '),
                excludeSemantics: true,
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: Insets.xs,
                  runSpacing: Insets.xs,
                  children: [
                    for (final t in c.shown) _Term('$t'),
                    _Term(
                      q.isOver
                          ? '${c.answer}'
                          : (_entry.isEmpty ? '?' : _entry),
                      accent: q.isOver
                          ? (q.solved ? GameColors.success : GameColors.danger)
                          : scheme.primary,
                    ),
                  ],
                ),
              ),
            ),
            if (q.hinted) ...[
              const SizedBox(height: Insets.sm),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Insets.md),
                child: Text(
                  textAlign: TextAlign.center,
                  l.g93Gaps(
                    differences(
                      c.shown,
                    ).map((d) => d >= 0 ? '+$d' : '−${-d}').join('  '),
                  ),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                  textDirection: context.languageDirection,
                ),
              ),
            ],
            const SizedBox(height: Insets.md),
            if (q.isOver)
              _Result(question: q)
            else if (_notice case final notice?)
              Text(
                notice(l),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: GameColors.danger,
                ),
                textDirection: context.languageDirection,
              ),
          ],
        ),
      ),
      footer: q.isOver
          ? FilledButton.icon(
              onPressed: _next,
              icon: const Icon(Icons.arrow_forward, size: 18),
              label: Text(
                l.g93NextSequence,
                textDirection: context.languageDirection,
              ),
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _Keypad(onKey: _key),
                const SizedBox(height: Insets.sm),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: Insets.sm,
                  children: [
                    OutlinedButton.icon(
                      onPressed: q.hinted ? null : _hint,
                      icon: const Icon(Icons.lightbulb_outline, size: 18),
                      label: Text(
                        l.commonHint,
                        textDirection: context.languageDirection,
                      ),
                    ),
                    OutlinedButton(
                      onPressed: _giveUp,
                      child: Text(
                        l.g93GiveUp,
                        textDirection: context.languageDirection,
                      ),
                    ),
                    FilledButton(
                      onPressed: int.tryParse(_entry) == null ? null : _check,
                      child: Text(
                        l.commonCheck,
                        textDirection: context.languageDirection,
                      ),
                    ),
                  ],
                ),
              ],
            ),
    );
  }
}

class _Term extends StatelessWidget {
  final String text;
  final Color? accent;

  const _Term(this.text, {this.accent});

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final scheme = Theme.of(context).colorScheme;
    return AnimatedContainer(
      duration: motion(context, Motion.quick),
      constraints: const BoxConstraints(minWidth: 52, minHeight: 52),
      padding: const EdgeInsets.symmetric(horizontal: Insets.sm),
      decoration: BoxDecoration(
        color: accent == null ? surface.cell : accent!.withValues(alpha: 0.15),
        borderRadius: Corners.smAll,
        border: Border.all(color: accent ?? surface.gridLine, width: 2),
      ),
      // Sized to the number, not stretched across the row.
      child: Center(
        widthFactor: 1,
        heightFactor: 1,
        child: Text(
          text,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: accent ?? scheme.onSurface,
          ),
          textDirection: context.languageDirection,
        ),
      ),
    );
  }
}

class _Result extends StatelessWidget {
  final SequenceQuestion question;

  const _Result({required this.question});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final c = question.sequence;
    final l = context.l10n;
    final headline = question.solved
        ? (question.hinted ? l.g93RightHint : l.commonRight)
        : l.g93AnswerIs(c.answer);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Insets.lg),
      child: Column(
        children: [
          Text(
            headline,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              color: question.solved ? GameColors.success : GameColors.danger,
              fontWeight: FontWeight.w700,
            ),
            textDirection: context.languageDirection,
          ),
          const SizedBox(height: Insets.xs),
          Text(
            seqRule(l, c),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
            textDirection: context.languageDirection,
          ),
        ],
      ),
    );
  }
}

class _Keypad extends StatelessWidget {
  final void Function(String key) onKey;

  const _Keypad({required this.onKey});

  static const _rows = [
    ['1', '2', '3', '⌫'],
    ['4', '5', '6', '−'],
    ['7', '8', '9', '0'],
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final row in _rows)
          Padding(
            padding: const EdgeInsets.only(bottom: Insets.xs),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (final k in row)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Insets.xs),
                    child: SizedBox(
                      width: 60,
                      height: 48,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.zero,
                        ),
                        onPressed: () => onKey(k),
                        child: k == '⌫'
                            ? Icon(
                                Icons.backspace_outlined,
                                size: 18,
                                semanticLabel: context.l10n.commonDelete,
                              )
                            : Text(
                                k,
                                semanticsLabel: k == '−'
                                    ? context.l10n.commonMinus
                                    : null,
                                style: const TextStyle(fontSize: 20),
                                textDirection: context.languageDirection,
                              ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
