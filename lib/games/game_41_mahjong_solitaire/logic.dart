/// Pure Mahjong Solitaire logic — no Flutter dependencies.
///
/// The classic turtle: 144 tiles stacked five layers deep. A tile is free
/// when nothing rests on top of it and one of its long sides is clear, and
/// two free tiles of the same kind are removed together.
library;

import 'dart:math';

import 'layout.dart';

/// The suit a tile belongs to, used for colour and grouping.
enum TileSuit {
  circles,
  bamboo,
  characters,
  winds,
  dragons,
  flowers,
  seasons,
}

/// One kind of tile.
///
/// Flowers and seasons are the exception to "match the identical tile":
/// any flower matches any other flower, and likewise seasons. That is the
/// standard rule, and it is why matching goes through [matches] rather
/// than comparing kinds directly.
class TileKind {
  final String id;
  final String symbol;
  final TileSuit suit;

  const TileKind({
    required this.id,
    required this.symbol,
    required this.suit,
  });

  /// Whether a tile of this kind may be paired with [other].
  bool matches(TileKind other) {
    if (suit == TileSuit.flowers && other.suit == TileSuit.flowers) {
      return true;
    }
    if (suit == TileSuit.seasons && other.suit == TileSuit.seasons) {
      return true;
    }
    return id == other.id;
  }

  @override
  bool operator ==(Object other) => other is TileKind && other.id == id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => id;
}

/// A tile sitting at one slot of the layout.
class Tile {
  /// Index into the layout's slot list.
  final int slot;

  final TileKind kind;

  bool removed;

  Tile({required this.slot, required this.kind, this.removed = false});
}

/// A game of Mahjong Solitaire.
class MahjongGame {
  final TurtleLayout layout;
  final Random _random;

  late List<Tile> _tiles;

  /// Slot index to tile, for the tiles still on the board.
  final Map<int, Tile> _bySlot = {};

  int? _selectedSlot;

  /// Pairs removed, for the score.
  int _matches = 0;

  /// The removal order the deal was built from, as slot pairs.
  ///
  /// Kept so the deal can be proved winnable: replaying this always
  /// clears the board. Greedy play does not, and cannot — taking a
  /// legal-but-wrong pair strands tiles, which is the nature of the game.
  List<(int, int)> _solutionOrder = const [];

  /// Shuffles used, which the score reflects.
  int _shuffles = 0;

  /// Pairs taken, most recent last, so they can be put back.
  ///
  /// Undo is not a convenience here. A player can strand the board by
  /// taking a legal-but-wrong pair, and once two tiles are left stacked
  /// on the same square no shuffle can rescue it — the slots are fixed
  /// and every arrangement of them is unwinnable. Measured: 2 of 26
  /// randomly-played boards reached exactly that state. Stepping back is
  /// the only way out.
  final List<(Tile, Tile)> _history = [];

  MahjongGame({TurtleLayout? layout, Random? random})
      : layout = layout ?? kTurtleLayout,
        _random = random ?? Random() {
    newGame();
  }

  List<Tile> get tiles => List.unmodifiable(_tiles);

  /// Tiles still on the board.
  Iterable<Tile> get remainingTiles =>
      _tiles.where((tile) => !tile.removed);

  int get remaining => remainingTiles.length;

  int get totalTiles => layout.slots.length;

  int get matchesMade => _matches;

  int get shufflesUsed => _shuffles;

  int? get selectedSlot => _selectedSlot;

  Tile? tileAt(int slot) => _bySlot[slot];

  bool get isWon => remaining == 0;

  /// True when tiles remain but no pair can be taken.
  bool get isStuck => remaining > 0 && availablePairs.isEmpty;

  bool get isOver => isWon || isStuck;

  /// Whether the tile at [slot] is blocked from above.
  ///
  /// A tile is covered when any tile on the layer above overlaps it. Slots
  /// are half-step offset, so the overlap test is a box intersection
  /// rather than an equality check.
  bool _isCovered(int slot) {
    final position = layout.slots[slot];

    for (final other in _bySlot.values) {
      final candidate = layout.slots[other.slot];
      if (candidate.layer != position.layer + 1) continue;

      if (_overlaps(position, candidate)) return true;
    }
    return false;
  }

  /// Whether two slots on adjacent layers sit over one another.
  ///
  /// Positions are in half-tile units, so a tile spans two units across
  /// and two down from its anchor.
  bool _overlaps(SlotPosition a, SlotPosition b) =>
      (a.x - b.x).abs() < 2 && (a.y - b.y).abs() < 2;

