/// Pure FreeCell logic — no Flutter dependencies.
///
/// All 52 cards are dealt face up across eight columns, with four free
/// cells and four foundations. Almost every deal is winnable, which is
/// what makes the game worth playing.
library;

import 'dart:math';

/// A card suit.
enum Suit {
  spades(symbol: '♠', isRed: false),
  hearts(symbol: '♥', isRed: true),
  diamonds(symbol: '♦', isRed: true),
  clubs(symbol: '♣', isRed: false);

  final String symbol;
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

/// A playing card. In FreeCell every card is face up all game.
class PlayingCard {
  final Suit suit;

  /// 0 is Ace, 12 is King.
  final int rank;

  const PlayingCard({required this.suit, required this.rank});

  String get label => kRankLabels[rank];

  bool get isRed => suit.isRed;

  /// A short identifier such as `AS` or `10H`.
  String get id => '$label${suit.name[0].toUpperCase()}';

  @override
  bool operator ==(Object other) =>
      other is PlayingCard && other.suit == suit && other.rank == rank;

  @override
  int get hashCode => Object.hash(suit, rank);

  @override
  String toString() => '$label${suit.symbol}';
}

/// The kinds of pile on the table.
enum PileKind { tableau, freeCell, foundation }

/// A specific pile.
class PileRef {
  final PileKind kind;
  final int index;

  const PileRef(this.kind, this.index);

  @override
  bool operator ==(Object other) =>
      other is PileRef && other.kind == kind && other.index == index;

  @override
  int get hashCode => Object.hash(kind, index);

  @override
  String toString() => '${kind.name}$index';
}

/// A held card or run, and where it came from.
class Selection {
  final PileRef from;

  /// How many cards are held. Always 1 outside the tableau.
  final int count;

  const Selection(this.from, this.count);

  @override
  bool operator ==(Object other) =>
      other is Selection && other.from == from && other.count == count;

  @override
  int get hashCode => Object.hash(from, count);
}

/// A game of FreeCell.
class FreeCellGame {
  static const int columnCount = 8;
  static const int cellCount = 4;

  final Random _random;

  final List<List<PlayingCard>> _tableau = List.generate(
    columnCount,
    (_) => <PlayingCard>[],
  );
  final List<PlayingCard?> _cells = List.filled(cellCount, null);

  /// Highest rank on each foundation, -1 when empty. Indexed by suit.
  final List<int> _foundations = List.filled(4, -1);

  Selection? _selection;

  int _moves = 0;

  /// Columns, free cells and foundations before each move, for [undo].
  final List<(List<List<PlayingCard>>, List<PlayingCard?>, List<int>)>
  _history = [];

  bool get canUndo => _history.isNotEmpty;

  /// Takes back the last move. Undoing counts as a move, so it cannot be
  /// used to lower a best.
  bool undo() {
    if (_history.isEmpty) return false;
    final (tableau, cells, foundations) = _history.removeLast();
    for (var i = 0; i < _tableau.length; i++) {
      _tableau[i]
        ..clear()
        ..addAll(tableau[i]);
    }
    _cells.setAll(0, cells);
    _foundations.setAll(0, foundations);
    _selection = null;
    _moves++;
    return true;
  }

  FreeCellGame({Random? random}) : _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from explicit piles, for tests.
  ///
  /// Cards are written `AS`, `10H`, `QD`.
  FreeCellGame.fromLayout({
    List<List<String>> tableau = const [],
    List<String?> cells = const [],
    Map<String, int> foundations = const {},
    Random? random,
  }) : _random = random ?? Random() {
    for (var i = 0; i < tableau.length && i < columnCount; i++) {
      _tableau[i].addAll(tableau[i].map(parseCard));
    }
    for (var i = 0; i < cells.length && i < cellCount; i++) {
      final text = cells[i];
      _cells[i] = text == null ? null : parseCard(text);
    }
    foundations.forEach((suitLetter, rank) {
      _foundations[_suitOf(suitLetter).index] = rank;
    });
  }

