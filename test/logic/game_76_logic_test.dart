// Logic tests for the sliding-vehicle engine behind Rush Hour (76),
// shared with Unblock Me (77) and Parking Jam (78).
//
// The shipped Rush Hour had two puzzles, and the first began with two
// cars on the same square — the blue car at (0,1)–(1,1) and the orange at
// (1,0)–(1,1). The brief asks for twenty. These tests drive the real
// engine and check every level's stated par against a breadth-first
// solver.
import 'dart:collection';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_76_rush_hour/logic.dart';

TrafficGame _escape(List<String> rows) =>
    TrafficGame(TrafficPuzzle.parse(rows, TrafficGoal.escape));

TrafficGame _clear(List<String> rows) =>
    TrafficGame(TrafficPuzzle.parse(rows, TrafficGoal.clearAll));

/// Shortest clear-all solution by plain breadth-first search: every exit
/// is an ordinary move, with no shortcut. Only for small lots.
int? _plainClearAll(TrafficGame game) {
  final start = game.offsets;
  final seen = {start.join(',')};
  final queue = Queue<(List<int?>, int)>()..add((start, 0));
  while (queue.isNotEmpty) {
    final (offsets, depth) = queue.removeFirst();
    final here = TrafficGame.at(game.puzzle, offsets);
    if (here.isSolved) return depth;
    for (var i = 0; i < here.vehicleCount; i++) {
      final nexts = [
        for (final o in here.reachable(i)) List<int?>.of(offsets)..[i] = o,
        if (here.canLeave(i)) List<int?>.of(offsets)..[i] = null,
      ];
      for (final next in nexts) {
        if (seen.add(next.join(','))) queue.add((next, depth + 1));
      }
    }
  }
  return null;
}

