// Logic tests for Number Cross.
//
// The shipped game had three hand-written 4×4 puzzles and none of them
// could be solved: over all 65,536 ways to cross out each grid, not one
// met every row and column sum — even ignoring the no-repeats rule, which
// it never enforced. These tests drive the real engine and check its
// solver against brute force.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_82_number_cross/logic.dart';

/// Answers by trying every set of crossings. Only for 4×4.
int _brute(List<List<int>> g, List<int> rt, List<int> ct) {
  final n = g.length;
  var count = 0;
  for (var m = 0; m < 1 << (n * n); m++) {
    bool kept(int r, int c) => m & (1 << (r * n + c)) != 0;
    var ok = true;
    for (var i = 0; i < n && ok; i++) {
      var rs = 0, cs = 0;
      final rd = <int>{}, cd = <int>{};
      for (var j = 0; j < n; j++) {
        if (kept(i, j)) {
          rs += g[i][j];
          if (!rd.add(g[i][j])) ok = false;
        }
        if (kept(j, i)) {
          cs += g[j][i];
          if (!cd.add(g[j][i])) ok = false;
        }
      }
      if (rs != rt[i] || cs != ct[i]) ok = false;
    }
    if (ok) count++;
  }
  return count;
}

NumberCrossGame _small() => NumberCrossGame.fromGrid(
  [
    [1, 2],
    [3, 1],
  ],
  rowTargets: [2, 3],
  colTargets: [3, 2],
);

