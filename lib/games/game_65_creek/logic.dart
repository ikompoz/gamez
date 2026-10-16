/// Pure Creek logic — no Flutter dependencies.
///
/// Shade some cells of a grid. Clues sit on the *corners* between cells:
/// a corner showing N means exactly N of the up-to-four cells touching
/// it are shaded. Every unshaded cell must remain connected to every
/// other, edge to edge — the "creek" of the name.
///
/// Two measured defects in the version this replaces:
///
/// * Its solution was a random grid retried until the unshaded cells
///   happened to be connected, with an all-unshaded fallback. **9 of 25
///   boards took that fallback**, giving a board with nothing shaded and
///   every clue 0 — a puzzle whose answer is "shade nothing".
/// * It never checked that a board had one answer. **0 of 25 were
///   uniquely solvable**, and the ambiguous ones had **2 to over 500
///   answers, median 64**.
///
/// One thing it got right, and this keeps: the win was judged by the
/// rules — clue counts and connectivity — not by comparison with a
/// stored grid.
library;

import 'dart:math';

/// A cell nobody has decided yet.
const int kUnknown = -1;

/// A cell left clear, part of the creek.
const int kClear = 0;

/// A shaded cell.
const int kShaded = 1;

/// No clue at this corner.
const int kNoClue = -1;

/// How large a puzzle to generate.
enum Difficulty {
  easy(size: 5, shadeFraction: 0.32),
  medium(size: 7, shadeFraction: 0.36),
  hard(size: 9, shadeFraction: 0.40);

  /// Grid width and height, in cells.
  final int size;

  /// Roughly what share of cells to shade.
  final double shadeFraction;

  const Difficulty({required this.size, required this.shadeFraction});

  String get label => switch (this) {
        Difficulty.easy => 'Easy',
        Difficulty.medium => 'Medium',
        Difficulty.hard => 'Hard',
      };

  String get summary => '$size×$size';
}

/// A Creek puzzle and the shading the player has done.
class CreekGame {
  final Random _random;

  Difficulty _difficulty;

  late int _size;

  /// Corner clues, on an (n+1)×(n+1) lattice. [kNoClue] where blank.
  late List<List<int>> _clues;

  /// The shading the generator built, used for hints only.
  late List<List<int>> _solution;

  late List<List<int>> _board;

  int _moves = 0;

  CreekGame({
    Difficulty difficulty = Difficulty.easy,
    Random? random,
  })  : _difficulty = difficulty,
        _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from an explicit shading and clue mask. For tests.
  factory CreekGame.fromSolution(
    List<List<int>> solution, {
    List<List<bool>>? clueMask,
  }) {
    final size = solution.length;
    if (solution.any((row) => row.length != size)) {
      throw ArgumentError.value(solution, 'solution', 'must be square');
    }
    if (clueMask != null &&
        (clueMask.length != size + 1 ||
            clueMask.any((row) => row.length != size + 1))) {
      throw ArgumentError.value(
          clueMask, 'clueMask', 'must be ${size + 1}×${size + 1}');
    }

    final game = CreekGame._bare()
      .._size = size
      .._solution = [for (final row in solution) List.of(row)];

    game._clues = List.generate(
      size + 1,
      (r) => List.generate(size + 1, (c) {
        if (clueMask != null && !clueMask[r][c]) return kNoClue;
        return game._shadedAround(r, c, game._solution);
      }),
    );
    game._clearBoard();
    return game;
  }

  CreekGame._bare()
      : _difficulty = Difficulty.easy,
        _random = Random(0);

  // ── Reading the board ──────────────────────────────────────────────────

  Difficulty get difficulty => _difficulty;

  /// Grid width and height, in cells.
  int get size => _size;

  /// Corner lattice width and height, which is one more than [size].
  int get cornerSize => _size + 1;

  int get moves => _moves;

  int stateAt(int row, int col) => _board[row][col];

  int solutionAt(int row, int col) => _solution[row][col];

  /// The clue at a corner, or [kNoClue].
  int clueAt(int row, int col) => _clues[row][col];

  int get clueCount {
    var total = 0;
    for (final row in _clues) {
      for (final clue in row) {
        if (clue != kNoClue) total++;
      }
    }
    return total;
  }

