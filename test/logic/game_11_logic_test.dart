import 'package:flutter_test/flutter_test.dart';

// Re-implement core logic as top-level functions

/// Calculates Mastermind feedback for [guess] against [secret].
/// Returns [blacks, whites] where blacks = correct colour in correct position,
/// whites = correct colour in wrong position.
List<int> calcFeedback(List<int> secret, List<int> guess) {
  int blacks = 0;
  int whites = 0;
  final secretCopy = List<int>.from(secret);
  final guessCopy  = List<int>.from(guess);
  final len = secret.length;

  for (var i = 0; i < len; i++) {
    if (guessCopy[i] == secretCopy[i]) {
      blacks++;
      secretCopy[i] = -1;
      guessCopy[i]  = -2;
    }
  }
  for (var i = 0; i < len; i++) {
    if (guessCopy[i] == -2) continue;
    final idx = secretCopy.indexOf(guessCopy[i]);
    if (idx != -1) {
      whites++;
      secretCopy[idx] = -1;
    }
  }
  return [blacks, whites];
}

void main() {
  group('Mastermind – calcFeedback', () {
    test('perfect guess gives 4 blacks, 0 whites', () {
      expect(calcFeedback([0, 1, 2, 3], [0, 1, 2, 3]), [4, 0]);
    });

    test('completely wrong guess gives 0 blacks, 0 whites', () {
      expect(calcFeedback([0, 0, 0, 0], [1, 1, 1, 1]), [0, 0]);
    });

    test('all correct colours but all wrong positions gives 0 blacks, 4 whites', () {
      expect(calcFeedback([0, 1, 2, 3], [3, 2, 1, 0]), [0, 4]);
    });

    test('one black, zero whites', () {
      expect(calcFeedback([0, 1, 2, 3], [0, 5, 5, 5]), [1, 0]);
    });

    test('one black, one white', () {
      expect(calcFeedback([0, 1, 2, 3], [0, 2, 5, 5]), [1, 1]);
    });

    test('duplicate colour in guess does not inflate whites', () {
      // secret has one 0; guess has two 0s in wrong positions
      final result = calcFeedback([0, 1, 2, 3], [5, 0, 0, 5]);
      // Only one white (the first misplaced 0 matches secret[0]=0; second 0 has no match left)
      expect(result, [0, 1]);
    });

    test('duplicate colour in secret counted correctly', () {
      // secret [0,0,1,2], guess [0,1,0,3]
      // pos0: black (0==0), pos1: guess=1 vs secret=0 → white (secret has 0 at pos1 still),
      // pos2: guess=0 — secret[0] used, secret[1] still -1 after first pass → white
      // pos3: no match
      final result = calcFeedback([0, 0, 1, 2], [0, 1, 0, 3]);
      expect(result[0], 1); // one black at pos 0
      expect(result[1], 2); // pos2 guess=0 matches secret[1]=0; pos1 guess=1 matches secret[2]=1
    });

    test('two blacks, two whites', () {
      // secret [0,1,2,3], guess [0,2,1,3]
      // blacks: pos0 (0==0), pos3 (3==3) → 2 blacks
      // whites: pos1 guess=2 matches secret[2]=2; pos2 guess=1 matches secret[1]=1 → 2 whites
      expect(calcFeedback([0, 1, 2, 3], [0, 2, 1, 3]), [2, 2]);
    });
  });
}
