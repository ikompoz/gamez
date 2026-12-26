// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import 'admob.dart';
import 'analytics.dart';
import 'preferences.dart';

/// A loaded full-screen ad.
abstract interface class AdsInterstitial {
  /// Shows the ad; whether it really appeared.
  Future<bool> show();
  void dispose();
}

/// A loaded banner and the widget that shows it.
abstract interface class AdsBanner {
  Size get size;
  Widget get view;
  void dispose();
}

/// The ad SDK, in one place so tests can replace it. [AdMob] is the real one.
abstract interface class AdsPlatform {
  /// Starts the SDK; whether ads can be requested.
  Future<bool> start();

  /// Null when there is no ad to show.
  Future<AdsInterstitial?> loadInterstitial();
  Future<AdsBanner?> loadBanner();
}

/// Debug builds only: ads on without Remote Config, to try them out
/// (`flutter run --dart-define=ADS=true`). They are Google's test ads.
const bool _forced = kDebugMode && bool.fromEnvironment('ADS');

/// Where and when ads show. Off unless Remote Config sets `ads_enabled`, and
/// while off nothing of the ad SDK starts.
///
/// Two places, each with its own Remote Config key:
/// - a banner at the bottom of Home (`ads_home_banner`);
/// - a full-screen ad on the result of a finished round, at most every
///   `ads_rounds_between_interstitials` rounds and
///   `ads_minutes_between_interstitials` minutes.
///
/// Never at launch, never during a game, never on a tap on New Game, and
/// none before launch number `ads_from_launch`. docs/ADS_PLAN.md has the
/// reasons and what is left to do before turning ads on.
///
/// Does nothing until [start], which only `main` calls.
class Ads {
  Ads({
    this.platform = const AdMob(),
    this.clock = DateTime.now,
    bool Function(String key, bool fallback)? remoteBool,
    int Function(String key, int fallback)? remoteInt,
  }) : _remoteBool = remoteBool ?? Analytics.instance.remoteBool,
       _remoteInt = remoteInt ?? Analytics.instance.remoteInt;

  static Ads instance = Ads();

  /// Lets the player see the result, and confetti end, before the ad.
  static const Duration pause = Duration(seconds: 3);

  /// AdMob drops a loaded ad after an hour.
  static const Duration _adLife = Duration(minutes: 55);

  final AdsPlatform platform;
  final DateTime Function() clock;
  final bool Function(String key, bool fallback) _remoteBool;
  final int Function(String key, int fallback) _remoteInt;

  Preferences? _preferences;
  bool _starting = false;
  AdsInterstitial? _interstitial;
  DateTime? _loadedAt;
  DateTime? _shownAt;
  bool _loading = false;

  /// True once the SDK runs and ads can be requested.
  ValueListenable<bool> get ready => _ready;
  final ValueNotifier<bool> _ready = ValueNotifier(false);

  bool get enabled => _forced || _remoteBool('ads_enabled', false);
  bool get homeBannerEnabled => enabled && _remoteBool('ads_home_banner', true);

  /// 0 (or a value that is not a number) turns the full-screen ads off.
  int get roundsBetween => _remoteInt('ads_rounds_between_interstitials', 3);
  int get minutesBetween => _remoteInt('ads_minutes_between_interstitials', 3);
  int get fromLaunch => _remoteInt('ads_from_launch', 2);

  /// Counts this launch, so that a new player's first one has no ads.
  void start(Preferences preferences) {
    _preferences = preferences;
    preferences.launches = preferences.launches + 1;
  }

  /// Home is in front and Remote Config was asked for this launch's values:
  /// starts the SDK if ads are on. Safe to call every time.
  Future<void> homeShown() async {
    final preferences = _preferences;
    if (preferences == null || _ready.value || _starting || !enabled) return;
    if (!_forced && preferences.launches < fromLaunch) return;
    _starting = true;
    try {
      _ready.value = await platform.start();
    } catch (_) {
      // The app goes on without ads.
    } finally {
      _starting = false;
    }
  }

  Future<AdsBanner?> loadHomeBanner() async {
    if (!_ready.value || !homeBannerEnabled) return null;
    try {
      return await platform.loadBanner();
    } catch (_) {
      return null;
    }
  }

  /// Counts a finished round and shows the full-screen ad when it is due.
  /// The ad waits for a later round when the store's review card came up
  /// after this one ([reviewAsked]), when none is loaded, or when the player
  /// has moved on ([stillShowing] is false).
  Future<void> roundEnded({
    required bool reviewAsked,
    required bool Function() stillShowing,
  }) async {
    final preferences = _preferences;
    final every = roundsBetween;
    if (preferences == null || !_ready.value || !enabled || every <= 0) return;
    final rounds = preferences.roundsSinceAd + 1;
    preferences.roundsSinceAd = rounds;
    _dropExpired();
    if (rounds >= every &&
        _interstitial != null &&
        !reviewAsked &&
        _minutesPassed) {
      await Future<void>.delayed(pause);
      if (stillShowing() && _inForeground) await _show(preferences);
    }
    // Ahead of the round it is for: an ad that has to load first would come
    // up late, in the next game.
    if (preferences.roundsSinceAd + 1 >= every) await _load();
  }

  bool get _minutesPassed {
    final shownAt = _shownAt;
    return shownAt == null ||
        clock().difference(shownAt).inMinutes >= minutesBetween;
  }

  bool get _inForeground {
    final state = WidgetsBinding.instance.lifecycleState;
    return state == null || state == AppLifecycleState.resumed;
  }

  Future<void> _show(Preferences preferences) async {
    final ad = _interstitial;
    if (ad == null) return;
    _interstitial = null;
    try {
      if (!await ad.show()) return;
      preferences.roundsSinceAd = 0;
      _shownAt = clock();
    } catch (_) {
      ad.dispose();
    }
  }

  void _dropExpired() {
    final loadedAt = _loadedAt;
    if (loadedAt == null || clock().difference(loadedAt) < _adLife) return;
    _interstitial?.dispose();
    _interstitial = null;
  }

  Future<void> _load() async {
    if (_interstitial != null || _loading) return;
    _loading = true;
    try {
      _interstitial = await platform.loadInterstitial();
      _loadedAt = clock();
    } catch (_) {
      // Asked for again after the next round.
    } finally {
      _loading = false;
    }
  }
}
