/// Pure Einstein's Riddle (zebra puzzle) logic — no Flutter dependencies.
///
/// A row of houses, each with one value of every category, and a list of
/// clues relating them. The answer is *derived from the clues* rather than
/// stored beside them.
///
/// That distinction is the whole point here. The version this replaces
/// kept a hardcoded answer table next to the classic fifteen clues, and
/// that table **violated ten of them**. A player who reasoned correctly
/// was told they were wrong, and the only way to win was to stumble onto
/// the stored table by cycling cells.
library;

/// One thing that can be true of a house — a nationality, a colour, a pet.
class Category {
  final String name;

  /// The values, one per house.
  final List<String> values;

  const Category({required this.name, required this.values});
}

/// The kinds of statement a clue can make.
enum ClueKind {
  /// Two values belong to the same house.
  same,

  /// Two values are in neighbouring houses, either way round.
  nextTo,

  /// The first value's house is immediately left of the second's.
  immediatelyLeftOf,

  /// A value belongs to a house at a given position.
  atHouse,
}

/// A single statement about the arrangement.
class Clue {
  final ClueKind kind;

  /// Category index of the first value.
  final int categoryA;

  /// Value index within [categoryA].
  final int valueA;

  /// Category index of the second value. Unused by [ClueKind.atHouse].
  final int categoryB;

  /// Value index within [categoryB], or the house for [ClueKind.atHouse].
  final int valueB;

  /// How the clue reads to the player.
  final String text;

  const Clue({
    required this.kind,
    required this.categoryA,
    required this.valueA,
    required this.categoryB,
    required this.valueB,
    required this.text,
  });

  /// Whether [arrangement] satisfies this clue.
  ///
  /// `arrangement[category][house]` is the value index in that house.
  bool isSatisfiedBy(List<List<int>> arrangement) {
    final houseA = arrangement[categoryA].indexOf(valueA);
    if (houseA < 0) return false;

    switch (kind) {
      case ClueKind.atHouse:
        return houseA == valueB;
      case ClueKind.same:
        return houseA == arrangement[categoryB].indexOf(valueB);
      case ClueKind.nextTo:
        final houseB = arrangement[categoryB].indexOf(valueB);
        return houseB >= 0 && (houseA - houseB).abs() == 1;
      case ClueKind.immediatelyLeftOf:
        final houseB = arrangement[categoryB].indexOf(valueB);
        return houseB >= 0 && houseA + 1 == houseB;
    }
  }
}

/// A riddle: the categories, the clues, and the question being asked.
class Riddle {
  final String name;

  /// How many houses stand in the row.
  final int houseCount;

  final List<Category> categories;

  final List<Clue> clues;

  /// What the player is ultimately being asked, e.g. "Who owns the fish?".
  final String question;

  const Riddle({
    required this.name,
    required this.houseCount,
    required this.categories,
    required this.clues,
    required this.question,
  });

  /// Every arrangement satisfying every clue, stopping at [limit].
  ///
  /// Categories are filled one at a time and each clue is tested as soon
  /// as both its values are placed, which is what keeps a five-category
  /// search from enumerating 120^5 arrangements.
  List<List<List<int>>> solve({int limit = 2}) {
    final orders = _permutations(houseCount);
    final found = <List<List<int>>>[];
    final working = <List<int>>[];

    bool cluesHoldSoFar() {
      final filled = working.length;
      for (final clue in clues) {
        if (clue.categoryA >= filled) continue;
        if (clue.kind != ClueKind.atHouse && clue.categoryB >= filled) {
          continue;
        }
        if (!clue.isSatisfiedBy(working)) return false;
      }
      return true;
    }

    void place(int category) {
      if (found.length >= limit) return;
      if (category == categories.length) {
        found.add([for (final row in working) List.of(row)]);
        return;
      }
      for (final order in orders) {
        working.add(order);
        if (cluesHoldSoFar()) place(category + 1);
        working.removeLast();
        if (found.length >= limit) return;
      }
    }

    place(0);
    return found;
  }

  /// The one arrangement satisfying every clue, or null when there is not
  /// exactly one.
  List<List<int>>? get solution {
    final found = solve();
    return found.length == 1 ? found.single : null;
  }

  static List<List<int>> _permutations(int n) {
    final result = <List<int>>[];
    final current = <int>[];
    final used = List.filled(n, false);

    void build() {
      if (current.length == n) {
        result.add(List.of(current));
        return;
      }
      for (var i = 0; i < n; i++) {
        if (used[i]) continue;
        used[i] = true;
        current.add(i);
        build();
        current.removeLast();
        used[i] = false;
      }
    }

    build();
    return result;
  }
}

/// A riddle being played: the grid the player fills in.
class EinsteinRiddleGame {
  final Riddle riddle;

  /// The answer, derived from the clues when the game is created.
  late final List<List<int>> answer;

