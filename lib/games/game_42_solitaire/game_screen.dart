import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Klondike Solitaire — seven columns, four foundations, a turning stock.
///
/// Presentation only; the rules live in [SolitaireGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests so a deal plays out predictably.
  final Random? random;

  /// Cards turned at once. Injected by tests.
  final int drawCount;

  const GameScreen({super.key, this.random, this.drawCount = 1});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g42Objective,
  rules: [l.g42Rule1, l.g42Rule2, l.g42Rule3, l.g42Rule4, l.g42Rule5],
  tips: [l.g42Tip1, l.g42Tip2, l.g42Tip3],
);

class _GameScreenState extends State<GameScreen> {
  late int _drawCount = widget.drawCount;

  /// Draw one keeps the key it always had; draw three is a harder game
  /// and gets its own best.
  String get _bestScoreKey =>
      _drawCount == 1 ? 'game_42_bestscore' : 'game_42_bestscore_draw3';

  late SolitaireGame _game;

  /// Fewest moves used to win, persisted. -1 means no win yet.
  int _bestMoves = -1;

  /// True once a win has been recorded, so it is only counted once.
  bool _recorded = false;

  @override
  void initState() {
    super.initState();
    _game = SolitaireGame(drawCount: _drawCount, random: widget.random);
    _loadBest();
  }

