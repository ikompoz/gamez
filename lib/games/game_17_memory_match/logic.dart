/// Pure Memory Match logic — no Flutter dependencies, deterministic when
/// given a seeded [Random].
library;

import 'dart:math';

/// Board sizes. Each holds an even number of cards so every symbol pairs up.
enum MemoryLevel {
  easy(label: 'Easy', columns: 4, rows: 4),
  medium(label: 'Medium', columns: 4, rows: 5),
  hard(label: 'Hard', columns: 5, rows: 6);

  final String label;
  final int columns;
  final int rows;

  const MemoryLevel({
    required this.label,
    required this.columns,
    required this.rows,
  });

  int get cardCount => columns * rows;

  int get pairCount => cardCount ~/ 2;
}

/// One card on the board.
class MemoryCard {
  /// Which pair this card belongs to.
  final int symbol;

  bool faceUp;
  bool matched;

  MemoryCard({required this.symbol, this.faceUp = false, this.matched = false});

  /// True when the face is showing, for either reason.
  bool get isRevealed => faceUp || matched;
}

/// What a flip did.
enum FlipResult {
  /// The tap did nothing — already revealed, or two cards are pending.
  ignored,

  /// First card of a pair turned over.
  firstCard,

  /// Second card turned over and the two match.
  matched,

  /// Second card turned over and they do not match. The caller shows them
  /// briefly, then calls [MemoryGame.resolve].
  mismatched,
}

/// A Memory Match round: turn cards two at a time to find every pair.
class MemoryGame {
  final MemoryLevel level;
  final Random _random;

  late List<MemoryCard> _cards;

  /// Indices of the cards currently turned face up awaiting judgement.
  final List<int> _pending = [];

  int _moves = 0;
  int _pairsFound = 0;

  MemoryGame({this.level = MemoryLevel.easy, Random? random})
      : _random = random ?? Random() {
    _deal();
  }

  /// Builds a board from explicit symbols, for tests.
  MemoryGame.fromSymbols(
    List<int> symbols, {
    this.level = MemoryLevel.easy,
    Random? random,
  }) : _random = random ?? Random() {
    _cards = [for (final s in symbols) MemoryCard(symbol: s)];
  }

  List<MemoryCard> get cards => List.unmodifiable(_cards);

  /// Turned pairs, each worth two cards.
  int get moves => _moves;

  int get pairsFound => _pairsFound;

  int get pairCount => _cards.length ~/ 2;

  /// Indices awaiting judgement — at most two.
  List<int> get pending => List.unmodifiable(_pending);

  /// True while two mismatched cards are on show.
  bool get isResolving => _pending.length == 2;

  bool get isWon => _cards.isNotEmpty && _cards.every((c) => c.matched);

  MemoryCard cardAt(int index) => _cards[index];

  /// Turns the card at [index] face up.
  ///
  /// Returns what happened; the caller drives the delay before [resolve] on
  /// a mismatch.
  FlipResult flip(int index) {
    if (index < 0 || index >= _cards.length) return FlipResult.ignored;
    if (isWon) return FlipResult.ignored;

    // Two cards are already on show — they must be resolved first, or a fast
    // tapper could turn a third and lose track of the pair.
    if (_pending.length >= 2) return FlipResult.ignored;

    final card = _cards[index];
    if (card.isRevealed) return FlipResult.ignored;

    card.faceUp = true;
    _pending.add(index);

    if (_pending.length == 1) return FlipResult.firstCard;

    // A move is a completed pair-turn, which is the count players compare.
    _moves++;

    final a = _cards[_pending[0]];
    final b = _cards[_pending[1]];
    if (a.symbol != b.symbol) return FlipResult.mismatched;

    a.matched = true;
    b.matched = true;
    _pairsFound++;
    _pending.clear();
    return FlipResult.matched;
  }

  /// Turns the two mismatched cards back over.
  ///
  /// Safe to call when nothing is pending, so a late timer cannot corrupt
  /// the board.
  bool resolve() {
    if (_pending.length < 2) return false;

    for (final index in _pending) {
      final card = _cards[index];
      if (!card.matched) card.faceUp = false;
    }
    _pending.clear();
    return true;
  }

  /// Deals a fresh shuffled board.
  void newGame() {
    _deal();
    _pending.clear();
    _moves = 0;
    _pairsFound = 0;
  }

  void _deal() {
    final symbols = [
      for (var i = 0; i < level.pairCount; i++) ...[i, i],
    ];
    symbols.shuffle(_random);
    _cards = [for (final s in symbols) MemoryCard(symbol: s)];
  }
}
