// Logic tests for Mental Rotation.
//
// The shipped game drew wrong options that could be the shape itself
// turned, and two of its shapes were mirror-symmetric: 57% of simulated
// rounds had more than one right option. These tests drive the real
// module.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_96_spatial_rotate/logic.dart';

// An L: three down and a foot to the right.
final Cells _l = {(0, 0), (1, 0), (2, 0), (2, 1)};
// A T, one of the shipped shapes: its mirror is itself.
final Cells _t = {(0, 1), (1, 0), (1, 1), (2, 1)};
// An S: a mirror image of Z, but the same after a half turn.
final Cells _s = {(0, 1), (0, 2), (1, 0), (1, 1)};

void main() {
  group('turning and flipping', () {
    test('a quarter turn clockwise', () {
      expect(keyOf(rotate(_l)), keyOf({(0, 0), (0, 1), (0, 2), (1, 0)}));
    });

    test('four turns, or two flips, bring it back', () {
      expect(keyOf(rotate(_l, 4)), keyOf(_l));
      expect(keyOf(mirror(mirror(_l))), keyOf(_l));
    });

    test('position does not matter', () {
      final moved = {for (final (r, c) in _l) (r + 3, c + 5)};
      expect(keyOf(moved), keyOf(_l));
      expect(sameTurned(_l, moved), isTrue);
    });

    test('an L flipped cannot be turned back into an L', () {
      expect(sameTurned(_l, mirror(_l)), isFalse);
      expect(isChiral(_l), isTrue);
    });

    test('the shipped T is its own mirror, so its "flip" was a turn', () {
      expect(isChiral(_t), isFalse);
      expect(sameTurned(_t, mirror(_t)), isTrue);
    });

    test('an S looks the same after a half turn', () {
      expect(isChiral(_s), isTrue);
      expect(hasNoTurnSymmetry(_s), isFalse);
      expect(hasNoTurnSymmetry(_l), isTrue);
    });
  });

  group('shapes', () {
    test(
      'random shapes are connected, chiral and look different at every turn',
      () {
        final r = Random(1);
        for (var size = 5; size <= 8; size++) {
          for (var t = 0; t < 30; t++) {
            final s = randomShape(r, size);
            expect(s.length, size);
            expect(isChiral(s), isTrue);
            expect(hasNoTurnSymmetry(s), isTrue);
            expect(keyOf(normalise(s)), keyOf(s));
          }
        }
      },
    );

    test('a near miss moves one square and matches no turn or flip', () {
      final r = Random(2);
      for (var t = 0; t < 50; t++) {
        final s = randomShape(r, 6);
        final m = nearMiss(r, s);
        if (m == null) continue;
        expect(m.length, 6);
        expect(sameTurned(s, m), isFalse);
        expect(sameTurned(mirror(s), m), isFalse);
      }
    });
  });

  group('rounds', () {
    test('exactly one option is the shape turned', () {
      for (var seed = 0; seed < 5; seed++) {
        final r = Random(seed);
        for (var i = 0; i < RotationRun.rounds; i++) {
          final x = makeRotationRound(r, i);
          expect(x.options.length, 4);
          final turned = [
            for (var k = 0; k < 4; k++)
              if (sameTurned(x.reference, x.options[k])) k,
          ];
          expect(turned, [x.answer]);
          expect(
            keyOf(x.options[x.answer]),
            keyOf(rotate(x.reference, x.quarters)),
          );
          expect(x.quarters, inInclusiveRange(1, 3));
          expect(x.options.map(keyOf).toSet().length, 4);
        }
      }
    });

    test('the turned option is never shown the same way up', () {
      final r = Random(3);
      for (var i = 0; i < 40; i++) {
        final x = makeRotationRound(r, i % 20);
        expect(keyOf(x.options[x.answer]), isNot(keyOf(x.reference)));
      }
    });

    test('shapes grow through a run', () {
      final r = Random(4);
      expect(makeRotationRound(r, 0).reference.length, 5);
      expect(makeRotationRound(r, 5).reference.length, 6);
      expect(makeRotationRound(r, 10).reference.length, 7);
      expect(makeRotationRound(r, 19).reference.length, 8);
    });

    test('near misses join the mirror images from the eighth round', () {
      int nearMisses(int index) {
        final r = Random(5);
        var n = 0;
        for (var t = 0; t < 30; t++) {
          final x = makeRotationRound(r, index);
          n += x.options
              .where(
                (o) =>
                    !sameTurned(x.reference, o) &&
                    !sameTurned(mirror(x.reference), o),
              )
              .length;
        }
        return n;
      }

      expect(nearMisses(3), 0);
      expect(nearMisses(12), greaterThan(0));
    });
  });

  group('a run', () {
    test('a right pick scores 10 plus the seconds left', () {
      final run = RotationRun(random: Random(1));

      expect(run.pick(run.current.answer, 6), 16);
      expect(run.score, 16);
      expect(run.right, 1);
      expect(run.pick(0, 6), isNull, reason: 'already answered');
    });

    test('a wrong pick or running out scores nothing', () {
      final run = RotationRun(random: Random(2));

      expect(run.pick((run.current.answer + 1) % 4, 9), 0);
      run.next();
      run.timeOut();
      expect(run.picked, -1);
      expect(run.score, 0);
      expect(run.pick(run.current.answer, 5), isNull);
    });

    test('twenty rounds make a run', () {
      final run = RotationRun(random: Random(3));
      var guard = 0;
      while (!run.isOver) {
        expect(++guard, lessThanOrEqualTo(RotationRun.rounds));
        run.pick(run.current.answer, 10);
        run.next();
      }

      expect(run.index, RotationRun.rounds - 1);
      expect(run.score, RotationRun.rounds * 20);
      expect(run.next(), isFalse);
    });

    test('next waits for a pick', () {
      final run = RotationRun(random: Random(4));

      expect(run.next(), isFalse);
      expect(run.index, 0);
    });
  });
}
