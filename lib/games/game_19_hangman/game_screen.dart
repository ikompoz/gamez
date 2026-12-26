import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';
import 'word_list.dart';

/// Hangman — guess the hidden word before the drawing is finished.
///
/// Presentation only; the rules live in [HangmanGame].
class GameScreen extends StatefulWidget {
  /// Seeded word choice, injected by tests so a round is reproducible.
  final Random? random;

  const GameScreen({super.key, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g19Objective,
  rules: [l.g19Rule1, l.g19Rule2, l.g19Rule3, l.g19Rule4],
  tips: [l.g19Tip1, l.g19Tip2],
);

class _GameScreenState extends State<GameScreen> {
  /// Any length keeps the key it always had.
  String get _bestScoreKey => _game.level == null
      ? 'game_19_bestscore'
      : 'game_19_bestscore_${_game.level!.name}';

  late HangmanGame _game;
  int _bestStreak = 0;

  @override
  void initState() {
    super.initState();
    _game = HangmanGame(random: widget.random);
    _loadBest();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The words of the player's language.
    _game.setLanguage(context.languageCode);
  }

  Future<void> _loadBest() async {
    final key = _bestScoreKey;
    final prefs = await SharedPreferences.getInstance();
    if (!mounted || key != _bestScoreKey) return;
    setState(() => _bestStreak = prefs.getInt(key) ?? 0);
  }

  /// 0 is any length; 1 to 3 the levels.
  void _setLevel(int choice) {
    final level = choice == 0 ? null : HangmanLevel.values[choice - 1];
    if (level == _game.level) return;
    setState(() {
      _game.level = level;
      _game.newGame();
      _bestStreak = 0;
    });
    _loadBest();
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestScoreKey, value);
  }

  /// Starts a fresh word, keeping the streak alive.
  void _nextRound() => setState(_game.newRound);

  /// Starts over, clearing the streak.
  void _newGame() => setState(_game.newGame);

  void _guess(String letter) {
    final result = _game.guess(letter);
    if (result == GuessResult.ignored) return;

    switch (result) {
      case GuessResult.hit:
        GameFeel.tick();
      case GuessResult.miss:
        GameFeel.tap();
      case GuessResult.won:
        GameFeel.success();
        if (_game.streak > _bestStreak) {
          _bestStreak = _game.streak;
          _saveBest(_bestStreak);
        }
      case GuessResult.lost:
        GameFeel.error();
      case GuessResult.ignored:
        break;
    }

    setState(() {});
  }

  bool get _isNewRecord => _game.hasWon && _game.streak == _bestStreak;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);

    return GameScaffold(
      title: l.game19Name,
      rules: _rules(l),
      onRestart: _newGame,
      actions: [
        PopupMenuButton<int>(
          icon: const Icon(Icons.tune),
          tooltip: l.g19WordLength,
          initialValue: _game.level == null ? 0 : _game.level!.index + 1,
          onSelected: _setLevel,
          itemBuilder: (_) => [
            PopupMenuItem(
              value: 0,
              child: Text(
                l.g19AnyLength,
                textDirection: context.languageDirection,
              ),
            ),
            for (final level in HangmanLevel.values)
              PopupMenuItem(
                value: level.index + 1,
                child: Text(switch (level) {
                  HangmanLevel.easy => l.g19Easy,
                  HangmanLevel.medium => l.g19Medium,
                  HangmanLevel.hard => l.g19Hard,
                }, textDirection: context.languageDirection),
              ),
          ],
        ),
      ],
      confirmRestart: _game.guessedLetters.isNotEmpty && !_game.isOver,
      statusBar: ScoreBar(
        pills: [
          ScorePill.number(
            label: l.commonStreak,
            value: _game.streak,
            highlighted: true,
          ),
          ScorePill(label: l.g19Lives, value: '${_game.livesLeft}/$kMaxWrong'),
          ScorePill(
            label: l.commonBest,
            value: '$_bestStreak',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isOver
          ? WinBanner(
              outcome: _game.hasWon ? GameOutcome.won : GameOutcome.lost,
              message: _game.hasWon
                  ? l.g19YouGot(_game.word)
                  : l.g19WordWas(_game.word),
              isNewRecord: _isNewRecord,
              // Winning continues the streak; losing has already cleared it,
              // so either way the next word is the right next step.
              onPlayAgain: _nextRound,
              playAgainLabel: l.g19NextWord,
            )
          : null,
      body: Column(
        children: [
          Expanded(
            child: GameBoard(
              innerPadding: const EdgeInsets.all(Insets.sm),
              child: _Gallows(wrongCount: _game.wrongCount),
            ),
          ),
          const SizedBox(height: Insets.sm),
          Text(
            context.capitals(topicName(l, _game.category)),
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              letterSpacing: context.letterSpacing(1.2),
            ),
            textDirection: context.languageDirection,
          ),
          const SizedBox(height: Insets.xs),
          _WordDisplay(
            letters: _game.display,
            isLost: _game.isOver && !_game.hasWon,
          ),
          // Room between the word and the raised keys.
          const SizedBox(height: Insets.md),
        ],
      ),
      footer: _Keyboard(game: _game, onGuess: _game.isOver ? null : _guess),
    );
  }
}

/// The word, one slot per letter.
class _WordDisplay extends StatelessWidget {
  final List<String?> letters;
  final bool isLost;

