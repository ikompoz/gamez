/// Pure chess-puzzle logic — no Flutter dependencies.
///
/// Enough of chess to judge a mate-in-1 or mate-in-2 puzzle: move
/// generation for every piece, check detection, and checkmate.
///
/// Deliberately omits castling and en passant. No puzzle in the set needs
/// either, and [puzzles] is verified against this same generator, so the
/// omission cannot silently make a puzzle unsolvable.
library;

import 'puzzles.dart';

/// Which side a piece belongs to.
enum Side { white, black }

/// A square, with row 0 as rank 8 and column 0 as file a.
class Square {
  final int row;
  final int col;

  const Square(this.row, this.col);

  /// Parses algebraic notation such as `e4`.
  static Square? parse(String text) {
    if (text.length != 2) return null;

    final col = text.codeUnitAt(0) - 'a'.codeUnitAt(0);
    final rank = int.tryParse(text[1]);
    if (rank == null) return null;

    final row = 8 - rank;
    if (row < 0 || row > 7 || col < 0 || col > 7) return null;

    return Square(row, col);
  }

  bool get isValid => row >= 0 && row < 8 && col >= 0 && col < 8;

  /// Algebraic notation, e.g. `e4`.
  String get name =>
      '${String.fromCharCode('a'.codeUnitAt(0) + col)}${8 - row}';

  @override
  bool operator ==(Object other) =>
      other is Square && other.row == row && other.col == col;

  @override
  int get hashCode => Object.hash(row, col);

  @override
  String toString() => name;
}

/// A move from one square to another.
class ChessMove {
  final Square from;
  final Square to;

  const ChessMove(this.from, this.to);

  /// Parses a move such as `e1e8`.
  static ChessMove? parse(String text) {
    if (text.length != 4) return null;

    final from = Square.parse(text.substring(0, 2));
    final to = Square.parse(text.substring(2));
    if (from == null || to == null) return null;

    return ChessMove(from, to);
  }

  String get notation => '${from.name}${to.name}';

  @override
  bool operator ==(Object other) =>
      other is ChessMove && other.from == from && other.to == to;

  @override
  int get hashCode => Object.hash(from, to);

  @override
  String toString() => notation;
}

/// A chess position, and the rules needed to judge a mating puzzle.
class ChessBoard {
  /// Row-major, rank 8 first. `.` is an empty square.
  final List<String> _squares;

  ChessBoard(List<String> rows)
      : _squares = [
          for (var r = 0; r < 8; r++)
            for (var c = 0; c < 8; c++)
              r < rows.length && c < rows[r].length ? rows[r][c] : '.',
        ];

  ChessBoard._raw(this._squares);

  /// A copy, so search never mutates the puzzle.
  ChessBoard copy() => ChessBoard._raw(List<String>.from(_squares));

  String pieceAt(Square square) => _squares[square.row * 8 + square.col];

  /// Rows as strings, rank 8 first.
  List<String> get rows => [
        for (var r = 0; r < 8; r++)
          [for (var c = 0; c < 8; c++) _squares[r * 8 + c]].join(),
      ];

  static bool isEmpty(String piece) => piece == '.';

  static Side? sideOf(String piece) {
    if (isEmpty(piece)) return null;
    return piece == piece.toUpperCase() ? Side.white : Side.black;
  }

  /// Where [side]'s king stands, or null when it is missing.
  Square? kingSquare(Side side) {
    final target = side == Side.white ? 'K' : 'k';
    for (var i = 0; i < 64; i++) {
      if (_squares[i] == target) return Square(i ~/ 8, i % 8);
    }
    return null;
  }

  static const _rookDirections = [(0, 1), (0, -1), (1, 0), (-1, 0)];
  static const _bishopDirections = [(1, 1), (1, -1), (-1, 1), (-1, -1)];
  static const _knightHops = [
    (1, 2), (2, 1), (-1, 2), (-2, 1),
    (1, -2), (2, -1), (-1, -2), (-2, -1),
  ];

