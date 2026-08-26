/// Pure Hashiwokakero (Bridges) logic — no Flutter dependencies.
///
/// Islands carry a number; bridges run horizontally or vertically between
/// them, at most two between any pair, never crossing. Every island must
/// end with exactly its number of bridge ends, and the whole island group
/// must be connected.
///
/// Puzzles are built from a solution outwards rather than written by hand,
/// and every generated puzzle is checked by a solver before it is handed
/// to the player. The three puzzles this replaced were hardcoded with a
/// comment claiming each was "a valid Hashiwokakero configuration"; an
/// exhaustive search found **zero** solutions for all three.
library;

import 'dart:math';

/// An island: a position on the grid and the number of bridges it needs.
class Island {
  final int row;
  final int col;

  /// Bridge ends this island must finish with.
  final int required;

  const Island({
    required this.row,
    required this.col,
    required this.required,
  });

  @override
  bool operator ==(Object other) =>
      other is Island &&
      other.row == row &&
      other.col == col &&
      other.required == required;

  @override
  int get hashCode => Object.hash(row, col, required);

  @override
  String toString() => '($row,$col)=$required';
}

/// A possible bridge between two islands, identified by their indices.
class Span {
  /// The lower island index.
  final int a;

  /// The higher island index.
  final int b;

  Span(int i, int j)
      : a = i < j ? i : j,
        b = i < j ? j : i;

  bool touches(int island) => a == island || b == island;

  /// The island at the other end from [island].
  int other(int island) => island == a ? b : a;

  @override
  bool operator ==(Object other) =>
      other is Span && other.a == a && other.b == b;

  @override
  int get hashCode => Object.hash(a, b);

  @override
  String toString() => '$a-$b';
}

/// How hard a generated puzzle should be.
enum Difficulty {
  easy(gridSize: 7, islandCount: 8),
  medium(gridSize: 9, islandCount: 13),
  hard(gridSize: 11, islandCount: 20);

  final int gridSize;
  final int islandCount;

  const Difficulty({required this.gridSize, required this.islandCount});

  String get label => switch (this) {
        Difficulty.easy => 'Easy',
        Difficulty.medium => 'Medium',
        Difficulty.hard => 'Hard',
      };
}

/// A Hashiwokakero puzzle and the bridges built on it so far.
class BridgesGame {
  /// Most bridges between one pair of islands.
  static const int maxBridgesPerSpan = 2;

  final Random _random;

  Difficulty _difficulty;

  late List<Island> _islands;
  late int _gridSize;

  /// Spans a bridge could legally run along, regardless of what is built.
  late List<Span> _spans;

  /// Which spans cross which, precomputed once per puzzle.
  late Map<Span, List<Span>> _crossings;

  /// The same crossings by span index, for the solver's inner loop.
  ///
  /// Looking the index up with `indexOf` inside the search is O(spans) on
  /// the hottest path there is.
  late List<List<int>> _crossingIndices;

  final Map<Span, int> _built = {};

  int? _selected;
  int _moves = 0;

  BridgesGame({Difficulty difficulty = Difficulty.easy, Random? random})
      : _difficulty = difficulty,
        _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from explicit islands. For tests and set puzzles.
  factory BridgesGame.fromIslands(List<Island> islands, {int? gridSize}) {
    final game = BridgesGame(random: Random(0));
    game._islands = List.of(islands);
    game._gridSize = gridSize ??
        (islands.fold(0, (m, i) => max(m, max(i.row, i.col))) + 1);
    game._indexSpans();
    game._built.clear();
    game._selected = null;
    game._moves = 0;
    return game;
  }

  // ── The puzzle ─────────────────────────────────────────────────────────

  Difficulty get difficulty => _difficulty;

  int get gridSize => _gridSize;

  List<Island> get islands => List.unmodifiable(_islands);

  /// Every span a bridge could run along.
  List<Span> get spans => List.unmodifiable(_spans);

