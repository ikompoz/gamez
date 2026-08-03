/// Pure Hitori logic — no Flutter dependencies, deterministic when given a
/// seeded [Random].
library;

import 'dart:math';

/// A cell on the board.
typedef Cell = (int row, int col);

/// What the player has decided about a square.
enum CellMark {
  /// Untouched.
  none,

  /// Painted out.
  shaded,

  /// Marked as definitely staying — a note to self, not a rule.
  circled,
}

/// Why a board is not solved yet.
enum HitoriViolation {
  /// A number appears twice unshaded in a row or column.
  duplicate,

  /// Two shaded squares share an edge.
  adjacentShaded,

  /// The unshaded squares form more than one island.
  disconnected,

  /// A shaded square whose value was not a duplicate in the first place.
  ///
  /// Shading exists to remove repeats; painting out a value that was
  /// already unique in its row and column achieves nothing. Without this
  /// rule the shipped 4×4 board had 22 "solutions", 19 of which shaded
  /// perfectly innocent squares.
  pointlessShading,
}

/// Board size.
///
/// Capped at 7×7: an 8×8 took up to 3.9s to find a uniquely-solvable board
/// and failed outright on a quarter of seeds, which is far too slow and too
/// unreliable to run when a screen opens.
enum HitoriLevel {
  easy(label: 'Easy', size: 5),
  medium(label: 'Medium', size: 6),
  hard(label: 'Hard', size: 7);

  final String label;
  final int size;

  const HitoriLevel({required this.label, required this.size});
}

/// A Hitori puzzle.
///
/// Shade squares so that no number repeats unshaded in any row or column,
/// no two shaded squares touch orthogonally, and every unshaded square is
/// reachable from every other.
class HitoriGame {
  final HitoriLevel level;
  final Random _random;

  /// Board edge length.
  ///
  /// Held separately rather than read from [_grid], because generation needs
  /// the size before the grid exists.
  late final int size;

  late List<List<int>> _grid;

  /// The squares that must be shaded. Held so a hint can be offered and so
  /// the board can be checked against a known answer.
  late Set<Cell> _solution;

  final Map<Cell, CellMark> _marks = {};

  HitoriGame({
    this.level = HitoriLevel.easy,
    Random? random,
  }) : _random = random ?? Random() {
    size = level.size;
    newGame();
  }

  /// Builds a board from an explicit grid, for tests.
  HitoriGame.fromGrid(
    List<List<int>> grid, {
    Set<Cell> solution = const {},
    this.level = HitoriLevel.easy,
    Random? random,
  }) : _random = random ?? Random() {
    size = grid.length;
    _grid = [for (final row in grid) List<int>.from(row)];
    _solution = Set.of(solution);
  }

  List<List<int>> get grid =>
      List.unmodifiable(_grid.map(List<int>.unmodifiable));

  Set<Cell> get solution => Set.unmodifiable(_solution);

  int valueAt(Cell cell) => _grid[cell.$1][cell.$2];

  CellMark markAt(Cell cell) => _marks[cell] ?? CellMark.none;

  bool isShaded(Cell cell) => markAt(cell) == CellMark.shaded;

  bool inBounds(Cell cell) {
    final (row, col) = cell;
    return row >= 0 && row < size && col >= 0 && col < size;
  }

  /// Squares the player has shaded.
  Set<Cell> get shadedCells => {
        for (var r = 0; r < size; r++)
          for (var c = 0; c < size; c++)
            if (isShaded((r, c))) (r, c),
      };

  /// How many of the required shadings are in place.
  int get correctShadings =>
      shadedCells.where(_solution.contains).length;

  int get requiredShadings => _solution.length;

  /// Cycles a square: none → shaded → circled → none.
  ///
  /// Circling is a note, not a rule — players use it to record squares they
  /// have proved must stay.
  bool cycle(Cell cell) {
    if (!inBounds(cell)) return false;

    _marks[cell] = switch (markAt(cell)) {
      CellMark.none => CellMark.shaded,
      CellMark.shaded => CellMark.circled,
      CellMark.circled => CellMark.none,
    };
    return true;
  }

