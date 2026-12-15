import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'layout.dart';
import 'logic.dart';

/// Mahjong Solitaire — the classic turtle, 144 tiles in five layers.
///
/// Presentation only; the rules live in [MahjongGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests so a deal plays out predictably.
  final Random? random;

  /// Injected by tests to use a small board.
  final TurtleLayout? layout;

  const GameScreen({super.key, this.random, this.layout});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g41Objective,
  rules: [l.g41Rule1, l.g41Rule2, l.g41Rule3, l.g41Rule4],
  tips: [l.g41Tip1, l.g41Tip2, l.g41Tip3],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_41_bestscore';

  late MahjongGame _game;

  /// Fewest matches used to clear a board, persisted. Lower is better,
  /// and a board can only ever be cleared in exactly half its tiles, so
  /// the record is really "cleared without shuffling".
  int _bestShuffles = -1;

  /// The pair the hint is pointing at, cleared on the next tap.
  (int, int)? _hinted;

  @override
  void initState() {
    super.initState();
    _game = MahjongGame(layout: widget.layout, random: widget.random);
    _loadBest();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _bestShuffles = prefs.getInt(_bestScoreKey) ?? -1);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _newGame() {
    setState(() {
      _game = MahjongGame(layout: widget.layout, random: widget.random);
      _hinted = null;
    });
  }

  void _onSlotTap(int slot) {
    if (!_game.isFree(slot)) return;

    final matched = _game.tapSlot(slot);

    setState(() {
      _hinted = null;
      if (matched && _game.isWon) _recordWin();
    });

    GameFeel.tick();
    if (matched) GameFeel.tap();
  }

  void _recordWin() {
    GameFeel.success();
    final used = _game.shufflesUsed;
    if (_bestShuffles < 0 || used < _bestShuffles) {
      _bestShuffles = used;
      _saveBest(used);
    }
  }

  void _showHint() {
    final pair = _game.hint;
    if (pair == null) return;

    setState(() => _hinted = pair);
    GameFeel.tick();
  }

  void _shuffle() {
    setState(() {
      _game.shuffle();
      _hinted = null;
    });
    GameFeel.success();
  }

  void _undo() {
    if (!_game.canUndo) return;

    setState(() {
      _game.undo();
      _hinted = null;
    });
    GameFeel.tick();
  }

  String _status(AppLocalizations l) {
    if (_game.isWon) return l.g41Cleared;
    if (_game.isStuck) {
      return _game.canUndo ? l.g41NoMovesUndo : l.g41NoMovesShuffle;
    }
    return l.g41TilesLeft(_game.remaining);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return GameScaffold(
      title: l.game41Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.matchesMade > 0 && !_game.isWon,
      actions: [
        IconButton(
          icon: const Icon(Icons.undo),
          tooltip: l.commonUndo,
          onPressed: _game.canUndo ? _undo : null,
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: l.commonHint,
          onPressed: _game.isWon || _game.hint == null ? null : _showHint,
        ),
        IconButton(
          icon: const Icon(Icons.shuffle),
          tooltip: l.g41Shuffle,
          onPressed: _game.isWon ? null : _shuffle,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.commonLeft,
            value: _game.remaining,
            highlighted: true,
          ),
          ScorePill.number(label: l.commonPairs, value: _game.matchesMade),
          ScorePill(
            label: l.g41Shuffles,
            value: '${_game.shufflesUsed}',
            icon: Icons.shuffle,
          ),
        ],
      ),
      banner: _game.isWon
          ? WinBanner(
              outcome: GameOutcome.won,
              message: _game.shufflesUsed == 0
                  ? l.g41NoShuffle
                  : l.g41ClearedShuffles(_game.shufflesUsed),
              isNewRecord: _bestShuffles == _game.shufflesUsed,
              onPlayAgain: _newGame,
              playAgainLabel: l.commonNewBoard,
            )
          : null,
      body: GameBoard(
        innerPadding: const EdgeInsets.all(Insets.xs),
        child: _TableauView(game: _game, hinted: _hinted, onTap: _onSlotTap),
      ),
      footer: Text(
        _status(l),
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium,
        textDirection: context.languageDirection,
      ),
    );
  }
}

/// The stacked tableau.
///
/// Tiles are laid out by hand rather than in a grid: positions are in
/// half-tile units and layers overlap, so a [Stack] with explicit offsets
/// is the only thing that renders the turtle correctly.
class _TableauView extends StatelessWidget {
  final MahjongGame game;
  final (int, int)? hinted;
  final ValueChanged<int> onTap;

