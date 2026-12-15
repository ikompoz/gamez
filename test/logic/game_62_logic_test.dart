// Tests for the real Yin-Yang logic in lib/games/game_62_yin_yang.
//
// The version this replaces was unsolvable, and one measurement showed
// why. Its generator started from a random grid and repaired 2×2
// violations by flipping a cell of the offending block, but it never
// looked at connectivity — so it could not satisfy a rule it never
// checked: **a valid grid came out 0 times in 2000 attempts**. After 100
// failures it fell back to a checkerboard, which **all 40 sampled boards
// did**, and a checkerboard is itself illegal: each colour forms
// diagonal stripes that are not orthogonally connected. Clues read off
// it described a board with no answer, so **37 of 40 puzzles had zero
// solutions** and the other three were ambiguous. Not one was uniquely
// solvable.
//
// One thing the old screen got right, and this keeps rather than
// "fixing": the win was judged by the rules, not by comparison with a
// stored grid.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_62_yin_yang/logic.dart';

/// The checkerboard the old generator fell back to on every board.
List<List<int>> _checkerboard(int n) =>
    List.generate(n, (r) => List.generate(n, (c) => (r + c) % 2));

/// A 6×6 interlocking comb: valid, and the shape generation starts from.
///
/// ```
/// 1 1 1 1 1 0
/// 1 0 0 0 0 0
/// 1 1 1 1 1 0
/// 1 0 0 0 0 0
/// 1 1 1 1 1 0
/// 1 0 0 0 0 0
/// ```
List<List<int>> _comb(int n) => List.generate(
  n,
  (r) => List.generate(n, (c) {
    if (c == 0) return kBlack;
    if (c == n - 1) return kWhite;
    return r.isEven ? kBlack : kWhite;
  }),
);

