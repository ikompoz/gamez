import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ---------------------------------------------------------------------------
// Model
// ---------------------------------------------------------------------------

enum Suit { spades, hearts, diamonds, clubs }

extension SuitExt on Suit {
  String get symbol {
    switch (this) {
      case Suit.spades:
        return '♠';
      case Suit.hearts:
        return '♥';
      case Suit.diamonds:
        return '♦';
      case Suit.clubs:
        return '♣';
    }
  }

  bool get isRed => this == Suit.hearts || this == Suit.diamonds;
}

const List<String> _ranks = [
  'A', '2', '3', '4', '5', '6', '7', '8', '9', '10', 'J', 'Q', 'K'
];

class PlayingCard {
  final Suit suit;
  final int rankIndex; // 0 = Ace, 12 = King
  bool faceUp;

  PlayingCard({required this.suit, required this.rankIndex, this.faceUp = false});

  String get rank => _ranks[rankIndex];

  PlayingCard copyWith({bool? faceUp}) =>
      PlayingCard(suit: suit, rankIndex: rankIndex, faceUp: faceUp ?? this.faceUp);
}

// ---------------------------------------------------------------------------
// Widget
// ---------------------------------------------------------------------------

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  // ---- game state ----
  List<PlayingCard> _stock = [];
  List<PlayingCard> _waste = [];
  // foundations[0..3] correspond to Suit.values order
  List<List<PlayingCard>> _foundations = List.generate(4, (_) => []);
  List<List<PlayingCard>> _tableau = List.generate(7, (_) => []);

  // selection: null = nothing selected
  // source: 'waste', 'tableau_N'
  String? _selectedSource;
  int? _selectedCardIndex; // index within tableau column (for multi-card moves)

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
    setState(() {
      _wins = prefs.getInt('game_42_wins') ?? 0;
    });
  }

  Future<void> _saveWins() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('game_42_wins', _wins);
  }

  void _newGame() {
    _won = false;
    _selectedSource = null;
    _selectedCardIndex = null;

    // Build deck
    final deck = <PlayingCard>[];
    for (final suit in Suit.values) {
      for (int r = 0; r < 13; r++) {
        deck.add(PlayingCard(suit: suit, rankIndex: r));
      }
    }

    // Shuffle
    deck.shuffle(Random());

    // Deal tableau
    _tableau = List.generate(7, (_) => []);
    int idx = 0;
    for (int col = 0; col < 7; col++) {
      for (int row = 0; row <= col; row++) {
        final card = deck[idx++];
        card.faceUp = (row == col);
        _tableau[col].add(card);
      }
    }

    // Remaining go to stock (face down)
    _stock = deck.sublist(idx).map((c) {
      c.faceUp = false;
      return c;
    }).toList();
    _waste = [];
    _foundations = List.generate(4, (_) => []);

    setState(() {});
  }

  // ---------------------------------------------------------------------------
  // Logic helpers
  // ---------------------------------------------------------------------------

  bool _canPlaceOnFoundation(PlayingCard card, int foundationIndex) {
    final pile = _foundations[foundationIndex];
    final suit = Suit.values[foundationIndex];
    if (card.suit != suit) return false;
    if (pile.isEmpty) return card.rankIndex == 0; // Ace
    return card.rankIndex == pile.last.rankIndex + 1;
  }

  bool _canPlaceOnTableau(PlayingCard card, List<PlayingCard> column) {
    if (column.isEmpty) return card.rankIndex == 12; // King on empty
    final top = column.last;
    if (!top.faceUp) return false;
    return card.suit.isRed != top.suit.isRed && card.rankIndex == top.rankIndex - 1;
  }

  void _removeFromSource(String source, int? colIdx, int? cardIdx) {
    if (source == 'waste') {
      _waste.removeLast();
    } else if (source.startsWith('tableau_')) {
      final col = int.parse(source.split('_')[1]);
      if (cardIdx != null) {
        _tableau[col].removeRange(cardIdx, _tableau[col].length);
      } else {
        _tableau[col].removeLast();
      }
      // Flip top card
      if (_tableau[col].isNotEmpty && !_tableau[col].last.faceUp) {
        _tableau[col].last.faceUp = true;
      }
    }
  }

  void _checkWin() {
    final total = _foundations.fold<int>(0, (sum, f) => sum + f.length);
    if (total == 52) {
      _won = true;
      _wins++;
      _saveWins();
    }
  }

  // ---------------------------------------------------------------------------
  // Interactions
  // ---------------------------------------------------------------------------

  void _onStockTap() {
    setState(() {
      _selectedSource = null;
      _selectedCardIndex = null;
      if (_stock.isEmpty) {
        // Reset: flip waste back to stock
        _stock = _waste.reversed.map((c) {
          c.faceUp = false;
          return c;
        }).toList();
        _waste = [];
      } else {
        final card = _stock.removeLast();
        card.faceUp = true;
        _waste.add(card);
      }
    });
  }

  void _onWasteTap() {
    if (_waste.isEmpty) return;
    setState(() {
      if (_selectedSource == 'waste') {
        // deselect
        _selectedSource = null;
        _selectedCardIndex = null;
      } else {
        _selectedSource = 'waste';
        _selectedCardIndex = null;
      }
    });
  }

  void _onFoundationTap(int foundationIndex) {
    if (_selectedSource == null) return;
    setState(() {
      if (_selectedSource == 'waste' && _waste.isNotEmpty) {
        final card = _waste.last;
        if (_canPlaceOnFoundation(card, foundationIndex)) {
          _foundations[foundationIndex].add(card);
          _waste.removeLast();
          _checkWin();
        }
      } else if (_selectedSource != null && _selectedSource!.startsWith('tableau_')) {
        final col = int.parse(_selectedSource!.split('_')[1]);
        final cardIdx = _selectedCardIndex ?? (_tableau[col].length - 1);
        // Only single card can go to foundation
        if (cardIdx == _tableau[col].length - 1) {
          final card = _tableau[col].last;
          if (_canPlaceOnFoundation(card, foundationIndex)) {
            _foundations[foundationIndex].add(card);
            _removeFromSource(_selectedSource!, col, cardIdx);
            _checkWin();
          }
        }
      }
      _selectedSource = null;
      _selectedCardIndex = null;
    });
  }

  void _onTableauTap(int col, int cardIdx) {
    setState(() {
      final column = _tableau[col];
      if (cardIdx >= column.length) {
        // Tap on empty column
        if (_selectedSource != null) {
          _moveSelectedToTableau(col);
        }
        return;
      }

      final card = column[cardIdx];

      // Flip face-down card (only if it's the top card)
      if (!card.faceUp) {
        if (cardIdx == column.length - 1) {
          card.faceUp = true;
        }
        _selectedSource = null;
        _selectedCardIndex = null;
        return;
      }

      // If nothing selected, select this card
      if (_selectedSource == null) {
        _selectedSource = 'tableau_$col';
        _selectedCardIndex = cardIdx;
        return;
      }

      // If this is the same selection, deselect
      if (_selectedSource == 'tableau_$col' && _selectedCardIndex == cardIdx) {
        _selectedSource = null;
        _selectedCardIndex = null;
        return;
      }

      // Try to move selected onto this column
      _moveSelectedToTableau(col);
    });
  }

  void _onEmptyTableauTap(int col) {
    if (_selectedSource == null) return;
    setState(() {
      _moveSelectedToTableau(col);
    });
  }

  void _moveSelectedToTableau(int destCol) {
    if (_selectedSource == 'waste' && _waste.isNotEmpty) {
      final card = _waste.last;
      if (_canPlaceOnTableau(card, _tableau[destCol])) {
        _tableau[destCol].add(card);
        _waste.removeLast();
      }
    } else if (_selectedSource != null && _selectedSource!.startsWith('tableau_')) {
      final srcCol = int.parse(_selectedSource!.split('_')[1]);
      if (srcCol == destCol) {
        _selectedSource = null;
        _selectedCardIndex = null;
        return;
      }
      final cardIdx = _selectedCardIndex ?? (_tableau[srcCol].length - 1);
      final movingCards = _tableau[srcCol].sublist(cardIdx);
      if (movingCards.isNotEmpty && _canPlaceOnTableau(movingCards.first, _tableau[destCol])) {
        _tableau[destCol].addAll(movingCards);
        _tableau[srcCol].removeRange(cardIdx, _tableau[srcCol].length);
        // Flip newly exposed top card
        if (_tableau[srcCol].isNotEmpty && !_tableau[srcCol].last.faceUp) {
          _tableau[srcCol].last.faceUp = true;
        }
      }
    }
    _selectedSource = null;
    _selectedCardIndex = null;
  }

  // ---------------------------------------------------------------------------
  // Card rendering
  // ---------------------------------------------------------------------------

  static const double _cardW = 46;
  static const double _cardH = 64;
  static const double _stackOffset = 18.0; // vertical offset per card in tableau
  static const double _stackOffsetFaceDown = 10.0;

  Widget _buildCardBack() {
    return Container(
      width: _cardW,
      height: _cardH,
      decoration: BoxDecoration(
        color: Colors.blue[700],
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: Colors.white54),
      ),
      child: const Center(
        child: Text('🂠', style: TextStyle(fontSize: 20, color: Colors.white70)),
      ),
    );
  }

  Widget _buildCardFace(PlayingCard card, {bool selected = false}) {
    final color = card.suit.isRed ? Colors.red[700]! : Colors.black87;
    return Container(
      width: _cardW,
      height: _cardH,
      decoration: BoxDecoration(
        color: selected ? Colors.yellow[100] : Colors.white,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: selected ? Colors.orange : Colors.black38, width: selected ? 2 : 1),
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 2, offset: const Offset(1, 1))],
      ),
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(card.rank, style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: color, height: 1)),
            Text(card.suit.symbol, style: TextStyle(fontSize: 10, color: color, height: 1)),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyPile({VoidCallback? onTap, Widget? child}) {
    return GestureDetector(
      onTap: onTap,
      child: child ??
          Container(
            width: _cardW,
            height: _cardH,
            decoration: BoxDecoration(
              color: Colors.white12,
              borderRadius: BorderRadius.circular(5),
              border: Border.all(color: Colors.white30, width: 1.5),
            ),
          ),
    );
  }

  // ---------------------------------------------------------------------------
  // Build sections
  // ---------------------------------------------------------------------------

  Widget _buildStock() {
    return GestureDetector(
      onTap: _onStockTap,
      child: _stock.isEmpty
          ? _buildEmptyPile(
              child: Container(
                width: _cardW,
                height: _cardH,
                decoration: BoxDecoration(
                  color: Colors.white12,
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(color: Colors.white30, width: 1.5),
                ),
                child: const Center(child: Icon(Icons.refresh, color: Colors.white54, size: 20)),
              ),
            )
          : _buildCardBack(),
    );
  }

  Widget _buildWaste() {
    if (_waste.isEmpty) {
      return _buildEmptyPile();
    }
    final card = _waste.last;
    final isSelected = _selectedSource == 'waste';
    return GestureDetector(
      onTap: _onWasteTap,
      child: _buildCardFace(card, selected: isSelected),
    );
  }

  Widget _buildFoundation(int index) {
    final pile = _foundations[index];
    final suit = Suit.values[index];
    return GestureDetector(
      onTap: () => _onFoundationTap(index),
      child: pile.isEmpty
          ? Container(
              width: _cardW,
              height: _cardH,
              decoration: BoxDecoration(
                color: Colors.white12,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: Colors.white30, width: 1.5),
              ),
              child: Center(
                child: Text(
                  suit.symbol,
                  style: TextStyle(
                    fontSize: 20,
                    color: suit.isRed ? Colors.red[200] : Colors.white38,
                  ),
                ),
              ),
            )
          : _buildCardFace(pile.last),
    );
  }

  Widget _buildTableauColumn(int col) {
    final column = _tableau[col];
    if (column.isEmpty) {
      return GestureDetector(
        onTap: () => _onEmptyTableauTap(col),
        child: Container(
          width: _cardW,
          height: _cardH,
          decoration: BoxDecoration(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(5),
            border: Border.all(color: Colors.white24),
          ),
        ),
      );
    }

    // Build stacked cards
    double totalHeight = _cardH;
    for (int i = 0; i < column.length - 1; i++) {
      totalHeight += column[i].faceUp ? _stackOffset : _stackOffsetFaceDown;
    }

    final List<Widget> positioned = [];
    double topOffset = 0;
    for (int i = 0; i < column.length; i++) {
      final card = column[i];
      final isSelected = _selectedSource == 'tableau_$col' &&
          _selectedCardIndex != null &&
          i >= _selectedCardIndex!;

      final cardWidget = GestureDetector(
        onTap: () => _onTableauTap(col, i),
        child: card.faceUp ? _buildCardFace(card, selected: isSelected) : _buildCardBack(),
      );

      positioned.add(Positioned(top: topOffset, child: cardWidget));
      if (i < column.length - 1) {
        topOffset += card.faceUp ? _stackOffset : _stackOffsetFaceDown;
      }
    }

    return SizedBox(
      width: _cardW,
      height: totalHeight,
      child: Stack(children: positioned),
    );
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[800],
      appBar: AppBar(
        backgroundColor: Colors.green[900],
        foregroundColor: Colors.white,
        title: Text('Solitaire  |  Wins: $_wins'),
        actions: [
          TextButton.icon(
            onPressed: () => setState(_newGame),
            icon: const Icon(Icons.casino, color: Colors.white70, size: 18),
            label: const Text('New Game', style: TextStyle(color: Colors.white70)),
          ),
        ],
      ),
      body: SafeArea(
        bottom: true,
        top: false,
        child: _won ? _buildWinScreen() : _buildGameBody(),
        ),
    );
  }

  Widget _buildWinScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('🎉', style: TextStyle(fontSize: 64)),
          const SizedBox(height: 16),
          const Text('You Win!', style: TextStyle(fontSize: 36, color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Total wins: $_wins', style: const TextStyle(fontSize: 20, color: Colors.white70)),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => setState(_newGame),
            child: const Text('Play Again'),
          ),
        ],
      ),
    );
  }

  Widget _buildGameBody() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            // Top row: stock, waste, gap, 4 foundations
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildStock(),
                _buildWaste(),
                const SizedBox(width: 8),
                ...List.generate(4, (i) => _buildFoundation(i)),
              ],
            ),
            const SizedBox(height: 12),
            // Tableau
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(7, (col) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: _buildTableauColumn(col),
                  );
                }),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
