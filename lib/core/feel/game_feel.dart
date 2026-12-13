import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Game feedback in one place: haptics the player can turn off, and the
/// "something went wrong" signal that makes a board shake.
///
/// Games call these instead of `HapticFeedback` directly, so the setting
/// applies everywhere and every game uses the same vocabulary:
///
/// * [tick] — a light, routine action: a piece placed, a cell selected.
/// * [tap] — a firmer deliberate action, or a move that was refused.
/// * [success] — something good: a line cleared, a puzzle solved.
/// * [impact] — a heavy hit that is not a mistake (a ship struck).
/// * [error] — a mistake or a loss; the board also shakes.
abstract final class GameFeel {
  static const String prefsKey = 'settings_haptics';

  static bool _haptics = true;

  /// Whether vibration is on. Defaults to on until [load] says otherwise.
  static bool get hapticsEnabled => _haptics;

  /// Counts errors, so a board can shake each time it changes.
  static final ValueNotifier<int> errors = ValueNotifier<int>(0);

  /// Reads the saved setting. Call once at start-up.
  static Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _haptics = prefs.getBool(prefsKey) ?? true;
  }

  /// Turns vibration on or off and saves the choice.
  static Future<void> setHaptics(bool on) async {
    _haptics = on;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(prefsKey, on);
  }

  static void tick() {
    if (_haptics) HapticFeedback.selectionClick();
  }

  static void tap() {
    if (_haptics) HapticFeedback.lightImpact();
  }

  static void success() {
    if (_haptics) HapticFeedback.mediumImpact();
  }

  static void impact() {
    if (_haptics) HapticFeedback.heavyImpact();
  }

  static void error() {
    if (_haptics) HapticFeedback.heavyImpact();
    errors.value++;
  }
}
