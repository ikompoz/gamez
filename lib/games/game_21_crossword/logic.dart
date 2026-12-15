/// Pure Mini Crossword logic — no Flutter dependencies.
library;

import 'puzzles.dart';

export 'puzzles.dart';
export 'puzzles_languages.dart';

/// A cell on the grid.
typedef Cell = (int row, int col);

/// Which way a slot runs.
enum Direction { across, down }

/// A numbered slot: its cells, its answer, and its clue.
class Slot {
  final int number;
  final Direction direction;
  final List<Cell> cells;
  final String answer;
  final String clue;

  Slot({
    required this.number,
    required this.direction,
    required List<Cell> cells,
    required this.answer,
    required this.clue,
  }) : cells = List.unmodifiable(cells);

  int get length => cells.length;

  Cell get start => cells.first;

  bool contains(Cell cell) => cells.contains(cell);
}

/// A Mini Crossword in progress.
class CrosswordGame {
  final CrosswordPuzzle puzzle;

  /// What the player has typed, by cell. Absent means blank.
  final Map<Cell, String> _entries = {};

  late final List<Slot> _slots;

  /// Cell the cursor is on.
  Cell _cursor = (0, 0);

  /// Which way typing advances.
  Direction _direction = Direction.across;

  /// True once the player has asked to check their work.
  bool _checked = false;

  CrosswordGame({CrosswordPuzzle? puzzle})
    : puzzle = puzzle ?? kCrosswordPuzzles.first {
    _slots = _buildSlots();
    _cursor = _slots.first.start;
    _direction = _slots.first.direction;
  }

  /// Builds a game on a given puzzle index of [puzzles] (English by
  /// default), wrapping out-of-range values.
  factory CrosswordGame.atIndex(int index, [List<CrosswordPuzzle>? puzzles]) {
    final set = puzzles ?? kCrosswordPuzzles;
    return CrosswordGame(puzzle: set[index % set.length]);
  }

  int get size => puzzle.size;

  List<Slot> get slots => List.unmodifiable(_slots);

  List<Slot> get acrossSlots =>
      _slots.where((s) => s.direction == Direction.across).toList();

  List<Slot> get downSlots =>
      _slots.where((s) => s.direction == Direction.down).toList();

  Cell get cursor => _cursor;

  Direction get direction => _direction;

  bool get isChecked => _checked;

  /// True when [cell] is a black square.
  bool isBlack(Cell cell) => puzzle.grid[cell.$1][cell.$2] == '#';

  bool inBounds(Cell cell) {
    final (row, col) = cell;
    return row >= 0 && row < size && col >= 0 && col < size;
  }

  /// The correct letter at [cell], or null for a black square.
  String? solutionAt(Cell cell) =>
      isBlack(cell) ? null : puzzle.grid[cell.$1][cell.$2];

  /// What the player has entered at [cell]; empty string when blank.
  String entryAt(Cell cell) => _entries[cell] ?? '';

  /// The clue number displayed in [cell], or null.
  ///
  /// Standard crossword numbering: a cell is numbered when it starts an
  /// across or a down answer, scanning left to right, top to bottom.
  int? numberAt(Cell cell) {
    for (final slot in _slots) {
      if (slot.start == cell) return slot.number;
    }
    return null;
  }

