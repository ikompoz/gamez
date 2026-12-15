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

/// A level. Its [id] is not shown: the screen names it in the player's
/// language (`sokobanLevelName`).
class SokobanLevel {
  final String id;
  final List<String> rows;

  const SokobanLevel({required this.id, required this.rows});
}

/// Levels in rough order of difficulty.
///
/// CLAUDE.md asks for 10+; the game shipped with four.
const List<SokobanLevel> kSokobanLevels = [
  SokobanLevel(id: 'first-steps', rows: ['#####', '#@\$.#', '#####']),
  SokobanLevel(
    id: 'two-boxes',
    rows: ['######', '#@ \$.#', '#  \$.#', '######'],
  ),
  SokobanLevel(
    id: 'corner-store',
    rows: ['######', '#.   #', '# \$  #', '#  @ #', '#    #', '######'],
  ),
  SokobanLevel(
    id: 'side-by-side',
    rows: ['#######', '#     #', '# \$\$  #', '# ..  #', '#  @  #', '#######'],
  ),
  SokobanLevel(
    id: 'corridor',
    rows: ['#######', '#.    #', '#.\$\$ @#', '#     #', '#######'],
  ),
  SokobanLevel(
    id: 'crossing',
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
    id: 'three-in-a-row',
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
    id: 'around-the-block',
    rows: ['#######', '#.    #', '# \$## #', '# \$  .#', '#  @  #', '#######'],
  ),
  SokobanLevel(
    id: 'pantry',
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
    id: 'zig-zag',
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
    id: 'four-corners',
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
    id: 'warehouse',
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
