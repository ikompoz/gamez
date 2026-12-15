// Tests for the real Bridges logic in lib/games/game_49_bridges.
//
// The shipped game had three hardcoded puzzles under a comment reading
// "Each puzzle is a valid Hashiwokakero configuration". An exhaustive
// search found **zero** solutions for all three, so the game could not be
// completed at any difficulty, ever. Puzzles are now built from a solution
// outwards and checked by a solver before they are offered.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_49_bridges/logic.dart';

/// The three puzzles the shipped game offered, verbatim.
const _shippedEasy = [
  Island(row: 0, col: 0, required: 2),
  Island(row: 0, col: 3, required: 3),
  Island(row: 0, col: 5, required: 1),
  Island(row: 2, col: 0, required: 3),
  Island(row: 2, col: 3, required: 4),
  Island(row: 2, col: 5, required: 2),
  Island(row: 5, col: 0, required: 1),
  Island(row: 5, col: 3, required: 3),
  Island(row: 5, col: 5, required: 1),
];

const _shippedMedium = [
  Island(row: 0, col: 0, required: 2),
  Island(row: 0, col: 2, required: 3),
  Island(row: 0, col: 5, required: 2),
  Island(row: 2, col: 0, required: 2),
  Island(row: 2, col: 2, required: 4),
  Island(row: 2, col: 5, required: 3),
  Island(row: 2, col: 6, required: 1),
  Island(row: 4, col: 0, required: 1),
  Island(row: 4, col: 2, required: 3),
  Island(row: 4, col: 5, required: 2),
  Island(row: 6, col: 2, required: 2),
  Island(row: 6, col: 5, required: 1),
];

const _shippedHard = [
  Island(row: 0, col: 0, required: 2),
  Island(row: 0, col: 3, required: 3),
  Island(row: 0, col: 6, required: 2),
  Island(row: 2, col: 0, required: 3),
  Island(row: 2, col: 3, required: 6),
  Island(row: 2, col: 6, required: 3),
  Island(row: 4, col: 0, required: 2),
  Island(row: 4, col: 3, required: 5),
  Island(row: 4, col: 6, required: 2),
  Island(row: 6, col: 0, required: 1),
  Island(row: 6, col: 3, required: 4),
  Island(row: 6, col: 6, required: 1),
  Island(row: 7, col: 1, required: 2),
  Island(row: 7, col: 5, required: 2),
];

/// Four islands in a square, each needing two — a ring.
BridgesGame square() => BridgesGame.fromIslands(const [
  Island(row: 0, col: 0, required: 2),
  Island(row: 0, col: 3, required: 2),
  Island(row: 3, col: 3, required: 2),
  Island(row: 3, col: 0, required: 2),
]);

/// A row of three: 1 — 2 — 1.
BridgesGame line() => BridgesGame.fromIslands(const [
  Island(row: 0, col: 0, required: 1),
  Island(row: 0, col: 2, required: 2),
  Island(row: 0, col: 4, required: 1),
]);

