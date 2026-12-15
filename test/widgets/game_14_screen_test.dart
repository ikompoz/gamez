// Widget tests for the Sokoban screen — verifies wiring to SokobanGame.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_14_sokoban/game_screen.dart';
import 'package:gamez/games/game_14_sokoban/levels.dart';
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

/// Swipes across the board in the given direction.
Future<void> _swipe(WidgetTester tester, Offset direction) async {
  await tester.fling(find.byType(GameBoard), direction, 800);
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

  testWidgets('shows level, boxes, moves and done pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'LEVEL'), startsWith('1/'));
    expect(_pillValue(tester, 'BOXES'), '0/1');
    expect(_pillValue(tester, 'MOVES'), '0');
    expect(_pillValue(tester, 'DONE'), '0');
  });

  testWidgets('names the current level in the footer', (tester) async {
    await _pumpGame(tester);

    expect(find.text('First Steps'), findsOneWidget);
  });

  testWidgets('undo is disabled until a move is made', (tester) async {
    await _pumpGame(tester);

    final undo = tester.widget<IconButton>(
      find.ancestor(
        of: find.byIcon(Icons.undo),
        matching: find.byType(IconButton),
      ),
    );
    expect(undo.onPressed, isNull);
  });

  testWidgets('swiping right solves the first level', (tester) async {
    await _pumpGame(tester);

    // Level one is a single push to the right.
    await _swipe(tester, const Offset(300, 0));

    expect(_pillValue(tester, 'BOXES'), '1/1');
    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('Level complete'), findsOneWidget);
  });

  testWidgets('completing a level records progress', (tester) async {
    await _pumpGame(tester);

    await _swipe(tester, const Offset(300, 0));

    expect(_pillValue(tester, 'DONE'), '1');
  });

  testWidgets('next level advances and resets counters', (tester) async {
    await _pumpGame(tester);
    await _swipe(tester, const Offset(300, 0));

    await tester.tap(find.text('Next Level'));
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'LEVEL'), startsWith('2/'));
    expect(_pillValue(tester, 'MOVES'), '0');
  });

  testWidgets('undo reverts a move', (tester) async {
    await _pumpGame(tester);

    await _swipe(tester, const Offset(300, 0));
    expect(_pillValue(tester, 'BOXES'), '1/1');

    // The level is solved, so undo is the only way back.
    await tester.tap(find.byIcon(Icons.undo));
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'BOXES'), '0/1');
  });

  testWidgets('the level picker jumps to a chosen level', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.list));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('Crossing').last);
    await tester.pumpAndSettle();

    expect(find.text('Crossing'), findsOneWidget);
    expect(_pillValue(tester, 'BOXES'), '0/4');
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('onto a marked goal'), findsWidgets);
  });

  testWidgets('loads persisted progress', (tester) async {
    SharedPreferences.setMockInitialValues({'game_14_bestscore': 7});

    await _pumpGame(tester);

    expect(_pillValue(tester, 'DONE'), '7');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    // Four pills plus a wide level is the tightest case.
    await tester.tap(find.byIcon(Icons.list));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('The Warehouse').last);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading progress', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  test('every level has a name in every language', () {
    for (final code in kLocaleNativeNames.keys) {
      final l = lookupAppLocalizations(Locale(code));
      for (final level in kSokobanLevels) {
        final name = sokobanLevelName(l, level.id);
        expect(name, isNot(level.id), reason: '$code: ${level.id}');
        expect(name.trim(), isNotEmpty, reason: '$code: ${level.id}');
      }
    }
  });
}
