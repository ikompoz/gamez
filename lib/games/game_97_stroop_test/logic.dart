/// Pure Stroop Challenge logic — no Flutter dependencies.
///
/// A colour word is shown printed in a colour. Name the ink, not the
/// word, by tapping a button labelled with a colour name — so reading
/// the word gets in the way, which is the Stroop effect. A session lasts
/// [StroopSession.seconds] seconds; a wrong answer costs
/// [StroopSession.penalty] of them.
///
/// The version this replaces answered with plain colour swatches, so the
/// task was matching a colour to a colour and the word never competed.
/// Every word was printed in a different ink, so the colour the word
/// named could always be ruled out. It gave ten fresh seconds for every
/// question, and kept its best under a key outside the naming scheme.
library;

import 'dart:math';

enum InkColour {
  red('RED'),
  blue('BLUE'),
  green('GREEN'),
  yellow('YELLOW');

  final String word;
  const InkColour(this.word);
}

/// One word in one ink.
class StroopTrial {
  final InkColour word;
  final InkColour ink;

  const StroopTrial(this.word, this.ink);

  /// Whether the word names its own ink.
  bool get congruent => word == ink;
}

/// Share of trials whose word names its own ink.
const double kCongruentShare = 0.25;

/// A trial: a quarter match, the rest do not; never the same word or the
/// same ink twice running.
StroopTrial nextTrial(Random random, [StroopTrial? previous]) {
  while (true) {
    final word = InkColour.values[random.nextInt(InkColour.values.length)];
    final ink = random.nextDouble() < kCongruentShare
        ? word
        : ([...InkColour.values]
            ..remove(word))[random.nextInt(InkColour.values.length - 1)];
    if (previous != null && (word == previous.word || ink == previous.ink)) {
      continue;
    }
    return StroopTrial(word, ink);
  }
}

/// A timed session.
class StroopSession {
  static const int seconds = 45;
  static const int penalty = 2;

  final Random _random;
  late StroopTrial trial;

  /// Milliseconds used, penalties included.
  int _used = 0;

  /// When the current trial appeared, in milliseconds of play.
  int _shownAt = 0;
  int _played = 0;

  int score = 0;
  int streak = 0;
  int bestStreak = 0;
  int mistakes = 0;

  /// Response times of right answers, by whether the trial matched.
  final List<int> congruentTimes = [];
  final List<int> incongruentTimes = [];

  StroopSession({Random? random}) : _random = random ?? Random() {
    trial = nextTrial(_random);
  }

  int get msLeft => max(0, seconds * 1000 - _used);
  bool get isOver => msLeft == 0;

  /// Lets [ms] milliseconds pass.
  void elapse(int ms) {
    if (isOver) return;
    _used += ms;
    _played += ms;
  }

  /// Answers the current trial with [ink]; returns whether it was right,
  /// or null once the session is over.
  bool? answer(InkColour ink) {
    if (isOver) return null;
    final right = ink == trial.ink;
    if (right) {
      score++;
      streak++;
      bestStreak = max(bestStreak, streak);
      (trial.congruent ? congruentTimes : incongruentTimes).add(
        _played - _shownAt,
      );
    } else {
      mistakes++;
      streak = 0;
      _used += penalty * 1000;
    }
    trial = nextTrial(_random, trial);
    _shownAt = _played;
    return right;
  }

  static double? _mean(List<int> xs) =>
      xs.isEmpty ? null : xs.reduce((a, b) => a + b) / xs.length;

  /// How much slower right answers were when the word did not match its
  /// ink, in milliseconds; null without both kinds.
  double? get stroopEffect {
    final c = _mean(congruentTimes), i = _mean(incongruentTimes);
    return c == null || i == null ? null : i - c;
  }
}
