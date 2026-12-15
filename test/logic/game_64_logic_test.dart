// Tests for the real Masyu logic in lib/games/game_64_masyu.
//
// The version this replaces was unwinnable, in three compounding ways.
//
// Its reference "loop" was a boustrophedon sweep — rows left to right
// then right to left — which is a Hamiltonian *path*, not a loop. On a
// 6×6 its last cell (5,0) does not touch its first (0,0), so closing it
// needs an edge five rows long; the generator wrote that as an ordinary
// vertical edge anyway, leaving **one node at degree 3 and one at degree
// 1** where a loop needs every node at degree 2. The win check
// consequently **rejected the generator's own reference solution on 200
// of 200 boards**.
//
// It also demanded the loop visit all n² cells, which excludes almost
// every legal Masyu solution by construction.
//
// And its circle test only compared turn against straight *at* the
// circle, never looking at the neighbouring cells — which is the half of
// each rule that makes Masyu a deduction rather than a tracing exercise.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_64_masyu/logic.dart';

/// The 2×2 loop in the top-left corner: the smallest loop there is.
Set<Edge> _squareLoop() => {
  const Edge(0, 0, horizontal: true),
  const Edge(1, 0, horizontal: true),
  const Edge(0, 0, horizontal: false),
  const Edge(0, 1, horizontal: false),
};

/// A 4×4 board holding that square loop and no clues.
MasyuGame _blank4() => MasyuGame.fromClues(
  List.generate(4, (_) => List.filled(4, Clue.none)),
  _squareLoop(),
);

/// The boustrophedon sweep the old generator used, as edges.
///
/// Built the way it built them, including the closing step that joins
/// two cells five rows apart and is written as a vertical edge.
Set<Edge> _sweepAsOldGeneratorBuiltIt(int n) {
  final path = <(int, int)>[];
  for (var r = 0; r < n; r++) {
    if (r.isEven) {
      for (var c = 0; c < n; c++) {
        path.add((r, c));
      }
    } else {
      for (var c = n - 1; c >= 0; c--) {
        path.add((r, c));
      }
    }
  }

  final edges = <Edge>{};
  for (var i = 0; i < path.length; i++) {
    final a = path[i];
    final b = path[(i + 1) % path.length];
    if (a.$1 == b.$1) {
      edges.add(Edge(a.$1, min(a.$2, b.$2), horizontal: true));
    } else {
      edges.add(Edge(min(a.$1, b.$1), a.$2, horizontal: false));
    }
  }
  return edges;
}

