/// Pure Mirror Maze logic — no Flutter dependencies.
///
/// A laser enters the grid from one edge. Place mirrors — no more than the
/// level allows — so the beam passes through every target. Walls stop the
/// beam; fixed mirrors turn it; targets let it through.
///
/// The version this replaces had nothing to work out. It gave the player
/// unlimited mirrors and one target, so a mirror or two reached it
/// anywhere; and it won only when the target was the *last* square the
/// beam crossed before leaving the grid, so a beam passing through the
/// target did not count. Its brief asks for a beam that hits all targets.
library;

import 'dart:math';

/// What a square holds.
enum Cell {
  empty,
  wall,
  target,

  /// Mirrors, fixed or placed: `/` and `\`.
  slash,
  backslash,
}

/// A beam's heading as (row step, column step).
typedef Heading = (int, int);

/// The beam after a mirror: `/` swaps and negates; `\` swaps.
Heading reflect(Cell mirror, Heading h) => switch (mirror) {
  Cell.slash => (-h.$2, -h.$1),
  Cell.backslash => (h.$2, h.$1),
  _ => h,
};

/// A level: the grid, where the laser starts, and how many mirrors it
/// allows.
class MirrorLevel {
  final List<List<Cell>> grid;

  /// The square the laser enters at, and its heading.
  final (int, int) source;
  final Heading heading;

  final int mirrors;

  const MirrorLevel({
    required this.grid,
    required this.source,
    required this.heading,
    required this.mirrors,
  });

  int get size => grid.length;
}

/// The squares the beam lights, in order, and whether it ended in a loop.
typedef BeamPath = List<(int, int)>;

/// A Mirror Maze level being played.
class MirrorGame {
  final MirrorLevel level;

  /// Mirrors the player has placed: square → `/` or `\`.
  final Map<(int, int), Cell> _placed = {};

  int _moves = 0;

  MirrorGame(this.level);

  // ── Reading ────────────────────────────────────────────────────────────

  int get size => level.size;
  int get moves => _moves;
  int get mirrorsPlaced => _placed.length;
  int get mirrorsLeft => level.mirrors - _placed.length;

  /// What a square shows: the level's own content, or a placed mirror.
  Cell cellAt(int row, int col) => _placed[(row, col)] ?? level.grid[row][col];

  bool isPlaced(int row, int col) => _placed.containsKey((row, col));

  /// Whether the player may put a mirror here: an empty square of the
  /// level's own.
  bool isFree(int row, int col) => level.grid[row][col] == Cell.empty;

  List<(int, int)> get targets => [
    for (var r = 0; r < size; r++)
      for (var c = 0; c < size; c++)
        if (level.grid[r][c] == Cell.target) (r, c),
  ];

  // ── The beam ───────────────────────────────────────────────────────────

  /// Traces the beam: the squares it lights, in order. It stops at a wall,
  /// at the edge, or when it starts to repeat itself.
  BeamPath get beam => traceBeam((r, c) => cellAt(r, c));

  BeamPath traceBeam(Cell Function(int row, int col) cell) {
    final path = <(int, int)>[];
    final seen = <(int, int, int, int)>{};
    var (r, c) = level.source;
    var h = level.heading;
    while (r >= 0 && r < size && c >= 0 && c < size) {
      if (!seen.add((r, c, h.$1, h.$2))) break;
      final here = cell(r, c);
      if (here == Cell.wall) break;
      path.add((r, c));
      h = reflect(here, h);
      r += h.$1;
      c += h.$2;
    }
    return path;
  }

  /// Targets the beam reaches now.
  Set<(int, int)> get litTargets {
    final lit = beam.toSet();
    return {
      for (final t in targets)
        if (lit.contains(t)) t,
    };
  }

  /// Whether the beam passes through every target, within the mirrors
  /// allowed.
  bool get isSolved => mirrorsLeft >= 0 && litTargets.length == targets.length;

  // ── Placing ────────────────────────────────────────────────────────────

  /// Cycles a free square: empty → `/` → `\` → empty. A new mirror needs
  /// one left to place.
  bool cycle(int row, int col) {
    if (isSolved || !isFree(row, col)) return false;
    final now = _placed[(row, col)];
    switch (now) {
      case null:
        if (mirrorsLeft <= 0) return false;
        _placed[(row, col)] = Cell.slash;
      case Cell.slash:
        _placed[(row, col)] = Cell.backslash;
      default:
        _placed.remove((row, col));
    }
    _moves++;
    return true;
  }

  /// Sets a free square directly. For hints and tests.
  bool place(int row, int col, Cell? mirror) {
    if (!isFree(row, col)) return false;
    if (mirror == null) {
      if (_placed.remove((row, col)) == null) return false;
    } else {
      if (_placed[(row, col)] == mirror) return false;
      if (!_placed.containsKey((row, col)) && mirrorsLeft <= 0) return false;
      _placed[(row, col)] = mirror;
    }
    _moves++;
    return true;
  }

  void reset() {
    _placed.clear();
    _moves = 0;
  }

