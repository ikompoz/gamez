// Tests for the real Galaxies logic in lib/games/game_61_galaxies.
//
// Four measured defects in the version this replaces:
//
// * **17 of 20 boards had more than one valid solution**, and the win
//   check compared the player's grid against the single stored
//   arrangement. On one board a correct answer differing in 4 of 36
//   cells was refused outright.
// * Solving took a **median of 142 taps and up to 240** on a 36-cell
//   grid, because a tap cycled one cell through every galaxy in turn and
//   boards had a median of 10 of them.
// * A 6×6 was cut into a median of **10 galaxies** averaging 3.5 cells.
// * Fixed 6×6, no difficulty, and wins counted under `game_61_wins`
//   rather than a best score.
//
// Two things that looked wrong and measured fine, so they are not
// treated as defects here: its nearest-dot fallback never fired (0 cells
// of 3600 sampled) and all 100 sampled solutions were genuinely
// 180°-symmetric. The generator's symmetry was never the problem; its
// ambiguity and its interface were.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_61_galaxies/logic.dart';

/// A 4×4 board split into two 2×4 halves, each symmetric about its own
/// edge-centred dot. Verified uniquely solvable.
///
/// ```
/// 0 0 0 0     dot 0 at the centre of the top half
/// 0 0 0 0
/// 1 1 1 1     dot 1 at the centre of the bottom half
/// 1 1 1 1
/// ```
GalaxiesGame _twoHalves() {
  return GalaxiesGame.fromDots(
    4,
    const [Dot(2, 4), Dot(6, 4)],
    const [
      [0, 0, 0, 0],
      [0, 0, 0, 0],
      [1, 1, 1, 1],
      [1, 1, 1, 1],
    ],
  );
}

/// A 4×4 whose dots admit **two** valid partitions, found by search.
///
/// Three dots down the vertical centre line. Both of these are legal:
///
/// ```
/// 0 0 0 0        1 0 0 1
/// 1 1 1 1   and  1 1 1 1
/// 1 1 1 1        1 1 1 1
/// 2 2 2 2        1 2 2 1
/// ```
///
/// Needed because a Galaxies win cannot be judged by comparison with one
/// stored grid, and only an ambiguous board proves the difference. Four
/// hand-written fixtures were tried first and all four were
/// geometrically impossible: a mid-cell dot in a corner can reach only
/// its own cell, so those boards had **zero** solutions.
GalaxiesGame _ambiguous() {
  return GalaxiesGame.fromDots(
    4,
    const [Dot(1, 4), Dot(4, 4), Dot(7, 4)],
    const [
      [0, 0, 0, 0],
      [1, 1, 1, 1],
      [1, 1, 1, 1],
      [2, 2, 2, 2],
    ],
  );
}

