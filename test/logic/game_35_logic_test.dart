// Tests for Dots & Boxes — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_35_dots_and_boxes/logic.dart';

/// Every edge currently drawn on [game].
Set<Edge> _drawnOf(DotsAndBoxesGame game) =>
    {for (final e in game.allEdges) if (game.isDrawn(e)) e};

/// Plays [a] in the human seat against [b] in the computer seat.
///
/// Both sides choose through the real [DotsAndBoxesGame.bestMove], reading
/// the shared position, so this measures the strategies against each other
/// rather than against a stub.
(int humanWins, int computerWins, int draws) _match(
  Difficulty a,
  Difficulty b,
  int games,
) {
  var humanWins = 0;
  var computerWins = 0;
  var draws = 0;

  for (var g = 0; g < games; g++) {
    final board = DotsAndBoxesGame(random: Random(g));

    var guard = 0;
    while (!board.isOver && guard++ < 200) {
      final view = DotsAndBoxesGame.fromEdges(
        size: board.size,
        drawn: _drawnOf(board),
        difficulty: board.turn == Player.human ? a : b,
        turn: board.turn,
        random: Random(g * 31 + guard),
      );

      final move = view.bestMove();
      if (move == null) break;
      board.play(move);
    }

    if (board.humanScore > board.computerScore) {
      humanWins++;
    } else if (board.computerScore > board.humanScore) {
      computerWins++;
    } else {
      draws++;
    }
  }
  return (humanWins, computerWins, draws);
}

