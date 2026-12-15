import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Binairo — the daily binary-grid puzzle, plus free practice.
///
/// Presentation only. The rules live in `BinaryPuzzleGame` (shared with
/// game 50, which is the same puzzle) and the daily scheduling lives in
/// [BinairoGame].
class GameScreen extends StatefulWidget {
  /// Injected by tests so practice puzzles are generated predictably.
  final Random? random;

  /// Today's date, injected by tests so the daily puzzle is fixed.
  final DateTime? today;

  const GameScreen({super.key, this.random, this.today});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g50Objective,
  rules: [l.g50Rule1, l.g54Rule2, l.g50Rule3, l.g50Rule4, l.g54Rule5],
  tips: [l.g54Tip1, l.g54Tip2, l.g54Tip3],
);

class _GameScreenState extends State<GameScreen> {
  late BinairoGame _session;

  /// Fewest moves used to solve this puzzle kind. -1 means none yet.
  int _best = -1;
  bool _recorded = false;
  bool _usedHint = false;

  /// True once today's daily has been finished, loaded from storage.
  bool _dailyDone = false;

  /// Whether mistakes should be marked.
  bool _showConflicts = true;

  BinaryPuzzleGame get _puzzle => _session.puzzle;

  @override
  void initState() {
    super.initState();
    _session = BinairoGame(today: widget.today, random: widget.random);
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    final doneDay = prefs.getInt(_session.dailyCompletionKey);
    setState(() {
      _best = prefs.getInt(_session.bestScoreKey) ?? -1;
      _dailyDone =
          _session.mode == PuzzleMode.daily && doneDay == _session.dayNumber;
    });
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_session.bestScoreKey, value);
  }

  Future<void> _markDailyDone() async {
    final day = _session.dayNumber;
    if (day == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_session.dailyCompletionKey, day);
  }

  void _setMode(PuzzleMode mode) {
    if (mode == _session.mode) return;
    setState(() {
      _session.setMode(mode, today: widget.today ?? DateTime.now());
      _recorded = false;
      _usedHint = false;
      _best = -1;
    });
    _loadProgress();
  }

  void _setPracticeSize(Difficulty size) {
    if (size == _session.practiceSize && _session.mode == PuzzleMode.practice) {
      return;
    }
    setState(() {
      _session.newPractice(size: size);
      _recorded = false;
      _usedHint = false;
      _best = -1;
    });
    _loadProgress();
  }

  /// Restart means a new practice puzzle, or the daily back to its clues.
  ///
  /// A daily must not be reshuffled — everyone is meant to be playing the
  /// same board — so restarting it clears the player's entries instead.
  void _restart() {
    setState(() {
      if (_session.mode == PuzzleMode.daily) {
        _puzzle.reset();
      } else {
        _session.newPractice();
      }
      _recorded = false;
      _usedHint = false;
    });
  }

  void _reset() {
    setState(() {
      _puzzle.reset();
      _recorded = false;
      _usedHint = false;
    });
  }

  void _onCellTap(int row, int col) {
    setState(() {
      if (!_puzzle.cycleCell(row, col)) {
        GameFeel.tap();
        return;
      }
      GameFeel.tick();
      _recordIfSolved();
    });
  }

  void _hint() {
    setState(() {
      if (_puzzle.revealCell() == null) return;
      _usedHint = true;
      GameFeel.success();
      _recordIfSolved();
    });
  }

  void _recordIfSolved() {
    if (!_puzzle.isSolved || _recorded) return;
    _recorded = true;
    GameFeel.success();

    if (_session.mode == PuzzleMode.daily) {
      _dailyDone = true;
      _markDailyDone();
    }

    if (_usedHint) return;
    if (_best < 0 || _puzzle.moves < _best) {
      _best = _puzzle.moves;
      _saveBest(_best);
    }
  }

  String _status(AppLocalizations l) {
    if (_puzzle.isSolved) {
      return _session.mode == PuzzleMode.daily ? l.g54DailyDone : l.g50AllRules;
    }

    final wrong = _showConflicts ? _puzzle.conflicts().length : 0;
    if (wrong > 0) {
      return l.g50Breaking(wrong);
    }

    final left = _puzzle.emptyCount;
    if (left == 0) return l.g50FullWrong;
    return l.commonCellsLeftToFill(left);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final conflicts = _puzzle.isSolved || !_showConflicts
        ? const <(int, int)>{}
        : _puzzle.conflicts();
    final isDaily = _session.mode == PuzzleMode.daily;

    return GameScaffold(
      title: l.game54Name,
      rules: _rules(l),
      onRestart: _restart,
      confirmRestart: _puzzle.moves > 0 && !_puzzle.isSolved,
      actions: [
        IconButton(
          icon: Icon(_showConflicts ? Icons.visibility : Icons.visibility_off),
          tooltip: _showConflicts ? l.commonHideMistakes : l.commonShowMistakes,
          onPressed: () => setState(() => _showConflicts = !_showConflicts),
        ),
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: l.commonClearEntries,
          onPressed: _puzzle.moves > 0 ? _reset : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: isDaily ? l.g54Today : l.commonLeft,
            value: isDaily ? '#${_session.dayNumber}' : '${_puzzle.emptyCount}',
            highlighted: true,
          ),
          ScorePill.number(label: l.commonMoves, value: _puzzle.moves),
          ScorePill(
            label: l.commonBest,
            value: _best < 0 ? '—' : '$_best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _puzzle.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.commonSolvedInMoves(_puzzle.moves),
              detail: _usedHint
                  ? l.commonNotRecordedHint
                  : binairoTitle(l, _session),
              isNewRecord: !_usedHint && _best == _puzzle.moves,
              onPlayAgain: isDaily ? null : _restart,
              playAgainLabel: l.commonNewPuzzle,
            )
          : null,
      body: Column(
        children: [
          _ModePicker(
            session: _session,
            dailyDone: _dailyDone,
            onModeChanged: _setMode,
            onSizeChanged: _setPracticeSize,
          ),
          Expanded(
            child: _Grid(
              puzzle: _puzzle,
              conflicts: conflicts,
              onCellTap: _onCellTap,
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
          const SizedBox(height: Insets.sm),
          OutlinedButton.icon(
            onPressed: _puzzle.isSolved ? null : _hint,
            icon: const Icon(Icons.lightbulb_outline, size: 18),
            label: Text(
              l.commonRevealCell,
              textDirection: context.languageDirection,
            ),
          ),
        ],
      ),
    );
  }
}

/// The daily / practice switch, plus the practice size picker.
class _ModePicker extends StatelessWidget {
  final BinairoGame session;
  final bool dailyDone;
  final ValueChanged<PuzzleMode> onModeChanged;
  final ValueChanged<Difficulty> onSizeChanged;

  const _ModePicker({
    required this.session,
    required this.dailyDone,
    required this.onModeChanged,
    required this.onSizeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isDaily = session.mode == PuzzleMode.daily;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Insets.md),
      child: Column(
        children: [
          SegmentedButton<PuzzleMode>(
            segments: [
              for (final mode in PuzzleMode.values)
                ButtonSegment(
                  value: mode,
                  label: Text(
                    mode == PuzzleMode.daily
                        ? context.l10n.g54Daily
                        : context.l10n.g54Practice,
                    textDirection: context.languageDirection,
                  ),
                  icon: mode == PuzzleMode.daily && dailyDone
                      ? const Icon(Icons.check, size: 16)
                      : null,
                ),
            ],
            selected: {session.mode},
            onSelectionChanged: (values) => onModeChanged(values.first),
            showSelectedIcon: false,
          ),
          if (!isDaily) ...[
            const SizedBox(height: Insets.xs),
            SegmentedButton<Difficulty>(
              segments: [
                for (final size in Difficulty.values)
                  ButtonSegment(
                    value: size,
                    label: Text(
                      '${size.size}×${size.size}',
                      textDirection: context.languageDirection,
                    ),
                  ),
              ],
              selected: {session.practiceSize},
              onSelectionChanged: (values) => onSizeChanged(values.first),
              showSelectedIcon: false,
            ),
          ],
        ],
      ),
    );
  }
}

