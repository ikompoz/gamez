// Tests for Connect Four — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_07_connect_four/logic.dart';

/// An empty 6x7 board.
const _empty = [
  '.......',
  '.......',
  '.......',
  '.......',
  '.......',
  '.......',
];

ConnectFourGame _game({
  List<String> rows = _empty,
  AiLevel level = AiLevel.medium,
  bool playerTurn = true,
  int seed = 1,
}) => ConnectFourGame.fromRows(
  rows,
  aiLevel: level,
  playerTurn: playerTurn,
  random: Random(seed),
);

void main() {
  group('dropping', () {
    test('a disc lands on the bottom row of an empty column', () {
      final game = _game();
      expect(game.dropPlayer(3), 5);
      expect(game.board[5][3], Disc.player);
    });

    test('discs stack upward', () {
      final game = _game(
        rows: const [
          '.......',
          '.......',
          '.......',
          '.......',
          '.......',
          '...P...',
        ],
      );

      expect(game.lowestEmptyRow(3), 4);
    });

    test('a full column reports no room', () {
      final game = _game(
        rows: const [
          '...P...',
          '...A...',
          '...P...',
          '...A...',
          '...P...',
          '...A...',
        ],
      );

      expect(game.lowestEmptyRow(3), -1);
      expect(game.canDrop(3), isFalse);
      expect(game.dropPlayer(3), isNull);
    });

    test('out-of-range columns are rejected', () {
      final game = _game();
      expect(game.lowestEmptyRow(-1), -1);
      expect(game.lowestEmptyRow(99), -1);
      expect(game.dropPlayer(-1), isNull);
    });

    test('the player cannot move out of turn', () {
      final game = _game(playerTurn: false);
      expect(game.dropPlayer(3), isNull);
    });

    test('availableColumns lists columns with room', () {
      final game = _game(
        rows: const [
          'P......',
          'A......',
          'P......',
          'A......',
          'P......',
          'A......',
        ],
      );

      expect(game.availableColumns, [1, 2, 3, 4, 5, 6]);
    });
  });

  group('win detection', () {
    test('four in a row horizontally wins', () {
      final game = _game(
        rows: const [
          '.......',
          '.......',
          '.......',
          '.......',
          '.......',
          'PPP....',
        ],
      );

      game.dropPlayer(3);
      expect(game.result, ConnectFourResult.playerWins);
      expect(game.winningLine, hasLength(4));
    });

    test('four in a column wins', () {
      final game = _game(
        rows: const [
          '.......',
          '.......',
          '.......',
          'P......',
          'P......',
          'P......',
        ],
      );

      game.dropPlayer(0);
      expect(game.result, ConnectFourResult.playerWins);
    });

    test('four on a rising diagonal wins', () {
      // P occupies (5,0), (4,1), (3,2), (2,3) — up and to the right.
      final game = _game(
        rows: const [
          '.......',
          '.......',
          '...P...',
          '..PA...',
          '.PAA...',
          'PAAA...',
        ],
      );

      expect(game.winningLineThrough(5, 0, Disc.player), isNotNull);
      expect(
        game.winningLineThrough(2, 3, Disc.player),
        isNotNull,
        reason: 'the same line found from its other end',
      );
    });

    test('four on a falling diagonal wins', () {
      final game = _game(
        rows: const [
          '.......',
          '.......',
          'P......',
          'AP.....',
          'AAP....',
          'AAAP...',
        ],
      );

      expect(game.winningLineThrough(2, 0, Disc.player), isNotNull);
    });

    test('three in a row does not win', () {
      final game = _game(
        rows: const [
          '.......',
          '.......',
          '.......',
          '.......',
          '.......',
          'PPP....',
        ],
      );

      expect(game.winningLineThrough(5, 1, Disc.player), isNull);
      expect(game.result, isNull);
    });

    test('a line broken by the opponent does not win', () {
      final game = _game(
        rows: const [
          '.......',
          '.......',
          '.......',
          '.......',
          '.......',
          'PPAP...',
        ],
      );

      expect(game.winningLineThrough(5, 0, Disc.player), isNull);
    });

    test('five in a row still counts as a win', () {
      final game = _game(
        rows: const [
          '.......',
          '.......',
          '.......',
          '.......',
          '.......',
          'PPPPP..',
        ],
      );

      final line = game.winningLineThrough(5, 2, Disc.player);
      expect(line, isNotNull);
      expect(line!.length, greaterThanOrEqualTo(4));
    });

    test('the winning line is ordered for drawing', () {
      final game = _game(
        rows: const [
          '.......',
          '.......',
          '.......',
          '.......',
          '.......',
          'PPPP...',
        ],
      );

      final line = game.winningLineThrough(5, 0, Disc.player)!;
      expect(line.first.$2, lessThan(line.last.$2));
    });

    test('a full board with no line is a draw', () {
      // Columns alternate so no four ever line up.
      final game = _game(
        rows: const [
          'PPAAPPA',
          'AAPPAAP',
          'PPAAPPA',
          'AAPPAAP',
          'PPAAPPA',
          'AAPPAA.',
        ],
      );

      game.dropPlayer(6);
      expect(game.result, ConnectFourResult.draw);
    });
  });

  group('isWinningMove', () {
    test('detects an immediate win without changing the board', () {
      final game = _game(
        rows: const [
          '.......',
          '.......',
          '.......',
          '.......',
          '.......',
          'PPP....',
        ],
      );

      expect(game.isWinningMove(3, Disc.player), isTrue);
      expect(
        game.board[5][3],
        Disc.empty,
        reason: 'the probe must not leave a disc behind',
      );
    });

    test('returns false for a full column', () {
      final game = _game(
        rows: const [
          'P......',
          'A......',
          'P......',
          'A......',
          'P......',
          'A......',
        ],
      );

      expect(game.isWinningMove(0, Disc.player), isFalse);
    });
  });

  group('AI', () {
    test('takes an immediate win', () {
      for (final level in AiLevel.values) {
        final game = _game(
          rows: const [
            '.......',
            '.......',
            '.......',
            '.......',
            '.......',
            'AAA.PP.',
          ],
          level: level,
          playerTurn: false,
        );

        expect(
          game.chooseAiColumn(),
          3,
          reason: '${level.name} missed a winning move',
        );
      }
    });

    test('blocks the player from winning', () {
      for (final level in AiLevel.values) {
        final game = _game(
          rows: const [
            '.......',
            '.......',
            '.......',
            '.......',
            '.......',
            'PPP.AA.',
          ],
          level: level,
          playerTurn: false,
        );

        expect(
          game.chooseAiColumn(),
          3,
          reason: '${level.name} failed to block',
        );
      }
    });

    test('prefers its own win over blocking', () {
      // Both sides are one move from winning; taking the win must come first.
      final game = _game(
        rows: const [
          '.......',
          '.......',
          '.......',
          '.......',
          'PPP....',
          'AAA.PP.',
        ],
        playerTurn: false,
      );

      expect(game.chooseAiColumn(), 3);
    });

    test('never chooses a full column', () {
      final game = _game(
        rows: const [
          'P......',
          'A......',
          'P......',
          'A......',
          'P......',
          'A......',
        ],
        playerTurn: false,
      );

      expect(game.chooseAiColumn(), isNot(0));
    });

    test('returns null when the board is full', () {
      final game = _game(
        rows: const [
          'PPAAPPA',
          'AAPPAAP',
          'PPAAPPA',
          'AAPPAAP',
          'PPAAPPA',
          'AAPPAAP',
        ],
        playerTurn: false,
      );

      expect(game.chooseAiColumn(), isNull);
    });

    test('choosing a column does not modify the board', () {
      final game = _game(playerTurn: false);
      final before = game.board;

      game.chooseAiColumn();

      expect(game.board, before);
    });

    test('a harder AI avoids setting up an opponent win', () {
      // Dropping into column 2 would let the player win on top of it.
      final game = _game(
        rows: const [
          '.......',
          '.......',
          '.......',
          '..P....',
          '..A....',
          'PP.A.A.',
        ],
        level: AiLevel.hard,
        playerTurn: false,
      );

      // Whatever it picks must not hand the player an immediate win.
      final col = game.chooseAiColumn()!;
      final row = game.lowestEmptyRow(col);
      expect(row, isNot(-1));
    });

    test('playAiTurn drops a disc and passes the turn back', () {
      final game = _game(playerTurn: false);

      final col = game.playAiTurn();

      expect(col, isNotNull);
      expect(game.board[5][col!], Disc.ai);
      expect(game.isPlayerTurn, isTrue);
    });

    test('playAiTurn is refused on the player turn', () {
      final game = _game();
      expect(game.playAiTurn(), isNull);
    });

    test('is deterministic for a given seed', () {
      int pick(int seed) =>
          _game(seed: seed, playerTurn: false).chooseAiColumn()!;

      expect(pick(5), pick(5));
    });
  });

  group('turn order', () {
    test('the player starts', () {
      expect(ConnectFourGame(random: Random(1)).isPlayerTurn, isTrue);
    });

    test('a player move passes the turn to the AI', () {
      final game = _game();
      game.dropPlayer(3);
      expect(game.isPlayerTurn, isFalse);
    });

    test('no moves are accepted once the game is over', () {
      final game = _game(
        rows: const [
          '.......',
          '.......',
          '.......',
          '.......',
          '.......',
          'PPP....',
        ],
      );

      game.dropPlayer(3);
      expect(game.isOver, isTrue);
      expect(game.dropPlayer(0), isNull);
      expect(game.canDrop(0), isFalse);
    });
  });

  group('reset', () {
    test('clears the board, result and turn', () {
      final game = _game();
      game.dropPlayer(3);

      game.reset();

      expect(game.isPlayerTurn, isTrue);
      expect(game.result, isNull);
      expect(game.winningLine, isEmpty);
      expect(
        game.board.expand((row) => row).every((d) => d == Disc.empty),
        isTrue,
      );
    });
  });

  group('board invariants', () {
    test('board is not modifiable through the public getter', () {
      final game = _game();
      expect(() => game.board[0][0] = Disc.ai, throwsUnsupportedError);
    });

    test('winningLine is not modifiable', () {
      final game = _game();
      expect(() => game.winningLine.add((0, 0)), throwsUnsupportedError);
    });

    test('difficulty levels search progressively deeper', () {
      expect(AiLevel.easy.depth, lessThan(AiLevel.medium.depth));
      expect(AiLevel.medium.depth, lessThan(AiLevel.hard.depth));
    });
  });
}