  const _TableauView({
    required this.game,
    required this.hinted,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final layout = game.layout;

    // Each layer is drawn slightly up and to the right of the one below,
    // which is what reads as height.
    const liftPerLayer = 0.16;
    final unitsWide = layout.width + layout.layers * liftPerLayer * 2;
    final unitsHigh = layout.height + layout.layers * liftPerLayer * 2;

    return AspectRatio(
      aspectRatio: unitsWide / unitsHigh,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final unit = constraints.maxWidth / unitsWide;
          final tileWidth = unit * 2;
          final tileHeight = unit * 2;

          // Painter's order: lower layers first, then top to bottom within
          // a layer, so a tile is drawn over whatever it rests on.
          final ordered = game.remainingTiles.toList()
            ..sort((a, b) {
              final pa = layout.slots[a.slot];
              final pb = layout.slots[b.slot];
              if (pa.layer != pb.layer) return pa.layer.compareTo(pb.layer);
              if (pa.y != pb.y) return pa.y.compareTo(pb.y);
              return pa.x.compareTo(pb.x);
            });

          return Stack(
            children: [
              for (final tile in ordered)
                Positioned(
                  left:
                      (layout.slots[tile.slot].x +
                          layout.slots[tile.slot].layer * liftPerLayer) *
                      unit,
                  top:
                      (layout.slots[tile.slot].y -
                          layout.slots[tile.slot].layer * liftPerLayer) *
                      unit,
                  width: tileWidth,
                  height: tileHeight,
                  child: _TileView(
                    tile: tile,
                    isFree: game.isFree(tile.slot),
                    isSelected: game.selectedSlot == tile.slot,
                    isHinted:
                        hinted != null &&
                        (hinted!.$1 == tile.slot || hinted!.$2 == tile.slot),
                    onTap: () => onTap(tile.slot),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

/// One tile.
class _TileView extends StatelessWidget {
  final Tile tile;
  final bool isFree;
  final bool isSelected;
  final bool isHinted;
  final VoidCallback onTap;

  const _TileView({
    required this.tile,
    required this.isFree,
    required this.isSelected,
    required this.isHinted,
    required this.onTap,
  });

  static const _suitColours = {
    TileSuit.circles: Color(0xFFB3E5FC),
    TileSuit.bamboo: Color(0xFFC8E6C9),
    TileSuit.characters: Color(0xFFD1C4E9),
    TileSuit.winds: Color(0xFFFFF9C4),
    TileSuit.dragons: Color(0xFFFFCDD2),
    TileSuit.flowers: Color(0xFFF8BBD0),
    TileSuit.seasons: Color(0xFFFFE0B2),
  };

  @override
  Widget build(BuildContext context) {
    final base = _suitColours[tile.kind.suit] ?? Colors.white;

    // A blocked tile is dimmed so the playable ones stand out; without
    // that a 144-tile board is very hard to read.
    final face = isSelected
        ? context.look.colors.accent
        : isHinted
        ? Color.alphaBlend(GameColors.success.withValues(alpha: 0.6), base)
        : isFree
        ? base
        : Color.alphaBlend(Colors.black.withValues(alpha: 0.28), base);

    return Semantics(
      label: _describe(context.l10n),
      button: isFree,
      selected: isSelected,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(0.5),
          child: AnimatedContainer(
            duration: motion(context, Motion.quick),
            curve: Motion.standard,
            // Tiles are physical: dark ink by day and night.
            decoration: BoxDecoration(
              color: face,
              borderRadius: BorderRadius.circular(3),
              border: Border.all(
                color: isHinted ? GameColors.success : GameColors.ink,
                width: isSelected || isHinted ? 2 : 1.1,
              ),
              boxShadow: [
                BoxShadow(
                  offset: const Offset(1.5, 1.5),
                  color: ComicInk.of(context).shadow,
                ),
              ],
            ),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Padding(
                  padding: const EdgeInsets.all(1),
                  child: Text(
                    tile.kind.symbol,
                    style: TextStyle(
                      fontSize: 18,
                      height: 1,
                      fontWeight: FontWeight.w900,
                      color: isFree
                          ? GameColors.ink
                          : GameColors.ink.withValues(alpha: 0.55),
                    ),
                    textDirection: context.languageDirection,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _describe(AppLocalizations l) {
    return [
      l.g41Tile(tile.slot),
      tileKindName(l, tile.kind),
      isFree ? l.g41Free : l.g41Blocked,
      if (isSelected) l.commonSelected,
      if (isHinted) l.g41Hinted,
    ].join(', ');
  }
}

/// [kind] as a screen reader says it, e.g. "Bamboo 3" or "East wind".
String tileKindName(AppLocalizations l, TileKind kind) {
  final mark = kind.id.substring(1);
  return switch (kind.suit) {
    TileSuit.circles => l.g41Circles(mark),
    TileSuit.bamboo => l.g41Bamboo(mark),
    TileSuit.characters => l.g41Characters(mark),
    TileSuit.flowers => l.g41Flower(mark),
    TileSuit.seasons => l.g41Season(mark),
    TileSuit.winds => switch (mark) {
      'E' => l.g41WindEast,
      'S' => l.g41WindSouth,
      'W' => l.g41WindWest,
      _ => l.g41WindNorth,
    },
    TileSuit.dragons => switch (mark) {
      'R' => l.g41DragonRed,
      'G' => l.g41DragonGreen,
      _ => l.g41DragonWhite,
    },
  };
}
