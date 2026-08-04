// Tests for Tents — exercises the REAL implementation from package:gamez.
// See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_28_tents/logic.dart';

void main() {
  group('the shipped puzzle', () {
    test('was valid, unlike the rest of this batch', () {
      // Worth pinning: unlike games 21 and 23-27, this board's stored answer
      // actually satisfied every rule and was uniquely solvable. The defect
      // here was different -- one hardcoded board with no generator, and a
      // win check that compared against the stored set rather than the
      // rules, so any other legal answer would have been rejected.
      final shipped = TentsGame.fromRows(
        const [
          '.T...',
          '...T.',
          'T....',
          '..T..',
          '....T',
        ],
        solution: const {(0, 0), (0, 3), (2, 2), (3, 0), (4, 3)},
      );

      shipped.revealSolution();

      expect(shipped.isSolved, isTrue);
      expect(shipped.countSolutions(limit: 3), 1);
    });
  });

  group('rules', () {
    test('a legal placement is solved', () {
      final game = TentsGame.fromRows(
        const [
          'T..',
          '...',
          '...',
        ],
        solution: const {(0, 1)},
      );

      game.revealSolution();

      expect(game.violations(), isEmpty);
      expect(game.isSolved, isTrue);
    });

    test('too few tents is incomplete', () {
      final game = TentsGame.fromRows(
        const [
          'T..',
          '...',
          '...',
        ],
        solution: const {(0, 1)},
      );

      expect(game.violations(), contains(TentsViolation.incomplete));
      expect(game.isSolved, isFalse);
    });

    test('two tents touching diagonally is a violation', () {
      final game = TentsGame.fromRows(
        const [
          'T.T',
          '...',
          '...',
        ],
        solution: const {(0, 1), (2, 0)},
      );

      // Both beside a tree, but they touch at a corner.
      game.setMark((1, 0), CellMark.tent);
      game.setMark((0, 1), CellMark.tent);

      expect(game.violations(), contains(TentsViolation.tentsTouch));
    });

    test('a wrong row count is a violation', () {
      final game = TentsGame.fromRows(
        const [
          'T..',
          '...',
          '...',
        ],
        solution: const {(0, 1)},
      );

      // Row 0 wants one tent; put it in row 1 instead.
      game.setMark((1, 0), CellMark.tent);

      expect(game.violations(), contains(TentsViolation.wrongCount));
    });

    test('a tent with no tree beside it cannot be paired', () {
      final game = TentsGame.fromRows(
        const [
          'T..',
          '...',
          '...',
        ],
        solution: const {(0, 1)},
      );

      // (2,2) is nowhere near the tree.
      game.setMark((2, 2), CellMark.tent);

      expect(game.violations(), contains(TentsViolation.noPairing));
    });

    test('two tents cannot share one tree', () {
      // The rule that makes Tents more than a counting puzzle: a tent
      // beside two trees still only claims one of them.
      //
      // Two trees, so two tents are expected — the counts line up, and only
      // the pairing rule can reject this. Both tents sit beside the tree at
      // (0,1) and neither reaches the one at (2,2).
      final game = TentsGame.fromRows(
        const [
          '.T.',
          '...',
          '..T',
        ],
        solution: const {(0, 0), (0, 2)},
      );

      game.setMark((0, 0), CellMark.tent);
      game.setMark((0, 2), CellMark.tent);

      expect(game.violations(), contains(TentsViolation.noPairing));
    });

    test('a tent may not be placed on a tree', () {
      final game = TentsGame.fromRows(
        const [
          'T..',
          '...',
          '...',
        ],
        solution: const {(0, 1)},
      );

      expect(game.setMark((0, 0), CellMark.tent), isFalse);
      expect(game.cycle((0, 0)), isFalse);
      expect(game.tentCount, 0);
    });

    test('counts are derived from the answer', () {
      // They can never disagree with it, which is how the counts and the
      // solution are kept honest.
      final game = TentsGame.fromRows(
        const [
          '.T...',
          '...T.',
          'T....',
          '..T..',
          '....T',
        ],
        solution: const {(0, 0), (0, 3), (2, 2), (3, 0), (4, 3)},
      );

      expect(game.rowCounts, [2, 0, 1, 1, 1]);
      expect(game.colCounts, [2, 0, 1, 2, 0]);
    });
  });

  group('pairing', () {
    test('overlapping options still pair when a matching exists', () {
      // Two tents and two trees where the options overlap: a perfect
      // matching exists, so this must be accepted.
      final game = TentsGame.fromRows(
        const [
          '.T.',
          'T..',
          '...',
        ],
        solution: const {(0, 0), (1, 1)},
      );

      game.revealSolution();

      expect(
        game.violations().contains(TentsViolation.noPairing),
        isFalse,
        reason: 'a perfect matching exists even though the options overlap',
      );
    });

    test('the pairing check waits until the counts line up', () {
      // A half-placed board has no pairing yet, and saying so would be
      // noise while the player is still working. With one tree and two
      // tents down, the board is simply incomplete.
      final game = TentsGame.fromRows(
        const [
          'T..',
          '...',
          '...',
        ],
        solution: const {(0, 1)},
      );

      game.setMark((0, 1), CellMark.tent);
      game.setMark((2, 0), CellMark.tent);

      final violations = game.violations();
      expect(violations, contains(TentsViolation.incomplete));
      expect(violations.contains(TentsViolation.noPairing), isFalse);
    });
  });

  group('generation', () {
    test('deals a board at every level', () {
      for (final level in TentsLevel.values) {
        final game = TentsGame(level: level, random: Random(1));

        expect(game.size, level.size, reason: level.label);
        expect(game.trees, isNotEmpty, reason: level.label);
      }
    });

    test('every dealt board has exactly one solution', () {
      for (final level in TentsLevel.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = TentsGame(level: level, random: Random(seed));

          expect(game.countSolutions(limit: 3), 1,
              reason: '${level.label} seed $seed is ambiguous');
        }
      }
    });

    test('the stored answer is legal', () {
      for (final level in TentsLevel.values) {
        for (var seed = 0; seed < 8; seed++) {
          final game = TentsGame(level: level, random: Random(seed));
          game.revealSolution();

          expect(game.isSolved, isTrue,
              reason: '${level.label} seed $seed: stored answer is illegal');
        }
      }
    });

    test('there is one tent per tree', () {
      for (final level in TentsLevel.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = TentsGame(level: level, random: Random(seed));

          expect(game.solution.length, game.trees.length,
              reason: '${level.label} seed $seed');
        }
      }
    });

    test('no two tents in the answer touch', () {
      for (final level in TentsLevel.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = TentsGame(level: level, random: Random(seed));

          for (final a in game.solution) {
            for (final b in game.solution) {
              if (a == b) continue;
              final touching =
                  (a.$1 - b.$1).abs() <= 1 && (a.$2 - b.$2).abs() <= 1;
              expect(touching, isFalse,
                  reason: '${level.label} seed $seed: $a touches $b');
            }
          }
        }
      }
    });

    test('no tent in the answer sits on a tree', () {
      for (final level in TentsLevel.values) {
        final game = TentsGame(level: level, random: Random(2));

        for (final tent in game.solution) {
          expect(game.isTree(tent), isFalse, reason: level.label);
        }
      }
    });

    test('the counts match the answer', () {
      for (final level in TentsLevel.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = TentsGame(level: level, random: Random(seed));

          for (var i = 0; i < game.size; i++) {
            expect(
              game.solution.where((c) => c.$1 == i).length,
              game.rowCounts[i],
              reason: '${level.label} seed $seed: row $i',
            );
            expect(
              game.solution.where((c) => c.$2 == i).length,
              game.colCounts[i],
              reason: '${level.label} seed $seed: column $i',
            );
          }
        }
      }
    });

    test('a dealt board starts empty and unsolved', () {
      for (final level in TentsLevel.values) {
        final game = TentsGame(level: level, random: Random(3));

        expect(game.tentCount, 0, reason: level.label);
        expect(game.isSolved, isFalse, reason: level.label);
      }
    });

    test('is deterministic for a given seed', () {
      expect(
        TentsGame(random: Random(5)).trees,
        TentsGame(random: Random(5)).trees,
      );
    });

    test('different seeds deal different boards', () {
      final seen = <String>{};
      for (var seed = 0; seed < 10; seed++) {
        seen.add(TentsGame(random: Random(seed)).trees.toString());
      }

      expect(seen.length, greaterThan(5));
    });

    test('counts cannot be modified through the getter', () {
      final game = TentsGame(random: Random(1));

      expect(() => game.rowCounts[0] = 9, throwsUnsupportedError);
      expect(() => game.trees.add((0, 0)), throwsUnsupportedError);
    });
  });

  group('marking', () {
    test('cycling steps none, tent, grass, none', () {
      final game = TentsGame.fromRows(const [
        'T..',
        '...',
        '...',
      ]);

      expect(game.markAt((2, 2)), CellMark.none);
      game.cycle((2, 2));
      expect(game.markAt((2, 2)), CellMark.tent);
      game.cycle((2, 2));
      expect(game.markAt((2, 2)), CellMark.grass);
      game.cycle((2, 2));
      expect(game.markAt((2, 2)), CellMark.none);
    });

    test('grass holds no tent', () {
      // Grass is a note to self, not a placement.
      final game = TentsGame.fromRows(const [
        'T..',
        '...',
        '...',
      ]);

      game.setMark((2, 2), CellMark.grass);

      expect(game.hasTent((2, 2)), isFalse);
      expect(game.tentCount, 0);
    });

    test('out-of-bounds marks are refused', () {
      final game = TentsGame.fromRows(const [
        'T..',
        '...',
        '...',
      ]);

      expect(game.cycle((-1, 0)), isFalse);
      expect(game.setMark((0, 99), CellMark.tent), isFalse);
    });

    test('clear removes every mark', () {
      final game = TentsGame(random: Random(1));
      game.revealSolution();

      game.clear();

      expect(game.tentCount, 0);
    });

    test('row and column tallies follow the board', () {
      final game = TentsGame.fromRows(const [
        'T..',
        '...',
        '...',
      ]);

      game.setMark((0, 1), CellMark.tent);

      expect(game.tentsInRow(0), 1);
      expect(game.tentsInColumn(1), 1);
      expect(game.tentsInRow(2), 0);
    });
  });

  group('count feedback', () {
    test('a satisfied row reports as satisfied', () {
      final game = TentsGame.fromRows(
        const [
          'T..',
          '...',
          '...',
        ],
        solution: const {(0, 1)},
      );

      game.setMark((0, 1), CellMark.tent);

      expect(game.isRowSatisfied(0), isTrue);
      expect(game.isRowOver(0), isFalse);
    });

    test('an overfull row reports as over', () {
      final game = TentsGame.fromRows(
        const [
          'T..',
          '...',
          '...',
        ],
        solution: const {(0, 1)},
      );

      game.setMark((0, 1), CellMark.tent);
      game.setMark((0, 2), CellMark.tent);

      expect(game.isRowOver(0), isTrue);
    });

    test('an empty column with a zero count is satisfied', () {
      final game = TentsGame.fromRows(
        const [
          'T..',
          '...',
          '...',
        ],
        solution: const {(0, 1)},
      );

      expect(game.colCounts[0], 0);
      expect(game.isColumnSatisfied(0), isTrue);
    });
  });

  group('conflicts', () {
    test('a tent touching another is a conflict', () {
      final game = TentsGame.fromRows(const [
        'T.T',
        '...',
        '...',
      ]);

      game.setMark((0, 1), CellMark.tent);
      game.setMark((1, 0), CellMark.tent);

      expect(game.isConflictAt((0, 1)), isTrue);
    });

    test('a tent with no tree beside it is a conflict', () {
      final game = TentsGame.fromRows(const [
        'T..',
        '...',
        '...',
      ]);

      game.setMark((2, 2), CellMark.tent);

      expect(game.isConflictAt((2, 2)), isTrue);
    });

    test('a well-placed lone tent is not a conflict', () {
      final game = TentsGame.fromRows(const [
        'T..',
        '...',
        '...',
      ]);

      game.setMark((0, 1), CellMark.tent);

      expect(game.isConflictAt((0, 1)), isFalse);
    });

    test('an empty square is never a conflict', () {
      final game = TentsGame.fromRows(const [
        'T..',
        '...',
        '...',
      ]);

      expect(game.isConflictAt((2, 2)), isFalse);
    });
  });

  group('hints', () {
    test('a hint pitches part of the answer', () {
      final game = TentsGame(random: Random(1));

      expect(game.applyHint(), isTrue);
      expect(game.tentCount, 1);
    });

    test('repeated hints solve the board', () {
      for (final level in TentsLevel.values) {
        final game = TentsGame(level: level, random: Random(1));

        var guard = 0;
        while (game.applyHint() && guard++ < 300) {}

        expect(game.isSolved, isTrue, reason: level.label);
        expect(game.hint(), isNull, reason: level.label);
      }
    });

    test('a hint removes a tent pitched in error', () {
      final game = TentsGame(random: Random(1));
      game.revealSolution();

      Cell? stray;
      for (var r = 0; r < game.size && stray == null; r++) {
        for (var c = 0; c < game.size; c++) {
          if (!game.isTree((r, c)) && !game.solution.contains((r, c))) {
            stray = (r, c);
            break;
          }
        }
      }

      expect(stray, isNotNull);
      game.setMark(stray!, CellMark.tent);

      expect(game.hint(), stray);
      game.applyHint();
      expect(game.hasTent(stray), isFalse);
    });

    test('revealSolution finishes the board', () {
      final game = TentsGame(random: Random(2));

      game.revealSolution();

      expect(game.isSolved, isTrue);
      expect(game.tentCount, game.treeCount);
    });
  });

  group('restarting', () {
    test('newGame clears the marks', () {
      final game = TentsGame(random: Random(1));
      game.revealSolution();

      game.newGame();

      expect(game.tentCount, 0);
      expect(game.isSolved, isFalse);
    });

    test('newGame deals a fresh board', () {
      final game = TentsGame(random: Random(1));
      final seen = <String>{game.trees.toString()};

      for (var i = 0; i < 6; i++) {
        game.newGame();
        seen.add(game.trees.toString());
      }

      expect(seen.length, greaterThan(3));
    });
  });
}
