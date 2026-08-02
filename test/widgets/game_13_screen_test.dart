// Widget tests for the Flow Free screen — verifies wiring to FlowFreeGame.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_13_flow_free/game_screen.dart';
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

/// Drags from board cell [from] to [to], one cell at a time.
Future<void> _dragCells(
  WidgetTester tester,
  List<(int, int)> cells, {
  int boardSize = 7,
}) async {
  final rect = tester.getRect(find.byType(GameBoard));
  final cellSize = rect.width / boardSize;

  Offset centerOf((int, int) c) => Offset(
        rect.left + cellSize * (c.$2 + 0.5),
        rect.top + cellSize * (c.$1 + 0.5),
      );

  final gesture = await tester.startGesture(centerOf(cells.first));
  for (final cell in cells.skip(1)) {
    await gesture.moveTo(centerOf(cell));
    await tester.pump();
  }
  await gesture.up();
  await tester.pumpAndSettle();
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

  testWidgets('shows pairs, filled and solved pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'PAIRS'), '0/5');
    expect(_pillValue(tester, 'FILLED'), '0/49');
    expect(_pillValue(tester, 'SOLVED'), '0');
  });

  testWidgets('dragging from empty space draws nothing', (tester) async {
    await _pumpGame(tester);

    // A drag that does not start on a dot must not create a pipe.
    await _dragCells(tester, [(3, 3), (3, 4)]);

    expect(_pillValue(tester, 'FILLED'), '0/49');
  });

  testWidgets('a half-finished drag is discarded', (tester) async {
    await _pumpGame(tester);
    final before = _pillValue(tester, 'PAIRS');

    // Even if this starts on a dot, releasing short of the partner should
    // leave no pipe behind.
    await _dragCells(tester, [(0, 0), (0, 1)]);

    expect(_pillValue(tester, 'PAIRS'), before);
  });

  testWidgets('clear all is offered', (tester) async {
    await _pumpGame(tester);

    expect(find.byIcon(Icons.backspace_outlined), findsOneWidget);
    await tester.tap(find.byIcon(Icons.backspace_outlined));
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'FILLED'), '0/49');
  });

  testWidgets('difficulty menu switches board size', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Easy').last);
    await tester.pumpAndSettle();

    // Easy is 5x5 with four pairs.
    expect(_pillValue(tester, 'PAIRS'), '0/4');
    expect(_pillValue(tester, 'FILLED'), '0/25');
  });

  testWidgets('restarting keeps the chosen difficulty', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Hard').last);
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'FILLED'), '0/81');
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('matching dots'), findsWidgets);
  });

  testWidgets('loads the persisted solve count', (tester) async {
    SharedPreferences.setMockInitialValues({'game_13_bestscore': 6});

    await _pumpGame(tester);

    expect(_pillValue(tester, 'SOLVED'), '6');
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

  testWidgets('survives disposal while loading the solve count',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
