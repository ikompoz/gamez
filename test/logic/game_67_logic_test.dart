import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_67_shakashaka/game_screen.dart

/// Cycles a white cell triangle state: 0→1→2→3→4→0
int shakaCycleTriangle(int cur) => (cur + 1) % 5;

/// Counts how many adjacent white cells have a non-zero triangle in [board].
int shakaAdjacentTriangleCount(
    int r, int c, int n, List<List<int>> black, List<List<int>> board) {
  int count = 0;
  for (final d in const [
    [-1, 0],
    [1, 0],
    [0, -1],
    [0, 1]
  ]) {
    final nr = r + d[0], nc = c + d[1];
    if (nr >= 0 &&
        nr < n &&
        nc >= 0 &&
        nc < n &&
        black[nr][nc] == 0 &&
        board[nr][nc] > 0) {
      count++;
    }
  }
  return count;
}

/// Returns true if the board matches the solution for all white cells.
bool shakaBoardMatchesSolution(
    int n, List<List<int>> black, List<List<int>> board, List<List<int>> solution) {
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (black[r][c] == 0 && board[r][c] != solution[r][c]) return false;
    }
  }
  return true;
}

/// Returns true if all clues on black cells are satisfied by [board].
bool shakaCluesSatisfied(
    int n, List<List<int>> black, List<List<int>> clues, List<List<int>> board) {
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (clues[r][c] == -1) continue;
      if (shakaAdjacentTriangleCount(r, c, n, black, board) != clues[r][c]) {
        return false;
      }
    }
  }
  return true;
}

/// Full win: board matches solution and all clues satisfied.
bool shakaCheckWin(int n, List<List<int>> black, List<List<int>> clues,
    List<List<int>> board, List<List<int>> solution) {
  if (!shakaBoardMatchesSolution(n, black, board, solution)) return false;
  return shakaCluesSatisfied(n, black, clues, board);
}

void main() {
  group('Shakashaka – shakaCycleTriangle', () {
    test('0 becomes 1', () {
      expect(shakaCycleTriangle(0), equals(1));
    });

    test('1 becomes 2', () {
      expect(shakaCycleTriangle(1), equals(2));
    });

    test('4 wraps to 0', () {
      expect(shakaCycleTriangle(4), equals(0));
    });

    test('2 becomes 3', () {
      expect(shakaCycleTriangle(2), equals(3));
    });

    test('3 becomes 4', () {
      expect(shakaCycleTriangle(3), equals(4));
    });
  });

  group('Shakashaka – shakaAdjacentTriangleCount', () {
    test('no triangles around black cell returns 0', () {
      final black = [
        [0, 1, 0],
        [0, 0, 0],
        [0, 0, 0]
      ];
      final board = List.generate(3, (_) => List.filled(3, 0));
      expect(shakaAdjacentTriangleCount(0, 1, 3, black, board), equals(0));
    });

    test('one adjacent white cell with triangle returns 1', () {
      final black = [
        [0, 1, 0],
        [0, 0, 0],
        [0, 0, 0]
      ];
      final board = List.generate(3, (_) => List.filled(3, 0));
      board[0][0] = 2; // triangle at white cell (0,0), adjacent to black (0,1)
      expect(shakaAdjacentTriangleCount(0, 1, 3, black, board), equals(1));
    });

    test('adjacent black cell is not counted', () {
      final black = [
        [1, 1, 0],
        [0, 0, 0],
        [0, 0, 0]
      ];
      final board = List.generate(3, (_) => List.filled(3, 0));
      board[0][0] = 3; // triangle on black cell (0,0) — should not count
      expect(shakaAdjacentTriangleCount(0, 1, 3, black, board), equals(0));
    });

    test('multiple adjacent triangles are counted', () {
      final black = [
        [0, 1, 0],
        [0, 0, 0],
        [0, 0, 0]
      ];
      final board = List.generate(3, (_) => List.filled(3, 0));
      board[0][0] = 1;
      board[0][2] = 2;
      board[1][1] = 3;
      // Adjacent to (0,1): left=(0,0)✓, right=(0,2)✓, down=(1,1)✓, up=OOB
      expect(shakaAdjacentTriangleCount(0, 1, 3, black, board), equals(3));
    });
  });

  group('Shakashaka – shakaBoardMatchesSolution', () {
    test('matching boards return true', () {
      final black = List.generate(3, (_) => List.filled(3, 0));
      final board = [
        [1, 2, 3],
        [0, 1, 0],
        [2, 0, 4]
      ];
      final solution = [
        [1, 2, 3],
        [0, 1, 0],
        [2, 0, 4]
      ];
      expect(shakaBoardMatchesSolution(3, black, board, solution), isTrue);
    });

    test('mismatch on white cell returns false', () {
      final black = List.generate(3, (_) => List.filled(3, 0));
      final board = [
        [1, 2, 3],
        [0, 0, 0],
        [0, 0, 0]
      ];
      final solution = [
        [1, 2, 3],
        [0, 1, 0],
        [0, 0, 0]
      ];
      expect(shakaBoardMatchesSolution(3, black, board, solution), isFalse);
    });

    test('black cells are ignored in comparison', () {
      final black = [
        [0, 1, 0],
        [0, 0, 0],
        [0, 0, 0]
      ];
      final board = [
        [1, 99, 3],
        [0, 0, 0],
        [0, 0, 0]
      ];
      final solution = [
        [1, 0, 3],
        [0, 0, 0],
        [0, 0, 0]
      ];
      // black[0][1]=1, so board[0][1] vs solution[0][1] is skipped
      expect(shakaBoardMatchesSolution(3, black, board, solution), isTrue);
    });
  });

  group('Shakashaka – shakaCluesSatisfied', () {
    test('no clues always satisfied', () {
      final black = List.generate(3, (_) => List.filled(3, 0));
      final clues = List.generate(3, (_) => List.filled(3, -1));
      final board = List.generate(3, (_) => List.filled(3, 0));
      expect(shakaCluesSatisfied(3, black, clues, board), isTrue);
    });

    test('clue 0 with no adjacent triangles is satisfied', () {
      final black = [
        [1, 0, 0],
        [0, 0, 0],
        [0, 0, 0]
      ];
      final clues = List.generate(3, (_) => List.filled(3, -1));
      clues[0][0] = 0;
      final board = List.generate(3, (_) => List.filled(3, 0));
      expect(shakaCluesSatisfied(3, black, clues, board), isTrue);
    });

    test('clue mismatch returns false', () {
      final black = [
        [1, 0, 0],
        [0, 0, 0],
        [0, 0, 0]
      ];
      final clues = List.generate(3, (_) => List.filled(3, -1));
      clues[0][0] = 2; // expects 2 but will find 0
      final board = List.generate(3, (_) => List.filled(3, 0));
      expect(shakaCluesSatisfied(3, black, clues, board), isFalse);
    });
  });
}
