/// Pure Yin-Yang logic — no Flutter dependencies.
///
/// Colour every cell black or white so that each colour forms a single
/// orthogonally connected region, and no 2×2 block is all one colour.
/// Some cells are given.
///
/// The version this replaces was unsolvable. Its generator started from
/// a random grid and repaired 2×2 violations by flipping a cell of the
/// offending block — but it never looked at connectivity, so it could
/// not satisfy a rule it never checked: **a valid grid came out 0 times
/// in 2000 attempts**. After 100 failures it fell back to a
/// checkerboard, which **all 40 sampled boards did**, and a
/// checkerboard is itself illegal — each colour forms diagonal stripes
/// that are not orthogonally connected. Clues read off it therefore
/// described a board with no answer at all: **37 of 40 puzzles had zero
/// solutions**, and the remaining three were ambiguous. None was
/// uniquely solvable.
///
/// One thing the old screen got right, and this keeps: the win was
/// judged by the rules rather than by comparison with a stored grid.
library;

import 'dart:math';

/// A cell nobody has coloured.
const int kEmpty = -1;

/// The lighter colour.
const int kWhite = 0;

/// The darker colour.
const int kBlack = 1;

/// How large a puzzle to generate.
enum Difficulty {
  easy(size: 6, clueFraction: 0.36),
  medium(size: 8, clueFraction: 0.30),
  hard(size: 10, clueFraction: 0.26);

  /// Grid width and height.
  final int size;

  /// Roughly what share of cells to give away.
  final double clueFraction;

  const Difficulty({required this.size, required this.clueFraction});

  String get label => switch (this) {
        Difficulty.easy => 'Easy',
        Difficulty.medium => 'Medium',
        Difficulty.hard => 'Hard',
      };

  String get summary => '$size×$size';
}

/// A Yin-Yang puzzle and the colours the player has placed.
class YinYangGame {
  final Random _random;

  Difficulty _difficulty;

  late int _size;

  /// The arrangement the generator built, used for hints only.
  late List<List<int>> _solution;

  /// `_given[r][c]` holds a clue's colour, or [kEmpty].
  late List<List<int>> _given;

  late List<List<int>> _board;

  int _moves = 0;

  YinYangGame({
    Difficulty difficulty = Difficulty.easy,
    Random? random,
  })  : _difficulty = difficulty,
        _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from an explicit solution and clue mask. For tests.
  factory YinYangGame.fromSolution(
    List<List<int>> solution, {
    List<List<bool>>? given,
  }) {
    final size = solution.length;
    if (solution.any((row) => row.length != size)) {
      throw ArgumentError.value(solution, 'solution', 'must be square');
    }

    final game = YinYangGame._bare()
      .._size = size
      .._solution = [for (final row in solution) List.of(row)];
    game._given = List.generate(
      size,
      (r) => List.generate(
        size,
        (c) => (given?[r][c] ?? false) ? solution[r][c] : kEmpty,
      ),
    );
    game._resetBoard();
    return game;
  }

  YinYangGame._bare()
      : _difficulty = Difficulty.easy,
        _random = Random(0);

  // ── Reading the board ──────────────────────────────────────────────────

  Difficulty get difficulty => _difficulty;

  int get size => _size;

  int get moves => _moves;

  int colourAt(int row, int col) => _board[row][col];

  int solutionAt(int row, int col) => _solution[row][col];

  bool isGiven(int row, int col) => _given[row][col] != kEmpty;

  int get clueCount {
    var total = 0;
    for (final row in _given) {
      for (final value in row) {
        if (value != kEmpty) total++;
      }
    }
    return total;
  }

  int get emptyCount {
    var total = 0;
    for (final row in _board) {
      for (final value in row) {
        if (value == kEmpty) total++;
      }
    }
    return total;
  }

  bool _inside(int row, int col) =>
      row >= 0 && row < _size && col >= 0 && col < _size;

  // ── Playing ────────────────────────────────────────────────────────────

  /// Sets a cell's colour. [kEmpty] clears it. Returns false when refused.
  bool setColour(int row, int col, int colour) {
    if (!_inside(row, col)) return false;
    if (isGiven(row, col)) return false;
    if (colour != kEmpty && colour != kWhite && colour != kBlack) return false;
    if (_board[row][col] == colour) return false;

    _board[row][col] = colour;
    _moves++;
    return true;
  }

