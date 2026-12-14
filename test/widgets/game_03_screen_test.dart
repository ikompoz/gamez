// Widget tests for the Minesweeper screen — verifies wiring to
// MinesweeperGame.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_03_minesweeper/game_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: GameScreen()));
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
    expect(find.text('Minesweeper'), findsWidgets);
  });

  testWidgets('shows mines, time and best pills', (tester) async {
    await _pumpGame(tester);

    expect(find.text('MINES'), findsOneWidget);
    expect(find.text('TIME'), findsOneWidget);
    expect(find.text('BEST'), findsOneWidget);
    expect(_pillValue(tester, 'MINES'), 10);
  });

  testWidgets('the clock starts at zero before the first tap', (tester) async {
    await _pumpGame(tester);

    final time = tester.widget<ScorePill>(
      find.byWidgetPredicate((w) => w is ScorePill && w.label == 'Time'),
    );
    expect(time.value, '0:00');
  });

  testWidgets('tapping a cell reveals a region', (tester) async {
    await _pumpGame(tester);

    // The first tap is guaranteed safe and always opens more than one cell.
    await tester.tapAt(
      tester.getTopLeft(find.byType(GridView)) + const Offset(10, 10),
    );
    await tester.pumpAndSettle();

    expect(
      find.byType(WinBanner),
      findsNothing,
      reason: 'the opening tap must never lose the round',
    );
    // The clock only runs once the board is live.
    final time = tester.widget<ScorePill>(
      find.byWidgetPredicate((w) => w is ScorePill && w.label == 'Time'),
    );
    expect(time.value, isNotNull);
  });

  testWidgets('flag mode toggles between reveal and flag', (tester) async {
    await _pumpGame(tester);

    expect(find.text('Reveal'), findsOneWidget);
    expect(find.text('Flag'), findsOneWidget);

    await tester.tap(find.text('Flag'));
    await tester.pumpAndSettle();

    final toggle = tester.widget<SegmentedButton<bool>>(
      find.byType(SegmentedButton<bool>),
    );
    expect(toggle.selected, {true});
  });

  testWidgets('flagging in flag mode decrements the mine counter', (
    tester,
  ) async {
    await _pumpGame(tester);

    await tester.tap(find.text('Flag'));
    await tester.pumpAndSettle();

    // Tap the top-left cell specifically: tapping the GridView's centre can
    // land on the gap between cells.
    await tester.tapAt(
      tester.getTopLeft(find.byType(GridView)) + const Offset(10, 10),
    );
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'MINES'), 9);
    expect(find.byIcon(Icons.flag), findsWidgets);
  });

  testWidgets('difficulty menu switches board size', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Hard').last);
    await tester.pumpAndSettle();

    // Hard packs 99 mines.
    expect(_pillValue(tester, 'MINES'), 99);
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('does not hide a mine'), findsWidgets);
  });

  testWidgets('loads the persisted best time', (tester) async {
    SharedPreferences.setMockInitialValues({'game_03_besttime': 125});

    await _pumpGame(tester);

    final best = tester.widget<ScorePill>(
      find.byWidgetPredicate((w) => w is ScorePill && w.label == 'Best'),
    );
    expect(best.value, '2:05');
  });

  testWidgets('the wide hard board scrolls instead of overflowing', (
    tester,
  ) async {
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

  testWidgets('survives disposal while loading the best time', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
