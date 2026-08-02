/// Pure Sudoku logic — generation, validation, and solving.
///
/// No Flutter dependencies; deterministic when given a seeded [Random].
library;

import 'dart:math';

/// Puzzle difficulty, expressed as how many clues are removed.
enum Difficulty {
  easy(cluesRemoved: 36, label: 'Easy'),
  medium(cluesRemoved: 46, label: 'Medium'),
  hard(cluesRemoved: 54, label: 'Hard');

  /// Target number of cells to blank out.
  final int cluesRemoved;
  final String label;

  const Difficulty({required this.cluesRemoved, required this.label});
}

/// A 9×9 Sudoku puzzle with its solution.
class SudokuGame {
  /// Board edge length.
  static const int n = 9;

  /// Box edge length (3 for standard Sudoku).
  static const int boxSize = 3;

  final Random _random;

  late List<List<int>> _solution;
  late List<List<int>> _board;
  late List<List<bool>> _given;

  /// Difficulty of the current puzzle.
  Difficulty difficulty;

  SudokuGame({
    this.difficulty = Difficulty.easy,
    Random? random,
  }) : _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from explicit boards. For tests and restoring saves.
  SudokuGame.fromBoards({
    required List<List<int>> board,
    required List<List<int>> solution,
    this.difficulty = Difficulty.easy,
    Random? random,
  }) : _random = random ?? Random() {
    _solution = [for (final row in solution) List<int>.from(row)];
    _board = [for (final row in board) List<int>.from(row)];
    // A pre-filled cell is treated as a clue the player may not change.
    _given = [
      for (final row in board) [for (final v in row) v != 0],
    ];
  }

  /// The player's current board. 0 means empty.
  List<List<int>> get board => List.unmodifiable(
        _board.map(List<int>.unmodifiable),
      );

  /// The completed solution.
  List<List<int>> get solution => List.unmodifiable(
        _solution.map(List<int>.unmodifiable),
      );

  /// True where the cell was a starting clue and cannot be edited.
  List<List<bool>> get given => List.unmodifiable(
        _given.map(List<bool>.unmodifiable),
      );

  /// Number of cells still empty.
  int get emptyCount =>
      _board.expand((row) => row).where((v) => v == 0).length;

