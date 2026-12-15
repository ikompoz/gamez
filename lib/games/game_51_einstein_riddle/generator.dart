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
  easy(houses: 3, categories: 3),
  medium(houses: 4, categories: 4),
  hard(houses: 5, categories: 5);

  final int houses;
  final int categories;

  const RiddleSize({required this.houses, required this.categories});
}

/// A category to draw from: its id and its values' ids. The screen words
/// both, and how each value reads in a clue ("the Brit", "the tea drinker").
class _Pool {
  final String name;
  final List<String> labels;

  const _Pool(this.name, this.labels);
}

// Ids, not copy: the screen turns each into words.
const List<_Pool> _pools = [
  _Pool('Nationality', [
    // l10n-ignore
    'Brit', 'Swede', 'Dane', 'Norwegian', 'German', 'Italian', // l10n-ignore
  ]),
  _Pool('Colour', [
    // l10n-ignore
    'Red', 'Green', 'White', 'Yellow', 'Blue', 'Orange', // l10n-ignore
  ]),
  _Pool('Pet', [
    'Dog',
    'Cat',
    'Bird',
    'Horse',
    'Fish',
    'Rabbit',
  ]), // l10n-ignore
  _Pool('Drink', [
    // l10n-ignore
    'Tea', 'Coffee', 'Milk', 'Juice', 'Water', 'Cocoa', // l10n-ignore
  ]),
  _Pool('Hobby', [
    // l10n-ignore
    'Chess',
    'Painting',
    'Gardening',
    'Cycling',
    'Music',
    'Reading', // l10n-ignore
  ]),
];

/// Every true statement about [arrangement], as candidate clues.
List<Clue> _candidates(
  List<_Pool> pools,
  List<List<int>> arrangement,
  int houses,
) {
  final out = <Clue>[];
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
            ),
          );
          out.add(
            Clue(
              kind: ClueKind.nextTo,
              categoryA: c,
              valueA: v,
              categoryB: d,
              valueB: w,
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
      _Pool(_pools[i].name, _pools[i].labels.sublist(0, n)),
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
    name: '${size.name} riddle', // l10n-ignore
    houseCount: n,
    categories: [
      for (final p in pools) Category(name: p.name, values: p.labels),
    ],
    clues: clues,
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
