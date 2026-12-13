/// Pure Kakuro logic — no Flutter dependencies, deterministic when given a
/// seeded [Random].
library;

import 'dart:math';

import 'boards.dart';

/// A cell on the board.
typedef Cell = (int row, int col);

/// What occupies a square.
enum CellKind {
  /// Solid block with no clue.
  blank,

  /// Block carrying an across and/or down sum.
  clue,

  /// A square the player fills with 1–9.
  entry,
}

/// A clue square's two possible sums.
class ClueValues {
  /// Sum of the run running right from this square, or null.
  final int? across;

  /// Sum of the run running down from this square, or null.
  final int? down;

  const ClueValues({this.across, this.down});
}

/// A straight run of entry squares sharing one sum.
class Run {
  final int sum;
  final List<Cell> cells;
  final bool isAcross;

  Run({required this.sum, required List<Cell> cells, required this.isAcross})
    : cells = List.unmodifiable(cells);

  int get length => cells.length;
}

/// A Kakuro puzzle.
///
/// Rules: every run of white squares sums to its clue, and no digit repeats
/// within a run.
class KakuroGame {
  /// Board size, taken from the chosen layout.
  late int rows;
  late int cols;
  final Random _random;

  /// What each square is.
  late List<List<CellKind>> _kinds;

  /// Clue sums, by clue-square position.
  late Map<Cell, ClueValues> _clues;

  /// The unique solution, by entry-square position.
  late Map<Cell, int> _solution;

  /// What the player has entered. Absent means blank.
  final Map<Cell, int> _entries = {};

  late List<Run> _runs;

  /// Index into [kKakuroBoards], or null to deal at random.
  final int? boardIndex;

  KakuroGame({this.boardIndex, Random? random}) : _random = random ?? Random() {
    newGame();
  }

  /// Builds a puzzle from board rows like those in [kKakuroBoards]: a
  /// digit is a square to fill, `#` a block.
  KakuroGame.fromRows(List<String> board, {Random? random})
    : boardIndex = null,
      _random = random ?? Random() {
    _load(board);
  }

  /// Builds a puzzle from an explicit layout, for tests.
  KakuroGame.fromLayout({
    required List<List<CellKind>> kinds,
    required Map<Cell, ClueValues> clues,
    required Map<Cell, int> solution,
    Random? random,
  }) : boardIndex = null,
       _random = random ?? Random() {
    rows = kinds.length;
    cols = kinds.first.length;
    _kinds = [for (final row in kinds) List<CellKind>.from(row)];
    _clues = Map.of(clues);
    _solution = Map.of(solution);
    _runs = _buildRuns();
  }

  List<List<CellKind>> get kinds =>
      List.unmodifiable(_kinds.map(List<CellKind>.unmodifiable));

  Map<Cell, ClueValues> get clues => Map.unmodifiable(_clues);

  Map<Cell, int> get solution => Map.unmodifiable(_solution);

  List<Run> get runs => List.unmodifiable(_runs);

  CellKind kindAt(Cell cell) => _kinds[cell.$1][cell.$2];

  ClueValues? clueAt(Cell cell) => _clues[cell];

  /// The player's digit at [cell], or null.
  int? entryAt(Cell cell) => _entries[cell];

  /// The correct digit at [cell], or null when it is not an entry square.
  int? solutionAt(Cell cell) => _solution[cell];

  bool inBounds(Cell cell) {
    final (row, col) = cell;
    return row >= 0 && row < rows && col >= 0 && col < cols;
  }

  /// Entry squares the player still has to fill.
  int get remaining => _solution.length - _entries.length;

  int get filledCount => _entries.length;

  int get entryCount => _solution.length;

  bool get isSolved =>
      _entries.length == _solution.length &&
      _solution.entries.every((e) => _entries[e.key] == e.value);

  /// Writes [digit] into [cell]; pass null to clear it.
  bool enter(Cell cell, int? digit) {
    if (!inBounds(cell) || kindAt(cell) != CellKind.entry) return false;
    if (digit != null && (digit < 1 || digit > 9)) return false;

    if (digit == null) {
      _entries.remove(cell);
    } else {
      _entries[cell] = digit;
    }
    return true;
  }

  void clear() => _entries.clear();

  /// Fills every square with the answer.
  void revealAll() {
    _entries
      ..clear()
      ..addAll(_solution);
  }

  /// The runs passing through [cell].
  List<Run> runsThrough(Cell cell) =>
      _runs.where((run) => run.cells.contains(cell)).toList();

  /// True when [cell] breaks a rule given what is currently filled in.
  ///
  /// Flags a digit repeated within a run, and a run that is full but sums
  /// wrong. A partially-filled run is never an error — the player is still
  /// working on it.
  bool isConflictAt(Cell cell) {
    if (kindAt(cell) != CellKind.entry) return false;
    final digit = _entries[cell];
    if (digit == null) return false;

    for (final run in runsThrough(cell)) {
      final filled = [
        for (final c in run.cells)
          if (_entries[c] != null) _entries[c]!,
      ];

      // A repeat is wrong the moment it appears.
      final others = [
        for (final c in run.cells)
          if (c != cell && _entries[c] != null) _entries[c]!,
      ];
      if (others.contains(digit)) return true;

      // Overshooting the sum is already wrong, even part-filled.
      if (filled.fold<int>(0, (a, b) => a + b) > run.sum) return true;

      // A complete run must hit its sum exactly.
      if (filled.length == run.cells.length &&
          filled.fold<int>(0, (a, b) => a + b) != run.sum) {
        return true;
      }
    }
    return false;
  }

