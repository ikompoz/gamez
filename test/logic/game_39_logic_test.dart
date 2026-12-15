// Tests for Chess Puzzles — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_39_chess_puzzles/logic.dart';
import 'package:gamez/games/game_39_chess_puzzles/puzzles.dart';

/// A board with only the pieces named, everything else empty.
ChessBoard _position(List<String> rows) => ChessBoard(rows);

void main() {
  group('squares and moves', () {
    test('algebraic notation round-trips', () {
      expect(Square.parse('a8'), const Square(0, 0));
      expect(Square.parse('h1'), const Square(7, 7));
      expect(Square.parse('e4'), const Square(4, 4));

      expect(const Square(0, 0).name, 'a8');
      expect(const Square(7, 7).name, 'h1');
      expect(const Square(4, 4).name, 'e4');
    });

    test('nonsense notation is rejected', () {
      expect(Square.parse('z9'), isNull);
      expect(Square.parse('a9'), isNull);
      expect(Square.parse('a'), isNull);
      expect(Square.parse('aa1'), isNull);
    });

    test('a move parses from four characters', () {
      final move = ChessMove.parse('e1e8')!;

      expect(move.from, Square.parse('e1'));
      expect(move.to, Square.parse('e8'));
      expect(move.notation, 'e1e8');
    });

    test('a malformed move is rejected', () {
      expect(ChessMove.parse('e1e'), isNull);
      expect(ChessMove.parse('e1e9'), isNull);
      expect(ChessMove.parse(''), isNull);
    });

    test('moves and squares compare by value', () {
      expect(const Square(2, 3), const Square(2, 3));
      expect(ChessMove.parse('e1e8'), ChessMove.parse('e1e8'));
      expect(ChessMove.parse('e1e8'), isNot(ChessMove.parse('e1e7')));
    });
  });

  group('piece movement', () {
    test('a rook slides along rank and file but not through pieces', () {
      final board = _position(const [
        '........',
        '........',
        '........',
        '...P....',
        '...R...p',
        '........',
        '........',
        '........',
      ]);

      final destinations = {
        for (final move in board.pseudoMoves(Side.white))
          if (move.from == Square.parse('d4')) move.to.name,
      };

      expect(destinations, contains('d3'));
      expect(destinations, contains('a4'));
      expect(destinations, contains('h4'), reason: 'captures the black pawn');
      expect(
        destinations,
        isNot(contains('d5')),
        reason: 'blocked by its own pawn',
      );
      expect(
        destinations,
        isNot(contains('d6')),
        reason: 'cannot pass through',
      );
    });

    test('a bishop moves only on diagonals', () {
      final board = _position(const [
        '........',
        '........',
        '........',
        '........',
        '...B....',
        '........',
        '........',
        '........',
      ]);

      final destinations = {
        for (final move in board.pseudoMoves(Side.white)) move.to.name,
      };

      expect(destinations, contains('a7'));
      expect(destinations, contains('h8'));
      expect(destinations, isNot(contains('d5')), reason: 'not a diagonal');
    });

    test('a knight hops and is not blocked', () {
      final board = _position(const [
        '........',
        '........',
        '........',
        '........',
        '...N....',
        '...P....',
        '........',
        '........',
      ]);

      final destinations = {
        for (final move in board.pseudoMoves(Side.white))
          if (move.from == Square.parse('d4')) move.to.name,
      };

      expect(destinations, contains('c2'));
      expect(destinations, contains('e2'));
      expect(destinations, contains('b5'));
      expect(destinations, hasLength(8));
    });

    test('a queen combines rook and bishop', () {
      final rook = _position(const ['R.......']);
      final bishop = _position(const ['B.......']);
      final queen = _position(const ['Q.......']);

      final rookCount = rook.pseudoMoves(Side.white).length;
      final bishopCount = bishop.pseudoMoves(Side.white).length;
      final queenCount = queen.pseudoMoves(Side.white).length;

      expect(queenCount, rookCount + bishopCount);
    });

    test('a pawn steps forward, doubles from the start, takes diagonally', () {
      final board = _position(const [
        '........',
        '........',
        '........',
        '........',
        '........',
        '.....p..',
        '....P...',
        '........',
      ]);

      final destinations = {
        for (final move in board.pseudoMoves(Side.white))
          if (move.from == Square.parse('e2')) move.to.name,
      };

      expect(destinations, contains('e3'));
      expect(destinations, contains('e4'), reason: 'double step from rank 2');
      expect(destinations, contains('f3'), reason: 'captures diagonally');
      expect(destinations, isNot(contains('d3')), reason: 'nothing to take');
    });

    test('a blocked pawn cannot move at all', () {
      final board = _position(const [
        '........',
        '........',
        '........',
        '........',
        '........',
        '....n...',
        '....P...',
        '........',
      ]);

      final destinations = [
        for (final move in board.pseudoMoves(Side.white))
          if (move.from == Square.parse('e2')) move.to.name,
      ];

      expect(destinations, isEmpty);
    });

    test('a pawn reaching the last rank promotes to a queen', () {
      final board = _position(const [
        '........',
        'P.......',
        '........',
        '........',
        '........',
        '........',
        '........',
        '........',
      ]);

      final after = board.afterMove(ChessMove.parse('a7a8')!);

      expect(after.pieceAt(Square.parse('a8')!), 'Q');
    });

    test('black pawns move down the board', () {
      final board = _position(const [
        '........',
        '....p...',
        '........',
        '........',
        '........',
        '........',
        '........',
        '........',
      ]);

      final destinations = {
        for (final move in board.pseudoMoves(Side.black)) move.to.name,
      };

      expect(destinations, contains('e6'));
      expect(destinations, contains('e5'));
    });
  });

  group('check and mate', () {
    test('a rook on the file gives check', () {
      final board = _position(const [
        '....k...',
        '........',
        '........',
        '........',
        '........',
        '........',
        '........',
        '....R..K',
      ]);

      expect(board.isInCheck(Side.black), isTrue);
      expect(board.isInCheck(Side.white), isFalse);
    });

    test('a back-rank mate is detected', () {
      final board = _position(const [
        '....R..k',
        '......pp',
        '........',
        '........',
        '........',
        '........',
        '......PP',
        '.......K',
      ]);

      expect(board.isCheckmate(Side.black), isTrue);
    });

    test('check that can be blocked is not mate', () {
      final board = _position(const [
        '....R..k',
        '........',
        '......r.',
        '........',
        '........',
        '........',
        '........',
        '.......K',
      ]);

      expect(board.isInCheck(Side.black), isTrue);
      expect(
        board.isCheckmate(Side.black),
        isFalse,
        reason: 'the rook can interpose',
      );
    });

    test('stalemate is not checkmate', () {
      final board = _position(const [
        'k.......',
        '........',
        '.Q......',
        '........',
        '........',
        '........',
        '........',
        '.......K',
      ]);

      expect(board.isInCheck(Side.black), isFalse);
      expect(board.legalMoves(Side.black), isEmpty);
      expect(board.isStalemate(Side.black), isTrue);
      expect(board.isCheckmate(Side.black), isFalse);
    });

    test('a pinned piece may not expose its king', () {
      final board = _position(const [
        '....k...',
        '....r...',
        '........',
        '........',
        '........',
        '........',
        '........',
        '....R..K',
      ]);

      final rookMoves = [
        for (final move in board.legalMoves(Side.black))
          if (move.from == Square.parse('e7')) move.to.name,
      ];

      // The black rook is pinned to its king, so it may only move along
      // the e-file.
      expect(
        rookMoves.every((name) => name.startsWith('e')),
        isTrue,
        reason: 'moved off the pin: $rookMoves',
      );
    });

    test('a board without a king is not in check', () {
      final board = _position(const ['R.......']);

      expect(board.isInCheck(Side.black), isFalse);
    });
  });

  group('the shipped puzzle set', () {
    test('has the twenty puzzles the spec asks for', () {
      // The shipped game had five, four of them unsolvable.
      expect(kChessPuzzles, hasLength(20));

      final mateInOne = kChessPuzzles.where((p) => p.movesToMate == 1).length;
      final mateInTwo = kChessPuzzles.where((p) => p.movesToMate == 2).length;

      expect(mateInOne, greaterThan(0));
      expect(
        mateInTwo,
        greaterThan(0),
        reason: 'the spec asks for mate-in-1 AND mate-in-2',
      );
      expect(mateInOne + mateInTwo, kChessPuzzles.length);
    });

    test('every position is legal', () {
      for (final puzzle in kChessPuzzles) {
        final board = ChessBoard(puzzle.board);

        expect(
          board.kingSquare(Side.white),
          isNotNull,
          reason: '${puzzle.id}: no white king',
        );
        expect(
          board.kingSquare(Side.black),
          isNotNull,
          reason: '${puzzle.id}: no black king',
        );
        expect(
          board.isInCheck(Side.black),
          isFalse,
          reason:
              '${puzzle.id}: black is already in check, so it '
              'cannot be white to move',
        );
      }
    });

    test('every stored solution is a legal move', () {
      // Three of the five shipped solutions were not legal moves at all:
      // one targeted a square holding White's own king, and another named
      // a square the queen could not reach.
      for (final puzzle in kChessPuzzles) {
        final board = ChessBoard(puzzle.board);
        final move = ChessMove.parse(puzzle.solution);

        expect(
          move,
          isNotNull,
          reason: '${puzzle.id}: unparseable ${puzzle.solution}',
        );
        expect(
          board.isLegal(move!, Side.white),
          isTrue,
          reason: '${puzzle.id}: ${puzzle.solution} is not legal',
        );
      }
    });

    test('every mate-in-1 has exactly one mating move', () {
      // Uniqueness is what makes it a puzzle. This is the check that
      // would have caught the shipped set: four of its five puzzles had
      // no mating move at all.
      for (final puzzle in kChessPuzzles.where((p) => p.movesToMate == 1)) {
        final board = ChessBoard(puzzle.board);
        final mating = board.matingMoves();

        expect(
          mating,
          hasLength(1),
          reason:
              '${puzzle.id}: ${mating.length} mating moves '
              '${mating.map((m) => m.notation).toList()}',
        );
        expect(
          mating.single.notation,
          puzzle.solution,
          reason: '${puzzle.id}: stored solution disagrees',
        );
      }
    });

    test('every mate-in-2 has exactly one forcing key move', () {
      for (final puzzle in kChessPuzzles.where((p) => p.movesToMate == 2)) {
        final board = ChessBoard(puzzle.board);

        expect(
          board.matingMoves(),
          isEmpty,
          reason: '${puzzle.id}: mates in 1, so it is mislabelled',
        );

        final forcing = [
          for (final move in board.legalMoves(Side.white))
            if (board.forcesMateInTwo(move)) move,
        ];

        expect(
          forcing,
          hasLength(1),
          reason: '${puzzle.id}: ${forcing.length} forcing moves',
        );
        expect(
          forcing.single.notation,
          puzzle.solution,
          reason: '${puzzle.id}: stored key move disagrees',
        );
      }
    });

    test('every puzzle has a well-formed board', () {
      for (final puzzle in kChessPuzzles) {
        expect(puzzle.board, hasLength(8));
        for (final row in puzzle.board) {
          expect(row, hasLength(8), reason: '${puzzle.id}: bad row "$row"');
        }
      }
    });

    test('the key move starts from a white piece', () {
      // The title and hint name this piece, so it must be the mover.
      for (final puzzle in kChessPuzzles) {
        final col = puzzle.keySquare.codeUnitAt(0) - 'a'.codeUnitAt(0);
        final row = 8 - int.parse(puzzle.keySquare[1]);
        final piece = puzzle.board[row][col];
        expect(piece, isNot('.'), reason: puzzle.id);
        expect(piece, piece.toUpperCase(), reason: puzzle.id);
        expect('kqrbnp', contains(puzzle.keyPiece), reason: puzzle.id);
      }
    });
  });

  group('playing a puzzle', () {
    test('starts on the first puzzle, unsolved', () {
      final game = ChessPuzzleGame();

      expect(game.index, 0);
      expect(game.isSolved, isFalse);
      expect(game.solvedCount, 0);
      expect(game.puzzleCount, 20);
    });

    test('the mating move solves a mate-in-1', () {
      final game = ChessPuzzleGame();
      final key = ChessMove.parse(game.puzzle.solution)!;

      expect(game.submit(key), MoveResult.correct);
      expect(game.isSolved, isTrue);
      expect(game.solvedCount, 1);
      expect(game.board.isCheckmate(Side.black), isTrue);
    });

    test('a legal move that does not mate is wrong, not illegal', () {
      final game = ChessPuzzleGame();
      final key = ChessMove.parse(game.puzzle.solution)!;

      final other = game.board
          .legalMoves(Side.white)
          .firstWhere((move) => move != key);

      expect(game.submit(other), MoveResult.wrong);
      expect(game.isSolved, isFalse);
      expect(game.lastMoveWrong, isTrue);
    });

    test('an illegal move is reported separately', () {
      final game = ChessPuzzleGame();

      // A move from an empty square can never be legal.
      final empty = [
        for (var r = 0; r < 8; r++)
          for (var c = 0; c < 8; c++)
            if (game.board.pieceAt(Square(r, c)) == '.') Square(r, c),
      ].first;

      expect(
        game.submit(ChessMove(empty, const Square(4, 4))),
        MoveResult.illegal,
      );
      expect(game.attempts, 0, reason: 'an illegal move is not an attempt');
    });

    test('judgement comes from the board, not the stored string', () {
      // The shipped version compared the move against a hardcoded answer,
      // which is how four unsolvable puzzles went unnoticed. Here a real
      // puzzle is given a deliberately WRONG stored solution: the game
      // must still accept the move that actually mates, and must not
      // accept the string it was told to expect.
      final real = kChessPuzzles.firstWhere((p) => p.movesToMate == 1);
      final truth = ChessBoard(real.board).matingMoves().single;

      final game = ChessPuzzleGame(
        puzzles: [
          ChessPuzzle(
            // A legal move for white in this position, but not the mate.
            solution: ChessBoard(
              real.board,
            ).legalMoves(Side.white).firstWhere((m) => m != truth).notation,
            movesToMate: 1,
            board: real.board,
          ),
        ],
      );

      expect(
        game.submit(truth),
        MoveResult.correct,
        reason: 'the real mate is accepted despite the stored string',
      );
      expect(game.isSolved, isTrue);
      expect(game.board.isCheckmate(Side.black), isTrue);
    });

    test('a mate-in-2 needs both moves', () {
      final game = ChessPuzzleGame(
        puzzles: kChessPuzzles.where((p) => p.movesToMate == 2).toList(),
      );

      final key = ChessMove.parse(game.puzzle.solution)!;

      expect(game.submit(key), MoveResult.correct);
      expect(game.isSolved, isFalse, reason: 'mate is still one move away');
      expect(game.awaitingFinish, isTrue);
      expect(game.reply, isNotNull, reason: 'black answered');

      final finish = game.board.matingMoves();
      expect(finish, isNotEmpty);
      expect(game.submit(finish.first), MoveResult.solved);
      expect(game.isSolved, isTrue);
    });

    test('a non-forcing first move fails a mate-in-2', () {
      final game = ChessPuzzleGame(
        puzzles: kChessPuzzles.where((p) => p.movesToMate == 2).toList(),
      );

      final key = ChessMove.parse(game.puzzle.solution)!;
      final other = game.board
          .legalMoves(Side.white)
          .firstWhere((move) => move != key);

      expect(game.submit(other), MoveResult.wrong);
      expect(game.awaitingFinish, isFalse);
    });

    test('moves are ignored once solved', () {
      final game = ChessPuzzleGame();
      game.revealSolution();

      expect(game.isSolved, isTrue);
      expect(game.submit(ChessMove.parse('a1a2')!), MoveResult.wrong);
    });
  });

  group('selecting pieces', () {
    test('tapping a white piece with moves selects it', () {
      final game = ChessPuzzleGame();
      final key = ChessMove.parse(game.puzzle.solution)!;

      expect(game.tapSquare(key.from), isNull, reason: 'only selects');
      expect(game.selected, key.from);
    });

    test('tapping an empty square selects nothing', () {
      final game = ChessPuzzleGame();

      final empty = [
        for (var r = 0; r < 8; r++)
          for (var c = 0; c < 8; c++)
            if (game.board.pieceAt(Square(r, c)) == '.') Square(r, c),
      ].first;

      expect(game.tapSquare(empty), isNull);
      expect(game.selected, isNull);
    });

    test('tapping a black piece selects nothing', () {
      final game = ChessPuzzleGame();
      final blackKing = game.board.kingSquare(Side.black)!;

      expect(game.tapSquare(blackKing), isNull);
      expect(game.selected, isNull);
    });

    test('tapping the selected square puts the piece down', () {
      final game = ChessPuzzleGame();
      final key = ChessMove.parse(game.puzzle.solution)!;

      game.tapSquare(key.from);
      game.tapSquare(key.from);

      expect(game.selected, isNull);
    });

    test('a second tap plays the move', () {
      final game = ChessPuzzleGame();
      final key = ChessMove.parse(game.puzzle.solution)!;

      game.tapSquare(key.from);
      final move = game.tapSquare(key.to);

      expect(move, key);
      expect(game.isSolved, isTrue);
      expect(game.selected, isNull);
    });

    test('destinations are the legal moves for that piece', () {
      final game = ChessPuzzleGame();
      final key = ChessMove.parse(game.puzzle.solution)!;

      final destinations = game.destinationsFrom(key.from);

      expect(destinations, contains(key.to));
      for (final square in destinations) {
        expect(
          game.board.isLegal(ChessMove(key.from, square), Side.white),
          isTrue,
        );
      }
    });
  });

  group('navigating the set', () {
    test('next and previous wrap around', () {
      final game = ChessPuzzleGame();

      game.previous();
      expect(game.index, kChessPuzzles.length - 1);

      game.next();
      expect(game.index, 0);
    });

    test('moving on clears the solved state', () {
      final game = ChessPuzzleGame();
      game.revealSolution();
      expect(game.isSolved, isTrue);

      game.next();

      expect(game.isSolved, isFalse);
      expect(game.selected, isNull);
      expect(game.board.rows, ChessBoard(game.puzzle.board).rows);
    });

    test('reset restores the current puzzle', () {
      final game = ChessPuzzleGame();
      final original = game.board.rows;

      game.revealSolution();
      game.reset();

      expect(game.board.rows, original);
      expect(game.isSolved, isFalse);
    });

    test('the solved tally survives moving on', () {
      final game = ChessPuzzleGame();
      game.submit(ChessMove.parse(game.puzzle.solution)!);
      expect(game.solvedCount, 1);

      game.next();

      expect(game.solvedCount, 1, reason: 'the run total is cumulative');
    });

    test('resetProgress clears the run', () {
      final game = ChessPuzzleGame();
      game.submit(ChessMove.parse(game.puzzle.solution)!);
      game.next();

      game.resetProgress();

      expect(game.solvedCount, 0);
      expect(game.attempts, 0);
      expect(game.index, 0);
    });
  });

  group('reveal', () {
    test('plays every puzzle out to mate', () {
      // Both puzzle depths, end to end. This is also the check that the
      // stored solution really is a mating line for all twenty.
      for (var i = 0; i < kChessPuzzles.length; i++) {
        final game = ChessPuzzleGame();
        for (var n = 0; n < i; n++) {
          game.next();
        }

        game.revealSolution();

        expect(game.isSolved, isTrue, reason: game.puzzle.id);
        expect(
          game.board.isCheckmate(Side.black),
          isTrue,
          reason: '${game.puzzle.id} did not end in mate',
        );
      }
    });

    test('does not count towards the solved tally', () {
      final game = ChessPuzzleGame();
      game.revealSolution();

      expect(
        game.solvedCount,
        0,
        reason: 'being shown the answer is not solving it',
      );
    });
  });
}
