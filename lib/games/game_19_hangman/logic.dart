/// Pure Hangman logic — no Flutter dependencies, deterministic when given a
/// seeded [Random].
library;

import 'dart:math';

import 'word_list.dart';

/// Letters the player can guess.
const String kAlphabet = 'abcdefghijklmnopqrstuvwxyz';

/// Wrong guesses allowed before the drawing is complete.
const int kMaxWrong = 6;

/// What a guess did.
enum GuessResult {
  /// Not a letter, already tried, or the round is over.
  ignored,

  /// The letter is in the word.
  hit,

  /// The letter is not in the word.
  miss,

  /// A hit that revealed the last outstanding letter.
  won,

  /// A miss that used up the last life.
  lost,
}

/// A round of Hangman.
/// How long the hidden word is. Long words are easier: more letters
/// to find means more of them land.
enum HangmanLevel {
  easy('Easy', minLength: 8, maxLength: 99),
  medium('Medium', minLength: 7, maxLength: 7),
  hard('Hard', minLength: 1, maxLength: 6);

  final String label;
  final int minLength;
  final int maxLength;

  const HangmanLevel(
    this.label, {
    required this.minLength,
    required this.maxLength,
  });

  bool fits(String word) =>
      word.length >= minLength && word.length <= maxLength;
}

class HangmanGame {
  final Random _random;

  late String _word;
  late String _category;

  final Set<String> _guessed = {};
  int _wrongCount = 0;
  int _streak = 0;
  bool _isOver = false;
  bool _hasWon = false;

  /// Which words are dealt; null deals from every word.
  HangmanLevel? level;

  HangmanGame({Random? random, this.level}) : _random = random ?? Random() {
    _deal();
  }

  /// Builds a round on a known word, for tests.
  HangmanGame.withWord(String word, {String category = 'Test', Random? random})
    : _random = random ?? Random() {
    _word = word.toLowerCase();
    _category = category;
  }

  /// The word being guessed.
  String get word => _word;

  /// The themed hint shown to the player.
  String get category => _category;

  /// Letters tried so far, in no particular order.
  Set<String> get guessedLetters => Set.unmodifiable(_guessed);

  int get wrongCount => _wrongCount;

  /// Wrong guesses still available.
  int get livesLeft => kMaxWrong - _wrongCount;

  /// Consecutive wins. Reset by a loss.
  int get streak => _streak;

  bool get isOver => _isOver;

  bool get hasWon => _hasWon;

  /// The distinct letters making up the word.
  Set<String> get _wordLetters => _word.split('').toSet();

  /// True when every letter of the word has been guessed.
  bool get isSolved => _wordLetters.every(_guessed.contains);

  /// Letters guessed that are not in the word, sorted for a stable display.
  List<String> get wrongLetters {
    final wrong = _guessed.where((l) => !_word.contains(l)).toList()..sort();
    return wrong;
  }

  /// The word as shown: guessed letters revealed, the rest hidden.
  ///
  /// Once the round is lost the whole word is revealed, so the player learns
  /// the answer rather than being left wondering.
  List<String?> get display => [
    for (final letter in _word.split(''))
      if (_guessed.contains(letter) || (_isOver && !_hasWon)) letter else null,
  ];

  /// True when [letter] has already been tried.
  bool wasGuessed(String letter) => _guessed.contains(letter.toLowerCase());

  /// Guesses [letter].
  GuessResult guess(String letter) {
    if (_isOver) return GuessResult.ignored;

    final normalised = letter.toLowerCase();
    // Anything outside a–z could never complete a word, so it is not a
    // guess at all rather than a wasted life.
    if (normalised.length != 1 || !kAlphabet.contains(normalised)) {
      return GuessResult.ignored;
    }
    if (_guessed.contains(normalised)) return GuessResult.ignored;

    _guessed.add(normalised);

    if (!_word.contains(normalised)) {
      _wrongCount++;
      if (_wrongCount >= kMaxWrong) {
        _isOver = true;
        _hasWon = false;
        _streak = 0;
        return GuessResult.lost;
      }
      return GuessResult.miss;
    }

    if (isSolved) {
      _isOver = true;
      _hasWon = true;
      _streak++;
      return GuessResult.won;
    }
    return GuessResult.hit;
  }

  /// Deals a new word, keeping the streak.
  void newRound() {
    _deal();
    _guessed.clear();
    _wrongCount = 0;
    _isOver = false;
    _hasWon = false;
  }

  /// Deals a new word and clears the streak.
  void newGame() {
    newRound();
    _streak = 0;
  }

  void _deal() {
    final lvl = level;
    if (lvl == null) {
      final category =
          kHangmanCategories[_random.nextInt(kHangmanCategories.length)];
      _category = category.name;
      _word = category.words[_random.nextInt(category.words.length)];
      return;
    }
    final pool = [
      for (final c in kHangmanCategories)
        for (final w in c.words)
          if (lvl.fits(w)) (c.name, w),
    ];
    final (name, word) = pool[_random.nextInt(pool.length)];
    _category = name;
    _word = word;
  }
}
