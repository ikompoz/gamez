// Tests for the real Suguru logic in lib/games/game_60_suguru.
//
// The version this replaces was wholly non-functional, and one
// measurement established it. Its solution builder called a backtracking
// fill and **ignored the return value**. The fill failed on 100 of 100
// boards, so the "solution" grid stayed entirely zero — 36 empty cells of
// 36, every board. Two things followed. The clues, read off that grid,
// revealed nothing. And the win check, which compared the player's board
// against it cell by cell, was satisfied the moment the board was
// empty: **the game announced a win on load, before any play**.
//
// The cause was region shape. Leftover cells were swept up as regions of
// their own, giving 19% of regions a single cell. A one-cell region must
// hold 1, and the no-touching rule then bars 1 from all eight of its
// neighbours; enough of those and no grid can be filled at all.
//
// So these tests pin the three things that failed: regions are never
// below two cells, a generated board always has a real solution, and the
// win is judged by the rules rather than by comparison with a grid that
// might be blank.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_60_suguru/logic.dart';

/// A 4×4 board with four 2×2 regions and a known valid filling.
///
/// ```
/// 0 0 1 1      1 2 1 2
/// 0 0 1 1      3 4 3 4
/// 2 2 3 3      2 1 2 1
/// 2 2 3 3      4 3 4 3
/// ```
SuguruGame _fixedBoard({List<List<bool>>? given}) {
  return SuguruGame.fromRegions(
    const [
      [0, 0, 1, 1],
      [0, 0, 1, 1],
      [2, 2, 3, 3],
      [2, 2, 3, 3],
    ],
    const [
      [1, 2, 1, 2],
      [3, 4, 3, 4],
      [2, 1, 2, 1],
      [4, 3, 4, 3],
    ],
    given: given,
  );
}

