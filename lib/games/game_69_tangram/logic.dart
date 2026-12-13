/// Pure Tangram logic — no Flutter dependencies.
///
/// Seven classic pieces — two large triangles, a medium triangle, two
/// small triangles, a square and a parallelogram — fill a silhouette
/// without overlapping.
///
/// ## Geometry
///
/// The classic set is drawn turned 45° from its usual picture, which puts
/// every corner of every piece on a whole-number grid point and every edge
/// along a grid line or a grid diagonal. Cut each grid square into four
/// quarters by its diagonals, and every piece is then *exactly* a set of
/// quarters: a small triangle is 2, the square, medium triangle and
/// parallelogram 4 each, a large triangle 8 — 32 in all.
///
/// So a placed piece is a set of quarters, and a puzzle is solved when the
/// pieces' quarters are disjoint and together are exactly the
/// silhouette's. That is an exact test with no tolerance, and it accepts
/// any arrangement that fills the shape, not one stored answer. Pieces
/// turn in quarter turns and the parallelogram can be flipped; every
/// puzzle has a solution in those orientations, which the tests confirm
/// with an exact-cover solver.
///
/// ## What this replaces
///
/// The shipped game was not a tangram. Its seven pieces were squares
/// joined edge to edge — an L, a T, an S, a Z, a 2×2 and a seven-square
/// blob, with no triangle and no parallelogram — and its "silhouette" was
/// those blocks dropped at random spots on an 8×8 grid. Nothing could be
/// rotated, and the win check demanded each piece on the exact square the
/// scatter had chosen.
library;

import 'dart:math';

/// A quarter of a grid square: row, column, and which quarter.
///
/// Quarters are 0 north, 1 east, 2 south, 3 west.
typedef Quarter = (int, int, int);

/// The seven pieces, as polygons in their starting orientation.
enum TanKind {
  large(name: 'Large triangle', corners: [(0, 0), (2, 0), (0, 2)]),
  medium(name: 'Medium triangle', corners: [(0, 0), (2, 0), (1, 1)]),
  small(name: 'Small triangle', corners: [(0, 0), (1, 0), (0, 1)]),
  square(name: 'Square', corners: [(0, 0), (1, 0), (1, 1), (0, 1)]),
  parallelogram(
    name: 'Parallelogram',
    corners: [(0, 0), (1, 0), (2, 1), (1, 1)],
  );

  final String name;

  /// Corners as (x, y), x to the right and y down.
  final List<(int, int)> corners;

  const TanKind({required this.name, required this.corners});
}

/// The classic set, in tray order.
const List<TanKind> kTans = [
  TanKind.large,
  TanKind.large,
  TanKind.medium,
  TanKind.small,
  TanKind.small,
  TanKind.square,
  TanKind.parallelogram,
];

/// One of a piece's orientations: its corners and its quarters, both
/// moved so the bounding box starts at (0, 0).
class Orientation {
  final List<(int, int)> corners;
  final Set<Quarter> quarters;
  final int width;
  final int height;

  Orientation(this.corners)
    : width = corners.map((p) => p.$1).reduce(max),
      height = corners.map((p) => p.$2).reduce(max),
      quarters = quartersOf(corners);
}

/// The centre of a quarter, as (x, y). Never on a grid line or diagonal.
(double, double) quarterCentre(Quarter q) {
  final (r, c, k) = q;
  return switch (k) {
    0 => (c + 0.5, r + 1 / 6),
    1 => (c + 5 / 6, r + 0.5),
    2 => (c + 0.5, r + 5 / 6),
    _ => (c + 1 / 6, r + 0.5),
  };
}

/// Whether (x, y) lies inside [polygon] (even-odd rule).
bool pointInPolygon(double x, double y, List<(int, int)> polygon) {
  var inside = false;
  for (var i = 0, j = polygon.length - 1; i < polygon.length; j = i++) {
    final (xi, yi) = polygon[i];
    final (xj, yj) = polygon[j];
    if ((yi > y) != (yj > y) && x < (xj - xi) * (y - yi) / (yj - yi) + xi) {
      inside = !inside;
    }
  }
  return inside;
}

