// Tests for the real Creek logic in lib/games/game_65_creek.
//
// Two measured defects in the version this replaces:
//
// * Its solution was a random grid retried until the clear cells
//   happened to be connected, with an all-unshaded fallback after 50
//   tries. **9 of 25 boards took that fallback**, giving a board with
//   nothing shaded and every clue 0 — a puzzle whose answer is "shade
//   nothing".
// * It never checked that a board had one answer. **0 of 25 were
//   uniquely solvable**, and the ambiguous ones had **2 to over 500
//   answers, median 64**.
//
// One thing it got right, and this keeps rather than "fixing": the win
// was judged by the rules — clue counts and connectivity — not by
// comparison with a stored grid.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_65_creek/logic.dart';

/// A 3×3 shading with a shaded diagonal, whose clear cells stay joined.
///
/// ```
/// # . .      (# shaded, . clear)
/// . # .
/// . . #
/// ```
/// The clear cells form an L either side of the diagonal — and they are
/// **not** connected, so this is the fixture for a split creek.
List<List<int>> _diagonal() => const [
  [kShaded, kClear, kClear],
  [kClear, kShaded, kClear],
  [kClear, kClear, kShaded],
];

/// A 3×3 shading with one shaded corner; the clear cells stay joined.
///
/// ```
/// # . .
/// . . .
/// . . .
/// ```
List<List<int>> _oneCorner() => const [
  [kShaded, kClear, kClear],
  [kClear, kClear, kClear],
  [kClear, kClear, kClear],
];

