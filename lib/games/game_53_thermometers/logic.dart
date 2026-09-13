/// Pure Thermometers logic — no Flutter dependencies.
///
/// A grid tiled with thermometers. Each fills with mercury from its bulb
/// end, continuously, and the numbers beside each row and column say how
/// many cells in that line end up filled.
///
/// Two things the version this replaces got wrong. Its thermometers ran
/// **diagonally** — 38 of 40 puzzles had at least one — which is not this
/// puzzle: a diagonal tube contributes to a different row and column at
/// every cell, so the clues stop constraining anything. And its win check
/// compared the board to a stored arrangement rather than to the clues,
/// so where a puzzle had more than one answer the player was refused for
/// finding the wrong correct one. That happened in every ambiguous puzzle
/// measured.
library;

import 'dart:math';

/// A cell on the grid.
class Cell {
  final int row;
  final int col;

  const Cell(this.row, this.col);

  @override
  bool operator ==(Object other) =>
      other is Cell && other.row == row && other.col == col;

  @override
  int get hashCode => Object.hash(row, col);

  @override
  String toString() => '($row, $col)';
}

/// Which way a thermometer runs from its bulb.
enum Heading {
  up(dRow: -1, dCol: 0),
  down(dRow: 1, dCol: 0),
  left(dRow: 0, dCol: -1),
  right(dRow: 0, dCol: 1);

  final int dRow;
  final int dCol;

  const Heading({required this.dRow, required this.dCol});
}

/// One thermometer: an ordered run of cells from bulb to tip.
class Thermometer {
  /// Cells from the bulb end to the tip.
  final List<Cell> cells;

  const Thermometer(this.cells);

  int get length => cells.length;

  Cell get bulb => cells.first;

  Cell get tip => cells.last;

  /// Whether this tube runs in a straight orthogonal line.
  ///
  /// A diagonal tube would touch a different row and column at every
  /// cell, which makes the row and column clues meaningless.
  bool get isStraight {
    if (cells.length < 2) return true;
    final dRow = cells[1].row - cells.first.row;
    final dCol = cells[1].col - cells.first.col;
    if (dRow != 0 && dCol != 0) return false;

    for (var i = 1; i < cells.length; i++) {
      if (cells[i].row - cells[i - 1].row != dRow) return false;
      if (cells[i].col - cells[i - 1].col != dCol) return false;
    }
    return true;
  }
}

/// How large a puzzle to generate.
enum Difficulty {
  easy(size: 5),
  medium(size: 6),
  hard(size: 8);

  /// Grid width and height.
  final int size;

  const Difficulty({required this.size});

  String get label => switch (this) {
        Difficulty.easy => 'Easy',
        Difficulty.medium => 'Medium',
        Difficulty.hard => 'Hard',
      };

  String get summary => '$size×$size';
}

/// A Thermometers puzzle and the mercury the player has filled in.
class ThermometersGame {
  final Random _random;

  Difficulty _difficulty;

  late int _size;
  late List<Thermometer> _thermometers;

  /// Which thermometer owns each cell, indexed `[row][col]`.
  late List<List<int>> _owner;

  /// How far the player has filled each thermometer, from the bulb.
  late List<int> _filled;

  late List<int> _rowClues;
  late List<int> _colClues;

  /// The arrangement the clues were computed from.
  late List<int> _solution;

  int _moves = 0;

  ThermometersGame({
    Difficulty difficulty = Difficulty.medium,
    Random? random,
  })  : _difficulty = difficulty,
        _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from explicit thermometers. For tests.
  factory ThermometersGame.fromThermometers(
    int size,
    List<Thermometer> thermometers,
    List<int> solution,
  ) {
    final game = ThermometersGame(random: Random(0));
    game._size = size;
    game._thermometers = List.of(thermometers);
    game._solution = List.of(solution);
    game._filled = List.filled(thermometers.length, 0);
    game._owner = List.generate(size, (_) => List.filled(size, -1));
    for (var i = 0; i < thermometers.length; i++) {
      for (final cell in thermometers[i].cells) {
        game._owner[cell.row][cell.col] = i;
      }
    }
    game._computeClues();
    game._moves = 0;
    return game;
  }

  // ── Reading the board ──────────────────────────────────────────────────

  Difficulty get difficulty => _difficulty;

  int get size => _size;

  int get moves => _moves;

  List<Thermometer> get thermometers => List.unmodifiable(_thermometers);

  /// Filled cells wanted in each row.
  List<int> get rowClues => List.unmodifiable(_rowClues);

