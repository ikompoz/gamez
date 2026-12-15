import 'dart:async';
import 'dart:isolate';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Makes a puzzle. The default runs [makeVariant] off the main isolate;
/// tests pass one that runs at once.
typedef PuzzleMaker =
    Future<VariantPuzzle> Function(
      VariantKind kind,
      VariantDifficulty difficulty,
      int seed,
    );

/// Deals a puzzle on a background isolate, so a 9×9 — up to 2.3s measured
/// — does not freeze the screen.
Future<VariantPuzzle> dealInBackground(
  VariantKind kind,
  VariantDifficulty difficulty,
  int seed,
) => Isolate.run(() => makeVariant(kind, difficulty, seed));

/// The screen shared by Jigsaw, Arrow and Killer Sudoku.
///
/// Presentation only; the rules live in [VariantGame].
class VariantScreen extends StatefulWidget {
  final String title;
  final GameRules rules;
  final VariantKind kind;

  /// Best seconds per difficulty are stored under this prefix.
  final String bestKeyPrefix;

  final PuzzleMaker maker;
  final Random? random;
  final VariantDifficulty initialDifficulty;

  const VariantScreen({
    super.key,
    required this.title,
    required this.rules,
    required this.kind,
    required this.bestKeyPrefix,
    this.maker = dealInBackground,
    this.random,
    this.initialDifficulty = VariantDifficulty.easy,
  });

  @override
  State<VariantScreen> createState() => _VariantScreenState();
}

String _clock(int s) => '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}'; // l10n-ignore

class _VariantScreenState extends State<VariantScreen> {
  late final Random _random = widget.random ?? Random();
  late VariantDifficulty _difficulty = widget.initialDifficulty;
  VariantGame? _game;
  int _dealing = 0;

  final Map<VariantDifficulty, int> _bests = {};
  (int, int)? _selected;
  int _seconds = 0;
  bool _recorded = false;
  bool _usedHint = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _deal();
    _loadBests();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final game = _game;
      if (game == null || game.isSolved || game.moves == 0) return;
      setState(() => _seconds++);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _bestKey(VariantDifficulty d) => '${widget.bestKeyPrefix}${d.name}';

