/// Pure Odd One Out logic — no Flutter dependencies.
///
/// Five items — shapes, numbers or words — four of which share something
/// the fifth does not. Tap the odd one out.
///
/// A round is only dealt when, under every rule the game knows of that
/// kind, the same single item stands out: the one that fails a rule the
/// other four meet, or the only one that meets a rule. So there is one
/// answer, and the explanation names the rule.
///
/// The version this replaces showed four items, not five, and had no
/// shapes. Its groups did not check for a second answer: three of
/// Crimson, Scarlet, Maroon and Teal beside Piano left two (Teal is not a
/// red, Piano is not a colour) — about one round in 19 — and Circle,
/// Oval and Sphere beside a word left Sphere, the only solid, as a second
/// pick in about one in 28. It kept its best under a key outside the
/// naming scheme.
library;

import 'dart:math';

enum OddKind { shape, number, word }

/// A drawn shape.
class ShapeItem {
  /// 0 circle, 1 triangle, 2 square, 3 pentagon, 4 star.
  final int shape;

  /// 0–3: blue, amber, green, red.
  final int colour;

  final bool filled;
  final bool large;

  const ShapeItem(
    this.shape,
    this.colour, {
    required this.filled,
    required this.large,
  });

  static const shapeNames = [
    'circle',
    'triangle',
    'square',
    'pentagon',
    'star',
  ];
  static const colourNames = ['blue', 'amber', 'green', 'red'];

  String get description =>
      '${large ? "large" : "small"} ${filled ? "solid" : "outlined"} '
      '${colourNames[colour]} ${shapeNames[shape]}';

  @override
  bool operator ==(Object other) =>
      other is ShapeItem &&
      other.shape == shape &&
      other.colour == colour &&
      other.filled == filled &&
      other.large == large;

  @override
  int get hashCode => Object.hash(shape, colour, filled, large);
}

/// A rule some items meet: [what] completes "The others are all …".
class OddRule<T> {
  final String what;
  final bool Function(T) test;

  const OddRule(this.what, this.test);
}

/// Items that stand out under [rules]: the one item failing a rule the
/// rest meet, or the one item meeting a rule the rest fail.
Set<int> outsiders<T>(List<T> items, List<OddRule<T>> rules) {
  final out = <int>{};
  for (final r in rules) {
    final meet = [
      for (var i = 0; i < items.length; i++)
        if (r.test(items[i])) i,
    ];
    if (meet.length == items.length - 1) {
      out.add(
        List.generate(
          items.length,
          (i) => i,
        ).firstWhere((i) => !meet.contains(i)),
      );
    } else if (meet.length == 1) {
      out.add(meet.single);
    }
  }
  return out;
}

// ── Rules ──────────────────────────────────────────────────────────────────

final List<OddRule<ShapeItem>> shapeRules = [
  for (var s = 0; s < 5; s++)
    OddRule('${ShapeItem.shapeNames[s]}s', (x) => x.shape == s),
  for (var c = 0; c < 4; c++)
    OddRule(ShapeItem.colourNames[c], (x) => x.colour == c),
  OddRule('solid', (x) => x.filled),
  OddRule('outlined', (x) => !x.filled),
  OddRule('large', (x) => x.large),
  OddRule('small', (x) => !x.large),
];

bool _isPrime(int n) {
  if (n < 2) return false;
  for (var d = 2; d * d <= n; d++) {
    if (n % d == 0) return false;
  }
  return true;
}

bool _isSquare(int n) {
  final r = sqrt(n).round();
  return r * r == n;
}

/// Number rules, easiest first; [numberTier] says how many each level
/// may use to build a round. All of them are checked for clashes.
final List<OddRule<int>> numberRules = [
  OddRule('even', (n) => n.isEven),
  OddRule('odd', (n) => n.isOdd),
  OddRule('multiples of 10', (n) => n % 10 == 0),
  OddRule('multiples of 5', (n) => n % 5 == 0),
  OddRule('two-digit numbers', (n) => n >= 10 && n < 100),
  OddRule('multiples of 3', (n) => n % 3 == 0),
  OddRule('square numbers', _isSquare),
  OddRule('prime numbers', _isPrime),
  OddRule('multiples of 4', (n) => n % 4 == 0),
  OddRule('multiples of 7', (n) => n % 7 == 0),
  OddRule('multiples of 9', (n) => n % 9 == 0),
  OddRule('numbers whose digits add up to 10', (n) => _digitSum(n) == 10),
];

