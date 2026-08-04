/// The puzzle set for game 39.
///
/// Every position here was generated and then verified with the move
/// generator in `logic.dart`: both kings present, black not already in
/// check, kings not adjacent, and **exactly one** move that mates (or, for
/// mate-in-2, exactly one move that forces mate against every reply).
///
/// This matters because the shipped set was not verified at all. Four of
/// its five puzzles were unsolvable — three stored answers were not legal
/// moves, and the fourth gave no check. `test/logic/game_39_logic_test.dart`
/// re-runs that verification over every puzzle, so a broken position
/// cannot be added later without failing the suite.
library;

/// A single mating puzzle. White is always to move.
class ChessPuzzle {
  final String title;

  /// A nudge towards the idea, without naming the move.
  final String hint;

  /// The key move in algebraic form, e.g. `e1e8`.
  ///
  /// Used for the reveal button and checked by the tests; the game judges
  /// the player against the rules rather than against this string.
  final String solution;

  /// 1 or 2.
  final int movesToMate;

  /// Eight rows, rank 8 first. Uppercase is white, `.` is empty.
  final List<String> board;

  const ChessPuzzle({
    required this.title,
    required this.hint,
    required this.solution,
    required this.movesToMate,
    required this.board,
  });
}

/// Twenty verified puzzles: fourteen mate-in-1 and six mate-in-2.
const List<ChessPuzzle> kChessPuzzles = [
  ChessPuzzle(
    title: 'Mate in 1 — Rook',
    hint: 'The rook on c4 has a move that ends it immediately.',
    solution: 'c4h4',
    movesToMate: 1,
    board: [
      '........',
      '........',
      '........',
      '........',
      '..R.....',
      'R.......',
      '.....K.k',
      '.r......',
    ],
  ),
  ChessPuzzle(
    title: 'Mate in 1 — Queen',
    hint: 'The queen on d7 has a move that ends it immediately.',
    solution: 'd7b7',
    movesToMate: 1,
    board: [
      'k.B.K...',
      '...Q....',
      '........',
      '........',
      '........',
      '......n.',
      '........',
      '........',
    ],
  ),
  ChessPuzzle(
    title: 'Mate in 1 — Queen',
    hint: 'The queen on d7 has a move that ends it immediately.',
    solution: 'd7g7',
    movesToMate: 1,
    board: [
      '......k.',
      '...Q....',
      '.....B..',
      '......K.',
      '........',
      '........',
      '........',
      '........',
    ],
  ),
  ChessPuzzle(
    title: 'Mate in 1 — Queen',
    hint: 'The queen on a2 has a move that ends it immediately.',
    solution: 'a2h2',
    movesToMate: 1,
    board: [
      '........',
      '....r...',
      '........',
      '.....K..',
      '.......k',
      '........',
      'Q.......',
      '........',
    ],
  ),
  ChessPuzzle(
    title: 'Mate in 1 — Queen',
    hint: 'The queen on h1 has a move that ends it immediately.',
    solution: 'h1b1',
    movesToMate: 1,
    board: [
      '....r...',
      '........',
      '........',
      '.....B..',
      '.K......',
      '........',
      '.k......',
      '.......Q',
    ],
  ),
  ChessPuzzle(
    title: 'Mate in 1 — Queen',
    hint: 'The queen on e3 has a move that ends it immediately.',
    solution: 'e3e8',
    movesToMate: 1,
    board: [
      '.....k..',
      '......r.',
      '........',
      'KB......',
      '........',
      '....Q...',
      '........',
      '........',
    ],
  ),
  ChessPuzzle(
    title: 'Mate in 1 — Queen',
    hint: 'The queen on c5 has a move that ends it immediately.',
    solution: 'c5e7',
    movesToMate: 1,
    board: [
      '..N.k...',
      '........',
      '........',
      '..Q.....',
      '.....Kp.',
      '........',
      '........',
      '........',
    ],
  ),
  ChessPuzzle(
    title: 'Mate in 1 — Rook',
    hint: 'The rook on h4 has a move that ends it immediately.',
    solution: 'h4a4',
    movesToMate: 1,
    board: [
      '........',
      'k.......',
      '........',
      '.R......',
      '.......R',
      '..K.....',
      '..p.....',
      '........',
    ],
  ),
  ChessPuzzle(
    title: 'Mate in 1 — Rook',
    hint: 'The rook on a1 has a move that ends it immediately.',
    solution: 'a1h1',
    movesToMate: 1,
    board: [
      '........',
      '........',
      '........',
      '........',
      '...r.R..',
      '.....K.k',
      '........',
      'R.......',
    ],
  ),
  ChessPuzzle(
    title: 'Mate in 1 — Rook',
    hint: 'The rook on e7 has a move that ends it immediately.',
    solution: 'e7e8',
    movesToMate: 1,
    board: [
      'k.......',
      '....R.B.',
      '.K......',
      '........',
      '........',
      '........',
      'n.......',
      '........',
    ],
  ),
  ChessPuzzle(
    title: 'Mate in 1 — Queen',
    hint: 'The queen on h6 has a move that ends it immediately.',
    solution: 'h6a6',
    movesToMate: 1,
    board: [
      '...r....',
      '........',
      '.......Q',
      '........',
      '........',
      '........',
      'k.K....N',
      '........',
    ],
  ),
  ChessPuzzle(
    title: 'Mate in 1 — Rook',
    hint: 'The rook on a1 has a move that ends it immediately.',
    solution: 'a1a8',
    movesToMate: 1,
    board: [
      '....k..r',
      '.R......',
      '........',
      '........',
      '........',
      '........',
      '...K....',
      'R.......',
    ],
  ),
  ChessPuzzle(
    title: 'Mate in 1 — Queen',
    hint: 'The queen on f3 has a move that ends it immediately.',
    solution: 'f3h5',
    movesToMate: 1,
    board: [
      '........',
      '......r.',
      '....K.k.',
      '........',
      '........',
      '.....QN.',
      '........',
      '........',
    ],
  ),
  ChessPuzzle(
    title: 'Mate in 1 — Rook',
    hint: 'The rook on c4 has a move that ends it immediately.',
    solution: 'c4a4',
    movesToMate: 1,
    board: [
      '.R......',
      '........',
      '........',
      '........',
      '..R..K..',
      '........',
      'k.......',
      '........',
    ],
  ),
  ChessPuzzle(
    title: 'Mate in 2 — Rook',
    hint: 'Start with the rook on b2. Every black reply runs into mate.',
    solution: 'b2b7',
    movesToMate: 2,
    board: [
      '........',
      '.p.....k',
      '..Q.....',
      '........',
      '........',
      '........',
      'KR......',
      '........',
    ],
  ),
  ChessPuzzle(
    title: 'Mate in 2 — Rook',
    hint: 'Start with the rook on e1. Every black reply runs into mate.',
    solution: 'e1c1',
    movesToMate: 2,
    board: [
      '........',
      '........',
      '........',
      '.Q......',
      '........',
      '..k.....',
      '....K...',
      '....R...',
    ],
  ),
  ChessPuzzle(
    title: 'Mate in 2 — Rook',
    hint: 'Start with the rook on b1. Every black reply runs into mate.',
    solution: 'b1b6',
    movesToMate: 2,
    board: [
      '.....Q..',
      '........',
      '......k.',
      '........',
      '........',
      '......K.',
      '........',
      '.R......',
    ],
  ),
  ChessPuzzle(
    title: 'Mate in 2 — King',
    hint: 'Start with the king on a4. Every black reply runs into mate.',
    solution: 'a4b3',
    movesToMate: 2,
    board: [
      '........',
      '........',
      '...Q....',
      '........',
      'K.......',
      '........',
      '........',
      '..k.....',
    ],
  ),
  ChessPuzzle(
    title: 'Mate in 2 — Rook',
    hint: 'Start with the rook on f1. Every black reply runs into mate.',
    solution: 'f1b1',
    movesToMate: 2,
    board: [
      '........',
      '........',
      '........',
      '........',
      '....K...',
      '..k.....',
      '.....R..',
      '.....R..',
    ],
  ),
  ChessPuzzle(
    title: 'Mate in 2 — Rook',
    hint: 'Start with the rook on b7. Every black reply runs into mate.',
    solution: 'b7b2',
    movesToMate: 2,
    board: [
      '........',
      '.R......',
      '........',
      '.....Q.K',
      '........',
      '........',
      '........',
      '...k....',
    ],
  ),
];
