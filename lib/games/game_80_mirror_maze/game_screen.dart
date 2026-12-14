import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Mirror Maze — place mirrors to steer a laser through every target.
///
/// Presentation only; the rules live in [MirrorGame].
class GameScreen extends StatefulWidget {
  /// Starting level, from 0. Tests use this.
  final int level;

  const GameScreen({super.key, this.level = 0});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Place mirrors so the laser passes through every target.',
  rules: [
    'Tap an empty square to place a mirror; tap again to turn it, and a '
        'third time to take it away.',
    'Each level gives exactly as many mirrors as it needs — no more.',
    'Walls stop the beam. Grey mirrors are fixed. Targets let it through.',
  ],
  tips: [
    'Trace the beam backwards from the last target.',
    'A fixed mirror can save you one of your own.',
  ],
);

const _beamColor = Color(0xFFFF5252);

class _GameScreenState extends State<GameScreen> {
  late int _level = widget.level.clamp(0, kMirrorLevels.length - 1);
  late MirrorGame _game = MirrorGame(levelAt(_level));
  final Map<int, int> _bests = {};
  bool _recorded = false;
  bool _usedHint = false;
  String? _notice;

  @override
  void initState() {
    super.initState();
    _loadBests();
  }

  String _bestKey(int level) => 'game_80_bestscore_${level + 1}';

