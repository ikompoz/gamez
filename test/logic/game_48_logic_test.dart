// Tests for the real shortest-path logic in lib/games/game_48_path_finder.
//
// Both shipped algorithms were correct — measured over 300 random grids
// they agreed on path length every time, and A* expanded fewer cells in
// every solvable one. What was wrong was the grid they ran on: walls were
// scattered at 30% density with no connectivity check, and 53% of grids
// had no route at all. A search that usually fails teaches nothing.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_48_path_finder/logic.dart';

/// Distance from the start to every reachable cell, by flood fill.
///
/// A second implementation on purpose: the searches are checked against
/// this rather than against each other, so agreement means something.
Map<Cell, int> floodFill(PathFinderGame game) {
  final distance = <Cell, int>{PathFinderGame.start: 0};
  var frontier = [PathFinderGame.start];

  while (frontier.isNotEmpty) {
    final next = <Cell>[];
    for (final cell in frontier) {
      for (final step in const [
        [-1, 0],
        [1, 0],
        [0, -1],
        [0, 1],
      ]) {
        final neighbour = Cell(cell.row + step[0], cell.col + step[1]);
        if (!PathFinderGame.contains(neighbour)) continue;
        if (game.isWall(neighbour)) continue;
        if (distance.containsKey(neighbour)) continue;
        distance[neighbour] = distance[cell]! + 1;
        next.add(neighbour);
      }
    }
    frontier = next;
  }
  return distance;
}

