import 'package:flutter_test/flutter_test.dart';

// ── Re-implemented logic ──────────────────────────────────────────────────────

bool isRed(int suit) => suit == 1 || suit == 2; // 1=hearts, 2=diamonds

class Card {
  final int suit; // 0=spades 1=hearts 2=diamonds 3=clubs
  final int rank; // 0=A … 12=K
  const Card(this.suit, this.rank);
  bool get red => isRed(suit);
}

/// Can [card] be placed on the foundation for [suit]?
/// [topRank] is −1 if foundation is empty.
bool canPlaceOnFoundation(Card card, int topRank) {
  return card.rank == topRank + 1;
}

/// Can [card] be placed on top of [col] in the FreeCell tableau?
bool canPlaceOnTableau(Card card, List<Card> col) {
  if (col.isEmpty) return true; // any card on empty column
  final top = col.last;
  return card.rank == top.rank - 1 && card.red != top.red;
}

/// Win condition: all four foundations have top rank == 12 (King).
bool isWon(List<int> foundations) => foundations.every((r) => r == 12);

// ── Tests ─────────────────────────────────────────────────────────────────────

void main() {
  group('FreeCell – canPlaceOnFoundation', () {
    test('Ace (rank 0) can start an empty foundation (topRank == -1)', () {
      final ace = Card(0, 0);
      expect(canPlaceOnFoundation(ace, -1), isTrue);
    });

    test('2 goes on Ace (topRank == 0)', () {
      final two = Card(0, 1);
      expect(canPlaceOnFoundation(two, 0), isTrue);
    });

    test('non-sequential card is rejected', () {
      final three = Card(0, 2);
      expect(canPlaceOnFoundation(three, 0), isFalse); // expected 2
    });

    test('King completes foundation (topRank == 11)', () {
      final king = Card(0, 12);
      expect(canPlaceOnFoundation(king, 11), isTrue);
    });

    test('card one below top is rejected', () {
      final ace = Card(0, 0);
      expect(canPlaceOnFoundation(ace, 1), isFalse);
    });
  });

  group('FreeCell – canPlaceOnTableau', () {
    test('any card can go on an empty column', () {
      expect(canPlaceOnTableau(Card(0, 5), []), isTrue);
      expect(canPlaceOnTableau(Card(1, 12), []), isTrue);
    });

    test('red card of one rank lower goes on black card', () {
      final blackQ = Card(0, 11); // spades Queen (black)
      final redJ = Card(1, 10);   // hearts Jack (red)
      expect(canPlaceOnTableau(redJ, [blackQ]), isTrue);
    });

    test('same-color card is rejected', () {
      final blackQ = Card(3, 11); // clubs
      final blackJ = Card(0, 10); // spades
      expect(canPlaceOnTableau(blackJ, [blackQ]), isFalse);
    });

    test('card of wrong rank is rejected', () {
      final blackQ = Card(0, 11);
      final redT = Card(1, 9); // 10 — skips one rank
      expect(canPlaceOnTableau(redT, [blackQ]), isFalse);
    });

    test('black card on red card is valid', () {
      final redK = Card(1, 12); // hearts King (red)
      final blackQ = Card(0, 11); // spades Queen (black)
      expect(canPlaceOnTableau(blackQ, [redK]), isTrue);
    });
  });

  group('FreeCell – isWon', () {
    test('all foundations at 12 signals win', () {
      expect(isWon([12, 12, 12, 12]), isTrue);
    });

    test('one foundation below 12 is not won', () {
      expect(isWon([12, 12, 11, 12]), isFalse);
    });

    test('all empty foundations (-1) is not won', () {
      expect(isWon([-1, -1, -1, -1]), isFalse);
    });

    test('mixed state is not won', () {
      expect(isWon([5, 12, 12, 12]), isFalse);
    });
  });
}
