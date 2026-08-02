/// Pure Connect Four logic — no Flutter dependencies, deterministic when
/// given a seeded [Random].
library;

import 'dart:math';

/// Who occupies a cell.
enum Disc { empty, player, ai }

/// How a finished game ended.
enum ConnectFourResult { playerWins, aiWins, draw }

/// AI strength.
enum AiLevel {
  /// Win, block, then prefer the centre. Fast and beatable.
  easy(label: 'Easy', depth: 1),

  /// Three-ply lookahead.
  medium(label: 'Medium', depth: 4),

  /// Six-ply lookahead with position scoring.
  hard(label: 'Hard', depth: 6);

  final String label;
  final int depth;

  const AiLevel({required this.label, required this.depth});
}

/// A Connect Four board.
class ConnectFourGame {
  static const int defaultRows = 6;
  static const int defaultCols = 7;

  /// Discs in a row needed to win.
  static const int winLength = 4;

  final int rows;
  final int cols;
  final Random _random;

  AiLevel aiLevel;

  /// Row-major; `_board[0]` is the top row.
  late List<List<Disc>> _board;

  bool _playerTurn = true;
  ConnectFourResult? _result;

  /// Cells forming the winning line, for highlighting.
  List<(int, int)> _winningLine = const [];

  ConnectFourGame({
    this.rows = defaultRows,
    this.cols = defaultCols,
    this.aiLevel = AiLevel.medium,
    Random? random,
  }) : _random = random ?? Random() {
    reset();
  }

  /// Builds a game from a board of characters, for tests.
  ///
  /// `.` empty, `P` player, `A` ai. Rows are top to bottom.
  factory ConnectFourGame.fromRows(
    List<String> rows, {
    AiLevel aiLevel = AiLevel.medium,
    bool playerTurn = true,
    Random? random,
  }) {
    final game = ConnectFourGame(
      rows: rows.length,
      cols: rows.first.length,
      aiLevel: aiLevel,
      random: random,
    );
    for (var r = 0; r < rows.length; r++) {
      for (var c = 0; c < rows[r].length; c++) {
        game._board[r][c] = switch (rows[r][c]) {
          'P' => Disc.player,
          'A' => Disc.ai,
          _ => Disc.empty,
        };
      }
    }
    game._playerTurn = playerTurn;
    return game;
  }

  List<List<Disc>> get board => List.unmodifiable(
        _board.map(List<Disc>.unmodifiable),
      );

  bool get isPlayerTurn => _playerTurn;
  ConnectFourResult? get result => _result;
  bool get isOver => _result != null;
  List<(int, int)> get winningLine => List.unmodifiable(_winningLine);

  /// Clears the board for a new round.
  void reset() {
    _board = List.generate(rows, (_) => List.filled(cols, Disc.empty));
    _playerTurn = true;
    _result = null;
    _winningLine = const [];
  }

  /// Lowest empty row in [col], or -1 when the column is full.
  int lowestEmptyRow(int col) {
    if (col < 0 || col >= cols) return -1;
    for (var r = rows - 1; r >= 0; r--) {
      if (_board[r][col] == Disc.empty) return r;
    }
    return -1;
  }

  /// True when a disc can be dropped into [col].
  bool canDrop(int col) => !isOver && lowestEmptyRow(col) != -1;

  /// Columns that still have room.
  List<int> get availableColumns =>
      [for (var c = 0; c < cols; c++) if (lowestEmptyRow(c) != -1) c];

  /// True when no cell is empty.
  bool get isFull => availableColumns.isEmpty;

  /// Drops the player's disc into [col].
  ///
  /// Returns the row it landed in, or null when the move is illegal.
  int? dropPlayer(int col) {
    if (!_playerTurn || !canDrop(col)) return null;
    return _drop(col, Disc.player);
  }

  /// Plays the AI's turn. Returns the column chosen, or null when it cannot
  /// move.
  int? playAiTurn() {
    if (_playerTurn || isOver) return null;
    final col = chooseAiColumn();
    if (col == null) return null;
    _drop(col, Disc.ai);
    return col;
  }

  int? _drop(int col, Disc disc) {
    final row = lowestEmptyRow(col);
    if (row == -1) return null;

    _board[row][col] = disc;

    final line = winningLineThrough(row, col, disc);
    if (line != null) {
      _winningLine = line;
      _result = disc == Disc.player
          ? ConnectFourResult.playerWins
          : ConnectFourResult.aiWins;
    } else if (isFull) {
      _result = ConnectFourResult.draw;
    } else {
      _playerTurn = disc != Disc.player;
    }
    return row;
  }

  /// The four-in-a-row through [row], [col] for [disc], or null.
  List<(int, int)>? winningLineThrough(int row, int col, Disc disc) {
    const directions = [(0, 1), (1, 0), (1, 1), (1, -1)];

    for (final (dr, dc) in directions) {
      final line = <(int, int)>[(row, col)];

      // Walk both ways along this axis, collecting matching discs.
      for (final sign in [-1, 1]) {
        var r = row + dr * sign;
        var c = col + dc * sign;
        while (r >= 0 &&
            r < rows &&
            c >= 0 &&
            c < cols &&
            _board[r][c] == disc) {
          line.add((r, c));
          r += dr * sign;
          c += dc * sign;
        }
      }

      if (line.length >= winLength) {
        // Order the cells so the UI can draw the line end to end.
        line.sort((a, b) => a.$1 != b.$1 ? a.$1 - b.$1 : a.$2 - b.$2);
        return line;
      }
    }
    return null;
  }