  /// Cycles a cell: empty → white → black → empty.
  bool cycle(int row, int col) {
    if (!_inside(row, col) || isGiven(row, col)) return false;
    final next = switch (_board[row][col]) {
      kEmpty => kWhite,
      kWhite => kBlack,
      _ => kEmpty,
    };
    return setColour(row, col, next);
  }

  /// Clears everything the player placed.
  void reset() {
    _resetBoard();
    _moves = 0;
  }

  void _resetBoard() {
    _board = [for (final row in _given) List.of(row)];
  }

  /// Fills one wrong or empty cell with its answer. Returns the cell.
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

  /// The top-left corner of every 2×2 block that is all one colour.
  Set<(int, int)> get squareBlocks {
    final flagged = <(int, int)>{};
    for (var r = 0; r + 1 < _size; r++) {
      for (var c = 0; c + 1 < _size; c++) {
        final value = _board[r][c];
        if (value == kEmpty) continue;
        if (_board[r + 1][c] == value &&
            _board[r][c + 1] == value &&
            _board[r + 1][c + 1] == value) {
          flagged.add((r, c));
        }
      }
    }
    return flagged;
  }

  /// Cells inside a 2×2 block of one colour.
  Set<(int, int)> get squareCells {
    final flagged = <(int, int)>{};
    for (final (r, c) in squareBlocks) {
      flagged.addAll([(r, c), (r + 1, c), (r, c + 1), (r + 1, c + 1)]);
    }
    return flagged;
  }