  int get moves => _moves;

  int? get selected => _selected;

  /// Bridges built along [span].
  int bridgesOn(Span span) => _built[span] ?? 0;

  /// Every span currently carrying at least one bridge.
  Map<Span, int> get builtBridges => Map.unmodifiable(_built);

  /// Bridge ends currently attached to [island].
  int degreeOf(int island) {
    var total = 0;
    for (final entry in _built.entries) {
      if (entry.key.touches(island)) total += entry.value;
    }
    return total;
  }

  /// Whether [island] has exactly the bridges it asked for.
  bool isSatisfied(int island) =>
      degreeOf(island) == _islands[island].required;

  /// Whether [island] has more bridges than it asked for.
  ///
  /// The build rules prevent this, but the screen colours islands by it
  /// and a test needs to be able to say it never happens.
  bool isOverloaded(int island) =>
      degreeOf(island) > _islands[island].required;

  /// Islands still needing bridges.
  int get unsatisfiedCount {
    var total = 0;
    for (var i = 0; i < _islands.length; i++) {
      if (!isSatisfied(i)) total++;
    }
    return total;
  }

  /// The island at a grid position, or null.
  int? islandAt(int row, int col) {
    for (var i = 0; i < _islands.length; i++) {
      if (_islands[i].row == row && _islands[i].col == col) return i;
    }
    return null;
  }

  // ── Geometry ───────────────────────────────────────────────────────────

  /// Works out every legal span and which pairs cross.
  void _indexSpans() {
    _spans = [];
    for (var i = 0; i < _islands.length; i++) {
      for (var j = i + 1; j < _islands.length; j++) {
        if (_isClearLine(i, j)) _spans.add(Span(i, j));
      }
    }

    _crossings = {
      for (final span in _spans)
        span: [
          for (final other in _spans)
            if (span != other && _spansCross(span, other)) other,
        ],
    };

    _crossingIndices = [
      for (var i = 0; i < _spans.length; i++)
        [
          for (var j = 0; j < _spans.length; j++)
            if (i != j && _spansCross(_spans[i], _spans[j])) j,
        ],
    ];
  }

  /// Whether two islands face each other with nothing in between.
  bool _isClearLine(int i, int j) {
    final a = _islands[i];
    final b = _islands[j];
    if (a.row != b.row && a.col != b.col) return false;

    if (a.row == b.row) {
      final low = min(a.col, b.col);
      final high = max(a.col, b.col);
      for (var k = 0; k < _islands.length; k++) {
        if (k == i || k == j) continue;
        final other = _islands[k];
        if (other.row == a.row && other.col > low && other.col < high) {
          return false;
        }
      }
    } else {
      final low = min(a.row, b.row);
      final high = max(a.row, b.row);
      for (var k = 0; k < _islands.length; k++) {
        if (k == i || k == j) continue;
        final other = _islands[k];
        if (other.col == a.col && other.row > low && other.row < high) {
          return false;
        }
      }
    }
    return true;
  }

  bool _isHorizontal(Span span) =>
      _islands[span.a].row == _islands[span.b].row;

  /// Whether two spans intersect. Only a horizontal and a vertical can.
  bool _spansCross(Span first, Span second) {
    final firstHorizontal = _isHorizontal(first);
    if (firstHorizontal == _isHorizontal(second)) return false;

    final horizontal = firstHorizontal ? first : second;
    final vertical = firstHorizontal ? second : first;

    final hA = _islands[horizontal.a];
    final hB = _islands[horizontal.b];
    final vA = _islands[vertical.a];
    final vB = _islands[vertical.b];

    final colLow = min(hA.col, hB.col);
    final colHigh = max(hA.col, hB.col);
    final rowLow = min(vA.row, vB.row);
    final rowHigh = max(vA.row, vB.row);

    return vA.col > colLow &&
        vA.col < colHigh &&
        hA.row > rowLow &&
        hA.row < rowHigh;
  }