void main() {
  group('regions', () {
    test('no region is a single cell', () {
      // The defect that made every shipped board unfillable. A one-cell
      // region forces 1 and bars 1 from all eight neighbours.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = SuguruGame(difficulty: difficulty, random: Random(seed));

          for (var region = 0; region < game.regionCount; region++) {
            expect(
              game.sizeOfRegion(region),
              greaterThanOrEqualTo(SuguruGame.minRegionSize),
              reason: '${difficulty.name} seed $seed region $region',
            );
          }
        }
      }
    });

    test('every region is a connected block of two to five cells', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = SuguruGame(difficulty: difficulty, random: Random(seed));

          expect(
            game.regionsAreWellFormed,
            isTrue,
            reason: '${difficulty.name} seed $seed',
          );
        }
      }
    });

    test('every cell belongs to exactly one region', () {
      final game = SuguruGame(random: Random(1));

      var counted = 0;
      for (var region = 0; region < game.regionCount; region++) {
        counted += game.sizeOfRegion(region);
      }

      expect(counted, game.size * game.size);
    });

    test('region ids run from zero with no gaps', () {
      final game = SuguruGame(random: Random(2));

      for (var region = 0; region < game.regionCount; region++) {
        expect(game.cellsOf(region), isNotEmpty, reason: 'region $region');
      }
    });

    test('regions vary in size rather than being one shape', () {
      final sizes = <int>{};
      for (var seed = 0; seed < 6; seed++) {
        final game = SuguruGame(random: Random(seed));
        for (var region = 0; region < game.regionCount; region++) {
          sizes.add(game.sizeOfRegion(region));
        }
      }

      expect(
        sizes.length,
        greaterThan(1),
        reason: 'a grid of identical regions is a different puzzle',
      );
    });
  });

  group('the solution', () {
    test('a generated board has a complete solution', () {
      // The headline defect: the fill failed on 100 of 100 boards and its
      // failure was discarded, leaving all 36 cells of the solution zero.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = SuguruGame(difficulty: difficulty, random: Random(seed));

          var empty = 0;
          for (var r = 0; r < game.size; r++) {
            for (var c = 0; c < game.size; c++) {
              if (game.solutionAt(r, c) == kEmpty) empty++;
            }
          }

          expect(
            empty,
            0,
            reason:
                '${difficulty.name} seed $seed left $empty cells '
                'of the solution blank',
          );
        }
      }
    });

    test('the solution obeys every rule', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = SuguruGame(difficulty: difficulty, random: Random(seed));

          expect(
            game.solutionIsValid,
            isTrue,
            reason: '${difficulty.name} seed $seed',
          );
        }
      }
    });

    test('each region holds 1..K exactly once', () {
      final game = SuguruGame(random: Random(3));

      for (var region = 0; region < game.regionCount; region++) {
        final cells = game.cellsOf(region);
        final values = [
          for (final cell in cells) game.solutionAt(cell.row, cell.col),
        ];

        expect(values.toSet(), {
          for (var v = 1; v <= cells.length; v++) v,
        }, reason: 'region $region of ${cells.length} cells');
      }
    });

    test('no two touching cells share a number', () {
      final game = SuguruGame(random: Random(4));

      for (var r = 0; r < game.size; r++) {
        for (var c = 0; c < game.size; c++) {
          final value = game.solutionAt(r, c);
          for (var dr = -1; dr <= 1; dr++) {
            for (var dc = -1; dc <= 1; dc++) {
              if (dr == 0 && dc == 0) continue;
              final nr = r + dr;
              final nc = c + dc;
              if (nr < 0 || nr >= game.size) continue;
              if (nc < 0 || nc >= game.size) continue;

              expect(
                game.solutionAt(nr, nc),
                isNot(value),
                reason: '($r,$c) touches ($nr,$nc)',
              );
            }
          }
        }
      }
    });
  });

  group('clues', () {
    test('a board opens with clues on it', () {
      // The old board showed none, because its clues were read off an
      // all-zero grid.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = SuguruGame(difficulty: difficulty, random: Random(seed));

          expect(
            game.clueCount,
            greaterThan(0),
            reason: '${difficulty.name} seed $seed',
          );
        }
      }
    });

    test('a board does not give the whole grid away', () {
      // An earlier draft of this generator shipped a 7×7 with 49 clues of
      // 49 cells, because a dig cut short by the clock was kept anyway.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = SuguruGame(difficulty: difficulty, random: Random(seed));
          final cells = game.size * game.size;

          expect(
            game.clueCount,
            lessThan(cells * 0.6),
            reason:
                '${difficulty.name} seed $seed shows '
                '${game.clueCount} clues of $cells',
          );
        }
      }
    });

    test('a board is not left nearly blank', () {
      // Digging on uniqueness alone produced a 5×5 with one clue.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = SuguruGame(difficulty: difficulty, random: Random(seed));

          expect(
            game.clueCount,
            greaterThanOrEqualTo(3),
            reason: '${difficulty.name} seed $seed',
          );
        }
      }
    });

    test('a clue holds its answer and cannot be changed', () {
      final game = SuguruGame(random: Random(5));

      for (var r = 0; r < game.size; r++) {
        for (var c = 0; c < game.size; c++) {
          if (!game.isFixed(r, c)) continue;

          expect(game.valueAt(r, c), game.solutionAt(r, c));
          expect(game.setValue(r, c, 1), isFalse, reason: 'clues are locked');
        }
      }
    });

    test('cells that are not clues start empty', () {
      final game = SuguruGame(random: Random(6));

      for (var r = 0; r < game.size; r++) {
        for (var c = 0; c < game.size; c++) {
          if (game.isFixed(r, c)) continue;
          expect(game.valueAt(r, c), kEmpty);
        }
      }
    });
  });

  group('uniqueness', () {
    test('a generated board has exactly one answer', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = SuguruGame(difficulty: difficulty, random: Random(seed));

          expect(
            game.countSolutions(limit: 3),
            1,
            reason: '${difficulty.name} seed $seed',
          );
          expect(game.lastSearchExhausted, isFalse);
        }
      }
    });

    test('a board with no clues has more than one answer', () {
      // Guards the counter itself: if it reported 1 regardless, the test
      // above would pass against a generator that never checked.
      final game = _fixedBoard();

      expect(game.countSolutions(limit: 3), greaterThan(1));
    });

    test('an exhausted search is not reported as unique', () {
      final game = SuguruGame(random: Random(7));

      expect(game.countSolutions(limit: 2, maxSteps: 5), lessThanOrEqualTo(1));
      expect(game.lastSearchExhausted, isTrue);
      // The unique check consults the same flag, so a search that gave up
      // cannot pass for a verified puzzle.
      expect(game.countSolutions(limit: 2, maxSteps: 5), lessThanOrEqualTo(1));
    });
  });

  group('playing', () {
    test('a number can be entered and cleared', () {
      final game = _fixedBoard();

      expect(game.setValue(0, 0, 1), isTrue);
      expect(game.valueAt(0, 0), 1);

      expect(game.setValue(0, 0, kEmpty), isTrue);
      expect(game.valueAt(0, 0), kEmpty);
    });

    test('a number above the region size is refused', () {
      // Every region here holds four cells, so 5 is out of range.
      final game = _fixedBoard();

      expect(game.highestFor(0, 0), 4);
      expect(game.setValue(0, 0, 5), isFalse);
      expect(game.valueAt(0, 0), kEmpty);
    });

    test('tapping the same number twice clears the cell', () {
      final game = _fixedBoard();

      game.toggleValue(0, 0, 2);
      expect(game.valueAt(0, 0), 2);

      game.toggleValue(0, 0, 2);
      expect(game.valueAt(0, 0), kEmpty);
    });

    test('moves are counted', () {
      final game = _fixedBoard();
      expect(game.moves, 0);

      game.setValue(0, 0, 1);
      game.setValue(0, 1, 2);

      expect(game.moves, 2);
    });

    test('re-entering the same number is not a move', () {
      final game = _fixedBoard();
      game.setValue(0, 0, 1);

      expect(game.setValue(0, 0, 1), isFalse);
      expect(game.moves, 1);
    });

    test('reset clears the player entries but keeps the clues', () {
      final game = _fixedBoard(
        given: const [
          [true, false, false, false],
          [false, false, false, false],
          [false, false, false, false],
          [false, false, false, false],
        ],
      );

      game.setValue(1, 1, 4);
      game.reset();

      expect(game.valueAt(1, 1), kEmpty);
      expect(game.valueAt(0, 0), 1, reason: 'the clue stays');
      expect(game.moves, 0);
    });
  });

  group('mistakes', () {
    test('a repeated number in a region is flagged', () {
      final game = _fixedBoard();

      game.setValue(0, 0, 1);
      game.setValue(1, 1, 1);

      expect(game.regionRepeats, containsAll([(0, 0), (1, 1)]));
      expect(game.mistakes, isNotEmpty);
    });

    test('the same number in touching cells is flagged', () {
      // (0,1) and (0,2) are in different regions but side by side, so a
      // shared number breaks the no-touching rule and nothing else.
      final game = _fixedBoard();

      game.setValue(0, 1, 1);
      game.setValue(0, 2, 1);

      expect(game.touchingRepeats, containsAll([(0, 1), (0, 2)]));
      expect(
        game.regionRepeats,
        isEmpty,
        reason: 'they are in different regions',
      );
    });

    test('a diagonal touch counts too', () {
      // (1,1) and (2,2) meet only at a corner, in different regions.
      final game = _fixedBoard();

      game.setValue(1, 1, 3);
      game.setValue(2, 2, 3);

      expect(
        game.touchingRepeats,
        containsAll([(1, 1), (2, 2)]),
        reason: 'diagonals count in Suguru',
      );
    });

    test('a correct board has no mistakes', () {
      final game = _fixedBoard();

      for (var r = 0; r < game.size; r++) {
        for (var c = 0; c < game.size; c++) {
          game.setValue(r, c, game.solutionAt(r, c));
        }
      }

      expect(game.mistakes, isEmpty);
    });

    test('a number far from its twin is not flagged', () {
      final game = _fixedBoard();

      game.setValue(0, 0, 1);
      game.setValue(3, 3, 1);

      expect(
        game.mistakes,
        isEmpty,
        reason:
            'they neither touch nor share '
            'a region',
      );
    });
  });

  group('winning', () {
    test('an empty board is not a win', () {
      // The shipped game's actual behaviour: it compared the board with
      // an all-zero solution, so an untouched board was already solved.
      for (final difficulty in Difficulty.values) {
        final game = SuguruGame(difficulty: difficulty, random: Random(8));

        expect(game.isSolved, isFalse, reason: difficulty.name);
      }
    });

    test('filling in the solution wins', () {
      for (final difficulty in Difficulty.values) {
        final game = SuguruGame(difficulty: difficulty, random: Random(9));

        for (var r = 0; r < game.size; r++) {
          for (var c = 0; c < game.size; c++) {
            game.setValue(r, c, game.solutionAt(r, c));
          }
        }

        expect(game.isSolved, isTrue, reason: difficulty.name);
      }
    });

    test('a full board that breaks a rule is not a win', () {
      final game = _fixedBoard();

      // Swap two numbers within a region: still 1..4 once each there, but
      // now touching a twin elsewhere.
      for (var r = 0; r < game.size; r++) {
        for (var c = 0; c < game.size; c++) {
          game.setValue(r, c, game.solutionAt(r, c));
        }
      }
      game.setValue(0, 0, game.solutionAt(0, 1));
      game.setValue(0, 1, game.solutionAt(0, 0));

      expect(game.emptyCount, 0, reason: 'the grid is full');
      expect(game.isSolved, isFalse);
    });

    test('a second valid filling also wins', () {
      // The real distinction between judging by the rules and comparing
      // with the stored grid, and the only test here that can tell them
      // apart. This board has more than one valid filling; a player who
      // finds the other one has solved it, and a check that compares
      // against the stored answer would refuse them.
      //
      // The 4×4 quad board has many valid fillings. This one was found
      // by brute force and differs from the stored answer in 8 of 16
      // cells: the bottom two regions are filled the other way up.
      final game = _fixedBoard();
      expect(
        game.countSolutions(limit: 5),
        greaterThan(1),
        reason: 'the fixture must be genuinely ambiguous',
      );

      const other = [
        [1, 2, 1, 2],
        [3, 4, 3, 4],
        [1, 2, 1, 2],
        [3, 4, 3, 4],
      ];

      var differing = 0;
      for (var r = 0; r < game.size; r++) {
        for (var c = 0; c < game.size; c++) {
          game.setValue(r, c, other[r][c]);
          if (other[r][c] != game.solutionAt(r, c)) differing++;
        }
      }

      expect(differing, 8, reason: 'this really differs from the stored grid');
      expect(game.mistakes, isEmpty, reason: 'it breaks no rule');
      expect(
        game.isSolved,
        isTrue,
        reason: 'a valid filling wins however the stored grid reads',
      );
    });

    test('emptying a cell undoes a win', () {
      final game = _fixedBoard();

      for (var r = 0; r < game.size; r++) {
        for (var c = 0; c < game.size; c++) {
          game.setValue(r, c, game.solutionAt(r, c));
        }
      }
      expect(game.isSolved, isTrue);

      game.setValue(2, 2, kEmpty);

      expect(game.isSolved, isFalse);
      expect(game.emptyCount, 1);
    });

    test('one cell short is not a win', () {
      final game = SuguruGame(random: Random(10));

      for (var r = 0; r < game.size; r++) {
        for (var c = 0; c < game.size; c++) {
          game.setValue(r, c, game.solutionAt(r, c));
        }
      }
      final open = [
        for (var r = 0; r < game.size; r++)
          for (var c = 0; c < game.size; c++)
            if (!game.isFixed(r, c)) (r, c),
      ].first;
      game.setValue(open.$1, open.$2, kEmpty);

      expect(game.isSolved, isFalse);
    });
  });

  group('hints', () {
    test('a hint fills a cell with its answer', () {
      final game = SuguruGame(random: Random(11));

      final cell = game.revealCell();

      expect(cell, isNotNull);
      expect(
        game.valueAt(cell!.$1, cell.$2),
        game.solutionAt(cell.$1, cell.$2),
      );
    });

    test('a hint corrects a wrong number', () {
      final game = _fixedBoard();
      game.setValue(0, 0, 4); // the answer there is 1

      var guard = 0;
      while (game.valueAt(0, 0) != 1 && guard++ < 64) {
        game.revealCell();
      }

      expect(game.valueAt(0, 0), 1);
    });

    test('hints eventually solve the board', () {
      final game = SuguruGame(random: Random(12));

      var guard = 0;
      while (game.revealCell() != null && guard++ < 200) {}

      expect(game.isSolved, isTrue);
    });

    test('a solved board has nothing to reveal', () {
      final game = _fixedBoard();
      for (var r = 0; r < game.size; r++) {
        for (var c = 0; c < game.size; c++) {
          game.setValue(r, c, game.solutionAt(r, c));
        }
      }

      expect(game.revealCell(), isNull);
    });
  });

  group('difficulty', () {
    test('each level sets its grid size', () {
      expect(Difficulty.easy.size, 5);
      expect(Difficulty.medium.size, 6);
      expect(Difficulty.hard.size, 7);
    });

    test('changing level deals a board of the new size', () {
      final game = SuguruGame(difficulty: Difficulty.easy, random: Random(13));
      expect(game.size, 5);

      game.setDifficulty(Difficulty.hard);

      expect(game.size, 7);
      expect(game.difficulty, Difficulty.hard);
      expect(game.solutionIsValid, isTrue);
      expect(game.moves, 0);
    });

    test('every level has a label and a size summary', () {
      for (final difficulty in Difficulty.values) {
        expect(difficulty.summary, '${difficulty.size}×${difficulty.size}');
      }
    });
  });

  group('a new board', () {
    test('differs between seeds', () {
      final a = SuguruGame(random: Random(14));
      final b = SuguruGame(random: Random(15));

      final layoutA = [
        for (var r = 0; r < a.size; r++)
          for (var c = 0; c < a.size; c++) a.regionAt(r, c),
      ];
      final layoutB = [
        for (var r = 0; r < b.size; r++)
          for (var c = 0; c < b.size; c++) b.regionAt(r, c),
      ];

      expect(layoutA, isNot(equals(layoutB)));
    });

    test('the same seed gives the same board', () {
      final a = SuguruGame(random: Random(16));
      final b = SuguruGame(random: Random(16));

      for (var r = 0; r < a.size; r++) {
        for (var c = 0; c < a.size; c++) {
          expect(a.regionAt(r, c), b.regionAt(r, c));
          expect(a.solutionAt(r, c), b.solutionAt(r, c));
        }
      }
    });

    test('a fresh deal resets the move count', () {
      final game = SuguruGame(random: Random(17));
      game.setValue(0, 0, 1);

      game.newGame();

      expect(game.moves, 0);
    });

    test('generation finishes within its budget at every level', () {
      for (final difficulty in Difficulty.values) {
        final clock = Stopwatch()..start();
        SuguruGame(difficulty: difficulty, random: Random(18));
        clock.stop();

        // The budget is 6s per board. An earlier draft recomputed region
        // membership inside the innermost search loop and took 172
        // seconds on one 7×7.
        expect(
          clock.elapsedMilliseconds,
          lessThan(12000),
          reason: difficulty.name,
        );
      }
    });
  });

  group('the fixture constructor', () {
    test('a ragged region grid is rejected', () {
      // It used to fail with a range error from inside the region
      // indexer, several frames from the mistake.
      expect(
        () => SuguruGame.fromRegions(
          const [
            [0, 0],
            [1, 1, 1],
          ],
          const [
            [1, 2],
            [2, 1, 2],
          ],
        ),
        throwsArgumentError,
      );
    });

    test('a solution of the wrong size is rejected', () {
      expect(
        () => SuguruGame.fromRegions(
          const [
            [0, 0],
            [1, 1],
          ],
          const [
            [1, 2],
          ],
        ),
        throwsArgumentError,
      );
    });

    test('a fixture uses the regions it was given', () {
      final game = _fixedBoard();

      expect(game.size, 4);
      expect(game.regionCount, 4);
      expect(game.regionAt(0, 0), game.regionAt(1, 1));
      expect(game.regionAt(0, 0), isNot(game.regionAt(0, 2)));
    });
  });

  group('cells', () {
    test('a cell does not touch itself', () {
      expect(const Cell(1, 1).touches(const Cell(1, 1)), isFalse);
    });

    test('touching covers all eight neighbours', () {
      const centre = Cell(2, 2);
      var touching = 0;
      for (var r = 0; r < 5; r++) {
        for (var c = 0; c < 5; c++) {
          if (centre.touches(Cell(r, c))) touching++;
        }
      }

      expect(touching, 8);
    });

    test('cells with the same position are equal', () {
      expect(const Cell(1, 2), const Cell(1, 2));
      expect(const Cell(1, 2).hashCode, const Cell(1, 2).hashCode);
      expect(const Cell(1, 2), isNot(const Cell(2, 1)));
    });
  });
}
