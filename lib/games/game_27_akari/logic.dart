/// Pure Akari (Light Up) logic — no Flutter dependencies, deterministic when
/// given a seeded [Random].
library;

import 'dart:math';

/// A cell on the board.
typedef Cell = (int row, int col);

/// What a square is.
enum CellKind {
  /// A square the player can light.
  white,

  /// A solid block with no number.
  wall,

  /// A block carrying a number: how many bulbs must touch it.
  numberedWall,
}

/// What the player has put on a white square.
enum CellMark {
  /// Nothing.
  none,

  /// A light bulb.
  bulb,

  /// A pencil mark: definitely not a bulb.
  cross,
}

/// Why a board is not finished.
enum AkariViolation {
  /// Two bulbs can see each other along a clear row or column.
  bulbsSeeEachOther,

  /// A numbered wall has the wrong number of bulbs beside it.
  wrongClue,

  /// Some white square is still dark.
  unlit,
}

/// Board size.
///
/// Capped at 7×7. Thinning the clues runs the uniqueness search once per
/// wall, and on a 9×9 a single search cost ~230ms against ~16 walls — about
/// 2.7s to deal, with a 6s worst case. Too slow to run when a screen opens.
enum AkariLevel {
  easy(label: 'Easy', size: 5),
  medium(label: 'Medium', size: 6),
  hard(label: 'Hard', size: 7);

  final String label;
  final int size;

  const AkariLevel({required this.label, required this.size});
}

/// An Akari puzzle.
///
/// Place bulbs on white squares so every white square is lit, no bulb shines
/// on another, and each numbered wall touches exactly its number of bulbs.
class AkariGame {
  final AkariLevel level;
  final Random _random;

  /// Board edge length.
  ///
  /// Held separately rather than read from the grid, because generation
  /// needs the size before the grid exists.
  late final int size;

  late List<List<CellKind>> _kinds;

  /// Numbers on walls, by cell.
  late Map<Cell, int> _clues;

  /// Where the bulbs go in the answer.
  late Set<Cell> _solution;

  final Map<Cell, CellMark> _marks = {};

  AkariGame({
    this.level = AkariLevel.easy,
    Random? random,
  }) : _random = random ?? Random() {
    size = level.size;
    newGame();
  }

  /// Builds a board from an explicit layout, for tests.
  ///
  /// `.` is white, `#` a plain wall, and a digit a numbered wall.
  AkariGame.fromRows(
    List<String> rows, {
    Set<Cell> solution = const {},
    this.level = AkariLevel.easy,
    Random? random,
  }) : _random = random ?? Random() {
    size = rows.length;
    _kinds = [];
    _clues = {};

    for (var r = 0; r < rows.length; r++) {
      final row = <CellKind>[];
      for (var c = 0; c < rows[r].length; c++) {
        final ch = rows[r][c];
        if (ch == '.') {
          row.add(CellKind.white);
        } else if (ch == '#') {
          row.add(CellKind.wall);
        } else {
          row.add(CellKind.numberedWall);
          _clues[(r, c)] = int.parse(ch);
        }
      }
      _kinds.add(row);
    }
    _solution = Set.of(solution);
  }

  List<List<CellKind>> get kinds =>
      List.unmodifiable(_kinds.map(List<CellKind>.unmodifiable));

  Map<Cell, int> get clues => Map.unmodifiable(_clues);

  Set<Cell> get solution => Set.unmodifiable(_solution);

  CellKind kindAt(Cell cell) => _kinds[cell.$1][cell.$2];

  int? clueAt(Cell cell) => _clues[cell];

  bool isWhite(Cell cell) => kindAt(cell) == CellKind.white;

  /// True for both plain and numbered walls — light stops at either.
  bool isWall(Cell cell) => !isWhite(cell);

  CellMark markAt(Cell cell) => _marks[cell] ?? CellMark.none;

  bool hasBulb(Cell cell) => markAt(cell) == CellMark.bulb;

  bool inBounds(Cell cell) {
    final (row, col) = cell;
    return row >= 0 && row < size && col >= 0 && col < size;
  }

  /// Bulbs the player has placed.
  Set<Cell> get bulbs => {
        for (final entry in _marks.entries)
          if (entry.value == CellMark.bulb) entry.key,
      };

  int get bulbCount => bulbs.length;

  int get requiredBulbs => _solution.length;

