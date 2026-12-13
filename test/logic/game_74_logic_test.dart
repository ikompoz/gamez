// Logic tests for the peg solitaire engine behind Peg Solitaire (74),
// shared with Hi-Q (75).
//
// The shipped Peg Solitaire had the rules right — orthogonal jumps, one
// peg in the centre to win — but no undo, no end of game (a position with
// no jump left just sat there) and no score. These tests drive the real
// engine: jumping, undoing, the parity invariant that decides which
// puzzles can be solved at all, and a solver for hints.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_74_peg_solitaire/logic.dart';

/// Whether [game] can be finished, by trying every jump with no memory
/// and no pruning. Only for tiny boards.
bool _brute(PegGame game) {
  if (game.isSolved) return true;
  for (final j in game.legalJumps) {
    game.jump(j.$1, j.$3);
    final ok = _brute(game);
    game.undo();
    if (ok) return true;
  }
  return false;
}

void main() {
  group('the English board', () {
    test('has 33 holes, 32 pegs, and the centre empty', () {
      final game = PegGame(kEnglishBoard);

      expect(game.holeCount, 33);
      expect(game.pegCount, 32);
      expect(game.hasPeg(3, 3), isFalse);
      expect(kEnglishBoard.finish, (3, 3));
    });

    test('opens with exactly four jumps, all into the centre', () {
      final jumps = PegGame(kEnglishBoard).legalJumps;

      expect(jumps.length, 4);
      expect(jumps.every((j) => j.$3 == (3, 3)), isTrue);
    });
  });

  group('jumping', () {
    test('a jump moves the peg and removes the one jumped over', () {
      final game = PegGame(kEnglishBoard);

      expect(game.jump((1, 3), (3, 3)), isTrue);
      expect(game.hasPeg(1, 3), isFalse);
      expect(game.hasPeg(2, 3), isFalse);
      expect(game.hasPeg(3, 3), isTrue);
      expect(game.pegCount, 31);
      expect(game.moves, 1);
    });

    test('a jump must be two holes straight, over a peg, into a gap', () {
      final game = PegGame(kEnglishBoard);

      expect(game.jump((2, 2), (3, 3)), isFalse, reason: 'diagonal');
      expect(game.jump((0, 3), (3, 3)), isFalse, reason: 'three away');
      expect(game.jump((3, 1), (3, 3)), isTrue);
      expect(game.jump((3, 0), (3, 2)), isFalse, reason: 'over a gap');
      expect(game.jump((5, 3), (3, 3)), isFalse, reason: 'into a peg');
      expect(game.jump((0, 0), (0, 2)), isFalse, reason: 'no hole');
    });

    test('a peg lists only its own jumps', () {
      final game = PegGame(kEnglishBoard);

      expect(game.jumpsFrom(1, 3).single.$3, (3, 3));
      expect(game.jumpsFrom(0, 3), isEmpty);
    });

    test('undo and reset take jumps back', () {
      final game = PegGame(kEnglishBoard);
      game.jump((1, 3), (3, 3));
      game.jump((2, 1), (2, 3));

      expect(game.undo(), isTrue);
      expect(game.hasPeg(2, 1), isTrue);
      expect(game.moves, 1);

      game.reset();
      expect(game.pegCount, 32);
      expect(game.canUndo, isFalse);
    });
  });

  group('the end of the game', () {
    test('one peg left on the finish hole wins', () {
      final game = PegGame.fromRows(const ['oo_'], finish: (0, 2));

      expect(game.jump((0, 0), (0, 2)), isTrue);
      expect(game.isSolved, isTrue);
      expect(game.isStuck, isTrue);
    });

    test('one peg left elsewhere ends the game unsolved', () {
      final game = PegGame.fromRows(const ['_oo'], finish: (0, 2));

      game.jump((0, 2), (0, 0));
      expect(game.pegCount, 1);
      expect(game.isSolved, isFalse);
      expect(game.isStuck, isTrue);
    });

    test('pegs with no jump left end the game', () {
      // The shipped screen had no end: a stuck position just sat there.
      final game = PegGame.fromRows(const ['o_o'], finish: (0, 1));

      expect(game.isStuck, isTrue);
      expect(game.pegCount, 2);
    });
  });

  group('the parity invariant', () {
    test('no jump ever changes it', () {
      for (var seed = 0; seed < 20; seed++) {
        final random = Random(seed);
        final game = PegGame(kEnglishBoard);
        final start = game.parityAllows;
        while (!game.isStuck) {
          final jumps = game.legalJumps;
          final j = jumps[random.nextInt(jumps.length)];
          game.jump(j.$1, j.$3);
          expect(game.parityAllows, start, reason: 'seed $seed');
        }
      }
    });

    test('the English centre-to-centre puzzle passes it', () {
      expect(PegGame(kEnglishBoard).parityAllows, isTrue);
    });
  });

  group('the solver', () {
    test('solves the English board, and its plan really works', () {
      final game = PegGame(kEnglishBoard);
      final plan = game.solve()!;

      expect(plan.length, 31);
      for (final j in plan) {
        expect(game.jump(j.$1, j.$3), isTrue);
      }
      expect(game.isSolved, isTrue);
    });

    test('agrees with a search that has no shortcuts', () {
      // The solver cuts positions the parity invariant rules out and
      // remembers failures; brute force does neither. On many tiny boards
      // the two must agree, both ways.
      final random = Random(3);
      var checked = 0, solvable = 0;
      for (var trial = 0; trial < 300; trial++) {
        final rows = [
          for (var r = 0; r < 3; r++)
            [
              for (var c = 0; c < 4; c++) random.nextDouble() < 0.55 ? 'o' : '_',
            ].join(),
        ];
        final finish = (random.nextInt(3), random.nextInt(4));
        final game = PegGame.fromRows(rows, finish: finish);
        if (game.pegCount < 2) continue;

        final fast = game.solve() != null;
        final slow = _brute(PegGame.fromRows(rows, finish: finish));
        expect(fast, slow, reason: '${rows.join("/")} → $finish');
        checked++;
        if (slow) solvable++;
      }
      expect(checked, greaterThan(200));
      expect(solvable, greaterThan(5), reason: 'both answers exercised');
    });

    test('an exhausted search says so', () {
      final game = PegGame(kEnglishBoard);

      expect(game.solve(within: Duration.zero), isNull);
      expect(game.lastSearchExhausted, isTrue);
    });
  });

  group('hints', () {
    test('following hints finishes the English board', () {
      final game = PegGame(kEnglishBoard);
      for (var i = 0; i < 40 && !game.isSolved; i++) {
        final (kind, jump) = game.hint();
        expect(kind, PegHint.move);
        game.jump(jump!.$1, jump.$3);
      }

      expect(game.isSolved, isTrue);
      expect(game.hint().$1, PegHint.solved);
    });

    test('a lost position is recognised', () {
      final game = PegGame.fromRows(const ['oo_o'], finish: (0, 3));

      expect(game.hint().$1, PegHint.deadEnd);
    });

    test('a search out of time says so rather than guessing', () {
      final game = PegGame(kEnglishBoard);

      expect(game.hint(within: Duration.zero).$1, PegHint.unknown);
    });
  });
}