  /// Sets a square's mark directly.
  bool setMark(Cell cell, CellMark mark) {
    if (!inBounds(cell)) return false;
    _marks[cell] = mark;
    return true;
  }

  void clear() => _marks.clear();

  /// Shades exactly the squares of the answer.
  void revealSolution() {
    _marks.clear();
    for (final cell in _solution) {
      _marks[cell] = CellMark.shaded;
    }
  }

  /// A square that should be shaded but is not, or null when none remain.
  Cell? hint() {
    for (final cell in _solution) {
      if (!isShaded(cell)) return cell;
    }
    return null;
  }

  /// Applies one hint.
  bool applyHint() {
    final cell = hint();
    if (cell == null) return false;

    _marks[cell] = CellMark.shaded;
    return true;
  }

  /// True when the current shading satisfies every rule.
  ///
  /// Checked against the rules rather than the stored answer, so any legal
  /// solution counts. The shipped 4x4 puzzle had 22 legal solutions and
  /// accepted only one of them, telling players their valid answer was wrong.
  bool get isSolved => violations().isEmpty;

  /// Which rules the current shading breaks.
  Set<HitoriViolation> violations() {
    final shaded = shadedCells;
    final result = <HitoriViolation>{};

    // No number twice unshaded in a row or column.
    for (var r = 0; r < size; r++) {
      final seen = <int>{};
      for (var c = 0; c < size; c++) {
        if (shaded.contains((r, c))) continue;
        if (!seen.add(_grid[r][c])) result.add(HitoriViolation.duplicate);
      }
    }
    for (var c = 0; c < size; c++) {
      final seen = <int>{};
      for (var r = 0; r < size; r++) {
        if (shaded.contains((r, c))) continue;
        if (!seen.add(_grid[r][c])) result.add(HitoriViolation.duplicate);
      }
    }

    // Shaded squares must not touch orthogonally.
    for (final cell in shaded) {
      for (final next in _orthogonal(cell)) {
        if (shaded.contains(next)) {
          result.add(HitoriViolation.adjacentShaded);
          break;
        }
      }
    }

    // Unshaded squares must form one island.
    if (!_unshadedConnected(shaded)) {
      result.add(HitoriViolation.disconnected);
    }

    // Every shaded square must have been a duplicate.
    for (final cell in shaded) {
      if (!isDuplicateCandidate(cell)) {
        result.add(HitoriViolation.pointlessShading);
        break;
      }
    }

    return result;
  }

  /// True when [cell]'s value repeats somewhere in its row or column.
  ///
  /// Only these squares are worth shading; the rule is what makes a Hitori
  /// answer unique rather than merely legal.
  bool isDuplicateCandidate(Cell cell) {
    final (row, col) = cell;
    final value = _grid[row][col];

    for (var i = 0; i < size; i++) {
      if (i != col && _grid[row][i] == value) return true;
      if (i != row && _grid[i][col] == value) return true;
    }
    return false;
  }

  /// True when [cell] currently breaks a rule the player can see.
  ///
  /// Only flags what is locally wrong — a duplicate it shares a line with,
  /// or a shaded neighbour — so the display does not light up the whole
  /// board for one mistake.
  bool isConflictAt(Cell cell) {
    final shaded = shadedCells;

    if (shaded.contains(cell)) {
      return _orthogonal(cell).any(shaded.contains);
    }

    final (row, col) = cell;
    final value = _grid[row][col];

    for (var c = 0; c < size; c++) {
      if (c == col || shaded.contains((row, c))) continue;
      if (_grid[row][c] == value) return true;
    }
    for (var r = 0; r < size; r++) {
      if (r == row || shaded.contains((r, col))) continue;
      if (_grid[r][col] == value) return true;
    }
    return false;
  }

