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

const _rules = GameRules(
  objective: 'Find the one item of five that does not belong.',
  rules: [
    'Four items share something — a shape, a colour, a kind of number, a '
        'group of words. Tap the fifth.',
    'Every round has exactly one answer; the reason is shown after you '
        'pick.',
    'A run is 100 rounds with 3 lives. A wrong pick costs a life.',
    'Rounds get harder as you go: shapes vary in more ways, numbers follow '
        'subtler rules, and words come from nearer groups.',
  ],
  tips: [
    'Check each feature in turn: for shapes, the shape, colour, fill and '
        'size.',
    'For numbers, try even and odd, multiples, squares and primes.',
  ],
);

const List<Color> _colours = [
  Color(0xFF4A7FE0),
  Color(0xFFE8A317),
  Color(0xFF2E9E6B),
  Color(0xFFD1495B),
];

class _GameScreenState extends State<GameScreen> {
  static const _bestKey = 'game_94_bestscore';

  late final Random _random = widget.random ?? Random();
  late OddRun _run = OddRun(random: _random);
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

  void _newRun() => setState(() {
    _run = OddRun(random: _random);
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
    final run = _run;
    final round = run.current;
    final theme = Theme.of(context);
    final right = run.answered && run.picked == round.odd;

    return GameScaffold(
      title: 'Odd One Out',
      rules: _rules,
      onRestart: _newRun,
      confirmRestart: run.score > 0 && !run.isOver,
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(label: 'Score', value: run.score, highlighted: true),
          ScorePill(
            label: 'Lives',
            value:
                '${'♥' * run.livesLeft}${'♡' * (OddRun.lives - run.livesLeft)}',
          ),
          ScorePill.number(
            label: 'Best',
            value: _best,
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: run.isOver
          ? WinBanner(
              outcome: run.won ? GameOutcome.won : GameOutcome.lost,
              message: run.won
                  ? 'All ${OddRun.rounds} rounds!'
                  : 'Out of lives at round ${run.round}',
              detail: '${run.score} right',
              isNewRecord: _recorded && run.score == _best && run.score > 0,
              onPlayAgain: _newRun,
              playAgainLabel: 'New Run',
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Insets.md),
            child: Text(
              'Round ${run.round} of ${OddRun.rounds}: which one does not '
              'belong?',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium,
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
          ? Text('Tap the odd one out.', style: theme.textTheme.bodyMedium)
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  right
                      ? 'Right! ${round.reason}'
                      : 'Not that one. ${round.reason}',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: right ? GameColors.success : GameColors.danger,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (!run.isOver) ...[
                  const SizedBox(height: Insets.sm),
                  FilledButton.icon(
                    onPressed: _next,
                    icon: const Icon(Icons.arrow_forward, size: 18),
                    label: const Text('Next Round'),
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
    return Semantics(
      label:
          'Item ${index + 1}, ${round.describe(index)}'
          '${state == _CardState.odd ? ", the odd one out" : ""}'
          '${state == _CardState.wrong ? ", your pick" : ""}',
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
                  child: FittedBox(
                    child: Text(
                      '$item',
                      style: context.look.text.display(
                        26,
                        color: scheme.onSurface,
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
