/// Pure peg solitaire logic — no Flutter dependencies.
///
/// Shared by Peg Solitaire (74) and Hi-Q (75). A peg jumps over a
/// neighbour, up, down, left or right, into an empty hole, and the peg
/// jumped over is removed. The aim is to leave one peg — on a set hole.
///
/// ## Which puzzles can be solved
///
/// Colour each hole by (row + column) mod 3. A jump runs through three
/// holes in a line, one of each colour: two pegs leave two colours and
/// one arrives on the third, so every colour's count changes parity. The
/// parities of the *differences* between colour counts therefore never
/// change, and the same holds for (row − column) mod 3. A start and a
/// finish whose differences disagree cannot be joined by any sequence of
/// jumps — [parityAllows] checks it in microseconds.
///
/// That settles the shipped Hi-Q at once: it used the 37-hole French
/// board, emptied the centre, and asked for one peg left in the centre —
/// a combination the invariant rules out. It could not be won.
///
/// Positions are bitboards in a Dart `int`, one bit per hole. Boards here
/// have at most 41 holes, well inside the 64-bit ints of the Android, iOS
/// and macOS builds this app targets; there is no web build, whose
/// integers are narrower for bitwise work.
library;

/// A board: its holes, where the pegs start, and where it should finish.
class PegBoard {
  /// A stable id; the screen names the board from it.
  final String id;

  /// Rows of `o` (a hole) and `.` (no hole).
  final List<String> layout;

  /// The hole or holes empty at the start; every other hole has a peg.
  /// Ignored when [startPegs] is given.
  final List<(int, int)> startEmpty;

  /// The holes with pegs at the start, for a pattern puzzle; null means
  /// every hole but [startEmpty].
  final List<(int, int)>? startPegs;

  /// Where the last peg must stand.
  final (int, int) finish;

  const PegBoard({
    required this.id,
    required this.layout,
    required this.startEmpty,
    required this.finish,
    this.startPegs,
  });

  /// A pattern puzzle from a picture: `o` a peg, `_` an empty hole, `.`
  /// no hole.
  factory PegBoard.picture(
    String id,
    List<String> rows, {
    required (int, int) finish,
  }) => PegBoard(
    id: id,
    layout: [for (final row in rows) row.replaceAll('_', 'o')],
    startEmpty: const [],
    startPegs: [
      for (var r = 0; r < rows.length; r++)
        for (var c = 0; c < rows[r].length; c++)
          if (rows[r][c] == 'o') (r, c),
    ],
    finish: finish,
  );

  int get rows => layout.length;
  int get cols => layout.first.length;

  bool hasHole(int row, int col) =>
      row >= 0 &&
      row < rows &&
      col >= 0 &&
      col < layout[row].length &&
      layout[row][col] == 'o';
}

/// The classic 33-hole English board: start with the centre empty,
/// finish with one peg in the centre.
const kEnglishBoard = PegBoard(
  id: 'english',
  layout: [
    '..ooo..',
    '..ooo..',
    'ooooooo',
    'ooooooo',
    'ooooooo',
    '..ooo..',
    '..ooo..',
  ],
  startEmpty: [(3, 3)],
  finish: (3, 3),
);

/// A move: the peg's hole, the hole jumped over, the landing hole.
typedef Jump = ((int, int), (int, int), (int, int));

/// What a hint found.
enum PegHint { move, solved, deadEnd, unknown }

/// A peg solitaire game in progress.
class PegGame {
  final PegBoard board;

  /// Each hole's bit index, and back.
  late final Map<(int, int), int> _index;
  late final List<(int, int)> _holes;

  /// Every jump on this board, as bit masks.
  late final List<(int from, int over, int to)> _jumps;

  late int _pegs;
  final List<int> _history = [];

  PegGame(this.board) {
    _holes = [
      for (var r = 0; r < board.rows; r++)
        for (var c = 0; c < board.cols; c++)
          if (board.hasHole(r, c)) (r, c),
    ];
    _index = {for (var i = 0; i < _holes.length; i++) _holes[i]: i};
    _jumps = [
      for (final (r, c) in _holes)
        for (final (dr, dc) in const [(0, 1), (1, 0), (0, -1), (-1, 0)])
          if (board.hasHole(r + dr, c + dc) &&
              board.hasHole(r + 2 * dr, c + 2 * dc))
            (
              _index[(r, c)]!,
              _index[(r + dr, c + dc)]!,
              _index[(r + 2 * dr, c + 2 * dc)]!,
            ),
    ];
    reset();
  }

  /// A game from a picture: `o` a peg, `_` an empty hole, `.` no hole.
  /// For tests.
  factory PegGame.fromRows(List<String> rows, {required (int, int) finish}) =>
      PegGame(PegBoard.picture('test', rows, finish: finish));

  // ── Reading ────────────────────────────────────────────────────────────

  int get holeCount => _holes.length;

  List<(int, int)> get holes => List.unmodifiable(_holes);

  bool hasPeg(int row, int col) {
    final i = _index[(row, col)];
    return i != null && _pegs & (1 << i) != 0;
  }

  int get pegCount => _bitCount(_pegs);

  /// Jumps made so far, net of undos.
  int get moves => _history.length;

  bool get canUndo => _history.isNotEmpty;

  static int _bitCount(int v) {
    var n = 0;
    while (v != 0) {
      v &= v - 1;
      n++;
    }
    return n;
  }

