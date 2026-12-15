// Logic tests for Logic Jigsaw.
//
// The shipped game left placement out of the puzzle: every piece began in
// its correct square and only needed turning — over 2000 deals, 27.5% of
// pieces were already right at the start — though the brief is to rotate
// *and place*. Nor did it have flat border edges, so nothing told a corner
// from a middle piece. These tests drive the real engine.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_79_logic_jigsaw/logic.dart';

/// A solved 2×2: flat outside, shaped edges where pieces meet.
List<Edges> _solved2() => [
  [kFlat, 0, 1, kFlat],
  [kFlat, kFlat, 2, 0],
  [1, 3, kFlat, kFlat],
  [2, kFlat, kFlat, 3],
];

/// The same pieces with the first and last swapped: not solved.
List<Edges> _unsolved2() {
  final p = _solved2();
  return [p[3], p[1], p[2], p[0]];
}

void main() {
  group('turning', () {
    test('a quarter turn moves west to north', () {
      expect(turned([0, 1, 2, 3], 1), [3, 0, 1, 2]);
      expect(turned([0, 1, 2, 3], 4), [0, 1, 2, 3]);
    });
  });

  group('judging', () {
    test('a matching square with a flat outside is solved', () {
      final game = JigsawGame.fromPieces(2, _solved2());

      expect(game.mismatches, isEmpty);
      expect(game.roughBorder, isEmpty);
      expect(game.isSolved, isTrue);
    });

    test('a mismatched edge is reported where it is', () {
      final pieces = _solved2()..[1] = [kFlat, kFlat, 2, 3];
      final game = JigsawGame.fromPieces(2, pieces);

      expect(game.mismatches, {(0, 0, 1)});
      expect(game.isSolved, isFalse);
    });

    test('a shaped edge on the border is reported', () {
      final pieces = _solved2()..[0] = turned(_solved2()[0], 1);
      final game = JigsawGame.fromPieces(2, pieces);

      expect(game.roughBorder, isNotEmpty);
      expect(game.isSolved, isFalse);
    });

    test('matching alone is not enough: the outside must be flat', () {
      // One piece has no neighbours to mismatch, so only the border rule
      // can say it is wrong.
      final game = JigsawGame.fromPieces(1, [
        [0, 1, 2, 3],
      ]);

      expect(game.mismatches, isEmpty);
      expect(game.isSolved, isFalse);
      expect(
        JigsawGame.fromPieces(1, [
          [kFlat, kFlat, kFlat, kFlat],
        ]).isSolved,
        isTrue,
      );
    });

    test('the whole square turned a quarter also wins', () {
      // Judged by the rules: any arrangement that matches is a solution.
      final pieces = _solved2();
      // Turn the square clockwise: each piece moves round and turns once.
      final turnedPieces = [
        turned(pieces[2], 1),
        turned(pieces[0], 1),
        turned(pieces[3], 1),
        turned(pieces[1], 1),
      ];
      expect(JigsawGame.fromPieces(2, turnedPieces).isSolved, isTrue);
    });
  });

  group('moving', () {
    test('a tap turns a piece and counts a move', () {
      final game = JigsawGame.fromPieces(2, _unsolved2());
      final before = game.edgesAt(0, 1);
      game.rotate(0, 1);

      expect(game.edgesAt(0, 1), turned(before, 1));
      expect(game.moves, 1);
    });

    test('a swap moves two pieces, each keeping its turn', () {
      final game = JigsawGame.fromPieces(2, _unsolved2());
      game.rotate(0, 0);
      final a = game.at(0, 0);
      final b = game.at(1, 1);

      expect(game.swap((0, 0), (1, 1)), isTrue);
      expect(game.at(0, 0), b);
      expect(game.at(1, 1), a);
      expect(game.swap((0, 1), (0, 1)), isFalse);
    });

    test('swapping the right pieces back solves it', () {
      final game = JigsawGame.fromPieces(2, _unsolved2());

      expect(game.isSolved, isFalse);
      game.swap((0, 0), (1, 1));
      expect(game.isSolved, isTrue);
    });

    test('nothing moves once solved', () {
      final game = JigsawGame.fromPieces(2, _solved2());

      expect(game.rotate(0, 0), isFalse);
      expect(game.swap((0, 0), (1, 1)), isFalse);
    });
  });

  group('dealing', () {
    test('each size deals its square of pieces', () {
      for (final d in Difficulty.values) {
        final game = JigsawGame(difficulty: d, random: Random(1));
        expect(game.size, d.size);
        expect(game.pieces.length, d.size * d.size);
      }
    });

    test('the deal can be solved, and does not start solved', () {
      for (final d in Difficulty.values) {
        for (var seed = 0; seed < 10; seed++) {
          final game = JigsawGame(difficulty: d, random: Random(seed));
          expect(game.solutionIsValid, isTrue, reason: '$d $seed');
          expect(game.isSolved, isFalse, reason: '$d $seed');
        }
      }
    });

    test('pieces really are moved, not only turned', () {
      // The shipped deal left every piece in its own square.
      var moved = 0;
      for (var seed = 0; seed < 20; seed++) {
        final game = JigsawGame(random: Random(seed));
        for (var r = 0; r < 4; r++) {
          for (var c = 0; c < 4; c++) {
            if (game.at(r, c).$1 != r * 4 + c) moved++;
          }
        }
      }
      expect(moved / (20 * 16), greaterThan(0.8));
    });

    test('corners have two flat edges, sides one, the middle none', () {
      final game = JigsawGame(random: Random(3));
      final flats = [
        for (final p in game.pieces) p.where((e) => e == kFlat).length,
      ]..sort();
      expect(flats.where((f) => f == 2).length, 4);
      expect(flats.where((f) => f == 1).length, 8);
      expect(flats.where((f) => f == 0).length, 4);
    });

    test('every piece is used exactly once', () {
      final game = JigsawGame(random: Random(4));
      final used = {
        for (var r = 0; r < 4; r++)
          for (var c = 0; c < 4; c++) game.at(r, c).$1,
      };
      expect(used.length, 16);
    });
  });

  group('hints and restarting', () {
    test('hints place pieces one at a time until solved', () {
      for (final d in Difficulty.values) {
        final game = JigsawGame(difficulty: d, random: Random(5));
        var hints = 0;
        while (!game.isSolved && hints < d.size * d.size) {
          expect(game.hint(), isNotNull);
          hints++;
        }
        expect(game.isSolved, isTrue, reason: '$d');
        expect(game.hint(), isNull);
      }
    });

    test('restart returns to the deal', () {
      final game = JigsawGame(random: Random(6));
      final start = [
        for (var r = 0; r < 4; r++)
          for (var c = 0; c < 4; c++) game.at(r, c),
      ];
      game.rotate(0, 0);
      game.swap((1, 1), (2, 2));
      game.restart();

      expect([
        for (var r = 0; r < 4; r++)
          for (var c = 0; c < 4; c++) game.at(r, c),
      ], start);
      expect(game.moves, 0);
    });

    test('a fixture must have one piece per square', () {
      expect(
        () => JigsawGame.fromPieces(2, [
          [0, 0, 0, 0],
        ]),
        throwsArgumentError,
      );
    });
  });
}
