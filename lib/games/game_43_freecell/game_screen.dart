import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// FreeCell — all 52 cards face up, four free cells, four foundations.
///
/// Presentation only; the rules live in [FreeCellGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests so a deal plays out predictably.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g43Objective,
  rules: [
    l.g43Rule1,
    l.g43Rule2,
    l.g43Rule3,
    l.g43Rule4,
    l.g43Rule5,
    l.g43Rule6,
  ],
  tips: [l.g43Tip1, l.g43Tip2, l.g43Tip3],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_43_bestscore';

  late FreeCellGame _game;

  /// Fewest moves used to win, persisted. -1 means no win yet.
  int _bestMoves = -1;

  /// True once a win has been recorded, so it counts only once.
  bool _recorded = false;

  @override
  void initState() {
    super.initState();
    _game = FreeCellGame(random: widget.random);
    _loadBest();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _bestMoves = prefs.getInt(_bestScoreKey) ?? -1);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _newGame() {
    setState(() {
      _game.newGame();
      _recorded = false;
    });
  }

  void _afterChange({bool moved = false}) {
    setState(() {
      if (moved) _game.autoPlay();

      if (_game.isWon && !_recorded) {
        _recorded = true;
        GameFeel.success();
        if (_bestMoves < 0 || _game.moves < _bestMoves) {
          _bestMoves = _game.moves;
          _saveBest(_bestMoves);
        }
      }
    });

    GameFeel.tick();
    if (moved) GameFeel.tap();
  }

  void _onPileTap(PileRef pile) {
    if (_game.selection == null) {
      _game.select(pile);
      _afterChange();
      return;
    }

    if (_game.canDropOn(pile)) {
      _game.moveTo(pile);
      _afterChange(moved: true);
      return;
    }

    // Not a legal drop, so treat it as picking something else up.
    // select() toggles on the held pile, so it must not be cleared first.
    _game.select(pile);
    _afterChange();
  }

  /// Double tap sends a card to its foundation.
  void _onPileDoubleTap(PileRef pile) {
    if (_game.sendToFoundation(pile)) {
      _afterChange(moved: true);
    }
  }

  String _status(AppLocalizations l) {
    if (_game.isWon) return l.commonAllFoundations;
    if (!_game.hasMoves) return l.g43NoMoves;
    if (_game.selection != null) {
      final held = _game.selection!.count;
      return held == 1 ? l.commonTapDestination : l.g43Holding(held);
    }
    return l.g43CanMove(_game.maxMoveSize);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return GameScaffold(
      title: l.game43Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isWon,
      actions: [
        IconButton(
          icon: const Icon(Icons.undo),
          tooltip: l.commonUndo,
          onPressed: _game.canUndo && !_game.isWon
              ? () => setState(() => _game.undo())
              : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.commonHome,
            value: _game.foundationCount,
            highlighted: true,
          ),
          ScorePill.number(label: l.commonMoves, value: _game.moves),
          ScorePill(
            label: l.commonBest,
            value: _bestMoves < 0 ? '—' : '$_bestMoves',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isWon
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.commonSolvedInMoves(_game.moves),
              isNewRecord: _bestMoves == _game.moves,
              onPlayAgain: _newGame,
              playAgainLabel: l.commonNewDeal,
            )
          : null,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: Insets.xs),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _TopRow(
                game: _game,
                onTap: _onPileTap,
                onDoubleTap: _onPileDoubleTap,
              ),
              const SizedBox(height: Insets.md),
              _Tableau(
                game: _game,
                onTap: _onPileTap,
                onDoubleTap: _onPileDoubleTap,
              ),
              const SizedBox(height: Insets.sm),
            ],
          ),
        ),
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

/// The four free cells and four foundations.
class _TopRow extends StatelessWidget {
  final FreeCellGame game;
  final ValueChanged<PileRef> onTap;
  final ValueChanged<PileRef> onDoubleTap;