/// The quarters a polygon with grid corners covers.
Set<Quarter> quartersOf(List<(int, int)> polygon) {
  final xs = polygon.map((p) => p.$1);
  final ys = polygon.map((p) => p.$2);
  final out = <Quarter>{};
  for (var r = ys.reduce(min); r < ys.reduce(max); r++) {
    for (var c = xs.reduce(min); c < xs.reduce(max); c++) {
      for (var k = 0; k < 4; k++) {
        final (x, y) = quarterCentre((r, c, k));
        if (pointInPolygon(x, y, polygon)) out.add((r, c, k));
      }
    }
  }
  return out;
}

/// Every distinct orientation of [kind], quarter turns then flips.
///
/// Index 0 is the starting orientation; turning steps through 0–3 and a
/// flip adds 4. Identical-looking orientations are kept, so turning a
/// square still counts as a turn, but [distinctOrientations] dedupes them
/// for the solver.
List<Orientation> orientationsOf(TanKind kind) {
  final result = <Orientation>[];
  for (var flip = 0; flip < 2; flip++) {
    for (var turn = 0; turn < 4; turn++) {
      var points = [
        for (final (x, y) in kind.corners) flip == 1 ? (-x, y) : (x, y),
      ];
      for (var t = 0; t < turn; t++) {
        // A quarter turn clockwise on screen, where y points down.
        points = [for (final (x, y) in points) (-y, x)];
      }
      final minX = points.map((p) => p.$1).reduce(min);
      final minY = points.map((p) => p.$2).reduce(min);
      result.add(
        Orientation([for (final (x, y) in points) (x - minX, y - minY)]),
      );
    }
  }
  return result;
}

/// The orientations of [kind] that differ as shapes.
List<Orientation> distinctOrientations(TanKind kind) {
  final seen = <String>{};
  return [
    for (final o in orientationsOf(kind))
      if (seen.add(_shapeKey(o.quarters))) o,
  ];
}

String _shapeKey(Set<Quarter> quarters) {
  final sorted = quarters.toList()
    ..sort(
      (a, b) => a.$1 != b.$1
          ? a.$1 - b.$1
          : a.$2 != b.$2
          ? a.$2 - b.$2
          : a.$3 - b.$3,
    );
  return sorted.join();
}

final Map<TanKind, List<Orientation>> _orientations = {
  for (final kind in TanKind.values) kind: orientationsOf(kind),
};

/// A silhouette to fill: the union of one or more polygons with grid
/// corners, as (x, y).
class TangramPuzzle {
  final String name;
  final List<List<(int, int)>> parts;

  const TangramPuzzle(this.name, this.parts);

  Set<Quarter> get quarters => {for (final p in parts) ...quartersOf(p)};

  Iterable<(int, int)> get _corners => parts.expand((p) => p);

  int get minX => _corners.map((p) => p.$1).reduce(min);
  int get minY => _corners.map((p) => p.$2).reduce(min);
  int get width => _corners.map((p) => p.$1).reduce(max) - minX;
  int get height => _corners.map((p) => p.$2).reduce(max) - minY;
}

/// The quarters sharing an edge with [q].
List<Quarter> quarterNeighbours(Quarter q) {
  final (r, c, k) = q;
  return [
    (r, c, (k + 1) % 4),
    (r, c, (k + 3) % 4),
    switch (k) {
      0 => (r - 1, c, 2),
      1 => (r, c + 1, 3),
      2 => (r + 1, c, 0),
      _ => (r, c - 1, 1),
    },
  ];
}

/// Whether [quarters] form one piece, joined edge to edge.
bool isConnected(Set<Quarter> quarters) {
  if (quarters.isEmpty) return false;
  final seen = <Quarter>{quarters.first};
  final stack = [quarters.first];
  while (stack.isNotEmpty) {
    for (final n in quarterNeighbours(stack.removeLast())) {
      if (quarters.contains(n) && seen.add(n)) stack.add(n);
    }
  }
  return seen.length == quarters.length;
}

