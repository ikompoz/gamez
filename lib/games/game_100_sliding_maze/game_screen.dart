import 'dart:async';
import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Sliding Maze — tilt the board to roll the ball into the goal, past the
/// holes.
///
/// Presentation only; the rules live in [SlideGame].
class GameScreen extends StatefulWidget {
  /// The level to open on (from 0). Tests use this.
  final int? level;

  const GameScreen({super.key, this.level});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Roll the ball into the goal without falling into a hole.',
  rules: [
    'Swipe, use the arrows or the arrow keys to tilt the board. The ball '
        'rolls until a wall stops it.',
    'Rolling over the goal drops the ball in: level cleared.',
    'Rolling over a hole drops it in too — and it goes back to the start.',
    'Each level shows its par, the fewest moves it can be done in. Clear a '
        'level to open the next; there are $kLevels.',
  ],
  tips: [
    'Think backwards: which walls could stop the ball in line with the '
        'goal?',
    'Hint shows the first move of a shortest way from where the ball is.',
  ],
);

/// How long the ball takes to roll one cell.
const int _msPerCell = 70;

class _GameScreenState extends State<GameScreen> {
  static const _clearedKey = 'game_100_bestscore';
  String _movesKey(int level) => 'game_100_bestscore_moves_$level';

  late int _level = widget.level ?? 0;
  late SlideGame _game = SlideGame(makeLevel(_level));

  /// Levels cleared so far; the next one is open.
  int _cleared = 0;
  final Map<int, int> _bestMoves = {};

