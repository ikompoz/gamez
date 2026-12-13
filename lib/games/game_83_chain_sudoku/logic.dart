/// Pure Sudoku-variant logic — no Flutter dependencies.
///
/// Shared by Jigsaw Sudoku (83), Arrow Sudoku (84) and Killer Sudoku (85).
/// A grid of side n holds the digits 1–n, each once in every row, every
/// column and every region. Variants add:
///
/// * **regions** of any shape — Jigsaw;
/// * **cages**: the digits in a cage add up to its sum and do not repeat
///   — Killer;
/// * **arrows**: the digits along an arrow's shaft add up to the digit in
///   its circle — Arrow.
///
/// The three shipped screens each carried two hand-written 6×6 puzzles,
/// and all six were broken: Jigsaw's regions were sized 5, 4, 5, 6, 7 and
/// 9 squares — a 9-square region cannot hold six different digits —
/// Arrow's stored solutions repeated digits in a row (one carried the
/// comment "intentionally simplified"), and Killer had a two-square cage
/// adding up to 1.
library;

import 'dart:math';

/// A cage: its squares, and the sum they must make.
class Cage {
  final List<(int, int)> cells;
  final int sum;

  const Cage(this.cells, this.sum);
}

/// An arrow: its circle, and the squares along its shaft.
class Arrow {
  final (int, int) circle;
  final List<(int, int)> shaft;

  const Arrow(this.circle, this.shaft);
}

/// The rules of one puzzle: size, regions, and any cages or arrows.
class VariantRules {
  final int n;

  /// Which region each square belongs to, 0 to n − 1.
  final List<List<int>> regions;
  final List<Cage> cages;
  final List<Arrow> arrows;

  const VariantRules({
    required this.n,
    required this.regions,
    this.cages = const [],
    this.arrows = const [],
  });

  /// The usual boxes: 2×3 for a 6×6, 3×3 for a 9×9.
  static List<List<int>> boxes(int n) {
    final (bh, bw) = n == 6 ? (2, 3) : (3, 3);
    return [
      for (var r = 0; r < n; r++)
        [for (var c = 0; c < n; c++) (r ~/ bh) * (n ~/ bw) + c ~/ bw],
    ];
  }
}

/// A puzzle: its rules, the given digits, and the one answer.
class VariantPuzzle {
  final VariantRules rules;
  final List<List<int>> givens;
  final List<List<int>> solution;

  const VariantPuzzle(this.rules, this.givens, this.solution);

  int get n => rules.n;
}

// ── Checking ─────────────────────────────────────────────────────────────

/// Every way [grid] (0 = empty) breaks [rules], as squares in conflict.
/// Only filled squares are judged; an empty square breaks nothing yet,
/// except that a full cage or arrow must add up.
Set<(int, int)> conflictsIn(VariantRules rules, List<List<int>> grid) {
  final n = rules.n;
  final out = <(int, int)>{};
  void group(Iterable<(int, int)> squares) {
    final at = <int, List<(int, int)>>{};
    for (final (r, c) in squares) {
      final v = grid[r][c];
      if (v != 0) (at[v] ??= []).add((r, c));
    }
    for (final g in at.values) {
      if (g.length > 1) out.addAll(g);
    }
  }

  for (var i = 0; i < n; i++) {
    group([for (var c = 0; c < n; c++) (i, c)]);
    group([for (var r = 0; r < n; r++) (r, i)]);
  }
  for (var g = 0; g < n; g++) {
    group([
      for (var r = 0; r < n; r++)
        for (var c = 0; c < n; c++)
          if (rules.regions[r][c] == g) (r, c),
    ]);
  }
  for (final cage in rules.cages) {
    group(cage.cells);
    final values = cage.cells.map((s) => grid[s.$1][s.$2]);
    final sum = values.fold(0, (a, b) => a + b);
    if (sum > cage.sum || (!values.contains(0) && sum != cage.sum)) {
      out.addAll(cage.cells);
    }
  }
  for (final arrow in rules.arrows) {
    final circle = grid[arrow.circle.$1][arrow.circle.$2];
    final shaft = arrow.shaft.map((s) => grid[s.$1][s.$2]);
    final sum = shaft.fold(0, (a, b) => a + b);
    final full = circle != 0 && !shaft.contains(0);
    if ((full && sum != circle) || (circle != 0 && sum > circle)) {
      out.addAll([arrow.circle, ...arrow.shaft]);
    }
  }
  return out;
}

