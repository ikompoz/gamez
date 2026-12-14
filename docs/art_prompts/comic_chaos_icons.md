# Game icons: Comic Chaos prompts

Prompts for ChatGPT's image generator: icons for all 100 games, in the Comic Chaos look from Quizl
(`games/quizl/docs/art_prompts/comic_chaos.md`). There are four sheets of 25 icons, 5 × 5 each.

The style, palette and rules match the Quizl Home card pictures: bold ink outlines, flat colour, halftone,
sunburst rays, hard black shadows, cream comic paper and no text. The differences: these are square icons, each
shows one game object instead of people, and each game number keeps one fixed panel colour.

## How to use

1. Paste **Sheet 1** as it is and set the image to **square (1:1)**.
2. When sheet 1 looks right, attach it as a reference image to each later sheet and add at the very top:
   *"Match the style, outlines, shadows, panel shape and spacing of the attached sheet exactly; only the objects change."*
3. Icons will drift or come out wrong in a sheet of 25. Fix each one with the **single-icon prompt** at the end, with the
   good sheet attached, rather than regenerating the whole sheet.
4. Ask for the largest size offered. At 1024 × 1024 each icon is only about 190 px, so for the final art either
   upscale the sheet or regenerate the icons you keep one by one (see the single-icon prompt).
5. Save the sheets as `sheet1.png` … `sheet4.png` in one folder and run
   `python3 tool/icons/cut_icons.py <folder>` (needs pillow, numpy, scipy). It cuts each panel inside its ink
   outline, fills the rounded corners and writes full-bleed, opaque squares to `assets/icons/game_XX.webp`.
   The app draws the frame (`lib/home/game_icon.dart`); `test/widgets/game_icons_test.dart` fails on any
   see-through pixel.

Panel colours follow a fixed cycle by game number: blue, red, yellow, green, orange, purple, pink, cyan, then again from
blue. That way each icon keeps its colour if it is regenerated alone, and neighbours in a row or a column never match.

## Sheet 1: games 1–25