  /// Whether a bridge along [span] would cut across an existing one.
  bool wouldCross(Span span) {
    for (final other in _crossings[span] ?? const <Span>[]) {
      if ((_built[other] ?? 0) > 0) return true;
    }
    return false;
  }

  // ── Building ───────────────────────────────────────────────────────────

  /// Whether the span between two islands can take another bridge.
  bool canAddBridge(int i, int j) {
    if (i == j) return false;
    final span = Span(i, j);
    if (!_spans.contains(span)) return false;

    final current = _built[span] ?? 0;
    if (current >= maxBridgesPerSpan) return false;

    // A second bridge runs alongside the first, so it cannot newly cross
    // anything — but a first one can.
    if (current == 0 && wouldCross(span)) return false;

    if (degreeOf(i) >= _islands[i].required) return false;
    if (degreeOf(j) >= _islands[j].required) return false;

    return true;
  }

  /// Cycles the bridges between two islands: none, one, two, none again.
  ///
  /// Returns false when nothing changed. Removing is always allowed, so a
  /// player can never be stuck with a bridge they cannot take back.
  bool cycleBridge(int i, int j) {
    if (i == j) return false;
    final span = Span(i, j);
    if (!_spans.contains(span)) return false;

    final current = _built[span] ?? 0;

    if (current >= maxBridgesPerSpan) {
      _built.remove(span);
      _moves++;
      return true;
    }

    if (!canAddBridge(i, j)) {
      // Full or blocked: clear it rather than leaving the tap dead, so the
      // player can always undo their way out.
      if (current > 0) {
        _built.remove(span);
        _moves++;
        return true;
      }
      return false;
    }

    _built[span] = current + 1;
    _moves++;
    return true;
  }

  /// Removes every bridge along a span.
  bool clearSpan(int i, int j) {
    final span = Span(i, j);
    if ((_built[span] ?? 0) == 0) return false;
    _built.remove(span);
    _moves++;
    return true;
  }

  /// Selects an island, or connects to the one already held.
  ///
  /// Returns true when something changed.
  bool tapIsland(int index) {
    if (index < 0 || index >= _islands.length) return false;

    final held = _selected;
    if (held == null) {
      _selected = index;
      return true;
    }

    if (held == index) {
      _selected = null;
      return true;
    }

    _selected = null;
    return cycleBridge(held, index);
  }

  void clearSelection() => _selected = null;

  /// Takes every bridge back off the board.
  void reset() {
    _built.clear();
    _selected = null;
    _moves = 0;
  }

  // ── Winning ────────────────────────────────────────────────────────────

  /// Whether every island is satisfied and all of them are connected.
  bool get isSolved {
    for (var i = 0; i < _islands.length; i++) {
      if (!isSatisfied(i)) return false;
    }
    return isConnected;
  }

  /// Whether the built bridges join every island into one group.
  bool get isConnected {
    if (_islands.isEmpty) return true;

    final neighbours = List.generate(_islands.length, (_) => <int>[]);
    for (final entry in _built.entries) {
      if (entry.value == 0) continue;
      neighbours[entry.key.a].add(entry.key.b);
      neighbours[entry.key.b].add(entry.key.a);
    }

    final seen = List.filled(_islands.length, false);
    final stack = <int>[0];
    seen[0] = true;
    var reached = 1;

    while (stack.isNotEmpty) {
      for (final next in neighbours[stack.removeLast()]) {
        if (seen[next]) continue;
        seen[next] = true;
        reached++;
        stack.add(next);
      }
    }

    return reached == _islands.length;
  }

  // ── Solving ────────────────────────────────────────────────────────────

