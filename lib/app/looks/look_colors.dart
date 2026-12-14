// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

/// The colour a component leans on. [neutral] means the plain surface and ink
/// of the look; every other value picks one semantic colour of [LookColors].
enum LookAccent {
  neutral,
  primary,
  secondary,
  accent,
  correct,
  wrong,
  warning,
  gold,
}

/// The colours of one colour set of a look in one brightness.
///
/// Every colour has a role. Screens ask for a role and never hold a colour of
/// their own, which is what lets a look change them all at once.
@immutable
class LookColors {
  const LookColors({
    required this.background,
    required this.backgroundAlt,
    required this.surface,
    required this.surfaceVariant,
    required this.outline,
    required this.ink,
    required this.inkSoft,
    required this.inkFaint,
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    required this.accent,
    required this.onAccent,
    required this.correct,
    required this.onCorrect,
    required this.wrong,
    required this.onWrong,
    required this.warning,
    required this.gold,
    required this.skipped,
    required this.answers,
    required this.onAnswer,
    this.onAnswers,
    this.modes,
    this.onModes,
    required this.shadow,
    required this.glow,
    required this.scrim,
  });

  // Canvas

  /// The page behind everything.
  final Color background;

  /// Second colour of the page: the end of its gradient or the colour of its
  /// pattern. Equal to [background] for a flat page.
  final Color backgroundAlt;

  /// Cards, panels and sheets.
  final Color surface;

  /// Inset areas inside a surface: fields, tracks, quiet tiles.
  final Color surfaceVariant;

  /// Borders and dividers.
  final Color outline;

  // Text

  /// Main text on [background] and [surface].
  final Color ink;

  /// Secondary text.
  final Color inkSoft;

  /// Hints and captions.
  final Color inkFaint;

  // Brand

  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color onSecondary;

  /// A third colour for highlights such as the streak callout.
  final Color accent;
  final Color onAccent;

  // Feedback

  final Color correct;
  final Color onCorrect;
  final Color wrong;
  final Color onWrong;
  final Color warning;

  /// Scores, stars and best-score badges.
  final Color gold;

  /// A question that was skipped or timed out.
  final Color skipped;

  // Answers

  /// The four answer colours, A to D.
  final List<Color> answers;

  /// Text and icons on an answer colour.
  final Color onAnswer;

  /// Text and icons on each of the four answer colours, for a look whose
  /// answer colours cannot share one. Null means [onAnswer] on all four.
  final List<Color>? onAnswers;

  // Modes

  /// One colour per game mode (eight), in the order of the modes' colour
  /// index in `quiz_module_registry.dart`. Null: the modes use the answer
  /// colours, shared in pairs.
  final List<Color>? modes;

  /// Text and icons on each mode colour. Null: the more readable of [ink]
  /// and [background] on each.
  final List<Color>? onModes;

  // Effects

  /// Colour of hard edges and drop shadows.
  final Color shadow;

  /// Colour of glows. Looks without glow keep it equal to [primary].
  final Color glow;

  /// Dimming layer behind sheets and dialogs.
  final Color scrim;

  /// Answer colour for the option at [index], wrapping after the fourth.
  Color answer(int index) => answers[index % answers.length];

  /// Text and icon colour on the answer colour at [index].
  Color onAnswerAt(int index) {
    final own = onAnswers;
    return own == null || own.isEmpty ? onAnswer : own[index % own.length];
  }

  /// Colour of the game mode with colour index [index].
  Color mode(int index) {
    final own = modes;
    return own == null || own.isEmpty
        ? answer(index)
        : own[index % own.length];
  }

  /// Text and icon colour on [mode] at [index].
  Color onModeAt(int index) {
    final own = modes;
    if (own == null || own.isEmpty) return onAnswerAt(index);
    final on = onModes;
    return on == null || on.isEmpty
        ? _readableOn(mode(index))
        : on[index % on.length];
  }

  /// Text and icon colour on [fill] when [fill] is one of the mode colours;
  /// otherwise as [onAnswerColor].
  Color onModeColor(Color fill) {
    final index = modes?.indexOf(fill) ?? -1;
    return index < 0 ? onAnswerColor(fill) : onModeAt(index);
  }

  /// Text and icon colour on [fill] when [fill] is one of the answer
  /// colours; [onAnswer] for any other colour.
  Color onAnswerColor(Color fill) {
    final index = answers.indexOf(fill);
    return index < 0 ? onAnswer : onAnswerAt(index);
  }

  /// The colour [accent] stands for. [LookAccent.neutral] is [surface].
  Color fill(LookAccent accent) => switch (accent) {
    LookAccent.neutral => surface,
    LookAccent.primary => primary,
    LookAccent.secondary => secondary,
    LookAccent.accent => this.accent,
    LookAccent.correct => correct,
    LookAccent.wrong => wrong,
    LookAccent.warning => warning,
    LookAccent.gold => gold,
  };

