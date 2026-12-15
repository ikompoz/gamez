/// Pure Wordle logic — no Flutter dependencies, deterministic when given a
/// seeded [Random].
library;

import 'dart:math';

import 'languages.dart';
import 'word_list.dart';

export 'languages.dart';

/// How a letter scored in a guess.
enum LetterScore {
  /// Not in the word at all.
  absent,

  /// In the word, but not here.
  present,

  /// Exactly right.
  correct,
}

/// Why a guess was rejected.
enum GuessRejection {
  tooShort,
  notAWord,
  gameOver,

  /// Hard mode: the guess does not use a hint already revealed.
  ignoresHint,
}

/// The outcome of submitting a guess.
sealed class GuessOutcome {
  const GuessOutcome();
}

/// The guess was accepted and scored.
class GuessAccepted extends GuessOutcome {
  final List<LetterScore> scores;
  final bool won;
  final bool lost;

  const GuessAccepted({
    required this.scores,
    required this.won,
    required this.lost,
  });
}

/// The guess was not accepted.
class GuessRejected extends GuessOutcome {
  final GuessRejection reason;

  const GuessRejected(this.reason);
}

/// A game of Wordle.
class WordleGame {
  static const int wordLength = 5;
  static const int maxAttempts = 6;

  final Random _random;

  /// Words that may be chosen as answers.
  List<String> answers;

  /// Words accepted as guesses. A superset of [answers]; null takes any
  /// five letters, for a language without a full dictionary here.
  Set<String>? allowedGuesses;

  /// The language the words are in.
  String _language = 'en';

  /// Letters that can be typed, in capitals.
  String alphabet = kEnglishAlphabet;

  /// The on-screen keyboard, row by row.
  List<String> keyRows = kEnglishKeyRows;

  late String _target;
  final List<String> _guesses = [];

  String _draft = '';
  bool _won = false;
  int _streak = 0;

  /// Hard mode: every revealed hint must be used — a green letter stays
  /// where it is, and a yellow letter appears somewhere in the guess.
  bool hardMode = false;

  WordleGame({
    Random? random,
    List<String>? answers,
    Set<String>? allowedGuesses,
  }) : _random = random ?? Random(),
       answers = answers ?? kWordleAnswers,
       allowedGuesses = allowedGuesses ?? kWordleAllowedGuesses {
    newGame();
  }

  /// Starts a game with a known answer, for tests.
  WordleGame.withTarget(
    String target, {
    Random? random,
    List<String>? answers,
    Set<String>? allowedGuesses,
  }) : _random = random ?? Random(),
       answers = answers ?? kWordleAnswers,
       allowedGuesses = allowedGuesses ?? kWordleAllowedGuesses {
    _target = target.toUpperCase();
  }

  /// The language the words are in.
  String get language => _language;

  /// Switches to [code]'s words: its own answers, letters and keyboard, or
  /// English. A game not yet begun is dealt again; one under way keeps its
  /// answer until the next.
  void setLanguage(String code) {
    if (code == _language) return;
    _language = code;
    final native = kWordleLanguages[code];
    answers = native?.answers ?? kWordleAnswers;
    allowedGuesses = native == null ? kWordleAllowedGuesses : null;
    alphabet = native?.alphabet ?? kEnglishAlphabet;
    keyRows = native?.keyRows ?? kEnglishKeyRows;
    if (_guesses.isEmpty && _draft.isEmpty && !isOver) newGame();
  }

  /// The answer. Only reveal this once the round is over.
  String get target => _target;

  /// Guesses submitted so far, in order.
  List<String> get guesses => List.unmodifiable(_guesses);

  /// The guess being typed.
  String get draft => _draft;

  int get attemptsUsed => _guesses.length;
  int get attemptsLeft => maxAttempts - _guesses.length;

  bool get isWon => _won;
  bool get isLost => !_won && _guesses.length >= maxAttempts;
  bool get isOver => _won || isLost;

  /// Consecutive wins. Reset by a loss, preserved by a new game after a win.
  int get streak => _streak;

  /// The first revealed hint [guess] ignores, or null when it uses them
  /// all. Hard mode refuses such a guess.
  HardModeHint? hintIgnoredBy(String guess) {
    final g = guess.toUpperCase();
    for (final previous in _guesses) {
      final scores = score(previous, _target);
      for (var i = 0; i < wordLength; i++) {
        if (scores[i] == LetterScore.correct && g[i] != previous[i]) {
          return MustPlace(i, previous[i]);
        }
      }
      // Each letter shown yellow or green must appear at least as often.
      final needed = <String, int>{};
      for (var i = 0; i < wordLength; i++) {
        if (scores[i] != LetterScore.absent) {
          needed[previous[i]] = (needed[previous[i]] ?? 0) + 1;
        }
      }
      for (final e in needed.entries) {
        final have = g.split('').where((c) => c == e.key).length;
        if (have < e.value) return MustContain(e.key);
      }
    }
    return null;
  }

