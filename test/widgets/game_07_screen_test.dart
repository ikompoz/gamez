// Widget tests for the Connect Four screen — verifies wiring to
// ConnectFourGame and that the AI reply timer is torn down cleanly.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_07_connect_four/game_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: GameScreen()));
  await tester.pumpAndSettle();
}

Future<void> _disposeGame(WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: SizedBox()));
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

/// Taps column [col] of the board.
Future<void> _tapColumn(WidgetTester tester, int col) async {
  final board = find.byType(GameBoard);
  final rect = tester.getRect(board);
  final columnWidth = rect.width / 7;
  await tester.tapAt(
    Offset(rect.left + columnWidth * (col + 0.5), rect.center.dy),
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
    expect(find.byType(GameBoard), findsOneWidget);

    await _disposeGame(tester);
  });

  testWidgets('shows win counters and the AI level', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'YOU'), '0');
    expect(_pillValue(tester, 'AI'), '0');
    expect(_pillValue(tester, 'LEVEL'), 'Medium');

    await _disposeGame(tester);
  });

  testWidgets('prompts the player to move', (tester) async {
    await _pumpGame(tester);

    expect(find.textContaining('Your turn'), findsOneWidget);

    await _disposeGame(tester);
  });

  testWidgets('tapping a column drops a disc and hands over to the AI', (
    tester,
  ) async {
    await _pumpGame(tester);

    await _tapColumn(tester, 3);

    expect(find.textContaining('thinking'), findsOneWidget);

    // Let the AI reply land.
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    expect(find.textContaining('Your turn'), findsOneWidget);

    await _disposeGame(tester);
  });

  testWidgets('the player cannot move while the AI is thinking', (
    tester,
  ) async {
    await _pumpGame(tester);

    await _tapColumn(tester, 3);
    // A second tap during the AI's pause must be ignored.
    await _tapColumn(tester, 4);

    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();

    expect(find.textContaining('Your turn'), findsOneWidget);

    await _disposeGame(tester);
  });

  testWidgets('difficulty menu switches the AI level', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.tune));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hard').last);
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'LEVEL'), 'Hard');

    await _disposeGame(tester);
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('four of your discs in a row'), findsWidgets);

    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    await _disposeGame(tester);
  });

  testWidgets('loads the persisted win count', (tester) async {
    SharedPreferences.setMockInitialValues({'game_07_bestscore': 12});

    await _pumpGame(tester);

    expect(_pillValue(tester, 'YOU'), '12');

    await _disposeGame(tester);
  });

  testWidgets('disposing while the AI is thinking cancels the timer', (
    tester,
  ) async {
    await _pumpGame(tester);
    await _tapColumn(tester, 3);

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
