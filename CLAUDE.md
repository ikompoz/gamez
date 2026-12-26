# CLAUDE.md — 100 Logic Games

This file is the canonical list of all games in the **Gamez** app.
Each agent implementing a game should read its entry here to understand scope and rules.

## Implementation contract

- Every game lives in `lib/games/game_XX_<slug>/` (XX = zero-padded number, e.g. `01`)
- Export a single `GameScreen` widget (StatefulWidget) that takes no required arguments
- The widget handles its own state, new-game logic, win/lose detection, and a restart button
- Graphics are drawn with Flutter Canvas / widgets by default. Image assets (e.g. game icons, illustrations) may be used whenever they are needed or provided; keep them under `assets/` and register the folder in `pubspec.yaml`
- Register the game in `lib/core/game_registry.dart` (see that file for the GameMeta model), and add its `gameXXName` / `gameXXDescription` keys in all 69 locales (see Localization below)
- Every string the player reads is localized in all 69 languages — see **Localization** below

### Localization — 69 languages, always up to date
- **Supported UI locales (all required):** `en`, `es`, `de`, `fr`, `it`, `pt`, `ru`, `ar`, `hi`, `id`, `zh` (the first eleven, Coursor's set) and 58 more, together every language of Google Play except Azerbaijani, which is left out on purpose. `kLocaleNativeNames` in `lib/l10n/l10n.dart` is the list. Norwegian is `no` here and `nb` on iOS and Android (`resolveAppLocale`); Flutter's own texts are German in Romansh (`rm`), which it lacks. `lib/l10n/app_en.arb` is the source of truth; `app_<code>.arb` holds each translation. The app follows the device language unless the player picks one in Settings → Language.
- **No English in UI code.** Every player-visible string — titles, objective/rules/tips, banners, score labels, buttons, tooltips, dialogs, snackbars, semantics labels, and any sentence a game builds — comes from `context.l10n` (`lib/l10n/l10n.dart`). `logic.dart` returns data or enums, never sentences; the screen turns them into words. Build `GameRules` from `l10n` at build time, not as a top-level `const`.
- **Every change keeps all 69 locales up to date, in the same commit.** Adding or changing a string means adding or changing it in all 69 ARB files: write the key's 69 texts to a JSON file and run `dart run tool/l10n_add.dart that.json` (it refuses a key missing any locale; `--replace` changes existing English, which means re-translating it everywhere). Then run `flutter gen-l10n`. Never add a key to `app_en.arb` alone, and never paste English into another locale as a stand-in. Removing a string removes its key from all 69 files.
- `@`-metadata (placeholders, descriptions) goes in `app_en.arb` only. A message with two or more placeholders lists them in reading order (`l10n_add.dart` writes the list); without it gen-l10n orders the arguments alphabetically and `commonCellAt(row, col)` silently swaps them. Numbers are placeholders, not concatenation; counts use ICU plurals (`{count, plural, one{…} few{…} many{…} other{…}}` — Slavic and Baltic languages, Romanian, Hebrew and Arabic need their extra forms).
- **Keys:** `common*` shared words (Score, Best, Undo…), `game*` / `howToPlay*` the shared game shell, `gameXXName` / `gameXXDescription` / `category*` registry text (`lib/l10n/game_texts.dart`), `gXX*` one game's own strings (e.g. `g01Objective`). Reuse a `common*` key before adding a game-specific one.
- **Right to left (Arabic, Hebrew, Persian, Urdu: `kRightToLeftLanguages`):** `GameScaffold` lays the board and its footer controls out left to right in every language; the app bar and status bar mirror. So words in the board or footer set their own direction: a `Text` takes `textDirection: context.languageDirection`, and a block of text chrome (a heading, a legend) wraps itself in `Directionality(textDirection: context.languageDirection)`. The `games_in_locales` tests fail on any paragraph in these languages laid out left to right. Elsewhere use `EdgeInsetsDirectional` / `AlignmentDirectional`.
- **Word puzzles:** native word content for `es`, `de`, `fr`, `it`, `pt`, `ru`, `id`; every other language plays the letter games (Wordle, Hangman, Word Search, Crossword, Cipher) with English words in a translated UI, the crossword clues included. Stroop and Odd One Out are native in all 69. Word content lives in data files, not the ARB files: `lib/core/words/native_words.dart` (Hangman, Word Search), `game_09_wordle/languages.dart`, `game_21_crossword/puzzles_languages.dart` and `clues_languages.dart` (clues for the English grids), `game_94_odd_one_out/words.dart` and `words_languages.dart`, `game_99_cipher_decode/phrases.dart`. Changing a word game's content means changing it for every language that has its own, and the per-language tests in `test/logic/` check each one.
- "Gamez" and font names stay as they are. Debug-only screens, tests and `integration_test/marketing/` may use plain English.
- **Guards** (`flutter test test/l10n`): `arb_consistency_test.dart` (key and placeholder parity, metadata placement, the same languages on iOS and Android), `hardcoded_strings_test.dart` (no English literal in code outside its short list of files that hold English on purpose, such as word content; mark a literal that is not copy with `// l10n-ignore`), `games_in_locales_{1,2,3,4}_test.dart` (every game opens in all 69 languages without overflow; right-to-left paragraphs read that way; the body is `test/support/games_in_locales.dart`), `font_coverage_test.dart` (the bundled faces have every letter of each language), `locales_test.dart` (Home and Settings fit a phone in every language; RTL).
- **Adding a language:** a new `app_<code>.arb` with every key, `kLocaleNativeNames`, `CFBundleLocalizations` in `ios/Runner/Info.plist`, `android/app/src/main/res/xml/locales_config.xml`, `_requiredLocales` in the ARB test, its words in `words_languages.dart` and clues in `clues_languages.dart`, and a bundled font in `comic_look.dart` if the script is new. The Chinese, Japanese and Korean fonts hold only the characters the app uses: run `tool/subset_fonts.py` when a new string needs more.
- Progress of moving the games onto the ARB files: `docs/L10N_PLAN.md`.

### Persistence — best score / best time
- Every game that has a score, move count, time, streak, or any measurable performance metric **must** persist the player's all-time best and display it alongside the current value so the player can try to beat it.
- Use `shared_preferences` with the key `game_XX_bestscore` (replace XX with the zero-padded game number). For games that track time, use `game_XX_besttime` (store seconds as an int).
- Load the persisted value in `initState` and save it whenever a new best is achieved.
- Display the best value clearly at all times (e.g. "Best: 4820" next to "Score: 1200").

### Layout — everything must be visible
- All UI elements (score bars, grids, controls, banners) must be either always visible or reachable by scrolling. Nothing may be clipped or rendered off-screen.
- Wrap the body in `SingleChildScrollView` (or combine vertical + horizontal scroll) whenever content might overflow on typical phone screen sizes.
- For game boards that must not scroll during play (e.g. grids with tap/swipe gestures), keep the board in a fixed `Expanded`/`AspectRatio` region and place score/controls outside it so the overall `Column` fits without overflow.

### Firebase
- Project **`ikompoz-gamez`** (Firebase account ikompoz): Analytics, Crashlytics and Remote Config, set up in `lib/services/analytics.dart` as in Thinkletz. Config comes from the native files `android/app/google-services.json` and `ios/Runner/GoogleService-Info.plist`; there is no `firebase_options.dart`. macOS and tests never start Firebase, and the games work without it.
- Events: `game_open` (`game` = slug, from `GameCard`) and `game_end` (`game`, `outcome` won/lost/draw, `new_record`, from `WinBanner`). Log new events through `Analytics.instance.log`.
- No advertising ID: `AndroidManifest.xml` removes the AD_ID and ad-services permissions that Analytics and the ad SDK merge in, and turns off its ad ID collection.

### Remote Config
- All keys are optional; without them (or offline) the app uses its defaults. Read them through `Analytics.instance.remoteInt` / `remoteString`.
- `latest_version` (e.g. `1.2.0`): older apps show an "Update available" prompt, again after 3 days. `min_supported_version`: older apps are blocked until updated. Empty means off. Set either only once that version is live in **both** stores, or add a per-platform condition in the Firebase console.
- `review_first_good_round` (5) and `review_days_between_asks` (30): the store review timing.
- `lib/services/app_update.dart` decides, `lib/home/update_gate.dart` shows it: only on Home, never over a game, and only with values fetched this launch, so an offline player is never blocked.

### Ads
- AdMob, off in the code by default and **turned on in Remote Config** (`ads_enabled`, since 2026-12-26); the other keys, the placements and the steps before going live are in `docs/ADS_PLAN.md`. `lib/services/ads.dart` decides, `lib/services/admob.dart` holds the SDK and the ad unit IDs (release builds use Gamez's own, all others Google's test ads).
- Two places only: a banner under Home (`lib/home/home_banner.dart`) and a full-screen ad on the result of a finished round (`WinBanner`). None at launch, during a game or on New Game, and never after a round that asked for a store review.
- Gamez is for all ages: requests ask for child treatment and G-rated ads, with no advertising ID, no tracking prompt and no consent form.
- Only `main()` starts it, so tests and marketing captures show none. `flutter run --dart-define=ADS=true` shows Google's test ads.

### Store review
- `lib/services/store_review.dart`, Quizl's rule: only the store's own review card (`in_app_review`), 1.6 s after a good round (a win or a new record, counted by `WinBanner`), first at the 5th good round, then at most every 30 days (Remote Config can change both), and never again once the player opened the store page from Settings → Rate Gamez. No dialog of ours before the card: both stores advise against it.
- Only `main()` starts it, so tests and marketing captures never ask.

### Builds and releases
Scripts adapted from Thinkletz:
- `scripts/pub-get.sh` instead of `flutter pub get`: it also raises the generated Swift package to iOS 15.0, which Firebase needs (`scripts/patch_ios_deployment_target.sh` alone repairs it; `ios/fix_spm_ios_version.sh` runs the same).
- `scripts/clean_build.sh --all|--android|--ios|--macos|--dart [--xcode] [--dry-run]`: a clean build without `flutter clean`; keeps `build/marketing`, `build/symbols` and the Swift package checkouts.
- `scripts/build_release.sh appbundle|apk|ios`: obfuscated release build; on Android uploads the Dart symbols to Crashlytics (firebase CLI, ikompoz account; the R8 mapping uploads from Gradle, the iOS dSYMs from the "Upload Crashlytics dSYMs" Xcode phase). `appbundle` needs `android/key.properties` (upload key, git-ignored); without it Gradle stops, and `apk` signs with the debug key. `ios` is unsigned: Archive in Xcode.
- Start the Android release build on an emulator before every store upload (`bundletool build-apks`, `install-apks`): R8 can break it where debug builds work, as it did when the ad SDK came in (`android/app/proguard-rules.pro`).
- `scripts/release_ios.sh [--check] [--no-upload]`: signed .ipa (bundle `com.ikompoz.gamez`) uploaded to TestFlight; automatic signing with team FK2628GZBX, key `AuthKey_37BFMF5Z59.p8` in `~/private_keys`, issuer ID from `APP_STORE_CONNECT_ISSUER_ID` or `.keystore/apple/issuer_id`.
- Package name and bundle ID are `com.ikompoz.gamez` on Android, iOS and macOS.
- Signing keys live in `.keystore/` (git-ignored; see its README.md): the Android upload key is `.keystore/gamez/gamez-upload.jks`, alias `upload`, and `android/key.properties` points at it.
- Dart symbols are kept per platform and version in `build/symbols/`.
- The version is `version:` in `pubspec.yaml` (`1.2.0+5`: name + build number); raise the build number for every store upload.

---

## Games (priority order — most popular first)

Names are the player-visible ones. Never show another company's trademark (Tetris, Wordle, Connect Four, Mastermind, Flow Free, Simon, Battleship, Picross, KenKen, Hi-Q, Rush Hour, Unblock Me, Parking Jam) in the app or in store media: Apple (5.2.1) and Google Play reject it.

| # | Slug | Name | Category | Short description for implementer |
|---|------|------|----------|-----------------------------------|
| 01 | `twenty_forty_eight` | **2048** | Sliding | 4×4 grid; swipe to merge equal tiles; reach 2048. New tile (2 or 4) spawns after each swipe. Game over when no moves left. Show score and best score. |
| 02 | `sudoku` | **Sudoku** | Number | 9×9 grid; fill digits 1–9 so each row, col, and 3×3 box is unique. Generate puzzles at 3 difficulty levels (easy/medium/hard) by removing cells from a solved board. Highlight conflicts. |
| 03 | `minesweeper` | **Minesweeper** | Deduction | Classic grid (9×9 easy, 16×16 medium, 30×16 hard). Reveal cells, flag mines, first tap is always safe. Show mine count and timer. |
| 04 | `snake` | **Snake** | Arcade | Classic snake on a grid; eat food to grow; avoid walls and self. Speed increases with length. Show score. |
| 05 | `tetris` | **Falling Blocks** | Arcade | 10×20 grid; falling tetrominoes; full rows clear; 7-piece bag shuffle; ghost piece; hold piece; levels speed up. |
| 06 | `fifteen_puzzle` | **15 Puzzle** | Sliding | 4×4 sliding tile puzzle (1–15 + blank). Tap adjacent tile to slide. Show move counter. Detect solved state. |
| 07 | `connect_four` | **Four in a Row** | Two-player | 7×6 grid; two players (or vs AI) drop discs; first to connect 4 horizontally, vertically, or diagonally wins. |
| 08 | `nonogram` | **Nonogram (Picross)** | Deduction | 10×10 grid; clues on rows/cols indicate runs of filled cells; tap to fill or mark empty. Validate solution. |
| 09 | `wordle` | **Word Guess** | Word | 6 attempts to guess a 5-letter word. Color feedback: green = correct position, yellow = wrong position, grey = not in word. Built-in word list of 2000+ words. |
| 10 | `lights_out` | **Lights Out** | Toggle | 5×5 grid of lit buttons; tapping a cell toggles it and its 4 neighbors; goal is to turn all lights off. Generate solvable random states. |
| 11 | `mastermind` | **Code Breaker** | Deduction | Guess a secret 4-color code in 10 tries. After each guess show black pegs (right color+position) and white pegs (right color wrong position). |
| 12 | `flood_fill` | **Flood Fill** | Strategy | 14×14 grid of colored cells; top-left region grows each turn when you pick a color; capture the whole board in ≤25 moves. |
| 13 | `flow_free` | **Color Flows** | Path | Grid (6×6 to 9×9) with colored dot pairs; draw paths to connect matching dots filling every cell. No overlapping. Levels of increasing size. |
| 14 | `sokoban` | **Sokoban** | Puzzle | Push boxes onto goal squares; can't pull; undo button; small curated level set (10+ levels). |
| 15 | `pipes` | **Pipes** | Rotation | Grid of pipe segments; rotate tiles to connect all pipes from source to sink without leaks. |
| 16 | `simon_says` | **Color Echo** | Memory | Flashing color sequence grows by 1 each round; repeat it correctly. 4 colored buttons. Increasing speed. |
| 17 | `memory_match` | **Memory Match** | Memory | 4×4 (or 4×5) grid of face-down cards with symbols; flip two at a time; match all pairs. Show flip count and time. |
| 18 | `battleship` | **Sea Battle** | Deduction | 10×10 grid; place 5 ships; vs AI; take turns guessing coordinates; show hit/miss/sunk feedback. |
| 19 | `hangman` | **Hangman** | Word | Guess a hidden word letter by letter; 6 wrong guesses allowed; draw hangman incrementally using Canvas. |
| 20 | `word_search` | **Word Search** | Word | 12×12 letter grid; find hidden words (list of 10) in any direction. Tap-drag to highlight. |
| 21 | `crossword` | **Mini Crossword** | Word | 5×5 crossword with across/down clues; tap cell to enter letter; auto-check solution. |
| 22 | `number_puzzle` | **Number Slide (8-Puzzle)** | Sliding | 3×3 sliding puzzle (1–8 + blank). Faster/simpler sibling of #06. Show moves and BFS-optimal move count. |
| 23 | `kakuro` | **Kakuro** | Number | Crossword-style sums; enter digits 1–9 in white cells so rows/cols sum to clue; no digit repeat per run. |
| 24 | `hitori` | **Hitori** | Deduction | Shade cells in a number grid so no row/col has duplicate unshaded numbers and shaded cells don't touch. |
| 25 | `nurikabe` | **Nurikabe** | Deduction | Divide grid into black sea and white islands; each island has exactly one number indicating its size. |
| 26 | `slitherlink` | **Slitherlink** | Deduction | Draw a single closed loop on dot grid edges; numbers indicate how many sides of each cell are used. |
| 27 | `akari` | **Akari (Light Up)** | Deduction | Place light bulbs in white cells to illuminate the entire grid; bulbs can't shine on each other; numbered cells constrain adjacent bulbs. |
| 28 | `tents` | **Tents** | Deduction | Place tents adjacent to trees (one per tree) so no two tents touch; row/col counts must match. |
| 29 | `picross_3d` | **Nonogram Slices** | Deduction | Simplified: three 1D strip puzzles shown simultaneously (row/col/layer) to reconstruct a shape. |
| 30 | `kenken` | **Math Cages** | Number | 4×4 to 6×6 grid partitioned into cages with target value and operator (+−×÷); like Sudoku constraints within cages. |
| 31 | `alphametic` | **Alphametics** | Number | Solve classic letter-to-digit substitution puzzles (e.g. SEND+MORE=MONEY). Show 5 puzzles, player fills in a table. |
| 32 | `magic_square` | **Magic Square** | Number | Arrange 1–9 (or 1–16) in a grid so all rows, columns, and diagonals sum equally. Drag-drop tiles. |
| 33 | `circuit_breaker` | **Logic Gates** | Logic | Given input bits, trace AND/OR/NOT gate circuit to produce target output. 10 levels of increasing depth. |
| 34 | `nim` | **Nim** | Strategy | 3 piles of objects; players alternate removing any number from one pile; player who takes last object loses (or wins — selectable). VS AI with perfect play. |
| 35 | `dots_and_boxes` | **Dots & Boxes** | Two-player | 5×5 dot grid; take turns drawing edges; complete a box to score it and get another turn. VS AI. |
| 36 | `tic_tac_toe` | **Tic-Tac-Toe** | Two-player | Classic 3×3; vs AI with minimax. Also offer 5×5 Gomoku variant. |
| 37 | `gomoku` | **Gomoku** | Two-player | 15×15 Go-style board; first to place 5 in a row wins. VS AI. |
| 38 | `reversi` | **Reversi (Othello)** | Two-player | 8×8 board; flip opponent's discs; most discs at end wins. VS AI. |
| 39 | `chess_puzzles` | **Chess Puzzles** | Chess | Mate-in-1 and mate-in-2 puzzles. Board drawn with Unicode chess symbols on colored squares. 20 curated puzzles. |
| 40 | `checkers` | **Checkers** | Two-player | 8×8 board; standard international draughts rules; mandatory captures; king promotion. VS AI. |
| 41 | `mahjong_solitaire` | **Mahjong Solitaire** | Matching | Stacked tile layout; remove matching free pairs; drawn with colored rectangles + symbol text. Classic turtle layout. |
| 42 | `solitaire` | **Klondike Solitaire** | Card | 7 tableau columns + 4 foundations + stock; full card deck drawn as colored rect+rank+suit text. |
| 43 | `freecell` | **FreeCell** | Card | All 52 cards dealt face up; 4 free cells; move all cards to foundations. Almost all deals solvable. |
| 44 | `spider_solitaire` | **Spider (1-suit)** | Card | 10 columns; build down in suit sequences; complete runs move to foundations. 1-suit variant for clarity. |
| 45 | `mancala` | **Mancala (Kalah)** | Strategy | 2×6 pit board + 2 stores; sow stones; capture; last stone in own store grants extra turn. VS AI. |
| 46 | `towers_of_hanoi` | **Towers of Hanoi** | Puzzle | Move N discs (3–7 configurable) between 3 pegs; never place larger on smaller. Show move count vs optimal (2ⁿ−1). |
| 47 | `maze` | **Maze** | Navigation | Procedurally generated perfect maze (DFS) 15×15; swipe/button to navigate; show step count; solve button with BFS hint. |
| 48 | `path_finder` | **Shortest Path** | Graph | Grid with obstacles; tap start/end; visualize BFS/A* step by step finding shortest path. Educational. |
| 49 | `bridges` | **Hashiwokakero (Bridges)** | Deduction | Connect numbered islands with 1 or 2 bridges; each island's bridge count equals its number; all connected. |
| 50 | `binary_puzzle` | **Binary Puzzle** | Logic | 8×8 (or 10×10) grid; fill 0s and 1s; equal count per row/col; no three same adjacent; no duplicate rows/cols. |
| 51 | `einstein_riddle` | **Einstein's Riddle** | Logic | 5-house/5-attribute logic grid puzzle; deduce who owns the fish. 3 curated puzzle sizes. |
| 52 | `star_battle` | **Star Battle** | Deduction | Place 2 stars per row, col, and region; stars can't touch (including diagonally). 8×8 grid. |
| 53 | `thermometers` | **Thermometers** | Deduction | Fill thermometers in a grid from bulb end; row/col counts indicate filled cells. |
| 54 | `binairo` | **Binairo** | Logic | Alias for Binary Puzzle but 6×6 simpler intro version with daily seed. |
| 55 | `skyscraper` | **Skyscrapers** | Number | Fill 4×4–6×6 with heights 1–N; edge clues show how many buildings are visible. |
| 56 | `futoshiki` | **Futoshiki** | Number | 5×5 grid with inequality constraints between adjacent cells; fill 1–5 with no repeats per row/col. |
| 57 | `hidato` | **Hidato** | Number | Fill a grid with consecutive numbers 1–N; each number must be adjacent (including diagonally) to the next. |
| 58 | `numbrix` | **Numbrix** | Number | Like Hidato but adjacency is orthogonal only; simpler variant. |
| 59 | `calcudoku` | **Calcudoku** | Number | Like KenKen; operators give cage results; no digit repeat per row/col. Slight visual differentiation from #30. |
| 60 | `suguru` | **Suguru** | Number | Irregular regions of size N contain digits 1–N; no same digit in adjacent cells (including diagonal). |
| 61 | `galaxies` | **Galaxies (Tentai Show)** | Deduction | Partition grid into 180°-rotationally-symmetric regions each containing exactly one dot. |
| 62 | `yin_yang` | **Yin-Yang** | Deduction | Color each cell black or white; both colors form a single connected region; no 2×2 block of same color. |
| 63 | `dominosa` | **Dominosa** | Deduction | A full set of dominoes is laid on a grid hidden; deduce which domino occupies which two adjacent cells. |
| 64 | `loop_finder` | **Masyu** | Deduction | Draw a loop through white/black circle clues: white = pass through and go straight on at least one side; black = turn and go straight on both sides. |
| 65 | `creek` | **Creek** | Deduction | Shade cells so water can flow from top-left to bottom-right; circle clues at corners indicate how many adjacent cells are shaded. |
| 66 | `mochikoro` | **Mochikoro** | Deduction | Shade cells forming rectangular islands each containing exactly one number equal to island area; islands don't touch; unshaded cells all connected. |
| 67 | `shakashaka` | **Shakashaka** | Deduction | Place right triangles in cells; triangular regions form white rectangles; numbers indicate adjacent triangle count. |
| 68 | `block_puzzle` | **Block Puzzle (Wood)** | Fitting | Drag polyomino blocks onto a 10×10 grid to fill complete rows/columns (which clear). No rotation. Endless mode. |
| 69 | `tangram` | **Tangram** | Spatial | 7 classic tangram pieces; drag and rotate to fill a silhouette target shape. 20 puzzles. |
| 70 | `pentomino` | **Pentomino Fit** | Fitting | Place all 12 pentomino pieces into a 6×10 (or 5×12) rectangle. Drag and rotate pieces. |
| 71 | `color_sort` | **Color Sort (Tubes)** | Sorting | N tubes of colored liquid segments; pour top color from one tube into another matching tube until each tube is single-color. |
| 72 | `water_sort` | **Water Sort Puzzle** | Sorting | Variant of Color Sort with 4-segment tubes; 6–12 colors. Same mechanics, more levels. |
| 73 | `ball_sort` | **Ball Sort** | Sorting | Tubes of 4 colored balls; move top ball to another tube; sort all tubes. Visual ball circles instead of liquid. |
| 74 | `peg_solitaire` | **Peg Solitaire** | Jumping | English cross board (33 holes); jump pegs to remove them; end with 1 peg in center. |
| 75 | `hi_q` | **Diamond Pegs** | Jumping | Diamond-shaped board peg solitaire. Different start configuration from #74. |
| 76 | `rush_hour` | **Traffic Jam** | Sliding | 6×6 grid; slide blocking cars horizontally/vertically; get the red car out through the exit. 20 curated puzzles. |
| 77 | `unblock_me` | **Block Escape** | Sliding | Simpler 1D sliding blocks on a grid; move pieces to unblock the exit piece. 30 levels. |
| 78 | `parking_jam` | **Parking Chaos** | Sliding | Like Rush Hour but with a parking lot theme; cars exit from various edges. |
| 79 | `jigsaw_logic` | **Logic Jigsaw** | Spatial | 16 square pieces with edge patterns; rotate and place so all shared edges match. 4×4 grid. |
| 80 | `mirror_maze` | **Mirror Maze** | Optics | Shoot a laser from an edge; place mirrors (╱╲) in grid cells to redirect beam to hit all targets. |
| 81 | `laser_logic` | **Laser Box** | Optics | Black-box style: fire lasers from edges and deduce hidden mirror/object positions from exit angles. |
| 82 | `number_cross` | **Number Cross** | Number | Remove numbers from a grid so no duplicates per row/col and remaining numbers sum to row/col clues. |
| 83 | `chain_sudoku` | **Chain Sudoku** | Number | Irregular-region Sudoku (jigsaw Sudoku); same rules as #02 but regions are non-rectangular. |
| 84 | `arrow_sudoku` | **Arrow Sudoku** | Number | Standard Sudoku + arrow constraints: digits along an arrow sum to the digit in the circle. |
| 85 | `killer_sudoku` | **Killer Sudoku** | Number | Sudoku + cage sum constraints; no digit repeated within a cage. |
| 86 | `queens_puzzle` | **N-Queens** | Logic | Place N queens on N×N board so no two attack. Interactive drag; N selectable 4–8. Show solution count. |
| 87 | `knight_tour` | **Knight's Tour** | Graph | Move a knight to every square exactly once on a chessboard (5×5 or 6×6). Tap destination squares. |
| 88 | `map_coloring` | **Map Coloring** | Graph | Color a map (generated planar graph) with 4 colors so no adjacent regions share a color. |
| 89 | `graph_puzzle` | **Graph Traversal** | Graph | Euler path puzzle: draw a path through all edges exactly once without lifting the pen. |
| 90 | `set_game` | **Triples** | Pattern | Deal 12 cards each with 4 attributes (shape/color/fill/count); find SETs of 3 where each attribute is all-same or all-different. |
| 91 | `math_24` | **24 Game** | Math | Given 4 numbers (1–13), use +−×÷ and parentheses to reach 24. Show solution if stuck. Endless random deals. |
| 92 | `countdown_numbers` | **Target Numbers** | Math | 6 numbers; use arithmetic to reach a 3-digit target. |
| 93 | `sequence_guess` | **Sequence Guess** | Pattern | Show first 5 terms of a number sequence; player guesses the 6th. 50 sequence types. |
| 94 | `odd_one_out` | **Odd One Out** | Pattern | Show 5 items (shapes/numbers/words); tap the one that doesn't belong. 100 rounds. |
| 95 | `pattern_lock` | **Pattern Lock** | Memory | Show a pattern drawn on a 3×3 dot grid briefly; reproduce it from memory. Increasing lengths. |
| 96 | `spatial_rotate` | **Mental Rotation** | Spatial | Show a shape and 4 rotated/mirrored options; identify the matching rotation. Timed rounds. |
| 97 | `stroop_test` | **Stroop Challenge** | Cognitive | Color-word incongruence; tap the font color (not the word text) quickly. Timed, score streaks. |
| 98 | `reaction_time` | **Reaction Time** | Cognitive | Random-delay green flash; tap as fast as possible. Track average over 10 rounds. |
| 99 | `cipher_decode` | **Cipher Decoder** | Word | Simple substitution cipher puzzle; clue letters given; decode the phrase. 20 phrases built-in. |
| 100 | `sliding_maze` | **Sliding Maze** | Sliding | Tilt/swipe to roll a ball through a maze with holes; pure widget animation, no physics engine. |

---

## Category legend

| Category | Description |
|----------|-------------|
| Sliding | Tile or block sliding mechanics |
| Number | Digit-placement logic |
| Deduction | Grid inference/constraint satisfaction |
| Arcade | Real-time or turn-based action |
| Word | Language-based puzzles |
| Two-player | Human vs Human or vs AI |
| Strategy | Turn-based decision making |
| Card | Playing card games |
| Fitting | Polyomino / shape fitting |
| Sorting | Ordering/grouping puzzles |
| Jumping | Hop-over mechanics |
| Graph | Graph traversal / topology |
| Spatial | Mental rotation / geometry |
| Memory | Short-term recall |
| Logic | Boolean / gate logic |
| Optics | Light/laser reflection |
| Pattern | Sequence and visual pattern recognition |
| Math | Arithmetic challenges |
| Cognitive | Reaction / attention / processing speed |
| Navigation | Path-finding / exploration |
| Chess | Chess-based puzzles |
| Matching | Pair / tile matching |
