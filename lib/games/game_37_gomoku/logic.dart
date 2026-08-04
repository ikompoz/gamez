/// Pure Gomoku logic — no Flutter dependencies.
///
/// Free-style Gomoku on a 15×15 board: the player is black and moves
/// first, and the first side to get five in a row wins.
library;

import 'dart:math';

/// A stone on the board.
enum Stone {
  /// The player, who moves first.
  black(symbol: '●'),

  /// The computer.
  white(symbol: '○');

  final String symbol;

  const Stone({required this.symbol});

  Stone get other => this == black ? white : black;
}

/// How hard the computer plays.
///
/// The levels are separated by how often the computer plays a deliberately
/// weaker move, not only by which rules it applies. Rule flags alone were
/// measured to make almost no difference: all three levels chose the same
/// cell in nearly every position, because taking a win and blocking a loss
/// already dominate the vast majority of moves.
enum Difficulty {
  /// Takes wins and blocks losses, but often drifts otherwise.
  easy(label: 'Easy', slackChance: 0.5, blocksOpenThree: false),

  /// Answers open threes, and mostly plays its best move.
  medium(label: 'Medium', slackChance: 0.3, blocksOpenThree: true),

  /// Always plays its best move and looks one reply ahead.
  hard(label: 'Hard', slackChance: 0, blocksOpenThree: true);

  final String label;

  /// How often a non-critical move is chosen loosely instead of best.
  ///
  /// Wins and blocks are always taken — an opponent that misses those
  /// feels broken rather than easy.
  final double slackChance;

  /// Whether an unanswered open three is treated as urgent.
  final bool blocksOpenThree;

  /// Whether the level checks what it concedes before committing.
  bool get looksAhead => slackChance == 0;

  const Difficulty({
    required this.label,
    required this.slackChance,
    required this.blocksOpenThree,
  });
}

/// A position on the board.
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

/// A game of Gomoku against the computer.
class GomokuGame {
  /// Board edge length. The spec asks for 15×15.
  static const int size = 15;

  /// Stones in a line needed to win.
  static const int inARow = 5;

  final Random _random;

  Difficulty difficulty;

  late List<Stone?> _board;
  Stone _turn = Stone.black;
  Stone? _winner;
  List<Move> _winningLine = const [];
  final List<Move> _history = [];

  int _playerWins = 0;
  int _computerWins = 0;

  GomokuGame({
    this.difficulty = Difficulty.medium,
    Random? random,
  }) : _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from an explicit board, for tests.
  ///
  /// `B`, `W` and `.` for empty, read row by row. Rows may be shorter than
  /// the board; the rest is left empty.
  GomokuGame.fromRows(
    List<String> rows, {
    this.difficulty = Difficulty.medium,
    Stone turn = Stone.black,
    Random? random,
  }) : _random = random ?? Random() {
    _board = List<Stone?>.filled(size * size, null);

    for (var r = 0; r < rows.length && r < size; r++) {
      final row = rows[r];
      for (var c = 0; c < row.length && c < size; c++) {
        _board[r * size + c] = switch (row[c]) {
          'B' => Stone.black,
          'W' => Stone.white,
          _ => null,
        };
      }
    }
    _turn = turn;
    _refreshWinner();
  }

  int get cellCount => size * size;

  List<Stone?> get board => List.unmodifiable(_board);

  Stone get turn => _turn;

  Stone? get winner => _winner;

  /// The cells forming the winning line, for highlighting.
  List<Move> get winningLine => List.unmodifiable(_winningLine);

  /// Every move played, oldest first.
  List<Move> get history => List.unmodifiable(_history);

  /// The most recent move, for marking it on the board.
  Move? get lastMove => _history.isEmpty ? null : _history.last;

  int get playerWins => _playerWins;

  int get computerWins => _computerWins;

  int get stonesPlaced => _history.length;

  Stone? stoneAt(int row, int col) => _board[row * size + col];

  bool get isFull => _history.length == cellCount;