/// The edges of [quarters] that face outward, as pairs of (x, y) points.
///
/// Used to draw the silhouette's border. Each quarter has one grid edge
/// and two half-diagonals; an edge is on the border when the quarter
/// across it is not in the set.
List<((double, double), (double, double))> outlineOf(Set<Quarter> quarters) {
  final edges = <((double, double), (double, double))>[];
  for (final q in quarters) {
    final (r, c, k) = q;
    final x = c.toDouble(), y = r.toDouble();
    final centre = (x + 0.5, y + 0.5);
    // The quarter's two grid corners, clockwise.
    final (a, b) = switch (k) {
      0 => ((x, y), (x + 1, y)),
      1 => ((x + 1, y), (x + 1, y + 1)),
      2 => ((x + 1, y + 1), (x, y + 1)),
      _ => ((x, y + 1), (x, y)),
    };
    final [next, prev, across] = quarterNeighbours(q);
    if (!quarters.contains(across)) edges.add((a, b));
    if (!quarters.contains(next)) edges.add((b, centre));
    if (!quarters.contains(prev)) edges.add((centre, a));
  }
  return edges;
}

/// Where a piece sits on the board: its orientation and the top-left of
/// its bounding box.
typedef Placement = ({int orientation, int top, int left});

/// A tangram puzzle being played.
class TangramGame {
  /// The board, in grid units. Every silhouette fits with room around it.
  static const int boardSize = 8;

  final List<TangramPuzzle> puzzles;

  int _index;
  late Set<Quarter> _target;

  /// Each piece's orientation, kept while it waits in the tray too.
  final List<int> _orientation = List.filled(kTans.length, 0);

  /// Each piece's position, or null while it is in the tray.
  final List<(int, int)?> _position = List.filled(kTans.length, null);

  int _moves = 0;

  List<Placement>? _solution;

  TangramGame({List<TangramPuzzle>? puzzles, int index = 0})
    : puzzles = puzzles ?? kPuzzles,
      _index = index {
    _load();
  }

  // ── Reading ────────────────────────────────────────────────────────────

  int get index => _index;

  TangramPuzzle get puzzle => puzzles[_index];

  int get moves => _moves;

  /// The silhouette's quarters, placed in the middle of the board.
  Set<Quarter> get target => _target;

  late (int, int) _offset;

  TanKind kindOf(int piece) => kTans[piece];

  int orientationOf(int piece) => _orientation[piece];

  Orientation shapeOf(int piece) =>
      _orientations[kTans[piece]]![_orientation[piece]];

  bool isPlaced(int piece) => _position[piece] != null;

  (int, int)? positionOf(int piece) => _position[piece];

  int get placedCount => _position.where((p) => p != null).length;

  /// The quarters a placed piece covers on the board; empty in the tray.
  Set<Quarter> quartersOfPiece(int piece) {
    final at = _position[piece];
    if (at == null) return const {};
    final (top, left) = at;
    return {
      for (final (r, c, k) in shapeOf(piece).quarters) (r + top, c + left, k),
    };
  }

  /// The corners of a placed piece on the board, as (x, y).
  List<(int, int)> cornersOfPiece(int piece) {
    final at = _position[piece];
    if (at == null) return const [];
    final (top, left) = at;
    return [for (final (x, y) in shapeOf(piece).corners) (x + left, y + top)];
  }

  /// How many pieces cover each quarter.
  Map<Quarter, int> get coverage {
    final count = <Quarter, int>{};
    for (var i = 0; i < kTans.length; i++) {
      for (final q in quartersOfPiece(i)) {
        count[q] = (count[q] ?? 0) + 1;
      }
    }
    return count;
  }

  /// Quarters covered by more than one piece.
  Set<Quarter> get overlaps => {
    for (final MapEntry(:key, :value) in coverage.entries)
      if (value > 1) key,
  };

  /// Covered quarters outside the silhouette.
  Set<Quarter> get spill => {
    for (final q in coverage.keys)
      if (!_target.contains(q)) q,
  };

