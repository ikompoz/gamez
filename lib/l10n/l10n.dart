// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

export 'app_localizations.dart';

/// Gamez's UI languages, in the order the language picker lists them, with
/// their names in their own language. Every one has an `app_<code>.arb`.
const Map<String, String> kLocaleNativeNames = {
  'en': 'English',
  'es': 'Español',
  'pt': 'Português',
  'fr': 'Français',
  'de': 'Deutsch',
  'it': 'Italiano',
  'ru': 'Русский',
  'ar': 'العربية',
  'hi': 'हिन्दी',
  'id': 'Bahasa Indonesia',
  'zh': '中文',
};

/// A difficulty level's name, from the games' `easy`, `medium` and `hard`
/// enum values.
String levelName(AppLocalizations l, Enum level) => switch (level.name) {
  'easy' => l.commonEasy,
  'medium' => l.commonMedium,
  'hard' => l.commonHard,
  _ => throw ArgumentError.value(level.name, 'level', 'no localized name'),
};

final AppLocalizations _english = lookupAppLocalizations(const Locale('en'));

extension L10nContext on BuildContext {
  /// The app's strings in the current language.
  ///
  /// English where no [AppLocalizations] delegate is installed: a game
  /// pumped on its own in a bare `MaterialApp`, as the widget tests do.
  AppLocalizations get l10n => AppLocalizations.of(this) ?? _english;

  /// The current language code, `en` where none is installed.
  String get languageCode =>
      Localizations.maybeLocaleOf(this)?.languageCode ?? 'en';
}
