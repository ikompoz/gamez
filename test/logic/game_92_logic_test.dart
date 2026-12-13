// Logic tests for Target Numbers.
//
// The shipped game read expressions left to right with no brackets, let
// division leave fractions, and kept the smallest miss ever as its best.
// These tests drive the real module.

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_92_countdown_numbers/logic.dart';

/// Evaluates an expression as printed, with brackets and precedence.
double _eval(String expression) {
  final tokens = RegExp(
    r'\d+|[+−×÷()]',
  ).allMatches(expression).map((m) => m[0]!).toList();
  var pos = 0;
  late double Function() sum;
  double atom() {
    final t = tokens[pos++];
    if (t == '(') {
      final v = sum();
      pos++;
      return v;
    }
    return double.parse(t);
  }

  double product() {
    var v = atom();
    while (pos < tokens.length && (tokens[pos] == '×' || tokens[pos] == '÷')) {
      final op = tokens[pos++];
      final r = atom();
      v = op == '×' ? v * r : v / r;
    }
    return v;
  }

  sum = () {
    var v = product();
    while (pos < tokens.length && (tokens[pos] == '+' || tokens[pos] == '−')) {
      final op = tokens[pos++];
      final r = product();
      v = op == '+' ? v + r : v - r;
    }
    return v;
  };
  return sum();
}

/// Whether [used] draws on [pool] no more often than it holds each number.
bool _within(List<int> used, List<int> pool) {
  final left = [...pool];
  for (final n in used) {
    if (!left.remove(n)) return false;
  }
  return true;
}

List<int> _numbersIn(String e) =>
    RegExp(r'\d+').allMatches(e).map((m) => int.parse(m[0]!)).toList();

Round _round(List<int> numbers, int target) => Round(numbers, target, '');

