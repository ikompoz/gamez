/// Pure Tic-Tac-Toe logic — no Flutter dependencies, and fully
/// deterministic: the computer's reply depends only on the position.
library;

import 'dart:math';

/// A mark on the board.
enum Mark {
  x(symbol: 'X'),
  o(symbol: 'O');

  final String symbol;

  const Mark({required this.symbol});

  Mark get other => this == x ? o : x;
}

/// Which game is being played.
enum Variant {
  /// Classic 3×3, three in a row.
  classic(label: 'Tic-Tac-Toe', size: 3, inARow: 3),

  /// 5×5, four in a row — the Gomoku variant the spec asks for, sized so a
  /// game stays short enough to finish on a phone.
  gomoku(label: 'Gomoku 5×5', size: 5, inARow: 4);

  final String label;

  /// Board edge length.
  final int size;

  /// How many marks in a line win.
  final int inARow;

  const Variant({
    required this.label,
    required this.size,
    required this.inARow,
  });

  int get cellCount => size * size;
}

/// A game of Tic-Tac-Toe or Gomoku against the computer.
///
/// The player is always X and moves first.
///
/// The computer takes no [Random]: 3×3 is solved by full minimax and 5×5 by
/// a deterministic heuristic, so the same position always draws the same
/// reply. That makes a game reproducible without a seed.
class TicTacToeGame {
  final Variant variant;

  late List<Mark?> _board;
  Mark _turn = Mark.x;
  Mark? _winner;

  /// The cells forming the winning line, for highlighting.
  List<int> _winningLine = const [];

  int _playerWins = 0;
  int _computerWins = 0;
  int _draws = 0;

  TicTacToeGame({this.variant = Variant.classic}) {
    newGame();
  }

  /// Builds a game from an explicit board, for tests.
  ///
  /// `X`, `O` and `.` for empty, read row by row.
  TicTacToeGame.fromRows(
    List<String> rows, {
    this.variant = Variant.classic,
    Mark turn = Mark.x,
  }) {
    _board = [
      for (final row in rows)
        for (final ch in row.split(''))
          switch (ch) {
            'X' => Mark.x,
            'O' => Mark.o,
            _ => null,
          },
    ];
    _turn = turn;
    _refreshWinner();
  }

  int get size => variant.size;

  int get cellCount => variant.cellCount;

  List<Mark?> get board => List.unmodifiable(_board);

  Mark get turn => _turn;

  Mark? get winner => _winner;

  List<int> get winningLine => List.unmodifiable(_winningLine);

  int get playerWins => _playerWins;

  int get computerWins => _computerWins;

  int get draws => _draws;

  Mark? markAt(int index) => _board[index];

  bool get isFull => _board.every((cell) => cell != null);

  bool get isOver => _winner != null || isFull;

  /// True when the finished game was a draw.
  bool get isDraw => _winner == null && isFull;

  /// Cells not yet played.
  List<int> get availableCells => [
        for (var i = 0; i < cellCount; i++)
          if (_board[i] == null) i,
      ];

  /// Plays [index] for whoever is to move.
  bool play(int index) {
    if (isOver) return false;
    if (index < 0 || index >= cellCount) return false;
    if (_board[index] != null) return false;

    _board[index] = _turn;
    _refreshWinner();

    if (isOver) {
      _recordResult();
    } else {
      _turn = _turn.other;
    }
    return true;
  }

  /// Plays the computer's move, or null when it is not its turn.
  int? playComputerMove() {
    if (isOver || _turn != Mark.o) return null;

    final move = bestMove();
    if (move == null) return null;

    play(move);
    return move;
  }

  /// The computer's choice of cell.
  int? bestMove() {
    final options = availableCells;
    if (options.isEmpty) return null;

    return variant == Variant.classic
        ? _minimaxMove()
        : _heuristicMove();
  }

  /// Perfect play for the 3×3 board by full minimax.
  ///
  /// The tree is small enough to search exhaustively, so this never loses
  /// and always takes the fastest available win.
  int? _minimaxMove() {
    var bestScore = -1000;
    var best = availableCells.first;

    for (final cell in availableCells) {
      _board[cell] = Mark.o;
      final score = _minimax(0, false, -1000, 1000);
      _board[cell] = null;

      if (score > bestScore) {
        bestScore = score;
        best = cell;
      }
    }
    return best;
  }

