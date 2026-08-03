// Tests for Akari (Light Up) — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_27_akari/logic.dart';

void main() {
  group('the shipped puzzle was broken', () {
    test('its stored answer had bulbs shining on each other', () {
      // The game hardcoded this 5x5 with a bulb set beneath it and compared
      // the player's placement against it directly. Four pairs of those
      // bulbs could see each other along clear lines -- the one rule Akari
      // is built on. The clues and the coverage happened to be right, so
      // only checking that rule catches it.
      final shipped = AkariGame.fromRows(
        const [
          '#.#.#',
          '.....',
          '.1.1.',
          '.....',
          '#.#.#',
        ],
        solution: const {
          (0, 1), (0, 3),
          (1, 0), (1, 4),
          (2, 2),
          (3, 0), (3, 4),
          (4, 1), (4, 3),
        },
      );

      shipped.revealSolution();

      expect(shipped.violations(), contains(AkariViolation.bulbsSeeEachOther),
          reason: 'bulbs at (1,0) and (3,0) share a clear column');
      expect(shipped.isSolved, isFalse);
    });
  });

  group('rules', () {
    test('a lone bulb lights its row and column', () {
      final game = AkariGame.fromRows(const [
        '...',
        '...',
        '...',
      ]);

      game.setMark((1, 1), CellMark.bulb);

      expect(game.litCells, {
        (1, 1),
        (0, 1), (2, 1), // column
        (1, 0), (1, 2), // row
      });
    });

    test('a wall stops the light', () {
      final game = AkariGame.fromRows(const [
        '...',
        '.#.',
        '...',
      ]);

      game.setMark((0, 1), CellMark.bulb);

      // The wall at (1,1) blocks the column below it.
      expect(game.litCells.contains((2, 1)), isFalse);
    });

    test('two bulbs seeing each other is a violation', () {
      final game = AkariGame.fromRows(const [
        '...',
        '...',
        '...',
      ]);

      game.setMark((0, 0), CellMark.bulb);
      game.setMark((0, 2), CellMark.bulb);

      expect(game.violations(), contains(AkariViolation.bulbsSeeEachOther));
    });

    test('a wall between two bulbs makes them legal', () {
      final game = AkariGame.fromRows(const [
        '.#.',
        '...',
        '...',
      ]);

      game.setMark((0, 0), CellMark.bulb);
      game.setMark((0, 2), CellMark.bulb);

      expect(
        game.violations().contains(AkariViolation.bulbsSeeEachOther),
        isFalse,
      );
    });

    test('a dark white square is a violation', () {
      final game = AkariGame.fromRows(const [
        '..',
        '..',
      ]);

      expect(game.violations(), contains(AkariViolation.unlit));
      expect(game.isSolved, isFalse);
    });

    test('a numbered wall with the wrong count is a violation', () {
      final game = AkariGame.fromRows(const [
        '.1.',
        '...',
        '...',
      ]);

      // The 1 wants exactly one bulb beside it. (2,0) is nowhere near it,
      // so the clue has none and is unmet.
      game.setMark((2, 0), CellMark.bulb);

      expect(game.bulbsAround((0, 1)), 0);
      expect(game.violations(), contains(AkariViolation.wrongClue));
    });

    test('a 0 wall forbids bulbs beside it', () {
      final game = AkariGame.fromRows(const [
        '.0.',
        '...',
        '...',
      ]);

      game.setMark((1, 1), CellMark.bulb);

      expect(game.bulbsAround((0, 1)), 1);
      expect(game.violations(), contains(AkariViolation.wrongClue));
    });

    test('a legal complete placement is solved', () {
      // A plus-shaped corridor: the centre bulb reaches every arm, and the
      // corners are walled off so nothing is left dark.
      final game = AkariGame.fromRows(const [
        '#.#',
        '...',
        '#.#',
      ]);

      game.setMark((1, 1), CellMark.bulb);

      expect(game.violations(), isEmpty);
      expect(game.isSolved, isTrue);
    });

    test('bulbs cannot be placed on walls', () {
      final game = AkariGame.fromRows(const [
        '.#.',
        '...',
        '...',
      ]);

      expect(game.setMark((0, 1), CellMark.bulb), isFalse);
      expect(game.cycle((0, 1)), isFalse);
      expect(game.bulbCount, 0);
    });
  });

  group('generation', () {
    test('deals a board at every level', () {
      for (final level in AkariLevel.values) {
        final game = AkariGame(level: level, random: Random(1));

        expect(game.size, level.size, reason: level.label);
        expect(game.solution, isNotEmpty, reason: level.label);
      }
    });

    test('every dealt board has exactly one solution', () {
      // An Akari with two answers cannot be deduced, only guessed at.
      for (final level in AkariLevel.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = AkariGame(level: level, random: Random(seed));

          expect(game.countSolutions(limit: 3), 1,
              reason: '${level.label} seed $seed is ambiguous');
        }
      }
    });

    test('the stored answer is legal', () {
      // The defect that shipped: an answer that broke the rule it needed
      // most.
      for (final level in AkariLevel.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = AkariGame(level: level, random: Random(seed));
          game.revealSolution();

          expect(game.isSolved, isTrue,
              reason: '${level.label} seed $seed: stored answer is illegal');
        }
      }
    });

    test('no two bulbs in the answer see each other', () {
      for (final level in AkariLevel.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = AkariGame(level: level, random: Random(seed));
          game.revealSolution();

          expect(
            game.violations().contains(AkariViolation.bulbsSeeEachOther),
            isFalse,
            reason: '${level.label} seed $seed',
          );
        }
      }
    });

    test('the answer lights every white square', () {
      for (final level in AkariLevel.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = AkariGame(level: level, random: Random(seed));
          game.revealSolution();

          expect(game.darkCells, isEmpty,
              reason: '${level.label} seed $seed left a square dark');
        }
      }
    });

    test('every bulb in the answer is on a white square', () {
      for (final level in AkariLevel.values) {
        final game = AkariGame(level: level, random: Random(2));

        for (final cell in game.solution) {
          expect(game.isWhite(cell), isTrue,
              reason: '${level.label}: a bulb sits on a wall');
        }
      }
    });

    test('every clue matches the answer', () {
      for (final level in AkariLevel.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = AkariGame(level: level, random: Random(seed));
          game.revealSolution();

          for (final entry in game.clues.entries) {
            expect(game.bulbsAround(entry.key), entry.value,
                reason: '${level.label} seed $seed: clue at ${entry.key}');
          }
        }
      }
    });

    test('clues are between 0 and 4', () {
      for (final level in AkariLevel.values) {
        final game = AkariGame(level: level, random: Random(3));

        for (final clue in game.clues.values) {
          expect(clue, inInclusiveRange(0, 4), reason: level.label);
        }
      }
    });

    test('not every wall is numbered', () {
      // Numbering every wall gives too much away; the puzzle is in what is
      // left blank.
      var plainWalls = 0;
      for (var seed = 0; seed < 5; seed++) {
        final game = AkariGame(level: AkariLevel.medium, random: Random(seed));

        for (var r = 0; r < game.size; r++) {
          for (var c = 0; c < game.size; c++) {
            if (game.kindAt((r, c)) == CellKind.wall) plainWalls++;
          }
        }
      }

      expect(plainWalls, greaterThan(0));
    });

    test('a dealt board starts empty and unsolved', () {
      for (final level in AkariLevel.values) {
        final game = AkariGame(level: level, random: Random(4));

        expect(game.bulbCount, 0, reason: level.label);
        expect(game.isSolved, isFalse, reason: level.label);
      }
    });

    test('is deterministic for a given seed', () {
      expect(
        AkariGame(random: Random(6)).solution,
        AkariGame(random: Random(6)).solution,
      );
    });

    test('different seeds deal different boards', () {
      final seen = <String>{};
      for (var seed = 0; seed < 10; seed++) {
        seen.add(AkariGame(random: Random(seed)).kinds.toString());
      }

      expect(seen.length, greaterThan(5));
    });

    test('the grid cannot be modified through the getter', () {
      final game = AkariGame(random: Random(1));

      expect(() => game.kinds[0][0] = CellKind.wall, throwsUnsupportedError);
    });
  });

  group('marking', () {
    test('cycling steps none, bulb, cross, none', () {
      final game = AkariGame.fromRows(const ['...', '...', '...']);

      expect(game.markAt((0, 0)), CellMark.none);
      game.cycle((0, 0));
      expect(game.markAt((0, 0)), CellMark.bulb);
      game.cycle((0, 0));
      expect(game.markAt((0, 0)), CellMark.cross);
      game.cycle((0, 0));
      expect(game.markAt((0, 0)), CellMark.none);
    });

    test('a crossed square holds no bulb', () {
      // Crossing is a note to self, not a placement.
      final game = AkariGame.fromRows(const ['...', '...', '...']);

      game.setMark((0, 0), CellMark.cross);

      expect(game.hasBulb((0, 0)), isFalse);
      expect(game.bulbCount, 0);
      expect(game.litCells, isEmpty);
    });

    test('out-of-bounds marks are refused', () {
      final game = AkariGame.fromRows(const ['...', '...', '...']);

      expect(game.cycle((-1, 0)), isFalse);
      expect(game.setMark((0, 99), CellMark.bulb), isFalse);
    });

    test('clear removes every mark', () {
      final game = AkariGame(random: Random(1));
      game.revealSolution();

      game.clear();

      expect(game.bulbCount, 0);
    });

    test('bulbsAround counts the four neighbours', () {
      final game = AkariGame.fromRows(const [
        '.1.',
        '...',
        '...',
      ]);

      game.setMark((0, 0), CellMark.bulb);
      game.setMark((0, 2), CellMark.bulb);

      expect(game.bulbsAround((0, 1)), 2);
    });
  });

  group('conflicts', () {
    test('a bulb seeing another is a conflict', () {
      final game = AkariGame.fromRows(const ['...', '...', '...']);

      game.setMark((0, 0), CellMark.bulb);
      game.setMark((0, 2), CellMark.bulb);

      expect(game.isConflictAt((0, 0)), isTrue);
      expect(game.isConflictAt((0, 2)), isTrue);
    });

    test('a lone bulb is not a conflict', () {
      final game = AkariGame.fromRows(const ['...', '...', '...']);

      game.setMark((0, 1), CellMark.bulb);

      expect(game.isConflictAt((0, 1)), isFalse);
    });

    test('a numbered wall with too many bulbs is a conflict', () {
      final game = AkariGame.fromRows(const [
        '.1.',
        '.#.',
        '...',
      ]);

      game.setMark((0, 0), CellMark.bulb);
      game.setMark((0, 2), CellMark.bulb);

      expect(game.isConflictAt((0, 1)), isTrue);
    });

    test('a satisfied clue is not a conflict', () {
      final game = AkariGame.fromRows(const [
        '.1.',
        '.#.',
        '...',
      ]);

      game.setMark((0, 0), CellMark.bulb);

      expect(game.isConflictAt((0, 1)), isFalse);
      expect(game.isClueSatisfied((0, 1)), isTrue);
    });
  });

  group('hints', () {
    test('a hint places part of the answer', () {
      final game = AkariGame(random: Random(1));

      expect(game.applyHint(), isTrue);
      expect(game.bulbCount, 1);
    });

    test('repeated hints solve the board', () {
      for (final level in AkariLevel.values) {
        final game = AkariGame(level: level, random: Random(1));

        var guard = 0;
        while (game.applyHint() && guard++ < 300) {}

        expect(game.isSolved, isTrue, reason: level.label);
        expect(game.hint(), isNull, reason: level.label);
      }
    });

    test('a hint removes a bulb placed in error', () {
      final game = AkariGame(random: Random(1));
      game.revealSolution();

      // Put a bulb somewhere the answer does not.
      Cell? stray;
      for (var r = 0; r < game.size && stray == null; r++) {
        for (var c = 0; c < game.size; c++) {
          if (game.isWhite((r, c)) && !game.solution.contains((r, c))) {
            stray = (r, c);
            break;
          }
        }
      }

      expect(stray, isNotNull);
      game.setMark(stray!, CellMark.bulb);

      expect(game.hint(), stray);
      game.applyHint();
      expect(game.hasBulb(stray), isFalse);
    });

    test('revealSolution finishes the board', () {
      final game = AkariGame(random: Random(2));

      game.revealSolution();

      expect(game.isSolved, isTrue);
      expect(game.bulbCount, game.requiredBulbs);
    });
  });

  group('restarting', () {
    test('newGame clears the marks', () {
      final game = AkariGame(random: Random(1));
      game.revealSolution();

      game.newGame();

      expect(game.bulbCount, 0);
      expect(game.isSolved, isFalse);
    });

    test('newGame deals a fresh board', () {
      final game = AkariGame(random: Random(1));
      final seen = <String>{game.kinds.toString()};

      for (var i = 0; i < 6; i++) {
        game.newGame();
        seen.add(game.kinds.toString());
      }

      expect(seen.length, greaterThan(3));
    });
  });
}
