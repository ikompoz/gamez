/// Pure sliding-vehicle logic — no Flutter dependencies.
///
/// Shared by Rush Hour (76), Unblock Me (77) and Parking Jam (78).
/// Vehicles lie in lanes on a square grid and slide only along their own
/// lane, any distance, until something is in the way. Two goals:
///
/// * [TrafficGoal.escape] — slide the target vehicle (always `A`, lying
///   flat) to the right-hand edge, where the exit is (Rush Hour, Unblock
///   Me);
/// * [TrafficGoal.clearAll] — drive every vehicle out of the lot, each
///   forwards, through the end of its lane it faces, once that end is
///   clear (Parking Jam). A vehicle may still back up within its lane.
///
/// A move is one slide of one vehicle, however far, or one drive out.
///
/// The three shipped screens each carried two hand-written puzzles, and
/// none had been checked: Rush Hour's first and both of Unblock Me's began
/// with vehicles on top of one another, and every Parking Jam car could
/// drive straight out — there was nothing to solve.
library;

import 'dart:collection';

/// What a puzzle asks for.
enum TrafficGoal { escape, clearAll }

/// A vehicle's place: top-left square, length, and which way it lies.
class Vehicle {
  final int row;
  final int col;
  final int length;
  final bool horizontal;

  /// Which way it faces along its lane: +1 right or down, −1 left or up,
  /// 0 for no front (escape puzzles).
  final int facing;

  const Vehicle(
    this.row,
    this.col,
    this.length,
    this.horizontal, [
    this.facing = 0,
  ]);

  Vehicle at(int offset) => horizontal
      ? Vehicle(row, offset, length, true, facing)
      : Vehicle(offset, col, length, false, facing);

  /// Where it sits along its lane.
  int get offset => horizontal ? col : row;

  List<(int, int)> get cells => [
    for (var i = 0; i < length; i++)
      horizontal ? (row, col + i) : (row + i, col),
  ];
}

/// A puzzle: its grid size, vehicles, and goal.
class TrafficPuzzle {
  final int size;
  final List<Vehicle> vehicles;
  final TrafficGoal goal;

  /// Letters for the vehicles, in [vehicles] order.
  final List<String> letters;

  const TrafficPuzzle._(this.size, this.vehicles, this.letters, this.goal);

  /// Reads a picture: one row per line, `.` empty, a letter per vehicle.
  /// In an escape puzzle the target is `A`. In a clear-all puzzle each
  /// vehicle's front square is written in lower case — `BBb` faces right.
  factory TrafficPuzzle.parse(List<String> rows, TrafficGoal goal) {
    final size = rows.length;
    if (rows.any((r) => r.length != size)) {
      throw ArgumentError.value(rows, 'rows', 'must be square');
    }
    final cells = <String, List<(int, int)>>{};
    final fronts = <String, (int, int)>{};
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        final ch = rows[r][c];
        if (ch == '.') continue;
        final upper = ch.toUpperCase();
        (cells[upper] ??= []).add((r, c));
        if (ch != upper) fronts[upper] = (r, c);
      }
    }
    final letters = cells.keys.toList()..sort();
    final vehicles = <Vehicle>[];
    for (final letter in letters) {
      final squares = cells[letter]!;
      final rowsUsed = squares.map((s) => s.$1).toSet();
      final colsUsed = squares.map((s) => s.$2).toSet();
      final horizontal = rowsUsed.length == 1;
      if (squares.length < 2 ||
          (!horizontal && colsUsed.length != 1) ||
          (horizontal ? colsUsed : rowsUsed).length != squares.length) {
        throw ArgumentError.value(
          rows,
          'rows',
          '$letter is not a straight vehicle', // l10n-ignore
        );
      }
      final top = rowsUsed.reduce((a, b) => a < b ? a : b);
      final left = colsUsed.reduce((a, b) => a < b ? a : b);
      var facing = 0;
      final front = fronts[letter];
      final last = horizontal
          ? (top, left + squares.length - 1)
          : (top + squares.length - 1, left);
      if (front != null) {
        if (front != (top, left) && front != last) {
          throw ArgumentError.value(
            rows,
            'rows',
            '$letter front is mid-vehicle', // l10n-ignore
          );
        }
        facing = front == (top, left) ? -1 : 1;
      } else if (goal == TrafficGoal.clearAll) {
        throw ArgumentError.value(rows, 'rows', '$letter has no front');
      }
      final vehicle = Vehicle(top, left, squares.length, horizontal, facing);
      final span = vehicle.cells.toSet();
      if (!squares.every(span.contains)) {
        throw ArgumentError.value(rows, 'rows', '$letter has a gap');
      }
      vehicles.add(vehicle);
    }
    if (goal == TrafficGoal.escape &&
        (letters.isEmpty ||
            letters.first != 'A' ||
            !vehicles.first.horizontal)) {
      throw ArgumentError.value(rows, 'rows', 'needs a flat target A');
    }
    return TrafficPuzzle._(size, vehicles, letters, goal);
  }
}