```
One square image (1:1): a sheet of 25 game icons in a 5 × 5 grid, 5 columns and 5 rows. All icons are the same size, evenly spaced on a plain warm cream background (#FFF6DF), with equal gaps between them and a clear margin around the sheet. Each one is a separate app-style icon for a collection of logic and puzzle games, and all 25 share exactly the same style, so they look like one set. Order: left to right, top row first.

Style of every icon: modern comic-book illustration, 2D, hand-inked look. Each icon is a rounded-square comic panel with a thick black ink outline (#16161D) and a hard solid black shadow offset down and to the right. Inside the panel: bold sunburst rays radiating from the centre, alternating the icon's PANEL COLOUR and a lighter tint of it, and a small patch of halftone dots fading across one lower corner. In front, one big simple game object, centred, fills about two thirds of the panel: bold black outlines of varying weight, flat bright colours with one step of cel shading, halftone dots in the shadows, and its own small hard black shadow. One or two action marks per icon: speed lines, motion arcs, an impact star or an empty jagged starburst. Objects use palette colours that contrast with their panel colour, plus cream, white and black. Palette: blue #2D7FF9, red #FF3B3B, yellow #FFD60A, green #20C05C, orange #FF7A1A, purple #995EF9, pink #FF9EDB, cyan #00B8D9. Chunky, clean shapes that still read when an icon is shown at 64 pixels on a phone. Playful, energetic, friendly.

Rules for every icon: No text of any kind: no letters, digits, words, labels, captions, logos, watermarks or sound-effect words, and no names or numbers under or beside the icons. Where a game uses numbers, show dice-style pips (dots) instead; where it uses letters or words, show blank tiles or two short thick black lines. Maths symbols (+ − × ÷ = < >), chess-piece shapes and card-suit symbols are allowed. No people, faces or hands. Nothing dark or scary. Not a copy of any existing game's logo, app icon or characters; not in the style of any specific comic publisher or artist. No 3D rendering, no photographs. No border around the whole sheet.

Icons:
1. Panel blue. A 2 × 2 block of chunky rounded tiles in cream, yellow, orange and red; a fifth tile slides in with speed lines and merges into the red one with an impact star.
2. Panel red. A 3 × 3 block of cream cells with thick inner lines; a few cells hold dice pips of different counts, one cell glows yellow under a pencil tip.
3. Panel yellow. A round black cartoon mine with stubby spikes and a sparkling fuse sitting on a raised grey tile, a little red triangular flag planted beside it.
4. Panel green. A cartoon snake made of chunky square segments in a zig-zag, lunging with speed lines towards a shiny red apple.
5. Panel orange. Four falling block pieces made of squares (T, L, S and straight shapes) in different colours, one dropping with speed lines into the gap in a stack.
6. Panel purple. A square tray of 4 × 4 cream sliding tiles with one empty slot; one tile is mid-slide into the gap with motion lines.
7. Panel pink. An upright blue frame with round holes holding red and yellow discs; a red disc drops in from the top with speed lines, four yellow discs line up diagonally.
8. Panel cyan. A square grid where filled black cells form a small heart; short black bars of different lengths run along the top and left edges as clues.
9. Panel blue. A row of five chunky square tiles coloured green, yellow, grey, green, green, each with two short black lines; one tile is flipping over with motion arcs.
10. Panel red. A 3 × 3 grid of round push-buttons: some glow bright yellow with little rays, some are dark grey; an empty starburst pops on the one just pressed.
11. Panel yellow. A peg board with a row of four coloured pegs (red, blue, green, purple) and beside it a tiny square of small black and white pegs; a short shield hides the secret row.
12. Panel green. A grid of small squares in mixed colours; one colour floods outward from the top-left corner like a wave with splash drops.
13. Panel orange. A square grid with three pairs of coloured dots, each pair joined by a thick smooth coloured path that turns at right angles; the paths never cross.
14. Panel purple. A wooden crate with a thick outline being pushed with speed lines onto a glowing target ring on a stone floor tile.
15. Panel pink. A small grid of chunky metal pipe pieces, straight and curved; one is turning with curved arrows, water spurts from the open end.
16. Panel cyan. A round button pad split into four quadrants, blue, red, yellow and green; the yellow quadrant lights up with rays.
17. Panel blue. Two cards flipped face up showing the same star pictogram, beside face-down cards with a halftone back; one card is mid-flip.
18. Panel red. A grey cartoon battleship on blue waves, a splash beside it and an impact burst on its deck, a target crosshair above.
19. Panel yellow. A row of blank slots, three of them filled with cream tiles carrying two short lines; above them a row of six small red hearts, one cracked.
20. Panel green. A grid of cream tiles, each with a small black dot; a rounded highlighter capsule stretches diagonally across five tiles, a magnifying glass at its end.
21. Panel orange. A small crossword grid with a few black squares and white squares, some filled with cream tiles; a yellow pencil leans on it.
22. Panel purple. A wooden tray of 3 × 3 tiles showing dice pips from one to eight and one empty slot; one tile slides into the gap with motion lines.
23. Panel pink. A grid whose black clue cells are split by a white diagonal line, white cells holding pips; a big plus sign floats in the corner.
24. Panel cyan. A grid of cream cells with dice pips; three cells are shaded solid black, none touching; an ink stamp presses down a fourth with an impact star.
25. Panel blue. A small grid seen from above: black sea cells around white island cells; one island holds a tiny palm tree.
```

## Sheet 2: games 26–50

Put the shared text from sheet 1 (from "One square image" down to and including "Icons:") first, then this list.
Attach sheet 1 as the reference.

```
26. Panel red. A grid of black dots with one thick closed loop winding between them; a few cells hold pips.
27. Panel yellow. A grid with black wall blocks and a glowing light bulb in one cell; beams shoot along its row and column, lighting those cells pale yellow.
28. Panel green. Little orange triangular camping tents next to round green trees on a grass grid.
29. Panel orange. A cube built from small blocks, seen at an angle, with one slice pulled out to show its filled and empty cells.
30. Panel purple. A grid divided into cages by thick outlines, each cage with a small maths symbol (+, −, ×, ÷) in its corner.
31. Panel pink. A column addition made of blank tiles: two rows of tiles, a plus sign, a thick line, a result row; each tile carries a small coloured shape instead of a letter.
32. Panel cyan. A 3 × 3 grid of tiles with dice pips; equal glowing arrows run along a row, a column and a diagonal, with sparkles.
33. Panel blue. A cartoon circuit: a D-shaped gate and a shield-shaped gate joined by thick wires to a small light bulb that glows at the output.
34. Panel red. Three rows of matchsticks with red heads, one matchstick flying away with speed lines.
35. Panel yellow. A grid of black dots with lines drawn between them; one completed box is filled with colour, a pencil draws the last line of the next.
36. Panel green. A chunky hash grid with cross and ring marks; a thick strike line crosses three crosses in a row.
37. Panel orange. A wooden board with grid lines, black and white round stones on the crossings; five black stones in a diagonal line with a strike through them.
38. Panel purple. A green felt board corner with black-and-white discs; one disc flips in mid-air showing both sides, with motion arcs.
39. Panel pink. A checkered board corner: a white king piece toppling over, a black queen and black knight standing over it, an impact star.
40. Panel cyan. Red and black round draughts pieces on a checkered board; one jumps over another in an arc, a stacked crowned piece beside them.
41. Panel blue. A small stepped pyramid of chunky ivory tiles with simple pictograms (bamboo stalk, circle, flower); two matching flower tiles lift off with sparkles.
42. Panel red. A cascading column of overlapping playing cards, alternating red and black, showing only suit symbols and pips.
43. Panel yellow. Four empty card slots in a row at the top; one card slides into a slot with motion lines, a fanned stack below.
44. Panel green. A cute round cartoon spider dangling on a thread above a long cascade of spade cards.
45. Panel orange. A wooden board with two rows of round pits holding colourful glass beads; beads arc from one pit into the next.
46. Panel purple. Three pegs on a wooden base, rings of decreasing size stacked on one peg in rainbow colours, the top ring flying to another peg.
47. Panel pink. A square maze with thick walls seen from above, a small ball at the entrance and a star at the exit, a dotted trail between.
48. Panel cyan. A grid with dark blocked cells, a small flag at one end and a target at the other, a bright glowing path snaking between them with ripple rings.
49. Panel blue. Round island circles with pips, joined by straight single and double bridges.
50. Panel red. A grid of two kinds of chips, dark filled circles and light hollow circles, mixed so that no three of a kind sit in a row.
```

