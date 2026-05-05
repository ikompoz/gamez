// Tests for Graph/Euler Path puzzle logic.
import 'package:flutter_test/flutter_test.dart';

// Euler path: traverse all edges exactly once.
bool edgeExists(List<List<int>> edges, List<bool> used, int from, int to) {
  for (int i = 0; i < edges.length; i++) {
    if (used[i]) { continue; }
    if ((edges[i][0] == from && edges[i][1] == to) ||
        (edges[i][0] == to && edges[i][1] == from)) { return true; }
  }
  return false;
}

int findEdgeIndex(List<List<int>> edges, List<bool> used, int from, int to) {
  for (int i = 0; i < edges.length; i++) {
    if (used[i]) { continue; }
    if ((edges[i][0] == from && edges[i][1] == to) ||
        (edges[i][0] == to && edges[i][1] == from)) { return i; }
  }
  return -1;
}

bool isWon(List<bool> edgeUsed) => edgeUsed.every((u) => u);

List<int> nodeDegrees(int nodeCount, List<List<int>> edges) {
  final degrees = List.filled(nodeCount, 0);
  for (final e in edges) {
    degrees[e[0]]++;
    degrees[e[1]]++;
  }
  return degrees;
}

// An Euler path exists if exactly 0 or 2 nodes have odd degree.
bool hasEulerPath(int nodeCount, List<List<int>> edges) {
  final degrees = nodeDegrees(nodeCount, edges);
  final oddCount = degrees.where((d) => d % 2 != 0).length;
  return oddCount == 0 || oddCount == 2;
}

void main() {
  // Puzzle 1: 5 nodes, 8 edges
  final edges1 = [
    [0, 1], [0, 2], [0, 4],
    [1, 3], [1, 4],
    [2, 3], [2, 4],
    [3, 4],
  ];

  group('GraphPuzzle – nodeDegrees', () {
    test('triangle graph has all degrees 2', () {
      final degs = nodeDegrees(3, [[0,1],[1,2],[0,2]]);
      expect(degs, [2, 2, 2]);
    });

    test('star graph: center has degree 3, leaves 1', () {
      final degs = nodeDegrees(4, [[0,1],[0,2],[0,3]]);
      expect(degs[0], 3);
      expect(degs[1], 1);
    });
  });

  group('GraphPuzzle – hasEulerPath', () {
    test('all-even-degree graph has Euler circuit', () {
      // Triangle: all degree 2
      expect(hasEulerPath(3, [[0,1],[1,2],[0,2]]), true);
    });

    test('exactly 2 odd-degree nodes allow Euler path', () {
      // Path 0-1-2: degrees [1,2,1] → 2 odd
      expect(hasEulerPath(3, [[0,1],[1,2]]), true);
    });

    test('4 odd-degree nodes have no Euler path', () {
      // K4 complete graph: all degrees 3 → 4 odd
      final k4 = [[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]];
      final degs = nodeDegrees(4, k4);
      final oddCount = degs.where((d) => d % 2 != 0).length;
      expect(oddCount, 4);
      expect(hasEulerPath(4, k4), false);
    });
  });

  group('GraphPuzzle – edgeExists and find', () {
    test('finds unused edge', () {
      final used = List.filled(edges1.length, false);
      expect(edgeExists(edges1, used, 0, 1), true);
    });

    test('does not find used edge', () {
      final used = List.filled(edges1.length, false);
      used[0] = true; // edge [0,1] used
      expect(edgeExists(edges1, used, 0, 1), false);
    });

    test('findEdgeIndex returns correct index', () {
      final used = List.filled(edges1.length, false);
      expect(findEdgeIndex(edges1, used, 0, 1), 0);
    });

    test('findEdgeIndex returns -1 for used/missing edge', () {
      final used = List.filled(edges1.length, true);
      expect(findEdgeIndex(edges1, used, 0, 1), -1);
    });
  });

  group('GraphPuzzle – isWon', () {
    test('all edges used is a win', () {
      expect(isWon(List.filled(5, true)), true);
    });

    test('any unused edge is not a win', () {
      final used = List.filled(5, true);
      used[2] = false;
      expect(isWon(used), false);
    });
  });
}
