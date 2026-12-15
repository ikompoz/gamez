// Logic tests for Map Coloring.
//
// The shipped game drew dots joined by lines rather than a map, cycled
// three fixed graphs and had no givens, so any of 120 to 960 colourings
// won. These tests drive the real module.
import 'dart:collection';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_88_map_coloring/logic.dart';

// Four countries; 1 and 2 do not border, every other pair does.
//   0 0 1 1
//   2 3 3 1
//   2 2 3 1
const _owner = [
  [0, 0, 1, 1],
  [2, 3, 3, 1],
  [2, 2, 3, 1],
];

MapPuzzle _puzzle({Map<int, int> givens = const {1: 1, 2: 2, 3: 3}}) =>
    MapPuzzle(owner: _owner, solution: const [0, 1, 2, 3], givens: givens);

bool _connected(MapPuzzle p, int region) {
  final cells = p.squares[region].toSet();
  final seen = {cells.first};
  final queue = Queue.of([cells.first]);
  while (queue.isNotEmpty) {
    final (r, c) = queue.removeFirst();
    for (final n in [(r - 1, c), (r + 1, c), (r, c - 1), (r, c + 1)]) {
      if (cells.contains(n) && seen.add(n)) queue.add(n);
    }
  }
  return seen.length == cells.length;
}

