/// Pure Pentomino Fit logic — no Flutter dependencies.
///
/// Pack all twelve pentominoes, turned and flipped as needed, into a
/// rectangle of 60 squares: 6×10, 5×12, 4×15 or 3×20.
///
/// The version this replaces was not that puzzle. Its board was 5×10 —
/// 50 squares for twelve pieces that cover 60 — and it was "solved" as
/// soon as the board was full, so two pieces were never used. And no
/// piece could be turned or flipped: each was stuck in the one
/// orientation it happened to be written in.
library;

import 'dart:math';

/// A square on the board: row, column.
typedef Cell = (int, int);

/// The twelve pentominoes, by their usual letters, as rows of `#`.
const Map<String, List<String>> kPentominoShapes = {
  'F': ['.##', '##.', '.#.'],
  'I': ['#####'],
  'L': ['####', '#...'],
  'N': ['##..', '.###'],
  'P': ['##', '##', '#.'],
  'T': ['###', '.#.', '.#.'],
  'U': ['#.#', '###'],
  'V': ['#..', '#..', '###'],
  'W': ['#..', '##.', '.##'],
  'X': ['.#.', '###', '.#.'],
  'Y': ['####', '.#..'],
  'Z': ['##.', '.#.', '.##'],
};

/// The letters, in tray order.
final List<String> kPentominoes = kPentominoShapes.keys.toList();

/// One orientation of a piece: its squares, with the bounding box at
/// (0, 0).
class Shape {
  final List<Cell> cells;
  final int height;
  final int width;

  Shape(List<Cell> cells)
    : cells = List.unmodifiable(cells..sort(_readingOrder)),
      height = cells.map((c) => c.$1).reduce(max) + 1,
      width = cells.map((c) => c.$2).reduce(max) + 1;

  String get key => cells.join();

  static int _readingOrder(Cell a, Cell b) =>
      a.$1 != b.$1 ? a.$1 - b.$1 : a.$2 - b.$2;
}

Shape _normalise(Iterable<Cell> cells) {
  final r0 = cells.map((c) => c.$1).reduce(min);
  final c0 = cells.map((c) => c.$2).reduce(min);
  return Shape([for (final (r, c) in cells) (r - r0, c - c0)]);
}

/// All eight orientations of a piece: index = flip × 4 + quarter turns.
///
/// Flipping mirrors left to right first; turning is clockwise on screen.
/// Duplicates are kept so the index always means the same thing; the
/// solver uses [distinctShapes].
List<Shape> orientationsOf(String letter) {
  final rows = kPentominoShapes[letter]!;
  final base = <Cell>[
    for (var r = 0; r < rows.length; r++)
      for (var c = 0; c < rows[r].length; c++)
        if (rows[r][c] == '#') (r, c),
  ];
  return [
    for (var flip = 0; flip < 2; flip++)
      for (var turn = 0; turn < 4; turn++)
        _normalise(
          base.map((cell) {
            var (r, c) = flip == 1 ? (cell.$1, -cell.$2) : cell;
            for (var t = 0; t < turn; t++) {
              (r, c) = (c, -r); // a quarter turn clockwise
            }
            return (r, c);
          }),
        ),
  ];
}

final Map<String, List<Shape>> _orientations = {
  for (final letter in kPentominoes) letter: orientationsOf(letter),
};

/// The orientations of a piece that differ, each with the first index in
/// [orientationsOf] that produces it.
List<(int, Shape)> distinctShapes(String letter) {
  final seen = <String>{};
  final all = _orientations[letter]!;
  return [
    for (var i = 0; i < all.length; i++)
      if (seen.add(all[i].key)) (i, all[i]),
  ];
}

/// The four rectangles twelve pentominoes can fill.
enum Board {
  sixByTen(rows: 6, cols: 10, label: '6×10'),
  fiveByTwelve(rows: 5, cols: 12, label: '5×12'),
  fourByFifteen(rows: 4, cols: 15, label: '4×15'),
  threeByTwenty(rows: 3, cols: 20, label: '3×20');

  final int rows;
  final int cols;
  final String label;

  const Board({required this.rows, required this.cols, required this.label});
}

/// A piece placed by a hint or the solver.
typedef Placement = ({int piece, int orientation, int top, int left});

/// What a hint found.
enum HintResult {
  /// A piece was placed.
  placed,

  /// Nothing to do: the board is already solved.
  solved,

  /// The pieces already down cannot be completed to a solution.
  deadEnd,

  /// The search ran out of time before deciding.
  unknown,
}

/// A Pentomino Fit game in progress.
class PentominoGame {
  Board _board;

