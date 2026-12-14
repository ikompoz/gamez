// Tests for the game-feel layer: haptics with a setting, shake, pop,
// flip, the win celebration, and reduced motion.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Records haptic calls sent to the platform.
List<String> _recordHaptics(WidgetTester tester) {
  final calls = <String>[];
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    SystemChannels.platform,
    (call) async {
      if (call.method == 'HapticFeedback.vibrate') {
        calls.add('${call.arguments}');
      }
      return null;
    },
  );
  return calls;
}

Widget _app(Widget child, {bool reduce = false}) => MaterialApp(
  home: MediaQuery(
    data: MediaQueryData(disableAnimations: reduce),
    child: Scaffold(body: Center(child: child)),
  ),
);

double _dx(WidgetTester tester) => tester
    .widget<Transform>(
      find.descendant(of: find.byType(Shake), matching: find.byType(Transform)),
    )
    .transform
    .getTranslation()
    .x;

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await GameFeel.load();
  });

  group('haptics', () {
    testWidgets('each kind of feedback sends its own vibration', (
      tester,
    ) async {
      final calls = _recordHaptics(tester);

      GameFeel.tick();
      GameFeel.tap();
      GameFeel.success();
      GameFeel.impact();
      GameFeel.error();

      expect(calls, [
        'HapticFeedbackType.selectionClick',
        'HapticFeedbackType.lightImpact',
        'HapticFeedbackType.mediumImpact',
        'HapticFeedbackType.heavyImpact',
        'HapticFeedbackType.heavyImpact',
      ]);
    });

    testWidgets('turning vibration off silences it, and is saved', (
      tester,
    ) async {
      final calls = _recordHaptics(tester);

      await GameFeel.setHaptics(false);
      GameFeel.tick();
      GameFeel.error();

      expect(calls, isEmpty);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getBool(GameFeel.prefsKey), isFalse);
      await GameFeel.setHaptics(true);
    });

    test('the saved setting is read back', () async {
      SharedPreferences.setMockInitialValues({GameFeel.prefsKey: false});
      await GameFeel.load();
      expect(GameFeel.hapticsEnabled, isFalse);

      SharedPreferences.setMockInitialValues({});
      await GameFeel.load();
      expect(GameFeel.hapticsEnabled, isTrue);
    });

    testWidgets('each kind of feedback plays its comic sound', (
      tester,
    ) async {
      _recordHaptics(tester);
      final played = <Sfx>[];
      GameFeel.debugSoundSink = played.add;
      addTearDown(() => GameFeel.debugSoundSink = null);

      GameFeel.tick();
      GameFeel.tap();
      GameFeel.success();
      GameFeel.impact();
      GameFeel.error();
      GameFeel.win();
      GameFeel.lose();
      GameFeel.start();

      expect(played, [
        Sfx.tap,
        Sfx.tap,
        Sfx.correct,
        Sfx.correct,
        Sfx.wrong,
        Sfx.victory,
        Sfx.end,
        Sfx.start,
      ]);
    });

    testWidgets('turning sounds off silences them, and is saved', (
      tester,
    ) async {
      _recordHaptics(tester);
      final played = <Sfx>[];
      GameFeel.debugSoundSink = played.add;
      addTearDown(() => GameFeel.debugSoundSink = null);

      await GameFeel.setSound(false);
      GameFeel.success();
      GameFeel.win();
      expect(played, isEmpty);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getBool(GameFeel.soundKey), isFalse);

      SharedPreferences.setMockInitialValues({GameFeel.soundKey: false});
      await GameFeel.load();
      expect(GameFeel.soundEnabled, isFalse);
      await GameFeel.setSound(true);
    });

    test('an error is signalled even with vibration off', () async {
      await GameFeel.setHaptics(false);
      final before = GameFeel.errors.value;

      GameFeel.error();
      expect(GameFeel.errors.value, before + 1);
      await GameFeel.setHaptics(true);
    });
  });

  group('shake', () {
    testWidgets('shakes when told, then settles', (tester) async {
      final signal = ValueNotifier(0);
      await tester.pumpWidget(
        _app(Shake(listenable: signal, child: const Text('x'))),
      );
      expect(_dx(tester), 0);

      signal.value++;
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 30));
      expect(_dx(tester), isNot(0));

      await tester.pumpAndSettle();
      expect(_dx(tester), closeTo(0, 0.001));
    });

    testWidgets('stays still when motion is reduced', (tester) async {
      final signal = ValueNotifier(0);
      await tester.pumpWidget(
        _app(Shake(listenable: signal, child: const Text('x')), reduce: true),
      );

      signal.value++;
      await tester.pump(const Duration(milliseconds: 30));
      expect(_dx(tester), 0);
    });
  });

  group('pop', () {
    double scale(WidgetTester tester) => tester
        .widget<ScaleTransition>(
          find.descendant(
            of: find.byType(Pop),
            matching: find.byType(ScaleTransition),
          ),
        )
        .scale
        .value;

    testWidgets('grows in when it appears, and again on a new trigger', (
      tester,
    ) async {
      await tester.pumpWidget(_app(const Pop(trigger: 1, child: Text('2'))));
      expect(scale(tester), lessThan(1));
      await tester.pumpAndSettle();
      expect(scale(tester), closeTo(1, 0.001));

      await tester.pumpWidget(_app(const Pop(trigger: 2, child: Text('4'))));
      await tester.pump(const Duration(milliseconds: 20));
      expect(scale(tester), lessThan(1));
    });

    testWidgets('appears at full size when motion is reduced', (tester) async {
      await tester.pumpWidget(
        _app(const Pop(trigger: 1, child: Text('2')), reduce: true),
      );
      expect(scale(tester), 1);
    });
  });

  group('flip', () {
    testWidgets('turns from the back to the front', (tester) async {
      Widget card(bool up) => _app(
        FlipCard(
          faceUp: up,
          front: const Text('front'),
          back: const Text('back'),
        ),
      );
      await tester.pumpWidget(card(false));
      expect(find.text('back'), findsOneWidget);

      await tester.pumpWidget(card(true));
      await tester.pump(const Duration(milliseconds: 40));
      expect(find.text('back'), findsOneWidget, reason: 'still turning');
      await tester.pumpAndSettle();
      expect(find.text('front'), findsOneWidget);
    });
  });

  group('celebration', () {
    Finder confetti() => find.descendant(
      of: find.byType(Celebration),
      matching: find.byType(CustomPaint),
    );

    testWidgets('bursts once, then clears', (tester) async {
      await tester.pumpWidget(
        _app(const SizedBox(width: 300, height: 300, child: Celebration())),
      );
      await tester.pump(const Duration(milliseconds: 200));
      expect(confetti(), findsOneWidget);

      await tester.pump(Celebration.duration);
      expect(confetti(), findsNothing);
    });

    testWidgets('shows nothing when motion is reduced', (tester) async {
      await tester.pumpWidget(
        _app(
          const SizedBox(width: 300, height: 300, child: Celebration()),
          reduce: true,
        ),
      );
      await tester.pump(const Duration(milliseconds: 200));
      expect(confetti(), findsNothing);
    });

    testWidgets('never takes a tap', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        _app(
          SizedBox(
            width: 300,
            height: 300,
            child: Stack(
              children: [
                Positioned.fill(child: GestureDetector(onTap: () => taps++)),
                const Positioned.fill(child: Celebration()),
              ],
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      await tester.tapAt(tester.getCenter(find.byType(Celebration)));
      expect(taps, 1);
    });
  });

  group('turn in', () {
    double turns(WidgetTester tester) => tester
        .widget<RotationTransition>(
          find.descendant(
            of: find.byType(TurnIn<int>),
            matching: find.byType(RotationTransition),
          ),
        )
        .turns
        .value;

    Widget turnIn(int v, {bool reduce = false}) => _app(
      TurnIn<int>(
        value: v,
        isClockwiseTurn: (a, b) => b == (a + 1) % 4,
        child: const Text('tile'),
      ),
      reduce: reduce,
    );

    testWidgets('turns the last quarter after a clockwise change', (
      tester,
    ) async {
      await tester.pumpWidget(turnIn(0));
      expect(turns(tester), 0);

      await tester.pumpWidget(turnIn(1));
      await tester.pump(const Duration(milliseconds: 20));
      expect(turns(tester), lessThan(0));
      await tester.pumpAndSettle();
      expect(turns(tester), 0);
    });

    testWidgets('stays put for any other change, or with reduced motion', (
      tester,
    ) async {
      await tester.pumpWidget(turnIn(0));
      await tester.pumpWidget(turnIn(2));
      await tester.pump(const Duration(milliseconds: 20));
      expect(turns(tester), 0);

      await tester.pumpWidget(turnIn(0, reduce: true));
      await tester.pumpWidget(turnIn(1, reduce: true));
      await tester.pump(const Duration(milliseconds: 20));
      expect(turns(tester), 0);
    });
  });

  group('fresh builder', () {
    testWidgets('reports what is new and how far it has come', (tester) async {
      final seen = <(Set<int>, double)>[];
      Widget build(Set<int> items) => _app(
        FreshBuilder<int>(
          items: items,
          builder: (context, fresh, t, _) {
            seen.add((fresh, t));
            return const SizedBox();
          },
        ),
      );

      await tester.pumpWidget(build({1}));
      expect(seen.last.$1, isEmpty, reason: 'nothing is new at first');
      expect(seen.last.$2, 1);

      await tester.pumpWidget(build({1, 2}));
      expect(seen.last.$1, {2});
      expect(seen.last.$2, 0);
      await tester.pumpAndSettle();
      expect(seen.last.$2, 1);

      await tester.pumpWidget(build({1}));
      expect(seen.last.$1, isEmpty, reason: 'a removal is not new');
    });
  });

  group('the game scaffold', () {
    Widget scaffold({Widget? banner}) => MaterialApp(
      home: GameScaffold(title: 'T', body: const Text('board'), banner: banner),
    );

    testWidgets('a win sets off the celebration; a loss does not', (
      tester,
    ) async {
      await tester.pumpWidget(scaffold());
      expect(find.byType(Celebration), findsNothing);

      await tester.pumpWidget(
        scaffold(
          banner: const WinBanner(outcome: GameOutcome.lost, message: 'No'),
        ),
      );
      expect(find.byType(Celebration), findsNothing);

      await tester.pumpWidget(
        scaffold(
          banner: const WinBanner(outcome: GameOutcome.won, message: 'Yes'),
        ),
      );
      expect(find.byType(Celebration), findsOneWidget);
      await tester.pumpAndSettle();
    });

    testWidgets('the board shakes on a mistake', (tester) async {
      await tester.pumpWidget(scaffold());
      expect(_dx(tester), 0);

      GameFeel.error();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 30));
      expect(_dx(tester), isNot(0));
      await tester.pumpAndSettle();
    });
  });
}
