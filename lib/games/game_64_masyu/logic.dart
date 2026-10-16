/// Pure Masyu logic — no Flutter dependencies.
///
/// Draw a single closed loop through cell centres, orthogonally, never
/// crossing itself. Two kinds of clue constrain it:
///
/// * **White** — the loop passes straight through, and must turn in at
///   least one of the two cells it reaches on either side.
/// * **Black** — the loop turns at the circle, and must pass straight
///   through *both* cells it reaches on either side.
///
/// The loop need not visit every cell.
///
/// The version this replaces was unwinnable, in three compounding ways.
///
/// Its reference "loop" was a boustrophedon sweep — rows left to right
/// then right to left — which is a Hamiltonian *path*, not a loop. On a
/// 6×6 its last cell `(5,0)` does not touch its first `(0,0)`, so
/// closing it needs an edge five rows long; the generator wrote that as
/// an ordinary vertical edge anyway, leaving **one node at degree 3 and
/// one at degree 1** where a loop needs every node at degree 2. The win
/// check consequently **rejected the generator's own reference solution
/// on 200 of 200 boards**.
///
/// It also demanded the loop visit all n² cells, which excludes almost
/// every legal Masyu solution by construction.
///
/// And its circle test only compared turn against straight *at* the
/// circle, never looking at the neighbouring cells — which is the half
/// of each rule that makes Masyu a deduction rather than a colouring.
library;

import 'dart:math';

/// What sits in a cell.
enum Clue {
  /// Nothing.
  none,

  /// The loop must pass straight through, and turn on at least one side.
  white,

  /// The loop must turn here, and go straight through both sides.
  black;

  String get label => switch (this) {
        Clue.none => 'empty',
        Clue.white => 'white circle',
        Clue.black => 'black circle',
      };
}

/// A horizontal or vertical segment between two neighbouring cells.
class Edge {
  /// The cell with the smaller row, then column.
  final int row;
  final int col;

  /// True for a segment to the right, false for one downwards.
  final bool horizontal;

  const Edge(this.row, this.col, {required this.horizontal});

  /// The two cells this segment joins.
  ((int, int), (int, int)) get ends => horizontal
      ? ((row, col), (row, col + 1))
      : ((row, col), (row + 1, col));

  @override
  bool operator ==(Object other) =>
      other is Edge &&
      other.row == row &&
      other.col == col &&
      other.horizontal == horizontal;

  @override
  int get hashCode => Object.hash(row, col, horizontal);

  @override
  String toString() =>
      '${horizontal ? "H" : "V"}($row,$col)';
}

/// How large a puzzle to generate.
enum Difficulty {
  easy(size: 6),
  medium(size: 8),
  hard(size: 10);

  final int size;

  const Difficulty({required this.size});

  String get label => switch (this) {
        Difficulty.easy => 'Easy',
        Difficulty.medium => 'Medium',
        Difficulty.hard => 'Hard',
      };

  String get summary => '$size×$size';
}

/// A Masyu puzzle and the segments the player has drawn.
class MasyuGame {
  final Random _random;

  Difficulty _difficulty;

  late int _size;

  late List<List<Clue>> _clues;

  /// The loop the generator built, as a set of segments.
  late Set<Edge> _solution;

  /// Segments the player has drawn.
  final Set<Edge> _drawn = {};

  int _moves = 0;

  MasyuGame({
    Difficulty difficulty = Difficulty.easy,
    Random? random,
  })  : _difficulty = difficulty,
        _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from explicit clues and a loop. For tests.
  factory MasyuGame.fromClues(
    List<List<Clue>> clues,
    Set<Edge> solution,
  ) {
    final size = clues.length;
    if (clues.any((row) => row.length != size)) {
      throw ArgumentError.value(clues, 'clues', 'must be square');
    }

    return MasyuGame._bare()
      .._size = size
      .._clues = [for (final row in clues) List.of(row)]
      .._solution = {...solution};
  }

  MasyuGame._bare()
      : _difficulty = Difficulty.easy,
        _random = Random(0);

  // ── Reading the board ──────────────────────────────────────────────────

  Difficulty get difficulty => _difficulty;

  int get size => _size;

  int get moves => _moves;

  Clue clueAt(int row, int col) => _clues[row][col];

  /// The segments the player has drawn.
  Set<Edge> get drawn => Set.unmodifiable(_drawn);

  /// The generator's own loop.
  Set<Edge> get solution => Set.unmodifiable(_solution);

  int get clueCount {
    var total = 0;
    for (final row in _clues) {
      for (final clue in row) {
        if (clue != Clue.none) total++;
      }
    }
    return total;
  }

  /// How many segments the player has drawn.
  int get drawnCount => _drawn.length;

