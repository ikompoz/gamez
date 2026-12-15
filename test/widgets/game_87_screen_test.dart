// Widget tests for the Knight's Tour screen.
//
// The shipped screen had a fixed 6×6 corner start and no undo. These
// tests cover choosing the start, the jumps shown, undo, hints, a full
// tour, getting stuck, and the best result per size.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_87_knight_tour/game_screen.dart';
import 'package:gamez/games/game_87_knight_tour/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester, {int size = 5}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(key: ValueKey(size), size: size),
    ),
  );
  await tester.pump();
}

Finder _sq(int r, int c) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith('Row ${r + 1}, column ${c + 1},'),
);

String _label(WidgetTester tester, int r, int c) =>
    tester.widgetList<Semantics>(_sq(r, c)).first.properties.label!;

ScorePill _pill(WidgetTester tester, String label) => tester.widget<ScorePill>(
  find.byWidgetPredicate(
    (w) => w is ScorePill && w.label.toUpperCase().contains(label),
  ),
);

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text("Knight's Tour"), findsOneWidget);
  });

  testWidgets('offers 5×5 and 6×6', (tester) async {
    await _pumpGame(tester, size: 6);

    expect(_sq(5, 5), findsWidgets);
    expect(_pill(tester, 'VISITED').value, '0/36');
  });

  testWidgets('the starting squares are marked, and others refused', (
    tester,
  ) async {
    await _pumpGame(tester);

    expect(_label(tester, 0, 0), contains('a tour can start here'));
    expect(_label(tester, 0, 1), isNot(contains('a tour can start here')));
    await tester.tap(_sq(0, 1).first);
    await tester.pump();
    expect(find.textContaining('No tour can start there'), findsOneWidget);
  });

  testWidgets('after the start, the jumps are shown and taken', (tester) async {
    await _pumpGame(tester);
    await tester.tap(_sq(0, 0).first);
    await tester.pump();

    expect(_label(tester, 1, 2), contains('knight can jump here'));
    expect(_label(tester, 2, 1), contains('knight can jump here'));
    await tester.tap(_sq(1, 2).first);
    await tester.pump();
    expect(_label(tester, 1, 2), contains('knight, move 2'));
    expect(_label(tester, 0, 0), contains('visited on move 1'));
  });

  testWidgets('undo takes back a jump', (tester) async {
    await _pumpGame(tester);
    await tester.tap(_sq(0, 0).first);
    await tester.pump();
    await tester.tap(_sq(1, 2).first);
    await tester.pump();

    await tester.tap(find.byTooltip('Undo'));
    await tester.pump();

    expect(_label(tester, 0, 0), contains('knight, move 1'));
    expect(_label(tester, 1, 2), contains('not visited'));
  });

  testWidgets('a full tour wins and records every square', (tester) async {
    final rest = (KnightTour(5)..start(0, 0)).completion()!;
    await _pumpGame(tester);
    await tester.tap(_sq(0, 0).first);
    await tester.pump();
    for (final (r, c) in rest) {
      await tester.tap(_sq(r, c).first);
      await tester.pump();
    }
    await tester.pumpAndSettle();

    final banner = tester.widget<WinBanner>(find.byType(WinBanner));
    expect(banner.outcome, GameOutcome.won);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_87_bestscore_5'), 25);
  });

  testWidgets('getting stuck ends the run and records how far it got', (
    tester,
  ) async {
    final tour = KnightTour(5)..start(0, 0);
    final path = <(int, int)>[];
    while (tour.reachable.isNotEmpty) {
      final next = tour.reachable.last;
      tour.move(next.$1, next.$2);
      path.add(next);
    }
    await _pumpGame(tester);
    await tester.tap(_sq(0, 0).first);
    await tester.pump();
    for (final (r, c) in path) {
      await tester.tap(_sq(r, c).first);
      await tester.pump();
    }
    await tester.pumpAndSettle();

    final banner = tester.widget<WinBanner>(find.byType(WinBanner));
    expect(banner.outcome, GameOutcome.lost);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_87_bestscore_5'), tour.visited);
  });

  testWidgets('hints finish the tour, unrecorded', (tester) async {
    await _pumpGame(tester);
    await tester.tap(_sq(0, 0).first);
    await tester.pump();
    for (var i = 0; i < 24; i++) {
      await tester.tap(find.text('Hint'));
      await tester.pump();
    }
    await tester.pumpAndSettle();

    expect(find.textContaining('used a hint'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_87_bestscore_5'), isNull);
  });

  testWidgets('stored bests show per size', (tester) async {
    SharedPreferences.setMockInitialValues({'game_87_bestscore_6': 30});

    await _pumpGame(tester, size: 6);
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '30');
  });

  testWidgets('fits a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester, size: 6);

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
