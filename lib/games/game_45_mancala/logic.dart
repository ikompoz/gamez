/// Pure Mancala (Kalah) logic — no Flutter dependencies.
///
/// The standard 6-pit board: two rows of six pits and a store each. Sowing
/// runs anticlockwise, skips the opponent's store, grants another turn when
/// the last stone lands in your own store, and captures when it lands in an
/// empty pit on your own side.
library;

import 'dart:math';

/// Which side of the board a player owns.
enum Side {
  /// The human player, pits 0-5 with store 6.
  south,

  /// The opponent, pits 7-12 with store 13.
  north;

  Side get opponent => this == south ? north : south;
}

/// How the last move ended, so the screen can describe it.
class MoveResult {
  /// The pit that was sown.
  final int pit;

  /// Stones added to the mover's store by this move.
  final int gained;

  /// Stones taken from the opponent, not counting the capturing stone.
  final int captured;

  /// True when the last stone landed in the mover's own store.
  final bool extraTurn;

  /// True when this move ended the game.
  final bool endedGame;

  const MoveResult({
    required this.pit,
    required this.gained,
    required this.captured,
    required this.extraTurn,
    required this.endedGame,
  });
}

/// How hard the opponent plays.
///
/// Separated by search depth, which is measured to matter. Against a greedy
/// opponent with a quarter of its moves randomised: greedy 76%, depth 2 84%,
/// depth 4 94.5%. Depth 6 scored 94% for ten times the work, so nothing
/// above four is offered.
enum Difficulty {
  easy(searchDepth: 0),
  medium(searchDepth: 2),
  hard(searchDepth: 4);

  /// Plies searched. Zero means the greedy rule with no lookahead.
  final int searchDepth;

  const Difficulty({required this.searchDepth});

  String get label => switch (this) {
    Difficulty.easy => 'Easy',
    Difficulty.medium => 'Medium',
    Difficulty.hard => 'Hard',
  };
}

/// Mancala, Kalah rules.
class MancalaGame {
  /// Pits per side, not counting the store.
  static const int pitsPerSide = 6;

  /// Stones in each pit at the start.
  static const int stonesPerPit = 4;

  /// Index of south's store.
  static const int southStore = 6;

  /// Index of north's store.
  static const int northStore = 13;

  /// Total board positions: twelve pits and two stores.
  static const int boardSize = 14;

  /// Stones in play.
  static const int totalStones = pitsPerSide * 2 * stonesPerPit;

  final Random _random;

  Difficulty difficulty;

  late List<int> _board;
  late Side _turn;
  bool _gameOver = false;
  MoveResult? _lastMove;

  MancalaGame({Random? random, this.difficulty = Difficulty.medium})
    : _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from an explicit board. For tests and set positions.
  factory MancalaGame.fromBoard(
    List<int> board, {
    Side turn = Side.south,
    Difficulty difficulty = Difficulty.medium,
    Random? random,
  }) {
    assert(board.length == boardSize, 'a Kalah board has 14 positions');
    final game = MancalaGame(
      random: random ?? Random(0),
      difficulty: difficulty,
    );
    game._board = List.of(board);
    game._turn = turn;
    game._gameOver =
        _sideEmpty(game._board, Side.south) ||
        _sideEmpty(game._board, Side.north);
    game._lastMove = null;
    return game;
  }

  void newGame() {
    _board = List.filled(boardSize, stonesPerPit);
    _board[southStore] = 0;
    _board[northStore] = 0;
    _turn = Side.south;
    _gameOver = false;
    _lastMove = null;
  }

  // ── Reading the board ──────────────────────────────────────────────────

  /// Stones in position [index], where 6 and 13 are the stores.
  int stonesAt(int index) => _board[index];

  /// A read-only copy of the whole board.
  List<int> get board => List.unmodifiable(_board);

  Side get turn => _turn;

  bool get isGameOver => _gameOver;

  /// The most recent move, or null before one is made.
  MoveResult? get lastMove => _lastMove;

  int get southScore => _board[southStore];

  int get northScore => _board[northStore];

  /// The store belonging to [side].
  static int storeOf(Side side) => side == Side.south ? southStore : northStore;

  /// The board index of [pit] (0-5) on [side].
  static int pitIndex(Side side, int pit) => side == Side.south ? pit : pit + 7;

  /// The pit directly across from [index], which a capture takes.
  static int oppositePit(int index) => 12 - index;

  /// Whether [index] is a playable pit belonging to [side].
  static bool isPitOf(Side side, int index) => side == Side.south
      ? index >= 0 && index < pitsPerSide
      : index >= 7 && index < northStore;

  static bool _sideEmpty(List<int> board, Side side) {
    final start = side == Side.south ? 0 : 7;
    for (var i = start; i < start + pitsPerSide; i++) {
      if (board[i] > 0) return false;
    }
    return true;
  }

  /// The pits [side] can legally sow from.
  List<int> legalMoves(Side side) {
    if (_gameOver) return const [];
    final start = side == Side.south ? 0 : 7;
    return [
      for (var i = start; i < start + pitsPerSide; i++)
        if (_board[i] > 0) i,
    ];
  }

  /// Whether the side to move may sow [index].
  bool canSow(int index) =>
      !_gameOver && isPitOf(_turn, index) && _board[index] > 0;

  /// The winner, or null while the game is unfinished or drawn.
  ///
  /// A draw returns null, so callers must check [isDraw] rather than
  /// treating a null winner as "still playing".
  Side? get winner {
    if (!_gameOver) return null;
    if (southScore > northScore) return Side.south;
    if (northScore > southScore) return Side.north;
    return null;
  }

  bool get isDraw => _gameOver && southScore == northScore;

  // ── Sowing ─────────────────────────────────────────────────────────────

