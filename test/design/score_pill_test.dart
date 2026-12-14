// Tests for ScorePill / ScoreBar — the shared score readout.
//
// Unlike test/logic/*, these import the real widgets from package:gamez.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/app/looks/kit/default_kit.dart';
import 'package:gamez/app/looks/look_theme.dart';
import 'package:gamez/core/design/design.dart';

Widget _wrap(Widget child) => MaterialApp(
  theme: ThemeData(useMaterial3: true),
  home: Scaffold(body: Center(child: child)),
);

void main() {
  group('ScorePill.formatDuration', () {
    test('formats sub-minute durations as m:ss', () {
      expect(ScorePill.formatDuration(const Duration(seconds: 5)), '0:05');
      expect(ScorePill.formatDuration(const Duration(seconds: 59)), '0:59');
    });

    test('formats minutes with zero-padded seconds', () {
      expect(ScorePill.formatDuration(const Duration(seconds: 60)), '1:00');
      expect(
        ScorePill.formatDuration(const Duration(minutes: 12, seconds: 7)),
        '12:07',
      );
    });

    test('extends to h:mm:ss at one hour', () {
      expect(ScorePill.formatDuration(const Duration(hours: 1)), '1:00:00');
      expect(
        ScorePill.formatDuration(
          const Duration(hours: 2, minutes: 5, seconds: 9),
        ),
        '2:05:09',
      );
    });

    test(
      'clamps negative durations to zero rather than rendering "-1:-05"',
      () {
        expect(ScorePill.formatDuration(const Duration(seconds: -65)), '0:00');
      },
    );
  });

  group('ScorePill', () {
    testWidgets('renders label uppercased with its value', (tester) async {
      await tester.pumpWidget(
        _wrap(const ScorePill(label: 'score', value: '1200')),
      );

      expect(find.text('SCORE'), findsOneWidget);
      expect(find.text('1200'), findsOneWidget);
    });

    testWidgets('number factory renders integers', (tester) async {
      await tester.pumpWidget(
        _wrap(ScorePill.number(label: 'Best', value: 4820)),
      );

      expect(find.text('4820'), findsOneWidget);
    });

    testWidgets('time factory renders a formatted duration', (tester) async {
      await tester.pumpWidget(
        _wrap(
          ScorePill.time(
            label: 'Time',
            value: const Duration(minutes: 3, seconds: 4),
          ),
        ),
      );

      expect(find.text('3:04'), findsOneWidget);
    });

    testWidgets('exposes one combined semantic label', (tester) async {
      await tester.pumpWidget(
        _wrap(const ScorePill(label: 'Score', value: '42')),
      );

      // Announced as a unit, not as two disconnected fragments.
      expect(find.bySemanticsLabel('Score, 42'), findsOneWidget);
    });

    testWidgets('highlighted variant uses the accent fill', (tester) async {
      await tester.pumpWidget(
        _wrap(const ScorePill(label: 'S', value: '1', highlighted: true)),
      );

      final context = tester.element(find.byType(ScorePill));
      final box = tester.widget<LookBox>(
        find.descendant(
          of: find.byType(ScorePill),
          matching: find.byType(LookBox),
        ),
      );

      expect(box.style.fill, context.look.colors.accent);
    });
  });

  group('ScoreBar', () {
    testWidgets('renders every pill it is given', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const ScoreBar(
            pills: [
              ScorePill(label: 'A', value: '1'),
              ScorePill(label: 'B', value: '2'),
              ScorePill(label: 'C', value: '3'),
            ],
          ),
        ),
      );

      expect(find.byType(ScorePill), findsNWidgets(3));
    });

    testWidgets('keeps three pills at full size', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const ScoreBar(
            pills: [
              ScorePill(label: 'A', value: '1'),
              ScorePill(label: 'B', value: '2'),
              ScorePill(label: 'C', value: '3'),
            ],
          ),
        ),
      );

      for (final pill in tester.widgetList<ScorePill>(find.byType(ScorePill))) {
        expect(pill.compact, isFalse);
      }
    });

    testWidgets('switches to compact styling beyond three pills', (
      tester,
    ) async {
      // Four full-size pills clip on a phone, and a half-visible pill reads
      // as broken even though the row scrolls.
      await tester.pumpWidget(
        _wrap(
          const ScoreBar(
            pills: [
              ScorePill(label: 'A', value: '1'),
              ScorePill(label: 'B', value: '2'),
              ScorePill(label: 'C', value: '3'),
              ScorePill(label: 'D', value: '4'),
            ],
          ),
        ),
      );

      for (final pill in tester.widgetList<ScorePill>(find.byType(ScorePill))) {
        expect(pill.compact, isTrue);
      }
    });

    testWidgets('four pills fit within a 390px screen', (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        _wrap(
          const ScoreBar(
            pills: [
              ScorePill(label: 'Score', value: '0'),
              ScorePill(label: 'Lines', value: '0'),
              ScorePill(label: 'Level', value: '1'),
              ScorePill(label: 'Best', value: '12400'),
            ],
          ),
        ),
      );

      final row = tester.getSize(find.byType(Row).first);
      expect(row.width, lessThanOrEqualTo(390));
    });

    testWidgets('scrolls instead of overflowing at 320px width', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        _wrap(
          const ScoreBar(
            pills: [
              ScorePill(label: 'SCORE', value: '999999'),
              ScorePill(label: 'BEST', value: '999999'),
              ScorePill(label: 'MOVES', value: '999999'),
              ScorePill(label: 'TIME', value: '99:99'),
            ],
          ),
        ),
      );

      // A RenderFlex overflow would be recorded as an exception here.
      expect(tester.takeException(), isNull);
      expect(find.byType(SingleChildScrollView), findsOneWidget);
    });
  });
}
