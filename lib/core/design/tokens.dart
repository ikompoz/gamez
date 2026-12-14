/// Design tokens — the single source of visual truth for the app.
///
/// Games must not invent their own spacing, radii, or durations. Anything a
/// game needs visually should exist here first; if it doesn't, add it here
/// rather than hardcoding a value in a game screen.
///
/// Board colors are the one deliberate exception: puzzle boards carry meaning
/// in their palette (a 2048 tile value, a Sudoku conflict), so those live in
/// [GameColors] as named semantic roles rather than raw hex in game files.
library;

import 'package:flutter/material.dart';

import '../../app/looks/look_theme.dart';

/// Spacing scale. 4pt base — every gap in the app is one of these.
abstract final class Insets {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

/// Corner radii.
abstract final class Corners {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double pill = 999;

  static const BorderRadius smAll = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius mdAll = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgAll = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius pillAll = BorderRadius.all(Radius.circular(pill));
}

/// Animation durations. Named by intent, not by number, so timing stays
/// consistent when it is tuned later.
abstract final class Motion {
  /// Immediate feedback: press states, toggles.
  static const Duration instant = Duration(milliseconds: 90);

  /// Standard transition: tile slides, reveals.
  static const Duration quick = Duration(milliseconds: 160);

  /// Deliberate movement the eye should follow.
  static const Duration normal = Duration(milliseconds: 260);

  /// Celebrations and emphasis.
  static const Duration slow = Duration(milliseconds: 450);

  static const Curve standard = Curves.easeOutCubic;
  static const Curve emphasized = Curves.easeOutBack;
  static const Curve decelerate = Curves.decelerate;
}

/// Elevation levels used across cards and overlays.
abstract final class Elevations {
  static const double flat = 0;
  static const double card = 2;
  static const double raised = 6;
  static const double overlay = 12;
}

/// Semantic colors for game boards and outcome states, in the colours of
/// Comic Chaos (Pow).
///
/// These are constants, so games can use them in `const` expressions; a
/// "correct" cell must read as correct in both light and dark. Board and cell
/// colours that follow the player's colour set and theme come from
/// [GameSurface.of].
abstract final class GameColors {
  // Outcome states.
  /// Right: the green that reads on paper (3:1 or more on white).
  static const Color success = Color(0xFF1BA14D);
  static const Color successLight = Color(0xFF20C05C);

  /// Orange, deepened so it reads on paper.
  static const Color warning = Color(0xFFEB6300);
  static const Color danger = Color(0xFFFF3B3B);
  static const Color info = Color(0xFF2D7FF9);

  /// The ink of every outline.
  static const Color ink = Color(0xFF16161D);

  // Board surfaces.
  static const Color boardDark = Color(0xFF1F1F3D);
  static const Color boardLight = Color(0xFFFFFFFF);
  static const Color cellDark = Color(0xFF14142B);
  static const Color cellLight = Color(0xFFFFF6DF);
  static const Color gridLineDark = Color(0x66FFF6DF);
  static const Color gridLineLight = Color(0x5916161D);

  /// Distinct hues for multi-color games (Flow Free, Mastermind, Color Sort):
  /// the comic palette, ordered so neighbours stay apart.
  static const List<Color> palette = [
    Color(0xFF2D7FF9), // blue
    Color(0xFFFFD60A), // yellow
    Color(0xFF20C05C), // green
    Color(0xFFFF3B3B), // red
    Color(0xFF995EF9), // purple
    Color(0xFF00B8D9), // cyan
    Color(0xFFFF9EDB), // pink
    Color(0xFFFF7A1A), // orange
    Color(0xFF9BD02A), // lime
    Color(0xFF1F3A93), // navy
  ];

  /// Returns a stable palette color for [index], wrapping when it exceeds the
  /// palette length.
  static Color paletteAt(int index) => palette[index.abs() % palette.length];
}

/// Board colors of the active look, colour set and theme.
///
/// Lets a game write `GameSurface.of(context).cell` instead of branching on
/// brightness at every call site. In Comic Chaos the board is a panel (white
/// on paper), its cells are the paper, and grid lines are thin ink.
class GameSurface {
  final Color board;
  final Color cell;
  final Color gridLine;

  /// A black square (wall, block, shaded cell): ink on paper, near-black at
  /// night, so it stays darker than the cells around it.
  final Color block;

  /// Numbers and marks drawn on a [block]: paper by day, cream at night.
  final Color onBlock;

  /// A soft tint for cells related to the selection (same row, same word):
  /// pale yellow on paper, a lighter navy at night. Opaque, so a raised
  /// piece can stand on it.
  final Color highlight;

  const GameSurface({
    required this.board,
    required this.cell,
    required this.gridLine,
    required this.block,
    required this.onBlock,
    required this.highlight,
  });

  static GameSurface of(BuildContext context) {
    final look = context.look;
    final colors = look.colors;
    final dark = look.isDark;
    return GameSurface(
      board: colors.surface,
      cell: colors.background,
      gridLine: colors.outline.withValues(alpha: 0.35),
      block: dark ? colors.shadow : colors.ink,
      onBlock: dark ? colors.ink : colors.surface,
      highlight: dark
          ? Color.alphaBlend(
              colors.ink.withValues(alpha: 0.14),
              colors.background,
            )
          : Color.alphaBlend(
              colors.accent.withValues(alpha: 0.3),
              colors.background,
            ),
    );
  }
}
