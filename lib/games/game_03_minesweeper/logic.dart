/// Pure Minesweeper logic — no Flutter dependencies, deterministic when given
/// a seeded [Random].
library;

import 'dart:math';

/// Board presets.
enum MinesweeperLevel {
  easy(rows: 9, cols: 9, mines: 10, label: 'Easy'),
  medium(rows: 16, cols: 16, mines: 40, label: 'Medium'),
  hard(rows: 16, cols: 30, mines: 99, label: 'Hard');

  final int rows;
  final int cols;
  final int mines;
  final String label;

  const MinesweeperLevel({
    required this.rows,
    required this.cols,
    required this.mines,
    required this.label,
  });

  int get cellCount => rows * cols;
}

/// How a cell appears to the player.
enum CellState { hidden, revealed, flagged }

/// Outcome of the current round.
enum MinesweeperStatus { playing, won, lost }

/// A Minesweeper board.
///
/// Mines are placed on the first reveal, not at construction, so the opening
/// move can be guaranteed safe.
class MinesweeperGame {
  final MinesweeperLevel level;
  final Random _random;

  late List<bool> _mines;
  late List<bool> _revealed;
  late List<bool> _flagged;

  bool _minesPlaced = false;
  MinesweeperStatus _status = MinesweeperStatus.playing;

  /// The mine the player detonated, so the UI can highlight it.
  int? _detonatedIndex;

  MinesweeperGame({
    this.level = MinesweeperLevel.easy,
    Random? random,
  }) : _random = random ?? Random() {
    reset();
  }

  int get rows => level.rows;
  int get cols => level.cols;
  int get cellCount => level.cellCount;
  int get mineCount => level.mines;

  MinesweeperStatus get status => _status;
  bool get isPlaying => _status == MinesweeperStatus.playing;
  bool get isWon => _status == MinesweeperStatus.won;
  bool get isLost => _status == MinesweeperStatus.lost;

  /// True once the first cell has been revealed and the clock should run.
  bool get hasStarted => _minesPlaced;

  int? get detonatedIndex => _detonatedIndex;

  /// Number of flags placed.
  int get flagCount => _flagged.where((f) => f).length;

  /// Mines minus flags — may go negative if the player over-flags.
  int get minesRemaining => mineCount - flagCount;

  /// Clears the board for a new round.
  void reset() {
    _mines = List.filled(cellCount, false);
    _revealed = List.filled(cellCount, false);
    _flagged = List.filled(cellCount, false);
    _minesPlaced = false;
    _status = MinesweeperStatus.playing;
    _detonatedIndex = null;
  }

  /// Converts row/column to a flat index.
  int indexOf(int row, int col) => row * cols + col;

  int rowOf(int index) => index ~/ cols;
  int colOf(int index) => index % cols;

  bool isRevealed(int index) => _revealed[index];
  bool isFlagged(int index) => _flagged[index];

  /// True only where a mine sits. Before the first reveal this is all false.
  bool isMine(int index) => _mines[index];

  /// How a cell should be drawn.
  CellState stateOf(int index) {
    if (_revealed[index]) return CellState.revealed;
    if (_flagged[index]) return CellState.flagged;
    return CellState.hidden;
  }

  /// Indices of the up-to-eight neighbours of [index].
  List<int> neighbours(int index) {
    final row = rowOf(index);
    final col = colOf(index);
    final result = <int>[];

    for (var dr = -1; dr <= 1; dr++) {
      for (var dc = -1; dc <= 1; dc++) {
        if (dr == 0 && dc == 0) continue;
        final r = row + dr;
        final c = col + dc;
        if (r >= 0 && r < rows && c >= 0 && c < cols) {
          result.add(indexOf(r, c));
        }
      }
    }
    return result;
  }

  /// Number of mines adjacent to [index].
  int adjacentMines(int index) =>
      neighbours(index).where((i) => _mines[i]).length;

  /// Flags adjacent to [index], used for chording.
  int adjacentFlags(int index) =>
      neighbours(index).where((i) => _flagged[i]).length;

  /// Places mines, keeping [safeIndex] and every neighbour of it clear.
  ///
  /// Clearing the whole neighbourhood — not just the tapped cell — is what
  /// makes the opening move always expand into a region rather than a lone
  /// number. The previous implementation excluded only the tapped cell.
  void placeMines(int safeIndex) {
    if (_minesPlaced) return;

    final forbidden = {safeIndex, ...neighbours(safeIndex)};
    // On a board too dense to keep the full neighbourhood clear, fall back to
    // protecting just the tapped cell so generation still terminates.
    final available = cellCount - forbidden.length;
    final effective = available >= mineCount ? forbidden : {safeIndex};

    final candidates = [
      for (var i = 0; i < cellCount; i++)
        if (!effective.contains(i)) i,
    ]..shuffle(_random);

    for (var i = 0; i < mineCount && i < candidates.length; i++) {
      _mines[candidates[i]] = true;
    }
    _minesPlaced = true;
  }

  /// Reveals [index], cascading through empty regions.
  ///
  /// Returns the indices newly revealed, so the UI can animate them.
  List<int> reveal(int index) {
    if (!isPlaying) return const [];
    if (_revealed[index] || _flagged[index]) return const [];

    if (!_minesPlaced) placeMines(index);

    if (_mines[index]) {
      _revealed[index] = true;
      _detonatedIndex = index;
      _status = MinesweeperStatus.lost;
      // Expose every mine so the player can see the board.
      for (var i = 0; i < cellCount; i++) {
        if (_mines[i]) _revealed[i] = true;
      }
      return [index];
    }

    // Iterative flood fill: recursion overflows the stack on large boards.
    final opened = <int>[];
    final queue = <int>[index];

    while (queue.isNotEmpty) {
      final current = queue.removeLast();
      if (_revealed[current] || _flagged[current]) continue;

      _revealed[current] = true;
      opened.add(current);

      if (adjacentMines(current) == 0) {
        for (final n in neighbours(current)) {
          if (!_revealed[n] && !_flagged[n]) queue.add(n);
        }
      }
    }

    _checkWon();
    return opened;
  }

  /// Toggles a flag on a hidden cell. Returns true when the flag changed.
  bool toggleFlag(int index) {
    if (!isPlaying || _revealed[index]) return false;
    _flagged[index] = !_flagged[index];
    return true;
  }

  /// Reveals every unflagged neighbour when a revealed number already has
  /// that many flags around it — the standard "chord" shortcut.
  ///
  /// Returns the indices revealed, empty when the chord does not apply.
  List<int> chord(int index) {
    if (!isPlaying || !_revealed[index]) return const [];

    final adjacent = adjacentMines(index);
    if (adjacent == 0 || adjacentFlags(index) != adjacent) return const [];

    final opened = <int>[];
    for (final n in neighbours(index)) {
      if (!_revealed[n] && !_flagged[n]) {
        opened.addAll(reveal(n));
        if (isLost) break;
      }
    }
    return opened;
  }

  /// Wins once every non-mine cell is revealed.
  void _checkWon() {
    for (var i = 0; i < cellCount; i++) {
      if (!_mines[i] && !_revealed[i]) return;
    }
    _status = MinesweeperStatus.won;
    // Auto-flag the remaining mines, as the original game does on a win.
    for (var i = 0; i < cellCount; i++) {
      if (_mines[i]) _flagged[i] = true;
    }
  }
}
