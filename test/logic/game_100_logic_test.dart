// Tests for Sliding Maze game logic.
import 'package:flutter_test/flutter_test.dart';

const _gridSize = 7;

String wallKey(int r, int c, String dir) => '$r,$c,$dir';

bool hasWall(Set<String> walls, int r, int c, String dir) {
  return walls.contains(wallKey(r, c, dir));
}

// Can ball move from (r,c) in given direction?
bool canMove(Set<String> walls, int r, int c, String dir) {
  switch (dir) {
    case 'U':
      if (r == 0) { return false; }
      if (hasWall(walls, r - 1, c, 'D')) { return false; }
      if (hasWall(walls, r, c, 'U')) { return false; }
      return true;
    case 'D':
      if (r == _gridSize - 1) { return false; }
      if (hasWall(walls, r + 1, c, 'U')) { return false; }
      if (hasWall(walls, r, c, 'D')) { return false; }
      return true;
    case 'L':
      if (c == 0) { return false; }
      if (hasWall(walls, r, c - 1, 'R')) { return false; }
      if (hasWall(walls, r, c, 'L')) { return false; }
      return true;
    case 'R':
      if (c == _gridSize - 1) { return false; }
      if (hasWall(walls, r, c + 1, 'L')) { return false; }
      if (hasWall(walls, r, c, 'R')) { return false; }
      return true;
    default: return false;
  }
}

(int, int) afterMove(int r, int c, String dir) {
  switch (dir) {
    case 'U': return (r - 1, c);
    case 'D': return (r + 1, c);
    case 'L': return (r, c - 1);
    case 'R': return (r, c + 1);
    default: return (r, c);
  }
}

bool isGoal(int r, int c) => r == _gridSize - 1 && c == _gridSize - 1;

void main() {
  group('SlidingMaze – hasWall', () {
    test('wall present returns true', () {
      final walls = {wallKey(1, 2, 'R')};
      expect(hasWall(walls, 1, 2, 'R'), true);
    });

    test('wall absent returns false', () {
      final walls = <String>{};
      expect(hasWall(walls, 0, 0, 'D'), false);
    });
  });

  group('SlidingMaze – canMove', () {
    test('cannot move up from row 0', () {
      expect(canMove({}, 0, 3, 'U'), false);
    });

    test('cannot move down from last row', () {
      expect(canMove({}, _gridSize - 1, 3, 'D'), false);
    });

    test('cannot move left from column 0', () {
      expect(canMove({}, 3, 0, 'L'), false);
    });

    test('cannot move right from last column', () {
      expect(canMove({}, 3, _gridSize - 1, 'R'), false);
    });

    test('can move right when no wall', () {
      expect(canMove({}, 2, 2, 'R'), true);
    });

    test('blocked by right wall on current cell', () {
      final walls = {wallKey(2, 2, 'R')};
      expect(canMove(walls, 2, 2, 'R'), false);
    });

    test('blocked by left wall on target cell', () {
      // Moving right from (2,2) to (2,3) is blocked if (2,3) has 'L' wall
      final walls = {wallKey(2, 3, 'L')};
      expect(canMove(walls, 2, 2, 'R'), false);
    });
  });

  group('SlidingMaze – afterMove', () {
    test('up decrements row', () {
      final (r, c) = afterMove(3, 3, 'U');
      expect(r, 2);
      expect(c, 3);
    });

    test('right increments column', () {
      final (r, c) = afterMove(3, 3, 'R');
      expect(r, 3);
      expect(c, 4);
    });
  });

  group('SlidingMaze – isGoal', () {
    test('bottom-right corner is goal', () {
      expect(isGoal(_gridSize - 1, _gridSize - 1), true);
    });

    test('start position is not goal', () {
      expect(isGoal(0, 0), false);
    });

    test('adjacent to goal is not goal', () {
      expect(isGoal(_gridSize - 2, _gridSize - 1), false);
    });
  });
}
