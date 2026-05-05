import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_29_picross_3d (Picross Slice)

const int stripLen = 5;

class Strip {
  final String label;
  final List<int> clues;
  final List<bool> solution;
  const Strip({required this.label, required this.clues, required this.solution});
}

const strips = [
  Strip(label: 'Row',   clues: [2, 1], solution: [true,  true,  false, true,  false]),
  Strip(label: 'Col',   clues: [1, 2], solution: [false, true,  false, true,  true ]),
  Strip(label: 'Depth', clues: [3],    solution: [false, true,  true,  true,  false]),
];

// Cycle toggle: null -> true -> false -> null
bool? cycleToggle(bool? v) {
  if (v == null) return true;
  if (v == true) return false;
  return null;
}

// Check if a single strip matches its solution
bool stripSolved(List<bool?> cells, List<bool> solution) {
  for (int c = 0; c < cells.length; c++) {
    if (cells[c] != solution[c]) return false;
  }
  return true;
}

// Check if all strips are solved
bool allSolved(List<List<bool?>> grids) {
  for (int s = 0; s < strips.length; s++) {
    if (!stripSolved(grids[s], strips[s].solution)) return false;
  }
  return true;
}

// Compute run-length encoding of filled cells (true) in a strip
List<int> computeRuns(List<bool?> cells) {
  final runs = <int>[];
  int run = 0;
  for (final cell in cells) {
    if (cell == true) {
      run++;
    } else {
      if (run > 0) { runs.add(run); run = 0; }
    }
  }
  if (run > 0) runs.add(run);
  return runs;
}

// Check if a strip's filled cells match the clue run-lengths
bool cluesMatch(List<bool?> cells, List<int> clues) {
  final runs = computeRuns(cells);
  if (runs.length != clues.length) return false;
  for (int i = 0; i < runs.length; i++) {
    if (runs[i] != clues[i]) return false;
  }
  return true;
}

void main() {
  group('Picross3D – cycleToggle', () {
    test('null -> true', () => expect(cycleToggle(null), isTrue));
    test('true -> false', () => expect(cycleToggle(true), isFalse));
    test('false -> null', () => expect(cycleToggle(false), isNull));

    test('full cycle returns to null', () {
      bool? v = null;
      v = cycleToggle(v);
      v = cycleToggle(v);
      v = cycleToggle(v);
      expect(v, isNull);
    });
  });

  group('Picross3D – stripSolved', () {
    test('exact solution passes', () {
      final cells = [true, true, false, true, false] as List<bool?>;
      expect(stripSolved(cells, strips[0].solution), isTrue);
    });

    test('all null fails', () {
      final cells = List<bool?>.filled(stripLen, null);
      expect(stripSolved(cells, strips[0].solution), isFalse);
    });

    test('one wrong cell fails', () {
      final cells = List<bool?>.from([true, true, false, true, false]);
      cells[0] = false;
      expect(stripSolved(cells, strips[0].solution), isFalse);
    });

    test('second strip exact solution passes', () {
      final cells = [false, true, false, true, true] as List<bool?>;
      expect(stripSolved(cells, strips[1].solution), isTrue);
    });
  });

  group('Picross3D – allSolved', () {
    test('all strips exact solutions win', () {
      final grids = strips.map((s) => List<bool?>.from(s.solution)).toList();
      expect(allSolved(grids), isTrue);
    });

    test('all empty fails', () {
      final grids = List.generate(strips.length, (_) => List<bool?>.filled(stripLen, null));
      expect(allSolved(grids), isFalse);
    });

    test('only first strip solved still fails', () {
      final grids = List.generate(strips.length, (_) => List<bool?>.filled(stripLen, null));
      grids[0] = List<bool?>.from(strips[0].solution);
      expect(allSolved(grids), isFalse);
    });
  });

  group('Picross3D – computeRuns', () {
    test('all empty returns empty runs', () {
      expect(computeRuns(List<bool?>.filled(stripLen, null)), isEmpty);
    });

    test('row strip solution gives runs [2, 1]', () {
      final cells = List<bool?>.from(strips[0].solution);
      expect(computeRuns(cells), equals([2, 1]));
    });

    test('col strip solution gives runs [1, 2]', () {
      final cells = List<bool?>.from(strips[1].solution);
      expect(computeRuns(cells), equals([1, 2]));
    });

    test('depth strip solution gives runs [3]', () {
      final cells = List<bool?>.from(strips[2].solution);
      expect(computeRuns(cells), equals([3]));
    });

    test('all filled gives one run of 5', () {
      expect(computeRuns(List<bool?>.filled(stripLen, true)), equals([5]));
    });

    test('cluesMatch uses computeRuns correctly', () {
      final cells = List<bool?>.from(strips[0].solution);
      expect(cluesMatch(cells, [2, 1]), isTrue);
      expect(cluesMatch(cells, [3]), isFalse);
    });
  });
}
