import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Mental Rotation — pick the option that is the shape turned, not
/// flipped.
///
/// Presentation only; the rules live in [RotationRun].
class GameScreen extends StatefulWidget {
  /// Fixes the shapes. Tests use this.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g96Objective,
  rules: [
    l.g96Rule1,
    l.g96Rule2(RotationRun.seconds),
    l.g96Rule3(RotationRun.rounds),
  ],
  tips: [l.g96Tip1, l.g96Tip2],
);

const Color _shapeColour = Color(0xFF4A7FE0);

class _GameScreenState extends State<GameScreen> {
  static const _bestKey = 'game_96_bestscore';

  late final Random _random = widget.random ?? Random();
  late RotationRun _run = RotationRun(random: _random);
  int _best = 0;
  int _left = RotationRun.seconds;
  int? _lastPoints;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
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

  void _tick() {
    if (_run.answered) return;
    setState(() {
      _left--;
      if (_left <= 0) {
        _left = 0;
        _run.timeOut();
        _lastPoints = 0;
        GameFeel.error();
        _after();
      }
    });
  }

  void _after() {
    if (_run.isOver && _run.score > _best) {
      _best = _run.score;
      _saveBest(_best);
    }
  }

  void _pick(int i) {
    setState(() {
      final points = _run.pick(i, _left);
      if (points == null) return;
      _lastPoints = points;
      if (points > 0) {
        GameFeel.success();
      } else {
        GameFeel.error();
      }
      _after();
    });
  }

  void _next() => setState(() {
    _run.next();
    _left = RotationRun.seconds;
    _lastPoints = null;
  });

  void _newRun() => setState(() {
    _run = RotationRun(random: _random);
    _left = RotationRun.seconds;
    _lastPoints = null;
  });

