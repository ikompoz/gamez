import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'app/locale_controller.dart';
import 'app/looks/look_material_theme.dart';
import 'app/looks/look_text_scale.dart';
import 'app/theme/theme_notifier.dart';
import 'core/design/comic_theme.dart';
import 'core/feel/game_feel.dart';
import 'home/home_screen.dart';
import 'home/update_gate.dart';
import 'l10n/l10n.dart';
import 'services/ads.dart';
import 'services/analytics.dart';
import 'services/app_update.dart';
import 'services/preferences.dart';
import 'services/store_review.dart';

/// Font families and their licence files under assets/google_fonts/.
const Map<String, String> _fontLicences = {
  'Bangers': 'OFL_bangers.txt',
  'Comic Neue': 'OFL_comicneue.txt',
  'Nunito': 'OFL_nunito.txt',
  'Noto Sans Arabic': 'OFL_notosansarabic.txt',
  'Noto Sans SC': 'OFL_notosanssc.txt',
  'Baloo 2': 'OFL_baloo2.txt',
  'Mukta': 'OFL_mukta.txt',
  'Comic Relief': 'OFL_comicrelief.txt',
  'Mali': 'OFL_mali.txt',
  'Fredoka': 'OFL_fredoka.txt',
  'Noto Sans Armenian': 'OFL_notosansarmenian.txt',
  'Noto Sans Georgian': 'OFL_notosansgeorgian.txt',
  'Zen Maru Gothic': 'OFL_zenmarugothic.txt',
  'Jua': 'OFL_jua.txt',
  'Baloo Da 2': 'OFL_balooda2.txt',
  'Baloo Thambi 2': 'OFL_baloothambi2.txt',
  'Baloo Tammudu 2': 'OFL_balootammudu2.txt',
  'Baloo Bhai 2': 'OFL_baloobhai2.txt',
  'Baloo Tamma 2': 'OFL_balootamma2.txt',
  'Baloo Chettan 2': 'OFL_baloochettan2.txt',
  'Baloo Paaji 2': 'OFL_baloopaaji2.txt',
  'Noto Sans Sinhala': 'OFL_notosanssinhala.txt',
  'Noto Sans Ethiopic': 'OFL_notosansethiopic.txt',
  'Noto Sans Khmer': 'OFL_notosanskhmer.txt',
  'Noto Sans Lao': 'OFL_notosanslao.txt',
  'Noto Sans Myanmar': 'OFL_notosansmyanmar.txt',
};

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Typography never depends on the network: every face is bundled.
  GoogleFonts.config.allowRuntimeFetching = false;
  for (final entry in _fontLicences.entries) {
    LicenseRegistry.addLicense(() async* {
      final text = await rootBundle.loadString(
        'assets/google_fonts/${entry.value}',
      );
      yield LicenseEntryWithLineBreaks([entry.key], text);
    });
  }
  // Firebase starts in the background: the games never wait for it.
  unawaited(Analytics.instance.start());
  await GameFeel.load();
  final preferences = await Preferences.load();
  StoreReview.instance.start(preferences);
  AppUpdate.instance.start(preferences);
  Ads.instance.start(preferences);
  runApp(GamezApp(preferences: preferences));
}

class GamezApp extends StatelessWidget {
  const GamezApp({super.key, this.preferences, this.home});

  /// Null in tests: the look settings are kept in memory only.
  final Preferences? preferences;

  /// Replaces Home, for tests.
  final Widget? home;

  @override
  Widget build(BuildContext context) {
    final prefs = preferences;
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) =>
              prefs == null ? ThemeNotifier.memory() : ThemeNotifier(prefs),
        ),
        ChangeNotifierProvider(
          create: (_) => prefs == null
              ? LocaleController.memory()
              : LocaleController(prefs),
        ),
      ],
      child: Consumer2<ThemeNotifier, LocaleController>(
        builder: (context, theme, locale, _) => MaterialApp(
          onGenerateTitle: (context) => context.l10n.appTitle,
          debugShowCheckedModeBanner: false,
          theme: comicGameTheme(theme.lightTheme),
          darkTheme: comicGameTheme(theme.darkTheme),
          themeMode: theme.themeMode,
          // The player's language, else the device's first one the app has.
          locale: locale.locale,
          localizationsDelegates: kLocalizationsDelegates,
          localeListResolutionCallback: resolveAppLocale,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => LookTextScale(
            size: theme.textSize,
            child: _ScriptTheme(theme: theme, child: child!),
          ),
          home: home ?? const UpdateGate(child: HomeScreen()),
        ),
      ),
    );
  }
}

/// Re-themes Material text in the language's own face where the look's
/// faces lack its script (Cyrillic, Arabic, Thai, Chinese…); elsewhere
/// the app's theme stands as it is.
class _ScriptTheme extends StatelessWidget {
  const _ScriptTheme({required this.theme, required this.child});

  final ThemeNotifier theme;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    final type = theme.spec.type;
    if (!type.displayFallback.containsKey(code) &&
        !type.bodyFallback.containsKey(code)) {
      return child;
    }
    final brightness = Theme.of(context).brightness;
    return Theme(
      data: comicGameTheme(
        lookMaterialTheme(theme.lookData(brightness, languageCode: code)),
      ),
      child: child,
    );
  }
}
