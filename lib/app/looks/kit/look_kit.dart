// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'package:flutter/material.dart';
import 'package:gamez/app/looks/look_colors.dart';
import 'package:gamez/app/looks/look_theme.dart';

// How this file works
//
// Every component a look may draw its own way is a small widget declared
// here: LookSurface, LookButton, LookTile and so on. Such a widget holds no
// drawing code. Its build method hands itself to the kit of the active look:
//
//   context.look.kit.surface(context, this)
//
// Screens use these widgets and nothing else from the look system. A look
// changes how they are drawn by overriding methods of [LookKit]; what it
// does not override comes from DefaultKit, which draws from the tokens.
//
// A kit method must never return the widget it was given (that would
// recurse). It returns ordinary Flutter widgets.

/// The components a look can draw. One instance per look, without state.
abstract class LookKit {
  const LookKit();

  /// The page behind a screen.
  Widget background(BuildContext context, LookBackground props);

  /// A card, panel, sheet or toast.
  Widget surface(BuildContext context, LookSurface props);

  /// Press feedback around any tappable content.
  Widget pressable(BuildContext context, LookPressable props);

  Widget button(BuildContext context, LookButton props);
  Widget iconButton(BuildContext context, LookIconButton props);
  Widget chip(BuildContext context, LookChip props);

  /// An answer, a true/false choice, a letter, a pair item, a word or an
  /// option: anything the player picks during a game.
  Widget tile(BuildContext context, LookTile props);

  Widget heading(BuildContext context, LookHeading props);
  Widget timer(BuildContext context, LookTimer props);
  Widget progress(BuildContext context, LookProgress props);
  Widget scorePill(BuildContext context, LookScorePill props);

  /// The right or wrong mark.
  Widget mark(BuildContext context, LookMark props);

  Widget spinner(BuildContext context, LookSpinner props);

  /// How content arrives when a screen opens.
  Widget entrance(BuildContext context, LookEntrance props);

  /// How a good result is celebrated.
  Widget celebration(BuildContext context, LookCelebration props);

  /// The character of the look. Looks without one return an empty box.
  Widget mascot(BuildContext context, LookMascot props);

  /// The one big Play control on Home.
  Widget playControl(BuildContext context, LookPlayControl props);

  /// A game mode on Home.
  Widget modeTile(BuildContext context, LookModeTile props);

  /// "3 in a row" during play.
  Widget streakCallout(BuildContext context, LookStreakCallout props);

  /// The top of the results screen: verdict, score, stars.
  Widget resultsHeader(BuildContext context, LookResultsHeader props);

  /// One figure with its label, on results and Home.
  Widget statTile(BuildContext context, LookStatTile props);
}

// Background

/// The page behind a screen. Put it at the root of a Scaffold body.
class LookBackground extends StatelessWidget {
  const LookBackground({
    super.key,
    this.child,
    this.padding,
    this.alignment = Alignment.topCenter,
  });

  final Widget? child;
  final EdgeInsetsGeometry? padding;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) =>
      context.look.kit.background(context, this);
}

// Surface

/// What a surface is used for. A look may draw each role differently.
enum LookSurfaceRole {
  /// A content section. The default.
  card,

  /// A section that should stand out from its neighbours.
  raised,

  /// A quiet area inside another surface.
  inset,

  /// The card that holds the question.
  prompt,

  /// A bottom sheet or dialog body.
  sheet,

  /// A short message that floats over the screen.
  toast,
}

/// A card, panel, sheet or toast.
class LookSurface extends StatelessWidget {
  const LookSurface({
    super.key,
    required this.child,
    this.role = LookSurfaceRole.card,
    this.accent = LookAccent.neutral,
    this.color,
    this.filled = false,
    this.selected = false,
    this.padding = const EdgeInsets.all(16),
    this.radius,
  });

  final Widget child;
  final LookSurfaceRole role;

  /// The colour that marks this surface: its glow, border or edge. With
  /// [LookAccent.neutral] the surface is plain.
  final LookAccent accent;

  /// A colour that replaces the one [accent] stands for, such as the colour
  /// of a game mode.
  final Color? color;

  /// Fill the surface with the marking colour instead of only edging it.
  /// Content should then use `colors.onFill(accent)`.
  final bool filled;

  /// The surface is the chosen one of a group.
  final bool selected;

  final EdgeInsetsGeometry padding;

  /// Corner radius. The look's own radius for the role when null.
  final double? radius;

  @override
  Widget build(BuildContext context) => context.look.kit.surface(context, this);
}

