import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_92_best';
  final _rng = Random();

  int _target = 0;
  List<int> _numbers = [];
  List<bool> _used = [];
  List<String> _expression = [];
  String? _message;
  int? _bestDiff;
  bool _checked = false;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _bestDiff = p.getInt(_prefsKey));
  }

  Future<void> _saveBest(int diff) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt(_prefsKey, diff);
  }

  void _newGame() {
    _target = 100 + _rng.nextInt(900);
    final large = [25, 50, 75, 100];
    large.shuffle(_rng);
    final small = List.generate(10, (i) => i + 1)..shuffle(_rng);
    final countLarge = _rng.nextInt(3);
    _numbers = [
      ...large.take(countLarge),
      ...small.take(6 - countLarge),
    ];
    _numbers.shuffle(_rng);
    _used = List.filled(6, false);
    _expression = [];
    _message = null;
    _checked = false;
  }

  void _tapNumber(int idx) {
    if (_used[idx] || _checked) return;
    if (_expression.isNotEmpty && int.tryParse(_expression.last) != null) return;
    setState(() {
      _used[idx] = true;
      _expression.add(_numbers[idx].toString());
      _message = null;
    });
  }

  void _tapOperator(String op) {
    if (_checked) return;
    if (_expression.isEmpty) return;
    if (['+', '−', '×', '÷'].contains(_expression.last)) return;
    if (int.tryParse(_expression.last) == null) return;
    setState(() {
      _expression.add(op);
      _message = null;
    });
  }

  void _backspace() {
    if (_expression.isEmpty || _checked) return;
    setState(() {
      final last = _expression.removeLast();
      if (int.tryParse(last) != null) {
        final val = int.parse(last);
        for (int i = 0; i < 6; i++) {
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
      _used = List.filled(6, false);
      _expression = [];
      _message = null;
    });
  }

  double _calc() {
    final nums = <double>[];
    final ops = <String>[];
    for (final t in _expression) {
      if (int.tryParse(t) != null) {
        nums.add(double.parse(t));
      } else {
        ops.add(t);
      }
    }
    if (nums.isEmpty) throw Exception('no numbers');
    var result = nums[0];
    for (int i = 0; i < ops.length; i++) {
      switch (ops[i]) {
        case '+': result += nums[i + 1]; break;
        case '−': result -= nums[i + 1]; break;
        case '×': result *= nums[i + 1]; break;
        case '÷':
          if (nums[i + 1] == 0) throw Exception('div zero');
          result /= nums[i + 1];
          break;
      }
    }
    return result;
  }

  void _check() {
    if (_expression.isEmpty) return;
    if (['+', '−', '×', '÷'].contains(_expression.last)) return;
    try {
      final result = _calc();
      final diff = (result - _target).abs().round();
      setState(() {
        _checked = true;
        if (diff == 0) {
          _message = 'Exact! You hit $_target!';
        } else {
          _message = 'Result: ${result.toStringAsFixed(result == result.floorToDouble() ? 0 : 2)} — off by $diff';
        }
        if (_bestDiff == null || diff < _bestDiff!) {
          _bestDiff = diff;
          _saveBest(diff);
        }
      });
    } catch (_) {
      setState(() => _message = 'Invalid expression');
    }
  }

  @override
  Widget build(BuildContext context) {
    final exprText = _expression.join(' ');
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        backgroundColor: Colors.grey[850],
        title: const Text('Countdown Numbers', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                _bestDiff == null ? 'Best: –' : 'Best off: $_bestDiff',
                style: const TextStyle(color: Colors.white70),
              ),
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
            Container(
              padding: const EdgeInsets.symmetric(vertical: 20),
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF6A1B9A),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Text('TARGET', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  Text('$_target', style: const TextStyle(color: Colors.white, fontSize: 52, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.grey[850], borderRadius: BorderRadius.circular(12)),
              child: Text(
                exprText.isEmpty ? '...' : exprText,
                style: const TextStyle(color: Colors.white, fontSize: 20),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 8),
            if (_message != null)
              Text(_message!, style: TextStyle(
                color: _message!.contains('Exact') ? Colors.greenAccent : Colors.amberAccent,
                fontSize: 16,
              )),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: ['+', '−', '×', '÷'].map((op) => ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey[700],
                  minimumSize: const Size(56, 44),
                ),
                onPressed: () => _tapOperator(op),
                child: Text(op, style: const TextStyle(color: Colors.white, fontSize: 20)),
              )).toList(),
            ),
            const SizedBox(height: 8),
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
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green[700]),
                  onPressed: _check,
                  child: const Text('Check', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
            const Spacer(),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: List.generate(6, (i) => ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _used[i] ? Colors.grey[800] : const Color(0xFF6A1B9A),
                  minimumSize: const Size(70, 60),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: _used[i] ? null : () => _tapNumber(i),
                child: Text(
                  '${_numbers[i]}',
                  style: TextStyle(
                    color: _used[i] ? Colors.grey : Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.purple[800]),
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
