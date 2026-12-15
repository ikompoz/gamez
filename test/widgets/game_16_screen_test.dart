// Widget tests for the Simon Says screen — verifies wiring to SimonGame.
//
// Playback is timer-driven, so these pump explicit durations rather than
// using pumpAndSettle, which would block on the round-after-round loop.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/games/game_16_simon_says/game_screen.dart';
import 'package:gamez/games/game_16_simon_says/logic.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The pad the seeded game asks for first.
///
/// The screen takes an injected Random so a run is reproducible; guessing
/// the wrong pad by trying each in turn made these tests pass only when the
/// first guess happened to be wrong.
final Pad _firstPad = (SimonGame(
  random: Random(_seed),
)..startRound()).sequence.first;

/// A pad the seeded game does NOT want first.
Pad get _wrongPad => Pad.values.firstWhere((p) => p != _firstPad);

const int _seed = 7;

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

/// Long enough for one full playback of [length] pads at the slowest speed.
Duration _playbackFor(int length) =>
    Duration(milliseconds: 600 + length * 1300 + 200);

/// Starts the game and waits out the first playback.
Future<void> _startAndWatch(WidgetTester tester) async {
  await tester.tap(find.text('Start'));
  await tester.pump();
  await tester.pump(_playbackFor(1));
}

/// Taps the pad with the given label.
Future<void> _tapPad(WidgetTester tester, Pad pad) async {
  await tester.tap(
    find
        .byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.label ?? '').startsWith(_name(pad)),
        )
        .first,
  );
  await tester.pump();
}

/// The pad's English name, as the screen shows it in tests.
String _name(Pad pad) =>
    padName(lookupAppLocalizations(const Locale('en')), pad);

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('renders the shared game shell', (tester) async {
    await _pumpGame(tester);

    expect(find.byType(GameScaffold), findsOneWidget);
    expect(find.byType(GameBoard), findsOneWidget);
  });

  testWidgets('shows level and best pills', (tester) async {
    await _pumpGame(tester);

    expect(_pillValue(tester, 'LEVEL'), '0');
    expect(_pillValue(tester, 'BEST'), '—');
  });

  testWidgets('renders all four pads with labels', (tester) async {
    await _pumpGame(tester);

    for (final pad in Pad.values) {
      expect(find.text(_name(pad)), findsOneWidget);

      // Each pad is reachable by screen readers, which is also how the
      // tests below drive them.
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is Semantics &&
              (w.properties.label ?? '').startsWith(_name(pad)),
        ),
        findsWidgets,
      );
    }
  });

  testWidgets('starts idle with a Start button', (tester) async {
    await _pumpGame(tester);

    expect(find.text('Start'), findsOneWidget);
    expect(find.text('Press Start to play'), findsOneWidget);
  });

  testWidgets('starting hides the button and shows the sequence', (
    tester,
  ) async {
    await _pumpGame(tester);

    await tester.tap(find.text('Start'));
    await tester.pump();

    expect(find.text('Start'), findsNothing);
    expect(find.text('Watch the sequence…'), findsOneWidget);
    expect(_pillValue(tester, 'LEVEL'), '1');

    // Drain the pending playback timers.
    await tester.pump(_playbackFor(1));
  });

  testWidgets('hands over to the player after playback', (tester) async {
    await _pumpGame(tester);
    await _startAndWatch(tester);

    expect(find.textContaining('Your turn'), findsOneWidget);
  });

  testWidgets('taps during playback are ignored', (tester) async {
    await _pumpGame(tester);
    await tester.tap(find.text('Start'));
    await tester.pump();

    // Mid-playback: pressing must not consume a step of the sequence.
    await _tapPad(tester, Pad.red);
    expect(find.textContaining('Your turn'), findsNothing);

    await tester.pump(_playbackFor(1));
    expect(find.textContaining('1 to go'), findsOneWidget);
  });

  testWidgets('a wrong pad ends the run', (tester) async {
    await _pumpGame(tester);
    await _startAndWatch(tester);

    await _tapPad(tester, _wrongPad);
    await tester.pump(const Duration(milliseconds: 250));

    expect(find.byType(WinBanner), findsOneWidget);
    expect(find.textContaining('You reached level'), findsWidgets);
  });

  testWidgets('the correct pad advances instead of ending the run', (
    tester,
  ) async {
    await _pumpGame(tester);
    await _startAndWatch(tester);

    await _tapPad(tester, _firstPad);
    await tester.pump(const Duration(milliseconds: 250));

    expect(find.byType(WinBanner), findsNothing);

    // Round two starts on its own and grows the sequence.
    await tester.pump(const Duration(milliseconds: 600));
    expect(_pillValue(tester, 'LEVEL'), '2');
    await tester.pump(_playbackFor(2));
  });

  testWidgets('the game-over banner offers a replay', (tester) async {
    await _pumpGame(tester);
    await _startAndWatch(tester);

    await _tapPad(tester, _wrongPad);
    await tester.pump(const Duration(milliseconds: 250));

    await tester.tap(find.text('Play Again'));
    await tester.pump();

    expect(find.byType(WinBanner), findsNothing);
    expect(find.text('Start'), findsOneWidget);
    expect(_pillValue(tester, 'LEVEL'), '0');
  });

  testWidgets('restarting mid-playback stops the sequence', (tester) async {
    await _pumpGame(tester);
    await tester.tap(find.text('Start'));
    await tester.pump();

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();

    // A run in progress is confirmed before it is thrown away.
    expect(find.text('Start a new game?'), findsOneWidget);
    await tester.tap(find.text('New Game'));
    await tester.pump();

    // The cancelled playback must not re-enable input on the new game.
    await tester.pump(_playbackFor(1));

    expect(find.text('Press Start to play'), findsOneWidget);
    expect(_pillValue(tester, 'LEVEL'), '0');
    expect(tester.takeException(), isNull);
  });

  testWidgets('loads the persisted best', (tester) async {
    SharedPreferences.setMockInitialValues({'game_16_bestscore': 12});

    await _pumpGame(tester);
    await tester.pump();

    expect(_pillValue(tester, 'BEST'), '12');
  });

  testWidgets('help sheet explains the rules', (tester) async {
    await _pumpGame(tester);

    await tester.tap(find.byIcon(Icons.help_outline));
    await tester.pumpAndSettle();

    expect(find.textContaining('Repeat the colour sequence'), findsWidgets);
  });

  testWidgets('does not overflow on a small screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pumpGame(tester);
    await _startAndWatch(tester);

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal mid-playback', (tester) async {
    await _pumpGame(tester);
    await tester.tap(find.text('Start'));
    await tester.pump();

    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump(_playbackFor(1));

    expect(tester.takeException(), isNull);
  });

  testWidgets('survives disposal while loading the best', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GameScreen()));
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
