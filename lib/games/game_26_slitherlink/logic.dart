/// Pure Slitherlink logic — no Flutter dependencies, deterministic when
/// given a seeded [Random].
library;

import 'dart:math';

/// A dot on the lattice.
typedef Dot = (int row, int col);

/// An edge between two adjacent dots.
///
/// Horizontal edges run right from their dot; vertical edges run down.
enum EdgeKind { horizontal, vertical }

/// One segment of the lattice the player can draw on.
class Edge {
  final EdgeKind kind;

  /// The dot the edge starts from — its left end for a horizontal edge, its
  /// top end for a vertical one.
  final Dot from;

  const Edge(this.kind, this.from);

  Dot get to => kind == EdgeKind.horizontal
      ? (from.$1, from.$2 + 1)
      : (from.$1 + 1, from.$2);

  @override
  bool operator ==(Object other) =>
      other is Edge && other.kind == kind && other.from == from;

  @override
  int get hashCode => Object.hash(kind, from);

  @override
  String toString() =>
      '${kind == EdgeKind.horizontal ? 'h' : 'v'}_${from.$1}_${from.$2}';
}

/// What the player has decided about an edge.
enum EdgeMark {
  /// Undecided.
  none,

  /// Drawn as part of the loop.
  line,

  /// Crossed out — a note that it is definitely not part of the loop.
  cross,
}

/// Why a board is not finished.
enum SlitherViolation {
  /// A numbered cell has the wrong number of drawn sides.
  wrongClue,

  /// A dot has an odd number of lines, so the path has a loose end.
  looseEnd,

  /// A dot has three or four lines, which no loop can do.
  branch,

  /// The drawn lines form more than one loop.
  multipleLoops,

  /// Nothing is drawn yet.
  empty,
}

/// Board size, in cells.
///
/// Capped at 5×5. The uniqueness search is over cell colourings, so it costs
/// 2^(n²) and thinning the clues runs it once per cell — a 6×6 measured at
/// 10.5s to deal even after the obvious optimisations, which is far too slow
/// to run when a screen opens.
enum SlitherLevel {
  easy(label: 'Easy', size: 4),
  medium(label: 'Medium', size: 5);

  final String label;
  final int size;

  const SlitherLevel({required this.label, required this.size});
}

/// A Slitherlink puzzle.
///
/// Draw one closed loop along the lattice so each numbered cell has exactly
/// that many of its four sides on the loop.
class SlitherlinkGame {
  final SlitherLevel level;
  final Random _random;

  /// Cells per side. Dots are `size + 1` per side.
  late final int size;

  /// Clue per cell; null where the cell carries no number.
  late List<List<int?>> _clues;

  /// The edges forming the answer loop.
  late Set<Edge> _solution;

  final Map<Edge, EdgeMark> _marks = {};

  SlitherlinkGame({
    this.level = SlitherLevel.easy,
    Random? random,
  }) : _random = random ?? Random() {
    size = level.size;
    newGame();
  }

  /// Builds a board from an explicit puzzle, for tests.
  SlitherlinkGame.fromClues({
    required int boardSize,
    required List<List<int?>> clues,
    Set<Edge> solution = const {},
    this.level = SlitherLevel.easy,
    Random? random,
  }) : _random = random ?? Random() {
    size = boardSize;
    _clues = [for (final row in clues) List<int?>.from(row)];
    _solution = Set.of(solution);
  }

  /// Clue numbers by cell; null means no number.
  List<List<int?>> get clues =>
      List.unmodifiable(_clues.map(List<int?>.unmodifiable));

  Set<Edge> get solution => Set.unmodifiable(_solution);

  int? clueAt(int row, int col) => _clues[row][col];

  /// Every edge on the lattice.
  List<Edge> get allEdges => [
        for (var r = 0; r <= size; r++)
          for (var c = 0; c < size; c++) Edge(EdgeKind.horizontal, (r, c)),
        for (var r = 0; r < size; r++)
          for (var c = 0; c <= size; c++) Edge(EdgeKind.vertical, (r, c)),
      ];

  EdgeMark markAt(Edge edge) => _marks[edge] ?? EdgeMark.none;

