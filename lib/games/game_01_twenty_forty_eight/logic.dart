/// Pure game logic for 2048 — no Flutter dependencies, fully deterministic
/// when supplied a seeded [Random].
///
/// Extracted from the widget so it can be tested directly. See
/// docs/PRODUCTION_PLAN.md §2.1 for why this matters.
library;

import 'dart:math';

/// Direction of a swipe.
enum Move { up, down, left, right }

/// A single tile position on the board.
typedef Cell = ({int row, int col});

/// The result of applying a move.
class MoveResult {
  /// Whether anything actually moved. A move that changes nothing must not
  /// spawn a new tile or count as a turn.
  final bool moved;

  /// Points gained by merges in this move.
  final int gained;

  /// Tiles that merged, by their destination cell — used to animate a pop.
  final List<Cell> merged;

  const MoveResult({
    required this.moved,
    required this.gained,
    required this.merged,
  });

  static const none = MoveResult(moved: false, gained: 0, merged: []);
}

/// The 2048 board and its rules.
class Game2048 {
  /// Board edge length. The classic game is 4×4.
  final int size;

  /// Tile value that counts as a win.
  final int winningTile;

  final Random _random;

  late List<List<int>> _grid;

  int _score = 0;
  bool _won = false;

  /// Set once the player continues past the winning tile, so the win banner
  /// is not shown again every subsequent move.
  bool _winAcknowledged = false;

  Game2048({
    this.size = 4,
    this.winningTile = 2048,
    Random? random,
  })  : assert(size >= 2, 'A 2048 board must be at least 2×2'),
        _random = random ?? Random() {
    reset();
  }

  /// Builds a game from an explicit grid. Intended for tests and restoring a
  /// saved game; the grid is copied, not aliased.
  Game2048.fromGrid(
    List<List<int>> grid, {
    int score = 0,
    this.winningTile = 2048,
    Random? random,
  })  : size = grid.length,
        _random = random ?? Random() {
    _grid = [
      for (final row in grid) List<int>.from(row),
    ];
    _score = score;
    _won = _grid.any((row) => row.any((v) => v >= winningTile));
  }

  /// Current board, as an unmodifiable view. Row-major: `grid[row][col]`.
  List<List<int>> get grid => List.unmodifiable(
        _grid.map(List<int>.unmodifiable),
      );

  int get score => _score;

  /// True once a tile has reached [winningTile].
  bool get hasWon => _won;

  /// True when no move in any direction would change the board.
  bool get isGameOver => !hasMovesLeft;

  /// Whether the win banner should be shown — true only until the player
  /// chooses to keep playing.
  bool get shouldAnnounceWin => _won && !_winAcknowledged;

  /// Dismisses the win state so play can continue past 2048.
  void acknowledgeWin() => _winAcknowledged = true;

  /// Starts a new game: an empty board with two spawned tiles.
  void reset() {
    _grid = List.generate(size, (_) => List<int>.filled(size, 0));
    _score = 0;
    _won = false;
    _winAcknowledged = false;
    spawnTile();
    spawnTile();
  }

  /// All empty cells on the board.
  List<Cell> get emptyCells {
    final cells = <Cell>[];
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (_grid[r][c] == 0) cells.add((row: r, col: c));
      }
    }
    return cells;
  }

  /// Places a 2 (90%) or 4 (10%) in a random empty cell.
  ///
  /// Returns the cell used, or null when the board is full.
  Cell? spawnTile() {
    final empty = emptyCells;
    if (empty.isEmpty) return null;
    final cell = empty[_random.nextInt(empty.length)];
    _grid[cell.row][cell.col] = _random.nextInt(10) < 9 ? 2 : 4;
    return cell;
  }

  /// Collapses a single line toward index 0, merging equal neighbours once
  /// each.
  ///
  /// Returns the new line, the points gained, and the indices where a merge
  /// landed. Pure and static so it can be tested in isolation — this is the
  /// heart of the game.
  static ({List<int> line, int gained, List<int> mergedAt}) collapse(
    List<int> line,
  ) {
    final tiles = line.where((v) => v != 0).toList();
    final result = <int>[];
    final mergedAt = <int>[];
    var gained = 0;

    for (var i = 0; i < tiles.length; i++) {
      // A tile that just merged cannot merge again in the same move, so the
      // second tile is consumed by advancing i an extra step.
      if (i + 1 < tiles.length && tiles[i] == tiles[i + 1]) {
        final value = tiles[i] * 2;
        mergedAt.add(result.length);
        result.add(value);
        gained += value;
        i++;
      } else {
        result.add(tiles[i]);
      }
    }

    while (result.length < line.length) {
      result.add(0);
    }
    return (line: result, gained: gained, mergedAt: mergedAt);
  }

  /// Reads the line of cells that [move] collapses toward the front.
  List<Cell> _lineCells(Move move, int index) {
    return switch (move) {
      Move.left => [for (var c = 0; c < size; c++) (row: index, col: c)],
      Move.right =>
        [for (var c = size - 1; c >= 0; c--) (row: index, col: c)],
      Move.up => [for (var r = 0; r < size; r++) (row: r, col: index)],
      Move.down =>
        [for (var r = size - 1; r >= 0; r--) (row: r, col: index)],
    };
  }

  /// Returns what [move] would do, without changing the board.
  MoveResult preview(Move move) => _apply(move, commit: false);

  /// Applies [move]. When it changes the board, a new tile spawns.
  MoveResult applyMove(Move move) {
    final result = _apply(move, commit: true);
    if (result.moved) {
      _score += result.gained;
      if (!_won && _grid.any((row) => row.any((v) => v >= winningTile))) {
        _won = true;
      }
      spawnTile();
    }
    return result;
  }

  MoveResult _apply(Move move, {required bool commit}) {
    var moved = false;
    var gained = 0;
    final merged = <Cell>[];
    final next = [for (final row in _grid) List<int>.from(row)];

    for (var i = 0; i < size; i++) {
      final cells = _lineCells(move, i);
      final line = [for (final cell in cells) _grid[cell.row][cell.col]];
      final collapsed = collapse(line);
      gained += collapsed.gained;

      for (var j = 0; j < size; j++) {
        final cell = cells[j];
        if (next[cell.row][cell.col] != collapsed.line[j]) moved = true;
        next[cell.row][cell.col] = collapsed.line[j];
      }
      // collapse() reports exactly where merges landed, so no inference is
      // needed here. Indices are relative to the collapse direction.
      for (final index in collapsed.mergedAt) {
        merged.add(cells[index]);
      }
    }

    if (commit && moved) _grid = next;
    return MoveResult(moved: moved, gained: gained, merged: merged);
  }

  /// True when at least one direction would change the board.
  bool get hasMovesLeft {
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (_grid[r][c] == 0) return true;
        if (c + 1 < size && _grid[r][c] == _grid[r][c + 1]) return true;
        if (r + 1 < size && _grid[r][c] == _grid[r + 1][c]) return true;
      }
    }
    return false;
  }

  /// The highest tile currently on the board.
  int get maxTile {
    var best = 0;
    for (final row in _grid) {
      for (final value in row) {
        if (value > best) best = value;
      }
    }
    return best;
  }
}
