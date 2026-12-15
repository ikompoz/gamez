// Tests for the real Calcudoku logic in lib/games/game_59_calcudoku.
//
// Calcudoku is KenKen, so the rules, generator and solver are reused from
// KenKenGame (game 30) rather than written a second time. The version
// this replaces called itself "KenKen lite" in its own comment and
// reimplemented the whole thing — badly in two measured ways. It never
// checked that a puzzle had one answer: **~25% were ambiguous**, some
// with three. And nearly half its cages were single cells, handing the
// player a quarter to a third of the grid outright.
//
// What this file covers is that the reuse is real: the shared engine is
// reached, it enforces the rules, and Calcudoku's own labelling and
// storage are distinct.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_59_calcudoku/logic.dart';

/// Brute-force count of grids satisfying the Latin rule and every cage.
int countSolutions(KenKenGame game, {int limit = 3}) {
  final n = game.size;
  final board = List.generate(n, (_) => List.filled(n, 0));

  for (final cage in game.cages) {
    if (cage.op != CageOp.given) continue;
    final cell = cage.cells.first;
    board[cell.$1][cell.$2] = cage.target;
  }

  var found = 0;

  void place(int position) {
    if (found >= limit) return;
    if (position == n * n) {
      for (final cage in game.cages) {
        final values = [for (final cell in cage.cells) board[cell.$1][cell.$2]];
        if (!cage.isSatisfiedBy(values)) return;
      }
      found++;
      return;
    }

    final row = position ~/ n;
    final col = position % n;
    if (board[row][col] != 0) {
      place(position + 1);
      return;
    }

    for (var digit = 1; digit <= n; digit++) {
      var ok = true;
      for (var i = 0; i < n; i++) {
        if (board[row][i] == digit || board[i][col] == digit) {
          ok = false;
          break;
        }
      }
      if (!ok) continue;
      board[row][col] = digit;
      place(position + 1);
      board[row][col] = 0;
      if (found >= limit) return;
    }
  }

  place(0);
  return found;
}

