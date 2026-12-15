// Tests for the real Mochikoro logic in lib/games/game_66_mochikoro.
//
// The version this replaces could not be completed at all, and the
// reason had nothing to do with its generator. A clue cell was
// untappable while the board began entirely undecided, so a clue cell
// stayed undecided forever — and the win check returned on the first
// undecided cell it found. **0 of 200 boards were winnable**, every one
// of which had at least four clues.
//
// Its generator was independently broken. It placed random rectangles,
// checking only that they did not *overlap* and never that they did not
// *touch*, so neighbouring rectangles fused into one region holding
// several clues: **200 of 200 boards had merged islands**. Measured
// against the game's own rules, its reference solution had a broken
// connected region on **178 of 200** boards, a forbidden 2×2 block on
// **160 of 200**, **281 non-rectangular regions** and **319 regions
// without exactly one clue equal to their area**. The win check then
// compared the board against that solution, so only **1 of 200** would
// have accepted its own answer.
//
// The shipped file's comment also had the colours inverted — it called
// the numbered rectangles "white islands" and put the connectivity and
// 2×2 rules on the shaded cells. Following that cost a working
// generator; see the note in logic.dart.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_66_mochikoro/logic.dart';

/// A 5×5 board with two 1×1 islands a clear cell apart.
MochikoroGame _twoSingles() => MochikoroGame.fromIslands(5, const [
  Island(top: 0, left: 0, height: 1, width: 1),
  Island(top: 2, left: 2, height: 1, width: 1),
]);

