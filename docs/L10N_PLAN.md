# Localization plan — 69 languages

The first eleven came first (phases L0–L13 below); 58 more followed on
2026-12-26 (last section).

Gamez ships in the same UI languages as Coursor: **en, es, de, fr, it, pt, ru,
ar, hi, id, zh**. The rules that bind every change are in CLAUDE.md
(Localization); this file tracks moving the existing 100 games onto them.

**Status:** done. Every game is in all 11 languages; the guards in `test/l10n` keep it that way.

## Decisions (user, 2026-12-15)

- Same 11 locales as Coursor; device language by default, a Language picker
  in Settings (as Coursor and Thinkletz have).
- Word puzzles: native where feasible. Stroop and Odd One Out native in all
  11. Wordle, Hangman, Word Search, Mini Crossword and Cipher Decoder get word
  content in es, de, fr, it, pt, ru, id; ar, hi, zh play them with English
  words in a translated UI.
- Further updates must keep all locales up to date (CLAUDE.md rule +
  `test/l10n/` guards).

## Phases

| Phase | Scope | Status |
|---|---|---|
| L0 | gen-l10n, 11 ARB files, `context.l10n` (English fallback for bare test apps), `LocaleController` + Settings → Language, script fonts (Nunito for ru, Noto Sans Arabic, Baloo 2 / Mukta, Noto Sans SC) incl. Material text, boards kept LTR in RTL, iOS `CFBundleLocalizations`, Android `localeConfig`, `tool/l10n_add.dart`, guards in `test/l10n/` | done |
| L1 | Home, game card, Settings, Feedback, game shell (restart dialog, how-to-play, win banner), 100 game names + descriptions, 26 categories | done |
| L2 | games 01–10 | done |
| L3 | games 11–20 (UI; word content in L12) | done |
| L4 | games 22–30 (21, Mini Crossword, moves to L12: its clues, puzzles and keyboard are word content) | done |
| L5 | games 31–40 | done |
| L6 | games 41–50 | done |
| L7 | games 51–60 | done |
| L8 | games 61–70 | done |
| L9 | games 71–80 | done |
| L10 | games 81–90 | done |
| L11 | games 91–100 (UI; Stroop / Odd One Out content and all of Cipher in L12) | done |
| L12 | word content: Wordle, Hangman, Word Search, Crossword (UI too), Cipher (7 languages), Odd One Out (11) | done |
| L13 | final pass: `kNotYetLocalized` empty and deleted, screenshots of a few games in ar / de / hi / zh, check_batch | done |

## Per game

1. Find its English: `flutter test test/l10n/hardcoded_strings_test.dart`
   after removing the folder from `kNotYetLocalized` lists every literal.
2. Move each string to keys (`gXX*`, reusing `common*`), with all 11
   translations, through `dart run tool/l10n_add.dart`; `flutter gen-l10n`.
3. `const _rules = GameRules(...)` becomes `GameRules _rules(AppLocalizations l)`
   used as `rules: _rules(context.l10n)`; `logic.dart` sentences become
   enums/data turned into words in the screen.
4. Widget tests find by English text: they keep working (tests pump a bare
   `MaterialApp`, which reads English).
5. `test/l10n/games_in_locales_test.dart` then pumps the game in all 11
   languages with the real fonts (no overflow, no missing font weight).
6. `tool/check_game.sh XX`; at batch end `tool/check_batch.sh` and
   `flutter test test/l10n`; commit `L10n LN: games A–B in 11 languages`.

## Log

- 2026-12-15 L0 + L1: 302 keys × 11 locales. Full suite green (5786 + new
  l10n tests). `integration_test/perf_test.dart` imports the deleted
  `core/app_theme.dart` (since Comic Chaos A4) — pre-existing, untouched.
- 2026-12-15 L2: games 01–10, 197 keys (shared ones as `common*`). Level enums
  lost their English labels (`levelName(l, level)`); Wordle's hard-mode hint is
  a `HardModeHint` (MustPlace / MustContain). Arabic / Hindi / Chinese faces
  added to `kBundledFontWeights` (google_fonts threw for NotoSansArabic-Black).
  GameScaffold keeps the footer controls LTR as well (Wordle's QWERTY was
  mirrored in Arabic). New `games_in_locales_test.dart`; gallery takes
  `GALLERY_LANG`.
