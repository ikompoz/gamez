/// Pure Futoshiki logic — no Flutter dependencies.
///
/// Fill an N×N grid with 1..N so no value repeats in a row or column, and
/// every inequality sign between two neighbouring cells holds.
///
/// The constraints the version this replaces generated were consistent —
/// they were read off the solution — but there were far too few of them:
/// 15-17% of the possible inequalities, which leaves the grid wide open.
/// Measured over 80 puzzles, **44 were ambiguous**, some with five or more
/// answers, and its win check compared the board to the stored grid rather
/// than to the rules. In **every one** of those 44 a player could solve the
/// puzzle correctly and be told they were wrong.
library;

import 'dart:math';

/// An empty cell.
const int kEmpty = 0;

/// A cell on the grid.
class Cell {
  final int row;
  final int col;

  const Cell(this.row, this.col);

  @override
  bool operator ==(Object other) =>
      other is Cell && other.row == row && other.col == col;

  @override
  int get hashCode => Object.hash(row, col);

  @override
  String toString() => '($row, $col)';
}

/// An inequality between two neighbouring cells: [smaller] < [larger].
class Inequality {
  /// The cell that must hold the smaller value.
  final Cell smaller;

  /// The cell that must hold the larger value.
  final Cell larger;

  const Inequality({required this.smaller, required this.larger});

  /// Whether the two cells sit side by side rather than one above the other.
  bool get isHorizontal => smaller.row == larger.row;

  /// Whether these are the two cells this sign sits between, either way
  /// round.
  bool joins(Cell a, Cell b) =>
      (smaller == a && larger == b) || (smaller == b && larger == a);

  /// How the sign reads between the cell at [from] and its neighbour.
  ///
  /// `<` when the first cell is the smaller one, `>` when it is the larger.
  String signFrom(Cell from) => smaller == from ? '<' : '>';

  /// Whether this inequality holds in [grid], treating empties as unknown.
  bool holdsIn(List<List<int>> grid) {
    final low = grid[smaller.row][smaller.col];
    final high = grid[larger.row][larger.col];
    if (low == kEmpty || high == kEmpty) return true;
    return low < high;
  }

  @override
  bool operator ==(Object other) =>
      other is Inequality &&
      other.smaller == smaller &&
      other.larger == larger;

  @override
  int get hashCode => Object.hash(smaller, larger);

  @override
  String toString() => '$smaller < $larger';
}

/// How large a puzzle to generate.
enum Difficulty {
  easy(size: 4),
  medium(size: 5),
  hard(size: 6);

  /// Grid width and height, and the largest value.
  final int size;

  const Difficulty({required this.size});

  String get label => switch (this) {
        Difficulty.easy => 'Easy',
        Difficulty.medium => 'Medium',
        Difficulty.hard => 'Hard',
      };

  String get summary => '$size×$size';
}

/// A Futoshiki puzzle and the values the player has entered.
class FutoshikiGame {
  final Random _random;

  Difficulty _difficulty;

  late int _size;
  late List<List<int>> _board;
  late List<List<bool>> _fixed;
  late List<List<int>> _solution;
  late List<Inequality> _inequalities;

  int _moves = 0;

  FutoshikiGame({
    Difficulty difficulty = Difficulty.easy,
    Random? random,
  })  : _difficulty = difficulty,
        _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from a solution, signs and a mask. For tests.
  factory FutoshikiGame.fromSolution(
    List<List<int>> solution, {
    List<Inequality> inequalities = const [],
    List<List<bool>>? given,
  }) {
    final size = solution.length;
    final game = FutoshikiGame(random: Random(0));
    game._size = size;
    game._solution = [for (final row in solution) List.of(row)];
    game._inequalities = List.of(inequalities);
    game._fixed = given == null
        ? List.generate(size, (_) => List.filled(size, false))
        : [for (final row in given) List.of(row)];
    game._board = [
      for (var r = 0; r < size; r++)
        [
          for (var c = 0; c < size; c++)
            game._fixed[r][c] ? solution[r][c] : kEmpty,
        ],
    ];
    game._moves = 0;
    return game;
  }

  // ── Reading the board ──────────────────────────────────────────────────

  Difficulty get difficulty => _difficulty;

  int get size => _size;

  int get moves => _moves;

  int valueAt(int row, int col) => _board[row][col];

  bool isFixed(int row, int col) => _fixed[row][col];

  int solutionAt(int row, int col) => _solution[row][col];

  List<Inequality> get inequalities => List.unmodifiable(_inequalities);

