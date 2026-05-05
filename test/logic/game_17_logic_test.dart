// Tests for Memory Match core logic.
import 'package:flutter_test/flutter_test.dart';

class Card {
  final String emoji;
  bool faceUp;
  bool matched;
  Card({required this.emoji}) : faceUp = false, matched = false;
}

bool checkMatch(List<Card> cards, int a, int b) {
  return cards[a].emoji == cards[b].emoji;
}

bool allMatched(List<Card> cards) => cards.every((c) => c.matched);

List<Card> makeDeck(List<String> emojis) {
  final deck = [...emojis, ...emojis];
  return deck.map((e) => Card(emoji: e)).toList();
}

void main() {
  group('MemoryMatch – checkMatch', () {
    test('same emoji returns true', () {
      final cards = makeDeck(['A', 'B']);
      // makeDeck(['A','B']) → [A, B, A, B]; positions 0 and 2 both = 'A'
      expect(checkMatch(cards, 0, 2), true);
    });

    test('different emoji returns false', () {
      final cards = makeDeck(['A', 'B']);
      // positions 0='A', 1='B' → different
      expect(checkMatch(cards, 0, 1), false);
    });
  });

  group('MemoryMatch – allMatched', () {
    test('returns false when no cards matched', () {
      final cards = makeDeck(['X', 'Y']);
      expect(allMatched(cards), false);
    });

    test('returns true when all matched', () {
      final cards = makeDeck(['X', 'Y']);
      for (final c in cards) { c.matched = true; }
      expect(allMatched(cards), true);
    });

    test('returns false with partial matches', () {
      final cards = makeDeck(['X', 'Y']);
      cards[0].matched = true;
      cards[1].matched = true;
      expect(allMatched(cards), false); // cards[2] and [3] not matched
    });
  });

  group('MemoryMatch – deck construction', () {
    test('deck has double the emoji count', () {
      const emojis = ['A', 'B', 'C', 'D'];
      final deck = makeDeck(emojis);
      expect(deck.length, emojis.length * 2);
    });

    test('each emoji appears exactly twice', () {
      const emojis = ['A', 'B'];
      final deck = makeDeck(emojis);
      final countA = deck.where((c) => c.emoji == 'A').length;
      final countB = deck.where((c) => c.emoji == 'B').length;
      expect(countA, 2);
      expect(countB, 2);
    });

    test('all cards start face-down and unmatched', () {
      final deck = makeDeck(['A', 'B', 'C']);
      expect(deck.every((c) => !c.faceUp && !c.matched), true);
    });

    test('8-emoji deck yields 16 cards', () {
      final emojis = List.generate(8, (i) => 'E$i');
      expect(makeDeck(emojis).length, 16);
    });
  });
}
