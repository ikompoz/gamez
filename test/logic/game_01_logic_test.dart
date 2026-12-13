// Tests for 2048 — exercises the REAL implementation from package:gamez.
//
// This file previously re-implemented the logic locally, so it could pass
// while the shipped game was broken. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_01_twenty_forty_eight/logic.dart';

void main() {
  group('collapse', () {
    test('merges a pair into its sum and scores it', () {
      final r = Game2048.collapse([2, 2, 0, 0]);
      expect(r.line, [4, 0, 0, 0]);
      expect(r.gained, 4);
      expect(r.mergedAt, [0]);
    });

    test('leaves non-adjacent unequal tiles alone', () {
      final r = Game2048.collapse([2, 4, 2, 0]);
      expect(r.line, [2, 4, 2, 0]);
      expect(r.gained, 0);
      expect(r.mergedAt, isEmpty);
    });

    test('slides tiles across gaps without merging them', () {
      final r = Game2048.collapse([2, 0, 0, 4]);
      expect(r.line, [2, 4, 0, 0]);
      expect(r.gained, 0);
    });

    test('merges equal tiles separated only by gaps', () {
      final r = Game2048.collapse([2, 0, 2, 0]);
      expect(r.line, [4, 0, 0, 0]);
      expect(r.gained, 4);
    });

    test('a tile merges at most once per move', () {
      // The classic bug: [4,4,4,4] must not cascade into a single 16.
      final r = Game2048.collapse([4, 4, 4, 4]);
      expect(r.line, [8, 8, 0, 0]);
      expect(r.gained, 16);
      expect(r.mergedAt, [0, 1]);
    });

    test('merges the leading pair first', () {
      // [2,2,4,0] must be [4,4,...] — not [2,2,4] collapsing right-first.
      final r = Game2048.collapse([2, 2, 4, 0]);
      expect(r.line, [4, 4, 0, 0]);
      expect(r.gained, 4);
    });

    test('a newly merged tile does not merge again in the same move', () {
      final r = Game2048.collapse([4, 2, 2, 0]);
      expect(r.line, [4, 4, 0, 0]);
      expect(r.gained, 4);
    });

    test('handles an empty line', () {
      final r = Game2048.collapse([0, 0, 0, 0]);
      expect(r.line, [0, 0, 0, 0]);
      expect(r.gained, 0);
    });

    test('handles a full unmergeable line', () {
      final r = Game2048.collapse([2, 4, 8, 16]);
      expect(r.line, [2, 4, 8, 16]);
      expect(r.gained, 0);
    });

    test('preserves line length', () {
      for (final line in [
        [2, 2, 2, 2],
        [2, 0, 0, 0],
        [0, 0, 0, 2],
      ]) {
        expect(Game2048.collapse(line).line.length, line.length);
      }
    });
  });

  group('applyMove', () {
    test('moving left collapses every row toward column 0', () {
      final game = Game2048.fromGrid([
        [2, 2, 0, 0],
        [0, 4, 4, 0],
        [0, 0, 0, 0],
        [8, 0, 0, 8],
      ]);

      final result = game.applyMove(Move.left);

      expect(result.moved, isTrue);
      expect(result.gained, 4 + 8 + 16);
      expect(game.grid[0].take(1), [4]);
      expect(game.grid[1].take(1), [8]);
      expect(game.grid[3].take(1), [16]);
    });

    test('moving right collapses toward the last column', () {
      final game = Game2048.fromGrid([
        [2, 2, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0],
      ]);

      game.applyMove(Move.right);
      expect(game.grid[0][3], 4);
    });

    test('moving up collapses columns toward row 0', () {
      final game = Game2048.fromGrid([
        [2, 0, 0, 0],
        [2, 0, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0],
      ]);

      game.applyMove(Move.up);
      expect(game.grid[0][0], 4);
    });

    test('moving down collapses columns toward the last row', () {
      final game = Game2048.fromGrid([
        [2, 0, 0, 0],
        [2, 0, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0],
      ]);

      game.applyMove(Move.down);
      expect(game.grid[3][0], 4);
    });

    test('a move that changes nothing does not spawn a tile', () {
      // Left-packed board: moving left is a no-op, so the tile count must
      // stay put. Spawning here would hand the player a free tile.
      final game = Game2048.fromGrid([
        [2, 4, 8, 16],
        [4, 8, 16, 32],
        [8, 16, 32, 64],
        [16, 32, 64, 128],
      ]);
      final before = game.grid;

      final result = game.applyMove(Move.left);

      expect(result.moved, isFalse);
      expect(result.gained, 0);
      expect(game.grid, before);
    });

    test('a successful move spawns exactly one new tile', () {
      final game = Game2048.fromGrid([
        [2, 2, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0],
      ], random: Random(1));

      game.applyMove(Move.left);

      final occupied = game.grid
          .expand((row) => row)
          .where((v) => v != 0)
          .length;
      // One merged tile plus one spawned tile.
      expect(occupied, 2);
    });

    test('score accumulates across moves', () {
      final game = Game2048.fromGrid([
        [2, 2, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0],
      ], random: Random(1));

      expect(game.score, 0);
      game.applyMove(Move.left);
      expect(game.score, 4);
    });

    test('reports merged cells for animation', () {
      final game = Game2048.fromGrid([
        [2, 2, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0],
      ], random: Random(1));

      final result = game.applyMove(Move.left);
      expect(result.merged, contains((row: 0, col: 0)));
    });

    test('preview reports the outcome without mutating the board', () {
      final game = Game2048.fromGrid([
        [2, 2, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0],
      ]);
      final before = game.grid;

      final result = game.preview(Move.left);

      expect(result.moved, isTrue);
      expect(result.gained, 4);
      expect(game.grid, before, reason: 'preview must not change the board');
      expect(game.score, 0);
    });
  });

  group('win and loss', () {
    test('reaching the winning tile sets hasWon', () {
      final game = Game2048.fromGrid([
        [1024, 1024, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0],
      ], random: Random(1));

      expect(game.hasWon, isFalse);
      game.applyMove(Move.left);
      expect(game.hasWon, isTrue);
      expect(game.shouldAnnounceWin, isTrue);
    });

    test('the win is announced only until acknowledged', () {
      final game = Game2048.fromGrid([
        [2048, 0, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0],
      ]);

      expect(game.shouldAnnounceWin, isTrue);
      game.acknowledgeWin();
      expect(game.shouldAnnounceWin, isFalse);
      expect(game.hasWon, isTrue, reason: 'the win itself still stands');
    });

    test('a full board with no equal neighbours is game over', () {
      final game = Game2048.fromGrid([
        [2, 4, 2, 4],
        [4, 2, 4, 2],
        [2, 4, 2, 4],
        [4, 2, 4, 2],
      ]);

      expect(game.hasMovesLeft, isFalse);
      expect(game.isGameOver, isTrue);
    });

    test('a full board with an equal neighbour is not game over', () {
      final game = Game2048.fromGrid([
        [2, 2, 2, 4],
        [4, 2, 4, 2],
        [2, 4, 2, 4],
        [4, 2, 4, 2],
      ]);

      expect(game.hasMovesLeft, isTrue);
      expect(game.isGameOver, isFalse);
    });

    test('an empty cell always means moves remain', () {
      final game = Game2048.fromGrid([
        [2, 4, 2, 4],
        [4, 2, 4, 2],
        [2, 4, 2, 4],
        [4, 2, 4, 0],
      ]);

      expect(game.hasMovesLeft, isTrue);
    });

    test('vertical-only merges are detected', () {
      final game = Game2048.fromGrid([
        [2, 4, 2, 4],
        [2, 2, 4, 2],
        [4, 4, 2, 4],
        [2, 2, 4, 2],
      ]);

      expect(game.hasMovesLeft, isTrue);
    });
  });

  group('new game', () {
    test('starts with exactly two tiles', () {
      final game = Game2048(random: Random(7));
      final occupied = game.grid
          .expand((row) => row)
          .where((v) => v != 0)
          .length;
      expect(occupied, 2);
    });

    test('starting tiles are only 2 or 4', () {
      for (var seed = 0; seed < 30; seed++) {
        final game = Game2048(random: Random(seed));
        final values = game.grid
            .expand((row) => row)
            .where((v) => v != 0)
            .toList();
        expect(
          values.every((v) => v == 2 || v == 4),
          isTrue,
          reason: 'seed $seed produced $values',
        );
      }
    });

    test('starts with a zero score and no win', () {
      final game = Game2048(random: Random(3));
      expect(game.score, 0);
      expect(game.hasWon, isFalse);
      expect(game.isGameOver, isFalse);
    });

    test('reset clears score and win state', () {
      final game = Game2048.fromGrid(
        [
          [1024, 1024, 0, 0],
          [0, 0, 0, 0],
          [0, 0, 0, 0],
          [0, 0, 0, 0],
        ],
        score: 500,
        random: Random(1),
      );

      game.applyMove(Move.left);
      expect(game.hasWon, isTrue);

      game.reset();
      expect(game.score, 0);
      expect(game.hasWon, isFalse);
      expect(game.grid.expand((r) => r).where((v) => v != 0).length, 2);
    });

    test('is deterministic for a given seed', () {
      final a = Game2048(random: Random(42));
      final b = Game2048(random: Random(42));
      expect(a.grid, b.grid);
    });
  });

  group('board invariants', () {
    test('grid is not modifiable through the public getter', () {
      final game = Game2048(random: Random(1));
      expect(() => game.grid[0][0] = 99, throwsUnsupportedError);
    });

    test('fromGrid copies rather than aliases its input', () {
      final source = [
        [2, 0, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0],
        [0, 0, 0, 0],
      ];
      final game = Game2048.fromGrid(source);

      source[0][0] = 999;

      expect(
        game.grid[0][0],
        2,
        reason: 'mutating the source must not affect the game',
      );
    });

    test('maxTile reports the highest value present', () {
      final game = Game2048.fromGrid([
        [2, 4, 8, 16],
        [0, 0, 0, 0],
        [0, 128, 0, 0],
        [0, 0, 0, 0],
      ]);
      expect(game.maxTile, 128);
    });

    test('spawnTile returns null on a full board', () {
      final game = Game2048.fromGrid([
        [2, 4, 2, 4],
        [4, 2, 4, 2],
        [2, 4, 2, 4],
        [4, 2, 4, 2],
      ]);
      expect(game.spawnTile(), isNull);
    });

    test('supports non-standard board sizes', () {
      final game = Game2048(size: 5, random: Random(1));
      expect(game.grid.length, 5);
      expect(game.grid[0].length, 5);
    });
  });

  group('other boards', () {
    test('a 3×3 board aiming for 512 wins when 512 is made', () {
      final game = Game2048.fromGrid(
        [
          [256, 256, 0],
          [0, 0, 0],
          [0, 0, 0],
        ],
        winningTile: 512,
        random: Random(1),
      );
      expect(game.hasWon, isFalse);

      game.applyMove(Move.left);
      expect(game.grid[0][0], 512);
      expect(game.hasWon, isTrue);
    });

    test('new 3×3 and 5×5 games start with two tiles on the right board', () {
      for (final n in [3, 5]) {
        final game = Game2048(size: n, random: Random(n));
        expect(game.grid.length, n);
        expect(game.grid.every((r) => r.length == n), isTrue);
        expect(game.grid.expand((r) => r).where((v) => v > 0).length, 2);
      }
    });
  });
}
