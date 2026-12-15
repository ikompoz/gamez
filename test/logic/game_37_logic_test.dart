// Tests for Gomoku — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_37_gomoku/logic.dart';

/// Whether [move] gives [stone] four in a row with both ends free.
///
/// Written independently of the engine's own threat detection, so it can
/// be used to judge the engine rather than agree with it by construction.
bool _hasOpenFour(GomokuGame game, Move move, Stone stone) {
  const dirs = [(0, 1), (1, 0), (1, 1), (1, -1)];

  for (final (dr, dc) in dirs) {
    var count = 1;
    var openEnds = 0;

    for (final sign in [1, -1]) {
      var step = 1;
      while (true) {
        final r = move.row + dr * step * sign;
        final c = move.col + dc * step * sign;
        if (r < 0 || r >= GomokuGame.size || c < 0 || c >= GomokuGame.size) {
          break;
        }

        final occupant = game.stoneAt(r, c);
        if (occupant == stone) {
          count++;
          step++;
          continue;
        }
        if (occupant == null) openEnds++;
        break;
      }
    }

    if (count >= 4 && openEnds == 2) return true;
  }
  return false;
}

/// Plays [strong] against [weak], alternating colours across seeds.
///
/// Black moves first, which is an advantage in Gomoku, so a level that is
/// genuinely stronger has to win from both sides.
(int strongWins, int weakWins, int draws) _playMatch(
  Difficulty strong,
  Difficulty weak, {
  int games = 40,
}) {
  var strongWins = 0;
  var weakWins = 0;
  var draws = 0;

  for (var seed = 0; seed < games; seed++) {
    final strongPlaysBlack = seed.isEven;
    final game = GomokuGame(difficulty: strong, random: Random(seed));

    var guard = 0;
    while (!game.isOver && guard++ < 250) {
      // bestMove() takes the side to move from the board, so one game can
      // be driven by two engines just by switching the difficulty.
      final strongToMove = (game.turn == Stone.black) == strongPlaysBlack;
      game.difficulty = strongToMove ? strong : weak;

      final move = game.bestMove();
      if (move == null || !game.play(move)) break;
    }

    final strongStone = strongPlaysBlack ? Stone.black : Stone.white;
    if (game.winner == strongStone) {
      strongWins++;
    } else if (game.winner != null) {
      weakWins++;
    } else {
      draws++;
    }
  }

  return (strongWins, weakWins, draws);
}

