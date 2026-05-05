// Tests for Futoshiki puzzle logic.
import 'package:flutter_test/flutter_test.dart';

bool canPlace(List<List<int>> g, int r, int c, int v, int n) {
  for (int i = 0; i < n; i++) {
    if (g[r][i] == v || g[i][c] == v) return false;
  }
  return true;
}

// Constraint: cell (r1,c1) < cell (r2,c2)
class Constraint {
  final int r1, c1, r2, c2;
  const Constraint(this.r1, this.c1, this.r2, this.c2);
}

bool satisfiesConstraints(List<List<int>> board, List<Constraint> cons) {
  for (final con in cons) {
    final v1 = board[con.r1][con.c1];
    final v2 = board[con.r2][con.c2];
    if (v1 == 0 || v2 == 0) continue; // skip unfilled
    if (v1 >= v2) return false;
  }
  return true;
}

bool boardComplete(List<List<int>> board, List<List<int>> solution, int n) {
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (board[r][c] != solution[r][c]) return false;
    }
  }
  return true;
}

void main() {
  group('Futoshiki – canPlace', () {
    test('can place in empty grid', () {
      final g = List.generate(4, (_) => List.filled(4, 0));
      expect(canPlace(g, 0, 0, 2, 4), true);
    });

    test('blocked by row duplicate', () {
      final g = List.generate(4, (_) => List.filled(4, 0));
      g[1][2] = 3;
      expect(canPlace(g, 1, 0, 3, 4), false);
    });

    test('blocked by column duplicate', () {
      final g = List.generate(4, (_) => List.filled(4, 0));
      g[3][1] = 4;
      expect(canPlace(g, 0, 1, 4, 4), false);
    });
  });

  group('Futoshiki – satisfiesConstraints', () {
    test('satisfied constraint passes', () {
      final board = [[1, 2], [3, 4]];
      final cons = [const Constraint(0, 0, 0, 1)]; // 1 < 2
      expect(satisfiesConstraints(board, cons), true);
    });

    test('violated constraint fails', () {
      final board = [[3, 2], [1, 4]];
      final cons = [const Constraint(0, 0, 0, 1)]; // 3 < 2? No
      expect(satisfiesConstraints(board, cons), false);
    });

    test('unfilled cells (0) are skipped', () {
      final board = [[0, 2], [1, 4]];
      final cons = [const Constraint(0, 0, 0, 1)];
      expect(satisfiesConstraints(board, cons), true);
    });

    test('multiple constraints all satisfied', () {
      final board = [[1, 2, 3], [2, 3, 1], [3, 1, 2]];
      final cons = [
        const Constraint(0, 0, 0, 1),
        const Constraint(0, 1, 0, 2),
      ];
      expect(satisfiesConstraints(board, cons), true);
    });
  });

  group('Futoshiki – boardComplete', () {
    test('matching board returns true', () {
      final sol = [[1, 2], [2, 1]];
      final board = [[1, 2], [2, 1]];
      expect(boardComplete(board, sol, 2), true);
    });

    test('partial board returns false', () {
      final sol = [[1, 2], [2, 1]];
      final board = [[1, 0], [2, 1]];
      expect(boardComplete(board, sol, 2), false);
    });
  });
}
