// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'dart:math' as math;

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:gamez/app/looks/kit/comic/comic_bubble.dart';
import 'package:gamez/app/looks/kit/comic/comic_burst.dart';
import 'package:gamez/app/looks/kit/comic/comic_colors.dart';
import 'package:gamez/app/looks/kit/comic/comic_painters.dart';
import 'package:gamez/app/looks/kit/default_kit.dart';
import 'package:gamez/app/looks/kit/look_kit.dart';
import 'package:gamez/app/looks/look_colors.dart';
import 'package:gamez/app/looks/look_theme.dart';
import 'package:gamez/utilities/constants.dart' show isInTest;

// Comic Chaos
//
// The kit of the look `comic` (prototype: docs/poc/comic.html). The boxes are
// the ink boxes of DefaultKit: a heavy outline and a hard shadow down and to
// the right. What this kit adds is what makes a page a comic page: paper
// with halftone dots, display lettering with an ink line around it, bursts,
// a speech bubble, a slight tilt on what is stuck on, an answer that is
// struck out with stripes when it is wrong, and a bomb for a clock.
//
// Colours come from the tokens of the active colour set. The few colours
// the prototype keeps the same in every set are in comic/comic_colors.dart.
// The kit writes no word of its own: the prototype's "POW!" and "RIGHT!" are
// left to the texts a screen passes in.

/// Draws the components of Comic Chaos.
class ComicKit extends DefaultKit {
  const ComicKit();

  // Line and tilt

  /// Weight of the line around small parts (a badge, a burst, a bar): two
  /// thirds of the look's outline, as the prototype draws 2 where its panels
  /// have 3.
  double fineLine(LookData look) => look.shape.borderWidth * 2 / 3;

  /// [child] turned by [share] of the look's tilt.
  Widget tiltedBy(LookData look, double share, Widget child) {
    final degrees = look.shape.tiltDegrees * share;
    if (degrees == 0) return child;
    return Transform.rotate(angle: degrees * math.pi / 180, child: child);
  }

  /// The corners of what lies inside an outline of weight [by] with the
  /// corners [outer].
  BorderRadius insetRadius(BorderRadius outer, double by) =>
      BorderRadius.circular(math.max(0.0, outer.topLeft.x - by));

  // Colours

  /// Brand lettering on a plain panel or on the page: the primary colour in
  /// light, the accent in dark, where the prototype turns its coloured text
  /// to the accent.
  Color brandInk(LookData look) =>
      look.isDark ? look.colors.accent : look.colors.primary;

  /// Text and icon colour on [fill]: the colour the tokens pair with it
  /// where it is one of theirs, else the more readable of ink and page.
  Color inkOn(LookData look, Color fill) {
    final colors = look.colors;
    if (fill == colors.accent) return colors.onAccent;
    if (fill == colors.primary) return colors.onPrimary;
    if (fill == colors.secondary) return colors.onSecondary;
    if (fill == colors.correct) return colors.onCorrect;
    if (fill == colors.wrong) return colors.onWrong;
    if (colors.answers.contains(fill)) return colors.onAnswerColor(fill);
    return onColor(look, fill);
  }

  /// The two colours of the sunburst behind the play control. On light paper
  /// the accent and a paler accent; in dark two close shades of the inset
  /// colour, so the rays stay behind the lettering.
  (Color, Color) heroRays(LookData look) {
    final colors = look.colors;
    return look.isDark
        ? (
            colors.surfaceVariant,
            Color.lerp(colors.surfaceVariant, colors.surface, 0.5)!,
          )
        : (colors.accent, Color.lerp(colors.accent, colors.surface, 0.4)!);
  }

  /// The halftone dots over that sunburst: the primary colour on light
  /// paper, the secondary in dark.
  Color heroDots(LookData look) => look.isDark
      ? look.colors.secondary.withValues(alpha: 0.34)
      : look.colors.primary.withValues(alpha: 0.28);

  // Lettering

  /// Letter spacing for display text of [size], as a [share] of that size.
  /// None where another typeface stands in for the display face of the look:
  /// Arabic and Devanagari letters that are spaced out come apart.
  double displaySpacing(LookData look, double size, double share) =>
      look.type.displayFamilyFor(look.languageCode) == look.type.displayFamily
      ? size * share
      : 0;

  /// How far the ink line reaches around lettering of [size].
  double outlineReach(double size) => (size * 0.06).clamp(1.5, 3.0);

