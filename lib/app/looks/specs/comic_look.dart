// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'package:flutter/material.dart';
import 'package:gamez/app/looks/app_look.dart';
import 'package:gamez/app/looks/kit/comic/comic_colors.dart';
import 'package:gamez/app/looks/kit/comic/comic_mascot.dart';
import 'package:gamez/app/looks/kit/comic_kit.dart';
import 'package:gamez/app/looks/look_colors.dart';
import 'package:gamez/app/looks/look_motion.dart';
import 'package:gamez/app/looks/look_shape.dart';
import 'package:gamez/app/looks/look_spec.dart';
import 'package:gamez/app/looks/look_type.dart';

// Comic Chaos
//
// A comic book: paper with halftone dots, heavy ink outlines, hard shadows
// down and to the right, sound-effect lettering, bursts and speech bubbles.
// Prototype: docs/poc/comic.html. Its colours are taken from
// build/looks/poc_tokens.md, section "Comic Chaos (`comic`)".
//
// How the prototype's tokens map to roles, in every colour set:
//
//   --bg       background        --panel    surface
//   --dot      backgroundAlt     --panel2   surfaceVariant
//   --line     outline           --text     ink
//   --muted    inkSoft, skipped  --shadow   shadow
//   --red      primary           --blue     secondary
//   --yellow   accent            --green    correct
//   --lt-shadow  glow (the hard shadow under lettering)
//   --blue, --red, --yellow, --green   the answers A to D
//
// `--k` is the text on every bright colour. `--page` is the desk around the
// phone frame of the prototype and has no role in the app.
//
// Where a value differs from the prototype it is named below with its
// reason. The tested pairs are in test/looks/look_contrast_test.dart.

const Color _k = ComicColors.k;
const Color _cream = ComicColors.cream;
const Color _white = Color(0xFFFFFFFF);

/// `--dot`: ink through a halftone screen on paper, cream on a dark page.
const Color _dotLight = Color(0x2416161D);
const Color _dotDark = Color(0x1AFFF6DF);

/// `--green`. Right in dark, and the fourth answer colour in both themes.
const Color _green = Color(0xFF20C05C);

/// The prototype's green has 2.40 to 1 on a white panel, where 3 is asked
/// of a mark that tells right from wrong. This one has 3.36, and 3.05 or
/// more on the paper of every colour set.
const Color _greenOnPaper = Color(0xFF1BA14D);

/// The red the prototype strikes a wrong answer out with, in every colour
/// set. In Pow it is the primary colour too.
const Color _wrong = Color(0xFFFF3B3B);

/// Orange for the last ten seconds: the prototype's own on a dark page,
/// deepened on paper so it reads there.
const Color _warningDark = Color(0xFFFF7A1A);
const Color _warningLight = Color(0xFFEB6300);

/// Scores and trophies on a white panel. The prototype's light star colour
/// (#F2B200) has 1.9 to 1 there, this one 3.4. In dark, gold is the accent
/// of the colour set, as in the prototype.
const Color _goldLight = Color(0xFFB28300);

/// `.sheet-back`: #07070F at 62 percent.
const Color _scrim = Color(0x9E07070F);

// Quiz colours
//
// One flat colour per quiz, in the order of the quizzes' colour index:
// Pick, Sure, Link, Twist, Chain, Match, Head, Taboo. The same in every
// colour set and theme, with the ink on all of them at 4.5 to 1 or more.
// The prototype colours its quizzes blue, red, yellow and green in turn
// (Pow's four); the other four are colours of the other two sets: Jungle's
// orange, Pop Art's purple, pink and cyan. The purple (#7B2FF7) is lighter
// here, where the ink is read as text on it.

const List<Color> _modes = [
  _powBlue,
  _powRed,
  _green,
  _powYellow,
  _jungleOrange,
  Color(0xFF995EF9),
  _popPink,
  _popCyan,
];

const List<Color> _onModes = [_k, _k, _k, _k, _k, _k, _k, _k];

// Pow: red and yellow, the default

const Color _powRed = Color(0xFFFF3B3B);
const Color _powBlue = Color(0xFF2D7FF9);
const Color _powYellow = Color(0xFFFFD60A);
const List<Color> _powAnswers = [_powBlue, _powRed, _powYellow, _green];

