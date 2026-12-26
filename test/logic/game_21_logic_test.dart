// Tests for Mini Crossword — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_21_crossword/clues_languages.dart';
import 'package:gamez/games/game_21_crossword/logic.dart';

/// Types the whole solution into the grid.
void _solve(CrosswordGame game) {
  for (var r = 0; r < game.size; r++) {
    for (var c = 0; c < game.size; c++) {
      final cell = (r, c);
      if (game.isBlack(cell)) continue;
      game.moveTo(cell);
      game.enter(game.solutionAt(cell)!);
    }
  }
}

void main() {
  group('puzzle data', () {
    test('there are several puzzles', () {
      expect(kCrosswordPuzzles.length, greaterThanOrEqualTo(5));
    });

    test('every grid is square', () {
      for (final puzzle in kCrosswordPuzzles) {
        for (final row in puzzle.grid) {
          expect(row.length, puzzle.size, reason: puzzle.name);
        }
      }
    });

    test('every cell is a letter or a black square', () {
      for (final puzzle in kCrosswordPuzzles) {
        for (final row in puzzle.grid) {
          expect(
            RegExp(r'^[A-Z#]+$').hasMatch(row),
            isTrue,
            reason: '${puzzle.name}: "$row"',
          );
        }
      }
    });

    test('every open cell belongs to both an across and a down answer', () {
      // This is the defect that shipped: the old puzzle's down answers were
      // INLBE, GLOEL, EEORA and RTMBY -- not words -- so most of the grid
      // could not be deduced at all.
      for (final puzzle in kCrosswordPuzzles) {
        final game = CrosswordGame(puzzle: puzzle);

        final inAcross = {for (final slot in game.acrossSlots) ...slot.cells};
        final inDown = {for (final slot in game.downSlots) ...slot.cells};

        for (var r = 0; r < game.size; r++) {
          for (var c = 0; c < game.size; c++) {
            if (game.isBlack((r, c))) continue;

            expect(
              inAcross,
              contains((r, c)),
              reason: '${puzzle.name}: ($r,$c) is in no across answer',
            );
            expect(
              inDown,
              contains((r, c)),
              reason: '${puzzle.name}: ($r,$c) is in no down answer',
            );
          }
        }
      }
    });

    test('every answer is at least three letters', () {
      for (final puzzle in kCrosswordPuzzles) {
        final game = CrosswordGame(puzzle: puzzle);

        for (final slot in game.slots) {
          expect(
            slot.length,
            greaterThanOrEqualTo(3),
            reason: '${puzzle.name}: ${slot.answer}',
          );
        }
      }
    });

    test('the grid spells exactly the answers claimed', () {
      for (final puzzle in kCrosswordPuzzles) {
        final game = CrosswordGame(puzzle: puzzle);

        for (final slot in game.slots) {
          final spelled = slot.cells.map(game.solutionAt).join();
          expect(spelled, slot.answer, reason: puzzle.name);
        }
      }
    });

    test('every slot has a clue', () {
      // A slot with no clue is unsolvable by design.
      for (final puzzle in kCrosswordPuzzles) {
        final game = CrosswordGame(puzzle: puzzle);

        for (final slot in game.slots) {
          expect(
            slot.clue,
            isNotEmpty,
            reason: '${puzzle.name}: ${slot.answer} has no clue',
          );
        }
      }
    });

    test('every declared clue is used by a slot', () {
      // A clue with no matching answer means a typo in the data.
      for (final puzzle in kCrosswordPuzzles) {
        final game = CrosswordGame(puzzle: puzzle);
        final answers = game.slots.map((s) => s.answer).toSet();

        for (final clue in [...puzzle.across, ...puzzle.down]) {
          expect(
            answers,
            contains(clue.answer),
            reason:
                '${puzzle.name}: clue for "${clue.answer}" '
                'matches no slot',
          );
        }
      }
    });

    test('puzzles have distinct names', () {
      final names = kCrosswordPuzzles.map((p) => p.name).toList();
      expect(names.toSet(), hasLength(names.length));
    });
  });

  group('numbering', () {
    test('numbers start at one', () {
      for (final puzzle in kCrosswordPuzzles) {
        final game = CrosswordGame(puzzle: puzzle);
        final numbers = game.slots.map((s) => s.number).toSet().toList()
          ..sort();

        expect(numbers.first, 1, reason: puzzle.name);
      }
    });

    test('an across and a down starting in the same cell share a number', () {
      // Standard crossword numbering, and what lets the player match a clue
      // to a square.
      for (final puzzle in kCrosswordPuzzles) {
        final game = CrosswordGame(puzzle: puzzle);

        for (final across in game.acrossSlots) {
          for (final down in game.downSlots) {
            if (across.start == down.start) {
              expect(across.number, down.number, reason: puzzle.name);
            }
          }
        }
      }
    });

    test('numberAt reports the number of a starting cell', () {
      final game = CrosswordGame(puzzle: kCrosswordPuzzles.first);
      final first = game.slots.first;

      expect(game.numberAt(first.start), first.number);
    });

    test('numberAt is null for a cell that starts nothing', () {
      // A mid-word cell is numbered only if it also starts a word in the
      // other direction, so the cell has to be chosen rather than assumed.
      final game = CrosswordGame(puzzle: kCrosswordPuzzles.first);
      final starts = {for (final slot in game.slots) slot.start};

      Cell? plain;
      for (var r = 0; r < game.size && plain == null; r++) {
        for (var c = 0; c < game.size; c++) {
          if (!game.isBlack((r, c)) && !starts.contains((r, c))) {
            plain = (r, c);
            break;
          }
        }
      }

      expect(plain, isNotNull, reason: 'every cell cannot start an answer');
      expect(game.numberAt(plain!), isNull);
    });
  });

  group('starting state', () {
    test('the grid starts empty', () {
      final game = CrosswordGame();

      expect(game.filledCount, 0);
      expect(game.isSolved, isFalse);
      expect(game.isChecked, isFalse);
    });

    test('the cursor starts on a real cell', () {
      final game = CrosswordGame();

      expect(game.isBlack(game.cursor), isFalse);
    });

    test('openCount counts the non-black cells', () {
      final game = CrosswordGame(puzzle: kCrosswordPuzzles.first);

      var expected = 0;
      for (final row in game.puzzle.grid) {
        expected += row.split('').where((ch) => ch != '#').length;
      }
      expect(game.openCount, expected);
    });

    test('atIndex wraps out-of-range values', () {
      final game = CrosswordGame.atIndex(kCrosswordPuzzles.length);

      expect(game.puzzle.name, kCrosswordPuzzles.first.name);
    });
  });

  group('typing', () {
    test('entering a letter fills the cursor cell', () {
      final game = CrosswordGame();
      final start = game.cursor;

      expect(game.enter('A'), isTrue);

      expect(game.entryAt(start), 'A');
      expect(game.filledCount, 1);
    });

    test('entering advances the cursor', () {
      final game = CrosswordGame();
      final start = game.cursor;

      game.enter('A');

      expect(game.cursor, isNot(start));
    });

    test('lowercase input is stored uppercase', () {
      final game = CrosswordGame();
      final start = game.cursor;

      game.enter('q');

      expect(game.entryAt(start), 'Q');
    });

    test('non-letters are refused', () {
      final game = CrosswordGame();

      expect(game.enter('1'), isFalse);
      expect(game.enter('!'), isFalse);
      expect(game.enter(''), isFalse);
      expect(game.enter('AB'), isFalse);
      expect(game.filledCount, 0);
    });

    test('typing runs along the current direction', () {
      final game = CrosswordGame(puzzle: kCrosswordPuzzles.first);
      final slot = game.acrossSlots.first;
      game.moveTo(slot.start);
      if (game.direction != Direction.across) game.toggleDirection();

      game.enter('X');
      game.enter('Y');

      expect(game.entryAt(slot.cells[0]), 'X');
      expect(game.entryAt(slot.cells[1]), 'Y');
    });

    test('the cursor stops at the end of a run', () {
      final game = CrosswordGame(puzzle: kCrosswordPuzzles.first);
      final slot = game.acrossSlots.first;
      game.moveTo(slot.start);
      if (game.direction != Direction.across) game.toggleDirection();

      for (var i = 0; i < slot.length + 5; i++) {
        game.enter('Z');
      }

      // It must not wrap onto the next row or fall off the grid.
      expect(game.inBounds(game.cursor), isTrue);
      expect(game.isBlack(game.cursor), isFalse);
    });
  });

  group('deleting', () {
    test('delete clears the cursor cell when it has a letter', () {
      final game = CrosswordGame();
      final start = game.cursor;
      game.enter('A');
      game.moveTo(start);

      expect(game.delete(), isTrue);
      expect(game.entryAt(start), '');
    });

    test('delete on an empty cell steps back and clears', () {
      // What a typist expects from backspace.
      final game = CrosswordGame(puzzle: kCrosswordPuzzles.first);
      final slot = game.acrossSlots.first;
      game.moveTo(slot.start);
      if (game.direction != Direction.across) game.toggleDirection();

      game.enter('A');
      game.delete();

      expect(game.entryAt(slot.cells[0]), '');
      expect(game.cursor, slot.cells[0]);
    });

    test('delete at the very start is harmless', () {
      final game = CrosswordGame();
      final start = game.cursor;

      game.delete();

      expect(game.entryAt(start), '');
      expect(game.filledCount, 0);
    });
  });

  group('cursor movement', () {
    test('moving to a new cell moves the cursor', () {
      final game = CrosswordGame(puzzle: kCrosswordPuzzles.first);
      final target = game.downSlots.first.cells.last;

      expect(game.moveTo(target), isTrue);
      expect(game.cursor, target);
    });

    test('tapping the current cell flips direction', () {
      // How every crossword app switches between the across and down clue.
      final game = CrosswordGame();
      final before = game.direction;

      game.moveTo(game.cursor);

      expect(game.direction, isNot(before));
    });

    test('black squares cannot be selected', () {
      final game = CrosswordGame(puzzle: kCrosswordPuzzles.first);
      final before = game.cursor;

      Cell? black;
      for (var r = 0; r < game.size && black == null; r++) {
        for (var c = 0; c < game.size; c++) {
          if (game.isBlack((r, c))) {
            black = (r, c);
            break;
          }
        }
      }

      expect(black, isNotNull, reason: 'this puzzle should have black cells');
      expect(game.moveTo(black!), isFalse);
      expect(game.cursor, before);
    });

    test('out-of-bounds cells cannot be selected', () {
      final game = CrosswordGame();

      expect(game.moveTo((-1, 0)), isFalse);
      expect(game.moveTo((0, 99)), isFalse);
    });

    test('the current slot follows the cursor and direction', () {
      final game = CrosswordGame(puzzle: kCrosswordPuzzles.first);
      final across = game.acrossSlots.first;
      game.moveTo(across.start);
      if (game.direction != Direction.across) game.toggleDirection();

      expect(game.currentSlot?.answer, across.answer);

      game.toggleDirection();
      expect(game.currentSlot?.direction, Direction.down);
    });
  });

  group('checking', () {
    test('nothing is wrong before checking', () {
      // A wrong letter mid-thought is not an error yet.
      final game = CrosswordGame();
      final start = game.cursor;
      final wrong = game.solutionAt(start) == 'Z' ? 'Y' : 'Z';

      game.enter(wrong);

      expect(game.isWrongAt(start), isFalse);
    });

    test('checking flags a wrong letter', () {
      final game = CrosswordGame();
      final start = game.cursor;
      final wrong = game.solutionAt(start) == 'Z' ? 'Y' : 'Z';

      game.enter(wrong);
      game.check();

      expect(game.isChecked, isTrue);
      expect(game.isWrongAt(start), isTrue);
    });

    test('checking does not flag a correct letter', () {
      final game = CrosswordGame();
      final start = game.cursor;

      game.enter(game.solutionAt(start)!);
      game.check();

      expect(game.isWrongAt(start), isFalse);
    });

    test('checking does not flag an empty cell', () {
      final game = CrosswordGame();
      final start = game.cursor;

      game.check();

      expect(game.isWrongAt(start), isFalse);
    });

    test('typing clears a previous check', () {
      // Otherwise a corrected cell keeps its red mark.
      final game = CrosswordGame();
      game.enter('Z');
      game.check();

      game.enter('A');

      expect(game.isChecked, isFalse);
    });

    test('black squares are never wrong', () {
      final game = CrosswordGame(puzzle: kCrosswordPuzzles.first);
      game.check();

      for (var r = 0; r < game.size; r++) {
        for (var c = 0; c < game.size; c++) {
          if (game.isBlack((r, c))) {
            expect(game.isWrongAt((r, c)), isFalse);
          }
        }
      }
    });
  });

  group('revealing', () {
    test('revealing fills the current slot correctly', () {
      final game = CrosswordGame(puzzle: kCrosswordPuzzles.first);
      final slot = game.acrossSlots.first;
      game.moveTo(slot.start);
      if (game.direction != Direction.across) game.toggleDirection();

      expect(game.revealSlot(), isTrue);

      for (var i = 0; i < slot.cells.length; i++) {
        expect(game.entryAt(slot.cells[i]), slot.answer[i]);
      }
    });

    test('revealing overwrites wrong letters', () {
      final game = CrosswordGame(puzzle: kCrosswordPuzzles.first);
      final slot = game.acrossSlots.first;
      game.moveTo(slot.start);
      if (game.direction != Direction.across) game.toggleDirection();
      game.enter('Z');

      game.moveTo(slot.start);
      game.revealSlot();

      expect(game.entryAt(slot.cells[0]), slot.answer[0]);
    });
  });

  group('solving', () {
    test('filling every cell correctly solves it', () {
      for (final puzzle in kCrosswordPuzzles) {
        final game = CrosswordGame(puzzle: puzzle);

        _solve(game);

        expect(game.isSolved, isTrue, reason: puzzle.name);
        expect(game.filledCount, game.openCount, reason: puzzle.name);
      }
    });

    test('one wrong letter leaves it unsolved', () {
      final game = CrosswordGame();
      _solve(game);

      final start = game.slots.first.start;
      game.moveTo(start);
      game.enter(game.solutionAt(start) == 'Z' ? 'Y' : 'Z');

      expect(game.isSolved, isFalse);
    });

    test('a blank cell leaves it unsolved', () {
      final game = CrosswordGame();
      _solve(game);

      final start = game.slots.first.start;
      game.moveTo(start);
      game.delete();

      expect(game.isSolved, isFalse);
    });
  });

  group('clearing', () {
    test('clear empties the grid', () {
      final game = CrosswordGame();
      _solve(game);

      game.clear();

      expect(game.filledCount, 0);
      expect(game.isSolved, isFalse);
      expect(game.isChecked, isFalse);
    });
  });

  group('every language', () {
    test('has six puzzles whose grids spell their clued answers', () {
      for (final MapEntry(key: lang, value: set)
          in kCrosswordByLanguage.entries) {
        expect(set.length, 6, reason: lang);
        expect(set.map((p) => p.name).toSet().length, 6, reason: lang);
        for (final puzzle in set) {
          final game = CrosswordGame(puzzle: puzzle);
          final declared = puzzle.across.length + puzzle.down.length;
          expect(game.slots.length, declared, reason: '$lang ${puzzle.name}');
          for (final slot in game.slots) {
            final spelled = slot.cells.map(game.solutionAt).join();
            expect(spelled, slot.answer, reason: '$lang ${puzzle.name}');
            expect(slot.clue, isNotEmpty, reason: '$lang ${slot.answer}');
            expect(slot.length, greaterThanOrEqualTo(3));
          }
          // Every open cell is in some answer.
          for (var r = 0; r < game.size; r++) {
            for (var c = 0; c < game.size; c++) {
              if (game.isBlack((r, c))) continue;
              expect(
                game.slots.any((s) => s.contains((r, c))),
                isTrue,
                reason: '$lang ${puzzle.name} ($r,$c)',
              );
            }
          }
        }
      }
    });

    test('every answer can be typed on its keyboard', () {
      for (final MapEntry(key: lang, value: set)
          in kCrosswordByLanguage.entries) {
        final keys = crosswordKeyRows(lang).join();
        for (final puzzle in set) {
          for (final row in puzzle.grid) {
            for (final ch in row.replaceAll('#', '').split('')) {
              expect(keys, contains(ch), reason: '$lang ${puzzle.name} $ch');
            }
          }
        }
      }
    });

    test('a Spanish puzzle is solved by typing its letters, ñ included', () {
      final game = CrosswordGame.atIndex(2, crosswordPuzzles('es'));
      for (var r = 0; r < game.size; r++) {
        for (var c = 0; c < game.size; c++) {
          if (game.isBlack((r, c))) continue;
          game.moveTo((r, c));
          if (game.cursor != (r, c)) game.moveTo((r, c));
          game.enter(game.solutionAt((r, c))!.toLowerCase());
        }
      }
      expect(game.isSolved, isTrue);
      expect(game.puzzle.grid.join(), contains('Ñ'));
    });

    test('Arabic, Hindi and Chinese play the English grids', () {
      for (final lang in ['ar', 'hi', 'zh']) {
        final set = crosswordPuzzles(lang);
        for (var i = 0; i < set.length; i++) {
          expect(set[i].grid, kCrosswordPuzzles[i].grid, reason: lang);
        }
      }
      expect(crosswordPuzzles('xx'), same(kCrosswordPuzzles));
    });

    test('every other language has its own clue for every English answer', () {
      for (final lang in kCrosswordClues.keys) {
        final set = crosswordPuzzles(lang);
        expect(set, hasLength(kCrosswordPuzzles.length), reason: lang);
        expect(kCrosswordClues[lang], hasLength(set.length), reason: lang);
        for (final (i, puzzle) in set.indexed) {
          final english = kCrosswordPuzzles[i];
          expect(puzzle.grid, english.grid, reason: lang);
          final clues = [...puzzle.across, ...puzzle.down];
          expect(
            kCrosswordClues[lang]![i],
            hasLength(clues.length + 1),
            reason: '$lang ${english.name}',
          );
          expect(
            [for (final c in clues) c.answer],
            [
              for (final c in [...english.across, ...english.down]) c.answer,
            ],
            reason: lang,
          );
          for (final clue in clues) {
            expect(
              clue.text.trim(),
              isNotEmpty,
              reason: '$lang ${clue.answer}',
            );
            expect(
              clue.text.toUpperCase().split(RegExp(r'[^A-Z]+')),
              isNot(contains(clue.answer)),
              reason: '$lang gives ${clue.answer} away',
            );
          }
        }
      }
    });
  });
}