  /// Silhouette quarters nothing covers yet.
  int get uncovered => _target.where((q) => !coverage.containsKey(q)).length;

  /// Pieces that overlap another or stick out of the silhouette.
  Set<int> get misplacedPieces {
    final count = coverage;
    return {
      for (var i = 0; i < kTans.length; i++)
        if (quartersOfPiece(
          i,
        ).any((q) => (count[q] ?? 0) > 1 || !_target.contains(q)))
          i,
    };
  }

  /// Whether the pieces fill the silhouette exactly.
  ///
  /// Judged by coverage, so any arrangement that fills the shape wins —
  /// the old check demanded each piece on one stored square.
  bool get isSolved {
    final count = coverage;
    if (count.length != _target.length) return false;
    for (final MapEntry(:key, :value) in count.entries) {
      if (value != 1 || !_target.contains(key)) return false;
    }
    return true;
  }

  // ── Playing ────────────────────────────────────────────────────────────

  /// Puts a piece on the board with its bounding box's top-left at
  /// ([top], [left]). It may overlap others — the player sorts that out —
  /// but must lie wholly on the board.
  bool place(int piece, int top, int left) {
    if (!_validPiece(piece)) return false;
    final shape = shapeOf(piece);
    if (top < 0 ||
        left < 0 ||
        top + shape.height > boardSize ||
        left + shape.width > boardSize) {
      return false;
    }
    if (_position[piece] == (top, left)) return false;
    _position[piece] = (top, left);
    _moves++;
    return true;
  }

  /// Sends a piece back to the tray.
  bool remove(int piece) {
    if (!_validPiece(piece) || _position[piece] == null) return false;
    _position[piece] = null;
    _moves++;
    return true;
  }

  /// Turns a piece a quarter turn clockwise.
  bool rotate(int piece) {
    if (!_validPiece(piece)) return false;
    final current = _orientation[piece];
    final flipped = current >= 4 ? 4 : 0;
    return _reorient(piece, flipped + (current % 4 + 1) % 4);
  }

  /// Flips a piece left to right. Only the parallelogram looks different
  /// flipped, but any piece may be flipped.
  bool flip(int piece) {
    if (!_validPiece(piece)) return false;
    final current = _orientation[piece];
    // Flipping, then reading the turn the other way, keeps the piece in
    // the same quarter-turn family.
    final turn = current % 4;
    final next = current >= 4 ? (4 - turn) % 4 : 4 + (4 - turn) % 4;
    return _reorient(piece, next);
  }

  /// Changes a piece's orientation about its centre, keeping a placed
  /// piece on the board.
  bool _reorient(int piece, int orientation) {
    final before = shapeOf(piece);
    _orientation[piece] = orientation;
    final after = shapeOf(piece);
    final at = _position[piece];
    if (at != null) {
      final (top, left) = at;
      // Keep the centre of the bounding box where it was.
      final nt = (top + (before.height - after.height) / 2).round();
      final nl = (left + (before.width - after.width) / 2).round();
      _position[piece] = (
        nt.clamp(0, boardSize - after.height),
        nl.clamp(0, boardSize - after.width),
      );
    }
    _moves++;
    return true;
  }

  bool _validPiece(int piece) => piece >= 0 && piece < kTans.length;

  /// Sends every piece back to the tray, unturned.
  void reset() {
    for (var i = 0; i < kTans.length; i++) {
      _orientation[i] = 0;
      _position[i] = null;
    }
    _moves = 0;
  }

  /// Moves to puzzle [value].
  void selectPuzzle(int value) {
    _index = value.clamp(0, puzzles.length - 1);
    _load();
  }

  void _load() {
    final p = puzzle;
    _offset = (
      (boardSize - p.height) ~/ 2 - p.minY,
      (boardSize - p.width) ~/ 2 - p.minX,
    );
    final (dr, dc) = _offset;
    _target = {for (final (r, c, k) in p.quarters) (r + dr, c + dc, k)};
    _solution = null;
    reset();
  }

  // ── Hints ──────────────────────────────────────────────────────────────

