import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Galaxies (Tentai Show) — split the grid into symmetric regions.
///
/// Presentation only; the rules live in [GalaxiesGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests so a puzzle is generated predictably.
  final Random? random;

  /// Starting difficulty. Tests use this to skip the picker.
  final Difficulty? difficulty;

  const GameScreen({super.key, this.random, this.difficulty});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Divide the whole grid into regions, one around each dot, '
      'so every region looks the same after a half turn about its dot.',
  rules: [
    'Every cell belongs to exactly one region, and every region holds '
        'exactly one dot.',
    'A region must be unchanged by a 180° turn about its own dot.',
    'A region has to be joined up — cells touching only at a corner are '
        'not connected.',
    'Tap a cell to give it to the nearest galaxy that can take it. Tap '
        'again to cycle through the others, and long-press to clear it.',
  ],
  tips: [
    'Each tap claims the cell and its mirror at once, so you are always '
        'placing a symmetric pair.',
    'Start at the corners and edges. A cell near the rim can only belong '
        'to a dot near the same rim, so there is often just one choice.',
    'A dot in the middle of a cell can own that cell alone; a dot on an '
        'edge or corner always owns at least two or four.',
  ],
);

class _GameScreenState extends State<GameScreen> {
  late GalaxiesGame _game;

  /// The galaxy the player is currently filling in.
  ///
  /// Chosen explicitly rather than cycled per cell. Cycling cannot work
  /// here: a tap claims the cell *and its mirror*, so tapping the mirror
  /// later reassigns it and undoes the first cell. Measured in the logic
  /// with no widgets involved, cycling left 5 of 25 cells wrong and 10
  /// breaking rules, and could not reach a solution at all. Selecting a
  /// galaxy and painting into it solves every board at half a tap per
  /// cell, because each tap places a symmetric pair.
  int _selected = 0;

  /// Fewest moves used to solve at this size. -1 means none yet.
  int _best = -1;
  bool _recorded = false;
  bool _usedHint = false;

  /// Whether mistakes should be marked.
  bool _checkWork = true;

  @override
  void initState() {
    super.initState();
    _game = GalaxiesGame(
      difficulty: widget.difficulty ?? Difficulty.easy,
      random: widget.random,
    );
    _loadBest();
  }

