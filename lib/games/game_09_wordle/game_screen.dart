import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Wordle — six tries to guess a five-letter word.
///
/// Presentation only; the rules live in [WordleGame].
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g09Objective,
  rules: [
    l.g09Rule1,
    l.g09Rule2,
    l.g09Rule3,
    l.g09Rule4,
    l.g09Rule5,
    l.g09Rule6,
  ],
  tips: [l.g09Tip1, l.g09Tip2],
);

/// Tile colours: green, yellow and grey as players expect, in comic hues
/// that all carry dark ink lettering.
const _correctColor = Color(0xFF20C05C);
const _presentColor = Color(0xFFFFD60A);
const _absentColor = Color(0xFFA7A396);

class _GameScreenState extends State<GameScreen> {
  static const _bestStreakKey = 'game_09_bestscore';

  /// The player's hard-mode choice, kept between sessions.
  static const _hardModeKey = 'game_09_hardmode';

  late WordleGame _game;
  final FocusNode _focusNode = FocusNode();

  int _bestStreak = 0;
  String? _toast;

  /// Row that should shake, set when a guess is rejected.
  int? _shakingRow;

  @override
  void initState() {
    super.initState();
    _game = WordleGame();
    _loadBest();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The words and keyboard of the player's language.
    _game.setLanguage(context.languageCode);
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _loadBest() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _bestStreak = prefs.getInt(_bestStreakKey) ?? 0;
      if (_game.attemptsUsed == 0) {
        _game.hardMode = prefs.getBool(_hardModeKey) ?? false;
      }
    });
  }

  /// Hard mode can only change before the first guess of a round.
  Future<void> _toggleHardMode() async {
    if (_game.attemptsUsed > 0 && !_game.isOver) return;
    setState(() {
      _game.hardMode = !_game.hardMode;
      _toast = _game.hardMode
          ? context.l10n.g09HardOn
          : context.l10n.g09HardOff;
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hardModeKey, _game.hardMode);
  }

  Future<void> _saveBest() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestStreakKey, _bestStreak);
  }

  void _newGame() {
    setState(() {
      _game.newGame();
      _toast = null;
      _shakingRow = null;
    });
  }

  void _type(String letter) {
    if (_game.typeLetter(letter)) setState(() => _toast = null);
  }

  void _delete() {
    if (_game.deleteLetter()) setState(() => _toast = null);
  }

  void _submit() {
    final outcome = _game.submit();

    setState(() {
      switch (outcome) {
        case GuessRejected(reason: final reason):
          GameFeel.tap();
          final l = context.l10n;
          _toast = switch (reason) {
            GuessRejection.tooShort => l.g09TooShort,
            GuessRejection.notAWord => l.g09NotAWord,
            GuessRejection.gameOver => l.g09RoundOver,
            GuessRejection.ignoresHint => switch (_game.hintIgnoredBy(
              _game.draft,
            )) {
              MustPlace(:final index, :final letter) => l.g09MustPlace(
                index + 1,
                letter,
              ),
              MustContain(:final letter) => l.g09MustContain(letter),
              null => l.g09UseHints,
            },
          };
          _shakingRow = _game.attemptsUsed;

        case GuessAccepted(won: final won, lost: final lost):
          _toast = null;
          _shakingRow = null;
          if (won) {
            GameFeel.success();
            if (_game.streak > _bestStreak) {
              _bestStreak = _game.streak;
              _saveBest();
            }
          } else if (lost) {
            GameFeel.error();
          } else {
            GameFeel.tick();
          }
      }
    });
  }

  void _handleKey(KeyEvent event) {
    if (event is! KeyDownEvent) return;

    if (event.logicalKey == LogicalKeyboardKey.enter) {
      _submit();
      return;
    }
    if (event.logicalKey == LogicalKeyboardKey.backspace) {
      _delete();
      return;
    }

    final label = event.logicalKey.keyLabel;
    if (label.length == 1) _type(label);
  }

  Widget? _buildBanner(AppLocalizations l) {
    if (_game.isWon) {
      return WinBanner(
        outcome: GameOutcome.won,
        message: l.g09SolvedIn(_game.attemptsUsed),
        isNewRecord: _game.streak == _bestStreak && _bestStreak > 0,
        detail: l.g09StreakValue(_game.streak),
        onPlayAgain: _newGame,
        playAgainLabel: l.g09NextWord,
      );
    }
    if (_game.isLost) {
      return WinBanner(
        outcome: GameOutcome.lost,
        message: l.g09WordWas(_game.target),
        detail: l.g09StreakReset,
        onPlayAgain: _newGame,
        playAgainLabel: l.g09TryAnother,
      );
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return KeyboardListener(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: _handleKey,
      child: GameScaffold(
        title: l.game09Name,
        rules: _rules(l),
        onRestart: _newGame,
        confirmRestart: _game.attemptsUsed > 0 && !_game.isOver,
        actions: [
          IconButton(
            isSelected: _game.hardMode,
            icon: const Icon(Icons.local_fire_department_outlined),
            selectedIcon: const Icon(Icons.local_fire_department),
            tooltip: _game.hardMode
                ? l.g09HardModeOnTooltip
                : l.g09HardModeTooltip,
            onPressed: _game.attemptsUsed > 0 && !_game.isOver
                ? null
                : _toggleHardMode,
          ),
        ],
        statusBar: ScoreBar(
          pills: [
            ScorePill.number(
              label: l.commonStreak,
              value: _game.streak,
              highlighted: true,
            ),
            ScorePill.number(label: l.g09Tries, value: _game.attemptsLeft),
            ScorePill.number(
              label: l.commonBest,
              value: _bestStreak,
              icon: Icons.emoji_events,
            ),
          ],
        ),
        banner: _buildBanner(l),
        body: Column(
          children: [
            if (_toast != null)
              Padding(
                padding: const EdgeInsets.only(bottom: Insets.sm),
                child: _Toast(message: _toast!),
              ),
            Expanded(
              child: _GuessGrid(game: _game, shakingRow: _shakingRow),
            ),
          ],
        ),
        footer: _Keyboard(
          rows: _game.keyRows,
          states: _game.letterStates,
          enabled: !_game.isOver,
          onLetter: _type,
          onDelete: _delete,
          onEnter: _submit,
        ),
      ),
    );
  }
}

