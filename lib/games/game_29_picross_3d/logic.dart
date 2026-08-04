/// Pure Picross-style 3D Slice logic — no Flutter dependencies,
/// deterministic when given a seeded [Random].
library;

import 'dart:math';

/// A cell on the slice.
typedef Cell = (int row, int col);

/// What the player has decided about a cell.
enum CellMark {
  /// Undecided.
  unknown,

  /// Kept — part of the shape.
  filled,

  /// Carved away.
  empty,
}

/// Which way a line runs across the slice.
enum LineAxis {
  /// Left to right.
  row,

  /// Top to bottom.
  column,
}

/// One line of the grid and the run lengths visible along it.
class LineClue {
  final LineAxis axis;

  /// Row index for [LineAxis.row], column index for [LineAxis.column].
  final int index;

  /// Lengths of the filled runs, in order.
  final List<int> runs;

  LineClue({
    required this.axis,
    required this.index,
    required List<int> runs,
  }) : runs = List.unmodifiable(runs);

  /// Total filled cells this line must hold.
  int get total => runs.fold(0, (a, b) => a + b);
}

/// Board size.
enum SliceLevel {
  easy(label: 'Easy', size: 4),
  medium(label: 'Medium', size: 5),
  hard(label: 'Hard', size: 6);

  final String label;
  final int size;

  const SliceLevel({required this.label, required this.size});
}

/// A slice puzzle: carve a grid so every row and column matches its clues.
///
/// The shipped version showed three *independent* 5-cell strips. Every one
/// of them had three valid answers, and the game accepted only the stored
/// one — so a player could deduce a legitimately correct strip and be told
/// they were wrong. Worse, at that length only 6 of 32 fillings are pinned
/// down by their own clues at all, and each is a rigid pattern.
///
/// Strips only become a puzzle when they constrain each other, which is
/// what the spec means by reconstructing a shape from row, column and layer
/// views: the lines here are views of one shared grid.
class SliceGame {
  final SliceLevel level;
  final Random _random;

  /// Board edge length.
  ///
  /// Held separately rather than read from the grid, because generation
  /// needs the size before the grid exists.
  late final int size;

  /// The shape to reconstruct.
  late List<List<bool>> _solution;

  final Map<Cell, CellMark> _marks = {};

  SliceGame({
    this.level = SliceLevel.medium,
    Random? random,
  }) : _random = random ?? Random() {
    size = level.size;
    newGame();
  }

  /// Builds a puzzle from an explicit shape, for tests.
  SliceGame.fromShape(
    List<List<bool>> shape, {
    this.level = SliceLevel.medium,
    Random? random,
  }) : _random = random ?? Random() {
    size = shape.length;
    _solution = [for (final row in shape) List<bool>.from(row)];
  }

  List<List<bool>> get solution =>
      List.unmodifiable(_solution.map(List<bool>.unmodifiable));

  bool solutionAt(Cell cell) => _solution[cell.$1][cell.$2];

  CellMark markAt(Cell cell) => _marks[cell] ?? CellMark.unknown;

  bool isFilled(Cell cell) => markAt(cell) == CellMark.filled;

  bool inBounds(Cell cell) {
    final (row, col) = cell;
    return row >= 0 && row < size && col >= 0 && col < size;
  }

  /// Cells the player has kept.
  Set<Cell> get filledCells => {
        for (final entry in _marks.entries)
          if (entry.value == CellMark.filled) entry.key,
      };

  int get filledCount => filledCells.length;

  /// Cells the shape needs.
  int get requiredCount =>
      _solution.expand((row) => row).where((v) => v).length;

