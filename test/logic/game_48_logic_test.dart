import 'dart:collection';

import 'package:flutter_test/flutter_test.dart';

// ── Re-implemented logic ──────────────────────────────────────────────────────

const int rows = 15;
const int cols = 15;
const int wall = 1;
const int empty = 0;

bool isStart(int r, int c) => r == 0 && c == 0;
bool isEnd(int r, int c) => r == rows - 1 && c == cols - 1;
bool isFixed(int r, int c) => isStart(r, c) || isEnd(r, c);

/// BFS; returns parent map and whether the end was reached.
({Map<int, int> parent, bool found}) runBFS(List<List<int>> grid) {
  final parent = <int, int>{};
  final seen = <int>{};
  final queue = Queue<(int, int)>();
  final startKey = 0 * cols + 0;
  queue.add((0, 0));
  seen.add(startKey);

  const dr = [-1, 1, 0, 0];
  const dc = [0, 0, -1, 1];
  bool found = false;

  while (queue.isNotEmpty) {
    final (r, c) = queue.removeFirst();
    if (isEnd(r, c)) { found = true; break; }
    for (int i = 0; i < 4; i++) {
      final nr = r + dr[i], nc = c + dc[i];
      if (nr < 0 || nr >= rows || nc < 0 || nc >= cols) continue;
      if (grid[nr][nc] == wall) continue;
      final key = nr * cols + nc;
      if (seen.contains(key)) continue;
      seen.add(key);
      parent[key] = r * cols + c;
      queue.add((nr, nc));
    }
  }
  return (parent: parent, found: found);
}

/// Reconstructs the path from parent map (excluding start/end cells).
List<(int, int)> reconstructPath(Map<int, int> parent) {
  final path = <(int, int)>[];
  int key = (rows - 1) * cols + (cols - 1);
  while (parent.containsKey(key)) {
    final r = key ~/ cols;
    final c = key % cols;
    if (!isEnd(r, c) && !isStart(r, c)) path.add((r, c));
    key = parent[key]!;
  }
  return path;
}

/// Manhattan heuristic for A*.
int manhattan(int r, int c) => (r - (rows - 1)).abs() + (c - (cols - 1)).abs();

// ── Tests ─────────────────────────────────────────────────────────────────────

void main() {
  group('PathFinder – isStart / isEnd / isFixed', () {
    test('(0,0) is start', () => expect(isStart(0, 0), isTrue));
    test('(14,14) is end', () => expect(isEnd(rows - 1, cols - 1), isTrue));
    test('random cell is not fixed', () => expect(isFixed(5, 7), isFalse));
    test('start is fixed', () => expect(isFixed(0, 0), isTrue));
    test('end is fixed', () => expect(isFixed(rows - 1, cols - 1), isTrue));
  });

  group('PathFinder – BFS on clear grid', () {
    late List<List<int>> grid;
    setUp(() {
      grid = List.generate(rows, (_) => List.filled(cols, empty));
    });

    test('finds a path on a completely clear grid', () {
      final result = runBFS(grid);
      expect(result.found, isTrue);
    });

    test('path is reconstructed correctly', () {
      final result = runBFS(grid);
      final path = reconstructPath(result.parent);
      expect(path, isNotEmpty);
    });

    test('path does not include start or end cells', () {
      final result = runBFS(grid);
      final path = reconstructPath(result.parent);
      expect(path.any((p) => isStart(p.$1, p.$2)), isFalse);
      expect(path.any((p) => isEnd(p.$1, p.$2)), isFalse);
    });

    test('walled-off end returns not found', () {
      // Surround end cell with walls
      grid[rows - 1][cols - 2] = wall;
      grid[rows - 2][cols - 1] = wall;
      final result = runBFS(grid);
      expect(result.found, isFalse);
    });
  });

  group('PathFinder – manhattan heuristic', () {
    test('heuristic at start is rows-1 + cols-1', () {
      expect(manhattan(0, 0), (rows - 1) + (cols - 1));
    });

    test('heuristic at end is 0', () {
      expect(manhattan(rows - 1, cols - 1), 0);
    });

    test('heuristic one step from end is 1', () {
      expect(manhattan(rows - 2, cols - 1), 1);
      expect(manhattan(rows - 1, cols - 2), 1);
    });

    test('heuristic is non-negative everywhere', () {
      for (int r = 0; r < rows; r++) {
        for (int c = 0; c < cols; c++) {
          expect(manhattan(r, c), greaterThanOrEqualTo(0));
        }
      }
    });
  });
}
