// Tests for Killer Sudoku logic.
import 'package:flutter_test/flutter_test.dart';

const _n = 6;

bool canPlace(List<List<int>> g, int r, int c, int v) {
  for (int i = 0; i < _n; i++) {
    if (g[r][i] == v || g[i][c] == v) return false;
  }
  return true;
}

bool cageSumOk(List<List<int>> board, List<List<int>> cells, int target) {
  int sum = 0;
  for (final cell in cells) {
    final v = board[cell[0]][cell[1]];
    if (v == 0) return true; // unfilled, skip check
    sum += v;
  }
  return sum == target;
}

bool cageNoDuplicates(List<List<int>> board, List<List<int>> cells) {
  final vals = <int>[];
  for (final cell in cells) {
    final v = board[cell[0]][cell[1]];
    if (v == 0) continue;
    if (vals.contains(v)) return false;
    vals.add(v);
  }
  return true;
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
  // Solution from source puzzle 1
  final solution = [
    [1, 2, 3, 4, 5, 6],
    [4, 5, 6, 1, 2, 3],
    [2, 3, 4, 5, 6, 1],
    [5, 6, 1, 2, 3, 4],
    [3, 4, 5, 6, 1, 2],
    [6, 1, 2, 3, 4, 5],
  ];

  group('KillerSudoku – canPlace', () {
    test('can place in empty grid', () {
      final g = List.generate(_n, (_) => List.filled(_n, 0));
      expect(canPlace(g, 0, 0, 1), true);
    });

    test('row conflict blocks placement', () {
      final g = List.generate(_n, (_) => List.filled(_n, 0));
      g[0][3] = 4;
      expect(canPlace(g, 0, 1, 4), false);
    });

    test('column conflict blocks placement', () {
      final g = List.generate(_n, (_) => List.filled(_n, 0));
      g[4][2] = 6;
      expect(canPlace(g, 0, 2, 6), false);
    });
  });

  group('KillerSudoku – cageSumOk', () {
    test('cage sum matches target', () {
      expect(cageSumOk(solution, [[0,0],[0,1]], 3), true); // 1+2=3
    });

    test('cage sum does not match', () {
      expect(cageSumOk(solution, [[0,0],[0,1]], 5), false);
    });

    test('unfilled cage cell skips check', () {
      final board = List.generate(_n, (_) => List.filled(_n, 0));
      expect(cageSumOk(board, [[0,0],[0,1]], 999), true);
    });
  });

  group('KillerSudoku – cageNoDuplicates', () {
    test('no duplicates in cage', () {
      expect(cageNoDuplicates(solution, [[0,0],[0,1],[0,2]]), true);
    });

    test('duplicate in cage fails', () {
      final board = List.generate(_n, (_) => List.filled(_n, 0));
      board[0][0] = 3;
      board[0][1] = 3;
      expect(cageNoDuplicates(board, [[0,0],[0,1]]), false);
    });

    test('zeros are ignored in duplicate check', () {
      final board = List.generate(_n, (_) => List.filled(_n, 0));
      board[0][0] = 2;
      expect(cageNoDuplicates(board, [[0,0],[0,1]]), true);
    });
  });

  group('KillerSudoku – boardMatchesSolution', () {
    test('solution matches itself', () {
      expect(boardMatchesSolution(solution, solution), true);
    });

    test('empty board does not match', () {
      final empty = List.generate(_n, (_) => List.filled(_n, 0));
      expect(boardMatchesSolution(empty, solution), false);
    });
  });
}
