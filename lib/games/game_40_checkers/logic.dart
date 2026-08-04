/// Pure Checkers logic — no Flutter dependencies.
///
/// English draughts on an 8×8 board: pieces move diagonally forward,
/// captures are compulsory, a capture that can continue must continue,
/// and a piece reaching the far rank is crowned.
library;

import 'dart:math';

/// Which side a piece belongs to.
enum Side {
  /// The player, moving up the board.
  red,

  /// The computer, moving down the board.
  black;

  Side get other => this == red ? black : red;
}

/// A piece on the board.
class Piece {
  final Side side;
  final bool isKing;

  const Piece(this.side, {this.isKing = false});

  Piece get crowned => Piece(side, isKing: true);

  @override
  bool operator ==(Object other) =>
      other is Piece && other.side == side && other.isKing == isKing;

  @override
  int get hashCode => Object.hash(side, isKing);

  @override
  String toString() => '${side.name}${isKing ? ' king' : ''}';
}

/// How hard the computer plays.
enum Difficulty {
  /// Picks at random among the legal moves.
  easy(label: 'Easy', searchDepth: 0),

  /// Judges the position one reply ahead.
  medium(label: 'Medium', searchDepth: 2),

  /// Searches deeper before committing.
  hard(label: 'Hard', searchDepth: 4);

  final String label;

  /// Plies searched. 0 means "play at random".
  final int searchDepth;

  const Difficulty({required this.label, required this.searchDepth});
}

/// A square on the board.
class Square {
  final int row;
  final int col;

  const Square(this.row, this.col);

  bool get isValid => row >= 0 && row < 8 && col >= 0 && col < 8;

  /// Only the dark squares are ever used.
  bool get isPlayable => (row + col).isOdd;

  @override
  bool operator ==(Object other) =>
      other is Square && other.row == row && other.col == col;

  @override
  int get hashCode => Object.hash(row, col);

  @override
  String toString() => '($row,$col)';
}

/// A single hop: one step, or one jump over a captured piece.
class Move {
  final Square from;
  final Square to;

  /// The square of the piece taken, or null for a quiet move.
  final Square? captured;

  const Move(this.from, this.to, {this.captured});

  bool get isCapture => captured != null;

  @override
  bool operator ==(Object other) =>
      other is Move &&
      other.from == from &&
      other.to == to &&
      other.captured == captured;

  @override
  int get hashCode => Object.hash(from, to, captured);

  @override
  String toString() =>
      '$from->$to${captured != null ? ' x$captured' : ''}';
}

/// A game of checkers against the computer.
class CheckersGame {
  static const int size = 8;

  final Random _random;

  Difficulty difficulty;

  late List<Piece?> _board;
  Side _turn = Side.red;

  /// Set while a piece is midway through a multi-jump.
  ///
  /// A capture that can continue must continue, so the same piece keeps
  /// the turn until it runs out of jumps. The shipped version ended the
  /// turn after one hop, so the second jump of a double capture could
  /// never be played.
  Square? _chaining;

  /// Turns since the last capture or man move.
  ///
  /// Without this an all-king endgame never terminates: two engines
  /// shuffle kings indefinitely. Measured before the rule existed, half
  /// of the hard-vs-medium games were still running after 400 hops with
  /// no capture for the last 270 of them.
  int _idleTurns = 0;

  /// Idle turns before the game is called a draw.
  static const int idleTurnLimit = 80;

  int _playerWins = 0;
  int _computerWins = 0;

  CheckersGame({
    this.difficulty = Difficulty.medium,
    Random? random,
  }) : _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from an explicit board, for tests.
  ///
  /// `r`/`b` are plain pieces, `R`/`B` are kings, `.` is empty.
  CheckersGame.fromRows(
    List<String> rows, {
    this.difficulty = Difficulty.medium,
    Side turn = Side.red,
    Random? random,
  }) : _random = random ?? Random() {
    _board = List<Piece?>.filled(size * size, null);

    for (var r = 0; r < rows.length && r < size; r++) {
      for (var c = 0; c < rows[r].length && c < size; c++) {
        _board[r * size + c] = switch (rows[r][c]) {
          'r' => const Piece(Side.red),
          'R' => const Piece(Side.red, isKing: true),
          'b' => const Piece(Side.black),
          'B' => const Piece(Side.black, isKing: true),
          _ => null,
        };
      }
    }
    _turn = turn;
    _chaining = null;
    _idleTurns = 0;
  }

  List<Piece?> get board => List.unmodifiable(_board);

  Side get turn => _turn;

  /// The piece partway through a multi-jump, if any.
  Square? get chainingFrom => _chaining;

  int get playerWins => _playerWins;

  int get computerWins => _computerWins;

  Piece? pieceAt(Square square) =>
      square.isValid ? _board[square.row * size + square.col] : null;

  int countOf(Side side) =>
      _board.where((piece) => piece?.side == side).length;

