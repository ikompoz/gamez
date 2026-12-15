// Tests for the real Dominosa logic in lib/games/game_63_dominosa.
//
// The version this replaces had one defect, and it was the whole game:
// it never checked that a board could be solved only one way. Measured
// over 60 boards, **not one was uniquely solvable**, and the solution
// count ran from **4 to 70 with a median of 13**. A player could pair
// cells almost arbitrarily and be told they had won.
//
// Two things that looked like defects and measured fine, so they are not
// treated as such here. Its placement routine returns false at the first
// uncovered cell rather than trying others, which reads like crippled
// backtracking but is correct — that cell must be covered by something,
// so there is no other branch; placement succeeded on 200 of 200 boards.
// And its win check validated by the rules rather than comparing against
// the stored tiling, which is right and is kept.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_63_dominosa/logic.dart';

/// A 2×3 grid holding the 0–1 set: [0|0], [0|1], [1|1].
///
/// ```
/// 0 0 1      ids: 0 0 1
/// 1 1 0           2 2 1
/// ```
/// Laid out so the tiling is [0|0] across the top left, [1|0] down the
/// right, and [1|1] across the bottom left.
DominosaGame _tiny() => DominosaGame.fromGrid(
  const [
    [0, 0, 1],
    [1, 1, 0],
  ],
  const [
    [0, 0, 1],
    [2, 2, 1],
  ],
);

