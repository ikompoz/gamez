// Guards CLAUDE.md's localization rule: what the player reads comes from
// lib/l10n/app_<locale>.arb, never from English written into the code.
//
// The games are being moved onto the ARB files in batches (docs/L10N_PLAN.md).
// [kNotYetLocalized] lists the game folders still to do. When a folder is
// done the second test fails until it is taken off, so the list only ever
// shrinks. Nothing may be added to it.
//
// A literal that is not copy (a key, a symbol, a font name) can be marked
// with a trailing `// l10n-ignore` comment on its line.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'hardcoded_strings.dart';

/// Game folders under lib/games/ whose strings are still English in code.
const kNotYetLocalized = <String>{
  'game_01_twenty_forty_eight', 'game_02_sudoku', 'game_03_minesweeper', //
  'game_04_snake', 'game_05_tetris', 'game_06_fifteen_puzzle', //
  'game_07_connect_four', 'game_08_nonogram', 'game_09_wordle', //
  'game_10_lights_out', 'game_11_mastermind', 'game_12_flood_fill', //
  'game_13_flow_free', 'game_14_sokoban', 'game_15_pipes', //
  'game_16_simon_says', 'game_17_memory_match', 'game_18_battleship', //
  'game_19_hangman', 'game_20_word_search', 'game_21_crossword', //
  'game_22_number_puzzle', 'game_23_kakuro', 'game_24_hitori', //
  'game_25_nurikabe', 'game_26_slitherlink', 'game_27_akari', //
  'game_28_tents', 'game_29_picross_3d', 'game_30_kenken', //
  'game_31_alphametic', 'game_32_magic_square', 'game_33_logic_gates', //
  'game_34_nim', 'game_35_dots_and_boxes', 'game_36_tic_tac_toe', //
  'game_37_gomoku', 'game_38_reversi', 'game_39_chess_puzzles', //
  'game_40_checkers', 'game_41_mahjong_solitaire', 'game_42_solitaire', //
  'game_43_freecell', 'game_44_spider_solitaire', 'game_45_mancala', //
  'game_46_towers_of_hanoi', 'game_47_maze', 'game_48_path_finder', //
  'game_49_bridges', 'game_50_binary_puzzle', 'game_51_einstein_riddle', //
  'game_52_star_battle', 'game_53_thermometers', 'game_54_binairo', //
  'game_55_skyscraper', 'game_56_futoshiki', 'game_57_hidato', //
  'game_58_numbrix', 'game_59_calcudoku', 'game_60_suguru', //
  'game_61_galaxies', 'game_62_yin_yang', 'game_63_dominosa', //
  'game_64_masyu', 'game_65_creek', 'game_66_mochikoro', //
  'game_67_shakashaka', 'game_68_block_puzzle', 'game_69_tangram', //
  'game_70_pentomino', 'game_71_color_sort', 'game_72_water_sort', //
  'game_73_ball_sort', 'game_74_peg_solitaire', 'game_75_hi_q', //
  'game_76_rush_hour', 'game_77_unblock_me', 'game_78_parking_jam', //
  'game_79_logic_jigsaw', 'game_80_mirror_maze', 'game_81_laser_logic', //
  'game_82_number_cross', 'game_83_chain_sudoku', 'game_84_arrow_sudoku', //
  'game_85_killer_sudoku', 'game_86_queens_puzzle', 'game_87_knight_tour', //
  'game_88_map_coloring', 'game_89_graph_puzzle', 'game_90_set_game', //
  'game_91_math_24', 'game_92_countdown_numbers', 'game_93_sequence_guess', //
  'game_94_odd_one_out', 'game_95_pattern_lock', 'game_96_spatial_rotate', //
  'game_97_stroop_test', 'game_98_reaction_time', 'game_99_cipher_decode', //
  'game_100_sliding_maze', 'game_placeholder', //
};

/// Files that hold English on purpose, and why.
const _english = <String, String>{
  'lib/core/game_registry.dart':
      "the registry keeps each game's English record; players see "
      'lib/l10n/game_texts.dart',
  'lib/core/feedback/feedback.dart':
      'the subject and technical details are read by the developers',
  'lib/l10n/l10n.dart': "each language's own name for itself",
  'lib/main.dart': 'font family names',
  'lib/app/looks/look_type.dart': 'font family names',
  'lib/app/looks/specs/comic_look.dart': 'font family names',
};

String? _gameFolder(String path) =>
    RegExp(r'^lib/games/([^/]+)/').firstMatch(path)?.group(1);

void main() {
  final root = Directory.current.path;
  final findings = [for (final f in uiFiles(root)) ...scanFile(f, root: root)];

  test('no English in code outside the games still to localize', () {
    final stray = findings.where((f) {
      if (_english.containsKey(f.file)) return false;
      final folder = _gameFolder(f.file);
      return folder == null || !kNotYetLocalized.contains(folder);
    }).toList();
    expect(
      stray,
      isEmpty,
      reason:
          'Put these in lib/l10n/app_en.arb and its 10 translations '
          '(dart run tool/l10n_add.dart), or mark a literal that is not copy '
          'with // l10n-ignore:\n${stray.take(40).join('\n')}'
          "${stray.length > 40 ? '\n…and ${stray.length - 40} more' : ''}",
    );
  });

  test('every folder on the pending list still has English to move', () {
    final pending = {
      for (final f in findings) ?_gameFolder(f.file),
    }.intersection(kNotYetLocalized);
    final done = kNotYetLocalized.difference(pending);
    expect(
      done,
      isEmpty,
      reason:
          'These folders are localized: take them off kNotYetLocalized: '
          '${(done.toList()..sort()).join(', ')}',
    );
  });

  test('every pending folder exists', () {
    for (final folder in kNotYetLocalized) {
      expect(
        Directory('lib/games/$folder').existsSync(),
        isTrue,
        reason: '$folder is on kNotYetLocalized but not in lib/games/',
      );
    }
  });
}