int _digitSum(int n) {
  var s = 0;
  for (var x = n; x > 0; x ~/= 10) {
    s += x % 10;
  }
  return s;
}

/// Word groups. A word may sit in several — Orange is a fruit and a
/// colour — and every group is checked, so such a word only appears where
/// it cannot make a second answer.
const Map<String, List<String>> wordGroups = {
  'fruits': [
    'Apple', 'Banana', 'Cherry', 'Grape', 'Lemon', 'Mango', 'Orange', //
    'Peach', 'Pear', 'Plum', 'Lime', 'Melon', 'Kiwi',
  ],
  'vegetables': [
    'Carrot', 'Potato', 'Onion', 'Cabbage', 'Leek', 'Pea', 'Turnip', //
    'Celery', 'Spinach', 'Lettuce', 'Radish',
  ],
  'colours': [
    'Red', 'Blue', 'Green', 'Yellow', 'Purple', 'Orange', 'Pink', //
    'Brown', 'Grey', 'Lime', 'Peach', 'Plum',
  ],
  'mammals': [
    'Lion', 'Tiger', 'Horse', 'Whale', 'Rabbit', 'Bear', 'Wolf', 'Fox', //
    'Mouse', 'Bat', 'Seal', 'Otter',
  ],
  'birds': [
    'Eagle', 'Robin', 'Owl', 'Crow', 'Swan', 'Duck', 'Parrot', 'Hawk', //
    'Crane', 'Penguin', 'Falcon',
  ],
  'fish': [
    'Salmon', 'Trout', 'Tuna', 'Cod', 'Bass', 'Carp', 'Pike', 'Herring', //
    'Perch', 'Sole',
  ],
  'planets': [
    'Mercury', 'Venus', 'Earth', 'Mars', 'Jupiter', 'Saturn', 'Uranus', //
    'Neptune',
  ],
  'metals': [
    'Iron', 'Copper', 'Gold', 'Silver', 'Tin', 'Zinc', 'Lead', 'Mercury', //
    'Nickel',
  ],
  'instruments': [
    'Piano', 'Violin', 'Guitar', 'Drum', 'Flute', 'Trumpet', 'Harp', //
    'Cello', 'Bass', 'Organ',
  ],
  'days of the week': [
    'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', //
    'Sunday',
  ],
  'months': [
    'January', 'March', 'April', 'May', 'June', 'July', 'August', //
    'October', 'December',
  ],
  'body parts': [
    'Arm', 'Leg', 'Hand', 'Foot', 'Knee', 'Elbow', 'Ear', 'Nose', //
    'Shoulder', 'Palm',
  ],
  'furniture': [
    'Chair', 'Table', 'Sofa', 'Desk', 'Bed', 'Shelf', 'Stool', 'Bench', //
    'Wardrobe',
  ],
  'tools': [
    'Hammer', 'Saw', 'Drill', 'Wrench', 'Chisel', 'Pliers', 'Spanner', //
    'File', 'Plane',
  ],
  'vehicles': [
    'Car', 'Bus', 'Train', 'Bicycle', 'Truck', 'Tram', 'Plane', 'Boat', //
    'Scooter', 'Crane',
  ],
  'trees': [
    'Oak', 'Pine', 'Birch', 'Maple', 'Willow', 'Elm', 'Ash', 'Cedar', //
    'Palm', 'Plum',
  ],
  'sports': [
    'Football', 'Tennis', 'Golf', 'Rugby', 'Hockey', 'Cricket', 'Boxing', //
    'Rowing', 'Cycling',
  ],
  'weather': [
    'Rain', 'Snow', 'Hail', 'Fog', 'Wind', 'Sleet', 'Thunder', 'Frost', //
    'Drizzle',
  ],
};

