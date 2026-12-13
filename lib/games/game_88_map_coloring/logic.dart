/// Pure Map Coloring logic — no Flutter dependencies.
///
/// A map of countries is carved out of a grid of squares; two countries
/// border when they share a side of a square (touching at a corner does
/// not count), so every map is planar and four colours always suffice.
/// A few countries come coloured in — the givens — and they pin the rest
/// down to exactly one answer. The player colours every other country so
/// that no two neighbours share a colour.
///
/// The version this replaces drew dots joined by lines rather than a map,
/// cycled through three fixed graphs, and had no givens, so any of 120 to
/// 960 colourings won. It counted wins, not a best.
library;

import 'dart:math';

/// How many colours the player has.
const int kColours = 4;

enum MapDifficulty {
  easy('Easy', rows: 9, cols: 8, regions: 12, extraGivens: 1, byLogic: true),
  medium(
    'Medium',
    rows: 12,
    cols: 10,
    regions: 20,
    extraGivens: 0,
    byLogic: true,
  ),
  hard('Hard', rows: 14, cols: 12, regions: 30, extraGivens: 0, byLogic: false);

  final String label;
  final int rows;
  final int cols;
  final int regions;

  /// Givens kept beyond the fewest that still settle the map.
  final int extraGivens;

  /// Whether the map must come out by the one plain rule — a country whose
  /// neighbours already show three colours takes the fourth — with no
  /// trial and error. Hard maps only promise a single answer.
  final bool byLogic;

  const MapDifficulty(
    this.label, {
    required this.rows,
    required this.cols,
    required this.regions,
    required this.extraGivens,
    required this.byLogic,
  });

  String get summary => '$regions countries';
}

// ── Maps ───────────────────────────────────────────────────────────────────

const List<(int, int)> _sides = [(-1, 0), (1, 0), (0, -1), (0, 1)];

/// Cuts a [rows]×[cols] grid into [count] connected countries.
///
/// Seeds are spread out (best of several random tries), then countries
/// grow a square at a time, the smallest growing most often, so sizes
/// stay close.
List<List<int>> carveMap(int rows, int cols, int count, Random random) {
  final owner = List.generate(rows, (_) => List.filled(cols, -1));
  final seeds = <(int, int)>[];
  while (seeds.length < count) {
    (int, int)? best;
    var bestGap = -1;
    for (var t = 0; t < 12; t++) {
      final s = (random.nextInt(rows), random.nextInt(cols));
      if (owner[s.$1][s.$2] != -1) continue;
      var gap = 1 << 30;
      for (final o in seeds) {
        gap = min(gap, (o.$1 - s.$1).abs() + (o.$2 - s.$2).abs());
      }
      if (gap > bestGap) {
        bestGap = gap;
        best = s;
      }
    }
    if (best == null) continue;
    owner[best.$1][best.$2] = seeds.length;
    seeds.add(best);
  }

  final size = List.filled(count, 1);
  var left = rows * cols - count;
  List<(int, int)> frontier(int region) => [
    for (var r = 0; r < rows; r++)
      for (var c = 0; c < cols; c++)
        if (owner[r][c] == -1 &&
            _sides.any(
              (d) =>
                  r + d.$1 >= 0 &&
                  r + d.$1 < rows &&
                  c + d.$2 >= 0 &&
                  c + d.$2 < cols &&
                  owner[r + d.$1][c + d.$2] == region,
            ))
          (r, c),
  ];
  final open = List.generate(count, (i) => true);
  while (left > 0) {
    final growing = [
      for (var i = 0; i < count; i++)
        if (open[i]) i,
    ];
    growing.shuffle(random);
    if (random.nextInt(10) < 7) {
      growing.sort((a, b) => size[a].compareTo(size[b]));
    }
    for (final region in growing) {
      final f = frontier(region);
      if (f.isEmpty) {
        open[region] = false;
        continue;
      }
      final (r, c) = f[random.nextInt(f.length)];
      owner[r][c] = region;
      size[region]++;
      left--;
      break;
    }
  }
  return owner;
}

