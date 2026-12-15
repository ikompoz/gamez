import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Colours units are drawn in, with names for screen readers.
const List<(Color, String)> kSortPalette = [
  (Color(0xFFE53935), 'red'),
  (Color(0xFFFB8C00), 'orange'),
  (Color(0xFFFDD835), 'yellow'),
  (Color(0xFF43A047), 'green'),
  (Color(0xFF00ACC1), 'teal'),
  (Color(0xFF1E88E5), 'blue'),
  (Color(0xFF3949AB), 'indigo'),
  (Color(0xFF8E24AA), 'purple'),
  (Color(0xFFEC407A), 'pink'),
  (Color(0xFF6D4C41), 'brown'),
  (Color(0xFFB0BEC5), 'silver'),
  (Color(0xFFC0CA33), 'lime'),
];

/// The name of the colour a unit of [colour] is drawn in.
String sortColourName(AppLocalizations l, int colour) =>
    switch (kSortPalette[colour % kSortPalette.length].$2) {
      'red' => l.commonColorRed,
      'orange' => l.commonColorOrange,
      'yellow' => l.commonColorYellow,
      'green' => l.commonColorGreen,
      'teal' => l.commonColorTeal,
      'blue' => l.commonColorBlue,
      'indigo' => l.commonColorIndigo,
      'purple' => l.commonColorPurple,
      'pink' => l.commonColorPink,
      'brown' => l.commonColorBrown,
      'silver' => l.commonColorSilver,
      _ => l.commonColorLime,
    };

/// A level's name: its difficulty, or its number on a ladder.
String sortLevelName(AppLocalizations l, SortLevel level) =>
    switch (level.key) {
      'easy' => l.commonEasy,
      'medium' => l.commonMedium,
      'hard' => l.commonHard,
      final number => l.commonLevelNumber(number),
    };

/// The screen shared by Color Sort, Water Sort and Ball Sort.
///
/// Presentation only; the rules live in [SortGame].
class SortScreen extends StatefulWidget {
  final String title;
  final GameRules rules;
  final List<SortLevel> levels;

  /// Best moves are stored under this prefix plus the level's key.
  final String bestKeyPrefix;

  /// Draw units as balls rather than bands of liquid.
  final bool balls;

  /// Levels are a numbered ladder, stepped with arrows, rather than a
  /// handful of difficulties.
  final bool ladder;

  final int initialLevel;

  /// Injected by tests, for levels without a fixed seed.
  final Random? random;

  const SortScreen({
    super.key,
    required this.title,
    required this.rules,
    required this.levels,
    required this.bestKeyPrefix,
    this.balls = false,
    this.ladder = false,
    this.initialLevel = 0,
    this.random,
  });

  @override
  State<SortScreen> createState() => _SortScreenState();
}

class _SortScreenState extends State<SortScreen> {
  late int _level;
  late SortGame _game;
  late final Random _random = widget.random ?? Random();

  final Map<String, int> _bests = {};
  int? _selected;
  String Function(AppLocalizations l)? _notice;
  bool _recorded = false;
  bool _usedHint = false;

  SortLevel get _current => widget.levels[_level];

  @override
  void initState() {
    super.initState();
    _level = widget.initialLevel.clamp(0, widget.levels.length - 1);
    _deal();
    _loadBests();
  }

  void _deal() {
    final level = _current;
    _game = SortGame(
      level.config,
      random: level.seed == null ? _random : Random(level.seed),
    );
    _selected = null;
    _notice = null;
    _recorded = false;
    _usedHint = false;
  }

  String _bestKey(SortLevel level) => '${widget.bestKeyPrefix}${level.key}';

