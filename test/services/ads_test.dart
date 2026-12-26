// When ads show, and that nothing of the ad SDK runs while they are off.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/home/home_banner.dart';
import 'package:gamez/home/home_screen.dart';
import 'package:gamez/main.dart';
import 'package:gamez/services/ads.dart';
import 'package:gamez/services/app_update.dart';
import 'package:gamez/services/preferences.dart';
import 'package:gamez/services/store_review.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fonts.dart';

class _FakeInterstitial implements AdsInterstitial {
  _FakeInterstitial(this.platform);
  final _FakePlatform platform;

  @override
  Future<bool> show() async {
    if (platform.showFails) return false;
    platform.shown++;
    return true;
  }

  @override
  void dispose() => platform.disposed++;
}

class _FakeBanner implements AdsBanner {
  _FakeBanner(this.platform);
  final _FakePlatform platform;

  @override
  Size get size => const Size(320, 50);
  @override
  Widget get view => const ColoredBox(key: ValueKey('ad'), color: Colors.red);
  @override
  void dispose() => platform.disposed++;
}

class _FakePlatform implements AdsPlatform {
  int starts = 0, loads = 0, bannerLoads = 0, shown = 0, disposed = 0;
  bool starting = true, hasAds = true, showFails = false;

  @override
  Future<bool> start() async {
    starts++;
    return starting;
  }

  @override
  Future<AdsInterstitial?> loadInterstitial() async {
    loads++;
    return hasAds ? _FakeInterstitial(this) : null;
  }

  @override
  Future<AdsBanner?> loadBanner() async {
    bannerLoads++;
    return hasAds ? _FakeBanner(this) : null;
  }
}

class _FakeReview implements StoreReviewPlatform {
  int requests = 0;
  @override
  Future<bool> cardAvailable() async => true;
  @override
  Future<void> requestCard() async => requests++;
  @override
  Future<bool> open(Uri uri) async => true;
  @override
  Future<int?> appStoreId(String bundleId) async => null;
}

