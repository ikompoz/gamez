/// Pure KenKen logic — no Flutter dependencies, deterministic when given a
/// seeded [Random].
library;

import 'dart:math';

/// A cell on the board.
typedef Cell = (int row, int col);

/// The arithmetic a cage demands.
enum CageOp {
  /// A single cell, which simply holds the target.
  given('='),

  add('+'),

  /// The difference of two cells, either way round.
  subtract('−'),

  multiply('×'),

  /// The quotient of two cells, either way round.
  divide('÷');

  /// The symbol shown to the player.
  final String symbol;

  const CageOp(this.symbol);
}

/// A group of cells sharing one arithmetic constraint.
class Cage {
  final List<Cell> cells;
  final int target;
  final CageOp op;

  Cage({
    required List<Cell> cells,
    required this.target,
    required this.op,
  }) : cells = List.unmodifiable(cells);

  int get size => cells.length;

  /// The label printed in the cage's top-left cell.
  String get label => op == CageOp.given ? '$target' : '$target${op.symbol}';

  /// True when [values] satisfy this cage.
  ///
  /// Subtraction and division do not care about order — a cage of 3 and 1
  /// reads as 2− either way round.
  bool isSatisfiedBy(List<int> values) {
    if (values.length != cells.length) return false;

    switch (op) {
      case CageOp.given:
        return values.length == 1 && values.first == target;
      case CageOp.add:
        return values.fold(0, (a, b) => a + b) == target;
      case CageOp.multiply:
        return values.fold(1, (a, b) => a * b) == target;
      case CageOp.subtract:
        if (values.length != 2) return false;
        return (values[0] - values[1]).abs() == target;
      case CageOp.divide:
        if (values.length != 2) return false;
        final hi = max(values[0], values[1]);
        final lo = min(values[0], values[1]);
        return lo != 0 && hi % lo == 0 && hi ~/ lo == target;
    }
  }
}

/// Board size.
enum KenKenLevel {
  easy(label: 'Easy', size: 4),
  medium(label: 'Medium', size: 5),
  hard(label: 'Hard', size: 6);

  final String label;
  final int size;

  const KenKenLevel({required this.label, required this.size});
}

/// A KenKen puzzle.
///
/// Fill the grid so every row and column holds 1..n once each, and every
/// cage's cells produce its target under its operator.
class KenKenGame {
  final KenKenLevel level;
  final Random _random;

  /// Board edge length.
  ///
  /// Held separately rather than read from the grid, because generation
  /// needs the size before the grid exists.
  late final int size;

  late List<List<int>> _solution;
  late List<Cage> _cages;

  /// Which cage each cell belongs to.
  late Map<Cell, int> _cageOf;

  final Map<Cell, int> _entries = {};

  KenKenGame({
    this.level = KenKenLevel.easy,
    Random? random,
  }) : _random = random ?? Random() {
    size = level.size;
    newGame();
  }

  /// Builds a puzzle from an explicit board, for tests.
  KenKenGame.fromBoard({
    required List<List<int>> solution,
    required List<Cage> cages,
    this.level = KenKenLevel.easy,
    Random? random,
  }) : _random = random ?? Random() {
    size = solution.length;
    _solution = [for (final row in solution) List<int>.from(row)];
    _cages = List.of(cages);
    _cageOf = _buildCageMap();
  }

  List<List<int>> get solution =>
      List.unmodifiable(_solution.map(List<int>.unmodifiable));

  List<Cage> get cages => List.unmodifiable(_cages);

  int solutionAt(Cell cell) => _solution[cell.$1][cell.$2];

  /// The player's digit at [cell], or null.
  int? entryAt(Cell cell) => _entries[cell];

  /// The cage containing [cell].
  Cage cageAt(Cell cell) => _cages[_cageOf[cell]!];

  /// True when [cell] is the top-left cell of its cage, which is where the
  /// label is printed.
  bool isCageAnchor(Cell cell) {
    final cage = cageAt(cell);
    final anchor = cage.cells.reduce(
      (a, b) => (a.$1 < b.$1 || (a.$1 == b.$1 && a.$2 < b.$2)) ? a : b,
    );
    return anchor == cell;
  }

  /// True when [cell] and [other] are in different cages, so a heavy border
  /// belongs between them.
  bool isCageBoundary(Cell cell, Cell other) {
    if (!inBounds(other)) return true;
    return _cageOf[cell] != _cageOf[other];
  }

  bool inBounds(Cell cell) {
    final (row, col) = cell;
    return row >= 0 && row < size && col >= 0 && col < size;
  }

