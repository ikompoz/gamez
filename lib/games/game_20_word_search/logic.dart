/// Pure Word Search logic — no Flutter dependencies, deterministic when
/// given a seeded [Random].
library;

import 'dart:math';

import '../../core/words/native_words.dart';
import 'word_list.dart';

/// A cell on the grid.
typedef Cell = (int row, int col);

/// The eight directions a word may run in.
///
/// The spec calls for words in any direction, including backwards and on
/// both diagonals.
const List<(int, int)> kDirections = [
  (0, 1), // east
  (0, -1), // west
  (1, 0), // south
  (-1, 0), // north
  (1, 1), // south-east
  (1, -1), // south-west
  (-1, 1), // north-east
  (-1, -1), // north-west
];

const String _english = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';

/// The words a puzzle in [languageCode] hides, in capitals: its own where
/// it has them, else English.
List<String> wordSearchWords(String languageCode) {
  final native = languageWords(languageCode);
  if (native == null) return kWordSearchWords;
  return [for (final w in native.all) w.toUpperCase()];
}

/// The letters that fill the rest of the grid in [languageCode].
String wordSearchAlphabet(String languageCode) =>
    languageWords(languageCode)?.alphabet.toUpperCase() ?? _english;

/// How big the grid is, how many words hide in it, and which ways they
/// may run.
enum WordSearchLevel {
  /// Forwards only: left to right and top to bottom.
  easy(size: 10, words: 8, directions: [(0, 1), (1, 0)]),

  /// The brief's puzzle: 12×12, ten words, any of eight directions.
  normal(size: 12, words: 10, directions: kDirections),

  /// A bigger grid and more words, any direction.
  hard(size: 14, words: 14, directions: kDirections);

  final int size;
  final int words;
  final List<(int, int)> directions;

  const WordSearchLevel({
    required this.size,
    required this.words,
    required this.directions,
  });
}

/// A word hidden in the grid, and where it sits.
class PlacedWord {
  final String word;
  final List<Cell> cells;

  bool found;

  PlacedWord({
    required this.word,
    required List<Cell> cells,
    this.found = false,
  }) : cells = List.unmodifiable(cells);

  Cell get start => cells.first;

  Cell get end => cells.last;
}

/// A Word Search puzzle.
class WordSearchGame {
  /// Grid edge length. The spec calls for 12×12.
  static const int defaultSize = 12;

  /// How many words to hide. The spec calls for a list of 10.
  static const int defaultWordCount = 10;

  final int size;

  /// The ways a word may run.
  final List<(int, int)> directions;
  final Random _random;

  /// The words that may be hidden, and the letters that fill the rest.
  final List<String> _pool;
  final String _alphabet;

  late List<List<String>> _grid;
  late List<PlacedWord> _words;

  WordSearchGame({
    this.size = defaultSize,
    int wordCount = defaultWordCount,
    this.directions = kDirections,
    Random? random,
    String language = 'en',
  }) : _random = random ?? Random(),
       _pool = wordSearchWords(language),
       _alphabet = wordSearchAlphabet(language) {
    _generate(wordCount);
  }

  /// A puzzle laid out for [level].
  factory WordSearchGame.forLevel(
    WordSearchLevel level, {
    Random? random,
    String language = 'en',
  }) => WordSearchGame(
    size: level.size,
    wordCount: level.words,
    directions: level.directions,
    random: random,
    language: language,
  );

  /// Builds a puzzle from an explicit grid and placements, for tests.
  WordSearchGame.fromGrid({
    required List<List<String>> grid,
    required List<PlacedWord> words,
    Random? random,
  }) : size = grid.length,
       directions = kDirections,
       _pool = kWordSearchWords,
       _alphabet = _english,
       _random = random ?? Random() {
    _grid = [for (final row in grid) List<String>.from(row)];
    _words = words;
  }

  /// The letter grid.
  List<List<String>> get grid =>
      List.unmodifiable(_grid.map(List<String>.unmodifiable));

  /// The words to find.
  List<PlacedWord> get words => List.unmodifiable(_words);

  int get foundCount => _words.where((w) => w.found).length;

  bool get isSolved => _words.isNotEmpty && _words.every((w) => w.found);

  /// Every cell belonging to a word that has been found.
  Set<Cell> get foundCells => {
    for (final word in _words)
      if (word.found) ...word.cells,
  };

  String letterAt(Cell cell) => _grid[cell.$1][cell.$2];

  bool inBounds(Cell cell) {
    final (row, col) = cell;
    return row >= 0 && row < size && col >= 0 && col < size;
  }

