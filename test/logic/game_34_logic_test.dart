// Tests for Nim — exercises the REAL implementation from package:gamez.
// See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_34_nim/logic.dart';

/// Can the player to move force a win from [piles]?
///
/// A plain game-tree search, written independently of the nim-sum theory
/// the game uses. This is the oracle the strategy is checked against — it
/// caught two inverted parity rules in the misère endgame that would
/// otherwise have shipped as an AI throwing won games away.
final _memo = <String, bool>{};

bool _winsBySearch(List<int> piles, NimRule rule) {
  final sorted = List.of(piles)..sort();
  final key = '$sorted|$rule';
  final cached = _memo[key];
  if (cached != null) return cached;

  if (piles.every((p) => p == 0)) {
    // Nothing left to take. The previous player took the last object, so
    // under the normal rule they won and the player to move has lost.
    return _memo[key] = false;
  }

  for (var pile = 0; pile < piles.length; pile++) {
    for (var count = 1; count <= piles[pile]; count++) {
      final next = List.of(piles);
      next[pile] -= count;

      if (next.every((p) => p == 0)) {
        // Taking the final object wins under normal, loses under misère.
        if (rule == NimRule.normal) return _memo[key] = true;
      } else if (!_winsBySearch(next, rule)) {
        return _memo[key] = true;
      }
    }
  }
  return _memo[key] = false;
}

/// Plays a whole game with both sides moving optimally.
NimPlayer _playOut(List<int> piles, NimRule rule, NimPlayer first) {
  final game = NimGame.fromPiles(
    piles,
    rule: rule,
    turn: first,
    random: Random(1),
  );

  var guard = 0;
  while (!game.isOver && guard++ < 200) {
    final move = game.bestMove();
    if (move == null) break;
    game.play(move);
  }
  return game.winner!;
}