  /// Deals a board.
  ///
  /// Boards are precomputed and verified in `boards.dart`; the clues are
  /// derived from the digits here, so a sum can never disagree with the
  /// answer it describes.
  void newGame() => _load(_pick());

  /// The board to deal: the one asked for, else a random one.
  List<String> _pick() {
    final index = boardIndex;
    if (index != null) {
      return kKakuroBoards[index.clamp(0, kKakuroBoards.length - 1)];
    }
    return kKakuroBoards[_random.nextInt(kKakuroBoards.length)];
  }

  void _load(List<String> board) {
    rows = board.length;
    cols = board.first.length;

    _kinds = [
      for (final row in board)
        [
          for (final ch in row.split(''))
            ch == '#' ? CellKind.blank : CellKind.entry,
        ],
    ];

    _solution = {
      for (var r = 0; r < rows; r++)
        for (var c = 0; c < cols; c++)
          if (board[r][c] != '#') (r, c): int.parse(board[r][c]),
    };

    _clues = _deriveClues();
    _kinds = _markClueSquares();
    _runs = _buildRuns();
    _entries.clear();
  }

  /// Reads the clue sums off the filled grid.
  Map<Cell, ClueValues> _deriveClues() {
    final acrossSums = <Cell, int>{};
    final downSums = <Cell, int>{};

    for (var r = 0; r < rows; r++) {
      for (var c = 0; c < cols; c++) {
        if (_kinds[r][c] != CellKind.entry) continue;

        // Start of an across run?
        if (c == 0 || _kinds[r][c - 1] != CellKind.entry) {
          var sum = 0;
          var length = 0;
          for (var i = c; i < cols && _kinds[r][i] == CellKind.entry; i++) {
            sum += _solution[(r, i)]!;
            length++;
          }
          // A clue on a single square just states the answer, so real
          // Kakuro grids leave it off and clue that square the other way.
          if (c > 0 && length >= 2) acrossSums[(r, c - 1)] = sum;
        }

        // Start of a down run?
        if (r == 0 || _kinds[r - 1][c] != CellKind.entry) {
          var sum = 0;
          var length = 0;
          for (var i = r; i < rows && _kinds[i][c] == CellKind.entry; i++) {
            sum += _solution[(i, c)]!;
            length++;
          }
          if (r > 0 && length >= 2) downSums[(r - 1, c)] = sum;
        }
      }
    }

    return {
      for (final cell in {...acrossSums.keys, ...downSums.keys})
        cell: ClueValues(across: acrossSums[cell], down: downSums[cell]),
    };
  }

  /// Promotes blank squares that carry a sum to clue squares.
  List<List<CellKind>> _markClueSquares() => [
    for (var r = 0; r < rows; r++)
      [
        for (var c = 0; c < cols; c++)
          if (_kinds[r][c] == CellKind.entry)
            CellKind.entry
          else if (_clues.containsKey((r, c)))
            CellKind.clue
          else
            CellKind.blank,
      ],
  ];

  /// Collects the runs from the grid and clue map.
  List<Run> _buildRuns() {
    final runs = <Run>[];

    for (final entry in _clues.entries) {
      final (row, col) = entry.key;
      final values = entry.value;

      if (values.across != null) {
        final cells = <Cell>[];
        for (
          var c = col + 1;
          c < cols && _kinds[row][c] == CellKind.entry;
          c++
        ) {
          cells.add((row, c));
        }
        if (cells.isNotEmpty) {
          runs.add(Run(sum: values.across!, cells: cells, isAcross: true));
        }
      }

      if (values.down != null) {
        final cells = <Cell>[];
        for (
          var r = row + 1;
          r < rows && _kinds[r][col] == CellKind.entry;
          r++
        ) {
          cells.add((r, col));
        }
        if (cells.isNotEmpty) {
          runs.add(Run(sum: values.down!, cells: cells, isAcross: false));
        }
      }
    }

    return runs;
  }

  /// Counts solutions consistent with the clues, stopping at [limit].
  ///
  /// Used by generation to reject ambiguous puzzles, and by the tests to
  /// prove every shipped board has exactly one answer.
  int countSolutions({int limit = 2}) => _countSolutions(limit: limit);

  int _countSolutions({required int limit}) {
    final cells = <Cell>[
      for (var r = 0; r < rows; r++)
        for (var c = 0; c < cols; c++)
          if (_kinds[r][c] == CellKind.entry) (r, c),
    ];

    // Which runs each cell belongs to, precomputed — the search touches this
    // for every candidate digit.
    final byCell = <Cell, List<Run>>{
      for (final cell in cells)
        cell: _runs.where((r) => r.cells.contains(cell)).toList(),
    };

    final assignment = <Cell, int>{};
    var found = 0;

    bool viable(Cell cell, int digit) {
      for (final run in byCell[cell]!) {
        var sum = digit;
        var filled = 1;

        for (final other in run.cells) {
          if (other == cell) continue;
          final value = assignment[other];
          if (value == null) continue;
          if (value == digit) return false;
          sum += value;
          filled++;
        }

        if (sum > run.sum) return false;
        if (filled == run.cells.length && sum != run.sum) return false;

        // The remaining squares each hold at least 1, so a sum that cannot
        // be reached is already dead.
        final empty = run.cells.length - filled;
        if (sum + empty > run.sum) return false;
      }
      return true;
    }

    void search(int index) {
      if (found >= limit) return;
      if (index == cells.length) {
        found++;
        return;
      }

      final cell = cells[index];
      for (var digit = 1; digit <= 9; digit++) {
        if (!viable(cell, digit)) continue;
        assignment[cell] = digit;
        search(index + 1);
        assignment.remove(cell);
        if (found >= limit) return;
      }
    }

    search(0);
    return found;
  }
}
