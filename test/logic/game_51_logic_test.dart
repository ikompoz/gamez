import 'package:flutter_test/flutter_test.dart';

// Canonical Zebra puzzle solution (houses 1-5, zero-indexed 0-4)
// House:        1(h0)      2(h1)      3(h2)     4(h3)      5(h4)
// Nationality: Norwegian  Brit       Dane       Swede      German
// Color:       Yellow     Red        Blue       Green      White
// Drink:       Water      Tea        Milk       Coffee     Beer
// Smoke:       Dunhill    Marlboro   Blend      Prince     BlueMaster
// Pet:         Cat        Bird       Horse      Dog        Fish
const List<List<int>> canonicalAnswer = [
  [3, 0, 2, 1, 4], // Nationality option index per house
  [3, 0, 4, 2, 1], // Color option index per house
  [4, 0, 2, 1, 3], // Drink option index per house
  [1, 0, 2, 4, 3], // Smoke option index per house
  [2, 0, 3, 4, 1], // Pet option index per house
];

/// Cycle a cell value: increments and wraps back to -1 after reaching maxVal.
int cycleCell(int current, {int maxVal = 4}) {
  return current + 1 > maxVal ? -1 : current + 1;
}

/// Check if the given board matches the canonical answer exactly.
bool checkWin(List<List<int>> board) {
  for (int a = 0; a < 5; a++) {
    for (int h = 0; h < 5; h++) {
      if (board[a][h] != canonicalAnswer[a][h]) return false;
    }
  }
  return true;
}

/// Creates an empty board (5 attrs x 5 houses, all -1).
List<List<int>> emptyBoard() =>
    List.generate(5, (_) => List.filled(5, -1));

void main() {
  group('Einstein Riddle – cycleCell', () {
    test('increments from -1 to 0', () {
      expect(cycleCell(-1), 0);
    });

    test('increments from 0 to 1', () {
      expect(cycleCell(0), 1);
    });

    test('increments from 3 to 4', () {
      expect(cycleCell(3), 4);
    });

    test('wraps from 4 back to -1', () {
      expect(cycleCell(4), -1);
    });

    test('increments from 2 to 3', () {
      expect(cycleCell(2), 3);
    });

    test('wraps correctly at maxVal boundary', () {
      expect(cycleCell(5, maxVal: 5), -1);
    });
  });

  group('Einstein Riddle – checkWin', () {
    test('empty board does not win', () {
      expect(checkWin(emptyBoard()), isFalse);
    });

    test('canonical answer wins', () {
      expect(checkWin(canonicalAnswer), isTrue);
    });

    test('board with one wrong cell does not win', () {
      final board = List.generate(5, (a) => List.of(canonicalAnswer[a]));
      board[0][0] = 0; // wrong value
      expect(checkWin(board), isFalse);
    });

    test('board with last cell wrong does not win', () {
      final board = List.generate(5, (a) => List.of(canonicalAnswer[a]));
      board[4][4] = 0; // wrong value
      expect(checkWin(board), isFalse);
    });

    test('board with all -1 does not win', () {
      expect(checkWin(emptyBoard()), isFalse);
    });

    test('almost-correct board (one attr row off) does not win', () {
      final board = List.generate(5, (a) => List.of(canonicalAnswer[a]));
      board[2] = [0, 1, 2, 3, 4]; // wrong drinks row
      expect(checkWin(board), isFalse);
    });
  });

  group('Einstein Riddle – newGame initialisation', () {
    test('empty board has 5 attribute rows', () {
      final board = emptyBoard();
      expect(board.length, 5);
    });

    test('each attribute row has 5 house slots', () {
      final board = emptyBoard();
      for (final row in board) {
        expect(row.length, 5);
      }
    });

    test('all cells start as -1', () {
      final board = emptyBoard();
      for (final row in board) {
        for (final cell in row) {
          expect(cell, -1);
        }
      }
    });

    test('canonical answer has correct dimensions', () {
      expect(canonicalAnswer.length, 5);
      for (final row in canonicalAnswer) {
        expect(row.length, 5);
      }
    });
  });
}