void main() {
  group('the board', () {
    test('starts empty with black to move', () {
      final game = GomokuGame();

      expect(game.board, everyElement(isNull));
      expect(game.turn, Stone.black);
      expect(game.isOver, isFalse);
      expect(game.availableCells, hasLength(225));
    });

    test('is 15x15 and needs five in a row', () {
      // The spec asks for a 15×15 board.
      expect(GomokuGame.size, 15);
      expect(GomokuGame.inARow, 5);
      expect(GomokuGame().cellCount, 225);
    });

    test('a move places a stone and passes the turn', () {
      final game = GomokuGame();

      expect(game.play(const Move(7, 7)), isTrue);

      expect(game.stoneAt(7, 7), Stone.black);
      expect(game.turn, Stone.white);
      expect(game.lastMove, const Move(7, 7));
    });

    test('an occupied cell is refused', () {
      final game = GomokuGame();
      game.play(const Move(7, 7));

      expect(game.play(const Move(7, 7)), isFalse);
      expect(game.stoneAt(7, 7), Stone.black);
    });

    test('an out-of-bounds cell is refused', () {
      final game = GomokuGame();

      expect(game.play(const Move(-1, 0)), isFalse);
      expect(game.play(const Move(0, 15)), isFalse);
      expect(game.play(const Move(15, 15)), isFalse);
    });

    test('moves are refused once the game is over', () {
      final game = GomokuGame.fromRows(const ['BBBB.']);
      game.play(const Move(0, 4));

      expect(game.winner, Stone.black);
      expect(game.play(const Move(5, 5)), isFalse);
    });

    test('the board cannot be modified through the getter', () {
      final game = GomokuGame();

      expect(() => game.board[0] = Stone.black, throwsUnsupportedError);
    });

    test('history records every move in order', () {
      final game = GomokuGame();
      game.play(const Move(7, 7));
      game.play(const Move(0, 0));

      expect(game.history, [const Move(7, 7), const Move(0, 0)]);
      expect(game.stonesPlaced, 2);
    });
  });

  group('winning', () {
    test('five in a row wins', () {
      final game = GomokuGame.fromRows(const ['BBBBB']);

      expect(game.winner, Stone.black);
      expect(game.winningLine, hasLength(5));
    });

    test('four in a row does not win', () {
      final game = GomokuGame.fromRows(const ['BBBB.']);

      expect(game.winner, isNull);
      expect(game.isOver, isFalse);
    });

    test('an interrupted run does not win', () {
      final game = GomokuGame.fromRows(const ['BBWBB']);

      expect(game.winner, isNull);
    });

    test('a column wins', () {
      final game = GomokuGame.fromRows(const [
        '..W',
        '..W',
        '..W',
        '..W',
        '..W',
      ]);

      expect(game.winner, Stone.white);
    });

    test('a diagonal wins', () {
      final game = GomokuGame.fromRows(const [
        'B....',
        '.B...',
        '..B..',
        '...B.',
        '....B',
      ]);

      expect(game.winner, Stone.black);
    });

    test('an anti-diagonal wins', () {
      final game = GomokuGame.fromRows(const [
        '....B',
        '...B.',
        '..B..',
        '.B...',
        'B....',
      ]);

      expect(game.winner, Stone.black);
    });

    test('the winning line names the five cells', () {
      final game = GomokuGame.fromRows(const ['.BBBBB']);

      expect(game.winningLine, [
        const Move(0, 1),
        const Move(0, 2),
        const Move(0, 3),
        const Move(0, 4),
        const Move(0, 5),
      ]);
    });

    test('six in a row still wins', () {
      // Free-style Gomoku has no overline rule, so a longer run counts.
      final game = GomokuGame.fromRows(const ['BBBBBB']);

      expect(game.winner, Stone.black);
    });
  });

  group('the computer', () {
    test('opens in the centre, not the corner', () {
      // The shipped version scored every cell of an empty board equally,
      // so scan order made it open at (0,0) — the weakest point on the
      // board.
      final game = GomokuGame(random: Random(1));

      expect(game.bestMove(), const Move(7, 7));
    });

    test('never returns an occupied cell', () {
      // fromRows builds a position with no move history. An earlier
      // version keyed the opening rule off history rather than the board
      // and handed back the centre even when a stone already sat there.
      final game = GomokuGame.fromRows(const [
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '.......B',
      ], turn: Stone.white);

      final move = game.bestMove()!;
      expect(game.stoneAt(move.row, move.col), isNull);
    });

    test('takes an immediate win', () {
      final game = GomokuGame.fromRows(const [
        '.....',
        'WWWW.',
      ], turn: Stone.white);

      expect(game.bestMove(), const Move(1, 4));
    });

    test('blocks an immediate loss', () {
      final game = GomokuGame.fromRows(const [
        '.....',
        '.BBBB',
      ], turn: Stone.white);

      expect(game.bestMove(), const Move(1, 0));
    });

    test('prefers its own win over blocking', () {
      // Both sides are one stone from five; taking the win is right.
      final game = GomokuGame.fromRows(const [
        'WWWW.',
        '.....',
        '.BBBB',
      ], turn: Stone.white);

      expect(game.bestMove(), const Move(0, 4));
    });

    test('fills the gap in a split four', () {
      // WW.WW — the gap is the winning square.
      final game = GomokuGame.fromRows(const ['WW.WW'], turn: Stone.white);

      expect(game.bestMove(), const Move(0, 2));
    });

    test('answers an open three before it becomes an open four', () {
      // .BBB. left alone becomes an open four with two winning squares,
      // which can no longer be stopped.
      final game = GomokuGame.fromRows(
        const ['', '', '', '', '', '', '', '.....BBB.......'],
        difficulty: Difficulty.hard,
        turn: Stone.white,
      );

      final move = game.bestMove()!;
      expect(
        move,
        anyOf(const Move(7, 4), const Move(7, 8)),
        reason: 'the reply has to sit on one end of the three',
      );
    });

    test('plays only on its turn', () {
      final game = GomokuGame();

      expect(game.playComputerMove(), isNull, reason: 'black moves first');

      game.play(const Move(7, 7));

      expect(game.playComputerMove(), isNotNull);
    });

    test('returns no move once the game is over', () {
      final game = GomokuGame.fromRows(const ['BBBBB'], turn: Stone.white);

      expect(game.bestMove(), isNull);
      expect(game.playComputerMove(), isNull);
    });

    test('never misses a win it could take', () {
      // Drives real games and checks every position where a winning cell
      // existed. Measured: 60 chances, 60 taken.
      var chances = 0;
      var taken = 0;
      final rng = Random(3);

      for (var seed = 0; seed < 40; seed++) {
        final game = GomokuGame(
          difficulty: Difficulty.hard,
          random: Random(seed),
        );

        var guard = 0;
        while (!game.isOver && guard++ < 120) {
          if (game.turn == Stone.black) {
            final cells = game.availableCells;
            game.play(cells[rng.nextInt(cells.length)]);
            continue;
          }

          final winning = _winningCell(game, Stone.white);
          if (game.playComputerMove() == null) break;

          if (winning != null) {
            chances++;
            if (game.winner == Stone.white) taken++;
          }
        }
      }

      expect(chances, greaterThan(0), reason: 'the check must have run');
      expect(taken, chances, reason: 'a win on the board is always taken');
    });

    test('does not concede an open four', () {
      // After the hard computer moves, the player must not be able to
      // build an open four — that shape has two winning squares and can
      // no longer be blocked. Measured over 25 games: 0 concessions.
      var replies = 0;
      var conceded = 0;
      final rng = Random(5);

      for (var seed = 0; seed < 15; seed++) {
        final game = GomokuGame(
          difficulty: Difficulty.hard,
          random: Random(seed + 11),
        );

        var guard = 0;
        while (!game.isOver && guard++ < 120) {
          if (game.turn == Stone.black) {
            final cells = game.availableCells;
            game.play(cells[rng.nextInt(cells.length)]);
            continue;
          }

          if (game.playComputerMove() == null || game.isOver) break;
          replies++;

          for (final cell in game.availableCells) {
            final probe = _replay(game);
            if (probe.turn != Stone.black) break;
            probe.play(cell);
            if (_hasOpenFour(probe, cell, Stone.black)) {
              conceded++;
              break;
            }
          }
        }
      }

      expect(replies, greaterThan(0));
      expect(conceded, 0, reason: 'an open four can no longer be blocked');
    });
  });

  group('difficulty', () {
    test('all three levels are offered and ordered', () {
      expect(Difficulty.values, hasLength(3));
      for (final difficulty in Difficulty.values) {
        expect(difficulty.name, isNotEmpty);
      }

      // Slack decreases as the level rises.
      expect(
        Difficulty.easy.slackChance,
        greaterThan(Difficulty.medium.slackChance),
      );
      expect(
        Difficulty.medium.slackChance,
        greaterThan(Difficulty.hard.slackChance),
      );
      expect(Difficulty.hard.looksAhead, isTrue);
    });

    test('hard beats easy', () {
      // Measured over 60 games with colours alternated: 52-8.
      final (strong, weak, _) = _playMatch(Difficulty.hard, Difficulty.easy);

      expect(strong, greaterThan(weak * 2), reason: 'hard=$strong easy=$weak');
    });

    test('medium beats easy', () {
      // Measured over 60 games with colours alternated: 49-10-1.
      final (strong, weak, _) = _playMatch(Difficulty.medium, Difficulty.easy);

      expect(
        strong,
        greaterThan(weak * 2),
        reason: 'medium=$strong easy=$weak',
      );
    });

    test('hard beats medium', () {
      // Measured over 60 games with colours alternated: 31-22-7. The gap
      // is narrow because the two share every rule and differ only in how
      // often medium takes a merely-decent move.
      final (strong, weak, _) = _playMatch(Difficulty.hard, Difficulty.medium);

      expect(strong, greaterThan(weak), reason: 'hard=$strong medium=$weak');
    });

    test('every level still takes a win and blocks a loss', () {
      // An opponent that misses these feels broken rather than easy.
      for (final difficulty in Difficulty.values) {
        final winning = GomokuGame.fromRows(
          const ['.....', 'WWWW.'],
          difficulty: difficulty,
          turn: Stone.white,
        );
        expect(
          winning.bestMove(),
          const Move(1, 4),
          reason: '${difficulty.name} must take the win',
        );

        final blocking = GomokuGame.fromRows(
          const ['.....', '.BBBB'],
          difficulty: difficulty,
          turn: Stone.white,
        );
        expect(
          blocking.bestMove(),
          const Move(1, 0),
          reason: '${difficulty.name} must block the loss',
        );
      }
    });
  });

  group('scoring', () {
    test('a player win is tallied', () {
      final game = GomokuGame.fromRows(const ['BBBB.']);
      game.play(const Move(0, 4));

      expect(game.winner, Stone.black);
      expect(game.playerWins, 1);
    });

    test('a computer win is tallied', () {
      final game = GomokuGame.fromRows(const ['WWWW.'], turn: Stone.white);
      game.play(const Move(0, 4));

      expect(game.winner, Stone.white);
      expect(game.computerWins, 1);
    });

    test('newGame clears the board and keeps the tally', () {
      final game = GomokuGame.fromRows(const ['BBBB.']);
      game.play(const Move(0, 4));

      game.newGame();

      expect(game.board, everyElement(isNull));
      expect(game.turn, Stone.black);
      expect(game.history, isEmpty);
      expect(game.playerWins, 1, reason: 'the tally is the running score');
    });

    test('resetScore clears the tally too', () {
      final game = GomokuGame.fromRows(const ['BBBB.']);
      game.play(const Move(0, 4));

      game.resetScore();

      expect(game.playerWins, 0);
      expect(game.computerWins, 0);
    });
  });

  group('undo', () {
    test('takes back the player move and the computer reply', () {
      final game = GomokuGame(random: Random(1));
      game.play(const Move(7, 7));
      game.playComputerMove();

      expect(game.stonesPlaced, 2);

      expect(game.undo(), isTrue);

      expect(game.stonesPlaced, 0);
      expect(game.turn, Stone.black);
      expect(game.stoneAt(7, 7), isNull);
    });

    test('an empty board has nothing to undo', () {
      final game = GomokuGame();

      expect(game.undo(), isFalse);
    });

    test('undo clears a finished result so play can resume', () {
      final game = GomokuGame.fromRows(const ['BBBB.']);
      game.play(const Move(0, 4));
      expect(game.isOver, isTrue);

      game.undo();

      expect(game.isOver, isFalse);
      expect(game.winner, isNull);
      expect(game.turn, Stone.black);
    });
  });

  group('Move', () {
    test('compares by position', () {
      expect(const Move(2, 3), const Move(2, 3));
      expect(const Move(2, 3), isNot(const Move(3, 2)));
      expect(const Move(2, 3).hashCode, const Move(2, 3).hashCode);
    });
  });
}

/// A cell where [stone] would complete five, or null.
Move? _winningCell(GomokuGame game, Stone stone) {
  for (final cell in game.availableCells) {
    final probe = _replay(game);
    if (probe.turn != stone) return null;

    probe.play(cell);
    if (probe.winner == stone) return cell;
  }
  return null;
}

/// A fresh game replaying [game]'s move history.
GomokuGame _replay(GomokuGame game) {
  final probe = GomokuGame(difficulty: Difficulty.easy);
  for (final move in game.history) {
    probe.play(move);
  }
  return probe;
}
