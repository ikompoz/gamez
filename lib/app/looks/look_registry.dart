// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'package:flutter/foundation.dart';
import 'package:gamez/app/looks/app_look.dart';
import 'package:gamez/app/looks/look_spec.dart';
import 'package:gamez/app/looks/specs/comic_look.dart';

/// Every look the app knows, by id.
///
/// A look that is not registered, or not released in a release build, falls
/// back to the default look. A stored value can therefore never leave the
/// app without a look.
class LookRegistry {
  LookRegistry._();

  static final Map<AppLook, LookSpec> _builtIn = <AppLook, LookSpec>{
    AppLook.comic: comicLook,
  };

  static final Map<AppLook, LookSpec> _testOverrides = <AppLook, LookSpec>{};

  /// The specification of [look], or of the default look if [look] is not
  /// registered.
  static LookSpec of(AppLook look) =>
      _testOverrides[look] ?? _builtIn[look] ?? _builtIn[kDefaultLook]!;

  static bool isRegistered(AppLook look) =>
      _testOverrides.containsKey(look) || _builtIn.containsKey(look);

  /// Every registered look, in the order of [AppLook].
  static List<LookSpec> get all => [
    for (final look in AppLook.values)
      if (isRegistered(look)) of(look),
  ];

  /// The looks a player can pick. Looks that are not released yet are
  /// included in debug builds only, unless [includeUnreleased] says otherwise.
  static List<LookSpec> selectable({bool? includeUnreleased}) {
    final showAll = includeUnreleased ?? kDebugMode;
    return [
      for (final spec in all)
        if (spec.released || showAll) spec,
    ];
  }

  /// The look for a stored id. Unknown, unregistered and unreleased ids give
  /// the default look.
  static AppLook resolve(String? stored, {bool? includeUnreleased}) {
    final look = parseAppLook(stored);
    if (!isRegistered(look)) return kDefaultLook;
    final showAll = includeUnreleased ?? kDebugMode;
    return of(look).released || showAll ? look : kDefaultLook;
  }

  /// Registers [spec] under its id for the length of a test.
  @visibleForTesting
  static void debugRegister(LookSpec spec) => _testOverrides[spec.id] = spec;

  /// Removes a look registered with [debugRegister].
  @visibleForTesting
  static void debugUnregister(AppLook look) => _testOverrides.remove(look);

  /// Removes every look registered with [debugRegister].
  @visibleForTesting
  static void debugReset() => _testOverrides.clear();
}
