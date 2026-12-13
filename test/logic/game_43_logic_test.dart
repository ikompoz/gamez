// Tests for FreeCell — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_43_freecell/logic.dart';

/// Eight columns of filler, so no column is accidentally empty.
///
/// An empty column doubles the supermove limit, which quietly makes a
/// fixture measure something other than what it says.
List<List<String>> _filled({List<String>? first, List<String>? second}) => [
  first ?? ['KS'],
  second ?? ['KH'],
  ['KD'],
  ['KC'],
  ['QS'],
  ['QH'],
  ['QD'],
  ['QC'],
];

void main() {
  group('the deal', () {
    test('lays all 52 cards across eight columns', () {
      final game = FreeCellGame(random: Random(1));

      final sizes = [
        for (var i = 0; i < FreeCellGame.columnCount; i++)
          game.column(i).length,
      ];

      expect(sizes, [7, 7, 7, 7, 6, 6, 6, 6]);
      expect(sizes.reduce((a, b) => a + b), 52);
    });

    test('uses a complete deck with no duplicates', () {
      final game = FreeCellGame(random: Random(3));

      final all = <String>[
        for (var i = 0; i < FreeCellGame.columnCount; i++)
          ...game.column(i).map((c) => c.id),
      ];

      expect(all, hasLength(52));
      expect(all.toSet(), hasLength(52));
    });

    test('starts with four empty cells and empty foundations', () {
      final game = FreeCellGame(random: Random(1));

      expect(game.freeCellCount, 4);
      expect(game.cells.every((c) => c == null), isTrue);
      expect(game.foundations, [-1, -1, -1, -1]);
      expect(game.foundationCount, 0);
      expect(game.isWon, isFalse);
      expect(game.moves, 0);
      expect(game.selection, isNull);
    });

    test('has no empty columns, so a fresh deal moves five at most', () {
      final game = FreeCellGame(random: Random(1));

      expect(game.emptyColumnCount, 0);
      expect(game.maxMoveSize, 5, reason: '(4 free cells + 1) * 2^0');
    });

    test('a fresh deal always has a move', () {
      for (var seed = 0; seed < 10; seed++) {
        final game = FreeCellGame(random: Random(seed));

        expect(game.hasMoves, isTrue, reason: 'seed $seed');
      }
    });

    test('different seeds deal differently', () {
      final a = FreeCellGame(random: Random(1));
      final b = FreeCellGame(random: Random(2));

      expect(
        a.column(0).map((c) => c.id).toList(),
        isNot(b.column(0).map((c) => c.id).toList()),
      );
    });

    test('the piles cannot be modified through the getters', () {
      final game = FreeCellGame(random: Random(1));

      expect(() => game.column(0).clear(), throwsUnsupportedError);
      expect(() => game.cells.clear(), throwsUnsupportedError);
      expect(() => game.foundations.clear(), throwsUnsupportedError);
    });
  });

  group('the supermove limit', () {
    // This is the mechanic the whole game turns on, and the one the
    // shipped version did not have at all: it moved exactly one card.
    // Measured over 300 opening layouts, 25 legal two-card moves existed
    // and every one was refused.

    test('is one card with no free cells and no empty columns', () {
      final game = FreeCellGame.fromLayout(
        tableau: _filled(),
        cells: ['AS', '2S', '3S', '4S'],
      );

      expect(game.freeCellCount, 0);
      expect(game.emptyColumnCount, 0);
      expect(game.maxMoveSize, 1);
    });

    test('grows by one for each free cell', () {
      const fillers = ['AS', '2S', '3S', '4S'];

      for (var used = 0; used <= 4; used++) {
        final cells = <String?>[
          for (var i = 0; i < 4; i++) i < used ? fillers[i] : null,
        ];

        final game = FreeCellGame.fromLayout(tableau: _filled(), cells: cells);

        expect(game.maxMoveSize, 4 - used + 1, reason: '$used cells used');
      }
    });

    test('doubles for each empty column', () {
      final none = FreeCellGame.fromLayout(tableau: _filled());
      expect(none.maxMoveSize, 5);

      final one = FreeCellGame.fromLayout(
        tableau: [
          [],
          ['KH'],
          ['KD'],
          ['KC'],
          ['QS'],
          ['QH'],
          ['QD'],
          ['QC'],
        ],
      );
      expect(one.emptyColumnCount, 1);
      expect(one.maxMoveSize, 10);

      final two = FreeCellGame.fromLayout(
        tableau: [
          [],
          [],
          ['KD'],
          ['KC'],
          ['QS'],
          ['QH'],
          ['QD'],
          ['QC'],
        ],
      );
      expect(two.emptyColumnCount, 2);
      expect(two.maxMoveSize, 20);
    });

    test('the destination empty column does not count towards itself', () {
      // A column being moved into cannot also stage cards, so it is
      // excluded from the doubling.
      final game = FreeCellGame.fromLayout(
        tableau: [
          ['8S', '7H'],
          [],
          [],
          ['KC'],
          ['QS'],
          ['QH'],
          ['QD'],
          ['QC'],
        ],
      );

      expect(game.maxMoveSize, 20, reason: '2 empty columns');
      expect(
        game.maxMoveSizeTo(const PileRef(PileKind.tableau, 1)),
        10,
        reason: 'only the other empty column helps',
      );
    });

    test('a run within the limit moves', () {
      final game = FreeCellGame.fromLayout(
        tableau: _filled(first: ['8S', '7H', '6S'], second: ['9H']),
      );

      expect(game.runLength(0), 3);
      expect(game.select(const PileRef(PileKind.tableau, 0)), isTrue);
      expect(game.selection!.count, 3);
      expect(game.moveTo(const PileRef(PileKind.tableau, 1)), isTrue);

      expect(game.column(1).map((c) => c.id), ['9H', '8S', '7H', '6S']);
      expect(game.column(0), isEmpty);
    });

    test('a run beyond the limit is refused', () {
      // Six-card run, but only one free cell and no empty column, so at
      // most two may move.
      final game = FreeCellGame.fromLayout(
        tableau: _filled(
          first: ['8S', '7H', '6S', '5H', '4S', '3H'],
          second: ['9H'],
        ),
        cells: ['AS', '2S', '3S', null],
      );

      expect(game.runLength(0), 6);
      expect(game.maxMoveSize, 2);

      game.select(const PileRef(PileKind.tableau, 0));

      expect(
        game.canDropOn(const PileRef(PileKind.tableau, 1)),
        isFalse,
        reason: 'the run does not fit through one free cell',
      );
      expect(game.moveTo(const PileRef(PileKind.tableau, 1)), isFalse);
    });

    test('freeing a cell makes the same move legal', () {
      List<String?> cells(int used) {
        const fillers = ['AS', '2S', '3S', '4S'];
        return [for (var i = 0; i < 4; i++) i < used ? fillers[i] : null];
      }

      final blocked = FreeCellGame.fromLayout(
        tableau: _filled(first: ['8S', '7H', '6S'], second: ['9H']),
        cells: cells(3),
      );
      blocked.select(const PileRef(PileKind.tableau, 0));
      expect(blocked.canDropOn(const PileRef(PileKind.tableau, 1)), isFalse);

      final allowed = FreeCellGame.fromLayout(
        tableau: _filled(first: ['8S', '7H', '6S'], second: ['9H']),
        cells: cells(2),
      );
      allowed.select(const PileRef(PileKind.tableau, 0));
      expect(allowed.canDropOn(const PileRef(PileKind.tableau, 1)), isTrue);
    });
  });

  group('runs', () {
    test('a descending alternating sequence is a run', () {
      expect(
        FreeCellGame.isRun([
          FreeCellGame.parseCard('8S'),
          FreeCellGame.parseCard('7H'),
          FreeCellGame.parseCard('6S'),
        ]),
        isTrue,
      );
    });

    test('same colour breaks it', () {
      expect(
        FreeCellGame.isRun([
          FreeCellGame.parseCard('8H'),
          FreeCellGame.parseCard('7D'),
        ]),
        isFalse,
      );
    });

    test('a rank gap breaks it', () {
      expect(
        FreeCellGame.isRun([
          FreeCellGame.parseCard('8S'),
          FreeCellGame.parseCard('5H'),
        ]),
        isFalse,
      );
    });

    test('runLength measures only the top of a column', () {
      final game = FreeCellGame.fromLayout(
        tableau: _filled(first: ['KD', '2C', '8S', '7H', '6S']),
      );

      expect(game.runLength(0), 3, reason: 'the 2C breaks it');
    });

    test('an empty column has no run', () {
      final game = FreeCellGame.fromLayout(tableau: [[]]);

      expect(game.runLength(0), 0);
    });
  });

  group('tableau moves', () {
    test('a card sits on the next rank up of the other colour', () {
      final game = FreeCellGame.fromLayout(
        tableau: _filled(first: ['7H'], second: ['8S']),
      );

      // 8S is black, so either red seven fits.
      expect(game.canPlaceOnColumn(FreeCellGame.parseCard('7H'), 1), isTrue);
      expect(game.canPlaceOnColumn(FreeCellGame.parseCard('7D'), 1), isTrue);
      expect(
        game.canPlaceOnColumn(FreeCellGame.parseCard('7C'), 1),
        isFalse,
        reason: 'black may not sit on black',
      );
      expect(
        game.canPlaceOnColumn(FreeCellGame.parseCard('6H'), 1),
        isFalse,
        reason: 'wrong rank',
      );
    });

    test('any card may start an empty column', () {
      // Unlike Klondike, which needs a King.
      final game = FreeCellGame.fromLayout(
        tableau: [
          ['5H'],
          [],
        ],
      );

      game.select(const PileRef(PileKind.tableau, 0));

      expect(game.canDropOn(const PileRef(PileKind.tableau, 1)), isTrue);
    });

    test('a card cannot be dropped where it came from', () {
      final game = FreeCellGame.fromLayout(tableau: _filled(first: ['5H']));

      game.select(const PileRef(PileKind.tableau, 0));

      expect(game.canDropOn(const PileRef(PileKind.tableau, 0)), isFalse);
    });

    test('tapping the held column puts it down', () {
      final game = FreeCellGame.fromLayout(tableau: _filled(first: ['5H']));

      expect(game.select(const PileRef(PileKind.tableau, 0)), isTrue);
      expect(game.select(const PileRef(PileKind.tableau, 0)), isFalse);
      expect(game.selection, isNull);
    });

    test('a failed move keeps the selection', () {
      final game = FreeCellGame.fromLayout(
        tableau: _filled(first: ['7H'], second: ['8D']),
      );

      game.select(const PileRef(PileKind.tableau, 0));
      expect(game.moveTo(const PileRef(PileKind.tableau, 1)), isFalse);

      expect(game.selection, isNotNull);
    });

    test('picking up more than the run is refused', () {
      final game = FreeCellGame.fromLayout(
        tableau: _filled(first: ['KD', '8S', '7H']),
      );

      expect(game.runLength(0), 2);
      expect(
        game.select(const PileRef(PileKind.tableau, 0), count: 3),
        isFalse,
      );
      expect(game.selection, isNull);
    });
  });

  group('free cells', () {
    test('hold exactly one card', () {
      final game = FreeCellGame.fromLayout(tableau: _filled(first: ['5H']));

      game.select(const PileRef(PileKind.tableau, 0));
      expect(game.moveTo(const PileRef(PileKind.freeCell, 0)), isTrue);

      expect(game.cell(0)!.id, '5H');
      expect(game.freeCellCount, 3);
      expect(game.column(0), isEmpty);
    });

    test('an occupied cell refuses another card', () {
      final game = FreeCellGame.fromLayout(
        tableau: _filled(first: ['5H']),
        cells: ['AS', null, null, null],
      );

      game.select(const PileRef(PileKind.tableau, 0));

      expect(game.canDropOn(const PileRef(PileKind.freeCell, 0)), isFalse);
      expect(game.canDropOn(const PileRef(PileKind.freeCell, 1)), isTrue);
    });

    test('a run may not go into a cell', () {
      final game = FreeCellGame.fromLayout(
        tableau: _filled(first: ['8S', '7H']),
      );

      game.select(const PileRef(PileKind.tableau, 0));
      expect(game.selection!.count, 2);

      expect(game.canDropOn(const PileRef(PileKind.freeCell, 0)), isFalse);
    });

    test('a card comes back out onto the tableau', () {
      final game = FreeCellGame.fromLayout(
        tableau: _filled(second: ['8S']),
        cells: ['7H', null, null, null],
      );

      expect(game.select(const PileRef(PileKind.freeCell, 0)), isTrue);
      expect(game.moveTo(const PileRef(PileKind.tableau, 1)), isTrue);

      expect(game.cell(0), isNull);
      expect(game.column(1).last.id, '7H');
    });

    test('sendToFreeCell uses the first empty one', () {
      final game = FreeCellGame.fromLayout(
        tableau: _filled(first: ['5H']),
        cells: ['AS', null, null, null],
      );

      expect(game.sendToFreeCell(const PileRef(PileKind.tableau, 0)), isTrue);

      expect(game.cell(1)!.id, '5H');
    });

    test('sendToFreeCell fails when all cells are full', () {
      final game = FreeCellGame.fromLayout(
        tableau: _filled(first: ['5H']),
        cells: ['AS', '2S', '3S', '4S'],
      );

      expect(game.sendToFreeCell(const PileRef(PileKind.tableau, 0)), isFalse);
    });
  });

  group('foundations', () {
    test('start with an ace', () {
      final game = FreeCellGame.fromLayout(tableau: _filled(first: ['AS']));

      expect(game.canPlaceOnFoundation(FreeCellGame.parseCard('AS')), isTrue);
      expect(game.canPlaceOnFoundation(FreeCellGame.parseCard('2S')), isFalse);
    });

    test('build up in suit', () {
      final game = FreeCellGame.fromLayout(
        tableau: _filled(),
        foundations: {'S': 0},
      );

      expect(game.canPlaceOnFoundation(FreeCellGame.parseCard('2S')), isTrue);
      expect(game.canPlaceOnFoundation(FreeCellGame.parseCard('3S')), isFalse);
      expect(game.canPlaceOnFoundation(FreeCellGame.parseCard('2H')), isFalse);
    });

    test('a card must go to its own suit pile', () {
      final game = FreeCellGame.fromLayout(tableau: _filled(first: ['AS']));

      game.select(const PileRef(PileKind.tableau, 0));

      expect(
        game.canDropOn(const PileRef(PileKind.foundation, 0)),
        isTrue,
        reason: 'spades is index 0',
      );
      expect(game.canDropOn(const PileRef(PileKind.foundation, 1)), isFalse);
    });

    test('a run may not go to a foundation', () {
      final game = FreeCellGame.fromLayout(
        tableau: _filled(first: ['3H', '2S']),
        foundations: {'S': 0},
      );

      game.select(const PileRef(PileKind.tableau, 0));
      expect(game.selection!.count, 2);

      expect(game.canDropOn(const PileRef(PileKind.foundation, 0)), isFalse);
    });

    test('sendToFoundation moves a fitting card', () {
      final game = FreeCellGame.fromLayout(tableau: _filled(first: ['AS']));

      expect(game.sendToFoundation(const PileRef(PileKind.tableau, 0)), isTrue);
      expect(game.foundationTop(Suit.spades), 0);
      expect(game.foundationCount, 1);
    });

    test('sendToFoundation refuses a card that does not fit', () {
      final game = FreeCellGame.fromLayout(tableau: _filled(first: ['5S']));

      expect(
        game.sendToFoundation(const PileRef(PileKind.tableau, 0)),
        isFalse,
      );
    });

    test('works from a free cell too', () {
      final game = FreeCellGame.fromLayout(
        tableau: _filled(),
        cells: ['AH', null, null, null],
      );

      expect(
        game.sendToFoundation(const PileRef(PileKind.freeCell, 0)),
        isTrue,
      );
      expect(game.foundationTop(Suit.hearts), 0);
      expect(game.cell(0), isNull);
    });
  });

  group('auto-play', () {
    test('sends aces home', () {
      final game = FreeCellGame.fromLayout(
        tableau: _filled(first: ['AS'], second: ['AH']),
      );

      expect(game.autoPlay(), 2);
      expect(game.foundationCount, 2);
    });

    test('holds back a card the tableau might still need', () {
      // The 3♥ fits its foundation, but a black 2 could still want it.
      // Sending it eagerly would strand that 2.
      final game = FreeCellGame.fromLayout(
        tableau: _filled(first: ['3H'], second: ['2S']),
        foundations: {'H': 1},
      );

      expect(
        game.canPlaceOnFoundation(FreeCellGame.parseCard('3H')),
        isTrue,
        reason: 'the move is legal',
      );
      expect(
        game.autoPlay(),
        0,
        reason: 'but it is not safe while a black 2 is out',
      );
      expect(game.column(0).single.id, '3H');
    });

    test('sends a card once both opposite foundations have caught up', () {
      final game = FreeCellGame.fromLayout(
        tableau: _filled(first: ['3H']),
        foundations: {'H': 1, 'S': 1, 'C': 1},
      );

      expect(game.autoPlay(), 1);
      expect(game.foundationTop(Suit.hearts), 2);
    });

    test('does not count towards the player move total', () {
      // Auto-play runs after every move, so if its moves were counted a
      // single tap that happened to uncover an ace would score as three.
      final game = FreeCellGame.fromLayout(
        tableau: _filled(first: ['5H'], second: ['AH']),
      );

      game.select(const PileRef(PileKind.tableau, 0));
      game.moveTo(const PileRef(PileKind.freeCell, 0));
      expect(game.moves, 1);

      final sent = game.autoPlay();

      expect(sent, greaterThan(0), reason: 'the ace should go home');
      expect(game.moves, 1, reason: 'the player made one move');
    });

    test('cascades once a card is uncovered', () {
      // The 2S sits ON the AS, so the ace is unreachable and only the
      // AH goes home. Uncover the ace and both follow.
      final buried = FreeCellGame.fromLayout(
        tableau: _filled(first: ['AS', '2S'], second: ['AH']),
      );
      expect(buried.autoPlay(), 1, reason: 'the ace is covered');

      final clear = FreeCellGame.fromLayout(
        tableau: _filled(first: ['AS'], second: ['2S']),
      );
      expect(clear.autoPlay(), 2, reason: 'ace first, then the two');
      expect(clear.foundationTop(Suit.spades), 1);
    });
  });

  group('winning', () {
    test('all four foundations complete wins', () {
      final game = FreeCellGame.fromLayout(
        foundations: {'S': 12, 'H': 12, 'D': 12, 'C': 12},
      );

      expect(game.isWon, isTrue);
      expect(game.foundationCount, 52);
      expect(game.hasMoves, isFalse);
    });

    test('a partly finished game is not won', () {
      final game = FreeCellGame.fromLayout(
        tableau: _filled(),
        foundations: {'S': 12},
      );

      expect(game.isWon, isFalse);
      expect(game.foundationCount, 13);
    });

    test('a board with nothing to do reports no moves', () {
      // Four full cells, and every column headed by a card that fits
      // nowhere.
      // Every column is headed by a king, which fits nowhere, and every
      // cell holds a card with no home and no landing spot. An earlier
      // version of this fixture left a queen on top, which really could
      // move onto a king — the test was wrong, not the code.
      final game = FreeCellGame.fromLayout(
        tableau: [
          ['KS'],
          ['KH'],
          ['KD'],
          ['KC'],
          ['2S', 'KS'],
          ['2H', 'KH'],
          ['2D', 'KD'],
          ['2C', 'KC'],
        ],
        cells: ['9S', '9D', '7S', '7D'],
      );

      expect(game.freeCellCount, 0);
      expect(game.emptyColumnCount, 0);
      expect(game.hasMoves, isFalse);
    });
  });

  group('bookkeeping', () {
    test('moves are counted', () {
      final game = FreeCellGame.fromLayout(tableau: _filled(first: ['5H']));

      game.select(const PileRef(PileKind.tableau, 0));
      game.moveTo(const PileRef(PileKind.freeCell, 0));

      expect(game.moves, 1);
    });

    test('a refused move is not counted', () {
      final game = FreeCellGame.fromLayout(
        tableau: _filled(first: ['7H'], second: ['8D']),
      );

      game.select(const PileRef(PileKind.tableau, 0));
      game.moveTo(const PileRef(PileKind.tableau, 1));

      expect(game.moves, 0);
    });

    test('a new game resets everything', () {
      final game = FreeCellGame(random: Random(1));
      game.sendToFreeCell(const PileRef(PileKind.tableau, 0));

      game.newGame();

      expect(game.moves, 0);
      expect(game.freeCellCount, 4);
      expect(game.foundationCount, 0);
      expect(game.selection, isNull);
      expect(game.emptyColumnCount, 0);
    });
  });

  group('cards', () {
    test('hearts and diamonds are red', () {
      expect(Suit.hearts.isRed, isTrue);
      expect(Suit.diamonds.isRed, isTrue);
      expect(Suit.spades.isRed, isFalse);
      expect(Suit.clubs.isRed, isFalse);
    });

    test('parse reads rank and suit', () {
      final card = FreeCellGame.parseCard('10H');

      expect(card.rank, 9);
      expect(card.suit, Suit.hearts);
      expect(card.id, '10H');
      expect(card.isRed, isTrue);
    });

    test('parse rejects nonsense', () {
      expect(() => FreeCellGame.parseCard('ZZ'), throwsArgumentError);
      expect(() => FreeCellGame.parseCard('15S'), throwsArgumentError);
    });

    test('cards compare by value', () {
      expect(FreeCellGame.parseCard('AS'), FreeCellGame.parseCard('AS'));
      expect(FreeCellGame.parseCard('AS'), isNot(FreeCellGame.parseCard('AH')));
    });
  });

  group('undo', () {
    test('takes back a move to a free cell', () {
      final game = FreeCellGame.fromLayout(
        tableau: [
          ['KS', '5H'],
        ],
      );
      game.select(const PileRef(PileKind.tableau, 0));
      game.moveTo(const PileRef(PileKind.freeCell, 0));
      expect(game.cell(0)?.id, '5H');

      expect(game.undo(), isTrue);
      expect(game.cell(0), isNull);
      expect(game.column(0).map((c) => c.id), ['KS', '5H']);
      expect(game.canUndo, isFalse);
    });

    test('takes back a move to a foundation', () {
      final game = FreeCellGame.fromLayout(
        tableau: [
          ['AS'],
        ],
      );
      game.select(const PileRef(PileKind.tableau, 0));
      game.moveTo(PileRef(PileKind.foundation, Suit.spades.index));
      expect(game.foundationTop(Suit.spades), 0);

      game.undo();
      expect(game.foundationTop(Suit.spades), -1);
      expect(game.column(0).single.id, 'AS');
    });

    test('an undo counts as a move, and a new deal forgets the history', () {
      final game = FreeCellGame.fromLayout(
        tableau: [
          ['KS', '5H'],
        ],
      );
      game.select(const PileRef(PileKind.tableau, 0));
      game.moveTo(const PileRef(PileKind.freeCell, 1));
      game.undo();
      expect(game.moves, 2);

      game.select(const PileRef(PileKind.tableau, 0));
      game.moveTo(const PileRef(PileKind.freeCell, 1));
      game.newGame();
      expect(game.canUndo, isFalse);
    });
  });
}
