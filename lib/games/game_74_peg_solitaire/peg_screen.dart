import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// The screen shared by Peg Solitaire and Hi-Q.
///
/// Presentation only; the rules live in [PegGame].
class PegScreen extends StatefulWidget {
  final String title;
  final GameRules rules;
  final PegBoard board;

  /// Fewest pegs left at the end is stored under this key.
  final String bestKey;

  /// A known solution, used for hints while the player stays on it —
  /// for boards too large to solve quickly from anywhere.
  final List<((int, int), (int, int))>? reference;

  const PegScreen({
    super.key,
    required this.title,
    required this.rules,
    required this.board,
    required this.bestKey,
    this.reference,
  });

  @override
  State<PegScreen> createState() => _PegScreenState();
}

class _PegScreenState extends State<PegScreen> {
  late final PegGame _game = PegGame(widget.board);

  /// Fewest pegs ever left at the end. 0 means not played yet.
  int _best = 0;
  bool _recorded = false;
  bool _usedHint = false;
  (int, int)? _selected;
  String? _notice;

  @override
  void initState() {
    super.initState();
    _loadBest();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _best = prefs.getInt(widget.bestKey) ?? 0);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(widget.bestKey, value);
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
    HapticFeedback.mediumImpact();
    if (_usedHint) return;
    if (_best == 0 || _game.pegCount < _best) {
      _best = _game.pegCount;
      _saveBest(_best);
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
          _notice = 'That peg has no jump.';
        }
        return;
      }
      if (from == null) return;
      if (_game.jump(from, (row, col))) {
        _selected = null;
        HapticFeedback.selectionClick();
        _afterJump();
      } else {
        _notice = 'A peg jumps over one neighbour into an empty hole.';
        HapticFeedback.lightImpact();
      }
    });
  }

  /// The next jump of the reference solution, if the board is on it.
  Jump? _referenceStep() {
    final reference = widget.reference;
    if (reference == null) return null;
    final replay = PegGame(widget.board);
    for (final (from, to) in reference) {
      if (_samePosition(replay)) {
        return replay.jumpsFrom(from.$1, from.$2).firstWhere((j) => j.$3 == to);
      }
      replay.jump(from, to);
    }
    return null;
  }

  bool _samePosition(PegGame other) => _game.holes.every(
    (h) => _game.hasPeg(h.$1, h.$2) == other.hasPeg(h.$1, h.$2),
  );

  void _hint() {
    final known = _referenceStep();
    final (kind, jump) = known != null ? (PegHint.move, known) : _game.hint();
    setState(() {
      _selected = null;
      switch (kind) {
        case PegHint.move:
          _usedHint = true;
          _notice = null;
          _game.jump(jump!.$1, jump.$3);
          HapticFeedback.mediumImpact();
          _afterJump();
        case PegHint.deadEnd:
          _notice = 'This position cannot be finished — undo some jumps.';
        case PegHint.unknown:
          _notice = 'No hint found in time from here. Undo and try again.';
        case PegHint.solved:
          break;
      }
    });
  }

  String get _status {
    final left = _game.pegCount;
    if (_game.isSolved) return 'One peg left, on the finish hole.';
    if (_game.isStuck) {
      return left == 1
          ? 'One peg left — but not on the finish hole.'
          : 'No jumps left. $left pegs remain.';
    }
    if (_notice != null) return _notice!;
    if (_selected != null) return 'Tap a highlighted hole to jump there.';
    return 'Tap a peg, then the hole it jumps to.';
  }

  @override
  Widget build(BuildContext context) {
    final targets = _selected == null
        ? const <(int, int)>{}
        : {for (final j in _game.jumpsFrom(_selected!.$1, _selected!.$2)) j.$3};
    final over = _game.isStuck;

    return GameScaffold(
      title: widget.title,
      rules: widget.rules,
      onRestart: _reset,
      confirmRestart: _game.moves > 0 && !over,
      actions: [
        IconButton(
          icon: const Icon(Icons.undo),
          tooltip: 'Undo',
          onPressed: _game.canUndo ? _undo : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: 'Pegs',
            value: _game.pegCount,
            highlighted: true,
          ),
          ScorePill.number(label: 'Jumps', value: _game.moves),
          ScorePill(
            label: 'Best',
            value: _best == 0 ? '—' : '$_best left',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: over
          ? WinBanner(
              outcome: _game.isSolved ? GameOutcome.won : GameOutcome.lost,
              message: _game.isSolved
                  ? 'Solved!'
                  : '${_game.pegCount} '
                        '${_game.pegCount == 1 ? "peg" : "pegs"} left',
              detail: _usedHint
                  ? 'Not recorded — you used a hint'
                  : _game.isSolved
                  ? 'The last peg stands on the finish hole.'
                  : 'Undo to try another way.',
              isNewRecord: !_usedHint && _best == _game.pegCount,
              onPlayAgain: _reset,
            )
          : null,
      body: GameBoard(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final cell = min(
              constraints.maxWidth / widget.board.cols,
              constraints.maxHeight / widget.board.rows,
            );
            return Center(
              child: SizedBox(
                width: cell * widget.board.cols,
                height: cell * widget.board.rows,
                child: Column(
                  children: [
                    for (var r = 0; r < widget.board.rows; r++)
                      Expanded(
                        child: Row(
                          children: [
                            for (var c = 0; c < widget.board.cols; c++)
                              Expanded(
                                child: widget.board.hasHole(r, c)
                                    ? _Hole(
                                        row: r,
                                        col: c,
                                        peg: _game.hasPeg(r, c),
                                        selected: _selected == (r, c),
                                        target: targets.contains((r, c)),
                                        finish: widget.board.finish == (r, c),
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
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _status,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: Insets.xs),
          OutlinedButton.icon(
            onPressed: over ? null : _hint,
            icon: const Icon(Icons.lightbulb_outline, size: 18),
            label: const Text('Hint'),
          ),
        ],
      ),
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
    final scheme = Theme.of(context).colorScheme;
    final surface = GameSurface.of(context);

    return Semantics(
      label:
          'Row ${row + 1} column ${col + 1}, '
          '${peg ? "peg" : "empty"}'
          '${finish ? ", finish hole" : ""}'
          '${selected ? ", selected" : ""}'
          '${target ? ", can land here" : ""}',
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
              // The hole.
              FractionallySizedBox(
                widthFactor: 0.62,
                heightFactor: 0.62,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: target
                        ? scheme.primary.withValues(alpha: 0.35)
                        : surface.cell,
                    border: Border.all(
                      color: finish
                          ? scheme.primary
                          : surface.gridLine.withValues(alpha: 0.7),
                      width: finish ? 2 : 1,
                    ),
                  ),
                ),
              ),
              // The peg.
              AnimatedScale(
                duration: Motion.quick,
                curve: Motion.standard,
                scale: peg ? 1 : 0,
                child: FractionallySizedBox(
                  widthFactor: selected ? 0.86 : 0.74,
                  heightFactor: selected ? 0.86 : 0.74,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        center: const Alignment(-0.35, -0.35),
                        colors: selected
                            ? [Colors.white, scheme.primary]
                            : [
                                const Color(0xFFFFE0B2),
                                const Color(0xFFB8682A),
                              ],
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black45,
                          blurRadius: 3,
                          offset: Offset(0, 1.5),
                        ),
                      ],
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
