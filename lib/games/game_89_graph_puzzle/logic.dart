/// Pure Euler-path logic — no Flutter dependencies.
///
/// Trace every line of a drawing exactly once without lifting the pen:
/// each move runs along an unused line from the dot the pen is on.
///
/// A drawing has such a path only if it is connected and has no dots, or
/// exactly two, where an odd number of lines meet; with two, the path must
/// start at one and end at the other.
///
/// The version this replaces cycled three fixed drawings, and two of them
/// had four odd dots, so no path existed. Its undo looked for a line from
/// the pen's dot to itself, never found one, and left the undone line
/// marked as used, so a drawing could no longer be finished after any
/// undo. It counted wins, not a best.
library;

import 'dart:math';

enum EulerDifficulty {
  easy('Easy', rows: 3, cols: 3, lines: 9),
  medium('Medium', rows: 4, cols: 4, lines: 16),
  hard('Hard', rows: 5, cols: 5, lines: 26);

  final String label;

  /// Dots are placed on a lattice of this size.
  final int rows;
  final int cols;

  /// How many lines a drawing has.
  final int lines;

  const EulerDifficulty(
    this.label, {
    required this.rows,
    required this.cols,
    required this.lines,
  });

  String get summary => '$lines lines';
}

/// A drawing: dots with positions on a lattice, and lines between them.
class EulerGraph {
  /// Each dot's position, in lattice units (column, row).
  final List<(double, double)> dots;

  /// Each line, as the two dots it joins.
  final List<(int, int)> lines;

  /// The lattice's size, for drawing.
  final int rows;
  final int cols;

  EulerGraph({
    required this.dots,
    required this.lines,
    required this.rows,
    required this.cols,
  });

  /// How many lines meet at each dot.
  late final List<int> degree = () {
    final d = List.filled(dots.length, 0);
    for (final (a, b) in lines) {
      d[a]++;
      d[b]++;
    }
    return d;
  }();

  List<int> get oddDots => [
    for (var i = 0; i < dots.length; i++)
      if (degree[i].isOdd) i,
  ];

  /// The line joining [a] and [b], if any.
  int? lineBetween(int a, int b) {
    for (var i = 0; i < lines.length; i++) {
      final (x, y) = lines[i];
      if ((x == a && y == b) || (x == b && y == a)) return i;
    }
    return null;
  }

  /// Whether the whole drawing can be traced in one stroke.
  bool get hasEulerPath =>
      _traceable(dots.length, lines, List.filled(lines.length, false), null);

  /// The dots a full trace can start from: the two odd dots if there are
  /// two, otherwise any dot with a line.
  List<int> get startDots {
    final odd = oddDots;
    if (odd.length == 2) return odd;
    return [
      for (var i = 0; i < dots.length; i++)
        if (degree[i] > 0) i,
    ];
  }
}

/// Whether the lines not yet [used] can all be traced in one stroke that
/// starts at [from] (any dot when null).
bool _traceable(int dots, List<(int, int)> lines, List<bool> used, int? from) {
  final degree = List.filled(dots, 0);
  final link = List.generate(dots, (_) => <int>[]);
  var left = 0;
  for (var i = 0; i < lines.length; i++) {
    if (used[i]) continue;
    final (a, b) = lines[i];
    degree[a]++;
    degree[b]++;
    link[a].add(b);
    link[b].add(a);
    left++;
  }
  if (left == 0) return true;
  if (from != null && degree[from] == 0) return false;

  // Connected: every dot with a line left is reached from one of them.
  final first = from ?? degree.indexWhere((d) => d > 0);
  final seen = {first};
  final stack = [first];
  while (stack.isNotEmpty) {
    for (final n in link[stack.removeLast()]) {
      if (seen.add(n)) stack.add(n);
    }
  }
  for (var i = 0; i < dots; i++) {
    if (degree[i] > 0 && !seen.contains(i)) return false;
  }

  final odd = [
    for (var i = 0; i < dots; i++)
      if (degree[i].isOdd) i,
  ];
  if (odd.isEmpty) return true;
  return odd.length == 2 && (from == null || odd.contains(from));
}

// ── Dealing ────────────────────────────────────────────────────────────────

