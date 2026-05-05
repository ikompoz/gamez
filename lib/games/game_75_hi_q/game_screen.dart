import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_75_wins';
  int _wins = 0;

  // European/Hi-Q board 7x7: cross + corners partially filled = 37 holes
  static const _valid = [
    [false,false,true,true,true,false,false],
    [false,true,true,true,true,true,false],
    [true,true,true,true,true,true,true],
    [true,true,true,true,true,true,true],
    [true,true,true,true,true,true,true],
    [false,true,true,true,true,true,false],
    [false,false,true,true,true,false,false],
  ];

  late List<List<int>> _board;
  int? _selR, _selC;
  bool _won = false;
  int _pegCount = 0;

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
    _won = false;
    _selR = null;
    _selC = null;
    _board = List.generate(7, (r) => List.generate(7, (c) => _valid[r][c] ? 1 : -1));
    _board[3][3] = 0;
    _pegCount = 0;
    for (int r = 0; r < 7; r++) {
      for (int c = 0; c < 7; c++) {
        if (_board[r][c] == 1) { _pegCount++; }
      }
    }
  }

  void _onTap(int r, int c) {
    if (_won || _board[r][c] == -1) return;
    if (_selR == null) {
      if (_board[r][c] == 1) setState(() { _selR = r; _selC = c; });
    } else {
      if (r == _selR && c == _selC) {
        setState(() { _selR = null; _selC = null; });
      } else if (_board[r][c] == 0) {
        _tryJump(_selR!, _selC!, r, c);
      } else {
        setState(() { _selR = r; _selC = c; });
      }
    }
  }

  void _tryJump(int fr, int fc, int tr, int tc) {
    final dr = tr - fr, dc = tc - fc;
    if ((dr.abs() == 2 && dc == 0) || (dr == 0 && dc.abs() == 2)) {
      final mr = fr + dr ~/ 2, mc = fc + dc ~/ 2;
      if (_board[mr][mc] == 1) {
        setState(() {
          _board[fr][fc] = 0;
          _board[mr][mc] = 0;
          _board[tr][tc] = 1;
          _pegCount--;
          _selR = null;
          _selC = null;
          if (_pegCount == 1 && _board[3][3] == 1) {
            _won = true;
            _wins++;
            _saveWins();
          }
        });
        return;
      }
    }
    setState(() { _selR = null; _selC = null; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hi-Q'),
        actions: [
          Center(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text('Wins: $_wins', style: const TextStyle(fontSize: 16)))),
          IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame)),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          if (_won)
            Container(color: Colors.green, width: double.infinity, padding: const EdgeInsets.all(8),
                child: const Text('Solved! 🎉', textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
          Padding(padding: const EdgeInsets.all(8),
              child: Text('Pegs: $_pegCount  — Jump over a peg to remove it. Goal: 1 peg at center.',
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.grey[700]))),
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7),
                    itemCount: 49,
                    itemBuilder: (_, i) {
                      final r = i ~/ 7, c = i % 7;
                      return _buildCell(r, c);
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
        ),
    );
  }

  Widget _buildCell(int r, int c) {
    final val = _board[r][c];
    if (val == -1) return const SizedBox();
    final isSel = _selR == r && _selC == c;
    return GestureDetector(
      onTap: () => _onTap(r, c),
      child: Container(
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: val == 1 ? (isSel ? Colors.orange : const Color(0xFF4527A0)) : Colors.grey[300],
          shape: BoxShape.circle,
          border: isSel ? Border.all(color: Colors.orange, width: 2) : null,
        ),
      ),
    );
  }
}
