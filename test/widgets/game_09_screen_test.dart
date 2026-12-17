// Widget tests for the Wordle screen — verifies wiring to WordleGame.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_09_wordle/game_screen.dart';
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

/// Taps [word] on the on-screen keyboard.
Future<void> _typeWord(WidgetTester tester, String word) async {
  for (final letter in word.split('')) {
    await tester.tap(find.widgetWithText(InkWell, letter).first);
    await tester.pump();
  }
}

Future<void> _pressEnter(WidgetTester tester) async {
  await tester.tap(find.text('ENTER'));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('Word Guess'), findsWidgets);
  });

  testWidgets('shows streak, tries and best pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'STREAK'), '0');
    expect(_pillValue(tester, 'TRIES'), '6');
    expect(_pillValue(tester, 'BEST'), '0');
  });

  testWidgets('renders a full keyboard', (tester) async {
    await _pumpGame(tester);

    expect(find.text('ENTER'), findsOneWidget);
    expect(find.byIcon(Icons.backspace_outlined), findsOneWidget);
    for (final letter in ['Q', 'A', 'Z', 'M']) {
      expect(find.widgetWithText(InkWell, letter), findsWidgets);
    }
  });

  testWidgets('typing fills the current row', (tester) async {
    await _pumpGame(tester);

    await _typeWord(tester, 'CRANE');

    // Each typed letter appears in a tile as well as on its key.
    expect(find.text('C'), findsNWidgets(2));
  });

  testWidgets('backspace removes a letter', (tester) async {
    await _pumpGame(tester);

    await _typeWord(tester, 'CR');
    await tester.tap(find.byIcon(Icons.backspace_outlined));
    await tester.pump();

    // R now appears only on the keyboard, not in a tile.
    expect(find.text('R'), findsOneWidget);
  });

  testWidgets('a short guess is rejected with a message', (tester) async {
    await _pumpGame(tester);

    await _typeWord(tester, 'CRA');
    await _pressEnter(tester);

    expect(find.text('Not enough letters'), findsOneWidget);
    expect(
      _pillValue(tester, 'TRIES'),
      '6',
      reason: 'a rejected guess must not cost a try',
    );
  });

  testWidgets('a non-word is rejected with a message', (tester) async {
    await _pumpGame(tester);

    await _typeWord(tester, 'QQQQQ');
    await _pressEnter(tester);

    expect(find.text('Not in word list'), findsOneWidget);
    expect(_pillValue(tester, 'TRIES'), '6');
  });

  testWidgets('a valid guess consumes a try', (tester) async {
    await _pumpGame(tester);

    await _typeWord(tester, 'CRANE');
    await _pressEnter(tester);

    expect(_pillValue(tester, 'TRIES'), '5');
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('five-letter word'), findsWidgets);
  });

  testWidgets('loads the persisted best streak', (tester) async {
    SharedPreferences.setMockInitialValues({'game_09_bestscore': 9});

    await _pumpGame(tester);

    expect(_pillValue(tester, 'BEST'), '9');
  });

  testWidgets('six wrong guesses reveal the answer', (tester) async {
    await _pumpGame(tester);

    // These are all valid words; at most one can be the answer, so the round
    // ends either in a win or a loss. Both must show a banner.
    for (final word in ['CRANE', 'SPOIL', 'MUDDY', 'THEFT', 'BLUNK', 'GAWKY']) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;
      await _typeWord(tester, word);
      await _pressEnter(tester);
    }

    expect(find.byType(WinBanner), findsOneWidget);
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    // The keyboard is the tightest part of this layout.
    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the best streak', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('hard mode is switched on before the first guess, and kept', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pump();

    await tester.tap(find.byTooltip('Hard mode (before your first guess)'));
    await tester.pump();

    expect(find.byTooltip('Hard mode is on'), findsOneWidget);
    expect(find.textContaining('revealed hints must be used'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool('game_09_hardmode'), isTrue);
  });
}