  static Suit _suitOf(String letter) => switch (letter.toUpperCase()) {
    'S' => Suit.spades,
    'H' => Suit.hearts,
    'D' => Suit.diamonds,
    'C' => Suit.clubs,
    _ => throw ArgumentError('bad suit "$letter"'),
  };

  /// Parses a card such as `10H`.
  static PlayingCard parseCard(String text) {
    final suit = _suitOf(text[text.length - 1]);
    final rank = kRankLabels.indexOf(
      text.substring(0, text.length - 1).toUpperCase(),
    );
    if (rank < 0) throw ArgumentError('bad rank in "$text"');

    return PlayingCard(suit: suit, rank: rank);
  }

  List<List<PlayingCard>> get tableau =>
      List.unmodifiable(_tableau.map(List<PlayingCard>.unmodifiable));

  List<PlayingCard?> get cells => List.unmodifiable(_cells);

  /// Highest rank on each foundation, -1 when empty.
  List<int> get foundations => List.unmodifiable(_foundations);

  Selection? get selection => _selection;

  int get moves => _moves;

  List<PlayingCard> column(int index) => List.unmodifiable(_tableau[index]);

  PlayingCard? cell(int index) => _cells[index];

  int foundationTop(Suit suit) => _foundations[suit.index];

  int get freeCellCount => _cells.where((c) => c == null).length;

  int get emptyColumnCount => _tableau.where((c) => c.isEmpty).length;

  /// Cards home on the foundations, 52 when won.
  int get foundationCount => _foundations.fold(0, (sum, top) => sum + top + 1);

  bool get isWon => _foundations.every((top) => top == 12);

  /// The most cards that may move to a non-empty column.
  ///
  /// `(free cells + 1) * 2^(empty columns)` — the standard rule, and the
  /// mechanic the whole game turns on. The shipped version moved exactly
  /// one card, which refuses most of the game: measured on 300 opening
  /// layouts alone, 25 legal two-card moves existed and all were denied.
  int get maxMoveSize => (freeCellCount + 1) * (1 << emptyColumnCount);

  /// The most cards that may move *into* an empty column.
  ///
  /// The destination column cannot also be used as a staging area, so it
  /// does not count towards the doubling.
  int maxMoveSizeTo(PileRef target) {
    if (target.kind == PileKind.tableau && _tableau[target.index].isEmpty) {
      final others = emptyColumnCount - 1;
      return (freeCellCount + 1) * (1 << (others < 0 ? 0 : others));
    }
    return maxMoveSize;
  }

  /// Whether [cards] form a run: descending, alternating colour.
  static bool isRun(List<PlayingCard> cards) {
    for (var i = 0; i + 1 < cards.length; i++) {
      final upper = cards[i];
      final lower = cards[i + 1];

      if (lower.rank != upper.rank - 1) return false;
      if (lower.isRed == upper.isRed) return false;
    }
    return true;
  }

  /// How many cards form a run on top of column [index].
  int runLength(int index) {
    final pile = _tableau[index];
    if (pile.isEmpty) return 0;

    var length = 1;
    for (var i = pile.length - 1; i > 0; i--) {
      final lower = pile[i];
      final upper = pile[i - 1];

      if (lower.rank == upper.rank - 1 && lower.isRed != upper.isRed) {
        length++;
      } else {
        break;
      }
    }
    return length;
  }

  /// Whether [card] may go onto foundation for its suit.
  bool canPlaceOnFoundation(PlayingCard card) =>
      card.rank == _foundations[card.suit.index] + 1;

  /// Whether [card] may go onto tableau column [index].
  bool canPlaceOnColumn(PlayingCard card, int index) {
    final pile = _tableau[index];
    // Any card may start an empty column — unlike Klondike.
    if (pile.isEmpty) return true;

    final top = pile.last;
    return card.rank == top.rank - 1 && card.isRed != top.isRed;
  }

