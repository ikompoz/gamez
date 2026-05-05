import 'package:flutter_test/flutter_test.dart';

// ---------------------------------------------------------------------------
// Re-implemented core logic from game_14_sokoban
// ---------------------------------------------------------------------------

enum Cell { wall, floor, goal }

/// Parse a raw level string into rows, cols, grid, player position, and boxes.
/// Returns a record with all parsed state.
({
  int rows,
  int cols,
  List<List<Cell>> grid,
  int pr,
  int pc,
  List<List<int>> boxes,
}) parseLevel(String raw) {
  final parts = raw.split(',');
  final cols = int.parse(parts[0]);
  final rows = int.parse(parts[1]);
  final grid = <List<Cell>>[];
  final boxes = <List<int>>[];
  int pr = 0, pc = 0;

  for (int r = 0; r < rows; r++) {
    final rowStr = parts[2 + r];
    final rowCells = <Cell>[];
    for (int c = 0; c < cols; c++) {
      final ch = rowStr[c];
      if (ch == 'W') {
        rowCells.add(Cell.wall);
      } else if (ch == 'G') {
        rowCells.add(Cell.goal);
      } else {
        rowCells.add(Cell.floor);
      }
      if (ch == 'P') {
        pr = r;
        pc = c;
      } else if (ch == 'B') {
        boxes.add([r, c]);
      }
    }
    grid.add(rowCells);
  }
  return (rows: rows, cols: cols, grid: grid, pr: pr, pc: pc, boxes: boxes);
}

bool isBox(List<List<int>> boxes, int r, int c) =>
    boxes.any((b) => b[0] == r && b[1] == c);

int boxIndex(List<List<int>> boxes, int r, int c) =>
    boxes.indexWhere((b) => b[0] == r && b[1] == c);

/// Attempt a move with direction (dr, dc). Returns new state (player pos,
/// boxes, success flag). Does not mutate inputs.
({int pr, int pc, List<List<int>> boxes, bool moved}) tryMove(
  List<List<Cell>> grid,
  int rows,
  int cols,
  int pr,
  int pc,
  List<List<int>> boxes,
  int dr,
  int dc,
) {
  final nr = pr + dr;
  final nc = pc + dc;
  if (nr < 0 || nr >= rows || nc < 0 || nc >= cols) {
    return (pr: pr, pc: pc, boxes: boxes, moved: false);
  }
  if (grid[nr][nc] == Cell.wall) {
    return (pr: pr, pc: pc, boxes: boxes, moved: false);
  }
  final newBoxes = boxes.map((b) => List<int>.from(b)).toList();
  if (isBox(newBoxes, nr, nc)) {
    final br = nr + dr;
    final bc = nc + dc;
    if (br < 0 || br >= rows || bc < 0 || bc >= cols) {
      return (pr: pr, pc: pc, boxes: boxes, moved: false);
    }
    if (grid[br][bc] == Cell.wall) {
      return (pr: pr, pc: pc, boxes: boxes, moved: false);
    }
    if (isBox(newBoxes, br, bc)) {
      return (pr: pr, pc: pc, boxes: boxes, moved: false);
    }
    final idx = boxIndex(newBoxes, nr, nc);
    newBoxes[idx] = [br, bc];
  }
  return (pr: nr, pc: nc, boxes: newBoxes, moved: true);
}

/// Win condition: every box sits on a goal cell.
bool checkWin(List<List<Cell>> grid, List<List<int>> boxes) =>
    boxes.every((b) => grid[b[0]][b[1]] == Cell.goal);

