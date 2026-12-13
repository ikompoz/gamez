/// Pure tube-sorting logic — no Flutter dependencies.
///
/// Shared by Color Sort (71), Water Sort (72) and Ball Sort (73). Tubes
/// hold coloured units, bottom to top. A move takes from the top of one
/// tube to another that is empty or whose top matches; the puzzle is
/// solved when every tube is empty or full of one colour.
///
/// Two ways to move, which is the difference between the games:
///
/// * [MoveMode.pour] — liquid: the whole run of the top colour goes, as
///   much of it as fits (Color Sort, Water Sort);
/// * [MoveMode.single] — balls: one unit at a time (Ball Sort).
///
/// The three shipped screens were one copy of the same code. All three
/// poured whole runs, so Ball Sort was Color Sort under another name; and
/// none checked that a deal could be solved at all.
library;

import 'dart:math';

/// How much moves at once.
enum MoveMode { pour, single }

/// A move: from one tube to another.
typedef SortMove = (int, int);

/// What a hint found.
enum SortHint {
  /// A next move towards a solution.
  move,

  /// Already solved.
  solved,

  /// No solution from here: some moves must be undone.
  deadEnd,

  /// The search ran out of time before deciding.
  unknown,
}

/// A deal's shape: how many colours, how deep the tubes, how many spare.
class SortConfig {
  final int colors;
  final int capacity;
  final int spareTubes;
  final MoveMode mode;

  const SortConfig({
    required this.colors,
    this.capacity = 4,
    this.spareTubes = 2,
    this.mode = MoveMode.pour,
  });

  int get tubes => colors + spareTubes;
}

/// One level or difficulty of a sorting game.
class SortLevel {
  /// Shown in the picker.
  final String label;

  /// Used in the best-score key.
  final String key;

  final SortConfig config;

  /// A fixed deal, for numbered levels; null deals at random.
  final int? seed;

  const SortLevel({
    required this.label,
    required this.key,
    required this.config,
    this.seed,
  });
}

/// A sorting puzzle in progress.
class SortGame {
  final SortConfig config;
  final Random _random;

  late List<List<int>> _start;
  late List<List<int>> _tubes;
  final List<List<List<int>>> _history = [];

  int _dealsRejected = 0;

  SortGame(this.config, {Random? random}) : _random = random ?? Random() {
    deal();
  }

  /// A game from explicit tubes, bottom to top. For tests.
  SortGame.fromTubes(this.config, List<List<int>> tubes, {Random? random})
    : _random = random ?? Random(0) {
    if (tubes.length != config.tubes) {
      throw ArgumentError.value(tubes, 'tubes', 'need ${config.tubes}');
    }
    _start = [for (final t in tubes) List.of(t)];
    restart();
  }

  // ── Reading ────────────────────────────────────────────────────────────

  int get tubeCount => _tubes.length;

  int get capacity => config.capacity;

  /// A tube's contents, bottom to top.
  List<int> tube(int index) => List.unmodifiable(_tubes[index]);

  /// Moves made, net of undos.
  int get moves => _history.length;

  bool get canUndo => _history.isNotEmpty;

  /// How many random deals the last [deal] threw away as unsolvable.
  int get dealsRejected => _dealsRejected;

  static bool _isDone(List<int> tube, int capacity) =>
      tube.isEmpty ||
      (tube.length == capacity && tube.every((c) => c == tube.first));

  /// Whether a tube is finished: full of one colour.
  bool isComplete(int index) =>
      _tubes[index].isNotEmpty && _isDone(_tubes[index], capacity);

  bool get isSolved => _tubes.every((t) => _isDone(t, capacity));

  // ── Moving ─────────────────────────────────────────────────────────────

  /// How many units a move from [from] to [to] would carry; 0 if illegal.
  int amount(int from, int to) => _amount(_tubes, from, to);

  int _amount(List<List<int>> tubes, int from, int to) {
    if (from == to) return 0;
    if (from < 0 || to < 0 || from >= tubes.length || to >= tubes.length) {
      return 0;
    }
    final src = tubes[from];
    final dst = tubes[to];
    if (src.isEmpty || dst.length >= capacity) return 0;
    if (dst.isNotEmpty && dst.last != src.last) return 0;
    if (config.mode == MoveMode.single) return 1;
    var run = 0;
    for (var i = src.length - 1; i >= 0 && src[i] == src.last; i--) {
      run++;
    }
    return min(run, capacity - dst.length);
  }

  /// Makes a move. Returns whether anything moved.
  bool move(int from, int to) {
    final n = amount(from, to);
    if (n == 0 || isSolved) return false;
    _history.add([for (final t in _tubes) List.of(t)]);
    _apply(_tubes, from, to, n);
    return true;
  }

  static void _apply(List<List<int>> tubes, int from, int to, int n) {
    for (var i = 0; i < n; i++) {
      tubes[to].add(tubes[from].removeLast());
    }
  }

  /// Takes back the last move.
  bool undo() {
    if (_history.isEmpty) return false;
    _tubes = _history.removeLast();
    return true;
  }

  /// Back to the start of this deal.
  void restart() {
    _tubes = [for (final t in _start) List.of(t)];
    _history.clear();
  }

  /// Every legal move that is not pointless.
  ///
  /// Pointless: emptying a finished tube, or moving a tube that holds only
  /// one colour into an empty tube — it changes nothing that matters.
  List<SortMove> get usefulMoves => _usefulMoves(_tubes);

