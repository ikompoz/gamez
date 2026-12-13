// Tests for Klondike Solitaire — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_42_solitaire/logic.dart';

/// Every card id in the deck, for checking a deal is complete.
Set<String> _fullDeck() => {
  for (final suit in Suit.values)
    for (var rank = 0; rank < 13; rank++)
      '${kRankLabels[rank]}${suit.name[0].toUpperCase()}',
};

void main() {
  group('cards', () {
    test('rank labels run ace to king', () {
      expect(kRankLabels, hasLength(13));
      expect(kRankLabels.first, 'A');
      expect(kRankLabels.last, 'K');
    });

    test('hearts and diamonds are red', () {
      expect(Suit.hearts.isRed, isTrue);
      expect(Suit.diamonds.isRed, isTrue);
      expect(Suit.spades.isRed, isFalse);
      expect(Suit.clubs.isRed, isFalse);
    });

    test('a card reports its label and colour', () {
      final card = PlayingCard(suit: Suit.hearts, rank: 0);

      expect(card.label, 'A');
      expect(card.id, 'AH');
      expect(card.isRed, isTrue);
      expect(card.faceUp, isFalse, reason: 'cards deal face down');
    });

    test('every suit has a symbol', () {
      for (final suit in Suit.values) {
        expect(suit.symbol, isNotEmpty);
      }
    });
  });

  group('the deal', () {
    test('lays seven columns of one to seven cards', () {
      final game = SolitaireGame(random: Random(1));

      for (var i = 0; i < 7; i++) {
        expect(game.column(i), hasLength(i + 1), reason: 'column $i');
      }
    });

    test('turns exactly one card of each column face up', () {
      final game = SolitaireGame(random: Random(1));

      for (var i = 0; i < 7; i++) {
        final faceUp = game.column(i).where((c) => c.faceUp).toList();

        expect(faceUp, hasLength(1), reason: 'column $i');
        expect(
          faceUp.single,
          game.column(i).last,
          reason: 'the face-up card is the last one',
        );
      }
    });

    test('puts the rest in the stock, face down', () {
      final game = SolitaireGame(random: Random(1));

      expect(game.stockCount, 24, reason: '52 - 28 dealt');
      expect(game.wasteCount, 0);
      expect(game.stock.every((c) => !c.faceUp), isTrue);
    });

    test('uses a complete deck with no duplicates', () {
      final game = SolitaireGame(random: Random(3));

      final dealt = <String>[
        for (var i = 0; i < 7; i++) ...game.column(i).map((c) => c.id),
        ...game.stock.map((c) => c.id),
      ];

      expect(dealt, hasLength(52));
      expect(dealt.toSet(), _fullDeck());
    });

    test('starts with empty foundations and no selection', () {
      final game = SolitaireGame(random: Random(1));

      for (var i = 0; i < 4; i++) {
        expect(game.foundation(i), isEmpty);
      }
      expect(game.foundationCount, 0);
      expect(game.isWon, isFalse);
      expect(game.selection, isNull);
      expect(game.moves, 0);
    });

    test('different seeds deal different games', () {
      final a = SolitaireGame(random: Random(1));
      final b = SolitaireGame(random: Random(2));

      final orderA = [
        for (var i = 0; i < 7; i++) ...a.column(i).map((c) => c.id),
      ];
      final orderB = [
        for (var i = 0; i < 7; i++) ...b.column(i).map((c) => c.id),
      ];

      expect(orderA, isNot(orderB));
    });

    test('the piles cannot be modified through the getters', () {
      final game = SolitaireGame(random: Random(1));

      expect(() => game.stock.removeLast(), throwsUnsupportedError);
      expect(() => game.column(0).clear(), throwsUnsupportedError);
      expect(() => game.foundation(0).clear(), throwsUnsupportedError);
    });
  });

  group('movable runs', () {
    test('a descending alternating sequence is movable', () {
      final run = [
        PlayingCard(suit: Suit.hearts, rank: 6, faceUp: true),
        PlayingCard(suit: Suit.spades, rank: 5, faceUp: true),
        PlayingCard(suit: Suit.diamonds, rank: 4, faceUp: true),
      ];

      expect(SolitaireGame.isMovableRun(run), isTrue);
    });

    test('an arbitrary pile is not movable', () {
      // This is the shipped defect: 7♥-2♣-Q♦ moved onto an 8♠ as a unit
      // because only the first card was checked.
      final run = [
        PlayingCard(suit: Suit.hearts, rank: 6, faceUp: true),
        PlayingCard(suit: Suit.clubs, rank: 1, faceUp: true),
        PlayingCard(suit: Suit.diamonds, rank: 11, faceUp: true),
      ];

      expect(SolitaireGame.isMovableRun(run), isFalse);
    });

    test('same-colour neighbours break the run', () {
      final run = [
        PlayingCard(suit: Suit.hearts, rank: 6, faceUp: true),
        PlayingCard(suit: Suit.diamonds, rank: 5, faceUp: true),
      ];

      expect(SolitaireGame.isMovableRun(run), isFalse);
    });

    test('a gap in rank breaks the run', () {
      final run = [
        PlayingCard(suit: Suit.hearts, rank: 6, faceUp: true),
        PlayingCard(suit: Suit.spades, rank: 3, faceUp: true),
      ];

      expect(SolitaireGame.isMovableRun(run), isFalse);
    });

    test('a face-down card is never movable', () {
      final run = [PlayingCard(suit: Suit.hearts, rank: 6)];

      expect(SolitaireGame.isMovableRun(run), isFalse);
    });

    test('a single face-up card is movable', () {
      final run = [PlayingCard(suit: Suit.hearts, rank: 6, faceUp: true)];

      expect(SolitaireGame.isMovableRun(run), isTrue);
    });
  });

  group('tableau moves', () {
    test('an invalid run cannot even be picked up', () {
      final game = SolitaireGame.fromLayout(
        tableau: [
          ['7H', '2C', 'QD'],
          ['8S'],
        ],
      );

      expect(game.select(const PileRef(PileKind.tableau, 0), 0), isFalse);
      expect(game.selection, isNull);
    });

    test('a valid run moves onto a card of the other colour', () {
      final game = SolitaireGame.fromLayout(
        tableau: [
          ['7H', '6S', '5D'],
          ['8S'],
        ],
      );

      expect(game.select(const PileRef(PileKind.tableau, 0), 0), isTrue);
      expect(game.moveTo(const PileRef(PileKind.tableau, 1)), isTrue);

      expect(game.column(0), isEmpty);
      expect(game.column(1).map((c) => c.id), ['8S', '7H', '6S', '5D']);
      expect(game.selection, isNull);
    });

    test('a card may not sit on the same colour', () {
      final game = SolitaireGame.fromLayout(
        tableau: [
          ['7H'],
          ['8D'],
        ],
      );

      game.select(const PileRef(PileKind.tableau, 0));

      expect(game.canDropOn(const PileRef(PileKind.tableau, 1)), isFalse);
      expect(game.moveTo(const PileRef(PileKind.tableau, 1)), isFalse);
    });

    test('a card may not sit on the wrong rank', () {
      final game = SolitaireGame.fromLayout(
        tableau: [
          ['7H'],
          ['10S'],
        ],
      );

      game.select(const PileRef(PileKind.tableau, 0));

      expect(game.canDropOn(const PileRef(PileKind.tableau, 1)), isFalse);
    });

    test('only a king may start an empty column', () {
      final king = SolitaireGame.fromLayout(
        tableau: [
          ['KH'],
          [],
        ],
      );
      king.select(const PileRef(PileKind.tableau, 0));
      expect(king.canDropOn(const PileRef(PileKind.tableau, 1)), isTrue);

      final queen = SolitaireGame.fromLayout(
        tableau: [
          ['QH'],
          [],
        ],
      );
      queen.select(const PileRef(PileKind.tableau, 0));
      expect(queen.canDropOn(const PileRef(PileKind.tableau, 1)), isFalse);
    });

    test('moving off a column turns up the card beneath', () {
      final game = SolitaireGame.fromLayout(
        tableau: [
          ['-9C', '7H'],
          ['8S'],
        ],
      );

      expect(game.column(0).first.faceUp, isFalse);

      game.select(const PileRef(PileKind.tableau, 0), 1);
      game.moveTo(const PileRef(PileKind.tableau, 1));

      expect(
        game.column(0).single.faceUp,
        isTrue,
        reason: 'the exposed card turns up automatically',
      );
    });

    test('a face-down card cannot be picked up', () {
      // The shipped version turned a face-down card face up when the
      // player tapped it, which let them reveal a column for free.
      final game = SolitaireGame.fromLayout(
        tableau: [
          ['-9C'],
        ],
      );

      expect(game.select(const PileRef(PileKind.tableau, 0), 0), isFalse);
      expect(
        game.column(0).single.faceUp,
        isFalse,
        reason: 'tapping must not reveal it',
      );
    });

    test('a card cannot be dropped back where it came from', () {
      final game = SolitaireGame.fromLayout(
        tableau: [
          ['7H'],
        ],
      );

      game.select(const PileRef(PileKind.tableau, 0));

      expect(game.canDropOn(const PileRef(PileKind.tableau, 0)), isFalse);
    });

    test('a failed move keeps the selection', () {
      final game = SolitaireGame.fromLayout(
        tableau: [
          ['7H'],
          ['8D'],
        ],
      );

      game.select(const PileRef(PileKind.tableau, 0));
      expect(game.moveTo(const PileRef(PileKind.tableau, 1)), isFalse);

      expect(
        game.selection,
        isNotNull,
        reason: 'so the player can try elsewhere',
      );
    });

    test('tapping the held card puts it down', () {
      final game = SolitaireGame.fromLayout(
        tableau: [
          ['7H'],
        ],
      );

      expect(game.select(const PileRef(PileKind.tableau, 0)), isTrue);
      expect(game.select(const PileRef(PileKind.tableau, 0)), isFalse);
      expect(game.selection, isNull);
    });
  });

  group('foundations', () {
    test('only an ace starts a foundation', () {
      final game = SolitaireGame.fromLayout(
        tableau: [
          ['AS'],
          ['2S'],
        ],
      );

      expect(game.canPlaceOnFoundation(game.column(0).single, 0), isTrue);
      expect(game.canPlaceOnFoundation(game.column(1).single, 0), isFalse);
    });

    test('a foundation builds up in suit', () {
      final game = SolitaireGame.fromLayout(
        foundations: [
          ['AS'],
        ],
        tableau: [
          ['2S'],
          ['2H'],
        ],
      );

      expect(
        game.canPlaceOnFoundation(game.column(0).single, 0),
        isTrue,
        reason: '2♠ follows A♠',
      );
      expect(
        game.canPlaceOnFoundation(game.column(1).single, 0),
        isFalse,
        reason: 'a heart may not go on spades',
      );
    });

    test('a foundation rejects a rank out of order', () {
      final game = SolitaireGame.fromLayout(
        foundations: [
          ['AS'],
        ],
        tableau: [
          ['4S'],
        ],
      );

      expect(game.canPlaceOnFoundation(game.column(0).single, 0), isFalse);
    });

    test('a run may not be dropped on a foundation', () {
      final game = SolitaireGame.fromLayout(
        foundations: [
          ['AS'],
        ],
        tableau: [
          ['3H', '2S'],
        ],
      );

      game.select(const PileRef(PileKind.tableau, 0), 0);

      expect(
        game.canDropOn(const PileRef(PileKind.foundation, 0)),
        isFalse,
        reason: 'foundations take one card at a time',
      );
    });

    test('foundationFor finds the right pile', () {
      final game = SolitaireGame.fromLayout(
        foundations: [
          ['AS'],
          ['AH'],
        ],
      );

      final twoOfSpades = PlayingCard(suit: Suit.spades, rank: 1, faceUp: true);
      final twoOfHearts = PlayingCard(suit: Suit.hearts, rank: 1, faceUp: true);
      final king = PlayingCard(suit: Suit.clubs, rank: 12, faceUp: true);

      expect(game.foundationFor(twoOfSpades), 0);
      expect(game.foundationFor(twoOfHearts), 1);
      expect(game.foundationFor(king), isNull);
    });

    test('a card can be taken back off a foundation', () {
      // Standard Klondike allows this, and it matters: a card sent up
      // early can be needed again on the tableau.
      final game = SolitaireGame.fromLayout(
        foundations: [
          ['AS', '2S'],
        ],
        tableau: [
          ['3H'],
        ],
      );

      expect(game.select(const PileRef(PileKind.foundation, 0)), isTrue);
      expect(game.moveTo(const PileRef(PileKind.tableau, 0)), isTrue);

      expect(game.foundation(0).map((c) => c.id), ['AS']);
      expect(game.column(0).map((c) => c.id), ['3H', '2S']);
    });
  });

  group('the stock', () {
    test('a draw turns a card face up onto the waste', () {
      final game = SolitaireGame.fromLayout(stock: ['AS', '2S']);

      expect(game.drawFromStock(), isTrue);

      expect(game.stockCount, 1);
      expect(game.wasteCount, 1);
      expect(game.wasteTop!.id, '2S', reason: 'the stock draws off the top');
      expect(game.wasteTop!.faceUp, isTrue);
    });

    test('an empty stock recycles the waste face down', () {
      final game = SolitaireGame.fromLayout(stock: ['AS', '2S']);

      game.drawFromStock();
      game.drawFromStock();
      expect(game.stockCount, 0);
      expect(game.wasteCount, 2);

      expect(game.drawFromStock(), isTrue);

      expect(game.stockCount, 2);
      expect(game.wasteCount, 0);
      expect(game.stock.every((c) => !c.faceUp), isTrue);
      expect(game.recycles, 1);
    });

    test('recycling preserves the original order', () {
      final game = SolitaireGame.fromLayout(stock: ['AS', '2S', '3S']);

      final before = game.stock.map((c) => c.id).toList();

      game.drawFromStock();
      game.drawFromStock();
      game.drawFromStock();
      game.drawFromStock();

      expect(game.stock.map((c) => c.id), before);
    });

    test('an empty stock and waste cannot be drawn', () {
      final game = SolitaireGame.fromLayout();

      expect(game.drawFromStock(), isFalse);
    });

    test('drawing three at a time is supported', () {
      final game = SolitaireGame.fromLayout(
        stock: ['AS', '2S', '3S', '4S'],
        drawCount: 3,
      );

      game.drawFromStock();

      expect(game.wasteCount, 3);
      expect(game.stockCount, 1);
    });

    test('drawing three leaves only the last card turned playable', () {
      // The stock's top is its last card, so 4S, 3S, 2S turn in that order.
      final game = SolitaireGame.fromLayout(
        stock: ['AS', '2S', '3S', '4S'],
        foundations: [[], [], [], []],
        drawCount: 3,
      );

      game.drawFromStock();

      expect(game.wasteTop!.id, '2S');
      expect(game.waste.map((c) => c.id), ['4S', '3S', '2S']);
    });

    test('the waste top can be played', () {
      final game = SolitaireGame.fromLayout(stock: ['KH'], tableau: [[]]);

      game.drawFromStock();
      expect(game.select(const PileRef(PileKind.waste)), isTrue);
      expect(game.moveTo(const PileRef(PileKind.tableau, 0)), isTrue);

      expect(game.wasteCount, 0);
      expect(game.column(0).single.id, 'KH');
    });

    test('drawing clears any selection', () {
      final game = SolitaireGame.fromLayout(
        stock: ['AS'],
        tableau: [
          ['7H'],
        ],
      );

      game.select(const PileRef(PileKind.tableau, 0));
      game.drawFromStock();

      expect(game.selection, isNull);
    });
  });

  group('sending to a foundation', () {
    test('moves the top card when it fits', () {
      final game = SolitaireGame.fromLayout(
        tableau: [
          ['AS'],
        ],
      );

      expect(game.sendToFoundation(const PileRef(PileKind.tableau, 0)), isTrue);
      expect(game.foundation(0).single.id, 'AS');
      expect(game.column(0), isEmpty);
    });

    test('refuses a card that does not fit', () {
      final game = SolitaireGame.fromLayout(
        tableau: [
          ['5S'],
        ],
      );

      expect(
        game.sendToFoundation(const PileRef(PileKind.tableau, 0)),
        isFalse,
      );
    });

    test('refuses a buried card', () {
      final game = SolitaireGame.fromLayout(
        tableau: [
          ['AS', '2H'],
        ],
      );

      expect(
        game.sendToFoundation(const PileRef(PileKind.tableau, 0), 0),
        isFalse,
        reason: 'the ace is under another card',
      );
    });

    test('works from the waste', () {
      final game = SolitaireGame.fromLayout(waste: ['AH']);

      expect(game.sendToFoundation(const PileRef(PileKind.waste)), isTrue);
      expect(game.foundationCount, 1);
    });
  });

  group('auto-complete', () {
    test('runs every available card up', () {
      final game = SolitaireGame.fromLayout(
        tableau: [
          ['AS'],
          ['2S'],
          ['AH'],
        ],
      );

      expect(game.canAutoComplete, isTrue);
      expect(game.autoComplete(), 3);

      expect(game.foundationCount, 3);
      expect(game.foundation(0).map((c) => c.id), ['AS', '2S']);
    });

    test('is unavailable while cards are still face down', () {
      final game = SolitaireGame.fromLayout(
        tableau: [
          ['-9C', 'AS'],
        ],
      );

      expect(game.canAutoComplete, isFalse);
    });

    test('is unavailable while the stock holds cards', () {
      final game = SolitaireGame.fromLayout(
        stock: ['AS'],
        tableau: [
          ['AH'],
        ],
      );

      expect(game.canAutoComplete, isFalse);
    });

    test('a fresh deal cannot be auto-completed', () {
      final game = SolitaireGame(random: Random(1));

      expect(game.canAutoComplete, isFalse);
    });
  });

  group('winning', () {
    test('the game is won when all 52 cards are up', () {
      final foundations = <List<String>>[];
      for (final suit in ['S', 'H', 'D', 'C']) {
        foundations.add([
          for (var rank = 0; rank < 13; rank++) '${kRankLabels[rank]}$suit',
        ]);
      }

      final game = SolitaireGame.fromLayout(foundations: foundations);

      expect(game.foundationCount, 52);
      expect(game.isWon, isTrue);
    });

    test('a partly finished game is not won', () {
      final game = SolitaireGame.fromLayout(
        foundations: [
          ['AS'],
        ],
      );

      expect(game.isWon, isFalse);
    });
  });

  group('bookkeeping', () {
    test('moves are counted', () {
      final game = SolitaireGame.fromLayout(
        stock: ['AS'],
        tableau: [
          ['7H'],
          ['8S'],
        ],
      );

      expect(game.moves, 0);

      game.drawFromStock();
      expect(game.moves, 1);

      game.select(const PileRef(PileKind.tableau, 0));
      game.moveTo(const PileRef(PileKind.tableau, 1));
      expect(game.moves, 2);
    });

    test('a refused move is not counted', () {
      final game = SolitaireGame.fromLayout(
        tableau: [
          ['7H'],
          ['8D'],
        ],
      );

      game.select(const PileRef(PileKind.tableau, 0));
      game.moveTo(const PileRef(PileKind.tableau, 1));

      expect(game.moves, 0);
    });

    test('a new game resets everything', () {
      final game = SolitaireGame(random: Random(1));
      game.drawFromStock();
      game.select(const PileRef(PileKind.waste));

      game.newGame();

      expect(game.moves, 0);
      expect(game.recycles, 0);
      expect(game.selection, isNull);
      expect(game.stockCount, 24);
      expect(game.wasteCount, 0);
      expect(game.foundationCount, 0);
    });
  });

  group('layout parsing', () {
    test('reads ranks, suits and face-down cards', () {
      final game = SolitaireGame.fromLayout(
        tableau: [
          ['-10H', 'QD', 'AS'],
        ],
      );

      final column = game.column(0);

      expect(column[0].id, '10H');
      expect(column[0].faceUp, isFalse);
      expect(column[1].id, 'QD');
      expect(column[1].faceUp, isTrue);
      expect(column[2].suit, Suit.spades);
      expect(column[2].rank, 0);
    });

    test('rejects nonsense', () {
      expect(
        () => SolitaireGame.fromLayout(
          tableau: [
            ['ZZ'],
          ],
        ),
        throwsArgumentError,
      );
      expect(
        () => SolitaireGame.fromLayout(
          tableau: [
            ['15S'],
          ],
        ),
        throwsArgumentError,
      );
    });
  });

  group('undo', () {
    test('nothing to undo at the start', () {
      expect(SolitaireGame(random: Random(1)).canUndo, isFalse);
    });

    test('takes back a move, turning the exposed card face down again', () {
      final game = SolitaireGame.fromLayout(
        tableau: [
          ['-5H', 'KS'],
          [],
        ],
      );
      game.select(const PileRef(PileKind.tableau, 0), 1);
      game.moveTo(const PileRef(PileKind.tableau, 1));
      expect(game.column(0).single.faceUp, isTrue, reason: 'auto-turned');

      expect(game.undo(), isTrue);
      expect(game.column(0).map((c) => c.id), ['5H', 'KS']);
      expect(game.column(0).first.faceUp, isFalse);
      expect(game.column(1), isEmpty);
    });

    test('takes back a draw and a recycle', () {
      final game = SolitaireGame.fromLayout(stock: ['AS', '2S']);
      game.drawFromStock();
      game.drawFromStock();
      game.drawFromStock(); // recycles the waste
      expect(game.stockCount, 2);

      game.undo();
      expect(game.wasteCount, 2);
      expect(game.stockCount, 0);
      game.undo();
      game.undo();
      expect(game.stockCount, 2);
      expect(game.stock.every((c) => !c.faceUp), isTrue);
      expect(game.canUndo, isFalse);
    });

    test('an undo counts as a move', () {
      final game = SolitaireGame.fromLayout(stock: ['AS']);
      game.drawFromStock();
      game.undo();
      expect(game.moves, 2);
    });

    test('a new deal forgets the history', () {
      final game = SolitaireGame(random: Random(2));
      game.drawFromStock();
      game.newGame();
      expect(game.canUndo, isFalse);
    });
  });
}