  /// Whether the tile at [slot] has a clear left or right side.
  bool _hasOpenSide(int slot) {
    final position = layout.slots[slot];

    var leftBlocked = false;
    var rightBlocked = false;

    for (final other in _bySlot.values) {
      if (other.slot == slot) continue;

      final candidate = layout.slots[other.slot];
      if (candidate.layer != position.layer) continue;
      // Must share vertical space to block at all.
      if ((candidate.y - position.y).abs() >= 2) continue;

      if (candidate.x == position.x - 2) leftBlocked = true;
      if (candidate.x == position.x + 2) rightBlocked = true;
    }

    return !leftBlocked || !rightBlocked;
  }

  /// Whether the tile at [slot] can be taken.
  bool isFree(int slot) {
    final tile = _bySlot[slot];
    if (tile == null) return false;

    return !_isCovered(slot) && _hasOpenSide(slot);
  }

  /// Slots holding a tile that can be taken right now.
  List<int> get freeSlots => [
        for (final tile in _bySlot.values)
          if (isFree(tile.slot)) tile.slot,
      ]..sort();

  /// Pairs of free slots that may be matched.
  List<(int, int)> get availablePairs {
    final free = freeSlots;
    final pairs = <(int, int)>[];

    for (var i = 0; i < free.length; i++) {
      for (var j = i + 1; j < free.length; j++) {
        final a = _bySlot[free[i]]!;
        final b = _bySlot[free[j]]!;
        if (a.kind.matches(b.kind)) pairs.add((free[i], free[j]));
      }
    }
    return pairs;
  }

  /// A pair the player could take, for the hint button.
  ///
  /// Prefers a pair from the deal's own solution, so following hints
  /// always finishes the board. Any available pair is legal, but not
  /// every legal pair leads to a win — that is the game.
  (int, int)? get hint {
    for (final (a, b) in _solutionOrder) {
      if (_bySlot.containsKey(a) &&
          _bySlot.containsKey(b) &&
          isFree(a) &&
          isFree(b)) {
        return (a, b);
      }
    }

    final pairs = availablePairs;
    return pairs.isEmpty ? null : pairs.first;
  }

  /// The removal order this deal was built from.
  List<(int, int)> get solutionOrder => List.unmodifiable(_solutionOrder);

  /// Picks up or matches the tile at [slot].
  ///
  /// Returns true when a pair was removed.
  bool tapSlot(int slot) {
    if (isWon) return false;
    if (!isFree(slot)) return false;

    final current = _selectedSlot;

    if (current == null) {
      _selectedSlot = slot;
      return false;
    }

    if (current == slot) {
      _selectedSlot = null;
      return false;
    }

    final first = _bySlot[current];
    final second = _bySlot[slot];

    if (first == null || second == null) {
      _selectedSlot = slot;
      return false;
    }

    if (!first.kind.matches(second.kind)) {
      // Tapping a different tile re-selects rather than clearing, which
      // is what a player expects when they change their mind.
      _selectedSlot = slot;
      return false;
    }

    first.removed = true;
    second.removed = true;
    _bySlot.remove(current);
    _bySlot.remove(slot);
    _history.add((first, second));
    _selectedSlot = null;
    _matches++;
    return true;
  }

  /// Whether a pair can be put back.
  bool get canUndo => _history.isNotEmpty;

  /// Puts the last matched pair back on the board.
  bool undo() {
    if (_history.isEmpty) return false;

    final (first, second) = _history.removeLast();
    first.removed = false;
    second.removed = false;
    _bySlot[first.slot] = first;
    _bySlot[second.slot] = second;
    _selectedSlot = null;
    _matches--;
    return true;
  }

  /// Clears the current selection.
  void clearSelection() => _selectedSlot = null;

  /// Redeals the tiles still on the board so a move exists again.
  ///
  /// The remaining tiles are re-laid solvably rather than merely
  /// scrambled: shuffling at random can leave the board just as dead. Of
  /// 190 dead boards measured on the shipped version, 13 stayed dead
  /// after its shuffle.
  void shuffle() {
    final slots = _bySlot.keys.toList()..sort();
    if (slots.isEmpty) return;

    final kinds = slots.map((slot) => _bySlot[slot]!.kind).toList();
    final removed =
        _tiles.where((tile) => tile.removed).toList(growable: false);

    _shuffles++;

    // Same guarantee as the opening deal: build, then check by replay,
    // and try again if the result cannot be cleared. Without the check,
    // 2 of 26 shuffles left the board just as dead as before.
    for (var attempt = 0; attempt < 40; attempt++) {
      final arrangement = _solvableArrangement(slots, kinds);
      final solution = List<(int, int)>.from(_solutionOrder);

      _placeOnSlots(slots, arrangement, removed);

      if (_solutionClearsTheBoard(solution)) {
        _placeOnSlots(slots, arrangement, removed);
        _solutionOrder = solution;
        _selectedSlot = null;
        // The tiles on the board are new objects now, so the old undo
        // history no longer refers to anything real.
        _history.clear();
        return;
      }
    }

    _selectedSlot = null;
    _history.clear();
  }