  /// Best moves are kept per size — a 9×9 has more than three times the
  /// cells of a 5×5, so one number would only record the smallest.
  String get _bestKey => 'game_61_bestscore_${_game.difficulty.name}';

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
      _selected = 0;
      _recorded = false;
      _usedHint = false;
    });
  }

  void _setDifficulty(Difficulty value) {
    if (value == _game.difficulty) return;
    setState(() {
      _game.setDifficulty(value);
      _selected = 0;
      _recorded = false;
      _usedHint = false;
      _best = -1;
    });
    _loadBest();
  }

  void _reset() {
    setState(() {
      _game.reset();
      _selected = 0;
      _recorded = false;
      _usedHint = false;
    });
  }

  /// Picks the galaxy that later taps will fill in.
  void _selectGalaxy(int galaxy) {
    setState(() {
      _selected = galaxy;
      HapticFeedback.selectionClick();
    });
  }

  /// Gives a cell to the selected galaxy.
  ///
  /// Each tap claims the cell and its mirror, so a solve costs about half
  /// a tap per cell. The screen this replaces cycled one cell through
  /// every galaxy on the board instead: a full solve took a median of
  /// 142 taps and as many as 240 on a 36-cell grid.
  void _tapCell(int row, int col) {
    if (_game.isDotCell(row, col)) {
      HapticFeedback.lightImpact();
      return;
    }

    setState(() {
      if (!_game.claim(row, col, _selected)) {
        // The selected galaxy cannot reach this cell: its mirror would
        // fall off the grid.
        HapticFeedback.lightImpact();
      } else {
        HapticFeedback.selectionClick();
      }

      // Checked whether or not that claim changed anything, because a
      // claim also takes the cell's mirror: a tap on a cell that a
      // mirror already filled is still the move that completes the
      // board. Under the earlier cycling interaction this was a live
      // bug — the grid finished correct with no banner. With an
      // explicit galaxy selection the last tap always changes
      // something, so reverting this no longer fails a test; it stays
      // because the invariant it protects is the same.
      _recordIfSolved();
    });
  }

  void _clearCell(int row, int col) {
    if (_game.isDotCell(row, col)) return;
    setState(() {
      if (!_game.unclaim(row, col)) return;
      _selected = 0;
      HapticFeedback.selectionClick();
    });
  }

  void _hint() {
    setState(() {
      if (_game.revealCell() == null) return;
      _usedHint = true;
      _selected = 0;
      HapticFeedback.mediumImpact();
      _recordIfSolved();
    });
  }

  void _recordIfSolved() {
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    HapticFeedback.mediumImpact();

    if (_usedHint) return;
    if (_best < 0 || _game.moves < _best) {
      _best = _game.moves;
      _saveBest(_best);
    }
  }

  String get _status {
    if (_game.isSolved) return 'Every galaxy is whole and symmetric.';

    if (_checkWork) {
      final broken = _game.disconnectedGalaxies.length;
      if (broken > 0) {
        return '$broken ${broken == 1 ? "galaxy is" : "galaxies are"} not '
            'joined up.';
      }
      final lopsided = _game.asymmetricCells.length;
      if (lopsided > 0) {
        return '$lopsided ${lopsided == 1 ? "cell has" : "cells have"} no '
            'mirror in their galaxy.';
      }
    }

    final left = _game.unclaimedCount;
    if (left == 0) return 'Every cell is claimed — check the shapes.';
    return '$left ${left == 1 ? "cell" : "cells"} left to claim. '
        'Filling galaxy ${_selected + 1}.';
  }

  @override
  Widget build(BuildContext context) {
    final showMistakes = _checkWork && !_game.isSolved;
    final mistakes = showMistakes ? _game.mistakes : const <(int, int)>{};

    return GameScaffold(
      title: 'Galaxies',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      actions: [
        IconButton(
          icon: Icon(_checkWork ? Icons.visibility : Icons.visibility_off),
          tooltip: _checkWork ? 'Hide mistakes' : 'Show mistakes',
          onPressed: () => setState(() => _checkWork = !_checkWork),
        ),
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: 'Clear my claims',
          onPressed: _game.moves > 0 ? _reset : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Left',
            value: '${_game.unclaimedCount}',
            highlighted: true,
          ),
          ScorePill.number(label: 'Moves', value: _game.moves),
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
              message: 'Solved in ${_game.moves} moves',
              detail: _usedHint
                  ? 'Not recorded — you used a hint'
                  : '${_game.difficulty.summary} · '
                      '${_game.galaxyCount} galaxies',
              isNewRecord: !_usedHint && _best == _game.moves,
              onPlayAgain: _newGame,
              playAgainLabel: 'New Puzzle',
            )
          : null,
      body: Column(
        children: [
          _DifficultyPicker(
            selected: _game.difficulty,
            onChanged: _setDifficulty,
          ),
          Expanded(
            child: _Board(
              game: _game,
              selected: _selected,
              mistakes: mistakes,
              onCellTap: _tapCell,
              onCellClear: _clearCell,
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
          _GalaxyPicker(
            count: _game.galaxyCount,
            selected: _selected,
            enabled: !_game.isSolved,
            onSelect: _selectGalaxy,
          ),
          const SizedBox(height: Insets.xs),
          OutlinedButton.icon(
            onPressed: _game.isSolved ? null : _hint,
            icon: const Icon(Icons.lightbulb_outline, size: 18),
            label: const Text('Reveal a cell'),
          ),
        ],
      ),
    );
  }
}

class _DifficultyPicker extends StatelessWidget {
  final Difficulty selected;
  final ValueChanged<Difficulty> onChanged;

  const _DifficultyPicker({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Insets.md),
      child: SegmentedButton<Difficulty>(
        segments: [
          for (final difficulty in Difficulty.values)
            ButtonSegment(value: difficulty, label: Text(difficulty.summary)),
        ],
        selected: {selected},
        onSelectionChanged: (values) => onChanged(values.first),
        showSelectedIcon: false,
      ),
    );
  }
}

