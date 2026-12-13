// Logic tests for Laser Box.
//
// The shipped game was not a black box: its mirrors were drawn on the
// board, and the player added more of their own until two hand-written
// entry/exit pairs came true — with only the drawn mirrors, all six of
// those pairs failed. These tests drive the real engine: tracing, firing,
// marking, and a check judged by how the box behaves.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_81_laser_logic/logic.dart';

void main() {
  group('tracing', () {
    test('an empty box sends a laser straight across', () {
      expect(trace(4, const {}, (0, 2)), (2, 2));
      expect(trace(4, const {}, (3, 1)), (1, 1));
    });

    test('a mirror turns the laser', () {
      // Down column 1 into a / at (2, 1): turns left, out on the left.
      expect(trace(4, {(2, 1): Mirror.slash}, (0, 1)), (3, 2));
      // Into a \ instead: turns right, out on the right.
      expect(trace(4, {(2, 1): Mirror.backslash}, (0, 1)), (1, 2));
    });

    test('a mirror on the entry square turns the laser out another side', () {
      expect(trace(3, {(0, 0): Mirror.slash}, (3, 0)), (0, 0));
    });

    test('a laser never comes back out where it went in', () {
      // It would have to reverse along its own lane, a half turn no
      // mirror makes — so the screen has no "came back" case to show.
      final random = Random(9);
      for (var t = 0; t < 100; t++) {
        final mirrors = {
          for (var k = 0; k < 8; k++)
            (random.nextInt(5), random.nextInt(5)): random.nextBool()
                ? Mirror.slash
                : Mirror.backslash,
        };
        for (final p in portsOf(5)) {
          expect(trace(5, mirrors, p), isNot(p));
        }
      }
    });

    test('paths run backwards: what goes in at A out at B goes in at B '
        'out at A', () {
      final random = Random(3);
      for (var t = 0; t < 50; t++) {
        final mirrors = {
          for (var k = 0; k < 6; k++)
            (random.nextInt(6), random.nextInt(6)): random.nextBool()
                ? Mirror.slash
                : Mirror.backslash,
        };
        for (final p in portsOf(6)) {
          final out = trace(6, mirrors, p);
          expect(trace(6, mirrors, out), p);
        }
      }
    });

    test('every port is listed once', () {
      expect(portsOf(5).length, 20);
      expect(portsOf(5).toSet().length, 20);
    });
  });

  group('firing', () {
    test('a shot reports its exit and counts towards the score', () {
      final game = LaserBoxGame.withMirrors(4, {(2, 1): Mirror.slash});
      final shot = game.fire((0, 1))!;

      expect(shot.exit, (3, 2));
      expect(game.score, 1);
    });

    test('firing a used port again is free', () {
      final game = LaserBoxGame.withMirrors(4, {(2, 1): Mirror.slash});
      game.fire((0, 1));

      game.fire((0, 1));
      game.fire((3, 2)); // the first shot's exit: the same path backwards
      expect(game.shots.length, 1);
      expect(game.score, 1);
    });
  });

  group('checking', () {
    test('the right mirrors solve it', () {
      final game = LaserBoxGame.withMirrors(4, {(2, 1): Mirror.slash});
      game.cycleMark(2, 1);

      expect(game.check(), isTrue);
      expect(game.isSolved, isTrue);
      expect(game.wrongChecks, 0);
    });

    test('a wrong check costs and says how many lasers differ', () {
      final game = LaserBoxGame.withMirrors(4, {(2, 1): Mirror.slash});
      game.cycleMark(2, 2);

      expect(game.disagreements, isNotEmpty);
      expect(game.check(), isFalse);
      expect(game.score, LaserBoxGame.wrongCheckCost);
    });

    test('a box no laser could tell apart is also right', () {
      // Found by search: in this box the mirror at (4, 2) changes where no
      // laser comes out, so marks without it behave identically. Over 2000
      // random dense 5×5 boxes, 258 had such a mirror — a check that
      // compared squares would refuse a correct deduction one time in
      // eight.
      final hidden = {
        (4, 2): Mirror.backslash,
        (4, 0): Mirror.backslash,
        (3, 4): Mirror.backslash,
        (1, 4): Mirror.backslash,
        (3, 2): Mirror.slash,
        (4, 4): Mirror.slash,
        (0, 3): Mirror.slash,
        (1, 2): Mirror.slash,
        (1, 1): Mirror.backslash,
      };
      final game = LaserBoxGame.withMirrors(5, hidden);
      for (final MapEntry(:key, :value) in hidden.entries) {
        if (key == (4, 2)) continue;
        while (game.markAt(key.$1, key.$2) != value) {
          game.cycleMark(key.$1, key.$2);
        }
      }

      expect(game.markAt(4, 2), isNull, reason: 'a square left unmarked');
      expect(game.check(), isTrue);
    });

    test('marks cycle /, \\, none', () {
      final game = LaserBoxGame.withMirrors(3, const {});
      game.cycleMark(1, 1);
      expect(game.markAt(1, 1), Mirror.slash);
      game.cycleMark(1, 1);
      expect(game.markAt(1, 1), Mirror.backslash);
      game.cycleMark(1, 1);
      expect(game.markAt(1, 1), isNull);
    });
  });

  group('dealing', () {
    test('each size hides its number of mirrors', () {
      for (final d in Difficulty.values) {
        final game = LaserBoxGame(difficulty: d, random: Random(1));
        expect(game.size, d.size);
        expect(game.mirrorCount, d.mirrors);
        expect(game.shots, isEmpty);
      }
    });

    test('the same seed hides the same mirrors', () {
      final a = LaserBoxGame(random: Random(5));
      final b = LaserBoxGame(random: Random(5));
      expect(a.hidden, b.hidden);
    });

    test('hints reveal the box mirror by mirror', () {
      final game = LaserBoxGame(
        difficulty: Difficulty.medium,
        random: Random(2),
      );
      game.cycleMark(0, 0); // perhaps wrong
      for (var i = 0; i < 20 && !game.check(); i++) {
        game.hint();
      }
      expect(game.isSolved, isTrue);
    });

    test('restart clears shots and marks', () {
      final game = LaserBoxGame(random: Random(6));
      game.fire((0, 0));
      game.cycleMark(1, 1);
      game.restart();

      expect(game.shots, isEmpty);
      expect(game.markCount, 0);
      expect(game.score, 0);
    });
  });
}