  Future<void> _loadBests() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      for (var i = 0; i < kMirrorLevels.length; i++) {
        final v = prefs.getInt(_bestKey(i));
        if (v != null) _bests[i] = v;
      }
    });
  }

  Future<void> _saveBest(int level, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey(level), value);
  }

  void _clear() {
    _recorded = false;
    _usedHint = false;
    _notice = null;
  }

  void _setLevel(int index) {
    if (index < 0 || index >= kMirrorLevels.length || index == _level) return;
    setState(() {
      _level = index;
      _game = MirrorGame(levelAt(_level));
      _clear();
    });
  }

  void _reset() => setState(() {
    _game.reset();
    _clear();
  });

  void _afterMove() {
    GameFeel.tick();
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    GameFeel.success();
    if (_usedHint) return;
    final best = _bests[_level];
    if (best == null || _game.moves < best) {
      _bests[_level] = _game.moves;
      _saveBest(_level, _game.moves);
    }
  }

  void _tap(int r, int c) {
    if (_game.isSolved) return;
    setState(() {
      _notice = null;
      if (!_game.isFree(r, c)) return;
      if (_game.cycle(r, c)) {
        _afterMove();
      } else if (!_game.isPlaced(r, c) && _game.mirrorsLeft <= 0) {
        _notice = 'No mirrors left — move one you have placed.';
        GameFeel.tap();
      }
    });
  }

  void _hint() => setState(() {
    if (_game.hint() == null) return;
    _usedHint = true;
    _notice = null;
    _afterMove();
  });

  String get _status {
    if (_game.isSolved) return 'Every target is lit.';
    if (_notice != null) return _notice!;
    final lit = _game.litTargets.length;
    final all = _game.targets.length;
    return '$lit of $all ${all == 1 ? "target" : "targets"} lit.';
  }

  @override
  Widget build(BuildContext context) {
    final best = _bests[_level];
    final hasNext = _level + 1 < kMirrorLevels.length;
    final beam = _game.beam;
    final lit = _game.litTargets;

    return GameScaffold(
      title: 'Mirror Maze',
      rules: _rules,
      onRestart: _reset,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: 'Mirrors',
            value: _game.mirrorsLeft,
            highlighted: true,
          ),
          ScorePill(
            label: 'Lit',
            value: '${lit.length}/${_game.targets.length}',
          ),
          ScorePill.number(label: 'Moves', value: _game.moves),
          ScorePill(
            label: 'Best',
            value: best == null ? '—' : '$best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'Solved in ${_game.moves} moves',
              detail: _usedHint
                  ? 'Not recorded — you used a hint'
                  : 'Level ${_level + 1}',
              isNewRecord: !_usedHint && best == _game.moves,
              onPlayAgain: hasNext ? () => _setLevel(_level + 1) : _reset,
              playAgainLabel: hasNext ? 'Next Level' : 'Play Again',
            )
          : null,
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                tooltip: 'Previous level',
                onPressed: _level > 0 ? () => _setLevel(_level - 1) : null,
                icon: const Icon(Icons.chevron_left),
              ),
              Text(
                'Level ${_level + 1}',
                style: Theme.of(context).textTheme.titleMedium,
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
                tooltip: 'Next level',
                onPressed: hasNext ? () => _setLevel(_level + 1) : null,
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),
          Expanded(
            child: GameBoard(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final n = _game.size;
                  final side = min(constraints.maxWidth, constraints.maxHeight);
                  final cell = side / n;
                  return Center(
                    child: SizedBox(
                      width: side,
                      height: side,
                      child: Stack(
                        children: [
                          for (var r = 0; r < n; r++)
                            for (var c = 0; c < n; c++)
                              Positioned(
                                left: c * cell,
                                top: r * cell,
                                width: cell,
                                height: cell,
                                child: _Square(
                                  row: r,
                                  col: c,
                                  cell: _game.cellAt(r, c),
                                  placed: _game.isPlaced(r, c),
                                  free: _game.isFree(r, c),
                                  lit: lit.contains((r, c)),
                                  onTap: () => _tap(r, c),
                                ),
                              ),
                          IgnorePointer(
                            child: CustomPaint(
                              size: Size.square(side),
                              painter: _BeamPainter(
                                beam: beam,
                                source: _game.level.source,
                                heading: _game.level.heading,
                                cell: cell,
                              ),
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
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _status,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: Insets.xs),
          OutlinedButton.icon(
            onPressed: _game.isSolved ? null : _hint,
            icon: const Icon(Icons.lightbulb_outline, size: 18),
            label: const Text('Hint'),
          ),
        ],
      ),
    );
  }
}

class _Square extends StatelessWidget {
  final int row;
  final int col;
  final Cell cell;
  final bool placed;
  final bool free;
  final bool lit;
  final VoidCallback onTap;

  const _Square({
    required this.row,
    required this.col,
    required this.cell,
    required this.placed,
    required this.free,
    required this.lit,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final what = switch (cell) {
      Cell.wall => 'wall',
      Cell.target => lit ? 'target, lit' : 'target',
      Cell.slash => placed ? 'your mirror /' : 'fixed mirror /',
      Cell.backslash => placed ? 'your mirror \\' : 'fixed mirror \\',
      Cell.empty => 'empty',
    };

    return Semantics(
      label: 'Row ${row + 1} column ${col + 1}, $what',
      button: free,
      excludeSemantics: true,
      onTap: free ? onTap : null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.all(1),
          decoration: BoxDecoration(
            color: cell == Cell.wall ? surface.block : surface.cell,
            borderRadius: BorderRadius.circular(3),
          ),
          child: Pop(
            trigger: cell,
            child: CustomPaint(
              painter: _CellPainter(
                cell: cell,
                placed: placed,
                lit: lit,
                // The beam is red, so the player's mirrors are blue.
                mirror: placed ? GameColors.info : const Color(0xFFB0BEC5),
                line: ComicInk.of(context).line,
                accent: context.look.colors.accent,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CellPainter extends CustomPainter {
  final Cell cell;
  final bool placed;
  final bool lit;
  final Color mirror;
  final Color line;
  final Color accent;

  const _CellPainter({
    required this.cell,
    required this.placed,
    required this.lit,
    required this.mirror,
    required this.line,
    required this.accent,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final pad = w * 0.15;
    switch (cell) {
      case Cell.slash || Cell.backslash:
        // An inked mirror: an ink stroke with the glass laid inside it.
        final thick = max(3.0, w * 0.1);
        final outline = Paint()
          ..color = line
          ..strokeWidth = thick + 4
          ..strokeCap = StrokeCap.round;
        final glass = Paint()
          ..color = mirror
          ..strokeWidth = thick
          ..strokeCap = StrokeCap.round;
        final (a, b) = cell == Cell.slash
            ? (Offset(pad, w - pad), Offset(w - pad, pad))
            : (Offset(pad, pad), Offset(w - pad, w - pad));
        canvas.drawLine(a, b, outline);
        canvas.drawLine(a, b, glass);
      case Cell.target:
        final centre = Offset(w / 2, w / 2);
        // A lit target fills with the accent; an unlit one is an empty
        // ink ring.
        if (lit) {
          canvas.drawCircle(centre, w * 0.3, Paint()..color = accent);
        }
        canvas.drawCircle(
          centre,
          w * 0.3,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3
            ..color = line,
        );
        canvas.drawCircle(
          centre,
          w * 0.11,
          Paint()..color = lit ? line : line.withValues(alpha: 0.35),
        );
      default:
        break;
    }
  }

  @override
  bool shouldRepaint(_CellPainter old) =>
      old.cell != cell ||
      old.lit != lit ||
      old.placed != placed ||
      old.line != line ||
      old.accent != accent;
}

class _BeamPainter extends CustomPainter {
  final List<(int, int)> beam;
  final (int, int) source;
  final Heading heading;
  final double cell;

  const _BeamPainter({
    required this.beam,
    required this.source,
    required this.heading,
    required this.cell,
  });

  Offset _centre((int, int) p) =>
      Offset((p.$2 + 0.5) * cell, (p.$1 + 0.5) * cell);

  @override
  void paint(Canvas canvas, Size size) {
    // The emitter, just outside the edge it fires from.
    final start =
        _centre(source) -
        Offset(heading.$2 * cell * 0.5, heading.$1 * cell * 0.5);
    canvas.drawCircle(start, cell * 0.16, Paint()..color = _beamColor);

    final points = [start, ...beam.map(_centre)];
    if (beam.isNotEmpty) {
      // Run on to the far side of the last square lit.
      final last = beam.last;
      final prev = beam.length > 1 ? beam[beam.length - 2] : null;
      final dir = prev == null
          ? Offset(heading.$2.toDouble(), heading.$1.toDouble())
          : _centre(last) - _centre(prev);
      final unit = dir.distance == 0 ? Offset.zero : dir / dir.distance;
      points.add(_centre(last) + unit * cell * 0.5);
    }
    final glow = Paint()
      ..color = _beamColor.withValues(alpha: 0.35)
      ..strokeWidth = cell * 0.22
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final core = Paint()
      ..color = _beamColor
      ..strokeWidth = max(2.0, cell * 0.06)
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final path = Path()..addPolygon(points, false);
    canvas
      ..drawPath(path, glow)
      ..drawPath(path, core);
  }

  @override
  bool shouldRepaint(_BeamPainter old) =>
      old.cell != cell || old.beam.join() != beam.join();
}