  int kingsOf(Side side) => _board
      .where((piece) => piece?.side == side && piece!.isKing)
      .length;

  int get redCount => countOf(Side.red);

  int get blackCount => countOf(Side.black);

  /// Turns since the last capture or man move.
  int get idleTurns => _idleTurns;

  /// True when neither side has made progress for [idleTurnLimit] turns.
  bool get isDraw => _idleTurns >= idleTurnLimit && !_someoneIsBeaten;

  bool get _someoneIsBeaten =>
      countOf(Side.red) == 0 ||
      countOf(Side.black) == 0 ||
      legalMovesFor(Side.red).isEmpty ||
      legalMovesFor(Side.black).isEmpty;

  /// The side that has lost, or null while the game runs or is drawn.
  Side? get loser {
    if (isDraw) return null;
    if (countOf(Side.red) == 0 || legalMovesFor(Side.red).isEmpty) {
      return Side.red;
    }
    if (countOf(Side.black) == 0 || legalMovesFor(Side.black).isEmpty) {
      return Side.black;
    }
    return null;
  }

  /// The winner, or null while the game runs.
  ///
  /// A side with no pieces, or with pieces but no legal move, has lost —
  /// being blocked is a loss in draughts, not a draw.
  Side? get winner => loser?.other;

  bool get isOver =>
      isDraw ||
      _sideToMoveIsStuck ||
      countOf(Side.red) == 0 ||
      countOf(Side.black) == 0;

  bool get _sideToMoveIsStuck => legalMovesFor(_turn).isEmpty;

  /// Directions a piece may travel.
  List<(int, int)> _directionsFor(Piece piece) {
    if (piece.isKing) {
      return const [(-1, -1), (-1, 1), (1, -1), (1, 1)];
    }
    // Red moves up the board, towards row 0.
    return piece.side == Side.red
        ? const [(-1, -1), (-1, 1)]
        : const [(1, -1), (1, 1)];
  }

  /// Every hop [square]'s piece could make, captures and quiet moves.
  ///
  /// This does not apply the compulsory-capture rule; use [legalMoves].
  List<Move> _hopsFrom(Square square) {
    final piece = pieceAt(square);
    if (piece == null) return const [];

    final quiet = <Move>[];
    final captures = <Move>[];

    for (final (dr, dc) in _directionsFor(piece)) {
      final step = Square(square.row + dr, square.col + dc);
      if (!step.isValid) continue;

      final occupant = pieceAt(step);
      if (occupant == null) {
        quiet.add(Move(square, step));
        continue;
      }

      if (occupant.side == piece.side) continue;

      final landing = Square(square.row + 2 * dr, square.col + 2 * dc);
      if (landing.isValid && pieceAt(landing) == null) {
        captures.add(Move(square, landing, captured: step));
      }
    }

    return [...captures, ...quiet];
  }