void main() {
  group('the rules', () {
    test('a checkerboard is not a legal solution', () {
      // The old generator's fallback, and the root of every unsolvable
      // board it shipped. Each colour forms diagonal stripes, which do
      // not touch orthogonally.
      final board = _checkerboard(6);

      expect(YinYangGame.isConnectedOn(board, kWhite), isFalse);
      expect(YinYangGame.isConnectedOn(board, kBlack), isFalse);

      final game = YinYangGame.fromSolution(board);
      expect(game.solutionIsValid, isFalse);
    });

    test('an interlocking comb is a legal solution', () {
      for (final n in [6, 8, 10]) {
        final game = YinYangGame.fromSolution(_comb(n));

        expect(game.solutionIsValid, isTrue, reason: '$n×$n');
      }
    });

    test('a colour with no cells counts as connected', () {
      // An all-black grid: white is absent, which is an unfinished board
      // rather than a broken rule.
      final board = List.generate(4, (_) => List.filled(4, kBlack));

      expect(YinYangGame.isConnectedOn(board, kWhite), isTrue);
    });

    test('a 2x2 block of one colour is found', () {
      final game = YinYangGame.fromSolution(_comb(6));
      game.fillFromSolution();
      expect(game.squareBlocks, isEmpty);

      // The comb's row 1 is white from column 1 rightwards, so colouring
      // (0,1) and (0,2) white makes a 2×2 white block at (0,1).
      game.setColour(0, 1, kWhite);
      game.setColour(0, 2, kWhite);

      expect(game.squareBlocks, contains((0, 1)));
      expect(game.squareCells, containsAll([(0, 1), (0, 2), (1, 1), (1, 2)]));
    });

    test('an empty cell is never part of a 2x2 block', () {
      final game = YinYangGame.fromSolution(_comb(6));

      // Nothing is placed, so nothing can be a block.
      expect(game.squareBlocks, isEmpty);
    });

    test('a split colour is reported by colour, not by cell', () {
      // Splitting is a property of the whole region: no single cell is
      // the culprit, so it would be wrong to mark one.
      final game = YinYangGame.fromSolution(_checkerboard(6));
      game.fillFromSolution();

      expect(game.splitColours, {kWhite, kBlack});
      expect(
        game.mistakes,
        isEmpty,
        reason: 'a checkerboard has no 2×2 block of one colour',
      );
    });
  });

  group('generated puzzles', () {
    test('a board is dealt at every level', () {
      for (final difficulty in Difficulty.values) {
        final game = YinYangGame(difficulty: difficulty, random: Random(1));

        expect(game.size, difficulty.size, reason: difficulty.name);
        expect(game.isSolved, isFalse);
      }
    });

    test('the stored solution obeys both rules', () {
      // The headline defect: every shipped board's "solution" was a
      // checkerboard, which breaks the connectivity rule outright.
      //
      // Hard gets one seed rather than five: a 10×10 costs about 1.5s to
      // deal, and the construction does not vary by size.
      for (final difficulty in Difficulty.values) {
        final seeds = difficulty == Difficulty.hard ? 1 : 5;
        for (var seed = 0; seed < seeds; seed++) {
          final game = YinYangGame(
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
      // 37 of 40 shipped boards had **zero**, the other three more than
      // one. None was uniquely solvable.
      for (final difficulty in Difficulty.values) {
        final seeds = difficulty == Difficulty.hard ? 1 : 3;
        for (var seed = 0; seed < seeds; seed++) {
          final game = YinYangGame(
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

    test('a board is solvable from its clues', () {
      // The strongest statement of the old defect: a puzzle you cannot
      // finish at all. Filling in the stored answer must win.
      for (final difficulty in Difficulty.values) {
        final seeds = difficulty == Difficulty.hard ? 1 : 4;
        for (var seed = 0; seed < seeds; seed++) {
          final game = YinYangGame(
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

    test('a board opens with clues and with work left', () {
      for (final difficulty in Difficulty.values) {
        final game = YinYangGame(difficulty: difficulty, random: Random(2));
        final cells = difficulty.size * difficulty.size;

        expect(game.clueCount, greaterThan(0), reason: difficulty.name);
        expect(game.clueCount, lessThan(cells), reason: difficulty.name);
        expect(game.emptyCount, cells - game.clueCount);
      }
    });

    test('a clue holds its answer and cannot be changed', () {
      final game = YinYangGame(difficulty: Difficulty.easy, random: Random(3));

      for (var r = 0; r < game.size; r++) {
        for (var c = 0; c < game.size; c++) {
          if (!game.isGiven(r, c)) continue;

          expect(game.colourAt(r, c), game.solutionAt(r, c));
          expect(
            game.setColour(r, c, kWhite),
            isFalse,
            reason: 'clues are locked',
          );
          expect(game.cycle(r, c), isFalse);
        }
      }
    });

    test('boards differ between seeds', () {
      // Flipping from a single fixed comb gave only 4 distinct boards in
      // 20, so the comb is varied in orientation, colour and parity.
      final seen = <String>{};
      for (var seed = 0; seed < 12; seed++) {
        final game = YinYangGame(
          difficulty: Difficulty.easy,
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

      expect(
        seen.length,
        greaterThan(6),
        reason: 'only ${seen.length} distinct boards in 12 seeds',
      );
    });

    test('the same seed gives the same board', () {
      final a = YinYangGame(difficulty: Difficulty.easy, random: Random(4));
      final b = YinYangGame(difficulty: Difficulty.easy, random: Random(4));

      for (var r = 0; r < a.size; r++) {
        for (var c = 0; c < a.size; c++) {
          expect(a.solutionAt(r, c), b.solutionAt(r, c));
          expect(a.isGiven(r, c), b.isGiven(r, c));
        }
      }
    });

    test('building a grid never fails', () {
      // The construction starts from a known-valid comb, so there is no
      // search to exhaust. The cell-by-cell search this replaced hit its
      // 120,000-step cap on every 8×8 and 10×10.
      for (final difficulty in Difficulty.values) {
        final game = YinYangGame(difficulty: difficulty, random: Random(5));

        expect(game.buildMs, lessThan(500), reason: difficulty.name);
      }
    });

    test('generation stays within its budget', () {
      for (final difficulty in Difficulty.values) {
        final clock = Stopwatch()..start();
        YinYangGame(difficulty: difficulty, random: Random(6));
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
    test('a cell can be coloured and cleared', () {
      final game = YinYangGame.fromSolution(_comb(6));

      expect(game.setColour(0, 1, kBlack), isTrue);
      expect(game.colourAt(0, 1), kBlack);

      expect(game.setColour(0, 1, kEmpty), isTrue);
      expect(game.colourAt(0, 1), kEmpty);
    });

    test('cycling runs empty, white, black, empty', () {
      final game = YinYangGame.fromSolution(_comb(6));

      expect(game.colourAt(0, 1), kEmpty);
      game.cycle(0, 1);
      expect(game.colourAt(0, 1), kWhite);
      game.cycle(0, 1);
      expect(game.colourAt(0, 1), kBlack);
      game.cycle(0, 1);
      expect(game.colourAt(0, 1), kEmpty);
    });

    test('an unknown colour is refused', () {
      final game = YinYangGame.fromSolution(_comb(6));

      expect(game.setColour(0, 1, 7), isFalse);
      expect(game.setColour(0, 1, -5), isFalse);
    });

    test('a cell off the grid is refused', () {
      final game = YinYangGame.fromSolution(_comb(6));

      expect(game.setColour(-1, 0, kBlack), isFalse);
      expect(game.setColour(0, 99, kBlack), isFalse);
      expect(game.cycle(99, 0), isFalse);
    });

    test('moves are counted', () {
      final game = YinYangGame.fromSolution(_comb(6));
      expect(game.moves, 0);

      game.cycle(0, 1);
      game.cycle(0, 2);

      expect(game.moves, 2);
    });

    test('re-placing the same colour is not a move', () {
      final game = YinYangGame.fromSolution(_comb(6));
      game.setColour(0, 1, kBlack);

      expect(game.setColour(0, 1, kBlack), isFalse);
      expect(game.moves, 1);
    });

    test('reset clears the player colours but keeps the clues', () {
      final given = List.generate(
        6,
        (r) => List.generate(6, (c) => r == 0 && c == 0),
      );
      final game = YinYangGame.fromSolution(_comb(6), given: given);
      final clue = game.colourAt(0, 0);

      game.cycle(2, 2);
      game.reset();

      expect(game.colourAt(2, 2), kEmpty);
      expect(game.colourAt(0, 0), clue, reason: 'the clue stays');
      expect(game.moves, 0);
    });
  });

  group('winning', () {
    test('an empty board is not a win', () {
      for (final difficulty in Difficulty.values) {
        final game = YinYangGame(difficulty: difficulty, random: Random(7));

        expect(game.isSolved, isFalse, reason: difficulty.name);
      }
    });

    test('a full board with a 2x2 block is not a win', () {
      // All black: connected, but full of 2×2 blocks.
      final game = YinYangGame.fromSolution(_comb(4));
      for (var r = 0; r < 4; r++) {
        for (var c = 0; c < 4; c++) {
          game.setColour(r, c, kBlack);
        }
      }

      expect(game.emptyCount, 0);
      expect(game.squareBlocks, isNotEmpty);
      expect(game.isSolved, isFalse);
    });

    test('a full board with a split colour is not a win', () {
      final game = YinYangGame.fromSolution(_checkerboard(6));
      game.fillFromSolution();

      expect(game.emptyCount, 0);
      expect(game.squareBlocks, isEmpty, reason: 'no 2×2 block');
      expect(game.isSolved, isFalse, reason: 'but both colours are split');
    });

    test('one cell short is not a win', () {
      final game = YinYangGame(difficulty: Difficulty.easy, random: Random(8));
      game.fillFromSolution();
      expect(game.isSolved, isTrue);

      final open = [
        for (var r = 0; r < game.size; r++)
          for (var c = 0; c < game.size; c++)
            if (!game.isGiven(r, c)) (r, c),
      ].first;
      game.setColour(open.$1, open.$2, kEmpty);

      expect(game.isSolved, isFalse);
    });

    test('a second valid arrangement also wins', () {
      // The win is judged by the rules, so any legal grid counts — which
      // is what the old screen did too, and the one thing it got right.
      // Both of these are valid 6×6 solutions, and neither is "the"
      // stored one for the other.
      final comb = _comb(6);
      final game = YinYangGame.fromSolution(comb);

      // Its mirror image is a different, equally valid grid.
      final mirrored = [for (final row in comb) row.reversed.toList()];
      expect(YinYangGame.fromSolution(mirrored).solutionIsValid, isTrue);

      for (var r = 0; r < 6; r++) {
        for (var c = 0; c < 6; c++) {
          game.setColour(r, c, mirrored[r][c]);
        }
      }

      var differs = 0;
      for (var r = 0; r < 6; r++) {
        for (var c = 0; c < 6; c++) {
          if (mirrored[r][c] != comb[r][c]) differs++;
        }
      }
      expect(differs, greaterThan(0), reason: 'it really is a different grid');
      expect(
        game.isSolved,
        isTrue,
        reason: 'any legal grid wins, not just the stored one',
      );
    });
  });

  group('the solution counter', () {
    test('a board with no clues has many solutions', () {
      // Guards the counter: if it always said 1, the uniqueness test
      // would pass against a generator that never checked.
      final game = YinYangGame.fromSolution(_comb(6));

      expect(game.countSolutions(limit: 5), greaterThan(1));
    });

    test('a fully given board has exactly one', () {
      final given = List.generate(6, (_) => List.filled(6, true));
      final game = YinYangGame.fromSolution(_comb(6), given: given);

      expect(game.countSolutions(limit: 5), 1);
    });

    test('an unsolvable board has none', () {
      // Clues taken from a checkerboard, which is exactly what the old
      // generator shipped: a board with no legal completion.
      final given = List.generate(6, (_) => List.filled(6, true));
      final game = YinYangGame.fromSolution(_checkerboard(6), given: given);

      expect(game.countSolutions(limit: 3), 0);
    });

    test('an exhausted search is not reported as unique', () {
      final game = YinYangGame(difficulty: Difficulty.hard, random: Random(9));

      game.countSolutions(limit: 2, maxSteps: 5);

      expect(game.lastSearchExhausted, isTrue);
    });

    test('a time budget stops a long search', () {
      // Step counts are a poor bound here: a step's cost varies by three
      // orders of magnitude, because the connectivity prune rescans the
      // grid. Measured over a real 10×10 dig, checks ran a median of
      // 1.4ms and a worst of 616ms without ever nearing their step cap.
      final game = YinYangGame.fromSolution(_comb(10));

      final clock = Stopwatch()..start();
      game.countSolutions(limit: 2, within: const Duration(milliseconds: 20));
      clock.stop();

      expect(clock.elapsedMilliseconds, lessThan(400));
    });
  });

  group('hints', () {
    test('a hint fills a cell with its answer', () {
      final game = YinYangGame(difficulty: Difficulty.easy, random: Random(10));

      final cell = game.revealCell();

      expect(cell, isNotNull);
      expect(
        game.colourAt(cell!.$1, cell.$2),
        game.solutionAt(cell.$1, cell.$2),
      );
    });

    test('a hint corrects a wrong colour', () {
      final game = YinYangGame.fromSolution(_comb(6));
      final wanted = game.solutionAt(0, 1);
      game.setColour(0, 1, 1 - wanted);

      var guard = 0;
      while (game.colourAt(0, 1) != wanted && guard++ < 100) {
        game.revealCell();
      }

      expect(game.colourAt(0, 1), wanted);
    });

    test('hints eventually solve the board', () {
      final game = YinYangGame(difficulty: Difficulty.easy, random: Random(11));

      var guard = 0;
      while (game.revealCell() != null && guard++ < 200) {}

      expect(game.isSolved, isTrue);
    });

    test('a solved board has nothing to reveal', () {
      final game = YinYangGame(difficulty: Difficulty.easy, random: Random(12));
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
      final game = YinYangGame(difficulty: Difficulty.easy, random: Random(13));
      expect(game.size, 6);

      game.setDifficulty(Difficulty.medium);

      expect(game.size, 8);
      expect(game.difficulty, Difficulty.medium);
      expect(game.solutionIsValid, isTrue);
      expect(game.moves, 0);
    });

    test('every level has a label and a size summary', () {
      for (final difficulty in Difficulty.values) {
        expect(difficulty.summary, '${difficulty.size}×${difficulty.size}');
        expect(difficulty.clueFraction, inExclusiveRange(0, 1));
      }
    });
  });

  group('the fixture constructor', () {
    test('a ragged solution is rejected', () {
      expect(
        () => YinYangGame.fromSolution(const [
          [0, 1],
          [1, 0, 1],
        ]),
        throwsArgumentError,
      );
    });

    test('a fixture with no clue mask gives nothing away', () {
      final game = YinYangGame.fromSolution(_comb(6));

      expect(game.clueCount, 0);
      expect(game.emptyCount, 36);
    });

    test('a fixture honours its clue mask', () {
      final given = List.generate(6, (r) => List.generate(6, (c) => r == 0));
      final game = YinYangGame.fromSolution(_comb(6), given: given);

      expect(game.clueCount, 6);
      for (var c = 0; c < 6; c++) {
        expect(game.isGiven(0, c), isTrue);
        expect(game.isGiven(1, c), isFalse);
      }
    });
  });
}
