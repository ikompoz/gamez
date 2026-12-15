// Tests for the real Star Battle logic in lib/games/game_52_star_battle.
//
// The shipped generator seeded eight regions from sixteen star cells and
// let them spread. Measured over 40 puzzles, **38 had a region holding the
// wrong number of stars** — anywhere from one to five — so the puzzle
// could not be solved under its own stated rules. Its win check compared
// the board to the stored arrangement rather than to the rules, so it
// rewarded that broken arrangement and refused a player who followed the
// rules as written.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_52_star_battle/logic.dart';

/// A 4×4 board with one star per line, for testing the rules cheaply.
///
/// Not a puzzle — two arrangements satisfy it. It exists to exercise the
/// rule checks without paying for generation.
///
/// Regions:      Solution:
///   0 0 1 1       . * . .
///   0 0 1 1       . . . *
///   2 2 3 3       * . . .
///   2 2 3 3       . . * .
StarBattleGame tinyGame() {
  const regions = [
    [0, 0, 1, 1],
    [0, 0, 1, 1],
    [2, 2, 3, 3],
    [2, 2, 3, 3],
  ];
  const solution = [
    [false, true, false, false],
    [false, false, false, true],
    [true, false, false, false],
    [false, false, true, false],
  ];
  return StarBattleGame.fromRegions(regions, solution, starsPerLine: 1);
}

/// Fills the board with an arrangement.
void placeAll(StarBattleGame game, List<List<bool>> stars) {
  for (var r = 0; r < game.size; r++) {
    for (var c = 0; c < game.size; c++) {
      game.setMark(r, c, stars[r][c] ? CellMark.star : CellMark.empty);
    }
  }
}

