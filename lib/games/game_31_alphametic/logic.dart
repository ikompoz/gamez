/// Pure Alphametics logic — no Flutter dependencies.
library;

import 'dart:math';

import 'puzzles.dart';

export 'puzzles.dart';

/// An alphametic in progress.
///
/// The player assigns a digit to each letter. Every letter takes a distinct
/// digit, no word may start with zero, and the sum must come out.
class AlphameticGame {
  final Alphametic puzzle;

  /// Digit chosen for each letter, where one has been chosen.
  final Map<String, int> _assignment = {};

  /// The answer, worked out once on first use.
  ///
  /// Solving is an exhaustive search — up to 1.2s for the nine-letter
  /// puzzle — so a hint must not re-run it on every press.
  Map<String, int>? _cachedSolution;
  bool _solved = false;

  AlphameticGame({Alphametic? puzzle})
      : puzzle = puzzle ?? kAlphametics.first;

  /// Builds a game on a given puzzle index, wrapping out-of-range values.
  factory AlphameticGame.atIndex(int index) => AlphameticGame(
        puzzle: kAlphametics[index % kAlphametics.length],
      );

  List<String> get letters => puzzle.letters;

  /// The digit assigned to [letter], or null.
  int? digitFor(String letter) => _assignment[letter];

  /// The letter currently using [digit], or null.
  String? letterUsing(int digit) {
    for (final entry in _assignment.entries) {
      if (entry.value == digit) return entry.key;
    }
    return null;
  }

  int get assignedCount => _assignment.length;

  int get letterCount => letters.length;

  bool get isComplete => _assignment.length == letters.length;

  /// Assigns [digit] to [letter]; pass null to clear it.
  ///
  /// A digit already used elsewhere is taken from that letter, which is
  /// what a player means by dropping it somewhere new.
  bool assign(String letter, int? digit) {
    if (!letters.contains(letter)) return false;
    if (digit != null && (digit < 0 || digit > 9)) return false;

    if (digit == null) {
      _assignment.remove(letter);
      return true;
    }

    final holder = letterUsing(digit);
    if (holder != null && holder != letter) {
      _assignment.remove(holder);
    }
    _assignment[letter] = digit;
    return true;
  }

  void clear() => _assignment.clear();

  /// Fills in the answer.
  void revealSolution() {
    final answer = solve();
    if (answer == null) return;

    _assignment
      ..clear()
      ..addAll(answer);
  }

  /// A letter the player has not assigned correctly, or null when none
  /// remain.
  String? hint() {
    final answer = solve();
    if (answer == null) return null;

    for (final letter in letters) {
      if (_assignment[letter] != answer[letter]) return letter;
    }
    return null;
  }

  /// Applies one hint.
  bool applyHint() {
    final answer = solve();
    if (answer == null) return false;

    for (final letter in letters) {
      if (_assignment[letter] != answer[letter]) {
        return assign(letter, answer[letter]);
      }
    }
    return false;
  }

  /// The numeric value of [word] under the current assignment, or null when
  /// some letter is still unassigned.
  int? valueOf(String word) {
    var value = 0;
    for (final letter in word.split('')) {
      final digit = _assignment[letter];
      if (digit == null) return null;
      value = value * 10 + digit;
    }
    return value;
  }

  /// True when [letter] begins a word and has been given zero.
  bool isLeadingZero(String letter) =>
      _assignment[letter] == 0 && puzzle.leadingLetters.contains(letter);

  /// True when the assignment is complete, legal and adds up.
  bool get isSolved {
    if (!isComplete) return false;

    for (final letter in puzzle.leadingLetters) {
      if (_assignment[letter] == 0) return false;
    }

    // Two letters sharing a digit cannot happen through [assign], but a
    // board built another way could still be checked.
    if (_assignment.values.toSet().length != _assignment.length) return false;

    var total = 0;
    for (final word in puzzle.addends) {
      final value = valueOf(word);
      if (value == null) return false;
      total += value;
    }
    return total == valueOf(puzzle.sum);
  }

  /// The sum of the addends under the current assignment, or null when
  /// incomplete.
  int? get addendTotal {
    var total = 0;
    for (final word in puzzle.addends) {
      final value = valueOf(word);
      if (value == null) return null;
      total += value;
    }
    return total;
  }

  /// Solves the puzzle, or returns null when it has no answer.
  ///
  /// The result is cached: the search is exhaustive and costs up to 1.2s on
  /// the nine-letter puzzle, and a hint would otherwise re-run it on every
  /// press. The puzzle never changes for a given game, so one run is
  /// enough.
  ///
  /// Exposed so the tests can prove every shipped puzzle has exactly one
  /// answer.
  Map<String, int>? solve() {
    if (_solved) return _cachedSolution;

    final answers = _search(limit: 1);
    _cachedSolution = answers.isEmpty ? null : answers.first;
    _solved = true;
    return _cachedSolution;
  }

  /// Counts answers, stopping at [limit].
  int countSolutions({int limit = 2}) => _search(limit: limit).length;

  /// Assigns digits to letters by exhaustive search with early pruning.
  List<Map<String, int>> _search({required int limit}) {
    final letters = this.letters;
    if (letters.length > 10) return const [];

    final found = <Map<String, int>>[];
    final assignment = <String, int>{};
    final used = List<bool>.filled(10, false);

    // Column-by-column pruning would be faster, but these puzzles have at
    // most ten letters and the search is only run on demand.
    void place(int index) {
      if (found.length >= limit) return;

      if (index == letters.length) {
        var total = 0;
        for (final word in puzzle.addends) {
          total += _valueUnder(word, assignment);
        }
        if (total == _valueUnder(puzzle.sum, assignment)) {
          found.add(Map<String, int>.from(assignment));
        }
        return;
      }

      final letter = letters[index];
      final leading = puzzle.leadingLetters.contains(letter);

      for (var digit = leading ? 1 : 0; digit <= 9; digit++) {
        if (used[digit]) continue;

        used[digit] = true;
        assignment[letter] = digit;
        place(index + 1);
        assignment.remove(letter);
        used[digit] = false;

        if (found.length >= limit) return;
      }
    }

    place(0);
    return found;
  }

  static int _valueUnder(String word, Map<String, int> assignment) {
    var value = 0;
    for (final letter in word.split('')) {
      value = value * 10 + assignment[letter]!;
    }
    return value;
  }

  /// The largest number of letters any shipped puzzle uses.
  ///
  /// Ten is the hard ceiling — there are only ten digits — so a puzzle above
  /// it could never be solved.
  static int get maxLetters =>
      kAlphametics.map((p) => p.letters.length).reduce(max);
}
