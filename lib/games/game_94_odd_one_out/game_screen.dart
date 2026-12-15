import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Odd One Out — tap the one of five that does not belong.
///
/// Presentation only; the rules live in [OddRun].
class GameScreen extends StatefulWidget {
  /// Fixes the rounds. Tests use this.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g94Objective,
  rules: [l.g94Rule1, l.g94Rule2, l.g94Rule3, l.g94Rule4],
  tips: [l.g94Tip1, l.g94Tip2],
);

const List<Color> _colours = [
  Color(0xFF4A7FE0),
  Color(0xFFE8A317),
  Color(0xFF2E9E6B),
  Color(0xFFD1495B),
];

/// Why the round's odd item is odd, in the player's language.
String oddReason(AppLocalizations l, OddRound round) {
  final r = round.rule;
  return switch (r.kind) {
    OddRuleKind.shape => switch (r.arg) {
      0 => l.g94OthersCircles,
      1 => l.g94OthersTriangles,
      2 => l.g94OthersSquares,
      3 => l.g94OthersPentagons,
      _ => l.g94OthersStars,
    },
    OddRuleKind.colour => switch (r.arg) {
      0 => l.g94OthersBlue,
      1 => l.g94OthersAmber,
      2 => l.g94OthersGreen,
      _ => l.g94OthersRed,
    },
    OddRuleKind.solid => l.g94OthersSolid,
    OddRuleKind.outlined => l.g94OthersOutlined,
    OddRuleKind.large => l.g94OthersLarge,
    OddRuleKind.small => l.g94OthersSmall,
    OddRuleKind.even => l.g94OthersEven,
    OddRuleKind.odd => l.g94OthersOdd,
    OddRuleKind.multiple => l.g94OthersMultiple(r.arg),
    OddRuleKind.twoDigit => l.g94OthersTwoDigit,
    OddRuleKind.square => l.g94OthersSquareNumbers,
    OddRuleKind.prime => l.g94OthersPrime,
    OddRuleKind.digitSum => l.g94OthersDigitSum(r.arg),
    OddRuleKind.group => _groupReason(
      l,
      r.group!,
      round.items[round.odd] as String,
    ),
  };
}

String _groupReason(AppLocalizations l, WordGroup g, String word) =>
    switch (g) {
      WordGroup.fruits => l.g94WordsFruits(word),
      WordGroup.vegetables => l.g94WordsVegetables(word),
      WordGroup.colours => l.g94WordsColours(word),
      WordGroup.mammals => l.g94WordsMammals(word),
      WordGroup.birds => l.g94WordsBirds(word),
      WordGroup.fish => l.g94WordsFish(word),
      WordGroup.planets => l.g94WordsPlanets(word),
      WordGroup.metals => l.g94WordsMetals(word),
      WordGroup.instruments => l.g94WordsInstruments(word),
      WordGroup.days => l.g94WordsDays(word),
      WordGroup.months => l.g94WordsMonths(word),
      WordGroup.body => l.g94WordsBody(word),
      WordGroup.furniture => l.g94WordsFurniture(word),
      WordGroup.tools => l.g94WordsTools(word),
      WordGroup.vehicles => l.g94WordsVehicles(word),
      WordGroup.trees => l.g94WordsTrees(word),
      WordGroup.sports => l.g94WordsSports(word),
      WordGroup.weather => l.g94WordsWeather(word),
    };

/// Item [i] of [round] in words, for labels and screen readers.
String oddItem(AppLocalizations l, OddRound round, int i) {
  final item = round.items[i];
  if (item is! ShapeItem) return '$item';
  return l.g94ShapeDescription(
    item.large ? l.g94DescLarge : l.g94DescSmall,
    item.filled ? l.g94DescSolid : l.g94DescOutlined,
    switch (item.colour) {
      0 => l.g94DescBlue,
      1 => l.g94DescAmber,
      2 => l.g94DescGreen,
      _ => l.g94DescRed,
    },
    switch (item.shape) {
      0 => l.g94Circle,
      1 => l.g94Triangle,
      2 => l.g94Square,
      3 => l.g94Pentagon,
      _ => l.g94Star,
    },
  );
}