/// One move: which vehicle, and its new offset — or null to drive out.
typedef TrafficMove = (int vehicle, int? offset);

/// A puzzle being played.
class TrafficGame {
  final TrafficPuzzle puzzle;

  /// Each vehicle's offset along its lane, or null once driven out.
  late List<int?> _offsets;
  final List<List<int?>> _history = [];

  TrafficGame(this.puzzle) {
    reset();
  }

  /// A game at a given position: each vehicle's offset, or null if gone.
  /// For tests that search positions directly.
  TrafficGame.at(this.puzzle, List<int?> offsets) {
    _offsets = List.of(offsets);
  }

  /// Each vehicle's offset along its lane, or null once gone.
  List<int?> get offsets => List.unmodifiable(_offsets);

  int get size => puzzle.size;
  int get vehicleCount => puzzle.vehicles.length;
  int get moves => _history.length;
  bool get canUndo => _history.isNotEmpty;

  /// A vehicle where it stands now, or null if it has left.
  Vehicle? vehicle(int i) {
    final o = _offsets[i];
    return o == null ? null : puzzle.vehicles[i].at(o);
  }

  bool isGone(int i) => _offsets[i] == null;

  /// The vehicle covering a square, or null.
  int? vehicleAt(int row, int col) {
    for (var i = 0; i < vehicleCount; i++) {
      final v = vehicle(i);
      if (v != null && v.cells.contains((row, col))) return i;
    }
    return null;
  }

  bool get isSolved => _isSolved(_offsets);

  bool _isSolved(List<int?> offsets) => switch (puzzle.goal) {
    TrafficGoal.escape => offsets[0] == size - puzzle.vehicles[0].length,
    TrafficGoal.clearAll => offsets.every((o) => o == null),
  };

  // ── Moving ─────────────────────────────────────────────────────────────

  List<List<bool>> _occupied(List<int?> offsets, {int? except}) {
    final grid = List.generate(size, (_) => List.filled(size, false));
    for (var i = 0; i < offsets.length; i++) {
      final o = offsets[i];
      if (o == null || i == except) continue;
      for (final (r, c) in puzzle.vehicles[i].at(o).cells) {
        grid[r][c] = true;
      }
    }
    return grid;
  }

  /// The offsets vehicle [i] can slide to from [offsets], and whether it
  /// can drive out (in a clear-all puzzle).
  (List<int>, bool) _reach(List<int?> offsets, int i) {
    final o = offsets[i];
    if (o == null) return (const [], false);
    final grid = _occupied(offsets, except: i);
    final base = puzzle.vehicles[i];
    bool free(int offset) =>
        base.at(offset).cells.every((cell) => !grid[cell.$1][cell.$2]);
    final reach = <int>[];
    var lo = o, hi = o;
    while (lo - 1 >= 0 && free(lo - 1)) {
      reach.add(--lo);
    }
    while (hi + 1 + base.length <= size && free(hi + 1)) {
      reach.add(++hi);
    }
    final canLeave =
        puzzle.goal == TrafficGoal.clearAll &&
        (base.facing < 0 ? lo == 0 : hi == size - base.length);
    return (reach, canLeave);
  }

