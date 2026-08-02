/// Pure Pipes logic — no Flutter dependencies, deterministic when given a
/// seeded [Random].
library;

import 'dart:math';

/// A cell on the board.
typedef Cell = (int row, int col);

/// Board size.
enum PipesLevel {
  easy(label: 'Easy', size: 5),
  medium(label: 'Medium', size: 7),
  hard(label: 'Hard', size: 9);

  final String label;
  final int size;

  const PipesLevel({required this.label, required this.size});
}

/// Edge directions, clockwise from north.
///
/// Encoded as bit flags so a tile's open sides are a single integer, which
/// makes rotation a bit-rotate and connection a bitwise AND.
abstract final class Dir {
  static const int north = 1;
  static const int east = 2;
  static const int south = 4;
  static const int west = 8;

  static const List<int> all = [north, east, south, west];

  /// Row/column delta for a direction.
  static (int, int) delta(int dir) => switch (dir) {
        north => (-1, 0),
        east => (0, 1),
        south => (1, 0),
        _ => (0, -1),
      };

  /// The direction facing back the other way.
  static int opposite(int dir) => switch (dir) {
        north => south,
        south => north,
        east => west,
        _ => east,
      };

  /// Rotates a mask one quarter-turn clockwise.
  ///
  /// North becomes east and so on; west wraps back to north, which is why
  /// the shift is masked to four bits.
  static int rotate(int mask) => ((mask << 1) | (mask >> 3)) & 0xF;
}

/// A Pipes puzzle: rotate every tile so all pipes join into one network.
class PipesGame {
  final PipesLevel level;
  final Random _random;

  /// Board edge length.
  ///
  /// Held separately rather than read from [_tiles], because generation needs
  /// the size before the tile grid exists.
  late final int size;

  /// Open sides of each tile, as a [Dir] bit mask.
  late List<List<int>> _tiles;

  /// The solved orientation, kept so a hint can be offered.
  late List<List<int>> _solution;

  int _rotations = 0;

  PipesGame({
    this.level = PipesLevel.medium,
    Random? random,
  }) : _random = random ?? Random() {
    size = level.size;
    newGame();
  }

  /// Builds a board from explicit masks, for tests.
  PipesGame.fromMasks(
    List<List<int>> tiles, {
    this.level = PipesLevel.easy,
    Random? random,
  }) : _random = random ?? Random() {
    size = tiles.length;
    _tiles = [for (final row in tiles) List<int>.from(row)];
    _solution = [for (final row in tiles) List<int>.from(row)];
  }

  int get rotations => _rotations;

  /// Open sides of every tile.
  List<List<int>> get tiles => List.unmodifiable(
        _tiles.map(List<int>.unmodifiable),
      );

  /// The source tile, from which water flows.
  Cell get source => (0, 0);

  /// Open sides of the tile at [cell].
  int maskAt(Cell cell) => _tiles[cell.$1][cell.$2];

  bool inBounds(Cell cell) {
    final (row, col) = cell;
    return row >= 0 && row < size && col >= 0 && col < size;
  }

  /// True when the tile at [cell] is open toward [dir].
  bool isOpen(Cell cell, int dir) => _tiles[cell.$1][cell.$2] & dir != 0;

  /// True when two adjacent tiles both open toward each other.
  bool areConnected(Cell a, Cell b) {
    for (final dir in Dir.all) {
      final (dr, dc) = Dir.delta(dir);
      if ((a.$1 + dr, a.$2 + dc) != b) continue;
      return isOpen(a, dir) && isOpen(b, Dir.opposite(dir));
    }
    return false;
  }

  /// Tiles reachable from the source through joined pipes.
  Set<Cell> get filledCells {
    final filled = <Cell>{source};
    final queue = <Cell>[source];

    while (queue.isNotEmpty) {
      final cell = queue.removeLast();

      for (final dir in Dir.all) {
        if (!isOpen(cell, dir)) continue;

        final (dr, dc) = Dir.delta(dir);
        final next = (cell.$1 + dr, cell.$2 + dc);
        if (!inBounds(next) || filled.contains(next)) continue;
        if (!isOpen(next, Dir.opposite(dir))) continue;

        filled.add(next);
        queue.add(next);
      }
    }
    return filled;
  }

