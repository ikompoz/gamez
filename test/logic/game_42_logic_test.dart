import 'package:flutter_test/flutter_test.dart';

// ── Re-implemented logic ──────────────────────────────────────────────────────

enum Suit { spades, hearts, diamonds, clubs }

bool suitIsRed(Suit s) => s == Suit.hearts || s == Suit.diamonds;

class Card {
  final Suit suit;
  final int rankIndex; // 0=Ace, 12=King
  bool faceUp;
  Card(this.suit, this.rankIndex, {this.faceUp = true});
}

/// Can [card] be placed on [foundationIndex] (0=spades,1=hearts,2=diamonds,3=clubs)?
/// [pile] is the current foundation pile.
bool canPlaceOnFoundation(Card card, int foundationIndex, List<Card> pile) {
  final suit = Suit.values[foundationIndex];
  if (card.suit != suit) return false;
  if (pile.isEmpty) return card.rankIndex == 0; // Ace starts
  return card.rankIndex == pile.last.rankIndex + 1;
}

/// Can [card] be placed on a tableau [column]?
bool canPlaceOnTableau(Card card, List<Card> column) {
  if (column.isEmpty) return card.rankIndex == 12; // King on empty
  final top = column.last;
  if (!top.faceUp) return false;
  return suitIsRed(card.suit) != suitIsRed(top.suit) &&
      card.rankIndex == top.rankIndex - 1;
}

/// Checks win: total cards across 4 foundations == 52.
bool checkWin(List<List<Card>> foundations) {
  final total = foundations.fold<int>(0, (sum, f) => sum + f.length);
  return total == 52;
}

// ── Tests ─────────────────────────────────────────────────────────────────────

void main() {
  group('Solitaire – canPlaceOnFoundation', () {
    test('Ace can start an empty foundation of the matching suit', () {
      final ace = Card(Suit.spades, 0);
      expect(canPlaceOnFoundation(ace, 0, []), isTrue);
    });

    test('Ace cannot start a foundation of the wrong suit', () {
      final ace = Card(Suit.hearts, 0);
      expect(canPlaceOnFoundation(ace, 0, []), isFalse); // index 0 = spades
    });

    test('2 of spades goes on Ace of spades foundation', () {
      final ace = Card(Suit.spades, 0);
      final two = Card(Suit.spades, 1);
      expect(canPlaceOnFoundation(two, 0, [ace]), isTrue);
    });

    test('non-sequential card rejected from foundation', () {
      final ace = Card(Suit.spades, 0);
      final three = Card(Suit.spades, 2);
      expect(canPlaceOnFoundation(three, 0, [ace]), isFalse);
    });

    test('King completes a full foundation pile', () {
      final pile = List.generate(12, (i) => Card(Suit.spades, i));
      final king = Card(Suit.spades, 12);
      expect(canPlaceOnFoundation(king, 0, pile), isTrue);
    });
  });

  group('Solitaire – canPlaceOnTableau', () {
    test('King can be placed on empty column', () {
      final king = Card(Suit.spades, 12);
      expect(canPlaceOnTableau(king, []), isTrue);
    });

    test('non-King cannot be placed on empty column', () {
      final queen = Card(Suit.spades, 11);
      expect(canPlaceOnTableau(queen, []), isFalse);
    });

    test('red card goes on black card of one rank higher', () {
      final blackQ = Card(Suit.spades, 11); // black Queen
      final redJ = Card(Suit.hearts, 10);   // red Jack
      expect(canPlaceOnTableau(redJ, [blackQ]), isTrue);
    });

    test('same-color card is rejected', () {
      final blackQ = Card(Suit.spades, 11);
      final blackJ = Card(Suit.clubs, 10);
      expect(canPlaceOnTableau(blackJ, [blackQ]), isFalse);
    });

    test('card on face-down top is rejected', () {
      final top = Card(Suit.spades, 11, faceUp: false);
      final card = Card(Suit.hearts, 10);
      expect(canPlaceOnTableau(card, [top]), isFalse);
    });

    test('wrong rank difference is rejected', () {
      final blackK = Card(Suit.spades, 12);
      final redJ = Card(Suit.hearts, 10); // skip Queen
      expect(canPlaceOnTableau(redJ, [blackK]), isFalse);
    });
  });

  group('Solitaire – checkWin', () {
    test('52 cards spread across 4 foundations signals win', () {
      final foundations = List.generate(
          4, (s) => List.generate(13, (r) => Card(Suit.values[s], r)));
      expect(checkWin(foundations), isTrue);
    });

    test('51 cards does not signal win', () {
      final foundations = List.generate(
          4, (s) => List.generate(13, (r) => Card(Suit.values[s], r)));
      foundations[3].removeLast();
      expect(checkWin(foundations), isFalse);
    });

    test('empty foundations do not signal win', () {
      final foundations = List.generate(4, (_) => <Card>[]);
      expect(checkWin(foundations), isFalse);
    });
  });
}