void main() {
  group('corners', () {
    test('a corner lattice is one larger than the grid', () {
      final game = CreekGame.fromSolution(_oneCorner());

      expect(game.size, 3);
      expect(game.cornerSize, 4);
    });

    test('an inner corner touches four cells', () {
      final game = CreekGame.fromSolution(_oneCorner());

      expect(game.cellsAroundCorner(1, 1).toSet(), {
        (0, 0),
        (0, 1),
        (1, 0),
        (1, 1),
      });
    });

    test('a corner on an edge touches two cells', () {
      final game = CreekGame.fromSolution(_oneCorner());

      expect(game.cellsAroundCorner(0, 1).toSet(), {(0, 0), (0, 1)});
      expect(game.cellsAroundCorner(2, 0).toSet(), {(1, 0), (2, 0)});
    });

    test('a corner of the grid touches one cell', () {
      final game = CreekGame.fromSolution(_oneCorner());

      expect(game.cellsAroundCorner(0, 0), [(0, 0)]);
      expect(game.cellsAroundCorner(3, 3), [(2, 2)]);
    });

    test('a clue counts the shaded cells around its corner', () {
      final game = CreekGame.fromSolution(_oneCorner());

      expect(game.clueAt(0, 0), 1, reason: 'only (0,0), which is shaded');
      expect(game.clueAt(1, 1), 1, reason: 'four cells, one shaded');
      expect(game.clueAt(3, 3), 0, reason: 'only (2,2), which is clear');
    });
  });

  group('connectivity', () {
    test('clear cells in one piece are connected', () {
      expect(CreekGame.clearCellsConnected(_oneCorner()), isTrue);
    });

    test('a shaded diagonal splits the clear cells', () {
      // The classic Creek trap: a diagonal touches only at corners, and
      // corners do not connect.
      expect(CreekGame.clearCellsConnected(_diagonal()), isFalse);
    });

    test('a grid with no clear cells counts as connected', () {
      // Nothing to disconnect, so this is not yet a mistake.
      final all = List.generate(3, (_) => List.filled(3, kShaded));

      expect(CreekGame.clearCellsConnected(all), isTrue);
    });

    test('undecided cells do not count as clear', () {
      final game = CreekGame.fromSolution(_oneCorner());

      // Nothing decided, so there are no clear cells to join up.
      expect(game.creekIsConnected, isTrue);

      // Two clear cells that only touch through undecided ground.
      game.setState(0, 1, kClear);
      game.setState(2, 1, kClear);

      expect(
        game.creekIsConnected,
        isFalse,
        reason: 'they are not joined by decided clear cells',
      );
    });
  });

  group('generated puzzles', () {
    test('a board is dealt at every level', () {
      for (final difficulty in Difficulty.values) {
        final game = CreekGame(difficulty: difficulty, random: Random(1));

        expect(game.size, difficulty.size, reason: difficulty.name);
        expect(game.clueCount, greaterThan(0));
        expect(game.isSolved, isFalse);
      }
    });

    test('the shading is never empty', () {
      // The fallback defect: 9 of 25 shipped boards had nothing shaded,
      // so every clue read 0 and the answer was "shade nothing".
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = CreekGame(difficulty: difficulty, random: Random(seed));

          var shaded = 0;
          for (var r = 0; r < game.size; r++) {
            for (var c = 0; c < game.size; c++) {
              if (game.solutionAt(r, c) == kShaded) shaded++;
            }
          }

          expect(
            shaded,
            greaterThan(game.size),
            reason: '${difficulty.name} seed $seed shaded only $shaded',
          );
        }
      }
    });

    test('the shading hits roughly the level target', () {
      for (final difficulty in Difficulty.values) {
        final game = CreekGame(difficulty: difficulty, random: Random(2));
        final cells = difficulty.size * difficulty.size;

        var shaded = 0;
        for (var r = 0; r < game.size; r++) {
          for (var c = 0; c < game.size; c++) {
            if (game.solutionAt(r, c) == kShaded) shaded++;
          }
        }

        expect(
          shaded / cells,
          closeTo(difficulty.shadeFraction, 0.12),
          reason: difficulty.name,
        );
      }
    });

    test('the generator keeps the creek connected', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = CreekGame(difficulty: difficulty, random: Random(seed));

          expect(
            game.solutionIsValid,
            isTrue,
            reason: '${difficulty.name} seed $seed',
          );
        }
      }
    });

    test('every board has exactly one solution', () {
      // The headline defect: 0 of 25 shipped boards were uniquely
      // solvable, with a median of 64 answers.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 3; seed++) {
          final game = CreekGame(difficulty: difficulty, random: Random(seed));

          expect(
            game.countSolutions(limit: 3),
            1,
            reason: '${difficulty.name} seed $seed is ambiguous',
          );
          expect(game.lastSearchExhausted, isFalse);
        }
      }
    });

    test('the generator solution wins', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 3; seed++) {
          final game = CreekGame(difficulty: difficulty, random: Random(seed));
          game.fillFromSolution();

          expect(
            game.isSolved,
            isTrue,
            reason: '${difficulty.name} seed $seed',
          );
        }
      }
    });

    test('a board does not publish every corner', () {
      // Clues are removed while the answer stays unique, so a finished
      // board shows fewer than the whole lattice.
      for (final difficulty in Difficulty.values) {
        final game = CreekGame(difficulty: difficulty, random: Random(3));
        final corners = game.cornerSize * game.cornerSize;

        expect(game.clueCount, lessThan(corners), reason: difficulty.name);
        expect(
          game.cluesRestored,
          greaterThan(0),
          reason: 'some clues are load-bearing and get put back',
        );
      }
    });

    test('boards differ between seeds', () {
      final seen = <String>{};
      for (var seed = 0; seed < 8; seed++) {
        final game = CreekGame(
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

      expect(seen.length, greaterThan(5));
    });

    test('the same seed gives the same board', () {
      final a = CreekGame(difficulty: Difficulty.easy, random: Random(4));
      final b = CreekGame(difficulty: Difficulty.easy, random: Random(4));

      for (var r = 0; r < a.size; r++) {
        for (var c = 0; c < a.size; c++) {
          expect(a.solutionAt(r, c), b.solutionAt(r, c));
        }
      }
      for (var r = 0; r < a.cornerSize; r++) {
        for (var c = 0; c < a.cornerSize; c++) {
          expect(a.clueAt(r, c), b.clueAt(r, c));
        }
      }
    });

    test('generation stays within its budget', () {
      for (final difficulty in Difficulty.values) {
        final clock = Stopwatch()..start();
        CreekGame(difficulty: difficulty, random: Random(5));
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
    test('a cell cycles unknown, shaded, clear, unknown', () {
      final game = CreekGame.fromSolution(_oneCorner());

      expect(game.stateAt(1, 1), kUnknown);
      game.cycle(1, 1);
      expect(game.stateAt(1, 1), kShaded);
      game.cycle(1, 1);
      expect(game.stateAt(1, 1), kClear);
      game.cycle(1, 1);
      expect(game.stateAt(1, 1), kUnknown);
    });

    test('a state can be set directly', () {
      final game = CreekGame.fromSolution(_oneCorner());

      expect(game.setState(0, 0, kShaded), isTrue);
      expect(game.stateAt(0, 0), kShaded);
    });

    test('an unknown state value is refused', () {
      final game = CreekGame.fromSolution(_oneCorner());

      expect(game.setState(0, 0, 9), isFalse);
      expect(game.setState(0, 0, -7), isFalse);
    });

    test('a cell off the grid is refused', () {
      final game = CreekGame.fromSolution(_oneCorner());

      expect(game.setState(-1, 0, kShaded), isFalse);
      expect(game.cycle(9, 9), isFalse);
    });

    test('setting the same state again is not a move', () {
      final game = CreekGame.fromSolution(_oneCorner());
      game.setState(0, 0, kShaded);

      expect(game.setState(0, 0, kShaded), isFalse);
      expect(game.moves, 1);
    });

    test('moves are counted', () {
      final game = CreekGame.fromSolution(_oneCorner());

      game.cycle(0, 0);
      game.cycle(1, 1);

      expect(game.moves, 2);
    });

    test('reset clears the board', () {
      final game = CreekGame.fromSolution(_oneCorner());
      game.cycle(0, 0);

      game.reset();

      expect(game.undecidedCount, 9);
      expect(game.moves, 0);
    });

    test('the shaded count tracks the board', () {
      final game = CreekGame.fromSolution(_oneCorner());

      game.setState(0, 0, kShaded);
      game.setState(1, 1, kShaded);
      game.setState(2, 2, kClear);

      expect(game.shadedCount, 2);
      expect(game.undecidedCount, 6);
    });
  });

  group('clue feedback', () {
    test('too many shaded around a corner is a mistake', () {
      // The grid's corner (0,0) touches only (0,0), which is shaded, so
      // its clue is 1. Shading nothing there yet is fine; the corner
      // (1,1) has clue 1, so two shaded cells around it is wrong.
      final game = CreekGame.fromSolution(_oneCorner());
      expect(game.clueAt(1, 1), 1);

      game.setState(0, 0, kShaded);
      game.setState(0, 1, kShaded);

      expect(game.brokenClues, contains((1, 1)));
      expect(game.mistakes, isNotEmpty);
    });

    test('too few even with everything shaded is a mistake', () {
      final game = CreekGame.fromSolution(_oneCorner());
      expect(game.clueAt(1, 1), 1);

      // Clear all four cells around (1,1): its clue can never be met.
      for (final (r, c) in game.cellsAroundCorner(1, 1)) {
        game.setState(r, c, kClear);
      }

      expect(game.brokenClues, contains((1, 1)));
    });

    test('a corner merely unfinished is not a mistake', () {
      // Marking those would flag the whole board before any play.
      final game = CreekGame(difficulty: Difficulty.easy, random: Random(6));

      expect(game.brokenClues, isEmpty);
      expect(game.mistakes, isEmpty);
    });

    test('a corner exactly met is reported as satisfied', () {
      final game = CreekGame.fromSolution(_oneCorner());

      game.setState(0, 0, kShaded);

      expect(
        game.satisfiedClues,
        contains((0, 0)),
        reason: 'its one cell is shaded and its clue is 1',
      );
    });

    test('a corner with work left is not yet satisfied', () {
      final game = CreekGame.fromSolution(_oneCorner());

      game.setState(0, 0, kShaded);

      expect(
        game.satisfiedClues,
        isNot(contains((1, 1))),
        reason: 'three of its four cells are still undecided',
      );
    });

    test('the finished board has no broken clues', () {
      final game = CreekGame(difficulty: Difficulty.easy, random: Random(7));
      game.fillFromSolution();

      expect(game.brokenClues, isEmpty);
      expect(game.mistakes, isEmpty);
    });
  });

  group('winning', () {
    test('an empty board is not a win', () {
      for (final difficulty in Difficulty.values) {
        final game = CreekGame(difficulty: difficulty, random: Random(8));

        expect(game.isSolved, isFalse, reason: difficulty.name);
      }
    });

    test('one cell short is not a win', () {
      final game = CreekGame(difficulty: Difficulty.easy, random: Random(9));
      game.fillFromSolution();
      expect(game.isSolved, isTrue);

      game.setState(0, 0, kUnknown);

      expect(game.isSolved, isFalse);
    });

    test('a full board breaking a clue is not a win', () {
      final game = CreekGame.fromSolution(_oneCorner());

      // Shade everything: clue (3,3) is 0 but (2,2) would be shaded.
      for (var r = 0; r < 3; r++) {
        for (var c = 0; c < 3; c++) {
          game.setState(r, c, kShaded);
        }
      }

      expect(game.undecidedCount, 0);
      expect(game.isSolved, isFalse);
    });

    test('a full board with a split creek is not a win', () {
      // Clues read off the diagonal, which itself splits the creek, so
      // no legal answer exists — exactly the shape to refuse.
      final game = CreekGame.fromSolution(_diagonal());
      game.fillFromSolution();

      expect(game.undecidedCount, 0);
      expect(game.brokenClues, isEmpty, reason: 'every clue is met');
      expect(game.creekIsConnected, isFalse);
      expect(game.isSolved, isFalse, reason: 'but the creek is in two parts');
    });

    test('a second valid shading also wins', () {
      // The win is judged by the rules, so any shading meeting every
      // clue and keeping the creek whole counts. With no clues at all,
      // any connected-creek shading is legal.
      final game = CreekGame.fromSolution(
        _oneCorner(),
        clueMask: List.generate(4, (_) => List.filled(4, false)),
      );
      expect(game.clueCount, 0);

      // A shading unlike the stored one: a single shaded cell elsewhere.
      for (var r = 0; r < 3; r++) {
        for (var c = 0; c < 3; c++) {
          game.setState(r, c, kClear);
        }
      }
      game.setState(2, 2, kShaded);

      var differs = 0;
      for (var r = 0; r < 3; r++) {
        for (var c = 0; c < 3; c++) {
          if (game.stateAt(r, c) != game.solutionAt(r, c)) differs++;
        }
      }

      expect(differs, greaterThan(0), reason: 'really a different shading');
      expect(
        game.isSolved,
        isTrue,
        reason: 'any legal shading wins, not only the stored one',
      );
    });
  });

  group('the solution counter', () {
    test('a board with no clues has many solutions', () {
      // Guards the counter: if it always said 1, the uniqueness test
      // would pass against a generator that never checked.
      final game = CreekGame.fromSolution(
        _oneCorner(),
        clueMask: List.generate(4, (_) => List.filled(4, false)),
      );

      expect(game.countSolutions(limit: 5), greaterThan(1));
    });

    test('a fully clued board has exactly one', () {
      final game = CreekGame.fromSolution(_oneCorner());

      expect(game.countSolutions(limit: 5), 1);
    });

    test('an unsolvable board reports none', () {
      // Clues from the diagonal, whose own shading splits the creek.
      final game = CreekGame.fromSolution(_diagonal());

      expect(game.countSolutions(limit: 3), 0);
    });

    test('an exhausted search is not reported as unique', () {
      final game = CreekGame(difficulty: Difficulty.hard, random: Random(10));

      game.countSolutions(limit: 2, maxSteps: 5);

      expect(game.lastSearchExhausted, isTrue);
    });

    test('a time budget stops a long search', () {
      final game = CreekGame(difficulty: Difficulty.hard, random: Random(11));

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
      final game = CreekGame(difficulty: Difficulty.easy, random: Random(12));

      final cell = game.revealCell();

      expect(cell, isNotNull);
      expect(
        game.stateAt(cell!.$1, cell.$2),
        game.solutionAt(cell.$1, cell.$2),
      );
    });

    test('hints eventually solve the board', () {
      final game = CreekGame(difficulty: Difficulty.easy, random: Random(13));

      var guard = 0;
      while (game.revealCell() != null && guard++ < 200) {}

      expect(game.isSolved, isTrue);
    });

    test('a hint corrects a wrong cell', () {
      final game = CreekGame(difficulty: Difficulty.easy, random: Random(14));
      final wanted = game.solutionAt(0, 0);
      game.setState(0, 0, wanted == kShaded ? kClear : kShaded);

      var guard = 0;
      while (game.stateAt(0, 0) != wanted && guard++ < 200) {
        game.revealCell();
      }

      expect(game.stateAt(0, 0), wanted);
    });

    test('a solved board has nothing to reveal', () {
      final game = CreekGame(difficulty: Difficulty.easy, random: Random(15));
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
      final game = CreekGame(difficulty: Difficulty.easy, random: Random(16));
      expect(game.size, 5);

      game.setDifficulty(Difficulty.medium);

      expect(game.size, 7);
      expect(game.cornerSize, 8);
      expect(game.difficulty, Difficulty.medium);
      expect(game.solutionIsValid, isTrue);
      expect(game.moves, 0);
    });

    test('every level has a label and a summary', () {
      for (final difficulty in Difficulty.values) {
        expect(difficulty.summary, '${difficulty.size}×${difficulty.size}');
        expect(difficulty.shadeFraction, inExclusiveRange(0, 1));
      }
    });
  });

  group('the fixture constructor', () {
    test('a ragged solution is rejected', () {
      expect(
        () => CreekGame.fromSolution(const [
          [kClear, kClear],
          [kClear, kClear, kClear],
        ]),
        throwsArgumentError,
      );
    });

    test('a clue mask of the wrong size is rejected', () {
      expect(
        () => CreekGame.fromSolution(
          _oneCorner(),
          clueMask: List.generate(3, (_) => List.filled(3, true)),
        ),
        throwsArgumentError,
      );
    });

    test('a fixture honours its clue mask', () {
      final mask = List.generate(4, (r) => List.generate(4, (c) => r == 0));
      final game = CreekGame.fromSolution(_oneCorner(), clueMask: mask);

      expect(game.clueCount, 4);
      for (var c = 0; c < 4; c++) {
        expect(game.clueAt(0, c), isNot(kNoClue));
        expect(game.clueAt(1, c), kNoClue);
      }
    });
  });
}
