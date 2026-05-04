import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ── Card model ────────────────────────────────────────────────────────────────

const _suits = ['♠', '♥', '♦', '♣'];
const _ranks = ['A', '2', '3', '4', '5', '6', '7', '8', '9', '10', 'J', 'Q', 'K'];

bool _isRed(String suit) => suit == '♥' || suit == '♦';

class PlayingCard {
  final int suit; // 0=♠ 1=♥ 2=♦ 3=♣
  final int rank; // 0=A … 12=K

  const PlayingCard(this.suit, this.rank);

  String get suitStr => _suits[suit];
  String get rankStr => _ranks[rank];
  bool get isRed => _isRed(suitStr);

  @override
  String toString() => '$rankStr$suitStr';
}

// ── Selection model ───────────────────────────────────────────────────────────

enum _SourceType { tableau, freeCell }

class _Selection {
  final _SourceType type;
  final int index; // column index or free-cell index
  const _Selection(this.type, this.index);
}

// ── GameScreen ────────────────────────────────────────────────────────────────

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_43_wins';

  // 8 tableau columns
  late List<List<PlayingCard>> _tableau;
  // 4 free cells (null = empty)
  late List<PlayingCard?> _freeCells;
  // 4 foundations indexed by suit (0-3); value = top rank (−1 = empty)
  late List<int> _foundations;

  _Selection? _selected;
  int _wins = 0;
  bool _won = false;

  @override
  void initState() {
    super.initState();
    _loadWins();
    _newGame();
  }

  Future<void> _loadWins() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _wins = prefs.getInt(_prefsKey) ?? 0);
  }

  Future<void> _saveWins() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_prefsKey, _wins);
  }

  void _newGame() {
    // Build and shuffle deck
    final deck = [
      for (int s = 0; s < 4; s++)
        for (int r = 0; r < 13; r++) PlayingCard(s, r),
    ]..shuffle(Random());

    _tableau = List.generate(8, (_) => []);
    for (int i = 0; i < 52; i++) {
      _tableau[i % 8].add(deck[i]);
    }
    _freeCells = List.filled(4, null);
    _foundations = List.filled(4, -1);
    _selected = null;
    _won = false;
  }

  // ── Win check ───────────────────────────────────────────────────────────────

  bool get _isWon => _foundations.every((r) => r == 12);

  void _checkWin() {
    if (_isWon && !_won) {
      _won = true;
      _wins++;
      _saveWins();
      WidgetsBinding.instance.addPostFrameCallback((_) => _showWinDialog());
    }
  }

  void _showWinDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('You Win! 🎉'),
        content: Text('Total wins: $_wins'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(_newGame);
            },
            child: const Text('New Game'),
          ),
        ],
      ),
    );
  }

  // ── Move logic ──────────────────────────────────────────────────────────────

  bool _canPlaceOnFoundation(PlayingCard card) {
    final top = _foundations[card.suit];
    return card.rank == top + 1;
  }

  bool _canPlaceOnTableau(PlayingCard card, List<PlayingCard> col) {
    if (col.isEmpty) return true;
    final top = col.last;
    return card.rank == top.rank - 1 && card.isRed != top.isRed;
  }

  // Handle tap on a tableau column
  void _tapTableau(int colIdx) {
    setState(() {
      final col = _tableau[colIdx];
      final sel = _selected;

      if (sel == null) {
        // Select top card of column
        if (col.isNotEmpty) {
          _selected = _Selection(_SourceType.tableau, colIdx);
        }
        return;
      }

      // We have a selection – try to move to this column
      final card = _getSelectedCard(sel);
      if (card == null) {
        _selected = null;
        return;
      }

      // Tapped the same column → deselect
      if (sel.type == _SourceType.tableau && sel.index == colIdx) {
        _selected = null;
        return;
      }

      if (_canPlaceOnTableau(card, col)) {
        _executeMove(sel, _MoveTarget.tableau(colIdx));
      } else {
        // Re-select this column if non-empty
        _selected = col.isNotEmpty ? _Selection(_SourceType.tableau, colIdx) : null;
      }
    });
  }

  // Handle tap on a free cell
  void _tapFreeCell(int cellIdx) {
    setState(() {
      final sel = _selected;

      if (sel == null) {
        if (_freeCells[cellIdx] != null) {
          _selected = _Selection(_SourceType.freeCell, cellIdx);
        }
        return;
      }

      // Tapped same free cell → deselect
      if (sel.type == _SourceType.freeCell && sel.index == cellIdx) {
        _selected = null;
        return;
      }

      final card = _getSelectedCard(sel);
      if (card == null) {
        _selected = null;
        return;
      }

      if (_freeCells[cellIdx] == null) {
        _executeMove(sel, _MoveTarget.freeCell(cellIdx));
      } else if (_freeCells[cellIdx] != null) {
        // Switch selection to this free cell
        _selected = _Selection(_SourceType.freeCell, cellIdx);
      }
    });
  }

  // Handle tap on foundation pile
  void _tapFoundation(int suitIdx) {
    setState(() {
      final sel = _selected;
      if (sel == null) return;

      final card = _getSelectedCard(sel);
      if (card == null) {
        _selected = null;
        return;
      }

      if (card.suit == suitIdx && _canPlaceOnFoundation(card)) {
        _executeMove(sel, _MoveTarget.foundation(suitIdx));
      } else {
        _selected = null;
      }
    });
  }

  PlayingCard? _getSelectedCard(_Selection sel) {
    if (sel.type == _SourceType.freeCell) {
      return _freeCells[sel.index];
    } else {
      final col = _tableau[sel.index];
      return col.isNotEmpty ? col.last : null;
    }
  }

  void _executeMove(_Selection from, _MoveTarget to) {
    // Remove card from source
    PlayingCard card;
    if (from.type == _SourceType.freeCell) {
      card = _freeCells[from.index]!;
      _freeCells[from.index] = null;
    } else {
      card = _tableau[from.index].removeLast();
    }

    // Place card at destination
    switch (to.type) {
      case _MoveTargetType.tableau:
        _tableau[to.index].add(card);
      case _MoveTargetType.freeCell:
        _freeCells[to.index] = card;
      case _MoveTargetType.foundation:
        _foundations[card.suit] = card.rank;
    }

    _selected = null;
    _checkWin();
  }

  // ── Build ───────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B5E20),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        title: const Text('FreeCell'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text('Wins: $_wins',
                  style: const TextStyle(color: Colors.white, fontSize: 16)),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'New Game',
            onPressed: () => setState(_newGame),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(builder: (context, constraints) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Column(
                children: [
                  _buildTopRow(constraints),
                  const SizedBox(height: 6),
                  _buildTableau(constraints),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTopRow(BoxConstraints constraints) {
    final cellW = (constraints.maxWidth - 60) / 8;
    return Row(
      children: [
        // 4 free cells
        for (int i = 0; i < 4; i++)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: _buildFreeCellSlot(i, cellW),
          ),
        // 4 foundations
        for (int s = 0; s < 4; s++)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: _buildFoundationSlot(s, cellW),
          ),
      ],
    );
  }

  Widget _buildFreeCellSlot(int i, double w) {
    final card = _freeCells[i];
    final isSelected = _selected?.type == _SourceType.freeCell && _selected?.index == i;
    return GestureDetector(
      onTap: () => card != null ? _tapFreeCell(i) : _tapFreeCell(i),
      child: _buildSlot(
        width: w,
        height: w * 1.4,
        label: 'Free',
        child: card != null ? _buildCardFace(card, isSelected) : null,
      ),
    );
  }

  Widget _buildFoundationSlot(int s, double w) {
    final rank = _foundations[s];
    final label = _suits[s];
    return GestureDetector(
      onTap: () => _tapFoundation(s),
      child: _buildSlot(
        width: w,
        height: w * 1.4,
        label: label,
        child: rank >= 0
            ? _buildCardFace(PlayingCard(s, rank), false)
            : null,
      ),
    );
  }

  Widget _buildSlot({
    required double width,
    required double height,
    required String label,
    Widget? child,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0x33000000),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.white24),
      ),
      child: child ??
          Center(
            child: Text(label,
                style: const TextStyle(color: Colors.white38, fontSize: 11)),
          ),
    );
  }

  Widget _buildTableau(BoxConstraints constraints) {
    final colW = (constraints.maxWidth - 60) / 8;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int c = 0; c < 8; c++)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: _buildColumn(c, colW),
          ),
      ],
    );
  }

  Widget _buildColumn(int colIdx, double colW) {
    final col = _tableau[colIdx];
    if (col.isEmpty) {
      return GestureDetector(
        onTap: () => _tapTableau(colIdx),
        child: Container(
          width: colW,
          height: colW * 1.4,
          decoration: BoxDecoration(
            color: const Color(0x22000000),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: Colors.white24),
          ),
          child: const Center(
            child: Text('', style: TextStyle(color: Colors.white24)),
          ),
        ),
      );
    }

    const overlap = 28.0;
    final totalH = colW * 1.4 + (col.length - 1) * overlap;

    return GestureDetector(
      onTap: () => _tapTableau(colIdx),
      child: SizedBox(
        width: colW,
        height: totalH,
        child: Stack(
          children: [
            for (int i = 0; i < col.length; i++)
              Positioned(
                top: i * overlap,
                child: _buildCardFace(
                  col[i],
                  i == col.length - 1 &&
                      _selected?.type == _SourceType.tableau &&
                      _selected?.index == colIdx,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardFace(PlayingCard card, bool selected) {
    final color = card.isRed ? Colors.red[700]! : Colors.black87;
    return Container(
      width: 38,
      height: 54,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(
          color: selected ? Colors.yellow : Colors.grey[400]!,
          width: selected ? 2.5 : 1,
        ),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 2, offset: Offset(1, 1))],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(card.rankStr,
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: color)),
          Text(card.suitStr, style: TextStyle(fontSize: 13, color: color)),
        ],
      ),
    );
  }
}

// ── Move target helper ────────────────────────────────────────────────────────

enum _MoveTargetType { tableau, freeCell, foundation }

class _MoveTarget {
  final _MoveTargetType type;
  final int index;
  const _MoveTarget._(this.type, this.index);
  factory _MoveTarget.tableau(int i) => _MoveTarget._(_MoveTargetType.tableau, i);
  factory _MoveTarget.freeCell(int i) => _MoveTarget._(_MoveTargetType.freeCell, i);
  factory _MoveTarget.foundation(int i) => _MoveTarget._(_MoveTargetType.foundation, i);
}