/// Which countries border each one, through a shared side.
List<Set<int>> neighboursOf(List<List<int>> owner, int count) {
  final out = List.generate(count, (_) => <int>{});
  final rows = owner.length, cols = owner[0].length;
  for (var r = 0; r < rows; r++) {
    for (var c = 0; c < cols; c++) {
      final a = owner[r][c];
      if (r + 1 < rows && owner[r + 1][c] != a) {
        out[a].add(owner[r + 1][c]);
        out[owner[r + 1][c]].add(a);
      }
      if (c + 1 < cols && owner[r][c + 1] != a) {
        out[a].add(owner[r][c + 1]);
        out[owner[r][c + 1]].add(a);
      }
    }
  }
  return out;
}

// ── Solving ────────────────────────────────────────────────────────────────

/// Counts the colourings that keep [fixed], stopping at [limit].
int countColourings(
  List<Set<int>> neighbours,
  Map<int, int> fixed, {
  int limit = 2,
}) {
  final colour = List.filled(neighbours.length, -1);
  for (final e in fixed.entries) {
    colour[e.key] = e.value;
  }
  for (final e in fixed.entries) {
    if (neighbours[e.key].any((n) => colour[n] == e.value)) return 0;
  }
  var found = 0;
  int options(int i) {
    var mask = (1 << kColours) - 1;
    for (final n in neighbours[i]) {
      if (colour[n] >= 0) mask &= ~(1 << colour[n]);
    }
    return mask;
  }

  void search() {
    var pick = -1, pickMask = 0, fewest = kColours + 1;
    for (var i = 0; i < colour.length; i++) {
      if (colour[i] >= 0) continue;
      final m = options(i);
      final k = _bits(m);
      if (k < fewest) {
        fewest = k;
        pick = i;
        pickMask = m;
        if (k == 0) return;
      }
    }
    if (pick < 0) {
      found++;
      return;
    }
    for (var k = 0; k < kColours && found < limit; k++) {
      if (pickMask & (1 << k) == 0) continue;
      colour[pick] = k;
      search();
    }
    colour[pick] = -1;
  }

  search();
  return found;
}

int _bits(int m) {
  var n = 0;
  for (; m != 0; m &= m - 1) {
    n++;
  }
  return n;
}

/// One colouring of the whole map, colours tried in a random order.
List<int>? colourMap(List<Set<int>> neighbours, Random random) {
  final colour = List.filled(neighbours.length, -1);
  final order = List.generate(kColours, (i) => i);
  bool search() {
    var pick = -1, fewest = kColours + 1, pickMask = 0;
    for (var i = 0; i < colour.length; i++) {
      if (colour[i] >= 0) continue;
      var mask = (1 << kColours) - 1;
      for (final n in neighbours[i]) {
        if (colour[n] >= 0) mask &= ~(1 << colour[n]);
      }
      final k = _bits(mask);
      if (k < fewest) {
        fewest = k;
        pick = i;
        pickMask = mask;
      }
    }
    if (pick < 0) return true;
    order.shuffle(random);
    for (final k in List.of(order)) {
      if (pickMask & (1 << k) == 0) continue;
      colour[pick] = k;
      if (search()) return true;
    }
    colour[pick] = -1;
    return false;
  }

  return search() ? colour : null;
}

/// Countries the plain rule settles next: an empty country whose coloured
/// neighbours already show every colour but one. Maps each to that colour.
Map<int, int> forcedColours(List<Set<int>> neighbours, List<int> colour) {
  final out = <int, int>{};
  for (var i = 0; i < colour.length; i++) {
    if (colour[i] >= 0) continue;
    var mask = (1 << kColours) - 1;
    for (final n in neighbours[i]) {
      if (colour[n] >= 0) mask &= ~(1 << colour[n]);
    }
    if (_bits(mask) == 1) {
      var k = 0;
      while (mask & (1 << k) == 0) {
        k++;
      }
      out[i] = k;
    }
  }
  return out;
}