  /// Counts solutions, stopping at [limit].
  ///
  /// Used by the generator to confirm a puzzle can be solved at all, and
  /// to prefer puzzles with exactly one answer.
  ///
  /// [maxSteps] caps the search. Exhaustive counting has no useful worst
  /// case: measured while generating, most puzzles resolve in under a
  /// millisecond but one hard layout in five took **35 seconds**. Hitting
  /// the cap returns [exhausted] rather than a wrong count, and the
  /// generator treats that as a puzzle not worth offering.
  int countSolutions({int limit = 2, int maxSteps = 200000}) {
    final degrees = List.filled(_islands.length, 0);
    final assigned = List.filled(_spans.length, 0);
    var found = 0;
    var steps = 0;
    var ranOut = false;

    bool connectedWith() {
      final neighbours = List.generate(_islands.length, (_) => <int>[]);
      for (var i = 0; i < _spans.length; i++) {
        if (assigned[i] == 0) continue;
        neighbours[_spans[i].a].add(_spans[i].b);
        neighbours[_spans[i].b].add(_spans[i].a);
      }
      final seen = List.filled(_islands.length, false);
      final stack = <int>[0];
      seen[0] = true;
      var reached = 1;
      while (stack.isNotEmpty) {
        for (final next in neighbours[stack.removeLast()]) {
          if (seen[next]) continue;
          seen[next] = true;
          reached++;
          stack.add(next);
        }
      }
      return reached == _islands.length;
    }

    void search(int index) {
      if (found >= limit || ranOut) return;
      if (++steps > maxSteps) {
        ranOut = true;
        return;
      }

      if (index == _spans.length) {
        for (var i = 0; i < _islands.length; i++) {
          if (degrees[i] != _islands[i].required) return;
        }
        if (connectedWith()) found++;
        return;
      }

      final span = _spans[index];
      for (var count = 0; count <= maxBridgesPerSpan; count++) {
        if (count > 0) {
          var blocked = false;
          for (final other in _crossingIndices[index]) {
            if (assigned[other] > 0) {
              blocked = true;
              break;
            }
          }
          if (blocked) break;
        }
        if (degrees[span.a] + count > _islands[span.a].required) break;
        if (degrees[span.b] + count > _islands[span.b].required) break;

        assigned[index] = count;
        degrees[span.a] += count;
        degrees[span.b] += count;
        search(index + 1);
        degrees[span.a] -= count;
        degrees[span.b] -= count;
        assigned[index] = 0;

        if (found >= limit) return;
      }
    }

    search(0);
    return ranOut ? exhausted : found;
  }

  /// Returned by [countSolutions] when the search ran out of budget.
  static const int exhausted = -1;

  /// The bridges of one solution, or null when there is none.
  ///
  /// Used by tests to play a puzzle through, and available to the screen
  /// should it ever offer a hint.
  Map<Span, int>? solve({int maxSteps = 200000}) {
    final degrees = List.filled(_islands.length, 0);
    final assigned = List.filled(_spans.length, 0);
    Map<Span, int>? answer;
    var steps = 0;

    bool connectedWith() {
      final neighbours = List.generate(_islands.length, (_) => <int>[]);
      for (var i = 0; i < _spans.length; i++) {
        if (assigned[i] == 0) continue;
        neighbours[_spans[i].a].add(_spans[i].b);
        neighbours[_spans[i].b].add(_spans[i].a);
      }
      final seen = List.filled(_islands.length, false);
      final stack = <int>[0];
      seen[0] = true;
      var reached = 1;
      while (stack.isNotEmpty) {
        for (final next in neighbours[stack.removeLast()]) {
          if (seen[next]) continue;
          seen[next] = true;
          reached++;
          stack.add(next);
        }
      }
      return reached == _islands.length;
    }

    void search(int index) {
      if (answer != null || ++steps > maxSteps) return;

      if (index == _spans.length) {
        for (var i = 0; i < _islands.length; i++) {
          if (degrees[i] != _islands[i].required) return;
        }
        if (!connectedWith()) return;
        answer = {
          for (var i = 0; i < _spans.length; i++)
            if (assigned[i] > 0) _spans[i]: assigned[i],
        };
        return;
      }

      final span = _spans[index];
      for (var count = 0; count <= maxBridgesPerSpan; count++) {
        if (count > 0) {
          var blocked = false;
          for (final other in _crossingIndices[index]) {
            if (assigned[other] > 0) {
              blocked = true;
              break;
            }
          }
          if (blocked) break;
        }
        if (degrees[span.a] + count > _islands[span.a].required) break;
        if (degrees[span.b] + count > _islands[span.b].required) break;

        assigned[index] = count;
        degrees[span.a] += count;
        degrees[span.b] += count;
        search(index + 1);
        degrees[span.a] -= count;
        degrees[span.b] -= count;
        assigned[index] = 0;

        if (answer != null) return;
      }
    }

    search(0);
    return answer;
  }

