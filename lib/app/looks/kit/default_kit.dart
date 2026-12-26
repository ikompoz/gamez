// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'dart:math' as math;

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gamez/app/looks/kit/default/look_box.dart';
import 'package:gamez/app/looks/kit/default/look_confetti.dart';
import 'package:gamez/app/looks/kit/default/look_press_region.dart';
import 'package:gamez/app/looks/kit/look_kit.dart';
import 'package:gamez/app/looks/look_colors.dart';
import 'package:gamez/app/looks/look_shape.dart';
import 'package:gamez/app/looks/look_theme.dart';
import 'package:gamez/utilities/constants.dart' show isInTest;

export 'package:gamez/app/looks/kit/default/look_box.dart';
export 'package:gamez/app/looks/kit/default/look_confetti.dart';
export 'package:gamez/app/looks/kit/default/look_press_region.dart';

// How this file works
//
// DefaultKit draws every component from the tokens of the active look and
// from nothing else: colours from LookColors, typefaces from LookText, radii,
// line weights and depth from LookShape, timing from LookMotion. It holds no
// colour, no font name and no radius of its own. Where a component needs a
// value no token gives, the value is derived from a token and the place says
// so.
//
// It is written to be extended. A look's own kit `extends DefaultKit` and
// overrides either a whole component (`tile`) or one of the building blocks
// below it (`tileStyle`, `boxStyle`, `toyBox`, `buttonMetrics`), so it never
// has to copy a component to change one aspect of it. Building blocks take
// the resolved LookData, not a BuildContext, and can be called from tests.
//
// Every box is described by a LookBoxStyle and drawn by LookBox (see
// default/look_box.dart). `boxStyle` turns a request into such a style for
// the surface style of the look; the six methods `glassBox` to `flatBox` are
// the only places that know how a surface style looks.

/// The sizes of one button size.
@immutable
class LookButtonMetrics {
  const LookButtonMetrics({
    required this.minHeight,
    required this.padding,
    required this.fontSize,
    required this.iconSize,
    required this.gap,
  });

  /// Smallest height of the drawn button. The touch target is never smaller
  /// than [DefaultKit.minTouchTarget], whatever this says.
  final double minHeight;
  final EdgeInsets padding;
  final double fontSize;
  final double iconSize;

  /// Space between the icon and the label.
  final double gap;
}

/// The token-driven version of every component. Used by every look for
/// whatever it does not draw itself.
class DefaultKit extends LookKit {
  const DefaultKit();

  /// Smallest height and width of anything that takes a tap.
  static const double minTouchTarget = 44;

  /// A radius larger than any control, for fully rounded ends.
  static const double stadiumRadius = 999;

  /// Opacity of a tile that is no longer relevant.
  static const double dimmedOpacity = 0.45;

  // Colours

  /// The colour a component is marked with: [color] if given, else the
  /// colour [accent] stands for. Null when there is none, which draws the
  /// component plain.
  Color? markColor(LookData look, LookAccent accent, Color? color) =>
      color ?? (accent == LookAccent.neutral ? null : look.colors.fill(accent));

  /// The text colour the look chose for [fill] when [fill] is one of its
  /// quiz colours (`LookColors.modes`); null for any other colour. A look
  /// picks the text on each quiz colour with the colour, and ink or page
  /// colour is not readable enough on every one of them.
  Color? onQuizColor(LookData look, Color fill) {
    final colors = look.colors;
    return colors.modes?.contains(fill) ?? false
        ? colors.onModeColor(fill)
        : null;
  }

  /// Text and icon colour on [fill], for fills that have no "on" colour among
  /// the tokens (a colour passed in by a screen). A quiz colour of the look
  /// takes the text colour chosen for it ([onQuizColor]); any other fill the
  /// more readable of the look's ink and its page colour, which are always
  /// one dark and one light.
  Color onColor(LookData look, Color fill) {
    final quiz = onQuizColor(look, fill);
    if (quiz != null) return quiz;
    final colors = look.colors;
    final solid = fill.a < 1 ? Color.alphaBlend(fill, colors.background) : fill;
    return _contrast(colors.ink, solid) >= _contrast(colors.background, solid)
        ? colors.ink
        : colors.background;
  }

  /// Text and icon colour on the marking colour of [accent] and [color].
  ///
  /// Five accents have an "on" colour among the tokens. Warning and gold
  /// have none: in a dark palette the ink is light and so are those two.
  /// For them this picks the readable one of ink and page colour, as
  /// [onColor] and `LookColors.onFill` do.
  Color onMark(LookData look, LookAccent accent, Color? color) {
    if (color != null) return onColor(look, color);
    return switch (accent) {
      LookAccent.warning ||
      LookAccent.gold => onColor(look, look.colors.fill(accent)),
      _ => look.colors.onFill(accent),
    };
  }

  /// The darker slab under a toy face of colour [face]. There is no token
  /// for the edge of each colour, so it is the face with about three quarters
  /// of its lightness, which is what the Toybox prototype uses.
  Color edgeColor(LookData look, Color face) {
    final hsl = HSLColor.fromColor(face);
    return hsl.withLightness((hsl.lightness * 0.76).clamp(0.0, 1.0)).toColor();
  }

  /// Colour of a soft drop shadow: the look's shadow colour, or [mark] for a
  /// coloured one, thinned out. The shadow token is the colour of hard edges
  /// too and is opaque, so the opacity of a soft shadow is set here.
  Color softShadowColor(LookData look, {Color? mark}) {
    final base = mark ?? look.colors.shadow;
    final opacity = mark != null
        ? (look.isDark ? 0.45 : 0.35)
        : (look.isDark ? 0.45 : 0.18);
    return base.withValues(alpha: base.a * opacity);
  }

  /// The empty part of a timer ring or a progress bar.
  Color trackColor(LookData look) =>
      look.shape.surface == LookSurfaceStyle.glass
      // On glass a track is a translucent line, like the border of a pane.
      ? look.colors.outline
      : look.colors.surfaceVariant;

  /// [base] with a wash of [mark] over it.
  Color tinted(Color base, Color mark, {double amount = 0.14}) =>
      Color.alphaBlend(mark.withValues(alpha: amount), base);

  /// No fill at all, for boxes that only have an outline or rules.
  Color noFill(LookData look) => look.colors.surface.withValues(alpha: 0);

  /// The fill of an unmarked surface in the solid surface styles.
  Color plainFill(LookData look, LookSurfaceRole role) =>
      role == LookSurfaceRole.inset
      ? look.colors.surfaceVariant
      : look.colors.surface;

  /// The fill of an unmarked pane of glass.
  ///
  /// White and black are structural to the glass effect here, not colours of
  /// a colour set: a pane is a veil of white over whatever is behind it, in
  /// every colour set. The values are the ones the app's glass cards have
  /// always had (lib/features/shared/glass_card.dart).
  Color glassFill(LookData look, LookSurfaceRole role) {
    final colors = look.colors;
    return switch (role) {
      LookSurfaceRole.card || LookSurfaceRole.prompt => Colors.white.withValues(
        alpha: look.isDark ? 0.08 : 0.65,
      ),
      LookSurfaceRole.raised => Colors.white.withValues(
        alpha: look.isDark ? 0.12 : 0.80,
      ),
      // A well inside a pane, and panes that float over a whole screen and
      // have to stay readable, take the look's own surface colours.
      LookSurfaceRole.inset => colors.surfaceVariant.withValues(alpha: 0.5),
      LookSurfaceRole.sheet ||
      LookSurfaceRole.toast => colors.surface.withValues(alpha: 0.92),
    };
  }

  /// The hairline around an unmarked pane of glass. Structural white and
  /// black, as in [glassFill].
  Color glassBorder(LookData look, LookSurfaceRole role) =>
      role == LookSurfaceRole.raised
      ? (look.isDark
            ? Colors.white.withValues(alpha: 0.20)
            : Colors.black.withValues(alpha: 0.12))
      : (look.isDark
            ? Colors.white.withValues(alpha: 0.14)
            : Colors.black.withValues(alpha: 0.08));

  // Shapes

  BorderRadius get stadium => BorderRadius.circular(stadiumRadius);

  /// Corner radius of a surface in [role].
  BorderRadius surfaceRadius(LookData look, LookSurfaceRole role) =>
      switch (role) {
        LookSurfaceRole.inset || LookSurfaceRole.toast => look.radiusMedium,
        _ => look.radiusLarge,
      };