  /// Cells not yet decided.
  int get unknownCount {
    var count = 0;
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (markAt((r, c)) == CellMark.unknown) count++;
      }
    }
    return count;
  }

  /// The clue for a row or column, read off the answer.
  ///
  /// Derived rather than stored, so a clue can never disagree with the shape
  /// it describes.
  LineClue clueFor(LineAxis axis, int index) => LineClue(
        axis: axis,
        index: index,
        runs: _runsOf(_solutionLine(axis, index)),
      );

  /// Every clue on the board: one per row, then one per column.
  List<LineClue> get clues => [
        for (var r = 0; r < size; r++) clueFor(LineAxis.row, r),
        for (var c = 0; c < size; c++) clueFor(LineAxis.column, c),
      ];

  /// The answer's values along a line.
  List<bool> _solutionLine(LineAxis axis, int index) => [
        for (var i = 0; i < size; i++)
          axis == LineAxis.row ? _solution[index][i] : _solution[i][index],
      ];

  /// What the player has filled along a line.
  List<bool> _playerLine(LineAxis axis, int index) => [
        for (var i = 0; i < size; i++)
          isFilled(axis == LineAxis.row ? (index, i) : (i, index)),
      ];

  /// Run lengths in a line of booleans.
  static List<int> _runsOf(List<bool> line) {
    final runs = <int>[];
    var current = 0;

    for (final value in line) {
      if (value) {
        current++;
      } else if (current > 0) {
        runs.add(current);
        current = 0;
      }
    }
    if (current > 0) runs.add(current);
    return runs;
  }

  /// True when the player's line already matches its clue.
  bool isLineSatisfied(LineAxis axis, int index) {
    final expected = clueFor(axis, index).runs;
    final actual = _runsOf(_playerLine(axis, index));

    if (expected.length != actual.length) return false;
    for (var i = 0; i < expected.length; i++) {
      if (expected[i] != actual[i]) return false;
    }
    return true;
  }

  /// True when a line already holds more filled cells than its clue allows.
  ///
  /// Unlike a mismatched run pattern, this can never be fixed by filling
  /// more, so it is worth flagging straight away.
  bool isLineOverfilled(LineAxis axis, int index) {
    final filled = _playerLine(axis, index).where((v) => v).length;
    return filled > clueFor(axis, index).total;
  }

  /// Cycles a cell: unknown → filled → empty → unknown.
  bool cycle(Cell cell) {
    if (!inBounds(cell)) return false;

    _marks[cell] = switch (markAt(cell)) {
      CellMark.unknown => CellMark.filled,
      CellMark.filled => CellMark.empty,
      CellMark.empty => CellMark.unknown,
    };
    return true;
  }

  /// Sets a cell directly.
  bool setMark(Cell cell, CellMark mark) {
    if (!inBounds(cell)) return false;
    _marks[cell] = mark;
    return true;
  }

  void clear() => _marks.clear();

  /// Carves the answer.
  void revealSolution() {
    _marks.clear();
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        _marks[(r, c)] =
            _solution[r][c] ? CellMark.filled : CellMark.empty;
      }
    }
  }

  /// A cell the player has not settled correctly, or null when none remain.
  Cell? hint() {
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        final wanted =
            _solution[r][c] ? CellMark.filled : CellMark.empty;
        if (markAt((r, c)) != wanted) return (r, c);
      }
    }
    return null;
  }

  /// Applies one hint.
  bool applyHint() {
    final cell = hint();
    if (cell == null) return false;

    _marks[cell] =
        solutionAt(cell) ? CellMark.filled : CellMark.empty;
    return true;
  }

  /// True when every row and column matches its clue.
  ///
  /// Judged against the clues rather than the stored shape, so any filling
  /// consistent with every clue counts — which is the fix for the shipped
  /// behaviour of accepting exactly one of three valid answers.
  bool get isSolved {
    for (var i = 0; i < size; i++) {
      if (!isLineSatisfied(LineAxis.row, i)) return false;
      if (!isLineSatisfied(LineAxis.column, i)) return false;
    }
    return true;
  }

  /// Rows and columns still not matching their clues.
  int get unsatisfiedLines {
    var count = 0;
    for (var i = 0; i < size; i++) {
      if (!isLineSatisfied(LineAxis.row, i)) count++;
      if (!isLineSatisfied(LineAxis.column, i)) count++;
    }
    return count;
  }

  /// Deals a fresh puzzle whose clues admit exactly one shape.
  void newGame() {
    _marks.clear();

    for (var attempt = 0; attempt < 4000; attempt++) {
      if (_tryGenerate()) return;
    }

    throw StateError('could not generate a ${size}x$size slice');
  }

  bool _tryGenerate() {
    // Draw a random shape, then keep it only if its own clues pin it down.
    // Generating clues from a shape guarantees an answer exists; the
    // uniqueness check is what makes it a puzzle rather than a guess.
    final shape = List.generate(
      size,
      (_) => List.generate(size, (_) => _random.nextDouble() < 0.55),
    );

    final filled = shape.expand((row) => row).where((v) => v).length;
    // An almost-empty or almost-full grid is trivial.
    if (filled < size || filled > size * size - size) return false;

    _solution = shape;

    return countSolutions(limit: 2) == 1;
  }

  /// Counts shapes consistent with every clue, stopping at [limit].
  ///
  /// Exposed so the tests can prove every dealt board has exactly one
  /// answer, and to check the strips that shipped.
  int countSolutions({int limit = 2}) {
    final rowClues = [
      for (var r = 0; r < size; r++) clueFor(LineAxis.row, r).runs,
    ];
    final colClues = [
      for (var c = 0; c < size; c++) clueFor(LineAxis.column, c).runs,
    ];

    // Every filling of a row that matches its clue, precomputed. Rows are
    // short, so this is far cheaper than searching cell by cell.
    final rowOptions = [
      for (var r = 0; r < size; r++) _linesMatching(rowClues[r]),
    ];

    final grid = <List<bool>>[];
    var found = 0;

    /// True when the columns can still be satisfied given the rows so far.
    bool columnsStillPossible() {
      for (var c = 0; c < size; c++) {
        final prefix = [for (final row in grid) row[c]];

        // The runs completed so far must be a prefix of the clue, and the
        // run still open must not already exceed its length.
        final runs = _runsOf(prefix);
        final expected = colClues[c];

        final openRun = prefix.isNotEmpty && prefix.last;
        final settled = openRun ? runs.length - 1 : runs.length;

        if (settled > expected.length) return false;
        for (var i = 0; i < settled; i++) {
          if (runs[i] != expected[i]) return false;
        }
        if (openRun) {
          if (runs.length > expected.length) return false;
          if (runs.last > expected[runs.length - 1]) return false;
        }

        // Not enough rows left to finish the remaining runs.
        final placed = prefix.where((v) => v).length;
        final remaining = expected.fold(0, (a, b) => a + b) - placed;
        if (remaining < 0) return false;
        if (remaining > size - grid.length) return false;
      }
      return true;
    }

    void search(int row) {
      if (found >= limit) return;

      if (row == size) {
        for (var c = 0; c < size; c++) {
          final line = [for (final r in grid) r[c]];
          final runs = _runsOf(line);
          if (runs.length != colClues[c].length) return;
          for (var i = 0; i < runs.length; i++) {
            if (runs[i] != colClues[c][i]) return;
          }
        }
        found++;
        return;
      }

      for (final option in rowOptions[row]) {
        grid.add(option);
        if (columnsStillPossible()) search(row + 1);
        grid.removeLast();
        if (found >= limit) return;
      }
    }

    search(0);
    return found;
  }

  /// Every arrangement of a line matching [runs].
  List<List<bool>> _linesMatching(List<int> runs) {
    final results = <List<bool>>[];
    final line = List<bool>.filled(size, false);

    void place(int runIndex, int start) {
      if (runIndex == runs.length) {
        results.add(List<bool>.from(line));
        return;
      }

      final length = runs[runIndex];
      // Leave room for this run and a gap before each one that follows.
      final remaining = runs.skip(runIndex + 1).fold(0, (a, b) => a + b) +
          (runs.length - runIndex - 1);

      for (var i = start; i + length + remaining <= size; i++) {
        for (var j = 0; j < length; j++) {
          line[i + j] = true;
        }
        place(runIndex + 1, i + length + 1);
        for (var j = 0; j < length; j++) {
          line[i + j] = false;
        }
      }
    }

    place(0, 0);
    return results;
  }
}
