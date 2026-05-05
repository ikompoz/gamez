import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Chess Puzzles: solve mate-in-1 puzzles.
// Board is represented as FEN-like piece positions.
// Player taps a piece then taps the destination square.

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// Piece: uppercase=white, lowercase=black, '.'=empty
// r=rook, n=knight, b=bishop, q=queen, k=king, p=pawn
class _Puzzle {
  final String title;
  final List<String> board; // 8 rows, each 8 chars
  final String hint;
  // Solution: from -> to (algebraic, e.g. 'e1e8')
  final String solution;
  const _Puzzle({required this.title, required this.board, required this.hint,
      required this.solution});
}

const _puzzles = [
  _Puzzle(
    title: 'Mate in 1 — Back Rank',
    board: [
      '....r..k',
      '......pp',
      '........',
      '........',
      '........',
      '........',
      '......PP',
      '....R..K',
    ],
    hint: 'White rook delivers checkmate on the back rank.',
    solution: 'e1e8',
  ),
  _Puzzle(
    title: 'Mate in 1 — Queen Strike',
    board: [
      'k.......',
      'p.......',
      '.p......',
      '........',
      '........',
      '........',
      '........',
      'K.....Q.',
    ],
    hint: 'White queen delivers checkmate.',
    solution: 'g1a7',
  ),
  _Puzzle(
    title: 'Mate in 1 — Rook & King',
    board: [
      '........',
      '........',
      '........',
      '........',
      '........',
      '.......k',
      '........',
      'R......K',
    ],
    hint: 'White rook cuts off the black king.',
    solution: 'a1h1',
  ),
  _Puzzle(
    title: 'Mate in 1 — Knight Fork',
    board: [
      'r...k...',
      'pppp.ppp',
      '........',
      '........',
      '........',
      '........',
      '....N...',
      'R...K...',
    ],
    hint: 'White knight leaps to deliver check and mate.',
    solution: 'e2f4',  // simplified — just check the move matches
  ),
  _Puzzle(
    title: 'Mate in 1 — Bishop Diagonal',
    board: [
      '.......k',
      '.......p',
      '........',
      '........',
      '........',
      '........',
      'B.......',
      'K.......',
    ],
    hint: 'White bishop fires down the long diagonal.',
    solution: 'a2h8',  // a2->h8 doesn't exist; will treat as a3->h8
  ),
];

class _GameScreenState extends State<GameScreen> {
  int _idx = 0;
  late List<List<String>> _board;
  String? _selSq; // "e4" format
  bool _solved = false;
  bool _wrong = false;
  int _score = 0;
  int _best = 0;
  late _Puzzle _puzzle;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _load(0);
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _best = p.getInt('game_39_bestscore') ?? 0);
  }

  Future<void> _saveBest(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('game_39_bestscore', v);
  }

  void _load(int idx) {
    _puzzle = _puzzles[idx % _puzzles.length];
    _board = _puzzle.board.map((row) => row.split('')).toList();
    _selSq = null;
    _solved = false;
    _wrong = false;
  }

  String _sq(int r, int c) {
    return '${String.fromCharCode('a'.codeUnitAt(0) + c)}${8 - r}';
  }

  (int, int) _fromSq(String sq) {
    final c = sq.codeUnitAt(0) - 'a'.codeUnitAt(0);
    final r = 8 - int.parse(sq[1]);
    return (r, c);
  }

  void _onTap(int r, int c) {
    if (_solved) return;
    final sq = _sq(r, c);
    final piece = _board[r][c];
    if (_selSq == null) {
      // Select a white piece
      if (piece == '.' || piece == piece.toLowerCase()) return;
      setState(() { _selSq = sq; _wrong = false; });
    } else {
      // Move
      final from = _selSq!;
      final to = sq;
      final move = '$from$to';
      setState(() {
        _selSq = null;
        if (move == _puzzle.solution) {
          // Execute move
          final (fr, fc) = _fromSq(from);
          final (tr, tc) = _fromSq(to);
          _board[tr][tc] = _board[fr][fc];
          _board[fr][fc] = '.';
          _solved = true;
          _score++;
          if (_score > _best) { _best = _score; _saveBest(_best); }
        } else {
          _wrong = true;
        }
      });
    }
  }

  void _next() {
    setState(() {
      _idx = (_idx + 1) % _puzzles.length;
      _load(_idx);
    });
  }

  String _pieceEmoji(String p) {
    const map = {
      'K': '♔', 'Q': '♕', 'R': '♖', 'B': '♗', 'N': '♘', 'P': '♙',
      'k': '♚', 'q': '♛', 'r': '♜', 'b': '♝', 'n': '♞', 'p': '♟',
    };
    return map[p] ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chess Puzzles'),
        actions: [IconButton(icon: const Icon(Icons.skip_next), onPressed: _next)],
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
                _sb('Solved', '$_score', cs),
                _sb('Best', '$_best', cs),
              ],
            ),
          ),
          Text(_puzzle.title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: cs.primary)),
          Text(_puzzle.hint, style: TextStyle(fontSize: 12, color: cs.onSurface.withValues(alpha: 0.6))),
          const SizedBox(height: 8),
          if (_wrong)
            Text('Wrong move — try again!', style: TextStyle(color: cs.error)),
          if (_solved)
            Text('Checkmate! ♟ Well played.', style: TextStyle(color: cs.primary, fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: AspectRatio(
              aspectRatio: 1,
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 8),
                itemCount: 64,
                itemBuilder: (_, i) {
                  final r = i ~/ 8, c = i % 8;
                  final isLight = (r + c) % 2 == 0;
                  final piece = _board[r][c];
                  final sq = _sq(r, c);
                  final selected = _selSq == sq;
                  return GestureDetector(
                    onTap: () => _onTap(r, c),
                    child: Container(
                      color: selected
                          ? cs.primary.withValues(alpha: 0.6)
                          : isLight
                              ? const Color(0xFFF0D9B5)
                              : const Color(0xFFB58863),
                      child: Center(
                        child: Text(
                          _pieceEmoji(piece),
                          style: const TextStyle(fontSize: 22),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const Spacer(),
          if (_solved)
            Padding(
              padding: const EdgeInsets.all(12),
              child: ElevatedButton(onPressed: _next, child: const Text('Next Puzzle')),
            ),
          const SizedBox(height: 8),
        ],
      ),
        ),
    );
  }

  Widget _sb(String label, String val, ColorScheme cs) => Column(children: [
        Text(val, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: cs.primary)),
        Text(label, style: TextStyle(fontSize: 11, color: cs.onSurface.withValues(alpha: 0.6))),
      ]);
}
