// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:gamez/app/looks/kit/look_kit.dart';

// The box every component of the default kit is drawn in.
//
// A component asks the kit for a [LookBoxStyle] (what the box looks like in
// the surface style of the active look) and hands it to [LookBox], which
// draws it. A look that wants one aspect different overrides the kit method
// that returns the style and changes that one field with `copyWith`.

/// How strongly a box shows its marking colour.
enum LookBoxTone {
  /// The plain surface of the look. The marking colour is not shown.
  plain,

  /// The plain surface, edged in the marking colour: its glow, border, edge
  /// or rule.
  edged,

  /// Filled with the marking colour.
  filled,
}

/// What a component asks of `DefaultKit.boxStyle`.
@immutable
class LookBoxRequest {
  const LookBoxRequest({
    required this.radius,
    this.tone = LookBoxTone.plain,
    this.mark,
    this.role = LookSurfaceRole.card,
    this.boxed = false,
    this.selected = false,
    this.depthScale = 1,
    this.blur = false,
  });

  final BorderRadius radius;
  final LookBoxTone tone;

  /// The marking colour. Without one, [tone] is treated as plain; with
  /// [selected] it is the colour of the selection.
  final Color? mark;

  /// The surface role the box plays. Controls take [LookSurfaceRole.card].
  final LookSurfaceRole role;

  /// The component cannot be drawn without an outline of its own: a button,
  /// a key, a chip. Only matters for looks that draw surfaces without a box.
  final bool boxed;

  /// The box is the chosen one of a group.
  final bool selected;

  /// Multiplier on edge depth, hard shadow offset and soft shadow blur.
  /// Small components sit lower than cards.
  final double depthScale;

  /// Blur what is behind the box, in looks whose surfaces do that. Kept for
  /// the few large surfaces of a screen: a backdrop blur is expensive.
  final bool blur;

  LookBoxRequest copyWith({
    BorderRadius? radius,
    LookBoxTone? tone,
    Color? mark,
    LookSurfaceRole? role,
    bool? boxed,
    bool? selected,
    double? depthScale,
    bool? blur,
  }) {
    return LookBoxRequest(
      radius: radius ?? this.radius,
      tone: tone ?? this.tone,
      mark: mark ?? this.mark,
      role: role ?? this.role,
      boxed: boxed ?? this.boxed,
      selected: selected ?? this.selected,
      depthScale: depthScale ?? this.depthScale,
      blur: blur ?? this.blur,
    );
  }
}

/// How one box is drawn: fill, outline, depth and effects.
@immutable
class LookBoxStyle {
  const LookBoxStyle({
    required this.fill,
    this.pressedFill,
    this.radius = BorderRadius.zero,
    this.border,
    this.shadows = const <BoxShadow>[],
    this.clipShadows = false,
    this.blur = 0,
    this.edgeColor,
    this.edgeDepth = 0,
    this.hardShadowColor,
    this.hardShadowOffset = 0,
    this.sunk = false,
  });

  final Color fill;

  /// Fill while the box is held down. The same as [fill] when null.
  final Color? pressedFill;

  /// Ignored when [border] has sides of different weight or colour: such a
  /// box is square.
  final BorderRadius radius;
  final BoxBorder? border;

  /// Soft shadows and glows.
  final List<BoxShadow> shadows;

  /// Paint [shadows] inside the outline of the box only. On a translucent
  /// fill a glow then tints the box instead of surrounding it, which is how
  /// the glass cards of the app have always looked.
  final bool clipShadows;

  /// Sigma of the backdrop blur. Zero adds no blur layer at all.
  final double blur;

  /// The darker slab the face of a toy box sits on.
  final Color? edgeColor;

  /// Height of that slab below the face. It is part of the height of the box.
  final double edgeDepth;

  /// The hard shadow of a comic box, offset down and to the right.
  final Color? hardShadowColor;

  /// Offset of that shadow on both axes. It takes no room in the layout.
  final double hardShadowOffset;

  /// The face rests on its edge or its hard shadow all the time, as if it
  /// were held down: a control that cannot be pressed any further.
  final bool sunk;

  bool get hasEdge => edgeColor != null && edgeDepth > 0;

  bool get hasHardShadow => hardShadowColor != null && hardShadowOffset > 0;

  /// How far the face moves when it is held down: onto its edge, or onto its
  /// hard shadow. One pixel of depth stays visible.
  Offset get pressTravel {
    if (hasEdge) return Offset(0, math.max(0, edgeDepth - 1));
    if (hasHardShadow) {
      final distance = math.max(0.0, hardShadowOffset - 1);
      return Offset(distance, distance);
    }
    return Offset.zero;
  }