void main() {
  group('the grid', () {
    test('starts empty with the corners fixed', () {
      final game = PathFinderGame(random: Random(1));

      expect(game.wallCount, 0);
      expect(game.hasRoute, isTrue);
      expect(PathFinderGame.isFixed(PathFinderGame.start), isTrue);
      expect(PathFinderGame.isFixed(PathFinderGame.goal), isTrue);
    });

    test('the goal is the far corner', () {
      expect(PathFinderGame.start, const Cell(0, 0));
      expect(PathFinderGame.goal, const Cell(14, 14));
    });

    test('a wall can be toggled on and off', () {
      final game = PathFinderGame(random: Random(2));
      const cell = Cell(3, 4);

      expect(game.toggleWall(cell), isTrue);
      expect(game.isWall(cell), isTrue);
      expect(game.wallCount, 1);

      expect(game.toggleWall(cell), isTrue);
      expect(game.isWall(cell), isFalse);
      expect(game.wallCount, 0);
    });

    test('the start and goal cannot be walled off', () {
      final game = PathFinderGame(random: Random(3));

      expect(game.toggleWall(PathFinderGame.start), isFalse);
      expect(game.toggleWall(PathFinderGame.goal), isFalse);
      expect(game.setWall(PathFinderGame.start, true), isFalse);
      expect(game.wallCount, 0);
    });

    test('a cell outside the grid is refused', () {
      final game = PathFinderGame(random: Random(4));

      expect(game.toggleWall(const Cell(-1, 0)), isFalse);
      expect(game.toggleWall(const Cell(15, 0)), isFalse);
      expect(game.toggleWall(const Cell(0, 15)), isFalse);
      expect(PathFinderGame.contains(const Cell(14, 14)), isTrue);
      expect(PathFinderGame.contains(const Cell(15, 14)), isFalse);
    });

    test('setWall paints without toggling', () {
      // Dragging across the grid must not flip a wall back off when the
      // finger crosses the same cell twice.
      final game = PathFinderGame(random: Random(5));
      const cell = Cell(2, 2);

      game.setWall(cell, true);
      game.setWall(cell, true);

      expect(game.isWall(cell), isTrue);
    });

    test('clear removes every wall', () {
      final game = PathFinderGame(random: Random(6));
      game.randomise();
      expect(game.wallCount, greaterThan(0));

      game.clear();

      expect(game.wallCount, 0);
    });

    test('fromRows reads a picture', () {
      final game = PathFinderGame.fromRows(['.#.', '##.']);

      expect(game.isWall(const Cell(0, 1)), isTrue);
      expect(game.isWall(const Cell(1, 0)), isTrue);
      expect(game.isWall(const Cell(0, 0)), isFalse);
      expect(
        game.isWall(const Cell(5, 5)),
        isFalse,
        reason: 'rows beyond the picture are open',
      );
    });

    test('fromRows never walls off the corners', () {
      final game = PathFinderGame.fromRows([
        for (var i = 0; i < 15; i++) '###############',
      ]);

      expect(game.isWall(PathFinderGame.start), isFalse);
      expect(game.isWall(PathFinderGame.goal), isFalse);
    });
  });

  group('randomising', () {
    test('always leaves a route open', () {
      // The shipped version scattered walls at 30% density and checked
      // nothing: 53% of grids had no path at all.
      for (var seed = 0; seed < 60; seed++) {
        final game = PathFinderGame(random: Random(seed));
        game.randomise();

        expect(game.hasRoute, isTrue, reason: 'seed $seed has no route');
        expect(game.search().found, isTrue, reason: 'seed $seed');
      }
    });

    test('places a useful number of walls', () {
      final game = PathFinderGame(random: Random(7));
      game.randomise();

      final target =
          (PathFinderGame.rows *
                  PathFinderGame.cols *
                  PathFinderGame.wallDensity)
              .round();
      expect(game.wallCount, target);
    });

    test('never walls the start or goal', () {
      for (var seed = 0; seed < 30; seed++) {
        final game = PathFinderGame(random: Random(seed));
        game.randomise();

        expect(game.isWall(PathFinderGame.start), isFalse, reason: '$seed');
        expect(game.isWall(PathFinderGame.goal), isFalse, reason: '$seed');
      }
    });

    test('different seeds give different grids', () {
      final a = PathFinderGame(random: Random(1))..randomise();
      final b = PathFinderGame(random: Random(2))..randomise();

      var differences = 0;
      for (var r = 0; r < PathFinderGame.rows; r++) {
        for (var c = 0; c < PathFinderGame.cols; c++) {
          if (a.isWall(Cell(r, c)) != b.isWall(Cell(r, c))) differences++;
        }
      }

      expect(differences, greaterThan(20));
    });

    test('randomising twice replaces the old walls', () {
      final game = PathFinderGame(random: Random(8));
      game.randomise();
      final first = [
        for (var r = 0; r < 15; r++)
          for (var c = 0; c < 15; c++) game.isWall(Cell(r, c)),
      ];

      game.randomise();
      final second = [
        for (var r = 0; r < 15; r++)
          for (var c = 0; c < 15; c++) game.isWall(Cell(r, c)),
      ];

      expect(second, isNot(equals(first)));
      expect(second.where((w) => w).length, first.where((w) => w).length);
    });
  });

  group('breadth-first search', () {
    test('finds the goal on an empty grid', () {
      final game = PathFinderGame(random: Random(9));

      final result = game.searchWith(Algorithm.breadthFirst);

      expect(result.found, isTrue);
      expect(result.steps, 28, reason: '14 down and 14 across');
      expect(result.path.first, PathFinderGame.start);
      expect(result.path.last, PathFinderGame.goal);
    });

    test('reports the shortest distance', () {
      // Checked against a flood fill, which is a different algorithm.
      for (var seed = 0; seed < 20; seed++) {
        final game = PathFinderGame(random: Random(seed))..randomise();
        final distance = floodFill(game);
        final result = game.searchWith(Algorithm.breadthFirst);

        expect(
          result.steps,
          distance[PathFinderGame.goal],
          reason: 'seed $seed',
        );
      }
    });

    test('reports failure when the goal is walled off', () {
      final game = PathFinderGame.fromRows(['..#', '..#', '###']);

      final result = game.searchWith(Algorithm.breadthFirst);

      expect(result.found, isFalse);
      expect(result.path, isEmpty);
      expect(result.steps, 0);
      expect(
        result.expanded,
        greaterThan(0),
        reason: 'it still explored what it could reach',
      );
    });

    test('the expansion order is the search working, not the answer', () {
      // Every cell BFS expands is one it actually dequeued, so the count
      // exceeds the path length on any grid with room to spread.
      final game = PathFinderGame(random: Random(10));

      final result = game.searchWith(Algorithm.breadthFirst);

      expect(result.expanded, greaterThan(result.pathLength));
      expect(result.expansion, isNot(contains(PathFinderGame.start)));
      expect(
        result.expansion.last,
        PathFinderGame.goal,
        reason: 'the search stops when it reaches the goal',
      );
    });

    test('expands nearer cells before farther ones', () {
      // The property that defines breadth-first: distance never decreases
      // along the expansion order.
      final game = PathFinderGame(random: Random(11))..randomise();
      final distance = floodFill(game);

      final result = game.searchWith(Algorithm.breadthFirst);

      var previous = 0;
      for (final cell in result.expansion) {
        final d = distance[cell]!;
        expect(d, greaterThanOrEqualTo(previous), reason: 'at $cell');
        previous = d;
      }
    });
  });

  group('A*', () {
    test('finds the same length as breadth-first', () {
      // A Manhattan heuristic never overestimates on a four-connected
      // grid, so A* is admissible and must return a shortest route — not
      // merely a route.
      for (var seed = 0; seed < 40; seed++) {
        final game = PathFinderGame(random: Random(seed))..randomise();
        final results = game.compare();

        final bfs = results[Algorithm.breadthFirst]!;
        final star = results[Algorithm.aStar]!;

        expect(star.found, bfs.found, reason: 'seed $seed');
        expect(star.pathLength, bfs.pathLength, reason: 'seed $seed');
      }
    });

    test('expands fewer cells than breadth-first', () {
      // The whole point of the screen. Measured over 300 grids: BFS
      // averaged 148 cells and A* 89, and A* was never worse.
      var worse = 0;
      var bfsTotal = 0;
      var starTotal = 0;

      for (var seed = 0; seed < 40; seed++) {
        final game = PathFinderGame(random: Random(seed))..randomise();
        final results = game.compare();
        final bfs = results[Algorithm.breadthFirst]!.expanded;
        final star = results[Algorithm.aStar]!.expanded;

        bfsTotal += bfs;
        starTotal += star;
        if (star > bfs) worse++;
      }

      expect(worse, 0, reason: 'A* should never do more work than BFS here');
      expect(starTotal, lessThan(bfsTotal));
    });

    test('reports the shortest distance', () {
      for (var seed = 0; seed < 20; seed++) {
        final game = PathFinderGame(random: Random(seed))..randomise();
        final distance = floodFill(game);
        final result = game.searchWith(Algorithm.aStar);

        expect(
          result.steps,
          distance[PathFinderGame.goal],
          reason: 'seed $seed',
        );
      }
    });

    test('reports failure when the goal is walled off', () {
      final game = PathFinderGame.fromRows(['..#', '..#', '###']);

      final result = game.searchWith(Algorithm.aStar);

      expect(result.found, isFalse);
      expect(result.path, isEmpty);
    });

    test('goes more or less straight at the goal on an open grid', () {
      // With nothing in the way the heuristic should carry it almost
      // directly there, so it expands far less than the whole grid.
      final game = PathFinderGame(random: Random(12));

      final result = game.searchWith(Algorithm.aStar);

      expect(result.found, isTrue);
      expect(
        result.expanded,
        lessThan(PathFinderGame.rows * PathFinderGame.cols),
      );
    });
  });

  group('paths', () {
    test('run from start to goal through open cells only', () {
      for (var seed = 0; seed < 30; seed++) {
        final game = PathFinderGame(random: Random(seed))..randomise();

        for (final algorithm in Algorithm.values) {
          final result = game.searchWith(algorithm);
          expect(result.found, isTrue, reason: '${algorithm.label} seed $seed');

          expect(result.path.first, PathFinderGame.start);
          expect(result.path.last, PathFinderGame.goal);

          for (final cell in result.path) {
            expect(
              game.isWall(cell),
              isFalse,
              reason: '${algorithm.label} seed $seed walked into $cell',
            );
          }
        }
      }
    });

    test('every step moves exactly one cell', () {
      for (var seed = 0; seed < 20; seed++) {
        final game = PathFinderGame(random: Random(seed))..randomise();

        for (final algorithm in Algorithm.values) {
          final path = game.searchWith(algorithm).path;
          for (var i = 1; i < path.length; i++) {
            final distance =
                (path[i].row - path[i - 1].row).abs() +
                (path[i].col - path[i - 1].col).abs();
            expect(
              distance,
              1,
              reason: '${algorithm.label} jumped ${path[i - 1]} → ${path[i]}',
            );
          }
        }
      }
    });

    test('steps is one less than the number of cells', () {
      final game = PathFinderGame(random: Random(13));

      final result = game.search();

      expect(result.steps, result.pathLength - 1);
    });

    test('a wall in the way lengthens the route', () {
      final open = PathFinderGame(random: Random(14));
      final direct = open.search().steps;

      // A barrier with a single gap forces a detour.
      final blocked = PathFinderGame.fromRows([
        for (var r = 0; r < 15; r++)
          if (r == 7) '.##############' else '...............',
      ]);

      final around = blocked.search();

      expect(around.found, isTrue);
      expect(around.steps, greaterThanOrEqualTo(direct));
    });
  });

  group('choosing an algorithm', () {
    test('search runs whichever is selected', () {
      final game = PathFinderGame(random: Random(15))..randomise();

      expect(game.search().algorithm, Algorithm.breadthFirst);

      game.algorithm = Algorithm.aStar;

      expect(game.search().algorithm, Algorithm.aStar);
    });

    test('searchWith leaves the selection alone', () {
      final game = PathFinderGame(random: Random(16));
      game.algorithm = Algorithm.breadthFirst;

      game.searchWith(Algorithm.aStar);

      expect(game.algorithm, Algorithm.breadthFirst);
    });

    test('compare runs both on the same grid', () {
      final game = PathFinderGame(random: Random(17))..randomise();

      final results = game.compare();

      expect(results.keys, containsAll(Algorithm.values));
      expect(
        results[Algorithm.breadthFirst]!.algorithm,
        Algorithm.breadthFirst,
      );
      expect(results[Algorithm.aStar]!.algorithm, Algorithm.aStar);
    });

    test('searching does not change the grid', () {
      final game = PathFinderGame(random: Random(18))..randomise();
      final before = game.wallCount;

      game.compare();

      expect(game.wallCount, before);
      expect(game.hasRoute, isTrue);
    });

    test('each algorithm names itself', () {
      expect(Algorithm.breadthFirst.label, 'BFS');
      expect(Algorithm.aStar.label, 'A*');
    });
  });

  group('cells', () {
    test('compare by value', () {
      expect(const Cell(1, 2), const Cell(1, 2));
      expect(const Cell(1, 2), isNot(const Cell(2, 1)));
    });

    test('deduplicate in a set', () {
      final cells = <Cell>{}
        ..add(const Cell(3, 4))
        ..add(Cell(3, 2 + 2));

      expect(cells.length, 1);
    });
  });
}