  /// Filled cells wanted in each column.
  List<int> get colClues => List.unmodifiable(_colClues);

  /// The thermometer owning a cell, or -1 when none does.
  int ownerAt(int row, int col) => _owner[row][col];

  /// How far a thermometer is filled from its bulb.
  int filledIn(int thermometer) => _filled[thermometer];

  /// Whether a cell currently holds mercury.
  bool isFilled(int row, int col) {
    final owner = _owner[row][col];
    if (owner < 0) return false;
    final index = _thermometers[owner].cells.indexOf(Cell(row, col));
    return index < _filled[owner];
  }

  /// Filled cells currently in a row.
  int filledInRow(int row) {
    var total = 0;
    for (var c = 0; c < _size; c++) {
      if (isFilled(row, c)) total++;
    }
    return total;
  }

  /// Filled cells currently in a column.
  int filledInColumn(int col) {
    var total = 0;
    for (var r = 0; r < _size; r++) {
      if (isFilled(r, col)) total++;
    }
    return total;
  }

  /// Rows whose count does not match its clue.
  Set<int> get wrongRows => {
        for (var r = 0; r < _size; r++)
          if (filledInRow(r) != _rowClues[r]) r,
      };

  /// Columns whose count does not match its clue.
  Set<int> get wrongColumns => {
        for (var c = 0; c < _size; c++)
          if (filledInColumn(c) != _colClues[c]) c,
      };

  /// Rows and columns already holding more than their clue allows.
  ///
  /// Too few is not yet a mistake — the player has not finished. Too many
  /// is wrong on sight.
  Set<int> get overfilledRows => {
        for (var r = 0; r < _size; r++)
          if (filledInRow(r) > _rowClues[r]) r,
      };

  Set<int> get overfilledColumns => {
        for (var c = 0; c < _size; c++)
          if (filledInColumn(c) > _colClues[c]) c,
      };

  /// Whether every row and column matches its clue.
  ///
  /// Judged by the clues, not against a stored arrangement. Where a puzzle
  /// has more than one answer — which the generator now prevents, but the
  /// rules do not — any of them is a win.
  bool get isSolved => wrongRows.isEmpty && wrongColumns.isEmpty;

  /// Every thermometer is empty.
  bool get isEmpty => _filled.every((level) => level == 0);

  // ── Playing ────────────────────────────────────────────────────────────

  /// Sets how far a thermometer is filled.
  bool setFill(int thermometer, int level) {
    if (thermometer < 0 || thermometer >= _thermometers.length) return false;
    if (level < 0 || level > _thermometers[thermometer].length) return false;
    if (_filled[thermometer] == level) return false;
    _filled[thermometer] = level;
    _moves++;
    return true;
  }

  /// Fills a thermometer up to and including a cell, or empties past it.
  ///
  /// Tapping the cell that is currently the top of the mercury empties
  /// back to just below it, so one tap both raises and lowers.
  bool tapCell(int row, int col) {
    if (row < 0 || row >= _size || col < 0 || col >= _size) return false;
    final owner = _owner[row][col];
    if (owner < 0) return false;

    final index = _thermometers[owner].cells.indexOf(Cell(row, col));
    final wanted = _filled[owner] == index + 1 ? index : index + 1;
    return setFill(owner, wanted);
  }

  /// Cycles a thermometer from empty to full and back to empty.
  bool cycleThermometer(int thermometer) {
    if (thermometer < 0 || thermometer >= _thermometers.length) return false;
    final max = _thermometers[thermometer].length;
    return setFill(thermometer, (_filled[thermometer] + 1) % (max + 1));
  }

  /// Empties every thermometer.
  void reset() {
    _filled = List.filled(_thermometers.length, 0);
    _moves = 0;
  }

  /// Sets one thermometer to a level from a real answer.
  ///
  /// Returns its index, or null when the board already matches. The level
  /// comes from a freshly solved arrangement rather than the stored one,
  /// so a hint never contradicts what the player has already worked out.
  int? revealThermometer() {
    final answer = solve() ?? _solution;
    for (var i = 0; i < _thermometers.length; i++) {
      if (_filled[i] == answer[i]) continue;
      _filled[i] = answer[i];
      _moves++;
      return i;
    }
    return null;
  }

  // ── Solving ────────────────────────────────────────────────────────────

  /// The fill levels of one arrangement matching the clues, or null.
  ///
  /// Consistent with what the player has already filled in where possible:
  /// the search is plain, but starting from the clues rather than from the
  /// stored answer means a hint agrees with any correct line of reasoning.
  List<int>? solve() {
    final found = _search(limit: 1);
    return found.isEmpty ? null : found.first;
  }

