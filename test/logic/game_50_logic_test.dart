// Tests for the real Binary Puzzle logic in lib/games/game_50_binary_puzzle.
//
// The shipped generator blanked 40% of a solved grid at random with no
// uniqueness check. Measured over 40 puzzles per size, 25% of the 6×6
// boards and 35% of the 8×8 boards had more than one solution — which
// turns a deduction puzzle into a guessing game. Its fallback board, used
// if generation failed, was a checkerboard: every other row identical, so
// it broke the very rule the player is asked to satisfy.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_50_binary_puzzle/logic.dart';

/// A solved 6×6 grid obeying every rule.
///
/// Taken from the generator and checked through [BinaryPuzzleGame.conflicts]
/// rather than written by hand — my first attempt had columns 2 and 5
/// identical, which is exactly the rule this fixture exists to satisfy.
const _solved6 = ['101001', '011010', '010101', '100101', '101010', '010110'];

void main() {
  group('rules', () {
    test('a solved grid has no conflicts', () {
      final game = BinaryPuzzleGame.fromRows(_solved6);

      expect(game.conflicts(), isEmpty);
      expect(game.isSolved, isTrue);
    });

    test('three in a row across is a conflict', () {
      final game = BinaryPuzzleGame.fromRows(const [
        '000...',
        '......',
        '......',
        '......',
        '......',
        '......',
      ]);

      final flagged = game.conflicts();

      expect(flagged, contains((0, 0)));
      expect(flagged, contains((0, 1)));
      expect(flagged, contains((0, 2)));
    });

    test('three in a column is a conflict', () {
      final game = BinaryPuzzleGame.fromRows(const [
        '1.....',
        '1.....',
        '1.....',
        '......',
        '......',
        '......',
      ]);

      final flagged = game.conflicts();

      expect(flagged, contains((0, 0)));
      expect(flagged, contains((1, 0)));
      expect(flagged, contains((2, 0)));
    });

    test('two in a row is fine', () {
      final game = BinaryPuzzleGame.fromRows(const [
        '00....',
        '......',
        '......',
        '......',
        '......',
        '......',
      ]);

      expect(game.conflicts(), isEmpty);
    });

    test('too many of one value in a row is a conflict', () {
      // Four 1s in a six-wide row, where three of each is the limit.
      final game = BinaryPuzzleGame.fromRows(const [
        '110110',
        '......',
        '......',
        '......',
        '......',
        '......',
      ]);

      expect(game.conflicts(), isNotEmpty);
    });

    test('too many of one value in a column is a conflict', () {
      final game = BinaryPuzzleGame.fromRows(const [
        '0.....',
        '0.....',
        '1.....',
        '0.....',
        '1.....',
        '0.....',
      ]);

      expect(game.conflicts(), contains((0, 0)));
    });

    test('a balanced row with no run of three is fine', () {
      final game = BinaryPuzzleGame.fromRows(const [
        '101001',
        '......',
        '......',
        '......',
        '......',
        '......',
      ]);

      expect(game.conflicts(), isEmpty);
    });

    test('two identical complete rows are a conflict', () {
      final game = BinaryPuzzleGame.fromRows(const [
        '101001',
        '101001',
        '......',
        '......',
        '......',
        '......',
      ]);

      final flagged = game.conflicts();

      expect(flagged, contains((0, 0)));
      expect(flagged, contains((1, 0)));
    });

    test('two identical complete columns are a conflict', () {
      // Columns 0 and 1 hold the same six values.
      final game = BinaryPuzzleGame.fromRows(const [
        '00....',
        '00....',
        '11....',
        '00....',
        '11....',
        '11....',
      ]);

      expect(game.conflicts(), isNotEmpty);
    });

    test('half-filled rows that match so far are not a conflict', () {
      // The player has not finished them, so nothing is wrong yet.
      final game = BinaryPuzzleGame.fromRows(const [
        '01....',
        '01....',
        '......',
        '......',
        '......',
        '......',
      ]);

      expect(game.conflicts(), isEmpty);
    });

    test('a checkerboard breaks the duplicate-row rule', () {
      // The shipped fallback board, used whenever generation failed.
      final game = BinaryPuzzleGame.fromRows(const [
        '010101',
        '101010',
        '010101',
        '101010',
        '010101',
        '101010',
      ]);

      expect(
        game.conflicts(),
        isNotEmpty,
        reason: 'alternating rows repeat, so this was never a valid board',
      );
      expect(game.isSolved, isFalse);
    });

    test('an unfinished grid is never solved', () {
      final game = BinaryPuzzleGame.fromRows(const [
        '10100.',
        '011010',
        '010101',
        '100101',
        '101010',
        '010110',
      ]);

      expect(game.emptyCount, 1);
      expect(game.isSolved, isFalse);
    });
  });

  group('playing', () {
    test('a cell cycles empty, zero, one, empty', () {
      final game = BinaryPuzzleGame.fromRows(const [
        '......',
        '......',
        '......',
        '......',
        '......',
        '......',
      ]);

      expect(game.valueAt(0, 0), kEmpty);
      game.cycleCell(0, 0);
      expect(game.valueAt(0, 0), 0);
      game.cycleCell(0, 0);
      expect(game.valueAt(0, 0), 1);
      game.cycleCell(0, 0);
      expect(game.valueAt(0, 0), kEmpty);
    });

    test('a clue cannot be changed', () {
      final game = BinaryPuzzleGame.fromRows(const [
        '1.....',
        '......',
        '......',
        '......',
        '......',
        '......',
      ]);

      expect(game.isFixed(0, 0), isTrue);
      expect(game.cycleCell(0, 0), isFalse);
      expect(game.setCell(0, 0, 0), isFalse);
      expect(game.valueAt(0, 0), 1);
      expect(game.moves, 0);
    });

    test('setCell writes a value directly', () {
      final game = BinaryPuzzleGame(random: Random(1));
      final empty = _firstEmpty(game);

      expect(game.setCell(empty.$1, empty.$2, 1), isTrue);
      expect(game.valueAt(empty.$1, empty.$2), 1);
    });

    test('setting the value a cell already holds is not a move', () {
      final game = BinaryPuzzleGame(random: Random(2));
      final empty = _firstEmpty(game);
      game.setCell(empty.$1, empty.$2, 1);
      final before = game.moves;

      expect(game.setCell(empty.$1, empty.$2, 1), isFalse);
      expect(game.moves, before);
    });

    test('each change counts as a move', () {
      final game = BinaryPuzzleGame(random: Random(3));
      final empty = _firstEmpty(game);

      game.cycleCell(empty.$1, empty.$2);
      game.cycleCell(empty.$1, empty.$2);

      expect(game.moves, 2);
    });

    test('reset clears the player cells but keeps the clues', () {
      final game = BinaryPuzzleGame(random: Random(4));
      final clues = game.clueCount;
      final empty = _firstEmpty(game);
      game.cycleCell(empty.$1, empty.$2);

      game.reset();

      expect(game.moves, 0);
      expect(game.clueCount, clues);
      expect(game.valueAt(empty.$1, empty.$2), kEmpty);
      expect(game.emptyCount, game.size * game.size - clues);
    });
  });

  group('the answer', () {
    test('filling in the solution wins', () {
      final game = BinaryPuzzleGame(random: Random(5));

      for (var r = 0; r < game.size; r++) {
        for (var c = 0; c < game.size; c++) {
          game.setCell(r, c, game.solutionAt(r, c));
        }
      }

      expect(game.isSolved, isTrue);
      expect(game.conflicts(), isEmpty);
      expect(game.emptyCount, 0);
    });

    test('the clues agree with the answer', () {
      for (var seed = 0; seed < 8; seed++) {
        final game = BinaryPuzzleGame(random: Random(seed));

        for (var r = 0; r < game.size; r++) {
          for (var c = 0; c < game.size; c++) {
            if (!game.isFixed(r, c)) continue;
            expect(
              game.valueAt(r, c),
              game.solutionAt(r, c),
              reason: 'seed $seed clue at $r,$c',
            );
          }
        }
      }
    });

    test('matchesSolution spots a wrong entry', () {
      final game = BinaryPuzzleGame(random: Random(6));
      final empty = _firstEmpty(game);

      game.setCell(empty.$1, empty.$2, game.solutionAt(empty.$1, empty.$2));
      expect(game.matchesSolution, isTrue);

      game.setCell(empty.$1, empty.$2, 1 - game.solutionAt(empty.$1, empty.$2));
      expect(game.matchesSolution, isFalse);
    });

    test('revealCell fills a cell correctly', () {
      final game = BinaryPuzzleGame(random: Random(7));
      final before = game.emptyCount;

      final revealed = game.revealCell();

      expect(revealed, isNotNull);
      final (row, col) = revealed!;
      expect(game.valueAt(row, col), game.solutionAt(row, col));
      expect(game.emptyCount, before - 1);
    });

    test('revealing repeatedly finishes the puzzle', () {
      final game = BinaryPuzzleGame(random: Random(8));

      var guard = 0;
      while (game.revealCell() != null && guard++ < 200) {}

      expect(game.isSolved, isTrue);
    });

    test('revealCell corrects a wrong entry', () {
      final game = BinaryPuzzleGame(random: Random(9));
      final empty = _firstEmpty(game);
      game.setCell(empty.$1, empty.$2, 1 - game.solutionAt(empty.$1, empty.$2));

      var guard = 0;
      while (game.revealCell() != null && guard++ < 200) {}

      expect(game.matchesSolution, isTrue);
      expect(game.isSolved, isTrue);
    });

    test('revealCell returns null on a finished board', () {
      final game = BinaryPuzzleGame(random: Random(10));
      var guard = 0;
      while (game.revealCell() != null && guard++ < 200) {}

      expect(game.revealCell(), isNull);
    });
  });

  group('counting completions', () {
    test('a solved grid completes exactly one way', () {
      final grid = [
        for (final line in _solved6)
          [for (final ch in line.split('')) int.parse(ch)],
      ];

      expect(BinaryPuzzleGame.countCompletions(grid, 6), 1);
    });

    test('an empty grid completes many ways', () {
      final grid = List.generate(6, (_) => List.filled(6, kEmpty));

      expect(BinaryPuzzleGame.countCompletions(grid, 6, limit: 2), 2);
    });

    test('an impossible grid completes no ways', () {
      // Three 1s in a row cannot be part of any valid board.
      final grid = List.generate(6, (_) => List.filled(6, kEmpty));
      grid[0][0] = 1;
      grid[0][1] = 1;
      grid[0][2] = 1;

      expect(BinaryPuzzleGame.countCompletions(grid, 6), 0);
    });

    test('a starved budget reports exhaustion, not a wrong count', () {
      // An unbudgeted count has no useful worst case: digging one 10×10
      // puzzle took 81 seconds before this existed. Running out must be
      // distinguishable from finding nothing.
      final grid = List.generate(10, (_) => List.filled(10, kEmpty));

      expect(
        BinaryPuzzleGame.countCompletions(grid, 10, maxSteps: 5),
        BinaryPuzzleGame.exhausted,
      );
      expect(BinaryPuzzleGame.exhausted, isNot(0));
    });
  });

  group('generating', () {
    test('every puzzle has exactly one answer', () {
      // The failure this replaced: 25% of easy boards and 35% of medium
      // ones had several solutions.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = BinaryPuzzleGame(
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

    test('the stored answer obeys every rule', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = BinaryPuzzleGame(
            difficulty: difficulty,
            random: Random(seed),
          );

          for (var r = 0; r < game.size; r++) {
            for (var c = 0; c < game.size; c++) {
              game.setCell(r, c, game.solutionAt(r, c));
            }
          }

          expect(
            game.conflicts(),
            isEmpty,
            reason: '${difficulty.name} seed $seed has an invalid answer',
          );
        }
      }
    });

    test('leaves enough blanks to be a puzzle', () {
      for (final difficulty in Difficulty.values) {
        final game = BinaryPuzzleGame(
          difficulty: difficulty,
          random: Random(1),
        );
        final cells = game.size * game.size;

        expect(
          game.clueCount,
          lessThan(cells ~/ 2),
          reason: '${difficulty.name} gives away too much',
        );
        expect(game.clueCount, greaterThan(0));
      }
    });

    test('a fresh puzzle has no moves and matches its clues', () {
      final game = BinaryPuzzleGame(random: Random(11));

      expect(game.moves, 0);
      expect(game.matchesSolution, isTrue);
      expect(game.isSolved, isFalse);
      expect(
        game.conflicts(),
        isEmpty,
        reason: 'the clues alone should never conflict',
      );
    });

    test('harder settings give bigger grids', () {
      expect(
        BinaryPuzzleGame(difficulty: Difficulty.easy, random: Random(1)).size,
        6,
      );
      expect(
        BinaryPuzzleGame(difficulty: Difficulty.medium, random: Random(1)).size,
        8,
      );
      expect(
        BinaryPuzzleGame(difficulty: Difficulty.hard, random: Random(1)).size,
        10,
      );
    });

    test('every grid size is even so rows can balance', () {
      for (final difficulty in Difficulty.values) {
        expect(difficulty.size.isEven, isTrue, reason: difficulty.name);
      }
    });

    test('different seeds give different puzzles', () {
      final a = BinaryPuzzleGame(random: Random(1));
      final b = BinaryPuzzleGame(random: Random(2));

      var differences = 0;
      for (var r = 0; r < a.size; r++) {
        for (var c = 0; c < a.size; c++) {
          if (a.solutionAt(r, c) != b.solutionAt(r, c)) differences++;
        }
      }

      expect(differences, greaterThan(4));
    });

    test('a new game replaces the puzzle', () {
      final game = BinaryPuzzleGame(random: Random(12));
      final before = [
        for (var r = 0; r < game.size; r++)
          for (var c = 0; c < game.size; c++) game.solutionAt(r, c),
      ];
      game.cycleCell(_firstEmpty(game).$1, _firstEmpty(game).$2);

      game.newGame();

      final after = [
        for (var r = 0; r < game.size; r++)
          for (var c = 0; c < game.size; c++) game.solutionAt(r, c),
      ];
      expect(after, isNot(equals(before)));
      expect(game.moves, 0);
    });

    test('changing difficulty generates at the new size', () {
      final game = BinaryPuzzleGame(random: Random(13));

      game.setDifficulty(Difficulty.hard);

      expect(game.difficulty, Difficulty.hard);
      expect(game.size, 10);
      expect(game.hasUniqueSolution, isTrue);
    });

    test('generating is quick enough for a button press', () {
      // Before the clue floor and the wall-clock budget, one hard puzzle
      // took 81 seconds and the median 5.
      final stopwatch = Stopwatch()..start();
      for (var seed = 0; seed < 4; seed++) {
        BinaryPuzzleGame(difficulty: Difficulty.hard, random: Random(seed));
      }
      stopwatch.stop();

      expect(
        stopwatch.elapsedMilliseconds,
        lessThan(4000),
        reason: 'four hard puzzles should not take four seconds',
      );
    });

    test('never hands out a board that breaks its own rules', () {
      // The shipped fallback was a checkerboard, whose rows all repeat.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = BinaryPuzzleGame(
            difficulty: difficulty,
            random: Random(seed),
          );

          final rows = <String>{};
          final cols = <String>{};
          for (var i = 0; i < game.size; i++) {
            expect(
              rows.add(
                [
                  for (var c = 0; c < game.size; c++) game.solutionAt(i, c),
                ].join(),
              ),
              isTrue,
              reason: '${difficulty.name} seed $seed row $i repeats',
            );
            expect(
              cols.add(
                [
                  for (var r = 0; r < game.size; r++) game.solutionAt(r, i),
                ].join(),
              ),
              isTrue,
              reason: '${difficulty.name} seed $seed column $i repeats',
            );
          }
        }
      }
    });
  });
}

/// The first empty cell on the board.
(int, int) _firstEmpty(BinaryPuzzleGame game) {
  for (var r = 0; r < game.size; r++) {
    for (var c = 0; c < game.size; c++) {
      if (!game.isFixed(r, c)) return (r, c);
    }
  }
  throw StateError('no empty cell');
}