  /// Text and icon colour on top of [fill] for the same [accent].
  ///
  /// [warning] and [gold] have no "on" colour of their own. For them this is
  /// the more readable of [ink] and [background], which are always one dark
  /// and one light: in a dark colour set the ink is light, and so are those
  /// two fills.
  Color onFill(LookAccent accent) => switch (accent) {
    LookAccent.neutral => ink,
    LookAccent.primary => onPrimary,
    LookAccent.secondary => onSecondary,
    LookAccent.accent => onAccent,
    LookAccent.correct => onCorrect,
    LookAccent.wrong => onWrong,
    LookAccent.warning => _readableOn(warning),
    LookAccent.gold => _readableOn(gold),
  };

  Color _readableOn(Color fill) {
    final solid = fill.a < 1 ? Color.alphaBlend(fill, background) : fill;
    final onFill = solid.computeLuminance() + 0.05;
    double ratio(Color text) {
      final onText = text.computeLuminance() + 0.05;
      return onText > onFill ? onText / onFill : onFill / onText;
    }

    return ratio(ink) >= ratio(background) ? ink : background;
  }

  /// The colour to use for [accent] as text or line on a plain surface.
  /// [LookAccent.neutral] is [ink].
  Color tint(LookAccent accent) =>
      accent == LookAccent.neutral ? ink : fill(accent);

  LookColors copyWith({
    Color? background,
    Color? backgroundAlt,
    Color? surface,
    Color? surfaceVariant,
    Color? outline,
    Color? ink,
    Color? inkSoft,
    Color? inkFaint,
    Color? primary,
    Color? onPrimary,
    Color? secondary,
    Color? onSecondary,
    Color? accent,
    Color? onAccent,
    Color? correct,
    Color? onCorrect,
    Color? wrong,
    Color? onWrong,
    Color? warning,
    Color? gold,
    Color? skipped,
    List<Color>? answers,
    Color? onAnswer,
    List<Color>? onAnswers,
    List<Color>? modes,
    List<Color>? onModes,
    Color? shadow,
    Color? glow,
    Color? scrim,
  }) {
    return LookColors(
      background: background ?? this.background,
      backgroundAlt: backgroundAlt ?? this.backgroundAlt,
      surface: surface ?? this.surface,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      outline: outline ?? this.outline,
      ink: ink ?? this.ink,
      inkSoft: inkSoft ?? this.inkSoft,
      inkFaint: inkFaint ?? this.inkFaint,
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      correct: correct ?? this.correct,
      onCorrect: onCorrect ?? this.onCorrect,
      wrong: wrong ?? this.wrong,
      onWrong: onWrong ?? this.onWrong,
      warning: warning ?? this.warning,
      gold: gold ?? this.gold,
      skipped: skipped ?? this.skipped,
      answers: answers ?? this.answers,
      onAnswer: onAnswer ?? this.onAnswer,
      onAnswers: onAnswers ?? this.onAnswers,
      modes: modes ?? this.modes,
      onModes: onModes ?? this.onModes,
      shadow: shadow ?? this.shadow,
      glow: glow ?? this.glow,
      scrim: scrim ?? this.scrim,
    );
  }

  /// Every colour with the name of its role, for tests that walk all of them.
  Map<String, Color> get byRole => {
    'background': background,
    'backgroundAlt': backgroundAlt,
    'surface': surface,
    'surfaceVariant': surfaceVariant,
    'outline': outline,
    'ink': ink,
    'inkSoft': inkSoft,
    'inkFaint': inkFaint,
    'primary': primary,
    'onPrimary': onPrimary,
    'secondary': secondary,
    'onSecondary': onSecondary,
    'accent': accent,
    'onAccent': onAccent,
    'correct': correct,
    'onCorrect': onCorrect,
    'wrong': wrong,
    'onWrong': onWrong,
    'warning': warning,
    'gold': gold,
    'skipped': skipped,
    'answerA': answers[0],
    'answerB': answers[1],
    'answerC': answers[2],
    'answerD': answers[3],
    'onAnswer': onAnswer,
    'onAnswerA': onAnswerAt(0),
    'onAnswerB': onAnswerAt(1),
    'onAnswerC': onAnswerAt(2),
    'onAnswerD': onAnswerAt(3),
    if (modes != null && modes!.isNotEmpty)
      for (var i = 0; i < modes!.length; i++) ...{
        'mode$i': modes![i],
        'onMode$i': onModeAt(i),
      },
    'shadow': shadow,
    'glow': glow,
    'scrim': scrim,
  };

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LookColors && mapEquals(other.byRole, byRole);
  }

  @override
  int get hashCode => Object.hashAll(byRole.values);
}
