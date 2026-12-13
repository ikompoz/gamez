/// Pure Reversi (Othello) logic — no Flutter dependencies.
///
/// Standard 8×8 rules: a move must sandwich at least one opposing disc,
/// every sandwiched line flips, and a player with no legal move passes.
/// The game ends when neither side can move.
library;

import 'dart:math';

/// A disc colour.
enum Disc {
  /// The player, who moves first.
  black(symbol: '●'),

  /// The computer.
  white(symbol: '○');

  final String symbol;

  const Disc({required this.symbol});

  Disc get other => this == black ? white : black;
}

/// How hard the computer plays.
enum Difficulty {
  /// Takes whichever move flips the most discs right now.
  ///
  /// This is the classic beginner mistake and is deliberately kept as the
  /// easy setting: flipping greedily early leaves the board unstable.
  easy(label: 'Easy', searchDepth: 1, positional: false),

  /// Judges squares by position rather than by immediate gain.
  medium(label: 'Medium', searchDepth: 1, positional: true),

  /// Searches ahead and weighs mobility as well as position.
  hard(label: 'Hard', searchDepth: 4, positional: true);

  final String label;

  /// Plies searched. 1 means "look only at the move itself".
  final int searchDepth;

  /// Whether square values and mobility are used instead of raw count.
  final bool positional;

  const Difficulty({
    required this.label,
    required this.searchDepth,
    required this.positional,
  });
}

/// A square on the board.
class Move {
  final int row;
  final int col;

  const Move(this.row, this.col);

  @override
  bool operator ==(Object other) =>
      other is Move && other.row == row && other.col == col;

  @override
  int get hashCode => Object.hash(row, col);

  @override
  String toString() => 'Move($row, $col)';
}

/// A game of Reversi against the computer.
class ReversiGame {
  /// Board edge length.
  static const int size = 8;

  /// Square values used by the positional levels.
  ///
  /// Corners can never be flipped, so they are worth the most. The squares
  /// diagonally adjacent to a corner (X-squares) and orthogonally adjacent
  /// (C-squares) are penalised because taking one usually hands the corner
  /// to the opponent.
  static const List<List<int>> squareValues = [
    [120, -20, 20, 5, 5, 20, -20, 120],
    [-20, -40, -5, -5, -5, -5, -40, -20],
    [20, -5, 15, 3, 3, 15, -5, 20],
    [5, -5, 3, 3, 3, 3, -5, 5],
    [5, -5, 3, 3, 3, 3, -5, 5],
    [20, -5, 15, 3, 3, 15, -5, 20],
    [-20, -40, -5, -5, -5, -5, -40, -20],
    [120, -20, 20, 5, 5, 20, -20, 120],
  ];

  static const List<(int, int)> _directions = [
    (-1, -1),
    (-1, 0),
    (-1, 1),
    (0, -1),
    (0, 1),
    (1, -1),
    (1, 0),
    (1, 1),
  ];

  final Random _random;

  Difficulty difficulty;

  late List<Disc?> _board;
  Disc _turn = Disc.black;

  /// Set when the side to move had to pass.
  bool _lastTurnPassed = false;

  int _playerWins = 0;
  int _computerWins = 0;
  int _draws = 0;

  ReversiGame({this.difficulty = Difficulty.medium, Random? random})
    : _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from an explicit board, for tests.
  ///
  /// `B`, `W` and `.` for empty, read row by row. Rows may be shorter than
  /// the board; the rest is left empty.
  ReversiGame.fromRows(
    List<String> rows, {
    this.difficulty = Difficulty.medium,
    Disc turn = Disc.black,
    Random? random,
  }) : _random = random ?? Random() {
    _board = List<Disc?>.filled(size * size, null);

    for (var r = 0; r < rows.length && r < size; r++) {
      final row = rows[r];
      for (var c = 0; c < row.length && c < size; c++) {
        _board[r * size + c] = switch (row[c]) {
          'B' => Disc.black,
          'W' => Disc.white,
          _ => null,
        };
      }
    }
    _turn = turn;
  }

  int get cellCount => size * size;

  List<Disc?> get board => List.unmodifiable(_board);

  Disc get turn => _turn;

  /// True when the side to move got there because the other side passed.
  bool get lastTurnPassed => _lastTurnPassed;

