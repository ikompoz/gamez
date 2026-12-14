// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'package:flutter/animation.dart';
import 'package:flutter/foundation.dart';

/// How a look moves. Motion never carries meaning on its own: every state it
/// shows is also shown by colour, icon or text.
@immutable
class LookMotion {
  const LookMotion({
    this.lively = true,
    this.fast = const Duration(milliseconds: 100),
    this.base = const Duration(milliseconds: 250),
    this.slow = const Duration(milliseconds: 500),
    this.enter = Curves.easeOut,
    this.emphasis = Curves.easeOutBack,
    this.pressScale = 0.96,
    this.staggerStep = const Duration(milliseconds: 70),
    this.entrance = true,
    this.confetti = true,
    this.shake = true,
    this.bounce = true,
  });

  /// A calm look for serious players: short fades, nothing that jumps.
  const LookMotion.calm({
    this.fast = const Duration(milliseconds: 100),
    this.base = const Duration(milliseconds: 200),
    this.slow = const Duration(milliseconds: 350),
    this.enter = Curves.easeOut,
    this.emphasis = Curves.easeOut,
    this.pressScale = 0.98,
    this.staggerStep = Duration.zero,
    this.entrance = false,
  }) : lively = false,
       confetti = false,
       shake = false,
       bounce = false;

  /// False for the serious looks.
  final bool lively;

  /// Press feedback.
  final Duration fast;

  /// State changes of one component.
  final Duration base;

  /// Entrances and celebrations.
  final Duration slow;

  final Curve enter;

  /// Curve of moments that should feel rewarding.
  final Curve emphasis;

  /// Scale of a pressed control. One means no scaling.
  final double pressScale;

  /// Delay between the entrances of neighbouring items.
  final Duration staggerStep;

  /// Whether content slides or fades in when a screen opens.
  final bool entrance;

  /// Whether a good result is celebrated with confetti.
  final bool confetti;

  /// Whether a wrong answer shakes.
  final bool shake;

  /// Whether a right answer bounces.
  final bool bounce;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LookMotion &&
        other.lively == lively &&
        other.fast == fast &&
        other.base == base &&
        other.slow == slow &&
        other.enter == enter &&
        other.emphasis == emphasis &&
        other.pressScale == pressScale &&
        other.staggerStep == staggerStep &&
        other.entrance == entrance &&
        other.confetti == confetti &&
        other.shake == shake &&
        other.bounce == bounce;
  }

  @override
  int get hashCode => Object.hash(
    lively,
    fast,
    base,
    slow,
    enter,
    emphasis,
    pressScale,
    staggerStep,
    entrance,
    confetti,
    shake,
    bounce,
  );
}
