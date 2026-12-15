// Pictures of screens, to look at, not to compare. Skipped unless GALLERY
// is set:
//   GALLERY=1 flutter test test/gallery --update-goldens
// writes test/gallery/shots/*.png (git-ignored). GALLERY_LANG=ar (any app
// language) pictures the screens in that language, named *_ar.png.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/app/locale_controller.dart';
import 'package:gamez/app/theme/theme_notifier.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/core/game_registry.dart';
import 'package:gamez/home/home_screen.dart';
import 'package:gamez/home/settings_screen.dart';
import 'package:gamez/main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fonts.dart';

final bool _on = Platform.environment.containsKey('GALLERY');

/// The language to picture, empty for the device's (English in tests).
final String _lang = Platform.environment['GALLERY_LANG'] ?? '';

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
  context.read<LocaleController>().set(_lang);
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
    matchesGoldenFile('shots/$name${_lang.isEmpty ? '' : '_$_lang'}.png'),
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
      // GALLERY_DARK=1 pictures them at night.
      final dark = Platform.environment.containsKey('GALLERY_DARK');
      await _shot(
        tester,
        'game_${id.toString().padLeft(2, '0')}${dark ? '_dark' : ''}',
        game.builder(),
        mode: dark ? ThemeMode.dark : ThemeMode.light,
      );
    }
  });

  testWidgets('chrome', skip: !_on, (tester) async {
    Widget play(Widget? banner) => GameScaffold(
      title: 'Sample Game',
      rules: const GameRules(objective: 'Win.'),
      onRestart: () {},
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(label: 'Score', value: 1200),
          ScorePill.number(label: 'Best', value: 4820, highlighted: true),
          ScorePill.time(label: 'Time', value: const Duration(seconds: 83)),
        ],
      ),
      body: const GameBoard(child: SizedBox.expand()),
      banner: banner,
    );
    await _shot(
      tester,
      'chrome_won',
      play(
        WinBanner(
          outcome: GameOutcome.won,
          message: 'Solved!',
          detail: '42 moves in 1:23',
          isNewRecord: true,
          onPlayAgain: () {},
        ),
      ),
    );
    await _shot(
      tester,
      'chrome_lost_dark',
      play(
        WinBanner(
          outcome: GameOutcome.lost,
          message: 'No moves left',
          onPlayAgain: () {},
        ),
      ),
      mode: ThemeMode.dark,
    );
    await _shot(
      tester,
      'chrome_rules',
      const Scaffold(
        body: HowToPlaySheet(
          title: 'Sample Game',
          rules: GameRules(
            objective: 'Clear the board without a mistake.',
            rules: ['Tap a cell to reveal it.', 'Long-press to flag.'],
            tips: ['Start in a corner.'],
          ),
        ),
      ),
    );
  });

  // GALLERY_PALETTES=1: Home, a game and a result in each colour set, by
  // day and by night.
  testWidgets(
    'palettes',
    skip: !_on || !Platform.environment.containsKey('GALLERY_PALETTES'),
    (tester) async {
      final game = kGames.firstWhere((g) => g.id == 1);
      final won = GameScaffold(
        title: 'Sample Game',
        rules: const GameRules(objective: 'Win.'),
        onRestart: () {},
        statusBar: ScoreBar(
          pills: [
            ScorePill.number(label: 'Score', value: 1200),
            ScorePill.number(label: 'Best', value: 4820, highlighted: true),
          ],
        ),
        body: const GameBoard(child: SizedBox.expand()),
        banner: WinBanner(
          outcome: GameOutcome.won,
          message: 'Solved!',
          detail: '42 moves in 1:23',
          isNewRecord: true,
          onPlayAgain: () {},
        ),
      );
      for (final palette in const ['pow', 'jungle', 'popart']) {
        for (final mode in const [ThemeMode.light, ThemeMode.dark]) {
          final tag = '${palette}_${mode == ThemeMode.dark ? 'dark' : 'light'}';
          await _shot(
            tester,
            'pal_${tag}_home',
            const HomeScreen(),
            mode: mode,
            palette: palette,
          );
          await _shot(
            tester,
            'pal_${tag}_game',
            game.builder(),
            mode: mode,
            palette: palette,
          );
          await _shot(
            tester,
            'pal_${tag}_won',
            won,
            mode: mode,
            palette: palette,
          );
        }
      }
    },
  );
}
