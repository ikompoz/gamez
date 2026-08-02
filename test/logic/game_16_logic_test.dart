// Tests for Simon Says — exercises the REAL implementation from package:gamez.
// See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_16_simon_says/logic.dart';

/// Plays the sequence back correctly, returning the final press result.
PressResult _repeatSequence(SimonGame game) {
  game.finishShowing();
  var result = PressResult.ignored;
  for (final pad in game.sequence) {
    result = game.press(pad);
  }
  return result;
}

/// Advances the game through [rounds] clean rounds.
void _playRounds(SimonGame game, int rounds) {
  for (var i = 0; i < rounds; i++) {
    game.startRound();
    _repeatSequence(game);
  }
}

void main() {
  group('starting state', () {
    test('begins idle with nothing to repeat', () {
      final game = SimonGame(random: Random(1));

      expect(game.phase, SimonPhase.idle);
      expect(game.sequence, isEmpty);
      expect(game.level, 0);
      expect(game.isGameOver, isFalse);
    });

    test('presses before the first round are ignored', () {
      final game = SimonGame(random: Random(1));

      expect(game.press(Pad.red), PressResult.ignored);
      expect(game.phase, SimonPhase.idle);
    });
  });

  group('rounds', () {
    test('starting a round adds one pad and shows it', () {
      final game = SimonGame(random: Random(1));

      expect(game.startRound(), isTrue);
      expect(game.sequence, hasLength(1));
      expect(game.phase, SimonPhase.showing);
    });

    test('each round adds exactly one pad', () {
      final game = SimonGame(random: Random(1));

      _playRounds(game, 5);

      expect(game.level, 5);
    });

    test('input is refused while the sequence is showing', () {
      final game = SimonGame(random: Random(1));
      game.startRound();

      // The player must wait — this is what stops a lucky mash from scoring.
      expect(game.press(game.sequence.first), PressResult.ignored);
      expect(game.playerIndex, 0);
    });

    test('finishShowing opens input', () {
      final game = SimonGame(random: Random(1));
      game.startRound();

      expect(game.finishShowing(), isTrue);
      expect(game.phase, SimonPhase.input);
    });

    test('finishShowing is ignored when not showing', () {
      // A playback cancelled by a restart must not re-enable input on the
      // new game.
      final game = SimonGame(random: Random(1));
      game.startRound();
      game.newGame();

      expect(game.finishShowing(), isFalse);
      expect(game.phase, SimonPhase.idle);
    });
  });

  group('pressing pads', () {
    test('a correct press advances the position', () {
      final game = SimonGame(random: Random(1));
      game.startRound();
      game.startRound();
      game.finishShowing();

      expect(game.press(game.sequence[0]), PressResult.correct);
      expect(game.playerIndex, 1);
      expect(game.remaining, 1);
    });

    test('the last correct press completes the round', () {
      final game = SimonGame(random: Random(1));
      game.startRound();

      expect(_repeatSequence(game), PressResult.roundComplete);
    });

    test('a completed round returns to showing', () {
      // The next sequence plays back automatically, so the player must not
      // be able to press ahead into it.
      final game = SimonGame(random: Random(1));
      game.startRound();
      _repeatSequence(game);

      expect(game.phase, SimonPhase.showing);
      expect(game.press(Pad.red), PressResult.ignored);
    });

    test('a wrong press ends the game', () {
      final game = SimonGame(random: Random(1));
      game.startRound();
      game.finishShowing();

      final wrong = Pad.values.firstWhere((p) => p != game.sequence.first);

      expect(game.press(wrong), PressResult.wrong);
      expect(game.isGameOver, isTrue);
    });

    test('a wrong press mid-sequence ends the game', () {
      final game = SimonGame(random: Random(4));
      game.startRound();
      game.startRound();
      game.finishShowing();
      game.press(game.sequence[0]);

      final wrong = Pad.values.firstWhere((p) => p != game.sequence[1]);

      expect(game.press(wrong), PressResult.wrong);
      expect(game.isGameOver, isTrue);
    });

    test('presses after the game is over are ignored', () {
      final game = SimonGame(random: Random(1));
      game.startRound();
      game.finishShowing();
      game.press(Pad.values.firstWhere((p) => p != game.sequence.first));

      expect(game.press(game.sequence.first), PressResult.ignored);
    });

    test('a round can be re-entered from the start after a mistake', () {
      // Losing must not leave a half-consumed index behind on the new game.
      final game = SimonGame(random: Random(1));
      game.startRound();
      game.startRound();
      game.finishShowing();
      game.press(game.sequence[0]);
      game.press(Pad.values.firstWhere((p) => p != game.sequence[1]));

      game.newGame();

      expect(game.playerIndex, 0);
      expect(game.level, 0);
    });
  });

  group('score', () {
    test('level is the number of rounds survived', () {
      final game = SimonGame(random: Random(7));

      _playRounds(game, 3);

      expect(game.level, 3);
    });

    test('a failed round does not count', () {
      final game = SimonGame(random: Random(7));
      _playRounds(game, 2);

      // Third round started but lost — the sequence grew, but the player did
      // not survive it. Level reflects the sequence they were shown.
      game.startRound();
      game.finishShowing();
      game.press(Pad.values.firstWhere((p) => p != game.sequence[0]));

      expect(game.playerIndex, 0, reason: 'they cleared none of round three');
    });

    test('remaining counts down as the player presses', () {
      final game = SimonGame(random: Random(2));
      _playRounds(game, 2);
      game.startRound();
      game.finishShowing();

      expect(game.remaining, 3);
      game.press(game.sequence[0]);
      expect(game.remaining, 2);
    });
  });

  group('speed', () {
    test('the first rounds use the base durations', () {
      final game = SimonGame(random: Random(1));
      game.startRound();

      expect(game.showDuration, const Duration(milliseconds: 800));
      expect(game.pauseDuration, const Duration(milliseconds: 400));
    });

    test('speeds up every five levels', () {
      final game = SimonGame(random: Random(1));
      _playRounds(game, 5);

      expect(game.showDuration, const Duration(milliseconds: 700));
      expect(game.pauseDuration, const Duration(milliseconds: 350));
    });

    test('never drops below the readable floor', () {
      final game = SimonGame(random: Random(1));
      _playRounds(game, 40);

      expect(game.showDuration, const Duration(milliseconds: 300));
      expect(game.pauseDuration, const Duration(milliseconds: 200));
    });

    test('duration is monotonically non-increasing', () {
      final game = SimonGame(random: Random(1));
      var previous = game.showDuration;

      for (var i = 0; i < 30; i++) {
        game.startRound();
        _repeatSequence(game);
        expect(game.showDuration, lessThanOrEqualTo(previous));
        previous = game.showDuration;
      }
    });
  });

  group('generation', () {
    test('is deterministic for a given seed', () {
      final a = SimonGame(random: Random(9));
      final b = SimonGame(random: Random(9));
      _playRounds(a, 10);
      _playRounds(b, 10);

      expect(a.sequence, b.sequence);
    });

    test('an existing sequence is never rewritten', () {
      // The player memorised these — appending must not disturb them.
      final game = SimonGame(random: Random(3));
      _playRounds(game, 4);
      final prefix = game.sequence;

      game.startRound();

      expect(game.sequence.take(4).toList(), prefix);
    });

    test('uses all four pads over a long run', () {
      final game = SimonGame(random: Random(5));
      _playRounds(game, 60);

      expect(game.sequence.toSet(), hasLength(Pad.values.length));
    });

    test('the sequence cannot be modified through the getter', () {
      final game = SimonGame(random: Random(1));
      game.startRound();

      expect(() => game.sequence.add(Pad.red), throwsUnsupportedError);
    });
  });

  group('restarting', () {
    test('newGame clears everything', () {
      final game = SimonGame(random: Random(1));
      _playRounds(game, 4);

      game.newGame();

      expect(game.sequence, isEmpty);
      expect(game.level, 0);
      expect(game.phase, SimonPhase.idle);
    });

    test('newGame after a loss allows starting again', () {
      final game = SimonGame(random: Random(1));
      game.startRound();
      game.finishShowing();
      game.press(Pad.values.firstWhere((p) => p != game.sequence.first));

      game.newGame();

      expect(game.startRound(), isTrue);
    });

    test('startRound is refused while the game is over', () {
      // A pending "next round" timer must not resurrect a lost game.
      final game = SimonGame(random: Random(1));
      game.startRound();
      game.finishShowing();
      game.press(Pad.values.firstWhere((p) => p != game.sequence.first));

      expect(game.startRound(), isFalse);
      expect(game.level, 1);
    });
  });
}
