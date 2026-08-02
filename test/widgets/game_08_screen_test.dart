// Widget tests for the Nonogram screen — verifies wiring to NonogramGame.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_08_nonogram/game_screen.dart';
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

/// Taps the top-left cell of the grid, located by its semantic label.
Future<void> _tapFirstCell(WidgetTester tester) async {
  await tester.tap(find.bySemanticsLabel('Row 1, column 1, empty'));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('Nonogram'), findsWidgets);
  });

  testWidgets('shows remaining, mistakes and solved pills', (tester) async {
    await _pumpGame(tester);

    expect(find.text('LEFT'), findsOneWidget);
    expect(_pillValue(tester, 'MISTAKES'), '0');
    expect(_pillValue(tester, 'SOLVED'), '0');
  });

  testWidgets('offers fill and cross modes', (tester) async {
    await _pumpGame(tester);

    expect(find.text('Fill'), findsOneWidget);
    expect(find.text('Cross'), findsOneWidget);
  });

  testWidgets('switching to cross mode updates the toggle', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.text('Cross'));
    await tester.pumpAndSettle();

    final toggle = tester.widget<SegmentedButton<bool>>(
      find.byType(SegmentedButton<bool>),
    );
    expect(toggle.selected, {true});
  });

  testWidgets('tapping a cell changes the board', (tester) async {
    await _pumpGame(tester);

    final before = _pillValue(tester, 'LEFT');
    await _tapFirstCell(tester);
    final after = _pillValue(tester, 'LEFT');

    // Either the count dropped (correct fill) or a mistake was recorded.
    final changed =
        after != before || _pillValue(tester, 'MISTAKES') != '0';
    expect(changed, isTrue);
  });

  testWidgets('clear marks is offered and resets mistakes', (tester) async {
    await _pumpGame(tester);

    await _tapFirstCell(tester);
    await tester.tap(find.byIcon(Icons.backspace_outlined));
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'MISTAKES'), '0');
  });

  testWidgets('difficulty menu switches board size', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Easy').last);
    await tester.pumpAndSettle();

    // Easy is 5x5, so far fewer cells remain than the 10x10 default.
    expect(int.parse(_pillValue(tester, 'LEFT')), lessThan(25));
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('hidden picture'), findsWidgets);
  });

  testWidgets('loads the persisted solve count', (tester) async {
    SharedPreferences.setMockInitialValues({'game_08_bestscore': 7});

    await _pumpGame(tester);

    expect(_pillValue(tester, 'SOLVED'), '7');
  });

  testWidgets('does not overflow at 390px', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    // The clue gutters are the risky part of this layout.
    expect(tester.takeException(), isNull);
  });

  testWidgets('does not overflow at 320px', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    expect(tester.takeException(), isNull);
  });

  testWidgets('the hard 15x15 board still fits', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);
    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Hard').last);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the solve count',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
