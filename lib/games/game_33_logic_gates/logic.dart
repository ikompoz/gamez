/// Pure Logic Gates logic — no Flutter dependencies.
///
/// Each round deals the input bits; the player traces the circuit and
/// predicts the output. (The version before let the player set the bits,
/// so they could always pick easy ones.) After the hand-made circuits
/// comes an endless level of generated ones.
library;

import 'dart:math';

/// The wire that carries a circuit's answer. Wire and gate names are
/// notation, the same in every language.
const kOutputWire = 'OUT'; // l10n-ignore

/// The kinds of gate a circuit can use.
enum GateType {
  and(label: 'AND', arity: 2), // l10n-ignore
  or(label: 'OR', arity: 2), // l10n-ignore
  not(label: 'NOT', arity: 1), // l10n-ignore
  xor(label: 'XOR', arity: 2), // l10n-ignore
  nand(label: 'NAND', arity: 2), // l10n-ignore
  nor(label: 'NOR', arity: 2); // l10n-ignore

  /// How the gate is written on screen.
  final String label;

  /// How many inputs the gate takes.
  final int arity;

  const GateType({required this.label, required this.arity});

  /// Applies the gate. [b] is ignored by one-input gates.
  bool apply(bool a, [bool b = false]) => switch (this) {
    GateType.and => a && b,
    GateType.or => a || b,
    GateType.not => !a,
    GateType.xor => a != b,
    GateType.nand => !(a && b),
    GateType.nor => !(a || b),
  };
}

/// One gate in a circuit, wired to earlier signals.
///
/// Signals are numbered: 0 to `inputCount - 1` are the circuit's inputs,
/// and each gate appends its result as the next signal. So a gate can only
/// read signals that already exist, which makes a circuit acyclic by
/// construction.
class GateStep {
  final GateType gate;

  /// Signal index feeding the first input.
  final int inputA;

  /// Signal index feeding the second input; -1 for a one-input gate.
  final int inputB;

  /// Label shown on the wire this gate produces.
  final String name;

  const GateStep({
    required this.gate,
    required this.inputA,
    required this.name,
    this.inputB = -1,
  });
}

/// A circuit that the screen calls by a name rather than its formula.
enum CircuitName { halfAdder, majority, random }

/// The nudge a circuit gives on request; the screen words it.
enum CircuitHint {
  and,
  or,
  not,
  xor,
  nand,
  andThenOr,
  orThenAnd,
  notThenXor,
  xorAndNotC,
  nor,
  halfAdder,
  majority,
  random,
}

/// A circuit puzzle: given the inputs, work out the output bit.
class Circuit {
  /// The circuit as a formula, e.g. `(A AND B) OR C`. Gate names are
  /// notation and read the same in every language.
  final String title;

  /// Set when the screen heads the circuit with a name of its own.
  final CircuitName? name;

  /// How many input switches the circuit has.
  final int inputCount;

  final List<GateStep> steps;

  /// A nudge shown on request.
  final CircuitHint hint;

  const Circuit({
    required this.title,
    required this.inputCount,
    required this.steps,
    required this.hint,
    this.name,
  });

  /// Names of the input switches: A, B, C…
  List<String> get inputNames => [
    for (var i = 0; i < inputCount; i++)
      String.fromCharCode('A'.codeUnitAt(0) + i),
  ];

  /// How many gates deep the circuit is.
  ///
  /// The spec asks for levels of increasing depth, so this is what orders
  /// the set.
  int get depth {
    final depths = List<int>.filled(inputCount + steps.length, 0);

    for (var i = 0; i < steps.length; i++) {
      final step = steps[i];
      final a = depths[step.inputA];
      final b = step.inputB >= 0 ? depths[step.inputB] : 0;
      depths[inputCount + i] = (a > b ? a : b) + 1;
    }

    return depths.isEmpty ? 0 : depths.last;
  }