void main() {
  group('edges and boxes', () {
    test('the lattice has the right number of edges', () {
      final game = DotsAndBoxesGame(size: 4, random: Random(1));

      // (n+1) rows of n horizontal, plus n rows of (n+1) vertical.
      expect(game.allEdges, hasLength(2 * 4 * 5));
    });

    test('a box has four sides', () {
      final game = DotsAndBoxesGame(size: 4, random: Random(1));

      expect(game.sidesOfBox(1, 1), const [
        Edge(EdgeKind.horizontal, 1, 1),
        Edge(EdgeKind.horizontal, 2, 1),
        Edge(EdgeKind.vertical, 1, 1),
        Edge(EdgeKind.vertical, 1, 2),
      ]);
    });

    test('an inner edge touches two boxes', () {
      final game = DotsAndBoxesGame(size: 4, random: Random(1));

      expect(game.boxesTouching(const Edge(EdgeKind.horizontal, 1, 1)),
          [(0, 1), (1, 1)]);
    });

    test('a border edge touches one box', () {
      final game = DotsAndBoxesGame(size: 4, random: Random(1));

      expect(game.boxesTouching(const Edge(EdgeKind.horizontal, 0, 0)),
          [(0, 0)]);
      expect(game.boxesTouching(const Edge(EdgeKind.vertical, 0, 4)),
          [(0, 3)]);
    });

    test('off-lattice edges are rejected', () {
      final game = DotsAndBoxesGame(size: 4, random: Random(1));

      expect(game.inBounds(const Edge(EdgeKind.horizontal, -1, 0)), isFalse);
      // A horizontal edge cannot start in the last column.
      expect(game.inBounds(const Edge(EdgeKind.horizontal, 0, 4)), isFalse);
      // A vertical edge cannot start in the last row.
      expect(game.inBounds(const Edge(EdgeKind.vertical, 4, 0)), isFalse);
    });
  });

  group('playing', () {
    test('a fresh board is empty and the human starts', () {
      final game = DotsAndBoxesGame(random: Random(1));

      expect(game.availableEdges, hasLength(game.allEdges.length));
      expect(game.turn, Player.human);
      expect(game.humanScore, 0);
      expect(game.computerScore, 0);
      expect(game.isOver, isFalse);
    });

    test('drawing an edge passes the turn', () {
      final game = DotsAndBoxesGame(random: Random(1));

      game.play(const Edge(EdgeKind.horizontal, 0, 0));

      expect(game.turn, Player.computer);
    });

    test('completing a box keeps the turn', () {
      // The rule the whole game turns on.
      final game = DotsAndBoxesGame.fromEdges(
        size: 2,
        drawn: {
          Edge(EdgeKind.horizontal, 0, 0),
          Edge(EdgeKind.vertical, 0, 0),
          Edge(EdgeKind.vertical, 0, 1),
        },
      );

      final claimed = game.play(const Edge(EdgeKind.horizontal, 1, 0));

      expect(claimed, [(0, 0)]);
      expect(game.turn, Player.human, reason: 'a capture keeps the turn');
      expect(game.humanScore, 1);
    });

    test('an edge cannot be drawn twice', () {
      final game = DotsAndBoxesGame(random: Random(1));
      const edge = Edge(EdgeKind.horizontal, 0, 0);

      game.play(edge);

      expect(game.play(edge), isEmpty);
    });

    test('an off-lattice edge is refused', () {
      final game = DotsAndBoxesGame(random: Random(1));

      expect(game.play(const Edge(EdgeKind.horizontal, 99, 0)), isEmpty);
    });

    test('sidesOf counts the drawn sides of a box', () {
      final game = DotsAndBoxesGame.fromEdges(
        size: 2,
        drawn: {
          Edge(EdgeKind.horizontal, 0, 0),
          Edge(EdgeKind.vertical, 0, 0),
        },
      );

      expect(game.sidesOf(0, 0), 2);
      expect(game.sidesOf(1, 1), 0);
    });
  });

  group('finishing', () {
    test('the game ends when every edge is drawn', () {
      final game = DotsAndBoxesGame(size: 2, random: Random(1));

      var guard = 0;
      while (!game.isOver && guard++ < 100) {
        game.play(game.availableEdges.first);
      }

      expect(game.isOver, isTrue);
      expect(game.humanScore + game.computerScore, game.boxCount);
    });

    test('the higher score wins', () {
      final game = DotsAndBoxesGame(size: 2, random: Random(1));

      var guard = 0;
      while (!game.isOver && guard++ < 100) {
        game.play(game.availableEdges.first);
      }

      if (game.humanScore > game.computerScore) {
        expect(game.winner, Player.human);
      } else if (game.computerScore > game.humanScore) {
        expect(game.winner, Player.computer);
      } else {
        expect(game.isDraw, isTrue);
        expect(game.winner, isNull);
      }
    });

    test('there is no winner while the game runs', () {
      final game = DotsAndBoxesGame(random: Random(1));

      expect(game.winner, isNull);
      expect(game.isDraw, isFalse);
    });
  });

  group('the computer', () {
    test('plays only on its turn', () {
      final game = DotsAndBoxesGame(random: Random(1));

      expect(game.playComputerMove(), isNull, reason: 'the human is to move');

      game.play(const Edge(EdgeKind.horizontal, 0, 0));

      expect(game.playComputerMove(), isNotNull);
    });

    test('records its last move', () {
      final game = DotsAndBoxesGame(random: Random(1));
      game.play(const Edge(EdgeKind.horizontal, 0, 0));

      final move = game.playComputerMove();

      expect(game.lastComputerMove, move);
    });

    test('never passes up a free box', () {
      // Measured across full games at every difficulty. Leaving a box on
      // the table is simply a blunder, so no difficulty excuses it.
      var chances = 0;
      var missed = 0;

      for (final difficulty in Difficulty.values) {
        for (var g = 0; g < 12; g++) {
          final board = DotsAndBoxesGame(
            difficulty: difficulty,
            random: Random(g),
          );

          var guard = 0;
          while (!board.isOver && guard++ < 200) {
            final free = board.availableEdges.where((edge) {
              for (final (r, c) in board.boxesTouching(edge)) {
                if (board.ownerOf(r, c) == null && board.sidesOf(r, c) == 3) {
                  return true;
                }
              }
              return false;
            }).toList();

            final move = board.bestMove();
            if (move == null) break;

            if (free.isNotEmpty) {
              chances++;
              if (!free.contains(move)) missed++;
            }
            board.play(move);
          }
        }
      }

      expect(chances, greaterThan(100), reason: 'the check must see work');
      expect(missed, 0);
    });

    test('takes a box that is there for the taking', () {
      final game = DotsAndBoxesGame.fromEdges(
        size: 2,
        drawn: {
          Edge(EdgeKind.horizontal, 0, 0),
          Edge(EdgeKind.vertical, 0, 0),
          Edge(EdgeKind.vertical, 0, 1),
        },
        turn: Player.computer,
        random: Random(1),
      );

      final move = game.bestMove();

      expect(move, const Edge(EdgeKind.horizontal, 1, 0));
    });

    test('medium avoids handing over a box when it can', () {
      // A box on two sides: drawing a third gives it away. Other edges are
      // available, so a competent AI takes one of those.
      final game = DotsAndBoxesGame.fromEdges(
        size: 3,
        drawn: {
          Edge(EdgeKind.horizontal, 0, 0),
          Edge(EdgeKind.vertical, 0, 0),
        },
        difficulty: Difficulty.medium,
        turn: Player.computer,
        random: Random(1),
      );

      final move = game.bestMove()!;
      game.play(move);

      var threeSided = 0;
      for (var r = 0; r < 3; r++) {
        for (var c = 0; c < 3; c++) {
          if (game.ownerOf(r, c) == null && game.sidesOf(r, c) == 3) {
            threeSided++;
          }
        }
      }
      expect(threeSided, 0);
    });
  });

  group('difficulty', () {
    test('hard beats easy over a series', () {
      // The shipped AI took the first free edge when it could not capture,
      // which gives chains away constantly. These matches are what show the
      // replacement is actually better rather than merely different.
      final (hard, easy, _) = _match(Difficulty.hard, Difficulty.easy, 12);

      expect(hard, greaterThan(easy));
    });

    test('medium beats easy over a series', () {
      final (medium, easy, _) = _match(Difficulty.medium, Difficulty.easy, 12);

      expect(medium, greaterThan(easy));
    });

    test('hard beats medium over a series', () {
      final (hard, medium, _) = _match(Difficulty.hard, Difficulty.medium, 12);

      expect(hard, greaterThan(medium));
    });

    test('every difficulty is offered', () {
      expect(Difficulty.values, hasLength(3));
      for (final difficulty in Difficulty.values) {
        expect(difficulty.label, isNotEmpty);
      }
    });
  });

  group('scoring', () {
    test('newGame clears the board', () {
      final game = DotsAndBoxesGame(size: 2, random: Random(1));
      game.play(const Edge(EdgeKind.horizontal, 0, 0));

      game.newGame();

      expect(game.availableEdges, hasLength(game.allEdges.length));
      expect(game.turn, Player.human);
    });

    test('resetScore clears the streak too', () {
      final game = DotsAndBoxesGame(random: Random(1));

      game.resetScore();

      expect(game.humanWins, 0);
    });
  });

  group('board size', () {
    test('the default is a 5x5 dot grid', () {
      // The spec asks for 5x5 dots, which is 4x4 boxes.
      expect(DotsAndBoxesGame.defaultSize, 4);

      final game = DotsAndBoxesGame(random: Random(1));
      expect(game.boxCount, 16);
    });

    test('other sizes work too', () {
      final game = DotsAndBoxesGame(size: 3, random: Random(1));

      expect(game.boxCount, 9);
      expect(game.allEdges, hasLength(2 * 3 * 4));
    });
  });
}
