// Tests for the real Maze logic in lib/games/game_47_maze.
//
// The shipped generator was correct — measured over 600 mazes across three
// sizes it produced a perfect maze every time: fully connected, exactly
// n²-1 passages, goal always reachable. What it lacked was the BFS solve
// the spec asks for, and its painter's shouldRepaint ignored the maze
// itself, so a new maze of the same size did not redraw.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_47_maze/logic.dart';

/// A hand-built 3×3 maze with one corridor: (0,0)→(0,1)→(0,2)→(1,2)→(2,2).
///
/// Deliberately not a perfect maze — four cells are walled off — so tests
/// that need an unreachable region have one.
MazeGame corridor() {
  final passages = List.generate(3, (_) => List.generate(3, (_) => <Dir>{}));
  void carve(int r1, int c1, Dir direction) {
    final to = Point(r1, c1).step(direction);
    passages[r1][c1].add(direction);
    passages[to.row][to.col].add(direction.opposite);
  }

  carve(0, 0, Dir.east);
  carve(0, 1, Dir.east);
  carve(0, 2, Dir.south);
  carve(1, 2, Dir.south);
  return MazeGame.fromPassages(passages);
}

void main() {
  group('directions', () {
    test('each direction reverses to its opposite', () {
      expect(Dir.north.opposite, Dir.south);
      expect(Dir.south.opposite, Dir.north);
      expect(Dir.east.opposite, Dir.west);
      expect(Dir.west.opposite, Dir.east);
    });

    test('reversing twice returns the original', () {
      for (final direction in Dir.values) {
        expect(direction.opposite.opposite, direction);
      }
    });

    test('a step and its reverse cancel out', () {
      const origin = Point(4, 4);
      for (final direction in Dir.values) {
        expect(origin.step(direction).step(direction.opposite), origin);
      }
    });

    test('north decreases the row and east increases the column', () {
      expect(const Point(2, 2).step(Dir.north), const Point(1, 2));
      expect(const Point(2, 2).step(Dir.south), const Point(3, 2));
      expect(const Point(2, 2).step(Dir.east), const Point(2, 3));
      expect(const Point(2, 2).step(Dir.west), const Point(2, 1));
    });

    test('points compare by value', () {
      expect(const Point(1, 2), const Point(1, 2));
      expect(const Point(1, 2), isNot(const Point(2, 1)));
      // Built at runtime: a literal with two equal members is a lint, but
      // deduplication is exactly what this asserts.
      final points = <Point>{}
        ..add(const Point(1, 2))
        ..add(Point(1, 1 + 1));
      expect(points.length, 1);
    });
  });

  group('generation', () {
    test('starts the player in the corner with no steps taken', () {
      final game = MazeGame(size: 15, random: Random(1));

      expect(game.player, const Point(0, 0));
      expect(game.steps, 0);
      expect(game.isSolved, isFalse);
      expect(game.usedHint, isFalse);
    });

    test('the goal is the opposite corner', () {
      for (final size in MazeGame.sizeOptions) {
        final game = MazeGame(size: size, random: Random(2));
        expect(game.goal, Point(size - 1, size - 1), reason: 'size $size');
      }
    });

    test('produces a perfect maze at every size', () {
      // The property that makes the maze a maze: every cell reachable, and
      // exactly one route between any two, which for a grid graph means
      // n²-1 passages and full connectivity.
      for (final size in MazeGame.sizeOptions) {
        for (var seed = 0; seed < 25; seed++) {
          final game = MazeGame(size: size, random: Random(seed));
          expect(game.isPerfect, isTrue, reason: 'size $size seed $seed');
          expect(
            game.reachableCells,
            size * size,
            reason: 'size $size seed $seed',
          );
        }
      }
    });

    test('passages are recorded from both sides', () {
      // A one-sided passage would let the player walk into a wall from the
      // far cell, or trap them in a cell they walked into.
      final game = MazeGame(size: 11, random: Random(3));

      for (var row = 0; row < game.size; row++) {
        for (var col = 0; col < game.size; col++) {
          final here = Point(row, col);
          for (final direction in game.passagesAt(here)) {
            final there = here.step(direction);
            expect(
              game.contains(there),
              isTrue,
              reason: '$here opens off the grid going ${direction.name}',
            );
            expect(
              game.passagesAt(there),
              contains(direction.opposite),
              reason: '$here → $there is open one way only',
            );
          }
        }
      }
    });

    test('no passage leads off the grid', () {
      final game = MazeGame(size: 11, random: Random(4));

      for (var col = 0; col < game.size; col++) {
        expect(
          game.hasWall(Point(0, col), Dir.north),
          isTrue,
          reason: 'top edge at column $col',
        );
        expect(
          game.hasWall(Point(game.size - 1, col), Dir.south),
          isTrue,
          reason: 'bottom edge at column $col',
        );
      }
      for (var row = 0; row < game.size; row++) {
        expect(
          game.hasWall(Point(row, 0), Dir.west),
          isTrue,
          reason: 'left edge at row $row',
        );
        expect(
          game.hasWall(Point(row, game.size - 1), Dir.east),
          isTrue,
          reason: 'right edge at row $row',
        );
      }
    });

    test('different seeds give different mazes', () {
      final a = MazeGame(size: 15, random: Random(1));
      final b = MazeGame(size: 15, random: Random(2));

      var differences = 0;
      for (var row = 0; row < 15; row++) {
        for (var col = 0; col < 15; col++) {
          final point = Point(row, col);
          if (!setEquals(a.passagesAt(point), b.passagesAt(point))) {
            differences++;
          }
        }
      }

      expect(differences, greaterThan(20));
    });

    test('the same seed gives the same maze', () {
      final a = MazeGame(size: 15, random: Random(7));
      final b = MazeGame(size: 15, random: Random(7));

      for (var row = 0; row < 15; row++) {
        for (var col = 0; col < 15; col++) {
          final point = Point(row, col);
          expect(a.passagesAt(point), b.passagesAt(point), reason: '$point');
        }
      }
    });

    test('a new maze differs from the one before it', () {
      final game = MazeGame(size: 15, random: Random(11));
      final before = [
        for (var r = 0; r < 15; r++)
          for (var c = 0; c < 15; c++) Set.of(game.passagesAt(Point(r, c))),
      ];

      game.newGame();

      var differences = 0;
      var index = 0;
      for (var r = 0; r < 15; r++) {
        for (var c = 0; c < 15; c++) {
          if (!setEquals(before[index++], game.passagesAt(Point(r, c)))) {
            differences++;
          }
        }
      }

      expect(differences, greaterThan(10));
    });

    test('the generation counter changes whenever the walls do', () {
      // A painter needs something comparable to know the maze changed. The
      // game is regenerated in place, so its object identity stays the same
      // and comparing that would tell a painter nothing.
      final game = MazeGame(size: 11, random: Random(23));
      final first = game.generation;

      game.newGame();
      expect(game.generation, isNot(first));

      final second = game.generation;
      game.setSize(15);
      expect(game.generation, isNot(second));
    });

    test('the generation counter is unmoved by walking around', () {
      final game = MazeGame(size: 11, random: Random(24));
      final before = game.generation;

      game.move(game.availableMoves.first);
      game.restart();

      expect(game.generation, before, reason: 'the walls did not change');
    });

    test('the largest maze generates without a stack overflow', () {
      // A recursive carve runs as deep as the corridor is long. On a 25×25
      // grid that is up to 625 frames, so the generator is iterative.
      final game = MazeGame(size: 25, random: Random(5));

      expect(game.isPerfect, isTrue);
      expect(game.reachableCells, 625);
    });

    test('changing size regenerates at the new size', () {
      final game = MazeGame(size: 11, random: Random(6));
      game.move(game.availableMoves.first);
      expect(game.steps, 1);

      game.setSize(19);

      expect(game.size, 19);
      expect(game.goal, const Point(18, 18));
      expect(game.player, const Point(0, 0));
      expect(game.steps, 0);
      expect(game.isPerfect, isTrue);
    });
  });

  group('moving', () {
    test('an open passage lets the player through', () {
      final game = corridor();

      expect(game.canMove(Dir.east), isTrue);
      expect(game.move(Dir.east), isTrue);
      expect(game.player, const Point(0, 1));
      expect(game.steps, 1);
    });

    test('a wall stops the player and costs no step', () {
      final game = corridor();

      expect(game.canMove(Dir.north), isFalse);
      expect(game.canMove(Dir.south), isFalse);
      expect(game.move(Dir.south), isFalse);
      expect(game.player, const Point(0, 0));
      expect(game.steps, 0);
    });

    test('the player can walk the corridor to the goal', () {
      final game = corridor();

      expect(game.move(Dir.east), isTrue);
      expect(game.move(Dir.east), isTrue);
      expect(game.move(Dir.south), isTrue);
      expect(game.move(Dir.south), isTrue);

      expect(game.player, const Point(2, 2));
      expect(game.isSolved, isTrue);
      expect(game.steps, 4);
    });

    test('a solved maze refuses further moves', () {
      final game = corridor();
      for (final direction in [Dir.east, Dir.east, Dir.south, Dir.south]) {
        game.move(direction);
      }
      expect(game.isSolved, isTrue);

      expect(game.canMove(Dir.north), isFalse);
      expect(game.move(Dir.north), isFalse);
      expect(game.steps, 4);
    });

    test('backtracking counts as steps', () {
      // Steps measure effort, not distance covered, so walking back is not
      // free — that is what makes the best score worth chasing.
      final game = corridor();

      game.move(Dir.east);
      game.move(Dir.west);

      expect(game.player, const Point(0, 0));
      expect(game.steps, 2);
    });

    test('the trail records every cell stood on', () {
      final game = corridor();

      game.move(Dir.east);
      game.move(Dir.east);
      game.move(Dir.west);

      expect(game.visited, {
        const Point(0, 0),
        const Point(0, 1),
        const Point(0, 2),
      });
    });

    test('availableMoves lists exactly the open directions', () {
      final game = corridor();

      expect(game.availableMoves, {Dir.east});

      game.move(Dir.east);

      expect(game.availableMoves, {Dir.east, Dir.west});
    });

    test('restart returns to the start without a new maze', () {
      final game = MazeGame(size: 11, random: Random(8));
      final before = game.passagesAt(const Point(5, 5));
      game.move(game.availableMoves.first);
      game.move(game.availableMoves.first);

      game.restart();

      expect(game.player, const Point(0, 0));
      expect(game.steps, 0);
      expect(game.visited, {const Point(0, 0)});
      expect(
        game.passagesAt(const Point(5, 5)),
        before,
        reason: 'the maze itself should not change',
      );
    });

    test('every move the maze offers is legal', () {
      final game = MazeGame(size: 15, random: Random(9));
      var state = 5;

      for (var step = 0; step < 400 && !game.isSolved; step++) {
        final options = game.availableMoves.toList();
        state = (state * 1103515245 + 12345) & 0x7fffffff;
        final direction = options[state % options.length];

        final before = game.player;
        expect(game.move(direction), isTrue, reason: 'step $step');
        expect(game.player, before.step(direction));
        expect(game.contains(game.player), isTrue);
      }
    });
  });

  group('solving', () {
    test('the path from a cell to itself is that cell', () {
      final game = corridor();

      expect(game.pathBetween(const Point(0, 0), const Point(0, 0)), [
        const Point(0, 0),
      ]);
    });

    test('the route to the goal is walkable end to end', () {
      final game = MazeGame(size: 15, random: Random(12));
      final path = game.pathBetween(game.start, game.goal);

      expect(path.first, game.start);
      expect(path.last, game.goal);
      for (var i = 1; i < path.length; i++) {
        final from = path[i - 1];
        final to = path[i];
        final direction = Dir.values.where((d) => from.step(d) == to).toList();
        expect(direction, hasLength(1), reason: '$from → $to is not a step');
        expect(
          game.passagesAt(from),
          contains(direction.single),
          reason: '$from → $to crosses a wall',
        );
      }
    });

    test('the route is the shortest one', () {
      // Checked against a flood fill working backwards from the goal — a
      // different algorithm, which is what makes the agreement mean
      // something.
      for (var seed = 0; seed < 8; seed++) {
        final game = MazeGame(size: 15, random: Random(seed));

        final distance = <Point, int>{game.goal: 0};
        var frontier = [game.goal];
        while (frontier.isNotEmpty) {
          final next = <Point>[];
          for (final point in frontier) {
            for (final direction in game.passagesAt(point)) {
              final neighbour = point.step(direction);
              if (!game.contains(neighbour)) continue;
              if (distance.containsKey(neighbour)) continue;
              distance[neighbour] = distance[point]! + 1;
              next.add(neighbour);
            }
          }
          frontier = next;
        }

        for (var row = 0; row < game.size; row++) {
          for (var col = 0; col < game.size; col++) {
            final point = Point(row, col);
            final path = game.pathBetween(point, game.goal);
            expect(
              path.length - 1,
              distance[point],
              reason: 'seed $seed at $point',
            );
          }
        }
      }
    });

    test('an unreachable cell has no path', () {
      // The corridor fixture walls off four cells.
      final game = corridor();

      expect(game.pathBetween(const Point(0, 0), const Point(2, 0)), isEmpty);
    });

    test('a point outside the grid has no path', () {
      final game = corridor();

      expect(game.pathBetween(const Point(0, 0), const Point(9, 9)), isEmpty);
      expect(game.pathBetween(const Point(-1, 0), const Point(0, 0)), isEmpty);
    });

    test('movesRemaining falls to zero as the maze is walked', () {
      final game = MazeGame(size: 11, random: Random(13));
      var previous = game.movesRemaining;
      expect(previous, game.optimalSteps);

      while (!game.isSolved) {
        game.move(game.hint()!);
        expect(game.movesRemaining, previous - 1);
        previous = game.movesRemaining;
      }

      expect(game.movesRemaining, 0);
    });

    test('optimalSteps measures from the start, not the player', () {
      final game = MazeGame(size: 11, random: Random(14));
      final optimal = game.optimalSteps;

      game.move(game.hint()!);

      expect(game.optimalSteps, optimal, reason: 'the maze did not change');
      expect(game.movesRemaining, optimal - 1);
    });
  });

  group('hints', () {
    test('the hint is always a legal move', () {
      for (final size in MazeGame.sizeOptions) {
        final game = MazeGame(size: size, random: Random(15));
        var guard = 0;
        while (!game.isSolved && guard++ < 2000) {
          final direction = game.hint();
          expect(direction, isNotNull, reason: 'size $size');
          expect(
            game.canMove(direction!),
            isTrue,
            reason: 'size $size suggested a walled direction',
          );
          game.move(direction);
        }
      }
    });

    test('following hints finishes in the optimal number of steps', () {
      for (final size in MazeGame.sizeOptions) {
        for (var seed = 0; seed < 5; seed++) {
          final game = MazeGame(size: size, random: Random(seed));
          final optimal = game.optimalSteps;

          var guard = 0;
          while (!game.isSolved && guard++ < 2000) {
            game.move(game.hint()!);
          }

          expect(game.isSolved, isTrue, reason: 'size $size seed $seed');
          expect(game.steps, optimal, reason: 'size $size seed $seed');
        }
      }
    });

    test('a hint from a wrong turn still leads home', () {
      final game = MazeGame(size: 15, random: Random(16));

      // Wander off the optimal route first.
      var state = 21;
      for (var step = 0; step < 30 && !game.isSolved; step++) {
        final options = game.availableMoves.toList();
        state = (state * 1103515245 + 12345) & 0x7fffffff;
        game.move(options[state % options.length]);
      }

      var guard = 0;
      while (!game.isSolved && guard++ < 2000) {
        game.move(game.hint()!);
      }

      expect(game.isSolved, isTrue);
    });

    test('a solved maze offers no hint', () {
      final game = corridor();
      for (final direction in [Dir.east, Dir.east, Dir.south, Dir.south]) {
        game.move(direction);
      }

      expect(game.hint(), isNull);
      expect(game.movesRemaining, 0);
    });

    test('asking for a hint is recorded', () {
      final game = MazeGame(size: 11, random: Random(17));

      expect(game.usedHint, isFalse);
      game.hint();
      expect(game.usedHint, isTrue);
    });

    test('revealing the solution is recorded too', () {
      final game = MazeGame(size: 11, random: Random(18));

      final path = game.revealSolution();

      expect(game.usedHint, isTrue);
      expect(path.first, game.player);
      expect(path.last, game.goal);
    });

    test('a new maze clears the hint flag', () {
      final game = MazeGame(size: 11, random: Random(19));
      game.hint();
      expect(game.usedHint, isTrue);

      game.newGame();

      expect(game.usedHint, isFalse);
    });
  });

  group('walls', () {
    test('hasWall is the inverse of an open passage', () {
      final game = MazeGame(size: 11, random: Random(20));

      for (var row = 0; row < game.size; row++) {
        for (var col = 0; col < game.size; col++) {
          final point = Point(row, col);
          for (final direction in Dir.values) {
            expect(
              game.hasWall(point, direction),
              !game.passagesAt(point).contains(direction),
              reason: '$point ${direction.name}',
            );
          }
        }
      }
    });

    test('the passage view cannot be edited', () {
      final game = MazeGame(size: 11, random: Random(21));

      expect(
        () => game.passagesAt(const Point(0, 0)).add(Dir.north),
        throwsUnsupportedError,
      );
    });

    test('contains rejects points outside the grid', () {
      final game = MazeGame(size: 11, random: Random(22));

      expect(game.contains(const Point(0, 0)), isTrue);
      expect(game.contains(const Point(10, 10)), isTrue);
      expect(game.contains(const Point(-1, 0)), isFalse);
      expect(game.contains(const Point(11, 0)), isFalse);
    });
  });
}

/// Whether two sets hold the same members.
bool setEquals<T>(Set<T> a, Set<T> b) =>
    a.length == b.length && a.containsAll(b);
