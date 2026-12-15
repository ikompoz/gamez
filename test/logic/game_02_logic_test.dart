// Tests for Sudoku — exercises the REAL implementation from package:gamez.
// Previously this file re-implemented the rules locally. See
// docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_02_sudoku/logic.dart';

/// A valid complete Sudoku solution, used to build deterministic fixtures.
const _solved = [
  [5, 3, 4, 6, 7, 8, 9, 1, 2],
  [6, 7, 2, 1, 9, 5, 3, 4, 8],
  [1, 9, 8, 3, 4, 2, 5, 6, 7],
  [8, 5, 9, 7, 6, 1, 4, 2, 3],
  [4, 2, 6, 8, 5, 3, 7, 9, 1],
  [7, 1, 3, 9, 2, 4, 8, 5, 6],
  [9, 6, 1, 5, 3, 7, 2, 8, 4],
  [2, 8, 7, 4, 1, 9, 6, 3, 5],
  [3, 4, 5, 2, 8, 6, 1, 7, 9],
];

/// [_solved] with the first two cells of row 0 blanked.
List<List<int>> _puzzleWithTwoBlanks() {
  final board = [for (final row in _solved) List<int>.from(row)];
  board[0][0] = 0;
  board[0][1] = 0;
  return board;
}

SudokuGame _fixture() =>
    SudokuGame.fromBoards(board: _puzzleWithTwoBlanks(), solution: _solved);