// Pressable

typedef LookPressableBuilder =
    Widget Function(BuildContext context, bool pressed, Widget? child);

/// Press feedback of the active look around any tappable content.
class LookPressable extends StatelessWidget {
  const LookPressable({
    super.key,
    this.child,
    this.builder,
    this.onTap,
    this.onLongPress,
    this.enabled = true,
    this.behavior = HitTestBehavior.opaque,
    this.semanticLabel,
  }) : assert(child != null || builder != null);

  final Widget? child;

  /// Builds the content with the pressed state, for content that changes
  /// while it is held down.
  final LookPressableBuilder? builder;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool enabled;
  final HitTestBehavior behavior;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) =>
      context.look.kit.pressable(context, this);
}

// Button

enum LookButtonKind {
  /// The main action of a screen.
  primary,

  /// An action next to the main one.
  secondary,

  /// A low-key action: text only, or nearly.
  quiet,
}

enum LookButtonSize { small, medium, large }

/// A button with a label, an icon or both.
class LookButton extends StatelessWidget {
  const LookButton({
    super.key,
    this.label,
    this.icon,
    this.child,
    required this.onTap,
    this.kind = LookButtonKind.primary,
    this.size = LookButtonSize.medium,
    this.accent = LookAccent.primary,
    this.color,
    this.enabled = true,
    this.loading = false,
    this.expand = false,
    this.semanticLabel,
    this.buttonKey,
  }) : assert(label != null || icon != null || child != null);

  final String? label;
  final IconData? icon;

  /// Content that replaces [label] and [icon].
  final Widget? child;

  /// Null draws the button as disabled.
  final VoidCallback? onTap;
  final LookButtonKind kind;
  final LookButtonSize size;
  final LookAccent accent;

  /// A colour that replaces the one [accent] stands for.
  final Color? color;
  final bool enabled;

  /// Shows a progress indicator in place of the icon and ignores taps.
  final bool loading;

  /// Take the full width that is offered.
  final bool expand;
  final String? semanticLabel;

  /// Key for the element that receives the tap, for tests.
  final Key? buttonKey;

  @override
  Widget build(BuildContext context) => context.look.kit.button(context, this);
}

/// A button that is only an icon.
class LookIconButton extends StatelessWidget {
  const LookIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.tooltip,
    this.accent = LookAccent.neutral,
    this.color,
    this.filled = false,
    this.size = 44,
    this.buttonKey,
  });

  final IconData icon;
  final VoidCallback? onTap;

  /// Also the label read out by screen readers.
  final String? tooltip;
  final LookAccent accent;
  final Color? color;

  /// Draw a filled disc or box behind the icon.
  final bool filled;

  /// Width and height of the touch target.
  final double size;
  final Key? buttonKey;

  @override
  Widget build(BuildContext context) =>
      context.look.kit.iconButton(context, this);
}

// Chip

/// A small pill: a filter, a tag, a choice among a few.
class LookChip extends StatelessWidget {
  const LookChip({
    super.key,
    required this.label,
    this.icon,
    this.leading,
    this.selected = false,
    this.onTap,
    this.accent = LookAccent.primary,
    this.color,
    this.semanticLabel,
  });

  final String label;
  final IconData? icon;

  /// A widget in front of the label that replaces [icon].
  final Widget? leading;
  final bool selected;
  final VoidCallback? onTap;
  final LookAccent accent;
  final Color? color;

  /// Read out by screen readers in place of [label], for a chip whose label
  /// alone says too little (a count, or an icon and a count). Localized by
  /// the caller. Null reads [label].
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) => context.look.kit.chip(context, this);
}

// Tile

enum LookTileState {
  /// Waiting to be picked.
  idle,

  /// Picked, not yet judged.
  selected,

  /// Judged right, or revealed as the right one.
  correct,

  /// Picked and judged wrong.
  wrong,

  /// Not picked and no longer relevant.
  dimmed,

  /// Cannot be picked.
  disabled,
}

enum LookTileShape {
  /// A full-width answer or word.
  block,

  /// A single letter or a small square item.
  key,

  /// A short option that sits in a wrapping row.
  pill,
}

