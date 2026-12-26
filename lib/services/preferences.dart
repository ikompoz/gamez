// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'package:shared_preferences/shared_preferences.dart';

/// Every value the app keeps on the device, by name.
///
/// Reads are synchronous from the cache [SharedPreferences] loads at start;
/// writes go to disk in the background.
class Preferences {
  Preferences(this._prefs);

  final SharedPreferences _prefs;

  static Future<Preferences> load() async =>
      Preferences(await SharedPreferences.getInstance());

  String _string(String key, [String fallback = '']) =>
      _prefs.getString(key) ?? fallback;

  // Look

  String get paletteId => _string('look.palette');
  set paletteId(String value) => _prefs.setString('look.palette', value);

  /// light, dark or system; empty while the player has not chosen.
  String get themeMode => _string('look.themeMode');
  set themeMode(String value) => _prefs.setString('look.themeMode', value);

  String get textSize => _string('look.textSize');
  set textSize(String value) => _prefs.setString('look.textSize', value);

  // Language

  /// UI language code; empty to follow the device.
  String get language => _string('app.language');
  set language(String value) => _prefs.setString('app.language', value);

  // Store review

  /// Rounds won or ended with a new record, counted for the review ask.
  int get reviewGoodRounds => _prefs.getInt('review.goodRounds') ?? 0;
  set reviewGoodRounds(int value) => _prefs.setInt('review.goodRounds', value);

  /// When the store's review card was last asked for; null before the first.
  DateTime? get reviewLastAsk => DateTime.tryParse(_string('review.lastAsk'));
  set reviewLastAsk(DateTime? value) =>
      _prefs.setString('review.lastAsk', value?.toIso8601String() ?? '');

  /// The player opened the store page from Settings: never ask again.
  bool get reviewDone => _prefs.getBool('review.done') ?? false;
  set reviewDone(bool value) => _prefs.setBool('review.done', value);

  // Ads

  /// Times the app was started, this one included.
  int get launches => _prefs.getInt('app.launches') ?? 0;
  set launches(int value) => _prefs.setInt('app.launches', value);

  /// Rounds finished since the last full-screen ad.
  int get roundsSinceAd => _prefs.getInt('ads.roundsSinceAd') ?? 0;
  set roundsSinceAd(int value) => _prefs.setInt('ads.roundsSinceAd', value);

  // App update

  /// The version the update prompt was last shown for, and when.
  String get updatePromptedVersion => _string('update.promptedVersion');
  DateTime? get updatePromptedAt =>
      DateTime.tryParse(_string('update.promptedAt'));
  void setUpdatePrompted(String version, DateTime at) {
    _prefs.setString('update.promptedVersion', version);
    _prefs.setString('update.promptedAt', at.toIso8601String());
  }
}