  // ── Solving ────────────────────────────────────────────────────────────

  /// The fewest mirrors that light every target, with a placement doing
  /// it, or null if none does within [limit].
  ///
  /// Follows the beam from the source. At each free square it reaches it
  /// may go on straight or meet a new mirror either way; a square the
  /// beam has already crossed straight cannot take a mirror later, since
  /// that would change the path already traced. Tried with budgets 0, 1,
  /// 2… so the first answer uses the fewest mirrors.
  static (int, Map<(int, int), Cell>)? solve(
    MirrorLevel level, {
    int limit = 8,
  }) {
    final n = level.size;
    final targetCount = [
      for (final row in level.grid)
        for (final c in row)
          if (c == Cell.target) c,
    ].length;

    for (var budget = 0; budget <= limit; budget++) {
      final placed = <(int, int), Cell>{};
      final crossed = <(int, int)>{};

      bool go(
        int r,
        int c,
        Heading h,
        Set<(int, int)> lit,
        int left,
        Set<(int, int, int, int)> seen,
      ) {
        while (true) {
          if (r < 0 || r >= n || c < 0 || c >= n) {
            return lit.length == targetCount;
          }
          if (!seen.add((r, c, h.$1, h.$2))) return lit.length == targetCount;
          final base = level.grid[r][c];
          if (base == Cell.wall) return lit.length == targetCount;
          if (base == Cell.target) lit = {...lit, (r, c)};
          if (lit.length == targetCount) return true;

          final own = placed[(r, c)];
          if (base == Cell.empty && own == null && !crossed.contains((r, c))) {
            // A choice: a new mirror here, either way, if one is left.
            if (left > 0) {
              for (final m in const [Cell.slash, Cell.backslash]) {
                placed[(r, c)] = m;
                final nh = reflect(m, h);
                if (go(r + nh.$1, c + nh.$2, nh, lit, left - 1, {...seen})) {
                  return true;
                }
                placed.remove((r, c));
              }
            }
            crossed.add((r, c));
            final ok = go(r + h.$1, c + h.$2, h, lit, left, seen);
            if (!ok) crossed.remove((r, c));
            return ok;
          }
          h = reflect(own ?? base, h);
          r += h.$1;
          c += h.$2;
        }
      }

      final (sr, sc) = level.source;
      if (go(sr, sc, level.heading, const {}, budget, {})) {
        return (placed.length, Map.of(placed));
      }
    }
    return null;
  }

  /// One step towards a fewest-mirror solution: removes a mirror that is
  /// not in it, or places one that is. Returns the square changed.
  (int, int)? hint() {
    if (isSolved) return null;
    final answer = solve(level, limit: level.mirrors);
    if (answer == null) return null;
    final (_, want) = answer;
    for (final MapEntry(:key, :value) in _placed.entries.toList()) {
      if (want[key] != value) {
        place(key.$1, key.$2, null);
        return key;
      }
    }
    for (final MapEntry(:key, :value) in want.entries) {
      if (_placed[key] != value) {
        place(key.$1, key.$2, value);
        return key;
      }
    }
    return null;
  }
}

// ── Making levels ────────────────────────────────────────────────────────

/// How a level is shaped.
class LevelSpec {
  final int size;
  final int turns;
  final int targets;
  final int walls;
  final int fixedMirrors;

  const LevelSpec({
    required this.size,
    required this.turns,
    required this.targets,
    required this.walls,
    required this.fixedMirrors,
  });
}

