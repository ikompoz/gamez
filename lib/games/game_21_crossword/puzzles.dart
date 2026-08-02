/// Puzzles for the Mini Crossword (game 21).
///
/// Every grid was produced by a constraint solver over a vetted everyday-word
/// pool and then machine-checked, because the shipped puzzle before it was
/// broken: its fourth row read `EBERB`, four of its five down answers were
/// nonsense (`INLBE`, `GLOEL`, `EEORA`, `RTMBY`), and no down clues existed
/// at all. A crossword whose down answers are not words cannot be solved.
///
/// Invariants enforced by the tests in `test/logic/game_21_logic_test.dart`:
/// - every open cell belongs to both an across and a down answer,
/// - every answer is at least three letters,
/// - every answer has a clue, and every clue an answer,
/// - the grid spells exactly the answers claimed.
library;

/// A numbered slot in the grid.
class Clue {
  /// The clue number as displayed in the grid.
  final int number;

  /// The answer, uppercase A–Z.
  final String answer;

  /// The clue text.
  final String text;

  const Clue({
    required this.number,
    required this.answer,
    required this.text,
  });

  int get length => answer.length;
}

/// One crossword.
class CrosswordPuzzle {
  final String name;

  /// Grid rows, `#` for a black square.
  final List<String> grid;

  final List<Clue> across;
  final List<Clue> down;

  const CrosswordPuzzle({
    required this.name,
    required this.grid,
    required this.across,
    required this.down,
  });

  int get size => grid.length;
}

