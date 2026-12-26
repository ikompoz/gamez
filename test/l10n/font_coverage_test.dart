// Every letter of a language's strings, words and clues is in the bundled faces that
// language is set in. A letter that is missing is drawn in the phone's own
// font, in the middle of a word.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/app/looks/look_type.dart';
import 'package:gamez/app/looks/specs/comic_look.dart';
import 'package:gamez/games/game_21_crossword/puzzles_languages.dart';
import 'package:gamez/games/game_41_mahjong_solitaire/layout.dart';
import 'package:gamez/games/game_94_odd_one_out/words.dart';
import 'package:gamez/l10n/l10n.dart';

const _weightNames = {
  400: 'Regular',
  500: 'Medium',
  600: 'SemiBold',
  700: 'Bold',
  800: 'ExtraBold',
  900: 'Black',
};

/// The characters of a TrueType file, from its Unicode `cmap` (formats 4
/// and 12).
Set<int> _characters(File file) {
  final d = ByteData.sublistView(file.readAsBytesSync());
  final chars = <int>{};
  for (var t = 0; t < d.getUint16(4); t++) {
    final entry = 12 + t * 16;
    if (d.getUint32(entry) != 0x636D6170) continue; // 'cmap'
    final cmap = d.getUint32(entry + 8);
    for (var s = 0; s < d.getUint16(cmap + 2); s++) {
      final at = cmap + d.getUint32(cmap + 4 + s * 8 + 4);
      final format = d.getUint16(at);
      if (format == 12) {
        for (var g = 0; g < d.getUint32(at + 12); g++) {
          final from = d.getUint32(at + 16 + g * 12);
          final to = d.getUint32(at + 20 + g * 12);
          for (var c = from; c <= to; c++) {
            chars.add(c);
          }
        }
      } else if (format == 4) {
        final segments = d.getUint16(at + 6) ~/ 2;
        final ends = at + 14;
        final starts = ends + segments * 2 + 2;
        final offsets = starts + segments * 4;
        for (var g = 0; g < segments; g++) {
          final start = d.getUint16(starts + g * 2);
          final end = d.getUint16(ends + g * 2);
          final delta = d.getUint16(starts + segments * 2 + g * 2);
          final offset = d.getUint16(offsets + g * 2);
          for (var c = start; c <= end && c != 0xFFFF; c++) {
            final glyph = offset == 0
                ? (c + delta) & 0xFFFF
                : d.getUint16(offsets + g * 2 + offset + (c - start) * 2);
            if (glyph != 0) chars.add(c);
          }
        }
      }
    }
  }
  return chars;
}

void main() {
  final faces = <String, Set<int>>{};
  Set<int> charactersOf(String family) => faces.putIfAbsent(family, () {
    final weight = kBundledFontWeights[family]!.last;
    final name = family.replaceAll(' ', '');
    return _characters(
      File('assets/google_fonts/$name-${_weightNames[weight]}.ttf'),
    );
  });

  final letter = RegExp(r'[\p{L}\p{M}]', unicode: true);
  // A Latin letter in another script (BFS, Gamez) may come from any font.
  final latin = RegExp(r'\p{Script=Latin}', unicode: true);

  for (final code in kLocaleNativeNames.keys) {
    test('$code: the bundled faces have every letter', () {
      final arb =
          jsonDecode(File('lib/l10n/app_$code.arb').readAsStringSync())
              as Map<String, dynamic>;
      final text = [
        kLocaleNativeNames[code]!,
        for (final e in arb.entries)
          if (!e.key.startsWith('@')) e.value as String,
        for (final words in oddWordGroups(code).values) ...words,
        for (final puzzle in crosswordPuzzles(code)) ...[
          puzzle.name,
          for (final clue in [...puzzle.across, ...puzzle.down]) clue.text,
        ],
      ].join().replaceAll('ⁿ', ''); // 2ⁿ−1 is maths, not a word
      final latinLanguage = latin.hasMatch(kLocaleNativeNames[code]!);
      final wanted = {
        for (final c in text.runes)
          if (letter.hasMatch(String.fromCharCode(c)) &&
              (latinLanguage || !latin.hasMatch(String.fromCharCode(c))))
            c,
      };
      for (final family in {
        comicLook.type.bodyFamilyFor(code),
        comicLook.type.displayFamilyFor(code),
      }) {
        final missing = wanted.difference(charactersOf(family));
        expect(
          missing.map(String.fromCharCode).join(' '),
          isEmpty,
          reason: '$family lacks letters of $code',
        );
      }
    });
  }

  // Their fonts are cut down by tool/subset_fonts.py; whole, both have these.
  for (final code in ['zh', 'ja']) {
    test('$code: the cut-down face has every Mahjong tile', () {
      final face = charactersOf(comicLook.type.bodyFamilyFor(code));
      expect([
        for (final kind in kMahjongKinds)
          if (!kind.symbol.runes.every(face.contains)) kind.symbol,
      ], isEmpty);
    });
  }
}
