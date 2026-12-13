# Gamez — Production Readiness Plan

Status: **Phase 1 complete · Phase 2 in progress (88/100 games migrated)**
Last updated: 2026-08-04

This document is the working plan for taking Gamez from "100 games that run" to
"100 games shipped." It is meant to be edited as phases complete — each phase has
an explicit exit criterion, and no phase starts before the previous one is green.

---

## 1. Baseline (measured 2026-08-02)

Facts established by inspecting the repo at `b0b6a1c`, not estimates:

| Signal | Value | Command |
|---|---|---|
| Games implemented | 100 | `ls lib/games` |
| Tests passing | 1441 (100 smoke + 1340 logic + 1 widget) | `flutter test` |
| Analyzer issues | 26 — **all in `test/`, none in `lib/`** | `flutter analyze` |
| Logic tests importing real app code | **0 of 100** | `grep -l "package:gamez" test/logic/*.dart` |
| Games with no `Random` (identical every launch) | **39 of 100** | see §2.2 |
| Hardcoded hex color literals in game files | 243 | `grep -o "Color(0x[0-9A-Fa-f]*)" lib/games/*/game_screen.dart` |
| `Colors.*` references in game files | 423 | `grep -o "Colors\.[a-z]*" lib/games/*/game_screen.dart` |
| Games using `AnimationController` | **0** | `grep -l AnimationController lib/games/*/game_screen.dart` |
| Games using `HapticFeedback` | **0** | `grep -l HapticFeedback lib/games/*/game_screen.dart` |
| Games with any animation at all | 14 | `grep -l "AnimatedContainer\|Tween"` |
| Games with a how-to-play dialog | 20 | `grep -l "showDialog\|AlertDialog"` |
| Games with undo | 3 | `grep -il undo` |
| Games with difficulty selection | 2 | `grep -il difficulty` |
| Theme size | 18 lines | `lib/core/app_theme.dart` |

The app is functionally complete. Everything below is about correctness
confidence, replay value, and perceived quality.

---

## 2. The five problems

### 2.1 The test suite does not test the app — CRITICAL

All 100 files in `test/logic/` re-implement the game logic inside the test file.
`test/logic/game_01_logic_test.dart:2` states it outright:

> "Logic is re-implemented here since it lives inside a private State class."

So 1340 of the 1441 passing tests exercise a **copy** of the logic. The copy and
the shipped code can diverge arbitrarily without a single test failing. Real
coverage of game logic is approximately **0%**, and a green suite currently
provides no regression safety for any refactor.

Root cause is architectural, not sloppiness: every game keeps its logic in a
private `_GameScreenState`, which is unreachable from a test by construction.
Fixing the architecture is what makes real tests possible, so §3.2 must precede
any large-scale refactor.

### 2.2 39 of 100 games are identical on every launch

These games contain no `Random` and ship a single hardcoded puzzle. Example —
`lib/games/game_24_hitori/game_screen.dart:16-27` defines one 4×4 grid with the
answer as a `const Set` directly beneath it. Once solved, the game is finished
forever.

Affected: 05, 07, 13, 14, 21, 23, 24, 25, 26, 27, 28, 29, 30, 31, 33, 35, 36, 38,
39, 46, 49, 51, 70, 74, 75, 76, 77, 78, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 100.

(Some of these are legitimately static — Tic-Tac-Toe and Reversi are opponent
games, not puzzles. The list is triaged in Phase 4, not applied blindly.)

### 2.3 There is no design system

`app_theme.dart` is 18 lines: a seed color and a card radius. Everything else is
decided locally by each game, producing 243 hex literals and 423 `Colors.*` uses.
2048 uses `Color(0xFFBBADA0)` for its score box; Lights Out uses
`Colors.green.shade200` for its win banner. Each game reinvents the score
display, the win banner, and the palette. This visual incoherence is the
strongest "generated" tell in the product.

### 2.4 No game feel

Zero games use `AnimationController`, haptics, or sound. Tiles teleport between
grid cells instead of sliding. This is the largest gap between "works" and "feels
professional," and it is mostly fixable in a shared layer rather than per game.

### 2.5 Inconsistent affordances

Only 20/100 explain their rules, 3/100 offer undo, 2/100 offer difficulty. A user
opening an unfamiliar puzzle (Mochikoro, Shakashaka) has no way to learn it
in-app.

---

## 3. Phases

Each phase ends with `flutter analyze` clean and `flutter test` green. Work
happens on a branch; batches are verified incrementally, never only at the end.

### Phase 1 — Design foundation
**Goal:** one source of visual truth, so games stop inventing their own.

- `lib/core/design/tokens.dart` — semantic color roles, spacing scale,
  radii, elevation, durations/curves.
- `lib/core/design/typography.dart` — type ramp.
- `lib/core/design/widgets/` — the shared kit:
  - `GameScaffold` — app bar, help affordance, restart, consistent padding/safe area
  - `ScorePill` — the "Score / Best" pair every game needs
  - `WinBanner` — success + new-record state
  - `HowToPlaySheet` — rules, driven by registry metadata
  - `GameBoard` — square board with correct sizing/insets
- Rewrite `app_theme.dart` on top of the tokens. Light + dark.
- Widget tests for each kit component.

**Exit:** kit exists and is tested; no game changed yet.

### Phase 2 — Extract logic, make tests real
**Goal:** convert ~0% effective coverage into genuine coverage.

Per game, in registry order:
1. Move rules out of `_GameScreenState` into a pure `logic.dart` beside
   `game_screen.dart` — no Flutter imports, deterministic, `Random` injectable.
2. `game_screen.dart` becomes presentation calling that module.
3. Rewrite `test/logic/game_XX_logic_test.dart` to `import 'package:gamez/...'`
   and **delete the duplicated implementation**.

Guardrail: add a CI check asserting every file in `test/logic/` imports
`package:gamez` — this failure mode must never silently return.

**Exit:** 100/100 logic tests import real code; suite green; coverage measured
and recorded here.

### Phase 3 — Game feel
- Shared animation helpers (slide, merge/pop, flip, shake-on-invalid).
- `HapticFeedback` on meaningful events, centralized and user-disableable.
- Win celebration.
- Respect `MediaQuery.disableAnimations` for accessibility.

**Exit:** interactions animate; no dropped frames in profile mode on the heavy
boards (Tetris, Snake, Mahjong).

### Phase 4 — Content and replay value
- Triage the 39 static games: generator, curated level set, or legitimately static.
- Write seeded generators (seed = testable + daily-puzzle capable).
- Every generator has a test asserting output is solvable and well-formed.
- Difficulty tiers where meaningful.

**Exit:** no puzzle game is identical twice; generators tested for solvability.

### Phase 5 — Per-game polish, 1→100
Fixed checklist per game: design kit applied; how-to-play; undo where meaningful;
difficulty where meaningful; win/lose/empty states; semantic labels for screen
readers; no overflow at 320px width; persistence verified.

**Exit:** all 100 pass the checklist.

### Phase 6 — Release readiness
Real `README.md` (currently Flutter boilerplate), app icons, splash, store
metadata, license/attribution audit, release build verified on iOS + Android.

---

## 4. Sequencing decision

Phases 1 and 2 will be proven on **games 01–10 first**, then reviewed before the
pattern is applied to the remaining 90. Rationale: if the visual language or the
logic-extraction shape is wrong, discovering that after 100 conversions is
expensive rework.

## 5. Risks

- **Phase 2 is the bulk of the effort** — it touches all 100 games and all 100
  test files. It is also the prerequisite for everything else being safe, because
  today's green suite would not catch a regression introduced by a refactor.
- **Refactoring without a net.** Until a game's logic is extracted and truly
  tested, changes to it are verified only by a smoke test that checks a Scaffold
  renders. Extract before restyling, per game.
- **Static-game triage is a judgment call**, not mechanical — opponent games and
  curated-level games are legitimately non-random and must not be forced into
  generators.

---

## 6. Progress log

| Phase | Status | Notes |
|---|---|---|
| 1 — Design foundation | **Complete** | See §7. |
| 2 — Logic extraction | **88/100 migrated** | Games 01–88 done. See §8. |
| 3 — Game feel | Not started | — |
| 4 — Content | Not started | — |
| 5 — Polish 1→100 | Not started | — |
| 6 — Release | Not started | — |

---

## 7. Phase 1 outcome (completed 2026-08-02)

Delivered on branch `production-readiness`:

- `lib/core/design/tokens.dart` — spacing, radii, motion, elevation, semantic
  game colors, and `GameSurface` for brightness-resolved board colors.
- `lib/core/design/typography.dart` — type ramp plus `AppTypography.numeric`,
  which uses tabular figures so scores don't jitter as digits change.
- `lib/core/design/widgets/` — `GameScaffold`, `GameBoard`, `BoardCell`,
  `ScorePill`, `ScoreBar`, `WinBanner`, `HowToPlaySheet`/`GameRules`.
- `lib/core/design/design.dart` — barrel; games import this one file.
- `app_theme.dart` rewritten on the tokens: 18 lines → a full themed system,
  with light and dark built from one function so they cannot drift structurally.
- `main.dart` now supplies both themes. `themeMode` stays `dark` — light mode is
  built and tested, but changing the default look is a product decision.

Verification:

| Metric | Before | After |
|---|---|---|
| Tests passing | 1441 | 1494 (+53 design tests, 1 skipped guardrail) |
| Analyzer issues | 26 | **0** |

Also fixed along the way:

- **Stale test asset blocking all interaction tests.** `tester.tap()` on any
  Material button threw `Unsupported runtime stages format version` from a stale
  `build/unit_test_assets/shaders/ink_sparkle.frag`. Reproduced with a bare
  `FilledButton` and no project code, confirming it was a toolchain artifact
  rather than a code defect. Removing `build/unit_test_assets/` fixed it. The
  old suite never caught this because it never tapped anything — it would have
  blocked every interaction test in Phases 2–5.
- Cleared all 26 pre-existing analyzer issues in `test/` (`dart fix` plus five
  unused constants).
- Added `test/logic_tests_import_real_code_test.dart` — the §2.1 guardrail.
  Currently skipped; Phase 2 un-skips it as games migrate, and it then fails
  permanently if any logic test stops importing real code.

No game screens were modified in this phase.

---

## 8. Phase 2 progress

Migration pattern, established on games 01 and 02:

1. **Extract** rules into `lib/games/game_XX_<slug>/logic.dart` — a pure class,
   no Flutter imports, `Random` injectable so play is deterministic under test.
2. **Rewrite** `test/logic/game_XX_logic_test.dart` to import that module and
   delete the duplicated implementation.
3. **Rebuild** `game_screen.dart` on the design system as presentation only.
4. **Add** `test/widgets/game_XX_screen_test.dart` covering screen-to-logic
   wiring, small-screen layout, and disposal during async load.
5. **Remove** the file from `kPendingExtraction` in the guardrail.
6. **Verify** `flutter analyze` clean and `flutter test` green, then commit.

Per-game results so far:

| Game | Logic tests before → after | Widget tests | Defects found |
|---|---|---|---|
| 01 — 2048 | 11 (copy) → 35 (real) | 8 | Missing bundled font; board vertical alignment |
| 02 — Sudoku | 12 (copy) → 35 (real) | 10 | Generator allowed ambiguous puzzles; number pad appeared disabled on open |
| 03 — Minesweeper | 9 (copy) → 36 (real) | 11 | First-tap safety only covered the tapped cell; recursive flood fill could overflow the stack; board divided full width by columns ignoring its own padding, clipping the last column |
| 04 — Snake | 13 (copy) → 33 (real) | 10 | Following your own tail was wrongly fatal; fast input could reverse the snake into itself; food placement retried randomly and degraded as the board filled |
| 05 — Tetris | 15 (copy) → 47 (real) | 13 | Seven-bag shuffled without a Random (unreproducible); keyboard-only, so unplayable on a phone; fourth score pill clipped off-screen |
| 06 — 15 Puzzle | 8 (copy) → 34 (real) | 10 | Could deal an already-solved board; movable tiles indistinguishable (alpha-only difference) |
| 07 — Connect Four | 10 (copy) → 34 (real) | 10 | AI looked one move ahead, so it walked into any two-move trap; replaced with alpha-beta minimax at three depths |
| 08 — Nonogram | 11 (copy) → 39 (real) | 13 | Generator never checked uniqueness, so puzzles often required guessing; clue gutter layout overflowed by 16px |
| 09 — Wordle | 8 (copy) → 39 (real) | 13 | 773-word list vs the 2000+ the spec requires; single list meant valid words were rejected as guesses |
| 10 — Lights Out | 8 (copy) → 29 (real) | 11 | No solver, so no hints were possible; added GF(2) Gaussian elimination |

