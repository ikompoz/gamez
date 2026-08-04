// Tests for the Picross-style 3D Slice — exercises the REAL implementation
// from package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_29_picross_3d/logic.dart';

/// Builds a shape from `#` and `.` rows.
List<List<bool>> _shape(List<String> rows) => [
      for (final row in rows) [for (final ch in row.split('')) ch == '#'],
    ];

void main() {
  group('the shipped puzzle was ambiguous', () {
    test('a 5-cell strip clue of [2,1] has three answers', () {
      // The game showed three *independent* 5-cell strips and accepted only
      // the stored filling of each. Every one had three valid answers, so a
      // player could deduce a legitimately correct strip and be told they
      // were wrong.
      //
      // Each strip is laid into row 0 of a 5x5 slice so the run-reading is
      // the real implementation's; the rest of the grid stays empty and
      // contributes nothing to that row's clue.
      final options = <String>{};

      for (var mask = 0; mask < 32; mask++) {
        final cells = [
          for (var i = 0; i < 5; i++) (mask >> i) & 1 == 1,
        ];

        final game = SliceGame.fromShape([
          cells,
          for (var r = 1; r < 5; r++) List<bool>.filled(5, false),
        ]);
        final runs = game.clueFor(LineAxis.row, 0).runs;

        if (runs.length == 2 && runs[0] == 2 && runs[1] == 1) {
          options.add(cells.map((v) => v ? '#' : '.').join());
        }
      }

      expect(options.length, greaterThan(1),
          reason: 'the shipped strip clue does not pin down one answer');
      expect(options, contains('##.#.'),
          reason: 'the stored answer is only one of them');
    });
  });

  group('clues', () {
    test('runs are read off the shape', () {
      final game = SliceGame.fromShape(_shape(const [
        '##.#',
        '....',
        '....',
        '....',
      ]));

      expect(game.clueFor(LineAxis.row, 0).runs, [2, 1]);
      expect(game.clueFor(LineAxis.row, 1).runs, isEmpty);
    });

    test('column runs read downward', () {
      final game = SliceGame.fromShape(_shape(const [
        '#...',
        '#...',
        '....',
        '#...',
      ]));

      expect(game.clueFor(LineAxis.column, 0).runs, [2, 1]);
    });

    test('a full line is one run', () {
      final game = SliceGame.fromShape(_shape(const [
        '####',
        '....',
        '....',
        '....',
      ]));

      expect(game.clueFor(LineAxis.row, 0).runs, [4]);
    });

    test('an empty line has no runs', () {
      final game = SliceGame.fromShape(_shape(const [
        '....',
        '....',
        '....',
        '....',
      ]));

      expect(game.clueFor(LineAxis.row, 0).runs, isEmpty);
      expect(game.clueFor(LineAxis.row, 0).total, 0);
    });

    test('total counts the filled cells of a line', () {
      final game = SliceGame.fromShape(_shape(const [
        '##.#',
        '....',
        '....',
        '....',
      ]));

      expect(game.clueFor(LineAxis.row, 0).total, 3);
    });

    test('there is one clue per row and column', () {
      final game = SliceGame(random: Random(1));

      expect(game.clues, hasLength(game.size * 2));
    });

    test('clues cannot be modified through the getter', () {
      final game = SliceGame(random: Random(1));

      expect(() => game.clues.first.runs.add(9), throwsUnsupportedError);
    });
  });

  group('solving', () {
    test('filling the shape solves it', () {
      final game = SliceGame.fromShape(_shape(const [
        '##.#',
        '.#..',
        '#..#',
        '....',
      ]));

      game.revealSolution();

      expect(game.isSolved, isTrue);
      expect(game.unsatisfiedLines, 0);
    });

    test('an empty board is not solved', () {
      final game = SliceGame.fromShape(_shape(const [
        '##.#',
        '.#..',
        '#..#',
        '....',
      ]));

      expect(game.isSolved, isFalse);
      expect(game.unsatisfiedLines, greaterThan(0));
    });

    test('solving is judged by the clues, not the stored shape', () {
      // The fix for the shipped behaviour, which accepted exactly one of
      // three valid strips.
      final game = SliceGame.fromShape(_shape(const [
        '#.',
        '.#',
      ]));

      game.revealSolution();
      expect(game.isSolved, isTrue);

      game.setMark((0, 0), CellMark.empty);
      expect(game.isSolved, isFalse,
          reason: 'row 0 no longer matches its clue');
    });

    test('a line with the right count but wrong gaps is unsatisfied', () {
      final game = SliceGame.fromShape(_shape(const [
        '##.#',
        '....',
        '....',
        '....',
      ]));

      // Same three cells, different arrangement: runs are [3], not [2,1].
      game.setMark((0, 0), CellMark.filled);
      game.setMark((0, 1), CellMark.filled);
      game.setMark((0, 2), CellMark.filled);

      expect(game.isLineSatisfied(LineAxis.row, 0), isFalse);
    });

    test('an overfilled line is flagged', () {
      final game = SliceGame.fromShape(_shape(const [
        '#...',
        '....',
        '....',
        '....',
      ]));

      game.setMark((0, 0), CellMark.filled);
      game.setMark((0, 1), CellMark.filled);

      expect(game.isLineOverfilled(LineAxis.row, 0), isTrue);
    });

    test('a correct line is not overfilled', () {
      final game = SliceGame.fromShape(_shape(const [
        '#...',
        '....',
        '....',
        '....',
      ]));

      game.setMark((0, 0), CellMark.filled);

      expect(game.isLineOverfilled(LineAxis.row, 0), isFalse);
      expect(game.isLineSatisfied(LineAxis.row, 0), isTrue);
    });
  });

  group('generation', () {
    test('deals a board at every level', () {
      for (final level in SliceLevel.values) {
        final game = SliceGame(level: level, random: Random(1));

        expect(game.size, level.size, reason: level.label);
        expect(game.requiredCount, greaterThan(0), reason: level.label);
      }
    });

    test('every dealt board has exactly one solution', () {
      // The defect that shipped: strips with three answers each.
      for (final level in SliceLevel.values) {
        for (var seed = 0; seed < 8; seed++) {
          final game = SliceGame(level: level, random: Random(seed));

          expect(game.countSolutions(limit: 3), 1,
              reason: '${level.label} seed $seed is ambiguous');
        }
      }
    });

    test('the stored shape satisfies its own clues', () {
      for (final level in SliceLevel.values) {
        for (var seed = 0; seed < 8; seed++) {
          final game = SliceGame(level: level, random: Random(seed));
          game.revealSolution();

          expect(game.isSolved, isTrue, reason: '${level.label} seed $seed');
        }
      }
    });

    test('a dealt board is neither empty nor full', () {
      // Either extreme is trivial to solve.
      for (final level in SliceLevel.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = SliceGame(level: level, random: Random(seed));
          final cells = level.size * level.size;

          expect(game.requiredCount, greaterThanOrEqualTo(level.size),
              reason: '${level.label} seed $seed is nearly empty');
          expect(game.requiredCount, lessThanOrEqualTo(cells - level.size),
              reason: '${level.label} seed $seed is nearly full');
        }
      }
    });

    test('a dealt board starts undecided', () {
      final game = SliceGame(random: Random(2));

      expect(game.filledCount, 0);
      expect(game.unknownCount, game.size * game.size);
      expect(game.isSolved, isFalse);
    });

    test('is deterministic for a given seed', () {
      expect(
        SliceGame(random: Random(4)).solution.toString(),
        SliceGame(random: Random(4)).solution.toString(),
      );
    });

    test('different seeds deal different boards', () {
      final seen = <String>{};
      for (var seed = 0; seed < 10; seed++) {
        seen.add(SliceGame(random: Random(seed)).solution.toString());
      }

      expect(seen.length, greaterThan(5));
    });

    test('the shape cannot be modified through the getter', () {
      final game = SliceGame(random: Random(1));

      expect(() => game.solution[0][0] = true, throwsUnsupportedError);
    });
  });

  group('marking', () {
    test('cycling steps unknown, filled, empty, unknown', () {
      final game = SliceGame(random: Random(1));

      expect(game.markAt((0, 0)), CellMark.unknown);
      game.cycle((0, 0));
      expect(game.markAt((0, 0)), CellMark.filled);
      game.cycle((0, 0));
      expect(game.markAt((0, 0)), CellMark.empty);
      game.cycle((0, 0));
      expect(game.markAt((0, 0)), CellMark.unknown);
    });

    test('an empty mark is not filled', () {
      final game = SliceGame(random: Random(1));

      game.setMark((0, 0), CellMark.empty);

      expect(game.isFilled((0, 0)), isFalse);
      expect(game.filledCount, 0);
    });

    test('out-of-bounds marks are refused', () {
      final game = SliceGame(random: Random(1));

      expect(game.cycle((-1, 0)), isFalse);
      expect(game.setMark((0, 99), CellMark.filled), isFalse);
    });

    test('clear resets the board', () {
      final game = SliceGame(random: Random(1));
      game.revealSolution();

      game.clear();

      expect(game.filledCount, 0);
      expect(game.unknownCount, game.size * game.size);
    });

    test('unknownCount falls as cells are decided', () {
      final game = SliceGame(random: Random(1));
      final before = game.unknownCount;

      game.setMark((0, 0), CellMark.empty);

      expect(game.unknownCount, before - 1);
    });
  });

  group('hints', () {
    test('a hint settles a cell', () {
      final game = SliceGame(random: Random(1));
      final before = game.unknownCount;

      expect(game.applyHint(), isTrue);
      expect(game.unknownCount, lessThan(before));
    });

    test('repeated hints solve the board', () {
      for (final level in SliceLevel.values) {
        final game = SliceGame(level: level, random: Random(1));

        var guard = 0;
        while (game.applyHint() && guard++ < 200) {}

        expect(game.isSolved, isTrue, reason: level.label);
        expect(game.hint(), isNull, reason: level.label);
      }
    });

    test('a hint corrects a wrong cell', () {
      final game = SliceGame(random: Random(1));
      game.revealSolution();

      // Flip one cell away from the answer.
      const cell = (0, 0);
      game.setMark(
        cell,
        game.solutionAt(cell) ? CellMark.empty : CellMark.filled,
      );

      expect(game.hint(), cell);
      game.applyHint();
      expect(game.isFilled(cell), game.solutionAt(cell));
    });

    test('revealSolution finishes the board', () {
      final game = SliceGame(random: Random(3));

      game.revealSolution();

      expect(game.isSolved, isTrue);
      expect(game.unknownCount, 0);
      expect(game.filledCount, game.requiredCount);
    });
  });

  group('restarting', () {
    test('newGame clears the marks', () {
      final game = SliceGame(random: Random(1));
      game.revealSolution();

      game.newGame();

      expect(game.filledCount, 0);
      expect(game.isSolved, isFalse);
    });

    test('newGame deals a fresh board', () {
      final game = SliceGame(random: Random(1));
      final seen = <String>{game.solution.toString()};

      for (var i = 0; i < 6; i++) {
        game.newGame();
        seen.add(game.solution.toString());
      }

      expect(seen.length, greaterThan(3));
    });
  });
}
