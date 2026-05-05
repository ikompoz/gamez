// Tests for Arrow Sudoku logic.
import 'package:flutter_test/flutter_test.dart';

const _n = 6;

bool canPlace(List<List<int>> g, int r, int c, int v) {
  for (int i = 0; i < _n; i++) {
    if (g[r][i] == v || g[i][c] == v) return false;
  }
  return true;
}

// Arrow constraint: circle value == sum of shaft cell values.
bool arrowSatisfied(List<List<int>> board, List<List<int>> arrow) {
  // arrow[0] = circle cell, arrow[1..] = shaft cells
  final circle = board[arrow[0][0]][arrow[0][1]];
  if (circle == 0) return true; // unfilled
  int shaftSum = 0;
  for (int i = 1; i < arrow.length; i++) {
    final v = board[arrow[i][0]][arrow[i][1]];
    if (v == 0) return true; // unfilled shaft
    shaftSum += v;
  }
  return circle == shaftSum;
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
  group('ArrowSudoku – canPlace', () {
    test('can place in empty grid', () {
      final g = List.generate(_n, (_) => List.filled(_n, 0));
      expect(canPlace(g, 0, 0, 3), true);
    });

    test('blocked by row conflict', () {
      final g = List.generate(_n, (_) => List.filled(_n, 0));
      g[2][4] = 5;
      expect(canPlace(g, 2, 0, 5), false);
    });

    test('blocked by column conflict', () {
      final g = List.generate(_n, (_) => List.filled(_n, 0));
      g[5][3] = 2;
      expect(canPlace(g, 0, 3, 2), false);
    });
  });

  group('ArrowSudoku – arrowSatisfied', () {
    test('satisfied when circle equals shaft sum', () {
      final board = List.generate(_n, (_) => List.filled(_n, 0));
      board[0][0] = 5; // circle
      board[0][1] = 2; // shaft 1
      board[0][2] = 3; // shaft 2
      final arrow = [[0, 0], [0, 1], [0, 2]];
      expect(arrowSatisfied(board, arrow), true);
    });

    test('violated when circle != shaft sum', () {
      final board = List.generate(_n, (_) => List.filled(_n, 0));
      board[0][0] = 4;
      board[0][1] = 2;
      board[0][2] = 3;
      final arrow = [[0, 0], [0, 1], [0, 2]];
      expect(arrowSatisfied(board, arrow), false);
    });

    test('unfilled circle skips check', () {
      final board = List.generate(_n, (_) => List.filled(_n, 0));
      board[0][1] = 2;
      board[0][2] = 3;
      // circle at (0,0) = 0 (unfilled)
      final arrow = [[0, 0], [0, 1], [0, 2]];
      expect(arrowSatisfied(board, arrow), true);
    });

    test('unfilled shaft cell skips check', () {
      final board = List.generate(_n, (_) => List.filled(_n, 0));
      board[0][0] = 5;
      board[0][1] = 2;
      // shaft (0,2) = 0
      final arrow = [[0, 0], [0, 1], [0, 2]];
      expect(arrowSatisfied(board, arrow), true);
    });
  });

  group('ArrowSudoku – boardMatchesSolution', () {
    test('identical boards match', () {
      final sol = List.generate(_n, (r) => List.generate(_n, (c) => (r + c) % _n + 1));
      expect(boardMatchesSolution(sol, sol), true);
    });

    test('different boards do not match', () {
      final sol = List.generate(_n, (r) => List.generate(_n, (c) => 1));
      final board = List.generate(_n, (r) => List.generate(_n, (c) => 2));
      expect(boardMatchesSolution(board, sol), false);
    });
  });
}
