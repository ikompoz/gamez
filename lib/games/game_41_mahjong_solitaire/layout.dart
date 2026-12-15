/// The classic turtle layout and the mahjong tile set.
///
/// Positions are in half-tile units, so a tile occupies two units across
/// and two down from its anchor. Half steps matter: several rows of the
/// turtle are offset by half a tile, which is why coverage is an overlap
/// test rather than an equality check.
library;

import 'logic.dart';

/// Where one tile sits.
class SlotPosition {
  /// Horizontal anchor in half-tile units.
  final int x;

  /// Vertical anchor in half-tile units.
  final int y;

  /// 0 is the table; higher layers rest on top.
  final int layer;

  const SlotPosition({required this.x, required this.y, required this.layer});

  @override
  String toString() => '($x,$y,L$layer)';
}

/// A stack of tile positions.
class TurtleLayout {
  final String name;
  final List<SlotPosition> slots;

  const TurtleLayout({required this.name, required this.slots});

  int get tileCount => slots.length;

  /// Half-tile units spanned across, for scaling the board.
  int get width {
    var max = 0;
    for (final slot in slots) {
      if (slot.x + 2 > max) max = slot.x + 2;
    }
    return max;
  }

  /// Half-tile units spanned down.
  int get height {
    var max = 0;
    for (final slot in slots) {
      if (slot.y + 2 > max) max = slot.y + 2;
    }
    return max;
  }

  int get layers {
    var max = 0;
    for (final slot in slots) {
      if (slot.layer + 1 > max) max = slot.layer + 1;
    }
    return max;
  }
}

/// Builds a row of tiles at [y] on [layer], starting at [startX].
List<SlotPosition> _row(int startX, int y, int layer, int count) => [
  for (var i = 0; i < count; i++)
    SlotPosition(x: startX + i * 2, y: y, layer: layer),
];

/// The classic turtle (also called the dragon): 144 tiles, five layers.
///
/// Layer 0 is a wide base of 87 tiles plus the three outliers; layers 1–3
/// are progressively smaller rectangles; layer 4 is the single capstone.
final TurtleLayout kTurtleLayout = TurtleLayout(
  name: 'Turtle', // l10n-ignore: an id, not shown
  slots: [
    // ---- Layer 0: the shell ----
    ..._row(2, 0, 0, 12),
    ..._row(6, 2, 0, 8),
    ..._row(4, 4, 0, 10),
    ..._row(2, 6, 0, 12),
    ..._row(2, 8, 0, 12),
    ..._row(4, 10, 0, 10),
    ..._row(6, 12, 0, 8),
    ..._row(2, 14, 0, 12),

    // The head and the two flippers, which sit outside the shell.
    const SlotPosition(x: 26, y: 6, layer: 0),
    const SlotPosition(x: 28, y: 7, layer: 0),
    const SlotPosition(x: 0, y: 7, layer: 0),

    // ---- Layer 1 ----
    ..._row(8, 2, 1, 6),
    ..._row(8, 4, 1, 6),
    ..._row(8, 6, 1, 6),
    ..._row(8, 8, 1, 6),
    ..._row(8, 10, 1, 6),
    ..._row(8, 12, 1, 6),

    // ---- Layer 2 ----
    ..._row(10, 4, 2, 4),
    ..._row(10, 6, 2, 4),
    ..._row(10, 8, 2, 4),
    ..._row(10, 10, 2, 4),

    // ---- Layer 3 ----
    ..._row(12, 6, 3, 2),
    ..._row(12, 8, 3, 2),

    // ---- Layer 4: the capstone, offset so it covers all four below ----
    const SlotPosition(x: 13, y: 7, layer: 4),
  ],
);

/// A smaller layout, used by tests and by the quick game.
final TurtleLayout kSmallLayout = TurtleLayout(
  name: 'Small', // l10n-ignore: an id, not shown
  slots: [
    ..._row(0, 0, 0, 6),
    ..._row(0, 2, 0, 6),
    ..._row(0, 4, 0, 6),
    ..._row(2, 1, 1, 4),
    ..._row(2, 3, 1, 4),
  ],
);

