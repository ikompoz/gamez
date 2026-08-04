import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

const _rules = GameRules(
  objective:
      'Build eight runs from King down to Ace. Each completed run leaves '
      'the board.',
  rules: [
    'Move a card onto one exactly one rank higher — a 7 goes on an 8.',
    'A descending run moves as a single unit if nothing sits on top of it.',
    'Any card may start an empty column.',
    'Dealing adds one card to every column, but only when no column is '
        'empty.',
    'Uncovering a face-down card turns it over.',
  ],
  tips: [
    'Empty a column when you can — it is the only place a King will go.',
    'Before dealing, check that every column can take the card it is about '
        'to get; a deal you cannot use is hard to recover from.',
    'Undo is unlimited up to your last deal, so trying a line costs nothing.',
  ],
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
    HapticFeedback.mediumImpact();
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
        HapticFeedback.lightImpact();
        return;
      }

      // Otherwise treat the tap as picking something up. select() toggles
      // on the held run, so nothing is cleared first.
      final grabbed = _game.selectedColumn == col
          ? _game.select(col, index)
          : _game.selectLongestRunAt(col, index);
      if (grabbed) HapticFeedback.selectionClick();
    });
  }

  void _onColumnTap(int col) {
    setState(() {
      if (_game.selectedColumn != null && _game.canDropOn(col)) {
        _game.moveTo(col);
        _recordIfWon();
        HapticFeedback.lightImpact();
        return;
      }
      _game.clearSelection();
    });
  }

  void _deal() {
    setState(() {
      if (_game.deal()) {
        _recordIfWon();
        HapticFeedback.mediumImpact();
      }
    });
  }

  void _undo() {
    setState(() {
      if (_game.undo()) HapticFeedback.selectionClick();
    });
  }

  String get _status {
    if (_game.isWon) return 'All eight runs complete.';
    if (_game.selectedCount > 0) {
      final held = _game.selectedCount;
      return held == 1
          ? 'Holding a card — tap where it goes.'
          : 'Holding $held cards — tap where they go.';
    }
    if (_game.isStuck) return 'No moves left and nothing to undo.';
    if (_game.isBlockedByEmptyColumn) {
      return 'Fill the empty column before dealing.';
    }
    if (!_game.hasMoves) return 'No moves left — undo, or deal again.';
    return '${_game.stockDealsLeft} '
        '${_game.stockDealsLeft == 1 ? "deal" : "deals"} left · '
        '${_game.hiddenCards} cards face down.';
  }

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Spider Solitaire',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isWon,
      actions: [
        IconButton(
          icon: const Icon(Icons.undo),
          tooltip: 'Undo',
          onPressed: _game.canUndo ? _undo : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Runs',
            value: '${_game.completedRuns}/${SpiderGame.runsToWin}',
            highlighted: true,
          ),
          ScorePill.number(label: 'Score', value: _game.score),
          ScorePill(
            label: 'Best',
            value: _best < 0 ? '—' : '$_best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isWon
          ? WinBanner(
              outcome: GameOutcome.won,
              message: 'Solved in ${_game.moves} moves',
              detail: 'Score ${_game.score}',
              isNewRecord: _best == _game.score,
              onPlayAgain: _newGame,
              playAgainLabel: 'New Deal',
            )
          : _game.isStuck
              ? WinBanner(
                  outcome: GameOutcome.lost,
                  message: 'No moves left',
                  detail: '${_game.completedRuns} of '
                      '${SpiderGame.runsToWin} runs completed',
                  onPlayAgain: _newGame,
                  playAgainLabel: 'New Deal',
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
            _status,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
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
                  label: const Text('Undo', overflow: TextOverflow.ellipsis),
                ),
              ),
              const SizedBox(width: Insets.md),
              Flexible(
                child: FilledButton.icon(
                  onPressed: _game.canDeal ? _deal : null,
                  icon: const Icon(Icons.style, size: 18),
                  label: Text(
                    'Deal (${_game.stockDealsLeft})',
                    overflow: TextOverflow.ellipsis,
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
    double offsetFor(int i) => cards[i].faceUp ? cardHeight * 0.30 : cardHeight * 0.16;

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
              label: 'Column ${index + 1}'
                  '${cards.isEmpty ? ', empty' : ''}'
                  '${isDropTarget ? ', can drop here' : ''}',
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
                selected: game.selectedColumn == index &&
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
    final label = 'Column ${column + 1} card ${indexInColumn + 1}, '
        '${card.faceUp ? card.label : "face down"}'
        '${selected ? ', selected' : ''}'
        '${isDropTarget ? ', can drop here' : ''}';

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
            : const _FaceDown(),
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
      duration: Motion.instant,
      curve: Motion.standard,
      decoration: BoxDecoration(
        color: selected ? const Color(0xFFFFF3C4) : Colors.white,
        borderRadius: Corners.smAll,
        border: Border.all(
          color: selected ? GameColors.warning : const Color(0x33000000),
          width: selected ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isTop ? 0.22 : 0.12),
            blurRadius: isTop ? 4 : 2,
            offset: const Offset(0, 1),
          ),
        ],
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
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: size,
                        fontWeight: FontWeight.w700,
                        height: 1.1,
                      ),
                    ),
                  ),
                ),
                Text(
                  '♠',
                  style: TextStyle(
                    color: Colors.black54,
                    fontSize: size * 0.8,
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

class _FaceDown extends StatelessWidget {
  const _FaceDown();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF3F51B5), Color(0xFF283593)],
        ),
        borderRadius: Corners.smAll,
        border: Border.all(color: const Color(0x33FFFFFF)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: const Center(
        child: Icon(Icons.grid_view_rounded, size: 14, color: Color(0x55FFFFFF)),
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
      duration: Motion.quick,
      curve: Motion.standard,
      decoration: BoxDecoration(
        color: highlighted
            ? GameColors.success.withValues(alpha: 0.22)
            : Colors.white.withValues(alpha: 0.06),
        borderRadius: Corners.smAll,
        border: Border.all(
          color: highlighted
              ? GameColors.success
              : Colors.white.withValues(alpha: 0.22),
          width: highlighted ? 2 : 1,
        ),
      ),
    );
  }
}