  /// Whether this puzzle has at least one solution.
  bool get isSolvable => countSolutions(limit: 1) > 0;

  /// Whether this puzzle has exactly one solution.
  bool get hasUniqueSolution => countSolutions(limit: 2) == 1;

  // ── Generating ─────────────────────────────────────────────────────────

  /// Generates a fresh puzzle at the current difficulty.
  void newGame() {
    for (var attempt = 0; attempt < 200; attempt++) {
      if (_tryGenerate()) {
        _built.clear();
        _selected = null;
        _moves = 0;
        return;
      }
    }

    // Nothing usable came out. Rather than hand over a puzzle that cannot
    // be finished — the exact failure this replaced — fall back to a
    // small arrangement that is solvable by construction.
    _islands = const [
      Island(row: 0, col: 0, required: 2),
      Island(row: 0, col: 2, required: 2),
      Island(row: 2, col: 2, required: 2),
      Island(row: 2, col: 0, required: 2),
    ];
    _gridSize = 3;
    _indexSpans();
    _built.clear();
    _selected = null;
    _moves = 0;
  }

  /// The fewest islands a generated puzzle may have.
  int get _minimumIslands => max(4, (_difficulty.islandCount * 0.6).round());

  void setDifficulty(Difficulty value) {
    _difficulty = value;
    newGame();
  }

  /// Grows a connected bridge layout, then reads the island numbers off it.
  ///
  /// Building a solution first and describing it afterwards is what makes
  /// the puzzle solvable: the numbers are a fact about a layout that
  /// exists, not a guess that has to be checked later.
  bool _tryGenerate() {
    final size = _difficulty.gridSize;
    final wanted = _difficulty.islandCount;

    final placed = <Island>[];
    final positions = <(int, int)>{};
    final solution = <_Link, int>{};

    // Start somewhere near the middle so growth has room in every
    // direction.
    var current = (size ~/ 2, size ~/ 2);
    positions.add(current);
    placed.add(Island(row: current.$1, col: current.$2, required: 0));

    while (placed.length < wanted) {
      final from = _random.nextInt(placed.length);
      final origin = (placed[from].row, placed[from].col);

      final directions = [(-1, 0), (1, 0), (0, -1), (0, 1)]..shuffle(_random);
      var grew = false;

      for (final (dRow, dCol) in directions) {
        // Two or three cells away, so bridges have visible length and
        // islands do not sit shoulder to shoulder.
        final distance = 2 + _random.nextInt(2);
        final target = (
          origin.$1 + dRow * distance,
          origin.$2 + dCol * distance,
        );

        if (target.$1 < 0 || target.$1 >= size) continue;
        if (target.$2 < 0 || target.$2 >= size) continue;
        if (positions.contains(target)) continue;
        if (_hasNeighbourAt(positions, target)) continue;
        if (_lineBlocked(positions, origin, target)) continue;

        final bridges = 1 + _random.nextInt(maxBridgesPerSpan);
        final key = _spanKey(origin, target);
        if (_crossesSolution(solution, origin, target)) continue;

        positions.add(target);
        placed.add(Island(row: target.$1, col: target.$2, required: 0));
        solution[key] = bridges;
        grew = true;
        break;
      }

      if (!grew) {
        // This seed grew into a corner; the caller retries.
        if (placed.length < wanted ~/ 2) return false;
        break;
      }
    }

    // Growth rarely reaches the target exactly — it runs out of room
    // first. Rejecting anything short means burning attempts on layouts
    // that were perfectly good, which is what made the hard setting take
    // seconds per puzzle.
    if (placed.length < _minimumIslands) return false;

    // Read each island's number off the layout that was just built.
    final degrees = <(int, int), int>{};
    for (final entry in solution.entries) {
      final link = entry.key;
      degrees[link.from] = (degrees[link.from] ?? 0) + entry.value;
      degrees[link.to] = (degrees[link.to] ?? 0) + entry.value;
    }

    _islands = [
      for (final island in placed)
        Island(
          row: island.row,
          col: island.col,
          required: degrees[(island.row, island.col)] ?? 0,
        ),
    ];

    // An island needing nothing is not a puzzle, it is decoration.
    if (_islands.any((island) => island.required == 0)) return false;

    _gridSize = size;
    _indexSpans();

    // The layout that produced these numbers is one solution, but the
    // numbers may permit others. A puzzle with a single answer is what
    // makes the deduction sound, so those are preferred.
    return hasUniqueSolution;
  }

