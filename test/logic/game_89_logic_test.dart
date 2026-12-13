// Logic tests for Euler Path.
//
// The shipped game cycled three fixed drawings, two of which had four odd
// dots and so no path at all, and its undo never gave the line back.
// These tests drive the real module.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_89_graph_puzzle/logic.dart';

EulerGraph _graph(int dots, List<(int, int)> lines) => EulerGraph(
  dots: [for (var i = 0; i < dots; i++) (i % 2 * 1.0, i ~/ 2 * 1.0)],
  lines: lines,
  rows: (dots + 1) ~/ 2,
  cols: 2,
);

// A square with one diagonal:
//   0 — 1
//   | \ |
//   2 — 3
// Dots 0 and 3 have three lines each; 1 and 2 have two.
EulerGraph _square() => _graph(4, [(0, 1), (1, 3), (3, 2), (2, 0), (0, 3)]);

// The first of the shipped drawings: four odd dots.
EulerGraph _oldFirst() => _graph(5, [
  (0, 1), (0, 2), (0, 4), (1, 3), (1, 4), (2, 3), (2, 4), (3, 4), //
]);

bool _cross(
  (double, double) a,
  (double, double) b,
  (double, double) c,
  (double, double) d,
) {
  double orient((double, double) p, (double, double) q, (double, double) r) =>
      (q.$1 - p.$1) * (r.$2 - p.$2) - (q.$2 - p.$2) * (r.$1 - p.$1);
  final d1 = orient(c, d, a), d2 = orient(c, d, b);
  final d3 = orient(a, b, c), d4 = orient(a, b, d);
  return d1 * d2 < 0 && d3 * d4 < 0;
}

