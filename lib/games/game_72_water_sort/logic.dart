/// Water Sort — the level ladder over the shared tube-sorting engine.
///
/// The rules are Color Sort's ([SortGame], pouring whole runs); what
/// Water Sort adds is more colours and a fixed ladder of levels, which
/// the shipped screen did not have: it was a copy of Color Sort with five
/// colours and two spare tubes, a fresh random deal each time, and no
/// levels at all.
library;

import '../game_71_color_sort/logic.dart';

export '../game_71_color_sort/logic.dart';

/// Levels per colour count.
const int kLevelsPerStep = 4;

/// The ladder: 6 colours up to 12, four levels each, every tube four deep
/// with two spares.
///
/// Each level is a fixed deal, from its own seed, so "Level 9" is the same
/// puzzle every time and a best score for it means something. The deal
/// for a seed is the first shuffle from it that the solver can solve.
final List<SortLevel> kWaterSortLevels = [
  for (var n = 1; n <= 7 * kLevelsPerStep; n++)
    SortLevel(
      label: 'Level $n',
      key: '$n',
      seed: 7200 + n,
      config: SortConfig(colors: 6 + (n - 1) ~/ kLevelsPerStep),
    ),
];