void main() {
  group('the shipped puzzles', () {
    test('none of the three had an answer', () {
      final puzzles = [
        (
          [
            [3, 5, 2, 4],
            [1, 6, 3, 5],
            [4, 2, 7, 1],
            [5, 3, 4, 2],
          ],
          [7, 6, 8, 5],
          [8, 5, 6, 7],
        ),
        (
          [
            [2, 4, 1, 3],
            [5, 2, 6, 1],
            [3, 7, 2, 4],
            [1, 3, 5, 2],
          ],
          [6, 7, 9, 5],
          [7, 6, 7, 7],
        ),
        (
          [
            [1, 3, 5, 2],
            [4, 1, 2, 6],
            [2, 5, 3, 1],
            [6, 2, 4, 3],
          ],
          [8, 7, 5, 9],
          [7, 8, 7, 7],
        ),
      ];
      for (final (g, rt, ct) in puzzles) {
        expect(_brute(g, rt, ct), 0);
        final game = NumberCrossGame.fromGrid(
          g,
          rowTargets: rt,
          colTargets: ct,
        );
        expect(game.countSolutions(limit: 5), 0);
      }
    });
  });

  group('playing', () {
    test('crossing out lowers the sums; circling keeps a number', () {
      final game = _small();
      expect(game.rowSum(0), 3);

      game.toggleCross(0, 0);
      expect(game.rowSum(0), 2);
      expect(game.markAt(0, 0), Mark.crossed);

      game.toggleCircle(0, 0);
      expect(game.markAt(0, 0), Mark.circled);
      expect(game.rowSum(0), 3, reason: 'a circle counts as kept');
      expect(game.moves, 2);
    });

    test('the right crossings solve it', () {
      final game = _small();
      // Keep 2 in row 0 and 3 in row 1: rows 2 and 3, columns 3 and 2.
      game.toggleCross(0, 0);
      game.toggleCross(1, 1);

      expect(game.isSolved, isTrue);
    });

    test('sums met with a repeated digit is not a win', () {
      final game = NumberCrossGame.fromGrid(
        [
          [2, 2],
          [1, 3],
        ],
        rowTargets: [4, 4],
        colTargets: [3, 5],
      );

      expect(game.rowSum(0), 4);
      expect(game.repeats, contains((0, 0)));
      expect(game.isSolved, isFalse);
    });

    test('restart clears every mark', () {
      final game = _small();
      game.toggleCross(0, 0);
      game.toggleCircle(1, 0);
      game.restart();

      expect(game.markAt(0, 0), Mark.none);
      expect(game.markAt(1, 0), Mark.none);
      expect(game.moves, 0);
    });
  });

  group('mistakes', () {
    final grid = [
      [4, 4, 1],
      [2, 3, 5],
      [6, 1, 2],
    ];

    test('a repeat still being worked on is not flagged', () {
      final game = NumberCrossGame.fromGrid(
        grid,
        rowTargets: [5, 10, 9],
        colTargets: [12, 8, 8],
      );

      expect(game.repeats, contains((0, 0)));
      expect(game.conflicts, isEmpty, reason: 'nothing is settled yet');
    });

    test('a repeat with both copies circled is flagged', () {
      final game = NumberCrossGame.fromGrid(
        grid,
        rowTargets: [5, 10, 9],
        colTargets: [12, 8, 8],
      );
      game.toggleCircle(0, 0);
      game.toggleCircle(0, 1);

      expect(game.conflicts, containsAll([(0, 0), (0, 1)]));
    });

    test('a repeat left in a line that meets its sum is flagged', () {
      final game = NumberCrossGame.fromGrid(
        grid,
        rowTargets: [8, 10, 9],
        colTargets: [12, 8, 8],
      );
      game.toggleCross(0, 2); // row 0 now 4 + 4 = 8, its target

      expect(game.conflicts, containsAll([(0, 0), (0, 1)]));
    });
  });

  group('the solver', () {
    test('agrees with brute force on small random puzzles', () {
      final random = Random(5);
      var withAnswers = 0;
      for (var t = 0; t < 40; t++) {
        final g = [
          for (var r = 0; r < 4; r++)
            [for (var c = 0; c < 4; c++) 1 + random.nextInt(6)],
        ];
        // Targets from a random keep-set, so most puzzles have answers.
        final keep = [
          for (var r = 0; r < 4; r++)
            [for (var c = 0; c < 4; c++) random.nextBool()],
        ];
        final rt = [
          for (var r = 0; r < 4; r++)
            [
              for (var c = 0; c < 4; c++)
                if (keep[r][c]) g[r][c],
            ].fold(0, (a, b) => a + b),
        ];
        final ct = [
          for (var c = 0; c < 4; c++)
            [
              for (var r = 0; r < 4; r++)
                if (keep[r][c]) g[r][c],
            ].fold(0, (a, b) => a + b),
        ];
        final brute = _brute(g, rt, ct);
        final game = NumberCrossGame.fromGrid(
          g,
          rowTargets: rt,
          colTargets: ct,
        );
        expect(game.countSolutions(limit: 1000), brute, reason: '$g $rt $ct');
        if (brute > 0) withAnswers++;
      }
      expect(
        withAnswers,
        greaterThanOrEqualTo(5),
        reason: 'both outcomes exercised',
      );
    });
  });

  group('dealing', () {
    test('every deal has exactly one answer, and it obeys the rules', () {
      for (final d in Difficulty.values) {
        for (var seed = 0; seed < 8; seed++) {
          final game = NumberCrossGame(difficulty: d, random: Random(seed));
          expect(game.size, d.size);
          expect(game.countSolutions(limit: 3), 1, reason: '$d $seed');
          expect(game.isSolved, isFalse, reason: 'not solved at the start');
          game.fillFromAnswer();
          expect(game.isSolved, isTrue, reason: '$d $seed');
        }
      }
    });

    test('the no-repeats rule does real work: deals contain repeats', () {
      var withRepeats = 0;
      for (var seed = 0; seed < 10; seed++) {
        final game = NumberCrossGame(
          difficulty: Difficulty.medium,
          random: Random(seed),
        );
        if (game.repeats.isNotEmpty) withRepeats++;
      }
      expect(withRepeats, 10);
    });

    test('every row and column keeps something', () {
      final game = NumberCrossGame(
        difficulty: Difficulty.hard,
        random: Random(3),
      );
      for (var i = 0; i < game.size; i++) {
        expect(game.rowTarget(i), greaterThan(0));
        expect(game.colTarget(i), greaterThan(0));
      }
    });

    test('the same seed deals the same puzzle', () {
      final a = NumberCrossGame(random: Random(7));
      final b = NumberCrossGame(random: Random(7));
      for (var r = 0; r < a.size; r++) {
        for (var c = 0; c < a.size; c++) {
          expect(a.numberAt(r, c), b.numberAt(r, c));
        }
      }
    });
  });

  group('hints', () {
    test('hints fix wrong crosses first, then solve the puzzle', () {
      final game = NumberCrossGame(
        difficulty: Difficulty.medium,
        random: Random(2),
      );
      final keep = [
        for (var r = 0; r < game.size; r++)
          for (var c = 0; c < game.size; c++)
            if (game.answerKeeps(r, c)) (r, c),
      ].first;
      game.toggleCross(keep.$1, keep.$2); // a wrong cross

      expect(game.hint(), keep);
      expect(game.markAt(keep.$1, keep.$2), Mark.circled);
      for (var i = 0; i < 60 && !game.isSolved; i++) {
        game.hint();
      }
      expect(game.isSolved, isTrue);
    });
  });
}
