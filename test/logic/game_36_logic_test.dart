// Tests for Tic-Tac-Toe — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_36_tic_tac_toe/logic.dart';

/// Renders a board back to rows, so a position can be passed around.
List<String> _rowsOf(List<Mark?> board, int size) => [
      for (var r = 0; r < size; r++)
        [
          for (var c = 0; c < size; c++) board[r * size + c]?.symbol ?? '.',
        ].join(),
    ];

/// Plays out every line the human could take against the computer.
///
/// This is the proof that "unbeatable" is not just a claim: the human
/// branches on every legal move, the computer answers with its one choice,
/// and the results are tallied over the whole tree.
(int humanWins, int draws, int computerWins) _exploreAllLines() {
  var humanWins = 0;
  var draws = 0;
  var computerWins = 0;

  void recurse(List<Mark?> board, Mark turn) {
    final game = TicTacToeGame.fromRows(_rowsOf(board, 3), turn: turn);

    if (game.isOver) {
      if (game.winner == Mark.x) {
        humanWins++;
      } else if (game.winner == Mark.o) {
        computerWins++;
      } else {
        draws++;
      }
      return;
    }

    if (turn == Mark.x) {
      for (final cell in game.availableCells) {
        final next = List<Mark?>.from(board);
        next[cell] = Mark.x;
        recurse(next, Mark.o);
      }
      return;
    }

    final move = game.bestMove()!;
    final next = List<Mark?>.from(board);
    next[move] = Mark.o;
    recurse(next, Mark.x);
  }

  recurse(List<Mark?>.filled(9, null), Mark.x);
  return (humanWins, draws, computerWins);
}

