import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Triples — find three cards that are, feature by feature, all the same
/// or all different.
///
/// Presentation only; the rules live in [TriplesGame].
class GameScreen extends StatefulWidget {
  /// Fixes the deals. Tests use this.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g90Objective,
  rules: [l.g90Rule1, l.g90Rule2, l.g90Rule3, l.g90Rule4],
  tips: [l.g90Tip1, l.g90Tip2],
);

const List<Color> _colours = [
  Color(0xFF4A7FE0), // blue
  Color(0xFFE8A317), // amber
  Color(0xFFF15BB5), // pink
];
String _featureName(AppLocalizations l, Feature f) => switch (f) {
  Feature.count => l.g90FeatCount,
  Feature.colour => l.g90FeatColour,
  Feature.shape => l.g90FeatShape,
  Feature.fill => l.g90FeatFill,
};

/// A card in words, for screen readers: its marks, their colour and fill.
String describeCard(AppLocalizations l, TripleCard card) {
  final n = featureOf(card, Feature.count) + 1;
  return joinStates(l, [
    switch (featureOf(card, Feature.shape)) {
      0 => l.g90Circles(n),
      1 => l.g90Triangles(n),
      _ => l.g90Squares(n),
    },
    switch (featureOf(card, Feature.colour)) {
      0 => l.g90Blue,
      1 => l.g90Amber,
      _ => l.g90Pink,
    },
    switch (featureOf(card, Feature.fill)) {
      0 => l.g90Solid,
      1 => l.g90Striped,
      _ => l.g90Outlined,
    },
  ]);
}

String _clock(int s) => '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}'; // l10n-ignore

class _GameScreenState extends State<GameScreen> {
  static const _bestKey = 'game_90_besttime';

  late final Random _random = widget.random ?? Random();
  late TriplesGame _game = TriplesGame(random: _random);
  int? _best;
  int _seconds = 0;
  bool _recorded = false;
  bool _usedHint = false;
  String Function(AppLocalizations l)? _notice;
  bool _noticeBad = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_game.isOver) return;
      setState(() => _seconds++);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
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

  void _newGame() => setState(() {
    _game = TriplesGame(random: _random);
    _seconds = 0;
    _recorded = false;
    _usedHint = false;
    _notice = null;
  });

  void _tap(int index) {
    final extras = _game.extraDeals;
    setState(() {
      final result = _game.tap(index);
      switch (result) {
        case TapResult.found:
          GameFeel.success();
          _notice = (l) => l.g90Triple;
          _noticeBad = false;
        case TapResult.missed:
          GameFeel.error();
          final broken = _game.lastBroken.toList();
          _notice = (l) =>
              l.g90NotTriple(broken.map((f) => _featureName(l, f)).join(', '));
          _noticeBad = true;
        case TapResult.selected || TapResult.deselected:
          GameFeel.tick();
          _notice = null;
        case TapResult.ignored:
          return;
      }
      if (_game.extraDeals > extras) {
        final before = _notice;
        _notice = (l) =>
            [if (before != null) before(l), l.g90CardsAdded].join(' ');
      }
      _after();
    });
  }

  void _after() {
    if (!_game.isOver || _recorded) return;
    _recorded = true;
    if (_usedHint) return;
    final best = _best;
    if (best == null || _seconds < best) {
      _best = _seconds;
      _saveBest(_seconds);
    }
  }

  void _hint() => setState(() {
    if (_game.hint() == null) return;
    _usedHint = true;
    _notice = (l) => l.g90HintPicked;
    _noticeBad = false;
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final game = _game;
    final best = _best;
    final table = game.table;
    final picked = game.picked.toSet();

    return GameScaffold(
      title: l.game90Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: game.found > 0 && !game.isOver,
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.commonTime,
            value: _clock(_seconds),
            highlighted: true,
          ),
          ScorePill.number(label: l.commonFound, value: game.found),
          ScorePill(
            label: l.commonBest,
            value: best == null ? '—' : _clock(best),
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: game.isOver
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.g90DeckCleared(_clock(_seconds)),
              detail: _usedHint
                  ? l.commonNotRecordedHint
                  : joinStates(l, [
                      l.g90TriplesCount(game.found),
                      l.g90MissesCount(game.misses),
                    ]),
              isNewRecord: !_usedHint && best == _seconds,
              onPlayAgain: _newGame,
            )
          : null,
      body: Column(
        children: [
          Text(
            l.g90DeckLine(game.deckLeft, game.misses),
            style: Theme.of(context).textTheme.bodySmall,
            textDirection: context.languageDirection,
          ),
          Expanded(
            child: GameBoard(
              child: LayoutBuilder(
                builder: (context, constraints) => _Table(
                  cards: table,
                  picked: picked,
                  size: constraints.biggest,
                  onTap: _tap,
                ),
              ),
            ),
          ),
        ],
      ),
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _notice?.call(l) ?? l.g90TapThree,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: _notice != null && _noticeBad ? GameColors.danger : null,
            ),
            textDirection: context.languageDirection,
          ),
          const SizedBox(height: Insets.xs),
          OutlinedButton.icon(
            onPressed: game.isOver ? null : _hint,
            icon: const Icon(Icons.lightbulb_outline, size: 18),
            label: Text(l.commonHint, textDirection: context.languageDirection),
          ),
        ],
      ),
    );
  }
}

