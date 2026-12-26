// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
// Guards the localization invariants from CLAUDE.md (ported from Coursor's
// test of the same name):
//
//   * every key in app_en.arb exists in every other locale file
//   * no locale file carries stray keys the template lacks
//   * @-metadata lives only in the template
//   * placeholders match across locales, so a translation cannot silently drop
//     an interpolated value
//
// A failure here means a string was added without its translations, not that
// the test is wrong.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/l10n/l10n.dart';

const _requiredLocales = [
  'en',
  'es',
  'de',
  'fr',
  'it',
  'pt',
  'ru',
  'ar',
  'hi',
  'id',
  'zh',
  'af',
  'sq',
  'am',
  'hy',
  'bn',
  'eu',
  'be',
  'bg',
  'my',
  'ca',
  'hr',
  'cs',
  'da',
  'nl',
  'et',
  'fil',
  'fi',
  'gl',
  'ka',
  'el',
  'gu',
  'he',
  'hu',
  'is',
  'ja',
  'kn',
  'kk',
  'km',
  'ko',
  'ky',
  'lo',
  'lv',
  'lt',
  'mk',
  'ms',
  'ml',
  'mr',
  'mn',
  'ne',
  'no',
  'fa',
  'pl',
  'pa',
  'ro',
  'rm',
  'sr',
  'si',
  'sk',
  'sl',
  'sw',
  'sv',
  'ta',
  'te',
  'th',
  'tr',
  'uk',
  'ur',
  'vi',
];

/// iOS and Android call Norwegian `nb`; the ARB file is `app_no.arb`.
String _appCode(String platform) => platform == 'nb' ? 'no' : platform;

final _l10nDir = Directory('lib/l10n');

Map<String, dynamic> _load(String locale) {
  final file = File('${_l10nDir.path}/app_$locale.arb');
  if (!file.existsSync()) {
    fail('Missing ARB file for required locale "$locale": ${file.path}');
  }
  return jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
}

Set<String> _messageKeys(Map<String, dynamic> arb) =>
    arb.keys.where((k) => !k.startsWith('@')).toSet();

/// Argument names an ICU message interpolates, e.g. `{count}`.
///
/// Text inside a plural/select branch — the `s` in
/// `{count, plural, =1{} other{s}}` — is literal output, and translations
/// legitimately change it (German uses `n` for "Karteikarten"), so it does
/// not count. A branch opens at odd depth; an argument inside a branch, like
/// `{size}` in `one{{size}×{size}, {count} star}`, opens at even depth again,
/// so arguments are read at every even depth.
Set<String> _placeholders(String message) {
  final names = <String>{};
  var depth = 0;
  var i = 0;
  while (i < message.length) {
    final ch = message[i];
    if (ch == '{') {
      if (depth.isEven) {
        // Read up to the matching '}' or the first ',' — an argument is either
        // `{name}` or `{name, plural, …}`.
        final end = message.indexOf(RegExp(r'[,}]'), i + 1);
        if (end != -1) {
          final name = message.substring(i + 1, end).trim();
          if (RegExp(r'^\w+$').hasMatch(name)) names.add(name);
        }
      }
      depth++;
    } else if (ch == '}') {
      if (depth > 0) depth--;
    }
    i++;
  }
  return names;
}

