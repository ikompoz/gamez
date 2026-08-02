// Tests for Nonogram — exercises the REAL implementation from package:gamez.
// See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_08_nonogram/logic.dart';

/// Parses `#` as filled, anything else as empty.
List<List<bool>> _grid(List<String> rows) =>
    [for (final row in rows) [for (final ch in row.split('')) ch == '#']];

void main() {
  group('runsOf', () {
    test('describes a single run', () {
      expect(NonogramGame.runsOf([false, true, true, false]), [2]);
    });

    test('describes several runs', () {
      expect(
        NonogramGame.runsOf([true, false, true, true, false, true]),
        [1, 2, 1],
      );
    });

    test('an empty line reads as zero', () {
      // Nonograms conventionally show "nothing here" as a single 0.
      expect(NonogramGame.runsOf([false, false, false]), [0]);
    });

    test('a full line is one long run', () {
      expect(NonogramGame.runsOf([true, true, true]), [3]);
    });

    test('runs at both edges are counted', () {
      expect(NonogramGame.runsOf([true, false, true]), [1, 1]);
    });
  });

  group('lineCandidates', () {
    test('a zero clue admits only the empty line', () {
      final options = NonogramGame.lineCandidates([0], 5);
      expect(options, hasLength(1));
      expect(options.first.every((v) => !v), isTrue);
    });

    test('a full-width run admits exactly one arrangement', () {
      expect(NonogramGame.lineCandidates([5], 5), hasLength(1));
    });

    test('a short run slides along the line', () {
      // A run of 1 in 3 cells can sit in any of the three.
      expect(NonogramGame.lineCandidates([1], 3), hasLength(3));
    });

    test('runs are separated by at least one gap', () {
      final options = NonogramGame.lineCandidates([1, 1], 3);

      expect(options, hasLength(1));
      expect(options.first, [true, false, true]);
    });

    test('every candidate reproduces its clue', () {
      for (final clue in [
        [1],
        [2, 1],
        [1, 1, 1],
        [3],
      ]) {
        for (final candidate in NonogramGame.lineCandidates(clue, 7)) {
          expect(NonogramGame.runsOf(candidate), clue,
              reason: 'candidate for $clue did not match');
        }
      }
    });

    test('an impossible clue admits nothing', () {
      // Two runs of 3 cannot fit in 5 cells with a gap.
      expect(NonogramGame.lineCandidates([3, 3], 5), isEmpty);
    });
  });

  group('clue generation', () {
    test('row and column clues describe the solution', () {
      final game = NonogramGame.fromSolution(_grid([
        '##.',
        '.#.',
        '..#',
      ]));

      expect(game.rowClues, [
        [2],
        [1],
        [1],
      ]);
      expect(game.colClues, [
        [1],
        [2],
        [1],
      ]);
    });

    test('an empty row is described by zero', () {
      final game = NonogramGame.fromSolution(_grid([
        '...',
        '###',
        '...',
      ]));

      expect(game.rowClues.first, [0]);
    });
  });

  group('generation', () {
    test('produces clues consistent with its own solution', () {
      for (var seed = 0; seed < 10; seed++) {
        final game = NonogramGame(random: Random(seed));

        for (var r = 0; r < game.size; r++) {
          expect(
            NonogramGame.runsOf(game.solution[r]),
            game.rowClues[r],
            reason: 'seed $seed row $r',
          );
        }
        for (var c = 0; c < game.size; c++) {
          final column = [
            for (var r = 0; r < game.size; r++) game.solution[r][c],
          ];
          expect(
            NonogramGame.runsOf(column),
            game.colClues[c],
            reason: 'seed $seed column $c',
          );
        }
      }
    });

    test('generated puzzles are solvable by deduction alone', () {
      // Filling cells at random produces boards that need guessing, which is
      // the difference between a puzzle and a coin flip.
      for (var seed = 0; seed < 8; seed++) {
        expect(
          NonogramGame(random: Random(seed)).hasUniqueSolution(),
          isTrue,
          reason: 'seed $seed needs a guess',
        );
      }
    });

    test('avoids near-empty and near-full boards', () {
      for (var seed = 0; seed < 8; seed++) {
        final game = NonogramGame(random: Random(seed));
        final filled =
            game.solution.expand((row) => row).where((v) => v).length;
        final total = game.size * game.size;

        expect(filled, greaterThan(total * 0.2), reason: 'seed $seed');
        expect(filled, lessThan(total * 0.85), reason: 'seed $seed');
      }
    });

    test('board size follows the difficulty', () {
      expect(NonogramGame(level: NonogramLevel.easy, random: Random(1)).size,
          NonogramLevel.easy.size);
      expect(NonogramGame(level: NonogramLevel.hard, random: Random(1)).size,
          NonogramLevel.hard.size);
    });

    test('starts with every cell unknown', () {
      final game = NonogramGame(random: Random(1));
      expect(
        game.marks.expand((row) => row).every((m) => m == CellMark.unknown),
        isTrue,
      );
      expect(game.mistakes, 0);
    });

    test('is deterministic for a given seed', () {
      expect(
        NonogramGame(random: Random(4)).solution,
        NonogramGame(random: Random(4)).solution,
      );
    });
  });

  group('hasUniqueSolution', () {
    test('accepts a puzzle with one answer', () {
      final game = NonogramGame.fromSolution(_grid([
        '##',
        '..',
      ]));
      expect(game.hasUniqueSolution(), isTrue);
    });

    test('rejects a puzzle with several answers', () {
      // A diagonal pair: the clues cannot distinguish the two diagonals.
      final game = NonogramGame.fromSolution(_grid([
        '#.',
        '.#',
      ]));
      expect(game.hasUniqueSolution(), isFalse);
    });
  });

  group('marking', () {
    NonogramGame fixture() => NonogramGame.fromSolution(_grid([
          '##.',
          '.#.',
          '..#',
        ]));

    test('toggling fills a cell and toggling again clears it', () {
      final game = fixture();

      game.toggleFilled(0, 0);
      expect(game.marks[0][0], CellMark.filled);

      game.toggleFilled(0, 0);
      expect(game.marks[0][0], CellMark.unknown);
    });

    test('filling a correct cell is not a mistake', () {
      final game = fixture();
      expect(game.toggleFilled(0, 0), isFalse);
      expect(game.mistakes, 0);
    });

    test('filling an empty cell counts as a mistake', () {
      final game = fixture();
      expect(game.toggleFilled(0, 2), isTrue);
      expect(game.mistakes, 1);
    });

    test('a wrong mark is still allowed to stand', () {
      // Players are allowed to be wrong; the mark is not rejected.
      final game = fixture();
      game.toggleFilled(0, 2);
      expect(game.marks[0][2], CellMark.filled);
    });

    test('crossing marks a cell as known-empty', () {
      final game = fixture();

      game.toggleCrossed(2, 0);
      expect(game.marks[2][0], CellMark.crossed);

      game.toggleCrossed(2, 0);
      expect(game.marks[2][0], CellMark.unknown);
    });

    test('crossing is not counted as a mistake', () {
      final game = fixture();
      game.toggleCrossed(0, 0);
      expect(game.mistakes, 0);
    });

    test('clearing resets marks and mistakes', () {
      final game = fixture();
      game.toggleFilled(0, 2);
      game.toggleCrossed(1, 1);

      game.clearMarks();

      expect(
        game.marks.expand((row) => row).every((m) => m == CellMark.unknown),
        isTrue,
      );
      expect(game.mistakes, 0);
    });
  });

  group('solving', () {
    NonogramGame fixture() => NonogramGame.fromSolution(_grid([
          '##.',
          '.#.',
          '..#',
        ]));

    test('a fresh puzzle is not solved', () {
      expect(fixture().isSolved, isFalse);
    });

    test('marking exactly the filled cells solves it', () {
      final game = fixture();

      game.toggleFilled(0, 0);
      game.toggleFilled(0, 1);
      game.toggleFilled(1, 1);
      game.toggleFilled(2, 2);

      expect(game.isSolved, isTrue);
    });

    test('an extra mark on an incomplete board leaves it unsolved', () {
      final game = fixture();
      // Mark an empty cell first, so the board is never momentarily solved.
      game.toggleFilled(2, 0);
      game.toggleFilled(0, 0);
      game.toggleFilled(0, 1);
      game.toggleFilled(1, 1);
      game.toggleFilled(2, 2);

      expect(game.isSolved, isFalse,
          reason: 'a filled cell that is not in the picture blocks the win');
    });

    test('crosses do not affect solving', () {
      final game = fixture();
      game.toggleFilled(0, 0);
      game.toggleFilled(0, 1);
      game.toggleFilled(1, 1);
      game.toggleFilled(2, 2);
      game.toggleCrossed(2, 0);

      expect(game.isSolved, isTrue);
    });

    test('remaining counts unfound cells', () {
      final game = fixture();
      expect(game.remaining, 4);

      game.toggleFilled(0, 0);
      expect(game.remaining, 3);
    });

    test('marks are refused once solved', () {
      final game = fixture();
      game.toggleFilled(0, 0);
      game.toggleFilled(0, 1);
      game.toggleFilled(1, 1);
      game.toggleFilled(2, 2);

      game.toggleFilled(2, 0);
      expect(game.marks[2][0], CellMark.unknown);
    });
  });

  group('clue completion', () {
    test('a row reads complete when its marks match its clue', () {
      final game = NonogramGame.fromSolution(_grid([
        '##.',
        '.#.',
        '..#',
      ]));

      expect(game.isRowComplete(0), isFalse);

      game.toggleFilled(0, 0);
      game.toggleFilled(0, 1);
      expect(game.isRowComplete(0), isTrue);
    });

    test('a column reads complete when its marks match its clue', () {
      final game = NonogramGame.fromSolution(_grid([
        '##.',
        '.#.',
        '..#',
      ]));

      game.toggleFilled(0, 0);
      expect(game.isColComplete(0), isTrue);
    });

    test('the right count in the wrong place is not complete', () {
      final game = NonogramGame.fromSolution(_grid([
        '##.',
        '...',
        '...',
      ]));

      // Two filled cells, but split rather than adjacent.
      game.toggleFilled(0, 0);
      game.toggleFilled(0, 2);
      expect(game.isRowComplete(0), isFalse);
    });
  });

  group('board invariants', () {
    test('marks are not modifiable through the public getter', () {
      final game = NonogramGame(random: Random(1));
      expect(
        () => game.marks[0][0] = CellMark.filled,
        throwsUnsupportedError,
      );
    });

    test('fromSolution copies rather than aliases its input', () {
      final source = _grid(['##', '..']);
      final game = NonogramGame.fromSolution(source);

      source[0][0] = false;

      expect(game.solution[0][0], isTrue);
    });
  });
}
