/// Pure Klondike Solitaire logic — no Flutter dependencies.
///
/// Standard rules: seven tableau columns dealt 1..7 with only the last
/// card of each face up, four foundations built A→K by suit, and a stock
/// turned to a waste pile that recycles when exhausted.
library;

import 'dart:math';

/// A card suit.
enum Suit {
  spades(symbol: '♠', isRed: false),
  hearts(symbol: '♥', isRed: true),
  diamonds(symbol: '♦', isRed: true),
  clubs(symbol: '♣', isRed: false);

  final String symbol;

  /// Red suits may only sit on black ones in the tableau, and vice versa.
  final bool isRed;

  const Suit({required this.symbol, required this.isRed});
}

/// Rank labels, indexed from Ace at 0 to King at 12.
const List<String> kRankLabels = [
  'A',
  '2',
  '3',
  '4',
  '5',
  '6',
  '7',
  '8',
  '9',
  '10',
  'J',
  'Q',
  'K',
];

/// A playing card.
class PlayingCard {
  final Suit suit;

  /// 0 is Ace, 12 is King.
  final int rank;

  bool faceUp;

  PlayingCard({required this.suit, required this.rank, this.faceUp = false});

  String get label => kRankLabels[rank];

  bool get isRed => suit.isRed;

  /// A short identifier such as `AS` or `10H`, used by tests and
  /// semantics.
  String get id => '$label${suit.name[0].toUpperCase()}';

  @override
  String toString() => '$label${suit.symbol}';
}

/// Where a card is being moved from.
enum PileKind { stock, waste, foundation, tableau }

/// A specific pile.
class PileRef {
  final PileKind kind;

  /// Which foundation or tableau column; 0 for stock and waste.
  final int index;

  const PileRef(this.kind, [this.index = 0]);

  @override
  bool operator ==(Object other) =>
      other is PileRef && other.kind == kind && other.index == index;

  @override
  int get hashCode => Object.hash(kind, index);

  @override
  String toString() => '${kind.name}$index';
}

/// A card the player has picked up, and where it came from.
class Selection {
  final PileRef from;

  /// Index within the source column of the topmost moving card.
  final int cardIndex;

  const Selection(this.from, this.cardIndex);

  @override
  bool operator ==(Object other) =>
      other is Selection && other.from == from && other.cardIndex == cardIndex;

  @override
  int get hashCode => Object.hash(from, cardIndex);
}

/// Every pile, with each card's face, as it was before a move.
class _Snapshot {
  final List<List<(PlayingCard, bool)>> piles;
  final int recycles;

  _Snapshot(this.piles, this.recycles);
}

/// A game of Klondike Solitaire.
class SolitaireGame {
  /// Cards turned from the stock at once.
  final int drawCount;

  final Random _random;

  final List<PlayingCard> _stock = [];
  final List<PlayingCard> _waste = [];
  final List<List<PlayingCard>> _foundations = List.generate(
    4,
    (_) => <PlayingCard>[],
  );
  final List<List<PlayingCard>> _tableau = List.generate(
    7,
    (_) => <PlayingCard>[],
  );

  Selection? _selection;

  int _moves = 0;

  /// Times the waste has been turned back into the stock.
  int _recycles = 0;

  /// States before each move, newest last, for [undo].
  final List<_Snapshot> _history = [];

  List<List<PlayingCard>> get _allPiles => [
    _stock,
    _waste,
    ..._foundations,
    ..._tableau,
  ];

  void _save() => _history.add(
    _Snapshot([
      for (final pile in _allPiles) [for (final c in pile) (c, c.faceUp)],
    ], _recycles),
  );

  bool get canUndo => _history.isNotEmpty;

  /// Takes back the last move — turning the stock included. Undoing counts
  /// as a move, so it cannot be used to lower a best.
  bool undo() {
    if (_history.isEmpty) return false;
    final snap = _history.removeLast();
    final piles = _allPiles;
    for (var i = 0; i < piles.length; i++) {
      piles[i]
        ..clear()
        ..addAll([for (final (card, up) in snap.piles[i]) card..faceUp = up]);
    }
    _recycles = snap.recycles;
    _selection = null;
    _moves++;
    return true;
  }

