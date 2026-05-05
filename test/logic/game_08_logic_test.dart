import 'package:flutter_test/flutter_test.dart';

// Re-implement core logic as top-level functions

/// Run-length encoding of a nonogram line.
/// Returns [0] for an all-empty line, otherwise the list of run lengths.
List<int> computeClue(List<int> line) {
  final clues = <int>[];
  int run = 0;
  for (final v in line) {
    if (v == 1) {
      run++;
    } else if (run > 0) {
      clues.add(run);
      run = 0;
    }
  }
  if (run > 0) clues.add(run);
  return clues.isEmpty ? [0] : clues;
}

/// Returns true when the board exactly matches the solution.
bool checkSolved(List<List<int>> board, List<List<int>> solution, int size) {
  for (var r = 0; r < size; r++) {
    for (var c = 0; c < size; c++) {
      final filled = board[r][c] == 1;
      final correct = solution[r][c] == 1;
      if (filled != correct) return false;
    }
  }
  return true;
}

void main() {
  group('Nonogram – computeClue', () {
    test('all-empty line returns [0]', () {
      expect(computeClue([0, 0, 0, 0]), [0]);
    });

    test('all-filled line returns [length]', () {
      expect(computeClue([1, 1, 1, 1]), [4]);
    });

    test('single run in the middle', () {
      expect(computeClue([0, 1, 1, 0]), [2]);
    });

    test('two separate runs', () {
      expect(computeClue([1, 0, 1, 1]), [1, 2]);
    });

    test('run at the very end of the line', () {
      expect(computeClue([0, 0, 1]), [1]);
    });

    test('alternating filled/empty cells', () {
      expect(computeClue([1, 0, 1, 0, 1]), [1, 1, 1]);
    });

    test('single filled cell', () {
      expect(computeClue([1]), [1]);
    });

    test('multiple runs of varying lengths', () {
      expect(computeClue([1, 1, 0, 1, 0, 1, 1, 1]), [2, 1, 3]);
    });
  });

  group('Nonogram – checkSolved', () {
    test('matching board and solution returns true', () {
      final solution = [
        [1, 0],
        [0, 1],
      ];
      final board = [
        [1, 0],
        [0, 1],
      ];
      expect(checkSolved(board, solution, 2), true);
    });

    test('board with wrong cell returns false', () {
      final solution = [
        [1, 0],
        [0, 1],
      ];
      final board = [
        [1, 1], // extra filled cell
        [0, 1],
      ];
      expect(checkSolved(board, solution, 2), false);
    });

    test('empty board vs all-empty solution returns true', () {
      final solution = [[0, 0], [0, 0]];
      final board    = [[0, 0], [0, 0]];
      expect(checkSolved(board, solution, 2), true);
    });

    test('board with mark-empty (2) on a filled solution cell returns false', () {
      // board[0][0] == 2 (marked empty), solution[0][0] == 1 (should be filled)
      final solution = [[1, 0], [0, 0]];
      final board    = [[2, 0], [0, 0]]; // 2 means marked-empty, not filled
      expect(checkSolved(board, solution, 2), false);
    });

    test('completely unfilled board vs non-empty solution returns false', () {
      final solution = [[1, 1], [1, 1]];
      final board    = [[0, 0], [0, 0]];
      expect(checkSolved(board, solution, 2), false);
    });
  });
}