  /// Picks a new answer and clears the board.
  void newGame() {
    _target = answers[_random.nextInt(answers.length)].toUpperCase();
    _guesses.clear();
    _draft = '';
    _won = false;
  }

  /// Appends a letter to the draft, if there is room.
  bool typeLetter(String letter) {
    if (isOver || _draft.length >= wordLength) return false;
    if (letter.length != 1) return false;

    final upper = letter.toUpperCase();
    // Ignore anything that is not a letter, so stray key events do nothing.
    if (upper.length != 1 || !alphabet.contains(upper)) return false;

    _draft += upper;
    return true;
  }

  /// Removes the last letter of the draft.
  bool deleteLetter() {
    if (isOver || _draft.isEmpty) return false;
    _draft = _draft.substring(0, _draft.length - 1);
    return true;
  }

  /// Submits the draft.
  GuessOutcome submit() {
    if (isOver) return const GuessRejected(GuessRejection.gameOver);
    if (_draft.length < wordLength) {
      return const GuessRejected(GuessRejection.tooShort);
    }
    final allowed = allowedGuesses;
    if (allowed != null && !allowed.contains(_draft.toLowerCase())) {
      return const GuessRejected(GuessRejection.notAWord);
    }
    if (hardMode && hintIgnoredBy(_draft) != null) {
      return const GuessRejected(GuessRejection.ignoresHint);
    }

    final guess = _draft;
    _guesses.add(guess);
    _draft = '';

    final scores = score(guess, _target);

    if (guess == _target) {
      _won = true;
      _streak++;
    } else if (_guesses.length >= maxAttempts) {
      _streak = 0;
    }

    return GuessAccepted(scores: scores, won: _won, lost: isLost);
  }

  /// Scores [guess] against [target].
  ///
  /// Duplicate letters are the subtle part: a letter is only marked present
  /// if the target still has an unmatched copy of it, so guessing "SPEED"
  /// against "ERASE" marks just one E as present.
  static List<LetterScore> score(String guess, String target) {
    final result = List.filled(guess.length, LetterScore.absent);
    final consumed = List.filled(target.length, false);

    // Exact positions first, so they claim their letters before the
    // present-elsewhere pass runs.
    for (var i = 0; i < guess.length && i < target.length; i++) {
      if (guess[i] == target[i]) {
        result[i] = LetterScore.correct;
        consumed[i] = true;
      }
    }

    for (var i = 0; i < guess.length; i++) {
      if (result[i] == LetterScore.correct) continue;
      for (var j = 0; j < target.length; j++) {
        if (consumed[j] || guess[i] != target[j]) continue;
        result[i] = LetterScore.present;
        consumed[j] = true;
        break;
      }
    }

    return result;
  }

  /// Best score seen for each letter across all guesses, for the keyboard.
  Map<String, LetterScore> get letterStates {
    final states = <String, LetterScore>{};

    for (final guess in _guesses) {
      final scores = score(guess, _target);
      for (var i = 0; i < guess.length; i++) {
        final letter = guess[i];
        final current = states[letter];
        // A letter never downgrades: once green on the keyboard, it stays.
        if (current == null || scores[i].index > current.index) {
          states[letter] = scores[i];
        }
      }
    }
    return states;
  }

  /// Scores for a submitted guess by row index.
  List<LetterScore> scoresFor(int row) => score(_guesses[row], _target);

  /// Ends the streak. Used when the player gives up.
  void resetStreak() => _streak = 0;
}

/// A hint shown earlier that hard mode requires a guess to use.
sealed class HardModeHint {
  const HardModeHint();
}

/// A green letter: [letter] must stay at [index] (0-based).
final class MustPlace extends HardModeHint {
  final int index;
  final String letter;

  const MustPlace(this.index, this.letter);

  @override
  bool operator ==(Object other) =>
      other is MustPlace && other.index == index && other.letter == letter;

  @override
  int get hashCode => Object.hash(index, letter);
}

/// A yellow or green letter: the guess must contain [letter].
final class MustContain extends HardModeHint {
  final String letter;

  const MustContain(this.letter);

  @override
  bool operator ==(Object other) =>
      other is MustContain && other.letter == letter;

  @override
  int get hashCode => letter.hashCode;
}
