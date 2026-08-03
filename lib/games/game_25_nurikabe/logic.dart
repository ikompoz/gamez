/// Pure Nurikabe logic — no Flutter dependencies, deterministic when given
/// a seeded [Random].
library;

import 'dart:math';

/// A cell on the board.
typedef Cell = (int row, int col);

/// What the player has painted a cell.
enum CellState {
  /// Undecided.
  unknown,

  /// Painted black — part of the wall of water.
  sea,

  /// Marked white — part of an island.
  island,
}

/// Why a board is not finished.
enum NurikabeViolation {
  /// An island is the wrong size, or holds no clue, or holds two.
  badIsland,

  /// The sea is split into more than one region.
  seaSplit,

  /// A 2×2 block is entirely sea.
  seaPool,

  /// Some cell has not been decided yet.
  incomplete,
}

/// Board size.
///
/// Capped at 6×6. A 7×7 took up to 7.3s to deal and still failed outright
/// on some seeds: random island growth rarely leaves a sea that is both
/// connected and free of 2×2 pools, and the odds get worse as the board
/// grows. Two reliable sizes beat three where one crashes.
enum NurikabeLevel {
  easy(label: 'Easy', size: 5),
  medium(label: 'Medium', size: 6);

  final String label;
  final int size;

  const NurikabeLevel({required this.label, required this.size});
}

/// A Nurikabe puzzle.
///
/// Divide the grid into a single connected sea and white islands. Each
/// island contains exactly one number, which is its size, and the sea holds
/// no 2×2 block.
class NurikabeGame {
  final NurikabeLevel level;
  final Random _random;

  /// Board edge length.
  ///
  /// Held separately rather than read from the grid, because generation
  /// needs the size before the grid exists.
  late final int size;

  /// Island sizes, by the cell carrying the number.
  late Map<Cell, int> _clues;

  /// Cells that are sea in the answer.
  late Set<Cell> _solutionSea;

  final Map<Cell, CellState> _states = {};

  NurikabeGame({this.level = NurikabeLevel.easy, Random? random})
    : _random = random ?? Random() {
    size = level.size;
    newGame();
  }

  /// Builds a board from an explicit puzzle, for tests.
  ///
  /// The parameter is named `boardSize` rather than `size` because [size] is
  /// `late final` and assigned in the body; an initialising formal cannot be
  /// used for it.
  NurikabeGame.fromClues({
    required int boardSize,
    required Map<Cell, int> clues,
    Set<Cell> solutionSea = const {},
    this.level = NurikabeLevel.easy,
    Random? random,
  }) : _random = random ?? Random() {
    size = boardSize;
    _clues = Map.of(clues);
    _solutionSea = Set.of(solutionSea);
  }

  Map<Cell, int> get clues => Map.unmodifiable(_clues);

  Set<Cell> get solutionSea => Set.unmodifiable(_solutionSea);

  /// True when [cell] carries a number.
  bool isClue(Cell cell) => _clues.containsKey(cell);

  int? clueAt(Cell cell) => _clues[cell];

  /// What the player has painted [cell].
  ///
  /// A clue cell is always island — it is part of the island it numbers.
  CellState stateAt(Cell cell) {
    if (isClue(cell)) return CellState.island;
    return _states[cell] ?? CellState.unknown;
  }

  bool inBounds(Cell cell) {
    final (row, col) = cell;
    return row >= 0 && row < size && col >= 0 && col < size;
  }

  /// Cells the player has painted sea.
  Set<Cell> get seaCells => {
    for (var r = 0; r < size; r++)
      for (var c = 0; c < size; c++)
        if (stateAt((r, c)) == CellState.sea) (r, c),
  };

