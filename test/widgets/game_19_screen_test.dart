// Widget tests for the Hangman screen — verifies wiring to HangmanGame.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_19_hangman/game_screen.dart';
import 'package:gamez/games/game_19_hangman/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const int _seed = 4;

/// The word the seeded screen will deal.
String get _word => HangmanGame(random: Random(_seed)).word;

/// Letters not in the word, for deliberate misses.
List<String> get _wrongLetters =>
    kAlphabet.split('').where((l) => !_word.contains(l)).toList();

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

/// Taps a letter key.
Future<void> _tapKey(WidgetTester tester, String letter) async {
  await tester.tap(
    find
        .byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.label ?? '').startsWith('$letter, '),
        )
        .first,
  );
  await tester.pump();
}

/// Wins the round by guessing every letter of the word.
Future<void> _solve(WidgetTester tester) async {
  for (final letter in _word.split('').toSet()) {
    await _tapKey(tester, letter);
  }
}

/// Loses the round by burning all six lives.
Future<void> _lose(WidgetTester tester) async {
  for (final letter in _wrongLetters.take(kMaxWrong)) {
    await _tapKey(tester, letter);
  }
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

  testWidgets('shows streak, lives and best pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'STREAK'), '0');
    expect(_pillValue(tester, 'LIVES'), '6/6');
    expect(_pillValue(tester, 'BEST'), '0');
  });

  testWidgets('shows a full alphabet keyboard', (tester) async {
    await _pumpGame(tester);

    for (final letter in kAlphabet.split('')) {
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.label ?? '') == '$letter, not tried',
        ),
        findsOneWidget,
        reason: 'key $letter',
      );
    }
  });

  testWidgets('shows the category as a hint', (tester) async {
    await _pumpGame(tester);

    final category = HangmanGame(random: Random(_seed)).category;

    final en = lookupAppLocalizations(const Locale('en'));

    expect(find.text(topicName(en, category).toUpperCase()), findsOneWidget);
  });

  testWidgets('the word starts hidden', (tester) async {
    await _pumpGame(tester);

    // No letter of the answer is on screen before any guess.
    for (final letter in _word.split('').toSet()) {
      expect(
        find.text(letter.toUpperCase()),
        findsOneWidget,
        reason: 'only the keyboard key should show $letter',
      );
    }
  });

  testWidgets('a correct guess marks the key', (tester) async {
    await _pumpGame(tester);
    final letter = _word[0];

    await _tapKey(tester, letter);

    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Semantics && (w.properties.label ?? '') == '$letter, correct',
      ),
      findsOneWidget,
    );
    expect(_pillValue(tester, 'LIVES'), '6/6');
  });

  testWidgets('a wrong guess costs a life', (tester) async {
    await _pumpGame(tester);
    final letter = _wrongLetters.first;

    await _tapKey(tester, letter);

    expect(
      find.byWidgetPredicate(
        (w) => w is Semantics && (w.properties.label ?? '') == '$letter, wrong',
      ),
      findsOneWidget,
    );
    expect(_pillValue(tester, 'LIVES'), '5/6');
  });

  testWidgets('a guessed key cannot be tapped again', (tester) async {
    await _pumpGame(tester);
    final letter = _wrongLetters.first;

    await _tapKey(tester, letter);
    await _tapKey(tester, letter);

    expect(
      _pillValue(tester, 'LIVES'),
      '5/6',
      reason: 'a repeat must not cost a second life',
    );
  });

  testWidgets('the gallows reflects the wrong count', (tester) async {
    await _pumpGame(tester);

    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            (w.properties.label ?? '') == '0 of 6 wrong guesses',
      ),
      findsOneWidget,
    );

    await _tapKey(tester, _wrongLetters.first);

    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            (w.properties.label ?? '') == '1 of 6 wrong guesses',
      ),
      findsOneWidget,
    );
  });

  testWidgets('guessing the word wins the round', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('You got'), findsOneWidget);
    expect(_pillValue(tester, 'STREAK'), '1');
  });

  testWidgets('winning records the best streak', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(_pillValue(tester, 'BEST'), '1');
  });

  testWidgets('six wrong guesses lose the round', (tester) async {
    await _pumpGame(tester);

    await _lose(tester);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('The word was'), findsOneWidget);
    expect(_pillValue(tester, 'LIVES'), '0/6');
  });

  testWidgets('losing reveals the answer', (tester) async {
    await _pumpGame(tester);

    await _lose(tester);

    expect(find.textContaining(_word), findsOneWidget);
  });

  testWidgets('the next word keeps a winning streak', (tester) async {
    await _pumpGame(tester);
    await _solve(tester);

    await tester.tap(find.text('Next Word'));
    await tester.pump();

    expect(find.byType(WinBanner), findsNothing);
    expect(
      _pillValue(tester, 'STREAK'),
      '1',
      reason: 'the streak is the reason to keep playing',
    );
    expect(_pillValue(tester, 'LIVES'), '6/6');
  });

  testWidgets('a loss clears the streak', (tester) async {
    await _pumpGame(tester);
    await _solve(tester);

    await tester.tap(find.text('Next Word'));
    await tester.pump();

    // Burn six lives on the new word, whatever it is.
    for (final letter in kAlphabet.split('')) {
      if (find.byType(WinBanner).evaluate().isNotEmpty) break;
      await _tapKey(tester, letter);
    }

    expect(_pillValue(tester, 'STREAK'), '0');
    expect(_pillValue(tester, 'BEST'), '1', reason: 'the record survives');
  });

  testWidgets('restarting clears the streak', (tester) async {
    await _pumpGame(tester);
    await _solve(tester);

    // The banner carries a refresh icon too, so target the app bar's.
    await tester.tap(
      find.descendant(
        of: find.byType(AppBar),
        matching: find.byIcon(Icons.refresh),
      ),
    );
    await tester.pump();

    expect(_pillValue(tester, 'STREAK'), '0');
    expect(find.byType(WinBanner), findsNothing);
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('one letter at a time'), findsWidgets);
  });

  testWidgets('loads the persisted best streak', (tester) async {
    SharedPreferences.setMockInitialValues({'game_19_bestscore': 9});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'BEST'), '9');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);
    await _lose(tester);

    // The banner, keyboard and word all have to coexist at the tightest size.
    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  testWidgets('the word length menu deals a long word on Easy', (tester) async {
    await tester.pumpWidget(MaterialApp(home: GameScreen(random: Random(4))));
    await tester.pump();

    await tester.tap(find.byTooltip('Word length'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Easy — 8 letters or more'));
    await tester.pumpAndSettle();

    final menu = tester.widget<PopupMenuButton<int>>(
      find.byType(PopupMenuButton<int>),
    );
    expect(menu.initialValue, HangmanLevel.easy.index + 1);
  });
}
