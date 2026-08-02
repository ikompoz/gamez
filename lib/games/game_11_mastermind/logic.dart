/// Pure Mastermind logic — no Flutter dependencies, deterministic when given
/// a seeded [Random].
library;

import 'dart:math';

/// Difficulty, expressed as the palette size and whether colours may repeat.
enum MastermindLevel {
  easy(label: 'Easy', colors: 4, allowRepeats: false),
  medium(label: 'Medium', colors: 6, allowRepeats: true),
  hard(label: 'Hard', colors: 8, allowRepeats: true);

  final String label;

  /// Number of distinct pegs available.
  final int colors;

  /// Whether the secret may contain the same colour twice.
  final bool allowRepeats;

  const MastermindLevel({
    required this.label,
    required this.colors,
    required this.allowRepeats,
  });
}

/// Result of comparing a guess against the secret.
class PegFeedback {
  /// Right colour in the right place.
  final int exact;

  /// Right colour in the wrong place.
  final int partial;

  const PegFeedback({required this.exact, required this.partial});

  /// True when every peg is exactly right.
  bool isWinFor(int codeLength) => exact == codeLength;

  @override
  bool operator ==(Object other) =>
      other is PegFeedback && other.exact == exact && other.partial == partial;

  @override
  int get hashCode => Object.hash(exact, partial);

  @override
  String toString() => 'PegFeedback(exact: $exact, partial: $partial)';
}

/// A game of Mastermind.
class MastermindGame {
  static const int codeLength = 4;
  static const int maxAttempts = 10;

  /// Sentinel for a slot the player has not filled yet.
  static const int emptySlot = -1;

  final Random _random;

  MastermindLevel level;

  late List<int> _secret;
  final List<List<int>> _guesses = [];
  final List<PegFeedback> _feedback = [];

  late List<int> _draft;
  bool _won = false;

  MastermindGame({
    this.level = MastermindLevel.medium,
    Random? random,
  }) : _random = random ?? Random() {
    newGame();
  }

  /// Starts a game with a known secret, for tests.
  MastermindGame.withSecret(
    List<int> secret, {
    this.level = MastermindLevel.medium,
    Random? random,
  }) : _random = random ?? Random() {
    _secret = List<int>.from(secret);
    _draft = List.filled(codeLength, emptySlot);
  }

  /// The hidden code. Only reveal once the round is over.
  List<int> get secret => List.unmodifiable(_secret);

  /// Submitted guesses, oldest first.
  List<List<int>> get guesses => List.unmodifiable(
        _guesses.map(List<int>.unmodifiable),
      );

  /// PegFeedback for each submitted guess.
  List<PegFeedback> get feedback => List.unmodifiable(_feedback);

  /// The guess being assembled.
  List<int> get draft => List.unmodifiable(_draft);

  int get attemptsUsed => _guesses.length;
  int get attemptsLeft => maxAttempts - _guesses.length;

  bool get isWon => _won;
  bool get isLost => !_won && _guesses.length >= maxAttempts;
  bool get isOver => _won || isLost;

  /// True when every slot of the draft is filled.
  bool get isDraftComplete => !_draft.contains(emptySlot);

  /// Deals a new secret and clears the board.
  void newGame() {
    _secret = _generateSecret();
    _guesses.clear();
    _feedback.clear();
    _draft = List.filled(codeLength, emptySlot);
    _won = false;
  }

  /// Switches difficulty and starts a new game.
  void setLevel(MastermindLevel value) {
    level = value;
    newGame();
  }

  List<int> _generateSecret() {
    if (level.allowRepeats) {
      return List.generate(codeLength, (_) => _random.nextInt(level.colors));
    }
    // Without repeats, draw from a shuffled palette so no colour appears
    // twice. Requires at least as many colours as slots.
    final palette = List.generate(level.colors, (i) => i)..shuffle(_random);
    return palette.take(codeLength).toList();
  }

  /// Places [color] in [slot] of the draft.
  bool setSlot(int slot, int color) {
    if (isOver) return false;
    if (slot < 0 || slot >= codeLength) return false;
    if (color < 0 || color >= level.colors) return false;

    _draft[slot] = color;
    return true;
  }

  /// Clears a slot back to empty.
  bool clearSlot(int slot) {
    if (isOver || slot < 0 || slot >= codeLength) return false;
    _draft[slot] = emptySlot;
    return true;
  }

  /// Clears the whole draft.
  void clearDraft() {
    if (isOver) return;
    _draft = List.filled(codeLength, emptySlot);
  }

  /// Submits the draft. Returns null when it is incomplete or the game is
  /// over.
  PegFeedback? submit() {
    if (isOver || !isDraftComplete) return null;

    final guess = List<int>.from(_draft);
    final result = evaluate(guess, _secret);

    _guesses.add(guess);
    _feedback.add(result);
    _draft = List.filled(codeLength, emptySlot);

    if (result.isWinFor(codeLength)) _won = true;
    return result;
  }

  /// Compares [guess] against [secret].
  ///
  /// Duplicate colours are the subtle part: a peg only counts as partial if
  /// the secret still has an unmatched copy of that colour, so a guess of
  /// four reds against a secret with one red scores exactly one peg.
  static PegFeedback evaluate(List<int> guess, List<int> secret) {
    var exact = 0;
    var partial = 0;

    final secretRemaining = <int>[];
    final guessRemaining = <int>[];

    // Exact positions claim their pegs first.
    for (var i = 0; i < guess.length; i++) {
      if (guess[i] == secret[i]) {
        exact++;
      } else {
        secretRemaining.add(secret[i]);
        guessRemaining.add(guess[i]);
      }
    }

    for (final color in guessRemaining) {
      final index = secretRemaining.indexOf(color);
      if (index != -1) {
        partial++;
        secretRemaining.removeAt(index);
      }
    }

    return PegFeedback(exact: exact, partial: partial);
  }

  /// Every code still consistent with the feedback given so far.
  ///
  /// Used for hints and to prove the puzzle stays solvable. The candidate
  /// space is `colors^codeLength`, which is at most 4096 here.
  List<List<int>> consistentCodes() {
    final candidates = <List<int>>[];

    void build(List<int> prefix) {
      if (prefix.length == codeLength) {
        // Without repeats, discard codes that reuse a colour.
        if (!level.allowRepeats && prefix.toSet().length != prefix.length) {
          return;
        }
        for (var i = 0; i < _guesses.length; i++) {
          if (evaluate(_guesses[i], prefix) != _feedback[i]) return;
        }
        candidates.add(List<int>.from(prefix));
        return;
      }
      for (var color = 0; color < level.colors; color++) {
        build([...prefix, color]);
      }
    }

    build([]);
    return candidates;
  }

  /// A code consistent with everything known so far, or null when none is.
  ///
  /// Loading this into the draft gives the player a guaranteed-plausible
  /// guess rather than an arbitrary one.
  List<int>? hint() {
    if (isOver) return null;
    final candidates = consistentCodes();
    if (candidates.isEmpty) return null;
    return candidates[_random.nextInt(candidates.length)];
  }

  /// Fills the draft with a hint. Returns false when no hint is available.
  bool applyHint() {
    final suggestion = hint();
    if (suggestion == null) return false;
    _draft = List<int>.from(suggestion);
    return true;
  }

  /// Score for a win: fewer guesses is better, so this rewards speed.
  ///
  /// Zero when the round was not won.
  int get score {
    if (!_won) return 0;
    return (maxAttempts - _guesses.length + 1) * 100 * level.colors ~/ 4;
  }
}
