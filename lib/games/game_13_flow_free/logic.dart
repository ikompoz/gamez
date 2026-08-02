/// Pure Flow Free logic — no Flutter dependencies, deterministic when given
/// a seeded [Random].
library;

import 'dart:math';

/// A cell on the board.
typedef Cell = (int row, int col);

/// Board size and how many pairs to connect.
enum FlowLevel {
  easy(label: 'Easy', size: 5, pairs: 4),
  medium(label: 'Medium', size: 7, pairs: 5),
  hard(label: 'Hard', size: 9, pairs: 6);

  final String label;
  final int size;
  final int pairs;

  const FlowLevel({
    required this.label,
    required this.size,
    required this.pairs,
  });
}

/// A Flow Free puzzle: connect each pair of dots without crossing.
class FlowFreeGame {
  final FlowLevel level;
  final Random _random;

  /// The two endpoints of each colour, indexed by colour.
  late List<(Cell, Cell)> _endpoints;

  /// The path drawn for each colour, endpoint to endpoint. Empty when the
  /// colour is unconnected.
  late List<List<Cell>> _paths;

  int _moves = 0;

  FlowFreeGame({
    this.level = FlowLevel.medium,
    Random? random,
  }) : _random = random ?? Random() {
    newGame();
  }

  /// Builds a puzzle from explicit endpoints, for tests.
  FlowFreeGame.fromEndpoints(
    List<(Cell, Cell)> endpoints, {
    this.level = FlowLevel.medium,
    Random? random,
  }) : _random = random ?? Random() {
    _endpoints = List.of(endpoints);
    _paths = List.generate(endpoints.length, (_) => <Cell>[]);
  }

  int get size => level.size;
  int get colorCount => _endpoints.length;
  int get moves => _moves;

  List<(Cell, Cell)> get endpoints => List.unmodifiable(_endpoints);

  List<List<Cell>> get paths =>
      List.unmodifiable(_paths.map(List<Cell>.unmodifiable));

  /// Colours whose two dots are joined by a path.
  int get connectedCount =>
      _paths.where((path) => path.isNotEmpty).length;

  /// Cells covered by any path.
  int get filledCount {
    final covered = <Cell>{};
    for (final path in _paths) {
      covered.addAll(path);
    }
    return covered.length;
  }

  /// True when every pair is joined and every cell is used.
  ///
  /// Flow Free requires both: a board with all pairs joined but gaps left
  /// over is not solved.
  bool get isSolved =>
      connectedCount == colorCount && filledCount == size * size;

  /// Deals a fresh puzzle.
  void newGame() {
    _endpoints = _generate();
    _paths = List.generate(_endpoints.length, (_) => <Cell>[]);
    _moves = 0;
  }

  /// True when [cell] is an endpoint, returning its colour or null.
  int? endpointColorAt(Cell cell) {
    for (var color = 0; color < _endpoints.length; color++) {
      final (a, b) = _endpoints[color];
      if (a == cell || b == cell) return color;
    }
    return null;
  }

  /// The colour whose path covers [cell], or null.
  int? pathColorAt(Cell cell) {
    for (var color = 0; color < _paths.length; color++) {
      if (_paths[color].contains(cell)) return color;
    }
    return null;
  }

  /// True when [cell] is on the board.
  bool inBounds(Cell cell) {
    final (row, col) = cell;
    return row >= 0 && row < size && col >= 0 && col < size;
  }

  /// True when the two cells share an edge.
  static bool areAdjacent(Cell a, Cell b) {
    final dr = (a.$1 - b.$1).abs();
    final dc = (a.$2 - b.$2).abs();
    return dr + dc == 1;
  }

  /// Starts drawing [color] from one of its endpoints.
  ///
  /// Returns false when [cell] is not an endpoint of that colour.
  bool beginPath(int color, Cell cell) {
    if (color < 0 || color >= colorCount) return false;

    final (a, b) = _endpoints[color];
    if (cell != a && cell != b) return false;

    _paths[color] = [cell];
    return true;
  }

  /// Extends the current path of [color] to [cell].
  ///
  /// Handles the three cases a dragging finger produces: retreating back
  /// along the path, stepping to a neighbour, and everything else (refused).
  bool extendPath(int color, Cell cell) {
    if (color < 0 || color >= colorCount) return false;

    final path = _paths[color];
    if (path.isEmpty) return false;
    if (!inBounds(cell)) return false;
    if (path.last == cell) return true;

    // Dragging back over the path erases the tail, which is how players
    // correct a wrong turn without starting over.
    final existing = path.indexOf(cell);
    if (existing != -1) {
      _paths[color] = path.sublist(0, existing + 1);
      return true;
    }

    if (!areAdjacent(path.last, cell)) return false;

    // A path may not pass through another colour's endpoint.
    final endpointColor = endpointColorAt(cell);
    if (endpointColor != null && endpointColor != color) return false;

    // Crossing another colour's path truncates that path rather than being
    // refused: this is how the original game behaves, and refusing would
    // leave the player stuck.
    final occupant = pathColorAt(cell);
    if (occupant != null && occupant != color) {
      final other = _paths[occupant];
      _paths[occupant] = other.sublist(0, other.indexOf(cell));
      if (_paths[occupant].length < 2) _paths[occupant] = [];
    }

    _paths[color] = [...path, cell];
    return true;
  }

