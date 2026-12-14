import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Type for game boards and live values.
///
/// Titles, headings and body copy come from the look (`context.look.text`:
/// Bangers lettering and Comic Neue in Comic Chaos). Digits on boards, scores,
/// timers and move counters use [numeric]: Nunito, bundled with the app, with
/// tabular figures so a value does not jitter sideways as its digits change.
abstract final class AppTypography {
  /// Family of every live value. Bundled under assets/google_fonts/.
  static const String numericFamily = 'Nunito';

  /// Style for a live-updating numeric value (score, timer, moves, a digit on
  /// a board).
  static TextStyle numeric({
    required double size,
    required Color color,
    FontWeight weight = FontWeight.w800,
  }) {
    return GoogleFonts.getFont(
      numericFamily,
      fontSize: size,
      fontWeight: weight,
      color: color,
    ).copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
  }
}
