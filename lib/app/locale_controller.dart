// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'package:flutter/widgets.dart';

import '../l10n/l10n.dart';
import '../services/preferences.dart';

/// The UI language: the player's pick, or the device's when empty.
class LocaleController extends ChangeNotifier {
  LocaleController(Preferences preferences)
    : _preferences = preferences,
      _code = kLocaleNativeNames.containsKey(preferences.language)
          ? preferences.language
          : '';

  /// A controller that stores nothing, for tests.
  LocaleController.memory([this._code = '']) : _preferences = null;

  final Preferences? _preferences;
  String _code;

  /// Language code, empty to follow the device.
  String get code => _code;

  Locale? get locale => _code.isEmpty ? null : Locale(_code);

  void set(String code) {
    if (code == _code) return;
    _code = code;
    _preferences?.language = code;
    notifyListeners();
  }
}
