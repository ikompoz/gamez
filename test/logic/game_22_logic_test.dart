// Tests for the 8 Puzzle — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
//
// The board is SlidingPuzzle, shared with game 06; these tests cover the
// 3x3 configuration and the BFS optimal-solution search the spec asks for.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_22_number_puzzle/logic.dart';

/// Applies a solution to a board, returning the finished puzzle.
SlidingPuzzle _apply(List<int> tiles, List<int> taps) {
  final puzzle = SlidingPuzzle.fromTiles(tiles);
  for (final tap in taps) {
    puzzle.move(tap);
  }
  return puzzle;
}

void main() {
  group('board', () {
    test('is three by three', () {
      final puzzle = SlidingPuzzle(size: kEightPuzzleSize, random: Random(1));

      expect(puzzle.size, 3);
      expect(puzzle.tiles, hasLength(9));
    });

    test('the goal is 1-8 then the blank', () {
      expect(kEightPuzzleGoal, [1, 2, 3, 4, 5, 6, 7, 8, 0]);
    });

    test('a dealt board is solvable', () {
      // Half of all 3x3 layouts are unreachable from the goal, so a naive
      // shuffle deals an impossible puzzle half the time.
      for (var seed = 0; seed < 40; seed++) {
        final puzzle = SlidingPuzzle(
          size: kEightPuzzleSize,
          random: Random(seed),
        );

        expect(
          SlidingPuzzle.isSolvableLayout(puzzle.tiles, kEightPuzzleSize),
          isTrue,
          reason: 'seed $seed dealt an unsolvable board',
        );
      }
    });

    test('a dealt board is not already solved', () {
      for (var seed = 0; seed < 40; seed++) {
        final puzzle = SlidingPuzzle(
          size: kEightPuzzleSize,
          random: Random(seed),
        );

        expect(puzzle.isSolved, isFalse, reason: 'seed $seed started solved');
      }
    });

    test('is deterministic for a given seed', () {
      expect(
        SlidingPuzzle(size: kEightPuzzleSize, random: Random(7)).tiles,
        SlidingPuzzle(size: kEightPuzzleSize, random: Random(7)).tiles,
      );
    });
  });

  group('solvability', () {
    test('the goal layout is solvable', () {
      expect(
        SlidingPuzzle.isSolvableLayout(kEightPuzzleGoal, kEightPuzzleSize),
        isTrue,
      );
    });

    test('a single transposition is unsolvable', () {
      // Swapping two tiles flips the permutation parity, which no sequence
      // of slides can undo on a 3x3 board.
      final swapped = [2, 1, 3, 4, 5, 6, 7, 8, 0];

      expect(
        SlidingPuzzle.isSolvableLayout(swapped, kEightPuzzleSize),
        isFalse,
      );
    });
  });

  group('optimal solving', () {
    test('an already-solved board needs no moves', () {
      expect(EightPuzzleSolver.solve(kEightPuzzleGoal), isEmpty);
      expect(EightPuzzleSolver.optimalMoves(kEightPuzzleGoal), 0);
    });

    test('a one-move board is solved in one move', () {
      // Blank in the middle-bottom; sliding 8 down finishes it.
      final tiles = [1, 2, 3, 4, 5, 6, 7, 0, 8];

      expect(EightPuzzleSolver.optimalMoves(tiles), 1);
    });

    test('a two-move board is solved in two moves', () {
      final tiles = [1, 2, 3, 4, 5, 6, 0, 7, 8];

      expect(EightPuzzleSolver.optimalMoves(tiles), 2);
    });

    test('the returned taps actually solve the board', () {
      // The count alone could be right while the path is wrong.
      for (var seed = 0; seed < 25; seed++) {
        final puzzle = SlidingPuzzle(
          size: kEightPuzzleSize,
          random: Random(seed),
        );
        final taps = EightPuzzleSolver.solve(puzzle.tiles);

        expect(taps, isNotNull, reason: 'seed $seed had no solution');
        final finished = _apply(puzzle.tiles, taps!);

        expect(
          finished.isSolved,
          isTrue,
          reason: 'seed $seed: the path did not solve it',
        );
      }
    });

    test('every tap in a solution is a legal move', () {
      for (var seed = 0; seed < 15; seed++) {
        final puzzle = SlidingPuzzle(
          size: kEightPuzzleSize,
          random: Random(seed),
        );
        final taps = EightPuzzleSolver.solve(puzzle.tiles)!;

        final board = SlidingPuzzle.fromTiles(puzzle.tiles);
        for (final tap in taps) {
          expect(
            board.canMove(tap),
            isTrue,
            reason: 'seed $seed: tap $tap was not legal',
          );
          board.move(tap);
        }
      }
    });

    test('the move count matches the path length', () {
      for (var seed = 0; seed < 15; seed++) {
        final puzzle = SlidingPuzzle(
          size: kEightPuzzleSize,
          random: Random(seed),
        );

        expect(
          EightPuzzleSolver.optimalMoves(puzzle.tiles),
          EightPuzzleSolver.solve(puzzle.tiles)!.length,
          reason: 'seed $seed',
        );
      }
    });

    test('no shorter solution exists', () {
      // Verified independently against a plain breadth-first search, so a
      // bug in the bidirectional search cannot hide behind itself.
      for (var seed = 0; seed < 8; seed++) {
        final puzzle = SlidingPuzzle(
          size: kEightPuzzleSize,
          random: Random(seed),
        );
        final claimed = EightPuzzleSolver.optimalMoves(puzzle.tiles)!;

        expect(
          _plainBfsDistance(puzzle.tiles),
          claimed,
          reason: 'seed $seed: not actually optimal',
        );
      }
    });

    test('an unsolvable layout has no solution', () {
      final swapped = [2, 1, 3, 4, 5, 6, 7, 8, 0];

      expect(EightPuzzleSolver.solve(swapped), isNull);
      expect(EightPuzzleSolver.optimalMoves(swapped), isNull);
    });

    test('a wrong-sized layout has no solution', () {
      expect(EightPuzzleSolver.solve([1, 2, 3, 0]), isNull);
    });

    test('the hardest board needs 31 moves', () {
      // God's number for the 8 Puzzle. A full BFS from the goal reaching a
      // different value would mean the move generator is wrong.
      expect(EightPuzzleSolver.hardestDistance, 31);
    });
  });

  group('playing', () {
    test('a legal tap moves a tile and counts', () {
      final puzzle = SlidingPuzzle.fromTiles([1, 2, 3, 4, 5, 6, 7, 0, 8]);

      expect(puzzle.move(8), isNotEmpty);
      expect(puzzle.moves, 1);
      expect(puzzle.isSolved, isTrue);
    });

    test('an illegal tap is refused', () {
      final puzzle = SlidingPuzzle.fromTiles([1, 2, 3, 4, 5, 6, 7, 0, 8]);

      // Index 0 is not in the blank's row or column.
      expect(puzzle.move(0), isEmpty);
      expect(puzzle.moves, 0);
    });

    test('moves are refused once solved', () {
      final puzzle = SlidingPuzzle.fromTiles(kEightPuzzleGoal);

      expect(puzzle.move(5), isEmpty);
      expect(puzzle.moves, 0);
    });

    test('tilesHome counts correctly placed tiles', () {
      final puzzle = SlidingPuzzle.fromTiles([1, 2, 3, 4, 5, 6, 7, 0, 8]);

      // 1-7 are home; 8 is not, and the blank is not counted.
      expect(puzzle.tilesHome, 7);
    });

    test('solving with the optimal path gives the optimal count', () {
      final puzzle = SlidingPuzzle(size: kEightPuzzleSize, random: Random(5));
      final optimal = EightPuzzleSolver.optimalMoves(puzzle.tiles)!;

      for (final tap in EightPuzzleSolver.solve(puzzle.tiles)!) {
        puzzle.move(tap);
      }

      expect(puzzle.isSolved, isTrue);
      expect(puzzle.moves, optimal);
    });
  });
}

/// A deliberately simple BFS, used only to cross-check the real solver.
int _plainBfsDistance(List<int> start) {
  String key(List<int> t) => t.join(',');

  final goal = key(kEightPuzzleGoal);
  if (key(start) == goal) return 0;

  final seen = <String>{key(start)};
  var frontier = [start];
  var distance = 0;

  while (frontier.isNotEmpty) {
    distance++;
    final next = <List<int>>[];

    for (final tiles in frontier) {
      final blank = tiles.indexOf(0);
      final row = blank ~/ 3;
      final col = blank % 3;

      for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
        final r = row + dr;
        final c = col + dc;
        if (r < 0 || r > 2 || c < 0 || c > 2) continue;

        final target = r * 3 + c;
        final moved = List<int>.from(tiles);
        moved[blank] = moved[target];
        moved[target] = 0;

        final k = key(moved);
        if (!seen.add(k)) continue;
        if (k == goal) return distance;
        next.add(moved);
      }
    }
    frontier = next;
  }
  return -1;
}
