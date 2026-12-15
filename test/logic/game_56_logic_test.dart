// Tests for the real Futoshiki logic in lib/games/game_56_futoshiki.
//
// The shipped constraints were consistent — they were read off the
// solution — but there were far too few of them: 15-17% of the possible
// inequalities, which leaves the grid wide open. Measured over 80 puzzles,
// **44 were ambiguous**, some with five or more answers, and the win check
// compared the board to the stored grid rather than to the rules. In every
// one of those 44 a player could solve the puzzle correctly and be told
// they were wrong.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_56_futoshiki/logic.dart';

/// A 4×4 Latin square used where a fixed grid is easier to reason about.
///
/// ```
///   1 2 3 4
///   2 3 4 1
///   3 4 1 2
///   4 1 2 3
/// ```
const _square4 = [
  [1, 2, 3, 4],
  [2, 3, 4, 1],
  [3, 4, 1, 2],
  [4, 1, 2, 3],
];

/// Every cell of a grid marked as given.
List<List<bool>> allGiven(int size) =>
    List.generate(size, (_) => List.filled(size, true));

void main() {
  group('inequalities', () {
    test('hold when the smaller cell is smaller', () {
      const sign = Inequality(smaller: Cell(0, 0), larger: Cell(0, 1));

      expect(
        sign.holdsIn(const [
          [1, 2],
        ]),
        isTrue,
      );
      expect(
        sign.holdsIn(const [
          [2, 1],
        ]),
        isFalse,
      );
    });

    test('an empty cell leaves a sign unanswered', () {
      // Not broken — the player has not claimed anything there yet.
      const sign = Inequality(smaller: Cell(0, 0), larger: Cell(0, 1));

      expect(
        sign.holdsIn(const [
          [kEmpty, 2],
        ]),
        isTrue,
      );
      expect(
        sign.holdsIn(const [
          [1, kEmpty],
        ]),
        isTrue,
      );
    });

    test('equal values break a sign', () {
      // Impossible in a finished Latin square, but a partial board can
      // reach it.
      const sign = Inequality(smaller: Cell(0, 0), larger: Cell(0, 1));

      expect(
        sign.holdsIn(const [
          [2, 2],
        ]),
        isFalse,
      );
    });

    test('a sign knows which pair it joins, either way round', () {
      const sign = Inequality(smaller: Cell(0, 0), larger: Cell(0, 1));

      expect(sign.joins(const Cell(0, 0), const Cell(0, 1)), isTrue);
      expect(sign.joins(const Cell(0, 1), const Cell(0, 0)), isTrue);
      expect(sign.joins(const Cell(0, 0), const Cell(1, 0)), isFalse);
    });

    test('a sign reads differently from each side', () {
      const sign = Inequality(smaller: Cell(0, 0), larger: Cell(0, 1));

      expect(sign.signFrom(const Cell(0, 0)), '<');
      expect(sign.signFrom(const Cell(0, 1)), '>');
    });

    test('orientation is read from the cells', () {
      const across = Inequality(smaller: Cell(0, 0), larger: Cell(0, 1));
      const down = Inequality(smaller: Cell(0, 0), larger: Cell(1, 0));

      expect(across.isHorizontal, isTrue);
      expect(down.isHorizontal, isFalse);
    });

    test('signs compare by value', () {
      const a = Inequality(smaller: Cell(0, 0), larger: Cell(0, 1));
      const b = Inequality(smaller: Cell(0, 0), larger: Cell(0, 1));
      const flipped = Inequality(smaller: Cell(0, 1), larger: Cell(0, 0));

      expect(a, b);
      expect(a, isNot(flipped), reason: 'direction matters');
      // Built at runtime: a literal with two equal members is a lint,
      // but deduplication is what this asserts.
      final signs = <Inequality>{}
        ..add(a)
        ..add(b);
      expect(signs.length, 1);
    });
  });

  group('playing', () {
    test('a value can be entered and cleared', () {
      final game = FutoshikiGame.fromSolution(_square4);

      expect(game.setValue(0, 0, 3), isTrue);
      expect(game.valueAt(0, 0), 3);

      expect(game.setValue(0, 0, kEmpty), isTrue);
      expect(game.valueAt(0, 0), kEmpty);
    });

    test('toggling the same value clears the cell', () {
      final game = FutoshikiGame.fromSolution(_square4);

      game.toggleValue(0, 0, 2);
      expect(game.valueAt(0, 0), 2);

      game.toggleValue(0, 0, 2);
      expect(game.valueAt(0, 0), kEmpty);
    });

    test('a value outside the range is refused', () {
      final game = FutoshikiGame.fromSolution(_square4);

      expect(
        game.setValue(0, 0, 0),
        isFalse,
        reason: 'zero is the empty marker',
      );
      expect(game.setValue(0, 0, 5), isFalse);
    });

    test('a given cell cannot be changed', () {
      final given = List.generate(4, (_) => List.filled(4, false));
      given[2][2] = true;
      final game = FutoshikiGame.fromSolution(_square4, given: given);

      expect(game.isFixed(2, 2), isTrue);
      expect(game.setValue(2, 2, 3), isFalse);
      expect(game.valueAt(2, 2), _square4[2][2]);
      expect(game.moves, 0);
    });

    test('setting the value already there is not a move', () {
      final game = FutoshikiGame.fromSolution(_square4);
      game.setValue(0, 0, 2);
      final before = game.moves;

      expect(game.setValue(0, 0, 2), isFalse);
      expect(game.moves, before);
    });

    test('reset clears my entries and keeps the clues', () {
      final given = List.generate(4, (_) => List.filled(4, false));
      given[0][0] = true;
      final game = FutoshikiGame.fromSolution(_square4, given: given);
      game.setValue(1, 1, 4);

      game.reset();

      expect(game.moves, 0);
      expect(game.valueAt(1, 1), kEmpty);
      expect(game.valueAt(0, 0), _square4[0][0]);
      expect(game.clueCount, 1);
    });
  });

  group('mistakes', () {
    test('a repeated value in a row is flagged', () {
      final game = FutoshikiGame.fromSolution(_square4);

      game.setValue(0, 0, 2);
      game.setValue(0, 1, 2);

      expect(game.duplicates, containsAll([(0, 0), (0, 1)]));
    });

    test('a repeated value in a column is flagged', () {
      final game = FutoshikiGame.fromSolution(_square4);

      game.setValue(0, 0, 3);
      game.setValue(2, 0, 3);

      expect(game.duplicates, containsAll([(0, 0), (2, 0)]));
    });

    test('a contradicted sign is reported', () {
      const sign = Inequality(smaller: Cell(0, 0), larger: Cell(0, 1));
      final game = FutoshikiGame.fromSolution(
        _square4,
        inequalities: const [sign],
      );

      game.setValue(0, 0, 4);
      game.setValue(0, 1, 1);

      expect(game.brokenInequalities, contains(sign));
    });

    test('a sign with an empty side is not broken', () {
      const sign = Inequality(smaller: Cell(0, 0), larger: Cell(0, 1));
      final game = FutoshikiGame.fromSolution(
        _square4,
        inequalities: const [sign],
      );

      game.setValue(0, 0, 4);

      expect(
        game.brokenInequalities,
        isEmpty,
        reason: 'the other cell is still empty',
      );
    });

    test('an empty board breaks nothing', () {
      final game = FutoshikiGame.fromSolution(
        _square4,
        inequalities: const [
          Inequality(smaller: Cell(0, 0), larger: Cell(0, 1)),
        ],
      );

      expect(game.duplicates, isEmpty);
      expect(game.brokenInequalities, isEmpty);
      expect(game.isSolved, isFalse);
    });
  });

  group('winning', () {
    test('the correct grid wins', () {
      final game = FutoshikiGame.fromSolution(
        _square4,
        inequalities: const [
          Inequality(smaller: Cell(0, 0), larger: Cell(0, 1)),
        ],
      );

      for (var r = 0; r < 4; r++) {
        for (var c = 0; c < 4; c++) {
          game.setValue(r, c, _square4[r][c]);
        }
      }

      expect(game.isSolved, isTrue);
      expect(game.emptyCount, 0);
    });

    test('one empty cell does not win', () {
      final game = FutoshikiGame.fromSolution(_square4);

      for (var r = 0; r < 4; r++) {
        for (var c = 0; c < 4; c++) {
          game.setValue(r, c, _square4[r][c]);
        }
      }
      game.setValue(3, 3, kEmpty);

      expect(game.isSolved, isFalse);
    });

    test('a full grid breaking a sign does not win', () {
      // 1 2 3 4 reversed in row 0 keeps the Latin rule but breaks the sign.
      const sign = Inequality(smaller: Cell(0, 0), larger: Cell(0, 1));
      final game = FutoshikiGame.fromSolution(
        _square4,
        inequalities: const [sign],
      );

      const reversed = [
        [4, 3, 2, 1],
        [3, 2, 1, 4],
        [2, 1, 4, 3],
        [1, 4, 3, 2],
      ];
      for (var r = 0; r < 4; r++) {
        for (var c = 0; c < 4; c++) {
          game.setValue(r, c, reversed[r][c]);
        }
      }

      expect(game.duplicates, isEmpty, reason: 'still a Latin square');
      expect(game.brokenInequalities, contains(sign));
      expect(game.isSolved, isFalse);
    });

    test('a different grid satisfying the rules also wins', () {
      // The shipped win check compared the board to the stored grid, so in
      // all 44 ambiguous puzzles measured a correct answer was refused.
      //
      // With no signs and no given cells, any Latin square wins — which is
      // exactly the distinction: the rules decide, not the stored grid.
      final game = FutoshikiGame.fromSolution(_square4);
      const other = [
        [4, 3, 2, 1],
        [3, 2, 1, 4],
        [2, 1, 4, 3],
        [1, 4, 3, 2],
      ];
      expect(other, isNot(equals(_square4)));
      expect(
        game.countSolutions(limit: 3),
        greaterThan(1),
        reason: 'this fixture must be ambiguous to prove anything',
      );

      for (var r = 0; r < 4; r++) {
        for (var c = 0; c < 4; c++) {
          game.setValue(r, c, other[r][c]);
        }
      }

      expect(
        game.isSolved,
        isTrue,
        reason: 'the rules decide a win, not the stored grid',
      );
    });
  });

  group('hints', () {
    test('revealing fills a cell correctly', () {
      final game = FutoshikiGame.fromSolution(_square4);
      final before = game.emptyCount;

      final revealed = game.revealCell();

      expect(revealed, isNotNull);
      final (row, col) = revealed!;
      expect(game.valueAt(row, col), game.solutionAt(row, col));
      expect(game.emptyCount, before - 1);
    });

    test('revealing repeatedly solves the puzzle', () {
      final game = FutoshikiGame.fromSolution(_square4);

      var guard = 0;
      while (game.revealCell() != null && guard++ < 100) {}

      expect(game.isSolved, isTrue);
    });

    test('revealing corrects a wrong entry', () {
      final game = FutoshikiGame.fromSolution(_square4);
      game.setValue(0, 0, 4);

      var guard = 0;
      while (game.revealCell() != null && guard++ < 100) {}

      expect(game.isSolved, isTrue);
    });

    test('revealing returns null on a finished grid', () {
      final game = FutoshikiGame.fromSolution(_square4);
      var guard = 0;
      while (game.revealCell() != null && guard++ < 100) {}

      expect(game.revealCell(), isNull);
    });
  });

  group('solving', () {
    test('a full grid has one completion', () {
      final game = FutoshikiGame.fromSolution(_square4, given: allGiven(4));

      expect(game.countSolutions(), 1);
      expect(game.hasUniqueSolution, isTrue);
    });

    test('an empty 4x4 has every Latin square as an answer', () {
      final game = FutoshikiGame.fromSolution(_square4);

      expect(game.countSolutions(limit: 1000), 576);
      expect(game.hasUniqueSolution, isFalse);
    });

    test('signs narrow the answers down', () {
      final loose = FutoshikiGame.fromSolution(_square4);
      final tight = FutoshikiGame.fromSolution(
        _square4,
        inequalities: const [
          Inequality(smaller: Cell(0, 0), larger: Cell(0, 1)),
          Inequality(smaller: Cell(0, 1), larger: Cell(0, 2)),
          Inequality(smaller: Cell(0, 2), larger: Cell(0, 3)),
        ],
      );

      // Exact counts, not capped ones: with a cap of 20 both sides read
      // 20 and the comparison proved nothing.
      expect(
        loose.countSolutions(limit: 1000),
        576,
        reason: 'every 4×4 Latin square',
      );
      expect(
        tight.countSolutions(limit: 1000),
        24,
        reason: 'forcing row 0 to climb cuts the answers 24-fold',
      );
    });

    test('contradictory signs leave no answer', () {
      final game = FutoshikiGame.fromSolution(
        _square4,
        inequalities: const [
          Inequality(smaller: Cell(0, 0), larger: Cell(0, 1)),
          Inequality(smaller: Cell(0, 1), larger: Cell(0, 0)),
        ],
      );

      expect(game.countSolutions(), 0);
    });
  });

  group('the generator', () {
    test('every puzzle has exactly one answer', () {
      // The failure this replaced: 44 of 80 puzzles were ambiguous.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = FutoshikiGame(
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

    test('every puzzle actually has inequalities', () {
      // Futoshiki without signs is a plain Latin square. Thinning the
      // signs before the given cells produced exactly that — measured,
      // zero signs survived — because the clues alone pinned the grid down
      // and so every sign looked removable.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = FutoshikiGame(
            difficulty: difficulty,
            random: Random(seed),
          );

          expect(
            game.inequalities,
            isNotEmpty,
            reason: '${difficulty.name} seed $seed has no signs',
          );
        }
      }
    });

    test('every surviving sign is doing work', () {
      // Removing any one of them must admit a second answer, otherwise
      // the puzzle is carrying dead weight.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 3; seed++) {
          final game = FutoshikiGame(
            difficulty: difficulty,
            random: Random(seed),
          );
          final solution = [
            for (var r = 0; r < game.size; r++)
              [for (var c = 0; c < game.size; c++) game.solutionAt(r, c)],
          ];
          final mask = [
            for (var r = 0; r < game.size; r++)
              [for (var c = 0; c < game.size; c++) game.isFixed(r, c)],
          ];

          for (final sign in game.inequalities) {
            final trimmed = FutoshikiGame.fromSolution(
              solution,
              inequalities: [
                for (final other in game.inequalities)
                  if (other != sign) other,
              ],
              given: mask,
            );

            expect(
              trimmed.hasUniqueSolution,
              isFalse,
              reason: '${difficulty.name} seed $seed: $sign is redundant',
            );
          }
        }
      }
    });

    test('the signs carry the puzzle, not the digits', () {
      // Only a handful of cells are given; the inequalities do the rest.
      for (final difficulty in Difficulty.values) {
        final game = FutoshikiGame(difficulty: difficulty, random: Random(1));
        final cells = game.size * game.size;

        expect(game.clueCount, lessThan(cells ~/ 3), reason: difficulty.name);
      }
    });

    test('the stored answer satisfies every sign', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = FutoshikiGame(
            difficulty: difficulty,
            random: Random(seed),
          );

          expect(
            game.solutionIsValid,
            isTrue,
            reason: '${difficulty.name} seed $seed',
          );
        }
      }
    });

    test('the solution is a Latin square', () {
      for (final difficulty in Difficulty.values) {
        final game = FutoshikiGame(difficulty: difficulty, random: Random(2));

        for (var i = 0; i < game.size; i++) {
          final row = [
            for (var c = 0; c < game.size; c++) game.solutionAt(i, c),
          ];
          final column = [
            for (var r = 0; r < game.size; r++) game.solutionAt(r, i),
          ];
          expect(row.toSet().length, game.size, reason: 'row $i');
          expect(column.toSet().length, game.size, reason: 'column $i');
        }
      }
    });

    test('signs only join neighbouring cells', () {
      for (final difficulty in Difficulty.values) {
        final game = FutoshikiGame(difficulty: difficulty, random: Random(3));

        for (final sign in game.inequalities) {
          final distance =
              (sign.smaller.row - sign.larger.row).abs() +
              (sign.smaller.col - sign.larger.col).abs();
          expect(distance, 1, reason: '$sign is not between neighbours');
        }
      }
    });

    test('the given cells alone never conflict', () {
      for (final difficulty in Difficulty.values) {
        final game = FutoshikiGame(difficulty: difficulty, random: Random(4));

        expect(game.duplicates, isEmpty);
        expect(game.brokenInequalities, isEmpty);
      }
    });

    test('a fresh puzzle is unsolved with no moves', () {
      final game = FutoshikiGame(random: Random(5));

      expect(game.moves, 0);
      expect(game.isSolved, isFalse);
      expect(game.emptyCount, greaterThan(0));
    });

    test('solving a generated puzzle wins', () {
      for (final difficulty in Difficulty.values) {
        final game = FutoshikiGame(difficulty: difficulty, random: Random(6));

        for (var r = 0; r < game.size; r++) {
          for (var c = 0; c < game.size; c++) {
            game.setValue(r, c, game.solutionAt(r, c));
          }
        }

        expect(game.isSolved, isTrue, reason: difficulty.name);
      }
    });

    test('different seeds give different puzzles', () {
      final a = FutoshikiGame(random: Random(1));
      final b = FutoshikiGame(random: Random(2));

      final sameSolution = [
        for (var r = 0; r < 4; r++)
          for (var c = 0; c < 4; c++) a.solutionAt(r, c) == b.solutionAt(r, c),
      ].every((same) => same);
      expect(sameSolution, isFalse);
    });

    test('a new puzzle replaces the board', () {
      final game = FutoshikiGame(random: Random(7));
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
      final game = FutoshikiGame(
        difficulty: Difficulty.easy,
        random: Random(8),
      );
      expect(game.size, 4);

      game.setDifficulty(Difficulty.hard);

      expect(game.difficulty, Difficulty.hard);
      expect(game.size, 6);
      expect(game.hasUniqueSolution, isTrue);
      expect(game.inequalities, isNotEmpty);
    });

    test('generating is quick enough for a button press', () {
      final stopwatch = Stopwatch()..start();
      for (var seed = 0; seed < 5; seed++) {
        FutoshikiGame(difficulty: Difficulty.hard, random: Random(seed));
      }
      stopwatch.stop();

      expect(
        stopwatch.elapsedMilliseconds,
        lessThan(4000),
        reason: 'five 6×6 puzzles should not take four seconds',
      );
    });

    test('each difficulty describes itself', () {
      expect(Difficulty.easy.summary, '4×4');
      expect(Difficulty.hard.summary, '6×6');
    });
  });

  group('reading the board', () {
    test('signBetween finds a sign either way round', () {
      const sign = Inequality(smaller: Cell(0, 0), larger: Cell(0, 1));
      final game = FutoshikiGame.fromSolution(
        _square4,
        inequalities: const [sign],
      );

      expect(game.signBetween(const Cell(0, 0), const Cell(0, 1)), sign);
      expect(game.signBetween(const Cell(0, 1), const Cell(0, 0)), sign);
      expect(game.signBetween(const Cell(1, 0), const Cell(1, 1)), isNull);
    });

    test('the sign list cannot be edited', () {
      final game = FutoshikiGame.fromSolution(_square4);

      expect(
        () => game.inequalities.add(
          const Inequality(smaller: Cell(0, 0), larger: Cell(0, 1)),
        ),
        throwsUnsupportedError,
      );
    });

    test('cells compare by value', () {
      expect(const Cell(1, 2), const Cell(1, 2));
      expect(const Cell(1, 2), isNot(const Cell(2, 1)));
      final cells = <Cell>{}
        ..add(const Cell(1, 2))
        ..add(Cell(1, 1 + 1));
      expect(cells.length, 1);
    });
  });
}
