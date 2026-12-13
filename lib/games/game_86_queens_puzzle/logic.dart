/// Pure N-Queens logic — no Flutter dependencies.
///
/// Place N queens on an N×N board so that no two share a row, a column or
/// a diagonal. Every size from 4 to 8 has several answers — 2, 10, 4, 40
/// and 92 — and the game keeps count of which ones the player has found.
///
/// The version this replaces had the rules right, but offered only sizes
/// 6 to 8 of the brief's 4 to 8, and never showed a solution count, which
/// the brief asks for.
library;

/// Sizes the game offers.
const List<int> kQueenSizes = [4, 5, 6, 7, 8];

/// Every answer for an N×N board, each as the column of the queen in each
/// row.
List<List<int>> allSolutions(int n) {
  final out = <List<int>>[];
  final cols = <int>[];
  void place(int row, int used, int diag, int anti) {
    if (row == n) {
      out.add(List.of(cols));
      return;
    }
    for (var c = 0; c < n; c++) {
      if (used & (1 << c) != 0) continue;
      if (diag & (1 << (row + c)) != 0) continue;
      if (anti & (1 << (row - c + n)) != 0) continue;
      cols.add(c);
      place(
        row + 1,
        used | 1 << c,
        diag | 1 << (row + c),
        anti | 1 << (row - c + n),
      );
      cols.removeLast();
    }
  }

  place(0, 0, 0, 0);
  return out;
}

/// Whether two queens attack each other.
bool attacks((int, int) a, (int, int) b) =>
    a != b &&
    (a.$1 == b.$1 ||
        a.$2 == b.$2 ||
        (a.$1 - b.$1).abs() == (a.$2 - b.$2).abs());

/// An N-Queens board being played.
class QueensGame {
  final int n;
  final Set<(int, int)> _queens = {};
  int _moves = 0;

  late final List<List<int>> _solutions = allSolutions(n);

  QueensGame(this.n);

  int get moves => _moves;
  int get queenCount => _queens.length;
  Set<(int, int)> get queens => Set.unmodifiable(_queens);
  bool hasQueen(int r, int c) => _queens.contains((r, c));

  /// How many answers this size has.
  int get solutionCount => _solutions.length;

  /// Queens attacked by another queen.
  Set<(int, int)> get conflicts => {
    for (final a in _queens)
      for (final b in _queens)
        if (attacks(a, b)) a,
  };

  /// Empty squares some queen attacks.
  bool isAttacked(int r, int c) =>
      !_queens.contains((r, c)) && _queens.any((q) => attacks(q, (r, c)));

  /// Whether N queens stand and none attacks another.
  bool get isSolved => _queens.length == n && conflicts.isEmpty;

  /// The answer on the board, as columns by row; null unless solved.
  String? get solutionKey {
    if (!isSolved) return null;
    final byRow = {for (final (r, c) in _queens) r: c};
    return [for (var r = 0; r < n; r++) byRow[r]].join(',');
  }

  /// Puts a queen on an empty square, or takes one off.
  bool toggle(int r, int c) {
    if (r < 0 || c < 0 || r >= n || c >= n) return false;
    if (!_queens.remove((r, c))) _queens.add((r, c));
    _moves++;
    return true;
  }

  void clear() {
    _queens.clear();
    _moves = 0;
  }

  /// Answers that keep every queen already on the board.
  Iterable<List<int>> get _extensions =>
      _solutions.where((s) => _queens.every((q) => s[q.$1] == q.$2));

  /// Whether the queens down so far are part of some answer.
  bool get canComplete => _extensions.isNotEmpty;

  /// Places a queen from an answer that keeps the queens already down.
  /// Returns the square, or null if no answer keeps them.
  (int, int)? hint({Set<String> avoid = const {}}) {
    if (isSolved) return null;
    final options = _extensions.toList();
    if (options.isEmpty) return null;
    // Prefer an answer not yet found, so hints lead somewhere new.
    final fresh = options.where((s) => !avoid.contains(s.join(','))).toList();
    final answer = (fresh.isNotEmpty ? fresh : options).first;
    for (var r = 0; r < n; r++) {
      if (!_queens.contains((r, answer[r]))) {
        _queens.add((r, answer[r]));
        _moves++;
        return (r, answer[r]);
      }
    }
    return null;
  }
}
