import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Colours for vehicles; the target in an escape puzzle is always red.
const _vehicleColors = [
  Color(0xFF42A5F5),
  Color(0xFF66BB6A),
  Color(0xFFFFCA28),
  Color(0xFFAB47BC),
  Color(0xFF26C6DA),
  Color(0xFFFF7043),
  Color(0xFF8D6E63),
  Color(0xFF78909C),
  Color(0xFFEC407A),
  Color(0xFF9CCC65),
  Color(0xFF5C6BC0),
  Color(0xFFFFA726),
];

const _targetColor = Color(0xFFE53935);

/// The screen shared by Rush Hour, Unblock Me and Parking Jam.
///
/// Presentation only; the rules live in [TrafficGame].
class TrafficScreen extends StatefulWidget {
  final String title;
  final GameRules rules;
  final TrafficGoal goal;

  /// Each level: the fewest moves it needs, and its picture.
  final List<(int, List<String>)> levels;

  /// Best moves for level n (from 1) are stored under this prefix plus n.
  final String bestKeyPrefix;

  /// Draw wooden blocks rather than cars.
  final bool blocks;

  final int initialLevel;

  const TrafficScreen({
    super.key,
    required this.title,
    required this.rules,
    required this.goal,
    required this.levels,
    required this.bestKeyPrefix,
    this.blocks = false,
    this.initialLevel = 0,
  });

  @override
  State<TrafficScreen> createState() => _TrafficScreenState();
}

class _TrafficScreenState extends State<TrafficScreen> {
  late int _level = widget.initialLevel.clamp(0, widget.levels.length - 1);
  late TrafficGame _game = _load();

  final Map<int, int> _bests = {};
  bool _recorded = false;
  bool _usedHint = false;
  int? _selected;
  String Function(AppLocalizations l)? _notice;

  /// A vehicle being dragged, and how far, in squares, along its lane.
  int? _dragging;
  double _dragShift = 0;

  bool get _escape => widget.goal == TrafficGoal.escape;

  TrafficGame _load() =>
      TrafficGame(TrafficPuzzle.parse(widget.levels[_level].$2, widget.goal));

  int get _par => widget.levels[_level].$1;

  @override
  void initState() {
    super.initState();
    _loadBests();
  }