  bool get isOver => _winner != null || isFull;

  /// True when the finished game was a draw.
  bool get isDraw => _winner == null && isFull;

  bool _inBounds(int row, int col) =>
      row >= 0 && row < size && col >= 0 && col < size;

  /// Cells not yet played.
  List<Move> get availableCells => [
        for (var r = 0; r < size; r++)
          for (var c = 0; c < size; c++)
            if (_board[r * size + c] == null) Move(r, c),
      ];

  /// Plays [move] for whoever is to move.
  bool play(Move move) {
    if (isOver) return false;
    if (!_inBounds(move.row, move.col)) return false;
    if (_board[move.row * size + move.col] != null) return false;

    _board[move.row * size + move.col] = _turn;
    _history.add(move);
    _refreshWinner();

    if (isOver) {
      _recordResult();
    } else {
      _turn = _turn.other;
    }
    return true;
  }

  /// Plays the computer's move, or null when it is not its turn.
  Move? playComputerMove() {
    if (isOver || _turn != Stone.white) return null;

    final move = bestMove();
    if (move == null) return null;

    play(move);
    return move;
  }

  /// The best cell for whoever is to move.
  ///
  /// Normally that is the computer, but the side is taken from [turn]
  /// rather than hard-coded so the engine can be pitted against itself —
  /// which is how the difficulty ordering is verified.
  Move? bestMove() {
    if (isOver) return null;

    final me = _turn;
    final opponent = me.other;
    final options = _candidateCells();
    if (options.isEmpty) return null;

    // An empty board has nothing to reason about, and every cell scores
    // the same. Scan order would open in the corner — the weakest point
    // on the board — so the centre is chosen explicitly.
    //
    // The board is checked rather than the move history: fromRows builds
    // a position with no history, and returning the centre there would
    // hand back a cell that already holds a stone.
    const centre = Move(size ~/ 2, size ~/ 2);
    if (_board.every((cell) => cell == null)) return centre;

    // Win now, if possible.
    final win = _winningCellFor(me, options);
    if (win != null) return win;

    // Block an immediate loss.
    final block = _winningCellFor(opponent, options);
    if (block != null) return block;

    if (difficulty.blocksOpenThree) {
      // An unanswered open three becomes an open four, which cannot be
      // stopped. Answering it is urgent even though it is not yet a four.
      final threat = _openThreeReply(opponent, options);
      if (threat != null) return threat;
    }

    return _bestByScore(me, opponent, options);
  }

  /// A cell where [stone] would complete five in a row.
  Move? _winningCellFor(Stone stone, List<Move> options) {
    for (final move in options) {
      _board[move.row * size + move.col] = stone;
      final won = _lineThrough(move, stone) != null;
      _board[move.row * size + move.col] = null;
      if (won) return move;
    }
    return null;
  }

  /// A cell that answers the player's open three, if there is one.
  ///
  /// An open three is a run of three with room to grow at both ends. Left
  /// alone it becomes an open four with two winning squares, which is
  /// already lost, so it has to be answered while it is still a three.
  Move? _openThreeReply(Stone opponent, List<Move> options) {
    for (final move in options) {
      _board[move.row * size + move.col] = opponent;
      final makesOpenFour = _hasOpenRun(move, opponent, 4);
      _board[move.row * size + move.col] = null;

      if (makesOpenFour) {
        // Taking the square the player wants both denies the open four
        // and sits on their line.
        return move;
      }
    }
    return null;
  }

  /// Whether the run through [move] reaches [length] with open ends.
  bool _hasOpenRun(Move move, Stone stone, int length) {
    for (final (dr, dc) in _directions) {
      var count = 1;
      var openEnds = 0;

      for (final sign in const [1, -1]) {
        var step = 1;
        while (true) {
          final r = move.row + dr * step * sign;
          final c = move.col + dc * step * sign;
          if (!_inBounds(r, c)) break;
          if (_board[r * size + c] == stone) {
            count++;
            step++;
            continue;
          }
          if (_board[r * size + c] == null) openEnds++;
          break;
        }
      }

      if (count >= length && openEnds == 2) return true;
    }
    return false;
  }

