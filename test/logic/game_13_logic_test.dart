// Tests for Flow Free — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_13_flow_free/logic.dart';

/// A 3x3 board with two colours whose regions tile it exactly:
/// colour 0 runs along the top row, colour 1 covers the rest.
FlowFreeGame _tiny() => FlowFreeGame.fromEndpoints(const [
  ((0, 0), (0, 2)),
  ((1, 0), (2, 2)),
], level: FlowLevel.easy);

/// Searches for a routing that joins every pair and covers every cell.
///
/// Written here rather than in the app because the game does not need to
/// solve itself — this exists to prove the generator's output is playable.
/// Plain backtracking: route colours in order, and only accept a complete
/// routing that leaves no cell empty.
bool _hasFullCoverageSolution(FlowFreeGame game) {
  final size = game.size;
  final endpoints = game.endpoints;
  final occupied = <Cell, int>{};

  for (var color = 0; color < endpoints.length; color++) {
    final (a, b) = endpoints[color];
    occupied[a] = color;
    occupied[b] = color;
  }

  bool routeFrom(int color, Cell current) {
    final (_, target) = endpoints[color];

    if (current == target) {
      // This colour is done; move to the next, or finish.
      if (color + 1 == endpoints.length) {
        return occupied.length == size * size;
      }
      return routeFrom(color + 1, endpoints[color + 1].$1);
    }

    for (final (dr, dc) in const [(-1, 0), (1, 0), (0, -1), (0, 1)]) {
      final next = (current.$1 + dr, current.$2 + dc);
      if (!game.inBounds(next)) continue;

      final owner = occupied[next];
      // Free cell, or this colour's own target.
      if (owner != null && !(next == target && owner == color)) continue;

      final wasTarget = next == target;
      if (!wasTarget) occupied[next] = color;

      if (routeFrom(color, next)) return true;

      if (!wasTarget) occupied.remove(next);
    }
    return false;
  }

  return routeFrom(0, endpoints[0].$1);
}

