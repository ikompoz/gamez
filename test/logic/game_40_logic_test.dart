// Tests for Checkers — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_40_checkers/logic.dart';

/// Plays [red] against [black] through one engine.
///
/// `bestMove()` takes the side to move from the board, so one game can be
/// driven by two difficulties just by switching the setting.
(Side? winner, int hops, bool drew) _play(
  Difficulty red,
  Difficulty black,
  int seed,
) {
  final game = CheckersGame(difficulty: red, random: Random(seed));

  var hops = 0;
  while (!game.isOver && hops < 1000) {
    game.difficulty = game.turn == Side.red ? red : black;
    final move = game.bestMove();
    if (move == null || !game.play(move)) break;
    hops++;
  }
  return (game.winner, hops, game.isDraw);
}

void main() {
  group('the opening position', () {
    test('is twelve pieces a side on the dark squares', () {
      final game = CheckersGame();

      expect(game.redCount, 12);
      expect(game.blackCount, 12);
      expect(game.turn, Side.red, reason: 'red moves first');
      expect(game.kingsOf(Side.red), 0);
      expect(game.kingsOf(Side.black), 0);
    });

    test('every piece sits on a playable square', () {
      final game = CheckersGame();

      for (var r = 0; r < CheckersGame.size; r++) {
        for (var c = 0; c < CheckersGame.size; c++) {
          final square = Square(r, c);
          if (game.pieceAt(square) != null) {
            expect(square.isPlayable, isTrue, reason: '$square is light');
          }
        }
      }
    });

    test('black fills the top rows and red the bottom', () {
      final game = CheckersGame();

      expect(game.pieceAt(const Square(0, 1))?.side, Side.black);
      expect(game.pieceAt(const Square(2, 1))?.side, Side.black);
      expect(game.pieceAt(const Square(3, 0)), isNull,
          reason: 'the middle two rows start empty');
      expect(game.pieceAt(const Square(4, 1)), isNull);
      expect(game.pieceAt(const Square(5, 0))?.side, Side.red);
      expect(game.pieceAt(const Square(7, 0))?.side, Side.red);
    });

    test('red has seven opening moves', () {
      final game = CheckersGame();

      expect(game.legalMoves, hasLength(7));
      expect(game.legalMoves.every((move) => !move.isCapture), isTrue);
    });

    test('the board cannot be modified through the getter', () {
      final game = CheckersGame();

      expect(() => game.board[0] = const Piece(Side.red),
          throwsUnsupportedError);
    });
  });

  group('movement', () {
    test('a man moves diagonally forward only', () {
      final game = CheckersGame.fromRows(const [
        '........',
        '........',
        '........',
        '........',
        '...r....',
        '........',
        '........',
        '........',
      ]);

      final destinations =
          game.movesFrom(const Square(4, 3)).map((m) => m.to).toSet();

      expect(destinations, {const Square(3, 2), const Square(3, 4)});
      expect(destinations.every((s) => s.row < 4), isTrue,
          reason: 'red moves up the board');
    });

    test('a black man moves the other way', () {
      final game = CheckersGame.fromRows(
        const [
          '........',
          '........',
          '........',
          '........',
          '...b....',
          '........',
          '........',
          '........',
        ],
        turn: Side.black,
      );

      final destinations =
          game.movesFrom(const Square(4, 3)).map((m) => m.to).toSet();

      expect(destinations, {const Square(5, 2), const Square(5, 4)});
    });

    test('a king moves in all four directions', () {
      final game = CheckersGame.fromRows(const [
        '........',
        '........',
        '........',
        '........',
        '...R....',
        '........',
        '........',
        '........',
      ]);

      final destinations =
          game.movesFrom(const Square(4, 3)).map((m) => m.to).toSet();

      expect(destinations, hasLength(4));
      expect(destinations, contains(const Square(5, 2)));
      expect(destinations, contains(const Square(3, 4)));
    });

    test('a piece cannot move onto an occupied square', () {
      final game = CheckersGame.fromRows(const [
        '........',
        '........',
        '........',
        '..r.r...',
        '...r....',
        '........',
        '........',
        '........',
      ]);

      expect(game.movesFrom(const Square(4, 3)), isEmpty,
          reason: 'both forward squares hold friendly pieces');
    });

    test('an illegal move is refused and changes nothing', () {
      final game = CheckersGame();
      final before = game.board;

      expect(game.play(const Move(Square(5, 0), Square(3, 0))), isFalse);
      expect(game.board, before);
      expect(game.turn, Side.red);
    });
  });

  group('capturing', () {
    test('a jump removes the piece hopped over', () {
      final game = CheckersGame.fromRows(const [
        '........',
        '........',
        '........',
        '........',
        '...b....',
        '..r.....',
        '........',
        '........',
      ]);

      final jump = game.legalMoves.single;

      expect(jump.isCapture, isTrue);
      expect(jump.captured, const Square(4, 3));

      game.play(jump);

      expect(game.pieceAt(const Square(4, 3)), isNull);
      expect(game.pieceAt(const Square(3, 4))?.side, Side.red);
      expect(game.blackCount, 0);
    });

    test('a jump needs an empty landing square', () {
      final game = CheckersGame.fromRows(const [
        '........',
        '........',
        '........',
        '....r...',
        '...b....',
        '..r.....',
        '........',
        '........',
      ]);

      expect(
        game.movesFrom(const Square(5, 2)).any((m) => m.isCapture),
        isFalse,
        reason: 'the landing square is blocked by a friendly piece',
      );
    });

    test('captures are compulsory', () {
      final game = CheckersGame.fromRows(const [
        '........',
        '........',
        '........',
        '........',
        '...b....',
        '..r...r.',
        '........',
        '........',
      ]);

      expect(game.legalMoves, hasLength(1));
      expect(game.legalMoves.single.isCapture, isTrue);
    });

    test('a piece that cannot capture cannot move while one must', () {
      // The shipped version listed a piece's own moves without consulting
      // the rest of the board, so the player could tap the quiet piece and
      // ignore the capture — despite the file claiming to implement
      // mandatory captures.
      final game = CheckersGame.fromRows(const [
        '........',
        '........',
        '........',
        '........',
        '...b....',
        '..r...r.',
        '........',
        '........',
      ]);

      expect(game.movesFrom(const Square(5, 6)), isEmpty,
          reason: 'this piece may not move while another must capture');
      expect(game.movesFrom(const Square(5, 2)), hasLength(1));
    });

    test('a man may not jump backwards', () {
      final game = CheckersGame.fromRows(const [
        '........',
        '........',
        '........',
        '........',
        '........',
        '..r.....',
        '...b....',
        '........',
      ]);

      expect(game.legalMoves.any((m) => m.isCapture), isFalse,
          reason: 'a plain man only captures forwards');
    });

    test('a king may jump backwards', () {
      final game = CheckersGame.fromRows(const [
        '........',
        '........',
        '........',
        '........',
        '........',
        '..R.....',
        '...b....',
        '........',
      ]);

      final jump = game.legalMoves.single;

      expect(jump.isCapture, isTrue);
      expect(jump.to, const Square(7, 4));
    });
  });

  group('multi-jump', () {
    test('a capture that can continue keeps the turn', () {
      // The shipped version applied one hop and handed over, so the
      // second jump of a double capture could never be played.
      final game = CheckersGame.fromRows(const [
        '........',
        '........',
        '...b....',
        '........',
        '...b....',
        '..r.....',
        '........',
        '........',
      ]);

      game.play(game.legalMoves.single);

      expect(game.turn, Side.red, reason: 'the jump continues');
      expect(game.chainingFrom, const Square(3, 4));
      expect(game.blackCount, 1);
    });

    test('only the jumping piece may move mid-chain', () {
      final game = CheckersGame.fromRows(const [
        '........',
        '........',
        '...b....',
        '........',
        '...b....',
        '..r...r.',
        '........',
        '........',
      ]);

      game.play(
        game.legalMoves.firstWhere((m) => m.from == const Square(5, 2)),
      );

      expect(game.chainingFrom, isNotNull);
      expect(
        game.legalMoves.every((m) => m.from == game.chainingFrom),
        isTrue,
      );
      expect(game.movesFrom(const Square(5, 6)), isEmpty);
    });

    test('the chain ends when no jump remains', () {
      final game = CheckersGame.fromRows(const [
        '........',
        '........',
        '...b....',
        '........',
        '...b....',
        '..r.....',
        '........',
        '........',
      ]);

      game.play(game.legalMoves.single);
      game.play(game.legalMoves.single);

      expect(game.chainingFrom, isNull);
      expect(game.turn, Side.black);
      expect(game.blackCount, 0);
    });

    test('mid-chain only captures are offered', () {
      final game = CheckersGame.fromRows(const [
        '........',
        '........',
        '...b....',
        '........',
        '...b....',
        '..r.....',
        '........',
        '........',
      ]);

      game.play(game.legalMoves.single);

      expect(game.legalMoves.every((m) => m.isCapture), isTrue);
    });
  });

  group('crowning', () {
    test('a man reaching the far rank is crowned', () {
      final game = CheckersGame.fromRows(const [
        '........',
        '.r......',
        '........',
        '........',
        '........',
        '........',
        '........',
        '........',
      ]);

      game.play(game.legalMoves.first);

      final crowned = game.board.firstWhere((p) => p != null)!;
      expect(crowned.isKing, isTrue);
      expect(game.kingsOf(Side.red), 1);
    });

    test('black is crowned on the opposite rank', () {
      final game = CheckersGame.fromRows(
        const [
          '........',
          '........',
          '........',
          '........',
          '........',
          '........',
          '.b......',
          '........',
        ],
        turn: Side.black,
      );

      game.play(game.legalMoves.first);

      expect(game.kingsOf(Side.black), 1);
    });

    test('crowning ends the turn even mid-capture', () {
      // A freshly crowned king must not carry on jumping backwards in the
      // same turn; that is the standard rule.
      final game = CheckersGame.fromRows(const [
        '........',
        '.b......',
        '..r.....',
        '........',
        '........',
        '........',
        '........',
        '........',
      ]);

      final jump = game.legalMoves.single;
      game.play(jump);

      expect(game.pieceAt(jump.to)?.isKing, isTrue);
      expect(game.chainingFrom, isNull, reason: 'the turn ends on crowning');
      expect(game.turn, Side.black);
    });

    test('a king stays a king', () {
      final game = CheckersGame.fromRows(const [
        '........',
        '.R......',
        '........',
        '........',
        '........',
        '........',
        '........',
        '........',
      ]);

      game.play(game.legalMoves.first);

      expect(game.kingsOf(Side.red), 1);
    });
  });

  group('winning and drawing', () {
    test('a side with no pieces has lost', () {
      final game = CheckersGame.fromRows(const [
        '........',
        '........',
        '........',
        '........',
        '........',
        '..r.....',
        '........',
        '........',
      ]);

      expect(game.blackCount, 0);
      expect(game.isOver, isTrue);
      expect(game.winner, Side.red);
    });

    test('a side with no legal move has lost', () {
      // Being blocked is a loss in draughts, not a draw.
      final game = CheckersGame.fromRows(
        const [
          'b.......',
          '.r......',
          '..r.....',
          '........',
          '........',
          '........',
          '........',
          '........',
        ],
        turn: Side.black,
      );

      expect(game.blackCount, 1);
      expect(game.legalMovesFor(Side.black), isEmpty);
      expect(game.isOver, isTrue);
      expect(game.winner, Side.red);
    });

    test('shuffling kings is eventually a draw', () {
      // Without this an all-king endgame never terminates. Measured
      // before the rule existed: half of the hard-vs-medium games were
      // still running after 400 hops, with no capture in the last 270.
      final game = CheckersGame.fromRows(const [
        'R.......',
        '........',
        '........',
        '........',
        '........',
        '........',
        '........',
        '.......B',
      ]);

      // Two lone kings drift together and one gets taken, which resets
      // the counter. Keeping them apart is what actually produces the
      // shuffle, so each side plays the move that stays furthest from
      // the other king.
      var hops = 0;
      while (!game.isOver && hops < 500) {
        final mover = game.turn;
        final enemy = [
          for (var r = 0; r < CheckersGame.size; r++)
            for (var c = 0; c < CheckersGame.size; c++)
              if (game.pieceAt(Square(r, c))?.side == mover.other)
                Square(r, c),
        ].first;

        final moves = game.legalMoves;
        moves.sort((a, b) {
          int distance(Square s) =>
              (s.row - enemy.row).abs() + (s.col - enemy.col).abs();
          return distance(b.to).compareTo(distance(a.to));
        });

        game.play(moves.first);
        hops++;
      }

      expect(game.isOver, isTrue, reason: 'the game must terminate');
      expect(game.isDraw, isTrue);
      expect(game.winner, isNull);
      expect(
        game.idleTurns,
        greaterThanOrEqualTo(CheckersGame.idleTurnLimit),
      );
    });

    test('a capture resets the idle count', () {
      final game = CheckersGame.fromRows(const [
        '........',
        '........',
        '........',
        '........',
        '...b....',
        '..R.....',
        '........',
        '........',
      ]);

      game.play(game.legalMoves.single);

      expect(game.idleTurns, 0);
    });

    test('a man move resets the idle count', () {
      final game = CheckersGame.fromRows(const [
        '........',
        '........',
        '........',
        '........',
        '...r....',
        '........',
        '........',
        '.......B',
      ]);

      game.play(game.legalMoves.first);

      expect(game.idleTurns, 0, reason: 'a man move is progress');
    });
  });

  group('the computer', () {
    test('plays only on its turn', () {
      final game = CheckersGame();

      expect(game.playComputerTurn(), isEmpty, reason: 'red moves first');

      game.play(game.legalMoves.first);

      expect(game.playComputerTurn(), isNotEmpty);
    });

    test('plays a multi-jump out to the end', () {
      // Black moves down the board, so the pieces it jumps sit below it.
      final game = CheckersGame.fromRows(
        const [
          '........',
          '..b.....',
          '...r....',
          '........',
          '...r....',
          '........',
          '........',
          '........',
        ],
        turn: Side.black,
      );

      final hops = game.playComputerTurn();

      expect(hops, hasLength(2), reason: 'both jumps in one turn');
      expect(game.redCount, 0);
    });

    test('only ever returns a legal move', () {
      for (final difficulty in Difficulty.values) {
        final rng = Random(4);
        final game = CheckersGame(difficulty: difficulty, random: Random(8));

        var guard = 0;
        while (!game.isOver && guard++ < 300) {
          if (game.turn == Side.black) {
            final move = game.bestMove()!;
            expect(game.isLegal(move), isTrue,
                reason: '${difficulty.label} returned $move');
            game.play(move);
            continue;
          }
          final moves = game.legalMoves;
          if (moves.isEmpty) break;
          game.play(moves[rng.nextInt(moves.length)]);
        }
      }
    });

    test('never declines a compulsory capture', () {
      // Measured over 20 games: 239 compulsory positions, 239 captures.
      var chances = 0;
      var taken = 0;
      final rng = Random(2);

      for (var seed = 0; seed < 8; seed++) {
        final game = CheckersGame(
          difficulty: Difficulty.medium,
          random: Random(seed),
        );

        var guard = 0;
        while (!game.isOver && guard++ < 400) {
          if (game.turn == Side.red) {
            final moves = game.legalMoves;
            if (moves.isEmpty) break;
            game.play(moves[rng.nextInt(moves.length)]);
            continue;
          }

          final available = game.legalMoves;
          final mustCapture =
              available.isNotEmpty && available.every((m) => m.isCapture);

          final move = game.bestMove();
          if (move == null) break;

          if (mustCapture) {
            chances++;
            if (move.isCapture) taken++;
          }
          game.play(move);
        }
      }

      expect(chances, greaterThan(0), reason: 'the check must have run');
      expect(taken, chances);
    });

    test('every game terminates', () {
      // The draw rule is what makes this true; without it two strong
      // engines shuffle kings forever.
      for (var seed = 0; seed < 6; seed++) {
        final (_, hops, _) = _play(Difficulty.hard, Difficulty.medium, seed);

        expect(hops, lessThan(1000), reason: 'seed $seed never finished');
      }
    });
  });

  group('difficulty', () {
    test('all three levels are offered and ordered', () {
      expect(Difficulty.values, hasLength(3));
      for (final difficulty in Difficulty.values) {
        expect(difficulty.label, isNotEmpty);
      }

      expect(Difficulty.easy.searchDepth, 0, reason: 'easy plays at random');
      expect(Difficulty.hard.searchDepth,
          greaterThan(Difficulty.medium.searchDepth));
    });

    test('hard beats easy', () {
      // Measured over 12 games with colours alternated: 12-0.
      var strong = 0, weak = 0;

      for (var seed = 0; seed < 6; seed++) {
        final strongIsRed = seed.isEven;
        final (winner, _, _) = strongIsRed
            ? _play(Difficulty.hard, Difficulty.easy, seed)
            : _play(Difficulty.easy, Difficulty.hard, seed);

        final strongSide = strongIsRed ? Side.red : Side.black;
        if (winner == strongSide) {
          strong++;
        } else if (winner != null) {
          weak++;
        }
      }

      expect(strong, greaterThan(weak), reason: 'hard=$strong easy=$weak');
    });

    test('medium beats easy', () {
      // Measured over 12 games with colours alternated: 12-0.
      var strong = 0, weak = 0;

      for (var seed = 0; seed < 6; seed++) {
        final strongIsRed = seed.isEven;
        final (winner, _, _) = strongIsRed
            ? _play(Difficulty.medium, Difficulty.easy, seed)
            : _play(Difficulty.easy, Difficulty.medium, seed);

        final strongSide = strongIsRed ? Side.red : Side.black;
        if (winner == strongSide) {
          strong++;
        } else if (winner != null) {
          weak++;
        }
      }

      expect(strong, greaterThan(weak), reason: 'medium=$strong easy=$weak');
    });

    test('hard never loses to medium', () {
      // Measured over 12 games: 5 wins, 7 draws, 0 losses. The two share
      // an evaluation and differ only in search depth, so most games are
      // drawn rather than won — worth stating as "never loses" rather
      // than overclaiming a win rate.
      var losses = 0;

      for (var seed = 0; seed < 6; seed++) {
        final strongIsRed = seed.isEven;
        final (winner, _, _) = strongIsRed
            ? _play(Difficulty.hard, Difficulty.medium, seed)
            : _play(Difficulty.medium, Difficulty.hard, seed);

        final weakSide = strongIsRed ? Side.black : Side.red;
        if (winner == weakSide) losses++;
      }

      expect(losses, 0);
    });
  });

  group('scoring', () {
    test('a win is tallied', () {
      final game = CheckersGame.fromRows(const [
        '........',
        '........',
        '........',
        '........',
        '...b....',
        '..r.....',
        '........',
        '........',
      ]);

      game.play(game.legalMoves.single);

      expect(game.winner, Side.red);
      expect(game.playerWins, 1);
    });

    test('newGame resets the board and keeps the tally', () {
      final game = CheckersGame.fromRows(const [
        '........',
        '........',
        '........',
        '........',
        '...b....',
        '..r.....',
        '........',
        '........',
      ]);
      game.play(game.legalMoves.single);

      game.newGame();

      expect(game.redCount, 12);
      expect(game.blackCount, 12);
      expect(game.turn, Side.red);
      expect(game.idleTurns, 0);
      expect(game.playerWins, 1, reason: 'the tally is the running score');
    });

    test('resetScore clears the tally', () {
      final game = CheckersGame();
      game.resetScore();

      expect(game.playerWins, 0);
      expect(game.computerWins, 0);
    });
  });

  group('value types', () {
    test('squares, pieces and moves compare by value', () {
      expect(const Square(2, 3), const Square(2, 3));
      expect(const Square(2, 3), isNot(const Square(3, 2)));

      expect(const Piece(Side.red), const Piece(Side.red));
      expect(
        const Piece(Side.red),
        isNot(const Piece(Side.red, isKing: true)),
      );

      expect(
        const Move(Square(1, 1), Square(2, 2)),
        const Move(Square(1, 1), Square(2, 2)),
      );
      expect(
        const Move(Square(1, 1), Square(3, 3), captured: Square(2, 2)),
        isNot(const Move(Square(1, 1), Square(3, 3))),
      );
    });

    test('only dark squares are playable', () {
      expect(const Square(0, 1).isPlayable, isTrue);
      expect(const Square(0, 0).isPlayable, isFalse);
    });

    test('off-board squares are invalid', () {
      expect(const Square(-1, 0).isValid, isFalse);
      expect(const Square(8, 0).isValid, isFalse);
      expect(const Square(7, 7).isValid, isTrue);
    });
  });
}
