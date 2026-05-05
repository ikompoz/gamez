import 'package:flutter_test/flutter_test.dart';

// --- Re-implemented logic ---

enum GateType { and, or, not, xor, nand }

bool evalGate(GateType type, bool a, [bool b = false]) {
  switch (type) {
    case GateType.and:  return a && b;
    case GateType.or:   return a || b;
    case GateType.not:  return !a;
    case GateType.xor:  return a ^ b;
    case GateType.nand: return !(a && b);
  }
}

class Step {
  final GateType gate;
  final int inA;
  final int inB; // -1 if single-input
  const Step(this.gate, this.inA, this.inB);
}

// Evaluate signals through a list of steps given raw inputs.
List<bool> evaluateCircuit(List<bool> inputs, List<Step> steps) {
  final sigs = List<bool>.from(inputs);
  for (final s in steps) {
    final a = sigs[s.inA];
    final b = s.inB >= 0 ? sigs[s.inB] : false;
    sigs.add(evalGate(s.gate, a, b));
  }
  return sigs;
}

bool circuitOutput(List<bool> inputs, List<Step> steps) =>
    evaluateCircuit(inputs, steps).last;

void main() {
  group('Logic Gates – evalGate AND', () {
    test('false AND false = false', () => expect(evalGate(GateType.and, false, false), false));
    test('true AND false = false',  () => expect(evalGate(GateType.and, true, false), false));
    test('false AND true = false',  () => expect(evalGate(GateType.and, false, true), false));
    test('true AND true = true',    () => expect(evalGate(GateType.and, true, true), true));
  });

  group('Logic Gates – evalGate OR', () {
    test('false OR false = false', () => expect(evalGate(GateType.or, false, false), false));
    test('true OR false = true',   () => expect(evalGate(GateType.or, true, false), true));
    test('false OR true = true',   () => expect(evalGate(GateType.or, false, true), true));
    test('true OR true = true',    () => expect(evalGate(GateType.or, true, true), true));
  });

  group('Logic Gates – evalGate NOT', () {
    test('NOT false = true',  () => expect(evalGate(GateType.not, false), true));
    test('NOT true = false',  () => expect(evalGate(GateType.not, true), false));
  });

  group('Logic Gates – evalGate XOR', () {
    test('false XOR false = false', () => expect(evalGate(GateType.xor, false, false), false));
    test('true XOR false = true',   () => expect(evalGate(GateType.xor, true, false), true));
    test('false XOR true = true',   () => expect(evalGate(GateType.xor, false, true), true));
    test('true XOR true = false',   () => expect(evalGate(GateType.xor, true, true), false));
  });

  group('Logic Gates – evalGate NAND', () {
    test('false NAND false = true', () => expect(evalGate(GateType.nand, false, false), true));
    test('true NAND false = true',  () => expect(evalGate(GateType.nand, true, false), true));
    test('true NAND true = false',  () => expect(evalGate(GateType.nand, true, true), false));
  });

  group('Logic Gates – evaluateCircuit single step', () {
    // A AND B: inputs[0] AND inputs[1]
    final andStep = [Step(GateType.and, 0, 1)];

    test('A=1,B=1 AND → signals has 3 entries, last=true', () {
      final sigs = evaluateCircuit([true, true], andStep);
      expect(sigs.length, 3);
      expect(sigs.last, true);
    });

    test('A=1,B=0 AND → last=false', () {
      expect(circuitOutput([true, false], andStep), false);
    });

    // NOT A: single-input gate
    final notStep = [Step(GateType.not, 0, -1)];

    test('NOT true → false', () {
      expect(circuitOutput([true, false], notStep), false);
    });

    test('NOT false → true', () {
      expect(circuitOutput([false, false], notStep), true);
    });
  });

  group('Logic Gates – evaluateCircuit multi-step (A AND B) OR C', () {
    // steps: AND(0,1) → sig[3], OR(3,2) → sig[4]
    final steps = [
      Step(GateType.and, 0, 1),
      Step(GateType.or, 3, 2),
    ];

    test('A=1,B=1,C=0 → true', () {
      expect(circuitOutput([true, true, false], steps), true);
    });

    test('A=0,B=1,C=1 → true', () {
      expect(circuitOutput([false, true, true], steps), true);
    });

    test('A=0,B=0,C=0 → false', () {
      expect(circuitOutput([false, false, false], steps), false);
    });

    test('A=1,B=0,C=0 → false', () {
      expect(circuitOutput([true, false, false], steps), false);
    });
  });

  group('Logic Gates – evaluateCircuit NOT A XOR B', () {
    // steps: NOT(0,-1) → sig[2], XOR(2,1) → sig[3]
    final steps = [
      Step(GateType.not, 0, -1),
      Step(GateType.xor, 2, 1),
    ];

    test('A=0,B=0 → NOT(0)=1, XOR(1,0)=1 → true', () {
      expect(circuitOutput([false, false], steps), true);
    });

    test('A=1,B=0 → NOT(1)=0, XOR(0,0)=0 → false', () {
      expect(circuitOutput([true, false], steps), false);
    });

    test('A=1,B=1 → NOT(1)=0, XOR(0,1)=1 → true', () {
      expect(circuitOutput([true, true], steps), true);
    });

    test('A=0,B=1 → NOT(0)=1, XOR(1,1)=0 → false', () {
      expect(circuitOutput([false, true], steps), false);
    });
  });
}