  Iterable<Cell> _orthogonal(Cell cell) sync* {
    final (row, col) = cell;
    for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
      final next = (row + dr, col + dc);
      if (inBounds(next)) yield next;
    }
  }

  bool _unshadedConnected(Set<Cell> shaded) {
    final open = <Cell>[
      for (var r = 0; r < size; r++)
        for (var c = 0; c < size; c++)
          if (!shaded.contains((r, c))) (r, c),
    ];
    if (open.isEmpty) return false;

    final seen = <Cell>{open.first};
    final stack = <Cell>[open.first];

    while (stack.isNotEmpty) {
      final cell = stack.removeLast();
      for (final next in _orthogonal(cell)) {
        if (shaded.contains(next) || !seen.add(next)) continue;
        stack.add(next);
      }
    }
    return seen.length == open.length;
  }

  /// Deals a fresh puzzle with a unique solution.
  void newGame() {
    _marks.clear();

    for (var attempt = 0; attempt < 400; attempt++) {
      if (_tryGenerate()) return;
    }

    // Every attempt failing would mean the generator is broken rather than
    // unlucky, so surface it instead of shipping an ambiguous board.
    throw StateError('could not generate a ${level.size}x${level.size} board');
  }

  /// Builds a board by choosing the shading first, then the numbers.
  ///
  /// Working backwards guarantees a legal answer exists. The forward
  /// approach — draw numbers, then hope a unique shading exists — is what
  /// produced the shipped board with 22 solutions.
  bool _tryGenerate() {
    final n = level.size;
    final shaded = _chooseShading(n);
    if (shaded == null) return false;

    // Fill unshaded squares so every row and column is duplicate-free.
    final values = _fillUnshaded(n, shaded);
    if (values == null) return false;

    // Shaded squares take a value that duplicates something in their line,
    // which is what makes shading them necessary rather than optional.
    final grid = List.generate(n, (r) => List.filled(n, 0));
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        grid[r][c] = values[(r, c)] ?? 0;
      }
    }

    for (final cell in shaded) {
      final duplicate = _pickDuplicateValue(grid, cell, n, shaded);
      if (duplicate == null) return false;
      grid[cell.$1][cell.$2] = duplicate;
    }

    _grid = grid;
    _solution = shaded;

    // The whole point: a Hitori with two answers cannot be deduced.
    return _countSolutions(limit: 2) == 1;
  }

  /// Picks a legal set of squares to shade: none touching, and the rest
  /// still connected.
  Set<Cell>? _chooseShading(int n) {
    final candidates = <Cell>[
      for (var r = 0; r < n; r++)
        for (var c = 0; c < n; c++) (r, c),
    ]..shuffle(_random);

    final shaded = <Cell>{};
    // Around a fifth of the board, which is typical for published Hitori.
    final target = max(2, (n * n * 0.2).round());

    for (final cell in candidates) {
      if (shaded.length >= target) break;
      if (_orthogonal(cell).any(shaded.contains)) continue;

      shaded.add(cell);
      if (!_wouldStayConnected(n, shaded)) shaded.remove(cell);
    }

    return shaded.length >= 2 ? shaded : null;
  }

  bool _wouldStayConnected(int n, Set<Cell> shaded) {
    final open = <Cell>[
      for (var r = 0; r < n; r++)
        for (var c = 0; c < n; c++)
          if (!shaded.contains((r, c))) (r, c),
    ];
    if (open.isEmpty) return false;

    final seen = <Cell>{open.first};
    final stack = <Cell>[open.first];

    while (stack.isNotEmpty) {
      final (row, col) = stack.removeLast();
      for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
        final next = (row + dr, col + dc);
        if (next.$1 < 0 || next.$1 >= n || next.$2 < 0 || next.$2 >= n) {
          continue;
        }
        if (shaded.contains(next) || !seen.add(next)) continue;
        stack.add(next);
      }
    }
    return seen.length == open.length;
  }

  /// Assigns values to the unshaded squares with no repeat in any line.
  Map<Cell, int>? _fillUnshaded(int n, Set<Cell> shaded) {
    final cells = <Cell>[
      for (var r = 0; r < n; r++)
        for (var c = 0; c < n; c++)
          if (!shaded.contains((r, c))) (r, c),
    ];

    final values = <Cell, int>{};

    bool place(int index) {
      if (index == cells.length) return true;

      final cell = cells[index];
      final digits = [for (var v = 1; v <= n; v++) v]..shuffle(_random);

      for (final value in digits) {
        var clashes = false;
        for (var c = 0; c < n && !clashes; c++) {
          if (values[(cell.$1, c)] == value) clashes = true;
        }
        for (var r = 0; r < n && !clashes; r++) {
          if (values[(r, cell.$2)] == value) clashes = true;
        }
        if (clashes) continue;

        values[cell] = value;
        if (place(index + 1)) return true;
        values.remove(cell);
      }
      return false;
    }

    return place(0) ? values : null;
  }

  /// A value for a shaded square that duplicates an unshaded one in the
  /// same row or column, so shading it is actually required.
  int? _pickDuplicateValue(
    List<List<int>> grid,
    Cell cell,
    int n,
    Set<Cell> shaded,
  ) {
    final (row, col) = cell;
    final options = <int>[];

    for (var c = 0; c < n; c++) {
      if (c == col || shaded.contains((row, c))) continue;
      options.add(grid[row][c]);
    }
    for (var r = 0; r < n; r++) {
      if (r == row || shaded.contains((r, col))) continue;
      options.add(grid[r][col]);
    }

    if (options.isEmpty) return null;
    return options[_random.nextInt(options.length)];
  }

  /// Counts legal shadings, stopping at [limit].
  ///
  /// Exposed so the tests can prove every dealt board has exactly one
  /// answer.
  int countSolutions({int limit = 2}) => _countSolutions(limit: limit);

  int _countSolutions({required int limit}) {
    final n = size;

    // Only squares whose value repeats somewhere in their row or column are
    // ever candidates for shading — shading a unique value can never help,
    // and searching over all n^2 squares is what made this exponential.
    final candidates = <Cell>[];
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        var repeats = false;
        for (var i = 0; i < n && !repeats; i++) {
          if (i != c && _grid[r][i] == _grid[r][c]) repeats = true;
          if (i != r && _grid[i][c] == _grid[r][c]) repeats = true;
        }
        if (repeats) candidates.add((r, c));
      }
    }

    var found = 0;
    final shaded = <Cell>{};

    /// True when every row and column is duplicate-free given [shaded].
    bool linesAreClean() {
      for (var r = 0; r < n; r++) {
        final seen = <int>{};
        for (var c = 0; c < n; c++) {
          if (shaded.contains((r, c))) continue;
          if (!seen.add(_grid[r][c])) return false;
        }
      }
      for (var c = 0; c < n; c++) {
        final seen = <int>{};
        for (var r = 0; r < n; r++) {
          if (shaded.contains((r, c))) continue;
          if (!seen.add(_grid[r][c])) return false;
        }
      }
      return true;
    }

    void search(int index) {
      if (found >= limit) return;

      if (index == candidates.length) {
        if (linesAreClean() && _unshadedConnected(shaded)) found++;
        return;
      }

      final cell = candidates[index];

      // Shade it, if that does not touch an existing shaded square.
      if (!_orthogonal(cell).any(shaded.contains)) {
        shaded.add(cell);
        search(index + 1);
        shaded.remove(cell);
        if (found >= limit) return;
      }

      // Or leave it unshaded. Prune only when an earlier *decided* candidate
      // in the same line already holds the same value and is also unshaded —
      // that duplicate can no longer be removed, so the branch is dead.
      final (row, col) = cell;
      var deadEnd = false;
      for (var i = 0; i < index && !deadEnd; i++) {
        final other = candidates[i];
        if (shaded.contains(other)) continue;
        final sameLine = other.$1 == row || other.$2 == col;
        if (sameLine && _grid[other.$1][other.$2] == _grid[row][col]) {
          deadEnd = true;
        }
      }
      if (!deadEnd) search(index + 1);
    }

    search(0);
    return found;
  }
}
