// Tests for Logic Gates — exercises the REAL implementation from
// package:gamez. See docs/PRODUCTION_PLAN.md §2.1.
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gamez/games/game_33_logic_gates/logic.dart';

/// What each shipped circuit is supposed to compute.
///
/// Written from the titles rather than the wiring, so a circuit whose gates
/// do not match its own label is caught.
final Map<String, bool Function(List<bool>)> _expected = {
  'A AND B': (i) => i[0] && i[1],
  'A OR B': (i) => i[0] || i[1],
  'NOT A': (i) => !i[0],
  'A XOR B': (i) => i[0] != i[1],
  'A NAND B': (i) => !(i[0] && i[1]),
  '(A AND B) OR C': (i) => (i[0] && i[1]) || i[2],
  'A AND (B OR C)': (i) => i[0] && (i[1] || i[2]),
  '(NOT A) XOR B': (i) => (!i[0]) != i[1],
  '(A XOR B) AND (NOT C)': (i) => (i[0] != i[1]) && !i[2],
  '(A NAND B) NOR (B AND C)': (i) => !(!(i[0] && i[1]) || (i[1] && i[2])),
  '(A AND B) XOR (A AND C)': (i) => (i[0] && i[1]) != (i[0] && i[2]),
  '(A AND B) OR (B AND C) OR (A AND C)': (i) =>
      [i[0], i[1], i[2]].where((v) => v).length >= 2,
};

