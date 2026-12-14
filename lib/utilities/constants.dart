// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;

/// True in `flutter test`: looping animations and other timers that would
/// keep `pumpAndSettle` from returning are off.
final bool isInTest =
    !kIsWeb && Platform.environment.containsKey('FLUTTER_TEST');
