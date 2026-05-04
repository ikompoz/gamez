// Tests for 15-Puzzle (sliding tiles) logic.
import 'package:flutter_test/flutter_test.dart';

const int _n = 4;

// Returns position of blank (0) tile.
(int, int) findBlank(List<int> tiles) {
  final idx = tiles.indexOf(0);
  return (idx ~/ _n, idx % _n);
}

// Returns new tile list after sliding tile at (row,col) into blank, or null if invalid.
List<int>? slide(List<int> tiles, int row, int col) {
  final (br, bc) = findBlank(tiles);
  final dr = (row - br).abs(), dc = (col - bc).abs();
  if ((dr == 1 && dc == 0) || (dr == 0 && dc == 1)) {
    final next = List<int>.from(tiles);
    final blankIdx = br * _n + bc;
    final tileIdx = row * _n + col;
    next[blankIdx] = next[tileIdx];
    next[tileIdx] = 0;
    return next;
  }
  return null;
}

bool isSolved(List<int> tiles) {
  for (int i = 0; i < tiles.length - 1; i++) {
    if (tiles[i] != i + 1) return false;
  }
  return tiles.last == 0;
}

void main() {
  group('15 Puzzle – findBlank', () {
    test('finds blank at start', () {
      final tiles = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
      expect(findBlank(tiles), (0, 0));
    });

    test('finds blank at end', () {
      final tiles = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 0];
      expect(findBlank(tiles), (3, 3));
    });
  });

  group('15 Puzzle – slide', () {
    test('slides adjacent tile into blank', () {
      // Blank at (3,3), tile at (3,2)
      final tiles = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 0, 15];
      final result = slide(tiles, 3, 3);
      expect(result, isNotNull);
      expect(result![14], 15);
      expect(result[15], 0);
    });

    test('returns null for non-adjacent tile', () {
      final tiles = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 0];
      expect(slide(tiles, 0, 0), isNull);
    });

    test('returns null for diagonal tile', () {
      final tiles = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 0];
      expect(slide(tiles, 2, 2), isNull);
    });

    test('does not mutate original', () {
      final tiles = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 0];
      slide(tiles, 3, 2);
      expect(tiles[15], 0); // original unchanged
    });
  });

  group('15 Puzzle – isSolved', () {
    test('solved state returns true', () {
      final tiles = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 0];
      expect(isSolved(tiles), true);
    });

    test('unsolved state returns false', () {
      final tiles = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 14, 0];
      expect(isSolved(tiles), false);
    });

    test('all zeros is not solved', () {
      final tiles = List.filled(16, 0);
      expect(isSolved(tiles), false);
    });
  });
}
