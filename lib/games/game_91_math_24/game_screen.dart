import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_91_wins';
  int _wins = 0;
  final _rng = Random();

  List<int> _numbers = [];
  List<bool> _used = [];
  List<String> _expression = [];
  String? _message;
  bool _solved = false;

  @override
  void initState() {
    super.initState();
    _loadWins();
    _newGame();
  }

  Future<void> _loadWins() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _wins = p.getInt(_prefsKey) ?? 0);
  }

  Future<void> _saveWins() async {
    final p = await SharedPreferences.getInstance();
    await p.setInt(_prefsKey, _wins);
  }

  void _newGame() {
    _numbers = List.generate(4, (_) => _rng.nextInt(13) + 1);
    _used = List.filled(4, false);
    _expression = [];
    _message = null;
    _solved = false;
  }

  int get _numbersUsed => _expression.where((e) => int.tryParse(e) != null).length;

  void _tapNumber(int idx) {
    if (_used[idx] || _solved) return;
    if (_expression.isNotEmpty && int.tryParse(_expression.last) != null) return;
    setState(() {
      _used[idx] = true;
      _expression.add(_numbers[idx].toString());
      _message = null;
      if (_numbersUsed == 4 &&
          _expression.last != '+' &&
          _expression.last != '−' &&
          _expression.last != '×' &&
          _expression.last != '÷') {
        _evaluate();
      }
    });
  }

  void _tapOperator(String op) {
    if (_solved) return;
    if (_expression.isEmpty) return;
    if (_expression.last == '+' || _expression.last == '−' ||
        _expression.last == '×' || _expression.last == '÷') {
      return;
    }
    if (_numbersUsed == 4) return;
    setState(() {
      _expression.add(op);
      _message = null;
    });
  }

  void _backspace() {
    if (_expression.isEmpty || _solved) return;
    setState(() {
      final last = _expression.removeLast();
      if (int.tryParse(last) != null) {
        final val = int.parse(last);
        for (int i = 0; i < 4; i++) {
          if (_used[i] && _numbers[i] == val) {
            _used[i] = false;
            break;
          }
        }
      }
      _message = null;
    });
  }

  void _clear() {
    setState(() {
      _used = List.filled(4, false);
      _expression = [];
      _message = null;
    });
  }

  void _evaluate() {
    final expr = _expression.join(' ');
    try {
      final result = _calc(_expression);
      if ((result - 24).abs() < 1e-9) {
        _wins++;
        _saveWins();
        _message = 'Correct! $expr = 24';
        _solved = true;
      } else {
        final display = result == result.floorToDouble() ? result.toInt().toString() : result.toStringAsFixed(2);
        _message = '$expr = $display ≠ 24';
        _clear();
      }
    } catch (_) {
      _message = 'Invalid expression';
      _clear();
    }
  }

  double _calc(List<String> tokens) {
    final nums = <double>[];
    final ops = <String>[];
    for (final t in tokens) {
      if (int.tryParse(t) != null) {
        nums.add(double.parse(t));
      } else {
        ops.add(t);
      }
    }
    var result = nums[0];
    for (int i = 0; i < ops.length; i++) {
      switch (ops[i]) {
        case '+': result += nums[i + 1]; break;
        case '−': result -= nums[i + 1]; break;
        case '×': result *= nums[i + 1]; break;
        case '÷':
          if (nums[i + 1] == 0) throw Exception('div by zero');
          result /= nums[i + 1];
          break;
      }
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final exprText = _expression.join(' ');
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        backgroundColor: Colors.grey[850],
        title: const Text('24 Game', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text('Wins: $_wins', style: const TextStyle(color: Colors.white70)),
            ),
          ),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 8),
            Text('Make 24 using all 4 numbers', style: TextStyle(color: Colors.grey[400], fontSize: 14)),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[850],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                exprText.isEmpty ? '...' : exprText,
                style: const TextStyle(color: Colors.white, fontSize: 24),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 8),
            if (_message != null)
              Text(_message!, style: TextStyle(
                color: _solved ? Colors.greenAccent : Colors.redAccent,
                fontSize: 16,
              )),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: ['+', '−', '×', '÷'].map((op) => ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey[700],
                  minimumSize: const Size(60, 48),
                ),
                onPressed: () => _tapOperator(op),
                child: Text(op, style: const TextStyle(color: Colors.white, fontSize: 22)),
              )).toList(),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[700]),
                  onPressed: _backspace,
                  child: const Icon(Icons.backspace, color: Colors.white),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[700]),
                  onPressed: _clear,
                  child: const Text('Clear', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(4, (i) => ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _used[i] ? Colors.grey[700] : const Color(0xFFE65100),
                  minimumSize: const Size(70, 70),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: _used[i] ? null : () => _tapNumber(i),
                child: Text(
                  '${_numbers[i]}',
                  style: TextStyle(
                    color: _used[i] ? Colors.grey : Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange[800]),
              onPressed: () => setState(() => _newGame()),
              child: const Text('New Game', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
        ),
    );
  }
}