  /// Every signal in the circuit for the given [inputs].
  ///
  /// The first [inputCount] entries are the inputs themselves; the rest are
  /// each gate's output in order.
  List<bool> evaluate(List<bool> inputs) {
    final signals = List<bool>.from(inputs);

    for (final step in steps) {
      final a = signals[step.inputA];
      final b = step.inputB >= 0 ? signals[step.inputB] : false;
      signals.add(step.gate.apply(a, b));
    }
    return signals;
  }

  /// The circuit's final output for [inputs].
  bool output(List<bool> inputs) => evaluate(inputs).last;

  /// The full truth table, as (inputs, output) rows in counting order.
  List<(List<bool>, bool)> get truthTable {
    final rows = <(List<bool>, bool)>[];

    for (var mask = 0; mask < (1 << inputCount); mask++) {
      final inputs = [
        for (var i = 0; i < inputCount; i++)
          (mask >> (inputCount - 1 - i)) & 1 == 1,
      ];
      rows.add((inputs, output(inputs)));
    }
    return rows;
  }

  /// Whether every input can change the output for some setting of the
  /// others — a circuit with a dead input asks less than it seems to.
  bool get everyInputMatters {
    for (var i = 0; i < inputCount; i++) {
      var matters = false;
      for (final (inputs, out) in truthTable) {
        final flipped = List.of(inputs)..[i] = !inputs[i];
        if (output(flipped) != out) {
          matters = true;
          break;
        }
      }
      if (!matters) return false;
    }
    return true;
  }

  /// True when the circuit's output does not depend on its inputs at all.
  ///
  /// Such a puzzle asks nothing of the player, so the tests reject it.
  bool get isConstant {
    final table = truthTable;
    return table.every((row) => row.$2 == table.first.$2);
  }
}

/// A round of the game: predict the output for the switches as set.
class LogicGatesGame {
  final Circuit circuit;

  /// The switch positions the player has set.
  late List<bool> _inputs;

  /// What the player predicted, or null before they answer.
  bool? _guess;

  /// True once the answer is on show.
  bool _revealed = false;

  int _correct = 0;
  int _attempts = 0;

  final Random _random;

  LogicGatesGame({Circuit? circuit, Random? random})
    : circuit = circuit ?? kCircuits.first,
      _random = random ?? Random() {
    _inputs = List<bool>.filled(this.circuit.inputCount, false);
  }

  /// Deals new input bits for the next round — never the same as the
  /// last ones — and clears the prediction.
  void deal() {
    final n = circuit.inputCount;
    final before = List.of(_inputs);
    do {
      _inputs = [for (var i = 0; i < n; i++) _random.nextBool()];
    } while (n > 0 && _listEquals(_inputs, before));
    reset();
  }

  static bool _listEquals(List<bool> a, List<bool> b) {
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return a.length == b.length;
  }

  /// Builds a game on a given circuit index, wrapping out-of-range values.
  factory LogicGatesGame.atIndex(int index) =>
      LogicGatesGame(circuit: kCircuits[index % kCircuits.length]);

  List<bool> get inputs => List.unmodifiable(_inputs);

  bool? get guess => _guess;

  bool get isRevealed => _revealed;

  /// Rounds answered correctly.
  int get correct => _correct;

  /// Rounds answered at all.
  int get attempts => _attempts;

  /// The right answer for the switches as they stand.
  bool get expectedOutput => circuit.output(_inputs);

  /// Every signal for the switches as they stand.
  List<bool> get signals => circuit.evaluate(_inputs);

  /// The value on the wire a gate produces.
  bool signalForStep(int stepIndex) => signals[circuit.inputCount + stepIndex];

  /// True when the player answered and was right.
  bool get wasCorrect => _revealed && _guess == expectedOutput;

  /// Flips one input switch.
  ///
  /// Refused once the answer is showing, so a player cannot change the
  /// question after seeing it.
  bool toggleInput(int index) {
    if (_revealed) return false;
    if (index < 0 || index >= _inputs.length) return false;

    _inputs[index] = !_inputs[index];
    return true;
  }

