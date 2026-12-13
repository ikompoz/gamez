/// Pure Cipher Decoder logic — no Flutter dependencies.
///
/// A proverb is written in a substitution cipher: every letter of the
/// alphabet stands for a different one, and never for itself. A few
/// letters are given as clues. Work out the rest.
///
/// The version this replaces was a Caesar shift with a slider and a live
/// "decoded preview", so sliding until the preview read as English solved
/// it — no deduction, no clue letters, and 18 phrases where the brief asks
/// for 20. It counted wins, not a best.
library;

import 'dart:math';

const String _alphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';

/// Proverbs in the public domain.
const List<String> kPhrases = [
  'THE EARLY BIRD CATCHES THE WORM',
  'ACTIONS SPEAK LOUDER THAN WORDS',
  'EVERY CLOUD HAS A SILVER LINING',
  'LOOK BEFORE YOU LEAP',
  'BETTER LATE THAN NEVER',
  'TWO WRONGS DO NOT MAKE A RIGHT',
  'THE PEN IS MIGHTIER THAN THE SWORD',
  'WHEN IN ROME DO AS THE ROMANS DO',
  'A STITCH IN TIME SAVES NINE',
  'GOOD THINGS COME TO THOSE WHO WAIT',
  'TOO MANY COOKS SPOIL THE BROTH',
  'BEGGARS CANNOT BE CHOOSERS',
  'FORTUNE FAVOURS THE BOLD',
  'HONESTY IS THE BEST POLICY',
  'PRACTICE MAKES PERFECT',
  'ALL THAT GLITTERS IS NOT GOLD',
  'WHERE THERE IS A WILL THERE IS A WAY',
  'A FRIEND IN NEED IS A FRIEND INDEED',
  'ROME WAS NOT BUILT IN A DAY',
  'NECESSITY IS THE MOTHER OF INVENTION',
  'BIRDS OF A FEATHER FLOCK TOGETHER',
  'DO NOT JUDGE A BOOK BY ITS COVER',
  'MANY HANDS MAKE LIGHT WORK',
  'STILL WATERS RUN DEEP',
  'TIME AND TIDE WAIT FOR NO MAN',
  'KNOWLEDGE IS POWER',
  'EASY COME EASY GO',
  'SLOW AND STEADY WINS THE RACE',
  'THE BEST THINGS IN LIFE ARE FREE',
  'OUT OF SIGHT OUT OF MIND',
];

enum CipherLevel {
  easy('Easy', clues: 6),
  medium('Medium', clues: 3),
  hard('Hard', clues: 1);

  final String label;

  /// Letters given at the start.
  final int clues;

  const CipherLevel(this.label, {required this.clues});
}

/// A random substitution in which no letter stands for itself.
Map<String, String> makeKey(Random random) {
  while (true) {
    final shuffled = _alphabet.split('')..shuffle(random);
    var fixed = false;
    for (var i = 0; i < 26; i++) {
      if (shuffled[i] == _alphabet[i]) fixed = true;
    }
    if (!fixed) {
      return {for (var i = 0; i < 26; i++) _alphabet[i]: shuffled[i]};
    }
  }
}

bool _isLetter(String c) => _alphabet.contains(c) && c.isNotEmpty;

/// A phrase, its cipher text, and the cipher letters given as clues.
class Cryptogram {
  final String phrase;

  /// Plain letter → cipher letter.
  final Map<String, String> key;
  final Set<String> clues;

  Cryptogram(this.phrase, this.key, this.clues);

  String get cipherText =>
      phrase.split('').map((c) => _isLetter(c) ? key[c]! : c).join();

  /// Cipher letter → plain letter, for the letters in the phrase.
  late final Map<String, String> answer = {
    for (final c in phrase.split(''))
      if (_isLetter(c)) key[c]!: c,
  };