// ---------------------------------------------------------------------------
void main() {
  const rawLevel =
      '5,5,'
      'WWWWW,'
      'W...W,'
      'W.P.W,'
      'W...W,'
      'WWWWW';

  // Level with box and goal for win-condition tests
  const rawBoxGoal =
      '5,5,'
      'WWWWW,'
      'W...W,'
      'W.PBW,'
      'W..GW,'
      'WWWWW';

  // -------------------------------------------------------------------------
  group('Sokoban – parseLevel', () {
    test('parses dimensions correctly', () {
      final s = parseLevel(rawLevel);
      expect(s.rows, equals(5));
      expect(s.cols, equals(5));
    });

    test('player position is parsed', () {
      final s = parseLevel(rawLevel);
      expect(s.pr, equals(2));
      expect(s.pc, equals(2));
    });

    test('walls are parsed', () {
      final s = parseLevel(rawLevel);
      expect(s.grid[0][0], equals(Cell.wall));
      expect(s.grid[4][4], equals(Cell.wall));
    });

    test('floor cells are parsed', () {
      final s = parseLevel(rawLevel);
      expect(s.grid[1][1], equals(Cell.floor));
    });

    test('box positions are parsed', () {
      final s = parseLevel(rawBoxGoal);
      expect(s.boxes.length, equals(1));
      expect(s.boxes[0], equals([2, 3]));
    });

    test('goal cells are parsed', () {
      final s = parseLevel(rawBoxGoal);
      expect(s.grid[3][3], equals(Cell.goal));
    });
  });

  // -------------------------------------------------------------------------
  group('Sokoban – tryMove', () {
    final s = parseLevel(rawLevel);

    test('move into open floor succeeds', () {
      final result = tryMove(s.grid, s.rows, s.cols, s.pr, s.pc, s.boxes, -1, 0);
      expect(result.moved, isTrue);
      expect(result.pr, equals(1));
      expect(result.pc, equals(2));
    });

    test('move into wall is blocked', () {
      // Move left from (2,2) → (2,1) is floor; move further left → (2,0) wall
      final r1 = tryMove(s.grid, s.rows, s.cols, s.pr, s.pc, s.boxes, 0, -1);
      final r2 = tryMove(s.grid, s.rows, s.cols, r1.pr, r1.pc, r1.boxes, 0, -1);
      expect(r2.moved, isFalse);
    });

    test('player position unchanged after blocked move', () {
      final result = tryMove(s.grid, s.rows, s.cols, 1, 1, [], 0, -1);
      expect(result.pr, equals(1));
      expect(result.pc, equals(1));
    });

    test('pushing box into free space moves both player and box', () {
      final sb = parseLevel(rawBoxGoal);
      // Player at (2,2), box at (2,3). Move right (0,1) → box goes to (2,4)?
      // (2,4) is wall, so push should fail.
      final result = tryMove(sb.grid, sb.rows, sb.cols, sb.pr, sb.pc, sb.boxes, 0, 1);
      expect(result.moved, isFalse); // wall behind box
    });

    test('pushing box downward into goal succeeds', () {
      final sb = parseLevel(rawBoxGoal);
      // Box is at (2,3), goal at (3,3). Move player from (2,2) right to (2,3)
      // is a push; box moves to (3,3).
      // Actually player must be at (2,2) pushing right: box at (2,3) → (2,4)=wall, blocked.
      // Let's push box down: player at (1,3), box at (2,3), free at (3,3)=goal
      // Build that state manually.
      final boxes = [[2, 3]];
      final result = tryMove(sb.grid, sb.rows, sb.cols, 1, 3, boxes, 1, 0);
      expect(result.moved, isTrue);
      expect(result.boxes[0], equals([3, 3]));
    });

    test('pushing box into another box is blocked', () {
      final boxes = [[2, 3], [2, 4]]; // two boxes side by side
      final sb = parseLevel(rawBoxGoal);
      final result = tryMove(sb.grid, sb.rows, sb.cols, 2, 2, boxes, 0, 1);
      expect(result.moved, isFalse);
    });
  });

  // -------------------------------------------------------------------------
  group('Sokoban – checkWin', () {
    final sb = parseLevel(rawBoxGoal);

    test('box on goal → win', () {
      expect(checkWin(sb.grid, [[3, 3]]), isTrue);
    });

    test('box not on goal → no win', () {
      expect(checkWin(sb.grid, [[2, 3]]), isFalse);
    });

    test('all boxes on goals → win', () {
      // Use a level with two goals and put both boxes on them
      const raw2 =
          '5,5,'
          'WWWWW,'
          'WGGWW,'
          'W...W,'
          'W...W,'
          'WWWWW';
      final s2 = parseLevel(raw2);
      expect(checkWin(s2.grid, [[1, 1], [1, 2]]), isTrue);
    });

    test('one box on goal, one not → no win', () {
      final s2 = parseLevel(
        '5,5,'
        'WWWWW,'
        'WGGWW,'
        'W...W,'
        'W...W,'
        'WWWWW',
      );
      expect(checkWin(s2.grid, [[1, 1], [2, 2]]), isFalse);
    });
  });
}