void main() {
  group('isPlacementValid', () {
    test('rejects a duplicate in the same row', () {
      final grid = List.generate(9, (_) => List.filled(9, 0));
      grid[0][0] = 5;
      expect(SudokuGame.isPlacementValid(grid, 0, 5, 5), isFalse);
    });

    test('rejects a duplicate in the same column', () {
      final grid = List.generate(9, (_) => List.filled(9, 0));
      grid[0][0] = 5;
      expect(SudokuGame.isPlacementValid(grid, 5, 0, 5), isFalse);
    });

    test('rejects a duplicate in the same 3x3 box', () {
      final grid = List.generate(9, (_) => List.filled(9, 0));
      grid[0][0] = 5;
      expect(SudokuGame.isPlacementValid(grid, 1, 1, 5), isFalse);
    });

    test('accepts a value that clashes nowhere', () {
      final grid = List.generate(9, (_) => List.filled(9, 0));
      grid[0][0] = 5;
      expect(SudokuGame.isPlacementValid(grid, 4, 4, 5), isTrue);
    });
  });

  group('generation', () {
    test('produces a fully solved board', () {
      final game = SudokuGame(random: Random(1));
      for (var r = 0; r < 9; r++) {
        for (var c = 0; c < 9; c++) {
          expect(game.solution[r][c], inInclusiveRange(1, 9));
        }
      }
    });

    test('every row, column and box holds 1-9 exactly once', () {
      final game = SudokuGame(random: Random(2));
      final solution = game.solution;

      for (var i = 0; i < 9; i++) {
        expect(solution[i].toSet(), hasLength(9), reason: 'row $i');
        expect(
          <int>{for (var r = 0; r < 9; r++) solution[r][i]},
          hasLength(9),
          reason: 'column $i',
        );
      }
      for (var br = 0; br < 9; br += 3) {
        for (var bc = 0; bc < 9; bc += 3) {
          final box = <int>[];
          for (var r = br; r < br + 3; r++) {
            for (var c = bc; c < bc + 3; c++) {
              box.add(solution[r][c]);
            }
          }
          expect(box.toSet(), hasLength(9), reason: 'box $br,$bc');
        }
      }
    });

    test('the starting board agrees with the solution wherever filled', () {
      final game = SudokuGame(random: Random(3));
      for (var r = 0; r < 9; r++) {
        for (var c = 0; c < 9; c++) {
          if (game.board[r][c] != 0) {
            expect(game.board[r][c], game.solution[r][c]);
          }
        }
      }
    });

    test('generated puzzles have exactly one solution', () {
      // The original implementation removed clues blindly, which can leave a
      // puzzle with several valid answers.
      for (var seed = 0; seed < 3; seed++) {
        final game = SudokuGame(random: Random(seed));
        expect(
          SudokuGame.countSolutions(game.board),
          1,
          reason: 'seed $seed produced an ambiguous puzzle',
        );
      }
    });

    test('harder difficulties leave no more clues than easier ones', () {
      final easy = SudokuGame(difficulty: Difficulty.easy, random: Random(5));
      final hard = SudokuGame(difficulty: Difficulty.hard, random: Random(5));
      expect(hard.emptyCount, greaterThanOrEqualTo(easy.emptyCount));
    });

    test('given flags mark exactly the filled starting cells', () {
      final game = SudokuGame(random: Random(4));
      for (var r = 0; r < 9; r++) {
        for (var c = 0; c < 9; c++) {
          expect(game.given[r][c], game.board[r][c] != 0);
        }
      }
    });

    test('is deterministic for a given seed', () {
      expect(
        SudokuGame(random: Random(9)).board,
        SudokuGame(random: Random(9)).board,
      );
    });
  });

  group('countSolutions', () {
    test('a complete valid board counts as one solution', () {
      expect(SudokuGame.countSolutions(_solved), 1);
    });

    test('detects an ambiguous board', () {
      // Blanking two full rows leaves many valid completions.
      final grid = [for (final row in _solved) List<int>.from(row)];
      for (var c = 0; c < 9; c++) {
        grid[0][c] = 0;
        grid[1][c] = 0;
      }
      expect(SudokuGame.countSolutions(grid), greaterThan(1));
    });

    test('does not modify the grid it is given', () {
      final grid = _puzzleWithTwoBlanks();
      SudokuGame.countSolutions(grid);
      expect(grid[0][0], 0);
    });
  });

  group('editing', () {
    test('writes a value into an empty cell', () {
      final game = _fixture();
      expect(game.setCell(0, 0, 5), isTrue);
      expect(game.board[0][0], 5);
    });

    test('refuses to overwrite a starting clue', () {
      final game = _fixture();
      expect(game.isEditable(0, 2), isFalse);
      expect(game.setCell(0, 2, 9), isFalse);
      expect(game.board[0][2], 4, reason: 'the clue must be unchanged');
    });

    test('clearing an editable cell empties it', () {
      final game = _fixture();
      game.setCell(0, 0, 5);
      expect(game.clearCell(0, 0), isTrue);
      expect(game.board[0][0], 0);
    });

    test('restart clears player entries but keeps the clues', () {
      final game = _fixture();
      game.setCell(0, 0, 9);
      game.restart();

      expect(game.board[0][0], 0, reason: 'player entry cleared');
      expect(game.board[0][2], 4, reason: 'original clue kept');
    });
  });

  group('conflicts', () {
    test('an empty cell never conflicts', () {
      final game = _fixture();
      expect(game.hasConflict(0, 0), isFalse);
    });

    test('flags a duplicate within the row', () {
      final game = _fixture();
      game.setCell(0, 0, 6); // 6 already sits at row 0, column 3.
      expect(game.hasConflict(0, 0), isTrue);
    });

    test('flags a duplicate within the column', () {
      final game = _fixture();
      game.setCell(0, 0, 8); // 8 already sits at row 3, column 0.
      expect(game.hasConflict(0, 0), isTrue);
    });

    test('accepts the correct value without conflict', () {
      final game = _fixture();
      game.setCell(0, 0, 5);
      expect(game.hasConflict(0, 0), isFalse);
    });

    test('conflicts lists every offending cell', () {
      final game = _fixture();
      game.setCell(0, 0, 6);
      expect(game.conflicts, isNotEmpty);
      expect(game.conflicts, contains((row: 0, col: 0)));
    });

    test('a correctly completed board has no conflicts', () {
      final game = _fixture();
      game.setCell(0, 0, 5);
      game.setCell(0, 1, 3);
      expect(game.conflicts, isEmpty);
    });
  });

  group('solving', () {
    test('a fresh puzzle is not solved', () {
      expect(_fixture().isSolved, isFalse);
    });

    test('filling every cell correctly solves the puzzle', () {
      final game = _fixture();
      game.setCell(0, 0, 5);
      game.setCell(0, 1, 3);
      expect(game.isSolved, isTrue);
    });

    test('a full but wrong board is not solved', () {
      final game = _fixture();
      game.setCell(0, 0, 3);
      game.setCell(0, 1, 5); // Swapped.
      expect(game.isSolved, isFalse);
    });

    test('emptyCount tracks remaining blanks', () {
      final game = _fixture();
      expect(game.emptyCount, 2);
      game.setCell(0, 0, 5);
      expect(game.emptyCount, 1);
    });
  });

  group('hints', () {
    test('fills a cell with its correct value', () {
      final game = _fixture();
      final hint = game.revealHint()!;

      expect(game.board[hint.row][hint.col], hint.value);
      expect(hint.value, _solved[hint.row][hint.col]);
    });

    test('returns null once the board is complete', () {
      final game = _fixture();
      game.setCell(0, 0, 5);
      game.setCell(0, 1, 3);
      expect(game.revealHint(), isNull);
    });

    test('corrects a wrong entry rather than skipping it', () {
      final game = _fixture();
      game.setCell(0, 0, 9); // Wrong value.
      // Only two cells differ from the solution, so hints must fix both.
      game.revealHint();
      game.revealHint();
      expect(game.isSolved, isTrue);
    });
  });

  group('difficulty', () {
    test('changing difficulty starts a new puzzle', () {
      final game = SudokuGame(difficulty: Difficulty.easy, random: Random(1));
      game.setDifficulty(Difficulty.hard);
      expect(game.difficulty, Difficulty.hard);
      expect(SudokuGame.countSolutions(game.board), 1);
    });

    test('each level defines how many clues to remove', () {
      expect(
        Difficulty.easy.cluesRemoved,
        lessThan(Difficulty.medium.cluesRemoved),
      );
      expect(
        Difficulty.medium.cluesRemoved,
        lessThan(Difficulty.hard.cluesRemoved),
      );
    });
  });

  group('board invariants', () {
    test('board is not modifiable through the public getter', () {
      final game = _fixture();
      expect(() => game.board[0][0] = 9, throwsUnsupportedError);
    });

    test('fromBoards copies rather than aliases its input', () {
      final source = _puzzleWithTwoBlanks();
      final game = SudokuGame.fromBoards(board: source, solution: _solved);
      source[5][5] = 0;
      expect(game.board[5][5], isNot(0));
    });
  });
}
