// Tests for Chain Sudoku (6x6 Jigsaw Sudoku) logic.
import 'package:flutter_test/flutter_test.dart';

const _n = 6;

bool isLatinSquare(List<List<int>> board) {
  for (int r = 0; r < _n; r++) {
    final row = board[r].toSet();
    if (row.length != _n || row.min() != 1 || row.max() != _n) return false;
  }
  for (int c = 0; c < _n; c++) {
    final col = {for (int r = 0; r < _n; r++) board[r][c]};
    if (col.length != _n || col.min() != 1 || col.max() != _n) return false;
  }
  return true;
}

extension _SetExt on Set<int> {
  int min() => reduce((a, b) => a < b ? a : b);
  int max() => reduce((a, b) => a > b ? a : b);
}

bool regionValid(List<List<int>> board, List<List<int>> regionMap, int regionId) {
  final vals = <int>[];
  for (int r = 0; r < _n; r++) {
    for (int c = 0; c < _n; c++) {
      if (regionMap[r][c] == regionId) vals.add(board[r][c]);
    }
  }
  return vals.toSet().length == vals.length && vals.every((v) => v >= 1 && v <= _n);
}

bool boardMatchesSolution(List<List<int>> board, List<List<int>> solution) {
  for (int r = 0; r < _n; r++) {
    for (int c = 0; c < _n; c++) {
      if (board[r][c] != solution[r][c]) return false;
    }
  }
  return true;
}

void main() {
  // Known solution from the source
  final solution = [
    [3, 4, 2, 5, 1, 6],
    [1, 2, 6, 3, 5, 4],
    [6, 5, 4, 1, 2, 3],
    [5, 6, 3, 2, 4, 1],
    [2, 3, 1, 4, 6, 5],
    [4, 1, 5, 6, 3, 2],
  ];


  group('ChainSudoku – isLatinSquare', () {
    test('known solution is a Latin square', () {
      expect(isLatinSquare(solution), true);
    });

    test('board with duplicate in row fails', () {
      final bad = solution.map((r) => List<int>.from(r)).toList();
      bad[0][1] = bad[0][0]; // duplicate in row 0
      expect(isLatinSquare(bad), false);
    });

    test('board with duplicate in column fails', () {
      final bad = solution.map((r) => List<int>.from(r)).toList();
      bad[1][0] = bad[0][0]; // duplicate in column 0
      expect(isLatinSquare(bad), false);
    });
  });

  group('ChainSudoku – regionValid', () {
    final simpleRegion = [
      [0, 0, 0, 1, 1, 1],
      [0, 0, 0, 1, 1, 1],
      [2, 2, 2, 3, 3, 3],
      [2, 2, 2, 3, 3, 3],
      [4, 4, 4, 5, 5, 5],
      [4, 4, 4, 5, 5, 5],
    ];

    test('region 0 with all distinct 1-6 is valid', () {
      // Region 0: board values at (0,0),(0,1),(0,2),(1,0),(1,1),(1,2) = 1,2,3,2,3,4 — duplicates
      // Use a board where region 0 = {1,2,3,4,5,6}
      final b = [
        [1, 2, 3, 0, 0, 0],
        [4, 5, 6, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
      ];
      expect(regionValid(b, simpleRegion, 0), true);
    });

    test('region with duplicate is invalid', () {
      final b = [
        [1, 1, 3, 0, 0, 0],
        [4, 5, 6, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
      ];
      expect(regionValid(b, simpleRegion, 0), false);
    });

    test('region with out-of-range value is invalid', () {
      final b = [
        [1, 2, 7, 0, 0, 0],
        [4, 5, 6, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
        [0, 0, 0, 0, 0, 0],
      ];
      expect(regionValid(b, simpleRegion, 0), false);
    });
  });

  group('ChainSudoku – boardMatchesSolution', () {
    test('solution matches itself', () {
      expect(boardMatchesSolution(solution, solution), true);
    });

    test('different board does not match', () {
      final bad = solution.map((r) => List<int>.from(r)).toList();
      bad[0][0] = 0;
      expect(boardMatchesSolution(bad, solution), false);
    });
  });
}
