import 'package:flutter/material.dart';

/// The Gamez layer over the look's Material theme: the Material controls
/// games use by themselves (filled, outlined and elevated buttons, segmented
/// toggles, dialogs, menus) are drawn as comic pieces with an ink outline,
/// so every board's controls match the kit without each game restyling them.
ThemeData comicGameTheme(ThemeData base) {
  final c = base.colorScheme;
  final ink = c.outline;
  final label = base.textTheme.labelLarge!;
  final side = BorderSide(color: ink, width: 2.5);
  const radius = BorderRadius.all(Radius.circular(8));
  const shape = RoundedRectangleBorder(borderRadius: radius);

  ButtonStyle inked(ButtonStyle style) => style.copyWith(
    shape: const WidgetStatePropertyAll(shape),
    side: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.disabled)
          ? side.copyWith(color: ink.withValues(alpha: 0.35))
          : side,
    ),
    elevation: const WidgetStatePropertyAll(0),
    textStyle: WidgetStatePropertyAll(
      label.copyWith(fontSize: 16, fontWeight: FontWeight.w900),
    ),
  );

  return base.copyWith(
    filledButtonTheme: FilledButtonThemeData(
      style: inked(base.filledButtonTheme.style ?? const ButtonStyle()),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: inked(base.elevatedButtonTheme.style ?? const ButtonStyle()),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: inked(
        (base.outlinedButtonTheme.style ?? const ButtonStyle()).copyWith(
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.disabled)
                ? c.onSurface.withValues(alpha: 0.38)
                : c.onSurface,
          ),
          backgroundColor: WidgetStatePropertyAll(c.surface),
        ),
      ),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        side: WidgetStatePropertyAll(side),
        shape: const WidgetStatePropertyAll(shape),
        backgroundColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.selected) ? c.primary : c.surface,
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.selected) ? c.onPrimary : c.onSurface,
        ),
        textStyle: WidgetStatePropertyAll(
          label.copyWith(fontWeight: FontWeight.w900),
        ),
      ),
    ),
    dialogTheme: base.dialogTheme.copyWith(
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(Radius.circular(6)),
        side: BorderSide(color: ink, width: 3),
      ),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: c.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(Radius.circular(6)),
        side: BorderSide(color: ink, width: 2.5),
      ),
      textStyle: base.textTheme.bodyLarge,
    ),
    // Choice chips as inked tags, lit yellow when chosen, lettered in the
    // look's label face.
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: c.surface,
      selectedColor: c.tertiary,
      checkmarkColor: c.onTertiary,
      side: BorderSide(color: ink, width: 2),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(6)),
      ),
      labelStyle: label.copyWith(fontWeight: FontWeight.w900),
      secondaryLabelStyle: label.copyWith(
        fontWeight: FontWeight.w900,
        color: c.onTertiary,
      ),
      showCheckmark: true,
    ),
    sliderTheme: base.sliderTheme.copyWith(
      activeTrackColor: c.primary,
      thumbColor: c.primary,
      inactiveTrackColor: c.surfaceContainerHighest,
    ),
  );
}