/// Makes a level from [seed]: walks a beam with [LevelSpec.turns] turns,
/// puts the targets along it, scatters walls and fixed mirrors off the
/// beam, then lets the solver say how few mirrors it truly needs. Returns
/// null if the attempt is no good; the caller tries the next seed.
MirrorLevel? makeLevel(LevelSpec spec, int seed) {
  final random = Random(seed);
  final n = spec.size;
  final grid = List.generate(n, (_) => List.filled(n, Cell.empty));

  // The source: a square on a random edge, heading inwards.
  final side = random.nextInt(4);
  final along = random.nextInt(n);
  final (source, heading) = switch (side) {
    0 => ((0, along), (1, 0)),
    1 => ((along, n - 1), (0, -1)),
    2 => ((n - 1, along), (-1, 0)),
    _ => ((along, 0), (0, 1)),
  };

  // Walk the beam: straight runs, then a turn, never crossing itself.
  final path = <(int, int)>[];
  final turns = <(int, int)>{};
  var (r, c) = source;
  var h = heading;
  for (var t = 0; t <= spec.turns; t++) {
    final run = 1 + random.nextInt(n - 1);
    for (var s = 0; s < run; s++) {
      if (r < 0 || r >= n || c < 0 || c >= n) return null;
      if (path.contains((r, c))) return null;
      path.add((r, c));
      if (s < run - 1) {
        r += h.$1;
        c += h.$2;
      }
    }
    if (t == spec.turns) break;
    // Turn at this square.
    final m = random.nextBool() ? Cell.slash : Cell.backslash;
    turns.add((r, c));
    h = reflect(m, h);
    r += h.$1;
    c += h.$2;
  }
  // Run on to the edge.
  r += h.$1;
  c += h.$2;
  while (r >= 0 && r < n && c >= 0 && c < n) {
    if (path.contains((r, c))) return null;
    path.add((r, c));
    r += h.$1;
    c += h.$2;
  }

  // Targets: on the path, never on a turn, the last after the last turn.
  final candidates = [
    for (var i = 0; i < path.length; i++)
      if (!turns.contains(path[i]) && path[i] != source) i,
  ];
  if (candidates.length < spec.targets) return null;
  final lastTurn = turns.isEmpty ? 0 : path.indexOf(turns.last);
  final after = candidates.where((i) => i > lastTurn).toList();
  if (after.isEmpty) return null;
  final chosen = <int>{after[random.nextInt(after.length)]};
  final rest = List.of(candidates)..shuffle(random);
  for (final i in rest) {
    if (chosen.length >= spec.targets) break;
    chosen.add(i);
  }
  for (final i in chosen) {
    final (tr, tc) = path[i];
    grid[tr][tc] = Cell.target;
  }

  // Decoys off the path.
  final onPath = path.toSet();
  final off = [
    for (var rr = 0; rr < n; rr++)
      for (var cc = 0; cc < n; cc++)
        if (!onPath.contains((rr, cc))) (rr, cc),
  ]..shuffle(random);
  var k = 0;
  for (var w = 0; w < spec.walls && k < off.length; w++, k++) {
    grid[off[k].$1][off[k].$2] = Cell.wall;
  }
  for (var m = 0; m < spec.fixedMirrors && k < off.length; m++, k++) {
    grid[off[k].$1][off[k].$2] = random.nextBool()
        ? Cell.slash
        : Cell.backslash;
  }

  final draft = MirrorLevel(
    grid: grid,
    source: source,
    heading: heading,
    mirrors: spec.turns,
  );
  final answer = MirrorGame.solve(draft, limit: spec.turns);
  if (answer == null) return null;
  // The level allows exactly the fewest mirrors that do it.
  return MirrorLevel(
    grid: grid,
    source: source,
    heading: heading,
    mirrors: answer.$1,
  );
}

/// The levels: each a shape and the seed that makes it. Every seed was
/// chosen so the level's fewest mirrors equals its turns — no shortcut
/// through it uses fewer — and the tests rebuild and re-solve them all.
const List<(LevelSpec, int)> kMirrorLevels = [
  (LevelSpec(size: 6, turns: 1, targets: 1, walls: 2, fixedMirrors: 1), 100),
  (LevelSpec(size: 6, turns: 2, targets: 2, walls: 3, fixedMirrors: 1), 104),
  (LevelSpec(size: 6, turns: 2, targets: 2, walls: 3, fixedMirrors: 2), 111),
  (LevelSpec(size: 6, turns: 2, targets: 3, walls: 4, fixedMirrors: 2), 122),
  (LevelSpec(size: 6, turns: 3, targets: 2, walls: 4, fixedMirrors: 2), 143),
  (LevelSpec(size: 7, turns: 3, targets: 2, walls: 5, fixedMirrors: 2), 144),
  (LevelSpec(size: 7, turns: 3, targets: 3, walls: 5, fixedMirrors: 3), 151),
  (LevelSpec(size: 7, turns: 3, targets: 3, walls: 6, fixedMirrors: 3), 165),
  (LevelSpec(size: 7, turns: 4, targets: 3, walls: 6, fixedMirrors: 3), 248),
  (LevelSpec(size: 7, turns: 4, targets: 3, walls: 7, fixedMirrors: 3), 253),
  (LevelSpec(size: 7, turns: 4, targets: 4, walls: 7, fixedMirrors: 4), 305),
  (LevelSpec(size: 8, turns: 4, targets: 3, walls: 8, fixedMirrors: 4), 435),
  (LevelSpec(size: 8, turns: 4, targets: 4, walls: 8, fixedMirrors: 4), 485),
  (LevelSpec(size: 8, turns: 5, targets: 3, walls: 8, fixedMirrors: 4), 856),
  (LevelSpec(size: 8, turns: 5, targets: 4, walls: 9, fixedMirrors: 5), 1474),
  (LevelSpec(size: 8, turns: 5, targets: 4, walls: 10, fixedMirrors: 5), 1898),
  (LevelSpec(size: 8, turns: 6, targets: 4, walls: 10, fixedMirrors: 5), 2925),
  (LevelSpec(size: 8, turns: 6, targets: 5, walls: 10, fixedMirrors: 6), 4222),
  (LevelSpec(size: 8, turns: 6, targets: 5, walls: 12, fixedMirrors: 6), 5437),
  (LevelSpec(size: 8, turns: 7, targets: 5, walls: 12, fixedMirrors: 6), 12294),
];

/// Level [index], built from its seed.
MirrorLevel levelAt(int index) {
  final (spec, seed) = kMirrorLevels[index];
  return makeLevel(spec, seed)!;
}
