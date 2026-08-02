import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'home/home_screen.dart';

void main() {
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
