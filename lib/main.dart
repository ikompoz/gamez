import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'core/feel/game_feel.dart';
import 'home/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GameFeel.load();
  runApp(const GamezApp());
}

class GamezApp extends StatelessWidget {
  const GamezApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gamez',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      home: const HomeScreen(),
    );
  }
}
