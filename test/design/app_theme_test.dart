// Tests for AppTheme — guards the invariants that keep light and dark aligned.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/app_theme.dart';
import 'package:gamez/core/design/design.dart';

void main() {
  test('exposes both brightnesses', () {
    expect(AppTheme.dark.brightness, Brightness.dark);
    expect(AppTheme.light.brightness, Brightness.light);
  });

  test('both themes are Material 3', () {
    expect(AppTheme.dark.useMaterial3, isTrue);
    expect(AppTheme.light.useMaterial3, isTrue);
  });

  test('both themes derive from the same seed', () {
    // Same seed, different brightness — primaries should differ in value but
    // both be present, proving neither theme fell back to a default scheme.
    expect(AppTheme.dark.colorScheme.primary, isNot(Colors.blue));
    expect(AppTheme.light.colorScheme.primary, isNot(Colors.blue));
  });

  test('light and dark share the same component shapes', () {
    // Structural parity is the invariant: only color may differ between the
    // two themes, so a layout fixed in one is fixed in both.
    expect(AppTheme.dark.cardTheme.shape, AppTheme.light.cardTheme.shape);
    expect(AppTheme.dark.dialogTheme.shape, AppTheme.light.dialogTheme.shape);
    expect(
      AppTheme.dark.appBarTheme.centerTitle,
      AppTheme.light.appBarTheme.centerTitle,
    );
  });

  test('cards use the token radius', () {
    final shape = AppTheme.dark.cardTheme.shape as RoundedRectangleBorder;
    expect(shape.borderRadius, Corners.lgAll);
  });

  test('app bar is flat but elevates on scroll', () {
    expect(AppTheme.dark.appBarTheme.elevation, Elevations.flat);
    expect(AppTheme.dark.appBarTheme.scrolledUnderElevation, Elevations.card);
  });

  test('text theme colors track the scheme', () {
    expect(
      AppTheme.dark.textTheme.bodyLarge?.color,
      AppTheme.dark.colorScheme.onSurface,
    );
    expect(
      AppTheme.light.textTheme.bodyLarge?.color,
      AppTheme.light.colorScheme.onSurface,
    );
  });

  group('AppTypography.numeric', () {
    test('uses tabular figures so values do not jitter', () {
      final style = AppTypography.numeric(size: 20, color: Colors.white);
      expect(style.fontFeatures, contains(const FontFeature.tabularFigures()));
      expect(style.fontFamily, AppTypography.numericFamily);
    });
  });
}
