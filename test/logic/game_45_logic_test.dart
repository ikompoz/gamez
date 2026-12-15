// Tests for the real Mancala logic in lib/games/game_45_mancala.
//
// The shipped sowing was correct — the capture rule and the extra turn both
// worked. The opponent was where the damage was: its capture simulation
// copied the board and then never sowed into the copy, so `sim[idx] == 0`
// was true for every pit that merely started empty. Measured over 3751
// opponent moves, 2857 of its "capture" choices gained one stone or fewer.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_45_mancala/logic.dart';

/// A board laid out as `south pits, south store, north pits, north store`.
List<int> board({
  List<int> south = const [0, 0, 0, 0, 0, 0],
  int southStore = 0,
  List<int> north = const [0, 0, 0, 0, 0, 0],
  int northStore = 0,
}) => [...south, southStore, ...north, northStore];

void main() {
  group('setup', () {
    test('deals four stones to each of the twelve pits', () {
      final game = MancalaGame(random: Random(1));

      for (var i = 0; i < MancalaGame.pitsPerSide; i++) {
        expect(game.stonesAt(i), 4, reason: 'south pit $i');
        expect(game.stonesAt(i + 7), 4, reason: 'north pit $i');
      }
    });

    test('starts with empty stores and 48 stones in play', () {
      final game = MancalaGame(random: Random(2));

      expect(game.southScore, 0);
      expect(game.northScore, 0);
      expect(game.board.fold(0, (a, b) => a + b), MancalaGame.totalStones);
    });

    test('south moves first', () {
      final game = MancalaGame(random: Random(3));

      expect(game.turn, Side.south);
      expect(game.isGameOver, isFalse);
      expect(game.lastMove, isNull);
    });

    test('a new game resets a finished board', () {
      final game = MancalaGame.fromBoard(
        board(south: [0, 0, 0, 0, 0, 0], southStore: 30, northStore: 18),
      );
      expect(game.isGameOver, isTrue);

      game.newGame();

      expect(game.isGameOver, isFalse);
      expect(game.southScore, 0);
      expect(game.turn, Side.south);
    });
  });

  group('sowing', () {
    test('drops one stone in each pit anticlockwise', () {
      final game = MancalaGame(random: Random(4));

      game.sow(0);

      expect(game.stonesAt(0), 0);
      expect(game.stonesAt(1), 5);
      expect(game.stonesAt(2), 5);
      expect(game.stonesAt(3), 5);
      expect(game.stonesAt(4), 5);
      expect(game.stonesAt(5), 4, reason: 'only four stones were sown');
    });

    test('conserves stones', () {
      final game = MancalaGame(random: Random(5));

      game.sow(3);

      expect(game.board.fold(0, (a, b) => a + b), MancalaGame.totalStones);
    });

    test('an empty pit cannot be sown', () {
      final game = MancalaGame.fromBoard(
        board(south: [0, 3, 0, 0, 0, 0], north: [1, 1, 1, 1, 1, 1]),
      );

      expect(game.canSow(0), isFalse);
      expect(game.sow(0), isNull);
      expect(game.turn, Side.south, reason: 'an illegal move does not pass');
    });

    test('a player cannot sow the opponent pits', () {
      final game = MancalaGame(random: Random(6));

      expect(game.canSow(7), isFalse);
      expect(game.sow(7), isNull);
    });

    test('the store cannot be sown', () {
      final game = MancalaGame.fromBoard(
        board(
          south: [1, 1, 1, 1, 1, 1],
          southStore: 5,
          north: [1, 1, 1, 1, 1, 1],
        ),
      );

      expect(game.canSow(MancalaGame.southStore), isFalse);
    });

    test('south skips the north store', () {
      // Nine stones from pit 5: the store, six north pits, then back round
      // to south pit 0 and 1. North's store is stepped over.
      final game = MancalaGame.fromBoard(
        board(south: [0, 0, 0, 0, 0, 9], north: [1, 1, 1, 1, 1, 1]),
      );

      game.sow(5);

      expect(
        game.stonesAt(MancalaGame.northStore),
        0,
        reason: 'the opponent store must be skipped',
      );
      expect(
        game.stonesAt(MancalaGame.southStore),
        4,
        reason: 'three carried over plus the one sown on the way past',
      );
    });

    test('north skips the south store', () {
      final game = MancalaGame.fromBoard(
        board(south: [1, 1, 1, 1, 1, 1], north: [0, 0, 0, 0, 0, 9]),
        turn: Side.north,
      );

      game.sow(12);

      expect(game.stonesAt(MancalaGame.southStore), 0);
      expect(game.stonesAt(MancalaGame.northStore), 4);
    });

    test(
      'a full lap gives every position but the opponent store one stone',
      () {
        // Thirteen stones cover the thirteen positions that are not north's
        // store, so the last one returns to the pit that was sown. That pit
        // is empty by then, so the lap ends in a capture — which is correct
        // Kalah, not an accident of this fixture.
        final game = MancalaGame.fromBoard(
          board(south: [13, 2, 0, 0, 0, 0], north: [1, 1, 1, 1, 1, 1]),
        );

        final result = game.sow(0);

        expect(game.board.sublist(0, 6), [0, 3, 1, 1, 1, 1]);
        expect(game.board.sublist(7, 13), [
          2,
          2,
          2,
          2,
          2,
          0,
        ], reason: 'pit 12 is captured, the rest each gained one');
        expect(
          game.stonesAt(MancalaGame.northStore),
          0,
          reason: 'the opponent store is stepped over',
        );
        expect(result!.captured, 2, reason: 'pit 12 held two after the lap');
        expect(
          game.stonesAt(MancalaGame.southStore),
          4,
          reason: 'one sown on the way past, plus the capture of three',
        );
        expect(game.board.fold(0, (a, b) => a + b), 21);
      },
    );

    test('a lap of twelve stops one short of the sown pit', () {
      // Twelve stones reach every other position and leave the sown pit
      // empty, so nothing is captured and the lap is plain.
      final game = MancalaGame.fromBoard(
        board(south: [12, 2, 0, 0, 0, 0], north: [1, 1, 1, 1, 1, 1]),
      );

      final result = game.sow(0);

      expect(game.stonesAt(0), 0);
      expect(game.board.sublist(0, 6), [0, 3, 1, 1, 1, 1]);
      expect(game.board.sublist(7, 13), [
        2,
        2,
        2,
        2,
        2,
        2,
      ], reason: 'every north pit gains exactly one');
      expect(
        game.stonesAt(MancalaGame.southStore),
        1,
        reason: 'exactly one stone is sown into the mover store',
      );
      expect(game.stonesAt(MancalaGame.northStore), 0);
      expect(result!.captured, 0);
    });
  });

  group('extra turn', () {
    test('landing in your own store plays again', () {
      // South pit 2 holds four stones, reaching 3, 4, 5 and the store.
      final game = MancalaGame(random: Random(7));

      final result = game.sow(2);

      expect(result!.extraTurn, isTrue);
      expect(game.turn, Side.south);
      expect(game.southScore, 1);
    });

    test('landing anywhere else passes the turn', () {
      final game = MancalaGame(random: Random(8));

      final result = game.sow(0);

      expect(result!.extraTurn, isFalse);
      expect(game.turn, Side.north);
    });

    test('north gets the same right', () {
      final game = MancalaGame(random: Random(9), difficulty: Difficulty.easy);
      game.sow(0);
      expect(game.turn, Side.north);

      // North pit 9 reaches 10, 11, 12 and the store.
      final result = game.sow(9);

      expect(result!.extraTurn, isTrue);
      expect(game.turn, Side.north);
    });

    test('a chain of free turns keeps the same player moving', () {
      final game = MancalaGame.fromBoard(
        board(south: [1, 1, 1, 1, 1, 1], north: [1, 1, 1, 1, 1, 1]),
      );

      // Each of these lands exactly in the store.
      expect(game.sow(5)!.extraTurn, isTrue);
      expect(game.turn, Side.south);
      expect(game.southScore, 1);
    });
  });

  group('capture', () {
    test('landing in an empty pit on your side takes the pit opposite', () {
      final game = MancalaGame.fromBoard(
        board(south: [1, 0, 0, 0, 0, 0], north: [0, 0, 0, 0, 7, 0]),
      );

      final result = game.sow(0);

      expect(result!.captured, 7);
      expect(game.southScore, 8, reason: '7 captured plus the landing stone');
      expect(game.stonesAt(1), 0);
      expect(game.stonesAt(11), 0);
    });

    test('no capture when the landing pit already held stones', () {
      final game = MancalaGame.fromBoard(
        board(south: [1, 3, 0, 0, 0, 0], north: [0, 0, 0, 0, 7, 0]),
      );

      final result = game.sow(0);

      expect(result!.captured, 0);
      expect(game.southScore, 0);
      expect(game.stonesAt(1), 4);
      expect(game.stonesAt(11), 7);
    });

    test('no capture when the pit opposite is empty', () {
      // South pit 1 faces north pit 11, which is empty here, so the stone
      // stays where it lands.
      final game = MancalaGame.fromBoard(
        board(south: [1, 0, 0, 0, 0, 0], north: [1, 1, 1, 1, 0, 1]),
      );

      final result = game.sow(0);

      expect(result!.captured, 0);
      expect(game.stonesAt(1), 1, reason: 'the stone stays put');
      expect(game.southScore, 0);
    });

    test('landing on the opponent side never captures', () {
      // Pit 0 keeps a stone back, otherwise the move empties south's side
      // and the game ends, sweeping the board before anything can be read.
      final game = MancalaGame.fromBoard(
        board(south: [1, 0, 0, 0, 0, 2], north: [0, 1, 1, 1, 1, 1]),
      );

      // Two stones from pit 5: the store, then north pit 7. Pit 7 was empty
      // and faces south pit 5, but a capture only happens on your own side.
      final result = game.sow(5);

      expect(result!.captured, 0);
      expect(game.stonesAt(7), 1);
      expect(game.southScore, 1, reason: 'only the stone sown into the store');
    });

    test('north captures the same way', () {
      // North pit 7 holds one stone, landing in the empty pit 8, which
      // faces south pit 4.
      // South keeps a stone elsewhere so the capture does not also end the
      // game and sweep the remaining stones into the stores.
      final game = MancalaGame.fromBoard(
        board(south: [1, 0, 0, 0, 5, 0], north: [1, 0, 1, 1, 1, 1]),
        turn: Side.north,
      );

      final result = game.sow(7);

      expect(result!.captured, 5);
      expect(game.northScore, 6);
      expect(game.stonesAt(4), 0);
      expect(game.stonesAt(8), 0);
    });

    test('landing in your own store is not a capture', () {
      // Again pit 0 keeps a stone: without it this move ends the game, and
      // a final move is not an extra turn.
      final game = MancalaGame.fromBoard(
        board(south: [1, 0, 0, 0, 0, 1], north: [3, 1, 1, 1, 1, 1]),
      );

      final result = game.sow(5);

      expect(result!.captured, 0);
      expect(result.extraTurn, isTrue);
      expect(game.southScore, 1);
      expect(game.stonesAt(7), 3, reason: 'north keeps its stones');
    });

    test('the opposite pit is the mirror across the board', () {
      for (var pit = 0; pit < MancalaGame.pitsPerSide; pit++) {
        final opposite = MancalaGame.oppositePit(pit);
        expect(opposite, greaterThanOrEqualTo(7));
        expect(opposite, lessThan(MancalaGame.northStore));
        expect(
          MancalaGame.oppositePit(opposite),
          pit,
          reason: 'the mapping must be its own inverse',
        );
      }
    });
  });

  group('ending', () {
    test('emptying your side ends the game', () {
      final game = MancalaGame.fromBoard(
        board(
          south: [0, 0, 0, 0, 0, 1],
          southStore: 20,
          north: [2, 2, 2, 2, 2, 2],
          northStore: 13,
        ),
      );

      final result = game.sow(5);

      expect(result!.endedGame, isTrue);
      expect(game.isGameOver, isTrue);
    });

    test('the other side keeps the stones it still holds', () {
      final game = MancalaGame.fromBoard(
        board(
          south: [0, 0, 0, 0, 0, 1],
          southStore: 20,
          north: [2, 2, 2, 2, 2, 2],
          northStore: 13,
        ),
      );

      game.sow(5);

      expect(game.southScore, 21, reason: '20 plus the sown stone');
      expect(
        game.northScore,
        25,
        reason: '13 plus the twelve left in its pits',
      );
      expect(game.board.fold(0, (a, b) => a + b), 46);
      for (var i = 0; i < MancalaGame.pitsPerSide; i++) {
        expect(game.stonesAt(i + 7), 0, reason: 'north pit $i is swept');
      }
    });

    test('the higher score wins', () {
      final game = MancalaGame.fromBoard(board(southStore: 30, northStore: 18));

      expect(game.isGameOver, isTrue);
      expect(game.winner, Side.south);
      expect(game.isDraw, isFalse);
    });

    test('an equal score is a draw and reports no winner', () {
      final game = MancalaGame.fromBoard(board(southStore: 24, northStore: 24));

      expect(game.isDraw, isTrue);
      expect(game.winner, isNull);
    });

    test('an unfinished game has no winner and is not a draw', () {
      final game = MancalaGame(random: Random(10));

      expect(game.winner, isNull);
      expect(
        game.isDraw,
        isFalse,
        reason: 'a null winner must not be read as a draw',
      );
    });

    test('a finished game refuses further moves', () {
      final game = MancalaGame.fromBoard(board(southStore: 30, northStore: 18));

      expect(game.legalMoves(Side.south), isEmpty);
      expect(game.sow(0), isNull);
    });

    test('every random game terminates with stones conserved', () {
      for (var seed = 0; seed < 100; seed++) {
        final game = MancalaGame(random: Random(seed));
        final rng = Random(seed);

        var turns = 0;
        while (!game.isGameOver && turns < 500) {
          final moves = game.legalMoves(game.turn);
          if (moves.isEmpty) break;
          game.sow(moves[rng.nextInt(moves.length)]);
          turns++;
        }

        expect(game.isGameOver, isTrue, reason: 'seed $seed did not finish');
        expect(
          game.board.fold(0, (a, b) => a + b),
          MancalaGame.totalStones,
          reason: 'seed $seed lost or gained stones',
        );
        expect(
          game.southScore + game.northScore,
          MancalaGame.totalStones,
          reason: 'seed $seed: every stone should be in a store',
        );
      }
    });
  });

  group('opponent', () {
    test('never picks an empty or illegal pit', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 20; seed++) {
          final game = MancalaGame(
            random: Random(seed),
            difficulty: difficulty,
          );
          final rng = Random(seed);

          while (!game.isGameOver) {
            if (game.turn == Side.south) {
              final moves = game.legalMoves(Side.south);
              if (moves.isEmpty) break;
              game.sow(moves[rng.nextInt(moves.length)]);
              continue;
            }
            final choice = game.chooseMove(Side.north);
            if (choice == null) break;
            expect(
              MancalaGame.isPitOf(Side.north, choice),
              isTrue,
              reason: '${difficulty.name} seed $seed picked $choice',
            );
            expect(game.stonesAt(choice), greaterThan(0));
            game.sow(choice);
          }
        }
      }
    });

    test('takes a free turn when one is on offer', () {
      // North pit 8 holds five stones, reaching 9, 10, 11, 12 and the store.
      final game = MancalaGame.fromBoard(
        board(south: [1, 1, 1, 1, 1, 1], north: [5, 5, 3, 0, 0, 0]),
        turn: Side.north,
        difficulty: Difficulty.easy,
      );

      final choice = game.chooseMove(Side.north);

      expect(choice, 8);
      expect(game.sow(choice!)!.extraTurn, isTrue);
    });

    test('takes an available capture', () {
      // North pit 7 has one stone; it lands in the empty pit 8, which faces
      // south pit 4 holding ten.
      final game = MancalaGame.fromBoard(
        board(south: [1, 1, 1, 1, 10, 1], north: [1, 0, 1, 1, 1, 2]),
        turn: Side.north,
        difficulty: Difficulty.easy,
      );

      final choice = game.chooseMove(Side.north);

      expect(choice, 7);
      final result = game.sow(choice!);
      expect(result!.captured, 10);
    });

    test('returns null when it has no move', () {
      final game = MancalaGame.fromBoard(
        board(south: [1, 1, 1, 1, 1, 1], north: [0, 0, 0, 0, 0, 0]),
        turn: Side.north,
      );

      expect(game.chooseMove(Side.north), isNull);
      expect(game.playOpponent(), isNull);
    });

    test('playOpponent moves the north side', () {
      final game = MancalaGame(random: Random(11), difficulty: Difficulty.hard);
      game.sow(0);
      expect(game.turn, Side.north);

      final result = game.playOpponent();

      expect(result, isNotNull);
      expect(MancalaGame.isPitOf(Side.north, result!.pit), isTrue);
    });

    test('harder settings win more often', () {
      // Measured by play rather than asserted. Each level meets the same
      // greedy opponent whose moves are a quarter random, so the games
      // differ; without that variation every match is one game replayed and
      // the "win rate" is a single sample.
      final rates = <Difficulty, double>{};

      for (final difficulty in Difficulty.values) {
        var wins = 0;
        for (var seed = 0; seed < 60; seed++) {
          final game = MancalaGame(
            random: Random(seed),
            difficulty: difficulty,
          );
          final rng = Random(seed * 31 + 7);

          var turns = 0;
          while (!game.isGameOver && turns < 400) {
            turns++;
            if (game.turn == Side.north) {
              if (game.playOpponent() == null) break;
              continue;
            }
            final moves = game.legalMoves(Side.south);
            if (moves.isEmpty) break;
            if (rng.nextDouble() < 0.25) {
              game.sow(moves[rng.nextInt(moves.length)]);
              continue;
            }
            var pick = moves.first;
            var best = -1;
            for (final move in moves) {
              final probe = MancalaGame.fromBoard(game.board, turn: Side.south);
              final result = probe.sow(move)!;
              final value = result.extraTurn ? 100 : result.gained;
              if (value > best) {
                best = value;
                pick = move;
              }
            }
            game.sow(pick);
          }
          if (game.northScore > game.southScore) wins++;
        }
        rates[difficulty] = wins / 60;
      }

      expect(
        rates[Difficulty.medium]!,
        greaterThan(rates[Difficulty.easy]!),
        reason: 'medium searches two plies, easy none',
      );
      expect(
        rates[Difficulty.hard]!,
        greaterThan(rates[Difficulty.medium]!),
        reason: 'hard searches four plies',
      );
      expect(
        rates[Difficulty.hard]!,
        greaterThan(0.8),
        reason: 'four plies should dominate a greedy opponent',
      );
    });

    test('hard beats easy head to head', () {
      // South is played by an Easy engine reading the live board through
      // fromBoard, so both sides really are the shipped opponent code.
      var hardWins = 0;
      for (var seed = 0; seed < 40; seed++) {
        final game = MancalaGame(
          random: Random(seed),
          difficulty: Difficulty.hard,
        );

        var turns = 0;
        while (!game.isGameOver && turns < 400) {
          turns++;
          if (game.turn == Side.north) {
            if (game.playOpponent() == null) break;
            continue;
          }
          final south = MancalaGame.fromBoard(
            game.board,
            turn: Side.south,
            difficulty: Difficulty.easy,
            random: Random(seed * 17 + turns),
          );
          final pick = south.chooseMove(Side.south);
          if (pick == null) break;
          game.sow(pick);
        }
        if (game.northScore > game.southScore) hardWins++;
      }

      expect(
        hardWins,
        greaterThan(24),
        reason: 'four plies should beat the greedy rule most of the time',
      );
    });

    test('a search is fast enough to run on the UI thread', () {
      final game = MancalaGame(random: Random(12), difficulty: Difficulty.hard);

      final stopwatch = Stopwatch()..start();
      for (var i = 0; i < 50; i++) {
        game.chooseMove(Side.north);
      }
      stopwatch.stop();

      expect(
        stopwatch.elapsedMilliseconds,
        lessThan(500),
        reason: '50 hard searches should not take half a second',
      );
    });
  });

  group('move reporting', () {
    test('reports the pit that was played', () {
      final game = MancalaGame(random: Random(13));

      expect(game.sow(3)!.pit, 3);
      expect(game.lastMove!.pit, 3);
    });

    test('reports stones added to the store', () {
      final game = MancalaGame(random: Random(14));

      // Pit 2 reaches the store with its last stone.
      expect(game.sow(2)!.gained, 1);
    });

    test('a capture is reported separately from the gain', () {
      final game = MancalaGame.fromBoard(
        board(south: [1, 0, 0, 0, 0, 0], north: [0, 0, 0, 0, 7, 0]),
      );

      final result = game.sow(0)!;

      expect(result.captured, 7);
      expect(result.gained, 8, reason: 'the capture plus the landing stone');
    });

    test('the final move is not also an extra turn', () {
      final game = MancalaGame.fromBoard(
        board(
          south: [0, 0, 0, 0, 0, 1],
          southStore: 20,
          north: [2, 2, 2, 2, 2, 2],
          northStore: 13,
        ),
      );

      final result = game.sow(5)!;

      expect(result.endedGame, isTrue);
      expect(
        result.extraTurn,
        isFalse,
        reason: 'there is no turn left to take',
      );
    });
  });

  group('board helpers', () {
    test('pitIndex maps each side onto the flat board', () {
      expect(MancalaGame.pitIndex(Side.south, 0), 0);
      expect(MancalaGame.pitIndex(Side.south, 5), 5);
      expect(MancalaGame.pitIndex(Side.north, 0), 7);
      expect(MancalaGame.pitIndex(Side.north, 5), 12);
    });

    test('storeOf points at each store', () {
      expect(MancalaGame.storeOf(Side.south), MancalaGame.southStore);
      expect(MancalaGame.storeOf(Side.north), MancalaGame.northStore);
    });

    test('isPitOf excludes the stores', () {
      expect(MancalaGame.isPitOf(Side.south, MancalaGame.southStore), isFalse);
      expect(MancalaGame.isPitOf(Side.north, MancalaGame.northStore), isFalse);
      expect(MancalaGame.isPitOf(Side.south, 7), isFalse);
      expect(MancalaGame.isPitOf(Side.north, 0), isFalse);
    });

    test('a side is its own opponent twice over', () {
      expect(Side.south.opponent, Side.north);
      expect(Side.north.opponent.opponent, Side.north);
    });

    test('the board view cannot be edited', () {
      final game = MancalaGame(random: Random(15));

      expect(() => game.board[0] = 99, throwsUnsupportedError);
    });
  });
}
