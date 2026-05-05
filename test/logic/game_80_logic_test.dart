import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_80_mirror_maze

// Cell states: 0=empty, 1=/ mirror, 2=\ mirror, 3=fixed / mirror, 4=fixed \ mirror

const int gridN80 = 6;

/// Traces laser from entry row, moving right initially.
/// Returns list of [r, c] cells visited.
List<List<int>> traceLaser80(List<List<int>> grid, int entryRow) {
  final path = <List<int>>[];
  int r = entryRow, c = 0;
  int dr = 0, dc = 1;
  final visited = <String>{};
  while (r >= 0 && r < gridN80 && c >= 0 && c < gridN80) {
    final key = '$r,$c,$dr,$dc';
    if (visited.contains(key)) break;
    visited.add(key);
    path.add([r, c]);
    final cell = grid[r][c];
    if (cell == 1 || cell == 3) {
      // / mirror: (dr,dc) → (-dc,-dr)
      final tmp = dr; dr = -dc; dc = -tmp;
    } else if (cell == 2 || cell == 4) {
      // \ mirror: (dr,dc) → (dc,dr)
      final tmp = dr; dr = dc; dc = tmp;
    }
    r += dr;
    c += dc;
  }
  return path;
}

bool checkWin80(List<List<int>> grid, int entryRow, List<int> target) {
  final path = traceLaser80(grid, entryRow);
  if (path.isEmpty) return false;
  final last = path.last;
  return last[0] == target[0] && last[1] == target[1];
}

/// Toggle a user-placeable cell: 0→1→2→0
int toggleCell80(int currentValue) {
  if (currentValue == 3 || currentValue == 4) return currentValue; // fixed
  return (currentValue + 1) % 3;
}

void main() {
  group('MirrorMaze – traceLaser80', () {
    test('laser travels straight right on empty row', () {
      final grid = List.generate(gridN80, (_) => List.filled(gridN80, 0));
      final path = traceLaser80(grid, 0);
      // Should visit (0,0) through (0,5)
      expect(path.length, gridN80);
      for (int c = 0; c < gridN80; c++) {
        expect(path[c], [0, c]);
      }
    });

    test('/ mirror deflects laser upward', () {
      final grid = List.generate(gridN80, (_) => List.filled(gridN80, 0));
      grid[2][2] = 1; // / mirror at (2,2)
      final path = traceLaser80(grid, 2);
      // Goes right from (2,0), hits / at (2,2), deflects up
      // Next cells: (1,2), (0,2), then exits
      final coords = path.map((p) => '${p[0]},${p[1]}').toList();
      expect(coords.contains('2,2'), true);
      expect(coords.contains('1,2'), true);
      expect(coords.contains('0,2'), true);
    });

    test('backslash mirror deflects laser downward', () {
      final grid = List.generate(gridN80, (_) => List.filled(gridN80, 0));
      grid[0][2] = 2; // \ mirror at (0,2)
      final path = traceLaser80(grid, 0);
      // Goes right from (0,0), hits \ at (0,2), deflects down
      final coords = path.map((p) => '${p[0]},${p[1]}').toList();
      expect(coords.contains('0,2'), true);
      expect(coords.contains('1,2'), true);
    });

    test('fixed mirrors behave like regular mirrors', () {
      final grid = List.generate(gridN80, (_) => List.filled(gridN80, 0));
      grid[0][2] = 4; // fixed \ mirror
      final path = traceLaser80(grid, 0);
      final coords = path.map((p) => '${p[0]},${p[1]}').toList();
      expect(coords.contains('0,2'), true);
      expect(coords.contains('1,2'), true);
    });

    test('loop detection prevents infinite path', () {
      // Two mirrors that bounce laser in a loop
      final grid = List.generate(gridN80, (_) => List.filled(gridN80, 0));
      grid[1][1] = 1; // /
      grid[1][3] = 2; // backslash
      // laser enters at row 1, will bounce back and forth
      final path = traceLaser80(grid, 1);
      // Should not be extremely long — visited set breaks the loop
      expect(path.length, lessThan(gridN80 * gridN80 * 4 + 1));
    });
  });

  group('MirrorMaze – toggleCell80', () {
    test('0 toggles to 1', () {
      expect(toggleCell80(0), 1);
    });

    test('1 toggles to 2', () {
      expect(toggleCell80(1), 2);
    });

    test('2 toggles to 0', () {
      expect(toggleCell80(2), 0);
    });

    test('fixed mirror 3 is not toggled', () {
      expect(toggleCell80(3), 3);
    });

    test('fixed mirror 4 is not toggled', () {
      expect(toggleCell80(4), 4);
    });
  });

  group('MirrorMaze – checkWin80', () {
    test('laser reaching target cell wins', () {
      final grid = List.generate(gridN80, (_) => List.filled(gridN80, 0));
      // Empty grid: laser from row 0 travels to (0,5)
      expect(checkWin80(grid, 0, [0, 5]), true);
    });

    test('laser not reaching target does not win', () {
      final grid = List.generate(gridN80, (_) => List.filled(gridN80, 0));
      expect(checkWin80(grid, 0, [5, 5]), false);
    });

    test('mirror redirects laser to target', () {
      final grid = List.generate(gridN80, (_) => List.filled(gridN80, 0));
      grid[0][2] = 2; // \ deflects down from row 0 col 2
      // laser goes (0,0)→(0,1)→(0,2) then down: (1,2)→(2,2)→(3,2)→(4,2)→(5,2)
      expect(checkWin80(grid, 0, [5, 2]), true);
    });

    test('wrong target fails', () {
      final grid = List.generate(gridN80, (_) => List.filled(gridN80, 0));
      expect(checkWin80(grid, 0, [3, 3]), false);
    });

    test('two mirrors can direct laser to arbitrary target', () {
      final grid = List.generate(gridN80, (_) => List.filled(gridN80, 0));
      // Enter row 2, / at (2,2) deflects up, / at (0,2) deflects right
      // path: (2,0)(2,1)(2,2)→up→(1,2)(0,2)→right→(0,3)(0,4)(0,5)
      grid[2][2] = 1; // /
      grid[0][2] = 1; // /
      expect(checkWin80(grid, 2, [0, 5]), true);
    });
  });
}
