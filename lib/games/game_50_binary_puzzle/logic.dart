/// Pure Binary Puzzle (Takuzu) logic — no Flutter dependencies.
///
/// Fill a square grid with 0s and 1s so that:
///   - no three of the same value sit next to each other, across or down
///   - every row and column holds as many 0s as 1s
///   - no two rows are identical, and no two columns are identical
///
/// Puzzles are dug out of a solved grid one clue at a time and checked
/// after every removal, so the answer stays unique. The version this
/// replaced blanked 40% of cells at random: measured over 40 puzzles per
/// size, 25% of the 6×6 boards and 35% of the 8×8 boards had more than
/// one solution, which makes a deduction puzzle a guessing game.
library;

import 'dart:math';

/// A cell that has not been filled in.
const int kEmpty = -1;

/// How large a puzzle to generate.
enum Difficulty {
  easy(size: 6),
  medium(size: 8),
  hard(size: 10);

  /// Grid width and height. Always even, so rows can balance.
  final int size;

  const Difficulty({required this.size});

  String get label => switch (this) {
    Difficulty.easy => 'Easy',
    Difficulty.medium => 'Medium',
    Difficulty.hard => 'Hard',
  };
}

/// A Binary Puzzle and the player's progress through it.
class BinaryPuzzleGame {
  final Random _random;

  Difficulty _difficulty;

  /// The player's grid. [kEmpty], 0 or 1.
  late List<List<int>> _board;

  /// Which cells were given as clues and cannot be changed.
  late List<List<bool>> _fixed;

  /// The answer, kept for checking a cell and for the reveal.
  late List<List<int>> _solution;

  int _moves = 0;

  BinaryPuzzleGame({Difficulty difficulty = Difficulty.easy, Random? random})
    : _difficulty = difficulty,
      _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from a picture, where `.` is an empty cell.
  ///
  /// Every filled cell is treated as a clue. For tests.
  factory BinaryPuzzleGame.fromRows(List<String> picture) {
    final size = picture.length;
    final game = BinaryPuzzleGame(random: Random(0));
    game._difficulty = Difficulty.values.firstWhere(
      (d) => d.size == size,
      orElse: () => Difficulty.easy,
    );
    game._board = [
      for (final line in picture)
        [for (final ch in line.split('')) ch == '.' ? kEmpty : int.parse(ch)],
    ];
    game._fixed = [
      for (final line in picture) [for (final ch in line.split('')) ch != '.'],
    ];
    game._solution = [for (final row in game._board) List.of(row)];
    game._moves = 0;
    return game;
  }

  // ── Reading the board ──────────────────────────────────────────────────

  Difficulty get difficulty => _difficulty;

  /// Grid width and height.
  int get size => _board.length;

  /// How many of each value belong in a row or column.
  int get halfSize => size ~/ 2;

  int get moves => _moves;

  /// The value at a cell: [kEmpty], 0 or 1.
  int valueAt(int row, int col) => _board[row][col];

  /// Whether a cell was given as a clue.
  bool isFixed(int row, int col) => _fixed[row][col];

  /// The answer at a cell.
  int solutionAt(int row, int col) => _solution[row][col];

  /// Cells still empty.
  int get emptyCount {
    var total = 0;
    for (final row in _board) {
      for (final value in row) {
        if (value == kEmpty) total++;
      }
    }
    return total;
  }

  /// Clues the puzzle started with.
  int get clueCount {
    var total = 0;
    for (final row in _fixed) {
      for (final fixed in row) {
        if (fixed) total++;
      }
    }
    return total;
  }

  /// Whether the grid is full and every rule is met.
  bool get isSolved => emptyCount == 0 && conflicts().isEmpty;

  // ── Playing ────────────────────────────────────────────────────────────

  /// Cycles a cell: empty, 0, 1, empty. Returns false for a clue.
  bool cycleCell(int row, int col) {
    if (_fixed[row][col]) return false;
    _board[row][col] = switch (_board[row][col]) {
      kEmpty => 0,
      0 => 1,
      _ => kEmpty,
    };
    _moves++;
    return true;
  }

