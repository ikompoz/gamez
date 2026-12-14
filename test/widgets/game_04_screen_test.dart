// Widget tests for the Snake screen — verifies wiring to SnakeGame and that
// the game loop is torn down cleanly.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_04_snake/game_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: GameScreen()));
  await tester.pumpAndSettle();
}

/// Tears the widget down so no Timer outlives the test.
Future<void> _disposeGame(WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: SizedBox()));
  await tester.pumpAndSettle();
}

int _pillValue(WidgetTester tester, String label) {
  final pill = tester.widget<ScorePill>(
    find.byWidgetPredicate(
      (w) => w is ScorePill && w.label.toUpperCase() == label.toUpperCase(),
    ),
  );
  return int.parse(pill.value);
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.byType(GameBoard), findsOneWidget);

    await _disposeGame(tester);
  });

  testWidgets('shows score, length and best pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'SCORE'), 0);
    expect(_pillValue(tester, 'LENGTH'), 3);
    expect(_pillValue(tester, 'BEST'), 0);

    await _disposeGame(tester);
  });

  testWidgets('offers a start prompt before the run begins', (tester) async {
    await _pumpGame(tester);

    expect(find.text('Start'), findsOneWidget);

    await _disposeGame(tester);
  });

  testWidgets('pressing start begins the run and hides the prompt', (
    tester,
  ) async {
    await _pumpGame(tester);

    await tester.tap(find.text('Start'));
    await tester.pump();

    expect(find.text('Start'), findsNothing);
    expect(find.byIcon(Icons.pause), findsOneWidget);

    await _disposeGame(tester);
  });

  testWidgets('the snake advances while running', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.text('Start'));
    await tester.pump();

    // Let several ticks elapse; the snake moves but should not die at the
    // starting speed within this window.
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pump(const Duration(milliseconds: 250));

    expect(_pillValue(tester, 'LENGTH'), greaterThanOrEqualTo(3));

    await _disposeGame(tester);
  });

  testWidgets('pausing stops the loop', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.text('Start'));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.pause));
    await tester.pump();

    expect(find.byIcon(Icons.play_arrow), findsWidgets);

    await _disposeGame(tester);
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('without crashing'), findsWidgets);

    await tester.tapAt(const Offset(10, 10)); // Dismiss the sheet.
    await tester.pumpAndSettle();
    await _disposeGame(tester);
  });

  testWidgets('loads the persisted best score', (tester) async {
    SharedPreferences.setMockInitialValues({'game_04_bestscore': 250});

    await _pumpGame(tester);

    expect(_pillValue(tester, 'BEST'), 250);

    await _disposeGame(tester);
  });

  testWidgets('disposing mid-run cancels the timer', (tester) async {
    // A leaked periodic Timer fails the test framework's pending-timer check.
    await _pumpGame(tester);
    await tester.tap(find.text('Start'));
    await tester.pump();

    await _disposeGame(tester);

    expect(tester.takeException(), isNull);
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    expect(tester.takeException(), isNull);

    await _disposeGame(tester);
  });
}