  /// Every white square lit by the current bulbs.
  ///
  /// A bulb lights its own square and shines along the row and column until
  /// a wall stops it.
  Set<Cell> get litCells {
    final lit = <Cell>{};

    for (final bulb in bulbs) {
      lit.add(bulb);
      for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
        var cell = (bulb.$1 + dr, bulb.$2 + dc);
        while (inBounds(cell) && isWhite(cell)) {
          lit.add(cell);
          cell = (cell.$1 + dr, cell.$2 + dc);
        }
      }
    }
    return lit;
  }

  /// White squares that are still dark.
  Set<Cell> get darkCells {
    final lit = litCells;
    return {
      for (var r = 0; r < size; r++)
        for (var c = 0; c < size; c++)
          if (isWhite((r, c)) && !lit.contains((r, c))) (r, c),
    };
  }

  /// Total white squares on the board.
  int get whiteCount {
    var count = 0;
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (isWhite((r, c))) count++;
      }
    }
    return count;
  }

  /// Bulbs touching a numbered wall.
  int bulbsAround(Cell cell) {
    var count = 0;
    for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
      final next = (cell.$1 + dr, cell.$2 + dc);
      if (inBounds(next) && hasBulb(next)) count++;
    }
    return count;
  }

  /// Cycles a white square: none → bulb → cross → none.
  ///
  /// Crossing is a note, not a rule — players mark squares they have proved
  /// cannot hold a bulb.
  bool cycle(Cell cell) {
    if (!inBounds(cell) || !isWhite(cell)) return false;

    _marks[cell] = switch (markAt(cell)) {
      CellMark.none => CellMark.bulb,
      CellMark.bulb => CellMark.cross,
      CellMark.cross => CellMark.none,
    };
    return true;
  }

  /// Sets a square directly. Walls cannot be marked.
  bool setMark(Cell cell, CellMark mark) {
    if (!inBounds(cell) || !isWhite(cell)) return false;
    _marks[cell] = mark;
    return true;
  }

  void clear() => _marks.clear();

  /// Places the answer.
  void revealSolution() {
    _marks.clear();
    for (final cell in _solution) {
      _marks[cell] = CellMark.bulb;
    }
  }

  /// A square that should hold a bulb but does not, or null when none
  /// remain.
  Cell? hint() {
    for (final cell in _solution) {
      if (!hasBulb(cell)) return cell;
    }
    for (final cell in bulbs) {
      if (!_solution.contains(cell)) return cell;
    }
    return null;
  }

  /// Applies one hint.
  bool applyHint() {
    final cell = hint();
    if (cell == null) return false;

    _marks[cell] =
        _solution.contains(cell) ? CellMark.bulb : CellMark.none;
    return true;
  }

  /// True when the placement satisfies every rule.
  ///
  /// Judged against the rules rather than the stored answer, so any legal
  /// arrangement counts. The shipped board's answer had four pairs of bulbs
  /// shining on each other and was still accepted.
  bool get isSolved => violations().isEmpty;

  /// Which rules the current placement breaks.
  Set<AkariViolation> violations() {
    final result = <AkariViolation>{};

    for (final bulb in bulbs) {
      if (_seesAnotherBulb(bulb)) {
        result.add(AkariViolation.bulbsSeeEachOther);
        break;
      }
    }

    for (final entry in _clues.entries) {
      if (bulbsAround(entry.key) != entry.value) {
        result.add(AkariViolation.wrongClue);
        break;
      }
    }

    if (darkCells.isNotEmpty) result.add(AkariViolation.unlit);

    return result;
  }

  /// True when another bulb lies along a clear row or column from [cell].
  bool _seesAnotherBulb(Cell cell) {
    for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
      var next = (cell.$1 + dr, cell.$2 + dc);
      while (inBounds(next) && isWhite(next)) {
        if (hasBulb(next)) return true;
        next = (next.$1 + dr, next.$2 + dc);
      }
    }
    return false;
  }

  /// True when [cell] currently breaks a rule the player can see.
  ///
  /// A bulb shining on another, or a numbered wall with too many bulbs.
  bool isConflictAt(Cell cell) {
    if (hasBulb(cell)) return _seesAnotherBulb(cell);

    final clue = _clues[cell];
    if (clue == null) return false;
    return bulbsAround(cell) > clue;
  }

  /// True when a numbered wall has exactly its number of bulbs.
  bool isClueSatisfied(Cell cell) {
    final clue = _clues[cell];
    return clue == null || bulbsAround(cell) == clue;
  }

  /// Deals a fresh puzzle with a unique solution.
  void newGame() {
    _marks.clear();

    for (var attempt = 0; attempt < 4000; attempt++) {
      if (_tryGenerate()) return;
    }

    throw StateError('could not generate a ${size}x$size board');
  }

  /// Builds a board by placing bulbs first, then walls around them.
  ///
  /// Working from a legal arrangement guarantees an answer exists — which
  /// is what the shipped board lacked: its stored answer had four pairs of
  /// bulbs shining on each other.
  bool _tryGenerate() {
    // Scatter walls first so there is something to break up the lines.
    _kinds = List.generate(size, (_) => List.filled(size, CellKind.white));

    final wallTarget = max(2, (size * size * 0.2).round());
    final candidates = <Cell>[
      for (var r = 0; r < size; r++)
        for (var c = 0; c < size; c++) (r, c),
    ]..shuffle(_random);

    for (final cell in candidates.take(wallTarget)) {
      _kinds[cell.$1][cell.$2] = CellKind.wall;
    }

    // Place bulbs greedily on white squares that nothing lights yet, never
    // in line of sight of an existing bulb.
    final bulbs = <Cell>{};
    final whites = <Cell>[
      for (var r = 0; r < size; r++)
        for (var c = 0; c < size; c++)
          if (_kinds[r][c] == CellKind.white) (r, c),
    ]..shuffle(_random);

    for (final cell in whites) {
      if (_isLitBy(bulbs, cell)) continue;
      if (_seesBulbIn(bulbs, cell)) continue;
      bulbs.add(cell);
    }

    if (bulbs.isEmpty) return false;

    // Every white square must end up lit; if a bulb could not be placed
    // somewhere dark, the layout is unusable.
    for (final cell in whites) {
      if (!_isLitBy(bulbs, cell)) return false;
    }

    _solution = bulbs;

    // Number every wall with the bulbs beside it, then thin the numbers out
    // while the answer stays unique.
    _clues = {};
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (_kinds[r][c] != CellKind.wall) continue;

        var count = 0;
        for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
          final next = (r + dr, c + dc);
          if (inBounds(next) && bulbs.contains(next)) count++;
        }
        _clues[(r, c)] = count;
        _kinds[r][c] = CellKind.numberedWall;
      }
    }

    _thinClues();

    return countSolutions(limit: 2) == 1;
  }

  /// Removes numbers while the puzzle stays uniquely solvable.
  ///
  /// A board where every wall is numbered gives too much away; the puzzle
  /// is in what is left blank.
  void _thinClues() {
    final walls = _clues.keys.toList()..shuffle(_random);

    for (final cell in walls) {
      final saved = _clues[cell]!;

      _clues.remove(cell);
      _kinds[cell.$1][cell.$2] = CellKind.wall;

      if (countSolutions(limit: 2) != 1) {
        _clues[cell] = saved;
        _kinds[cell.$1][cell.$2] = CellKind.numberedWall;
      }
    }
  }

  /// True when a bulb in [bulbs] lies along a clear line from [cell].
  ///
  /// This is the one relation Akari is built on: a bulb lights everything
  /// it can see, and two bulbs may not see each other. The only difference
  /// between "is this square lit" and "does this square see a bulb" is
  /// whether the square itself counts, hence [includingSelf].
  bool _seesBulbIn(
    Set<Cell> bulbs,
    Cell cell, {
    bool includingSelf = false,
  }) {
    if (includingSelf && bulbs.contains(cell)) return true;

    for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
      var next = (cell.$1 + dr, cell.$2 + dc);
      while (inBounds(next) && isWhite(next)) {
        if (bulbs.contains(next)) return true;
        next = (next.$1 + dr, next.$2 + dc);
      }
    }
    return false;
  }

  /// True when any bulb in [bulbs] lights [cell].
  bool _isLitBy(Set<Cell> bulbs, Cell cell) =>
      _seesBulbIn(bulbs, cell, includingSelf: true);

  /// Counts legal bulb placements, stopping at [limit].
  ///
  /// Exposed so the tests can prove every dealt board has exactly one
  /// answer, and to check the board that shipped.
  int countSolutions({int limit = 2}) {
    final whites = <Cell>[
      for (var r = 0; r < size; r++)
        for (var c = 0; c < size; c++)
          if (isWhite((r, c))) (r, c),
    ];

    // Position of each white square in [whites], so the pruning below is a
    // lookup rather than a linear scan of the list on every check.
    final order = <Cell, int>{
      for (var i = 0; i < whites.length; i++) whites[i]: i,
    };

    final placed = <Cell>{};
    var found = 0;

    /// True when a numbered wall can still be satisfied.
    bool cluesStillPossible(int decided) {
      for (final entry in _clues.entries) {
        final (row, col) = entry.key;
        var bulbsBeside = 0;
        var undecided = 0;

        for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
          final next = (row + dr, col + dc);
          if (!inBounds(next) || !isWhite(next)) continue;

          if (placed.contains(next)) {
            bulbsBeside++;
          } else if (order[next]! >= decided) {
            undecided++;
          }
        }

        if (bulbsBeside > entry.value) return false;
        if (bulbsBeside + undecided < entry.value) return false;
      }
      return true;
    }

    void search(int index) {
      if (found >= limit) return;

      if (index == whites.length) {
        // Every white square must be lit and every clue exact.
        for (final cell in whites) {
          if (!_isLitBy(placed, cell)) return;
        }
        for (final entry in _clues.entries) {
          var count = 0;
          for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
            final next = (entry.key.$1 + dr, entry.key.$2 + dc);
            if (inBounds(next) && placed.contains(next)) count++;
          }
          if (count != entry.value) return;
        }

        found++;
        return;
      }

      final cell = whites[index];

      // Place a bulb, unless it would shine on one already there.
      if (!_seesBulbIn(placed, cell)) {
        placed.add(cell);
        if (cluesStillPossible(index + 1)) search(index + 1);
        placed.remove(cell);
        if (found >= limit) return;
      }

      // Or leave it empty.
      if (cluesStillPossible(index + 1)) search(index + 1);
    }

    search(0);
    return found;
  }
}
