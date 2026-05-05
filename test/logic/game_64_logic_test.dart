import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_64_masyu/game_screen.dart

/// Returns neighbor node indices (as r*n+c) connected via edges.
List<int> masyuNeighbors(
    int r, int c, int n, List<List<bool>> hEdge, List<List<bool>> vEdge) {
  final result = <int>[];
  if (r > 0 && vEdge[r - 1][c]) result.add((r - 1) * n + c);
  if (r < n - 1 && vEdge[r][c]) result.add((r + 1) * n + c);
  if (c > 0 && hEdge[r][c - 1]) result.add(r * n + c - 1);
  if (c < n - 1 && hEdge[r][c]) result.add(r * n + c + 1);
  return result;
}

/// Returns true if the edges form a single Hamiltonian cycle on an n×n grid.
bool masyuIsHamiltonianCycle(
    int n, List<List<bool>> hEdge, List<List<bool>> vEdge) {
  // Every cell must have degree exactly 2.
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (masyuNeighbors(r, c, n, hEdge, vEdge).length != 2) return false;
    }
  }
  // Traverse from (0,0).
  int count = 1;
  int prevNode = 0;
  int curNode = masyuNeighbors(0, 0, n, hEdge, vEdge)[0];
  while (curNode != 0) {
    final r = curNode ~/ n, c = curNode % n;
    final ns = masyuNeighbors(r, c, n, hEdge, vEdge);
    final next = ns[0] == prevNode ? ns[1] : ns[0];
    prevNode = curNode;
    curNode = next;
    count++;
    if (count > n * n) return false;
  }
  return count == n * n;
}

/// Returns true if the circle constraints are satisfied given the edge layout.
bool masyuCirclesSatisfied(int n, List<List<int>> circles,
    List<List<bool>> hEdge, List<List<bool>> vEdge) {
  for (int r = 0; r < n; r++) {
    for (int c = 0; c < n; c++) {
      if (circles[r][c] == 0) continue;
      final up = r > 0 && vEdge[r - 1][c];
      final down = r < n - 1 && vEdge[r][c];
      final left = c > 0 && hEdge[r][c - 1];
      final right = c < n - 1 && hEdge[r][c];
      final isTurn = (up || down) && (left || right);
      if (circles[r][c] == 2 && !isTurn) return false; // black: must turn
      if (circles[r][c] == 1 && isTurn) return false; // white: must go straight
    }
  }
  return true;
}

void main() {
  group('Masyu – masyuNeighbors', () {
    test('no edges → no neighbors', () {
      final h = List.generate(3, (_) => List.filled(2, false));
      final v = List.generate(2, (_) => List.filled(3, false));
      expect(masyuNeighbors(1, 1, 3, h, v), isEmpty);
    });

    test('horizontal edge right gives neighbor', () {
      final h = List.generate(3, (_) => List.filled(2, false));
      final v = List.generate(2, (_) => List.filled(3, false));
      h[0][0] = true; // edge (0,0)→(0,1)
      expect(masyuNeighbors(0, 0, 3, h, v), contains(0 * 3 + 1));
    });

    test('vertical edge down gives neighbor', () {
      final h = List.generate(3, (_) => List.filled(2, false));
      final v = List.generate(2, (_) => List.filled(3, false));
      v[0][1] = true; // edge (0,1)→(1,1)
      expect(masyuNeighbors(0, 1, 3, h, v), contains(1 * 3 + 1));
    });

    test('corner cell with two edges has two neighbors', () {
      final h = List.generate(2, (_) => List.filled(1, false));
      final v = List.generate(1, (_) => List.filled(2, false));
      h[0][0] = true;
      v[0][0] = true;
      final ns = masyuNeighbors(0, 0, 2, h, v);
      expect(ns.length, equals(2));
    });

    test('up edge gives neighbor above', () {
      final h = List.generate(3, (_) => List.filled(2, false));
      final v = List.generate(2, (_) => List.filled(3, false));
      v[0][1] = true;
      expect(masyuNeighbors(1, 1, 3, h, v), contains(0 * 3 + 1));
    });
  });

  group('Masyu – masyuIsHamiltonianCycle', () {
    // Build a simple 2×2 cycle: (0,0)→(0,1)→(1,1)→(1,0)→(0,0)
    List<List<bool>> makeH2() => [
          [true],
          [true]
        ]; // hEdge[r][0] for r=0,1
    List<List<bool>> makeV2() => [
          [true, true]
        ]; // vEdge[0][c] for c=0,1

    test('2x2 rectangular cycle is Hamiltonian', () {
      expect(masyuIsHamiltonianCycle(2, makeH2(), makeV2()), isTrue);
    });

    test('no edges is not Hamiltonian', () {
      final h = List.generate(3, (_) => List.filled(2, false));
      final v = List.generate(2, (_) => List.filled(3, false));
      expect(masyuIsHamiltonianCycle(3, h, v), isFalse);
    });

    test('single node loop is Hamiltonian for n=1 (degenerate)', () {
      // n=1: no edges possible, loop count would be 0 != 1
      final h = List<List<bool>>.generate(1, (_) => <bool>[]);
      final v = List<List<bool>>.generate(0, (_) => [true]);
      expect(masyuIsHamiltonianCycle(1, h, v), isFalse);
    });
  });

  group('Masyu – masyuCirclesSatisfied', () {
    test('no circles always satisfied', () {
      final circles = List.generate(3, (_) => List.filled(3, 0));
      final h = List.generate(3, (_) => List.filled(2, false));
      final v = List.generate(2, (_) => List.filled(3, false));
      expect(masyuCirclesSatisfied(3, circles, h, v), isTrue);
    });

    test('black circle with turn is satisfied', () {
      // cell (1,1): up and right edges → isTurn=true
      final circles = List.generate(3, (_) => List.filled(3, 0));
      circles[1][1] = 2; // black
      final h = List.generate(3, (_) => List.filled(2, false));
      final v = List.generate(2, (_) => List.filled(3, false));
      h[1][1] = true; // right
      v[0][1] = true; // up
      expect(masyuCirclesSatisfied(3, circles, h, v), isTrue);
    });

    test('black circle without turn fails', () {
      final circles = List.generate(3, (_) => List.filled(3, 0));
      circles[1][1] = 2;
      final h = List.generate(3, (_) => List.filled(2, false));
      final v = List.generate(2, (_) => List.filled(3, false));
      h[1][0] = true; // left
      h[1][1] = true; // right  → straight, not a turn
      expect(masyuCirclesSatisfied(3, circles, h, v), isFalse);
    });

    test('white circle going straight is satisfied', () {
      final circles = List.generate(3, (_) => List.filled(3, 0));
      circles[1][1] = 1; // white
      final h = List.generate(3, (_) => List.filled(2, false));
      final v = List.generate(2, (_) => List.filled(3, false));
      h[1][0] = true;
      h[1][1] = true; // straight through
      expect(masyuCirclesSatisfied(3, circles, h, v), isTrue);
    });

    test('white circle turning fails', () {
      final circles = List.generate(3, (_) => List.filled(3, 0));
      circles[1][1] = 1; // white
      final h = List.generate(3, (_) => List.filled(2, false));
      final v = List.generate(2, (_) => List.filled(3, false));
      h[1][1] = true; // right
      v[0][1] = true; // up → turn
      expect(masyuCirclesSatisfied(3, circles, h, v), isFalse);
    });
  });
}