  /// One way to fill the silhouette, found on demand.
  List<Placement>? get solution => _solution ??= solve(_target);

  /// Moves one piece to where the solution has it. Returns the piece.
  ///
  /// The two large triangles are interchangeable, as are the two small
  /// ones, so a piece already sitting on either matching spot counts as
  /// right. Anything in the way goes back to the tray.
  int? hint() {
    final answer = solution;
    if (answer == null || isSolved) return null;

    // Which answer spots are already taken by a matching piece.
    final settled = <int>{};
    final spotTaken = List.filled(answer.length, false);
    for (var s = 0; s < answer.length; s++) {
      final spot = answer[s];
      final want = _orientations[kTans[s]]![spot.orientation].quarters
          .map((q) => (q.$1 + spot.top, q.$2 + spot.left, q.$3))
          .toSet();
      for (var i = 0; i < kTans.length; i++) {
        if (settled.contains(i) || kTans[i] != kTans[s]) continue;
        if (_sameSet(quartersOfPiece(i), want)) {
          settled.add(i);
          spotTaken[s] = true;
          break;
        }
      }
    }

    for (var s = 0; s < answer.length; s++) {
      if (spotTaken[s]) continue;
      // A piece of the right kind, not already settled elsewhere.
      final piece = [
        for (var i = 0; i < kTans.length; i++)
          if (kTans[i] == kTans[s] && !settled.contains(i)) i,
      ].first;
      final spot = answer[s];
      _orientation[piece] = spot.orientation;
      _position[piece] = (spot.top, spot.left);
      final mine = quartersOfPiece(piece);
      for (var i = 0; i < kTans.length; i++) {
        if (i == piece) continue;
        if (quartersOfPiece(i).any(mine.contains)) _position[i] = null;
      }
      _moves++;
      return piece;
    }
    return null;
  }

  static bool _sameSet(Set<Quarter> a, Set<Quarter> b) =>
      a.length == b.length && a.containsAll(b);

  // ── Solving ────────────────────────────────────────────────────────────

  /// Finds one way to cover [target] exactly with the seven pieces, as a
  /// placement per piece in [kTans] order, or null if there is none.
  ///
  /// Exact cover: take the first uncovered quarter in reading order and
  /// try every piece and orientation that covers it without leaving the
  /// target or overlapping. Identical pieces are tried once per kind.
  static List<Placement>? solve(Set<Quarter> target) {
    final ordered = target.toList()
      ..sort(
        (a, b) => a.$1 != b.$1
            ? a.$1 - b.$1
            : a.$2 != b.$2
            ? a.$2 - b.$2
            : a.$3 - b.$3,
      );
    final covered = <Quarter>{};
    final used = List.filled(kTans.length, false);
    final answer = List<Placement?>.filled(kTans.length, null);

    // For each piece kind, its distinct orientations with their indexes
    // in the full list, so the answer names a real orientation.
    final options = {
      for (final kind in TanKind.values)
        kind: [
          for (final o in distinctOrientations(kind))
            (
              _orientations[kind]!.indexWhere(
                (full) => _shapeKey(full.quarters) == _shapeKey(o.quarters),
              ),
              o,
            ),
        ],
    };

    bool search() {
      final next = ordered.firstWhere(
        (q) => !covered.contains(q),
        orElse: () => (-1, -1, -1),
      );
      if (next.$1 < 0) return used.every((u) => u);

      final tried = <TanKind>{};
      for (var i = 0; i < kTans.length; i++) {
        if (used[i] || !tried.add(kTans[i])) continue;
        for (final (index, shape) in options[kTans[i]]!) {
          // Line the shape up so one of its quarters lands on [next].
          for (final (r, c, k) in shape.quarters) {
            if (k != next.$3) continue;
            final top = next.$1 - r;
            final left = next.$2 - c;
            final cells = [
              for (final (qr, qc, qk) in shape.quarters)
                (qr + top, qc + left, qk),
            ];
            if (cells.any((q) => !target.contains(q) || covered.contains(q))) {
              continue;
            }
            // [next] is the first uncovered quarter, so nothing earlier in
            // reading order may be left for later.
            covered.addAll(cells);
            used[i] = true;
            answer[i] = (orientation: index, top: top, left: left);
            if (search()) return true;
            covered.removeAll(cells);
            used[i] = false;
            answer[i] = null;
          }
        }
      }
      return false;
    }

    if (target.length != 32) return null;
    return search() ? [for (final p in answer) p!] : null;
  }
}

