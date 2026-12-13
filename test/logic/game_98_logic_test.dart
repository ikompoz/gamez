// Logic tests for Reaction Time.
//
// The shipped game ran five rounds, silently restarted on an early tap
// and timed from asking for green rather than showing it. These tests
// drive the real module: rounds, false starts and the summary.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_98_reaction_time/logic.dart';

/// Plays one clean round reacting in [ms].
void _round(ReactionSession s, int ms, {int at = 0}) {
  s.tap(at); // begin
  s.go(at + 2000);
  s.tap(at + 2000 + ms);
}

void main() {
  test('the first tap starts the wait', () {
    final s = ReactionSession();

    expect(s.phase, ReactionPhase.idle);
    expect(s.tap(0), ReactionPhase.waiting);
  });

  test('a tap after green records the time', () {
    final s = ReactionSession()..tap(0);
    s.go(3000);

    expect(s.tap(3245), ReactionPhase.result);
    expect(s.times, [245]);
    expect(s.last, 245);
  });

  test('a tap before green is a false start, and the round runs again', () {
    final s = ReactionSession()..tap(0);

    expect(s.tap(800), ReactionPhase.tooSoon);
    expect(s.falseStarts, 1);
    expect(s.times, isEmpty);
    expect(s.tap(900), ReactionPhase.waiting);
  });

  test('a tap too quick to be a reaction is a false start', () {
    final s = ReactionSession()..tap(0);
    s.go(2000);

    expect(s.tap(2000 + ReactionSession.minHumanMs - 1), ReactionPhase.tooSoon);
    expect(s.times, isEmpty);
    s.tap(3000);
    s.go(5000);
    expect(s.tap(5000 + ReactionSession.minHumanMs), ReactionPhase.result);
  });

  test('green only counts while waiting', () {
    final s = ReactionSession();

    s.go(100);
    expect(s.phase, ReactionPhase.idle);
  });

  test('ten rounds, then done', () {
    final s = ReactionSession();
    for (var k = 0; k < 9; k++) {
      _round(s, 200 + 10 * k, at: k * 10000);
      expect(s.phase, ReactionPhase.result);
    }
    _round(s, 300, at: 90000);

    expect(s.phase, ReactionPhase.done);
    expect(s.times.length, ReactionSession.rounds);
    expect(s.tap(200000), ReactionPhase.done);
  });

  test('average, fastest and slowest', () {
    final s = ReactionSession();
    for (final ms in [200, 250, 300]) {
      _round(s, ms, at: ms * 100);
    }

    expect(s.average, 250);
    expect(s.fastest, 200);
    expect(s.slowest, 300);
    expect(ReactionSession().average, isNull);
  });

  test('waits are random and within bounds', () {
    final r = Random(1);
    final waits = [for (var t = 0; t < 500; t++) ReactionSession.delay(r)];

    expect(waits.every((w) => w >= 1500 && w <= 4500), isTrue);
    expect(waits.toSet().length, greaterThan(300));
  });
}
