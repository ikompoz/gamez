import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_76_rush_hour

const int gridSize76 = 6;

List<List<int>> buildGrid76(List<Map<String, dynamic>> cars) {
  final grid = List.generate(gridSize76, (_) => List.filled(gridSize76, -1));
  for (final car in cars) {
    final r = car['row'] as int;
    final c = car['col'] as int;
    final len = car['length'] as int;
    final h = car['horizontal'] as bool;
    final id = car['id'] as int;
    for (int i = 0; i < len; i++) {
      if (h) {
        grid[r][c + i] = id;
      } else {
        grid[r + i][c] = id;
      }
    }
  }
  return grid;
}

/// Returns true if the red car (id=0) can be moved to col such that
/// its right edge reaches the right wall.
bool checkWin76(List<Map<String, dynamic>> cars) {
  final red = cars.firstWhere((c) => c['id'] == 0);
  return (red['col'] as int) + (red['length'] as int) == gridSize76;
}

/// Attempt to move a horizontal car to target column tc. Returns whether
/// the move succeeded.
bool tryMoveHorizontal76(
    List<Map<String, dynamic>> cars, List<List<int>> grid, int carId, int tr, int tc) {
  final car = cars.firstWhere((c) => c['id'] == carId);
  if (!(car['horizontal'] as bool)) return false;
  final cr = car['row'] as int;
  final cc = car['col'] as int;
  final len = car['length'] as int;
  if (tr != cr) return false;

  bool ok = true;
  if (tc > cc + len - 1) {
    for (int i = cc + len; i <= tc; i++) {
      if (grid[cr][i] != -1) { ok = false; break; }
    }
    if (ok) car['col'] = tc - len + 1;
  } else {
    for (int i = tc; i < cc; i++) {
      if (grid[cr][i] != -1) { ok = false; break; }
    }
    if (ok) car['col'] = tc;
  }
  return ok;
}

void main() {
  group('RushHour – buildGrid76', () {
    test('horizontal car fills correct cells', () {
      final cars = [
        {'id': 0, 'row': 2, 'col': 0, 'length': 2, 'horizontal': true},
      ];
      final grid = buildGrid76(cars);
      expect(grid[2][0], 0);
      expect(grid[2][1], 0);
      expect(grid[2][2], -1);
    });

    test('vertical car fills correct cells', () {
      final cars = [
        {'id': 1, 'row': 0, 'col': 3, 'length': 3, 'horizontal': false},
      ];
      final grid = buildGrid76(cars);
      expect(grid[0][3], 1);
      expect(grid[1][3], 1);
      expect(grid[2][3], 1);
      expect(grid[3][3], -1);
    });

    test('multiple cars placed correctly', () {
      final cars = [
        {'id': 0, 'row': 2, 'col': 0, 'length': 2, 'horizontal': true},
        {'id': 1, 'row': 0, 'col': 1, 'length': 2, 'horizontal': false},
      ];
      final grid = buildGrid76(cars);
      expect(grid[2][0], 0);
      expect(grid[0][1], 1);
      expect(grid[1][1], 1);
    });

    test('empty grid has all -1', () {
      final grid = buildGrid76([]);
      for (final row in grid) {
        for (final cell in row) {
          expect(cell, -1);
        }
      }
    });
  });

  group('RushHour – checkWin76', () {
    test('red car at col 4 with length 2 wins', () {
      final cars = [
        {'id': 0, 'row': 2, 'col': 4, 'length': 2, 'horizontal': true},
      ];
      expect(checkWin76(cars), true);
    });

    test('red car at col 3 with length 2 does not win', () {
      final cars = [
        {'id': 0, 'row': 2, 'col': 3, 'length': 2, 'horizontal': true},
      ];
      expect(checkWin76(cars), false);
    });

    test('red car at col 0 does not win', () {
      final cars = [
        {'id': 0, 'row': 2, 'col': 0, 'length': 2, 'horizontal': true},
      ];
      expect(checkWin76(cars), false);
    });

    test('red car with length 3 at col 3 wins', () {
      final cars = [
        {'id': 0, 'row': 2, 'col': 3, 'length': 3, 'horizontal': true},
      ];
      expect(checkWin76(cars), true);
    });
  });

  group('RushHour – tryMoveHorizontal76', () {
    test('car slides right to empty cells', () {
      final cars = [
        {'id': 0, 'row': 2, 'col': 0, 'length': 2, 'horizontal': true},
      ];
      final grid = buildGrid76(cars);
      final ok = tryMoveHorizontal76(cars, grid, 0, 2, 4);
      expect(ok, true);
      expect(cars[0]['col'], 3); // tc=4, len=2 → col = 4 - 2 + 1 = 3
    });

    test('car blocked by another car cannot move', () {
      final cars = [
        {'id': 0, 'row': 2, 'col': 0, 'length': 2, 'horizontal': true},
        {'id': 1, 'row': 2, 'col': 3, 'length': 2, 'horizontal': true},
      ];
      final grid = buildGrid76(cars);
      final ok = tryMoveHorizontal76(cars, grid, 0, 2, 4);
      expect(ok, false);
    });

    test('vertical car cannot be moved horizontally', () {
      final cars = [
        {'id': 1, 'row': 0, 'col': 3, 'length': 3, 'horizontal': false},
      ];
      final grid = buildGrid76(cars);
      final ok = tryMoveHorizontal76(cars, grid, 1, 0, 2);
      expect(ok, false);
    });

    test('wrong row returns false', () {
      final cars = [
        {'id': 0, 'row': 2, 'col': 0, 'length': 2, 'horizontal': true},
      ];
      final grid = buildGrid76(cars);
      final ok = tryMoveHorizontal76(cars, grid, 0, 3, 4);
      expect(ok, false);
    });
  });
}
