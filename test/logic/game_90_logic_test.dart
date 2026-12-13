// Logic tests for Triples.
//
// The shipped game refilled the table after every find, so once extra
// cards were dealt it never shrank back to twelve, and a deck that ran
// out on a table with no triple left it stuck with no end. These tests
// drive the real module.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_90_set_game/logic.dart';

/// A deck that deals [top] first (in order), then the rest of the 81.
List<TripleCard> _deck(List<TripleCard> top) {
  final rest = [
    for (var i = 0; i < 81; i++)
      if (!top.contains(i)) i,
  ];
  return [...rest, ...top.reversed];
}

/// Twelve cards with no triple among them (a cap set in four features).
List<TripleCard> _noTriple() {
  final cards = <TripleCard>[];
  for (var c = 0; c < 81 && cards.length < 12; c++) {
    var ok = true;
    for (var i = 0; i < cards.length && ok; i++) {
      for (var j = i + 1; j < cards.length && ok; j++) {
        if (completeTriple(cards[i], cards[j]) == c) ok = false;
      }
    }
    if (ok) cards.add(c);
  }
  return cards;
}

void main() {
  group('cards', () {
    test('81 cards, every combination once', () {
      final seen = {
        for (var c = 0; c < 81; c++)
          [for (final f in Feature.values) featureOf(c, f)].join(),
      };
      expect(seen.length, 81);
      expect(cardOf(2, 1, 0, 2), 2 + 3 + 0 + 54);
      expect(featureOf(cardOf(2, 1, 0, 2), Feature.colour), 1);
      expect(featureOf(cardOf(2, 1, 0, 2), Feature.fill), 2);
    });

    test('all the same or all different, feature by feature', () {
      // Same count, colours all different, same shape, fills all different.
      expect(
        isTriple(cardOf(0, 0, 1, 0), cardOf(0, 1, 1, 1), cardOf(0, 2, 1, 2)),
        isTrue,
      );
      // Everything different.
      expect(
        isTriple(cardOf(0, 0, 0, 0), cardOf(1, 1, 1, 1), cardOf(2, 2, 2, 2)),
        isTrue,
      );
    });

    test('two alike and one not breaks a triple, and says where', () {
      final a = cardOf(0, 0, 0, 0);
      final b = cardOf(0, 1, 1, 1);
      final c = cardOf(1, 2, 2, 2);

      expect(isTriple(a, b, c), isFalse);
      expect(brokenFeatures(a, b, c), [Feature.count]);
      expect(brokenFeatures(a, cardOf(0, 0, 1, 1), cardOf(1, 1, 2, 2)), [
        Feature.count,
        Feature.colour,
      ]);
    });

    test('the same card three times is not a triple', () {
      expect(isTriple(5, 5, 5), isFalse);
    });

    test('any two cards have exactly one third', () {
      final r = Random(1);
      for (var t = 0; t < 200; t++) {
        final a = r.nextInt(81);
        var b = r.nextInt(81);
        if (a == b) b = (b + 1) % 81;
        final c = completeTriple(a, b);
        expect(isTriple(a, b, c), isTrue);
        final others = [
          for (var x = 0; x < 81; x++)
            if (isTriple(a, b, x)) x,
        ];
        expect(others, [c]);
      }
    });

    test('lists every triple on a table', () {
      final table = [
        cardOf(0, 0, 0, 0),
        cardOf(1, 1, 1, 1),
        5,
        cardOf(2, 2, 2, 2),
      ];

      expect(triplesIn(table), [(0, 1, 3)]);
      expect(triplesIn(_noTriple()), isEmpty);
    });
  });

  group('dealing', () {
    test('twelve cards on the table, the rest in the deck', () {
      final game = TriplesGame(random: Random(1));

      expect(game.table.length, greaterThanOrEqualTo(12));
      expect(game.table.length + game.deckLeft, 81);
      expect(triplesIn(game.table), isNotEmpty);
    });

    test('no triple on the table: three more are dealt', () {
      final game = TriplesGame(deck: _deck(_noTriple()));

      expect(game.table.length, greaterThan(12));
      expect(game.extraDeals, greaterThan(0));
      expect(triplesIn(game.table), isNotEmpty);
      expect(game.table.take(12), _noTriple());
    });
  });

  group('playing', () {
    test('a third pick is judged at once', () {
      final game = TriplesGame(random: Random(2));
      final (i, j, k) = triplesIn(game.table).first;

      expect(game.tap(i), TapResult.selected);
      expect(game.tap(j), TapResult.selected);
      expect(game.tap(k), TapResult.found);
      expect(game.found, 1);
      expect(game.picked, isEmpty);
    });

    test('tapping a picked card unpicks it', () {
      final game = TriplesGame(random: Random(2));

      game.tap(0);
      expect(game.tap(0), TapResult.deselected);
      expect(game.picked, isEmpty);
    });

    test('a miss is counted, with the reason, and nothing is taken', () {
      final game = TriplesGame(random: Random(3));
      final table = game.table;
      final (a, b, c) = () {
        for (var i = 0; i < table.length; i++) {
          for (var j = i + 1; j < table.length; j++) {
            for (var k = j + 1; k < table.length; k++) {
              if (!isTriple(table[i], table[j], table[k])) return (i, j, k);
            }
          }
        }
        throw StateError('no miss');
      }();

      game
        ..tap(a)
        ..tap(b);
      expect(game.tap(c), TapResult.missed);
      expect(game.misses, 1);
      expect(game.lastBroken, brokenFeatures(table[a], table[b], table[c]));
      expect(game.table, table);
    });

    test('on a full table a found triple is replaced in place', () {
      final game = TriplesGame(random: Random(4));
      final before = game.table;
      final (i, j, k) = triplesIn(before).first;

      game
        ..tap(i)
        ..tap(j)
        ..tap(k);

      expect(game.table.length, 12);
      for (var x = 0; x < 12; x++) {
        if (x == i || x == j || x == k) continue;
        expect(game.table[x], before[x], reason: 'cards stay put');
      }
    });

    test('a table grown past twelve shrinks back after a find', () {
      final game = TriplesGame(deck: _deck(_noTriple()));
      final size = game.table.length;
      final (i, j, k) = triplesIn(game.table).first;

      game
        ..tap(i)
        ..tap(j)
        ..tap(k);

      expect(game.table.length, lessThan(size));
      expect(game.table.length, greaterThanOrEqualTo(12));
    });

    test('playing through always ends, every card accounted for', () {
      for (var seed = 0; seed < 30; seed++) {
        final game = TriplesGame(random: Random(seed));
        var guard = 0;
        while (!game.isOver) {
          final (i, j, k) = triplesIn(game.table).first;
          game
            ..tap(i)
            ..tap(j)
            ..tap(k);
          expect(game.table.length, lessThanOrEqualTo(21));
          expect(++guard, lessThanOrEqualTo(27));
        }
        expect(game.deckLeft, 0);
        expect(triplesIn(game.table), isEmpty);
        expect(game.table.length, lessThanOrEqualTo(20));
        expect(game.found * 3 + game.table.length, 81);
      }
    });

    test('once over, taps do nothing', () {
      final game = TriplesGame(random: Random(6));
      while (!game.isOver) {
        final (i, j, k) = triplesIn(game.table).first;
        game
          ..tap(i)
          ..tap(j)
          ..tap(k);
      }

      expect(game.tap(0), TapResult.ignored);
      expect(game.hint(), isNull);
    });

    test('a tap off the table is ignored', () {
      final game = TriplesGame(random: Random(6));

      expect(game.tap(-1), TapResult.ignored);
      expect(game.tap(game.table.length), TapResult.ignored);
    });
  });

  group('hints', () {
    test('a hint picks two cards whose third is on the table', () {
      final game = TriplesGame(random: Random(7));
      game.tap(0);

      final [a, b] = game.hint()!;
      expect(game.picked, [a, b]);
      final third = completeTriple(game.table[a], game.table[b]);
      final k = game.table.indexOf(third);
      expect(k, greaterThanOrEqualTo(0));
      expect(game.tap(k), TapResult.found);
    });
  });
}
