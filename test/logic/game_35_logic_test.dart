import 'package:flutter_test/flutter_test.dart';

// --- Re-implemented logic ---

const int boxes = 4;
const int dots = 5;

// Claim completed boxes for the given player.
// Returns the count of newly claimed boxes.
int claimBoxes(
  int player,
  List<List<bool>> hEdges,
  List<List<bool>> vEdges,
  List<List<int>> owner,
) {
  int count = 0;
  for (int r = 0; r < boxes; r++) {
    for (int c = 0; c < boxes; c++) {
      if (owner[r][c] == 0 &&
          hEdges[r][c] &&
          hEdges[r + 1][c] &&
          vEdges[r][c] &&
          vEdges[r][c + 1]) {
        owner[r][c] = player;
        count++;
      }
    }
  }
  return count;
}

// Check whether the game is over (all boxes owned).
bool isGameOver(int playerScore, int aiScore) {
  return playerScore + aiScore == boxes * boxes;
}

// Determine outcome text (1=player, 2=AI, 0=draw).
int winner(int playerScore, int aiScore) {
  if (playerScore > aiScore) return 1;
  if (aiScore > playerScore) return 2;
  return 0;
}

// Count sides present for a box.
int sidesForBox(
  int r,
  int c,
  List<List<bool>> hEdges,
  List<List<bool>> vEdges,
) {
  return (hEdges[r][c] ? 1 : 0) +
      (hEdges[r + 1][c] ? 1 : 0) +
      (vEdges[r][c] ? 1 : 0) +
      (vEdges[r][c + 1] ? 1 : 0);
}

List<List<bool>> _emptyH() => List.generate(dots, (_) => List.filled(boxes, false));
List<List<bool>> _emptyV() => List.generate(boxes, (_) => List.filled(dots, false));
List<List<int>> _emptyOwner() => List.generate(boxes, (_) => List.filled(boxes, 0));

void main() {
  group('Dots & Boxes – claimBoxes', () {
    test('no edges set → no boxes claimed', () {
      final h = _emptyH(), v = _emptyV(), o = _emptyOwner();
      expect(claimBoxes(1, h, v, o), 0);
    });

    test('all 4 sides of box (0,0) set → 1 claimed for player 1', () {
      final h = _emptyH(), v = _emptyV(), o = _emptyOwner();
      h[0][0] = true;
      h[1][0] = true;
      v[0][0] = true;
      v[0][1] = true;
      expect(claimBoxes(1, h, v, o), 1);
      expect(o[0][0], 1);
    });

    test('already owned box is not re-claimed', () {
      final h = _emptyH(), v = _emptyV(), o = _emptyOwner();
      h[0][0] = true;
      h[1][0] = true;
      v[0][0] = true;
      v[0][1] = true;
      o[0][0] = 1; // already owned
      expect(claimBoxes(2, h, v, o), 0);
    });

    test('3 sides → box not claimed', () {
      final h = _emptyH(), v = _emptyV(), o = _emptyOwner();
      h[0][0] = true;
      h[1][0] = true;
      v[0][0] = true;
      // v[0][1] missing
      expect(claimBoxes(1, h, v, o), 0);
    });

    test('two complete boxes → 2 claimed', () {
      final h = _emptyH(), v = _emptyV(), o = _emptyOwner();
      // Box (0,0)
      h[0][0] = true; h[1][0] = true; v[0][0] = true; v[0][1] = true;
      // Box (0,1)
      h[0][1] = true; h[1][1] = true; v[0][1] = true; v[0][2] = true;
      expect(claimBoxes(1, h, v, o), 2);
    });
  });

  group('Dots & Boxes – isGameOver', () {
    test('scores sum to 16 → game over', () {
      expect(isGameOver(9, 7), true);
    });

    test('scores sum to 0 → not over', () {
      expect(isGameOver(0, 0), false);
    });

    test('scores sum to 15 → not over', () {
      expect(isGameOver(8, 7), false);
    });

    test('one player has all boxes', () {
      expect(isGameOver(16, 0), true);
    });
  });

  group('Dots & Boxes – winner', () {
    test('player has more boxes → player wins (1)', () {
      expect(winner(10, 6), 1);
    });

    test('AI has more boxes → AI wins (2)', () {
      expect(winner(5, 11), 2);
    });

    test('equal scores → draw (0)', () {
      expect(winner(8, 8), 0);
    });

    test('player 1-0 → player wins', () {
      expect(winner(1, 0), 1);
    });
  });

  group('Dots & Boxes – sidesForBox', () {
    test('no edges → 0 sides', () {
      final h = _emptyH(), v = _emptyV();
      expect(sidesForBox(0, 0, h, v), 0);
    });

    test('one edge → 1 side', () {
      final h = _emptyH(), v = _emptyV();
      h[0][0] = true;
      expect(sidesForBox(0, 0, h, v), 1);
    });

    test('three edges → 3 sides', () {
      final h = _emptyH(), v = _emptyV();
      h[0][0] = true; h[1][0] = true; v[0][0] = true;
      expect(sidesForBox(0, 0, h, v), 3);
    });

    test('all four edges → 4 sides', () {
      final h = _emptyH(), v = _emptyV();
      h[0][0] = true; h[1][0] = true; v[0][0] = true; v[0][1] = true;
      expect(sidesForBox(0, 0, h, v), 4);
    });

    test('edges of different box do not count', () {
      final h = _emptyH(), v = _emptyV();
      // Set edges for box (1,1) only
      h[1][1] = true; h[2][1] = true; v[1][1] = true; v[1][2] = true;
      expect(sidesForBox(0, 0, h, v), 0);
      expect(sidesForBox(1, 1, h, v), 4);
    });
  });
}
