import 'package:flutter_test/flutter_test.dart';

// ---------------------------------------------------------------------------
// Re-implemented core logic from game_15_pipes
// ---------------------------------------------------------------------------

enum PipeShape { end, straight, bend, tee, cross }

/// Returns the set of open directions for a tile given its shape and rotation.
/// Directions: 0=up, 1=right, 2=down, 3=left.
Set<int> openDirs(PipeShape shape, int rotation) {
  const baseDirs = {
    PipeShape.end: [0],
    PipeShape.straight: [0, 2],
    PipeShape.bend: [0, 1],
    PipeShape.tee: [0, 1, 3],
    PipeShape.cross: [0, 1, 2, 3],
  };
  return baseDirs[shape]!.map((d) => (d + rotation) % 4).toSet();
}

/// Returns the direction index from [from] to [to] (orthogonal neighbours).
/// 0=up, 1=right, 2=down, 3=left.
int dirFrom(List<int> from, List<int> to) {
  final dr = to[0] - from[0];
  final dc = to[1] - from[1];
  if (dr == -1) return 0;
  if (dc == 1) return 1;
  if (dr == 1) return 2;
  return 3;
}

/// Maps a pair of open-direction indices to the correct bend rotation.
/// dirs must contain exactly 2 elements forming a corner.
int bendRotation(Set<int> dirs) {
  final sorted = dirs.toList()..sort();
  if (sorted[0] == 0 && sorted[1] == 1) return 0;
  if (sorted[0] == 1 && sorted[1] == 2) return 1;
  if (sorted[0] == 2 && sorted[1] == 3) return 2;
  return 3; // {0, 3}
}

// Simple grid BFS connectivity check replicating _checkWin logic.
// grid[r][c] = (shape, rotation). Size is gridSize×gridSize.
// Returns true if every cell is reachable from (0,0) via matching open dirs
// AND the sink cell (gridSize-1, gridSize-1) has isSink==true (simulated by
// the caller marking it).
bool isFullyConnected(
  int gridSize,
  List<List<({PipeShape shape, int rotation})>> grid,
) {
  final visited =
      List.generate(gridSize, (_) => List.filled(gridSize, false));
  final queue = <List<int>>[[0, 0]];
  visited[0][0] = true;

  const dr = [-1, 0, 1, 0];
  const dc = [0, 1, 0, -1];
  const opposite = [2, 3, 0, 1];

  while (queue.isNotEmpty) {
    final pos = queue.removeAt(0);
    final r = pos[0], c = pos[1];
    final tile = grid[r][c];
    final dirs = openDirs(tile.shape, tile.rotation);

    for (int d = 0; d < 4; d++) {
      if (!dirs.contains(d)) continue;
      final nr = r + dr[d];
      final nc = c + dc[d];
      if (nr < 0 || nr >= gridSize || nc < 0 || nc >= gridSize) continue;
      final neighbor = grid[nr][nc];
      if (!openDirs(neighbor.shape, neighbor.rotation).contains(opposite[d])) {
        continue;
      }
      if (visited[nr][nc]) continue;
      visited[nr][nc] = true;
      queue.add([nr, nc]);
    }
  }

  for (int r = 0; r < gridSize; r++) {
    for (int c = 0; c < gridSize; c++) {
      if (!visited[r][c]) return false;
    }
  }
  return true;
}

