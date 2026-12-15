// Logic tests for Odd One Out.
//
// The shipped game showed four items, had no shapes, and some of its
// rounds had two defensible answers. These tests drive the real module:
// the one-answer check, dealing by tier and kind, and the 100-round run.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_94_odd_one_out/logic.dart';

/// Whether the four other items meet the round's rule.
bool _meetsAll(OddRound r) => [
  for (var i = 0; i < 5; i++)
    if (i != r.odd) r.rule.test(r.items[i]),
].every((m) => m);

Set<int> _outsidersOf(OddRound r) => switch (r.kind) {
  OddKind.shape => outsiders(r.items.cast<ShapeItem>(), shapeRules),
  OddKind.number => outsiders(r.items.cast<int>(), numberRules),
  OddKind.word => outsiders(r.items.cast<String>(), wordRules),
};

void main() {
  group('standing out', () {
    test('the one failing a rule the rest meet', () {
      // 9 is the only odd number, the only multiple of 9, ...
      expect(outsiders([4, 8, 16, 32, 9], numberRules), {4});
    });

    test('a second rule can make a second answer', () {
      // 9 is the only odd one, but 2 is the only prime.
      expect(outsiders([2, 4, 6, 8, 9], numberRules), {0, 4});
    });

    test('a word in two groups can make a second answer', () {
      // Four fruits and a planet — but Lime is also the only colour.
      final items = ['Apple', 'Banana', 'Lime', 'Kiwi', 'Mars'];

      expect(outsiders(items, wordRules), {2, 4});
    });

    test('two words of a second group do not', () {
      // Peach and Orange are both colours, so neither stands alone.
      final items = ['Grape', 'Peach', 'Orange', 'Oak', 'Melon'];

      expect(outsiders(items, wordRules), {3});
    });

    test('shapes: any feature can single one out', () {
      const red = ShapeItem(2, 3, filled: true, large: true);
      const blue = ShapeItem(2, 0, filled: true, large: true);
      const circle = ShapeItem(0, 3, filled: true, large: true);

      expect(outsiders([red, red, blue, red, red], shapeRules), {2});
      expect(outsiders([red, circle, blue, red, red], shapeRules), {1, 2});
    });
  });

  group('rounds', () {
    test('every dealt round has exactly one answer, its odd item', () {
      for (var seed = 0; seed < 4; seed++) {
        final r = Random(seed);
        for (var round = 1; round <= 100; round++) {
          final x = makeRound(r, round);
          expect(x.items.length, 5);
          expect(_outsidersOf(x), {x.odd}, reason: '${x.items}');
          // The rule named is the one the four meet and the odd one fails.
          expect(_meetsAll(x), isTrue, reason: '${x.items}');
          expect(x.rule.test(x.items[x.odd]), isFalse, reason: '${x.items}');
        }
      }
    });

    test('kinds take turns: shape, number, word', () {
      final r = Random(1);
      expect(makeRound(r, 1).kind, OddKind.shape);
      expect(makeRound(r, 2).kind, OddKind.number);
      expect(makeRound(r, 3).kind, OddKind.word);
      expect(makeRound(r, 4).kind, OddKind.shape);
    });

    test('tiers rise through the run', () {
      expect(tierFor(1), OddTier.easy);
      expect(tierFor(10), OddTier.easy);
      expect(tierFor(11), OddTier.medium);
      expect(tierFor(25), OddTier.medium);
      expect(tierFor(26), OddTier.hard);
      expect(tierFor(100), OddTier.hard);
    });

    test('easy shape rounds differ in one feature only', () {
      final r = Random(2);
      for (var t = 0; t < 30; t++) {
        final x = makeRound(r, 1);
        final four = [
          for (var i = 0; i < 5; i++)
            if (i != x.odd) x.items[i],
        ];
        expect(four.toSet().length, 1, reason: '${x.items}');
      }
    });

    test('hard rounds draw on the subtler number rules', () {
      final r = Random(3);
      bool subtle(OddRule<Object?> x) =>
          x.kind == OddRuleKind.prime ||
          x.kind == OddRuleKind.square ||
          (x.kind == OddRuleKind.multiple && x.arg == 7);
      final rules = [for (var t = 0; t < 120; t++) makeRound(r, 29).rule];
      expect(rules.any(subtle), isTrue);
      final easy = [for (var t = 0; t < 60; t++) makeRound(r, 2).rule];
      expect(easy.any(subtle), isFalse);
    });

    test('harder word rounds can pit near groups against each other', () {
      final r = Random(4);
      final rounds = [for (var t = 0; t < 200; t++) makeRound(r, 30)];
      final foods = rounds.where((x) {
        final odd = x.items[x.odd] as String;
        return x.rule.group == WordGroup.fruits &&
            wordGroups[WordGroup.vegetables]!.contains(odd);
      });
      expect(foods, isNotEmpty);
    });

    test('the same seed deals the same rounds', () {
      final a = makeRound(Random(9), 14);
      final b = makeRound(Random(9), 14);

      expect(a.items, b.items);
      expect(a.odd, b.odd);
    });
  });

  group('a run', () {
    test('a right pick scores; a wrong one costs a life', () {
      final run = OddRun(random: Random(1));

      expect(run.pick(run.current.odd), isTrue);
      expect(run.score, 1);
      expect(run.pick(0), isNull, reason: 'already answered');
      run.next();
      expect(run.round, 2);
      expect(run.pick((run.current.odd + 1) % 5), isFalse);
      expect(run.livesLeft, 2);
      expect(run.score, 1);
    });

    test('next waits for a pick', () {
      final run = OddRun(random: Random(1));

      expect(run.next(), isFalse);
      expect(run.round, 1);
    });

    test('three wrong picks end the run', () {
      final run = OddRun(random: Random(2));
      for (var k = 0; k < 3; k++) {
        run.pick((run.current.odd + 1) % 5);
        run.next();
      }

      expect(run.isOver, isTrue);
      expect(run.won, isFalse);
      expect(run.next(), isFalse);
    });

    test('a hundred rounds with lives left wins', () {
      final run = OddRun(random: Random(3));
      var guard = 0;
      while (!run.isOver) {
        expect(++guard, lessThanOrEqualTo(OddRun.rounds));
        run.pick(run.current.odd);
        run.next();
      }

      expect(run.round, OddRun.rounds);
      expect(run.score, OddRun.rounds);
      expect(run.won, isTrue);
    });
  });

  group('every language', () {
    test('has its own words for every group', () {
      for (final MapEntry(key: lang, value: groups) in kOddWords.entries) {
        expect(groups.keys.toSet(), WordGroup.values.toSet(), reason: lang);
        for (final MapEntry(key: g, value: words) in groups.entries) {
          expect(words.length, greaterThanOrEqualTo(7), reason: '$lang $g');
          expect(words.toSet().length, words.length, reason: '$lang $g');
        }
      }
    });

    test('deals word rounds with exactly one answer', () {
      for (final MapEntry(key: lang, value: groups) in kOddWords.entries) {
        final rules = wordRulesFor(groups);
        final r = Random(lang.hashCode);
        for (final round in [3, 15, 30, 60, 99]) {
          for (var t = 0; t < 40; t++) {
            final x = makeRound(r, round, groups);
            final items = x.items.cast<String>();
            expect(items.toSet().length, 5, reason: '$lang $items');
            expect(outsiders(items, rules), {x.odd}, reason: '$lang $items');
          }
        }
      }
    });

    test('a run plays in the language it is given', () {
      final run = OddRun(random: Random(1), words: oddWordGroups('de'));
      while (run.current.kind != OddKind.word) {
        run.pick(run.current.odd);
        run.next();
      }
      final german = oddWordGroups('de').values.expand((w) => w).toSet();
      expect(german.containsAll(run.current.items.cast<String>()), isTrue);
    });

    test('a language without its own words falls back to English', () {
      expect(oddWordGroups('xx'), same(wordGroups));
    });
  });
}