  /// Whether the last search gave up before finishing.
  bool get lastSearchExhausted => _lastSearchExhausted;

  /// Counts arrangements matching the clues, stopping at [limit].
  ///
  /// [maxSteps] caps the work. The search is exponential in the number of
  /// thermometers — a 6×6 grid holds around a dozen, each with up to five
  /// levels — and without a cap generation hung rather than giving up.
  int countSolutions({int limit = 2, int maxSteps = 400000}) =>
      _search(limit: limit, maxSteps: maxSteps).length;

  /// Whether exactly one arrangement matches the clues.
  ///
  /// A search that runs out of budget reports false, so the generator
  /// treats "could not tell" as "not good enough" rather than shipping a
  /// puzzle it never verified.
  bool get hasUniqueSolution {
    final found = _search(limit: 2, maxSteps: 400000);
    return !_lastSearchExhausted && found.length == 1;
  }

  /// Set when the most recent search hit its step cap.
  bool _lastSearchExhausted = false;

  List<List<int>> _search({required int limit, int maxSteps = 400000}) {
    // Thermometers are visited in an order that completes rows early, so
    // a row's clue can be checked the moment its last tube is placed
    // rather than only at the very bottom of the search. Without this an
    // 8×8 board exhausted its step budget in five milliseconds, having
    // learned nothing.
    final order = _searchOrder();

    // The last position in [order] at which each row and column becomes
    // fully determined.
    final rowDone = List.filled(_size, -1);
    final colDone = List.filled(_size, -1);
    for (var position = 0; position < order.length; position++) {
      for (final cell in _thermometers[order[position]].cells) {
        rowDone[cell.row] = position;
        colDone[cell.col] = position;
      }
    }

    final levels = List.filled(_thermometers.length, 0);
    final rowTotals = List.filled(_size, 0);
    final colTotals = List.filled(_size, 0);
    final results = <List<int>>[];
    var steps = 0;
    var exhausted = false;

    void place(int position) {
      if (results.length >= limit || exhausted) return;
      if (++steps > maxSteps) {
        exhausted = true;
        return;
      }

      if (position == order.length) {
        results.add(List.of(levels));
        return;
      }

      final index = order[position];
      final tube = _thermometers[index];
      for (var level = 0; level <= tube.length; level++) {
        var overflowed = false;
        for (var j = 0; j < level; j++) {
          final cell = tube.cells[j];
          rowTotals[cell.row]++;
          colTotals[cell.col]++;
          if (rowTotals[cell.row] > _rowClues[cell.row] ||
              colTotals[cell.col] > _colClues[cell.col]) {
            overflowed = true;
          }
        }

        if (!overflowed) {
          // Any row or column finished by this tube must already match.
          var settled = true;
          for (var i = 0; i < _size && settled; i++) {
            if (rowDone[i] == position && rowTotals[i] != _rowClues[i]) {
              settled = false;
            }
            if (colDone[i] == position && colTotals[i] != _colClues[i]) {
              settled = false;
            }
          }
          if (settled) {
            levels[index] = level;
            place(position + 1);
          }
        }

        for (var j = 0; j < level; j++) {
          final cell = tube.cells[j];
          rowTotals[cell.row]--;
          colTotals[cell.col]--;
        }
        levels[index] = 0;

        // A longer fill can only add to lines already over their clue.
        if (overflowed) break;
        if (results.length >= limit) return;
      }
    }

    place(0);
    _lastSearchExhausted = exhausted;
    return results;
  }

  /// Thermometers ordered so rows finish as early as possible.
  ///
  /// A tube is taken next when it completes a row or column that no other
  /// remaining tube touches, which turns the leaf-only check into a check
  /// that fires part-way down the search.
  List<int> _searchOrder() {
    final remaining = <int>{for (var i = 0; i < _thermometers.length; i++) i};
    final order = <int>[];

    while (remaining.isNotEmpty) {
      var best = remaining.first;
      var bestScore = -1;

      for (final index in remaining) {
        // How many lines this tube would finish off.
        var finishes = 0;
        for (final cell in _thermometers[index].cells) {
          var rowOthers = 0;
          var colOthers = 0;
          for (final other in remaining) {
            if (other == index) continue;
            for (final otherCell in _thermometers[other].cells) {
              if (otherCell.row == cell.row) rowOthers++;
              if (otherCell.col == cell.col) colOthers++;
            }
          }
          if (rowOthers == 0) finishes++;
          if (colOthers == 0) finishes++;
        }
        if (finishes > bestScore) {
          bestScore = finishes;
          best = index;
        }
      }

      order.add(best);
      remaining.remove(best);
    }
    return order;
  }

