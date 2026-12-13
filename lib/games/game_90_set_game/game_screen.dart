import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

const _rules = GameRules(
  objective: 'Find triples until the deck runs out, as fast as you can.',
  rules: [
    'Every card has four features: how many marks, their colour, their '
        'shape and their fill.',
    'Three cards are a triple when each feature is the same on all three, '
        'or different on all three.',
    'Tap three cards. A triple is taken away and replaced; if not, you are '
        'told which feature breaks it.',
    'When no triple is on the table, three more cards are dealt.',
  ],
  tips: [
    'Any two cards have exactly one card that completes them. Pick two and '
        'work out the third, then look for it.',
    'A hint picks two cards of a triple, but the time is then not '
        'recorded.',
  ],
);

const List<Color> _colours = [
  Color(0xFF4A7FE0), // blue
  Color(0xFFE8A317), // amber
  Color(0xFFF15BB5), // pink
];
const List<String> _colourNames = ['blue', 'amber', 'pink'];
const List<String> _shapeNames = ['circle', 'triangle', 'square'];
const List<String> _fillNames = ['solid', 'striped', 'outlined'];
const List<String> _counts = ['one', 'two', 'three'];

String _featureName(Feature f) => switch (f) {
  Feature.count => 'count',
  Feature.colour => 'colour',
  Feature.shape => 'shape',
  Feature.fill => 'fill',
};

/// A card in words, for screen readers.
String describeCard(TripleCard card) {
  final n = featureOf(card, Feature.count);
  final shape = _shapeNames[featureOf(card, Feature.shape)];
  return '${_counts[n]} '
      '${_fillNames[featureOf(card, Feature.fill)]} '
      '${_colourNames[featureOf(card, Feature.colour)]} '
      '$shape${n > 0 ? "s" : ""}';
}

String _clock(int s) => '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}';

class _GameScreenState extends State<GameScreen> {
  static const _bestKey = 'game_90_besttime';

  late final Random _random = widget.random ?? Random();
  late TriplesGame _game = TriplesGame(random: _random);
  int? _best;
  int _seconds = 0;
  bool _recorded = false;
  bool _usedHint = false;
  String? _notice;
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
          HapticFeedback.mediumImpact();
          _notice = 'Triple!';
          _noticeBad = false;
        case TapResult.missed:
          HapticFeedback.heavyImpact();
          final broken = _game.lastBroken.map(_featureName).join(' and ');
          _notice =
              'Not a triple — the $broken '
              '${_game.lastBroken.length > 1 ? "are" : "is"} neither all '
              'the same nor all different.';
          _noticeBad = true;
        case TapResult.selected || TapResult.deselected:
          HapticFeedback.selectionClick();
          _notice = null;
        case TapResult.ignored:
          return;
      }
      if (_game.extraDeals > extras) {
        _notice = '${_notice ?? ''} No triple on the table — 3 cards added.'
            .trim();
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
    _notice = 'Two cards of a triple are picked — find the third.';
    _noticeBad = false;
  });

  @override
  Widget build(BuildContext context) {
    final game = _game;
    final best = _best;
    final table = game.table;
    final picked = game.picked.toSet();

    return GameScaffold(
      title: 'Triples',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: game.found > 0 && !game.isOver,
      statusBar: ScoreBar(
        pills: [
          ScorePill(label: 'Time', value: _clock(_seconds), highlighted: true),
          ScorePill.number(label: 'Found', value: game.found),
          ScorePill(
            label: 'Best',
            value: best == null ? '—' : _clock(best),
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: game.isOver
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'Deck cleared in ${_clock(_seconds)}',
              detail: _usedHint
                  ? 'Not recorded — you used a hint'
                  : '${game.found} triples, ${game.misses} '
                        '${game.misses == 1 ? "miss" : "misses"}',
              isNewRecord: !_usedHint && best == _seconds,
              onPlayAgain: _newGame,
            )
          : null,
      body: Column(
        children: [
          Text(
            'Deck: ${game.deckLeft}  ·  Misses: ${game.misses}',
            style: Theme.of(context).textTheme.bodySmall,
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
            _notice ?? 'Tap three cards that make a triple.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: _notice != null && _noticeBad ? GameColors.danger : null,
            ),
          ),
          const SizedBox(height: Insets.xs),
          OutlinedButton.icon(
            onPressed: game.isOver ? null : _hint,
            icon: const Icon(Icons.lightbulb_outline, size: 18),
            label: const Text('Hint'),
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
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label:
          'Card ${index + 1}, ${describeCard(card)}'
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
                ? Color.lerp(GameColors.cellLight, scheme.primary, 0.18)
                : GameColors.cellLight,
            borderRadius: Corners.smAll,
            border: Border.all(
              color: picked ? scheme.primary : GameColors.gridLineLight,
              width: picked ? 3 : 1,
            ),
            boxShadow: picked
                ? [
                    BoxShadow(
                      color: scheme.primary.withValues(alpha: 0.4),
                      blurRadius: 8,
                    ),
                  ]
                : null,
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
