// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ads.dart';

/// The ad units of one platform's app in AdMob.
class AdUnits {
  const AdUnits({required this.banner, required this.interstitial});

  final String banner;
  final String interstitial;

  bool get complete => banner.isNotEmpty && interstitial.isNotEmpty;
}

/// Gamez's own units, used in release builds. The app IDs they belong to are
/// in AndroidManifest.xml and Info.plist.
const AdUnits kAndroidAdUnits = AdUnits(
  banner: 'ca-app-pub-2332591842624910/6007029088',
  interstitial: 'ca-app-pub-2332591842624910/7556235276',
);
const AdUnits kIosAdUnits = AdUnits(
  banner: 'ca-app-pub-2332591842624910/1059467505',
  interstitial: 'ca-app-pub-2332591842624910/1684640694',
);

/// Google's sample units: test ads, for every build that is not a release.
/// Real ads in our own hands would count as invalid traffic.
const AdUnits kAndroidTestAdUnits = AdUnits(
  banner: 'ca-app-pub-3940256099942544/6300978111',
  interstitial: 'ca-app-pub-3940256099942544/1033173712',
);
const AdUnits kIosTestAdUnits = AdUnits(
  banner: 'ca-app-pub-3940256099942544/2934735716',
  interstitial: 'ca-app-pub-3940256099942544/4411468910',
);

/// Google Mobile Ads. Gamez is for all ages, so every request asks for the
/// treatment of children: no personalised ads, content rated G. That also
/// means no consent form, which must not be shown to children.
class AdMob implements AdsPlatform {
  const AdMob();

  /// Null where there are no ads (macOS, which is only for testing).
  static AdUnits? get units => switch (defaultTargetPlatform) {
    TargetPlatform.android =>
      kReleaseMode ? kAndroidAdUnits : kAndroidTestAdUnits,
    TargetPlatform.iOS => kReleaseMode ? kIosAdUnits : kIosTestAdUnits,
    _ => null,
  };

  @override
  Future<bool> start() async {
    if (!(units?.complete ?? false)) return false;
    // Before the SDK starts, so that no request goes out without it.
    await MobileAds.instance.updateRequestConfiguration(
      RequestConfiguration(
        ageRestrictedTreatment: AgeRestrictedTreatment.child,
        maxAdContentRating: MaxAdContentRating.g,
      ),
    );
    await MobileAds.instance.initialize();
    return true;
  }

  @override
  Future<AdsInterstitial?> loadInterstitial() async {
    final loaded = Completer<AdsInterstitial?>();
    await InterstitialAd.load(
      adUnitId: units!.interstitial,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) => loaded.complete(_AdMobInterstitial(ad)),
        onAdFailedToLoad: (error) {
          debugPrint('Full-screen ad: ${error.message}'); // l10n-ignore
          loaded.complete(null);
        },
      ),
    );
    return loaded.future;
  }

  @override
  Future<AdsBanner?> loadBanner() async {
    final loaded = Completer<AdsBanner?>();
    final banner = BannerAd(
      adUnitId: units!.banner,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          // Called again each time the banner refreshes.
          if (!loaded.isCompleted) {
            loaded.complete(_AdMobBanner(ad as BannerAd));
          }
        },
        onAdFailedToLoad: (ad, error) {
          debugPrint('Banner: ${error.message}'); // l10n-ignore
          // A failed refresh leaves the banner to the widget showing it.
          if (loaded.isCompleted) return;
          unawaited(ad.dispose());
          loaded.complete(null);
        },
      ),
    );
    await banner.load();
    return loaded.future;
  }
}

class _AdMobInterstitial implements AdsInterstitial {
  _AdMobInterstitial(this._ad);

  final InterstitialAd _ad;

  @override
  Future<bool> show() async {
    final shown = Completer<bool>();
    _ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (_) {
        if (!shown.isCompleted) shown.complete(true);
      },
      onAdDismissedFullScreenContent: (ad) => unawaited(ad.dispose()),
      onAdFailedToShowFullScreenContent: (ad, error) {
        debugPrint('Full-screen ad: ${error.message}'); // l10n-ignore
        unawaited(ad.dispose());
        if (!shown.isCompleted) shown.complete(false);
      },
    );
    await _ad.show();
    return shown.future;
  }

  @override
  void dispose() => unawaited(_ad.dispose());
}

class _AdMobBanner implements AdsBanner {
  _AdMobBanner(this._ad);

  final BannerAd _ad;

  @override
  Size get size => Size(_ad.size.width.toDouble(), _ad.size.height.toDouble());

  @override
  late final Widget view = AdWidget(ad: _ad);

  @override
  void dispose() => unawaited(_ad.dispose());
}
