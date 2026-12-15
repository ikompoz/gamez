import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/design/design.dart';
import 'logic.dart';

/// Cipher Decoder — crack a substitution cipher hiding a proverb.
///
/// Presentation only; the rules live in [CipherGame].
class GameScreen extends StatefulWidget {
  final CipherLevel level;

  /// Fixes the puzzles. Tests use this.
  final Random? random;

  const GameScreen({super.key, this.level = CipherLevel.easy, this.random});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

GameRules _rules(AppLocalizations l) => GameRules(
  objective: l.g99Objective,
  rules: [l.g99Rule1, l.g99Rule2, l.g99Rule3, l.g99Rule4],
  tips: [l.g99Tip1, l.g99Tip2],
);

String _clock(int s) => // l10n-ignore
    '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}';

class _GameScreenState extends State<GameScreen> {
  late final Random _random = widget.random ?? Random();
  late CipherLevel _level = widget.level;
  late CipherContent _content;
  late CipherGame _game = _deal();
  final Map<CipherLevel, int> _bests = {};
  String? _selected;
  int _seconds = 0;
  bool _usedHint = false;
  bool _recorded = false;
  int? _lastPhrase;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _loadBests();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_game.isSolved || _game.moves == 0) return;
      setState(() => _seconds++);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // A new language before the first move: deal a proverb in it.
    final game = _game;
    if (game.moves == 0 &&
        !identical(cipherContent(context.languageCode), _content)) {
      _game = _deal();
      _selected = null;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _bestKey(CipherLevel l) => 'game_99_besttime_${l.name}';

  Future<void> _loadBests() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      for (final l in CipherLevel.values) {
        final v = prefs.getInt(_bestKey(l));
        if (v != null) _bests[l] = v;
      }
    });
  }

  Future<void> _saveBest(CipherLevel l, int v) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_bestKey(l), v);
  }

  CipherGame _deal() {
    // The player's language; a different proverb from the last one.
    _content = cipherContent(context.languageCode);
    final count = _content.phrases.length;
    var index = _random.nextInt(count);
    if (index == _lastPhrase) index = (index + 1) % count;
    _lastPhrase = index;
    return CipherGame(
      makeCryptogram(_random, _level, index: index, content: _content),
      random: _random,
    );
  }

  void _newPuzzle() => setState(() {
    _game = _deal();
    _selected = null;
    _seconds = 0;
    _usedHint = false;
    _recorded = false;
  });

  void _setLevel(CipherLevel l) {
    if (l == _level) return;
    _level = l;
    _newPuzzle();
  }

  void _restart() => setState(() {
    _game.restart();
    _selected = null;
    _seconds = 0;
    _usedHint = false;
    _recorded = false;
  });

  void _after() {
    if (!_game.isSolved || _recorded) return;
    _recorded = true;
    _selected = null;
    GameFeel.success();
    if (_usedHint) return;
    final best = _bests[_level];
    if (best == null || _seconds < best) {
      _bests[_level] = _seconds;
      _saveBest(_level, _seconds);
    }
  }

  void _select(String cipher) {
    if (_game.isSolved || _game.isClue(cipher)) return;
    setState(() => _selected = _selected == cipher ? null : cipher);
  }

  void _type(String plain) {
    final c = _selected;
    if (c == null) return;
    setState(() {
      if (_game.assign(c, plain)) {
        GameFeel.tick();
        // Move on to the next letter still to find.
        if (plain.isNotEmpty) {
          final open = _game.puzzle.letters
              .where((l) => _game.guessFor(l) == null && !_game.isClue(l))
              .toList();
          _selected = open.isEmpty ? c : open.first;
        }
        _after();
      }
    });
  }

  void _hint() => setState(() {
    if (_game.hint() == null) return;
    _usedHint = true;
    _after();
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final game = _game;
    final best = _bests[_level];
    final conflicts = game.conflicts;
    final theme = Theme.of(context);
    final filledWrong = game.isFilled && !game.isSolved;

    return GameScaffold(
      title: l.game99Name,
      rules: _rules(l),
      onRestart: _newPuzzle,
      confirmRestart: game.moves > 0 && !game.isSolved,
      actions: [
        IconButton(
          icon: const Icon(Icons.restart_alt),
          tooltip: l.g99ClearLetters,
          onPressed: game.moves > 0 && !game.isSolved ? _restart : null,
        ),
      ],
      statusBar: ScoreBar(
        pills: [
          ScorePill(
            label: l.commonTime,
            value: _clock(_seconds),
            highlighted: true,
          ),
          ScorePill.number(label: l.commonLeft, value: game.unsolved),
          ScorePill(
            label: l.commonBest,
            value: best == null ? '—' : _clock(best),
            icon: Icons.emoji_events,
          ),
        ],
      ),
      banner: game.isSolved
          ? WinBanner(
              outcome: GameOutcome.won,
              message: l.g99CrackedIn(_clock(_seconds)),
              detail: _usedHint ? l.commonNotRecordedHint : game.puzzle.phrase,
              isNewRecord: !_usedHint && best == _seconds,
              onPlayAgain: _newPuzzle,
              playAgainLabel: l.g99NewCipher,
            )
          : null,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Insets.md),
              child: SegmentedButton<CipherLevel>(
                segments: [
                  for (final level in CipherLevel.values)
                    ButtonSegment(
                      value: level,
                      label: Text(
                        levelName(l, level),
                        textDirection: context.languageDirection,
                      ),
                    ),
                ],
                selected: {_level},
                onSelectionChanged: (v) => _setLevel(v.first),
                showSelectedIcon: false,
              ),
            ),
            const SizedBox(height: Insets.md),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Insets.sm),
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: Insets.md,
                runSpacing: Insets.sm,
                children: [
                  // Words wrap at spaces, and after a hyphen.
                  for (final word in game.puzzle.cipherText.split(
                    RegExp(r' |(?<=-)'),
                  ))
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (final c in word.split(''))
                          if (!game.puzzle.isLetter(c))
                            Text(
                              c,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            )
                          else
                            _LetterCell(
                              cipher: c,
                              plain: game.guessFor(c),
                              clue: game.isClue(c),
                              selected: _selected == c,
                              clash: conflicts.contains(c),
                              onTap: () => _select(c),
                            ),
                      ],
                    ),
                ],
              ),
            ),
            const SizedBox(height: Insets.sm),
            Text(
              filledWrong
                  ? l.g99AllPlacedWrong
                  : conflicts.isNotEmpty
                  ? l.g99RedTwice
                  : _selected == null
                  ? l.g99TapLetter
                  : l.g99PickFor(_selected!),
              textAlign: TextAlign.center,
              textDirection: context.languageDirection,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: filledWrong || conflicts.isNotEmpty
                    ? GameColors.danger
                    : null,
              ),
            ),
          ],
        ),
      ),
      footer: game.isSolved
          ? null
          : LayoutBuilder(
              builder: (context, constraints) {
                // The widest row fits across, each key at most 32 wide.
                final keys = _content.keyRows.map((r) => r.length).reduce(max);
                final keyWidth = min(32.0, constraints.maxWidth / keys - 3);
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final row in _content.keyRows)
                      Padding(
                        padding: const EdgeInsets.only(bottom: Insets.xs),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            for (final k in row.split(''))
                              _Key(
                                label: k,
                                width: keyWidth,
                                inUse: game.used.containsValue(k),
                                onTap: _selected == null
                                    ? null
                                    : () => _type(k),
                              ),
                          ],
                        ),
                      ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        OutlinedButton.icon(
                          onPressed: _selected == null ? null : () => _type(''),
                          icon: const Icon(Icons.backspace_outlined, size: 18),
                          label: Text(
                            l.commonErase,
                            textDirection: context.languageDirection,
                          ),
                        ),
                        const SizedBox(width: Insets.sm),
                        OutlinedButton.icon(
                          onPressed: _hint,
                          icon: const Icon(Icons.lightbulb_outline, size: 18),
                          label: Text(
                            l.commonHint,
                            textDirection: context.languageDirection,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
    );
  }
}

