import 'package:flutter_test/flutter_test.dart';

// ── Re-implemented logic ──────────────────────────────────────────────────────

const int cols = 8;
const int rows = 8;

class Tile {
  final String type;
  bool removed;
  Tile(this.type) : removed = false;
}

/// A tile at [index] is free if at least one horizontal side is completely
/// unobstructed (no other tile between it and the edge of the grid).
bool isFree(List<Tile?> grid, int index) {
  if (grid[index] == null) return false;
  final int row = index ~/ cols;
  final int col = index % cols;

  bool leftFree = true;
  for (int c = col - 1; c >= 0; c--) {
    if (grid[row * cols + c] != null) {
      leftFree = false;
      break;
    }
  }

  bool rightFree = true;
  for (int c = col + 1; c < cols; c++) {
    if (grid[row * cols + c] != null) {
      rightFree = false;
      break;
    }
  }

  return leftFree || rightFree;
}

List<int> freeTileIndices(List<Tile?> grid) {
  final List<int> free = [];
  for (int i = 0; i < grid.length; i++) {
    if (isFree(grid, i)) free.add(i);
  }
  return free;
}

bool hasValidMoves(List<Tile?> grid) {
  final free = freeTileIndices(grid);
  final Map<String, List<int>> byType = {};
  for (final i in free) {
    final type = grid[i]!.type;
    byType[type] = (byType[type] ?? [])..add(i);
  }
  return byType.values.any((list) => list.length >= 2);
}

// ── Tests ─────────────────────────────────────────────────────────────────────

void main() {
  group('Mahjong Solitaire – isFree', () {
    test('tile on left edge of a row is always free (left side open)', () {
      final grid = List<Tile?>.filled(cols * rows, null);
      grid[0] = Tile('c1'); // row 0, col 0 — leftmost
      expect(isFree(grid, 0), isTrue);
    });

    test('tile on right edge of a row is always free (right side open)', () {
      final grid = List<Tile?>.filled(cols * rows, null);
      grid[7] = Tile('c1'); // row 0, col 7 — rightmost
      expect(isFree(grid, 7), isTrue);
    });

    test('tile blocked on both sides is not free', () {
      final grid = List<Tile?>.filled(cols * rows, null);
      grid[1] = Tile('c1');
      grid[2] = Tile('c2'); // the tile to test
      grid[3] = Tile('c3');
      // col 2 is blocked left (col 1) and right (col 3)
      expect(isFree(grid, 2), isFalse);
    });

    test('null cell returns false', () {
      final grid = List<Tile?>.filled(cols * rows, null);
      expect(isFree(grid, 10), isFalse);
    });

    test('tile blocked on left but open on right is free', () {
      final grid = List<Tile?>.filled(cols * rows, null);
      grid[0] = Tile('c1'); // blocks left of col 1
      grid[1] = Tile('c2'); // col 1, right side open
      expect(isFree(grid, 1), isTrue);
    });

    test('tile blocked on right but open on left is free', () {
      final grid = List<Tile?>.filled(cols * rows, null);
      grid[6] = Tile('c2'); // col 6, right blocked by nothing (col7 open)
      grid[7] = Tile('c3'); // blocks right of col 6
      // col 6: left is open (col 0-5 empty), so it's free
      expect(isFree(grid, 6), isTrue);
    });
  });

  group('Mahjong Solitaire – hasValidMoves', () {
    test('empty grid has no valid moves', () {
      final grid = List<Tile?>.filled(cols * rows, null);
      expect(hasValidMoves(grid), isFalse);
    });

    test('two matching free tiles yield a valid move', () {
      final grid = List<Tile?>.filled(cols * rows, null);
      grid[0] = Tile('c1'); // row 0, col 0
      grid[8] = Tile('c1'); // row 1, col 0 — both at left edge (free)
      expect(hasValidMoves(grid), isTrue);
    });

    test('one free tile of a type gives no valid move', () {
      final grid = List<Tile?>.filled(cols * rows, null);
      grid[0] = Tile('c1'); // only one c1, no match
      expect(hasValidMoves(grid), isFalse);
    });

    test('two tiles of different types give no valid move', () {
      final grid = List<Tile?>.filled(cols * rows, null);
      grid[0] = Tile('c1');
      grid[8] = Tile('c2');
      expect(hasValidMoves(grid), isFalse);
    });

    test('matching pair where both are blocked is not a valid move', () {
      final grid = List<Tile?>.filled(cols * rows, null);
      // row 0: all 8 tiles filled — interior tiles are blocked
      for (int c = 0; c < 8; c++) {
        grid[c] = Tile(c == 3 || c == 4 ? 'c1' : 'other_$c');
      }
      // col 3 and col 4 are both blocked on both sides → not free → no valid move for c1
      expect(isFree(grid, 3), isFalse);
      expect(isFree(grid, 4), isFalse);
    });
  });

  group('Mahjong Solitaire – freeTileIndices', () {
    test('returns correct indices for a sparse row', () {
      final grid = List<Tile?>.filled(cols * rows, null);
      grid[0] = Tile('c1'); // col 0, free (left edge)
      grid[7] = Tile('c2'); // col 7, free (right edge)
      final free = freeTileIndices(grid);
      expect(free, containsAll([0, 7]));
      expect(free.length, 2);
    });

    test('fully empty grid returns no free tiles', () {
      final grid = List<Tile?>.filled(cols * rows, null);
      expect(freeTileIndices(grid), isEmpty);
    });

    test('blocked interior tiles are not in the free list', () {
      final grid = List<Tile?>.filled(cols * rows, null);
      for (int c = 0; c < 8; c++) {
        grid[c] = Tile('t$c');
      }
      final free = freeTileIndices(grid);
      // Only col 0 (left edge free) and col 7 (right edge free) are free
      expect(free, containsAll([0, 7]));
      expect(free.where((i) => i > 0 && i < 7), isEmpty);
    });
  });
}