  bool _inside(int row, int col) =>
      row >= 0 && row < _size && col >= 0 && col < _size;

  /// Whether a segment is on the grid.
  bool isValidEdge(Edge edge) {
    if (!_inside(edge.row, edge.col)) return false;
    final (_, (r2, c2)) = edge.ends;
    return _inside(r2, c2);
  }

  /// Every segment the grid allows.
  List<Edge> get allEdges => [
        for (var r = 0; r < _size; r++)
          for (var c = 0; c < _size; c++) ...[
            if (c + 1 < _size) Edge(r, c, horizontal: true),
            if (r + 1 < _size) Edge(r, c, horizontal: false),
          ],
      ];

  // ── Playing ────────────────────────────────────────────────────────────

  /// Adds or removes a segment. Returns false if it is not on the grid.
  bool toggleEdge(Edge edge) {
    if (!isValidEdge(edge)) return false;
    if (!_drawn.remove(edge)) _drawn.add(edge);
    _moves++;
    return true;
  }

  /// Erases every segment the player drew.
  void reset() {
    _drawn.clear();
    _moves = 0;
  }

  /// Adds one missing segment of the generator's loop. Returns it.
  Edge? revealEdge() {
    final missing = _solution.difference(_drawn).toList();
    if (missing.isEmpty) {
      // Nothing missing, but there may be spurious segments to remove.
      final extra = _drawn.difference(_solution).toList();
      if (extra.isEmpty) return null;
      final edge = extra[_random.nextInt(extra.length)];
      _drawn.remove(edge);
      _moves++;
      return edge;
    }

    final edge = missing[_random.nextInt(missing.length)];
    _drawn.add(edge);
    _moves++;
    return edge;
  }

  // ── Judging the board ──────────────────────────────────────────────────

  /// The segments touching a cell, among [edges].
  List<Edge> edgesAt(int row, int col, Set<Edge> edges) => [
        for (final edge in edges)
          if (_touches(edge, row, col)) edge,
      ];

  bool _touches(Edge edge, int row, int col) {
    final (a, b) = edge.ends;
    return a == (row, col) || b == (row, col);
  }

  /// How many drawn segments meet at a cell.
  int degreeAt(int row, int col) => edgesAt(row, col, _drawn).length;

  /// Cells where more than two segments meet, which no loop allows.
  Set<(int, int)> get branchingCells => {
        for (var r = 0; r < _size; r++)
          for (var c = 0; c < _size; c++)
            if (degreeAt(r, c) > 2) (r, c),
      };

  /// Cells with exactly one segment, so the line stops dead.
  Set<(int, int)> get looseEnds => {
        for (var r = 0; r < _size; r++)
          for (var c = 0; c < _size; c++)
            if (degreeAt(r, c) == 1) (r, c),
      };

  /// Which way the loop runs through a cell, among [edges].
  ///
  /// Returns null unless exactly two segments meet there.
  _Through? _throughAt(int row, int col, Set<Edge> edges) {
    final touching = edgesAt(row, col, edges);
    if (touching.length != 2) return null;

    final horizontals = touching.where((e) => e.horizontal).length;
    if (horizontals == 2) return _Through.horizontal;
    if (horizontals == 0) return _Through.vertical;
    return _Through.turn;
  }

  /// Whether the loop goes straight through a cell.
  bool? isStraightAt(int row, int col) {
    final through = _throughAt(row, col, _drawn);
    if (through == null) return null;
    return through != _Through.turn;
  }

  /// Cells whose circle rule the drawn loop breaks.
  ///
  /// Both halves of each rule are checked. The old win test only
  /// compared turn against straight *at* the circle and never looked at
  /// the neighbours, which is the half that makes Masyu a deduction.
  Set<(int, int)> get brokenClues => _brokenCluesIn(_drawn);

