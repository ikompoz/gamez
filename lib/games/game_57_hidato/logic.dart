/// Pure Hidato logic — no Flutter dependencies.
///
/// Fill a grid with the consecutive numbers 1..N so that every number
/// touches the next, diagonals included. Some numbers are given; the rest
/// are deduced.
///
/// Two things were wrong with the version this replaces. Its path was a
/// greedy random walk that stopped wherever it got stuck: measured over
/// 200 attempts on a 6×6, **not one covered the grid** — the median path
/// reached 21 of 36 cells, leaving 15 dead holes, and the worst left 31.
/// And it revealed a flat 40% of the path with no uniqueness check, so
/// **33 of 40 puzzles had more than one answer** while the win check
/// compared the board to the stored path and refused any other.
library;

import 'dart:math';

/// An empty cell the player may fill in.
const int kEmpty = 0;

/// A cell outside the puzzle.
const int kBlocked = -1;

/// A position on the grid.
class Cell {
  final int row;
  final int col;

  const Cell(this.row, this.col);

  /// Whether this cell touches [other] under [movement].
  bool touchesUnder(Cell other, Movement movement) {
    if (this == other) return false;
    final dRow = other.row - row;
    final dCol = other.col - col;
    return movement.steps.contains((dRow, dCol));
  }

  /// Whether this cell touches [other], diagonals included.
  ///
  /// Shorthand for [Movement.king].
  bool touches(Cell other) => touchesUnder(other, Movement.king);

  @override
  bool operator ==(Object other) =>
      other is Cell && other.row == row && other.col == col;

  @override
  int get hashCode => Object.hash(row, col);

  @override
  String toString() => '($row, $col)';
}

/// Which cells count as touching.
///
/// Hidato counts diagonals; Numbrix (game 58) is the same puzzle with
/// diagonals disallowed, and reuses this engine rather than carrying a
/// second copy of the rules.
enum Movement {
  /// All eight neighbours, as Hidato.
  king(steps: [
    (-1, -1), (-1, 0), (-1, 1),
    (0, -1), (0, 1),
    (1, -1), (1, 0), (1, 1),
  ]),

  /// The four orthogonal neighbours, as Numbrix.
  rook(steps: [
    (-1, 0),
    (0, -1), (0, 1),
    (1, 0),
  ]);

  /// The offsets a step may take.
  final List<(int, int)> steps;

  const Movement({required this.steps});

  String get label =>
      this == Movement.king ? 'diagonals allowed' : 'no diagonals';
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

/// A Hidato puzzle and the numbers the player has entered.
class HidatoGame {
  /// Which cells count as touching in this puzzle.
  final Movement movement;

  /// The directions a step may take, from [movement].
  List<(int, int)> get steps => movement.steps;

  final Random _random;

  Difficulty _difficulty;

  late int _size;
  late List<List<int>> _board;
  late List<List<int>> _solution;
  late List<List<bool>> _fixed;

  int _moves = 0;

  HidatoGame({
    Difficulty difficulty = Difficulty.medium,
    this.movement = Movement.king,
    Random? random,
  })  : _difficulty = difficulty,
        _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from a numbered solution and a mask. For tests.
  ///
  /// `solution[r][c]` of [kBlocked] marks a cell outside the puzzle.
  factory HidatoGame.fromSolution(
    List<List<int>> solution, {
    List<List<bool>>? given,
    Movement movement = Movement.king,
  }) {
    final size = solution.length;
    final game = HidatoGame(random: Random(0), movement: movement);
    game._size = size;
    game._solution = [for (final row in solution) List.of(row)];
    game._fixed = given == null
        ? List.generate(size, (_) => List.filled(size, false))
        : [for (final row in given) List.of(row)];
    game._syncBoard();
    game._moves = 0;
    return game;
  }

  // ── Reading the board ──────────────────────────────────────────────────

  Difficulty get difficulty => _difficulty;

  int get size => _size;

  int get moves => _moves;

