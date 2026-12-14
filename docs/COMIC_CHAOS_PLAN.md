# Comic Chaos look: plan and progress

Gamez takes Quizl's **Comic Chaos** look on every screen: Home, Settings, play, interactions,
animations and results, with the same mascot (Captain Q). Branch: `comic-chaos`.

## Source

The look engine is Quizl's (`games/quizl/lib/app/looks/`), taken through **Thinkletz**
(`~/Work/github/thinkletz`), which already carries it with Comic Chaos as its only look. Gamez copies
Thinkletz's files as they are (package name changed), so a fix in one app carries over to the
others by copying the same file again.

| Gamez | What it is | Changed from Thinkletz |
| --- | --- | --- |
| `lib/app/looks/` | Look engine: tokens, `LookKit` widgets, `DefaultKit`, `ComicKit`, `ComicMascot`, `ComicBurst`, `ComicBubble`, the spec | Font table has Bangers, Comic Neue and Nunito only; the spec has no non-Latin fallbacks (Gamez is English only) |
| `lib/app/theme/theme_notifier.dart` | Colour set, theme mode, text size | none |
| `lib/services/preferences.dart` | The look settings on disk | Look keys only: sound and vibration stay in `GameFeel` |
| `assets/google_fonts/` | Bangers, Comic Neue Bold, Nunito, with their OFL licences | the other scripts' faces are left out |
| `assets/sounds/comic/` | The comic sound set | none |
| `test/support/fonts.dart` | Real typefaces in widget tests | none |

## Decisions (owner, 2026-12-14)

- **Home card:** the comic icon fills the card; the name sits in a cream caption strip under it. No `#number`.
- **Theme:** opens in light (cream paper). Settings offers Light / Dark / System and the Pow / Jungle /
  Pop art colour sets, as in Thinkletz.
- **Sounds:** the comic sound set, with a Sounds switch, alongside the existing haptics.
- **Scope:** everything, in phases: the shared parts first, then every game board.

## How the look reaches a game

- `context.look` gives the colours, type, shape and motion of the active look and colour set.
- Screens use the kit widgets (`LookSurface`, `LookButton`, `LookChip`, `LookHeading`, `LookScorePill`,
  `LookMascot`, …) and nothing else from the look system. `ComicKit` draws them in ink and halftone.
- `GameFeel` stays the one feedback API of the games and now also plays the comic sounds:
  tick/tap → tap, success/impact → correct, error → wrong, `win()` → victory, `lose()` → end,
  `start()` → start.

## Phases

### A. Shared parts

- [x] A1. Engine, fonts, sounds and theme notifier in; `main.dart` builds its themes from the look and
      opens in light; `GameFeel` plays the sound set with its own switch.
- [x] A2. Settings: Light / Dark / System, colour set, text size, Sounds, Vibration, feedback entries.
- [x] A3. Home: comic page, title lettering, mascot, category chips, icon cards with caption strips.
- [x] A4. Game chrome: `GameScaffold` (title bar, back, help, new game), `ScorePill`, `HowToPlaySheet`
      (with the mascot), `GameBoard` frame.
- [x] A5. Results and celebrations: `WinBanner` as a comic result (burst, verdict, mascot, buttons),
      `Celebration`, `win()` / `lose()` sounds.
- [x] A6. The design tokens (`GameColors`, `GameSurface`, typography) resolve from the look, so every
      board that uses them turns comic at once.

Screenshots: `GALLERY=1 flutter test test/gallery --update-goldens` writes Home, Settings and a few
games (`GALLERY_GAMES=1,2,3` picks them) to `test/gallery/shots/` (git-ignored).

### B. Game boards

Every game in turn: hard-coded colours to look roles or `GameColors`, ink outlines and hard shadows
where pieces are drawn, comic motion where pieces move. In batches of about ten, each tested and
committed. The checklist test (`test/checklist_test.dart`) runs on every batch.

Shared help for boards (in `lib/core/design/`):

- `ComicInk.of(context)`: the look's line and shadow colours; `tile(...)` gives a piece's
  decoration (fill, ink outline, hard shadow), `paintTile` / `paintDisc` draw pieces on a canvas,
  `on(fill)` picks ink or cream lettering for a fill.
- `comicGameTheme` (applied in `main.dart`) inks the Material controls games use by themselves:
  filled, outlined and elevated buttons, segmented toggles, choice chips, dialogs, menus.
- `ComicKey`: a key of a game's own keypad or keyboard (raised ink key, pressed into its shadow);
  the caller keeps its own `Semantics`. Backspace is an icon, never the `⌫` character (the
  bundled fonts lack it).
- `ComicCards` / `ComicCardBack`: playing cards (paper face, ink outline, hard shadow; accent when
  selected; blue back with a yellow star; faint ink outline for an empty pile). Cards and tiles are
  physical: the same paper and ink by day and night.
- `GameSurface.block` / `onBlock`: black squares (walls, shaded cells, clue blocks) stay darker
  than the cells at night. `GameSurface.highlight`: an opaque soft tint for related cells
  (translucent yellow turns olive on navy).
- Text painted on a canvas uses `AppTypography.numeric` or the look's fonts, never a bare
  `TextStyle` (no family: the test renderer draws boxes).
- `GALLERY_DARK=1` pictures the games at night.

- [x] B1. Games 1–10
- [x] B2. Games 11–20
- [x] B3. Games 21–30
- [x] B4. Games 31–40
- [x] B5. Games 41–50
- [x] B6. Games 51–60
- [ ] B7. Games 61–70
- [ ] B8. Games 71–80
- [ ] B9. Games 81–90
- [ ] B10. Games 91–100

### C. Check

- [ ] Screenshots of Home, Settings, a game and a result in light and dark, in each colour set.
- [ ] Full suite, analyzer, the checklist test at 320 × 568 and 390 × 844.
