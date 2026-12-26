import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Maze — a procedurally generated perfect maze with a BFS hint.
///
/// Presentation only; the rules live in [MazeGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests so a maze is generated predictably.
  final Random? random;

  /// Starting grid size. Tests use this to skip the picker.
  final int? size;

  const GameScreen({super.key, this.random, this.size});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g47Objective,
  rules: [l.g47Rule1, l.g47Rule2, l.g47Rule3, l.g47Rule4],
  tips: [l.g47Tip1, l.g47Tip2, l.g47Tip3],
);

class _GameScreenState extends State<GameScreen> {
  late MazeGame _game;

  /// Fewest steps used at the current size. -1 means nothing recorded yet.
  int _best = -1;
  bool _recorded = false;

  /// The route being shown, or empty when no solution is on screen.
  List<Point> _shownPath = const [];

  @override
  void initState() {
    super.initState();
    _game = MazeGame(size: widget.size ?? 15, random: widget.random);
    _loadBest();
  }

  /// Best steps are kept per maze size — a 25×25 maze cannot be compared
  /// with an 11×11 one, whose shortest route is a quarter as long.
  String get _bestKey => 'game_47_bestscore_${_game.size}';

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _best = prefs.getInt(_bestKey) ?? -1);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey, value);
  }

  void _newGame() {
    setState(() {
      _game.newGame();
      _recorded = false;
      _shownPath = const [];
    });
  }

  void _setSize(int size) {
    if (size == _game.size) return;
    setState(() {
      _game.setSize(size);
      _recorded = false;
      _shownPath = const [];
      _best = -1;
    });
    _loadBest();
  }

  void _recordIfSolved() {
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    GameFeel.success();

    // A run that leaned on a hint is not a record. Without this the best
    // score converges on the optimum for every maze and stops meaning
    // anything.
    if (_game.usedHint) return;
    if (_best < 0 || _game.steps < _best) {
      _best = _game.steps;
      _saveBest(_best);
    }
  }

  void _move(Dir direction) {
    if (_game.isSolved) return;
    setState(() {
      if (_game.move(direction)) {
        _shownPath = const [];
        GameFeel.tick();
        _recordIfSolved();
      } else {
        GameFeel.tap();
      }
    });
  }

  void _showHint() {
    setState(() {
      final direction = _game.hint();
      if (direction == null) return;
      _shownPath = _game.solution.take(2).toList();
    });
  }

  void _showSolution() {
    setState(() => _shownPath = _game.revealSolution());
  }

  void _restart() {
    setState(() {
      _game.restart();
      _recorded = false;
      _shownPath = const [];
    });
  }

  /// Turns a swipe into a direction, using whichever axis moved further.
  void _onSwipe(DragEndDetails details) {
    final velocity = details.velocity.pixelsPerSecond;
    if (velocity.distance < 100) return;

    final direction = velocity.dx.abs() > velocity.dy.abs()
        ? (velocity.dx > 0 ? Dir.east : Dir.west)
        : (velocity.dy > 0 ? Dir.south : Dir.north);
    _move(direction);
  }

  String _status(AppLocalizations l) {
    if (_game.isSolved) {
      final optimal = _game.optimalSteps;
      if (_game.steps == optimal) {
        return l.g47SolvedPerfect(_game.steps);
      }
      return l.g47SolvedOptimal(_game.steps, optimal);
    }
    if (_shownPath.length > 2) return l.g47RouteShown;
    if (_shownPath.length == 2) {
      final next = _directionOfHint();
      return next == null
          ? l.g47KeepGoing
          : l.g47TryMoving(directionName(l, next));
    }
    return l.g47StepsLeft(_game.movesRemaining);
  }

  Dir? _directionOfHint() {
    if (_shownPath.length < 2) return null;
    for (final direction in Dir.values) {
      if (_shownPath[0].step(direction) == _shownPath[1]) return direction;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final optimal = _game.optimalSteps;

    return GameScaffold(
      title: l.game47Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.steps > 0 && !_game.isSolved,
      actions: [
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: l.g47BackToStart,
          onPressed: _game.steps > 0 ? _restart : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.g47Steps,
            value: _game.steps,
            highlighted: true,
          ),
          ScorePill.number(label: l.g47Shortest, value: optimal),
          ScorePill(
            label: l.commonBest,
            value: _best < 0 ? '—' : '$_best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: _game.steps == optimal
                  ? l.g47PerfectBanner(_game.steps)
                  : l.g47SolvedBanner(_game.steps),
              detail: _game.usedHint
                  ? l.commonNotRecordedHint
                  : l.g47ShortestWas(optimal),
              isNewRecord: !_game.usedHint && _best == _game.steps,
              onPlayAgain: _newGame,
              playAgainLabel: l.g47NewMaze,
            )
          : null,
      body: Column(
        children: [
          _SizePicker(selected: _game.size, onChanged: _setSize),
          Expanded(
            child: GestureDetector(
              onHorizontalDragEnd: _onSwipe,
              onVerticalDragEnd: _onSwipe,
              behavior: HitTestBehavior.opaque,
              child: Semantics(
                label: l.g47Semantics(
                  _game.size,
                  _game.player.row + 1,
                  _game.player.col + 1,
                  _game.movesRemaining,
                ),
                excludeSemantics: true,
                child: _MazeView(game: _game, shownPath: _shownPath),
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
          const SizedBox(height: Insets.sm),
          _Controls(
            game: _game,
            onMove: _move,
            onHint: _game.isSolved ? null : _showHint,
            onSolve: _game.isSolved ? null : _showSolution,
          ),
        ],
      ),
    );
  }
}

class _SizePicker extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onChanged;

  const _SizePicker({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: Insets.md),
      child: Row(
        children: [
          for (final size in MazeGame.sizeOptions)
            Padding(
              padding: const EdgeInsets.only(right: Insets.xs),
              child: ChoiceChip(
                label: Text(
                  '$size×$size',
                  textDirection: context.languageDirection,
                ),
                selected: selected == size,
                onSelected: (_) => onChanged(size),
              ),
            ),
        ],
      ),
    );
  }
}

/// The arrow pad plus the hint and solve buttons.
class _Controls extends StatelessWidget {
  final MazeGame game;
  final ValueChanged<Dir> onMove;
  final VoidCallback? onHint;
  final VoidCallback? onSolve;

  const _Controls({
    required this.game,
    required this.onMove,
    required this.onHint,
    required this.onSolve,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OutlinedButton.icon(
                onPressed: onHint,
                icon: const Icon(Icons.lightbulb_outline, size: 18),
                label: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    context.l10n.commonHint,
                    textDirection: context.languageDirection,
                  ),
                ),
              ),
              const SizedBox(height: Insets.xs),
              TextButton.icon(
                onPressed: onSolve,
                icon: const Icon(Icons.map_outlined, size: 18),
                label: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    context.l10n.g47Solve,
                    textDirection: context.languageDirection,
                  ),
                ),
              ),
            ],
          ),
        ),
        _ArrowPad(game: game, onMove: onMove),
      ],
    );
  }
}

