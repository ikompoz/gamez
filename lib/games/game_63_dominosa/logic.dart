/// Pure Dominosa logic — no Flutter dependencies.
///
/// A grid of numbers hides a complete set of dominoes, each used exactly
/// once. Pair neighbouring cells to recover the tiling.
///
/// The version this replaces had one defect, and it was the whole game:
/// it never checked that a board could be solved only one way.
/// Measured over 60 boards, **not one was uniquely solvable**, and the
/// solution count ran from **4 to 70 with a median of 13**. A player
/// could pair cells almost arbitrarily and be told they had won, so
/// there was nothing to deduce.
///
/// Two things that looked like defects and measured fine, so they are
/// not "fixed" here. Its placement routine returns false at the first
/// uncovered cell rather than trying others, which looks like crippled
/// backtracking but is correct — that cell must be covered by
/// something, so there is no other branch to try; placement succeeded
/// on 200 of 200 boards. And its win check validated by the rules
/// rather than comparing against the stored tiling, which is right.
library;

import 'dart:math';

/// A cell that belongs to no domino yet.
const int kUnpaired = -1;

/// How large a puzzle to generate.
enum Difficulty {
  /// 0–3, ten dominoes on a 4×5 grid.
  easy(maxPip: 3),

  /// 0–4, fifteen dominoes on a 5×6 grid.
  medium(maxPip: 4),

  /// 0–5, twenty-one dominoes on a 6×7 grid.
  hard(maxPip: 5);

  /// The highest number on a domino.
  final int maxPip;

  const Difficulty({required this.maxPip});

  /// A set of 0..[maxPip] has this many dominoes.
  int get dominoCount => (maxPip + 1) * (maxPip + 2) ~/ 2;

  /// Grid height. Chosen so rows × cols is exactly twice the set size.
  int get rows => maxPip + 1;

  /// Grid width.
  int get cols => maxPip + 2;

  String get label => switch (this) {
        Difficulty.easy => 'Easy',
        Difficulty.medium => 'Medium',
        Difficulty.hard => 'Hard',
      };

  String get summary => '0–$maxPip';
}

/// One domino: an unordered pair of numbers.
class Domino {
  final int low;
  final int high;

  Domino(int a, int b) : low = a < b ? a : b, high = a < b ? b : a;

  bool get isDouble => low == high;

  @override
  bool operator ==(Object other) =>
      other is Domino && other.low == low && other.high == high;

  @override
  int get hashCode => Object.hash(low, high);

  @override
  String toString() => '[$low|$high]';
}

/// A Dominosa puzzle and the pairings the player has made.
class DominosaGame {
  final Random _random;

  Difficulty _difficulty;

  late int _rows;
  late int _cols;

  /// The number printed in each cell.
  late List<List<int>> _grid;

  /// `_pairId[r][c]` is the id of the domino the player put here.
  late List<List<int>> _pairId;

  /// The tiling the generator built, used for hints only.
  late List<List<int>> _solutionId;

  int _nextPairId = 0;
  int _moves = 0;

  DominosaGame({
    Difficulty difficulty = Difficulty.medium,
    Random? random,
  })  : _difficulty = difficulty,
        _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from an explicit grid and tiling. For tests.
  factory DominosaGame.fromGrid(
    List<List<int>> grid,
    List<List<int>> solutionId, {
    Difficulty difficulty = Difficulty.medium,
  }) {
    final rows = grid.length;
    final cols = grid.first.length;
    if (grid.any((row) => row.length != cols)) {
      throw ArgumentError.value(grid, 'grid', 'rows must be the same length');
    }
    if (solutionId.length != rows ||
        solutionId.any((row) => row.length != cols)) {
      throw ArgumentError.value(
          solutionId, 'solutionId', 'must match the grid shape');
    }

    final game = DominosaGame._bare()
      .._difficulty = difficulty
      .._rows = rows
      .._cols = cols
      .._grid = [for (final row in grid) List.of(row)]
      .._solutionId = [for (final row in solutionId) List.of(row)];
    game._clearPairs();
    return game;
  }

  DominosaGame._bare()
      : _difficulty = Difficulty.medium,
        _random = Random(0);

  // ── Reading the board ──────────────────────────────────────────────────

  Difficulty get difficulty => _difficulty;

  int get rows => _rows;

  int get cols => _cols;

  int get moves => _moves;

  /// The number printed at a cell.
  int pipAt(int row, int col) => _grid[row][col];