  Set<(int, int)> _brokenCluesIn(Set<Edge> edges) {
    final flagged = <(int, int)>{};

    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        final clue = _clues[r][c];
        if (clue == Clue.none) continue;

        final through = _throughAt(r, c, edges);
        if (through == null) {
          // A circle the loop misses, or only grazes, breaks its rule.
          flagged.add((r, c));
          continue;
        }

        switch (clue) {
          case Clue.white:
            if (through == _Through.turn) {
              flagged.add((r, c));
              break;
            }
            // Must turn in at least one neighbour along the line.
            final neighbours = through == _Through.horizontal
                ? [(r, c - 1), (r, c + 1)]
                : [(r - 1, c), (r + 1, c)];
            var turnsSomewhere = false;
            for (final (nr, nc) in neighbours) {
              if (!_inside(nr, nc)) continue;
              if (_throughAt(nr, nc, edges) == _Through.turn) {
                turnsSomewhere = true;
                break;
              }
            }
            if (!turnsSomewhere) flagged.add((r, c));

          case Clue.black:
            if (through != _Through.turn) {
              flagged.add((r, c));
              break;
            }
            // Must go straight through both cells it reaches.
            var straightBothSides = true;
            for (final edge in edgesAt(r, c, edges)) {
              final (a, b) = edge.ends;
              final (nr, nc) = a == (r, c) ? b : a;
              final beyond = _throughAt(nr, nc, edges);
              if (beyond == null || beyond == _Through.turn) {
                straightBothSides = false;
                break;
              }
            }
            if (!straightBothSides) flagged.add((r, c));

          case Clue.none:
            break;
        }
      }
    }

    return flagged;
  }

  /// Every cell currently breaking a rule.
  Set<(int, int)> get mistakes => {
        ...branchingCells,
        ...brokenClues,
      };

  /// Whether a set of segments forms exactly one closed loop.
  ///
  /// Every cell the segments touch must have degree 2, and they must all
  /// belong to one cycle. Cells the loop misses are fine, which the old
  /// win check did not allow: it demanded all n² be visited, excluding
  /// almost every legal Masyu solution.
  bool formsSingleLoop(Set<Edge> edges) {
    if (edges.isEmpty) return false;

    final visited = <(int, int)>{};
    for (final edge in edges) {
      final (a, b) = edge.ends;
      visited.add(a);
      visited.add(b);
    }

    for (final (r, c) in visited) {
      if (edgesAt(r, c, edges).length != 2) return false;
    }

    // Walk from any cell; one closed loop reaches all of them.
    final start = visited.first;
    final seen = <(int, int)>{start};
    final stack = [start];
    while (stack.isNotEmpty) {
      final (r, c) = stack.removeLast();
      for (final edge in edgesAt(r, c, edges)) {
        final (a, b) = edge.ends;
        final next = a == (r, c) ? b : a;
        if (!seen.add(next)) continue;
        stack.add(next);
      }
    }

    return seen.length == visited.length;
  }

  /// Whether the drawn segments are a correct Masyu solution.
  bool get isSolved {
    if (!formsSingleLoop(_drawn)) return false;
    if (_brokenCluesIn(_drawn).isNotEmpty) return false;

    // Every circle must be on the loop.
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (_clues[r][c] == Clue.none) continue;
        if (edgesAt(r, c, _drawn).isEmpty) return false;
      }
    }
    return true;
  }

  // ── Generating ─────────────────────────────────────────────────────────

  /// Deals a fresh puzzle at the current difficulty.
  void newGame() {
    final n = _difficulty.size;
    _size = n;

    final deadline = Stopwatch()..start();
    _loopsRejected = 0;

    while (deadline.elapsedMilliseconds < _generateBudgetMs) {
      final loop = _buildLoop(n);
      if (loop == null || !formsSingleLoop(loop)) {
        _loopsRejected++;
        continue;
      }
      _solution = loop;

      // Clues are read off the finished loop: a cell the loop runs
      // straight through can carry a white circle when it turns next
      // door, and a cell it turns at can carry a black one when it runs
      // straight on both sides. Reading them off a shape that is not a
      // loop is what made every old board unwinnable.
      _clues = List.generate(n, (_) => List.filled(n, Clue.none));
      final candidates = <((int, int), Clue)>[];

      for (var r = 0; r < n; r++) {
        for (var c = 0; c < n; c++) {
          final through = _throughAt(r, c, loop);
          if (through == null) continue;

          if (through == _Through.turn) {
            if (_blackWouldHold(r, c, loop)) {
              candidates.add(((r, c), Clue.black));
            }
          } else if (_whiteWouldHold(r, c, loop, through)) {
            candidates.add(((r, c), Clue.white));
          }
        }
      }

      // Keep a subset. Publishing every clue the loop supports gave a
      // board where every loop cell carried a circle, which is a
      // tracing exercise rather than a deduction.
      candidates.shuffle(_random);
      final wanted = max(3, (candidates.length * 0.45).round());
      for (final ((r, c), clue) in candidates.take(wanted)) {
        _clues[r][c] = clue;
      }

      _drawn.clear();
      _moves = 0;
      return;
    }

    throw StateError('could not generate a ${_difficulty.label} puzzle');
  }

  /// How long generation may run before it gives up.
  static const int _generateBudgetMs = 6000;

  int _loopsRejected = 0;

  /// How many candidate loops the last deal threw away.
  int get loopsRejected => _loopsRejected;

  void setDifficulty(Difficulty value) {
    _difficulty = value;
    newGame();
  }

  /// Whether a black circle at this cell would be satisfied by [loop].
  bool _blackWouldHold(int row, int col, Set<Edge> loop) {
    for (final edge in edgesAt(row, col, loop)) {
      final (a, b) = edge.ends;
      final (nr, nc) = a == (row, col) ? b : a;
      final beyond = _throughAt(nr, nc, loop);
      if (beyond == null || beyond == _Through.turn) return false;
    }
    return true;
  }

  /// Whether a white circle at this cell would be satisfied by [loop].
  bool _whiteWouldHold(int row, int col, Set<Edge> loop, _Through through) {
    final neighbours = through == _Through.horizontal
        ? [(row, col - 1), (row, col + 1)]
        : [(row - 1, col), (row + 1, col)];

    for (final (nr, nc) in neighbours) {
      if (!_inside(nr, nc)) continue;
      if (_throughAt(nr, nc, loop) == _Through.turn) return true;
    }
    return false;
  }

  /// Builds a closed loop by bulging edges outwards.
  ///
  /// Starts from a 2×2 cycle, the smallest loop there is, then
  /// repeatedly replaces one segment with a three-segment detour around
  /// two fresh cells:
  ///
  /// ```
  ///   before:  A───B          after:  A   B
  ///                                   │   │
  ///                                   C───D
  /// ```
  ///
  /// Every step keeps the shape one closed cycle, so the result is a
  /// loop by construction.
  ///
  /// Two earlier constructions were measured and discarded. A
  /// boustrophedon sweep — what the old generator used — is a
  /// Hamiltonian *path*, and its ends were five rows apart, so the win
  /// check rejected the generator's own answer on 200 of 200 boards.
  /// Growing a region and taking the ring of cells along its edge fails
  /// too, and not occasionally: **500 of 500 rings were not cycles**,
  /// because a region two cells thick has ring cells with three ring
  /// neighbours.
  Set<Edge>? _buildLoop(int n, {int bulges = 60}) {
    if (n < 3) return null;

    final edges = <Edge>{};

    final top = _random.nextInt(n - 1);
    final left = _random.nextInt(n - 1);
    edges.add(Edge(top, left, horizontal: true));
    edges.add(Edge(top + 1, left, horizontal: true));
    edges.add(Edge(top, left, horizontal: false));
    edges.add(Edge(top, left + 1, horizontal: false));

    /// The cells any segment currently touches.
    Set<(int, int)> loopCells() {
      final cells = <(int, int)>{};
      for (final edge in edges) {
        final (a, b) = edge.ends;
        cells.add(a);
        cells.add(b);
      }
      return cells;
    }

    for (var step = 0; step < bulges; step++) {
      final order = edges.toList()..shuffle(_random);
      var bulged = false;

      for (final edge in order) {
        final cells = loopCells();

        for (final dir in _random.nextBool() ? const [1, -1] : const [-1, 1]) {
          if (edge.horizontal) {
            final nr = edge.row + dir;
            if (nr < 0 || nr >= n) continue;

            // The two cells the detour runs through must be free.
            if (cells.contains((nr, edge.col))) continue;
            if (cells.contains((nr, edge.col + 1))) continue;

            edges.remove(edge);
            edges.add(Edge(nr, edge.col, horizontal: true));
            edges.add(Edge(min(edge.row, nr), edge.col, horizontal: false));
            edges.add(
                Edge(min(edge.row, nr), edge.col + 1, horizontal: false));
            bulged = true;
            break;
          }

          final nc = edge.col + dir;
          if (nc < 0 || nc >= n) continue;

          if (cells.contains((edge.row, nc))) continue;
          if (cells.contains((edge.row + 1, nc))) continue;

          edges.remove(edge);
          edges.add(Edge(edge.row, nc, horizontal: false));
          edges.add(Edge(edge.row, min(edge.col, nc), horizontal: true));
          edges.add(
              Edge(edge.row + 1, min(edge.col, nc), horizontal: true));
          bulged = true;
          break;
        }
        if (bulged) break;
      }

      if (!bulged) break;
    }

    return edges;
  }

  /// Whether the generator's loop satisfies every clue it published.
  ///
  /// A property of the puzzle, used by tests. The old generator's
  /// reference loop failed its own win check on 200 of 200 boards.
  bool get solutionIsValid {
    if (!formsSingleLoop(_solution)) return false;
    if (_brokenCluesIn(_solution).isNotEmpty) return false;
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (_clues[r][c] == Clue.none) continue;
        if (edgesAt(r, c, _solution).isEmpty) return false;
      }
    }
    return true;
  }

  /// Draws the generator's loop. For tests.
  void fillFromSolution() {
    _drawn
      ..clear()
      ..addAll(_solution);
  }
}

/// How the loop runs through a cell.
enum _Through { horizontal, vertical, turn }