  Future<void> _loadBest() async {
    final key = _bestScoreKey;
    final prefs = await SharedPreferences.getInstance();
    if (!mounted || key != _bestScoreKey) return;
    setState(() => _bestMoves = prefs.getInt(key) ?? -1);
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

  /// Switches between turning one card and three, with a fresh deal.
  void _setDraw(int count) {
    if (count == _drawCount) return;
    setState(() {
      _drawCount = count;
      _game = SolitaireGame(drawCount: count, random: widget.random);
      _recorded = false;
      _bestMoves = -1;
    });
    _loadBest();
  }

  void _afterMove({bool moved = false}) {
    setState(() {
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

  void _onStockTap() {
    _game.drawFromStock();
    _afterMove();
  }

  /// Handles a tap on any pile.
  ///
  /// With nothing held the tap picks a card up; with something held it
  /// tries the move, and falls back to re-selecting so a tap never feels
  /// like it did nothing.
  void _onPileTap(PileRef pile, [int cardIndex = -1]) {
    if (_game.selection == null) {
      _game.select(pile, cardIndex);
      _afterMove();
      return;
    }

    if (_game.canDropOn(pile)) {
      _game.moveTo(pile);
      _afterMove(moved: true);
      return;
    }

    // Not a legal drop, so treat it as picking a different card up.
    // select() toggles when the same card is tapped again, so clearing
    // first would break putting a card back down.
    _game.select(pile, cardIndex);
    _afterMove();
  }

  /// Double tap sends a card straight to its foundation.
  void _onPileDoubleTap(PileRef pile, [int cardIndex = -1]) {
    if (_game.sendToFoundation(pile, cardIndex)) {
      _afterMove(moved: true);
    }
  }

  void _autoComplete() {
    _game.autoComplete();
    _afterMove(moved: true);
  }

  String _status(AppLocalizations l) {
    if (_game.isWon) return l.commonAllFoundations;
    if (_game.canAutoComplete) return l.g42EveryCardUp;
    if (_game.selection != null) return l.commonTapDestination;
    return l.g42HomeCount(_game.foundationCount);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return GameScaffold(
      title: l.game42Name,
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
        PopupMenuButton<int>(
          icon: const Icon(Icons.tune),
          tooltip: l.g42Draw,
          initialValue: _drawCount,
          onSelected: _setDraw,
          itemBuilder: (_) => [
            PopupMenuItem(
              value: 1,
              child: Text(
                l.g42DrawOne,
                textDirection: context.languageDirection,
              ),
            ),
            PopupMenuItem(
              value: 3,
              child: Text(
                l.g42DrawThree,
                textDirection: context.languageDirection,
              ),
            ),
          ],
        ),
        if (_game.canAutoComplete)
          IconButton(
            icon: const Icon(Icons.fast_forward),
            tooltip: l.g42Finish,
            onPressed: _autoComplete,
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
                onStockTap: _onStockTap,
                onPileTap: _onPileTap,
                onPileDoubleTap: _onPileDoubleTap,
              ),
              const SizedBox(height: Insets.md),
              _Tableau(
                game: _game,
                onPileTap: _onPileTap,
                onPileDoubleTap: _onPileDoubleTap,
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

/// Stock, waste and the four foundations.
class _TopRow extends StatelessWidget {
  final SolitaireGame game;
  final VoidCallback onStockTap;
  final void Function(PileRef, [int]) onPileTap;
  final void Function(PileRef, [int]) onPileDoubleTap;

  const _TopRow({
    required this.game,
    required this.onStockTap,
    required this.onPileTap,
    required this.onPileDoubleTap,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Seven slots across, matching the tableau beneath.
        final slot = constraints.maxWidth / 7;
        final cardWidth = slot - Insets.xs;

        return Row(
          children: [
            SizedBox(
              width: slot,
              child: _Slot(
                width: cardWidth,
                child: _StockPile(game: game, onTap: onStockTap),
              ),
            ),
            SizedBox(
              width: slot,
              child: _Slot(
                width: cardWidth,
                child: _WastePile(
                  game: game,
                  onTap: () => onPileTap(const PileRef(PileKind.waste)),
                  onDoubleTap: () =>
                      onPileDoubleTap(const PileRef(PileKind.waste)),
                ),
              ),
            ),
            const Spacer(),
            for (var i = 0; i < 4; i++)
              SizedBox(
                width: slot,
                child: _Slot(
                  width: cardWidth,
                  child: _FoundationPile(
                    game: game,
                    index: i,
                    onTap: () => onPileTap(PileRef(PileKind.foundation, i)),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Sizes a card slot to the standard aspect ratio.
class _Slot extends StatelessWidget {
  final double width;
  final Widget child;

  const _Slot({required this.width, required this.child});

  /// Playing cards are close to 5:7.
  static const double aspect = 5 / 7;

  @override
  Widget build(BuildContext context) => Center(
    child: SizedBox(width: width, height: width / aspect, child: child),
  );
}

class _StockPile extends StatelessWidget {
  final SolitaireGame game;
  final VoidCallback onTap;

  const _StockPile({required this.game, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final empty = game.stockCount == 0;

    return Semantics(
      label: empty
          ? context.l10n.g42StockRecycle
          : context.l10n.g42Stock(game.stockCount),
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: empty
            ? const _EmptySlot(icon: Icons.refresh)
            : const ComicCardBack(),
      ),
    );
  }
}

class _WastePile extends StatelessWidget {
  final SolitaireGame game;
  final VoidCallback onTap;
  final VoidCallback onDoubleTap;

  const _WastePile({
    required this.game,
    required this.onTap,
    required this.onDoubleTap,
  });

  @override
  Widget build(BuildContext context) {
    final card = game.wasteTop;

    if (card == null) {
      return Semantics(
        label: context.l10n.commonCellState(
          context.l10n.g42Waste,
          context.l10n.commonEmpty,
        ),
        excludeSemantics: true,
        child: const _EmptySlot(),
      );
    }

    final selected = game.selection?.from == const PileRef(PileKind.waste);

    return Semantics(
      label: [
        context.l10n.g42Waste,
        _describe(context.l10n, card),
        if (selected) context.l10n.commonSelected,
      ].join(', '),
      button: true,
      selected: selected,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        onDoubleTap: onDoubleTap,
        child: _CardFace(card: card, selected: selected),
      ),
    );
  }
}

class _FoundationPile extends StatelessWidget {
  final SolitaireGame game;
  final int index;
  final VoidCallback onTap;

  const _FoundationPile({
    required this.game,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final pile = game.foundation(index);
    final suit = Suit.values[index];
    final top = pile.isEmpty ? null : pile.last;

    return Semantics(
      label: top == null
          ? context.l10n.commonCellState(
              context.l10n.commonFoundation(cardSuitName(context.l10n, suit)),
              context.l10n.commonEmpty,
            )
          : context.l10n.commonCellState(
              context.l10n.commonFoundation(cardSuitName(context.l10n, suit)),
              _describe(context.l10n, top),
            ),
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: top == null
            ? _EmptySlot(label: suit.symbol, isRed: suit.isRed)
            : _CardFace(card: top),
      ),
    );
  }
}

/// The seven columns.
class _Tableau extends StatelessWidget {
  final SolitaireGame game;
  final void Function(PileRef, [int]) onPileTap;
  final void Function(PileRef, [int]) onPileDoubleTap;

  const _Tableau({
    required this.game,
    required this.onPileTap,
    required this.onPileDoubleTap,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final slot = constraints.maxWidth / 7;
        final cardWidth = slot - Insets.xs;
        final cardHeight = cardWidth / _Slot.aspect;

        // Face-down cards are stacked tighter, so a long column still
        // fits without the board running off the screen.
        final faceUpStep = cardHeight * 0.30;
        final faceDownStep = cardHeight * 0.16;

        // The column heights differ, so the row is sized to the tallest.
        // A card contributes only its step; the last one contributes its
        // full height, which is why cardHeight is added once at the end.
        var tallest = cardHeight;
        for (var col = 0; col < 7; col++) {
          var stacked = 0.0;
          for (final card in game.column(col)) {
            stacked += card.faceUp ? faceUpStep : faceDownStep;
          }
          final total = stacked + cardHeight;
          if (total > tallest) tallest = total;
        }

        return SizedBox(
          height: tallest + Insets.md,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var col = 0; col < 7; col++)
                SizedBox(
                  width: slot,
                  child: _Column(
                    game: game,
                    index: col,
                    cardWidth: cardWidth,
                    cardHeight: cardHeight,
                    faceUpStep: faceUpStep,
                    faceDownStep: faceDownStep,
                    onPileTap: onPileTap,
                    onPileDoubleTap: onPileDoubleTap,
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
  final SolitaireGame game;
  final int index;
  final double cardWidth;
  final double cardHeight;
  final double faceUpStep;
  final double faceDownStep;
  final void Function(PileRef, [int]) onPileTap;
  final void Function(PileRef, [int]) onPileDoubleTap;

  const _Column({
    required this.game,
    required this.index,
    required this.cardWidth,
    required this.cardHeight,
    required this.faceUpStep,
    required this.faceDownStep,
    required this.onPileTap,
    required this.onPileDoubleTap,
  });

  @override
  Widget build(BuildContext context) {
    final cards = game.column(index);
    final pile = PileRef(PileKind.tableau, index);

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
            onTap: () => onPileTap(pile),
            child: GestureDetector(
              onTap: () => onPileTap(pile),
              child: const _EmptySlot(),
            ),
          ),
        ),
      );
    }

    final selection = game.selection;
    final offsets = <double>[];
    var running = 0.0;
    for (final card in cards) {
      offsets.add(running);
      running += card.faceUp ? faceUpStep : faceDownStep;
    }

    return Stack(
      children: [
        for (var i = 0; i < cards.length; i++)
          Positioned(
            top: offsets[i],
            left: Insets.xs / 2,
            width: cardWidth,
            height: cardHeight,
            child: _TableauCard(
              card: cards[i],
              column: index,
              position: i,
              isSelected:
                  selection != null &&
                  selection.from == pile &&
                  i >= selection.cardIndex,
              onTap: () => onPileTap(pile, i),
              onDoubleTap: () => onPileDoubleTap(pile, i),
            ),
          ),
      ],
    );
  }
}

class _TableauCard extends StatelessWidget {
  final PlayingCard card;
  final int column;
  final int position;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onDoubleTap;

  const _TableauCard({
    required this.card,
    required this.column,
    required this.position,
    required this.isSelected,
    required this.onTap,
    required this.onDoubleTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: [
        context.l10n.commonColumnCard(column + 1, position + 1),
        if (card.faceUp)
          _describe(context.l10n, card)
        else
          context.l10n.commonFaceDown,
        if (isSelected) context.l10n.commonSelected,
      ].join(', '),
      button: card.faceUp,
      selected: isSelected,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        onDoubleTap: onDoubleTap,
        child: card.faceUp
            ? _CardFace(card: card, selected: isSelected)
            : const ComicCardBack(),
      ),
    );
  }
}

String _describe(AppLocalizations l, PlayingCard card) =>
    cardName(l, card.rank, card.suit);

/// A face-up card.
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
                    size: 16,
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