  /// Finishes the current drag for [color].
  ///
  /// A path that does not end on the colour's other endpoint is discarded,
  /// so a half-drawn line never counts as progress.
  void endPath(int color) {
    if (color < 0 || color >= colorCount) return;

    final path = _paths[color];
    if (path.length < 2) {
      _paths[color] = [];
      return;
    }

    final (a, b) = _endpoints[color];
    final joinsBoth = (path.first == a && path.last == b) ||
        (path.first == b && path.last == a);

    if (joinsBoth) {
      _moves++;
    } else {
      _paths[color] = [];
    }
  }

  /// Clears one colour's path.
  void clearPath(int color) {
    if (color < 0 || color >= colorCount) return;
    _paths[color] = [];
  }

  /// Clears every path.
  void clearAll() {
    _paths = List.generate(colorCount, (_) => <Cell>[]);
    _moves = 0;
  }

  // --- Generation -----------------------------------------------------

  /// Builds a puzzle by carving the board into connected snake-like regions,
  /// then using each region's two ends as a colour's endpoints.
  ///
  /// Because the regions tile the board exactly, a solution is guaranteed to
  /// exist and to fill every cell. The original shipped four hardcoded
  /// layouts, so the game was identical on every launch.
  List<(Cell, Cell)> _generate() {
    for (var attempt = 0; attempt < 60; attempt++) {
      final regions = _carveRegions();
      if (regions == null) continue;

      return [
        for (final region in regions) (region.first, region.last),
      ];
    }

    // Fall back to a trivially valid layout rather than looping forever.
    return [
      for (var i = 0; i < level.pairs && i < size; i++)
        ((i, 0), (i, size - 1)),
    ];
  }

  /// Partitions the whole board into [FlowLevel.pairs] connected paths.
  List<List<Cell>>? _carveRegions() {
    final unassigned = <Cell>{
      for (var r = 0; r < size; r++)
        for (var c = 0; c < size; c++) (r, c),
    };

    final regions = <List<Cell>>[];
    final target = level.pairs;

    for (var i = 0; i < target; i++) {
      if (unassigned.isEmpty) return null;

      // Last region takes whatever is left, so the board is fully covered.
      final isLast = i == target - 1;
      final start = _pickStart(unassigned);
      final region = _growRegion(
        start,
        unassigned,
        // Leave enough cells for the remaining regions to have two each.
        maxLength: isLast
            ? unassigned.length
            : unassigned.length - (target - i - 1) * 2,
      );

      // Every colour needs at least two cells for its two endpoints.
      if (region.length < 2) return null;
      regions.add(region);
    }

    // The regions must tile the board exactly for the puzzle to be solvable.
    if (unassigned.isNotEmpty) return null;
    return regions;
  }

  /// Picks a starting cell for the next region.
  ///
  /// Dead ends (a single free neighbour) must be consumed first or they get
  /// stranded, so they always win. Otherwise the choice is uniformly random:
  /// always taking the most-constrained cell made successive regions start
  /// beside each other, which crowded every endpoint into a corner of the
  /// board and left the rest of it visually empty.
  Cell _pickStart(Set<Cell> available) {
    final deadEnds = [
      for (final cell in available)
        if (_freeNeighbours(cell, available).length <= 1) cell,
    ];
    if (deadEnds.isNotEmpty) {
      return deadEnds[_random.nextInt(deadEnds.length)];
    }

    final candidates = available.toList();
    return candidates[_random.nextInt(candidates.length)];
  }

  List<Cell> _freeNeighbours(Cell cell, Set<Cell> available) {
    final (row, col) = cell;
    return [
      for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)])
        if (available.contains((row + dr, col + dc))) (row + dr, col + dc),
    ];
  }

  /// Walks a self-avoiding path from [start], consuming cells as it goes.
  List<Cell> _growRegion(
    Cell start,
    Set<Cell> available, {
    required int maxLength,
  }) {
    final region = <Cell>[start];
    available.remove(start);

    var current = start;
    while (region.length < maxLength) {
      final options = _freeNeighbours(current, available);
      if (options.isEmpty) break;

      // Prefer neighbours that would otherwise become isolated, so the walk
      // does not strand single cells behind it.
      options.sort((a, b) =>
          _freeNeighbours(a, available).length -
          _freeNeighbours(b, available).length);

      final fewest = _freeNeighbours(options.first, available).length;
      final tied =
          options.where((o) => _freeNeighbours(o, available).length == fewest);
      final next = tied.elementAt(_random.nextInt(tied.length));

      region.add(next);
      available.remove(next);
      current = next;
    }

    return region;
  }
}