  /// How far the hard shadow of lettering of [size] lies down and to the
  /// right: clear of the ink line.
  Offset letteringDrop(double size) {
    final reach = outlineReach(size);
    return Offset(
      math.max(reach + 1, size * 0.08),
      math.max(reach + 1.5, size * 0.095),
    );
  }

  /// The shadows that turn display text into lettering: a hard shadow in
  /// [drop] (the look's glow colour when null), and over it a line of
  /// printing ink all around the letters (`--ol` in the prototype). A text
  /// paints its shadows in this order, so the line ends up on top.
  List<Shadow> letteringShadows(LookData look, double size, {Color? drop}) {
    final reach = outlineReach(size);
    final corner = reach * 2 / 3;
    return [
      Shadow(color: drop ?? look.colors.glow, offset: letteringDrop(size)),
      for (final offset in [
        Offset(-corner, -corner),
        Offset(corner, -corner),
        Offset(-corner, corner),
        Offset(corner, corner),
        Offset(-reach, 0),
        Offset(reach, 0),
        Offset(0, -reach),
        Offset(0, reach),
      ])
        Shadow(color: ComicColors.k, offset: offset),
    ];
  }

  /// Sound-effect lettering: letters in [fill] (the accent colour when null)
  /// with the ink line around them and a hard shadow.
  ///
  /// The weight asks for the heaviest: the display face has one weight and
  /// keeps it, a typeface that stands in for it in another script takes its
  /// boldest.
  TextStyle lettering(
    LookData look,
    double size, {
    Color? fill,
    Color? drop,
    double? height,
  }) {
    return look.text.display(
      size,
      color: fill ?? look.colors.accent,
      weight: FontWeight.w900,
      height: height,
      letterSpacing: displaySpacing(look, size, 0.04),
      shadows: letteringShadows(look, size, drop: drop),
    );
  }

  /// Room around lettering of [size] for its line and its shadow, which a
  /// text does not count as part of itself.
  EdgeInsets letteringPadding(double size) {
    final reach = outlineReach(size);
    final drop = letteringDrop(size);
    return EdgeInsets.fromLTRB(reach, reach, drop.dx, drop.dy);
  }

  /// Display text without line or shadow, for labels inside a box.
  TextStyle plainDisplay(
    LookData look,
    double size, {
    required Color color,
    double spacing = 0.04,
    double? height,
  }) {
    return look.text.display(
      size,
      color: color,
      weight: FontWeight.w900,
      height: height,
      letterSpacing: displaySpacing(look, size, spacing),
      shadows: const [],
    );
  }

  // Background

  @override
  BoxDecoration backgroundDecoration(LookData look) =>
      BoxDecoration(color: look.colors.background);

  @override
  Widget background(BuildContext context, LookBackground props) {
    final colors = context.look.colors;
    return Stack(
      alignment: Alignment.topLeft,
      fit: StackFit.passthrough,
      children: [
        // Paper with halftone dots in the upper right corner. Painted once
        // and kept: nothing on the page moves.
        Positioned.fill(
          child: RepaintBoundary(
            child: CustomPaint(
              painter: ComicHalftonePainter(
                ground: colors.background,
                color: colors.backgroundAlt,
                spacing: 9,
                radius: 1.5,
                angle: 205,
                reach: 0.46,
              ),
            ),
          ),
        ),
        Container(
          alignment: props.alignment,
          padding: props.padding,
          child: props.child,
        ),
      ],
    );
  }

  // Surface

  @override
  Widget surface(BuildContext context, LookSurface props) {
    final look = context.look;
    final plain =
        !props.selected &&
        !(props.filled && markColor(look, props.accent, props.color) != null);
    if (props.role != LookSurfaceRole.prompt || !plain) {
      return super.surface(context, props);
    }
    // The card of a question is printed: dots in a corner and a large
    // question mark behind the text. The box itself is the default one,
    // drawn around the print and the content.
    final colors = look.colors;
    final style = surfaceStyle(
      look,
      role: props.role,
      accent: props.accent,
      color: props.color,
      radius: props.radius,
    );
    return super.surface(
      context,
      LookSurface(
        role: props.role,
        accent: props.accent,
        color: props.color,
        radius: props.radius,
        padding: EdgeInsets.zero,
        child: ClipRRect(
          borderRadius: insetRadius(style.radius, look.shape.borderWidth),
          child: CustomPaint(
            painter: ComicPromptPainter(
              dots: colors.backgroundAlt,
              mark: colors.surfaceVariant,
              mirrored: Directionality.of(context) == TextDirection.rtl,
            ),
            child: Padding(padding: props.padding, child: props.child),
          ),
        ),
      ),
    );
  }