  /// Every filled-in cell matches the solution.
  bool get isSolved {
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        final cell = (r, c);
        if (isBlack(cell)) continue;
        if (entryAt(cell) != solutionAt(cell)) return false;
      }
    }
    return true;
  }

  /// How many open cells are filled, right or wrong.
  int get filledCount {
    var count = 0;
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (!isBlack((r, c)) && entryAt((r, c)).isNotEmpty) count++;
      }
    }
    return count;
  }

  /// Total open cells.
  int get openCount {
    var count = 0;
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (!isBlack((r, c))) count++;
      }
    }
    return count;
  }

  /// True when [cell] holds a wrong letter and the player has checked.
  ///
  /// Only meaningful after [check]; before that, a wrong letter is just an
  /// entry the player has not finished thinking about.
  bool isWrongAt(Cell cell) {
    if (!_checked || isBlack(cell)) return false;
    final entry = entryAt(cell);
    return entry.isNotEmpty && entry != solutionAt(cell);
  }

  /// The slot the cursor currently sits in, for the current direction.
  Slot? get currentSlot {
    for (final slot in _slots) {
      if (slot.direction == _direction && slot.contains(_cursor)) return slot;
    }
    // A cell may belong to only one direction if the other run is too short;
    // fall back so there is always a clue on screen.
    for (final slot in _slots) {
      if (slot.contains(_cursor)) return slot;
    }
    return null;
  }

  /// Moves the cursor to [cell]. Tapping the current cell flips direction,
  /// which is how every crossword app lets you switch between clues.
  bool moveTo(Cell cell) {
    if (!inBounds(cell) || isBlack(cell)) return false;

    if (cell == _cursor) {
      _direction = _direction == Direction.across
          ? Direction.down
          : Direction.across;
    } else {
      _cursor = cell;
    }
    return true;
  }

  /// Switches typing direction without moving.
  void toggleDirection() {
    _direction = _direction == Direction.across
        ? Direction.down
        : Direction.across;
  }

  /// Types [letter] at the cursor and advances.
  ///
  /// Any entry invalidates a previous check, so stale red letters do not
  /// linger over cells the player has since corrected.
  bool enter(String letter) {
    if (letter.length != 1) return false;
    final upper = letter.toUpperCase();
    // Letters of any alphabet: the puzzles come in several.
    if (upper.length != 1 ||
        !RegExp(r'^\p{L}$', unicode: true).hasMatch(upper)) {
      return false;
    }
    if (isBlack(_cursor)) return false;

    _entries[_cursor] = upper;
    _checked = false;
    _advance();
    return true;
  }

  /// Clears the cursor cell, or steps back and clears that one when the
  /// cursor cell is already empty — the behaviour a typist expects.
  bool delete() {
    if (entryAt(_cursor).isNotEmpty) {
      _entries.remove(_cursor);
      _checked = false;
      return true;
    }

    final previous = _step(-1);
    if (previous == null) return false;

    _cursor = previous;
    _entries.remove(_cursor);
    _checked = false;
    return true;
  }

  /// Marks wrong letters. Cleared again by the next entry.
  void check() => _checked = true;

  /// Fills the cursor's slot with its answer.
  bool revealSlot() {
    final slot = currentSlot;
    if (slot == null) return false;

    for (var i = 0; i < slot.cells.length; i++) {
      _entries[slot.cells[i]] = slot.answer[i];
    }
    _checked = false;
    return true;
  }

  /// Clears every entry.
  void clear() {
    _entries.clear();
    _checked = false;
  }

  /// Moves the cursor one cell along the current direction.
  void _advance() {
    final next = _step(1);
    if (next != null) _cursor = next;
  }

  /// The cell [delta] steps along the current direction, skipping black
  /// squares and stopping at the edge.
  Cell? _step(int delta) {
    final (dr, dc) = _direction == Direction.across ? (0, delta) : (delta, 0);

    var cell = (_cursor.$1 + dr, _cursor.$2 + dc);
    while (inBounds(cell)) {
      if (!isBlack(cell)) return cell;
      cell = (cell.$1 + dr, cell.$2 + dc);
    }
    return null;
  }

  /// Derives the numbered slots from the grid.
  ///
  /// Numbering is computed rather than stored, so the clue numbers can never
  /// disagree with the grid they describe.
  List<Slot> _buildSlots() {
    final grid = puzzle.grid;
    final acrossByAnswer = {for (final c in puzzle.across) c.answer: c};
    final downByAnswer = {for (final c in puzzle.down) c.answer: c};

    final slots = <Slot>[];
    var number = 0;

    bool open(int r, int c) =>
        r >= 0 && r < size && c >= 0 && c < size && grid[r][c] != '#';

    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (!open(r, c)) continue;

        // A cell starts an across answer when it is open, has no open
        // neighbour to the left, and the run to the right is long enough.
        final startsAcross = !open(r, c - 1) && open(r, c + 1);
        final startsDown = !open(r - 1, c) && open(r + 1, c);
        if (!startsAcross && !startsDown) continue;

        number++;

        if (startsAcross) {
          final cells = <Cell>[];
          var col = c;
          while (open(r, col)) {
            cells.add((r, col));
            col++;
          }
          if (cells.length >= 3) {
            final answer = cells.map((p) => grid[p.$1][p.$2]).join();
            slots.add(
              Slot(
                number: number,
                direction: Direction.across,
                cells: cells,
                answer: answer,
                clue: acrossByAnswer[answer]?.text ?? '',
              ),
            );
          }
        }

        if (startsDown) {
          final cells = <Cell>[];
          var row = r;
          while (open(row, c)) {
            cells.add((row, c));
            row++;
          }
          if (cells.length >= 3) {
            final answer = cells.map((p) => grid[p.$1][p.$2]).join();
            slots.add(
              Slot(
                number: number,
                direction: Direction.down,
                cells: cells,
                answer: answer,
                clue: downByAnswer[answer]?.text ?? '',
              ),
            );
          }
        }
      }
    }

    return slots;
  }
}