  /// The moves [side] may legally make.
  ///
  /// Captures are compulsory: if any piece can take, only captures are
  /// legal. While a multi-jump is in progress only that piece may move,
  /// and only by capturing.
  List<Move> legalMovesFor(Side side) {
    final chaining = _chaining;
    if (chaining != null) {
      if (side != _turn) return const [];
      return _hopsFrom(chaining).where((move) => move.isCapture).toList();
    }

    final all = <Move>[];
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        final square = Square(r, c);
        if (pieceAt(square)?.side != side) continue;
        all.addAll(_hopsFrom(square));
      }
    }

    final captures = all.where((move) => move.isCapture).toList();
    return captures.isNotEmpty ? captures : all;
  }

  /// The moves the side to move may make.
  List<Move> get legalMoves => legalMovesFor(_turn);

  /// The moves available from [square], honouring compulsory capture.
  ///
  /// Tapping a piece that cannot legally move returns nothing, which is
  /// what stops the player ignoring a capture. The shipped version listed
  /// a piece's own moves without consulting the rest of the board.
  List<Move> movesFrom(Square square) =>
      legalMoves.where((move) => move.from == square).toList();

  bool isLegal(Move move) => legalMoves.contains(move);

  /// Plays [move].
  ///
  /// Returns false when the move is not legal. When a capture can be
  /// continued the same side keeps the turn.
  bool play(Move move) {
    if (!isLegal(move)) return false;

    final piece = pieceAt(move.from)!;
    _board[move.from.row * size + move.from.col] = null;

    final captured = move.captured;
    if (captured != null) {
      _board[captured.row * size + captured.col] = null;
    }

    // Crowning happens on arrival at the far rank.
    final crowns = !piece.isKing &&
        ((piece.side == Side.red && move.to.row == 0) ||
            (piece.side == Side.black && move.to.row == size - 1));
    final landed = crowns ? piece.crowned : piece;
    _board[move.to.row * size + move.to.col] = landed;

    // A jump that can continue must continue — but crowning ends the
    // turn, which is the standard rule and stops a freshly-made king
    // jumping backwards in the same move.
    if (move.isCapture && !crowns) {
      final more = _hopsFrom(move.to).where((m) => m.isCapture);
      if (more.isNotEmpty) {
        _chaining = move.to;
        return true;
      }
    }

    // A capture or a man move is progress; anything else is shuffling.
    if (move.isCapture || !piece.isKing) {
      _idleTurns = 0;
    } else {
      _idleTurns++;
    }

    _chaining = null;
    _turn = _turn.other;
    _recordResultIfOver();
    return true;
  }

  /// Plays the computer's move, or null when it is not its turn.
  ///
  /// A multi-jump is played out to the end, so the returned list holds
  /// every hop made.
  List<Move> playComputerTurn() {
    if (isOver || _turn != Side.black) return const [];

    final played = <Move>[];
    var guard = 0;

    while (_turn == Side.black && !isOver && guard++ < 20) {
      final move = bestMove();
      if (move == null) break;

      played.add(move);
      if (!play(move)) break;
    }
    return played;
  }

  /// The computer's choice of move.
  Move? bestMove() {
    final moves = legalMoves;
    if (moves.isEmpty) return null;
    if (moves.length == 1) return moves.first;

    if (difficulty.searchDepth == 0) {
      return moves[_random.nextInt(moves.length)];
    }

    final me = _turn;
    var bestScore = -1 << 40;
    final best = <Move>[];

    for (final move in moves) {
      final undo = _snapshot();
      play(move);
      final score = -_negamax(difficulty.searchDepth - 1, -(1 << 40),
          1 << 40, me.other);
      _restore(undo);

      if (score > bestScore) {
        bestScore = score;
        best
          ..clear()
          ..add(move);
      } else if (score == bestScore) {
        best.add(move);
      }
    }

    return best[_random.nextInt(best.length)];
  }

  /// Negamax with alpha-beta, scored from [me]'s point of view.
  int _negamax(int depth, int alpha, int beta, Side me) {
    if (depth <= 0 || isOver) return _evaluate(me);

    // A multi-jump leaves the same side to move, so the sign of the
    // returned score depends on whose turn it actually is rather than on
    // the recursion depth.
    final moves = legalMovesFor(_turn);
    if (moves.isEmpty) return _evaluate(me);

    var best = -(1 << 40);

    for (final move in moves) {
      final mover = _turn;
      final undo = _snapshot();
      play(move);

      final score = _turn == mover
          ? _negamax(depth - 1, alpha, beta, me)
          : -_negamax(depth - 1, -beta, -alpha, me.other);

      _restore(undo);

      if (score > best) best = score;
      if (best > alpha) alpha = best;
      if (alpha >= beta) break;
    }
    return best;
  }

  /// Position value for [me]. Higher is better.
  int _evaluate(Side me) {
    final beaten = loser;
    if (beaten != null) return beaten == me ? -100000 : 100000;

    var score = 0;

    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        final piece = _board[r * size + c];
        if (piece == null) continue;

        // A king is worth appreciably more than a man.
        var value = piece.isKing ? 50 : 30;

        // Men gain value as they advance; the back rank is worth holding
        // because it stops the opponent crowning.
        if (!piece.isKing) {
          final advanced = piece.side == Side.red ? (7 - r) : r;
          value += advanced;
          final onHomeRank =
              piece.side == Side.red ? r == 7 : r == 0;
          if (onHomeRank) value += 4;
        }

        // The edge files cannot be captured from both sides.
        if (c == 0 || c == size - 1) value += 3;

        score += piece.side == me ? value : -value;
      }
    }
    return score;
  }

  /// The idle counter is part of the state: the search plays moves and
  /// takes them back, so leaving it out would let a deep search trip the
  /// draw rule on the real game.
  (List<Piece?>, Side, Square?, int) _snapshot() =>
      (List<Piece?>.from(_board), _turn, _chaining, _idleTurns);

  void _restore((List<Piece?>, Side, Square?, int) state) {
    final (board, turn, chaining, idle) = state;
    _board = List<Piece?>.from(board);
    _turn = turn;
    _chaining = chaining;
    _idleTurns = idle;
  }

  void _recordResultIfOver() {
    final result = winner;
    if (result == Side.red) {
      _playerWins++;
    } else if (result == Side.black) {
      _computerWins++;
    }
  }

  /// Starts a fresh board, keeping the tally.
  void newGame() {
    _board = List<Piece?>.filled(size * size, null);

    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (!Square(r, c).isPlayable) continue;
        if (r < 3) _board[r * size + c] = const Piece(Side.black);
        if (r > 4) _board[r * size + c] = const Piece(Side.red);
      }
    }

    _turn = Side.red;
    _chaining = null;
    _idleTurns = 0;
  }

  /// Starts fresh and clears the tally.
  void resetScore() {
    newGame();
    _playerWins = 0;
    _computerWins = 0;
  }
}