  /// Corner radius of buttons and icon buttons.
  BorderRadius controlRadius(LookData look) =>
      look.shape.stadiumButtons ? stadium : look.radiusMedium;

  /// Corner radius of chips, pills and badges.
  BorderRadius chipRadius(LookData look) =>
      look.shape.stadiumButtons ? stadium : look.radiusSmall;

  /// Corner radius of a tile.
  BorderRadius tileRadius(LookData look, LookTileShape shape) =>
      shape == LookTileShape.pill ? stadium : look.radiusMedium;

  /// Weight of the outline that marks the chosen one of a group: twice the
  /// look's line, and never a hairline.
  double selectedBorderWidth(LookData look) =>
      math.max(2, look.shape.borderWidth * 2);

  /// Weight of a printed rule. A look that draws with rules cannot have
  /// none, so a line weight of zero still gives a hairline.
  double ruleWidth(LookData look) => math.max(1, look.shape.borderWidth);

  /// [child] rotated by the small tilt some playful looks give to badges and
  /// callouts.
  Widget tilted(LookData look, Widget child) => look.shape.tiltDegrees == 0
      ? child
      : Transform.rotate(
          angle: look.shape.tiltDegrees * math.pi / 180,
          child: child,
        );

  // Boxes

  /// The box for [request] in the surface style of the look. Every component
  /// gets its box here.
  LookBoxStyle boxStyle(LookData look, LookBoxRequest request) =>
      switch (look.shape.surface) {
        LookSurfaceStyle.glass => glassBox(look, request),
        LookSurfaceStyle.line => lineBox(look, request),
        LookSurfaceStyle.toy => toyBox(look, request),
        LookSurfaceStyle.ink => inkBox(look, request),
        LookSurfaceStyle.rule => ruleBox(look, request),
        LookSurfaceStyle.flat => flatBox(look, request),
      };

  /// Glass: translucent fill, backdrop blur, thin border. A marking colour
  /// tints the border and adds a glow.
  @protected
  LookBoxStyle glassBox(LookData look, LookBoxRequest request) {
    final shape = look.shape;
    final filled = _filledMark(request);
    final edged = _edgedMark(request);
    final selection = _selection(look, request);

    var fill = filled ?? glassFill(look, request.role);
    var borderColor = edged != null
        ? edged.withValues(alpha: look.isDark ? 0.35 : 0.20)
        : glassBorder(look, request.role);
    var borderWidth = shape.borderWidth;
    if (selection != null) {
      borderColor = filled != null ? onColor(look, filled) : selection;
      borderWidth = selectedBorderWidth(look);
      if (filled == null) fill = tinted(fill, selection);
    }

    final glow = filled ?? edged ?? selection;
    final glowBlur = shape.shadowBlur * request.depthScale;
    return LookBoxStyle(
      fill: fill,
      radius: request.radius,
      border: borderWidth > 0
          ? Border.all(color: borderColor, width: borderWidth)
          : null,
      shadows: glow != null && glowBlur > 0
          ? [
              BoxShadow(
                color: glow.withValues(alpha: look.isDark ? 0.30 : 0.18),
                blurRadius: glowBlur,
              ),
            ]
          : const [],
      // The glow of a pane is kept inside its outline, where it shows as a
      // tint through the translucent fill. That is what the glass cards of
      // the app do. A filled box is opaque, so its glow goes around it.
      clipShadows: filled == null,
      blur: request.blur && filled == null ? shape.blur : 0,
    );
  }

  /// Line: solid fill, hairline border, no shadow. A marking colour colours
  /// the border.
  @protected
  LookBoxStyle lineBox(LookData look, LookBoxRequest request) {
    final colors = look.colors;
    final filled = _filledMark(request);
    final edged = _edgedMark(request);
    final selection = _selection(look, request);
    final marked = filled != null || edged != null;

    var fill = filled ?? plainFill(look, request.role);
    var borderColor = filled ?? edged ?? colors.outline;
    var borderWidth = look.shape.borderWidth;
    if (request.role == LookSurfaceRole.raised) {
      borderWidth = selectedBorderWidth(look);
    } else if (request.role == LookSurfaceRole.inset && !marked) {
      borderWidth = 0;
    }
    if (selection != null) {
      borderColor = filled != null ? onColor(look, filled) : selection;
      borderWidth = selectedBorderWidth(look);
      if (filled == null) fill = tinted(fill, selection);
    }
    return LookBoxStyle(
      fill: fill,
      radius: request.radius,
      border: borderWidth > 0
          ? Border.all(color: borderColor, width: borderWidth)
          : null,
    );
  }

  /// Toy: solid face on a thick darker bottom edge that the face is pushed
  /// down onto. A marking colour colours the edge.
  @protected
  LookBoxStyle toyBox(LookData look, LookBoxRequest request) {
    final filled = _filledMark(request);
    final edged = _edgedMark(request);
    final selection = _selection(look, request);

    var fill = filled ?? plainFill(look, request.role);
    var edge = filled != null
        ? edgeColor(look, filled)
        : edged ?? look.colors.shadow;
    BoxBorder? border;
    if (selection != null) {
      border = Border.all(
        color: filled != null ? onColor(look, filled) : selection,
        width: selectedBorderWidth(look),
      );
      if (filled == null) {
        fill = tinted(fill, selection);
        edge = selection;
      }
    }
    return LookBoxStyle(
      fill: fill,
      radius: request.radius,
      border: border,
      edgeColor: edge,
      edgeDepth: _depth(look, request),
    );
  }

  /// Ink: solid fill, heavy outline in the ink colour, hard offset shadow. A
  /// marking colour colours the shadow.
  @protected
  LookBoxStyle inkBox(LookData look, LookBoxRequest request) {
    final colors = look.colors;
    final filled = _filledMark(request);
    final edged = _edgedMark(request);
    final selection = _selection(look, request);
    final quiet = request.role == LookSurfaceRole.inset;

    var fill = filled ?? plainFill(look, request.role);
    var shadow = edged ?? colors.shadow;
    var borderWidth = quiet
        ? math.min(look.shape.borderWidth, 1.0)
        : look.shape.borderWidth;
    if (selection != null) {
      borderWidth = look.shape.borderWidth * 1.5;
      if (filled == null) {
        fill = tinted(fill, selection);
        shadow = selection;
      }
    }
    return LookBoxStyle(
      fill: fill,
      radius: request.radius,
      border: borderWidth > 0
          ? Border.all(
              color: quiet ? colors.outline : colors.ink,
              width: borderWidth,
            )
          : null,
      hardShadowColor: shadow,
      hardShadowOffset: _depth(look, request),
    );
  }

  /// Rule: no box. A surface is content between a printed rule above and one
  /// below; a marking colour colours and thickens the upper rule. What cannot
  /// do without an outline ([LookBoxRequest.boxed]) gets a fine one, and a
  /// filled box is a solid block of its colour inside a keyline.
  @protected
  LookBoxStyle ruleBox(LookData look, LookBoxRequest request) {
    final colors = look.colors;
    final filled = _filledMark(request);
    final edged = _edgedMark(request);
    final selection = _selection(look, request);
    final weight = ruleWidth(look);

    if (filled != null) {
      // A block of colour is printed with a keyline around it.
      return LookBoxStyle(
        fill: filled,
        radius: request.radius,
        border: selection != null
            ? Border.all(
                color: onColor(look, filled),
                width: selectedBorderWidth(look),
              )
            : Border.all(color: colors.ink, width: weight),
      );
    }

    final wash = selection != null
        ? selection.withValues(alpha: 0.14)
        : noFill(look);
    if (request.boxed) {
      return LookBoxStyle(
        fill: wash,
        pressedFill: selection == null ? colors.surfaceVariant : null,
        radius: request.radius,
        border: Border.all(
          color: selection ?? edged ?? colors.ink,
          width: selection != null ? selectedBorderWidth(look) : weight,
        ),
      );
    }

    BorderSide rule(Color color, double width) =>
        BorderSide(color: color, width: width);
    if (selection != null) {
      return LookBoxStyle(
        fill: wash,
        border: Border(
          top: rule(selection, weight * 2),
          bottom: rule(selection, weight * 2),
        ),
      );
    }
    return switch (request.role) {
      // Panes that float over a screen need a ground to be read on.
      LookSurfaceRole.sheet => LookBoxStyle(
        fill: colors.surface,
        border: Border(top: rule(edged ?? colors.ink, weight * 3)),
      ),
      LookSurfaceRole.toast => LookBoxStyle(
        fill: colors.surface,
        radius: request.radius,
        border: Border.all(color: edged ?? colors.ink, width: weight),
      ),
      LookSurfaceRole.inset => LookBoxStyle(
        fill: wash,
        border: Border(
          top: rule(edged ?? colors.outline, weight),
          bottom: rule(colors.outline, weight),
        ),
      ),
      LookSurfaceRole.raised => LookBoxStyle(
        fill: wash,
        border: Border(
          top: rule(edged ?? colors.ink, weight * 3),
          bottom: rule(colors.ink, weight),
        ),
      ),
      LookSurfaceRole.card || LookSurfaceRole.prompt => LookBoxStyle(
        fill: wash,
        border: Border(
          top: rule(edged ?? colors.ink, edged != null ? weight * 3 : weight),
          bottom: rule(colors.ink, weight),
        ),
      ),
    };
  }