  /// Whether one peg is left, on the finish hole.
  bool get isSolved =>
      pegCount == 1 && hasPeg(board.finish.$1, board.finish.$2);

  /// Whether no jump is left. The game is over, solved or not.
  bool get isStuck => legalJumps.isEmpty;

  // ── Moving ─────────────────────────────────────────────────────────────

  List<Jump> get legalJumps => [
    for (final (a, b, c) in _jumps)
      if (_canJump(_pegs, a, b, c)) (_holes[a], _holes[b], _holes[c]),
  ];

  static bool _canJump(int pegs, int a, int b, int c) =>
      pegs & (1 << a) != 0 && pegs & (1 << b) != 0 && pegs & (1 << c) == 0;

  /// The jumps the peg at ([row], [col]) can make.
  List<Jump> jumpsFrom(int row, int col) =>
      legalJumps.where((j) => j.$1 == (row, col)).toList();

  /// Jumps the peg at [from] to [to], if that is a legal jump.
  bool jump((int, int) from, (int, int) to) {
    final a = _index[from], c = _index[to];
    if (a == null || c == null) return false;
    for (final (ja, jb, jc) in _jumps) {
      if (ja == a && jc == c && _canJump(_pegs, ja, jb, jc)) {
        _history.add(_pegs);
        _pegs = _pegs & ~(1 << ja) & ~(1 << jb) | (1 << jc);
        return true;
      }
    }
    return false;
  }

  bool undo() {
    if (_history.isEmpty) return false;
    _pegs = _history.removeLast();
    return true;
  }

  /// Back to the starting position.
  void reset() {
    var pegs = 0;
    final start = board.startPegs;
    if (start != null) {
      for (final hole in start) {
        pegs |= 1 << _index[hole]!;
      }
    } else {
      pegs = (1 << _holes.length) - 1;
      for (final hole in board.startEmpty) {
        pegs &= ~(1 << _index[hole]!);
      }
    }
    _pegs = pegs;
    _history.clear();
  }

  // ── What can be solved ─────────────────────────────────────────────────

  /// The two parity signatures that no jump can change, for [pegs].
  (int, int) _signature(int pegs) {
    final sum = [0, 0, 0];
    final diff = [0, 0, 0];
    for (var i = 0; i < _holes.length; i++) {
      if (pegs & (1 << i) == 0) continue;
      final (r, c) = _holes[i];
      sum[(r + c) % 3]++;
      diff[((r - c) % 3 + 3) % 3]++;
    }
    int bits(List<int> n) => ((n[0] - n[1]) & 1) | (((n[1] - n[2]) & 1) << 1);
    return (bits(sum), bits(diff));
  }

  int get _finishBoard => 1 << _index[board.finish]!;

  /// Whether the parity invariant allows reaching the finish from here.
  /// A false is a proof that the puzzle cannot be solved; a true is not a
  /// promise that it can.
  bool get parityAllows => _signature(_pegs) == _signature(_finishBoard);

  bool _lastSearchExhausted = false;

  bool get lastSearchExhausted => _lastSearchExhausted;

  /// Jumps that finish the puzzle from here, or null if there are none or
  /// the search ran out of [within] (see [lastSearchExhausted]).
  ///
  /// Depth-first, remembering positions already shown to fail, and
  /// cutting any position the parity invariant rules out.
  List<Jump>? solve({Duration within = const Duration(seconds: 2)}) {
    final failed = <int>{};
    final path = <Jump>[];
    final target = _finishBoard;
    final targetSig = _signature(target);
    final clock = Stopwatch()..start();
    var steps = 0;
    var ranOut = false;

    bool search(int pegs) {
      if (pegs == target) return true;
      if (steps++ & 0x3FF == 0 && clock.elapsed >= within) ranOut = true;
      if (ranOut) return false;
      if (failed.contains(pegs)) return false;
      if (_signature(pegs) != targetSig) {
        failed.add(pegs);
        return false;
      }
      for (final (a, b, c) in _jumps) {
        if (!_canJump(pegs, a, b, c)) continue;
        path.add((_holes[a], _holes[b], _holes[c]));
        if (search(pegs & ~(1 << a) & ~(1 << b) | (1 << c))) return true;
        path.removeLast();
        if (ranOut) return false;
      }
      failed.add(pegs);
      return false;
    }

    final ok = search(_pegs);
    _lastSearchExhausted = ranOut;
    return ok ? path : null;
  }

  /// The next jump of a solution from here, following one plan while the
  /// player stays on it, or why there is none.
  (PegHint, Jump?) hint({Duration within = const Duration(seconds: 2)}) {
    if (isSolved) return (PegHint.solved, null);
    if (_planFrom != _pegs || _plan.isEmpty) {
      final plan = solve(within: within);
      if (plan == null) {
        _plan = const [];
        _planFrom = null;
        return (_lastSearchExhausted ? PegHint.unknown : PegHint.deadEnd, null);
      }
      _plan = plan;
    }
    final next = _plan.first;
    _plan = _plan.sublist(1);
    final (a, b, c) = (_index[next.$1]!, _index[next.$2]!, _index[next.$3]!);
    _planFrom = _pegs & ~(1 << a) & ~(1 << b) | (1 << c);
    return (PegHint.move, next);
  }

  List<Jump> _plan = const [];
  int? _planFrom;
}