/// The cards, laid out in the column count that makes them largest.
class _Table extends StatelessWidget {
  final List<TripleCard> cards;
  final Set<int> picked;
  final Size size;
  final void Function(int index) onTap;

  const _Table({
    required this.cards,
    required this.picked,
    required this.size,
    required this.onTap,
  });

  static const double _gap = 6;

  /// Cards are landscape, width to height.
  static const double _aspect = 1.55;

  @override
  Widget build(BuildContext context) {
    var bestW = 0.0, bestCols = 3;
    for (final cols in [2, 3, 4]) {
      final rows = (cards.length / cols).ceil();
      final w = min(
        (size.width - _gap * (cols - 1)) / cols,
        (size.height - _gap * (rows - 1)) / rows * _aspect,
      );
      if (w > bestW) {
        bestW = w;
        bestCols = cols;
      }
    }
    final w = bestW, h = bestW / _aspect;
    final rows = (cards.length / bestCols).ceil();
    final totalW = bestCols * w + (bestCols - 1) * _gap;
    final totalH = rows * h + (rows - 1) * _gap;
    return Center(
      child: SizedBox(
        width: totalW,
        height: totalH,
        child: Stack(
          children: [
            for (var i = 0; i < cards.length; i++)
              Positioned(
                left: (i % bestCols) * (w + _gap),
                top: (i ~/ bestCols) * (h + _gap),
                width: w,
                height: h,
                child: _Card(
                  key: ValueKey(cards[i]),
                  index: i,
                  card: cards[i],
                  picked: picked.contains(i),
                  onTap: () => onTap(i),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final int index;
  final TripleCard card;
  final bool picked;
  final VoidCallback onTap;

  const _Card({
    super.key,
    required this.index,
    required this.card,
    required this.picked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Semantics(
      label: joinStates(l, [
        l.g90Card(index + 1),
        describeCard(l, card),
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
          // A paper card in ink. A picked one is lifted (a deeper shadow
          // and a thicker line), not tinted, so the marks keep their colour.
          transform: Matrix4.translationValues(
            picked ? -2 : 0,
            picked ? -2 : 0,
            0,
          ),
          decoration: BoxDecoration(
            color: ComicCards.paper,
            borderRadius: Corners.smAll,
            border: Border.all(color: GameColors.ink, width: picked ? 3.5 : 2),
            boxShadow: [
              BoxShadow(
                color: ComicInk.of(context).shadow,
                offset: Offset(picked ? 5 : 2.5, picked ? 5 : 2.5),
              ),
            ],
          ),
          child: SizedBox.expand(
            child: CustomPaint(painter: _CardPainter(card)),
          ),
        ),
      ),
    );
  }
}

/// One to three marks in a row: a circle, triangle or square, filled
/// solid, striped or left as an outline.
class _CardPainter extends CustomPainter {
  final TripleCard card;

  const _CardPainter(this.card);

  @override
  void paint(Canvas canvas, Size size) {
    final n = featureOf(card, Feature.count) + 1;
    final colour = _colours[featureOf(card, Feature.colour)];
    final shape = featureOf(card, Feature.shape);
    final fill = featureOf(card, Feature.fill);

    final mark = min(size.height * 0.5, size.width / 4.2);
    final gap = mark * 0.3;
    final rowW = n * mark + (n - 1) * gap;
    final stroke = max(1.5, mark * 0.09);
    for (var k = 0; k < n; k++) {
      final box = Rect.fromLTWH(
        (size.width - rowW) / 2 + k * (mark + gap),
        (size.height - mark) / 2,
        mark,
        mark,
      );
      final path = switch (shape) {
        0 => Path()..addOval(box.deflate(stroke / 2)),
        1 =>
          Path()
            ..moveTo(box.center.dx, box.top + stroke)
            ..lineTo(box.right - stroke / 2, box.bottom - stroke / 2)
            ..lineTo(box.left + stroke / 2, box.bottom - stroke / 2)
            ..close(),
        _ => Path()..addRect(box.deflate(mark * 0.1)),
      };
      if (fill == 0) {
        canvas.drawPath(path, Paint()..color = colour);
      } else if (fill == 1) {
        canvas.save();
        canvas.clipPath(path);
        final lines = Paint()
          ..color = colour
          ..strokeWidth = max(1.0, mark * 0.06);
        for (var x = box.left - mark; x < box.right; x += mark * 0.18) {
          canvas.drawLine(
            Offset(x, box.bottom),
            Offset(x + mark, box.top),
            lines,
          );
        }
        canvas.restore();
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = colour
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke
          ..strokeJoin = StrokeJoin.round,
      );
    }
  }

  @override
  bool shouldRepaint(_CardPainter old) => old.card != card;
}
