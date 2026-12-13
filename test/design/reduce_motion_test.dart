// With the system's reduce-motion setting on, no game may animate its
// own widgets: every implicit animation a game builds runs in zero time.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/game_registry.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _gameAnimations = {
  AnimatedContainer,
  AnimatedPositioned,
  AnimatedOpacity,
  AnimatedScale,
  AnimatedAlign,
  AnimatedRotation,
  AnimatedSlide,
};

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  for (final game in kGames) {
    testWidgets('${game.id} – ${game.name} honours reduce motion', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(
              size: Size(400, 800),
              disableAnimations: true,
            ),
            child: game.builder(),
          ),
        ),
      );
      await tester.pump();

      final moving = [
        for (final w in tester.widgetList<ImplicitlyAnimatedWidget>(
          find.byWidgetPredicate(
            (w) => _gameAnimations.contains(w.runtimeType),
          ),
        ))
          if (w.duration != Duration.zero) '${w.runtimeType} ${w.duration}',
      ];
      expect(moving, isEmpty);
      await tester.pumpWidget(const SizedBox());
    });
  }
}
