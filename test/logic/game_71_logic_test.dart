// Logic tests for the tube-sorting engine behind Color Sort (71), and
// shared with Water Sort (72) and Ball Sort (73).
//
// The shipped Color Sort dealt four colours into five tubes — one spare —
// with no check that the deal could be solved: **153 of 300** such deals
// cannot be. Ball Sort was the same code and poured whole runs, so it was
// not ball sort at all.
import 'dart:collection';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_71_color_sort/logic.dart';

const _pour = SortConfig(colors: 2, capacity: 3, spareTubes: 1);
const _small3 = SortConfig(colors: 3, capacity: 3, spareTubes: 1);
const _balls3 = SortConfig(
  colors: 3,
  capacity: 3,
  spareTubes: 1,
  mode: MoveMode.single,
);

/// Whether [tubes] can be solved, by breadth-first search over every legal
/// move with no pruning at all. Only for tiny configs.
bool _bruteSolvable(SortConfig config, List<List<int>> tubes) {
  String key(List<List<int>> s) => s.map((t) => t.join(',')).join('|');
  final start = [for (final t in tubes) List.of(t)];
  final seen = <String>{key(start)};
  final queue = Queue<List<List<int>>>()..add(start);
  while (queue.isNotEmpty) {
    final state = queue.removeFirst();
    final game = SortGame.fromTubes(config, state);
    if (game.isSolved) return true;
    for (var a = 0; a < state.length; a++) {
      for (var b = 0; b < state.length; b++) {
        final next = SortGame.fromTubes(config, state);
        if (!next.move(a, b)) continue;
        final tubesAfter = [
          for (var t = 0; t < state.length; t++) next.tube(t).toList(),
        ];
        if (seen.add(key(tubesAfter))) queue.add(tubesAfter);
      }
    }
  }
  return false;
}