  /// Alpha-beta minimax scored from the computer's point of view.
  ///
  /// Depth is folded into the score so a win now beats a win later and a
  /// loss later beats a loss now — without it the computer will dawdle,
  /// leaving a won game open for the player to escape.
  int _minimax(int depth, bool maximising, int alpha, int beta) {
    final result = _winnerOnBoard();
    if (result != null) {
      return result == Mark.o ? 100 - depth : depth - 100;
    }
    if (availableCells.isEmpty) return 0;

    if (maximising) {
      var best = -1000;
      for (final cell in availableCells) {
        _board[cell] = Mark.o;
        best = max(best, _minimax(depth + 1, false, alpha, beta));
        _board[cell] = null;

        alpha = max(alpha, best);
        if (beta <= alpha) break;
      }
      return best;
    }

    var best = 1000;
    for (final cell in availableCells) {
      _board[cell] = Mark.x;
      best = min(best, _minimax(depth + 1, true, alpha, beta));
      _board[cell] = null;

      beta = min(beta, best);
      if (beta <= alpha) break;
    }
    return best;
  }

  /// A move for the 5×5 board, where the tree is too large to search
  /// exhaustively.
  ///
  /// Takes an immediate win, blocks an immediate loss, and otherwise plays
  /// the cell that most extends its own lines while denying the player's.
  int _heuristicMove() {
    // Win now.
    for (final cell in availableCells) {
      _board[cell] = Mark.o;
      final won = _winnerOnBoard() == Mark.o;
      _board[cell] = null;
      if (won) return cell;
    }

    // Block a loss now.
    for (final cell in availableCells) {
      _board[cell] = Mark.x;
      final lost = _winnerOnBoard() == Mark.x;
      _board[cell] = null;
      if (lost) return cell;
    }

    var best = availableCells.first;
    var bestScore = -1;

    for (final cell in availableCells) {
      // Attacking and defending are both worth something; weighting the
      // player's threats slightly higher keeps the computer honest rather
      // than letting it race and lose.
      final score = _cellScore(cell, Mark.o) + _cellScore(cell, Mark.x) * 2;

      if (score > bestScore) {
        bestScore = score;
        best = cell;
      }
    }
    return best;
  }

  /// How much [cell] is worth to [mark], counting the runs it joins.
  int _cellScore(int cell, Mark mark) {
    final row = cell ~/ size;
    final col = cell % size;
    var score = 0;

    for (final (dr, dc) in const [(0, 1), (1, 0), (1, 1), (1, -1)]) {
      var own = 0;
      var open = 0;

      for (final direction in [1, -1]) {
        for (var step = 1; step < variant.inARow; step++) {
          final r = row + dr * step * direction;
          final c = col + dc * step * direction;
          if (r < 0 || r >= size || c < 0 || c >= size) break;

          final occupant = _board[r * size + c];
          if (occupant == mark) {
            own++;
          } else if (occupant == null) {
            open++;
            break;
          } else {
            break;
          }
        }
      }

      // A run is only worth anything if it could still reach the target.
      if (own + open + 1 >= variant.inARow) score += own * own + own;
    }
    return score;
  }

  /// The winner on the board right now, ignoring recorded state.
  Mark? _winnerOnBoard() {
    for (final line in _allLines) {
      final first = _board[line.first];
      if (first == null) continue;
      if (line.every((cell) => _board[cell] == first)) return first;
    }
    return null;
  }

  /// Recomputes the winner and the line that made it.
  void _refreshWinner() {
    _winner = null;
    _winningLine = const [];

    for (final line in _allLines) {
      final first = _board[line.first];
      if (first == null) continue;

      if (line.every((cell) => _board[cell] == first)) {
        _winner = first;
        _winningLine = line;
        return;
      }
    }
  }

  /// Every line of [Variant.inARow] cells on the board.
  ///
  /// Built once per game rather than per check: on a 5×5 board there are
  /// 60 of them, and the minimax touches this on every node.
  late final List<List<int>> _allLines = _buildLines();

  List<List<int>> _buildLines() {
    final need = variant.inARow;
    final lines = <List<int>>[];

    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        for (final (dr, dc) in const [(0, 1), (1, 0), (1, 1), (1, -1)]) {
          final endRow = r + dr * (need - 1);
          final endCol = c + dc * (need - 1);
          if (endRow < 0 || endRow >= size) continue;
          if (endCol < 0 || endCol >= size) continue;

          lines.add([
            for (var i = 0; i < need; i++) (r + dr * i) * size + (c + dc * i),
          ]);
        }
      }
    }
    return lines;
  }

  void _recordResult() {
    if (_winner == Mark.x) {
      _playerWins++;
    } else if (_winner == Mark.o) {
      _computerWins++;
    } else {
      _draws++;
    }
  }

  /// Starts a fresh board, keeping the tally.
  void newGame() {
    _board = List<Mark?>.filled(cellCount, null);
    _turn = Mark.x;
    _winner = null;
    _winningLine = const [];
  }

  /// Starts fresh and clears the tally.
  void resetScore() {
    newGame();
    _playerWins = 0;
    _computerWins = 0;
    _draws = 0;
  }
}
