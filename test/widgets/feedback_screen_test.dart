// The feedback screen: Report a problem, Suggest a feature, Send feedback.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/feedback/feedback.dart';
import 'package:gamez/core/feel/game_feel.dart';
import 'package:gamez/home/feedback_screen.dart';
import 'package:gamez/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<(String, String)> _version() async => ('1.2.3', '45');

final List<Uri> _opened = [];

Future<void> _pump(
  WidgetTester tester, {
  FeedbackKind kind = FeedbackKind.problem,
  bool opens = true,
}) async {
  _opened.clear();
  await tester.pumpWidget(
    MaterialApp(
      home: FeedbackScreen(
        kind: kind,
        version: _version,
        open: (uri) async {
          _opened.add(uri);
          return opens;
        },
      ),
    ),
  );
  await tester.pumpAndSettle();
}

FilledButton _send(WidgetTester tester) => tester.widget<FilledButton>(
  find.ancestor(
    of: find.text('Continue on ikompoz.com'),
    matching: find.byWidgetPredicate((w) => w is FilledButton),
  ),
);

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await GameFeel.load();
  });

  testWidgets('settings lists the three ways to write to us', (tester) async {
    await tester.pumpWidget(const GamezApp());
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();

    // Settings is a page now; the support entries are near its end.
    await tester.scrollUntilVisible(find.text('Send feedback'), 200);
    expect(find.text('Report a problem'), findsOneWidget);
    expect(find.text('Suggest a feature'), findsOneWidget);
    expect(find.text('Send feedback'), findsOneWidget);

    await tester.ensureVisible(find.text('Suggest a feature'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Suggest a feature'));
    await tester.pumpAndSettle();
    expect(find.byType(FeedbackScreen), findsOneWidget);
    expect(find.textContaining('What would make Gamez better'), findsOneWidget);
    // The real screen asks the platform for the app version, with a
    // timeout; let it lapse before the test ends.
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('each kind explains what happens to the message', (tester) async {
    await _pump(tester);
    expect(find.textContaining('Tell us what went wrong'), findsOneWidget);

    await tester.tap(find.text('Idea'));
    await tester.pump();
    expect(find.text('Suggest a feature'), findsOneWidget, reason: 'title');
    expect(find.textContaining('We read every idea'), findsOneWidget);
  });

  testWidgets('a message must be at least ten characters', (tester) async {
    await _pump(tester);
    expect(_send(tester).onPressed, isNull);

    await tester.enterText(find.byType(TextField), 'Too short');
    await tester.pump();
    expect(find.text('Write at least 10 characters.'), findsOneWidget);
    expect(_send(tester).onPressed, isNull);

    await tester.enterText(find.byType(TextField), 'Sudoku froze on a hint');
    await tester.pump();
    expect(_send(tester).onPressed, isNotNull);
  });

  testWidgets('details are on for a problem, off for an idea, and shown', (
    tester,
  ) async {
    await _pump(tester);
    expect(
      tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
      isTrue,
    );

    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('See what\'s sent'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('See what\'s sent'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('1.2.3 (45)', findRichText: true),
      findsOneWidget,
    );

    await tester.scrollUntilVisible(
      find.text('Idea'),
      -200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Idea'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
      isFalse,
    );
  });

  testWidgets('send opens the contact page filled in, then gives a reference', (
    tester,
  ) async {
    await _pump(tester);
    await tester.enterText(find.byType(TextField), 'Sudoku froze on a hint');
    await tester.pump();

    await tester.tap(find.text('Continue on ikompoz.com'));
    await tester.pumpAndSettle();

    final uri = _opened.single;
    expect(uri.host, 'ikompoz.com');
    expect(uri.path, '/contact');
    final subject = uri.queryParameters['subject']!;
    final message = uri.queryParameters['message']!;
    expect(subject, startsWith('Gamez · Report a problem · GZ-'));
    expect(message, startsWith('Sudoku froze on a hint'));
    expect(message, contains('App version: 1.2.3 (45)'));

    expect(find.text('Almost there'), findsOneWidget);
    final reference = subject.split(' · ').last;
    expect(find.text(reference), findsOneWidget);
  });

  testWidgets('without details only the words are sent', (tester) async {
    await _pump(tester, kind: FeedbackKind.idea);
    await tester.enterText(find.byType(TextField), 'A daily puzzle please');
    await tester.pump();

    await tester.tap(find.text('Continue on ikompoz.com'));
    await tester.pumpAndSettle();

    expect(_opened.single.queryParameters['message'], 'A daily puzzle please');
  });

  testWidgets('if the page cannot open, the words stay and can be copied', (
    tester,
  ) async {
    final copied = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied.add((call.arguments as Map)['text'] as String);
        }
        return null;
      },
    );
    await _pump(tester, opens: false);
    await tester.enterText(find.byType(TextField), 'Sudoku froze on a hint');
    await tester.pump();

    await tester.tap(find.text('Continue on ikompoz.com'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Couldn\'t open the website'), findsOneWidget);
    expect(find.text('Sudoku froze on a hint'), findsOneWidget);
    await tester.tap(find.text('Copy my message'));
    await tester.pump();
    expect(copied.single, contains('Sudoku froze on a hint'));
    expect(copied.single, startsWith('Gamez · Report a problem · GZ-'));
  });

  testWidgets('fits a small phone', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pump(tester);

    expect(tester.takeException(), isNull);
    expect(
      tester.getRect(find.text('Continue on ikompoz.com')).bottom,
      lessThan(568),
    );
  });
}
