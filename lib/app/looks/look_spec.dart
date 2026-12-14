// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'package:flutter/material.dart';
import 'package:gamez/app/looks/app_look.dart';
import 'package:gamez/app/looks/kit/look_kit.dart';
import 'package:gamez/app/looks/look_colors.dart';
import 'package:gamez/app/looks/look_motion.dart';
import 'package:gamez/app/looks/look_shape.dart';
import 'package:gamez/app/looks/look_type.dart';

/// Builds the character of a look in a mood, inside a square of [size].
typedef LookMascotBuilder =
    Widget Function(BuildContext context, LookMascotMood mood, double size);

/// One colour set of a look: its colours in light and in dark.
@immutable
class LookPalette {
  const LookPalette({
    required this.id,
    required this.light,
    required this.dark,
    required this.chips,
  });

  /// Stored in preferences. Unique within its look, never renamed.
  final String id;
  final LookColors light;
  final LookColors dark;

  /// Two or three colours that stand for this set in the Appearance page.
  final List<Color> chips;

  LookColors of(Brightness brightness) =>
      brightness == Brightness.dark ? dark : light;
}

/// Everything that makes up one look. Data only: a look holds no state and
/// knows nothing about games, services or the network.
@immutable
class LookSpec {
  const LookSpec({
    required this.id,
    required this.family,
    required this.palettes,
    required this.type,
    required this.shape,
    required this.motion,
    required this.kit,
    this.openingMode = ThemeMode.system,
    this.soundSet = '',
    this.mascot,
    this.released = false,
    this.legacyTheme = false,
    this.homeCardArt = '',
  });

  final AppLook id;
  final LookFamily family;

  /// The colour sets of the look. The first is its default.
  final List<LookPalette> palettes;
  final LookType type;
  final LookShape shape;
  final LookMotion motion;
  final LookKit kit;

  /// The theme mode the look opens in until the player picks one.
  final ThemeMode openingMode;

  /// Folder of the look's own sounds. Empty uses the app's sounds.
  final String soundSet;

  /// The character of the look. Null for looks without one.
  final LookMascotBuilder? mascot;

  /// False while the look is being built. Such a look is offered in debug
  /// builds only.
  final bool released;

  /// The Material theme of this look is still built the way it was before
  /// looks existed. Only the first look uses this, until it is redrawn.
  final bool legacyTheme;

  /// Asset folder of the look's pictures for the Home cards, one
  /// `<quiz>.webp` per quiz (pick, sure, link, twist, chain, match, head,
  /// taboo). Empty draws the posters of lib/widgets/home_card_poster.dart.
  final String homeCardArt;

  LookPalette get defaultPalette => palettes.first;

  bool hasPalette(String? id) => palettes.any((palette) => palette.id == id);

  /// The colour set with [id], or the default one when there is none.
  LookPalette palette(String? id) {
    for (final palette in palettes) {
      if (palette.id == id) return palette;
    }
    return palettes.first;
  }
}
