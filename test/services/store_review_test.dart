// When the app asks for a store review, and the Settings entry that opens
// the store page.
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/design/design.dart';
import 'package:gamez/home/settings_screen.dart';
import 'package:gamez/main.dart';
import 'package:gamez/services/preferences.dart';
import 'package:gamez/services/store_review.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakePlatform implements StoreReviewPlatform {
  bool available = true;
  bool requestFails = false;
  bool opens = true;
  int? storeId = 123;
  int requests = 0;
  final List<Uri> opened = [];

  @override
  Future<bool> cardAvailable() async => available;

  @override
  Future<void> requestCard() async {
    requests++;
    if (requestFails) throw StateError('no card');
  }

  @override
  Future<bool> open(Uri uri) async {
    opened.add(uri);
    return opens;
  }

  @override
  Future<int?> appStoreId(String bundleId) async => storeId;
}

void main() {
  late _FakePlatform platform;
  late Preferences preferences;
  late StoreReview review;
  late DateTime now;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    preferences = await Preferences.load();
    platform = _FakePlatform();
    now = DateTime(2026, 3, 1, 12);
    review = StoreReview(platform: platform, clock: () => now)
      ..start(preferences);
    final original = StoreReview.instance;
    StoreReview.instance = review;
    addTearDown(() => StoreReview.instance = original);
  });

  Future<void> banner(
    WidgetTester tester,
    GameOutcome outcome, {
    bool record = false,
    Duration showFor = const Duration(seconds: 3),
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: WinBanner(
            outcome: outcome,
            message: 'Done',
            isNewRecord: record,
          ),
        ),
      ),
    );
    await tester.pump(showFor);
    // The player goes on to the next round.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 3));
  }

  testWidgets('first asks at the fifth good round', (tester) async {
    for (var i = 0; i < 4; i++) {
      await banner(tester, GameOutcome.won);
    }
    expect(platform.requests, 0);
    await banner(tester, GameOutcome.won);
    expect(platform.requests, 1);
    expect(preferences.reviewLastAsk, now);
  });

  testWidgets('a lost round counts only with a new record', (tester) async {
    preferences.reviewGoodRounds = 4;
    await banner(tester, GameOutcome.lost);
    await banner(tester, GameOutcome.draw);
    expect(preferences.reviewGoodRounds, 4);
    expect(platform.requests, 0);
    await banner(tester, GameOutcome.lost, record: true);
    expect(platform.requests, 1);
  });

  testWidgets('asks again only after 30 days', (tester) async {
    preferences.reviewGoodRounds = 5;
    preferences.reviewLastAsk = now;
    now = now.add(const Duration(days: 29));
    await banner(tester, GameOutcome.won);
    expect(platform.requests, 0);
    now = now.add(const Duration(days: 1));
    await banner(tester, GameOutcome.won);
    expect(platform.requests, 1);
    await banner(tester, GameOutcome.won);
    expect(platform.requests, 1);
  });

  testWidgets('a player who moves on is asked after the next good round', (
    tester,
  ) async {
    preferences.reviewGoodRounds = 4;
    await banner(
      tester,
      GameOutcome.won,
      showFor: const Duration(milliseconds: 500),
    );
    expect(platform.requests, 0);
    expect(preferences.reviewLastAsk, isNull);
    await banner(tester, GameOutcome.won);
    expect(platform.requests, 1);
  });

  testWidgets('no card on the device: nothing is recorded', (tester) async {
    preferences.reviewGoodRounds = 4;
    platform.available = false;
    await banner(tester, GameOutcome.won);
    expect(platform.requests, 0);
    expect(preferences.reviewLastAsk, isNull);
  });

  testWidgets('a failed request waits for the next window', (tester) async {
    preferences.reviewGoodRounds = 4;
    platform.requestFails = true;
    await banner(tester, GameOutcome.won);
    await banner(tester, GameOutcome.won);
    expect(platform.requests, 1);
  });

  testWidgets('Remote Config changes the timing; a bad value does not', (
    tester,
  ) async {
    var remote = {'review_first_good_round': 2, 'review_days_between_asks': 10};
    StoreReview.instance = review = StoreReview(
      platform: platform,
      clock: () => now,
      remoteInt: (key, fallback) => remote[key] ?? fallback,
    )..start(preferences);
    await banner(tester, GameOutcome.won);
    expect(platform.requests, 0);
    await banner(tester, GameOutcome.won);
    expect(platform.requests, 1);
    now = now.add(const Duration(days: 10));
    await banner(tester, GameOutcome.won);
    expect(platform.requests, 2);
    remote = {'review_first_good_round': 0, 'review_days_between_asks': 0};
    expect(review.firstAskAtGoodRound, 5);
    expect(review.daysBetweenAsks, 30);
  });

  testWidgets('never asks when it was not started', (tester) async {
    StoreReview.instance = StoreReview(platform: platform);
    for (var i = 0; i < 6; i++) {
      await banner(tester, GameOutcome.won);
    }
    expect(platform.requests, 0);
  });

  Future<void> tapRate(WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      GamezApp(preferences: preferences, home: const SettingsScreen()),
    );
    await tester.pumpAndSettle();
    final rate = find.text(l10nEn.settingsRate);
    await tester.scrollUntilVisible(
      rate,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(rate);
    await tester.pumpAndSettle();
  }

  testWidgets(
    'Settings opens the store page, and then the app never asks',
    (tester) async {
      await tapRate(tester);
      expect(
        platform.opened.single.toString(),
        defaultTargetPlatform == TargetPlatform.iOS
            ? 'https://apps.apple.com/app/id123?action=write-review'
            : 'https://play.google.com/store/apps/details'
                  '?id=com.ikompoz.gamez',
      );
      expect(find.text(l10nEn.storeCouldNotOpen), findsNothing);
      expect(preferences.reviewDone, isTrue);

      preferences.reviewGoodRounds = 10;
      await banner(tester, GameOutcome.won);
      expect(platform.requests, 0);
    },
    variant: const TargetPlatformVariant({
      TargetPlatform.android,
      TargetPlatform.iOS,
    }),
  );

  testWidgets(
    'says so when the store page cannot open, and may still ask later',
    (tester) async {
      platform.storeId = null;
      await tapRate(tester);
      expect(platform.opened, isEmpty);
      expect(find.text(l10nEn.storeCouldNotOpen), findsOneWidget);
      expect(preferences.reviewDone, isFalse);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.iOS),
  );
}

final AppLocalizations l10nEn = lookupAppLocalizations(const Locale('en'));