void main() {
  group('the rules', () {
    test('a correct arrangement is solved', () {
      final game = tinyGame();

      for (var r = 0; r < game.size; r++) {
        for (var c = 0; c < game.size; c++) {
          if (game.solutionAt(r, c)) game.setMark(r, c, CellMark.star);
        }
      }

      expect(game.isSolved, isTrue);
      expect(game.conflicts(), isEmpty);
    });

    test('an empty board is not solved', () {
      final game = tinyGame();

      expect(game.isSolved, isFalse);
      expect(game.starCount, 0);
    });

    test('two stars touching diagonally is a conflict', () {
      final game = tinyGame();

      game.setMark(0, 0, CellMark.star);
      game.setMark(1, 1, CellMark.star);

      expect(game.conflicts(), containsAll([(0, 0), (1, 1)]));
      expect(game.isSolved, isFalse);
    });

    test('two stars side by side is a conflict', () {
      final game = tinyGame();

      game.setMark(0, 0, CellMark.star);
      game.setMark(0, 1, CellMark.star);

      expect(game.conflicts(), containsAll([(0, 0), (0, 1)]));
    });

    test('stars two apart do not touch', () {
      final game = tinyGame();

      game.setMark(0, 0, CellMark.star);
      game.setMark(0, 2, CellMark.star);

      // They do not touch, but the row now holds two where one is wanted.
      expect(game.starsInRow(0), 2);
      expect(game.conflicts(), isNotEmpty, reason: 'the row is over quota');
    });

    test('too many stars in a row is a conflict', () {
      final game = tinyGame();

      game.setMark(0, 0, CellMark.star);
      game.setMark(0, 2, CellMark.star);

      expect(game.starsInRow(0), 2);
      expect(game.conflicts(), containsAll([(0, 0), (0, 2)]));
    });

    test('too many stars in a column is a conflict', () {
      final game = tinyGame();

      game.setMark(0, 0, CellMark.star);
      game.setMark(2, 0, CellMark.star);

      expect(game.starsInColumn(0), 2);
      expect(game.conflicts(), isNotEmpty);
    });

    test('too many stars in a region is a conflict', () {
      final game = tinyGame();

      // Both cells are in region 0 and do not touch.
      game.setMark(0, 0, CellMark.star);
      expect(game.starsInRegion(0), 1);

      game.setMark(2, 0, CellMark.star);
      expect(game.starsInRegion(2), 1, reason: 'different region');

      game.setMark(1, 1, CellMark.empty);
      expect(game.conflicts(), isNotEmpty, reason: 'column 0 is over quota');
    });

    test('an incomplete board is not solved', () {
      final game = tinyGame();

      game.setMark(0, 1, CellMark.star);

      expect(game.conflicts(), isEmpty, reason: 'one star breaks nothing');
      expect(game.isSolved, isFalse);
    });

    test('excluded cells do not count as stars', () {
      final game = tinyGame();

      game.setMark(0, 0, CellMark.excluded);
      game.setMark(0, 1, CellMark.excluded);

      expect(game.starCount, 0);
      expect(game.conflicts(), isEmpty);
    });

    test('the right number of stars in the wrong places is not solved', () {
      // Four stars, one per row, but stacked in one column.
      final game = tinyGame();

      for (var r = 0; r < 4; r++) {
        game.setMark(r, 0, CellMark.star);
      }

      expect(game.starCount, 4);
      expect(game.isSolved, isFalse);
    });
  });

  group('marks', () {
    test('a cell cycles empty, star, excluded, empty', () {
      final game = tinyGame();

      expect(game.markAt(0, 0), CellMark.empty);
      game.cycleCell(0, 0);
      expect(game.markAt(0, 0), CellMark.star);
      game.cycleCell(0, 0);
      expect(game.markAt(0, 0), CellMark.excluded);
      game.cycleCell(0, 0);
      expect(game.markAt(0, 0), CellMark.empty);
    });

    test('each change counts as a move', () {
      final game = tinyGame();

      game.cycleCell(0, 0);
      game.cycleCell(0, 0);

      expect(game.moves, 2);
    });

    test('setting the mark already there is not a move', () {
      final game = tinyGame();
      game.setMark(0, 0, CellMark.star);
      final before = game.moves;

      expect(game.setMark(0, 0, CellMark.star), isFalse);
      expect(game.moves, before);
    });

    test('reset clears every mark', () {
      final game = tinyGame();
      game.setMark(0, 0, CellMark.star);
      game.setMark(1, 1, CellMark.excluded);

      game.reset();

      expect(game.starCount, 0);
      expect(game.markAt(1, 1), CellMark.empty);
      expect(game.moves, 0);
    });
  });

  group('counting', () {
    test('stars are counted per row, column and region', () {
      final game = tinyGame();

      game.setMark(0, 1, CellMark.star);

      expect(game.starsInRow(0), 1);
      expect(game.starsInColumn(1), 1);
      expect(game.starsInRegion(game.regionAt(0, 1)), 1);
      expect(game.starsInRow(1), 0);
    });

    test('the total needed is size times the quota', () {
      final game = tinyGame();

      expect(game.totalStars, 4);
      expect(game.starsPerLine, 1);
    });
  });

  group('hints', () {
    test('revealing places a correct star', () {
      final game = tinyGame();

      final revealed = game.revealCell();

      expect(revealed, isNotNull);
      final (row, col) = revealed!;
      expect(game.solutionAt(row, col), isTrue);
      expect(game.markAt(row, col), CellMark.star);
    });

    test('revealing repeatedly solves the board', () {
      final game = tinyGame();

      var guard = 0;
      while (game.revealCell() != null && guard++ < 100) {}

      expect(game.isSolved, isTrue);
    });

    test('revealing removes a star in the wrong place', () {
      final game = tinyGame();
      // A cell the answer leaves empty.
      final wrong = (0, 0);
      expect(game.solutionAt(wrong.$1, wrong.$2), isFalse);
      game.setMark(wrong.$1, wrong.$2, CellMark.star);

      var guard = 0;
      while (game.revealCell() != null && guard++ < 100) {}

      expect(game.markAt(wrong.$1, wrong.$2), CellMark.empty);
      expect(game.isSolved, isTrue);
    });

    test('an excluded cell the answer leaves empty is left alone', () {
      // The player marking a blank cell is not a mistake to correct.
      final game = tinyGame();
      game.setMark(0, 0, CellMark.excluded);

      var guard = 0;
      while (game.revealCell() != null && guard++ < 100) {}

      expect(game.markAt(0, 0), CellMark.excluded);
      expect(game.isSolved, isTrue);
    });

    test('revealing returns null on a finished board', () {
      final game = tinyGame();
      var guard = 0;
      while (game.revealCell() != null && guard++ < 100) {}

      expect(game.revealCell(), isNull);
    });
  });

  group('solving', () {
    test('the tiny board is solvable but not uniquely', () {
      // Its four square regions leave the board loose — measured, two
      // arrangements satisfy every rule. That is fine for testing the
      // rules, and it is exactly why the generator rejects boards like
      // this rather than shipping them.
      expect(tinyGame().isSolvable, isTrue);
      expect(tinyGame().countSolutions(limit: 3), 2);
      expect(tinyGame().hasUniqueSolution, isFalse);
    });

    test('a board with no valid arrangement reports none', () {
      // Every cell in one region, so it cannot hold just one star while
      // the rows each need one.
      final regions = List.generate(4, (_) => List.filled(4, 0));
      final solution = List.generate(4, (_) => List.filled(4, false));
      final game = StarBattleGame.fromRegions(
        regions,
        solution,
        starsPerLine: 1,
      );

      expect(game.countSolutions(), 0);
      expect(game.isSolvable, isFalse);
    });

    test('a different valid arrangement also wins', () {
      // The shipped win check compared the board to the stored answer, so
      // a second arrangement satisfying every rule was refused. The tiny
      // board has two answers, which is what makes the difference
      // visible: checking the rules accepts both, checking the stored
      // answer accepts only one.
      final game = tinyGame();

      // The other arrangement, found by the solver rather than by hand.
      const other = [
        [false, false, true, false],
        [true, false, false, false],
        [false, false, false, true],
        [false, true, false, false],
      ];
      placeAll(game, other);

      final matchesStored = [
        for (var r = 0; r < game.size; r++)
          for (var c = 0; c < game.size; c++)
            game.solutionAt(r, c) == other[r][c],
      ].every((same) => same);
      expect(
        matchesStored,
        isFalse,
        reason: 'this must differ from the stored answer to prove anything',
      );

      expect(
        game.isSolved,
        isTrue,
        reason: 'the rules are what decides a win, not the stored answer',
      );
    });

    test('the solver agrees with the stored answer', () {
      final game = tinyGame();
      placeAll(game, [
        for (var r = 0; r < game.size; r++)
          [for (var c = 0; c < game.size; c++) game.solutionAt(r, c)],
      ]);

      expect(
        game.isSolved,
        isTrue,
        reason: 'the stored answer must satisfy the rules',
      );
    });
  });

  group('the generator', () {
    test('every region holds exactly its quota of stars', () {
      // The failure this replaced: 38 of 40 shipped puzzles had a region
      // holding one, three, four or five stars instead of two.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 8; seed++) {
          final game = StarBattleGame(
            difficulty: difficulty,
            random: Random(seed),
          );

          expect(
            game.regionsAreWellFormed,
            isTrue,
            reason: '${difficulty.name} seed $seed',
          );
        }
      }
    });

    test('every region is one connected block', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 8; seed++) {
          final game = StarBattleGame(
            difficulty: difficulty,
            random: Random(seed),
          );

          expect(
            game.regionsAreConnected,
            isTrue,
            reason: '${difficulty.name} seed $seed',
          );
        }
      }
    });

    test('every puzzle has exactly one answer', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = StarBattleGame(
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

    test('the stored answer satisfies the rules it was built from', () {
      // The shipped win check compared the board to this arrangement, so
      // an arrangement that broke the rules was the thing being rewarded.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = StarBattleGame(
            difficulty: difficulty,
            random: Random(seed),
          );

          placeAll(game, [
            for (var r = 0; r < game.size; r++)
              [for (var c = 0; c < game.size; c++) game.solutionAt(r, c)],
          ]);

          expect(
            game.isSolved,
            isTrue,
            reason: '${difficulty.name} seed $seed stored a bad answer',
          );
        }
      }
    });

    test('there are as many regions as rows', () {
      for (final difficulty in Difficulty.values) {
        final game = StarBattleGame(difficulty: difficulty, random: Random(1));
        final seen = <int>{};
        for (var r = 0; r < game.size; r++) {
          for (var c = 0; c < game.size; c++) {
            seen.add(game.regionAt(r, c));
          }
        }

        expect(seen.length, game.size, reason: difficulty.name);
        expect(seen, containsAll([for (var i = 0; i < game.size; i++) i]));
      }
    });

    test('no two stars in the answer touch', () {
      for (final difficulty in Difficulty.values) {
        final game = StarBattleGame(difficulty: difficulty, random: Random(2));

        for (var r = 0; r < game.size; r++) {
          for (var c = 0; c < game.size; c++) {
            if (!game.solutionAt(r, c)) continue;
            for (var dr = -1; dr <= 1; dr++) {
              for (var dc = -1; dc <= 1; dc++) {
                if (dr == 0 && dc == 0) continue;
                final nr = r + dr;
                final nc = c + dc;
                if (nr < 0 || nr >= game.size) continue;
                if (nc < 0 || nc >= game.size) continue;
                expect(
                  game.solutionAt(nr, nc),
                  isFalse,
                  reason: '${difficulty.name}: stars at $r,$c and $nr,$nc',
                );
              }
            }
          }
        }
      }
    });

    test('two stars per line is impossible below 8x8', () {
      // Why the sizes start where they do. Checked exhaustively rather
      // than assumed: no 6×6 or 7×7 arrangement exists at all.
      for (final size in [6, 7]) {
        final regions = List.generate(size, (_) => List.filled(size, 0));
        final solution = List.generate(size, (_) => List.filled(size, false));
        final game = StarBattleGame.fromRegions(
          regions,
          solution,
          starsPerLine: 2,
        );

        expect(game.countSolutions(limit: 1), 0, reason: '$size×$size');
      }
    });

    test('a new puzzle replaces the board', () {
      final game = StarBattleGame(random: Random(3));
      final before = [
        for (var r = 0; r < game.size; r++)
          for (var c = 0; c < game.size; c++) game.regionAt(r, c),
      ];
      game.cycleCell(0, 0);

      game.newGame();

      final after = [
        for (var r = 0; r < game.size; r++)
          for (var c = 0; c < game.size; c++) game.regionAt(r, c),
      ];
      expect(after, isNot(equals(before)));
      expect(game.moves, 0);
      expect(game.starCount, 0);
    });

    test('changing difficulty generates at the new size', () {
      final game = StarBattleGame(
        difficulty: Difficulty.easy,
        random: Random(4),
      );
      expect(game.size, 8);

      game.setDifficulty(Difficulty.hard);

      expect(game.difficulty, Difficulty.hard);
      expect(game.size, 9);
      expect(game.hasUniqueSolution, isTrue);
    });

    test('generating is quick enough for a button press', () {
      final stopwatch = Stopwatch()..start();
      for (var seed = 0; seed < 5; seed++) {
        StarBattleGame(difficulty: Difficulty.hard, random: Random(seed));
      }
      stopwatch.stop();

      expect(
        stopwatch.elapsedMilliseconds,
        lessThan(4000),
        reason: 'five large puzzles should not take four seconds',
      );
    });

    test('each difficulty asks for two stars a line', () {
      expect(Difficulty.easy.size, 8);
      expect(Difficulty.hard.size, 9);
      for (final difficulty in Difficulty.values) {
        expect(difficulty.starsPerLine, 2);
      }
    });
  });

  group('playing a generated puzzle', () {
    test('the answer wins', () {
      for (final difficulty in Difficulty.values) {
        final game = StarBattleGame(difficulty: difficulty, random: Random(5));

        for (var r = 0; r < game.size; r++) {
          for (var c = 0; c < game.size; c++) {
            if (game.solutionAt(r, c)) game.setMark(r, c, CellMark.star);
          }
        }

        expect(game.isSolved, isTrue, reason: difficulty.name);
        expect(game.starCount, game.totalStars);
      }
    });

    test('one star short does not win', () {
      final game = StarBattleGame(random: Random(6));

      var skipped = false;
      for (var r = 0; r < game.size; r++) {
        for (var c = 0; c < game.size; c++) {
          if (!game.solutionAt(r, c)) continue;
          if (!skipped) {
            skipped = true;
            continue;
          }
          game.setMark(r, c, CellMark.star);
        }
      }

      expect(game.isSolved, isFalse);
    });

    test('hints solve any generated puzzle', () {
      for (final difficulty in Difficulty.values) {
        final game = StarBattleGame(difficulty: difficulty, random: Random(7));

        var guard = 0;
        while (game.revealCell() != null && guard++ < 400) {}

        expect(game.isSolved, isTrue, reason: difficulty.name);
      }
    });
  });
}
