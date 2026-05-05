import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ── Model ─────────────────────────────────────────────────────────────────────

const _ranks = ['A', '2', '3', '4', '5', '6', '7', '8', '9', '10', 'J', 'Q', 'K'];

class _Card {
  final int rank; // 0=A … 12=K
  bool faceUp = false;

  _Card(this.rank);

  String get rankStr => _ranks[rank];
  String get label => faceUp ? '$rankStr♠' : '🂠';
}

// ── GameScreen ────────────────────────────────────────────────────────────────

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  static const _prefsKey = 'game_44_wins';

  // 10 tableau columns
  late List<List<_Card>> _tableau;
  // Stock: groups of 10 cards dealt at a time
  late List<List<_Card>> _stock;
  // Number of completed K→A sequences removed
  int _completed = 0;

  // Selection: column index of selected card (bottom of sequence)
  int? _selectedCol;
  int? _selectedCardIdx; // index of the tapped card in the column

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
    // 104 cards: 8 copies of each rank 0-12 (spades only, 1-suit Spider)
    final deck = <_Card>[];
    for (int d = 0; d < 8; d++) {
      for (int r = 0; r < 13; r++) {
        deck.add(_Card(r));
      }
    }
    // Shuffle
    deck.shuffle(Random());

    // Deal: columns 0-3 get 6 cards, columns 4-9 get 5 cards
    _tableau = List.generate(10, (_) => <_Card>[]);
    int idx = 0;
    for (int col = 0; col < 10; col++) {
      final count = col < 4 ? 6 : 5;
      for (int i = 0; i < count; i++) {
        _tableau[col].add(deck[idx++]);
      }
      // Last card of each column is face up
      _tableau[col].last.faceUp = true;
    }

    // Remaining 50 cards go into 5 stock groups of 10
    _stock = [];
    while (idx < deck.length) {
      final group = <_Card>[];
      for (int i = 0; i < 10 && idx < deck.length; i++) {
        deck[idx++].faceUp = true;
        group.add(deck[idx - 1]);
      }
      _stock.add(group);
    }

    _completed = 0;
    _selectedCol = null;
    _selectedCardIdx = null;
    _won = false;
  }

  // Returns the length of the moveable sequence starting at [fromIdx] in [col].
  // A moveable sequence is a run of face-up cards in descending rank.
  int _sequenceLength(int col, int fromIdx) {
    final column = _tableau[col];
    if (fromIdx < 0 || fromIdx >= column.length) return 0;
    if (!column[fromIdx].faceUp) return 0;
    int len = 1;
    for (int i = fromIdx + 1; i < column.length; i++) {
      if (!column[i].faceUp) break;
      if (column[i].rank != column[i - 1].rank - 1) break;
      len++;
    }
    return len;
  }

  // Returns true if tapping [fromIdx] in [col] starts a valid sequence.
  bool _isValidSequenceStart(int col, int fromIdx) {
    final column = _tableau[col];
    if (fromIdx < 0 || fromIdx >= column.length) return false;
    if (!column[fromIdx].faceUp) return false;
    // All cards from fromIdx to end must form descending sequence
    final seqLen = _sequenceLength(col, fromIdx);
    return seqLen == column.length - fromIdx;
  }

  void _onCardTap(int col, int cardIdx) {
    setState(() {
      final column = _tableau[col];
      if (cardIdx >= column.length) return;
      final card = column[cardIdx];

      if (!card.faceUp) return;

      // If same column tapped — deselect
      if (_selectedCol == col) {
        _selectedCol = null;
        _selectedCardIdx = null;
        return;
      }

      if (_selectedCol == null) {
        // Check if this card starts a valid moveable sequence
        if (_isValidSequenceStart(col, cardIdx)) {
          _selectedCol = col;
          _selectedCardIdx = cardIdx;
        }
      } else {
        // Try to move selected sequence to this column
        _tryMove(col);
      }
    });
  }

  void _onColumnTap(int col) {
    // Tap on empty column or bottom of column to receive
    setState(() {
      if (_selectedCol == null) return;
      _tryMove(col);
    });
  }

  void _tryMove(int destCol) {
    final srcCol = _selectedCol!;
    final srcIdx = _selectedCardIdx!;
    final srcColumn = _tableau[srcCol];
    final destColumn = _tableau[destCol];

    final movingCards = srcColumn.sublist(srcIdx);

    // Destination: any column accepts any card (1-suit easy mode allows any rank)
    // Actually per rules: any rank accepts any card/sequence — no restriction
    // Move is valid as long as columns differ
    if (srcCol == destCol) {
      _selectedCol = null;
      _selectedCardIdx = null;
      return;
    }

    // Perform move
    destColumn.addAll(movingCards);
    srcColumn.removeRange(srcIdx, srcColumn.length);

    // Flip new top card of source column if face down
    if (srcColumn.isNotEmpty && !srcColumn.last.faceUp) {
      srcColumn.last.faceUp = true;
    }

    _selectedCol = null;
    _selectedCardIdx = null;

    // Check for completed sequences (K down to A) on dest column
    _checkCompletedSequences(destCol);

    // Check win
    if (_completed == 8) {
      _won = true;
      _wins++;
      _saveWins();
    }
  }

  void _checkCompletedSequences(int col) {
    final column = _tableau[col];
    if (column.length < 13) return;

    // Check if top 13 cards form K-to-A sequence
    final startIdx = column.length - 13;
    bool isComplete = true;
    for (int i = startIdx; i < column.length; i++) {
      if (!column[i].faceUp) {
        isComplete = false;
        break;
      }
      final expectedRank = 12 - (i - startIdx); // K=12 down to A=0
      if (column[i].rank != expectedRank) {
        isComplete = false;
        break;
      }
    }

    if (isComplete) {
      column.removeRange(startIdx, column.length);
      _completed++;
      // Flip new top card if needed
      if (column.isNotEmpty && !column.last.faceUp) {
        column.last.faceUp = true;
      }
    }
  }

  void _dealFromStock() {
    if (_stock.isEmpty) return;
    setState(() {
      final group = _stock.removeAt(0);
      for (int col = 0; col < 10; col++) {
        _tableau[col].add(group[col]);
      }
      // Check completed sequences on each column after deal
      for (int col = 0; col < 10; col++) {
        _checkCompletedSequences(col);
      }
      _selectedCol = null;
      _selectedCardIdx = null;
    });
  }

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Spider Solitaire  |  Wins: $_wins'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'New Game',
            onPressed: () => setState(_newGame),
          ),
        ],
      ),
      backgroundColor: const Color(0xFF1B5E20),
      body: SafeArea(
        bottom: true,
        top: false,
        child: Column(
        children: [
          _buildStatusBar(),
          Expanded(child: _buildTableau()),
          _buildBottomBar(),
        ],
      ),
        ),
    );
  }

  Widget _buildStatusBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          Text(
            'Completed: $_completed / 8',
            style: const TextStyle(color: Colors.white, fontSize: 14),
          ),
          const Spacer(),
          if (_selectedCol != null)
            Text(
              'Selected: ${_tableau[_selectedCol!].length - _selectedCardIdx!} card(s)',
              style: const TextStyle(color: Colors.yellowAccent, fontSize: 13),
            ),
        ],
      ),
    );
  }

  Widget _buildTableau() {
    return LayoutBuilder(builder: (context, constraints) {
      final colWidth = constraints.maxWidth / 10;
      return SingleChildScrollView(
        child: SizedBox(
          width: constraints.maxWidth,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(10, (col) => _buildColumn(col, colWidth)),
          ),
        ),
      );
    });
  }

  Widget _buildColumn(int col, double colWidth) {
    final column = _tableau[col];
    const cardH = 90.0;
    const offset = 18.0;
    final totalHeight = column.isEmpty ? cardH : cardH + offset * (column.length - 1);

    return GestureDetector(
      onTap: column.isEmpty ? () => _onColumnTap(col) : null,
      child: SizedBox(
        width: colWidth,
        height: totalHeight + 4,
        child: Stack(
          children: [
            // Empty column placeholder
            if (column.isEmpty)
              Positioned(
                top: 0,
                left: 2,
                right: 2,
                child: _emptySlot(cardH),
              ),
            // Cards
            for (int i = 0; i < column.length; i++)
              Positioned(
                top: i * offset,
                left: 2,
                right: 2,
                child: GestureDetector(
                  onTap: () => _onCardTap(col, i),
                  child: _buildCard(col, i, column[i], cardH),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(int col, int cardIdx, _Card card, double cardH) {
    final isSelected = _selectedCol == col && cardIdx >= (_selectedCardIdx ?? -1);
    final isInSelectedSeq = isSelected && card.faceUp;

    Color bgColor;
    if (!card.faceUp) {
      bgColor = const Color(0xFF0D47A1);
    } else if (isInSelectedSeq) {
      bgColor = const Color(0xFFFFF9C4);
    } else {
      bgColor = Colors.white;
    }

    return Container(
      height: cardH,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(
          color: isInSelectedSeq ? Colors.orange : Colors.black54,
          width: isInSelectedSeq ? 2 : 0.5,
        ),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 2, offset: Offset(1, 1))],
      ),
      child: card.faceUp
          ? Padding(
              padding: const EdgeInsets.all(3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    card.rankStr,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text('♠', style: TextStyle(color: Colors.black, fontSize: 11)),
                ],
              ),
            )
          : const Center(
              child: Text('🂠', style: TextStyle(fontSize: 22)),
            ),
    );
  }

  Widget _emptySlot(double cardH) {
    return Container(
      height: cardH,
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: Colors.white30),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton.icon(
            onPressed: _stock.isNotEmpty ? _dealFromStock : null,
            icon: const Icon(Icons.style),
            label: Text('Deal  (${_stock.length} left)'),
          ),
          const SizedBox(width: 16),
          if (_won)
            const Chip(
              backgroundColor: Colors.amber,
              label: Text('You Win! 🎉', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
        ],
      ),
    );
  }
}
