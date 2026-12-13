// Tests for Kakuro — exercises the REAL implementation from package:gamez.
// See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_23_kakuro/boards.dart';
import 'package:gamez/games/game_23_kakuro/logic.dart';

/// Fills every square with the answer.
void _solve(KakuroGame game) {
  for (final entry in game.solution.entries) {
    game.enter(entry.key, entry.value);
  }
}

void main() {
  group('board data', () {
    test('there are several boards', () {
      expect(kKakuroBoards.length, greaterThanOrEqualTo(8));
    });

    test('every board is rectangular', () {
      for (var i = 0; i < kKakuroBoards.length; i++) {
        final board = kKakuroBoards[i];
        final width = board.first.length;

        for (final row in board) {
          expect(row.length, width, reason: 'board $i is ragged');
        }
      }
    });

    test('every square is a digit or a block', () {
      for (var i = 0; i < kKakuroBoards.length; i++) {
        for (final row in kKakuroBoards[i]) {
          expect(
            RegExp(r'^[1-9#]+$').hasMatch(row),
            isTrue,
            reason: 'board $i: "$row"',
          );
        }
      }
    });

    test('the frame is solid', () {
      // Every run needs a clue square above or to its left, so the top row
      // and left column must be blocks.
      for (var i = 0; i < kKakuroBoards.length; i++) {
        final board = kKakuroBoards[i];

        expect(
          board.first.split('').every((ch) => ch == '#'),
          isTrue,
          reason: 'board $i has an open top row',
        );
        expect(
          board.every((row) => row[0] == '#'),
          isTrue,
          reason: 'board $i has an open left column',
        );
      }
    });

    test('boards are distinct', () {
      final seen = kKakuroBoards.map((b) => b.join('/')).toSet();
      expect(seen, hasLength(kKakuroBoards.length));
    });
  });

  group('runs', () {
    test('runs are between two and nine squares', () {
      // Digits cannot repeat within a run, so a tenth square is impossible;
      // a one-square run would just state its own answer.
      for (var i = 0; i < kKakuroBoards.length; i++) {
        final game = KakuroGame(boardIndex: i);

        for (final run in game.runs) {
          expect(run.length, lessThanOrEqualTo(9), reason: 'board $i');
          expect(
            run.length,
            greaterThanOrEqualTo(2),
            reason: 'board $i has a one-square run',
          );
        }
      }
    });

    test('every entry square belongs to a clued run', () {
      // A square in no run is constrained by nothing and could hold any
      // digit, which would make the board ambiguous by construction.
      for (var i = 0; i < kKakuroBoards.length; i++) {
        final game = KakuroGame(boardIndex: i);
        final covered = {for (final run in game.runs) ...run.cells};

        for (final cell in game.solution.keys) {
          expect(covered, contains(cell), reason: 'board $i: $cell is loose');
        }
      }
    });

    test('every run sums to its clue', () {
      for (var i = 0; i < kKakuroBoards.length; i++) {
        final game = KakuroGame(boardIndex: i);

        for (final run in game.runs) {
          final total = run.cells
              .map((c) => game.solutionAt(c)!)
              .fold<int>(0, (a, b) => a + b);

          expect(total, run.sum, reason: 'board $i: a clue is wrong');
        }
      }
    });

    test('no digit repeats within a run', () {
      for (var i = 0; i < kKakuroBoards.length; i++) {
        final game = KakuroGame(boardIndex: i);

        for (final run in game.runs) {
          final digits = run.cells.map((c) => game.solutionAt(c)!).toList();
          expect(
            digits.toSet(),
            hasLength(digits.length),
            reason: 'board $i: a run repeats a digit',
          );
        }
      }
    });

    test('every solution digit is 1 to 9', () {
      for (var i = 0; i < kKakuroBoards.length; i++) {
        final game = KakuroGame(boardIndex: i);

        for (final digit in game.solution.values) {
          expect(digit, inInclusiveRange(1, 9), reason: 'board $i');
        }
      }
    });
  });

  group('uniqueness', () {
    test('every shipped board has exactly one solution', () {
      // The point of the whole exercise. A Kakuro with two answers cannot
      // be deduced, only guessed at. This re-runs the search that selected
      // these boards, so a bad edit to the data cannot slip through.
      for (var i = 0; i < kKakuroBoards.length; i++) {
        final game = KakuroGame(boardIndex: i);

        expect(
          game.countSolutions(limit: 3),
          1,
          reason: 'board $i does not have a unique answer',
        );
      }
    });

    test('the stored solution is the one the solver accepts', () {
      for (var i = 0; i < kKakuroBoards.length; i++) {
        final game = KakuroGame(boardIndex: i);
        _solve(game);

        expect(game.isSolved, isTrue, reason: 'board $i');
      }
    });
  });

  group('dealing', () {
    test('a dealt board starts empty', () {
      final game = KakuroGame(random: Random(1));

      expect(game.filledCount, 0);
      expect(game.isSolved, isFalse);
      expect(game.remaining, game.entryCount);
    });

    test('is deterministic for a given seed', () {
      expect(
        KakuroGame(random: Random(4)).solution,
        KakuroGame(random: Random(4)).solution,
      );
    });

    test('different seeds deal different boards', () {
      final seen = <String>{};
      for (var seed = 0; seed < 20; seed++) {
        seen.add(KakuroGame(random: Random(seed)).solution.toString());
      }

      expect(seen.length, greaterThan(3));
    });

    test('boardIndex clamps out-of-range values', () {
      final game = KakuroGame(boardIndex: kKakuroBoards.length + 5);

      expect(game.entryCount, greaterThan(0));
    });

    test('newGame clears entries', () {
      final game = KakuroGame(boardIndex: 0);
      _solve(game);

      game.newGame();

      expect(game.filledCount, 0);
      expect(game.isSolved, isFalse);
    });

    test('the grid cannot be modified through the getter', () {
      final game = KakuroGame(boardIndex: 0);

      expect(() => game.kinds[0][0] = CellKind.entry, throwsUnsupportedError);
    });
  });

  group('entering digits', () {
    test('a digit lands in an entry square', () {
      final game = KakuroGame(boardIndex: 0);
      final cell = game.solution.keys.first;

      expect(game.enter(cell, 5), isTrue);
      expect(game.entryAt(cell), 5);
      expect(game.filledCount, 1);
    });

    test('null clears a square', () {
      final game = KakuroGame(boardIndex: 0);
      final cell = game.solution.keys.first;
      game.enter(cell, 5);

      expect(game.enter(cell, null), isTrue);
      expect(game.entryAt(cell), isNull);
      expect(game.filledCount, 0);
    });

    test('digits outside 1-9 are refused', () {
      final game = KakuroGame(boardIndex: 0);
      final cell = game.solution.keys.first;

      expect(game.enter(cell, 0), isFalse);
      expect(game.enter(cell, 10), isFalse);
      expect(game.filledCount, 0);
    });

    test('block squares cannot be filled', () {
      final game = KakuroGame(boardIndex: 0);

      Cell? block;
      for (var r = 0; r < game.rows && block == null; r++) {
        for (var c = 0; c < game.cols; c++) {
          if (game.kindAt((r, c)) != CellKind.entry) {
            block = (r, c);
            break;
          }
        }
      }

      expect(block, isNotNull);
      expect(game.enter(block!, 5), isFalse);
    });

    test('out-of-bounds squares are refused', () {
      final game = KakuroGame(boardIndex: 0);

      expect(game.enter((-1, 0), 5), isFalse);
      expect(game.enter((0, 99), 5), isFalse);
    });

    test('clear empties the board', () {
      final game = KakuroGame(boardIndex: 0);
      _solve(game);

      game.clear();

      expect(game.filledCount, 0);
    });

    test('revealAll fills the answer', () {
      final game = KakuroGame(boardIndex: 0);

      game.revealAll();

      expect(game.isSolved, isTrue);
    });
  });

  group('conflicts', () {
    test('an empty square is never a conflict', () {
      final game = KakuroGame(boardIndex: 0);

      expect(game.isConflictAt(game.solution.keys.first), isFalse);
    });

    test('a repeated digit in a run is a conflict', () {
      final game = KakuroGame(boardIndex: 0);
      final run = game.runs.firstWhere((r) => r.length >= 2);

      game.enter(run.cells[0], 3);
      game.enter(run.cells[1], 3);

      expect(game.isConflictAt(run.cells[0]), isTrue);
      expect(game.isConflictAt(run.cells[1]), isTrue);
    });

    test('overshooting the sum is a conflict', () {
      final game = KakuroGame(boardIndex: 0);
      final run = game.runs.firstWhere((r) => r.length == 2 && r.sum < 17);

      game.enter(run.cells[0], 9);
      game.enter(run.cells[1], 8);

      expect(
        game.isConflictAt(run.cells[0]) || game.isConflictAt(run.cells[1]),
        isTrue,
      );
    });

    test('a partially filled run is not a conflict', () {
      // The player is still working on it; flagging it would be noise.
      final game = KakuroGame(boardIndex: 0);
      final run = game.runs.firstWhere((r) => r.length >= 2);

      game.enter(run.cells[0], game.solutionAt(run.cells[0])!);

      expect(game.isConflictAt(run.cells[0]), isFalse);
    });

    test('the correct solution has no conflicts', () {
      for (var i = 0; i < kKakuroBoards.length; i++) {
        final game = KakuroGame(boardIndex: i);
        _solve(game);

        for (final cell in game.solution.keys) {
          expect(
            game.isConflictAt(cell),
            isFalse,
            reason: 'board $i: $cell flagged wrongly',
          );
        }
      }
    });

    test('a block square is never a conflict', () {
      final game = KakuroGame(boardIndex: 0);

      expect(game.isConflictAt((0, 0)), isFalse);
    });
  });

  group('solving', () {
    test('filling every square correctly wins', () {
      final game = KakuroGame(boardIndex: 0);

      _solve(game);

      expect(game.isSolved, isTrue);
      expect(game.remaining, 0);
    });

    test('one wrong digit leaves it unsolved', () {
      final game = KakuroGame(boardIndex: 0);
      _solve(game);

      final cell = game.solution.keys.first;
      game.enter(cell, game.solutionAt(cell) == 9 ? 1 : 9);

      expect(game.isSolved, isFalse);
    });

    test('a blank square leaves it unsolved', () {
      final game = KakuroGame(boardIndex: 0);
      _solve(game);

      game.enter(game.solution.keys.first, null);

      expect(game.isSolved, isFalse);
    });
  });

  test('a board can be built from its rows', () {
    final g = KakuroGame.fromRows(kKakuroBoards.first);
    expect(g.rows, kKakuroBoards.first.length);
    expect(g.countSolutions(), 1);
  });
}
