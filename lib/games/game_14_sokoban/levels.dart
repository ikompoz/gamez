/// Curated Sokoban levels.
///
/// Sokoban is PSPACE-complete and randomly generated levels are notoriously
/// poor — they tend to be either trivial or unsolvable, with no middle
/// ground. A hand-checked set is the right answer here, unlike the grid
/// puzzles elsewhere in this app where generation works well.
///
/// Notation, one string per row:
///   `#` wall, ` ` or `-` floor, `.` goal,
///   `$` box, `*` box already on a goal,
///   `@` player, `+` player standing on a goal.
///
/// This is the standard XSB format used by the Sokoban community, so levels
/// can be checked against external solvers.
library;

/// A named level.
class SokobanLevel {
  final String name;
  final List<String> rows;

  const SokobanLevel({required this.name, required this.rows});
}

/// Levels in rough order of difficulty.
///
/// CLAUDE.md asks for 10+; the game shipped with four.
const List<SokobanLevel> kSokobanLevels = [
  SokobanLevel(
    name: 'First Steps',
    rows: [
      '#####',
      '#@\$.#',
      '#####',
    ],
  ),
  SokobanLevel(
    name: 'Two Boxes',
    rows: [
      '######',
      '#@ \$.#',
      '#  \$.#',
      '######',
    ],
  ),
  SokobanLevel(
    name: 'Corner Store',
    rows: [
      '######',
      '#.   #',
      '# \$  #',
      '#  @ #',
      '#    #',
      '######',
    ],
  ),
  SokobanLevel(
    name: 'Side by Side',
    rows: [
      '#######',
      '#     #',
      '# \$\$  #',
      '# ..  #',
      '#  @  #',
      '#######',
    ],
  ),
  SokobanLevel(
    name: 'The Corridor',
    rows: [
      '#######',
      '#.    #',
      '#.\$\$ @#',
      '#     #',
      '#######',
    ],
  ),
  SokobanLevel(
    name: 'Crossing',
    rows: [
      '#######',
      '#  .  #',
      '#  \$  #',
      '#.\$@\$.#',
      '#  \$  #',
      '#  .  #',
      '#######',
    ],
  ),
  SokobanLevel(
    name: 'Three in a Row',
    rows: [
      '#######',
      '#  @  #',
      '#     #',
      '# \$\$\$ #',
      '# ... #',
      '#     #',
      '#######',
    ],
  ),
  SokobanLevel(
    name: 'Around the Block',
    rows: [
      '#######',
      '#.    #',
      '# \$## #',
      '# \$  .#',
      '#  @  #',
      '#######',
    ],
  ),
  SokobanLevel(
    name: 'The Pantry',
    rows: [
      '########',
      '#      #',
      '# \$  . #',
      '# \$  . #',
      '# \$  . #',
      '#  @   #',
      '########',
    ],
  ),
  SokobanLevel(
    name: 'Zig Zag',
    rows: [
      '########',
      '#      #',
      '# \$  . #',
      '# \$  . #',
      '#   @  #',
      '########',
    ],
  ),
  SokobanLevel(
    name: 'Four Corners',
    rows: [
      '#######',
      '#.   .#',
      '# \$ \$ #',
      '#  @  #',
      '# \$ \$ #',
      '#.   .#',
      '#######',
    ],
  ),
  SokobanLevel(
    name: 'The Warehouse',
    rows: [
      '########',
      '#   #  #',
      '# \$\$   #',
      '# .. @ #',
      '#      #',
      '########',
    ],
  ),
];
