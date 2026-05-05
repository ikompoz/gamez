import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// KenKen: fill a 4×4 grid with digits 1–4.
// Each row and column must contain each digit exactly once.
// Cages have an arithmetic constraint (target + operator).

const _n = 4;

class _Cage {
  final List<(int, int)> cells;
  final int target;
  final String op; // '+', '-', '*', '/', '='
  const _Cage({required this.cells, required this.target, required this.op});
}

// Solution (row-major 4×4):
// 2 1 4 3
// 3 4 1 2
// 4 3 2 1
// 1 2 3 4
const List<List<int>> _solution = [
  [2, 1, 4, 3],
  [3, 4, 1, 2],
  [4, 3, 2, 1],
  [1, 2, 3, 4],
];

final _cages = [
  _Cage(cells: [(0,0),(0,1)],         target: 3,  op: '+'), // 2+1=3
  _Cage(cells: [(0,2),(1,2)],         target: 5,  op: '+'), // 4+1=5
  _Cage(cells: [(0,3),(1,3)],         target: 1,  op: '-'), // 3-2=1
  _Cage(cells: [(1,0),(2,0)],         target: 12, op: '*'), // 3*4=12
  _Cage(cells: [(1,1)],               target: 4,  op: '='), // 4
  _Cage(cells: [(2,1),(2,2)],         target: 5,  op: '+'), // 3+2=5
  _Cage(cells: [(2,3),(3,3)],         target: 5,  op: '+'), // 1+4=5
  _Cage(cells: [(3,0),(3,1)],         target: 3,  op: '+'), // 1+2=3
  _Cage(cells: [(3,2)],               target: 3,  op: '='), // 3
];

// Map each cell to cage index for rendering borders
Map<(int,int), int> _buildCageMap() {
  final m = <(int,int), int>{};
  for (int i = 0; i < _cages.length; i++) {
    for (final c in _cages[i].cells) { m[c] = i; }
  }
  return m;
}

final _cageMap = _buildCageMap();

class _GameScreenState extends State<GameScreen> {
  late List<List<int?>> _grid;
  int? _selR, _selC;
  int _bestScore = 0;
  bool _won = false;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _bestScore = p.getInt('game_30_bestscore') ?? 0);
  }

  Future<void> _saveBest(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('game_30_bestscore', v);
  }

  void _newGame() {
    _grid = List.generate(_n, (_) => List.filled(_n, null));
    _selR = null; _selC = null;
    _won = false;
  }

  void _select(int r, int c) => setState(() { _selR = r; _selC = c; });

  void _enter(int digit) {
    if (_selR == null || _selC == null || _won) { return; }
    setState(() => _grid[_selR!][_selC!] = digit);
    _checkWin();
  }

  void _clear() {
    if (_selR == null || _selC == null) { return; }
    setState(() => _grid[_selR!][_selC!] = null);
  }

  void _checkWin() {
    for (int r = 0; r < _n; r++) {
      for (int c = 0; c < _n; c++) {
        if (_grid[r][c] != _solution[r][c]) { return; }
      }
    }
    setState(() {
      _won = true;
      _bestScore++;
    });
    _saveBest(_bestScore);
    WidgetsBinding.instance.addPostFrameCallback((_) => _showWin());
  }

  void _showWin() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Solved!'),
        content: Text('Wins: $_bestScore'),
        actions: [
          TextButton(onPressed: () { Navigator.pop(context); setState(_newGame); }, child: const Text('Play Again')),
        ],
      ),
    );
  }

  String _cageLabel(int cageIdx) {
    final cage = _cages[cageIdx];
    return '${cage.target}${cage.op}';
  }

  bool _isCageTopLeft(int r, int c, int cageIdx) {
    final cells = _cages[cageIdx].cells;
    final minR = cells.map((e) => e.$1).reduce((a, b) => a < b ? a : b);
    final topCells = cells.where((e) => e.$1 == minR).toList();
    final minC = topCells.map((e) => e.$2).reduce((a, b) => a < b ? a : b);
    return r == minR && c == minC;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('KenKen'),
        actions: [
          if (_bestScore > 0) Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: Center(child: Text('Wins: $_bestScore'))),
          IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame)),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              'Fill 1–4 in each row & column (no repeats).\nEach cage must satisfy its arithmetic clue.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13),
            ),
          ),
          Center(
            child: SizedBox(
              width: 260, height: 260,
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: _n),
                itemCount: _n * _n,
                itemBuilder: (_, idx) {
                  final r = idx ~/ _n, c = idx % _n;
                  final isSel = _selR == r && _selC == c;
                  final val = _grid[r][c];
                  final wrong = val != null && val != _solution[r][c];
                  final cageIdx = _cageMap[(r, c)]!;
                  final showLabel = _isCageTopLeft(r, c, cageIdx);
                  return GestureDetector(
                    onTap: () => _select(r, c),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isSel ? Colors.amber.shade800 : Colors.blueGrey.shade700,
                        border: Border.all(color: Colors.white24, width: 0.5),
                      ),
                      child: Stack(
                        children: [
                          if (showLabel) Positioned(
                            top: 2, left: 3,
                            child: Text(_cageLabel(cageIdx), style: const TextStyle(fontSize: 9, color: Colors.white70)),
                          ),
                          Center(child: Text(
                            val != null ? '$val' : '',
                            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: wrong ? Colors.red : Colors.white),
                          )),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ...List.generate(_n, (i) {
                final d = i + 1;
                return GestureDetector(
                  onTap: () => _enter(d),
                  child: Container(
                    width: 48, height: 48,
                    margin: const EdgeInsets.all(4),
                    decoration: BoxDecoration(color: Colors.deepOrange.shade800, borderRadius: BorderRadius.circular(8)),
                    child: Center(child: Text('$d', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
                  ),
                );
              }),
              GestureDetector(
                onTap: _clear,
                child: Container(
                  width: 48, height: 48,
                  margin: const EdgeInsets.all(4),
                  decoration: BoxDecoration(color: Colors.blueGrey.shade600, borderRadius: BorderRadius.circular(8)),
                  child: const Center(child: Icon(Icons.backspace, size: 20)),
                ),
              ),
            ],
          ),
        ],
      ),
        ),
    );
  }
}
