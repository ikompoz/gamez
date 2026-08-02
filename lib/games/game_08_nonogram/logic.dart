/// Pure Nonogram (Picross) logic — no Flutter dependencies, deterministic
/// when given a seeded [Random].
library;

import 'dart:math';

/// What the player has marked in a cell.
enum CellMark {
  /// Undecided.
  unknown,

  /// Believed filled.
  filled,

  /// Believed empty — a working note, not required to solve.
  crossed,
}

/// Difficulty, expressed as the chance a cell is filled and the board size.
///
/// Density near 0.5 produces noisy, ambiguous puzzles; a lower density gives
/// longer runs of empty cells and cleaner deductions.
enum NonogramLevel {
  easy(label: 'Easy', size: 5, density: 0.55),
  medium(label: 'Medium', size: 10, density: 0.5),
  hard(label: 'Hard', size: 15, density: 0.48);

  final String label;
  final int size;
  final double density;

  const NonogramLevel({
    required this.label,
    required this.size,
    required this.density,
  });
}

/// A nonogram puzzle: a hidden picture described by run-length clues.
class NonogramGame {
  final NonogramLevel level;
  final Random _random;

  /// True where the solution has a filled cell.
  late List<List<bool>> _solution;

  late List<List<CellMark>> _marks;
  late List<List<int>> _rowClues;
  late List<List<int>> _colClues;

  int _mistakes = 0;

  NonogramGame({
    this.level = NonogramLevel.medium,
    Random? random,
  }) : _random = random ?? Random() {
    newGame();
  }

  /// Builds a puzzle from an explicit solution, for tests.
  NonogramGame.fromSolution(
    List<List<bool>> solution, {
    this.level = NonogramLevel.medium,
    Random? random,
  }) : _random = random ?? Random() {
    _solution = [for (final row in solution) List<bool>.from(row)];
    _resetMarks();
    _computeClues();
  }

  int get size => _solution.length;

  List<List<CellMark>> get marks => List.unmodifiable(
        _marks.map(List<CellMark>.unmodifiable),
      );

  List<List<int>> get rowClues => List.unmodifiable(
        _rowClues.map(List<int>.unmodifiable),
      );

  List<List<int>> get colClues => List.unmodifiable(
        _colClues.map(List<int>.unmodifiable),
      );

  /// The hidden picture. Exposed so a finished board can be revealed.
  List<List<bool>> get solution => List.unmodifiable(
        _solution.map(List<bool>.unmodifiable),
      );

  int get mistakes => _mistakes;