void main() {
  group('an edge', () {
    test('joins two neighbouring cells', () {
      expect(const Edge(1, 2, horizontal: true).ends, ((1, 2), (1, 3)));
      expect(const Edge(1, 2, horizontal: false).ends, ((1, 2), (2, 2)));
    });

    test('edges with the same position are equal', () {
      expect(
        const Edge(1, 2, horizontal: true),
        const Edge(1, 2, horizontal: true),
      );
      expect(
        const Edge(1, 2, horizontal: true).hashCode,
        const Edge(1, 2, horizontal: true).hashCode,
      );
      expect(
        const Edge(1, 2, horizontal: true),
        isNot(const Edge(1, 2, horizontal: false)),
      );
    });

    test('prints its direction and position', () {
      expect(const Edge(1, 2, horizontal: true).toString(), 'H(1,2)');
      expect(const Edge(1, 2, horizontal: false).toString(), 'V(1,2)');
    });
  });

  group('recognising a loop', () {
    test('a 2x2 square is a single loop', () {
      final game = _blank4();

      expect(game.formsSingleLoop(_squareLoop()), isTrue);
    });

    test('an empty set is not a loop', () {
      expect(_blank4().formsSingleLoop(const {}), isFalse);
    });

    test('an open line is not a loop', () {
      final game = _blank4();

      expect(
        game.formsSingleLoop({
          const Edge(0, 0, horizontal: true),
          const Edge(0, 1, horizontal: true),
        }),
        isFalse,
        reason: 'its two ends are loose',
      );
    });

    test('two separate loops are not a single loop', () {
      final game = MasyuGame.fromClues(
        List.generate(5, (_) => List.filled(5, Clue.none)),
        _squareLoop(),
      );

      expect(
        game.formsSingleLoop({
          ..._squareLoop(),
          const Edge(3, 3, horizontal: true),
          const Edge(4, 3, horizontal: true),
          const Edge(3, 3, horizontal: false),
          const Edge(3, 4, horizontal: false),
        }),
        isFalse,
      );
    });

    test('a loop need not visit every cell', () {
      // The old win check demanded all n² cells, which excludes almost
      // every legal Masyu solution.
      final game = _blank4();

      expect(
        game.formsSingleLoop(_squareLoop()),
        isTrue,
        reason: '4 cells of 16, and still a loop',
      );
    });

    test("the old generator's sweep is not a loop", () {
      // The root defect, stated as a test. Its last cell does not touch
      // its first, so one node ends at degree 3 and another at 1.
      final game = MasyuGame.fromClues(
        List.generate(6, (_) => List.filled(6, Clue.none)),
        _squareLoop(),
      );
      final sweep = _sweepAsOldGeneratorBuiltIt(6);

      expect(game.formsSingleLoop(sweep), isFalse);

      final degrees = <int, int>{};
      for (var r = 0; r < 6; r++) {
        for (var c = 0; c < 6; c++) {
          final degree = game.edgesAt(r, c, sweep).length;
          degrees[degree] = (degrees[degree] ?? 0) + 1;
        }
      }
      expect(degrees[2], 34);
      expect(degrees[3], 1, reason: 'the closing step lands here');
      expect(degrees[1], 1, reason: 'and leaves this end loose');
    });
  });

  group('circle rules', () {
    test('a white circle needs the loop straight through it', () {
      // The 2×2 loop turns at every cell, so a white circle on one of
      // them must be refused.
      final clues = List.generate(4, (_) => List.filled(4, Clue.none));
      clues[0][0] = Clue.white;
      final game = MasyuGame.fromClues(clues, _squareLoop());
      game.fillFromSolution();

      expect(game.brokenClues, contains((0, 0)));
    });

    test('a white circle needs a turn on at least one side', () {
      // The half of the rule the old check ignored entirely. A long
      // straight run with a white circle in the middle and no turn
      // nearby breaks it.
      //
      // A 3×4 rectangular loop: the middle of its top edge runs
      // straight, and its neighbours along that edge also run straight.
      final clues = List.generate(5, (_) => List.filled(5, Clue.none));
      clues[0][2] = Clue.white;
      final loop = <Edge>{
        for (var c = 0; c < 4; c++) Edge(0, c, horizontal: true),
        for (var c = 0; c < 4; c++) Edge(2, c, horizontal: true),
        for (var r = 0; r < 2; r++) Edge(r, 0, horizontal: false),
        for (var r = 0; r < 2; r++) Edge(r, 4, horizontal: false),
      };
      final game = MasyuGame.fromClues(clues, loop);
      expect(
        game.formsSingleLoop(loop),
        isTrue,
        reason: 'the fixture must really be a loop',
      );
      game.fillFromSolution();

      // (0,2) runs straight, and so do (0,1) and (0,3).
      expect(game.isStraightAt(0, 2), isTrue);
      expect(game.isStraightAt(0, 1), isTrue);
      expect(game.isStraightAt(0, 3), isTrue);
      expect(
        game.brokenClues,
        contains((0, 2)),
        reason: 'straight through, but no turn on either side',
      );
    });

    test('a white circle with a turn beside it is satisfied', () {
      // Same loop, but the circle sits next to a corner.
      final clues = List.generate(5, (_) => List.filled(5, Clue.none));
      clues[0][1] = Clue.white;
      final loop = <Edge>{
        for (var c = 0; c < 4; c++) Edge(0, c, horizontal: true),
        for (var c = 0; c < 4; c++) Edge(2, c, horizontal: true),
        for (var r = 0; r < 2; r++) Edge(r, 0, horizontal: false),
        for (var r = 0; r < 2; r++) Edge(r, 4, horizontal: false),
      };
      final game = MasyuGame.fromClues(clues, loop);
      game.fillFromSolution();

      expect(game.isStraightAt(0, 1), isTrue);
      expect(game.isStraightAt(0, 0), isFalse, reason: 'a corner');
      expect(game.brokenClues, isEmpty);
    });

    test('a black circle needs the loop to turn at it', () {
      final clues = List.generate(5, (_) => List.filled(5, Clue.none));
      clues[0][2] = Clue.black;
      final loop = <Edge>{
        for (var c = 0; c < 4; c++) Edge(0, c, horizontal: true),
        for (var c = 0; c < 4; c++) Edge(2, c, horizontal: true),
        for (var r = 0; r < 2; r++) Edge(r, 0, horizontal: false),
        for (var r = 0; r < 2; r++) Edge(r, 4, horizontal: false),
      };
      final game = MasyuGame.fromClues(clues, loop);
      game.fillFromSolution();

      expect(game.isStraightAt(0, 2), isTrue);
      expect(
        game.brokenClues,
        contains((0, 2)),
        reason: 'the loop runs straight through a black circle',
      );
    });

    test('a black circle needs straight runs on both sides', () {
      // The other half the old check ignored. In a 2×2 loop every cell
      // is a corner, so a black circle turns correctly but its
      // neighbours turn too.
      final clues = List.generate(4, (_) => List.filled(4, Clue.none));
      clues[0][0] = Clue.black;
      final game = MasyuGame.fromClues(clues, _squareLoop());
      game.fillFromSolution();

      expect(game.isStraightAt(0, 0), isFalse, reason: 'it does turn');
      expect(
        game.brokenClues,
        contains((0, 0)),
        reason: 'but both neighbours turn as well',
      );
    });

    test('a circle the loop misses breaks its rule', () {
      final clues = List.generate(4, (_) => List.filled(4, Clue.none));
      clues[3][3] = Clue.white;
      final game = MasyuGame.fromClues(clues, _squareLoop());
      game.fillFromSolution();

      expect(game.brokenClues, contains((3, 3)));
      expect(game.isSolved, isFalse);
    });
  });

  group('generated puzzles', () {
    test('a board is dealt at every level', () {
      for (final difficulty in Difficulty.values) {
        final game = MasyuGame(difficulty: difficulty, random: Random(1));

        expect(game.size, difficulty.size, reason: difficulty.name);
        expect(game.clueCount, greaterThan(0));
        expect(game.isSolved, isFalse);
      }
    });

    test("the generator's loop really is a loop", () {
      // The headline defect: the old one's was a path, so its own
      // reference answer failed its own win check on every board.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = MasyuGame(difficulty: difficulty, random: Random(seed));

          expect(
            game.formsSingleLoop(game.solution),
            isTrue,
            reason: '${difficulty.name} seed $seed',
          );
        }
      }
    });

    test("the win check accepts the generator's own answer", () {
      // Measured at 0 of 200 before.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = MasyuGame(difficulty: difficulty, random: Random(seed));
          game.fillFromSolution();

          expect(
            game.isSolved,
            isTrue,
            reason: '${difficulty.name} seed $seed',
          );
        }
      }
    });

    test('every published clue is satisfied by the loop', () {
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = MasyuGame(difficulty: difficulty, random: Random(seed));

          expect(
            game.solutionIsValid,
            isTrue,
            reason: '${difficulty.name} seed $seed',
          );
        }
      }
    });

    test('loops are not plain rectangles', () {
      // A rectangle has exactly four turns. The first construction I
      // wrote produced nothing else: one shape across 20 seeds.
      for (final difficulty in Difficulty.values) {
        for (var seed = 0; seed < 5; seed++) {
          final game = MasyuGame(difficulty: difficulty, random: Random(seed));
          game.fillFromSolution();

          var turns = 0;
          for (var r = 0; r < game.size; r++) {
            for (var c = 0; c < game.size; c++) {
              if (game.isStraightAt(r, c) == false) turns++;
            }
          }

          expect(
            turns,
            greaterThan(4),
            reason: '${difficulty.name} seed $seed has $turns turns',
          );
        }
      }
    });

    test('boards differ between seeds', () {
      final shapes = <String>{};
      for (var seed = 0; seed < 10; seed++) {
        final game = MasyuGame(
          difficulty: Difficulty.easy,
          random: Random(seed),
        );
        shapes.add((game.solution.map((e) => '$e').toList()..sort()).join(','));
      }

      expect(shapes.length, greaterThan(5));
    });

    test('the same seed gives the same board', () {
      final a = MasyuGame(difficulty: Difficulty.medium, random: Random(2));
      final b = MasyuGame(difficulty: Difficulty.medium, random: Random(2));

      expect(a.solution, b.solution);
      for (var r = 0; r < a.size; r++) {
        for (var c = 0; c < a.size; c++) {
          expect(a.clueAt(r, c), b.clueAt(r, c));
        }
      }
    });

    test('a board does not publish every clue it could', () {
      // Publishing all of them put a circle on every loop cell, which
      // is a tracing exercise rather than a deduction.
      for (final difficulty in Difficulty.values) {
        final game = MasyuGame(difficulty: difficulty, random: Random(3));

        var onLoop = <(int, int)>{};
        for (final edge in game.solution) {
          final (a, b) = edge.ends;
          onLoop.addAll([a, b]);
        }

        expect(
          game.clueCount,
          lessThan(onLoop.length),
          reason: difficulty.name,
        );
      }
    });

    test('both kinds of circle are produced', () {
      var white = 0;
      var black = 0;
      for (var seed = 0; seed < 12; seed++) {
        final game = MasyuGame(
          difficulty: Difficulty.medium,
          random: Random(seed),
        );
        for (var r = 0; r < game.size; r++) {
          for (var c = 0; c < game.size; c++) {
            if (game.clueAt(r, c) == Clue.white) white++;
            if (game.clueAt(r, c) == Clue.black) black++;
          }
        }
      }

      expect(white, greaterThan(0));
      expect(
        black,
        greaterThan(0),
        reason: 'black is scarcer — its rule is stricter — but not absent',
      );
    });

    test('generation stays within its budget', () {
      for (final difficulty in Difficulty.values) {
        final clock = Stopwatch()..start();
        MasyuGame(difficulty: difficulty, random: Random(4));
        clock.stop();

        expect(
          clock.elapsedMilliseconds,
          lessThan(6000),
          reason: difficulty.name,
        );
      }
    });

    test('a loop is found without retries', () {
      // The construction keeps the cycle invariant at every step, so
      // nothing has to be thrown away. Growing a region and taking the
      // ring along its edge failed 500 times out of 500.
      for (final difficulty in Difficulty.values) {
        final game = MasyuGame(difficulty: difficulty, random: Random(5));

        expect(game.loopsRejected, 0, reason: difficulty.name);
      }
    });
  });

  group('drawing', () {
    test('a segment can be drawn and erased', () {
      final game = _blank4();
      const edge = Edge(2, 2, horizontal: true);

      expect(game.toggleEdge(edge), isTrue);
      expect(game.drawn, contains(edge));

      expect(game.toggleEdge(edge), isTrue);
      expect(game.drawn, isNot(contains(edge)));
    });

    test('a segment off the grid is refused', () {
      final game = _blank4();

      expect(game.toggleEdge(const Edge(3, 3, horizontal: true)), isFalse);
      expect(game.toggleEdge(const Edge(3, 3, horizontal: false)), isFalse);
      expect(game.toggleEdge(const Edge(-1, 0, horizontal: true)), isFalse);
    });

    test('moves are counted', () {
      final game = _blank4();

      game.toggleEdge(const Edge(2, 2, horizontal: true));
      game.toggleEdge(const Edge(2, 2, horizontal: false));

      expect(game.moves, 2);
    });

    test('reset erases everything drawn', () {
      final game = _blank4();
      game.toggleEdge(const Edge(2, 2, horizontal: true));

      game.reset();

      expect(game.drawn, isEmpty);
      expect(game.moves, 0);
    });

    test('the grid lists every segment it allows', () {
      final game = _blank4();

      // A 4×4 grid has 4 rows × 3 gaps horizontal, plus 3 × 4 vertical.
      expect(game.allEdges.length, 24);
      for (final edge in game.allEdges) {
        expect(game.isValidEdge(edge), isTrue);
      }
    });
  });

  group('mistakes', () {
    test('three segments at a cell is a branch', () {
      final game = _blank4();
      game.toggleEdge(const Edge(1, 1, horizontal: true));
      game.toggleEdge(const Edge(1, 0, horizontal: true));
      game.toggleEdge(const Edge(1, 1, horizontal: false));

      expect(game.branchingCells, contains((1, 1)));
      expect(game.mistakes, isNotEmpty);
    });

    test('a single segment leaves two loose ends', () {
      final game = _blank4();
      game.toggleEdge(const Edge(1, 1, horizontal: true));

      expect(game.looseEnds, containsAll([(1, 1), (1, 2)]));
    });

    test('the finished loop has no loose ends or branches', () {
      final game = MasyuGame(difficulty: Difficulty.easy, random: Random(6));
      game.fillFromSolution();

      expect(game.looseEnds, isEmpty);
      expect(game.branchingCells, isEmpty);
      expect(game.mistakes, isEmpty);
    });
  });

  group('winning', () {
    test('an empty board is not a win', () {
      for (final difficulty in Difficulty.values) {
        final game = MasyuGame(difficulty: difficulty, random: Random(7));

        expect(game.isSolved, isFalse, reason: difficulty.name);
      }
    });

    test('one segment short is not a win', () {
      final game = MasyuGame(difficulty: Difficulty.easy, random: Random(8));
      game.fillFromSolution();
      expect(game.isSolved, isTrue);

      game.toggleEdge(game.solution.first);

      expect(game.isSolved, isFalse);
    });

    test('a loop that misses a circle is not a win', () {
      final clues = List.generate(4, (_) => List.filled(4, Clue.none));
      clues[3][3] = Clue.black;
      final game = MasyuGame.fromClues(clues, _squareLoop());
      game.fillFromSolution();

      expect(game.formsSingleLoop(game.drawn), isTrue);
      expect(game.isSolved, isFalse, reason: 'the circle is off the loop');
    });

    test('a second valid loop also wins', () {
      // The win is judged by the rules, so any loop satisfying every
      // clue counts — not only the stored one. With no clues at all,
      // any loop on the grid is a legal answer.
      final game = _blank4();

      // A different loop from the stored 2×2: the 2×3 block beside it.
      final other = <Edge>{
        const Edge(2, 1, horizontal: true),
        const Edge(2, 2, horizontal: true),
        const Edge(3, 1, horizontal: true),
        const Edge(3, 2, horizontal: true),
        const Edge(2, 1, horizontal: false),
        const Edge(2, 3, horizontal: false),
      };
      expect(
        game.formsSingleLoop(other),
        isTrue,
        reason: 'the fixture must really be a loop',
      );

      for (final edge in other) {
        game.toggleEdge(edge);
      }

      expect(game.drawn, isNot(equals(game.solution)));
      expect(
        game.isSolved,
        isTrue,
        reason: 'any legal loop wins, not only the stored one',
      );
    });
  });

  group('hints', () {
    test('a hint adds a missing segment of the loop', () {
      final game = MasyuGame(difficulty: Difficulty.easy, random: Random(9));

      final edge = game.revealEdge();

      expect(edge, isNotNull);
      expect(game.drawn, contains(edge));
      expect(game.solution, contains(edge));
    });

    test('hints eventually solve the board', () {
      final game = MasyuGame(difficulty: Difficulty.easy, random: Random(10));

      var guard = 0;
      while (game.revealEdge() != null && guard++ < 400) {}

      expect(game.isSolved, isTrue);
    });

    test('a hint removes a segment that does not belong', () {
      final game = MasyuGame(difficulty: Difficulty.easy, random: Random(11));
      game.fillFromSolution();

      final stray = game.allEdges.firstWhere(
        (edge) => !game.solution.contains(edge),
      );
      game.toggleEdge(stray);

      final removed = game.revealEdge();

      expect(removed, stray);
      expect(game.drawn, isNot(contains(stray)));
    });

    test('a finished board has nothing to reveal', () {
      final game = MasyuGame(difficulty: Difficulty.easy, random: Random(12));
      game.fillFromSolution();

      expect(game.revealEdge(), isNull);
    });
  });

  group('difficulty', () {
    test('each level sets its grid size', () {
      expect(Difficulty.easy.size, 6);
      expect(Difficulty.medium.size, 8);
      expect(Difficulty.hard.size, 10);
    });

    test('changing level deals a board of the new size', () {
      final game = MasyuGame(difficulty: Difficulty.easy, random: Random(13));
      expect(game.size, 6);

      game.setDifficulty(Difficulty.hard);

      expect(game.size, 10);
      expect(game.difficulty, Difficulty.hard);
      expect(game.solutionIsValid, isTrue);
      expect(game.moves, 0);
    });

    test('every level has a label and a size summary', () {
      for (final difficulty in Difficulty.values) {
        expect(difficulty.summary, '${difficulty.size}×${difficulty.size}');
      }
    });
  });

  group('the fixture constructor', () {
    test('a ragged clue grid is rejected', () {
      expect(
        () => MasyuGame.fromClues(const [
          [Clue.none, Clue.none],
          [Clue.none, Clue.none, Clue.none],
        ], const {}),
        throwsArgumentError,
      );
    });

    test('a fixture uses the clues it was given', () {
      final clues = List.generate(4, (_) => List.filled(4, Clue.none));
      clues[1][1] = Clue.black;
      final game = MasyuGame.fromClues(clues, _squareLoop());

      expect(game.size, 4);
      expect(game.clueAt(1, 1), Clue.black);
      expect(game.clueCount, 1);
      expect(game.solution, _squareLoop());
    });
  });
}
