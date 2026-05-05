import 'package:flutter_test/flutter_test.dart';

// Re-implement core logic as top-level functions

int adjacentMines(int idx, List<bool> mines, int cols, int rows) {
  int count = 0;
  final r = idx ~/ cols;
  final c = idx % cols;
  for (var dr = -1; dr <= 1; dr++) {
    for (var dc = -1; dc <= 1; dc++) {
      if (dr == 0 && dc == 0) continue;
      final nr = r + dr;
      final nc = c + dc;
      if (nr >= 0 && nr < rows && nc >= 0 && nc < cols) {
        if (mines[nr * cols + nc]) count++;
      }
    }
  }
  return count;
}

bool checkWon(List<bool> mines, List<bool> revealed) {
  for (var i = 0; i < mines.length; i++) {
    if (!mines[i] && !revealed[i]) return false;
  }
  return true;
}

void main() {
  group('Minesweeper – adjacentMines', () {
    test('no mines returns 0', () {
      final mines = List.filled(9, false);
      expect(adjacentMines(4, mines, 3, 3), 0);
    });

    test('all surrounding cells are mines counts 8', () {
      final mines = List.filled(9, true);
      mines[4] = false; // center is not a mine
      expect(adjacentMines(4, mines, 3, 3), 8);
    });

    test('corner cell only counts valid neighbours', () {
      // 3x3 grid, top-left corner (idx 0)
      final mines = List.filled(9, false);
      mines[1] = true; // right of corner
      mines[3] = true; // below corner
      mines[4] = true; // diagonal
      expect(adjacentMines(0, mines, 3, 3), 3);
    });

    test('edge cell counts only valid neighbours', () {
      // 3x3 grid, top-middle (idx 1)
      final mines = List.filled(9, false);
      mines[0] = true;
      mines[2] = true;
      mines[4] = true;
      expect(adjacentMines(1, mines, 3, 3), 3);
    });

    test('mine at index does not count itself', () {
      final mines = List.filled(9, true); // all mines
      // center counts its 8 neighbours (which are all mines)
      expect(adjacentMines(4, mines, 3, 3), 8);
    });

    test('single mine in large grid counted once from neighbour', () {
      // 5x5 grid, mine at index 12 (center)
      final mines = List.filled(25, false);
      mines[12] = true;
      // idx 6 = row1,col1 — adjacent to center (row2,col2)
      expect(adjacentMines(6, mines, 5, 5), 1);
      // idx 0 = top-left corner, not adjacent to center
      expect(adjacentMines(0, mines, 5, 5), 0);
    });
  });

  group('Minesweeper – checkWon', () {
    test('all non-mine cells revealed returns true', () {
      final mines    = [false, true, false];
      final revealed = [true,  true, true];
      expect(checkWon(mines, revealed), true);
    });

    test('unrevealed non-mine cell returns false', () {
      final mines    = [false, true, false];
      final revealed = [true,  true, false];
      expect(checkWon(mines, revealed), false);
    });

    test('no mines, all revealed returns true', () {
      final mines    = List.filled(4, false);
      final revealed = List.filled(4, true);
      expect(checkWon(mines, revealed), true);
    });

    test('no mines, none revealed returns false', () {
      final mines    = List.filled(4, false);
      final revealed = List.filled(4, false);
      expect(checkWon(mines, revealed), false);
    });

    test('all cells are mines and all revealed returns true', () {
      final mines    = List.filled(4, true);
      final revealed = List.filled(4, true);
      expect(checkWon(mines, revealed), true);
    });

    test('mixed board, one safe cell hidden returns false', () {
      final mines    = [true, false, true, false];
      final revealed = [true, true,  true, false];
      expect(checkWon(mines, revealed), false);
    });
  });
}