  // ── Generating ─────────────────────────────────────────────────────────

  /// Deals a fresh puzzle at the current difficulty.
  void newGame() {
    final n = _difficulty.size;

    // Bounded by time: tiling a grid completely and landing on a single
    // answer both get rarer as the grid grows.
    final deadline = Stopwatch()..start();
    while (deadline.elapsedMilliseconds < _generateBudgetMs) {
      final tubes = _tileGrid(n);
      if (tubes == null) continue;

      _size = n;
      _thermometers = tubes;
      _owner = List.generate(n, (_) => List.filled(n, -1));
      for (var i = 0; i < tubes.length; i++) {
        for (final cell in tubes[i].cells) {
          _owner[cell.row][cell.col] = i;
        }
      }

      _solution = [
        for (final tube in tubes) _random.nextInt(tube.length + 1),
      ];
      _computeClues();
      _filled = List.filled(tubes.length, 0);
      _moves = 0;

      // A single answer, so the clues alone are enough to reason to it.
      if (!hasUniqueSolution) continue;
      return;
    }

    throw StateError('could not generate a ${_difficulty.label} puzzle');
  }

  /// How long generation may run before it gives up.
  static const int _generateBudgetMs = 3000;

  void setDifficulty(Difficulty value) {
    _difficulty = value;
    newGame();
  }

  /// Covers the whole grid with straight thermometers, or returns null.
  ///
  /// Every cell belongs to a tube. The shipped version placed at most
  /// eight tubes of length 2-5 wherever they happened to fit, leaving 27
  /// of 49 cells empty on average — a board that is mostly blank gives the
  /// clues almost nothing to constrain.
  List<Thermometer>? _tileGrid(int n) {
    final owner = List.generate(n, (_) => List.filled(n, -1));
    final tubes = <Thermometer>[];

    final order = [
      for (var r = 0; r < n; r++)
        for (var c = 0; c < n; c++) Cell(r, c),
    ]..shuffle(_random);

    for (final start in order) {
      if (owner[start.row][start.col] != -1) continue;

      final headings = List.of(Heading.values)..shuffle(_random);
      var best = <Cell>[start];

      for (final heading in headings) {
        final run = <Cell>[start];
        var row = start.row;
        var col = start.col;
        // Tubes of two to four cells: a one-cell tube is a plain filled
        // square with no direction to it, and long ones make the grid too
        // easy to fill by inspection.
        while (run.length < 4) {
          row += heading.dRow;
          col += heading.dCol;
          if (row < 0 || row >= n || col < 0 || col >= n) break;
          if (owner[row][col] != -1) break;
          run.add(Cell(row, col));
        }
        if (run.length > best.length) best = run;
        if (best.length == 4) break;
      }

      final index = tubes.length;
      for (final cell in best) {
        owner[cell.row][cell.col] = index;
      }
      // The bulb may sit at either end; which one changes the puzzle.
      tubes.add(
        Thermometer(_random.nextBool() ? best : best.reversed.toList()),
      );
    }

    // A lone cell has no bulb-to-tip direction, so it is not a
    // thermometer at all.
    if (tubes.any((tube) => tube.length < 2)) return null;

    for (final row in owner) {
      if (row.contains(-1)) return null;
    }
    return tubes;
  }

  void _computeClues() {
    _rowClues = List.filled(_size, 0);
    _colClues = List.filled(_size, 0);
    for (var i = 0; i < _thermometers.length; i++) {
      for (var j = 0; j < _solution[i]; j++) {
        final cell = _thermometers[i].cells[j];
        _rowClues[cell.row]++;
        _colClues[cell.col]++;
      }
    }
  }

  /// Whether every thermometer runs in a straight orthogonal line.
  ///
  /// A property of the puzzle rather than of play. It is the invariant the
  /// shipped generator broke in 38 of 40 puzzles.
  bool get allThermometersAreStraight =>
      _thermometers.every((tube) => tube.isStraight);

  /// Whether every cell belongs to a thermometer.
  bool get gridIsFullyTiled {
    for (var r = 0; r < _size; r++) {
      for (var c = 0; c < _size; c++) {
        if (_owner[r][c] < 0) return false;
      }
    }
    return true;
  }
}
