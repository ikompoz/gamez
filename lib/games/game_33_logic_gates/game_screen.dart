import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Logic Gates: trace bit signals through AND / OR / NOT / XOR gates.
// Each puzzle shows a fixed circuit; the player sets input toggles
// and must predict the output bit before revealing it.

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

enum _GateType { and, or, not, xor, nand }

class _Gate {
  final _GateType type;
  final String label;
  const _Gate(this.type, this.label);

  bool eval(bool a, [bool b = false]) {
    switch (type) {
      case _GateType.and:  return a && b;
      case _GateType.or:   return a || b;
      case _GateType.not:  return !a;
      case _GateType.xor:  return a ^ b;
      case _GateType.nand: return !(a && b);
    }
  }

  String get symbol {
    switch (type) {
      case _GateType.and:  return 'AND';
      case _GateType.or:   return 'OR';
      case _GateType.not:  return 'NOT';
      case _GateType.xor:  return 'XOR';
      case _GateType.nand: return 'NAND';
    }
  }
}

// A puzzle is a sequence of gate stages.
// Stage 0: raw inputs A, B, C
// Stage 1+: gate operations referencing prior signal indices.
class _Step {
  final _Gate gate;
  final int inA;
  final int inB; // -1 if single-input gate
  final String name;
  const _Step(this.gate, this.inA, this.inB, this.name);
}

class _Puzzle {
  final String title;
  final int inputCount; // 2 or 3
  final List<_Step> steps;
  final String hint;
  const _Puzzle({required this.title, required this.inputCount, required this.steps, required this.hint});

  // signals[0..inputCount-1] = inputs; signals[inputCount..] = step outputs
  List<bool> evaluate(List<bool> inputs) {
    final sigs = List<bool>.from(inputs);
    for (final s in steps) {
      final a = sigs[s.inA];
      final b = s.inB >= 0 ? sigs[s.inB] : false;
      sigs.add(s.gate.eval(a, b));
    }
    return sigs;
  }

  bool output(List<bool> inputs) => evaluate(inputs).last;
}

const _puzzles = [
  _Puzzle(
    title: 'A AND B',
    inputCount: 2,
    steps: [_Step(_Gate(_GateType.and, ''), 0, 1, 'OUT')],
    hint: 'Output is 1 only when both inputs are 1.',
  ),
  _Puzzle(
    title: 'A OR B',
    inputCount: 2,
    steps: [_Step(_Gate(_GateType.or, ''), 0, 1, 'OUT')],
    hint: 'Output is 1 when at least one input is 1.',
  ),
  _Puzzle(
    title: 'NOT A',
    inputCount: 2,
    steps: [_Step(_Gate(_GateType.not, ''), 0, -1, 'OUT')],
    hint: 'Output is the inverse of A.',
  ),
  _Puzzle(
    title: 'A XOR B',
    inputCount: 2,
    steps: [_Step(_Gate(_GateType.xor, ''), 0, 1, 'OUT')],
    hint: 'Output is 1 when inputs differ.',
  ),
  _Puzzle(
    title: 'NAND: NOT(A AND B)',
    inputCount: 2,
    steps: [_Step(_Gate(_GateType.nand, ''), 0, 1, 'OUT')],
    hint: 'Output is 0 only when both inputs are 1.',
  ),
  _Puzzle(
    title: '(A AND B) OR C',
    inputCount: 3,
    steps: [
      _Step(_Gate(_GateType.and, ''), 0, 1, 'W1'),
      _Step(_Gate(_GateType.or, ''), 3, 2, 'OUT'),
    ],
    hint: 'AND the first two, then OR with C.',
  ),
  _Puzzle(
    title: 'A AND (B OR C)',
    inputCount: 3,
    steps: [
      _Step(_Gate(_GateType.or, ''), 1, 2, 'W1'),
      _Step(_Gate(_GateType.and, ''), 0, 3, 'OUT'),
    ],
    hint: 'OR the last two, then AND with A.',
  ),
  _Puzzle(
    title: 'NOT A XOR B',
    inputCount: 2,
    steps: [
      _Step(_Gate(_GateType.not, ''), 0, -1, 'W1'),
      _Step(_Gate(_GateType.xor, ''), 2, 1, 'OUT'),
    ],
    hint: 'Invert A, then XOR with B.',
  ),
];