/// Whether [grid] is full and breaks no rule.
bool isComplete(VariantRules rules, List<List<int>> grid) =>
    grid.every((row) => !row.contains(0)) && conflictsIn(rules, grid).isEmpty;

// ── Solving ──────────────────────────────────────────────────────────────

/// A search over [rules] from [grid], used to count answers and to fill
/// grids. Candidates are bit masks; the square with fewest is tried first;
/// cages and arrows are cut by the least and most they could still add up
/// to.
class VariantSolver {
  final VariantRules rules;
  final int n;
  late final List<int> _row, _col, _reg;
  late final List<List<int>> _cagesOf, _arrowsOf;
  late final List<List<int>> _cageCells, _arrowShaft;
  late final List<int> _arrowCircle;

  VariantSolver(this.rules) : n = rules.n {
    final count = n * n;
    _row = [for (var i = 0; i < count; i++) i ~/ n];
    _col = [for (var i = 0; i < count; i++) i % n];
    _reg = [for (var i = 0; i < count; i++) rules.regions[i ~/ n][i % n]];
    _cagesOf = List.generate(count, (_) => <int>[]);
    _arrowsOf = List.generate(count, (_) => <int>[]);
    _cageCells = [
      for (final cage in rules.cages)
        [for (final (r, c) in cage.cells) r * n + c],
    ];
    for (var k = 0; k < _cageCells.length; k++) {
      for (final i in _cageCells[k]) {
        _cagesOf[i].add(k);
      }
    }
    _arrowShaft = [
      for (final a in rules.arrows) [for (final (r, c) in a.shaft) r * n + c],
    ];
    _arrowCircle = [
      for (final a in rules.arrows) a.circle.$1 * n + a.circle.$2,
    ];
    for (var k = 0; k < rules.arrows.length; k++) {
      _arrowsOf[_arrowCircle[k]].add(k);
      for (final i in _arrowShaft[k]) {
        _arrowsOf[i].add(k);
      }
    }
  }

  bool _lastExhausted = false;
  bool get lastSearchExhausted => _lastExhausted;

  /// Counts answers from [grid], up to [limit].
  int count(List<List<int>> grid, {int limit = 2, int maxSteps = 400000}) {
    var found = 0;
    _search(grid, maxSteps: maxSteps, onAnswer: (_) => ++found >= limit);
    return found;
  }

  /// Fills [grid] to an answer, trying digits in [random] order.
  List<List<int>>? fill(
    List<List<int>> grid,
    Random random, {
    int maxSteps = 400000,
  }) {
    List<List<int>>? answer;
    _search(
      grid,
      random: random,
      maxSteps: maxSteps,
      onAnswer: (g) {
        answer = g;
        return true;
      },
    );
    return answer;
  }

