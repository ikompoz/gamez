/// Pure Simon Says logic — no Flutter dependencies, deterministic when given
/// a seeded [Random].
library;

import 'dart:math';

/// The four pads, in a fixed order.
enum Pad {
  red(label: 'Red'),
  blue(label: 'Blue'),
  green(label: 'Green'),
  yellow(label: 'Yellow');

  final String label;

  const Pad({required this.label});
}

/// What the game is waiting for.
enum SimonPhase {
  /// Before the first round — waiting for the player to start.
  idle,

  /// The sequence is being played back to the player.
  showing,

  /// The player is repeating the sequence.
  input,

  /// The player got one wrong.
  gameOver,
}

/// A Simon Says round: watch a growing sequence, then repeat it.
class SimonGame {
  final Random _random;

  final List<Pad> _sequence = [];
  int _playerIndex = 0;
  SimonPhase _phase = SimonPhase.idle;

  SimonGame({Random? random}) : _random = random ?? Random();

  /// The sequence to repeat, in order.
  List<Pad> get sequence => List.unmodifiable(_sequence);

  SimonPhase get phase => _phase;

  /// How many rounds have been survived — the player's score.
  ///
  /// This is the length of the sequence, so it only grows once a round is
  /// completed cleanly.
  int get level => _sequence.length;

  /// How far through the current sequence the player has got.
  int get playerIndex => _playerIndex;

  /// Pads still to be pressed this round.
  int get remaining => _sequence.length - _playerIndex;

  bool get isGameOver => _phase == SimonPhase.gameOver;

  /// How long each pad lights up during playback.
  ///
  /// Speeds up every five levels so later rounds test recall under pressure,
  /// with a floor so it never becomes unreadable.
  Duration get showDuration =>
      Duration(milliseconds: max(300, 800 - _speedStep * 100));

  /// The gap between two pads during playback.
  Duration get pauseDuration =>
      Duration(milliseconds: max(200, 400 - _speedStep * 50));

  int get _speedStep => level ~/ 5;

  /// Starts the next round: appends one pad and hands control to playback.
  ///
  /// Refused once the game is over, so a stale timer cannot resurrect a lost
  /// game.
  bool startRound() {
    if (_phase == SimonPhase.gameOver) return false;

    _sequence.add(Pad.values[_random.nextInt(Pad.values.length)]);
    _playerIndex = 0;
    _phase = SimonPhase.showing;
    return true;
  }

  /// Called when playback finishes; opens the floor to the player.
  ///
  /// Ignored unless we are still showing, so a playback that was cancelled by
  /// a restart cannot re-enable input on the new game.
  bool finishShowing() {
    if (_phase != SimonPhase.showing) return false;

    _phase = SimonPhase.input;
    return true;
  }

  /// Records a pad press. Returns what it did.
  PressResult press(Pad pad) {
    if (_phase != SimonPhase.input) return PressResult.ignored;

    if (pad != _sequence[_playerIndex]) {
      _phase = SimonPhase.gameOver;
      return PressResult.wrong;
    }

    _playerIndex++;
    if (_playerIndex < _sequence.length) return PressResult.correct;

    // The round is complete — the caller starts the next one after a beat.
    _phase = SimonPhase.showing;
    return PressResult.roundComplete;
  }

  /// Clears the board back to the pre-first-round state.
  void newGame() {
    _sequence.clear();
    _playerIndex = 0;
    _phase = SimonPhase.idle;
  }
}

/// The outcome of a single pad press.
enum PressResult {
  /// Not the player's turn — the press did nothing.
  ignored,

  /// Right pad, sequence not finished yet.
  correct,

  /// Right pad, and that was the last one in the sequence.
  roundComplete,

  /// Wrong pad — the game is over.
  wrong,
}