class _ArrowPad extends StatelessWidget {
  final MazeGame game;
  final ValueChanged<Dir> onMove;

  const _ArrowPad({required this.game, required this.onMove});

  @override
  Widget build(BuildContext context) {
    Widget button(Dir direction, IconData icon) {
      final open = game.canMove(direction);
      return Semantics(
        label: open
            ? context.l10n.g47Move(directionName(context.l10n, direction))
            : context.l10n.commonCellState(
                context.l10n.g47Move(directionName(context.l10n, direction)),
                context.l10n.g47Blocked,
              ),
        button: true,
        excludeSemantics: true,
        onTap: () => onMove(direction),
        child: SizedBox(
          width: 48,
          height: 48,
          child: IconButton.filledTonal(
            onPressed: () => onMove(direction),
            icon: Icon(icon, size: 22),
            style: IconButton.styleFrom(
              // Blocked directions stay tappable but read as unavailable,
              // so the pad shows the shape of the corridor you are in.
              foregroundColor: open
                  ? null
                  : Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.28),
            ),
          ),
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        button(Dir.north, Icons.keyboard_arrow_up),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            button(Dir.west, Icons.keyboard_arrow_left),
            const SizedBox(width: 48),
            button(Dir.east, Icons.keyboard_arrow_right),
          ],
        ),
        button(Dir.south, Icons.keyboard_arrow_down),
      ],
    );
  }
}

class _MazeView extends StatelessWidget {
  final MazeGame game;
  final List<Point> shownPath;

  const _MazeView({required this.game, required this.shownPath});

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final scheme = Theme.of(context).colorScheme;

