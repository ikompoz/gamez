// Widget tests for the Cipher Decoder screen.
//
// The shipped screen solved itself with a shift slider. These tests
// cover selecting a cipher letter, typing on the keypad, clues, clashes,
// solving, hints, levels and the best time.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_99_cipher_decode/game_screen.dart';
import 'package:gamez/games/game_99_cipher_decode/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _seed = 5;

Future<void> _pumpGame(
  WidgetTester tester, {
  CipherLevel level = CipherLevel.easy,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: GameScreen(
        key: ValueKey(level),
        level: level,
        random: Random(_seed),
      ),
    ),
  );
  await tester.pump();
}

/// The puzzle the screen deals first.
Cryptogram _dealt(CipherLevel level) {
  final r = Random(_seed);
  final index = r.nextInt(kPhrases.length);
  return makeCryptogram(r, level, index: index);
}

Finder _cell(String cipher) => find.byWidgetPredicate(
  (w) =>
      w is Semantics &&
      (w.properties.label ?? '').startsWith('Cipher $cipher,'),
);

String _label(WidgetTester tester, String cipher) =>
    tester.widgetList<Semantics>(_cell(cipher)).first.properties.label!;

Future<void> _place(WidgetTester tester, String cipher, String plain) async {
  await tester.tap(_cell(cipher).first);
  await tester.pump();
  if (!_label(tester, cipher).contains('selected')) {
    await tester.tap(_cell(cipher).first);
    await tester.pump();
  }
  await tester.tap(find.widgetWithText(OutlinedButton, plain));
  await tester.pump();
}

ScorePill _pill(WidgetTester tester, String label) => tester.widget<ScorePill>(
  find.byWidgetPredicate(
    (w) => w is ScorePill && w.label.toUpperCase().contains(label),
  ),
);

List<String> _open(Cryptogram c) => [
  for (final l in c.letters)
    if (!c.clues.contains(l)) l,
];

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('Cipher Decoder'), findsOneWidget);
  });

  testWidgets('shows the cipher with its clues filled in', (tester) async {
    await _pumpGame(tester);
    final c = _dealt(CipherLevel.easy);

    final clue = c.clues.first;
    expect(_label(tester, clue), contains('reads ${c.answer[clue]}'));
    expect(_label(tester, clue), contains('clue'));
    expect(_label(tester, _open(c).first), contains('unknown'));
    expect(_pill(tester, 'LEFT').value, '${_open(c).length}');
  });

  testWidgets('a letter placed shows everywhere it appears', (tester) async {
    await _pumpGame(tester);
    final c = _dealt(CipherLevel.easy);
    final x = _open(c).first;

    await _place(tester, x, c.answer[x]!);

    for (final s in tester.widgetList<Semantics>(_cell(x))) {
      expect(s.properties.label, contains('reads ${c.answer[x]}'));
    }
    expect(_pill(tester, 'LEFT').value, '${_open(c).length - 1}');
  });

  testWidgets('clues cannot be selected', (tester) async {
    await _pumpGame(tester);
    final c = _dealt(CipherLevel.easy);

    await tester.tap(_cell(c.clues.first).first);
    await tester.pump();

    expect(_label(tester, c.clues.first), isNot(contains('selected')));
    expect(find.text('Tap a letter in the puzzle.'), findsOneWidget);
  });

  testWidgets('one letter used for two is flagged', (tester) async {
    await _pumpGame(tester);
    final c = _dealt(CipherLevel.easy);
    final [a, b, ...] = _open(c);

    await _place(tester, a, 'Q');
    await _place(tester, b, 'Q');

    expect(_label(tester, a), contains('used twice'));
    expect(find.textContaining('used for two different ones'), findsOneWidget);
  });

  testWidgets('cracking it wins and records the time', (tester) async {
    await _pumpGame(tester);
    final c = _dealt(CipherLevel.easy);
    await _place(tester, _open(c).first, c.answer[_open(c).first]!);
    await tester.pump(const Duration(seconds: 3));

    for (final x in _open(c).skip(1)) {
      await _place(tester, x, c.answer[x]!);
    }
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.text(c.phrase), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_99_besttime_easy'), 3);
  });

  testWidgets('hints crack it, but the time is not recorded', (tester) async {
    await _pumpGame(tester);
    final c = _dealt(CipherLevel.easy);

    for (var k = 0; k < _open(c).length; k++) {
      await tester.tap(find.text('Hint'));
      await tester.pump();
    }
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.textContaining('you used a hint'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_99_besttime_easy'), isNull);
  });

  testWidgets('erase clears a letter', (tester) async {
    await _pumpGame(tester);
    final c = _dealt(CipherLevel.easy);
    final x = _open(c).first;
    await _place(tester, x, 'Q');

    await tester.tap(_cell(x).first);
    await tester.pump();
    if (!_label(tester, x).contains('selected')) {
      await tester.tap(_cell(x).first);
      await tester.pump();
    }
    await tester.tap(find.text('Erase'));
    await tester.pump();

    expect(_label(tester, x), contains('unknown'));
  });

  testWidgets('hard puzzles give fewer clues; bests are per level', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'game_99_besttime_hard': 200});
    await _pumpGame(tester);
    await tester.tap(find.text('Hard'));
    await tester.pump();

    expect(_pill(tester, 'BEST').value, '3:20');
    final clues = find.byWidgetPredicate(
      (w) => w is Semantics && (w.properties.label ?? '').contains(', clue'),
    );
    final letters = {
      for (final s in tester.widgetList<Semantics>(clues))
        s.properties.label!.substring(7, 8),
    };
    expect(letters.length, lessThanOrEqualTo(CipherLevel.hard.clues));
  });

  testWidgets('fits a small phone', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpGame(tester);

    expect(tester.takeException(), isNull);
    expect(tester.getRect(find.text('Hint')).bottom, lessThan(568));
    expect(
      tester.getRect(find.widgetWithText(OutlinedButton, 'P')).right,
      lessThan(320),
    );
  });
}