  /// The sign between two neighbouring cells, or null when there is none.
  Inequality? signBetween(Cell a, Cell b) {
    for (final sign in _inequalities) {
      if (sign.joins(a, b)) return sign;
    }
    return null;
  }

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

  /// Cells given as clues.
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

  /// Cells holding a value that repeats in its row or column.
  Set<(int, int)> get duplicates {
    final repeated = <(int, int)>{};

    for (var r = 0; r < _size; r++) {
      final seen = <int, List<int>>{};
      for (var c = 0; c < _size; c++) {
        if (_board[r][c] == kEmpty) continue;
        seen.putIfAbsent(_board[r][c], () => []).add(c);
      }
      for (final columns in seen.values) {
        if (columns.length < 2) continue;
        for (final c in columns) {
          repeated.add((r, c));
        }
      }
    }

    for (var c = 0; c < _size; c++) {
      final seen = <int, List<int>>{};
      for (var r = 0; r < _size; r++) {
        if (_board[r][c] == kEmpty) continue;
        seen.putIfAbsent(_board[r][c], () => []).add(r);
      }
      for (final rows in seen.values) {
        if (rows.length < 2) continue;
        for (final r in rows) {
          repeated.add((r, c));
        }
      }
    }

    return repeated;
  }

  /// Signs the board currently contradicts.
  ///
  /// A sign with an empty cell on either side is unanswered, not broken.
  List<Inequality> get brokenInequalities => [
        for (final sign in _inequalities)
          if (!sign.holdsIn(_board)) sign,
      ];

  /// Whether the grid is full, has no repeats, and every sign holds.
  ///
  /// Judged by the rules rather than against the stored grid. The version
  /// this replaces compared the two, and measured over 80 puzzles, 44 were
  /// ambiguous — in every one of them a correct answer was refused.
  bool get isSolved {
    if (emptyCount > 0) return false;
    if (duplicates.isNotEmpty) return false;
    return brokenInequalities.isEmpty;
  }

  // ── Playing ────────────────────────────────────────────────────────────

  /// Sets a cell's value. [kEmpty] clears it. Returns false for a clue.
  bool setValue(int row, int col, int value) {
    if (_fixed[row][col]) return false;
    if (value != kEmpty && (value < 1 || value > _size)) return false;
    if (_board[row][col] == value) return false;
    _board[row][col] = value;
    _moves++;
    return true;
  }

  /// Sets a value, or clears the cell when it already holds that value.
  bool toggleValue(int row, int col, int value) {
    if (_fixed[row][col]) return false;
    return setValue(row, col, _board[row][col] == value ? kEmpty : value);
  }

