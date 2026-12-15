// Logic tests for Shakashaka.
//
// The shipped game never checked the rule that makes Shakashaka a
// puzzle: that the white space left over forms rectangles. Its answer was
// a random triangle, or none, in every white cell, and its win check
// compared the board against that grid. Measured against the real rule,
// **0 of 200** of its answers were legal, each with ~23 random triangles
// on a 6×6 — the player was asked to reproduce noise.
//
// These tests pin the rectangle rule on hand-built shapes, check the
// solver against brute force, and check that every generated board obeys
// its own rules and has exactly one answer.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_67_shakashaka/logic.dart';

/// Whether the stored answer of a fixture breaks no rule.
bool _legal(List<String> rows) => ShakashakaGame.fromRows(rows).solutionIsValid;

/// Counts answers by trying every filling. Only for tiny boards.
int _bruteForce(ShakashakaGame game) {
  final n = game.size;
  final open = [
    for (var r = 0; r < n; r++)
      for (var c = 0; c < n; c++)
        if (!game.isWall(r, c)) (r, c),
  ];
  var count = 0;
  final total = pow(5, open.length).toInt();
  for (var code = 0; code < total; code++) {
    var rest = code;
    for (final (r, c) in open) {
      game.setState(r, c, rest % 5);
      rest ~/= 5;
    }
    if (game.isSolved) count++;
  }
  return count;
}

/// The diamond: four triangles round a 2×2, walled in.
const _diamond = ['####', '#◤◥#', '#◣◢#', '####'];

/// A 2×2 white square, walled in, with no numbers: it may stay square
/// or become a diamond.
const _ambiguous = ['####', '#..#', '#..#', '####'];