const LookColors _powLight = LookColors(
  background: Color(0xFFFFF6DF),
  backgroundAlt: _dotLight,
  surface: _white,
  surfaceVariant: Color(0xFFFFF0B0),
  outline: _k,
  ink: _k,
  inkSoft: Color(0xFF5E5847),
  // A quarter of the way from --muted to the paper.
  inkFaint: Color(0xFF86806D),
  primary: _powRed,
  onPrimary: _k,
  secondary: _powBlue,
  onSecondary: _k,
  accent: _powYellow,
  onAccent: _k,
  correct: _greenOnPaper,
  onCorrect: _k,
  wrong: _wrong,
  onWrong: _k,
  warning: _warningLight,
  gold: _goldLight,
  skipped: Color(0xFF5E5847),
  answers: _powAnswers,
  onAnswer: _k,
  modes: _modes,
  onModes: _onModes,
  shadow: _k,
  glow: _k,
  scrim: _scrim,
);

const LookColors _powDark = LookColors(
  background: Color(0xFF14142B),
  backgroundAlt: _dotDark,
  surface: Color(0xFF1F1F3D),
  surfaceVariant: Color(0xFF2A2A55),
  outline: _cream,
  ink: _cream,
  inkSoft: Color(0xFFBDB9D6),
  // Three tenths of the way from --muted to the page.
  inkFaint: Color(0xFF8A88A3),
  primary: _powRed,
  onPrimary: _k,
  secondary: _powBlue,
  onSecondary: _k,
  accent: _powYellow,
  onAccent: _k,
  correct: _green,
  onCorrect: _k,
  wrong: _wrong,
  onWrong: _k,
  warning: _warningDark,
  gold: _powYellow,
  skipped: Color(0xFFBDB9D6),
  answers: _powAnswers,
  onAnswer: _k,
  modes: _modes,
  onModes: _onModes,
  shadow: Color(0xFF04040C),
  glow: _powRed,
  scrim: _scrim,
);

// Jungle: orange and lime

const Color _jungleOrange = Color(0xFFFF7A1A);

/// The prototype's orange has 2.46 to 1 on the pale green paper of this
/// colour set, where 3 is asked of the brand colour. This one has 3.04. As
/// a fill (the second answer) the orange stays as it is.
const Color _jungleOrangeOnPaper = Color(0xFFEF6400);
const Color _jungleTeal = Color(0xFF0FA3A3);
const Color _jungleLime = Color(0xFFB8F23C);
const List<Color> _jungleAnswers = [
  _jungleTeal,
  _jungleOrange,
  _jungleLime,
  _green,
];

const LookColors _jungleLight = LookColors(
  background: Color(0xFFF4FBE4),
  backgroundAlt: _dotLight,
  surface: _white,
  surfaceVariant: Color(0xFFE4F7A8),
  outline: _k,
  ink: _k,
  inkSoft: Color(0xFF55604A),
  inkFaint: Color(0xFF7D8770),
  primary: _jungleOrangeOnPaper,
  onPrimary: _k,
  secondary: _jungleTeal,
  onSecondary: _k,
  accent: _jungleLime,
  onAccent: _k,
  correct: _greenOnPaper,
  onCorrect: _k,
  wrong: _wrong,
  onWrong: _k,
  warning: _warningLight,
  gold: _goldLight,
  skipped: Color(0xFF55604A),
  answers: _jungleAnswers,
  onAnswer: _k,
  modes: _modes,
  onModes: _onModes,
  shadow: _k,
  glow: _k,
  scrim: _scrim,
);

const LookColors _jungleDark = LookColors(
  background: Color(0xFF10261C),
  backgroundAlt: _dotDark,
  surface: Color(0xFF183828),
  surfaceVariant: Color(0xFF1F4A34),
  outline: _cream,
  ink: _cream,
  inkSoft: Color(0xFFB7D3C2),
  inkFaint: Color(0xFF859F90),
  primary: _jungleOrange,
  onPrimary: _k,
  secondary: _jungleTeal,
  onSecondary: _k,
  accent: _jungleLime,
  onAccent: _k,
  correct: _green,
  onCorrect: _k,
  wrong: _wrong,
  onWrong: _k,
  warning: _warningDark,
  gold: _jungleLime,
  skipped: Color(0xFFB7D3C2),
  answers: _jungleAnswers,
  onAnswer: _k,
  modes: _modes,
  onModes: _onModes,
  shadow: Color(0xFF030A06),
  glow: _jungleOrange,
  scrim: _scrim,
);