  /// Which piece covers each square, or -1.
  late List<List<int>> _grid;

  final List<int> _orientation = List.filled(12, 0);
  final List<Cell?> _position = List.filled(12, null);

  int _moves = 0;
  int _seconds = 0;
  bool _started = false;

  PentominoGame({Board board = Board.sixByTen}) : _board = board {
    reset();
  }

  // ── Reading ────────────────────────────────────────────────────────────

  Board get board => _board;
  int get rows => _board.rows;
  int get cols => _board.cols;
  int get moves => _moves;
  int get seconds => _seconds;
  bool get isStarted => _started;

  String letterOf(int piece) => kPentominoes[piece];

  int orientationOf(int piece) => _orientation[piece];

  Shape shapeOf(int piece) =>
      _orientations[kPentominoes[piece]]![_orientation[piece]];

  bool isPlaced(int piece) => _position[piece] != null;

  Cell? positionOf(int piece) => _position[piece];

  int get placedCount => _position.where((p) => p != null).length;

  /// The piece covering a square, or null.
  int? pieceAt(int row, int col) {
    final v = _grid[row][col];
    return v < 0 ? null : v;
  }

  int get emptyCount {
    var total = 0;
    for (final row in _grid) {
      for (final v in row) {
        if (v < 0) total++;
      }
    }
    return total;
  }

  /// Whether all twelve pieces fill the rectangle.
  bool get isSolved => placedCount == 12 && emptyCount == 0;

  // ── Playing ────────────────────────────────────────────────────────────

  bool _inside(int r, int c) => r >= 0 && r < rows && c >= 0 && c < cols;

  /// Whether [piece], as it is turned now, fits with its bounding box at
  /// ([top], [left]). Its own squares do not count as in the way.
  bool canPlace(int piece, int top, int left) {
    for (final (r, c) in shapeOf(piece).cells) {
      final gr = top + r, gc = left + c;
      if (!_inside(gr, gc)) return false;
      final there = _grid[gr][gc];
      if (there >= 0 && there != piece) return false;
    }
    return true;
  }

  /// Puts [piece] down, moving it if it was already on the board.
  /// Pieces may not overlap.
  bool place(int piece, int top, int left) {
    if (piece < 0 || piece >= 12 || isSolved) return false;
    if (_position[piece] == (top, left)) return false;
    if (!canPlace(piece, top, left)) return false;
    _lift(piece);
    for (final (r, c) in shapeOf(piece).cells) {
      _grid[top + r][left + c] = piece;
    }
    _position[piece] = (top, left);
    _moves++;
    _started = true;
    return true;
  }

  /// Takes [piece] off the board, back to the tray.
  bool remove(int piece) {
    if (piece < 0 || piece >= 12 || !isPlaced(piece) || isSolved) {
      return false;
    }
    _lift(piece);
    _moves++;
    return true;
  }

  void _lift(int piece) {
    final at = _position[piece];
    if (at == null) return;
    for (final (r, c) in shapeOf(piece).cells) {
      _grid[at.$1 + r][at.$2 + c] = -1;
    }
    _position[piece] = null;
  }

  /// Turns a piece in the tray a quarter turn clockwise. A piece on the
  /// board must be picked up first.
  bool rotate(int piece) {
    if (piece < 0 || piece >= 12 || isPlaced(piece)) return false;
    final o = _orientation[piece];
    _orientation[piece] = (o ~/ 4) * 4 + (o % 4 + 1) % 4;
    return true;
  }

  /// Flips a piece in the tray left to right.
  bool flip(int piece) {
    if (piece < 0 || piece >= 12 || isPlaced(piece)) return false;
    final o = _orientation[piece];
    final turn = o % 4;
    // Mirroring a turned shape is the mirrored shape turned the other way.
    _orientation[piece] = o >= 4 ? (4 - turn) % 4 : 4 + (4 - turn) % 4;
    return true;
  }

  /// The top-left that puts [piece] as near as possible to centred on
  /// ([row], [col]) while staying on the board.
  Cell originFor(int piece, int row, int col) {
    final shape = shapeOf(piece);
    return (
      (row - (shape.height - 1) ~/ 2).clamp(0, rows - shape.height),
      (col - (shape.width - 1) ~/ 2).clamp(0, cols - shape.width),
    );
  }

  /// Advances the clock by a second, while the puzzle is being played.
  void tick() {
    if (_started && !isSolved) _seconds++;
  }

  /// Clears the board and sends every piece back, unturned.
  void reset() {
    _grid = List.generate(rows, (_) => List.filled(cols, -1));
    for (var i = 0; i < 12; i++) {
      _orientation[i] = 0;
      _position[i] = null;
    }
    _moves = 0;
    _seconds = 0;
    _started = false;
  }