## Sheet 3: games 51–75

Put the shared text from sheet 1 first, then this list. Attach sheet 1 as the reference.

```
51. Panel yellow. Five little houses in a row in different colours, small pictograms floating above them (cup, bird, pet); a magnifying glass hovers over a fishbowl with a fish.
52. Panel green. A grid split into irregular coloured regions, yellow stars in a few cells, none touching.
53. Panel orange. A grid with chunky thermometers lying across the cells; red liquid fills some of them part-way from the round bulb end.
54. Panel purple. A small 4 × 4 grid of yellow sun chips and navy moon chips, a tear-off calendar page with a small star in the corner.
55. Panel pink. A tiny city of cartoon towers of different heights arranged on a grid; a viewing arrow at the edge looks along one row.
56. Panel cyan. A grid of cells with dice pips and chunky inequality chevrons (< and >) between neighbouring cells.
57. Panel blue. A chain of round beads hopping from cell to cell on a grid, including diagonal steps, the beads going from light to dark.
58. Panel red. A snaking line of connected square tiles going from light to dark, turning only at right angles.
59. Panel yellow. A chunky cartoon calculator whose screen shows a small grid with dashed cage outlines and maths symbols.
60. Panel green. A grid split into irregular pastel regions of different sizes, cells holding dice pips.
61. Panel orange. A grid split into symmetrical regions, each with a small white dot at its centre, star sparkles swirling around.
62. Panel purple. A grid of black and white circles forming two connected shapes that swirl around each other.
63. Panel pink. Dominoes with pips laid on a grid; one domino is being set down with motion lines.
64. Panel cyan. A grid with white and black circles; one smooth thick loop passes through all of them.
65. Panel blue. A grid with some cells shaded; a blue stream winds through the unshaded cells from one corner to the other, small circles at the grid corners.
66. Panel red. A black grid with white rectangular islands, each island holding one cell with pips.
67. Panel yellow. A grid with black right triangles in some cells, forming white diamond shapes between them.
68. Panel green. A tray grid with coloured block shapes; an L-shaped block is dragged in, a full row bursts with sparkles.
69. Panel orange. Seven flat geometric pieces (triangles, a square, a parallelogram) in different colours, arranged into a sitting cat silhouette.
70. Panel purple. A rectangle tray filled with interlocking five-square pieces in many colours; one piece rotates in with a curved arrow.
71. Panel pink. Straight test tubes with stacked coloured liquid layers; one tube pours into another.
72. Panel cyan. Round-bottomed glass flasks with wavy layers of coloured water and bubbles; one flask tips and pours.
73. Panel blue. Clear tubes with coloured balls stacked inside; one ball arcs from one tube to another.
74. Panel red. A cross-shaped wooden board with holes and round pegs; one peg jumps over another in an arc.
75. Panel yellow. A diamond-shaped wooden board with glass marbles; one marble jumps over another in an arc.
```

## Sheet 4: games 76–100

Put the shared text from sheet 1 first, then this list. Attach sheet 1 as the reference.

