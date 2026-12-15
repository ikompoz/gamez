// Tests for the real Spider Solitaire logic in lib/games/game_44_spider_solitaire.
//
// The shipped version had no tableau rule at all: _tryMove checked only that
// the source and destination differed. Measured across all 169 rank pairs it
// accepted every one, where 12 are legal — a King could be dropped onto an
// Ace. Most of what follows exists to pin that rule down.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_44_spider_solitaire/logic.dart';

/// Face-up cards from a list of ranks, bottom of the column first.
List<SpiderCard> up(List<int> ranks) => [
  for (final r in ranks) SpiderCard(r, faceUp: true),
];

/// Face-down cards.
List<SpiderCard> down(List<int> ranks) => [
  for (final r in ranks) SpiderCard(r, faceUp: false),
];

/// A complete King-to-Ace run.
List<SpiderCard> fullRun() => up([for (var r = 12; r >= 0; r--) r]);

void main() {
  group('deal', () {
    test('puts 54 cards on the tableau', () {
      final game = SpiderGame(random: Random(1));

      var total = 0;
      for (var i = 0; i < SpiderGame.columnCount; i++) {
        total += game.column(i).length;
      }

      expect(total, 54);
    });

    test('gives the first four columns six cards and the rest five', () {
      final game = SpiderGame(random: Random(2));

      for (var i = 0; i < 4; i++) {
        expect(game.column(i).length, 6, reason: 'column $i');
      }
      for (var i = 4; i < SpiderGame.columnCount; i++) {
        expect(game.column(i).length, 5, reason: 'column $i');
      }
    });

    test('turns exactly one card face up per column', () {
      final game = SpiderGame(random: Random(3));

      for (var i = 0; i < SpiderGame.columnCount; i++) {
        final faceUp = game.column(i).where((c) => c.faceUp).length;
        expect(faceUp, 1, reason: 'column $i');
        expect(game.column(i).last.faceUp, isTrue, reason: 'column $i');
      }
    });

    test('holds back fifty cards as five deals of ten', () {
      final game = SpiderGame(random: Random(4));

      expect(game.stockDealsLeft, 5);
    });

    test('uses eight copies of every rank', () {
      final game = SpiderGame(random: Random(5));
      final tally = <int, int>{};

      for (var i = 0; i < SpiderGame.columnCount; i++) {
        for (final card in game.column(i)) {
          tally[card.rank] = (tally[card.rank] ?? 0) + 1;
        }
      }
      while (game.deal()) {}
      tally.clear();
      for (var i = 0; i < SpiderGame.columnCount; i++) {
        for (final card in game.column(i)) {
          tally[card.rank] = (tally[card.rank] ?? 0) + 1;
        }
      }

      // Every card is on the tableau once the stock is exhausted, unless a
      // deal happened to complete a run.
      final removed = game.completedRuns * SpiderGame.runLength;
      expect(tally.values.fold(0, (a, b) => a + b) + removed, 104);
      if (removed == 0) {
        for (var rank = 0; rank < kRankCount; rank++) {
          expect(tally[rank], 8, reason: 'rank $rank');
        }
      }
    });

    test('starts with no runs, no moves and nothing selected', () {
      final game = SpiderGame(random: Random(6));

      expect(game.completedRuns, 0);
      expect(game.moves, 0);
      expect(game.selectedColumn, isNull);
      expect(game.isWon, isFalse);
      expect(game.canUndo, isFalse);
    });

    test('a new game reshuffles', () {
      final game = SpiderGame(random: Random(7));
      final before = [
        for (var i = 0; i < SpiderGame.columnCount; i++)
          game.column(i).last.rank,
      ];

      game.newGame();
      final after = [
        for (var i = 0; i < SpiderGame.columnCount; i++)
          game.column(i).last.rank,
      ];

      expect(after, isNot(equals(before)));
    });
  });

  group('placement rule', () {
    test('a card lands on the rank directly above it', () {
      // Ranks are indices: 0 is the Ace, so up([6]) is a seven and the card
      // that lands on it is rank 5, a six.
      final game = SpiderGame.fromColumns([
        up([5]),
        up([6]),
      ]);

      expect(game.canPlaceRank(5, 1), isTrue);
      expect(game.canPlaceRank(4, 1), isFalse, reason: 'a five is two below');
    });

    test('a King may not land on an Ace', () {
      // The shipped version allowed exactly this.
      final game = SpiderGame.fromColumns([
        up([12]),
        up([0]),
      ]);

      expect(game.moveRun(0, 1), isFalse);
      expect(game.column(1).length, 1);
    });

    test('judges all 169 rank pairs correctly', () {
      // The shipped code accepted all 169. Only the 12 pairs where the
      // target is one rank higher are legal.
      var wrong = 0;
      for (var moving = 0; moving < kRankCount; moving++) {
        for (var target = 0; target < kRankCount; target++) {
          final game = SpiderGame.fromColumns([
            up([moving]),
            up([target]),
          ]);
          if (game.moveRun(0, 1) != (target == moving + 1)) wrong++;
        }
      }

      expect(wrong, 0);
    });

    test('equal ranks do not stack', () {
      final game = SpiderGame.fromColumns([
        up([5]),
        up([5]),
      ]);

      expect(game.moveRun(0, 1), isFalse);
    });

    test('any card may start an empty column', () {
      final game = SpiderGame.fromColumns([
        up([9, 5]),
        [],
      ]);

      expect(game.canPlaceRank(0, 1), isTrue);
      expect(game.canPlaceRank(12, 1), isTrue);
    });

    test('nothing lands on a face-down card', () {
      final game = SpiderGame.fromColumns([
        up([4]),
        down([5]),
      ]);

      expect(game.canPlaceRank(4, 1), isFalse);
    });

    test('an out-of-range column is refused', () {
      final game = SpiderGame.fromColumns([
        up([4]),
      ]);

      expect(game.canPlaceRank(3, -1), isFalse);
      expect(game.canPlaceRank(3, 99), isFalse);
    });
  });

  group('picking up a run', () {
    test('a descending face-up run is movable', () {
      final game = SpiderGame.fromColumns([
        up([7, 6, 5]),
      ]);

      expect(game.canPickUp(0, 0), isTrue);
      expect(game.runLengthAt(0, 0), 3);
    });

    test('a run with a gap is not movable from below the gap', () {
      final game = SpiderGame.fromColumns([
        up([7, 5, 4]),
      ]);

      expect(game.canPickUp(0, 0), isFalse);
      expect(game.canPickUp(0, 1), isTrue);
    });

    test('a face-down card cannot be picked up', () {
      final game = SpiderGame.fromColumns([
        [SpiderCard(7), SpiderCard(6, faceUp: true)],
      ]);

      expect(game.canPickUp(0, 0), isFalse);
      expect(game.canPickUp(0, 1), isTrue);
    });

    test('a run with cards on top of it is pinned', () {
      // 6-5 is a run but the 9 sits above it, so it cannot leave.
      final game = SpiderGame.fromColumns([
        up([6, 5, 9]),
      ]);

      expect(game.canPickUp(0, 0), isFalse);
      expect(game.canPickUp(0, 2), isTrue);
    });

    test('an ascending pair is not a run', () {
      final game = SpiderGame.fromColumns([
        up([5, 6]),
      ]);

      expect(game.canPickUp(0, 0), isFalse);
    });

    test('out-of-range indices are refused', () {
      final game = SpiderGame.fromColumns([
        up([5]),
      ]);

      expect(game.canPickUp(0, -1), isFalse);
      expect(game.canPickUp(0, 5), isFalse);
      expect(game.canPickUp(-1, 0), isFalse);
      expect(game.runLengthAt(0, 9), 0);
    });

    test('an empty column offers nothing to pick up', () {
      final game = SpiderGame.fromColumns([[]]);

      expect(game.selectLongestRun(0), isFalse);
    });
  });

  group('selection', () {
    test('selectLongestRun takes the whole run, not just the top card', () {
      final game = SpiderGame.fromColumns([
        up([9, 7, 6, 5]),
      ]);

      expect(game.selectLongestRun(0), isTrue);
      expect(game.selectedIndex, 1);
      expect(game.selectedCount, 3);
    });

    test('tapping the held run puts it down', () {
      final game = SpiderGame.fromColumns([
        up([7, 6]),
      ]);

      game.select(0, 0);
      expect(game.selectedColumn, 0);

      game.select(0, 0);
      expect(game.selectedColumn, isNull);
      expect(game.selectedCount, 0);
    });

    test('selecting an unmovable card changes nothing', () {
      final game = SpiderGame.fromColumns([
        up([7, 5]),
      ]);

      expect(game.select(0, 0), isFalse);
      expect(game.selectedColumn, isNull);
    });

    test('canDropOn refuses the column the run came from', () {
      final game = SpiderGame.fromColumns([
        up([7, 6]),
      ]);

      game.selectLongestRun(0);
      expect(game.canDropOn(0), isFalse);
    });

    test('selectLongestRunAt takes the tapped card when it is movable', () {
      final game = SpiderGame.fromColumns([
        up([9, 7, 6, 5]),
      ]);

      expect(game.selectLongestRunAt(0, 2), isTrue);
      expect(game.selectedIndex, 2, reason: 'the tapped card, not the run');
      expect(game.selectedCount, 2);
    });

    test('selectLongestRunAt falls back when the tapped card is buried', () {
      // Cards overlap on screen, so a tap often lands on a card that cannot
      // move on its own. Taking the run below it is what the tap looked like.
      final game = SpiderGame.fromColumns([
        up([9, 7, 6, 5]),
      ]);

      expect(game.selectLongestRunAt(0, 0), isTrue);
      expect(game.selectedIndex, 1, reason: 'the 8 cannot move, the 7-6-5 can');
      expect(game.selectedCount, 3);
    });

    test('canDropOn is false with nothing held', () {
      final game = SpiderGame.fromColumns([
        up([7]),
        up([8]),
      ]);

      expect(game.canDropOn(1), isFalse);
    });
  });

  group('moving', () {
    test('a run moves as a unit', () {
      final game = SpiderGame.fromColumns([
        up([7, 6, 5]),
        up([8]),
      ]);

      expect(game.moveRun(0, 1), isTrue);
      expect(game.column(0), isEmpty);
      expect(game.column(1).map((c) => c.rank), [
        8,
        7,
        6,
        5,
      ], reason: 'the 8 stays put and the run lands on it');
    });

    test('a move counts once however many cards it carries', () {
      final game = SpiderGame.fromColumns([
        up([7, 6, 5]),
        up([8]),
      ]);

      game.moveRun(0, 1);

      expect(game.moves, 1);
    });

    test('an illegal move leaves the board and counter alone', () {
      final game = SpiderGame.fromColumns([
        up([7, 6, 5]),
        up([0]),
      ]);

      expect(game.moveRun(0, 1), isFalse);
      expect(game.column(0).length, 3);
      expect(game.column(1).length, 1);
      expect(game.moves, 0);
    });

    test('moving off a column exposes the card beneath', () {
      final game = SpiderGame.fromColumns([
        [SpiderCard(9), SpiderCard(4, faceUp: true)],
        up([5]),
      ]);

      expect(game.hiddenCards, 1);
      expect(game.moveRun(0, 1), isTrue);
      expect(game.hiddenCards, 0);
      expect(game.column(0).last.faceUp, isTrue);
    });

    test('emptying a column exposes nothing', () {
      final game = SpiderGame.fromColumns([
        up([4]),
        up([5]),
      ]);

      expect(game.moveRun(0, 1), isTrue);
      expect(game.column(0), isEmpty);
    });

    test('a run moves onto an empty column', () {
      final game = SpiderGame.fromColumns([
        up([9, 7, 6]),
        [],
      ]);

      expect(game.moveRun(0, 1), isTrue);
      expect(game.column(1).map((c) => c.rank), [7, 6]);
      expect(game.column(0).map((c) => c.rank), [9]);
    });

    test('moveRun leaves the selection alone when it fails', () {
      final game = SpiderGame.fromColumns([
        up([7]),
        up([0]),
        up([8]),
      ]);

      game.selectLongestRun(2);
      expect(game.moveRun(0, 1), isFalse);
      expect(game.selectedColumn, 2, reason: 'the held run should survive');
    });
  });

  group('completing a run', () {
    test('a King-to-Ace run leaves the board', () {
      final game = SpiderGame.fromColumns([
        up([12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1]),
        up([0]),
      ]);

      expect(game.moveRun(1, 0), isTrue);
      expect(game.column(0), isEmpty);
      expect(game.completedRuns, 1);
    });

    test('twelve cards is not a run', () {
      final game = SpiderGame.fromColumns([
        up([12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2]),
        up([1]),
      ]);

      game.moveRun(1, 0);

      expect(game.completedRuns, 0);
      expect(game.column(0).length, 12);
    });

    test('an ascending run of thirteen is not collected', () {
      final game = SpiderGame.fromColumns([
        up([for (var r = 0; r < 12; r++) r]),
        up([12]),
      ]);

      // 11 then 12 is ascending, so this is not even a legal move.
      expect(game.moveRun(1, 0), isFalse);
      expect(game.completedRuns, 0);
    });

    test('a run sitting on other cards still leaves', () {
      final game = SpiderGame.fromColumns([
        [
          SpiderCard(3),
          ...up([12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1]),
        ],
        up([0]),
      ]);

      expect(game.moveRun(1, 0), isTrue);
      expect(game.completedRuns, 1);
      expect(game.column(0).length, 1);
      expect(
        game.column(0).last.faceUp,
        isTrue,
        reason: 'the card underneath is exposed',
      );
    });

    test('eight runs wins', () {
      final game = SpiderGame.fromColumns([
        up([12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1]),
        up([0]),
      ], completedRuns: 7);

      expect(game.isWon, isFalse);
      game.moveRun(1, 0);
      expect(game.completedRuns, 8);
      expect(game.isWon, isTrue);
    });

    test('a run completed by a stock deal is collected', () {
      // The shipped version checked for completion only inside a move, so a
      // deal that finished the last run left the game silently unfinished.
      final game = SpiderGame.fromColumns(
        [
          up([12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1]),
          for (var i = 1; i < 10; i++) up([5]),
        ],
        stock: [
          [SpiderCard(0), for (var i = 1; i < 10; i++) SpiderCard(9)],
        ],
        completedRuns: 7,
      );

      expect(game.deal(), isTrue);
      expect(game.completedRuns, 8);
      expect(game.isWon, isTrue);
    });
  });

  group('stock', () {
    test('a deal adds one card to every column', () {
      final game = SpiderGame(random: Random(8));
      final before = [
        for (var i = 0; i < SpiderGame.columnCount; i++) game.column(i).length,
      ];

      expect(game.deal(), isTrue);

      for (var i = 0; i < SpiderGame.columnCount; i++) {
        expect(game.column(i).length, before[i] + 1, reason: 'column $i');
        expect(game.column(i).last.faceUp, isTrue, reason: 'column $i');
      }
    });

    test('five deals empty the stock', () {
      final game = SpiderGame(random: Random(9));

      var deals = 0;
      while (game.deal()) {
        deals++;
      }

      expect(deals, 5);
      expect(game.stockDealsLeft, 0);
      expect(game.canDeal, isFalse);
    });

    test('dealing is refused while a column is empty', () {
      // Standard Spider. The shipped version dealt regardless, spending the
      // most valuable thing on the board for nothing.
      final game = SpiderGame.fromColumns(
        [
          up([5]),
          [],
          for (var i = 2; i < 10; i++) up([7]),
        ],
        stock: [up(List.filled(10, 6))],
      );

      expect(game.canDeal, isFalse);
      expect(game.isBlockedByEmptyColumn, isTrue);
      expect(game.deal(), isFalse);
      expect(game.stockDealsLeft, 1);
    });

    test('filling the empty column re-enables the deal', () {
      // Column 0 keeps a card back, otherwise the move that fills the gap
      // just opens another one and the deal stays blocked.
      final game = SpiderGame.fromColumns(
        [
          up([9, 7, 6]),
          [],
          for (var i = 2; i < 10; i++) up([7]),
        ],
        stock: [up(List.filled(10, 3))],
      );

      expect(game.canDeal, isFalse);
      expect(game.moveRun(0, 1), isTrue);
      expect(game.column(1).map((c) => c.rank), [7, 6]);
      expect(game.canDeal, isTrue);
    });

    test('a deal does not count as a move', () {
      final game = SpiderGame(random: Random(10));

      game.deal();

      expect(game.moves, 0);
    });

    test('a deal clears the selection', () {
      final game = SpiderGame(random: Random(11));

      game.selectLongestRun(0);
      expect(game.selectedColumn, isNotNull);

      game.deal();

      expect(game.selectedColumn, isNull);
    });

    test('isBlockedByEmptyColumn is false once the stock runs out', () {
      final game = SpiderGame.fromColumns([
        up([5]),
        [],
      ]);

      expect(game.isBlockedByEmptyColumn, isFalse);
    });
  });

  group('undo', () {
    test('puts a moved run back', () {
      final game = SpiderGame.fromColumns([
        up([7, 6, 5]),
        up([8]),
      ]);

      game.moveRun(0, 1);
      expect(game.undo(), isTrue);

      expect(game.column(0).map((c) => c.rank), [7, 6, 5]);
      expect(game.column(1).map((c) => c.rank), [8]);
      expect(game.moves, 0);
    });

    test('re-hides a card the move exposed', () {
      final game = SpiderGame.fromColumns([
        [SpiderCard(9), SpiderCard(4, faceUp: true)],
        up([5]),
      ]);

      game.moveRun(0, 1);
      expect(game.hiddenCards, 0);

      game.undo();

      expect(game.hiddenCards, 1, reason: 'the 10 must go back face down');
    });

    test('rebuilds a run that was collected', () {
      final game = SpiderGame.fromColumns([
        up([12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1]),
        up([0]),
      ]);

      game.moveRun(1, 0);
      expect(game.completedRuns, 1);
      expect(game.column(0), isEmpty);

      expect(game.undo(), isTrue);

      expect(game.completedRuns, 0);
      expect(game.column(0).map((c) => c.rank), [
        12,
        11,
        10,
        9,
        8,
        7,
        6,
        5,
        4,
        3,
        2,
        1,
      ]);
      expect(game.column(1).map((c) => c.rank), [0]);
    });

    test('does nothing on a fresh board', () {
      final game = SpiderGame(random: Random(12));

      expect(game.canUndo, isFalse);
      expect(game.undo(), isFalse);
      expect(game.moves, 0);
    });

    test('unwinds several moves in order', () {
      final game = SpiderGame.fromColumns([
        up([5]),
        up([6]),
        up([7]),
      ]);

      game.moveRun(0, 1);
      game.moveRun(1, 2);
      expect(game.moves, 2);

      game.undo();
      expect(game.column(1).map((c) => c.rank), [6, 5]);
      game.undo();
      expect(game.column(0).map((c) => c.rank), [5]);
      expect(game.moves, 0);
      expect(game.canUndo, isFalse);
    });

    test('a stock deal cannot be undone', () {
      // Ten cards would have to come back off, along with any run the deal
      // completed. No real Spider offers it.
      final game = SpiderGame(random: Random(13));

      game.selectLongestRun(0);
      final target = game.availableMoves();
      if (target.isNotEmpty) {
        game.moveRun(target.first.$1, target.first.$2);
        expect(game.canUndo, isTrue);
      }

      game.deal();

      expect(game.canUndo, isFalse);
    });
  });

  group('available moves', () {
    test('a fresh deal usually has several', () {
      final counts = [
        for (var seed = 0; seed < 50; seed++)
          SpiderGame(random: Random(seed)).availableMoves().length,
      ];

      expect(
        counts.where((c) => c > 0).length,
        greaterThan(40),
        reason: 'most openings should offer a move',
      );
    });

    test('an opening with no moves can still deal', () {
      // Two of the first 200 seeds open with nothing to do. That is the
      // game working, not a dead end — the stock is the way out.
      var checked = 0;
      for (var seed = 0; seed < 200; seed++) {
        final game = SpiderGame(random: Random(seed));
        if (game.availableMoves().isNotEmpty) continue;
        checked++;
        expect(game.hasMoves, isTrue);
        expect(game.isStuck, isFalse);
      }

      expect(
        checked,
        greaterThan(0),
        reason: 'seeds 0-199 include such a deal',
      );
    });

    test('reports a board with nothing to do', () {
      // Every column ends in the same rank, so no card is one below another.
      final game = SpiderGame.fromColumns([
        for (var i = 0; i < 10; i++) up([12, 5]),
      ]);

      expect(game.availableMoves(), isEmpty);
      expect(game.hasMoves, isFalse);
      expect(game.isStuck, isTrue);
    });

    test('a single matching card revives the same board', () {
      final game = SpiderGame.fromColumns([
        up([12, 6]),
        for (var i = 1; i < 10; i++) up([12, 5]),
      ]);

      expect(game.availableMoves(), isNotEmpty);
      expect(game.isStuck, isFalse);
    });

    test('shuffling a lone run between empty columns is not a move', () {
      // Otherwise a board holding one card and nine gaps would report moves
      // forever and never admit it was finished.
      final game = SpiderGame.fromColumns([
        up([7, 6]),
        for (var i = 1; i < 10; i++) <SpiderCard>[],
      ]);

      expect(game.availableMoves(), isEmpty);
      expect(game.isStuck, isTrue);
    });

    test('moving onto an empty column counts when it uncovers something', () {
      final game = SpiderGame.fromColumns([
        [SpiderCard(9), SpiderCard(4, faceUp: true)],
        [],
        for (var i = 2; i < 10; i++) up([5, 5]),
      ]);

      expect(game.availableMoves(), contains((0, 1)));
    });

    test('a board with undo left is not stuck', () {
      final game = SpiderGame.fromColumns([
        up([5]),
        up([6]),
      ]);

      game.moveRun(0, 1);

      expect(game.hasMoves, isFalse);
      expect(game.isStuck, isFalse, reason: 'undo is still a way out');
    });

    test('every reported move is legal', () {
      for (var seed = 0; seed < 30; seed++) {
        final game = SpiderGame(random: Random(seed));
        for (final (from, to) in game.availableMoves()) {
          final copy = SpiderGame(random: Random(seed));
          expect(
            copy.moveRun(from, to),
            isTrue,
            reason: 'seed $seed: $from -> $to was reported but refused',
          );
        }
      }
    });
  });

  group('score', () {
    test('starts at 500', () {
      final game = SpiderGame(random: Random(14));

      expect(game.score, 500);
    });

    test('drops by one per move', () {
      final game = SpiderGame.fromColumns([
        up([5]),
        up([6]),
      ]);

      game.moveRun(0, 1);

      expect(game.score, 499);
    });

    test('a completed run is worth a hundred', () {
      final game = SpiderGame.fromColumns([
        up([12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1]),
        up([0]),
      ]);

      game.moveRun(1, 0);

      expect(game.score, 599);
    });
  });

  group('playing through', () {
    test('a run of legal moves never corrupts the deck', () {
      // 104 cards go in; whatever happens, 104 must be accounted for.
      for (var seed = 0; seed < 10; seed++) {
        final game = SpiderGame(random: Random(seed));
        final rng = Random(seed + 500);

        for (var step = 0; step < 200; step++) {
          final moves = game.availableMoves();
          if (moves.isEmpty) {
            if (!game.deal()) break;
            continue;
          }
          final (from, to) = moves[rng.nextInt(moves.length)];
          game.moveRun(from, to);
        }

        var onBoard = 0;
        for (var i = 0; i < SpiderGame.columnCount; i++) {
          onBoard += game.column(i).length;
        }
        final inStock = game.stockDealsLeft * 10;
        final collected = game.completedRuns * SpiderGame.runLength;

        expect(onBoard + inStock + collected, 104, reason: 'seed $seed');
      }
    });

    test('random play completes runs', () {
      // Not a solver — just evidence that runs are reachable in play rather
      // than only in hand-built fixtures.
      var totalRuns = 0;
      for (var seed = 0; seed < 20; seed++) {
        final game = SpiderGame(random: Random(seed));
        final rng = Random(seed);

        for (var step = 0; step < 400; step++) {
          final moves = game.availableMoves();
          if (moves.isEmpty) {
            if (!game.deal()) break;
            continue;
          }
          final (from, to) = moves[rng.nextInt(moves.length)];
          game.moveRun(from, to);
        }
        totalRuns += game.completedRuns;
      }

      expect(
        totalRuns,
        greaterThan(0),
        reason: 'twenty random games should finish at least one run',
      );
    });

    test('undo restores the board exactly', () {
      final game = SpiderGame(random: Random(21));
      final rng = Random(21);

      String snapshot() => [
        for (var i = 0; i < SpiderGame.columnCount; i++)
          game
              .column(i)
              .map((c) => '${c.rank}${c.faceUp ? 'u' : 'd'}')
              .join(','),
      ].join('|');

      final before = snapshot();
      final applied = <int>[];
      for (var step = 0; step < 12; step++) {
        final moves = game.availableMoves();
        if (moves.isEmpty) break;
        final (from, to) = moves[rng.nextInt(moves.length)];
        if (game.moveRun(from, to)) applied.add(step);
      }
      expect(applied, isNotEmpty);

      while (game.undo()) {}

      expect(snapshot(), before);
      expect(game.moves, 0);
      expect(game.completedRuns, 0);
    });
  });
}
