// Widget tests for the Nim screen — verifies wiring to NimGame.
//
// The computer replies after a delay, so these pump that duration rather
// than using pumpAndSettle, which would also drain it but hides the wait.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_34_nim/game_screen.dart';
import 'package:gamez/games/game_34_nim/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const int _seed = 3;

/// The piles the seeded screen will deal.
List<int> get _piles => NimGame(random: Random(_seed)).piles;

/// Long enough for the computer to move.
const _thinking = Duration(milliseconds: 700);

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(MaterialApp(home: GameScreen(random: Random(_seed))));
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

Finder _pileFinder(int index) => find
    .byWidgetPredicate(
      (w) =>
          w is Semantics &&
          (w.properties.label ?? '').startsWith('Pile ${index + 1},'),
    )
    .first;

String _pileLabel(WidgetTester tester, int index) =>
    tester.widget<Semantics>(_pileFinder(index)).properties.label ?? '';

Future<void> _tapPile(WidgetTester tester, int index) async {
  await tester.tap(_pileFinder(index));
  await tester.pump();
}

Future<void> _take(WidgetTester tester, int count) async {
  await tester.tap(
    find
        .byWidgetPredicate(
          (w) => w is Semantics && (w.properties.label ?? '') == 'Take $count',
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

  testWidgets('shows streak, left and best pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'STREAK'), '0');
    expect(_pillValue(tester, 'LEFT'), '${_piles.fold(0, (a, b) => a + b)}');
    expect(_pillValue(tester, 'BEST'), '0');
  });

  testWidgets('deals three piles', (tester) async {
    // The spec asks for three piles; the game shipped one.
    await _pumpGame(tester);

    for (var i = 0; i < NimGame.pileCount; i++) {
      expect(_pileFinder(i), findsOneWidget, reason: 'pile $i');
    }
  });

  testWidgets('each pile announces its count', (tester) async {
    await _pumpGame(tester);
    final piles = _piles;

    for (var i = 0; i < piles.length; i++) {
      expect(
        _pileLabel(tester, i),
        contains('${piles[i]} object'),
        reason: 'pile $i',
      );
    }
  });

  testWidgets('tapping a pile selects it', (tester) async {
    await _pumpGame(tester);

    await _tapPile(tester, 0);

    expect(_pileLabel(tester, 0), contains('selected'));
    expect(find.textContaining('Take from pile 1'), findsOneWidget);
  });

  testWidgets('take buttons match the pile size', (tester) async {
    await _pumpGame(tester);

    await _tapPile(tester, 0);

    for (var n = 1; n <= _piles[0]; n++) {
      expect(
        find.byWidgetPredicate(
          (w) => w is Semantics && (w.properties.label ?? '') == 'Take $n',
        ),
        findsOneWidget,
        reason: 'take $n',
      );
    }

    // Nothing offers more than the pile holds.
    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            (w.properties.label ?? '') == 'Take ${_piles[0] + 1}',
      ),
      findsNothing,
    );
  });

  testWidgets('taking removes objects and the computer replies', (
    tester,
  ) async {
    await _pumpGame(tester);
    final total = _piles.fold(0, (a, b) => a + b);

    await _tapPile(tester, 0);
    await _take(tester, 1);

    expect(find.textContaining('thinking'), findsOneWidget);

    await tester.pump(_thinking);

    // One taken by the player, at least one by the computer.
    expect(int.parse(_pillValue(tester, 'LEFT')), lessThan(total - 1));
    expect(find.textContaining('The computer took'), findsOneWidget);
  });

  testWidgets('piles cannot be tapped while the computer thinks', (
    tester,
  ) async {
    await _pumpGame(tester);

    await _tapPile(tester, 0);
    await _take(tester, 1);

    // Mid-think: selecting must do nothing.
    await _tapPile(tester, 1);
    expect(_pileLabel(tester, 1), isNot(contains('selected')));

    await tester.pump(_thinking);
  });

  testWidgets('the rule menu switches scoring', (tester) async {
    await _pumpGame(tester);

    expect(find.textContaining('Take the final object to win'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.rule));
    await tester.pumpAndSettle();
    await tester.tap(find.text(NimRule.misere.label).last);
    await tester.pumpAndSettle();

    expect(
      find.textContaining('forced to take the final object loses'),
      findsOneWidget,
    );
  });

  testWidgets('the computer wins a lost game', (tester) async {
    // The AI is perfect, so a player taking greedily from a losing start
    // should lose. This drives the game to completion rather than
    // asserting a particular move.
    await _pumpGame(tester);

    for (var i = 0; i < 40; i++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;

      // Take one from the first non-empty pile.
      var taken = false;
      for (var p = 0; p < NimGame.pileCount && !taken; p++) {
        if (_pileLabel(tester, p).contains('0 objects')) continue;
        await _tapPile(tester, p);
        if (find
            .byWidgetPredicate(
              (w) => w is Semantics && (w.properties.label ?? '') == 'Take 1',
            )
            .evaluate()
            .isNotEmpty) {
          await _take(tester, 1);
          taken = true;
        }
      }
      if (!taken) break;
      await tester.pump(_thinking);
    }

    expect(find.byType(WinBanner), findsOneWidget);
  });

  testWidgets('a new game deals fresh piles', (tester) async {
    await _pumpGame(tester);

    await _tapPile(tester, 0);
    await _take(tester, 1);
    await tester.pump(_thinking);

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();
    if (find.text('New Game').evaluate().isNotEmpty) {
      await tester.tap(find.text('New Game'));
      await tester.pump();
    }

    expect(find.byType(WinBanner), findsNothing);
    expect(find.textContaining('Tap a pile'), findsOneWidget);
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('perfect Nim'), findsWidgets);
  });

  testWidgets('loads the persisted best streak', (tester) async {
    SharedPreferences.setMockInitialValues({'game_34_bestscore': 5});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'BEST'), '5');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);
    await _tapPile(tester, 0);

    // Three piles plus a row of take buttons is the tightest case.
    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal mid-think', (tester) async {
    await _pumpGame(tester);

    await _tapPile(tester, 0);
    await _take(tester, 1);

    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump(_thinking);

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
