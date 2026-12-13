// Tests for the real Einstein's Riddle logic in
// lib/games/game_51_einstein_riddle.
//
// The shipped game stored a hardcoded answer table beside the fifteen
// classic clues. That table **violated ten of them**, so a player who
// reasoned correctly was told they were wrong and the only way to win was
// to stumble onto the stored table by cycling cells. The answer is now
// derived from the clues, and this file checks the derivation two ways:
// that exactly one arrangement satisfies every clue, and that the shipped
// table satisfies almost none.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_51_einstein_riddle/generator.dart';
import 'package:gamez/games/game_51_einstein_riddle/logic.dart';

/// The answer the shipped game hardcoded.
const _shippedAnswer = [
  [3, 0, 2, 1, 4],
  [3, 0, 4, 2, 1],
  [4, 0, 2, 1, 3],
  [1, 0, 2, 4, 3],
  [2, 0, 3, 4, 1],
];

/// A tiny riddle with a single obvious answer, for testing the machinery.
const _tinyRiddle = Riddle(
  name: 'Two houses',
  houseCount: 2,
  question: 'Who has the cat?',
  categories: [
    Category(name: 'Name', values: ['Ann', 'Ben']),
    Category(name: 'Pet', values: ['Dog', 'Cat']),
  ],
  clues: [
    Clue(
      kind: ClueKind.atHouse,
      categoryA: 0,
      valueA: 0,
      categoryB: 0,
      valueB: 0,
      text: 'Ann lives in the first house.',
    ),
    Clue(
      kind: ClueKind.same,
      categoryA: 0,
      valueA: 0,
      categoryB: 1,
      valueB: 0,
      text: 'Ann keeps the dog.',
    ),
  ],
);