  /// The straight line of cells from [from] to [to], or null when the two
  /// do not line up on a row, column, or diagonal.
  ///
  /// This is what makes a drag legal: players sweep a finger, and only a
  /// straight sweep can spell a word.
  List<Cell>? lineBetween(Cell from, Cell to) {
    if (!inBounds(from) || !inBounds(to)) return null;

    final dr = to.$1 - from.$1;
    final dc = to.$2 - from.$2;

    if (dr == 0 && dc == 0) return [from];

    final steps = max(dr.abs(), dc.abs());
    // Must be horizontal, vertical, or exactly diagonal.
    if (dr != 0 && dc != 0 && dr.abs() != dc.abs()) return null;

    final stepR = dr == 0 ? 0 : dr ~/ dr.abs();
    final stepC = dc == 0 ? 0 : dc ~/ dc.abs();

    return [
      for (var i = 0; i <= steps; i++)
        (from.$1 + stepR * i, from.$2 + stepC * i),
    ];
  }

  /// The letters along [from] to [to], or null when they do not line up.
  String? wordAlong(Cell from, Cell to) {
    final line = lineBetween(from, to);
    if (line == null) return null;

    return line.map(letterAt).join();
  }

  /// Attempts to claim the word swept from [from] to [to].
  ///
  /// Matches in either direction, so it does not matter which end the
  /// player started from. Returns the word found, or null.
  PlacedWord? select(Cell from, Cell to) {
    final line = lineBetween(from, to);
    if (line == null) return null;

    for (final placed in _words) {
      if (placed.found) continue;

      final forward = _sameCells(line, placed.cells);
      final backward = _sameCells(line, placed.cells.reversed.toList());
      if (forward || backward) {
        placed.found = true;
        return placed;
      }
    }
    return null;
  }

  bool _sameCells(List<Cell> a, List<Cell> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  /// Generates a fresh puzzle.
  void newGame({int wordCount = defaultWordCount}) => _generate(wordCount);

  void _generate(int wordCount) {
    // Retry the whole board rather than leaving a word unplaced: a word in
    // the list that is not in the grid is unfindable, and the player has no
    // way to know it is the puzzle's fault rather than their own.
    for (var attempt = 0; attempt < 40; attempt++) {
      if (_tryGenerate(wordCount)) return;
    }

    // Fall back to however many did fit, so the game is still playable.
    _tryGenerate(wordCount, acceptPartial: true);
  }

  bool _tryGenerate(int wordCount, {bool acceptPartial = false}) {
    _grid = List.generate(size, (_) => List.filled(size, ''));
    _words = [];

    final candidates = [
      for (final word in _pool)
        if (word.length <= size) word,
    ]..shuffle(_random);

    for (final word in candidates) {
      if (_words.length >= wordCount) break;
      // Overlapping the same word twice would make one of them unclaimable.
      if (_words.any((w) => w.word == word)) continue;

      final placement = _findPlacement(word);
      if (placement == null) continue;

      for (var i = 0; i < word.length; i++) {
        final (r, c) = placement[i];
        _grid[r][c] = word[i];
      }
      _words.add(PlacedWord(word: word, cells: placement));
    }

    if (_words.length < wordCount && !acceptPartial) return false;

    _fillBlanks();
    return true;
  }

  /// Finds a legal placement for [word], or null.
  List<Cell>? _findPlacement(String word) {
    final ways = List<(int, int)>.from(directions)..shuffle(_random);

    for (final (dr, dc) in ways) {
      final origins = [
        for (var r = 0; r < size; r++)
          for (var c = 0; c < size; c++) (r, c),
      ]..shuffle(_random);

      for (final origin in origins) {
        final cells = <Cell>[
          for (var i = 0; i < word.length; i++)
            (origin.$1 + dr * i, origin.$2 + dc * i),
        ];

        if (!cells.every(inBounds)) continue;

        // A cell may be shared only when the letters agree.
        final fits = () {
          for (var i = 0; i < word.length; i++) {
            final existing = _grid[cells[i].$1][cells[i].$2];
            if (existing.isNotEmpty && existing != word[i]) return false;
          }
          return true;
        }();

        if (fits) return cells;
      }
    }
    return null;
  }

  /// Fills the unused cells with random letters.
  void _fillBlanks() {
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (_grid[r][c].isEmpty) {
          _grid[r][c] = _alphabet[_random.nextInt(_alphabet.length)];
        }
      }
    }
  }
}