void main() {
  group('an island', () {
    test('knows its area and extent', () {
      const island = Island(top: 1, left: 2, height: 2, width: 3);

      expect(island.area, 6);
      expect(island.bottom, 2);
      expect(island.right, 4);
      expect(island.cells.length, 6);
      expect(island.contains(2, 4), isTrue);
      expect(island.contains(3, 4), isFalse);
    });

    test('two islands sharing an edge touch', () {
      const a = Island(top: 0, left: 0, height: 1, width: 1);
      const b = Island(top: 0, left: 1, height: 1, width: 1);

      expect(a.touches(b), isTrue);
      expect(b.touches(a), isTrue);
    });

    test('two islands a cell apart do not touch', () {
      const a = Island(top: 0, left: 0, height: 1, width: 1);
      const b = Island(top: 0, left: 2, height: 1, width: 1);

      expect(a.touches(b), isFalse);
    });

    test('two islands meeting only at a corner still touch', () {
      // The old generator tested overlap alone, so a diagonal pair
      // passed — but a corner contact is close enough to fuse two
      // regions in the player's reading of the board, and published
      // Mochikoro keeps islands a clear cell apart.
      const a = Island(top: 0, left: 0, height: 1, width: 1);
      const b = Island(top: 1, left: 1, height: 1, width: 1);

      expect(a.touches(b), isTrue);
    });

    test('overlapping islands touch', () {
      const a = Island(top: 0, left: 0, height: 2, width: 2);
      const b = Island(top: 1, left: 1, height: 2, width: 2);

      expect(a.touches(b), isTrue);
    });
  });

  group('the rules', () {
    test('the numbered rectangles are the shaded cells', () {
      // The orientation the shipped comment had backwards.
      expect(kIsland, 1, reason: 'island cells are shaded');
      expect(kSea, 0, reason: 'the surrounding water is unshaded');
    });

    test('a clue cell starts decided as part of its island', () {
      // The defect that made every board unwinnable: a clue cell could
      // not be tapped, yet began undecided, so the win check returned
      // on it forever.
      final game = _twoSingles();

      expect(game.isClue(0, 0), isTrue);
      expect(
        game.stateAt(0, 0),
        kIsland,
        reason: 'a numbered cell belongs to its island by definition',
      );
      expect(game.stateAt(2, 2), kIsland);
    });

    test('a clue cell cannot be changed', () {
      final game = _twoSingles();

      expect(game.setState(0, 0, kSea), isFalse);
      expect(game.cycle(0, 0), isFalse);
      expect(game.stateAt(0, 0), kIsland);
    });

    test('the clue equals its island area', () {
      final game = MochikoroGame.fromIslands(6, const [
        Island(top: 0, left: 0, height: 2, width: 3),
        Island(top: 4, left: 4, height: 1, width: 1),
      ]);

      // The clue sits at the middle of the rectangle.
      expect(game.clueAt(1, 1), 6);
      expect(game.clueAt(4, 4), 1);
      expect(game.clueCount, 2);
    });
  });

  group('generated puzzles', () {
    test('a board is dealt at every level', () {
      for (final difficulty in Difficulty.values) {
        final game = MochikoroGame(difficulty: difficulty, random: Random(1));

        expect(game.size, difficulty.size, reason: difficulty.name);
        expect(game.clueCount, greaterThan(1));
        expect(game.isSolved, isFalse);
      }
    });

    test('the board is winnable', () {
      // The headline defect, stated plainly: 0 of 200 shipped boards
      // could be completed, because a clue cell stayed undecided.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = MochikoroGame(
            difficulty: difficulty,
            random: Random(seed),
          );
          game.fillFromSolution();

          expect(
            game.isSolved,
            isTrue,
            reason: '${difficulty.name} seed $seed',
          );
        }
      }
    });

    test("the generator's layout obeys every rule", () {
      // Measured against the shipped generator: 178 of 200 had a broken
      // region, 160 of 200 a forbidden square, and 281 regions were not
      // rectangles.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = MochikoroGame(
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

    test('no two islands touch', () {
      // The old generator checked overlap but never adjacency, so
      // 200 of 200 boards had islands fused into one region.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = MochikoroGame(
            difficulty: difficulty,
            random: Random(seed),
          );
          game.fillFromSolution();

          // Every shaded group must hold exactly one clue — which is
          // only possible if no two islands merged.
          for (final group in game.islandGroups) {
            final numbers = [
              for (final (r, c) in group)
                if (game.isClue(r, c)) game.clueAt(r, c),
            ];
            expect(
              numbers.length,
              1,
              reason:
                  '${difficulty.name} seed $seed: a group of '
                  '${group.length} cells holds ${numbers.length} numbers',
            );
          }
        }
      }
    });

    test('the unshaded cells are connected and have no 2x2 block', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = MochikoroGame(
            difficulty: difficulty,
            random: Random(seed),
          );
          game.fillFromSolution();

          expect(
            game.seaIsConnected,
            isTrue,
            reason: '${difficulty.name} seed $seed',
          );
          expect(
            game.seaSquares,
            isEmpty,
            reason: '${difficulty.name} seed $seed',
          );
        }
      }
    });

    test('every board has exactly one solution', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 4; seed++) {
          final game = MochikoroGame(
            difficulty: difficulty,
            random: Random(seed),
          );

          expect(
            game.countSolutions(limit: 3),
            1,
            reason: '${difficulty.name} seed $seed',
          );
          expect(game.lastSearchExhausted, isFalse);
        }
      }
    });

    test('most islands are larger than one cell', () {
      // The lattice generator this replaced left 51–68% of islands 1×1,
      // so most numbers were a 1 that answered itself. The dissection
      // keeps it near 15%.
      for (final difficulty in Difficulty.values) {
        final areas = <int>[];
        for (var seed = 0; seed < 20; seed++) {
          final game = MochikoroGame(
            difficulty: difficulty,
            random: Random(seed),
          );
          for (var r = 0; r < game.size; r++) {
            for (var c = 0; c < game.size; c++) {
              if (game.isClue(r, c)) areas.add(game.clueAt(r, c));
            }
          }
        }

        final ones = areas.where((area) => area == 1).length;
        expect(
          ones / areas.length,
          lessThan(0.3),
          reason: '${difficulty.name}: $ones of ${areas.length} are 1×1',
        );
      }
    });

    test('no island exceeds its level\'s size limit', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 10; seed++) {
          final game = MochikoroGame(
            difficulty: difficulty,
            random: Random(seed),
          );
          for (var r = 0; r < game.size; r++) {
            for (var c = 0; c < game.size; c++) {
              if (!game.isClue(r, c)) continue;
              expect(
                game.clueAt(r, c),
                lessThanOrEqualTo(difficulty.maxIslandArea),
                reason: '${difficulty.name} seed $seed',
              );
            }
          }
        }
      }
    });

    test('the number of islands varies between boards', () {
      // The lattice put one island on every even row and column, so the
      // count was fixed at 9/16/25 and the numbers sat in the same
      // places on every board.
      for (final difficulty in Difficulty.values) {
        final counts = {
          for (var seed = 0; seed < 12; seed++)
            MochikoroGame(
              difficulty: difficulty,
              random: Random(seed),
            ).clueCount,
        };

        expect(counts.length, greaterThan(1), reason: difficulty.name);
      }
    });

    test('a number is not always at the centre of its island', () {
      var offCentre = 0;
      for (var seed = 0; seed < 10; seed++) {
        final game = MochikoroGame(
          difficulty: Difficulty.medium,
          random: Random(seed),
        );
        game.fillFromSolution();
        for (final group in game.islandGroups) {
          if (group.length < 3) continue;
          final rows = group.map((cell) => cell.$1);
          final cols = group.map((cell) => cell.$2);
          final centre = (
            (rows.reduce(min) + rows.reduce(max) + 1) ~/ 2,
            (cols.reduce(min) + cols.reduce(max) + 1) ~/ 2,
          );
          final clue = group.firstWhere(
            (cell) => game.isClue(cell.$1, cell.$2),
          );
          if (clue != centre) offCentre++;
        }
      }

      expect(offCentre, greaterThan(0));
    });

    test('boards differ between seeds', () {
      final seen = <String>{};
      for (var seed = 0; seed < 12; seed++) {
        final game = MochikoroGame(
          difficulty: Difficulty.medium,
          random: Random(seed),
        );
        seen.add(
          [
            for (var r = 0; r < game.size; r++)
              [
                for (var c = 0; c < game.size; c++) game.solutionAt(r, c),
              ].join(),
          ].join('/'),
        );
      }

      expect(seen.length, greaterThan(4));
    });

    test('the same seed gives the same board', () {
      final a = MochikoroGame(difficulty: Difficulty.easy, random: Random(2));
      final b = MochikoroGame(difficulty: Difficulty.easy, random: Random(2));

      for (var r = 0; r < a.size; r++) {
        for (var c = 0; c < a.size; c++) {
          expect(a.solutionAt(r, c), b.solutionAt(r, c));
          expect(a.clueAt(r, c), b.clueAt(r, c));
        }
      }
    });

    test('some layouts are rejected as ambiguous', () {
      // The lattice generator never rejected a single layout, because
      // its numbers gave the answer away. Rejection now happens, which
      // is the uniqueness check doing real work rather than rubber-
      // stamping — 223 layouts over 600 boards when measured.
      var rejected = 0;
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 20; seed++) {
          rejected += MochikoroGame(
            difficulty: difficulty,
            random: Random(seed),
          ).layoutsRejected;
        }
      }

      expect(rejected, greaterThan(0));
    });

    test('generation stays within its budget', () {
      for (final difficulty in Difficulty.values) {
        final clock = Stopwatch()..start();
        MochikoroGame(difficulty: difficulty, random: Random(4));
        clock.stop();

        expect(
          clock.elapsedMilliseconds,
          lessThan(6000),
          reason: difficulty.name,
        );
      }
    });
  });

  group('playing', () {
    test('a cell cycles unknown, water, island, unknown', () {
      // Water first: most of a Mochikoro board is water, so the common
      // mark should be one tap away.
      final game = _twoSingles();

      expect(game.stateAt(4, 4), kUnknown);
      game.cycle(4, 4);
      expect(game.stateAt(4, 4), kSea);
      game.cycle(4, 4);
      expect(game.stateAt(4, 4), kIsland);
      game.cycle(4, 4);
      expect(game.stateAt(4, 4), kUnknown);
    });

    test('a cell off the grid is refused', () {
      final game = _twoSingles();

      expect(game.setState(-1, 0, kSea), isFalse);
      expect(game.cycle(9, 9), isFalse);
    });

    test('an unknown state value is refused', () {
      final game = _twoSingles();

      expect(game.setState(4, 4, 7), isFalse);
    });

    test('moves are counted', () {
      final game = _twoSingles();

      game.cycle(4, 4);
      game.cycle(3, 3);

      expect(game.moves, 2);
    });

    test('reset clears the board but keeps the clues decided', () {
      final game = _twoSingles();
      game.cycle(4, 4);

      game.reset();

      expect(game.stateAt(4, 4), kUnknown);
      expect(game.stateAt(0, 0), kIsland, reason: 'a clue stays');
      expect(game.moves, 0);
    });

    test('the undecided count ignores clue cells', () {
      final game = _twoSingles();

      // 25 cells, two of them clues, so 23 remain.
      expect(game.undecidedCount, 23);
    });
  });

  group('mistakes', () {
    test('a 2x2 block of unshaded cells is flagged', () {
      final game = _twoSingles();

      for (final (r, c) in [(3, 3), (3, 4), (4, 3), (4, 4)]) {
        game.setState(r, c, kSea);
      }

      expect(game.seaSquares, contains((3, 3)));
      expect(game.mistakes, isNotEmpty);
    });

    test('a shaded group that is not a rectangle is flagged', () {
      final game = _twoSingles();

      // An L of shaded cells around the (2,2) clue.
      game.setState(2, 3, kIsland);
      game.setState(3, 3, kIsland);
      for (var r = 0; r < 5; r++) {
        for (var c = 0; c < 5; c++) {
          if (game.isClue(r, c)) continue;
          if (game.stateAt(r, c) == kUnknown) game.setState(r, c, kSea);
        }
      }

      final faults = game.islandFaults;
      expect(faults['notRectangle']!, isNotEmpty);
    });

    test('a shaded group whose number is wrong is flagged', () {
      final game = _twoSingles();

      // Grow the (0,0) island to two cells, but its number says 1.
      game.setState(0, 1, kIsland);
      for (var r = 0; r < 5; r++) {
        for (var c = 0; c < 5; c++) {
          if (game.isClue(r, c)) continue;
          if (game.stateAt(r, c) == kUnknown) game.setState(r, c, kSea);
        }
      }

      final faults = game.islandFaults;
      expect(faults['wrongNumber']!, isNotEmpty);
    });

    test('island faults are not reported while the board is unfinished', () {
      // A half-marked island is the wrong shape and size by definition,
      // so flagging it during play would be constant noise.
      final game = MochikoroGame(
        difficulty: Difficulty.easy,
        random: Random(5),
      );

      expect(game.mistakes, isEmpty);
    });

    test('the finished board has no mistakes', () {
      final game = MochikoroGame(
        difficulty: Difficulty.easy,
        random: Random(6),
      );
      game.fillFromSolution();

      expect(game.mistakes, isEmpty);
    });
  });

  group('winning', () {
    test('an untouched board is not a win', () {
      for (final difficulty in Difficulty.values) {
        final game = MochikoroGame(difficulty: difficulty, random: Random(7));

        expect(game.isSolved, isFalse, reason: difficulty.name);
      }
    });

    test('one cell short is not a win', () {
      final game = MochikoroGame(
        difficulty: Difficulty.easy,
        random: Random(8),
      );
      game.fillFromSolution();
      expect(game.isSolved, isTrue);

      final open = [
        for (var r = 0; r < game.size; r++)
          for (var c = 0; c < game.size; c++)
            if (!game.isClue(r, c)) (r, c),
      ].first;
      game.setState(open.$1, open.$2, kUnknown);

      expect(game.isSolved, isFalse);
    });

    test('a full board with a 2x2 unshaded block is not a win', () {
      final game = MochikoroGame.fromIslands(4, const [
        Island(top: 0, left: 0, height: 1, width: 1),
        Island(top: 2, left: 2, height: 1, width: 1),
      ]);

      // Leave everything else unshaded: that makes 2×2 blocks.
      for (var r = 0; r < 4; r++) {
        for (var c = 0; c < 4; c++) {
          if (game.isClue(r, c)) continue;
          game.setState(r, c, kSea);
        }
      }

      expect(game.undecidedCount, 0);
      expect(game.seaSquares, isNotEmpty);
      expect(game.isSolved, isFalse);
    });

    test('islands meeting only at a corner are not a win', () {
      // The rules sheet says rectangles never touch, "not even at a
      // corner", and the uniqueness solver forbids it. A win check that
      // only looked at edge-joined groups accepted this board, so a
      // player could win with a layout the solver never counted.
      final game = MochikoroGame.fromIslands(3, const [
        Island(top: 0, left: 0, height: 1, width: 1),
        Island(top: 1, left: 1, height: 1, width: 1),
      ]);
      game.fillFromSolution();

      expect(game.undecidedCount, 0);
      expect(game.seaSquares, isEmpty);
      expect(game.seaIsConnected, isTrue);
      expect(game.islandFaults['cornerTouch']!, {(0, 0), (1, 1)});
      expect(game.mistakes, containsAll([(0, 0), (1, 1)]));
      expect(game.isSolved, isFalse);
    });

    test('a full board with a split unshaded region is not a win', () {
      // A shaded stripe straight across cuts the board in two.
      final game = MochikoroGame.fromIslands(5, const [
        Island(top: 2, left: 0, height: 1, width: 5),
      ]);

      for (var r = 0; r < 5; r++) {
        for (var c = 0; c < 5; c++) {
          if (game.isClue(r, c)) continue;
          game.setState(r, c, game.solutionAt(r, c));
        }
      }

      expect(game.undecidedCount, 0);
      expect(game.seaIsConnected, isFalse);
      expect(game.isSolved, isFalse);
    });

    test('a second valid layout also wins', () {
      // The win is judged by the rules, not against the stored grid —
      // the old check ended with a cell-by-cell comparison, so on the
      // 199 of 200 boards whose stored solution itself broke the rules,
      // no answer could pass.
      //
      // The ambiguous fixture below has exactly two legal fillings,
      // found by enumerating all 4096: the 2 at (1,1) may run left to
      // (1,0) — the stored answer — or up to (0,1).
      final game = MochikoroGame.fromIslands(4, const [
        Island(top: 0, left: 3, height: 2, width: 1),
        Island(top: 1, left: 0, height: 1, width: 2),
        Island(top: 3, left: 0, height: 1, width: 1),
        Island(top: 3, left: 2, height: 1, width: 2),
      ]);
      game.fillFromSolution();
      expect(game.isSolved, isTrue);

      game.setState(1, 0, kSea);
      game.setState(0, 1, kIsland);

      expect(
        game.solutionAt(0, 1),
        kSea,
        reason: 'the second layout really differs from the stored one',
      );
      expect(game.isSolved, isTrue);
    });
  });

  group('the solution counter', () {
    test('an ambiguous board reports more than one layout', () {
      // Guards the counter: if it always said 1, the uniqueness test
      // would pass against a generator that never checked.
      //
      // This fixture took a search to find. A single island is no good
      // — one 1×2 on a 4×4 leaves 14 water cells, which must contain a
      // 2×2 block, so it has **zero** layouts. The no-2×2 rule is
      // restrictive enough that removing an island from a valid board
      // usually makes it unsolvable rather than ambiguous: dropping
      // each island of 60 generated boards in turn found no ambiguous
      // subset at all.
      final game = MochikoroGame.fromIslands(4, const [
        Island(top: 0, left: 3, height: 2, width: 1),
        Island(top: 1, left: 0, height: 1, width: 2),
        Island(top: 3, left: 0, height: 1, width: 1),
        Island(top: 3, left: 2, height: 1, width: 2),
      ]);

      expect(game.countSolutions(limit: 9), 2);
    });

    test('a board with one number has no legal layout', () {
      // Worth pinning: a lone island cannot break up every 2×2 block of
      // water, so the puzzle is unsolvable rather than merely loose.
      final game = MochikoroGame.fromIslands(4, const [
        Island(top: 1, left: 1, height: 1, width: 2),
      ]);

      expect(game.countSolutions(limit: 9), 0);
    });

    test('an exhausted search is not reported as unique', () {
      final game = MochikoroGame(
        difficulty: Difficulty.hard,
        random: Random(9),
      );

      game.countSolutions(limit: 2, maxSteps: 1);

      expect(game.lastSearchExhausted, isTrue);
    });

    test('a time budget stops a long search', () {
      final game = MochikoroGame(
        difficulty: Difficulty.hard,
        random: Random(10),
      );

      final clock = Stopwatch()..start();
      game.countSolutions(
        limit: 2,
        maxSteps: 1 << 30,
        within: const Duration(milliseconds: 20),
      );
      clock.stop();

      expect(clock.elapsedMilliseconds, lessThan(400));
    });
  });

  group('hints', () {
    test('a hint fills a cell with its answer', () {
      final game = MochikoroGame(
        difficulty: Difficulty.easy,
        random: Random(11),
      );

      final cell = game.revealCell();

      expect(cell, isNotNull);
      expect(
        game.stateAt(cell!.$1, cell.$2),
        game.solutionAt(cell.$1, cell.$2),
      );
      expect(
        game.isClue(cell.$1, cell.$2),
        isFalse,
        reason: 'a clue cell needs no revealing',
      );
    });

    test('hints eventually solve the board', () {
      final game = MochikoroGame(
        difficulty: Difficulty.easy,
        random: Random(12),
      );

      var guard = 0;
      while (game.revealCell() != null && guard++ < 200) {}

      expect(game.isSolved, isTrue);
    });

    test('a solved board has nothing to reveal', () {
      final game = MochikoroGame(
        difficulty: Difficulty.easy,
        random: Random(13),
      );
      game.fillFromSolution();

      expect(game.revealCell(), isNull);
    });
  });

  group('difficulty', () {
    test('each level sets its grid size', () {
      expect(Difficulty.easy.size, 6);
      expect(Difficulty.medium.size, 8);
      expect(Difficulty.hard.size, 10);
    });

    test('changing level deals a board of the new size', () {
      final game = MochikoroGame(
        difficulty: Difficulty.easy,
        random: Random(14),
      );
      expect(game.size, 6);

      game.setDifficulty(Difficulty.hard);

      expect(game.size, 10);
      expect(game.difficulty, Difficulty.hard);
      expect(game.solutionIsValid, isTrue);
      expect(game.moves, 0);
    });

    test('every level has a label and a summary', () {
      for (final difficulty in Difficulty.values) {
        expect(difficulty.summary, '${difficulty.size}×${difficulty.size}');
      }
    });
  });

  group('the fixture constructor', () {
    test('an island off the grid is rejected', () {
      expect(
        () => MochikoroGame.fromIslands(3, const [
          Island(top: 2, left: 2, height: 2, width: 2),
        ]),
        throwsArgumentError,
      );
    });

    test('a fixture uses the islands it was given', () {
      final game = _twoSingles();

      expect(game.size, 5);
      expect(game.clueCount, 2);
      expect(game.solutionAt(0, 0), kIsland);
      expect(game.solutionAt(2, 2), kIsland);
      expect(game.solutionAt(1, 1), kSea);
    });
  });
}
