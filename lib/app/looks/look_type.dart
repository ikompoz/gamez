// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gamez/app/looks/look_colors.dart';

// Bundled fonts
//
// Fonts are never fetched at run time, and google_fonts throws when it is
// asked for a variant that is not among the app's assets. So every request of
// [LookText] is moved to the nearest weight in these tables.
// test/looks/look_fonts_test.dart checks the tables against the files.

/// The upright weights bundled under `assets/google_fonts/`, per family.
const Map<String, List<int>> kBundledFontWeights = {
  'Nunito': [400, 500, 600, 700, 800, 900],
  'Bangers': [400],
  'Comic Neue': [700],
  'Noto Sans Arabic': [400, 700],
  'Noto Sans SC': [400],
  'Baloo 2': [700, 800],
  'Mukta': [500, 600, 700, 800],
  'Comic Relief': [700],
  'Mali': [700],
  'Fredoka': [700],
  'Noto Sans Armenian': [700],
  'Noto Sans Georgian': [700],
  'Zen Maru Gothic': [700],
  'Jua': [400],
  'Baloo Da 2': [700],
  'Baloo Thambi 2': [700],
  'Baloo Tammudu 2': [700],
  'Baloo Bhai 2': [700],
  'Baloo Tamma 2': [700],
  'Baloo Chettan 2': [700],
  'Baloo Paaji 2': [700],
  'Noto Sans Sinhala': [700],
  'Noto Sans Ethiopic': [700],
  'Noto Sans Khmer': [700],
  'Noto Sans Lao': [700],
  'Noto Sans Myanmar': [700],
};

/// The italic weights bundled, per family. A family that is not here has no
/// italic: the engine slants its upright face instead.
const Map<String, List<int>> kBundledItalicWeights = {
  'Nunito': [400],
};

/// The bundled weight of [family] nearest to [wanted]; of two equally near
/// the heavier. [wanted] itself for a family that is not in the table.
FontWeight bundledWeight(
  String family,
  FontWeight wanted, {
  bool italic = false,
}) {
  final weights = (italic
      ? kBundledItalicWeights
      : kBundledFontWeights)[family];
  if (weights == null || weights.isEmpty) return wanted;
  var best = weights.first;
  for (final weight in weights) {
    final distance = (weight - wanted.value).abs();
    final bestDistance = (best - wanted.value).abs();
    if (distance < bestDistance ||
        (distance == bestDistance && weight > best)) {
      best = weight;
    }
  }
  return FontWeight.values[(best ~/ 100) - 1];
}

/// The typefaces of a look.
///
/// Families are Google Fonts family names ('Bungee', 'Baloo 2'). Every family
/// a look names must be in [kBundledFontWeights], and the weights it names
/// for its own two families must be bundled.
@immutable
class LookType {
  const LookType({
    required this.displayFamily,
    required this.bodyFamily,
    this.numericFamily,
    this.displayWeight = FontWeight.w400,
    this.headingWeight = FontWeight.w700,
    this.bodyWeight = FontWeight.w400,
    this.strongWeight = FontWeight.w700,
    this.displayLetterSpacing = 0,
    this.displayUppercase = false,
    this.displayGlow = false,
    this.contentInBody = false,
    this.sizeScale = 1,
    this.bodyHeight,
    this.displayFallback = const {},
    this.bodyFallback = const {},
    this.displayFallbackWeight,
  });

  /// Brand headings, question and answer text.
  final String displayFamily;

  /// Everything else.
  final String bodyFamily;

  /// Scores and timers. The display family when null.
  final String? numericFamily;

  final FontWeight displayWeight;

  /// Section headings set in the body family.
  final FontWeight headingWeight;
  final FontWeight bodyWeight;

  /// Buttons, chips and emphasised body text.
  final FontWeight strongWeight;

  final double displayLetterSpacing;

  /// Headings are shown in capitals. Callers pass the text through
  /// [LookText.heading] and apply this themselves where they build strings.
  final bool displayUppercase;

  /// Headings carry a soft glow in the primary colour.
  final bool displayGlow;

  /// Question and answer text is set in the body family (with
  /// [strongWeight]) instead of the display family. For looks whose display
  /// face is too decorative to read a full sentence in.
  final bool contentInBody;