// Pop Art: purple and pink

const Color _popPurple = Color(0xFF7B2FF7);
const Color _popCyan = Color(0xFF00B8D9);
const Color _popPink = Color(0xFFFF9EDB);
const List<Color> _popAnswers = [_popCyan, _popPurple, _popPink, _green];

const LookColors _popLight = LookColors(
  background: Color(0xFFFFF0FA),
  backgroundAlt: _dotLight,
  surface: _white,
  surfaceVariant: Color(0xFFFFD3F0),
  outline: _k,
  ink: _k,
  inkSoft: Color(0xFF63506A),
  inkFaint: Color(0xFF8A788E),
  primary: _popPurple,
  onPrimary: _k,
  secondary: _popCyan,
  onSecondary: _k,
  accent: _popPink,
  onAccent: _k,
  correct: _greenOnPaper,
  onCorrect: _k,
  wrong: _wrong,
  onWrong: _k,
  warning: _warningLight,
  gold: _goldLight,
  skipped: Color(0xFF63506A),
  answers: _popAnswers,
  onAnswer: _k,
  modes: _modes,
  onModes: _onModes,
  shadow: _k,
  glow: _k,
  scrim: _scrim,
);

const LookColors _popDark = LookColors(
  background: Color(0xFF1E1030),
  backgroundAlt: _dotDark,
  surface: Color(0xFF2B1845),
  surfaceVariant: Color(0xFF3A2260),
  outline: _cream,
  ink: _cream,
  inkSoft: Color(0xFFC9B9E0),
  inkFaint: Color(0xFF9686AB),
  primary: _popPurple,
  onPrimary: _k,
  secondary: _popCyan,
  onSecondary: _k,
  accent: _popPink,
  onAccent: _k,
  correct: _green,
  onCorrect: _k,
  wrong: _wrong,
  onWrong: _k,
  warning: _warningDark,
  gold: _popPink,
  skipped: Color(0xFFC9B9E0),
  answers: _popAnswers,
  onAnswer: _k,
  modes: _modes,
  onModes: _onModes,
  shadow: Color(0xFF07030F),
  glow: _popPurple,
  scrim: _scrim,
);

/// A colour set with the swatches the Appearance page shows for it: the
/// paper, the main colour and the accent of its light theme.
LookPalette _palette(String id, LookColors light, LookColors dark) {
  return LookPalette(
    id: id,
    light: light,
    dark: dark,
    chips: [light.background, light.primary, light.accent],
  );
}

