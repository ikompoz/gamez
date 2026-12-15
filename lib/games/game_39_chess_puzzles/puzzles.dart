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
///
/// The screen titles a puzzle and hints at it from [keyPiece] and
/// [keySquare], in the player's language.
class ChessPuzzle {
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
    required this.solution,
    required this.movesToMate,
    required this.board,
  });

  /// The square the key move starts from, e.g. `c4`.
  String get keySquare => solution.substring(0, 2);

  /// The piece that makes the key move, as a lowercase letter: `k`, `q`,
  /// `r`, `b`, `n` or `p`.
  String get keyPiece {
    final col = keySquare.codeUnitAt(0) - 'a'.codeUnitAt(0);
    final row = 8 - int.parse(keySquare[1]);
    return board[row][col].toLowerCase();
  }

  /// Tells puzzles apart in test output.
  String get id => 'mate in $movesToMate, $solution'; // l10n-ignore
}

/// Twenty verified puzzles: fourteen mate-in-1 and six mate-in-2.
const List<ChessPuzzle> kChessPuzzles = [
  ChessPuzzle(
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