/// The puzzle set, easiest first.
const List<CrosswordPuzzle> kCrosswordPuzzles = [
  CrosswordPuzzle(
    name: 'Manor House',
    grid: ['#VET#', 'MANOR', 'OUTDO', 'PLEAD', '#TRY#'],
    across: [
      Clue(number: 1, answer: 'VET', text: 'Animal doctor, for short'),
      Clue(number: 4, answer: 'MANOR', text: 'Grand country house'),
      Clue(number: 5, answer: 'OUTDO', text: 'Surpass; go one better than'),
      Clue(number: 6, answer: 'PLEAD', text: 'Beg earnestly'),
      Clue(number: 7, answer: 'TRY', text: 'Give it a go'),
    ],
    down: [
      Clue(number: 1, answer: 'VAULT', text: 'Bank strongroom'),
      Clue(number: 2, answer: 'ENTER', text: 'Go in'),
      Clue(number: 3, answer: 'TODAY', text: 'This very day'),
      Clue(number: 4, answer: 'MOP', text: 'Floor-cleaning tool'),
      Clue(number: 8, answer: 'ROD', text: 'Slim straight bar'),
    ],
  ),
  CrosswordPuzzle(
    name: 'Open Space',
    grid: ['##PAW', 'SPACE', 'HOURS', 'ONSET', 'EYE##'],
    across: [
      Clue(number: 1, answer: 'PAW', text: "Cat's foot"),
      Clue(number: 4, answer: 'SPACE', text: 'The final frontier'),
      Clue(number: 5, answer: 'HOURS', text: 'Sixty-minute stretches'),
      Clue(number: 6, answer: 'ONSET', text: 'The very beginning'),
      Clue(number: 7, answer: 'EYE', text: 'Organ of sight'),
    ],
    down: [
      Clue(number: 1, answer: 'PAUSE', text: 'Brief stop'),
      Clue(number: 2, answer: 'ACRE', text: 'Unit of land'),
      Clue(number: 3, answer: 'WEST', text: 'Where the sun sets'),
      Clue(number: 4, answer: 'SHOE', text: 'It goes on your foot'),
      Clue(number: 8, answer: 'PONY', text: 'Small horse'),
    ],
  ),
  CrosswordPuzzle(
    name: 'Still Life',
    grid: ['SPA##', 'EASEL', 'ALIVE', 'MEDIA', '##ELF'],
    across: [
      Clue(number: 1, answer: 'SPA', text: 'Place for a massage'),
      Clue(number: 4, answer: 'EASEL', text: "Painter's stand"),
      Clue(number: 5, answer: 'ALIVE', text: 'Not dead'),
      Clue(number: 6, answer: 'MEDIA', text: 'Press and broadcasters'),
      Clue(number: 7, answer: 'ELF', text: 'Small woodland sprite'),
    ],
    down: [
      Clue(number: 1, answer: 'SEAM', text: 'Line where two cloths join'),
      Clue(number: 2, answer: 'PALE', text: 'Light in colour'),
      Clue(number: 3, answer: 'ASIDE', text: 'Remark not meant to be heard'),
      Clue(number: 4, answer: 'EVIL', text: 'Wicked'),
      Clue(number: 8, answer: 'LEAF', text: 'It falls in autumn'),
    ],
  ),
  CrosswordPuzzle(
    name: 'Brand New',
    grid: ['#SNAP', '#LOGO', 'MOVED', 'OPEN#', 'BELT#'],
    across: [
      Clue(number: 1, answer: 'SNAP', text: 'Quick photograph'),
      Clue(number: 4, answer: 'LOGO', text: 'Company emblem'),
      Clue(number: 5, answer: 'MOVED', text: 'Relocated; also, deeply touched'),
      Clue(number: 6, answer: 'OPEN', text: 'Not shut'),
      Clue(number: 7, answer: 'BELT', text: 'It holds your trousers up'),
    ],
    down: [
      Clue(number: 1, answer: 'SLOPE', text: 'Hillside incline'),
      Clue(number: 2, answer: 'NOVEL', text: 'Book-length story'),
      Clue(number: 3, answer: 'AGENT', text: 'One who acts for another'),
      Clue(number: 5, answer: 'MOB', text: 'Unruly crowd'),
      Clue(number: 8, answer: 'POD', text: 'Pea container'),
    ],
  ),
  CrosswordPuzzle(
    name: 'Long Odds',
    grid: ['#ODDS', 'OPERA', 'DEMON', 'DROVE', 'SANE#'],
    across: [
      Clue(number: 1, answer: 'ODDS', text: "A bookmaker's numbers"),
      Clue(number: 4, answer: 'OPERA', text: 'Sung drama'),
      Clue(number: 5, answer: 'DEMON', text: 'Evil spirit'),
      Clue(number: 6, answer: 'DROVE', text: 'Took the wheel'),
      Clue(number: 7, answer: 'SANE', text: 'Of sound mind'),
    ],
    down: [
      Clue(number: 1, answer: 'ODDS', text: 'Chances of winning'),
      Clue(number: 2, answer: 'OPERA', text: 'It often ends in tragedy'),
      Clue(number: 3, answer: 'DEMON', text: 'Fiend'),
      Clue(number: 4, answer: 'DROVE', text: 'Herded, as cattle'),
      Clue(number: 8, answer: 'SANE', text: 'Rational'),
    ],
  ),
  CrosswordPuzzle(
    name: 'Back Alley',
    grid: ['WASP#', 'ALLEY', 'SLIDE', 'PEDAL', '#YELL'],
    across: [
      Clue(number: 1, answer: 'WASP', text: 'Stinging insect'),
      Clue(number: 4, answer: 'ALLEY', text: 'Narrow lane between buildings'),
      Clue(number: 5, answer: 'SLIDE', text: 'Playground chute'),
      Clue(number: 6, answer: 'PEDAL', text: 'You push it to cycle'),
      Clue(number: 7, answer: 'YELL', text: 'Shout loudly'),
    ],
    down: [
      Clue(number: 1, answer: 'WASP', text: 'It builds a paper nest'),
      Clue(number: 2, answer: 'ALLEY', text: 'Bowling lane'),
      Clue(number: 3, answer: 'SLIDE', text: 'Go down smoothly'),
      Clue(number: 4, answer: 'PEDAL', text: 'Piano foot lever'),
      Clue(number: 8, answer: 'YELL', text: 'Call out'),
    ],
  ),
];
