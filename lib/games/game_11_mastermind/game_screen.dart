import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Mastermind — deduce a hidden colour code from peg feedback.
///
/// Presentation only; the rules live in [MastermindGame].
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

const _rules = GameRules(
  objective: 'Work out the hidden four-colour code within ten guesses.',
  rules: [
    'Tap a slot to select it, then tap a colour to place it.',
    'Submit once all four slots are filled.',
    'A filled peg means a colour is right and in the right place.',
    'A hollow peg means a colour is right but in the wrong place.',
    'Peg positions do not tell you which slot they refer to.',
  ],
  tips: [
    'Start by testing which colours appear at all, then place them.',
    'A hint fills in a guess that fits everything you already know.',
  ],
);

/// Peg colours for a palette of [count] colours.
///
/// Drawn from the shared palette so they stay distinguishable, including for
/// the most common forms of colour vision deficiency.
List<Color> _paletteFor(int count) => [
  for (var i = 0; i < count; i++) GameColors.paletteAt(i),
];

/// Names matching the shared palette order, for screen readers.
const _colorNames = [
  'Blue',
  'Yellow',
  'Green',
  'Red',
  'Purple',
  'Cyan',
  'Pink',
  'Orange',
];

class _GameScreenState extends State<GameScreen> {
  static const _bestScoreKey = 'game_11_bestscore';

  late MastermindGame _game;
  int _selectedSlot = 0;
  int _best = 0;

  @override
  void initState() {
    super.initState();
    _game = MastermindGame();
    _loadBest();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() => _best = prefs.getInt(_bestScoreKey) ?? 0);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  void _newGame([MastermindLevel? level]) {
    setState(() {
      if (level != null) {
        _game.setLevel(level);
      } else {
        _game.newGame();
      }
      _selectedSlot = 0;
    });
  }

  void _placeColor(int color) {
    if (!_game.setSlot(_selectedSlot, color)) return;

    GameFeel.tick();
    setState(() {
      // Advance to the next empty slot so a code can be entered by tapping
      // four colours in a row.
      final next = _game.draft.indexOf(MastermindGame.emptySlot);
      if (next != -1) _selectedSlot = next;
    });
  }

  void _submit() {
    if (_game.submit() == null) return;

    setState(() {
      _selectedSlot = 0;

      if (!_game.isOver) {
        GameFeel.tick();
        return;
      }

      if (_game.isWon) {
        GameFeel.success();
        if (_game.score > _best) {
          _best = _game.score;
          _saveBest(_best);
        }
      } else {
        GameFeel.error();
      }
    });
  }

  void _hint() {
    if (!_game.applyHint()) return;
    GameFeel.tap();
    setState(() => _selectedSlot = 0);
  }

  String _describeCode(List<int> code) =>
      code.map((c) => _colorNames[c % _colorNames.length]).join(', ');