  void _search(
    List<List<int>> grid, {
    required bool Function(List<List<int>>) onAnswer,
    Random? random,
    required int maxSteps,
  }) {
    final count = n * n;
    final values = [for (var i = 0; i < count; i++) grid[i ~/ n][i % n]];
    final rowM = List.filled(n, 0),
        colM = List.filled(n, 0),
        regM = List.filled(n, 0);
    for (var i = 0; i < count; i++) {
      final v = values[i];
      if (v == 0) continue;
      final b = 1 << v;
      rowM[_row[i]] |= b;
      colM[_col[i]] |= b;
      regM[_reg[i]] |= b;
    }
    final full = ((1 << (n + 1)) - 1) & ~1;
    var steps = 0;
    var stop = false;
    _lastExhausted = false;

    bool cageOk(int k) {
      final cells = _cageCells[k];
      var sum = 0, open = 0, used = 0;
      for (final i in cells) {
        final v = values[i];
        if (v == 0) {
          open++;
        } else {
          if (used & (1 << v) != 0) return false;
          used |= 1 << v;
          sum += v;
        }
      }
      final target = rules.cages[k].sum;
      if (open == 0) return sum == target;
      // Least and most the open squares could add, with distinct unused
      // digits.
      var lo = 0, hi = 0, taken = 0;
      for (var d = 1; d <= n && taken < open; d++) {
        if (used & (1 << d) == 0) {
          lo += d;
          taken++;
        }
      }
      taken = 0;
      for (var d = n; d >= 1 && taken < open; d--) {
        if (used & (1 << d) == 0) {
          hi += d;
          taken++;
        }
      }
      return sum + lo <= target && sum + hi >= target;
    }

    bool arrowOk(int k) {
      final circle = values[_arrowCircle[k]];
      var sum = 0, open = 0;
      for (final i in _arrowShaft[k]) {
        final v = values[i];
        if (v == 0) {
          open++;
        } else {
          sum += v;
        }
      }
      final lo = sum + open; // every open square at least 1
      final hi = sum + open * n;
      if (circle == 0) return lo <= n;
      return lo <= circle && hi >= circle;
    }

    bool go() {
      if (stop) return true;
      if (++steps > maxSteps) {
        stop = true;
        _lastExhausted = true;
        return true;
      }
      var best = -1, bestMask = 0, bestCount = 99;
      for (var i = 0; i < count; i++) {
        if (values[i] != 0) continue;
        final mask = full & ~(rowM[_row[i]] | colM[_col[i]] | regM[_reg[i]]);
        var bits = 0;
        for (var m = mask; m != 0; m &= m - 1) {
          bits++;
        }
        if (bits < bestCount) {
          best = i;
          bestMask = mask;
          bestCount = bits;
          if (bits <= 1) break;
        }
      }
      if (best < 0) {
        return onAnswer([
          for (var r = 0; r < n; r++)
            [for (var c = 0; c < n; c++) values[r * n + c]],
        ]);
      }
      if (bestCount == 0) return false;
      final digits = [
        for (var d = 1; d <= n; d++)
          if (bestMask & (1 << d) != 0) d,
      ];
      if (random != null) digits.shuffle(random);
      for (final d in digits) {
        values[best] = d;
        final b = 1 << d;
        if (_cagesOf[best].every(cageOk) && _arrowsOf[best].every(arrowOk)) {
          rowM[_row[best]] |= b;
          colM[_col[best]] |= b;
          regM[_reg[best]] |= b;
          final done = go();
          rowM[_row[best]] &= ~b;
          colM[_col[best]] &= ~b;
          regM[_reg[best]] &= ~b;
          if (done) {
            values[best] = 0;
            return true;
          }
        }
        values[best] = 0;
      }
      return false;
    }

    go();
  }
}

// ── Making puzzles ───────────────────────────────────────────────────────