  SolitaireGame({this.drawCount = 1, Random? random})
    : _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from explicit piles, for tests.
  ///
  /// Cards are written as `AS`, `10H`, `QD`. A `-` prefix means face
  /// down.
  SolitaireGame.fromLayout({
    List<String> stock = const [],
    List<String> waste = const [],
    List<List<String>> foundations = const [],
    List<List<String>> tableau = const [],
    this.drawCount = 1,
    Random? random,
  }) : _random = random ?? Random() {
    _stock.addAll(stock.map((c) => _parse(c, defaultFaceUp: false)));
    _waste.addAll(waste.map((c) => _parse(c)));

    for (var i = 0; i < foundations.length && i < 4; i++) {
      _foundations[i].addAll(foundations[i].map((c) => _parse(c)));
    }
    for (var i = 0; i < tableau.length && i < 7; i++) {
      _tableau[i].addAll(tableau[i].map((c) => _parse(c)));
    }
  }

  static PlayingCard _parse(String text, {bool defaultFaceUp = true}) {
    var body = text;
    var faceUp = defaultFaceUp;

    if (body.startsWith('-')) {
      faceUp = false;
      body = body.substring(1);
    }

    final suitLetter = body[body.length - 1];
    final rankLabel = body.substring(0, body.length - 1);

    final suit = switch (suitLetter.toUpperCase()) {
      'S' => Suit.spades,
      'H' => Suit.hearts,
      'D' => Suit.diamonds,
      'C' => Suit.clubs,
      _ => throw ArgumentError('bad suit in "$text"'),
    };

    final rank = kRankLabels.indexOf(rankLabel.toUpperCase());
    if (rank < 0) throw ArgumentError('bad rank in "$text"');

    return PlayingCard(suit: suit, rank: rank, faceUp: faceUp);
  }

  List<PlayingCard> get stock => List.unmodifiable(_stock);

  List<PlayingCard> get waste => List.unmodifiable(_waste);

  List<List<PlayingCard>> get foundations =>
      List.unmodifiable(_foundations.map(List<PlayingCard>.unmodifiable));

  List<List<PlayingCard>> get tableau =>
      List.unmodifiable(_tableau.map(List<PlayingCard>.unmodifiable));

  Selection? get selection => _selection;

  int get moves => _moves;

  int get recycles => _recycles;

  int get stockCount => _stock.length;

  int get wasteCount => _waste.length;

  /// The card the player would play from the waste.
  PlayingCard? get wasteTop => _waste.isEmpty ? null : _waste.last;

  List<PlayingCard> foundation(int index) =>
      List.unmodifiable(_foundations[index]);

  List<PlayingCard> column(int index) => List.unmodifiable(_tableau[index]);

  /// Cards on the foundations, 52 when the game is won.
  int get foundationCount =>
      _foundations.fold(0, (sum, pile) => sum + pile.length);

  bool get isWon => foundationCount == 52;

  /// Whether [card] may go onto foundation [index].
  bool canPlaceOnFoundation(PlayingCard card, int index) {
    final pile = _foundations[index];

    if (pile.isEmpty) return card.rank == 0;
    if (pile.last.suit != card.suit) return false;

    return card.rank == pile.last.rank + 1;
  }

  /// The foundation [card] could go to, or null.
  int? foundationFor(PlayingCard card) {
    for (var i = 0; i < 4; i++) {
      if (canPlaceOnFoundation(card, i)) return i;
    }
    return null;
  }

  /// Whether [card] may go onto tableau column [index].
  bool canPlaceOnColumn(PlayingCard card, int index) {
    final pile = _tableau[index];

    // Only a King may start an empty column.
    if (pile.isEmpty) return card.rank == 12;

    final top = pile.last;
    if (!top.faceUp) return false;

    return card.isRed != top.isRed && card.rank == top.rank - 1;
  }

