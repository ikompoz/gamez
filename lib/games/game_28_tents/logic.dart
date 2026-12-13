/// Pure Tents logic — no Flutter dependencies, deterministic when given a
/// seeded [Random].
library;

import 'dart:math';

/// A cell on the board.
typedef Cell = (int row, int col);

/// What the player has put on a square.
enum CellMark {
  /// Nothing.
  none,

  /// A tent.
  tent,

  /// Grass: a note that no tent goes here.
  grass,
}

/// Why a board is not finished.
enum TentsViolation {
  /// A row or column holds the wrong number of tents.
  wrongCount,

  /// Two tents touch, including diagonally.
  tentsTouch,

  /// A tent sits on a tree.
  tentOnTree,

  /// Tents and trees cannot be paired one to one, each pair orthogonally
  /// adjacent.
  noPairing,

  /// There are not yet as many tents as trees.
  incomplete,
}

/// Board size.
enum TentsLevel {
  easy(label: 'Easy', size: 6),
  medium(label: 'Medium', size: 8),
  hard(label: 'Hard', size: 10);

  final String label;
  final int size;

  const TentsLevel({required this.label, required this.size});
}

/// A Tents puzzle.
///
/// Pitch one tent beside each tree so no two tents touch and every row and
/// column holds the number of tents printed beside it.
class TentsGame {
  final TentsLevel level;
  final Random _random;

  /// Board edge length.
  ///
  /// Held separately rather than read from the grid, because generation
  /// needs the size before the grid exists.
  late final int size;

  late Set<Cell> _trees;
  late Set<Cell> _solution;
  late List<int> _rowCounts;
  late List<int> _colCounts;

  final Map<Cell, CellMark> _marks = {};

  TentsGame({this.level = TentsLevel.easy, Random? random})
    : _random = random ?? Random() {
    size = level.size;
    newGame();
  }

  /// Builds a board from an explicit layout, for tests.
  ///
  /// `T` is a tree and `.` an empty square. Counts are derived from
  /// [solution] so they can never disagree with it.
  TentsGame.fromRows(
    List<String> rows, {
    Set<Cell> solution = const {},
    this.level = TentsLevel.easy,
    Random? random,
  }) : _random = random ?? Random() {
    size = rows.length;
    _trees = {
      for (var r = 0; r < rows.length; r++)
        for (var c = 0; c < rows[r].length; c++)
          if (rows[r][c] == 'T') (r, c),
    };
    _solution = Set.of(solution);
    _rowCounts = [
      for (var r = 0; r < size; r++)
        _solution.where((cell) => cell.$1 == r).length,
    ];
    _colCounts = [
      for (var c = 0; c < size; c++)
        _solution.where((cell) => cell.$2 == c).length,
    ];
  }

  Set<Cell> get trees => Set.unmodifiable(_trees);

  Set<Cell> get solution => Set.unmodifiable(_solution);

  /// Tents required in each row.
  List<int> get rowCounts => List.unmodifiable(_rowCounts);

  /// Tents required in each column.
  List<int> get colCounts => List.unmodifiable(_colCounts);

  bool isTree(Cell cell) => _trees.contains(cell);

  CellMark markAt(Cell cell) => _marks[cell] ?? CellMark.none;

  bool hasTent(Cell cell) => markAt(cell) == CellMark.tent;

  bool inBounds(Cell cell) {
    final (row, col) = cell;
    return row >= 0 && row < size && col >= 0 && col < size;
  }

  /// Tents the player has pitched.
  Set<Cell> get tents => {
    for (final entry in _marks.entries)
      if (entry.value == CellMark.tent) entry.key,
  };

  int get tentCount => tents.length;

  int get treeCount => _trees.length;

  /// Tents currently in a row.
  int tentsInRow(int row) => tents.where((cell) => cell.$1 == row).length;

  /// Tents currently in a column.
  int tentsInColumn(int col) => tents.where((cell) => cell.$2 == col).length;

  /// Cycles a square: none → tent → grass → none.
  ///
  /// Grass is a note, not a rule — players mark squares they have ruled out.
  /// Trees are fixed.
  bool cycle(Cell cell) {
    if (!inBounds(cell) || isTree(cell)) return false;

    _marks[cell] = switch (markAt(cell)) {
      CellMark.none => CellMark.tent,
      CellMark.tent => CellMark.grass,
      CellMark.grass => CellMark.none,
    };
    return true;
  }

  /// Sets a square directly. Trees cannot be marked.
  bool setMark(Cell cell, CellMark mark) {
    if (!inBounds(cell) || isTree(cell)) return false;
    _marks[cell] = mark;
    return true;
  }

  void clear() => _marks.clear();

