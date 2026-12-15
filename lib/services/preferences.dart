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
}
