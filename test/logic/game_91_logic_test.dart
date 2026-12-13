// Logic tests for the 24 Game.
//
// The shipped game read expressions strictly left to right with no
// brackets and dealt any four numbers, solvable or not — about one deal
// in five had no answer. These tests drive the real module.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_91_math_24/logic.dart';

/// Evaluates an expression as printed, with brackets and precedence, and
/// notes whether any step went negative or fractional.
({Fraction value, bool rough}) _eval(String expression) {
  final tokens = RegExp(
    r'\d+|[+−×÷()]',
  ).allMatches(expression).map((m) => m[0]!).toList();
  var pos = 0;
  var rough = false;
  Fraction step(Fraction v) {
    if (!v.isInteger || v.num < 0) rough = true;
    return v;
  }

  late Fraction Function() sum;
  Fraction atom() {
    final t = tokens[pos++];
    if (t == '(') {
      final v = sum();
      expect(tokens[pos++], ')');
      return v;
    }
    return Fraction(int.parse(t));
  }

  Fraction product() {
    var v = atom();
    while (pos < tokens.length && (tokens[pos] == '×' || tokens[pos] == '÷')) {
      final op = tokens[pos++];
      final r = atom();
      v = step(op == '×' ? v * r : v / r);
    }
    return v;
  }

  sum = () {
    var v = product();
    while (pos < tokens.length && (tokens[pos] == '+' || tokens[pos] == '−')) {
      final op = tokens[pos++];
      final r = product();
      v = step(op == '+' ? v + r : v - r);
    }
    return v;
  };
  final v = sum();
  expect(pos, tokens.length);
  return (value: v, rough: rough);
}

List<int> _numbersIn(String expression) =>
    RegExp(r'\d+').allMatches(expression).map((m) => int.parse(m[0]!)).toList()
      ..sort();

Term _n(int x) => Term.number(x);

