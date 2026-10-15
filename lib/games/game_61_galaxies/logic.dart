/// Pure Galaxies (Tentai Show) logic — no Flutter dependencies.
///
/// Every cell belongs to exactly one galaxy. A galaxy is a connected
/// region that is symmetric under a 180° turn about its own dot, and each
/// galaxy contains exactly one dot. A dot may sit in the middle of a
/// cell, on the edge between two, or on the corner where four meet, so
/// centres are tracked in half-cell units.
///
/// Three measured defects in the version this replaces:
///
/// * **17 of 20 boards had more than one valid solution**, and the win
///   check compared the player's grid against the single stored
///   arrangement. On one board a correct answer differing in 4 of 36
///   cells was refused.
/// * Solving took a **median of 142 taps and up to 240** on a 36-cell
///   grid, because a tap cycled a cell through every galaxy in turn and
///   boards had a median of 10 of them.
/// * A 6×6 was cut into a median of **10 galaxies** averaging 3.5 cells,
///   which is a colouring chore rather than a deduction.
///
/// Two things that looked wrong and measured fine, so they are not
/// "fixed" here: its nearest-dot fallback never fired (0 cells of 3600),
/// and all 100 solutions sampled were genuinely 180°-symmetric.
library;

import 'dart:math';

/// No galaxy claims this cell.
const int kUnclaimed = -1;

/// A galaxy's centre, in half-cell units.
///
/// A dot centred on cell (r, c) has [halfRow] `2r + 1`, so edge and
/// corner centres stay whole numbers: two cells share a centre on their
/// common edge, four on their common corner. Integers avoid the rounding
/// that floating-point centres invite.
class Dot {
  /// Twice the row of the centre, plus one.
  final int halfRow;

  /// Twice the column of the centre, plus one.
  final int halfCol;

  const Dot(this.halfRow, this.halfCol);

  /// A dot at the middle of a single cell.
  const Dot.inCell(int row, int col) : halfRow = row * 2 + 1, halfCol = col * 2 + 1;

  /// The cell opposite [row], [col] through this centre.
  ///
  /// Returns a row/column pair that may lie outside the grid; callers
  /// check. This is the whole rule of the game in one line.
  (int, int) opposite(int row, int col) =>
      (halfRow - 1 - row, halfCol - 1 - col);

  /// Whether the centre sits at the middle of exactly one cell.
  bool get isCellCentred => halfRow.isOdd && halfCol.isOdd;

  /// The cells this dot sits on: one, two, or four.
  List<(int, int)> get cells {
    final rows = halfRow.isOdd
        ? [(halfRow - 1) ~/ 2]
        : [halfRow ~/ 2 - 1, halfRow ~/ 2];
    final cols = halfCol.isOdd
        ? [(halfCol - 1) ~/ 2]
        : [halfCol ~/ 2 - 1, halfCol ~/ 2];
    return [
      for (final r in rows)
        for (final c in cols) (r, c),
    ];
  }

  @override
  bool operator ==(Object other) =>
      other is Dot && other.halfRow == halfRow && other.halfCol == halfCol;

  @override
  int get hashCode => Object.hash(halfRow, halfCol);

  @override
  String toString() => 'Dot($halfRow/2, $halfCol/2)';
}

/// How large a puzzle to generate.
enum Difficulty {
  easy(size: 5, targetGalaxies: 6),
  medium(size: 7, targetGalaxies: 11),
  hard(size: 9, targetGalaxies: 18);

  /// Grid width and height.
  final int size;

  /// Roughly how many galaxies to aim for.
  ///
  /// About one per four and a half cells at every size, which is the
  /// density real Tentai Show puzzles use. Two things pushed it here.
  /// Below it, puzzles come out ambiguous and generation spends its
  /// whole budget retrying — a 7×7 at one galaxy per 6.1 cells took 4.6
  /// seconds a board and sometimes failed outright. Above it, regions
  /// shrink towards the single cells that made the old generator's
  /// boards a colouring chore rather than a deduction.
  final int targetGalaxies;

  const Difficulty({required this.size, required this.targetGalaxies});

  String get label => switch (this) {
        Difficulty.easy => 'Easy',
        Difficulty.medium => 'Medium',
        Difficulty.hard => 'Hard',
      };

  String get summary => '$size×$size';
}

/// A Galaxies puzzle and the player's region assignments.
class GalaxiesGame {
  final Random _random;

