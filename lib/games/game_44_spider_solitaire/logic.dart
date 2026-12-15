/// Pure Spider Solitaire logic — no Flutter dependencies.
///
/// The one-suit variant: 104 cards, eight copies of each rank, all spades.
/// Ten tableau columns, five stock deals of ten, and eight complete
/// King-to-Ace runs to find.
///
/// One suit removes the suit-matching rule but not the game: the whole
/// difficulty is in the face-down cards and in not burying a rank you
/// still need.
library;

import 'dart:math';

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

/// Ranks per suit.
const int kRankCount = 13;

/// A single card. Spider needs only a rank — every card is a spade.
class SpiderCard {
  /// 0 is Ace, 12 is King.
  final int rank;

  /// Whether the player can see this card's face.
  bool faceUp;

  SpiderCard(this.rank, {this.faceUp = false});

  String get label => kRankLabels[rank];

  @override
  String toString() => faceUp ? '$label♠' : '##'; // l10n-ignore
}

/// A record of one reversible action, used by [SpiderGame.undo].
///
/// Undo is not a convenience here. Spider deals ten cards onto the tableau
/// with no way to refuse them, and a single bad move can bury a rank under
/// a card that will never lift. Without undo a deal can become unwinnable
/// on move three, and the only remedy the shipped version offered was
/// starting over.
class _Undo {
  final int fromColumn;
  final int toColumn;
  final int count;

  /// True when the move exposed a face-down card that must be re-hidden.
  final bool flipped;

  /// Set when the move completed a run, so undo can put it back.
  final bool completedRun;

  const _Undo({
    required this.fromColumn,
    required this.toColumn,
    required this.count,
    required this.flipped,
    required this.completedRun,
  });
}

/// Spider Solitaire, one suit.
class SpiderGame {
  /// Tableau columns.
  static const int columnCount = 10;

  /// Complete King-to-Ace runs needed to win.
  static const int runsToWin = 8;

  /// Cards in a full run.
  static const int runLength = kRankCount;

  /// Copies of each rank in a one-suit deck.
  static const int copiesPerRank = 8;

  /// Total cards.
  static const int deckSize = kRankCount * copiesPerRank;

  final Random _random;

  late List<List<SpiderCard>> _tableau;

  /// Undealt stock, in groups of ten.
  late List<List<SpiderCard>> _stock;

  int _completedRuns = 0;
  int _moves = 0;
  int? _selectedColumn;
  int? _selectedIndex;

  final List<_Undo> _history = [];

  SpiderGame({Random? random}) : _random = random ?? Random() {
    newGame();
  }

  /// Builds a game from explicit columns. For tests and puzzle setups.
  ///
  /// [stock] defaults to empty so a fixture is not accidentally rescued by
  /// a deal it did not ask for.
  factory SpiderGame.fromColumns(
    List<List<SpiderCard>> columns, {
    List<List<SpiderCard>> stock = const [],
    int completedRuns = 0,
  }) {
    final game = SpiderGame(random: Random(0));
    game._tableau = [
      for (var i = 0; i < columnCount; i++)
        i < columns.length ? List.of(columns[i]) : <SpiderCard>[],
    ];
    game._stock = [for (final group in stock) List.of(group)];
    game._completedRuns = completedRuns;
    game._moves = 0;
    game._history.clear();
    game._selectedColumn = null;
    game._selectedIndex = null;
    return game;
  }

  /// Deals a fresh game.
  void newGame() {
    final deck = <SpiderCard>[
      for (var copy = 0; copy < copiesPerRank; copy++)
        for (var rank = 0; rank < kRankCount; rank++) SpiderCard(rank),
    ];
    deck.shuffle(_random);

    // Four columns of six and six of five — 54 cards, the standard deal.
    _tableau = List.generate(columnCount, (_) => <SpiderCard>[]);
    var index = 0;
    for (var col = 0; col < columnCount; col++) {
      final count = col < 4 ? 6 : 5;
      for (var i = 0; i < count; i++) {
        _tableau[col].add(deck[index++]);
      }
      _tableau[col].last.faceUp = true;
    }

    // The remaining 50 cards form five deals of ten.
    _stock = [];
    while (index < deck.length) {
      _stock.add([for (var i = 0; i < columnCount; i++) deck[index++]]);
    }

    _completedRuns = 0;
    _moves = 0;
    _selectedColumn = null;
    _selectedIndex = null;
    _history.clear();
  }

  // ── Reading the board ──────────────────────────────────────────────────

  /// A read-only view of column [index].
  List<SpiderCard> column(int index) => List.unmodifiable(_tableau[index]);

  /// Number of stock deals remaining.
  int get stockDealsLeft => _stock.length;

  /// Complete runs removed so far.
  int get completedRuns => _completedRuns;

  /// Player moves made. Stock deals and auto-removed runs do not count.
  int get moves => _moves;

