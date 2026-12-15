import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// A board's name, from its id.
String pegBoardName(AppLocalizations l, PegBoard board) => switch (board.id) {
  'cross' => l.g75Cross,
  'lowCross' => l.g75LowCross,
  'longCross' => l.g75LongCross,
  'plus' => l.g75Plus,
  'tee' => l.g75Tee,
  'arrow' => l.g75Arrow,
  'fountain' => l.g75Fountain,
  'ring' => l.g75Ring,
  'pyramid' => l.g75Pyramid,
  'hourglass' => l.g75Hourglass,
  'window' => l.g75Window,
  'diamond' => l.g75Diamond,
  'square' => l.g75Square,
  _ => l.game74Name,
};

/// The screen shared by Peg Solitaire and Hi-Q.
///
/// Presentation only; the rules live in [PegGame].
class PegScreen extends StatefulWidget {
  final String title;
  final GameRules rules;

  /// The puzzles: one board, or a ladder of pattern levels.
  final List<PegBoard> levels;

  /// Where the fewest pegs left at the end of each level is stored.
  final String Function(int level) bestKey;

  final int initialLevel;

  const PegScreen({
    super.key,
    required this.title,
    required this.rules,
    required this.levels,
    required this.bestKey,
    this.initialLevel = 0,
  });

  @override
  State<PegScreen> createState() => _PegScreenState();
}

class _PegScreenState extends State<PegScreen> {
  late int _level = widget.initialLevel.clamp(0, widget.levels.length - 1);
  late PegGame _game = PegGame(_board);

  PegBoard get _board => widget.levels[_level];

  /// Fewest pegs ever left at the end of each level; missing means not
  /// played yet.
  final Map<int, int> _bests = {};

  int get _best => _bests[_level] ?? 0;
  bool _recorded = false;
  bool _usedHint = false;
  (int, int)? _selected;
  String Function(AppLocalizations l)? _notice;

