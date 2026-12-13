// Logic tests for Sliding Maze.
//
// The shipped game had no holes, three fixed mazes, and read swipes from
// release speed alone. These tests drive the real module: rolling,
// walls, holes, the goal, dealt levels, undo and hints.
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_100_sliding_maze/logic.dart';

// 4×4, ball at the top left, goal at the bottom right.
//   S . . .
//   . . | .      a wall right of (1,1)
//   . H . .      a hole at (2,1)
//   . . _ G      a wall below (2,2) — no effect on row 3
SlideMaze _maze({Set<Cell> holes = const {(2, 1)}}) => SlideMaze(
  size: 4,
  wallRight: const {(1, 1)},
  wallDown: const {(2, 2)},
  holes: holes,
  start: (0, 0),
  goal: (3, 3),
);

void main() {
  group('rolling', () {
    test('the ball rolls to the edge', () {
      final r = roll(_maze(), (0, 0), Dir.right);

      expect(r.outcome, SlideOutcome.stopped);
      expect(r.end, (0, 3));
      expect(r.path, [(0, 0), (0, 1), (0, 2), (0, 3)]);
    });

    test('walls stop it from either side', () {
      expect(roll(_maze(), (1, 0), Dir.right).end, (1, 1));
      expect(roll(_maze(), (1, 3), Dir.left).end, (1, 2));
      expect(roll(_maze(), (0, 2), Dir.down).end, (2, 2));
      expect(roll(_maze(), (3, 2), Dir.up).end, (3, 2));
    });

    test('rolling into a wall or edge is no move', () {
      expect(roll(_maze(), (0, 0), Dir.up).outcome, SlideOutcome.blocked);
      expect(roll(_maze(), (1, 1), Dir.right).outcome, SlideOutcome.blocked);
    });

    test('passing over a hole drops the ball in', () {
      final r = roll(_maze(), (0, 1), Dir.down);

      expect(r.outcome, SlideOutcome.hole);
      expect(r.end, (2, 1));
    });

    test('passing over the goal drops it in, too', () {
      final r = roll(_maze(), (3, 0), Dir.right);

      expect(r.outcome, SlideOutcome.goal);
      expect(r.end, (3, 3));
    });
  });

  group('searching', () {
    test('finds the fewest rolls and the first of them', () {
      // Down to (3,0), then right over the goal.
      expect(shortest(_maze(), (0, 0)), (2, Dir.down));
    });

    test('holes can shut the goal off', () {
      // Down falls into (2,0); right then down falls into (1,3); every
      // other stop leads back to these.
      final shut = _maze(holes: {(2, 0), (1, 3), (2, 3)});

      expect(shortest(shut, (0, 0)), isNull);
    });
  });

  group('levels', () {
    test('every level can be won, in at least its minimum par', () {
      for (var i = 0; i < kLevels; i++) {
        final m = makeLevel(i);
        final s = shortest(m, m.start);
        expect(s, isNotNull, reason: 'level $i');
        expect(s!.$1, greaterThanOrEqualTo(minParFor(i)));
        expect(m.size, sizeFor(i));
        expect(m.holes, isNot(contains(m.start)));
        expect(m.holes, isNot(contains(m.goal)));
        expect(m.start, isNot(m.goal));
      }
    });

    test('levels grow and get holier', () {
      expect(sizeFor(0), 6);
      expect(sizeFor(kLevels - 1), 9);
      expect(makeLevel(0).holes.length, lessThan(makeLevel(29).holes.length));
      expect(minParFor(0), 3);
      expect(minParFor(29), 7);
    });

    test('the same level is the same maze every time', () {
      final a = makeLevel(12), b = makeLevel(12);

      expect(a.wallRight, b.wallRight);
      expect(a.holes, b.holes);
      expect(a.goal, b.goal);
    });
  });

  group('playing', () {
    test('moves count; a roll into a wall does not', () {
      final g = SlideGame(_maze());

      g.move(Dir.up);
      expect(g.moves, 0);
      g.move(Dir.right);
      expect(g.ball, (0, 3));
      expect(g.moves, 1);
    });

    test('a hole sends the ball back to the start', () {
      final g = SlideGame(_maze())..move(Dir.right);
      g.ball = (0, 1);

      final r = g.move(Dir.down);
      expect(r.outcome, SlideOutcome.hole);
      expect(g.ball, (0, 0));
      expect(g.falls, 1);
      expect(g.canUndo, isFalse);
    });

    test('the goal wins and locks the board', () {
      final g = SlideGame(_maze())
        ..move(Dir.down)
        ..move(Dir.right);

      expect(g.won, isTrue);
      expect(g.moves, 2);
      expect(g.par, 2);
      expect(g.move(Dir.up).outcome, SlideOutcome.blocked);
      expect(g.hint(), isNull);
    });

    test('undo and reset', () {
      final g = SlideGame(_maze())
        ..move(Dir.right)
        ..move(Dir.left);

      expect(g.ball, (0, 0));
      expect(g.undo(), isTrue);
      expect(g.ball, (0, 3));
      g.reset();
      expect(g.ball, (0, 0));
      expect(g.moves, 0);
    });

    test('following the hints wins in par on every level', () {
      for (var i = 0; i < kLevels; i++) {
        final g = SlideGame(makeLevel(i));
        var guard = 0;
        while (!g.won) {
          expect(++guard, lessThanOrEqualTo(g.par), reason: 'level $i');
          g.move(g.hint()!);
        }
        expect(g.moves, g.par);
        expect(g.falls, 0);
      }
    });
  });
}
