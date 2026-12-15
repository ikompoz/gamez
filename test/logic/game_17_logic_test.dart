// Tests for Memory Match — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_17_memory_match/logic.dart';

/// Finds the two indices holding the same symbol.
(int, int) _pairOf(MemoryGame game, int symbol) {
  final matches = [
    for (var i = 0; i < game.cards.length; i++)
      if (game.cardAt(i).symbol == symbol) i,
  ];
  expect(matches, hasLength(2), reason: 'symbol $symbol should appear twice');
  return (matches[0], matches[1]);
}

/// Finds two indices holding different symbols.
(int, int) _mismatchIn(MemoryGame game) {
  final first = 0;
  final other = List.generate(
    game.cards.length,
    (i) => i,
  ).firstWhere((i) => game.cardAt(i).symbol != game.cardAt(first).symbol);
  return (first, other);
}

/// Plays the board to completion by matching every pair in turn.
void _solve(MemoryGame game) {
  for (var symbol = 0; symbol < game.pairCount; symbol++) {
    final (a, b) = _pairOf(game, symbol);
    game.flip(a);
    game.flip(b);
  }
}

void main() {
  group('dealing', () {
    test('deals the right number of cards for each level', () {
      for (final level in MemoryLevel.values) {
        final game = MemoryGame(level: level, random: Random(1));
        expect(
          game.cards,
          hasLength(level.cardCount),
          reason: '${level.name} board',
        );
      }
    });

    test('every level holds an even number of cards', () {
      // An odd board would leave one card that can never be matched.
      for (final level in MemoryLevel.values) {
        expect(level.cardCount.isEven, isTrue, reason: level.name);
      }
    });

    test('each symbol appears exactly twice', () {
      for (final level in MemoryLevel.values) {
        final game = MemoryGame(level: level, random: Random(2));
        final counts = <int, int>{};
        for (final card in game.cards) {
          counts[card.symbol] = (counts[card.symbol] ?? 0) + 1;
        }

        expect(counts, hasLength(level.pairCount));
        expect(
          counts.values.every((c) => c == 2),
          isTrue,
          reason: '${level.name} has an unpaired symbol',
        );
      }
    });

    test('all cards start face down and unmatched', () {
      final game = MemoryGame(random: Random(3));

      expect(game.cards.every((c) => !c.faceUp && !c.matched), isTrue);
      expect(game.cards.every((c) => !c.isRevealed), isTrue);
    });

    test('starts with no moves and no pairs', () {
      final game = MemoryGame(random: Random(3));

      expect(game.moves, 0);
      expect(game.pairsFound, 0);
      expect(game.isWon, isFalse);
    });

    test('is deterministic for a given seed', () {
      final a = MemoryGame(random: Random(11)).cards.map((c) => c.symbol);
      final b = MemoryGame(random: Random(11)).cards.map((c) => c.symbol);

      expect(a, b);
    });

    test('different seeds shuffle differently', () {
      final layouts = <String>{};
      for (var seed = 0; seed < 10; seed++) {
        layouts.add(
          MemoryGame(random: Random(seed)).cards.map((c) => c.symbol).join(),
        );
      }

      expect(layouts.length, greaterThan(5));
    });

    test('cards cannot be added through the getter', () {
      final game = MemoryGame(random: Random(1));

      expect(
        () => game.cards.add(MemoryCard(symbol: 0)),
        throwsUnsupportedError,
      );
    });
  });

  group('flipping', () {
    test('the first flip turns one card up', () {
      final game = MemoryGame.fromSymbols([0, 1, 0, 1]);

      expect(game.flip(0), FlipResult.firstCard);
      expect(game.cardAt(0).faceUp, isTrue);
      expect(game.pending, [0]);
    });

    test('the first flip does not count a move', () {
      // A move is a completed pair-turn, which is what players compare.
      final game = MemoryGame.fromSymbols([0, 1, 0, 1]);
      game.flip(0);

      expect(game.moves, 0);
    });

    test('a matching second flip marks both cards', () {
      final game = MemoryGame.fromSymbols([0, 1, 0, 1]);
      game.flip(0);

      expect(game.flip(2), FlipResult.matched);
      expect(game.cardAt(0).matched, isTrue);
      expect(game.cardAt(2).matched, isTrue);
      expect(game.pairsFound, 1);
      expect(game.moves, 1);
    });

    test('a matching pair clears immediately', () {
      // Matched cards need no resolve step — they stay up.
      final game = MemoryGame.fromSymbols([0, 1, 0, 1]);
      game.flip(0);
      game.flip(2);

      expect(game.pending, isEmpty);
      expect(game.isResolving, isFalse);
    });

    test('a mismatched second flip leaves both showing', () {
      final game = MemoryGame.fromSymbols([0, 1, 0, 1]);
      game.flip(0);

      expect(game.flip(1), FlipResult.mismatched);
      expect(game.cardAt(0).faceUp, isTrue);
      expect(game.cardAt(1).faceUp, isTrue);
      expect(game.isResolving, isTrue);
      expect(game.moves, 1, reason: 'a wrong guess still costs a move');
    });

    test('flipping an already face-up card is ignored', () {
      final game = MemoryGame.fromSymbols([0, 1, 0, 1]);
      game.flip(0);

      expect(game.flip(0), FlipResult.ignored);
      expect(game.pending, [0], reason: 'it must not pair with itself');
    });

    test('flipping a matched card is ignored', () {
      final game = MemoryGame.fromSymbols([0, 1, 0, 1]);
      game.flip(0);
      game.flip(2);

      expect(game.flip(0), FlipResult.ignored);
      expect(game.moves, 1);
    });

    test('a third flip is refused while two are pending', () {
      // Otherwise a fast tapper turns a third card and loses the pair.
      final game = MemoryGame.fromSymbols([0, 1, 0, 1]);
      game.flip(0);
      game.flip(1);

      expect(game.flip(2), FlipResult.ignored);
      expect(game.cardAt(2).faceUp, isFalse);
    });

    test('out-of-range flips are refused', () {
      final game = MemoryGame.fromSymbols([0, 1, 0, 1]);

      expect(game.flip(-1), FlipResult.ignored);
      expect(game.flip(99), FlipResult.ignored);
      expect(game.moves, 0);
    });
  });

  group('resolving', () {
    test('turns mismatched cards back over', () {
      final game = MemoryGame.fromSymbols([0, 1, 0, 1]);
      game.flip(0);
      game.flip(1);

      expect(game.resolve(), isTrue);
      expect(game.cardAt(0).faceUp, isFalse);
      expect(game.cardAt(1).faceUp, isFalse);
      expect(game.pending, isEmpty);
    });

    test('resolving frees the board for the next pair', () {
      final game = MemoryGame.fromSymbols([0, 1, 0, 1]);
      game.flip(0);
      game.flip(1);
      game.resolve();

      expect(game.flip(2), FlipResult.firstCard);
    });

    test('resolving with nothing pending is a no-op', () {
      // A late timer must not corrupt the board.
      final game = MemoryGame.fromSymbols([0, 1, 0, 1]);

      expect(game.resolve(), isFalse);
      expect(game.cards.every((c) => !c.faceUp), isTrue);
    });

    test('resolving never hides a matched card', () {
      final game = MemoryGame.fromSymbols([0, 0, 1, 1]);
      game.flip(0);
      game.flip(1);
      game.resolve();

      expect(game.cardAt(0).matched, isTrue);
      expect(game.cardAt(0).isRevealed, isTrue);
    });

    test('a single pending card is not resolvable', () {
      final game = MemoryGame.fromSymbols([0, 1, 0, 1]);
      game.flip(0);

      expect(game.resolve(), isFalse);
      expect(game.cardAt(0).faceUp, isTrue, reason: 'it stays up');
    });
  });

  group('winning', () {
    test('matching every pair wins', () {
      final game = MemoryGame(random: Random(5));

      _solve(game);

      expect(game.isWon, isTrue);
      expect(game.pairsFound, game.pairCount);
    });

    test('a perfect game costs one move per pair', () {
      final game = MemoryGame(random: Random(5));

      _solve(game);

      expect(game.moves, game.pairCount);
    });

    test('is not won while one pair is outstanding', () {
      final game = MemoryGame(random: Random(5));
      for (var symbol = 0; symbol < game.pairCount - 1; symbol++) {
        final (a, b) = _pairOf(game, symbol);
        game.flip(a);
        game.flip(b);
      }

      expect(game.isWon, isFalse);
    });

    test('flips are refused once won', () {
      final game = MemoryGame(random: Random(5));
      _solve(game);

      expect(game.flip(0), FlipResult.ignored);
    });

    test('every level is winnable', () {
      for (final level in MemoryLevel.values) {
        final game = MemoryGame(level: level, random: Random(8));
        _solve(game);

        expect(game.isWon, isTrue, reason: '${level.name} board');
      }
    });

    test('a board of mismatched guesses still reaches a win', () {
      // Wrong guesses inflate the move count but must not block the win.
      final game = MemoryGame(random: Random(6));
      final (a, b) = _mismatchIn(game);
      game.flip(a);
      game.flip(b);
      game.resolve();

      _solve(game);

      expect(game.isWon, isTrue);
      expect(game.moves, game.pairCount + 1);
    });
  });

  group('restarting', () {
    test('newGame clears the board and counters', () {
      final game = MemoryGame(random: Random(4));
      _solve(game);

      game.newGame();

      expect(game.moves, 0);
      expect(game.pairsFound, 0);
      expect(game.isWon, isFalse);
      expect(game.cards.every((c) => !c.isRevealed), isTrue);
    });

    test('newGame drops pending cards', () {
      final game = MemoryGame(random: Random(4));
      final (a, b) = _mismatchIn(game);
      game.flip(a);
      game.flip(b);

      game.newGame();

      expect(game.pending, isEmpty);
      expect(game.isResolving, isFalse);
    });

    test('newGame reshuffles', () {
      final layouts = <String>{};
      final game = MemoryGame(random: Random(4));

      for (var i = 0; i < 8; i++) {
        layouts.add(game.cards.map((c) => c.symbol).join());
        game.newGame();
      }

      expect(layouts.length, greaterThan(4));
    });

    test('newGame keeps the chosen level', () {
      final game = MemoryGame(level: MemoryLevel.hard, random: Random(4));

      game.newGame();

      expect(game.cards, hasLength(MemoryLevel.hard.cardCount));
    });
  });
}
