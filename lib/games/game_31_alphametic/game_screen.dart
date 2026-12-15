import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Alphametics — work out which digit each letter stands for.
///
/// Presentation only; the rules live in [AlphameticGame].
class GameScreen extends StatefulWidget {
  /// Which puzzle to open on. Injected by tests; defaults to the first.
  final int puzzleIndex;

  const GameScreen({super.key, this.puzzleIndex = 0});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g31Objective,
  rules: [l.g31Rule1, l.g31Rule2, l.g31Rule3, l.g31Rule4],
  tips: [l.g31Tip1, l.g31Tip2],
);

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_31_bestscore';

  late AlphameticGame _game;
  late int _index;

  /// Puzzles completed, persisted across sessions.
  int _solvedCount = 0;

  /// Counted once per puzzle, so replaying does not inflate the total.
  bool _counted = false;

  String? _selected;

  @override
  void initState() {
    super.initState();
    _index = widget.puzzleIndex;
    _game = AlphameticGame.atIndex(_index);
    _selected = _game.letters.first;
    _loadBest();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _solvedCount = prefs.getInt(_bestScoreKey) ?? 0);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _restart() {
    setState(() {
      _game.clear();
      _counted = false;
    });
  }

  void _openPuzzle(int index) {
    setState(() {
      _index = index;
      _game = AlphameticGame.atIndex(index);
      _selected = _game.letters.first;
      _counted = false;
    });
  }

  void _nextPuzzle() => _openPuzzle((_index + 1) % kAlphametics.length);

  void _onLetterTap(String letter) {
    GameFeel.tick();
    setState(() => _selected = letter);
  }

  void _onDigit(int digit) {
    final letter = _selected;
    if (letter == null) return;
    if (!_game.assign(letter, digit)) return;

    GameFeel.tick();
    setState(_recordIfSolved);
  }

  void _onErase() {
    final letter = _selected;
    if (letter == null) return;
    if (!_game.assign(letter, null)) return;

    GameFeel.tick();
    setState(() {});
  }

  void _onHint() {
    if (!_game.applyHint()) return;

    GameFeel.tap();
    setState(_recordIfSolved);
  }

  void _recordIfSolved() {
    if (!_game.isSolved || _counted) return;

    _counted = true;
    GameFeel.success();
    _solvedCount++;
    _saveBest(_solvedCount);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);

    return GameScaffold(
      title: l.game31Name,
      rules: _rules(l),
      onRestart: _restart,
      confirmRestart: _game.assignedCount > 0 && !_game.isSolved,
      actions: [
        PopupMenuButton<int>(
          icon: const Icon(Icons.list),
          tooltip: l.g31ChoosePuzzle,
          initialValue: _index,
          onSelected: _openPuzzle,
          itemBuilder: (_) => [
            for (var i = 0; i < kAlphametics.length; i++)
              PopupMenuItem(
                value: i,
                child: Text(
                  '${i + 1}. ${kAlphametics[i].display}',
                  textDirection: context.languageDirection,
                ),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: l.g31RevealLetter,
          onPressed: _game.isSolved ? null : _onHint,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.g31Letters,
            value: '${_game.assignedCount}/${_game.letterCount}',
            highlighted: true,
          ),
          ScorePill(
            label: l.commonPuzzle,
            value: '${_index + 1}/${kAlphametics.length}',
          ),
          ScorePill(
            label: l.commonSolved,
            value: '$_solvedCount',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.g31Solved(_game.puzzle.display),
              onPlayAgain: _nextPuzzle,
              playAgainLabel: l.commonNextPuzzle,
            )
          : null,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _Sum(game: _game, theme: theme),
            const SizedBox(height: Insets.lg),
            _LetterRow(game: _game, selected: _selected, onTap: _onLetterTap),
          ],
        ),
      ),
      footer: _DigitPad(
        game: _game,
        onDigit: _game.isSolved ? null : _onDigit,
        onErase: _game.isSolved ? null : _onErase,
      ),
    );
  }
}

/// The sum, written out with each letter's digit beneath it.
class _Sum extends StatelessWidget {
  final AlphameticGame game;
  final ThemeData theme;

  const _Sum({required this.game, required this.theme});

  @override
  Widget build(BuildContext context) {
    final words = [...game.puzzle.addends, game.puzzle.sum];
    final l = context.l10n;

    return Semantics(
      label: l.g31PuzzleLabel(game.puzzle.display),
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var i = 0; i < words.length; i++) ...[
            if (i == words.length - 1)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: Insets.xs),
                child: Container(
                  height: 2,
                  width: 180,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            _WordRow(
              word: words[i],
              game: game,
              // The last row is the total; a leading + marks the addends
              // after the first, as written arithmetic does.
              prefix: i == 0 || i == words.length - 1 ? '' : '+',
              theme: theme,
            ),
          ],
          const SizedBox(height: Insets.sm),
          _Total(game: game, theme: theme),
        ],
      ),
    );
  }
}

/// One word of the sum: its letters, with any assigned digits beneath.
class _WordRow extends StatelessWidget {
  final String word;
  final AlphameticGame game;
  final String prefix;
  final ThemeData theme;