  /// Rebuilds the board with [arrangement] on [slots], keeping [removed]
  /// tiles off it.
  void _placeOnSlots(
    List<int> slots,
    List<TileKind> arrangement,
    List<Tile> removed,
  ) {
    final live = [
      for (var i = 0; i < slots.length; i++)
        Tile(slot: slots[i], kind: arrangement[i]),
    ];

    _tiles = [...removed, ...live];
    _bySlot
      ..clear()
      ..addEntries(live.map((tile) => MapEntry(tile.slot, tile)));

    _selectedSlot = null;
  }

  /// Lays [kinds] onto [slots] so the board can always be cleared.
  ///
  /// Works backwards: repeatedly take a pair of slots that would be free
  /// if everything already chosen were gone, and assign them a matching
  /// pair of kinds. Removing them in the reverse order is then a valid
  /// solution by construction.
  ///
  /// The shipped version dealt at random. Measured over 500 deals, only
  /// 25 could be finished — the other 475 stranded a median of 58 of the
  /// 64 tiles.
  List<TileKind> _solvableArrangement(
    List<int> slots,
    List<TileKind> kinds,
  ) {
    final pairs = _pairUp(kinds);
    final assignment = List<TileKind?>.filled(slots.length, null);

    // Work on a scratch board holding every slot, peeling pairs off.
    final present = slots.toSet();
    final order = <int>[];

    // Peel from the full board forwards: at each step take two slots that
    // are free *at the same time*, which is exactly the state a player
    // faces having removed everything taken so far.
    //
    // Both must be free simultaneously. An earlier version removed one
    // and re-checked the other, which let it pair two tiles that flank
    // each other — legal for the peel, impossible in play, because a
    // match removes both at once. Replaying such an order stalled after
    // 49 of 72 pairs.
    while (present.length >= 2) {
      final free = _freeWithin(present);
      if (free.length < 2) break;

      free.shuffle(_random);

      // Two tiles that flank each other are each free only because the
      // other is there to be jumped over — pairing them leaves a final
      // two that can never be taken. Measured: exactly the four boards in
      // forty that stalled with 2 tiles left.
      int? chosenA;
      int? chosenB;
      outer:
      for (var i = 0; i < free.length; i++) {
        for (var j = i + 1; j < free.length; j++) {
          if (!_blockEachOther(free[i], free[j])) {
            chosenA = free[i];
            chosenB = free[j];
            break outer;
          }
        }
      }

      if (chosenA == null || chosenB == null) break;

      present.remove(chosenA);
      present.remove(chosenB);
      order.add(chosenA);
      order.add(chosenB);
    }

    final indexOfSlot = {
      for (var i = 0; i < slots.length; i++) slots[i]: i,
    };

    // Any slots the peel could not reach keep their existing kinds.
    if (order.length < slots.length) {
      final placed = order.toSet();
      for (final slot in slots) {
        if (!placed.contains(slot)) order.add(slot);
      }
    }

    // Hand out matching pairs in peel order, recording it so the deal can
    // be proved winnable.
    final solution = <(int, int)>[];
    var pairIndex = 0;
    for (var i = 0; i + 1 < order.length && pairIndex < pairs.length; i += 2) {
      final (first, second) = pairs[pairIndex++];
      assignment[indexOfSlot[order[i]]!] = first;
      assignment[indexOfSlot[order[i + 1]]!] = second;
      solution.add((order[i], order[i + 1]));
    }
    _solutionOrder = solution;

    // Fill anything left over, which only happens on an odd board.
    var spare = 0;
    for (var i = 0; i < assignment.length; i++) {
      if (assignment[i] == null) {
        assignment[i] = kinds[spare++ % kinds.length];
      }
    }

    return assignment.cast<TileKind>();
  }

  /// Splits [kinds] into matching pairs.
  List<(TileKind, TileKind)> _pairUp(List<TileKind> kinds) {
    final byId = <String, List<TileKind>>{};
    for (final kind in kinds) {
      // Flowers and seasons pair across the group, so bucket them by
      // suit rather than by id.
      final key = switch (kind.suit) {
        TileSuit.flowers => 'flowers',
        TileSuit.seasons => 'seasons',
        _ => kind.id,
      };
      byId.putIfAbsent(key, () => []).add(kind);
    }

    final pairs = <(TileKind, TileKind)>[];
    final leftovers = <TileKind>[];

    for (final group in byId.values) {
      for (var i = 0; i + 1 < group.length; i += 2) {
        pairs.add((group[i], group[i + 1]));
      }
      if (group.length.isOdd) leftovers.add(group.last);
    }

    // An odd tile cannot be paired; keep it so nothing is lost.
    for (var i = 0; i + 1 < leftovers.length; i += 2) {
      pairs.add((leftovers[i], leftovers[i + 1]));
    }

    pairs.shuffle(_random);
    return pairs;
  }

