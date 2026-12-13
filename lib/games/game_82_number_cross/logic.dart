/// Pure Number Cross logic — no Flutter dependencies.
///
/// A grid of digits 1–9. Cross some out so that, of the numbers left, no
/// row and no column holds the same digit twice, and each row and column
/// adds up to its clue.
///
/// The version this replaces had three hand-written puzzles, and **none
/// could be solved**: trying all 65,536 ways to cross out each 4×4 grid,
/// not one met every row and column sum, even ignoring the no-repeats rule
/// its brief names — which the game never enforced anyway. Every row could
/// meet its own sum; no choice of rows met the columns too. Every puzzle
/// here has exactly one answer under both rules.
library;

import 'dart:math';

/// What the player has done to a square.
enum Mark { none, crossed, circled }

/// How large a puzzle to deal.
enum Difficulty {
  easy(size: 5),
  medium(size: 6),
  hard(size: 7);

  final int size;

  const Difficulty({required this.size});

  String get label => switch (this) {
    Difficulty.easy => 'Easy',
    Difficulty.medium => 'Medium',
    Difficulty.hard => 'Hard',
  };

  String get summary => '$size×$size';
}

/// A Number Cross puzzle being played.
class NumberCrossGame {
  final Random _random;
  Difficulty _difficulty;

  late List<List<int>> _grid;
  late List<List<bool>> _keep;
  late List<int> _rowTargets;
  late List<int> _colTargets;
  late List<List<Mark>> _marks;
  int _moves = 0;
  int _dealsRejected = 0;

  NumberCrossGame({Difficulty difficulty = Difficulty.easy, Random? random})
    : _difficulty = difficulty,
      _random = random ?? Random() {
    deal();
  }

  /// A puzzle from explicit numbers and clues. For tests.
  NumberCrossGame.fromGrid(
    List<List<int>> grid, {
    required List<int> rowTargets,
    required List<int> colTargets,
  }) : _difficulty = Difficulty.easy,
       _random = Random(0) {
    _grid = [for (final r in grid) List.of(r)];
    _rowTargets = List.of(rowTargets);
    _colTargets = List.of(colTargets);
    _keep = [for (final r in grid) List.filled(r.length, true)];
    _resetMarks();
  }

  // ── Reading ────────────────────────────────────────────────────────────

  Difficulty get difficulty => _difficulty;
  int get size => _grid.length;
  int get moves => _moves;
  int get dealsRejected => _dealsRejected;

  int numberAt(int row, int col) => _grid[row][col];
  Mark markAt(int row, int col) => _marks[row][col];
  int rowTarget(int row) => _rowTargets[row];
  int colTarget(int col) => _colTargets[col];

  /// Whether the answer keeps this square. For hints and tests.
  bool answerKeeps(int row, int col) => _keep[row][col];

  bool _kept(int r, int c) => _marks[r][c] != Mark.crossed;

  /// The sum of a row's numbers not crossed out.
  int rowSum(int row) => [
    for (var c = 0; c < size; c++)
      if (_kept(row, c)) _grid[row][c],
  ].fold(0, (a, b) => a + b);

  int colSum(int col) => [
    for (var r = 0; r < size; r++)
      if (_kept(r, col)) _grid[r][col],
  ].fold(0, (a, b) => a + b);

  /// Squares not crossed out whose digit appears again, uncrossed, in the
  /// same row or column.
  Set<(int, int)> get repeats {
    final out = <(int, int)>{};
    for (var i = 0; i < size; i++) {
      final inRow = <int, List<int>>{};
      final inCol = <int, List<int>>{};
      for (var j = 0; j < size; j++) {
        if (_kept(i, j)) (inRow[_grid[i][j]] ??= []).add(j);
        if (_kept(j, i)) (inCol[_grid[j][i]] ??= []).add(j);
      }
      for (final cols in inRow.values) {
        if (cols.length > 1) out.addAll(cols.map((c) => (i, c)));
      }
      for (final rows in inCol.values) {
        if (rows.length > 1) out.addAll(rows.map((r) => (r, i)));
      }
    }
    return out;
  }

