// Widget tests for the Tetris screen — verifies wiring to TetrisGame and that
// both the drop loop and the line-flash timer are torn down cleanly.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_05_tetris/game_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: GameScreen()));
  await tester.pumpAndSettle();
}

Future<void> _disposeGame(WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: SizedBox()));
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
    expect(find.text('Falling Blocks'), findsWidgets);

    await _disposeGame(tester);
  });

  testWidgets('shows score, lines, level and best', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'SCORE'), 0);
    expect(_pillValue(tester, 'LINES'), 0);
    expect(_pillValue(tester, 'LEVEL'), 1);
    expect(_pillValue(tester, 'BEST'), 0);

    await _disposeGame(tester);
  });

  testWidgets('shows hold and next previews', (tester) async {
    await _pumpGame(tester);

    expect(find.text('HOLD'), findsOneWidget);
    expect(find.text('NEXT'), findsOneWidget);

    await _disposeGame(tester);
  });

  testWidgets('offers on-screen controls', (tester) async {
    await _pumpGame(tester);

    // The game must be playable without a keyboard.
    expect(find.byIcon(Icons.chevron_left), findsOneWidget);
    expect(find.byIcon(Icons.chevron_right), findsOneWidget);
    expect(find.byIcon(Icons.rotate_right), findsOneWidget);
    expect(find.byIcon(Icons.keyboard_double_arrow_down), findsOneWidget);

    await _disposeGame(tester);
  });

  testWidgets('pressing start begins the drop loop', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.text('Start'));
    await tester.pump();

    expect(find.text('Start'), findsNothing);
    expect(find.byIcon(Icons.pause), findsOneWidget);

    await _disposeGame(tester);
  });

  testWidgets('a hard drop locks a piece and scores', (tester) async {
    await _pumpGame(tester);
    await tester.tap(find.text('Start'));
    await tester.pump();

    await tester.tap(find.byIcon(Icons.keyboard_double_arrow_down));
    await tester.pump();

    // Hard drop scores two points per row travelled.
    expect(_pillValue(tester, 'SCORE'), greaterThan(0));

    await _disposeGame(tester);
  });

  testWidgets('holding fills the hold slot and disables the button', (
    tester,
  ) async {
    await _pumpGame(tester);
    await tester.tap(find.text('Start'));
    await tester.pump();

    await tester.tap(find.byIcon(Icons.swap_horiz));
    await tester.pump();

    final holdButton = tester.widget<IconButton>(
      find.ancestor(
        of: find.byIcon(Icons.swap_horiz),
        matching: find.byType(IconButton),
      ),
    );
    expect(
      holdButton.onPressed,
      isNull,
      reason: 'hold is limited to once per piece',
    );

    await _disposeGame(tester);
  });

  testWidgets('pausing stops the loop', (tester) async {
    await _pumpGame(tester);
    await tester.tap(find.text('Start'));
    await tester.pump();

    await tester.tap(find.byIcon(Icons.pause));
    await tester.pump();

    expect(find.byIcon(Icons.play_arrow), findsWidgets);

    await _disposeGame(tester);
  });

  testWidgets('the piece falls over time', (tester) async {
    await _pumpGame(tester);
    await tester.tap(find.text('Start'));
    await tester.pump();

    // Level one drops every 800ms; several ticks should not end the game.
    await tester.pump(const Duration(milliseconds: 850));
    await tester.pump(const Duration(milliseconds: 850));

    expect(find.byType(WinBanner), findsNothing);

    await _disposeGame(tester);
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('before the stack reaches the top'),
      findsWidgets,
    );

    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    await _disposeGame(tester);
  });

  testWidgets('loads the persisted best score', (tester) async {
    SharedPreferences.setMockInitialValues({'game_05_bestscore': 9001});

    await _pumpGame(tester);

    expect(_pillValue(tester, 'BEST'), 9001);

    await _disposeGame(tester);
  });

  testWidgets('disposing mid-run cancels every timer', (tester) async {
    await _pumpGame(tester);
    await tester.tap(find.text('Start'));
    await tester.pump();
    // Trigger a lock so the line-flash timer may also be pending.
    await tester.tap(find.byIcon(Icons.keyboard_double_arrow_down));
    await tester.pump();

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
