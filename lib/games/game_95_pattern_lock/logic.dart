/// Pure Pattern Lock logic — no Flutter dependencies.
///
/// A lock pattern is drawn on a 3×3 grid of dots, shown for a moment, then
/// hidden; the player draws it again from memory. Patterns follow the
/// usual lock rule: a line cannot jump over a dot not yet used — passing
/// over it joins it in.
///
/// Dots are numbered 0–8, row by row.
///
/// The version this replaces flashed dots one at a time with no lines and
/// no lock rule — a Simon game on nine dots. Patterns stopped growing at
/// nine dots while the level kept rising, and its Restart started a second
/// playback alongside the one still running.
library;

import 'dart:math';

/// The dot halfway between [a] and [b], if the line from one to the other
/// passes over one.
int? between(int a, int b) {
  final ar = a ~/ 3, ac = a % 3, br = b ~/ 3, bc = b % 3;
  if ((ar + br).isOdd || (ac + bc).isOdd) return null;
  final m = (ar + br) ~/ 2 * 3 + (ac + bc) ~/ 2;
  return m == a || m == b ? null : m;
}

/// Whether [dots] is a pattern: distinct dots, no line jumping an unused
/// dot.
bool isValidPattern(List<int> dots) {
  final seen = <int>{};
  for (var i = 0; i < dots.length; i++) {
    final d = dots[i];
    if (d < 0 || d > 8 || !seen.add(d)) return false;
    if (i > 0) {
      final m = between(dots[i - 1], d);
      if (m != null && !seen.contains(m)) return false;
    }
  }
  return true;
}

/// Dots that may come next after [dots].
List<int> nextDots(List<int> dots) {
  final seen = dots.toSet();
  return [
    for (var d = 0; d < 9; d++)
      if (!seen.contains(d) &&
          (dots.isEmpty ||
              between(dots.last, d) == null ||
              seen.contains(between(dots.last, d))))
        d,
  ];
}

/// Counts the patterns of exactly [length] dots.
int countPatterns(int length) {
  var n = 0;
  void walk(List<int> dots) {
    if (dots.length == length) {
      n++;
      return;
    }
    for (final d in nextDots(dots)) {
      walk([...dots, d]);
    }
  }

  walk([]);
  return n;
}

/// A random pattern of [length] dots (4–9).
List<int> randomPattern(Random random, int length) {
  while (true) {
    final dots = <int>[];
    while (dots.length < length) {
      final options = nextDots(dots);
      if (options.isEmpty) break;
      dots.add(options[random.nextInt(options.length)]);
    }
    if (dots.length == length) return dots;
  }
}

/// A pattern being drawn: touching a dot joins it, after any unused dot
/// the line passes over.
class PatternDraw {
  final List<int> _dots = [];

  List<int> get dots => List.unmodifiable(_dots);
  bool get isEmpty => _dots.isEmpty;

  /// Joins [dot]; returns the dots added (none if already used).
  List<int> touch(int dot) {
    if (_dots.contains(dot)) return const [];
    final added = <int>[];
    if (_dots.isNotEmpty) {
      final m = between(_dots.last, dot);
      if (m != null && !_dots.contains(m)) {
        _dots.add(m);
        added.add(m);
      }
    }
    _dots.add(dot);
    added.add(dot);
    return added;
  }

  void clear() => _dots.clear();
}

/// The pattern length for a run that has scored [score].
int lengthFor(int score) => min(9, 4 + score ~/ 2);

/// A run: patterns grow by one dot every two right answers, up to nine; a
/// wrong one costs a life.
class LockRun {
  static const int lives = 3;

  final Random _random;
  late List<int> pattern;
  int score = 0;
  int livesLeft = lives;

  /// Whether the current pattern has been answered, and how.
  bool? lastRight;

  LockRun({Random? random}) : _random = random ?? Random() {
    pattern = randomPattern(_random, lengthFor(0));
  }

  bool get answered => lastRight != null;
  bool get isOver => livesLeft == 0;

  /// Judges a drawn pattern against the shown one.
  bool submit(List<int> drawn) {
    if (answered || isOver) return lastRight ?? false;
    final right =
        drawn.length == pattern.length &&
        List.generate(
          drawn.length,
          (i) => drawn[i] == pattern[i],
        ).every((x) => x);
    lastRight = right;
    if (right) {
      score++;
    } else {
      livesLeft--;
    }
    return right;
  }

  /// Deals the next pattern.
  bool next() {
    if (!answered || isOver) return false;
    lastRight = null;
    pattern = randomPattern(_random, lengthFor(score));
    return true;
  }
}