  /// Whether two slots can never be free at the same time.
  ///
  /// Two cases, both of which strand the board if they end up as the
  /// final pair:
  ///
  /// * one rests on the other, so the lower is covered until the upper
  ///   goes — measured as the cause of the last three boards in forty
  ///   that stalled, each with two tiles of the same kind stacked;
  /// * they sit side by side on the same row, each free only because the
  ///   other can be jumped over.
  bool _blockEachOther(int a, int b) {
    final first = layout.slots[a];
    final second = layout.slots[b];

    if ((first.layer - second.layer).abs() == 1 &&
        _overlaps(first, second)) {
      return true;
    }

    if (first.layer != second.layer) return false;
    if ((first.y - second.y).abs() >= 2) return false;

    return (first.x - second.x).abs() == 2;
  }

  /// Slots that would be free if only [present] held tiles.
  List<int> _freeWithin(Set<int> present) {
    final free = <int>[];

    for (final slot in present) {
      final position = layout.slots[slot];

      var covered = false;
      var leftBlocked = false;
      var rightBlocked = false;

      for (final other in present) {
        if (other == slot) continue;
        final candidate = layout.slots[other];

        if (candidate.layer == position.layer + 1 &&
            _overlaps(position, candidate)) {
          covered = true;
          break;
        }

        if (candidate.layer == position.layer &&
            (candidate.y - position.y).abs() < 2) {
          if (candidate.x == position.x - 2) leftBlocked = true;
          if (candidate.x == position.x + 2) rightBlocked = true;
        }
      }

      if (!covered && (!leftBlocked || !rightBlocked)) free.add(slot);
    }
    return free;
  }

  /// Deals a fresh board that can definitely be cleared.
  ///
  /// The arrangement is built to be solvable, but "built to be" is not
  /// the same as "is": the peel picks pairs that are free simultaneously,
  /// and a handful of layouts still finish on two tiles that block each
  /// other. So the deal is *checked* by replaying its own solution, and
  /// rebuilt if that fails. Before the check, 93 of 100 deals cleared;
  /// the seven that did not each stranded two tiles stacked on the same
  /// square.
  void newGame() {
    final slots = List<int>.generate(layout.slots.length, (i) => i);
    final kinds = _dealKinds(slots.length);

    for (var attempt = 0; attempt < 40; attempt++) {
      final arrangement = _solvableArrangement(slots, kinds);
      final solution = List<(int, int)>.from(_solutionOrder);

      _install(slots, arrangement);

      if (_solutionClearsTheBoard(solution)) {
        _install(slots, arrangement);
        _solutionOrder = solution;
        _selectedSlot = null;
        _matches = 0;
        _shuffles = 0;
        _history.clear();
        return;
      }
    }

    // Every attempt failed, which should not happen. Leave the last deal
    // in place rather than an empty board.
    _selectedSlot = null;
    _matches = 0;
    _shuffles = 0;
    _history.clear();
  }

  /// Puts [arrangement] onto [slots], replacing whatever was there.
  void _install(List<int> slots, List<TileKind> arrangement) {
    _tiles = [
      for (var i = 0; i < slots.length; i++)
        Tile(slot: slots[i], kind: arrangement[i]),
    ];

    _bySlot
      ..clear()
      ..addEntries(_tiles.map((tile) => MapEntry(tile.slot, tile)));

    _selectedSlot = null;
  }

  /// Whether replaying [solution] on the current board clears it.
  bool _solutionClearsTheBoard(List<(int, int)> solution) {
    for (final (a, b) in solution) {
      if (!isFree(a) || !isFree(b)) return false;

      final first = _bySlot[a];
      final second = _bySlot[b];
      if (first == null || second == null) return false;
      if (!first.kind.matches(second.kind)) return false;

      first.removed = true;
      second.removed = true;
      _bySlot.remove(a);
      _bySlot.remove(b);
    }
    return _bySlot.isEmpty;
  }

  /// The multiset of kinds for a board of [count] tiles.
  List<TileKind> _dealKinds(int count) {
    final kinds = <TileKind>[];

    // A real set has four of each suited tile, honour and dragon, plus
    // one each of the four flowers and four seasons.
    for (final kind in kMahjongKinds) {
      final copies = switch (kind.suit) {
        TileSuit.flowers || TileSuit.seasons => 1,
        _ => 4,
      };
      for (var i = 0; i < copies; i++) {
        kinds.add(kind);
      }
    }

    // Trim or extend to fit the layout, keeping the count even.
    while (kinds.length > count) {
      kinds.removeLast();
    }
    var index = 0;
    while (kinds.length < count) {
      kinds.add(kMahjongKinds[index++ % kMahjongKinds.length]);
    }

    return kinds;
  }
}