void main() {
  late _FakePlatform platform;
  late _FakeReview reviewCard;
  late Preferences preferences;
  late Map<String, Object> remote;
  late DateTime now;
  late Ads ads;

  setUpAll(loadBundledFontsForTest);
  setUp(() async {
    // The second launch, once Ads.start has counted it.
    SharedPreferences.setMockInitialValues({'app.launches': 1});
    await GameFeel.load();
    preferences = await Preferences.load();
    platform = _FakePlatform();
    reviewCard = _FakeReview();
    remote = {'ads_enabled': true};
    now = DateTime(2026, 3, 1);
    final (a, r, u) = (Ads.instance, StoreReview.instance, AppUpdate.instance);
    addTearDown(() {
      Ads.instance = a;
      StoreReview.instance = r;
      AppUpdate.instance = u;
    });
    AppUpdate.instance = AppUpdate(
      configFetched: () => Future.value(true),
      remoteString: (_) => '',
      version: () async => '1.0.0',
    );
    StoreReview.instance = StoreReview(platform: reviewCard);
    Ads.instance = ads = Ads(
      platform: platform,
      clock: () => now,
      remoteBool: (key, fallback) => remote[key] as bool? ?? fallback,
      remoteInt: (key, fallback) => remote[key] as int? ?? fallback,
    );
  });

  /// Plays a round to its result, looks at it for [showFor] and goes on.
  Future<void> round(
    WidgetTester tester, {
    Duration showFor = const Duration(seconds: 4),
    GameOutcome outcome = GameOutcome.lost,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: WinBanner(outcome: outcome, message: 'Done'),
        ),
      ),
    );
    await tester.pump(showFor);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 4));
    now = now.add(const Duration(minutes: 1));
  }

  Future<void> rounds(WidgetTester tester, int count) async {
    for (var i = 0; i < count; i++) {
      await round(tester);
    }
  }

  Future<void> begin() async {
    ads.start(preferences);
    await ads.homeShown();
  }

  testWidgets('off by default: the SDK never starts', (tester) async {
    remote = {};
    await begin();
    await rounds(tester, 8);
    expect(platform.starts, 0);
    expect(platform.loads, 0);
    expect(await ads.loadHomeBanner(), isNull);
  });

  testWidgets('no ads in the first launch', (tester) async {
    preferences.launches = 0;
    await begin();
    await rounds(tester, 4);
    expect(platform.starts, 0);
  });

  testWidgets('nothing without start, or when the SDK has no ads to give', (
    tester,
  ) async {
    await ads.homeShown();
    expect(platform.starts, 0);
    platform.starting = false;
    await begin();
    await rounds(tester, 4);
    expect(platform.starts, 1);
    expect(platform.loads, 0);
  });

  testWidgets('a full-screen ad after every third round', (tester) async {
    await begin();
    await round(tester);
    expect(platform.loads, 0, reason: 'nothing loads before it is needed');
    await round(tester);
    expect((platform.loads, platform.shown), (1, 0));
    await round(tester);
    expect(platform.shown, 1);
    await rounds(tester, 2);
    expect(platform.shown, 1);
    await round(tester);
    expect(platform.shown, 2);
  });

  testWidgets('it leaves time to see the result first', (tester) async {
    await begin();
    await rounds(tester, 2);
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: WinBanner(outcome: GameOutcome.won, message: 'Done'),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 2900));
    expect(platform.shown, 0);
    await tester.pump(const Duration(milliseconds: 200));
    expect(platform.shown, 1);
  });

  testWidgets('a player who moves on sees it after a later round', (
    tester,
  ) async {
    await begin();
    await rounds(tester, 2);
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: WinBanner(outcome: GameOutcome.won, message: 'Done'),
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
    expect(platform.shown, 0);
    await round(tester);
    expect(platform.shown, 1);
  });

  testWidgets('not over a sheet opened on the result', (tester) async {
    await begin();
    await rounds(tester, 2);
    late BuildContext context;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (c) {
              context = c;
              return const WinBanner(
                outcome: GameOutcome.lost,
                message: 'Done',
              );
            },
          ),
        ),
      ),
    );
    showDialog<void>(context: context, builder: (_) => const Text('Rules'));
    await tester.pump(const Duration(seconds: 5));
    expect(platform.shown, 0);
  });

  testWidgets('not while the app is in the background', (tester) async {
    await begin();
    await rounds(tester, 2);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await round(tester);
    expect(platform.shown, 0);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await round(tester);
    expect(platform.shown, 1);
  });

  testWidgets('minutes apart, however short the rounds', (tester) async {
    remote['ads_rounds_between_interstitials'] = 1;
    remote['ads_minutes_between_interstitials'] = 5;
    await begin();
    await rounds(tester, 2);
    expect(platform.shown, 1);
    await rounds(tester, 4);
    expect(platform.shown, 1);
    await round(tester);
    expect(platform.shown, 2);
  });

  testWidgets('0 rounds, or a typo, turns the full-screen ads off', (
    tester,
  ) async {
    remote['ads_rounds_between_interstitials'] = 0;
    await begin();
    await rounds(tester, 6);
    expect(platform.loads, 0);
  });

  testWidgets('the review card and an ad never follow the same round', (
    tester,
  ) async {
    preferences.reviewGoodRounds = 4;
    StoreReview.instance.start(preferences);
    await begin();
    await rounds(tester, 2);
    await round(tester, outcome: GameOutcome.won);
    expect((reviewCard.requests, platform.shown), (1, 0));
    await round(tester);
    expect(platform.shown, 1);
  });

  testWidgets('an ad that fails to show stays due', (tester) async {
    await begin();
    platform.showFails = true;
    await rounds(tester, 3);
    expect(platform.shown, 0);
    platform.showFails = false;
    await round(tester);
    expect(platform.shown, 1);
  });

  testWidgets('an ad loaded an hour ago is replaced', (tester) async {
    await begin();
    await rounds(tester, 2);
    now = now.add(const Duration(hours: 1));
    await round(tester);
    expect((platform.disposed, platform.loads, platform.shown), (1, 2, 0));
    await round(tester);
    expect(platform.shown, 1);
  });

  group('Home', () {
    final ad = find.byKey(const ValueKey('ad'));

    Future<void> open(WidgetTester tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      AppUpdate.instance.start(preferences);
      ads.start(preferences);
      await tester.pumpWidget(GamezApp(preferences: preferences));
      await tester.pumpAndSettle();
    }

    testWidgets('has no ad and no gap while ads are off', (tester) async {
      remote = {};
      await open(tester);
      expect(platform.starts, 0);
      expect(ad, findsNothing);
      expect(tester.getSize(find.byType(HomeBanner)).height, 0);
    });

    testWidgets('shows one banner under the games', (tester) async {
      await open(tester);
      expect(ad, findsOneWidget);
      expect(tester.getSize(ad), const Size(320, 50));
      expect(
        tester.getBottomLeft(find.byType(CustomScrollView)).dy,
        lessThan(tester.getTopLeft(ad).dy),
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('the banner has its own switch', (tester) async {
      remote['ads_home_banner'] = false;
      await open(tester);
      expect(platform.starts, 1);
      expect(platform.bannerLoads, 0);
      expect(ad, findsNothing);
    });

    testWidgets('tries again when the player comes back', (tester) async {
      platform.hasAds = false;
      await open(tester);
      expect(ad, findsNothing);
      platform.hasAds = true;
      final navigator = Navigator.of(tester.element(find.byType(HomeScreen)));
      navigator.push(MaterialPageRoute<void>(builder: (_) => const Scaffold()));
      await tester.pumpAndSettle();
      navigator.pop();
      await tester.pumpAndSettle();
      expect(ad, findsOneWidget);
    });
  });
}
