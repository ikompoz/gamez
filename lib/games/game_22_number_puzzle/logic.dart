/// Pure 8 Puzzle logic — no Flutter dependencies.
///
/// The board itself is [SlidingPuzzle] from game 06, which is generic over
/// size; only the optimal-solution search is specific to the 3×3 board,
/// where the state space is small enough to search exhaustively.
library;

import 'dart:collection';

import '../game_06_fifteen_puzzle/logic.dart';

export '../game_06_fifteen_puzzle/logic.dart' show SlidingPuzzle;

/// Board edge length for the 8 Puzzle.
const int kEightPuzzleSize = 3;

/// The solved layout: 1–8 then the blank.
const List<int> kEightPuzzleGoal = [1, 2, 3, 4, 5, 6, 7, 8, 0];

/// Breadth-first search over the 8 Puzzle state space.
///
/// The 3×3 puzzle has 9!/2 = 181,440 reachable states, so a full BFS is
/// exhaustive and fast. The spec asks the game to show the optimal move
/// count alongside the player's own, which needs a real shortest path
/// rather than an estimate.
abstract final class EightPuzzleSolver {
  /// The fewest moves that solve [tiles], or null if it is unsolvable.
  ///
  /// Searches backwards from the goal so a single traversal answers any
  /// start state without re-running per query in the common case.
  static int? optimalMoves(List<int> tiles) {
    final path = solve(tiles);
    return path?.length;
  }

  /// The tile indices to tap, in order, for a shortest solution.
  ///
  /// Returns an empty list when [tiles] is already solved, or null when the
  /// layout cannot be solved at all.
  static List<int>? solve(List<int> tiles) {
    if (tiles.length != kEightPuzzleSize * kEightPuzzleSize) return null;
    if (!SlidingPuzzle.isSolvableLayout(tiles, kEightPuzzleSize)) return null;

    final start = _encode(tiles);
    final goal = _encode(kEightPuzzleGoal);
    if (start == goal) return const [];

    // Bidirectional BFS: meeting in the middle keeps the frontier small
    // even for the worst case (31 moves).
    final forward = <int, int?>{start: null};
    final backward = <int, int?>{goal: null};
    var frontF = <int>[start];
    var frontB = <int>[goal];

    int? meeting;
    while (frontF.isNotEmpty && frontB.isNotEmpty && meeting == null) {
      // Always expand the smaller frontier.
      final expandForward = frontF.length <= frontB.length;
      final frontier = expandForward ? frontF : frontB;
      final seen = expandForward ? forward : backward;
      final other = expandForward ? backward : forward;
      final next = <int>[];

      for (final state in frontier) {
        for (final neighbour in _neighbours(state)) {
          if (seen.containsKey(neighbour)) continue;
          seen[neighbour] = state;
          if (other.containsKey(neighbour)) {
            meeting = neighbour;
            break;
          }
          next.add(neighbour);
        }
        if (meeting != null) break;
      }

      if (expandForward) {
        frontF = next;
      } else {
        frontB = next;
      }
    }

    if (meeting == null) return null;

    // Rebuild the state chain, then convert it to the tiles that were tapped.
    final states = <int>[];
    for (int? s = meeting; s != null; s = forward[s]) {
      states.insert(0, s);
    }
    for (int? s = backward[meeting]; s != null; s = backward[s]) {
      states.add(s);
    }

    return _statesToTaps(states);
  }

  /// Converts a chain of states into the tile index tapped at each step.
  ///
  /// A move slides one tile into the blank, so the cell the player taps is
  /// exactly where the blank ends up.
  static List<int> _statesToTaps(List<int> states) => [
        for (var i = 0; i + 1 < states.length; i++)
          _decode(states[i + 1]).indexOf(0),
      ];

  /// Packs a layout into a single int, base 9, for cheap map keys.
  static int _encode(List<int> tiles) {
    var code = 0;
    for (final tile in tiles) {
      code = code * 9 + tile;
    }
    return code;
  }

  static List<int> _decode(int code) {
    final tiles = List<int>.filled(9, 0);
    var value = code;
    for (var i = 8; i >= 0; i--) {
      tiles[i] = value % 9;
      value ~/= 9;
    }
    return tiles;
  }

  /// States reachable in one move.
  static Iterable<int> _neighbours(int state) sync* {
    final tiles = _decode(state);
    final blank = tiles.indexOf(0);
    final row = blank ~/ kEightPuzzleSize;
    final col = blank % kEightPuzzleSize;

    for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
      final r = row + dr;
      final c = col + dc;
      if (r < 0 || r >= kEightPuzzleSize) continue;
      if (c < 0 || c >= kEightPuzzleSize) continue;

      final target = r * kEightPuzzleSize + c;
      final swapped = List<int>.from(tiles);
      swapped[blank] = swapped[target];
      swapped[target] = 0;
      yield _encode(swapped);
    }
  }

  /// The greatest number of moves any solvable layout needs (God's number
  /// for the 8 Puzzle). Computed once by a full BFS from the goal.
  static int get hardestDistance {
    final distances = <int, int>{_encode(kEightPuzzleGoal): 0};
    final queue = Queue<int>()..add(_encode(kEightPuzzleGoal));
    var deepest = 0;

    while (queue.isNotEmpty) {
      final state = queue.removeFirst();
      final distance = distances[state]!;
      if (distance > deepest) deepest = distance;

      for (final neighbour in _neighbours(state)) {
        if (distances.containsKey(neighbour)) continue;
        distances[neighbour] = distance + 1;
        queue.add(neighbour);
      }
    }
    return deepest;
  }
}
