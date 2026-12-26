// The AdMob IDs in the code and in the native files fit together.
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/services/admob.dart';

const _sample = 'ca-app-pub-3940256099942544';

String _appId(String file, RegExp pattern) =>
    pattern.firstMatch(File(file).readAsStringSync())!.group(1)!;

void main() {
  final apps = {
    'Android': (
      kAndroidAdUnits,
      _appId(
        'android/app/src/main/AndroidManifest.xml',
        RegExp(r'gms\.ads\.APPLICATION_ID"\s+android:value="([^"]+)"'),
      ),
    ),
    'iOS': (
      kIosAdUnits,
      _appId(
        'ios/Runner/Info.plist',
        RegExp(r'GADApplicationIdentifier</key>\s*<string>([^<]+)<'),
      ),
    ),
  };

  apps.forEach((name, app) {
    final (units, appId) = app;
    test('$name: the app ID and the ad units belong together', () {
      expect(appId, matches(RegExp(r'^ca-app-pub-\d{16}~\d{10}$')));
      expect(appId, isNot(startsWith(_sample)));
      final publisher = appId.split('~').first;
      expect([
        units.banner,
        units.interstitial,
      ], everyElement(matches(RegExp('^$publisher/\\d{10}\$'))));
    });
  });

  test('no ID is used twice', () {
    final ids = [
      for (final (units, appId) in apps.values) ...[
        appId,
        units.banner,
        units.interstitial,
      ],
    ];
    expect(ids.toSet(), hasLength(ids.length));
  });

  test('a build that is not a release asks for test ads', () {
    for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
      debugDefaultTargetPlatformOverride = platform;
      expect(AdMob.units!.banner, startsWith(_sample));
      expect(AdMob.units!.interstitial, startsWith(_sample));
    }
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    expect(AdMob.units, isNull);
    debugDefaultTargetPlatformOverride = null;
  });

  test('no advertising ID, on either platform', () {
    final manifest = File(
      'android/app/src/main/AndroidManifest.xml',
    ).readAsStringSync();
    for (final permission in [
      'com.google.android.gms.permission.AD_ID',
      'android.permission.ACCESS_ADSERVICES_AD_ID',
      'android.permission.ACCESS_ADSERVICES_ATTRIBUTION',
      'android.permission.ACCESS_ADSERVICES_TOPICS',
    ]) {
      expect(manifest, contains('"$permission" tools:node="remove"'));
    }
    expect(
      File('ios/Runner/Info.plist').readAsStringSync(),
      isNot(contains('NSUserTrackingUsageDescription')),
    );
  });
}
