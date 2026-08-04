// Widget tests for the Logic Gates screen — verifies wiring to
// LogicGatesGame.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_33_logic_gates/game_screen.dart';
import 'package:gamez/games/game_33_logic_gates/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The circuit the screen opens on by default: A AND B.
LogicGatesGame get _reference => LogicGatesGame.atIndex(0);

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: GameScreen()));
  await tester.pump();
}

String _pillValue(WidgetTester tester, String label) {
  final pill = tester.widget<ScorePill>(
    find.byWidgetPredicate(
      (w) => w is ScorePill && w.label.toUpperCase() == label.toUpperCase(),
    ),
  );
  return pill.value;
}

Finder _switchFinder(String name) => find
    .byWidgetPredicate(
      (w) =>
          w is Semantics &&
          (w.properties.label ?? '').startsWith('Input $name,'),
    )
    .first;

String _switchLabel(WidgetTester tester, String name) =>
    tester.widget<Semantics>(_switchFinder(name)).properties.label ?? '';

Future<void> _toggle(WidgetTester tester, String name) async {
  await tester.tap(_switchFinder(name));
  await tester.pump();
}

Future<void> _answer(WidgetTester tester, bool value) async {
  await tester.tap(
    find
        .byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.label ?? '') == 'Answer ${value ? 1 : 0}',
        )
        .first,
  );
  await tester.pump();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
  });

  testWidgets('shows streak, score and best pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'STREAK'), '0');
    expect(_pillValue(tester, 'SCORE'), '0/0');
    expect(_pillValue(tester, 'BEST'), '0');
  });

  testWidgets('names the circuit and its depth', (tester) async {
    await _pumpGame(tester);

    // The title also reads out inside the gate row for a one-gate circuit,
    // so this only asserts it is on screen somewhere.
    expect(find.text(_reference.circuit.title), findsWidgets);
    expect(find.textContaining('Depth 1'), findsOneWidget);
  });

  testWidgets('renders a switch per input', (tester) async {
    await _pumpGame(tester);

    for (final name in _reference.circuit.inputNames) {
      expect(_switchFinder(name), findsOneWidget, reason: 'input $name');
    }
  });

  testWidgets('switches start at zero', (tester) async {
    await _pumpGame(tester);

    expect(_switchLabel(tester, 'A'), endsWith('0'));
  });

  testWidgets('tapping a switch flips it', (tester) async {
    await _pumpGame(tester);

    await _toggle(tester, 'A');

    expect(_switchLabel(tester, 'A'), endsWith('1'));
  });

  testWidgets('the hint is hidden until asked for', (tester) async {
    // The old screen printed it permanently, which gave the answer away.
    await _pumpGame(tester);

    expect(find.text(_reference.circuit.hint), findsNothing);

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pump();

    expect(find.text(_reference.circuit.hint), findsOneWidget);
  });

  testWidgets('wire values are hidden until the answer is in',
      (tester) async {
    // Otherwise the circuit solves itself.
    await _pumpGame(tester);

    expect(find.text('?'), findsWidgets);
    expect(find.byType(WinBanner), findsNothing);
  });

  testWidgets('answering correctly scores and shows the wires',
      (tester) async {
    await _pumpGame(tester);

    // A AND B with both switches off gives 0.
    await _answer(tester, false);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('Correct'), findsOneWidget);
    expect(_pillValue(tester, 'STREAK'), '1');
    expect(_pillValue(tester, 'SCORE'), '1/1');
    expect(find.text('?'), findsNothing);
  });

  testWidgets('answering wrongly breaks the streak', (tester) async {
    await _pumpGame(tester);

    await _answer(tester, true);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('not 1'), findsOneWidget);
    expect(_pillValue(tester, 'STREAK'), '0');
    expect(_pillValue(tester, 'SCORE'), '0/1');
  });

  testWidgets('the output follows the switches', (tester) async {
    await _pumpGame(tester);

    // Both on: A AND B is 1.
    await _toggle(tester, 'A');
    await _toggle(tester, 'B');
    await _answer(tester, true);

    expect(find.textContaining('Correct'), findsOneWidget);
  });

  testWidgets('switches lock once the answer shows', (tester) async {
    await _pumpGame(tester);

    await _answer(tester, false);
    await _toggle(tester, 'A');

    expect(_switchLabel(tester, 'A'), endsWith('0'));
  });

  testWidgets('a correct streak records a best', (tester) async {
    await _pumpGame(tester);

    await _answer(tester, false);

    expect(_pillValue(tester, 'BEST'), '1');
  });

  testWidgets('the next circuit loads a new question', (tester) async {
    await _pumpGame(tester);
    await _answer(tester, false);

    await tester.tap(find.text('Next Circuit'));
    await tester.pump();

    expect(find.byType(WinBanner), findsNothing);
    expect(find.text(kCircuits[1].title), findsWidgets);
    expect(_pillValue(tester, 'STREAK'), '1', reason: 'the streak carries');
  });

  testWidgets('trying again clears the answer', (tester) async {
    await _pumpGame(tester);
    await _answer(tester, false);

    await tester.tap(find.textContaining('Try this circuit again'));
    await tester.pump();

    expect(find.byType(WinBanner), findsNothing);
    expect(find.text('?'), findsWidgets);
  });

  testWidgets('the circuit menu jumps to a chosen circuit', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.list));
    await tester.pumpAndSettle();

    // The menu is capped in height and scrolls, so the last circuit has to
    // be brought into view first.
    final lastItem = find.textContaining(kCircuits.last.title).last;
    await tester.ensureVisible(lastItem);
    await tester.pumpAndSettle();
    await tester.tap(lastItem);
    await tester.pumpAndSettle();

    expect(find.text(kCircuits.last.title), findsWidgets);
    expect(find.textContaining('Depth 3'), findsOneWidget);
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('predict the output'), findsWidgets);
  });

  testWidgets('loads the persisted best streak', (tester) async {
    SharedPreferences.setMockInitialValues({'game_33_bestscore': 6});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'BEST'), '6');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    // The five-gate Majority circuit is the tallest case. Twelve circuits
    // do not fit a 568px screen, so the menu scrolls to reach the last one.
    await tester.tap(find.byIcon(Icons.list));
    await tester.pumpAndSettle();

    final lastItem = find.textContaining(kCircuits.last.title).last;
    await tester.ensureVisible(lastItem);
    await tester.pumpAndSettle();
    await tester.tap(lastItem);
    await tester.pumpAndSettle();

    expect(find.textContaining('Depth 3'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
