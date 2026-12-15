// Tests for Mahjong Solitaire — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_41_mahjong_solitaire/layout.dart';
import 'package:gamez/games/game_41_mahjong_solitaire/logic.dart';

/// Plays [game] by always taking the hint, and reports whether it cleared.
bool _playByHints(MahjongGame game) {
  var guard = 0;
  while (!game.isWon && guard++ < 200) {
    final pair = game.hint;
    if (pair == null) break;
    game.tapSlot(pair.$1);
    game.tapSlot(pair.$2);
  }
  return game.isWon;
}

void main() {
  group('the turtle layout', () {
    test('is 144 tiles in five layers', () {
      // The spec asks for the classic turtle. The shipped game was a flat
      // 8x8 grid of 64 tiles with no layers at all.
      expect(kTurtleLayout.tileCount, 144);
      expect(kTurtleLayout.layers, 5);
    });

    test('has an even tile count so every tile can be paired', () {
      expect(kTurtleLayout.tileCount.isEven, isTrue);
      expect(kSmallLayout.tileCount.isEven, isTrue);
    });

    test('no two tiles occupy the same space on a layer', () {
      final clashes = <String>[];

      for (var i = 0; i < kTurtleLayout.slots.length; i++) {
        for (var j = i + 1; j < kTurtleLayout.slots.length; j++) {
          final a = kTurtleLayout.slots[i];
          final b = kTurtleLayout.slots[j];
          if (a.layer != b.layer) continue;
          if ((a.x - b.x).abs() < 2 && (a.y - b.y).abs() < 2) {
            clashes.add('$a overlaps $b');
          }
        }
      }

      expect(clashes, isEmpty);
    });

    test('every raised tile rests on something', () {
      // A tile floating over a gap would be unreachable by the coverage
      // rule and would look wrong on screen.
      final floating = <String>[];

      for (final slot in kTurtleLayout.slots) {
        if (slot.layer == 0) continue;

        final supported = kTurtleLayout.slots.any(
          (other) =>
              other.layer == slot.layer - 1 &&
              (other.x - slot.x).abs() < 2 &&
              (other.y - slot.y).abs() < 2,
        );

        if (!supported) floating.add('$slot');
      }

      expect(floating, isEmpty);
    });

    test('reports its own extent', () {
      expect(kTurtleLayout.width, greaterThan(0));
      expect(kTurtleLayout.height, greaterThan(0));
      expect(kTurtleLayout.name, isNotEmpty);
    });
  });

  group('the tile set', () {
    test('covers the standard suits and honours', () {
      final suits = kMahjongKinds.map((k) => k.suit).toSet();

      expect(suits, containsAll(TileSuit.values));
      expect(
        kMahjongKinds.where((k) => k.suit == TileSuit.circles),
        hasLength(9),
      );
      expect(
        kMahjongKinds.where((k) => k.suit == TileSuit.winds),
        hasLength(4),
      );
      expect(
        kMahjongKinds.where((k) => k.suit == TileSuit.dragons),
        hasLength(3),
      );
    });

    test('every kind has a distinct id and a symbol', () {
      final ids = kMahjongKinds.map((k) => k.id).toSet();

      expect(ids, hasLength(kMahjongKinds.length));
      for (final kind in kMahjongKinds) {
        expect(kind.symbol, isNotEmpty, reason: kind.id);
      }
    });

    test('identical kinds match', () {
      const a = TileKind(id: 'c1', symbol: '①', suit: TileSuit.circles);
      const b = TileKind(id: 'c1', symbol: '①', suit: TileSuit.circles);

      expect(a.matches(b), isTrue);
    });

    test('different kinds do not match', () {
      const a = TileKind(id: 'c1', symbol: '①', suit: TileSuit.circles);
      const b = TileKind(id: 'c2', symbol: '②', suit: TileSuit.circles);

      expect(a.matches(b), isFalse);
    });

    test('any flower matches any other flower', () {
      // The standard exception to "match the identical tile".
      final flowers = kMahjongKinds
          .where((k) => k.suit == TileSuit.flowers)
          .toList();

      expect(flowers.length, greaterThan(1));
      expect(flowers.first.matches(flowers.last), isTrue);
      expect(flowers.first.id, isNot(flowers.last.id));
    });

    test('any season matches any other season', () {
      final seasons = kMahjongKinds
          .where((k) => k.suit == TileSuit.seasons)
          .toList();

      expect(seasons.length, greaterThan(1));
      expect(seasons.first.matches(seasons.last), isTrue);
    });

    test('a flower does not match a season', () {
      final flower = kMahjongKinds.firstWhere(
        (k) => k.suit == TileSuit.flowers,
      );
      final season = kMahjongKinds.firstWhere(
        (k) => k.suit == TileSuit.seasons,
      );

      expect(flower.matches(season), isFalse);
    });
  });

  group('the deal', () {
    test('fills every slot of the layout', () {
      final game = MahjongGame(random: Random(1));

      expect(game.remaining, kTurtleLayout.tileCount);
      expect(game.totalTiles, kTurtleLayout.tileCount);
      expect(game.tiles, hasLength(kTurtleLayout.tileCount));
    });

    test('is winnable, every time', () {
      // The whole point of this migration. The shipped game dealt at
      // random: measured over 500 deals, only 25 could be finished and
      // the rest stranded a median of 58 of the 64 tiles.
      //
      // Being "built to be solvable" is not enough — an earlier version
      // of this construction still failed 7 boards in 100. The deal is
      // now checked by replaying its own solution before the player sees
      // it, and rebuilt if that fails.
      for (var seed = 0; seed < 12; seed++) {
        final game = MahjongGame(random: Random(seed));

        for (final (a, b) in game.solutionOrder) {
          expect(
            game.isFree(a),
            isTrue,
            reason: 'seed $seed: slot $a should be free',
          );
          expect(
            game.isFree(b),
            isTrue,
            reason: 'seed $seed: slot $b should be free',
          );

          game.tapSlot(a);
          game.tapSlot(b);
        }

        expect(game.isWon, isTrue, reason: 'seed $seed did not clear');
      }
    });

    test('following the hint always clears the board', () {
      for (var seed = 0; seed < 8; seed++) {
        final game = MahjongGame(random: Random(seed));

        expect(_playByHints(game), isTrue, reason: 'seed $seed');
      }
    });

    test('the solution names every tile exactly once', () {
      final game = MahjongGame(random: Random(2));
      final named = <int>[];

      for (final (a, b) in game.solutionOrder) {
        named
          ..add(a)
          ..add(b);
      }

      expect(
        named.toSet(),
        hasLength(named.length),
        reason: 'a slot appears twice',
      );
      expect(named, hasLength(game.totalTiles));
    });

    test('every pair in the solution is a legal match', () {
      final game = MahjongGame(random: Random(4));

      for (final (a, b) in game.solutionOrder) {
        final first = game.tileAt(a)!;
        final second = game.tileAt(b)!;

        expect(
          first.kind.matches(second.kind),
          isTrue,
          reason: '${first.kind.id} does not match ${second.kind.id}',
        );
      }
    });

    test('different seeds deal different boards', () {
      final a = MahjongGame(random: Random(1));
      final b = MahjongGame(random: Random(2));

      final kindsA = a.tiles.map((t) => t.kind.id).join();
      final kindsB = b.tiles.map((t) => t.kind.id).join();

      expect(kindsA, isNot(kindsB));
    });

    test('a small layout works too', () {
      final game = MahjongGame(layout: kSmallLayout, random: Random(1));

      expect(game.remaining, kSmallLayout.tileCount);
      expect(_playByHints(game), isTrue);
    });
  });

  group('freeing tiles', () {
    test('a tile under another is not free', () {
      final game = MahjongGame(random: Random(1));

      // The capstone is the only tile on the top layer, so whatever sits
      // beneath it must be covered.
      final top = kTurtleLayout.slots.asMap().entries.firstWhere(
        (e) => e.value.layer == kTurtleLayout.layers - 1,
      );

      expect(game.isFree(top.key), isTrue, reason: 'nothing is above it');

      final beneath = kTurtleLayout.slots.asMap().entries.firstWhere(
        (e) =>
            e.value.layer == top.value.layer - 1 &&
            (e.value.x - top.value.x).abs() < 2 &&
            (e.value.y - top.value.y).abs() < 2,
      );

      expect(game.isFree(beneath.key), isFalse);
    });

    test('a tile walled in on both sides is not free', () {
      final game = MahjongGame(random: Random(1));

      // The bottom row of the shell, left to right.
      final row =
          kTurtleLayout.slots
              .asMap()
              .entries
              .where((e) => e.value.layer == 0 && e.value.y == 0)
              .toList()
            ..sort((a, b) => a.value.x.compareTo(b.value.x));

      expect(row.length, greaterThan(2));
      expect(game.isFree(row.first.key), isTrue, reason: 'left end');
      expect(game.isFree(row.last.key), isTrue, reason: 'right end');
      expect(game.isFree(row[1].key), isFalse, reason: 'walled in');
    });

    test('a fresh board has free tiles and available pairs', () {
      final game = MahjongGame(random: Random(1));

      expect(game.freeSlots, isNotEmpty);
      expect(game.availablePairs, isNotEmpty);
    });

    test('an empty slot is never free', () {
      final game = MahjongGame(random: Random(1));
      final pair = game.hint!;

      game.tapSlot(pair.$1);
      game.tapSlot(pair.$2);

      expect(game.isFree(pair.$1), isFalse);
      expect(game.tileAt(pair.$1), isNull);
    });
  });

  group('matching', () {
    test('the first tap selects', () {
      final game = MahjongGame(random: Random(1));
      final slot = game.freeSlots.first;

      expect(game.tapSlot(slot), isFalse, reason: 'nothing removed yet');
      expect(game.selectedSlot, slot);
    });

    test('tapping the selection again clears it', () {
      final game = MahjongGame(random: Random(1));
      final slot = game.freeSlots.first;

      game.tapSlot(slot);
      game.tapSlot(slot);

      expect(game.selectedSlot, isNull);
    });

    test('a matching pair is removed', () {
      final game = MahjongGame(random: Random(1));
      final pair = game.hint!;

      game.tapSlot(pair.$1);
      expect(game.tapSlot(pair.$2), isTrue);

      expect(game.tileAt(pair.$1), isNull);
      expect(game.tileAt(pair.$2), isNull);
      expect(game.remaining, game.totalTiles - 2);
      expect(game.matchesMade, 1);
      expect(game.selectedSlot, isNull);
    });

    test('a mismatched tap re-selects rather than clearing', () {
      final game = MahjongGame(random: Random(1));

      final free = game.freeSlots;
      final first = free.first;
      final other = free.firstWhere(
        (slot) =>
            slot != first &&
            !game.tileAt(slot)!.kind.matches(game.tileAt(first)!.kind),
        orElse: () => first,
      );

      expect(
        other,
        isNot(first),
        reason: 'the deal should offer a non-matching free tile',
      );

      game.tapSlot(first);
      expect(game.tapSlot(other), isFalse);

      expect(
        game.selectedSlot,
        other,
        reason: 'changing your mind should pick the new tile',
      );
      expect(game.remaining, game.totalTiles);
    });

    test('a covered tile cannot be tapped', () {
      final game = MahjongGame(random: Random(1));

      final blocked = List.generate(
        game.totalTiles,
        (i) => i,
      ).firstWhere((slot) => !game.isFree(slot));

      expect(game.tapSlot(blocked), isFalse);
      expect(game.selectedSlot, isNull);
    });

    test('clearSelection puts the tile down', () {
      final game = MahjongGame(random: Random(1));
      game.tapSlot(game.freeSlots.first);

      game.clearSelection();

      expect(game.selectedSlot, isNull);
    });
  });

  group('undo', () {
    test('puts the last pair back', () {
      final game = MahjongGame(random: Random(1));
      final pair = game.hint!;

      game.tapSlot(pair.$1);
      game.tapSlot(pair.$2);
      expect(game.canUndo, isTrue);

      expect(game.undo(), isTrue);

      expect(game.remaining, game.totalTiles);
      expect(game.tileAt(pair.$1), isNotNull);
      expect(game.matchesMade, 0);
      expect(game.canUndo, isFalse);
    });

    test('a fresh board has nothing to undo', () {
      final game = MahjongGame(random: Random(1));

      expect(game.canUndo, isFalse);
      expect(game.undo(), isFalse);
    });

    test('rescues a board played into a dead end', () {
      // A player can strand the board by taking a legal-but-wrong pair,
      // and once two tiles sit stacked on the same square no shuffle can
      // help — the slots are fixed and every arrangement of them is
      // unwinnable. Measured: 26 of 40 randomly-played boards reached a
      // dead end, and undo recovered all 26.
      final rng = Random(5);
      var deadEnds = 0;
      var rescued = 0;

      for (var seed = 0; seed < 10; seed++) {
        final game = MahjongGame(random: Random(seed));

        var guard = 0;
        while (!game.isOver && guard++ < 200) {
          final pairs = game.availablePairs;
          if (pairs.isEmpty) break;
          final pair = pairs[rng.nextInt(pairs.length)];
          game.tapSlot(pair.$1);
          game.tapSlot(pair.$2);
        }

        if (!game.isStuck) continue;
        deadEnds++;

        var steps = 0;
        while (game.isStuck && game.canUndo && steps++ < 10) {
          game.undo();
        }
        if (!game.isStuck) rescued++;
      }

      expect(deadEnds, greaterThan(0), reason: 'the check must have run');
      expect(rescued, deadEnds);
    });
  });

  group('shuffling', () {
    test('keeps the same tiles on the same slots', () {
      final game = MahjongGame(random: Random(1));
      final slotsBefore = game.remainingTiles.map((t) => t.slot).toSet();
      final countBefore = game.remaining;

      game.shuffle();

      expect(game.remaining, countBefore);
      expect(game.remainingTiles.map((t) => t.slot).toSet(), slotsBefore);
      expect(game.shufflesUsed, 1);
    });

    test('leaves the board playable', () {
      final game = MahjongGame(random: Random(1));

      game.shuffle();

      expect(game.availablePairs, isNotEmpty);
    });

    test('a shuffled board is still winnable', () {
      final game = MahjongGame(random: Random(3));
      game.shuffle();

      expect(_playByHints(game), isTrue);
    });

    test('shuffling an empty board does nothing', () {
      final game = MahjongGame(layout: kSmallLayout, random: Random(1));
      _playByHints(game);

      expect(game.remaining, 0);
      game.shuffle();

      expect(game.remaining, 0);
    });
  });

  group('finishing', () {
    test('clearing every tile wins', () {
      final game = MahjongGame(layout: kSmallLayout, random: Random(1));

      expect(_playByHints(game), isTrue);
      expect(game.isWon, isTrue);
      expect(game.isOver, isTrue);
      expect(game.remaining, 0);
      expect(game.matchesMade, kSmallLayout.tileCount ~/ 2);
    });

    test('a won board takes no more taps', () {
      final game = MahjongGame(layout: kSmallLayout, random: Random(1));
      _playByHints(game);

      expect(game.tapSlot(0), isFalse);
    });

    test('a running board is neither won nor stuck', () {
      final game = MahjongGame(random: Random(1));

      expect(game.isWon, isFalse);
      expect(game.isStuck, isFalse);
      expect(game.isOver, isFalse);
    });

    test('the hint is null once nothing can be taken', () {
      final game = MahjongGame(layout: kSmallLayout, random: Random(1));
      _playByHints(game);

      expect(game.hint, isNull);
    });
  });
}
