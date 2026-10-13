/// Pure Skyscrapers logic — no Flutter dependencies.
///
/// Fill an N×N grid with heights 1..N so no height repeats in a row or a
/// column, and the number beside each edge says how many buildings are
/// visible looking down that line: a building is visible when nothing
/// taller stands in front of it.
///
/// The version this replaces was in better shape than most — its clues
/// were derived from the solution, so they were always consistent, and 39
/// of 40 puzzles came out uniquely solvable. Two things were wrong. It
/// masked 60% of cells without checking, so the one ambiguous puzzle in
/// forty was shipped; and its win check compared the board to the stored
/// grid rather than to the clues, so in **both** ambiguous puzzles
/// measured a valid answer was refused.
library;

import 'dart:math';

/// An empty cell.
const int kEmpty = 0;

/// Which edge a clue sits on.
enum Edge {
  top,
  bottom,
  left,
  right;

  String get label => switch (this) {
        Edge.top => 'top',
        Edge.bottom => 'bottom',
        Edge.left => 'left',
        Edge.right => 'right',
      };
}

/// How large a puzzle to generate.
enum Difficulty {
  easy(size: 4),
  medium(size: 5),
  hard(size: 6);

  /// Grid width and height, and the tallest building.
  final int size;

  const Difficulty({required this.size});

  String get label => switch (this) {
        Difficulty.easy => 'Easy',
        Difficulty.medium => 'Medium',
        Difficulty.hard => 'Hard',
      };

  String get summary => '$size×$size';
}

/// A Skyscrapers puzzle and the heights the player has entered.
class SkyscrapersGame {
  final Random _random;

  Difficulty _difficulty;

  late int _size;
  late List<List<int>> _board;
  late List<List<bool>> _fixed;
  late List<List<int>> _solution;

  late List<int> _topClues;
  late List<int> _bottomClues;
  late List<int> _leftClues;
  late List<int> _rightClues;

  int _moves = 0;