  // Button

  @override
  LookButtonMetrics buttonMetrics(LookData look, LookButtonSize size) =>
      switch (size) {
        LookButtonSize.small => const LookButtonMetrics(
          minHeight: 36,
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          fontSize: 17,
          iconSize: 18,
          gap: 6,
        ),
        LookButtonSize.medium => const LookButtonMetrics(
          minHeight: 48,
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          fontSize: 21,
          iconSize: 22,
          gap: 8,
        ),
        LookButtonSize.large => const LookButtonMetrics(
          minHeight: 56,
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          fontSize: 26,
          iconSize: 26,
          gap: 10,
        ),
      };

  @override
  Color buttonForeground(
    LookData look, {
    required LookButtonKind kind,
    LookAccent accent = LookAccent.primary,
    Color? color,
    bool enabled = true,
  }) {
    final colors = look.colors;
    if (!enabled) return colors.inkFaint;
    return switch (kind) {
      LookButtonKind.primary => super.buttonForeground(
        look,
        kind: kind,
        accent: accent,
        color: color,
      ),
      // A plain panel with its label in ink; its colour is the hard shadow.
      LookButtonKind.secondary => colors.ink,
      // No box: the label alone, in the colour of brand lettering.
      LookButtonKind.quiet =>
        color ??
            (accent == LookAccent.primary
                ? brandInk(look)
                : colors.tint(accent)),
    };
  }

  /// The label of a button is set in the display face, as on the buttons of
  /// the prototype.
  @override
  TextStyle buttonTextStyle(
    LookData look, {
    required LookButtonKind kind,
    required LookButtonMetrics metrics,
    required Color color,
    bool enabled = true,
  }) {
    return plainDisplay(look, metrics.fontSize, color: color, spacing: 0.06);
  }

  /// A filled icon button is a disc.
  @override
  LookBoxStyle iconButtonStyle(
    LookData look, {
    Color? mark,
    bool enabled = true,
  }) {
    return super
        .iconButtonStyle(look, mark: mark, enabled: enabled)
        .copyWith(radius: stadium);
  }

  // Tile

  /// An answer is a panel: it has the corners of a card.
  @override
  BorderRadius tileRadius(LookData look, LookTileShape shape) =>
      shape == LookTileShape.pill ? stadium : look.radiusLarge;

  @override
  LookBoxStyle tileStyle(
    LookData look, {
    required LookTileState state,
    LookTileShape shape = LookTileShape.block,
    Color? color,
  }) {
    final colors = look.colors;
    if (state == LookTileState.selected && color == null) {
      // Picked: the panel takes the accent colour under a heavier outline.
      return boxStyle(
        look,
        LookBoxRequest(
          radius: tileRadius(look, shape),
          tone: LookBoxTone.filled,
          mark: colors.accent,
          selected: true,
          boxed: true,
        ),
      );
    }
    if (state == LookTileState.wrong) {
      // Struck out: the plain panel washed with the wrong colour. The
      // stripes over it and the line through the answer come with the
      // content (see [tileContent]).
      return super
          .tileStyle(look, state: LookTileState.idle, shape: shape)
          .copyWith(fill: tinted(colors.surface, colors.wrong, amount: 0.2));
    }
    return super.tileStyle(look, state: state, shape: shape, color: color);
  }

  @override
  Color tileForeground(
    LookData look, {
    required LookTileState state,
    LookTileShape shape = LookTileShape.block,
    Color? color,
  }) {
    final colors = look.colors;
    if (state == LookTileState.wrong) return colors.ink;
    if (state == LookTileState.selected && color == null) {
      return colors.onAccent;
    }
    return super.tileForeground(look, state: state, shape: shape, color: color);
  }