  /// Where the ball is drawn, which trails the game during a roll.
  late Cell _shown = _game.ball;
  int _rollMs = 0;
  bool _falling = false;
  bool _busy = false;
  String? _notice;
  Dir? _hinted;
  Offset _drag = Offset.zero;
  Timer? _after;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _after?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _cleared = max(_cleared, prefs.getInt(_clearedKey) ?? 0);
      for (var l = 0; l < kLevels; l++) {
        final v = prefs.getInt(_movesKey(l));
        if (v != null) _bestMoves[l] = v;
      }
    });
  }

  Future<void> _save(int level, int moves) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_clearedKey, _cleared);
    await prefs.setInt(_movesKey(level), _bestMoves[level]!);
  }

  void _open(int level) {
    _after?.cancel();
    setState(() {
      _level = level;
      _game = SlideGame(makeLevel(level));
      _shown = _game.ball;
      _rollMs = 0;
      _falling = false;
      _busy = false;
      _notice = null;
      _hinted = null;
    });
  }

  void _move(Dir d) {
    if (_busy || _game.won) return;
    final r = _game.move(d);
    if (r.outcome == SlideOutcome.blocked) {
      GameFeel.tap();
      return;
    }
    GameFeel.tick();
    final ms = (r.path.length - 1) * _msPerCell;
    setState(() {
      _notice = null;
      _hinted = null;
      _shown = r.end;
      _rollMs = ms;
      _busy = true;
    });
    _after?.cancel();
    _after = Timer(Duration(milliseconds: ms), () {
      if (!mounted) return;
      setState(() {
        _busy = false;
        switch (r.outcome) {
          case SlideOutcome.hole:
            _notice = 'Into a hole — back to the start.';
            _falling = true;
            _busy = true;
            GameFeel.error();
            _after = Timer(const Duration(milliseconds: 350), () {
              if (!mounted) return;
              setState(() {
                _falling = false;
                _busy = false;
                _rollMs = 0;
                _shown = _game.ball;
              });
            });
          case SlideOutcome.goal:
            _falling = true;
            _won();
          case SlideOutcome.stopped || SlideOutcome.blocked:
            break;
        }
      });
    });
  }

  void _won() {
    GameFeel.success();
    final best = _bestMoves[_level];
    if (best == null || _game.moves < best) _bestMoves[_level] = _game.moves;
    _cleared = max(_cleared, _level + 1);
    _save(_level, _game.moves);
  }

  void _undo() {
    if (_busy) return;
    setState(() {
      if (_game.undo()) {
        _rollMs = 0;
        _shown = _game.ball;
        _notice = null;
      }
    });
  }

  void _reset() {
    _after?.cancel();
    setState(() {
      _game.reset();
      _rollMs = 0;
      _shown = _game.ball;
      _falling = false;
      _busy = false;
      _notice = null;
      _hinted = null;
    });
  }

  void _hint() => setState(() => _hinted = _game.hint());

  void _swipe() {
    final d = _drag;
    _drag = Offset.zero;
    if (d.distance < 16) return;
    _move(
      d.dx.abs() > d.dy.abs()
          ? (d.dx > 0 ? Dir.right : Dir.left)
          : (d.dy > 0 ? Dir.down : Dir.up),
    );
  }

  @override
  Widget build(BuildContext context) {
    final game = _game;
    final m = game.maze;
    final theme = Theme.of(context);
    final best = _bestMoves[_level];
    final won = game.won && !_busy;

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.arrowUp): () => _move(Dir.up),
        const SingleActivator(LogicalKeyboardKey.arrowDown): () =>
            _move(Dir.down),
        const SingleActivator(LogicalKeyboardKey.arrowLeft): () =>
            _move(Dir.left),
        const SingleActivator(LogicalKeyboardKey.arrowRight): () =>
            _move(Dir.right),
      },
      child: Focus(
        autofocus: true,
        child: GameScaffold(
          title: 'Sliding Maze',
          rules: _rules,
          onRestart: _reset,
          confirmRestart: false,
          actions: [
            IconButton(
              icon: const Icon(Icons.undo),
              tooltip: 'Undo',
              onPressed: game.canUndo && !_busy ? _undo : null,
            ),
          ],
          statusBar: ScoreBar(
            pills: [
              ScorePill.number(
                label: 'Moves',
                value: game.moves,
                highlighted: true,
              ),
              ScorePill.number(label: 'Par', value: game.par),
              ScorePill(
                label: 'Best',
                value: best == null ? '—' : '$best',
                icon: Icons.emoji_events,
              ),
            ],
          ),
          banner: won
              ? WinBanner(
                  outcome: GameOutcome.won,
                  message: 'Level ${_level + 1} in ${game.moves} moves',
                  detail: game.moves <= game.par
                      ? 'That is par!'
                      : 'Par is ${game.par}.',
                  isNewRecord: best == game.moves,
                  onPlayAgain: _level + 1 < kLevels
                      ? () => _open(_level + 1)
                      : _reset,
                  playAgainLabel: _level + 1 < kLevels
                      ? 'Next Level'
                      : 'Play Again',
                )
              : null,
          body: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    tooltip: 'Previous level',
                    onPressed: _level > 0 ? () => _open(_level - 1) : null,
                    icon: const Icon(Icons.chevron_left),
                  ),
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        'Level ${_level + 1}/$kLevels · ${m.size}×${m.size} · '
                        '${m.holes.length} '
                        '${m.holes.length == 1 ? "hole" : "holes"}',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Next level',
                    onPressed: _level < min(_cleared, kLevels - 1)
                        ? () => _open(_level + 1)
                        : null,
                    icon: const Icon(Icons.chevron_right),
                  ),
                ],
              ),
              Expanded(
                child: GameBoard(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final side = min(
                        constraints.maxWidth,
                        constraints.maxHeight,
                      );
                      final cell = side / m.size;
                      return Center(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          dragStartBehavior: DragStartBehavior.down,
                          onPanStart: (_) => _drag = Offset.zero,
                          onPanUpdate: (d) => _drag += d.delta,
                          onPanEnd: (_) => _swipe(),
                          child: SizedBox.square(
                            dimension: side,
                            child: Stack(
                              children: [
                                SizedBox.expand(
                                  child: CustomPaint(
                                    painter: _MazePainter(
                                      maze: m,
                                      ink: theme.colorScheme.onSurface,
                                      floor: GameSurface.of(context).cell,
                                    ),
                                  ),
                                ),
                                AnimatedPositioned(
                                  duration: motion(
                                    context,
                                    Duration(milliseconds: _rollMs),
                                  ),
                                  curve: Curves.easeOut,
                                  left: _shown.$2 * cell,
                                  top: _shown.$1 * cell,
                                  width: cell,
                                  height: cell,
                                  child: AnimatedScale(
                                    duration: motion(
                                      context,
                                      const Duration(milliseconds: 300),
                                    ),
                                    scale: _falling ? 0.1 : 1,
                                    child: Semantics(
                                      label:
                                          'Ball at row ${_shown.$1 + 1}, '
                                          'column ${_shown.$2 + 1}; goal at '
                                          'row ${m.goal.$1 + 1}, column '
                                          '${m.goal.$2 + 1}',
                                      child: Padding(
                                        padding: EdgeInsets.all(cell * 0.18),
                                        // An inked blue ball with a glint,
                                        // apart from the red-ringed holes.
                                        child: DecoratedBox(
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: GameColors.info,
                                            border: Border.all(
                                              color: GameColors.ink,
                                              width: 2,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: ComicInk.of(
                                                  context,
                                                ).shadow,
                                                offset: const Offset(2, 2),
                                              ),
                                            ],
                                          ),
                                          child: const Align(
                                            alignment: Alignment(-0.45, -0.45),
                                            child: FractionallySizedBox(
                                              widthFactor: 0.28,
                                              heightFactor: 0.28,
                                              child: DecoratedBox(
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Color(0xCCFFFBF0),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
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
                _notice ??
                    (_hinted != null
                        ? 'Try ${_hinted!.name}.'
                        : 'Swipe to tilt the board.'),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: _notice != null ? GameColors.danger : null,
                ),
              ),
              const SizedBox(height: Insets.xs),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (final (d, icon) in [
                    (Dir.left, Icons.arrow_back),
                    (Dir.up, Icons.arrow_upward),
                    (Dir.down, Icons.arrow_downward),
                    (Dir.right, Icons.arrow_forward),
                  ])
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: IconButton.outlined(
                        tooltip: 'Tilt ${d.name}',
                        isSelected: _hinted == d,
                        onPressed: game.won ? null : () => _move(d),
                        icon: Icon(icon),
                      ),
                    ),
                  const SizedBox(width: Insets.sm),
                  IconButton.outlined(
                    tooltip: 'Hint',
                    onPressed: game.won ? null : _hint,
                    icon: const Icon(Icons.lightbulb_outline),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MazePainter extends CustomPainter {
  final SlideMaze maze;
  final Color ink;
  final Color floor;

  const _MazePainter({
    required this.maze,
    required this.ink,
    required this.floor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final n = maze.size;
    final cell = size.width / n;
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(6)),
      Paint()..color = floor,
    );
    final grid = Paint()
      ..color = ink.withValues(alpha: 0.08)
      ..strokeWidth = 1;
    for (var i = 1; i < n; i++) {
      canvas.drawLine(Offset(i * cell, 0), Offset(i * cell, size.height), grid);
      canvas.drawLine(Offset(0, i * cell), Offset(size.width, i * cell), grid);
    }

    Offset centre(Cell c) => Offset((c.$2 + 0.5) * cell, (c.$1 + 0.5) * cell);

    // The goal: a ringed hole.
    canvas.drawCircle(
      centre(maze.goal),
      cell * 0.36,
      Paint()..color = GameColors.success,
    );
    canvas.drawCircle(
      centre(maze.goal),
      cell * 0.22,
      Paint()..color = Colors.black.withValues(alpha: 0.55),
    );
    // Holes: dark pits.
    for (final h in maze.holes) {
      canvas.drawCircle(
        centre(h),
        cell * 0.33,
        Paint()..color = Colors.black.withValues(alpha: 0.75),
      );
      canvas.drawCircle(
        centre(h),
        cell * 0.33,
        Paint()
          ..color = GameColors.danger
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    }
    // The start, faintly.
    canvas.drawCircle(
      centre(maze.start),
      cell * 0.12,
      Paint()..color = ink.withValues(alpha: 0.25),
    );

    final wall = Paint()
      ..color = ink
      ..strokeWidth = max(3, cell * 0.08)
      ..strokeCap = StrokeCap.round;
    for (final (r, c) in maze.wallRight) {
      canvas.drawLine(
        Offset((c + 1) * cell, r * cell),
        Offset((c + 1) * cell, (r + 1) * cell),
        wall,
      );
    }
    for (final (r, c) in maze.wallDown) {
      canvas.drawLine(
        Offset(c * cell, (r + 1) * cell),
        Offset((c + 1) * cell, (r + 1) * cell),
        wall,
      );
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(6)),
      wall..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(_MazePainter old) =>
      old.maze != maze || old.ink != ink || old.floor != floor;
}