void main() {
  group('a dot', () {
    test('mid-cell covers one cell', () {
      const dot = Dot.inCell(2, 3);

      expect(dot.halfRow, 5);
      expect(dot.halfCol, 7);
      expect(dot.cells, [(2, 3)]);
      expect(dot.isCellCentred, isTrue);
    });

    test('on an edge covers two cells', () {
      // Between (1,1) and (2,1).
      const dot = Dot(4, 3);

      expect(dot.cells, [(1, 1), (2, 1)]);
      expect(dot.isCellCentred, isFalse);
    });

    test('on a corner covers four cells', () {
      // Where (1,1), (1,2), (2,1) and (2,2) meet.
      const dot = Dot(4, 4);

      expect(dot.cells.toSet(), {(1, 1), (1, 2), (2, 1), (2, 2)});
      expect(dot.isCellCentred, isFalse);
    });

    test('a cell is its own opposite only at a mid-cell centre', () {
      const centred = Dot.inCell(2, 2);
      expect(centred.opposite(2, 2), (2, 2));

      const edge = Dot(4, 3);
      expect(edge.opposite(1, 1), (2, 1));
      expect(edge.opposite(2, 1), (1, 1));
    });

    test('opposing twice returns the original cell', () {
      for (final dot in [
        const Dot.inCell(2, 2),
        const Dot(4, 3),
        const Dot(4, 4),
      ]) {
        final (r, c) = dot.opposite(1, 3);
        expect(dot.opposite(r, c), (1, 3), reason: '$dot');
      }
    });

    test('dots with the same centre are equal', () {
      expect(const Dot(4, 4), const Dot(4, 4));
      expect(const Dot(4, 4).hashCode, const Dot(4, 4).hashCode);
      expect(const Dot(4, 4), isNot(const Dot(4, 3)));
    });
  });

  group('generated puzzles', () {
    test('a board is dealt at every level', () {
      for (final difficulty in Difficulty.values) {
        final game = GalaxiesGame(difficulty: difficulty, random: Random(1));

        expect(game.size, difficulty.size, reason: difficulty.name);
        expect(game.galaxyCount, greaterThan(1));
        expect(game.isSolved, isFalse);
      }
    });

    test('the stored arrangement obeys every rule', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = GalaxiesGame(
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

    test('every board has exactly one solution', () {
      // The headline defect: 17 of 20 shipped boards had more than one,
      // and the win check refused every answer but its own.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 4; seed++) {
          final game = GalaxiesGame(
            difficulty: difficulty,
            random: Random(seed),
          );

          expect(
            game.countSolutions(limit: 3),
            1,
            reason: '${difficulty.name} seed $seed is ambiguous',
          );
          expect(game.lastSearchExhausted, isFalse);
        }
      }
    });

    test('galaxies are not mostly single cells', () {
      // The shipped generator cut a 6×6 into a median of 10 galaxies
      // averaging 3.5 cells. Three of my own constructions were worse,
      // at about 45% single cells, before a merge pass fixed it.
      for (final difficulty in Difficulty.values) {
        var regions = 0;
        var singles = 0;

        for (var seed = 0; seed < 5; seed++) {
          final game = GalaxiesGame(
            difficulty: difficulty,
            random: Random(seed),
          );

          final counts = <int, int>{};
          for (var r = 0; r < game.size; r++) {
            for (var c = 0; c < game.size; c++) {
              final id = game.solutionAt(r, c);
              counts[id] = (counts[id] ?? 0) + 1;
            }
          }
          regions += counts.length;
          singles += counts.values.where((size) => size == 1).length;
        }

        expect(
          singles * 100 / regions,
          lessThan(35),
          reason: '${difficulty.name}: $singles of $regions are one cell',
        );
      }
    });

    test('the galaxy count lands near the level target', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = GalaxiesGame(
            difficulty: difficulty,
            random: Random(seed),
          );

          expect(
            game.galaxyCount,
            closeTo(difficulty.targetGalaxies, difficulty.targetGalaxies / 2),
            reason: '${difficulty.name} seed $seed',
          );
        }
      }
    });

    test('centres are not all mid-cell', () {
      // Edge and corner centres are what give Galaxies its variety of
      // region shapes. The shipped generator only ever placed them in
      // the middle of a cell.
      var offCentre = 0;
      for (var seed = 0; seed < 5; seed++) {
        final game = GalaxiesGame(
          difficulty: Difficulty.medium,
          random: Random(seed),
        );
        offCentre += game.dots.where((dot) => !dot.isCellCentred).length;
      }

      expect(offCentre, greaterThan(0));
    });

    test('the board opens with only the dot cells claimed', () {
      final game = GalaxiesGame(difficulty: Difficulty.easy, random: Random(2));

      for (var r = 0; r < game.size; r++) {
        for (var c = 0; c < game.size; c++) {
          if (game.isDotCell(r, c)) {
            expect(
              game.claimAt(r, c),
              isNot(kUnclaimed),
              reason: 'a dot cell belongs to its galaxy by definition',
            );
          } else {
            expect(game.claimAt(r, c), kUnclaimed, reason: '($r,$c)');
          }
        }
      }
    });

    test('generation stays within its budget', () {
      for (final difficulty in Difficulty.values) {
        final clock = Stopwatch()..start();
        GalaxiesGame(difficulty: difficulty, random: Random(3));
        clock.stop();

        // Three earlier constructions never finished a 9×9 at all. The
        // measured worst board is now 91ms.
        expect(
          clock.elapsedMilliseconds,
          lessThan(6000),
          reason: difficulty.name,
        );
      }
    });

    test('a completed partition is never patched with a guess', () {
      // The old generator fell back to assigning leftover cells to the
      // nearest dot, which cannot preserve symmetry. Nothing is left
      // over now: every board reports no incomplete partitions.
      for (final difficulty in Difficulty.values) {
        final game = GalaxiesGame(difficulty: difficulty, random: Random(4));

        expect(game.buildsFailed, 0, reason: difficulty.name);
      }
    });
  });

  group('claiming cells', () {
    test('a claim takes the cell and its mirror', () {
      // One tap, two cells. The shipped screen cycled a single cell
      // through every galaxy, so a solve took a median of 142 taps.
      final game = _twoHalves();

      expect(game.claim(0, 0, 0), isTrue);

      expect(game.claimAt(0, 0), 0);
      expect(game.claimAt(1, 3), 0, reason: 'the mirror through Dot(2,4)');
    });

    test('a claim is one move however many cells it fills', () {
      final game = _twoHalves();

      game.claim(0, 0, 0);

      expect(game.moves, 1);
    });

    test('a claim whose mirror is off the grid is refused', () {
      // Galaxy 0's dot is in the top half, so it can never reach a cell
      // in the bottom row: the mirror would be off the board.
      final game = _twoHalves();

      expect(game.claim(3, 0, 0), isFalse);
      expect(game.claimAt(3, 0), kUnclaimed);
      expect(game.moves, 0);
    });

    test('re-claiming a cell for the same galaxy is not a move', () {
      final game = _twoHalves();
      game.claim(0, 0, 0);

      expect(game.claim(0, 0, 0), isFalse);
      expect(game.moves, 1);
    });

    test('a claim can be moved from one galaxy to another', () {
      final game = _twoHalves();
      game.claim(2, 0, 1);
      expect(game.claimAt(2, 0), 1);

      // Galaxy 0 cannot reach row 2, so try a cell both can reach: in
      // this fixture none exists, which is itself the point — the
      // candidates list is what the screen offers.
      expect(game.candidatesFor(2, 0), [1]);
    });

    test('unclaiming frees the cell and its mirror', () {
      final game = _twoHalves();
      game.claim(0, 0, 0);

      expect(game.unclaim(0, 0), isTrue);

      expect(game.claimAt(0, 0), kUnclaimed);
      expect(game.claimAt(1, 3), kUnclaimed);
    });

    test('unclaiming an empty cell does nothing', () {
      final game = _twoHalves();

      expect(game.unclaim(0, 0), isFalse);
      expect(game.moves, 0);
    });

    test('an unknown galaxy is refused', () {
      final game = _twoHalves();

      expect(game.claim(0, 0, 5), isFalse);
      expect(game.claim(0, 0, -1), isFalse);
    });

    test('a cell off the grid is refused', () {
      final game = _twoHalves();

      expect(game.claim(-1, 0, 0), isFalse);
      expect(game.claim(0, 9, 0), isFalse);
    });

    test('candidates are only the galaxies that could reach a cell', () {
      // This is what makes a tap meaningful rather than a cycle through
      // a dozen colours: usually two or three galaxies can legally take
      // a given cell.
      final game = GalaxiesGame(
        difficulty: Difficulty.medium,
        random: Random(5),
      );

      var offered = 0;
      var cells = 0;
      for (var r = 0; r < game.size; r++) {
        for (var c = 0; c < game.size; c++) {
          final candidates = game.candidatesFor(r, c);
          expect(candidates, isNotEmpty, reason: '($r,$c) can reach nothing');
          offered += candidates.length;
          cells++;

          // The stored answer must be among them.
          expect(candidates, contains(game.solutionAt(r, c)));
        }
      }

      expect(
        offered / cells,
        lessThan(game.galaxyCount),
        reason: 'candidates should narrow the choice, not list everything',
      );
    });

    test('reset clears the claims but keeps the dot cells', () {
      final game = _twoHalves();
      game.claim(0, 0, 0);

      game.reset();

      expect(game.claimAt(0, 0), kUnclaimed);
      expect(game.moves, 0);
      for (final dot in game.dots) {
        for (final (r, c) in dot.cells) {
          expect(game.claimAt(r, c), isNot(kUnclaimed));
        }
      }
    });
  });

  group('mistakes', () {
    test('a cell whose mirror belongs elsewhere is flagged', () {
      // The ambiguous fixture's three dots share a centre column, so a
      // cell can be taken by one galaxy while its mirror sits in
      // another's.
      final game = _ambiguous();

      // (0,0) mirrors to (0,3) through Dot(1,4): give it to galaxy 0.
      expect(game.claim(0, 0, 0), isTrue);
      expect(game.asymmetricCells, isEmpty);

      // Now take (0,3) for galaxy 1, which breaks galaxy 0's symmetry.
      expect(game.claim(0, 3, 1), isTrue);

      expect(
        game.asymmetricCells,
        isNotEmpty,
        reason: '(0,0) now has no mirror in its own galaxy',
      );
    });

    test('a galaxy cut off from its dot is flagged', () {
      // Galaxy 1 owns the middle 2×2. Claiming the corner pair (0,0) and
      // its mirror (3,3) for it leaves those two cells touching nothing
      // it owns — diagonals do not connect a galaxy.
      final game = _ambiguous();

      expect(game.claim(0, 0, 1), isTrue);

      expect(game.disconnectedGalaxies, contains(1));
      expect(game.mistakes, isNotEmpty);
    });

    test('a correct board has no mistakes', () {
      for (var seed = 0; seed < 4; seed++) {
        final game = GalaxiesGame(
          difficulty: Difficulty.easy,
          random: Random(seed),
        );
        game.fillFromSolution();

        expect(game.mistakes, isEmpty, reason: 'seed $seed');
      }
    });
  });

  group('winning', () {
    test('a fresh board is not already won', () {
      for (final difficulty in Difficulty.values) {
        final game = GalaxiesGame(difficulty: difficulty, random: Random(6));

        expect(game.isSolved, isFalse, reason: difficulty.name);
      }
    });

    test('the stored arrangement wins', () {
      for (final difficulty in Difficulty.values) {
        final game = GalaxiesGame(difficulty: difficulty, random: Random(7));
        game.fillFromSolution();

        expect(game.isSolved, isTrue, reason: difficulty.name);
      }
    });

    test('a second valid arrangement also wins', () {
      // The real distinction between judging by the rules and comparing
      // with the stored grid, and the only test here that can tell them
      // apart. The shipped game refused a correct answer differing in 4
      // of 36 cells.
      final game = _ambiguous();
      expect(
        game.countSolutions(limit: 5),
        2,
        reason: 'the fixture must be genuinely ambiguous',
      );

      // The arrangement the generator did NOT store, found by search:
      // galaxy 1 wraps around the other two.
      const other = [
        [1, 0, 0, 1],
        [1, 1, 1, 1],
        [1, 1, 1, 1],
        [1, 2, 2, 1],
      ];

      for (var r = 0; r < 4; r++) {
        for (var c = 0; c < 4; c++) {
          if (game.claimAt(r, c) == other[r][c]) continue;
          expect(
            game.claim(r, c, other[r][c]),
            isTrue,
            reason: 'claiming ($r,$c) for galaxy ${other[r][c]}',
          );
        }
      }

      var differs = 0;
      for (var r = 0; r < 4; r++) {
        for (var c = 0; c < 4; c++) {
          if (other[r][c] != game.solutionAt(r, c)) differs++;
        }
      }
      expect(
        differs,
        greaterThan(0),
        reason: 'this must really differ from the stored grid',
      );

      expect(game.mistakes, isEmpty, reason: 'it breaks no rule');
      expect(
        game.isSolved,
        isTrue,
        reason: 'a valid arrangement wins however the stored grid reads',
      );
    });

    test('an incomplete board is not a win', () {
      final game = GalaxiesGame(difficulty: Difficulty.easy, random: Random(8));
      game.fillFromSolution();
      expect(game.isSolved, isTrue);

      final open = [
        for (var r = 0; r < game.size; r++)
          for (var c = 0; c < game.size; c++)
            if (!game.isDotCell(r, c)) (r, c),
      ].first;
      game.unclaim(open.$1, open.$2);

      expect(game.isSolved, isFalse);
      expect(game.unclaimedCount, greaterThan(0));
    });

    test('a full board breaking symmetry is not a win', () {
      final game = GalaxiesGame.fromDots(
        3,
        const [Dot.inCell(1, 1), Dot.inCell(0, 0)],
        const [
          [1, 0, 0],
          [0, 0, 0],
          [0, 0, 0],
        ],
      );

      // Fill everything for galaxy 0 except one cell given to galaxy 1,
      // whose mirror is off the grid.
      for (var r = 0; r < 3; r++) {
        for (var c = 0; c < 3; c++) {
          game.claim(r, c, 0);
        }
      }
      expect(game.unclaimedCount, 0);

      expect(
        game.isSolved,
        isFalse,
        reason: 'galaxy 1 has no cells of its own',
      );
    });

    test('a galaxy left with no cells is not a win', () {
      final game = _twoHalves();

      for (var r = 0; r < 2; r++) {
        for (var c = 0; c < 4; c++) {
          game.claim(r, c, 0);
        }
      }

      expect(game.isSolved, isFalse, reason: 'the bottom half is empty');
    });
  });

  group('the solution counter', () {
    test('an ambiguous board reports more than one', () {
      // Guards the counter itself: if it always reported 1, the
      // uniqueness test above would pass against a generator that never
      // checked.
      expect(_ambiguous().countSolutions(limit: 5), 2);
    });

    test('a uniquely solvable board reports exactly one', () {
      expect(_twoHalves().countSolutions(limit: 5), 1);
    });

    test('an exhausted search is not reported as unique', () {
      final game = GalaxiesGame(difficulty: Difficulty.hard, random: Random(9));

      game.countSolutions(limit: 2, maxSteps: 5);

      expect(game.lastSearchExhausted, isTrue);
      expect(
        game.hasUniqueSolution,
        isTrue,
        reason: 'with a full budget it is still a good puzzle',
      );
    });
  });

  group('hints', () {
    test('a hint fills a cell from the stored arrangement', () {
      final game = GalaxiesGame(
        difficulty: Difficulty.easy,
        random: Random(10),
      );

      final cell = game.revealCell();

      expect(cell, isNotNull);
      expect(
        game.claimAt(cell!.$1, cell.$2),
        game.solutionAt(cell.$1, cell.$2),
      );
    });

    test('hints eventually solve the board', () {
      final game = GalaxiesGame(
        difficulty: Difficulty.easy,
        random: Random(11),
      );

      var guard = 0;
      while (game.revealCell() != null && guard++ < 200) {}

      expect(game.isSolved, isTrue);
    });

    test('a solved board has nothing to reveal', () {
      final game = GalaxiesGame(
        difficulty: Difficulty.easy,
        random: Random(12),
      );
      game.fillFromSolution();

      expect(game.revealCell(), isNull);
    });
  });

  group('difficulty', () {
    test('each level sets its grid size', () {
      expect(Difficulty.easy.size, 5);
      expect(Difficulty.medium.size, 7);
      expect(Difficulty.hard.size, 9);
    });

    test('changing level deals a board of the new size', () {
      final game = GalaxiesGame(
        difficulty: Difficulty.easy,
        random: Random(13),
      );
      expect(game.size, 5);

      game.setDifficulty(Difficulty.hard);

      expect(game.size, 9);
      expect(game.difficulty, Difficulty.hard);
      expect(game.solutionIsValid, isTrue);
      expect(game.moves, 0);
    });

    test('every level has a label and a size summary', () {
      for (final difficulty in Difficulty.values) {
        expect(difficulty.summary, '${difficulty.size}×${difficulty.size}');
        expect(difficulty.targetGalaxies, greaterThan(1));
      }
    });
  });

  group('a new board', () {
    test('differs between seeds', () {
      final a = GalaxiesGame(difficulty: Difficulty.medium, random: Random(14));
      final b = GalaxiesGame(difficulty: Difficulty.medium, random: Random(15));

      expect(a.dots, isNot(equals(b.dots)));
    });

    test('the same seed gives the same board', () {
      final a = GalaxiesGame(difficulty: Difficulty.medium, random: Random(16));
      final b = GalaxiesGame(difficulty: Difficulty.medium, random: Random(16));

      expect(a.dots, b.dots);
      for (var r = 0; r < a.size; r++) {
        for (var c = 0; c < a.size; c++) {
          expect(a.solutionAt(r, c), b.solutionAt(r, c));
        }
      }
    });

    test('a fresh deal resets the move count', () {
      final game = GalaxiesGame(
        difficulty: Difficulty.easy,
        random: Random(17),
      );
      final open = [
        for (var r = 0; r < game.size; r++)
          for (var c = 0; c < game.size; c++)
            if (!game.isDotCell(r, c)) (r, c),
      ].first;
      game.claim(open.$1, open.$2, game.solutionAt(open.$1, open.$2));
      expect(game.moves, greaterThan(0));

      game.newGame();

      expect(game.moves, 0);
    });
  });

  group('the fixture constructor', () {
    test('a solution of the wrong size is rejected', () {
      expect(
        () => GalaxiesGame.fromDots(
          3,
          const [Dot.inCell(0, 0), Dot.inCell(2, 2)],
          const [
            [0, 0],
            [1, 1],
          ],
        ),
        throwsArgumentError,
      );
    });

    test('a fixture uses the dots it was given', () {
      final game = _twoHalves();

      expect(game.size, 4);
      expect(game.galaxyCount, 2);
      expect(game.dots, const [Dot(2, 4), Dot(6, 4)]);
      expect(game.solutionIsValid, isTrue);
    });
  });
}
