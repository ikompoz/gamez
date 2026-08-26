import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Towers of Hanoi — move the stack, never a larger disc onto a smaller one.
///
/// Presentation only; the rules live in [HanoiGame].
class GameScreen extends StatefulWidget {
  /// Discs to start with. Tests use this to skip the picker.
  final int? discs;

  const GameScreen({super.key, this.discs});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Move the whole stack onto another peg.',
  rules: [
    'Tap a peg to lift its top disc, then tap where it should go.',
    'Only one disc moves at a time.',
    'A disc may never rest on a smaller one.',
    'Finishing on either of the other two pegs counts.',
  ],
  tips: [
    'N discs always take 2^N − 1 moves at best: 7 for three, 63 for six.',
    'To move N discs you first have to move N−1 out of the way, which is '
        'the whole puzzle in one sentence.',
    'Undo is free — it takes the move back off your count too.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  late HanoiGame _game;

  /// Fewest moves used to solve the current disc count. -1 means none yet.
  int _best = -1;
  bool _recorded = false;

  /// The move the hint button is pointing at, cleared once it is played.
  HanoiMove? _hint;

  @override
  void initState() {
    super.initState();
    _game = HanoiGame(discs: widget.discs ?? 4);
    _loadBest();
  }

  /// Best scores are kept per disc count.
  ///
  /// The shipped version used one key for all of them, so a 7-move win at
  /// three discs became a record no six-disc game could ever beat — its own
  /// optimum is 63 — and the board showed "Best: 7" while you played it.
  String get _bestKey => 'game_46_bestscore_${_game.discs}';

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _best = prefs.getInt(_bestKey) ?? -1);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey, value);
  }

  void _newGame() {
    setState(() {
      _game.newGame();
      _recorded = false;
      _hint = null;
    });
  }

  void _setDiscs(int discs) {
    if (discs == _game.discs) return;
    setState(() {
      _game.setDiscs(discs);
      _recorded = false;
      _hint = null;
      _best = -1;
    });
    _loadBest();
  }

  void _recordIfSolved() {
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    HapticFeedback.mediumImpact();
    if (_best < 0 || _game.moves < _best) {
      _best = _game.moves;
      _saveBest(_best);
    }
  }

  void _onPegTap(int index) {
    if (_game.isSolved) return;
    setState(() {
      final moved = _game.tap(index);
      if (moved) {
        _hint = null;
        HapticFeedback.lightImpact();
        _recordIfSolved();
      } else {
        HapticFeedback.selectionClick();
      }
    });
  }

  void _undo() {
    setState(() {
      if (_game.undo()) {
        _hint = null;
        _recorded = false;
        HapticFeedback.selectionClick();
      }
    });
  }

  void _showHint() {
    setState(() {
      _hint = _game.hint();
      _game.clearSelection();
    });
  }

  String get _status {
    if (_game.isSolved) {
      return _game.isPerfect
          ? 'Solved in ${_game.moves} — the fewest possible.'
          : 'Solved in ${_game.moves}, ${_game.wastedMoves} more than needed.';
    }
    if (_hint != null) {
      return 'Try disc ${_hint!.disc}: '
          '${HanoiMove.pegName(_hint!.from)} → ${HanoiMove.pegName(_hint!.to)}.';
    }
    if (_game.selected != null) {
      return 'Tap a peg to place it.';
    }
    return '${_game.movesRemaining} moves from here at best.';
  }

  @override
  Widget build(BuildContext context) {
    return GameScaffold(
      title: 'Towers of Hanoi',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      actions: [
        IconButton(
          icon: const Icon(Icons.undo),
          tooltip: 'Undo',
          onPressed: _game.canUndo && !_game.isSolved ? _undo : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: 'Moves',
            value: _game.moves,
            highlighted: true,
          ),
          ScorePill.number(label: 'Best possible', value: _game.optimalMoves),
          ScorePill(
            label: 'Best',
            value: _best < 0 ? '—' : '$_best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: _game.isPerfect
                  ? 'Perfect — ${_game.moves} moves'
                  : 'Solved in ${_game.moves} moves',
              detail: _game.isPerfect
                  ? 'The fewest possible for ${_game.discs} discs'
                  : '${_game.optimalMoves} is the fewest possible',
              isNewRecord: _best == _game.moves,
              onPlayAgain: _newGame,
            )
          : null,
      body: Column(
        children: [
          _DiscPicker(
            selected: _game.discs,
            onChanged: _setDiscs,
          ),
          Expanded(
            child: _Pegs(
              game: _game,
              hint: _hint,
              onPegTap: _onPegTap,
            ),
          ),
        ],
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
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: OutlinedButton.icon(
                  onPressed: _game.canUndo && !_game.isSolved ? _undo : null,
                  icon: const Icon(Icons.undo, size: 18),
                  label: const Text('Undo', overflow: TextOverflow.ellipsis),
                ),
              ),
              const SizedBox(width: Insets.md),
              Flexible(
                child: FilledButton.tonalIcon(
                  onPressed: _game.isSolved ? null : _showHint,
                  icon: const Icon(Icons.lightbulb_outline, size: 18),
                  label: const Text('Hint', overflow: TextOverflow.ellipsis),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DiscPicker extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onChanged;

  const _DiscPicker({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: Insets.md),
      child: Row(
        children: [
          Text('Discs', style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(width: Insets.sm),
          for (final count in HanoiGame.discOptions)
            Padding(
              padding: const EdgeInsets.only(right: Insets.xs),
              child: ChoiceChip(
                label: Text('$count'),
                selected: selected == count,
                onSelected: (_) => onChanged(count),
              ),
            ),
        ],
      ),
    );
  }
}

class _Pegs extends StatelessWidget {
  final HanoiGame game;
  final HanoiMove? hint;
  final ValueChanged<int> onPegTap;

  const _Pegs({
    required this.game,
    required this.hint,
    required this.onPegTap,
  });

  @override
  Widget build(BuildContext context) {
    return GameBoard(
      aspectRatio: 3 / 2,
      innerPadding: const EdgeInsets.fromLTRB(
        Insets.sm,
        Insets.md,
        Insets.sm,
        Insets.sm,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < HanoiGame.pegCount; i++)
            Expanded(
              child: _Peg(
                game: game,
                index: i,
                isHintSource: hint?.from == i,
                isHintTarget: hint?.to == i,
                onTap: () => onPegTap(i),
              ),
            ),
        ],
      ),
    );
  }
}

class _Peg extends StatelessWidget {
  final HanoiGame game;
  final int index;
  final bool isHintSource;
  final bool isHintTarget;
  final VoidCallback onTap;

  const _Peg({
    required this.game,
    required this.index,
    required this.isHintSource,
    required this.isHintTarget,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final discs = game.peg(index);
    final selected = game.selected == index;
    final name = HanoiMove.pegName(index);

    return Semantics(
      label: 'Peg $name, '
          '${discs.isEmpty ? "empty" : "discs ${discs.reversed.join(", ")}"}'
          '${selected ? ", selected" : ""}'
          '${isHintTarget ? ", hint target" : ""}',
      button: true,
      selected: selected,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: Insets.xs / 2),
          child: AnimatedContainer(
            duration: Motion.quick,
            curve: Motion.standard,
            decoration: BoxDecoration(
              color: selected
                  ? GameColors.warning.withValues(alpha: 0.14)
                  : isHintTarget || isHintSource
                      ? GameColors.info.withValues(alpha: 0.12)
                      : Colors.transparent,
              borderRadius: Corners.mdAll,
              border: Border.all(
                color: selected
                    ? GameColors.warning
                    : isHintTarget || isHintSource
                        ? GameColors.info
                        : Colors.transparent,
                width: 2,
              ),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Every peg sizes its discs against the largest in play, so
                // a disc keeps the same width whichever peg it sits on.
                final slot = constraints.maxHeight / (game.discs + 1);
                final discHeight = (slot * 0.8).clamp(6.0, 26.0);

                return Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    // The spindle.
                    Positioned(
                      bottom: 0,
                      top: slot * 0.4,
                      child: Container(
                        width: 6,
                        decoration: BoxDecoration(
                          color: surface.gridLine,
                          borderRadius: Corners.pillAll,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Container(
                        height: 4,
                        decoration: BoxDecoration(
                          color: surface.gridLine,
                          borderRadius: Corners.pillAll,
                        ),
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        // A Column lays its first child out highest, while
                        // the peg stores its bottom disc first — so the
                        // list is reversed or the stack renders upside
                        // down, largest disc on top.
                        for (final size in discs.reversed)
                          _Disc(
                            size: size,
                            largest: game.discs,
                            width: constraints.maxWidth,
                            height: discHeight,
                            isTop: size == discs.last,
                            highlighted: isHintSource && size == discs.last,
                          ),
                        const SizedBox(height: 4),
                      ],
                    ),
                    Positioned(
                      top: 0,
                      child: Text(
                        name,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _Disc extends StatelessWidget {
  final int size;
  final int largest;
  final double width;
  final double height;
  final bool isTop;
  final bool highlighted;

  const _Disc({
    required this.size,
    required this.largest,
    required this.width,
    required this.height,
    required this.isTop,
    required this.highlighted,
  });

  @override
  Widget build(BuildContext context) {
    // Narrowest disc keeps a third of the width so a 7-disc board still
    // shows a visible difference between neighbouring sizes.
    final fraction = 0.34 + 0.62 * ((size - 1) / (largest - 1).clamp(1, 99));
    final color = GameColors.palette[(size - 1) % GameColors.palette.length];

    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: AnimatedContainer(
        duration: Motion.quick,
        curve: Motion.standard,
        width: width * fraction,
        height: height,
        decoration: BoxDecoration(
          color: color,
          borderRadius: Corners.pillAll,
          border: highlighted
              ? Border.all(color: GameColors.info, width: 2)
              : Border.all(color: Colors.black.withValues(alpha: 0.18)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isTop ? 0.28 : 0.14),
              blurRadius: isTop ? 4 : 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                '$size',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 11,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