  Future<void> _loadBests() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      for (final level in widget.levels) {
        final value = prefs.getInt(_bestKey(level));
        if (value != null) _bests[level.key] = value;
      }
    });
  }

  Future<void> _saveBest(SortLevel level, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey(level), value);
  }

  void _setLevel(int index) {
    if (index < 0 || index >= widget.levels.length || index == _level) return;
    setState(() {
      _level = index;
      _deal();
    });
  }

  void _newDeal() => setState(_deal);

  void _restart() {
    setState(() {
      _game.restart();
      _selected = null;
      _notice = null;
      _recorded = false;
      _usedHint = false;
    });
  }

  void _undo() {
    setState(() {
      _game.undo();
      _selected = null;
      _notice = null;
    });
  }

  void _afterMove() {
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    _selected = null;
    GameFeel.success();
    if (_usedHint) return;
    final best = _bests[_current.key];
    if (best == null || _game.moves < best) {
      _bests[_current.key] = _game.moves;
      _saveBest(_current, _game.moves);
    }
  }

  bool _canPick(int tube) =>
      _game.tube(tube).isNotEmpty && !_game.isComplete(tube);

  void _tapTube(int tube) {
    if (_game.isSolved) return;
    setState(() {
      _notice = null;
      final from = _selected;
      if (from == null) {
        if (_canPick(tube)) _selected = tube;
        return;
      }
      if (from == tube) {
        _selected = null;
        return;
      }
      if (_game.move(from, tube)) {
        _selected = null;
        GameFeel.tick();
        _afterMove();
        return;
      }
      // Not a legal move: treat the tap as choosing that tube instead.
      if (_canPick(tube)) {
        _selected = tube;
      } else {
        _notice = widget.balls ? (l) => l.g71BallNoFit : (l) => l.g71PourNoFit;
        GameFeel.tap();
      }
    });
  }

  void _hint() {
    final (kind, move) = _game.hint();
    setState(() {
      _selected = null;
      switch (kind) {
        case SortHint.move:
          _usedHint = true;
          _notice = null;
          _game.move(move!.$1, move.$2);
          GameFeel.success();
          _afterMove();
        case SortHint.deadEnd:
          _notice = (l) => l.g71DeadEnd;
        case SortHint.unknown:
          _notice = (l) => l.commonHintTimeout;
        case SortHint.solved:
          break;
      }
    });
  }

  String _status(AppLocalizations l) {
    if (_game.isSolved) return l.g71AllSorted;
    if (_notice case final notice?) return notice(l);
    if (!_game.hasMoves) return l.g71NoMoves;
    if (_selected != null) {
      return widget.balls ? l.g71TapBallTarget : l.g71TapPourTarget;
    }
    return l.g71TapTube;
  }

  @override
  Widget build(BuildContext context) {
    final best = _bests[_current.key];
    final solvedCount = widget.levels
        .where((l) => _bests.containsKey(l.key))
        .length;
    final hasNext = widget.ladder && _level + 1 < widget.levels.length;
    final l = context.l10n;

    return GameScaffold(
      title: widget.title,
      rules: widget.rules,
      onRestart: _newDeal,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      actions: [
        IconButton(
          icon: const Icon(Icons.undo),
          tooltip: l.commonUndo,
          onPressed: _game.canUndo && !_game.isSolved ? _undo : null,
        ),
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: l.commonRestartDeal,
          onPressed: _game.moves > 0 ? _restart : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.commonMoves,
            value: _game.moves,
            highlighted: true,
          ),
          ScorePill(
            label: l.commonBest,
            value: best == null ? '—' : '$best',
            icon: Icons.emoji_events,
          ),
          if (widget.ladder)
            ScorePill(
              label: l.commonSolved,
              value: '$solvedCount/${widget.levels.length}',
            ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.g71SortedIn(_game.moves),
              detail: _usedHint
                  ? l.commonNotRecordedHint
                  : sortLevelName(l, _current),
              isNewRecord: !_usedHint && best == _game.moves,
              onPlayAgain: hasNext ? () => _setLevel(_level + 1) : _newDeal,
              playAgainLabel: hasNext
                  ? l.commonNextLevel
                  : widget.ladder
                  ? l.commonPlayAgain
                  : l.commonNewPuzzle,
            )
          : null,
      body: Column(
        children: [
          if (widget.ladder)
            _LadderPicker(
              index: _level,
              count: widget.levels.length,
              label: sortLevelName(l, _current),
              solved: best != null,
              onChanged: _setLevel,
            )
          else
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Insets.md),
              child: SegmentedButton<int>(
                segments: [
                  for (var i = 0; i < widget.levels.length; i++)
                    ButtonSegment(
                      value: i,
                      label: Text(
                        sortLevelName(l, widget.levels[i]),
                        textDirection: context.languageDirection,
                      ),
                    ),
                ],
                selected: {_level},
                onSelectionChanged: (v) => _setLevel(v.first),
                showSelectedIcon: false,
              ),
            ),
          Expanded(
            child: _Rack(
              game: _game,
              selected: _selected,
              balls: widget.balls,
              onTap: _tapTube,
            ),
          ),
        ],
      ),
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _status(l),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
            textDirection: context.languageDirection,
          ),
          const SizedBox(height: Insets.xs),
          OutlinedButton.icon(
            onPressed: _game.isSolved ? null : _hint,
            icon: const Icon(Icons.lightbulb_outline, size: 18),
            label: Text(l.commonHint, textDirection: context.languageDirection),
          ),
        ],
      ),
    );
  }
}