- 2026-12-15 L3: games 11–20, 222 keys (palette colour names, Normal, Undo,
  Restart, Next Level/Puzzle … as `common*`; `paletteColorName`). Level enums,
  Battleship's `ShipType` (now an enum), Hangman's topics (`HangmanTopic`) and
  Sokoban's level names (now ids, named by `sokobanLevelName`) carry no
  English. **Bug found and fixed:** without `@` metadata gen-l10n orders a
  method's arguments alphabetically, so `commonCellAt(row, col)` and
  `g09MustPlace(position, letter)` (L2) swapped their values silently.
  `tool/l10n_add.dart` now lists the placeholders of every multi-placeholder
  message in reading order, and `arb_consistency_test` enforces it.
  `context.languageDirection` for text chrome inside an LTR board.
- 2026-12-15 L4: games 22–30, 158 keys (`commonConflict`, `commonDigit`,
  `commonNewBoard`, `commonFilled` …). The KenKen screen takes a nullable
  title and rules so Calcudoku (59) keeps its own until L7. Mini Crossword
  stays on `kNotYetLocalized` until L12.
- 2026-12-15 L5: games 31–40, 227 keys (`commonCpu`, `commonComputerWins`,
  `commonComputerThinking`, `commonDraw`, `commonYourTurnBlack`,
  `commonSelected`, `commonCanMoveHere`, `commonWinningLine`, `commonPuzzle`).
  Difficulty, variant and Nim-rule enums lose their English labels. Logic
  Gates keeps formulas and gate names as notation; its hints are an enum
  and the half adder, majority and random circuits are named per language.
  Chess puzzles drop their stored title and hint: the screen words both from
  the key move's piece and square (checked against all 20 stored titles).
- 2026-12-15 RTL text: Arabic sentences in the board and footer (both laid
  out left to right) took a left-to-right base direction, so a chess square
  or a score swapped places with the words around it. Every word `Text` in
  games 1–40 now sets `textDirection: context.languageDirection`, and
  `games_in_locales_test` fails on any Arabic paragraph laid out left to
  right.
- 2026-12-15 L6: games 41–50, 243 keys. Card games share `cardRankName`,
  `cardSuitName` and `cardName` in `lib/l10n/l10n.dart` (`commonRankAce`…,
  `commonSuitSpades`…, `commonColumnCard`, `commonFoundation`), plus
  `commonNewDeal`, `commonHint`, `commonLeft`, `commonGiven`,
  `commonPlayingLevel` and `commonNotRecordedHint`. Maze directions and
  Shortest Path's algorithm descriptions move from the logic enums to the
  screens; BFS and A* stay as notation. Words in the board and footer of
  games 41–50 set their own direction. Binairo's logic test followed the
  Binary Puzzle `Difficulty`, which lost its English label.
- 2026-12-15 L7: games 51–60, 252 keys. Einstein's Riddle keeps value and
  category ids in its logic; the screen words them. A dealt clue is a
  template per clue kind (`g51ClueSame`, `g51ClueLeftOf`…) filled with a
  noun phrase per value (`g51PBrit` = "the Brit"), written so every
  language can keep both phrases in the nominative. The classic riddle keeps
  its fifteen famous clues as keys of their own. Hidato's screen takes a
  nullable title and rules for Numbrix, as KenKen's does for Calcudoku.
  Six game-50 keys became `common*` (`commonHideMistakes`,
  `commonShowMistakes`, `commonClearEntries`, `commonRevealCell`,
  `commonBreaksRule`, `commonCellsLeftToFill`); new `commonClearCell`,
  `commonPickCellFirst`, `commonRepeated`, `commonNumberButton`,
  `commonNumberCell`. The ARB parity test now also reads arguments inside
  plural branches (`{size}` in `one{{size}×{size}…}`), which it had missed.