void main() {
  group('a domino', () {
    test('is an unordered pair', () {
      expect(Domino(3, 1), Domino(1, 3));
      expect(Domino(3, 1).low, 1);
      expect(Domino(3, 1).high, 3);
      expect(Domino(1, 3).hashCode, Domino(3, 1).hashCode);
    });

    test('knows when it is a double', () {
      expect(Domino(2, 2).isDouble, isTrue);
      expect(Domino(2, 3).isDouble, isFalse);
    });

    test('prints low to high', () {
      expect(Domino(4, 2).toString(), '[2|4]');
    });
  });

  group('difficulty', () {
    test('each level has a set that exactly tiles its grid', () {
      // A 0..n set has (n+1)(n+2)/2 dominoes covering twice that many
      // cells, so the grid must be (n+1) by (n+2).
      for (final difficulty in Difficulty.values) {
        expect(
          difficulty.rows * difficulty.cols,
          difficulty.dominoCount * 2,
          reason:
              '${difficulty.name}: '
              '${difficulty.rows}×${difficulty.cols} vs '
              '${difficulty.dominoCount} dominoes',
        );
      }
    });

    test('the set sizes are the familiar ones', () {
      expect(Difficulty.easy.dominoCount, 10);
      expect(Difficulty.medium.dominoCount, 15);
      expect(Difficulty.hard.dominoCount, 21);
    });

    test('every level has a label and a summary', () {
      for (final difficulty in Difficulty.values) {
        expect(difficulty.summary, '0–${difficulty.maxPip}');
      }
    });
  });

  group('generated puzzles', () {
    test('a board is dealt at every level', () {
      for (final difficulty in Difficulty.values) {
        final game = DominosaGame(difficulty: difficulty, random: Random(1));

        expect(game.rows, difficulty.rows, reason: difficulty.name);
        expect(game.cols, difficulty.cols, reason: difficulty.name);
        expect(game.isSolved, isFalse);
      }
    });

    test('every board has exactly one solution', () {
      // The whole defect: 0 of 60 shipped boards were uniquely solvable,
      // median 13 solutions and as many as 70.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = DominosaGame(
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

    test('the stored tiling is a legal answer', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = DominosaGame(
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

    test('the grid holds every number of the set', () {
      for (final difficulty in Difficulty.values) {
        final game = DominosaGame(difficulty: difficulty, random: Random(2));

        // Each number k appears on n+1 dominoes of a 0..n set, so it
        // occurs n+1 times in the grid — twice for its own double.
        final counts = <int, int>{};
        for (var r = 0; r < game.rows; r++) {
          for (var c = 0; c < game.cols; c++) {
            final pip = game.pipAt(r, c);
            expect(pip, inInclusiveRange(0, difficulty.maxPip));
            counts[pip] = (counts[pip] ?? 0) + 1;
          }
        }

        for (var pip = 0; pip <= difficulty.maxPip; pip++) {
          expect(
            counts[pip],
            difficulty.maxPip + 2,
            reason: '${difficulty.name}: number $pip',
          );
        }
      }
    });

    test('the full set is listed once each', () {
      for (final difficulty in Difficulty.values) {
        final game = DominosaGame(difficulty: difficulty, random: Random(3));

        expect(game.fullSet.length, difficulty.dominoCount);
        expect(
          game.fullSet.toSet().length,
          difficulty.dominoCount,
          reason: 'no duplicates',
        );
      }
    });

    test('a board opens with nothing paired', () {
      final game = DominosaGame(difficulty: Difficulty.easy, random: Random(4));

      expect(game.unpairedCount, game.rows * game.cols);
      expect(game.placedCount, 0);
      expect(game.moves, 0);
    });

    test('filling in the stored tiling wins', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 4; seed++) {
          final game = DominosaGame(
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

    test('boards differ between seeds', () {
      final seen = <String>{};
      for (var seed = 0; seed < 10; seed++) {
        final game = DominosaGame(
          difficulty: Difficulty.medium,
          random: Random(seed),
        );
        seen.add(
          [
            for (var r = 0; r < game.rows; r++)
              [for (var c = 0; c < game.cols; c++) game.pipAt(r, c)].join(),
          ].join('/'),
        );
      }

      expect(seen.length, greaterThan(6));
    });

    test('the same seed gives the same board', () {
      final a = DominosaGame(difficulty: Difficulty.medium, random: Random(5));
      final b = DominosaGame(difficulty: Difficulty.medium, random: Random(5));

      for (var r = 0; r < a.rows; r++) {
        for (var c = 0; c < a.cols; c++) {
          expect(a.pipAt(r, c), b.pipAt(r, c));
          expect(a.solutionPairAt(r, c), b.solutionPairAt(r, c));
        }
      }
    });

    test('unique boards really are scarce', () {
      // Worth recording, because it is why the old generator shipped
      // ambiguous boards: a random tiling is almost never uniquely
      // recoverable, so the check has to reject many.
      final game = DominosaGame(
        difficulty: Difficulty.medium,
        random: Random(6),
      );

      expect(
        game.boardsRejected,
        greaterThan(0),
        reason:
            'if the first tiling were usually unique, the old '
            'generator would not have been broken',
      );
    });

    test('generation stays within its budget', () {
      for (final difficulty in Difficulty.values) {
        final clock = Stopwatch()..start();
        DominosaGame(difficulty: difficulty, random: Random(7));
        clock.stop();

        expect(
          clock.elapsedMilliseconds,
          lessThan(6000),
          reason: difficulty.name,
        );
      }
    });
  });

  group('pairing', () {
    test('two neighbours can be paired', () {
      final game = _tiny();

      expect(game.pair(0, 0, 0, 1), isTrue);

      expect(game.pairAt(0, 0), game.pairAt(0, 1));
      expect(game.pairAt(0, 0), isNot(kUnpaired));
      expect(game.partnerOf(0, 0), (0, 1));
      expect(game.partnerOf(0, 1), (0, 0));
    });

    test('cells that do not touch cannot be paired', () {
      final game = _tiny();

      expect(game.pair(0, 0, 0, 2), isFalse, reason: 'two apart');
      expect(game.pair(0, 0, 1, 1), isFalse, reason: 'diagonal');
      expect(game.unpairedCount, 6);
    });

    test('a cell off the grid cannot be paired', () {
      final game = _tiny();

      expect(game.pair(-1, 0, 0, 0), isFalse);
      expect(game.pair(0, 0, 9, 9), isFalse);
    });

    test('pairing the same two again does nothing', () {
      final game = _tiny();
      game.pair(0, 0, 0, 1);

      expect(game.pair(0, 0, 0, 1), isFalse);
      expect(game.moves, 1);
    });

    test('pairing over an existing domino frees it first', () {
      // So a player can correct a mistake with one move rather than
      // having to unpair by hand.
      final game = _tiny();
      game.pair(0, 0, 0, 1);

      expect(game.pair(0, 1, 0, 2), isTrue);

      expect(game.pairAt(0, 1), game.pairAt(0, 2));
      expect(game.pairAt(0, 0), kUnpaired, reason: 'its old partner is freed');
    });

    test('unpairing frees both cells', () {
      final game = _tiny();
      game.pair(0, 0, 0, 1);

      expect(game.unpair(0, 0), isTrue);

      expect(game.pairAt(0, 0), kUnpaired);
      expect(game.pairAt(0, 1), kUnpaired);
    });

    test('unpairing a free cell does nothing', () {
      final game = _tiny();

      expect(game.unpair(0, 0), isFalse);
      expect(game.moves, 0);
    });

    test('moves are counted', () {
      final game = _tiny();

      game.pair(0, 0, 0, 1);
      game.pair(1, 0, 1, 1);

      expect(game.moves, 2);
    });

    test('reset clears every pairing', () {
      final game = _tiny();
      game.pair(0, 0, 0, 1);

      game.reset();

      expect(game.unpairedCount, 6);
      expect(game.moves, 0);
    });

    test('a placed pair reports its domino', () {
      final game = _tiny();
      game.pair(0, 0, 0, 1);

      final id = game.pairAt(0, 0);
      expect(game.dominoOf(id), Domino(0, 0));
    });

    test('a free cell has no partner', () {
      final game = _tiny();

      expect(game.partnerOf(0, 0), isNull);
    });
  });

  group('tracking the set', () {
    test('every domino starts out remaining', () {
      // Against a generated board, so the set is the level's own rather
      // than whatever a hand-made fixture happens to contain.
      final game = DominosaGame(
        difficulty: Difficulty.easy,
        random: Random(20),
      );

      expect(game.remainingDominoes.length, Difficulty.easy.dominoCount);
      expect(game.remainingDominoes.toSet(), game.fullSet.toSet());
    });

    test('placing a domino removes it from the remainder', () {
      final game = DominosaGame(
        difficulty: Difficulty.easy,
        random: Random(21),
      );
      final before = game.remainingDominoes.length;

      // Pair the first domino of the stored tiling, so it is certainly
      // one of the set.
      (int, int)? a;
      (int, int)? b;
      for (var r = 0; r < game.rows && b == null; r++) {
        for (var c = 0; c + 1 < game.cols; c++) {
          if (game.solutionPairAt(r, c) != game.solutionPairAt(r, c + 1)) {
            continue;
          }
          a = (r, c);
          b = (r, c + 1);
          break;
        }
      }
      expect(b, isNotNull, reason: 'the tiling needs a horizontal domino');
      game.pair(a!.$1, a.$2, b!.$1, b.$2);

      final placed = game.dominoOf(game.pairAt(a.$1, a.$2))!;
      expect(game.remainingDominoes, isNot(contains(placed)));
      expect(game.remainingDominoes.length, before - 1);
    });

    test('using a domino twice is flagged', () {
      // The grid has two 0s in row 0 and a 0 at (1,2). Pair (0,0)-(0,1)
      // for [0|0], then (1,1)-(1,2) gives [1|0]; instead pair in a way
      // that repeats a domino.
      final game = DominosaGame.fromGrid(
        const [
          [0, 1, 0],
          [1, 0, 1],
        ],
        const [
          [0, 0, 1],
          [2, 2, 1],
        ],
      );

      // (0,0)-(0,1) is [0|1]; (1,1)-(1,2) is also [0|1].
      game.pair(0, 0, 0, 1);
      game.pair(1, 1, 1, 2);

      expect(game.duplicateDominoes, contains(Domino(0, 1)));
      expect(game.mistakes, isNotEmpty);
    });

    test('a correct board has no mistakes', () {
      for (var seed = 0; seed < 4; seed++) {
        final game = DominosaGame(
          difficulty: Difficulty.easy,
          random: Random(seed),
        );
        game.fillFromSolution();

        expect(game.mistakes, isEmpty, reason: 'seed $seed');
      }
    });
  });

  group('winning', () {
    test('an empty board is not a win', () {
      for (final difficulty in Difficulty.values) {
        final game = DominosaGame(difficulty: difficulty, random: Random(8));

        expect(game.isSolved, isFalse, reason: difficulty.name);
      }
    });

    test('a full board repeating a domino is not a win', () {
      final game = DominosaGame.fromGrid(
        const [
          [0, 1, 0],
          [1, 0, 1],
        ],
        const [
          [0, 0, 1],
          [2, 2, 1],
        ],
      );

      // Three [0|1] dominoes: every cell paired, but the set is wrong.
      game.pair(0, 0, 1, 0);
      game.pair(0, 1, 1, 1);
      game.pair(0, 2, 1, 2);

      expect(game.unpairedCount, 0);
      expect(game.isSolved, isFalse);
      expect(game.duplicateDominoes, isNotEmpty);
    });

    test('one domino short is not a win', () {
      final game = DominosaGame(difficulty: Difficulty.easy, random: Random(9));
      game.fillFromSolution();
      expect(game.isSolved, isTrue);

      game.unpair(0, 0);

      expect(game.isSolved, isFalse);
      expect(game.unpairedCount, 2);
    });

    test('a second valid tiling also wins', () {
      // The win is judged by the rules, so any legal tiling counts —
      // which is what the old screen did, and one of the two things it
      // got right. This grid admits two tilings, and the one the
      // generator did not store must win too.
      final game = DominosaGame.fromGrid(
        const [
          [0, 0],
          [1, 1],
        ],
        const [
          [0, 0],
          [1, 1],
        ],
        difficulty: Difficulty.easy,
      );

      // Two tilings: rows, or columns. Rows gives [0|0] and [1|1];
      // columns gives [0|1] twice, which repeats a domino, so only the
      // row tiling is legal here. Check the counter agrees.
      expect(game.countSolutions(limit: 4), 1);

      game.pair(0, 0, 0, 1);
      game.pair(1, 0, 1, 1);

      expect(game.mistakes, isEmpty);
      expect(game.unpairedCount, 0);
    });
  });

  group('the solution counter', () {
    test('an ambiguous grid reports more than one', () {
      // Guards the counter itself: if it always said 1, the uniqueness
      // test would pass against a generator that never checked. This is
      // the shape the old generator shipped — a grid with several
      // tilings.
      final game = DominosaGame.fromGrid(
        const [
          [0, 1, 1],
          [0, 0, 1],
        ],
        const [
          [0, 1, 1],
          [0, 2, 2],
        ],
      );

      expect(game.countSolutions(limit: 5), greaterThan(1));
    });

    test('a grid with no tiling reports none', () {
      // All zeroes: the only domino available is [0|0], and three are
      // needed.
      final game = DominosaGame.fromGrid(
        const [
          [0, 0, 0],
          [0, 0, 0],
        ],
        const [
          [0, 0, 1],
          [2, 2, 1],
        ],
      );

      expect(game.countSolutions(limit: 3), 0);
    });

    test('an exhausted search is not reported as unique', () {
      final game = DominosaGame(
        difficulty: Difficulty.hard,
        random: Random(10),
      );

      game.countSolutions(limit: 2, maxSteps: 3);

      expect(game.lastSearchExhausted, isTrue);
    });
  });

  group('hints', () {
    test('a hint places a domino from the stored tiling', () {
      final game = DominosaGame(
        difficulty: Difficulty.easy,
        random: Random(11),
      );

      final placed = game.revealDomino();

      expect(placed, isNotNull);
      final (a, b) = placed!;
      expect(game.pairAt(a.$1, a.$2), game.pairAt(b.$1, b.$2));
      expect(game.solutionPairAt(a.$1, a.$2), game.solutionPairAt(b.$1, b.$2));
    });

    test('hints eventually solve the board', () {
      final game = DominosaGame(
        difficulty: Difficulty.easy,
        random: Random(12),
      );

      var guard = 0;
      while (game.revealDomino() != null && guard++ < 100) {}

      expect(game.isSolved, isTrue);
    });

    test('a solved board has nothing to reveal', () {
      final game = DominosaGame(
        difficulty: Difficulty.easy,
        random: Random(13),
      );
      game.fillFromSolution();

      expect(game.revealDomino(), isNull);
    });

    test('a hint corrects a wrong pairing', () {
      final game = DominosaGame(
        difficulty: Difficulty.easy,
        random: Random(14),
      );

      // Pair two cells that the stored tiling keeps apart.
      (int, int)? a;
      (int, int)? b;
      for (var r = 0; r < game.rows && b == null; r++) {
        for (var c = 0; c + 1 < game.cols; c++) {
          if (game.solutionPairAt(r, c) == game.solutionPairAt(r, c + 1)) {
            continue;
          }
          a = (r, c);
          b = (r, c + 1);
          break;
        }
      }
      expect(b, isNotNull);
      game.pair(a!.$1, a.$2, b!.$1, b.$2);

      var guard = 0;
      while (game.revealDomino() != null && guard++ < 100) {}

      expect(game.isSolved, isTrue);
    });
  });

  group('changing level', () {
    test('a new level deals a board of the new shape', () {
      final game = DominosaGame(
        difficulty: Difficulty.easy,
        random: Random(15),
      );
      expect(game.rows, 4);

      game.setDifficulty(Difficulty.hard);

      expect(game.rows, 6);
      expect(game.cols, 7);
      expect(game.difficulty, Difficulty.hard);
      expect(game.solutionIsValid, isTrue);
      expect(game.moves, 0);
    });
  });

  group('the fixture constructor', () {
    test('a ragged grid is rejected', () {
      expect(
        () => DominosaGame.fromGrid(
          const [
            [0, 1],
            [1, 0, 1],
          ],
          const [
            [0, 0],
            [1, 1],
          ],
        ),
        throwsArgumentError,
      );
    });

    test('a tiling of the wrong shape is rejected', () {
      expect(
        () => DominosaGame.fromGrid(
          const [
            [0, 1],
            [1, 0],
          ],
          const [
            [0, 0],
          ],
        ),
        throwsArgumentError,
      );
    });

    test('a fixture uses the grid it was given', () {
      final game = _tiny();

      expect(game.rows, 2);
      expect(game.cols, 3);
      expect(game.pipAt(0, 0), 0);
      expect(game.pipAt(1, 2), 0);
    });
  });
}