void main() {
  group('the rectangle rule', () {
    test('an all-white grid is one rectangle', () {
      expect(_legal(['...', '...', '...']), isTrue);
    });

    test('an all-wall grid has nothing to break', () {
      expect(_legal(['##', '##']), isTrue);
    });

    test('a wall in the middle makes a hole', () {
      expect(_legal(['...', '.#.', '...']), isFalse);
    });

    test('an L-shaped white area is not a rectangle', () {
      expect(_legal(['..#', '.##', '###']), isFalse);
    });

    test('a diamond of four triangles is a tilted rectangle', () {
      expect(_legal(_diamond), isTrue);
    });

    test('a lone triangle leaves a white wedge', () {
      // Half a cell is a right triangle, with two 45° corners.
      expect(_legal(['###', '#◤#', '###']), isFalse);
    });

    test('a triangle cutting the corner of a white area is refused', () {
      // The cut leaves a 135° corner.
      expect(_legal(['◤..', '...', '...']), isFalse);
    });

    test('two diamonds meeting at a point are two rectangles', () {
      // Areas join across edges, not at points, so this is legal.
      expect(_legal(['◤◥◤◥', '◣◢◣◢', '####', '####']), isTrue);
    });

    test('a diamond is legal alone but not pressed into a white area', () {
      // In the corner of a larger white area, its triangles leave the
      // surrounding white with 45° notches.
      expect(_legal(['◤◥', '◣◢']), isTrue);
      expect(_legal(['◤◥.', '◣◢.', '...']), isFalse);
    });

    test('a 45° rectangle of every small size is legal', () {
      for (var a = 1; a <= 3; a++) {
        for (var b = 1; b <= 3; b++) {
          final n = a + b;
          final rows = List.generate(n, (_) => List.filled(n, '#'));
          for (final (r, c, state) in ShakashakaGame.tiltedRectangleCells(
            0,
            b,
            a,
            b,
          )) {
            rows[r][c] = switch (state) {
              kTriNE => '◥',
              kTriSE => '◢',
              kTriSW => '◣',
              kTriNW => '◤',
              _ => '.',
            };
          }
          expect(
            _legal([for (final row in rows) row.join()]),
            isTrue,
            reason: '$a×$b',
          );
        }
      }
    });

    test('the smallest tilted rectangle is the four-triangle diamond', () {
      final cells = ShakashakaGame.tiltedRectangleCells(0, 1, 1, 1);
      expect(cells.toSet(), {
        (0, 0, kTriNW),
        (0, 1, kTriNE),
        (1, 0, kTriSW),
        (1, 1, kTriSE),
      });
    });

    test('a larger tilted rectangle has empty cells inside', () {
      final cells = ShakashakaGame.tiltedRectangleCells(0, 2, 2, 2);
      expect(cells.where((cell) => cell.$3 == kEmpty), isNotEmpty);
    });
  });

  group('numbers', () {
    test('a number counts the triangles beside it', () {
      final game = ShakashakaGame.fromRows(const [
        '#1##',
        '#◤◥#',
        '#◣◢#',
        '####',
      ]);
      game.fillFromSolution();

      expect(game.trianglesAround(0, 1), 1);
      expect(game.solutionIsValid, isTrue);
    });

    test('a diagonal neighbour does not count', () {
      final game = ShakashakaGame.fromRows(const [
        '0###',
        '#◤◥#',
        '#◣◢#',
        '####',
      ]);
      game.fillFromSolution();

      expect(game.trianglesAround(0, 0), 0);
    });

    test('a number that is too low is broken', () {
      final game = ShakashakaGame.fromRows(const [
        '#0##',
        '#..#',
        '#..#',
        '####',
      ]);
      game.setState(1, 1, kTriNW);

      expect(game.brokenClues, {(0, 1)});
    });

    test('a number short of triangles is broken only once it is closed in', () {
      final game = ShakashakaGame.fromRows(const [
        '#1##',
        '#..#',
        '#..#',
        '####',
      ]);
      expect(
        game.brokenClues,
        isEmpty,
        reason: 'the cell beside it is still open',
      );

      game.setState(1, 1, kDot);
      expect(game.brokenClues, {(0, 1)});
    });

    test('a number with the right count is satisfied', () {
      final game = ShakashakaGame.fromRows(const [
        '#1##',
        '#..#',
        '#..#',
        '####',
      ]);
      expect(game.satisfiedClues, isEmpty);

      game.setState(1, 1, kTriNW);
      expect(game.satisfiedClues, {(0, 1)});
    });
  });

  group('playing', () {
    test('a tap on a corner places that triangle and a second removes it', () {
      final game = ShakashakaGame.fromRows(_ambiguous);

      expect(game.toggle(1, 1, kTriNW), isTrue);
      expect(game.stateAt(1, 1), kTriNW);

      expect(game.toggle(1, 1, kTriNW), isTrue);
      expect(game.stateAt(1, 1), kEmpty);
    });

    test('a different corner replaces the triangle', () {
      final game = ShakashakaGame.fromRows(_ambiguous);
      game.toggle(1, 1, kTriNW);
      game.toggle(1, 1, kTriSE);

      expect(game.stateAt(1, 1), kTriSE);
    });

    test('cycling visits every state in turn', () {
      final game = ShakashakaGame.fromRows(_ambiguous);
      final seen = <int>[];
      for (var i = 0; i < 6; i++) {
        game.cycle(1, 1);
        seen.add(game.stateAt(1, 1));
      }

      expect(seen, [kTriNE, kTriSE, kTriSW, kTriNW, kDot, kEmpty]);
    });

    test('a wall cannot be changed', () {
      final game = ShakashakaGame.fromRows(_ambiguous);

      expect(game.setState(0, 0, kTriNE), isFalse);
      expect(game.toggle(0, 0, kTriNE), isFalse);
      expect(game.cycle(0, 0), isFalse);
      expect(game.moves, 0);
    });

    test('a cell off the grid or an unknown state is refused', () {
      final game = ShakashakaGame.fromRows(_ambiguous);

      expect(game.setState(-1, 0, kTriNE), isFalse);
      expect(game.setState(1, 1, 9), isFalse);
    });

    test('moves are counted and reset clears them', () {
      final game = ShakashakaGame.fromRows(_ambiguous);
      game.toggle(1, 1, kTriNW);
      game.toggle(1, 2, kTriNE);
      expect(game.moves, 2);
      expect(game.triangleCount, 2);

      game.reset();
      expect(game.moves, 0);
      expect(game.triangleCount, 0);
    });

    test('a dot is judged as an empty cell', () {
      final game = ShakashakaGame.fromRows(const [
        '#0##',
        '#..#',
        '#..#',
        '####',
      ]);
      for (final (r, c) in const [(1, 1), (1, 2), (2, 1), (2, 2)]) {
        game.setState(r, c, kDot);
      }

      expect(game.isSolved, isTrue);
    });
  });

  group('mistakes', () {
    test('an untouched board shows no mistakes', () {
      for (final difficulty in Difficulty.values) {
        final game = ShakashakaGame(difficulty: difficulty, random: Random(11));

        expect(game.mistakes, isEmpty, reason: difficulty.name);
        expect(game.badPoints, isEmpty, reason: difficulty.name);
        expect(game.brokenClues, isEmpty, reason: difficulty.name);
      }
    });

    test('a half-built diamond is not flagged', () {
      // Every step of building a diamond is illegal *now*; only a point
      // that no filling could fix is a mistake.
      final game = ShakashakaGame.fromRows(_ambiguous);
      game.setState(1, 1, kTriNW);
      expect(game.badPoints, isEmpty);

      game.setState(1, 2, kTriNE);
      game.setState(2, 1, kTriSW);
      expect(game.badPoints, isEmpty);
      expect(game.mistakes, isEmpty);
    });

    test('a triangle that no filling could fix is flagged', () {
      final game = ShakashakaGame.fromRows(const ['###', '#.#', '###']);
      game.setState(1, 1, kTriNW);

      expect(game.badPoints, isNotEmpty);
      expect(game.mistakes, {(1, 1)});
    });

    test('dotting the cells around a wrong triangle exposes it', () {
      final game = ShakashakaGame.fromRows(_ambiguous);
      game.setState(1, 1, kTriNW);
      expect(game.mistakes, isEmpty);

      // With its neighbours settled as empty, the wedge cannot close.
      game.setState(1, 2, kDot);
      game.setState(2, 1, kDot);
      game.setState(2, 2, kDot);
      expect(game.mistakes, contains((1, 1)));
    });

    test('the solved board has no mistakes', () {
      final game = ShakashakaGame(
        difficulty: Difficulty.easy,
        random: Random(12),
      );
      game.fillFromSolution();

      expect(game.mistakes, isEmpty);
      expect(game.brokenClues, isEmpty);
    });
  });

  group('winning', () {
    test('the stored answer wins', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 4; seed++) {
          final game = ShakashakaGame(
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

    test('an untouched board is not a win', () {
      for (final difficulty in Difficulty.values) {
        final game = ShakashakaGame(difficulty: difficulty, random: Random(13));

        expect(game.isSolved, isFalse, reason: difficulty.name);
      }
    });

    test('one triangle short is not a win', () {
      final game = ShakashakaGame(
        difficulty: Difficulty.easy,
        random: Random(14),
      );
      game.fillFromSolution();
      final (r, c) = [
        for (var r = 0; r < game.size; r++)
          for (var c = 0; c < game.size; c++)
            if (isTriangle(game.stateAt(r, c))) (r, c),
      ].first;
      game.setState(r, c, kEmpty);

      expect(game.isSolved, isFalse);
    });

    test('a second valid layout also wins', () {
      // The old check compared against a stored grid. The ambiguous
      // fixture has two answers — stay square, or become a diamond — and
      // both are accepted.
      final game = ShakashakaGame.fromRows(_ambiguous);
      expect(game.isSolved, isTrue, reason: 'left as a square');

      game.setState(1, 1, kTriNW);
      game.setState(1, 2, kTriNE);
      game.setState(2, 1, kTriSW);
      game.setState(2, 2, kTriSE);
      expect(game.isSolved, isTrue, reason: 'made into a diamond');
    });

    test('a legal shape with a wrong number is not a win', () {
      final game = ShakashakaGame.fromRows(const [
        '#0##',
        '#..#',
        '#..#',
        '####',
      ]);
      game.setState(1, 1, kTriNW);
      game.setState(1, 2, kTriNE);
      game.setState(2, 1, kTriSW);
      game.setState(2, 2, kTriSE);

      expect(game.isSolved, isFalse);
    });
  });

  group('the solver', () {
    test('a walled 2×2 with no numbers has exactly two answers', () {
      final game = ShakashakaGame.fromRows(_ambiguous);

      expect(game.countSolutions(limit: 9), 2);
      expect(_bruteForce(ShakashakaGame.fromRows(_ambiguous)), 2);
    });

    test('a number settles it either way', () {
      final square = ShakashakaGame.fromRows(const [
        '#0##',
        '#..#',
        '#..#',
        '####',
      ]);
      final diamond = ShakashakaGame.fromRows(const [
        '#1##',
        '#..#',
        '#..#',
        '####',
      ]);

      expect(square.countSolutions(limit: 9), 1);
      expect(diamond.countSolutions(limit: 9), 1);
      expect(diamond.hasUniqueSolution, isTrue);
    });

    test('an impossible number has no answer', () {
      final game = ShakashakaGame.fromRows(const [
        '#3##',
        '#..#',
        '#..#',
        '####',
      ]);

      expect(game.countSolutions(limit: 9), 0);
    });

    test('it agrees with brute force on small random boards', () {
      // The solver prunes as it goes; brute force tries all 5^k fillings
      // and asks the win check. Agreement means the pruning never cuts
      // away an answer the player would be credited with.
      final random = Random(42);
      var checked = 0;
      for (var trial = 0; trial < 60; trial++) {
        final rows = List.generate(3, (_) {
          return List.generate(3, (_) {
            if (random.nextDouble() < 0.6) return '.';
            return random.nextBool() ? '#' : '${random.nextInt(3)}';
          }).join();
        });
        final open = rows.join().split('').where((ch) => ch == '.').length;
        if (open > 7) continue;

        final solved = ShakashakaGame.fromRows(
          rows,
        ).countSolutions(limit: 1000);
        final brute = _bruteForce(ShakashakaGame.fromRows(rows));
        expect(solved, brute, reason: rows.join('/'));
        checked++;
      }
      expect(checked, greaterThan(20));
    });

    test('an exhausted search is not reported as unique', () {
      final game = ShakashakaGame(
        difficulty: Difficulty.hard,
        random: Random(15),
      );

      game.countSolutions(limit: 2, maxSteps: 5);

      expect(game.lastSearchExhausted, isTrue);
    });

    test('a time budget stops a long search', () {
      final game = ShakashakaGame(
        difficulty: Difficulty.hard,
        random: Random(16),
      );

      final clock = Stopwatch()..start();
      game.countSolutions(limit: 1 << 30, within: Duration.zero);

      expect(clock.elapsedMilliseconds, lessThan(1000));
    });
  });

  group('generated puzzles', () {
    test('a board is dealt at every level', () {
      for (final difficulty in Difficulty.values) {
        final game = ShakashakaGame(difficulty: difficulty, random: Random(1));

        expect(game.size, difficulty.size);
        expect(game.wallCount, greaterThan(0));
        expect(game.triangleCount, 0, reason: 'the board starts empty');
      }
    });

    test("the stored answer obeys every rule", () {
      // The old answer was random noise: 0 of 200 obeyed the rectangle
      // rule.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = ShakashakaGame(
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

    test('every board has exactly one answer', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 4; seed++) {
          final game = ShakashakaGame(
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

    test('the answer uses triangles, not only upright rectangles', () {
      for (final difficulty in Difficulty.values) {
        final game = ShakashakaGame(difficulty: difficulty, random: Random(2));

        expect(
          game.solutionTriangleCount,
          greaterThanOrEqualTo(4),
          reason: difficulty.name,
        );
      }
    });

    test('numbers are dug out, not all left on', () {
      for (final difficulty in Difficulty.values) {
        final game = ShakashakaGame(difficulty: difficulty, random: Random(3));

        expect(
          game.clueCount,
          lessThan(game.wallCount),
          reason: difficulty.name,
        );
      }
    });

    test('boards differ between seeds', () {
      final seen = <String>{};
      for (var seed = 0; seed < 10; seed++) {
        final game = ShakashakaGame(
          difficulty: Difficulty.easy,
          random: Random(seed),
        );
        seen.add(
          [
            for (var r = 0; r < game.size; r++)
              for (var c = 0; c < game.size; c++)
                game.isWall(r, c) ? '#' : '${game.solutionAt(r, c)}',
          ].join(),
        );
      }

      expect(seen.length, greaterThan(7));
    });

    test('the same seed gives the same board', () {
      final a = ShakashakaGame(
        difficulty: Difficulty.medium,
        random: Random(4),
      );
      final b = ShakashakaGame(
        difficulty: Difficulty.medium,
        random: Random(4),
      );

      for (var r = 0; r < a.size; r++) {
        for (var c = 0; c < a.size; c++) {
          expect(a.isWall(r, c), b.isWall(r, c));
          expect(a.clueAt(r, c), b.clueAt(r, c));
          expect(a.solutionAt(r, c), b.solutionAt(r, c));
        }
      }
    });

    test('generation stays within its budget', () {
      for (final difficulty in Difficulty.values) {
        final clock = Stopwatch()..start();
        ShakashakaGame(difficulty: difficulty, random: Random(5));

        expect(
          clock.elapsedMilliseconds,
          lessThan(6000),
          reason: difficulty.name,
        );
      }
    });
  });

  group('hints', () {
    test('a hint puts the answer in one cell', () {
      final game = ShakashakaGame(
        difficulty: Difficulty.easy,
        random: Random(6),
      );
      final (r, c) = game.revealCell()!;

      final answer = game.solutionAt(r, c);
      expect(game.stateAt(r, c), isTriangle(answer) ? answer : kDot);
      expect(game.moves, 1);
    });

    test('a misplaced triangle is corrected first', () {
      final game = ShakashakaGame.fromRows(_diamond);
      game.setState(1, 1, kTriSE);

      expect(game.revealCell(), (1, 1));
      expect(game.stateAt(1, 1), kTriNW);
    });

    test('hints eventually solve the board', () {
      final game = ShakashakaGame(
        difficulty: Difficulty.medium,
        random: Random(7),
      );
      for (var i = 0; i < game.size * game.size; i++) {
        if (game.revealCell() == null) break;
      }

      expect(game.isSolved, isTrue);
      expect(game.revealCell(), isNull);
    });
  });

  group('levels and fixtures', () {
    test('each level sets its grid size', () {
      expect(Difficulty.easy.size, 6);
      expect(Difficulty.medium.size, 8);
      expect(Difficulty.hard.size, 10);
    });

    test('changing level deals a board of the new size', () {
      final game = ShakashakaGame(
        difficulty: Difficulty.easy,
        random: Random(8),
      );
      game.toggle(0, 0, kTriNE);
      game.setDifficulty(Difficulty.medium);

      expect(game.size, 8);
      expect(game.moves, 0);
    });

    test('every level has a label and a summary', () {
      for (final difficulty in Difficulty.values) {
        expect(difficulty.summary, '${difficulty.size}×${difficulty.size}');
      }
    });

    test('a fixture must be square and use known cells', () {
      expect(
        () => ShakashakaGame.fromRows(const ['..', '...']),
        throwsArgumentError,
      );
      expect(
        () => ShakashakaGame.fromRows(const ['.x', '..']),
        throwsArgumentError,
      );
    });
  });
}
