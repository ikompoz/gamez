/// Solved Kakuro boards (game 23).
///
/// Each row is one grid line: a digit is a square the player fills, `#` is a
/// block. The clues are derived from these digits at load time, so the sums
/// shown can never disagree with the answer.
///
/// These are precomputed rather than generated at runtime. Generation has to
/// search for a digit fill whose clues admit exactly one answer, and most
/// fills are ambiguous — measured success was about 1 in 2 per attempt with
/// worst-case 8.6s on the 7x7. That is far too slow to run when a screen
/// opens, so the search was run once here and only verified boards kept.
///
/// `test/logic/game_23_logic_test.dart` re-checks every board: it must have
/// well-formed runs and exactly one solution.
library;

/// Solved boards the game deals from.
const List<List<String>> kKakuroBoards = [
  // layout 0, seed 1 — 11 squares
  [
    '######',
    '#97###',
    '#4971#',
    '##894#',
    '###83#',
    '######',
  ],
  // layout 0, seed 2 — 11 squares
  [
    '######',
    '#26###',
    '#5816#',
    '##958#',
    '###29#',
    '######',
  ],
  // layout 0, seed 4 — 11 squares
  [
    '######',
    '#18###',
    '#5231#',
    '##984#',
    '###93#',
    '######',
  ],
  // layout 0, seed 5 — 11 squares
  [
    '######',
    '#48###',
    '#5613#',
    '##941#',
    '###29#',
    '######',
  ],
  // layout 1, seed 2 — 12 squares
  [
    '######',
    '#41#1#',
    '#8692#',
    '#5#54#',
    '#91###',
    '######',
  ],
  // layout 1, seed 4 — 12 squares
  [
    '######',
    '#58#1#',
    '#3679#',
    '#1#27#',
    '#69###',
    '######',
  ],
  // layout 1, seed 6 — 12 squares
  [
    '######',
    '#57#1#',
    '#7896#',
    '#9#84#',
    '#41###',
    '######',
  ],
  // layout 1, seed 8 — 12 squares
  [
    '######',
    '#13#1#',
    '#8974#',
    '#5#95#',
    '#21###',
    '######',
  ],
  // layout 2, seed 1 — 12 squares
  [
    '######',
    '##142#',
    '#4591#',
    '#137##',
    '#26###',
    '######',
  ],
  // layout 2, seed 3 — 12 squares
  [
    '######',
    '##514#',
    '#8739#',
    '#689##',
    '#49###',
    '######',
  ],
  // layout 2, seed 17 — 12 squares
  [
    '######',
    '##597#',
    '#4271#',
    '#214##',
    '#63###',
    '######',
  ],
  // layout 2, seed 23 — 12 squares
  [
    '######',
    '##968#',
    '#7845#',
    '#421##',
    '#95###',
    '######',
  ],
  // layout 3, seed 1 — 20 squares
  [
    '#######',
    '#29##31',
    '#43859#',
    '##241##',
    '#18926#',
    '#97##2#',
    '#######',
  ],
  // layout 3, seed 2 — 20 squares
  [
    '#######',
    '#98##72',
    '#85679#',
    '##789##',
    '#21385#',
    '#86##8#',
    '#######',
  ],
  // layout 3, seed 4 — 20 squares
  [
    '#######',
    '#54##31',
    '#13972#',
    '##689##',
    '#71423#',
    '#92##4#',
    '#######',
  ],
  // layout 3, seed 9 — 20 squares
  [
    '#######',
    '#59##29',
    '#12596#',
    '##162##',
    '#17985#',
    '#48##2#',
    '#######',
  ],
];