  const _TopRow({
    required this.game,
    required this.onTap,
    required this.onDoubleTap,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Eight slots across, matching the tableau beneath.
        final slot = constraints.maxWidth / 8;
        final cardWidth = slot - Insets.xs;

        return Row(
          children: [
            for (var i = 0; i < FreeCellGame.cellCount; i++)
              SizedBox(
                width: slot,
                child: _CardSlot(
                  width: cardWidth,
                  child: _FreeCell(
                    game: game,
                    index: i,
                    onTap: onTap,
                    onDoubleTap: onDoubleTap,
                  ),
                ),
              ),
            for (var i = 0; i < 4; i++)
              SizedBox(
                width: slot,
                child: _CardSlot(
                  width: cardWidth,
                  child: _Foundation(game: game, index: i, onTap: onTap),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Sizes a card slot to the standard aspect ratio.
class _CardSlot extends StatelessWidget {
  final double width;
  final Widget child;

  const _CardSlot({required this.width, required this.child});

  /// Playing cards are close to 5:7.
  static const double aspect = 5 / 7;

  @override
  Widget build(BuildContext context) => Center(
    child: SizedBox(width: width, height: width / aspect, child: child),
  );
}

class _FreeCell extends StatelessWidget {
  final FreeCellGame game;
  final int index;
  final ValueChanged<PileRef> onTap;
  final ValueChanged<PileRef> onDoubleTap;

  const _FreeCell({
    required this.game,
    required this.index,
    required this.onTap,
    required this.onDoubleTap,
  });

  @override
  Widget build(BuildContext context) {
    final pile = PileRef(PileKind.freeCell, index);
    final card = game.cell(index);
    final selected = game.selection?.from == pile;

    return Semantics(
      label: card == null
          ? context.l10n.commonCellState(
              context.l10n.g43FreeCell(index + 1),
              context.l10n.commonEmpty,
            )
          : [
              context.l10n.g43FreeCell(index + 1),
              _describe(context.l10n, card),
              if (selected) context.l10n.commonSelected,
            ].join(', '),
      button: true,
      selected: selected,
      excludeSemantics: true,
      onTap: () => onTap(pile),
      child: GestureDetector(
        onTap: () => onTap(pile),
        onDoubleTap: () => onDoubleTap(pile),
        child: card == null
            ? const _EmptySlot(icon: Icons.crop_square)
            : _CardFace(card: card, selected: selected),
      ),
    );
  }
}

class _Foundation extends StatelessWidget {
  final FreeCellGame game;
  final int index;
  final ValueChanged<PileRef> onTap;

  const _Foundation({
    required this.game,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final pile = PileRef(PileKind.foundation, index);
    final suit = Suit.values[index];
    final top = game.foundationTop(suit);

    return Semantics(
      label: top < 0
          ? context.l10n.commonCellState(
              context.l10n.commonFoundation(cardSuitName(context.l10n, suit)),
              context.l10n.commonEmpty,
            )
          : context.l10n.commonCellState(
              context.l10n.commonFoundation(cardSuitName(context.l10n, suit)),
              cardRankName(context.l10n, top),
            ),
      button: true,
      excludeSemantics: true,
      onTap: () => onTap(pile),
      child: GestureDetector(
        onTap: () => onTap(pile),
        child: top < 0
            ? _EmptySlot(label: suit.symbol, isRed: suit.isRed)
            : _CardFace(
                card: PlayingCard(suit: suit, rank: top),
              ),
      ),
    );
  }
}

/// The eight columns.
class _Tableau extends StatelessWidget {
  final FreeCellGame game;
  final ValueChanged<PileRef> onTap;
  final ValueChanged<PileRef> onDoubleTap;

  const _Tableau({
    required this.game,
    required this.onTap,
    required this.onDoubleTap,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final slot = constraints.maxWidth / FreeCellGame.columnCount;
        final cardWidth = slot - Insets.xs;
        final cardHeight = cardWidth / _CardSlot.aspect;
        final step = cardHeight * 0.28;

        var tallest = cardHeight;
        for (var col = 0; col < FreeCellGame.columnCount; col++) {
          final cards = game.column(col).length;
          final height = (cards == 0 ? 0 : (cards - 1) * step) + cardHeight;
          if (height > tallest) tallest = height;
        }

        return SizedBox(
          height: tallest + Insets.md,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var col = 0; col < FreeCellGame.columnCount; col++)
                SizedBox(
                  width: slot,
                  child: _Column(
                    game: game,
                    index: col,
                    cardWidth: cardWidth,
                    cardHeight: cardHeight,
                    step: step,
                    onTap: onTap,
                    onDoubleTap: onDoubleTap,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _Column extends StatelessWidget {
  final FreeCellGame game;
  final int index;
  final double cardWidth;
  final double cardHeight;
  final double step;
  final ValueChanged<PileRef> onTap;
  final ValueChanged<PileRef> onDoubleTap;

  const _Column({
    required this.game,
    required this.index,
    required this.cardWidth,
    required this.cardHeight,
    required this.step,
    required this.onTap,
    required this.onDoubleTap,
  });

  @override
  Widget build(BuildContext context) {
    final pile = PileRef(PileKind.tableau, index);
    final cards = game.column(index);

    if (cards.isEmpty) {
      return Center(
        child: SizedBox(
          width: cardWidth,
          height: cardHeight,
          child: Semantics(
            label: context.l10n.commonCellState(
              context.l10n.commonColumn(index + 1),
              context.l10n.commonEmpty,
            ),
            button: true,
            excludeSemantics: true,
            onTap: () => onTap(pile),
            child: GestureDetector(
              onTap: () => onTap(pile),
              child: const _EmptySlot(),
            ),
          ),
        ),
      );
    }

    final selection = game.selection;
    // The held run is the last `count` cards of the source column.
    final heldFrom = selection != null && selection.from == pile
        ? cards.length - selection.count
        : cards.length;

    return Stack(
      children: [
        for (var i = 0; i < cards.length; i++)
          Positioned(
            top: i * step,
            left: Insets.xs / 2,
            width: cardWidth,
            height: cardHeight,
            child: Semantics(
              label: [
                context.l10n.commonColumnCard(index + 1, i + 1),
                _describe(context.l10n, cards[i]),
                if (i >= heldFrom) context.l10n.commonSelected,
              ].join(', '),
              button: true,
              selected: i >= heldFrom,
              excludeSemantics: true,
              onTap: () => onTap(pile),
              child: GestureDetector(
                onTap: () => onTap(pile),
                onDoubleTap: () => onDoubleTap(pile),
                child: _CardFace(card: cards[i], selected: i >= heldFrom),
              ),
            ),
          ),
      ],
    );
  }
}

String _describe(AppLocalizations l, PlayingCard card) =>
    cardName(l, card.rank, card.suit);

/// A face-up card. Every card in FreeCell is face up.
class _CardFace extends StatelessWidget {
  final PlayingCard card;
  final bool selected;

  const _CardFace({required this.card, this.selected = false});

  @override
  Widget build(BuildContext context) {
    final ink = ComicCards.suit(red: card.isRed);

    return AnimatedContainer(
      duration: motion(context, Motion.quick),
      curve: Motion.standard,
      decoration: ComicCards.face(context, selected: selected),
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.topLeft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                card.label,
                style: context.look.text
                    .display(15, color: ink)
                    .copyWith(height: 1),
                textDirection: context.languageDirection,
              ),
              Text(
                card.suit.symbol,
                style: TextStyle(
                  fontSize: 12,
                  height: 1,
                  fontWeight: FontWeight.w900,
                  color: ink,
                ),
                textDirection: context.languageDirection,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// An empty pile outline.
class _EmptySlot extends StatelessWidget {
  final String? label;
  final IconData? icon;
  final bool isRed;

  const _EmptySlot({this.label, this.icon, this.isRed = false});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: ComicCards.slot(context),
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: icon != null
                ? Icon(
                    icon,
                    size: 14,
                    color: ComicInk.of(context).line.withValues(alpha: 0.4),
                  )
                : Text(
                    label ?? '',
                    style: TextStyle(
                      fontSize: 18,
                      height: 1,
                      fontWeight: FontWeight.w900,
                      color:
                          (isRed
                                  ? GameColors.danger
                                  : ComicInk.of(context).line)
                              .withValues(alpha: 0.35),
                    ),
                    textDirection: context.languageDirection,
                  ),
          ),
        ),
      ),
    );
  }
}