/// One rule per group, for checking word rounds.
final List<OddRule<String>> wordRules = [
  for (final e in wordGroups.entries)
    OddRule(e.key, (w) => e.value.contains(w)),
];

// ── Rounds ─────────────────────────────────────────────────────────────────

enum OddTier { easy, medium, hard }

/// The tier for the [round]th round of a run (from 1).
OddTier tierFor(int round) => round <= 10
    ? OddTier.easy
    : round <= 25
    ? OddTier.medium
    : OddTier.hard;

/// A round: five items, which one is odd, and why.
class OddRound {
  final OddKind kind;

  /// [ShapeItem]s, ints or Strings, by [kind].
  final List<Object> items;
  final int odd;
  final String reason;

  const OddRound(this.kind, this.items, this.odd, this.reason);

  /// An item in words, for labels and screen readers.
  String describe(int i) => switch (kind) {
    OddKind.shape => (items[i] as ShapeItem).description,
    _ => '${items[i]}',
  };
}

ShapeItem _randomShape(Random r) => ShapeItem(
  r.nextInt(5),
  r.nextInt(4),
  filled: r.nextBool(),
  large: r.nextBool(),
);

/// Builds rounds of one kind; null when a try fails and must be redrawn.
OddRound? _shapeRound(Random r, OddTier tier) {
  // The four share one feature; the others vary more as the tier rises.
  final feature = r.nextInt(tier == OddTier.easy ? 2 : 4);
  final base = _randomShape(r);
  ShapeItem vary(ShapeItem s) {
    // Easy rounds change nothing else; medium one other feature; hard all.
    final others = tier == OddTier.easy ? 0 : (tier == OddTier.medium ? 1 : 3);
    var x = s;
    final pool = [0, 1, 2, 3]..remove(feature);
    pool.shuffle(r);
    for (final f in pool.take(others)) {
      x = switch (f) {
        0 => ShapeItem(
          r.nextInt(5),
          x.colour,
          filled: x.filled,
          large: x.large,
        ),
        1 => ShapeItem(x.shape, r.nextInt(4), filled: x.filled, large: x.large),
        2 => ShapeItem(x.shape, x.colour, filled: r.nextBool(), large: x.large),
        _ => ShapeItem(
          x.shape,
          x.colour,
          filled: x.filled,
          large: r.nextBool(),
        ),
      };
    }
    return x;
  }

  final four = [for (var i = 0; i < 4; i++) vary(base)];
  var odd = vary(base);
  odd = switch (feature) {
    0 => ShapeItem(
      (base.shape + 1 + r.nextInt(4)) % 5,
      odd.colour,
      filled: odd.filled,
      large: odd.large,
    ),
    1 => ShapeItem(
      odd.shape,
      (base.colour + 1 + r.nextInt(3)) % 4,
      filled: odd.filled,
      large: odd.large,
    ),
    2 => ShapeItem(
      odd.shape,
      odd.colour,
      filled: !base.filled,
      large: odd.large,
    ),
    _ => ShapeItem(
      odd.shape,
      odd.colour,
      filled: odd.filled,
      large: !base.large,
    ),
  };
  final items = [...four];
  final at = r.nextInt(5);
  items.insert(at, odd);
  if (!_onlyOutsider(items, shapeRules, at)) return null;
  final what = switch (feature) {
    0 => '${ShapeItem.shapeNames[base.shape]}s',
    1 => ShapeItem.colourNames[base.colour],
    2 => base.filled ? 'solid' : 'outlined',
    _ => base.large ? 'large' : 'small',
  };
  return OddRound(OddKind.shape, items, at, 'The others are all $what.');
}