  /// The column currently held, or null.
  int? get selectedColumn => _selectedColumn;

  /// The index within [selectedColumn] where the held run begins.
  int? get selectedIndex => _selectedIndex;

  /// How many cards are held, or 0 when nothing is selected.
  int get selectedCount => _selectedColumn == null
      ? 0
      : _tableau[_selectedColumn!].length - _selectedIndex!;

  /// True once all eight runs are complete.
  bool get isWon => _completedRuns == runsToWin;

  /// Whether undo would do anything.
  bool get canUndo => _history.isNotEmpty;

  /// Face-down cards still hidden.
  int get hiddenCards =>
      _tableau.fold(0, (n, col) => n + col.where((c) => !c.faceUp).length);

  // ── Rules ──────────────────────────────────────────────────────────────

  /// Length of the descending face-up run ending the column at [from].
  ///
  /// One suit means only the ranks matter; in the four-suit game this would
  /// also require a matching suit.
  int runLengthAt(int col, int from) {
    final cards = _tableau[col];
    if (from < 0 || from >= cards.length) return 0;
    if (!cards[from].faceUp) return 0;
    var length = 1;
    for (var i = from + 1; i < cards.length; i++) {
      if (!cards[i].faceUp) break;
      if (cards[i].rank != cards[i - 1].rank - 1) break;
      length++;
    }
    return length;
  }

  /// Whether the cards from [from] to the end of [col] can be picked up.
  ///
  /// They must be face up and strictly descending with no gaps, and they
  /// must run all the way to the bottom of the column — a run with anything
  /// sitting on top of it is pinned.
  bool canPickUp(int col, int from) {
    if (col < 0 || col >= columnCount) return false;
    final cards = _tableau[col];
    if (from < 0 || from >= cards.length) return false;
    if (!cards[from].faceUp) return false;
    return runLengthAt(col, from) == cards.length - from;
  }

  /// Whether a run whose lowest card is [rank] may land on column [target].
  ///
  /// The rule the shipped version did not have: a run lands only on a card
  /// exactly one rank higher, or on an empty column. Measured against the
  /// shipped code, all 169 rank pairs were accepted where 12 are legal —
  /// a King could be placed on an Ace.
  bool canPlaceRank(int rank, int target) {
    if (target < 0 || target >= columnCount) return false;
    final cards = _tableau[target];
    if (cards.isEmpty) return true;
    final top = cards.last;
    if (!top.faceUp) return false;
    return top.rank == rank + 1;
  }

  /// Whether the held run may move to [target].
  bool canDropOn(int target) {
    if (_selectedColumn == null) return false;
    if (_selectedColumn == target) return false;
    final held = _tableau[_selectedColumn!][_selectedIndex!];
    return canPlaceRank(held.rank, target);
  }

  // ── Selection ──────────────────────────────────────────────────────────

  /// Picks up the run at [col] starting at [from], or drops what is held.
  ///
  /// Tapping the held run again releases it, so a mis-tap costs nothing.
  bool select(int col, int from) {
    if (_selectedColumn == col && _selectedIndex == from) {
      clearSelection();
      return true;
    }
    if (!canPickUp(col, from)) return false;
    _selectedColumn = col;
    _selectedIndex = from;
    return true;
  }

  /// Picks up the longest movable run at the end of [col].
  ///
  /// What a player means by tapping a column rather than a specific card.
  bool selectLongestRun(int col) {
    if (col < 0 || col >= columnCount) return false;
    final cards = _tableau[col];
    if (cards.isEmpty) return false;
    var from = cards.length - 1;
    while (from > 0 && canPickUp(col, from - 1)) {
      from--;
    }
    return select(col, from);
  }

  /// Picks up from the tapped card, falling back to the longest run.
  ///
  /// Cards overlap, so a tap usually lands on a buried card even when the
  /// player meant the run below it. Taking the tapped card when that is
  /// legal and the longest run otherwise matches what the tap looked like
  /// either way.
  bool selectLongestRunAt(int col, int from) {
    if (canPickUp(col, from)) return select(col, from);
    return selectLongestRun(col);
  }

  void clearSelection() {
    _selectedColumn = null;
    _selectedIndex = null;
  }

  // ── Moves ──────────────────────────────────────────────────────────────

  /// Moves the held run to [target]. Returns false when the move is illegal.
  bool moveTo(int target) {
    if (!canDropOn(target)) return false;

    final from = _selectedColumn!;
    final at = _selectedIndex!;
    final source = _tableau[from];
    final count = source.length - at;

    _tableau[target].addAll(source.sublist(at));
    source.removeRange(at, source.length);

    final flipped = source.isNotEmpty && !source.last.faceUp;
    if (flipped) source.last.faceUp = true;

    clearSelection();
    _moves++;

    final completed = _collectRun(target);
    _history.add(
      _Undo(
        fromColumn: from,
        toColumn: target,
        count: count,
        flipped: flipped,
        completedRun: completed,
      ),
    );
    return true;
  }