  Future<void> _loadBests() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      for (final d in VariantDifficulty.values) {
        final v = prefs.getInt(_bestKey(d));
        if (v != null) _bests[d] = v;
      }
    });
  }

  Future<void> _saveBest(VariantDifficulty d, int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey(d), value);
  }

  /// Deals a new puzzle; a later deal supersedes an earlier one still
  /// running.
  Future<void> _deal() async {
    final ticket = ++_dealing;
    setState(() {
      _game = null;
      _selected = null;
      _seconds = 0;
      _recorded = false;
      _usedHint = false;
    });
    final puzzle = await widget.maker(
      widget.kind,
      _difficulty,
      _random.nextInt(1 << 30),
    );
    if (!mounted || ticket != _dealing) return;
    setState(() => _game = VariantGame(puzzle, random: _random));
  }

  void _setDifficulty(VariantDifficulty d) {
    if (d == _difficulty) return;
    _difficulty = d;
    _deal();
  }

  void _restart() => setState(() {
    _game?.restart();
    _seconds = 0;
    _recorded = false;
    _usedHint = false;
  });

  void _after() {
    final game = _game!;
    GameFeel.tick();
    if (!game.isSolved || _recorded) return;
    _recorded = true;
    _selected = null;
    GameFeel.success();
    if (_usedHint) return;
    final best = _bests[_difficulty];
    if (best == null || _seconds < best) {
      _bests[_difficulty] = _seconds;
      _saveBest(_difficulty, _seconds);
    }
  }

  void _select(int r, int c) {
    final game = _game;
    // Givens cannot change, so they are not chosen.
    if (game == null || game.isSolved || game.isGiven(r, c)) return;
    setState(() => _selected = _selected == (r, c) ? null : (r, c));
  }

  void _enter(int value) {
    final game = _game;
    final at = _selected;
    if (game == null || at == null) return;
    setState(() {
      if (game.setValue(at.$1, at.$2, value)) _after();
    });
  }

  void _hint() {
    final game = _game;
    if (game == null) return;
    setState(() {
      if (game.hint() == null) return;
      _usedHint = true;
      _after();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final game = _game;
    final best = _bests[_difficulty];

    return GameScaffold(
      title: widget.title,
      rules: widget.rules,
      onRestart: _deal,
      confirmRestart: game != null && game.moves > 0 && !game.isSolved,
      actions: [
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: l.g83ClearDigits,
          onPressed: game != null && game.moves > 0 ? _restart : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.commonTime,
            value: _clock(_seconds),
            highlighted: true,
          ),
          ScorePill.number(label: l.g83Empty, value: game?.emptyCount ?? 0),
          ScorePill(
            label: l.commonBest,
            value: best == null ? '—' : _clock(best),
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: game != null && game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.commonSolvedInTime(_clock(_seconds)),
              detail: _usedHint
                  ? l.commonNotRecordedHint
                  : l.commonCellState(
                      levelName(l, _difficulty),
                      _difficulty.summary,
                    ),
              isNewRecord: !_usedHint && best == _seconds,
              onPlayAgain: _deal,
              playAgainLabel: l.commonNewPuzzle,
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Insets.md),
            child: SegmentedButton<VariantDifficulty>(
              segments: [
                for (final d in VariantDifficulty.values)
                  ButtonSegment(
                    value: d,
                    label: Text(
                      levelName(l, d),
                      textDirection: context.languageDirection,
                    ),
                  ),
              ],
              selected: {_difficulty},
              onSelectionChanged: (v) => _setDifficulty(v.first),
              showSelectedIcon: false,
            ),
          ),
          Expanded(
            child: game == null
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const CircularProgressIndicator(),
                        const SizedBox(height: Insets.sm),
                        Text(
                          l.g83Dealing,
                          textDirection: context.languageDirection,
                        ),
                      ],
                    ),
                  )
                : GameBoard(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final side = min(
                          constraints.maxWidth,
                          constraints.maxHeight,
                        );
                        return Center(
                          child: SizedBox.square(
                            dimension: side,
                            child: _Grid(
                              game: game,
                              selected: _selected,
                              onTap: _select,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
      footer: game == null
          ? null
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: Insets.xs,
                  runSpacing: Insets.xs,
                  children: [
                    for (var d = 1; d <= game.n; d++)
                      ComicKey(
                        label: '$d',
                        width: 40,
                        height: 40,
                        onTap: _selected == null || game.isSolved
                            ? null
                            : () => _enter(d),
                      ),
                    Semantics(
                      label: l.commonErase,
                      button: true,
                      excludeSemantics: true,
                      child: ComicKey(
                        icon: Icons.backspace_outlined,
                        width: 40,
                        height: 40,
                        onTap: _selected == null || game.isSolved
                            ? null
                            : () => _enter(0),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: Insets.xs),
                OutlinedButton.icon(
                  onPressed: game.isSolved ? null : _hint,
                  icon: const Icon(Icons.lightbulb_outline, size: 18),
                  label: Text(
                    l.commonHint,
                    textDirection: context.languageDirection,
                  ),
                ),
              ],
            ),
    );
  }
}

class _Grid extends StatelessWidget {
  final VariantGame game;
  final (int, int)? selected;
  final void Function(int r, int c) onTap;

  const _Grid({
    required this.game,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final n = game.n;
    final conflicts = game.conflicts;
    // What each square takes part in, for screen readers: the painted
    // cages and arrows say nothing on their own.
    final notes = <(int, int), String>{};
    for (final cage in game.rules.cages) {
      for (final s in cage.cells) {
        notes[s] = l.g83InCage(cage.cells.length, cage.sum);
      }
    }
    for (final a in game.rules.arrows) {
      notes[a.circle] = l.g83ArrowCircle(a.shaft.length);
      for (final s in a.shaft) {
        notes[s] = l.g83OnArrow;
      }
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        final cell = constraints.maxWidth / n;
        return Stack(
          children: [
            for (var r = 0; r < n; r++)
              for (var c = 0; c < n; c++)
                Positioned(
                  left: c * cell,
                  top: r * cell,
                  width: cell,
                  height: cell,
                  child: _Cell(
                    row: r,
                    col: c,
                    value: game.valueAt(r, c),
                    given: game.isGiven(r, c),
                    selected: selected == (r, c),
                    wrong: conflicts.contains((r, c)),
                    note: notes[(r, c)] ?? '',
                    onTap: () => onTap(r, c),
                  ),
                ),
            IgnorePointer(
              child: CustomPaint(
                size: Size.square(constraints.maxWidth),
                painter: _RulesPainter(
                  rules: game.rules,
                  ink: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Cell extends StatelessWidget {
  final int row;
  final int col;
  final int value;
  final bool given;
  final bool selected;
  final bool wrong;
  final String note;
  final VoidCallback onTap;

  const _Cell({
    required this.row,
    required this.col,
    required this.value,
    required this.given,
    required this.selected,
    required this.wrong,
    required this.note,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final surface = GameSurface.of(context);
    final l = context.l10n;
    return Semantics(
      label: joinStates(l, [
        l.commonCellAt(row + 1, col + 1),
        if (value == 0) l.commonEmpty else '$value',
        if (given) l.commonGiven,
        if (note.isNotEmpty) note,
        if (wrong) l.commonBreaksRule,
        if (selected) l.commonSelected,
      ]),
      button: !given,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: motion(context, Motion.instant),
          decoration: BoxDecoration(
            color: selected ? surface.highlight : surface.cell,
            border: Border.all(
              color: surface.gridLine.withValues(alpha: 0.4),
              width: 0.5,
            ),
          ),
          alignment: Alignment.center,
          child: value == 0
              ? null
              : Pop(
                  trigger: value,
                  child: FittedBox(
                    child: Padding(
                      padding: const EdgeInsets.all(5),
                      child: Text(
                        '$value',
                        // Given digits in ink, the player's in comic blue.
                        style: AppTypography.numeric(
                          size: 22,
                          weight: given ? FontWeight.w900 : FontWeight.w800,
                          color: wrong
                              ? GameColors.danger
                              : given
                              ? scheme.onSurface
                              : GameColors.info,
                        ),
                      ),
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}

/// Region borders, cages and arrows, drawn over the squares.
class _RulesPainter extends CustomPainter {
  final VariantRules rules;
  final Color ink;

  const _RulesPainter({required this.rules, required this.ink});

  @override
  void paint(Canvas canvas, Size size) {
    final n = rules.n;
    final cell = size.width / n;
    final thick = Paint()
      ..color = ink.withValues(alpha: 0.85)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    // Region borders: wherever two neighbours lie in different regions.
    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        final g = rules.regions[r][c];
        if (c + 1 < n && rules.regions[r][c + 1] != g) {
          canvas.drawLine(
            Offset((c + 1) * cell, r * cell),
            Offset((c + 1) * cell, (r + 1) * cell),
            thick,
          );
        }
        if (r + 1 < n && rules.regions[r + 1][c] != g) {
          canvas.drawLine(
            Offset(c * cell, (r + 1) * cell),
            Offset((c + 1) * cell, (r + 1) * cell),
            thick,
          );
        }
      }
    }
    canvas.drawRect(Offset.zero & size, thick..style = PaintingStyle.stroke);

    // Cages: a dashed outline just inside, and the sum in the corner.
    final dash = Paint()
      ..color = ink.withValues(alpha: 0.6)
      ..strokeWidth = 1.2;
    for (final cage in rules.cages) {
      final set = cage.cells.toSet();
      final inset = cell * 0.08;
      for (final (r, c) in cage.cells) {
        final x0 = c * cell + (set.contains((r, c - 1)) ? 0 : inset);
        final x1 = (c + 1) * cell - (set.contains((r, c + 1)) ? 0 : inset);
        final y0 = r * cell + (set.contains((r - 1, c)) ? 0 : inset);
        final y1 = (r + 1) * cell - (set.contains((r + 1, c)) ? 0 : inset);
        final sides = [
          ((r - 1, c), Offset(x0, y0), Offset(x1, y0)),
          ((r + 1, c), Offset(x0, y1), Offset(x1, y1)),
          ((r, c - 1), Offset(x0, y0), Offset(x0, y1)),
          ((r, c + 1), Offset(x1, y0), Offset(x1, y1)),
        ];
        for (final (neighbour, a, b) in sides) {
          if (!set.contains(neighbour)) _dashed(canvas, a, b, dash);
        }
      }
      final first = cage.cells.reduce(
        (a, b) => a.$1 < b.$1 || (a.$1 == b.$1 && a.$2 < b.$2) ? a : b,
      );
      final tp = TextPainter(
        text: TextSpan(
          text: '${cage.sum}',
          style: AppTypography.numeric(
            size: cell * 0.22,
            color: ink,
            weight: FontWeight.w900,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(
        canvas,
        Offset(first.$2 * cell + cell * 0.1, first.$1 * cell + cell * 0.06),
      );
    }

    // Arrows: a ring on the circle, a line along the shaft, a head.
    final arrowPaint = Paint()
      ..color = ink.withValues(alpha: 0.45)
      ..strokeWidth = cell * 0.08
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    for (final a in rules.arrows) {
      Offset centre((int, int) s) =>
          Offset((s.$2 + 0.5) * cell, (s.$1 + 0.5) * cell);
      canvas.drawCircle(centre(a.circle), cell * 0.38, arrowPaint);
      final points = [centre(a.circle), ...a.shaft.map(centre)];
      final dir = points[1] - points[0];
      points[0] = points[0] + dir / dir.distance * cell * 0.38;
      canvas.drawPath(Path()..addPolygon(points, false), arrowPaint);
      final tip = points.last;
      final back = (points[points.length - 2] - tip);
      final unit = back / back.distance;
      final side = Offset(-unit.dy, unit.dx);
      canvas.drawLine(tip, tip + (unit + side) * cell * 0.18, arrowPaint);
      canvas.drawLine(tip, tip + (unit - side) * cell * 0.18, arrowPaint);
    }
  }

  void _dashed(Canvas canvas, Offset a, Offset b, Paint paint) {
    final length = (b - a).distance;
    if (length == 0) return;
    final unit = (b - a) / length;
    for (var d = 0.0; d < length; d += 6) {
      canvas.drawLine(a + unit * d, a + unit * min(d + 3, length), paint);
    }
  }

  @override
  bool shouldRepaint(_RulesPainter old) => old.rules != rules || old.ink != ink;
}