  /// Flat: solid fill, soft drop shadow, no border. A marking colour washes
  /// the fill and colours the shadow.
  @protected
  LookBoxStyle flatBox(LookData look, LookBoxRequest request) {
    final filled = _filledMark(request);
    final edged = _edgedMark(request);
    final selection = _selection(look, request);

    final plain = plainFill(look, request.role);
    var fill = filled ?? (edged != null ? tinted(plain, edged) : plain);
    BoxBorder? border;
    if (selection != null) {
      border = Border.all(
        color: filled != null ? onColor(look, filled) : selection,
        width: selectedBorderWidth(look),
      );
      if (filled == null) fill = tinted(fill, selection);
    }
    final shadowBlur = _depth(look, request, of: look.shape.shadowBlur);
    return LookBoxStyle(
      fill: fill,
      radius: request.radius,
      border: border,
      shadows: shadowBlur > 0
          ? [
              BoxShadow(
                color: softShadowColor(look, mark: filled ?? edged),
                blurRadius: shadowBlur,
                // A soft shadow falls a quarter of its blur below the box.
                offset: Offset(0, shadowBlur / 4),
              ),
            ]
          : const [],
    );
  }

  /// How a box that cannot be used is drawn: a block of the quiet inset
  /// colour with no outline, no shadow and no glow. A toy box keeps the
  /// height of its edge, so a control does not change size when it is
  /// switched off, and its face rests on that edge as if held down.
  LookBoxStyle disabledStyle(LookData look, LookBoxStyle base) {
    final colors = look.colors;
    return LookBoxStyle(
      fill: look.shape.surface == LookSurfaceStyle.glass
          ? glassFill(look, LookSurfaceRole.inset)
          : colors.surfaceVariant,
      radius: base.radius,
      edgeColor: base.hasEdge ? colors.outline : null,
      edgeDepth: base.edgeDepth,
      sunk: base.hasEdge,
    );
  }

  Color? _filledMark(LookBoxRequest request) =>
      request.tone == LookBoxTone.filled ? request.mark : null;

  Color? _edgedMark(LookBoxRequest request) =>
      request.tone == LookBoxTone.edged ? request.mark : null;

  Color? _selection(LookData look, LookBoxRequest request) =>
      request.selected ? request.mark ?? look.colors.primary : null;

  /// Edge depth, hard shadow offset or shadow blur of a box: none for a
  /// quiet inset, half as much again for what should stand out.
  double _depth(LookData look, LookBoxRequest request, {double? of}) {
    final lift = switch (request.role) {
      LookSurfaceRole.inset => 0.0,
      LookSurfaceRole.raised ||
      LookSurfaceRole.sheet ||
      LookSurfaceRole.toast => 1.5,
      _ => 1.0,
    };
    return (of ?? look.shape.edgeDepth) * request.depthScale * lift;
  }

  static double _contrast(Color a, Color b) {
    final first = a.computeLuminance();
    final second = b.computeLuminance();
    return (math.max(first, second) + 0.05) / (math.min(first, second) + 0.05);
  }

  /// [child] with [color] as the colour of plain text and icons inside it.
  Widget _withForeground(Color color, Widget child) {
    return DefaultTextStyle.merge(
      style: TextStyle(color: color),
      child: IconTheme.merge(
        data: IconThemeData(color: color),
        child: child,
      ),
    );
  }