  List<SortMove> _usefulMoves(List<List<int>> tubes) {
    final result = <SortMove>[];
    for (var from = 0; from < tubes.length; from++) {
      final src = tubes[from];
      if (src.isEmpty || _isDone(src, capacity)) continue;
      final uniform = src.every((c) => c == src.first);
      for (var to = 0; to < tubes.length; to++) {
        final n = _amount(tubes, from, to);
        if (n == 0) continue;
        if (uniform && tubes[to].isEmpty) continue;
        result.add((from, to));
      }
    }
    return result;
  }

  /// Whether any legal move is left at all.
  bool get hasMoves {
    for (var from = 0; from < _tubes.length; from++) {
      for (var to = 0; to < _tubes.length; to++) {
        if (amount(from, to) > 0) return true;
      }
    }
    return false;
  }

  // ── Solving ────────────────────────────────────────────────────────────

  bool _lastSearchExhausted = false;

  bool get lastSearchExhausted => _lastSearchExhausted;

  /// A sequence of moves that solves the puzzle from [tubes] (default:
  /// the current position), or null if there is none or the search ran
  /// out of [within] (see [lastSearchExhausted]).
  ///
  /// Depth-first, remembering every position already explored. A position
  /// is remembered with its tubes sorted, since which tube is which does
  /// not matter — that alone cuts the space by orders of magnitude.
  List<SortMove>? solve({
    List<List<int>>? tubes,
    Duration within = const Duration(seconds: 2),
  }) {
    final state = [for (final t in tubes ?? _tubes) List.of(t)];
    final seen = <String>{};
    final path = <SortMove>[];
    final clock = Stopwatch()..start();
    var steps = 0;
    var ranOut = false;

    String key(List<List<int>> s) {
      final parts = [for (final t in s) t.join(',')]..sort();
      return parts.join('|');
    }

    bool search() {
      if (state.every((t) => _isDone(t, capacity))) return true;
      if (steps++ & 0xFF == 0 && clock.elapsed >= within) ranOut = true;
      if (ranOut) return false;
      if (!seen.add(key(state))) return false;

      final options = _usefulMoves(state);
      // Prefer moves onto a matching colour over moves into an empty tube.
      options.sort(
        (a, b) => (state[a.$2].isEmpty ? 1 : 0) - (state[b.$2].isEmpty ? 1 : 0),
      );
      for (final (from, to) in options) {
        final n = _amount(state, from, to);
        _apply(state, from, to, n);
        path.add((from, to));
        if (search()) return true;
        path.removeLast();
        _apply(state, to, from, n);
        if (ranOut) return false;
      }
      return false;
    }

    final ok = search();
    _lastSearchExhausted = ranOut;
    return ok ? path : null;
  }

  /// The plan hints are following, and the position it starts from.
  List<SortMove> _plan = const [];
  String? _planFrom;

  String get _exactKey => _tubes.map((t) => t.join(',')).join('|');

  /// The next move of a solution from here, or why there is none.
  ///
  /// Hints follow one plan for as long as the player stays on it. Solving
  /// afresh for every hint does not work: a depth-first answer can start
  /// differently from each position, so consecutive hints undid each
  /// other and never finished.
  (SortHint, SortMove?) hint({Duration within = const Duration(seconds: 2)}) {
    if (isSolved) return (SortHint.solved, null);
    if (_planFrom != _exactKey || _plan.isEmpty) {
      final plan = solve(within: within);
      if (plan == null) {
        _plan = const [];
        _planFrom = null;
        return (
          _lastSearchExhausted ? SortHint.unknown : SortHint.deadEnd,
          null,
        );
      }
      _plan = plan;
    }
    final next = _plan.first;
    // Where the plan will stand once this move is made.
    final after = [for (final t in _tubes) List.of(t)];
    _apply(after, next.$1, next.$2, _amount(after, next.$1, next.$2));
    _plan = _plan.sublist(1);
    _planFrom = after.map((t) => t.join(',')).join('|');
    return (SortHint.move, next);
  }

  // ── Dealing ────────────────────────────────────────────────────────────

  /// How long dealing may search for a solvable deal.
  static const Duration _dealBudget = Duration(seconds: 4);

  /// Deals a fresh, solvable puzzle.
  ///
  /// Shuffles the units into the coloured tubes, leaving the spares
  /// empty, and keeps the deal only if no tube starts finished and the
  /// solver can solve it. The shipped screens shuffled and dealt with no
  /// check of either.
  void deal() {
    _dealsRejected = 0;
    final clock = Stopwatch()..start();
    while (true) {
      final units = [
        for (var c = 0; c < config.colors; c++)
          for (var i = 0; i < capacity; i++) c,
      ]..shuffle(_random);
      final tubes = [
        for (var t = 0; t < config.colors; t++)
          units.sublist(t * capacity, (t + 1) * capacity),
        for (var s = 0; s < config.spareTubes; s++) <int>[],
      ];
      final startsDone = tubes.any((t) => t.isNotEmpty && _isDone(t, capacity));
      final remaining = _dealBudget - clock.elapsed;
      if (!startsDone &&
          solve(
                tubes: tubes,
                within: remaining.isNegative ? Duration.zero : remaining,
              ) !=
              null) {
        _start = tubes;
        restart();
        return;
      }
      _dealsRejected++;
      if (clock.elapsed > _dealBudget) {
        throw StateError('no solvable deal found for $config');
      }
    }
  }
}