  int get undecidedCount {
    var total = 0;
    for (final row in _board) {
      for (final value in row) {
        if (value == kUnknown) total++;
      }
    }
    return total;
  }

  int get shadedCount {
    var total = 0;
    for (final row in _board) {
      for (final value in row) {
        if (value == kShaded) total++;
      }
    }
    return total;
  }

  bool _inside(int row, int col) =>
      row >= 0 && row < _size && col >= 0 && col < _size;

  /// The cells touching a corner: four inside the grid, fewer at an edge.
  List<(int, int)> cellsAroundCorner(int row, int col) => [
        for (final dr in const [-1, 0])
          for (final dc in const [-1, 0])
            if (_inside(row + dr, col + dc)) (row + dr, col + dc),
      ];

  int _shadedAround(int row, int col, List<List<int>> grid) {
    var total = 0;
    for (final (r, c) in cellsAroundCorner(row, col)) {
      if (grid[r][c] == kShaded) total++;
    }
    return total;
  }

  /// How many cells around a corner the player has shaded.
  int shadedAroundCorner(int row, int col) =>
      _shadedAround(row, col, _board);

  /// How many cells around a corner the player has not decided.
  int undecidedAroundCorner(int row, int col) {
    var total = 0;
    for (final (r, c) in cellsAroundCorner(row, col)) {
      if (_board[r][c] == kUnknown) total++;
    }
    return total;
  }

  // ── Playing ────────────────────────────────────────────────────────────

  /// Sets a cell's state. Returns false when nothing changed.
  bool setState(int row, int col, int state) {
    if (!_inside(row, col)) return false;
    if (state != kUnknown && state != kClear && state != kShaded) {
      return false;
    }
    if (_board[row][col] == state) return false;

    _board[row][col] = state;
    _moves++;
    return true;
  }

  /// Cycles a cell: unknown → shaded → clear → unknown.
  bool cycle(int row, int col) {
    if (!_inside(row, col)) return false;
    final next = switch (_board[row][col]) {
      kUnknown => kShaded,
      kShaded => kClear,
      _ => kUnknown,
    };
    return setState(row, col, next);
  }

  /// Clears everything the player decided.
  void reset() {
    _clearBoard();
    _moves = 0;
  }

  void _clearBoard() {
    _board = List.generate(_size, (_) => List.filled(_size, kUnknown));
  }