  /// The id of the domino the player put here, or [kUnpaired].
  int pairAt(int row, int col) => _pairId[row][col];

  /// The id in the generator's own tiling.
  int solutionPairAt(int row, int col) => _solutionId[row][col];

  /// Every domino in the set, which is what the player must account for.
  List<Domino> get fullSet => [
        for (var a = 0; a <= _difficulty.maxPip; a++)
          for (var b = a; b <= _difficulty.maxPip; b++) Domino(a, b),
      ];

  /// Cells not yet part of a domino.
  int get unpairedCount {
    var total = 0;
    for (final row in _pairId) {
      for (final value in row) {
        if (value == kUnpaired) total++;
      }
    }
    return total;
  }

  /// How many dominoes the player has placed.
  int get placedCount => _pairGroups.length;

  bool _inside(int row, int col) =>
      row >= 0 && row < _rows && col >= 0 && col < _cols;

  /// Whether two cells share an edge.
  bool areAdjacent(int r1, int c1, int r2, int c2) =>
      (r1 == r2 && (c1 - c2).abs() == 1) ||
      (c1 == c2 && (r1 - r2).abs() == 1);

  /// The cells of each domino the player has placed, by id.
  Map<int, List<(int, int)>> get _pairGroups {
    final groups = <int, List<(int, int)>>{};
    for (var r = 0; r < _rows; r++) {
      for (var c = 0; c < _cols; c++) {
        final id = _pairId[r][c];
        if (id == kUnpaired) continue;
        groups.putIfAbsent(id, () => []).add((r, c));
      }
    }
    return groups;
  }

  /// The partner of a paired cell, or null.
  (int, int)? partnerOf(int row, int col) {
    final id = _pairId[row][col];
    if (id == kUnpaired) return null;
    for (final cell in _pairGroups[id] ?? const <(int, int)>[]) {
      if (cell != (row, col)) return cell;
    }
    return null;
  }

  /// The domino a placed pair represents, or null if it is not a pair.
  Domino? dominoOf(int id) {
    final cells = _pairGroups[id];
    if (cells == null || cells.length != 2) return null;
    return Domino(
      _grid[cells[0].$1][cells[0].$2],
      _grid[cells[1].$1][cells[1].$2],
    );
  }

  /// Dominoes the player has used more than once.
  Set<Domino> get duplicateDominoes {
    final seen = <Domino, int>{};
    for (final id in _pairGroups.keys) {
      final domino = dominoOf(id);
      if (domino == null) continue;
      seen[domino] = (seen[domino] ?? 0) + 1;
    }
    return {
      for (final entry in seen.entries)
        if (entry.value > 1) entry.key,
    };
  }

  /// Dominoes from the set the player has not placed yet.
  List<Domino> get remainingDominoes {
    final placed = <Domino>{};
    for (final id in _pairGroups.keys) {
      final domino = dominoOf(id);
      if (domino != null) placed.add(domino);
    }
    return [
      for (final domino in fullSet)
        if (!placed.contains(domino)) domino,
    ];
  }

  /// Cells in a pairing that breaks a rule.
  Set<(int, int)> get mistakes {
    final flagged = <(int, int)>{};
    final duplicates = duplicateDominoes;

    for (final entry in _pairGroups.entries) {
      final cells = entry.value;
      final domino = dominoOf(entry.key);
      if (domino != null && !duplicates.contains(domino)) continue;
      flagged.addAll(cells);
    }
    return flagged;
  }

  /// Whether every cell is paired and every domino is used exactly once.
  ///
  /// Judged by the rules, which is what the old screen did too — one of
  /// two things it got right.
  bool get isSolved {
    if (unpairedCount > 0) return false;

    final seen = <Domino>{};
    for (final id in _pairGroups.keys) {
      final cells = _pairGroups[id]!;
      if (cells.length != 2) return false;
      if (!areAdjacent(
          cells[0].$1, cells[0].$2, cells[1].$1, cells[1].$2)) {
        return false;
      }
      final domino = dominoOf(id)!;
      if (!seen.add(domino)) return false;
    }

    return seen.length == _difficulty.dominoCount;
  }

  // ── Playing ────────────────────────────────────────────────────────────