  /// The mark of a judged tile is a sticker: on the green of a right answer
  /// it has the accent colour, as the ribbon of the prototype; on a struck
  /// answer the wrong colour.
  @override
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
    final right = state == LookTileState.correct;
    return LookMark(
      correct: right,
      size: size,
      color: right ? look.colors.accent : null,
    );
  }

  @override
  double tileBadgeOverhang(LookTileShape shape) =>
      shape == LookTileShape.key ? 9 : 11;

  /// The sticker on the corner of a judged tile: larger than the default
  /// badge and stuck on by hand, at three times the tilt of a callout the
  /// other way.
  @override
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
      size: shape == LookTileShape.key ? 22 : 26,
    );
    return mark == null ? null : tiltedBy(look, -3, mark);
  }

  @override
  Widget tileContent(LookData look, LookTile props, Color foreground) {
    final content = super.tileContent(look, props, foreground);
    if (props.state != LookTileState.wrong) return content;

    final colors = look.colors;
    // A wrong answer is crossed out, in the wrong colour. A single letter
    // on a key is not: the stripes say it.
    final struck = props.shape == LookTileShape.key
        ? content
        : DefaultTextStyle.merge(
            style: TextStyle(
              decoration: TextDecoration.lineThrough,
              decorationColor: colors.wrong,
              decorationThickness: 2,
            ),
            child: content,
          );
    final padding = props.padding ?? tilePadding(look, props.shape);
    return Builder(
      builder: (context) => CustomPaint(
        painter: ComicHatchPainter(
          color: colors.wrong.withValues(alpha: 0.38),
          // The stripes cover the face of the tile, up to its outline.
          outset: padding.resolve(Directionality.of(context)),
          radius: insetRadius(
            tileRadius(look, props.shape),
            look.shape.borderWidth,
          ),
        ),
        child: struck,
      ),
    );
  }

  /// The turn of an answer panel, as a share of the look's tilt: the four
  /// answers of a question lean -1, 0.8, 0.7 and -0.9 degrees in the
  /// prototype, a third of the tilt of a callout or less.
  static const List<double> answerTiltShares = [
    1 / 3,
    -4 / 15,
    -7 / 30,
    3 / 10,
  ];

  /// Which of [answerTiltShares] a full-width tile takes: by its answer
  /// colour, else by its key, so that a tile keeps its lean from build to
  /// build. Keys and pills stand straight, and so does a tile with neither.
  double tileTiltShare(LookData look, LookTile props) {
    if (props.shape != LookTileShape.block) return 0;
    final own = props.color;
    var index = own == null ? -1 : look.colors.answers.indexOf(own);
    if (index < 0) {
      final key = props.tileKey ?? props.key;
      if (key == null) return 0;
      index = key.hashCode;
    }
    return answerTiltShares[index % answerTiltShares.length];
  }

  @override
  Widget tile(BuildContext context, LookTile props) {
    final look = context.look;
    return tiltedBy(
      look,
      tileTiltShare(look, props),
      super.tile(context, props),
    );
  }

  // Heading

  @override
  double headingSize(LookHeadingLevel level) => switch (level) {
    LookHeadingLevel.hero => 36,
    LookHeadingLevel.page => 24,
    LookHeadingLevel.section => 16,
  };

  static AlignmentGeometry _alignmentOf(TextAlign? align) => switch (align) {
    TextAlign.center => Alignment.center,
    TextAlign.end => AlignmentDirectional.centerEnd,
    TextAlign.left => Alignment.centerLeft,
    TextAlign.right => Alignment.centerRight,
    _ => AlignmentDirectional.centerStart,
  };

  /// The three levels are three things in a comic: the hero is sound-effect
  /// lettering, a little askew; the page title is plain display text; a
  /// section title is a caption box.
  @override
  Widget heading(BuildContext context, LookHeading props) {
    final look = context.look;
    final colors = look.colors;
    final size = props.fontSize ?? headingSize(props.level);
    final own = props.color;
    // Neutral and primary are the two a screen leaves a heading at; both
    // get the colours the prototype gives its headings.
    final brand =
        props.accent == LookAccent.neutral ||
        props.accent == LookAccent.primary;

    Widget text(TextStyle style) => refitOnFontLoad(
      (_) => AutoSizeText(
        look.text.headingCase(props.text),
        // Measured as it is drawn: Malayalam joins its letters differently
        // when the language is known.
        locale: Localizations.maybeLocaleOf(context),
        style: style,
        maxLines: props.maxLines,
        // Whole numbers only: the widget steps through sizes one by one.
        minFontSize: math.min(8, size.floorToDouble()),
        textAlign: props.textAlign,
        overflow: TextOverflow.ellipsis,
      ),
    );

    final Widget drawn;
    switch (props.level) {
      case LookHeadingLevel.hero:
        final fill = own ?? (brand ? colors.accent : colors.fill(props.accent));
        drawn = tiltedBy(
          look,
          2 / 3,
          Padding(
            padding: letteringPadding(size),
            child: text(lettering(look, size, fill: fill)),
          ),
        );
      case LookHeadingLevel.page:
        final Color color;
        if (own != null) {
          color = own;
        } else if (props.accent == LookAccent.neutral) {
          color = colors.ink;
        } else if (props.accent == LookAccent.primary) {
          color = brandInk(look);
        } else {
          color = colors.tint(props.accent);
        }
        drawn = text(plainDisplay(look, size, color: color));
      case LookHeadingLevel.section:
        // Printed in ink with the paper as its letters, or filled with the
        // colour it was given and outlined.
        final fill = own ?? (brand ? colors.ink : colors.fill(props.accent));
        final letters = own != null
            ? onColor(look, own)
            : brand
            ? colors.background
            : onMark(look, props.accent, null);
        drawn = Align(
          alignment: _alignmentOf(props.textAlign),
          widthFactor: 1,
          heightFactor: 1,
          child: tiltedBy(
            look,
            0.5,
            DecoratedBox(
              decoration: BoxDecoration(
                color: fill,
                borderRadius: look.radiusSmall,
                border: brand && own == null
                    ? null
                    : Border.all(color: colors.outline, width: fineLine(look)),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                child: text(
                  plainDisplay(look, size, color: letters, spacing: 0.06),
                ),
              ),
            ),
          ),
        );
    }
    return Semantics(header: true, child: drawn);
  }

  // Timer and progress

  /// The last seconds, in which the bomb is about to go off.
  bool timerUrgent(int remaining) => remaining <= 5;

  /// The colour of the state the timer is in. Plenty of time is the accent
  /// colour and not the primary: in the default colour set the primary is
  /// the red of a wrong answer, and the clock would look urgent from the
  /// first second.
  @override
  Color timerColor(LookData look, int remaining, Color? color) {
    if (timerUrgent(remaining)) return look.colors.wrong;
    if (remaining <= 10) return look.colors.warning;
    return color ?? look.colors.accent;
  }

  /// A bomb with the time on it and its fuse burning down around it. In the
  /// last seconds the bomb itself takes the wrong colour.
  ///
  /// The fuse is the progress ring every look has, with the key tests find
  /// it by, and its value is the share of time left.
  @override
  Widget timer(BuildContext context, LookTimer props) {
    final look = context.look;
    final colors = look.colors;
    final share = (props.total > 0 ? props.remaining / props.total : 1.0).clamp(
      0.0,
      1.0,
    );
    final digits = '${props.remaining}';
    final size = props.size;
    final urgent = timerUrgent(props.remaining);
    final state = timerColor(look, props.remaining, props.color);
    final line = math.min(fineLine(look), size * 0.06);
    final stroke = size * 0.1;

    Widget bomb = SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: ComicBombPainter(
          body: urgent ? state : ComicColors.k,
          line: colors.outline,
          lineWidth: line,
          shine: ComicColors.shine.withValues(alpha: 0.42),
          // Between the fuse and the number.
          shineRadius: size / 2 - line - stroke * 2,
          shineWidth: size * 0.04,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Padding(
              padding: EdgeInsets.all(line),
              child: SizedBox.expand(
                child: CircularProgressIndicator(
                  key: props.indicatorKey,
                  value: share,
                  backgroundColor: (urgent ? ComicColors.k : ComicColors.cream)
                      .withValues(alpha: 0.25),
                  color: urgent ? ComicColors.cream : state,
                  strokeWidth: stroke,
                  strokeAlign: CircularProgressIndicator.strokeAlignInside,
                  strokeCap: StrokeCap.round,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(line + stroke * 2.4),
              // Keeps the number inside the bomb at any text size.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  digits,
                  maxLines: 1,
                  style: look.text.numeric(
                    size * (digits.length >= 3 ? 0.26 : 0.4),
                    color: urgent ? inkOn(look, state) : ComicColors.cream,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    // The pulse loops, so it must not exist in tests.
    if (timerPulses(look, props.remaining) && !isInTest) {
      bomb = timerPulse(look, bomb);
    }
    return bomb;
  }

  /// The empty part of a bar is the paper.
  @override
  Color trackColor(LookData look) => look.colors.background;

  /// The default bar inside a fine ink frame. The frame shows between the
  /// steps of a bar that is drawn in steps.
  @override
  Widget progress(BuildContext context, LookProgress props) {
    final look = context.look;
    final line = fineLine(look);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: look.colors.outline,
        borderRadius: BorderRadius.circular(
          math.min(props.height / 2, look.shape.radiusSmall) + line,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(line),
        child: super.progress(context, props),
      ),
    );
  }

  // Score pill

  /// The points just gained, as lettering: the accent colour for a gain,
  /// the wrong colour for a loss.
  @override
  Widget scoreDelta(LookData look, LookScorePill props, int delta) {
    const size = 20.0;
    // Left to right in every language, so the sign stays in front.
    final text = Text(
      delta < 0 ? '$delta' : '+$delta',
      textDirection: TextDirection.ltr,
      style: look.text.numeric(
        size,
        color: delta < 0 ? look.colors.wrong : look.colors.accent,
        weight: FontWeight.w900,
        shadows: letteringShadows(look, size),
      ),
    );
    return isInTest ? text : scoreDeltaFloat(look, props, text);
  }

  /// A label in the accent colour, a little askew: question number and
  /// score in ink.
  @override
  Widget scorePill(BuildContext context, LookScorePill props) {
    final look = context.look;
    final colors = look.colors;
    final ink = colors.onAccent;
    final pill = tiltedBy(
      look,
      -0.5,
      LookBox(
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
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Q${props.questionNumber}',
                style: look.text.label(13, color: ink),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: fineLine(look),
                height: 14,
                child: ColoredBox(color: ink),
              ),
              const SizedBox(width: 8),
              Text('${props.score}', style: look.text.numeric(19, color: ink)),
            ],
          ),
        ),
      ),
    );
    return withScoreDelta(look, props, pill);
  }

  // Marks

  /// The right or wrong mark is a small burst in the feedback colour (or in
  /// [LookMark.color]) with the project's icon for right or wrong on it.
  @override
  Widget mark(BuildContext context, LookMark props) {
    final look = context.look;
    final colors = look.colors;
    final size = props.size;
    final fill = props.color ?? (props.correct ? colors.correct : colors.wrong);
    final small = size < 22;
    return markSemantics(
      props,
      ComicBurst(
        size: size,
        points: small ? 8 : 12,
        inner: small ? 34 : 38,
        fill: fill,
        line: colors.outline,
        lineWidth: math.min(fineLine(look), size * 0.07),
        child: Icon(
          props.correct ? Icons.check_circle_rounded : Icons.cancel_rounded,
          size: size * 0.6,
          color: inkOn(look, fill),
        ),
      ),
    );
  }

  // Motion

  /// Confetti in the colours of the page: accent, primary, secondary, the
  /// green of the fourth answer, and ink.
  @override
  List<Color> celebrationColors(LookData look) {
    final colors = look.colors;
    return [
      colors.accent,
      colors.primary,
      colors.secondary,
      colors.answer(3),
      colors.ink,
    ];
  }

  // Home

  /// The play control is a raised panel filled with the first colour of its
  /// sunburst.
  @override
  LookBoxStyle playControlStyle(LookData look, {bool enabled = true}) {
    final box = boxStyle(
      look,
      LookBoxRequest(
        radius: look.radiusLarge,
        role: LookSurfaceRole.raised,
        boxed: true,
      ),
    );
    return enabled
        ? box.copyWith(fill: heroRays(look).$1)
        : disabledStyle(look, box);
  }

  /// The cover of the comic: a panel with a sunburst and halftone dots, the
  /// icon on a burst in the primary colour and the label as lettering.
  @override
  Widget playControl(BuildContext context, LookPlayControl props) {
    final look = context.look;
    final colors = look.colors;
    final motion = look.motion;
    final enabled = props.onTap != null;
    final style = playControlStyle(look, enabled: enabled);
    final sublabel = props.sublabel;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    const padding = EdgeInsets.symmetric(horizontal: 14, vertical: 12);
    const burstSize = 64.0;
    const labelSize = 30.0;
    final depth = look.shape.edgeDepth * 0.5;

    final burst = ComicBurst(
      size: burstSize,
      points: 14,
      inner: 39,
      wobble: 1.4,
      fill: enabled ? colors.primary : colors.background,
      line: enabled ? colors.outline : colors.inkFaint,
      lineWidth: look.shape.borderWidth,
      shadow: enabled ? colors.shadow : null,
      shadowOffset: Offset(depth, depth),
      child: Icon(
        props.icon,
        size: 34,
        color: enabled ? colors.onPrimary : colors.inkFaint,
      ),
    );
    final label = Text(
      look.text.headingCase(props.label),
      maxLines: 1,
      softWrap: false,
      style: enabled
          ? lettering(look, labelSize, fill: brandInk(look))
          : plainDisplay(look, labelSize, color: colors.inkFaint),
    );

    return LookPressRegion(
      tapKey: props.controlKey,
      onTap: props.onTap,
      button: true,
      semanticLabel: props.semanticLabel,
      pressedScale: motion.pressScale,
      duration: motion.fast,
      curve: motion.enter,
      builder: (context, pressed) => ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 88),
        child: LookBox(
          style: style,
          pressed: pressed,
          duration: motion.fast,
          curve: motion.enter,
          child: ClipRRect(
            borderRadius: insetRadius(style.radius, look.shape.borderWidth),
            child: CustomPaint(
              painter: enabled
                  ? ComicHeroPainter(
                      rays: heroRays(look).$2,
                      dots: heroDots(look),
                      // The rays start behind the burst.
                      inset: padding.left + burstSize / 2,
                      fromRight: rtl,
                    )
                  : null,
              child: Padding(
                padding: padding,
                child: Row(
                  children: [
                    burst,
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: AlignmentDirectional.centerStart,
                            child: Padding(
                              padding: letteringPadding(labelSize),
                              child: label,
                            ),
                          ),
                          if (sublabel != null)
                            Text(
                              sublabel,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: look.text.body(
                                13,
                                color: enabled ? colors.ink : colors.inkFaint,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// A mode is a plain panel. Its colour is on the box of its picture, not
  /// in its shadow.
  @override
  LookBoxStyle modeTileStyle(
    LookData look, {
    required Color mark,
    bool locked = false,
  }) {
    return boxStyle(
      look,
      LookBoxRequest(radius: look.radiusLarge, boxed: true),
    );
  }

  /// A panel of the page: the picture of the mode on a box in its colour
  /// that leans back, a note on a paper label, the name in the display face.
  /// The panel itself leans a little, one way or the other.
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
              tiltedBy(
                look,
                5 / 3,
                SizedBox(
                  width: 44,
                  height: 44,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: mark,
                      borderRadius: look.radiusMedium,
                      border: Border.all(
                        color: colors.outline,
                        width: look.shape.borderWidth,
                      ),
                    ),
                    child: Center(
                      child: IconTheme.merge(
                        data: IconThemeData(color: inkOn(look, mark), size: 24),
                        child: art,
                      ),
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
                            color: colors.background,
                            borderRadius: stadium,
                            border: Border.all(
                              color: colors.outline,
                              width: fineLine(look),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            child: Text(
                              badge,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: look.text.label(11, color: colors.ink),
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
          style: plainDisplay(look, 21, color: colors.ink, height: 1.1),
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

    // Neighbours lean opposite ways, as far as their keys tell them apart:
    // -0.8 or 0.7 degrees in the prototype.
    final key = props.tileKey ?? props.key;
    final share = key == null
        ? 0.0
        : key.hashCode.isEven
        ? 4 / 15
        : -7 / 30;
    return tiltedBy(
      look,
      share,
      LookPressRegion(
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
          // A locked mode can be tapped to unlock it, but it stands back.
          child: props.locked ? Opacity(opacity: 0.6, child: content) : content,
        ),
      ),
    );
  }

  // Play feedback

  /// The streak is a sound effect: a burst with a flame on it and the label
  /// as lettering, askew.
  @override
  Widget streakCallout(BuildContext context, LookStreakCallout props) {
    final look = context.look;
    final colors = look.colors;
    const labelSize = 26.0;
    final depth = look.shape.edgeDepth * 0.4;
    Widget callout = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ComicBurst(
          size: 42,
          points: 12,
          inner: 36,
          wobble: 1.5,
          fill: colors.primary,
          line: colors.outline,
          lineWidth: fineLine(look),
          shadow: colors.shadow,
          shadowOffset: Offset(depth, depth),
          child: Icon(
            Icons.local_fire_department_rounded,
            size: 20,
            color: colors.onPrimary,
          ),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: letteringPadding(labelSize),
              child: Text(
                props.label,
                maxLines: 1,
                softWrap: false,
                style: lettering(look, labelSize),
              ),
            ),
          ),
        ),
      ],
    );
    callout = tilted(look, callout);
    // It pops in once. In tests it is simply there.
    if (look.motion.bounce && !isInTest) callout = streakPop(look, callout);
    return Semantics(liveRegion: true, child: callout);
  }

  // Results

  /// Three drawn stars: an earned one in the accent colour with an ink
  /// outline, a hard shadow and a shine; a missed one is its place, dashed.
  /// The outer two lean away from the middle one, which is larger.
  @override
  Widget resultStars(LookData look, int stars, {String? label}) {
    final colors = look.colors;
    final earned = stars.clamp(0, 3);
    final depth = look.shape.edgeDepth * 0.5;
    return Semantics(
      label: label ?? '$earned / 3',
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (var index = 0; index < 3; index++)
              Transform.rotate(
                angle: (index - 1) * 10 * math.pi / 180,
                child: ComicBurst(
                  size: index == 1 ? 62 : 48,
                  points: 5,
                  inner: 21,
                  fill: index < earned ? colors.accent : colors.surface,
                  line: colors.outline,
                  lineWidth: fineLine(look),
                  shadow: index < earned ? colors.shadow : null,
                  shadowOffset: Offset(depth, depth),
                  dashed: index >= earned,
                  shine: index < earned ? ComicColors.shine : null,
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// A stamp in the primary colour, pressed on askew: the prototype turns
  /// it 8 degrees where a callout has 3.
  @override
  Widget newBestBadge(LookData look, String? label) {
    final colors = look.colors;
    final ink = colors.onPrimary;
    return tiltedBy(
      look,
      8 / 3,
      LookBox(
        style: boxStyle(
          look,
          LookBoxRequest(
            radius: chipRadius(look),
            tone: LookBoxTone.filled,
            mark: colors.primary,
            boxed: true,
            depthScale: 0.5,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.emoji_events_rounded, size: 16, color: ink),
            if (label != null) ...[
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: plainDisplay(look, 17, color: ink, spacing: 0.07),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// The last page: stars, the verdict as lettering, the character saying
  /// the second line in a speech bubble, the score on a label in the accent
  /// colour and the stamp for a new best under it.
  @override
  Widget resultsHeader(BuildContext context, LookResultsHeader props) {
    final look = context.look;
    final colors = look.colors;
    final stars = props.stars;
    final subtitle = props.subtitle;
    final score = props.score;
    final scoreLabel = props.scoreLabel;
    final hasMascot = look.spec.mascot != null;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (stars != null) ...[
          resultStars(look, stars, label: props.starsLabel),
          const SizedBox(height: 10),
        ],
        LookHeading(
          props.title,
          level: LookHeadingLevel.hero,
          accent: LookAccent.neutral,
          textAlign: TextAlign.center,
          maxLines: 2,
        ),
        if (hasMascot && subtitle != null) ...[
          const SizedBox(height: 10),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              LookMascot(mood: props.mood, size: 84),
              Flexible(
                child: ComicBubble(
                  child: Text(subtitle, style: look.text.body(15)),
                ),
              ),
            ],
          ),
        ] else if (hasMascot) ...[
          const SizedBox(height: 8),
          LookMascot(mood: props.mood),
        ] else if (subtitle != null) ...[
          const SizedBox(height: 6),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: look.text.body(15, color: colors.inkSoft),
          ),
        ],
        if (score != null) ...[
          const SizedBox(height: 12),
          LookBox(
            style: boxStyle(
              look,
              LookBoxRequest(
                radius: look.radiusLarge,
                tone: LookBoxTone.filled,
                mark: colors.accent,
                boxed: true,
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    '$score',
                    maxLines: 1,
                    style: look.text.numeric(44, color: colors.onAccent),
                  ),
                ),
                if (scoreLabel != null)
                  Text(
                    scoreLabel,
                    textAlign: TextAlign.center,
                    style: look.text.label(12, color: colors.onAccent),
                  ),
              ],
            ),
          ),
        ],
        if (props.isNewBest) ...[
          const SizedBox(height: 12),
          newBestBadge(look, props.newBestLabel),
        ],
      ],
    );
  }
}
