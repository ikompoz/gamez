// The update prompt and the forced update, from Remote Config values.
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/core/feel/game_feel.dart';
import 'package:gamez/home/update_gate.dart';
import 'package:gamez/l10n/l10n.dart';
import 'package:gamez/main.dart';
import 'package:gamez/services/app_update.dart';
import 'package:gamez/services/preferences.dart';
import 'package:gamez/services/store_review.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fonts.dart';

class _FakeStore implements StoreReviewPlatform {
  bool opens = true;
  final List<Uri> opened = [];

  @override
  Future<bool> cardAvailable() async => false;
  @override
  Future<void> requestCard() async {}
  @override
  Future<bool> open(Uri uri) async {
    opened.add(uri);
    return opens;
  }

  @override
  Future<int?> appStoreId(String bundleId) async => 123;
}

void main() {
  final en = lookupAppLocalizations(const Locale('en'));
  late Map<String, String> config;
  // Null: fetched at once. A future made in setUp would live outside the
  // widget tests' fake clock, and pumping would not deliver it.
  Completer<bool>? fetched;
  late Preferences preferences;
  late _FakeStore store;
  late DateTime now;

  setUpAll(loadBundledFontsForTest);
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await GameFeel.load();
    preferences = await Preferences.load();
    config = {};
    fetched = null;
    store = _FakeStore();
    now = DateTime(2026, 3, 1);
    final (update, review) = (AppUpdate.instance, StoreReview.instance);
    addTearDown(() {
      AppUpdate.instance = update;
      StoreReview.instance = review;
    });
    AppUpdate.instance = AppUpdate(
      configFetched: () => fetched?.future ?? Future.value(true),
      remoteString: (key) => config[key] ?? '',
      version: () async => '1.2.0',
      clock: () => now,
    )..start(preferences);
    StoreReview.instance = StoreReview(platform: store)..start(preferences);
  });

  test('versions compare by number, part by part', () {
    int c(String a, String b) => AppUpdate.compareVersions(a, b).sign;
    expect(c('1.9.0', '1.10.0'), -1);
    expect(c('1.2', '1.2.0'), 0);
    expect(c('2.0.0', '1.9.9'), 1);
    expect(c('1.2.0+5', '1.2.0+9'), 0);
    expect(c('1.0.0', ''), 1);
    expect(c('1.0.0', 'soon'), 1);
  });

  test('nothing is set, or this version is new enough: no action', () async {
    expect(await AppUpdate.instance.pending(), UpdateAction.none);
    config = {'latest_version': '1.2.0', 'min_supported_version': '1.2.0'};
    expect(await AppUpdate.instance.pending(), UpdateAction.none);
  });

  test('the prompt returns after three days, or for a newer version', () async {
    config = {'latest_version': '1.3.0'};
    final update = AppUpdate.instance;
    expect(await update.pending(), UpdateAction.prompt);
    update.prompted();
    now = now.add(const Duration(days: 2));
    expect(await update.pending(), UpdateAction.none);
    config = {'latest_version': '1.4.0'};
    expect(await update.pending(), UpdateAction.prompt);
    config = {'latest_version': '1.3.0'};
    now = now.add(const Duration(days: 1));
    expect(await update.pending(), UpdateAction.prompt);
  });

  test('an offline player is never blocked', () async {
    config = {'min_supported_version': '2.0.0'};
    fetched = Completer<bool>()..complete(false);
    expect(await AppUpdate.instance.pending(), UpdateAction.none);
  });

  testWidgets('Home prompts once; Update now opens the store', (tester) async {
    config = {'latest_version': '1.3.0'};
    await tester.pumpWidget(GamezApp(preferences: preferences));
    await tester.pumpAndSettle();
    expect(find.text(en.updateTitle), findsOneWidget);
    await tester.tap(find.text(en.updateNow));
    await tester.pumpAndSettle();
    expect(find.text(en.updateTitle), findsNothing);
    expect(store.opened.single.host, 'play.google.com');
    // Updating is not rating: the review ask stays on.
    expect(preferences.reviewDone, isFalse);
  });

  testWidgets('waits for the player to come back from a game', (tester) async {
    config = {'latest_version': '1.3.0'};
    final fetching = fetched = Completer<bool>();
    await tester.pumpWidget(GamezApp(preferences: preferences));
    await tester.pumpAndSettle();
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    unawaited(
      navigator.push(MaterialPageRoute<void>(builder: (_) => const Scaffold())),
    );
    await tester.pumpAndSettle();
    fetching.complete(true);
    await tester.pumpAndSettle();
    expect(find.text(en.updateTitle), findsNothing);
    navigator.pop();
    await tester.pumpAndSettle();
    expect(find.text(en.updateTitle), findsOneWidget);
  });

  testWidgets('a forced update leaves only the store', (tester) async {
    config = {'min_supported_version': '1.3.0'};
    store.opens = false;
    await tester.pumpWidget(GamezApp(preferences: preferences));
    await tester.pumpAndSettle();
    expect(find.byType(UpdateRequiredScreen), findsOneWidget);
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    expect(navigator.canPop(), isFalse);
    await tester.tap(find.text(en.updateNow));
    await tester.pumpAndSettle();
    expect(find.text(en.storeCouldNotOpen), findsOneWidget);
  });

  for (final code in kLocaleNativeNames.keys) {
    testWidgets('$code: both fit a small phone with large text', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 568) * 2;
      tester.view.devicePixelRatio = 2;
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      final l = lookupAppLocalizations(Locale(code));
      preferences.language = code;

      config = {'latest_version': '1.3.0'};
      await tester.pumpWidget(
        GamezApp(
          preferences: preferences,
          home: const UpdateGate(child: Scaffold()),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(l.updateBody), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
      config = {'min_supported_version': '1.3.0'};
      await tester.pumpWidget(
        GamezApp(
          preferences: preferences,
          home: const UpdateGate(child: Scaffold()),
        ),
      );
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text(l.updateNow));
      expect(find.text(l.updateRequiredBody), findsOneWidget);
    });
  }
}
