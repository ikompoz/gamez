import 'package:flutter_test/flutter_test.dart';

// Re-implemented logic from game_26_slitherlink

const int slN = 4; // 4×4 cells

const Set<String> solutionEdges = {
  'h_0_0','h_0_1','h_0_2','h_0_3',
  'v_0_4',
  'h_1_3',
  'v_1_0','v_1_4',
  'h_2_0',
  'v_2_0','v_2_2','v_2_4',
  'h_3_0','h_3_2',
  'v_3_0','v_3_2','v_3_4',
  'h_4_0','h_4_1','h_4_2','h_4_3',
};

// Toggle an edge in the set
Set<String> toggleEdge(Set<String> edges, String key) {
  final next = Set<String>.from(edges);
  if (next.contains(key)) {
    next.remove(key);
  } else {
    next.add(key);
  }
  return next;
}

// Check win: edges equal solution exactly
bool checkWin(Set<String> edges) {
  if (edges.length != solutionEdges.length) return false;
  return edges.containsAll(solutionEdges) && solutionEdges.containsAll(edges);
}

// Count how many edges of a cell (r,c) are active
int edgesAroundCell(Set<String> edges, int r, int c) {
  int count = 0;
  if (edges.contains('h_${r}_$c')) count++;       // top
  if (edges.contains('h_${r+1}_$c')) count++;     // bottom
  if (edges.contains('v_${r}_$c')) count++;       // left
  if (edges.contains('v_${r}_${c+1}')) count++;   // right
  return count;
}

// Validate clue satisfaction for a given clue map
bool cluesSatisfied(Set<String> edges, List<List<int?>> clues) {
  for (int r = 0; r < clues.length; r++) {
    for (int c = 0; c < clues[r].length; c++) {
      final clue = clues[r][c];
      if (clue != null && edgesAroundCell(edges, r, c) != clue) return false;
    }
  }
  return true;
}

// Simple 2x2 clues for testing cluesSatisfied:
// A 1x1 square loop uses: h_0_0, h_1_0, v_0_0, v_0_1 → cell(0,0) has 4 edges
const List<List<int?>> clues = [
  [null, null, null, null],
  [null, null, null, null],
  [null, null, null, null],
  [null, null, null, null],
];

void main() {
  group('Slitherlink – toggleEdge', () {
    test('toggle adds a new edge', () {
      final result = toggleEdge({}, 'h_0_0');
      expect(result.contains('h_0_0'), isTrue);
    });

    test('toggle removes an existing edge', () {
      final result = toggleEdge({'h_0_0'}, 'h_0_0');
      expect(result.contains('h_0_0'), isFalse);
    });

    test('double toggle restores original', () {
      final start = <String>{'h_0_0'};
      final after = toggleEdge(toggleEdge(start, 'h_0_0'), 'h_0_0');
      expect(after, equals(start));
    });

    test('toggle does not affect other edges', () {
      final start = <String>{'h_0_1'};
      final result = toggleEdge(start, 'h_0_0');
      expect(result.contains('h_0_1'), isTrue);
    });
  });

  group('Slitherlink – checkWin', () {
    test('solution edges win', () {
      expect(checkWin(Set.from(solutionEdges)), isTrue);
    });

    test('empty set does not win', () {
      expect(checkWin({}), isFalse);
    });

    test('missing one edge does not win', () {
      final partial = Set<String>.from(solutionEdges)..remove('h_0_0');
      expect(checkWin(partial), isFalse);
    });

    test('extra edge does not win', () {
      final extra = Set<String>.from(solutionEdges)..add('h_1_0');
      expect(checkWin(extra), isFalse);
    });

    test('wrong edge set does not win', () {
      expect(checkWin({'h_0_0', 'v_0_0'}), isFalse);
    });
  });

  group('Slitherlink – edgesAroundCell', () {
    test('no edges gives 0', () {
      expect(edgesAroundCell({}, 0, 0), 0);
    });

    test('all four edges of cell (0,0) gives 4', () {
      final edges = {'h_0_0', 'h_1_0', 'v_0_0', 'v_0_1'};
      expect(edgesAroundCell(edges, 0, 0), 4);
    });

    test('two edges gives 2', () {
      final edges = {'h_0_0', 'v_0_0'};
      expect(edgesAroundCell(edges, 0, 0), 2);
    });
  });

  group('Slitherlink – cluesSatisfied', () {
    test('all-null clues always satisfied', () {
      expect(cluesSatisfied({}, clues), isTrue);
    });

    test('clue=0 satisfied with no edges around that cell', () {
      final zeroClues = List.generate(slN, (_) => List<int?>.filled(slN, null));
      zeroClues[0][0] = 0;
      expect(cluesSatisfied({}, zeroClues), isTrue);
    });

    test('clue=0 not satisfied with an edge around that cell', () {
      final zeroClues = List.generate(slN, (_) => List<int?>.filled(slN, null));
      zeroClues[0][0] = 0;
      // h_0_0 is top edge of cell(0,0)
      expect(cluesSatisfied({'h_0_0'}, zeroClues), isFalse);
    });

    test('clue=2 satisfied with exactly 2 edges around cell', () {
      final twoClues = List.generate(slN, (_) => List<int?>.filled(slN, null));
      twoClues[1][1] = 2;
      // h_1_1 and h_2_1 are top and bottom of cell(1,1)
      expect(cluesSatisfied({'h_1_1', 'h_2_1'}, twoClues), isTrue);
    });

    test('null clue cells are ignored', () {
      final noClues = List.generate(slN, (_) => List<int?>.filled(slN, null));
      expect(cluesSatisfied({}, noClues), isTrue);
    });
  });
}
