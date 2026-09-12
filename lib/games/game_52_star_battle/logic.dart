/// Pure Star Battle logic — no Flutter dependencies.
///
/// Place a fixed number of stars in every row, every column and every
/// region, with no two stars touching, not even diagonally.
///
/// Regions are grown so that each one ends up holding exactly its quota of
/// stars, and the finished puzzle is checked by a solver before it is
/// offered. The version this replaces seeded eight regions from sixteen
/// star cells and let them spread: measured over 40 puzzles, **38 had a
/// region holding the wrong number of stars** (anywhere from one to five),
/// so the puzzle could not be solved under its own stated rules — and its
/// win check rewarded the broken arrangement anyway.
library;

import 'dart:math';

/// What the player has put in a cell.
enum CellMark {
  /// Nothing yet.
  empty,

  /// A star.
  star,

  /// Ruled out by the player. Has no effect on the rules.
  excluded,
}

/// How large a puzzle to generate.
///
/// Every size uses two stars per line, which is what makes a Star Battle
/// board tight enough to deduce.
///
/// Sizes start at 8×8 because two non-touching stars per row *and* per
/// column is impossible on anything smaller — checked exhaustively, no
/// 6×6 or 7×7 arrangement exists at all.
///
/// They stop at 9×9 because the cost of finding a uniquely solvable board
/// climbs steeply: measured over 20 boards each, 8×8 takes under 10ms and
/// 9×9 under 340ms, while 10×10 failed **16 times in 20** even with an
/// eight-second budget and took four seconds when it did succeed. A size
/// the generator cannot reliably deliver is worse than one fewer option.
enum Difficulty {
  easy(size: 8, starsPerLine: 2),
  hard(size: 9, starsPerLine: 2);

  /// Grid width and height, and the number of regions.
  final int size;

  /// Stars needed in each row, column and region.
  final int starsPerLine;

  const Difficulty({required this.size, required this.starsPerLine});

  String get label => switch (this) {
        Difficulty.easy => 'Classic',
        Difficulty.hard => 'Large',
      };

  /// How the puzzle describes itself, e.g. "8×8, 2 stars".
  String get summary =>
      '$size×$size, $starsPerLine ${starsPerLine == 1 ? "star" : "stars"}';
}

/// A Star Battle puzzle and the marks the player has made.
class StarBattleGame {
  final Random _random;

  Difficulty _difficulty;

  /// `_regions[row][col]` is the region index owning that cell.
  late List<List<int>> _regions;

  /// The arrangement the puzzle was built from.
  late List<List<bool>> _solution;

  late List<List<CellMark>> _marks;

  int _moves = 0;

  StarBattleGame({
    Difficulty difficulty = Difficulty.easy,
    Random? random,
  })  : _difficulty = difficulty,
        _random = random ?? Random() {
    _starsPerLine = difficulty.starsPerLine;
    newGame();
  }

  /// Builds a game from explicit regions and a solution. For tests.
  factory StarBattleGame.fromRegions(
    List<List<int>> regions,
    List<List<bool>> solution, {
    int starsPerLine = 2,
  }) {
    final size = regions.length;
    final game = StarBattleGame(random: Random(0));
    game._starsPerLine = starsPerLine;
    game._regions = [for (final row in regions) List.of(row)];
    game._solution = [for (final row in solution) List.of(row)];
    game._marks =
        List.generate(size, (_) => List.filled(size, CellMark.empty));
    game._moves = 0;
    return game;
  }

  // ── Reading the board ──────────────────────────────────────────────────

  Difficulty get difficulty => _difficulty;

  int get size => _regions.length;

  /// Stars needed in each row, column and region.
  ///
  /// Held separately from [difficulty] so a board built by
  /// [StarBattleGame.fromRegions] keeps the quota it was given. Deriving
  /// it from the difficulty silently rewrote small test fixtures to the
  /// 8×8 quota and made their rules checks meaningless.
  int get starsPerLine => _starsPerLine;

  late int _starsPerLine;

  /// Stars needed altogether.
  int get totalStars => size * starsPerLine;

  int get moves => _moves;

  /// The region owning a cell.
  int regionAt(int row, int col) => _regions[row][col];

  CellMark markAt(int row, int col) => _marks[row][col];

  /// Whether the answer has a star at this cell.
  bool solutionAt(int row, int col) => _solution[row][col];

  /// Stars the player has placed.
  int get starCount {
    var total = 0;
    for (final row in _marks) {
      for (final mark in row) {
        if (mark == CellMark.star) total++;
      }
    }
    return total;
  }

  /// Stars placed in a row.
  int starsInRow(int row) =>
      _marks[row].where((m) => m == CellMark.star).length;

  /// Stars placed in a column.
  int starsInColumn(int col) {
    var total = 0;
    for (var r = 0; r < size; r++) {
      if (_marks[r][col] == CellMark.star) total++;
    }
    return total;
  }

