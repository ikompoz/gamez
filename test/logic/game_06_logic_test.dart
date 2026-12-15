// Tests for the 15 Puzzle — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_06_fifteen_puzzle/logic.dart';

/// The solved 4x4 layout.
const _solved = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 0];

/// An unsolved layout with the blank at index 15, so slides are legal.
///
/// Tiles 1 and 2 are swapped: the board is one transposition from solved,
/// which keeps the geometry easy to reason about while leaving [isSolved]
/// false so moves are not refused.
const _nearlySolved = [2, 1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 0];

void main() {
  group('solvability', () {
    test('the solved layout is solvable', () {
      expect(SlidingPuzzle.isSolvableLayout(_solved, 4), isTrue);
    });

    test('swapping two tiles makes a 4x4 layout unsolvable', () {
      // Exactly half of all permutations are unsolvable; a single
      // transposition flips the parity.
      final broken = List<int>.from(_solved);
      broken[0] = 2;
      broken[1] = 1;

      expect(SlidingPuzzle.isSolvableLayout(broken, 4), isFalse);
    });

    test('odd boards depend only on inversion parity', () {
      const solved3 = [1, 2, 3, 4, 5, 6, 7, 8, 0];
      expect(SlidingPuzzle.isSolvableLayout(solved3, 3), isTrue);

      final broken = List<int>.from(solved3);
      broken[0] = 2;
      broken[1] = 1;
      expect(SlidingPuzzle.isSolvableLayout(broken, 3), isFalse);
    });

    test('every generated 4x4 board is solvable', () {
      for (var seed = 0; seed < 40; seed++) {
        final puzzle = SlidingPuzzle(random: Random(seed));
        expect(
          SlidingPuzzle.isSolvableLayout(puzzle.tiles, 4),
          isTrue,
          reason: 'seed $seed dealt an impossible board',
        );
      }
    });

    test('every generated 3x3 board is solvable', () {
      for (var seed = 0; seed < 40; seed++) {
        final puzzle = SlidingPuzzle(size: 3, random: Random(seed));
        expect(
          SlidingPuzzle.isSolvableLayout(puzzle.tiles, 3),
          isTrue,
          reason: 'seed $seed dealt an impossible board',
        );
      }
    });
  });

  group('new game', () {
    test('deals every tile exactly once', () {
      final puzzle = SlidingPuzzle(random: Random(1));
      expect(puzzle.tiles.toSet(), hasLength(16));
      expect(puzzle.tiles.toSet(), containsAll(List.generate(16, (i) => i)));
    });

    test('starts with no moves and unsolved', () {
      final puzzle = SlidingPuzzle(random: Random(1));
      expect(puzzle.moves, 0);
      expect(puzzle.isSolved, isFalse);
    });

    test('never deals an already solved board', () {
      // Dealing a solved board would end the game before it began.
      for (var seed = 0; seed < 40; seed++) {
        expect(
          SlidingPuzzle(random: Random(seed)).isSolved,
          isFalse,
          reason: 'seed $seed',
        );
      }
    });

    test('is deterministic for a given seed', () {
      expect(
        SlidingPuzzle(random: Random(9)).tiles,
        SlidingPuzzle(random: Random(9)).tiles,
      );
    });

    test('a new game resets the move counter', () {
      final puzzle = SlidingPuzzle(random: Random(2));
      final movable = List.generate(16, (i) => i).firstWhere(puzzle.canMove);
      puzzle.move(movable);
      expect(puzzle.moves, 1);

      puzzle.newGame();
      expect(puzzle.moves, 0);
    });
  });

  group('legal moves', () {
    /// Blank at index 15 (bottom-right).
    SlidingPuzzle solvedish() => SlidingPuzzle.fromTiles(_solved);

    test('a tile adjacent to the blank can move', () {
      final puzzle = solvedish();
      expect(puzzle.canMove(14), isTrue, reason: 'left of the blank');
      expect(puzzle.canMove(11), isTrue, reason: 'above the blank');
    });

    test('a tile sharing neither row nor column cannot move', () {
      final puzzle = solvedish();
      expect(puzzle.canMove(0), isFalse);
    });

    test('the blank itself cannot move', () {
      final puzzle = solvedish();
      expect(puzzle.canMove(15), isFalse);
    });

    test('an out-of-range index is rejected', () {
      final puzzle = solvedish();
      expect(puzzle.canMove(-1), isFalse);
      expect(puzzle.canMove(16), isFalse);
    });

    test('a distant tile in the same row can move', () {
      // Tapping a tile several cells away slides the whole segment.
      final puzzle = solvedish();
      expect(puzzle.canMove(12), isTrue);
      expect(puzzle.tilesMovedBy(12), hasLength(3));
    });

    test('a distant tile in the same column can move', () {
      final puzzle = solvedish();
      expect(puzzle.canMove(3), isTrue);
      expect(puzzle.tilesMovedBy(3), hasLength(3));
    });
  });

  group('moving', () {
    test('sliding one tile swaps it with the blank', () {
      final puzzle = SlidingPuzzle.fromTiles(_nearlySolved);

      final moved = puzzle.move(14);

      expect(moved, [14]);
      expect(puzzle.tiles[15], 15, reason: 'tile 15 slid right');
      expect(puzzle.tiles[14], 0, reason: 'the blank took its place');
      expect(puzzle.moves, 1);
    });

    test('sliding a row segment moves every tile between', () {
      final puzzle = SlidingPuzzle.fromTiles(_nearlySolved);

      puzzle.move(12);

      // Tiles 13, 14, 15 each shift one place right; the blank lands at 12.
      expect(puzzle.tiles[12], 0);
      expect(puzzle.tiles[13], 13);
      expect(puzzle.tiles[14], 14);
      expect(puzzle.tiles[15], 15);
      expect(puzzle.moves, 1, reason: 'a segment slide is one move');
    });

    test('sliding a column segment moves every tile between', () {
      final puzzle = SlidingPuzzle.fromTiles(_nearlySolved);

      puzzle.move(3);

      expect(puzzle.tiles[3], 0);
      expect(puzzle.tiles[7], 4);
      expect(puzzle.tiles[11], 8);
      expect(puzzle.tiles[15], 12);
    });

    test('an illegal tap changes nothing', () {
      final puzzle = SlidingPuzzle.fromTiles(_nearlySolved);
      final before = puzzle.tiles;

      expect(puzzle.move(0), isEmpty);
      expect(puzzle.tiles, before);
      expect(puzzle.moves, 0, reason: 'a rejected tap is not a move');
    });

    test('a move is reversible', () {
      final puzzle = SlidingPuzzle.fromTiles(_nearlySolved);
      final before = puzzle.tiles;

      puzzle.move(14);
      puzzle.move(15);

      expect(puzzle.tiles, before);
      expect(puzzle.moves, 2, reason: 'undoing still costs a move');
    });

    test('tiles are conserved across many moves', () {
      final puzzle = SlidingPuzzle(random: Random(3));

      for (var i = 0; i < 200; i++) {
        final movable = [
          for (var j = 0; j < 16; j++)
            if (puzzle.canMove(j)) j,
        ];
        puzzle.move(movable[i % movable.length]);
      }

      expect(puzzle.tiles.toSet(), hasLength(16));
    });
  });

  group('solving', () {
    test('the solved layout reports solved', () {
      expect(SlidingPuzzle.fromTiles(_solved).isSolved, isTrue);
    });

    test('a board with the blank misplaced is not solved', () {
      // All numbers ascending but the blank leading.
      const layout = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
      expect(SlidingPuzzle.fromTiles(layout).isSolved, isFalse);
    });

    test('moves are refused once solved', () {
      final puzzle = SlidingPuzzle.fromTiles(_solved);
      expect(puzzle.move(14), isEmpty);
      expect(puzzle.moves, 0);
    });

    test('the last move completes the puzzle', () {
      // One slide away from solved.
      final layout = List<int>.from(_solved);
      layout[14] = 0;
      layout[15] = 15;

      final puzzle = SlidingPuzzle.fromTiles(layout);
      expect(puzzle.isSolved, isFalse);

      puzzle.move(15);
      expect(puzzle.isSolved, isTrue);
    });
  });

  group('progress helpers', () {
    test('homeIndexOf maps tiles to their target position', () {
      final puzzle = SlidingPuzzle.fromTiles(_solved);
      expect(puzzle.homeIndexOf(1), 0);
      expect(puzzle.homeIndexOf(15), 14);
      expect(puzzle.homeIndexOf(0), 15, reason: 'the blank belongs last');
    });

    test('isHome reports settled tiles', () {
      final puzzle = SlidingPuzzle.fromTiles(_nearlySolved);
      expect(puzzle.isHome(2), isTrue, reason: 'tile 3 is in place');
      expect(puzzle.isHome(0), isFalse, reason: 'tiles 1 and 2 are swapped');
    });

    test('tilesHome counts correctly placed tiles', () {
      expect(SlidingPuzzle.fromTiles(_solved).tilesHome, 15);
    });

    test('positionOf converts an index to row and column', () {
      final puzzle = SlidingPuzzle.fromTiles(_solved);
      expect(puzzle.positionOf(0), (0, 0));
      expect(puzzle.positionOf(5), (1, 1));
      expect(puzzle.positionOf(15), (3, 3));
    });
  });

  group('board invariants', () {
    test('tiles are not modifiable through the public getter', () {
      final puzzle = SlidingPuzzle(random: Random(1));
      expect(() => puzzle.tiles[0] = 99, throwsUnsupportedError);
    });

    test('fromTiles copies rather than aliases its input', () {
      final source = List<int>.from(_solved);
      final puzzle = SlidingPuzzle.fromTiles(source);

      source[0] = 99;

      expect(puzzle.tiles[0], 1);
    });

    test('fromTiles infers the board size', () {
      expect(SlidingPuzzle.fromTiles([1, 2, 3, 0]).size, 2);
      expect(SlidingPuzzle.fromTiles(_solved).size, 4);
    });

    test('supports a 3x3 board for the 8 puzzle', () {
      final puzzle = SlidingPuzzle(size: 3, random: Random(1));
      expect(puzzle.cellCount, 9);
      expect(puzzle.tiles, hasLength(9));
    });
  });
}
