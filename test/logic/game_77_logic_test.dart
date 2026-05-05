import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_77_unblock_me

const int gridSize77 = 5;

List<List<int>> buildGrid77(List<Map<String, dynamic>> blocks) {
  final grid = List.generate(gridSize77, (_) => List.filled(gridSize77, -1));
  for (int i = 0; i < blocks.length; i++) {
    final b = blocks[i];
    final r = b['row'] as int;
    final c = b['col'] as int;
    final len = b['length'] as int;
    final h = b['horizontal'] as bool;
    for (int j = 0; j < len; j++) {
      if (h) {
        grid[r][c + j] = i;
      } else {
        grid[r + j][c] = i;
      }
    }
  }
  return grid;
}

bool checkWin77(List<Map<String, dynamic>> blocks) {
  final target = blocks.firstWhere((b) => b['isTarget'] == true);
  final c = target['col'] as int;
  final len = target['length'] as int;
  return c + len == gridSize77;
}

/// Try moving a horizontal block to column tc. Returns true on success.
bool tryMoveH77(List<Map<String, dynamic>> blocks, List<List<int>> grid, int bid, int tr, int tc) {
  final b = blocks[bid];
  if (!(b['horizontal'] as bool)) return false;
  final br = b['row'] as int;
  final bc = b['col'] as int;
  final len = b['length'] as int;
  if (tr != br) return false;
  final destC = tc < bc ? tc : tc - len + 1;
  if (destC < 0 || destC + len > gridSize77) return false;
  bool ok = true;
  if (destC < bc) {
    for (int i = destC; i < bc; i++) {
      if (grid[br][i] != -1) { ok = false; break; }
    }
  } else {
    for (int i = bc + len; i < destC + len; i++) {
      if (grid[br][i] != -1) { ok = false; break; }
    }
  }
  if (ok) b['col'] = destC;
  return ok;
}

/// Try moving a vertical block to row tr. Returns true on success.
bool tryMoveV77(List<Map<String, dynamic>> blocks, List<List<int>> grid, int bid, int tr, int tc) {
  final b = blocks[bid];
  if (b['horizontal'] as bool) return false;
  final br = b['row'] as int;
  final bc = b['col'] as int;
  final len = b['length'] as int;
  if (tc != bc) return false;
  final destR = tr < br ? tr : tr - len + 1;
  if (destR < 0 || destR + len > gridSize77) return false;
  bool ok = true;
  if (destR < br) {
    for (int i = destR; i < br; i++) {
      if (grid[i][bc] != -1) { ok = false; break; }
    }
  } else {
    for (int i = br + len; i < destR + len; i++) {
      if (grid[i][bc] != -1) { ok = false; break; }
    }
  }
  if (ok) b['row'] = destR;
  return ok;
}

void main() {
  group('UnblockMe – buildGrid77', () {
    test('horizontal block fills row correctly', () {
      final blocks = [
        {'row': 2, 'col': 0, 'length': 2, 'horizontal': true, 'isTarget': true},
      ];
      final grid = buildGrid77(blocks);
      expect(grid[2][0], 0);
      expect(grid[2][1], 0);
      expect(grid[2][2], -1);
    });

    test('vertical block fills column correctly', () {
      final blocks = [
        {'row': 0, 'col': 1, 'length': 3, 'horizontal': false, 'isTarget': false},
      ];
      final grid = buildGrid77(blocks);
      expect(grid[0][1], 0);
      expect(grid[1][1], 0);
      expect(grid[2][1], 0);
      expect(grid[3][1], -1);
    });

    test('empty blocks list gives all -1 grid', () {
      final grid = buildGrid77([]);
      for (final row in grid) {
        for (final cell in row) {
          expect(cell, -1);
        }
      }
    });
  });

  group('UnblockMe – checkWin77', () {
    test('target block at col 3 with length 2 wins (3+2=5)', () {
      final blocks = [
        {'row': 2, 'col': 3, 'length': 2, 'horizontal': true, 'isTarget': true},
      ];
      expect(checkWin77(blocks), true);
    });

    test('target block at col 2 with length 2 does not win', () {
      final blocks = [
        {'row': 2, 'col': 2, 'length': 2, 'horizontal': true, 'isTarget': true},
      ];
      expect(checkWin77(blocks), false);
    });

    test('target block at col 0 does not win', () {
      final blocks = [
        {'row': 2, 'col': 0, 'length': 2, 'horizontal': true, 'isTarget': true},
      ];
      expect(checkWin77(blocks), false);
    });

    test('target with length 3 at col 2 wins (2+3=5)', () {
      final blocks = [
        {'row': 1, 'col': 2, 'length': 3, 'horizontal': true, 'isTarget': true},
      ];
      expect(checkWin77(blocks), true);
    });
  });

  group('UnblockMe – tryMoveH77', () {
    test('horizontal block slides right successfully', () {
      final blocks = [
        {'row': 2, 'col': 0, 'length': 2, 'horizontal': true, 'isTarget': true},
      ];
      final grid = buildGrid77(blocks);
      final ok = tryMoveH77(blocks, grid, 0, 2, 3);
      expect(ok, true);
      expect(blocks[0]['col'], 2); // tc=3, len=2, destC = 3-2+1 = 2
    });

    test('horizontal block blocked by another block', () {
      final blocks = [
        {'row': 2, 'col': 0, 'length': 2, 'horizontal': true, 'isTarget': true},
        {'row': 2, 'col': 3, 'length': 2, 'horizontal': true, 'isTarget': false},
      ];
      final grid = buildGrid77(blocks);
      final ok = tryMoveH77(blocks, grid, 0, 2, 4);
      expect(ok, false);
    });

    test('wrong row returns false', () {
      final blocks = [
        {'row': 2, 'col': 0, 'length': 2, 'horizontal': true, 'isTarget': true},
      ];
      final grid = buildGrid77(blocks);
      final ok = tryMoveH77(blocks, grid, 0, 3, 3);
      expect(ok, false);
    });
  });

  group('UnblockMe – tryMoveV77', () {
    test('vertical block slides down successfully', () {
      final blocks = [
        {'row': 0, 'col': 1, 'length': 2, 'horizontal': false, 'isTarget': false},
      ];
      final grid = buildGrid77(blocks);
      final ok = tryMoveV77(blocks, grid, 0, 3, 1);
      expect(ok, true);
      expect(blocks[0]['row'], 2); // tr=3, len=2 → destR = 3-2+1 = 2
    });

    test('wrong column returns false for vertical block', () {
      final blocks = [
        {'row': 0, 'col': 1, 'length': 2, 'horizontal': false, 'isTarget': false},
      ];
      final grid = buildGrid77(blocks);
      final ok = tryMoveV77(blocks, grid, 0, 3, 2);
      expect(ok, false);
    });
  });
}
