import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Alphametics: solve letter-to-digit substitution puzzles.
// Each letter maps to a unique digit 0–9. Leading letters ≠ 0.
// Puzzles are pre-solved; player drags digits onto letters and checks.

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _Puzzle {
  final String word1, word2, sum;
  final Map<String, int> solution;
  const _Puzzle(this.word1, this.word2, this.sum, this.solution);
}

const _realPuzzles = [
  _Puzzle('TWO', 'TWO', 'FOUR', {'T': 7, 'W': 3, 'O': 4, 'F': 1, 'U': 6, 'R': 8}),
  _Puzzle('ODD', 'ODD', 'EVEN', {'O': 6, 'D': 5, 'E': 1, 'V': 3, 'N': 0}),
  _Puzzle('SEND', 'MORE', 'MONEY', {'S': 9, 'E': 5, 'N': 6, 'D': 7, 'M': 1, 'O': 0, 'R': 8, 'Y': 2}),
];

class _GameScreenState extends State<GameScreen> {
  int _puzzleIndex = 0;
  late _Puzzle _puzzle;
  late List<String> _letters;
  late Map<String, int?> _assigned;
  int _solved = 0;
  int _best = 0;
  bool _won = false;
  String? _selectedLetter;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _loadPuzzle(0);
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _best = p.getInt('game_31_bestscore') ?? 0);
  }

  Future<void> _saveBest(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('game_31_bestscore', v);
  }

  void _loadPuzzle(int idx) {
    _puzzle = _realPuzzles[idx % _realPuzzles.length];
    final all = {..._puzzle.word1.split(''), ..._puzzle.word2.split(''), ..._puzzle.sum.split('')};
    _letters = all.toList()..sort();
    _assigned = {for (final l in _letters) l: null};
    _selectedLetter = null;
    _won = false;
  }

  void _newGame() {
    setState(() {
      _puzzleIndex = (_puzzleIndex + 1) % _realPuzzles.length;
      _loadPuzzle(_puzzleIndex);
    });
  }

  void _selectLetter(String l) {
    setState(() => _selectedLetter = _selectedLetter == l ? null : l);
  }

  void _assignDigit(int d) {
    if (_selectedLetter == null) return;
    setState(() {
      // Remove this digit from any other letter
      for (final k in _assigned.keys) {
        if (_assigned[k] == d) _assigned[k] = null;
      }
      _assigned[_selectedLetter!] = d;
      _selectedLetter = null;
    });
  }

  bool _checkSolution() {
    for (final l in _letters) {
      if (_assigned[l] == null) return false;
      if (_assigned[l] != _puzzle.solution[l]) return false;
    }
    return true;
  }

  void _check() {
    if (_assigned.values.any((v) => v == null)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Assign a digit to every letter first.')),
      );
      return;
    }
    if (_checkSolution()) {
      setState(() {
        _won = true;
        _solved++;
        if (_solved > _best) {
          _best = _solved;
          _saveBest(_best);
        }
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Not quite — check your mapping and try again.')),
      );
    }
  }

  String _wordWithDigits(String word) {
    return word.split('').map((l) {
      final d = _assigned[l];
      return d != null ? '$d' : l;
    }).join(' ');
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Alphametics'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _newGame),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          // Score bar
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _scorebox('Solved', '$_solved', cs),
                _scorebox('Best', '$_best', cs),
              ],
            ),
          ),
          // Puzzle display
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cs.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text(_wordWithDigits(_puzzle.word1), style: const TextStyle(fontFamily: 'RobotoMono', fontSize: 22, fontWeight: FontWeight.bold)),
                Text('+ ${_wordWithDigits(_puzzle.word2)}', style: const TextStyle(fontFamily: 'RobotoMono', fontSize: 22, fontWeight: FontWeight.bold)),
                const Divider(),
                Text(_wordWithDigits(_puzzle.sum), style: TextStyle(fontFamily: 'RobotoMono', fontSize: 22, fontWeight: FontWeight.bold, color: cs.primary)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Letter assignment area
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _letters.map((l) {
                final digit = _assigned[l];
                final selected = _selectedLetter == l;
                return GestureDetector(
                  onTap: () => _selectLetter(l),
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: selected ? cs.primary : cs.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: selected ? cs.primary : cs.outline, width: 2),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(l, style: TextStyle(fontWeight: FontWeight.bold, color: selected ? cs.onPrimary : cs.onSurface)),
                        Text(digit != null ? '$digit' : '?', style: TextStyle(fontSize: 12, color: selected ? cs.onPrimary : cs.primary)),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12),
          // Digit buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: List.generate(10, (d) {
                final used = _assigned.values.contains(d);
                return GestureDetector(
                  onTap: () => _assignDigit(d),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: used ? cs.surfaceContainerHighest.withValues(alpha: 0.4) : cs.secondaryContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text('$d', style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: used ? cs.onSurface.withValues(alpha: 0.4) : cs.onSecondaryContainer,
                      )),
                    ),
                  ),
                );
              }),
            ),
          ),
          const Spacer(),
          if (_won)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Correct! Well done!', style: TextStyle(fontSize: 20, color: cs.primary, fontWeight: FontWeight.bold)),
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _won ? _newGame : _check,
                    child: Text(_won ? 'Next Puzzle' : 'Check'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
        ),
    );
  }

  Widget _scorebox(String label, String val, ColorScheme cs) {
    return Column(
      children: [
        Text(val, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: cs.primary)),
        Text(label, style: TextStyle(fontSize: 12, color: cs.onSurface.withValues(alpha: 0.6))),
      ],
    );
  }
}
