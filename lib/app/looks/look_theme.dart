// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:gamez/app/looks/app_look.dart';
import 'package:gamez/app/looks/kit/look_kit.dart';
import 'package:gamez/app/looks/look_colors.dart';
import 'package:gamez/app/looks/look_motion.dart';
import 'package:gamez/app/looks/look_registry.dart';
import 'package:gamez/app/looks/look_shape.dart';
import 'package:gamez/app/looks/look_spec.dart';
import 'package:gamez/app/looks/look_type.dart';
import 'package:gamez/app/theme/theme_notifier.dart';

/// The active look, resolved for one brightness. Get it from `context.look`.
@immutable
class LookData {
  const LookData({
    required this.spec,
    required this.palette,
    required this.brightness,
    this.textSize = LookTextSize.standard,
    this.languageCode,
  });

  final LookSpec spec;
  final LookPalette palette;
  final Brightness brightness;
  final LookTextSize textSize;

  /// Language of the surrounding text, to pick typefaces that cover it.
  final String? languageCode;

  AppLook get id => spec.id;
  LookFamily get family => spec.family;
  bool get isSerious => spec.family == LookFamily.serious;
  bool get isDark => brightness == Brightness.dark;

  LookColors get colors => palette.of(brightness);
  LookType get type => spec.type;
  LookShape get shape => spec.shape;
  LookMotion get motion => spec.motion;
  LookKit get kit => spec.kit;

  /// Text styles in the look's typefaces and colours.
  LookText get text => LookText(spec.type, colors, languageCode);

  BorderRadius get radiusSmall => BorderRadius.circular(shape.radiusSmall);
  BorderRadius get radiusMedium => BorderRadius.circular(shape.radiusMedium);
  BorderRadius get radiusLarge => BorderRadius.circular(shape.radiusLarge);
}

/// Marks a Material theme with the look and colour set it was built for, so
/// two themes of different looks are never equal and every widget that reads
/// the theme rebuilds when the player switches.
@immutable
class LookThemeTag extends ThemeExtension<LookThemeTag> {
  const LookThemeTag({required this.look, required this.paletteId});

  final AppLook look;
  final String paletteId;

  @override
  LookThemeTag copyWith({AppLook? look, String? paletteId}) => LookThemeTag(
    look: look ?? this.look,
    paletteId: paletteId ?? this.paletteId,
  );

  @override
  LookThemeTag lerp(LookThemeTag? other, double t) =>
      t < 0.5 || other == null ? this : other;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LookThemeTag &&
        other.look == look &&
        other.paletteId == paletteId;
  }

  @override
  int get hashCode => Object.hash(look, paletteId);
}

extension LookContext on BuildContext {
  /// The active look for the brightness of the surrounding theme.
  ///
  /// It reads the [ThemeNotifier] above and the theme, and needs nothing else
  /// in the tree. Reading the theme makes the caller rebuild when the look,
  /// the colour set or the mode changes.
  ///
  /// The app always has a [ThemeNotifier] above every screen. A widget pumped
  /// on its own in a test may have none; it then gets the default look in its
  /// default colour set, so such a test needs no set-up for looks.
  LookData get look {
    final brightness = Theme.of(this).brightness;
    final languageCode = Localizations.maybeLocaleOf(this)?.languageCode;
    final notifier = read<ThemeNotifier?>();
    if (notifier != null) {
      return notifier.lookData(brightness, languageCode: languageCode);
    }
    final spec = LookRegistry.of(kDefaultLook);
    return LookData(
      spec: spec,
      palette: spec.defaultPalette,
      brightness: brightness,
      languageCode: languageCode,
    );
  }
}