void main() {
  group('pouring', () {
    test('the whole top run pours, as far as it fits', () {
      final game = SortGame.fromTubes(
        const SortConfig(colors: 2, capacity: 4, spareTubes: 1),
        [
          [1, 0, 0, 0],
          [0, 1, 1, 1],
          [],
        ],
      );

      expect(game.move(0, 2), isTrue);
      expect(game.tube(2), [0, 0, 0]);
      expect(game.tube(0), [1]);
    });

    test('a pour stops when the target is full', () {
      final game = SortGame.fromTubes(
        const SortConfig(colors: 2, capacity: 4, spareTubes: 1),
        [
          [1, 0, 0, 0],
          [1, 1, 0],
          [],
        ],
      );

      expect(game.amount(0, 1), 1);
      game.move(0, 1);
      expect(game.tube(0), [1, 0, 0]);
    });

    test('a pour needs a matching top or an empty tube', () {
      final game = SortGame.fromTubes(_pour, [
        [0, 1, 0],
        [1, 0, 1],
        [],
      ]);

      expect(game.move(0, 1), isFalse);
      expect(game.move(0, 0), isFalse);
      expect(game.move(0, 2), isTrue);
    });

    test('nothing pours from an empty tube or into a full one', () {
      final game = SortGame.fromTubes(_pour, [
        [0, 1, 0],
        [1, 0, 1],
        [],
      ]);

      expect(game.amount(2, 0), 0);
      expect(game.amount(0, 1), 0);
      expect(game.amount(9, 0), 0);
    });
  });

  group('balls', () {
    test('move one at a time, even off a run', () {
      // Ball Sort was the same code as Color Sort and poured whole runs.
      final game = SortGame.fromTubes(
        const SortConfig(
          colors: 2,
          capacity: 4,
          spareTubes: 1,
          mode: MoveMode.single,
        ),
        [
          [1, 0, 0, 0],
          [0, 1, 1, 1],
          [],
        ],
      );

      expect(game.amount(0, 2), 1);
      game.move(0, 2);
      expect(game.tube(2), [0]);
      expect(game.tube(0), [1, 0, 0]);
    });
  });

  group('winning, undoing and restarting', () {
    test('sorted tubes win and empty tubes count as done', () {
      final game = SortGame.fromTubes(_pour, [
        [0, 0, 0],
        [],
        [1, 1, 1],
      ]);

      expect(game.isSolved, isTrue);
      expect(game.isComplete(0), isTrue);
      expect(game.isComplete(1), isFalse, reason: 'empty is not complete');
    });

    test('a half-sorted board does not win', () {
      final game = SortGame.fromTubes(_pour, [
        [0, 0],
        [0],
        [1, 1, 1],
      ]);

      expect(game.isSolved, isFalse);
    });

    test('undo takes back exactly one move', () {
      final game = SortGame.fromTubes(_pour, [
        [0, 1, 0],
        [1, 0, 1],
        [],
      ]);
      game.move(0, 2);
      game.move(1, 0);

      expect(game.undo(), isTrue);
      expect(game.tube(0), [0, 1]);
      expect(game.moves, 1);
      expect(game.undo(), isTrue);
      expect(game.tube(0), [0, 1, 0]);
      expect(game.undo(), isFalse);
    });

    test('restart returns to the same deal', () {
      final game = SortGame(const SortConfig(colors: 4), random: Random(1));
      final start = [for (var t = 0; t < game.tubeCount; t++) game.tube(t)];
      final (a, b) = game.usefulMoves.first;
      game.move(a, b);
      game.restart();

      for (var t = 0; t < game.tubeCount; t++) {
        expect(game.tube(t), start[t]);
      }
      expect(game.moves, 0);
    });

    test('no move is accepted once solved', () {
      final game = SortGame.fromTubes(_pour, [
        [0, 0, 0],
        [],
        [1, 1, 1],
      ]);

      expect(game.move(0, 1), isFalse);
    });

    test('a full board with no matching tops has no moves', () {
      final game = SortGame.fromTubes(
        const SortConfig(colors: 3, capacity: 2, spareTubes: 0),
        [
          [0, 1],
          [1, 2],
          [2, 0],
        ],
      );

      expect(game.hasMoves, isFalse);
      expect(game.isSolved, isFalse);
    });
  });

  group('the solver', () {
    test('agrees with an unpruned search on every small deal', () {
      // The solver skips moves it judges pointless and remembers positions
      // with tubes sorted. Brute force does neither, so agreement shows
      // the shortcuts never hide a solution.
      final units = [0, 0, 0, 1, 1, 1, 2, 2, 2];
      final seen = <String>{};
      var checked = 0, unsolvable = 0;
      for (final config in [_small3, _balls3]) {
        final random = Random(7);
        for (var trial = 0; trial < 60; trial++) {
          final shuffled = List.of(units)..shuffle(random);
          final tubes = [
            shuffled.sublist(0, 3),
            shuffled.sublist(3, 6),
            shuffled.sublist(6, 9),
            <int>[],
          ];
          final key = '${config.mode}${tubes.join()}';
          if (!seen.add(key)) continue;

          final game = SortGame.fromTubes(config, tubes);
          final plan = game.solve();
          final brute = _bruteSolvable(config, tubes);
          expect(plan != null, brute, reason: key);
          if (!brute) unsolvable++;
          checked++;
        }
      }
      expect(checked, greaterThan(10));
      expect(unsolvable, greaterThan(0), reason: 'both answers exercised');
    });

    test('its plan really solves the deal', () {
      for (var seed = 0; seed < 10; seed++) {
        final game = SortGame(
          const SortConfig(colors: 6),
          random: Random(seed),
        );
        for (final (a, b) in game.solve()!) {
          expect(game.move(a, b), isTrue);
        }
        expect(game.isSolved, isTrue);
      }
    });

    test('an exhausted search says so', () {
      final game = SortGame(const SortConfig(colors: 12), random: Random(1));

      expect(game.solve(within: Duration.zero), isNull);
      expect(game.lastSearchExhausted, isTrue);
      expect(game.hint(within: Duration.zero).$1, SortHint.unknown);
    });
  });

  group('dealing', () {
    test('every deal can be solved, at every size and mode', () {
      // The shipped deal had no such check: with one spare tube, 153 of
      // 300 random deals cannot be solved.
      for (final config in const [
        SortConfig(colors: 4),
        SortConfig(colors: 6),
        SortConfig(colors: 6, spareTubes: 1),
        SortConfig(colors: 12),
        SortConfig(colors: 6, mode: MoveMode.single),
      ]) {
        for (var seed = 0; seed < 5; seed++) {
          final game = SortGame(config, random: Random(seed));
          expect(
            game.solve(),
            isNotNull,
            reason: '${config.colors} colours seed $seed',
          );
        }
      }
    });

    test('one spare tube really does reject unsolvable deals', () {
      var rejected = 0;
      for (var seed = 0; seed < 5; seed++) {
        rejected += SortGame(
          const SortConfig(colors: 6, spareTubes: 1),
          random: Random(seed),
        ).dealsRejected;
      }
      expect(rejected, greaterThan(0));
    });

    test('a deal has the right units and no finished tube', () {
      final game = SortGame(const SortConfig(colors: 5), random: Random(3));
      final counts = <int, int>{};
      for (var t = 0; t < game.tubeCount; t++) {
        expect(game.isComplete(t), isFalse);
        for (final c in game.tube(t)) {
          counts[c] = (counts[c] ?? 0) + 1;
        }
      }
      expect(game.tubeCount, 7);
      expect(counts, {0: 4, 1: 4, 2: 4, 3: 4, 4: 4});
      expect(game.tube(5), isEmpty);
      expect(game.tube(6), isEmpty);
    });

    test('the same seed deals the same board', () {
      final a = SortGame(const SortConfig(colors: 5), random: Random(9));
      final b = SortGame(const SortConfig(colors: 5), random: Random(9));
      for (var t = 0; t < a.tubeCount; t++) {
        expect(a.tube(t), b.tube(t));
      }
    });

    test('a fixture must have one tube per colour plus the spares', () {
      expect(() => SortGame.fromTubes(_pour, [[]]), throwsArgumentError);
    });
  });

  group('hints', () {
    test('a hint gives the first move of a solution', () {
      final game = SortGame(const SortConfig(colors: 5), random: Random(4));
      final (kind, move) = game.hint();

      expect(kind, SortHint.move);
      expect(game.amount(move!.$1, move.$2), greaterThan(0));
    });

    test('following hints always finishes the deal', () {
      // Re-solving for every hint let a depth-first answer start
      // differently each time, so hints undid each other forever.
      for (final config in const [
        SortConfig(colors: 4),
        SortConfig(colors: 6),
        SortConfig(colors: 6, spareTubes: 1),
        SortConfig(colors: 8, mode: MoveMode.single),
      ]) {
        for (var seed = 0; seed < 8; seed++) {
          final game = SortGame(config, random: Random(seed));
          final planLength = game.solve()!.length;
          var hints = 0;
          while (!game.isSolved && hints <= planLength) {
            final (kind, move) = game.hint();
            expect(kind, SortHint.move);
            game.move(move!.$1, move.$2);
            hints++;
          }
          expect(
            game.isSolved,
            isTrue,
            reason: '${config.colors} colours seed $seed',
          );
          expect(hints, lessThanOrEqualTo(planLength));
        }
      }
    });

    test('a hint after the player strays plans again from there', () {
      final game = SortGame(const SortConfig(colors: 5), random: Random(6));
      game.hint();
      // A move of the player's own, off the plan.
      final (a, b) = game.usefulMoves.last;
      game.move(a, b);

      final (kind, move) = game.hint();
      if (kind == SortHint.move) {
        expect(game.amount(move!.$1, move.$2), greaterThan(0));
      } else {
        expect(kind, SortHint.deadEnd);
      }
    });

    test('a lost position is recognised as a dead end', () {
      // Every tube full and mixed: nothing can move, nothing can be won.
      final game = SortGame.fromTubes(
        const SortConfig(colors: 3, capacity: 2, spareTubes: 0),
        [
          [0, 1],
          [1, 2],
          [2, 0],
        ],
      );

      expect(game.hint().$1, SortHint.deadEnd);
    });
  });
}