/// The galaxy the player is filling in.
///
/// Explicit selection rather than per-cell cycling. A tap claims a cell
/// and its mirror, so cycling a cell through candidates undoes earlier
/// work: measured in the logic alone it left 5 of 25 cells wrong and
/// could not reach a solution. Choosing the galaxy first makes every
/// tap additive.
class _GalaxyPicker extends StatelessWidget {
  final int count;
  final int selected;
  final bool enabled;
  final ValueChanged<int> onSelect;

  const _GalaxyPicker({
    required this.count,
    required this.selected,
    required this.enabled,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: Insets.md),
        itemCount: count,
        separatorBuilder: (_, _) => const SizedBox(width: Insets.xs),
        itemBuilder: (context, index) {
          final isSelected = index == selected;
          final tint = _Cell.tintFor(index);

          return Semantics(
            label: 'Galaxy ${index + 1}${isSelected ? ", selected" : ""}',
            button: true,
            selected: isSelected,
            excludeSemantics: true,
            child: SizedBox(
              width: 48,
              child: OutlinedButton(
                onPressed: enabled ? () => onSelect(index) : null,
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.zero,
                  backgroundColor: tint,
                  side: BorderSide(
                    color: isSelected
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context)
                            .colorScheme
                            .outline
                            .withValues(alpha: 0.4),
                    width: isSelected ? 2.5 : 1,
                  ),
                  shape: RoundedRectangleBorder(borderRadius: Corners.smAll),
                ),
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    fontWeight:
                        isSelected ? FontWeight.w800 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Board extends StatelessWidget {
  final GalaxiesGame game;
  final int selected;
  final Set<(int, int)> mistakes;
  final void Function(int row, int col) onCellTap;
  final void Function(int row, int col) onCellClear;

  const _Board({
    required this.game,
    required this.selected,
    required this.mistakes,
    required this.onCellTap,
    required this.onCellClear,
  });

  @override
  Widget build(BuildContext context) {
    return GameBoard(
      innerPadding: const EdgeInsets.all(Insets.xs),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final side = min(constraints.maxWidth, constraints.maxHeight);

          return Center(
            child: SizedBox(
              width: side,
              height: side,
              child: Stack(
                children: [
                  Column(
                    children: [
                      for (var r = 0; r < game.size; r++)
                        Expanded(
                          child: Row(
                            children: [
                              for (var c = 0; c < game.size; c++)
                                Expanded(
                                  child: _Cell(
                                    game: game,
                                    row: r,
                                    col: c,
                                    selected: selected,
                                    wrong: mistakes.contains((r, c)),
                                    onTap: () => onCellTap(r, c),
                                    onClear: () => onCellClear(r, c),
                                  ),
                                ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  // Dots sit on top, because a dot may fall on the line
                  // between cells rather than inside one.
                  Positioned.fill(
                    child: IgnorePointer(
                      child: CustomPaint(
                        painter: _DotPainter(
                          size: game.size,
                          dots: game.dots,
                          colour: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Draws the galaxy centres.
///
/// Separate from the cells because a centre can sit on an edge or a
/// corner, so it belongs to no single cell's box.
class _DotPainter extends CustomPainter {
  final int size;
  final List<Dot> dots;
  final Color colour;

  const _DotPainter({
    required this.size,
    required this.dots,
    required this.colour,
  });

  @override
  void paint(Canvas canvas, Size canvasSize) {
    final cell = canvasSize.width / size;
    final radius = cell * 0.16;

    final fill = Paint()..color = colour;
    final ring = Paint()
      ..color = colour
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    for (final dot in dots) {
      // halfRow counts half-cells, so the centre in pixels is
      // halfRow/2 * cell.
      final centre = Offset(
        dot.halfCol / 2 * cell,
        dot.halfRow / 2 * cell,
      );
      canvas.drawCircle(centre, radius, fill);
      canvas.drawCircle(centre, radius + 2.5, ring);
    }
  }

  @override
  bool shouldRepaint(_DotPainter old) =>
      old.size != size || old.colour != colour || !_sameDots(old.dots, dots);

  static bool _sameDots(List<Dot> a, List<Dot> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

/// A single cell.
///
/// Claimed cells take their galaxy's tint, and the border is drawn heavy
/// where two galaxies meet — the region outlines are what the player is
/// really working with.
class _Cell extends StatelessWidget {
  final GalaxiesGame game;
  final int row;
  final int col;

  /// The galaxy the player is filling in, so a cell it cannot reach can
  /// be shown as unavailable rather than silently refusing a tap.
  final int selected;

  final bool wrong;
  final VoidCallback onTap;
  final VoidCallback onClear;

  const _Cell({
    required this.game,
    required this.row,
    required this.col,
    required this.selected,
    required this.wrong,
    required this.onTap,
    required this.onClear,
  });

  /// Tints for galaxy fills, cycled by galaxy id.
  static const List<Color> _tints = [
    Color(0x333F51B5),
    Color(0x3300897B),
    Color(0x33F4511E),
    Color(0x338E24AA),
    Color(0x3339842A),
    Color(0x33F9A825),
    Color(0x330277BD),
    Color(0x33C2185B),
    Color(0x335D4037),
    Color(0x33546E7A),
  ];

  /// The tint for a galaxy id, shared with the picker so the colours
  /// match what the board shows.
  static Color tintFor(int galaxy) => _tints[galaxy % _tints.length];

  bool _sameGalaxy(int r, int c) {
    if (r < 0 || r >= game.size || c < 0 || c >= game.size) return false;
    final mine = game.claimAt(row, col);
    if (mine == kUnclaimed) return false;
    return game.claimAt(r, c) == mine;
  }

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final scheme = Theme.of(context).colorScheme;

    final galaxy = game.claimAt(row, col);
    final isDot = game.isDotCell(row, col);

    final Color background;
    if (wrong) {
      background = GameColors.danger.withValues(alpha: 0.30);
    } else if (galaxy == kUnclaimed) {
      background = surface.cell;
    } else {
      background = _tints[galaxy % _tints.length];
    }

    BorderSide edge(bool continues) => continues
        ? BorderSide(
            color: surface.gridLine.withValues(alpha: 0.30),
            width: 0.5,
          )
        : BorderSide(
            color: galaxy == kUnclaimed
                ? surface.gridLine.withValues(alpha: 0.5)
                : scheme.onSurface.withValues(alpha: 0.70),
            width: galaxy == kUnclaimed ? 0.5 : 2,
          );

    final candidates = game.candidatesFor(row, col);
    final reachable = candidates.contains(selected);

    // A cell the selected galaxy cannot reach is washed out, so a tap
    // that will be refused looks refused before it is made.
    final outOfReach = !isDot && !reachable;

    return Semantics(
      label: 'Row ${row + 1} column ${col + 1}, '
          '${galaxy == kUnclaimed ? "unclaimed" : "galaxy ${galaxy + 1}"}'
          '${isDot ? ", dot" : ""}'
          '${wrong ? ", breaks a rule" : ""}'
          '${!isDot && !reachable ? ", out of reach for galaxy ${selected + 1}" : ""}'
          ', ${candidates.length} '
          '${candidates.length == 1 ? "option" : "options"}',
      button: !isDot,
      excludeSemantics: true,
      onTap: onTap,
      onLongPress: onClear,
      child: GestureDetector(
        onTap: onTap,
        onLongPress: onClear,
        child: AnimatedContainer(
          duration: Motion.instant,
          curve: Motion.standard,
          foregroundDecoration: outOfReach
              ? BoxDecoration(
                  color: scheme.surface.withValues(alpha: 0.45),
                )
              : null,
          decoration: BoxDecoration(
            color: background,
            border: Border(
              top: edge(_sameGalaxy(row - 1, col)),
              bottom: edge(_sameGalaxy(row + 1, col)),
              left: edge(_sameGalaxy(row, col - 1)),
              right: edge(_sameGalaxy(row, col + 1)),
            ),
          ),
        ),
      ),
    );
  }
}