  /// Repeats that are settled mistakes, not just work still to do.
  ///
  /// At the start nothing is crossed out and the deal repeats digits on
  /// purpose, so every repeat is merely unfinished: flagging them all lit
  /// up half a 7×7 board before the first move. A repeat is reported only
  /// when it cannot be meant — both copies circled as kept, or the line
  /// already meets its sum with both still in it.
  Set<(int, int)> get conflicts {
    final out = <(int, int)>{};
    final n = size;
    void line(List<(int, int)> squares, bool met) {
      final byDigit = <int, List<(int, int)>>{};
      for (final (r, c) in squares) {
        if (_kept(r, c)) (byDigit[_grid[r][c]] ??= []).add((r, c));
      }
      for (final group in byDigit.values) {
        if (group.length < 2) continue;
        final circled = group
            .where((s) => _marks[s.$1][s.$2] == Mark.circled)
            .length;
        if (met || circled >= 2) out.addAll(group);
      }
    }

    for (var i = 0; i < n; i++) {
      line([for (var c = 0; c < n; c++) (i, c)], rowSum(i) == _rowTargets[i]);
      line([for (var r = 0; r < n; r++) (r, i)], colSum(i) == _colTargets[i]);
    }
    return out;
  }

  /// Whether every sum is met and nothing repeats. Judged by the rules.
  bool get isSolved {
    for (var i = 0; i < size; i++) {
      if (rowSum(i) != _rowTargets[i] || colSum(i) != _colTargets[i]) {
        return false;
      }
    }
    return repeats.isEmpty;
  }

  // ── Playing ────────────────────────────────────────────────────────────

  /// A tap: crosses a square out, or brings it back.
  bool toggleCross(int row, int col) {
    if (isSolved) return false;
    _marks[row][col] = _marks[row][col] == Mark.crossed
        ? Mark.none
        : Mark.crossed;
    _moves++;
    return true;
  }

  /// A long press: circles a square as surely kept, or uncircles it. A
  /// circle is a note; it counts as kept.
  bool toggleCircle(int row, int col) {
    if (isSolved) return false;
    _marks[row][col] = _marks[row][col] == Mark.circled
        ? Mark.none
        : Mark.circled;
    _moves++;
    return true;
  }

  void _resetMarks() {
    _marks = List.generate(size, (_) => List.filled(size, Mark.none));
  }

  void restart() {
    _resetMarks();
    _moves = 0;
  }