/// Anything the player picks during a game.
///
/// The state is always shown by more than colour: a look adds a mark, a
/// border or a change of shape, so it reads without colour vision.
class LookTile extends StatelessWidget {
  const LookTile({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.state = LookTileState.idle,
    this.shape = LookTileShape.block,
    this.color,
    this.leading,
    this.trailing,
    this.padding,
    this.minHeight,
    this.semanticLabel,
    this.tileKey,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final LookTileState state;
  final LookTileShape shape;

  /// The tile's own colour, such as one of the four answer colours. A plain
  /// surface when null.
  final Color? color;

  /// In front of the content: the letter badge of an answer, a picture.
  final Widget? leading;

  /// After the content. A look may put its right or wrong mark here itself
  /// when this is null.
  final Widget? trailing;
  final EdgeInsetsGeometry? padding;
  final double? minHeight;
  final String? semanticLabel;

  /// Key for the element that receives the tap, for tests.
  final Key? tileKey;

  @override
  Widget build(BuildContext context) => context.look.kit.tile(context, this);
}

// Heading

enum LookHeadingLevel {
  /// The biggest text of a screen: a verdict, the app name.
  hero,

  /// The title of a screen, as in an app bar.
  page,

  /// The title of a section or card.
  section,
}

/// A heading in the display face of the look.
class LookHeading extends StatelessWidget {
  const LookHeading(
    this.text, {
    super.key,
    this.level = LookHeadingLevel.page,
    this.accent = LookAccent.primary,
    this.color,
    this.fontSize,
    this.textAlign,
    this.maxLines = 1,
  });

  final String text;
  final LookHeadingLevel level;
  final LookAccent accent;
  final Color? color;

  /// Size that replaces the one of [level].
  final double? fontSize;
  final TextAlign? textAlign;

  /// The text shrinks to fit this many lines.
  final int maxLines;

  @override
  Widget build(BuildContext context) => context.look.kit.heading(context, this);
}

// Timer and progress

/// The countdown of a question or a round.
class LookTimer extends StatelessWidget {
  const LookTimer({
    super.key,
    required this.remaining,
    required this.total,
    this.color,
    this.size = 50,
    this.indicatorKey,
  });

  /// Seconds left.
  final int remaining;

  /// Seconds the countdown started with.
  final int total;

  /// Colour while there is plenty of time. The look's primary when null.
  final Color? color;
  final double size;

  /// Key for the element that shows the remaining share, for tests.
  final Key? indicatorKey;

  @override
  Widget build(BuildContext context) => context.look.kit.timer(context, this);
}

/// A bar that fills from 0 to 1.
class LookProgress extends StatelessWidget {
  const LookProgress({
    super.key,
    required this.value,
    this.accent = LookAccent.primary,
    this.color,
    this.height = 8,
    this.segments,
  });

  /// Between 0 and 1.
  final double value;
  final LookAccent accent;
  final Color? color;
  final double height;

  /// Draw the bar as this many separate steps.
  final int? segments;

  @override
  Widget build(BuildContext context) =>
      context.look.kit.progress(context, this);
}

/// Question number and score during play.
class LookScorePill extends StatelessWidget {
  const LookScorePill({
    super.key,
    required this.score,
    required this.questionNumber,
    this.delta,
  });

  final int score;

  /// The number of the question on screen, starting at 1.
  final int questionNumber;

  /// Points just gained, shown for a moment. Null shows nothing.
  final int? delta;

  @override
  Widget build(BuildContext context) =>
      context.look.kit.scorePill(context, this);
}

// Marks and indicators

/// The right or wrong mark.
class LookMark extends StatelessWidget {
  const LookMark({
    super.key,
    required this.correct,
    this.size = 24,
    this.color,
    this.semanticLabel,
  });

  final bool correct;
  final double size;

  /// The look's correct or wrong colour when null.
  final Color? color;

  /// Read out by screen readers ("Correct", "Wrong"), localized by the
  /// caller. Null keeps the mark out of the semantics tree, for a mark whose
  /// meaning is already read out next to it.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) => context.look.kit.mark(context, this);
}

/// A small "busy" indicator. Never animates in tests.
class LookSpinner extends StatelessWidget {
  const LookSpinner({
    super.key,
    this.size = 36,
    this.accent = LookAccent.primary,
    this.color,
  });

  final double size;
  final LookAccent accent;
  final Color? color;

  @override
  Widget build(BuildContext context) => context.look.kit.spinner(context, this);
}

// Motion

/// How content arrives when a screen opens. Calm looks show it at once.
class LookEntrance extends StatelessWidget {
  const LookEntrance({
    super.key,
    required this.child,
    this.index = 0,
    this.axis = Axis.vertical,
    this.enabled = true,
  });

  final Widget child;

  /// Position in a list, for a staggered start.
  final int index;

  /// Direction the content travels along.
  final Axis axis;
  final bool enabled;

  @override
  Widget build(BuildContext context) =>
      context.look.kit.entrance(context, this);
}

/// Celebrates a good result around or above [child]. Calm looks only show
/// [child]. Never animates in tests.
class LookCelebration extends StatelessWidget {
  const LookCelebration({
    super.key,
    this.child,
    this.active = true,
    this.intensity = 1,
  });

  final Widget? child;
  final bool active;

  /// From 0 (a nod) to 1 (the best possible result).
  final double intensity;

  @override
  Widget build(BuildContext context) =>
      context.look.kit.celebration(context, this);
}

// Mascot

enum LookMascotMood { idle, happy, sad, thinking, cheering }

/// The character of the active look. Takes no space in looks without one.
class LookMascot extends StatelessWidget {
  const LookMascot({
    super.key,
    this.mood = LookMascotMood.idle,
    this.size = 96,
  });

  final LookMascotMood mood;
  final double size;

  @override
  Widget build(BuildContext context) => context.look.kit.mascot(context, this);
}

// Home

/// The one big Play control on Home.
class LookPlayControl extends StatelessWidget {
  const LookPlayControl({
    super.key,
    required this.label,
    required this.onTap,
    this.sublabel,
    this.icon = Icons.play_arrow_rounded,
    this.controlKey,
    this.semanticLabel,
  });

  final String label;
  final String? sublabel;
  final VoidCallback? onTap;
  final IconData icon;

  /// Read out by screen readers in place of [label] and [sublabel],
  /// localized by the caller. Null reads [label] and [sublabel].
  final String? semanticLabel;

  /// Key for the element that receives the tap, for tests.
  final Key? controlKey;

  @override
  Widget build(BuildContext context) =>
      context.look.kit.playControl(context, this);
}

/// A game mode on Home.
class LookModeTile extends StatelessWidget {
  const LookModeTile({
    super.key,
    required this.title,
    required this.onTap,
    this.subtitle,
    this.art,
    this.color,
    this.badge,
    this.locked = false,
    this.tileKey,
  });

  /// The plain name of the mode ("Pick the answer").
  final String title;

  /// The short brand name of the mode, or a one-line description.
  final String? subtitle;

  /// Picture or icon of the mode.
  final Widget? art;
  final VoidCallback? onTap;

  /// Colour of the mode. The look's primary when null.
  final Color? color;

  /// A short note in a corner ("New", "2 to 8 players").
  final String? badge;
  final bool locked;

  /// Key for the element that receives the tap, for tests.
  final Key? tileKey;

  @override
  Widget build(BuildContext context) =>
      context.look.kit.modeTile(context, this);
}

// Play feedback

/// "3 in a row" during play. Shown by the caller for a moment.
class LookStreakCallout extends StatelessWidget {
  const LookStreakCallout({
    super.key,
    required this.count,
    required this.label,
  });

  /// Right answers in a row.
  final int count;

  /// The localized text, with the count in it.
  final String label;

  @override
  Widget build(BuildContext context) =>
      context.look.kit.streakCallout(context, this);
}

// Results

/// The top of the results screen.
class LookResultsHeader extends StatelessWidget {
  const LookResultsHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.score,
    this.scoreLabel,
    this.stars,
    this.isNewBest = false,
    this.newBestLabel,
    this.mood = LookMascotMood.happy,
    this.starsLabel,
  });

  /// The verdict ("Well played").
  final String title;
  final String? subtitle;
  final int? score;

  /// What the score is ("points").
  final String? scoreLabel;

  /// From 0 to 3. Null shows no stars.
  final int? stars;
  final bool isNewBest;
  final String? newBestLabel;

  /// Mood of the mascot, in looks that have one.
  final LookMascotMood mood;

  /// What screen readers say for [stars] ("2 of 3 stars"), localized by the
  /// caller. Null reads the bare figures.
  final String? starsLabel;

  @override
  Widget build(BuildContext context) =>
      context.look.kit.resultsHeader(context, this);
}

/// One figure with its label.
class LookStatTile extends StatelessWidget {
  const LookStatTile({
    super.key,
    required this.label,
    required this.value,
    this.icon,
    this.accent = LookAccent.neutral,
    this.color,
  });

  final String label;
  final String value;
  final IconData? icon;
  final LookAccent accent;
  final Color? color;

  @override
  Widget build(BuildContext context) =>
      context.look.kit.statTile(context, this);
}