  /// Offsets vehicle [i] can slide to now.
  List<int> reachable(int i) => _reach(_offsets, i).$1;

  /// Whether vehicle [i] can drive out now (clear-all puzzles only): the
  /// way it faces is clear all the way to the edge.
  bool canLeave(int i) => _reach(_offsets, i).$2;

  /// Slides vehicle [i] to [offset], if nothing is in the way.
  bool slide(int i, int offset) {
    if (isSolved || _offsets[i] == null || offset == _offsets[i]) return false;
    if (!reachable(i).contains(offset)) return false;
    _history.add(List.of(_offsets));
    _offsets[i] = offset;
    return true;
  }

  /// Drives vehicle [i] out of the lot.
  bool leave(int i) {
    if (isSolved || !canLeave(i)) return false;
    _history.add(List.of(_offsets));
    _offsets[i] = null;
    return true;
  }

  /// Applies a move from the solver.
  bool apply(TrafficMove move) =>
      move.$2 == null ? leave(move.$1) : slide(move.$1, move.$2!);

  /// The offset that puts vehicle [i] across ([row], [col]), if that
  /// square is in its lane: as near as possible to where it is now.
  int? offsetToCover(int i, int row, int col) {
    final v = vehicle(i);
    if (v == null) return null;
    final along = v.horizontal ? col : row;
    final across = v.horizontal ? row : col;
    if (across != (v.horizontal ? v.row : v.col)) return null;
    if (along < v.offset) return along;
    if (along >= v.offset + v.length) return along - v.length + 1;
    return v.offset;
  }

  bool undo() {
    if (_history.isEmpty) return false;
    _offsets = _history.removeLast();
    return true;
  }

  void reset() {
    _offsets = [for (final v in puzzle.vehicles) v.offset];
    _history.clear();
  }

  // ── Solving ────────────────────────────────────────────────────────────

  String _key(List<int?> offsets) => offsets.map((o) => o ?? 'x').join(',');

  /// A shortest solution from here, or null if there is none.
  ///
  /// Breadth-first over positions, so the answer is a minimum number of
  /// moves; a level's difficulty is that number.
  ///
  /// In a clear-all puzzle every vehicle must drive out once, whatever
  /// else happens, and a vehicle leaving only ever opens space — so
  /// driving out whatever can leave, as soon as it can, never costs a
  /// move. The search therefore makes those exits at once and branches
  /// only on slides. Without that, a lot of twelve cars took up to 4.6s.
  List<TrafficMove>? solve() {
    final start = List<int?>.of(_offsets);
    if (_isSolved(start)) return const [];

    // Drives out everything that can leave, repeatedly; the exits made.
    List<TrafficMove> drain(List<int?> state) {
      final exits = <TrafficMove>[];
      if (puzzle.goal != TrafficGoal.clearAll) return exits;
      var changed = true;
      while (changed) {
        changed = false;
        for (var i = 0; i < state.length; i++) {
          if (state[i] != null && _reach(state, i).$2) {
            state[i] = null;
            exits.add((i, null));
            changed = true;
          }
        }
      }
      return exits;
    }

    final first = drain(start);
    if (_isSolved(start)) return first;

    final parent = <String, (String, List<TrafficMove>)>{};
    final seen = <String>{_key(start)};
    final queue = Queue<List<int?>>()..add(start);
    while (queue.isNotEmpty) {
      final state = queue.removeFirst();
      final key = _key(state);
      for (var i = 0; i < state.length; i++) {
        final (reach, leave) = _reach(state, i);
        final nexts = <(List<int?>, TrafficMove)>[
          for (final o in reach) (List.of(state)..[i] = o, (i, o)),
          if (leave) (List.of(state)..[i] = null, (i, null)),
        ];
        for (final (next, move) in nexts) {
          final steps = [move, ...drain(next)];
          final nk = _key(next);
          if (!seen.add(nk)) continue;
          parent[nk] = (key, steps);
          if (_isSolved(next)) {
            final path = <TrafficMove>[];
            var at = nk;
            while (parent.containsKey(at)) {
              final (prev, ms) = parent[at]!;
              path.insertAll(0, ms);
              at = prev;
            }
            return [...first, ...path];
          }
          queue.add(next);
        }
      }
    }
    return null;
  }

