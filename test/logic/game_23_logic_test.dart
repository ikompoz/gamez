import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_23_kakuro (Kakuro puzzle)

// White cells and their solutions for the fixed puzzle
const whiteCells = [(1, 2), (1, 3), (2, 2), (2, 3)];
const solMap = {(1, 2): 1, (1, 3): 3, (2, 2): 2, (2, 3): 1};

// Clue definitions: row 1 across = 4, row 2 across = 3
// col 2 down = 3, col 3 down = 4
const acrossClues = {1: 4, 2: 3};
const downClues = {2: 3, 3: 4};

// Check whether all white-cell inputs match the solution
bool isCorrect(Map<(int, int), int?> input) {
  for (final cell in whiteCells) {
    if (input[cell] != solMap[cell]) return false;
  }
  return true;
}

// Validate that a digit is in 1–9
bool isValidDigit(int? v) => v != null && v >= 1 && v <= 9;

// Compute the sum of a run of cells in the input
int runSum(Map<(int, int), int?> input, List<(int, int)> run) {
  int total = 0;
  for (final cell in run) {
    total += input[cell] ?? 0;
  }
  return total;
}

// Check across clue sum for a given row
bool acrossSumCorrect(Map<(int, int), int?> input, int row, int expectedSum) {
  final cells = whiteCells.where((c) => c.$1 == row).toList();
  return runSum(input, cells) == expectedSum;
}

// Check down clue sum for a given col
bool downSumCorrect(Map<(int, int), int?> input, int col, int expectedSum) {
  final cells = whiteCells.where((c) => c.$2 == col).toList();
  return runSum(input, cells) == expectedSum;
}

// Check no duplicates in a run
bool noRepeatsInRun(Map<(int, int), int?> input, List<(int, int)> run) {
  final vals = run.map((c) => input[c]).where((v) => v != null).toList();
  return vals.toSet().length == vals.length;
}

void main() {
  group('Kakuro – isCorrect', () {
    test('solution values pass', () {
      final input = Map<(int, int), int?>.from(solMap);
      expect(isCorrect(input), isTrue);
    });

    test('wrong value fails', () {
      final input = Map<(int, int), int?>.from(solMap);
      input[(1, 2)] = 9;
      expect(isCorrect(input), isFalse);
    });

    test('null value fails', () {
      final input = {for (final c in whiteCells) c: null as int?};
      expect(isCorrect(input), isFalse);
    });

    test('partial fill fails', () {
      final input = Map<(int, int), int?>.from(solMap);
      input[(2, 3)] = null;
      expect(isCorrect(input), isFalse);
    });
  });

  group('Kakuro – isValidDigit', () {
    test('null is invalid', () => expect(isValidDigit(null), isFalse));
    test('0 is invalid', () => expect(isValidDigit(0), isFalse));
    test('1 is valid', () => expect(isValidDigit(1), isTrue));
    test('9 is valid', () => expect(isValidDigit(9), isTrue));
    test('10 is invalid', () => expect(isValidDigit(10), isFalse));
  });

  group('Kakuro – runSum', () {
    test('solution across row 1 sums to 4', () {
      final input = Map<(int, int), int?>.from(solMap);
      final row1 = whiteCells.where((c) => c.$1 == 1).toList();
      expect(runSum(input, row1), 4); // 1 + 3
    });

    test('solution across row 2 sums to 3', () {
      final input = Map<(int, int), int?>.from(solMap);
      final row2 = whiteCells.where((c) => c.$1 == 2).toList();
      expect(runSum(input, row2), 3); // 2 + 1
    });

    test('null values count as 0', () {
      final input = {for (final c in whiteCells) c: null as int?};
      final row1 = whiteCells.where((c) => c.$1 == 1).toList();
      expect(runSum(input, row1), 0);
    });

    test('down col 2 sums to 3', () {
      final input = Map<(int, int), int?>.from(solMap);
      expect(downSumCorrect(input, 2, 3), isTrue); // 1+2=3
    });

    test('down col 3 sums to 4', () {
      final input = Map<(int, int), int?>.from(solMap);
      expect(downSumCorrect(input, 3, 4), isTrue); // 3+1=4
    });
  });

  group('Kakuro – noRepeatsInRun', () {
    test('unique values returns true', () {
      final input = Map<(int, int), int?>.from(solMap);
      final run = whiteCells.where((c) => c.$1 == 1).toList();
      expect(noRepeatsInRun(input, run), isTrue); // 1, 3 – unique
    });

    test('repeated values returns false', () {
      final input = Map<(int, int), int?>.from(solMap);
      input[(1, 3)] = 1; // duplicate of (1,2)
      final run = whiteCells.where((c) => c.$1 == 1).toList();
      expect(noRepeatsInRun(input, run), isFalse);
    });

    test('nulls ignored in repeat check', () {
      final input = {for (final c in whiteCells) c: null as int?};
      expect(noRepeatsInRun(input, whiteCells.toList()), isTrue);
    });
  });
}
