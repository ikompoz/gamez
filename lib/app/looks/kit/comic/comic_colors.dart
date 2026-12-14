// Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
//
// This software and its source code are proprietary and confidential.
// Unauthorized copying, distribution, modification, or use of this software,
// in whole or in part, is strictly prohibited without prior written permission
// from the copyright holder.
import 'package:flutter/painting.dart';

/// The colours the Comic Chaos prototype (docs/poc/comic.html) writes outside
/// its colour sets. They are the same in every colour set and in both themes;
/// every other colour of the look comes from its tokens.
abstract final class ComicColors {
  /// `--k`: printing ink. The line around lettering, the mask and the face
  /// of Captain Q, and the text on every bright colour.
  static const Color k = Color(0xFF16161D);

  /// `--cream`: the paper. The digits on the bomb, Captain Q's cuff and
  /// buckle.
  static const Color cream = Color(0xFFFFF6DF);

  /// The white of shines and of Captain Q's eyes.
  static const Color shine = Color(0xFFFFFFFF);

  /// The drop of sweat over a sad Captain Q.
  static const Color drop = Color(0xFF9FE0FF);
}