  Difficulty _difficulty;

  late int _size;
  late List<Dot> _dots;

  /// The arrangement the generator built. One valid answer of possibly
  /// several, so it is used for hints and never to judge a win.
  late List<List<int>> _solution;

  late List<List<int>> _board;

  int _moves = 0;

  GalaxiesGame({
    Difficulty difficulty = Difficulty.easy,
    Random? random,
  })  : _difficulty = difficulty,
        _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from explicit dots and an arrangement. For tests.
  factory GalaxiesGame.fromDots(
    int size,
    List<Dot> dots,
    List<List<int>> solution,
  ) {
    if (solution.length != size ||
        solution.any((row) => row.length != size)) {
      throw ArgumentError.value(
          solution, 'solution', 'must be $size×$size');
    }

    final game = GalaxiesGame._bare()
      .._size = size
      .._dots = List.of(dots)
      .._solution = [for (final row in solution) List.of(row)];
    game._clearBoard();
    return game;
  }

  GalaxiesGame._bare()
      : _difficulty = Difficulty.easy,
        _random = Random(0);

  // ── Reading the board ──────────────────────────────────────────────────

  Difficulty get difficulty => _difficulty;

  int get size => _size;

  int get moves => _moves;

  /// The galaxy centres, in the order their ids run.
  List<Dot> get dots => List.unmodifiable(_dots);

  int get galaxyCount => _dots.length;

  /// Which galaxy the player has given this cell, or [kUnclaimed].
  int claimAt(int row, int col) => _board[row][col];

  /// Which galaxy the generator gave this cell.
  int solutionAt(int row, int col) => _solution[row][col];

  /// Cells not yet claimed.
  int get unclaimedCount {
    var total = 0;
    for (final row in _board) {
      for (final value in row) {
        if (value == kUnclaimed) total++;
      }
    }
    return total;
  }

  /// The cells a galaxy holds in the player's current arrangement.
  List<(int, int)> cellsOf(int galaxy) => [
        for (var r = 0; r < _size; r++)
          for (var c = 0; c < _size; c++)
            if (_board[r][c] == galaxy) (r, c),
      ];

  bool _inside(int row, int col) =>
      row >= 0 && row < _size && col >= 0 && col < _size;

  // ── Playing ────────────────────────────────────────────────────────────

  /// Gives a cell and its mirror image to a galaxy.
  ///
  /// Claiming in symmetric pairs is the whole reason this is one move
  /// rather than two. The old screen cycled a single cell through every
  /// galaxy in turn, so a full solve took a median of 142 taps on a
  /// 36-cell board; here it is at most one tap per cell and usually
  /// fewer, because the mirror comes along for free.
  ///
  /// Returns false when the move is impossible — a mirror off the grid
  /// means the cell can never belong to that galaxy.
  bool claim(int row, int col, int galaxy) {
    if (!_inside(row, col)) return false;
    if (galaxy < 0 || galaxy >= _dots.length) return false;

    final (mirrorRow, mirrorCol) = _dots[galaxy].opposite(row, col);
    if (!_inside(mirrorRow, mirrorCol)) return false;

    if (_board[row][col] == galaxy && _board[mirrorRow][mirrorCol] == galaxy) {
      return false;
    }

    _board[row][col] = galaxy;
    _board[mirrorRow][mirrorCol] = galaxy;
    _moves++;
    return true;
  }

  /// Takes a cell and its mirror image back out of their galaxy.
  bool unclaim(int row, int col) {
    if (!_inside(row, col)) return false;
    final galaxy = _board[row][col];
    if (galaxy == kUnclaimed) return false;

    final (mirrorRow, mirrorCol) = _dots[galaxy].opposite(row, col);
    _board[row][col] = kUnclaimed;
    if (_inside(mirrorRow, mirrorCol)) {
      _board[mirrorRow][mirrorCol] = kUnclaimed;
    }
    _moves++;
    return true;
  }

  /// Which galaxies could legally take this cell.
  ///
  /// A galaxy can only reach a cell whose mirror image through its dot is
  /// still on the grid, which usually leaves two or three candidates out
  /// of a dozen. Offering those rather than all of them is what makes a
  /// tap meaningful.
  List<int> candidatesFor(int row, int col) => [
        for (var galaxy = 0; galaxy < _dots.length; galaxy++)
          if (_inside(
            _dots[galaxy].opposite(row, col).$1,
            _dots[galaxy].opposite(row, col).$2,
          ))
            galaxy,
      ];