  /// The first move of a shortest solution from here.
  TrafficMove? hint() {
    final plan = solve();
    return plan == null || plan.isEmpty ? null : plan.first;
  }
}

/// Rush Hour's levels: the fewest moves each needs, and its picture.
///
/// Original puzzles, not copies of any published set. Each was made by
/// exploring every position reachable from a random layout and taking the
/// one farthest from a solution, then checked by [TrafficGame.solve]; the
/// tests check every move count again. Levels need 3 to 34 moves.
const List<(int, List<String>)> kRushHourLevels = [
  (3, ['...GG.', '.I.CCC', '.IAAF.', 'EEDDF.', 'H..BB.', 'H.....']),
  (4, ['.J....', '.JF.EI', 'AAF.EI', '.HDD..', '.H..G.', 'CCBBG.']),
  (5, ['FFF.II', 'JJDDD.', '.AA.E.', '.BGGE.', '.BHHE.', '.BCCC.']),
  (6, ['BHHHJJ', 'BK.FFF', 'BKAA.C', '.KEE.C', '.GDIII', '.GD.LL']),
  (7, ['..IJJ.', 'HHI.CK', '.AA.CK', 'BBDDD.', '.FFEEE', 'GG....']),
  (8, ['......', 'EEB..H', 'AAB..H', '.FBII.', 'GFCCD.', 'GF..D.']),
  (9, ['..DKK.', 'FFD.BE', '.HAABE', '.HIIGJ', '.MM.GJ', 'LL.CCC']),
  (10, ['IIEEG.', 'KK..GJ', '.AA.CJ', '..FBCJ', '..FBHH', '....DD']),
  (11, ['.EEDDJ', 'HH..IJ', '..AAIJ', '..KKBB', '.LLFFF', '.CCGGG']),
  (12, ['KKKEE.', '..BBFD', '.AAGFD', '.CCGF.', '..HGJJ', '..HII.']),
  (13, ['..JC..', 'E.JCDD', 'EAAIG.', '...IGB', '.HHFFB', '......']),
  (14, ['..D...', 'J.DIEE', 'JAAI..', '...IFK', 'HCGGFK', 'HCBBB.']),
  (15, ['..IJJJ', 'FFI.KH', 'DAA.KH', 'DBBBEH', '.G..E.', '.G.CC.']),
  (16, ['D.BB..', 'D.EELI', 'AAHFLI', '.GHFCJ', '.GK.CJ', '.GK...']),
  (17, ['...FII', 'K..FBL', 'K.AABL', '.GGHHL', 'CMEEDD', 'CM.JJJ']),
  (18, ['MLLGJJ', 'MBBGC.', 'AA..CD', '.EFFCD', '.EH...', 'KKHII.']),
  (20, ['...HH.', '..CJJI', 'AACK.I', '..CKEE', 'F.LLDG', 'FBBBDG']),
  (24, ['LL.ID.', 'FGGID.', 'F.CAAH', 'MMC..H', '.JEEEH', '.JBBKK']),
  (29, ['B.FFHH', 'BKKI.C', 'AALI.C', '..LEEC', '.GGGJ.', '..DDJ.']),
  (34, ['DFFEEK', 'D.LIIK', 'AALJ..', '...JBB', 'GGGJH.', '.CCCH.']),
];
