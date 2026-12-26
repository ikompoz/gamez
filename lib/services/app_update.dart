// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'package:package_info_plus/package_info_plus.dart';

import 'analytics.dart';
import 'preferences.dart';

/// What the player has to know about a newer version.
enum UpdateAction { none, prompt, force }

/// Whether this version is out of date, from two Remote Config keys: below
/// `latest_version` it prompts, below `min_supported_version` it blocks.
/// Unset, neither does anything.
///
/// Does nothing until [start], which only `main` calls.
class AppUpdate {
  AppUpdate({
    Future<bool> Function()? configFetched,
    String Function(String key)? remoteString,
    this.version = _installedVersion,
    this.clock = DateTime.now,
  }) : _configFetched =
           configFetched ?? (() => Analytics.instance.configFetched),
       _remoteString = remoteString ?? Analytics.instance.remoteString;

  static AppUpdate instance = AppUpdate();

  /// Days before the prompt comes back for the same version.
  static const int promptEveryDays = 3;

  final Future<bool> Function() _configFetched;
  final String Function(String key) _remoteString;
  final Future<String> Function() version;
  final DateTime Function() clock;
  Preferences? _preferences;

  static Future<String> _installedVersion() async =>
      (await PackageInfo.fromPlatform()).version;

  void start(Preferences preferences) => _preferences = preferences;

  String get _latest => _remoteString('latest_version');

  /// What to show now. Only values fetched in this launch count: a player
  /// who is offline cannot update, and keeps playing.
  Future<UpdateAction> pending() async {
    final preferences = _preferences;
    if (preferences == null || !await _configFetched()) {
      return UpdateAction.none;
    }
    final String installed;
    try {
      installed = await version();
    } catch (_) {
      return UpdateAction.none;
    }
    if (compareVersions(installed, _remoteString('min_supported_version')) <
        0) {
      return UpdateAction.force;
    }
    if (compareVersions(installed, _latest) >= 0) return UpdateAction.none;
    final promptedAt = preferences.updatePromptedAt;
    final promptedLately =
        preferences.updatePromptedVersion == _latest &&
        promptedAt != null &&
        clock().difference(promptedAt).inDays < promptEveryDays;
    return promptedLately ? UpdateAction.none : UpdateAction.prompt;
  }

  /// The prompt for the latest version is on screen.
  void prompted() => _preferences?.setUpdatePrompted(_latest, clock());

  /// Compares versions such as `1.4.5` part by part. A build number after
  /// `+` is ignored; a missing or unreadable part counts as 0, so an empty
  /// or mistyped version is older than any release.
  static int compareVersions(String a, String b) {
    List<int> parts(String v) => [
      for (final part in v.split('+').first.split('.'))
        int.tryParse(part.trim()) ?? 0,
    ];
    final pa = parts(a), pb = parts(b);
    for (var i = 0; i < pa.length || i < pb.length; i++) {
      final va = i < pa.length ? pa[i] : 0;
      final vb = i < pb.length ? pb[i] : 0;
      if (va != vb) return va.compareTo(vb);
    }
    return 0;
  }
}
