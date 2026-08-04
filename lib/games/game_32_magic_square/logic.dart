/// Pure Magic Square logic — no Flutter dependencies, deterministic when
/// given a seeded [Random].
library;

import 'dart:math';

/// Board size.
enum MagicLevel {
  /// 3×3 with the numbers 1–9. There are exactly eight such squares.
  three(label: '3×3', size: 3),

  /// 4×4 with the numbers 1–16. There are 880 up to symmetry, so this is
  /// generated rather than enumerated.
  four(label: '4×4', size: 4);

  final String label;
  final int size;

  const MagicLevel({required this.label, required this.size});

  /// The sum every row, column and diagonal must reach.
  ///
  /// For 1..n² the total is n²(n²+1)/2 spread over n rows.
  int get magicConstant => size * (size * size + 1) ~/ 2;
}

/// A magic square in progress.
class MagicSquareGame {
  final MagicLevel level;
  final Random _random;

  /// Board edge length.
  late final int size;

  /// The answer used to seed the givens.
  late List<int> _solution;

  /// Cells fixed when the board was dealt; the player cannot change them.
  late Set<int> _givens;

  /// What the player has placed, by cell index. Null where empty.
  late List<int?> _grid;

  MagicSquareGame({
    this.level = MagicLevel.three,
    Random? random,
  }) : _random = random ?? Random() {
    size = level.size;
    newGame();
  }

  /// Builds a board from an explicit layout, for tests.
  MagicSquareGame.fromSolution(
    List<int> solution, {
    Set<int> givens = const {},
    this.level = MagicLevel.three,
    Random? random,
  }) : _random = random ?? Random() {
    size = sqrt(solution.length).round();
    _solution = List<int>.from(solution);
    _givens = Set.of(givens);
    _grid = [
      for (var i = 0; i < solution.length; i++)
        if (_givens.contains(i)) solution[i] else null,
    ];
  }

  int get cellCount => size * size;

  int get magicConstant => level.magicConstant;

  List<int> get solution => List.unmodifiable(_solution);

  Set<int> get givens => Set.unmodifiable(_givens);

  List<int?> get grid => List.unmodifiable(_grid);

  /// The number at [index], or null.
  int? valueAt(int index) => _grid[index];

  /// True when [index] was dealt and cannot be changed.
  bool isGiven(int index) => _givens.contains(index);

  bool inBounds(int index) => index >= 0 && index < cellCount;

  /// Numbers not yet placed, in order.
  List<int> get remainingNumbers {
    final used = _grid.whereType<int>().toSet();
    return [
      for (var n = 1; n <= cellCount; n++)
        if (!used.contains(n)) n,
    ];
  }

  int get placedCount => _grid.whereType<int>().length;

  /// Places [value] at [index]; pass null to clear it.
  ///
  /// A number already on the board is lifted from its old cell, which is
  /// what dragging it somewhere new means.
  bool place(int index, int? value) {
    if (!inBounds(index) || isGiven(index)) return false;
    if (value != null && (value < 1 || value > cellCount)) return false;

    if (value == null) {
      _grid[index] = null;
      return true;
    }

    final existing = _grid.indexOf(value);
    if (existing >= 0 && existing != index) {
      if (isGiven(existing)) return false;
      _grid[existing] = null;
    }

    _grid[index] = value;
    return true;
  }

  /// Clears every cell the player filled, keeping the givens.
  void clear() {
    for (var i = 0; i < cellCount; i++) {
      if (!isGiven(i)) _grid[i] = null;
    }
  }

  /// Fills in the answer.
  void revealSolution() {
    _grid = List<int?>.from(_solution);
  }

  /// A cell the player has not filled correctly, or null when none remain.
  int? hint() {
    for (var i = 0; i < cellCount; i++) {
      if (isGiven(i)) continue;
      if (_grid[i] != _solution[i]) return i;
    }
    return null;
  }

  /// Applies one hint.
  bool applyHint() {
    final index = hint();
    if (index == null) return false;

    return place(index, _solution[index]);
  }

  /// The numbers along a row.
  List<int?> rowAt(int row) =>
      [for (var c = 0; c < size; c++) _grid[row * size + c]];

  /// The numbers down a column.
  List<int?> columnAt(int col) =>
      [for (var r = 0; r < size; r++) _grid[r * size + col]];

  /// Top-left to bottom-right.
  List<int?> get mainDiagonal =>
      [for (var i = 0; i < size; i++) _grid[i * size + i]];

  /// Top-right to bottom-left.
  List<int?> get antiDiagonal =>
      [for (var i = 0; i < size; i++) _grid[i * size + (size - 1 - i)]];

  /// The sum of a line, or null when some cell is still empty.
  int? sumOf(List<int?> line) {
    var total = 0;
    for (final value in line) {
      if (value == null) return null;
      total += value;
    }
    return total;
  }

  /// True when a line is complete and hits the magic constant.
  bool isLineSatisfied(List<int?> line) => sumOf(line) == magicConstant;

  /// True when a line is complete and does not hit the constant.
  ///
  /// A part-filled line is never wrong — the player is still working.
  bool isLineBroken(List<int?> line) {
    final total = sumOf(line);
    return total != null && total != magicConstant;
  }