void main() {
  group('the shipped answer', () {
    test('violated ten of the fifteen clues', () {
      // Not a regression test — a record of why the table was removed.
      final broken = [
        for (final clue in kClassicZebra.clues)
          if (!clue.isSatisfiedBy(_shippedAnswer)) clue.text,
      ];

      expect(
        broken.length,
        10,
        reason: 'the stored answer contradicted most of its own clues',
      );
    });

    test('was a valid set of permutations, so nothing flagged it', () {
      // Each row was a proper permutation, which is why the bug survived:
      // the board looked well formed and only the clues disagreed.
      for (final row in _shippedAnswer) {
        expect(row.toSet().length, 5);
      }
    });
  });

  group('solving the classic riddle', () {
    test('the clues admit exactly one arrangement', () {
      final found = kClassicZebra.solve(limit: 5);

      expect(found, hasLength(1));
    });

    test('the derived answer satisfies every clue', () {
      final answer = kClassicZebra.solution;
      expect(answer, isNotNull);

      for (final clue in kClassicZebra.clues) {
        expect(clue.isSatisfiedBy(answer!), isTrue, reason: clue.text);
      }
    });

    test('every category is a permutation of its values', () {
      final answer = kClassicZebra.solution!;

      for (var c = 0; c < kClassicZebra.categories.length; c++) {
        expect(
          answer[c].toSet().length,
          kClassicZebra.houseCount,
          reason: kClassicZebra.categories[c].name,
        );
      }
    });

    test('the German owns the fish', () {
      // The classic answer, reached from the clues rather than looked up.
      final game = EinsteinRiddleGame();

      expect(game.questionAnswer, 'German');
    });

    test('the answer places the Norwegian first and milk in the middle', () {
      // Two clues that pin single cells, checked directly.
      final game = EinsteinRiddleGame();

      expect(game.answerAt(0, 0), 3, reason: 'Norwegian in house 1');
      expect(game.answerAt(2, 2), 2, reason: 'milk in the centre house');
    });

    test('solving is quick enough to do at startup', () {
      final stopwatch = Stopwatch()..start();
      for (var i = 0; i < 5; i++) {
        EinsteinRiddleGame();
      }
      stopwatch.stop();

      expect(stopwatch.elapsedMilliseconds, lessThan(500));
    });
  });

  group('clue kinds', () {
    test('atHouse pins a value to a position', () {
      const clue = Clue(
        kind: ClueKind.atHouse,
        categoryA: 0,
        valueA: 1,
        categoryB: 0,
        valueB: 2,
        text: '',
      );

      expect(
        clue.isSatisfiedBy([
          [0, 2, 1],
        ]),
        isTrue,
      );
      expect(
        clue.isSatisfiedBy([
          [1, 0, 2],
        ]),
        isFalse,
      );
    });

    test('same puts two values in one house', () {
      const clue = Clue(
        kind: ClueKind.same,
        categoryA: 0,
        valueA: 0,
        categoryB: 1,
        valueB: 1,
        text: '',
      );

      expect(
        clue.isSatisfiedBy([
          [0, 1],
          [1, 0],
        ]),
        isTrue,
      );
      expect(
        clue.isSatisfiedBy([
          [0, 1],
          [0, 1],
        ]),
        isFalse,
      );
    });

    test('nextTo works in both directions', () {
      const clue = Clue(
        kind: ClueKind.nextTo,
        categoryA: 0,
        valueA: 0,
        categoryB: 1,
        valueB: 0,
        text: '',
      );

      expect(
        clue.isSatisfiedBy([
          [0, 1, 2],
          [1, 0, 2],
        ]),
        isTrue,
        reason: 'B on the right',
      );
      expect(
        clue.isSatisfiedBy([
          [1, 0, 2],
          [0, 1, 2],
        ]),
        isTrue,
        reason: 'B on the left',
      );
      expect(
        clue.isSatisfiedBy([
          [0, 1, 2],
          [1, 2, 0],
        ]),
        isFalse,
        reason: 'two houses apart',
      );
    });

    test('nextTo is not satisfied by the same house', () {
      const clue = Clue(
        kind: ClueKind.nextTo,
        categoryA: 0,
        valueA: 0,
        categoryB: 1,
        valueB: 0,
        text: '',
      );

      expect(
        clue.isSatisfiedBy([
          [0, 1],
          [0, 1],
        ]),
        isFalse,
      );
    });

    test('immediatelyLeftOf has a direction', () {
      const clue = Clue(
        kind: ClueKind.immediatelyLeftOf,
        categoryA: 0,
        valueA: 0,
        categoryB: 0,
        valueB: 1,
        text: '',
      );

      expect(
        clue.isSatisfiedBy([
          [0, 1, 2],
        ]),
        isTrue,
      );
      expect(
        clue.isSatisfiedBy([
          [1, 0, 2],
        ]),
        isFalse,
        reason: 'right of is not left of',
      );
    });

    test('a clue about an unplaced value is not satisfied', () {
      const clue = Clue(
        kind: ClueKind.same,
        categoryA: 0,
        valueA: 2,
        categoryB: 1,
        valueB: 0,
        text: '',
      );

      expect(
        clue.isSatisfiedBy([
          [0, 1],
          [0, 1],
        ]),
        isFalse,
      );
    });
  });

  group('a riddle with no single answer', () {
    test('too few clues leave several arrangements', () {
      const loose = Riddle(
        name: 'Loose',
        houseCount: 3,
        question: '',
        categories: [
          Category(name: 'A', values: ['a1', 'a2', 'a3']),
          Category(name: 'B', values: ['b1', 'b2', 'b3']),
        ],
        clues: [],
      );

      expect(loose.solve(limit: 3), hasLength(3));
      expect(loose.solution, isNull);
    });

    test('contradictory clues leave none', () {
      const impossible = Riddle(
        name: 'Impossible',
        houseCount: 2,
        question: '',
        categories: [
          Category(name: 'A', values: ['a1', 'a2']),
        ],
        clues: [
          Clue(
            kind: ClueKind.atHouse,
            categoryA: 0,
            valueA: 0,
            categoryB: 0,
            valueB: 0,
            text: '',
          ),
          Clue(
            kind: ClueKind.atHouse,
            categoryA: 0,
            valueA: 0,
            categoryB: 0,
            valueB: 1,
            text: '',
          ),
        ],
      );

      expect(impossible.solve(), isEmpty);
      expect(impossible.solution, isNull);
    });

    test('a game refuses to start on an ambiguous riddle', () {
      // A riddle whose clues do not pin down one answer cannot be played,
      // and failing here beats shipping one that cannot be reasoned out.
      const loose = Riddle(
        name: 'Loose',
        houseCount: 3,
        question: '',
        categories: [
          Category(name: 'A', values: ['a1', 'a2', 'a3']),
          Category(name: 'B', values: ['b1', 'b2', 'b3']),
        ],
        clues: [],
      );

      expect(() => EinsteinRiddleGame(riddle: loose), throwsStateError);
    });

    test('the tiny riddle has one answer', () {
      final found = _tinyRiddle.solve(limit: 3);

      expect(found, hasLength(1));
      expect(found.single[0], [0, 1], reason: 'Ann first, Ben second');
      expect(found.single[1], [0, 1], reason: 'Ann has the dog');
    });
  });

  group('playing', () {
    test('starts with an empty grid', () {
      final game = EinsteinRiddleGame();

      expect(game.emptyCount, 25);
      expect(game.moves, 0);
      expect(game.isSolved, isFalse);
      expect(game.mistakes, isEmpty);
    });

    test('a cell cycles through every value and back to empty', () {
      final game = EinsteinRiddleGame();

      for (var i = 0; i < game.houseCount; i++) {
        game.cycleCell(0, 0);
        expect(game.valueAt(0, 0), i);
      }

      game.cycleCell(0, 0);
      expect(game.valueAt(0, 0), EinsteinRiddleGame.kEmpty);
    });

    test('a filled cell reports its label', () {
      final game = EinsteinRiddleGame();

      expect(game.labelAt(0, 0), isNull);
      game.setCell(0, 0, 3);
      expect(game.labelAt(0, 0), 'Norwegian');
    });

    test('setCell refuses a value outside the range', () {
      final game = EinsteinRiddleGame();

      expect(game.setCell(0, 0, 9), isFalse);
      expect(game.setCell(0, 0, -2), isFalse);
      expect(game.valueAt(0, 0), EinsteinRiddleGame.kEmpty);
    });

    test('setting the value already there is not a move', () {
      final game = EinsteinRiddleGame();
      game.setCell(0, 0, 2);
      final before = game.moves;

      expect(game.setCell(0, 0, 2), isFalse);
      expect(game.moves, before);
    });

    test('filling a cell lowers the empty count', () {
      final game = EinsteinRiddleGame();

      game.setCell(1, 1, 0);

      expect(game.emptyCount, 24);
      expect(game.moves, 1);
    });

    test('reset empties the grid', () {
      final game = EinsteinRiddleGame();
      game.setCell(0, 0, 1);
      game.setCell(2, 3, 4);

      game.reset();

      expect(game.emptyCount, 25);
      expect(game.moves, 0);
    });
  });

  group('checking work', () {
    test('a wrong entry is a mistake', () {
      final game = EinsteinRiddleGame();
      final correct = game.answerAt(0, 0);

      game.setCell(0, 0, (correct + 1) % 5);

      expect(game.mistakes, contains((0, 0)));
    });

    test('a correct entry is not a mistake', () {
      final game = EinsteinRiddleGame();

      game.setCell(0, 0, game.answerAt(0, 0));

      expect(game.mistakes, isEmpty);
    });

    test('an empty cell is not a mistake', () {
      // The player has not claimed anything there yet.
      final game = EinsteinRiddleGame();

      expect(game.mistakes, isEmpty);
      expect(game.emptyCount, 25);
    });

    test('using one value twice in a category is flagged', () {
      // Each value belongs to exactly one house, so a repeat is wrong even
      // before the answer is known.
      final game = EinsteinRiddleGame();

      game.setCell(0, 0, 2);
      game.setCell(0, 1, 2);

      expect(game.duplicates, containsAll([(0, 0), (0, 1)]));
    });

    test('the same value in different categories is fine', () {
      final game = EinsteinRiddleGame();

      game.setCell(0, 0, 2);
      game.setCell(1, 0, 2);

      expect(game.duplicates, isEmpty);
    });

    test('a broken clue is reported once both its values are placed', () {
      // Clue 9 puts the Norwegian in the first house.
      final game = EinsteinRiddleGame();

      game.setCell(0, 1, 3);

      expect(
        game.brokenClues.map((c) => c.text),
        contains('The Norwegian lives in the first house.'),
      );
    });

    test('a clue about unplaced values is not broken', () {
      final game = EinsteinRiddleGame();

      expect(game.brokenClues, isEmpty, reason: 'an empty grid breaks nothing');
    });

    test('the correct answer breaks no clue', () {
      final game = EinsteinRiddleGame();

      for (var c = 0; c < game.categoryCount; c++) {
        for (var h = 0; h < game.houseCount; h++) {
          game.setCell(c, h, game.answerAt(c, h));
        }
      }

      expect(game.brokenClues, isEmpty);
      expect(game.mistakes, isEmpty);
      expect(game.duplicates, isEmpty);
    });
  });

  group('winning', () {
    test('the derived answer wins', () {
      // The failure this replaced: the stored answer contradicted the
      // clues, so correct reasoning never won.
      final game = EinsteinRiddleGame();

      for (var c = 0; c < game.categoryCount; c++) {
        for (var h = 0; h < game.houseCount; h++) {
          game.setCell(c, h, game.answerAt(c, h));
        }
      }

      expect(game.isSolved, isTrue);
      expect(game.emptyCount, 0);
    });

    test('a nearly complete grid does not win', () {
      final game = EinsteinRiddleGame();

      for (var c = 0; c < game.categoryCount; c++) {
        for (var h = 0; h < game.houseCount; h++) {
          game.setCell(c, h, game.answerAt(c, h));
        }
      }
      game.setCell(4, 4, EinsteinRiddleGame.kEmpty);

      expect(game.isSolved, isFalse);
    });

    test('one wrong cell does not win', () {
      final game = EinsteinRiddleGame();

      for (var c = 0; c < game.categoryCount; c++) {
        for (var h = 0; h < game.houseCount; h++) {
          game.setCell(c, h, game.answerAt(c, h));
        }
      }
      game.setCell(3, 2, (game.answerAt(3, 2) + 1) % 5);

      expect(game.isSolved, isFalse);
      expect(game.mistakes, contains((3, 2)));
    });

    test('the shipped answer does not win', () {
      // Filling in the table the old game rewarded now correctly fails.
      final game = EinsteinRiddleGame();

      for (var c = 0; c < game.categoryCount; c++) {
        for (var h = 0; h < game.houseCount; h++) {
          game.setCell(c, h, _shippedAnswer[c][h]);
        }
      }

      expect(game.isSolved, isFalse);
      expect(game.brokenClues, isNotEmpty);
    });
  });

  group('hints', () {
    test('revealing a cell fills it correctly', () {
      final game = EinsteinRiddleGame();

      final revealed = game.revealCell();

      expect(revealed, isNotNull);
      final (category, house) = revealed!;
      expect(game.valueAt(category, house), game.answerAt(category, house));
      expect(game.emptyCount, 24);
    });

    test('revealing repeatedly finishes the riddle', () {
      final game = EinsteinRiddleGame();

      var guard = 0;
      while (game.revealCell() != null && guard++ < 100) {}

      expect(game.isSolved, isTrue);
    });

    test('revealing corrects a wrong entry', () {
      final game = EinsteinRiddleGame();
      game.setCell(0, 0, (game.answerAt(0, 0) + 1) % 5);

      var guard = 0;
      while (game.revealCell() != null && guard++ < 100) {}

      expect(game.isSolved, isTrue);
    });

    test('revealing returns null on a finished grid', () {
      final game = EinsteinRiddleGame();
      var guard = 0;
      while (game.revealCell() != null && guard++ < 100) {}

      expect(game.revealCell(), isNull);
    });
  });

  group('the riddle definition', () {
    test('has five categories of five values', () {
      expect(kClassicZebra.categories, hasLength(5));
      for (final category in kClassicZebra.categories) {
        expect(category.values, hasLength(5), reason: category.name);
      }
    });

    test('has fifteen clues, all with text', () {
      expect(kClassicZebra.clues, hasLength(15));
      for (final clue in kClassicZebra.clues) {
        expect(clue.text, isNotEmpty);
      }
    });

    test('every clue points at a real category and value', () {
      for (final clue in kClassicZebra.clues) {
        expect(clue.categoryA, lessThan(kClassicZebra.categories.length));
        expect(
          clue.valueA,
          lessThan(kClassicZebra.categories[clue.categoryA].values.length),
        );

        if (clue.kind == ClueKind.atHouse) {
          expect(clue.valueB, lessThan(kClassicZebra.houseCount));
          continue;
        }
        expect(clue.categoryB, lessThan(kClassicZebra.categories.length));
        expect(
          clue.valueB,
          lessThan(kClassicZebra.categories[clue.categoryB].values.length),
        );
      }
    });

    test('asks a question', () {
      expect(kClassicZebra.question, 'Who owns the fish?');
      expect(kClassicZebra.name, isNotEmpty);
    });
  });

  group('the solver', () {
    // Every arrangement, the slow way, to check the fast solver against.
    int bruteForce(Riddle r) {
      final n = r.houseCount;
      List<List<int>> perms(List<int> rest) => rest.isEmpty
          ? [[]]
          : [
              for (final x in rest)
                for (final p in perms([...rest]..remove(x))) [x, ...p],
            ];
      final orders = perms(List.generate(n, (i) => i));
      var count = 0;
      void build(List<List<int>> rows) {
        if (rows.length == r.categories.length) {
          if (r.clues.every((c) => c.isSatisfiedBy(rows))) count++;
          return;
        }
        for (final o in orders) {
          build([...rows, o]);
        }
      }

      build([]);
      return count;
    }

    test('agrees with brute force on random clue sets', () {
      final rng = Random(4);
      for (var t = 0; t < 40; t++) {
        final full = makeRiddle(
          t.isEven ? RiddleSize.easy : RiddleSize.medium,
          t,
        );
        // A random subset of the clues: often several answers, sometimes
        // none of the dropped ones mattered.
        final some = [
          for (final c in full.clues)
            if (rng.nextDouble() < 0.6) c,
        ];
        final r = Riddle(
          name: 'subset',
          houseCount: full.houseCount,
          categories: full.categories,
          clues: some,
          question: full.question,
        );
        final fast = r.solve(limit: 1 << 30);
        expect(fast.length, bruteForce(r), reason: 'subset $t');
        for (final a in fast) {
          expect(some.every((c) => c.isSatisfiedBy(a)), isTrue);
        }
      }
    });
  });

  group('dealt riddles', () {
    for (final size in RiddleSize.values) {
      test('${size.label}: ${size.houses} houses, exactly one answer', () {
        for (var seed = 0; seed < 15; seed++) {
          final r = makeRiddle(size, seed);
          expect(r.houseCount, size.houses);
          expect(r.categories.length, size.categories);
          expect(r.categories.first.name, 'Nationality');
          expect(r.solve().length, 1, reason: 'seed $seed');
          final game = EinsteinRiddleGame(riddle: r);
          for (final c in r.clues) {
            expect(c.isSatisfiedBy(game.answer), isTrue);
            expect(c.text, endsWith('.'));
          }
        }
      });
    }

    test('no clue is wasted: dropping any one leaves several answers', () {
      for (final size in RiddleSize.values) {
        final r = makeRiddle(size, 7);
        for (final c in r.clues) {
          final fewer = Riddle(
            name: r.name,
            houseCount: r.houseCount,
            categories: r.categories,
            clues: [...r.clues]..remove(c),
            question: r.question,
          );
          expect(fewer.solve().length, greaterThan(1), reason: c.text);
        }
      }
    });

    test('at most two clues place a value outright', () {
      for (var seed = 0; seed < 20; seed++) {
        final r = makeRiddle(RiddleSize.hard, seed);
        expect(
          r.clues.where((c) => c.kind == ClueKind.atHouse).length,
          lessThanOrEqualTo(2),
        );
      }
    });

    test('the question asks about the value the answer reports', () {
      for (var seed = 0; seed < 10; seed++) {
        final r = makeRiddle(RiddleSize.medium, seed);
        final last = r.categories.last;
        final asked = last.values.last.toLowerCase();
        expect(r.question.toLowerCase(), contains(asked.substring(0, 3)));
        final game = EinsteinRiddleGame(riddle: r);
        expect(r.categories.first.values, contains(game.questionAnswer));
      }
    });

    test('the same seed deals the same riddle; others differ', () {
      String key(Riddle r) => r.clues.map((c) => c.text).join('|');
      expect(
        key(makeRiddle(RiddleSize.hard, 5)),
        key(makeRiddle(RiddleSize.hard, 5)),
      );
      final keys = {
        for (var s = 0; s < 10; s++) key(makeRiddle(RiddleSize.hard, s)),
      };
      expect(keys.length, 10);
    });

    test('a hard riddle is proven unique quickly', () {
      final sw = Stopwatch()..start();
      for (var seed = 0; seed < 10; seed++) {
        makeRiddle(RiddleSize.hard, seed);
      }
      // About 2ms each measured; the old solver took 1.8s on average.
      expect(sw.elapsedMilliseconds, lessThan(5000));
    });
  });
}
