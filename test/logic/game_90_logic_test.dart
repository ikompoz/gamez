// Tests for Set Game logic.
import 'package:flutter_test/flutter_test.dart';

// A SET card has 4 attributes each 0-2.
// Three cards form a SET if for every attribute the values are all equal or all different.
bool isSet(List<int> a, List<int> b, List<int> c) {
  for (int i = 0; i < 4; i++) {
    final s = a[i] + b[i] + c[i];
    if (s % 3 != 0) { return false; }
  }
  return true;
}

bool hasSetOnTable(List<List<int>> hand) {
  for (int i = 0; i < hand.length; i++) {
    for (int j = i + 1; j < hand.length; j++) {
      for (int k = j + 1; k < hand.length; k++) {
        if (isSet(hand[i], hand[j], hand[k])) { return true; }
      }
    }
  }
  return false;
}

List<List<int>> buildDeck() {
  final deck = <List<int>>[];
  for (int a = 0; a < 3; a++) {
    for (int b = 0; b < 3; b++) {
      for (int c = 0; c < 3; c++) {
        for (int d = 0; d < 3; d++) {
          deck.add([a, b, c, d]);
        }
      }
    }
  }
  return deck;
}

void main() {
  group('SetGame – isSet', () {
    test('all same attributes form a SET', () {
      expect(isSet([0,0,0,0], [0,0,0,0], [0,0,0,0]), true);
    });

    test('all different attributes form a SET', () {
      expect(isSet([0,0,0,0], [1,1,1,1], [2,2,2,2]), true);
    });

    test('mixed valid: each attr all-same or all-diff', () {
      // attr0: 0,1,2 (all diff) attr1: 0,0,0 (all same) attr2: 1,1,1 attr3: 0,1,2
      expect(isSet([0,0,1,0], [1,0,1,1], [2,0,1,2]), true);
    });

    test('two same one different in one attr fails', () {
      // attr0: 0,0,1 → sum=1, not divisible by 3
      expect(isSet([0,0,0,0], [0,0,0,0], [1,0,0,0]), false);
    });

    test('known non-SET', () {
      expect(isSet([0,1,2,0], [0,1,2,1], [0,1,2,0]), false);
    });
  });

  group('SetGame – buildDeck', () {
    test('deck has 81 cards', () {
      expect(buildDeck().length, 81);
    });

    test('each card is unique', () {
      final deck = buildDeck();
      final set = deck.map((c) => c.join(',')).toSet();
      expect(set.length, 81);
    });
  });

  group('SetGame – hasSetOnTable', () {
    test('hand with a known SET returns true', () {
      final hand = [
        [0,0,0,0], [1,1,1,1], [2,2,2,2], // this is a SET
        [0,1,2,0], [1,2,0,1], [0,0,0,1],
      ];
      expect(hasSetOnTable(hand), true);
    });

    test('empty hand has no SET', () {
      expect(hasSetOnTable([]), false);
    });

    test('single card has no SET', () {
      expect(hasSetOnTable([[0,0,0,0]]), false);
    });

    test('hand of identical cards forms a SET', () {
      final hand = [[0,0,0,0], [0,0,0,0], [0,0,0,0]];
      expect(hasSetOnTable(hand), true);
    });
  });
}
