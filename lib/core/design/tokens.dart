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

/// Semantic colors for game boards and outcome states.
///
/// These are intentionally independent of the Material [ColorScheme]: a
/// "correct" cell must read as correct in both light and dark mode, and must
/// not shift when the app's seed color changes.
abstract final class GameColors {
  // Outcome states.
  static const Color success = Color(0xFF2E7D57);
  static const Color successLight = Color(0xFF4CAF7D);
  static const Color warning = Color(0xFFE8A317);
  static const Color danger = Color(0xFFD1495B);
  static const Color info = Color(0xFF4A7FE0);

  // Board surfaces.
  static const Color boardDark = Color(0xFF2A2D3A);
  static const Color boardLight = Color(0xFFE8E6E1);
  static const Color cellDark = Color(0xFF373B4D);
  static const Color cellLight = Color(0xFFF5F3EF);
  static const Color gridLineDark = Color(0xFF4A4F63);
  static const Color gridLineLight = Color(0xFFCFCBC3);

  /// Distinct hues for multi-color games (Flow Free, Mastermind, Color Sort).
  /// Ordered so that adjacent entries stay distinguishable, including for the
  /// most common forms of color vision deficiency.
  static const List<Color> palette = [
    Color(0xFF4A7FE0), // blue
    Color(0xFFE8A317), // amber
    Color(0xFF2E9E6B), // green
    Color(0xFFD1495B), // red
    Color(0xFF9B5DE5), // purple
    Color(0xFF00B4D8), // cyan
    Color(0xFFF15BB5), // pink
    Color(0xFF7F8C3A), // olive
    Color(0xFFE07A5F), // terracotta
    Color(0xFF3D5A80), // navy
  ];

  /// Returns a stable palette color for [index], wrapping when it exceeds the
  /// palette length.
  static Color paletteAt(int index) =>
      palette[index.abs() % palette.length];
}

/// Board colors resolved for the current brightness.
///
/// Lets a game write `GameSurface.of(context).cell` instead of branching on
/// brightness at every call site.
class GameSurface {
  final Color board;
  final Color cell;
  final Color gridLine;

  const GameSurface({
    required this.board,
    required this.cell,
    required this.gridLine,
  });

  static const GameSurface _dark = GameSurface(
    board: GameColors.boardDark,
    cell: GameColors.cellDark,
    gridLine: GameColors.gridLineDark,
  );

  static const GameSurface _light = GameSurface(
    board: GameColors.boardLight,
    cell: GameColors.cellLight,
    gridLine: GameColors.gridLineLight,
  );

  static GameSurface of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? _dark : _light;
}
