/// Pure Sliding Maze logic — no Flutter dependencies.
///
/// Tilt the board — swipe — and the ball rolls until a wall stops it. Roll
/// it over the goal to drop it in. Roll it over a hole and it falls in,
/// and the ball goes back to the start.
///
/// Every level is dealt by search: only mazes whose goal can be reached
/// are kept, and the fewest moves (par) is known, for hints and scoring.
///
/// The version this replaces had no holes, though its brief asks for
/// them, three fixed mazes, and a ball that jumped rather than rolled. It
/// read swipes from release speed alone, so a slow drag always moved the
/// ball up. It counted wins, not a best.
library;

import 'dart:collection';
import 'dart:math';

enum Dir {
  up(-1, 0),
  down(1, 0),
  left(0, -1),
  right(0, 1);

  final int dr;
  final int dc;
  const Dir(this.dr, this.dc);
}

typedef Cell = (int, int);

/// A maze: walls between cells, holes, a start and a goal.
class SlideMaze {
  final int size;

  /// Cells with a wall on their right side.
  final Set<Cell> wallRight;

  /// Cells with a wall below them.
  final Set<Cell> wallDown;
  final Set<Cell> holes;
  final Cell start;
  final Cell goal;

  const SlideMaze({
    required this.size,
    required this.wallRight,
    required this.wallDown,
    required this.holes,
    required this.start,
    required this.goal,
  });

  bool inside(Cell c) => c.$1 >= 0 && c.$2 >= 0 && c.$1 < size && c.$2 < size;

  /// Whether a wall or the edge stops a step from [c] towards [d].
  bool blocked(Cell c, Dir d) {
    final next = (c.$1 + d.dr, c.$2 + d.dc);
    if (!inside(next)) return true;
    return switch (d) {
      Dir.right => wallRight.contains(c),
      Dir.left => wallRight.contains(next),
      Dir.down => wallDown.contains(c),
      Dir.up => wallDown.contains(next),
    };
  }
}

enum SlideOutcome { stopped, goal, hole, blocked }

/// Where a roll ends and what happened on the way.
class SlideResult {
  final SlideOutcome outcome;

  /// Cells passed through, the last being where the ball ended.
  final List<Cell> path;

  const SlideResult(this.outcome, this.path);

  Cell get end => path.last;
}

/// Rolls from [from] towards [d] until a wall, the goal or a hole.
SlideResult roll(SlideMaze m, Cell from, Dir d) {
  if (m.blocked(from, d)) return SlideResult(SlideOutcome.blocked, [from]);
  final path = [from];
  var c = from;
  while (!m.blocked(c, d)) {
    c = (c.$1 + d.dr, c.$2 + d.dc);
    path.add(c);
    if (c == m.goal) return SlideResult(SlideOutcome.goal, path);
    if (m.holes.contains(c)) return SlideResult(SlideOutcome.hole, path);
  }
  return SlideResult(SlideOutcome.stopped, path);
}

/// The fewest rolls from [from] to the goal, and the first of them; null
/// when the goal cannot be reached.
(int, Dir)? shortest(SlideMaze m, Cell from) {
  final first = <Cell, Dir?>{from: null};
  final depth = <Cell, int>{from: 0};
  final queue = Queue.of([from]);
  while (queue.isNotEmpty) {
    final c = queue.removeFirst();
    for (final d in Dir.values) {
      final r = roll(m, c, d);
      final firstMove = first[c] ?? d;
      if (r.outcome == SlideOutcome.goal) return (depth[c]! + 1, firstMove);
      if (r.outcome != SlideOutcome.stopped) continue;
      if (depth.containsKey(r.end)) continue;
      depth[r.end] = depth[c]! + 1;
      first[r.end] = firstMove;
      queue.add(r.end);
    }
  }
  return null;
}

/// How many levels there are.
const int kLevels = 30;

/// The board size for level [index] (from 0): 6 to 9.
int sizeFor(int index) => min(9, 6 + index ~/ 8);

/// The fewest moves a level must need: 3, rising to 7.
int minParFor(int index) => min(7, 3 + index ~/ 6);

/// Deals level [index]: random walls and holes, kept only when the goal
/// can be reached in at least [minParFor] rolls.
SlideMaze makeLevel(int index) {
  final random = Random(1000 + index);
  final n = sizeFor(index);
  final want = minParFor(index);
  while (true) {
    final cells = [
      for (var r = 0; r < n; r++)
        for (var c = 0; c < n; c++) (r, c),
    ]..shuffle(random);
    final start = cells[0];
    final goal = cells[1];
    final holeCount = 1 + index ~/ 5;
    final holes = cells.sublist(2, 2 + holeCount).toSet();
    final wallRight = <Cell>{};
    final wallDown = <Cell>{};
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        if (c < n - 1 && random.nextDouble() < 0.18) wallRight.add((r, c));
        if (r < n - 1 && random.nextDouble() < 0.18) wallDown.add((r, c));
      }
    }
    final maze = SlideMaze(
      size: n,
      wallRight: wallRight,
      wallDown: wallDown,
      holes: holes,
      start: start,
      goal: goal,
    );
    final best = shortest(maze, start);
    if (best != null && best.$1 >= want) return maze;
  }
}

/// A level being played.
class SlideGame {
  final SlideMaze maze;
  late Cell ball = maze.start;
  final List<Cell> _history = [];
  int moves = 0;
  int falls = 0;
  bool won = false;

  /// The fewest rolls the level needs.
  late final int par = shortest(maze, maze.start)!.$1;

  SlideGame(this.maze);

  bool get canUndo => _history.isNotEmpty && !won;

  /// Rolls the ball. A hole sends it back to the start; the goal wins.
  SlideResult move(Dir d) {
    if (won) return SlideResult(SlideOutcome.blocked, [ball]);
    final r = roll(maze, ball, d);
    if (r.outcome == SlideOutcome.blocked) return r;
    moves++;
    _history.add(ball);
    switch (r.outcome) {
      case SlideOutcome.goal:
        ball = r.end;
        won = true;
      case SlideOutcome.hole:
        falls++;
        ball = maze.start;
        _history.clear();
      case SlideOutcome.stopped:
        ball = r.end;
      case SlideOutcome.blocked:
        break;
    }
    return r;
  }

  bool undo() {
    if (!canUndo) return false;
    ball = _history.removeLast();
    return true;
  }

  void reset() {
    ball = maze.start;
    _history.clear();
    moves = 0;
    falls = 0;
    won = false;
  }

  /// The first roll of a shortest way from here.
  Dir? hint() => won ? null : shortest(maze, ball)?.$2;
}
