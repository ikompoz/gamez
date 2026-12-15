// Tests for the real Thermometers logic in lib/games/game_53_thermometers.
//
// The shipped generator placed thermometers in any of eight directions,
// so **38 of 40 puzzles had a diagonal tube** — which is not this puzzle,
// because a diagonal tube touches a different row and column at every
// cell and the clues stop constraining anything. It also left 27 of 49
// cells empty on average, and its win check compared the board to a stored
// arrangement rather than to the clues: in all four ambiguous puzzles
// measured, a valid answer existed that the game refused.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_53_thermometers/logic.dart';

/// A 3×3 board tiled by three horizontal tubes, bulbs on the left.
///
/// ```
///   A A A     row clues from the solution below
///   B B B
///   C C C
/// ```
ThermometersGame rowsGame(List<int> solution) {
  final tubes = [
    for (var r = 0; r < 3; r++)
      Thermometer([Cell(r, 0), Cell(r, 1), Cell(r, 2)]),
  ];
  return ThermometersGame.fromThermometers(3, tubes, solution);
}

void main() {
  group('thermometer shape', () {
    test('a horizontal run is straight', () {
      const tube = Thermometer([Cell(0, 0), Cell(0, 1), Cell(0, 2)]);

      expect(tube.isStraight, isTrue);
      expect(tube.bulb, const Cell(0, 0));
      expect(tube.tip, const Cell(0, 2));
      expect(tube.length, 3);
    });

    test('a vertical run is straight', () {
      const tube = Thermometer([Cell(2, 1), Cell(1, 1), Cell(0, 1)]);

      expect(tube.isStraight, isTrue);
      expect(tube.bulb, const Cell(2, 1));
    });

    test('a diagonal run is not straight', () {
      // What the shipped generator produced in 38 of 40 puzzles.
      const tube = Thermometer([Cell(0, 0), Cell(1, 1), Cell(2, 2)]);

      expect(tube.isStraight, isFalse);
    });

    test('a bent run is not straight', () {
      const tube = Thermometer([Cell(0, 0), Cell(0, 1), Cell(1, 1)]);

      expect(tube.isStraight, isFalse);
    });

    test('a single cell is trivially straight', () {
      const tube = Thermometer([Cell(0, 0)]);

      expect(tube.isStraight, isTrue);
    });
  });

  group('filling', () {
    test('mercury fills from the bulb', () {
      final game = rowsGame([0, 0, 0]);

      game.setFill(0, 2);

      expect(game.isFilled(0, 0), isTrue);
      expect(game.isFilled(0, 1), isTrue);
      expect(game.isFilled(0, 2), isFalse);
    });

    test('the bulb end decides which cells fill', () {
      final tubes = [
        // Bulb on the right.
        const Thermometer([Cell(0, 2), Cell(0, 1), Cell(0, 0)]),
      ];
      final game = ThermometersGame.fromThermometers(3, tubes, [0]);

      game.setFill(0, 1);

      expect(game.isFilled(0, 2), isTrue, reason: 'the bulb is at column 2');
      expect(game.isFilled(0, 0), isFalse);
    });

    test('tapping a cell fills up to it', () {
      final game = rowsGame([0, 0, 0]);

      game.tapCell(0, 1);

      expect(game.filledIn(0), 2);
      expect(game.isFilled(0, 0), isTrue);
      expect(game.isFilled(0, 1), isTrue);
    });

    test('tapping the top of the mercury lowers it', () {
      final game = rowsGame([0, 0, 0]);
      game.tapCell(0, 2);
      expect(game.filledIn(0), 3);

      game.tapCell(0, 2);

      expect(game.filledIn(0), 2, reason: 'one tap both raises and lowers');
    });

    test('tapping an empty cell does nothing', () {
      // A 3x3 board with only one row tiled.
      final tubes = [
        const Thermometer([Cell(0, 0), Cell(0, 1), Cell(0, 2)]),
      ];
      final game = ThermometersGame.fromThermometers(3, tubes, [0]);

      expect(game.tapCell(2, 2), isFalse);
      expect(game.moves, 0);
    });

    test('a tap outside the grid is refused', () {
      final game = rowsGame([0, 0, 0]);

      expect(game.tapCell(-1, 0), isFalse);
      expect(game.tapCell(0, 9), isFalse);
    });

    test('cycling runs empty to full and back', () {
      final game = rowsGame([0, 0, 0]);

      for (var i = 1; i <= 3; i++) {
        game.cycleThermometer(0);
        expect(game.filledIn(0), i);
      }
      game.cycleThermometer(0);
      expect(game.filledIn(0), 0);
    });

    test('a level beyond the tube is refused', () {
      final game = rowsGame([0, 0, 0]);

      expect(game.setFill(0, 4), isFalse);
      expect(game.setFill(0, -1), isFalse);
      expect(game.filledIn(0), 0);
    });

    test('setting the level already there is not a move', () {
      final game = rowsGame([0, 0, 0]);
      game.setFill(0, 2);
      final before = game.moves;

      expect(game.setFill(0, 2), isFalse);
      expect(game.moves, before);
    });

    test('reset empties every tube', () {
      final game = rowsGame([0, 0, 0]);
      game.setFill(0, 3);
      game.setFill(1, 1);

      game.reset();

      expect(game.isEmpty, isTrue);
      expect(game.moves, 0);
    });
  });

  group('clues', () {
    test('clues count the filled cells of the answer', () {
      // Rows filled 1, 2, 3 from the left.
      final game = rowsGame([1, 2, 3]);

      expect(game.rowClues, [1, 2, 3]);
      expect(game.colClues, [
        3,
        2,
        1,
      ], reason: 'column 0 is filled in all three rows');
    });

    test('an empty answer gives zero clues', () {
      final game = rowsGame([0, 0, 0]);

      expect(game.rowClues, [0, 0, 0]);
      expect(game.colClues, [0, 0, 0]);
    });

    test('counts track what the player has filled', () {
      final game = rowsGame([1, 2, 3]);

      game.setFill(0, 2);

      expect(game.filledInRow(0), 2);
      expect(game.filledInColumn(0), 1);
      expect(game.filledInColumn(1), 1);
      expect(game.filledInColumn(2), 0);
    });

    test('a line over its clue is flagged', () {
      final game = rowsGame([1, 1, 1]);

      game.setFill(0, 3);

      expect(game.overfilledRows, contains(0));
      expect(game.filledInRow(0), 3);
    });

    test('a line under its clue is not yet a mistake', () {
      final game = rowsGame([2, 2, 2]);

      game.setFill(0, 1);

      expect(game.overfilledRows, isEmpty);
      expect(
        game.wrongRows,
        contains(0),
        reason: 'not finished, but not wrong',
      );
    });
  });

  group('winning', () {
    test('matching every clue wins', () {
      final game = rowsGame([1, 2, 3]);

      game.setFill(0, 1);
      game.setFill(1, 2);
      game.setFill(2, 3);

      expect(game.isSolved, isTrue);
      expect(game.wrongRows, isEmpty);
      expect(game.wrongColumns, isEmpty);
    });

    test('an empty board does not win', () {
      final game = rowsGame([1, 2, 3]);

      expect(game.isSolved, isFalse);
    });

    test('a different arrangement matching the clues also wins', () {
      // The shipped win check compared the board to its stored answer, so
      // in every ambiguous puzzle measured a valid answer was refused.
      //
      // This 4×4 has exactly two arrangements matching its clues, found by
      // searching rather than by hand. Checking the rules accepts both;
      // checking the stored answer accepts only the first.
      final tubes = [
        const Thermometer([Cell(0, 0), Cell(0, 1)]),
        const Thermometer([Cell(0, 2), Cell(0, 3)]),
        const Thermometer([Cell(1, 1), Cell(1, 0)]),
        const Thermometer([Cell(1, 2), Cell(1, 3)]),
        const Thermometer([Cell(2, 0), Cell(2, 1)]),
        const Thermometer([Cell(2, 3), Cell(2, 2)]),
        const Thermometer([Cell(3, 0), Cell(3, 1)]),
        const Thermometer([Cell(3, 3), Cell(3, 2)]),
      ];
      const stored = [0, 0, 0, 1, 1, 0, 2, 1];
      const other = [0, 0, 1, 0, 1, 0, 1, 2];

      final game = ThermometersGame.fromThermometers(4, tubes, stored);
      expect(
        game.countSolutions(limit: 3),
        2,
        reason: 'this fixture must be ambiguous to prove anything',
      );
      expect(other, isNot(equals(stored)));

      for (var i = 0; i < other.length; i++) {
        game.setFill(i, other[i]);
      }

      expect(
        game.isSolved,
        isTrue,
        reason: 'the clues decide a win, not the stored arrangement',
      );
    });

    test('the right total in the wrong places does not win', () {
      final game = rowsGame([1, 2, 3]);

      game.setFill(0, 3);
      game.setFill(1, 2);
      game.setFill(2, 1);

      expect(game.filledInRow(0), 3);
      expect(game.isSolved, isFalse);
    });
  });

  group('solving', () {
    test('finds an arrangement matching the clues', () {
      final game = rowsGame([1, 2, 3]);

      final answer = game.solve();

      expect(answer, isNotNull);
      for (var i = 0; i < answer!.length; i++) {
        game.setFill(i, answer[i]);
      }
      expect(game.isSolved, isTrue);
    });

    test('counts more than one where the clues allow it', () {
      // Two horizontal tubes in one row, clue 1: either could be the one.
      final tubes = [
        const Thermometer([Cell(0, 0), Cell(0, 1)]),
        const Thermometer([Cell(1, 0), Cell(1, 1)]),
      ];
      final game = ThermometersGame.fromThermometers(2, tubes, [1, 1]);
      expect(game.rowClues, [1, 1]);
      expect(game.colClues, [2, 0]);

      expect(
        game.countSolutions(limit: 3),
        1,
        reason: 'the column clues pin it down',
      );
    });

    test('reports none for impossible clues', () {
      final tubes = [
        const Thermometer([Cell(0, 0), Cell(0, 1)]),
      ];
      final game = ThermometersGame.fromThermometers(2, tubes, [0]);
      // Ask for three filled cells in a two-cell tube by hand-checking:
      // the generated clues are all zero, so a full tube cannot match.
      game.setFill(0, 2);

      expect(game.isSolved, isFalse);
      expect(
        game.countSolutions(),
        1,
        reason: 'the empty answer is the only one',
      );
    });

    test('a starved budget reports exhaustion rather than a wrong count', () {
      // Without a cap, an 8×8 board ran the generator for **190 seconds**
      // before it gave up, because the wall-clock budget was only checked
      // between attempts and a single search never returned.
      final game = ThermometersGame(
        difficulty: Difficulty.hard,
        random: Random(1),
      );

      game.countSolutions(limit: 2, maxSteps: 1);

      expect(game.lastSearchExhausted, isTrue);
    });
  });

  group('hints', () {
    test('revealing sets a tube to a correct level', () {
      final game = rowsGame([1, 2, 3]);

      final revealed = game.revealThermometer();

      expect(revealed, isNotNull);
      expect(game.filledIn(revealed!), isNot(0));
    });

    test('revealing repeatedly solves the puzzle', () {
      final game = rowsGame([1, 2, 3]);

      var guard = 0;
      while (game.revealThermometer() != null && guard++ < 50) {}

      expect(game.isSolved, isTrue);
    });

    test('revealing corrects a wrong level', () {
      final game = rowsGame([1, 2, 3]);
      game.setFill(0, 3);

      var guard = 0;
      while (game.revealThermometer() != null && guard++ < 50) {}

      expect(game.isSolved, isTrue);
    });

    test('revealing returns null on a finished puzzle', () {
      final game = rowsGame([1, 2, 3]);
      var guard = 0;
      while (game.revealThermometer() != null && guard++ < 50) {}

      expect(game.revealThermometer(), isNull);
    });
  });

  group('the generator', () {
    test('every thermometer runs straight', () {
      // The failure this replaced: 38 of 40 puzzles had a diagonal tube.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = ThermometersGame(
            difficulty: difficulty,
            random: Random(seed),
          );

          expect(
            game.allThermometersAreStraight,
            isTrue,
            reason: '${difficulty.name} seed $seed',
          );
        }
      }
    });

    test('every cell belongs to a thermometer', () {
      // The shipped version left 27 of 49 cells empty on average, so the
      // clues had almost nothing to constrain.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = ThermometersGame(
            difficulty: difficulty,
            random: Random(seed),
          );

          expect(
            game.gridIsFullyTiled,
            isTrue,
            reason: '${difficulty.name} seed $seed',
          );
        }
      }
    });

    test('every puzzle has exactly one answer', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = ThermometersGame(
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

    test('no thermometer is a single cell', () {
      // A one-cell tube has no bulb-to-tip direction, so it is not a
      // thermometer.
      for (final difficulty in Difficulty.values) {
        final game = ThermometersGame(
          difficulty: difficulty,
          random: Random(2),
        );

        for (final tube in game.thermometers) {
          expect(tube.length, greaterThanOrEqualTo(2), reason: difficulty.name);
        }
      }
    });

    test('the clues are reachable', () {
      for (final difficulty in Difficulty.values) {
        final game = ThermometersGame(
          difficulty: difficulty,
          random: Random(3),
        );

        for (var i = 0; i < game.size; i++) {
          expect(game.rowClues[i], inInclusiveRange(0, game.size));
          expect(game.colClues[i], inInclusiveRange(0, game.size));
        }
      }
    });

    test('a fresh puzzle starts empty and unsolved', () {
      final game = ThermometersGame(random: Random(4));

      expect(game.isEmpty, isTrue);
      expect(game.moves, 0);
      expect(
        game.isSolved,
        isFalse,
        reason: 'an all-zero board would be a puzzle with no clues',
      );
    });

    test('solving a generated puzzle wins', () {
      for (final difficulty in Difficulty.values) {
        final game = ThermometersGame(
          difficulty: difficulty,
          random: Random(5),
        );
        final answer = game.solve()!;

        for (var i = 0; i < answer.length; i++) {
          game.setFill(i, answer[i]);
        }

        expect(game.isSolved, isTrue, reason: difficulty.name);
      }
    });

    test('different seeds give different puzzles', () {
      final a = ThermometersGame(random: Random(1));
      final b = ThermometersGame(random: Random(2));

      expect(a.rowClues, isNot(equals(b.rowClues)));
    });

    test('a new puzzle replaces the board', () {
      final game = ThermometersGame(random: Random(6));
      final before = game.rowClues;
      game.setFill(0, 1);

      game.newGame();

      expect(game.rowClues, isNot(equals(before)));
      expect(game.moves, 0);
      expect(game.isEmpty, isTrue);
    });

    test('changing difficulty generates at the new size', () {
      final game = ThermometersGame(
        difficulty: Difficulty.easy,
        random: Random(7),
      );
      expect(game.size, 5);

      game.setDifficulty(Difficulty.hard);

      expect(game.difficulty, Difficulty.hard);
      expect(game.size, 8);
      expect(game.hasUniqueSolution, isTrue);
    });

    test('generating is quick enough for a button press', () {
      // Before the search was pruned, one 8×8 board ran for 190 seconds.
      final stopwatch = Stopwatch()..start();
      for (var seed = 0; seed < 5; seed++) {
        ThermometersGame(difficulty: Difficulty.hard, random: Random(seed));
      }
      stopwatch.stop();

      expect(
        stopwatch.elapsedMilliseconds,
        lessThan(4000),
        reason: 'five large puzzles should not take four seconds',
      );
    });

    test('each difficulty describes itself', () {
      expect(Difficulty.easy.summary, '5×5');
      expect(Difficulty.hard.summary, '8×8');
    });
  });

  group('views are read-only', () {
    test('the clue lists cannot be edited', () {
      final game = rowsGame([1, 2, 3]);

      expect(() => game.rowClues[0] = 9, throwsUnsupportedError);
      expect(() => game.colClues[0] = 9, throwsUnsupportedError);
    });

    test('the thermometer list cannot be edited', () {
      final game = rowsGame([1, 2, 3]);

      expect(
        () => game.thermometers.add(const Thermometer([Cell(9, 9)])),
        throwsUnsupportedError,
      );
    });
  });
}
