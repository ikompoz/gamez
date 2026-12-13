/// Pure Target Numbers logic — no Flutter dependencies.
///
/// Six numbers and a three-digit target. Combine two numbers at a time
/// with + − × ÷ into their result; every step must give a whole number
/// above zero. Get as close to the target as you can. A game is five
/// rounds: exact scores 10, within 5 scores 7, within 10 scores 5.
///
/// The version this replaces read the expression strictly left to right,
/// with no brackets, and let division leave fractions. Its targets were
/// any number from 100 to 999 with no check that one could be reached,
/// and its best was the smallest miss ever, so one exact hit fixed it at
/// 0 for good.
library;

import 'dart:math';

enum IntOp {
  add('+', 1),
  sub('−', 1),
  mul('×', 2),
  div('÷', 2);

  final String symbol;
  final int precedence;

  const IntOp(this.symbol, this.precedence);

  /// [a] op [b] if it is a whole number above zero, else null.
  int? apply(int a, int b) => switch (this) {
    IntOp.add => a + b,
    IntOp.sub => a > b ? a - b : null,
    IntOp.mul => a * b,
    IntOp.div => b != 0 && a % b == 0 ? a ~/ b : null,
  };
}

/// A number on the table: its value and how it was made.
class Tile {
  final int value;
  final String expression;

  /// Precedence of the outermost operation; 3 for a plain number.
  final int precedence;

  const Tile(this.value, this.expression, this.precedence);

  factory Tile.number(int n) => Tile(n, '$n', 3);

  bool get made => precedence < 3;

  /// [a] op [b] with brackets only where needed, or null if the step is
  /// not allowed.
  static Tile? combine(Tile a, IntOp op, Tile b) {
    final v = op.apply(a.value, b.value);
    if (v == null) return null;
    final left = a.precedence < op.precedence
        ? '(${a.expression})'
        : a.expression;
    final tight =
        b.precedence < op.precedence ||
        (b.precedence == op.precedence && (op == IntOp.sub || op == IntOp.div));
    final right = tight ? '(${b.expression})' : b.expression;
    return Tile(v, '$left ${op.symbol} $right', op.precedence);
  }
}

/// Every value from [lo] to [hi] that [numbers] can make, each with one
/// way to make it (the shortest found).
Map<int, String> reachable(List<int> numbers, {int lo = 101, int hi = 999}) {
  final out = <int, String>{};
  final seen = <String>{};
  void search(List<Tile> ts) {
    final key = (ts.map((t) => t.value).toList()..sort()).join(',');
    if (!seen.add(key)) return;
    for (final t in ts) {
      if (t.value >= lo && t.value <= hi) {
        final known = out[t.value];
        if (known == null || t.expression.length < known.length) {
          out[t.value] = t.expression;
        }
      }
    }
    if (ts.length < 2) return;
    for (var i = 0; i < ts.length; i++) {
      for (var j = 0; j < ts.length; j++) {
        if (i == j) continue;
        for (final op in IntOp.values) {
          if ((op == IntOp.add || op == IntOp.mul) && j < i) continue;
          // Multiplying or dividing by one changes nothing.
          if ((op == IntOp.mul || op == IntOp.div) && ts[j].value == 1) {
            continue;
          }
          final t = Tile.combine(ts[i], op, ts[j]);
          if (t == null) continue;
          search([
            for (var k = 0; k < ts.length; k++)
              if (k != i && k != j) ts[k],
            t,
          ]);
        }
      }
    }
  }

  search([for (final n in numbers) Tile.number(n)]);
  return out;
}

/// Points for finishing [off] away from the target.
int pointsFor(int off) => off == 0
    ? 10
    : off <= 5
    ? 7
    : off <= 10
    ? 5
    : 0;

const List<int> kLarge = [25, 50, 75, 100];

/// A round: six numbers, a target that can be made exactly, and one way
/// to make it.
class Round {
  final List<int> numbers;
  final int target;
  final String answer;

  const Round(this.numbers, this.target, this.answer);
}

/// Deals a round: one to three large numbers (25, 50, 75, 100) and the
/// rest from two each of 1–10; the target is drawn from the numbers the
/// six can make exactly.
Round dealRound(int seed) {
  final random = Random(seed);
  final large = [...kLarge]..shuffle(random);
  final small = [
    for (var n = 1; n <= 10; n++) ...[n, n],
  ]..shuffle(random);
  final big = 1 + random.nextInt(3);
  final numbers = [...large.take(big), ...small.take(6 - big)];
  final made = reachable(numbers);
  final targets = made.keys.toList()..sort();
  final target = targets[random.nextInt(targets.length)];
  return Round(numbers, target, made[target]!);
}

/// One round being played.
class TargetGame {
  final Round round;
  final List<List<Tile?>> _history = [];
  late List<Tile?> _tiles;
  int? _picked;
  IntOp? _op;

  /// Set when the round is over.
  bool finished = false;

  TargetGame(this.round) {
    reset();
  }

  List<Tile?> get tiles => List.unmodifiable(_tiles);
  int? get picked => _picked;
  IntOp? get op => _op;
  bool get canUndo => _history.isNotEmpty;
  int get target => round.target;

  /// The tile closest to the target.
  Tile get closest => _tiles.whereType<Tile>().reduce(
    (a, b) => (a.value - target).abs() <= (b.value - target).abs() ? a : b,
  );

  int get off => (closest.value - target).abs();
  bool get isExact => off == 0;

  /// Points for the closest tile now.
  int get points => pointsFor(off);

  /// Picks a tile; with a tile and an operation picked, a second tile
  /// combines them into the second tile's place. A step that would not
  /// give a whole number above zero is refused. Returns whether anything
  /// changed.
  bool tapTile(int index) {
    final tile = _tiles[index];
    if (tile == null || finished) return false;
    final first = _picked;
    if (first == null) {
      _picked = index;
      return true;
    }
    if (first == index) {
      _picked = null;
      _op = null;
      return true;
    }
    final op = _op;
    if (op == null) {
      _picked = index;
      return true;
    }
    final t = Tile.combine(_tiles[first]!, op, tile);
    if (t == null) return false;
    _history.add(List.of(_tiles));
    _tiles[first] = null;
    _tiles[index] = t;
    _picked = null;
    _op = null;
    if (isExact) finished = true;
    return true;
  }

  bool tapOp(IntOp op) {
    if (_picked == null || finished) return false;
    _op = _op == op ? null : op;
    return true;
  }

  bool undo() {
    if (_history.isEmpty || finished) return false;
    _tiles = _history.removeLast();
    _picked = null;
    _op = null;
    return true;
  }

  void reset() {
    _tiles = [for (final n in round.numbers) Tile.number(n)];
    _history.clear();
    _picked = null;
    _op = null;
  }

  /// Ends the round with the closest tile; returns its points.
  int finish() {
    finished = true;
    _picked = null;
    _op = null;
    return pointsFor(off);
  }
}

/// A game of [rounds] rounds.
class TargetMatch {
  static const int rounds = 5;

  final List<int> scores = [];
  int get total => scores.fold(0, (a, b) => a + b);
  int get played => scores.length;
  bool get isOver => played >= rounds;

  void record(int points) {
    if (!isOver) scores.add(points);
  }
}