/// Whether the plain rule alone, applied again and again, colours the
/// whole map from [givens].
bool solvesByLogic(List<Set<int>> neighbours, Map<int, int> givens) {
  final colour = List.filled(neighbours.length, -1);
  for (final e in givens.entries) {
    colour[e.key] = e.value;
  }
  while (true) {
    final next = forcedColours(neighbours, colour);
    if (next.isEmpty) break;
    for (final e in next.entries) {
      colour[e.key] = e.value;
    }
  }
  if (colour.contains(-1)) return false;
  for (var i = 0; i < colour.length; i++) {
    if (neighbours[i].any((n) => colour[n] == colour[i])) return false;
  }
  return true;
}

// ── Puzzles ────────────────────────────────────────────────────────────────

/// A map to colour: who owns each square, the single answer, and the
/// countries coloured in from the start.
class MapPuzzle {
  final List<List<int>> owner;
  final int count;
  final List<Set<int>> neighbours;
  final List<int> solution;
  final Map<int, int> givens;

  MapPuzzle({required this.owner, required this.solution, required this.givens})
    : count = solution.length,
      neighbours = neighboursOf(owner, solution.length);

  int get rows => owner.length;
  int get cols => owner[0].length;

  /// Squares in each country.
  late final List<List<(int, int)>> squares = () {
    final out = List.generate(count, (_) => <(int, int)>[]);
    for (var r = 0; r < rows; r++) {
      for (var c = 0; c < cols; c++) {
        out[owner[r][c]].add((r, c));
      }
    }
    return out;
  }();

  /// The square deepest inside each country, where its mark is drawn and
  /// where a screen reader taps it: most neighbours of its own among the
  /// eight around it, then nearest the middle.
  late final List<(int, int)> anchors = [
    for (var i = 0; i < count; i++) _anchor(i),
  ];

  (int, int) _anchor(int region) {
    final cells = squares[region];
    final mr = cells.map((s) => s.$1).reduce((a, b) => a + b) / cells.length;
    final mc = cells.map((s) => s.$2).reduce((a, b) => a + b) / cells.length;
    int own((int, int) s) {
      var n = 0;
      for (var dr = -1; dr <= 1; dr++) {
        for (var dc = -1; dc <= 1; dc++) {
          final r = s.$1 + dr, c = s.$2 + dc;
          if (r >= 0 &&
              c >= 0 &&
              r < rows &&
              c < cols &&
              owner[r][c] == region) {
            n++;
          }
        }
      }
      return n;
    }

    double far((int, int) s) =>
        (s.$1 - mr) * (s.$1 - mr) + (s.$2 - mc) * (s.$2 - mc);
    return cells.reduce((a, b) {
      final oa = own(a), ob = own(b);
      if (oa != ob) return oa > ob ? a : b;
      return far(a) <= far(b) ? a : b;
    });
  }
}

/// Deals a map with one answer for [difficulty].
///
/// Starts with every country given, then takes givens away one at a time
/// while the map still has one answer (and, below Hard, still comes out
/// by the plain rule), then puts [MapDifficulty.extraGivens] back. A map
/// that still needs more than half its countries given is thrown away.
MapPuzzle makeMap(MapDifficulty difficulty, int seed) {
  final random = Random(seed);
  while (true) {
    final owner = carveMap(
      difficulty.rows,
      difficulty.cols,
      difficulty.regions,
      random,
    );
    final neighbours = neighboursOf(owner, difficulty.regions);
    if (!_wellShaped(owner, neighbours)) continue;
    final solution = colourMap(neighbours, random);
    if (solution == null) continue;
    final givens = {for (var i = 0; i < solution.length; i++) i: solution[i]};
    final order = List.generate(solution.length, (i) => i)..shuffle(random);
    final removed = <int>[];
    for (final i in order) {
      final colour = givens.remove(i)!;
      final ok = difficulty.byLogic
          ? solvesByLogic(neighbours, givens)
          : countColourings(neighbours, givens) == 1;
      if (ok) {
        removed.add(i);
      } else {
        givens[i] = colour;
      }
    }
    // Too many givens leave too little to do: carve another map.
    if (givens.length * 2 > difficulty.regions) continue;
    removed.shuffle(random);
    for (final i in removed.take(difficulty.extraGivens)) {
      givens[i] = solution[i];
    }
    return MapPuzzle(owner: owner, solution: solution, givens: givens);
  }
}

