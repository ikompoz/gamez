/// Ball Sort — single-ball moves over the shared tube-sorting engine.
///
/// The shipped Ball Sort was Color Sort's code with circles drawn instead
/// of bands: it poured the whole run of a colour at once, so it was not
/// ball sort at all. Here a move carries exactly one ball
/// ([MoveMode.single]), which makes a deal of the same size a longer and
/// different puzzle — a solution averages 35 moves at six colours, where
/// pouring needs about half that.
library;

import '../game_71_color_sort/logic.dart';

export '../game_71_color_sort/logic.dart';

/// The difficulties. Hard has a single spare tube: most random deals
/// with one spare cannot be solved (about 190 in 200 at seven colours),
/// so the solver deals only those that can.
const List<SortLevel> kBallSortLevels = [
  SortLevel(
    label: 'Easy',
    key: 'easy',
    config: SortConfig(colors: 4, mode: MoveMode.single),
  ),
  SortLevel(
    label: 'Medium',
    key: 'medium',
    config: SortConfig(colors: 7, mode: MoveMode.single),
  ),
  SortLevel(
    label: 'Hard',
    key: 'hard',
    config: SortConfig(colors: 7, spareTubes: 1, mode: MoveMode.single),
  ),
];
