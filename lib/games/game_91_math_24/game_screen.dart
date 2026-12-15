import 'dart:math';

import 'package:flutter/material.dart';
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

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g91Objective,
  rules: [l.g91Rule1, l.g91Rule2, l.g91Rule3, l.g91Rule4, l.g91Rule5],
  tips: [l.g91Tip1, l.g91Tip2],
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
  String Function(AppLocalizations l)? _notice;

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
    GameFeel.success();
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
          _notice = (l) => l.g91DivZero;
          GameFeel.tap();
        }
        return;
      }
      GameFeel.tick();
      if (_game.left < before) {
        if (_game.left == 1 && !_game.isSolved) {
          final value = _game.cards.whereType<Term>().first.value;
          _notice = (l) => l.g91NotTwentyFour(value);
        } else if (_game.left > 1 && !_game.canFinish) {
          _notice = (l) => l.g91NoLonger;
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
      _notice = (l) => l.g91NoLonger;
      return;
    }
    _help();
    _notice = (l) => l.g91NextStep(step);
    _after();
  });

  void _reveal() => setState(() {
    _help();
    _revealed = solve(_game.numbers);
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final game = _game;
    final cards = game.cards;

    return GameScaffold(
      title: l.game91Name,
      rules: _rules(l),
      onRestart: _next,
      confirmRestart: _streak > 0 && !_over,
      actions: [
        IconButton(
          icon: const Icon(Icons.undo),
          tooltip: l.commonUndo,
          onPressed: game.canUndo && !_over ? _undo : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.commonStreak,
            value: _streak,
            highlighted: true,
          ),
          ScorePill.number(label: l.commonSolved, value: _solved),
          ScorePill.number(
            label: l.commonBest,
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
                  ? l.g91WithHelp(cards.whereType<Term>().first.expression)
                  : cards.whereType<Term>().first.expression,
              isNewRecord: !_helped && _streak == _best && _streak > 1,
              onPlayAgain: _next,
              playAgainLabel: l.g91NextDeal,
            )
          : _revealed != null
          ? WinBanner(
              outcome: GameOutcome.lost,
              message: l.g91OneAnswer,
              detail: '$_revealed = 24',
              onPlayAgain: _next,
              playAgainLabel: l.g91NextDeal,
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Insets.md),
            child: SegmentedButton<Difficulty24>(
              segments: [
                for (final d in Difficulty24.values)
                  ButtonSegment(
                    value: d,
                    label: Text(
                      levelName(l, d),
                      textDirection: context.languageDirection,
                    ),
                  ),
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
            _notice?.call(l) ??
                (game.picked == null
                    ? l.g91TapNumber
                    : game.op == null
                    ? l.g91NowOperation
                    : l.g91NowSecond),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
            textDirection: context.languageDirection,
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
                label: Text(
                  l.commonHint,
                  textDirection: context.languageDirection,
                ),
              ),
              OutlinedButton.icon(
                onPressed: _over ? null : _reveal,
                icon: const Icon(Icons.visibility_outlined, size: 18),
                label: Text(
                  l.g91Answer,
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
        label: joinStates(context.l10n, [
          context.l10n.commonPlace(index + 1),
          context.l10n.commonUsed,
        ]),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: Corners.mdAll,
            border: Border.all(
              color: ComicInk.of(context).line.withValues(alpha: 0.3),
              width: 2,
            ),
          ),
        ),
      );
    }
    final made = t.precedence < 3;
    final fill = picked
        ? context.look.colors.accent
        : made
        ? Color.alphaBlend(GameColors.info.withValues(alpha: 0.2), surface.cell)
        : surface.cell;
    final l = context.l10n;
    return Semantics(
      label: joinStates(l, [
        l.commonPlace(index + 1),
        '${t.value}',
        if (made) l.commonMadeFrom(t.expression),
        if (picked) l.commonPicked,
      ]),
      button: true,
      selected: picked,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: motion(context, Motion.quick),
          curve: Motion.standard,
          // An inked number card: picked turns the accent and lifts; one
          // made from others is tinted comic blue.
          decoration: ComicInk.of(context).tile(
            fill: fill,
            radius: Corners.md,
            width: picked ? 3 : 2.5,
            depth: picked ? 5 : 3,
          ),
          padding: const EdgeInsets.all(Insets.sm),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: FittedBox(
                  child: Text(
                    '${t.value}',
                    style: AppTypography.numeric(
                      size: 48,
                      weight: FontWeight.w900,
                      color: picked ? GameColors.ink : scheme.onSurface,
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
                      color: (picked ? GameColors.ink : scheme.onSurface)
                          .withValues(alpha: 0.7),
                    ),
                    textDirection: context.languageDirection,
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

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: switch (op) {
        Op.add => context.l10n.commonOpAdd,
        Op.sub => context.l10n.commonOpSubtract,
        Op.mul => context.l10n.commonOpMultiply,
        Op.div => context.l10n.commonOpDivide,
      },
      child: ComicKey(
        label: op.symbol,
        width: 56,
        height: 48,
        fontSize: 24,
        fill: selected ? context.look.colors.accent : null,
        onTap: enabled ? onTap : null,
      ),
    );
  }
}
