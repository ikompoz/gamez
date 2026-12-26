import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Spider Solitaire, one suit — ten columns, five deals, eight runs to find.
///
/// Presentation only; the rules live in [SpiderGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests so a deal plays out predictably.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g44Objective,
  rules: [l.g44Rule1, l.g44Rule2, l.g44Rule3, l.g44Rule4, l.g44Rule5],
  tips: [l.g44Tip1, l.g44Tip2, l.g44Tip3],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_44_bestscore';

  late SpiderGame _game;

  /// Highest score reached, persisted. -1 means nothing recorded yet.
  int _best = -1;

  /// True once a win has been recorded, so it counts only once.
  bool _recorded = false;

  @override
  void initState() {
    super.initState();
    _game = SpiderGame(random: widget.random);
    _loadBest();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _best = prefs.getInt(_bestScoreKey) ?? -1);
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

  void _recordIfWon() {
    if (!_game.isWon || _recorded) return;
    _recorded = true;
    GameFeel.success();
    if (_game.score > _best) {
      _best = _game.score;
      _saveBest(_best);
    }
  }

  void _onCardTap(int col, int index) {
    setState(() {
      // Holding something and this is a legal landing: play it.
      if (_game.selectedColumn != null && _game.canDropOn(col)) {
        _game.moveTo(col);
        _recordIfWon();
        GameFeel.tap();
        return;
      }

      // Otherwise treat the tap as picking something up. select() toggles
      // on the held run, so nothing is cleared first.
      final grabbed = _game.selectedColumn == col
          ? _game.select(col, index)
          : _game.selectLongestRunAt(col, index);
      if (grabbed) GameFeel.tick();
    });
  }

  void _onColumnTap(int col) {
    setState(() {
      if (_game.selectedColumn != null && _game.canDropOn(col)) {
        _game.moveTo(col);
        _recordIfWon();
        GameFeel.tap();
        return;
      }
      _game.clearSelection();
    });
  }

  void _deal() {
    setState(() {
      if (_game.deal()) {
        _recordIfWon();
        GameFeel.success();
      }
    });
  }

  void _undo() {
    setState(() {
      if (_game.undo()) GameFeel.tick();
    });
  }

  String _status(AppLocalizations l) {
    if (_game.isWon) return l.g44AllRuns;
    if (_game.selectedCount > 0) {
      final held = _game.selectedCount;
      return held == 1 ? l.g44HoldingOne : l.g44Holding(held);
    }
    if (_game.isStuck) return l.g44Stuck;
    if (_game.isBlockedByEmptyColumn) {
      return l.g44FillEmpty;
    }
    if (!_game.hasMoves) return l.g44NoMoves;
    return '${l.g44DealsLeft(_game.stockDealsLeft)} · '
        '${l.g44FaceDownCount(_game.hiddenCards)}';
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return GameScaffold(
      title: l.game44Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isWon,
      actions: [
        IconButton(
          icon: const Icon(Icons.undo),
          tooltip: l.commonUndo,
          onPressed: _game.canUndo ? _undo : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.g44Runs,
            value: '${_game.completedRuns}/${SpiderGame.runsToWin}',
            highlighted: true,
          ),
          ScorePill.number(label: l.commonScore, value: _game.score),
          ScorePill(
            label: l.commonBest,
            value: _best < 0 ? '—' : '$_best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isWon
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.commonSolvedInMoves(_game.moves),
              detail: l.commonFinalScore(_game.score),
              isNewRecord: _best == _game.score,
              onPlayAgain: _newGame,
              playAgainLabel: l.commonNewDeal,
            )
          : _game.isStuck
          ? WinBanner(
              outcome: GameOutcome.lost,
              message: l.commonNoMovesLeft,
              detail: l.g44RunsCompleted(
                _game.completedRuns,
                SpiderGame.runsToWin,
              ),
              onPlayAgain: _newGame,
              playAgainLabel: l.commonNewDeal,
            )
          : null,
      body: _Tableau(
        game: _game,
        onCardTap: _onCardTap,
        onColumnTap: _onColumnTap,
      ),
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _status(l),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
            textDirection: context.languageDirection,
          ),
          const SizedBox(height: Insets.sm),
          // Flexible rather than fixed: at 320px the two buttons and their
          // labels overflow the row by 25px, which hides part of Deal.
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: OutlinedButton.icon(
                  onPressed: _game.canUndo ? _undo : null,
                  icon: const Icon(Icons.undo, size: 18),
                  label: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      l.commonUndo,
                      textDirection: context.languageDirection,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: Insets.md),
              Flexible(
                child: FilledButton.icon(
                  onPressed: _game.canDeal ? _deal : null,
                  icon: const Icon(Icons.style, size: 18),
                  label: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      l.g44Deal(_game.stockDealsLeft),
                      textDirection: context.languageDirection,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The ten columns.
///
/// Ten columns will not fit a phone at a readable card width, so the board
/// scrolls sideways below a threshold rather than shrinking cards until the
/// ranks are unreadable.
class _Tableau extends StatelessWidget {
  final SpiderGame game;
  final void Function(int column, int index) onCardTap;
  final ValueChanged<int> onColumnTap;

  const _Tableau({
    required this.game,
    required this.onCardTap,
    required this.onColumnTap,
  });

  /// Below this a card's rank stops being legible.
  static const double minColumnWidth = 44;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final available = constraints.maxWidth - Insets.sm * 2;
        final natural = available / SpiderGame.columnCount;
        final columnWidth = max(natural, minColumnWidth);
        final boardWidth = columnWidth * SpiderGame.columnCount;

        final columns = Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var col = 0; col < SpiderGame.columnCount; col++)
              _Column(
                game: game,
                index: col,
                width: columnWidth,
                onCardTap: onCardTap,
                onColumnTap: onColumnTap,
              ),
          ],
        );

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: Insets.sm),
          child: SingleChildScrollView(
            child: SizedBox(
              width: boardWidth,
              child: Padding(
                padding: const EdgeInsets.only(bottom: Insets.md),
                child: columns,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Column extends StatelessWidget {
  final SpiderGame game;
  final int index;
  final double width;
  final void Function(int column, int index) onCardTap;
  final ValueChanged<int> onColumnTap;

  const _Column({
    required this.game,
    required this.index,
    required this.width,
    required this.onCardTap,
    required this.onColumnTap,
  });

  /// Playing cards are close to 5:7.
  static const double aspect = 5 / 7;

  @override
  Widget build(BuildContext context) {
    final cards = game.column(index);
    final cardWidth = width - Insets.xs;
    final cardHeight = cardWidth / aspect;

    // Face-down cards peek less than face-up ones: only face-up cards need
    // to show a rank, and a tighter stack keeps long columns on screen.
    double offsetFor(int i) =>
        cards[i].faceUp ? cardHeight * 0.30 : cardHeight * 0.16;

    final tops = <double>[];
    var y = 0.0;
    for (var i = 0; i < cards.length; i++) {
      tops.add(y);
      y += offsetFor(i);
    }
    final height = cards.isEmpty ? cardHeight : tops.last + cardHeight;

    final isDropTarget = game.selectedColumn != null && game.canDropOn(index);

    return SizedBox(
      width: width,
      height: height + Insets.xs,
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: Insets.xs / 2,
            width: cardWidth,
            height: cardHeight,
            child: Semantics(
              label: [
                context.l10n.commonColumn(index + 1),
                if (cards.isEmpty) context.l10n.commonEmpty,
                if (isDropTarget) context.l10n.g44CanDrop,
              ].join(', '),
              button: true,
              excludeSemantics: true,
              onTap: () => onColumnTap(index),
              child: GestureDetector(
                onTap: () => onColumnTap(index),
                child: _EmptySlot(highlighted: isDropTarget),
              ),
            ),
          ),
          for (var i = 0; i < cards.length; i++)
            Positioned(
              top: tops[i],
              left: Insets.xs / 2,
              width: cardWidth,
              height: cardHeight,
              child: _CardView(
                card: cards[i],
                column: index,
                indexInColumn: i,
                selected:
                    game.selectedColumn == index &&
                    i >= (game.selectedIndex ?? cards.length),
                isTop: i == cards.length - 1,
                isDropTarget: isDropTarget && i == cards.length - 1,
                onTap: onCardTap,
              ),
            ),
        ],
      ),
    );
  }
}

class _CardView extends StatelessWidget {
  final SpiderCard card;
  final int column;
  final int indexInColumn;
  final bool selected;
  final bool isTop;
  final bool isDropTarget;
  final void Function(int column, int index) onTap;

  const _CardView({
    required this.card,
    required this.column,
    required this.indexInColumn,
    required this.selected,
    required this.isTop,
    required this.isDropTarget,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final label = [
      l.commonColumnCard(column + 1, indexInColumn + 1),
      if (card.faceUp) cardRankName(l, card.rank) else l.commonFaceDown,
      if (selected) l.commonSelected,
      if (isDropTarget) l.g44CanDrop,
    ].join(', ');

    return Semantics(
      label: label,
      button: true,
      selected: selected,
      excludeSemantics: true,
      onTap: () => onTap(column, indexInColumn),
      child: GestureDetector(
        onTap: () => onTap(column, indexInColumn),
        child: card.faceUp
            ? _FaceUp(card: card, selected: selected, isTop: isTop)
            : const ComicCardBack(radius: Corners.sm, depth: 1.5),
      ),
    );
  }
}

class _FaceUp extends StatelessWidget {
  final SpiderCard card;
  final bool selected;
  final bool isTop;

  const _FaceUp({
    required this.card,
    required this.selected,
    required this.isTop,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: motion(context, Motion.instant),
      curve: Motion.standard,
      decoration: ComicCards.face(
        context,
        selected: selected,
        radius: Corners.sm,
        depth: isTop ? 2.5 : 1.5,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Type scales with the card so a narrow phone stays readable.
          final size = (constraints.maxWidth * 0.36).clamp(10.0, 20.0);
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      card.label,
                      style: context.look.text
                          .display(size * 1.1, color: GameColors.ink)
                          .copyWith(height: 1.1),
                      textDirection: context.languageDirection,
                    ),
                  ),
                ),
                Text(
                  '♠',
                  style: TextStyle(
                    color: GameColors.ink,
                    fontSize: size * 0.8,
                    fontWeight: FontWeight.w900,
                    height: 1.1,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _EmptySlot extends StatelessWidget {
  final bool highlighted;

  const _EmptySlot({required this.highlighted});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: motion(context, Motion.quick),
      curve: Motion.standard,
      decoration: ComicCards.slot(
        context,
        highlighted: highlighted,
        radius: Corners.sm,
      ),
    );
  }
}