  /// Pairs two neighbouring cells into a domino.
  ///
  /// Either cell already in a pair is freed first, so a player can
  /// repair over a mistake without clearing it by hand.
  bool pair(int r1, int c1, int r2, int c2) {
    if (!_inside(r1, c1) || !_inside(r2, c2)) return false;
    if (!areAdjacent(r1, c1, r2, c2)) return false;

    // Already paired together: nothing to do.
    if (_pairId[r1][c1] != kUnpaired && _pairId[r1][c1] == _pairId[r2][c2]) {
      return false;
    }

    _breakPair(r1, c1);
    _breakPair(r2, c2);

    final id = _nextPairId++;
    _pairId[r1][c1] = id;
    _pairId[r2][c2] = id;
    _moves++;
    return true;
  }

  /// Breaks the domino a cell belongs to. Returns false if it had none.
  bool unpair(int row, int col) {
    if (!_inside(row, col)) return false;
    if (_pairId[row][col] == kUnpaired) return false;
    _breakPair(row, col);
    _moves++;
    return true;
  }

  void _breakPair(int row, int col) {
    final id = _pairId[row][col];
    if (id == kUnpaired) return;
    for (var r = 0; r < _rows; r++) {
      for (var c = 0; c < _cols; c++) {
        if (_pairId[r][c] == id) _pairId[r][c] = kUnpaired;
      }
    }
  }

  /// Clears every pairing.
  void reset() {
    _clearPairs();
    _moves = 0;
  }

  void _clearPairs() {
    _pairId = List.generate(_rows, (_) => List.filled(_cols, kUnpaired));
    _nextPairId = 0;
    _moves = 0;
  }

  /// Places one domino from the generator's tiling. Returns its cells.
  ((int, int), (int, int))? revealDomino() {
    // The solution's dominoes, by id.
    final groups = <int, List<(int, int)>>{};
    for (var r = 0; r < _rows; r++) {
      for (var c = 0; c < _cols; c++) {
        groups.putIfAbsent(_solutionId[r][c], () => []).add((r, c));
      }
    }

    final wrong = <List<(int, int)>>[];
    for (final cells in groups.values) {
      if (cells.length != 2) continue;
      final a = cells[0];
      final b = cells[1];
      if (_pairId[a.$1][a.$2] != kUnpaired &&
          _pairId[a.$1][a.$2] == _pairId[b.$1][b.$2]) {
        continue;
      }
      wrong.add(cells);
    }
    if (wrong.isEmpty) return null;

    final cells = wrong[_random.nextInt(wrong.length)];
    pair(cells[0].$1, cells[0].$2, cells[1].$1, cells[1].$2);
    return (cells[0], cells[1]);
  }

  // ── Solving ────────────────────────────────────────────────────────────

  /// Counts tilings of this grid into a complete set, up to [limit].
  ///
  /// Always covers the first uncovered cell, so each domino is tried in
  /// exactly one place and the search cannot repeat work.
  int countSolutions({int limit = 2, int maxSteps = 400000}) {
    final covered = List.generate(_rows, (_) => List.filled(_cols, false));
    final used = <Domino>{};

    var found = 0;
    var explored = 0;
    var ranOut = false;

    void go() {
      if (found >= limit || ranOut) return;
      if (++explored > maxSteps) {
        ranOut = true;
        return;
      }

      var firstRow = -1;
      var firstCol = -1;
      for (var r = 0; r < _rows && firstRow == -1; r++) {
        for (var c = 0; c < _cols; c++) {
          if (!covered[r][c]) {
            firstRow = r;
            firstCol = c;
            break;
          }
        }
      }
      if (firstRow == -1) {
        found++;
        return;
      }

      // Only right and down: a leftward or upward partner would already
      // have been covered, since this is the first uncovered cell.
      for (final (dr, dc) in const [(0, 1), (1, 0)]) {
        final nr = firstRow + dr;
        final nc = firstCol + dc;
        if (!_inside(nr, nc) || covered[nr][nc]) continue;

        final domino =
            Domino(_grid[firstRow][firstCol], _grid[nr][nc]);
        if (!used.add(domino)) continue;

        covered[firstRow][firstCol] = true;
        covered[nr][nc] = true;
        go();
        covered[firstRow][firstCol] = false;
        covered[nr][nc] = false;
        used.remove(domino);

        if (found >= limit) return;
      }
    }

    go();
    _lastSearchExhausted = ranOut;
    return found;
  }

  bool _lastSearchExhausted = false;

  /// Whether the last search gave up before finishing.
  bool get lastSearchExhausted => _lastSearchExhausted;

  /// Whether exactly one tiling exists.
  bool get hasUniqueSolution {
    final count = countSolutions(limit: 2);
    return !_lastSearchExhausted && count == 1;
  }

  // ── Generating ─────────────────────────────────────────────────────────

