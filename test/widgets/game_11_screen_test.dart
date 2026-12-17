// Widget tests for the Mastermind screen — verifies wiring to
// MastermindGame.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_11_mastermind/game_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: GameScreen()));
  await tester.pumpAndSettle();
}

String _pillValue(WidgetTester tester, String label) {
  final pill = tester.widget<ScorePill>(
    find.byWidgetPredicate(
      (w) => w is ScorePill && w.label.toUpperCase() == label.toUpperCase(),
    ),
  );
  return pill.value;
}

/// Fills the draft using the hint button and submits it.
Future<void> _playHintedGuess(WidgetTester tester) async {
  await tester.tap(find.byIcon(Icons.lightbulb_outline));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Submit guess'));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('Code Breaker'), findsWidgets);
  });

  testWidgets('shows tries, level and best pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'TRIES'), '10');
    expect(_pillValue(tester, 'LEVEL'), 'Medium');
    expect(_pillValue(tester, 'BEST'), '0');
  });

  testWidgets('offers a colour for every palette entry', (tester) async {
    await _pumpGame(tester);

    // Medium is six colours.
    expect(find.bySemanticsLabel('Blue'), findsOneWidget);
    expect(find.bySemanticsLabel('Cyan'), findsOneWidget);
    expect(find.bySemanticsLabel('Pink'), findsNothing);
  });

  testWidgets('submit is disabled until the draft is complete', (tester) async {
    await _pumpGame(tester);

    final button = tester.widget<FilledButton>(
      find.ancestor(
        of: find.text('Submit guess'),
        matching: find.byType(FilledButton),
      ),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('tapping colours fills the draft and enables submit', (
    tester,
  ) async {
    await _pumpGame(tester);

    for (var i = 0; i < 4; i++) {
      await tester.tap(find.bySemanticsLabel('Blue'));
      await tester.pump();
    }

    final button = tester.widget<FilledButton>(
      find.ancestor(
        of: find.text('Submit guess'),
        matching: find.byType(FilledButton),
      ),
    );
    expect(button.onPressed, isNotNull);
  });

  testWidgets('submitting consumes a try and records the guess', (
    tester,
  ) async {
    await _pumpGame(tester);

    await _playHintedGuess(tester);

    // Either a try was used, or the hint happened to win outright.
    final tries = int.parse(_pillValue(tester, 'TRIES'));
    expect(tries, lessThan(10));
  });

  testWidgets('a hint fills every slot', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pumpAndSettle();

    final button = tester.widget<FilledButton>(
      find.ancestor(
        of: find.text('Submit guess'),
        matching: find.byType(FilledButton),
      ),
    );
    expect(
      button.onPressed,
      isNotNull,
      reason: 'a hint should leave the draft complete',
    );
  });

  testWidgets('playing hints to the end wins and shows a banner', (
    tester,
  ) async {
    await _pumpGame(tester);

    for (var i = 0; i < 10; i++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;
      await _playHintedGuess(tester);
    }

    // Hints only ever suggest codes consistent with the feedback so far, so
    // this must converge on the answer.
    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('Cracked in'), findsOneWidget);
  });

  testWidgets('difficulty menu switches the palette', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Hard').last);
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'LEVEL'), 'Hard');
    // Hard adds two more colours.
    expect(find.bySemanticsLabel('Pink'), findsOneWidget);
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('four-colour code'), findsWidgets);
  });

  testWidgets('loads the persisted best score', (tester) async {
    SharedPreferences.setMockInitialValues({'game_11_bestscore': 1200});

    await _pumpGame(tester);

    expect(_pillValue(tester, 'BEST'), '1200');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    // Eight colours plus the submit button is the tightest case.
    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Hard').last);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the best score', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
