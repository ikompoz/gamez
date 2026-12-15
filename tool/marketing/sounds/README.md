# Marketing sounds

Sounds the store videos add to the app's own (`assets/sounds/comic/`), for what the app does not
sound itself. `tool/marketing/render.py` places them where the film logged them: the scenes call
`Gesture.tapAt(..., sound: 'plonk')` and the like, and the app's sounds are logged as it plays them.

| File | On the video | ms |
| --- | --- | --- |
| `touch.wav` | every finger tap | 120 |
| `swish.wav` | a 2048 swipe | 400 |
| `riffle.wav` | scrolling Home's game cards | 220 |
| `thud.wav` | a Tetris hard drop | 260 |
| `plonk.wav` | a Connect Four disc | 240 |
| `swoop.wav` | each cut in the App Preview | 540 |

The App Preview also opens on the app's `start.wav` and closes on its `victory.wav`.

## How they were made (2026-12-14)

With the `ui-sound-sets` method and the local model (Stable Audio 3 Small SFX, through
`~/Work/sfx-lab/server.py`), in the manner of Quizl's Comic Chaos set: the same anchor, one concrete
sound per prompt, cartoon foley. Quizl's kit was slide whistle, spring boing, bonk, cork pop, bulb
horn, whoosh and party blower (`~/Work/sfx-lab/quizl/kits/comic.json`).

Anchor: *Close-miked studio recording, dry, clean, one isolated sound, then silence.*

| Id | Prompt | Take kept (seed) |
| --- | --- | --- |
| touch | A tiny cartoon fingertip tap on a glass phone screen, a soft short plastic tick. | t4 (5104) |
| swish | A short soft cartoon swish, a quick light swipe of air. | t4 (5204) |
| riffle | A deck of playing cards riffled quickly with a thumb, a short papery flutter. | t2 (5302) |
| thud | A cartoon wooden toy block dropped onto a table, a short hollow clunk. | t1 (5401) |
| swoop | A cartoon slide whistle swooping up with a fast whoosh, a comic scene change. | t3 (5603) |
| plonk | A thick plastic game disc dropping into a slot, a short hollow plastic plonk. | t1 (5201, second kit) |

Rejected, measured: *"A plastic checker disc dropped into a plastic game rack, a short clacky
rattle."* gave hiss in all four takes (centroid ~7 kHz, 10% in the phone band), and *"A comedy
drum sting, ba-dum-tss"* gave one 150 ms hit, not the phrase (the model records single sounds; it
does not compose).

`takes/` holds the kept takes as the model returned them, after `make_kit.py`'s tidy (mono,
trimmed, -3 dBFS). `build.py` turns them into the files here, byte for byte the same each time.

Model licence: Stability AI Community License (free below $1M annual revenue, outputs owned by the
user); check the full agreement before publishing.
