// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';

import '../utilities/constants.dart';

/// Firebase basics: Analytics, Crashlytics and Remote Config (project
/// `ikompoz-gamez`).
///
/// The app is offline first: every game works without Firebase. When it
/// cannot start (no network on first launch, tests, macOS), [start] fails
/// quietly and every call here is a no-op.
class Analytics {
  Analytics._();

  static final Analytics instance = Analytics._();

  bool _ready = false;
  FirebaseAnalytics? _analytics;

  bool get ready => _ready;

  final Completer<bool> _configFetched = Completer<bool>();

  /// Completes once Remote Config was asked for this launch's values: true
  /// when they are fresh, false when offline or without Firebase.
  Future<bool> get configFetched => _configFetched.future;

  /// Slug of the game the player opened last, for [gameEnded].
  String? _game;

  /// Starts Firebase without holding up the first frame.
  Future<void> start() async {
    // No Firebase app is registered for macOS, which is only for testing.
    if (isInTest || defaultTargetPlatform == TargetPlatform.macOS) {
      _configFetched.complete(false);
      return;
    }
    try {
      await Firebase.initializeApp().timeout(const Duration(seconds: 5));
      _analytics = FirebaseAnalytics.instance;
      FlutterError.onError =
          FirebaseCrashlytics.instance.recordFlutterFatalError;
      PlatformDispatcher.instance.onError = (error, stack) {
        FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
        return true;
      };
      await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(
        !kDebugMode,
      );
      final config = FirebaseRemoteConfig.instance;
      await config.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 8),
          minimumFetchInterval: const Duration(hours: 6),
        ),
      );
      _ready = true;
      unawaited(_fetchConfig(config));
    } catch (error) {
      debugPrint('Firebase not available: $error'); // l10n-ignore
      if (!_configFetched.isCompleted) _configFetched.complete(false);
    }
  }

  Future<void> _fetchConfig(FirebaseRemoteConfig config) async {
    var fetched = false;
    try {
      // Its result only says whether anything changed; failing throws.
      await config.fetchAndActivate();
      fetched = true;
    } catch (_) {
      // Offline: the values of the last launch still apply.
    }
    _configFetched.complete(fetched);
  }

  void log(String name, [Map<String, Object>? parameters]) {
    final analytics = _analytics;
    if (!_ready || analytics == null) return;
    unawaited(
      analytics.logEvent(name: name, parameters: parameters).catchError((_) {}),
    );
  }

  /// The player opened the game with [slug] from Home.
  void gameOpened(String slug) {
    _game = slug;
    log('game_open', {'game': slug});
  }

  /// A round of the game opened last ended with [outcome] (won, lost, draw).
  void gameEnded(String outcome, {bool newRecord = false}) {
    log('game_end', {
      'game': _game ?? 'unknown',
      'outcome': outcome,
      'new_record': newRecord ? 1 : 0,
    });
  }

  /// A Remote Config value, [fallback] while Firebase is not ready.
  int remoteInt(String key, int fallback) {
    if (!_ready) return fallback;
    try {
      final value = FirebaseRemoteConfig.instance.getValue(key);
      return value.source == ValueSource.valueStatic ? fallback : value.asInt();
    } catch (_) {
      return fallback;
    }
  }

  /// A Remote Config switch, [fallback] while it is not set.
  bool remoteBool(String key, bool fallback) {
    if (!_ready) return fallback;
    try {
      final value = FirebaseRemoteConfig.instance.getValue(key);
      return value.source == ValueSource.valueStatic
          ? fallback
          : value.asBool();
    } catch (_) {
      return fallback;
    }
  }

  /// A Remote Config text, empty while it is not set.
  String remoteString(String key) {
    if (!_ready) return '';
    try {
      return FirebaseRemoteConfig.instance.getString(key).trim();
    } catch (_) {
      return '';
    }
  }
}
