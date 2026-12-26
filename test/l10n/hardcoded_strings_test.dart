// Guards CLAUDE.md's localization rule: what the player reads comes from
// lib/l10n/app_<locale>.arb, never from English written into the code.
//
// Every game is localized (docs/L10N_PLAN.md), so no file may hold English
// copy except the few below that do so on purpose.
//
// A literal that is not copy (a key, a symbol, a font name) can be marked
// with a trailing `// l10n-ignore` comment on its line.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'hardcoded_strings.dart';

/// Files that hold English on purpose, and why.
const _english = <String, String>{
  'lib/core/game_registry.dart':
      "the registry keeps each game's English record; players see "
      'lib/l10n/game_texts.dart',
  'lib/core/feedback/feedback.dart':
      'the subject and technical details are read by the developers',
  'lib/l10n/l10n.dart': "each language's own name for itself",
  'lib/main.dart': 'font family names',
  'lib/games/game_21_crossword/puzzles.dart':
      'the English crosswords: their clues are word content',
  'lib/games/game_21_crossword/puzzles_languages.dart':
      "each language's crosswords and clues: word content, not UI copy",
  'lib/games/game_21_crossword/clues_languages.dart':
      "each language's crossword clues: word content, not UI copy",
  'lib/games/game_94_odd_one_out/words_languages.dart':
      "each language's own words: word content, not UI copy",
  'lib/app/looks/look_type.dart': 'font family names',
  'lib/app/looks/specs/comic_look.dart': 'font family names',
};

void main() {
  final root = Directory.current.path;
  final findings = [for (final f in uiFiles(root)) ...scanFile(f, root: root)];

  test('no English in code', () {
    final stray = findings.where((f) => !_english.containsKey(f.file)).toList();
    expect(
      stray,
      isEmpty,
      reason:
          'Put these in lib/l10n/app_en.arb and its translations '
          '(dart run tool/l10n_add.dart), or mark a literal that is not copy '
          'with // l10n-ignore:\n${stray.take(40).join('\n')}'
          "${stray.length > 40 ? '\n…and ${stray.length - 40} more' : ''}",
    );
  });

  test('every file allowed to hold English exists', () {
    for (final file in _english.keys) {
      expect(File(file).existsSync(), isTrue, reason: '$file is gone');
    }
  });
}