/// The puzzles, roughly easiest first.
///
/// Each is the union of the polygons listed, corners as (x, y). The tests
/// check every one has area 8 (32 quarters), is one connected shape,
/// differs from every other, and can be filled by the seven pieces —
/// found by the exact-cover solver, not assumed.
const List<TangramPuzzle> kPuzzles = [
  TangramPuzzle('Square', [
    [(2, 0), (4, 2), (2, 4), (0, 2)],
  ]),
  TangramPuzzle('Rectangle', [
    [(0, 0), (4, 0), (4, 2), (0, 2)],
  ]),
  TangramPuzzle('Triangle', [
    [(0, 0), (4, 0), (0, 4)],
  ]),
  TangramPuzzle('Parallelogram', [
    [(0, 0), (4, 0), (6, 2), (2, 2)],
  ]),
  TangramPuzzle('Trapezoid', [
    [(2, 0), (4, 0), (6, 2), (0, 2)],
  ]),
  TangramPuzzle('House', [
    [(0, 2), (2, 0), (4, 2)],
    [(1, 2), (3, 2), (3, 4), (1, 4)],
  ]),
  TangramPuzzle('Arrow', [
    [(2, 1), (4, 1), (4, 3), (2, 3)],
    [(4, 0), (4, 4), (6, 2)],
  ]),
  TangramPuzzle('Hexagon', [
    [(1, 0), (4, 0), (5, 1), (4, 2), (1, 2), (0, 1)],
  ]),
  TangramPuzzle('Sailboat', [
    [(0, 3), (2, 1), (4, 3), (5, 3), (4, 4), (1, 4)],
  ]),
  TangramPuzzle('Tent', [
    [(0, 3), (3, 0), (6, 3), (4, 3), (3, 2), (2, 3)],
  ]),
  TangramPuzzle('Steps', [
    [(0, 0), (1, 0), (1, 1), (3, 1), (3, 2), (4, 2), (4, 3), (0, 3)],
  ]),
  TangramPuzzle('Bridge', [
    [(0, 0), (5, 0), (5, 2), (4, 2), (3, 1), (2, 1), (1, 2), (0, 2)],
  ]),
  TangramPuzzle('Letter T', [
    [(0, 0), (4, 0), (4, 1), (3, 1), (3, 3), (1, 3), (1, 1), (0, 1)],
  ]),
  TangramPuzzle('Boot', [
    [(0, 0), (2, 0), (2, 1), (3, 1), (3, 3), (0, 3)],
  ]),
  TangramPuzzle('Rocket', [
    [(1, 1), (2, 0), (3, 1), (3, 3), (4, 4), (0, 4), (1, 3)],
  ]),
  TangramPuzzle('Hourglass', [
    [(0, 0), (4, 0), (3, 1), (3, 2), (4, 3), (0, 3), (1, 2), (1, 1)],
  ]),
  TangramPuzzle('Lamp', [
    [
      (1, 0), (3, 0), (4, 1), (3, 1), (3, 2), //
      (4, 3), (0, 3), (1, 2), (1, 1), (0, 1),
    ],
  ]),
  TangramPuzzle('Chevron', [
    [(0, 0), (2, 0), (4, 2), (2, 4), (0, 4), (2, 2)],
  ]),
  TangramPuzzle('Signpost', [
    [(0, 0), (2, 0), (3, 1), (3, 2), (2, 3), (0, 3)],
  ]),
  TangramPuzzle('Turtle', [
    [(1, 0), (3, 0), (4, 1), (4, 2), (0, 2), (0, 1)],
    [(4, 1), (5, 1), (5, 2), (4, 2)],
  ]),
];
