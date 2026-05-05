import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_79_logic_jigsaw

// Tile edges: [N, E, S, W]

List<int> rotateTile(List<int> tile, int times) {
  var t = List<int>.from(tile);
  for (int i = 0; i < times; i++) {
    t = [t[3], t[0], t[1], t[2]];
  }
  return t;
}

/// Returns true when all adjacent tile edges match.
/// Horizontal neighbors: tile[r][c] East == tile[r][c+1] West
/// Vertical neighbors: tile[r][c] South == tile[r+1][c] North
bool checkWin79(List<List<List<int>>> tiles) {
  final n = tiles.length;
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (c + 1 < n && tiles[r][c][1] != tiles[r][c + 1][3]) return false;
      if (r + 1 < n && tiles[r][c][2] != tiles[r + 1][c][0]) return false;
    }
  }
  return true;
}

/// Counts how many adjacent edge pairs are mismatched.
int mismatchCount79(List<List<List<int>>> tiles) {
  final n = tiles.length;
  int count = 0;
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (c + 1 < n && tiles[r][c][1] != tiles[r][c + 1][3]) count++;
      if (r + 1 < n && tiles[r][c][2] != tiles[r + 1][c][0]) count++;
    }
  }
  return count;
}

void main() {
  group('LogicJigsaw – rotateTile', () {
    test('rotate 0 times returns same tile', () {
      expect(rotateTile([0, 1, 2, 3], 0), [0, 1, 2, 3]);
    });

    test('rotate 1 time: W becomes N', () {
      // [N,E,S,W] → [W,N,E,S]
      expect(rotateTile([0, 1, 2, 3], 1), [3, 0, 1, 2]);
    });

    test('rotate 2 times: N→S, E→W', () {
      expect(rotateTile([0, 1, 2, 3], 2), [2, 3, 0, 1]);
    });

    test('rotate 3 times: E becomes N', () {
      expect(rotateTile([0, 1, 2, 3], 3), [1, 2, 3, 0]);
    });

    test('rotate 4 times returns original', () {
      expect(rotateTile([0, 1, 2, 3], 4), [0, 1, 2, 3]);
    });

    test('rotate with repeated same values', () {
      expect(rotateTile([2, 2, 2, 2], 1), [2, 2, 2, 2]);
    });
  });

  group('LogicJigsaw – checkWin79', () {
    test('1x1 grid always wins', () {
      expect(checkWin79([[[ 0, 1, 2, 3]]]), true);
    });

    test('2x2 perfectly matched grid wins', () {
      // Build a consistent 2x2 grid manually
      // tile[0][0]: N=0, E=1, S=2, W=3
      // tile[0][1]: N=0, E=1, S=2, W=1  (West must match [0][0]'s East=1)
      // tile[1][0]: N=2, E=1, S=0, W=3  (North must match [0][0]'s South=2)
      // tile[1][1]: N=2, E=1, S=0, W=1
      final tiles = [
        [[0, 1, 2, 3], [0, 1, 2, 1]],
        [[2, 1, 0, 3], [2, 1, 0, 1]],
      ];
      expect(checkWin79(tiles), true);
    });

    test('2x2 mismatched horizontal edge does not win', () {
      final tiles = [
        [[0, 1, 2, 3], [0, 2, 2, 0]], // [0][0].E=1 vs [0][1].W=0 → mismatch
        [[2, 1, 0, 3], [2, 1, 0, 1]],
      ];
      expect(checkWin79(tiles), false);
    });

    test('2x2 mismatched vertical edge does not win', () {
      final tiles = [
        [[0, 1, 2, 3], [0, 1, 2, 1]],
        [[3, 1, 0, 3], [3, 1, 0, 1]], // [0][0].S=2 vs [1][0].N=3 → mismatch
      ];
      expect(checkWin79(tiles), false);
    });
  });

  group('LogicJigsaw – mismatchCount79', () {
    test('perfectly matched grid has 0 mismatches', () {
      final tiles = [
        [[0, 1, 2, 3], [0, 1, 2, 1]],
        [[2, 1, 0, 3], [2, 1, 0, 1]],
      ];
      expect(mismatchCount79(tiles), 0);
    });

    test('all mismatched 2x2 grid counts correctly', () {
      // Force every horizontal and vertical neighbor to mismatch
      final tiles = [
        [[0, 0, 0, 0], [1, 1, 1, 1]],
        [[2, 2, 2, 2], [3, 3, 3, 3]],
      ];
      // H: [0][0].E=0 vs [0][1].W=1 mismatch; [1][0].E=2 vs [1][1].W=3 mismatch
      // V: [0][0].S=0 vs [1][0].N=2 mismatch; [0][1].S=1 vs [1][1].N=3 mismatch
      expect(mismatchCount79(tiles), 4);
    });

    test('1x1 grid has 0 mismatches', () {
      expect(mismatchCount79([[[0, 1, 2, 3]]]), 0);
    });

    test('fixing an edge reduces mismatch count', () {
      // 2x2 grid where [0][0].E=1 but [0][1].W=0 → horizontal mismatch
      final tiles = [
        [[0, 1, 0, 0], [0, 0, 0, 0]],
        [[0, 0, 0, 0], [0, 0, 0, 0]],
      ];
      // [0][0].E=1 vs [0][1].W=0 mismatch; also vertical mismatches
      final before = mismatchCount79(tiles);
      expect(before, greaterThan(0));
      // Fix [0][1].W to match [0][0].E=1
      tiles[0][1][3] = 1;
      expect(mismatchCount79(tiles), lessThan(before));
    });
  });
}