  /// Sows [board] from [pit] for [side], in place.
  ///
  /// Returns the landing index and how many stones a capture took.
  static (int landing, int captured) _sowInto(
    List<int> board,
    int pit,
    Side side,
  ) {
    var stones = board[pit];
    board[pit] = 0;
    var index = pit;
    final skip = storeOf(side.opponent);

    while (stones > 0) {
      index = (index + 1) % boardSize;
      if (index == skip) continue;
      board[index]++;
      stones--;
    }

    // A capture needs the last stone to land in a pit on the mover's own
    // side that was empty before it arrived — hence == 1 after sowing.
    var captured = 0;
    if (isPitOf(side, index) && board[index] == 1) {
      final opposite = oppositePit(index);
      if (board[opposite] > 0) {
        captured = board[opposite];
        board[storeOf(side)] += captured + 1;
        board[opposite] = 0;
        board[index] = 0;
      }
    }

    return (index, captured);
  }

  /// Moves any stones left in the pits to their owner's store.
  ///
  /// Kalah ends when one side runs out; the other side keeps what it still
  /// holds.
  static void _sweep(List<int> board) {
    for (var i = 0; i < pitsPerSide; i++) {
      board[southStore] += board[i];
      board[i] = 0;
    }
    for (var i = 7; i < northStore; i++) {
      board[northStore] += board[i];
      board[i] = 0;
    }
  }

  /// Plays [index] for the side to move. Returns null when illegal.
  MoveResult? sow(int index) {
    if (!canSow(index)) return null;

    final side = _turn;
    final store = storeOf(side);
    final before = _board[store];

    final (landing, captured) = _sowInto(_board, index, side);
    final extraTurn = landing == store;

    if (_sideEmpty(_board, Side.south) || _sideEmpty(_board, Side.north)) {
      _sweep(_board);
      _gameOver = true;
    } else if (!extraTurn) {
      _turn = side.opponent;
    }

    final result = MoveResult(
      pit: index,
      gained: _board[store] - before,
      captured: captured,
      extraTurn: extraTurn && !_gameOver,
      endedGame: _gameOver,
    );
    _lastMove = result;
    return result;
  }

  // ── Opponent ───────────────────────────────────────────────────────────

  /// The move the opponent would play now, or null when it cannot move.
  int? chooseMove([Side? side]) {
    final mover = side ?? _turn;
    final moves = legalMoves(mover);
    if (moves.isEmpty) return null;

    if (difficulty.searchDepth == 0) return _greedyMove(moves, mover);

    // Ties are broken at random. Without this the opponent replays the same
    // game every time, which also makes any measurement of its strength a
    // single sample rather than a rate.
    var best = -1 << 30;
    final tied = <int>[];
    for (final move in moves) {
      final next = List.of(_board);
      final (landing, _) = _sowInto(next, move, mover);
      final again = landing == storeOf(mover);
      final score = again
          ? _negamax(
              next,
              mover,
              difficulty.searchDepth - 1,
              -(1 << 30),
              1 << 30,
            )
          : -_negamax(
              next,
              mover.opponent,
              difficulty.searchDepth - 1,
              -(1 << 30),
              1 << 30,
            );
      if (score > best) {
        best = score;
        tied
          ..clear()
          ..add(move);
      } else if (score == best) {
        tied.add(move);
      }
    }
    return tied[_random.nextInt(tied.length)];
  }

  /// Take a free turn, else the biggest immediate gain, else at random.
  int _greedyMove(List<int> moves, Side mover) {
    var bestGain = -1;
    final tied = <int>[];
    for (final move in moves) {
      final next = List.of(_board);
      final before = next[storeOf(mover)];
      final (landing, _) = _sowInto(next, move, mover);
      if (landing == storeOf(mover)) return move;
      final gain = next[storeOf(mover)] - before;
      if (gain > bestGain) {
        bestGain = gain;
        tied
          ..clear()
          ..add(move);
      } else if (gain == bestGain) {
        tied.add(move);
      }
    }
    return tied[_random.nextInt(tied.length)];
  }

  /// Negamax with alpha-beta, scored from [side]'s point of view.
  ///
  /// The extra turn makes this not a plain alternating search: landing in
  /// your own store recurses without switching sides, so a chain of free
  /// turns is searched as one player's sequence.
  static int _negamax(
    List<int> board,
    Side side,
    int depth,
    int alpha,
    int beta,
  ) {
    final finished =
        _sideEmpty(board, Side.south) || _sideEmpty(board, Side.north);
    if (depth <= 0 || finished) {
      final scored = List.of(board);
      if (finished) _sweep(scored);
      final margin = scored[northStore] - scored[southStore];
      return side == Side.south ? -margin : margin;
    }

    final start = side == Side.south ? 0 : 7;
    var best = -1 << 30;
    for (var move = start; move < start + pitsPerSide; move++) {
      if (board[move] == 0) continue;
      final next = List.of(board);
      final (landing, _) = _sowInto(next, move, side);
      final again = landing == storeOf(side);
      final score = again
          ? _negamax(next, side, depth - 1, alpha, beta)
          : -_negamax(next, side.opponent, depth - 1, -beta, -alpha);
      if (score > best) best = score;
      if (best > alpha) alpha = best;
      if (alpha >= beta) break;
    }

    if (best == -1 << 30) {
      // No legal move: the side to play is out of stones, so the game ends.
      final scored = List.of(board);
      _sweep(scored);
      final margin = scored[northStore] - scored[southStore];
      return side == Side.south ? -margin : margin;
    }
    return best;
  }

  /// Plays the opponent's move. Returns null when it has none.
  MoveResult? playOpponent() {
    final move = chooseMove(Side.north);
    if (move == null) return null;
    return sow(move);
  }
}