  void setBoard(Board value) {
    _board = value;
    reset();
  }

  // ── Solving ────────────────────────────────────────────────────────────

  bool _lastSearchExhausted = false;

  /// Whether the last [solve] ran out of time before deciding.
  bool get lastSearchExhausted => _lastSearchExhausted;

  /// Finds placements for every piece not yet on the board that, with
  /// the pieces already down, fill the rectangle. Null if there are none
  /// or the search ran out of [within] (see [lastSearchExhausted]).
  ///
  /// Fills the first empty square, column by column, with each piece and
  /// orientation that covers it, and abandons a branch as soon as an
  /// enclosed gap is not a multiple of five squares — no set of
  /// pentominoes can fill it.
  List<Placement>? solve({Duration within = const Duration(seconds: 2)}) {
    final grid = [for (final row in _grid) List.of(row)];
    final used = [for (var i = 0; i < 12; i++) isPlaced(i)];
    final found = <Placement>[];
    final clock = Stopwatch()..start();
    var steps = 0;
    var ranOut = false;

    // Squares are filled column by column, down the short side first:
    // every board is wider than it is tall, and filling along the long
    // side leaves long ragged fronts. On 3×20 that took the first answer
    // from 4.6s to 33ms. Each orientation is keyed from
    // its first square in that order, so it can be laid with that square
    // on the first empty one.
    Cell firstDown(Shape shape) => shape.cells.reduce(
      (a, b) => (a.$2 < b.$2 || (a.$2 == b.$2 && a.$1 < b.$1)) ? a : b,
    );
    final options = [
      for (final letter in kPentominoes)
        [
          for (final (index, shape) in distinctShapes(letter))
            (index, shape, firstDown(shape)),
        ],
    ];

    bool gapsOk() {
      final seen = List.generate(rows, (_) => List.filled(cols, false));
      for (var r = 0; r < rows; r++) {
        for (var c = 0; c < cols; c++) {
          if (grid[r][c] >= 0 || seen[r][c]) continue;
          var size = 0;
          final stack = [(r, c)];
          seen[r][c] = true;
          while (stack.isNotEmpty) {
            final (cr, cc) = stack.removeLast();
            size++;
            for (final (dr, dc) in const [(1, 0), (-1, 0), (0, 1), (0, -1)]) {
              final nr = cr + dr, nc = cc + dc;
              if (!_inside(nr, nc) || seen[nr][nc] || grid[nr][nc] >= 0) {
                continue;
              }
              seen[nr][nc] = true;
              stack.add((nr, nc));
            }
          }
          if (size % 5 != 0) return false;
        }
      }
      return true;
    }

    bool search() {
      if (steps++ & 0x3FF == 0 && clock.elapsed >= within) ranOut = true;
      if (ranOut) return false;

      Cell? next;
      outer:
      for (var c = 0; c < cols; c++) {
        for (var r = 0; r < rows; r++) {
          if (grid[r][c] < 0) {
            next = (r, c);
            break outer;
          }
        }
      }
      if (next == null) return true;

      for (var p = 0; p < 12; p++) {
        if (used[p]) continue;
        for (final (index, shape, (ar, ac)) in options[p]) {
          final top = next.$1 - ar, left = next.$2 - ac;
          var fits = true;
          for (final (r, c) in shape.cells) {
            final gr = top + r, gc = left + c;
            if (!_inside(gr, gc) || grid[gr][gc] >= 0) {
              fits = false;
              break;
            }
          }
          if (!fits) continue;

          for (final (r, c) in shape.cells) {
            grid[top + r][left + c] = p;
          }
          used[p] = true;
          found.add((piece: p, orientation: index, top: top, left: left));
          if (gapsOk() && search()) return true;
          found.removeLast();
          used[p] = false;
          for (final (r, c) in shape.cells) {
            grid[top + r][left + c] = -1;
          }
          if (ranOut) return false;
        }
      }
      return false;
    }

    final ok = gapsOk() && search();
    _lastSearchExhausted = ranOut;
    return ok ? found : null;
  }

  /// Places one more piece from a solution that keeps every piece the
  /// player has put down, or says why it cannot.
  HintResult hint({Duration within = const Duration(seconds: 2)}) {
    if (isSolved) return HintResult.solved;
    final plan = solve(within: within);
    if (plan == null) {
      return _lastSearchExhausted ? HintResult.unknown : HintResult.deadEnd;
    }
    final next = plan.first;
    _orientation[next.piece] = next.orientation;
    place(next.piece, next.top, next.left);
    return HintResult.placed;
  }
}
