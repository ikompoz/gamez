/// Pure Block Puzzle logic — no Flutter dependencies.
///
/// Drop pieces from a hand of three onto a 10×10 grid. A full row or
/// column clears. Pieces cannot be rotated. When all three are placed a
/// new hand is dealt; the game ends when nothing in the hand fits.
///
/// The version this replaces gave the player no decision about where a
/// piece went. Tapping a piece in the tray put it at the first position
/// that fitted, scanning from the top-left, so the only choice in the
/// game was the order of three taps. It also played on 8×8 rather than
/// the 10×10 the catalogue specifies, scored nothing for placing a piece,
/// and offered L, J, S, Z and T in one orientation each although none can
/// be rotated.
library;

import 'dart:math';

/// A piece: the cells it covers, relative to its bounding box.
class Piece {
  /// Which family it belongs to, for colour.
  final int family;

  /// Covered cells, with the bounding box's top-left at (0, 0).
  final List<(int, int)> cells;

  final int height;
  final int width;

  Piece(this.family, this.cells)
      : height = cells.map((c) => c.$1).reduce(max) + 1,
        width = cells.map((c) => c.$2).reduce(max) + 1;

  /// Builds a piece from rows of `#` and `.`.
  factory Piece.parse(int family, List<String> rows) => Piece(family, [
        for (var r = 0; r < rows.length; r++)
          for (var c = 0; c < rows[r].length; c++)
            if (rows[r][c] == '#') (r, c),
      ]);

  int get size => cells.length;

  /// Rows of `#` and `.`, for tests and debugging.
  List<String> get rows => [
        for (var r = 0; r < height; r++)
          [
            for (var c = 0; c < width; c++)
              cells.contains((r, c)) ? '#' : '.',
          ].join(),
      ];

  @override
  String toString() => rows.join('/');
}

/// Every piece, grouped by family. A family is drawn first and an
/// orientation within it second, so a shape with four orientations is no
/// likelier to turn up than a square with one.
final List<List<Piece>> kFamilies = () {
  final source = <List<List<String>>>[
    // 1 — single
    [
      ['#'],
    ],
    // 2 — domino
    [
      ['##'],
      ['#', '#'],
    ],
    // 3 — straight three
    [
      ['###'],
      ['#', '#', '#'],
    ],
    // 3 — corner
    [
      ['##', '#.'],
      ['##', '.#'],
      ['#.', '##'],
      ['.#', '##'],
    ],
    // 4 — straight four
    [
      ['####'],
      ['#', '#', '#', '#'],
    ],
    // 4 — square
    [
      ['##', '##'],
    ],
    // 4 — T
    [
      ['###', '.#.'],
      ['.#.', '###'],
      ['#.', '##', '#.'],
      ['.#', '##', '.#'],
    ],
    // 4 — L and J
    [
      ['#.', '#.', '##'],
      ['.#', '.#', '##'],
      ['##', '#.', '#.'],
      ['##', '.#', '.#'],
      ['###', '#..'],
      ['###', '..#'],
      ['#..', '###'],
      ['..#', '###'],
    ],
    // 4 — S and Z
    [
      ['.##', '##.'],
      ['##.', '.##'],
      ['#.', '##', '.#'],
      ['.#', '##', '#.'],
    ],
    // 5 — straight five
    [
      ['#####'],
      ['#', '#', '#', '#', '#'],
    ],
    // 5 — big corner
    [
      ['###', '#..', '#..'],
      ['###', '..#', '..#'],
      ['#..', '#..', '###'],
      ['..#', '..#', '###'],
    ],
    // 9 — big square
    [
      ['###', '###', '###'],
    ],
  ];
  return [
    for (var f = 0; f < source.length; f++)
      [for (final rows in source[f]) Piece.parse(f, rows)],
  ];
}();

/// What one placement did.
class PlaceResult {
  final int cellsPlaced;
  final List<int> rowsCleared;
  final List<int> colsCleared;
  final int points;

  const PlaceResult({
    required this.cellsPlaced,
    required this.rowsCleared,
    required this.colsCleared,
    required this.points,
  });

  int get linesCleared => rowsCleared.length + colsCleared.length;
}

/// An empty square.
const int kEmptyCell = 0;

/// A Block Puzzle game in progress.
class BlockPuzzleGame {
  static const int boardSize = 10;
  static const int handSize = 3;

  /// How many times a hand may be redrawn so at least one piece fits.
  final int redraws;

  final Random _random;

  late List<List<int>> _grid;
  late List<Piece?> _hand;

  int _score = 0;
  int _lines = 0;
  int _placed = 0;
  bool _gameOver = false;

  BlockPuzzleGame({Random? random, this.redraws = 20})
      : _random = random ?? Random() {
    reset();
  }

  /// Builds a game from a board picture and a hand. For tests.
  ///
  /// The board uses `#` for a filled square and `.` for an empty one.
  factory BlockPuzzleGame.fromRows(
    List<String> rows, {
    required List<Piece?> hand,
    Random? random,
    int redraws = 20,
  }) {
    if (rows.length != boardSize || rows.any((r) => r.length != boardSize)) {
      throw ArgumentError.value(rows, 'rows', 'must be $boardSize×$boardSize');
    }
    final game = BlockPuzzleGame(random: random, redraws: redraws);
    game._grid = [
      for (final row in rows)
        [for (final ch in row.split('')) ch == '#' ? 1 : kEmptyCell],
    ];
    game._hand = List.of(hand);
    game._gameOver = !game.anyPieceFits;
    return game;
  }