  /// Multiplier on every size of this look. Serious looks run a little
  /// larger than playful ones.
  final double sizeScale;

  /// Line height of body text. The font's own when null.
  final double? bodyHeight;

  /// Language code to the family that replaces [displayFamily] for that
  /// language, because the display font has no glyphs for its script. The
  /// whole string then uses one typeface instead of mixing two.
  final Map<String, String> displayFallback;

  /// The same for [bodyFamily].
  final Map<String, String> bodyFallback;

  /// The weight of display text set in a [displayFallback] family.
  ///
  /// A display face with one weight (Titan One, Yatra One, Bangers) names
  /// 400 as [displayWeight], but it looks far heavier than that. A family
  /// that stands in for it would set the text at its 400, or its lightest:
  /// far lighter than the display face. This names the weight that looks as
  /// heavy as the display face. It is moved to the nearest weight the
  /// fallback family has bundled, like every weight. [displayWeight] when
  /// null. A weight the caller passes to [LookText.display] wins.
  ///
  /// Body fallbacks need nothing of the kind: body faces have real weights,
  /// and the fallback gets the same ones.
  final FontWeight? displayFallbackWeight;

  String displayFamilyFor(String? languageCode) =>
      displayFallback[languageCode] ?? displayFamily;

  String bodyFamilyFor(String? languageCode) =>
      bodyFallback[languageCode] ?? bodyFamily;

  String numericFamilyFor(String? languageCode) =>
      numericFamily ?? displayFamilyFor(languageCode);

  /// The weight of display text in [languageCode]: [displayFallbackWeight]
  /// where the language falls back to another family, else [displayWeight].
  FontWeight displayWeightFor(String? languageCode) =>
      displayFallback.containsKey(languageCode)
      ? displayFallbackWeight ?? displayWeight
      : displayWeight;

  /// The weight of scores and timers in [languageCode]. With a
  /// [numericFamily] of its own, which no language replaces, that family is
  /// set at [displayWeight]; otherwise they are display text.
  FontWeight numericWeightFor(String? languageCode) =>
      numericFamily == null ? displayWeightFor(languageCode) : displayWeight;

  /// Every family this look can ask for, for tests that check the bundle.
  Set<String> get families => {
    displayFamily,
    bodyFamily,
    ?numericFamily,
    ...displayFallback.values,
    ...bodyFallback.values,
  };

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LookType &&
        other.displayFamily == displayFamily &&
        other.bodyFamily == bodyFamily &&
        other.numericFamily == numericFamily &&
        other.displayWeight == displayWeight &&
        other.headingWeight == headingWeight &&
        other.bodyWeight == bodyWeight &&
        other.strongWeight == strongWeight &&
        other.displayLetterSpacing == displayLetterSpacing &&
        other.displayUppercase == displayUppercase &&
        other.displayGlow == displayGlow &&
        other.contentInBody == contentInBody &&
        other.sizeScale == sizeScale &&
        other.bodyHeight == bodyHeight &&
        mapEquals(other.displayFallback, displayFallback) &&
        mapEquals(other.bodyFallback, bodyFallback) &&
        other.displayFallbackWeight == displayFallbackWeight;
  }

  @override
  int get hashCode => Object.hash(
    displayFamily,
    bodyFamily,
    numericFamily,
    displayWeight,
    headingWeight,
    bodyWeight,
    strongWeight,
    displayLetterSpacing,
    displayUppercase,
    displayGlow,
    contentInBody,
    sizeScale,
    bodyHeight,
    displayFallbackWeight,
  );
}

/// Text styles of the active look. Get it from `context.look.text`.
///
/// Sizes are the design sizes of the playful looks; [LookType.sizeScale] is
/// applied here, the player's text size is applied by the app as a text
/// scaler, so callers pass plain numbers.
@immutable
class LookText {
  const LookText(this.type, this.colors, this.languageCode);

  final LookType type;
  final LookColors colors;

  /// Language of the surrounding text, to pick a typeface that covers it.
  final String? languageCode;