```
76. Panel green. A small grid of cartoon cars and trucks seen from above; the red car slides out through a gap in the wall with speed lines.
77. Panel orange. A tray of plain wooden blocks, horizontal and vertical; a red block slides out through a gap in the edge.
78. Panel purple. Cartoon cars seen from above in a parking lot with painted lines, driving out in different directions, an orange traffic cone.
79. Panel pink. Square tiles whose edges carry coloured half-shapes (half circles, half triangles) that match their neighbours; one tile rotates into place.
80. Panel cyan. A red laser beam bouncing off diagonal mirrors on a grid and hitting a star target.
81. Panel blue. A dark closed box with laser beams going in on one side and coming out bent on another, a glowing spot inside.
82. Panel red. A grid of tiles with pips; some tiles are crossed out with a red slash, short arrows point along the rows.
83. Panel yellow. A grid with thick wavy jigsaw-shaped regions and pips in the cells; a jigsaw piece peeks in at one side.
84. Panel green. A grid with a circle in one cell and a thick arrow running from it through the neighbouring cells.
85. Panel orange. A grid with dashed cage outlines, small pip clusters in the cage corners, a little lightning bolt.
86. Panel purple. A checkerboard with several queen pieces, faint dashed attack lines that never reach another queen.
87. Panel pink. A knight chess piece leaping in an L-shaped arc across a small board, a trail of dots on the squares it has visited.
88. Panel cyan. A patchwork map of irregular regions coloured with four colours, a paintbrush filling the last region.
89. Panel blue. A simple house-shaped figure of dots and lines, traced by a pencil in one continuous stroke with a dashed trail.
90. Panel red. Three cards fanned out, each showing simple shapes (circles, triangles, squares) in different colours, fills and counts.
91. Panel yellow. Four playing cards with pips, maths symbols (+ − × ÷) floating around them.
92. Panel green. An archery target with an arrow in the bullseye, six small tiles with pips around it.
93. Panel orange. A row of tiles with one, two, three and four pips, leading to an empty tile with a sparkle.
94. Panel purple. A row of five shapes: four matching circles and one triangle, which pops out with a starburst.
95. Panel pink. A 3 × 3 grid of dots joined by a thick glowing zig-zag line, a small padlock beside it.
96. Panel cyan. An L-shaped block figure and its rotated twin, a curved rotation arrow between them.
97. Panel blue. A red paint splat and a blue paint splat swapping places with motion arcs, a stopwatch beside them.
98. Panel red. A big round green button with a lightning bolt, a stopwatch beside it, speed lines and a tap starburst.
99. Panel yellow. A cipher wheel of two rings with tick marks, a key and a sealed envelope.
100. Panel green. A tilted maze board seen from above with a ball rolling towards a goal star, a few holes on the way.
```

## Single-icon prompt (fixes and final art)

Attach the good sheet. Fill in the panel colour and the object from the lists above.

```
One square image (1:1): a single game icon. Match the style, outlines, shadows, panel shape and colours of the attached sheet exactly.

The icon is a rounded-square comic panel with a thick black ink outline (#16161D) and a hard solid black shadow offset down and to the right, centred on a plain warm cream background (#FFF6DF) with a clear margin. Inside the panel: bold sunburst rays alternating the PANEL COLOUR and a lighter tint of it, and a small patch of halftone dots fading across one lower corner. In front, one big simple game object, centred, fills about two thirds of the panel: bold black outlines, flat bright colours with one step of cel shading, halftone shadows, its own small hard black shadow, and one or two action marks (speed lines, motion arcs, an impact star or an empty starburst). It must still read at 64 pixels.

No text of any kind: no letters, digits, words, labels, logos or watermarks; numbers are shown as dice pips, words as blank tiles or two short thick black lines. Maths symbols, chess-piece shapes and card-suit symbols are allowed. No people, faces or hands. Not a copy of any existing game's logo or app icon. No 3D rendering, no photographs.

PANEL COLOUR: <colour name and hex>
OBJECT: <object description>
```

## Review checklist

- No text anywhere: no letters, digits or names under the icons, and no ranks on the cards. This is the most common slip.
- 25 icons in a clean 5 × 5 grid, all the same size, with equal gaps that are easy to cut along.
- Each panel colour matches the list, and no two neighbours share one.
- The objects contrast with their panel; for example, no yellow bulb on a yellow panel.
- Drawn, not rendered: ink outlines, flat colour, halftone. No 3D shine.
- Shrink a test export to 64 px and check each game is still recognisable.
- Similar games are told apart: 15 Puzzle and 8 Puzzle, Color Sort and Water Sort and Ball Sort, Rush Hour and Unblock Me and Parking Jam, KenKen and Calcudoku, Peg Solitaire and Hi-Q.