  /// The best cell by heuristic score.
  ///
  /// Attack is weighted above defence. Weighting them the other way was
  /// measured to make two engines mirror each other into a full board:
  /// 19 of 20 self-play games ended in a draw because neither side would
  /// ever commit to building a line.
  Move _bestByScore(Stone me, Stone opponent, List<Move> options) {
    final scored = <(Move, int)>[];

    for (final move in options) {
      var score = _cellScore(move, me) * 3 + _cellScore(move, opponent) * 2;

      // Cells near the action are worth more than isolated ones, and the
      // centre is worth more than the rim.
      score -= (move.row - size ~/ 2).abs() + (move.col - size ~/ 2).abs();

      if (difficulty.looksAhead) {
        // A move that hands the opponent an open four is losing however
        // good it looks on its own.
        _board[move.row * size + move.col] = me;
        final concedes = _concedesOpenFour(opponent);
        _board[move.row * size + move.col] = null;

        if (concedes) score -= 100000;
      }

      scored.add((move, score));
    }

    scored.sort((a, b) => b.$2.compareTo(a.$2));

    // An easier level sometimes takes a merely-decent move instead of the
    // best one. This is what actually separates the difficulties: the rule
    // flags alone left all three choosing the same cell in nearly every
    // position, because winning and blocking dominate most moves anyway.
    if (difficulty.slackChance > 0 &&
        scored.length > 1 &&
        _random.nextDouble() < difficulty.slackChance) {
      final window = min(scored.length, 6);
      return scored[1 + _random.nextInt(window - 1)].$1;
    }

    // Ties are broken at random so repeated games do not play out
    // identically, but every tied cell is equally good by the heuristic.
    final bestScore = scored.first.$2;
    final tied = scored.where((e) => e.$2 == bestScore).toList();
    return tied[_random.nextInt(tied.length)].$1;
  }

  /// Whether [opponent] can now make an open four.
  bool _concedesOpenFour(Stone opponent) {
    for (final move in _candidateCells()) {
      _board[move.row * size + move.col] = opponent;
      final open = _hasOpenRun(move, opponent, 4);
      _board[move.row * size + move.col] = null;
      if (open) return true;
    }
    return false;
  }