/// Irregular regions for a grid of side [n]: the usual boxes, with
/// squares traded across borders many times, keeping every region
/// connected and of size n.
List<List<int>> jigsawRegions(int n, Random random, {int swaps = 400}) {
  final regions = [for (final row in VariantRules.boxes(n)) List.of(row)];
  bool connected(int g) {
    final cells = [
      for (var r = 0; r < n; r++)
        for (var c = 0; c < n; c++)
          if (regions[r][c] == g) (r, c),
    ];
    final seen = {cells.first};
    final stack = [cells.first];
    while (stack.isNotEmpty) {
      final (r, c) = stack.removeLast();
      for (final (dr, dc) in const [(1, 0), (-1, 0), (0, 1), (0, -1)]) {
        final nr = r + dr, nc = c + dc;
        if (nr < 0 || nc < 0 || nr >= n || nc >= n) continue;
        if (regions[nr][nc] == g && seen.add((nr, nc))) stack.add((nr, nc));
      }
    }
    return seen.length == cells.length;
  }

  for (var s = 0; s < swaps; s++) {
    // A square on a border, and a square of the other region touching
    // this one's region elsewhere.
    final r1 = random.nextInt(n), c1 = random.nextInt(n);
    final (dr, dc) = const [
      (1, 0),
      (-1, 0),
      (0, 1),
      (0, -1),
    ][random.nextInt(4)];
    final r2 = r1 + dr, c2 = c1 + dc;
    if (r2 < 0 || c2 < 0 || r2 >= n || c2 >= n) continue;
    final a = regions[r1][c1], b = regions[r2][c2];
    if (a == b) continue;
    // Find a square of b, touching a, to give back — keeps sizes equal.
    final giveBack = <(int, int)>[
      for (var r = 0; r < n; r++)
        for (var c = 0; c < n; c++)
          if (regions[r][c] == b &&
              (r, c) != (r2, c2) &&
              const [(1, 0), (-1, 0), (0, 1), (0, -1)].any((d) {
                final nr = r + d.$1, nc = c + d.$2;
                return nr >= 0 &&
                    nc >= 0 &&
                    nr < n &&
                    nc < n &&
                    regions[nr][nc] == a &&
                    (nr, nc) != (r1, c1);
              }))
            (r, c),
    ];
    if (giveBack.isEmpty) continue;
    final (r3, c3) = giveBack[random.nextInt(giveBack.length)];
    regions[r1][c1] = b;
    regions[r3][c3] = a;
    if (!connected(a) || !connected(b)) {
      regions[r1][c1] = a;
      regions[r3][c3] = b;
    }
  }
  return regions;
}

/// Cages over [solution]: random connected groups of 2–[maxSize] squares
/// with no digit twice, covering the grid.
List<Cage> makeCages(
  List<List<int>> solution,
  Random random, {
  int maxSize = 4,
}) {
  final n = solution.length;
  final owner = List.generate(n, (_) => List.filled(n, -1));
  final cages = <Cage>[];
  final order = [
    for (var r = 0; r < n; r++)
      for (var c = 0; c < n; c++) (r, c),
  ]..shuffle(random);
  for (final start in order) {
    if (owner[start.$1][start.$2] >= 0) continue;
    final cells = [start];
    final digits = {solution[start.$1][start.$2]};
    owner[start.$1][start.$2] = cages.length;
    // Two squares at least: a cage of one is only a given in disguise.
    // It stays one square only when nothing next to it can join.
    final size = 2 + random.nextInt(maxSize - 1);
    while (cells.length < size) {
      final options = <(int, int)>[
        for (final (r, c) in cells)
          for (final (dr, dc) in const [(1, 0), (-1, 0), (0, 1), (0, -1)])
            if (r + dr >= 0 &&
                c + dc >= 0 &&
                r + dr < n &&
                c + dc < n &&
                owner[r + dr][c + dc] < 0 &&
                !digits.contains(solution[r + dr][c + dc]))
              (r + dr, c + dc),
      ];
      if (options.isEmpty) break;
      final next = options[random.nextInt(options.length)];
      cells.add(next);
      digits.add(solution[next.$1][next.$2]);
      owner[next.$1][next.$2] = cages.length;
    }
    cages.add(Cage(cells, cells.fold(0, (a, s) => a + solution[s.$1][s.$2])));
  }
  // A square left on its own once its neighbours were taken joins a
  // neighbouring cage that lacks its digit. Measured, about one cage in
  // five was otherwise a single square.
  final merged = [for (final cage in cages) List.of(cage.cells)];
  for (var k = 0; k < merged.length; k++) {
    if (merged[k].length != 1) continue;
    final (r, c) = merged[k].single;
    final digit = solution[r][c];
    for (final (dr, dc) in const [(1, 0), (-1, 0), (0, 1), (0, -1)]) {
      final nr = r + dr, nc = c + dc;
      if (nr < 0 || nc < 0 || nr >= n || nc >= n) continue;
      final other = owner[nr][nc];
      if (other == k || merged[other].isEmpty) continue;
      if (merged[other].any((s) => solution[s.$1][s.$2] == digit)) continue;
      merged[other].add((r, c));
      owner[r][c] = other;
      merged[k] = [];
      break;
    }
  }
  return [
    for (final cells in merged)
      if (cells.isNotEmpty)
        Cage(cells, cells.fold(0, (a, s) => a + solution[s.$1][s.$2])),
  ];
}