  /// `_board[category][house]`, or [kEmpty].
  late List<List<int>> _board;

  int _moves = 0;

  /// A cell not yet filled in.
  static const int kEmpty = -1;

  EinsteinRiddleGame({Riddle? riddle})
      : riddle = riddle ?? kClassicZebra {
    final derived = this.riddle.solution;
    if (derived == null) {
      // A riddle whose clues do not pin down exactly one arrangement is
      // not a riddle. Failing loudly here beats shipping a puzzle that
      // cannot be reasoned to a single answer.
      throw StateError(
          '${this.riddle.name} does not have exactly one solution');
    }
    answer = derived;
    _board = List.generate(
      this.riddle.categories.length,
      (_) => List.filled(this.riddle.houseCount, kEmpty),
    );
  }

  // ── Reading the board ──────────────────────────────────────────────────

  int get categoryCount => riddle.categories.length;

  int get houseCount => riddle.houseCount;

  int get moves => _moves;

  /// The value index in a cell, or [kEmpty].
  int valueAt(int category, int house) => _board[category][house];

  /// The label for a cell, or null when it is empty.
  String? labelAt(int category, int house) {
    final value = _board[category][house];
    return value == kEmpty ? null : riddle.categories[category].values[value];
  }

  /// The correct value index for a cell.
  int answerAt(int category, int house) => answer[category][house];

  /// Cells still empty.
  int get emptyCount {
    var total = 0;
    for (final row in _board) {
      for (final value in row) {
        if (value == kEmpty) total++;
      }
    }
    return total;
  }

  /// Cells filled in with the wrong value.
  ///
  /// Empty cells are not mistakes — the player has not claimed anything.
  Set<(int, int)> get mistakes {
    final wrong = <(int, int)>{};
    for (var c = 0; c < categoryCount; c++) {
      for (var h = 0; h < houseCount; h++) {
        final value = _board[c][h];
        if (value == kEmpty) continue;
        if (value != answer[c][h]) wrong.add((c, h));
      }
    }
    return wrong;
  }

  /// Cells whose value the player has used twice in one category.
  ///
  /// Each value belongs to exactly one house, so a repeat is always wrong
  /// even before the answer is known.
  Set<(int, int)> get duplicates {
    final repeated = <(int, int)>{};
    for (var c = 0; c < categoryCount; c++) {
      final seen = <int, List<int>>{};
      for (var h = 0; h < houseCount; h++) {
        final value = _board[c][h];
        if (value == kEmpty) continue;
        seen.putIfAbsent(value, () => []).add(h);
      }
      for (final houses in seen.values) {
        if (houses.length < 2) continue;
        for (final house in houses) {
          repeated.add((c, house));
        }
      }
    }
    return repeated;
  }

  /// Clues the board currently breaks.
  ///
  /// Only clues whose values are all placed can be broken; a clue about
  /// cells the player has not filled in yet is simply unanswered.
  List<Clue> get brokenClues => [
        for (final clue in riddle.clues)
          if (_isFullyPlaced(clue) && !clue.isSatisfiedBy(_board)) clue,
      ];

  bool _isFullyPlaced(Clue clue) {
    if (!_board[clue.categoryA].contains(clue.valueA)) return false;
    if (clue.kind == ClueKind.atHouse) return true;
    return _board[clue.categoryB].contains(clue.valueB);
  }

  /// Whether the grid is complete and matches the derived answer.
  bool get isSolved {
    for (var c = 0; c < categoryCount; c++) {
      for (var h = 0; h < houseCount; h++) {
        if (_board[c][h] != answer[c][h]) return false;
      }
    }
    return true;
  }

  // ── Playing ────────────────────────────────────────────────────────────

  /// Cycles a cell through the values and back to empty.
  void cycleCell(int category, int house) {
    final next = _board[category][house] + 1;
    _board[category][house] = next >= houseCount ? kEmpty : next;
    _moves++;
  }

  /// Sets a cell directly. [kEmpty] clears it.
  bool setCell(int category, int house, int value) {
    if (value != kEmpty && (value < 0 || value >= houseCount)) return false;
    if (_board[category][house] == value) return false;
    _board[category][house] = value;
    _moves++;
    return true;
  }

  /// Empties every cell.
  void reset() {
    for (final row in _board) {
      row.fillRange(0, row.length, kEmpty);
    }
    _moves = 0;
  }

  /// Fills one wrong or empty cell with its correct value.
  ///
  /// Returns the cell, or null when the grid is already right.
  (int, int)? revealCell() {
    for (var c = 0; c < categoryCount; c++) {
      for (var h = 0; h < houseCount; h++) {
        if (_board[c][h] == answer[c][h]) continue;
        _board[c][h] = answer[c][h];
        _moves++;
        return (c, h);
      }
    }
    return null;
  }