  /// Pitches the answer.
  void revealSolution() {
    _marks.clear();
    for (final cell in _solution) {
      _marks[cell] = CellMark.tent;
    }
  }

  /// A square that should hold a tent but does not, or null when none
  /// remain.
  Cell? hint() {
    for (final cell in _solution) {
      if (!hasTent(cell)) return cell;
    }
    for (final cell in tents) {
      if (!_solution.contains(cell)) return cell;
    }
    return null;
  }

  /// Applies one hint.
  bool applyHint() {
    final cell = hint();
    if (cell == null) return false;

    _marks[cell] = _solution.contains(cell) ? CellMark.tent : CellMark.none;
    return true;
  }

  /// True when the placement satisfies every rule.
  ///
  /// Judged against the rules rather than the stored answer, so any legal
  /// arrangement counts.
  bool get isSolved => violations().isEmpty;

  /// Which rules the current placement breaks.
  Set<TentsViolation> violations() {
    final placed = tents;
    final result = <TentsViolation>{};

    for (final cell in placed) {
      if (isTree(cell)) result.add(TentsViolation.tentOnTree);
    }

    if (placed.length != _trees.length) {
      result.add(TentsViolation.incomplete);
    }

    for (var i = 0; i < size; i++) {
      if (tentsInRow(i) != _rowCounts[i] || tentsInColumn(i) != _colCounts[i]) {
        result.add(TentsViolation.wrongCount);
        break;
      }
    }

    for (final a in placed) {
      for (final b in placed) {
        if (a == b) continue;
        if ((a.$1 - b.$1).abs() <= 1 && (a.$2 - b.$2).abs() <= 1) {
          result.add(TentsViolation.tentsTouch);
          break;
        }
      }
      if (result.contains(TentsViolation.tentsTouch)) break;
    }

    // Only worth checking once the counts line up; a half-placed board has
    // no pairing yet and saying so would be noise.
    if (placed.length == _trees.length && !_hasPerfectPairing(placed)) {
      result.add(TentsViolation.noPairing);
    }

    return result;
  }

