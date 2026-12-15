// Widget tests for the Sequence Guess screen.
//
// The shipped screen had six kinds of sequence and a text field. These
// tests cover the keypad, two tries, the rule shown after answering,
// hints, giving up, skipping, the streak and its best per level.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_93_sequence_guess/game_screen.dart';
import 'package:gamez/games/game_93_sequence_guess/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _en = lookupAppLocalizations(const Locale('en'));

const _seed = 5;

Future<void> _pumpGame(
  WidgetTester tester, {
  SeqLevel level = SeqLevel.easy,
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

/// The questions the screen asks, in order.
List<SequenceCase> _cases(int count, [SeqLevel level = SeqLevel.easy]) {
  final r = Random(_seed);
  final recent = <String>{};
  final out = <SequenceCase>[];
  for (var i = 0; i < count; i++) {
    final c = pickCase(r, level, recent: recent);
    recent.add(c.key);
    out.add(c);
  }
  return out;
}

Future<void> _type(WidgetTester tester, int value) async {
  if (value < 0) {
    await tester.tap(find.bySemanticsLabel('Minus'));
  }
  for (final d in '${value.abs()}'.split('')) {
    await tester.tap(find.widgetWithText(OutlinedButton, d));
  }
  await tester.pump();
}

Future<void> _answer(WidgetTester tester, int value) async {
  await _type(tester, value);
  await tester.tap(find.text('Check'));
  await tester.pump();
}

ScorePill _pill(WidgetTester tester, String label) => tester.widget<ScorePill>(
  find.byWidgetPredicate(
    (w) => w is ScorePill && w.label.toUpperCase().contains(label),
  ),
);

Future<void> _nextQuestion(WidgetTester tester) async {
  await tester.tap(find.text('Next Sequence'));
  await tester.pump();
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.text('Sequence Guess'), findsOneWidget);
  });

  testWidgets('shows five terms and a gap to fill', (tester) async {
    await _pumpGame(tester);
    final c = _cases(1).first;

    expect(
      find.bySemanticsLabel(
        RegExp('^Sequence ${RegExp.escape(c.shown.join(", "))}, then what'),
      ),
      findsOneWidget,
    );
    expect(find.text('?'), findsOneWidget);
  });

  testWidgets('the keypad types, deletes and signs a number', (tester) async {
    await _pumpGame(tester);

    await _type(tester, 42);
    expect(find.text('42'), findsWidgets);
    await tester.tap(find.bySemanticsLabel('Delete'));
    await tester.pump();
    await tester.tap(find.bySemanticsLabel('Minus'));
    await tester.pump();
    expect(find.text('-4'), findsOneWidget);
  });

  testWidgets('a right answer shows the rule and adds to the streak', (
    tester,
  ) async {
    await _pumpGame(tester);
    final c = _cases(1).first;

    await _answer(tester, c.answer);

    expect(find.text('Right!'), findsOneWidget);
    expect(find.text(seqRule(_en, c)), findsOneWidget);
    expect(_pill(tester, 'STREAK').value, '1');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('game_93_bestscore_easy'), 1);
  });

  testWidgets('a wrong answer gets one more try', (tester) async {
    await _pumpGame(tester);
    final c = _cases(1).first;

    await _answer(tester, c.answer + 1);
    expect(find.textContaining('one more try'), findsOneWidget);
    expect(_pill(tester, 'TRIES').value, '1');

    await _answer(tester, c.answer);
    expect(find.text('Right!'), findsOneWidget);
  });

  testWidgets('two wrong answers end the streak and show the answer', (
    tester,
  ) async {
    await _pumpGame(tester);
    final cs = _cases(2);
    await _answer(tester, cs[0].answer);
    await _nextQuestion(tester);
    expect(_pill(tester, 'STREAK').value, '1');

    await _answer(tester, cs[1].answer + 1);
    await _answer(tester, cs[1].answer + 2);

    expect(find.text('The answer is ${cs[1].answer}.'), findsOneWidget);
    expect(find.text(seqRule(_en, cs[1])), findsOneWidget);
    expect(_pill(tester, 'STREAK').value, '0');
    expect(_pill(tester, 'BEST').value, '1');
  });

  testWidgets('a hint shows the gaps; a right answer then keeps the streak', (
    tester,
  ) async {
    await _pumpGame(tester);
    final cs = _cases(2);
    await _answer(tester, cs[0].answer);
    await _nextQuestion(tester);

    await tester.tap(find.text('Hint'));
    await tester.pump();
    expect(find.textContaining('Gaps:'), findsOneWidget);

    await _answer(tester, cs[1].answer);
    expect(find.text('Right — with a hint.'), findsOneWidget);
    expect(_pill(tester, 'STREAK').value, '1');
  });

  testWidgets('giving up shows the answer and ends the streak', (tester) async {
    await _pumpGame(tester);
    final cs = _cases(2);
    await _answer(tester, cs[0].answer);
    await _nextQuestion(tester);

    await tester.tap(find.text('Give up'));
    await tester.pump();

    expect(find.text('The answer is ${cs[1].answer}.'), findsOneWidget);
    expect(_pill(tester, 'STREAK').value, '0');
  });

  testWidgets('skipping a live question asks first and ends the streak', (
    tester,
  ) async {
    await _pumpGame(tester);
    await _answer(tester, _cases(1).first.answer);
    await _nextQuestion(tester);

    await tester.tap(find.byTooltip('New game'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('New Game'));
    await tester.pumpAndSettle();

    expect(_pill(tester, 'STREAK').value, '0');
  });

  testWidgets('the best streak is kept per level', (tester) async {
    SharedPreferences.setMockInitialValues({
      'game_93_bestscore_easy': 4,
      'game_93_bestscore_hard': 9,
    });
    await _pumpGame(tester);
    await tester.pump();
    expect(_pill(tester, 'BEST').value, '4');

    await tester.tap(find.text('Hard'));
    await tester.pump();
    expect(_pill(tester, 'BEST').value, '9');
  });

  testWidgets('hard questions come from hard families', (tester) async {
    await _pumpGame(tester, level: SeqLevel.hard);
    final c = _cases(1, SeqLevel.hard).first;

    expect(c.level, SeqLevel.hard);
    await _answer(tester, c.answer);
    expect(find.text('Right!'), findsOneWidget);
  });

  testWidgets('fits a small phone', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpGame(tester, level: SeqLevel.hard);

    expect(tester.takeException(), isNull);
    expect(tester.getRect(find.text('Check')).bottom, lessThan(568));
  });
}
