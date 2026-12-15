// Tests for KenKen — exercises the REAL implementation from package:gamez.
// See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_30_kenken/logic.dart';

/// Fills the whole grid with the answer.
void _solve(KenKenGame game) => game.revealSolution();

void main() {
  group('the shipped puzzle was ambiguous', () {
    test('its board had two solutions and accepted only one', () {
      // The game hardcoded this 4x4 with a solution beneath it and compared
      // the player's grid against it cell by cell. The cages admit two
      // legal Latin squares, so a player could deduce a valid answer and be
      // told they were wrong.
      final shipped = KenKenGame.fromBoard(
        solution: const [
          [2, 1, 4, 3],
          [3, 4, 1, 2],
          [4, 3, 2, 1],
          [1, 2, 3, 4],
        ],
        cages: [
          Cage(cells: const [(0, 0), (0, 1)], target: 3, op: CageOp.add),
          Cage(cells: const [(0, 2), (1, 2)], target: 5, op: CageOp.add),
          Cage(cells: const [(0, 3), (1, 3)], target: 1, op: CageOp.subtract),
          Cage(cells: const [(1, 0), (2, 0)], target: 12, op: CageOp.multiply),
          Cage(cells: const [(1, 1)], target: 4, op: CageOp.given),
          Cage(cells: const [(2, 1), (2, 2)], target: 5, op: CageOp.add),
          Cage(cells: const [(2, 3), (3, 3)], target: 5, op: CageOp.add),
          Cage(cells: const [(3, 0), (3, 1)], target: 3, op: CageOp.add),
          Cage(cells: const [(3, 2)], target: 3, op: CageOp.given),
        ],
      );

      expect(
        shipped.countSolutions(limit: 5),
        2,
        reason: 'the shipped cages do not pin down one answer',
      );
    });
  });

  group('cages', () {
    test('a given cage holds its target', () {
      final cage = Cage(cells: const [(0, 0)], target: 3, op: CageOp.given);

      expect(cage.isSatisfiedBy([3]), isTrue);
      expect(cage.isSatisfiedBy([4]), isFalse);
    });

    test('addition sums the cells', () {
      final cage = Cage(
        cells: const [(0, 0), (0, 1)],
        target: 7,
        op: CageOp.add,
      );

      expect(cage.isSatisfiedBy([3, 4]), isTrue);
      expect(cage.isSatisfiedBy([2, 4]), isFalse);
    });

    test('multiplication multiplies the cells', () {
      final cage = Cage(
        cells: const [(0, 0), (0, 1), (0, 2)],
        target: 24,
        op: CageOp.multiply,
      );

      expect(cage.isSatisfiedBy([2, 3, 4]), isTrue);
      expect(cage.isSatisfiedBy([2, 2, 4]), isFalse);
    });

    test('subtraction ignores order', () {
      // A cage of 3 and 1 reads as 2− either way round.
      final cage = Cage(
        cells: const [(0, 0), (0, 1)],
        target: 2,
        op: CageOp.subtract,
      );

      expect(cage.isSatisfiedBy([3, 1]), isTrue);
      expect(cage.isSatisfiedBy([1, 3]), isTrue);
      expect(cage.isSatisfiedBy([3, 2]), isFalse);
    });

    test('division ignores order and must come out whole', () {
      final cage = Cage(
        cells: const [(0, 0), (0, 1)],
        target: 3,
        op: CageOp.divide,
      );

      expect(cage.isSatisfiedBy([6, 2]), isTrue);
      expect(cage.isSatisfiedBy([2, 6]), isTrue);
      expect(cage.isSatisfiedBy([5, 2]), isFalse);
    });

    test('a cage rejects the wrong number of values', () {
      final cage = Cage(
        cells: const [(0, 0), (0, 1)],
        target: 2,
        op: CageOp.subtract,
      );

      expect(cage.isSatisfiedBy([3]), isFalse);
      expect(cage.isSatisfiedBy([3, 1, 2]), isFalse);
    });

    test('the label shows the target and operator', () {
      expect(
        Cage(cells: const [(0, 0), (0, 1)], target: 7, op: CageOp.add).label,
        '7+',
      );
      expect(
        Cage(cells: const [(0, 0)], target: 3, op: CageOp.given).label,
        '3',
      );
    });

    test('cells cannot be modified through the getter', () {
      final cage = Cage(cells: const [(0, 0)], target: 3, op: CageOp.given);

      expect(() => cage.cells.add((1, 1)), throwsUnsupportedError);
    });
  });

  group('generation', () {
    test('deals a board at every level', () {
      for (final level in KenKenLevel.values) {
        final game = KenKenGame(level: level, random: Random(1));

        expect(game.size, level.size, reason: level.name);
        expect(game.cages, isNotEmpty, reason: level.name);
      }
    });

    test('every dealt board has exactly one solution', () {
      // The defect that shipped: a board with two answers.
      for (final level in KenKenLevel.values) {
        for (var seed = 0; seed < 8; seed++) {
          final game = KenKenGame(level: level, random: Random(seed));

          expect(
            game.countSolutions(limit: 3),
            1,
            reason: '${level.name} seed $seed is ambiguous',
          );
        }
      }
    });

    test('the answer is a Latin square', () {
      for (final level in KenKenLevel.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = KenKenGame(level: level, random: Random(seed));
          final n = game.size;

          for (var i = 0; i < n; i++) {
            final row = {for (var j = 0; j < n; j++) game.solutionAt((i, j))};
            final col = {for (var j = 0; j < n; j++) game.solutionAt((j, i))};

            expect(
              row,
              hasLength(n),
              reason: '${level.name} seed $seed: row $i repeats',
            );
            expect(
              col,
              hasLength(n),
              reason: '${level.name} seed $seed: column $i repeats',
            );
          }
        }
      }
    });

    test('every cage is satisfied by the answer', () {
      for (final level in KenKenLevel.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = KenKenGame(level: level, random: Random(seed));

          for (final cage in game.cages) {
            final values = [
              for (final cell in cage.cells) game.solutionAt(cell),
            ];
            expect(
              cage.isSatisfiedBy(values),
              isTrue,
              reason: '${level.name} seed $seed: ${cage.label} is wrong',
            );
          }
        }
      }
    });

    test('every cell belongs to exactly one cage', () {
      for (final level in KenKenLevel.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = KenKenGame(level: level, random: Random(seed));

          final seen = <Cell>{};
          for (final cage in game.cages) {
            for (final cell in cage.cells) {
              expect(
                seen.add(cell),
                isTrue,
                reason: '${level.name} seed $seed: $cell is in two cages',
              );
            }
          }

          expect(
            seen,
            hasLength(game.cellCount),
            reason: '${level.name} seed $seed: a cell is in no cage',
          );
        }
      }
    });

    test('cages are contiguous', () {
      // A cage split across the board could not be read as one group.
      for (final level in KenKenLevel.values) {
        final game = KenKenGame(level: level, random: Random(2));

        for (final cage in game.cages) {
          final remaining = cage.cells.toSet();
          final reached = <Cell>{remaining.first};
          final stack = [remaining.first];

          while (stack.isNotEmpty) {
            final cell = stack.removeLast();
            for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
              final next = (cell.$1 + dr, cell.$2 + dc);
              if (remaining.contains(next) && reached.add(next)) {
                stack.add(next);
              }
            }
          }

          expect(
            reached,
            hasLength(cage.cells.length),
            reason: '${level.name}: ${cage.label} is not contiguous',
          );
        }
      }
    });

    test('division cages always come out whole', () {
      for (final level in KenKenLevel.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = KenKenGame(level: level, random: Random(seed));

          for (final cage in game.cages) {
            if (cage.op != CageOp.divide) continue;

            final values = [
              for (final cell in cage.cells) game.solutionAt(cell),
            ];
            final hi = values.reduce(max);
            final lo = values.reduce(min);
            expect(
              hi % lo,
              0,
              reason: '${level.name} seed $seed: ${cage.label}',
            );
          }
        }
      }
    });

    test('a dealt board starts empty and unsolved', () {
      for (final level in KenKenLevel.values) {
        final game = KenKenGame(level: level, random: Random(3));

        expect(game.filledCount, 0, reason: level.name);
        expect(game.isSolved, isFalse, reason: level.name);
      }
    });

    test('is deterministic for a given seed', () {
      expect(
        KenKenGame(random: Random(4)).solution.toString(),
        KenKenGame(random: Random(4)).solution.toString(),
      );
    });

    test('different seeds deal different boards', () {
      final seen = <String>{};
      for (var seed = 0; seed < 10; seed++) {
        seen.add(KenKenGame(random: Random(seed)).solution.toString());
      }

      expect(seen.length, greaterThan(5));
    });

    test('the grid cannot be modified through the getter', () {
      final game = KenKenGame(random: Random(1));

      expect(() => game.solution[0][0] = 9, throwsUnsupportedError);
    });
  });

  group('cage geometry', () {
    test('the anchor is the top-left cell of a cage', () {
      final game = KenKenGame(random: Random(1));

      for (final cage in game.cages) {
        final anchors = cage.cells.where(game.isCageAnchor);
        expect(
          anchors,
          hasLength(1),
          reason: '${cage.label} should have one label position',
        );
      }
    });

    test('cells in the same cage are not a boundary', () {
      final game = KenKenGame(random: Random(1));
      final cage = game.cages.firstWhere((c) => c.size > 1);

      expect(game.isCageBoundary(cage.cells[0], cage.cells[1]), isFalse);
    });

    test('off-board neighbours are always a boundary', () {
      final game = KenKenGame(random: Random(1));

      expect(game.isCageBoundary((0, 0), (-1, 0)), isTrue);
    });
  });

  group('entering digits', () {
    test('a digit lands in a cell', () {
      final game = KenKenGame(random: Random(1));

      expect(game.enter((0, 0), 2), isTrue);
      expect(game.entryAt((0, 0)), 2);
      expect(game.filledCount, 1);
    });

    test('null clears a cell', () {
      final game = KenKenGame(random: Random(1));
      game.enter((0, 0), 2);

      expect(game.enter((0, 0), null), isTrue);
      expect(game.entryAt((0, 0)), isNull);
    });

    test('digits outside the range are refused', () {
      final game = KenKenGame(level: KenKenLevel.easy, random: Random(1));

      expect(game.enter((0, 0), 0), isFalse);
      expect(
        game.enter((0, 0), 5),
        isFalse,
        reason: 'a 4x4 board takes 1 to 4',
      );
      expect(game.filledCount, 0);
    });

    test('out-of-bounds cells are refused', () {
      final game = KenKenGame(random: Random(1));

      expect(game.enter((-1, 0), 1), isFalse);
      expect(game.enter((0, 99), 1), isFalse);
    });

    test('clear empties the grid', () {
      final game = KenKenGame(random: Random(1));
      _solve(game);

      game.clear();

      expect(game.filledCount, 0);
    });
  });

  group('conflicts', () {
    test('a repeated digit in a row is a conflict', () {
      final game = KenKenGame(random: Random(1));

      game.enter((0, 0), 1);
      game.enter((0, 1), 1);

      expect(game.isConflictAt((0, 0)), isTrue);
      expect(game.isConflictAt((0, 1)), isTrue);
    });

    test('a repeated digit in a column is a conflict', () {
      final game = KenKenGame(random: Random(1));

      game.enter((0, 0), 1);
      game.enter((1, 0), 1);

      expect(game.isConflictAt((0, 0)), isTrue);
    });

    test('a lone digit is not a conflict', () {
      final game = KenKenGame(random: Random(1));

      game.enter((0, 0), 1);

      expect(game.isConflictAt((0, 0)), isFalse);
    });

    test('an empty cell is never a conflict', () {
      final game = KenKenGame(random: Random(1));

      expect(game.isConflictAt((0, 0)), isFalse);
    });

    test('a part-filled cage is not broken', () {
      // The player is still working on it; flagging it would be noise.
      final game = KenKenGame(random: Random(1));
      final cage = game.cages.firstWhere((c) => c.size > 1);

      game.enter(cage.cells.first, 1);

      expect(game.isCageBroken(cage), isFalse);
      expect(game.isCageSatisfied(cage), isFalse);
    });

    test('a full correct cage is satisfied', () {
      final game = KenKenGame(random: Random(1));
      _solve(game);

      for (final cage in game.cages) {
        expect(game.isCageSatisfied(cage), isTrue, reason: cage.label);
        expect(game.isCageBroken(cage), isFalse, reason: cage.label);
      }
    });

    test('a full wrong cage is broken', () {
      final game = KenKenGame(random: Random(1));
      _solve(game);

      final cage = game.cages.firstWhere((c) => c.op != CageOp.given);
      final cell = cage.cells.first;
      final wrong = game.solutionAt(cell) == 1 ? 2 : 1;
      game.enter(cell, wrong);

      expect(game.isCageBroken(cage), isTrue);
    });
  });

  group('solving', () {
    test('the answer solves the board', () {
      for (final level in KenKenLevel.values) {
        final game = KenKenGame(level: level, random: Random(1));
        _solve(game);

        expect(game.isSolved, isTrue, reason: level.name);
      }
    });

    test('an empty board is not solved', () {
      final game = KenKenGame(random: Random(1));

      expect(game.isSolved, isFalse);
    });

    test('one wrong digit leaves it unsolved', () {
      final game = KenKenGame(random: Random(1));
      _solve(game);

      final wrong = game.solutionAt((0, 0)) == 1 ? 2 : 1;
      game.enter((0, 0), wrong);

      expect(game.isSolved, isFalse);
    });

    test('a blank cell leaves it unsolved', () {
      final game = KenKenGame(random: Random(1));
      _solve(game);

      game.enter((0, 0), null);

      expect(game.isSolved, isFalse);
    });
  });

  group('hints', () {
    test('a hint fills a cell', () {
      final game = KenKenGame(random: Random(1));

      expect(game.applyHint(), isTrue);
      expect(game.filledCount, 1);
    });

    test('repeated hints solve the board', () {
      for (final level in KenKenLevel.values) {
        final game = KenKenGame(level: level, random: Random(1));

        var guard = 0;
        while (game.applyHint() && guard++ < 200) {}

        expect(game.isSolved, isTrue, reason: level.name);
        expect(game.hint(), isNull, reason: level.name);
      }
    });

    test('a hint corrects a wrong digit', () {
      final game = KenKenGame(random: Random(1));
      _solve(game);

      const cell = (0, 0);
      final wrong = game.solutionAt(cell) == 1 ? 2 : 1;
      game.enter(cell, wrong);

      expect(game.hint(), cell);
      game.applyHint();
      expect(game.entryAt(cell), game.solutionAt(cell));
    });
  });

  group('restarting', () {
    test('newGame clears the grid', () {
      final game = KenKenGame(random: Random(1));
      _solve(game);

      game.newGame();

      expect(game.filledCount, 0);
      expect(game.isSolved, isFalse);
    });

    test('newGame deals a fresh board', () {
      final game = KenKenGame(random: Random(1));
      final seen = <String>{game.solution.toString()};

      for (var i = 0; i < 6; i++) {
        game.newGame();
        seen.add(game.solution.toString());
      }

      expect(seen.length, greaterThan(3));
    });
  });
}