  int get playerWins => _playerWins;

  int get computerWins => _computerWins;

  int get draws => _draws;

  Disc? discAt(int row, int col) => _board[row * size + col];

  int get blackCount => _board.where((d) => d == Disc.black).length;

  int get whiteCount => _board.where((d) => d == Disc.white).length;

  int countOf(Disc disc) => _board.where((d) => d == disc).length;

  int get emptyCount => _board.where((d) => d == null).length;

  bool _inBounds(int row, int col) =>
      row >= 0 && row < size && col >= 0 && col < size;

  /// The discs [disc] would flip by playing [move], empty when illegal.
  List<Move> flipsFor(Move move, Disc disc) {
    if (!_inBounds(move.row, move.col)) return const [];
    if (_board[move.row * size + move.col] != null) return const [];

    final flipped = <Move>[];

    for (final (dr, dc) in _directions) {
      final line = <Move>[];
      var r = move.row + dr;
      var c = move.col + dc;

      while (_inBounds(r, c) && _board[r * size + c] == disc.other) {
        line.add(Move(r, c));
        r += dr;
        c += dc;
      }

      // The line only flips when it is closed by one of the mover's own
      // discs. Running off the edge or into a gap flips nothing.
      if (line.isNotEmpty && _inBounds(r, c) && _board[r * size + c] == disc) {
        flipped.addAll(line);
      }
    }
    return flipped;
  }

  bool isLegal(Move move, Disc disc) => flipsFor(move, disc).isNotEmpty;

