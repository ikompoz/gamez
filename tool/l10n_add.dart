// Adds or updates strings in every ARB file at once, so no locale falls
// behind.
//
// Usage: dart run tool/l10n_add.dart path/to/strings.json [--replace]
//
// The input maps each key to its text in every locale, plus optional
// metadata for the template under "@":
//
//   {
//     "g01Objective": {
//       "en": "Merge tiles to make {target}.",
//       "es": "…", "de": "…", "fr": "…", "it": "…", "pt": "…",
//       "ru": "…", "ar": "…", "hi": "…", "id": "…", "zh": "…", and every other app_<code>.arb,
//       "@": {"placeholders": {"target": {"type": "int"}}}
//     }
//   }
//
// Every key needs every locale or nothing is written. A new key is
// appended; an existing key with a different English text is refused
// unless --replace is given (changing the English means re-translating).
// Metadata goes into app_en.arb only. Run `flutter gen-l10n` afterwards.
//
// Every run also lists, in app_en.arb, the placeholders of each message
// that has two or more, in the order the English reads them. Without that
// list gen-l10n orders a method's arguments alphabetically, so
// `commonCellAt(row, col)` would quietly swap row and column.
import 'dart:convert';
import 'dart:io';

/// Every `app_<code>.arb`, English first.
final List<String> locales = [
  'en',
  ...[
    for (final f in Directory('lib/l10n').listSync())
      ?RegExp(r'app_(\w+)\.arb$').firstMatch(f.path)?.group(1),
  ].where((l) => l != 'en').toList()..sort(),
];

void main(List<String> args) {
  final paths = args.where((a) => !a.startsWith('--')).toList();
  final replace = args.contains('--replace');
  if (paths.length != 1) {
    stderr.writeln(
      'usage: dart run tool/l10n_add.dart strings.json [--replace]',
    );
    exit(2);
  }
  final input =
      jsonDecode(File(paths.single).readAsStringSync()) as Map<String, dynamic>;

  final arbs = {
    for (final l in locales)
      l:
          jsonDecode(File('lib/l10n/app_$l.arb').readAsStringSync())
              as Map<String, dynamic>,
  };

  final problems = <String>[];
  for (final MapEntry(:key, :value) in input.entries) {
    if (!RegExp(r'^[a-z][A-Za-z0-9]*$').hasMatch(key)) {
      problems.add('$key: keys are lowerCamelCase');
      continue;
    }
    final texts = value as Map<String, dynamic>;
    final missing = locales.where((l) => texts[l] is! String).toList();
    if (missing.isNotEmpty) {
      problems.add('$key: missing ${missing.join(', ')}');
    }
    final old = arbs['en']![key];
    if (old != null && old != texts['en'] && !replace) {
      problems.add(
        '$key: English differs from app_en.arb ("$old"); '
        'pass --replace to change it',
      );
    }
  }
  if (problems.isNotEmpty) {
    stderr.writeln(problems.join('\n'));
    exit(1);
  }

  for (final MapEntry(:key, :value) in input.entries) {
    final texts = value as Map<String, dynamic>;
    for (final l in locales) {
      arbs[l]![key] = texts[l];
    }
    final meta = texts['@'];
    if (meta != null) arbs['en']!['@$key'] = meta;
  }
  orderPlaceholders(arbs['en']!);

  const encoder = JsonEncoder.withIndent('  ');
  for (final l in locales) {
    File(
      'lib/l10n/app_$l.arb',
    ).writeAsStringSync('${encoder.convert(arbs[l])}\n');
  }
  stdout.writeln('${input.length} key(s) written to ${locales.length} locales');
}

/// A message's placeholder names in the order the text first uses them.
///
/// `{name}` and the selector of `{name, plural, …}` count; the `{…}` after a
/// plural form such as `one{…}` does not.
List<String> placeholderNames(String text) => [
  ...{
    for (final m in RegExp(r'(?<![A-Za-z])\{(\w+)\s*[,}]').allMatches(text))
      m.group(1)!,
  },
];

/// Gives every message with two or more placeholders an ordered
/// `placeholders` entry, keeping what an existing entry says about each.
void orderPlaceholders(Map<String, dynamic> en) {
  final keys = en.keys.where((k) => !k.startsWith('@')).toList();
  for (final key in keys) {
    final value = en[key];
    if (value is! String) continue;
    final names = placeholderNames(value);
    if (names.length < 2) continue;
    final meta = Map<String, dynamic>.from(
      (en['@$key'] as Map<String, dynamic>?) ?? const {},
    );
    final old = (meta['placeholders'] as Map<String, dynamic>?) ?? const {};
    meta['placeholders'] = {for (final n in names) n: old[n] ?? {}};
    en['@$key'] = meta;
  }
}
