// Tests for Skyscrapers puzzle logic.
import 'package:flutter_test/flutter_test.dart';

int visible(List<int> line) {
  int count = 0, maxH = 0;
  for (final h in line) {
    if (h > maxH) { count++; maxH = h; }
  }
  return count;
}

bool canPlace(List<List<int>> g, int r, int c, int v, int n) {
  for (int i = 0; i < n; i++) {
    if (g[r][i] == v || g[i][c] == v) return false;
  }
  return true;
}

bool boardMatchesSolution(List<List<int>> board, List<List<int>> sol, int n) {
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (board[r][c] != sol[r][c]) return false;
    }
  }
  return true;
}

void main() {
  group('Skyscrapers – visible', () {
    test('[1,2,3,4] all visible', () {
      expect(visible([1, 2, 3, 4]), 4);
    });

    test('[4,3,2,1] only first visible', () {
      expect(visible([4, 3, 2, 1]), 1);
    });

    test('[2,1,4,3] sees 2: 2 and 4', () {
      expect(visible([2, 1, 4, 3]), 2);
    });

    test('[1,3,2,4] sees 3: 1,3,4', () {
      expect(visible([1, 3, 2, 4]), 3);
    });

    test('single element always 1', () {
      expect(visible([5]), 1);
    });
  });

  group('Skyscrapers – canPlace', () {
    test('can place in empty grid', () {
      final g = List.generate(4, (_) => List.filled(4, 0));
      expect(canPlace(g, 0, 0, 1, 4), true);
    });

    test('cannot place duplicate in row', () {
      final g = List.generate(4, (_) => List.filled(4, 0));
      g[0][1] = 3;
      expect(canPlace(g, 0, 0, 3, 4), false);
    });

    test('cannot place duplicate in column', () {
      final g = List.generate(4, (_) => List.filled(4, 0));
      g[2][0] = 2;
      expect(canPlace(g, 0, 0, 2, 4), false);
    });

    test('can place different value', () {
      final g = List.generate(4, (_) => List.filled(4, 0));
      g[0][1] = 3;
      g[1][0] = 2;
      expect(canPlace(g, 0, 0, 1, 4), true);
    });
  });

  group('Skyscrapers – boardMatchesSolution', () {
    test('identical boards match', () {
      final sol = [[1, 2], [2, 1]];
      final board = [[1, 2], [2, 1]];
      expect(boardMatchesSolution(board, sol, 2), true);
    });

    test('different boards do not match', () {
      final sol = [[1, 2], [2, 1]];
      final board = [[2, 1], [1, 2]];
      expect(boardMatchesSolution(board, sol, 2), false);
    });
  });
}
