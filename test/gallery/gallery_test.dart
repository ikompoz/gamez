// Pictures of screens, to look at, not to compare. Skipped unless GALLERY
// is set:
//   GALLERY=1 flutter test test/gallery --update-goldens
// writes test/gallery/shots/*.png (git-ignored).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/app/theme/theme_notifier.dart';
import 'package:gamez/core/game_registry.dart';
import 'package:gamez/home/home_screen.dart';
import 'package:gamez/home/settings_screen.dart';
import 'package:gamez/main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fonts.dart';

final bool _on = Platform.environment.containsKey('GALLERY');

/// Games pictured by default; GALLERY_GAMES=1,2,3 picks others.
List<int> get _games {
  final pick = Platform.environment['GALLERY_GAMES'];
  if (pick == null || pick.isEmpty) return const [1, 2, 37];
  return [for (final p in pick.split(',')) int.parse(p.trim())];
}

Future<void> _shot(
  WidgetTester tester,
  String name,
  Widget home, {
  ThemeMode mode = ThemeMode.light,
  String palette = 'pow',
  Size size = const Size(390, 844),
}) async {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(GamezApp(key: UniqueKey(), home: home));
  final context = tester.element(find.byType(MaterialApp));
  context.read<ThemeNotifier>()
    ..setThemeMode(mode)
    ..setPalette(palette);
  await tester.pump();
  // Images decode outside the fake clock.
  for (var i = 0; i < 3; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 200)),
    );
    await tester.pump(const Duration(milliseconds: 600));
  }
  await expectLater(
    find.byType(MaterialApp),
    matchesGoldenFile('shots/$name.png'),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;
  setUpAll(loadBundledFontsForTest);
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('home', skip: !_on, (tester) async {
    await _shot(tester, 'home_light', const HomeScreen());
    await _shot(tester, 'home_dark', const HomeScreen(), mode: ThemeMode.dark);
    await _shot(tester, 'home_jungle', const HomeScreen(), palette: 'jungle');
    await _shot(
      tester,
      'home_small',
      const HomeScreen(),
      size: const Size(320, 568),
    );
  });

  testWidgets('settings', skip: !_on, (tester) async {
    await _shot(tester, 'settings_light', const SettingsScreen());
    await _shot(
      tester,
      'settings_dark',
      const SettingsScreen(),
      mode: ThemeMode.dark,
    );
  });

  testWidgets('games', skip: !_on, (tester) async {
    for (final id in _games) {
      final game = kGames.firstWhere((g) => g.id == id);
      await _shot(
        tester,
        'game_${id.toString().padLeft(2, '0')}',
        game.builder(),
      );
    }
  });
}