  /// The cipher letters that appear, most frequent first.
  late final List<String> letters = () {
    final counts = <String, int>{};
    for (final c in cipherText.split('')) {
      if (_isLetter(c)) counts[c] = (counts[c] ?? 0) + 1;
    }
    return counts.keys.toList()
      ..sort((a, b) => counts[b]!.compareTo(counts[a]!));
  }();

  int countOf(String cipher) =>
      cipherText.split('').where((c) => c == cipher).length;
}

/// A cryptogram for [level], from phrase [index] or a random one.
Cryptogram makeCryptogram(Random random, CipherLevel level, {int? index}) {
  final phrase = kPhrases[index ?? random.nextInt(kPhrases.length)];
  final key = makeKey(random);
  final present = {
    for (final c in phrase.split(''))
      if (_isLetter(c)) key[c]!,
  }.toList()..shuffle(random);
  final clues = present.take(min(level.clues, present.length ~/ 2)).toSet();
  return Cryptogram(phrase, key, clues);
}

/// A cryptogram being solved.
class CipherGame {
  final Cryptogram puzzle;
  final Random _random;
  final Map<String, String> _guess = {};
  int moves = 0;

  CipherGame(this.puzzle, {Random? random}) : _random = random ?? Random() {
    restart();
  }

  bool isClue(String cipher) => puzzle.clues.contains(cipher);

  /// The plain letter put on [cipher], or null.
  String? guessFor(String cipher) => _guess[cipher];

  /// Puts [plain] on every [cipher] letter; an empty [plain] clears it.
  /// Clues never change. Returns whether anything changed.
  bool assign(String cipher, String plain) {
    if (isClue(cipher) || isSolved) return false;
    if (!puzzle.answer.containsKey(cipher)) return false;
    final before = _guess[cipher];
    if (plain.isEmpty) {
      if (before == null) return false;
      _guess.remove(cipher);
    } else {
      if (before == plain) return false;
      _guess[cipher] = plain;
    }
    moves++;
    return true;
  }

  /// Cipher letters sharing a plain letter with another — a substitution
  /// gives each plain letter one cipher letter.
  Set<String> get conflicts {
    final byPlain = <String, List<String>>{};
    _guess.forEach((c, p) => (byPlain[p] ??= []).add(c));
    return {
      for (final cs in byPlain.values)
        if (cs.length > 1) ...cs,
    };
  }

  /// Plain letters in use, by the cipher letter using them.
  Map<String, String> get used => Map.unmodifiable(_guess);

  /// The phrase as it reads now, with `_` for letters not yet placed.
  String get decoded => puzzle.cipherText
      .split('')
      .map((c) => _isLetter(c) ? (_guess[c] ?? '_') : c)
      .join();

  int get unsolved =>
      puzzle.letters.where((c) => !_guess.containsKey(c)).length;
  bool get isFilled => unsolved == 0;

  /// Judged by what the text says, not by the key.
  bool get isSolved => isFilled && decoded == puzzle.phrase;

  /// Puts one letter right — a wrong one first, else an empty one — and
  /// returns its cipher letter; null when solved.
  String? hint() {
    if (isSolved) return null;
    final wrong = [
      for (final c in puzzle.letters)
        if (_guess.containsKey(c) && _guess[c] != puzzle.answer[c]) c,
    ];
    final empty = [
      for (final c in puzzle.letters)
        if (!_guess.containsKey(c)) c,
    ];
    final pool = wrong.isNotEmpty ? wrong : empty;
    final c = pool[_random.nextInt(pool.length)];
    // The right letter may sit on another cipher letter: take it off.
    final plain = puzzle.answer[c]!;
    _guess.removeWhere((k, v) => v == plain && k != c && !isClue(k));
    _guess[c] = plain;
    moves++;
    return c;
  }

  /// Clears everything but the clues.
  void restart() {
    _guess
      ..clear()
      ..addAll({for (final c in puzzle.clues) c: puzzle.answer[c]!});
    moves = 0;
  }
}