  const _WordRow({
    required this.word,
    required this.game,
    required this.prefix,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 24,
          child: Text(
            prefix,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleLarge,
            textDirection: context.languageDirection,
          ),
        ),
        for (final letter in word.split(''))
          _Column(letter: letter, game: game, theme: theme),
      ],
    );
  }
}

/// A letter with its digit under it.
class _Column extends StatelessWidget {
  final String letter;
  final AlphameticGame game;
  final ThemeData theme;

  const _Column({
    required this.letter,
    required this.game,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final digit = game.digitFor(letter);
    final badLeading = game.isLeadingZero(letter);

    return SizedBox(
      width: 30,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            letter,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
            textDirection: context.languageDirection,
          ),
          Text(
            digit?.toString() ?? '·',
            style: theme.textTheme.titleMedium?.copyWith(
              // A word starting with zero can never be right, so it is
              // flagged as soon as it happens.
              color: badLeading
                  ? GameColors.danger
                  : digit == null
                  ? theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.4)
                  : theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
            textDirection: context.languageDirection,
          ),
        ],
      ),
    );
  }
}

/// The running total, once every letter of the addends is assigned.
class _Total extends StatelessWidget {
  final AlphameticGame game;
  final ThemeData theme;

  const _Total({required this.game, required this.theme});

  @override
  Widget build(BuildContext context) {
    final total = game.addendTotal;
    final target = game.valueOf(game.puzzle.sum);
    final l = context.l10n;

    if (total == null || target == null) {
      return Text(
        l.g31AssignAll,
        style: theme.textTheme.bodySmall,
        textDirection: context.languageDirection,
      );
    }

    final matches = total == target;

    return Text(
      matches ? l.g31Correct(total) : l.g31Wrong(total, target),
      style: theme.textTheme.bodyMedium?.copyWith(
        color: matches ? GameColors.success : GameColors.danger,
        fontWeight: FontWeight.w600,
      ),
      textDirection: context.languageDirection,
    );
  }
}

/// The letters of the puzzle, as tappable chips.
class _LetterRow extends StatelessWidget {
  final AlphameticGame game;
  final String? selected;
  final ValueChanged<String> onTap;

  const _LetterRow({
    required this.game,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = context.l10n;

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: Insets.xs,
      runSpacing: Insets.xs,
      children: [
        for (final letter in game.letters)
          Semantics(
            label: l.commonCellState(
              l.g31Letter(letter),
              game.digitFor(letter)?.toString() ?? l.g31Unassigned,
            ),
            button: true,
            selected: selected == letter,
            excludeSemantics: true,
            child: GestureDetector(
              onTap: () => onTap(letter),
              child: AnimatedContainer(
                duration: motion(context, Motion.instant),
                width: 44,
                height: 44,
                // Inked letter tiles; the one being set is lit and pressed.
                decoration: ComicInk.of(context).tile(
                  fill: selected == letter
                      ? context.look.colors.accent
                      : theme.colorScheme.surface,
                  radius: Corners.sm,
                  width: selected == letter ? 3 : 2,
                  depth: selected == letter ? 0 : 2.5,
                ),
                child: Center(
                  child: Text(
                    letter,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                      // Ink on the lit tile, in light and dark.
                      color: selected == letter ? GameColors.ink : null,
                    ),
                    textDirection: context.languageDirection,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// The 0–9 pad plus erase.
class _DigitPad extends StatelessWidget {
  final AlphameticGame game;
  final ValueChanged<int>? onDigit;
  final VoidCallback? onErase;

  const _DigitPad({
    required this.game,
    required this.onDigit,
    required this.onErase,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Eleven cells across, sized from the available width so the pad
        // never overflows on a narrow phone.
        const count = 11;
        const spacing = 3.0;
        final width = ((constraints.maxWidth - spacing * count) / count).clamp(
          18.0,
          34.0,
        );

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var digit = 0; digit <= 9; digit++)
              _PadKey(
                label: '$digit',
                width: width,
                // A digit already in use is still tappable — it moves to the
                // selected letter — but it reads as taken.
                taken: game.letterUsing(digit) != null,
                onTap: onDigit == null ? null : () => onDigit!(digit),
              ),
            _PadKey(
              label: '⌫',
              width: width,
              taken: false,
              onTap: onErase,
              semanticLabel: context.l10n.commonErase,
            ),
          ],
        );
      },
    );
  }
}

/// One pad key.
class _PadKey extends StatelessWidget {
  final String label;
  final double width;
  final bool taken;
  final VoidCallback? onTap;
  final String? semanticLabel;

  const _PadKey({
    required this.label,
    required this.width,
    required this.taken,
    required this.onTap,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      label:
          semanticLabel ??
          (taken
              ? context.l10n.commonCellState(
                  context.l10n.commonDigit(label),
                  context.l10n.g31InUse,
                )
              : context.l10n.commonDigit(label)),
      button: true,
      enabled: onTap != null,
      excludeSemantics: true,
      child: // A digit in use is still a key, but a pale, faded one.
      ComicKey(
        label: label,
        icon: label == '⌫' ? Icons.backspace_outlined : null,
        width: width,
        height: 44,
        fontSize: 15,
        fill: taken ? theme.colorScheme.surfaceContainerHighest : null,
        foreground: taken ? theme.colorScheme.onSurfaceVariant : null,
        onTap: onTap,
      ),
    );
  }
}