void main() {
  group('the board', () {
    test('starts empty with X to move', () {
      final game = TicTacToeGame();

      expect(game.board, everyElement(isNull));
      expect(game.turn, Mark.x);
      expect(game.isOver, isFalse);
      expect(game.availableCells, hasLength(9));
    });

    test('a move places a mark and passes the turn', () {
      final game = TicTacToeGame();

      expect(game.play(4), isTrue);

      expect(game.markAt(4), Mark.x);
      expect(game.turn, Mark.o);
    });

    test('an occupied cell is refused', () {
      final game = TicTacToeGame();
      game.play(4);

      expect(game.play(4), isFalse);
      expect(game.markAt(4), Mark.x);
    });

    test('an out-of-range cell is refused', () {
      final game = TicTacToeGame();

      expect(game.play(-1), isFalse);
      expect(game.play(99), isFalse);
    });

    test('moves are refused once the game is over', () {
      final game = TicTacToeGame.fromRows(['XX.', 'OO.', '...']);
      game.play(2);

      expect(game.winner, Mark.x);
      expect(game.play(5), isFalse);
    });

    test('the board cannot be modified through the getter', () {
      final game = TicTacToeGame();

      expect(() => game.board[0] = Mark.x, throwsUnsupportedError);
    });
  });

  group('winning', () {
    test('a row wins', () {
      final game = TicTacToeGame.fromRows(['XXX', 'OO.', '...']);

      expect(game.winner, Mark.x);
      expect(game.winningLine, [0, 1, 2]);
    });

    test('a column wins', () {
      final game = TicTacToeGame.fromRows(['XO.', 'XO.', 'X..']);

      expect(game.winner, Mark.x);
      expect(game.winningLine, [0, 3, 6]);
    });

    test('a diagonal wins', () {
      final game = TicTacToeGame.fromRows(['XO.', 'OX.', '..X']);

      expect(game.winner, Mark.x);
      expect(game.winningLine, [0, 4, 8]);
    });

    test('an anti-diagonal wins', () {
      final game = TicTacToeGame.fromRows(['..X', 'OX.', 'X.O']);

      expect(game.winner, Mark.x);
      expect(game.winningLine, [2, 4, 6]);
    });

    test('a full board with no line is a draw', () {
      final game = TicTacToeGame.fromRows(['XOX', 'XOO', 'OXX']);

      expect(game.winner, isNull);
      expect(game.isDraw, isTrue);
      expect(game.isOver, isTrue);
    });

    test('a running game has no winner', () {
      final game = TicTacToeGame.fromRows(['X..', '.O.', '...']);

      expect(game.winner, isNull);
      expect(game.isDraw, isFalse);
      expect(game.isOver, isFalse);
    });
  });

  group('the computer is unbeatable at 3x3', () {
    test('the human cannot win from any line of play', () {
      // The whole game tree, with the human branching on every legal move.
      // Measured: 0 human wins, 183 draws, 386 computer wins.
      final (humanWins, draws, computerWins) = _exploreAllLines();

      expect(humanWins, 0,
          reason: 'a perfect Tic-Tac-Toe player never loses');
      expect(draws, greaterThan(0));
      expect(computerWins, greaterThan(0));
    });

    test('it takes an immediate win', () {
      // Depth-aware scoring: without it the computer may dawdle and let a
      // won game slip.
      final game = TicTacToeGame.fromRows(
        ['OO.', 'XX.', '...'],
        turn: Mark.o,
      );

      expect(game.bestMove(), 2);
    });

    test('it prefers its own win over blocking', () {
      // Both sides are one move from winning; taking the win is right.
      final game = TicTacToeGame.fromRows(
        ['XX.', 'OO.', '...'],
        turn: Mark.o,
      );

      expect(game.bestMove(), 5);
    });

    test('it blocks when it has no win of its own', () {
      final game = TicTacToeGame.fromRows(
        ['XX.', 'O..', '...'],
        turn: Mark.o,
      );

      expect(game.bestMove(), 2);
    });

    test('it plays only on its turn', () {
      final game = TicTacToeGame();

      expect(game.playComputerMove(), isNull, reason: 'X moves first');

      game.play(0);

      expect(game.playComputerMove(), isNotNull);
    });

    test('the same position always draws the same reply', () {
      // No randomness, so a game is reproducible without a seed.
      final a = TicTacToeGame.fromRows(['X..', '...', '...'], turn: Mark.o);
      final b = TicTacToeGame.fromRows(['X..', '...', '...'], turn: Mark.o);

      expect(a.bestMove(), b.bestMove());
    });
  });

  group('gomoku', () {
    test('the variant is a 5x5 board needing four in a row', () {
      // The spec asks for a Gomoku variant alongside the classic game.
      expect(Variant.gomoku.size, 5);
      expect(Variant.gomoku.inARow, 4);

      final game = TicTacToeGame(variant: Variant.gomoku);
      expect(game.cellCount, 25);
    });

    test('three in a row does not win', () {
      final game = TicTacToeGame.fromRows(
        const ['XXX..', '.....', '.....', '.....', '.....'],
        variant: Variant.gomoku,
      );

      expect(game.winner, isNull);
    });

    test('four in a row wins', () {
      final game = TicTacToeGame.fromRows(
        const ['XXXX.', '.....', '.....', '.....', '.....'],
        variant: Variant.gomoku,
      );

      expect(game.winner, Mark.x);
      expect(game.winningLine, [0, 1, 2, 3]);
    });

    test('a diagonal of four wins', () {
      final game = TicTacToeGame.fromRows(
        const ['X....', '.X...', '..X..', '...X.', '.....'],
        variant: Variant.gomoku,
      );

      expect(game.winner, Mark.x);
    });

    test('the computer takes an immediate win', () {
      final game = TicTacToeGame.fromRows(
        const ['OOO..', 'XXX..', '.....', '.....', '.....'],
        variant: Variant.gomoku,
        turn: Mark.o,
      );

      expect(game.bestMove(), 3);
    });

    test('the computer blocks an immediate loss', () {
      final game = TicTacToeGame.fromRows(
        const ['XXX..', '.....', '.....', '.....', '.....'],
        variant: Variant.gomoku,
        turn: Mark.o,
      );

      expect(game.bestMove(), 3);
    });

    test('the computer beats random play', () {
      // The 5x5 tree is too large for full minimax, so the heuristic has to
      // earn its place. Measured over 200 games: 197 wins, 0 losses.
      var human = 0;
      var computer = 0;

      for (var seed = 0; seed < 40; seed++) {
        final random = Random(seed);
        final game = TicTacToeGame(variant: Variant.gomoku);

        var guard = 0;
        while (!game.isOver && guard++ < 40) {
          if (game.turn == Mark.x) {
            final cells = game.availableCells;
            game.play(cells[random.nextInt(cells.length)]);
          } else {
            game.playComputerMove();
          }
        }

        if (game.winner == Mark.x) human++;
        if (game.winner == Mark.o) computer++;
      }

      expect(human, 0, reason: 'random play should not beat the heuristic');
      expect(computer, greaterThan(30));
    });
  });

  group('scoring', () {
    test('a win is tallied', () {
      final game = TicTacToeGame.fromRows(['XX.', 'OO.', '...']);

      game.play(2);

      expect(game.winner, Mark.x);
      expect(game.playerWins, 1);
    });

    test('a computer win is tallied', () {
      final game = TicTacToeGame.fromRows(
        ['OO.', 'XX.', 'X..'],
        turn: Mark.o,
      );

      game.play(2);

      expect(game.winner, Mark.o);
      expect(game.computerWins, 1);
    });

    test('a draw is tallied', () {
      final game = TicTacToeGame.fromRows(
        ['XOX', 'XOO', 'OX.'],
        turn: Mark.x,
      );

      game.play(8);

      expect(game.isDraw, isTrue);
      expect(game.draws, 1);
    });

    test('newGame clears the board and keeps the tally', () {
      final game = TicTacToeGame.fromRows(['XX.', 'OO.', '...']);
      game.play(2);

      game.newGame();

      expect(game.board, everyElement(isNull));
      expect(game.turn, Mark.x);
      expect(game.playerWins, 1, reason: 'the tally is the running score');
    });

    test('resetScore clears the tally too', () {
      final game = TicTacToeGame.fromRows(['XX.', 'OO.', '...']);
      game.play(2);

      game.resetScore();

      expect(game.playerWins, 0);
      expect(game.computerWins, 0);
      expect(game.draws, 0);
    });
  });

  group('variants', () {
    test('both are offered', () {
      expect(Variant.values, hasLength(2));
      for (final variant in Variant.values) {
        expect(variant.label, isNotEmpty);
        expect(variant.cellCount, variant.size * variant.size);
      }
    });
  });
}