  // ── Reading ────────────────────────────────────────────────────────────

  int get score => _score;

  /// Rows and columns cleared this game.
  int get lines => _lines;

  /// Pieces placed this game.
  int get piecesPlaced => _placed;

  bool get isGameOver => _gameOver;

  /// The colour family filling a square, or [kEmptyCell].
  int cellAt(int row, int col) => _grid[row][col];

  bool isFilled(int row, int col) => _grid[row][col] != kEmptyCell;

  int get filledCount {
    var total = 0;
    for (final row in _grid) {
      for (final v in row) {
        if (v != kEmptyCell) total++;
      }
    }
    return total;
  }

  /// The hand: three slots, each a piece or null once used.
  List<Piece?> get hand => List.unmodifiable(_hand);

  Piece? pieceAt(int index) => _hand[index];

  // ── Placing ────────────────────────────────────────────────────────────

  /// Whether [piece] fits with its top-left at ([row], [col]).
  bool canPlace(Piece piece, int row, int col) =>
      _fits(_grid, piece, row, col);

  static bool _fits(List<List<int>> grid, Piece piece, int row, int col) {
    for (final (r, c) in piece.cells) {
      final gr = row + r;
      final gc = col + c;
      if (gr < 0 || gr >= boardSize || gc < 0 || gc >= boardSize) {
        return false;
      }
      if (grid[gr][gc] != kEmptyCell) return false;
    }
    return true;
  }

  /// Whether [piece] fits anywhere on the board.
  bool fitsAnywhere(Piece piece) => _fitsAnywhere(_grid, piece);

  static bool _fitsAnywhere(List<List<int>> grid, Piece piece) {
    for (var r = 0; r + piece.height <= boardSize; r++) {
      for (var c = 0; c + piece.width <= boardSize; c++) {
        if (_fits(grid, piece, r, c)) return true;
      }
    }
    return false;
  }

  /// Whether any piece still in the hand fits somewhere.
  bool get anyPieceFits =>
      _hand.any((piece) => piece != null && fitsAnywhere(piece));

  /// Places hand piece [index] with its top-left at ([row], [col]).
  ///
  /// Returns null, changing nothing, if the slot is empty, the game is
  /// over, or the piece does not fit there.
  PlaceResult? place(int index, int row, int col) {
    if (_gameOver) return null;
    if (index < 0 || index >= handSize) return null;
    final piece = _hand[index];
    if (piece == null || !canPlace(piece, row, col)) return null;

    for (final (r, c) in piece.cells) {
      _grid[row + r][col + c] = piece.family + 1;
    }
    _hand[index] = null;
    _placed++;

    // Rows and columns are found before any are cleared, so a square in
    // both a full row and a full column counts towards both.
    final rows = [
      for (var r = 0; r < boardSize; r++)
        if (_grid[r].every((v) => v != kEmptyCell)) r,
    ];
    final cols = [
      for (var c = 0; c < boardSize; c++)
        if (List.generate(boardSize, (r) => _grid[r][c])
            .every((v) => v != kEmptyCell))
          c,
    ];
    for (final r in rows) {
      for (var c = 0; c < boardSize; c++) {
        _grid[r][c] = kEmptyCell;
      }
    }
    for (final c in cols) {
      for (var r = 0; r < boardSize; r++) {
        _grid[r][c] = kEmptyCell;
      }
    }

    final cleared = rows.length + cols.length;
    final points = piece.size + lineBonus(cleared);
    _score += points;
    _lines += cleared;

    if (_hand.every((p) => p == null)) _deal();
    _gameOver = !anyPieceFits;

    return PlaceResult(
      cellsPlaced: piece.size,
      rowsCleared: rows,
      colsCleared: cols,
      points: points,
    );
  }

  /// Points for clearing [lines] rows and columns in one placement.
  ///
  /// 10, 30, 60, 100… — each extra line at once is worth more than the
  /// last, so setting up a double is worth the risk.
  static int lineBonus(int lines) => 10 * lines * (lines + 1) ~/ 2;

  /// The top-left position that puts [piece] as near as possible to
  /// being centred on ([row], [col]) while staying on the board.
  ///
  /// A finger covers the middle of a piece, not its corner, and a piece
  /// pressed against an edge should land against it rather than refuse.
  static (int, int) originFor(Piece piece, int row, int col) {
    final top = (row - (piece.height - 1) ~/ 2)
        .clamp(0, boardSize - piece.height);
    final left = (col - (piece.width - 1) ~/ 2)
        .clamp(0, boardSize - piece.width);
    return (top, left);
  }

  // ── Dealing ────────────────────────────────────────────────────────────

  /// Starts a new game.
  void reset() {
    _grid = List.generate(boardSize, (_) => List.filled(boardSize, kEmptyCell));
    _score = 0;
    _lines = 0;
    _placed = 0;
    _gameOver = false;
    _deal();
    _gameOver = !anyPieceFits;
  }

  Piece _drawPiece() {
    final family = kFamilies[_random.nextInt(kFamilies.length)];
    return family[_random.nextInt(family.length)];
  }

  /// Deals three pieces, redrawing a few times if none of them fits.
  ///
  /// The game should end because of where the player put things, not
  /// because a hand arrived that could never have been played. Only a
  /// hand with *no* playable piece is redrawn, and only a limited number
  /// of times, so a nearly full board still ends the game.
  void _deal() {
    for (var attempt = 0; attempt <= redraws; attempt++) {
      _hand = List.generate(handSize, (_) => _drawPiece());
      if (anyPieceFits) return;
    }
  }
}
