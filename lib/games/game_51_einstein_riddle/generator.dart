/// Generated Einstein's riddles — no Flutter dependencies.
///
/// A random arrangement is dealt, every true statement about it is listed
/// as a candidate clue, and clues are added in random order until the
/// solver finds exactly one arrangement. Then each clue is tried for
/// removal and dropped when the rest still pin the answer down, so no
/// clue is wasted. The answer is never stored: the game derives it from
/// the clues, as it does for the classic riddle.
library;

import 'dart:math';

import 'logic.dart';

enum RiddleSize {
  easy('Easy', houses: 3, categories: 3),
  medium('Medium', houses: 4, categories: 4),
  hard('Hard', houses: 5, categories: 5);

  final String label;
  final int houses;
  final int categories;

  const RiddleSize(
    this.label, {
    required this.houses,
    required this.categories,
  });
}

/// A category to draw from: grid labels, and how each value reads in a
/// clue ("the Brit", "the tea drinker").
class _Pool {
  final String name;
  final List<String> labels;
  final List<String> phrases;

  const _Pool(this.name, this.labels, this.phrases);
}

const List<_Pool> _pools = [
  _Pool(
    'Nationality',
    ['Brit', 'Swede', 'Dane', 'Norwegian', 'German', 'Italian'],
    [
      'the Brit',
      'the Swede',
      'the Dane',
      'the Norwegian',
      'the German',
      'the Italian',
    ],
  ),
  _Pool(
    'Colour',
    ['Red', 'Green', 'White', 'Yellow', 'Blue', 'Orange'],
    [
      'the person in the red house',
      'the person in the green house',
      'the person in the white house',
      'the person in the yellow house',
      'the person in the blue house',
      'the person in the orange house',
    ],
  ),
  _Pool(
    'Pet',
    ['Dog', 'Cat', 'Bird', 'Horse', 'Fish', 'Rabbit'],
    [
      'the dog owner',
      'the cat owner',
      'the bird owner',
      'the horse owner',
      'the fish owner',
      'the rabbit owner',
    ],
  ),
  _Pool(
    'Drink',
    ['Tea', 'Coffee', 'Milk', 'Juice', 'Water', 'Cocoa'],
    [
      'the tea drinker',
      'the coffee drinker',
      'the milk drinker',
      'the juice drinker',
      'the water drinker',
      'the cocoa drinker',
    ],
  ),
  _Pool(
    'Hobby',
    ['Chess', 'Painting', 'Gardening', 'Cycling', 'Music', 'Reading'],
    [
      'the chess player',
      'the painter',
      'the gardener',
      'the cyclist',
      'the musician',
      'the reader',
    ],
  ),
];

const List<String> _ordinals = ['first', 'second', 'third', 'fourth', 'fifth'];

String _cap(String s) => s[0].toUpperCase() + s.substring(1);

/// Every true statement about [arrangement], as candidate clues.
List<Clue> _candidates(
  List<_Pool> pools,
  List<List<int>> arrangement,
  int houses,
) {
  final out = <Clue>[];
  String phrase(int c, int v) => pools[c].phrases[v];
  int valueIn(int c, int h) => arrangement[c][h];

  for (var h = 0; h < houses; h++) {
    for (var c = 0; c < pools.length; c++) {
      final v = valueIn(c, h);
      out.add(
        Clue(
          kind: ClueKind.atHouse,
          categoryA: c,
          valueA: v,
          categoryB: 0,
          valueB: h,
          text: '${_cap(phrase(c, v))} lives in the ${_ordinals[h]} house.',
        ),
      );
      for (var d = c + 1; d < pools.length; d++) {
        final w = valueIn(d, h);
        out.add(
          Clue(
            kind: ClueKind.same,
            categoryA: c,
            valueA: v,
            categoryB: d,
            valueB: w,
            text: '${_cap(phrase(c, v))} is ${phrase(d, w)}.',
          ),
        );
      }
      if (h + 1 < houses) {
        for (var d = 0; d < pools.length; d++) {
          final w = valueIn(d, h + 1);
          out.add(
            Clue(
              kind: ClueKind.immediatelyLeftOf,
              categoryA: c,
              valueA: v,
              categoryB: d,
              valueB: w,
              text:
                  '${_cap(phrase(c, v))} lives directly left of '
                  '${phrase(d, w)}.',
            ),
          );
          out.add(
            Clue(
              kind: ClueKind.nextTo,
              categoryA: c,
              valueA: v,
              categoryB: d,
              valueB: w,
              text: '${_cap(phrase(c, v))} lives next to ${phrase(d, w)}.',
            ),
          );
        }
      }
    }
  }
  return out;
}

/// Deals a riddle of [size] with exactly one answer, from [seed].
Riddle makeRiddle(RiddleSize size, int seed) {
  final random = Random(seed);
  final n = size.houses;
  // Nationality always takes part, so the question can ask about a person.
  final others = [1, 2, 3, 4]..shuffle(random);
  final chosen = [0, ...others.take(size.categories - 1)]..sort();
  final pools = [
    for (final i in chosen)
      _Pool(
        _pools[i].name,
        _pools[i].labels.sublist(0, n),
        _pools[i].phrases.sublist(0, n),
      ),
  ];
  final arrangement = [
    for (var c = 0; c < pools.length; c++)
      List.generate(n, (i) => i)..shuffle(random),
  ];

  // Placing a value outright gives a lot away, so those clues are tried
  // last, and only a couple of them.
  final all = _candidates(pools, arrangement, n)..shuffle(random);
  final placed = all.where((c) => c.kind == ClueKind.atHouse).take(2);
  final ordered = [...all.where((c) => c.kind != ClueKind.atHouse), ...placed];

  Riddle riddleOf(List<Clue> clues) => Riddle(
    name: '${size.label} riddle',
    houseCount: n,
    categories: [
      for (final p in pools) Category(name: p.name, values: p.labels),
    ],
    clues: clues,
    question: _question(pools),
  );

  // Add clues until one arrangement remains.
  final clues = <Clue>[];
  for (final clue in ordered) {
    clues.add(clue);
    if (riddleOf(clues).solve().length == 1) break;
  }

  // Drop every clue the others make redundant.
  for (final clue in List.of(clues)..shuffle(random)) {
    final without = List.of(clues)..remove(clue);
    if (riddleOf(without).solve().length == 1) clues.remove(clue);
  }
  clues.shuffle(random);
  return riddleOf(clues);
}

/// The question, about the last value of the last category — the value
/// [EinsteinRiddleGame.questionAnswer] reports the owner of.
String _question(List<_Pool> pools) {
  final last = pools.last;
  final v = last.labels.length - 1;
  return switch (last.name) {
    'Pet' => 'Who owns the ${last.labels[v].toLowerCase()}?',
    'Drink' => 'Who drinks ${last.labels[v].toLowerCase()}?',
    'Hobby' => 'Who is ${last.phrases[v]}?',
    _ => 'Who lives in the ${last.labels[v].toLowerCase()} house?',
  };
}
