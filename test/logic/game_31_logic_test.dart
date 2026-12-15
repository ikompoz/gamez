// Tests for Alphametics — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_31_alphametic/logic.dart';

/// Fills in the answer.
void _solve(AlphameticGame game) => game.revealSolution();

void main() {
  group('the shipped puzzles were ambiguous', () {
    test('TWO + TWO = FOUR has several answers', () {
      // The game shipped this alongside SEND+MORE=MONEY and accepted only
      // the one solution stored beneath it. A player could deduce a
      // perfectly valid assignment and be told they were wrong.
      final game = AlphameticGame(
        puzzle: const Alphametic(addends: ['TWO', 'TWO'], sum: 'FOUR'),
      );

      expect(game.countSolutions(limit: 5), greaterThan(1));
    });

    test('ODD + ODD = EVEN has two answers', () {
      final game = AlphameticGame(
        puzzle: const Alphametic(addends: ['ODD', 'ODD'], sum: 'EVEN'),
      );

      expect(game.countSolutions(limit: 5), 2);
    });
  });

  group('puzzle data', () {
    test('there are at least five puzzles', () {
      // The spec asks for five; the game shipped three.
      expect(kAlphametics.length, greaterThanOrEqualTo(5));
    });

    test('every puzzle has exactly one solution', () {
      // The defect that shipped. This re-runs the search over the whole
      // set, so a puzzle added later cannot slip in ambiguous.
      for (final puzzle in kAlphametics) {
        final game = AlphameticGame(puzzle: puzzle);

        expect(
          game.countSolutions(limit: 3),
          1,
          reason: '${puzzle.display} does not have one answer',
        );
      }
    });

    test('every puzzle uses at most ten letters', () {
      // There are only ten digits, so an eleventh letter is unsolvable.
      for (final puzzle in kAlphametics) {
        expect(
          puzzle.letters.length,
          lessThanOrEqualTo(10),
          reason: puzzle.display,
        );
      }
    });

    test('every word is uppercase A-Z', () {
      for (final puzzle in kAlphametics) {
        for (final word in [...puzzle.addends, puzzle.sum]) {
          expect(
            RegExp(r'^[A-Z]+$').hasMatch(word),
            isTrue,
            reason: '${puzzle.display}: "$word"',
          );
        }
      }
    });

    test('puzzles are distinct', () {
      final seen = kAlphametics.map((p) => p.display).toSet();
      expect(seen, hasLength(kAlphametics.length));
    });

    test('the answer actually adds up', () {
      for (final puzzle in kAlphametics) {
        final game = AlphameticGame(puzzle: puzzle);
        _solve(game);

        expect(game.isSolved, isTrue, reason: puzzle.display);
      }
    });
  });

  group('puzzle shape', () {
    test('letters are the distinct letters of every word', () {
      const puzzle = Alphametic(addends: ['AB', 'BC'], sum: 'CD');

      expect(puzzle.letters, ['A', 'B', 'C', 'D']);
    });

    test('leading letters are the first of each word', () {
      const puzzle = Alphametic(addends: ['SEND', 'MORE'], sum: 'MONEY');

      expect(puzzle.leadingLetters, {'S', 'M'});
    });

    test('display reads as a sum', () {
      const puzzle = Alphametic(addends: ['SEND', 'MORE'], sum: 'MONEY');

      expect(puzzle.display, 'SEND + MORE = MONEY');
    });
  });

  group('assigning digits', () {
    test('a digit lands on a letter', () {
      final game = AlphameticGame.atIndex(0);
      final letter = game.letters.first;

      expect(game.assign(letter, 5), isTrue);
      expect(game.digitFor(letter), 5);
      expect(game.assignedCount, 1);
    });

    test('null clears a letter', () {
      final game = AlphameticGame.atIndex(0);
      final letter = game.letters.first;
      game.assign(letter, 5);

      expect(game.assign(letter, null), isTrue);
      expect(game.digitFor(letter), isNull);
    });

    test('a digit already used moves to the new letter', () {
      // Two letters can never share a digit, so assigning one takes it from
      // whoever had it — which is what dropping a tile somewhere new means.
      final game = AlphameticGame.atIndex(0);
      final a = game.letters[0];
      final b = game.letters[1];

      game.assign(a, 5);
      game.assign(b, 5);

      expect(game.digitFor(a), isNull);
      expect(game.digitFor(b), 5);
      expect(game.assignedCount, 1);
    });

    test('letterUsing finds who holds a digit', () {
      final game = AlphameticGame.atIndex(0);
      final letter = game.letters.first;

      game.assign(letter, 7);

      expect(game.letterUsing(7), letter);
      expect(game.letterUsing(8), isNull);
    });

    test('digits outside 0-9 are refused', () {
      final game = AlphameticGame.atIndex(0);
      final letter = game.letters.first;

      expect(game.assign(letter, -1), isFalse);
      expect(game.assign(letter, 10), isFalse);
      expect(game.assignedCount, 0);
    });

    test('a letter not in the puzzle is refused', () {
      final game = AlphameticGame(
        puzzle: const Alphametic(addends: ['AB', 'BC'], sum: 'CD'),
      );

      expect(game.assign('Z', 1), isFalse);
    });

    test('clear removes every assignment', () {
      final game = AlphameticGame.atIndex(0);
      _solve(game);

      game.clear();

      expect(game.assignedCount, 0);
      expect(game.isComplete, isFalse);
    });
  });

  group('reading values', () {
    test('a word reads as a number', () {
      final game = AlphameticGame(
        puzzle: const Alphametic(addends: ['AB', 'BC'], sum: 'CD'),
      );

      game.assign('A', 1);
      game.assign('B', 2);

      expect(game.valueOf('AB'), 12);
    });

    test('an unassigned letter makes a word unreadable', () {
      final game = AlphameticGame(
        puzzle: const Alphametic(addends: ['AB', 'BC'], sum: 'CD'),
      );

      game.assign('A', 1);

      expect(game.valueOf('AB'), isNull);
    });

    test('the addend total sums the words', () {
      final game = AlphameticGame(
        puzzle: const Alphametic(addends: ['AB', 'BC'], sum: 'CD'),
      );

      game.assign('A', 1);
      game.assign('B', 2);
      game.assign('C', 3);

      // 12 + 23 = 35
      expect(game.addendTotal, 35);
    });

    test('the addend total is null while incomplete', () {
      final game = AlphameticGame.atIndex(0);

      expect(game.addendTotal, isNull);
    });
  });

  group('rules', () {
    test('a leading zero is flagged', () {
      final game = AlphameticGame(
        puzzle: const Alphametic(addends: ['AB', 'BC'], sum: 'CD'),
      );

      game.assign('A', 0);

      expect(game.isLeadingZero('A'), isTrue);
    });

    test('a zero away from the front is fine', () {
      final game = AlphameticGame(
        puzzle: const Alphametic(addends: ['AB', 'BC'], sum: 'CD'),
      );

      // A, B and C lead words here; D does not.
      game.assign('D', 0);

      expect(game.isLeadingZero('D'), isFalse);
    });

    test('a leading zero leaves the puzzle unsolved', () {
      final game = AlphameticGame.atIndex(0);
      _solve(game);
      expect(game.isSolved, isTrue);

      final leading = game.puzzle.leadingLetters.first;
      game.assign(leading, 0);

      expect(game.isSolved, isFalse);
    });

    test('an incomplete assignment is not solved', () {
      final game = AlphameticGame.atIndex(0);

      expect(game.isComplete, isFalse);
      expect(game.isSolved, isFalse);
    });

    test('a complete but wrong assignment is not solved', () {
      final game = AlphameticGame.atIndex(0);

      // Give every letter a distinct digit in order; almost certainly wrong.
      for (var i = 0; i < game.letters.length; i++) {
        game.assign(game.letters[i], i + 1);
      }

      expect(game.isComplete, isTrue);
      expect(game.isSolved, isFalse);
    });
  });

  group('solving', () {
    test('the answer solves every puzzle', () {
      for (var i = 0; i < kAlphametics.length; i++) {
        final game = AlphameticGame.atIndex(i);
        _solve(game);

        expect(game.isSolved, isTrue, reason: game.puzzle.display);
        expect(game.isComplete, isTrue, reason: game.puzzle.display);
      }
    });

    test('SEND + MORE = MONEY has the classic answer', () {
      // The one puzzle the game shipped that was genuinely unique.
      final game = AlphameticGame(
        puzzle: const Alphametic(addends: ['SEND', 'MORE'], sum: 'MONEY'),
      );

      final answer = game.solve()!;

      expect(answer['S'], 9);
      expect(answer['E'], 5);
      expect(answer['N'], 6);
      expect(answer['D'], 7);
      expect(answer['M'], 1);
      expect(answer['O'], 0);
      expect(answer['R'], 8);
      expect(answer['Y'], 2);
    });

    test('a puzzle with no answer solves to null', () {
      // The sum is shorter than an addend, so it can never be reached.
      final game = AlphameticGame(
        puzzle: const Alphametic(addends: ['ABCD', 'EFGH'], sum: 'IJ'),
      );

      expect(game.solve(), isNull);
      expect(game.countSolutions(limit: 3), 0);
    });

    test('solving is cached', () {
      // The search is exhaustive and slow on the larger puzzles; a hint must
      // not re-run it on every press.
      final game = AlphameticGame.atIndex(kAlphametics.length - 1);

      final first = Stopwatch()..start();
      game.solve();
      first.stop();

      final second = Stopwatch()..start();
      game.solve();
      second.stop();

      expect(
        second.elapsedMicroseconds,
        lessThanOrEqualTo(first.elapsedMicroseconds),
      );
    });
  });

  group('hints', () {
    test('a hint names a letter that is wrong', () {
      final game = AlphameticGame.atIndex(0);
      final letter = game.hint();

      expect(letter, isNotNull);
      expect(game.letters, contains(letter));
    });

    test('applying a hint assigns that letter', () {
      final game = AlphameticGame.atIndex(0);

      expect(game.applyHint(), isTrue);
      expect(game.assignedCount, 1);
    });

    test('repeated hints solve the puzzle', () {
      for (var i = 0; i < kAlphametics.length; i++) {
        final game = AlphameticGame.atIndex(i);

        var guard = 0;
        while (game.applyHint() && guard++ < 20) {}

        expect(game.isSolved, isTrue, reason: game.puzzle.display);
        expect(game.hint(), isNull, reason: game.puzzle.display);
      }
    });

    test('a hint corrects a wrong digit', () {
      final game = AlphameticGame.atIndex(0);
      _solve(game);

      final letter = game.letters.first;
      final wrong = game.digitFor(letter) == 9 ? 8 : 9;
      game.assign(letter, wrong);

      expect(game.hint(), isNotNull);

      // Assigning a digit takes it from whoever held it, so one wrong move
      // can leave two letters unset. Hints are applied until the board is
      // right rather than assuming a single press fixes it.
      var guard = 0;
      while (game.applyHint() && guard++ < 20) {}

      expect(game.isSolved, isTrue);
    });
  });

  group('choosing a puzzle', () {
    test('atIndex wraps out-of-range values', () {
      final game = AlphameticGame.atIndex(kAlphametics.length);

      expect(game.puzzle.display, kAlphametics.first.display);
    });

    test('each index gives its puzzle', () {
      for (var i = 0; i < kAlphametics.length; i++) {
        expect(
          AlphameticGame.atIndex(i).puzzle.display,
          kAlphametics[i].display,
        );
      }
    });

    test('maxLetters reports the largest puzzle', () {
      expect(AlphameticGame.maxLetters, lessThanOrEqualTo(10));
      expect(AlphameticGame.maxLetters, greaterThan(0));
    });
  });
}
