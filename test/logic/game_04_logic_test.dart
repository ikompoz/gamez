import 'package:flutter_test/flutter_test.dart';

// Re-implement core logic as top-level functions

enum Dir { up, down, left, right }

const int kRows = 20;
const int kCols = 20;

/// Returns the new head position given current head and direction.
(int, int) nextHead((int, int) head, Dir dir) {
  final (hr, hc) = head;
  return switch (dir) {
    Dir.up    => (hr - 1, hc),
    Dir.down  => (hr + 1, hc),
    Dir.left  => (hr, hc - 1),
    Dir.right => (hr, hc + 1),
  };
}

/// Returns true if the move is out-of-bounds or hits the snake body.
bool isCollision((int, int) newHead, List<(int, int)> snake, int rows, int cols) {
  final (nr, nc) = newHead;
  if (nr < 0 || nr >= rows || nc < 0 || nc >= cols) return true;
  if (snake.contains(newHead)) return true;
  return false;
}

/// Returns true if the opposite direction is blocked (180-degree turn).
bool isBlocked(Dir newDir, Dir currentDir) {
  return switch (newDir) {
    Dir.up    => currentDir == Dir.down,
    Dir.down  => currentDir == Dir.up,
    Dir.left  => currentDir == Dir.right,
    Dir.right => currentDir == Dir.left,
  };
}

/// Speed interval in ms based on snake length (mirrors game logic).
int intervalMs(int snakeLength) {
  if (snakeLength < 10) return 200;
  if (snakeLength < 20) return 160;
  if (snakeLength < 35) return 130;
  return 100;
}

void main() {
  group('Snake – nextHead', () {
    test('moves right increases column', () {
      expect(nextHead((5, 5), Dir.right), (5, 6));
    });

    test('moves left decreases column', () {
      expect(nextHead((5, 5), Dir.left), (5, 4));
    });

    test('moves up decreases row', () {
      expect(nextHead((5, 5), Dir.up), (4, 5));
    });

    test('moves down increases row', () {
      expect(nextHead((5, 5), Dir.down), (6, 5));
    });
  });

  group('Snake – isCollision', () {
    test('out-of-bounds top returns true', () {
      final snake = [(0, 5), (1, 5)];
      expect(isCollision((-1, 5), snake, kRows, kCols), true);
    });

    test('out-of-bounds left returns true', () {
      final snake = [(5, 0), (5, 1)];
      expect(isCollision((5, -1), snake, kRows, kCols), true);
    });

    test('out-of-bounds right returns true', () {
      final snake = [(5, 19), (5, 18)];
      expect(isCollision((5, 20), snake, kRows, kCols), true);
    });

    test('out-of-bounds bottom returns true', () {
      final snake = [(19, 5), (18, 5)];
      expect(isCollision((20, 5), snake, kRows, kCols), true);
    });

    test('self collision returns true', () {
      final snake = [(5, 5), (5, 4), (5, 3), (6, 3), (6, 4), (6, 5)];
      expect(isCollision((5, 5), snake, kRows, kCols), true);
    });

    test('valid move in open space returns false', () {
      final snake = [(10, 10), (10, 9), (10, 8)];
      expect(isCollision((10, 11), snake, kRows, kCols), false);
    });
  });

  group('Snake – isBlocked', () {
    test('up blocked when going down', () {
      expect(isBlocked(Dir.up, Dir.down), true);
    });

    test('down blocked when going up', () {
      expect(isBlocked(Dir.down, Dir.up), true);
    });

    test('left blocked when going right', () {
      expect(isBlocked(Dir.left, Dir.right), true);
    });

    test('right blocked when going left', () {
      expect(isBlocked(Dir.right, Dir.left), true);
    });

    test('perpendicular direction not blocked', () {
      expect(isBlocked(Dir.up, Dir.right), false);
      expect(isBlocked(Dir.left, Dir.up), false);
    });
  });

  group('Snake – intervalMs (speed)', () {
    test('length < 10 gives 200ms', () {
      expect(intervalMs(3), 200);
      expect(intervalMs(9), 200);
    });

    test('length 10..19 gives 160ms', () {
      expect(intervalMs(10), 160);
      expect(intervalMs(19), 160);
    });

    test('length 20..34 gives 130ms', () {
      expect(intervalMs(20), 130);
      expect(intervalMs(34), 130);
    });

    test('length >= 35 gives 100ms', () {
      expect(intervalMs(35), 100);
      expect(intervalMs(100), 100);
    });
  });
}