  /// Filled cells the player still has to find.
  int get remaining {
    var count = 0;
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (_solution[r][c] && _marks[r][c] != CellMark.filled) count++;
      }
    }
    return count;
  }

  /// True when every filled cell — and only those — is marked filled.
  bool get isSolved {
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        final marked = _marks[r][c] == CellMark.filled;
        if (marked != _solution[r][c]) return false;
      }
    }
    return true;
  }

  /// Generates a fresh puzzle that can be solved by deduction alone.
  void newGame() {
    // Reject boards that need guessing, and boards that are trivially empty.
    for (var attempt = 0; attempt < 40; attempt++) {
      _solution = _randomSolution();
      _computeClues();
      if (_isDegenerate()) continue;
      if (hasUniqueSolution()) break;
    }
    // If no candidate passed, the last one still plays; clues always match
    // the solution, so the puzzle is valid even when it needs a guess.
    _resetMarks();
    _mistakes = 0;
  }

  void _resetMarks() {
    _marks = List.generate(
      _solution.length,
      (_) => List.filled(_solution.length, CellMark.unknown),
    );
  }

  List<List<bool>> _randomSolution() => List.generate(
        level.size,
        (_) => List.generate(
          level.size,
          (_) => _random.nextDouble() < level.density,
        ),
      );

  /// True when the board is empty, full, or nearly so — technically valid but
  /// not worth playing.
  bool _isDegenerate() {
    final filled = _solution.expand((row) => row).where((v) => v).length;
    final total = size * size;
    return filled < total * 0.25 || filled > total * 0.8;
  }

  void _computeClues() {
    _rowClues = [for (final row in _solution) runsOf(row)];
    _colClues = [
      for (var c = 0; c < size; c++)
        runsOf([for (var r = 0; r < size; r++) _solution[r][c]]),
    ];
  }

  /// Run lengths of consecutive filled cells in [line].
  ///
  /// An empty line is described by a single `0`, which is how nonograms
  /// conventionally show "nothing here".
  static List<int> runsOf(List<bool> line) {
    final runs = <int>[];
    var run = 0;
    for (final filled in line) {
      if (filled) {
        run++;
      } else if (run > 0) {
        runs.add(run);
        run = 0;
      }
    }
    if (run > 0) runs.add(run);
    return runs.isEmpty ? [0] : runs;
  }

  /// Every arrangement of [clues] across a line of [length] cells.
  static List<List<bool>> lineCandidates(List<int> clues, int length) {
    if (clues.isEmpty || (clues.length == 1 && clues.first == 0)) {
      return [List.filled(length, false)];
    }

    final results = <List<bool>>[];

    void place(int clueIndex, int start, List<bool> current) {
      if (clueIndex == clues.length) {
        results.add(List<bool>.from(current));
        return;
      }
      final run = clues[clueIndex];
      // Every later run needs its own cells plus one separating gap.
      final remainingNeeded = clues
          .skip(clueIndex + 1)
          .fold(0, (sum, value) => sum + value + 1);

      for (var offset = start;
          offset + run + remainingNeeded <= length;
          offset++) {
        final next = List<bool>.from(current);
        for (var i = 0; i < run; i++) {
          next[offset + i] = true;
        }
        // A gap of at least one separates runs.
        place(clueIndex + 1, offset + run + 1, next);
      }
    }

    place(0, 0, List.filled(length, false));
    return results;
  }

  /// True when the clues admit exactly one solution.
  ///
  /// A nonogram with several solutions forces the player to guess, which is
  /// the difference between a puzzle and a coin flip. The original generator
  /// filled cells at random and never checked.
  bool hasUniqueSolution() {
    // Enumerating whole boards is exponential, so this uses constraint
    // propagation: repeatedly keep only the candidates consistent with what
    // is already forced, and check nothing stays ambiguous.
    final rowOptions = [
      for (final clues in _rowClues) lineCandidates(clues, size),
    ];

    // A pathological clue set can explode; treat that as "not verified".
    for (final options in rowOptions) {
      if (options.length > 20000) return false;
    }

    // known[r][c] is null while undetermined.
    final known = List.generate(size, (_) => List<bool?>.filled(size, null));

    var changed = true;
    while (changed) {
      changed = false;

      for (var r = 0; r < size; r++) {
        final viable = [
          for (final candidate in rowOptions[r])
            if (_matchesKnownRow(candidate, known[r])) candidate,
        ];
        if (viable.isEmpty) return false;
        rowOptions[r] = viable;

        for (var c = 0; c < size; c++) {
          if (known[r][c] != null) continue;
          final first = viable.first[c];
          if (viable.every((candidate) => candidate[c] == first)) {
            known[r][c] = first;
            changed = true;
          }
        }
      }

      // Column constraints, applied to the same known grid.
      for (var c = 0; c < size; c++) {
        final column = [for (var r = 0; r < size; r++) known[r][c]];
        final options = [
          for (final candidate in lineCandidates(_colClues[c], size))
            if (_matchesKnownRow(candidate, column)) candidate,
        ];
        if (options.isEmpty) return false;

        for (var r = 0; r < size; r++) {
          if (known[r][c] != null) continue;
          final first = options.first[r];
          if (options.every((candidate) => candidate[r] == first)) {
            known[r][c] = first;
            changed = true;
          }
        }
      }
    }

    // Solvable by deduction only if nothing is left undetermined.
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (known[r][c] == null) return false;
      }
    }
    return true;
  }

  static bool _matchesKnownRow(List<bool> candidate, List<bool?> known) {
    for (var i = 0; i < candidate.length; i++) {
      final fixed = known[i];
      if (fixed != null && candidate[i] != fixed) return false;
    }
    return true;
  }

  /// Cycles the mark on a cell: unknown to filled, filled to unknown.
  ///
  /// Returns true when the new mark contradicts the solution, so the UI can
  /// react. Marking is never blocked — players are allowed to be wrong.
  bool toggleFilled(int row, int col) {
    if (isSolved) return false;

    final next = _marks[row][col] == CellMark.filled
        ? CellMark.unknown
        : CellMark.filled;
    _marks[row][col] = next;

    final wrong = next == CellMark.filled && !_solution[row][col];
    if (wrong) _mistakes++;
    return wrong;
  }

  /// Cycles the "definitely empty" note on a cell.
  void toggleCrossed(int row, int col) {
    if (isSolved) return;
    _marks[row][col] = _marks[row][col] == CellMark.crossed
        ? CellMark.unknown
        : CellMark.crossed;
  }

  /// Clears every mark, keeping the same puzzle.
  void clearMarks() {
    _resetMarks();
    _mistakes = 0;
  }

  /// True when the clue at [index] of [row]'s clues is already satisfied.
  ///
  /// Used to grey out clues the player has accounted for.
  bool isRowComplete(int row) {
    final marked = [
      for (var c = 0; c < size; c++) _marks[row][c] == CellMark.filled,
    ];
    return _listEquals(runsOf(marked), _rowClues[row]);
  }

  bool isColComplete(int col) {
    final marked = [
      for (var r = 0; r < size; r++) _marks[r][col] == CellMark.filled,
    ];
    return _listEquals(runsOf(marked), _colClues[col]);
  }

  static bool _listEquals(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}