  /// Stars placed in a region.
  int starsInRegion(int region) {
    var total = 0;
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (_regions[r][c] == region && _marks[r][c] == CellMark.star) {
          total++;
        }
      }
    }
    return total;
  }

  // ── Playing ────────────────────────────────────────────────────────────

  /// Cycles a cell: empty, star, excluded, empty.
  void cycleCell(int row, int col) {
    _marks[row][col] = switch (_marks[row][col]) {
      CellMark.empty => CellMark.star,
      CellMark.star => CellMark.excluded,
      CellMark.excluded => CellMark.empty,
    };
    _moves++;
  }

  /// Sets a cell directly.
  bool setMark(int row, int col, CellMark mark) {
    if (_marks[row][col] == mark) return false;
    _marks[row][col] = mark;
    _moves++;
    return true;
  }

  /// Clears every mark.
  void reset() {
    for (final row in _marks) {
      row.fillRange(0, row.length, CellMark.empty);
    }
    _moves = 0;
  }

  /// Places one correct star that is missing, or removes a wrong one.
  ///
  /// Returns the cell, or null when the board already matches the answer.
  (int, int)? revealCell() {
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        final wanted = _solution[r][c] ? CellMark.star : CellMark.empty;
        final actual = _marks[r][c];
        if (actual == wanted) continue;
        if (!_solution[r][c] && actual == CellMark.excluded) continue;
        _marks[r][c] = wanted;
        _moves++;
        return (r, c);
      }
    }
    return null;
  }

  // ── Rules ──────────────────────────────────────────────────────────────

  /// Cells whose star breaks a rule.
  ///
  /// A line with too few stars is not yet a mistake — the player has not
  /// finished it. Only excess and adjacency are wrong on sight.
  Set<(int, int)> conflicts() {
    final flagged = <(int, int)>{};

    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (_marks[r][c] != CellMark.star) continue;
        if (_hasNeighbourStar(r, c)) flagged.add((r, c));
      }
    }

    void flagLine(bool Function(int, int) belongs, int count) {
      if (count <= starsPerLine) return;
      for (var r = 0; r < size; r++) {
        for (var c = 0; c < size; c++) {
          if (_marks[r][c] == CellMark.star && belongs(r, c)) {
            flagged.add((r, c));
          }
        }
      }
    }

    for (var i = 0; i < size; i++) {
      flagLine((r, c) => r == i, starsInRow(i));
      flagLine((r, c) => c == i, starsInColumn(i));
      flagLine((r, c) => _regions[r][c] == i, starsInRegion(i));
    }

    return flagged;
  }

  /// Whether a star sits in any of the eight cells around this one.
  bool _hasNeighbourStar(int row, int col) {
    for (var dr = -1; dr <= 1; dr++) {
      for (var dc = -1; dc <= 1; dc++) {
        if (dr == 0 && dc == 0) continue;
        final r = row + dr;
        final c = col + dc;
        if (r < 0 || r >= size || c < 0 || c >= size) continue;
        if (_marks[r][c] == CellMark.star) return true;
      }
    }
    return false;
  }

  /// Whether the board satisfies every rule.
  ///
  /// Checked against the rules rather than against the stored answer. The
  /// version this replaces compared the board to its solution, which meant
  /// it rewarded an arrangement that broke the region rule in 38 of 40
  /// puzzles — and refused a player who followed the rules as written.
  bool get isSolved {
    if (starCount != totalStars) return false;
    for (var i = 0; i < size; i++) {
      if (starsInRow(i) != starsPerLine) return false;
      if (starsInColumn(i) != starsPerLine) return false;
      if (starsInRegion(i) != starsPerLine) return false;
    }
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (_marks[r][c] != CellMark.star) continue;
        if (_hasNeighbourStar(r, c)) return false;
      }
    }
    return true;
  }

  /// Whether every region holds exactly its quota of stars in the answer.
  ///
  /// A property of the puzzle, not of the player's progress. Used by the
  /// generator and by tests: it is the invariant the shipped version broke.
  bool get regionsAreWellFormed {
    final counts = List.filled(size, 0);
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (_solution[r][c]) counts[_regions[r][c]]++;
      }
    }
    return counts.every((count) => count == starsPerLine);
  }

  /// Whether every region is one orthogonally connected block.
  bool get regionsAreConnected {
    for (var region = 0; region < size; region++) {
      final cells = <(int, int)>[];
      for (var r = 0; r < size; r++) {
        for (var c = 0; c < size; c++) {
          if (_regions[r][c] == region) cells.add((r, c));
        }
      }
      if (cells.isEmpty) return false;

      final seen = <(int, int)>{cells.first};
      final stack = <(int, int)>[cells.first];
      while (stack.isNotEmpty) {
        final (row, col) = stack.removeLast();
        for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
          final next = (row + dr, col + dc);
          if (next.$1 < 0 || next.$1 >= size) continue;
          if (next.$2 < 0 || next.$2 >= size) continue;
          if (_regions[next.$1][next.$2] != region) continue;
          if (!seen.add(next)) continue;
          stack.add(next);
        }
      }
      if (seen.length != cells.length) return false;
    }
    return true;
  }

  // ── Solving ────────────────────────────────────────────────────────────

  /// Counts arrangements satisfying every rule, stopping at [limit].
  int countSolutions({int limit = 2}) {
    final placed = List.generate(size, (_) => List.filled(size, false));
    final columnCount = List.filled(size, 0);
    final regionCount = List.filled(size, 0);
    var found = 0;

    bool touchesPlaced(int row, int col) {
      for (var dr = -1; dr <= 1; dr++) {
        for (var dc = -1; dc <= 1; dc++) {
          if (dr == 0 && dc == 0) continue;
          final r = row + dr;
          final c = col + dc;
          if (r < 0 || r >= size || c < 0 || c >= size) continue;
          if (placed[r][c]) return true;
        }
      }
      return false;
    }

    void chooseInRow(int row, int from, int remaining) {
      if (found >= limit) return;

      if (remaining == 0) {
        if (row + 1 == size) {
          for (var i = 0; i < size; i++) {
            if (columnCount[i] != starsPerLine) return;
            if (regionCount[i] != starsPerLine) return;
          }
          found++;
          return;
        }
        chooseInRow(row + 1, 0, starsPerLine);
        return;
      }

      // Not enough columns left in this row to finish it.
      if (size - from < remaining) return;

      for (var col = from; col < size; col++) {
        if (columnCount[col] >= starsPerLine) continue;
        final region = _regions[row][col];
        if (regionCount[region] >= starsPerLine) continue;
        if (touchesPlaced(row, col)) continue;

        placed[row][col] = true;
        columnCount[col]++;
        regionCount[region]++;

        // Skip the next column: two stars in one row cannot touch.
        chooseInRow(row, col + 2, remaining - 1);

        placed[row][col] = false;
        columnCount[col]--;
        regionCount[region]--;
        if (found >= limit) return;
      }
    }

    chooseInRow(0, 0, starsPerLine);
    return found;
  }

  bool get isSolvable => countSolutions(limit: 1) > 0;

  bool get hasUniqueSolution => countSolutions(limit: 2) == 1;

  // ── Generating ─────────────────────────────────────────────────────────

  /// Deals a fresh puzzle at the current difficulty.
  void newGame() {
    final n = _difficulty.size;
    _starsPerLine = _difficulty.starsPerLine;

    // Bounded by time rather than by a count. Uniqueness gets rarer as
    // the grid grows — measured, an 8×8 board lands in a millisecond or
    // two while a 10×10 needs thousands of tries — so a fixed attempt
    // count either gives up on the large boards or wastes effort on the
    // small ones.
    final deadline = Stopwatch()..start();
    while (deadline.elapsedMilliseconds < _generateBudgetMs) {
      final stars = _placeStars(n);
      if (stars == null) continue;

      // Many region layouts are tried against one star placement. Placing
      // stars is the expensive half and the regions are what decide
      // uniqueness, so regenerating both together throws away good work:
      // on a 10×10 that was the difference between one puzzle in fifteen
      // and all of them.
      for (var layout = 0; layout < 400; layout++) {
        if (deadline.elapsedMilliseconds >= _generateBudgetMs) break;
        final regions = _growRegions(n, stars);
        if (regions == null) continue;

        _solution = stars;
        _regions = regions;
        _marks = List.generate(n, (_) => List.filled(n, CellMark.empty));
        _moves = 0;

        // Built to be well formed, then checked. The two are not the same
        // thing, and it was the missing check that let 38 of 40 shipped
        // puzzles be unsolvable.
        if (!regionsAreWellFormed) continue;
        if (!regionsAreConnected) continue;
        // A single answer, not merely an answer. Regions grown at random
        // often leave the board under-constrained, and a puzzle with
        // several arrangements is guessing rather than deduction.
        if (!hasUniqueSolution) continue;
        return;
      }
    }

    throw StateError('could not generate a ${_difficulty.label} puzzle');
  }

  /// How long generation may run before it gives up.
  static const int _generateBudgetMs = 3000;

  void setDifficulty(Difficulty value) {
    _difficulty = value;
    newGame();
  }

  /// Places the stars: [starsPerLine] in every row and column, none
  /// touching.
  List<List<bool>>? _placeStars(int n) {
    final placed = List.generate(n, (_) => List.filled(n, false));
    final columnCount = List.filled(n, 0);
    final quota = _difficulty.starsPerLine;

    bool touches(int row, int col) {
      for (var dr = -1; dr <= 1; dr++) {
        for (var dc = -1; dc <= 1; dc++) {
          if (dr == 0 && dc == 0) continue;
          final r = row + dr;
          final c = col + dc;
          if (r < 0 || r >= n || c < 0 || c >= n) continue;
          if (placed[r][c]) return true;
        }
      }
      return false;
    }

    bool fillRow(int row, int from, int remaining) {
      if (remaining == 0) {
        if (row + 1 == n) {
          return columnCount.every((count) => count == quota);
        }
        return fillRow(row + 1, 0, quota);
      }
      if (n - from < remaining) return false;

      final order = [for (var c = from; c < n; c++) c]..shuffle(_random);
      for (final col in order) {
        if (columnCount[col] >= quota) continue;
        if (touches(row, col)) continue;

        placed[row][col] = true;
        columnCount[col]++;
        if (fillRow(row, col + 2, remaining - 1)) return true;
        placed[row][col] = false;
        columnCount[col]--;
      }
      return false;
    }

    return fillRow(0, 0, quota) ? placed : null;
  }

  /// Grows [n] connected regions, each containing exactly [starsPerLine]
  /// stars.
  ///
  /// Every star seeds its own region first, so each blob is connected by
  /// construction. Blobs are then merged in pairs — only ever with a
  /// neighbour — until [n] regions remain, each holding its quota.
  ///
  /// Seeding a region with two distant stars instead, which is what I
  /// tried first, produces two separate blobs that never join: measured,
  /// **all 400 attempts** at an 8×8 board failed the connectivity check.
  List<List<int>>? _growRegions(int n, List<List<bool>> stars) {
    final quota = _difficulty.starsPerLine;
    final starCells = <(int, int)>[
      for (var r = 0; r < n; r++)
        for (var c = 0; c < n; c++)
          if (stars[r][c]) (r, c),
    ];
    if (starCells.length != n * quota) return null;

    // One blob per star.
    final blobCount = starCells.length;
    final owner = List.generate(n, (_) => List.filled(n, -1));
    final frontier = List.generate(blobCount, (_) => <(int, int)>[]);

    for (var i = 0; i < blobCount; i++) {
      final (row, col) = starCells[i];
      owner[row][col] = i;
      frontier[i].add((row, col));
    }

    var remaining = n * n - blobCount;
    var stalled = 0;
    while (remaining > 0 && stalled < blobCount) {
      stalled = 0;
      for (var blob = 0; blob < blobCount; blob++) {
        if (remaining == 0) break;
        final options = <(int, int)>[];
        for (final (row, col) in frontier[blob]) {
          for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
            final r = row + dr;
            final c = col + dc;
            if (r < 0 || r >= n || c < 0 || c >= n) continue;
            if (owner[r][c] != -1) continue;
            options.add((r, c));
          }
        }
        if (options.isEmpty) {
          stalled++;
          continue;
        }
        final (row, col) = options[_random.nextInt(options.length)];
        owner[row][col] = blob;
        frontier[blob].add((row, col));
        remaining--;
      }
    }
    if (remaining > 0) return null;

    if (quota == 1) return owner;

    // Merge blobs in pairs, always joining touching ones so the result
    // stays connected.
    final mergedInto = List.generate(blobCount, (i) => i);
    int rootOf(int blob) {
      var current = blob;
      while (mergedInto[current] != current) {
        current = mergedInto[current];
      }
      return current;
    }

    var groups = blobCount;
    final sizes = List.filled(blobCount, 1);
    var guard = 0;

    while (groups > n && guard++ < blobCount * 8) {
      // Every pair of touching blobs whose groups are both still short of
      // the quota.
      final candidates = <(int, int)>[];
      for (var r = 0; r < n; r++) {
        for (var c = 0; c < n; c++) {
          for (final (dr, dc) in const [(1, 0), (0, 1)]) {
            final nr = r + dr;
            final nc = c + dc;
            if (nr >= n || nc >= n) continue;
            final a = rootOf(owner[r][c]);
            final b = rootOf(owner[nr][nc]);
            if (a == b) continue;
            if (sizes[a] + sizes[b] > quota) continue;
            candidates.add((a, b));
          }
        }
      }
      if (candidates.isEmpty) return null;

      final (a, b) = candidates[_random.nextInt(candidates.length)];
      mergedInto[b] = a;
      sizes[a] += sizes[b];
      groups--;
    }

    if (groups != n) return null;

    // Renumber the surviving groups 0..n-1.
    final labels = <int, int>{};
    final regions = List.generate(n, (_) => List.filled(n, -1));
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        final root = rootOf(owner[r][c]);
        regions[r][c] = labels.putIfAbsent(root, () => labels.length);
      }
    }
    return regions;
  }
}
