// Tests for Slitherlink — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_26_slitherlink/logic.dart';

/// Parses `h_0_1` / `v_2_3` into an [Edge].
Edge _edge(String token) {
  final parts = token.split('_');
  final kind = parts[0] == 'h' ? EdgeKind.horizontal : EdgeKind.vertical;
  return Edge(kind, (int.parse(parts[1]), int.parse(parts[2])));
}

/// The simplest possible loop: the border of a single cell.
SlitherlinkGame _unitLoopBoard() => SlitherlinkGame.fromClues(
  boardSize: 2,
  clues: const [
    [4, null],
    [null, null],
  ],
  solution: {_edge('h_0_0'), _edge('h_1_0'), _edge('v_0_0'), _edge('v_0_1')},
);

void main() {
  group('the shipped puzzle was broken', () {
    test('its stored answer was not even a loop', () {
      // The game hardcoded this 4x4 with a solution beneath it. That answer
      // violated seven of the eight clues and left twelve dots with one or
      // three lines, so it was not a closed loop at all. Nothing in the
      // game checked either rule -- the win test compared the player's
      // edges against this set directly.
      final shipped = SlitherlinkGame.fromClues(
        boardSize: 4,
        clues: const [
          [3, null, 2, null],
          [null, 2, null, 3],
          [2, null, 1, null],
          [null, 3, null, 2],
        ],
        solution: {
          for (final token in [
            'h_0_0',
            'h_0_1',
            'h_0_2',
            'h_0_3',
            'v_0_4',
            'h_1_3',
            'v_1_0',
            'v_1_4',
            'h_2_0',
            'v_2_0',
            'v_2_2',
            'v_2_4',
            'h_3_0',
            'h_3_2',
            'v_3_0',
            'v_3_2',
            'v_3_4',
            'h_4_0',
            'h_4_1',
            'h_4_2',
            'h_4_3',
          ])
            _edge(token),
        },
      );

      shipped.revealSolution();
      final violations = shipped.violations();

      expect(
        violations,
        contains(SlitherViolation.wrongClue),
        reason: 'the shipped answer breaks its own clues',
      );
      expect(
        violations.contains(SlitherViolation.looseEnd) ||
            violations.contains(SlitherViolation.branch),
        isTrue,
        reason: 'dots had one or three lines, so it was not a loop',
      );
      expect(shipped.isSolved, isFalse);
    });
  });

  group('rules', () {
    test('a single-cell loop satisfying its clue is solved', () {
      final game = _unitLoopBoard();

      game.revealSolution();

      expect(game.violations(), isEmpty);
      expect(game.isSolved, isTrue);
    });

    test('an empty board is not solved', () {
      final game = _unitLoopBoard();

      expect(game.violations(), contains(SlitherViolation.empty));
      expect(game.isSolved, isFalse);
    });

    test('a wrong clue count is a violation', () {
      final game = _unitLoopBoard();
      game.revealSolution();

      // Erase one side: the clue of 4 can no longer be met.
      game.setMark(_edge('h_0_0'), EdgeMark.none);

      expect(game.violations(), contains(SlitherViolation.wrongClue));
    });

    test('a loose end is a violation', () {
      final game = SlitherlinkGame.fromClues(
        boardSize: 2,
        clues: const [
          [null, null],
          [null, null],
        ],
      );

      // One lone edge: both its dots have degree 1.
      game.setMark(_edge('h_0_0'), EdgeMark.line);

      expect(game.violations(), contains(SlitherViolation.looseEnd));
    });

    test('a branching dot is a violation', () {
      final game = SlitherlinkGame.fromClues(
        boardSize: 2,
        clues: const [
          [null, null],
          [null, null],
        ],
      );

      // Three edges meeting at dot (1,1).
      game.setMark(_edge('h_1_0'), EdgeMark.line);
      game.setMark(_edge('h_1_1'), EdgeMark.line);
      game.setMark(_edge('v_1_1'), EdgeMark.line);

      expect(game.violations(), contains(SlitherViolation.branch));
    });

    test('two separate loops are a violation', () {
      final game = SlitherlinkGame.fromClues(
        boardSize: 3,
        clues: const [
          [null, null, null],
          [null, null, null],
          [null, null, null],
        ],
      );

      for (final token in [
        'h_0_0', 'h_1_0', 'v_0_0', 'v_0_1', // ring around (0,0)
        'h_2_2', 'h_3_2', 'v_2_2', 'v_2_3', // ring around (2,2)
      ]) {
        game.setMark(_edge(token), EdgeMark.line);
      }

      expect(game.violations(), contains(SlitherViolation.multipleLoops));
    });

    test('a cell with no clue constrains nothing', () {
      final game = SlitherlinkGame.fromClues(
        boardSize: 2,
        clues: const [
          [null, null],
          [null, null],
        ],
        solution: {
          _edge('h_0_0'),
          _edge('h_1_0'),
          _edge('v_0_0'),
          _edge('v_0_1'),
        },
      );

      game.revealSolution();

      expect(game.isSolved, isTrue);
    });
  });

  group('edges', () {
    test('an edge knows both its dots', () {
      expect(const Edge(EdgeKind.horizontal, (1, 2)).to, (1, 3));
      expect(const Edge(EdgeKind.vertical, (1, 2)).to, (2, 2));
    });

    test('equal edges compare equal', () {
      expect(
        const Edge(EdgeKind.horizontal, (1, 2)),
        const Edge(EdgeKind.horizontal, (1, 2)),
      );
      expect(
        const Edge(EdgeKind.horizontal, (1, 2)),
        isNot(const Edge(EdgeKind.vertical, (1, 2))),
      );
    });

    test('the lattice has the right number of edges', () {
      final game = SlitherlinkGame(random: Random(1));
      final n = game.size;

      // (n+1) rows of n horizontal, plus n rows of (n+1) vertical.
      expect(game.allEdges, hasLength(2 * n * (n + 1)));
    });

    test('sidesOf names the four sides of a cell', () {
      final game = SlitherlinkGame(random: Random(1));

      expect(game.sidesOf(1, 1), const [
        Edge(EdgeKind.horizontal, (1, 1)),
        Edge(EdgeKind.horizontal, (2, 1)),
        Edge(EdgeKind.vertical, (1, 1)),
        Edge(EdgeKind.vertical, (1, 2)),
      ]);
    });

    test('off-lattice edges are refused', () {
      final game = SlitherlinkGame(random: Random(1));
      final n = game.size;

      expect(
        game.setMark(const Edge(EdgeKind.horizontal, (-1, 0)), EdgeMark.line),
        isFalse,
      );
      // A horizontal edge cannot start in the last column: it would run off.
      expect(
        game.setMark(Edge(EdgeKind.horizontal, (0, n)), EdgeMark.line),
        isFalse,
      );
      // A vertical edge cannot start in the last row.
      expect(
        game.setMark(Edge(EdgeKind.vertical, (n, 0)), EdgeMark.line),
        isFalse,
      );
    });
  });

  group('generation', () {
    test('deals a board at every level', () {
      for (final level in SlitherLevel.values) {
        final game = SlitherlinkGame(level: level, random: Random(1));

        expect(game.size, level.size, reason: level.name);
        expect(game.solution, isNotEmpty, reason: level.name);
      }
    });

    test('every dealt board has exactly one solution', () {
      // A Slitherlink with two answers cannot be deduced, only guessed at.
      for (final level in SlitherLevel.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = SlitherlinkGame(level: level, random: Random(seed));

          expect(
            game.countSolutions(limit: 3),
            1,
            reason: '${level.name} seed $seed is ambiguous',
          );
        }
      }
    });

    test('the stored answer is a legal loop', () {
      // The defect that shipped: an answer that was not a loop and broke
      // its own clues.
      for (final level in SlitherLevel.values) {
        for (var seed = 0; seed < 8; seed++) {
          final game = SlitherlinkGame(level: level, random: Random(seed));
          game.revealSolution();

          expect(
            game.isSolved,
            isTrue,
            reason: '${level.name} seed $seed: stored answer is illegal',
          );
        }
      }
    });

    test('every dot on the answer has exactly two lines', () {
      for (final level in SlitherLevel.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = SlitherlinkGame(level: level, random: Random(seed));

          final degree = <Dot, int>{};
          for (final edge in game.solution) {
            degree[edge.from] = (degree[edge.from] ?? 0) + 1;
            degree[edge.to] = (degree[edge.to] ?? 0) + 1;
          }

          expect(
            degree.values.every((d) => d == 2),
            isTrue,
            reason: '${level.name} seed $seed: the answer branches',
          );
        }
      }
    });

    test('every clue matches the answer', () {
      for (final level in SlitherLevel.values) {
        for (var seed = 0; seed < 6; seed++) {
          final game = SlitherlinkGame(level: level, random: Random(seed));

          for (var r = 0; r < game.size; r++) {
            for (var c = 0; c < game.size; c++) {
              final clue = game.clueAt(r, c);
              if (clue == null) continue;

              final drawn = game
                  .sidesOf(r, c)
                  .where(game.solution.contains)
                  .length;
              expect(
                drawn,
                clue,
                reason: '${level.name} seed $seed: clue at ($r,$c)',
              );
            }
          }
        }
      }
    });

    test('clues are in range', () {
      for (final level in SlitherLevel.values) {
        final game = SlitherlinkGame(level: level, random: Random(2));

        for (final row in game.clues) {
          for (final clue in row) {
            if (clue == null) continue;
            expect(clue, inInclusiveRange(0, 4), reason: level.name);
          }
        }
      }
    });

    test('boards are not fully clued', () {
      // A number in every cell makes the puzzle trivial; the interest is in
      // what is left out.
      for (final level in SlitherLevel.values) {
        var blanks = 0;
        for (var seed = 0; seed < 4; seed++) {
          final game = SlitherlinkGame(level: level, random: Random(seed));
          for (final row in game.clues) {
            blanks += row.where((c) => c == null).length;
          }
        }

        expect(blanks, greaterThan(0), reason: level.name);
      }
    });

    test('a dealt board starts empty', () {
      final game = SlitherlinkGame(random: Random(1));

      expect(game.drawnCount, 0);
      expect(game.isSolved, isFalse);
    });

    test('is deterministic for a given seed', () {
      expect(
        SlitherlinkGame(random: Random(5)).clues.toString(),
        SlitherlinkGame(random: Random(5)).clues.toString(),
      );
    });

    test('different seeds deal different boards', () {
      final seen = <String>{};
      for (var seed = 0; seed < 10; seed++) {
        seen.add(SlitherlinkGame(random: Random(seed)).clues.toString());
      }

      expect(seen.length, greaterThan(5));
    });

    test('clues cannot be modified through the getter', () {
      final game = SlitherlinkGame(random: Random(1));

      expect(() => game.clues[0][0] = 9, throwsUnsupportedError);
    });
  });

  group('marking', () {
    test('cycling steps none, line, cross, none', () {
      final game = SlitherlinkGame(random: Random(1));
      final edge = game.allEdges.first;

      expect(game.markAt(edge), EdgeMark.none);
      game.cycle(edge);
      expect(game.markAt(edge), EdgeMark.line);
      game.cycle(edge);
      expect(game.markAt(edge), EdgeMark.cross);
      game.cycle(edge);
      expect(game.markAt(edge), EdgeMark.none);
    });

    test('a crossed edge is not drawn', () {
      // Crossing is a note to self, not part of the loop.
      final game = SlitherlinkGame(random: Random(1));
      final edge = game.allEdges.first;

      game.setMark(edge, EdgeMark.cross);

      expect(game.drawnEdges, isEmpty);
      expect(game.drawnCount, 0);
    });

    test('drawnSidesOf counts a cell', () {
      final game = _unitLoopBoard();
      game.revealSolution();

      expect(game.drawnSidesOf(0, 0), 4);
      expect(game.drawnSidesOf(1, 1), 0);
    });

    test('clear removes every mark', () {
      final game = SlitherlinkGame(random: Random(1));
      game.revealSolution();

      game.clear();

      expect(game.drawnCount, 0);
    });
  });

  group('clue feedback', () {
    test('a satisfied clue reports as satisfied', () {
      final game = _unitLoopBoard();
      game.revealSolution();

      expect(game.isClueSatisfied(0, 0), isTrue);
      expect(game.isClueBroken(0, 0), isFalse);
    });

    test('too many lines breaks a clue', () {
      final game = SlitherlinkGame.fromClues(
        boardSize: 2,
        clues: const [
          [1, null],
          [null, null],
        ],
      );

      game.setMark(_edge('h_0_0'), EdgeMark.line);
      game.setMark(_edge('h_1_0'), EdgeMark.line);

      expect(game.isClueBroken(0, 0), isTrue);
    });

    test('crossing out too many edges breaks a clue', () {
      // Three of four sides ruled out cannot deliver a 2.
      final game = SlitherlinkGame.fromClues(
        boardSize: 2,
        clues: const [
          [2, null],
          [null, null],
        ],
      );

      game.setMark(_edge('h_0_0'), EdgeMark.cross);
      game.setMark(_edge('h_1_0'), EdgeMark.cross);
      game.setMark(_edge('v_0_0'), EdgeMark.cross);

      expect(game.isClueBroken(0, 0), isTrue);
    });

    test('a cell with no clue is never broken', () {
      final game = SlitherlinkGame.fromClues(
        boardSize: 2,
        clues: const [
          [null, null],
          [null, null],
        ],
      );

      expect(game.isClueBroken(0, 0), isFalse);
      expect(game.isClueSatisfied(0, 0), isTrue);
    });
  });

  group('hints', () {
    test('a hint draws part of the answer', () {
      final game = SlitherlinkGame(random: Random(1));

      expect(game.applyHint(), isTrue);
      expect(game.drawnCount, 1);
    });

    test('repeated hints solve the board', () {
      for (final level in SlitherLevel.values) {
        final game = SlitherlinkGame(level: level, random: Random(1));

        var guard = 0;
        while (game.applyHint() && guard++ < 300) {}

        expect(game.isSolved, isTrue, reason: level.name);
        expect(game.hint(), isNull, reason: level.name);
      }
    });

    test('a hint removes an edge drawn in error', () {
      final game = SlitherlinkGame(random: Random(1));
      game.revealSolution();

      // Draw something that is not part of the answer.
      final stray = game.allEdges.firstWhere((e) => !game.solution.contains(e));
      game.setMark(stray, EdgeMark.line);

      expect(game.hint(), stray);
      game.applyHint();
      expect(game.markAt(stray), isNot(EdgeMark.line));
    });

    test('revealSolution finishes the board', () {
      final game = SlitherlinkGame(random: Random(3));

      game.revealSolution();

      expect(game.isSolved, isTrue);
      expect(game.drawnCount, game.requiredCount);
    });
  });

  group('restarting', () {
    test('newGame clears the drawing', () {
      final game = SlitherlinkGame(random: Random(1));
      game.revealSolution();

      game.newGame();

      expect(game.drawnCount, 0);
      expect(game.isSolved, isFalse);
    });

    test('newGame deals a fresh board', () {
      final game = SlitherlinkGame(random: Random(1));
      final seen = <String>{game.clues.toString()};

      for (var i = 0; i < 6; i++) {
        game.newGame();
        seen.add(game.clues.toString());
      }

      expect(seen.length, greaterThan(3));
    });
  });
}