void main() {
  group('steps', () {
    test('results must be whole numbers above zero', () {
      expect(IntOp.sub.apply(9, 4), 5);
      expect(IntOp.sub.apply(4, 4), isNull);
      expect(IntOp.sub.apply(3, 5), isNull);
      expect(IntOp.div.apply(12, 4), 3);
      expect(IntOp.div.apply(7, 2), isNull);
      expect(IntOp.div.apply(7, 0), isNull);
      expect(IntOp.mul.apply(25, 4), 100);
    });

    test('brackets only where needed', () {
      final sum = Tile.combine(Tile.number(3), IntOp.add, Tile.number(4))!;
      final prod = Tile.combine(Tile.number(3), IntOp.mul, Tile.number(4))!;

      expect(
        Tile.combine(sum, IntOp.mul, Tile.number(25))!.expression,
        '(3 + 4) × 25',
      );
      expect(
        Tile.combine(Tile.number(50), IntOp.sub, sum)!.expression,
        '50 − (3 + 4)',
      );
      expect(
        Tile.combine(prod, IntOp.add, Tile.number(1))!.expression,
        '3 × 4 + 1',
      );
      expect(
        Tile.combine(Tile.number(96), IntOp.div, prod)!.expression,
        '96 ÷ (3 × 4)',
      );
    });
  });

  group('reachable', () {
    test('lists what small numbers can make', () {
      expect(reachable([1, 2], lo: 1, hi: 10).keys.toSet(), {1, 2, 3});
      final way = reachable([25, 4, 1])[101]!;
      expect(_eval(way), 101);
      expect(_numbersIn(way)..sort(), [1, 4, 25]);
    });

    test('every way listed makes its number from the six', () {
      final numbers = [75, 25, 3, 6, 8, 2];
      final made = reachable(numbers);
      expect(made.length, greaterThan(500));
      for (final e in made.entries) {
        expect(_eval(e.value), e.key.toDouble(), reason: e.value);
        expect(_within(_numbersIn(e.value), numbers), isTrue, reason: e.value);
      }
    });
  });

  group('scoring', () {
    test('exact 10, within 5 scores 7, within 10 scores 5', () {
      expect(pointsFor(0), 10);
      expect(pointsFor(1), 7);
      expect(pointsFor(5), 7);
      expect(pointsFor(6), 5);
      expect(pointsFor(10), 5);
      expect(pointsFor(11), 0);
    });

    test('a game is five rounds', () {
      final match = TargetMatch();
      for (final p in [10, 7, 0, 5, 10]) {
        expect(match.isOver, isFalse);
        match.record(p);
      }

      expect(match.isOver, isTrue);
      expect(match.total, 32);
      match.record(10);
      expect(match.played, 5);
    });
  });

  group('dealing', () {
    test('one to three large numbers, the rest small', () {
      for (var seed = 0; seed < 15; seed++) {
        final r = dealRound(seed);
        expect(r.numbers.length, 6);
        final large = r.numbers.where(kLarge.contains).toList();
        expect(large.length, inInclusiveRange(1, 3));
        expect(large.toSet().length, large.length);
        final small = r.numbers.where((n) => !kLarge.contains(n));
        for (final n in small) {
          expect(n, inInclusiveRange(1, 10));
          expect(small.where((m) => m == n).length, lessThanOrEqualTo(2));
        }
      }
    });

    test('the target can always be made exactly', () {
      for (var seed = 0; seed < 15; seed++) {
        final r = dealRound(seed);
        expect(r.target, inInclusiveRange(101, 999));
        expect(_eval(r.answer), r.target.toDouble(), reason: r.answer);
        expect(_within(_numbersIn(r.answer), r.numbers), isTrue);
      }
    });

    test('the same seed deals the same round; others differ', () {
      expect(dealRound(4).numbers, dealRound(4).numbers);
      expect(dealRound(4).target, dealRound(4).target);
      final targets = {for (var s = 0; s < 10; s++) dealRound(s).target};
      expect(targets.length, greaterThan(5));
    });
  });

  group('playing', () {
    test('pick, operation, pick: the result takes the second place', () {
      final game = TargetGame(_round([25, 4, 1, 2, 3, 5], 101));

      game
        ..tapTile(0)
        ..tapOp(IntOp.mul);
      expect(game.tapTile(1), isTrue);
      expect(game.tiles[0], isNull);
      expect(game.tiles[1]!.value, 100);
      expect(game.closest.value, 100);
      expect(game.off, 1);
      expect(game.points, 7);
    });

    test('steps below one or with a remainder are refused', () {
      final game = TargetGame(_round([3, 5, 7, 2, 1, 4], 101));

      game
        ..tapTile(0)
        ..tapOp(IntOp.sub);
      expect(game.tapTile(1), isFalse, reason: '3 − 5');
      game.tapOp(IntOp.div);
      expect(game.tapTile(3), isFalse, reason: '3 ÷ 2');
      expect(game.tiles.whereType<Tile>().length, 6);
    });

    test('hitting the target ends the round with 10', () {
      final game = TargetGame(_round([25, 4, 1, 2, 3, 5], 101));
      game
        ..tapTile(0)
        ..tapOp(IntOp.mul)
        ..tapTile(1);
      game
        ..tapTile(1)
        ..tapOp(IntOp.add)
        ..tapTile(2);

      expect(game.isExact, isTrue);
      expect(game.finished, isTrue);
      expect(game.points, 10);
      expect(game.tapTile(3), isFalse);
      expect(game.undo(), isFalse);
    });

    test('done scores the closest number on the table', () {
      final game = TargetGame(_round([100, 2, 1, 3, 4, 6], 120));

      expect(game.closest.value, 100);
      expect(game.finish(), 0, reason: '20 away');
      final near = TargetGame(_round([100, 25, 1, 3, 4, 6], 120));
      near
        ..tapTile(0)
        ..tapOp(IntOp.add)
        ..tapTile(1); // 125, 5 away
      expect(near.finish(), 7);
    });

    test('undo and reset', () {
      final game = TargetGame(_round([25, 4, 1, 2, 3, 5], 999));
      game
        ..tapTile(0)
        ..tapOp(IntOp.mul)
        ..tapTile(1);

      expect(game.undo(), isTrue);
      expect(game.tiles.map((t) => t!.value), [25, 4, 1, 2, 3, 5]);
      game
        ..tapTile(2)
        ..tapOp(IntOp.add)
        ..tapTile(3);
      game.reset();
      expect(game.canUndo, isFalse);
      expect(game.tiles.whereType<Tile>().length, 6);
    });

    test('playing the dealt answer hits the target', () {
      // Replays each round's answer through the game, step by step.
      for (var seed = 0; seed < 8; seed++) {
        final r = dealRound(seed);
        final game = TargetGame(r);
        expect(
          _solveBySteps(game),
          isTrue,
          reason: '${r.numbers} → ${r.target}',
        );
        expect(game.isExact, isTrue);
      }
    });
  });
}

/// Searches combinations on [game] until it hits the target.
bool _solveBySteps(TargetGame game) {
  if (game.isExact) return true;
  final live = [
    for (var i = 0; i < game.tiles.length; i++)
      if (game.tiles[i] != null) i,
  ];
  if (live.length < 2) return false;
  for (final a in live) {
    for (final b in live) {
      if (a == b) continue;
      for (final op in IntOp.values) {
        game
          ..tapTile(a)
          ..tapOp(op);
        if (!game.tapTile(b)) {
          game.tapTile(a);
          continue;
        }
        if (_solveBySteps(game)) return true;
        game.undo();
      }
    }
  }
  return false;
}