  /// Edges the player has drawn.
  Set<Edge> get drawnEdges => {
        for (final entry in _marks.entries)
          if (entry.value == EdgeMark.line) entry.key,
      };

  int get drawnCount => drawnEdges.length;

  int get requiredCount => _solution.length;

  /// The four sides of a cell.
  ///
  /// Top and bottom are horizontal edges; left and right vertical.
  List<Edge> sidesOf(int row, int col) => [
        Edge(EdgeKind.horizontal, (row, col)),
        Edge(EdgeKind.horizontal, (row + 1, col)),
        Edge(EdgeKind.vertical, (row, col)),
        Edge(EdgeKind.vertical, (row, col + 1)),
      ];

  /// How many sides of a cell the player has drawn.
  int drawnSidesOf(int row, int col) =>
      sidesOf(row, col).where((e) => markAt(e) == EdgeMark.line).length;

  /// Cycles an edge: none → line → cross → none.
  ///
  /// Crossing is a note, not a rule — players mark edges they have proved
  /// cannot be part of the loop.
  bool cycle(Edge edge) {
    if (!_isValidEdge(edge)) return false;

    _marks[edge] = switch (markAt(edge)) {
      EdgeMark.none => EdgeMark.line,
      EdgeMark.line => EdgeMark.cross,
      EdgeMark.cross => EdgeMark.none,
    };
    return true;
  }

  /// Sets an edge directly.
  bool setMark(Edge edge, EdgeMark mark) {
    if (!_isValidEdge(edge)) return false;
    _marks[edge] = mark;
    return true;
  }

  bool _isValidEdge(Edge edge) {
    final (row, col) = edge.from;
    if (row < 0 || col < 0) return false;

    return edge.kind == EdgeKind.horizontal
        ? row <= size && col < size
        : row < size && col <= size;
  }

  void clear() => _marks.clear();

  /// Draws the answer loop.
  void revealSolution() {
    _marks.clear();
    for (final edge in _solution) {
      _marks[edge] = EdgeMark.line;
    }
  }

  /// An edge that should be drawn but is not, or null when none remain.
  Edge? hint() {
    for (final edge in _solution) {
      if (markAt(edge) != EdgeMark.line) return edge;
    }
    // Everything needed is drawn; point at anything drawn in error.
    for (final edge in drawnEdges) {
      if (!_solution.contains(edge)) return edge;
    }
    return null;
  }

  /// Applies one hint.
  bool applyHint() {
    final edge = hint();
    if (edge == null) return false;

    _marks[edge] =
        _solution.contains(edge) ? EdgeMark.line : EdgeMark.none;
    return true;
  }

  /// True when the drawing is a single closed loop satisfying every clue.
  ///
  /// Judged against the rules rather than the stored answer, so any legal
  /// loop counts.
  bool get isSolved => violations().isEmpty;