  @override
  void initState() {
    super.initState();
    _loadBest();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      for (var i = 0; i < widget.levels.length; i++) {
        final value = prefs.getInt(widget.bestKey(i));
        if (value != null) _bests[i] = value;
      }
    });
  }

  Future<void> _saveBest(int level, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(widget.bestKey(level), value);
  }

  void _setLevel(int index) {
    if (index < 0 || index >= widget.levels.length || index == _level) return;
    setState(() {
      _level = index;
      _game = PegGame(_board);
      _selected = null;
      _notice = null;
      _recorded = false;
      _usedHint = false;
    });
  }

  void _reset() {
    setState(() {
      _game.reset();
      _selected = null;
      _notice = null;
      _recorded = false;
      _usedHint = false;
    });
  }

  void _undo() {
    setState(() {
      _game.undo();
      _selected = null;
      _notice = null;
      _recorded = false;
    });
  }

  void _afterJump() {
    if (!_game.isStuck || _recorded) return;
    _recorded = true;
    _selected = null;
    GameFeel.success();
    if (_usedHint) return;
    if (_best == 0 || _game.pegCount < _best) {
      _bests[_level] = _game.pegCount;
      _saveBest(_level, _game.pegCount);
    }
  }

  void _tapHole(int row, int col) {
    if (_game.isStuck) return;
    setState(() {
      _notice = null;
      final from = _selected;
      if (_game.hasPeg(row, col)) {
        _selected = from == (row, col) ? null : (row, col);
        if (_selected != null && _game.jumpsFrom(row, col).isEmpty) {
          _notice = (l) => l.g74NoJump;
        }
        return;
      }
      if (from == null) return;
      if (_game.jump(from, (row, col))) {
        _selected = null;
        GameFeel.tick();
        _afterJump();
      } else {
        _notice = (l) => l.g74BadJump;
        GameFeel.tap();
      }
    });
  }

  void _hint() {
    final (kind, jump) = _game.hint();
    setState(() {
      _selected = null;
      switch (kind) {
        case PegHint.move:
          _usedHint = true;
          _notice = null;
          _game.jump(jump!.$1, jump.$3);
          GameFeel.success();
          _afterJump();
        case PegHint.deadEnd:
          _notice = (l) => l.g74DeadEnd;
        case PegHint.unknown:
          _notice = (l) => l.g74HintTimeout;
        case PegHint.solved:
          break;
      }
    });
  }

  String _status(AppLocalizations l) {
    final left = _game.pegCount;
    if (_game.isSolved) return l.g74Solved;
    if (_game.isStuck) {
      return left == 1 ? l.g74NotOnFinish : l.g74Stuck(left);
    }
    if (_notice case final notice?) return notice(l);
    if (_selected != null) return l.g74TapHole;
    return l.g74TapPeg;
  }

  @override
  Widget build(BuildContext context) {
    final targets = _selected == null
        ? const <(int, int)>{}
        : {for (final j in _game.jumpsFrom(_selected!.$1, _selected!.$2)) j.$3};
    final over = _game.isStuck;
    final ladder = widget.levels.length > 1;
    final hasNext = ladder && _level + 1 < widget.levels.length;
    final solvedCount = _bests.values.where((v) => v == 1).length;

    final l = context.l10n;
    return GameScaffold(
      title: widget.title,
      rules: widget.rules,
      onRestart: _reset,
      confirmRestart: _game.moves > 0 && !over,
      actions: [
        IconButton(
          icon: const Icon(Icons.undo),
          tooltip: l.commonUndo,
          onPressed: _game.canUndo ? _undo : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.g74Pegs,
            value: _game.pegCount,
            highlighted: true,
          ),
          ScorePill.number(label: l.g74Jumps, value: _game.moves),
          ScorePill(
            label: l.commonBest,
            value: _best == 0 ? '—' : l.g74LeftCount(_best),
            icon: Icons.emoji_events,
          ),
          if (ladder)
            ScorePill(
              label: l.commonSolved,
              value: '$solvedCount/${widget.levels.length}',
            ),
        ],
      ),
      banner: over
          ? WinBanner(
              outcome: _game.isSolved ? GameOutcome.won : GameOutcome.lost,
              message: _game.isSolved
                  ? l.g74SolvedBang
                  : l.g74PegsLeft(_game.pegCount),
              detail: _usedHint
                  ? l.commonNotRecordedHint
                  : _game.isSolved
                  ? l.g74LastPegFinish
                  : l.g74UndoTryAnother,
              isNewRecord: !_usedHint && _best == _game.pegCount,
              onPlayAgain: _game.isSolved && hasNext
                  ? () => _setLevel(_level + 1)
                  : _reset,
              playAgainLabel: _game.isSolved && hasNext
                  ? l.g74NextPattern
                  : l.commonPlayAgain,
            )
          : null,
      body: Column(
        children: [
          if (ladder)
            _PatternPicker(
              index: _level,
              count: widget.levels.length,
              name: pegBoardName(l, _board),
              solved: _best == 1,
              onChanged: _setLevel,
            ),
          Expanded(
            child: GameBoard(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final cell = min(
                    constraints.maxWidth / _board.cols,
                    constraints.maxHeight / _board.rows,
                  );
                  return Center(
                    child: SizedBox(
                      width: cell * _board.cols,
                      height: cell * _board.rows,
                      child: Column(
                        children: [
                          for (var r = 0; r < _board.rows; r++)
                            Expanded(
                              child: Row(
                                children: [
                                  for (var c = 0; c < _board.cols; c++)
                                    Expanded(
                                      child: _board.hasHole(r, c)
                                          ? _Hole(
                                              row: r,
                                              col: c,
                                              peg: _game.hasPeg(r, c),
                                              selected: _selected == (r, c),
                                              target: targets.contains((r, c)),
                                              finish: _board.finish == (r, c),
                                              onTap: () => _tapHole(r, c),
                                            )
                                          : const SizedBox.shrink(),
                                    ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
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
          const SizedBox(height: Insets.xs),
          OutlinedButton.icon(
            onPressed: over ? null : _hint,
            icon: const Icon(Icons.lightbulb_outline, size: 18),
            label: Text(l.commonHint, textDirection: context.languageDirection),
          ),
        ],
      ),
    );
  }
}

class _PatternPicker extends StatelessWidget {
  final int index;
  final int count;
  final String name;
  final bool solved;
  final ValueChanged<int> onChanged;

  const _PatternPicker({
    required this.index,
    required this.count,
    required this.name,
    required this.solved,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          tooltip: context.l10n.g74PatternPrevious,
          onPressed: index > 0 ? () => onChanged(index - 1) : null,
          icon: const Icon(Icons.chevron_left),
        ),
        Flexible(
          child: Text(
            '${index + 1}. $name',
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleMedium,
            textDirection: context.languageDirection,
          ),
        ),
        if (solved) ...[
          const SizedBox(width: Insets.xs),
          Icon(
            Icons.check_circle,
            size: 18,
            color: Theme.of(context).colorScheme.primary,
          ),
        ],
        IconButton(
          tooltip: context.l10n.g74PatternNext,
          onPressed: index + 1 < count ? () => onChanged(index + 1) : null,
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }
}

class _Hole extends StatelessWidget {
  final int row;
  final int col;
  final bool peg;
  final bool selected;
  final bool target;
  final bool finish;
  final VoidCallback onTap;

  const _Hole({
    required this.row,
    required this.col,
    required this.peg,
    required this.selected,
    required this.target,
    required this.finish,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final ink = ComicInk.of(context);

    final l = context.l10n;
    return Semantics(
      label: joinStates(l, [
        l.commonCellAt(row + 1, col + 1),
        if (peg) l.g74Peg else l.commonEmpty,
        if (finish) l.g74FinishHole,
        if (selected) l.commonSelected,
        if (target) l.g74CanLand,
      ]),
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(3),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // The finish hole carries an outer ring, wider than a peg,
              // so it stays visible when a peg stands on it.
              if (finish)
                FractionallySizedBox(
                  widthFactor: 0.98,
                  heightFactor: 0.98,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: GameColors.info, width: 2.5),
                    ),
                  ),
                ),
              // The hole.
              FractionallySizedBox(
                widthFactor: 0.62,
                heightFactor: 0.62,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    // Holes a peg can land in glow green.
                    color: target
                        ? Color.alphaBlend(
                            GameColors.success.withValues(alpha: 0.45),
                            surface.cell,
                          )
                        : surface.cell,
                    border: Border.all(
                      color: target
                          ? GameColors.success
                          : finish
                          ? GameColors.info
                          : ink.line.withValues(alpha: 0.6),
                      width: target || finish ? 2.5 : 1.5,
                    ),
                  ),
                ),
              ),
              // The peg.
              AnimatedScale(
                duration: motion(context, Motion.quick),
                curve: Motion.standard,
                scale: peg ? 1 : 0,
                child: FractionallySizedBox(
                  widthFactor: selected ? 0.86 : 0.74,
                  heightFactor: selected ? 0.86 : 0.74,
                  // A wooden peg drawn in ink: flat fill, outline, hard
                  // shadow and a cream glint. A lifted peg turns the accent.
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: selected
                          ? context.look.colors.accent
                          : const Color(0xFFD9915A),
                      border: Border.all(color: GameColors.ink, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: ink.shadow,
                          offset: Offset(selected ? 3 : 2, selected ? 3 : 2),
                        ),
                      ],
                    ),
                    child: const Align(
                      alignment: Alignment(-0.45, -0.45),
                      child: FractionallySizedBox(
                        widthFactor: 0.26,
                        heightFactor: 0.26,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xCCFFFBF0),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