  /// How many cells are still undecided.
  int get unknownCount {
    var count = 0;
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (stateAt((r, c)) == CellState.unknown) count++;
      }
    }
    return count;
  }

  /// Total cells that must end up sea.
  int get requiredSea => size * size - _clues.values.fold(0, (a, b) => a + b);

  /// Cycles a cell: unknown → sea → island → unknown.
  ///
  /// Clue cells are fixed; they cannot be painted.
  bool cycle(Cell cell) {
    if (!inBounds(cell) || isClue(cell)) return false;

    _states[cell] = switch (stateAt(cell)) {
      CellState.unknown => CellState.sea,
      CellState.sea => CellState.island,
      CellState.island => CellState.unknown,
    };
    return true;
  }

  /// Sets a cell directly. Clue cells are fixed.
  bool setState(Cell cell, CellState state) {
    if (!inBounds(cell) || isClue(cell)) return false;
    _states[cell] = state;
    return true;
  }

  void clear() => _states.clear();

  /// Paints the answer.
  void revealSolution() {
    _states.clear();
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (isClue((r, c))) continue;
        _states[(r, c)] = _solutionSea.contains((r, c))
            ? CellState.sea
            : CellState.island;
      }
    }
  }

  /// A cell that should be sea but is not, or null when none remain.
  Cell? hint() {
    for (final cell in _solutionSea) {
      if (stateAt(cell) != CellState.sea) return cell;
    }
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (isClue((r, c))) continue;
        if (_solutionSea.contains((r, c))) continue;
        if (stateAt((r, c)) != CellState.island) return (r, c);
      }
    }
    return null;
  }

  /// Applies one hint.
  bool applyHint() {
    final cell = hint();
    if (cell == null) return false;

    _states[cell] = _solutionSea.contains(cell)
        ? CellState.sea
        : CellState.island;
    return true;
  }

  /// True when the painting satisfies every rule.
  ///
  /// Judged against the rules rather than the stored answer. The shipped
  /// board compared cell-by-cell against an answer that was itself illegal:
  /// its sea was split in two.
  bool get isSolved => violations().isEmpty;

  /// Which rules the current painting breaks.
  Set<NurikabeViolation> violations() {
    final result = <NurikabeViolation>{};

    if (unknownCount > 0) result.add(NurikabeViolation.incomplete);

    final sea = seaCells;

    // No 2x2 block entirely sea.
    for (var r = 0; r + 1 < size; r++) {
      for (var c = 0; c + 1 < size; c++) {
        if (sea.contains((r, c)) &&
            sea.contains((r, c + 1)) &&
            sea.contains((r + 1, c)) &&
            sea.contains((r + 1, c + 1))) {
          result.add(NurikabeViolation.seaPool);
        }
      }
    }

    // The sea must be one connected region.
    if (sea.isNotEmpty && !_connected(sea)) {
      result.add(NurikabeViolation.seaSplit);
    }

    // Each island holds exactly one clue and matches its size. Only checked
    // once the board is complete: a part-painted island is not yet wrong.
    if (unknownCount == 0) {
      final islandCells = <Cell>{
        for (var r = 0; r < size; r++)
          for (var c = 0; c < size; c++)
            if (stateAt((r, c)) == CellState.island) (r, c),
      };

      final visited = <Cell>{};
      for (final cell in islandCells) {
        if (visited.contains(cell)) continue;

        final region = _region(cell, islandCells);
        visited.addAll(region);

        final numbers = region.where(isClue).map((c) => _clues[c]!).toList();
        if (numbers.length != 1 || numbers.first != region.length) {
          result.add(NurikabeViolation.badIsland);
          break;
        }
      }
    }

    return result;
  }

  /// The connected region containing [start] within [cells].
  Set<Cell> _region(Cell start, Set<Cell> cells) {
    final seen = <Cell>{start};
    final stack = <Cell>[start];

    while (stack.isNotEmpty) {
      final cell = stack.removeLast();
      for (final next in _orthogonal(cell)) {
        if (!cells.contains(next) || !seen.add(next)) continue;
        stack.add(next);
      }
    }
    return seen;
  }

  bool _connected(Set<Cell> cells) =>
      cells.isEmpty || _region(cells.first, cells).length == cells.length;

  Iterable<Cell> _orthogonal(Cell cell) sync* {
    final (row, col) = cell;
    for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
      final next = (row + dr, col + dc);
      if (inBounds(next)) yield next;
    }
  }

  /// True when [cell] is part of a 2×2 sea block, which is always wrong.
  bool isConflictAt(Cell cell) {
    if (stateAt(cell) != CellState.sea) return false;

    final sea = seaCells;
    final (row, col) = cell;

    for (final (dr, dc) in const [(-1, -1), (-1, 0), (0, -1), (0, 0)]) {
      final r = row + dr;
      final c = col + dc;
      if (r < 0 || c < 0 || r + 1 >= size || c + 1 >= size) continue;

      if (sea.contains((r, c)) &&
          sea.contains((r, c + 1)) &&
          sea.contains((r + 1, c)) &&
          sea.contains((r + 1, c + 1))) {
        return true;
      }
    }
    return false;
  }

  /// Deals a fresh puzzle with a unique solution.
  void newGame() {
    _states.clear();

    // Most attempts are rejected because random island growth leaves a sea
    // that is split or contains a 2x2 pool. Each attempt is cheap, so the
    // budget is large rather than the layout being cleverer.
    for (var attempt = 0; attempt < 20000; attempt++) {
      if (_tryGenerate()) return;
    }

    throw StateError('could not generate a ${size}x$size board');
  }

  /// Builds a board by growing islands first, then reading the clues off.
  ///
  /// Working backwards from a legal layout guarantees a valid answer exists
  /// — which is exactly what the shipped board lacked.
  bool _tryGenerate() {
    final islands = _growIslands();
    if (islands == null) return false;

    final islandCells = <Cell>{for (final island in islands) ...island};
    final sea = <Cell>{
      for (var r = 0; r < size; r++)
        for (var c = 0; c < size; c++)
          if (!islandCells.contains((r, c))) (r, c),
    };

    // The sea must itself be legal, or no player could ever reach it.
    if (sea.isEmpty || !_connected(sea)) return false;
    if (_hasPool(sea)) return false;

    // One clue per island, placed on a random cell of it.
    final clues = <Cell, int>{};
    for (final island in islands) {
      final list = island.toList()..shuffle(_random);
      clues[list.first] = island.length;
    }

    _clues = clues;
    _solutionSea = sea;

    // A Nurikabe with two answers cannot be deduced, only guessed at.
    return countSolutions(limit: 2) == 1;
  }

  /// Grows a few disjoint, non-touching islands.
  List<Set<Cell>>? _growIslands() {
    final islands = <Set<Cell>>[];
    final taken = <Cell>{};

    // Roughly two-fifths of the board is island, which is typical for
    // published Nurikabe.
    final targetCells = max(3, (size * size * 0.4).round());
    var placed = 0;

    final starts = <Cell>[
      for (var r = 0; r < size; r++)
        for (var c = 0; c < size; c++) (r, c),
    ]..shuffle(_random);

    for (final start in starts) {
      if (placed >= targetCells) break;
      // Islands may not touch, so a seed needs a clear neighbourhood.
      if (taken.contains(start)) continue;
      if (_orthogonal(start).any(taken.contains)) continue;

      final wanted = min(1 + _random.nextInt(4), targetCells - placed);

      final island = <Cell>{start};
      while (island.length < wanted) {
        final frontier = <Cell>[
          for (final cell in island)
            for (final next in _orthogonal(cell))
              if (!island.contains(next) &&
                  !taken.contains(next) &&
                  // Growing next to another island would merge them.
                  !_orthogonal(
                    next,
                  ).any((n) => taken.contains(n) && !island.contains(n)))
                next,
        ];
        if (frontier.isEmpty) break;
        island.add(frontier[_random.nextInt(frontier.length)]);
      }

      islands.add(island);
      taken.addAll(island);
      placed += island.length;
    }

    return islands.length >= 2 ? islands : null;
  }

  bool _hasPool(Set<Cell> sea) {
    for (var r = 0; r + 1 < size; r++) {
      for (var c = 0; c + 1 < size; c++) {
        if (sea.contains((r, c)) &&
            sea.contains((r, c + 1)) &&
            sea.contains((r + 1, c)) &&
            sea.contains((r + 1, c + 1))) {
          return true;
        }
      }
    }
    return false;
  }

  /// True when the partial painting has already ruined an island.
  ///
  /// Two clues joined by decided island cells can never be separated again,
  /// and a region that already exceeds its clue can only grow. Catching
  /// these as the search descends is what keeps it from being exponential —
  /// checking only at the leaves made a 5×5 take minutes.
  bool _islandsAlreadyBroken(Map<Cell, bool> assignment) {
    final decidedIsland = <Cell>{
      for (var r = 0; r < size; r++)
        for (var c = 0; c < size; c++)
          if (isClue((r, c)) || assignment[(r, c)] == false) (r, c),
    };

    final visited = <Cell>{};
    for (final cell in decidedIsland) {
      if (visited.contains(cell)) continue;

      final region = _region(cell, decidedIsland);
      visited.addAll(region);

      final numbers = region.where(isClue).map((c) => _clues[c]!).toList();

      // Two numbers in one region is unfixable.
      if (numbers.length > 1) return true;

      // A region bigger than its number is unfixable; it only ever grows.
      if (numbers.length == 1 && region.length > numbers.first) return true;

      // A numbered region that cannot reach its size, because everything
      // around it is already decided sea, is also dead.
      if (numbers.length == 1 && region.length < numbers.first) {
        final canGrow = region.any(
          (c) => _orthogonal(c).any((n) => !isClue(n) && assignment[n] == null),
        );
        if (!canGrow) return true;
      }
    }
    return false;
  }

  /// Counts legal solutions, stopping at [limit].
  ///
  /// Exposed so the tests can prove every dealt board has exactly one
  /// answer, and to check the old hardcoded board.
  int countSolutions({int limit = 2}) {
    final cells = <Cell>[
      for (var r = 0; r < size; r++)
        for (var c = 0; c < size; c++)
          if (!isClue((r, c))) (r, c),
    ];

    final assignment = <Cell, bool>{}; // true = sea
    var found = 0;

    /// True when a 2x2 sea block is already complete around [cell].
    bool makesPool(Cell cell) {
      final (row, col) = cell;
      for (final (dr, dc) in const [(-1, -1), (-1, 0), (0, -1), (0, 0)]) {
        final r = row + dr;
        final c = col + dc;
        if (r < 0 || c < 0 || r + 1 >= size || c + 1 >= size) continue;

        var all = true;
        for (final p in [(r, c), (r, c + 1), (r + 1, c), (r + 1, c + 1)]) {
          if (isClue(p) || assignment[p] != true) {
            all = false;
            break;
          }
        }
        if (all) return true;
      }
      return false;
    }

    void search(int index) {
      if (found >= limit) return;

      if (index == cells.length) {
        final sea = <Cell>{
          for (final entry in assignment.entries)
            if (entry.value) entry.key,
        };
        final island = <Cell>{
          for (var r = 0; r < size; r++)
            for (var c = 0; c < size; c++)
              if (isClue((r, c)) || assignment[(r, c)] == false) (r, c),
        };

        if (sea.isEmpty || !_connected(sea)) return;

        final visited = <Cell>{};
        for (final cell in island) {
          if (visited.contains(cell)) continue;
          final region = _region(cell, island);
          visited.addAll(region);

          final numbers = region.where(isClue).map((c) => _clues[c]!).toList();
          if (numbers.length != 1 || numbers.first != region.length) return;
        }

        found++;
        return;
      }

      final cell = cells[index];

      // Sea, unless that completes a 2x2 pool.
      assignment[cell] = true;
      if (!makesPool(cell) && !_islandsAlreadyBroken(assignment)) {
        search(index + 1);
      }
      if (found >= limit) {
        assignment.remove(cell);
        return;
      }

      // Or island.
      assignment[cell] = false;
      if (!_islandsAlreadyBroken(assignment)) search(index + 1);
      assignment.remove(cell);
    }

    search(0);
    return found;
  }
}
