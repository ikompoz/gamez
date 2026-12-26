import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'generator.dart';
import 'logic.dart';

/// Einstein's Riddle — deduce the whole arrangement from the clues.
///
/// Presentation only; the rules live in [EinsteinRiddleGame]. The classic
/// riddle is always the same; Easy, Medium and Hard are dealt fresh.
class GameScreen extends StatefulWidget {
  /// The size to open on; null is the classic riddle.
  final RiddleSize? size;

  /// Fixes the dealt riddles. Tests use this.
  final Random? random;

  const GameScreen({super.key, this.size, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g51Objective,
  rules: [l.g51Rule1, l.g51Rule2, l.g51Rule3, l.g51Rule4, l.g51Rule5],
  tips: [l.g51Tip1, l.g51Tip2, l.g51Tip3],
);

class _GameScreenState extends State<GameScreen> {
  late final Random _random = widget.random ?? Random();

  /// The riddle being played: null is the classic one.
  late RiddleSize? _size = widget.size;
  late EinsteinRiddleGame _game = _deal();

  /// Fewest moves used to solve. -1 means none yet.
  int _best = -1;
  bool _recorded = false;
  bool _usedHint = false;

  /// True while the clue list is showing instead of the grid.
  bool _showingClues = false;

  /// Whether wrong entries should be marked.
  bool _checkWork = false;

  @override
  void initState() {
    super.initState();
    _loadBest();
  }

  /// The classic riddle keeps the key it always had.
  String get _bestKey =>
      _size == null ? 'game_51_bestscore' : 'game_51_bestscore_${_size!.name}';

  EinsteinRiddleGame _deal() => EinsteinRiddleGame(
    riddle: _size == null ? null : makeRiddle(_size!, _random.nextInt(1 << 30)),
  );

  Future<void> _loadBest() async {
    final key = _bestKey;
    final prefs = await SharedPreferences.getInstance();
    if (!mounted || key != _bestKey) return;
    setState(() => _best = prefs.getInt(key) ?? -1);
  }

  Future<void> _saveBest(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey, value);
  }

  /// A fresh riddle: the classic one starts over, the others are dealt
  /// anew.
  void _newGame() {
    setState(() {
      _game = _deal();
      _recorded = false;
      _usedHint = false;
    });
  }

  void _clearGrid() {
    setState(() {
      _game.reset();
      _recorded = false;
      _usedHint = false;
    });
  }

  void _setSize(RiddleSize? size) {
    if (size == _size) return;
    _size = size;
    _best = -1;
    _newGame();
    _loadBest();
  }

  void _onCellTap(int category, int house) {
    setState(() {
      _game.cycleCell(category, house);
      GameFeel.tick();
      _recordIfSolved();
    });
  }

  void _hint() {
    setState(() {
      if (_game.revealCell() == null) return;
      _usedHint = true;
      GameFeel.success();
      _recordIfSolved();
    });
  }

  void _recordIfSolved() {
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    GameFeel.success();

    if (_usedHint) return;
    if (_best < 0 || _game.moves < _best) {
      _best = _game.moves;
      _saveBest(_best);
    }
  }

  String _status(AppLocalizations l) {
    if (_game.isSolved) {
      return riddleAnswer(l, _game);
    }

    final broken = _game.brokenClues.length;
    if (broken > 0) {
      return l.g51CluesBroken(broken);
    }

    final repeated = _game.duplicates.length;
    if (repeated > 0) {
      return l.g51ValueTwice;
    }

    final left = _game.emptyCount;
    return l.g51CellsLeft(left);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final broken = _game.brokenClues.toSet();

    return GameScaffold(
      title: l.game51Name,
      rules: _rules(l),
      onRestart: _newGame,
      confirmRestart: _game.moves > 0 && !_game.isSolved,
      actions: [
        // 0 is the classic riddle; 1 to 3 the dealt sizes. (A null value
        // would read as a cancelled menu.)
        PopupMenuButton<int>(
          icon: const Icon(Icons.tune),
          tooltip: l.g51RiddleMenu,
          initialValue: _size == null ? 0 : _size!.index + 1,
          onSelected: (i) => _setSize(i == 0 ? null : RiddleSize.values[i - 1]),
          itemBuilder: (_) => [
            PopupMenuItem(
              value: 0,
              child: Text(
                l.g51ClassicOption,
                textDirection: context.languageDirection,
              ),
            ),
            for (final s in RiddleSize.values)
              PopupMenuItem(
                value: s.index + 1,
                child: Text(
                  l.g51SizeOption(levelName(l, s), s.houses),
                  textDirection: context.languageDirection,
                ),
              ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: l.g51ClearGrid,
          onPressed: _game.moves > 0 && !_game.isSolved ? _clearGrid : null,
        ),
        IconButton(
          icon: Icon(_checkWork ? Icons.spellcheck : Icons.check_box_outlined),
          tooltip: _checkWork ? l.g51StopChecking : l.g51CheckWork,
          onPressed: () => setState(() => _checkWork = !_checkWork),
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.commonLeft,
            value: '${_game.emptyCount}',
            highlighted: true,
          ),
          ScorePill.number(label: l.commonMoves, value: _game.moves),
          ScorePill(
            label: l.commonBest,
            value: _best < 0 ? '—' : '$_best',
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: _game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: riddleAnswer(l, _game),
              detail: _usedHint
                  ? l.commonNotRecordedHint
                  : l.commonSolvedInMoves(_game.moves),
              isNewRecord: !_usedHint && _best == _game.moves,
              onPlayAgain: _newGame,
              playAgainLabel: _size == null ? l.g51StartOver : l.g51NewRiddle,
            )
          : null,
      body: Column(
        children: [
          Text(
            _size == null
                ? l.g51ClassicLine
                : l.g51SizeLine(levelName(l, _size!), _size!.houses),
            style: Theme.of(context).textTheme.labelLarge,
            textDirection: context.languageDirection,
          ),
          const SizedBox(height: Insets.xs),
          Expanded(
            child: _showingClues
                ? _ClueList(game: _game, broken: broken)
                : _Grid(
                    game: _game,
                    showMistakes: _checkWork,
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
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: OutlinedButton.icon(
                  onPressed: () =>
                      setState(() => _showingClues = !_showingClues),
                  icon: Icon(
                    _showingClues ? Icons.grid_on : Icons.list_alt,
                    size: 18,
                  ),
                  label: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      _showingClues ? l.g51Grid : l.g51Clues,
                      textDirection: context.languageDirection,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: Insets.sm),
              Flexible(
                child: TextButton.icon(
                  onPressed: _game.isSolved ? null : _hint,
                  icon: const Icon(Icons.lightbulb_outline, size: 18),
                  label: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      l.commonRevealCell,
                      textDirection: context.languageDirection,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The clue list, with contradicted clues called out.
class _ClueList extends StatelessWidget {
  final EinsteinRiddleGame game;
  final Set<Clue> broken;

  const _ClueList({required this.game, required this.broken});

  @override
  Widget build(BuildContext context) {
    final clues = game.riddle.clues;

    return ListView.separated(
      padding: const EdgeInsets.all(Insets.md),
      itemCount: clues.length,
      separatorBuilder: (context, index) => const SizedBox(height: Insets.xs),
      itemBuilder: (context, index) {
        final clue = clues[index];
        final contradicted = broken.contains(clue);
        final l = context.l10n;
        final text = clueText(l, game.riddle, clue);
        final spoken = l.g51ClueLabel(index + 1, text);

        return Semantics(
          label: contradicted ? '$spoken ${l.g51Contradicts}' : spoken,
          excludeSemantics: true,
          child: Container(
            padding: const EdgeInsets.all(Insets.sm),
            decoration: BoxDecoration(
              color: contradicted
                  ? GameColors.danger.withValues(alpha: 0.12)
                  : GameSurface.of(context).cell,
              borderRadius: Corners.smAll,
              border: Border.all(
                color: contradicted
                    ? GameColors.danger
                    : ComicInk.of(context).line,
                width: contradicted ? 2.5 : 1.5,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 26,
                  child: Text(
                    '${index + 1}.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: contradicted ? GameColors.danger : null,
                    ),
                    textDirection: context.languageDirection,
                  ),
                ),
                Expanded(
                  child: Text(
                    text,
                    style: Theme.of(context).textTheme.bodyMedium,
                    textDirection: context.languageDirection,
                  ),
                ),
                if (contradicted)
                  const Padding(
                    padding: EdgeInsets.only(left: Insets.xs),
                    child: Icon(
                      Icons.error_outline,
                      size: 18,
                      color: GameColors.danger,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// The five-by-five grid.
///
/// Scrolls both ways: five categories of five houses will not fit a phone
/// at a size where the value names stay readable, and the shipped version
/// solved that by setting the type to 9pt.
class _Grid extends StatelessWidget {
  final EinsteinRiddleGame game;
  final bool showMistakes;
  final void Function(int category, int house) onCellTap;

  const _Grid({
    required this.game,
    required this.showMistakes,
    required this.onCellTap,
  });

  /// Below this a value name stops being legible.
  static const double minCellWidth = 74;

  /// Space for the category names down the side.
  static const double labelWidth = 84;

  @override
  Widget build(BuildContext context) {
    final mistakes = showMistakes ? game.mistakes : const <(int, int)>{};
    final duplicates = game.duplicates;

    return LayoutBuilder(
      builder: (context, constraints) {
        final available = constraints.maxWidth - labelWidth - Insets.md * 2;
        final natural = available / game.houseCount;
        final cellWidth = natural < minCellWidth ? minCellWidth : natural;

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: Insets.md),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const SizedBox(width: labelWidth),
                    for (var h = 0; h < game.houseCount; h++)
                      SizedBox(
                        width: cellWidth,
                        child: Center(
                          child: Text(
                            context.l10n.g51House(h + 1),
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                            textDirection: context.languageDirection,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: Insets.xs),
                for (var c = 0; c < game.categoryCount; c++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: Insets.xs),
                    child: Row(
                      children: [
                        SizedBox(
                          width: labelWidth,
                          child: Text(
                            riddleCategoryName(
                              context.l10n,
                              game.riddle.categories[c].name,
                            ),
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                            textDirection: context.languageDirection,
                          ),
                        ),
                        for (var h = 0; h < game.houseCount; h++)
                          SizedBox(
                            width: cellWidth,
                            child: _Cell(
                              game: game,
                              category: c,
                              house: h,
                              wrong: mistakes.contains((c, h)),
                              repeated: duplicates.contains((c, h)),
                              onTap: () => onCellTap(c, h),
                            ),
                          ),
                      ],
                    ),
                  ),
                const SizedBox(height: Insets.md),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Cell extends StatelessWidget {
  final EinsteinRiddleGame game;
  final int category;
  final int house;
  final bool wrong;
  final bool repeated;
  final VoidCallback onTap;

  const _Cell({
    required this.game,
    required this.category,
    required this.house,
    required this.wrong,
    required this.repeated,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surface = GameSurface.of(context);
    final scheme = Theme.of(context).colorScheme;

    final l = context.l10n;
    final id = game.labelAt(category, house);
    final label = id == null ? null : riddleValueName(l, id);
    final flagged = wrong || repeated;
    var spoken = l.commonCellState(
      l.g51CellLabel(
        riddleCategoryName(l, game.riddle.categories[category].name),
        house + 1,
      ),
      label ?? l.commonEmpty,
    );
    if (repeated) spoken = l.commonCellState(spoken, l.g51UsedTwice);
    if (wrong) spoken = l.commonCellState(spoken, l.g51Wrong);

    return Semantics(
      label: spoken,
      button: true,
      excludeSemantics: true,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: motion(context, Motion.instant),
            curve: Motion.standard,
            height: 44,
            // A decided cell stands up on its shadow; an open one is flat.
            decoration: ComicInk.of(context)
                .tile(
                  fill: flagged
                      ? Color.alphaBlend(
                          GameColors.danger.withValues(alpha: 0.2),
                          surface.cell,
                        )
                      : surface.cell,
                  radius: Corners.sm,
                  width: flagged ? 2.5 : 2,
                  depth: label == null ? 0 : 2,
                )
                .copyWith(
                  border: flagged
                      ? Border.all(color: GameColors.danger, width: 2.5)
                      : null,
                ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label ?? '—',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: label == null
                          ? FontWeight.w400
                          : FontWeight.w800,
                      color: label == null
                          ? scheme.onSurface.withValues(alpha: 0.35)
                          : flagged
                          ? GameColors.danger
                          : scheme.onSurface,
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

// ── Words for the riddle's ids ─────────────────────────────────────────────

/// A category's name, e.g. "Nationality". Ids the app does not know (test
/// riddles) read as themselves.
String riddleCategoryName(AppLocalizations l, String id) => switch (id) {
  'Nationality' => l.g51CatNationality,
  'Colour' => l.g51CatColour,
  'Pet' => l.g51CatPet,
  'Drink' => l.g51CatDrink,
  'Hobby' => l.g51CatHobby,
  'Smoke' => l.g51CatSmoke,
  _ => id,
};

/// A value as it reads in the grid, e.g. "Brit". Cigarette brands are
/// names and read the same everywhere.
String riddleValueName(AppLocalizations l, String id) => switch (id) {
  'Brit' => l.g51VBrit,
  'Swede' => l.g51VSwede,
  'Dane' => l.g51VDane,
  'Norwegian' => l.g51VNorwegian,
  'German' => l.g51VGerman,
  'Italian' => l.g51VItalian,
  'Red' => l.g51VRed,
  'Green' => l.g51VGreen,
  'White' => l.g51VWhite,
  'Yellow' => l.g51VYellow,
  'Blue' => l.g51VBlue,
  'Orange' => l.g51VOrange,
  'Dog' => l.g51VDog,
  'Cat' => l.g51VCat,
  'Bird' => l.g51VBird,
  'Horse' => l.g51VHorse,
  'Fish' => l.g51VFish,
  'Rabbit' => l.g51VRabbit,
  'Tea' => l.g51VTea,
  'Coffee' => l.g51VCoffee,
  'Milk' => l.g51VMilk,
  'Juice' => l.g51VJuice,
  'Water' => l.g51VWater,
  'Cocoa' => l.g51VCocoa,
  'Beer' => l.g51VBeer,
  'Chess' => l.g51VChess,
  'Painting' => l.g51VPainting,
  'Gardening' => l.g51VGardening,
  'Cycling' => l.g51VCycling,
  'Music' => l.g51VMusic,
  'Reading' => l.g51VReading,
  _ => id,
};

/// The person a value picks out, as the subject of a clue: "the Brit",
/// "the person in the red house", "the tea drinker".
String riddleValuePhrase(AppLocalizations l, String id) => switch (id) {
  'Brit' => l.g51PBrit,
  'Swede' => l.g51PSwede,
  'Dane' => l.g51PDane,
  'Norwegian' => l.g51PNorwegian,
  'German' => l.g51PGerman,
  'Italian' => l.g51PItalian,
  'Red' => l.g51PRed,
  'Green' => l.g51PGreen,
  'White' => l.g51PWhite,
  'Yellow' => l.g51PYellow,
  'Blue' => l.g51PBlue,
  'Orange' => l.g51POrange,
  'Dog' => l.g51PDog,
  'Cat' => l.g51PCat,
  'Bird' => l.g51PBird,
  'Horse' => l.g51PHorse,
  'Fish' => l.g51PFish,
  'Rabbit' => l.g51PRabbit,
  'Tea' => l.g51PTea,
  'Coffee' => l.g51PCoffee,
  'Milk' => l.g51PMilk,
  'Juice' => l.g51PJuice,
  'Water' => l.g51PWater,
  'Cocoa' => l.g51PCocoa,
  'Chess' => l.g51PChess,
  'Painting' => l.g51PPainting,
  'Gardening' => l.g51PGardening,
  'Cycling' => l.g51PCycling,
  'Music' => l.g51PMusic,
  'Reading' => l.g51PReading,
  _ => id,
};

/// [s] with a capital first letter; Turkish keeps the dot of its i.
String _capitalized(AppLocalizations l, String s) => s.isEmpty
    ? s
    : (l.localeName == 'tr' && s[0] == 'i' ? 'İ' : s[0].toUpperCase()) +
          s.substring(1);

/// How [clue] reads. The classic riddle keeps its own famous wording; a
/// dealt one is built from the clue's kind and the two values it names.
String clueText(AppLocalizations l, Riddle riddle, Clue clue) {
  if (identical(riddle, kClassicZebra)) {
    final classic = _classicClue(l, kClassicZebra.clues.indexOf(clue));
    if (classic != null) return classic;
  }
  String who(int category, int value) =>
      riddleValuePhrase(l, riddle.categories[category].values[value]);
  final a = who(clue.categoryA, clue.valueA);
  final text = switch (clue.kind) {
    ClueKind.atHouse => l.g51ClueAtHouse(a, clue.valueB + 1),
    ClueKind.same => l.g51ClueSame(a, who(clue.categoryB, clue.valueB)),
    ClueKind.immediatelyLeftOf => l.g51ClueLeftOf(
      a,
      who(clue.categoryB, clue.valueB),
    ),
    ClueKind.nextTo => l.g51ClueNextTo(a, who(clue.categoryB, clue.valueB)),
  };
  return _capitalized(l, text);
}

String? _classicClue(AppLocalizations l, int index) => switch (index) {
  0 => l.g51Classic1,
  1 => l.g51Classic2,
  2 => l.g51Classic3,
  3 => l.g51Classic4,
  4 => l.g51Classic5,
  5 => l.g51Classic6,
  6 => l.g51Classic7,
  7 => l.g51Classic8,
  8 => l.g51Classic9,
  9 => l.g51Classic10,
  10 => l.g51Classic11,
  11 => l.g51Classic12,
  12 => l.g51Classic13,
  13 => l.g51Classic14,
  14 => l.g51Classic15,
  _ => null,
};

/// What the riddle asks: about the last value of the last category, whose
/// owner [EinsteinRiddleGame.questionAnswer] reports.
String riddleQuestion(AppLocalizations l, Riddle riddle) {
  if (identical(riddle, kClassicZebra)) return l.g51ClassicQuestion;
  final last = riddle.categories.last;
  return l.g51Question(riddleValuePhrase(l, last.values.last));
}

/// The question and its answer, e.g. "Who owns the fish? The German."
String riddleAnswer(AppLocalizations l, EinsteinRiddleGame game) => l.g51Solved(
  riddleQuestion(l, game.riddle),
  _capitalized(l, riddleValuePhrase(l, game.questionAnswer)),
);