  /// Sets a switch directly.
  bool setInput(int index, bool value) {
    if (_revealed) return false;
    if (index < 0 || index >= _inputs.length) return false;

    _inputs[index] = value;
    return true;
  }

  /// Records the player's prediction and shows the answer.
  ///
  /// Answering twice is refused, so a wrong guess cannot be corrected into
  /// a point.
  bool answer(bool prediction) {
    if (_revealed) return false;

    _guess = prediction;
    _revealed = true;
    _attempts++;
    if (prediction == expectedOutput) _correct++;
    return true;
  }

  /// Clears the prediction so the same circuit can be tried again.
  ///
  /// The score is left alone — the attempt already counted.
  void reset() {
    _guess = null;
    _revealed = false;
  }

  /// Clears the prediction and the switches.
  void resetAll() {
    reset();
    _inputs = List<bool>.filled(circuit.inputCount, false);
  }

  /// Forgets the score as well.
  void newGame() {
    resetAll();
    _correct = 0;
    _attempts = 0;
  }
}

/// The circuit set, ordered by depth so the levels get harder.
///
/// The spec asks for ten levels of increasing depth; the game shipped
/// eight, of which six were a single gate.
const List<Circuit> kCircuits = [
  Circuit(
    title: 'A AND B', // l10n-ignore
    inputCount: 2,
    steps: [
      GateStep(gate: GateType.and, inputA: 0, inputB: 1, name: kOutputWire),
    ],
    hint: CircuitHint.and,
  ),
  Circuit(
    title: 'A OR B', // l10n-ignore
    inputCount: 2,
    steps: [
      GateStep(gate: GateType.or, inputA: 0, inputB: 1, name: kOutputWire),
    ],
    hint: CircuitHint.or,
  ),
  Circuit(
    title: 'NOT A', // l10n-ignore
    inputCount: 2,
    steps: [GateStep(gate: GateType.not, inputA: 0, name: kOutputWire)],
    hint: CircuitHint.not,
  ),
  Circuit(
    title: 'A XOR B', // l10n-ignore
    inputCount: 2,
    steps: [
      GateStep(gate: GateType.xor, inputA: 0, inputB: 1, name: kOutputWire),
    ],
    hint: CircuitHint.xor,
  ),
  Circuit(
    title: 'A NAND B', // l10n-ignore
    inputCount: 2,
    steps: [
      GateStep(gate: GateType.nand, inputA: 0, inputB: 1, name: kOutputWire),
    ],
    hint: CircuitHint.nand,
  ),
  Circuit(
    title: '(A AND B) OR C', // l10n-ignore
    inputCount: 3,
    steps: [
      GateStep(gate: GateType.and, inputA: 0, inputB: 1, name: 'W1'),
      GateStep(gate: GateType.or, inputA: 3, inputB: 2, name: kOutputWire),
    ],
    hint: CircuitHint.andThenOr,
  ),
  Circuit(
    title: 'A AND (B OR C)', // l10n-ignore
    inputCount: 3,
    steps: [
      GateStep(gate: GateType.or, inputA: 1, inputB: 2, name: 'W1'),
      GateStep(gate: GateType.and, inputA: 0, inputB: 3, name: kOutputWire),
    ],
    hint: CircuitHint.orThenAnd,
  ),
  Circuit(
    title: '(NOT A) XOR B', // l10n-ignore
    inputCount: 2,
    steps: [
      GateStep(gate: GateType.not, inputA: 0, name: 'W1'),
      GateStep(gate: GateType.xor, inputA: 2, inputB: 1, name: kOutputWire),
    ],
    hint: CircuitHint.notThenXor,
  ),
  // The four levels the spec asks for that were missing. The first three
  // are depth 2 like the ones above but wire three gates rather than two;
  // Majority is the only depth-3 circuit in the set.
  Circuit(
    title: '(A XOR B) AND (NOT C)', // l10n-ignore
    inputCount: 3,
    steps: [
      GateStep(gate: GateType.xor, inputA: 0, inputB: 1, name: 'W1'),
      GateStep(gate: GateType.not, inputA: 2, name: 'W2'),
      GateStep(gate: GateType.and, inputA: 3, inputB: 4, name: kOutputWire),
    ],
    hint: CircuitHint.xorAndNotC,
  ),
  Circuit(
    title: '(A NAND B) NOR (B AND C)', // l10n-ignore
    inputCount: 3,
    steps: [
      GateStep(gate: GateType.nand, inputA: 0, inputB: 1, name: 'W1'),
      GateStep(gate: GateType.and, inputA: 1, inputB: 2, name: 'W2'),
      GateStep(gate: GateType.nor, inputA: 3, inputB: 4, name: kOutputWire),
    ],
    hint: CircuitHint.nor,
  ),
  Circuit(
    title: '(A AND B) XOR (A AND C)', // l10n-ignore
    name: CircuitName.halfAdder,
    inputCount: 3,
    steps: [
      GateStep(gate: GateType.and, inputA: 0, inputB: 1, name: 'W1'),
      GateStep(gate: GateType.and, inputA: 0, inputB: 2, name: 'W2'),
      GateStep(gate: GateType.xor, inputA: 3, inputB: 4, name: kOutputWire),
    ],
    hint: CircuitHint.halfAdder,
  ),
  Circuit(
    title: '(A AND B) OR (B AND C) OR (A AND C)', // l10n-ignore
    name: CircuitName.majority,
    inputCount: 3,
    steps: [
      GateStep(gate: GateType.and, inputA: 0, inputB: 1, name: 'W1'),
      GateStep(gate: GateType.and, inputA: 1, inputB: 2, name: 'W2'),
      GateStep(gate: GateType.and, inputA: 0, inputB: 2, name: 'W3'),
      GateStep(gate: GateType.or, inputA: 3, inputB: 4, name: 'W4'),
      GateStep(gate: GateType.or, inputA: 6, inputB: 5, name: kOutputWire),
    ],
    hint: CircuitHint.majority,
  ),
];

