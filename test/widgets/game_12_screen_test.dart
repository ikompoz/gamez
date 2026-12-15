// Widget tests for the Flood Fill screen — verifies wiring to FloodFillGame.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_12_flood_fill/game_screen.dart';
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

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.byType(GameBoard), findsOneWidget);
  });

  testWidgets('shows moves, claimed and best pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'MOVES'), '0/25');
    expect(_pillValue(tester, 'CLAIMED'), endsWith('%'));
    expect(_pillValue(tester, 'BEST'), '0');
  });

  testWidgets('shows a gain preview under every swatch', (tester) async {
    await _pumpGame(tester);

    // One swatch is the current colour and shows a dash; the rest show +n.
    expect(find.text('—'), findsOneWidget);
    expect(find.textContaining('+'), findsWidgets);
  });

  testWidgets('the current colour cannot be replayed', (tester) async {
    await _pumpGame(tester);

    final before = _pillValue(tester, 'MOVES');
    await tester.tap(find.bySemanticsLabel(RegExp('Current colour')));
    await tester.pumpAndSettle();

    expect(
      _pillValue(tester, 'MOVES'),
      before,
      reason: 'replaying the current colour would waste a move',
    );
  });

  testWidgets('the hint button plays a move and claims cells', (tester) async {
    await _pumpGame(tester);

    final claimedBefore = int.parse(
      _pillValue(tester, 'CLAIMED').replaceAll('%', ''),
    );

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'MOVES'), '1/25');
    final claimedAfter = int.parse(
      _pillValue(tester, 'CLAIMED').replaceAll('%', ''),
    );
    expect(claimedAfter, greaterThanOrEqualTo(claimedBefore));
  });

  testWidgets('playing hints eventually ends the round', (tester) async {
    await _pumpGame(tester);

    for (var i = 0; i < 25; i++) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;
      await tester.tap(find.byIcon(Icons.lightbulb_outline));
      await tester.pumpAndSettle();
    }

    expect(find.byType(WinBanner), findsOneWidget);
  });

  testWidgets('difficulty menu switches board size', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Hard').last);
    await tester.pumpAndSettle();

    // Hard allows more moves than medium's 25.
    expect(_pillValue(tester, 'MOVES'), '0/32');
  });

  testWidgets('restarting keeps the chosen difficulty', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Hard').last);
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();

    expect(
      _pillValue(tester, 'MOVES'),
      '0/32',
      reason: 'a plain restart must not drop back to the default level',
    );
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('single colour'), findsWidgets);
  });

  testWidgets('loads the persisted best score', (tester) async {
    SharedPreferences.setMockInitialValues({'game_12_bestscore': 90});

    await _pumpGame(tester);

    expect(_pillValue(tester, 'BEST'), '90');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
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

  testWidgets('survives disposal while loading the best score', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
