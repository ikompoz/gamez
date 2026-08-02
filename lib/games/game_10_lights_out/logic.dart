/// Pure Lights Out logic — no Flutter dependencies, deterministic when given
/// a seeded [Random].
library;

import 'dart:math';

/// A grid of lights where pressing one toggles it and its four neighbours.
class LightsOutGame {
  /// Board edge length.
  final int size;

  final Random _random;

  late List<List<bool>> _grid;

  /// Presses applied to build the current puzzle, kept so a solution can be
  /// offered without solving from scratch.
  late Set<(int, int)> _seedPresses;

  int _moves = 0;

  LightsOutGame({
    this.size = 5,
    Random? random,
  })  : assert(size >= 2, 'the board must be at least 2x2'),
        _random = random ?? Random() {
    newGame();
  }

  /// Builds a board from explicit rows, for tests.
  ///
  /// `#` is lit, anything else is off.
  factory LightsOutGame.fromRows(List<String> rows, {Random? random}) {
    final game = LightsOutGame(size: rows.length, random: random);
    game._grid = [
      for (final row in rows) [for (final ch in row.split('')) ch == '#'],
    ];
    game._seedPresses = {};
    game._moves = 0;
    return game;
  }

  /// True where a light is on.
  List<List<bool>> get grid => List.unmodifiable(
        _grid.map(List<bool>.unmodifiable),
      );

  int get moves => _moves;

  /// Lights still on.
  int get litCount =>
      _grid.expand((row) => row).where((lit) => lit).length;

  /// True when every light is off.
  bool get isSolved => litCount == 0;

  /// Presses remaining in a valid solution of the current board.
  ///
  /// Computed from [solve], so it stays accurate as the player makes moves.
  /// Not necessarily the minimum: a board can have several solutions and this
  /// reports the one Gaussian elimination lands on.
  int get pressesRemaining => solve()?.length ?? 0;

  /// Scrambles into a fresh, solvable board.
  ///
  /// Every board is built by pressing cells on a solved grid, so a solution is
  /// guaranteed to exist. A purely random fill would often be unsolvable.
  void newGame() {
    for (var attempt = 0; attempt < 20; attempt++) {
      _grid = List.generate(size, (_) => List.filled(size, false));
      _seedPresses = {};

      final pressCount = size + _random.nextInt(size * 2);
      for (var i = 0; i < pressCount; i++) {
        final row = _random.nextInt(size);
        final col = _random.nextInt(size);
        _applyPress(row, col);
        // Pressing the same cell twice cancels out, so track the parity.
        final key = (row, col);
        if (!_seedPresses.remove(key)) _seedPresses.add(key);
      }

      // A board that scrambled back to solved would end the game instantly.
      if (!isSolved) break;
    }
    _moves = 0;
  }

  /// Toggles [row], [col] and its orthogonal neighbours, ignoring move count.
  void _applyPress(int row, int col) {
    for (final (r, c) in pressFootprint(row, col)) {
      _grid[r][c] = !_grid[r][c];
    }
  }

  /// Cells a press at [row], [col] would toggle, clipped to the board.
  List<(int, int)> pressFootprint(int row, int col) {
    const offsets = [(0, 0), (-1, 0), (1, 0), (0, -1), (0, 1)];
    return [
      for (final (dr, dc) in offsets)
        if (row + dr >= 0 &&
            row + dr < size &&
            col + dc >= 0 &&
            col + dc < size)
          (row + dr, col + dc),
    ];
  }

  /// Presses a cell. Returns the cells that changed.
  List<(int, int)> press(int row, int col) {
    if (isSolved) return const [];
    if (row < 0 || row >= size || col < 0 || col >= size) return const [];

    final changed = pressFootprint(row, col);
    _applyPress(row, col);
    _moves++;
    return changed;
  }

  /// True when the light at [row], [col] is on.
  bool isLit(int row, int col) => _grid[row][col];

  /// Restores the starting board without dealing a new puzzle.
  ///
  /// Replays the scramble presses from a cleared grid, so the player can retry
  /// the same puzzle.
  void restart() {
    _grid = List.generate(size, (_) => List.filled(size, false));
    for (final (row, col) in _seedPresses) {
      _applyPress(row, col);
    }
    _moves = 0;
  }

  /// A press belonging to a solution of the *current* board, or null when the
  /// board is already solved or cannot be solved.
  ///
  /// Derived from [solve] rather than from the scramble presses: once the
  /// player has made moves of their own, the original presses no longer
  /// describe the remaining work.
  (int, int)? hint() {
    final solution = solve();
    return solution == null || solution.isEmpty ? null : solution.first;
  }

  /// Presses that would turn every light off, or null when unsolvable.
  ///
  /// Pressing a cell toggles a fixed set of lights and pressing twice cancels
  /// out, so the board is a system of linear equations over GF(2): solve it by
  /// Gaussian elimination. This works for any board state, including one the
  /// player has already changed.
  List<(int, int)>? solve() {
    final cells = size * size;

    // Row i of the matrix describes which presses toggle light i.
    final matrix = List.generate(cells, (_) => List.filled(cells + 1, false));
    for (var press = 0; press < cells; press++) {
      final row = press ~/ size;
      final col = press % size;
      for (final (r, c) in pressFootprint(row, col)) {
        matrix[r * size + c][press] = true;
      }
    }
    // Augmented column: the lights currently on must be turned off.
    for (var i = 0; i < cells; i++) {
      matrix[i][cells] = _grid[i ~/ size][i % size];
    }

    // Forward elimination.
    final pivotOf = List<int>.filled(cells, -1);
    var pivotRow = 0;
    for (var col = 0; col < cells && pivotRow < cells; col++) {
      var target = -1;
      for (var r = pivotRow; r < cells; r++) {
        if (matrix[r][col]) {
          target = r;
          break;
        }
      }
      if (target == -1) continue;

      final swap = matrix[pivotRow];
      matrix[pivotRow] = matrix[target];
      matrix[target] = swap;

      for (var r = 0; r < cells; r++) {
        if (r != pivotRow && matrix[r][col]) {
          for (var c = col; c <= cells; c++) {
            matrix[r][c] ^= matrix[pivotRow][c];
          }
        }
      }
      pivotOf[col] = pivotRow;
      pivotRow++;
    }

    // A row of all zeros with a set augment means no solution exists.
    for (var r = 0; r < cells; r++) {
      final empty = !matrix[r].sublist(0, cells).any((v) => v);
      if (empty && matrix[r][cells]) return null;
    }

    // Free variables stay false, giving one valid solution of possibly many.
    final presses = List<bool>.filled(cells, false);
    for (var col = 0; col < cells; col++) {
      final row = pivotOf[col];
      if (row != -1) presses[col] = matrix[row][cells];
    }

    return [
      for (var i = 0; i < cells; i++)
        if (presses[i]) (i ~/ size, i % size),
    ];
  }
}
