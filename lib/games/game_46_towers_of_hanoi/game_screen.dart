import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_46_best';

  int _n = 5;
  // Each peg is a list of disc sizes (bottom to top), disc size: 1=smallest, n=largest
  late List<List<int>> _pegs;
  int _moves = 0;
  int _best = 0; // 0 = no best yet
  int? _selectedPeg; // index of currently selected peg
  bool _won = false;

  @override
  void initState() {
    super.initState();
    _loadBest();
    _newGame();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _best = prefs.getInt(_prefsKey) ?? 0);
  }

  Future<void> _saveBest(int moves) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_prefsKey, moves);
  }

  void _newGame() {
    _pegs = [
      List.generate(_n, (i) => _n - i), // peg A: largest at bottom
      [],
      [],
    ];
    _moves = 0;
    _selectedPeg = null;
    _won = false;
  }

  int get _minMoves => (1 << _n) - 1; // 2^n - 1

  void _onPegTap(int pegIndex) {
    if (_won) return;
    setState(() {
      if (_selectedPeg == null) {
        // Select this peg only if it has discs
        if (_pegs[pegIndex].isNotEmpty) {
          _selectedPeg = pegIndex;
        }
      } else {
        if (_selectedPeg == pegIndex) {
          // Deselect
          _selectedPeg = null;
        } else {
          // Attempt move from _selectedPeg to pegIndex
          final from = _selectedPeg!;
          final to = pegIndex;
          final fromPeg = _pegs[from];
          final toPeg = _pegs[to];
          if (fromPeg.isNotEmpty) {
            final topDisc = fromPeg.last;
            if (toPeg.isEmpty || toPeg.last > topDisc) {
              // Valid move
              fromPeg.removeLast();
              toPeg.add(topDisc);
              _moves++;
              _selectedPeg = null;
              // Check win
              if (_pegs[2].length == _n) {
                _won = true;
                _checkBest();
                WidgetsBinding.instance.addPostFrameCallback((_) => _showWinDialog());
              }
            } else {
              // Invalid: just reselect target if it has discs
              _selectedPeg = toPeg.isNotEmpty ? to : null;
            }
          } else {
            _selectedPeg = null;
          }
        }
      }
    });
  }

  void _checkBest() {
    if (_best == 0 || _moves < _best) {
      _best = _moves;
      _saveBest(_best);
    }
  }

  void _showWinDialog() {
    if (!mounted) return;
    final isOptimal = _moves == _minMoves;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Text('You Win!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Moves: $_moves'),
            Text('Minimum possible: $_minMoves'),
            if (isOptimal)
              const Text(
                'Optimal solution!',
                style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
              ),
            if (_best > 0) Text('Best: $_best'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              setState(_newGame);
            },
            child: const Text('New Game'),
          ),
        ],
      ),
    );
  }

  // Rainbow colors for discs (index 0 = smallest disc = disc size 1)
  Color _discColor(int size) {
    final colors = [
      Colors.red,
      Colors.orange,
      Colors.yellow,
      Colors.green,
      Colors.blue,
      Colors.indigo,
      Colors.purple,
    ];
    return colors[(size - 1) % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Towers of Hanoi'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'New Game',
            onPressed: () => setState(_newGame),
          ),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          _buildInfoBar(),
          _buildNSelector(),
          Expanded(child: _buildPegsArea()),
        ],
      ),
        ),
    );
  }

  Widget _buildInfoBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text('Moves: $_moves', style: const TextStyle(fontSize: 16)),
          Text('Min: $_minMoves', style: const TextStyle(fontSize: 16)),
          Text(
            _best > 0 ? 'Best: $_best' : 'Best: --',
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildNSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Discs: '),
        for (final n in [3, 4, 5, 6])
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: ChoiceChip(
              label: Text('$n'),
              selected: _n == n,
              onSelected: (_) {
                if (_n != n) {
                  setState(() {
                    _n = n;
                    _newGame();
                  });
                }
              },
            ),
          ),
      ],
    );
  }

  Widget _buildPegsArea() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;
        final availableHeight = constraints.maxHeight;
        final pegAreaWidth = availableWidth / 3;

        return Row(
          children: List.generate(3, (i) {
            final label = ['A', 'B', 'C'][i];
            final isSelected = _selectedPeg == i;
            return GestureDetector(
              onTap: () => _onPegTap(i),
              child: Container(
                width: pegAreaWidth,
                height: availableHeight,
                color: isSelected
                    ? Colors.amber.withAlpha(51)
                    : Colors.transparent,
                child: _buildSinglePeg(
                  i,
                  label,
                  pegAreaWidth,
                  availableHeight,
                  isSelected,
                ),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildSinglePeg(
    int pegIndex,
    String label,
    double width,
    double height,
    bool isSelected,
  ) {
    const baseHeight = 16.0;
    const poleWidth = 8.0;
    const discHeight = 22.0;
    const labelHeight = 28.0;
    final poleHeight = height - baseHeight - labelHeight;

    // Max disc width = 80% of peg area width
    final maxDiscWidth = width * 0.85;
    final minDiscWidth = maxDiscWidth * 0.18;

    final discs = _pegs[pegIndex];

    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        // Label at top
        Positioned(
          top: 4,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.amber[800] : Colors.grey[700],
            ),
          ),
        ),
        // Base
        Positioned(
          bottom: labelHeight,
          child: Container(
            width: maxDiscWidth,
            height: baseHeight,
            decoration: BoxDecoration(
              color: Colors.brown[400],
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        // Pole
        Positioned(
          bottom: labelHeight + baseHeight,
          child: Container(
            width: poleWidth,
            height: poleHeight,
            decoration: BoxDecoration(
              color: Colors.brown[300],
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        // Discs stacked from bottom
        ...List.generate(discs.length, (stackIndex) {
          final discSize = discs[stackIndex]; // 1=smallest, n=largest
          final discWidth =
              minDiscWidth + (discSize - 1) * (maxDiscWidth - minDiscWidth) / max(_n - 1, 1);
          final bottomOffset = labelHeight + baseHeight + stackIndex * discHeight;

          return Positioned(
            bottom: bottomOffset,
            child: Container(
              width: discWidth,
              height: discHeight - 2,
              decoration: BoxDecoration(
                color: _discColor(discSize),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: Colors.black26, width: 1),
              ),
              alignment: Alignment.center,
              child: Text(
                '$discSize',
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        }),
        // Peg label bottom
        Positioned(
          bottom: 0,
          child: SizedBox(
            height: labelHeight,
            child: Center(
              child: Text(
                label,
                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