class _LadderPicker extends StatelessWidget {
  final int index;
  final int count;
  final String label;
  final bool solved;
  final ValueChanged<int> onChanged;

  const _LadderPicker({
    required this.index,
    required this.count,
    required this.label,
    required this.solved,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          tooltip: context.l10n.commonLevelPrevious,
          onPressed: index > 0 ? () => onChanged(index - 1) : null,
          icon: const Icon(Icons.chevron_left),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.titleMedium,
          textDirection: context.languageDirection,
        ),
        if (solved) ...[
          const SizedBox(width: Insets.xs),
          Icon(
            Icons.check_circle,
            size: 18,
            color: Theme.of(context).colorScheme.primary,
          ),
        ],
        IconButton(
          tooltip: context.l10n.commonLevelNext,
          onPressed: index + 1 < count ? () => onChanged(index + 1) : null,
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }
}

/// The tubes, in one row or two.
class _Rack extends StatelessWidget {
  final SortGame game;
  final int? selected;
  final bool balls;
  final ValueChanged<int> onTap;

  const _Rack({
    required this.game,
    required this.selected,
    required this.balls,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final count = game.tubeCount;
    final rows = count > 7 ? 2 : 1;
    final perRow = (count / rows).ceil();

    return LayoutBuilder(
      builder: (context, constraints) {
        // A tube is as wide as fits, and tall enough for its units plus
        // room to lift when chosen.
        // A tube of width w stands w × (0.85 per unit + 0.25 rim + 0.3
        // lift) tall; each row also has Insets.xs above and below. Sized
        // from that exactly, with no minimum: a floor of 16px overflowed
        // the rack when the win banner left it little height.
        final byWidth = constraints.maxWidth / perRow - Insets.xs;
        final perWidth = 0.85 * game.capacity + 0.55;
        final byHeight =
            (constraints.maxHeight / rows - Insets.xs * 2) / perWidth;
        final width = max(1.0, min(56.0, min(byWidth, byHeight)));

        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var row = 0; row < rows; row++)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: Insets.xs),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (
                      var i = row * perRow;
                      i < min(count, (row + 1) * perRow);
                      i++
                    )
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: Insets.xs / 2,
                        ),
                        child: _Tube(
                          index: i,
                          count: count,
                          units: game.tube(i),
                          capacity: game.capacity,
                          complete: game.isComplete(i),
                          selected: selected == i,
                          balls: balls,
                          width: width,
                          onTap: () => onTap(i),
                        ),
                      ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _Tube extends StatelessWidget {
  final int index;
  final int count;
  final List<int> units;
  final int capacity;
  final bool complete;
  final bool selected;
  final bool balls;
  final double width;
  final VoidCallback onTap;

  const _Tube({
    required this.index,
    required this.count,
    required this.units,
    required this.capacity,
    required this.complete,
    required this.selected,
    required this.balls,
    required this.width,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final unit = width * 0.85;
    final height = unit * capacity + width * 0.25;
    final lift = width * 0.3;
    final l = context.l10n;
    final names = units.map((c) => sortColourName(l, c));

    return Semantics(
      label: joinStates(l, [
        l.g71Tube(index + 1, count),
        if (units.isEmpty)
          l.commonEmpty
        else
          l.g71BottomToTop(names.join(', ')),
        if (complete) l.g71Complete,
        if (selected) l.commonSelected,
      ]),
      button: true,
      selected: selected,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: width,
          height: height + lift,
          child: AnimatedPadding(
            duration: motion(context, Motion.quick),
            curve: Motion.standard,
            padding: EdgeInsets.only(
              top: selected ? 0 : lift,
              bottom: selected ? lift : 0,
            ),
            child: CustomPaint(
              size: Size(width, height),
              painter: _TubePainter(
                units: units,
                capacity: capacity,
                balls: balls,
                complete: complete,
                selected: selected,
                ink: ComicInk.of(context),
                glass: GameSurface.of(context).cell,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TubePainter extends CustomPainter {
  final List<int> units;
  final int capacity;
  final bool balls;
  final bool complete;
  final bool selected;
  final ComicInk ink;
  final Color glass;

  _TubePainter({
    required this.units,
    required this.capacity,
    required this.balls,
    required this.complete,
    required this.selected,
    required this.ink,
    required this.glass,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final inset = w * 0.08;
    final radius = (w - inset * 2) / 2;
    final unit = (h - inset - w * 0.12) / capacity;

    // The inside of the tube: straight sides and a softly rounded bottom.
    // A fully round bottom clipped the lowest band so it read as a
    // smaller unit than the rest.
    final corner = Radius.circular(radius * 0.7);
    final inside = Path()
      ..addRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTRB(inset, w * 0.12, w - inset, h - inset),
          bottomLeft: corner,
          bottomRight: corner,
        ),
      );

    // An opaque tube on a hard ink shadow, like every comic piece.
    canvas.drawPath(
      inside.shift(Offset(selected ? 4 : 3, selected ? 4 : 3)),
      Paint()..color = ink.shadow,
    );
    canvas.drawPath(inside, Paint()..color = glass);

    canvas.save();
    canvas.clipPath(inside);
    for (var i = 0; i < units.length; i++) {
      final color = kSortPalette[units[i] % kSortPalette.length].$1;
      final bottom = h - inset - i * unit;
      if (balls) {
        final centre = Offset(w / 2, bottom - unit / 2);
        final r = min(radius, unit / 2) * 0.9;
        canvas.drawCircle(centre, r, Paint()..color = color);
        canvas.drawCircle(
          centre,
          r - 0.9,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.8
            ..color = GameColors.ink,
        );
      } else {
        // Liquid: bands run together, so neighbours of one colour merge.
        canvas.drawRect(
          Rect.fromLTRB(0, bottom - unit - 0.5, w, bottom + 1),
          Paint()..color = color,
        );
      }
    }
    canvas.restore();

    canvas.drawPath(
      inside,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = selected ? 3.5 : 2.5
        ..color = ink.line,
    );

    if (complete) {
      // A green stopper on a finished tube.
      final stopper = RRect.fromRectAndRadius(
        Rect.fromLTWH(inset - 1, 0, w - inset * 2 + 2, w * 0.14),
        const Radius.circular(3),
      );
      canvas.drawRRect(stopper, Paint()..color = GameColors.success);
      canvas.drawRRect(
        stopper.deflate(1),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = ink.line,
      );
    }
  }

  @override
  bool shouldRepaint(_TubePainter old) =>
      old.selected != selected ||
      old.complete != complete ||
      old.balls != balls ||
      old.glass != glass ||
      old.ink != ink ||
      old.units.join() != units.join();
}
