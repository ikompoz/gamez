/// Pure Logic Jigsaw logic — no Flutter dependencies.
///
/// Square pieces each carry four edges. Arrange them in a square — placing
/// *and* turning them — so every pair of touching edges matches, with the
/// flat edges all round the outside.
///
/// The version this replaces left placement out of the puzzle entirely:
/// every piece began in its correct square and only needed turning, though
/// the brief is to "rotate and place". Nor did it have flat border edges,
/// so nothing told a corner piece from a middle one.
library;

import 'dart:math';

/// A flat edge, which belongs on the border.
const int kFlat = -1;

/// How many kinds of shaped edge there are.
const int kEdgeKinds = 4;

/// The edges of a piece: north, east, south, west.
typedef Edges = List<int>;

/// [edges] turned a quarter clockwise [turns] times.
Edges turned(Edges edges, int turns) {
  final t = turns % 4;
  return [for (var k = 0; k < 4; k++) edges[(k - t + 4) % 4]];
}

/// How large a puzzle to deal.
enum Difficulty {
  easy(size: 3),
  medium(size: 4),
  hard(size: 5);

  final int size;

  const Difficulty({required this.size});

  String get label => switch (this) {
    Difficulty.easy => 'Easy',
    Difficulty.medium => 'Medium',
    Difficulty.hard => 'Hard',
  };

  String get summary => '$size×$size';
}

/// A Logic Jigsaw being played.
class JigsawGame {
  final Random _random;
  Difficulty _difficulty;

  /// Every piece, by number, as dealt: its edges unturned.
  late List<Edges> _pieces;

  /// For each square: which piece is there, and how far it is turned.
  late List<List<(int, int)>> _grid;

  /// The arrangement the deal was made from.
  late List<List<(int, int)>> _solution;

  late List<List<(int, int)>> _start;

  int _moves = 0;

  JigsawGame({Difficulty difficulty = Difficulty.medium, Random? random})
    : _difficulty = difficulty,
      _random = random ?? Random() {
    deal();
  }

  /// A game from explicit pieces already in place, unturned. For tests.
  JigsawGame.fromPieces(int size, List<Edges> pieces)
    : _difficulty = Difficulty.medium,
      _random = Random(0) {
    if (pieces.length != size * size) {
      throw ArgumentError.value(pieces, 'pieces', 'need ${size * size}');
    }
    _pieces = [for (final p in pieces) List.of(p)];
    _grid = [
      for (var r = 0; r < size; r++)
        [for (var c = 0; c < size; c++) (r * size + c, 0)],
    ];
    _solution = [for (final row in _grid) List.of(row)];
    _start = [for (final row in _grid) List.of(row)];
  }

  // ── Reading ────────────────────────────────────────────────────────────

  Difficulty get difficulty => _difficulty;
  int get size => _grid.length;
  int get moves => _moves;

  /// The piece in a square, and its turn.
  (int, int) at(int row, int col) => _grid[row][col];

  /// The edges showing in a square, as turned.
  Edges edgesAt(int row, int col) {
    final (piece, turn) = _grid[row][col];
    return turned(_pieces[piece], turn);
  }

  /// The edge a square shows towards side [side] (0 N, 1 E, 2 S, 3 W).
  int edge(int row, int col, int side) => edgesAt(row, col)[side];

  // ── Judging ────────────────────────────────────────────────────────────

