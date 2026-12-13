/// Pure Laser Box logic — no Flutter dependencies.
///
/// A square box hides a few mirrors, each `/` or `\`. Fire a laser in from
/// any port on the edge and see only where it comes out. From those
/// results, work out where the mirrors are, and mark them; then check.
///
/// A guess is right when the marked box behaves exactly like the hidden
/// one — every laser from every port comes out where the hidden box sends
/// it. That is judged by behaviour, not by comparing squares, so two
/// boxes no laser could tell apart are both right, and a puzzle can never
/// be unfair through ambiguity.
///
/// The version this replaces was not a black box: its mirrors were drawn
/// on the board for all to see, and the player added more of their own to
/// make two hand-written entry/exit pairs come true.
library;

import 'dart:math';

/// A mirror: `/` or `\`.
enum Mirror { slash, backslash }

/// A port on the edge: side (0 top, 1 right, 2 bottom, 3 left) and the
/// row or column along it.
typedef Port = (int side, int index);

/// What a shot showed.
class Shot {
  final Port entry;
  final Port exit;

  const Shot(this.entry, this.exit);
}

/// How large a box to deal.
enum Difficulty {
  easy(size: 5, mirrors: 3),
  medium(size: 6, mirrors: 5),
  hard(size: 8, mirrors: 8);

  final int size;
  final int mirrors;

  const Difficulty({required this.size, required this.mirrors});

  String get label => switch (this) {
    Difficulty.easy => 'Easy',
    Difficulty.medium => 'Medium',
    Difficulty.hard => 'Hard',
  };

  String get summary => '$size×$size';
}

/// Where a laser from [entry] leaves a box of [size] holding [mirrors].
///
/// Mirrors only reflect, and a path through them can be run backwards, so
/// a laser that goes in always comes out — it cannot loop. Nor can it come
/// back out where it went in: that would need it to reverse along its own
/// lane, a half turn no single mirror makes.
Port trace(int size, Map<(int, int), Mirror> mirrors, Port entry) {
  final (side, i) = entry;
  var (r, c, dr, dc) = switch (side) {
    0 => (0, i, 1, 0),
    1 => (i, size - 1, 0, -1),
    2 => (size - 1, i, -1, 0),
    _ => (i, 0, 0, 1),
  };
  while (r >= 0 && r < size && c >= 0 && c < size) {
    switch (mirrors[(r, c)]) {
      case Mirror.slash:
        (dr, dc) = (-dc, -dr);
      case Mirror.backslash:
        (dr, dc) = (dc, dr);
      case null:
        break;
    }
    r += dr;
    c += dc;
  }
  if (r < 0) return (0, c);
  if (c >= size) return (1, r);
  if (r >= size) return (2, c);
  return (3, r);
}

/// Every port of a box of [size], clockwise from the top left.
List<Port> portsOf(int size) => [
  for (var side = 0; side < 4; side++)
    for (var i = 0; i < size; i++) (side, i),
];

/// A Laser Box being played.
class LaserBoxGame {
  /// What a wrong check costs, in shots.
  static const int wrongCheckCost = 5;

  final Random _random;
  Difficulty _difficulty;

  late int _size;
  late Map<(int, int), Mirror> _hidden;
  final Map<(int, int), Mirror> _marks = {};
  final List<Shot> _shots = [];
  int _wrongChecks = 0;
  bool _solved = false;

  LaserBoxGame({Difficulty difficulty = Difficulty.easy, Random? random})
    : _difficulty = difficulty,
      _random = random ?? Random() {
    deal();
  }

  /// A box with known mirrors. For tests.
  LaserBoxGame.withMirrors(int size, Map<(int, int), Mirror> mirrors)
    : _difficulty = Difficulty.easy,
      _random = Random(0) {
    _size = size;
    _hidden = Map.of(mirrors);
  }

  // ── Reading ────────────────────────────────────────────────────────────

  Difficulty get difficulty => _difficulty;
  int get size => _size;
  int get mirrorCount => _hidden.length;
  List<Shot> get shots => List.unmodifiable(_shots);
  int get wrongChecks => _wrongChecks;
  bool get isSolved => _solved;

  /// Shots fired plus the cost of wrong checks. Lower is better.
  int get score => _shots.length + _wrongChecks * wrongCheckCost;

  Mirror? markAt(int row, int col) => _marks[(row, col)];
  int get markCount => _marks.length;

  /// The hidden mirrors. Shown once the box is solved.
  Map<(int, int), Mirror> get hidden => Map.unmodifiable(_hidden);

  /// The shot already fired from [port], if any — firing it again tells
  /// nothing new.
  Shot? shotFrom(Port port) {
    for (final s in _shots) {
      if (s.entry == port || s.exit == port) return s;
    }
    return null;
  }

  // ── Playing ────────────────────────────────────────────────────────────

  /// Fires a laser in at [port]. A port already used — as an entry or as
  /// the exit of an earlier shot — costs nothing and tells nothing new:
  /// a path run backwards is the same path.
  Shot? fire(Port port) {
    if (_solved) return null;
    final known = shotFrom(port);
    if (known != null) return known;
    final shot = Shot(port, trace(_size, _hidden, port));
    _shots.add(shot);
    return shot;
  }

  /// Cycles a mark on a square: none → `/` → `\` → none.
  bool cycleMark(int row, int col) {
    if (_solved) return false;
    switch (_marks[(row, col)]) {
      case null:
        _marks[(row, col)] = Mirror.slash;
      case Mirror.slash:
        _marks[(row, col)] = Mirror.backslash;
      case Mirror.backslash:
        _marks.remove((row, col));
    }
    return true;
  }

  /// Ports where the marked box and the hidden one disagree.
  List<Port> get disagreements => [
    for (final p in portsOf(_size))
      if (trace(_size, _marks, p) != trace(_size, _hidden, p)) p,
  ];

  /// Checks the marks. Right when every laser would come out the same way
  /// as from the hidden box; wrong costs [wrongCheckCost] shots.
  bool check() {
    if (_solved) return true;
    if (disagreements.isEmpty) {
      _solved = true;
      return true;
    }
    _wrongChecks++;
    return false;
  }

  /// Starts this box again: no shots, no marks.
  void restart() {
    _marks.clear();
    _shots.clear();
    _wrongChecks = 0;
    _solved = false;
  }

  void setDifficulty(Difficulty value) {
    _difficulty = value;
    deal();
  }

  /// Hides fresh mirrors on random squares. A mirror no laser can reach
  /// changes nothing any shot shows, and since guesses are judged by
  /// behaviour it need not be found.
  void deal() {
    _size = _difficulty.size;
    _hidden = {};
    final squares = [
      for (var r = 0; r < _size; r++)
        for (var c = 0; c < _size; c++) (r, c),
    ]..shuffle(_random);
    for (final sq in squares.take(_difficulty.mirrors)) {
      _hidden[sq] = _random.nextBool() ? Mirror.slash : Mirror.backslash;
    }
    restart();
  }

  /// Reveals one hidden mirror as a mark, fixing any wrong mark on that
  /// square first. Returns the square.
  (int, int)? hint() {
    if (_solved) return null;
    for (final MapEntry(:key, :value) in _marks.entries.toList()) {
      if (_hidden[key] != value) {
        _marks.remove(key);
        return key;
      }
    }
    for (final MapEntry(:key, :value) in _hidden.entries) {
      if (_marks[key] != value) {
        _marks[key] = value;
        return key;
      }
    }
    return null;
  }
}