class _LetterCell extends StatelessWidget {
  final String cipher;
  final String? plain;
  final bool clue;
  final bool selected;
  final bool clash;
  final VoidCallback onTap;

  const _LetterCell({
    required this.cipher,
    required this.plain,
    required this.clue,
    required this.selected,
    required this.clash,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final surface = GameSurface.of(context);
    final l = context.l10n;
    final colour = clash
        ? GameColors.danger
        : clue
        ? GameColors.success
        : scheme.onSurface;
    return Semantics(
      label: joinStates(l, [
        l.g99Cipher(cipher),
        plain == null ? l.g99Unknown : l.g99Reads(plain!),
        if (clue) l.g99Clue,
        if (clash) l.g99UsedTwice,
        if (selected) l.commonSelected,
      ]),
      button: !clue,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: motion(context, Motion.instant),
          width: 24,
          margin: const EdgeInsets.symmetric(horizontal: 1),
          padding: const EdgeInsets.symmetric(vertical: 2),
          decoration: BoxDecoration(
            color: selected
                ? scheme.primary.withValues(alpha: 0.3)
                : surface.cell,
            borderRadius: Corners.smAll,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Pop(
                trigger: plain,
                child: Text(
                  plain ?? ' ',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: colour,
                  ),
                ),
              ),
              Container(
                height: 1.5,
                width: 16,
                color: colour.withValues(alpha: 0.5),
              ),
              Text(
                cipher,
                style: TextStyle(
                  fontSize: 11,
                  color: scheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Key extends StatelessWidget {
  final String label;
  final double width;
  final bool inUse;
  final VoidCallback? onTap;

  const _Key({
    required this.label,
    required this.width,
    required this.inUse,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // ComicKey keeps 3 px around its face for the shadow, the same room
    // the old 1.5 px padding each side took. A letter in use is tinted.
    return ComicKey(
      label: label,
      width: width,
      height: 40,
      fontSize: 15,
      fill: inUse ? GameSurface.of(context).highlight : null,
      onTap: onTap,
    );
  }
}