  /// Sets a cell directly. Returns false for a clue.
  bool setCell(int row, int col, int value) {
    if (_fixed[row][col]) return false;
    if (_board[row][col] == value) return false;
    _board[row][col] = value;
    _moves++;
    return true;
  }

  /// Empties every cell the player filled in.
  void reset() {
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (!_fixed[r][c]) _board[r][c] = kEmpty;
      }
    }
    _moves = 0;
  }

  /// Fills one empty cell correctly. Returns its position, or null.
  ///
  /// A cell is only ever filled with the value from the stored solution,
  /// which is sound because the puzzle is generated with a unique answer.
  (int, int)? revealCell() {
    final empty = <(int, int)>[];
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (_board[r][c] != _solution[r][c]) empty.add((r, c));
      }
    }
    if (empty.isEmpty) return null;

    final (row, col) = empty[_random.nextInt(empty.length)];
    _board[row][col] = _solution[row][col];
    _moves++;
    return (row, col);
  }

  /// Whether every filled cell matches the answer.
  bool get matchesSolution {
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (_board[r][c] == kEmpty) continue;
        if (_board[r][c] != _solution[r][c]) return false;
      }
    }
    return true;
  }

  // ── Rules ──────────────────────────────────────────────────────────────

  /// Every cell breaking a rule, as `(row, col)` pairs.
  ///
  /// Only complete rows and columns are compared for duplicates: two
  /// half-filled rows that happen to match so far are not yet a mistake.
  Set<(int, int)> conflicts() {
    final flagged = <(int, int)>{};

    for (var r = 0; r < size; r++) {
      _checkLine(
        flagged,
        length: size,
        valueAt: (i) => _board[r][i],
        mark: (i) => flagged.add((r, i)),
      );
    }

    for (var c = 0; c < size; c++) {
      _checkLine(
        flagged,
        length: size,
        valueAt: (i) => _board[i][c],
        mark: (i) => flagged.add((i, c)),
      );
    }

    _flagDuplicates(
      flagged,
      lineOf: (r) => _board[r],
      mark: (r, i) => flagged.add((r, i)),
    );
    _flagDuplicates(
      flagged,
      lineOf: (c) => [for (var r = 0; r < size; r++) _board[r][c]],
      mark: (c, i) => flagged.add((i, c)),
    );

    return flagged;
  }

  /// Flags runs of three and any line holding too many of one value.
  void _checkLine(
    Set<(int, int)> flagged, {
    required int length,
    required int Function(int) valueAt,
    required void Function(int) mark,
  }) {
    for (var i = 0; i + 2 < length; i++) {
      final value = valueAt(i);
      if (value == kEmpty) continue;
      if (valueAt(i + 1) != value || valueAt(i + 2) != value) continue;
      mark(i);
      mark(i + 1);
      mark(i + 2);
    }

    var ones = 0;
    var zeros = 0;
    for (var i = 0; i < length; i++) {
      if (valueAt(i) == 1) ones++;
      if (valueAt(i) == 0) zeros++;
    }
    if (ones > halfSize || zeros > halfSize) {
      for (var i = 0; i < length; i++) {
        if (valueAt(i) != kEmpty) mark(i);
      }
    }
  }

  void _flagDuplicates(
    Set<(int, int)> flagged, {
    required List<int> Function(int) lineOf,
    required void Function(int, int) mark,
  }) {
    final seen = <String, List<int>>{};
    for (var i = 0; i < size; i++) {
      final line = lineOf(i);
      if (line.contains(kEmpty)) continue;
      seen.putIfAbsent(line.join(), () => []).add(i);
    }
    for (final group in seen.values) {
      if (group.length < 2) continue;
      for (final index in group) {
        for (var j = 0; j < size; j++) {
          mark(index, j);
        }
      }
    }
  }

  // ── Solving ────────────────────────────────────────────────────────────

  /// Whether [grid] breaks no rule so far, treating empties as unknown.
  static bool _isConsistent(List<List<int>> grid, int size, int half) {
    bool lineOk(int Function(int) valueAt) {
      var ones = 0;
      var zeros = 0;
      for (var i = 0; i < size; i++) {
        final value = valueAt(i);
        if (value == 1) ones++;
        if (value == 0) zeros++;
        if (i >= 2 &&
            value != kEmpty &&
            valueAt(i - 1) == value &&
            valueAt(i - 2) == value) {
          return false;
        }
      }
      return ones <= half && zeros <= half;
    }

    for (var r = 0; r < size; r++) {
      if (!lineOk((i) => grid[r][i])) return false;
    }
    for (var c = 0; c < size; c++) {
      if (!lineOk((i) => grid[i][c])) return false;
    }

    final rows = <String>{};
    for (var r = 0; r < size; r++) {
      if (grid[r].contains(kEmpty)) continue;
      if (!rows.add(grid[r].join())) return false;
    }
    final cols = <String>{};
    for (var c = 0; c < size; c++) {
      final line = [for (var r = 0; r < size; r++) grid[r][c]];
      if (line.contains(kEmpty)) continue;
      if (!cols.add(line.join())) return false;
    }
    return true;
  }

  /// Counts how many ways [grid] can be completed, stopping at [limit].
  ///
  /// [maxSteps] caps the work. An exhaustive count has no useful worst
  /// case: while digging a 10x10 puzzle, an unbudgeted search took **81
  /// seconds** on one board. Running out returns [exhausted], which the
  /// generator treats as "do not remove this clue" rather than as a
  /// count it can trust.
  static int countCompletions(
    List<List<int>> grid,
    int size, {
    int limit = 2,
    int maxSteps = 60000,
  }) {
    final half = size ~/ 2;
    final working = [for (final row in grid) List.of(row)];
    var found = 0;
    var steps = 0;
    var ranOut = false;

    void search(int index) {
      if (found >= limit || ranOut) return;
      if (++steps > maxSteps) {
        ranOut = true;
        return;
      }
      if (index == size * size) {
        if (_isConsistent(working, size, half)) found++;
        return;
      }

      final row = index ~/ size;
      final col = index % size;

      if (working[row][col] != kEmpty) {
        if (_isConsistent(working, size, half)) search(index + 1);
        return;
      }

      for (final value in const [0, 1]) {
        working[row][col] = value;
        if (_isConsistent(working, size, half)) search(index + 1);
        working[row][col] = kEmpty;
        if (found >= limit) return;
      }
    }

    search(0);
    return ranOut ? exhausted : found;
  }

  /// Returned by [countCompletions] when the search ran out of budget.
  static const int exhausted = -1;

  /// Whether the current clues admit exactly one answer.
  bool get hasUniqueSolution {
    final clues = [
      for (var r = 0; r < size; r++)
        [for (var c = 0; c < size; c++) _fixed[r][c] ? _board[r][c] : kEmpty],
    ];
    return countCompletions(clues, size) == 1;
  }

  // ── Generating ─────────────────────────────────────────────────────────

  /// Deals a fresh puzzle at the current difficulty.
  void newGame() {
    final n = _difficulty.size;
    final solution = _buildSolution(n);
    _solution = solution;

    // Dig clues out one at a time, keeping the answer unique. Blanking a
    // fixed fraction at random — what the shipped version did — left 25%
    // of easy puzzles and 35% of medium ones with several answers.
    final grid = [for (final row in solution) List.of(row)];
    final order = [
      for (var r = 0; r < n; r++)
        for (var c = 0; c < n; c++) (r, c),
    ]..shuffle(_random);

    // Digging stops once few enough clues remain rather than trying every
    // cell. Each attempted removal costs a uniqueness check, and on a
    // 10×10 that is a hundred searches — measured at 9.5 seconds for one
    // puzzle. Real Takuzu puzzles leave roughly a quarter of the grid
    // showing, so there is nothing to gain from grinding past that.
    final floor = (n * n * _clueFloor).round();
    var remaining = n * n;

    // A wall-clock budget as well as a clue floor. The floor bounds the
    // number of removals but not their cost: measured on 10×10 boards,
    // the median puzzle took 1.8 seconds and the slowest **12**, because
    // a single check can be far dearer than the rest put together. A
    // puzzle that stops digging early is merely easier, which is a much
    // better outcome than one the player waits twelve seconds for.
    final deadline = Stopwatch()..start();

    for (final (row, col) in order) {
      if (remaining <= floor) break;
      if (deadline.elapsedMilliseconds > _digBudgetMs) break;
      final saved = grid[row][col];
      grid[row][col] = kEmpty;
      // Anything other than exactly one answer puts the clue back, which
      // covers [exhausted] too: a removal whose consequences could not be
      // checked is not one worth making.
      if (countCompletions(grid, n) != 1) {
        grid[row][col] = saved;
      } else {
        remaining--;
      }
    }

    _board = [for (final row in grid) List.of(row)];
    _fixed = [
      for (final row in grid) [for (final value in row) value != kEmpty],
    ];
    _moves = 0;
  }

  /// The share of the grid left showing when digging stops.
  static const double _clueFloor = 0.28;

  /// How long digging may take before it settles for what it has.
  static const int _digBudgetMs = 400;

  void setDifficulty(Difficulty value) {
    _difficulty = value;
    newGame();
  }

  /// Builds a filled grid obeying every rule.
  ///
  /// Rows are tried in a shuffled order so the result is not the same
  /// board every time, and the search backtracks a whole row at a step —
  /// filling cell by cell wastes most of its time discovering that a row
  /// it has nearly finished cannot balance.
  List<List<int>> _buildSolution(int n) {
    final half = n ~/ 2;
    final candidates = _balancedRows(n, half)..shuffle(_random);
    final grid = <List<int>>[];

    bool columnsOk() {
      final filled = grid.length;
      for (var c = 0; c < n; c++) {
        var ones = 0;
        var zeros = 0;
        var run = 1;
        for (var r = 0; r < filled; r++) {
          final value = grid[r][c];
          if (value == 1) ones++;
          if (value == 0) zeros++;
          if (r > 0 && grid[r - 1][c] == value) {
            run++;
            if (run >= 3) return false;
          } else {
            run = 1;
          }
        }
        if (ones > half || zeros > half) return false;
      }

      if (filled < n) return true;

      final seen = <String>{};
      for (var c = 0; c < n; c++) {
        final line = [for (var r = 0; r < n; r++) grid[r][c]].join();
        if (!seen.add(line)) return false;
      }
      return true;
    }

    bool place(int row) {
      if (row == n) return true;
      for (final candidate in candidates) {
        if (grid.any((existing) => _sameRow(existing, candidate))) continue;
        grid.add(candidate);
        if (columnsOk() && place(row + 1)) return true;
        grid.removeLast();
      }
      return false;
    }

    if (place(0)) return [for (final row in grid) List.of(row)];

    // Unreachable for the sizes offered — every one has thousands of
    // valid grids — but a wrong board must never be handed out. The
    // shipped fallback was a checkerboard, whose rows all repeat, so it
    // broke the very rule the player is asked to satisfy.
    throw StateError('no valid $n×$n grid could be built');
  }

  static bool _sameRow(List<int> a, List<int> b) {
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  /// Every row of [n] cells that balances and has no run of three.
  static List<List<int>> _balancedRows(int n, int half) {
    final rows = <List<int>>[];
    final current = List.filled(n, 0);

    void build(int index, int ones, int zeros) {
      if (ones > half || zeros > half) return;
      if (index >= 3 &&
          current[index - 1] == current[index - 2] &&
          current[index - 2] == current[index - 3]) {
        return;
      }
      if (index == n) {
        rows.add(List.of(current));
        return;
      }
      for (final value in const [0, 1]) {
        current[index] = value;
        build(
          index + 1,
          ones + (value == 1 ? 1 : 0),
          zeros + (value == 0 ? 1 : 0),
        );
      }
    }

    build(0, 0, 0);
    return rows;
  }
}