/// The mahjong tile set: nine each of circles, bamboo and characters,
/// four winds, three dragons, four flowers and four seasons.
const List<TileKind> kMahjongKinds = [
  TileKind(id: 'c1', symbol: '①', suit: TileSuit.circles),
  TileKind(id: 'c2', symbol: '②', suit: TileSuit.circles),
  TileKind(id: 'c3', symbol: '③', suit: TileSuit.circles),
  TileKind(id: 'c4', symbol: '④', suit: TileSuit.circles),
  TileKind(id: 'c5', symbol: '⑤', suit: TileSuit.circles),
  TileKind(id: 'c6', symbol: '⑥', suit: TileSuit.circles),
  TileKind(id: 'c7', symbol: '⑦', suit: TileSuit.circles),
  TileKind(id: 'c8', symbol: '⑧', suit: TileSuit.circles),
  TileKind(id: 'c9', symbol: '⑨', suit: TileSuit.circles),

  TileKind(id: 'b1', symbol: '一', suit: TileSuit.bamboo),
  TileKind(id: 'b2', symbol: '二', suit: TileSuit.bamboo),
  TileKind(id: 'b3', symbol: '三', suit: TileSuit.bamboo),
  TileKind(id: 'b4', symbol: '四', suit: TileSuit.bamboo),
  TileKind(id: 'b5', symbol: '五', suit: TileSuit.bamboo),
  TileKind(id: 'b6', symbol: '六', suit: TileSuit.bamboo),
  TileKind(id: 'b7', symbol: '七', suit: TileSuit.bamboo),
  TileKind(id: 'b8', symbol: '八', suit: TileSuit.bamboo),
  TileKind(id: 'b9', symbol: '九', suit: TileSuit.bamboo),

  TileKind(id: 'k1', symbol: '萬', suit: TileSuit.characters),
  TileKind(id: 'k2', symbol: '貫', suit: TileSuit.characters),
  TileKind(id: 'k3', symbol: '文', suit: TileSuit.characters),
  TileKind(id: 'k4', symbol: '銭', suit: TileSuit.characters),
  TileKind(id: 'k5', symbol: '両', suit: TileSuit.characters),
  TileKind(id: 'k6', symbol: '円', suit: TileSuit.characters),
  TileKind(id: 'k7', symbol: '圓', suit: TileSuit.characters),
  TileKind(id: 'k8', symbol: '元', suit: TileSuit.characters),
  TileKind(id: 'k9', symbol: '角', suit: TileSuit.characters),

  TileKind(id: 'wE', symbol: '東', suit: TileSuit.winds),
  TileKind(id: 'wS', symbol: '南', suit: TileSuit.winds),
  TileKind(id: 'wW', symbol: '西', suit: TileSuit.winds),
  TileKind(id: 'wN', symbol: '北', suit: TileSuit.winds),

  TileKind(id: 'dR', symbol: '中', suit: TileSuit.dragons),
  TileKind(id: 'dG', symbol: '發', suit: TileSuit.dragons),
  TileKind(id: 'dW', symbol: '白', suit: TileSuit.dragons),

  TileKind(id: 'f1', symbol: '梅', suit: TileSuit.flowers),
  TileKind(id: 'f2', symbol: '蘭', suit: TileSuit.flowers),
  TileKind(id: 'f3', symbol: '菊', suit: TileSuit.flowers),
  TileKind(id: 'f4', symbol: '竹', suit: TileSuit.flowers),

  TileKind(id: 's1', symbol: '春', suit: TileSuit.seasons),
  TileKind(id: 's2', symbol: '夏', suit: TileSuit.seasons),
  TileKind(id: 's3', symbol: '秋', suit: TileSuit.seasons),
  TileKind(id: 's4', symbol: '冬', suit: TileSuit.seasons),
];