  /// [child] with room above and below, so that a control drawn lower than
  /// [minTouchTarget] still takes a tap over that height.
  Widget touchTarget({required double visualHeight, required Widget child}) {
    if (visualHeight >= minTouchTarget) return child;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: (minTouchTarget - visualHeight) / 2,
      ),
      child: child,
    );
  }

  // Background

  /// The page: its colour, or a gradient to its second colour.
  BoxDecoration backgroundDecoration(LookData look) {
    final colors = look.colors;
    if (colors.background == colors.backgroundAlt) {
      return BoxDecoration(color: colors.background);
    }
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [colors.background, colors.backgroundAlt],
      ),
    );
  }

  @override
  Widget background(BuildContext context, LookBackground props) {
    return Container(
      alignment: props.alignment,
      padding: props.padding,
      decoration: backgroundDecoration(context.look),
      child: props.child,
    );
  }

  // Surface

  /// The box of a surface.
  LookBoxStyle surfaceStyle(
    LookData look, {
    LookSurfaceRole role = LookSurfaceRole.card,
    LookAccent accent = LookAccent.neutral,
    Color? color,
    bool filled = false,
    bool selected = false,
    double? radius,
  }) {
    final mark = markColor(look, accent, color);
    return boxStyle(
      look,
      LookBoxRequest(
        radius: radius != null
            ? BorderRadius.circular(radius)
            : surfaceRadius(look, role),
        tone: mark == null
            ? LookBoxTone.plain
            : filled
            ? LookBoxTone.filled
            : LookBoxTone.edged,
        mark: mark,
        role: role,
        selected: selected,
        // A well sits inside a pane that is blurred already.
        blur: role != LookSurfaceRole.inset,
      ),
    );
  }

  @override
  Widget surface(BuildContext context, LookSurface props) {
    final look = context.look;
    final style = surfaceStyle(
      look,
      role: props.role,
      accent: props.accent,
      color: props.color,
      filled: props.filled,
      selected: props.selected,
      radius: props.radius,
    );
    final filled =
        props.filled && markColor(look, props.accent, props.color) != null;
    return LookBox(
      style: style,
      padding: props.padding,
      child: filled
          ? _withForeground(
              onMark(look, props.accent, props.color),
              props.child,
            )
          : props.child,
    );
  }

  // Pressable

  @override
  Widget pressable(BuildContext context, LookPressable props) {
    final motion = context.look.motion;
    return LookPressRegion(
      onTap: props.onTap,
      onLongPress: props.onLongPress,
      enabled: props.enabled,
      behavior: props.behavior,
      semanticLabel: props.semanticLabel,
      pressedScale: motion.pressScale,
      duration: motion.fast,
      curve: motion.enter,
      builder: (context, pressed) =>
          props.builder?.call(context, pressed, props.child) ?? props.child!,
    );
  }

  // Button

  /// The size table of buttons. A small button is drawn 36 high and still
  /// takes a tap over [minTouchTarget].
  LookButtonMetrics buttonMetrics(LookData look, LookButtonSize size) =>
      switch (size) {
        LookButtonSize.small => const LookButtonMetrics(
          minHeight: 36,
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          fontSize: 13,
          iconSize: 16,
          gap: 6,
        ),
        LookButtonSize.medium => const LookButtonMetrics(
          minHeight: 48,
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          fontSize: 15,
          iconSize: 18,
          gap: 8,
        ),
        LookButtonSize.large => const LookButtonMetrics(
          minHeight: 56,
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          fontSize: 18,
          iconSize: 22,
          gap: 10,
        ),
      };

  /// The box of a button. Primary is filled with [mark], secondary is the
  /// plain surface edged in it, quiet has no box. A button that is not
  /// [enabled] is drawn as [disabledStyle].
  LookBoxStyle buttonStyle(
    LookData look, {
    required LookButtonKind kind,
    Color? mark,
    bool enabled = true,
  }) {
    final radius = controlRadius(look);
    if (kind == LookButtonKind.quiet) {
      return LookBoxStyle(fill: noFill(look), radius: radius);
    }
    if (!enabled) {
      return disabledStyle(
        look,
        boxStyle(look, LookBoxRequest(radius: radius, boxed: true)),
      );
    }
    final secondary = kind == LookButtonKind.secondary;
    final style = boxStyle(
      look,
      LookBoxRequest(
        radius: radius,
        tone: mark == null
            ? LookBoxTone.plain
            : secondary
            ? LookBoxTone.edged
            : LookBoxTone.filled,
        mark: mark,
        boxed: true,
        blur: secondary,
      ),
    );
    // A flat secondary button is a wash of its colour and casts no shadow,
    // or it would look as heavy as the primary one beside it.
    if (secondary && look.shape.surface == LookSurfaceStyle.flat) {
      return style.copyWith(shadows: const []);
    }
    return style;
  }

  /// Colour of the label and icon of a button.
  Color buttonForeground(
    LookData look, {
    required LookButtonKind kind,
    LookAccent accent = LookAccent.primary,
    Color? color,
    bool enabled = true,
  }) {
    final colors = look.colors;
    if (!enabled) return colors.inkFaint;
    if (kind == LookButtonKind.primary) {
      return markColor(look, accent, color) == null
          ? colors.ink
          : onMark(look, accent, color);
    }
    return color ?? colors.tint(accent);
  }

  /// Text style of a button label. The outlined button of a look whose
  /// headings glow carries the same glow.
  TextStyle buttonTextStyle(
    LookData look, {
    required LookButtonKind kind,
    required LookButtonMetrics metrics,
    required Color color,
    bool enabled = true,
  }) {
    final glows =
        enabled && look.type.displayGlow && kind == LookButtonKind.secondary;
    return look.text.label(
      metrics.fontSize,
      color: color,
      shadows: glows ? look.text.glow(color, blurRadius: 6) : null,
    );
  }

  /// Icon or progress indicator, and label or own content, of a button.
  @protected
  Widget buttonContent(
    LookData look,
    LookButton props,
    LookButtonMetrics metrics,
    Color foreground, {
    bool enabled = true,
  }) {
    final textStyle = buttonTextStyle(
      look,
      kind: props.kind,
      metrics: metrics,
      color: foreground,
      enabled: enabled,
    );
    final own = props.child;
    final label = props.label;
    final icon = props.icon;

    Widget? leading;
    if (props.loading) {
      leading = spinnerIndicator(
        look,
        size: metrics.iconSize,
        color: foreground,
      );
    } else if (icon != null && own == null) {
      leading = Icon(icon, size: metrics.iconSize, color: foreground);
    }

    Widget? body;
    if (own != null) {
      body = DefaultTextStyle.merge(
        style: textStyle,
        child: IconTheme.merge(
          data: IconThemeData(color: foreground, size: metrics.iconSize),
          child: own,
        ),
      );
    } else if (label != null) {
      // A label that does not fit is scaled down, never cut off or wrapped.
      body = FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(label, maxLines: 1, softWrap: false, style: textStyle),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ?leading,
        if (leading != null && body != null) SizedBox(width: metrics.gap),
        if (body != null) Flexible(child: body),
      ],
    );
  }

  @override
  Widget button(BuildContext context, LookButton props) {
    final look = context.look;
    final motion = look.motion;
    final enabled = props.enabled && props.onTap != null;
    final metrics = buttonMetrics(look, props.size);
    final style = buttonStyle(
      look,
      kind: props.kind,
      mark: markColor(look, props.accent, props.color),
      enabled: enabled,
    );
    final foreground = buttonForeground(
      look,
      kind: props.kind,
      accent: props.accent,
      color: props.color,
      enabled: enabled,
    );
    final content = buttonContent(
      look,
      props,
      metrics,
      foreground,
      enabled: enabled,
    );
    final iconOnly = props.child == null && props.label == null;

    return LookPressRegion(
      tapKey: props.buttonKey,
      onTap: props.onTap,
      enabled: enabled && !props.loading,
      button: true,
      semanticLabel: props.semanticLabel,
      pressedScale: motion.pressScale,
      duration: motion.fast,
      curve: motion.enter,
      builder: (context, pressed) => touchTarget(
        visualHeight: metrics.minHeight,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: metrics.minHeight,
            minWidth: metrics.minHeight,
          ),
          child: LookBox(
            style: style,
            pressed: pressed,
            duration: motion.fast,
            curve: motion.enter,
            padding: iconOnly
                ? EdgeInsets.all(metrics.padding.top)
                : metrics.padding,
            // Fills the width it is offered when asked to, and otherwise
            // wraps its content; either way the content sits in the middle.
            child: Align(
              widthFactor: props.expand ? null : 1,
              heightFactor: 1,
              child: content,
            ),
          ),
        ),
      ),
    );
  }

  // Icon button

  /// The box behind the icon of a filled icon button.
  LookBoxStyle iconButtonStyle(
    LookData look, {
    Color? mark,
    bool enabled = true,
  }) {
    final request = LookBoxRequest(
      radius: controlRadius(look),
      tone: mark == null ? LookBoxTone.plain : LookBoxTone.filled,
      mark: mark,
      boxed: true,
      depthScale: 0.6,
    );
    return enabled
        ? boxStyle(look, request)
        : disabledStyle(look, boxStyle(look, request));
  }

  @override
  Widget iconButton(BuildContext context, LookIconButton props) {
    final look = context.look;
    final colors = look.colors;
    final motion = look.motion;
    final enabled = props.onTap != null;
    final mark = markColor(look, props.accent, props.color);
    final touch = math.max(props.size, minTouchTarget);

    final Color foreground;
    if (!enabled) {
      foreground = colors.inkFaint;
    } else if (props.filled && mark != null) {
      foreground = onMark(look, props.accent, props.color);
    } else {
      foreground = props.color ?? colors.tint(props.accent);
    }
    final style = props.filled
        ? iconButtonStyle(look, mark: mark, enabled: enabled)
        : null;
    // The icon takes a little over half of the button.
    final icon = Icon(props.icon, size: props.size * 0.55, color: foreground);

    final Widget region = LookPressRegion(
      tapKey: props.buttonKey,
      onTap: props.onTap,
      button: true,
      semanticLabel: props.tooltip,
      pressedScale: motion.pressScale,
      duration: motion.fast,
      curve: motion.enter,
      builder: (context, pressed) => SizedBox(
        width: touch,
        height: touch,
        child: Center(
          child: style == null
              ? icon
              : SizedBox(
                  width: props.size,
                  height: props.size,
                  child: LookBox(
                    style: style,
                    pressed: pressed,
                    duration: motion.fast,
                    curve: motion.enter,
                    child: Center(child: icon),
                  ),
                ),
        ),
      ),
    );
    final tooltip = props.tooltip;
    return tooltip == null
        ? region
        : Tooltip(message: tooltip, excludeFromSemantics: true, child: region);
  }

  // Chip

  /// The box of a chip: filled with [mark] when selected, plain otherwise.
  LookBoxStyle chipStyle(LookData look, {bool selected = false, Color? mark}) {
    return boxStyle(
      look,
      LookBoxRequest(
        radius: chipRadius(look),
        tone: selected && mark != null ? LookBoxTone.filled : LookBoxTone.plain,
        mark: mark,
        // A selected chip without a colour of its own is outlined instead.
        selected: selected && mark == null,
        boxed: true,
        depthScale: 0.5,
      ),
    );
  }

  @override
  Widget chip(BuildContext context, LookChip props) {
    final look = context.look;
    final colors = look.colors;
    final motion = look.motion;
    final mark = markColor(look, props.accent, props.color);
    final style = chipStyle(look, selected: props.selected, mark: mark);
    final foreground = props.selected && mark != null
        ? onMark(look, props.accent, props.color)
        : colors.ink;
    final icon = props.icon;
    final leading =
        props.leading ??
        (icon != null
            ? Icon(
                icon,
                size: 16,
                color: props.selected
                    ? foreground
                    : props.color ?? colors.tint(props.accent),
              )
            : null);

    // A chip is drawn 32 high. One that can be tapped takes the tap over
    // the full touch target.
    const visualHeight = 32.0;
    Widget draw(bool pressed) => ConstrainedBox(
      constraints: const BoxConstraints(minHeight: visualHeight),
      child: LookBox(
        style: style,
        pressed: pressed,
        duration: motion.fast,
        curve: motion.enter,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        child: Align(
          widthFactor: 1,
          heightFactor: 1,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (leading != null) ...[leading, const SizedBox(width: 6)],
              Flexible(
                child: Text(
                  props.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: look.text.label(13, color: foreground),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    final semanticLabel = props.semanticLabel;
    if (props.onTap == null) {
      // A label given is read out as one item in place of the drawing.
      return semanticLabel == null
          ? Semantics(
              selected: props.selected ? true : null,
              child: draw(false),
            )
          : Semantics(
              container: true,
              selected: props.selected ? true : null,
              label: semanticLabel,
              excludeSemantics: true,
              child: draw(false),
            );
    }
    return LookPressRegion(
      onTap: props.onTap,
      button: true,
      selected: props.selected,
      semanticLabel: semanticLabel,
      pressedScale: motion.pressScale,
      duration: motion.fast,
      curve: motion.enter,
      builder: (context, pressed) =>
          touchTarget(visualHeight: visualHeight, child: draw(pressed)),
    );
  }

  // Tile

  /// Smallest height of a tile. A key is at least as wide as it is high.
  double tileMinHeight(LookData look, LookTileShape shape) => switch (shape) {
    LookTileShape.block => 56,
    LookTileShape.key => 48,
    LookTileShape.pill => minTouchTarget,
  };

  EdgeInsets tilePadding(LookData look, LookTileShape shape) => switch (shape) {
    LookTileShape.block => const EdgeInsets.symmetric(
      horizontal: 14,
      vertical: 10,
    ),
    LookTileShape.key => const EdgeInsets.all(6),
    LookTileShape.pill => const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 8,
    ),
  };

  /// Whether a tile is a row between printed rules and not a box: the plain
  /// full-width tile of a look that draws with rules.
  bool tileIsRuledRow(LookData look, LookTileShape shape, Color? color) =>
      look.shape.surface == LookSurfaceStyle.rule &&
      shape == LookTileShape.block &&
      color == null;

  /// The fill, outline and depth of a tile in [state].
  ///
  /// The six states never differ by colour alone. Idle is the plain box (or
  /// [color]). Selected has an outline of twice the weight. Correct and
  /// wrong are filled with their colour and carry a mark (see [tileMark]).
  /// Dimmed is the idle tile at [dimmedOpacity]. Disabled loses its outline,
  /// its shadow and its colour.
  LookBoxStyle tileStyle(
    LookData look, {
    required LookTileState state,
    LookTileShape shape = LookTileShape.block,
    Color? color,
  }) {
    if (tileIsRuledRow(look, shape, color)) return ruledRowStyle(look, state);
    final colors = look.colors;
    LookBoxStyle box({
      LookBoxTone tone = LookBoxTone.plain,
      Color? mark,
      bool selected = false,
    }) => boxStyle(
      look,
      LookBoxRequest(
        radius: tileRadius(look, shape),
        tone: tone,
        mark: mark,
        selected: selected,
        boxed: true,
      ),
    );
    return switch (state) {
      LookTileState.idle || LookTileState.dimmed =>
        color == null ? box() : box(tone: LookBoxTone.filled, mark: color),
      LookTileState.selected =>
        color == null
            ? box(mark: colors.primary, selected: true)
            : box(tone: LookBoxTone.filled, mark: color, selected: true),
      LookTileState.correct => box(
        tone: LookBoxTone.filled,
        mark: colors.correct,
      ),
      LookTileState.wrong => box(tone: LookBoxTone.filled, mark: colors.wrong),
      LookTileState.disabled => disabledStyle(look, box()),
    };
  }

  /// A tile drawn as a row between printed rules. Idle has a hairline below
  /// it; a state has a heavier rule above and below in its colour and a wash
  /// of that colour.
  @protected
  LookBoxStyle ruledRowStyle(LookData look, LookTileState state) {
    final colors = look.colors;
    final weight = ruleWidth(look);
    LookBoxStyle between(Color color) {
      final rule = BorderSide(color: color, width: weight * 2);
      return LookBoxStyle(
        fill: color.withValues(alpha: 0.14),
        border: Border(top: rule, bottom: rule),
      );
    }

    return switch (state) {
      LookTileState.idle || LookTileState.dimmed => LookBoxStyle(
        fill: noFill(look),
        pressedFill: colors.surfaceVariant,
        border: Border(
          bottom: BorderSide(color: colors.outline, width: weight),
        ),
      ),
      LookTileState.selected => between(colors.primary),
      LookTileState.correct => between(colors.correct),
      LookTileState.wrong => between(colors.wrong),
      LookTileState.disabled => LookBoxStyle(fill: noFill(look)),
    };
  }

  /// Colour of the text and icons of a tile in [state]. On the tile's own
  /// [color] that is `onAnswerColor(color)`: the text colour the look pairs
  /// with that answer colour, or its `onAnswer` for any other colour.
  Color tileForeground(
    LookData look, {
    required LookTileState state,
    LookTileShape shape = LookTileShape.block,
    Color? color,
  }) {
    final colors = look.colors;
    // A ruled row is washed with its state colour, not filled with it.
    final ruled = tileIsRuledRow(look, shape, color);
    return switch (state) {
      LookTileState.idle || LookTileState.selected || LookTileState.dimmed =>
        color == null ? colors.ink : colors.onAnswerColor(color),
      LookTileState.correct => ruled ? colors.ink : colors.onCorrect,
      LookTileState.wrong => ruled ? colors.ink : colors.onWrong,
      LookTileState.disabled => colors.inkFaint,
    };
  }

  /// The right or wrong mark a tile shows by itself in the correct and wrong
  /// states, or null in the other states.
  Widget? tileMark(
    LookData look, {
    required LookTileState state,
    LookTileShape shape = LookTileShape.block,
    Color? color,
    double size = 24,
  }) {
    if (state != LookTileState.correct && state != LookTileState.wrong) {
      return null;
    }
    return LookMark(
      correct: state == LookTileState.correct,
      size: size,
      // On a tile filled with the feedback colour the mark is drawn in the
      // text colour. On a ruled row it keeps its own colour.
      color: tileIsRuledRow(look, shape, color)
          ? null
          : tileForeground(look, state: state, shape: shape, color: color),
    );
  }

  /// Whether the mark of a tile sits in the row after the content. It does
  /// in a pill, in a row between rules and in a row that starts with a
  /// leading widget. Elsewhere it is a badge on the upper corner (see
  /// [tileBadge]), so that a centred answer keeps its width and does not
  /// wrap anew when it is judged.
  bool tileMarkInRow(LookData look, LookTile props) =>
      props.shape == LookTileShape.pill ||
      tileIsRuledRow(look, props.shape, props.color) ||
      (props.shape == LookTileShape.block && props.leading != null);

  /// How far the badge of a judged tile hangs over its corner. With the
  /// size of the badge this keeps it inside the padding of the tile, clear
  /// of the answer.
  double tileBadgeOverhang(LookTileShape shape) =>
      shape == LookTileShape.key ? 6 : 8;

  /// The mark of a judged tile as a badge for its upper corner: the mark on
  /// a disc of the feedback colour, so it reads on the tile and on the page
  /// behind it. Null in the other states.
  Widget? tileBadge(
    LookData look, {
    required LookTileState state,
    LookTileShape shape = LookTileShape.block,
    Color? color,
  }) {
    final mark = tileMark(
      look,
      state: state,
      shape: shape,
      color: color,
      size: shape == LookTileShape.key ? 14 : 18,
    );
    if (mark == null) return null;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: state == LookTileState.correct
            ? look.colors.correct
            : look.colors.wrong,
        shape: BoxShape.circle,
      ),
      child: Padding(padding: const EdgeInsets.all(2), child: mark),
    );
  }

  /// Leading widget, content and trailing widget or mark of a tile.
  @protected
  Widget tileContent(LookData look, LookTile props, Color foreground) {
    final shape = props.shape;
    final leading = props.leading;
    final trailing =
        props.trailing ??
        (tileMarkInRow(look, props)
            ? tileMark(
                look,
                state: props.state,
                shape: shape,
                color: props.color,
                size: shape == LookTileShape.pill ? 18 : 24,
              )
            : null);

    final Widget row;
    if (shape == LookTileShape.block) {
      row = Row(
        children: [
          if (leading != null) ...[leading, const SizedBox(width: 12)],
          Expanded(child: props.child),
          if (trailing != null) ...[const SizedBox(width: 8), trailing],
        ],
      );
    } else {
      row = Align(
        widthFactor: 1,
        heightFactor: 1,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leading != null) ...[leading, const SizedBox(width: 8)],
            Flexible(child: props.child),
            if (trailing != null) ...[const SizedBox(width: 8), trailing],
          ],
        ),
      );
    }
    return DefaultTextStyle.merge(
      style: look.text.content(
        shape == LookTileShape.key ? 20 : 16,
        color: foreground,
      ),
      textAlign: leading == null ? TextAlign.center : TextAlign.start,
      child: IconTheme.merge(
        data: IconThemeData(color: foreground),
        child: row,
      ),
    );
  }

  @override
  Widget tile(BuildContext context, LookTile props) {
    final look = context.look;
    final motion = look.motion;
    final state = props.state;
    final shape = props.shape;
    final style = tileStyle(
      look,
      state: state,
      shape: shape,
      color: props.color,
    );
    final foreground = tileForeground(
      look,
      state: state,
      shape: shape,
      color: props.color,
    );
    final minHeight = props.minHeight ?? tileMinHeight(look, shape);
    final content = tileContent(look, props, foreground);
    final badge = props.trailing == null && !tileMarkInRow(look, props)
        ? tileBadge(look, state: state, shape: shape, color: props.color)
        : null;
    final overhang = tileBadgeOverhang(shape);

    return LookPressRegion(
      tapKey: props.tileKey,
      onTap: props.onTap,
      onLongPress: props.onLongPress,
      enabled: state != LookTileState.disabled,
      button: props.onTap != null || state == LookTileState.disabled,
      selected: state == LookTileState.selected ? true : null,
      semanticLabel: props.semanticLabel,
      pressedScale: motion.pressScale,
      duration: motion.fast,
      curve: motion.enter,
      builder: (context, pressed) {
        Widget box = ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: minHeight,
            minWidth: switch (shape) {
              LookTileShape.block => 0,
              LookTileShape.key => minHeight,
              LookTileShape.pill => minTouchTarget,
            },
          ),
          child: LookBox(
            style: style,
            pressed: pressed,
            duration: motion.fast,
            curve: motion.enter,
            padding: props.padding ?? tilePadding(look, shape),
            child: content,
          ),
        );
        if (badge != null) {
          box = Stack(
            clipBehavior: Clip.none,
            fit: StackFit.passthrough,
            children: [
              box,
              PositionedDirectional(
                top: -overhang,
                end: -overhang,
                child: badge,
              ),
            ],
          );
        }
        return state == LookTileState.dimmed
            ? Opacity(opacity: dimmedOpacity, child: box)
            : box;
      },
    );
  }

  // Heading

  /// Design size of a heading level.
  double headingSize(LookHeadingLevel level) => switch (level) {
    LookHeadingLevel.hero => 28,
    LookHeadingLevel.page => 18,
    LookHeadingLevel.section => 14,
  };

  /// [fitted], a text that is fitted to its box by measuring it
  /// (AutoSizeText), built again each time a typeface finishes loading, so
  /// that it is measured again.
  ///
  /// The typefaces of a look are loaded the first time a style asks for one,
  /// so a text on the first screen is measured in a stand-in typeface of
  /// other widths. Flutter lays the text out again in the real typeface when
  /// it arrives, but AutoSizeText keeps the size it chose in the stand-in: a
  /// wider real typeface is then cut off, a narrower one stays smaller than
  /// it has to be. Every kit wraps its fitted texts in this.
  @protected
  Widget refitOnFontLoad(WidgetBuilder fitted) => ListenableBuilder(
    listenable: PaintingBinding.instance.systemFonts,
    builder: (context, _) => fitted(context),
  );

  @override
  Widget heading(BuildContext context, LookHeading props) {
    final look = context.look;
    final size = props.fontSize ?? headingSize(props.level);
    return Semantics(
      header: true,
      child: refitOnFontLoad(
        (_) => AutoSizeText(
          look.text.headingCase(props.text),
          // Measured as it is drawn: Malayalam joins its letters differently
          // when the language is known.
          locale: Localizations.maybeLocaleOf(context),
          style: look.text.display(
            size,
            color: props.color ?? look.colors.tint(props.accent),
          ),
          maxLines: props.maxLines,
          // Whole numbers only: the widget steps through sizes one by one.
          minFontSize: math.min(8, size.floorToDouble()),
          textAlign: props.textAlign,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  // Timer and progress

  /// Colour of the timer ring: the wrong colour for the last 5 seconds, the
  /// warning colour for the last 10, else [color] or the look's primary.
  Color timerColor(LookData look, int remaining, Color? color) {
    if (remaining <= 5) return look.colors.wrong;
    if (remaining <= 10) return look.colors.warning;
    return color ?? look.colors.primary;
  }

  /// Whether the timer pulses: in the last 5 seconds of a lively look. A
  /// calm look keeps a quiet clock and only changes colour.
  bool timerPulses(LookData look, int remaining) =>
      remaining <= 5 && look.motion.lively;

  /// The pulse of a timer that is running out: [ring] swells and shrinks
  /// for as long as it is on screen. [timer] leaves it out in tests.
  @protected
  Widget timerPulse(LookData look, Widget ring) {
    return ring
        .animate(onPlay: (controller) => controller.repeat(reverse: true))
        .scale(
          begin: const Offset(1, 1),
          end: const Offset(1.08, 1.08),
          duration: look.motion.slow,
          curve: Curves.easeInOut,
        );
  }

  @override
  Widget timer(BuildContext context, LookTimer props) {
    final look = context.look;
    final share = (props.total > 0 ? props.remaining / props.total : 1.0).clamp(
      0.0,
      1.0,
    );
    final digits = '${props.remaining}';
    // The ring is a tenth of the timer thick; the number is 40% of it high,
    // less when it has three digits.
    final stroke = props.size * 0.1;

    Widget ring = SizedBox(
      width: props.size,
      height: props.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(
            child: CircularProgressIndicator(
              key: props.indicatorKey,
              value: share,
              backgroundColor: trackColor(look),
              color: timerColor(look, props.remaining, props.color),
              strokeWidth: stroke,
              // Inside the box, so the ring is exactly [LookTimer.size] wide
              // and never paints over its neighbours.
              strokeAlign: CircularProgressIndicator.strokeAlignInside,
              strokeCap: StrokeCap.round,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(stroke * 1.8),
            // Keeps the number inside the ring at any text size.
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                digits,
                maxLines: 1,
                style: look.text.numeric(
                  props.size * (digits.length >= 3 ? 0.26 : 0.4),
                ),
              ),
            ),
          ),
        ],
      ),
    );

    // The pulse loops, so it must not exist in tests: a looping animation
    // keeps scheduling frames and a test would never settle.
    if (timerPulses(look, props.remaining) && !isInTest) {
      ring = timerPulse(look, ring);
    }
    return ring;
  }

  @override
  Widget progress(BuildContext context, LookProgress props) {
    final look = context.look;
    final value = props.value.isNaN ? 0.0 : props.value.clamp(0.0, 1.0);
    final fill = props.color ?? look.colors.tint(props.accent);
    final track = trackColor(look);
    // A bar has round ends, but never rounder than the look's small radius.
    final radius = BorderRadius.circular(
      math.min(props.height / 2, look.shape.radiusSmall),
    );
    final segments = props.segments;

    final Widget bar;
    if (segments != null && segments > 1) {
      final done = (value * segments).round();
      bar = Row(
        children: [
          for (var index = 0; index < segments; index++)
            Expanded(
              child: Container(
                height: props.height,
                margin: EdgeInsetsDirectional.only(
                  start: index == 0 ? 0 : props.height / 2,
                ),
                decoration: BoxDecoration(
                  color: index < done ? fill : track,
                  borderRadius: radius,
                ),
              ),
            ),
        ],
      );
    } else {
      bar = ClipRRect(
        borderRadius: radius,
        child: SizedBox(
          height: props.height,
          child: ColoredBox(
            color: track,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: AnimatedFractionallySizedBox(
                duration: look.motion.base,
                curve: look.motion.enter,
                alignment: AlignmentDirectional.centerStart,
                widthFactor: value,
                heightFactor: 1,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: fill, borderRadius: radius),
                ),
              ),
            ),
          ),
        ),
      );
    }
    return Semantics(value: '${(value * 100).round()}%', child: bar);
  }

  // Score pill

  /// Room between the bottom of the score pill and the points under it.
  static const double scoreDeltaGap = 2;

  /// How far below its place the points start before they rise into it.
  static const double scoreDeltaRise = 8;

  /// The points just gained, under the score pill. They rise into place and
  /// fade once (see [scoreDeltaFloat]); in tests they stand still.
  @protected
  Widget scoreDelta(LookData look, LookScorePill props, int delta) {
    // Left to right in every language, so the sign stays in front.
    final text = Text(
      delta < 0 ? '$delta' : '+$delta',
      textDirection: TextDirection.ltr,
      style: look.text.numeric(
        16,
        color: delta < 0 ? look.colors.wrong : look.colors.correct,
      ),
    );
    return isInTest ? text : scoreDeltaFloat(look, props, text);
  }

  /// [delta] rising a little towards the pill and fading out, once for each
  /// new score. It starts [scoreDeltaRise] below its place and ends there,
  /// so it never reaches the pill above it.
  @protected
  Widget scoreDeltaFloat(LookData look, LookScorePill props, Widget delta) {
    final motion = look.motion;
    return delta
        .animate(
          key: ValueKey(
            '${props.questionNumber}/${props.score}/${props.delta}',
          ),
        )
        .moveY(
          begin: scoreDeltaRise,
          end: 0,
          duration: motion.slow,
          curve: motion.enter,
        )
        .fadeOut(delay: motion.base, duration: motion.slow);
  }

  /// [pill] with the points just gained ([scoreDelta]) under its end edge,
  /// where the score is.
  ///
  /// The points float: they take no room, so the pill keeps its size and
  /// nothing around it moves when they come and go, and they do not catch
  /// taps. The pill sits in the app bar of a game, near the top of the
  /// screen, so the points go below it, where they are never cut off by the
  /// top of the screen; the game's app bar does not clip what hangs below
  /// it. The pill is always the first child of the same stack, so it is not
  /// rebuilt when the points come and go.
  @protected
  Widget withScoreDelta(LookData look, LookScorePill props, Widget pill) {
    final delta = props.delta;
    return Stack(
      clipBehavior: Clip.none,
      // The pill gets the constraints the score pill was given, exactly as
      // if it stood alone.
      fit: StackFit.passthrough,
      children: [
        pill,
        if (delta != null)
          PositionedDirectional(
            bottom: 0,
            end: 0,
            child: IgnorePointer(
              // Laid out with its bottom on the bottom of the pill, then
              // moved down by its own height: its top is the pill's bottom.
              child: FractionalTranslation(
                translation: const Offset(0, 1),
                child: Padding(
                  padding: const EdgeInsets.only(top: scoreDeltaGap),
                  child: scoreDelta(look, props, delta),
                ),
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget scorePill(BuildContext context, LookScorePill props) {
    final look = context.look;
    final colors = look.colors;
    final pill = LookBox(
      style: boxStyle(
        look,
        LookBoxRequest(
          radius: chipRadius(look),
          role: LookSurfaceRole.raised,
          boxed: true,
          depthScale: 0.5,
          blur: true,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Q${props.questionNumber}',
              style: look.text.label(13, color: colors.inkSoft),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 1,
              height: 14,
              child: ColoredBox(color: colors.outline),
            ),
            const SizedBox(width: 8),
            Text(
              '${props.score}',
              style: look.text.numeric(15, color: colors.gold),
            ),
          ],
        ),
      ),
    );
    return withScoreDelta(look, props, pill);
  }

  // Marks and indicators

  /// [drawn], the drawing of a mark, read out as [LookMark.semanticLabel]
  /// when the mark has one. Without one it is left as it is: a mark draws
  /// nothing a screen reader would read, so it stays out of the semantics
  /// tree, for marks whose meaning is read out next to them. Every kit that
  /// draws its own mark passes it through here.
  @protected
  Widget markSemantics(LookMark props, Widget drawn) {
    final label = props.semanticLabel;
    if (label == null) return drawn;
    return Semantics(label: label, excludeSemantics: true, child: drawn);
  }

  @override
  Widget mark(BuildContext context, LookMark props) {
    final colors = context.look.colors;
    return markSemantics(
      props,
      Icon(
        props.correct ? Icons.check_circle_rounded : Icons.cancel_rounded,
        size: props.size,
        color: props.color ?? (props.correct ? colors.correct : colors.wrong),
      ),
    );
  }

  /// The "busy" ring. It turns for ever, so in tests it is a still ring: a
  /// looping animation would keep a test from settling.
  Widget spinnerIndicator(
    LookData look, {
    required double size,
    required Color color,
  }) {
    return SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        value: isInTest ? 0.7 : null,
        // A tenth of the ring, and never thinner than two pixels.
        strokeWidth: math.max(2, size * 0.1),
        strokeAlign: CircularProgressIndicator.strokeAlignInside,
        color: color,
        strokeCap: StrokeCap.round,
      ),
    );
  }

  @override
  Widget spinner(BuildContext context, LookSpinner props) {
    final look = context.look;
    return spinnerIndicator(
      look,
      size: props.size,
      color: props.color ?? look.colors.tint(props.accent),
    );
  }

  // Motion

  /// How far content travels when it arrives, in logical pixels.
  double get entranceDistance => 16;

  /// Items after this one in a list arrive together with it, so a long list
  /// does not keep the player waiting.
  int get entranceMaxStagger => 12;

  /// The arrival of [LookEntrance.child]: a fade and a short slide, later
  /// for each next item of a list. [entrance] leaves it out for calm looks
  /// and in tests.
  @protected
  Widget entranceAnimation(
    BuildContext context,
    LookData look,
    LookEntrance props,
  ) {
    final motion = look.motion;
    final rtl = Directionality.maybeOf(context) == TextDirection.rtl;
    final from = props.axis == Axis.vertical
        ? Offset(0, entranceDistance)
        : Offset(rtl ? -entranceDistance : entranceDistance, 0);
    final step = props.index.clamp(0, entranceMaxStagger);
    return props.child
        .animate(delay: motion.staggerStep * step)
        .fadeIn(duration: motion.slow, curve: motion.enter)
        .move(
          begin: from,
          end: Offset.zero,
          duration: motion.slow,
          curve: motion.enter,
        );
  }

  @override
  Widget entrance(BuildContext context, LookEntrance props) {
    final look = context.look;
    // In tests content is in place at once: finders and taps then never
    // depend on where an animation has got to.
    if (!look.motion.entrance || !props.enabled || isInTest) return props.child;
    return entranceAnimation(context, look, props);
  }

  /// Colours of the confetti: the brand and reward colours of the look.
  List<Color> celebrationColors(LookData look) {
    final colors = look.colors;
    return [
      colors.primary,
      colors.secondary,
      colors.accent,
      colors.gold,
      colors.correct,
    ];
  }

  /// One burst of confetti over [LookCelebration.child]. [celebration]
  /// leaves it out for calm looks and in tests.
  @protected
  Widget celebrationEffect(LookData look, LookCelebration props) {
    return LookConfetti(
      colors: celebrationColors(look),
      intensity: props.intensity,
      // A burst lasts three times as long as an entrance.
      duration: look.motion.slow * 3,
      child: props.child,
    );
  }

  @override
  Widget celebration(BuildContext context, LookCelebration props) {
    final look = context.look;
    if (!look.motion.confetti || !props.active || isInTest) {
      return props.child ?? const SizedBox.shrink();
    }
    return celebrationEffect(look, props);
  }

  // Mascot

  @override
  Widget mascot(BuildContext context, LookMascot props) {
    return context.look.spec.mascot?.call(context, props.mood, props.size) ??
        const SizedBox.shrink();
  }

  // Home

  /// The box of the Play control: the look's primary colour, standing out.
  LookBoxStyle playControlStyle(LookData look, {bool enabled = true}) {
    final request = LookBoxRequest(
      radius: look.shape.stadiumButtons ? stadium : look.radiusLarge,
      tone: LookBoxTone.filled,
      mark: look.colors.primary,
      role: LookSurfaceRole.raised,
      boxed: true,
    );
    return enabled
        ? boxStyle(look, request)
        : disabledStyle(look, boxStyle(look, request));
  }

  @override
  Widget playControl(BuildContext context, LookPlayControl props) {
    final look = context.look;
    final colors = look.colors;
    final motion = look.motion;
    final enabled = props.onTap != null;
    final foreground = enabled ? colors.onPrimary : colors.inkFaint;
    final style = playControlStyle(look, enabled: enabled);
    final sublabel = props.sublabel;

    return LookPressRegion(
      tapKey: props.controlKey,
      onTap: props.onTap,
      button: true,
      semanticLabel: props.semanticLabel,
      pressedScale: motion.pressScale,
      duration: motion.fast,
      curve: motion.enter,
      builder: (context, pressed) => ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 72),
        child: LookBox(
          style: style,
          pressed: pressed,
          duration: motion.fast,
          curve: motion.enter,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(
            children: [
              Icon(props.icon, size: 40, color: foreground),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        look.text.headingCase(props.label),
                        maxLines: 1,
                        softWrap: false,
                        // No glow on a filled control: it would blur the
                        // label into its own background.
                        style: look.text.display(
                          24,
                          color: foreground,
                          shadows: const [],
                        ),
                      ),
                    ),
                    if (sublabel != null)
                      Text(
                        sublabel,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: look.text.body(13, color: foreground),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// The box of a mode tile: the plain surface edged in the colour of the
  /// mode, or plain when the mode is locked.
  LookBoxStyle modeTileStyle(
    LookData look, {
    required Color mark,
    bool locked = false,
  }) {
    return boxStyle(
      look,
      LookBoxRequest(
        radius: look.radiusLarge,
        tone: locked ? LookBoxTone.plain : LookBoxTone.edged,
        mark: mark,
        boxed: true,
      ),
    );
  }

  @override
  Widget modeTile(BuildContext context, LookModeTile props) {
    final look = context.look;
    final colors = look.colors;
    final motion = look.motion;
    final mark = props.color ?? colors.primary;
    final style = modeTileStyle(look, mark: mark, locked: props.locked);
    final art = props.art;
    final badge = props.badge;
    final subtitle = props.subtitle;

    final content = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (art != null)
              SizedBox(
                width: 44,
                height: 44,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: mark,
                    borderRadius: look.radiusSmall,
                  ),
                  child: Center(
                    child: IconTheme.merge(
                      data: IconThemeData(color: onColor(look, mark), size: 26),
                      child: art,
                    ),
                  ),
                ),
              ),
            Expanded(
              child: badge == null
                  ? const SizedBox.shrink()
                  : Align(
                      alignment: AlignmentDirectional.topEnd,
                      child: Padding(
                        padding: const EdgeInsetsDirectional.only(start: 8),
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: colors.accent,
                            borderRadius: look.radiusSmall,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            child: Text(
                              badge,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: look.text.label(
                                11,
                                color: colors.onAccent,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
            ),
            if (props.locked)
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 6),
                child: Icon(
                  Icons.lock_rounded,
                  size: 18,
                  color: colors.inkSoft,
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          props.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: look.text.heading(16),
        ),
        if (subtitle != null)
          Text(
            subtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: look.text.body(12.5, color: colors.inkSoft),
          ),
      ],
    );

    return LookPressRegion(
      tapKey: props.tileKey,
      onTap: props.onTap,
      button: true,
      pressedScale: motion.pressScale,
      duration: motion.fast,
      curve: motion.enter,
      builder: (context, pressed) => LookBox(
        style: style,
        pressed: pressed,
        duration: motion.fast,
        curve: motion.enter,
        padding: const EdgeInsets.all(12),
        // A locked mode is shown, and can be tapped to unlock it, but it
        // stands back: faded and with a lock.
        child: props.locked ? Opacity(opacity: 0.6, child: content) : content,
      ),
    );
  }

  // Play feedback

  /// How the streak callout arrives in a look that bounces: it pops up
  /// once, past its size and back.
  @protected
  Widget streakPop(LookData look, Widget callout) {
    return callout
        .animate()
        .scale(
          begin: const Offset(0.6, 0.6),
          end: const Offset(1, 1),
          duration: look.motion.base,
          curve: look.motion.emphasis,
        )
        .fadeIn(duration: look.motion.fast);
  }

  @override
  Widget streakCallout(BuildContext context, LookStreakCallout props) {
    final look = context.look;
    final colors = look.colors;
    Widget callout = LookBox(
      style: boxStyle(
        look,
        LookBoxRequest(
          radius: chipRadius(look),
          tone: LookBoxTone.filled,
          mark: colors.accent,
          boxed: true,
          depthScale: 0.5,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.local_fire_department_rounded,
            size: 20,
            color: colors.onAccent,
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              props.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: look.text.label(15, color: colors.onAccent),
            ),
          ),
        ],
      ),
    );
    callout = tilted(look, callout);
    // It pops in once. In tests it is simply there.
    if (look.motion.bounce && !isInTest) callout = streakPop(look, callout);
    return Semantics(liveRegion: true, child: callout);
  }

  // Results

  /// The three stars of a result: [stars] filled ones, the rest outlined, in
  /// the look's gold. The middle one is larger.
  ///
  /// The stars are read out as [label] (`LookResultsHeader.starsLabel`), or
  /// as the bare figures without one. A kit that draws its own stars reads
  /// them out the same way.
  @protected
  Widget resultStars(LookData look, int stars, {String? label}) {
    final earned = stars.clamp(0, 3);
    return Semantics(
      label: label ?? '$earned / 3',
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (var index = 0; index < 3; index++)
              Icon(
                index < earned
                    ? Icons.star_rounded
                    : Icons.star_outline_rounded,
                size: index == 1 ? 56 : 44,
                color: look.colors.gold,
              ),
          ],
        ),
      ),
    );
  }

  /// The "new best" badge of a result.
  @protected
  Widget newBestBadge(LookData look, String? label) {
    final foreground = onMark(look, LookAccent.gold, null);
    return tilted(
      look,
      LookBox(
        style: boxStyle(
          look,
          LookBoxRequest(
            radius: chipRadius(look),
            tone: LookBoxTone.filled,
            mark: look.colors.gold,
            boxed: true,
            depthScale: 0.5,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.emoji_events_rounded, size: 16, color: foreground),
            if (label != null) ...[
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: look.text.label(13, color: foreground),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget resultsHeader(BuildContext context, LookResultsHeader props) {
    final look = context.look;
    final colors = look.colors;
    final stars = props.stars;
    final subtitle = props.subtitle;
    final score = props.score;
    final scoreLabel = props.scoreLabel;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (look.spec.mascot != null) ...[
          LookMascot(mood: props.mood),
          const SizedBox(height: 8),
        ],
        if (stars != null) ...[
          resultStars(look, stars, label: props.starsLabel),
          const SizedBox(height: 8),
        ],
        LookHeading(
          props.title,
          level: LookHeadingLevel.hero,
          accent: LookAccent.neutral,
          textAlign: TextAlign.center,
          maxLines: 2,
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: look.text.body(15, color: colors.inkSoft),
          ),
        ],
        if (score != null) ...[
          const SizedBox(height: 12),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '$score',
              maxLines: 1,
              style: look.text.numeric(48, color: colors.primary),
            ),
          ),
          if (scoreLabel != null)
            Text(
              scoreLabel,
              textAlign: TextAlign.center,
              style: look.text.label(12, color: colors.inkSoft),
            ),
        ],
        if (props.isNewBest) ...[
          const SizedBox(height: 10),
          newBestBadge(look, props.newBestLabel),
        ],
      ],
    );
  }

  @override
  Widget statTile(BuildContext context, LookStatTile props) {
    final look = context.look;
    final colors = look.colors;
    final icon = props.icon;
    return LookSurface(
      accent: props.accent,
      color: props.color,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: 20,
              color: props.color ?? colors.tint(props.accent),
            ),
            const SizedBox(height: 4),
          ],
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(props.value, maxLines: 1, style: look.text.numeric(22)),
          ),
          const SizedBox(height: 2),
          Text(
            props.label,
            maxLines: 2,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: look.text.label(12, color: colors.inkSoft),
          ),
        ],
      ),
    );
  }
}
