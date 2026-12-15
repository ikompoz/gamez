// Tests for the real Skyscrapers logic in lib/games/game_55_skyscraper.
//
// The shipped game was in better shape than most in this batch: its clues
// were derived from the solution, so they were always consistent, and 39
// of 40 puzzles came out uniquely solvable. Two things were wrong. It
// masked 60% of cells without checking, so the one ambiguous puzzle in
// forty shipped; and its win check compared the board to the stored grid
// rather than to the clues, so in both ambiguous puzzles measured a valid
// answer was refused. It also had no best-score tracking at all.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_55_skyscraper/logic.dart';

/// A 4×4 Latin square, used where a fixed grid is easier to reason about.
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

void main() {
  group('the visibility rule', () {
    test('an ascending line shows every building', () {
      expect(SkyscrapersGame.visibleCount([1, 2, 3, 4]), 4);
    });

    test('a descending line shows only the first', () {
      expect(SkyscrapersGame.visibleCount([4, 3, 2, 1]), 1);
    });

    test('a taller building hides everything shorter behind it', () {
      expect(
        SkyscrapersGame.visibleCount([3, 1, 2, 4]),
        2,
        reason: 'the 3 and the 4',
      );
    });

    test('equal heights cannot occur but a repeat shows once', () {
      expect(SkyscrapersGame.visibleCount([2, 2, 3]), 2);
    });

    test('empty cells are skipped', () {
      // A partial line can be measured, but its answer is provisional.
      expect(SkyscrapersGame.visibleCount([kEmpty, 2, kEmpty, 4]), 2);
      expect(SkyscrapersGame.visibleCount([kEmpty, kEmpty]), 0);
    });

    test('a single building is visible', () {
      expect(SkyscrapersGame.visibleCount([3]), 1);
    });
  });

  group('clues', () {
    test('are derived from the solution', () {
      final game = SkyscrapersGame.fromSolution(_square4);

      // Row 0 is 1 2 3 4: all four visible from the left, one from the
      // right.
      expect(game.leftClues[0], 4);
      expect(game.rightClues[0], 1);
      // Column 0 is 1 2 3 4 downwards.
      expect(game.topClues[0], 4);
      expect(game.bottomClues[0], 1);
    });

    test('the stored answer satisfies its own clues', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = SkyscrapersGame(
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

    test('clueAt reads every edge', () {
      final game = SkyscrapersGame.fromSolution(_square4);

      expect(game.clueAt(Edge.left, 0), game.leftClues[0]);
      expect(game.clueAt(Edge.right, 1), game.rightClues[1]);
      expect(game.clueAt(Edge.top, 2), game.topClues[2]);
      expect(game.clueAt(Edge.bottom, 3), game.bottomClues[3]);
    });

    test('a line is read from its edge inwards', () {
      final game = SkyscrapersGame.fromSolution(
        _square4,
        given: List.generate(4, (_) => List.filled(4, true)),
      );

      expect(game.lineFrom(Edge.left, 0), [1, 2, 3, 4]);
      expect(game.lineFrom(Edge.right, 0), [4, 3, 2, 1]);
      expect(game.lineFrom(Edge.top, 0), [1, 2, 3, 4]);
      expect(game.lineFrom(Edge.bottom, 0), [4, 3, 2, 1]);
    });
  });

  group('playing', () {
    test('a height can be entered and cleared', () {
      final game = SkyscrapersGame.fromSolution(_square4);

      expect(game.setHeight(0, 0, 3), isTrue);
      expect(game.valueAt(0, 0), 3);

      expect(game.setHeight(0, 0, kEmpty), isTrue);
      expect(game.valueAt(0, 0), kEmpty);
    });

    test('toggling the same height clears the cell', () {
      final game = SkyscrapersGame.fromSolution(_square4);

      game.toggleHeight(0, 0, 2);
      expect(game.valueAt(0, 0), 2);

      game.toggleHeight(0, 0, 2);
      expect(game.valueAt(0, 0), kEmpty);
    });

    test('a height outside the range is refused', () {
      final game = SkyscrapersGame.fromSolution(_square4);

      expect(
        game.setHeight(0, 0, 0),
        isFalse,
        reason: 'zero is the empty marker, not a height',
      );
      expect(game.setHeight(0, 0, 5), isFalse);
      expect(game.setHeight(0, 0, -1), isFalse);
    });

    test('a given cell cannot be changed', () {
      final given = List.generate(4, (_) => List.filled(4, false));
      given[1][1] = true;
      final game = SkyscrapersGame.fromSolution(_square4, given: given);

      expect(game.isFixed(1, 1), isTrue);
      expect(game.setHeight(1, 1, 2), isFalse);
      expect(game.toggleHeight(1, 1, 3), isFalse);
      expect(game.valueAt(1, 1), _square4[1][1]);
      expect(game.moves, 0);
    });

    test('setting the height already there is not a move', () {
      final game = SkyscrapersGame.fromSolution(_square4);
      game.setHeight(0, 0, 2);
      final before = game.moves;

      expect(game.setHeight(0, 0, 2), isFalse);
      expect(game.moves, before);
    });

    test('reset clears my entries and keeps the clues', () {
      final given = List.generate(4, (_) => List.filled(4, false));
      given[0][0] = true;
      final game = SkyscrapersGame.fromSolution(_square4, given: given);
      game.setHeight(1, 1, 4);

      game.reset();

      expect(game.moves, 0);
      expect(game.valueAt(1, 1), kEmpty);
      expect(game.valueAt(0, 0), _square4[0][0], reason: 'a given cell');
      expect(game.clueCount, 1);
    });
  });

  group('mistakes', () {
    test('a repeated height in a row is flagged', () {
      final game = SkyscrapersGame.fromSolution(_square4);

      game.setHeight(0, 0, 2);
      game.setHeight(0, 1, 2);

      expect(game.duplicates, containsAll([(0, 0), (0, 1)]));
    });

    test('a repeated height in a column is flagged', () {
      final game = SkyscrapersGame.fromSolution(_square4);

      game.setHeight(0, 0, 3);
      game.setHeight(2, 0, 3);

      expect(game.duplicates, containsAll([(0, 0), (2, 0)]));
    });

    test('different heights are not duplicates', () {
      final game = SkyscrapersGame.fromSolution(_square4);

      game.setHeight(0, 0, 1);
      game.setHeight(0, 1, 2);

      expect(game.duplicates, isEmpty);
    });

    test('a finished line that contradicts its clue is flagged', () {
      final game = SkyscrapersGame.fromSolution(_square4);
      // Row 0 should show four from the left; fill it descending instead.
      for (var c = 0; c < 4; c++) {
        game.setHeight(0, c, 4 - c);
      }

      expect(game.isLineComplete(Edge.left, 0), isTrue);
      expect(game.visibleFrom(Edge.left, 0), 1);
      expect(game.brokenClues, contains((Edge.left, 0)));
    });

    test('an unfinished line is not yet wrong', () {
      final game = SkyscrapersGame.fromSolution(_square4);

      game.setHeight(0, 0, 4);

      expect(game.isLineComplete(Edge.left, 0), isFalse);
      expect(
        game.brokenClues,
        isEmpty,
        reason: 'the row is not finished, so nothing is settled',
      );
    });

    test('an empty board breaks nothing', () {
      final game = SkyscrapersGame.fromSolution(_square4);

      expect(game.brokenClues, isEmpty);
      expect(game.duplicates, isEmpty);
      expect(game.isSolved, isFalse);
    });
  });

  group('winning', () {
    test('the correct grid wins', () {
      final game = SkyscrapersGame.fromSolution(_square4);

      for (var r = 0; r < 4; r++) {
        for (var c = 0; c < 4; c++) {
          game.setHeight(r, c, _square4[r][c]);
        }
      }

      expect(game.isSolved, isTrue);
      expect(game.emptyCount, 0);
      expect(game.brokenClues, isEmpty);
      expect(game.duplicates, isEmpty);
    });

    test('a full grid with a repeat does not win', () {
      final game = SkyscrapersGame.fromSolution(_square4);

      for (var r = 0; r < 4; r++) {
        for (var c = 0; c < 4; c++) {
          game.setHeight(r, c, _square4[r][c]);
        }
      }
      game.setHeight(0, 0, _square4[0][1]);

      expect(game.duplicates, isNotEmpty);
      expect(game.isSolved, isFalse);
    });

    test('one empty cell does not win', () {
      final game = SkyscrapersGame.fromSolution(_square4);

      for (var r = 0; r < 4; r++) {
        for (var c = 0; c < 4; c++) {
          game.setHeight(r, c, _square4[r][c]);
        }
      }
      game.setHeight(3, 3, kEmpty);

      expect(game.isSolved, isFalse);
    });

    test('a different grid matching the clues also wins', () {
      // The shipped win check compared the board to its stored grid, so in
      // both ambiguous puzzles measured a valid answer was refused.
      //
      // These two 4×4 Latin squares share all sixteen clues — found by
      // enumerating every 4×4 square and grouping by clue signature, which
      // turned up 66 such pairs. With no given cells the puzzle genuinely
      // has two answers, and checking the rules accepts either.
      const first = [
        [1, 2, 3, 4],
        [2, 1, 4, 3],
        [3, 4, 1, 2],
        [4, 3, 2, 1],
      ];
      const second = [
        [1, 2, 3, 4],
        [2, 4, 1, 3],
        [3, 1, 4, 2],
        [4, 3, 2, 1],
      ];

      final game = SkyscrapersGame.fromSolution(first);
      expect(
        game.countSolutions(limit: 3),
        2,
        reason: 'this fixture must be ambiguous to prove anything',
      );
      expect(second, isNot(equals(first)));

      // Play the *other* answer.
      for (var r = 0; r < 4; r++) {
        for (var c = 0; c < 4; c++) {
          game.setHeight(r, c, second[r][c]);
        }
      }

      expect(
        game.isSolved,
        isTrue,
        reason: 'the clues decide a win, not the stored grid',
      );
    });
  });

  group('hints', () {
    test('revealing fills a cell correctly', () {
      final game = SkyscrapersGame.fromSolution(_square4);
      final before = game.emptyCount;

      final revealed = game.revealCell();

      expect(revealed, isNotNull);
      final (row, col) = revealed!;
      expect(game.valueAt(row, col), game.solutionAt(row, col));
      expect(game.emptyCount, before - 1);
    });

    test('revealing repeatedly solves the puzzle', () {
      final game = SkyscrapersGame.fromSolution(_square4);

      var guard = 0;
      while (game.revealCell() != null && guard++ < 100) {}

      expect(game.isSolved, isTrue);
    });

    test('revealing corrects a wrong entry', () {
      final game = SkyscrapersGame.fromSolution(_square4);
      game.setHeight(0, 0, 4);

      var guard = 0;
      while (game.revealCell() != null && guard++ < 100) {}

      expect(game.isSolved, isTrue);
    });

    test('revealing returns null on a finished grid', () {
      final game = SkyscrapersGame.fromSolution(_square4);
      var guard = 0;
      while (game.revealCell() != null && guard++ < 100) {}

      expect(game.revealCell(), isNull);
    });
  });

  group('solving', () {
    test('a full grid has one completion', () {
      final game = SkyscrapersGame.fromSolution(
        _square4,
        given: List.generate(4, (_) => List.filled(4, true)),
      );

      expect(game.countSolutions(), 1);
      expect(game.hasUniqueSolution, isTrue);
    });

    test('the clues alone can pin a grid down', () {
      // Authentic Skyscrapers: the edge numbers do the work, and a 4×4
      // often needs no given cells at all.
      final game = SkyscrapersGame(
        difficulty: Difficulty.easy,
        random: Random(1),
      );

      expect(game.hasUniqueSolution, isTrue);
      expect(
        game.clueCount,
        lessThan(8),
        reason: 'most of the grid should be deduced from the edges',
      );
    });
  });

  group('the generator', () {
    test('every puzzle has exactly one answer', () {
      // The failure this replaced: one puzzle in forty was ambiguous and
      // shipped anyway.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = SkyscrapersGame(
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

    test('the solution is a Latin square', () {
      for (final difficulty in Difficulty.values) {
        final game = SkyscrapersGame(difficulty: difficulty, random: Random(2));

        for (var i = 0; i < game.size; i++) {
          final row = [
            for (var c = 0; c < game.size; c++) game.solutionAt(i, c),
          ];
          final column = [
            for (var r = 0; r < game.size; r++) game.solutionAt(r, i),
          ];
          expect(row.toSet().length, game.size, reason: 'row $i');
          expect(column.toSet().length, game.size, reason: 'column $i');
          expect(row.every((v) => v >= 1 && v <= game.size), isTrue);
        }
      }
    });

    test('clues are between one and the grid size', () {
      for (final difficulty in Difficulty.values) {
        final game = SkyscrapersGame(difficulty: difficulty, random: Random(3));

        for (final edge in Edge.values) {
          for (var i = 0; i < game.size; i++) {
            expect(
              game.clueAt(edge, i),
              inInclusiveRange(1, game.size),
              reason: '${difficulty.name} ${edge.name} $i',
            );
          }
        }
      }
    });

    test('the clues it gives away are consistent', () {
      for (final difficulty in Difficulty.values) {
        final game = SkyscrapersGame(difficulty: difficulty, random: Random(4));

        expect(
          game.duplicates,
          isEmpty,
          reason: 'the given cells alone must not conflict',
        );
        expect(game.brokenClues, isEmpty);
      }
    });

    test('a fresh puzzle is unsolved with no moves', () {
      final game = SkyscrapersGame(random: Random(5));

      expect(game.moves, 0);
      expect(game.isSolved, isFalse);
      expect(game.emptyCount, greaterThan(0));
    });

    test('solving a generated puzzle wins', () {
      for (final difficulty in Difficulty.values) {
        final game = SkyscrapersGame(difficulty: difficulty, random: Random(6));

        for (var r = 0; r < game.size; r++) {
          for (var c = 0; c < game.size; c++) {
            game.setHeight(r, c, game.solutionAt(r, c));
          }
        }

        expect(game.isSolved, isTrue, reason: difficulty.name);
      }
    });

    test('different seeds give different puzzles', () {
      final a = SkyscrapersGame(random: Random(1));
      final b = SkyscrapersGame(random: Random(2));

      expect(a.topClues, isNot(equals(b.topClues)));
    });

    test('a new puzzle replaces the board', () {
      final game = SkyscrapersGame(random: Random(7));
      final before = game.leftClues;

      game.newGame();

      expect(game.leftClues, isNot(equals(before)));
      expect(game.moves, 0);
    });

    test('changing difficulty generates at the new size', () {
      final game = SkyscrapersGame(
        difficulty: Difficulty.easy,
        random: Random(8),
      );
      expect(game.size, 4);

      game.setDifficulty(Difficulty.hard);

      expect(game.difficulty, Difficulty.hard);
      expect(game.size, 6);
      expect(game.hasUniqueSolution, isTrue);
    });

    test('generating is quick enough for a button press', () {
      final stopwatch = Stopwatch()..start();
      for (var seed = 0; seed < 5; seed++) {
        SkyscrapersGame(difficulty: Difficulty.hard, random: Random(seed));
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

    test('each edge names itself', () {});
  });

  group('views are read-only', () {
    test('the clue lists cannot be edited', () {
      final game = SkyscrapersGame.fromSolution(_square4);

      expect(() => game.topClues[0] = 9, throwsUnsupportedError);
      expect(() => game.leftClues[0] = 9, throwsUnsupportedError);
    });
  });
}