  /// True when every tent can be matched to its own orthogonally adjacent
  /// tree, one to one.
  ///
  /// This is the rule that makes Tents more than a counting puzzle: a tent
  /// beside two trees still only claims one of them.
  bool _hasPerfectPairing(Set<Cell> placed) {
    if (placed.length != _trees.length) return false;

    final options = <Cell, List<Cell>>{
      for (final tent in placed)
        tent: [
          for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)])
            if (_trees.contains((tent.$1 + dr, tent.$2 + dc)))
              (tent.$1 + dr, tent.$2 + dc),
        ],
    };

    if (options.values.any((list) => list.isEmpty)) return false;

    // Augmenting-path matching: each tent claims a tree, bumping an earlier
    // tent to another of its options when needed.
    final claimedBy = <Cell, Cell>{};

    bool assign(Cell tent, Set<Cell> tried) {
      for (final tree in options[tent]!) {
        if (!tried.add(tree)) continue;

        final holder = claimedBy[tree];
        if (holder == null || assign(holder, tried)) {
          claimedBy[tree] = tent;
          return true;
        }
      }
      return false;
    }

    for (final tent in placed) {
      if (!assign(tent, <Cell>{})) return false;
    }
    return true;
  }

  /// True when [cell] currently breaks a rule the player can see.
  ///
  /// A tent touching another, or one with no tree beside it at all.
  bool isConflictAt(Cell cell) {
    if (!hasTent(cell)) return false;

    for (final other in tents) {
      if (other == cell) continue;
      if ((cell.$1 - other.$1).abs() <= 1 && (cell.$2 - other.$2).abs() <= 1) {
        return true;
      }
    }

    final hasNeighbouringTree = [
      for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)])
        (cell.$1 + dr, cell.$2 + dc),
    ].any(_trees.contains);

    return !hasNeighbouringTree;
  }

  /// True when a row already holds its full count.
  bool isRowSatisfied(int row) => tentsInRow(row) == _rowCounts[row];

  /// True when a column already holds its full count.
  bool isColumnSatisfied(int col) => tentsInColumn(col) == _colCounts[col];

  /// True when a row holds more tents than it should.
  bool isRowOver(int row) => tentsInRow(row) > _rowCounts[row];

  /// True when a column holds more tents than it should.
  bool isColumnOver(int col) => tentsInColumn(col) > _colCounts[col];

  /// Deals a fresh puzzle with a unique solution.
  void newGame() {
    _marks.clear();

    for (var attempt = 0; attempt < 4000; attempt++) {
      if (_tryGenerate()) return;
    }

    throw StateError('could not generate a ${size}x$size board');
  }

  /// Builds a board by placing tents first, then a tree beside each.
  ///
  /// Working from a legal arrangement guarantees an answer exists, and the
  /// counts are read off it so they can never disagree.
  bool _tryGenerate() {
    final tents = <Cell>{};
    final trees = <Cell>{};

    // Roughly a fifth of the board is tents, which is typical for published
    // Tents puzzles.
    final target = max(2, (size * size * 0.18).round());

    final candidates = <Cell>[
      for (var r = 0; r < size; r++)
        for (var c = 0; c < size; c++) (r, c),
    ]..shuffle(_random);

    for (final cell in candidates) {
      if (tents.length >= target) break;

      // Tents may not touch each other, even diagonally.
      final touches = tents.any(
        (t) => (t.$1 - cell.$1).abs() <= 1 && (t.$2 - cell.$2).abs() <= 1,
      );
      if (touches) continue;
      if (trees.contains(cell)) continue;

      // Give it a tree on a free orthogonal neighbour.
      final spots =
          <Cell>[
                for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)])
                  (cell.$1 + dr, cell.$2 + dc),
              ]
              .where(
                (p) =>
                    inBounds(p) &&
                    !tents.contains(p) &&
                    !trees.contains(p) &&
                    // A tree beside an existing tent could let that tent claim it
                    // instead, which changes the puzzle.
                    !tents.any(
                      (t) => (t.$1 - p.$1).abs() + (t.$2 - p.$2).abs() == 1,
                    ),
              )
              .toList()
            ..shuffle(_random);

      if (spots.isEmpty) continue;

      tents.add(cell);
      trees.add(spots.first);
    }

    if (tents.length < 2) return false;

    _trees = trees;
    _solution = tents;
    _rowCounts = [
      for (var r = 0; r < size; r++) tents.where((cell) => cell.$1 == r).length,
    ];
    _colCounts = [
      for (var c = 0; c < size; c++) tents.where((cell) => cell.$2 == c).length,
    ];

    // A Tents puzzle with two answers cannot be deduced, only guessed at.
    return countSolutions(limit: 2) == 1;
  }

  /// Counts legal tent placements, stopping at [limit].
  ///
  /// Exposed so the tests can prove every dealt board has exactly one
  /// answer.
  int countSolutions({int limit = 2}) {
    // Only squares that touch a tree can hold a tent, which cuts the search
    // space to a fraction of the board.
    final candidates = <Cell>[
      for (var r = 0; r < size; r++)
        for (var c = 0; c < size; c++)
          if (!isTree((r, c)) &&
              [
                for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)])
                  (r + dr, c + dc),
              ].any(_trees.contains))
            (r, c),
    ];

    final placed = <Cell>{};
    var found = 0;

    /// Tents still to come in rows and columns at or after [index].
    bool countsStillPossible(int index) {
      final rowUsed = List<int>.filled(size, 0);
      final colUsed = List<int>.filled(size, 0);
      for (final cell in placed) {
        rowUsed[cell.$1]++;
        colUsed[cell.$2]++;
      }

      for (var i = 0; i < size; i++) {
        if (rowUsed[i] > _rowCounts[i]) return false;
        if (colUsed[i] > _colCounts[i]) return false;
      }

      // Squares still undecided that could still take a tent.
      final remainingRow = List<int>.filled(size, 0);
      final remainingCol = List<int>.filled(size, 0);
      for (var i = index; i < candidates.length; i++) {
        remainingRow[candidates[i].$1]++;
        remainingCol[candidates[i].$2]++;
      }

      for (var i = 0; i < size; i++) {
        if (rowUsed[i] + remainingRow[i] < _rowCounts[i]) return false;
        if (colUsed[i] + remainingCol[i] < _colCounts[i]) return false;
      }
      return true;
    }

    void search(int index) {
      if (found >= limit) return;

      if (index == candidates.length) {
        if (placed.length != _trees.length) return;

        for (var i = 0; i < size; i++) {
          if (placed.where((c) => c.$1 == i).length != _rowCounts[i]) return;
          if (placed.where((c) => c.$2 == i).length != _colCounts[i]) return;
        }
        if (!_hasPerfectPairing(placed)) return;

        found++;
        return;
      }

      final cell = candidates[index];

      // Pitch a tent here, unless it would touch one already placed.
      final touches = placed.any(
        (t) => (t.$1 - cell.$1).abs() <= 1 && (t.$2 - cell.$2).abs() <= 1,
      );

      if (!touches) {
        placed.add(cell);
        if (countsStillPossible(index + 1)) search(index + 1);
        placed.remove(cell);
        if (found >= limit) return;
      }

      // Or leave it empty.
      if (countsStillPossible(index + 1)) search(index + 1);
    }

    search(0);
    return found;
  }
}