  @override
  Widget build(BuildContext context) {
    final palette = _paletteFor(_game.level.colors);

    return GameScaffold(
      title: 'Mastermind',
      rules: _rules,
      onRestart: _newGame,
      confirmRestart: _game.attemptsUsed > 0 && !_game.isOver,
      actions: [
        PopupMenuButton<MastermindLevel>(
          icon: const Icon(Icons.tune),
          tooltip: 'Difficulty',
          initialValue: _game.level,
          onSelected: _newGame,
          itemBuilder: (_) => [
            for (final level in MastermindLevel.values)
              PopupMenuItem(
                value: level,
                child: Text('${level.label} · ${level.colors} colours'),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.lightbulb_outline),
          tooltip: 'Suggest a guess',
          onPressed: _game.isOver ? null : _hint,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: 'Tries',
            value: _game.attemptsLeft,
            highlighted: true,
          ),
          ScorePill(label: 'Level', value: _game.level.label),
          ScorePill.number(
            label: 'Best',
            value: _best,
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isOver
          ? WinBanner(
              outcome: _game.isWon ? GameOutcome.won : GameOutcome.lost,
              message: _game.isWon
                  ? 'Cracked in ${_game.attemptsUsed} '
                        '${_game.attemptsUsed == 1 ? 'guess' : 'guesses'}'
                  : 'Out of guesses',
              detail: _game.isWon
                  ? 'Score: ${_game.score}'
                  : 'The code was ${_describeCode(_game.secret)}.',
              isNewRecord: _game.isWon && _game.score >= _best,
              onPlayAgain: _newGame,
            )
          : null,
      body: _Board(
        game: _game,
        palette: palette,
        selectedSlot: _selectedSlot,
        onSelectSlot: (slot) => setState(() => _selectedSlot = slot),
      ),
      footer: _ColorPicker(
        palette: palette,
        enabled: !_game.isOver,
        canSubmit: _game.isDraftComplete && !_game.isOver,
        onPick: _placeColor,
        onSubmit: _submit,
      ),
    );
  }
}

/// Past guesses plus the row being assembled.
class _Board extends StatelessWidget {
  final MastermindGame game;
  final List<Color> palette;
  final int selectedSlot;
  final ValueChanged<int> onSelectSlot;

  const _Board({
    required this.game,
    required this.palette,
    required this.selectedSlot,
    required this.onSelectSlot,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(
        horizontal: Insets.lg,
        vertical: Insets.sm,
      ),
      // The active row sits after every submitted guess.
      itemCount: game.attemptsUsed + (game.isOver ? 0 : 1),
      itemBuilder: (context, index) {
        final isDraftRow = index == game.attemptsUsed;

        return _GuessRow(
          number: index + 1,
          code: isDraftRow ? game.draft : game.guesses[index],
          feedback: isDraftRow ? null : game.feedback[index],
          palette: palette,
          selectedSlot: isDraftRow ? selectedSlot : null,
          onSelectSlot: isDraftRow ? onSelectSlot : null,
        );
      },
    );
  }
}

/// One row: four pegs and its feedback.
class _GuessRow extends StatelessWidget {
  final int number;
  final List<int> code;
  final PegFeedback? feedback;
  final List<Color> palette;
  final int? selectedSlot;
  final ValueChanged<int>? onSelectSlot;

  const _GuessRow({
    required this.number,
    required this.code,
    required this.feedback,
    required this.palette,
    required this.selectedSlot,
    required this.onSelectSlot,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isActive = onSelectSlot != null;

    return Container(
      margin: const EdgeInsets.only(bottom: Insets.sm),
      padding: const EdgeInsets.symmetric(
        horizontal: Insets.md,
        vertical: Insets.sm,
      ),
      // The row being played is a raised comic panel; played rows sit flat.
      decoration: isActive
          ? ComicInk.of(context).tile(
              fill: context.look.colors.surfaceVariant,
              radius: 8,
              width: 2.5,
              depth: 3,
            )
          : BoxDecoration(
              color: GameSurface.of(context).board,
              borderRadius: Corners.mdAll,
              border: Border.all(
                color: ComicInk.of(context).line.withValues(alpha: 0.35),
                width: 1.5,
              ),
            ),
      child: Row(
        children: [
          SizedBox(
            width: 22,
            child: Text('$number', style: theme.textTheme.labelSmall),
          ),
          for (var i = 0; i < code.length; i++)
            _Peg(
              color: code[i] == MastermindGame.emptySlot
                  ? null
                  : palette[code[i] % palette.length],
              selected: selectedSlot == i,
              onTap: onSelectSlot == null ? null : () => onSelectSlot!(i),
            ),
          const Spacer(),
          if (feedback != null)
            _FeedbackPegs(feedback: feedback!, codeLength: code.length),
        ],
      ),
    );
  }
}

/// A single code peg.
class _Peg extends StatelessWidget {
  final Color? color;
  final bool selected;
  final VoidCallback? onTap;

  const _Peg({
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ink = ComicInk.of(context);

    return Semantics(
      label: color == null ? 'Empty slot' : 'Filled slot',
      selected: selected,
      button: onTap != null,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: motion(context, Motion.instant),
          width: 34,
          height: 34,
          margin: const EdgeInsets.symmetric(horizontal: Insets.xs),
          // Inked pegs; the slot being set is ringed in the primary colour.
          decoration: BoxDecoration(
            color: color ?? scheme.surfaceContainerHighest,
            shape: BoxShape.circle,
            border: selected
                ? Border.all(color: scheme.primary, width: 4)
                : Border.all(
                    color: color == null
                        ? ink.line.withValues(alpha: 0.4)
                        : ink.line,
                    width: 2.5,
                  ),
            boxShadow: color == null
                ? null
                : [BoxShadow(color: ink.shadow, offset: const Offset(2, 2))],
          ),
        ),
      ),
    );
  }
}

/// The small feedback pegs beside a guess.
class _FeedbackPegs extends StatelessWidget {
  final PegFeedback feedback;
  final int codeLength;

  const _FeedbackPegs({required this.feedback, required this.codeLength});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ink = ComicInk.of(context);
    final blanks = codeLength - feedback.exact - feedback.partial;

    // Filled = right colour, right place. Hollow = right colour, wrong place.
    Widget peg({required Color border, required Color fill}) => Container(
      width: 11,
      height: 11,
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: fill,
        shape: BoxShape.circle,
        border: Border.all(color: border, width: 1.5),
      ),
    );

    return Semantics(
      label: '${feedback.exact} exact, ${feedback.partial} misplaced',
      excludeSemantics: true,
      child: SizedBox(
        width: 34,
        child: Wrap(
          alignment: WrapAlignment.end,
          children: [
            for (var i = 0; i < feedback.exact; i++)
              peg(border: ink.line, fill: GameColors.successLight),
            for (var i = 0; i < feedback.partial; i++)
              peg(border: ink.line, fill: const Color(0xFFFFFBF0)),
            for (var i = 0; i < blanks; i++)
              peg(
                border: scheme.outlineVariant.withValues(alpha: 0.4),
                fill: Colors.transparent,
              ),
          ],
        ),
      ),
    );
  }
}

/// The colour palette and submit button.
class _ColorPicker extends StatelessWidget {
  final List<Color> palette;
  final bool enabled;
  final bool canSubmit;
  final ValueChanged<int> onPick;
  final VoidCallback onSubmit;

  const _ColorPicker({
    required this.palette,
    required this.enabled,
    required this.canSubmit,
    required this.onPick,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Wrap(
          alignment: WrapAlignment.center,
          children: [
            for (var i = 0; i < palette.length; i++)
              Padding(
                padding: const EdgeInsets.all(Insets.xs),
                child: Semantics(
                  label: _colorNames[i % _colorNames.length],
                  button: true,
                  excludeSemantics: true,
                  child: GestureDetector(
                    onTap: enabled ? () => onPick(i) : null,
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: palette[i].withValues(alpha: enabled ? 1 : 0.4),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: ComicInk.of(context).line,
                          width: 2.5,
                        ),
                        boxShadow: enabled
                            ? [
                                BoxShadow(
                                  color: ComicInk.of(context).shadow,
                                  offset: const Offset(3, 3),
                                ),
                              ]
                            : null,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: Insets.sm),
        FilledButton.icon(
          onPressed: canSubmit ? onSubmit : null,
          icon: const Icon(Icons.check, size: 18),
          label: const Text('Submit guess'),
        ),
      ],
    );
  }
}