void main() {
  group('gates', () {
    test('AND is true only when both inputs are', () {
      expect(GateType.and.apply(true, true), isTrue);
      expect(GateType.and.apply(true, false), isFalse);
      expect(GateType.and.apply(false, false), isFalse);
    });

    test('OR is true when either input is', () {
      expect(GateType.or.apply(false, false), isFalse);
      expect(GateType.or.apply(true, false), isTrue);
      expect(GateType.or.apply(true, true), isTrue);
    });

    test('NOT inverts and ignores the second input', () {
      expect(GateType.not.apply(true), isFalse);
      expect(GateType.not.apply(false), isTrue);
      expect(
        GateType.not.apply(false, true),
        isTrue,
        reason: 'the second input must not change a NOT',
      );
    });

    test('XOR is true when the inputs differ', () {
      expect(GateType.xor.apply(true, false), isTrue);
      expect(GateType.xor.apply(false, true), isTrue);
      expect(GateType.xor.apply(true, true), isFalse);
      expect(GateType.xor.apply(false, false), isFalse);
    });

    test('NAND is the inverse of AND', () {
      for (final a in [true, false]) {
        for (final b in [true, false]) {
          expect(
            GateType.nand.apply(a, b),
            !GateType.and.apply(a, b),
            reason: '$a, $b',
          );
        }
      }
    });

    test('NOR is the inverse of OR', () {
      for (final a in [true, false]) {
        for (final b in [true, false]) {
          expect(
            GateType.nor.apply(a, b),
            !GateType.or.apply(a, b),
            reason: '$a, $b',
          );
        }
      }
    });

    test('arity distinguishes one-input gates', () {
      expect(GateType.not.arity, 1);
      expect(GateType.and.arity, 2);
    });
  });

  group('circuit data', () {
    test('there are at least ten circuits', () {
      // The spec asks for ten levels; the game shipped eight.
      expect(kCircuits.length, greaterThanOrEqualTo(10));
    });

    test('every circuit computes what its title says', () {
      // The wiring and the label are written separately, so this is the
      // check that keeps them honest.
      for (final circuit in kCircuits) {
        final want = _expected[circuit.title];
        expect(
          want,
          isNotNull,
          reason: 'no expectation written for "${circuit.title}"',
        );

        for (final (inputs, got) in circuit.truthTable) {
          expect(got, want!(inputs), reason: '${circuit.title} at $inputs');
        }
      }
    });

    test('no circuit ignores its inputs', () {
      // A circuit with a constant output asks nothing of the player.
      for (final circuit in kCircuits) {
        expect(circuit.isConstant, isFalse, reason: circuit.title);
      }
    });

    test('every gate reads a signal that already exists', () {
      // Signals are numbered in order, so a gate reading a later index
      // would be a cycle — and would crash on evaluation.
      for (final circuit in kCircuits) {
        for (var i = 0; i < circuit.steps.length; i++) {
          final step = circuit.steps[i];
          final available = circuit.inputCount + i;

          expect(
            step.inputA,
            lessThan(available),
            reason: '${circuit.title}: step $i reads ahead',
          );
          expect(
            step.inputA,
            greaterThanOrEqualTo(0),
            reason: '${circuit.title}: step $i',
          );

          if (step.inputB >= 0) {
            expect(
              step.inputB,
              lessThan(available),
              reason: '${circuit.title}: step $i reads ahead',
            );
          }
        }
      }
    });

    test('one-input gates leave the second wire unconnected', () {
      for (final circuit in kCircuits) {
        for (final step in circuit.steps) {
          if (step.gate.arity == 1) {
            expect(
              step.inputB,
              -1,
              reason: '${circuit.title}: a NOT with two inputs',
            );
          } else {
            expect(
              step.inputB,
              greaterThanOrEqualTo(0),
              reason: '${circuit.title}: a two-input gate with one wire',
            );
          }
        }
      }
    });

    test('circuits get deeper through the set', () {
      // The spec asks for increasing depth, so the last circuit must be
      // deeper than the first.
      expect(kCircuits.last.depth, greaterThan(kCircuits.first.depth));
    });

    test('the set reaches depth three', () {
      expect(
        kCircuits.map((c) => c.depth).reduce((a, b) => a > b ? a : b),
        greaterThanOrEqualTo(3),
      );
    });

    test('titles are distinct', () {
      final titles = kCircuits.map((c) => c.title).toSet();
      expect(titles, hasLength(kCircuits.length));
    });

    test('every circuit has a hint of its own', () {
      final hints = kCircuits.map((c) => c.hint).toSet();
      expect(hints, hasLength(kCircuits.length));
      expect(hints, isNot(contains(CircuitHint.random)));
    });

    test('inputs are named A onward', () {
      expect(kCircuits.first.inputNames, ['A', 'B']);
      expect(kCircuits.firstWhere((c) => c.inputCount == 3).inputNames, [
        'A',
        'B',
        'C',
      ]);
    });
  });

  group('evaluating', () {
    test('the truth table covers every input combination', () {
      for (final circuit in kCircuits) {
        expect(
          circuit.truthTable,
          hasLength(1 << circuit.inputCount),
          reason: circuit.title,
        );
      }
    });

    test('evaluate returns every signal', () {
      final circuit = kCircuits.firstWhere((c) => c.steps.length > 1);
      final signals = circuit.evaluate(
        List<bool>.filled(circuit.inputCount, true),
      );

      expect(signals, hasLength(circuit.inputCount + circuit.steps.length));
    });

    test('the output is the last signal', () {
      final circuit = kCircuits.first;
      const inputs = [true, true];

      expect(circuit.output(inputs), circuit.evaluate(inputs).last);
    });

    test('depth counts the longest gate chain', () {
      // One gate is depth 1; a gate reading another gate is depth 2.
      expect(kCircuits.first.depth, 1);
      expect(kCircuits.firstWhere((c) => c.title == '(A AND B) OR C').depth, 2);
    });
  });

  group('playing', () {
    test('switches start off', () {
      final game = LogicGatesGame.atIndex(0);

      expect(game.inputs, everyElement(isFalse));
      expect(game.isRevealed, isFalse);
      expect(game.guess, isNull);
    });

    test('toggling flips a switch', () {
      final game = LogicGatesGame.atIndex(0);

      expect(game.toggleInput(0), isTrue);
      expect(game.inputs[0], isTrue);

      game.toggleInput(0);
      expect(game.inputs[0], isFalse);
    });

    test('out-of-range switches are refused', () {
      final game = LogicGatesGame.atIndex(0);

      expect(game.toggleInput(-1), isFalse);
      expect(game.toggleInput(99), isFalse);
    });

    test('the expected output follows the switches', () {
      // The first circuit is A AND B.
      final game = LogicGatesGame.atIndex(0);

      expect(game.expectedOutput, isFalse);

      game.setInput(0, true);
      game.setInput(1, true);

      expect(game.expectedOutput, isTrue);
    });

    test('answering correctly scores', () {
      final game = LogicGatesGame.atIndex(0);
      final answer = game.expectedOutput;

      expect(game.answer(answer), isTrue);

      expect(game.isRevealed, isTrue);
      expect(game.wasCorrect, isTrue);
      expect(game.correct, 1);
      expect(game.attempts, 1);
    });

    test('answering wrongly counts the attempt but not the point', () {
      final game = LogicGatesGame.atIndex(0);

      game.answer(!game.expectedOutput);

      expect(game.wasCorrect, isFalse);
      expect(game.correct, 0);
      expect(game.attempts, 1);
    });

    test('answering twice is refused', () {
      // Otherwise a wrong guess could be corrected into a point.
      final game = LogicGatesGame.atIndex(0);

      game.answer(!game.expectedOutput);

      expect(game.answer(game.expectedOutput), isFalse);
      expect(game.correct, 0);
      expect(game.attempts, 1);
    });

    test('switches lock once the answer shows', () {
      // Otherwise the question could be changed after seeing it.
      final game = LogicGatesGame.atIndex(0);
      game.answer(true);

      expect(game.toggleInput(0), isFalse);
      expect(game.setInput(0, true), isFalse);
      expect(game.inputs[0], isFalse);
    });

    test('reset clears the answer but keeps the score', () {
      final game = LogicGatesGame.atIndex(0);
      game.answer(game.expectedOutput);

      game.reset();

      expect(game.isRevealed, isFalse);
      expect(game.guess, isNull);
      expect(game.correct, 1, reason: 'the attempt already counted');
      expect(game.attempts, 1);
    });

    test('resetAll clears the switches too', () {
      final game = LogicGatesGame.atIndex(0);
      game.setInput(0, true);
      game.answer(true);

      game.resetAll();

      expect(game.inputs, everyElement(isFalse));
      expect(game.isRevealed, isFalse);
    });

    test('newGame forgets the score', () {
      final game = LogicGatesGame.atIndex(0);
      game.answer(game.expectedOutput);

      game.newGame();

      expect(game.correct, 0);
      expect(game.attempts, 0);
      expect(game.isRevealed, isFalse);
    });

    test('signals can be read per gate', () {
      final circuit = kCircuits.firstWhere((c) => c.title == '(A AND B) OR C');
      final game = LogicGatesGame(circuit: circuit);

      game.setInput(0, true);
      game.setInput(1, true);

      // W1 = A AND B = true; OUT = W1 OR C = true.
      expect(game.signalForStep(0), isTrue);
      expect(game.signalForStep(1), isTrue);
    });

    test('inputs cannot be modified through the getter', () {
      final game = LogicGatesGame.atIndex(0);

      expect(() => game.inputs[0] = true, throwsUnsupportedError);
    });
  });

  group('choosing a circuit', () {
    test('atIndex wraps out-of-range values', () {
      final game = LogicGatesGame.atIndex(kCircuits.length);

      expect(game.circuit.title, kCircuits.first.title);
    });

    test('each index gives its circuit', () {
      for (var i = 0; i < kCircuits.length; i++) {
        expect(LogicGatesGame.atIndex(i).circuit.title, kCircuits[i].title);
      }
    });

    test('the switch count matches the circuit', () {
      for (var i = 0; i < kCircuits.length; i++) {
        final game = LogicGatesGame.atIndex(i);
        expect(
          game.inputs,
          hasLength(game.circuit.inputCount),
          reason: game.circuit.title,
        );
      }
    });
  });

  group('dealing inputs', () {
    test('a deal is never the same as the one before', () {
      final game = LogicGatesGame(circuit: kCircuits[3], random: Random(1));
      var before = game.inputs;
      for (var k = 0; k < 50; k++) {
        game.deal();
        expect(game.inputs, isNot(before));
        before = game.inputs;
      }
    });

    test('a deal clears the last answer', () {
      final game = LogicGatesGame(random: Random(2))..deal();
      game.answer(true);

      game.deal();
      expect(game.isRevealed, isFalse);
      expect(game.guess, isNull);
    });

    test('the same seed deals the same inputs', () {
      final a = LogicGatesGame(circuit: kCircuits[5], random: Random(3))
        ..deal();
      final b = LogicGatesGame(circuit: kCircuits[5], random: Random(3))
        ..deal();
      expect(a.inputs, b.inputs);
    });
  });

  group('generated circuits', () {
    test('are deep enough, never constant, and use every input', () {
      final r = Random(4);
      for (var t = 0; t < 100; t++) {
        final c = makeCircuit(r);
        expect(c.inputCount, 3);
        expect(c.steps.length, 5);
        expect(c.depth, greaterThanOrEqualTo(3));
        expect(c.isConstant, isFalse);
        expect(c.everyInputMatters, isTrue);
        expect(c.steps.last.name, 'OUT');
        for (var g = 0; g < c.steps.length; g++) {
          final step = c.steps[g];
          expect(step.inputA, lessThan(c.inputCount + g));
          expect(step.inputB, lessThan(c.inputCount + g));
          if (step.gate.arity == 2) expect(step.inputB, isNot(step.inputA));
        }
      }
    });

    test('vary', () {
      final r = Random(5);
      final seen = {
        for (var t = 0; t < 30; t++)
          makeCircuit(
            r,
          ).steps.map((s) => '${s.gate.name}${s.inputA}${s.inputB}').join(),
      };
      expect(seen.length, 30);
    });

    test('a dead input is spotted', () {
      // OUT = A AND B; C goes nowhere.
      const c = Circuit(
        title: 't',
        inputCount: 3,
        steps: [
          GateStep(gate: GateType.and, inputA: 0, inputB: 1, name: 'OUT'),
        ],
        hint: CircuitHint.random,
      );
      expect(c.everyInputMatters, isFalse);
      // Only NOT A has a decoy, on purpose: its hint says B is not
      // connected.
      expect(
        [
          for (final k in kCircuits)
            if (!k.everyInputMatters) k.title,
        ],
        ['NOT A'],
      );
    });
  });
}