  const _WordDisplay({required this.letters, required this.isLost});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      label: context.l10n.g19WordLabel(
        letters.map((c) => c ?? context.l10n.g19Blank).join(' '),
      ),
      excludeSemantics: true,
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: Insets.xs,
        runSpacing: Insets.xs,
        children: [
          for (final letter in letters)
            SizedBox(
              width: 26,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    letter?.toUpperCase() ?? ' ',
                    // A word revealed by losing is shown in the loss
                    // colour, so it is never mistaken for a win.
                    style: context.look.text.display(
                      26,
                      color: isLost
                          ? GameColors.danger
                          : theme.colorScheme.onSurface,
                    ),
                    textDirection: context.languageDirection,
                  ),
                  Container(height: 3, color: ComicInk.of(context).line),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// The keyboard: every letter of the round's alphabet.
class _Keyboard extends StatelessWidget {
  final HangmanGame game;
  final ValueChanged<String>? onGuess;

  const _Keyboard({required this.game, required this.onGuess});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: Insets.xs,
      runSpacing: Insets.xs,
      children: [
        for (final letter in game.alphabet.split(''))
          _Key(
            letter: letter,
            state: !game.wasGuessed(letter)
                ? _KeyState.untried
                : game.word.contains(letter)
                ? _KeyState.hit
                : _KeyState.miss,
            onTap: onGuess == null || game.wasGuessed(letter)
                ? null
                : () => onGuess!(letter),
            theme: theme,
          ),
      ],
    );
  }
}

enum _KeyState { untried, hit, miss }

/// A single letter key.
class _Key extends StatelessWidget {
  final String letter;
  final _KeyState state;
  final VoidCallback? onTap;
  final ThemeData theme;