/// Deals a drawing for [difficulty]: a random walk on a lattice of dots
/// that never reuses a line, so the walk itself is a path through every
/// line. Lines join neighbouring lattice dots, across or diagonally; each
/// lattice square allows only one of its two diagonals, so no lines
/// cross. Dots are nudged off the lattice a little so the drawing looks
/// hand-made.
EulerGraph makeDrawing(EulerDifficulty difficulty, int seed) {
  final random = Random(seed);
  final rows = difficulty.rows, cols = difficulty.cols;
  int id(int r, int c) => r * cols + c;

  while (true) {
    // Candidate lines on the lattice.
    final options = <(int, int)>[];
    for (var r = 0; r < rows; r++) {
      for (var c = 0; c < cols; c++) {
        if (c + 1 < cols) options.add((id(r, c), id(r, c + 1)));
        if (r + 1 < rows) options.add((id(r, c), id(r + 1, c)));
        if (r + 1 < rows && c + 1 < cols) {
          options.add(
            random.nextBool()
                ? (id(r, c), id(r + 1, c + 1))
                : (id(r, c + 1), id(r + 1, c)),
          );
        }
      }
    }

    // A walk that never reuses a line.
    final taken = <(int, int)>[];
    final usedOption = List.filled(options.length, false);
    var at = random.nextInt(rows * cols);
    while (taken.length < difficulty.lines) {
      final next = [
        for (var i = 0; i < options.length; i++)
          if (!usedOption[i] && (options[i].$1 == at || options[i].$2 == at)) i,
      ];
      if (next.isEmpty) break;
      final pick = next[random.nextInt(next.length)];
      usedOption[pick] = true;
      final (a, b) = options[pick];
      taken.add((a, b));
      at = a == at ? b : a;
    }
    if (taken.length < difficulty.lines) continue;

    // Keep only the dots the walk touched, renumbered.
    final keep = <int, int>{};
    for (final (a, b) in taken) {
      keep.putIfAbsent(a, () => keep.length);
      keep.putIfAbsent(b, () => keep.length);
    }
    final dots = List<(double, double)>.filled(keep.length, (0, 0));
    for (final e in keep.entries) {
      final r = e.key ~/ cols, c = e.key % cols;
      dots[e.value] = (
        c + (random.nextDouble() - 0.5) * 0.3,
        r + (random.nextDouble() - 0.5) * 0.3,
      );
    }
    return EulerGraph(
      dots: dots,
      lines: [for (final (a, b) in taken) (keep[a]!, keep[b]!)],
      rows: rows,
      cols: cols,
    );
  }
}

// ── Playing ────────────────────────────────────────────────────────────────

/// A drawing being traced.
class EulerGame {
  final EulerGraph graph;
  final List<int> _trail = [];
  final List<int> _order = [];
  late final List<bool> _used = List.filled(graph.lines.length, false);
  final Random _random;

  EulerGame(this.graph, {Random? random}) : _random = random ?? Random();

  /// The dots visited, in order; the last is where the pen is.
  List<int> get trail => List.unmodifiable(_trail);

  /// Line indices in the order they were drawn.
  List<int> get drawn => List.unmodifiable(_order);

  int? get pen => _trail.isEmpty ? null : _trail.last;
  bool get started => _trail.isNotEmpty;
  bool isUsed(int line) => _used[line];
  int get linesLeft => graph.lines.length - _order.length;
  bool get isComplete => linesLeft == 0;

  /// Lines still to draw that meet at [dot].
  int linesLeftAt(int dot) {
    var n = 0;
    for (var i = 0; i < graph.lines.length; i++) {
      if (_used[i]) continue;
      if (graph.lines[i].$1 == dot || graph.lines[i].$2 == dot) n++;
    }
    return n;
  }

  /// Dots the pen can move to now.
  List<int> get reachable {
    final p = pen;
    if (p == null || isComplete) return const [];
    return [
      for (var i = 0; i < graph.lines.length; i++)
        if (!_used[i] && graph.lines[i].$1 == p)
          graph.lines[i].$2
        else if (!_used[i] && graph.lines[i].$2 == p)
          graph.lines[i].$1,
    ];
  }

  /// Puts the pen down on [dot]. Any dot with a line will do; starting on
  /// the wrong one shows up as [canFinish] going false.
  bool start(int dot) {
    if (started || graph.degree[dot] == 0) return false;
    _trail.add(dot);
    return true;
  }

  /// Draws the unused line from the pen to [dot].
  bool move(int dot) {
    final p = pen;
    if (p == null) return false;
    for (var i = 0; i < graph.lines.length; i++) {
      if (_used[i]) continue;
      final (a, b) = graph.lines[i];
      if ((a == p && b == dot) || (a == dot && b == p)) {
        _used[i] = true;
        _order.add(i);
        _trail.add(dot);
        return true;
      }
    }
    return false;
  }

  /// Takes back the last line, and then the starting dot.
  bool undo() {
    if (_trail.isEmpty) return false;
    if (_order.isNotEmpty) _used[_order.removeLast()] = false;
    _trail.removeLast();
    return true;
  }

  void reset() {
    _trail.clear();
    _order.clear();
    _used.fillRange(0, _used.length, false);
  }

  /// Whether the lines left can still all be drawn from here.
  bool get canFinish => _traceable(graph.dots.length, graph.lines, _used, pen);

  /// No line left at the pen, but lines left elsewhere.
  bool get isStuck => started && !isComplete && reachable.isEmpty;

  /// Makes a move that keeps the drawing finishable: puts the pen on a
  /// dot a full trace can start from, or draws a line that does not cut
  /// off the rest. Returns the dot moved to, or null when finished or when
  /// it can no longer be finished from here.
  int? hint() {
    if (isComplete) return null;
    if (!started) {
      final options = graph.startDots;
      final dot = options[_random.nextInt(options.length)];
      start(dot);
      return dot;
    }
    if (!canFinish) return null;
    final options = reachable.toSet().toList()..shuffle(_random);
    for (final dot in options) {
      move(dot);
      if (canFinish) return dot;
      undo();
    }
    return null;
  }
}