void main() {
  group('fractions', () {
    test('kept in lowest terms with a positive denominator', () {
      expect(Fraction(6, 4), Fraction(3, 2));
      expect(Fraction(3, -6).toString(), '-1/2');
      expect(Fraction(8, 4).isInteger, isTrue);
      expect(Fraction(0, 5), Fraction(0));
      expect(() => Fraction(1, 0), throwsArgumentError);
    });

    test('add, subtract, multiply and divide exactly', () {
      final a = Fraction(1, 3), b = Fraction(1, 6);

      expect(a + b, Fraction(1, 2));
      expect(a - b, Fraction(1, 6));
      expect(a * b, Fraction(1, 18));
      expect(a / b, Fraction(2));
    });

    test('dividing by zero gives nothing', () {
      expect(Op.div.apply(Fraction(3), Fraction(0)), isNull);
      expect(
        Term.combine(_n(3), Op.div, Term(Fraction(0), '3 − 3', 1)),
        isNull,
      );
    });
  });

  group('expressions', () {
    test('brackets only where needed', () {
      final sum = Term.combine(_n(1), Op.add, _n(2))!;
      final diff = Term.combine(_n(2), Op.sub, _n(3))!;
      final prod = Term.combine(_n(2), Op.mul, _n(3))!;

      expect(Term.combine(sum, Op.mul, _n(3))!.expression, '(1 + 2) × 3');
      expect(Term.combine(_n(3), Op.mul, sum)!.expression, '3 × (1 + 2)');
      expect(Term.combine(_n(1), Op.sub, diff)!.expression, '1 − (2 − 3)');
      expect(Term.combine(diff, Op.add, _n(4))!.expression, '2 − 3 + 4');
      expect(Term.combine(_n(12), Op.div, prod)!.expression, '12 ÷ (2 × 3)');
      expect(Term.combine(prod, Op.div, _n(2))!.expression, '2 × 3 ÷ 2');
      expect(Term.combine(prod, Op.add, prod)!.expression, '2 × 3 + 2 × 3');
    });

    test('every printed expression means what was built', () {
      final r = Random(3);
      for (var t = 0; t < 300; t++) {
        var terms = [for (var k = 0; k < 4; k++) _n(r.nextInt(13) + 1)];
        while (terms.length > 1) {
          final i = r.nextInt(terms.length);
          var j = r.nextInt(terms.length - 1);
          if (j >= i) j++;
          final c = Term.combine(terms[i], Op.values[r.nextInt(4)], terms[j]);
          if (c == null) break;
          terms = [
            for (var k = 0; k < terms.length; k++)
              if (k != i && k != j) terms[k],
            c,
          ];
          expect(_eval(c.expression).value, c.value, reason: c.expression);
          // Brackets left out of a + (b − c) or a × (b ÷ c) read the same
          // value with no rougher step, so a clean build prints clean.
          if (!c.rough) {
            expect(_eval(c.expression).rough, isFalse, reason: c.expression);
          }
        }
      }
    });
  });

  group('solving', () {
    test('finds an answer that makes 24 with the four numbers', () {
      final s = solve([4, 7, 5, 3])!;

      expect(_eval(s).value, Fraction(24));
      expect(_numbersIn(s), [3, 4, 5, 7]);
    });

    test('prefers an answer that stays with whole numbers of zero or more', () {
      final r = Random(4);
      for (var t = 0; t < 100; t++) {
        final n = List.generate(4, (_) => r.nextInt(13) + 1);
        final s = solve(n);
        if (s == null) continue;
        expect(_eval(s).value, Fraction(24), reason: s);
        expect(_numbersIn(s), [...n]..sort());
        if (!needsFraction(n)) {
          final clean = solutions([
            for (final x in n) _n(x),
          ]).any((e) => !_eval(e).rough);
          if (clean) expect(_eval(s).rough, isFalse, reason: s);
        }
      }
    });

    test('some deals have no answer', () {
      expect(solve([1, 1, 1, 1]), isNull);
      expect(solve([13, 13, 13, 13]), isNull);
    });

    test('3, 3, 8, 8 needs a fraction on the way', () {
      final s = solve([3, 3, 8, 8])!;

      expect(needsFraction([3, 3, 8, 8]), isTrue);
      expect(_eval(s).value, Fraction(24));
      expect(rate([3, 3, 8, 8]), Difficulty24.hard);
      expect(needsFraction([4, 7, 5, 3]), isFalse);
    });

    test('many answers rate easy', () {
      expect(rate([2, 3, 4, 6]), Difficulty24.easy);
    });
  });

  group('dealing', () {
    for (final d in Difficulty24.values) {
      test('${d.label} deals can all be made, and rate ${d.label}', () {
        for (var seed = 0; seed < 15; seed++) {
          final n = deal(Random(seed), d);
          expect(n.length, 4);
          expect(n.every((x) => x >= 1 && x <= 13), isTrue);
          expect(solve(n), isNotNull);
          expect(rate(n), d);
        }
      });
    }
  });

  group('playing', () {
    test('pick, operation, pick: the result takes the second place', () {
      final game = Game24([4, 7, 5, 3]);

      expect(game.tapCard(0), isTrue);
      expect(game.tapOp(Op.mul), isTrue);
      expect(game.tapCard(2), isTrue);
      expect(game.cards[0], isNull);
      expect(game.cards[2]!.value, Fraction(20));
      expect(game.cards[2]!.expression, '4 × 5');
      expect(game.left, 3);
      expect(game.picked, isNull);
      expect(game.op, isNull);
    });

    test('an operation needs a picked number, and toggles', () {
      final game = Game24([4, 7, 5, 3]);

      expect(game.tapOp(Op.add), isFalse);
      game.tapCard(1);
      game.tapOp(Op.add);
      expect(game.op, Op.add);
      game.tapOp(Op.add);
      expect(game.op, isNull);
    });

    test('tapping the picked number unpicks it; another moves the pick', () {
      final game = Game24([4, 7, 5, 3])..tapCard(1);

      game.tapCard(3);
      expect(game.picked, 3);
      game.tapCard(3);
      expect(game.picked, isNull);
    });

    test('a used place cannot be picked', () {
      final game = Game24([4, 7, 5, 3])
        ..tapCard(0)
        ..tapOp(Op.mul)
        ..tapCard(2);

      expect(game.tapCard(0), isFalse);
    });

    test('dividing by zero is refused', () {
      final game = Game24([3, 3, 8, 8])
        ..tapCard(0)
        ..tapOp(Op.sub)
        ..tapCard(1);
      game
        ..tapCard(2)
        ..tapOp(Op.div);

      expect(game.tapCard(1), isFalse);
      expect(game.left, 3);
    });

    test('fractions on the way: 5 × (5 − 1 ÷ 5)', () {
      final game = Game24([1, 5, 5, 5])
        ..tapCard(0)
        ..tapOp(Op.div)
        ..tapCard(1);
      expect(game.cards[1]!.value, Fraction(1, 5));
      game
        ..tapCard(2)
        ..tapOp(Op.sub)
        ..tapCard(1);
      game
        ..tapCard(3)
        ..tapOp(Op.mul)
        ..tapCard(1);

      expect(game.isSolved, isTrue);
      expect(game.cards[1]!.expression, '5 × (5 − 1 ÷ 5)');
    });

    test('one number left that is not 24 is not solved', () {
      final game = Game24([1, 1, 1, 2]);
      for (final i in [1, 2, 3]) {
        game
          ..tapCard(i - 1)
          ..tapOp(Op.add)
          ..tapCard(i);
      }

      expect(game.left, 1);
      expect(game.isSolved, isFalse);
    });

    test('canFinish turns false after a step that loses', () {
      final game = Game24([3, 3, 8, 8]);
      expect(game.canFinish, isTrue);
      game
        ..tapCard(0)
        ..tapOp(Op.sub)
        ..tapCard(1); // 3 − 3 = 0, leaving 0, 8, 8.

      expect(game.canFinish, isFalse);
    });

    test('undo restores the two numbers; reset restores all', () {
      final game = Game24([4, 7, 5, 3])
        ..tapCard(0)
        ..tapOp(Op.mul)
        ..tapCard(2);

      expect(game.undo(), isTrue);
      expect(game.cards.map((t) => t!.value.num), [4, 7, 5, 3]);
      expect(game.undo(), isFalse);
      game
        ..tapCard(0)
        ..tapOp(Op.add)
        ..tapCard(1);
      game.reset();
      expect(game.left, 4);
      expect(game.canUndo, isFalse);
    });
  });

  group('hints', () {
    test('hints alone make 24 on every dealt difficulty', () {
      for (final d in Difficulty24.values) {
        for (var seed = 0; seed < 10; seed++) {
          final game = Game24(deal(Random(seed), d));
          for (var k = 0; k < 3; k++) {
            expect(game.hint(), isNotNull);
          }
          expect(game.isSolved, isTrue, reason: '${game.numbers}');
          expect(game.hint(), isNull);
        }
      }
    });

    test('a hint continues from where the player is', () {
      final game = Game24([4, 7, 5, 3])
        ..tapCard(0)
        ..tapOp(Op.mul)
        ..tapCard(2); // 20, with 7 and 3 left.

      game.hint();
      game.hint();
      expect(game.isSolved, isTrue);
      expect(
        _eval(game.cards.whereType<Term>().single.expression).value,
        Fraction(24),
      );
    });

    test('hints keep to whole numbers of zero or more when they can', () {
      final game = Game24([4, 7, 5, 3]);
      while (game.hint() != null) {
        for (final t in game.cards.whereType<Term>()) {
          expect(t.rough, isFalse, reason: t.expression);
        }
      }
    });

    test('no hint once 24 cannot be made', () {
      final game = Game24([3, 3, 8, 8])
        ..tapCard(0)
        ..tapOp(Op.sub)
        ..tapCard(1);

      expect(game.hint(), isNull);
    });
  });
}
