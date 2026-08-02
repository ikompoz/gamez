// Tests for Flood Fill — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_12_flood_fill/logic.dart';

void main() {
  group('starting region', () {
    test('claims cells matching the corner colour', () {
      // The top-left 2x2 block shares colour 0.
      final game = FloodFillGame.fromRows(const [
        '0011',
        '0011',
        '2233',
        '2233',
      ]);

      expect(game.ownedCount, 4);
      expect(game.currentColor, 0);
    });

    test('does not claim cells reachable only diagonally', () {
      // Flood fill is orthogonal, so the lone 0 at the bottom right of the
      // 2x2 block must not join the region.
      final game = FloodFillGame.fromRows(const [
        '0100',
        '1011',
        '1101',
        '1110',
      ]);

      expect(game.ownedCount, 1);
    });

    test('claims a whole board of one colour', () {
      final game = FloodFillGame.fromRows(const [
        '000',
        '000',
        '000',
      ]);

      expect(game.ownedCount, 9);
      expect(game.isWon, isTrue);
    });
  });

  group('playing a colour', () {
    test('absorbs adjacent cells of the chosen colour', () {
      final game = FloodFillGame.fromRows(const [
        '0111',
        '2111',
        '2222',
        '3333',
      ]);

      expect(game.ownedCount, 1);
      final gained = game.play(1);

      // The whole block of 1s becomes part of the region.
      expect(gained, 6);
      expect(game.ownedCount, 7);
      expect(game.currentColor, 1);
    });

    test('counts a move', () {
      final game = FloodFillGame.fromRows(const [
        '01',
        '23',
      ]);

      game.play(1);
      expect(game.moves, 1);
      expect(game.movesLeft, game.maxMoves - 1);
    });

    test('replaying the current colour is refused', () {
      final game = FloodFillGame.fromRows(const [
        '01',
        '23',
      ]);

      // It would burn a move for no gain.
      expect(game.play(0), isNull);
      expect(game.moves, 0);
    });

    test('an out-of-range colour is refused', () {
      final game = FloodFillGame.fromRows(const [
        '01',
        '23',
      ]);

      expect(game.play(-1), isNull);
      expect(game.play(99), isNull);
      expect(game.moves, 0);
    });

    test('the whole region recolours, not just the corner', () {
      final game = FloodFillGame.fromRows(const [
        '0011',
        '0011',
        '2222',
        '3333',
      ]);

      game.play(1);

      // Every originally-owned cell now carries the new colour.
      expect(game.grid[0][0], 1);
      expect(game.grid[1][1], 1);
    });

    test('chained absorption pulls in newly adjacent cells', () {
      final game = FloodFillGame.fromRows(const [
        '0111',
        '1111',
        '1111',
        '1111',
      ]);

      game.play(1);
      expect(game.isWon, isTrue);
    });
  });

  group('gainFor', () {
    test('predicts exactly what play delivers', () {
      // The important invariant: the preview shown to the player must match
      // the outcome, or the hint is misleading.
      for (var seed = 0; seed < 25; seed++) {
        final game = FloodFillGame(random: Random(seed));

        for (var color = 0; color < game.colorCount; color++) {
          if (color == game.currentColor) continue;

          final predicted = game.gainFor(color);
          final probe = FloodFillGame.fromRows(
            [for (final row in game.grid) row.join()],
          );
          final actual = probe.play(color);

          expect(actual, predicted,
              reason: 'seed $seed colour $color mispredicted');
        }
      }
    });

    test('the current colour gains nothing', () {
      final game = FloodFillGame.fromRows(const [
        '0011',
        '0011',
        '2222',
        '3333',
      ]);

      expect(game.gainFor(game.currentColor), 0);
    });

    test('does not modify the board', () {
      final game = FloodFillGame.fromRows(const [
        '0011',
        '0011',
        '2222',
        '3333',
      ]);
      final before = game.grid;

      game.gainFor(1);

      expect(game.grid, before);
      expect(game.moves, 0);
    });

    test('an absent colour gains nothing', () {
      final game = FloodFillGame.fromRows(const [
        '0011',
        '0011',
        '1111',
        '1111',
      ]);

      // Colour 4 does not appear on this board.
      expect(game.gainFor(4), 0);
    });
  });

  group('hints', () {
    test('suggests the colour with the largest gain', () {
      final game = FloodFillGame.fromRows(const [
        '0111',
        '2111',
        '2111',
        '2111',
      ]);

      // Colour 1 claims nine cells; colour 2 claims three.
      expect(game.hint(), 1);
    });

    test('never suggests the current colour', () {
      for (var seed = 0; seed < 15; seed++) {
        final game = FloodFillGame(random: Random(seed));
        expect(game.hint(), isNot(game.currentColor), reason: 'seed $seed');
      }
    });

    test('returns null once the game is over', () {
      final game = FloodFillGame.fromRows(const [
        '00',
        '00',
      ]);

      expect(game.isWon, isTrue);
      expect(game.hint(), isNull);
    });

    test('following hints makes steady progress', () {
      // Greedy is not optimal — Flood It is NP-hard to solve minimally — but
      // every hint must claim at least one new cell.
      final game = FloodFillGame(random: Random(4));

      while (!game.isOver) {
        final before = game.ownedCount;
        final suggestion = game.hint();
        if (suggestion == null) break;
        game.play(suggestion);

        expect(game.ownedCount, greaterThan(before));
      }
    });
  });

  group('winning and losing', () {
    test('claiming every cell wins', () {
      final game = FloodFillGame.fromRows(const [
        '01',
        '11',
      ]);

      game.play(1);

      expect(game.isWon, isTrue);
      expect(game.isOver, isTrue);
      expect(game.progress, 1.0);
    });

    test('running out of moves loses', () {
      final game = FloodFillGame(random: Random(3));

      // Alternate between two colours to burn moves without finishing.
      while (!game.isOver) {
        final wasted = (game.currentColor + 1) % game.colorCount;
        if (game.play(wasted) == null) break;
      }

      if (!game.isWon) {
        expect(game.isLost, isTrue);
        expect(game.movesLeft, lessThanOrEqualTo(0));
      }
    });

    test('moves are refused once the game is over', () {
      final game = FloodFillGame.fromRows(const [
        '01',
        '11',
      ]);
      game.play(1);

      expect(game.play(2), isNull);
    });

    test('progress reports the claimed fraction', () {
      final game = FloodFillGame.fromRows(const [
        '0011',
        '0011',
        '2222',
        '3333',
      ]);

      expect(game.progress, closeTo(4 / 16, 0.001));
    });
  });

  group('new game', () {
    test('uses the level board size', () {
      for (final level in FloodLevel.values) {
        final game = FloodFillGame(level: level, random: Random(1));
        expect(game.size, level.size, reason: level.label);
        expect(game.grid.first.length, level.size);
      }
    });

    test('colours stay within the palette', () {
      for (final level in FloodLevel.values) {
        final game = FloodFillGame(level: level, random: Random(2));
        for (final row in game.grid) {
          for (final color in row) {
            expect(color, inInclusiveRange(0, level.colors - 1));
          }
        }
      }
    });

    test('does not deal a board that starts mostly claimed', () {
      // A lucky deal would make the puzzle trivial.
      for (var seed = 0; seed < 20; seed++) {
        final game = FloodFillGame(random: Random(seed));
        expect(
          game.ownedCount,
          lessThanOrEqualTo((game.size * game.size) ~/ 4),
          reason: 'seed $seed started $game.ownedCount cells claimed',
        );
      }
    });

    test('starts with no moves used', () {
      final game = FloodFillGame(random: Random(1));
      expect(game.moves, 0);
      expect(game.movesLeft, game.maxMoves);
      expect(game.isOver, isFalse);
    });

    test('is deterministic for a given seed', () {
      expect(
        FloodFillGame(random: Random(6)).grid,
        FloodFillGame(random: Random(6)).grid,
      );
    });

    test('the default board matches the documented 14x14', () {
      // CLAUDE.md specifies a 14x14 grid; the game shipped 12x12.
      expect(FloodLevel.medium.size, 14);
    });

    test('harder levels allow proportionally more moves', () {
      for (final level in FloodLevel.values) {
        expect(level.maxMoves, greaterThan(level.size),
            reason: '${level.label} cannot be finished in ${level.maxMoves}');
      }
    });
  });

  group('board invariants', () {
    test('grid is not modifiable through the public getter', () {
      final game = FloodFillGame(random: Random(1));
      expect(() => game.grid[0][0] = 9, throwsUnsupportedError);
    });

    test('isOwned reports the region', () {
      final game = FloodFillGame.fromRows(const [
        '0011',
        '0011',
        '2222',
        '3333',
      ]);

      expect(game.isOwned(0, 0), isTrue);
      expect(game.isOwned(1, 1), isTrue);
      expect(game.isOwned(0, 2), isFalse);
    });
  });
}