void main() {
  group('the cage label', () {
    test('Calcudoku writes the operator first', () {
      // The "slight visual differentiation" the two games are meant to
      // have: KenKen reads 12+, Calcudoku reads +12.
      final cage = Cage(
        cells: const [(0, 0), (0, 1)],
        target: 12,
        op: CageOp.add,
      );

      expect(calcudokuCageLabel(cage), '+12');
      expect(cage.label, '12+', reason: 'KenKen writes it the other way');
    });

    test('every operator reads the same way round', () {
      for (final op in [
        CageOp.add,
        CageOp.subtract,
        CageOp.multiply,
        CageOp.divide,
      ]) {
        final cage = Cage(cells: const [(0, 0), (0, 1)], target: 6, op: op);

        expect(calcudokuCageLabel(cage), '${op.symbol}6', reason: op.name);
      }
    });

    test('a single-cell cage is just its digit', () {
      final cage = Cage(cells: const [(0, 0)], target: 3, op: CageOp.given);

      expect(
        calcudokuCageLabel(cage),
        '3',
        reason: 'no operator to write either way',
      );
    });
  });

  group('the shared engine', () {
    test('a puzzle is generated at every level', () {
      for (final level in KenKenLevel.values) {
        final game = newCalcudokuGame(level: level, random: Random(1));

        expect(game.size, level.size, reason: level.name);
        expect(game.cages, isNotEmpty);
        expect(game.isSolved, isFalse);
      }
    });

    test('every puzzle has exactly one answer', () {
      // The failure this replaced: ~25% of puzzles were ambiguous, some
      // with three answers. Game 30's generator retries until the count
      // is one, which is what reuse brings for free.
      for (final level in [KenKenLevel.easy, KenKenLevel.medium]) {
        for (var seed = 0; seed < 8; seed++) {
          final game = newCalcudokuGame(level: level, random: Random(seed));

          expect(
            countSolutions(game),
            1,
            reason: '${level.name} seed $seed is ambiguous',
          );
        }
      }
    });

    test('single-cell cages are rationed', () {
      // The failure this replaced: nearly half the cages were single
      // cells, giving away a quarter to a third of the grid. A board that
      // hands over its answers is not a puzzle.
      for (final level in KenKenLevel.values) {
        for (var seed = 0; seed < 10; seed++) {
          final game = newCalcudokuGame(level: level, random: Random(seed));

          var given = 0;
          for (final cage in game.cages) {
            if (cage.op == CageOp.given) given++;
          }

          expect(
            given * 100 / game.cellCount,
            lessThan(40),
            reason: '${level.name} seed $seed gives away too much',
          );
        }
      }
    });

    test('the solution is a Latin square', () {
      for (final level in KenKenLevel.values) {
        final game = newCalcudokuGame(level: level, random: Random(2));

        for (var i = 0; i < game.size; i++) {
          final row = [
            for (var c = 0; c < game.size; c++) game.solutionAt((i, c)),
          ];
          final column = [
            for (var r = 0; r < game.size; r++) game.solutionAt((r, i)),
          ];
          expect(row.toSet().length, game.size, reason: 'row $i');
          expect(column.toSet().length, game.size, reason: 'column $i');
          expect(row.every((v) => v >= 1 && v <= game.size), isTrue);
        }
      }
    });

    test('every cage is satisfied by the solution', () {
      for (final level in KenKenLevel.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = newCalcudokuGame(level: level, random: Random(seed));

          for (final cage in game.cages) {
            final values = [
              for (final cell in cage.cells) game.solutionAt(cell),
            ];
            expect(
              cage.isSatisfiedBy(values),
              isTrue,
              reason:
                  '${level.name} seed $seed: '
                  '${calcudokuCageLabel(cage)}',
            );
          }
        }
      }
    });

    test('every cell belongs to exactly one cage', () {
      for (final level in KenKenLevel.values) {
        final game = newCalcudokuGame(level: level, random: Random(3));

        final covered = <Cell>{};
        for (final cage in game.cages) {
          for (final cell in cage.cells) {
            expect(covered.add(cell), isTrue, reason: '$cell is in two cages');
          }
        }
        expect(covered.length, game.cellCount);
      }
    });

    test('cages are connected groups of one to four cells', () {
      for (final level in KenKenLevel.values) {
        final game = newCalcudokuGame(level: level, random: Random(4));

        for (final cage in game.cages) {
          expect(cage.size, inInclusiveRange(1, 4));

          // Walk the group; every cell must be reachable orthogonally.
          final cells = cage.cells.toSet();
          final seen = <Cell>{cells.first};
          final stack = <Cell>[cells.first];
          while (stack.isNotEmpty) {
            final (row, col) = stack.removeLast();
            for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
              final next = (row + dr, col + dc);
              if (!cells.contains(next) || !seen.add(next)) continue;
              stack.add(next);
            }
          }
          expect(
            seen.length,
            cage.size,
            reason: 'a cage must be one connected group',
          );
        }
      }
    });
  });

  group('playing', () {
    test('a digit can be entered and cleared', () {
      final game = newCalcudokuGame(random: Random(5));

      expect(game.enter((0, 0), 1), isTrue);
      expect(game.entryAt((0, 0)), 1);

      expect(game.enter((0, 0), null), isTrue);
      expect(game.entryAt((0, 0)), isNull);
    });

    test('a repeated digit in a row is a conflict', () {
      final game = newCalcudokuGame(random: Random(6));

      game.enter((0, 0), 1);
      game.enter((0, 1), 1);

      expect(game.isConflictAt((0, 0)), isTrue);
      expect(game.isConflictAt((0, 1)), isTrue);
    });

    test('filling in the solution wins', () {
      for (final level in KenKenLevel.values) {
        final game = newCalcudokuGame(level: level, random: Random(7));

        for (var r = 0; r < game.size; r++) {
          for (var c = 0; c < game.size; c++) {
            game.enter((r, c), game.solutionAt((r, c)));
          }
        }

        expect(game.isSolved, isTrue, reason: level.name);
      }
    });

    test('a wrong digit does not win', () {
      final game = newCalcudokuGame(random: Random(8));

      for (var r = 0; r < game.size; r++) {
        for (var c = 0; c < game.size; c++) {
          game.enter((r, c), game.solutionAt((r, c)));
        }
      }
      final wrong = game.solutionAt((0, 0)) % game.size + 1;
      game.enter((0, 0), wrong);

      expect(game.isSolved, isFalse);
    });

    test('clear empties the board', () {
      final game = newCalcudokuGame(random: Random(9));
      game.enter((0, 0), 1);
      expect(game.filledCount, greaterThan(0));

      game.clear();

      expect(game.filledCount, 0);
    });

    test('a hint fills a cell correctly', () {
      final game = newCalcudokuGame(random: Random(10));

      final hinted = game.hint();

      expect(hinted, isNotNull);
      expect(game.applyHint(), isTrue);
      expect(game.entryAt(hinted!), game.solutionAt(hinted));
    });

    test('hints solve the puzzle', () {
      final game = newCalcudokuGame(random: Random(11));

      var guard = 0;
      while (game.applyHint() && guard++ < 100) {}

      expect(game.isSolved, isTrue);
    });
  });

  group('storage', () {
    test('Calcudoku keeps its own best scores', () {
      // The two games share a screen, so their scores must not share
      // storage.
      expect(kCalcudokuBestScorePrefix, 'game_59_bestscore');
      expect(kCalcudokuBestScorePrefix, isNot('game_30_bestscore'));
    });
  });
}
