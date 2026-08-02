/// Pure Tetris logic — no Flutter dependencies, deterministic when given a
/// seeded [Random].
library;

import 'dart:math';

/// The seven tetromino types, in standard order.
enum PieceType { i, o, t, s, z, j, l }

/// Cell offsets for each rotation of each piece.
///
/// Indexed by [PieceType.index], then rotation. Pieces with fewer than four
/// distinct rotations list only the ones that differ.
const List<List<List<(int, int)>>> kPieceRotations = [
  // I
  [
    [(0, 0), (0, 1), (0, 2), (0, 3)],
    [(0, 0), (1, 0), (2, 0), (3, 0)],
  ],
  // O — rotationally symmetric.
  [
    [(0, 0), (0, 1), (1, 0), (1, 1)],
  ],
  // T
  [
    [(0, 0), (0, 1), (0, 2), (1, 1)],
    [(0, 0), (1, 0), (2, 0), (1, 1)],
    [(1, 0), (1, 1), (1, 2), (0, 1)],
    [(0, 1), (1, 1), (2, 1), (1, 0)],
  ],
  // S
  [
    [(0, 1), (0, 2), (1, 0), (1, 1)],
    [(0, 0), (1, 0), (1, 1), (2, 1)],
  ],
  // Z
  [
    [(0, 0), (0, 1), (1, 1), (1, 2)],
    [(0, 1), (1, 0), (1, 1), (2, 0)],
  ],
  // J
  [
    [(0, 0), (1, 0), (1, 1), (1, 2)],
    [(0, 0), (0, 1), (1, 0), (2, 0)],
    [(0, 0), (0, 1), (0, 2), (1, 2)],
    [(0, 1), (1, 1), (2, 0), (2, 1)],
  ],
  // L
  [
    [(0, 2), (1, 0), (1, 1), (1, 2)],
    [(0, 0), (1, 0), (2, 0), (2, 1)],
    [(0, 0), (0, 1), (0, 2), (1, 0)],
    [(0, 0), (0, 1), (1, 1), (2, 1)],
  ],
];

/// A tetromino in play.
class Piece {
  final PieceType type;
  final int rotation;
  final int row;
  final int col;

  const Piece({
    required this.type,
    this.rotation = 0,
    this.row = 0,
    this.col = 0,
  });

  /// Board cells this piece occupies.
  List<(int, int)> get cells {
    final shapes = kPieceRotations[type.index];
    final shape = shapes[rotation % shapes.length];
    return [for (final (r, c) in shape) (row + r, col + c)];
  }

  /// Cells relative to the piece's own origin, for previews.
  List<(int, int)> get localCells {
    final shapes = kPieceRotations[type.index];
    return shapes[rotation % shapes.length];
  }

  Piece copyWith({int? rotation, int? row, int? col}) => Piece(
        type: type,
        rotation: rotation ?? this.rotation,
        row: row ?? this.row,
        col: col ?? this.col,
      );

  @override
  bool operator ==(Object other) =>
      other is Piece &&
      other.type == type &&
      other.rotation == rotation &&
      other.row == row &&
      other.col == col;

  @override
  int get hashCode => Object.hash(type, rotation, row, col);
}

/// Result of locking a piece into the board.
class LockResult {
  /// Rows cleared by this lock.
  final int linesCleared;

  /// Points scored.
  final int points;

  /// True when the piece locked above the ceiling, ending the game.
  final bool topOut;

  /// Row indices that were cleared, for animation.
  final List<int> clearedRows;

  const LockResult({
    required this.linesCleared,
    required this.points,
    required this.topOut,
    required this.clearedRows,
  });
}

/// A Tetris game.
class TetrisGame {
  static const int defaultRows = 20;
  static const int defaultCols = 10;

  /// Points per simultaneous line clear, indexed by count.
  static const List<int> lineScores = [0, 100, 300, 500, 800];

  final int rows;
  final int cols;
  final Random _random;

  /// -1 is empty; otherwise the [PieceType] index that filled it.
  late List<List<int>> _board;

  late Piece _current;
  Piece? _held;
  bool _holdUsed = false;

  /// Seven-bag randomiser: each piece appears once before any repeats.
  final List<PieceType> _bag = [];

  int _score = 0;
  int _lines = 0;
  bool _isOver = false;

  TetrisGame({
    this.rows = defaultRows,
    this.cols = defaultCols,
    Random? random,
  }) : _random = random ?? Random() {
    reset();
  }

  /// Builds a game in a specific state, for tests and restoring a save.
  ///
  /// [board] is copied, not aliased. Omitted rows are padded as empty so a
  /// caller can supply only the bottom of the stack.
  TetrisGame.fromState({
    List<List<int>>? board,
    Piece? current,
    Piece? held,
    int score = 0,
    int lines = 0,
    this.rows = defaultRows,
    this.cols = defaultCols,
    Random? random,
  }) : _random = random ?? Random() {
    _board = List.generate(rows, (_) => List.filled(cols, -1));
    if (board != null) {
      // Align the supplied rows to the bottom of the board.
      final offset = rows - board.length;
      for (var r = 0; r < board.length; r++) {
        for (var c = 0; c < board[r].length && c < cols; c++) {
          _board[offset + r][c] = board[r][c];
        }
      }
    }
    _score = score;
    _lines = lines;
    _held = held;
    _current = current ?? _spawn(_takeFromBag());
  }

  List<List<int>> get board => List.unmodifiable(
        _board.map(List<int>.unmodifiable),
      );

  Piece get current => _current;
  Piece? get held => _held;
  bool get canHold => !_holdUsed;
  int get score => _score;
  int get lines => _lines;
  bool get isOver => _isOver;