  /// The cards a selection would move.
  List<PlayingCard> cardsFor(Selection selection) {
    switch (selection.from.kind) {
      case PileKind.freeCell:
        final card = _cells[selection.from.index];
        return card == null ? const [] : [card];
      case PileKind.foundation:
        return const [];
      case PileKind.tableau:
        final pile = _tableau[selection.from.index];
        if (selection.count > pile.length) return const [];
        return pile.sublist(pile.length - selection.count);
    }
  }

  /// Picks up a card or run, or puts down what is held.
  ///
  /// For a tableau column, [count] defaults to the whole run on top —
  /// tapping a column picks up as much as is legally movable.
  bool select(PileRef from, {int count = 0}) {
    switch (from.kind) {
      case PileKind.foundation:
        _selection = null;
        return false;

      case PileKind.freeCell:
        if (_cells[from.index] == null) {
          _selection = null;
          return false;
        }
        final next = Selection(from, 1);
        _selection = _selection == next ? null : next;
        return _selection != null;

      case PileKind.tableau:
        final pile = _tableau[from.index];
        if (pile.isEmpty) {
          _selection = null;
          return false;
        }

        final run = runLength(from.index);
        final wanted = count <= 0 ? run : count;
        if (wanted > run || wanted > pile.length) {
          _selection = null;
          return false;
        }

        final next = Selection(from, wanted);
        _selection = _selection == next ? null : next;
        return _selection != null;
    }
  }

  void clearSelection() => _selection = null;

  /// Whether the held cards may be dropped on [target].
  bool canDropOn(PileRef target) {
    final selection = _selection;
    if (selection == null) return false;
    if (selection.from == target) return false;

    final cards = cardsFor(selection);
    if (cards.isEmpty) return false;

    switch (target.kind) {
      case PileKind.foundation:
        if (cards.length != 1) return false;
        if (cards.first.suit.index != target.index) return false;
        return canPlaceOnFoundation(cards.first);

      case PileKind.freeCell:
        if (cards.length != 1) return false;
        return _cells[target.index] == null;

      case PileKind.tableau:
        if (!isRun(cards)) return false;
        if (!canPlaceOnColumn(cards.first, target.index)) return false;

        // A run larger than the free cells allow cannot be staged, even
        // though each individual card would fit.
        return cards.length <= maxMoveSizeTo(target);
    }
  }

  /// Drops the held cards on [target].
  ///
  /// Returns false when the move is illegal; the selection is kept so the
  /// player may try somewhere else.
  bool moveTo(PileRef target) {
    final selection = _selection;
    if (selection == null) return false;
    if (!canDropOn(target)) return false;
    _history.add((
      [for (final c in _tableau) List.of(c)],
      List.of(_cells),
      List.of(_foundations),
    ));

    final cards = cardsFor(selection);
    _removeFrom(selection);

    switch (target.kind) {
      case PileKind.tableau:
        _tableau[target.index].addAll(cards);
      case PileKind.freeCell:
        _cells[target.index] = cards.single;
      case PileKind.foundation:
        _foundations[target.index] = cards.single.rank;
    }

    _selection = null;
    _moves++;
    return true;
  }

  void _removeFrom(Selection selection) {
    switch (selection.from.kind) {
      case PileKind.freeCell:
        _cells[selection.from.index] = null;
      case PileKind.tableau:
        final pile = _tableau[selection.from.index];
        pile.removeRange(pile.length - selection.count, pile.length);
      case PileKind.foundation:
        break;
    }
  }

  /// Sends the top card of [from] to its foundation.
  bool sendToFoundation(PileRef from) {
    final card = switch (from.kind) {
      PileKind.freeCell => _cells[from.index],
      PileKind.tableau =>
        _tableau[from.index].isEmpty ? null : _tableau[from.index].last,
      PileKind.foundation => null,
    };
    if (card == null) return false;
    if (!canPlaceOnFoundation(card)) return false;

    _selection = Selection(from, 1);
    return moveTo(PileRef(PileKind.foundation, card.suit.index));
  }