void main() {
  late Map<String, dynamic> template;
  late Set<String> templateKeys;

  setUpAll(() {
    template = _load('en');
    templateKeys = _messageKeys(template);
  });

  test('the app offers exactly the required locales', () {
    expect(
      kLocaleNativeNames.keys.toSet(),
      _requiredLocales.toSet(),
      reason:
          'the language picker and the ARB files must list the same '
          'languages',
    );
    expect(
      AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet(),
      _requiredLocales.toSet(),
    );
  });

  test('iOS and Android declare the same languages', () {
    final plist = File('ios/Runner/Info.plist').readAsStringSync();
    final ios = RegExp(
      r'<key>CFBundleLocalizations</key>\s*<array>(.*?)</array>',
      dotAll: true,
    ).firstMatch(plist)!.group(1)!;
    expect(
      {
        for (final m in RegExp(r'<string>([\w-]+)</string>').allMatches(ios))
          _appCode(m.group(1)!.split('-').first),
      },
      _requiredLocales.toSet(),
      reason: 'CFBundleLocalizations in ios/Runner/Info.plist',
    );
    final xml = File(
      'android/app/src/main/res/xml/locales_config.xml',
    ).readAsStringSync();
    expect(
      {
        for (final m in RegExp(r'android:name="([\w-]+)"').allMatches(xml))
          _appCode(m.group(1)!),
      },
      _requiredLocales.toSet(),
      reason: 'android/app/src/main/res/xml/locales_config.xml',
    );
  });

  test('every required locale has an ARB file', () {
    for (final locale in _requiredLocales) {
      expect(
        File('${_l10nDir.path}/app_$locale.arb').existsSync(),
        isTrue,
        reason: 'app_$locale.arb is required by CLAUDE.md',
      );
    }
  });

  test('the template defines at least one key', () {
    expect(templateKeys, isNotEmpty);
  });

  group('key parity with app_en.arb', () {
    for (final locale in _requiredLocales.where((l) => l != 'en')) {
      test('app_$locale.arb has no missing keys', () {
        final missing = templateKeys.difference(_messageKeys(_load(locale)));
        expect(
          missing,
          isEmpty,
          reason:
              'app_$locale.arb is missing ${missing.length} key(s): '
              '${(missing.toList()..sort()).take(10).join(', ')}'
              '${missing.length > 10 ? ', …' : ''}',
        );
      });

      test('app_$locale.arb has no extra keys', () {
        final extra = _messageKeys(_load(locale)).difference(templateKeys);
        expect(
          extra,
          isEmpty,
          reason:
              'app_$locale.arb defines key(s) absent from the template: '
              '${(extra.toList()..sort()).join(', ')}',
        );
      });
    }
  });

  group('metadata placement', () {
    for (final locale in _requiredLocales.where((l) => l != 'en')) {
      test('app_$locale.arb carries no @-metadata beyond @@locale', () {
        final stray =
            _load(
                locale,
              ).keys.where((k) => k.startsWith('@') && k != '@@locale').toList()
              ..sort();
        expect(
          stray,
          isEmpty,
          reason:
              'flutter gen-l10n reads metadata only from the template, so '
              'these entries in app_$locale.arb are dead weight: '
              '${stray.join(', ')}',
        );
      });
    }

    test('every locale declares @@locale matching its filename', () {
      for (final locale in _requiredLocales) {
        expect(_load(locale)['@@locale'], locale);
      }
    });
  });

  test('a message with several placeholders lists them in reading order', () {
    // Without the list gen-l10n orders a method's arguments alphabetically:
    // `commonCellAt(row, col)` would swap row and column without a type
    // error. `dart run tool/l10n_add.dart` writes the list.
    final wrong = <String>[];
    for (final key in templateKeys) {
      final source = template[key];
      if (source is! String) continue;
      final names = [
        ...{
          for (final m in RegExp(
            r'(?<![A-Za-z])\{(\w+)\s*[,}]',
          ).allMatches(source))
            m.group(1)!,
        },
      ];
      if (names.length < 2) continue;
      final meta = template['@$key'];
      final listed = meta is Map && meta['placeholders'] is Map
          ? (meta['placeholders'] as Map).keys.toList()
          : const [];
      if (listed.join(',') != names.join(',')) {
        wrong.add(
          '$key: reads ${names.join(', ')}, lists ${listed.join(', ')}',
        );
      }
    }
    expect(wrong, isEmpty, reason: wrong.join('\n'));
  });

  group('placeholder parity', () {
    for (final locale in _requiredLocales.where((l) => l != 'en')) {
      test('app_$locale.arb uses the same placeholders as the template', () {
        final arb = _load(locale);
        final mismatches = <String>[];
        for (final key in templateKeys) {
          final source = template[key];
          final translated = arb[key];
          if (source is! String || translated is! String) continue;
          final expected = _placeholders(source);
          final actual = _placeholders(translated);
          if (expected.difference(actual).isNotEmpty ||
              actual.difference(expected).isNotEmpty) {
            mismatches.add(
              '$key (expected {${expected.join('}, {')}}, '
              'found ${actual.isEmpty ? 'none' : '{${actual.join('}, {')}}'})',
            );
          }
        }
        expect(
          mismatches,
          isEmpty,
          reason:
              'a dropped or renamed placeholder renders as literal text or '
              'throws at runtime:\n  ${mismatches.join('\n  ')}',
        );
      });
    }
  });

  group('value sanity', () {
    for (final locale in _requiredLocales) {
      test('app_$locale.arb has no empty message values', () {
        final arb = _load(locale);
        final empty =
            _messageKeys(arb)
                .where(
                  (k) => arb[k] is String && (arb[k] as String).trim().isEmpty,
                )
                .toList()
              ..sort();
        expect(empty, isEmpty, reason: 'empty strings render as blank UI');
      });
    }
  });
}
