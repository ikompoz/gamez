// Logic tests for Pattern Lock.
//
// The shipped game flashed dots one at a time with no lines and no lock
// rule, and its patterns stopped growing at nine dots while the level
// kept rising. These tests drive the real module.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_95_pattern_lock/logic.dart';

void main() {
  group('the lock rule', () {
    test('lines across a row, column or diagonal pass a middle dot', () {
      expect(between(0, 2), 1);
      expect(between(6, 8), 7);
      expect(between(0, 6), 3);
      expect(between(1, 7), 4);
      expect(between(0, 8), 4);
      expect(between(2, 6), 4);
      expect(between(3, 5), 4);
    });

    test('neighbours and knight-like lines pass none', () {
      expect(between(0, 1), isNull);
      expect(between(0, 4), isNull);
      expect(between(0, 5), isNull);
      expect(between(0, 7), isNull);
      expect(between(4, 4), isNull);
    });

    test('a line may not jump an unused dot', () {
      expect(isValidPattern([0, 2]), isFalse);
      expect(isValidPattern([1, 0, 2]), isTrue);
      expect(isValidPattern([0, 8, 4]), isFalse);
      expect(isValidPattern([4, 0, 8]), isTrue);
      expect(isValidPattern([0, 5, 6]), isTrue);
      expect(isValidPattern([0, 1, 0]), isFalse);
    });

    test('what may come next', () {
      expect(nextDots([]), List.generate(9, (i) => i));
      expect(nextDots([0]), [1, 3, 4, 5, 7]);
      // From 0 with 4 used: 8 opens up, but 2 and 6 still need 1 and 3.
      expect(nextDots([4, 0]), [1, 3, 5, 7, 8]);
    });

    test('pattern counts match the known figures', () {
      expect(
        [for (var l = 4; l <= 9; l++) countPatterns(l)],
        [1624, 7152, 26016, 72912, 140704, 140704],
      );
    });
  });

  group('patterns', () {
    test('random patterns follow the rule at every length', () {
      final r = Random(1);
      for (var l = 4; l <= 9; l++) {
        for (var t = 0; t < 50; t++) {
          final p = randomPattern(r, l);
          expect(p.length, l);
          expect(isValidPattern(p), isTrue, reason: '$p');
        }
      }
    });

    test('and vary', () {
      final r = Random(2);
      final seen = {for (var t = 0; t < 50; t++) randomPattern(r, 5).join()};
      expect(seen.length, greaterThan(45));
    });
  });

  group('drawing', () {
    test('touching dots joins them in order', () {
      final d = PatternDraw();

      expect(d.touch(3), [3]);
      expect(d.touch(4), [4]);
      expect(d.dots, [3, 4]);
    });

    test('passing over an unused dot joins it in', () {
      final d = PatternDraw()..touch(0);

      expect(d.touch(8), [4, 8]);
      expect(d.dots, [0, 4, 8]);
      expect(isValidPattern(d.dots), isTrue);
    });

    test('passing over a used dot does not', () {
      final d = PatternDraw()
        ..touch(4)
        ..touch(0);

      expect(d.touch(8), [8]);
      expect(d.dots, [4, 0, 8]);
    });

    test('a used dot is not joined again', () {
      final d = PatternDraw()
        ..touch(0)
        ..touch(1);

      expect(d.touch(0), isEmpty);
      d.clear();
      expect(d.isEmpty, isTrue);
    });
  });

  group('a run', () {
    test('patterns grow by one every two right answers, up to nine', () {
      expect(lengthFor(0), 4);
      expect(lengthFor(1), 4);
      expect(lengthFor(2), 5);
      expect(lengthFor(9), 8);
      expect(lengthFor(10), 9);
      expect(lengthFor(40), 9);
    });

    test('a right pattern scores and the next one grows', () {
      final run = LockRun(random: Random(3));
      for (var k = 0; k < 2; k++) {
        expect(run.submit(run.pattern), isTrue);
        run.next();
      }

      expect(run.score, 2);
      expect(run.pattern.length, 5);
    });

    test('a wrong pattern costs a life; three end the run', () {
      final run = LockRun(random: Random(4));
      for (var k = 0; k < 3; k++) {
        expect(run.submit(run.pattern.reversed.toList()..add(9)), isFalse);
        run.next();
      }

      expect(run.livesLeft, 0);
      expect(run.isOver, isTrue);
      expect(run.next(), isFalse);
    });

    test('a pattern is judged once', () {
      final run = LockRun(random: Random(5));

      run.submit(run.pattern);
      run.submit([0]);
      expect(run.score, 1);
      expect(run.livesLeft, 3);
    });

    test('next waits for an answer', () {
      final run = LockRun(random: Random(6));
      final before = run.pattern;

      expect(run.next(), isFalse);
      expect(run.pattern, before);
    });
  });
}