| 11 — Mastermind | 9 (copy) → 44 (real) | 13 | No difficulty or hint; `Feedback` collided with Flutter's own class |
| 12 — Flood Fill | 10 (copy) → 30 (real) | 12 | Shipped 12×12 against the documented 14×14; could deal a board already a quarter claimed; restart silently dropped the chosen difficulty |
| 13 — Flow Free | 12 (copy) → 32 (real) | 12 | Four hardcoded layouts replaced with a generator; no drag-to-draw, which is how the game is actually played |
| 14 — Sokoban | 11 (copy) → 38 (real) | 13 | **Two hand-authored levels were unsolvable** (caught by a BFS solvability test); `isSolved` was vacuously true on a goal-less board, freezing all input; 4 levels vs the 10+ the spec requires; no undo |
| 15 — Pipes | 18 (copy) → 35 (real) | 12 | `LateInitializationError` on construction; solving via hints never saved the best score; generator laid one path and filled the rest with decorative tiles connected to nothing |
| 16 — Simon Says | 13 (copy) → 28 (real) | 16 | A pending "next round" timer could resurrect a lost game; playback had no cancellation token, so restarting mid-sequence lit pads on the new game; game over was a dialog covering the board |
| 17 — Memory Match | 9 (copy) → 32 (real) | 19 | No timer at all despite the spec asking for one; one fixed 4×4 board vs "4×4 or 4×5"; a late mismatch timer could flip cards back after a restart had dealt a new board |
| 18 — Battleship | 10 (copy) → 36 (real) | 17 | **AI shot selection was a `do/while` retry that never terminates once the board fills** — a long game could hang the app; ship placement had the same shape; no sunk-vs-hit feedback |
| 19 — Hangman | 9 (copy) → 41 (real) | 20 | Losing never revealed the answer; keyboard gave no correct/wrong feedback; 30 words of pure programming jargon → 402 everyday words in 7 categories |
| 20 — Word Search | 10 (copy) → 39 (real) | 17 | **Word placement could fail silently, leaving an unfindable word on the list**; 10×10 vs the documented 12×12; 8 words vs 10; only 2 of 8 directions used; 20 Flutter API terms → 172 everyday words |
| 21 — Mini Crossword | 12 (copy) → 43 (real) | 20 | **The shipped puzzle was unsolvable**: row 4 read `EBERB`, four of five down answers were nonsense (`INLBE`, `GLOEL`, `EEORA`, `RTMBY`), and no down clues existed at all; keyboard overflowed 42px at 320px width; no check or reveal |
| 22 — 8 Puzzle | 9 (copy) → 22 (real) | 15 | No BFS-optimal count despite the spec asking for one; shuffle of 200 random slides could land on/near solved; win dialog covered the board |
| 23 — Kakuro | 12 (copy) → 34 (real) | 17 | Shipped **one 4-square puzzle**; clue sums drawn on the wrong sides of the diagonal (across bottom-left, down top-right — reverse of every printed Kakuro); digit pad overflowed a narrow phone; no conflict feedback |
| 24 — Hitori | 10 (copy) → 35 (real) | 19 | **The board had 3 legal solutions and the game accepted only the one hardcoded beneath it** — a player could deduce a valid answer and be told they were wrong; no generator at all |
| 25 — Nurikabe | 11 (copy) → 31 (real) | 18 | **The stored answer was itself illegal** — its sea was split into two regions (8 of 15 cells reachable), so the board could not be finished correctly; the file documented "sea must be connected, no 2×2" in a comment above code that checked neither |
| 26 — Slitherlink | 10 (copy) → 38 (real) | 20 | **The stored answer was not a loop** — it broke 7 of 8 clues and left 12 dots with one or three lines; no rule was validated at all |
| 27 — Akari | 9 (copy) → 38 (real) | 19 | **The stored answer had four pairs of bulbs shining on each other** — the core rule; the on-screen instructions never mentioned it either |
| 28 — Tents | 11 (copy) → 40 (real) | 20 | **Valid and uniquely solvable** — the only correct shipped puzzle in this batch; defects were the hardcoded board and stored-answer win check |
| 29 — Picross Slice | 9 (copy) → 33 (real) | 17 | **All three strips had 3 answers each**; independent 5-cell strips cannot be a puzzle (only 6 of 32 fillings are pinned by their own clues), so they are now rows/columns of one shared grid |
| 30 — KenKen | 12 (copy) → 44 (real) | 19 | **The board had two solutions and accepted only one** |
| 31 — Alphametics | copy → 38 (real) | 20 | See commit `00851fb` |
| 32 — Magic Square | copy → 38 (real) | 18 | See commit `230e312` |
| 33 — Logic Gates | copy → 37 (real) | 20 | **The circuit menu rendered 40px below the fold on a 320×568 phone** — the last levels could not be tapped |
| 34 — Nim | copy → 31 (real) | 16 | **Two inverted parity rules in the misère endgame**: `isWinningPosition` wrong on 7 positions, `bestMove` failed 48 of 187 winning positions |
| 35 — Dots & Boxes | copy → 27 (real) | 18 | **The AI took the first free edge in scan order when it could not close a box**, handing over chains; a tap anywhere in a box always drew some edge |
| 36 — Tic-Tac-Toe | copy → 31 (real) | 16 | Minimax **scored without depth**, so it had no reason to take a win now over a win later; the 5×5 Gomoku variant the spec asks for was missing entirely |
| 37 — Gomoku | 6 (copy) → 40 (real) | 17 | **The AI opened at (0,0)** — every cell of an empty board scored 0, so a 225-way tie resolved to scan order and it played the corner; run scoring never checked whether a run still had room to reach five, so a wall-to-wall dead four scored the same as a live one; no difficulty setting and no undo |
| 38 — Reversi | 6 (copy) → 38 (real) | 16 | **Leaving the screen mid-think threw `setState() called after dispose()`** — no `dispose`, no `mounted` guard, and a 400ms `Future.delayed` calling `setState`; the AI took the first corner in scan order and otherwise maximised immediate flips, which is the classic Reversi beginner error; no difficulty setting |
| 39 — Chess Puzzles | 8 (copy) → 47 (real) | 20 | **Four of the five shipped puzzles were unsolvable.** Three stored answers were not legal moves — `a1h1` targeted the square holding White's own king, `g1a7` named a square the queen could not reach, `a2h8` is not a bishop move — and the fourth was legal but gave no check. Every one was titled "Mate in 1". Two of the five had code comments admitting it (`simplified — just check the move matches`, `a2h8 doesn't exist; will treat as a3->h8`). The spec asks for 20 puzzles and mate-in-2; there were 5 and none. The nav arrows also rendered 400px below the fold |
| 40 — Checkers | 9 (copy) → 44 (real) | 18 | **Mandatory capture was not enforced for the player** — `_allMoves` filtered globally but the UI highlighted via `_movesFor(r,c)`, so tapping a non-capturing piece still offered quiet moves, despite the file header claiming "Mandatory captures". **No multi-jump chaining**: the turn ended after one hop, so the second jump of a double capture could never be played. No draw rule, so all-king endgames never terminated. AI was uniform random with no seed |
| 41 — Mahjong Solitaire | 7 (copy) → 40 (real) | 17 | **475 of 500 deals were unwinnable**, stranding a median of 58 of the 64 tiles; the worst stalled with all 64 still on the board. Tiles were dealt by `shuffle()` with no solvability check. Also a flat 8×8 grid where the spec asks for the stacked classic turtle — only 16 tiles were ever free (two per row), and there were 64 tiles rather than 144 |
| 42 — Klondike Solitaire | 6 (copy) → 55 (real) | 19 | **Any pile moved as a unit.** `_moveSelectedToTableau` validated only `movingCards.first`, so a column like 7♥-2♣-Q♦ dropped onto an 8♠ whole — the central tableau rule, and without it a player can relocate anything at will. Tapping a face-down card also turned it up, revealing a column for free |
| 43 — FreeCell | 5 (copy) → 53 (real) | 20 | **The supermove was missing entirely** — the game moved exactly one card whatever the board looked like. FreeCell's defining rule is that `(free cells + 1) × 2^(empty columns)` cards move at once; measured across 300 opening layouts, 25 legal two-card moves existed and every one was refused. No auto-play, and any card could be picked up regardless of the run beneath it |
| 44 — Spider Solitaire | 15 (copy) → 68 (real) | 24 | **There was no tableau rule at all** — `_tryMove` checked only that source and destination differed, so a King landed on an Ace. Measured across every rank pair, all 169 were accepted where 12 are legal. Also: dealt onto empty columns (standard Spider forbids it, and it spends the most valuable thing on the board), checked for a win only inside a move so a deal completing the eighth run left the game silently unfinished, no undo, no dead-board detection, no seedable `Random`, and persisted to `game_44_wins` rather than the specified `game_44_bestscore` |
| 45 — Mancala | 12 (copy) → 48 (real) | 24 | The sowing was actually correct — capture, free turn and the end-of-game sweep all worked. **The opponent was the defect**: its capture simulation copied the board and then never sowed into the copy, so `sim[idx] == 0` was true for any pit that merely started empty. Measured over 3751 opponent moves, 2857 of its "capture" choices gained one stone or fewer. Fixing only the simulation changed nothing measurable (90.3% → 89.3% against random) because the extra-turn rule fires first and was carrying it, so the opponent was rebuilt on negamax with alpha-beta. Also: no difficulty setting, no seedable `Random`, a `Future.delayed` opponent with no `dispose` or `mounted` guard, and the key `game_45_wins` rather than the specified `game_45_bestscore` |
| 46 — Towers of Hanoi | 14 (copy) → 43 (real) | 24 | **The move rule was correct** — all 30 disc pairs judged right, and across 137 observed wins the target peg was never out of order, so it was left alone. The defects were around it. **One best-score key for every disc count**: solving 3 discs in 7 moves set a record a perfect 6-disc game (optimum 63) could never beat, and the board showed "Best: 7" while playing it. Only peg C counted as solved, so finishing on peg B — a legitimate solution — was ignored. No undo, no hint, and the key `game_46_best` rather than the specified `game_46_bestscore`. The new solver is checked against breadth-first search over every reachable position (345 across 3–5 discs, 0 mismatches); a first heuristic that aimed at whichever peg held the most discs was measurably wrong, choosing the slower target for 9 of 25 three-disc positions |
| 47 — Maze | 15 (copy) → 43 (real) | 24 | **The generator was correct** — measured over 600 mazes across three sizes it produced a perfect maze every time: fully connected, exactly n²-1 passages, goal always reachable. I predicted a defect there and was wrong. The real bug was in the painter: `shouldRepaint` compared player position, size and won state but nothing tracking the maze, so generating a new maze of the same size — player back at the start, steps back to zero — compared equal on every field and never redrew. Comparing the game object does not fix it either, since the maze is regenerated in place and its identity never changes; a generation counter does. Also: **no BFS solve or hint at all** despite the spec asking for one, recursive carving that would overflow at larger sizes (200 frames deep at 19×19), no swipe input, and a best-score key that used a different shape for size 15 than for the others |
| 48 — Shortest Path | 16 (copy) → 35 (real) | 24 | **Both algorithms were correct** — over 300 random grids BFS and A* agreed on path length every time, and A* expanded fewer cells in every solvable grid (89 vs 148 on average). The defect was the grid they ran on: walls were scattered at 30% density with no connectivity check, and **53% of grids had no route at all**. Measured across densities on 500 grids each, 10% leaves 98% solvable and 30% leaves 47%; rather than tune the number, walls are now placed one at a time and taken back if they cut the last route, giving 0/300 unsolvable. Also: no way to compare the two algorithms on one grid — the entire educational point — a "paths found" counter that incremented per search rather than per puzzle, and the key `game_48_solved` rather than the specified `game_48_bestscore`. The animation test was initially hollow (it checked the frame before any timer fired, so it passed against an instant reveal) and was fixed to check a mid-search frame |
| 49 — Bridges | 18 (copy) → 53 (real) | 22 | **All three shipped puzzles were unsolvable.** They were hardcoded under a comment reading "Each puzzle is a valid Hashiwokakero configuration"; an exhaustive search found zero solutions for every one, so the game could not be completed at any difficulty, ever. The solver was sanity-checked on six puzzles with known answers before the claim was trusted. Puzzles are now grown from a solution outwards and rejected unless they have exactly one answer — 0 bad puzzles across all difficulties. The uniqueness check needed a step budget: unbounded, one hard layout in five took **35 seconds**, and the cap brought the worst case to 227ms. Also: no generator at all (three fixed puzzles), and the key `game_49_wins` rather than the specified `game_49_bestscore`. Two of my own widget tests were passing for the wrong reason — `tester.tap` on a `SegmentedButton` hits the control rather than a segment and changed nothing |
| 50 — Binary Puzzle | 17 (copy) → 41 (real) | 22 | **Puzzles were not uniquely solvable.** The generator blanked 40% of a solved grid at random with no check; measured over 40 puzzles per size, 25% of the 6×6 boards and 35% of the 8×8 boards had more than one answer, which turns a deduction puzzle into guessing. Clues are now dug out one at a time with a uniqueness check after each removal — 0 ambiguous puzzles at any size. **The fallback board was a checkerboard**, whose alternating rows all repeat, so the board handed out when generation failed broke the very rule the player is asked to satisfy. Getting the timing right took three measured passes: the naive dig took **81 seconds** on one 10×10 board, a step budget brought it to 9.5s, a clue floor to 12s worst case, and a wall-clock budget to 540ms. Also: no hint, no way to hide mistakes, and the key `game_50_wins` rather than the specified `game_50_bestscore` |
| 51 — Einstein's Riddle | 15 (copy) → 45 (real) | 22 | **The stored answer violated ten of the fifteen clues it shipped with.** The game kept a hardcoded answer table next to the classic zebra-puzzle clues and compared the player's grid against it, so anyone who reasoned correctly was told they were wrong; the only way to win was to stumble onto the table by cycling cells. An independent solver confirms the clues admit exactly one arrangement, and it is not the one that was stored — the two differ in 13 of 25 cells. The comment block above the table also contradicted the table itself. The answer is now derived from the clues at construction, and a riddle whose clues do not pin down exactly one arrangement throws rather than being offered. The copy-test duplicated the wrong table, so it validated the bug. Also: no way to see clues while filling the grid (a full-screen toggle), 9pt cell text, no check-my-work, no hint, and the key `game_51_wins` rather than the specified `game_51_bestscore` |
| 52 — Star Battle | 19 (copy) → 40 (real) | 23 | **38 of 40 puzzles were unsolvable under their own rules.** Regions were seeded from eight of the sixteen star cells and grown outwards, so a region ended up holding one to five stars instead of two — and the game's stored solution broke the 2-per-region rule in the same 38 puzzles. Its win check compared the board to that stored arrangement rather than to the rules, so it rewarded the broken layout and refused a player who followed the rules as written. Regions are now grown one blob per star and merged only with touching neighbours, then checked for quota, connectivity and uniqueness before the puzzle is offered. Three of my own generator designs failed measurably before this one worked: seeding a region with two distant stars left disconnected blobs (**all 400 attempts** failed connectivity), 1-star-per-line boards were never unique (300 tries, 5 successes), and 10×10 failed 16 times in 20 even with an eight-second budget. Sizes are 8×8 and 9×9 — two stars per line is *impossible* below 8×8, checked exhaustively. Also the key `game_52_wins` rather than `game_52_bestscore` |
| 53 — Thermometers | 12 (copy) → 46 (real) | 23 | **38 of 40 puzzles had a diagonal thermometer**, which is not this puzzle — a diagonal tube touches a different row and column at every cell, so the clues stop constraining anything. The generator also placed at most eight tubes wherever they fit, leaving **27 of 49 cells empty** on average, and its win check compared the board to a stored arrangement rather than to the clues: in all four ambiguous puzzles measured, a valid answer existed that the game refused. Tubes are now straight, the grid is fully tiled, and the puzzle is checked for a unique answer. Getting the cost right took two measured passes: my first version **hung for 190 seconds** on an 8×8 because the wall-clock budget was only checked between attempts while a single search never returned; a step cap bounded it but then exhausted 60 of 60 searches in 5ms, learning nothing; ordering thermometers so rows finish early cut exhaustion to 2 of 60 and brought 8×8 generation to 472ms. Also the key `game_53_wins` rather than `game_53_bestscore` |
| 54 — Binairo | 14 (copy) → 27 (real) | 26 | Binairo is Takuzu — **the same puzzle as game 50**, with the same rules and the same three sizes. The rules, generator and solver are now reused from `BinaryPuzzleGame` rather than written a second time; a second copy of the rules is exactly the drift this migration removes. The spec asks for a *daily seed*, which the shipped code did not have at all — `Random()` with no argument, so "daily" existed only in the plan. It also blanked **55% of cells** with no uniqueness check (game 50 blanked 40% and was already ambiguous a third of the time): measured, **73% of its 6×6 boards and 78% of its 8×8 boards had more than one answer**, and its fallback board was all zeros — identical rows, no balance, a run of three in every line. Dailies are now derived from the UTC date through a mixed seed (so consecutive days do not share a board, 0 collisions in 30), a solved daily is remembered and cannot be reshuffled, and practice keeps its own per-size bests. Also the key `game_54_wins` rather than `game_54_bestscore` |
| 55 — Skyscrapers | 13 (copy) → 45 (real) | 26 | **The healthiest game in this batch.** Its clues were derived from the solution so they were always consistent, and 39 of 40 puzzles came out uniquely solvable — I predicted a clue-consistency defect and was wrong. Two real faults: it masked 60% of cells with no check, shipping the one ambiguous puzzle in forty, and its win check compared the board to the stored grid rather than to the clues — in **both** ambiguous puzzles measured a valid answer was refused. Clues are now dug out one at a time with a uniqueness check (0 ambiguous at any size), and a win is judged by the clues. The distinguishing test needed a genuinely ambiguous board: enumerating all 576 4×4 Latin squares and grouping by clue signature found **66 pairs sharing all sixteen clues**. Also: no best-score tracking at all (only a win counter), no conflict highlighting, no hint, and the key `game_55_wins` rather than `game_55_bestscore` |
| 56 — Futoshiki | 13 (copy) → 48 (real) | 27 | The inequalities were consistent (read off the solution) but far too few — **15-17% of the possible signs**, which leaves the grid wide open. Measured over 80 puzzles, **44 were ambiguous**, some with five or more answers, and the win check compared the board to the stored grid: in **every one** of those 44 a player could solve correctly and be told they were wrong. Signs and given cells are now thinned while the answer stays unique — 0 ambiguous at any size, and all 90 surviving signs are load-bearing (removing any one admits a second answer). **My own first generator was worse than the original**: thinning signs before cells left *zero* inequalities, because the given cells alone pinned the grid down so every sign looked removable — a plain Latin square, not Futoshiki. Thinning cells first gives 3-12 signs carrying the puzzle with only 2-4 given digits. Also: no best-score tracking, no conflict highlighting, no hint, and the key `game_56_wins` rather than `game_56_bestscore` |
| 57 — Hidato | 11 (copy) → 48 (real) | 27 | **No generated path ever covered the grid.** The path was a greedy random walk that stopped wherever it got stuck: over 200 attempts on a 6×6, **zero** covered all 36 cells — the median reached 21, leaving 15 dead holes, and the worst left 31. On top of that it revealed a flat 40% with no uniqueness check, so **33 of 40 puzzles had more than one answer**, while the win check compared the board to the stored path and refused any other. Paths are now built with Warnsdorff's rule plus backtracking (every path full and valid at every size), and clues are removed one at a time while the chain stays unique. A step cap on the solver took the worst 7×7 generation from **5.8 seconds to 45ms**. Verifying the path fix needed care: removing only the backtracking changed nothing, because the heuristic alone finds full tours — reverting to the actual shipped algorithm (random walk, no heuristic) fails **42 tests**. Also the key `game_57_wins` rather than `game_57_bestscore` |
| 58 — Numbrix | 12 (copy) → 21 (real) | 16 | Numbrix is Hidato with diagonals disallowed, so game 57's engine and screen are **reused with a movement parameter** rather than copied. The shipped version had the same broken path generator, and orthogonal movement made it worse: a greedy walk covered a 5×5 **once in 200 attempts**, median 16 of 25 cells, nine dead holes. Its uniqueness was better than Hidato's (38 of 40 — four directions constrain a chain far more than eight) but its win check still compared to the stored path and refused the other two. Reuse surfaced a problem my Hidato generator could not have: a rook path alternates cell colours like a chessboard, so on an **odd** grid it must begin *and* end on the majority colour — **12 of 25 starts on a 5×5 are provably impossible**, and the exhaustive search explored the whole space before giving up on each, which hung generation indefinitely. Restricting starts to the right parity brought it to 43ms. Reverting that restriction still hangs past 300s, which is how the fix is verified. Also the key `game_58_wins` rather than `game_58_bestscore` |
| 59 — Calcudoku | 14 (copy) → 18 (real) | 11 | Calcudoku is KenKen — the shipped file said so in its own comment ("KenKen lite") and then reimplemented all 381 lines. Game 30's engine and screen are now **reused with a label formatter**, which is the "slight visual differentiation" the spec asks for: KenKen writes `12+`, Calcudoku `+12`. The duplicate implementation had two measured defects game 30's engine already handles: no uniqueness check at all (**~25% of puzzles ambiguous**, some with three answers) and nearly half its cages single cells. I first reported game 30 as sharing the ambiguity defect and was wrong — it checks uniqueness in `_tryGenerate` and measures 0 of 60 ambiguous; the correction is recorded rather than quietly dropped. The single-cell rate *was* a shared defect: ~47% of cages in both, handing over 25-31% of the grid and one board 56%. Rationing them in the shared engine improves both games — giveaway share now 16-19%, worst case 37%. Also the key `game_59_wins` rather than `game_59_bestscore` |
| 60 — Suguru | 13 (copy) → 51 (real) | 32 | **The most broken game found so far: it was unplayable and announced a win on load.** `_buildSolution` called a backtracking fill and **ignored the return value**. The fill failed on **100 of 100 boards**, so the solution grid stayed entirely zero — 36 empty cells of 36, every board. Two things followed. Clues were read off that grid, so **the board showed no clues at all**. And `_checkWin` compared the player's board against it cell by cell, so it was satisfied the moment the board was empty: **the game declared a win before any play**. The cause was region shape — leftovers were swept up as regions of their own, giving **19% of regions a single cell**. A one-cell region must hold 1, and the no-touching rule then bars 1 from all eight neighbours; enough of those and no grid is fillable. The carver now guarantees sizes 2–5 and rejects an attempt it cannot complete, the fill's failure is checked, and the win is judged by the rules rather than by comparison (guarded by a board with two valid fillings — the only test that tells those apart). **Four optimisations failed before anything was measured**, and all four aimed at the solver: caching region membership out of the innermost loop was the real win (172s worst board → 209ms, 18x), while tightening the solver's step cap made it *worse* (exhausted checks read as "not unique", so the dig re-tested cells; 4 of 30 hard boards then failed outright) and digging region-by-region took the worst board 3.8s → 6.0s. Profiling showed a single uniqueness check runs in **1.2ms** — 49 of them is 60ms, not seconds — so the cost was the carve/fill retry loop, where a 200k step cap let each of ~180 hopeless layouts burn its full budget. Cutting that to 4000 steps plus most-constrained-cell-first ordering fixed it. Also: generation went from fixed 6×6 with no difficulty choice to a 5/6/7 ladder; a clue floor stops a dig that uniqueness alone took to **1 clue on a 5×5**; `fromRegions` crashed with a range error on ragged input and generated a whole board it threw away; and the key was `game_60_wins` rather than `game_60_bestscore` |
| 61 — Galaxies | 13 (copy) → 49 (real) | 30 | Two defects the player hits at once. **17 of 20 boards had more than one valid solution**, and `_checkWin` compared the board against the single stored arrangement — on one board a correct answer differing in 4 of 36 cells was refused outright. And a tap cycled one cell through *every* galaxy on the board, so a solve measured a **median of 142 taps and up to 240** on a 36-cell grid; boards also averaged 10 galaxies of ~3.5 cells, a colouring chore rather than a deduction. Two things that looked wrong measured **fine** and were dropped rather than dressed up as fixes: its nearest-dot fallback never fired (0 cells of 3600) and all 100 sampled solutions were genuinely 180°-symmetric. **Four generator constructions were measured before one worked.** Growing regions from pre-placed dots and repairing leftovers gave 3421 incomplete partitions per successful 7×7 and no 9×9 at all; placing dots first and backtracking every cell was worse at 111,774; tuning galaxy density changed nothing. A profile settled it — a uniqueness check costs **under a millisecond** while *getting a board* took **20 seconds** — so the solver was never the cost. Building the partition first and reading each dot off it covers the grid 200/200, and a **merge pass** is what wins region size: singletons fell from ~45% to 13–22%, worst board 91ms. **The interaction model also had to be rebuilt after measurement proved mine broken**: cycling a cell through its candidate galaxies *cannot reach a solution*, because every claim takes the cell's mirror too, so tapping the mirror later undoes the first cell — in pure logic, no widgets, it left 5 of 25 cells wrong and 10 breaking rules. Selecting a galaxy and painting into it solves 30/30 boards at **0.50 taps per cell**, against the old screen's 3.9. Also: fixed 6×6 → a 5/7/9 ladder; dots may now sit mid-cell, on an edge or on a corner (the old generator only ever placed them mid-cell); `shouldRepaint` returned `true` unconditionally; and the key was `game_61_wins` rather than `game_61_bestscore` |
| 62 — Yin-Yang | 14 (copy) → 43 (real) | 28 | **The game was unsolvable, and one measurement showed why.** The generator started from a random grid and repaired 2×2 violations by flipping a cell of the offending block — but it never looked at connectivity, so it could not satisfy a rule it never checked: **a valid grid came out 0 times in 2000 attempts**. After 100 failures it fell back to a checkerboard, which **all 40 sampled boards did**, and a checkerboard is itself illegal — each colour forms diagonal stripes that are not orthogonally connected. Clues read off it described a board with no answer: **37 of 40 puzzles had zero solutions**, the other three ambiguous, **none uniquely solvable**. One thing the old screen got **right** and this keeps rather than 'fixing': the win was judged by the rules, not by comparison with a stored grid — the first game in this batch to do so. Generation is now construction rather than search: an interlocking comb satisfies both rules at every size by construction, then single-cell flips randomise it, keeping only flips that leave it valid. The cell-by-cell search I wrote first worked on a 6×6 and **exhausted its 120,000-step cap on every 8×8 and 10×10**, because filling in scan order paints the last rows into a corner. Varying the comb's orientation, colour and parity was needed too: flipping from one fixed start gave 4 distinct boards in 20, against 14–15 with the variations. **The performance work landed in the opposite half from games 60 and 61, and only profiling showed it.** Here the build was free (0 grids rejected) while one uniqueness check cost **109ms** and the dig runs one per cell. Pruning connectivity during the search instead of at the leaves, plus a boustrophedon fill order so the prune has decided neighbours to look at, took a check to 3.8ms (29x) and an easy board from 2912ms to 207ms. A **step** cap then failed to bound the dig at all — checks ran a median of 1.4ms but a p90 of 146ms and a worst of 616ms without ever nearing 25,000 steps, because the connectivity prune rescans the grid and a sparse board's step costs a thousand times a dense one's. A wall-clock budget fixed it: hard's dig 6201ms → 961ms, worst board now 1456ms. Hard settles at ~44% clues rather than its 26% target, which is the honest trade — a verified puzzle with more clues beats an unverified one. Also: fixed 6×6 → a 6/8/10 ladder; `shouldRepaint` returned `true` unconditionally; cells now draw as discs with a ring on givens so colour alone is not the only cue; and the key was `game_62_wins` rather than `game_62_bestscore` |
| 63 — Dominosa | 13 (copy) → 47 (real) | 34 | One defect, and it was the whole game: the generator never checked that a board could be solved only one way. Over 60 boards **not one was uniquely solvable**, and the solution count ran from **4 to 70 with a median of 13** (mean 22). A player could pair cells almost arbitrarily and be told they had won, so there was nothing to deduce. The generator now lays the full set at random and keeps a board only if the numbers it leaves can be tiled exactly one way — which measurement shows is rare, **46 to 321 random tilings rejected per accepted board**, and is precisely why the old one shipped broken. **Two things I predicted were defects and measured to be fine**, so they are recorded as correct rather than dressed up as fixes. Its placement routine returns false at the first uncovered cell instead of trying others, which reads like crippled backtracking but is right — that cell must be covered by *something*, so there is no other branch; placement succeeded on **200 of 200** boards. And its win check validated by the rules rather than comparing against the stored tiling, which is correct and is kept. The screen also had an interaction the logic allowed but the UI made unreachable, found by a widget test rather than by reading: pairing over one cell of an existing domino is a single move in the logic, but the screen broke a pair on the *first* tap, so the tap that should start the move dismantled the domino being reached from. Breaking now takes two taps on the same cell. Also: fixed 5×6 / 0–4 set → a 0–3 / 0–4 / 0–5 ladder, with the grid sized (n+1)×(n+2) so the set exactly tiles it; a **set tally** showing which dominoes are still owed, which the old screen omitted entirely although Dominosa is bookkeeping as much as deduction; `shouldRepaint` returned `true` unconditionally; and the key was `game_63_wins` rather than `game_63_bestscore` |
| 64 — Masyu | 12 (copy) → 48 (real) | 28 | **Unwinnable, in three compounding ways.** Its reference "loop" was a boustrophedon sweep — rows left to right then right to left — which is a Hamiltonian *path*, not a loop: on a 6×6 its last cell `(5,0)` does not touch its first `(0,0)`, and the generator wrote that five-row closing step as an ordinary vertical edge, leaving **one node at degree 3 and one at degree 1** where a loop needs every node at 2. The win check therefore **rejected the generator's own reference solution on 200 of 200 boards**. It also demanded the loop visit all n² cells, which excludes almost every legal Masyu solution by construction. And its circle test only compared turn against straight *at* the circle, never looking at the neighbouring cells — which is the half of each rule that makes Masyu a deduction rather than a tracing exercise. All three are now guarded by the test named for them. **Two loop constructions were measured and discarded before one worked.** Growing a region and taking the ring of cells along its edge fails systematically, not occasionally: **500 of 500 rings were not cycles**, because a region two cells thick has ring cells with three ring neighbours. An earlier variant that grew the region to exhaustion filled the whole grid every time, so the ring was always the border rectangle and **all 20 sampled boards were the same shape**. What works is bulging edges outwards from a 2×2 cycle, one segment becoming a three-segment detour, which keeps the cycle invariant at every step: **45 of 45 boards, 0 loops rejected, worst 13ms**, loops of 12–72 turns and no plain rectangles. Clue publishing also needed thinning — every clue the loop supported put a circle on every loop cell, a tracing exercise — so a subset is published, giving 5.1/8.3/14.4 circles by size. The screen needed two fixes found by testing rather than reading: the segment tap targets sit *between* cells and overlap by 8–14px, so a widget test checks **every one of 60/112/180 segments is actually tappable**; and both the status line and the circle marking reported an untouched board as wrong ("12 circles are not satisfied" before any play), because every circle is unsatisfied until the loop closes. Also: fixed 6×6 → a 6/8/10 ladder; `shouldRepaint` returned `true` unconditionally; and the key was `game_64_wins` rather than `game_64_bestscore` |
| 65 — Creek | 14 (copy) → 53 (real) | 29 | Two measured defects. Its solution was a random grid retried until the clear cells happened to be connected, with an all-unshaded fallback after 50 tries — **9 of 25 boards took that fallback**, giving a board with nothing shaded and every clue 0, a puzzle whose answer is "shade nothing". And it never checked uniqueness: **0 of 25 boards were uniquely solvable**, the ambiguous ones having **2 to over 500 answers, median 64**. Shading is now built one cell at a time, refusing any that would split the creek, so the rule holds at every step and the target share is hit exactly. Clues start from every corner and are removed while the answer stays unique, which measurement shows is load-bearing: **12–42 clues per board have to be put back**. 36 of 36 boards generate, all uniquely solvable, worst 673ms. One thing the old screen got **right** and this keeps rather than 'fixing': the win was judged by the rules — clue counts and connectivity — not by comparison with a stored grid. My own brute-force survey probe was the first thing that needed bounding: counting solutions by checking clues only at the leaves is 2^36 per 6×6 board and **did not finish in 600s**; checking each corner as its last cell is decided brought it to seconds. The shipped solver carries the same prune plus a wall-clock budget. Two screen details were verified by measurement rather than assumed: the clue discs are drawn *over* the cell borders, so a widget test confirms **all 25/49/81 cells still respond to a tap**; and a corner that is merely unfinished is not marked, since flagging those would make an untouched board look wrong. Also: fixed 6×6 → a 5/7/9 ladder; a cell marked clear carries a dot so it reads as a decision rather than an untouched cell; and the key was `game_65_wins` rather than `game_65_bestscore` |
| 66 — Mochikoro | 16 (copy) → 52 (real) | 27 | **0 of 200 boards could be won**, and the cause was the screen, not the generator: a clue cell was untappable while the board began entirely undecided, so it stayed undecided forever and the win check returned on the first undecided cell. The generator was independently broken — it checked that rectangles did not *overlap* but never that they did not *touch*, so **200 of 200 boards had merged islands**, and its stored answer broke the game's own rules on 199 of 200 (disconnected water on 178, a forbidden 2×2 on 160). The shipped comment also had the rules inverted, putting connectivity and the 2×2 rule on the shaded cells; following it, **20,000 of 20,000** random layouts failed. Win is now judged by the rules. **Two further defects were found in the migration's own first draft.** Its win check looked only at edge-joined groups, while the rules sheet and the uniqueness solver both forbid islands meeting at a corner — so a corner-touching board passed as solved although the solver counted **zero** solutions for it, and uniqueness was not guaranteed under the rules the player was judged by. And its 1×1-lattice generator met every rule but made a weak puzzle: **51–68% of islands were 1×1**, the clue count never varied (9/16/25, always at the same positions), easy gave **8 distinct boards in 20**, and **not one layout was ever rejected as ambiguous** — the numbers gave the answer away. It now cuts an (n+1)² grid into rectangles of at least 2×2 and drops each one's last row and column, which makes non-touching islands and the no-2×2 rule hold by construction; clues sit anywhere in their island rather than at the centre. Over 200 boards a level: 14–16% 1×1, islands averaging 3.2–3.9 cells, 179/200/200 distinct, 223 layouts rejected as ambiguous across 600 boards, worst 3ms. The test named "a second valid layout also wins" had never played a second layout; it now does, on a fixture whose two fillings were found by enumerating all 4096. Also: fixed 6×6 → a 6/8/10 ladder; best moves now kept per size under `game_66_bestscore_<level>`, where the old screen kept only a win count under `game_66_wins` |
| 67 — Shakashaka | 15 (copy) → 55 (real) | 30 | **The game never checked the rule that makes it Shakashaka** — that the white space left over forms rectangles, upright or tilted 45°. Its "answer" was a random triangle, or none, in every white cell independently, and its win check compared the board against that grid. Measured against the real rule, **0 of 200** of its answers were legal, each carrying ~23 random triangles on a 6×6: the player was asked to reproduce noise. The rule is now judged exactly and locally. Each cell is cut into four quarters by its diagonals; around every grid point lie eight 45° quarter-corners, and a white area is a rectangle exactly when every unbroken white run around every point is 2 long (a corner) or 4 (a side). That is sufficient as well as necessary — a boundary that only turns +90° closes after four turns, and holes would need reflex turns — and **the solver and the win check call the same function**, so the game-66 failure (a win check and a solver judging different rules) cannot recur here. Generation carves upright rectangles and 45° rectangles into a grid of walls, keeping a shape only if every white area is still a rectangle, then numbers every wall and digs numbers out while the answer stays unique. Over 100 boards a level: **100/100 legal and uniquely solvable**, 100/100 distinct, worst 80ms at 10×10. Two mutations were run against the tests: letting 45° and 135° corners pass failed ten tests; dropping the solver's right-edge check was caught **only** by a test comparing the solver against brute force over all 5^k fillings of small random boards — which is why that test exists. Mistakes are marked only where no filling of the still-open neighbours could make a point legal, since every step of building a diamond is illegal *now*. Interaction changed from cycling five states per tap to **tapping the corner** where the triangle goes (centre dots the cell), verified by a widget test that taps all four corners of every white cell; screen readers still cycle. Also: fixed 6×6 → a 6/8/10 ladder; `shouldRepaint` returned `true` unconditionally; and the key was `game_67_wins` rather than `game_67_bestscore` |
| 68 — Block Puzzle | 15 (copy) → 34 (real) | 23 | **The player never chose where a piece went.** Its registry entry says "Drag polyomino blocks … on a 10×10 grid", but there was no dragging and the grid was 8×8: tapping a piece in the tray put it at the first position that fitted, scanning from the top-left, so the only decision in the game was the order of three taps. Placement is now free — drag a piece onto the board with a ghost showing where it lands, or tap a piece then the square its middle should cover (pushed back onto the board near an edge, so a piece aimed at a wall lands against it). The piece rides a cell and a half above the finger so the finger does not hide its destination; a mutation lowering that lift is caught by the drag test, which computes the expected landing square from the geometry rather than accepting any placement. Also wrong in the old game: placing a piece scored nothing (now 1 per square, and 10/30/60/100 for 1–4 lines at once); the catalogue offered L, J, S, Z and T in **one orientation each** although pieces cannot be rotated, so a gap of the other shape could never be filled — every shape is now offered in every rotation, checked by rotating each one, and pieces are drawn by family first so the 8-orientation L/J is no likelier than the 1-orientation square; and `setState` ran after an await with no `mounted` check. Clearing finds full rows *and* columns before emptying either, so a square on both counts for both — a mutation clearing rows first was caught. **One change measured as minor and recorded as such:** a hand with no playable piece is redrawn (up to 20 times) so the game ends from the player's placements rather than an unplayable deal; a greedy bot ended on such a deal in 2 of 60 games without it and 0 of 60 with it. Also: `shouldRepaint` returned `true` unconditionally; the key was `game_68_best` rather than `game_68_bestscore`; and "new record" is judged against the best at the start of the game, not against a best the current game has already raised |
| 69 — Tangram | 15 (copy) → 37 (real) | 25 | **It was not a tangram.** The seven pieces were squares joined edge to edge — an L, a T, an S, a Z, a 2×2 and a seven-square blob, with a comment reading "Actually use simpler shapes" — so there was no triangle and no parallelogram. The "silhouette" was those blocks dropped at random spots on an 8×8 grid, and **165 of 200 came out as separate islands**: there was no figure to fill. Nothing could be rotated, and the win demanded each block on the exact square the scatter chose, though **18 of 200** could be filled another way. Rebuilt on the seven classic tans with an **exact** geometry: drawn turned 45° from the usual picture, every corner of every piece is a whole grid point and every edge runs along a grid line or diagonal, so each piece is exactly a set of quarter-cells (small triangle 2, square/medium/parallelogram 4, large 8 — 32 in all). Solving is then exact set equality with no tolerance, and accepts any arrangement that fills the shape; a test plays the mirror image of an answer on the symmetric rectangle and it wins. **20 curated silhouettes**, each checked by an exact-cover solver to be fillable, plus area 32, connected and distinct from the others. Designing them took the solver: my first hand-drawn house could not be tiled, two that did tile turned out to be the house again, and randomly assembled figures were compact blobs nobody could name, so the set is drawn by hand and *verified* rather than assumed. Two test defects were found in my own tests by mutation: a mutation making the win check ignore overlaps survived, which turned out to be **equivalent, not a gap** — the pieces total exactly the silhouette's area, so covering it fully already rules out overlap and overhang; and a wrong flip formula survived because the test used only the parallelogram, which looks the same after a half turn — it now checks every piece at every turn, and the mutation fails. One real screen defect, found by its widget test: dragging a placed piece did nothing, because a drag reports where it was *recognised* rather than where the finger landed, which on a small piece is off the piece; `DragStartBehavior.down` fixes it, and reverting it fails the test. Also: the silhouette is drawn as one path, since per-quarter drawing showed seams; hints treat the two large and the two small triangles as interchangeable; best moves are kept per puzzle under `game_69_bestscore_<n>`, where the old screen kept a win count under `game_69_wins`; and `shouldRepaint` returned `true` unconditionally |
| 70 — Pentomino Fit | 14 (copy) → 27 (real) | 25 | **It could not be won as the puzzle it claims to be.** The board was 5×10 — 50 squares for twelve pieces covering 60 — and counted as solved once full, so two pieces were never used. No piece could be turned or flipped, and an exhaustive search over the orientations it fixed them in finds **no way at all** to fill its 5×10 with any ten of them, nor 6×10 with all twelve: the shipped game had no winning position. Now all twelve free pentominoes (63 distinct orientations, pinned by a test) go into any of the four 60-square rectangles — 6×10, 5×12, 4×15, 3×20 — with turn and flip, placement by tap or drag, and a tap on a placed piece to pick it up (replacing an unmentioned long-press). Win is a full board, which for 60 squares and twelve pentominoes means all twelve placed. A solver finds an answer that keeps the player's pieces, and a hint either places one piece from it or says the pieces down **cannot** be completed. **The solver needed one change, found by timing it**: filling the first empty square in reading order took **4.6s** on 3×20, past the 2s hint budget; scanning down the short side first took it to **33ms**, and 6×10 from 94ms to 21ms. Proving a dead end is the expensive case, so it was timed separately: over 150 boards with one random piece down, worst **519ms** (5×12), none out of budget. Gap pruning (an enclosed gap not a multiple of five can never fill) is checked for soundness — every set of three pieces removed from a known answer must still be completable — and a mutation over-pruning to multiples of ten fails three tests. Layout: the shared `GameBoard` frame is square by default, which left 3×20 **130px wide** on a 320px phone; it now takes the board's aspect ratio with no inner padding. **Building this game found a defect in games 68 and 69** (fixed in its own commit): a dragged piece rides above the finger, but the drop zone was the board alone, so a drop on the bottom rows — finger below the board — was silently ignored. The drop zone is now the whole play area, with a bottom-row drag test in all three games. Also: best time per board under `game_70_besttime_<board>` (the clock starts with the first piece and stops on the win), where the old screen kept a win count under `game_70_wins`; `setState` after an await without a `mounted` check; `shouldRepaint` returned `true` unconditionally |
| 71 — Color Sort | 21 (copy) → 23 (real) | 19 | **Half its deals could not be won.** Four colours went into five tubes — one spare — shuffled with no check: an exhaustive solver finds **153 of 300** such deals unsolvable, and nothing told the player. Games 71, 72 and 73 were one copy of the same code (Ball Sort included, which poured whole runs and so was not ball sort), so this game now holds the **shared engine and screen** for all three: tubes, a pour or single-ball move, undo, restart-this-deal, and a solver. Every deal is checked solvable before it is dealt; three difficulties — 4 colours/2 spares, 6/2, and 6/**1** spare, where the solver rejects most random deals (140 of 160 at 6 colours) and keeps the ones that need planning. The solver is depth-first over positions remembered with tubes sorted, and skips moves it judges pointless; that pruning is checked against an **unpruned breadth-first search** on every small 3-colour deal, and a mutation over-pruning moves into empty tubes fails four tests. **One defect was in my own first draft, found by the render check rather than a test**: hints solved afresh each time, and a depth-first answer can start differently from each position, so consecutive hints undid each other and never finished — the logic test had passed on a lucky seed. Hints now follow one plan while the player stays on it; the test runs hints to completion on 32 deals across four configurations, and re-solving every time fails it. A hint also tells the player when a position is **lost** (undo needed) — measured cheap: proving it took at most 8ms at 12 colours, and random play reaches such positions quickly (37 of 40 random games at 12 colours). Rendering: a fully round tube bottom clipped the lowest band so it read as a smaller unit; the bottom is now gently rounded. Also: best moves per difficulty under `game_71_bestscore_<level>` (net of undos), where the old screen kept a win count under `game_71_wins`; `setState` after an await without a `mounted` check; `shouldRepaint` returned `true` unconditionally |
| 72 — Water Sort | 19 (copy) → 7 (real) | 9 | **A thin layer over game 71's engine**, like 54→50 and 58→57. The shipped screen was a copy of Color Sort with five colours, a fresh random deal each time and no levels, though its brief is six to twelve colours over many levels. Now a ladder of **28 fixed levels**, 6 colours up to 12 (four levels each), every one a seeded deal so "Level 9" is the same puzzle every time and a best score for it means something; all 28 are checked solvable and different, together in under a second. Pouring, undo, hints and dead-end detection are the shared engine's and tested once, with game 71; the copy-tests here re-tested those, so the real count is lower by design. **A real layout defect in the shared screen surfaced only here**: with two rows of tubes and the win banner up, the rack overflowed by 11px — the tube-size formula did not match a tube's real height, and a 16px minimum then forced tubes taller than the space. Tubes are now sized from their exact height with no floor; 71's single row had hidden it. Known limit, for Phase 5: twelve colours told apart by colour alone — screen readers get names, but indigo, blue and purple sit close in the dark theme, and a pattern per colour would help. Also: best moves per level under `game_72_bestscore_<n>`, with a solved count, where the old screen kept a win count under `game_72_wins` |
| 73 — Ball Sort | 19 (copy) → 5 (real) | 7 | **It was not ball sort.** The screen was Color Sort's code with circles drawn and poured a colour's whole run at once, against a brief of moving the top ball; and like Color Sort it dealt four colours with one spare tube, **153 of 300** deals unsolvable. Now a thin layer over game 71's engine in single-ball mode, which makes a deal of the same size a genuinely different puzzle: measured over 10 six-colour deals, solutions moving one ball are longer than pouring the same deal (a test pins it), averaging 35 moves at six colours. Difficulties 4 colours/2 spares, 7/2 and 7/**1** — with one spare the solver rejects about 190 of 200 random seven-colour deals and keeps those that can be done. A widget test moves one ball off a run of two through the UI and checks one stays behind. Best moves per difficulty under `game_73_bestscore_<level>`, where the old screen kept a win count under `game_73_wins` |
| 74 — Peg Solitaire | 14 (copy) → 17 (real) | 15 | **The healthiest game in this batch, recorded as such**: orthogonal jumps, the 33-hole English board, centre start and centre finish — all correct, and the puzzle is solvable (the solver finds a 31-jump answer in 5ms). What it lacked was everything around the rules: no undo, **no end of game** (a position with no jump left simply sat there, waiting), and no score beyond a win counter. Now the shared engine for 74 and 75: undo, a game that ends when no jump is left with the pegs remaining as its score (best kept as fewest left), and hints from a solver that also says when a position can no longer be finished. The solver uses the classic **parity invariant** — colour holes by (row±column) mod 3; every jump flips each colour count's parity, so the parities of their differences never change — to cut hopeless positions, and that cut is checked against an unpruned search on 200+ tiny boards; a mutation colouring by mod 2 fails four tests. Hint cost was measured: from 60 random mid-game positions, median 19ms, worst **1.5s** (within the 2s budget, but long enough to note). One test was slow by my own design — it searched for a lost position at test time, 36s — and now uses a fixed ten-jump losing line found once by search; a first attempt picked a line that was not just lost but *stuck*, which ends the game rather than testing the hint, and the test failing on it is how that showed. Also: the key was `game_74_wins` rather than `game_74_bestscore`; `setState` after an await without a `mounted` check |
| 75 — Hi-Q | 14 (copy) → 6 (real) | 8 | **It could not be won, and that is provable in one line.** It used the 37-hole French board, emptied the centre, and asked for the last peg in the centre; the parity invariant in game 74's engine rules that combination out, and the solver confirms it by exhausting the search (a test pins both). Its brief also asked for a *diamond* board, which it did not use. **Two diamond designs were measured and set aside before one worked.** Single-vacancy puzzles on the 41-hole diamond passed parity but outlasted a **five-minute** search each — too slow to verify or to hint from. On the 25-hole diamond, **no start hole can be finished at all**: all 72 parity-passing start/finish pairs were searched to the end, none solvable — a clear case of parity being necessary but not sufficient. Generating symmetric puzzles by playing backwards from the centre also failed: a sideways un-jump from a peg on the axis has no mirror image, so pegs never left the axis. What works: the 41-hole diamond with **pattern starts** — the "different start configuration" the brief asks for — 13 hand-designed symmetric shapes from a 6-peg cross to a 25-peg square, each kept only if the solver proves it finishes in the centre (all within 125ms, so hints are quick). A test re-solves every one, and checks they are distinct, symmetric and grow in size. The shared screen gained a pattern ladder with a best per pattern, and an outer ring on the finish hole: the first render showed the hole's own marker hidden under a peg standing on it. Best fewest pegs left per pattern under `game_75_bestscore_<n>`, where the old screen kept a win count under `game_75_wins` |
| 76 — Rush Hour | 12 (copy) → 19 (real) | 12 | **Two puzzles, and the first was illegal from the start**: the blue car at (0,1)–(1,1) and the orange at (1,0)–(1,1) shared a square. The brief asks for twenty. Games 76–78 were three copies of one tap-to-slide screen, so this game now holds the **shared engine and screen**: vehicles sliding along their lanes, two goals (free the target car; clear the lot), undo, par, hints, and a breadth-first solver that gives the fewest moves. **Twenty original levels** — not copies of any published set — generated by exploring every position reachable from a random layout and taking the one farthest from a solution (the standard way to find hard positions), then re-solved by the engine: pars 3 to 34, strictly rising, all distinct, none with a flat car stuck in the exit row. A test checks every par. Parking Jam's goal needed the solver to **drive out whatever can leave at once** (a car leaving only opens space, so it never costs a move); that shortcut is checked against plain breadth-first search on 15 fixed lots that each need a back-up. The first version of that test used random lots that almost never needed one, so a mutation dropping drive-outs from the move count **survived** — every lot drained trivially; the fixed lots catch it. Finding them by search took minutes, and a 3-minute test is no test, so they are written in. One test defect found by the widget tests: a vehicle animates for 160ms after a slide and is still drawn over the squares it left, so a tap there one frame later landed on it — the test now lets the slide finish (a real but tiny window in play). Also: best moves per level under `game_76_bestscore_<n>` with a solved count, where the old screen kept a win count under `game_76_wins`; `setState` after an await without a `mounted` check |
| 77 — Unblock Me | 12 (copy) → 4 (real) | 6 | **Both of its two levels began illegal**: on its 5×5 board, the first had a vertical block lying across the target block itself, and the second had two separate overlaps. The brief asks for thirty. Now a thin layer over game 76's engine and screen with **thirty original levels**, made the same way as Rush Hour's and checked distinct from them, on a gentler ramp: pars 2 to 25, two levels at most steps; a test re-solves every par. The shared screen draws wooden blocks here, and the render check caught the red target still drawn as a car among them. Best moves per level under `game_77_bestscore_<n>`, where the old screen kept a win count under `game_77_wins` |
| 78 — Parking Jam | 13 (copy) → 6 (real) | 9 | **There was nothing to solve.** Every car lay flat, alone in its row, and could drive straight out: both levels took exactly one move per car (a test replays the first). Cars only ever left to the right, against a brief of exits on every edge. Now a thin layer over game 76's engine with the clear-the-lot goal. **The first design was measured and dropped**: letting a car leave through *either* end of its lane, a search over thousands of lots never once found one that needed a single back-up — a car with either end clear always leaves and frees the next, so any order works and there is never anything to work out. Giving every car a **front** — it drives out only the way it faces, though it may back up — makes lots jam for real. Random lots still rarely jammed (most start with 6–10 cars free to go), so the 20 levels were found by **hill-climbing** random lots towards more back-ups and fewer free cars, then re-solved by the engine: 1 to 10 back-ups beyond one drive per car, never falling level to level, cars facing all four ways (each pinned by a test). Play: a tap drives a car forwards as far as it goes and out if clear; a drag backs it up. Best moves per level under `game_78_bestscore_<n>`, where the old screen kept a win count under `game_78_wins` |
| 79 — Logic Jigsaw | 14 (copy) → 18 (real) | 11 | **Placement was missing from the puzzle.** Every piece began in its correct square and only needed turning — over 2000 deals, **27.5%** of pieces were already right at the start — though the brief is to rotate *and place*; and with no flat border edges nothing told a corner from a middle piece. Its edge arithmetic was **correct**, recorded as such. Now pieces are shuffled as well as turned (over 80% start out of place, pinned by a test), swapped by drag or by long-press-then-tap, with flat edges round the outside so corners (two flat), sides (one) and middles (none) can be told apart. Edge kinds carry a symbol as well as a colour. Win is judged by the rules — every touching pair matches and the outside is flat — so the whole square turned a quarter also wins (tested). A mutation dropping the flat-border rule from the win check initially had no test that could fail on it, since every fixture that broke the border also broke a match; a one-piece case, with no neighbours to mismatch, now catches it. Sizes 3×3/4×4/5×5, with best moves per size under `game_79_bestscore_<size>`, where the old screen kept a win count under `game_79_wins` |
| 80 — Mirror Maze | 15 (copy) → 19 (real) | 9 | **Nothing to work out, and the wrong goal.** Mirrors were unlimited and there was one target, so its two puzzles needed one and two mirrors (measured by the new solver); and it won only when the target was the *last* square the beam crossed before leaving the grid, so a beam passing through the target did not count — against a brief of hitting all targets. Its mirror reflections were **correct**. Now each level has several targets the beam must pass through, walls and fixed mirrors, and exactly the mirrors it needs. Levels are made by walking a beam with turns, putting targets along it (one after the last turn) and scattering decoys off it, then letting a solver find the true fewest mirrors; 20 seeds were chosen so that fewest equals the turns — no shortcut — from 1 mirror to 7. The solver follows the beam and branches at each free square it reaches; it is checked against brute force over every placement on 60 small random grids. **A mutation survived that check twice**: letting the solver put a mirror on a square the beam had already crossed straight (which would also turn the beam on that first pass). Random grids without fixed mirrors never brought the beam back; with them, still never in a way that mattered. A targeted search found a 5×5 grid where the mutant claims two mirrors and no two actually work — that grid is now a test, and the mutation fails it. Best moves per level under `game_80_bestscore_<n>`, where the old screen kept a win count under `game_80_wins` |
| 81 — Laser Box | 11 (copy) → 16 (real) | 10 | **It was not a black box.** Its mirrors were drawn on the board for all to see, and the player added more of their own until two hand-written entry/exit pairs came true — with only the drawn mirrors, all six of those pairs failed. Its brief is to fire lasers and *deduce hidden* mirrors. Now mirrors are hidden; tapping a port fires a laser and numbers where it went in and came out; the player marks guesses and checks, scored as lasers fired plus 5 per wrong check, best per size. **A check is judged by behaviour**: the marks win when every laser from every port would come out as from the hidden box. That matters, measured: in **258 of 2000** random dense boxes some mirror changes where no laser exits, so a check comparing squares would refuse a correct deduction about one time in eight. A twin found by search is now a test, and a mutation comparing squares fails it. **One feature of my own draft was impossible and removed**: a "came straight back" marker — with mirrors that only turn 90°, a laser cannot leave by the port it entered (it would have to reverse along its own lane); a test checks that over 100 random boxes. Firing a used port, or the exit of an earlier shot, is free — a path run backwards is the same path (tested over 50 boxes). Known limit, for Phase 5: the hard 8×8 box on a 320×568 phone squeezes to ~17px squares under the shared scaffold. Key `game_81_bestscore_<size>`, where the old screen kept a win count under `game_81_wins` |
| 82 — Number Cross | 8 (copy) → 14 (real) | 10 | **None of its three puzzles could be solved.** Over all 65,536 ways to cross out each hand-written 4×4 grid, not one met every row and column sum — even ignoring the no-repeats rule its brief names, which the game never enforced. Each row could meet its own sum; no choice of rows met the columns too. Checked by brute force, and the brute force itself checked on a 2×2 with a known answer before the claim was trusted. **One claim of my own was wrong first**: the draft's header said the old puzzles had "4, 4 and 11 answers", written before measuring; the measurement said zero, and the comment now says what was measured. Now: deals with exactly one answer under both rules (5×5/6×6/7×7), kept squares with no repeated digit, crossed squares often repeating a kept digit so the rule does real work (every sampled deal contains repeats). The solver lists each row's possible keep-sets and searches row by row, pruning on column sums and repeats; it agrees with brute force over 40 random 4×4 puzzles, and dropping its column-repeat check fails that test. **The render check caught a noisy screen**: flagging every repeat lit up half a 7×7 board before the first move, since repeats are in every deal by design; a repeat is now flagged only once settled — both copies circled, or left in a line already at its sum. Tap crosses out, long-press circles. A draft hint called every unmarked should-cross square "wrong" and so did not fix the player's wrong crosses first, as intended — the test caught it. Best moves per size under `game_82_bestscore_<size>`, where the old screen kept a win count under `game_82_wins` |
| 83 — Jigsaw Sudoku | 8 (copy) → 17 (real) | 11 | **Its region layout had no answer.** On a 6×6 the six regions held 5, 4, 5, 6, 7 and 9 squares — a 9-square region cannot hold six different digits — so the solver finds no way to fill it at all, and both stored "solutions" broke 12 rules each. Games 83–85 were three copies of a hand-written 6×6 screen, every one of the six puzzles broken (see 84, 85), so this game now holds the **shared Sudoku-variant engine and screen**: any size and region layout, plus killer cages and arrows, a bitmask solver taking the most constrained square first and cutting cages and arrows by the least and most they could still add up to, and generators — irregular regions by trading squares across borders while keeping every region connected and the right size, cages and arrows read off a random answer, givens dug while one answer remains. The solver is checked against brute-force enumeration of every 4×4 answer, with cages and arrows; tightening either cut-off by one fails that test. **9×9 generation was measured at up to 2.3s** — enough to freeze a phone — so the screen deals on a background isolate with a "Dealing…" state, and tests inject a maker that deals at once; one 9×9 layout in six had no answer found quickly and is redealt. Easy is a 6×6; medium a 9×9 keeping at least 30 givens; hard a 9×9 dug to the minimum. Givens cannot be chosen (the render showed one selected). Best time per difficulty under `game_83_besttime_<level>`, where the old screen kept a win count under `game_83_wins` |
| 84 — Arrow Sudoku | 9 (copy) → 4 (real) | 5 | **Its stored solutions broke the rules**: 17 and 18 conflicts each, digits repeated within rows, one carrying the comment "intentionally simplified" — and its arrows were not read from them. Now a thin layer over game 83's engine: arrows read off a real answer, every puzzle with exactly one answer, and a test that the arrows do real work — with them removed, the same givens leave more than one answer, on every sampled deal. The shared screen now **describes cages and arrows to screen readers** (each square says whether it is an arrow's circle, on an arrow, or in a cage and its sum), since painted shapes alone say nothing. Best time per difficulty under `game_84_besttime_<level>`, where the old screen kept a win count under `game_84_wins` |
| 85 — Killer Sudoku | 11 (copy) → 3 (real) | 5 | **Neither puzzle could be solved.** No grid meets the second puzzle's cages — one two-square cage adds up to 1 — and the stored "solutions" broke 17 and 22 rules; the solver finds no answer to either. Now a thin layer over game 83's engine: cages read off a real answer, one answer per puzzle, few or no givens (the cages carry it). **The render check found the cages weak**: about one cage in five was a single square — a given in disguise — because a square left over once its neighbours were taken could not grow. Cages now aim for 2–4 squares, and a stranded single joins a neighbouring cage that lacks its digit: **0 single-square cages** over 18 sampled deals, and a mutation disabling that pass fails the test. The cage change is in game 83's shared generator. Best time per difficulty under `game_85_besttime_<level>`, where the old screen kept a win count under `game_85_wins` |
| 86 — N-Queens | 9 (copy) → 11 (real) | 11 | **The rules were right, recorded as such.** What it missed was the brief around them: sizes 4–8 were asked for and only 6–8 offered, and the solution count the brief names was never shown. Now every size from 4 to 8, the known answer counts (2, 10, 4, 40, 92 — pinned by a test, each answer checked attack-free), and a **collection**: each distinct answer found is kept, so "Found 3 of 92" is the score, stored as the list of answers plus a count under `game_86_bestscore_<n>`. Finding the same answer twice says so instead of counting it. Hints place a queen from an answer that keeps every queen already down — preferring one not yet found — or say none does. **The render check caught a collapsed drawing**: a queen painted with a child-less `CustomPaint` takes no height inside a Row, so every queen's square shrank to a line, the board showed through, and the crown's three balls landed in a row. Wrapped to fill the square, with a widget test that checks the painted queen's height so it cannot quietly return. The old screen kept a win count under `game_86_wins` and called `setState` after an await with no `mounted` check |
| 87 — Knight's Tour | 12 (copy) → 10 (real) | 11 | **The rules were right, recorded as such** — and its fixed corner start on 6×6 does admit a tour. What it lacked: the 5×5 its brief names, any choice of start, and **undo** — a single wrong move ended the tour for good. Now 5×5 and 6×6, the player picks the start, undo, a run that ends when the knight is stuck (scored by squares reached, best per size under `game_87_bestscore_<n>`), and hints from a depth-first search ordered by Warnsdorff's rule (fewest onward moves first), which completes tours on both sizes from the corner with no backtracking to speak of. **Where a tour can start was measured, then turned into a rule**: a search found exactly 13 of 25 starting squares on 5×5 — the ones where row + column is even, the colour with one more square, as a tour on an odd board must start there — and all 36 on 6×6. Proving a 5×5 start impossible took up to 525ms of search, so the screen uses the colour rule instead, and a test checks the rule against the search on every square of both sizes. The old screen kept a win count under `game_87_wins` and called `setState` after an await with no `mounted` check |
| 88 — Map Coloring | 9 (copy) → 33 (real) | 14 | **It was not a map, and there was no puzzle.** The old screen drew labelled dots joined by lines, cycled three fixed graphs, and had no givens: counting showed **120, 240 and 960 valid colourings**, so any greedy pass won. It kept a win count under `game_88_wins`. Now a real map: a grid carved into connected countries (spread-out seeds, smallest-first growth), bordering only through a shared side, so it is planar and always four-colourable. Some countries come **given**, chosen by taking givens away while the map keeps exactly one answer. On Easy and Medium the map must also come out by the plain rule alone (a country whose neighbours show three colours takes the fourth). Hard only promises one answer, and about half its deals need more than that rule. **Measured over 100 seeds and tuned twice.** The first maps had 1-square slivers and gave away 9 of 12 countries on Easy. Now maps are rejected when any country is under 3 squares or under 3 neighbours (such a country can never be deduced, so it must be given), or when more than half need to be given. That leaves Easy at 5–7 given of 12, Medium 6–10 of 20, Hard 9–15 of 30. Deals take 39ms at most, so no isolate. The win is judged by the rules (a test wins with a colouring that is not the stored one). Clashing borders turn red. Each colour carries its own mark (circle, triangle, square, diamond), so colour is never the only cue. Hints fix a wrong country first, then one the plain rule settles. Best time per difficulty under `game_88_besttime_<difficulty>`, not recorded after a hint |

**Batch 71–80 checkpoint.** Full suite green: **4727 tests in 2m37s**. The batch was three families of copies — sort tubes (71–73), pegs (74–75), sliding vehicles (76–78) — each now one engine with thin layers, plus two optics/placement games. The defect shape continued from 66–70: **puzzles that could not be won or had nothing to solve.** Half of Color Sort's and Ball Sort's deals were unwinnable; Hi-Q's goal was provably impossible (a parity invariant, one line); two of three sliding games began with vehicles on top of each other; Parking Jam and Mirror Maze could be finished without thought. In every family the fix was a solver, used three ways: to deal only winnable puzzles, to state each level's par, and to give hints that also say when a position is lost.

What the batch taught about verification: **a mutation that survives is usually a test that never reaches the case**, not a correct mutation. Four survived first time — the Parking Jam exit count (random lots never needed a back-up), the Mirror Maze crossed-square rule (random grids never brought the beam back), Tangram's flip (a symmetric piece), Logic Jigsaw's border rule (every fixture broke a match too) — and each was fixed by finding, often by search, the one input that exercises it, then writing that input into the test. Two mutations were genuinely equivalent and are recorded as such. And four of my own first drafts carried defects caught only by measuring or rendering: hints that cycled forever (sort), a rack that overflowed under the win banner (sort), a drop zone that ignored the bottom rows (68/69/70), and a 39-second test.

**Batch 61–70 checkpoint.** Full suite green: **4651 tests in 2m32s**. The defect shape shifted again. 61–65 continued the deduction pattern — generators whose output was never checked against their own rules. 66–70 were a different and worse class: **games that were not the game they were named**. Shakashaka never checked its defining rule (0 of 200 answers legal); Block Puzzle chose every placement for the player; Tangram had no triangles and a silhouette that fell apart 165 times in 200; Pentomino Fit's fixed pieces could not fill its board in any arrangement at all. In each case the screen ran, the copy-test passed, and nothing about the code looked broken — the failure was only visible against what the game is *supposed* to be.

Two lessons for the rest of Phase 2. First, **my own first drafts carried defects of the same kind**: game 66's draft judged a win by different rules from its uniqueness solver, and three tests in this batch passed for the wrong reason until mutation showed it (a symmetric piece hiding a wrong flip; a fixture already solved). Mutation is now routine per game, not occasional. Second, **a shared-component default can be a defect**: the square `GameBoard` frame, and a drop zone sized to the board, were each right for most games and wrong for the one that exposed them — the drag fix went back to two committed games, in its own commit.

**Batch 51–60 checkpoint.** Full suite green: **4081 tests in 2m01s**. This batch was dominated by *generators that never verified their own output*: 38 of 40 Star Battle puzzles unsolvable under their own rules, 38 of 40 Thermometers with an illegal diagonal, Einstein's stored answer violating 10 of 15 clues, Futoshiki and Skyscrapers win checks refusing valid answers, and Suguru shipping an all-zero solution grid that made the game declare a win on load. Nine of the ten had a comment or a name asserting correctness with nothing checking it.

The batch's own lesson was about **where I looked for cost**. Five games needed a search budget, but on game 60 I wrote four optimisations aimed at the solver before measuring anything, and three of the four made it slower or broke it. A two-minute profile showed a uniqueness check cost 1.2ms while the generate-and-reject loop cost seconds. Measure which half is slow before optimising either — the same discipline already applied to defects, applied to performance.

Three games in this batch became **thin reuse layers** rather than new implementations (54→50, 58→57, 59→30, each 40–45 lines), and in two cases parameterising the shared engine fixed a defect in the *older* game too.

**Batch 41–50 checkpoint.** Full suite green: **3565 tests in 2m40s**. Phase 2 is half done. The defect shape across this batch was *content that was never checked*: three Bridges puzzles with zero solutions, a Binary Puzzle generator producing ambiguous boards a third of the time, 475 of 500 unwinnable Mahjong deals, and four of five unsolvable chess puzzles earlier. In every case a comment or a variable name asserted the content was valid and nothing verified it. The second recurring theme was **unbounded exhaustive search**: Bridges (35s), Binary Puzzle (81s) and Hanoi all needed an explicit budget, because "it is fast enough on the boards I tried" is not a worst case.

**Game 24 was left in `kPendingExtraction` after it was migrated.** The
guardrail skips anything named in that set, so for thirteen games it was not
checking Hitori at all — a silent hole in the mechanism whose whole job is to
stop a test reverting to a local copy. Removing an entry is now part of the
per-game loop rather than something done at the end, and the "pending list only
names files that exist" test does not catch this case: the file still exists,
it is just no longer pending. A stricter check now exists: a pending file that
*does* import `package:gamez/` is a stale entry by definition, and
`the pending list has no stale entries` fails on it. Verified by re-adding a
migrated game to the set and watching the test fail.


**Batch 01–10 totals:** 105 copy-tests → 361 real tests, plus 109 widget
tests. Suite 1441 → 1851 passing, analyzer 26 → 0 issues.

**Batch 31–40 checkpoint:** full suite green at 2955 tests in 1m50s.
The two-player batch (34–40) had a different defect shape from the deduction batch: not bad data, but **rules the code claimed to implement and did not**. Checkers advertised mandatory captures in a header comment while the UI ignored them; Gomoku and Reversi both shipped AIs whose stated strategy was not what the code did. None were visible by reading — each needed the rule exercised against a constructed position, or the AI played against something.

**Batch 11–20 totals:** 111 copy-tests → 355 real tests, plus 151 widget
tests. Suite 1851 → 2220 passing, analyzer still 0 issues.

Every one of the twenty games had at least one real, pre-existing defect. Four
were invisible to any test and were found only by rendering the screen and
looking at it (games 02, 03, 05, 06), which is why the render step stays in
the per-game loop.

**Three defects in batch 11–20 would have shipped as user-visible failures:**
Sokoban's two unsolvable levels (an impossible board with no way for the player
to know), Battleship's non-terminating AI loop (an app hang), and Word Search's
silently-unplaced words (an unfindable word that reads as the player's failure).
None were reachable by inspection — each needed a test that actually ran the
algorithm to completion.

**The deduction batch (21–30) has one recurring defect: unverified puzzle
data.** Nine of the ten shipped a hardcoded puzzle that nobody had checked
against the rules it claimed to enforce:

| Game | What was actually wrong with the shipped data |
|---|---|
| 21 Crossword | Four of five down answers were not words; no down clues existed |
| 23 Kakuro | Valid, but a single 4-square token puzzle |
| 24 Hitori | 3 legal solutions; only one accepted |
| 25 Nurikabe | The stored answer broke the connected-sea rule |
| 26 Slitherlink | The stored answer was not a loop: 7 of 8 clues broken, 12 dots with the wrong degree |
| 27 Akari | Four pairs of bulbs shone on each other |
| 28 Tents | **Correct** — valid and uniquely solvable |
| 29 Picross Slice | All three strips had 3 answers each |
| 30 KenKen | Two solutions; only one accepted |

None of these were findable by reading code — the logic was self-consistent,
and each game's copy-test embedded the same bad data. They were found by
running a solver against the shipped puzzle. That check is now a fixed step
for every remaining deduction game (49–67, 82–85).

Three distinct failure modes, worth separating because they need different
checks:

1. **The stored answer breaks the rules** (25, 26, 27). Caught by running
   the rule checker over the shipped solution.
2. **The puzzle is ambiguous** (24, 29, 30). Caught by counting solutions —
   the answer is legal but so are others, and the game rejected them.
3. **The data is nonsense** (21). Caught by validating against a dictionary.

In every case the win check compared the player's work to a stored answer
rather than judging it against the rules. That is the single change that
fixes the whole class: **solving is now judged by the rules, so any legal
answer counts.**

A second, quieter lesson: **generating uniquely-solvable puzzles is much
harder than it looks, and the honest answer is often "make the board
smaller."** Kakuro ended up precomputing boards offline (runtime search hit
8.6s); Hitori dropped 8×8 to 7×7; Nurikabe dropped 7×7 entirely. Each of
those was a measurement, not a guess — and shipping two sizes that always
work beats three where one throws.

**On test quality.** Roughly as many defects were found in my own new tests as
in the old code. The recurring shapes: fixtures that were already solved so
moves were refused; non-square fixtures that put half a grid out of bounds;
tests that "passed" only when a random draw went a particular way (Simon Says
flaked 2 runs in 5 until `GameScreen` took an injectable `Random`); and timer
assertions that could not fail because a bare `pump()` never rebuilds and
`Stopwatch` reads the wall clock rather than the fake async zone. Each was
verified by probing the mechanism directly rather than adjusting the assertion
until it went green.

**Rendering check.** Screens are inspected by capturing them through
`matchesGoldenFile` at 390×844 and viewing the PNG. Note that golden captures
render text as boxes (no font is bundled in the test environment), so they
verify layout, spacing, and color — not typography. The scratch golden test is
deleted after each check rather than committed.

---

## 9. Migration speed (decided 2026-08-02)

Per-game verification was taking ~90s of waiting: targeted tests, then the
full suite, then `flutter analyze`. Measured breakdown:

| Step | Time |
|---|---|
| `flutter analyze` (whole project) | ~7s |
| One game's logic + widget tests | ~9s |
| All 100 smoke tests | **~7s** |
| Remaining ~1300 copy-tests in `test/logic/` | **~60s** |
| Full suite total | ~67s |

The 60s is spent on the copy-tests still awaiting migration — code that
duplicates the app rather than testing it, and which is deleted game by game
as Phase 2 proceeds. The smoke tests, which are what actually catch a
regression in another game, cost 7s.

**Decision:** split verification into two gates.

- `tool/check_game.sh <n>` — the inner loop, run per game. Analyze, that
  game's tests, all 100 smoke tests, and the logic-test guardrail. **~15s.**
- `tool/check_batch.sh` — the outer loop, run after every ten games. The
  complete suite with nothing skipped.

This is ~6× faster per game while keeping cross-game regression coverage on
every single one. What it gives up is running the not-yet-migrated
copy-tests each time — those still run at every batch boundary, and they are
being deleted anyway.

**Not** adopted: deferring *all* testing to the end of a batch. That would
save a further ~8s per game while allowing ten games of work to pile up on
top of an undetected break, which is a bad trade at that price.

**Runtime note (after batch 11–20).** The per-game gate still runs in ~15s,
but the full suite now takes **~3 minutes** — real widget tests are far
slower than the copy-tests they replace (they build and pump a widget tree
rather than calling a function), and each migrated game adds 12–20 of them.
`tool/check_batch.sh` therefore needs an explicit timeout well above the
2-minute default. Expect this to keep growing as the remaining 80 games
migrate; if it becomes painful, shard by directory rather than skipping.
