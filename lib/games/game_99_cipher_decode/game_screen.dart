import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _phrases = [
  'THE EARLY BIRD CATCHES THE WORM',
  'ACTIONS SPEAK LOUDER THAN WORDS',
  'EVERY CLOUD HAS A SILVER LINING',
  'LOOK BEFORE YOU LEAP',
  'BETTER LATE THAN NEVER',
  'TWO WRONGS DO NOT MAKE A RIGHT',
  'THE PEN IS MIGHTIER THAN THE SWORD',
  'WHEN IN ROME DO AS THE ROMANS DO',
  'THE GRASS IS ALWAYS GREENER',
  'A STITCH IN TIME SAVES NINE',
  'GOOD THINGS COME TO THOSE WHO WAIT',
  'TOO MANY COOKS SPOIL THE BROTH',
  'BEGGARS CANNOT BE CHOOSERS',
  'DO NOT COUNT YOUR CHICKENS',
  'FORTUNE FAVORS THE BOLD',
  'HONESTY IS THE BEST POLICY',
  'KILL TWO BIRDS WITH ONE STONE',
  'PRACTICE MAKES PERFECT',
];

String _caesar(String text, int shift) {
  return text.split('').map((c) {
    if (c == ' ') return c;
    final code = c.codeUnitAt(0);
    if (code >= 65 && code <= 90) {
      return String.fromCharCode((code - 65 + shift) % 26 + 65);
    }
    return c;
  }).join();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_99_wins';
  final _rng = Random();
  int _wins = 0;
  late String _original;
  late String _encrypted;
  late int _correctShift;
  int _guessShift = 1;
  bool _revealed = false;
  bool _correct = false;

  @override
  void initState() {
    super.initState();
    _load();
    _newPuzzle();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _wins = p.getInt(_prefsKey) ?? 0);
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setInt(_prefsKey, _wins);
  }

  void _newPuzzle() {
    _original = _phrases[_rng.nextInt(_phrases.length)];
    _correctShift = _rng.nextInt(25) + 1;
    _encrypted = _caesar(_original, _correctShift);
    _guessShift = 1;
    _revealed = false;
    _correct = false;
  }

  void _confirm() {
    final decoded = _caesar(_encrypted, 26 - _guessShift);
    setState(() {
      _revealed = true;
      _correct = decoded == _original;
      if (_correct) {
        _wins++;
        _save();
      }
    });
  }

  void _next() {
    setState(() => _newPuzzle());
  }

  @override
  Widget build(BuildContext context) {
    final decoded = _caesar(_encrypted, 26 - _guessShift);
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        backgroundColor: Colors.grey[850],
        title: const Text('Cipher Decoder', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(color: Colors.grey[850], borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    children: [
                      const Text('Wins: ', style: TextStyle(color: Colors.white54, fontSize: 14)),
                      Text('$_wins', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text('ENCRYPTED:', style: TextStyle(color: Colors.white54, fontSize: 12, letterSpacing: 1.5)),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.grey[850], borderRadius: BorderRadius.circular(12)),
              child: Text(
                _encrypted,
                style: const TextStyle(
                  color: Colors.amberAccent,
                  fontSize: 18,
                  fontFamily: 'monospace',
                  letterSpacing: 2,
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text('DECODED PREVIEW:', style: TextStyle(color: Colors.white54, fontSize: 12, letterSpacing: 1.5)),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.grey[850], borderRadius: BorderRadius.circular(12)),
              child: Text(
                decoded,
                style: const TextStyle(
                  color: Colors.cyanAccent,
                  fontSize: 18,
                  fontFamily: 'monospace',
                  letterSpacing: 2,
                ),
              ),
            ),
            const SizedBox(height: 28),
            const Text('SHIFT AMOUNT:', style: TextStyle(color: Colors.white54, fontSize: 12, letterSpacing: 1.5)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: _revealed ? null : () => setState(() { if (_guessShift > 1) _guessShift--; }),
                  icon: const Icon(Icons.remove_circle_outline, color: Colors.white70, size: 36),
                ),
                const SizedBox(width: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '$_guessShift',
                    style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 16),
                IconButton(
                  onPressed: _revealed ? null : () => setState(() { if (_guessShift < 25) _guessShift++; }),
                  icon: const Icon(Icons.add_circle_outline, color: Colors.white70, size: 36),
                ),
              ],
            ),
            const SizedBox(height: 28),
            if (!_revealed)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _confirm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Confirm', style: TextStyle(fontSize: 18)),
                ),
              ),
            if (_revealed)
              Column(
                children: [
                  Text(
                    _correct ? 'Correct! +1 Win' : 'Wrong! Shift was $_correctShift',
                    style: TextStyle(
                      color: _correct ? Colors.greenAccent : Colors.redAccent,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _next,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueGrey,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Next Puzzle', style: TextStyle(fontSize: 18)),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
        ),
    );
  }
}