  /// Moves [side] could make ignoring whether the king is left in check.
  List<ChessMove> pseudoMoves(Side side) {
    final moves = <ChessMove>[];

    for (var i = 0; i < 64; i++) {
      final piece = _squares[i];
      if (sideOf(piece) != side) continue;

      final from = Square(i ~/ 8, i % 8);
      switch (piece.toLowerCase()) {
        case 'r':
          _slide(moves, from, side, _rookDirections);
        case 'b':
          _slide(moves, from, side, _bishopDirections);
        case 'q':
          _slide(moves, from, side, _rookDirections);
          _slide(moves, from, side, _bishopDirections);
        case 'n':
          _step(moves, from, side, _knightHops);
        case 'k':
          _step(moves, from, side, [
            ..._rookDirections,
            ..._bishopDirections,
          ]);
        case 'p':
          _pawnMoves(moves, from, side);
      }
    }
    return moves;
  }

  void _slide(
    List<ChessMove> moves,
    Square from,
    Side side,
    List<(int, int)> directions,
  ) {
    for (final (dr, dc) in directions) {
      var row = from.row + dr;
      var col = from.col + dc;

      while (row >= 0 && row < 8 && col >= 0 && col < 8) {
        final target = _squares[row * 8 + col];
        if (isEmpty(target)) {
          moves.add(ChessMove(from, Square(row, col)));
        } else {
          // A piece blocks the line; it can be captured only if it is the
          // opponent's.
          if (sideOf(target) != side) {
            moves.add(ChessMove(from, Square(row, col)));
          }
          break;
        }
        row += dr;
        col += dc;
      }
    }
  }

  void _step(
    List<ChessMove> moves,
    Square from,
    Side side,
    List<(int, int)> offsets,
  ) {
    for (final (dr, dc) in offsets) {
      final row = from.row + dr;
      final col = from.col + dc;
      if (row < 0 || row > 7 || col < 0 || col > 7) continue;

      final target = _squares[row * 8 + col];
      if (isEmpty(target) || sideOf(target) != side) {
        moves.add(ChessMove(from, Square(row, col)));
      }
    }
  }

  void _pawnMoves(List<ChessMove> moves, Square from, Side side) {
    // White moves up the board, which is towards row 0.
    final step = side == Side.white ? -1 : 1;
    final startRow = side == Side.white ? 6 : 1;

    final oneAhead = from.row + step;
    if (oneAhead >= 0 && oneAhead < 8) {
      if (isEmpty(_squares[oneAhead * 8 + from.col])) {
        moves.add(ChessMove(from, Square(oneAhead, from.col)));

        final twoAhead = from.row + 2 * step;
        if (from.row == startRow &&
            twoAhead >= 0 &&
            twoAhead < 8 &&
            isEmpty(_squares[twoAhead * 8 + from.col])) {
          moves.add(ChessMove(from, Square(twoAhead, from.col)));
        }
      }

      // Captures are diagonal only.
      for (final dc in const [-1, 1]) {
        final col = from.col + dc;
        if (col < 0 || col > 7) continue;

        final target = _squares[oneAhead * 8 + col];
        if (!isEmpty(target) && sideOf(target) != side) {
          moves.add(ChessMove(from, Square(oneAhead, col)));
        }
      }
    }
  }

  /// Whether [side] attacks [square].
  bool isAttackedBy(Side side, Square square) {
    for (final move in pseudoMoves(side)) {
      if (move.to == square) return true;
    }
    return false;
  }

  /// Whether [side]'s king is under attack.
  bool isInCheck(Side side) {
    final king = kingSquare(side);
    if (king == null) return false;

    return isAttackedBy(side == Side.white ? Side.black : Side.white, king);
  }