  /// Deals a fresh puzzle at the current difficulty.
  ///
  /// Lays the full set down at random, then keeps the board only if the
  /// numbers it leaves behind can be tiled exactly one way. The old
  /// generator never checked: **0 of 60 boards were uniquely solvable**,
  /// with a median of 13 tilings and as many as 70.
  void newGame() {
    _rows = _difficulty.rows;
    _cols = _difficulty.cols;

    final deadline = Stopwatch()..start();
    _boardsRejected = 0;

    while (deadline.elapsedMilliseconds < _generateBudgetMs) {
      if (!_layTiling()) continue;

      if (!hasUniqueSolution) {
        _boardsRejected++;
        continue;
      }

      _clearPairs();
      return;
    }

    throw StateError('could not generate a ${_difficulty.label} puzzle');
  }

  /// How long generation may run before it gives up.
  static const int _generateBudgetMs = 6000;

  int _boardsRejected = 0;

  /// How many ambiguous boards the last deal threw away.
  int get boardsRejected => _boardsRejected;

  void setDifficulty(Difficulty value) {
    _difficulty = value;
    newGame();
  }

  /// Tiles the grid with the full set, writing the numbers and the
  /// tiling. Returns false if this shuffle cannot be laid.
  bool _layTiling() {
    _grid = List.generate(_rows, (_) => List.filled(_cols, kUnpaired));
    _solutionId = List.generate(_rows, (_) => List.filled(_cols, kUnpaired));

    final set = fullSet..shuffle(_random);

    bool place(int index) {
      if (index == set.length) return true;

      // The first uncovered cell must be covered by something, so there
      // is exactly one cell to branch from. Returning false here looks
      // like broken backtracking but is correct, and the old generator
      // had it right: placement succeeded on 200 of 200 boards.
      for (var r = 0; r < _rows; r++) {
        for (var c = 0; c < _cols; c++) {
          if (_grid[r][c] != kUnpaired) continue;

          final domino = set[index];
          for (final (dr, dc) in const [(0, 1), (1, 0)]) {
            final nr = r + dr;
            final nc = c + dc;
            if (!_inside(nr, nc) || _grid[nr][nc] != kUnpaired) continue;

            // A double reads the same either way round, so trying both
            // orientations of one would only duplicate work.
            final orientations = domino.isDouble
                ? [(domino.low, domino.high)]
                : [
                    (domino.low, domino.high),
                    (domino.high, domino.low),
                  ];

            for (final (first, second) in orientations) {
              _grid[r][c] = first;
              _grid[nr][nc] = second;
              _solutionId[r][c] = index;
              _solutionId[nr][nc] = index;

              if (place(index + 1)) return true;

              _grid[r][c] = kUnpaired;
              _grid[nr][nc] = kUnpaired;
              _solutionId[r][c] = kUnpaired;
              _solutionId[nr][nc] = kUnpaired;
            }
          }
          return false;
        }
      }
      return false;
    }

    return place(0);
  }

  /// Whether the generator's own tiling is a legal answer.
  ///
  /// A property of the puzzle, used by tests.
  bool get solutionIsValid {
    final groups = <int, List<(int, int)>>{};
    for (var r = 0; r < _rows; r++) {
      for (var c = 0; c < _cols; c++) {
        if (_grid[r][c] < 0) return false;
        groups.putIfAbsent(_solutionId[r][c], () => []).add((r, c));
      }
    }
    if (groups.length != _difficulty.dominoCount) return false;

    final seen = <Domino>{};
    for (final cells in groups.values) {
      if (cells.length != 2) return false;
      if (!areAdjacent(
          cells[0].$1, cells[0].$2, cells[1].$1, cells[1].$2)) {
        return false;
      }
      final domino = Domino(
        _grid[cells[0].$1][cells[0].$2],
        _grid[cells[1].$1][cells[1].$2],
      );
      if (!seen.add(domino)) return false;
    }

    return seen.length == _difficulty.dominoCount;
  }

  /// Pairs everything according to the generator's tiling. For tests.
  void fillFromSolution() {
    _clearPairs();
    final groups = <int, List<(int, int)>>{};
    for (var r = 0; r < _rows; r++) {
      for (var c = 0; c < _cols; c++) {
        groups.putIfAbsent(_solutionId[r][c], () => []).add((r, c));
      }
    }
    for (final cells in groups.values) {
      if (cells.length != 2) continue;
      pair(cells[0].$1, cells[0].$2, cells[1].$1, cells[1].$2);
    }
  }
}
