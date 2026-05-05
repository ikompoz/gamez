import 'package:flutter_test/flutter_test.dart';

// ── Re-implemented logic ──────────────────────────────────────────────────────

class SCard {
  final int rank; // 0=A … 12=K
  bool faceUp;
  SCard(this.rank, {this.faceUp = true});
}

/// Length of the moveable descending face-up sequence starting at [fromIdx].
int sequenceLength(List<SCard> column, int fromIdx) {
  if (fromIdx < 0 || fromIdx >= column.length) return 0;
  if (!column[fromIdx].faceUp) return 0;
  int len = 1;
  for (int i = fromIdx + 1; i < column.length; i++) {
    if (!column[i].faceUp) break;
    if (column[i].rank != column[i - 1].rank - 1) break;
    len++;
  }
  return len;
}

/// Returns true if the cards from [fromIdx] to the end form a valid sequence.
bool isValidSequenceStart(List<SCard> column, int fromIdx) {
  if (fromIdx < 0 || fromIdx >= column.length) return false;
  if (!column[fromIdx].faceUp) return false;
  final seqLen = sequenceLength(column, fromIdx);
  return seqLen == column.length - fromIdx;
}

/// Checks if the top 13 cards of [column] form a complete K→A sequence.
bool checkCompletedSequence(List<SCard> column) {
  if (column.length < 13) return false;
  final startIdx = column.length - 13;
  for (int i = startIdx; i < column.length; i++) {
    if (!column[i].faceUp) return false;
    final expectedRank = 12 - (i - startIdx); // K=12 down to A=0
    if (column[i].rank != expectedRank) return false;
  }
  return true;
}

// ── Tests ─────────────────────────────────────────────────────────────────────

void main() {
  group('Spider Solitaire – sequenceLength', () {
    test('single face-up card has sequence length 1', () {
      final col = [SCard(5)];
      expect(sequenceLength(col, 0), 1);
    });

    test('three descending face-up cards have length 3', () {
      final col = [SCard(7), SCard(6), SCard(5)];
      expect(sequenceLength(col, 0), 3);
    });

    test('face-down card returns 0', () {
      final col = [SCard(5, faceUp: false)];
      expect(sequenceLength(col, 0), 0);
    });

    test('sequence broken by face-down card stops at boundary', () {
      final col = [SCard(7), SCard(6, faceUp: false), SCard(5)];
      expect(sequenceLength(col, 0), 1);
    });

    test('sequence broken by non-descending rank stops', () {
      final col = [SCard(7), SCard(5)]; // gap of 2
      expect(sequenceLength(col, 0), 1);
    });

    test('out-of-range fromIdx returns 0', () {
      final col = [SCard(5)];
      expect(sequenceLength(col, 5), 0);
      expect(sequenceLength(col, -1), 0);
    });
  });

  group('Spider Solitaire – isValidSequenceStart', () {
    test('selecting the base of a full descending run is valid', () {
      final col = [SCard(5), SCard(4), SCard(3)];
      expect(isValidSequenceStart(col, 0), isTrue);
    });

    test('selecting middle of column where tail is not full sequence is invalid', () {
      final col = [SCard(8), SCard(5), SCard(4)];
      // fromIdx=0: seqLen=1, column.length-0=3 → not equal → false
      expect(isValidSequenceStart(col, 0), isFalse);
    });

    test('selecting top card of sequence starting mid-column is valid', () {
      final col = [SCard(8), SCard(5), SCard(4)];
      // fromIdx=1: seqLen=2, column.length-1=2 → valid
      expect(isValidSequenceStart(col, 1), isTrue);
    });

    test('face-down card is never a valid start', () {
      final col = [SCard(5, faceUp: false)];
      expect(isValidSequenceStart(col, 0), isFalse);
    });
  });

  group('Spider Solitaire – checkCompletedSequence', () {
    test('exact K to A sequence of 13 cards is complete', () {
      final col = List.generate(13, (i) => SCard(12 - i)); // K,Q,J,...,A
      expect(checkCompletedSequence(col), isTrue);
    });

    test('fewer than 13 cards is never complete', () {
      final col = List.generate(12, (i) => SCard(12 - i));
      expect(checkCompletedSequence(col), isFalse);
    });

    test('sequence with wrong order is not complete', () {
      final col = List.generate(13, (i) => SCard(i)); // A to K (wrong order)
      expect(checkCompletedSequence(col), isFalse);
    });

    test('sequence with a face-down card is not complete', () {
      final col = List.generate(13, (i) => SCard(12 - i, faceUp: i != 5));
      expect(checkCompletedSequence(col), isFalse);
    });

    test('extra cards below a complete top-13 sequence are handled', () {
      // 14 cards: top 13 form K→A, bottom card is extra
      final col = [SCard(0), ...List.generate(13, (i) => SCard(12 - i))];
      expect(checkCompletedSequence(col), isTrue);
    });
  });
}