  /// Clears every cell the player filled in.
  void reset() {
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (!_fixed[r][c]) _board[r][c] = kEmpty;
      }
    }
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

  /// Counts grids satisfying the Latin rule and every sign, up to [limit].
  int countSolutions({int limit = 2}) {
    final working = [
      for (var r = 0; r < _size; r++)
        [
          for (var c = 0; c < _size; c++)
            _fixed[r][c] ? _solution[r][c] : kEmpty,
        ],
    ];

    // Signs indexed by the cell that completes them, so each is checked
    // as soon as both its cells are filled rather than at the very end.
    final signsAt = <int, List<Inequality>>{};
    int index(Cell cell) => cell.row * _size + cell.col;
    for (final sign in _inequalities) {
      final last = max(index(sign.smaller), index(sign.larger));
      signsAt.putIfAbsent(last, () => []).add(sign);
    }

    var found = 0;

    bool canPlace(int row, int col, int value) {
      for (var i = 0; i < _size; i++) {
        if (working[row][i] == value) return false;
        if (working[i][col] == value) return false;
      }
      return true;
    }

    bool signsHold(int position) {
      for (final sign in signsAt[position] ?? const <Inequality>[]) {
        if (!sign.holdsIn(working)) return false;
      }
      return true;
    }

    void place(int position) {
      if (found >= limit) return;
      if (position == _size * _size) {
        found++;
        return;
      }

      final row = position ~/ _size;
      final col = position % _size;

      if (working[row][col] != kEmpty) {
        if (signsHold(position)) place(position + 1);
        return;
      }

      for (var value = 1; value <= _size; value++) {
        if (!canPlace(row, col, value)) continue;
        working[row][col] = value;
        if (signsHold(position)) place(position + 1);
        working[row][col] = kEmpty;
        if (found >= limit) return;
      }
    }

    place(0);
    return found;
  }

  bool get hasUniqueSolution => countSolutions(limit: 2) == 1;

  // ── Generating ─────────────────────────────────────────────────────────

  /// Deals a fresh puzzle at the current difficulty.
  void newGame() {
    final n = _difficulty.size;
    _size = n;
    _solution = _randomLatinSquare(n);

    // Start from every possible inequality, then thin both the signs and
    // the given cells while the answer stays unique. Taking a fixed small
    // fraction up front — 15% of the signs, which is what the shipped
    // version did — leaves most puzzles with several answers.
    _inequalities = _allInequalities(n)..shuffle(_random);
    _fixed = List.generate(n, (_) => List.filled(n, true));
    _syncBoard();

    // Thin the given cells first, down to a small number. Doing the
    // signs first leaves nothing: the clues alone pin the grid down, so
    // every sign looks removable and the result is a plain Latin square
    // with no inequalities at all — measured, zero signs survived.
    final cellOrder = [
      for (var r = 0; r < n; r++)
        for (var c = 0; c < n; c++) (r, c),
    ]..shuffle(_random);

    final clueFloor = max(1, (n * n * _clueFloorShare).round());
    var clues = n * n;

    for (final (row, col) in cellOrder) {
      if (clues <= clueFloor) break;
      _fixed[row][col] = false;
      _syncBoard();
      if (hasUniqueSolution) {
        clues--;
      } else {
        _fixed[row][col] = true;
        _syncBoard();
      }
    }

    // Now thin the signs, keeping only those the puzzle still needs. What
    // is left is doing real work: removing any one of them would admit a
    // second answer.
    final signOrder = List.of(_inequalities)..shuffle(_random);
    for (final sign in signOrder) {
      final kept = List.of(_inequalities);
      _inequalities.remove(sign);
      if (!hasUniqueSolution) _inequalities = kept;
    }

    _syncBoard();
    _moves = 0;
  }

  /// The share of the grid left as given cells before signs are thinned.
  ///
  /// Kept low so the inequalities carry the puzzle rather than the digits.
  static const double _clueFloorShare = 0.12;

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

  /// Every inequality the solution implies, one per adjacent pair.
  List<Inequality> _allInequalities(int n) {
    final signs = <Inequality>[];

    void add(Cell a, Cell b) {
      final valueA = _solution[a.row][a.col];
      final valueB = _solution[b.row][b.col];
      signs.add(
        valueA < valueB
            ? Inequality(smaller: a, larger: b)
            : Inequality(smaller: b, larger: a),
      );
    }

    for (var r = 0; r < n; r++) {
      for (var c = 0; c + 1 < n; c++) {
        add(Cell(r, c), Cell(r, c + 1));
      }
    }
    for (var r = 0; r + 1 < n; r++) {
      for (var c = 0; c < n; c++) {
        add(Cell(r, c), Cell(r + 1, c));
      }
    }
    return signs;
  }

  /// A random grid where every row and column holds 1..n once.
  List<List<int>> _randomLatinSquare(int n) {
    final grid = List.generate(n, (_) => List.filled(n, kEmpty));

    bool canPlace(int row, int col, int value) {
      for (var i = 0; i < n; i++) {
        if (grid[row][i] == value) return false;
        if (grid[i][col] == value) return false;
      }
      return true;
    }

    bool fill(int position) {
      if (position == n * n) return true;
      final row = position ~/ n;
      final col = position % n;
      final values = [for (var v = 1; v <= n; v++) v]..shuffle(_random);
      for (final value in values) {
        if (!canPlace(row, col, value)) continue;
        grid[row][col] = value;
        if (fill(position + 1)) return true;
        grid[row][col] = kEmpty;
      }
      return false;
    }

    if (!fill(0)) {
      // Unreachable for n >= 2 — a cyclic square always exists — but a
      // wrong grid must never be handed out.
      throw StateError('no $n×$n Latin square could be built');
    }
    return grid;
  }

  /// Whether the stored answer is a Latin square satisfying every sign.
  ///
  /// A property of the puzzle rather than of play, used by tests.
  bool get solutionIsValid {
    for (var i = 0; i < _size; i++) {
      final row = _solution[i];
      final column = [for (var r = 0; r < _size; r++) _solution[r][i]];
      if (row.toSet().length != _size) return false;
      if (column.toSet().length != _size) return false;
      if (row.any((v) => v < 1 || v > _size)) return false;
    }
    for (final sign in _inequalities) {
      if (!sign.holdsIn(_solution)) return false;
    }
    return true;
  }
}