  /// The position after [move], leaving this board untouched.
  ///
  /// A pawn reaching the far rank promotes to a queen; no puzzle in the
  /// set needs underpromotion.
  ChessBoard afterMove(ChessMove move) {
    final next = List<String>.from(_squares);

    var piece = next[move.from.row * 8 + move.from.col];
    if (piece == 'P' && move.to.row == 0) piece = 'Q';
    if (piece == 'p' && move.to.row == 7) piece = 'q';

    next[move.to.row * 8 + move.to.col] = piece;
    next[move.from.row * 8 + move.from.col] = '.';

    return ChessBoard._raw(next);
  }

  /// Moves [side] may legally make.
  List<ChessMove> legalMoves(Side side) => [
        for (final move in pseudoMoves(side))
          if (!afterMove(move).isInCheck(side)) move,
      ];

  bool isLegal(ChessMove move, Side side) => legalMoves(side).contains(move);

  /// Whether [side] is checkmated: in check with no legal move.
  bool isCheckmate(Side side) =>
      isInCheck(side) && legalMoves(side).isEmpty;

  /// Whether [side] is stalemated: not in check but with no legal move.
  bool isStalemate(Side side) =>
      !isInCheck(side) && legalMoves(side).isEmpty;

  /// Every white move that mates immediately.
  List<ChessMove> matingMoves() => [
        for (final move in legalMoves(Side.white))
          if (afterMove(move).isCheckmate(Side.black)) move,
      ];

  /// Whether [move] forces mate on white's next turn whatever black does.
  bool forcesMateInTwo(ChessMove move) {
    final after = afterMove(move);
    if (after.isCheckmate(Side.black)) return false;

    final replies = after.legalMoves(Side.black);
    if (replies.isEmpty) return false;

    for (final reply in replies) {
      if (after.afterMove(reply).matingMoves().isEmpty) return false;
    }
    return true;
  }
}

/// How a submitted move was judged.
enum MoveResult {
  /// Not a legal chess move in this position.
  illegal,

  /// Legal, but does not solve the puzzle.
  wrong,

  /// Solves a mate-in-1, or is the key move of a mate-in-2.
  correct,

  /// Completes a mate-in-2 after the reply.
  solved,
}

/// A run through the puzzle set.
class ChessPuzzleGame {
  final List<ChessPuzzle> _puzzles;

  int _index = 0;
  late ChessBoard _board;

  /// Set once the current puzzle is finished.
  bool _solved = false;

  /// Set when the last submitted move was rejected.
  bool _lastMoveWrong = false;

  /// The square the player has picked up, if any.
  Square? _selected;

  /// Black's reply in a mate-in-2, once white's key move is played.
  ChessMove? _reply;

  int _solvedCount = 0;
  int _attempts = 0;

  ChessPuzzleGame({List<ChessPuzzle>? puzzles})
      : _puzzles = puzzles ?? kChessPuzzles {
    _load(0);
  }

  ChessPuzzle get puzzle => _puzzles[_index];

  ChessBoard get board => _board;

  int get index => _index;

  int get puzzleCount => _puzzles.length;

  bool get isSolved => _solved;

  bool get lastMoveWrong => _lastMoveWrong;

  Square? get selected => _selected;

  /// Black's answer to the key move, shown during a mate-in-2.
  ChessMove? get reply => _reply;

  int get solvedCount => _solvedCount;

  int get attempts => _attempts;

  /// True once white's key move has been played but mate is still pending.
  bool get awaitingFinish => _reply != null && !_solved;

  void _load(int index) {
    _index = index % _puzzles.length;
    _board = ChessBoard(puzzle.board);
    _solved = false;
    _lastMoveWrong = false;
    _selected = null;
    _reply = null;
  }

  /// Squares the player may move to from [from].
  List<Square> destinationsFrom(Square from) {
    if (_solved) return const [];
    if (ChessBoard.sideOf(_board.pieceAt(from)) != Side.white) {
      return const [];
    }

    return [
      for (final move in _board.legalMoves(Side.white))
        if (move.from == from) move.to,
    ];
  }