  String _result(AppLocalizations l) {
    final r = _run.current;
    final turn = switch (r.quarters) {
      1 => l.g96QuarterCw,
      2 => l.g96HalfTurn,
      _ => l.g96QuarterCcw,
    };
    if (_run.picked == -1) return l.g96TimeUp(r.answer + 1, turn);
    if (_lastPoints case final points? when points > 0) {
      return l.g96RightTurn(turn, points);
    }
    return l.g96NotThat(r.answer + 1, turn);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final run = _run;
    final round = run.current;
    final theme = Theme.of(context);
    final shapes = [round.reference, ...round.options];
    final extent = shapes
        .expand((s) => s.map((c) => max(c.$1, c.$2) + 1))
        .reduce(max);

    return GameScaffold(
      title: l.game96Name,
      rules: _rules(l),
      onRestart: _newRun,
      confirmRestart: run.index > 0 && !run.isOver,
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.commonRound,
            value: '${run.index + 1}/${RotationRun.rounds}',
          ),
          ScorePill.number(
            label: l.commonScore,
            value: run.score,
            highlighted: true,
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
              outcome: GameOutcome.won,
              message: l.commonPoints(run.score),
              detail: l.g96RightOf(run.right, RotationRun.rounds),
              isNewRecord: run.score == _best && run.score > 0,
              onPlayAgain: _newRun,
              playAgainLabel: l.commonNewRun,
            )
          : null,
      body: LayoutBuilder(
        builder: (context, constraints) {
          // The shape on top, then the four options two by two.
          final unit = min(
            (constraints.maxWidth - 3 * Insets.md) / 2,
            (constraints.maxHeight - 90) / 2.8,
          );
          return Column(
            children: [
              Semantics(
                label: l.g96Shape(_describe(round.reference)),
                excludeSemantics: true,
                child: SizedBox.square(
                  dimension: unit * 0.75,
                  child: _ShapeBox(
                    cells: round.reference,
                    extent: extent,
                    highlight: null,
                  ),
                ),
              ),
              const SizedBox(height: Insets.xs),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Insets.md),
                child: Text(
                  l.g96Which,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium,
                  textDirection: context.languageDirection,
                ),
              ),
              const SizedBox(height: Insets.xs),
              SizedBox(
                width: unit * 2 + Insets.md,
                child: LinearProgressIndicator(
                  value: _left / RotationRun.seconds,
                  color: _left <= 3 ? GameColors.danger : null,
                  semanticsLabel: l.g96TimeLeft(_left),
                ),
              ),
              const SizedBox(height: Insets.sm),
              SizedBox(
                width: unit * 2 + Insets.md,
                height: unit * 2 + Insets.md,
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: Insets.md,
                  crossAxisSpacing: Insets.md,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    for (var i = 0; i < 4; i++)
                      Semantics(
                        label: joinStates(l, [
                          l.g96Option(i + 1),
                          _describe(round.options[i]),
                          if (run.answered && i == round.answer) l.g96TheTurned,
                          if (run.answered &&
                              i == run.picked &&
                              i != round.answer)
                            l.commonYourPick,
                        ]),
                        button: !run.answered,
                        excludeSemantics: true,
                        onTap: () => _pick(i),
                        child: GestureDetector(
                          onTap: () => _pick(i),
                          child: _ShapeBox(
                            cells: round.options[i],
                            extent: extent,
                            highlight: !run.answered
                                ? null
                                : i == round.answer
                                ? GameColors.success
                                : i == run.picked
                                ? GameColors.danger
                                : null,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
      footer: run.answered
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _result(l),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: (_lastPoints ?? 0) > 0
                        ? GameColors.success
                        : GameColors.danger,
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
            )
          : Text(
              l.commonSecondsCount(_left),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: _left <= 3 ? GameColors.danger : null,
              ),
              textDirection: context.languageDirection,
            ),
    );
  }
}

/// A shape in words, row by row, for screen readers.
String _describe(Cells cells) {
  final rows = cells.map((c) => c.$1).reduce(max) + 1;
  final cols = cells.map((c) => c.$2).reduce(max) + 1;
  return [
    for (var r = 0; r < rows; r++)
      [
        for (var c = 0; c < cols; c++)
          cells.contains((r, c)) ? 'X' : 'o', // l10n-ignore
      ].join(),
  ].join(' / ');
}

class _ShapeBox extends StatelessWidget {
  final Cells cells;
  final int extent;
  final Color? highlight;

  const _ShapeBox({
    required this.cells,
    required this.extent,
    required this.highlight,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    return AnimatedContainer(
      duration: motion(context, Motion.quick),
      padding: const EdgeInsets.all(Insets.sm),
      // An inked card on a hard shadow; the verdict rings it in colour.
      decoration: ComicInk.of(context)
          .tile(
            fill: highlight == null
                ? surface.cell
                : Color.alphaBlend(
                    highlight!.withValues(alpha: 0.15),
                    surface.cell,
                  ),
            radius: Corners.md,
            width: 2.5,
          )
          .copyWith(
            border: highlight == null
                ? null
                : Border.all(color: highlight!, width: 3.5),
          ),
      child: SizedBox.expand(
        child: CustomPaint(painter: _ShapePainter(cells, extent)),
      ),
    );
  }
}

/// Draws the shape centred, with the same square size for every shape in
/// a round, so sizes cannot give the answer away.
class _ShapePainter extends CustomPainter {
  final Cells cells;
  final int extent;

  const _ShapePainter(this.cells, this.extent);

  @override
  void paint(Canvas canvas, Size size) {
    final cell = min(size.width, size.height) / extent;
    final rows = cells.map((c) => c.$1).reduce(max) + 1;
    final cols = cells.map((c) => c.$2).reduce(max) + 1;
    final origin = Offset(
      (size.width - cols * cell) / 2,
      (size.height - rows * cell) / 2,
    );
    final fill = Paint()..color = _shapeColour;
    // Squares outlined in ink, like the pieces of Pentomino.
    final edge = Paint()
      ..color = GameColors.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    for (final (r, c) in cells) {
      final rect = Rect.fromLTWH(
        origin.dx + c * cell,
        origin.dy + r * cell,
        cell,
        cell,
      ).deflate(0.5);
      canvas.drawRect(rect, fill);
      canvas.drawRect(rect, edge);
    }
  }

  @override
  bool shouldRepaint(_ShapePainter old) =>
      old.extent != extent || keyOf(old.cells) != keyOf(cells);
}
