// Tests for Pipes — exercises the REAL implementation from package:gamez.
// See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_15_pipes/logic.dart';

void main() {
  group('Dir', () {
    test('rotating four times returns to the start', () {
      for (final mask in [Dir.north, Dir.north | Dir.east, 0xF]) {
        var rotated = mask;
        for (var i = 0; i < 4; i++) {
          rotated = Dir.rotate(rotated);
        }
        expect(rotated, mask);
      }
    });

    test('rotation moves each side clockwise', () {
      expect(Dir.rotate(Dir.north), Dir.east);
      expect(Dir.rotate(Dir.east), Dir.south);
      expect(Dir.rotate(Dir.south), Dir.west);
      expect(
        Dir.rotate(Dir.west),
        Dir.north,
        reason: 'west must wrap back to north',
      );
    });

    test('opposites pair up', () {
      expect(Dir.opposite(Dir.north), Dir.south);
      expect(Dir.opposite(Dir.south), Dir.north);
      expect(Dir.opposite(Dir.east), Dir.west);
      expect(Dir.opposite(Dir.west), Dir.east);
    });

    test('deltas point the right way', () {
      expect(Dir.delta(Dir.north), (-1, 0));
      expect(Dir.delta(Dir.south), (1, 0));
      expect(Dir.delta(Dir.east), (0, 1));
      expect(Dir.delta(Dir.west), (0, -1));
    });

    test('a straight pipe is unchanged by a half turn', () {
      // Rotational symmetry matters: a straight pipe has two correct
      // orientations, not one.
      const straight = Dir.north | Dir.south;
      expect(Dir.rotate(Dir.rotate(straight)), straight);
    });
  });

  group('connections', () {
    test('two tiles facing each other are connected', () {
      // Left tile opens east, right tile opens west. Fixtures are square
      // because fromMasks infers the board size from the row count.
      final game = PipesGame.fromMasks([
        [Dir.east, Dir.west],
        [0, 0],
      ]);

      expect(game.areConnected((0, 0), (0, 1)), isTrue);
    });

    test('a tile facing a closed neighbour is not connected', () {
      final game = PipesGame.fromMasks([
        [Dir.east, Dir.east],
        [0, 0],
      ]);

      expect(game.areConnected((0, 0), (0, 1)), isFalse);
    });

    test('non-adjacent tiles are never connected', () {
      final game = PipesGame.fromMasks([
        [Dir.east, Dir.east | Dir.west, Dir.west],
        [0, 0, 0],
        [0, 0, 0],
      ]);

      expect(game.areConnected((0, 0), (0, 2)), isFalse);
    });

    test('isOpen reads the mask', () {
      final game = PipesGame.fromMasks([
        [Dir.north | Dir.east],
      ]);

      expect(game.size, 1);
      expect(game.isOpen((0, 0), Dir.north), isTrue);
      expect(game.isOpen((0, 0), Dir.east), isTrue);
      expect(game.isOpen((0, 0), Dir.south), isFalse);
    });
  });

  group('flow', () {
    test('the source alone is filled on a disconnected board', () {
      final game = PipesGame.fromMasks([
        [Dir.north, Dir.north],
        [Dir.north, Dir.north],
      ]);

      expect(game.filledCells, {(0, 0)});
    });

    test('water flows through joined pipes', () {
      final game = PipesGame.fromMasks([
        [Dir.east, Dir.west | Dir.south],
        [0, Dir.north],
      ]);

      expect(game.filledCells, containsAll([(0, 0), (0, 1), (1, 1)]));
    });

    test('water does not flow through a closed side', () {
      final game = PipesGame.fromMasks([
        [Dir.east, Dir.south],
        [0, Dir.north],
      ]);

      // The right-hand tile does not open west, so nothing reaches it.
      expect(game.filledCells, {(0, 0)});
    });

    test('progress reports the filled fraction', () {
      final game = PipesGame.fromMasks([
        [Dir.east, Dir.west],
        [0, 0],
      ]);

      // Two of four tiles are fed.
      expect(game.progress, 0.5);
    });
  });

  group('solving', () {
    test('a fully joined board is solved', () {
      // A 2x2 ring: every tile opens into exactly its two neighbours.
      final game = PipesGame.fromMasks([
        [Dir.east | Dir.south, Dir.west | Dir.south],
        [Dir.north | Dir.east, Dir.north | Dir.west],
      ]);

      expect(game.isSolved, isTrue);
    });

    test('an unreachable tile leaves it unsolved', () {
      final game = PipesGame.fromMasks([
        [Dir.east, Dir.west],
        [0, 0],
      ]);

      expect(game.isSolved, isFalse);
    });

    test('a pipe pointing off the board is a leak', () {
      // Everything is reachable, but the north pipe leads nowhere.
      final game = PipesGame.fromMasks([
        [Dir.east | Dir.north | Dir.south, Dir.west | Dir.south],
        [Dir.north | Dir.east, Dir.north | Dir.west],
      ]);

      expect(game.filledCells.length, 4);
      expect(
        game.isSolved,
        isFalse,
        reason: 'a pipe with an open end is not a finished network',
      );
    });

    test('a pipe pointing into a closed neighbour is a leak', () {
      final game = PipesGame.fromMasks([
        [Dir.east | Dir.south, Dir.west],
        [0, 0],
      ]);

      expect(game.isSolved, isFalse);
    });
  });

  group('rotating', () {
    test('a rotation turns the tile and counts', () {
      final game = PipesGame.fromMasks([
        [Dir.north, 0],
        [0, 0],
      ]);

      expect(game.rotate((0, 0)), isTrue);
      expect(game.maskAt((0, 0)), Dir.east);
      expect(game.rotations, 1);
    });

    test('four rotations return the tile to its start', () {
      final game = PipesGame.fromMasks([
        [Dir.north | Dir.east, 0],
        [0, 0],
      ]);
      final before = game.maskAt((0, 0));

      for (var i = 0; i < 4; i++) {
        game.rotate((0, 0));
      }

      expect(game.maskAt((0, 0)), before);
      expect(game.rotations, 4, reason: 'undoing still costs turns');
    });

    test('out-of-bounds rotations are refused', () {
      final game = PipesGame.fromMasks([
        [Dir.north, 0],
        [0, 0],
      ]);

      expect(game.rotate((-1, 0)), isFalse);
      expect(game.rotate((0, 99)), isFalse);
      expect(game.rotations, 0);
    });

    test('rotations are refused once solved', () {
      final game = PipesGame.fromMasks([
        [Dir.east | Dir.south, Dir.west | Dir.south],
        [Dir.north | Dir.east, Dir.north | Dir.west],
      ]);

      expect(game.isSolved, isTrue);
      expect(game.rotate((0, 0)), isFalse);
    });
  });

  group('generation', () {
    test('produces a solvable board at every level', () {
      // The generator lays a spanning tree, so every tile belongs to one
      // network and a solution always exists. The original laid a single
      // path and filled the rest with tiles that connected to nothing.
      for (final level in PipesLevel.values) {
        for (var seed = 0; seed < 10; seed++) {
          final game = PipesGame(level: level, random: Random(seed));

          var guard = 0;
          while (game.applyHint() && guard++ < 5000) {}

          expect(
            game.isSolved,
            isTrue,
            reason: '${level.name} seed $seed was not solvable',
          );
        }
      }
    });

    test('never deals a solved board', () {
      for (var seed = 0; seed < 25; seed++) {
        expect(
          PipesGame(random: Random(seed)).isSolved,
          isFalse,
          reason: 'seed $seed started solved',
        );
      }
    });

    test('every tile has at least one open side', () {
      // A spanning tree touches every cell, so no tile is a dead blank.
      for (var seed = 0; seed < 10; seed++) {
        final game = PipesGame(random: Random(seed));

        for (var r = 0; r < game.size; r++) {
          for (var c = 0; c < game.size; c++) {
            expect(
              game.maskAt((r, c)),
              isNot(0),
              reason: 'seed $seed left ($r,$c) blank',
            );
          }
        }
      }
    });

    test('board size follows the level', () {
      for (final level in PipesLevel.values) {
        expect(PipesGame(level: level, random: Random(1)).size, level.size);
      }
    });

    test('starts with no rotations counted', () {
      // Scrambling must not be charged to the player.
      expect(PipesGame(random: Random(1)).rotations, 0);
    });

    test('is deterministic for a given seed', () {
      expect(
        PipesGame(random: Random(12)).tiles,
        PipesGame(random: Random(12)).tiles,
      );
    });

    test('different seeds give different boards', () {
      final boards = <String>{};
      for (var seed = 0; seed < 10; seed++) {
        boards.add(PipesGame(random: Random(seed)).tiles.toString());
      }
      expect(boards.length, greaterThan(5));
    });
  });

  group('hints', () {
    test('points at a misaligned tile', () {
      final game = PipesGame(random: Random(3));
      final cell = game.hint();

      expect(cell, isNotNull);
      expect(game.isAligned(cell!), isFalse);
    });

    test('applying a hint aligns that tile', () {
      final game = PipesGame(random: Random(3));
      final cell = game.hint()!;

      game.applyHint();

      expect(game.isAligned(cell), isTrue);
    });

    test('a hint costs the rotations it performs', () {
      // Otherwise hints would be a free way to keep a low turn count.
      final game = PipesGame(random: Random(3));
      final before = game.rotations;

      game.applyHint();

      expect(game.rotations, greaterThan(before));
    });

    test('returns null once every tile is aligned', () {
      final game = PipesGame(random: Random(3));

      var guard = 0;
      while (game.applyHint() && guard++ < 5000) {}

      expect(game.hint(), isNull);
      expect(game.applyHint(), isFalse);
    });
  });

  group('board invariants', () {
    test('tiles are not modifiable through the public getter', () {
      final game = PipesGame(random: Random(1));
      expect(() => game.tiles[0][0] = 0, throwsUnsupportedError);
    });

    test('the source is the top-left corner', () {
      expect(PipesGame(random: Random(1)).source, (0, 0));
    });

    test('inBounds rejects cells off the board', () {
      final game = PipesGame(random: Random(1));
      expect(game.inBounds((0, 0)), isTrue);
      expect(game.inBounds((-1, 0)), isFalse);
      expect(game.inBounds((0, game.size)), isFalse);
    });
  });
}