  /// True when dropping [disc] into [col] would win immediately.
  bool isWinningMove(int col, Disc disc) {
    final row = lowestEmptyRow(col);
    if (row == -1) return false;

    _board[row][col] = disc;
    final won = winningLineThrough(row, col, disc) != null;
    _board[row][col] = Disc.empty;
    return won;
  }

  /// Picks the AI's column for the current board.
  ///
  /// Exposed so the choice can be tested without mutating the board.
  int? chooseAiColumn() {
    final options = availableColumns;
    if (options.isEmpty) return null;

    // Take a win, and block a loss, at every level — a miss here is the most
    // visible kind of AI mistake.
    for (final col in options) {
      if (isWinningMove(col, Disc.ai)) return col;
    }
    for (final col in options) {
      if (isWinningMove(col, Disc.player)) return col;
    }

    if (aiLevel == AiLevel.easy) return _preferCentre(options);

    var bestScore = -_infinity;
    final bestColumns = <int>[];

    for (final col in _searchOrder(options)) {
      final row = lowestEmptyRow(col);
      _board[row][col] = Disc.ai;
      final score = _minimax(
        depth: aiLevel.depth - 1,
        maximising: false,
        alpha: -_infinity,
        beta: _infinity,
      );
      _board[row][col] = Disc.empty;

      if (score > bestScore) {
        bestScore = score;
        bestColumns
          ..clear()
          ..add(col);
      } else if (score == bestScore) {
        bestColumns.add(col);
      }
    }

    // Break ties randomly so repeated games do not play out identically.
    return bestColumns[_random.nextInt(bestColumns.length)];
  }

  static const int _infinity = 1 << 30;

  /// Centre-first ordering makes alpha-beta prune far more effectively.
  List<int> _searchOrder(List<int> options) {
    final centre = cols ~/ 2;
    return [...options]
      ..sort((a, b) => (a - centre).abs().compareTo((b - centre).abs()));
  }

  int _preferCentre(List<int> options) {
    return _searchOrder(options).first;
  }

  /// Negamax-style search with alpha-beta pruning.
  int _minimax({
    required int depth,
    required bool maximising,
    required int alpha,
    required int beta,
  }) {
    final options = availableColumns;
    if (options.isEmpty) return 0;

    // A win available right now is worth more the sooner it arrives, so the
    // AI prefers a quick win over a slow one.
    for (final col in options) {
      if (isWinningMove(col, maximising ? Disc.ai : Disc.player)) {
        final magnitude = _infinity ~/ 2 + depth;
        return maximising ? magnitude : -magnitude;
      }
    }

    if (depth <= 0) return _evaluate();

    var best = maximising ? -_infinity : _infinity;
    var a = alpha;
    var b = beta;

    for (final col in _searchOrder(options)) {
      final row = lowestEmptyRow(col);
      _board[row][col] = maximising ? Disc.ai : Disc.player;
      final score = _minimax(
        depth: depth - 1,
        maximising: !maximising,
        alpha: a,
        beta: b,
      );
      _board[row][col] = Disc.empty;

      if (maximising) {
        if (score > best) best = score;
        if (best > a) a = best;
      } else {
        if (score < best) best = score;
        if (best < b) b = best;
      }
      if (b <= a) break; // Pruned.
    }
    return best;
  }

  /// Heuristic board score from the AI's point of view.
  int _evaluate() {
    var score = 0;

    // Centre control is worth holding.
    final centre = cols ~/ 2;
    for (var r = 0; r < rows; r++) {
      if (_board[r][centre] == Disc.ai) score += 3;
      if (_board[r][centre] == Disc.player) score -= 3;
    }

    // Score every four-cell window on the board.
    void scoreWindow(List<Disc> window) {
      final ai = window.where((d) => d == Disc.ai).length;
      final player = window.where((d) => d == Disc.player).length;
      final empty = window.where((d) => d == Disc.empty).length;

      // A window with both colours can never be completed, so it is neutral.
      if (ai > 0 && player > 0) return;

      if (ai == 3 && empty == 1) score += 10;
      if (ai == 2 && empty == 2) score += 4;
      if (player == 3 && empty == 1) score -= 12;
      if (player == 2 && empty == 2) score -= 4;
    }

    for (var r = 0; r < rows; r++) {
      for (var c = 0; c < cols; c++) {
        if (c + 3 < cols) {
          scoreWindow([for (var i = 0; i < 4; i++) _board[r][c + i]]);
        }
        if (r + 3 < rows) {
          scoreWindow([for (var i = 0; i < 4; i++) _board[r + i][c]]);
        }
        if (r + 3 < rows && c + 3 < cols) {
          scoreWindow([for (var i = 0; i < 4; i++) _board[r + i][c + i]]);
        }
        if (r + 3 < rows && c - 3 >= 0) {
          scoreWindow([for (var i = 0; i < 4; i++) _board[r + i][c - i]]);
        }
      }
    }
    return score;
  }
}