  /// The answer to the riddle's question, e.g. the fish owner.
  ///
  /// Reads the first category's value in the house holding the last value
  /// of the last category — "who owns the fish" for the classic riddle.
  String get questionAnswer {
    final lastCategory = riddle.categories.length - 1;
    final target = riddle.categories[lastCategory].values.length - 1;
    final house = answer[lastCategory].indexOf(target);
    return riddle.categories.first.values[answer[0][house]];
  }
}

/// The classic zebra puzzle: five houses, five categories, fifteen clues.
///
/// The clues are the standard ones. The answer is not written down
/// anywhere — [Riddle.solve] derives it, and a test checks that the clues
/// admit exactly one arrangement.
const Riddle kClassicZebra = Riddle(
  name: "Einstein's Riddle",
  houseCount: 5,
  question: 'Who owns the fish?',
  categories: [
    Category(
      name: 'Nationality',
      values: ['Brit', 'Swede', 'Dane', 'Norwegian', 'German'],
    ),
    Category(
      name: 'Colour',
      values: ['Red', 'Green', 'White', 'Yellow', 'Blue'],
    ),
    Category(
      name: 'Drink',
      values: ['Tea', 'Coffee', 'Milk', 'Beer', 'Water'],
    ),
    Category(
      name: 'Smoke',
      values: ['Marlboro', 'Dunhill', 'Blend', 'BlueMaster', 'Prince'],
    ),
    Category(
      name: 'Pet',
      values: ['Dog', 'Bird', 'Cat', 'Horse', 'Fish'],
    ),
  ],
  clues: [
    Clue(
      kind: ClueKind.same,
      categoryA: 0,
      valueA: 0,
      categoryB: 1,
      valueB: 0,
      text: 'The Brit lives in the red house.',
    ),
    Clue(
      kind: ClueKind.same,
      categoryA: 0,
      valueA: 1,
      categoryB: 4,
      valueB: 0,
      text: 'The Swede keeps dogs.',
    ),
    Clue(
      kind: ClueKind.same,
      categoryA: 0,
      valueA: 2,
      categoryB: 2,
      valueB: 0,
      text: 'The Dane drinks tea.',
    ),
    Clue(
      kind: ClueKind.immediatelyLeftOf,
      categoryA: 1,
      valueA: 1,
      categoryB: 1,
      valueB: 2,
      text: 'The green house is immediately left of the white house.',
    ),
    Clue(
      kind: ClueKind.same,
      categoryA: 1,
      valueA: 1,
      categoryB: 2,
      valueB: 1,
      text: 'The green house’s owner drinks coffee.',
    ),
    Clue(
      kind: ClueKind.same,
      categoryA: 3,
      valueA: 0,
      categoryB: 4,
      valueB: 1,
      text: 'The person who smokes Marlboro keeps birds.',
    ),
    Clue(
      kind: ClueKind.same,
      categoryA: 1,
      valueA: 3,
      categoryB: 3,
      valueB: 1,
      text: 'The owner of the yellow house smokes Dunhill.',
    ),
    Clue(
      kind: ClueKind.atHouse,
      categoryA: 2,
      valueA: 2,
      categoryB: 0,
      valueB: 2,
      text: 'The man in the centre house drinks milk.',
    ),
    Clue(
      kind: ClueKind.atHouse,
      categoryA: 0,
      valueA: 3,
      categoryB: 0,
      valueB: 0,
      text: 'The Norwegian lives in the first house.',
    ),
    Clue(
      kind: ClueKind.nextTo,
      categoryA: 3,
      valueA: 2,
      categoryB: 4,
      valueB: 2,
      text: 'The man who smokes Blend lives next to the cat owner.',
    ),
    Clue(
      kind: ClueKind.nextTo,
      categoryA: 4,
      valueA: 3,
      categoryB: 3,
      valueB: 1,
      text: 'The man who keeps horses lives next to the Dunhill smoker.',
    ),
    Clue(
      kind: ClueKind.same,
      categoryA: 3,
      valueA: 3,
      categoryB: 2,
      valueB: 3,
      text: 'The BlueMaster smoker drinks beer.',
    ),
    Clue(
      kind: ClueKind.same,
      categoryA: 0,
      valueA: 4,
      categoryB: 3,
      valueB: 4,
      text: 'The German smokes Prince.',
    ),
    Clue(
      kind: ClueKind.nextTo,
      categoryA: 0,
      valueA: 3,
      categoryB: 1,
      valueB: 4,
      text: 'The Norwegian lives next to the blue house.',
    ),
    Clue(
      kind: ClueKind.nextTo,
      categoryA: 3,
      valueA: 2,
      categoryB: 2,
      valueB: 4,
      text: 'The Blend smoker has a neighbour who drinks water.',
    ),
  ],
);
