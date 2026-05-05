import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

// 4×4 grid Kakuro puzzle.
// White cells: (1,2),(1,3),(2,2),(2,3)
// Clue cells: (0,2)=down 3, (0,3)=down 4, (1,1)=across 4, (2,1)=across 3
// Solution: (1,2)=1,(1,3)=3,(2,2)=2,(2,3)=1
const int _cols = 4;
const int _rows = 3;
const _whiteCells = [(1, 2), (1, 3), (2, 2), (2, 3)];
const _solMap = {(1, 2): 1, (1, 3): 3, (2, 2): 2, (2, 3): 1};

class _GameScreenState extends State<GameScreen> {
  final Map<(int, int), int?> _input = {
    for (final c in _whiteCells) c: null,
  };
  int? _selected;
  int _bestScore = 0;
  bool _won = false;

  @override
  void initState() {
    super.initState();
    _loadBest();
  }

  Future<void> _loadBest() async {
    final p = await SharedPreferences.getInstance();
    setState(() => _bestScore = p.getInt('game_23_bestscore') ?? 0);
  }

  Future<void> _saveBest(int v) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('game_23_bestscore', v);
  }

  void _newGame() {
    for (final c in _whiteCells) {
      _input[c] = null;
    }
    _selected = null;
    _won = false;
  }

  void _check() {
    for (final c in _whiteCells) {
      if (_input[c] != _solMap[c]) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Not correct yet — check your sums!')),
        );
        return;
      }
    }
    setState(() {
      _won = true;
      _bestScore++;
    });
    _saveBest(_bestScore);
    _showWin();
  }

  void _showWin() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Solved!'),
        content: Text('Wins: $_bestScore'),
        actions: [
          TextButton(
            onPressed: () { Navigator.pop(context); setState(_newGame); },
            child: const Text('Play Again'),
          ),
        ],
      ),
    );
  }

  Widget _buildCell(int row, int col) {
    if ((row == 0 && col <= 1) || (row == 1 && col == 0) || (row == 2 && col == 0)) {
      return Container(color: Colors.black);
    }
    if (row == 0 && col == 2) { return _clueCell(null, 3); }
    if (row == 0 && col == 3) { return _clueCell(null, 4); }
    if (row == 1 && col == 1) { return _clueCell(4, null); }
    if (row == 2 && col == 1) { return _clueCell(3, null); }

    final key = (row, col);
    final idx = _whiteCells.indexOf(key);
    final val = _input[key];
    final isSel = _selected == idx;
    return GestureDetector(
      onTap: () => setState(() => _selected = isSel ? null : idx),
      child: Container(
        decoration: BoxDecoration(
          color: isSel ? Colors.amber.shade700 : Colors.blueGrey.shade700,
          border: Border.all(color: Colors.white24),
        ),
        child: Center(
          child: Text(
            val != null ? '$val' : '',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  Widget _clueCell(int? across, int? down) {
    return Container(
      color: Colors.black,
      child: Stack(
        children: [
          CustomPaint(painter: _DiagPainter(), size: const Size.square(56)),
          if (across != null) Positioned(bottom: 4, left: 4, child: Text('$across', style: const TextStyle(color: Colors.white, fontSize: 11))),
          if (down != null) Positioned(top: 4, right: 4, child: Text('$down', style: const TextStyle(color: Colors.white, fontSize: 11))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kakuro'),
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
            padding: EdgeInsets.all(16),
            child: Text(
              'Fill each white cell (1–9).\nEach run must sum to its clue.\nNo digit repeated in a run.',
              textAlign: TextAlign.center,
            ),
          ),
          Center(
            child: SizedBox(
              width: 240, height: 180,
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: _cols, mainAxisSpacing: 2, crossAxisSpacing: 2,
                ),
                itemCount: _rows * _cols,
                itemBuilder: (_, idx) => _buildCell(idx ~/ _cols, idx % _cols),
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (_selected != null) _buildNumpad(),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: _won ? null : _check, child: const Text('Check')),
        ],
      ),
        ),
    );
  }

  Widget _buildNumpad() {
    return Wrap(
      spacing: 8,
      children: List.generate(9, (i) {
        final n = i + 1;
        return GestureDetector(
          onTap: () => setState(() { _input[_whiteCells[_selected!]] = n; }),
          child: Container(
            width: 36, height: 36,
            decoration: BoxDecoration(color: Colors.teal.shade700, borderRadius: BorderRadius.circular(6)),
            child: Center(child: Text('$n', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
          ),
        );
      }),
    );
  }
}

class _DiagPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawLine(
      Offset(0, size.height), Offset(size.width, 0),
      Paint()..color = Colors.white30..strokeWidth = 1,
    );
  }
  @override
  bool shouldRepaint(_) => false;
}