  /// Every square [disc] may play.
  List<Move> legalMovesFor(Disc disc) {
    final moves = <Move>[];
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        final move = Move(r, c);
        if (isLegal(move, disc)) moves.add(move);
      }
    }
    return moves;
  }

  /// Squares the side to move may play.
  List<Move> get legalMoves => legalMovesFor(_turn);

  /// True when neither side has a legal move.
  bool get isOver =>
      legalMovesFor(Disc.black).isEmpty && legalMovesFor(Disc.white).isEmpty;

  /// The winner, or null when the game is drawn or still running.
  Disc? get winner {
    if (!isOver) return null;
    if (blackCount > whiteCount) return Disc.black;
    if (whiteCount > blackCount) return Disc.white;
    return null;
  }

  /// True when the finished game was a draw.
  bool get isDraw => isOver && blackCount == whiteCount;

  /// Plays [move] for the side to move.
  ///
  /// Returns false when the move is illegal. On success the turn passes to
  /// the opponent, or stays put when the opponent has nothing to play.
  bool play(Move move) {
    if (isOver) return false;

    final disc = _turn;
    final flipped = flipsFor(move, disc);
    if (flipped.isEmpty) return false;

    _board[move.row * size + move.col] = disc;
    for (final cell in flipped) {
      _board[cell.row * size + cell.col] = disc;
    }

    _advanceTurn(disc);
    if (isOver) _recordResult();
    return true;
  }

  /// Hands the turn to whoever can actually move.
  ///
  /// A player with no legal move passes; if neither can move the game is
  /// over and the turn is left alone.
  void _advanceTurn(Disc justMoved) {
    final opponent = justMoved.other;

    if (legalMovesFor(opponent).isNotEmpty) {
      _turn = opponent;
      _lastTurnPassed = false;
      return;
    }

    if (legalMovesFor(justMoved).isNotEmpty) {
      // The opponent has to pass, so the mover goes again.
      _turn = justMoved;
      _lastTurnPassed = true;
      return;
    }

    _lastTurnPassed = false;
  }

  /// Plays the computer's move, or null when it is not its turn.
  Move? playComputerMove() {
    if (isOver || _turn != Disc.white) return null;

    final move = bestMove();
    if (move == null) return null;

    play(move);
    return move;
  }

  /// The best square for the side to move.
  ///
  /// The side comes from [turn] rather than being hard-coded, so the
  /// engine can be played against itself to check the difficulty order.
  Move? bestMove() {
    if (isOver) return null;

    final moves = legalMoves;
    if (moves.isEmpty) return null;
    if (moves.length == 1) return moves.first;

    final me = _turn;
    var bestScore = -1 << 40;
    final best = <Move>[];

    for (final move in moves) {
      final undo = _applyForSearch(move, me);
      final score = difficulty.searchDepth > 1
          ? -_negamax(difficulty.searchDepth - 1, -(1 << 40), 1 << 40, me.other)
          : _evaluate(me);
      _undoSearch(undo);

      if (score > bestScore) {
        bestScore = score;
        best
          ..clear()
          ..add(move);
      } else if (score == bestScore) {
        best.add(move);
      }
    }

    // Ties are broken at random so repeated games differ, but every tied
    // square is equally good by the evaluation.
    return best[_random.nextInt(best.length)];
  }

  /// Negamax with alpha-beta, scored from [me]'s point of view.
  int _negamax(int depth, int alpha, int beta, Disc me) {
    if (depth == 0) return _evaluate(me);

    final moves = legalMovesFor(me);

    if (moves.isEmpty) {
      // A pass is not the end of the game — the opponent may still have
      // moves. Only when neither side can move is the position terminal.
      if (legalMovesFor(me.other).isEmpty) return _evaluate(me);
      return -_negamax(depth - 1, -beta, -alpha, me.other);
    }

    var best = -(1 << 40);

    for (final move in moves) {
      final undo = _applyForSearch(move, me);
      final score = -_negamax(depth - 1, -beta, -alpha, me.other);
      _undoSearch(undo);

      if (score > best) best = score;
      if (best > alpha) alpha = best;
      if (alpha >= beta) break;
    }
    return best;
  }

  /// Position value for [me]. Higher is better.
  int _evaluate(Disc me) {
    final mine = countOf(me);
    final theirs = countOf(me.other);

    if (!difficulty.positional) {
      // Easy simply grabs discs, which is the classic beginner error.
      return mine - theirs;
    }

    if (isOver) {
      // Once the game is decided only the final count matters, and it
      // matters absolutely.
      return (mine - theirs) * 10000;
    }

    var positional = 0;
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        final disc = _board[r * size + c];
        if (disc == null) continue;
        positional += disc == me ? squareValues[r][c] : -squareValues[r][c];
      }
    }

    // Mobility: having moves while the opponent does not is worth a lot,
    // and is what actually wins Reversi in the middlegame.
    final myMoves = legalMovesFor(me).length;
    final theirMoves = legalMovesFor(me.other).length;
    final mobility = myMoves + theirMoves == 0
        ? 0
        : 100 * (myMoves - theirMoves) ~/ (myMoves + theirMoves);

    // Disc count only starts to matter near the end. Counting discs early
    // actively hurts, because a big lead mid-game is unstable.
    final filled = cellCount - emptyCount;
    final discWeight = filled > 52 ? 8 : 1;
    final parity = mine + theirs == 0
        ? 0
        : 100 * (mine - theirs) ~/ (mine + theirs);

    return positional + mobility * 10 + parity * discWeight;
  }

  /// Plays [move] on the board without touching turn or tally, returning
  /// what is needed to take it back.
  (Move, List<Move>) _applyForSearch(Move move, Disc disc) {
    final flipped = flipsFor(move, disc);
    _board[move.row * size + move.col] = disc;
    for (final cell in flipped) {
      _board[cell.row * size + cell.col] = disc;
    }
    return (move, flipped);
  }

  void _undoSearch((Move, List<Move>) undo) {
    final (move, flipped) = undo;
    final disc = _board[move.row * size + move.col];
    if (disc == null) return;

    _board[move.row * size + move.col] = null;
    for (final cell in flipped) {
      _board[cell.row * size + cell.col] = disc.other;
    }
  }

  void _recordResult() {
    final result = winner;
    if (result == Disc.black) {
      _playerWins++;
    } else if (result == Disc.white) {
      _computerWins++;
    } else {
      _draws++;
    }
  }

  /// Starts a fresh board, keeping the tally.
  void newGame() {
    _board = List<Disc?>.filled(cellCount, null);

    // The standard opening: two of each disc crossed in the centre.
    _board[3 * size + 3] = Disc.white;
    _board[3 * size + 4] = Disc.black;
    _board[4 * size + 3] = Disc.black;
    _board[4 * size + 4] = Disc.white;

    _turn = Disc.black;
    _lastTurnPassed = false;
  }

  /// Starts fresh and clears the tally.
  void resetScore() {
    newGame();
    _playerWins = 0;
    _computerWins = 0;
    _draws = 0;
  }
}