/// A transient message such as "Not in word list".
class _Toast extends StatelessWidget {
  final String message;

  const _Toast({required this.message});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Insets.md,
        vertical: Insets.sm,
      ),
      decoration: BoxDecoration(
        color: scheme.inverseSurface,
        borderRadius: Corners.smAll,
      ),
      child: Text(
        message,
        style: Theme.of(
          context,
        ).textTheme.bodySmall?.copyWith(color: scheme.onInverseSurface),
        textDirection: context.languageDirection,
      ),
    );
  }
}

/// The six-row guess grid.
class _GuessGrid extends StatelessWidget {
  final WordleGame game;
  final int? shakingRow;

  const _GuessGrid({required this.game, required this.shakingRow});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AspectRatio(
        aspectRatio: WordleGame.wordLength / WordleGame.maxAttempts,
        child: Padding(
          padding: const EdgeInsets.all(Insets.sm),
          child: Column(
            children: [
              for (var row = 0; row < WordleGame.maxAttempts; row++)
                Expanded(
                  child: _GuessRow(
                    game: game,
                    row: row,
                    shaking: shakingRow == row,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One row: a submitted guess, the draft, or blanks.
class _GuessRow extends StatelessWidget {
  final WordleGame game;
  final int row;
  final bool shaking;

  const _GuessRow({
    required this.game,
    required this.row,
    required this.shaking,
  });

  @override
  Widget build(BuildContext context) {
    final isSubmitted = row < game.attemptsUsed;
    final isDraft = row == game.attemptsUsed && !game.isOver;

    final letters = isSubmitted
        ? game.guesses[row]
        : isDraft
        ? game.draft
        : '';
    final scores = isSubmitted ? game.scoresFor(row) : null;

    final rowWidget = Row(
      children: [
        for (var i = 0; i < WordleGame.wordLength; i++)
          Expanded(
            child: _Tile(
              letter: i < letters.length ? letters[i] : '',
              score: scores == null || i >= scores.length ? null : scores[i],
            ),
          ),
      ],
    );

    if (!shaking) return rowWidget;

    // A brief nudge is a clearer rejection signal than the toast alone.
    return TweenAnimationBuilder<double>(
      key: ValueKey('shake-$row-${game.draft}'),
      tween: Tween(begin: 0, end: 1),
      duration: motion(context, Motion.normal),
      builder: (context, t, child) {
        // Two quick oscillations that settle back to centre.
        final offset = (1 - t) * 8 * (t * 12 % 2 < 1 ? 1 : -1);
        return Transform.translate(offset: Offset(offset, 0), child: child);
      },
      child: rowWidget,
    );
  }
}

/// A single letter tile.
class _Tile extends StatelessWidget {
  final String letter;
  final LetterScore? score;

  const _Tile({required this.letter, required this.score});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ink = ComicInk.of(context);

    final background = switch (score) {
      LetterScore.correct => _correctColor,
      LetterScore.present => _presentColor,
      LetterScore.absent => _absentColor,
      null => scheme.surface,
    };

    return Padding(
      padding: const EdgeInsets.all(3),
      child: Semantics(
        label: letter.isEmpty
            ? context.l10n.commonEmpty
            : context.l10n.commonCellState(letter, switch (score) {
                LetterScore.correct => context.l10n.g09Correct,
                LetterScore.present => context.l10n.g09WrongPlace,
                LetterScore.absent => context.l10n.g09NotInWord,
                null => context.l10n.g09NotSubmitted,
              }),
        excludeSemantics: true,
        child: AnimatedContainer(
          duration: motion(context, Motion.quick),
          // Inked tiles: an empty one is drawn faintly, a typed one in full
          // ink, a scored one stands raised.
          decoration: letter.isEmpty && score == null
              ? BoxDecoration(
                  color: background,
                  borderRadius: Corners.smAll,
                  border: Border.all(
                    color: ink.line.withValues(alpha: 0.3),
                    width: 2,
                  ),
                )
              : ink.tile(
                  fill: background,
                  radius: 6,
                  width: 2.5,
                  depth: score == null ? 0 : 3,
                ),
          child: Center(
            child: FittedBox(
              child: Padding(
                padding: const EdgeInsets.all(Insets.xs),
                child: Text(
                  letter,
                  style: context.look.text.display(
                    30,
                    color: score == null ? scheme.onSurface : GameColors.ink,
                  ),
                  textDirection: context.languageDirection,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The on-screen keyboard.
class _Keyboard extends StatelessWidget {
  /// The keys, row by row; Enter and Backspace flank the last.
  final List<String> rows;
  final Map<String, LetterScore> states;
  final bool enabled;
  final ValueChanged<String> onLetter;
  final VoidCallback onDelete;
  final VoidCallback onEnter;

  const _Keyboard({
    required this.rows,
    required this.states,
    required this.enabled,
    required this.onLetter,
    required this.onDelete,
    required this.onEnter,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < rows.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: Insets.xs),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Enter and Backspace flank the bottom row, as usual.
                if (i == rows.length - 1)
                  _WideKey(
                    label: context.l10n.g09Enter,
                    onTap: enabled ? onEnter : null,
                  ),
                for (final letter in rows[i].split(''))
                  Flexible(
                    child: _Key(
                      letter: letter,
                      score: states[letter],
                      onTap: enabled ? () => onLetter(letter) : null,
                    ),
                  ),
                if (i == rows.length - 1)
                  _WideKey(
                    icon: Icons.backspace_outlined,
                    onTap: enabled ? onDelete : null,
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _Key extends StatelessWidget {
  final String letter;
  final LetterScore? score;
  final VoidCallback? onTap;

  const _Key({required this.letter, required this.score, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final background = switch (score) {
      LetterScore.correct => _correctColor,
      LetterScore.present => _presentColor,
      LetterScore.absent => _absentColor,
      null => scheme.surface,
    };

    return Padding(
      padding: const EdgeInsets.fromLTRB(1, 0, 2.5, 2),
      child: Container(
        height: 46,
        decoration: ComicInk.of(
          context,
        ).tile(fill: background, radius: 6, width: 2, depth: 2),
        child: Material(
          type: MaterialType.transparency,
          borderRadius: Corners.smAll,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Center(
              child: FittedBox(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text(
                    letter,
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 15,
                      color: score == null ? scheme.onSurface : GameColors.ink,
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

/// The wider Enter and Backspace keys.
class _WideKey extends StatelessWidget {
  final String? label;
  final IconData? icon;
  final VoidCallback? onTap;

  const _WideKey({this.label, this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(1, 0, 2.5, 2),
      child: Container(
        height: 46,
        decoration: ComicInk.of(context).tile(
          fill: scheme.surfaceContainerHighest,
          radius: 6,
          width: 2,
          depth: 2,
        ),
        child: Material(
          type: MaterialType.transparency,
          borderRadius: Corners.smAll,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Insets.sm),
              child: Center(
                child: icon != null
                    ? Icon(
                        icon,
                        size: 18,
                        semanticLabel: context.l10n.commonDelete,
                      )
                    : Text(
                        label!,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                        ),
                        textDirection: context.languageDirection,
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
