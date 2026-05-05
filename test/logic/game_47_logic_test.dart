import 'package:flutter_test/flutter_test.dart';

// ── Re-implemented logic ──────────────────────────────────────────────────────

enum Dir { north, south, east, west }

Dir opposite(Dir d) {
  switch (d) {
    case Dir.north: return Dir.south;
    case Dir.south: return Dir.north;
    case Dir.east:  return Dir.west;
    case Dir.west:  return Dir.east;
  }
}

const dc = {Dir.north: 0, Dir.south: 0, Dir.east: 1, Dir.west: -1};
const dr = {Dir.north: -1, Dir.south: 1, Dir.east: 0, Dir.west: 0};

class Cell {
  final Set<Dir> open = {};
}

/// Returns a simple 3×3 maze where every cell opens to its right neighbour
/// (east/west corridor along row 0) and south/north from (0,2) to (1,2), etc.
/// Used as a deterministic maze for testing movement logic.
List<List<Cell>> buildCorridor() {
  // 3×3 all-wall maze — then carve a path: (0,0)→(0,1)→(0,2)→(1,2)→(2,2)
  final maze = List.generate(3, (_) => List.generate(3, (_) => Cell()));
  void carve(int r1, int c1, int r2, int c2, Dir d) {
    maze[r1][c1].open.add(d);
    maze[r2][c2].open.add(opposite(d));
  }
  carve(0, 0, 0, 1, Dir.east);
  carve(0, 1, 0, 2, Dir.east);
  carve(0, 2, 1, 2, Dir.south);
  carve(1, 2, 2, 2, Dir.south);
  return maze;
}

/// Move the player if the direction is open; return new (row, col).
(int, int) move(List<List<Cell>> maze, int size, int playerRow, int playerCol, Dir d) {
  final cell = maze[playerRow][playerCol];
  if (!cell.open.contains(d)) return (playerRow, playerCol);
  final nr = playerRow + dr[d]!;
  final nc = playerCol + dc[d]!;
  return (nr, nc);
}

bool hasWon(int playerRow, int playerCol, int size) =>
    playerRow == size - 1 && playerCol == size - 1;

// ── Tests ─────────────────────────────────────────────────────────────────────

void main() {
  group('Maze – opposite', () {
    test('opposite of north is south', () => expect(opposite(Dir.north), Dir.south));
    test('opposite of south is north', () => expect(opposite(Dir.south), Dir.north));
    test('opposite of east is west', () => expect(opposite(Dir.east), Dir.west));
    test('opposite of west is east', () => expect(opposite(Dir.west), Dir.east));
  });

  group('Maze – move', () {
    late List<List<Cell>> maze;
    setUp(() => maze = buildCorridor());

    test('can move east along open corridor', () {
      final (r, c) = move(maze, 3, 0, 0, Dir.east);
      expect(r, 0);
      expect(c, 1);
    });

    test('blocked direction does not change position', () {
      // (0,0) only has east open — moving north should block
      final (r, c) = move(maze, 3, 0, 0, Dir.north);
      expect(r, 0);
      expect(c, 0);
    });

    test('can traverse corridor: (0,0) → (0,1) → (0,2)', () {
      var (r, c) = move(maze, 3, 0, 0, Dir.east);
      (r, c) = move(maze, 3, r, c, Dir.east);
      expect(r, 0);
      expect(c, 2);
    });

    test('can move south from (0,2) to (1,2)', () {
      final (r, c) = move(maze, 3, 0, 2, Dir.south);
      expect(r, 1);
      expect(c, 2);
    });
  });

  group('Maze – hasWon', () {
    test('player at bottom-right corner of size-3 maze wins', () {
      expect(hasWon(2, 2, 3), isTrue);
    });

    test('player not at goal does not win', () {
      expect(hasWon(0, 0, 3), isFalse);
      expect(hasWon(2, 1, 3), isFalse);
    });

    test('size-5 maze: goal is (4,4)', () {
      expect(hasWon(4, 4, 5), isTrue);
      expect(hasWon(3, 4, 5), isFalse);
    });
  });
}