  /// Level rises every ten lines.
  int get level => _lines ~/ 10 + 1;

  /// The next piece, peeked from the bag without consuming it.
  PieceType get nextPiece {
    _refillBag();
    return _bag.first;
  }

  /// Gravity interval for the current level.
  Duration get dropInterval {
    const intervals = [800, 720, 630, 550, 470, 380, 300, 220, 130, 100, 80];
    final index = (level - 1).clamp(0, intervals.length - 1);
    return Duration(milliseconds: intervals[index]);
  }

  /// Starts a new game.
  void reset() {
    _board = List.generate(rows, (_) => List.filled(cols, -1));
    _bag.clear();
    _held = null;
    _holdUsed = false;
    _score = 0;
    _lines = 0;
    _isOver = false;
    _current = _spawn(_takeFromBag());
  }

  void _refillBag() {
    if (_bag.isNotEmpty) return;
    _bag.addAll(PieceType.values.toList()..shuffle(_random));
  }

  PieceType _takeFromBag() {
    _refillBag();
    return _bag.removeAt(0);
  }

  /// Spawns [type] centred at the top of the board.
  Piece _spawn(PieceType type) => Piece(
        type: type,
        rotation: 0,
        row: 0,
        col: (cols ~/ 2) - 2,
      );

  /// True when every cell of [piece] is inside the board and unoccupied.
  bool isValid(Piece piece) {
    for (final (r, c) in piece.cells) {
      if (r < 0 || r >= rows || c < 0 || c >= cols) return false;
      if (_board[r][c] != -1) return false;
    }
    return true;
  }

  /// Moves the piece sideways. Returns true when it moved.
  bool moveHorizontal(int delta) {
    if (_isOver) return false;
    final moved = _current.copyWith(col: _current.col + delta);
    if (!isValid(moved)) return false;
    _current = moved;
    return true;
  }

  /// Drops the piece one row. Returns false when it cannot fall further.
  bool softDrop() {
    if (_isOver) return false;
    final moved = _current.copyWith(row: _current.row + 1);
    if (!isValid(moved)) return false;
    _current = moved;
    _score += 1;
    return true;
  }

  /// Applies gravity. Locks the piece when it cannot fall.
  ///
  /// Returns the lock result, or null when the piece simply fell.
  LockResult? tick() {
    if (_isOver) return null;
    final moved = _current.copyWith(row: _current.row + 1);
    if (isValid(moved)) {
      _current = moved;
      return null;
    }
    return lockPiece();
  }

  /// Rotates clockwise, trying wall kicks when the rotation is blocked.
  bool rotate() {
    if (_isOver) return false;
    final rotated = _current.copyWith(rotation: _current.rotation + 1);
    if (isValid(rotated)) {
      _current = rotated;
      return true;
    }

    // Nudge sideways, then upward, so a piece can rotate against a wall or
    // the floor rather than silently refusing.
    for (final kick in [-1, 1, -2, 2]) {
      final kicked = rotated.copyWith(col: rotated.col + kick);
      if (isValid(kicked)) {
        _current = kicked;
        return true;
      }
    }
    final lifted = rotated.copyWith(row: rotated.row - 1);
    if (isValid(lifted)) {
      _current = lifted;
      return true;
    }
    return false;
  }

  /// Where the current piece would land, for the ghost preview.
  Piece get ghost {
    var ghost = _current;
    while (true) {
      final next = ghost.copyWith(row: ghost.row + 1);
      if (!isValid(next)) return ghost;
      ghost = next;
    }
  }

  /// Drops the piece to the bottom and locks it immediately.
  LockResult hardDrop() {
    var distance = 0;
    while (true) {
      final next = _current.copyWith(row: _current.row + 1);
      if (!isValid(next)) break;
      _current = next;
      distance++;
    }
    _score += distance * 2;
    return lockPiece();
  }

  /// Swaps the current piece with the held one. Allowed once per piece.
  bool hold() {
    if (_isOver || _holdUsed) return false;

    final outgoing = _current.type;
    if (_held == null) {
      _current = _spawn(_takeFromBag());
    } else {
      _current = _spawn(_held!.type);
    }
    _held = Piece(type: outgoing);
    _holdUsed = true;
    return true;
  }

  /// Writes the current piece into the board and spawns the next.
  LockResult lockPiece() {
    for (final (r, c) in _current.cells) {
      if (r >= 0 && r < rows && c >= 0 && c < cols) {
        _board[r][c] = _current.type.index;
      }
    }

    final cleared = _clearFullRows();
    final points = lineScores[cleared.length] * level;
    _score += points;
    _lines += cleared.length;

    _holdUsed = false;
    final next = _spawn(_takeFromBag());

    // Topping out: the new piece has nowhere to go.
    final topOut = !isValid(next);
    if (topOut) {
      _isOver = true;
    } else {
      _current = next;
    }

    return LockResult(
      linesCleared: cleared.length,
      points: points,
      topOut: topOut,
      clearedRows: cleared,
    );
  }

  /// Removes full rows, collapsing everything above them down.
  List<int> _clearFullRows() {
    final cleared = <int>[];
    for (var r = 0; r < rows; r++) {
      if (_board[r].every((cell) => cell != -1)) cleared.add(r);
    }
    if (cleared.isEmpty) return cleared;

    for (final row in cleared) {
      _board.removeAt(row);
      _board.insert(0, List.filled(cols, -1));
    }
    return cleared;
  }

  /// Height of the tallest column, used for tension effects.
  int get stackHeight {
    for (var r = 0; r < rows; r++) {
      if (_board[r].any((cell) => cell != -1)) return rows - r;
    }
    return 0;
  }
}