  /// True when every number is placed and every line hits the constant.
  ///
  /// Judged against the rules rather than a stored answer, so any of the
  /// valid arrangements counts. A 3×3 board dealt with three givens is
  /// ambiguous about 5% of the time, and every completion of it is a
  /// legitimate magic square.
  bool get isSolved {
    if (_grid.any((v) => v == null)) return false;

    // Every number 1..n² exactly once.
    if (_grid.whereType<int>().toSet().length != cellCount) return false;

    for (var i = 0; i < size; i++) {
      if (!isLineSatisfied(rowAt(i))) return false;
      if (!isLineSatisfied(columnAt(i))) return false;
    }
    return isLineSatisfied(mainDiagonal) && isLineSatisfied(antiDiagonal);
  }

  /// How many lines are complete and correct, out of the total.
  int get satisfiedLines {
    var count = 0;
    for (var i = 0; i < size; i++) {
      if (isLineSatisfied(rowAt(i))) count++;
      if (isLineSatisfied(columnAt(i))) count++;
    }
    if (isLineSatisfied(mainDiagonal)) count++;
    if (isLineSatisfied(antiDiagonal)) count++;
    return count;
  }

  /// Rows, columns and both diagonals.
  int get lineCount => size * 2 + 2;

  /// Deals a fresh board.
  void newGame() {
    _solution = _randomSquare();

    // Enough cells are given that the board is a puzzle rather than a blank
    // grid, but few enough that most of the work is the player's.
    final count = size == 3 ? 3 : 5;
    final indices = [for (var i = 0; i < cellCount; i++) i]
      ..shuffle(_random);

    _givens = indices.take(count).toSet();
    _grid = [
      for (var i = 0; i < cellCount; i++)
        if (_givens.contains(i)) _solution[i] else null,
    ];
  }

  /// A random magic square of the right size.
  List<int> _randomSquare() =>
      size == 3 ? _randomThree() : _randomFour();

  /// One of the eight 3×3 magic squares.
  ///
  /// Every 3×3 magic square is a rotation or reflection of the same one, so
  /// applying a random symmetry covers all of them — verified in the tests
  /// against an exhaustive enumeration.
  List<int> _randomThree() {
    var square = const [2, 7, 6, 9, 5, 1, 4, 3, 8];

    final turns = _random.nextInt(4);
    for (var i = 0; i < turns; i++) {
      square = _rotate(square);
    }
    return _random.nextBool() ? _reflect(square) : square;
  }

  /// A 4×4 magic square.
  ///
  /// Built from the classic doubly-even construction — fill 1..16 in order,
  /// then reverse the values on both diagonals of each 4×4 block.
  ///
  /// The eight rotations and reflections alone give only eight boards, so
  /// two further transformations are applied. Both are known to preserve
  /// the magic property of a 4×4 square, and the tests check that across
  /// many seeds rather than taking it on trust:
  ///
  ///  * swapping the two outer rows with each other, and likewise the two
  ///    outer columns, keeps every line summing the same;
  ///  * swapping the two middle rows and the two middle columns does too.
  List<int> _randomFour() {
    var square = List<int>.filled(16, 0);

    for (var r = 0; r < 4; r++) {
      for (var c = 0; c < 4; c++) {
        final index = r * 4 + c;
        final onDiagonal = (r % 4 == c % 4) || ((r % 4) + (c % 4) == 3);
        square[index] = onDiagonal ? 16 - index : index + 1;
      }
    }

    if (_random.nextBool()) square = _swapRows(square, 0, 3);
    if (_random.nextBool()) square = _swapColumns(square, 0, 3);
    if (_random.nextBool()) square = _swapRows(square, 1, 2);
    if (_random.nextBool()) square = _swapColumns(square, 1, 2);

    final turns = _random.nextInt(4);
    for (var i = 0; i < turns; i++) {
      square = _rotate(square);
    }
    return _random.nextBool() ? _reflect(square) : square;
  }

  /// Exchanges two whole rows.
  List<int> _swapRows(List<int> square, int a, int b) {
    final result = List<int>.from(square);
    for (var c = 0; c < size; c++) {
      result[a * size + c] = square[b * size + c];
      result[b * size + c] = square[a * size + c];
    }
    return result;
  }

  /// Exchanges two whole columns.
  List<int> _swapColumns(List<int> square, int a, int b) {
    final result = List<int>.from(square);
    for (var r = 0; r < size; r++) {
      result[r * size + a] = square[r * size + b];
      result[r * size + b] = square[r * size + a];
    }
    return result;
  }

  /// Turns a square a quarter-turn clockwise.
  List<int> _rotate(List<int> square) {
    final result = List<int>.filled(square.length, 0);
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        result[c * size + (size - 1 - r)] = square[r * size + c];
      }
    }
    return result;
  }

  /// Mirrors a square left to right.
  List<int> _reflect(List<int> square) {
    final result = List<int>.filled(square.length, 0);
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        result[r * size + (size - 1 - c)] = square[r * size + c];
      }
    }
    return result;
  }

  /// True when [square] is a magic square of 1..n².
  ///
  /// Static so the tests can check an arrangement without building a game
  /// around it.
  static bool isMagic(List<int> square) {
    final n = sqrt(square.length).round();
    if (n * n != square.length) return false;

    if (square.toSet().length != square.length) return false;
    for (var value = 1; value <= square.length; value++) {
      if (!square.contains(value)) return false;
    }

    final constant = n * (n * n + 1) ~/ 2;

    for (var i = 0; i < n; i++) {
      var row = 0;
      var col = 0;
      for (var j = 0; j < n; j++) {
        row += square[i * n + j];
        col += square[j * n + i];
      }
      if (row != constant || col != constant) return false;
    }

    var main = 0;
    var anti = 0;
    for (var i = 0; i < n; i++) {
      main += square[i * n + i];
      anti += square[i * n + (n - 1 - i)];
    }
    return main == constant && anti == constant;
  }
}