class _GameScreenState extends State<GameScreen> {
  int _puzzleIdx = 0;
  late _Puzzle _puzzle;
  late List<bool> _inputs;
  bool? _guess;
  bool _revealed = false;
  int _score = 0;
  int _best = 0;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _load(_puzzleIdx);
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _best = p.getInt('game_33_bestscore') ?? 0);
  }

  Future<void> _saveBest(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('game_33_bestscore', v);
  }

  void _load(int idx) {
    _puzzle = _puzzles[idx % _puzzles.length];
    _inputs = List.filled(_puzzle.inputCount, false);
    _guess = null;
    _revealed = false;
  }

  void _toggleInput(int i) {
    if (_revealed) return;
    setState(() { _inputs[i] = !_inputs[i]; _guess = null; });
  }

  void _makeGuess(bool g) {
    if (_revealed) return;
    setState(() { _guess = g; });
  }

  void _reveal() {
    if (_guess == null) return;
    final correct = _guess == _puzzle.output(_inputs);
    setState(() {
      _revealed = true;
      if (correct) {
        _score++;
        if (_score > _best) {
          _best = _score;
          _saveBest(_best);
        }
      } else {
        _score = 0;
      }
    });
  }

  void _next() {
    setState(() {
      _puzzleIdx = (_puzzleIdx + 1) % _puzzles.length;
      _load(_puzzleIdx);
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final signals = _puzzle.evaluate(_inputs);
    final output = signals.last;
    final labels = ['A', 'B', 'C'].take(_puzzle.inputCount).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Logic Gates'),
        actions: [IconButton(icon: const Icon(Icons.skip_next), onPressed: _next)],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Score
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _scorebox('Streak', '$_score', cs),
                _scorebox('Best', '$_best', cs),
              ],
            ),
            const SizedBox(height: 16),
            // Puzzle title
            Center(child: Text(_puzzle.title,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: cs.primary))),
            const SizedBox(height: 8),
            Center(child: Text(_puzzle.hint,
                style: TextStyle(fontSize: 12, color: cs.onSurface.withValues(alpha: 0.6)))),
            const SizedBox(height: 20),
            // Input toggles
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(_puzzle.inputCount, (i) {
                return GestureDetector(
                  onTap: () => _toggleInput(i),
                  child: Column(
                    children: [
                      Text(labels[i], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      const SizedBox(height: 4),
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: _inputs[i] ? cs.primary : cs.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: cs.outline),
                        ),
                        child: Center(
                          child: Text(_inputs[i] ? '1' : '0',
                              style: TextStyle(
                                fontSize: 28, fontWeight: FontWeight.bold,
                                color: _inputs[i] ? cs.onPrimary : cs.onSurface,
                              )),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
            const SizedBox(height: 24),
            // Gate chain
            ..._puzzle.steps.asMap().entries.map((e) {
              final step = e.value;
              final sigIdx = _puzzle.inputCount + e.key;
              final stepOutput = _revealed ? signals[sigIdx] : null;
              final isLast = e.key == _puzzle.steps.length - 1;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: cs.secondaryContainer,
                        borderRadius: BorderRadius.circular(8),
                        border: isLast ? Border.all(color: cs.primary, width: 2) : null,
                      ),
                      child: Text(step.gate.symbol,
                          style: TextStyle(fontWeight: FontWeight.bold, color: cs.onSecondaryContainer)),
                    ),
                    const SizedBox(width: 12),
                    Text('→ ${step.name}', style: const TextStyle(fontSize: 16)),
                    if (stepOutput != null) ...[
                      const SizedBox(width: 8),
                      Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(
                          color: stepOutput ? cs.primary : cs.error,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Center(child: Text(stepOutput ? '1' : '0',
                            style: TextStyle(color: stepOutput ? cs.onPrimary : cs.onError, fontWeight: FontWeight.bold))),
                      ),
                    ],
                  ],
                ),
              );
            }),
            const SizedBox(height: 24),
            // Guess buttons
            if (!_revealed) ...[
              const Center(child: Text('What is the output?', style: TextStyle(fontSize: 16))),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [0, 1].map((v) {
                  final selected = _guess == (v == 1);
                  return GestureDetector(
                    onTap: () => _makeGuess(v == 1),
                    child: Container(
                      width: 80, height: 80,
                      decoration: BoxDecoration(
                        color: selected ? cs.primary : cs.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: selected ? cs.primary : cs.outline, width: 2),
                      ),
                      child: Center(child: Text('$v',
                          style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold,
                              color: selected ? cs.onPrimary : cs.onSurface))),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: _guess != null ? _reveal : null, child: const Text('Reveal')),
            ] else ...[
              Center(
                child: Text(
                  _guess == output ? '✓ Correct!' : '✗ Wrong — output was ${output ? 1 : 0}',
                  style: TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold,
                    color: _guess == output ? cs.primary : cs.error,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(onPressed: _next, child: const Text('Next Puzzle')),
            ],
          ],
        ),
      ),
        ),
    );
  }

  Widget _scorebox(String label, String val, ColorScheme cs) => Column(children: [
        Text(val, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: cs.primary)),
        Text(label, style: TextStyle(fontSize: 11, color: cs.onSurface.withValues(alpha: 0.6))),
      ]);
}
