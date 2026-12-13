/// Pure Mental Rotation logic — no Flutter dependencies.
///
/// A shape made of squares is shown with four options. Exactly one is the
/// shape turned; the others are its mirror image, turned, or — later in a
/// run — a near miss with one square moved. Pick the turned one before
/// time runs out.
///
/// The version this replaces drew its wrong options from the same five
/// shapes, sometimes the reference itself turned, and two of the five
/// were the same T, its own mirror image, so its "mirror" was just a
/// turn: over 20,000
/// simulated rounds, 57% had more than one right option. It had no timer,
/// though the brief asks for timed rounds.
library;

import 'dart:math';

/// A shape: the squares it covers.
typedef Cells = Set<(int, int)>;

/// The shape moved so its top-left corner is at (0, 0), as a sorted key.
String keyOf(Cells cells) {
  final r0 = cells.map((c) => c.$1).reduce(min);
  final c0 = cells.map((c) => c.$2).reduce(min);
  final list = [for (final (r, c) in cells) (r - r0) * 100 + (c - c0)]..sort();
  return list.join(',');
}

/// Moves the shape so its top-left corner is at (0, 0).
Cells normalise(Cells cells) {
  final r0 = cells.map((c) => c.$1).reduce(min);
  final c0 = cells.map((c) => c.$2).reduce(min);
  return {for (final (r, c) in cells) (r - r0, c - c0)};
}

/// The shape turned a quarter clockwise, [times] times.
Cells rotate(Cells cells, [int times = 1]) {
  var out = cells;
  for (var k = 0; k < times % 4; k++) {
    out = {for (final (r, c) in out) (c, -r)};
  }
  return normalise(out);
}

/// The shape flipped left to right.
Cells mirror(Cells cells) => normalise({for (final (r, c) in cells) (r, -c)});

/// Whether [b] is [a] turned (by any quarter, including none).
bool sameTurned(Cells a, Cells b) {
  final kb = keyOf(b);
  for (var k = 0; k < 4; k++) {
    if (keyOf(rotate(a, k)) == kb) return true;
  }
  return false;
}

/// Whether the shape differs from its mirror image however it is turned.
bool isChiral(Cells cells) => !sameTurned(cells, mirror(cells));

/// Whether turning the shape changes how it looks, for every quarter.
bool hasNoTurnSymmetry(Cells cells) {
  final k = keyOf(cells);
  return [1, 2, 3].every((t) => keyOf(rotate(cells, t)) != k);
}

const List<(int, int)> _sides = [(-1, 0), (1, 0), (0, -1), (0, 1)];

/// A random connected shape of [size] squares that is chiral and looks
/// different at every turn.
Cells randomShape(Random random, int size) {
  while (true) {
    final cells = <(int, int)>{(0, 0)};
    while (cells.length < size) {
      final from = cells.elementAt(random.nextInt(cells.length));
      final (dr, dc) = _sides[random.nextInt(4)];
      cells.add((from.$1 + dr, from.$2 + dc));
    }
    final shape = normalise(cells);
    if (isChiral(shape) && hasNoTurnSymmetry(shape)) return shape;
  }
}

bool _connected(Cells cells) {
  final start = cells.first;
  final seen = {start};
  final stack = [start];
  while (stack.isNotEmpty) {
    final (r, c) = stack.removeLast();
    for (final (dr, dc) in _sides) {
      final n = (r + dr, c + dc);
      if (cells.contains(n) && seen.add(n)) stack.add(n);
    }
  }
  return seen.length == cells.length;
}

/// The shape with one square moved elsewhere, still in one piece, and
/// neither a turn nor a mirror of the original.
Cells? nearMiss(Random random, Cells cells) {
  final list = cells.toList();
  for (var t = 0; t < 50; t++) {
    final take = list[random.nextInt(list.length)];
    final rest = {...cells}..remove(take);
    final spots = {
      for (final (r, c) in rest)
        for (final (dr, dc) in _sides) (r + dr, c + dc),
    }.difference(cells);
    if (spots.isEmpty) continue;
    final put = spots.elementAt(random.nextInt(spots.length));
    final moved = normalise({...rest, put});
    if (!_connected(moved)) continue;
    if (sameTurned(cells, moved) || sameTurned(mirror(cells), moved)) continue;
    return moved;
  }
  return null;
}

/// A round: the shape, four options, which one is it turned, and by how
/// many quarters.
class RotationRound {
  final Cells reference;
  final List<Cells> options;
  final int answer;
  final int quarters;

  const RotationRound(this.reference, this.options, this.answer, this.quarters);
}

/// The [index]th round of a run (from 0): shapes grow from 5 to 8 squares
/// and near misses join the mirror images from the eighth round on.
RotationRound makeRotationRound(Random random, int index) {
  final size = min(8, 5 + index ~/ 5);
  while (true) {
    final ref = randomShape(random, size);
    final quarters = 1 + random.nextInt(3);
    final right = rotate(ref, quarters);
    final wrong = <Cells>[];
    final mirrored = mirror(ref);
    final turns = [0, 1, 2, 3]..shuffle(random);
    final nearMisses = index >= 7 ? 1 + random.nextInt(2) : 0;
    for (var k = 0; k < nearMisses; k++) {
      final m = nearMiss(random, ref);
      if (m != null) wrong.add(rotate(m, random.nextInt(4)));
    }
    for (final t in turns) {
      if (wrong.length == 3) break;
      wrong.add(rotate(mirrored, t));
    }
    final options = [...wrong]..insert(random.nextInt(4), right);
    final keys = options.map(keyOf).toSet();
    if (keys.length < 4) continue;
    if (options.where((o) => sameTurned(ref, o)).length != 1) continue;
    return RotationRound(ref, options, options.indexOf(right), quarters);
  }
}

/// A run of [rounds] timed rounds. A right pick scores 10 plus a point
/// for each second left; a wrong pick or running out scores nothing.
class RotationRun {
  static const int rounds = 20;
  static const int seconds = 10;

  final Random _random;
  late RotationRound current;
  int index = 0;
  int score = 0;
  int right = 0;

  /// The pick on the current round; -1 when time ran out.
  int? picked;

  RotationRun({Random? random}) : _random = random ?? Random() {
    current = makeRotationRound(_random, 0);
  }

  bool get answered => picked != null;
  bool get isOver => index == rounds - 1 && answered;

  /// Picks option [i] with [secondsLeft]; returns the points won, or null
  /// if the round is already answered.
  int? pick(int i, int secondsLeft) {
    if (answered) return null;
    picked = i;
    if (i != current.answer) return 0;
    right++;
    final points = 10 + secondsLeft.clamp(0, seconds);
    score += points;
    return points;
  }

  /// Time ran out on the current round.
  void timeOut() {
    if (!answered) picked = -1;
  }

  bool next() {
    if (!answered || isOver) return false;
    index++;
    picked = null;
    current = makeRotationRound(_random, index);
    return true;
  }
}
