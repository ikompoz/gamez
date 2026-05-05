import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// 5×5 crossword with fixed puzzle
const _size = 5;

// Across clues for display; answers define the grid
const _acrossClues = [
  'Striped big cat',
  'Small bay',
  'Dimness or sadness',
  'Glowing coal',
  'Race team event',
];

const List<List<String>> _solution = [
  ['T','I','G','E','R'],
  ['I','N','L','E','T'],
  ['G','L','O','O','M'],
  ['E','B','E','R','B'],
  ['R','E','L','A','Y'],
];

// Black cells mask — none in this simple puzzle
const List<List<bool>> _black = [
  [false,false,false,false,false],
  [false,false,false,false,false],
  [false,false,false,false,false],
  [false,false,false,false,false],
  [false,false,false,false,false],
];

class _GameScreenState extends State<GameScreen> {
  late List<List<String>> _grid;
  int? _selRow, _selCol;
  bool _selAcross = true;
  int _errors = 0;
  int _bestErrors = 0;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _bestErrors = p.getInt('game_21_bestscore') ?? 0);
  }

  Future<void> _saveBest(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('game_21_bestscore', v);
  }

  void _newGame() {
    _grid = List.generate(_size, (_) => List.filled(_size, ''));
    _selRow = 0; _selCol = 0; _selAcross = true;
    _errors = 0;
  }

  void _onTap(int r, int c) {
    if (_black[r][c]) return;
    if (_selRow == r && _selCol == c) {
      setState(() => _selAcross = !_selAcross);
    } else {
      setState(() { _selRow = r; _selCol = c; });
    }
  }

  void _onKey(String letter) {
    if (_selRow == null || _selCol == null) return;
    setState(() {
      _grid[_selRow!][_selCol!] = letter;
      _advance();
    });
  }

  void _onDelete() {
    if (_selRow == null || _selCol == null) return;
    setState(() {
      if (_grid[_selRow!][_selCol!].isNotEmpty) {
        _grid[_selRow!][_selCol!] = '';
      } else {
        _retreat();
      }
    });
  }

  void _advance() {
    if (_selAcross) {
      if (_selCol! < _size - 1) { _selCol = _selCol! + 1; }
    } else {
      if (_selRow! < _size - 1) { _selRow = _selRow! + 1; }
    }
  }

  void _retreat() {
    if (_selAcross) {
      if (_selCol! > 0) { _selCol = _selCol! - 1; }
    } else {
      if (_selRow! > 0) { _selRow = _selRow! - 1; }
    }
  }

  void _check() {
    int errs = 0;
    for (int r = 0; r < _size; r++) {
      for (int c = 0; c < _size; c++) {
        if (!_black[r][c] && _grid[r][c].isNotEmpty && _grid[r][c] != _solution[r][c]) errs++;
      }
    }
    setState(() => _errors = errs);
    bool complete = true;
    for (int r = 0; r < _size; r++) {
      for (int c = 0; c < _size; c++) {
        if (!_black[r][c] && _grid[r][c] != _solution[r][c]) { complete = false; break; }
      }
      if (!complete) break;
    }
    if (complete) {
      if (_bestErrors == 0 || errs < _bestErrors) {
        _bestErrors = errs;
        _saveBest(_bestErrors);
      }
      _showWin();
    }
  }

  void _showWin() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Solved!'),
        content: Text('Errors: $_errors\nBest: $_bestErrors'),
        actions: [
          TextButton(onPressed: () { Navigator.pop(context); setState(_newGame); }, child: const Text('Play Again')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Crossword'),
        actions: [
          if (_bestErrors > 0) Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: Center(child: Text('Best: $_bestErrors err'))),
          IconButton(icon: const Icon(Icons.refresh), onPressed: () => setState(_newGame)),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          if (_errors > 0) Padding(padding: const EdgeInsets.only(top: 8), child: Text('Errors: $_errors', style: const TextStyle(color: Colors.red, fontSize: 16))),
          const SizedBox(height: 8),
          _buildGrid(),
          const SizedBox(height: 8),
          _buildClues(),
          const Spacer(),
          _buildKeyboard(),
          const SizedBox(height: 8),
        ],
      ),
        ),
    );
  }

  Widget _buildGrid() {
    return Center(
      child: SizedBox(
        width: 220, height: 220,
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: _size),
          itemCount: _size * _size,
          itemBuilder: (_, idx) {
            final r = idx ~/ _size, c = idx % _size;
            final isBlack = _black[r][c];
            final isSel = _selRow == r && _selCol == c;
            final inWord = !isBlack && _selRow != null && _selCol != null && (
              _selAcross ? r == _selRow : c == _selCol
            );
            final letter = isBlack ? '' : _grid[r][c];
            final wrong = !isBlack && letter.isNotEmpty && letter != _solution[r][c];
            Color bg = Colors.blueGrey.shade800;
            if (isBlack) { bg = Colors.black; }
            else if (isSel) { bg = Colors.amber.shade700; }
            else if (inWord) { bg = Colors.blueGrey.shade600; }
            return GestureDetector(
              onTap: () => _onTap(r, c),
              child: Container(
                margin: const EdgeInsets.all(1),
                decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(3)),
                child: Center(child: Text(letter, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: wrong ? Colors.red : Colors.white))),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildClues() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Across', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          ...List.generate(_acrossClues.length, (i) => Text('${i + 1}. ${_acrossClues[i]}', style: const TextStyle(fontSize: 12))),
        ],
      ),
    );
  }

  Widget _buildKeyboard() {
    const rows = ['QWERTYUIOP', 'ASDFGHJKL', 'ZXCVBNM'];
    return Column(
      children: [
        ...rows.map((row) => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: row.split('').map((l) => _keyBtn(l)).toList(),
        )),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: _onDelete, child: const Icon(Icons.backspace, size: 16)),
            const SizedBox(width: 8),
            ElevatedButton(onPressed: _check, child: const Text('Check')),
          ],
        ),
      ],
    );
  }

  Widget _keyBtn(String l) {
    return GestureDetector(
      onTap: () => _onKey(l),
      child: Container(
        margin: const EdgeInsets.all(2),
        width: 30, height: 32,
        decoration: BoxDecoration(color: Colors.blueGrey.shade700, borderRadius: BorderRadius.circular(4)),
        child: Center(child: Text(l, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
      ),
    );
  }
}