void main() {
  group('borders', () {
    test('countries border through a shared side', () {
      final n = neighboursOf(_owner, 4);

      expect(n[0], {1, 2, 3});
      expect(n[1], {0, 3});
      expect(n[2], {0, 3});
      expect(n[3], {0, 1, 2});
    });

    test('meeting at a corner is not a border', () {
      final n = neighboursOf(const [
        [0, 1],
        [3, 2],
      ], 4);

      expect(n[0], {1, 3});
      expect(n[1], {0, 2});
    });
  });

  group('solving', () {
    test('counts every colouring of an open map', () {
      // 0 and 3: 4×3; then 1 and 2 two ways each.
      expect(countColourings(neighboursOf(_owner, 4), {}, limit: 1000), 48);
    });

    test('stops counting at the limit', () {
      expect(countColourings(neighboursOf(_owner, 4), {}), 2);
    });

    test('givens that clash allow no colouring', () {
      expect(countColourings(neighboursOf(_owner, 4), {0: 1, 1: 1}), 0);
    });

    test('three neighbours in three colours force the fourth', () {
      final n = neighboursOf(_owner, 4);

      expect(forcedColours(n, [-1, 1, 2, 3]), {0: 0});
      expect(forcedColours(n, [-1, 1, -1, 3]), isEmpty);
      expect(solvesByLogic(n, {1: 1, 2: 2, 3: 3}), isTrue);
      expect(countColourings(n, {1: 1, 2: 2, 3: 3}), 1);
    });

    test('two givens leave the map open', () {
      final n = neighboursOf(_owner, 4);

      expect(solvesByLogic(n, {1: 1, 3: 3}), isFalse);
      expect(countColourings(n, {1: 1, 3: 3}), 2);
    });

    test('colourMap finds a proper colouring', () {
      final owner = carveMap(10, 10, 20, Random(4));
      final n = neighboursOf(owner, 20);
      final colour = colourMap(n, Random(4))!;

      for (var i = 0; i < 20; i++) {
        expect(colour[i], inInclusiveRange(0, kColours - 1));
        expect(n[i].any((j) => colour[j] == colour[i]), isFalse);
      }
    });
  });

  group('carving', () {
    test('every square belongs to one of the countries', () {
      final owner = carveMap(12, 10, 20, Random(1));

      expect(owner.length, 12);
      expect(owner.every((row) => row.length == 10), isTrue);
      expect(
        {for (final row in owner) ...row},
        {for (var i = 0; i < 20; i++) i},
      );
    });

    test('every country is in one piece', () {
      for (var seed = 0; seed < 10; seed++) {
        final p = makeMap(MapDifficulty.medium, seed);
        for (var i = 0; i < p.count; i++) {
          expect(_connected(p, i), isTrue, reason: 'seed $seed country $i');
        }
      }
    });

    test('the same seed carves the same map', () {
      final a = makeMap(MapDifficulty.hard, 7);
      final b = makeMap(MapDifficulty.hard, 7);

      expect(a.owner, b.owner);
      expect(a.givens, b.givens);
    });
  });

  group('dealing', () {
    for (final d in MapDifficulty.values) {
      test('${d.name}: one answer, ${d.regions} countries', () {
        for (var seed = 0; seed < 15; seed++) {
          final p = makeMap(d, seed);
          expect(p.count, d.regions);
          expect(p.rows, d.rows);
          expect(p.cols, d.cols);
          expect(countColourings(p.neighbours, p.givens), 1, reason: '$seed');
          for (final e in p.givens.entries) {
            expect(p.solution[e.key], e.value);
          }
          for (var i = 0; i < p.count; i++) {
            expect(
              p.neighbours[i].any((j) => p.solution[j] == p.solution[i]),
              isFalse,
            );
          }
          expect(
            p.givens.length,
            lessThanOrEqualTo(p.count ~/ 2 + d.extraGivens),
          );
          if (d.byLogic) {
            expect(solvesByLogic(p.neighbours, p.givens), isTrue);
          }
        }
      });
    }

    test('no country is too small or too hemmed in to work out', () {
      for (final d in MapDifficulty.values) {
        for (var seed = 0; seed < 15; seed++) {
          final p = makeMap(d, seed);
          for (var i = 0; i < p.count; i++) {
            expect(p.squares[i].length, greaterThanOrEqualTo(3));
            expect(p.neighbours[i].length, greaterThanOrEqualTo(3));
          }
        }
      }
    });

    test('medium maps give nothing away beyond what is needed', () {
      for (var seed = 0; seed < 10; seed++) {
        final p = makeMap(MapDifficulty.medium, seed);
        for (final i in p.givens.keys) {
          final fewer = Map.of(p.givens)..remove(i);
          expect(solvesByLogic(p.neighbours, fewer), isFalse);
        }
      }
    });

    test('easy maps keep a spare given', () {
      for (var seed = 0; seed < 10; seed++) {
        final p = makeMap(MapDifficulty.easy, seed);
        expect(
          p.givens.keys.any(
            (i) => solvesByLogic(p.neighbours, Map.of(p.givens)..remove(i)),
          ),
          isTrue,
        );
      }
    });

    test('hard maps need more than the plain rule now and then', () {
      var beyond = 0;
      for (var seed = 0; seed < 20; seed++) {
        final p = makeMap(MapDifficulty.hard, seed);
        if (!solvesByLogic(p.neighbours, p.givens)) beyond++;
      }
      expect(beyond, greaterThan(0));
    });

    test('each mark sits inside its own country', () {
      final p = makeMap(MapDifficulty.hard, 3);
      for (var i = 0; i < p.count; i++) {
        final (r, c) = p.anchors[i];
        expect(p.owner[r][c], i);
      }
    });

    test('a mark goes on a square surrounded by its own country', () {
      final p = MapPuzzle(
        owner: const [
          [0, 0, 0, 1],
          [0, 0, 0, 1],
          [0, 0, 0, 1],
        ],
        solution: const [0, 1],
        givens: const {},
      );

      expect(p.anchors[0], (1, 1));
    });
  });

  group('playing', () {
    test('givens start coloured and cannot change', () {
      final game = MapColoringGame(_puzzle());

      expect(game.colourOf(1), 1);
      expect(game.isGiven(1), isTrue);
      expect(game.paint(1, 0), isFalse);
      expect(game.colourOf(1), 1);
      expect(game.emptyCount, 1);
    });

    test('painting colours a country; the same colour again clears it', () {
      final game = MapColoringGame(_puzzle(givens: const {}));

      expect(game.paint(0, 2), isTrue);
      expect(game.colourOf(0), 2);
      expect(game.paint(0, 2), isTrue);
      expect(game.colourOf(0), -1);
      expect(game.moves, 2);
    });

    test('the eraser clears, and erasing nothing is no move', () {
      final game = MapColoringGame(_puzzle(givens: const {}));

      expect(game.paint(0, -1), isFalse);
      game.paint(0, 1);
      expect(game.paint(0, -1), isTrue);
      expect(game.colourOf(0), -1);
      expect(game.moves, 2);
    });

    test('neighbours of one colour clash; others do not', () {
      final game = MapColoringGame(_puzzle(givens: const {}))
        ..paint(1, 0)
        ..paint(2, 0)
        ..paint(3, 0);

      // 1 and 2 do not border; 3 borders both.
      expect(game.clashes, {1, 2, 3});
      expect(game.clashBetween(1, 3), isTrue);
      expect(game.clashBetween(1, 2), isFalse);
      game.paint(3, 1);
      expect(game.clashes, isEmpty);
    });

    test('a full map with a clash is not solved', () {
      final game = MapColoringGame(_puzzle(givens: const {}))
        ..paint(0, 0)
        ..paint(1, 1)
        ..paint(2, 2)
        ..paint(3, 0);

      expect(game.emptyCount, 0);
      expect(game.isSolved, isFalse);
    });

    test('any proper colouring wins, not just the stored one', () {
      final game = MapColoringGame(_puzzle(givens: const {}))
        ..paint(0, 3)
        ..paint(1, 0)
        ..paint(2, 0)
        ..paint(3, 1);

      expect(game.isSolved, isTrue);
      expect(game.paint(0, 2), isFalse, reason: 'a solved map is locked');
    });

    test('the forced country finishes the map', () {
      final game = MapColoringGame(_puzzle());

      expect(game.isSolved, isFalse);
      game.paint(0, 0);
      expect(game.isSolved, isTrue);
    });

    test('restart clears the player\'s colours and keeps the givens', () {
      final game = MapColoringGame(_puzzle(givens: const {1: 1}))
        ..paint(0, 0)
        ..paint(2, 2);

      game.restart();
      expect(game.colourOf(0), -1);
      expect(game.colourOf(2), -1);
      expect(game.colourOf(1), 1);
      expect(game.moves, 0);
    });
  });

  group('hints', () {
    test('a wrong colour is put right first', () {
      final game = MapColoringGame(
        _puzzle(givens: const {1: 1, 3: 3}),
        random: Random(1),
      )..paint(2, 1);

      expect(game.hint(), 2);
      expect(game.colourOf(2), 2);
    });

    test('otherwise a country the plain rule settles', () {
      final game = MapColoringGame(
        _puzzle(givens: const {1: 1, 3: 3}),
        random: Random(1),
      )..paint(2, 2);

      expect(game.hint(), 0);
      expect(game.colourOf(0), 0);
      expect(game.isSolved, isTrue);
    });

    test('a guess when nothing is settled', () {
      final game = MapColoringGame(
        _puzzle(givens: const {3: 3}),
        random: Random(2),
      );

      final h = game.hint()!;
      expect(game.colourOf(h), game.puzzle.solution[h]);
    });

    test('no hint once solved', () {
      final game = MapColoringGame(_puzzle())..paint(0, 0);

      expect(game.hint(), isNull);
    });

    test('hints alone solve a dealt map', () {
      for (final d in MapDifficulty.values) {
        final game = MapColoringGame(makeMap(d, 11), random: Random(11));
        var guard = 0;
        while (game.hint() != null) {
          expect(++guard, lessThanOrEqualTo(d.regions));
        }
        expect(game.isSolved, isTrue);
      }
    });
  });
}
