// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'package:flutter/foundation.dart';

/// How a look draws its cards, tiles and buttons.
enum LookSurfaceStyle {
  /// Translucent fill, blurred backdrop, thin light border, coloured glow.
  glass,

  /// Solid fill with a hairline border and no shadow.
  line,

  /// Solid fill with a thick darker bottom edge that pushes down when pressed.
  toy,

  /// Solid fill with a heavy outline and a hard offset shadow, as in a comic.
  ink,

  /// No box: content separated by printed rules, as on a newspaper page.
  rule,

  /// Solid fill with a soft drop shadow and no border.
  flat,
}

/// The shapes of a look: corner radii, line weights and depth.
@immutable
class LookShape {
  const LookShape({
    required this.surface,
    required this.radiusSmall,
    required this.radiusMedium,
    required this.radiusLarge,
    this.stadiumButtons = false,
    this.borderWidth = 1,
    this.edgeDepth = 0,
    this.blur = 0,
    this.shadowBlur = 0,
    this.tiltDegrees = 0,
  });

  final LookSurfaceStyle surface;

  /// Chips, fields and badges.
  final double radiusSmall;

  /// Buttons and tiles.
  final double radiusMedium;

  /// Cards and sheets.
  final double radiusLarge;

  /// Buttons are fully rounded whatever [radiusMedium] says.
  final bool stadiumButtons;

  /// Thickness of outlines. Zero draws none.
  final double borderWidth;

  /// Height of the hard bottom edge ([LookSurfaceStyle.toy]) or the offset of
  /// the hard shadow ([LookSurfaceStyle.ink]), in logical pixels.
  final double edgeDepth;

  /// Backdrop blur of [LookSurfaceStyle.glass]. Zero draws none.
  final double blur;

  /// Blur radius of soft shadows and glows. Zero draws none.
  final double shadowBlur;

  /// Small rotation some playful looks give to badges and callouts.
  final double tiltDegrees;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LookShape &&
        other.surface == surface &&
        other.radiusSmall == radiusSmall &&
        other.radiusMedium == radiusMedium &&
        other.radiusLarge == radiusLarge &&
        other.stadiumButtons == stadiumButtons &&
        other.borderWidth == borderWidth &&
        other.edgeDepth == edgeDepth &&
        other.blur == blur &&
        other.shadowBlur == shadowBlur &&
        other.tiltDegrees == tiltDegrees;
  }

  @override
  int get hashCode => Object.hash(
    surface,
    radiusSmall,
    radiusMedium,
    radiusLarge,
    stadiumButtons,
    borderWidth,
    edgeDepth,
    blur,
    shadowBlur,
    tiltDegrees,
  );
}