  /// Touching edge pairs that differ, each as (row, col, side) of the
  /// north or west square of the pair.
  Set<(int, int, int)> get mismatches {
    final out = <(int, int, int)>{};
    final n = size;
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        if (c + 1 < n && edge(r, c, 1) != edge(r, c + 1, 3)) out.add((r, c, 1));
        if (r + 1 < n && edge(r, c, 2) != edge(r + 1, c, 0)) out.add((r, c, 2));
      }
    }
    return out;
  }

  /// Border sides that are not flat, as (row, col, side).
  Set<(int, int, int)> get roughBorder {
    final out = <(int, int, int)>{};
    final n = size;
    for (var i = 0; i < n; i++) {
      if (edge(0, i, 0) != kFlat) out.add((0, i, 0));
      if (edge(n - 1, i, 2) != kFlat) out.add((n - 1, i, 2));
      if (edge(i, 0, 3) != kFlat) out.add((i, 0, 3));
      if (edge(i, n - 1, 1) != kFlat) out.add((i, n - 1, 1));
    }
    return out;
  }

  /// Whether every touching pair matches and the outside is all flat.
  ///
  /// Judged by the rules, so any arrangement that does it wins — the whole
  /// square turned a quarter, for one.
  bool get isSolved => mismatches.isEmpty && roughBorder.isEmpty;

  // ── Moving ─────────────────────────────────────────────────────────────

  /// Turns the piece in a square a quarter clockwise.
  bool rotate(int row, int col) {
    if (isSolved) return false;
    final (piece, turn) = _grid[row][col];
    _grid[row][col] = (piece, (turn + 1) % 4);
    _moves++;
    return true;
  }

  /// Swaps the pieces in two squares, keeping each piece's turn.
  bool swap((int, int) a, (int, int) b) {
    if (isSolved || a == b) return false;
    final pa = _grid[a.$1][a.$2];
    _grid[a.$1][a.$2] = _grid[b.$1][b.$2];
    _grid[b.$1][b.$2] = pa;
    _moves++;
    return true;
  }

  /// Back to the deal.
  void restart() {
    _grid = [for (final row in _start) List.of(row)];
    _moves = 0;
  }

  /// Puts one piece where, and how, the deal's arrangement has it:
  /// swapped into its square and turned right. Returns the square.
  (int, int)? hint() {
    if (isSolved) return null;
    final n = size;
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        final want = _solution[r][c];
        if (_grid[r][c] == want) continue;
        // Find the wanted piece and bring it here.
        for (var rr = 0; rr < n; rr++) {
          for (var cc = 0; cc < n; cc++) {
            if (_grid[rr][cc].$1 != want.$1) continue;
            final other = _grid[r][c];
            _grid[rr][cc] = other;
            _grid[r][c] = want;
            _moves++;
            return (r, c);
          }
        }
      }
    }
    return null;
  }

  void setDifficulty(Difficulty value) {
    _difficulty = value;
    deal();
  }

  // ── Dealing ────────────────────────────────────────────────────────────

  /// Deals a fresh puzzle: a solved square with random shaped edges inside
  /// and flat ones round the outside, then every piece moved and turned at
  /// random, keeping only deals that do not start solved.
  void deal() {
    final n = _difficulty.size;
    // Edges between rows (n + 1 lines of n) and between columns.
    while (true) {
      final across = [
        for (var line = 0; line <= n; line++)
          [
            for (var c = 0; c < n; c++)
              line == 0 || line == n ? kFlat : _random.nextInt(kEdgeKinds),
          ],
      ];
      final down = [
        for (var r = 0; r < n; r++)
          [
            for (var line = 0; line <= n; line++)
              line == 0 || line == n ? kFlat : _random.nextInt(kEdgeKinds),
          ],
      ];
      _pieces = [
        for (var r = 0; r < n; r++)
          for (var c = 0; c < n; c++)
            [across[r][c], down[r][c + 1], across[r + 1][c], down[r][c]],
      ];
      _solution = [
        for (var r = 0; r < n; r++)
          [for (var c = 0; c < n; c++) (r * n + c, 0)],
      ];

      final order = [for (var i = 0; i < n * n; i++) i]..shuffle(_random);
      _start = [
        for (var r = 0; r < n; r++)
          [for (var c = 0; c < n; c++) (order[r * n + c], _random.nextInt(4))],
      ];
      _grid = [for (final row in _start) List.of(row)];
      _moves = 0;
      if (!isSolved) return;
    }
  }

  /// Whether the deal's own arrangement obeys the rules. For tests.
  bool get solutionIsValid {
    final saved = _grid;
    _grid = [for (final row in _solution) List.of(row)];
    final ok = isSolved;
    _grid = saved;
    return ok;
  }

  /// Every piece as dealt, for checking a deal is fair. For tests.
  List<Edges> get pieces => [for (final p in _pieces) List.of(p)];

  /// Lays out the deal's own arrangement. For tests.
  void fillFromSolution() {
    _grid = [for (final row in _solution) List.of(row)];
  }
}
