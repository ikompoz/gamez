// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'package:flutter/cupertino.dart' show CupertinoLocalizations;
import 'package:flutter/material.dart' show MaterialLocalizations;
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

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
  // The rest by their English names.
  'af': 'Afrikaans',
  'sq': 'Shqip',
  'am': 'አማርኛ',
  'hy': 'Հայերեն',
  'bn': 'বাংলা',
  'eu': 'Euskara',
  'be': 'Беларуская',
  'bg': 'Български',
  'my': 'မြန်မာ',
  'ca': 'Català',
  'hr': 'Hrvatski',
  'cs': 'Čeština',
  'da': 'Dansk',
  'nl': 'Nederlands',
  'et': 'Eesti',
  'fil': 'Filipino',
  'fi': 'Suomi',
  'gl': 'Galego',
  'ka': 'ქართული',
  'el': 'Ελληνικά',
  'gu': 'ગુજરાતી',
  'he': 'עברית',
  'hu': 'Magyar',
  'is': 'Íslenska',
  'ja': '日本語',
  'kn': 'ಕನ್ನಡ',
  'kk': 'Қазақша',
  'km': 'ខ្មែរ',
  'ko': '한국어',
  'ky': 'Кыргызча',
  'lo': 'ລາວ',
  'lv': 'Latviešu',
  'lt': 'Lietuvių',
  'mk': 'Македонски',
  'ms': 'Bahasa Melayu',
  'ml': 'മലയാളം',
  'mr': 'मराठी',
  'mn': 'Монгол',
  'ne': 'नेपाली',
  'no': 'Norsk',
  'fa': 'فارسی',
  'pl': 'Polski',
  'pa': 'ਪੰਜਾਬੀ',
  'ro': 'Română',
  'rm': 'Rumantsch',
  'sr': 'Српски',
  'si': 'සිංහල',
  'sk': 'Slovenčina',
  'sl': 'Slovenščina',
  'sw': 'Kiswahili',
  'sv': 'Svenska',
  'ta': 'தமிழ்',
  'te': 'తెలుగు',
  'th': 'ไทย',
  'tr': 'Türkçe',
  'uk': 'Українська',
  'ur': 'اردو',
  'vi': 'Tiếng Việt',
};

/// The languages that read right to left.
const Set<String> kRightToLeftLanguages = {'ar', 'fa', 'he', 'ur'};

/// The app's language for a device that lists [preferred], best first.
///
/// Phones call Norwegian `nb` (Bokmål) or `nn` (Nynorsk); the app's file is
/// `no`. Everything else is Flutter's own matching.
Locale resolveAppLocale(List<Locale>? preferred, Iterable<Locale> supported) =>
    basicLocaleListResolution([
      for (final l in preferred ?? const <Locale>[])
        l.languageCode == 'nb' || l.languageCode == 'nn'
            ? const Locale('no')
            : l,
    ], supported);

/// The app's strings and Flutter's own (Back, Copy, Paste…).
///
/// Flutter has none in Romansh: there they come in German, which every
/// Romansh speaker reads.
const List<LocalizationsDelegate<dynamic>> kLocalizationsDelegates = [
  ...AppLocalizations.localizationsDelegates,
  _GermanWhereMissing<MaterialLocalizations>(
    GlobalMaterialLocalizations.delegate,
  ),
  _GermanWhereMissing<CupertinoLocalizations>(
    GlobalCupertinoLocalizations.delegate,
  ),
  _GermanWhereMissing<WidgetsLocalizations>(
    GlobalWidgetsLocalizations.delegate,
  ),
];

class _GermanWhereMissing<T> extends LocalizationsDelegate<T> {
  const _GermanWhereMissing(this.inner);

  final LocalizationsDelegate<T> inner;

  @override
  bool isSupported(Locale locale) => !inner.isSupported(locale);

  @override
  Future<T> load(Locale locale) => inner.load(const Locale('de'));

  @override
  bool shouldReload(_GermanWhereMissing<T> old) => false;
}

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

/// Languages whose letters join up in a word: letter spacing pulls them
/// apart.
const Set<String> _joinedLetters = {
  'ar', 'fa', 'ur', 'hi', 'mr', 'ne', 'bn', 'pa', //
};

/// [text] in capitals, as [languageCode] writes them: Turkish keeps the dot
/// of its i, and Greek drops its accents. Unchanged in a script without
/// capitals.
String capitalsIn(String languageCode, String text) => switch (languageCode) {
  'tr' => text.replaceAll('i', 'İ').toUpperCase(),
  'el' => text.toUpperCase().replaceAllMapped(
    RegExp('[ΆΈΉΊΌΎΏΐΰ]'),
    (m) => const {
      'Ά': 'Α', 'Έ': 'Ε', 'Ή': 'Η', 'Ί': 'Ι', 'Ό': 'Ο', //
      'Ύ': 'Υ', 'Ώ': 'Ω', 'ΐ': 'Ϊ', 'ΰ': 'Ϋ',
    }[m[0]]!,
  ),
  _ => text.toUpperCase(),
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

  /// [text] in the current language's capitals ([capitalsIn]).
  String capitals(String text) => capitalsIn(languageCode, text);

  /// [spacing] between letters, or none where the letters of a word join up.
  double letterSpacing(double spacing) =>
      _joinedLetters.contains(languageCode) ? 0 : spacing;

  /// The direction the current language reads in.
  ///
  /// A board is laid out left to right in every language, so inside one
  /// `Directionality.of` says LTR; text chrome there (a heading, a legend)
  /// wraps itself in this to read the language's way.
  TextDirection get languageDirection =>
      kRightToLeftLanguages.contains(languageCode)
      ? TextDirection.rtl
      : TextDirection.ltr;
}