/// Arrows over [solution]: a circle, and a shaft of 1–3 squares running
/// on from it (sideways or diagonally) whose digits add up to the circle.
/// No square is used twice.
List<Arrow> makeArrows(
  List<List<int>> solution,
  Random random, {
  int count = 8,
}) {
  final n = solution.length;
  final used = <(int, int)>{};
  final arrows = <Arrow>[];
  for (var tries = 0; tries < 400 && arrows.length < count; tries++) {
    final circle = (random.nextInt(n), random.nextInt(n));
    if (used.contains(circle)) continue;
    final target = solution[circle.$1][circle.$2];
    final shaft = <(int, int)>[];
    var sum = 0;
    var at = circle;
    for (var step = 0; step < 3 && sum < target; step++) {
      final options = <(int, int)>[
        for (var dr = -1; dr <= 1; dr++)
          for (var dc = -1; dc <= 1; dc++)
            if ((dr != 0 || dc != 0) &&
                at.$1 + dr >= 0 &&
                at.$2 + dc >= 0 &&
                at.$1 + dr < n &&
                at.$2 + dc < n &&
                !used.contains((at.$1 + dr, at.$2 + dc)) &&
                (at.$1 + dr, at.$2 + dc) != circle &&
                !shaft.contains((at.$1 + dr, at.$2 + dc)) &&
                sum + solution[at.$1 + dr][at.$2 + dc] <= target)
              (at.$1 + dr, at.$2 + dc),
      ];
      if (options.isEmpty) break;
      at = options[random.nextInt(options.length)];
      shaft.add(at);
      sum += solution[at.$1][at.$2];
    }
    if (shaft.isEmpty || sum != target) continue;
    used
      ..add(circle)
      ..addAll(shaft);
    arrows.add(Arrow(circle, shaft));
  }
  return arrows;
}

/// Removes givens from a full [solution] one at a time, in random order,
/// keeping each removal only while [rules] still have one answer, and
/// stopping once [keep] givens remain.
List<List<int>> digGivens(
  VariantRules rules,
  List<List<int>> solution,
  Random random, {
  int keep = 0,
}) {
  final n = rules.n;
  final solver = VariantSolver(rules);
  final givens = [for (final row in solution) List.of(row)];
  final order = [
    for (var r = 0; r < n; r++)
      for (var c = 0; c < n; c++) (r, c),
  ]..shuffle(random);
  var left = n * n;
  for (final (r, c) in order) {
    if (left <= keep) break;
    final v = givens[r][c];
    givens[r][c] = 0;
    final answers = solver.count(givens, limit: 2);
    if (answers != 1 || solver.lastSearchExhausted) {
      givens[r][c] = v;
    } else {
      left--;
    }
  }
  return givens;
}

// ── Playing ──────────────────────────────────────────────────────────────

/// A puzzle being played: the player's digits over the givens.
class VariantGame {
  VariantPuzzle _puzzle;
  late List<List<int>> _board;
  int _moves = 0;
  final Random _random;

  VariantGame(this._puzzle, {Random? random}) : _random = random ?? Random() {
    restart();
  }

  VariantPuzzle get puzzle => _puzzle;
  VariantRules get rules => _puzzle.rules;
  int get n => _puzzle.n;
  int get moves => _moves;

  int valueAt(int r, int c) => _board[r][c];
  bool isGiven(int r, int c) => _puzzle.givens[r][c] != 0;

  List<List<int>> get board => [for (final row in _board) List.of(row)];

