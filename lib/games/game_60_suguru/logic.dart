/// Pure Suguru logic — no Flutter dependencies.
///
/// A grid divided into irregular regions. A region of K cells holds the
/// numbers 1 to K, each once, and no two touching cells may share a
/// number — diagonals included.
///
/// The version this replaces was wholly non-functional, which took one
/// measurement to establish. Its solution builder called a backtracking
/// fill and **ignored the return value**; the fill failed on all 100
/// boards tested, leaving the solution grid entirely zero — 36 empty
/// cells of 36, every time. So the clues revealed nothing, and the win
/// check, which compared the player's board against that grid, fired the
/// moment the board was empty: the game announced a win on load, before
/// any play.
///
/// The cause was region shape. Leftover cells were swept into a
/// neighbouring region or made into regions of their own, giving **19% of
/// regions a single cell**. A one-cell region must hold 1, and the
/// no-touching rule then bars 1 from all eight of its neighbours; scatter
/// enough of those and no grid can be filled at all.
library;

import 'dart:math';

/// An empty cell.
const int kEmpty = 0;

/// A position on the grid.
class Cell {
  final int row;
  final int col;

  const Cell(this.row, this.col);

  /// Whether this cell touches [other], diagonals included.
  bool touches(Cell other) {
    if (this == other) return false;
    return (row - other.row).abs() <= 1 && (col - other.col).abs() <= 1;
  }

  @override
  bool operator ==(Object other) =>
      other is Cell && other.row == row && other.col == col;

  @override
  int get hashCode => Object.hash(row, col);

  @override
  String toString() => '($row, $col)';
}

/// How large a puzzle to generate.
enum Difficulty {
  easy(size: 5),
  medium(size: 6),
  hard(size: 7);

  /// Grid width and height.
  final int size;

  const Difficulty({required this.size});

  String get label => switch (this) {
        Difficulty.easy => 'Easy',
        Difficulty.medium => 'Medium',
        Difficulty.hard => 'Hard',
      };

  String get summary => '$size×$size';
}

/// A Suguru puzzle and the numbers the player has entered.
class SuguruGame {
  /// The smallest region a puzzle may contain.
  ///
  /// Two, not one. A one-cell region must hold 1 and then bars 1 from all
  /// eight neighbours; enough of them make the grid unfillable, which is
  /// exactly how the previous generator failed on every board.
  static const int minRegionSize = 2;

  /// The largest region a puzzle may contain.
  static const int maxRegionSize = 5;

  final Random _random;

  Difficulty _difficulty;

  late int _size;

  /// `_regionOf[row][col]` is the region owning that cell.
  late List<List<int>> _regionOf;

  /// Region layout, cached because the searches ask for it constantly.
  ///
  /// Recomputing a region's cells by scanning the grid is what made the
  /// first version of this generator take 172 seconds on one 7×7 board:
  /// the scan sat in the innermost loop of both searches.
  late List<List<Cell>> _regionCells;

  /// `_neighbours[row][col]` lists the cells touching it, diagonals
  /// included. Also cached, and for the same reason.
  late List<List<List<Cell>>> _neighbours;