  /// Whether [cards] form a movable run: descending, alternating colour.
  ///
  /// The shipped version checked only the first card, so a column like
  /// 7♥-2♣-Q♦ moved onto an 8♠ as a unit. That is the central tableau
  /// rule and without it a player can relocate any pile at will.
  static bool isMovableRun(List<PlayingCard> cards) {
    for (final card in cards) {
      if (!card.faceUp) return false;
    }

    for (var i = 0; i + 1 < cards.length; i++) {
      final upper = cards[i];
      final lower = cards[i + 1];

      if (lower.rank != upper.rank - 1) return false;
      if (lower.isRed == upper.isRed) return false;
    }
    return true;
  }

  /// The cards that would move if [selection] were played.
  List<PlayingCard> cardsFor(Selection selection) {
    switch (selection.from.kind) {
      case PileKind.waste:
        return _waste.isEmpty ? const [] : [_waste.last];
      case PileKind.foundation:
        final pile = _foundations[selection.from.index];
        return pile.isEmpty ? const [] : [pile.last];
      case PileKind.tableau:
        final pile = _tableau[selection.from.index];
        if (selection.cardIndex < 0 || selection.cardIndex >= pile.length) {
          return const [];
        }
        return pile.sublist(selection.cardIndex);
      case PileKind.stock:
        return const [];
    }
  }

  /// Turns cards from the stock, recycling the waste when it is empty.
  ///
  /// Returns false only when there is nothing at all to turn.
  bool drawFromStock() {
    _selection = null;
    if (_stock.isEmpty && _waste.isEmpty) return false;
    _save();

    if (_stock.isEmpty) {
      // The waste goes back face down in the order it was turned.
      _stock.addAll(
        _waste.reversed.map((card) {
          card.faceUp = false;
          return card;
        }),
      );
      _waste.clear();
      _recycles++;
      _moves++;
      return true;
    }

    for (var i = 0; i < drawCount && _stock.isNotEmpty; i++) {
      final card = _stock.removeLast();
      card.faceUp = true;
      _waste.add(card);
    }
    _moves++;
    return true;
  }

  /// Picks up a card, or puts down the one already held.
  ///
  /// Returns true when something is now selected.
  bool select(PileRef from, [int cardIndex = -1]) {
    switch (from.kind) {
      case PileKind.stock:
        _selection = null;
        return false;

      case PileKind.waste:
        if (_waste.isEmpty) {
          _selection = null;
          return false;
        }
        final next = Selection(from, _waste.length - 1);
        _selection = _selection == next ? null : next;
        return _selection != null;

      case PileKind.foundation:
        final pile = _foundations[from.index];
        if (pile.isEmpty) {
          _selection = null;
          return false;
        }
        final next = Selection(from, pile.length - 1);
        _selection = _selection == next ? null : next;
        return _selection != null;

      case PileKind.tableau:
        final pile = _tableau[from.index];
        final index = cardIndex < 0 ? pile.length - 1 : cardIndex;

        if (index < 0 || index >= pile.length) {
          _selection = null;
          return false;
        }
        // A face-down card cannot be picked up, and neither can a run
        // that is not a proper sequence.
        if (!pile[index].faceUp) {
          _selection = null;
          return false;
        }
        if (!isMovableRun(pile.sublist(index))) {
          _selection = null;
          return false;
        }

        final next = Selection(from, index);
        _selection = _selection == next ? null : next;
        return _selection != null;
    }
  }

  /// Clears any selection.
  void clearSelection() => _selection = null;

  /// Whether the held cards could be dropped on [target].
  bool canDropOn(PileRef target) {
    final selection = _selection;
    if (selection == null) return false;
    if (selection.from == target) return false;

    final cards = cardsFor(selection);
    if (cards.isEmpty) return false;

    switch (target.kind) {
      case PileKind.foundation:
        // Only a single card ever goes to a foundation.
        if (cards.length != 1) return false;
        return canPlaceOnFoundation(cards.first, target.index);

      case PileKind.tableau:
        if (!isMovableRun(cards)) return false;
        return canPlaceOnColumn(cards.first, target.index);

      case PileKind.stock:
      case PileKind.waste:
        return false;
    }
  }

