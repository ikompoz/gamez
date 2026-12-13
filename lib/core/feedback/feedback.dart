// A problem report, a feature idea or feedback, written in the app and
// finished on the iKompoz contact page.
//
// Built the way Quizl does it (its features/feedback), but Gamez has no
// server: Send opens https://ikompoz.com/contact with the subject and the
// message already filled in, and the player adds a name and email there.
// So the app cannot know the message arrived. The reference is made here
// and travels in the subject, so a follow-up can quote it.
//
// Only what the player sees in "See what's sent" goes in the message; the
// technical details only while their switch is on.
import 'dart:io' show Platform;
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// What the player is writing about.
enum FeedbackKind {
  problem('Report a problem', 'Problem'),
  idea('Suggest a feature', 'Idea'),
  other('Send feedback', 'Feedback');

  final String title;
  final String chip;

  const FeedbackKind(this.title, this.chip);

  /// Whether technical details start switched on: a problem is far easier
  /// to find with them, an idea needs none.
  bool get detailsByDefault => this == FeedbackKind.problem;
}

/// The contact page the message is finished on.
const String kContactPage = 'https://ikompoz.com/contact';

/// The shortest message worth sending.
const int feedbackMessageMin = 10;

/// The longest message the player may write. The page takes 2,000
/// characters; the rest is room for the technical details.
const int feedbackMessageMax = 1700;

/// The page's limits.
const int _pageMessageMax = 2000;
const int _pageSubjectMax = 200;

/// The technical details, exactly as sent.
@immutable
class FeedbackDetails {
  final String appVersion;
  final String build;
  final String system;
  final String appLanguage;

  const FeedbackDetails({
    required this.appVersion,
    required this.build,
    required this.system,
    required this.appLanguage,
  });

  /// Each detail as a label and a value, for "See what's sent" and the
  /// message alike, so the two cannot differ.
  List<(String, String)> get rows => [
    ('App version', '$appVersion ($build)'),
    ('System', system),
    ('App language', appLanguage),
  ];

  /// Reads what the device can say about itself. Never throws: a value
  /// that cannot be read is sent as `unknown` rather than holding the
  /// message. [version] is a seam for tests.
  static Future<FeedbackDetails> gather({
    required String appLanguage,
    Future<(String, String)> Function()? version,
  }) async {
    var appVersion = 'unknown';
    var build = 'unknown';
    try {
      final (v, b) = await (version ?? _packageVersion)().timeout(
        const Duration(seconds: 2),
      );
      if (v.isNotEmpty) appVersion = v;
      if (b.isNotEmpty) build = b;
    } catch (_) {}
    String system;
    try {
      system = kIsWeb
          ? 'web'
          : '${Platform.operatingSystem} ${Platform.operatingSystemVersion}';
    } catch (_) {
      system = 'unknown';
    }
    return FeedbackDetails(
      appVersion: _clip(appVersion),
      build: _clip(build),
      system: _clip(system),
      appLanguage: _clip(appLanguage),
    );
  }

  static Future<(String, String)> _packageVersion() async {
    final info = await PackageInfo.fromPlatform();
    return (info.version, info.buildNumber);
  }

  static String _clip(String s) => s.length <= 80 ? s : s.substring(0, 80);
}

/// No 0/O, 1/I/L: a reference is read aloud and typed back.
const String _refAlphabet = '23456789ABCDEFGHJKMNPQRSTUVWXYZ';

/// A reference such as `GZ-7KQ2MD`, to quote in a follow-up.
String makeFeedbackReference([Random? random]) {
  final r = random ?? Random.secure();
  return 'GZ-${[for (var i = 0; i < 6; i++) _refAlphabet[r.nextInt(_refAlphabet.length)]].join()}';
}

/// One message, ready for the contact page.
@immutable
class FeedbackMessage {
  final FeedbackKind kind;
  final String message;
  final String reference;
  final FeedbackDetails? details;

  const FeedbackMessage({
    required this.kind,
    required this.message,
    required this.reference,
    this.details,
  });

  /// "Gamez · Report a problem · GZ-7KQ2MD".
  String get subject {
    final s = 'Gamez · ${kind.title} · $reference';
    return s.length <= _pageSubjectMax ? s : s.substring(0, _pageSubjectMax);
  }

  /// The player's words, then the details while they are switched on.
  String get body {
    final text = message.trim();
    final d = details;
    final out = d == null
        ? text
        : [
            text,
            '',
            '— Technical details —',
            for (final (label, value) in d.rows) '$label: $value',
          ].join('\n');
    return out.length <= _pageMessageMax
        ? out
        : out.substring(0, _pageMessageMax);
  }

  /// The contact page with the subject and message filled in.
  Uri get contactUri => Uri.parse(
    kContactPage,
  ).replace(queryParameters: {'subject': subject, 'message': body});
}
