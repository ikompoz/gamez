import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

const _rules = GameRules(
  objective: 'Work out the rule behind five numbers and give the sixth.',
  rules: [
    'Type your answer on the keypad and press Check. You have two tries.',
    'Every question has exactly one answer among the 50 kinds of sequence '
        'the game knows; the rule is shown afterwards.',
    'Right answers in a row build a streak. A wrong answer, giving up or '
        'skipping ends it; a right answer after a hint keeps it but does not add '
        'to it.',
  ],
  tips: [
    'Look at the gaps between numbers. If the gaps change, look at the '
        'gaps between the gaps.',
    'If the numbers grow very fast, try dividing each by the one before.',
    'Hint shows the gaps for you.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  late final Random _random = widget.random ?? Random();
  late SeqLevel _level = widget.level;
  late SequenceQuestion _q = _ask();
  final Set<String> _recent = {};
  final Map<SeqLevel, int> _bests = {};
  int _streak = 0;
  String _entry = '';
  String? _notice;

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
          HapticFeedback.mediumImpact();
          if (!_q.hinted) {
            _streak++;
            final best = _bests[_level] ?? 0;
            if (_streak > best) {
              _bests[_level] = _streak;
              _saveBest(_level, _streak);
            }
          }
        case GuessResult.tryAgain:
          HapticFeedback.heavyImpact();
          _notice = 'Not $value — one more try.';
          _entry = '';
        case GuessResult.wrong:
          HapticFeedback.heavyImpact();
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
    final q = _q;
    final best = _bests[_level] ?? 0;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final c = q.sequence;

    return GameScaffold(
      title: 'Sequence Guess',
      rules: _rules,
      onRestart: _skip,
      confirmRestart: _streak > 0 && !q.isOver,
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(label: 'Streak', value: _streak, highlighted: true),
          ScorePill(label: 'Tries', value: q.isOver ? '—' : '${q.triesLeft}'),
          ScorePill.number(
            label: 'Best',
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
                  for (final l in SeqLevel.values)
                    ButtonSegment(value: l, label: Text(l.label)),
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
                label:
                    'Sequence ${c.shown.join(", ")}, then what? '
                    '${_entry.isEmpty ? "" : "Your answer $_entry"}',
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
                  'Gaps: ${differences(c.shown).map((d) => d >= 0 ? "+$d" : "−${-d}").join("  ")}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
            const SizedBox(height: Insets.md),
            if (q.isOver)
              _Result(question: q)
            else if (_notice != null)
              Text(
                _notice!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: GameColors.danger,
                ),
              ),
          ],
        ),
      ),
      footer: q.isOver
          ? FilledButton.icon(
              onPressed: _next,
              icon: const Icon(Icons.arrow_forward, size: 18),
              label: const Text('Next Sequence'),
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
                      label: const Text('Hint'),
                    ),
                    OutlinedButton(
                      onPressed: _giveUp,
                      child: const Text('Give up'),
                    ),
                    FilledButton(
                      onPressed: int.tryParse(_entry) == null ? null : _check,
                      child: const Text('Check'),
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
      duration: Motion.quick,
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
    final headline = question.solved
        ? (question.hinted ? 'Right — with a hint.' : 'Right!')
        : 'The answer is ${c.answer}.';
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
          ),
          const SizedBox(height: Insets.xs),
          Text(
            c.rule,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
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
                      height: 44,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.zero,
                        ),
                        onPressed: () => onKey(k),
                        child: k == '⌫'
                            ? const Icon(
                                Icons.backspace_outlined,
                                size: 18,
                                semanticLabel: 'Delete',
                              )
                            : Text(
                                k,
                                semanticsLabel: k == '−' ? 'Minus' : null,
                                style: const TextStyle(fontSize: 20),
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