  /// The highest number in the puzzle.
  int get highest {
    var top = 0;
    for (final row in _solution) {
      for (final value in row) {
        if (value > top) top = value;
      }
    }
    return top;
  }

  int valueAt(int row, int col) => _board[row][col];

  bool isFixed(int row, int col) => _fixed[row][col];

  /// Whether a cell is outside the puzzle.
  bool isBlocked(int row, int col) => _solution[row][col] == kBlocked;

  int solutionAt(int row, int col) => _solution[row][col];

  /// Cells inside the puzzle that are still empty.
  int get emptyCount {
    var total = 0;
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (isBlocked(r, c)) continue;
        if (_board[r][c] == kEmpty) total++;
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

  /// Cells inside the puzzle.
  int get playableCount {
    var total = 0;
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (!isBlocked(r, c)) total++;
      }
    }
    return total;
  }

  /// Where a number currently sits, or null.
  Cell? cellOf(int value) {
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (_board[r][c] == value) return Cell(r, c);
      }
    }
    return null;
  }

  // ── Mistakes ───────────────────────────────────────────────────────────

  /// Cells holding a number that appears more than once.
  Set<(int, int)> get duplicates {
    final seen = <int, List<(int, int)>>{};
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        final value = _board[r][c];
        if (value <= 0) continue;
        seen.putIfAbsent(value, () => []).add((r, c));
      }
    }
    return {
      for (final places in seen.values)
        if (places.length > 1) ...places,
    };
  }

  /// Numbers whose successor is placed but not touching.
  ///
  /// A number whose successor is not placed yet is unanswered, not wrong.
  Set<int> get brokenLinks {
    final broken = <int>{};
    for (var value = 1; value < highest; value++) {
      final here = cellOf(value);
      final next = cellOf(value + 1);
      if (here == null || next == null) continue;
      if (!here.touchesUnder(next, movement)) broken.add(value);
    }
    return broken;
  }

  /// Whether every cell is filled, each number once, and the chain unbroken.
  ///
  /// Judged by the rules rather than against the stored path. The version
  /// this replaces compared the two, and 33 of 40 of its puzzles had more
  /// than one answer — so a correct chain was often refused.
  bool get isSolved {
    if (emptyCount > 0) return false;
    if (duplicates.isNotEmpty) return false;
    if (brokenLinks.isNotEmpty) return false;

    // Every number from 1 to the highest must be on the board exactly
    // once, which the duplicate and empty checks together imply only when
    // the value range is right.
    for (var value = 1; value <= highest; value++) {
      if (cellOf(value) == null) return false;
    }
    return true;
  }

  // ── Playing ────────────────────────────────────────────────────────────

  /// Sets a cell's number. [kEmpty] clears it. Returns false when refused.
  bool setValue(int row, int col, int value) {
    if (isBlocked(row, col)) return false;
    if (_fixed[row][col]) return false;
    if (value != kEmpty && (value < 1 || value > highest)) return false;
    if (_board[row][col] == value) return false;
    _board[row][col] = value;
    _moves++;
    return true;
  }

  /// Sets a number, or clears the cell when it already holds that number.
  bool toggleValue(int row, int col, int value) {
    if (isBlocked(row, col) || _fixed[row][col]) return false;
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
        if (isBlocked(r, c)) continue;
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

  /// Counts chains satisfying the clues, up to [limit].
  ///
  /// The search walks the chain in order from 1, which is what makes it
  /// cheap: each step has at most eight candidates, and a given number
  /// pins the step outright.
  ///
  /// [maxSteps] caps the work. Without it a 7×7 puzzle took **5.8
  /// seconds** to generate, since every clue removal pays for a full
  /// search. Running out sets [lastSearchExhausted], and the generator
  /// treats that as "do not remove this clue" rather than as a count it
  /// can trust.
  int countSolutions({int limit = 2, int maxSteps = 120000}) {
    final working = [
      for (var r = 0; r < _size; r++)
        [
          for (var c = 0; c < _size; c++)
            isBlocked(r, c)
                ? kBlocked
                : _fixed[r][c]
                    ? _solution[r][c]
                    : kEmpty,
        ],
    ];

    final fixedAt = <int, Cell>{};
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (_fixed[r][c]) fixedAt[_solution[r][c]] = Cell(r, c);
      }
    }

    final top = highest;
    var found = 0;
    var explored = 0;
    var ranOut = false;

    void walk(int value, Cell from) {
      if (found >= limit || ranOut) return;
      // Named `explored` rather than `steps`: the class already has a
      // static `steps` list of directions, and shadowing it made the
      // direction loop below iterate an int.
      if (++explored > maxSteps) {
        ranOut = true;
        return;
      }
      if (value > top) {
        found++;
        return;
      }

      final pinned = fixedAt[value];
      if (pinned != null) {
        if (!from.touchesUnder(pinned, movement)) return;
        walk(value + 1, pinned);
        return;
      }

      for (final (dRow, dCol) in steps) {
        final row = from.row + dRow;
        final col = from.col + dCol;
        if (row < 0 || row >= _size || col < 0 || col >= _size) continue;
        if (working[row][col] != kEmpty) continue;

        working[row][col] = value;
        walk(value + 1, Cell(row, col));
        working[row][col] = kEmpty;
        if (found >= limit) return;
      }
    }

    final start = fixedAt[1];
    if (start == null) return 0;
    walk(2, start);
    _lastSearchExhausted = ranOut;
    return found;
  }

  /// Set when the most recent search hit its step cap.
  bool _lastSearchExhausted = false;

  /// Whether the last search gave up before finishing.
  bool get lastSearchExhausted => _lastSearchExhausted;

  /// Whether exactly one chain satisfies the clues.
  ///
  /// A search that ran out of budget reports false, so an unverified
  /// removal is treated as not good enough rather than assumed safe.
  bool get hasUniqueSolution {
    final count = countSolutions(limit: 2);
    return !_lastSearchExhausted && count == 1;
  }

  // ── Generating ─────────────────────────────────────────────────────────

  /// Deals a fresh puzzle at the current difficulty.
  void newGame() {
    final n = _difficulty.size;
    _size = n;

    final path = _hamiltonianPath(n);
    _solution = List.generate(n, (_) => List.filled(n, kBlocked));
    for (var i = 0; i < path.length; i++) {
      _solution[path[i].row][path[i].col] = i + 1;
    }

    // Numbers are taken away one at a time while the chain stays unique.
    // Revealing a flat 40% and checking nothing — what the shipped version
    // did — left 33 of 40 puzzles with several answers.
    _fixed = List.generate(n, (_) => List.filled(n, true));
    _syncBoard();

    final order = List.of(path)..shuffle(_random);
    for (final cell in order) {
      // The first and last numbers always stay: they are the ends of the
      // chain, and without the 1 there is nowhere to start.
      final value = _solution[cell.row][cell.col];
      if (value == 1 || value == path.length) continue;

      _fixed[cell.row][cell.col] = false;
      _syncBoard();
      if (!hasUniqueSolution) {
        _fixed[cell.row][cell.col] = true;
        _syncBoard();
      }
    }

    _syncBoard();
    _moves = 0;
  }

  void setDifficulty(Difficulty value) {
    _difficulty = value;
    newGame();
  }

  void _syncBoard() {
    _board = [
      for (var r = 0; r < _size; r++)
        [
          for (var c = 0; c < _size; c++)
            isBlocked(r, c)
                ? kBlocked
                : _fixed[r][c]
                    ? _solution[r][c]
                    : kEmpty,
        ],
    ];
  }

  /// A path visiting every cell of an n×n grid exactly once.
  ///
  /// Backtracks rather than giving up where a greedy walk would, and
  /// prefers the most constrained next cell — the move with the fewest
  /// onward options, which is what keeps the search from stranding a
  /// corner. A plain greedy walk covered the grid **zero times in 200
  /// attempts**, reaching a median of 21 of 36 cells.
  List<Cell> _hamiltonianPath(int n) {
    final total = n * n;
    final visited = List.generate(n, (_) => List.filled(n, false));
    final path = <Cell>[];

    int onwardOptions(Cell from) {
      var count = 0;
      for (final (dRow, dCol) in steps) {
        final row = from.row + dRow;
        final col = from.col + dCol;
        if (row < 0 || row >= n || col < 0 || col >= n) continue;
        if (visited[row][col]) continue;
        count++;
      }
      return count;
    }

    bool extend() {
      if (path.length == total) return true;

      final from = path.last;
      final candidates = <Cell>[];
      for (final (dRow, dCol) in steps) {
        final row = from.row + dRow;
        final col = from.col + dCol;
        if (row < 0 || row >= n || col < 0 || col >= n) continue;
        if (visited[row][col]) continue;
        candidates.add(Cell(row, col));
      }
      candidates.shuffle(_random);

      // Warnsdorff's rule: take the cell with the fewest ways out, so the
      // tight corners are used while they are still reachable.
      candidates.sort((a, b) {
        visited[a.row][a.col] = true;
        final aCount = onwardOptions(a);
        visited[a.row][a.col] = false;
        visited[b.row][b.col] = true;
        final bCount = onwardOptions(b);
        visited[b.row][b.col] = false;
        return aCount.compareTo(bCount);
      });

      for (final next in candidates) {
        visited[next.row][next.col] = true;
        path.add(next);
        if (extend()) return true;
        path.removeLast();
        visited[next.row][next.col] = false;
      }
      return false;
    }

    // Only start where a tour can exist. A rook path alternates cell
    // colours like a chessboard, so on an odd grid it must begin and end
    // on the majority colour — on a 5×5, 12 of the 25 starts are provably
    // impossible, and the exhaustive search explores the whole space
    // before giving up on each one. Measured, that made generation hang.
    final starts = <Cell>[
      for (var r = 0; r < n; r++)
        for (var c = 0; c < n; c++)
          if (_canStartTour(r, c, n)) Cell(r, c),
    ]..shuffle(_random);

    for (final start in starts) {
      path.clear();
      for (final row in visited) {
        row.fillRange(0, row.length, false);
      }
      visited[start.row][start.col] = true;
      path.add(start);
      if (extend()) return List.of(path);
    }

    // Unreachable: a king can tour any grid of at least 2×2, and the
    // backtracking search is exhaustive from each start. Handing out a
    // partial path would reproduce the very defect this replaces.
    throw StateError('no king tour of a $n×$n grid could be built');
  }

  /// Whether a tour of an n×n grid could begin at this cell.
  ///
  /// Only constrains rook movement, and only on an odd grid: the path
  /// alternates colours, so with one colour in the majority both ends
  /// must sit on it. King movement has no such parity.
  bool _canStartTour(int row, int col, int n) {
    if (movement != Movement.rook) return true;
    if (n.isEven) return true;
    // (0, 0) is the majority colour on an odd grid.
    return (row + col).isEven;
  }

  /// Whether the stored path really is an unbroken chain covering the grid.
  ///
  /// A property of the puzzle rather than of play, used by tests. This is
  /// the invariant the shipped generator broke every time.
  bool get solutionIsValid {
    final top = highest;
    if (top != playableCount) return false;

    Cell? find(int value) {
      for (var r = 0; r < _size; r++) {
        for (var c = 0; c < _size; c++) {
          if (_solution[r][c] == value) return Cell(r, c);
        }
      }
      return null;
    }

    var previous = find(1);
    if (previous == null) return false;
    for (var value = 2; value <= top; value++) {
      final next = find(value);
      if (next == null) return false;
      if (!previous!.touchesUnder(next, movement)) return false;
      previous = next;
    }
    return true;
  }
}