void main() {
  group('the shipped puzzles', () {
    test('none of the three could be solved', () {
      // Not a regression test — a record of why they were replaced. Each
      // shipped as "a valid Hashiwokakero configuration".
      for (final entry in {
        'Easy': _shippedEasy,
        'Medium': _shippedMedium,
        'Hard': _shippedHard,
      }.entries) {
        final game = BridgesGame.fromIslands(entry.value);
        expect(
          game.isSolvable,
          isFalse,
          reason: '${entry.key} was claimed to be valid',
        );
      }
    });
  });

  group('geometry', () {
    test('islands facing each other can be bridged', () {
      final game = line();

      expect(game.spans, contains(Span(0, 1)));
      expect(game.spans, contains(Span(1, 2)));
    });

    test('an island in between blocks the line', () {
      final game = line();

      expect(
        game.spans,
        isNot(contains(Span(0, 2))),
        reason: 'the middle island is in the way',
      );
    });

    test('islands on neither a row nor a column cannot be joined', () {
      final game = BridgesGame.fromIslands(const [
        Island(row: 0, col: 0, required: 1),
        Island(row: 2, col: 3, required: 1),
      ]);

      expect(game.spans, isEmpty);
    });

    test('a square offers its four sides but not its diagonals', () {
      final game = square();

      expect(game.spans.length, 4);
      expect(game.spans, contains(Span(0, 1)));
      expect(game.spans, contains(Span(0, 3)));
      expect(game.spans, isNot(contains(Span(0, 2))));
    });

    test('islandAt finds an island by position', () {
      final game = line();

      expect(game.islandAt(0, 0), 0);
      expect(game.islandAt(0, 2), 1);
      expect(game.islandAt(1, 1), isNull);
    });

    test('a span reports its ends', () {
      final span = Span(3, 1);

      expect(span.a, 1, reason: 'the lower index comes first');
      expect(span.b, 3);
      expect(span.touches(1), isTrue);
      expect(span.touches(2), isFalse);
      expect(span.other(1), 3);
      expect(span.other(3), 1);
    });

    test('spans compare by value regardless of order', () {
      expect(Span(1, 2), Span(2, 1));
      expect({Span(1, 2), Span(2, 1)}.length, 1);
    });
  });

  group('building bridges', () {
    test('a bridge can be added between facing islands', () {
      final game = square();

      expect(game.cycleBridge(0, 1), isTrue);
      expect(game.bridgesOn(Span(0, 1)), 1);
      expect(game.degreeOf(0), 1);
      expect(game.degreeOf(1), 1);
    });

    test('tapping again makes it a double bridge', () {
      final game = square();

      game.cycleBridge(0, 1);
      game.cycleBridge(0, 1);

      expect(game.bridgesOn(Span(0, 1)), 2);
      expect(game.degreeOf(0), 2);
    });

    test('a third tap removes it', () {
      final game = square();

      game.cycleBridge(0, 1);
      game.cycleBridge(0, 1);
      game.cycleBridge(0, 1);

      expect(game.bridgesOn(Span(0, 1)), 0);
      expect(game.degreeOf(0), 0);
    });

    test('no more than two bridges join one pair', () {
      final game = BridgesGame.fromIslands(const [
        Island(row: 0, col: 0, required: 4),
        Island(row: 0, col: 3, required: 4),
      ]);

      game.cycleBridge(0, 1);
      game.cycleBridge(0, 1);

      expect(game.canAddBridge(0, 1), isFalse);
      expect(game.bridgesOn(Span(0, 1)), 2);
    });

    test('an island cannot take more bridges than it asked for', () {
      final game = line();

      // The outer islands need one each.
      game.cycleBridge(0, 1);
      expect(game.canAddBridge(0, 1), isFalse);

      game.cycleBridge(0, 1);
      expect(
        game.bridgesOn(Span(0, 1)),
        0,
        reason: 'a blocked span clears rather than going dead',
      );
    });

    test('islands that do not face each other cannot be joined', () {
      final game = square();

      expect(game.cycleBridge(0, 2), isFalse);
      expect(game.canAddBridge(0, 2), isFalse);
    });

    test('an island cannot bridge to itself', () {
      final game = square();

      expect(game.cycleBridge(1, 1), isFalse);
      expect(game.canAddBridge(1, 1), isFalse);
    });

    test('no island ever ends up overloaded', () {
      // The build rules should make this unreachable however the player
      // taps.
      final game = BridgesGame(difficulty: Difficulty.easy, random: Random(1));
      var state = 7;

      for (var step = 0; step < 400; step++) {
        state = (state * 1103515245 + 12345) & 0x7fffffff;
        final span = game.spans[state % game.spans.length];
        game.cycleBridge(span.a, span.b);

        for (var i = 0; i < game.islands.length; i++) {
          expect(
            game.isOverloaded(i),
            isFalse,
            reason: 'island $i went over at step $step',
          );
        }
      }
    });

    test('clearSpan removes both bridges at once', () {
      final game = square();
      game.cycleBridge(0, 1);
      game.cycleBridge(0, 1);

      expect(game.clearSpan(0, 1), isTrue);
      expect(game.bridgesOn(Span(0, 1)), 0);
      expect(game.clearSpan(0, 1), isFalse, reason: 'nothing left to clear');
    });

    test('reset takes every bridge back off', () {
      final game = square();
      game.cycleBridge(0, 1);
      game.cycleBridge(1, 2);
      expect(game.moves, 2);

      game.reset();

      expect(game.builtBridges, isEmpty);
      expect(game.moves, 0);
      expect(game.selected, isNull);
    });
  });

  group('crossing', () {
    test('a bridge cannot cut across another', () {
      // A horizontal pair and a vertical pair that intersect.
      final game = BridgesGame.fromIslands(const [
        Island(row: 2, col: 0, required: 1),
        Island(row: 2, col: 4, required: 1),
        Island(row: 0, col: 2, required: 1),
        Island(row: 4, col: 2, required: 1),
      ]);

      expect(game.cycleBridge(0, 1), isTrue);
      expect(game.wouldCross(Span(2, 3)), isTrue);
      expect(game.canAddBridge(2, 3), isFalse);
    });

    test('the crossing clears once the first bridge is removed', () {
      final game = BridgesGame.fromIslands(const [
        Island(row: 2, col: 0, required: 1),
        Island(row: 2, col: 4, required: 1),
        Island(row: 0, col: 2, required: 1),
        Island(row: 4, col: 2, required: 1),
      ]);

      game.cycleBridge(0, 1);
      expect(game.canAddBridge(2, 3), isFalse);

      game.clearSpan(0, 1);

      expect(game.canAddBridge(2, 3), isTrue);
    });

    test('a second bridge alongside the first is not a new crossing', () {
      // It runs the same line, so nothing it did not already cross.
      final game = BridgesGame.fromIslands(const [
        Island(row: 0, col: 0, required: 2),
        Island(row: 0, col: 3, required: 2),
      ]);

      game.cycleBridge(0, 1);

      expect(game.wouldCross(Span(0, 1)), isFalse);
      expect(game.canAddBridge(0, 1), isTrue);
    });

    test('parallel bridges never cross', () {
      final game = BridgesGame.fromIslands(const [
        Island(row: 0, col: 0, required: 1),
        Island(row: 0, col: 3, required: 1),
        Island(row: 2, col: 0, required: 1),
        Island(row: 2, col: 3, required: 1),
      ]);

      game.cycleBridge(0, 1);

      expect(game.wouldCross(Span(2, 3)), isFalse);
    });
  });

  group('selection', () {
    test('tapping one island holds it', () {
      final game = square();

      expect(game.tapIsland(0), isTrue);
      expect(game.selected, 0);
    });

    test('tapping the held island lets go', () {
      final game = square();

      game.tapIsland(0);
      game.tapIsland(0);

      expect(game.selected, isNull);
    });

    test('tapping a second island builds a bridge', () {
      final game = square();

      game.tapIsland(0);
      game.tapIsland(1);

      expect(game.bridgesOn(Span(0, 1)), 1);
      expect(game.selected, isNull);
    });

    test('an impossible pair lets go without building', () {
      final game = square();

      game.tapIsland(0);
      game.tapIsland(2);

      expect(game.selected, isNull);
      expect(game.builtBridges, isEmpty);
    });

    test('an island outside the puzzle is ignored', () {
      final game = square();

      expect(game.tapIsland(-1), isFalse);
      expect(game.tapIsland(99), isFalse);
      expect(game.selected, isNull);
    });
  });

  group('winning', () {
    test('a satisfied and connected board is solved', () {
      final game = line();

      game.cycleBridge(0, 1);
      game.cycleBridge(1, 2);

      expect(game.isSatisfied(0), isTrue);
      expect(game.isSatisfied(1), isTrue);
      expect(game.isConnected, isTrue);
      expect(game.isSolved, isTrue);
      expect(game.unsatisfiedCount, 0);
    });

    test('every island satisfied but split in two is not solved', () {
      // The rule the connectivity check exists for: numbers alone are not
      // enough.
      final game = BridgesGame.fromIslands(const [
        Island(row: 0, col: 0, required: 1),
        Island(row: 0, col: 2, required: 1),
        Island(row: 3, col: 0, required: 1),
        Island(row: 3, col: 2, required: 1),
      ]);

      game.cycleBridge(0, 1);
      game.cycleBridge(2, 3);

      for (var i = 0; i < 4; i++) {
        expect(game.isSatisfied(i), isTrue, reason: 'island $i');
      }
      expect(game.isConnected, isFalse);
      expect(game.isSolved, isFalse);
    });

    test('a connected board with an unsatisfied island is not solved', () {
      final game = square();

      game.cycleBridge(0, 1);
      game.cycleBridge(1, 2);
      game.cycleBridge(2, 3);

      expect(game.isConnected, isTrue);
      expect(game.isSolved, isFalse);
      expect(game.unsatisfiedCount, 2);
    });

    test('an empty board is not solved', () {
      final game = square();

      expect(game.isSolved, isFalse);
      expect(game.unsatisfiedCount, 4);
    });

    test('the ring solves the square', () {
      final game = square();

      game.cycleBridge(0, 1);
      game.cycleBridge(1, 2);
      game.cycleBridge(2, 3);
      game.cycleBridge(0, 3);

      expect(game.isSolved, isTrue);
    });

    test('moves counts each change', () {
      final game = square();

      game.cycleBridge(0, 1);
      game.cycleBridge(0, 1);
      game.cycleBridge(0, 1);

      expect(game.moves, 3);
    });
  });

  group('solving', () {
    test('counts the one solution of a line', () {
      expect(line().countSolutions(), 1);
      expect(line().hasUniqueSolution, isTrue);
      expect(line().isSolvable, isTrue);
    });

    test('reports zero for an impossible puzzle', () {
      // An island wanting three has only one neighbour, which can carry
      // at most two.
      final game = BridgesGame.fromIslands(const [
        Island(row: 0, col: 0, required: 3),
        Island(row: 0, col: 3, required: 1),
      ]);

      expect(game.countSolutions(), 0);
      expect(game.isSolvable, isFalse);
    });

    test('an odd total of bridge ends is always impossible', () {
      // Every bridge adds two ends, so an odd sum cannot be reached.
      final game = BridgesGame.fromIslands(const [
        Island(row: 0, col: 0, required: 1),
        Island(row: 0, col: 3, required: 1),
        Island(row: 3, col: 0, required: 1),
      ]);

      expect(game.isSolvable, isFalse);
    });

    test('the search stops at the requested limit', () {
      final game = BridgesGame(difficulty: Difficulty.easy, random: Random(2));

      expect(game.countSolutions(limit: 1), 1);
    });

    test('solve returns bridges that actually win the puzzle', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 8; seed++) {
          final game = BridgesGame(
            difficulty: difficulty,
            random: Random(seed),
          );
          final solution = game.solve();

          expect(
            solution,
            isNotNull,
            reason: '${difficulty.name} seed $seed had no solution',
          );

          for (final entry in solution!.entries) {
            for (var i = 0; i < entry.value; i++) {
              expect(
                game.cycleBridge(entry.key.a, entry.key.b),
                isTrue,
                reason:
                    '${difficulty.name} seed $seed refused '
                    '${entry.key}',
              );
            }
          }

          expect(
            game.isSolved,
            isTrue,
            reason: '${difficulty.name} seed $seed did not finish',
          );
        }
      }
    });

    test('solve returns null for an impossible puzzle', () {
      final game = BridgesGame.fromIslands(const [
        Island(row: 0, col: 0, required: 3),
        Island(row: 0, col: 3, required: 1),
      ]);

      expect(game.solve(), isNull);
    });

    test('a starved budget reports exhaustion rather than a wrong count', () {
      // An unbounded exhaustive count has no useful worst case: while
      // generating, one hard layout in five took 35 seconds. Running out
      // must be distinguishable from finding nothing.
      final game = BridgesGame(difficulty: Difficulty.hard, random: Random(3));

      expect(game.countSolutions(maxSteps: 1), BridgesGame.exhausted);
      expect(
        BridgesGame.exhausted,
        isNot(0),
        reason: 'exhausted must not look like "no solutions"',
      );
    });
  });

  group('generating', () {
    test('every generated puzzle can be solved', () {
      // The failure this game shipped with: all three of its puzzles had
      // no solution at all.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 12; seed++) {
          final game = BridgesGame(
            difficulty: difficulty,
            random: Random(seed),
          );

          expect(
            game.isSolvable,
            isTrue,
            reason: '${difficulty.name} seed $seed has no solution',
          );
        }
      }
    });

    test('every generated puzzle has exactly one solution', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 12; seed++) {
          final game = BridgesGame(
            difficulty: difficulty,
            random: Random(seed),
          );

          expect(
            game.hasUniqueSolution,
            isTrue,
            reason: '${difficulty.name} seed $seed is ambiguous',
          );
        }
      }
    });

    test('no island asks for nothing', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 10; seed++) {
          final game = BridgesGame(
            difficulty: difficulty,
            random: Random(seed),
          );

          for (final island in game.islands) {
            expect(
              island.required,
              greaterThan(0),
              reason: '${difficulty.name} seed $seed: $island',
            );
          }
        }
      }
    });

    test('no island asks for more than its neighbours can give', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 10; seed++) {
          final game = BridgesGame(
            difficulty: difficulty,
            random: Random(seed),
          );

          for (var i = 0; i < game.islands.length; i++) {
            final reachable =
                game.spans.where((s) => s.touches(i)).length *
                BridgesGame.maxBridgesPerSpan;
            expect(
              game.islands[i].required,
              lessThanOrEqualTo(reachable),
              reason: '${difficulty.name} seed $seed island $i',
            );
          }
        }
      }
    });

    test('islands never sit next to each other', () {
      // Two adjacent islands leave no room to draw a bridge between them.
      for (var seed = 0; seed < 10; seed++) {
        final game = BridgesGame(
          difficulty: Difficulty.medium,
          random: Random(seed),
        );

        for (final island in game.islands) {
          for (final (dRow, dCol) in const [(0, 1), (1, 0)]) {
            expect(
              game.islandAt(island.row + dRow, island.col + dCol),
              isNull,
              reason: 'seed $seed: $island has a neighbour touching it',
            );
          }
        }
      }
    });

    test('islands stay inside the grid', () {
      for (final difficulty in Difficulty.values) {
        final game = BridgesGame(difficulty: difficulty, random: Random(4));

        for (final island in game.islands) {
          expect(island.row, inInclusiveRange(0, game.gridSize - 1));
          expect(island.col, inInclusiveRange(0, game.gridSize - 1));
        }
      }
    });

    test('harder settings give bigger puzzles', () {
      int averageIslands(Difficulty difficulty) {
        var total = 0;
        for (var seed = 0; seed < 10; seed++) {
          total += BridgesGame(
            difficulty: difficulty,
            random: Random(seed),
          ).islands.length;
        }
        return total ~/ 10;
      }

      final easy = averageIslands(Difficulty.easy);
      final medium = averageIslands(Difficulty.medium);
      final hard = averageIslands(Difficulty.hard);

      expect(medium, greaterThan(easy));
      expect(hard, greaterThan(medium));
    });

    test('generating is quick enough for a button press', () {
      // Before the search budget, one hard puzzle in five took 35 seconds.
      final stopwatch = Stopwatch()..start();
      for (var seed = 0; seed < 10; seed++) {
        BridgesGame(difficulty: Difficulty.hard, random: Random(seed));
      }
      stopwatch.stop();

      expect(
        stopwatch.elapsedMilliseconds,
        lessThan(4000),
        reason: '10 hard puzzles should not take four seconds',
      );
    });

    test('a new game replaces the puzzle', () {
      final game = BridgesGame(
        difficulty: Difficulty.medium,
        random: Random(5),
      );
      final before = game.islands;
      game.cycleBridge(game.spans.first.a, game.spans.first.b);

      game.newGame();

      expect(game.builtBridges, isEmpty);
      expect(game.moves, 0);
      expect(game.islands, isNot(equals(before)));
    });

    test('changing difficulty generates at the new size', () {
      final game = BridgesGame(difficulty: Difficulty.easy, random: Random(6));

      game.setDifficulty(Difficulty.hard);

      expect(game.difficulty, Difficulty.hard);
      expect(game.gridSize, Difficulty.hard.gridSize);
      expect(game.isSolvable, isTrue);
    });

    test('each difficulty has a usable size', () {
      for (final difficulty in Difficulty.values) {
        expect(difficulty.gridSize, greaterThan(4));
        expect(difficulty.islandCount, greaterThan(3));
      }
    });
  });

  group('views are read-only', () {
    test('the island list cannot be edited', () {
      final game = square();

      expect(
        () => game.islands.add(const Island(row: 9, col: 9, required: 1)),
        throwsUnsupportedError,
      );
    });

    test('the bridge map cannot be edited', () {
      final game = square();

      expect(() => game.builtBridges[Span(0, 1)] = 9, throwsUnsupportedError);
    });
  });
}
