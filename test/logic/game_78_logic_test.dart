import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_78_parking_jam

const int gridSize78 = 6;

List<List<int>> buildGrid78(List<Map<String, dynamic>> cars) {
  final grid = List.generate(gridSize78, (_) => List.filled(gridSize78, -1));
  for (int i = 0; i < cars.length; i++) {
    final car = cars[i];
    if (car['exited'] == true) continue;
    final r = car['row'] as int;
    final c = car['col'] as int;
    final len = car['length'] as int;
    for (int j = 0; j < len; j++) {
      if (c + j < gridSize78) grid[r][c + j] = i;
    }
  }
  return grid;
}

bool checkWin78(List<Map<String, dynamic>> cars) {
  return cars.every((c) => c['exited'] == true);
}

/// Tries to move car cid to target column tc (horizontal cars only).
/// Marks car as exited if it slides to the right edge.
/// Returns true if move succeeded.
bool tryMove78(List<Map<String, dynamic>> cars, List<List<int>> grid, int cid, int tr, int tc) {
  final car = cars[cid];
  final cr = car['row'] as int;
  final cc = car['col'] as int;
  final len = car['length'] as int;
  if (tr != cr) return false;
  final destC = tc < cc ? tc : tc - len + 1;
  if (destC < 0 || destC + len > gridSize78) return false;
  bool ok = true;
  if (destC < cc) {
    for (int i = destC; i < cc; i++) {
      if (grid[cr][i] != -1) { ok = false; break; }
    }
  } else {
    for (int i = cc + len; i < destC + len; i++) {
      if (grid[cr][i] != -1) { ok = false; break; }
    }
  }
  if (!ok) return false;
  car['col'] = destC;
  if ((car['col'] as int) + len == gridSize78) {
    car['exited'] = true;
  }
  return true;
}

/// Whether a car exits after reaching the right edge.
bool carExitsAfterMove78(Map<String, dynamic> car) {
  return (car['col'] as int) + (car['length'] as int) == gridSize78;
}

void main() {
  group('ParkingJam – buildGrid78', () {
    test('car fills correct horizontal cells', () {
      final cars = [
        {'row': 0, 'col': 0, 'length': 2, 'exited': false},
      ];
      final grid = buildGrid78(cars);
      expect(grid[0][0], 0);
      expect(grid[0][1], 0);
      expect(grid[0][2], -1);
    });

    test('exited car not shown on grid', () {
      final cars = [
        {'row': 0, 'col': 0, 'length': 2, 'exited': true},
      ];
      final grid = buildGrid78(cars);
      expect(grid[0][0], -1);
      expect(grid[0][1], -1);
    });

    test('multiple cars on different rows', () {
      final cars = [
        {'row': 0, 'col': 0, 'length': 2, 'exited': false},
        {'row': 1, 'col': 3, 'length': 3, 'exited': false},
      ];
      final grid = buildGrid78(cars);
      expect(grid[0][0], 0);
      expect(grid[1][3], 1);
      expect(grid[1][5], 1);
    });
  });

  group('ParkingJam – checkWin78', () {
    test('all cars exited wins', () {
      final cars = [
        {'row': 0, 'col': 4, 'length': 2, 'exited': true},
        {'row': 1, 'col': 4, 'length': 2, 'exited': true},
      ];
      expect(checkWin78(cars), true);
    });

    test('one car not exited does not win', () {
      final cars = [
        {'row': 0, 'col': 4, 'length': 2, 'exited': true},
        {'row': 1, 'col': 2, 'length': 2, 'exited': false},
      ];
      expect(checkWin78(cars), false);
    });

    test('no cars vacuously wins', () {
      expect(checkWin78([]), true);
    });
  });

  group('ParkingJam – carExitsAfterMove78', () {
    test('car at col 4 with length 2 exits (4+2=6)', () {
      final car = {'row': 0, 'col': 4, 'length': 2, 'exited': false};
      expect(carExitsAfterMove78(car), true);
    });

    test('car at col 3 with length 2 does not exit', () {
      final car = {'row': 0, 'col': 3, 'length': 2, 'exited': false};
      expect(carExitsAfterMove78(car), false);
    });

    test('car at col 3 with length 3 exits (3+3=6)', () {
      final car = {'row': 0, 'col': 3, 'length': 3, 'exited': false};
      expect(carExitsAfterMove78(car), true);
    });
  });

  group('ParkingJam – tryMove78', () {
    test('car slides right to empty space', () {
      final cars = [
        {'row': 0, 'col': 0, 'length': 2, 'exited': false},
      ];
      final grid = buildGrid78(cars);
      final ok = tryMove78(cars, grid, 0, 0, 3);
      expect(ok, true);
      expect(cars[0]['col'], 2); // tc=3, len=2 → destC = 3-2+1 = 2
    });

    test('car exits when reaching right edge', () {
      final cars = [
        {'row': 0, 'col': 0, 'length': 2, 'exited': false},
      ];
      final grid = buildGrid78(cars);
      tryMove78(cars, grid, 0, 0, 5);
      expect(cars[0]['col'], 4); // 4+2=6=gridSize → exited
      expect(cars[0]['exited'], true);
    });

    test('car blocked by neighbor cannot move', () {
      final cars = [
        {'row': 0, 'col': 0, 'length': 2, 'exited': false},
        {'row': 0, 'col': 3, 'length': 2, 'exited': false},
      ];
      final grid = buildGrid78(cars);
      final ok = tryMove78(cars, grid, 0, 0, 5);
      expect(ok, false);
    });

    test('wrong row returns false', () {
      final cars = [
        {'row': 0, 'col': 0, 'length': 2, 'exited': false},
      ];
      final grid = buildGrid78(cars);
      final ok = tryMove78(cars, grid, 0, 1, 3);
      expect(ok, false);
    });
  });
}