void main() {
  group('nim-sum', () {
    test('is the XOR of the piles', () {
      expect(NimGame.fromPiles([3, 4, 5]).nimSum, 3 ^ 4 ^ 5);
      expect(NimGame.fromPiles([1, 1]).nimSum, 0);
      expect(NimGame.fromPiles([0, 0, 0]).nimSum, 0);
    });

    test('a balanced position has nim-sum zero', () {
      expect(NimGame.fromPiles([4, 4, 0]).nimSum, 0);
      expect(NimGame.fromPiles([1, 2, 3]).nimSum, 0);
    });
  });

  group('strategy is optimal', () {
    test('isWinningPosition matches an exhaustive search', () {
      // The strategy is nim-sum theory; the oracle is a plain game tree.
      // They must agree on every small position.
      for (final rule in NimRule.values) {
        for (var a = 0; a <= 5; a++) {
          for (var b = 0; b <= 5; b++) {
            for (var c = 0; c <= 5; c++) {
              if (a + b + c == 0) continue;

              final game = NimGame.fromPiles([a, b, c], rule: rule);

              expect(game.isWinningPosition, _winsBySearch([a, b, c], rule),
                  reason: '$rule at [$a,$b,$c]');
            }
          }
        }
      }
    });

    test('bestMove wins from every winning position', () {
      // Knowing a position is won is not the same as finding the move.
      for (final rule in NimRule.values) {
        for (var a = 0; a <= 5; a++) {
          for (var b = 0; b <= 5; b++) {
            for (var c = 0; c <= 5; c++) {
              if (a + b + c == 0) continue;
              if (!_winsBySearch([a, b, c], rule)) continue;

              final game = NimGame.fromPiles(
                [a, b, c],
                rule: rule,
                random: Random(1),
              );
              final move = game.bestMove()!;

              final next = [a, b, c];
              next[move.pile] -= move.count;

              final good = next.every((p) => p == 0)
                  ? rule == NimRule.normal
                  : !_winsBySearch(next, rule);

              expect(good, isTrue, reason: '$rule at [$a,$b,$c] played $move');
            }
          }
        }
      }
    });

    test('the computer never loses from a won position', () {
      // End to end: both sides play their best, and the side that starts
      // winning finishes winning.
      for (final rule in NimRule.values) {
        for (final piles in const [
          [1, 2, 4],
          [3, 4, 5],
          [2, 3, 4],
          [1, 1, 1],
          [5, 5, 3],
        ]) {
          if (!_winsBySearch(piles, rule)) continue;

          expect(_playOut(piles, rule, NimPlayer.computer), NimPlayer.computer,
              reason: '$rule from $piles');
        }
      }
    });

    test('a lost position is lost even with best play', () {
      for (final rule in NimRule.values) {
        for (final piles in const [
          [1, 2, 3],
          [4, 4, 0],
          [2, 2, 0],
        ]) {
          if (_winsBySearch(piles, rule)) continue;

          expect(_playOut(piles, rule, NimPlayer.computer), NimPlayer.human,
              reason: '$rule from $piles');
        }
      }
    });

    test('the normal winning move leaves nim-sum zero', () {
      final game = NimGame.fromPiles([3, 4, 5]);
      expect(game.nimSum, isNot(0));

      final move = game.bestMove()!;
      game.play(move);

      expect(game.nimSum, 0);
    });

    test('misere differs from normal only in the endgame', () {
      // With two or more piles above one object, both rules play alike.
      final normal = NimGame.fromPiles([3, 4, 5], rule: NimRule.normal);
      final misere = NimGame.fromPiles([3, 4, 5], rule: NimRule.misere);

      expect(misere.bestMove(), normal.bestMove());
    });

    test('misere leaves an odd number of single piles', () {
      // The endgame rule: hand the opponent an odd count so they take last.
      final game = NimGame.fromPiles([1, 1, 4], rule: NimRule.misere);

      final move = game.bestMove()!;
      game.play(move);

      final singles = game.piles.where((p) => p == 1).length;
      expect(game.piles.where((p) => p > 1), isEmpty);
      expect(singles.isOdd, isTrue);
    });

    test('a single pile of one is lost under misere', () {
      // The player to move must take it and loses.
      final game = NimGame.fromPiles([0, 0, 1], rule: NimRule.misere);

      expect(game.isWinningPosition, isFalse);
    });

    test('a single pile of one is won under the normal rule', () {
      final game = NimGame.fromPiles([0, 0, 1]);

      expect(game.isWinningPosition, isTrue);
    });
  });

  group('moves', () {
    test('legal moves cover every pile and count', () {
      final game = NimGame.fromPiles([2, 0, 1]);

      expect(game.legalMoves, [
        const NimMove(0, 1),
        const NimMove(0, 2),
        const NimMove(2, 1),
      ]);
    });

    test('a move takes from one pile', () {
      final game = NimGame.fromPiles([3, 4, 5]);

      expect(game.play(const NimMove(1, 2)), isTrue);

      expect(game.piles, [3, 2, 5]);
    });

    test('taking more than a pile holds is refused', () {
      final game = NimGame.fromPiles([3, 4, 5]);

      expect(game.play(const NimMove(0, 4)), isFalse);
      expect(game.piles, [3, 4, 5]);
    });

    test('taking nothing is refused', () {
      final game = NimGame.fromPiles([3, 4, 5]);

      expect(game.play(const NimMove(0, 0)), isFalse);
    });

    test('an out-of-range pile is refused', () {
      final game = NimGame.fromPiles([3, 4, 5]);

      expect(game.play(const NimMove(-1, 1)), isFalse);
      expect(game.play(const NimMove(9, 1)), isFalse);
    });

    test('the turn passes after a move', () {
      final game = NimGame.fromPiles([3, 4, 5]);

      expect(game.turn, NimPlayer.human);
      game.play(const NimMove(0, 1));
      expect(game.turn, NimPlayer.computer);
    });

    test('moves are refused once the game is over', () {
      final game = NimGame.fromPiles([1, 0, 0]);
      game.play(const NimMove(0, 1));

      expect(game.isOver, isTrue);
      expect(game.play(const NimMove(0, 1)), isFalse);
    });
  });

  group('winning', () {
    test('taking the last object wins under the normal rule', () {
      final game = NimGame.fromPiles([1, 0, 0]);

      game.play(const NimMove(0, 1));

      expect(game.winner, NimPlayer.human);
      expect(game.humanWins, 1);
    });

    test('taking the last object loses under misere', () {
      final game = NimGame.fromPiles([1, 0, 0], rule: NimRule.misere);

      game.play(const NimMove(0, 1));

      expect(game.winner, NimPlayer.computer);
      expect(game.humanWins, 0);
    });

    test('a loss clears the win streak', () {
      final lost = NimGame.fromPiles([1, 0, 0], turn: NimPlayer.computer);

      lost.play(const NimMove(0, 1));

      expect(lost.winner, NimPlayer.computer);
      expect(lost.humanWins, 0);
    });

    test('the computer plays only on its turn', () {
      final game = NimGame.fromPiles([3, 4, 5]);

      expect(game.playComputerMove(), isNull, reason: 'it is the human turn');

      game.play(const NimMove(0, 1));

      expect(game.playComputerMove(), isNotNull);
    });

    test('the computer records its last move', () {
      final game = NimGame.fromPiles(
        [3, 4, 5],
        turn: NimPlayer.computer,
        random: Random(1),
      );

      final move = game.playComputerMove();

      expect(game.lastComputerMove, move);
    });
  });

  group('dealing', () {
    test('a fresh game has three piles', () {
      final game = NimGame(random: Random(1));

      expect(game.piles, hasLength(NimGame.pileCount));
      expect(game.piles, everyElement(greaterThan(0)));
    });

    test('a fresh game is not over and the human starts', () {
      final game = NimGame(random: Random(1));

      expect(game.isOver, isFalse);
      expect(game.turn, NimPlayer.human);
      expect(game.total, greaterThan(0));
    });

    test('is deterministic for a given seed', () {
      expect(
        NimGame(random: Random(7)).piles,
        NimGame(random: Random(7)).piles,
      );
    });

    test('different seeds deal different piles', () {
      final seen = <String>{};
      for (var seed = 0; seed < 20; seed++) {
        seen.add(NimGame(random: Random(seed)).piles.toString());
      }

      expect(seen.length, greaterThan(5));
    });

    test('piles cannot be modified through the getter', () {
      final game = NimGame(random: Random(1));

      expect(() => game.piles[0] = 99, throwsUnsupportedError);
    });

    test('newGame deals again and keeps the streak', () {
      final game = NimGame.fromPiles([1, 0, 0]);
      game.play(const NimMove(0, 1));
      expect(game.humanWins, 1);

      game.newGame();

      expect(game.isOver, isFalse);
      expect(game.humanWins, 1,
          reason: 'the streak is the reason to play on');
    });

    test('resetScore clears the streak', () {
      final game = NimGame.fromPiles([1, 0, 0]);
      game.play(const NimMove(0, 1));

      game.resetScore();

      expect(game.humanWins, 0);
    });
  });

  group('rules', () {
    test('both scoring rules are offered', () {
      // The spec asks for the last-object rule to be selectable.
      expect(NimRule.values, hasLength(2));
      for (final rule in NimRule.values) {
        expect(rule.label, isNotEmpty);
        expect(rule.description, isNotEmpty);
      }
    });
  });
}
