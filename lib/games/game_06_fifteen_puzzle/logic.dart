/// Pure 15 Puzzle logic — no Flutter dependencies, deterministic when given a
/// seeded [Random].
///
/// Shared by game 06 (4x4) and game 22 (3x3), which differ only in board size.
library;

import 'dart:math';

/// A sliding tile puzzle. 0 represents the blank.
class SlidingPuzzle {
  /// Board edge length. 4 for the 15 Puzzle, 3 for the 8 Puzzle.
  final int size;

  final Random _random;

  late List<int> _tiles;
  int _moves = 0;

  SlidingPuzzle({
    this.size = 4,
    Random? random,
  })  : assert(size >= 2, 'a sliding puzzle must be at least 2x2'),
        _random = random ?? Random() {
    newGame();
  }

  /// Builds a puzzle from an explicit layout, for tests and saved games.
  SlidingPuzzle.fromTiles(
    List<int> tiles, {
    int moves = 0,
    Random? random,
  })  : size = sqrt(tiles.length).round(),
        _random = random ?? Random() {
    _tiles = List<int>.from(tiles);
    _moves = moves;
  }

  /// Tiles in row-major order; 0 is the blank.
  List<int> get tiles => List.unmodifiable(_tiles);

  int get moves => _moves;
  int get cellCount => size * size;

  /// Index of the blank.
  int get blankIndex => _tiles.indexOf(0);

  /// True when every tile is in its home position.
  bool get isSolved {
    for (var i = 0; i < cellCount - 1; i++) {
      if (_tiles[i] != i + 1) return false;
    }
    // The blank must end up last.
    return _tiles.last == 0;
  }

  /// Deals a fresh, solvable puzzle.
  void newGame() {
    _moves = 0;
    do {
      _tiles = List.generate(cellCount, (i) => i)..shuffle(_random);
      // A shuffle that happens to be solved would end the game immediately.
    } while (!isSolvableLayout(_tiles, size) || isSolved);
  }

  /// Whether [tiles] can be solved by legal moves.
  ///
  /// Exactly half of all random permutations are unsolvable, so this check is
  /// what stops the game dealing an impossible board.
  static bool isSolvableLayout(List<int> tiles, int size) {
    var inversions = 0;
    for (var i = 0; i < tiles.length; i++) {
      if (tiles[i] == 0) continue;
      for (var j = i + 1; j < tiles.length; j++) {
        if (tiles[j] == 0) continue;
        if (tiles[i] > tiles[j]) inversions++;
      }
    }

    // Odd boards: solvable when the inversion count is even.
    if (size.isOdd) return inversions.isEven;

    // Even boards: parity also depends on the blank's row, counted from the
    // bottom.
    final blankRow = tiles.indexOf(0) ~/ size;
    final blankFromBottom = size - blankRow;
    return blankFromBottom.isOdd ? inversions.isEven : inversions.isOdd;
  }

  /// Index distance between successive cells when sliding toward [index].
  ///
  /// Returns null when [index] shares neither a row nor a column with the
  /// blank, which is not a legal move.
  int? _stepToward(int index) {
    if (index < 0 || index >= cellCount) return null;

    final blank = blankIndex;
    if (index == blank) return null;

    final row = index ~/ size;
    final col = index % size;
    final blankRow = blank ~/ size;
    final blankCol = blank % size;

    if (row == blankRow) return col < blankCol ? 1 : -1;
    if (col == blankCol) return row < blankRow ? size : -size;
    return null;
  }

  /// Indices that would move if [index] were tapped.
  ///
  /// A tap slides every tile between the tapped cell and the blank, so a whole
  /// row or column segment can move at once.
  List<int> tilesMovedBy(int index) {
    final step = _stepToward(index);
    if (step == null) return const [];

    final moved = <int>[];
    var cursor = blankIndex;
    while (cursor != index) {
      cursor -= step;
      moved.add(cursor);
    }
    return moved;
  }

  /// True when tapping [index] would move at least one tile.
  bool canMove(int index) => _stepToward(index) != null;

  /// Slides the tile (or row/column segment) at [index] toward the blank.
  ///
  /// Returns the indices that moved, empty when the tap was not a legal move.
  List<int> move(int index) {
    if (isSolved) return const [];

    final step = _stepToward(index);
    if (step == null) return const [];

    final moved = tilesMovedBy(index);
    var cursor = blankIndex;
    while (cursor != index) {
      final next = cursor - step;
      _tiles[cursor] = _tiles[next];
      cursor = next;
    }
    _tiles[index] = 0;
    _moves++;

    return moved;
  }

  /// Row and column of [index], for rendering and semantics.
  (int row, int col) positionOf(int index) => (index ~/ size, index % size);

  /// Where tile [value] should end up. The blank belongs last.
  int homeIndexOf(int value) => value == 0 ? cellCount - 1 : value - 1;

  /// True when the tile at [index] is already home.
  bool isHome(int index) => homeIndexOf(_tiles[index]) == index;

  /// Tiles currently in their home position, for progress feedback.
  int get tilesHome {
    var count = 0;
    for (var i = 0; i < cellCount; i++) {
      if (_tiles[i] != 0 && isHome(i)) count++;
    }
    return count;
  }
}
