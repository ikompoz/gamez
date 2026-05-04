// Tests for 2048 core logic (mergeLine, hasMovesLeft, boardsEqual).
// Logic is re-implemented here since it lives inside a private State class.
import 'package:flutter_test/flutter_test.dart';

const int _size = 4;

List<int> mergeLine(List<int> line, {required void Function(int) onScore}) {
  final nonZero = line.where((v) => v != 0).toList();
  final merged = <int>[];
  var i = 0;
  while (i < nonZero.length) {
    if (i + 1 < nonZero.length && nonZero[i] == nonZero[i + 1]) {
      final val = nonZero[i] * 2;
      merged.add(val);
      onScore(val);
      i += 2;
    } else {
      merged.add(nonZero[i]);
      i++;
    }
  }
  while (merged.length < _size) {
    merged.add(0);
  }
  return merged;
}

bool boardsEqual(List<List<int>> a, List<List<int>> b) {
  for (var r = 0; r < _size; r++) {
    for (var c = 0; c < _size; c++) {
      if (a[r][c] != b[r][c]) return false;
    }
  }
  return true;
}

bool hasMovesLeft(List<List<int>> board) {
  for (var r = 0; r < _size; r++) {
    for (var c = 0; c < _size; c++) {
      if (board[r][c] == 0) return true;
      if (c + 1 < _size && board[r][c] == board[r][c + 1]) return true;
      if (r + 1 < _size && board[r][c] == board[r + 1][c]) return true;
    }
  }
  return false;
}

void main() {
  group('2048 – mergeLine', () {
    test('merges adjacent equal tiles', () {
      int scored = 0;
      final result = mergeLine([2, 2, 0, 0], onScore: (v) => scored += v);
      expect(result, [4, 0, 0, 0]);
      expect(scored, 4);
    });

    test('does not merge non-adjacent equal tiles', () {
      int scored = 0;
      final result = mergeLine([2, 4, 2, 0], onScore: (v) => scored += v);
      expect(result, [2, 4, 2, 0]);
      expect(scored, 0);
    });

    test('only one merge per pair per move', () {
      int scored = 0;
      final result = mergeLine([2, 2, 2, 2], onScore: (v) => scored += v);
      expect(result, [4, 4, 0, 0]);
      expect(scored, 8);
    });

    test('slides tiles left', () {
      int scored = 0;
      final result = mergeLine([0, 0, 4, 8], onScore: (v) => scored += v);
      expect(result, [4, 8, 0, 0]);
      expect(scored, 0);
    });

    test('empty line stays empty', () {
      int scored = 0;
      final result = mergeLine([0, 0, 0, 0], onScore: (v) => scored += v);
      expect(result, [0, 0, 0, 0]);
      expect(scored, 0);
    });

    test('single tile slides to front', () {
      int scored = 0;
      final result = mergeLine([0, 0, 0, 8], onScore: (v) => scored += v);
      expect(result, [8, 0, 0, 0]);
      expect(scored, 0);
    });

    test('triple equal tiles merges first pair', () {
      int scored = 0;
      final result = mergeLine([4, 4, 4, 0], onScore: (v) => scored += v);
      expect(result, [8, 4, 0, 0]);
      expect(scored, 8);
    });
  });

  group('2048 – boardsEqual', () {
    test('equal boards', () {
      final a = List.generate(4, (r) => List.generate(4, (c) => r * 4 + c));
      final b = List.generate(4, (r) => List.generate(4, (c) => r * 4 + c));
      expect(boardsEqual(a, b), true);
    });

    test('different boards', () {
      final a = List.generate(4, (_) => List.filled(4, 0));
      final b = List.generate(4, (_) => List.filled(4, 0));
      b[3][3] = 2;
      expect(boardsEqual(a, b), false);
    });
  });

  group('2048 – hasMovesLeft', () {
    test('returns true when empty cell exists', () {
      final board = List.generate(4, (_) => List.filled(4, 2));
      board[0][0] = 0;
      expect(hasMovesLeft(board), true);
    });

    test('returns true when adjacent equal tiles exist', () {
      final board = [
        [2, 4, 8, 16],
        [32, 64, 128, 256],
        [512, 1024, 2, 2],
        [4, 8, 16, 32],
      ];
      expect(hasMovesLeft(board), true);
    });

    test('returns false on fully blocked board', () {
      final board = [
        [2, 4, 2, 4],
        [4, 2, 4, 2],
        [2, 4, 2, 4],
        [4, 2, 4, 2],
      ];
      expect(hasMovesLeft(board), false);
    });
  });
}