  static _Link _spanKey((int, int) a, (int, int) b) =>
      (a.$1 < b.$1 || (a.$1 == b.$1 && a.$2 <= b.$2))
          ? _Link(a, b)
          : _Link(b, a);

  /// Whether a cell orthogonally touches an existing island.
  static bool _hasNeighbourAt(Set<(int, int)> taken, (int, int) cell) {
    for (final (dRow, dCol) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
      if (taken.contains((cell.$1 + dRow, cell.$2 + dCol))) return true;
    }
    return false;
  }

  /// Whether an island already sits between two positions.
  static bool _lineBlocked(
    Set<(int, int)> taken,
    (int, int) from,
    (int, int) to,
  ) {
    if (from.$1 == to.$1) {
      final low = min(from.$2, to.$2);
      final high = max(from.$2, to.$2);
      for (var col = low + 1; col < high; col++) {
        if (taken.contains((from.$1, col))) return true;
      }
    } else {
      final low = min(from.$1, to.$1);
      final high = max(from.$1, to.$1);
      for (var row = low + 1; row < high; row++) {
        if (taken.contains((row, from.$2))) return true;
      }
    }
    return false;
  }

  /// Whether a proposed bridge would cross one already in the solution.
  static bool _crossesSolution(
    Map<_Link, int> solution,
    (int, int) from,
    (int, int) to,
  ) {
    final horizontal = from.$1 == to.$1;

    for (final link in solution.keys) {
      final a = link.from;
      final b = link.to;
      final otherHorizontal = a.$1 == b.$1;
      if (horizontal == otherHorizontal) continue;

      final (hA, hB) = horizontal ? (from, to) : (a, b);
      final (vA, vB) = horizontal ? (a, b) : (from, to);

      final colLow = min(hA.$2, hB.$2);
      final colHigh = max(hA.$2, hB.$2);
      final rowLow = min(vA.$1, vB.$1);
      final rowHigh = max(vA.$1, vB.$1);

      if (vA.$2 > colLow &&
          vA.$2 < colHigh &&
          hA.$1 > rowLow &&
          hA.$1 < rowHigh) {
        return true;
      }
    }
    return false;
  }
}

/// A bridge in a generated solution, keyed by its two endpoints.
///
/// A plain record of two records works but fights the type checker at
/// every destructuring site; a named class keeps the generator readable.
class _Link {
  final (int, int) from;
  final (int, int) to;

  const _Link(this.from, this.to);

  @override
  bool operator ==(Object other) =>
      other is _Link && other.from == from && other.to == to;

  @override
  int get hashCode => Object.hash(from, to);
}