    return GameBoard(
      innerPadding: const EdgeInsets.all(Insets.sm),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final side = min(constraints.maxWidth, constraints.maxHeight);
          return Center(
            child: SizedBox(
              width: side,
              height: side,
              // The player slides from cell to cell; a new maze starts
              // still.
              child: TweenAnimationBuilder<Offset>(
                key: ValueKey(game.generation),
                tween: Tween(
                  end: Offset(
                    game.player.col.toDouble(),
                    game.player.row.toDouble(),
                  ),
                ),
                duration: motion(context, Motion.instant),
                curve: Motion.standard,
                builder: (context, at, _) => CustomPaint(
                  painter: _MazePainter(
                    game: game,
                    playerAt: at,
                    shownPath: shownPath,
                    // The painter is handed values it can actually compare.
                    // The game is mutated in place, so its identity never
                    // changes and comparing that tells the painter nothing.
                    generation: game.generation,
                    player: game.player,
                    visitedCount: game.visited.length,
                    wallColor: scheme.onSurface,
                    trailColor: scheme.primary.withValues(alpha: 0.16),
                    pathColor: GameColors.info,
                    playerColor: scheme.primary,
                    goalColor: GameColors.success,
                    cellColor: surface.cell,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _MazePainter extends CustomPainter {
  final MazeGame game;
  final List<Point> shownPath;
  final int generation;
  final Point player;

  /// Where the player is drawn, in cells — between two while sliding.
  final Offset playerAt;
  final int visitedCount;
  final Color wallColor;
  final Color trailColor;
  final Color pathColor;
  final Color playerColor;
  final Color goalColor;
  final Color cellColor;

  const _MazePainter({
    required this.game,
    required this.shownPath,
    required this.generation,
    required this.player,
    required this.playerAt,
    required this.visitedCount,
    required this.wallColor,
    required this.trailColor,
    required this.pathColor,
    required this.playerColor,
    required this.goalColor,
    required this.cellColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / game.size;
    Offset centre(Point point) =>
        Offset(point.col * cell + cell / 2, point.row * cell + cell / 2);

    canvas.drawRect(Offset.zero & size, Paint()..color = cellColor);

    // Where the player has been.
    final trailPaint = Paint()..color = trailColor;
    for (final point in game.visited) {
      canvas.drawRect(
        Rect.fromLTWH(point.col * cell, point.row * cell, cell, cell),
        trailPaint,
      );
    }

    // The goal.
    canvas.drawCircle(
      centre(game.goal),
      cell * 0.34,
      Paint()..color = goalColor.withValues(alpha: 0.30),
    );
    canvas.drawCircle(
      centre(game.goal),
      cell * 0.18,
      Paint()..color = goalColor,
    );

    // A shown route, drawn under the walls so it never hides one.
    if (shownPath.length > 1) {
      final route = Path()
        ..moveTo(centre(shownPath.first).dx, centre(shownPath.first).dy);
      for (final point in shownPath.skip(1)) {
        route.lineTo(centre(point).dx, centre(point).dy);
      }
      canvas.drawPath(
        route,
        Paint()
          ..color = pathColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = (cell * 0.18).clamp(1.5, 5.0)
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }

    final wallPaint = Paint()
      ..color = wallColor
      ..strokeWidth = (cell * 0.10).clamp(1.0, 3.0)
      ..strokeCap = StrokeCap.square;

    for (var row = 0; row < game.size; row++) {
      for (var col = 0; col < game.size; col++) {
        final point = Point(row, col);
        final left = col * cell;
        final top = row * cell;
        final right = left + cell;
        final bottom = top + cell;

        // Only the north and west walls are drawn per cell, plus the outer
        // south and east edges. Drawing all four would paint every interior
        // wall twice, which doubles the stroke weight where they overlap.
        if (game.hasWall(point, Dir.north)) {
          canvas.drawLine(Offset(left, top), Offset(right, top), wallPaint);
        }
        if (game.hasWall(point, Dir.west)) {
          canvas.drawLine(Offset(left, top), Offset(left, bottom), wallPaint);
        }
        if (row == game.size - 1 && game.hasWall(point, Dir.south)) {
          canvas.drawLine(
            Offset(left, bottom),
            Offset(right, bottom),
            wallPaint,
          );
        }
        if (col == game.size - 1 && game.hasWall(point, Dir.east)) {
          canvas.drawLine(Offset(right, top), Offset(right, bottom), wallPaint);
        }
      }
    }

    // The player last, so nothing draws over them.
    final at = Offset(
      playerAt.dx * cell + cell / 2,
      playerAt.dy * cell + cell / 2,
    );
    canvas.drawCircle(at, cell * 0.30, Paint()..color = playerColor);
    canvas.drawCircle(at, cell * 0.11, Paint()..color = cellColor);
  }

  @override
  bool shouldRepaint(_MazePainter old) =>
      // The generation counter stands in for the walls. The shipped painter
      // compared player, size and won state but nothing that tracked the
      // maze, so a new maze of the same size — player back at the start,
      // steps back to zero — compared equal on every field and never
      // redrew. Comparing the game object does not work either: it is
      // regenerated in place, so its identity never changes.
      old.generation != generation ||
      old.player != player ||
      old.playerAt != playerAt ||
      old.visitedCount != visitedCount ||
      old.shownPath.length != shownPath.length ||
      old.wallColor != wallColor ||
      old.cellColor != cellColor;
}

/// [direction] as a word, for hints and screen readers.
String directionName(AppLocalizations l, Dir direction) => switch (direction) {
  Dir.north => l.commonDirUp,
  Dir.south => l.commonDirDown,
  Dir.east => l.commonDirRight,
  Dir.west => l.commonDirLeft,
};