class _Grid extends StatelessWidget {
  final BinaryPuzzleGame puzzle;
  final Set<(int, int)> conflicts;
  final void Function(int row, int col) onCellTap;

  const _Grid({
    required this.puzzle,
    required this.conflicts,
    required this.onCellTap,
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
              child: Column(
                children: [
                  for (var r = 0; r < puzzle.size; r++)
                    Expanded(
                      child: Row(
                        children: [
                          for (var c = 0; c < puzzle.size; c++)
                            Expanded(
                              child: _Cell(
                                puzzle: puzzle,
                                row: r,
                                col: c,
                                conflicted: conflicts.contains((r, c)),
                                onTap: () => onCellTap(r, c),
                              ),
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
    );
  }
}

class _Cell extends StatelessWidget {
  final BinaryPuzzleGame puzzle;
  final int row;
  final int col;
  final bool conflicted;
  final VoidCallback onTap;

  const _Cell({
    required this.puzzle,
    required this.row,
    required this.col,
    required this.conflicted,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final ink = ComicInk.of(context);
    final scheme = Theme.of(context).colorScheme;

    final value = puzzle.valueAt(row, col);
    final fixed = puzzle.isFixed(row, col);

    final Color background;
    if (conflicted) {
      background = Color.alphaBlend(
        GameColors.danger.withValues(alpha: 0.28),
        surface.cell,
      );
    } else if (fixed) {
      background = Color.alphaBlend(
        ink.line.withValues(alpha: 0.12),
        surface.cell,
      );
    } else {
      background = surface.cell;
    }

    final l = context.l10n;
    var label = l.commonCellState(
      l.commonCellAt(row + 1, col + 1),
      value == kEmpty ? l.commonEmpty : '$value',
    );
    if (fixed) label = l.commonCellState(label, l.commonGiven);
    if (conflicted) label = l.commonCellState(label, l.commonBreaksRule);

    return Semantics(
      label: label,
      button: !fixed,
      excludeSemantics: true,
      onTap: fixed ? null : onTap,
      child: Padding(
        padding: const EdgeInsets.all(1),
        child: GestureDetector(
          onTap: fixed ? null : onTap,
          child: AnimatedContainer(
            duration: motion(context, Motion.instant),
            curve: Motion.standard,
            decoration: BoxDecoration(
              color: background,
              borderRadius: Corners.smAll,
              border: Border.all(
                color: conflicted ? GameColors.danger : ink.line,
                width: conflicted ? 2.5 : 1.5,
              ),
            ),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Padding(
                  padding: const EdgeInsets.all(3),
                  child: Text(
                    value == kEmpty ? '' : '$value',
                    // Given digits in ink, the player's in comic blue.
                    style: AppTypography.numeric(
                      weight: fixed ? FontWeight.w900 : FontWeight.w800,
                      size: 22,
                      color: conflicted
                          ? GameColors.danger
                          : fixed
                          ? scheme.onSurface
                          : GameColors.info,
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
}

/// A short name for the loaded puzzle, e.g. "Daily #912" or "6×6".
String binairoTitle(AppLocalizations l, BinairoGame session) =>
    switch (session.mode) {
      PuzzleMode.daily => l.g54DailyNumber(session.dayNumber ?? 0),
      PuzzleMode.practice =>
        '${session.practiceSize.size}×${session.practiceSize.size}',
    };