void main() {
  group('drawings', () {
    test('counts the lines at each dot', () {
      final g = _square();

      expect(g.degree, [3, 2, 2, 3]);
      expect(g.oddDots, [0, 3]);
      expect(g.lineBetween(3, 0), 4);
      expect(g.lineBetween(1, 2), isNull);
    });

    test('with two odd dots a trace must start at one of them', () {
      expect(_square().startDots, [0, 3]);
      expect(_square().hasEulerPath, isTrue);
    });

    test('with no odd dots a trace can start anywhere', () {
      final triangle = _graph(3, [(0, 1), (1, 2), (2, 0)]);

      expect(triangle.oddDots, isEmpty);
      expect(triangle.startDots, [0, 1, 2]);
      expect(triangle.hasEulerPath, isTrue);
    });

    test('four odd dots: no single stroke draws it', () {
      expect(_oldFirst().oddDots.length, 4);
      expect(_oldFirst().hasEulerPath, isFalse);
    });

    test('two separate pieces: no single stroke draws it', () {
      final two = _graph(6, [(0, 1), (1, 2), (2, 0), (3, 4), (4, 5), (5, 3)]);

      expect(two.oddDots, isEmpty);
      expect(two.hasEulerPath, isFalse);
    });
  });

  group('dealing', () {
    for (final d in EulerDifficulty.values) {
      test('${d.label}: ${d.lines} lines, one stroke draws them', () {
        for (var seed = 0; seed < 25; seed++) {
          final g = makeDrawing(d, seed);
          expect(g.lines.length, d.lines);
          expect(g.hasEulerPath, isTrue, reason: 'seed $seed');
          expect(g.degree.every((n) => n > 0), isTrue);
          final keys = {for (final (a, b) in g.lines) a < b ? (a, b) : (b, a)};
          expect(keys.length, g.lines.length, reason: 'no doubled line');
        }
      });
    }

    test('dots sit near lattice points and lines join neighbours', () {
      for (var seed = 0; seed < 25; seed++) {
        final g = makeDrawing(EulerDifficulty.hard, seed);
        for (final (x, y) in g.dots) {
          expect((x - x.round()).abs(), lessThanOrEqualTo(0.15));
          expect((y - y.round()).abs(), lessThanOrEqualTo(0.15));
          expect(x.round(), inInclusiveRange(0, g.cols - 1));
          expect(y.round(), inInclusiveRange(0, g.rows - 1));
        }
        for (final (a, b) in g.lines) {
          final dx = (g.dots[a].$1.round() - g.dots[b].$1.round()).abs();
          final dy = (g.dots[a].$2.round() - g.dots[b].$2.round()).abs();
          expect(max(dx, dy), 1);
        }
      }
    });

    test('no two lines cross', () {
      for (var seed = 0; seed < 25; seed++) {
        final g = makeDrawing(EulerDifficulty.hard, seed);
        for (var i = 0; i < g.lines.length; i++) {
          for (var j = i + 1; j < g.lines.length; j++) {
            final (a, b) = g.lines[i];
            final (c, d) = g.lines[j];
            expect(
              _cross(g.dots[a], g.dots[b], g.dots[c], g.dots[d]),
              isFalse,
              reason: 'seed $seed lines $i and $j',
            );
          }
        }
      }
    });

    test('the same seed deals the same drawing', () {
      final a = makeDrawing(EulerDifficulty.medium, 9);
      final b = makeDrawing(EulerDifficulty.medium, 9);

      expect(a.lines, b.lines);
      expect(a.dots, b.dots);
    });
  });

  group('tracing', () {
    test('the pen goes down on any dot with a line, once', () {
      final game = EulerGame(_square());

      expect(game.start(1), isTrue);
      expect(game.start(0), isFalse);
      expect(game.pen, 1);
    });

    test('the pen moves only along an unused line', () {
      final game = EulerGame(_square())..start(0);

      expect(game.reachable.toSet(), {1, 2, 3});
      expect(game.move(1), isTrue);
      expect(game.move(2), isFalse, reason: 'no line from 1 to 2');
      expect(game.move(0), isFalse, reason: 'that line is drawn');
      expect(game.reachable, [3]);
      expect(game.linesLeft, 4);
    });

    test('undo gives the line back', () {
      final game = EulerGame(_square())
        ..start(0)
        ..move(1);

      expect(game.undo(), isTrue);
      expect(game.pen, 0);
      expect(game.isUsed(0), isFalse);
      expect(game.move(1), isTrue, reason: 'the line can be drawn again');
    });

    test('undo past the first line lifts the pen', () {
      final game = EulerGame(_square())..start(0);

      expect(game.undo(), isTrue);
      expect(game.started, isFalse);
      expect(game.undo(), isFalse);
    });

    test('a full stroke from an odd dot completes the drawing', () {
      final game = EulerGame(_square())..start(0);
      for (final dot in [1, 3, 2, 0, 3]) {
        expect(game.move(dot), isTrue);
        expect(game.canFinish, isTrue);
      }

      expect(game.isComplete, isTrue);
      expect(game.trail, [0, 1, 3, 2, 0, 3]);
      expect(game.reachable, isEmpty);
    });

    test('starting on an even dot cannot finish', () {
      final game = EulerGame(_square())..start(1);

      expect(game.canFinish, isFalse);
    });

    test('cutting off lines not yet drawn cannot finish', () {
      // A triangle 0–1–2 with a tail 2–3–4. Leaving the triangle by the
      // tail before drawing it cuts the triangle off.
      final g = _graph(5, [(0, 1), (1, 2), (2, 0), (2, 3), (3, 4)]);
      final game = EulerGame(g)..start(4);
      game
        ..move(3)
        ..move(2)
        ..move(0);

      expect(game.canFinish, isTrue);
      final bad = EulerGame(g)..start(2);
      bad.move(3);
      expect(bad.canFinish, isFalse, reason: 'the triangle is cut off');
    });

    test('stuck: no line at the pen, lines elsewhere', () {
      final g = _graph(5, [(0, 1), (1, 2), (2, 0), (2, 3), (3, 4)]);
      final game = EulerGame(g)
        ..start(2)
        ..move(3)
        ..move(4);

      expect(game.isStuck, isTrue);
      expect(game.isComplete, isFalse);
    });

    test('lines left at a dot', () {
      final game = EulerGame(_square())
        ..start(0)
        ..move(3);

      expect(game.linesLeftAt(0), 2);
      expect(game.linesLeftAt(3), 2);
      expect(game.linesLeftAt(1), 2);
    });

    test('reset wipes the drawing', () {
      final game = EulerGame(_square())
        ..start(0)
        ..move(1);

      game.reset();
      expect(game.started, isFalse);
      expect(game.linesLeft, 5);
      expect(game.isUsed(0), isFalse);
    });
  });

  group('hints', () {
    test('the first hint puts the pen on an odd dot', () {
      for (var s = 0; s < 10; s++) {
        final game = EulerGame(_square(), random: Random(s));
        expect([0, 3], contains(game.hint()));
      }
    });

    test('hints never cut the drawing off', () {
      final g = _graph(5, [(0, 1), (1, 2), (2, 0), (2, 3), (3, 4)]);
      for (var s = 0; s < 10; s++) {
        final game = EulerGame(g, random: Random(s))..start(2);
        // From 2 the bridge to 3 must wait until the triangle is drawn.
        expect(game.hint(), isNot(3));
      }
    });

    test('no hint once it cannot be finished, or when done', () {
      final stuck = EulerGame(_square())..start(1);
      expect(stuck.hint(), isNull);

      final done = EulerGame(_square())..start(0);
      for (final dot in [1, 3, 2, 0, 3]) {
        done.move(dot);
      }
      expect(done.hint(), isNull);
    });

    test('hints alone draw every dealt drawing', () {
      for (final d in EulerDifficulty.values) {
        for (var seed = 0; seed < 10; seed++) {
          final game = EulerGame(makeDrawing(d, seed), random: Random(seed));
          var guard = 0;
          while (game.hint() != null) {
            expect(++guard, lessThanOrEqualTo(d.lines + 1));
          }
          expect(game.isComplete, isTrue, reason: '${d.name} $seed');
        }
      }
    });
  });
}