  Future<void> _loadBests() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      for (var i = 0; i < widget.levels.length; i++) {
        final v = prefs.getInt('${widget.bestKeyPrefix}${i + 1}');
        if (v != null) _bests[i] = v;
      }
    });
  }

  Future<void> _saveBest(int level, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('${widget.bestKeyPrefix}${level + 1}', value);
  }

  void _clear() {
    _selected = null;
    _notice = null;
    _recorded = false;
    _usedHint = false;
    _dragging = null;
  }

  void _setLevel(int index) {
    if (index < 0 || index >= widget.levels.length || index == _level) return;
    setState(() {
      _level = index;
      _game = _load();
      _clear();
    });
  }

  void _reset() => setState(() {
    _game.reset();
    _clear();
  });

  void _undo() => setState(() {
    _game.undo();
    _selected = null;
    _notice = null;
  });

  void _afterMove() {
    GameFeel.tick();
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    _selected = null;
    GameFeel.success();
    if (_usedHint) return;
    final best = _bests[_level];
    if (best == null || _game.moves < best) {
      _bests[_level] = _game.moves;
      _saveBest(_level, _game.moves);
    }
  }

  /// Drives a car forwards as far as it goes, out if the way is clear.
  void _driveForward(int i) {
    final v = _game.vehicle(i);
    if (v == null) return;
    if (_game.canLeave(i)) {
      _game.leave(i);
      _afterMove();
      return;
    }
    final reach = _game.reachable(i);
    final ahead = reach.where(
      (o) => v.facing > 0 ? o > v.offset : o < v.offset,
    );
    if (ahead.isEmpty) {
      _notice = (l) => l.g76CarBlocked;
      GameFeel.tap();
      return;
    }
    _game.slide(i, v.facing > 0 ? ahead.reduce(max) : ahead.reduce(min));
    _afterMove();
  }

  void _tapSquare(int row, int col) {
    if (_game.isSolved) return;
    setState(() {
      _notice = null;
      final here = _game.vehicleAt(row, col);
      if (here != null) {
        if (_escape) {
          _selected = _selected == here ? null : here;
        } else {
          _driveForward(here);
        }
        return;
      }
      final i = _selected;
      if (i == null) return;
      final offset = _game.offsetToCover(i, row, col);
      if (offset != null && _game.slide(i, offset)) {
        _afterMove();
      } else {
        _notice = (l) => l.g76BlockNoSlide;
        GameFeel.tap();
      }
    });
  }

  void _dragStart(int i) => setState(() {
    _dragging = i;
    _dragShift = 0;
    _selected = _escape ? i : null;
    _notice = null;
  });

  void _dragUpdate(double squares) => setState(() => _dragShift += squares);

  void _dragEnd() {
    final i = _dragging;
    if (i == null) return;
    setState(() {
      _dragging = null;
      final v = _game.vehicle(i);
      if (v == null) return;
      final wanted = v.offset + _dragShift.round();
      // Dragged off the end it faces, with the way clear: drive out.
      final beyond = v.facing > 0
          ? wanted + v.length > _game.size
          : v.facing < 0 && wanted < 0;
      if (!_escape && beyond && _game.canLeave(i)) {
        _game.leave(i);
        _afterMove();
        return;
      }
      // Otherwise slide as far towards the drop as the lane allows.
      final options = [v.offset, ..._game.reachable(i)];
      final best = options.reduce(
        (a, b) => (a - wanted).abs() <= (b - wanted).abs() ? a : b,
      );
      if (best != v.offset && _game.slide(i, best)) _afterMove();
    });
  }

  void _hint() {
    final move = _game.hint();
    setState(() {
      _selected = null;
      if (move == null) return;
      _usedHint = true;
      _notice = null;
      _game.apply(move);
      _afterMove();
    });
  }

  String _status(AppLocalizations l) {
    if (_game.isSolved) {
      return _escape ? l.g76WayOut : l.g76LotEmpty;
    }
    if (_notice case final notice?) return notice(l);
    if (_escape) {
      if (_selected != null) return l.g76TapLane;
      return widget.blocks ? l.g76DragBlock : l.g76DragCar;
    }
    final left = [
      for (var i = 0; i < _game.vehicleCount; i++)
        if (!_game.isGone(i)) i,
    ].length;
    return l.g76TapCar(left);
  }

  @override
  Widget build(BuildContext context) {
    final best = _bests[_level];
    final solvedCount = _bests.length;
    final hasNext = _level + 1 < widget.levels.length;
    final l = context.l10n;

    return GameScaffold(
      title: widget.title,
      rules: widget.rules,
      onRestart: _reset,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      actions: [
        IconButton(
          icon: const Icon(Icons.undo),
          tooltip: l.commonUndo,
          onPressed: _game.canUndo && !_game.isSolved ? _undo : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.commonMoves,
            value: _game.moves,
            highlighted: true,
          ),
          ScorePill.number(label: l.commonPar, value: _par),
          ScorePill(
            label: l.commonBest,
            value: best == null ? '—' : '$best',
            icon: Icons.emoji_events,
          ),
          ScorePill(
            label: l.commonSolved,
            value: '$solvedCount/${widget.levels.length}',
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.commonSolvedInMoves(_game.moves),
              detail: _usedHint
                  ? l.commonNotRecordedHint
                  : _game.moves == _par
                  ? l.commonPerfectPar(_par)
                  : l.commonParIs(_par),
              isNewRecord: !_usedHint && best == _game.moves,
              onPlayAgain: hasNext ? () => _setLevel(_level + 1) : _reset,
              playAgainLabel: hasNext ? l.commonNextLevel : l.commonPlayAgain,
            )
          : null,
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                tooltip: l.commonLevelPrevious,
                onPressed: _level > 0 ? () => _setLevel(_level - 1) : null,
                icon: const Icon(Icons.chevron_left),
              ),
              Text(
                l.commonLevelNumber(_level + 1),
                style: Theme.of(context).textTheme.titleMedium,
                textDirection: context.languageDirection,
              ),
              if (best != null) ...[
                const SizedBox(width: Insets.xs),
                Icon(
                  Icons.check_circle,
                  size: 18,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ],
              IconButton(
                tooltip: l.commonLevelNext,
                onPressed: hasNext ? () => _setLevel(_level + 1) : null,
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
          Expanded(
            child: GameBoard(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final side = min(constraints.maxWidth, constraints.maxHeight);
                  final cell = side / _game.size;
                  return Center(
                    child: SizedBox(
                      width: side,
                      height: side,
                      child: _Lot(
                        game: _game,
                        cell: cell,
                        escape: _escape,
                        blocks: widget.blocks,
                        selected: _selected,
                        dragging: _dragging,
                        dragShift: _dragShift,
                        onTapSquare: _tapSquare,
                        onDragStart: _dragStart,
                        onDragUpdate: (d) => _dragUpdate(d / cell),
                        onDragEnd: _dragEnd,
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

class _Lot extends StatelessWidget {
  final TrafficGame game;
  final double cell;
  final bool escape;
  final bool blocks;
  final int? selected;
  final int? dragging;
  final double dragShift;
  final void Function(int row, int col) onTapSquare;
  final ValueChanged<int> onDragStart;
  final ValueChanged<double> onDragUpdate;
  final VoidCallback onDragEnd;

  const _Lot({
    required this.game,
    required this.cell,
    required this.escape,
    required this.blocks,
    required this.selected,
    required this.dragging,
    required this.dragShift,
    required this.onTapSquare,
    required this.onDragStart,
    required this.onDragUpdate,
    required this.onDragEnd,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final scheme = Theme.of(context).colorScheme;
    final n = game.size;
    final targetRow = escape ? game.puzzle.vehicles.first.row : -1;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // The squares, for taps on empty ones.
        for (var r = 0; r < n; r++)
          for (var c = 0; c < n; c++)
            Positioned(
              left: c * cell,
              top: r * cell,
              width: cell,
              height: cell,
              child: Semantics(
                label: joinStates(context.l10n, [
                  context.l10n.commonCellAt(r + 1, c + 1),
                  if (game.vehicleAt(r, c) == null) context.l10n.commonEmpty,
                ]),
                button: true,
                excludeSemantics: true,
                onTap: () => onTapSquare(r, c),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onTapSquare(r, c),
                  child: Container(
                    margin: const EdgeInsets.all(1),
                    decoration: BoxDecoration(
                      color: surface.cell,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
              ),
            ),
        // The exit, on the right edge of the target's row.
        if (escape)
          Positioned(
            left: n * cell - 3,
            top: targetRow * cell + cell * 0.1,
            width: 8,
            height: cell * 0.8,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: _targetColor.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        // The vehicles.
        for (var i = 0; i < game.vehicleCount; i++)
          if (!game.isGone(i)) _vehicle(context, i, scheme),
      ],
    );
  }

  Widget _vehicle(BuildContext context, int i, ColorScheme scheme) {
    final v = game.vehicle(i)!;
    final shift = i == dragging ? dragShift : 0.0;
    final left = (v.col + (v.horizontal ? shift : 0)) * cell;
    final top = (v.row + (v.horizontal ? 0 : shift)) * cell;
    final width = (v.horizontal ? v.length : 1) * cell;
    final height = (v.horizontal ? 1 : v.length) * cell;
    final isTarget = escape && i == 0;
    final color = isTarget
        ? _targetColor
        : blocks
        ? const Color(0xFFC8A165)
        : _vehicleColors[i % _vehicleColors.length];
    final letter = game.puzzle.letters[i];
    final cells = v.cells;
    final l = context.l10n;
    final facing = switch ((v.horizontal, v.facing)) {
      (true, 1) => l.g76FacingRight,
      (true, -1) => l.g76FacingLeft,
      (false, 1) => l.g76FacingDown,
      (false, -1) => l.g76FacingUp,
      _ => v.horizontal ? l.g76LyingAcross : l.g76StandingUp,
    };

    return AnimatedPositioned(
      key: ValueKey(i),
      duration: i == dragging ? Duration.zero : motion(context, Motion.quick),
      curve: Motion.standard,
      left: left,
      top: top,
      width: width,
      height: height,
      child: Semantics(
        label: joinStates(l, [
          if (isTarget) l.g76Target(letter) else l.g76Vehicle(letter),
          facing,
          l.g76FromTo(
            cells.first.$1 + 1,
            cells.first.$2 + 1,
            cells.last.$1 + 1,
            cells.last.$2 + 1,
          ),
          if (selected == i) l.commonSelected,
        ]),
        button: true,
        excludeSemantics: true,
        onTap: () => onTapSquare(v.row, v.col),
        child: GestureDetector(
          onTap: () => onTapSquare(v.row, v.col),
          onHorizontalDragStart: v.horizontal ? (_) => onDragStart(i) : null,
          onHorizontalDragUpdate: v.horizontal
              ? (d) => onDragUpdate(d.delta.dx)
              : null,
          onHorizontalDragEnd: v.horizontal ? (_) => onDragEnd() : null,
          onVerticalDragStart: v.horizontal ? null : (_) => onDragStart(i),
          onVerticalDragUpdate: v.horizontal
              ? null
              : (d) => onDragUpdate(d.delta.dy),
          onVerticalDragEnd: v.horizontal ? null : (_) => onDragEnd(),
          child: Padding(
            padding: EdgeInsets.all(cell * 0.07),
            child: CustomPaint(
              painter: _VehiclePainter(
                color: color,
                horizontal: v.horizontal,
                facing: v.facing,
                selected: selected == i,
                blocks: blocks,
                shadow: ComicInk.of(context).shadow,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _VehiclePainter extends CustomPainter {
  final Color color;
  final bool horizontal;
  final int facing;
  final bool selected;
  final bool blocks;
  final Color shadow;

  const _VehiclePainter({
    required this.color,
    required this.horizontal,
    required this.facing,
    required this.selected,
    required this.blocks,
    required this.shadow,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final body = RRect.fromRectAndRadius(
      rect,
      Radius.circular(min(size.width, size.height) * (blocks ? 0.12 : 0.3)),
    );
    // Inked like every comic piece: a hard shadow, lifted further when
    // the vehicle is picked up.
    final depth = selected ? 5.0 : 3.0;
    canvas.drawRRect(body.shift(Offset(depth, depth)), Paint()..color = shadow);
    canvas.drawRRect(body, Paint()..color = color);
    if (blocks) {
      // Wood grain, along the block.
      final grain = Paint()
        ..color = GameColors.ink.withValues(alpha: 0.3)
        ..strokeWidth = 1.5;
      for (var k = 1; k < 4; k++) {
        if (horizontal) {
          final y = size.height * k / 4;
          canvas.drawLine(Offset(6, y), Offset(size.width - 6, y), grain);
        } else {
          final x = size.width * k / 4;
          canvas.drawLine(Offset(x, 6), Offset(x, size.height - 6), grain);
        }
      }
    } else {
      // A windscreen across the vehicle, and lights at the front.
      final glass = Paint()..color = Colors.white.withValues(alpha: 0.35);
      final short = min(size.width, size.height);
      if (horizontal) {
        final x = facing < 0 ? short * 0.35 : size.width - short * 0.55;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(x, short * 0.15, short * 0.2, short * 0.7),
            const Radius.circular(3),
          ),
          glass,
        );
      } else {
        final y = facing < 0 ? short * 0.35 : size.height - short * 0.55;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(short * 0.15, y, short * 0.7, short * 0.2),
            const Radius.circular(3),
          ),
          glass,
        );
      }
      if (facing != 0) {
        final light = Paint()..color = const Color(0xFFFFF59D);
        final r = short * 0.09;
        final pts = horizontal
            ? (facing > 0
                  ? [
                      Offset(size.width - r * 1.6, short * 0.25),
                      Offset(size.width - r * 1.6, short * 0.75),
                    ]
                  : [
                      Offset(r * 1.6, short * 0.25),
                      Offset(r * 1.6, short * 0.75),
                    ])
            : (facing > 0
                  ? [
                      Offset(short * 0.25, size.height - r * 1.6),
                      Offset(short * 0.75, size.height - r * 1.6),
                    ]
                  : [
                      Offset(short * 0.25, r * 1.6),
                      Offset(short * 0.75, r * 1.6),
                    ]);
        for (final p in pts) {
          canvas.drawCircle(p, r, light);
        }
      }
    }
    canvas.drawRRect(
      body.deflate(selected ? 1.75 : 1.25),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = selected ? 3.5 : 2.5
        ..color = GameColors.ink,
    );
  }

  @override
  bool shouldRepaint(_VehiclePainter old) =>
      old.color != color ||
      old.selected != selected ||
      old.facing != facing ||
      old.horizontal != horizontal ||
      old.blocks != blocks ||
      old.shadow != shadow;
}