  LookBoxStyle copyWith({
    Color? fill,
    Color? pressedFill,
    BorderRadius? radius,
    BoxBorder? border,
    bool clearBorder = false,
    List<BoxShadow>? shadows,
    bool? clipShadows,
    double? blur,
    Color? edgeColor,
    double? edgeDepth,
    Color? hardShadowColor,
    double? hardShadowOffset,
    bool? sunk,
  }) {
    return LookBoxStyle(
      fill: fill ?? this.fill,
      pressedFill: pressedFill ?? this.pressedFill,
      radius: radius ?? this.radius,
      border: clearBorder ? null : border ?? this.border,
      shadows: shadows ?? this.shadows,
      clipShadows: clipShadows ?? this.clipShadows,
      blur: blur ?? this.blur,
      edgeColor: edgeColor ?? this.edgeColor,
      edgeDepth: edgeDepth ?? this.edgeDepth,
      hardShadowColor: hardShadowColor ?? this.hardShadowColor,
      hardShadowOffset: hardShadowOffset ?? this.hardShadowOffset,
      sunk: sunk ?? this.sunk,
    );
  }
}

/// Draws a [LookBoxStyle] around [child].
///
/// While [pressed], the face of a box with depth travels down onto its edge
/// or its hard shadow over [duration].
class LookBox extends StatelessWidget {
  const LookBox({
    super.key,
    required this.style,
    this.pressed = false,
    this.padding = EdgeInsets.zero,
    this.duration = const Duration(milliseconds: 100),
    this.curve = Curves.easeOut,
    this.child,
  });

  final LookBoxStyle style;
  final bool pressed;
  final EdgeInsetsGeometry padding;
  final Duration duration;
  final Curve curve;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final down = pressed || style.sunk;
    if (style.pressTravel == Offset.zero) {
      return _frame(down ? 1 : 0, child);
    }
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(end: down ? 1 : 0),
      duration: duration,
      curve: curve,
      child: child,
      builder: (context, held, child) => _frame(held, child),
    );
  }

  /// The box with its face [held] of the way down, from 0 to 1.
  Widget _frame(double held, Widget? child) {
    final style = this.style;
    final travel = style.pressTravel * held;
    final pressedFill = style.pressedFill;
    final fill = pressedFill == null
        ? style.fill
        : Color.lerp(style.fill, pressedFill, held.clamp(0.0, 1.0))!;

    // A border with different sides cannot follow rounded corners.
    final border = style.border;
    final radius = border == null || border.isUniform ? style.radius : null;

    final hardShadow = style.hasHardShadow
        ? BoxShadow(
            color: style.hardShadowColor!,
            offset:
                Offset(style.hardShadowOffset, style.hardShadowOffset) - travel,
          )
        : null;
    final outer = <BoxShadow>[
      if (!style.clipShadows) ...style.shadows,
      ?hardShadow,
    ];
    final inner = style.clipShadows ? style.shadows : const <BoxShadow>[];
    final clipped = style.blur > 0 || inner.isNotEmpty;
    final painted = clipped ? inner : outer;

    Widget face = Container(
      decoration: BoxDecoration(
        color: fill,
        borderRadius: radius,
        border: border,
        boxShadow: painted.isEmpty ? null : painted,
      ),
      padding: padding,
      child: child,
    );

    if (clipped) {
      if (style.blur > 0) {
        face = BackdropFilter(
          filter: ImageFilter.blur(sigmaX: style.blur, sigmaY: style.blur),
          child: face,
        );
      }
      face = ClipRRect(borderRadius: radius ?? BorderRadius.zero, child: face);
      if (outer.isNotEmpty) {
        face = DecoratedBox(
          decoration: BoxDecoration(borderRadius: radius, boxShadow: outer),
          child: face,
        );
      }
    }

    if (travel != Offset.zero) {
      face = Transform.translate(offset: travel, child: face);
    }

    if (style.hasEdge) {
      face = CustomPaint(
        painter: _EdgePainter(
          color: style.edgeColor!,
          radius: style.radius,
          depth: style.edgeDepth,
        ),
        child: Padding(
          padding: EdgeInsets.only(bottom: style.edgeDepth),
          child: face,
        ),
      );
    }
    return face;
  }
}

/// The slab under the face of a toy box. It starts [depth] below the top, so
/// none of it shows around the upper corners of the face.
class _EdgePainter extends CustomPainter {
  const _EdgePainter({
    required this.color,
    required this.radius,
    required this.depth,
  });

  final Color color;
  final BorderRadius radius;
  final double depth;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.height <= depth) return;
    final slab = Rect.fromLTRB(0, depth, size.width, size.height);
    canvas.drawRRect(radius.toRRect(slab), Paint()..color = color);
  }

  @override
  bool shouldRepaint(_EdgePainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.radius != radius ||
      oldDelegate.depth != depth;
}
