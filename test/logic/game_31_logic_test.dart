import 'package:flutter_test/flutter_test.dart';

// --- Re-implemented logic ---

// Check whether the assigned map matches the solution exactly.
// Returns false if any letter is unassigned or has the wrong digit.
bool checkSolution(List<String> letters, Map<String, int?> assigned, Map<String, int> solution) {
  for (final l in letters) {
    if (assigned[l] == null) return false;
    if (assigned[l] != solution[l]) return false;
  }
  return true;
}

// Assign a digit to a letter, removing it from any other letter first.
Map<String, int?> assignDigit(Map<String, int?> assigned, String letter, int digit) {
  final result = Map<String, int?>.from(assigned);
  for (final k in result.keys) {
    if (result[k] == digit) result[k] = null;
  }
  result[letter] = digit;
  return result;
}

// Returns the unique letters in a puzzle (word1 + word2 + sum), sorted.
List<String> puzzleLetters(String word1, String word2, String sum) {
  final all = {...word1.split(''), ...word2.split(''), ...sum.split('')};
  return all.toList()..sort();
}

// Replace each letter in a word with its assigned digit (or keep the letter if unassigned).
String wordWithDigits(String word, Map<String, int?> assigned) {
  return word.split('').map((l) {
    final d = assigned[l];
    return d != null ? '$d' : l;
  }).join(' ');
}

void main() {
  // Puzzle: TWO + TWO = FOUR, solution: {T:7, W:3, O:4, F:1, U:6, R:8}
  const solution1 = {'T': 7, 'W': 3, 'O': 4, 'F': 1, 'U': 6, 'R': 8};
  final letters1 = puzzleLetters('TWO', 'TWO', 'FOUR');

  group('Alphametics – checkSolution', () {
    test('correct assignment returns true', () {
      final assigned = {for (final l in letters1) l: solution1[l]};
      expect(checkSolution(letters1, assigned, solution1), true);
    });

    test('unassigned letter returns false', () {
      final assigned = {for (final l in letters1) l: solution1[l]};
      assigned['T'] = null;
      expect(checkSolution(letters1, assigned, solution1), false);
    });

    test('one wrong digit returns false', () {
      final assigned = {for (final l in letters1) l: solution1[l]};
      assigned['O'] = 9;
      expect(checkSolution(letters1, assigned, solution1), false);
    });

    test('all nulls returns false', () {
      final assigned = {for (final l in letters1) l: null};
      expect(checkSolution(letters1, assigned, solution1), false);
    });

    test('SEND+MORE=MONEY correct assignment returns true', () {
      const sol = {'S': 9, 'E': 5, 'N': 6, 'D': 7, 'M': 1, 'O': 0, 'R': 8, 'Y': 2};
      final letters = puzzleLetters('SEND', 'MORE', 'MONEY');
      final assigned = {for (final l in letters) l: sol[l]};
      expect(checkSolution(letters, assigned, sol), true);
    });

    test('partial assignment returns false', () {
      final assigned = <String, int?>{'T': 7, 'W': 3, 'O': null, 'F': 1, 'U': 6, 'R': 8};
      expect(checkSolution(['T', 'W', 'O', 'F', 'U', 'R'], assigned, solution1), false);
    });
  });

  group('Alphametics – assignDigit', () {
    test('assigns digit to chosen letter', () {
      final assigned = <String, int?>{'T': null, 'W': null, 'O': null};
      final result = assignDigit(assigned, 'T', 7);
      expect(result['T'], 7);
    });

    test('removes digit from previous owner', () {
      final assigned = <String, int?>{'T': 7, 'W': null, 'O': null};
      final result = assignDigit(assigned, 'W', 7);
      expect(result['T'], null);
      expect(result['W'], 7);
    });

    test('does not affect other digits', () {
      final assigned = <String, int?>{'T': 7, 'W': 3, 'O': null};
      final result = assignDigit(assigned, 'O', 4);
      expect(result['T'], 7);
      expect(result['W'], 3);
      expect(result['O'], 4);
    });

    test('reassigning same letter overwrites value', () {
      final assigned = <String, int?>{'T': 5, 'W': null};
      final result = assignDigit(assigned, 'T', 9);
      expect(result['T'], 9);
    });
  });

  group('Alphametics – puzzleLetters', () {
    test('TWO+TWO=FOUR has correct unique letters sorted', () {
      final letters = puzzleLetters('TWO', 'TWO', 'FOUR');
      expect(letters.toSet(), {'T', 'W', 'O', 'F', 'U', 'R'});
      expect(letters, letters..sort());
    });

    test('no duplicates in result', () {
      final letters = puzzleLetters('ODD', 'ODD', 'EVEN');
      expect(letters.length, letters.toSet().length);
    });

    test('SEND+MORE=MONEY has 8 unique letters', () {
      final letters = puzzleLetters('SEND', 'MORE', 'MONEY');
      expect(letters.length, 8);
    });
  });

  group('Alphametics – wordWithDigits', () {
    test('all assigned shows digits', () {
      final assigned = <String, int?>{'T': 7, 'W': 3, 'O': 4};
      expect(wordWithDigits('TWO', assigned), '7 3 4');
    });

    test('unassigned letter keeps the letter', () {
      final assigned = <String, int?>{'T': 7, 'W': null, 'O': 4};
      expect(wordWithDigits('TWO', assigned), '7 W 4');
    });

    test('all unassigned keeps all letters', () {
      final assigned = <String, int?>{'T': null, 'W': null, 'O': null};
      expect(wordWithDigits('TWO', assigned), 'T W O');
    });

    test('single character word', () {
      final assigned = <String, int?>{'A': 5};
      expect(wordWithDigits('A', assigned), '5');
    });
  });
}
