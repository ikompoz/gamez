/// Pure Knight's Tour logic — no Flutter dependencies.
///
/// Move a knight so it lands on every square of the board exactly once.
/// The player chooses where it starts.
///
/// The version this replaces had the rules right but offered only a 6×6
/// board, always starting in the corner, with no undo — a single wrong
/// move ended the tour for good — and no hint. Its brief asks for 5×5 or
/// 6×6.
library;

/// Board sizes offered.
const List<int> kTourSizes = [5, 6];

const List<(int, int)> _jumps = [
  (-2, -1), (-2, 1), (-1, -2), (-1, 2), //
  (1, -2), (1, 2), (2, -1), (2, 1),
];

/// A Knight's Tour being played.
class KnightTour {
  final int n;
  final List<(int, int)> _path = [];

  KnightTour(this.n);

  // ── Reading ────────────────────────────────────────────────────────────

  List<(int, int)> get path => List.unmodifiable(_path);
  (int, int)? get knight => _path.isEmpty ? null : _path.last;
  int get visited => _path.length;
  bool get started => _path.isNotEmpty;

  /// The move number on which a square was visited, from 1; 0 if not yet.
  int orderOf(int r, int c) => _path.indexOf((r, c)) + 1;

  bool _inside(int r, int c) => r >= 0 && c >= 0 && r < n && c < n;

  /// Unvisited squares a knight on [from] can jump to.
  List<(int, int)> _movesFrom((int, int) from, Set<(int, int)> seen) => [
    for (final (dr, dc) in _jumps)
      if (_inside(from.$1 + dr, from.$2 + dc) &&
          !seen.contains((from.$1 + dr, from.$2 + dc)))
        (from.$1 + dr, from.$2 + dc),
  ];

  /// Squares the knight can jump to now.
  List<(int, int)> get reachable {
    final k = knight;
    return k == null ? const [] : _movesFrom(k, _path.toSet());
  }

  bool get isComplete => _path.length == n * n;

  /// Whether the knight has no move left before visiting every square.
  bool get isStuck => started && !isComplete && reachable.isEmpty;

  /// Whether a tour can start on [r], [c].
  ///
  /// A knight always lands on the other colour. On an odd board one colour
  /// has a square more, so a tour visiting every square must start (and
  /// end) on that colour: on a 5×5, the 13 squares where row + column is
  /// even. On a 6×6 every square works. A search confirms both for every
  /// square in the tests; the screen uses this rule rather than search,
  /// since proving a 5×5 start impossible took up to half a second.
  bool canStartOn(int r, int c) => n.isEven || (r + c).isEven;

  // ── Playing ────────────────────────────────────────────────────────────

  /// Puts the knight on its first square.
  bool start(int r, int c) {
    if (started || !_inside(r, c) || !canStartOn(r, c)) return false;
    _path.add((r, c));
    return true;
  }

  /// Jumps the knight to [r], [c], if that is a legal knight's move to a
  /// square not yet visited.
  bool move(int r, int c) {
    if (!reachable.contains((r, c))) return false;
    _path.add((r, c));
    return true;
  }

  /// Takes back the last jump — or the start, if it is the only square.
  bool undo() {
    if (_path.isEmpty) return false;
    _path.removeLast();
    return true;
  }

  void reset() => _path.clear();

  // ── Solving ────────────────────────────────────────────────────────────

  bool _lastSearchExhausted = false;
  bool get lastSearchExhausted => _lastSearchExhausted;

  /// The rest of a tour from the current position, or null if there is
  /// none or the search ran out of [maxSteps].
  ///
  /// Depth-first, trying first the move with the fewest onward moves
  /// (Warnsdorff's rule), which finds tours with very little backtracking.
  List<(int, int)>? completion({int maxSteps = 200000}) =>
      _search(List.of(_path), maxSteps);

  List<(int, int)>? _search(List<(int, int)> path, int maxSteps) {
    var steps = 0;
    var ranOut = false;
    final seen = path.toSet();
    final added = <(int, int)>[];

    bool go() {
      if (seen.length == n * n) return true;
      if (++steps > maxSteps) {
        ranOut = true;
        return false;
      }
      final here = added.isEmpty ? path.last : added.last;
      final options = _movesFrom(here, seen)
        ..sort(
          (a, b) =>
              _movesFrom(a, seen).length.compareTo(_movesFrom(b, seen).length),
        );
      for (final next in options) {
        seen.add(next);
        added.add(next);
        if (go()) return true;
        added.removeLast();
        seen.remove(next);
        if (ranOut) return false;
      }
      return false;
    }

    final ok = path.isNotEmpty && go();
    _lastSearchExhausted = ranOut;
    return ok ? added : null;
  }

  /// Whether a full tour can start from [r], [c].
  bool tourExistsFrom(int r, int c) => _search([(r, c)], 2000000) != null;

  /// The next jump of a tour from here, or null if none can be completed.
  (int, int)? hint() {
    if (!started || isComplete) return null;
    final rest = completion();
    if (rest == null || rest.isEmpty) return null;
    _path.add(rest.first);
    return rest.first;
  }
}