  /// True when every cell matches the solution.
  bool get isSolved {
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        if (_board[r][c] != _solution[r][c]) return false;
      }
    }
    return true;
  }

  /// Generates a fresh puzzle at the current [difficulty].
  void newGame() {
    _solution = _generateSolved(_random);
    _board = [for (final row in _solution) List<int>.from(row)];
    _given = List.generate(n, (_) => List.filled(n, true));
    _removeClues(difficulty.cluesRemoved);
  }

  /// Switches difficulty and starts a new puzzle.
  void setDifficulty(Difficulty value) {
    difficulty = value;
    newGame();
  }

  /// Whether [row], [col] may be edited by the player.
  bool isEditable(int row, int col) => !_given[row][col];

  /// Writes [value] (1–9, or 0 to clear) into an editable cell.
  ///
  /// Returns false when the cell is a fixed clue.
  bool setCell(int row, int col, int value) {
    assert(value >= 0 && value <= n, 'value must be 0..$n');
    if (_given[row][col]) return false;
    _board[row][col] = value;
    return true;
  }

  /// Clears an editable cell.
  bool clearCell(int row, int col) => setCell(row, col, 0);

  /// True when the value at [row], [col] duplicates another in its row,
  /// column, or box.
  ///
  /// Empty cells never conflict.
  bool hasConflict(int row, int col) {
    final value = _board[row][col];
    if (value == 0) return false;

    for (var i = 0; i < n; i++) {
      if (i != col && _board[row][i] == value) return true;
      if (i != row && _board[i][col] == value) return true;
    }

    final boxRow = (row ~/ boxSize) * boxSize;
    final boxCol = (col ~/ boxSize) * boxSize;
    for (var r = boxRow; r < boxRow + boxSize; r++) {
      for (var c = boxCol; c < boxCol + boxSize; c++) {
        if ((r != row || c != col) && _board[r][c] == value) return true;
      }
    }
    return false;
  }

  /// Every cell currently in conflict.
  List<({int row, int col})> get conflicts {
    final found = <({int row, int col})>[];
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        if (hasConflict(r, c)) found.add((row: r, col: c));
      }
    }
    return found;
  }

  /// Fills one empty cell with its correct value.
  ///
  /// Returns the hinted cell, or null when the board is already complete.
  ({int row, int col, int value})? revealHint() {
    final empties = <({int row, int col})>[];
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        if (_board[r][c] != _solution[r][c]) empties.add((row: r, col: c));
      }
    }
    if (empties.isEmpty) return null;

    final cell = empties[_random.nextInt(empties.length)];
    final value = _solution[cell.row][cell.col];
    _board[cell.row][cell.col] = value;
    return (row: cell.row, col: cell.col, value: value);
  }

  /// Clears every cell the player filled in, keeping the original clues.
  void restart() {
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        if (!_given[r][c]) _board[r][c] = 0;
      }
    }
  }

  // --- Generation -----------------------------------------------------

  /// True when [value] may legally be placed at [row], [col] in [grid].
  static bool isPlacementValid(
    List<List<int>> grid,
    int row,
    int col,
    int value,
  ) {
    for (var i = 0; i < n; i++) {
      if (grid[row][i] == value || grid[i][col] == value) return false;
    }
    final boxRow = (row ~/ boxSize) * boxSize;
    final boxCol = (col ~/ boxSize) * boxSize;
    for (var r = boxRow; r < boxRow + boxSize; r++) {
      for (var c = boxCol; c < boxCol + boxSize; c++) {
        if (grid[r][c] == value) return false;
      }
    }
    return true;
  }

  static List<List<int>> _generateSolved(Random random) {
    final grid = List.generate(n, (_) => List.filled(n, 0));
    _fill(grid, random);
    return grid;
  }

  /// Backtracking fill with randomized candidate order.
  static bool _fill(List<List<int>> grid, Random random) {
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        if (grid[r][c] != 0) continue;
        final candidates = List.generate(n, (i) => i + 1)..shuffle(random);
        for (final value in candidates) {
          if (isPlacementValid(grid, r, c, value)) {
            grid[r][c] = value;
            if (_fill(grid, random)) return true;
            grid[r][c] = 0;
          }
        }
        return false;
      }
    }
    return true;
  }

  /// Counts solutions, stopping once [limit] is reached.
  ///
  /// Used to guarantee a removal keeps the puzzle uniquely solvable — a
  /// Sudoku with multiple solutions is not a valid puzzle.
  static int countSolutions(List<List<int>> grid, {int limit = 2}) {
    final work = [for (final row in grid) List<int>.from(row)];
    return _count(work, limit);
  }

  static int _count(List<List<int>> grid, int limit) {
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        if (grid[r][c] != 0) continue;
        var found = 0;
        for (var value = 1; value <= n; value++) {
          if (!isPlacementValid(grid, r, c, value)) continue;
          grid[r][c] = value;
          found += _count(grid, limit - found);
          grid[r][c] = 0;
          if (found >= limit) return found;
        }
        return found;
      }
    }
    return 1; // No empty cells: this grid is one complete solution.
  }

  /// Blanks up to [count] cells, keeping exactly one solution.
  ///
  /// The original implementation removed cells blindly, which can yield a
  /// puzzle with several valid answers. Each removal is verified and undone if
  /// it would make the puzzle ambiguous.
  void _removeClues(int count) {
    final order = List.generate(n * n, (i) => i)..shuffle(_random);
    var removed = 0;

    for (final index in order) {
      if (removed >= count) break;
      final r = index ~/ n;
      final c = index % n;
      if (_board[r][c] == 0) continue;

      final backup = _board[r][c];
      _board[r][c] = 0;

      if (countSolutions(_board) != 1) {
        _board[r][c] = backup; // Ambiguous — put it back.
        continue;
      }

      _given[r][c] = false;
      removed++;
    }
  }
}