OddRound? _numberRound(Random r, OddTier tier) {
  final usable = switch (tier) {
    OddTier.easy => 4,
    OddTier.medium => 8,
    OddTier.hard => numberRules.length,
  };
  final rule = numberRules[r.nextInt(usable)];
  final hi = tier == OddTier.easy ? 50 : 100;
  final meet = <int>{};
  final fail = <int>[];
  for (var t = 0; t < 400 && (meet.length < 4 || fail.isEmpty); t++) {
    final n = 1 + r.nextInt(hi);
    if (rule.test(n)) {
      if (meet.length < 4) meet.add(n);
    } else if (fail.isEmpty) {
      fail.add(n);
    }
  }
  if (meet.length < 4 || fail.isEmpty) return null;
  final items = meet.toList()..shuffle(r);
  final at = r.nextInt(5);
  items.insert(at, fail.single);
  if (!_onlyOutsider(items, numberRules, at)) return null;
  return OddRound(
    OddKind.number,
    items,
    at,
    'The others are all ${rule.what}.',
  );
}

OddRound? _wordRound(Random r, OddTier tier) {
  final groups = wordGroups.keys.toList();
  final g = groups[r.nextInt(groups.length)];
  final members = [...wordGroups[g]!]..shuffle(r);
  final four = members.take(4).toList();
  // Easy rounds draw the odd word from a far group; harder ones from a
  // near one (another food, another animal) as well.
  const near = {
    'fruits': ['vegetables'],
    'vegetables': ['fruits'],
    'mammals': ['birds', 'fish'],
    'birds': ['mammals', 'fish'],
    'fish': ['mammals', 'birds'],
    'tools': ['furniture'],
    'furniture': ['tools'],
    'days of the week': ['months'],
    'months': ['days of the week'],
    'planets': ['metals'],
    'metals': ['planets'],
  };
  final from = tier != OddTier.easy && near.containsKey(g) && r.nextBool()
      ? near[g]![r.nextInt(near[g]!.length)]
      : groups[r.nextInt(groups.length)];
  if (from == g) return null;
  final pool = wordGroups[from]!
      .where((w) => !wordGroups[g]!.contains(w))
      .toList();
  final word = pool[r.nextInt(pool.length)];
  final items = [...four];
  final at = r.nextInt(5);
  items.insert(at, word);
  if (items.toSet().length < 5) return null;
  if (!_onlyOutsider(items, wordRules, at)) return null;
  return OddRound(
    OddKind.word,
    items,
    at,
    'The others are all $g — $word is not.',
  );
}

bool _onlyOutsider<T>(List<T> items, List<OddRule<T>> rules, int at) {
  final o = outsiders(items, rules);
  return o.length == 1 && o.single == at;
}

/// Deals a round for [tier], cycling through the three kinds by [round].
OddRound makeRound(Random random, int round) {
  final tier = tierFor(round);
  final kind = OddKind.values[(round - 1) % 3];
  while (true) {
    final r = switch (kind) {
      OddKind.shape => _shapeRound(random, tier),
      OddKind.number => _numberRound(random, tier),
      OddKind.word => _wordRound(random, tier),
    };
    if (r != null) return r;
  }
}

/// A run of up to [rounds] rounds with [lives] lives: a wrong pick costs a
/// life; the run ends when they are gone or every round is played.
class OddRun {
  static const int rounds = 100;
  static const int lives = 3;

  final Random _random;
  late OddRound current;
  int round = 1;
  int score = 0;
  int livesLeft = lives;

  /// The pick on the current round, once made.
  int? picked;

  OddRun({Random? random}) : _random = random ?? Random() {
    current = makeRound(_random, round);
  }

  bool get answered => picked != null;
  bool get isOver => livesLeft == 0 || (round == rounds && answered);
  bool get won => isOver && livesLeft > 0;

  /// Picks item [i]; returns whether it was the odd one, or null if the
  /// round is already answered.
  bool? pick(int i) {
    if (answered || isOver) return null;
    picked = i;
    if (i == current.odd) {
      score++;
      return true;
    }
    livesLeft--;
    return false;
  }

  /// Moves on to the next round.
  bool next() {
    if (!answered || isOver) return false;
    round++;
    picked = null;
    current = makeRound(_random, round);
    return true;
  }
}