  /// Fixes one square to the answer: crosses one that should go, or
  /// circles one that should stay. Wrong crosses are fixed first.
  (int, int)? hint() {
    if (isSolved) return null;
    // Wrong marks first: a crossed square the answer keeps, or a circled
    // one it crosses out. Then a square not yet settled.
    final wrong = <(int, int)>[];
    final open = <(int, int)>[];
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        final mark = _marks[r][c];
        final keep = _keep[r][c];
        if ((mark == Mark.crossed && keep) || (mark == Mark.circled && !keep)) {
          wrong.add((r, c));
        } else if ((!keep && mark != Mark.crossed) ||
            (keep && mark == Mark.none)) {
          open.add((r, c));
        }
      }
    }
    final pool = wrong.isNotEmpty ? wrong : open;
    if (pool.isEmpty) return null;
    final (r, c) = pool[_random.nextInt(pool.length)];
    _marks[r][c] = _keep[r][c] ? Mark.circled : Mark.crossed;
    _moves++;
    return (r, c);
  }

  void setDifficulty(Difficulty value) {
    _difficulty = value;
    deal();
  }

  /// Lays out the answer. For tests.
  void fillFromAnswer() {
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        _marks[r][c] = _keep[r][c] ? Mark.none : Mark.crossed;
      }
    }
  }

  // ── Solving ────────────────────────────────────────────────────────────

  bool _lastSearchExhausted = false;
  bool get lastSearchExhausted => _lastSearchExhausted;

  /// Counts answers, up to [limit].
  ///
  /// For each row, lists every choice of squares to keep that meets the
  /// row's sum with no repeated digit — at most 2^7 — then picks one per
  /// row, top to bottom, abandoning a branch as soon as a column runs over
  /// its sum, repeats a digit, or can no longer reach its sum.
  int countSolutions({int limit = 2, int maxSteps = 2000000}) {
    final n = size;
    final options = <List<int>>[];
    for (var r = 0; r < n; r++) {
      final rowOptions = <int>[];
      for (var mask = 0; mask < 1 << n; mask++) {
        var sum = 0;
        var seen = 0;
        var ok = true;
        for (var c = 0; c < n && ok; c++) {
          if (mask & (1 << c) == 0) continue;
          final d = _grid[r][c];
          if (seen & (1 << d) != 0) ok = false;
          seen |= 1 << d;
          sum += d;
        }
        if (ok && sum == _rowTargets[r]) rowOptions.add(mask);
      }
      options.add(rowOptions);
    }

    // The most each column could still gain from the rows below row r.
    final colSum = List.filled(n, 0);
    final colSeen = List.filled(n, 0);
    var found = 0;
    var steps = 0;
    var ranOut = false;

    void place(int r) {
      if (found >= limit || ranOut) return;
      if (++steps > maxSteps) {
        ranOut = true;
        return;
      }
      if (r == n) {
        for (var c = 0; c < n; c++) {
          if (colSum[c] != _colTargets[c]) return;
        }
        found++;
        return;
      }
      for (final mask in options[r]) {
        var ok = true;
        for (var c = 0; c < n && ok; c++) {
          if (mask & (1 << c) == 0) continue;
          final d = _grid[r][c];
          if (colSeen[c] & (1 << d) != 0) ok = false;
          if (colSum[c] + d > _colTargets[c]) ok = false;
        }
        if (!ok) continue;
        for (var c = 0; c < n; c++) {
          if (mask & (1 << c) != 0) {
            colSum[c] += _grid[r][c];
            colSeen[c] |= 1 << _grid[r][c];
          }
        }
        // Each column must still be able to reach its sum from below.
        var reachable = true;
        for (var c = 0; c < n && reachable; c++) {
          var room = 0;
          for (var rr = r + 1; rr < n; rr++) {
            room += _grid[rr][c];
          }
          if (colSum[c] + room < _colTargets[c]) reachable = false;
        }
        if (reachable) place(r + 1);
        for (var c = 0; c < n; c++) {
          if (mask & (1 << c) != 0) {
            colSum[c] -= _grid[r][c];
            colSeen[c] &= ~(1 << _grid[r][c]);
          }
        }
        if (found >= limit || ranOut) return;
      }
    }

    place(0);
    _lastSearchExhausted = ranOut;
    return found;
  }

  bool get hasUniqueSolution =>
      countSolutions(limit: 2) == 1 && !_lastSearchExhausted;

  // ── Dealing ────────────────────────────────────────────────────────────

  /// Deals a puzzle with exactly one answer.
  ///
  /// Picks which squares to keep — about two thirds, no digit twice in a
  /// row or column among them — fills the rest with digits that often
  /// repeat a kept one (so the no-repeats rule does real work), sums the
  /// kept squares into clues, and keeps the deal only if the solver finds
  /// one answer.
  void deal() {
    final n = _difficulty.size;
    _dealsRejected = 0;
    while (true) {
      _grid = List.generate(n, (_) => List.filled(n, 0));
      _keep = List.generate(n, (_) => List.filled(n, false));
      // Kept squares: a random digit not yet used in the row or column.
      for (var r = 0; r < n; r++) {
        for (var c = 0; c < n; c++) {
          if (_random.nextDouble() > 0.65) continue;
          final used = {
            for (var k = 0; k < n; k++)
              if (_keep[r][k]) _grid[r][k],
            for (var k = 0; k < n; k++)
              if (_keep[k][c]) _grid[k][c],
          };
          final free = [
            for (var d = 1; d <= 9; d++)
              if (!used.contains(d)) d,
          ];
          if (free.isEmpty) continue;
          _grid[r][c] = free[_random.nextInt(free.length)];
          _keep[r][c] = true;
        }
      }
      // Every row and column keeps at least one square.
      var empty = false;
      for (var i = 0; i < n; i++) {
        if (!_keep[i].contains(true)) empty = true;
        if (![for (var k = 0; k < n; k++) _keep[k][i]].contains(true)) {
          empty = true;
        }
      }
      if (empty) {
        _dealsRejected++;
        continue;
      }
      // Crossed squares: often a digit already kept in the row.
      for (var r = 0; r < n; r++) {
        for (var c = 0; c < n; c++) {
          if (_keep[r][c]) continue;
          final kept = [
            for (var k = 0; k < n; k++)
              if (_keep[r][k]) _grid[r][k],
          ];
          _grid[r][c] = _random.nextBool() && kept.isNotEmpty
              ? kept[_random.nextInt(kept.length)]
              : 1 + _random.nextInt(9);
        }
      }
      _rowTargets = [
        for (var r = 0; r < n; r++)
          [
            for (var c = 0; c < n; c++)
              if (_keep[r][c]) _grid[r][c],
          ].fold(0, (a, b) => a + b),
      ];
      _colTargets = [
        for (var c = 0; c < n; c++)
          [
            for (var r = 0; r < n; r++)
              if (_keep[r][c]) _grid[r][c],
          ].fold(0, (a, b) => a + b),
      ];
      if (hasUniqueSolution) break;
      _dealsRejected++;
    }
    _resetMarks();
    _moves = 0;
  }
}
