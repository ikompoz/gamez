import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Checkers (8×8). Player = red (moves up), AI = black (moves down).
// Mandatory captures. Kings move both directions.
// 1=red, 2=black, 3=red king, 4=black king, 0=empty.

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _Move {
  final int fr, fc, tr, tc;
  final int? capR, capC; // captured piece location
  const _Move(this.fr, this.fc, this.tr, this.tc, [this.capR, this.capC]);
}

class _GameScreenState extends State<GameScreen> {
  late List<List<int>> _b;
  bool _playerTurn = true;
  bool _over = false;
  int? _selR, _selC;
  List<_Move> _highlighted = [];
  int _wins = 0, _best = 0;
  String _msg = '';

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _best = p.getInt('game_40_bestscore') ?? 0);
  }

  Future<void> _saveBest(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('game_40_bestscore', v);
  }

  void _newGame() {
    _b = List.generate(8, (r) => List.generate(8, (c) {
      if ((r + c) % 2 == 1) {
        if (r < 3) return 2; // black top
        if (r > 4) return 1; // red bottom
      }
      return 0;
    }));
    _playerTurn = true;
    _over = false;
    _selR = _selC = null;
    _highlighted = [];
    _msg = 'Your turn (red)';
  }

  bool _isPlayer(int v) => v == 1 || v == 3;
  bool _isAI(int v) => v == 2 || v == 4;
  bool _isKing(int v) => v == 3 || v == 4;

  List<_Move> _movesFor(int r, int c) {
    final v = _b[r][c];
    if (v == 0) return [];
    final dirs = <(int, int)>[];
    if (_isPlayer(v)) dirs.add((-1, -1)); dirs.add((-1, 1)); // red moves up
    if (_isAI(v) || _isKing(v)) { dirs.add((1, -1)); dirs.add((1, 1)); }
    // For red kings and plain red, include both directions
    // Rebuild properly:
    final mvDirs = <(int,int)>[];
    if (v == 1) { mvDirs.addAll([(-1,-1),(-1,1)]); }
    else if (v == 2) { mvDirs.addAll([(1,-1),(1,1)]); }
    else { mvDirs.addAll([(-1,-1),(-1,1),(1,-1),(1,1)]); } // king

    final moves = <_Move>[];
    final captures = <_Move>[];
    for (final (dr, dc) in mvDirs) {
      final nr = r + dr, nc = c + dc;
      if (nr < 0 || nr > 7 || nc < 0 || nc > 7) continue;
      final nb = _b[nr][nc];
      if (nb == 0) {
        moves.add(_Move(r, c, nr, nc));
      } else {
        // Capture?
        final isOpp = _isPlayer(v) ? _isAI(nb) : _isPlayer(nb);
        if (isOpp) {
          final jr = nr + dr, jc = nc + dc;
          if (jr >= 0 && jr <= 7 && jc >= 0 && jc <= 7 && _b[jr][jc] == 0) {
            captures.add(_Move(r, c, jr, jc, nr, nc));
          }
        }
      }
    }
    return captures.isNotEmpty ? captures : moves;
  }

  List<_Move> _allMoves(bool player) {
    final all = <_Move>[];
    for (int r = 0; r < 8; r++) {
      for (int c = 0; c < 8; c++) {
        final v = _b[r][c];
        if (player ? _isPlayer(v) : _isAI(v)) {
          all.addAll(_movesFor(r, c));
        }
      }
    }
    // Mandatory captures
    final caps = all.where((m) => m.capR != null).toList();
    return caps.isNotEmpty ? caps : all;
  }

  void _applyMove(_Move m) {
    final piece = _b[m.fr][m.fc];
    _b[m.tr][m.tc] = piece;
    _b[m.fr][m.fc] = 0;
    if (m.capR != null) { _b[m.capR!][m.capC!] = 0; }
    // King promotion
    if (piece == 1 && m.tr == 0) { _b[m.tr][m.tc] = 3; }
    if (piece == 2 && m.tr == 7) { _b[m.tr][m.tc] = 4; }
  }

  void _onTap(int r, int c) {
    if (!_playerTurn || _over) return;
    final v = _b[r][c];
    // Select own piece
    if (_isPlayer(v)) {
      setState(() {
        _selR = r; _selC = c;
        _highlighted = _movesFor(r, c);
        _msg = 'Tap a highlighted square to move.';
      });
      return;
    }
    // Move to highlighted square
    if (_selR != null) {
      final mv = _highlighted.where((m) => m.tr == r && m.tc == c).firstOrNull;
      if (mv != null) {
        setState(() {
          _applyMove(mv);
          _selR = _selC = null;
          _highlighted = [];
          if (_allMoves(false).isEmpty) {
            _over = true; _wins++;
            if (_wins > _best) { _best = _wins; _saveBest(_best); }
            _msg = 'You win! 🎉';
            return;
          }
          _playerTurn = false;
          _msg = 'AI thinking…';
        });
        Future.delayed(const Duration(milliseconds: 500), _aiMove);
      }
    }
  }

  void _aiMove() {
    if (_over) return;
    final moves = _allMoves(false);
    if (moves.isEmpty) {
      setState(() {
        _over = true; _wins = 0;
        _msg = 'You win — AI has no moves! 🎉';
      });
      return;
    }
    final m = moves[Random().nextInt(moves.length)];
    setState(() {
      _applyMove(m);
      if (_allMoves(true).isEmpty) {
        _over = true; _wins = 0;
        _msg = 'AI wins — you have no moves.';
        return;
      }
      _playerTurn = true;
      _msg = 'Your turn (red)';
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final hlSquares = _highlighted.map((m) => (m.tr, m.tc)).toSet();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkers'),
        actions: [IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame))],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _sb('Wins', '$_wins', cs),
                _sb('Best', '$_best', cs),
              ],
            ),
          ),
          Text(_msg, style: TextStyle(fontSize: 14, color: cs.onSurface.withValues(alpha: 0.8))),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.all(8),
            child: AspectRatio(
              aspectRatio: 1,
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 8),
                itemCount: 64,
                itemBuilder: (_, i) {
                  final r = i ~/ 8, c = i % 8;
                  final dark = (r + c) % 2 == 1;
                  final v = _b[r][c];
                  final isHl = hlSquares.contains((r, c));
                  final isSel = _selR == r && _selC == c;
                  Color bg = dark ? const Color(0xFF5D4037) : const Color(0xFFD7CCC8);
                  if (isSel) { bg = cs.primary.withValues(alpha: 0.7); }
                  else if (isHl) { bg = Colors.yellow.withValues(alpha: 0.5); }
                  return GestureDetector(
                    onTap: () => _onTap(r, c),
                    child: Container(
                      color: bg,
                      child: Center(
                        child: v == 0 ? null : _piece(v),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          if (_over)
            Padding(
              padding: const EdgeInsets.all(12),
              child: ElevatedButton(onPressed: () => setState(_newGame), child: const Text('Play Again')),
            ),
          const SizedBox(height: 8),
        ],
      ),
        ),
    );
  }

  Widget _piece(int v) {
    final isRed = v == 1 || v == 3;
    final isKing = v == 3 || v == 4;
    return Container(
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isRed ? const Color(0xFFD32F2F) : const Color(0xFF212121),
        border: Border.all(color: Colors.white54, width: 1.5),
      ),
      child: isKing ? const Center(child: Text('♛', style: TextStyle(fontSize: 16))) : null,
    );
  }

  Widget _sb(String label, String val, ColorScheme cs) => Column(children: [
        Text(val, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: cs.primary)),
        Text(label, style: TextStyle(fontSize: 11, color: cs.onSurface.withValues(alpha: 0.6))),
      ]);
}
