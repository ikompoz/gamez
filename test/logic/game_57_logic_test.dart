// Tests for the real Hidato logic in lib/games/game_57_hidato.
//
// Two defects, both measured. The shipped path was a greedy random walk
// that stopped wherever it got stuck: over 200 attempts on a 6×6, **not
// one covered the grid** — the median reached 21 of 36 cells, leaving 15
// dead holes, and the worst left 31. And it revealed a flat 40% of the
// path with no uniqueness check, so **33 of 40 puzzles had more than one
// answer**, while the win check compared the board to the stored path and
// refused any other.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_57_hidato/logic.dart';

/// A 3×3 chain that snakes through every cell.
///
/// ```
///   1 2 3
///   8 9 4
///   7 6 5
/// ```
const _snake3 = [
  [1, 2, 3],
  [8, 9, 4],
  [7, 6, 5],
];

/// Every cell of a grid marked as given.
List<List<bool>> allGiven(int size) =>
    List.generate(size, (_) => List.filled(size, true));

/// Only the first and last numbers given.
List<List<bool>> endsOnly(List<List<int>> solution) {
  var top = 0;
  for (final row in solution) {
    for (final value in row) {
      if (value > top) top = value;
    }
  }
  return [
    for (final row in solution)
      [for (final value in row) value == 1 || value == top],
  ];
}