  /// Drops the held cards on [target].
  ///
  /// Returns false when the move is not legal; the selection is kept so
  /// the player can try somewhere else.
  bool moveTo(PileRef target) {
    final selection = _selection;
    if (selection == null) return false;
    if (!canDropOn(target)) return false;
    _save();

    final cards = cardsFor(selection);
    _removeFrom(selection);

    if (target.kind == PileKind.foundation) {
      _foundations[target.index].addAll(cards);
    } else {
      _tableau[target.index].addAll(cards);
    }

    _selection = null;
    _moves++;
    return true;
  }

  void _removeFrom(Selection selection) {
    switch (selection.from.kind) {
      case PileKind.waste:
        _waste.removeLast();
      case PileKind.foundation:
        _foundations[selection.from.index].removeLast();
      case PileKind.tableau:
        final pile = _tableau[selection.from.index];
        pile.removeRange(selection.cardIndex, pile.length);
        _turnUpTop(selection.from.index);
      case PileKind.stock:
        break;
    }
  }

  /// Turns the newly exposed card of a column face up.
  ///
  /// This happens automatically. The shipped version also flipped a
  /// face-down card when the player tapped it, which let them reveal the
  /// column without earning it.
  void _turnUpTop(int columnIndex) {
    final pile = _tableau[columnIndex];
    if (pile.isNotEmpty && !pile.last.faceUp) pile.last.faceUp = true;
  }

  /// Sends [card]'s pile straight to a foundation, for a double tap.
  ///
  /// Returns true when something moved.
  bool sendToFoundation(PileRef from, [int cardIndex = -1]) {
    final pile = switch (from.kind) {
      PileKind.waste => _waste,
      PileKind.tableau => _tableau[from.index],
      _ => const <PlayingCard>[],
    };
    if (pile.isEmpty) return false;

    final index = cardIndex < 0 ? pile.length - 1 : cardIndex;
    // Only the top card of a pile can go to a foundation.
    if (index != pile.length - 1) return false;

    final card = pile[index];
    if (!card.faceUp) return false;

    final destination = foundationFor(card);
    if (destination == null) return false;

    _selection = Selection(from, index);
    return moveTo(PileRef(PileKind.foundation, destination));
  }

  /// Moves every card it can to the foundations, repeatedly.
  ///
  /// Returns how many cards moved.
  int autoComplete() {
    var moved = 0;
    var progress = true;

    while (progress) {
      progress = false;

      if (sendToFoundation(const PileRef(PileKind.waste))) {
        moved++;
        progress = true;
      }

      for (var i = 0; i < 7; i++) {
        if (sendToFoundation(PileRef(PileKind.tableau, i))) {
          moved++;
          progress = true;
        }
      }
    }

    _selection = null;
    return moved;
  }

  /// Whether every card is face up, so the game can simply be run out.
  bool get canAutoComplete {
    if (isWon) return false;
    if (_stock.isNotEmpty) return false;
    if (_waste.length > 1) return false;

    for (final pile in _tableau) {
      for (final card in pile) {
        if (!card.faceUp) return false;
      }
    }
    return true;
  }

  /// Deals a fresh game.
  void newGame() {
    _history.clear();
    _stock.clear();
    _waste.clear();
    for (final pile in _foundations) {
      pile.clear();
    }
    for (final pile in _tableau) {
      pile.clear();
    }

    final deck = <PlayingCard>[
      for (final suit in Suit.values)
        for (var rank = 0; rank < 13; rank++)
          PlayingCard(suit: suit, rank: rank),
    ];
    deck.shuffle(_random);

    var next = 0;
    for (var col = 0; col < 7; col++) {
      for (var row = 0; row <= col; row++) {
        final card = deck[next++];
        // Only the last card of each column starts face up.
        card.faceUp = row == col;
        _tableau[col].add(card);
      }
    }

    for (var i = next; i < deck.length; i++) {
      deck[i].faceUp = false;
      _stock.add(deck[i]);
    }

    _selection = null;
    _moves = 0;
    _recycles = 0;
  }
}
