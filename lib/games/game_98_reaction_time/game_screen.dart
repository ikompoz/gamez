import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

enum _Phase { waiting, ready, result, summary }

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_98_best';
  final _rng = Random();
  int _bestMs = 0;
  _Phase _phase = _Phase.waiting;
  final List<int> _times = [];
  int _currentMs = 0;
  Timer? _delayTimer;
  DateTime? _flashTime;

  @override
  void initState() {
    super.initState();
    _load();
    _startWaiting();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _bestMs = p.getInt(_prefsKey) ?? 0);
  }

  Future<void> _save(int avg) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt(_prefsKey, avg);
  }

  void _startWaiting() {
    _delayTimer?.cancel();
    final delay = 1500 + _rng.nextInt(2500);
    setState(() => _phase = _Phase.waiting);
    _delayTimer = Timer(Duration(milliseconds: delay), () {
      if (!mounted) return;
      setState(() {
        _phase = _Phase.ready;
        _flashTime = DateTime.now();
      });
    });
  }

  void _onTap() {
    if (_phase == _Phase.waiting) {
      _delayTimer?.cancel();
      _startWaiting();
      return;
    }
    if (_phase == _Phase.ready) {
      final elapsed = DateTime.now().difference(_flashTime!).inMilliseconds;
      setState(() {
        _currentMs = elapsed;
        _times.add(elapsed);
        _phase = _Phase.result;
      });
      return;
    }
    if (_phase == _Phase.result) {
      if (_times.length >= 5) {
        final avg = _times.reduce((a, b) => a + b) ~/ _times.length;
        if (_bestMs == 0 || avg < _bestMs) {
          _bestMs = avg;
          _save(avg);
        }
        setState(() => _phase = _Phase.summary);
      } else {
        _startWaiting();
      }
      return;
    }
    if (_phase == _Phase.summary) {
      setState(() => _times.clear());
      _startWaiting();
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _onTap,
      child: Scaffold(
        backgroundColor: _phase == _Phase.ready ? Colors.green[700] : Colors.grey[900],
        appBar: AppBar(
          backgroundColor: Colors.grey[850],
          title: const Text('Reaction Time', style: TextStyle(color: Colors.white)),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: SafeArea(
          bottom: true,
          top: false,
          child: _buildBody(),
          ),
      ),
    );
  }

  Widget _buildBody() {
    final w = MediaQuery.sizeOf(context).width;
    switch (_phase) {
      case _Phase.waiting:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Round ${_times.length + 1} / 5',
                  style: const TextStyle(color: Colors.white54, fontSize: 16)),
              const SizedBox(height: 24),
              Text('Get ready…',
                  style: TextStyle(color: Colors.white70, fontSize: (w * 0.08).clamp(20.0, 32.0), fontWeight: FontWeight.w300)),
              const SizedBox(height: 12),
              const Text('(tap too early = restart round)',
                  style: TextStyle(color: Colors.white30, fontSize: 13)),
            ],
          ),
        );
      case _Phase.ready:
        return Center(
          child: Text('TAP!',
              style: TextStyle(color: Colors.white, fontSize: (w * 0.18).clamp(40.0, 72.0), fontWeight: FontWeight.bold)),
        );
      case _Phase.result:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('$_currentMs ms',
                  style: TextStyle(color: Colors.white, fontSize: (w * 0.14).clamp(32.0, 56.0), fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Text('Round ${_times.length} / 5',
                  style: const TextStyle(color: Colors.white54, fontSize: 16)),
              const SizedBox(height: 32),
              const Text('Tap to continue', style: TextStyle(color: Colors.white38, fontSize: 14)),
            ],
          ),
        );
      case _Phase.summary:
        final avg = _times.reduce((a, b) => a + b) ~/ _times.length;
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Results', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              ..._times.asMap().entries.map((e) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Text('Round ${e.key + 1}: ${e.value} ms',
                        style: const TextStyle(color: Colors.white70, fontSize: 18)),
                  )),
              const Divider(color: Colors.white24, height: 32),
              Text('Average: $avg ms',
                  style: const TextStyle(color: Colors.cyanAccent, fontSize: 22, fontWeight: FontWeight.bold)),
              Text('Best avg: $_bestMs ms',
                  style: const TextStyle(color: Colors.amberAccent, fontSize: 18)),
              const SizedBox(height: 32),
              const Text('Tap to play again', style: TextStyle(color: Colors.white38, fontSize: 14)),
            ],
          ),
        );
    }
  }
}
