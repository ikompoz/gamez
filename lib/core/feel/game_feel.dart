import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../utilities/constants.dart';

/// The Comic Chaos sound set (assets/sounds/comic/, the same files as
/// Quizl's and Thinkletz's).
enum Sfx {
  tap('tap.wav'),
  correct('correct.wav'),
  wrong('wrong.wav'),
  start('start.wav'),
  end('end.wav'),
  victory('victory.wav');

  const Sfx(this.file);
  final String file;
}

/// Game feedback in one place: sounds and haptics the player can turn off,
/// and the "something went wrong" signal that makes a board shake.
///
/// Games call these instead of `HapticFeedback` directly, so the settings
/// apply everywhere and every game uses the same vocabulary:
///
/// * [tick] — a light, routine action: a piece placed, a cell selected.
/// * [tap] — a firmer deliberate action, or a move that was refused.
/// * [success] — something good: a line cleared, a puzzle solved.
/// * [impact] — a heavy hit that is not a mistake (a ship struck).
/// * [error] — a mistake or a loss; the board also shakes.
/// * [win] and [lose] — the end of a game.
abstract final class GameFeel {
  static const String prefsKey = 'settings_haptics';
  static const String soundKey = 'settings_sound';

  static bool _haptics = true;
  static bool _sound = true;

  /// Whether vibration is on. Defaults to on until [load] says otherwise.
  static bool get hapticsEnabled => _haptics;

  /// Whether sounds are on. Defaults to on until [load] says otherwise.
  static bool get soundEnabled => _sound;

  /// Counts errors, so a board can shake each time it changes.
  static final ValueNotifier<int> errors = ValueNotifier<int>(0);

  /// In tests nothing plays; a test can set this to see what would have.
  /// While set, it takes every sound in place of the speaker, in any run
  /// (the marketing films log what the app plays, to put it on the video).
  @visibleForTesting
  static void Function(Sfx sfx)? debugSoundSink;

  /// Reads the saved settings. Call once at start-up.
  static Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _haptics = prefs.getBool(prefsKey) ?? true;
    _sound = prefs.getBool(soundKey) ?? true;
  }

  /// Turns vibration on or off and saves the choice.
  static Future<void> setHaptics(bool on) async {
    _haptics = on;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(prefsKey, on);
  }

  /// Turns sounds on or off and saves the choice.
  static Future<void> setSound(bool on) async {
    _sound = on;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(soundKey, on);
  }

  static void tick() {
    _play(Sfx.tap);
    if (_haptics) HapticFeedback.selectionClick();
  }

  static void tap() {
    _play(Sfx.tap);
    if (_haptics) HapticFeedback.lightImpact();
  }

  static void success() {
    _play(Sfx.correct);
    if (_haptics) HapticFeedback.mediumImpact();
  }

  static void impact() {
    _play(Sfx.correct);
    if (_haptics) HapticFeedback.heavyImpact();
  }

  static void error() {
    _play(Sfx.wrong);
    if (_haptics) HapticFeedback.heavyImpact();
    errors.value++;
  }

  /// A game won: the fanfare.
  static void win() {
    _play(Sfx.victory);
    if (_haptics) HapticFeedback.mediumImpact();
  }

  /// A game lost or over.
  static void lose() {
    _play(Sfx.end);
    if (_haptics) HapticFeedback.heavyImpact();
  }

  /// A new game begins.
  static void start() => _play(Sfx.start);

  // A small pool, so a quick tap does not cut off the sound before it.
  static const int _poolSize = 4;
  static final List<AudioPlayer> _pool = [];
  static int _next = 0;

  static void _play(Sfx sfx) {
    if (!_sound) return;
    final sink = debugSoundSink;
    if (isInTest || sink != null) {
      sink?.call(sfx);
      return;
    }
    try {
      if (_pool.isEmpty) {
        for (var i = 0; i < _poolSize; i++) {
          _pool.add(AudioPlayer()..setReleaseMode(ReleaseMode.stop));
        }
      }
      final player = _pool[_next];
      _next = (_next + 1) % _pool.length;
      unawaited(
        player
            .play(
              AssetSource('sounds/comic/${sfx.file}'),
              mode: PlayerMode.lowLatency,
            )
            .catchError((_) {}),
      );
    } catch (_) {
      // A sound that cannot play must never stop the game.
    }
  }
}
