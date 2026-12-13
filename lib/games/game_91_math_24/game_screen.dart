import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// 24 Game — combine four numbers with + − × ÷ to make 24.
///
/// Presentation only; the rules live in [Game24].
class GameScreen extends StatefulWidget {
  final Difficulty24 difficulty;

  /// Fixes the deals. Tests use this.
  final Random? random;

  const GameScreen({
    super.key,
    this.difficulty = Difficulty24.easy,
    this.random,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Use all four numbers, each once, with + − × ÷ to make 24.',
  rules: [
    'Tap a number, an operation, then another number: the two become '
        'their result, in the second number\'s place.',
    'Keep going until one number is left. If it is 24, you win.',
    'Division is exact — fractions such as 8/3 are kept.',
    'Undo takes back a step. Every deal can be made.',
    'Solve deals in a row to build a streak. A hint, the answer or skipping '
        'ends the streak.',
  ],
  tips: [
    'Look for two numbers that make 24 together — 3 and 8, 4 and 6, 2 '
        'and 12 — and try to build one from the rest.',
    'Hard deals need a fraction on the way, or have very few answers.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestKey = 'game_91_bestscore';

  late final Random _random = widget.random ?? Random();
  late Difficulty24 _difficulty = widget.difficulty;
  late Game24 _game = Game24(deal(_random, _difficulty));
  int _streak = 0;
  int _solved = 0;
  int _best = 0;

  /// Set once the deal is over by being shown the answer.
  String? _revealed;
  bool _helped = false;
  bool _counted = false;
  String? _notice;

  @override
  void initState() {
    super.initState();
    _loadBest();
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

  bool get _over => _game.isSolved || _revealed != null;

  void _next() => setState(() {
    // Leaving a deal unsolved ends the streak.
    if (!_over) _streak = 0;
    _game = Game24(deal(_random, _difficulty));
    _revealed = null;
    _helped = false;
    _counted = false;
    _notice = null;
  });

  void _setDifficulty(Difficulty24 d) {
    if (d == _difficulty) return;
    _difficulty = d;
    _next();
  }

  void _after() {
    if (!_game.isSolved || _counted) return;
    _counted = true;
    HapticFeedback.mediumImpact();
    _solved++;
    if (_helped) return;
    _streak++;
    if (_streak > _best) {
      _best = _streak;
      _saveBest(_best);
    }
  }

  void _tapCard(int i) {
    if (_over) return;
    setState(() {
      _notice = null;
      final dividing = _game.op == Op.div && _game.picked != null;
      final before = _game.left;
      if (!_game.tapCard(i)) {
        if (dividing && _game.cards[i] != null) {
          _notice = 'Cannot divide by zero.';
          HapticFeedback.lightImpact();
        }
        return;
      }
      HapticFeedback.selectionClick();
      if (_game.left < before) {
        if (_game.left == 1 && !_game.isSolved) {
          _notice =
              'That makes ${_game.cards.whereType<Term>().first.value}, '
              'not 24 — undo and try again.';
        } else if (_game.left > 1 && !_game.canFinish) {
          _notice = '24 can no longer be made from these — undo.';
        }
      }
      _after();
    });
  }

  void _tapOp(Op op) {
    if (_over) return;
    setState(() {
      _game.tapOp(op);
      _notice = null;
    });
  }

  void _undo() => setState(() {
    _game.undo();
    _notice = null;
  });

  void _help() {
    _helped = true;
    _streak = 0;
  }

  void _hint() => setState(() {
    final step = _game.hint();
    if (step == null) {
      _notice = '24 can no longer be made from these — undo.';
      return;
    }
    _help();
    _notice = 'Next step: $step';
    _after();
  });

  void _reveal() => setState(() {
    _help();
    _revealed = solve(_game.numbers);
  });

  @override
  Widget build(BuildContext context) {
    final game = _game;
    final cards = game.cards;

    return GameScaffold(
      title: '24 Game',
      rules: _rules,
      onRestart: _next,
      confirmRestart: _streak > 0 && !_over,
      actions: [
        IconButton(
          icon: const Icon(Icons.undo),
          tooltip: 'Undo',
          onPressed: game.canUndo && !_over ? _undo : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(label: 'Streak', value: _streak, highlighted: true),
          ScorePill.number(label: 'Solved', value: _solved),
          ScorePill.number(
            label: 'Best',
            value: _best,
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: '24!',
              detail: _helped
                  ? '${cards.whereType<Term>().first.expression} — with help'
                  : cards.whereType<Term>().first.expression,
              isNewRecord: !_helped && _streak == _best && _streak > 1,
              onPlayAgain: _next,
              playAgainLabel: 'Next Deal',
            )
          : _revealed != null
          ? WinBanner(
              outcome: GameOutcome.lost,
              message: 'One answer',
              detail: '$_revealed = 24',
              onPlayAgain: _next,
              playAgainLabel: 'Next Deal',
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Insets.md),
            child: SegmentedButton<Difficulty24>(
              segments: [
                for (final d in Difficulty24.values)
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
                  final side = min(constraints.maxWidth, constraints.maxHeight);
                  return Center(
                    child: SizedBox.square(
                      dimension: side,
                      child: GridView.count(
                        crossAxisCount: 2,
                        mainAxisSpacing: Insets.md,
                        crossAxisSpacing: Insets.md,
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          for (var i = 0; i < cards.length; i++)
                            _NumberCard(
                              index: i,
                              term: cards[i],
                              picked: game.picked == i,
                              onTap: () => _tapCard(i),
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
            _notice ??
                (game.picked == null
                    ? 'Tap a number.'
                    : game.op == null
                    ? 'Now an operation — or another number.'
                    : 'Now the second number.'),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: Insets.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (final op in Op.values)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: Insets.xs),
                  child: _OpButton(
                    op: op,
                    selected: game.op == op,
                    enabled: game.picked != null && !_over,
                    onTap: () => _tapOp(op),
                  ),
                ),
            ],
          ),
          const SizedBox(height: Insets.sm),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: Insets.sm,
            children: [
              OutlinedButton.icon(
                onPressed: _over ? null : _hint,
                icon: const Icon(Icons.lightbulb_outline, size: 18),
                label: const Text('Hint'),
              ),
              OutlinedButton.icon(
                onPressed: _over ? null : _reveal,
                icon: const Icon(Icons.visibility_outlined, size: 18),
                label: const Text('Answer'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NumberCard extends StatelessWidget {
  final int index;
  final Term? term;
  final bool picked;
  final VoidCallback onTap;

  const _NumberCard({
    required this.index,
    required this.term,
    required this.picked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final surface = GameSurface.of(context);
    final t = term;
    if (t == null) {
      return Semantics(
        label: 'Place ${index + 1}, used',
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: Corners.mdAll,
            border: Border.all(
              color: surface.gridLine.withValues(alpha: 0.5),
              width: 1.5,
            ),
          ),
        ),
      );
    }
    final made = t.precedence < 3;
    return Semantics(
      label:
          'Place ${index + 1}, ${t.value}'
          '${made ? ", made from ${t.expression}" : ""}'
          '${picked ? ", picked" : ""}',
      button: true,
      selected: picked,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: Motion.quick,
          curve: Motion.standard,
          decoration: BoxDecoration(
            color: picked
                ? scheme.primary
                : made
                ? Color.lerp(surface.cell, scheme.primary, 0.15)
                : surface.cell,
            borderRadius: Corners.mdAll,
            border: Border.all(
              color: picked ? scheme.primary : surface.gridLine,
              width: 2,
            ),
          ),
          padding: const EdgeInsets.all(Insets.sm),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: FittedBox(
                  child: Text(
                    '${t.value}',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w800,
                      color: picked ? scheme.onPrimary : scheme.onSurface,
                    ),
                  ),
                ),
              ),
              if (made)
                FittedBox(
                  child: Text(
                    t.expression,
                    style: TextStyle(
                      fontSize: 13,
                      color: (picked ? scheme.onPrimary : scheme.onSurface)
                          .withValues(alpha: 0.7),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OpButton extends StatelessWidget {
  final Op op;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  const _OpButton({
    required this.op,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  static const _names = {
    Op.add: 'Add',
    Op.sub: 'Subtract',
    Op.mul: 'Multiply',
    Op.div: 'Divide',
  };

  @override
  Widget build(BuildContext context) {
    final child = Text(
      op.symbol,
      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
    );
    final style = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(Size(56, 48)),
      padding: const WidgetStatePropertyAll(EdgeInsets.zero),
    );
    return Tooltip(
      message: _names[op],
      child: selected
          ? FilledButton(
              style: style,
              onPressed: enabled ? onTap : null,
              child: child,
            )
          : OutlinedButton(
              style: style,
              onPressed: enabled ? onTap : null,
              child: child,
            ),
    );
  }
}
