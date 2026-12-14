import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'app/looks/look_text_scale.dart';
import 'app/theme/theme_notifier.dart';
import 'core/design/comic_theme.dart';
import 'core/feel/game_feel.dart';
import 'home/home_screen.dart';
import 'services/preferences.dart';

/// Font families and their licence files under assets/google_fonts/.
const Map<String, String> _fontLicences = {
  'Bangers': 'OFL_bangers.txt',
  'Comic Neue': 'OFL_comicneue.txt',
  'Nunito': 'OFL_nunito.txt',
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
  await GameFeel.load();
  final preferences = await Preferences.load();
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
    return ChangeNotifierProvider(
      create: (_) =>
          prefs == null ? ThemeNotifier.memory() : ThemeNotifier(prefs),
      child: Consumer<ThemeNotifier>(
        builder: (context, theme, _) => MaterialApp(
          title: 'Gamez',
          debugShowCheckedModeBanner: false,
          theme: comicGameTheme(theme.lightTheme),
          darkTheme: comicGameTheme(theme.darkTheme),
          themeMode: theme.themeMode,
          builder: (context, child) =>
              LookTextScale(size: theme.textSize, child: child!),
          home: home ?? const HomeScreen(),
        ),
      ),
    );
  }
}