  /// Which rules the current drawing breaks.
  Set<SlitherViolation> violations() {
    final drawn = drawnEdges;
    final result = <SlitherViolation>{};

    if (drawn.isEmpty) return {SlitherViolation.empty};

    // Every numbered cell must have exactly its number of sides drawn.
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        final clue = _clues[r][c];
        if (clue == null) continue;
        if (drawnSidesOf(r, c) != clue) {
          result.add(SlitherViolation.wrongClue);
        }
      }
    }

    // Every dot on the loop needs exactly two lines.
    final degree = <Dot, int>{};
    for (final edge in drawn) {
      degree[edge.from] = (degree[edge.from] ?? 0) + 1;
      degree[edge.to] = (degree[edge.to] ?? 0) + 1;
    }

    for (final count in degree.values) {
      if (count == 1) result.add(SlitherViolation.looseEnd);
      if (count > 2) result.add(SlitherViolation.branch);
    }

    // All drawn edges must belong to one loop.
    if (!result.contains(SlitherViolation.looseEnd) &&
        !result.contains(SlitherViolation.branch) &&
        !_singleLoop(drawn)) {
      result.add(SlitherViolation.multipleLoops);
    }

    return result;
  }

  /// True when [drawn] forms exactly one connected component.
  bool _singleLoop(Set<Edge> drawn) {
    if (drawn.isEmpty) return false;

    final adjacency = <Dot, List<Dot>>{};
    for (final edge in drawn) {
      adjacency.putIfAbsent(edge.from, () => []).add(edge.to);
      adjacency.putIfAbsent(edge.to, () => []).add(edge.from);
    }

    final start = adjacency.keys.first;
    final seen = <Dot>{start};
    final stack = <Dot>[start];

    while (stack.isNotEmpty) {
      final dot = stack.removeLast();
      for (final next in adjacency[dot]!) {
        if (seen.add(next)) stack.add(next);
      }
    }
    return seen.length == adjacency.length;
  }

  /// True when a numbered cell already has too many or too few sides drawn
  /// to ever be satisfied.
  bool isClueSatisfied(int row, int col) {
    final clue = _clues[row][col];
    if (clue == null) return true;
    return drawnSidesOf(row, col) == clue;
  }

  /// True when the cell's number can no longer be met.
  ///
  /// Too many lines already, or too few edges left undecided to reach it.
  bool isClueBroken(int row, int col) {
    final clue = _clues[row][col];
    if (clue == null) return false;

    final sides = sidesOf(row, col);
    final drawn = sides.where((e) => markAt(e) == EdgeMark.line).length;
    final open = sides.where((e) => markAt(e) == EdgeMark.none).length;

    return drawn > clue || drawn + open < clue;
  }

  /// Deals a fresh puzzle with a unique solution.
  void newGame() {
    _marks.clear();

    for (var attempt = 0; attempt < 3000; attempt++) {
      if (_tryGenerate()) return;
    }

    throw StateError('could not generate a ${size}x$size board');
  }

  /// Builds a random closed loop, then reads the clues off it.
  ///
  /// Generating the loop first guarantees a legal answer exists — which is
  /// exactly what the shipped board lacked. Its stored "solution" violated
  /// seven of eight clues and left twelve dots with one or three lines, so
  /// it was not a loop at all.
  bool _tryGenerate() {
    final inside = _growRegion();
    if (inside == null) return false;

    // The loop is the boundary between the chosen region and everything
    // else: every edge with a region cell on exactly one side.
    final loop = <Edge>{};
    for (var r = 0; r <= size; r++) {
      for (var c = 0; c < size; c++) {
        final above = r > 0 && inside.contains((r - 1, c));
        final below = r < size && inside.contains((r, c));
        if (above != below) loop.add(Edge(EdgeKind.horizontal, (r, c)));
      }
    }
    for (var r = 0; r < size; r++) {
      for (var c = 0; c <= size; c++) {
        final left = c > 0 && inside.contains((r, c - 1));
        final right = c < size && inside.contains((r, c));
        if (left != right) loop.add(Edge(EdgeKind.vertical, (r, c)));
      }
    }

    if (loop.isEmpty) return false;

    // A region with a hole, or one that pinches to a point, gives a
    // boundary that is not a single loop.
    final degree = <Dot, int>{};
    for (final edge in loop) {
      degree[edge.from] = (degree[edge.from] ?? 0) + 1;
      degree[edge.to] = (degree[edge.to] ?? 0) + 1;
    }
    if (degree.values.any((d) => d != 2)) return false;
    if (!_singleLoop(loop)) return false;

    _solution = loop;

    // Full clues first, then thin them out while the answer stays unique.
    _clues = [
      for (var r = 0; r < size; r++)
        [
          for (var c = 0; c < size; c++)
            sidesOf(r, c).where(loop.contains).length,
        ],
    ];

    _thinClues();

    return countSolutions(limit: 2) == 1;
  }

  /// Removes clues one at a time while the puzzle stays uniquely solvable.
  ///
  /// A board where every cell is numbered is trivial; the puzzle is in what
  /// is left out.
  void _thinClues() {
    final cells = <(int, int)>[
      for (var r = 0; r < size; r++)
        for (var c = 0; c < size; c++) (r, c),
    ]..shuffle(_random);

    for (final (r, c) in cells) {
      final saved = _clues[r][c];
      if (saved == null) continue;

      _clues[r][c] = null;
      if (countSolutions(limit: 2) != 1) {
        _clues[r][c] = saved;
      }
    }
  }

  /// Grows a random connected blob of cells to serve as the loop interior.
  Set<(int, int)>? _growRegion() {
    final start = (_random.nextInt(size), _random.nextInt(size));
    final region = <(int, int)>{start};

    final target = max(2, (size * size * (0.25 + _random.nextDouble() * 0.3)))
        .round();

    while (region.length < target) {
      final frontier = <(int, int)>[
        for (final (r, c) in region)
          for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)])
            if (r + dr >= 0 &&
                r + dr < size &&
                c + dc >= 0 &&
                c + dc < size &&
                !region.contains((r + dr, c + dc)))
              (r + dr, c + dc),
      ];
      if (frontier.isEmpty) break;
      region.add(frontier[_random.nextInt(frontier.length)]);
    }

    // A region touching every cell leaves no outside, so no loop.
    return region.length < size * size ? region : null;
  }

  /// Counts loops consistent with the clues, stopping at [limit].
  ///
  /// Exposed so the tests can prove every dealt board has exactly one
  /// answer, and to check the board that shipped.
  int countSolutions({int limit = 2}) {
    // Search over cell colourings rather than edges: a Slitherlink solution
    // is exactly the boundary of a set of cells, so this searches 2^(n^2)
    // instead of 2^(2n(n+1)) — for a 6x6 that is 36 bits instead of 84.
    final cells = <(int, int)>[
      for (var r = 0; r < size; r++)
        for (var c = 0; c < size; c++) (r, c),
    ];

    final inside = <(int, int)>{};
    var found = 0;

    /// Position of a cell in [cells]; row-major, so this is arithmetic
    /// rather than a scan — the linear search here dominated the runtime.
    int indexOf(int r, int c) => r * size + c;

    /// The clue for a cell can still be met given what is decided so far.
    ///
    /// Only cells whose whole neighbourhood is decided are judged; a clue
    /// that still has an undecided neighbour cannot be ruled out yet.
    bool cluesStillPossible(int decided) {
      for (var r = 0; r < size; r++) {
        for (var c = 0; c < size; c++) {
          final clue = _clues[r][c];
          if (clue == null) continue;

          var allDecided = indexOf(r, c) < decided;
          for (final p in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
            if (!allDecided) break;
            final nr = r + p.$1;
            final nc = c + p.$2;
            if (nr < 0 || nr >= size || nc < 0 || nc >= size) continue;
            if (indexOf(nr, nc) >= decided) allDecided = false;
          }
          if (!allDecided) continue;

          var sides = 0;
          final self = inside.contains((r, c));
          for (final p in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
            final nr = r + p.$1;
            final nc = c + p.$2;
            final neighbourInside = nr >= 0 &&
                nr < size &&
                nc >= 0 &&
                nc < size &&
                inside.contains((nr, nc));
            if (self != neighbourInside) sides++;
          }
          if (sides != clue) return false;
        }
      }
      return true;
    }

    void search(int index) {
      if (found >= limit) return;

      if (index == cells.length) {
        if (inside.isEmpty || inside.length == cells.length) return;

        // The boundary must be a single loop, which needs the region and its
        // complement each to be connected without diagonal pinches.
        final loop = <Edge>{};
        for (var r = 0; r <= size; r++) {
          for (var c = 0; c < size; c++) {
            final above = r > 0 && inside.contains((r - 1, c));
            final below = r < size && inside.contains((r, c));
            if (above != below) loop.add(Edge(EdgeKind.horizontal, (r, c)));
          }
        }
        for (var r = 0; r < size; r++) {
          for (var c = 0; c <= size; c++) {
            final left = c > 0 && inside.contains((r, c - 1));
            final right = c < size && inside.contains((r, c));
            if (left != right) loop.add(Edge(EdgeKind.vertical, (r, c)));
          }
        }

        final degree = <Dot, int>{};
        for (final edge in loop) {
          degree[edge.from] = (degree[edge.from] ?? 0) + 1;
          degree[edge.to] = (degree[edge.to] ?? 0) + 1;
        }
        if (degree.values.any((d) => d != 2)) return;
        if (!_singleLoop(loop)) return;

        found++;
        return;
      }

      final cell = cells[index];

      inside.add(cell);
      if (cluesStillPossible(index + 1)) search(index + 1);
      inside.remove(cell);
      if (found >= limit) return;

      if (cluesStillPossible(index + 1)) search(index + 1);
    }

    search(0);
    return found;
  }
}