  /// True when every tile is fed from the source and no pipe points off the
  /// board or into a closed neighbour.
  bool get isSolved {
    if (filledCells.length != size * size) return false;

    // A pipe pointing at nothing is a leak, even if everything is reachable.
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        for (final dir in Dir.all) {
          if (!isOpen((r, c), dir)) continue;

          final (dr, dc) = Dir.delta(dir);
          final next = (r + dr, c + dc);
          if (!inBounds(next)) return false;
          if (!isOpen(next, Dir.opposite(dir))) return false;
        }
      }
    }
    return true;
  }

  /// Fraction of tiles currently fed, 0 to 1.
  double get progress => filledCells.length / (size * size);

  /// Rotates the tile at [cell] one quarter-turn clockwise.
  bool rotate(Cell cell) {
    if (isSolved || !inBounds(cell)) return false;

    _tiles[cell.$1][cell.$2] = Dir.rotate(_tiles[cell.$1][cell.$2]);
    _rotations++;
    return true;
  }

  /// True when the tile at [cell] is already in its solved orientation.
  bool isAligned(Cell cell) =>
      _tiles[cell.$1][cell.$2] == _solution[cell.$1][cell.$2];

  /// A tile that is not yet aligned, or null when the board is done.
  ///
  /// Derived from the stored solution rather than by solving: the puzzle is
  /// generated from a spanning tree, so the answer is known.
  Cell? hint() {
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (!isAligned((r, c))) return (r, c);
      }
    }
    return null;
  }

  /// Rotates one misaligned tile into place.
  bool applyHint() {
    final cell = hint();
    if (cell == null) return false;

    // Turn until it matches rather than assigning, so the rotation count
    // reflects the work a player would have done.
    while (!isAligned(cell)) {
      _tiles[cell.$1][cell.$2] = Dir.rotate(_tiles[cell.$1][cell.$2]);
      _rotations++;
    }
    return true;
  }

  /// Generates a fresh puzzle and scrambles it.
  void newGame() {
    _solution = _buildSpanningTree();
    _tiles = [for (final row in _solution) List<int>.from(row)];
    _scramble();
    _rotations = 0;
  }

  /// Builds a random spanning tree over the whole board.
  ///
  /// Every tile ends up connected to exactly one network with no loops, so
  /// the puzzle always has a solution and no tile is decorative. The
  /// original generator laid a single path and filled the rest with junk
  /// tiles that connected to nothing.
  List<List<int>> _buildSpanningTree() {
    final masks = List.generate(size, (_) => List.filled(size, 0));
    final visited = <Cell>{source};
    // Frontier of (from, direction) edges that would reach a new cell.
    final frontier = <(Cell, int)>[];

    void addFrontier(Cell cell) {
      for (final dir in Dir.all) {
        final (dr, dc) = Dir.delta(dir);
        final next = (cell.$1 + dr, cell.$2 + dc);
        if (inBounds(next) && !visited.contains(next)) {
          frontier.add((cell, dir));
        }
      }
    }

    addFrontier(source);

    while (frontier.isNotEmpty) {
      // Random edge selection gives varied, organic-looking layouts.
      final index = _random.nextInt(frontier.length);
      final (from, dir) = frontier.removeAt(index);

      final (dr, dc) = Dir.delta(dir);
      final to = (from.$1 + dr, from.$2 + dc);
      if (visited.contains(to)) continue;

      masks[from.$1][from.$2] |= dir;
      masks[to.$1][to.$2] |= Dir.opposite(dir);
      visited.add(to);
      addFrontier(to);
    }

    return masks;
  }

  /// Turns tiles at random, guaranteeing the board does not start solved.
  void _scramble() {
    for (var attempt = 0; attempt < 20; attempt++) {
      for (var r = 0; r < size; r++) {
        for (var c = 0; c < size; c++) {
          final turns = _random.nextInt(4);
          for (var i = 0; i < turns; i++) {
            _tiles[r][c] = Dir.rotate(_tiles[r][c]);
          }
        }
      }
      if (!isSolved) return;
    }

    // Vanishingly unlikely, but never hand out a pre-solved board.
    _tiles[0][0] = Dir.rotate(_tiles[0][0]);
  }
}