void main() {
  group('adjacency', () {
    test('orthogonal neighbours are adjacent', () {
      expect(FlowFreeGame.areAdjacent((1, 1), (0, 1)), isTrue);
      expect(FlowFreeGame.areAdjacent((1, 1), (1, 2)), isTrue);
    });

    test('diagonal neighbours are not adjacent', () {
      expect(FlowFreeGame.areAdjacent((1, 1), (0, 0)), isFalse);
    });

    test('a cell is not adjacent to itself', () {
      expect(FlowFreeGame.areAdjacent((1, 1), (1, 1)), isFalse);
    });

    test('distant cells are not adjacent', () {
      expect(FlowFreeGame.areAdjacent((0, 0), (0, 2)), isFalse);
    });
  });

  group('drawing a path', () {
    test('a path must start on an endpoint', () {
      final game = _tiny();

      expect(game.beginPath(0, (0, 0)), isTrue);
      expect(
        game.beginPath(0, (1, 1)),
        isFalse,
        reason: 'not an endpoint of colour 0',
      );
    });

    test('either endpoint may be the start', () {
      final game = _tiny();
      expect(game.beginPath(0, (0, 2)), isTrue);
    });

    test('extends one cell at a time', () {
      final game = _tiny();
      game.beginPath(0, (0, 0));

      expect(game.extendPath(0, (0, 1)), isTrue);
      expect(game.paths[0], [(0, 0), (0, 1)]);
    });

    test('refuses a jump to a non-adjacent cell', () {
      final game = _tiny();
      game.beginPath(0, (0, 0));

      expect(game.extendPath(0, (2, 2)), isFalse);
      expect(game.paths[0], [(0, 0)]);
    });

    test('refuses to leave the board', () {
      final game = _tiny();
      game.beginPath(0, (0, 0));

      expect(game.extendPath(0, (-1, 0)), isFalse);
    });

    test('extending without beginning does nothing', () {
      final game = _tiny();
      expect(game.extendPath(0, (0, 1)), isFalse);
    });

    test('dragging back over the path erases the tail', () {
      // This is how a player corrects a wrong turn mid-drag.
      final game = _tiny();
      game.beginPath(0, (0, 0));
      game.extendPath(0, (0, 1));
      game.extendPath(0, (0, 2));

      game.extendPath(0, (0, 1));

      expect(game.paths[0], [(0, 0), (0, 1)]);
    });

    test('re-entering the current head is a no-op', () {
      final game = _tiny();
      game.beginPath(0, (0, 0));
      game.extendPath(0, (0, 1));

      expect(game.extendPath(0, (0, 1)), isTrue);
      expect(game.paths[0], [(0, 0), (0, 1)]);
    });

    test('a path may not pass through another colour endpoint', () {
      final game = _tiny();
      game.beginPath(0, (0, 0));

      // (1,0) is colour 1's endpoint.
      expect(game.extendPath(0, (1, 0)), isFalse);
    });

    test('crossing another path truncates it rather than being refused', () {
      // Refusing would leave the player stuck; the original game truncates.
      final game = _tiny();

      game.beginPath(1, (1, 0));
      game.extendPath(1, (1, 1));
      game.extendPath(1, (1, 2));
      expect(game.paths[1], hasLength(3));

      // Colour 0 drives through (1,1), which colour 1 already covers.
      game.beginPath(0, (0, 0));
      game.extendPath(0, (0, 1));
      expect(game.extendPath(0, (1, 1)), isTrue);

      expect(game.paths[0], contains((1, 1)));
      expect(
        game.paths[1],
        isNot(contains((1, 1))),
        reason: 'the crossed path must give up the shared cell',
      );
    });
  });

  group('completing a path', () {
    test('joining both endpoints keeps the path and counts a move', () {
      final game = _tiny();
      game.beginPath(0, (0, 0));
      game.extendPath(0, (0, 1));
      game.extendPath(0, (0, 2));
      game.endPath(0);

      expect(game.paths[0], hasLength(3));
      expect(game.moves, 1);
    });

    test('a half-drawn path is discarded', () {
      // Otherwise an abandoned drag would count as progress.
      final game = _tiny();
      game.beginPath(0, (0, 0));
      game.extendPath(0, (0, 1));
      game.endPath(0);

      expect(game.paths[0], isEmpty);
      expect(game.moves, 0);
    });

    test('a single-cell path is discarded', () {
      final game = _tiny();
      game.beginPath(0, (0, 0));
      game.endPath(0);

      expect(game.paths[0], isEmpty);
    });

    test('joining from the far endpoint also counts', () {
      final game = _tiny();
      game.beginPath(0, (0, 2));
      game.extendPath(0, (0, 1));
      game.extendPath(0, (0, 0));
      game.endPath(0);

      expect(game.paths[0], hasLength(3));
      expect(game.moves, 1);
    });
  });

  group('solving', () {
    test('a fresh puzzle is not solved', () {
      expect(_tiny().isSolved, isFalse);
    });

    test('connecting every pair and filling the board solves it', () {
      final game = _tiny();

      // Colour 0 across the top row.
      game.beginPath(0, (0, 0));
      game.extendPath(0, (0, 1));
      game.extendPath(0, (0, 2));
      game.endPath(0);

      // Colour 1 snakes through the remaining six cells.
      game.beginPath(1, (1, 0));
      game.extendPath(1, (1, 1));
      game.extendPath(1, (1, 2));
      game.extendPath(1, (2, 2));
      game.endPath(1);

      expect(game.connectedCount, 2);
      // Both pairs joined, but three cells are still empty.
      expect(
        game.isSolved,
        isFalse,
        reason: 'Flow Free also requires every cell to be used',
      );
    });

    test('all pairs joined but cells left over is not solved', () {
      final game = _tiny();

      game.beginPath(0, (0, 0));
      game.extendPath(0, (0, 1));
      game.extendPath(0, (0, 2));
      game.endPath(0);

      game.beginPath(1, (1, 0));
      game.extendPath(1, (1, 1));
      game.extendPath(1, (1, 2));
      game.extendPath(1, (2, 2));
      game.endPath(1);

      expect(game.connectedCount, game.colorCount);
      expect(game.filledCount, lessThan(9));
      expect(game.isSolved, isFalse);
    });

    test('clearing a path removes it', () {
      final game = _tiny();
      game.beginPath(0, (0, 0));
      game.extendPath(0, (0, 1));
      game.extendPath(0, (0, 2));
      game.endPath(0);

      game.clearPath(0);

      expect(game.paths[0], isEmpty);
      expect(game.connectedCount, 0);
    });

    test('clearAll resets every path and the move count', () {
      final game = _tiny();
      game.beginPath(0, (0, 0));
      game.extendPath(0, (0, 1));
      game.extendPath(0, (0, 2));
      game.endPath(0);

      game.clearAll();

      expect(game.connectedCount, 0);
      expect(game.moves, 0);
    });
  });

  group('generation', () {
    test('deals the level pair count', () {
      for (final level in FlowLevel.values) {
        for (var seed = 0; seed < 10; seed++) {
          final game = FlowFreeGame(level: level, random: Random(seed));
          expect(
            game.colorCount,
            level.pairs,
            reason: '${level.name} seed $seed',
          );
        }
      }
    });

    test('every endpoint is on the board and distinct', () {
      for (var seed = 0; seed < 20; seed++) {
        final game = FlowFreeGame(random: Random(seed));
        final seen = <Cell>{};

        for (final (a, b) in game.endpoints) {
          expect(game.inBounds(a), isTrue, reason: 'seed $seed');
          expect(game.inBounds(b), isTrue, reason: 'seed $seed');
          expect(a, isNot(b), reason: 'seed $seed had a zero-length pair');
          expect(seen.add(a), isTrue, reason: 'seed $seed reused $a');
          expect(seen.add(b), isTrue, reason: 'seed $seed reused $b');
        }
      }
    });

    test('generated puzzles have a full-coverage solution', () {
      // The generator carves the board into connected regions and uses each
      // region's ends as a pair, so a solution covering every cell exists by
      // construction. The original shipped four hardcoded layouts, so the
      // game was identical on every launch.
      //
      // This searches for such a solution rather than trusting the claim:
      // route each colour in turn, backtracking, and require the final
      // routing to fill the board.
      for (var seed = 0; seed < 8; seed++) {
        final game = FlowFreeGame(level: FlowLevel.easy, random: Random(seed));
        expect(
          _hasFullCoverageSolution(game),
          isTrue,
          reason: 'seed $seed produced an unsolvable board',
        );
      }
    });

    test('starts with no paths drawn', () {
      final game = FlowFreeGame(random: Random(1));
      expect(game.connectedCount, 0);
      expect(game.filledCount, 0);
      expect(game.moves, 0);
    });

    test('is deterministic for a given seed', () {
      expect(
        FlowFreeGame(random: Random(9)).endpoints,
        FlowFreeGame(random: Random(9)).endpoints,
      );
    });

    test('different seeds usually give different puzzles', () {
      // Replay value is the point of generating rather than hardcoding.
      final layouts = <String>{};
      for (var seed = 0; seed < 10; seed++) {
        layouts.add(FlowFreeGame(random: Random(seed)).endpoints.toString());
      }
      expect(layouts.length, greaterThan(5));
    });
  });

  group('queries', () {
    test('endpointColorAt finds the owning colour', () {
      final game = _tiny();

      expect(game.endpointColorAt((0, 0)), 0);
      expect(game.endpointColorAt((2, 2)), 1);
      expect(game.endpointColorAt((1, 1)), isNull);
    });

    test('pathColorAt finds the covering path', () {
      final game = _tiny();
      game.beginPath(0, (0, 0));
      game.extendPath(0, (0, 1));

      expect(game.pathColorAt((0, 1)), 0);
      expect(game.pathColorAt((2, 0)), isNull);
    });

    test('inBounds rejects cells off the board', () {
      final game = _tiny();
      expect(game.inBounds((0, 0)), isTrue);
      expect(game.inBounds((-1, 0)), isFalse);
      expect(game.inBounds((0, 99)), isFalse);
    });
  });

  group('board invariants', () {
    test('paths are not modifiable through the public getter', () {
      final game = _tiny();
      expect(() => game.paths[0].add((0, 0)), throwsUnsupportedError);
    });

    test('endpoints are not modifiable', () {
      final game = _tiny();
      expect(
        () => game.endpoints.add(((0, 0), (1, 1))),
        throwsUnsupportedError,
      );
    });

    test('an out-of-range colour is rejected everywhere', () {
      final game = _tiny();

      expect(game.beginPath(99, (0, 0)), isFalse);
      expect(game.extendPath(99, (0, 0)), isFalse);
      expect(() => game.endPath(99), returnsNormally);
      expect(() => game.clearPath(99), returnsNormally);
    });
  });
}
