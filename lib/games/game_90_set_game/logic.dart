/// Pure Triples logic — no Flutter dependencies.
///
/// Each of the 81 cards has four features — count, colour, shape and fill
/// — each taking one of three values; every combination appears once.
/// Three cards make a triple when, feature by feature, they are all the
/// same or all different. Find triples until the deck runs out.
///
/// The version this replaces refilled the table after every find, so once
/// three extra cards had been dealt the table never shrank back to twelve:
/// in 64% of 2,000 simulated games it stayed larger after a find, reaching
/// 18. When the deck ran out on a table with no triple it was stuck with
/// no end (1 game in 2,000). Its "striped" fill was the solid colour made
/// paler, and it counted wins, not a best.
library;

import 'dart:math';

/// The four features, in the order they are read from a card.
enum Feature { count, colour, shape, fill }

/// A card, 0–80: its features are its base-3 digits.
typedef TripleCard = int;

/// The value (0–2) of [feature] on [card].
int featureOf(TripleCard card, Feature feature) {
  var v = card;
  for (var i = 0; i < feature.index; i++) {
    v ~/= 3;
  }
  return v % 3;
}

/// The card with these feature values.
TripleCard cardOf(int count, int colour, int shape, int fill) =>
    count + 3 * colour + 9 * shape + 27 * fill;

/// Whether three cards form a triple.
bool isTriple(TripleCard a, TripleCard b, TripleCard c) {
  if (a == b || b == c || a == c) return false;
  for (final f in Feature.values) {
    if ((featureOf(a, f) + featureOf(b, f) + featureOf(c, f)) % 3 != 0) {
      return false;
    }
  }
  return true;
}

/// The features on which three cards are neither all the same nor all
/// different: why they are not a triple.
List<Feature> brokenFeatures(TripleCard a, TripleCard b, TripleCard c) => [
  for (final f in Feature.values)
    if ((featureOf(a, f) + featureOf(b, f) + featureOf(c, f)) % 3 != 0) f,
];

/// The one card that makes a triple with [a] and [b].
TripleCard completeTriple(TripleCard a, TripleCard b) {
  var card = 0, place = 1;
  for (final f in Feature.values) {
    final x = featureOf(a, f), y = featureOf(b, f);
    card += ((6 - x - y) % 3) * place;
    place *= 3;
  }
  return card;
}

/// Every triple among [table], as positions in it.
List<(int, int, int)> triplesIn(List<TripleCard> table) {
  final at = {for (var i = 0; i < table.length; i++) table[i]: i};
  final out = <(int, int, int)>[];
  for (var i = 0; i < table.length; i++) {
    for (var j = i + 1; j < table.length; j++) {
      final k = at[completeTriple(table[i], table[j])];
      if (k != null && k > j) out.add((i, j, k));
    }
  }
  return out;
}

/// What a tap on a card did.
enum TapResult { selected, deselected, found, missed, ignored }

/// A game of Triples: the deck, the cards on the table, and the cards
/// picked so far.
class TriplesGame {
  /// The table holds this many cards unless no triple is among them.
  static const int tableSize = 12;

  final List<TripleCard> _deck;
  final List<TripleCard> _table = [];
  final List<int> _picked = [];
  final Random _random;

  int found = 0;
  int misses = 0;

  /// Times extra cards were dealt because no triple was on the table.
  int extraDeals = 0;

  /// Why the last miss was not a triple.
  List<Feature> lastBroken = const [];

  /// Deals from a shuffled full deck, or from [deck] (top card last).
  TriplesGame({Random? random, List<TripleCard>? deck})
    : _random = random ?? Random(),
      _deck = deck != null
          ? List.of(deck)
          : (List.generate(81, (i) => i)..shuffle(random)) {
    _fill();
  }

  List<TripleCard> get table => List.unmodifiable(_table);
  List<int> get picked => List.unmodifiable(_picked);
  int get deckLeft => _deck.length;

  /// No cards left to deal and no triple on the table.
  bool get isOver => _deck.isEmpty && triplesIn(_table).isEmpty;

  void _deal(int n) {
    for (var i = 0; i < n && _deck.isNotEmpty; i++) {
      _table.add(_deck.removeLast());
    }
  }

  /// Tops the table up to [tableSize], then deals three more at a time
  /// while it holds no triple and cards remain.
  void _fill() {
    _deal(tableSize - _table.length);
    while (_deck.isNotEmpty && triplesIn(_table).isEmpty) {
      _deal(3);
      extraDeals++;
    }
  }

  /// Picks or unpicks the card at [index]; a third pick is judged at once.
  TapResult tap(int index) {
    if (isOver || index < 0 || index >= _table.length) {
      return TapResult.ignored;
    }
    if (_picked.remove(index)) return TapResult.deselected;
    _picked.add(index);
    if (_picked.length < 3) return TapResult.selected;

    final [a, b, c] = _picked.map((i) => _table[i]).toList();
    final hit = isTriple(a, b, c);
    if (hit) {
      found++;
      _take(List.of(_picked));
    } else {
      misses++;
      lastBroken = brokenFeatures(a, b, c);
    }
    _picked.clear();
    return hit ? TapResult.found : TapResult.missed;
  }

  /// Takes a found triple off the table. On a full table its places are
  /// refilled from the deck, so cards stay where they are; on a table
  /// that grew past [tableSize] the places close up instead.
  void _take(List<int> positions) {
    if (_table.length > tableSize || _deck.isEmpty) {
      positions.sort((x, y) => y.compareTo(x));
      for (final i in positions) {
        _table.removeAt(i);
      }
    } else {
      for (final i in positions) {
        _table[i] = _deck.removeLast();
      }
    }
    _fill();
  }

  /// Picks two cards of a triple on the table, leaving the third to find.
  /// Returns them, or null when the game is over.
  List<int>? hint() {
    final all = triplesIn(_table);
    if (all.isEmpty) return null;
    final (i, j, _) = all[_random.nextInt(all.length)];
    _picked
      ..clear()
      ..addAll([i, j]);
    return [i, j];
  }
}
