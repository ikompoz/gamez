// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'package:flutter/material.dart';
import 'package:gamez/app/looks/app_look.dart';
import 'package:gamez/app/looks/look_material_theme.dart';
import 'package:gamez/app/looks/look_registry.dart';
import 'package:gamez/app/looks/look_spec.dart';
import 'package:gamez/app/looks/look_theme.dart';
import 'package:gamez/services/preferences.dart';

/// The player's choice of colour set, theme mode and text size.
///
/// Gamez has one look, Comic Chaos; the look system is the same as
/// Quizl's, so further looks can be registered later without touching a
/// screen.
class ThemeNotifier extends ChangeNotifier {
  ThemeNotifier(Preferences preferences)
    : _preferences = preferences,
      _paletteId = preferences.paletteId,
      _themeMode = _parseThemeMode(preferences.themeMode),
      _textSize = LookTextSize.parse(preferences.textSize);

  final Preferences? _preferences;
  String _paletteId;
  ThemeMode? _themeMode;
  LookTextSize _textSize;

  /// A notifier that stores nothing, for tests.
  ThemeNotifier.memory()
    : _preferences = null,
      _paletteId = '',
      _themeMode = null,
      _textSize = LookTextSize.standard;

  AppLook get look => kDefaultLook;
  LookSpec get spec => LookRegistry.of(look);
  LookPalette get palette => spec.palette(_paletteId);
  LookTextSize get textSize => _textSize;

  /// The player's mode, or the look's opening mode while none was chosen.
  ThemeMode get themeMode => _themeMode ?? spec.openingMode;

  LookData lookData(Brightness brightness, {String? languageCode}) => LookData(
    spec: spec,
    palette: palette,
    brightness: brightness,
    textSize: _textSize,
    languageCode: languageCode,
  );

  ThemeData get lightTheme => lookMaterialTheme(lookData(Brightness.light));
  ThemeData get darkTheme => lookMaterialTheme(lookData(Brightness.dark));

  void setPalette(String id) {
    if (!spec.hasPalette(id) || palette.id == id) return;
    _paletteId = id;
    _preferences?.paletteId = id;
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    _preferences?.themeMode = mode.name;
    notifyListeners();
  }

  void setTextSize(LookTextSize size) {
    if (_textSize == size) return;
    _textSize = size;
    _preferences?.textSize = size.name;
    notifyListeners();
  }

  static ThemeMode? _parseThemeMode(String value) => switch (value) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    'system' => ThemeMode.system,
    _ => null,
  };
}
