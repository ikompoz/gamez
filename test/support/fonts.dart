// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'dart:convert';

import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';

// The app's real typefaces for tests that measure or picture whole screens.
//
// A widget test draws text in a test font whose every glyph is a square as
// wide as the font size, about twice as wide as real text. A screen that fits
// on a phone then overflows in the test, and a picture of it shows boxes.
//
// The app asks for its typefaces through google_fonts, which names every
// bundled file by itself: family, underscore, variant, for example
// 'Nunito_regular', 'Nunito_800' or 'SourceSerif4_600italic'. It loads the
// file the first time a style asks for it, and that load does not finish
// while a test body runs (a test only reaches the engine between tests or
// inside `runAsync`). So the first test of a file would measure boxes and
// later ones real text.
//
// [loadBundledFontsForTest] removes that: called in `setUpAll`, it loads
// every file under `assets/google_fonts/` under the name google_fonts gives
// it, and the icon fonts of the font manifest, before the first test starts.

/// The family name google_fonts uses for a bundled font file, or null if
/// [asset] is not one of the app's bundled typefaces.
String? googleFontsFamilyOf(String asset) {
  const folder = 'assets/google_fonts/';
  if (!asset.startsWith(folder) || !asset.endsWith('.ttf')) return null;
  final name = asset.substring(folder.length, asset.length - '.ttf'.length);
  final dash = name.lastIndexOf('-');
  if (dash <= 0) return null;
  final family = name.substring(0, dash);
  var style = name.substring(dash + 1);
  final italic = style.endsWith('Italic');
  if (italic) style = style.substring(0, style.length - 'Italic'.length);
  const weights = <String, int>{
    'Thin': 100,
    'ExtraLight': 200,
    'Light': 300,
    '': 400,
    'Regular': 400,
    'Medium': 500,
    'SemiBold': 600,
    'Bold': 700,
    'ExtraBold': 800,
    'Black': 900,
  };
  final weight = weights[style];
  if (weight == null) return null;
  final variant = weight == 400
      ? (italic ? 'italic' : 'regular')
      : '$weight${italic ? 'italic' : ''}';
  return '${family}_$variant';
}

bool _loaded = false;

/// Loads the bundled typefaces and icon fonts under the names the app asks
/// for. Call it in `setUpAll`, after the test binding is initialized. Throws
/// if real glyphs are not in use afterwards.
Future<void> loadBundledFontsForTest() async {
  if (_loaded) return;

  // The icon fonts.
  final fontManifest =
      jsonDecode(await rootBundle.loadString('FontManifest.json'))
          as List<dynamic>;
  for (final entry in fontManifest.cast<Map<String, dynamic>>()) {
    final loader = FontLoader(entry['family'] as String);
    for (final font in (entry['fonts'] as List).cast<Map<String, dynamic>>()) {
      loader.addFont(rootBundle.load(font['asset'] as String));
    }
    await loader.load();
  }

  // The typefaces of the looks.
  final assets = await AssetManifest.loadFromAssetBundle(rootBundle);
  String? plainSans;
  for (final asset in assets.listAssets()) {
    final family = googleFontsFamilyOf(asset);
    if (family == null) continue;
    if (family == 'NotoSans_regular') plainSans = asset;
    final loader = FontLoader(family)..addFont(rootBundle.load(asset));
    await loader.load();
  }

  // Text that names no typeface gets the platform's own (Roboto in a test,
  // which runs as Android). It is not bundled; Noto Sans stands in for it,
  // with close to the same widths.
  if (plainSans != null) {
    final loader = FontLoader('Roboto')..addFont(rootBundle.load(plainSans));
    await loader.load();
  }

  if (!realGlyphsInUse()) {
    throw StateError(
      'The bundled typefaces were loaded but text is still drawn in the test '
      'font. Screens would be measured and pictured with boxes for letters.',
    );
  }
  _loaded = true;
}

/// Whether text in [family] is drawn with its real glyphs. In the test font
/// every letter is equally wide; in a real typeface an "i" is narrower than
/// an "M".
bool realGlyphsInUse({String family = 'Nunito_regular'}) {
  double width(String text) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(fontFamily: family, fontSize: 40),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final result = painter.width;
    painter.dispose();
    return result;
  }

  return width('iiii') < width('MMMM');
}
