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

/// A difficulty level's name, from the games' `easy`, `medium`, `normal` and
/// `hard` enum values.
String levelName(AppLocalizations l, Enum level) => switch (level.name) {
  'easy' => l.commonEasy,
  'medium' => l.commonMedium,
  'normal' => l.commonNormal,
  'hard' => l.commonHard,
  _ => throw ArgumentError.value(level.name, 'level', 'no localized name'),
};

/// The name of `GameColors.palette[index]`, for screen readers.
String paletteColorName(AppLocalizations l, int index) =>
    switch (index.abs() % 10) {
      0 => l.commonColorBlue,
      1 => l.commonColorYellow,
      2 => l.commonColorGreen,
      3 => l.commonColorRed,
      4 => l.commonColorPurple,
      5 => l.commonColorCyan,
      6 => l.commonColorPink,
      7 => l.commonColorOrange,
      8 => l.commonColorLime,
      _ => l.commonColorNavy,
    };

/// A playing card's rank, 0 for Ace up to 12 for King, as a screen reader
/// says it. Number cards stay digits.
String cardRankName(AppLocalizations l, int rank) => switch (rank) {
  0 => l.commonRankAce,
  10 => l.commonRankJack,
  11 => l.commonRankQueen,
  12 => l.commonRankKing,
  _ => '${rank + 1}',
};

/// A suit, from the card games' `spades`, `hearts`, `diamonds` and `clubs`
/// enum values, in the form [AppLocalizations.commonCardName] and
/// [AppLocalizations.commonFoundation] take.
String cardSuitName(AppLocalizations l, Enum suit) => switch (suit.name) {
  'spades' => l.commonSuitSpades,
  'hearts' => l.commonSuitHearts,
  'diamonds' => l.commonSuitDiamonds,
  'clubs' => l.commonSuitClubs,
  _ => throw ArgumentError.value(suit, 'suit'),
};

/// A card by name, e.g. "Queen of hearts".
String cardName(AppLocalizations l, int rank, Enum suit) =>
    l.commonCardName(cardRankName(l, rank), cardSuitName(l, suit));

/// A screen-reader label built from its parts, joined with the language's
/// list comma ([AppLocalizations.commonCellState]): `joinStates(l,
/// [l.commonCellAt(1, 2), l.commonEmpty])` reads "Row 1, column 2, empty".
String joinStates(AppLocalizations l, List<String> parts) =>
    parts.reduce(l.commonCellState);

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

  /// The direction the current language reads in.
  ///
  /// A board is laid out left to right in every language, so inside one
  /// `Directionality.of` says LTR; text chrome there (a heading, a legend)
  /// wraps itself in this to read the language's way.
  TextDirection get languageDirection =>
      languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr;
}