  /// Brand headings: screen titles, big numbers, the app name.
  TextStyle display(
    double size, {
    Color? color,
    FontWeight? weight,
    double? height,
    double? letterSpacing,
    List<Shadow>? shadows,
  }) {
    final resolved = color ?? colors.ink;
    return _style(
      type.displayFamilyFor(languageCode),
      size: size,
      weight: weight ?? type.displayWeightFor(languageCode),
      color: resolved,
      height: height,
      letterSpacing: letterSpacing ?? type.displayLetterSpacing,
      shadows: shadows ?? glow(resolved),
    );
  }

  /// Question, answer and option text taken from the quiz content.
  TextStyle content(
    double size, {
    Color? color,
    FontWeight? weight,
    double? height,
    double? letterSpacing,
    List<Shadow>? shadows,
  }) {
    return _style(
      type.contentInBody
          ? type.bodyFamilyFor(languageCode)
          : type.displayFamilyFor(languageCode),
      size: size,
      weight:
          weight ??
          (type.contentInBody
              ? type.strongWeight
              : type.displayWeightFor(languageCode)),
      color: color ?? colors.ink,
      height: height,
      letterSpacing: letterSpacing,
      shadows: shadows,
    );
  }

  /// Section headings and card titles, in the body family.
  TextStyle heading(
    double size, {
    Color? color,
    FontWeight? weight,
    double? height,
    double? letterSpacing,
  }) {
    return _style(
      type.bodyFamilyFor(languageCode),
      size: size,
      weight: weight ?? type.headingWeight,
      color: color ?? colors.ink,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  /// Running text.
  TextStyle body(
    double size, {
    Color? color,
    FontWeight? weight,
    double? height,
    FontStyle? fontStyle,
  }) {
    return _style(
      type.bodyFamilyFor(languageCode),
      size: size,
      weight: weight ?? type.bodyWeight,
      color: color ?? colors.ink,
      height: height ?? type.bodyHeight,
      fontStyle: fontStyle,
    );
  }

  /// Buttons, chips and other short labels.
  TextStyle label(
    double size, {
    Color? color,
    FontWeight? weight,
    double? letterSpacing,
    List<Shadow>? shadows,
  }) {
    return _style(
      type.bodyFamilyFor(languageCode),
      size: size,
      weight: weight ?? type.strongWeight,
      color: color ?? colors.ink,
      letterSpacing: letterSpacing,
      shadows: shadows,
    );
  }

  /// Scores, timers and counters.
  TextStyle numeric(
    double size, {
    Color? color,
    FontWeight? weight,
    List<Shadow>? shadows,
  }) {
    return _style(
      type.numericFamilyFor(languageCode),
      size: size,
      weight: weight ?? type.numericWeightFor(languageCode),
      color: color ?? colors.ink,
      fontFeatures: const [FontFeature.tabularFigures()],
      shadows: shadows,
    );
  }

  /// One style of [family], at a weight that is bundled.
  TextStyle _style(
    String family, {
    required double size,
    required FontWeight weight,
    required Color color,
    double? height,
    double? letterSpacing,
    List<Shadow>? shadows,
    FontStyle? fontStyle,
    List<FontFeature>? fontFeatures,
  }) {
    final wantsItalic = fontStyle == FontStyle.italic;
    final hasItalic =
        wantsItalic && (kBundledItalicWeights[family]?.isNotEmpty ?? false);
    final style = GoogleFonts.getFont(
      family,
      fontSize: size * type.sizeScale,
      fontWeight: bundledWeight(family, weight, italic: hasItalic),
      fontStyle: hasItalic ? FontStyle.italic : null,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
      shadows: shadows,
      fontFeatures: fontFeatures,
    );
    // No italic bundled: the engine slants the upright face.
    return wantsItalic && !hasItalic
        ? style.copyWith(fontStyle: FontStyle.italic)
        : style;
  }

  /// The soft glow of a neon heading in [color]. Empty in a look whose
  /// headings do not glow, so it can be passed as `shadows:` in every look.
  List<Shadow> glow(Color color, {double blurRadius = 10}) => type.displayGlow
      ? [Shadow(blurRadius: blurRadius, color: color.withValues(alpha: 0.5))]
      : const [];

  /// [text] in capitals when the look sets its headings that way.
  String headingCase(String text) =>
      type.displayUppercase ? text.toUpperCase() : text;
}