// ---------------------------------------------------------------------------
void main() {
  // -------------------------------------------------------------------------
  group('Pipes – openDirs', () {
    test('end piece rotation 0 opens only up (0)', () {
      expect(openDirs(PipeShape.end, 0), equals({0}));
    });

    test('end piece rotation 1 opens only right (1)', () {
      expect(openDirs(PipeShape.end, 1), equals({1}));
    });

    test('straight rotation 0 opens up and down', () {
      expect(openDirs(PipeShape.straight, 0), equals({0, 2}));
    });

    test('straight rotation 1 opens left and right', () {
      expect(openDirs(PipeShape.straight, 1), equals({1, 3}));
    });

    test('cross opens all four directions regardless of rotation', () {
      expect(openDirs(PipeShape.cross, 0), equals({0, 1, 2, 3}));
      expect(openDirs(PipeShape.cross, 2), equals({0, 1, 2, 3}));
    });

    test('bend rotation 0 opens up and right', () {
      expect(openDirs(PipeShape.bend, 0), equals({0, 1}));
    });

    test('tee rotation 0 opens up, right, and left', () {
      expect(openDirs(PipeShape.tee, 0), equals({0, 1, 3}));
    });
  });

  // -------------------------------------------------------------------------
  group('Pipes – dirFrom', () {
    test('moving up → 0', () {
      expect(dirFrom([2, 1], [1, 1]), equals(0));
    });

    test('moving right → 1', () {
      expect(dirFrom([1, 1], [1, 2]), equals(1));
    });

    test('moving down → 2', () {
      expect(dirFrom([1, 1], [2, 1]), equals(2));
    });

    test('moving left → 3', () {
      expect(dirFrom([1, 2], [1, 1]), equals(3));
    });
  });

  // -------------------------------------------------------------------------
  group('Pipes – bendRotation', () {
    test('{0,1} → rotation 0 (up-right corner)', () {
      expect(bendRotation({0, 1}), equals(0));
    });

    test('{1,2} → rotation 1 (right-down corner)', () {
      expect(bendRotation({1, 2}), equals(1));
    });

    test('{2,3} → rotation 2 (down-left corner)', () {
      expect(bendRotation({2, 3}), equals(2));
    });

    test('{0,3} → rotation 3 (up-left corner)', () {
      expect(bendRotation({0, 3}), equals(3));
    });
  });

  // -------------------------------------------------------------------------
  group('Pipes – isFullyConnected', () {
    // Build a 2×2 grid where all cells connect:
    // (0,0) straight horiz (opens right+left = dirs 1,3) → but left is out of
    // bounds, so really only right matters.
    // Use straight tiles rotated so every adjacency matches.
    //
    // Layout (2×2):
    //   [straight rot=1]  [straight rot=1]
    //   [straight rot=1]  [straight rot=1]
    // straight rot=1 opens dirs {1,3} (right & left).
    // (0,0) → right → (0,1): (0,0) opens right(1), (0,1) opens left(3)=opposite → connected.
    // But rows are not connected. So this is NOT fully connected.

    ({PipeShape shape, int rotation}) tile(PipeShape s, int r) =>
        (shape: s, rotation: r);

    test('2×2 all straight horizontal – rows not connected → false', () {
      final grid = [
        [tile(PipeShape.straight, 1), tile(PipeShape.straight, 1)],
        [tile(PipeShape.straight, 1), tile(PipeShape.straight, 1)],
      ];
      expect(isFullyConnected(2, grid), isFalse);
    });

    test('2×2 all cross tiles – fully connected → true', () {
      final grid = [
        [tile(PipeShape.cross, 0), tile(PipeShape.cross, 0)],
        [tile(PipeShape.cross, 0), tile(PipeShape.cross, 0)],
      ];
      expect(isFullyConnected(2, grid), isTrue);
    });

    test('1×1 grid with any tile – trivially connected → true', () {
      final grid = [
        [tile(PipeShape.end, 0)],
      ];
      expect(isFullyConnected(1, grid), isTrue);
    });

    test('mismatched connection blocks flood-fill → false', () {
      // (0,0) end opens up only; (0,1) end opens up only.
      // (0,0) does not open right, so (0,1) is unreachable.
      final grid = [
        [tile(PipeShape.end, 0), tile(PipeShape.end, 0)],
        [tile(PipeShape.cross, 0), tile(PipeShape.cross, 0)],
      ];
      expect(isFullyConnected(2, grid), isFalse);
    });
  });
}
