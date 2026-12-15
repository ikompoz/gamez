// Logic tests for Cipher Decoder.
//
// The shipped game was a Caesar shift with a slider and a live decoded
// preview, so it solved itself, and had 18 phrases where its brief asks
// for 20. These tests drive the real module: the substitution, clues,
// conflicts, solving and hints.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_99_cipher_decode/logic.dart';

Cryptogram _fixed() {
  // A key that swaps each letter with the next: A→B, B→C, … Z→A.
  const abc = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  final key = {for (var i = 0; i < 26; i++) abc[i]: abc[(i + 1) % 26]};
  return Cryptogram('LOOK BEFORE YOU LEAP', key, {'P'}); // P stands for O.
}

void main() {
  group('the cipher', () {
    test('at least twenty proverbs, all letters and spaces', () {
      expect(kPhrases.length, greaterThanOrEqualTo(20));
      expect(kPhrases.toSet().length, kPhrases.length);
      for (final p in kPhrases) {
        expect(RegExp(r'^[A-Z ]+$').hasMatch(p), isTrue, reason: p);
      }
    });

    test('a key swaps every letter for a different one', () {
      final r = Random(1);
      for (var t = 0; t < 50; t++) {
        final key = makeKey(r);
        expect(key.length, 26);
        expect(key.values.toSet().length, 26);
        key.forEach((plain, cipher) => expect(cipher, isNot(plain)));
      }
    });

    test('cipher text keeps the spaces and word lengths', () {
      final c = _fixed();

      expect(c.cipherText, 'MPPL CFGPSF ZPV MFBQ');
      expect(c.answer['P'], 'O');
      expect(c.letters.first, 'P', reason: 'O is the most common letter');
      expect(c.countOf('P'), 4);
    });

    test('clues follow the level, and never give away half the letters', () {
      final r = Random(2);
      for (final level in CipherLevel.values) {
        for (var t = 0; t < 20; t++) {
          final c = makeCryptogram(r, level);
          expect(c.clues.length, lessThanOrEqualTo(level.clues));
          expect(c.clues.length * 2, lessThanOrEqualTo(c.letters.length));
          expect(c.clues.every(c.letters.contains), isTrue);
        }
      }
    });
  });

  group('solving', () {
    test('clues start placed and cannot change', () {
      final g = CipherGame(_fixed());

      expect(g.guessFor('P'), 'O');
      expect(g.isClue('P'), isTrue);
      expect(g.assign('P', 'X'), isFalse);
      expect(g.decoded, '_OO_ ___O__ _O_ ____');
    });

    test('a letter is placed everywhere it appears, and can be erased', () {
      final g = CipherGame(_fixed());

      expect(g.assign('M', 'L'), isTrue);
      expect(g.decoded, 'LOO_ ___O__ _O_ L___');
      expect(g.assign('M', ''), isTrue);
      expect(g.guessFor('M'), isNull);
      expect(g.assign('M', ''), isFalse);
    });

    test('letters not in the puzzle are refused', () {
      expect(CipherGame(_fixed()).assign('X', 'A'), isFalse);
    });

    test('one plain letter on two cipher letters is a conflict', () {
      final g = CipherGame(_fixed())
        ..assign('M', 'L')
        ..assign('L', 'L');

      expect(g.conflicts, {'M', 'L'});
      g.assign('L', 'K');
      expect(g.conflicts, isEmpty);
    });

    test('solved when the text reads right', () {
      final g = CipherGame(_fixed());
      const plain = {
        'M': 'L', 'L': 'K', 'C': 'B', 'F': 'E', 'G': 'F', //
        'S': 'R', 'Z': 'Y', 'V': 'U', 'B': 'A', 'Q': 'P',
      };
      plain.forEach(g.assign);

      expect(g.isFilled, isTrue);
      expect(g.isSolved, isTrue);
      expect(g.assign('M', 'X'), isFalse, reason: 'locked once solved');
    });

    test('every letter placed but one wrong is not solved', () {
      final g = CipherGame(_fixed());
      const plain = {
        'M': 'L', 'L': 'K', 'C': 'B', 'F': 'E', 'G': 'F', //
        'S': 'R', 'Z': 'Y', 'V': 'U', 'B': 'A', 'Q': 'D',
      };
      plain.forEach(g.assign);

      expect(g.isFilled, isTrue);
      expect(g.isSolved, isFalse);
    });

    test('restart keeps only the clues', () {
      final g = CipherGame(_fixed())..assign('M', 'L');

      g.restart();
      expect(g.guessFor('M'), isNull);
      expect(g.guessFor('P'), 'O');
      expect(g.moves, 0);
    });
  });

  group('hints', () {
    test('a wrong letter is put right first', () {
      final g = CipherGame(_fixed(), random: Random(1))..assign('M', 'X');

      expect(g.hint(), 'M');
      expect(g.guessFor('M'), 'L');
    });

    test('wrong letters are fixed before empty ones', () {
      // L placed on F, where E belongs; M, where L belongs, is empty.
      final g = CipherGame(_fixed(), random: Random(1));
      for (final c in g.puzzle.letters) {
        if (c != 'M' && !g.isClue(c)) g.assign(c, g.puzzle.answer[c]!);
      }
      g.assign('F', 'L');

      g.hint(); // F is wrong: fixed first.
      expect(g.guessFor('F'), 'E');
      g.hint();
      expect(g.isSolved, isTrue);
    });

    test('hints alone crack any dealt cipher', () {
      for (final level in CipherLevel.values) {
        final r = Random(level.index);
        final g = CipherGame(makeCryptogram(r, level), random: r);
        var guard = 0;
        while (g.hint() != null) {
          expect(++guard, lessThanOrEqualTo(26));
        }
        expect(g.isSolved, isTrue);
      }
    });
  });

  group('every language', () {
    test('keyboard holds each letter of the alphabet once', () {
      for (final MapEntry(key: lang, value: c) in kCipherContent.entries) {
        final keys = c.keyRows.join().split('')..sort();
        final letters = c.alphabet.split('')..sort();
        expect(keys, letters, reason: lang);
      }
    });

    test('has 20 proverbs written only in its alphabet', () {
      for (final MapEntry(key: lang, value: c) in kCipherContent.entries) {
        expect(c.phrases.length, greaterThanOrEqualTo(20), reason: lang);
        expect(c.phrases.toSet().length, c.phrases.length, reason: lang);
        for (final p in c.phrases) {
          for (final ch in p.split('')) {
            expect(
              c.alphabet.contains(ch) || " '-".contains(ch),
              isTrue,
              reason: '$lang: "$ch" in $p',
            );
          }
          // A word wider than a phone cannot wrap: at most 12 letters
          // between spaces and hyphens.
          for (final w in p.split(RegExp(r' |(?<=-)'))) {
            expect(w.length, lessThanOrEqualTo(13), reason: '$lang: $w');
          }
        }
      }
    });

    test('a key never maps a letter to itself, in any alphabet', () {
      final r = Random(7);
      for (final c in kCipherContent.values) {
        final key = makeKey(r, c.alphabet);
        expect(key.keys.join(), c.alphabet);
        expect(key.values.toSet().length, c.alphabet.length);
        key.forEach((a, b) => expect(a, isNot(b)));
      }
    });

    test('a German proverb can be solved, punctuation untouched', () {
      final de = cipherContent('de');
      final c = makeCryptogram(Random(3), CipherLevel.hard, content: de);
      final game = CipherGame(c, random: Random(3));
      for (final x in c.letters) {
        game.assign(x, c.answer[x]!);
      }
      expect(game.isSolved, isTrue);
      expect(de.phrases, contains(c.phrase));
    });

    test('a language without its own proverbs plays the English ones', () {
      expect(cipherContent('zh'), same(cipherContent('en')));
      expect(cipherContent('ar').phrases, kPhrases);
    });
  });
}