void main() {
  group('reading a puzzle', () {
    test('letters become vehicles lying the way they are drawn', () {
      final game = _escape(const ['..B', 'AAB', '...']);

      expect(game.vehicleCount, 2);
      expect(game.vehicle(0)!.horizontal, isTrue);
      expect(game.vehicle(1)!.horizontal, isFalse);
      expect(game.vehicle(1)!.length, 2);
    });

    test('a bent, broken or one-square vehicle is refused', () {
      expect(() => _escape(const ['AA.', 'BA.', 'B..']), throwsArgumentError);
      expect(() => _escape(const ['A.A', 'B..', 'B..']), throwsArgumentError);
      expect(() => _escape(const ['AA.', '.B.', '...']), throwsArgumentError);
      expect(() => _escape(const ['AA', '...']), throwsArgumentError);
    });

    test('an escape puzzle needs a flat target A', () {
      expect(() => _escape(const ['A..', 'A..', '...']), throwsArgumentError);
    });

    test('a clear-all puzzle needs a front on every car, at an end', () {
      expect(() => _clear(const ['AA.', '...', '...']), throwsArgumentError);
      expect(() => _clear(const ['AaA', '...', '...']), throwsArgumentError);
      expect(_clear(const ['Aa.', '...', '...']).vehicle(0)!.facing, 1);
      expect(_clear(const ['aA.', '...', '...']).vehicle(0)!.facing, -1);
    });
  });

  group('sliding', () {
    final rows = const [
      '......',
      '..B...',
      'AAB...',
      '......',
      '......',
      '......',
    ];

    test('a vehicle slides only along its lane, as far as is clear', () {
      final game = _escape(rows);

      expect(game.reachable(0), isEmpty, reason: 'A is boxed in by B');
      expect(game.reachable(1).toSet(), {0, 2, 3, 4});
    });

    test('a slide is one move however far it goes', () {
      final game = _escape(rows);

      expect(game.slide(1, 4), isTrue);
      expect(game.moves, 1);
      expect(game.vehicleAt(4, 2), 1);
      expect(game.slide(0, 4), isTrue);
      expect(game.isSolved, isTrue);
    });

    test('a blocked or unchanged slide is refused', () {
      final game = _escape(rows);

      expect(game.slide(0, 2), isFalse);
      expect(game.slide(1, 1), isFalse, reason: 'already there');
      expect(game.moves, 0);
    });

    test('a tapped square in the lane picks the nearest position', () {
      final game = _escape(rows);

      expect(game.offsetToCover(1, 5, 2), 4);
      expect(game.offsetToCover(1, 0, 2), 0);
      expect(game.offsetToCover(1, 1, 2), 1, reason: 'already covering it');
      expect(game.offsetToCover(1, 3, 3), isNull, reason: 'not its lane');
    });

    test('undo and reset put things back', () {
      final game = _escape(rows);
      game.slide(1, 4);
      game.slide(0, 4);

      expect(game.undo(), isTrue);
      expect(game.vehicle(0)!.col, 0);
      game.reset();
      expect(game.vehicle(1)!.row, 1);
      expect(game.canUndo, isFalse);
    });
  });

  group('clearing a lot', () {
    test('a car drives out only the way it faces', () {
      // B faces right with C in its way; behind it the lane is clear to
      // the edge, but it may not leave backwards.
      final game = _clear(const [
        '.Bb.C.',
        '....c.',
        '......',
        '......',
        '......',
        '......',
      ]);

      expect(game.canLeave(0), isFalse);
      expect(game.reachable(0), contains(0), reason: 'it may still back up');
      expect(game.slide(0, 0), isTrue);
      expect(game.canLeave(0), isFalse, reason: 'backing up is not leaving');

      expect(game.leave(1), isTrue, reason: 'C faces down, clear below');
      expect(game.canLeave(0), isTrue);
    });

    test('a car facing into the lot drives straight through and out', () {
      final game = _clear(const [
        'Bb....',
        '......',
        '......',
        '......',
        '......',
        '....aA',
      ]);

      expect(game.canLeave(0), isTrue, reason: 'A faces left, lane clear');
      expect(game.canLeave(1), isTrue, reason: 'B faces right, lane clear');
    });

    test('the lot is clear when every car has gone', () {
      final game = _clear(const ['Aa.', '...', '...']);

      expect(game.leave(0), isTrue);
      expect(game.isSolved, isTrue);
      expect(game.isGone(0), isTrue);
      expect(game.vehicleAt(0, 0), isNull);
    });
  });

  group('the solver', () {
    test('finds a shortest escape', () {
      final game = _escape(const [
        '......',
        '..B...',
        'AAB...',
        '..B...',
        '......',
        '......',
      ]);
      final plan = game.solve()!;

      expect(plan.length, 2);
      for (final m in plan) {
        expect(game.apply(m), isTrue);
      }
      expect(game.isSolved, isTrue);
    });

    test('says when there is no escape', () {
      final game = _escape(const [
        '......',
        '......',
        'AACC..',
        '......',
        '......',
        '......',
      ]);

      expect(game.solve(), isNull);
      expect(game.hint(), isNull);
    });

    test('making every exit at once never costs a move', () {
      // The clear-all solver drives out whatever can leave straight away.
      // Plain breadth-first search, with every exit an ordinary move, must
      // agree on the shortest length. These lots each need at least one
      // back-up — where every car can simply drain out, both searches
      // agree trivially and the test would prove nothing. They were found
      // by search and fixed here, as searching for them took minutes.
      const lots = <(int, List<String>)>[
        (8, ['..Ff.', 'DdB..', 'Eeb..', '.agGC', '.A..c']),
        (10, ['..Aa.', 'eEHD.', 'Gghdf', '.cbBF', '.C...']),
        (8, ['C..aA', 'c....', '.gGBb', 'EeFd.', '..fD.']),
        (7, ['.f...', 'EF.aA', 'e.b..', '..Bc.', 'Dd.C.']),
        (8, ['D..eE', 'd.BaA', '..b..', 'GCcf.', 'g..F.']),
        (8, ['.....', 'G..bB', 'g..eC', 'DdAEc', '..afF']),
        (8, ['.gG..', '.DdbA', '.e.Ba', 'CE.fF', 'c....']),
        (8, ['FDdE.', 'f..e.', 'Aa...', 'Bbc..', '..CgG']),
        (10, ['gFf..', 'G.BaA', 'Ddb..', 'cEeh.', 'C..H.']),
        (8, ['..BfF', '..ba.', '.eEA.', 'cC..g', '.Dd.G']),
        (8, ['Db...', 'dB.cC', '..eE.', '...aF', 'Gg.Af']),
        (9, ['FfGBb', '.cg.H', '.CeEh', 'aA...', '..Dd.']),
        (9, ['.GeED', '.gc.d', '..Cf.', 'AabF.', 'hHB..']),
        (9, ['hgG.D', 'HAa.d', 'CE...', 'cebfF', '..B..']),
        (8, ['.....', 'aA.EG', 'FfCeg', 'd.c..', 'D..bB']),
      ];
      for (final (shortest, rows) in lots) {
        final game = _clear(rows);
        expect(shortest, greaterThan(game.vehicleCount));
        expect(_plainClearAll(game), shortest, reason: rows.join('/'));
        expect(game.solve()!.length, shortest, reason: rows.join('/'));
      }
    });
  });

  group('the levels', () {
    test('there are twenty, each needing exactly its par', () {
      // The shipped game had two, one of them illegal from the start.
      expect(kRushHourLevels.length, 20);
      for (final (par, rows) in kRushHourLevels) {
        final game = _escape(rows);
        expect(game.solve()!.length, par, reason: rows.join('/'));
      }
    });

    test('they grow harder and are all different', () {
      final pars = kRushHourLevels.map((l) => l.$1).toList();
      for (var i = 1; i < pars.length; i++) {
        expect(pars[i], greaterThan(pars[i - 1]));
      }
      expect(kRushHourLevels.map((l) => l.$2.join()).toSet().length, 20);
    });

    test('no level starts solved or has a flat car in the exit row', () {
      for (final (_, rows) in kRushHourLevels) {
        final game = _escape(rows);
        expect(game.isSolved, isFalse);
        final target = game.vehicle(0)!;
        for (var i = 1; i < game.vehicleCount; i++) {
          final v = game.vehicle(i)!;
          expect(
            v.horizontal && v.row == target.row,
            isFalse,
            reason: 'a flat car in the exit row would block it for good',
          );
        }
      }
    });

    test('following hints solves a level in its par', () {
      final (par, rows) = kRushHourLevels[5];
      final game = _escape(rows);
      while (!game.isSolved) {
        game.apply(game.hint()!);
      }
      expect(game.moves, par);
    });
  });
}
