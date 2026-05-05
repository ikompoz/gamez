// Tests for Map Coloring logic.
import 'package:flutter_test/flutter_test.dart';

bool coloringValid(List<int> colors, List<List<int>> adjacency) {
  for (final edge in adjacency) {
    final a = edge[0], b = edge[1];
    if (colors[a] == -1 || colors[b] == -1) continue; // uncolored
    if (colors[a] == colors[b]) return false;
  }
  return true;
}

bool coloringComplete(List<int> colors) => colors.every((c) => c != -1);

bool isWon(List<int> colors, List<List<int>> adjacency) =>
    coloringComplete(colors) && coloringValid(colors, adjacency);

void main() {
  // Puzzle 1 adjacency from source
  final adjacency = [
    [0, 1], [1, 2], [0, 3], [1, 3], [1, 4], [2, 4], [2, 5],
    [3, 4], [4, 5], [3, 6], [4, 6], [5, 6],
  ];
  const numRegions = 7;

  group('MapColoring – coloringValid', () {
    test('uncolored regions skip check', () {
      final colors = List.filled(numRegions, -1);
      expect(coloringValid(colors, adjacency), true);
    });

    test('adjacent regions with different colors pass', () {
      // 0-red, 1-blue: edge [0,1] satisfied
      final colors = List.filled(numRegions, -1);
      colors[0] = 0; colors[1] = 1;
      expect(coloringValid(colors, adjacency), true);
    });

    test('adjacent regions with same color fail', () {
      final colors = List.filled(numRegions, -1);
      colors[0] = 0; colors[1] = 0; // edge [0,1] violated
      expect(coloringValid(colors, adjacency), false);
    });

    test('valid 4-coloring of puzzle 1', () {
      // Assign colors such that no adjacent pair shares one
      final colors = [0, 1, 0, 2, 3, 1, 0];
      expect(coloringValid(colors, adjacency), true);
    });
  });

  group('MapColoring – coloringComplete', () {
    test('all colored is complete', () {
      final colors = List.filled(numRegions, 0);
      expect(coloringComplete(colors), true);
    });

    test('any uncolored is incomplete', () {
      final colors = List.filled(numRegions, 0);
      colors[3] = -1;
      expect(coloringComplete(colors), false);
    });
  });

  group('MapColoring – isWon', () {
    test('valid complete coloring wins', () {
      final colors = [0, 1, 0, 2, 3, 1, 0];
      expect(isWon(colors, adjacency), true);
    });

    test('invalid complete coloring does not win', () {
      final colors = List.filled(numRegions, 0); // all same color
      expect(isWon(colors, adjacency), false);
    });

    test('incomplete coloring does not win', () {
      final colors = [0, 1, 0, 2, 3, 1, -1];
      expect(isWon(colors, adjacency), false);
    });
  });
}
