// Frame-timing check for the heaviest boards (Phase 3 exit criterion).
//
// Run in profile mode on a real device or desktop:
//   flutter drive --profile -d macos \
//     --driver=test_driver/perf_driver.dart \
//     --target=integration_test/perf_test.dart
// The driver writes build/perf/<game>.json with frame build and raster
// times and the count of frames over budget.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/app_theme.dart';
import 'package:gamez/games/game_04_snake/game_screen.dart' as snake;
import 'package:gamez/games/game_05_tetris/game_screen.dart' as tetris;
import 'package:gamez/games/game_41_mahjong_solitaire/game_screen.dart'
    as mahjong;
import 'package:integration_test/integration_test.dart';

Widget _app(Widget home) => MaterialApp(theme: AppTheme.dark, home: home);

/// Lets real time pass, frame by frame.
Future<void> _run(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 16));
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('Tetris', (tester) async {
    await tester.pumpWidget(_app(const tetris.GameScreen()));
    await tester.pumpAndSettle();
    await binding.watchPerformance(() async {
      await tester.tap(find.text('Start'));
      final r = Random(1);
      const moves = ['Move left', 'Move right', 'Rotate', 'Hard drop'];
      for (var i = 0; i < 60; i++) {
        await tester.tap(find.byTooltip(moves[r.nextInt(moves.length)]));
        await _run(tester, const Duration(milliseconds: 120));
      }
    }, reportKey: 'tetris');
  });

  testWidgets('Snake', (tester) async {
    await tester.pumpWidget(_app(const snake.GameScreen()));
    await tester.pumpAndSettle();
    await binding.watchPerformance(() async {
      await tester.tap(find.text('Start'));
      // Swipes, the way a phone player steers.
      const swipes = [
        Offset(0, 200),
        Offset(200, 0),
        Offset(0, -200),
        Offset(-200, 0),
      ];
      final board = find.byType(CustomPaint).first;
      for (var i = 0; i < 24; i++) {
        await tester.fling(board, swipes[i % 4], 1500);
        await _run(tester, const Duration(milliseconds: 300));
      }
    }, reportKey: 'snake');
  });

  testWidgets('Mahjong', (tester) async {
    await tester.pumpWidget(_app(mahjong.GameScreen(random: Random(1))));
    await tester.pumpAndSettle();
    await binding.watchPerformance(() async {
      for (var i = 0; i < 60; i++) {
        final free = find.byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.button ?? false) &&
              (w.properties.label ?? '').isNotEmpty &&
              w.properties.onTap != null,
        );
        final n = free.evaluate().length;
        if (n == 0) break;
        tester.widget<Semantics>(free.at(i % n)).properties.onTap!();
        await _run(tester, const Duration(milliseconds: 100));
        if (i % 15 == 14) {
          await tester.tap(find.byTooltip('Hint'));
          await _run(tester, const Duration(milliseconds: 200));
        }
      }
    }, reportKey: 'mahjong');
  });
}