  SkyscrapersGame({
    Difficulty difficulty = Difficulty.easy,
    Random? random,
  })  : _difficulty = difficulty,
        _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from a solution and a mask. For tests.
  ///
  /// `given[r][c]` true keeps that cell as a clue.
  factory SkyscrapersGame.fromSolution(
    List<List<int>> solution, {
    List<List<bool>>? given,
  }) {
    final size = solution.length;
    final game = SkyscrapersGame(random: Random(0));
    game._size = size;
    game._solution = [for (final row in solution) List.of(row)];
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
    game._computeClues();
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

  List<int> get topClues => List.unmodifiable(_topClues);

  List<int> get bottomClues => List.unmodifiable(_bottomClues);

  List<int> get leftClues => List.unmodifiable(_leftClues);

  List<int> get rightClues => List.unmodifiable(_rightClues);

  /// The clue on an edge at a given index.
  int clueAt(Edge edge, int index) => switch (edge) {
        Edge.top => _topClues[index],
        Edge.bottom => _bottomClues[index],
        Edge.left => _leftClues[index],
        Edge.right => _rightClues[index],
      };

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

  // ── The visibility rule ────────────────────────────────────────────────

  /// How many buildings are visible looking along [heights].
  ///
  /// A building is visible when every building before it is shorter. An
  /// empty cell blocks nothing and is not counted, so a partial line can
  /// be measured but its answer is provisional.
  static int visibleCount(List<int> heights) {
    var seen = 0;
    var tallest = 0;
    for (final height in heights) {
      if (height == kEmpty) continue;
      if (height > tallest) {
        seen++;
        tallest = height;
      }
    }
    return seen;
  }

  /// The heights along a line, from the edge inwards.
  List<int> lineFrom(Edge edge, int index) => switch (edge) {
        Edge.top => [for (var r = 0; r < _size; r++) _board[r][index]],
        Edge.bottom =>
          [for (var r = _size - 1; r >= 0; r--) _board[r][index]],
        Edge.left => List.of(_board[index]),
        Edge.right => _board[index].reversed.toList(),
      };

  /// How many buildings the player's grid currently shows from an edge.
  int visibleFrom(Edge edge, int index) =>
      visibleCount(lineFrom(edge, index));

  /// Whether a line is completely filled in.
  bool isLineComplete(Edge edge, int index) =>
      !lineFrom(edge, index).contains(kEmpty);

  /// Edges whose clue a finished line contradicts.
  ///
  /// Only complete lines are judged: a half-filled row showing fewer
  /// buildings than its clue is not yet wrong.
  Set<(Edge, int)> get brokenClues {
    final broken = <(Edge, int)>{};
    for (final edge in Edge.values) {
      for (var index = 0; index < _size; index++) {
        if (!isLineComplete(edge, index)) continue;
        if (visibleFrom(edge, index) != clueAt(edge, index)) {
          broken.add((edge, index));
        }
      }
    }
    return broken;
  }

  /// Cells holding a height that repeats in its row or column.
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

  /// Whether the grid is full, has no repeats, and meets every clue.
  ///
  /// Judged by the rules rather than against the stored grid. The version
  /// this replaces compared the two, so in both ambiguous puzzles measured
  /// a player finding the other valid answer was refused.
  bool get isSolved {
    if (emptyCount > 0) return false;
    if (duplicates.isNotEmpty) return false;
    return brokenClues.isEmpty;
  }

  // ── Playing ────────────────────────────────────────────────────────────

  /// Sets a cell's height. [kEmpty] clears it. Returns false for a clue.
  bool setHeight(int row, int col, int height) {
    if (_fixed[row][col]) return false;
    if (height != kEmpty && (height < 1 || height > _size)) return false;
    if (_board[row][col] == height) return false;
    _board[row][col] = height;
    _moves++;
    return true;
  }

  /// Sets a height, or clears the cell when it already holds that height.
  bool toggleHeight(int row, int col, int height) {
    if (_fixed[row][col]) return false;
    return setHeight(
      row,
      col,
      _board[row][col] == height ? kEmpty : height,
    );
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

  /// Counts grids satisfying the clues and the Latin rule, up to [limit].
  int countSolutions({int limit = 2}) {
    final working = [
      for (var r = 0; r < _size; r++)
        [for (var c = 0; c < _size; c++) _fixed[r][c] ? _solution[r][c] : kEmpty],
    ];
    var found = 0;

    bool canPlace(int row, int col, int height) {
      for (var i = 0; i < _size; i++) {
        if (working[row][i] == height) return false;
        if (working[i][col] == height) return false;
      }
      return true;
    }

    /// Whether a just-completed row or column can still meet its clues.
    ///
    /// Checked as soon as a line fills rather than only at the end, which
    /// is what keeps a 6×6 search from enumerating every Latin square.
    bool linesStillPossible(int row, int col) {
      if (col == _size - 1) {
        final line = [for (var c = 0; c < _size; c++) working[row][c]];
        if (visibleCount(line) != _leftClues[row]) return false;
        if (visibleCount(line.reversed.toList()) != _rightClues[row]) {
          return false;
        }
      }
      if (row == _size - 1) {
        final line = [for (var r = 0; r < _size; r++) working[r][col]];
        if (visibleCount(line) != _topClues[col]) return false;
        if (visibleCount(line.reversed.toList()) != _bottomClues[col]) {
          return false;
        }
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
        if (linesStillPossible(row, col)) place(position + 1);
        return;
      }

      for (var height = 1; height <= _size; height++) {
        if (!canPlace(row, col, height)) continue;
        working[row][col] = height;
        if (linesStillPossible(row, col)) place(position + 1);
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
    _computeClues();

    // Clues are dug out of a full grid one at a time, keeping the answer
    // unique. Masking a fixed fraction — what the shipped version did —
    // ships the ambiguous ones: one in forty, in which a valid answer was
    // then refused by the win check.
    final keep = List.generate(n, (_) => List.filled(n, true));
    final order = [
      for (var r = 0; r < n; r++)
        for (var c = 0; c < n; c++) (r, c),
    ]..shuffle(_random);

    for (final (row, col) in order) {
      keep[row][col] = false;
      _fixed = keep;
      _board = [
        for (var r = 0; r < n; r++)
          [
            for (var c = 0; c < n; c++)
              keep[r][c] ? _solution[r][c] : kEmpty,
          ],
      ];
      if (!hasUniqueSolution) keep[row][col] = true;
    }

    _fixed = keep;
    _board = [
      for (var r = 0; r < n; r++)
        [for (var c = 0; c < n; c++) keep[r][c] ? _solution[r][c] : kEmpty],
    ];
    _moves = 0;
  }

  void setDifficulty(Difficulty value) {
    _difficulty = value;
    newGame();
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

  void _computeClues() {
    final n = _size;
    List<int> column(int c) => [for (var r = 0; r < n; r++) _solution[r][c]];

    _topClues = [for (var c = 0; c < n; c++) visibleCount(column(c))];
    _bottomClues = [
      for (var c = 0; c < n; c++) visibleCount(column(c).reversed.toList()),
    ];
    _leftClues = [for (var r = 0; r < n; r++) visibleCount(_solution[r])];
    _rightClues = [
      for (var r = 0; r < n; r++)
        visibleCount(_solution[r].reversed.toList()),
    ];
  }

  /// Whether the stored answer satisfies its own clues and the Latin rule.
  ///
  /// A property of the puzzle rather than of play, used by tests.
  bool get solutionIsValid {
    for (var i = 0; i < _size; i++) {
      final row = _solution[i];
      final column = [for (var r = 0; r < _size; r++) _solution[r][i]];
      if (row.toSet().length != _size) return false;
      if (column.toSet().length != _size) return false;
      if (visibleCount(row) != _leftClues[i]) return false;
      if (visibleCount(row.reversed.toList()) != _rightClues[i]) return false;
      if (visibleCount(column) != _topClues[i]) return false;
      if (visibleCount(column.reversed.toList()) != _bottomClues[i]) {
        return false;
      }
    }
    return true;
  }
}