/// Countries of at least three squares, each bordering at least three
/// others — a country with fewer neighbours can never be worked out, so it
/// would have to be given.
bool _wellShaped(List<List<int>> owner, List<Set<int>> neighbours) {
  final size = List.filled(neighbours.length, 0);
  for (final row in owner) {
    for (final o in row) {
      size[o]++;
    }
  }
  for (var i = 0; i < neighbours.length; i++) {
    if (size[i] < 3 || neighbours[i].length < 3) return false;
  }
  return true;
}

// ── Playing ────────────────────────────────────────────────────────────────

/// A map being coloured.
class MapColoringGame {
  final MapPuzzle puzzle;
  final Random _random;
  late final List<int> _colour;
  int moves = 0;

  MapColoringGame(this.puzzle, {Random? random})
    : _random = random ?? Random() {
    _colour = List.filled(puzzle.count, -1);
    restart();
    moves = 0;
  }

  int get count => puzzle.count;
  int regionAt(int r, int c) => puzzle.owner[r][c];
  int colourOf(int region) => _colour[region];
  bool isGiven(int region) => puzzle.givens.containsKey(region);
  int get emptyCount => _colour.where((c) => c < 0).length;

  /// Countries coloured the same as a neighbour.
  Set<int> get clashes => {
    for (var i = 0; i < count; i++)
      if (_colour[i] >= 0 &&
          puzzle.neighbours[i].any((n) => _colour[n] == _colour[i]))
        i,
  };

  /// Whether two bordering countries share a colour.
  bool clashBetween(int a, int b) =>
      a != b &&
      _colour[a] >= 0 &&
      _colour[a] == _colour[b] &&
      puzzle.neighbours[a].contains(b);

  /// Every country coloured and no two neighbours alike. Judged by the
  /// rules, not against the stored answer.
  bool get isSolved => emptyCount == 0 && clashes.isEmpty;

  /// Colours [region] with [colour], or clears it if it already has that
  /// colour or [colour] is -1. Givens never change. Returns whether
  /// anything changed.
  bool paint(int region, int colour) {
    if (isGiven(region) || isSolved) return false;
    final next = colour == _colour[region] ? -1 : colour;
    if (next == _colour[region]) return false;
    _colour[region] = next;
    moves++;
    return true;
  }

  /// Puts one country right and returns it, or null when solved. A country
  /// in the wrong colour is fixed first; otherwise one the plain rule
  /// settles, else any empty one.
  int? hint() {
    if (isSolved) return null;
    final wrong = [
      for (var i = 0; i < count; i++)
        if (_colour[i] >= 0 && _colour[i] != puzzle.solution[i]) i,
    ];
    final int pick;
    if (wrong.isNotEmpty) {
      pick = wrong[_random.nextInt(wrong.length)];
    } else {
      final forced = forcedColours(puzzle.neighbours, _colour).keys.toList();
      final pool = forced.isNotEmpty
          ? forced
          : [
              for (var i = 0; i < count; i++)
                if (_colour[i] < 0) i,
            ];
      pick = pool[_random.nextInt(pool.length)];
    }
    _colour[pick] = puzzle.solution[pick];
    moves++;
    return pick;
  }

  /// Clears every colour the player put down.
  void restart() {
    for (var i = 0; i < count; i++) {
      _colour[i] = puzzle.givens[i] ?? -1;
    }
    moves = 0;
  }
}
