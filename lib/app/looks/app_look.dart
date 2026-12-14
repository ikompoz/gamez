// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.

/// The looks a player can choose between. A look is presentation only: it
/// never changes rules, scoring, timing or content.
enum AppLook { comic }

/// The look every player starts in.
const AppLook kDefaultLook = AppLook.comic;

/// Playful looks have a mascot and lively feedback. Serious looks are calm:
/// no mascot, quiet motion, the explanation is the reward.
enum LookFamily { playful, serious }

/// Text size the player picked. Applied on top of the system text scale.
enum LookTextSize {
  standard(1.0),
  large(1.15),
  larger(1.3);

  const LookTextSize(this.factor);

  /// Multiplier applied to every font size.
  final double factor;

  /// Parses a stored value. Anything unknown is [standard].
  static LookTextSize parse(String? value) {
    for (final size in LookTextSize.values) {
      if (size.name == value) return size;
    }
    return LookTextSize.standard;
  }
}

/// Parses a stored look id. Anything unknown is [fallback].
AppLook parseAppLook(String? value, {AppLook fallback = kDefaultLook}) {
  for (final look in AppLook.values) {
    if (look.name == value) return look;
  }
  return fallback;
}