  /// Picks up or puts down a piece.
  ///
  /// Returns the move that was attempted, or null when the tap only
  /// changed the selection.
  ChessMove? tapSquare(Square square) {
    if (_solved) return null;

    final current = _selected;

    if (current == null) {
      // Only white pieces with somewhere to go can be picked up.
      if (ChessBoard.sideOf(_board.pieceAt(square)) != Side.white) return null;
      if (destinationsFrom(square).isEmpty) return null;

      _selected = square;
      _lastMoveWrong = false;
      return null;
    }

    if (square == current) {
      _selected = null;
      return null;
    }

    // Tapping another of your own pieces re-selects rather than failing.
    if (ChessBoard.sideOf(_board.pieceAt(square)) == Side.white) {
      if (destinationsFrom(square).isNotEmpty) {
        _selected = square;
        _lastMoveWrong = false;
        return null;
      }
    }

    _selected = null;
    final move = ChessMove(current, square);
    submit(move);
    return move;
  }

  /// Judges [move] against the rules of the position.
  ///
  /// The answer is not compared against a stored string: a mate-in-1 is
  /// solved by any move that actually delivers mate, and a mate-in-2 by
  /// any move that forces it. The shipped version compared to a hardcoded
  /// move, four of which were not even legal.
  MoveResult submit(ChessMove move) {
    if (_solved) return MoveResult.wrong;

    if (!_board.isLegal(move, Side.white)) {
      _lastMoveWrong = true;
      return MoveResult.illegal;
    }

    _attempts++;

    if (puzzle.movesToMate == 1) {
      if (_board.afterMove(move).isCheckmate(Side.black)) {
        _board = _board.afterMove(move);
        _solved = true;
        _lastMoveWrong = false;
        _solvedCount++;
        return MoveResult.correct;
      }
      _lastMoveWrong = true;
      return MoveResult.wrong;
    }

    // Mate in two. The finishing move comes after black's reply.
    if (_reply != null) {
      if (_board.afterMove(move).isCheckmate(Side.black)) {
        _board = _board.afterMove(move);
        _solved = true;
        _lastMoveWrong = false;
        _solvedCount++;
        return MoveResult.solved;
      }
      _lastMoveWrong = true;
      return MoveResult.wrong;
    }

    if (!_board.forcesMateInTwo(move)) {
      _lastMoveWrong = true;
      return MoveResult.wrong;
    }

    // Play the key move, then black's best try.
    _board = _board.afterMove(move);
    final replies = _board.legalMoves(Side.black);
    final chosen = replies.first;
    _reply = chosen;
    _board = _board.afterMove(chosen);
    _lastMoveWrong = false;

    return MoveResult.correct;
  }

  /// Plays the puzzle out, for a player who is stuck.
  void revealSolution() {
    if (_solved) return;

    _board = ChessBoard(puzzle.board);
    _selected = null;
    _reply = null;

    final key = ChessMove.parse(puzzle.solution);
    if (key == null) return;

    _board = _board.afterMove(key);

    if (puzzle.movesToMate == 2) {
      final replies = _board.legalMoves(Side.black);
      if (replies.isNotEmpty) {
        _reply = replies.first;
        _board = _board.afterMove(replies.first);

        final finish = _board.matingMoves();
        if (finish.isNotEmpty) _board = _board.afterMove(finish.first);
      }
    }

    _solved = true;
    _lastMoveWrong = false;
  }

  /// Moves to the next puzzle, wrapping at the end.
  void next() => _load(_index + 1);

  /// Moves to the previous puzzle, wrapping at the start.
  void previous() => _load(_index + _puzzles.length - 1);

  /// Restarts the current puzzle.
  void reset() => _load(_index);

  /// Clears the run.
  void resetProgress() {
    _solvedCount = 0;
    _attempts = 0;
    _load(0);
  }
}
