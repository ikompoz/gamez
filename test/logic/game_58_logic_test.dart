// Tests for the real Numbrix logic in lib/games/game_58_numbrix.
//
// Numbrix is Hidato with diagonals disallowed, so the rules, generator and
// solver are reused from HidatoGame with Movement.rook rather than written
// a second time. What this file covers is that the orthogonal rule really
// is in force, and that the shared engine behaves under it.
//
// The version this replaces had the same broken path generator as game 57,
// and orthogonal movement made it worse: a greedy walk covered a 5×5 grid
// **once in 200 attempts**, with a median of 16 of 25 cells and nine dead
// holes. Its uniqueness was better than Hidato's — 38 of 40, since four
// directions constrain a chain far more than eight — but its win check
// still compared the board to the stored path and refused the other two.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_58_numbrix/logic.dart';

/// Where a number sits in the stored answer.
Cell findInSolution(HidatoGame game, int value) {
  for (var r = 0; r < game.size; r++) {
    for (var c = 0; c < game.size; c++) {
      if (game.solutionAt(r, c) == value) return Cell(r, c);
    }
  }
  throw StateError('$value is not in the solution');
}

void main() {
  group('the orthogonal rule', () {
    test('a cell touches only its four neighbours', () {
      const centre = Cell(1, 1);

      expect(centre.touchesUnder(const Cell(0, 1), Movement.rook), isTrue);
      expect(centre.touchesUnder(const Cell(1, 0), Movement.rook), isTrue);
      expect(centre.touchesUnder(const Cell(1, 2), Movement.rook), isTrue);
      expect(centre.touchesUnder(const Cell(2, 1), Movement.rook), isTrue);
    });

    test('diagonals do not count', () {
      const centre = Cell(1, 1);

      for (final corner in const [
        Cell(0, 0),
        Cell(0, 2),
        Cell(2, 0),
        Cell(2, 2),
      ]) {
        expect(
          centre.touchesUnder(corner, Movement.rook),
          isFalse,
          reason: '$corner is diagonal',
        );
        expect(
          centre.touchesUnder(corner, Movement.king),
          isTrue,
          reason: 'but Hidato allows it',
        );
      }
    });

    test('there are four directions', () {
      expect(Movement.rook.steps, hasLength(4));
      expect(Movement.rook.steps, isNot(contains((0, 0))));
      expect(Movement.rook.steps, isNot(contains((1, 1))));
    });
  });

  group('the generator', () {
    test('the chain never steps diagonally', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = newNumbrixGame(
            difficulty: difficulty,
            random: Random(seed),
          );

          for (var value = 1; value < game.highest; value++) {
            final here = findInSolution(game, value);
            final next = findInSolution(game, value + 1);
            final distance =
                (here.row - next.row).abs() + (here.col - next.col).abs();

            expect(
              distance,
              1,
              reason:
                  '${difficulty.name} seed $seed: $value to '
                  '${value + 1} is not orthogonal',
            );
          }
        }
      }
    });

    test('the path covers every cell', () {
      // The failure this replaced: one of 200 greedy walks covered a 5×5,
      // and the median left nine cells dead.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = newNumbrixGame(
            difficulty: difficulty,
            random: Random(seed),
          );

          expect(
            game.highest,
            difficulty.size * difficulty.size,
            reason: '${difficulty.name} seed $seed left cells unused',
          );
          expect(game.solutionIsValid, isTrue);
        }
      }
    });

    test('every puzzle has exactly one answer', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = newNumbrixGame(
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

    test('odd grids start on the right parity', () {
      // A rook path alternates cell colours like a chessboard, so on an
      // odd grid it must begin and end on the majority colour. Starting
      // anywhere else is provably impossible, and the exhaustive search
      // explored the whole space before giving up — which made generation
      // hang until the starts were restricted.
      for (final difficulty in Difficulty.values) {
        if (difficulty.size.isEven) continue;

        for (var seed = 0; seed < 5; seed++) {
          final game = newNumbrixGame(
            difficulty: difficulty,
            random: Random(seed),
          );
          final start = findInSolution(game, 1);
          final end = findInSolution(game, game.highest);

          expect(
            (start.row + start.col).isEven,
            isTrue,
            reason: '${difficulty.name} seed $seed starts off-parity',
          );
          expect(
            (end.row + end.col).isEven,
            isTrue,
            reason: '${difficulty.name} seed $seed ends off-parity',
          );
        }
      }
    });

    test('generating is quick enough for a button press', () {
      // Before the parity restriction this hung indefinitely on a 5×5.
      final stopwatch = Stopwatch()..start();
      for (var seed = 0; seed < 5; seed++) {
        newNumbrixGame(difficulty: Difficulty.hard, random: Random(seed));
      }
      stopwatch.stop();

      expect(stopwatch.elapsedMilliseconds, lessThan(4000));
    });

    test('the first and last numbers are given', () {
      for (var seed = 0; seed < 4; seed++) {
        final game = newNumbrixGame(random: Random(seed));

        final one = game.cellOf(1);
        final top = game.cellOf(game.highest);
        expect(one, isNotNull, reason: 'seed $seed');
        expect(top, isNotNull, reason: 'seed $seed');
      }
    });

    test('it leaves real work to do', () {
      for (final difficulty in Difficulty.values) {
        final game = newNumbrixGame(difficulty: difficulty, random: Random(1));
        final cells = difficulty.size * difficulty.size;

        expect(game.clueCount, lessThan(cells ~/ 2), reason: difficulty.name);
        expect(game.emptyCount, greaterThan(0));
      }
    });

    test('different seeds give different puzzles', () {
      final a = newNumbrixGame(random: Random(1));
      final b = newNumbrixGame(random: Random(2));

      final same = [
        for (var r = 0; r < a.size; r++)
          for (var c = 0; c < a.size; c++)
            a.solutionAt(r, c) == b.solutionAt(r, c),
      ].every((equal) => equal);
      expect(same, isFalse);
    });

    test('the movement is always orthogonal', () {
      for (final difficulty in Difficulty.values) {
        final game = newNumbrixGame(difficulty: difficulty, random: Random(3));

        expect(game.movement, Movement.rook);
        expect(game.steps, hasLength(4));
      }
    });
  });

  group('playing under the orthogonal rule', () {
    test('a diagonal step is reported as broken', () {
      // The same board would be fine in Hidato, which is the whole
      // difference between the two games.
      final solution = [
        for (var r = 0; r < 3; r++) [for (var c = 0; c < 3; c++) r * 3 + c + 1],
      ];
      final game = HidatoGame.fromSolution(solution, movement: Movement.rook);

      game.setValue(0, 0, 1);
      game.setValue(1, 1, 2);

      expect(
        game.brokenLinks,
        contains(1),
        reason: 'a diagonal step is not allowed here',
      );

      final hidato = HidatoGame.fromSolution(solution, movement: Movement.king);
      hidato.setValue(0, 0, 1);
      hidato.setValue(1, 1, 2);
      expect(hidato.brokenLinks, isEmpty, reason: 'Hidato allows diagonals');
    });

    test('an orthogonal step is fine', () {
      final solution = [
        for (var r = 0; r < 3; r++) [for (var c = 0; c < 3; c++) r * 3 + c + 1],
      ];
      final game = HidatoGame.fromSolution(solution, movement: Movement.rook);

      game.setValue(0, 0, 1);
      game.setValue(0, 1, 2);

      expect(game.brokenLinks, isEmpty);
    });

    test('solving a generated puzzle wins', () {
      for (final difficulty in Difficulty.values) {
        final game = newNumbrixGame(difficulty: difficulty, random: Random(4));

        for (var r = 0; r < game.size; r++) {
          for (var c = 0; c < game.size; c++) {
            game.setValue(r, c, game.solutionAt(r, c));
          }
        }

        expect(game.isSolved, isTrue, reason: difficulty.name);
      }
    });

    test('a chain with a diagonal step wins only under king movement', () {
      // The board below steps 1(0,0) → 2(1,1), which is diagonal, then
      // continues orthogonally. My first fixture here was wrong: I wrote
      // a chain I believed was diagonal and it was entirely orthogonal,
      // so it was valid under both rules and proved nothing. The step is
      // now asserted rather than assumed.
      // 1(0,0) → 2(1,1) diagonal, then orthogonally
      // 3(1,0) → 4(2,0) → 5(2,1) → 6(2,2) → 7(1,2) → 8(0,2) → 9(0,1).
      const chain = [
        [1, 9, 8],
        [3, 2, 7],
        [4, 5, 6],
      ];

      Cell at(int value) {
        for (var r = 0; r < 3; r++) {
          for (var c = 0; c < 3; c++) {
            if (chain[r][c] == value) return Cell(r, c);
          }
        }
        throw StateError('$value is missing');
      }

      // Every step must be a king step, or the board is not a valid
      // Hidato either and the comparison says nothing.
      for (var value = 1; value < 9; value++) {
        expect(
          at(value).touchesUnder(at(value + 1), Movement.king),
          isTrue,
          reason: '$value to ${value + 1} is not even king-adjacent',
        );
      }

      // Exactly one step is diagonal, and it is 1 → 2.
      final diagonalSteps = [
        for (var value = 1; value < 9; value++)
          if (!at(value).touchesUnder(at(value + 1), Movement.rook)) value,
      ];
      expect(diagonalSteps, [
        1,
      ], reason: 'the fixture must contain a diagonal step to prove anything');

      final hidato = HidatoGame.fromSolution(chain, movement: Movement.king);
      for (var r = 0; r < 3; r++) {
        for (var c = 0; c < 3; c++) {
          hidato.setValue(r, c, chain[r][c]);
        }
      }
      expect(hidato.isSolved, isTrue, reason: 'Hidato allows the diagonal');

      final numbrix = HidatoGame.fromSolution(chain, movement: Movement.rook);
      for (var r = 0; r < 3; r++) {
        for (var c = 0; c < 3; c++) {
          numbrix.setValue(r, c, chain[r][c]);
        }
      }
      expect(numbrix.brokenLinks, contains(1));
      expect(numbrix.isSolved, isFalse, reason: 'Numbrix does not');
    });

    test('hints solve any generated puzzle', () {
      for (final difficulty in Difficulty.values) {
        final game = newNumbrixGame(difficulty: difficulty, random: Random(5));

        var guard = 0;
        while (game.revealCell() != null && guard++ < 200) {}

        expect(game.isSolved, isTrue, reason: difficulty.name);
      }
    });
  });

  group('the shared engine', () {
    test('every size is available', () {
      for (final difficulty in Difficulty.values) {
        final game = newNumbrixGame(difficulty: difficulty, random: Random(6));

        expect(game.size, difficulty.size);
      }
    });

    test('changing difficulty keeps the orthogonal rule', () {
      final game = newNumbrixGame(
        difficulty: Difficulty.easy,
        random: Random(7),
      );

      game.setDifficulty(Difficulty.hard);

      expect(game.size, 7);
      expect(game.movement, Movement.rook);
      expect(game.hasUniqueSolution, isTrue);
      expect(game.solutionIsValid, isTrue);
    });

    test('the movement constant names the rook rule', () {
      expect(kNumbrixMovement, Movement.rook);
    });
  });
}
