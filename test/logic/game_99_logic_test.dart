// Tests for Cipher Decoder — substitution cipher encode/decode logic.
import 'package:flutter_test/flutter_test.dart';

// Simple substitution cipher: each letter maps to another via a key map.
String encode(String plaintext, Map<String, String> key) {
  return plaintext.split('').map((c) {
    if (c == ' ') return ' ';
    final upper = c.toUpperCase();
    return key[upper] ?? c;
  }).join('');
}

String decode(String ciphertext, Map<String, String> key) {
  final reverseKey = {for (final e in key.entries) e.value: e.key};
  return ciphertext.split('').map((c) {
    if (c == ' ') return ' ';
    return reverseKey[c] ?? c;
  }).join('');
}

bool isSolved(String guess, String target) => guess == target;

int correctLetters(String guess, String target) {
  int count = 0;
  for (int i = 0; i < guess.length && i < target.length; i++) {
    if (guess[i] == target[i]) count++;
  }
  return count;
}

void main() {
  // A simple Caesar-like shift key (A→B, B→C, … Z→A)
  final shiftKey = Map.fromIterables(
    List.generate(26, (i) => String.fromCharCode(65 + i)),
    List.generate(26, (i) => String.fromCharCode(65 + (i + 1) % 26)),
  );

  group('Cipher Decoder – encode', () {
    test('encodes single letter', () {
      expect(encode('A', shiftKey), 'B');
    });

    test('encodes word', () {
      expect(encode('CAT', shiftKey), 'DBU');
    });

    test('preserves spaces', () {
      expect(encode('HI THERE', shiftKey), 'IJ UIFSF');
    });

    test('Z wraps to A', () {
      expect(encode('Z', shiftKey), 'A');
    });
  });

  group('Cipher Decoder – decode', () {
    test('decodes encoded text back to original', () {
      final encoded = encode('HELLO', shiftKey);
      expect(decode(encoded, shiftKey), 'HELLO');
    });

    test('decode is inverse of encode', () {
      const original = 'THE QUICK BROWN FOX';
      expect(decode(encode(original, shiftKey), shiftKey), original);
    });
  });

  group('Cipher Decoder – isSolved', () {
    test('matching guess is solved', () {
      expect(isSolved('HELLO', 'HELLO'), true);
    });

    test('wrong guess is not solved', () {
      expect(isSolved('WORLD', 'HELLO'), false);
    });
  });

  group('Cipher Decoder – correctLetters', () {
    test('all correct', () {
      expect(correctLetters('HELLO', 'HELLO'), 5);
    });

    test('none correct', () {
      expect(correctLetters('ZZZZZ', 'HELLO'), 0);
    });

    test('partial', () {
      expect(correctLetters('HXLLO', 'HELLO'), 4);
    });
  });
}
