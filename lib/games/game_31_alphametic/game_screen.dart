import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

const _rules = GameRules(
  objective: 'Work out which digit each letter stands for so the sum comes '
      'out.',
  rules: [
    'Tap a letter, then tap a digit to assign it.',
    'Every letter takes a different digit.',
    'No word may begin with zero.',
    'The puzzle is done when the addition is correct.',
  ],
  tips: [
    'The leading letter of a longer answer is almost always 1.',
    'Work the rightmost column first — it has no carry coming in.',
  ],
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
    HapticFeedback.selectionClick();
    setState(() => _selected = letter);
  }

  void _onDigit(int digit) {
    final letter = _selected;
    if (letter == null) return;
    if (!_game.assign(letter, digit)) return;

    HapticFeedback.selectionClick();
    setState(_recordIfSolved);
  }

  void _onErase() {
    final letter = _selected;
    if (letter == null) return;
    if (!_game.assign(letter, null)) return;

    HapticFeedback.selectionClick();
    setState(() {});
  }

  void _onHint() {
    if (!_game.applyHint()) return;

    HapticFeedback.lightImpact();
    setState(_recordIfSolved);
  }

  void _recordIfSolved() {
    if (!_game.isSolved || _counted) return;

    _counted = true;
    HapticFeedback.mediumImpact();
    _solvedCount++;
    _saveBest(_solvedCount);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GameScaffold(
      title: 'Alphametics',
      rules: _rules,
      onRestart: _restart,
      confirmRestart: _game.assignedCount > 0 && !_game.isSolved,
      actions: [
        PopupMenuButton<int>(
          icon: const Icon(Icons.list),
          tooltip: 'Choose puzzle',
          initialValue: _index,
          onSelected: _openPuzzle,
          itemBuilder: (_) => [
            for (var i = 0; i < kAlphametics.length; i++)
              PopupMenuItem(
                value: i,
                child: Text('${i + 1}. ${kAlphametics[i].display}'),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: 'Reveal one letter',
          onPressed: _game.isSolved ? null : _onHint,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: 'Letters',
            value: '${_game.assignedCount}/${_game.letterCount}',
            highlighted: true,
          ),
          ScorePill(
            label: 'Puzzle',
            value: '${_index + 1}/${kAlphametics.length}',
          ),
          ScorePill(
            label: 'Solved',
            value: '$_solvedCount',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: '${_game.puzzle.display} — solved',
              onPlayAgain: _nextPuzzle,
              playAgainLabel: 'Next Puzzle',
            )
          : null,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _Sum(game: _game, theme: theme),
            const SizedBox(height: Insets.lg),
            _LetterRow(
              game: _game,
              selected: _selected,
              onTap: _onLetterTap,
            ),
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

    return Semantics(
      label: 'Puzzle: ${game.puzzle.display}',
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
          ),
        ),
        for (final letter in word.split('')) _Column(
          letter: letter,
          game: game,
          theme: theme,
        ),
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
          ),
          Text(
            digit?.toString() ?? '·',
            style: theme.textTheme.titleMedium?.copyWith(
              // A word starting with zero can never be right, so it is
              // flagged as soon as it happens.
              color: badLeading
                  ? GameColors.danger
                  : digit == null
                      ? theme.colorScheme.onSurfaceVariant
                          .withValues(alpha: 0.4)
                      : theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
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

    if (total == null || target == null) {
      return Text(
        'Assign every letter to check the sum.',
        style: theme.textTheme.bodySmall,
      );
    }

    final matches = total == target;

    return Text(
      matches ? '$total — correct' : '$total, but the answer reads $target',
      style: theme.textTheme.bodyMedium?.copyWith(
        color: matches ? GameColors.success : GameColors.danger,
        fontWeight: FontWeight.w600,
      ),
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

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: Insets.xs,
      runSpacing: Insets.xs,
      children: [
        for (final letter in game.letters)
          Semantics(
            label: 'Letter $letter, '
                '${game.digitFor(letter)?.toString() ?? 'unassigned'}',
            button: true,
            selected: selected == letter,
            excludeSemantics: true,
            child: GestureDetector(
              onTap: () => onTap(letter),
              child: AnimatedContainer(
                duration: Motion.instant,
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: selected == letter
                      ? theme.colorScheme.primary.withValues(alpha: 0.3)
                      : theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(Corners.sm),
                  border: Border.all(
                    color: selected == letter
                        ? theme.colorScheme.primary
                        : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: Center(
                  child: Text(
                    letter,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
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
        final width = ((constraints.maxWidth - spacing * count) / count)
            .clamp(18.0, 34.0);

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
              semanticLabel: 'Erase',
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
      label: semanticLabel ??
          'Digit $label${taken ? ', in use' : ''}',
      button: true,
      enabled: onTap != null,
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 1.5),
        child: SizedBox(
          width: width,
          height: 44,
          child: Material(
            color: taken
                ? theme.colorScheme.surfaceContainerHighest
                    .withValues(alpha: 0.4)
                : theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(Corners.sm),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(Corners.sm),
              child: Center(
                child: Text(
                  label,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: taken
                        ? theme.colorScheme.onSurfaceVariant
                            .withValues(alpha: 0.5)
                        : theme.colorScheme.onSurface,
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