  /// Whether a colour's cells form one connected region on [grid].
  ///
  /// A colour with no cells counts as connected: an empty region is not
  /// yet a mistake, only an unfinished board.
  static bool isConnectedOn(List<List<int>> grid, int colour) {
    final size = grid.length;
    final own = <(int, int)>[];
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (grid[r][c] == colour) own.add((r, c));
      }
    }
    if (own.isEmpty) return true;

    final seen = <(int, int)>{own.first};
    final stack = [own.first];
    while (stack.isNotEmpty) {
      final (r, c) = stack.removeLast();
      for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
        final nr = r + dr;
        final nc = c + dc;
        if (nr < 0 || nr >= size || nc < 0 || nc >= size) continue;
        if (grid[nr][nc] != colour) continue;
        if (!seen.add((nr, nc))) continue;
        stack.add((nr, nc));
      }
    }
    return seen.length == own.length;
  }

  /// Whether the colour the player has placed is in one piece.
  bool isConnected(int colour) => isConnectedOn(_board, colour);

  /// Colours that are currently in more than one piece.
  Set<int> get splitColours => {
        for (final colour in const [kWhite, kBlack])
          if (!isConnected(colour)) colour,
      };

  /// Every cell currently breaking a rule.
  ///
  /// Only 2×2 blocks are pinpointed. A split colour is a property of the
  /// whole region rather than of any one cell, so it is reported through
  /// [splitColours] instead of being smeared across the grid.
  Set<(int, int)> get mistakes => squareCells;

  /// Whether the grid is full and both rules are met.
  ///
  /// Judged by the rules, which is what the old screen did too — the one
  /// thing it got right.
  bool get isSolved {
    if (emptyCount > 0) return false;
    if (squareBlocks.isNotEmpty) return false;
    return isConnected(kWhite) && isConnected(kBlack);
  }

  // ── Solving ────────────────────────────────────────────────────────────

  /// Counts valid completions of the clues, up to [limit].
  int countSolutions({
    int limit = 2,
    int maxSteps = 400000,
    Duration? within,
  }) {
    final working = [for (final row in _given) List.of(row)];

    // Fill in a boustrophedon sweep — left to right, then right to left —
    // so consecutive cells are neighbours. Both prunes below look at a
    // cell's surroundings, and they only bite when those surroundings
    // are already decided; a plain row-major scan jumps from the end of
    // one row to the start of the next, where nothing nearby is known.
    final empties = <(int, int)>[];
    for (var r = 0; r < _size; r++) {
      for (var i = 0; i < _size; i++) {
        final c = r.isEven ? i : _size - 1 - i;
        if (working[r][c] == kEmpty) empties.add((r, c));
      }
    }

    var found = 0;
    var explored = 0;
    var ranOut = false;

    // A wall-clock cap as well as a step cap, because a step's cost
    // varies by three orders of magnitude here: the connectivity prune
    // rescans the grid, so a sparse board's step is far dearer than a
    // dense one's. Measured over a real 10×10 dig, checks ran a median
    // of 1.4ms but a p90 of 146ms and a worst of 616ms — and none of
    // them came near the 25,000-step cap that was supposed to bound
    // them.
    final clock = within == null ? null : (Stopwatch()..start());

    /// Whether a 2×2 block is already all one colour.
    ///
    /// Checked as cells are filled rather than at the leaves, which is
    /// what keeps a 10×10 tractable.
    bool makesSquare(int row, int col) {
      for (var r = row - 1; r <= row; r++) {
        for (var c = col - 1; c <= col; c++) {
          if (r < 0 || r + 1 >= _size || c < 0 || c + 1 >= _size) continue;
          final value = working[r][c];
          if (value == kEmpty) continue;
          if (working[r + 1][c] == value &&
              working[r][c + 1] == value &&
              working[r + 1][c + 1] == value) {
            return true;
          }
        }
      }
      return false;
    }

    /// Whether a colour's placed cells could still join up.
    ///
    /// Empty cells count as passable, so this only rejects a branch where
    /// two groups of one colour are already walled apart for good.
    ///
    /// This prune is where the time went. Checking connectivity only at
    /// the leaves made one uniqueness check cost **109ms**, and the dig
    /// runs one per cell — a 6×6 board took 2.9 seconds and a 10×10
    /// never finished. The build was free by comparison, 0 grids
    /// rejected, so unlike the two games before this one the solver
    /// really was the problem.
    bool couldStillConnect(int colour) {
      final own = <(int, int)>[];
      for (var r = 0; r < _size; r++) {
        for (var c = 0; c < _size; c++) {
          if (working[r][c] == colour) own.add((r, c));
        }
      }
      if (own.length < 2) return true;

      final other = colour == kWhite ? kBlack : kWhite;
      final seen = <(int, int)>{own.first};
      final stack = [own.first];
      while (stack.isNotEmpty) {
        final (r, c) = stack.removeLast();
        for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
          final nr = r + dr;
          final nc = c + dc;
          if (!_inside(nr, nc)) continue;
          if (working[nr][nc] == other) continue;
          if (!seen.add((nr, nc))) continue;
          stack.add((nr, nc));
        }
      }
      return own.every(seen.contains);
    }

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
      if (index == empties.length) {
        if (isConnectedOn(working, kWhite) &&
            isConnectedOn(working, kBlack)) {
          found++;
        }
        return;
      }

      final (row, col) = empties[index];
      for (final colour in const [kWhite, kBlack]) {
        working[row][col] = colour;
        if (!makesSquare(row, col) &&
            couldStillConnect(kWhite) &&
            couldStillConnect(kBlack)) {
          place(index + 1);
        }
        working[row][col] = kEmpty;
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

  /// Whether exactly one completion satisfies the clues.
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
    _buildMs = 0;
    _digMs = 0;
    _digChecks = 0;

    while (deadline.elapsedMilliseconds < _generateBudgetMs) {
      final buildClock = Stopwatch()..start();
      final grid = _buildSolution(n);
      _buildMs += buildClock.elapsedMilliseconds;
      _solution = grid;

      // Dig clues out while the answer stays unique.
      _given = [for (final row in grid) List.of(row)];
      final order = [
        for (var r = 0; r < n; r++)
          for (var c = 0; c < n; c++) (r, c),
      ]..shuffle(_random);

      final floor = (n * n * _difficulty.clueFraction).round();
      final digClock = Stopwatch()..start();
      for (final (row, col) in order) {
        if (deadline.elapsedMilliseconds >= _generateBudgetMs) break;
        if (clueCount <= floor) break;

        final had = _given[row][col];
        _given[row][col] = kEmpty;
        _digChecks++;

        // A capped check that runs out counts as "not unique", so the
        // clue goes back. That is the conservative direction: an
        // unverified puzzle is refused rather than shipped. It also
        // bounds the dig, which measured 74ms per check on a 10×10 and
        // 6.4 seconds in total, overrunning the whole budget because it
        // was only tested between checks.
        final count = countSolutions(limit: 2, within: _digCheckBudget);
        if (_lastSearchExhausted || count != 1) _given[row][col] = had;
      }
      _digMs += digClock.elapsedMilliseconds;

      _resetBoard();
      _moves = 0;
      return;
    }

    throw StateError('could not generate a ${_difficulty.label} puzzle');
  }

  /// How long generation may run before it gives up.
  static const int _generateBudgetMs = 6000;

  /// How long one uniqueness check may take while digging.
  ///
  /// A dig runs one per cell, so this sets the whole deal's cost. A
  /// check that overruns leaves its clue in place, which keeps the
  /// puzzle verified at the price of a slightly fuller board.
  static const Duration _digCheckBudget = Duration(milliseconds: 12);

  int _buildMs = 0;
  int _digMs = 0;
  int _digChecks = 0;

  /// Milliseconds the last deal spent building grids.
  int get buildMs => _buildMs;

  /// Milliseconds the last deal spent digging clues out.
  int get digMs => _digMs;

  /// How many uniqueness checks the last dig ran.
  int get digChecks => _digChecks;

  void setDifficulty(Difficulty value) {
    _difficulty = value;
    newGame();
  }

  /// Builds a grid obeying both rules.
  ///
  /// Starts from an interlocking comb — one colour down the first column
  /// plus teeth along alternate lines, the other filling the gaps — which
  /// satisfies both rules at every size by construction, then randomises
  /// it with single-cell flips, keeping only flips that leave the grid
  /// valid.
  ///
  /// The search this replaces filled the grid cell by cell with the same
  /// prunes used by the solver. It worked on a 6×6 and **exhausted its
  /// 120,000-step cap on every 8×8 and 10×10**, because filling in scan
  /// order paints the last rows into a corner where connectivity can no
  /// longer be satisfied. Starting from a known-valid shape removes the
  /// search entirely: a 10×10 board now takes about 20ms.
  ///
  /// The comb is varied in orientation, colour and parity, because
  /// flipping from a single fixed start gave only 4 distinct boards in
  /// 20; with the variations it gives 14 or 15.
  List<List<int>> _buildSolution(int n) {
    final byRow = _random.nextBool();
    final swapColours = _random.nextBool();
    final offset = _random.nextInt(2);

    final grid = List.generate(
      n,
      (r) => List.generate(n, (c) {
        final along = byRow ? r : c;
        final across = byRow ? c : r;

        final int value;
        if (across == 0) {
          value = kBlack;
        } else if (across == n - 1) {
          value = kWhite;
        } else {
          value = (along + offset).isEven ? kBlack : kWhite;
        }
        return swapColours ? 1 - value : value;
      }),
    );

    // Randomise by flipping cells, keeping a flip only when both rules
    // still hold. Thirty passes over the grid is enough to scramble it
    // well past its starting shape; more adds time without variety.
    for (var step = 0; step < n * n * 30; step++) {
      final row = _random.nextInt(n);
      final col = _random.nextInt(n);

      grid[row][col] = 1 - grid[row][col];
      if (!_gridIsValid(grid)) grid[row][col] = 1 - grid[row][col];
    }

    return grid;
  }

  /// Whether a complete grid obeys both rules.
  static bool _gridIsValid(List<List<int>> grid) {
    final size = grid.length;
    for (var r = 0; r + 1 < size; r++) {
      for (var c = 0; c + 1 < size; c++) {
        final value = grid[r][c];
        if (grid[r + 1][c] == value &&
            grid[r][c + 1] == value &&
            grid[r + 1][c + 1] == value) {
          return false;
        }
      }
    }
    return isConnectedOn(grid, kWhite) && isConnectedOn(grid, kBlack);
  }

  /// Whether the stored solution obeys both rules.
  ///
  /// A property of the puzzle, used by tests. The old generator's
  /// checkerboard fallback fails this, which is the whole defect.
  bool get solutionIsValid {
    for (final row in _solution) {
      if (row.any((value) => value != kWhite && value != kBlack)) return false;
    }

    for (var r = 0; r + 1 < _size; r++) {
      for (var c = 0; c + 1 < _size; c++) {
        final value = _solution[r][c];
        if (_solution[r + 1][c] == value &&
            _solution[r][c + 1] == value &&
            _solution[r + 1][c + 1] == value) {
          return false;
        }
      }
    }

    return isConnectedOn(_solution, kWhite) &&
        isConnectedOn(_solution, kBlack);
  }

  /// Fills the board with the stored solution. For tests.
  void fillFromSolution() {
    _board = [for (final row in _solution) List.of(row)];
  }
}
