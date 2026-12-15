// Tests for Hitori — exercises the REAL implementation from package:gamez.
// See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_24_hitori/logic.dart';

/// Shades exactly the cells of the stored answer.
void _solve(HitoriGame game) {
  for (final cell in game.solution) {
    game.setMark(cell, CellMark.shaded);
  }
}

/// Counts legal shadings by brute force over every subset of the squares
/// that are duplicates.
///
/// Deliberately naive and written independently of the real solver, so a
/// bug in one is not hidden by the same bug in the other.
int _bruteForceSolutions(HitoriGame game) {
  final cells = <Cell>[
    for (var r = 0; r < game.size; r++)
      for (var c = 0; c < game.size; c++)
        if (game.isDuplicateCandidate((r, c))) (r, c),
  ];

  var count = 0;
  for (var mask = 0; mask < (1 << cells.length); mask++) {
    final trial = HitoriGame.fromGrid([
      for (final row in game.grid) row.toList(),
    ]);
    for (var i = 0; i < cells.length; i++) {
      if (mask & (1 << i) != 0) {
        trial.setMark(cells[i], CellMark.shaded);
      }
    }
    if (trial.isSolved) count++;
  }
  return count;
}

void main() {
  group('the shipped puzzle was ambiguous', () {
    test('the old hardcoded board had several solutions', () {
      // The game shipped this 4x4 with one answer hardcoded beneath it as a
      // const Set, and rejected every other legal shading as wrong. There
      // are three, so a player could deduce a valid answer and be told they
      // were incorrect. This is why the board is now generated and checked.
      final old = HitoriGame.fromGrid([
        [1, 2, 3, 4],
        [3, 1, 2, 3],
        [2, 4, 1, 3],
        [4, 3, 2, 1],
      ]);

      expect(old.countSolutions(limit: 10), greaterThan(1));
    });
  });

  group('rules', () {
    test('an unshaded duplicate in a row is a violation', () {
      final game = HitoriGame.fromGrid([
        [1, 1],
        [2, 3],
      ]);

      expect(game.violations(), contains(HitoriViolation.duplicate));
    });

    test('an unshaded duplicate in a column is a violation', () {
      final game = HitoriGame.fromGrid([
        [1, 2],
        [1, 3],
      ]);

      expect(game.violations(), contains(HitoriViolation.duplicate));
    });

    test('shading the duplicate clears it', () {
      // Row 0 is the only line that repeats: shading its second 1 leaves
      // every row and column duplicate-free.
      final game = HitoriGame.fromGrid([
        [1, 2, 1],
        [2, 3, 4],
        [3, 4, 2],
      ]);

      expect(game.violations(), contains(HitoriViolation.duplicate));

      game.setMark((0, 2), CellMark.shaded);

      expect(
        game.violations().contains(HitoriViolation.duplicate),
        isFalse,
        reason: 'row 0 no longer repeats',
      );
    });

    test('two shaded squares touching is a violation', () {
      final game = HitoriGame.fromGrid([
        [1, 1, 2],
        [2, 3, 1],
        [3, 2, 3],
      ]);

      game.setMark((0, 0), CellMark.shaded);
      game.setMark((0, 1), CellMark.shaded);

      expect(game.violations(), contains(HitoriViolation.adjacentShaded));
    });

    test('shaded squares touching diagonally are allowed', () {
      final game = HitoriGame.fromGrid([
        [1, 2, 1],
        [2, 1, 2],
        [1, 2, 1],
      ]);

      game.setMark((0, 0), CellMark.shaded);
      game.setMark((1, 1), CellMark.shaded);

      expect(
        game.violations().contains(HitoriViolation.adjacentShaded),
        isFalse,
      );
    });

    test('cutting the board in two is a violation', () {
      final game = HitoriGame.fromGrid([
        [1, 2, 3],
        [2, 3, 1],
        [3, 1, 2],
      ]);

      game.setMark((0, 1), CellMark.shaded);
      game.setMark((1, 0), CellMark.shaded);

      expect(game.violations(), contains(HitoriViolation.disconnected));
    });

    test('shading a square that was not a duplicate is a violation', () {
      // Shading exists to remove repeats. Without this rule the shipped
      // board had 22 "solutions" instead of 3.
      final game = HitoriGame.fromGrid([
        [1, 2, 3],
        [2, 3, 1],
        [3, 1, 2],
      ]);

      game.setMark((1, 1), CellMark.shaded);

      expect(game.violations(), contains(HitoriViolation.pointlessShading));
    });

    test('isDuplicateCandidate finds repeated values', () {
      final game = HitoriGame.fromGrid([
        [1, 1, 2],
        [3, 4, 5],
        [6, 7, 8],
      ]);

      expect(game.isDuplicateCandidate((0, 0)), isTrue);
      expect(game.isDuplicateCandidate((0, 1)), isTrue);
      expect(game.isDuplicateCandidate((2, 2)), isFalse);
    });

    test('a clean board with nothing shaded is solved', () {
      // A Latin square needs no shading at all.
      final game = HitoriGame.fromGrid([
        [1, 2, 3],
        [2, 3, 1],
        [3, 1, 2],
      ]);

      expect(game.violations(), isEmpty);
      expect(game.isSolved, isTrue);
    });
  });

  group('generation', () {
    test('deals a board at every level', () {
      for (final level in HitoriLevel.values) {
        final game = HitoriGame(level: level, random: Random(1));

        expect(game.size, level.size, reason: level.name);
        expect(game.grid, hasLength(level.size));
      }
    });

    test('every dealt board has exactly one solution', () {
      // The whole point. A Hitori with two answers cannot be deduced.
      for (final level in HitoriLevel.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = HitoriGame(level: level, random: Random(seed));

          expect(
            game.countSolutions(limit: 3),
            1,
            reason: '${level.name} seed $seed is ambiguous',
          );
        }
      }
    });

    test('the solver agrees with brute force', () {
      // Cross-check: the real solver prunes aggressively, so it is verified
      // against a deliberately naive enumeration on the small boards.
      for (var seed = 0; seed < 4; seed++) {
        final game = HitoriGame(level: HitoriLevel.easy, random: Random(seed));

        expect(
          game.countSolutions(limit: 50),
          _bruteForceSolutions(game),
          reason: 'seed $seed',
        );
      }
    });

    test('the stored answer is legal', () {
      for (final level in HitoriLevel.values) {
        for (var seed = 0; seed < 4; seed++) {
          final game = HitoriGame(level: level, random: Random(seed));
          _solve(game);

          expect(
            game.isSolved,
            isTrue,
            reason: '${level.name} seed $seed: stored answer is wrong',
          );
        }
      }
    });

    test('every board needs some shading', () {
      // A board that is already solved when dealt is not a puzzle.
      for (final level in HitoriLevel.values) {
        for (var seed = 0; seed < 4; seed++) {
          final game = HitoriGame(level: level, random: Random(seed));

          expect(
            game.requiredShadings,
            greaterThan(0),
            reason: '${level.name} seed $seed',
          );
          expect(
            game.isSolved,
            isFalse,
            reason: '${level.name} seed $seed started solved',
          );
        }
      }
    });

    test('the answer never shades two touching squares', () {
      for (final level in HitoriLevel.values) {
        final game = HitoriGame(level: level, random: Random(2));

        for (final cell in game.solution) {
          for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
            expect(
              game.solution.contains((cell.$1 + dr, cell.$2 + dc)),
              isFalse,
              reason: '${level.name}: $cell touches another shaded cell',
            );
          }
        }
      }
    });

    test('every value is in range', () {
      for (final level in HitoriLevel.values) {
        final game = HitoriGame(level: level, random: Random(3));

        for (final row in game.grid) {
          for (final value in row) {
            expect(value, inInclusiveRange(1, level.size), reason: level.name);
          }
        }
      }
    });

    test('is deterministic for a given seed', () {
      expect(
        HitoriGame(random: Random(8)).grid,
        HitoriGame(random: Random(8)).grid,
      );
    });

    test('different seeds deal different boards', () {
      final seen = <String>{};
      for (var seed = 0; seed < 10; seed++) {
        seen.add(HitoriGame(random: Random(seed)).grid.toString());
      }

      expect(seen.length, greaterThan(5));
    });

    test('the grid cannot be modified through the getter', () {
      final game = HitoriGame(random: Random(1));

      expect(() => game.grid[0][0] = 99, throwsUnsupportedError);
    });
  });

  group('marking', () {
    test('cycling steps none, shaded, circled, none', () {
      final game = HitoriGame(random: Random(1));

      expect(game.markAt((0, 0)), CellMark.none);
      game.cycle((0, 0));
      expect(game.markAt((0, 0)), CellMark.shaded);
      game.cycle((0, 0));
      expect(game.markAt((0, 0)), CellMark.circled);
      game.cycle((0, 0));
      expect(game.markAt((0, 0)), CellMark.none);
    });

    test('a circled square is not shaded', () {
      // Circling is a note to self, not a rule.
      final game = HitoriGame(random: Random(1));
      game.setMark((0, 0), CellMark.circled);

      expect(game.isShaded((0, 0)), isFalse);
      expect(game.shadedCells, isEmpty);
    });

    test('out-of-bounds marks are refused', () {
      final game = HitoriGame(random: Random(1));

      expect(game.cycle((-1, 0)), isFalse);
      expect(game.setMark((0, 99), CellMark.shaded), isFalse);
    });

    test('clear removes every mark', () {
      final game = HitoriGame(random: Random(1));
      _solve(game);

      game.clear();

      expect(game.shadedCells, isEmpty);
    });

    test('correctShadings counts only the right squares', () {
      final game = HitoriGame(random: Random(1));
      final answer = game.solution.toList();

      game.setMark(answer.first, CellMark.shaded);

      expect(game.correctShadings, 1);
    });
  });

  group('hints', () {
    test('points at a square that should be shaded', () {
      final game = HitoriGame(random: Random(1));
      final cell = game.hint();

      expect(cell, isNotNull);
      expect(game.solution, contains(cell));
    });

    test('applying a hint shades that square', () {
      final game = HitoriGame(random: Random(1));

      expect(game.applyHint(), isTrue);
      expect(game.shadedCells, hasLength(1));
    });

    test('repeated hints solve the board', () {
      final game = HitoriGame(random: Random(1));

      var guard = 0;
      while (game.applyHint() && guard++ < 200) {}

      expect(game.isSolved, isTrue);
      expect(game.hint(), isNull);
    });

    test('revealSolution shades exactly the answer', () {
      final game = HitoriGame(random: Random(1));

      game.revealSolution();

      expect(game.shadedCells, game.solution);
      expect(game.isSolved, isTrue);
    });
  });

  group('conflicts', () {
    test('a shaded square touching another is a conflict', () {
      final game = HitoriGame.fromGrid([
        [1, 1, 2],
        [2, 3, 1],
        [3, 2, 3],
      ]);

      game.setMark((0, 0), CellMark.shaded);
      game.setMark((0, 1), CellMark.shaded);

      expect(game.isConflictAt((0, 0)), isTrue);
    });

    test('an unshaded duplicate is a conflict', () {
      final game = HitoriGame.fromGrid([
        [1, 1, 2],
        [2, 3, 1],
        [3, 2, 3],
      ]);

      expect(game.isConflictAt((0, 0)), isTrue);
      expect(game.isConflictAt((0, 1)), isTrue);
    });

    test('a resolved duplicate is no longer a conflict', () {
      final game = HitoriGame.fromGrid([
        [1, 1, 2],
        [2, 3, 1],
        [3, 2, 3],
      ]);

      game.setMark((0, 1), CellMark.shaded);

      expect(game.isConflictAt((0, 0)), isFalse);
    });

    test('a unique unshaded value is never a conflict', () {
      final game = HitoriGame.fromGrid([
        [1, 2, 3],
        [2, 3, 1],
        [3, 1, 2],
      ]);

      expect(game.isConflictAt((1, 1)), isFalse);
    });
  });

  group('restarting', () {
    test('newGame clears the marks', () {
      final game = HitoriGame(random: Random(1));
      _solve(game);

      game.newGame();

      expect(game.shadedCells, isEmpty);
      expect(game.isSolved, isFalse);
    });

    test('newGame deals a fresh board', () {
      final game = HitoriGame(random: Random(1));
      final seen = <String>{game.grid.toString()};

      for (var i = 0; i < 6; i++) {
        game.newGame();
        seen.add(game.grid.toString());
      }

      expect(seen.length, greaterThan(3));
    });
  });
}
