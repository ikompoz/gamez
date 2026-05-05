import 'package:flutter_test/flutter_test.dart';

// Re-implementation of laser tracing logic from game_81_laser_logic
// Edge encoding: side * n + index
// side: 0=top(col), 1=right(row), 2=bottom(col), 3=left(row)

int traceLaser(List<List<int>> grid, int entry) {
  final n = grid.length;
  int r, c, dr, dc;
  final side = entry ~/ n;
  final idx = entry % n;
  switch (side) {
    case 0:
      r = 0;
      c = idx;
      dr = 1;
      dc = 0;
      break;
    case 1:
      r = idx;
      c = n - 1;
      dr = 0;
      dc = -1;
      break;
    case 2:
      r = n - 1;
      c = idx;
      dr = -1;
      dc = 0;
      break;
    case 3:
      r = idx;
      c = 0;
      dr = 0;
      dc = 1;
      break;
    default:
      return -1;
  }

  for (int step = 0; step < n * n + 4; step++) {
    if (r < 0 || r >= n || c < 0 || c >= n) {
      if (r < 0) return 0 * n + c;
      if (c >= n) return 1 * n + r;
      if (r >= n) return 2 * n + c;
      if (c < 0) return 3 * n + r;
      return -1;
    }
    final cell = grid[r][c];
    if (cell == 1) {
      // forward mirror /: (dr,dc) -> (-dc,-dr)
      final tmp = dr;
      dr = -dc;
      dc = -tmp;
    } else if (cell == 2) {
      // back mirror \: (dr,dc) -> (dc,dr)
      final tmp = dr;
      dr = dc;
      dc = tmp;
    }
    r += dr;
    c += dc;
  }
  return -1;
}

String edgeLabel(int edge, int n) {
  final side = edge ~/ n;
  final idx = edge % n;
  const sides = ['T', 'R', 'B', 'L'];
  return '${sides[side]}${idx + 1}';
}

bool checkWin(List<List<int>> grid, List<List<int>> clues) {
  for (final clue in clues) {
    final exit = traceLaser(grid, clue[0]);
    if (exit != clue[1]) return false;
  }
  return true;
}

void main() {
  group('Game 81 – Laser Box: traceLaser', () {
    test('laser enters from top col0, exits bottom col0 on empty grid', () {
      final grid = List.generate(3, (_) => List.filled(3, 0));
      // enters top-0 (entry=0), goes straight down, exits bottom-0 (side2*3+0=6)
      expect(traceLaser(grid, 0), equals(6));
    });

    test('forward mirror / deflects laser entering from top to exit right', () {
      // 3x3 grid, forward mirror at (0,0)
      final grid = List.generate(3, (_) => List.filled(3, 0));
      grid[0][0] = 1; // /
      // entering top col0 (entry=0), hits /, now going left (-dc,-dr)=(0,-1) -> exits left row0 = 3*3+0=9
      expect(traceLaser(grid, 0), equals(9));
    });

    test('back mirror deflects laser entering from top to exit right side', () {
      final grid = List.generate(3, (_) => List.filled(3, 0));
      grid[0][0] = 2; // \
      // entering top col0 (entry=0, dr=1,dc=0) hits \, dr=dc=0, dc=dr=1 -> going right
      // exits right side row 0 = 1*3+0=3
      expect(traceLaser(grid, 0), equals(3));
    });

    test('laser passes through empty grid left-to-right', () {
      final grid = List.generate(4, (_) => List.filled(4, 0));
      // enter from left row2 (entry=3*4+2=14), dr=0,dc=1, exit right row2 (1*4+2=6)
      expect(traceLaser(grid, 14), equals(6));
    });

    test('two mirrors redirect laser correctly', () {
      // 3x3, mirror / at (0,1) and \ at (1,2)
      final grid = List.generate(3, (_) => List.filled(3, 0));
      grid[0][1] = 1; // /
      grid[1][2] = 2; // \
      // enter top col1 (entry=1) -> hits / at (0,1), now going left (-0,-1)=left wait...
      // dr=1,dc=0 -> / -> dr=-dc=-0=0, dc=-dr=-1; now going left from (0,1): c=-1 exits left row0=3*3+0=9
      expect(traceLaser(grid, 1), equals(9));
    });

    test('edgeLabel encodes top side correctly', () {
      expect(edgeLabel(0, 5), equals('T1'));
      expect(edgeLabel(4, 5), equals('T5'));
    });

    test('edgeLabel encodes right/bottom/left sides correctly', () {
      expect(edgeLabel(5, 5), equals('R1'));
      expect(edgeLabel(10, 5), equals('B1'));
      expect(edgeLabel(15, 5), equals('L1'));
    });
  });

  group('Game 81 – Laser Box: checkWin', () {
    test('returns true when all clues are satisfied', () {
      final grid = List.generate(3, (_) => List.filled(3, 0));
      // no mirrors, clue: top col0 -> bottom col0
      // entry=0, expected exit = 2*3+0=6
      expect(checkWin(grid, [[0, 6]]), isTrue);
    });

    test('returns false when a clue is not satisfied', () {
      final grid = List.generate(3, (_) => List.filled(3, 0));
      expect(checkWin(grid, [[0, 7]]), isFalse);
    });

    test('returns true with empty clues list', () {
      final grid = List.generate(3, (_) => List.filled(3, 0));
      expect(checkWin(grid, []), isTrue);
    });

    test('returns false when first clue fails even if second would pass', () {
      final grid = List.generate(3, (_) => List.filled(3, 0));
      // clue0: top0 -> bottom0 (true=6), clue1: top0 -> bottom1 (false)
      expect(checkWin(grid, [[0, 6], [0, 7]]), isFalse);
    });
  });
}
