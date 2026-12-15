// Tests for Magic Square — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_32_magic_square/logic.dart';

/// Every 3×3 magic square of 1–9, found by brute force.
///
/// Written independently of the game so the generator can be checked
/// against it rather than against itself.
List<List<int>> _allThreeByThree() {
  final results = <List<int>>[];

  void permute(List<int> chosen, List<int> left) {
    if (left.isEmpty) {
      if (MagicSquareGame.isMagic(chosen)) results.add(List.of(chosen));
      return;
    }
    for (var i = 0; i < left.length; i++) {
      permute(
        [...chosen, left[i]],
        [...left.sublist(0, i), ...left.sublist(i + 1)],
      );
    }
  }

  permute([], [1, 2, 3, 4, 5, 6, 7, 8, 9]);
  return results;
}

void main() {
  group('magic squares', () {
    test('there are exactly eight 3x3 magic squares', () {
      // All eight are rotations and reflections of one another, which is
      // why the generator can cover them with symmetries alone.
      expect(_allThreeByThree(), hasLength(8));
    });

    test('the generator covers every 3x3 magic square', () {
      final expected = _allThreeByThree().map((s) => s.toString()).toSet();

      final produced = <String>{};
      for (var seed = 0; seed < 60; seed++) {
        produced.add(
          MagicSquareGame(
            level: MagicLevel.three,
            random: Random(seed),
          ).solution.toString(),
        );
      }

      expect(produced, expected);
    });

    test('isMagic accepts a real square', () {
      expect(MagicSquareGame.isMagic([2, 7, 6, 9, 5, 1, 4, 3, 8]), isTrue);
    });

    test('isMagic rejects a wrong sum', () {
      expect(MagicSquareGame.isMagic([2, 7, 6, 9, 5, 4, 1, 3, 8]), isFalse);
    });

    test('isMagic rejects a repeated number', () {
      expect(MagicSquareGame.isMagic([2, 7, 6, 9, 5, 1, 4, 3, 2]), isFalse);
    });

    test('isMagic rejects a non-square length', () {
      expect(MagicSquareGame.isMagic([1, 2, 3, 4, 5]), isFalse);
    });

    test('the magic constant is right for each size', () {
      // n(n²+1)/2 — 15 for 3×3, 34 for 4×4.
      expect(MagicLevel.three.magicConstant, 15);
      expect(MagicLevel.four.magicConstant, 34);
    });
  });

  group('generation', () {
    test('deals a magic square at every level', () {
      for (final level in MagicLevel.values) {
        for (var seed = 0; seed < 20; seed++) {
          final game = MagicSquareGame(level: level, random: Random(seed));

          expect(
            MagicSquareGame.isMagic(game.solution),
            isTrue,
            reason: '${level.label} seed $seed is not magic',
          );
        }
      }
    });

    test('the 4x4 transformations preserve the magic property', () {
      // Row and column swaps are applied to vary the board; they are only
      // safe if every line still sums to 34, so that is checked directly
      // rather than assumed.
      for (var seed = 0; seed < 60; seed++) {
        final game = MagicSquareGame(
          level: MagicLevel.four,
          random: Random(seed),
        );

        expect(
          MagicSquareGame.isMagic(game.solution),
          isTrue,
          reason: 'seed $seed broke the square',
        );
      }
    });

    test('4x4 deals more than the eight symmetries', () {
      // Rotations and reflections alone give eight boards; the swaps are
      // what make the puzzle worth replaying.
      final seen = <String>{};
      for (var seed = 0; seed < 60; seed++) {
        seen.add(
          MagicSquareGame(
            level: MagicLevel.four,
            random: Random(seed),
          ).solution.toString(),
        );
      }

      expect(seen.length, greaterThan(8));
    });

    test('every number 1 to n squared appears once', () {
      for (final level in MagicLevel.values) {
        final game = MagicSquareGame(level: level, random: Random(1));

        expect(
          game.solution.toSet(),
          hasLength(game.cellCount),
          reason: level.label,
        );
        for (var n = 1; n <= game.cellCount; n++) {
          expect(game.solution, contains(n), reason: '${level.label}: $n');
        }
      }
    });

    test('some cells are given and the rest are empty', () {
      for (final level in MagicLevel.values) {
        final game = MagicSquareGame(level: level, random: Random(2));

        expect(game.givens, isNotEmpty, reason: level.label);
        expect(
          game.givens.length,
          lessThan(game.cellCount),
          reason: '${level.label} gave the whole board away',
        );

        for (var i = 0; i < game.cellCount; i++) {
          if (game.isGiven(i)) {
            expect(game.valueAt(i), game.solution[i], reason: level.label);
          } else {
            expect(game.valueAt(i), isNull, reason: level.label);
          }
        }
      }
    });

    test('a dealt board is not already solved', () {
      for (final level in MagicLevel.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = MagicSquareGame(level: level, random: Random(seed));

          expect(game.isSolved, isFalse, reason: '${level.label} seed $seed');
        }
      }
    });

    test('is deterministic for a given seed', () {
      expect(
        MagicSquareGame(random: Random(9)).solution,
        MagicSquareGame(random: Random(9)).solution,
      );
    });

    test('the grid cannot be modified through the getter', () {
      final game = MagicSquareGame(random: Random(1));

      expect(() => game.grid[0] = 5, throwsUnsupportedError);
      expect(() => game.solution[0] = 5, throwsUnsupportedError);
    });
  });

  group('placing numbers', () {
    test('a number lands in an empty cell', () {
      final game = MagicSquareGame.fromSolution(const [
        2,
        7,
        6,
        9,
        5,
        1,
        4,
        3,
        8,
      ]);

      expect(game.place(0, 5), isTrue);
      expect(game.valueAt(0), 5);
      expect(game.placedCount, 1);
    });

    test('null clears a cell', () {
      final game = MagicSquareGame.fromSolution(const [
        2,
        7,
        6,
        9,
        5,
        1,
        4,
        3,
        8,
      ]);
      game.place(0, 5);

      expect(game.place(0, null), isTrue);
      expect(game.valueAt(0), isNull);
    });

    test('a number already on the board moves', () {
      // Each number appears once, so placing it again lifts it from where
      // it was — which is what dragging a tile means.
      final game = MagicSquareGame.fromSolution(const [
        2,
        7,
        6,
        9,
        5,
        1,
        4,
        3,
        8,
      ]);

      game.place(0, 5);
      game.place(4, 5);

      expect(game.valueAt(0), isNull);
      expect(game.valueAt(4), 5);
      expect(game.placedCount, 1);
    });

    test('a given cell cannot be changed', () {
      final game = MagicSquareGame.fromSolution(
        const [2, 7, 6, 9, 5, 1, 4, 3, 8],
        givens: const {0},
      );

      expect(game.place(0, 9), isFalse);
      expect(game.valueAt(0), 2);
    });

    test('a number held by a given cell cannot be moved', () {
      final game = MagicSquareGame.fromSolution(
        const [2, 7, 6, 9, 5, 1, 4, 3, 8],
        givens: const {0},
      );

      // 2 sits in the given cell 0; it cannot be taken from there.
      expect(game.place(4, 2), isFalse);
      expect(game.valueAt(0), 2);
      expect(game.valueAt(4), isNull);
    });

    test('numbers outside the range are refused', () {
      final game = MagicSquareGame.fromSolution(const [
        2,
        7,
        6,
        9,
        5,
        1,
        4,
        3,
        8,
      ]);

      expect(game.place(0, 0), isFalse);
      expect(game.place(0, 10), isFalse);
      expect(game.placedCount, 0);
    });

    test('out-of-bounds cells are refused', () {
      final game = MagicSquareGame.fromSolution(const [
        2,
        7,
        6,
        9,
        5,
        1,
        4,
        3,
        8,
      ]);

      expect(game.place(-1, 1), isFalse);
      expect(game.place(99, 1), isFalse);
    });

    test('remaining numbers exclude what is placed', () {
      final game = MagicSquareGame.fromSolution(const [
        2,
        7,
        6,
        9,
        5,
        1,
        4,
        3,
        8,
      ]);

      expect(game.remainingNumbers, [1, 2, 3, 4, 5, 6, 7, 8, 9]);

      game.place(0, 5);

      expect(game.remainingNumbers, isNot(contains(5)));
      expect(game.remainingNumbers, hasLength(8));
    });

    test('clear keeps the givens', () {
      final game = MagicSquareGame(random: Random(1));
      final givens = game.givens;
      game.revealSolution();

      game.clear();

      for (var i = 0; i < game.cellCount; i++) {
        if (givens.contains(i)) {
          expect(game.valueAt(i), isNotNull, reason: 'given $i was cleared');
        } else {
          expect(game.valueAt(i), isNull);
        }
      }
    });
  });

  group('lines', () {
    test('rows, columns and diagonals read correctly', () {
      final game = MagicSquareGame.fromSolution(const [
        2,
        7,
        6,
        9,
        5,
        1,
        4,
        3,
        8,
      ]);
      game.revealSolution();

      expect(game.rowAt(0), [2, 7, 6]);
      expect(game.columnAt(0), [2, 9, 4]);
      expect(game.mainDiagonal, [2, 5, 8]);
      expect(game.antiDiagonal, [6, 5, 4]);
    });

    test('a complete correct line is satisfied', () {
      final game = MagicSquareGame.fromSolution(const [
        2,
        7,
        6,
        9,
        5,
        1,
        4,
        3,
        8,
      ]);
      game.revealSolution();

      expect(game.isLineSatisfied(game.rowAt(0)), isTrue);
      expect(game.isLineBroken(game.rowAt(0)), isFalse);
    });

    test('a complete wrong line is broken', () {
      final game = MagicSquareGame.fromSolution(const [
        2,
        7,
        6,
        9,
        5,
        1,
        4,
        3,
        8,
      ]);

      game.place(0, 1);
      game.place(1, 2);
      game.place(2, 3);

      expect(game.isLineBroken(game.rowAt(0)), isTrue);
      expect(game.isLineSatisfied(game.rowAt(0)), isFalse);
    });

    test('a part-filled line is neither', () {
      // The player is still working on it; flagging it would be noise.
      final game = MagicSquareGame.fromSolution(const [
        2,
        7,
        6,
        9,
        5,
        1,
        4,
        3,
        8,
      ]);

      game.place(0, 1);

      expect(game.isLineBroken(game.rowAt(0)), isFalse);
      expect(game.isLineSatisfied(game.rowAt(0)), isFalse);
      expect(game.sumOf(game.rowAt(0)), isNull);
    });

    test('satisfiedLines counts the finished lines', () {
      final game = MagicSquareGame.fromSolution(const [
        2,
        7,
        6,
        9,
        5,
        1,
        4,
        3,
        8,
      ]);

      expect(game.satisfiedLines, 0);

      game.revealSolution();

      expect(game.satisfiedLines, game.lineCount);
      expect(game.lineCount, 8, reason: '3 rows, 3 columns, 2 diagonals');
    });
  });

  group('solving', () {
    test('the answer solves the board', () {
      for (final level in MagicLevel.values) {
        final game = MagicSquareGame(level: level, random: Random(1));
        game.revealSolution();

        expect(game.isSolved, isTrue, reason: level.label);
      }
    });

    test('any valid magic square counts, not just the dealt one', () {
      // Judged by the rules rather than a stored answer. A 3x3 dealt with
      // three givens is ambiguous about 5% of the time, and every
      // completion of it is a legitimate magic square.
      final game = MagicSquareGame.fromSolution(const [
        2,
        7,
        6,
        9,
        5,
        1,
        4,
        3,
        8,
      ]);

      // A different one of the eight, placed by hand.
      const other = [4, 9, 2, 3, 5, 7, 8, 1, 6];
      for (var i = 0; i < other.length; i++) {
        game.place(i, other[i]);
      }

      expect(game.isSolved, isTrue);
    });

    test('an incomplete board is not solved', () {
      final game = MagicSquareGame(random: Random(1));

      expect(game.isSolved, isFalse);
    });

    test('a full board with a wrong line is not solved', () {
      final game = MagicSquareGame.fromSolution(const [
        2,
        7,
        6,
        9,
        5,
        1,
        4,
        3,
        8,
      ]);

      for (var i = 0; i < 9; i++) {
        game.place(i, i + 1);
      }

      expect(game.placedCount, 9);
      expect(game.isSolved, isFalse);
    });
  });

  group('hints', () {
    test('a hint fills a cell', () {
      final game = MagicSquareGame(random: Random(1));
      final before = game.placedCount;

      expect(game.applyHint(), isTrue);
      expect(game.placedCount, before + 1);
    });

    test('repeated hints solve the board', () {
      for (final level in MagicLevel.values) {
        final game = MagicSquareGame(level: level, random: Random(1));

        var guard = 0;
        while (game.applyHint() && guard++ < 40) {}

        expect(game.isSolved, isTrue, reason: level.label);
        expect(game.hint(), isNull, reason: level.label);
      }
    });

    test('a hint never targets a given', () {
      final game = MagicSquareGame(random: Random(1));

      expect(game.givens.contains(game.hint()), isFalse);
    });
  });

  group('restarting', () {
    test('newGame deals a fresh board', () {
      final game = MagicSquareGame(level: MagicLevel.four, random: Random(1));
      final seen = <String>{game.solution.toString()};

      for (var i = 0; i < 8; i++) {
        game.newGame();
        seen.add(game.solution.toString());
      }

      expect(seen.length, greaterThan(2));
    });

    test('newGame clears what the player placed', () {
      final game = MagicSquareGame(random: Random(1));
      game.revealSolution();

      game.newGame();

      expect(game.isSolved, isFalse);
      expect(game.placedCount, game.givens.length);
    });
  });
}
