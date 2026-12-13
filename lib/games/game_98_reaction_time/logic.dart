/// Pure Reaction Time logic — no Flutter dependencies.
///
/// Wait for the screen to turn green, then tap as fast as you can. Ten
/// rounds; the average is the score. A tap before green — or within
/// [ReactionSession.minHumanMs] of it, faster than anyone can react, so
/// a guess — is a false start and the round is run again.
///
/// Times are given in milliseconds by the caller, so the screen can stamp
/// the moment green is actually drawn.
///
/// The version this replaces ran five rounds, not the ten its brief asks
/// for, silently restarted the round on an early tap, and timed from the
/// moment it asked for green rather than when green was drawn.
library;

import 'dart:math';

enum ReactionPhase { idle, waiting, go, result, tooSoon, done }

class ReactionSession {
  static const int rounds = 10;
  static const int minHumanMs = 100;
  static const int minDelayMs = 1500;
  static const int maxDelayMs = 4500;

  final List<int> times = [];
  int falseStarts = 0;
  ReactionPhase phase = ReactionPhase.idle;
  int? _goAt;

  /// The last time recorded.
  int? get last => times.isEmpty ? null : times.last;

  /// A random wait before green.
  static int delay(Random random) =>
      minDelayMs + random.nextInt(maxDelayMs - minDelayMs + 1);

  /// Starts a round's wait for green.
  void begin() {
    if (phase == ReactionPhase.done) return;
    phase = ReactionPhase.waiting;
    _goAt = null;
  }

  /// Green appeared at [atMs].
  void go(int atMs) {
    if (phase != ReactionPhase.waiting) return;
    phase = ReactionPhase.go;
    _goAt = atMs;
  }

  /// A tap at [atMs]; returns the phase it leads to.
  ReactionPhase tap(int atMs) {
    switch (phase) {
      case ReactionPhase.waiting:
        falseStarts++;
        phase = ReactionPhase.tooSoon;
      case ReactionPhase.go:
        final rt = atMs - _goAt!;
        if (rt < minHumanMs) {
          falseStarts++;
          phase = ReactionPhase.tooSoon;
        } else {
          times.add(rt);
          phase = times.length >= rounds
              ? ReactionPhase.done
              : ReactionPhase.result;
        }
      case ReactionPhase.idle || ReactionPhase.result || ReactionPhase.tooSoon:
        begin();
      case ReactionPhase.done:
        break;
    }
    return phase;
  }

  int? get average => times.isEmpty
      ? null
      : (times.reduce((a, b) => a + b) / times.length).round();
  int? get fastest => times.isEmpty ? null : times.reduce(min);
  int? get slowest => times.isEmpty ? null : times.reduce(max);
}
