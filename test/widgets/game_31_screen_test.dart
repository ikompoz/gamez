// Widget tests for the Alphametics screen — verifies wiring to
// AlphameticGame.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_31_alphametic/game_screen.dart';
import 'package:gamez/games/game_31_alphametic/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The puzzle the screen opens on by default.
AlphameticGame get _reference => AlphameticGame.atIndex(0);

Future<void> _pumpGame(WidgetTester tester) async {
  await tester.pumpWidget(const MaterialApp(home: GameScreen()));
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

Finder _letterFinder(String letter) => find
    .byWidgetPredicate(
      (w) =>
          w is Semantics &&
          (w.properties.label ?? '').startsWith('Letter $letter,'),
    )
    .first;

String _letterLabel(WidgetTester tester, String letter) =>
    tester.widget<Semantics>(_letterFinder(letter)).properties.label ?? '';

Future<void> _tapLetter(WidgetTester tester, String letter) async {
  await tester.tap(_letterFinder(letter));
  await tester.pump();
}

Future<void> _tapDigit(WidgetTester tester, int digit) async {
  await tester.tap(
    find
        .byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.label ?? '').startsWith('Digit $digit'),
        )
        .first,
  );
  await tester.pump();
}

/// Solves the puzzle with repeated hints.
Future<void> _solve(WidgetTester tester) async {
  for (var i = 0; i < 20; i++) {
    if (find.byType(WinBanner).evaluate().isNotEmpty) return;
    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pump();
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
  });

  testWidgets('shows letters, puzzle and solved pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'LETTERS'), '0/${_reference.letterCount}');
    expect(_pillValue(tester, 'PUZZLE'), '1/${kAlphametics.length}');
    expect(_pillValue(tester, 'SOLVED'), '0');
  });

  testWidgets('shows the sum', (tester) async {
    await _pumpGame(tester);

    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Semantics &&
            (w.properties.label ?? '') ==
                'Puzzle: ${_reference.puzzle.display}',
      ),
      findsOneWidget,
    );
  });

  testWidgets('renders a chip for every letter', (tester) async {
    await _pumpGame(tester);

    for (final letter in _reference.letters) {
      expect(_letterFinder(letter), findsOneWidget, reason: 'letter $letter');
    }
  });

  testWidgets('renders the full digit pad', (tester) async {
    await _pumpGame(tester);

    for (var digit = 0; digit <= 9; digit++) {
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.label ?? '').startsWith('Digit $digit'),
        ),
        findsOneWidget,
        reason: 'digit $digit',
      );
    }
    expect(
      find.byWidgetPredicate(
        (w) => w is Semantics && (w.properties.label ?? '') == 'Erase',
      ),
      findsOneWidget,
    );
  });

  testWidgets('letters start unassigned', (tester) async {
    await _pumpGame(tester);

    for (final letter in _reference.letters) {
      expect(
        _letterLabel(tester, letter),
        endsWith('unassigned'),
        reason: 'letter $letter',
      );
    }
  });

  testWidgets('tapping a letter then a digit assigns it', (tester) async {
    await _pumpGame(tester);
    final letter = _reference.letters.first;

    await _tapLetter(tester, letter);
    await _tapDigit(tester, 5);

    expect(_letterLabel(tester, letter), endsWith('5'));
    expect(_pillValue(tester, 'LETTERS'), '1/${_reference.letterCount}');
  });

  testWidgets('a digit in use moves to the new letter', (tester) async {
    // Two letters can never share a digit.
    await _pumpGame(tester);
    final a = _reference.letters[0];
    final b = _reference.letters[1];

    await _tapLetter(tester, a);
    await _tapDigit(tester, 5);
    await _tapLetter(tester, b);
    await _tapDigit(tester, 5);

    expect(_letterLabel(tester, a), endsWith('unassigned'));
    expect(_letterLabel(tester, b), endsWith('5'));
    expect(_pillValue(tester, 'LETTERS'), '1/${_reference.letterCount}');
  });

  testWidgets('erase clears the selected letter', (tester) async {
    await _pumpGame(tester);
    final letter = _reference.letters.first;

    await _tapLetter(tester, letter);
    await _tapDigit(tester, 5);
    await tester.tap(
      find
          .byWidgetPredicate(
            (w) => w is Semantics && (w.properties.label ?? '') == 'Erase',
          )
          .first,
    );
    await tester.pump();

    expect(_pillValue(tester, 'LETTERS'), '0/${_reference.letterCount}');
  });

  testWidgets('a used digit is marked in use', (tester) async {
    await _pumpGame(tester);

    await _tapLetter(tester, _reference.letters.first);
    await _tapDigit(tester, 5);

    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Semantics && (w.properties.label ?? '') == 'Digit 5, in use',
      ),
      findsOneWidget,
    );
  });

  testWidgets('the sum is not checked until every letter is set', (
    tester,
  ) async {
    await _pumpGame(tester);

    expect(find.textContaining('Assign every letter'), findsOneWidget);
  });

  testWidgets('a hint assigns a letter', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pump();

    expect(_pillValue(tester, 'LETTERS'), '1/${_reference.letterCount}');
  });

  testWidgets('repeated hints solve the puzzle', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining(_reference.puzzle.display), findsWidgets);
  });

  testWidgets('solving records a completed puzzle', (tester) async {
    await _pumpGame(tester);

    await _solve(tester);

    expect(_pillValue(tester, 'SOLVED'), '1');
  });

  testWidgets('the next puzzle loads a different sum', (tester) async {
    await _pumpGame(tester);
    await _solve(tester);

    await tester.tap(find.text('Next Puzzle'));
    await tester.pump();

    expect(find.byType(WinBanner), findsNothing);
    expect(_pillValue(tester, 'PUZZLE'), '2/${kAlphametics.length}');
    expect(_pillValue(tester, 'SOLVED'), '1', reason: 'the record stands');
  });

  testWidgets('the puzzle menu jumps to a chosen puzzle', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.list));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining(kAlphametics[2].display).last);
    await tester.pumpAndSettle();

    expect(_pillValue(tester, 'PUZZLE'), '3/${kAlphametics.length}');
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('No word may begin with zero'), findsWidgets);
  });

  testWidgets('loads the persisted solve count', (tester) async {
    SharedPreferences.setMockInitialValues({'game_31_bestscore': 4});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'SOLVED'), '4');
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);

    // The longest puzzle plus an eleven-key pad is the tightest case.
    await tester.tap(find.byIcon(Icons.list));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining(kAlphametics.last.display).last);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the count', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