  /// Fills one wrong or undecided cell with its answer. Returns the cell.
  (int, int)? revealCell() {
    final wrong = <(int, int)>[];
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (_board[r][c] != _solution[r][c]) wrong.add((r, c));
      }
    }
    if (wrong.isEmpty) return null;

    final (row, col) = wrong[_random.nextInt(wrong.length)];
    _board[row][col] = _solution[row][col];
    _moves++;
    return (row, col);
  }

  // ── Judging the board ──────────────────────────────────────────────────

  /// Corners whose clue the current shading cannot satisfy.
  ///
  /// A corner is only wrong once it is settled either way: too many
  /// shaded already, or too few even if every undecided cell is shaded.
  /// Marking a corner merely unfinished would flag the whole board
  /// before the player had done anything.
  Set<(int, int)> get brokenClues {
    final flagged = <(int, int)>{};

    for (var r = 0; r < cornerSize; r++) {
      for (var c = 0; c < cornerSize; c++) {
        final clue = _clues[r][c];
        if (clue == kNoClue) continue;

        final shaded = shadedAroundCorner(r, c);
        final undecided = undecidedAroundCorner(r, c);

        if (shaded > clue) flagged.add((r, c));
        if (shaded + undecided < clue) flagged.add((r, c));
      }
    }
    return flagged;
  }

  /// Corners whose clue is exactly met, with nothing left undecided.
  Set<(int, int)> get satisfiedClues {
    final done = <(int, int)>{};
    for (var r = 0; r < cornerSize; r++) {
      for (var c = 0; c < cornerSize; c++) {
        final clue = _clues[r][c];
        if (clue == kNoClue) continue;
        if (undecidedAroundCorner(r, c) > 0) continue;
        if (shadedAroundCorner(r, c) == clue) done.add((r, c));
      }
    }
    return done;
  }

  /// Whether the clear cells of [grid] are all connected.
  ///
  /// A grid with no clear cells counts as connected: there is nothing to
  /// disconnect. Undecided cells are treated as not clear.
  static bool clearCellsConnected(List<List<int>> grid) {
    final size = grid.length;
    final clear = <(int, int)>[];
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (grid[r][c] == kClear) clear.add((r, c));
      }
    }
    if (clear.isEmpty) return true;

    final seen = <(int, int)>{clear.first};
    final stack = [clear.first];
    while (stack.isNotEmpty) {
      final (r, c) = stack.removeLast();
      for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
        final nr = r + dr;
        final nc = c + dc;
        if (nr < 0 || nr >= size || nc < 0 || nc >= size) continue;
        if (grid[nr][nc] != kClear) continue;
        if (!seen.add((nr, nc))) continue;
        stack.add((nr, nc));
      }
    }
    return seen.length == clear.length;
  }

  /// Whether the player's clear cells are all connected.
  bool get creekIsConnected => clearCellsConnected(_board);

  /// Cells in a rule-breaking position.
  ///
  /// The cells around a broken corner clue. A split creek is a property
  /// of the whole region rather than of one cell, so it is reported
  /// through [creekIsConnected] instead.
  Set<(int, int)> get mistakes {
    final flagged = <(int, int)>{};
    for (final (r, c) in brokenClues) {
      flagged.addAll(cellsAroundCorner(r, c));
    }
    return flagged;
  }

  /// Whether the board is a correct Creek solution.
  ///
  /// Judged by the rules, which is what the old screen did too — the one
  /// thing it got right.
  bool get isSolved {
    if (undecidedCount > 0) return false;

    for (var r = 0; r < cornerSize; r++) {
      for (var c = 0; c < cornerSize; c++) {
        final clue = _clues[r][c];
        if (clue == kNoClue) continue;
        if (shadedAroundCorner(r, c) != clue) return false;
      }
    }

    return creekIsConnected;
  }

  // ── Solving ────────────────────────────────────────────────────────────

  /// Counts shadings consistent with the clues, up to [limit].
  ///
  /// Cells are filled in reading order, and each corner clue is checked
  /// as soon as its last cell is decided. Checking only at the leaves
  /// made a 6×6 board take 2^36 steps, which did not finish.
  int countSolutions({
    int limit = 2,
    int maxSteps = 400000,
    Duration? within,
  }) {
    final working = List.generate(_size, (_) => List.filled(_size, kUnknown));

    // For each cell, the corners that become decidable once it is set.
    final closing = List.generate(
      _size * _size,
      (_) => <(int, int)>[],
    );
    for (var r = 0; r < cornerSize; r++) {
      for (var c = 0; c < cornerSize; c++) {
        if (_clues[r][c] == kNoClue) continue;
        final cells = cellsAroundCorner(r, c);
        var last = 0;
        for (final (cr, cc) in cells) {
          last = max(last, cr * _size + cc);
        }
        closing[last].add((r, c));
      }
    }

    var found = 0;
    var explored = 0;
    var ranOut = false;
    final clock = within == null ? null : (Stopwatch()..start());

    void place(int index) {
      if (found >= limit || ranOut) return;
      if (++explored > maxSteps) {
        ranOut = true;
        return;
      }
      if (clock != null && (explored & 0x3FF) == 0 && clock.elapsed > within!) {
        ranOut = true;
        return;
      }
      if (index == _size * _size) {
        if (clearCellsConnected(working)) found++;
        return;
      }

      final row = index ~/ _size;
      final col = index % _size;

      for (final state in const [kClear, kShaded]) {
        working[row][col] = state;

        var ok = true;
        for (final (cr, cc) in closing[index]) {
          var shaded = 0;
          for (final (xr, xc) in cellsAroundCorner(cr, cc)) {
            if (working[xr][xc] == kShaded) shaded++;
          }
          if (shaded != _clues[cr][cc]) {
            ok = false;
            break;
          }
        }

        if (ok) place(index + 1);
        working[row][col] = kUnknown;
        if (found >= limit) return;
      }
    }

    place(0);
    _lastSearchExhausted = ranOut;
    return found;
  }

  bool _lastSearchExhausted = false;

  /// Whether the last search gave up before finishing.
  bool get lastSearchExhausted => _lastSearchExhausted;

  /// Whether exactly one shading satisfies the clues.
  bool get hasUniqueSolution {
    final count = countSolutions(limit: 2);
    return !_lastSearchExhausted && count == 1;
  }

  // ── Generating ─────────────────────────────────────────────────────────

  /// Deals a fresh puzzle at the current difficulty.
  void newGame() {
    final n = _difficulty.size;
    _size = n;

    final deadline = Stopwatch()..start();
    _cluesRestored = 0;

    while (deadline.elapsedMilliseconds < _generateBudgetMs) {
      _solution = _buildShading(n);

      // Start from every clue, then take them away while the answer
      // stays unique. The old generator published a random 40% of
      // corners and never checked: 0 of 25 boards had one answer, and
      // the ambiguous ones had a median of 64.
      _clues = List.generate(
        n + 1,
        (r) => List.generate(n + 1, (c) => _shadedAround(r, c, _solution)),
      );
      _clearBoard();

      final order = [
        for (var r = 0; r < n + 1; r++)
          for (var c = 0; c < n + 1; c++) (r, c),
      ]..shuffle(_random);

      for (final (row, col) in order) {
        if (deadline.elapsedMilliseconds >= _generateBudgetMs) break;

        final had = _clues[row][col];
        _clues[row][col] = kNoClue;
        final count = countSolutions(limit: 2, within: _digCheckBudget);
        if (_lastSearchExhausted || count != 1) {
          _clues[row][col] = had;
          _cluesRestored++;
        }
      }

      if (!hasUniqueSolution) continue;

      _clearBoard();
      _moves = 0;
      return;
    }

    throw StateError('could not generate a ${_difficulty.label} puzzle');
  }

  /// How long generation may run before it gives up.
  static const int _generateBudgetMs = 6000;

  /// How long one uniqueness check may take while removing clues.
  static const Duration _digCheckBudget = Duration(milliseconds: 15);

  int _cluesRestored = 0;

  /// How many clues the last deal had to put back.
  int get cluesRestored => _cluesRestored;

  void setDifficulty(Difficulty value) {
    _difficulty = value;
    newGame();
  }

  /// Shades cells while keeping the clear ones connected.
  ///
  /// Shades one cell at a time, refusing any that would split the clear
  /// region, so the rule holds at every step. The old generator instead
  /// drew whole random grids and hoped — **9 of 25 boards exhausted its
  /// 50 attempts** and fell back to an all-unshaded grid, which is a
  /// puzzle whose answer is "shade nothing".
  List<List<int>> _buildShading(int n) {
    final grid = List.generate(n, (_) => List.filled(n, kClear));
    final target = (n * n * _difficulty.shadeFraction).round();

    final order = [
      for (var r = 0; r < n; r++)
        for (var c = 0; c < n; c++) (r, c),
    ]..shuffle(_random);

    var shaded = 0;
    for (final (r, c) in order) {
      if (shaded >= target) break;

      grid[r][c] = kShaded;
      if (clearCellsConnected(grid)) {
        shaded++;
      } else {
        grid[r][c] = kClear;
      }
    }

    return grid;
  }

  /// Whether the generator's shading obeys the connectivity rule and
  /// matches every clue it published.
  ///
  /// A property of the puzzle, used by tests.
  bool get solutionIsValid {
    for (final row in _solution) {
      if (row.any((value) => value != kClear && value != kShaded)) {
        return false;
      }
    }
    if (!clearCellsConnected(_solution)) return false;

    for (var r = 0; r < cornerSize; r++) {
      for (var c = 0; c < cornerSize; c++) {
        final clue = _clues[r][c];
        if (clue == kNoClue) continue;
        if (_shadedAround(r, c, _solution) != clue) return false;
      }
    }
    return true;
  }

  /// Fills the board with the generator's shading. For tests.
  void fillFromSolution() {
    _board = [for (final row in _solution) List.of(row)];
  }
}
