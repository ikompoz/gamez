import 'package:flutter_test/flutter_test.dart';

// ── Re-implemented logic ──────────────────────────────────────────────────────

class Island {
  final int row, col, required;
  const Island(this.row, this.col, this.required);
}

class BridgeKey {
  final int a, b;
  BridgeKey(int i, int j)
      : a = i < j ? i : j,
        b = i < j ? j : i;

  @override
  bool operator ==(Object other) =>
      other is BridgeKey && other.a == a && other.b == b;

  @override
  int get hashCode => Object.hash(a, b);
}

/// True if islands [i] and [j] share a row or column with no other island
/// between them.
bool areAdjacent(List<Island> islands, int i, int j) {
  final a = islands[i], b = islands[j];
  if (a.row != b.row && a.col != b.col) return false;
  if (a.row == b.row) {
    final minC = a.col < b.col ? a.col : b.col;
    final maxC = a.col < b.col ? b.col : a.col;
    for (final isl in islands) {
      if (isl == a || isl == b) continue;
      if (isl.row == a.row && isl.col > minC && isl.col < maxC) return false;
    }
  } else {
    final minR = a.row < b.row ? a.row : b.row;
    final maxR = a.row < b.row ? b.row : a.row;
    for (final isl in islands) {
      if (isl == a || isl == b) continue;
      if (isl.col == a.col && isl.row > minR && isl.row < maxR) return false;
    }
  }
  return true;
}

/// Count total bridges connected to [islandIndex].
int bridgeCount(Map<BridgeKey, int> bridges, int islandIndex) {
  int count = 0;
  bridges.forEach((key, val) {
    if (key.a == islandIndex || key.b == islandIndex) count += val;
  });
  return count;
}

/// True if [islandIndex] has exactly the required number of bridges.
bool isSatisfied(List<Island> islands, Map<BridgeKey, int> bridges, int islandIndex) {
  return bridgeCount(bridges, islandIndex) == islands[islandIndex].required;
}

/// True if all islands are reachable from island 0 (via current bridges).
bool allConnected(int n, Map<BridgeKey, int> bridges) {
  if (n == 0) return true;
  final adj = List.generate(n, (_) => <int>[]);
  bridges.forEach((key, val) {
    if (val > 0) {
      adj[key.a].add(key.b);
      adj[key.b].add(key.a);
    }
  });
  final visited = List.filled(n, false);
  final queue = <int>[0];
  visited[0] = true;
  while (queue.isNotEmpty) {
    final cur = queue.removeLast();
    for (final nb in adj[cur]) {
      if (!visited[nb]) {
        visited[nb] = true;
        queue.add(nb);
      }
    }
  }
  return visited.every((v) => v);
}

// ── Tests ─────────────────────────────────────────────────────────────────────

void main() {
  group('Bridges – areAdjacent', () {
    final islands = [
      Island(0, 0, 2), // 0
      Island(0, 3, 2), // 1  same row, no island between 0 and 1
      Island(0, 5, 1), // 2  same row, between 1 and 2 → no blocker
      Island(3, 0, 2), // 3  same col as 0, no island between
    ];

    test('same row, no island between: adjacent', () {
      expect(areAdjacent(islands, 0, 1), isTrue);
    });

    test('same row, island between: not adjacent', () {
      // 0 and 2 share row 0 but island 1 (col 3) is between (col 0 and col 5)
      expect(areAdjacent(islands, 0, 2), isFalse);
    });

    test('same col, no island between: adjacent', () {
      expect(areAdjacent(islands, 0, 3), isTrue);
    });

    test('different row and col: not adjacent', () {
      expect(areAdjacent(islands, 1, 3), isFalse);
    });

    test('island is adjacent to itself (trivially same coords)', () {
      // same index → same row AND col; minC==maxC so no blocker loop runs
      expect(areAdjacent(islands, 0, 0), isTrue);
    });
  });

  group('Bridges – bridgeCount', () {
    test('no bridges → count is 0', () {
      final bridges = <BridgeKey, int>{};
      expect(bridgeCount(bridges, 0), 0);
    });

    test('single bridge of value 1 contributes 1', () {
      final bridges = {BridgeKey(0, 1): 1};
      expect(bridgeCount(bridges, 0), 1);
      expect(bridgeCount(bridges, 1), 1);
    });

    test('double bridge contributes 2', () {
      final bridges = {BridgeKey(0, 1): 2};
      expect(bridgeCount(bridges, 0), 2);
    });

    test('bridges to multiple neighbours accumulate', () {
      final bridges = {BridgeKey(0, 1): 1, BridgeKey(0, 2): 2};
      expect(bridgeCount(bridges, 0), 3);
    });
  });

  group('Bridges – isSatisfied', () {
    final islands = [Island(0, 0, 2), Island(0, 3, 2)];

    test('satisfied when bridge count equals required', () {
      final bridges = {BridgeKey(0, 1): 2};
      expect(isSatisfied(islands, bridges, 0), isTrue);
    });

    test('not satisfied when bridge count is less than required', () {
      final bridges = {BridgeKey(0, 1): 1};
      expect(isSatisfied(islands, bridges, 0), isFalse);
    });

    test('not satisfied when no bridges', () {
      expect(isSatisfied(islands, {}, 0), isFalse);
    });
  });

  group('Bridges – allConnected', () {
    test('empty bridge set: only island 0 is visited → not all connected', () {
      // 3 islands, no bridges
      expect(allConnected(3, {}), isFalse);
    });

    test('single island is trivially connected', () {
      expect(allConnected(1, {}), isTrue);
    });

    test('chain 0-1-2 is fully connected', () {
      final bridges = {BridgeKey(0, 1): 1, BridgeKey(1, 2): 1};
      expect(allConnected(3, bridges), isTrue);
    });

    test('0-1 bridge with island 2 isolated is not all connected', () {
      final bridges = {BridgeKey(0, 1): 1};
      expect(allConnected(3, bridges), isFalse);
    });

    test('bridge with value 0 does not connect islands', () {
      final bridges = {BridgeKey(0, 1): 0, BridgeKey(1, 2): 0};
      expect(allConnected(3, bridges), isFalse);
    });
  });
}
