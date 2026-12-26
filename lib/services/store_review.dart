// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:url_launcher/url_launcher.dart';

import 'analytics.dart';
import 'preferences.dart';

/// The platform side of [StoreReview], in one place so tests can replace it.
class StoreReviewPlatform {
  const StoreReviewPlatform();

  /// Whether this device can show the store's own review card.
  Future<bool> cardAvailable() => InAppReview.instance.isAvailable();

  /// Asks the store for its review card. The store may show nothing.
  Future<void> requestCard() => InAppReview.instance.requestReview();

  Future<bool> open(Uri uri) =>
      launchUrl(uri, mode: LaunchMode.externalApplication);

  /// The App Store's numeric ID of the app with [bundleId], or null while it
  /// is not on sale or Apple cannot be reached.
  Future<int?> appStoreId(String bundleId) async {
    final client = HttpClient();
    try {
      return await _lookUp(
        client,
        bundleId,
      ).timeout(const Duration(seconds: 5));
    } catch (_) {
      return null;
    } finally {
      client.close(force: true);
    }
  }

  Future<int?> _lookUp(HttpClient client, String bundleId) async {
    final request = await client.getUrl(
      Uri.https('itunes.apple.com', '/lookup', {'bundleId': bundleId}),
    );
    final response = await request.close();
    if (response.statusCode != HttpStatus.ok) return null;
    return switch (jsonDecode(await utf8.decodeStream(response))) {
      {'results': [{'trackId': final int id}, ...]} => id,
      _ => null,
    };
  }
}

/// Asks happy players for a store rating, by Quizl's rule: only the store's
/// own card, right after a good round (a win or a new record), first at the
/// [firstAskAtGoodRound]th one and then at most every [daysBetweenAsks] days
/// (Remote Config can change both).
/// No question of ours comes before the card, as both stores advise; they
/// ration it, so an ask may show nothing.
///
/// Does nothing until [start], which only `main` calls: widget tests and the
/// marketing captures never ask.
class StoreReview {
  StoreReview({
    this.platform = const StoreReviewPlatform(),
    this.clock = DateTime.now,
    int Function(String key, int fallback)? remoteInt,
  }) : _remoteInt = remoteInt ?? Analytics.instance.remoteInt;

  static StoreReview instance = StoreReview();

  static const int defaultFirstAsk = 5;
  static const int defaultDaysBetween = 30;

  int get firstAskAtGoodRound =>
      _setting('review_first_good_round', defaultFirstAsk);
  int get daysBetweenAsks =>
      _setting('review_days_between_asks', defaultDaysBetween);

  /// A Remote Config number; anything but a positive one (a typo reads as 0)
  /// would ask after every win, so it falls back.
  int _setting(String key, int fallback) {
    final value = _remoteInt(key, fallback);
    return value > 0 ? value : fallback;
  }

  /// Lets the player see the result before the card covers it.
  static const Duration pause = Duration(milliseconds: 1600);

  static const String appId = 'com.ikompoz.gamez';

  final StoreReviewPlatform platform;
  final DateTime Function() clock;
  final int Function(String key, int fallback) _remoteInt;
  Preferences? _preferences;

  void start(Preferences preferences) => _preferences = preferences;

  /// Whether a good round, the [goodRounds]th, may ask at [now].
  bool _isDue({
    required int goodRounds,
    required DateTime? lastAsk,
    required DateTime now,
  }) => lastAsk == null
      ? goodRounds >= firstAskAtGoodRound
      : now.difference(lastAsk).inDays >= daysBetweenAsks;

  /// Counts a finished round and asks for the review card when it is due.
  /// When the player has moved on during [pause] ([stillShowing] is false)
  /// the ask waits for the next good round, so it never interrupts a game.
  /// Returns whether the card was asked for.
  Future<bool> roundEnded({
    required bool good,
    required bool Function() stillShowing,
  }) async {
    final preferences = _preferences;
    if (preferences == null || !good || preferences.reviewDone) return false;
    final goodRounds = preferences.reviewGoodRounds + 1;
    preferences.reviewGoodRounds = goodRounds;
    final now = clock();
    if (!_isDue(
      goodRounds: goodRounds,
      lastAsk: preferences.reviewLastAsk,
      now: now,
    )) {
      return false;
    }
    await Future<void>.delayed(pause);
    try {
      if (!stillShowing() || !await platform.cardAvailable()) return false;
      if (!stillShowing()) return false;
      // Recorded first: the card reports nothing back, and a request that
      // fails is not repeated after every win.
      preferences.reviewLastAsk = now;
      await platform.requestCard();
      return true;
    } catch (_) {
      // No review card on this device.
      return false;
    }
  }

  /// Opens the store's review page, for the player who chose to rate the
  /// app; the card is no use there, because it can silently show nothing.
  /// Returns whether the page opened, and then the app never asks again.
  Future<bool> openReviewPage() async {
    final opened = await _open(review: true);
    if (opened) _preferences?.reviewDone = true;
    return opened;
  }

  /// Opens the app's store page, to update it. Returns whether it opened.
  Future<bool> openStorePage() => _open(review: false);

  Future<bool> _open({required bool review}) async {
    try {
      final uri = await _storePage(review: review);
      return uri != null && await platform.open(uri);
    } catch (_) {
      return false;
    }
  }

  Future<Uri?> _storePage({required bool review}) async {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return Uri.https('play.google.com', '/store/apps/details', {
          'id': appId,
        });
      case TargetPlatform.iOS:
        final id = await platform.appStoreId(appId);
        return id == null
            ? null
            : Uri.https(
                'apps.apple.com',
                '/app/id$id',
                review ? {'action': 'write-review'} : null,
              );
      default:
        return null;
    }
  }
}