  Set<(int, int)> get conflicts => conflictsIn(rules, _board);

  /// Judged by the rules, not by comparison with the stored answer.
  bool get isSolved => isComplete(rules, _board);

  int get emptyCount =>
      _board.fold(0, (a, row) => a + row.where((v) => v == 0).length);

  /// Writes a digit (0 clears) into a square that is not a given.
  bool setValue(int r, int c, int value) {
    if (isSolved || isGiven(r, c) || value < 0 || value > n) return false;
    if (_board[r][c] == value) return false;
    _board[r][c] = value;
    _moves++;
    return true;
  }

  void restart() {
    _board = [for (final row in _puzzle.givens) List.of(row)];
    _moves = 0;
  }

  void load(VariantPuzzle puzzle) {
    _puzzle = puzzle;
    restart();
  }

  /// Fills one square with its answer: a wrong one first, else an empty
  /// one. Returns the square.
  (int, int)? hint() {
    if (isSolved) return null;
    final wrong = <(int, int)>[];
    final empty = <(int, int)>[];
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        final v = _board[r][c];
        if (v == 0) {
          empty.add((r, c));
        } else if (v != _puzzle.solution[r][c]) {
          wrong.add((r, c));
        }
      }
    }
    final pool = wrong.isNotEmpty ? wrong : empty;
    if (pool.isEmpty) return null;
    final (r, c) = pool[_random.nextInt(pool.length)];
    _board[r][c] = _puzzle.solution[r][c];
    _moves++;
    return (r, c);
  }
}

// ── Dealing a whole puzzle ───────────────────────────────────────────────

/// Which variant to deal.
enum VariantKind { jigsaw, killer, arrow }

/// How large a puzzle, and how many givens to leave.
enum VariantDifficulty {
  easy(n: 6, label: 'Easy'),
  medium(n: 9, label: 'Medium'),
  hard(n: 9, label: 'Hard');

  final int n;
  final String label;

  const VariantDifficulty({required this.n, required this.label});

  String get summary => '$n×$n';
}

/// Givens a [kind] puzzle keeps at [difficulty]: hard and easy dig as far
/// as one answer allows; medium stops early, leaving more to start from.
int givensToKeep(VariantKind kind, VariantDifficulty difficulty) =>
    switch ((kind, difficulty)) {
      (_, VariantDifficulty.easy) => 0,
      (_, VariantDifficulty.hard) => 0,
      (VariantKind.killer, VariantDifficulty.medium) => 12,
      (_, VariantDifficulty.medium) => 30,
    };

/// Deals a [kind] puzzle at [difficulty] from [seed]: a random answer,
/// then the variant's regions, cages or arrows read from it, then givens
/// removed while there is still exactly one answer.
///
/// Measured on a desktop, a 9×9 takes up to 2.3s — long enough to freeze
/// a phone's screen — so the screen runs this off the main isolate.
VariantPuzzle makeVariant(
  VariantKind kind,
  VariantDifficulty difficulty,
  int seed,
) {
  final random = Random(seed);
  final n = difficulty.n;
  final empty = List.generate(n, (_) => List.filled(n, 0));
  while (true) {
    final regions = kind == VariantKind.jigsaw
        ? jigsawRegions(n, random)
        : VariantRules.boxes(n);
    // Some irregular layouts have no answer, or none found quickly: try
    // another. Measured, about one 9×9 layout in six.
    final solution = VariantSolver(
      VariantRules(n: n, regions: regions),
    ).fill(empty, random, maxSteps: 200000);
    if (solution == null) continue;
    final rules = VariantRules(
      n: n,
      regions: regions,
      cages: kind == VariantKind.killer
          ? makeCages(solution, random)
          : const [],
      arrows: kind == VariantKind.arrow
          ? makeArrows(solution, random, count: n == 6 ? 5 : 9)
          : const [],
    );
    final givens = digGivens(
      rules,
      solution,
      random,
      keep: givensToKeep(kind, difficulty),
    );
    return VariantPuzzle(rules, givens, solution);
  }
}