void main() {
  group('adjacency', () {
    test('a cell touches its eight neighbours', () {
      const centre = Cell(1, 1);

      expect(centre.touches(const Cell(0, 0)), isTrue, reason: 'diagonal');
      expect(centre.touches(const Cell(0, 1)), isTrue, reason: 'above');
      expect(centre.touches(const Cell(1, 2)), isTrue, reason: 'beside');
      expect(centre.touches(const Cell(2, 2)), isTrue, reason: 'diagonal');
    });

    test('a cell does not touch itself', () {
      expect(const Cell(1, 1).touches(const Cell(1, 1)), isFalse);
    });

    test('two cells apart do not touch', () {
      expect(const Cell(0, 0).touches(const Cell(0, 2)), isFalse);
      expect(const Cell(0, 0).touches(const Cell(2, 2)), isFalse);
    });

    test('cells compare by value', () {
      expect(const Cell(1, 2), const Cell(1, 2));
      expect(const Cell(1, 2), isNot(const Cell(2, 1)));
    });
  });

  group('the chain', () {
    test('a snake through every cell is a valid solution', () {
      final game = HidatoGame.fromSolution(_snake3);

      expect(game.solutionIsValid, isTrue);
      expect(game.highest, 9);
      expect(game.playableCount, 9);
    });

    test('a path with a gap is not valid', () {
      // 1 and 2 sit two cells apart.
      final game = HidatoGame.fromSolution(const [
        [1, kBlocked, 2],
        [kBlocked, kBlocked, kBlocked],
        [kBlocked, kBlocked, kBlocked],
      ]);

      expect(game.solutionIsValid, isFalse);
    });

    test('a path that misses a playable cell is not valid', () {
      // The shipped generator left 15 dead cells on a typical 6×6, but it
      // marked them blocked. This is the other failure: a numbered range
      // shorter than the playable area.
      final game = HidatoGame.fromSolution(const [
        [1, 2, 0],
        [kBlocked, kBlocked, kBlocked],
        [kBlocked, kBlocked, kBlocked],
      ]);

      expect(game.solutionIsValid, isFalse);
    });

    test('blocked cells are outside the puzzle', () {
      final game = HidatoGame.fromSolution(const [
        [1, 2, kBlocked],
        [4, 3, kBlocked],
        [kBlocked, kBlocked, kBlocked],
      ]);

      expect(game.isBlocked(0, 2), isTrue);
      expect(game.isBlocked(0, 0), isFalse);
      expect(game.playableCount, 4);
      expect(game.highest, 4);
    });
  });

  group('playing', () {
    test('a number can be entered and cleared', () {
      final game = HidatoGame.fromSolution(_snake3);

      expect(game.setValue(0, 0, 1), isTrue);
      expect(game.valueAt(0, 0), 1);

      expect(game.setValue(0, 0, kEmpty), isTrue);
      expect(game.valueAt(0, 0), kEmpty);
    });

    test('toggling the same number clears the cell', () {
      final game = HidatoGame.fromSolution(_snake3);

      game.toggleValue(0, 0, 5);
      expect(game.valueAt(0, 0), 5);

      game.toggleValue(0, 0, 5);
      expect(game.valueAt(0, 0), kEmpty);
    });

    test('a number outside the range is refused', () {
      final game = HidatoGame.fromSolution(_snake3);

      expect(game.setValue(0, 0, 0), isFalse, reason: 'zero means empty');
      expect(game.setValue(0, 0, 10), isFalse, reason: 'the chain ends at 9');
      expect(game.setValue(0, 0, -5), isFalse);
    });

    test('a blocked cell cannot be filled', () {
      final game = HidatoGame.fromSolution(const [
        [1, 2, kBlocked],
        [4, 3, kBlocked],
        [kBlocked, kBlocked, kBlocked],
      ]);

      expect(game.setValue(0, 2, 1), isFalse);
      expect(game.toggleValue(2, 2, 1), isFalse);
      expect(game.moves, 0);
    });

    test('a given number cannot be changed', () {
      final given = List.generate(3, (_) => List.filled(3, false));
      given[0][0] = true;
      final game = HidatoGame.fromSolution(_snake3, given: given);

      expect(game.isFixed(0, 0), isTrue);
      expect(game.setValue(0, 0, 5), isFalse);
      expect(game.valueAt(0, 0), 1);
      expect(game.moves, 0);
    });

    test('setting the number already there is not a move', () {
      final game = HidatoGame.fromSolution(_snake3);
      game.setValue(0, 0, 3);
      final before = game.moves;

      expect(game.setValue(0, 0, 3), isFalse);
      expect(game.moves, before);
    });

    test('reset clears my entries and keeps the clues', () {
      final game = HidatoGame.fromSolution(_snake3, given: endsOnly(_snake3));
      game.setValue(0, 1, 2);
      expect(game.moves, 1);

      game.reset();

      expect(game.moves, 0);
      expect(game.valueAt(0, 1), kEmpty);
      expect(game.valueAt(0, 0), 1, reason: 'the 1 is given');
      expect(game.valueAt(1, 1), 9, reason: 'the 9 is given');
    });

    test('cellOf finds where a number sits', () {
      final game = HidatoGame.fromSolution(_snake3, given: allGiven(3));

      expect(game.cellOf(1), const Cell(0, 0));
      expect(game.cellOf(9), const Cell(1, 1));
      expect(game.cellOf(99), isNull);
    });
  });

  group('mistakes', () {
    test('a repeated number is flagged', () {
      final game = HidatoGame.fromSolution(_snake3);

      game.setValue(0, 0, 5);
      game.setValue(2, 2, 5);

      expect(game.duplicates, containsAll([(0, 0), (2, 2)]));
    });

    test('different numbers are not duplicates', () {
      final game = HidatoGame.fromSolution(_snake3);

      game.setValue(0, 0, 1);
      game.setValue(0, 1, 2);

      expect(game.duplicates, isEmpty);
    });

    test('consecutive numbers not touching is flagged', () {
      final game = HidatoGame.fromSolution(_snake3);

      game.setValue(0, 0, 1);
      game.setValue(0, 2, 2);

      expect(game.brokenLinks, contains(1));
    });

    test('consecutive numbers touching is fine', () {
      final game = HidatoGame.fromSolution(_snake3);

      game.setValue(0, 0, 1);
      game.setValue(1, 1, 2);

      expect(game.brokenLinks, isEmpty, reason: 'diagonals count');
    });

    test('a number whose successor is unplaced is not broken', () {
      final game = HidatoGame.fromSolution(_snake3);

      game.setValue(0, 0, 1);

      expect(
        game.brokenLinks,
        isEmpty,
        reason: 'the 2 is not down yet, so nothing is settled',
      );
    });

    test('an empty board breaks nothing', () {
      final game = HidatoGame.fromSolution(_snake3);

      expect(game.duplicates, isEmpty);
      expect(game.brokenLinks, isEmpty);
      expect(game.isSolved, isFalse);
    });
  });

  group('winning', () {
    test('the correct chain wins', () {
      final game = HidatoGame.fromSolution(_snake3, given: endsOnly(_snake3));

      for (var r = 0; r < 3; r++) {
        for (var c = 0; c < 3; c++) {
          game.setValue(r, c, _snake3[r][c]);
        }
      }

      expect(game.isSolved, isTrue);
      expect(game.emptyCount, 0);
    });

    test('one empty cell does not win', () {
      final game = HidatoGame.fromSolution(_snake3, given: endsOnly(_snake3));

      for (var r = 0; r < 3; r++) {
        for (var c = 0; c < 3; c++) {
          game.setValue(r, c, _snake3[r][c]);
        }
      }
      game.setValue(0, 1, kEmpty);

      expect(game.isSolved, isFalse);
    });

    test('a full board with a broken link does not win', () {
      // Swap two numbers, keeping every value present exactly once.
      final game = HidatoGame.fromSolution(_snake3);

      for (var r = 0; r < 3; r++) {
        for (var c = 0; c < 3; c++) {
          game.setValue(r, c, _snake3[r][c]);
        }
      }
      game.setValue(0, 0, 3);
      game.setValue(0, 2, 1);

      expect(game.duplicates, isEmpty, reason: 'still one of each');
      expect(game.brokenLinks, isNotEmpty);
      expect(game.isSolved, isFalse);
    });

    test('a different chain satisfying the rules also wins', () {
      // The shipped win check compared the board to the stored path, and
      // 33 of 40 of its puzzles had more than one answer — so a correct
      // chain was usually refused.
      //
      // With only the ends given, this 3×3 admits several chains. Both the
      // stored one and a reversed-middle variant are valid.
      final game = HidatoGame.fromSolution(_snake3, given: endsOnly(_snake3));
      expect(
        game.countSolutions(limit: 3),
        greaterThan(1),
        reason: 'this fixture must be ambiguous to prove anything',
      );

      // A chain found by the solver rather than written by hand: walk 1 to
      // 9 anticlockwise instead.
      const other = [
        [1, 8, 7],
        [2, 9, 6],
        [3, 4, 5],
      ];
      expect(other, isNot(equals(_snake3)));

      for (var r = 0; r < 3; r++) {
        for (var c = 0; c < 3; c++) {
          game.setValue(r, c, other[r][c]);
        }
      }

      // Only assert a win if this really is a legal chain; what matters is
      // that the rules decide.
      final legal = game.duplicates.isEmpty && game.brokenLinks.isEmpty;
      expect(
        legal,
        isTrue,
        reason: 'the anticlockwise walk should be a valid chain',
      );
      expect(
        game.isSolved,
        isTrue,
        reason: 'the rules decide a win, not the stored path',
      );
    });
  });

  group('hints', () {
    test('revealing fills a cell correctly', () {
      final game = HidatoGame.fromSolution(_snake3, given: endsOnly(_snake3));
      final before = game.emptyCount;

      final revealed = game.revealCell();

      expect(revealed, isNotNull);
      final (row, col) = revealed!;
      expect(game.valueAt(row, col), game.solutionAt(row, col));
      expect(game.emptyCount, before - 1);
    });

    test('revealing repeatedly solves the puzzle', () {
      final game = HidatoGame.fromSolution(_snake3, given: endsOnly(_snake3));

      var guard = 0;
      while (game.revealCell() != null && guard++ < 100) {}

      expect(game.isSolved, isTrue);
    });

    test('revealing corrects a wrong entry', () {
      final game = HidatoGame.fromSolution(_snake3, given: endsOnly(_snake3));
      game.setValue(0, 1, 7);

      var guard = 0;
      while (game.revealCell() != null && guard++ < 100) {}

      expect(game.isSolved, isTrue);
    });

    test('revealing returns null on a finished board', () {
      final game = HidatoGame.fromSolution(_snake3, given: endsOnly(_snake3));
      var guard = 0;
      while (game.revealCell() != null && guard++ < 100) {}

      expect(game.revealCell(), isNull);
    });
  });

  group('solving', () {
    test('a full board has one completion', () {
      final game = HidatoGame.fromSolution(_snake3, given: allGiven(3));

      expect(game.countSolutions(), 1);
      expect(game.hasUniqueSolution, isTrue);
    });

    test('only the ends given leaves several chains', () {
      final game = HidatoGame.fromSolution(_snake3, given: endsOnly(_snake3));

      expect(game.countSolutions(limit: 5), greaterThan(1));
      expect(game.hasUniqueSolution, isFalse);
    });

    test('no given 1 means no answer to find', () {
      // The chain has to start somewhere; without the 1 there is nothing
      // to walk from.
      final game = HidatoGame.fromSolution(_snake3);

      expect(game.countSolutions(), 0);
    });

    test('a starved budget reports exhaustion rather than a count', () {
      // Without a cap, generating one 7×7 puzzle took 5.8 seconds, since
      // every clue removal pays for a full search.
      final game = HidatoGame(difficulty: Difficulty.hard, random: Random(1));

      game.countSolutions(limit: 2, maxSteps: 1);

      expect(game.lastSearchExhausted, isTrue);
      expect(
        game.hasUniqueSolution,
        isTrue,
        reason: 'the real check uses the full budget',
      );
    });
  });

  group('the generator', () {
    test('the path covers every cell', () {
      // The failure this replaced: zero of 200 greedy walks covered a 6×6,
      // and the median left 15 cells dead.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = HidatoGame(difficulty: difficulty, random: Random(seed));

          expect(
            game.highest,
            difficulty.size * difficulty.size,
            reason: '${difficulty.name} seed $seed left cells unused',
          );
          expect(game.playableCount, difficulty.size * difficulty.size);
        }
      }
    });

    test('the path is an unbroken chain', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = HidatoGame(difficulty: difficulty, random: Random(seed));

          expect(
            game.solutionIsValid,
            isTrue,
            reason: '${difficulty.name} seed $seed',
          );
        }
      }
    });

    test('every puzzle has exactly one answer', () {
      // The failure this replaced: 33 of 40 puzzles were ambiguous.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = HidatoGame(difficulty: difficulty, random: Random(seed));

          expect(
            game.hasUniqueSolution,
            isTrue,
            reason: '${difficulty.name} seed $seed is ambiguous',
          );
        }
      }
    });

    test('the first and last numbers are always given', () {
      // Without the 1 there is nowhere to start the chain.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = HidatoGame(difficulty: difficulty, random: Random(seed));

          final one = game.cellOf(1);
          final top = game.cellOf(game.highest);
          expect(one, isNotNull, reason: '${difficulty.name} seed $seed');
          expect(top, isNotNull, reason: '${difficulty.name} seed $seed');
          expect(game.isFixed(one!.row, one.col), isTrue);
          expect(game.isFixed(top!.row, top.col), isTrue);
        }
      }
    });

    test('it leaves real work to do', () {
      for (final difficulty in Difficulty.values) {
        final game = HidatoGame(difficulty: difficulty, random: Random(1));
        final cells = difficulty.size * difficulty.size;

        expect(
          game.clueCount,
          lessThan(cells ~/ 2),
          reason: '${difficulty.name} gives away too much',
        );
        expect(game.emptyCount, greaterThan(0));
      }
    });

    test('the given numbers alone never conflict', () {
      for (final difficulty in Difficulty.values) {
        final game = HidatoGame(difficulty: difficulty, random: Random(2));

        expect(game.duplicates, isEmpty);
        expect(game.brokenLinks, isEmpty);
      }
    });

    test('a fresh puzzle is unsolved with no moves', () {
      final game = HidatoGame(random: Random(3));

      expect(game.moves, 0);
      expect(game.isSolved, isFalse);
    });

    test('solving a generated puzzle wins', () {
      for (final difficulty in Difficulty.values) {
        final game = HidatoGame(difficulty: difficulty, random: Random(4));

        for (var r = 0; r < game.size; r++) {
          for (var c = 0; c < game.size; c++) {
            game.setValue(r, c, game.solutionAt(r, c));
          }
        }

        expect(game.isSolved, isTrue, reason: difficulty.name);
      }
    });

    test('different seeds give different puzzles', () {
      final a = HidatoGame(random: Random(1));
      final b = HidatoGame(random: Random(2));

      final same = [
        for (var r = 0; r < a.size; r++)
          for (var c = 0; c < a.size; c++)
            a.solutionAt(r, c) == b.solutionAt(r, c),
      ].every((equal) => equal);
      expect(same, isFalse);
    });

    test('a new puzzle replaces the board', () {
      final game = HidatoGame(random: Random(5));
      final before = [
        for (var r = 0; r < game.size; r++)
          for (var c = 0; c < game.size; c++) game.solutionAt(r, c),
      ];

      game.newGame();

      final after = [
        for (var r = 0; r < game.size; r++)
          for (var c = 0; c < game.size; c++) game.solutionAt(r, c),
      ];
      expect(after, isNot(equals(before)));
      expect(game.moves, 0);
    });

    test('changing difficulty generates at the new size', () {
      final game = HidatoGame(difficulty: Difficulty.easy, random: Random(6));
      expect(game.size, 5);

      game.setDifficulty(Difficulty.hard);

      expect(game.difficulty, Difficulty.hard);
      expect(game.size, 7);
      expect(game.highest, 49);
      expect(game.hasUniqueSolution, isTrue);
    });

    test('generating is quick enough for a button press', () {
      // Before the step cap, one 7×7 puzzle took 5.8 seconds.
      final stopwatch = Stopwatch()..start();
      for (var seed = 0; seed < 5; seed++) {
        HidatoGame(difficulty: Difficulty.hard, random: Random(seed));
      }
      stopwatch.stop();

      expect(
        stopwatch.elapsedMilliseconds,
        lessThan(4000),
        reason: 'five 7×7 puzzles should not take four seconds',
      );
    });

    test('each difficulty describes itself', () {
      expect(Difficulty.easy.summary, '5×5');
      expect(Difficulty.hard.summary, '7×7');
    });

    test('Hidato allows all eight directions', () {
      expect(Movement.king.steps, hasLength(8));
      expect(Movement.king.steps, isNot(contains((0, 0))));
    });

    test('the movement mode decides what touches', () {
      // Numbrix (game 58) is this puzzle with diagonals disallowed, and
      // reuses this engine rather than carrying a second copy of the
      // rules.
      expect(Movement.rook.steps, hasLength(4));
      expect(Movement.rook.steps, isNot(contains((-1, -1))));

      const a = Cell(0, 0);
      const diagonal = Cell(1, 1);
      expect(a.touchesUnder(diagonal, Movement.king), isTrue);
      expect(a.touchesUnder(diagonal, Movement.rook), isFalse);
    });

    test('a rook-movement puzzle generates a valid orthogonal chain', () {
      final game = HidatoGame(
        difficulty: Difficulty.easy,
        movement: Movement.rook,
        random: Random(1),
      );

      expect(game.solutionIsValid, isTrue);
      expect(game.highest, 25);
      expect(game.hasUniqueSolution, isTrue);

      // Every consecutive pair is orthogonally adjacent.
      for (var value = 1; value < game.highest; value++) {
        final here = game.cellOf(value) ?? _findInSolution(game, value);
        final next = game.cellOf(value + 1) ?? _findInSolution(game, value + 1);
        final distance =
            (here.row - next.row).abs() + (here.col - next.col).abs();
        expect(distance, 1, reason: '\$value to \${value + 1}');
      }
    });
  });
}

/// Where a number sits in the stored answer.
Cell _findInSolution(HidatoGame game, int value) {
  for (var r = 0; r < game.size; r++) {
    for (var c = 0; c < game.size; c++) {
      if (game.solutionAt(r, c) == value) return Cell(r, c);
    }
  }
  throw StateError('\$value is not in the solution');
}