/// A generated circuit: [inputs] switches and [gates] gates, at least
/// [minDepth] deep, whose output depends on every input and is not
/// constant. Gates read the two newest signals most often, so circuits
/// chain rather than sprawl.
Circuit makeCircuit(
  Random random, {
  int inputs = 3,
  int gates = 5,
  int minDepth = 3,
}) {
  const kinds = GateType.values;
  while (true) {
    final steps = <GateStep>[];
    for (var g = 0; g < gates; g++) {
      final signals = inputs + g;
      int pick() => random.nextDouble() < 0.6 && signals > 1
          ? signals - 1 - random.nextInt(min(2, signals))
          : random.nextInt(signals);
      final gate = kinds[random.nextInt(kinds.length)];
      final a = g == gates - 1 ? signals - 1 : pick();
      var b = pick();
      if (gate.arity == 2) {
        for (var t = 0; t < 5 && b == a; t++) {
          b = pick();
        }
        if (b == a) continue;
      }
      steps.add(
        GateStep(
          gate: gate,
          inputA: a,
          inputB: gate.arity == 2 ? b : -1,
          name: g == gates - 1 ? kOutputWire : String.fromCharCode(0x50 + g),
        ),
      );
    }
    if (steps.length != gates) continue;
    final circuit = Circuit(
      title: 'random', // l10n-ignore
      name: CircuitName.random,
      inputCount: inputs,
      steps: steps,
      hint: CircuitHint.random,
    );
    if (circuit.depth >= minDepth &&
        !circuit.isConstant &&
        circuit.everyInputMatters) {
      return circuit;
    }
  }
}