  /// Cells worth considering: those near a stone already played.
  ///
  /// On a 15×15 board all 225 cells are legal, but a stone far from every
  /// other one can neither build nor block. Restricting to a two-cell
  /// halo keeps the search small enough to run on every move.
  List<Move> _candidateCells() {
    final near = <Move>[];
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (_board[r * size + c] != null) continue;
        if (_hasNeighbourWithin(r, c, 2)) near.add(Move(r, c));
      }
    }
    return near.isEmpty ? availableCells : near;
  }

  bool _hasNeighbourWithin(int row, int col, int radius) {
    for (var dr = -radius; dr <= radius; dr++) {
      for (var dc = -radius; dc <= radius; dc++) {
        if (dr == 0 && dc == 0) continue;
        final r = row + dr;
        final c = col + dc;
        if (!_inBounds(r, c)) continue;
        if (_board[r * size + c] != null) return true;
      }
    }
    return false;
  }

  /// How much [move] is worth to [stone].
  ///
  /// Counts the run the cell would join in each direction, but only when
  /// that direction still has room for five — a run walled off at both
  /// ends can never win, so building it is wasted effort. An open run
  /// counts for more than one with a single free end.
  int _cellScore(Move move, Stone stone) {
    var total = 0;

    for (final (dr, dc) in _directions) {
      if (!_hasRoomForFive(move, stone, dr, dc)) continue;

      var count = 0;
      var openEnds = 0;

      for (final sign in const [1, -1]) {
        var step = 1;
        while (step < inARow) {
          final r = move.row + dr * step * sign;
          final c = move.col + dc * step * sign;
          if (!_inBounds(r, c)) break;

          final occupant = _board[r * size + c];
          if (occupant == stone) {
            count++;
            step++;
            continue;
          }
          if (occupant == null) openEnds++;
          break;
        }
      }

      if (count == 0) continue;

      // Squaring rewards longer runs steeply: two threes are worth less
      // than one four, which is how Gomoku actually plays.
      var value = count * count;
      if (openEnds == 2) value *= 3;
      if (openEnds == 0) value = 0;
      total += value;
    }
    return total;
  }

  /// Whether a line of five through [move] along (dr, dc) is still
  /// possible for [stone].
  bool _hasRoomForFive(Move move, Stone stone, int dr, int dc) {
    for (var offset = -(inARow - 1); offset <= 0; offset++) {
      var fits = true;
      for (var i = 0; i < inARow; i++) {
        final r = move.row + dr * (offset + i);
        final c = move.col + dc * (offset + i);
        if (!_inBounds(r, c) || _board[r * size + c] == stone.other) {
          fits = false;
          break;
        }
      }
      if (fits) return true;
    }
    return false;
  }

  static const List<(int, int)> _directions = [
    (0, 1),
    (1, 0),
    (1, 1),
    (1, -1),
  ];

  /// The winning line through [move] for [stone], or null.
  List<Move>? _lineThrough(Move move, Stone stone) {
    for (final (dr, dc) in _directions) {
      final line = <Move>[move];

      for (final sign in const [1, -1]) {
        var step = 1;
        while (true) {
          final r = move.row + dr * step * sign;
          final c = move.col + dc * step * sign;
          if (!_inBounds(r, c)) break;
          if (_board[r * size + c] != stone) break;

          line.add(Move(r, c));
          step++;
        }
      }

      if (line.length >= inARow) {
        line.sort((a, b) => a.row != b.row
            ? a.row.compareTo(b.row)
            : a.col.compareTo(b.col));
        return line;
      }
    }
    return null;
  }

  /// Recomputes the winner from the last move played.
  void _refreshWinner() {
    _winner = null;
    _winningLine = const [];

    // A win can only have been created by the most recent stone, but
    // fromRows builds a board with no history, so that case scans.
    final candidates = _history.isEmpty
        ? [
            for (var r = 0; r < size; r++)
              for (var c = 0; c < size; c++)
                if (_board[r * size + c] != null) Move(r, c),
          ]
        : [_history.last];

    for (final move in candidates) {
      final stone = _board[move.row * size + move.col];
      if (stone == null) continue;

      final line = _lineThrough(move, stone);
      if (line != null) {
        _winner = stone;
        _winningLine = line;
        return;
      }
    }
  }

  void _recordResult() {
    if (_winner == Stone.black) {
      _playerWins++;
    } else if (_winner == Stone.white) {
      _computerWins++;
    }
  }

  /// Starts a fresh board, keeping the tally.
  void newGame() {
    _board = List<Stone?>.filled(cellCount, null);
    _turn = Stone.black;
    _winner = null;
    _winningLine = const [];
    _history.clear();
  }

  /// Starts fresh and clears the tally.
  void resetScore() {
    newGame();
    _playerWins = 0;
    _computerWins = 0;
  }

  /// Takes back the player's last move and the computer's reply.
  ///
  /// Returns false when there is nothing to undo.
  bool undo() {
    if (_history.isEmpty) return false;

    // Remove the computer's reply too, so the player gets their turn back
    // rather than handing the computer a free move.
    var toRemove = 1;
    if (_history.length >= 2 &&
        _board[_history.last.row * size + _history.last.col] == Stone.white) {
      toRemove = 2;
    }

    for (var i = 0; i < toRemove; i++) {
      if (_history.isEmpty) break;
      final move = _history.removeLast();
      _board[move.row * size + move.col] = null;
    }

    _turn = Stone.black;
    _winner = null;
    _winningLine = const [];
    return true;
  }
}
