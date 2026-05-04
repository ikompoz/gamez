// Tests for Sudoku core logic (isValid, hasConflict, checkSolved).
import 'package:flutter_test/flutter_test.dart';

const int _n = 9;

bool isValid(List<List<int>> board, int row, int col, int num) {
  for (var i = 0; i < _n; i++) {
    if (board[row][i] == num || board[i][col] == num) return false;
  }
  final br = (row ~/ 3) * 3, bc = (col ~/ 3) * 3;
  for (var r = br; r < br + 3; r++) {
    for (var c = bc; c < bc + 3; c++) {
      if (board[r][c] == num) return false;
    }
  }
  return true;
}

bool hasConflict(List<List<int>> board, int row, int col) {
  final val = board[row][col];
  if (val == 0) return false;
  for (var i = 0; i < _n; i++) {
    if (i != col && board[row][i] == val) return true;
    if (i != row && board[i][col] == val) return true;
  }
  final br = (row ~/ 3) * 3, bc = (col ~/ 3) * 3;
  for (var r = br; r < br + 3; r++) {
    for (var c = bc; c < bc + 3; c++) {
      if ((r != row || c != col) && board[r][c] == val) return true;
    }
  }
  return false;
}

bool isSolved(List<List<int>> board, List<List<int>> solution) {
  for (var r = 0; r < _n; r++) {
    for (var c = 0; c < _n; c++) {
      if (board[r][c] != solution[r][c]) return false;
    }
  }
  return true;
}

void main() {
  // A valid solved Sudoku grid
  final solved = [
    [5, 3, 4, 6, 7, 8, 9, 1, 2],
    [6, 7, 2, 1, 9, 5, 3, 4, 8],
    [1, 9, 8, 3, 4, 2, 5, 6, 7],
    [8, 5, 9, 7, 6, 1, 4, 2, 3],
    [4, 2, 6, 8, 5, 3, 7, 9, 1],
    [7, 1, 3, 9, 2, 4, 8, 5, 6],
    [9, 6, 1, 5, 3, 7, 2, 8, 4],
    [2, 8, 7, 4, 1, 9, 6, 3, 5],
    [3, 4, 5, 2, 8, 6, 1, 7, 9],
  ];

  group('Sudoku – isValid', () {
    test('returns false when number is already in row', () {
      final board = List.generate(9, (_) => List.filled(9, 0));
      board[0][0] = 5;
      expect(isValid(board, 0, 4, 5), false);
    });

    test('returns false when number is already in column', () {
      final board = List.generate(9, (_) => List.filled(9, 0));
      board[0][0] = 3;
      expect(isValid(board, 4, 0, 3), false);
    });

    test('returns false when number is already in 3×3 box', () {
      final board = List.generate(9, (_) => List.filled(9, 0));
      board[0][0] = 7;
      expect(isValid(board, 1, 1, 7), false);
    });

    test('returns true for valid placement', () {
      final board = List.generate(9, (_) => List.filled(9, 0));
      board[0][0] = 5;
      board[1][1] = 3;
      expect(isValid(board, 2, 2, 7), true);
    });
  });

  group('Sudoku – hasConflict', () {
    test('no conflict on zero cell', () {
      final board = List.generate(9, (_) => List.filled(9, 0));
      expect(hasConflict(board, 0, 0), false);
    });

    test('conflict detected in same row', () {
      final board = List.generate(9, (_) => List.filled(9, 0));
      board[0][0] = 4;
      board[0][5] = 4;
      expect(hasConflict(board, 0, 0), true);
    });

    test('conflict detected in same column', () {
      final board = List.generate(9, (_) => List.filled(9, 0));
      board[0][0] = 9;
      board[7][0] = 9;
      expect(hasConflict(board, 0, 0), true);
    });

    test('conflict detected in same box', () {
      final board = List.generate(9, (_) => List.filled(9, 0));
      board[0][0] = 2;
      board[2][2] = 2;
      expect(hasConflict(board, 0, 0), true);
    });

    test('no conflict when value is unique', () {
      final board = List.generate(9, (_) => List.filled(9, 0));
      board[4][4] = 6;
      expect(hasConflict(board, 4, 4), false);
    });
  });

  group('Sudoku – isSolved', () {
    test('correctly solved board returns true', () {
      expect(isSolved(solved, solved), true);
    });

    test('partially filled board returns false', () {
      final partial = solved.map((r) => List<int>.from(r)).toList();
      partial[0][0] = 0;
      expect(isSolved(partial, solved), false);
    });

    test('wrong cell returns false', () {
      final wrong = solved.map((r) => List<int>.from(r)).toList();
      wrong[8][8] = 1; // should be 9
      expect(isSolved(wrong, solved), false);
    });
  });
}