  const _Key({
    required this.letter,
    required this.state,
    required this.onTap,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = theme.colorScheme;

    // Tried letters are colour-coded so the player can see at a glance what
    // is left, rather than re-reading the word each turn.
    final (background, foreground) = switch (state) {
      _KeyState.untried => (scheme.surfaceContainerHighest, scheme.onSurface),
      _KeyState.hit => (GameColors.successLight, GameColors.ink),
      _KeyState.miss => (
        scheme.surfaceContainerHighest.withValues(alpha: 0.4),
        scheme.onSurfaceVariant.withValues(alpha: 0.5),
      ),
    };

    return Semantics(
      label: context.l10n.commonCellState(letter, switch (state) {
        _KeyState.untried => context.l10n.g19NotTried,
        _KeyState.hit => context.l10n.g19Correct,
        _KeyState.miss => context.l10n.g19Wrong,
      }),
      button: true,
      enabled: onTap != null,
      excludeSemantics: true,
      // Raised ink keys; a tried key is pressed flat.
      child: Container(
        width: 32,
        height: 40,
        decoration: ComicInk.of(context).tile(
          fill: background,
          radius: Corners.sm,
          width: 2,
          depth: state == _KeyState.untried ? 2.5 : 0,
        ),
        child: Material(
          type: MaterialType.transparency,
          borderRadius: BorderRadius.circular(Corners.sm),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(Corners.sm),
            child: Center(
              child: Text(
                letter.toUpperCase(),
                style: theme.textTheme.titleSmall?.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w900,
                ),
                textDirection: context.languageDirection,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The gallows, drawn a piece at a time as guesses go wrong.
class _Gallows extends StatelessWidget {
  final int wrongCount;

  const _Gallows({required this.wrongCount});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Semantics(
      label: context.l10n.g19WrongGuesses(wrongCount, kMaxWrong),
      excludeSemantics: true,
      // The newest part draws itself in.
      child: TweenAnimationBuilder<double>(
        key: ValueKey(wrongCount),
        tween: Tween(begin: 0, end: 1),
        duration: motion(context, Motion.normal),
        curve: Motion.standard,
        builder: (context, t, _) => CustomPaint(
          painter: _GallowsPainter(
            wrongCount: wrongCount,
            newest: t,
            structureColor: ComicInk.of(context).line,
            figureColor: wrongCount >= kMaxWrong
                ? GameColors.danger
                : scheme.onSurface,
          ),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}

class _GallowsPainter extends CustomPainter {
  final int wrongCount;

  /// How far the newest part is drawn, 0 to 1.
  final double newest;
  final Color structureColor;
  final Color figureColor;

  const _GallowsPainter({
    required this.wrongCount,
    this.newest = 1,
    required this.structureColor,
    required this.figureColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Drawn in a square box so the proportions hold on any screen.
    final side = size.shortestSide;
    final originX = (size.width - side) / 2;
    final originY = (size.height - side) / 2;

    Offset at(double x, double y) =>
        Offset(originX + x * side, originY + y * side);

    final structure = Paint()
      ..color = structureColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = side * 0.034
      ..strokeCap = StrokeCap.round;

    final figure = Paint()
      ..color = figureColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = side * 0.032
      ..strokeCap = StrokeCap.round;

    // The gallows is always present; only the figure is progressive.
    canvas.drawLine(at(0.12, 0.94), at(0.62, 0.94), structure);
    canvas.drawLine(at(0.30, 0.94), at(0.30, 0.08), structure);
    canvas.drawLine(at(0.30, 0.08), at(0.66, 0.08), structure);
    canvas.drawLine(at(0.66, 0.08), at(0.66, 0.20), structure);

    // Head, body, arms, legs; the newest is drawn only [newest] of the
    // way, so it appears to be drawn in.
    final head = at(0.66, 0.29);
    final lines = [
      (at(0.66, 0.38), at(0.66, 0.64)),
      (at(0.66, 0.44), at(0.54, 0.56)),
      (at(0.66, 0.44), at(0.78, 0.56)),
      (at(0.66, 0.64), at(0.55, 0.80)),
      (at(0.66, 0.64), at(0.77, 0.80)),
    ];
    for (var part = 1; part <= min(wrongCount, kMaxWrong); part++) {
      final t = part == wrongCount ? newest : 1.0;
      if (part == 1) {
        canvas.drawArc(
          Rect.fromCircle(center: head, radius: side * 0.09),
          -pi / 2,
          2 * pi * t,
          false,
          figure,
        );
      } else {
        final (a, b) = lines[part - 2];
        canvas.drawLine(a, Offset.lerp(a, b, t)!, figure);
      }
    }
  }

  @override
  bool shouldRepaint(_GallowsPainter oldDelegate) =>
      oldDelegate.wrongCount != wrongCount ||
      oldDelegate.newest != newest ||
      oldDelegate.figureColor != figureColor ||
      oldDelegate.structureColor != structureColor;
}

/// A word topic in the player's language.
String topicName(AppLocalizations l, HangmanTopic topic) => switch (topic) {
  HangmanTopic.animals => l.g19TopicAnimals,
  HangmanTopic.food => l.g19TopicFood,
  HangmanTopic.places => l.g19TopicPlaces,
  HangmanTopic.science => l.g19TopicScience,
  HangmanTopic.sport => l.g19TopicSport,
  HangmanTopic.art => l.g19TopicArt,
  HangmanTopic.everyday => l.g19TopicEveryday,
};
