// Widget tests for the Sudoku screen — verifies wiring to SudokuGame.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_02_sudoku/game_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: GameScreen()));
  await tester.pumpAndSettle();
}

/// Finds the number-pad key for [digit], which lives outside the grid.
Finder _padKey(String digit) => find.descendant(
      of: find.byType(InkWell),
      matching: find.text(digit),
    );

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.byType(GameBoard), findsOneWidget);
  });

  testWidgets('shows the difficulty and remaining-cell pill', (tester) async {
    await _pumpGame(tester);

    expect(find.text('EASY'), findsOneWidget);
    expect(find.textContaining('left'), findsOneWidget);
  });

  testWidgets('offers a number pad and an erase key', (tester) async {
    await _pumpGame(tester);

    expect(_padKey('1'), findsWidgets);
    expect(find.text('Erase'), findsOneWidget);
  });

  testWidgets('pre-selects the first empty cell so the pad is usable at once',
      (tester) async {
    await _pumpGame(tester);

    // Without a pre-selection the pad reads as broken on first open.
    final erase = tester.widget<OutlinedButton>(
      find.ancestor(
        of: find.text('Erase'),
        matching: find.byType(OutlinedButton),
      ),
    );
    expect(erase.onPressed, isNotNull);
  });

  testWidgets('tapping a digit fills the selected cell', (tester) async {
    await _pumpGame(tester);

    final before = tester.widget<ScorePill>(
      find.byWidgetPredicate(
        (w) => w is ScorePill && w.value.contains('left'),
      ),
    );
    final remainingBefore = int.parse(before.value.split(' ').first);

    // Try each digit: whichever is legal for the selected cell will land.
    for (var digit = 1; digit <= 9; digit++) {
      await tester.tap(_padKey('$digit').first);
      await tester.pumpAndSettle();

      final after = tester.widget<ScorePill>(
        find.byWidgetPredicate(
          (w) => w is ScorePill && w.value.contains('left'),
        ),
      );
      if (int.parse(after.value.split(' ').first) < remainingBefore) return;
    }

    fail('no digit entry reduced the remaining count');
  });

  testWidgets('a hint fills a cell and reduces the remaining count',
      (tester) async {
    await _pumpGame(tester);

    final before = tester.widget<ScorePill>(
      find.byWidgetPredicate(
        (w) => w is ScorePill && w.value.contains('left'),
      ),
    );
    final remainingBefore = int.parse(before.value.split(' ').first);

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pumpAndSettle();

    final after = tester.widget<ScorePill>(
      find.byWidgetPredicate(
        (w) => w is ScorePill && w.value.contains('left'),
      ),
    );
    final remainingAfter = int.parse(after.value.split(' ').first);

    expect(remainingAfter, remainingBefore - 1);
  });

  testWidgets('difficulty menu switches puzzle', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hard').last);
    await tester.pumpAndSettle();

    expect(find.text('HARD'), findsOneWidget);
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('exactly once'), findsWidgets);
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the best time', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
