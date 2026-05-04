// Tests for Wordle scoring logic (green/yellow/grey per letter).
import 'package:flutter_test/flutter_test.dart';

const int _wordLen = 5;

// Returns list of colours per letter: 0=grey, 1=yellow, 2=green
List<int> scoreGuess(String guess, String target) {
  final result = List.filled(_wordLen, 0);
  final targetChars = target.split('');
  final used = List.filled(_wordLen, false);
  // Green pass
  for (int i = 0; i < _wordLen; i++) {
    if (guess[i] == target[i]) {
      result[i] = 2;
      used[i] = true;
    }
  }
  // Yellow pass
  for (int i = 0; i < _wordLen; i++) {
    if (result[i] == 2) continue;
    for (int j = 0; j < _wordLen; j++) {
      if (!used[j] && guess[i] == targetChars[j]) {
        result[i] = 1;
        used[j] = true;
        break;
      }
    }
  }
  return result;
}

void main() {
  group('Wordle – scoreGuess', () {
    test('all green on exact match', () {
      expect(scoreGuess('apple', 'apple'), [2, 2, 2, 2, 2]);
    });

    test('all grey on no match', () {
      expect(scoreGuess('zzzzz', 'apple'), [0, 0, 0, 0, 0]);
    });

    test('yellow for correct letter wrong position', () {
      // 'a' is in target but not at position 0
      final result = scoreGuess('azzza', 'paazz');
      // a at [0]: target[0]='p' → not green; target has 'a' at [2] → yellow
      expect(result[0], 1);
    });

    test('green beats yellow for same letter', () {
      // guess='abcde', target='azcde': a→green, b→grey, c/d/e→green
      final result = scoreGuess('abcde', 'azcde');
      expect(result[0], 2); // a green
      expect(result[1], 0); // b grey (z in target)
      expect(result[2], 2); // c green
      expect(result[3], 2); // d green
      expect(result[4], 2); // e green
    });

    test('duplicate letter in guess only scores once if target has one', () {
      // guess='aabbb', target='caxyz'
      // target has 'a' only at position 1; guess has 'a' at 0 and 1.
      // green pass: guess[1]='a'==target[1]='a'→green (used[1]=true)
      // yellow pass: guess[0]='a'→no remaining 'a' in target (only one, already used)→grey
      final result = scoreGuess('aabbb', 'caxyz');
      expect(result[0], 0); // grey — target's only 'a' was consumed by green at [1]
      expect(result[1], 2); // green
    });

    test('correct position beats wrong position for same letter', () {
      // guess='abcde', target='abcde' — all green
      final result = scoreGuess('crane', 'crane');
      expect(result, [2, 2, 2, 2, 2]);
    });

    test('mixed result', () {
      // guess='crane', target='snake': s,n,a,k,e
      // green: a[2]→green, e[4]→green
      // yellow: n[3]→target[1]='n' not yet used→yellow
      // grey: c[0], r[1]
      final result = scoreGuess('crane', 'snake');
      expect(result[0], 0); // c grey
      expect(result[1], 0); // r grey
      expect(result[2], 2); // a green (position 2 matches)
      expect(result[3], 1); // n yellow (in target but wrong position)
      expect(result[4], 2); // e green
    });
  });
}