final LookSpec comicLook = LookSpec(
  id: AppLook.comic,
  family: LookFamily.playful,
  palettes: [
    _palette('pow', _powLight, _powDark),
    _palette('jungle', _jungleLight, _jungleDark),
    _palette('popart', _popLight, _popDark),
  ],
  type: const LookType(
    // Bangers has capitals only, so headings come out in capitals without
    // any change of case. It is far too loud for a whole question: the
    // content is set in the body face.
    displayFamily: 'Bangers',
    // Comic Neue is bundled in bold only; every body weight is that one.
    bodyFamily: 'Comic Neue',
    displayWeight: FontWeight.w400,
    headingWeight: FontWeight.w700,
    bodyWeight: FontWeight.w700,
    strongWeight: FontWeight.w700,
    // No letter spacing here: it would also be put between the letters of
    // the typefaces that stand in for Bangers below, and Arabic letters
    // that are spaced out come apart. The kit spaces its own lettering
    // where Bangers is in use.
    displayLetterSpacing: 0,
    contentInBody: true,
    bodyHeight: 1.25,
    // Bangers covers the Latin letters of every language of the app,
    // Polish, Turkish and Vietnamese included, and no other script.
    // Every other script gets one of the bundled faces below, rounded and
    // heavy where there is one. test/l10n/font_coverage_test.dart checks
    // that each face has the letters of its languages.
    displayFallback: {
      'ru': 'Nunito',
      'ar': 'Noto Sans Arabic',
      'hi': 'Baloo 2',
      'zh': 'Noto Sans SC',
      'am': 'Noto Sans Ethiopic',
      'be': 'Nunito',
      'bg': 'Nunito',
      'bn': 'Baloo Da 2',
      'el': 'Comic Relief',
      'fa': 'Noto Sans Arabic',
      'gu': 'Baloo Bhai 2',
      'he': 'Fredoka',
      'hy': 'Noto Sans Armenian',
      'ja': 'Zen Maru Gothic',
      'ka': 'Noto Sans Georgian',
      'kk': 'Nunito',
      'km': 'Noto Sans Khmer',
      'kn': 'Baloo Tamma 2',
      'ko': 'Jua',
      'ky': 'Nunito',
      'lo': 'Noto Sans Lao',
      'mk': 'Nunito',
      'ml': 'Baloo Chettan 2',
      'mn': 'Nunito',
      'mr': 'Baloo 2',
      'my': 'Noto Sans Myanmar',
      'ne': 'Baloo 2',
      'pa': 'Baloo Paaji 2',
      'si': 'Noto Sans Sinhala',
      'sr': 'Nunito',
      'ta': 'Baloo Thambi 2',
      'te': 'Baloo Tammudu 2',
      'th': 'Mali',
      'uk': 'Nunito',
      'ur': 'Noto Sans Arabic',
    },
    // Bangers is narrow and dark: the face that stands in for it takes its
    // heaviest (Nunito 900, Baloo 2 800, Noto Sans Arabic 700), as the kit's
    // lettering does, not the 400 its one weight would move to. The other
    // Noto faces have only 400.
    displayFallbackWeight: FontWeight.w900,
    // Comic Neue has every Polish letter, but not the Turkish ğ and İ and
    // few of the Vietnamese ones.
    // Nor any Cyrillic: Russian is set in Nunito.
    bodyFallback: {
      'ru': 'Nunito',
      'ar': 'Noto Sans Arabic',
      'hi': 'Mukta',
      'zh': 'Noto Sans SC',
      'am': 'Noto Sans Ethiopic',
      'be': 'Nunito',
      'bg': 'Nunito',
      'bn': 'Baloo Da 2',
      'el': 'Comic Relief',
      'fa': 'Noto Sans Arabic',
      'gu': 'Baloo Bhai 2',
      'he': 'Fredoka',
      'hy': 'Noto Sans Armenian',
      'ja': 'Zen Maru Gothic',
      'ka': 'Noto Sans Georgian',
      'kk': 'Nunito',
      'km': 'Noto Sans Khmer',
      'kn': 'Baloo Tamma 2',
      'ko': 'Jua',
      'ky': 'Nunito',
      'lo': 'Noto Sans Lao',
      'mk': 'Nunito',
      'ml': 'Baloo Chettan 2',
      'mn': 'Nunito',
      'mr': 'Mukta',
      'my': 'Noto Sans Myanmar',
      'ne': 'Mukta',
      'pa': 'Baloo Paaji 2',
      'si': 'Noto Sans Sinhala',
      'sr': 'Nunito',
      'ta': 'Baloo Thambi 2',
      'te': 'Baloo Tammudu 2',
      'th': 'Mali',
      'uk': 'Nunito',
      'ur': 'Noto Sans Arabic',
      // Latin letters Comic Neue lacks: ğ and İ, ơ and ư, ș, ė and ų, ā and ķ.
      'lt': 'Nunito',
      'lv': 'Nunito',
      'ro': 'Nunito',
      'tr': 'Nunito',
      'vi': 'Nunito',
    },
  ),
  shape: const LookShape(
    surface: LookSurfaceStyle.ink,
    // Labels and tags are nearly square, buttons a little rounder than the
    // panels they sit on.
    radiusSmall: 3,
    radiusMedium: 8,
    radiusLarge: 6,
    borderWidth: 3,
    edgeDepth: 5,
    tiltDegrees: -3,
  ),
  motion: const LookMotion(
    fast: Duration(milliseconds: 80),
    base: Duration(milliseconds: 260),
    slow: Duration(milliseconds: 340),
    // The "slam" of the prototype: past its place and back. Kept to
    // moments of emphasis; a bar or a fade must not overshoot.
    emphasis: Cubic(0.2, 1.5, 0.4, 1),
    pressScale: 0.97,
    staggerStep: Duration(milliseconds: 60),
  ),
  kit: const ComicKit(),
  // The prototype opens on paper.
  openingMode: ThemeMode.light,
  soundSet: 'comic',
  homeCardArt: 'assets/images/home_cards/comic',
  mascot: (context, mood, size) => ComicMascot(mood: mood, size: size),
  released: true,
);
