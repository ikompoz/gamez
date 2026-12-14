// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:gamez/app/looks/look_theme.dart';

/// The Material theme of a look, built from its tokens.
///
/// It covers what Material widgets draw by themselves: app bars, dialogs,
/// sheets, switches, fields, list tiles, plain buttons. Everything a look
/// draws its own way goes through its kit, not through this theme.
ThemeData lookMaterialTheme(LookData look) {
  final c = look.colors;
  final t = look.text;
  final shape = look.shape;

  final colorScheme = ColorScheme(
    brightness: look.brightness,
    primary: c.primary,
    onPrimary: c.onPrimary,
    secondary: c.secondary,
    onSecondary: c.onSecondary,
    tertiary: c.accent,
    onTertiary: c.onAccent,
    error: c.wrong,
    onError: c.onWrong,
    surface: c.surface,
    onSurface: c.ink,
    onSurfaceVariant: c.inkSoft,
    surfaceContainerHighest: c.surfaceVariant,
    outline: c.outline,
    outlineVariant: c.outline,
    shadow: c.shadow,
    scrim: c.scrim,
    inversePrimary: c.surfaceVariant,
  );

  // Theme text never glows; a heading that should glow is a LookHeading.
  const noShadows = <Shadow>[];
  final textTheme = TextTheme(
    displayLarge: t.display(57, shadows: noShadows),
    displayMedium: t.display(45, shadows: noShadows),
    displaySmall: t.display(36, shadows: noShadows),
    headlineLarge: t.display(32, shadows: noShadows),
    headlineMedium: t.heading(28),
    headlineSmall: t.heading(24),
    titleLarge: t.heading(22),
    titleMedium: t.heading(16, color: c.inkSoft),
    titleSmall: t.heading(14, color: c.inkSoft),
    bodyLarge: t.body(16),
    bodyMedium: t.body(14, color: c.inkSoft),
    bodySmall: t.body(12, color: c.inkFaint),
    labelLarge: t.label(14),
    labelMedium: t.label(12, color: c.inkSoft),
    labelSmall: t.label(11, color: c.inkFaint),
  );

  final OutlinedBorder buttonShape = shape.stadiumButtons
      ? const StadiumBorder()
      : RoundedRectangleBorder(borderRadius: look.radiusMedium);
  final cardShape = RoundedRectangleBorder(borderRadius: look.radiusLarge);
  final smallShape = RoundedRectangleBorder(borderRadius: look.radiusSmall);
  final outlineWidth = math.max(shape.borderWidth, 1.5);
  final fieldBorder = OutlineInputBorder(
    borderRadius: look.radiusSmall,
    borderSide: BorderSide.none,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: look.brightness,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: c.background,
    textTheme: textTheme,
    extensions: [LookThemeTag(look: look.id, paletteId: look.palette.id)],
    iconTheme: IconThemeData(color: c.ink),
    cardTheme: CardThemeData(
      elevation: 0,
      color: c.surface,
      shape: cardShape,
      clipBehavior: Clip.antiAlias,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: buttonShape,
        minimumSize: const Size(0, 52),
        backgroundColor: c.primary,
        foregroundColor: c.onPrimary,
        elevation: 0,
        textStyle: t.label(16),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape: buttonShape,
        minimumSize: const Size(0, 48),
        backgroundColor: c.primary,
        foregroundColor: c.onPrimary,
        textStyle: t.label(16),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: buttonShape,
        minimumSize: const Size(0, 52),
        foregroundColor: c.primary,
        side: BorderSide(color: c.primary, width: outlineWidth),
        textStyle: t.label(16),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: c.primary,
        textStyle: t.label(15),
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: c.surface,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      foregroundColor: c.ink,
      iconTheme: IconThemeData(color: c.inkSoft),
      titleTextStyle: t.heading(22),
    ),
    toggleButtonsTheme: ToggleButtonsThemeData(
      borderRadius: look.radiusSmall,
      selectedColor: c.onPrimary,
      fillColor: c.primary,
      color: c.inkSoft,
      borderColor: c.outline,
      selectedBorderColor: c.primary,
      textStyle: t.label(14),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: c.surface,
      modalBarrierColor: c.scrim,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(shape.radiusLarge),
        ),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: c.surface,
      shape: cardShape,
      titleTextStyle: t.heading(20),
      contentTextStyle: t.body(15, color: c.inkSoft),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: c.ink,
      contentTextStyle: t.body(14, color: c.background),
      shape: smallShape,
      behavior: SnackBarBehavior.floating,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: c.surfaceVariant,
      border: fieldBorder,
      enabledBorder: fieldBorder,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      hintStyle: t.body(14, color: c.inkFaint),
    ),
    listTileTheme: ListTileThemeData(
      shape: smallShape,
      tileColor: Colors.transparent,
      iconColor: c.inkSoft,
      textColor: c.ink,
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return c.primary;
        return c.inkFaint;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return c.primary.withValues(alpha: 0.4);
        }
        return c.surfaceVariant;
      }),
    ),
    chipTheme: ChipThemeData(
      selectedColor: c.primary,
      checkmarkColor: c.onPrimary,
      labelStyle: TextStyle(color: c.ink),
      secondaryLabelStyle: TextStyle(color: c.onPrimary),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(color: c.primary),
    dividerTheme: DividerThemeData(color: c.outline, thickness: 1),
  );
}
