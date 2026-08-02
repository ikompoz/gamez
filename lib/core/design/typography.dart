import 'package:flutter/material.dart';

/// The app's type ramp.
///
/// Two families by intent:
/// - **Display/UI** uses the platform default for titles and body copy, which
///   reads better than a monospace face at large sizes.
/// - **Numeric** uses tabular monospace so scores, timers, and move counters
///   don't jitter horizontally as digits change — a visible polish detail in a
///   game that updates a score on every tap.
abstract final class AppTypography {
  /// Monospace family used for any value that updates in place.
  ///
  /// No monospace font is bundled with the app, so this names the platform's
  /// built-in family and lists the common alternatives as fallbacks. Declaring
  /// a family that does not exist (the app previously asked for 'RobotoMono'
  /// with no font file present) silently falls back to the proportional system
  /// font, which defeats the tabular figures below.
  static const String numericFamily = 'monospace';

  /// Platform-specific monospace faces, tried in order.
  static const List<String> numericFallback = [
    'Menlo', // macOS / iOS
    'Roboto Mono', // Android
    'Courier New', // Windows / web
    'monospace',
  ];

  static TextTheme textTheme(ColorScheme scheme) {
    return TextTheme(
      displaySmall: TextStyle(
        fontSize: 34,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        color: scheme.onSurface,
      ),
      headlineMedium: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        color: scheme.onSurface,
      ),
      headlineSmall: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: scheme.onSurface,
      ),
      titleLarge: TextStyle(
        fontSize: 19,
        fontWeight: FontWeight.w600,
        color: scheme.onSurface,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: scheme.onSurface,
      ),
      bodyLarge: TextStyle(
        fontSize: 15,
        height: 1.45,
        color: scheme.onSurface,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        height: 1.45,
        color: scheme.onSurfaceVariant,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        height: 1.4,
        color: scheme.onSurfaceVariant,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
        color: scheme.onSurface,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.8,
        color: scheme.onSurfaceVariant,
      ),
    );
  }

  /// Style for a live-updating numeric value (score, timer, moves).
  ///
  /// [tabular] figures keep the width stable as digits change.
  static TextStyle numeric({
    required double size,
    required Color color,
    FontWeight weight = FontWeight.w700,
  }) {
    return TextStyle(
      fontFamily: numericFamily,
      fontFamilyFallback: numericFallback,
      fontSize: size,
      fontWeight: weight,
      color: color,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }
}