  void _indexRegions() {
    var top = -1;
    for (final row in _regionOf) {
      for (final id in row) {
        if (id > top) top = id;
      }
    }

    _regionCells = List.generate(top + 1, (_) => <Cell>[]);
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        _regionCells[_regionOf[r][c]].add(Cell(r, c));
      }
    }

    _neighbours = List.generate(
      _size,
      (r) => List.generate(_size, (c) {
        final around = <Cell>[];
        for (var dr = -1; dr <= 1; dr++) {
          for (var dc = -1; dc <= 1; dc++) {
            if (dr == 0 && dc == 0) continue;
            final nr = r + dr;
            final nc = c + dc;
            if (nr < 0 || nr >= _size || nc < 0 || nc >= _size) continue;
            around.add(Cell(nr, nc));
          }
        }
        return around;
      }),
    );
  }

  late List<List<int>> _solution;
  late List<List<int>> _board;
  late List<List<bool>> _fixed;

  int _moves = 0;

  SuguruGame({
    Difficulty difficulty = Difficulty.medium,
    Random? random,
  })  : _difficulty = difficulty,
        _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from explicit regions and a solution. For tests.
  ///
  /// The grid is square, so a ragged [regions] is rejected here rather
  /// than failing later with a range error from inside the indexer.
  factory SuguruGame.fromRegions(
    List<List<int>> regions,
    List<List<int>> solution, {
    List<List<bool>>? given,
  }) {
    final size = regions.length;
    for (final row in regions) {
      if (row.length != size) {
        throw ArgumentError.value(
            regions, 'regions', 'must be square, got a row of ${row.length} '
                'in a $size-row grid');
      }
    }
    if (solution.length != size ||
        solution.any((row) => row.length != size)) {
      throw ArgumentError.value(
          solution, 'solution', 'must be $size×$size to match the regions');
    }

    final game = SuguruGame._bare()
      .._size = size
      .._regionOf = [for (final row in regions) List.of(row)];
    game._indexRegions();
    game._solution = [for (final row in solution) List.of(row)];
    game._fixed = given == null
        ? List.generate(size, (_) => List.filled(size, false))
        : [for (final row in given) List.of(row)];
    game._syncBoard();
    game._moves = 0;
    return game;
  }

  /// An uninitialised game, for [SuguruGame.fromRegions] to fill in.
  ///
  /// Without this the fixture constructor generated a whole random board
  /// and threw it away.
  SuguruGame._bare()
      : _difficulty = Difficulty.medium,
        _random = Random(0);

  // ── Reading the board ──────────────────────────────────────────────────

  Difficulty get difficulty => _difficulty;

  int get size => _size;

  int get moves => _moves;

  int valueAt(int row, int col) => _board[row][col];

  bool isFixed(int row, int col) => _fixed[row][col];

  int solutionAt(int row, int col) => _solution[row][col];

  int regionAt(int row, int col) => _regionOf[row][col];

  /// How many regions the puzzle has.
  int get regionCount => _regionCells.length;

  /// The cells belonging to a region.
  List<Cell> cellsOf(int region) => List.unmodifiable(_regionCells[region]);

  /// How many cells a region has, which is also its highest number.
  int sizeOfRegion(int region) => _regionCells[region].length;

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

  /// Numbers given as clues.
  int get clueCount {
    var total = 0;
    for (final row in _fixed) {
      for (final fixed in row) {
        if (fixed) total++;
      }
    }
    return total;
  }

  // ── Mistakes ───────────────────────────────────────────────────────────

  /// Cells whose number repeats within its region.
  Set<(int, int)> get regionRepeats {
    final flagged = <(int, int)>{};

    for (var region = 0; region < regionCount; region++) {
      final seen = <int, List<Cell>>{};
      for (final cell in cellsOf(region)) {
        final value = _board[cell.row][cell.col];
        if (value == kEmpty) continue;
        seen.putIfAbsent(value, () => []).add(cell);
      }
      for (final places in seen.values) {
        if (places.length < 2) continue;
        for (final cell in places) {
          flagged.add((cell.row, cell.col));
        }
      }
    }

    return flagged;
  }

  /// Cells whose number also sits in a touching cell.
  Set<(int, int)> get touchingRepeats {
    final flagged = <(int, int)>{};

    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        final value = _board[r][c];
        if (value == kEmpty) continue;
        for (var dr = -1; dr <= 1; dr++) {
          for (var dc = -1; dc <= 1; dc++) {
            if (dr == 0 && dc == 0) continue;
            final nr = r + dr;
            final nc = c + dc;
            if (nr < 0 || nr >= _size || nc < 0 || nc >= _size) continue;
            if (_board[nr][nc] != value) continue;
            flagged.add((r, c));
            flagged.add((nr, nc));
          }
        }
      }
    }

    return flagged;
  }

  /// Cells holding a number too large for their region.
  Set<(int, int)> get outOfRange {
    final flagged = <(int, int)>{};
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        final value = _board[r][c];
        if (value == kEmpty) continue;
        if (value < 1 || value > sizeOfRegion(_regionOf[r][c])) {
          flagged.add((r, c));
        }
      }
    }
    return flagged;
  }

  /// Every cell breaking a rule.
  Set<(int, int)> get mistakes =>
      {...regionRepeats, ...touchingRepeats, ...outOfRange};

  /// Whether the grid is full and every rule is met.
  ///
  /// Judged by the rules rather than against the stored grid. The version
  /// this replaces compared the two — and since its stored grid was all
  /// zeros, an empty board counted as a win.
  bool get isSolved {
    if (emptyCount > 0) return false;
    return mistakes.isEmpty;
  }

  // ── Playing ────────────────────────────────────────────────────────────

  /// The largest number a cell may hold, from its region's size.
  int highestFor(int row, int col) => sizeOfRegion(_regionOf[row][col]);

  /// Sets a cell's number. [kEmpty] clears it. Returns false when refused.
  bool setValue(int row, int col, int value) {
    if (_fixed[row][col]) return false;
    if (value != kEmpty && (value < 1 || value > highestFor(row, col))) {
      return false;
    }
    if (_board[row][col] == value) return false;
    _board[row][col] = value;
    _moves++;
    return true;
  }

  /// Sets a number, or clears the cell when it already holds that number.
  bool toggleValue(int row, int col, int value) {
    if (_fixed[row][col]) return false;
    return setValue(row, col, _board[row][col] == value ? kEmpty : value);
  }

  /// Clears every cell the player filled in.
  void reset() {
    _syncBoard();
    _moves = 0;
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

  // ── Solving ────────────────────────────────────────────────────────────

  /// Counts grids satisfying every rule, up to [limit].
  int countSolutions({int limit = 2, int maxSteps = 300000}) {
    final working = [
      for (var r = 0; r < _size; r++)
        [
          for (var c = 0; c < _size; c++)
            _fixed[r][c] ? _solution[r][c] : kEmpty,
        ],
    ];

    var found = 0;
    var explored = 0;
    var ranOut = false;

    bool canPlace(int row, int col, int value) {
      // Not already in the region.
      for (final cell in _regionCells[_regionOf[row][col]]) {
        if (working[cell.row][cell.col] == value) return false;
      }
      // Not touching the same number.
      for (final cell in _neighbours[row][col]) {
        if (working[cell.row][cell.col] == value) return false;
      }
      return true;
    }

    /// The empty cell with the fewest numbers still open to it.
    ///
    /// Branching there rather than in reading order is what makes a 7×7
    /// tractable. Two cheaper ideas were tried first and both measured
    /// worse: capping the step budget made exhausted searches read as
    /// "not unique" so the dig re-tested cells, and digging region by
    /// region took the worst board from 3.8s to 6.0s.
    Cell? mostConstrained() {
      Cell? best;
      var fewest = 1 << 30;

      for (var r = 0; r < _size; r++) {
        for (var c = 0; c < _size; c++) {
          if (working[r][c] != kEmpty) continue;

          var open = 0;
          final highest = _regionCells[_regionOf[r][c]].length;
          for (var value = 1; value <= highest; value++) {
            if (canPlace(r, c, value)) open++;
          }

          // No number fits: this branch is already dead.
          if (open == 0) return Cell(r, c);
          if (open < fewest) {
            fewest = open;
            best = Cell(r, c);
            if (open == 1) return best;
          }
        }
      }
      return best;
    }

    void place() {
      if (found >= limit || ranOut) return;
      if (++explored > maxSteps) {
        ranOut = true;
        return;
      }

      final cell = mostConstrained();
      if (cell == null) {
        // Nothing empty left, and every placement was checked on the way
        // in, so the grid is a complete valid filling.
        found++;
        return;
      }

      final highest = _regionCells[_regionOf[cell.row][cell.col]].length;
      for (var value = 1; value <= highest; value++) {
        if (!canPlace(cell.row, cell.col, value)) continue;
        working[cell.row][cell.col] = value;
        place();
        working[cell.row][cell.col] = kEmpty;
        if (found >= limit || ranOut) return;
      }
    }

    place();
    _lastSearchExhausted = ranOut;
    return found;
  }

  bool _lastSearchExhausted = false;

  int _carvesRejected = 0;
  int _fillsRejected = 0;

  /// How many region carves the last deal threw away.
  ///
  /// Exposed because the cost of generating a board turned out to live
  /// here rather than in the solver, which four failed optimisations
  /// aimed at before anything was measured.
  int get carvesRejected => _carvesRejected;

  /// How many carved layouts the last deal could not fill.
  int get fillsRejected => _fillsRejected;

  /// Whether the last search gave up before finishing.
  bool get lastSearchExhausted => _lastSearchExhausted;

  /// Whether exactly one grid satisfies the clues.
  ///
  /// A search that ran out of budget reports false, so an unverified
  /// puzzle is treated as not good enough rather than assumed sound.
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
    var attempts = 0;
    _carvesRejected = 0;
    _fillsRejected = 0;

    while (deadline.elapsedMilliseconds < _generateBudgetMs) {
      attempts++;

      final regions = _carveRegions(n);
      if (regions == null) {
        _carvesRejected++;
        continue;
      }
      _regionOf = regions;
      _indexRegions();

      final solution = _fillGrid(n);
      // The return value is checked. The previous generator called its
      // fill and discarded the result, so a failure shipped as an
      // all-zero grid on every board.
      if (solution == null) {
        _fillsRejected++;
        continue;
      }
      _solution = solution;

      // Clues are dug out one at a time while the answer stays unique.
      _fixed = List.generate(n, (_) => List.filled(n, true));
      _syncBoard();

      // Scattered order, measured against the alternative: digging region
      // by region so the blanks cluster made the worst 7×7 slower, 3.8s
      // to 6.0s, not faster.
      final order = [
        for (var r = 0; r < n; r++)
          for (var c = 0; c < n; c++) (r, c),
      ]..shuffle(_random);

      var ranOutOfTime = false;
      final floor = _minClues(n);
      for (final (row, col) in order) {
        if (deadline.elapsedMilliseconds >= _generateBudgetMs) {
          ranOutOfTime = true;
          break;
        }
        // Stop digging at the floor. Uniqueness alone allowed a 5×5 with
        // a single clue — solvable, but a wall to look at.
        if (clueCount <= floor) break;
        _fixed[row][col] = false;
        _syncBoard();
        if (!hasUniqueSolution) {
          _fixed[row][col] = true;
          _syncBoard();
        }
      }

      // A dig cut short leaves most of the grid given away — one such
      // board measured 49 clues of 49 cells, which is a filled-in answer
      // rather than a puzzle. Better to spend the remaining budget on a
      // fresh attempt, and only settle for a part-dug board if nothing
      // else is left.
      if (ranOutOfTime && clueCount > _maxClues(n) && attempts < 2) continue;

      _syncBoard();
      _moves = 0;
      return;
    }

    throw StateError('could not generate a ${_difficulty.label} puzzle');
  }

  /// How long generation may run before it gives up.
  ///
  /// Generous, because it covers every attempt rather than one. The
  /// searches it bounds are checked against it from the inside, so a
  /// single board cannot run away — an earlier draft checked only between
  /// attempts and took 172 seconds on one 7×7.
  ///
  /// Tightening the solver's own step cap to shorten the 7×7 tail made
  /// things worse, not better: an exhausted check reports "not unique",
  /// so cells were restored and the dig spent its budget re-testing
  /// them. Four of 30 hard boards then failed outright. The cap stays
  /// loose and the clock does the stopping.
  static const int _generateBudgetMs = 6000;

  /// The most clues a finished puzzle may show, as a fraction of the grid.
  static int _maxClues(int n) => (n * n * 0.6).round();

  /// The fewest clues a finished puzzle may show.
  ///
  /// Digging purely on uniqueness produced a 5×5 with one clue: solvable
  /// in principle, but it opens as a near-blank grid with nothing to take
  /// hold of. Region shapes carry much of a Suguru's information, so the
  /// floor stays low.
  ///
  /// It also bounds generation. Each dig step costs a full uniqueness
  /// search, and on a 7×7 those searches grow sharply as the board
  /// empties — the floor is what stops the dig chasing a near-blank
  /// grid, which is where the seconds went.
  static int _minClues(int n) => max(3, (n * n * 0.18).round());

  void setDifficulty(Difficulty value) {
    _difficulty = value;
    newGame();
  }

  void _syncBoard() {
    _board = [
      for (var r = 0; r < _size; r++)
        [
          for (var c = 0; c < _size; c++)
            _fixed[r][c] ? _solution[r][c] : kEmpty,
        ],
    ];
  }

  /// Divides the grid into connected regions of two to five cells.
  ///
  /// Returns null when a leftover cell cannot join a region of a legal
  /// size — rejecting the attempt rather than sweeping the orphan
  /// somewhere, which is what produced the one-cell regions that made
  /// every grid unfillable.
  ///
  /// Regions grow from the first unclaimed cell in scan order, not from a
  /// random one. Random seeds strand pockets of free cells that no
  /// neighbour can absorb, so the carve returns null and the whole
  /// attempt is retried — measured as the real cost of generating a 7×7,
  /// where a single uniqueness check runs in about a millisecond but a
  /// board took seconds.
  List<List<int>>? _carveRegions(int n) {
    final owner = List.generate(n, (_) => List.filled(n, -1));
    final sizes = <int>[];

    final order = [
      for (var r = 0; r < n; r++)
        for (var c = 0; c < n; c++) Cell(r, c),
    ];

    for (final start in order) {
      if (owner[start.row][start.col] != -1) continue;

      final id = sizes.length;
      final group = <Cell>[start];
      owner[start.row][start.col] = id;

      final wanted = minRegionSize +
          _random.nextInt(maxRegionSize - minRegionSize + 1);

      while (group.length < wanted) {
        final frontier = <Cell>[];
        for (final cell in group) {
          for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
            final r = cell.row + dr;
            final c = cell.col + dc;
            if (r < 0 || r >= n || c < 0 || c >= n) continue;
            if (owner[r][c] != -1) continue;
            frontier.add(Cell(r, c));
          }
        }
        if (frontier.isEmpty) break;

        final next = frontier[_random.nextInt(frontier.length)];
        owner[next.row][next.col] = id;
        group.add(next);
      }

      sizes.add(group.length);
    }

    // A region below the minimum is absorbed into a touching neighbour
    // that can still take it. If none can, the attempt is rejected.
    for (var id = 0; id < sizes.length; id++) {
      if (sizes[id] >= minRegionSize) continue;

      final cells = <Cell>[
        for (var r = 0; r < n; r++)
          for (var c = 0; c < n; c++)
            if (owner[r][c] == id) Cell(r, c),
      ];

      int? host;
      for (final cell in cells) {
        for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
          final r = cell.row + dr;
          final c = cell.col + dc;
          if (r < 0 || r >= n || c < 0 || c >= n) continue;
          final neighbour = owner[r][c];
          if (neighbour == id) continue;
          if (sizes[neighbour] + cells.length > maxRegionSize) continue;
          host = neighbour;
          break;
        }
        if (host != null) break;
      }
      if (host == null) return null;

      for (final cell in cells) {
        owner[cell.row][cell.col] = host;
      }
      sizes[host] += cells.length;
      sizes[id] = 0;
    }

    // Renumber so the ids run 0..regionCount-1 with no gaps.
    final labels = <int, int>{};
    final renumbered = List.generate(n, (_) => List.filled(n, -1));
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        renumbered[r][c] =
            labels.putIfAbsent(owner[r][c], () => labels.length);
      }
    }
    return renumbered;
  }

  /// Fills the grid so every region holds 1..K and nothing touches a twin.
  ///
  /// Returns null when no filling exists, which the caller must check —
  /// discarding this result is what left every shipped board blank.
  /// How many steps a single fill attempt may take.
  ///
  /// Small on purpose. A carved layout is usually either filled quickly
  /// or not fillable at all, and a hard board discards roughly 180
  /// layouts before one works. With a 200k cap each hopeless layout
  /// burned the full budget, which is where a 7×7's seconds went —
  /// measured, after four optimisations aimed at the solver instead.
  static const int _fillStepBudget = 4000;

  List<List<int>>? _fillGrid(int n, {int maxSteps = _fillStepBudget}) {
    final grid = List.generate(n, (_) => List.filled(n, kEmpty));
    var explored = 0;
    var remaining = n * n;

    bool canPlace(int row, int col, int value) {
      for (final other in _regionCells[_regionOf[row][col]]) {
        if (grid[other.row][other.col] == value) return false;
      }
      for (final other in _neighbours[row][col]) {
        if (grid[other.row][other.col] == value) return false;
      }
      return true;
    }

    /// The empty cell with the fewest numbers still open to it, so a
    /// layout that cannot be filled fails near the root instead of deep
    /// in a doomed branch.
    Cell? mostConstrained() {
      Cell? best;
      var fewest = 1 << 30;

      for (var r = 0; r < n; r++) {
        for (var c = 0; c < n; c++) {
          if (grid[r][c] != kEmpty) continue;

          var open = 0;
          final highest = _regionCells[_regionOf[r][c]].length;
          for (var value = 1; value <= highest; value++) {
            if (canPlace(r, c, value)) open++;
          }

          if (open == 0) return Cell(r, c);
          if (open < fewest) {
            fewest = open;
            best = Cell(r, c);
            if (open == 1) return best;
          }
        }
      }
      return best;
    }

    bool fill() {
      if (remaining == 0) return true;
      if (++explored > maxSteps) return false;

      final cell = mostConstrained();
      if (cell == null) return true;

      final highest = _regionCells[_regionOf[cell.row][cell.col]].length;
      final values = [for (var v = 1; v <= highest; v++) v]
        ..shuffle(_random);

      for (final value in values) {
        if (!canPlace(cell.row, cell.col, value)) continue;
        grid[cell.row][cell.col] = value;
        remaining--;
        if (fill()) return true;
        grid[cell.row][cell.col] = kEmpty;
        remaining++;
      }
      return false;
    }

    return fill() ? grid : null;
  }

  /// Whether every region has a legal size and is one connected block.
  ///
  /// A property of the puzzle rather than of play, used by tests. The
  /// one-cell regions this rules out are what made every previous board
  /// unfillable.
  bool get regionsAreWellFormed {
    for (var region = 0; region < regionCount; region++) {
      final cells = cellsOf(region);
      if (cells.length < minRegionSize) return false;
      if (cells.length > maxRegionSize) return false;

      final seen = <Cell>{cells.first};
      final stack = <Cell>[cells.first];
      while (stack.isNotEmpty) {
        final cell = stack.removeLast();
        for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
          final next = Cell(cell.row + dr, cell.col + dc);
          if (next.row < 0 || next.row >= _size) continue;
          if (next.col < 0 || next.col >= _size) continue;
          if (_regionOf[next.row][next.col] != region) continue;
          if (!seen.add(next)) continue;
          stack.add(next);
        }
      }
      if (seen.length != cells.length) return false;
    }
    return true;
  }

  /// Whether the stored answer satisfies every rule.
  bool get solutionIsValid {
    for (var region = 0; region < regionCount; region++) {
      final cells = cellsOf(region);
      final values = [
        for (final cell in cells) _solution[cell.row][cell.col],
      ];
      if (values.toSet().length != cells.length) return false;
      if (values.any((v) => v < 1 || v > cells.length)) return false;
    }

    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        final value = _solution[r][c];
        if (value == kEmpty) return false;
        for (var dr = -1; dr <= 1; dr++) {
          for (var dc = -1; dc <= 1; dc++) {
            if (dr == 0 && dc == 0) continue;
            final nr = r + dr;
            final nc = c + dc;
            if (nr < 0 || nr >= _size || nc < 0 || nc >= _size) continue;
            if (_solution[nr][nc] == value) return false;
          }
        }
      }
    }
    return true;
  }
}
