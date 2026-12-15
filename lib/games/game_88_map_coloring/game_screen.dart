import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Map Coloring — colour every country so no two neighbours match.
///
/// Presentation only; the rules live in [MapColoringGame].
class GameScreen extends StatefulWidget {
  final MapDifficulty difficulty;

  /// Fixes the deals. Tests use this.
  final Random? random;

  const GameScreen({
    super.key,
    this.difficulty = MapDifficulty.easy,
    this.random,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g88Objective,
  rules: [l.g88Rule1, l.g88Rule2, l.g88Rule3, l.g88Rule4],
  tips: [l.g88Tip1, l.g88Tip2],
);

/// The four colours, their names and the mark drawn on each.
const List<Color> _colours = [
  Color(0xFF4A7FE0),
  Color(0xFFE8A317),
  Color(0xFF2E9E6B),
  Color(0xFFD1495B),
];

/// A colour's name.
String _name(AppLocalizations l, int colour) => switch (colour) {
  0 => l.commonColorBlue,
  1 => l.commonColorAmber,
  2 => l.commonColorGreen,
  _ => l.commonColorRed,
};

String _clock(int s) => '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}'; // l10n-ignore

class _GameScreenState extends State<GameScreen> {
  late final Random _random = widget.random ?? Random();
  late MapDifficulty _difficulty = widget.difficulty;
  late MapColoringGame _game = _deal();
  final Map<MapDifficulty, int> _bests = {};

  /// The colour being painted; -1 is the eraser.
  int _brush = 0;
  int _seconds = 0;
  bool _recorded = false;
  bool _usedHint = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _loadBests();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_game.isSolved || _game.moves == 0) return;
      setState(() => _seconds++);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _bestKey(MapDifficulty d) => 'game_88_besttime_${d.name}';

  Future<void> _loadBests() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      for (final d in MapDifficulty.values) {
        final v = prefs.getInt(_bestKey(d));
        if (v != null) _bests[d] = v;
      }
    });
  }

  Future<void> _saveBest(MapDifficulty d, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey(d), value);
  }

  MapColoringGame _deal() => MapColoringGame(
    makeMap(_difficulty, _random.nextInt(1 << 30)),
    random: _random,
  );

  void _clear() {
    _seconds = 0;
    _recorded = false;
    _usedHint = false;
  }

  void _newMap() => setState(() {
    _game = _deal();
    _clear();
  });

  void _restart() => setState(() {
    _game.restart();
    _clear();
  });

  void _setDifficulty(MapDifficulty d) {
    if (d == _difficulty) return;
    _difficulty = d;
    _newMap();
  }

  void _after() {
    GameFeel.tick();
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    GameFeel.success();
    if (_usedHint) return;
    final best = _bests[_difficulty];
    if (best == null || _seconds < best) {
      _bests[_difficulty] = _seconds;
      _saveBest(_difficulty, _seconds);
    }
  }

  void _paint(int region) {
    if (_game.isSolved) return;
    setState(() {
      if (_game.paint(region, _brush)) {
        _after();
      } else if (_game.isGiven(region)) {
        GameFeel.tap();
      }
    });
  }

  void _hint() => setState(() {
    if (_game.hint() == null) return;
    _usedHint = true;
    _after();
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final game = _game;
    final best = _bests[_difficulty];
    final clashes = game.clashes.length;

    return GameScaffold(
      title: l.game88Name,
      rules: _rules(l),
      onRestart: _newMap,
      confirmRestart: game.moves > 0 && !game.isSolved,
      actions: [
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: l.commonClearColours,
          onPressed: game.moves > 0 ? _restart : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.commonTime,
            value: _clock(_seconds),
            highlighted: true,
          ),
          ScorePill.number(label: l.commonLeft, value: game.emptyCount),
          ScorePill(
            label: l.commonBest,
            value: best == null ? '—' : _clock(best),
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.g88ColouredIn(_clock(_seconds)),
              detail: _usedHint
                  ? l.commonNotRecordedHint
                  : l.commonCellState(
                      levelName(l, _difficulty),
                      l.g88Countries(_difficulty.regions),
                    ),
              isNewRecord: !_usedHint && best == _seconds,
              onPlayAgain: _newMap,
              playAgainLabel: l.g88NewMap,
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Insets.md),
            child: SegmentedButton<MapDifficulty>(
              segments: [
                for (final d in MapDifficulty.values)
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
                  final cell = min(
                    constraints.maxWidth / game.puzzle.cols,
                    constraints.maxHeight / game.puzzle.rows,
                  );
                  return Center(
                    child: SizedBox(
                      width: cell * game.puzzle.cols,
                      height: cell * game.puzzle.rows,
                      child: _Map(game: game, cell: cell, onTap: _paint),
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
            game.isSolved
                ? l.g88AllColoured
                : clashes > 0
                ? l.g88Clashes(clashes)
                : l.g88PickColour,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
            textDirection: context.languageDirection,
          ),
          const SizedBox(height: Insets.xs),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: Insets.xs,
            runSpacing: Insets.xs,
            children: [
              for (var k = 0; k < kColours; k++)
                _Swatch(
                  colour: k,
                  selected: _brush == k,
                  onTap: () => setState(() => _brush = k),
                ),
              _Swatch(
                colour: -1,
                selected: _brush == -1,
                onTap: () => setState(() => _brush = -1),
              ),
              IconButton.outlined(
                tooltip: l.commonHint,
                onPressed: game.isSolved ? null : _hint,
                icon: const Icon(Icons.lightbulb_outline),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A colour to paint with, or the eraser when [colour] is -1.
class _Swatch extends StatelessWidget {
  final int colour;
  final bool selected;
  final VoidCallback onTap;

  const _Swatch({
    required this.colour,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final eraser = colour < 0;
    return Semantics(
      label: eraser
          ? context.l10n.g88Eraser
          : context.l10n.g88Paint(_name(context.l10n, colour)),
      selected: selected,
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: motion(context, Motion.quick),
          curve: Motion.standard,
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: eraser ? scheme.surfaceContainerHighest : _colours[colour],
            border: Border.all(
              color: selected ? scheme.onSurface : Colors.transparent,
              width: 3,
            ),
          ),
          child: eraser
              ? Icon(Icons.auto_fix_off, size: 20, color: scheme.onSurface)
              : SizedBox.expand(
                  child: CustomPaint(
                    painter: _MarkPainter(colour, Colors.white, solid: false),
                  ),
                ),
        ),
      ),
    );
  }
}

class _Map extends StatelessWidget {
  final MapColoringGame game;
  final double cell;
  final void Function(int region) onTap;

  const _Map({required this.game, required this.cell, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final p = game.puzzle;
    final surface = GameSurface.of(context);
    final ink = Theme.of(context).colorScheme.onSurface;
    final clashes = game.clashes;
    return GestureDetector(
      // Each square or edge carries its own labelled node; the board-wide
      // detector would only add an unlabelled tap for screen readers.
      excludeFromSemantics: true,
      behavior: HitTestBehavior.opaque,
      onTapUp: (d) {
        final r = (d.localPosition.dy / cell).floor();
        final c = (d.localPosition.dx / cell).floor();
        if (r < 0 || c < 0 || r >= p.rows || c >= p.cols) return;
        onTap(game.regionAt(r, c));
      },
      child: Stack(
        children: [
          SizedBox.expand(
            child: CustomPaint(
              painter: _MapPainter(
                game: game,
                colours: [for (var i = 0; i < p.count; i++) game.colourOf(i)],
                empty: surface.cell,
                ink: ink,
              ),
            ),
          ),
          // One node per country for screen readers, on its deepest square.
          for (var i = 0; i < p.count; i++)
            Positioned(
              left: p.anchors[i].$2 * cell,
              top: p.anchors[i].$1 * cell,
              width: cell,
              height: cell,
              child: Semantics(
                label: joinStates(l, [
                  l.g88Country(i + 1),
                  if (game.colourOf(i) < 0)
                    l.g88Uncoloured
                  else
                    _name(l, game.colourOf(i)),
                  if (game.isGiven(i)) l.commonGiven,
                  l.g88Borders(p.neighbours[i].length),
                  if (clashes.contains(i)) l.g88Clash,
                ]),
                button: !game.isGiven(i),
                excludeSemantics: true,
                onTap: () => onTap(i),
                child: const SizedBox.expand(),
              ),
            ),
        ],
      ),
    );
  }
}

/// The countries, their borders, red borders where neighbours clash, and
/// each colour's mark on the country's deepest square.
class _MapPainter extends CustomPainter {
  final MapColoringGame game;
  final List<int> colours;
  final Color empty;
  final Color ink;

  _MapPainter({
    required this.game,
    required this.colours,
    required this.empty,
    required this.ink,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final p = game.puzzle;
    final cell = size.width / p.cols;
    for (var r = 0; r < p.rows; r++) {
      for (var c = 0; c < p.cols; c++) {
        final k = colours[p.owner[r][c]];
        canvas.drawRect(
          Rect.fromLTWH(c * cell, r * cell, cell + 0.5, cell + 0.5),
          Paint()..color = k < 0 ? empty : _colours[k],
        );
      }
    }

    final border = Paint()
      ..color = ink.withValues(alpha: 0.85)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    final clash = Paint()
      ..color = GameColors.danger
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    final clashes = <(Offset, Offset)>[];
    for (var r = 0; r < p.rows; r++) {
      for (var c = 0; c < p.cols; c++) {
        final a = p.owner[r][c];
        if (c + 1 < p.cols && p.owner[r][c + 1] != a) {
          final line = (
            Offset((c + 1) * cell, r * cell),
            Offset((c + 1) * cell, (r + 1) * cell),
          );
          canvas.drawLine(line.$1, line.$2, border);
          if (game.clashBetween(a, p.owner[r][c + 1])) clashes.add(line);
        }
        if (r + 1 < p.rows && p.owner[r + 1][c] != a) {
          final line = (
            Offset(c * cell, (r + 1) * cell),
            Offset((c + 1) * cell, (r + 1) * cell),
          );
          canvas.drawLine(line.$1, line.$2, border);
          if (game.clashBetween(a, p.owner[r + 1][c])) clashes.add(line);
        }
      }
    }
    for (final (a, b) in clashes) {
      canvas.drawLine(a, b, clash);
    }
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..color = ink.withValues(alpha: 0.85)
        ..strokeWidth = 2.5
        ..style = PaintingStyle.stroke,
    );

    for (var i = 0; i < p.count; i++) {
      final (r, c) = p.anchors[i];
      final box = Rect.fromLTWH(c * cell, r * cell, cell, cell);
      if (colours[i] >= 0) {
        canvas.save();
        canvas.translate(box.left, box.top);
        _MarkPainter(
          colours[i],
          Colors.white,
          solid: game.isGiven(i),
        ).paint(canvas, box.size);
        canvas.restore();
      }
      if (game.isGiven(i)) {
        canvas.drawCircle(
          box.center,
          cell * 0.09,
          Paint()..color = Colors.black.withValues(alpha: 0.6),
        );
      }
    }
  }

  @override
  bool shouldRepaint(_MapPainter old) => true;
}

/// Each colour's own shape — circle, triangle, square, diamond — so
/// colours can be told apart without seeing them.
class _MarkPainter extends CustomPainter {
  final int colour;
  final Color color;
  final bool solid;

  const _MarkPainter(this.colour, this.color, {required this.solid});

  @override
  void paint(Canvas canvas, Size size) {
    final s = min(size.width, size.height) * 0.27;
    final o = size.center(Offset.zero);
    final paint = Paint()
      ..color = color.withValues(alpha: 0.9)
      ..style = solid ? PaintingStyle.fill : PaintingStyle.stroke
      ..strokeWidth = max(1.5, s * 0.22)
      ..strokeJoin = StrokeJoin.round;
    switch (colour) {
      case 0:
        canvas.drawCircle(o, s, paint);
      case 1:
        canvas.drawPath(
          Path()
            ..moveTo(o.dx, o.dy - s)
            ..lineTo(o.dx + s, o.dy + s * 0.8)
            ..lineTo(o.dx - s, o.dy + s * 0.8)
            ..close(),
          paint,
        );
      case 2:
        canvas.drawRect(
          Rect.fromCenter(center: o, width: s * 1.7, height: s * 1.7),
          paint,
        );
      default:
        canvas.drawPath(
          Path()
            ..moveTo(o.dx, o.dy - s)
            ..lineTo(o.dx + s, o.dy)
            ..lineTo(o.dx, o.dy + s)
            ..lineTo(o.dx - s, o.dy)
            ..close(),
          paint,
        );
    }
  }

  @override
  bool shouldRepaint(_MarkPainter old) =>
      old.colour != colour || old.color != color || old.solid != solid;
}