- 2026-12-15 L8: games 61–70, 218 keys. New `joinStates(l, parts)` in
  `l10n.dart` builds a screen-reader label from its parts with the
  language's list comma, so a cell reads `commonCellAt` + states without
  English glue. Tangram's puzzles and pieces keep ids in the logic
  (`TangramPuzzle.id`, `TanKind`); the screen names them. Block Puzzle and
  Pentomino keep their notices as functions of the strings, not English
  text. Masyu's unused `Clue.label` went. Promoted to `common*`:
  `commonPlaced`, `commonShaded`, `commonBlank`, `commonWall`,
  `commonPuzzlePrevious`, `commonPuzzleNext`, `commonClearMarks`,
  `commonSatisfied`, `commonCellsLeftToDecide`; new `commonTurn`,
  `commonFlip`, `commonPickPieceFirst`, `commonPieceNoFit`, `commonPiece`,
  `commonInTray`, `commonOnBoardAt`, `commonTurnNumber`,
  `commonPiecesPlaced`.
- 2026-12-15 L9: games 71–80, 154 keys. The shared Sort, Peg and Traffic
  screens take their title and rules from each game's wrapper, which builds
  them from the strings (`static GameRules rules(l)`). `SortLevel` lost its
  English label (the screen names a level from its key: a difficulty or a
  number); `PegBoard.name` became `id` and the peg screen names Hi-Q's
  patterns from it. Colour names in Sort's screen-reader labels use the
  `commonColor*` keys (new Teal, Indigo, Brown, Silver). `g70HintTimeout`
  became `commonHintTimeout`; new `commonLevelNumber`,
  `commonLevelPrevious`, `commonLevelNext`, `commonRestartDeal`,
  `commonPar`, `commonParIs`, `commonPerfectPar`.
- 2026-12-15 L10: games 81–90, 184 keys. The Jigsaw/Arrow/Killer screen
  builds its cage and arrow notes from the strings; `VariantDifficulty`,
  `MapDifficulty` and `EulerDifficulty` lost their English labels and
  summaries (the screens use `levelName` and plural keys for the counts).
  Triples reads a card as `{count} shapes, colour, fill` and names the
  broken features in a list. `g62ClearColours` became `commonClearColours`;
  new `commonRestartPuzzle`, `commonRowNumber`, `commonColorAmber`.
- 2026-12-15 L11: games 91–98 and 100, 223 keys. Sequence Guess keeps
  each rule as a family id plus its numbers (`SequenceCase.args`); the
  screen words all 50 rules (`seqRule`). 24 Game and Target Numbers share
  `commonOp*`, `commonPlace`, `commonUsed`, `commonMadeFrom`. Odd One Out
  keeps its item names and reasons in English until L12 (it stays on
  `kNotYetLocalized`); Stroop's colour words are the `commonColor*` keys.
  Cipher (99) moves wholly to L12 with its proverbs. Promoted to `common*`:
  `commonPicked`, `commonCheck`, `commonDot`; new `commonRound`,
  `commonPoints`, `commonNextRound`, `commonRight`, `commonMinus`,
  `commonLives`, `commonOutOfLives`, `commonRightCount`, `commonNewRun`,
  `commonYourPick`, `commonSecondsCount`.
- 2026-12-15 L12a: Odd One Out, 52 keys. Each language has its own word
  groups (`words.dart`, `kOddWords`): not translations of the English, but
  words of that language, with a word listed in every group it belongs to
  there (es Naranja, fr Mars, ru Уран), so the one-answer check works per
  language; ambiguous words were left out (it Organo, ar أرز). A round
  carries its `OddRule` (kind, number, group) and the screen words it
  (`oddReason`, `oddItem`). A run takes the language's groups and switches
  them when the language changes. A test deals word rounds in all 11.
- 2026-12-15 L12b: Cipher Decoder, 19 keys. `phrases.dart` gives each of
  es/de/fr/it/pt/ru/id its own alphabet (Ñ; ÄÖÜ; 32 Cyrillic letters, Ё as
  Е), keyboard (QWERTY + Ñ, QWERTZ, AZERTY, ЙЦУКЕН) and 22–24 traditional
  proverbs in capitals with accents dropped; ar/hi/zh play the English
  proverbs (their objective says so, and the tips are about English). A
  key is a derangement of the language's alphabet; apostrophes and hyphens
  stay as they are, and words wrap after a hyphen. A language change
  before the first move deals a proverb in the new language. The tips are
  each language's own (frequent letters and short words).
