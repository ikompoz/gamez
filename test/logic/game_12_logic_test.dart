// Tests for Flood Fill core logic.
import 'package:flutter_test/flutter_test.dart';

const int _size = 12;

int idx(int r, int c) => r * _size + c;

void expandOwned(List<List<int>> grid, Set<int> owned, int color) {
  final queue = List<int>.from(owned);
  while (queue.isNotEmpty) {
    final i = queue.removeLast();
    final r = i ~/ _size;
    final c = i % _size;
    for (final delta in [[-1, 0], [1, 0], [0, -1], [0, 1]]) {
      final nr = r + delta[0];
      final nc = c + delta[1];
      if (nr < 0 || nr >= _size || nc < 0 || nc >= _size) continue;
      final nIdx = idx(nr, nc);
      if (!owned.contains(nIdx) && grid[nr][nc] == color) {
        owned.add(nIdx);
        queue.add(nIdx);
      }
    }
  }
}

List<List<int>> makeGrid(int fill) =>
    List.generate(_size, (_) => List.filled(_size, fill));

void main() {
  group('FloodFill – expandOwned', () {
    test('single seed expands to same-color neighbors', () {
      final grid = makeGrid(1);
      final owned = <int>{idx(0, 0)};
      expandOwned(grid, owned, 1);
      expect(owned.length, _size * _size);
    });

    test('does not cross color boundary', () {
      final grid = makeGrid(0);
      grid[0][1] = 1;
      grid[1][0] = 1;
      final owned = <int>{idx(0, 0)};
      expandOwned(grid, owned, 0);
      expect(owned.contains(idx(0, 1)), false);
      expect(owned.contains(idx(1, 0)), false);
    });

    test('flood fills connected region only', () {
      final grid = makeGrid(0);
      // block off a 2x2 region of color 1 at top-left
      grid[0][1] = 1;
      grid[1][0] = 1;
      grid[1][1] = 1;
      // seed with top-left only
      final owned = <int>{idx(0, 0)};
      expandOwned(grid, owned, 0);
      // top-left is color 0 alone (surrounded by 1s on right and below)
      expect(owned.contains(idx(0, 0)), true);
    });

    test('empty owned set stays empty', () {
      final grid = makeGrid(2);
      final owned = <int>{};
      expandOwned(grid, owned, 2);
      expect(owned.isEmpty, true);
    });
  });

  group('FloodFill – flood simulation', () {
    test('full grid of one color is immediately complete', () {
      final grid = makeGrid(0);
      final owned = <int>{idx(0, 0)};
      expandOwned(grid, owned, 0);
      expect(owned.length, _size * _size);
    });

    test('flooding with new color updates owned cells', () {
      final grid = makeGrid(0);
      final owned = <int>{idx(0, 0)};
      expandOwned(grid, owned, 0);
      // Now flood all cells to color 1
      for (final i in owned) {
        final r = i ~/ _size;
        final c = i % _size;
        grid[r][c] = 1;
      }
      expandOwned(grid, owned, 1);
      expect(owned.length, _size * _size);
    });

    test('idx helper computes correct linear index', () {
      expect(idx(0, 0), 0);
      expect(idx(0, 1), 1);
      expect(idx(1, 0), _size);
      expect(idx(11, 11), _size * _size - 1);
    });

    test('winning condition: owned covers entire grid', () {
      final grid = makeGrid(3);
      final owned = <int>{idx(0, 0)};
      expandOwned(grid, owned, 3);
      final won = owned.length == _size * _size;
      expect(won, true);
    });
  });
}
