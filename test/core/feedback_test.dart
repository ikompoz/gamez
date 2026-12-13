// The feedback message: what goes to the iKompoz contact page.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/feedback/feedback.dart';

const _details = FeedbackDetails(
  appVersion: '1.2.3',
  build: '45',
  system: 'ios 18.1',
  appLanguage: 'en-US',
);

void main() {
  test('references are GZ- and six unambiguous letters', () {
    final r = Random(1);
    for (var t = 0; t < 200; t++) {
      final ref = makeFeedbackReference(r);
      expect(ref, matches(RegExp(r'^GZ-[2-9A-HJKMNP-Z]{6}$')));
    }
  });

  test('the subject names the app, the kind and the reference', () {
    const m = FeedbackMessage(
      kind: FeedbackKind.idea,
      message: 'More levels please',
      reference: 'GZ-ABC234',
    );
    expect(m.subject, 'Gamez · Suggest a feature · GZ-ABC234');
  });

  test('without details the message is the player\'s words alone', () {
    const m = FeedbackMessage(
      kind: FeedbackKind.other,
      message: '  Lovely games  ',
      reference: 'GZ-ABC234',
    );
    expect(m.body, 'Lovely games');
  });

  test('details are added exactly as listed', () {
    const m = FeedbackMessage(
      kind: FeedbackKind.problem,
      message: 'Sudoku froze',
      reference: 'GZ-ABC234',
      details: _details,
    );
    expect(m.body, contains('Sudoku froze'));
    for (final (label, value) in _details.rows) {
      expect(m.body, contains('$label: $value'));
    }
  });

  test('stays within the contact page\'s limits', () {
    final m = FeedbackMessage(
      kind: FeedbackKind.problem,
      message: 'x' * feedbackMessageMax,
      reference: 'GZ-ABC234',
      details: _details,
    );
    expect(m.body.length, lessThanOrEqualTo(2000));
    expect(m.body, endsWith('App language: en-US'), reason: 'details fit');
    expect(m.subject.length, lessThanOrEqualTo(200));
  });

  test('the contact link carries the subject and message', () {
    const m = FeedbackMessage(
      kind: FeedbackKind.problem,
      message: 'Tetris & Snake: lag?',
      reference: 'GZ-ABC234',
      details: _details,
    );
    final uri = m.contactUri;
    expect(uri.scheme, 'https');
    expect(uri.host, 'ikompoz.com');
    expect(uri.path, '/contact');
    expect(uri.queryParameters['subject'], m.subject);
    expect(uri.queryParameters['message'], m.body);
  });

  test('details start on for a problem only', () {
    expect(FeedbackKind.problem.detailsByDefault, isTrue);
    expect(FeedbackKind.idea.detailsByDefault, isFalse);
    expect(FeedbackKind.other.detailsByDefault, isFalse);
  });

  test('gathering never fails, even when the version cannot be read', () async {
    final d = await FeedbackDetails.gather(
      appLanguage: 'en',
      version: () async => throw Exception('no channel'),
    );
    expect(d.appVersion, 'unknown');
    expect(d.appLanguage, 'en');
  });
}