  int get filledCount => _entries.length;

  int get cellCount => size * size;

  /// Writes [digit] into [cell]; pass null to clear it.
  bool enter(Cell cell, int? digit) {
    if (!inBounds(cell)) return false;
    if (digit != null && (digit < 1 || digit > size)) return false;

    if (digit == null) {
      _entries.remove(cell);
    } else {
      _entries[cell] = digit;
    }
    return true;
  }

  void clear() => _entries.clear();

  /// Fills the answer.
  void revealSolution() {
    _entries.clear();
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        _entries[(r, c)] = _solution[r][c];
      }
    }
  }

  /// A cell the player has not filled correctly, or null when none remain.
  Cell? hint() {
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (_entries[(r, c)] != _solution[r][c]) return (r, c);
      }
    }
    return null;
  }

  /// Applies one hint.
  bool applyHint() {
    final cell = hint();
    if (cell == null) return false;

    _entries[cell] = solutionAt(cell);
    return true;
  }

  /// True when the grid is a full Latin square satisfying every cage.
  ///
  /// Judged against the rules rather than the stored answer, so any legal
  /// filling counts. The shipped board had two answers and accepted only
  /// one of them.
  bool get isSolved {
    if (_entries.length != cellCount) return false;

    for (var i = 0; i < size; i++) {
      final row = <int>{};
      final col = <int>{};
      for (var j = 0; j < size; j++) {
        row.add(_entries[(i, j)]!);
        col.add(_entries[(j, i)]!);
      }
      if (row.length != size || col.length != size) return false;
    }

    for (final cage in _cages) {
      final values = [for (final cell in cage.cells) _entries[cell]!];
      if (!cage.isSatisfiedBy(values)) return false;
    }
    return true;
  }

  /// True when [cell] repeats a digit in its row or column.
  bool isConflictAt(Cell cell) {
    final digit = _entries[cell];
    if (digit == null) return false;

    final (row, col) = cell;
    for (var i = 0; i < size; i++) {
      if (i != col && _entries[(row, i)] == digit) return true;
      if (i != row && _entries[(i, col)] == digit) return true;
    }
    return false;
  }

  /// True when a cage is full and its arithmetic is wrong.
  ///
  /// A part-filled cage is never an error — the player is still working.
  bool isCageBroken(Cage cage) {
    final values = <int>[];
    for (final cell in cage.cells) {
      final value = _entries[cell];
      if (value == null) return false;
      values.add(value);
    }
    return !cage.isSatisfiedBy(values);
  }

  /// True when a cage is full and correct.
  bool isCageSatisfied(Cage cage) {
    final values = <int>[];
    for (final cell in cage.cells) {
      final value = _entries[cell];
      if (value == null) return false;
      values.add(value);
    }
    return cage.isSatisfiedBy(values);
  }

  /// Deals a fresh puzzle with a unique solution.
  void newGame() {
    _entries.clear();

    for (var attempt = 0; attempt < 3000; attempt++) {
      if (_tryGenerate()) return;
    }

    throw StateError('could not generate a ${size}x$size board');
  }

  /// Builds a Latin square, carves it into cages, then reads the targets
  /// off it.
  ///
  /// Generating from a filled grid guarantees an answer exists; the
  /// uniqueness check is what makes it deducible rather than a guess.
  bool _tryGenerate() {
    _solution = _randomLatinSquare();
    _cages = _carveCages();
    _cageOf = _buildCageMap();

    return countSolutions(limit: 2) == 1;
  }

  /// A random Latin square of 1..n.
  List<List<int>> _randomLatinSquare() {
    // Start from a cyclic square, then shuffle rows, columns and the digit
    // labels — all three preserve the Latin property.
    final base = [
      for (var r = 0; r < size; r++)
        [for (var c = 0; c < size; c++) (r + c) % size + 1],
    ];

    final rowOrder = [for (var i = 0; i < size; i++) i]..shuffle(_random);
    final colOrder = [for (var i = 0; i < size; i++) i]..shuffle(_random);
    final digits = [for (var i = 1; i <= size; i++) i]..shuffle(_random);

    return [
      for (final r in rowOrder)
        [for (final c in colOrder) digits[base[r][c] - 1]],
    ];
  }

  /// How many single-cell cages a board may hand over.
  ///
  /// Two on a 4×4, three on a 6×6 — enough to give the deduction a
  /// foothold without filling the grid in advance.
  int get _singleCellBudget => size ~/ 2;

  /// Groups the cells into cages of one to four cells.
  List<Cage> _carveCages() {
    final unassigned = <Cell>{
      for (var r = 0; r < size; r++)
        for (var c = 0; c < size; c++) (r, c),
    };

    final cages = <Cage>[];

    while (unassigned.isNotEmpty) {
      final start = unassigned.elementAt(_random.nextInt(unassigned.length));
      final group = <Cell>{start};
      unassigned.remove(start);

      // Bias toward pairs and triples; a board of single cells would be a
      // giveaway and one huge cage is unsolvable.
      //
      // Single-cell cages are rationed rather than drawn freely. Left to
      // chance they made up nearly half the cages, handing the player
      // 25-31% of the grid outright and one board 56% — a KenKen is meant
      // to use them sparingly.
      final singlesSoFar =
          cages.where((cage) => cage.size == 1).length;
      final wanted = singlesSoFar >= _singleCellBudget
          ? 2 + _random.nextInt(2)
          : 1 + _random.nextInt(3);

      while (group.length < wanted) {
        final frontier = <Cell>[
          for (final cell in group)
            for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)])
              if (unassigned.contains((cell.$1 + dr, cell.$2 + dc)))
                (cell.$1 + dr, cell.$2 + dc),
        ];
        if (frontier.isEmpty) break;

        final next = frontier[_random.nextInt(frontier.length)];
        group.add(next);
        unassigned.remove(next);
      }

      cages.add(_cageFor(group.toList()));
    }

    return cages;
  }

  /// Picks an operator and target for a group of cells.
  Cage _cageFor(List<Cell> cells) {
    final values = [for (final cell in cells) solutionAt(cell)];

    if (values.length == 1) {
      return Cage(cells: cells, target: values.first, op: CageOp.given);
    }

    final options = <CageOp>[CageOp.add, CageOp.multiply];

    if (values.length == 2) {
      options.add(CageOp.subtract);

      final hi = max(values[0], values[1]);
      final lo = min(values[0], values[1]);
      // Division only makes sense when it comes out whole.
      if (lo != 0 && hi % lo == 0) options.add(CageOp.divide);
    }

    final op = options[_random.nextInt(options.length)];

    final target = switch (op) {
      CageOp.add => values.fold(0, (a, b) => a + b),
      CageOp.multiply => values.fold(1, (a, b) => a * b),
      CageOp.subtract => (values[0] - values[1]).abs(),
      CageOp.divide =>
        max(values[0], values[1]) ~/ min(values[0], values[1]),
      CageOp.given => values.first,
    };

    return Cage(cells: cells, target: target, op: op);
  }

  Map<Cell, int> _buildCageMap() => {
        for (var i = 0; i < _cages.length; i++)
          for (final cell in _cages[i].cells) cell: i,
      };

  /// Counts legal fillings, stopping at [limit].
  ///
  /// Exposed so the tests can prove every dealt board has exactly one
  /// answer, and to check the board that shipped.
  int countSolutions({int limit = 2}) {
    final grid = List.generate(size, (_) => List<int>.filled(size, 0));
    var found = 0;

    /// True when every full cage is satisfied and no partial cage has
    /// already overshot.
    bool cagesStillPossible(Cell justFilled) {
      final cage = cageAt(justFilled);

      final values = <int>[];
      var complete = true;
      for (final cell in cage.cells) {
        final value = grid[cell.$1][cell.$2];
        if (value == 0) {
          complete = false;
        } else {
          values.add(value);
        }
      }

      if (complete) return cage.isSatisfiedBy(values);

      // Cheap bounds on the part-filled cage: a sum already past its target
      // or a product that divides badly can never be rescued.
      switch (cage.op) {
        case CageOp.add:
          return values.fold(0, (a, b) => a + b) < cage.target;
        case CageOp.multiply:
          final product = values.fold(1, (a, b) => a * b);
          return product <= cage.target && cage.target % product == 0;
        case CageOp.given:
        case CageOp.subtract:
        case CageOp.divide:
          return true;
      }
    }

    void search(int index) {
      if (found >= limit) return;

      if (index == cellCount) {
        found++;
        return;
      }

      final row = index ~/ size;
      final col = index % size;

      for (var digit = 1; digit <= size; digit++) {
        var clashes = false;
        for (var i = 0; i < size && !clashes; i++) {
          if (grid[row][i] == digit) clashes = true;
          if (grid[i][col] == digit) clashes = true;
        }
        if (clashes) continue;

        grid[row][col] = digit;
        if (cagesStillPossible((row, col))) search(index + 1);
        grid[row][col] = 0;

        if (found >= limit) return;
      }
    }

    search(0);
    return found;
  }
}