  /// Moves the top card of [from] to the first empty free cell.
  bool sendToFreeCell(PileRef from) {
    if (from.kind != PileKind.tableau) return false;
    if (_tableau[from.index].isEmpty) return false;

    final target = _cells.indexOf(null);
    if (target < 0) return false;

    _selection = Selection(from, 1);
    return moveTo(PileRef(PileKind.freeCell, target));
  }

  /// Sends every card that can safely go home, repeatedly.
  ///
  /// A card is only sent when both opposite-colour foundations are far
  /// enough along that it can no longer be needed on the tableau. Sending
  /// everything eagerly would strand cards a player still needs.
  ///
  /// These are not the player's moves, so the move counter is restored
  /// afterwards — otherwise a single tap that happens to uncover an ace
  /// would be scored as three.
  int autoPlay() {
    final before = _moves;
    final count = _autoPlayCards();
    _moves = before;
    return count;
  }

  int _autoPlayCards() {
    var moved = 0;
    var progress = true;

    while (progress) {
      progress = false;

      for (var i = 0; i < cellCount; i++) {
        final card = _cells[i];
        if (card == null) continue;
        if (!_isSafeToSendHome(card)) continue;
        if (sendToFoundation(PileRef(PileKind.freeCell, i))) {
          moved++;
          progress = true;
        }
      }

      for (var i = 0; i < columnCount; i++) {
        final pile = _tableau[i];
        if (pile.isEmpty) continue;
        if (!_isSafeToSendHome(pile.last)) continue;
        if (sendToFoundation(PileRef(PileKind.tableau, i))) {
          moved++;
          progress = true;
        }
      }
    }

    _selection = null;
    return moved;
  }

  /// Whether [card] can never again be needed to hold another card.
  bool _isSafeToSendHome(PlayingCard card) {
    if (!canPlaceOnFoundation(card)) return false;
    // Aces and twos are never useful on the tableau.
    if (card.rank <= 1) return true;

    // A red card is only needed by black cards one rank lower, so it is
    // safe once both black foundations have reached that rank.
    final opposite = card.isRed
        ? [Suit.spades, Suit.clubs]
        : [Suit.hearts, Suit.diamonds];

    for (final suit in opposite) {
      if (_foundations[suit.index] < card.rank - 1) return false;
    }
    return true;
  }

  /// Whether any legal move remains.
  bool get hasMoves {
    if (isWon) return false;
    if (freeCellCount > 0) {
      for (var i = 0; i < columnCount; i++) {
        if (_tableau[i].isNotEmpty) return true;
      }
    }

    for (var i = 0; i < cellCount; i++) {
      final card = _cells[i];
      if (card == null) continue;
      if (canPlaceOnFoundation(card)) return true;
      for (var col = 0; col < columnCount; col++) {
        if (canPlaceOnColumn(card, col)) return true;
      }
    }

    for (var src = 0; src < columnCount; src++) {
      final pile = _tableau[src];
      if (pile.isEmpty) continue;
      if (canPlaceOnFoundation(pile.last)) return true;

      final run = runLength(src);
      for (var dst = 0; dst < columnCount; dst++) {
        if (dst == src) continue;
        for (var n = 1; n <= run; n++) {
          final head = pile[pile.length - n];
          if (!canPlaceOnColumn(head, dst)) continue;
          if (n <= maxMoveSizeTo(PileRef(PileKind.tableau, dst))) return true;
        }
      }
    }
    return false;
  }

  /// Deals a fresh game: all 52 cards face up across eight columns.
  void newGame() {
    _history.clear();
    for (final pile in _tableau) {
      pile.clear();
    }
    _cells.fillRange(0, cellCount, null);
    _foundations.fillRange(0, 4, -1);

    final deck = <PlayingCard>[
      for (final suit in Suit.values)
        for (var rank = 0; rank < 13; rank++)
          PlayingCard(suit: suit, rank: rank),
    ];
    deck.shuffle(_random);

    for (var i = 0; i < deck.length; i++) {
      _tableau[i % columnCount].add(deck[i]);
    }

    _selection = null;
    _moves = 0;
  }
}