class _GameScreenState extends State<GameScreen> {
  static const _bestKey = 'game_94_bestscore';

  late final Random _random = widget.random ?? Random();
  late OddRun _run = OddRun(
    random: _random,
    words: oddWordGroups(context.languageCode),
  );
  int _best = 0;
  bool _recorded = false;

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

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Rounds still to come use the words of the language now chosen.
    _run.words = oddWordGroups(context.languageCode);
  }

  void _newRun() => setState(() {
    _run = OddRun(random: _random, words: oddWordGroups(context.languageCode));
    _recorded = false;
  });

  void _pick(int i) {
    setState(() {
      final right = _run.pick(i);
      if (right == null) return;
      if (right) {
        GameFeel.tick();
      } else {
        GameFeel.error();
      }
      if (_run.score > _best) {
        _best = _run.score;
        _saveBest(_best);
      }
      if (_run.isOver) _recorded = true;
    });
  }

  void _next() => setState(() => _run.next());

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final run = _run;
    final round = run.current;
    final theme = Theme.of(context);
    final right = run.answered && run.picked == round.odd;

    return GameScaffold(
      title: l.game94Name,
      rules: _rules(l),
      onRestart: _newRun,
      confirmRestart: run.score > 0 && !run.isOver,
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
                '${'♥' * run.livesLeft}${'♡' * (OddRun.lives - run.livesLeft)}',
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
              outcome: run.won ? GameOutcome.won : GameOutcome.lost,
              message: run.won
                  ? l.g94AllRounds(OddRun.rounds)
                  : l.g94OutOfLivesAt(run.round),
              detail: l.commonRightCount(run.score),
              isNewRecord: _recorded && run.score == _best && run.score > 0,
              onPlayAgain: _newRun,
              playAgainLabel: l.commonNewRun,
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Insets.md),
            child: Text(
              l.g94RoundOf(run.round, OddRun.rounds),
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium,
              textDirection: context.languageDirection,
            ),
          ),
          Expanded(
            child: GameBoard(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  const gap = Insets.sm;
                  // Three on top, two below.
                  final w = min(
                    (constraints.maxWidth - 2 * gap) / 3,
                    (constraints.maxHeight - gap) / 2,
                  );
                  return Center(
                    child: SizedBox(
                      width: 3 * w + 2 * gap,
                      height: 2 * w + gap,
                      child: Stack(
                        children: [
                          for (var i = 0; i < 5; i++)
                            Positioned(
                              left: i < 3
                                  ? i * (w + gap)
                                  : (i - 3) * (w + gap) + (w + gap) / 2,
                              top: i < 3 ? 0 : w + gap,
                              width: w,
                              height: w,
                              child: _ItemCard(
                                index: i,
                                round: round,
                                state: !run.answered
                                    ? _CardState.open
                                    : i == round.odd
                                    ? _CardState.odd
                                    : i == run.picked
                                    ? _CardState.wrong
                                    : _CardState.done,
                                onTap: () => _pick(i),
                              ),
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
      footer: !run.answered
          ? Text(
              l.g94TapOdd,
              style: theme.textTheme.bodyMedium,
              textDirection: context.languageDirection,
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  right
                      ? l.g94RightReason(oddReason(l, round))
                      : l.g94WrongReason(oddReason(l, round)),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: right ? GameColors.success : GameColors.danger,
                    fontWeight: FontWeight.w600,
                  ),
                  textDirection: context.languageDirection,
                ),
                if (!run.isOver) ...[
                  const SizedBox(height: Insets.sm),
                  FilledButton.icon(
                    onPressed: _next,
                    icon: const Icon(Icons.arrow_forward, size: 18),
                    label: Text(
                      l.commonNextRound,
                      textDirection: context.languageDirection,
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}

enum _CardState { open, odd, wrong, done }

class _ItemCard extends StatelessWidget {
  final int index;
  final OddRound round;
  final _CardState state;
  final VoidCallback onTap;

  const _ItemCard({
    required this.index,
    required this.round,
    required this.state,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final surface = GameSurface.of(context);
    final ink = ComicInk.of(context);
    final border = switch (state) {
      _CardState.odd => GameColors.success,
      _CardState.wrong => GameColors.danger,
      _ => ink.line,
    };
    final item = round.items[index];
    final l = context.l10n;
    return Semantics(
      label: joinStates(l, [
        l.g94Item(index + 1),
        oddItem(l, round, index),
        if (state == _CardState.odd) l.g94TheOdd,
        if (state == _CardState.wrong) l.commonYourPick,
      ]),
      button: state == _CardState.open,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: motion(context, Motion.quick),
          curve: Motion.standard,
          padding: const EdgeInsets.all(Insets.sm),
          // An inked card on a hard shadow; the answer rings green, a
          // wrong pick red.
          decoration: ink
              .tile(
                fill: state == _CardState.odd
                    ? Color.alphaBlend(
                        GameColors.success.withValues(alpha: 0.2),
                        surface.cell,
                      )
                    : state == _CardState.wrong
                    ? Color.alphaBlend(
                        GameColors.danger.withValues(alpha: 0.2),
                        surface.cell,
                      )
                    : surface.cell,
                radius: Corners.md,
                width: state == _CardState.open ? 2.5 : 3.5,
              )
              .copyWith(
                border: Border.all(
                  color: border,
                  width: state == _CardState.open ? 2.5 : 3.5,
                ),
              ),
          child: item is ShapeItem
              ? SizedBox.expand(
                  child: CustomPaint(painter: _ShapePainter(item)),
                )
              : Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Insets.xs),
                    child: FittedBox(
                      child: Text(
                        '$item',
                        style: context.look.text.display(
                          26,
                          color: scheme.onSurface,
                        ),
                        textDirection: context.languageDirection,
                      ),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}

class _ShapePainter extends CustomPainter {
  final ShapeItem item;

  const _ShapePainter(this.item);

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = min(size.width, size.height) / 2 * (item.large ? 0.85 : 0.5);
    final paint = Paint()
      ..color = _colours[item.colour]
      ..style = item.filled ? PaintingStyle.fill : PaintingStyle.stroke
      ..strokeWidth = max(2.0, r * 0.14)
      ..strokeJoin = StrokeJoin.round;
    Path polygon(int sides, double turn) {
      final p = Path();
      for (var k = 0; k < sides; k++) {
        final a = turn + 2 * pi * k / sides;
        final pt = c + Offset(cos(a), sin(a)) * r;
        k == 0 ? p.moveTo(pt.dx, pt.dy) : p.lineTo(pt.dx, pt.dy);
      }
      return p..close();
    }

    switch (item.shape) {
      case 0:
        canvas.drawCircle(c, r, paint);
      case 1:
        canvas.drawPath(polygon(3, -pi / 2), paint);
      case 2:
        canvas.drawRect(
          Rect.fromCenter(center: c, width: r * 1.6, height: r * 1.6),
          paint,
        );
      case 3:
        canvas.drawPath(polygon(5, -pi / 2), paint);
      default:
        final p = Path();
        for (var k = 0; k < 10; k++) {
          final a = -pi / 2 + pi * k / 5;
          final rr = k.isEven ? r : r * 0.45;
          final pt = c + Offset(cos(a), sin(a)) * rr;
          k == 0 ? p.moveTo(pt.dx, pt.dy) : p.lineTo(pt.dx, pt.dy);
        }
        canvas.drawPath(p..close(), paint);
    }
  }

  @override
  bool shouldRepaint(_ShapePainter old) => old.item != item;
}