  /// Convenience: pick up the longest run at [from] and move it to [to].
  bool moveRun(int from, int to) {
    final saved = _selectedColumn;
    final savedIndex = _selectedIndex;
    if (!selectLongestRun(from)) {
      _selectedColumn = saved;
      _selectedIndex = savedIndex;
      return false;
    }
    if (moveTo(to)) return true;
    _selectedColumn = saved;
    _selectedIndex = savedIndex;
    return false;
  }

  /// Removes a completed King-to-Ace run from [col], if one is there.
  ///
  /// Returns whether a run was taken.
  bool _collectRun(int col) {
    final cards = _tableau[col];
    if (cards.length < runLength) return false;
    final start = cards.length - runLength;
    for (var i = start; i < cards.length; i++) {
      if (!cards[i].faceUp) return false;
      if (cards[i].rank != kRankCount - 1 - (i - start)) return false;
    }
    cards.removeRange(start, cards.length);
    if (cards.isNotEmpty && !cards.last.faceUp) cards.last.faceUp = true;
    _completedRuns++;
    return true;
  }

  /// Whether a stock deal is currently allowed.
  ///
  /// Standard Spider forbids dealing onto an empty column: ten cards would
  /// land face up with nothing under them and the empty column — the most
  /// valuable thing on the board — would be spent for nothing. The shipped
  /// version dealt unconditionally.
  bool get canDeal => _stock.isNotEmpty && !_tableau.any((col) => col.isEmpty);

  /// True when the stock is gone but an empty column is blocking the deal.
  bool get isBlockedByEmptyColumn =>
      _stock.isNotEmpty && _tableau.any((col) => col.isEmpty);

  /// Deals one card onto every column. Returns false when not allowed.
  bool deal() {
    if (!canDeal) return false;
    final group = _stock.removeAt(0);
    for (var col = 0; col < columnCount; col++) {
      _tableau[col].add(group[col]..faceUp = true);
    }
    clearSelection();

    // A deal can finish a run — the shipped version checked for a win only
    // inside a move, so a deal that completed the eighth run left the game
    // sitting on a finished board saying nothing.
    for (var col = 0; col < columnCount; col++) {
      while (_collectRun(col)) {}
    }

    // Dealing is not undoable: putting ten cards back would have to restore
    // whatever runs the deal completed and whichever cards it covered, and
    // no real Spider offers it either.
    _history.clear();
    return true;
  }

  /// Undoes the last move. Returns false when there is nothing to undo.
  bool undo() {
    if (_history.isEmpty) return false;
    final last = _history.removeLast();
    final source = _tableau[last.fromColumn];
    final target = _tableau[last.toColumn];

    if (last.completedRun) {
      // The run left the board when it completed, so rebuild it before
      // moving the cards back.
      for (var rank = kRankCount - 1; rank >= 0; rank--) {
        target.add(SpiderCard(rank, faceUp: true));
      }
      _completedRuns--;
    }

    if (last.flipped && source.isNotEmpty) source.last.faceUp = false;

    final at = target.length - last.count;
    source.addAll(target.sublist(at));
    target.removeRange(at, target.length);

    clearSelection();
    _moves--;
    return true;
  }

  // ── Board state ────────────────────────────────────────────────────────

  /// Every legal move on the board, as `(fromColumn, toColumn)` pairs.
  ///
  /// A move onto an empty column is only reported when it uncovers
  /// something: shuffling a run between two empty columns is legal and
  /// infinite, so counting it would make [hasMoves] always true.
  List<(int, int)> availableMoves() {
    final moves = <(int, int)>[];
    for (var from = 0; from < columnCount; from++) {
      final cards = _tableau[from];
      if (cards.isEmpty) continue;

      var start = cards.length - 1;
      while (start > 0 && canPickUp(from, start - 1)) {
        start--;
      }
      final movesWholeColumn = start == 0;
      final rank = cards[start].rank;

      for (var to = 0; to < columnCount; to++) {
        if (to == from) continue;
        if (!canPlaceRank(rank, to)) continue;
        if (_tableau[to].isEmpty && movesWholeColumn) continue;
        moves.add((from, to));
      }
    }
    return moves;
  }

  /// Whether the player can still do anything at all.
  ///
  /// The shipped version had no such check, so a dead board looked exactly
  /// like a live one and the player was left tapping.
  bool get hasMoves => canDeal || availableMoves().isNotEmpty;

  /// True when the game is over with the board unsolved.
  bool get isStuck => !isWon && !hasMoves && !canUndo;

  /// A score in the usual Spider style: 500 at the start, one off per move,
  /// 100 for each completed run.
  int get score => 500 - _moves + _completedRuns * 100;
}