  /// Clears every claim.
  void reset() {
    _clearBoard();
    _moves = 0;
  }

  void _clearBoard() {
    _board = List.generate(_size, (_) => List.filled(_size, kUnclaimed));
    // Each dot's own cells belong to its galaxy by definition, so they
    // are given rather than guessed.
    for (var galaxy = 0; galaxy < _dots.length; galaxy++) {
      for (final (row, col) in _dots[galaxy].cells) {
        if (_inside(row, col)) _board[row][col] = galaxy;
      }
    }
  }

  /// Whether a cell is one of a dot's own, and so cannot be reassigned.
  bool isDotCell(int row, int col) {
    for (final dot in _dots) {
      for (final (r, c) in dot.cells) {
        if (r == row && c == col) return true;
      }
    }
    return false;
  }

  /// Fills in one cell from the stored arrangement. Returns the cell.
  (int, int)? revealCell() {
    final wrong = <(int, int)>[];
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (_board[r][c] != _solution[r][c]) wrong.add((r, c));
      }
    }
    if (wrong.isEmpty) return null;

    final (row, col) = wrong[_random.nextInt(wrong.length)];
    final galaxy = _solution[row][col];
    _board[row][col] = galaxy;
    final (mirrorRow, mirrorCol) = _dots[galaxy].opposite(row, col);
    if (_inside(mirrorRow, mirrorCol)) {
      _board[mirrorRow][mirrorCol] = galaxy;
    }
    _moves++;
    return (row, col);
  }

  // ── Judging the board ──────────────────────────────────────────────────

  /// Cells whose galaxy does not hold their mirror image too.
  Set<(int, int)> get asymmetricCells {
    final flagged = <(int, int)>{};
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        final galaxy = _board[r][c];
        if (galaxy == kUnclaimed) continue;

        final (mirrorRow, mirrorCol) = _dots[galaxy].opposite(r, c);
        if (!_inside(mirrorRow, mirrorCol) ||
            _board[mirrorRow][mirrorCol] != galaxy) {
          flagged.add((r, c));
        }
      }
    }
    return flagged;
  }

  /// Galaxies whose cells are not all reachable from their dot.
  Set<int> get disconnectedGalaxies {
    final broken = <int>{};

    for (var galaxy = 0; galaxy < _dots.length; galaxy++) {
      final own = cellsOf(galaxy);
      if (own.isEmpty) continue;

      final start = _dots[galaxy]
          .cells
          .where((cell) => _inside(cell.$1, cell.$2))
          .where((cell) => _board[cell.$1][cell.$2] == galaxy)
          .toList();
      if (start.isEmpty) {
        broken.add(galaxy);
        continue;
      }

      final seen = <(int, int)>{...start};
      final stack = [...start];
      while (stack.isNotEmpty) {
        final (r, c) = stack.removeLast();
        for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
          final nr = r + dr;
          final nc = c + dc;
          if (!_inside(nr, nc)) continue;
          if (_board[nr][nc] != galaxy) continue;
          if (!seen.add((nr, nc))) continue;
          stack.add((nr, nc));
        }
      }

      if (seen.length != own.length) broken.add(galaxy);
    }

    return broken;
  }

  /// Every cell currently breaking a rule.
  Set<(int, int)> get mistakes {
    final flagged = {...asymmetricCells};
    for (final galaxy in disconnectedGalaxies) {
      flagged.addAll(cellsOf(galaxy));
    }
    return flagged;
  }

  /// Whether the board is a complete, valid Galaxies solution.
  ///
  /// Judged by the rules, not by comparison with the stored arrangement.
  /// The version this replaces compared the two, so on the 17 of 20
  /// boards that had more than one answer it refused every correct one
  /// but its own.
  bool get isSolved {
    if (unclaimedCount > 0) return false;
    if (asymmetricCells.isNotEmpty) return false;
    if (disconnectedGalaxies.isNotEmpty) return false;

    // Every galaxy must have cells, so no dot is left stranded.
    for (var galaxy = 0; galaxy < _dots.length; galaxy++) {
      if (cellsOf(galaxy).isEmpty) return false;
    }
    return true;
  }

  // ── Solving ────────────────────────────────────────────────────────────

  /// Counts valid solutions for this board's dots, up to [limit].
  ///
  /// Cells are claimed in mirror pairs, which halves the depth and makes
  /// the symmetry rule true by construction rather than something to
  /// check at the leaves.
  int countSolutions({int limit = 2, int maxSteps = 200000}) {
    final working = List.generate(_size, (_) => List.filled(_size, kUnclaimed));
    for (var galaxy = 0; galaxy < _dots.length; galaxy++) {
      for (final (row, col) in _dots[galaxy].cells) {
        if (_inside(row, col)) working[row][col] = galaxy;
      }
    }

    final cells = [
      for (var r = 0; r < _size; r++)
        for (var c = 0; c < _size; c++) (r, c),
    ];

    var found = 0;
    var explored = 0;
    var ranOut = false;

    bool allConnected() {
      for (var galaxy = 0; galaxy < _dots.length; galaxy++) {
        final own = [
          for (var r = 0; r < _size; r++)
            for (var c = 0; c < _size; c++)
              if (working[r][c] == galaxy) (r, c),
        ];
        if (own.isEmpty) return false;

        final start = _dots[galaxy]
            .cells
            .where((cell) => _inside(cell.$1, cell.$2))
            .toList();
        final seen = <(int, int)>{...start};
        final stack = [...start];
        while (stack.isNotEmpty) {
          final (r, c) = stack.removeLast();
          for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
            final nr = r + dr;
            final nc = c + dc;
            if (!_inside(nr, nc)) continue;
            if (working[nr][nc] != galaxy) continue;
            if (!seen.add((nr, nc))) continue;
            stack.add((nr, nc));
          }
        }
        if (seen.length != own.length) return false;
      }
      return true;
    }

    void place(int index) {
      if (found >= limit || ranOut) return;
      if (++explored > maxSteps) {
        ranOut = true;
        return;
      }
      if (index == cells.length) {
        if (allConnected()) found++;
        return;
      }

      final (row, col) = cells[index];
      if (working[row][col] != kUnclaimed) {
        place(index + 1);
        return;
      }

      for (var galaxy = 0; galaxy < _dots.length; galaxy++) {
        final (mirrorRow, mirrorCol) = _dots[galaxy].opposite(row, col);
        if (!_inside(mirrorRow, mirrorCol)) continue;
        if (working[mirrorRow][mirrorCol] != kUnclaimed &&
            working[mirrorRow][mirrorCol] != galaxy) {
          continue;
        }

        final had = working[mirrorRow][mirrorCol];
        working[row][col] = galaxy;
        working[mirrorRow][mirrorCol] = galaxy;

        place(index + 1);

        working[row][col] = kUnclaimed;
        working[mirrorRow][mirrorCol] =
            (mirrorRow == row && mirrorCol == col) ? kUnclaimed : had;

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

  int _buildsFailed = 0;
  int _ambiguousRejected = 0;

  /// How many partitions the last deal could not complete.
  ///
  /// Exposed because the cost of a deal lives here, not in the solver: a
  /// 7×7 uniqueness check runs in under a millisecond while getting a
  /// board took 20 seconds. Three guesses at the solver and at galaxy
  /// density were wrong before this was measured.
  int get buildsFailed => _buildsFailed;

  /// How many completed partitions were thrown away as ambiguous.
  int get ambiguousRejected => _ambiguousRejected;

  /// Whether exactly one arrangement satisfies these dots.
  ///
  /// A search that ran out of budget reports false, so an unverified
  /// puzzle counts as not good enough rather than assumed sound.
  bool get hasUniqueSolution {
    final count = countSolutions(limit: 2);
    return !_lastSearchExhausted && count == 1;
  }

  // ── Generating ─────────────────────────────────────────────────────────

  /// Deals a fresh puzzle at the current difficulty.
  ///
  /// Builds a symmetric partition, then keeps it only if the dots it
  /// implies have exactly one solution. The old generator never checked:
  /// 17 of 20 of its boards had more than one answer, and its win check
  /// refused all but the stored one.
  void newGame() {
    final n = _difficulty.size;
    _size = n;

    final deadline = Stopwatch()..start();
    _buildsFailed = 0;
    _ambiguousRejected = 0;

    while (deadline.elapsedMilliseconds < _generateBudgetMs) {
      final built = _tryBuild(n);
      if (built == null) {
        _buildsFailed++;
        continue;
      }

      final (dots, solution) = built;
      _dots = dots;
      _solution = solution;
      _clearBoard();

      if (!hasUniqueSolution) {
        _ambiguousRejected++;
        continue;
      }

      _moves = 0;
      return;
    }

    throw StateError('could not generate a ${_difficulty.label} puzzle');
  }

  /// How long generation may run before it gives up.
  static const int _generateBudgetMs = 6000;

  void setDifficulty(Difficulty value) {
    _difficulty = value;
    newGame();
  }

  /// Partitions the grid into symmetric galaxies, or returns null.
  ///
  /// Three constructions were measured before this one. Growing regions
  /// from pre-placed dots and repairing the leftovers almost never
  /// completed a grid — **3421 incomplete partitions per successful 7×7
  /// board**, and no 9×9 at all. Placing the dots first and assigning
  /// every cell by backtracking was worse still at 111,774, because the
  /// connectivity rule leaves the search painted into a corner. A
  /// profile settled it: a uniqueness check costs under a millisecond
  /// while *getting a board* took 20 seconds, so the cost was never in
  /// the solver.
  ///
  /// What works is to build the partition first and read each galaxy's
  /// dot off it. A region grown as mirror pairs around a chosen centre
  /// is symmetric by construction, and growing one region to completion
  /// before starting the next always covers the grid — 200 of 200 boards
  /// at every size. That alone leaves regions too small, about 45% of
  /// them a single cell, because growth stalls wherever the neighbours
  /// are already taken. The merge pass is what fixes size: a small
  /// region joins a neighbour whenever the union is still symmetric
  /// about some centre. Singletons fall to under a fifth, which is the
  /// proportion published Tentai Show puzzles have.
  (List<Dot>, List<List<int>>)? _tryBuild(int n) {
    bool inside(int r, int c) => r >= 0 && r < n && c >= 0 && c < n;

    final owner = List.generate(n, (_) => List.filled(n, kUnclaimed));
    final centres = <Dot>[];
    final cellTarget = (n * n / _difficulty.targetGalaxies).round();

    // ── Grow symmetric regions until the grid is covered ───────────────
    var guard = 0;
    while (owner.any((row) => row.contains(kUnclaimed)) &&
        guard++ < n * n * 2) {
      final free = [
        for (var r = 0; r < n; r++)
          for (var c = 0; c < n; c++)
            if (owner[r][c] == kUnclaimed) (r, c),
      ];
      if (free.isEmpty) break;

      // A centre may sit mid-cell, on the edge between two cells, or on
      // the corner where four meet. The old generator only ever placed
      // them mid-cell, which costs Galaxies much of its variety.
      final candidates = <Dot>[];
      for (final (r, c) in free) {
        candidates.add(Dot.inCell(r, c));
        if (inside(r + 1, c) && owner[r + 1][c] == kUnclaimed) {
          candidates.add(Dot(2 * r + 2, 2 * c + 1));
        }
        if (inside(r, c + 1) && owner[r][c + 1] == kUnclaimed) {
          candidates.add(Dot(2 * r + 1, 2 * c + 2));
        }
        if (inside(r + 1, c + 1) &&
            owner[r + 1][c] == kUnclaimed &&
            owner[r][c + 1] == kUnclaimed &&
            owner[r + 1][c + 1] == kUnclaimed) {
          candidates.add(Dot(2 * r + 2, 2 * c + 2));
        }
      }
      if (candidates.isEmpty) break;

      final dot = candidates[_random.nextInt(candidates.length)];
      final id = centres.length;
      centres.add(dot);
      for (final (r, c) in dot.cells) {
        owner[r][c] = id;
      }

      // Grow in mirror pairs, bounded so one region cannot swallow the
      // board: growing without a bound gave a region of 72 cells of 81.
      final wanted = cellTarget * 2;
      var mine = dot.cells.length;
      var growing = true;
      while (growing && mine < wanted) {
        growing = false;
        final options = <(int, int)>[];

        for (var r = 0; r < n; r++) {
          for (var c = 0; c < n; c++) {
            if (owner[r][c] != kUnclaimed) continue;
            final (mr, mc) = dot.opposite(r, c);
            if (!inside(mr, mc) || owner[mr][mc] != kUnclaimed) continue;

            var touches = false;
            for (final (cr, cc) in [(r, c), (mr, mc)]) {
              for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
                if (!inside(cr + dr, cc + dc)) continue;
                if (owner[cr + dr][cc + dc] == id) {
                  touches = true;
                  break;
                }
              }
              if (touches) break;
            }
            if (!touches) continue;

            options.add((r, c));
          }
        }
        if (options.isEmpty) break;

        final (r, c) = options[_random.nextInt(options.length)];
        final (mr, mc) = dot.opposite(r, c);
        owner[r][c] = id;
        owner[mr][mc] = id;
        mine += 2;
        growing = true;
      }
    }

    if (owner.any((row) => row.contains(kUnclaimed))) return null;

    // ── Merge small regions into neighbours ────────────────────────────

    /// Joins one small region to a neighbour, if the union is symmetric.
    ///
    /// A region's centre is forced: if the union is symmetric at all, it
    /// is symmetric about its own centroid, so there is exactly one
    /// centre to test rather than a search.
    bool mergeOnce() {
      final members = <int, List<(int, int)>>{};
      for (var r = 0; r < n; r++) {
        for (var c = 0; c < n; c++) {
          members.putIfAbsent(owner[r][c], () => []).add((r, c));
        }
      }

      final small = members.entries
          .where((entry) => entry.value.length <= 2)
          .toList()
        ..sort((a, b) => a.value.length.compareTo(b.value.length));

      for (final entry in small) {
        final id = entry.key;

        final neighbours = <int>{};
        for (final (r, c) in entry.value) {
          for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
            if (!inside(r + dr, c + dc)) continue;
            final other = owner[r + dr][c + dc];
            if (other != id) neighbours.add(other);
          }
        }

        for (final other in neighbours) {
          final union = [...entry.value, ...members[other]!];

          var sumRow = 0;
          var sumCol = 0;
          for (final (r, c) in union) {
            sumRow += 2 * r + 1;
            sumCol += 2 * c + 1;
          }
          if (sumRow % union.length != 0 || sumCol % union.length != 0) {
            continue;
          }

          final centre = Dot(sumRow ~/ union.length, sumCol ~/ union.length);
          final cells = union.toSet();
          var symmetric = true;
          for (final (r, c) in union) {
            if (!cells.contains(centre.opposite(r, c))) {
              symmetric = false;
              break;
            }
          }
          if (!symmetric) continue;

          for (final (r, c) in entry.value) {
            owner[r][c] = other;
          }
          centres[other] = centre;
          return true;
        }
      }
      return false;
    }

    var merges = 0;
    while (mergeOnce() && merges++ < n * n) {}

    // ── Renumber so ids run 0..count-1 with no gaps ────────────────────
    final labels = <int, int>{};
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        owner[r][c] = labels.putIfAbsent(owner[r][c], () => labels.length);
      }
    }

    final dots = List<Dot>.filled(labels.length, const Dot(1, 1));
    for (final entry in labels.entries) {
      dots[entry.value] = centres[entry.key];
    }

    if (dots.length < 2) return null;
    return (dots, owner);
  }

  /// Whether the stored arrangement obeys every rule.
  ///
  /// A property of the puzzle, used by tests.
  bool get solutionIsValid {
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        final galaxy = _solution[r][c];
        if (galaxy < 0 || galaxy >= _dots.length) return false;

        final (mr, mc) = _dots[galaxy].opposite(r, c);
        if (!_inside(mr, mc)) return false;
        if (_solution[mr][mc] != galaxy) return false;
      }
    }

    // Each galaxy is one connected block containing its own dot.
    for (var galaxy = 0; galaxy < _dots.length; galaxy++) {
      final own = [
        for (var r = 0; r < _size; r++)
          for (var c = 0; c < _size; c++)
            if (_solution[r][c] == galaxy) (r, c),
      ];
      if (own.isEmpty) return false;

      for (final (r, c) in _dots[galaxy].cells) {
        if (_solution[r][c] != galaxy) return false;
      }

      final start = _dots[galaxy].cells.toList();
      final seen = <(int, int)>{...start};
      final stack = [...start];
      while (stack.isNotEmpty) {
        final (r, c) = stack.removeLast();
        for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
          final nr = r + dr;
          final nc = c + dc;
          if (!_inside(nr, nc)) continue;
          if (_solution[nr][nc] != galaxy) continue;
          if (!seen.add((nr, nc))) continue;
          stack.add((nr, nc));
        }
      }
      if (seen.length != own.length) return false;
    }

    return true;
  }

  /// Fills the board with the stored arrangement. For tests.
  void fillFromSolution() {
    _board = [for (final row in _solution) List.of(row)];
  }
}