- 2026-12-15 L12c: Hangman and Word Search, no new keys.
  `lib/core/words/native_words.dart` holds 150–185 themed words for each of
  es/de/fr/it/pt/ru/id (Hangman's seven topics; 4–10 letters, accents
  dropped but ñ and ä/ö/ü kept, ß as ss, ё as е) and each language's
  alphabet. Hangman's keyboard is that alphabet (32 keys in Russian) and
  `HangmanTopic` is now `WordTopic`; Word Search hides the same words in
  capitals and fills with the language's letters. Both re-deal when the
  language changes before the first guess or find; ar/hi/zh play English.
- 2026-12-15 L12d: Wordle, no new keys. `languages.dart` gives es/de/fr/it/
  pt/ru/id 110–165 everyday five-letter answers each, the alphabet and the
  usual keyboard (QWERTY + Ñ, QWERTZ + ÜÖÄ, AZERTY, ЙЦУКЕН with Ъ). There is
  no full dictionary for those languages here, so any five letters of the
  alphabet count as a guess (`allowedGuesses` is null); English keeps its
  dictionary. A game not yet begun is re-dealt when the language changes.
- 2026-12-15 L12e: Mini Crossword, 18 keys. es/de/fr/it/pt/ru/id each have
  six puzzles of their own (`puzzles_languages.dart`): a dense 5×5 grid
  needs a far bigger dictionary than ours, so these are lattices (three
  across and three down five-letter words crossing at nine cells), found
  by a solver over each language's everyday words, with no word repeated
  within a language, and clued by hand. ar/hi/zh play the six English grids
  with clues in their own language (their objective says the answers are
  English). The keyboard follows the language (Ñ; ÜÖÄ; AZERTY; ЙЦУКЕН) and
  any letter can be typed. A puzzle not yet begun reopens in a new
  language. The two puzzle files are on the strings guard's allowlist as
  word content. `kNotYetLocalized` now holds only `game_placeholder`.
- 2026-12-15 L13: `lib/games/game_placeholder/` (a "coming soon" screen
  nothing used since all 100 games were built) is deleted, and with it
  `kNotYetLocalized`: the strings guard now allows English only in its
  short list of files, and `games_in_locales_test` opens all 100 games in
  all 11 languages. CLAUDE.md names the word-content files. Spot-checked
  screenshots: Einstein's Riddle (hi), Odd One Out (zh), Stroop (ar), Logic
  Gates (de), and the word games in ru, de, fr, es, ar. Test fonts have no
  fallback, so ♥ (Odd One Out's lives) and chess glyphs draw as boxes in
  the gallery only; devices fall back to a system font. `flutter analyze`
  of the whole project still reports the two errors in
  `integration_test/perf_test.dart` noted under L0.

## 58 more languages (2026-12-26)

Every language of Google Play's list except Azerbaijani (left out: user's
decision), so 69 in all. Armenian is in.

- **Translation:** one Sonnet agent per language wrote all 2,478 strings, the
  Odd One Out words and the crossword clues. A script checked keys,
  placeholders, plural forms, name and colour clashes and lengths. **No native
  speaker has read them.** The agents asked for a look at: game names that were
  coined, chess and card terms, crossword clues, Odd One Out words, sentences
  built around a placeholder (Einstein's Riddle, shape descriptions).
- **Word games:** English words, as in ar / hi / zh; the crossword clues are
  translated (`clues_languages.dart`). Odd One Out and Stroop are native.
- **Fonts:** 19 new ones, bold only. Noto Sans SC (zh, 10.5 MB before), Zen
  Maru Gothic (ja) and Jua (ko) hold only the characters in use: `tool/subset_fonts.py`.
- **Right to left:** he, fa and ur besides ar (`kRightToLeftLanguages`).
- **Capitals and letter spacing** follow the language: `context.capitals`,
  `context.letterSpacing`.
- **Bug fixed:** a phone in a language the app lacks opened it in Arabic, the
  first of the alphabetical list. `preferred-supported-locales` puts English
  first.
- **Not done:** Traditional Chinese, European Portuguese and other regional
  variants; native words for the letter games; store listings that still say
  the app has 11 languages.
