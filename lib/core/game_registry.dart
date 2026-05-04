import 'package:flutter/material.dart';
import '../games/game_01_twenty_forty_eight/game_screen.dart' as g01;
import '../games/game_02_sudoku/game_screen.dart' as g02;
import '../games/game_03_minesweeper/game_screen.dart' as g03;
import '../games/game_04_snake/game_screen.dart' as g04;
import '../games/game_05_tetris/game_screen.dart' as g05;
import '../games/game_06_fifteen_puzzle/game_screen.dart' as g06;
import '../games/game_07_connect_four/game_screen.dart' as g07;
import '../games/game_08_nonogram/game_screen.dart' as g08;
import '../games/game_09_wordle/game_screen.dart' as g09;
import '../games/game_10_lights_out/game_screen.dart' as g10;
import '../games/game_11_mastermind/game_screen.dart' as g11;
import '../games/game_12_flood_fill/game_screen.dart' as g12;
import '../games/game_13_flow_free/game_screen.dart' as g13;
import '../games/game_14_sokoban/game_screen.dart' as g14;
import '../games/game_17_memory_match/game_screen.dart' as g17;
import '../games/game_18_battleship/game_screen.dart' as g18;
import '../games/game_19_hangman/game_screen.dart' as g19;
import '../games/game_20_word_search/game_screen.dart' as g20;
import '../games/game_15_pipes/game_screen.dart' as g15;
import '../games/game_16_simon_says/game_screen.dart' as g16;
import '../games/game_21_crossword/game_screen.dart' as g21;
import '../games/game_22_number_puzzle/game_screen.dart' as g22;
import '../games/game_23_kakuro/game_screen.dart' as g23;
import '../games/game_24_hitori/game_screen.dart' as g24;
import '../games/game_25_nurikabe/game_screen.dart' as g25;
import '../games/game_26_slitherlink/game_screen.dart' as g26;
import '../games/game_27_akari/game_screen.dart' as g27;
import '../games/game_28_tents/game_screen.dart' as g28;
import '../games/game_29_picross_3d/game_screen.dart' as g29;
import '../games/game_30_kenken/game_screen.dart' as g30;
import '../games/game_31_alphametic/game_screen.dart' as g31;
import '../games/game_32_magic_square/game_screen.dart' as g32;
import '../games/game_33_logic_gates/game_screen.dart' as g33;
import '../games/game_34_nim/game_screen.dart' as g34;
import '../games/game_35_dots_and_boxes/game_screen.dart' as g35;
import '../games/game_36_tic_tac_toe/game_screen.dart' as g36;
import '../games/game_37_gomoku/game_screen.dart' as g37;
import '../games/game_38_reversi/game_screen.dart' as g38;
import '../games/game_39_chess_puzzles/game_screen.dart' as g39;
import '../games/game_40_checkers/game_screen.dart' as g40;
import '../games/game_41_mahjong_solitaire/game_screen.dart' as g41;
import '../games/game_42_solitaire/game_screen.dart' as g42;
import '../games/game_43_freecell/game_screen.dart' as g43;
import '../games/game_44_spider_solitaire/game_screen.dart' as g44;
import '../games/game_45_mancala/game_screen.dart' as g45;
import '../games/game_46_towers_of_hanoi/game_screen.dart' as g46;
import '../games/game_47_maze/game_screen.dart' as g47;
import '../games/game_48_path_finder/game_screen.dart' as g48;
import '../games/game_49_bridges/game_screen.dart' as g49;
import '../games/game_50_binary_puzzle/game_screen.dart' as g50;
import '../games/game_51_einstein_riddle/game_screen.dart' as g51;
import '../games/game_52_star_battle/game_screen.dart' as g52;
import '../games/game_53_thermometers/game_screen.dart' as g53;
import '../games/game_54_binairo/game_screen.dart' as g54;
import '../games/game_55_skyscraper/game_screen.dart' as g55;
import '../games/game_56_futoshiki/game_screen.dart' as g56;
import '../games/game_57_hidato/game_screen.dart' as g57;
import '../games/game_58_numbrix/game_screen.dart' as g58;
import '../games/game_59_calcudoku/game_screen.dart' as g59;
import '../games/game_60_suguru/game_screen.dart' as g60;
import '../games/game_61_galaxies/game_screen.dart' as g61;
import '../games/game_62_yin_yang/game_screen.dart' as g62;
import '../games/game_63_dominosa/game_screen.dart' as g63;
import '../games/game_64_masyu/game_screen.dart' as g64;
import '../games/game_65_creek/game_screen.dart' as g65;
import '../games/game_66_mochikoro/game_screen.dart' as g66;
import '../games/game_67_shakashaka/game_screen.dart' as g67;
import '../games/game_68_block_puzzle/game_screen.dart' as g68;
import '../games/game_69_tangram/game_screen.dart' as g69;
import '../games/game_70_pentomino/game_screen.dart' as g70;
import '../games/game_71_color_sort/game_screen.dart' as g71;
import '../games/game_72_water_sort/game_screen.dart' as g72;
import '../games/game_73_ball_sort/game_screen.dart' as g73;
import '../games/game_74_peg_solitaire/game_screen.dart' as g74;
import '../games/game_75_hi_q/game_screen.dart' as g75;
import '../games/game_76_rush_hour/game_screen.dart' as g76;
import '../games/game_77_unblock_me/game_screen.dart' as g77;
import '../games/game_78_parking_jam/game_screen.dart' as g78;
import '../games/game_79_logic_jigsaw/game_screen.dart' as g79;
import '../games/game_80_mirror_maze/game_screen.dart' as g80;
import '../games/game_81_laser_logic/game_screen.dart' as g81;
import '../games/game_82_number_cross/game_screen.dart' as g82;
import '../games/game_83_chain_sudoku/game_screen.dart' as g83;
import '../games/game_84_arrow_sudoku/game_screen.dart' as g84;
import '../games/game_85_killer_sudoku/game_screen.dart' as g85;
import '../games/game_86_queens_puzzle/game_screen.dart' as g86;
import '../games/game_87_knight_tour/game_screen.dart' as g87;
import '../games/game_88_map_coloring/game_screen.dart' as g88;
import '../games/game_89_graph_puzzle/game_screen.dart' as g89;
import '../games/game_90_set_game/game_screen.dart' as g90;
import '../games/game_91_math_24/game_screen.dart' as g91;
import '../games/game_92_countdown_numbers/game_screen.dart' as g92;
import '../games/game_93_sequence_guess/game_screen.dart' as g93;
import '../games/game_94_odd_one_out/game_screen.dart' as g94;
import '../games/game_95_pattern_lock/game_screen.dart' as g95;
import '../games/game_96_spatial_rotate/game_screen.dart' as g96;
import '../games/game_97_stroop_test/game_screen.dart' as g97;
import '../games/game_98_reaction_time/game_screen.dart' as g98;
import '../games/game_99_cipher_decode/game_screen.dart' as g99;
import '../games/game_100_sliding_maze/game_screen.dart' as g100;
class GameMeta {
  final int id;
  final String slug;
  final String name;
  final String category;
  final String description;
  final IconData icon;
  final Color color;
  final Widget Function() builder;

  const GameMeta({
    required this.id,
    required this.slug,
    required this.name,
    required this.category,
    required this.description,
    required this.icon,
    required this.color,
    required this.builder,
  });
}


final List<GameMeta> kGames = [
  GameMeta(id: 1, slug: 'twenty_forty_eight', name: '2048', category: 'Sliding', description: 'Merge tiles to reach 2048.', icon: Icons.grid_4x4, color: const Color(0xFFEDC22E), builder: () => const g01.GameScreen()),
  GameMeta(id: 2, slug: 'sudoku', name: 'Sudoku', category: 'Number', description: 'Fill digits 1–9 with no repeats per row, column, or box.', icon: Icons.table_chart, color: const Color(0xFF5C6BC0), builder: () => const g02.GameScreen()),
  GameMeta(id: 3, slug: 'minesweeper', name: 'Minesweeper', category: 'Deduction', description: 'Reveal cells and flag mines.', icon: Icons.warning_amber, color: const Color(0xFF78909C), builder: () => const g03.GameScreen()),
  GameMeta(id: 4, slug: 'snake', name: 'Snake', category: 'Arcade', description: 'Eat food, grow longer, avoid yourself.', icon: Icons.gesture, color: const Color(0xFF43A047), builder: () => const g04.GameScreen()),
  GameMeta(id: 5, slug: 'tetris', name: 'Tetris', category: 'Arcade', description: 'Stack falling tetrominoes and clear lines.', icon: Icons.view_column, color: const Color(0xFFE53935), builder: () => const g05.GameScreen()),
  GameMeta(id: 6, slug: 'fifteen_puzzle', name: '15 Puzzle', category: 'Sliding', description: 'Slide tiles 1–15 into order.', icon: Icons.apps, color: const Color(0xFF8E24AA), builder: () => const g06.GameScreen()),
  GameMeta(id: 7, slug: 'connect_four', name: 'Connect Four', category: 'Two-player', description: 'Drop discs to connect 4 in a row.', icon: Icons.circle, color: const Color(0xFFFB8C00), builder: () => const g07.GameScreen()),
  GameMeta(id: 8, slug: 'nonogram', name: 'Nonogram', category: 'Deduction', description: 'Fill cells by row/column run clues.', icon: Icons.grid_on, color: const Color(0xFF00ACC1), builder: () => const g08.GameScreen()),
  GameMeta(id: 9, slug: 'wordle', name: 'Wordle', category: 'Word', description: 'Guess the 5-letter word in 6 tries.', icon: Icons.text_fields, color: const Color(0xFF6AAA64), builder: () => const g09.GameScreen()),
  GameMeta(id: 10, slug: 'lights_out', name: 'Lights Out', category: 'Toggle', description: 'Toggle lights to turn them all off.', icon: Icons.lightbulb_outline, color: const Color(0xFFF9A825), builder: () => const g10.GameScreen()),
  GameMeta(id: 11, slug: 'mastermind', name: 'Mastermind', category: 'Deduction', description: 'Guess the secret 4-color code.', icon: Icons.lock, color: const Color(0xFFD81B60), builder: () => const g11.GameScreen()),
  GameMeta(id: 12, slug: 'flood_fill', name: 'Flood Fill', category: 'Strategy', description: 'Capture the whole grid by choosing colors.', icon: Icons.water_drop, color: const Color(0xFF1E88E5), builder: () => const g12.GameScreen()),
  GameMeta(id: 13, slug: 'flow_free', name: 'Flow Free', category: 'Path', description: 'Connect matching colored dots filling all cells.', icon: Icons.swap_calls, color: const Color(0xFF00897B), builder: () => const g13.GameScreen()),
  GameMeta(id: 14, slug: 'sokoban', name: 'Sokoban', category: 'Puzzle', description: 'Push boxes onto goal squares.', icon: Icons.inventory_2, color: const Color(0xFF6D4C41), builder: () => const g14.GameScreen()),
  GameMeta(id: 15, slug: 'pipes', name: 'Pipes', category: 'Rotation', description: 'Rotate pipe tiles to connect source to sink.', icon: Icons.plumbing, color: const Color(0xFF546E7A), builder: () => const g15.GameScreen()),
  GameMeta(id: 16, slug: 'simon_says', name: 'Simon Says', category: 'Memory', description: 'Repeat a growing color sequence.', icon: Icons.color_lens, color: const Color(0xFFFF7043), builder: () => const g16.GameScreen()),
  GameMeta(id: 17, slug: 'memory_match', name: 'Memory Match', category: 'Memory', description: 'Flip cards and find matching pairs.', icon: Icons.flip, color: const Color(0xFF7B1FA2), builder: () => const g17.GameScreen()),
  GameMeta(id: 18, slug: 'battleship', name: 'Battleship', category: 'Deduction', description: 'Sink the enemy fleet.', icon: Icons.directions_boat, color: const Color(0xFF1565C0), builder: () => const g18.GameScreen()),
  GameMeta(id: 19, slug: 'hangman', name: 'Hangman', category: 'Word', description: 'Guess the word before the hangman is drawn.', icon: Icons.person_outline, color: const Color(0xFF455A64), builder: () => const g19.GameScreen()),
  GameMeta(id: 20, slug: 'word_search', name: 'Word Search', category: 'Word', description: 'Find hidden words in a letter grid.', icon: Icons.search, color: const Color(0xFF2E7D32), builder: () => const g20.GameScreen()),
  GameMeta(id: 21, slug: 'crossword', name: 'Mini Crossword', category: 'Word', description: 'Solve a 5×5 crossword puzzle.', icon: Icons.extension, color: const Color(0xFF4527A0), builder: () => const g21.GameScreen()),
  GameMeta(id: 22, slug: 'number_puzzle', name: '8 Puzzle', category: 'Sliding', description: 'Slide 8 tiles into order.', icon: Icons.grid_3x3, color: const Color(0xFFAD1457), builder: () => const g22.GameScreen()),
  GameMeta(id: 23, slug: 'kakuro', name: 'Kakuro', category: 'Number', description: 'Fill digits so runs sum to clue values.', icon: Icons.calculate, color: const Color(0xFF00838F), builder: () => const g23.GameScreen()),
  GameMeta(id: 24, slug: 'hitori', name: 'Hitori', category: 'Deduction', description: 'Shade cells to eliminate duplicate numbers.', icon: Icons.block, color: const Color(0xFF37474F), builder: () => const g24.GameScreen()),
  GameMeta(id: 25, slug: 'nurikabe', name: 'Nurikabe', category: 'Deduction', description: 'Divide grid into islands and sea.', icon: Icons.waves, color: const Color(0xFF01579B), builder: () => const g25.GameScreen()),
  GameMeta(id: 26, slug: 'slitherlink', name: 'Slitherlink', category: 'Deduction', description: 'Draw a single closed loop satisfying number clues.', icon: Icons.loop, color: const Color(0xFF1B5E20), builder: () => const g26.GameScreen()),
  GameMeta(id: 27, slug: 'akari', name: 'Akari', category: 'Deduction', description: 'Place bulbs to illuminate every white cell.', icon: Icons.lightbulb, color: const Color(0xFFF57F17), builder: () => const g27.GameScreen()),
  GameMeta(id: 28, slug: 'tents', name: 'Tents', category: 'Deduction', description: 'Place tents adjacent to trees without touching.', icon: Icons.cabin, color: const Color(0xFF33691E), builder: () => const g28.GameScreen()),
  GameMeta(id: 29, slug: 'picross_3d', name: 'Picross Slice', category: 'Deduction', description: 'Reconstruct a shape from 3 strip puzzles.', icon: Icons.view_in_ar, color: const Color(0xFF4A148C), builder: () => const g29.GameScreen()),
  GameMeta(id: 30, slug: 'kenken', name: 'KenKen', category: 'Number', description: 'Fill the grid satisfying cage arithmetic.', icon: Icons.functions, color: const Color(0xFFBF360C), builder: () => const g30.GameScreen()),
  GameMeta(id: 31, slug: 'alphametic', name: 'Alphametics', category: 'Number', description: 'Decode letter-to-digit substitution puzzles.', icon: Icons.abc, color: const Color(0xFF0D47A1), builder: () => const g31.GameScreen()),
  GameMeta(id: 32, slug: 'magic_square', name: 'Magic Square', category: 'Number', description: 'Arrange numbers so all lines sum equally.', icon: Icons.auto_awesome_mosaic, color: const Color(0xFF1A237E), builder: () => const g32.GameScreen()),
  GameMeta(id: 33, slug: 'circuit_breaker', name: 'Logic Gates', category: 'Logic', description: 'Trace bit signals through AND/OR/NOT gates.', icon: Icons.memory, color: const Color(0xFF212121), builder: () => const g33.GameScreen()),
  GameMeta(id: 34, slug: 'nim', name: 'Nim', category: 'Strategy', description: 'Remove objects strategically to win.', icon: Icons.remove_circle_outline, color: const Color(0xFF880E4F), builder: () => const g34.GameScreen()),
  GameMeta(id: 35, slug: 'dots_and_boxes', name: 'Dots & Boxes', category: 'Two-player', description: 'Complete boxes to score points.', icon: Icons.border_all, color: const Color(0xFF006064), builder: () => const g35.GameScreen()),
  GameMeta(id: 36, slug: 'tic_tac_toe', name: 'Tic-Tac-Toe', category: 'Two-player', description: 'Get three in a row.', icon: Icons.close, color: const Color(0xFF6A1B9A), builder: () => const g36.GameScreen()),
  GameMeta(id: 37, slug: 'gomoku', name: 'Gomoku', category: 'Two-player', description: 'First to connect 5 in a row on a 15×15 board.', icon: Icons.radio_button_unchecked, color: const Color(0xFF263238), builder: () => const g37.GameScreen()),
  GameMeta(id: 38, slug: 'reversi', name: 'Reversi', category: 'Two-player', description: 'Flip opponent discs to dominate the board.', icon: Icons.brightness_1, color: const Color(0xFF1B5E20), builder: () => const g38.GameScreen()),
  GameMeta(id: 39, slug: 'chess_puzzles', name: 'Chess Puzzles', category: 'Chess', description: 'Solve mate-in-1 and mate-in-2 puzzles.', icon: Icons.sports_esports, color: const Color(0xFF3E2723), builder: () => const g39.GameScreen()),
  GameMeta(id: 40, slug: 'checkers', name: 'Checkers', category: 'Two-player', description: 'Capture all opponent pieces.', icon: Icons.lens, color: const Color(0xFF4E342E), builder: () => const g40.GameScreen()),
  GameMeta(id: 41, slug: 'mahjong_solitaire', name: 'Mahjong Solitaire', category: 'Matching', description: 'Remove matching free tile pairs.', icon: Icons.auto_awesome, color: const Color(0xFFE65100), builder: () => const g41.GameScreen()),
  GameMeta(id: 42, slug: 'solitaire', name: 'Klondike Solitaire', category: 'Card', description: 'Build four suit foundations from Ace to King.', icon: Icons.style, color: const Color(0xFF880E4F), builder: () => const g42.GameScreen()),
  GameMeta(id: 43, slug: 'freecell', name: 'FreeCell', category: 'Card', description: 'Clear all cards using four free cells.', icon: Icons.filter_4, color: const Color(0xFF006064), builder: () => const g43.GameScreen()),
  GameMeta(id: 44, slug: 'spider_solitaire', name: 'Spider Solitaire', category: 'Card', description: 'Build and remove complete suit sequences.', icon: Icons.bug_report, color: const Color(0xFF1A237E), builder: () => const g44.GameScreen()),
  GameMeta(id: 45, slug: 'mancala', name: 'Mancala', category: 'Strategy', description: 'Sow stones to fill your store.', icon: Icons.grain, color: const Color(0xFF6D4C41), builder: () => const g45.GameScreen()),
  GameMeta(id: 46, slug: 'towers_of_hanoi', name: 'Towers of Hanoi', category: 'Puzzle', description: 'Move the disc stack to another peg.', icon: Icons.stacked_bar_chart, color: const Color(0xFF4527A0), builder: () => const g46.GameScreen()),
  GameMeta(id: 47, slug: 'maze', name: 'Maze', category: 'Navigation', description: 'Navigate a procedurally generated maze.', icon: Icons.crop_square, color: const Color(0xFF37474F), builder: () => const g47.GameScreen()),
  GameMeta(id: 48, slug: 'path_finder', name: 'Shortest Path', category: 'Graph', description: 'Visualize BFS/A* finding the shortest path.', icon: Icons.route, color: const Color(0xFF0277BD), builder: () => const g48.GameScreen()),
  GameMeta(id: 49, slug: 'bridges', name: 'Bridges', category: 'Deduction', description: 'Connect islands with the right number of bridges.', icon: Icons.account_tree, color: const Color(0xFF00695C), builder: () => const g49.GameScreen()),
  GameMeta(id: 50, slug: 'binary_puzzle', name: 'Binary Puzzle', category: 'Logic', description: 'Fill 0s and 1s satisfying balance and uniqueness.', icon: Icons.code, color: const Color(0xFF212121), builder: () => const g50.GameScreen()),
  GameMeta(id: 51, slug: 'einstein_riddle', name: "Einstein's Riddle", category: 'Logic', description: 'Deduce who owns the fish from clues.', icon: Icons.psychology, color: const Color(0xFF1565C0), builder: () => const g51.GameScreen()),
  GameMeta(id: 52, slug: 'star_battle', name: 'Star Battle', category: 'Deduction', description: 'Place 2 stars per row, column, and region.', icon: Icons.star_border, color: const Color(0xFFF9A825), builder: () => const g52.GameScreen()),
  GameMeta(id: 53, slug: 'thermometers', name: 'Thermometers', category: 'Deduction', description: 'Fill thermometers matching row/column counts.', icon: Icons.thermostat, color: const Color(0xFFD32F2F), builder: () => const g53.GameScreen()),
  GameMeta(id: 54, slug: 'binairo', name: 'Binairo', category: 'Logic', description: '6×6 binary grid puzzle with balance rules.', icon: Icons.toggle_on, color: const Color(0xFF00838F), builder: () => const g54.GameScreen()),
  GameMeta(id: 55, slug: 'skyscraper', name: 'Skyscrapers', category: 'Number', description: 'Fill heights so edge visibility clues match.', icon: Icons.business, color: const Color(0xFF37474F), builder: () => const g55.GameScreen()),
  GameMeta(id: 56, slug: 'futoshiki', name: 'Futoshiki', category: 'Number', description: 'Fill digits satisfying inequality constraints.', icon: Icons.compare_arrows, color: const Color(0xFF6A1B9A), builder: () => const g56.GameScreen()),
  GameMeta(id: 57, slug: 'hidato', name: 'Hidato', category: 'Number', description: 'Place consecutive numbers with diagonal adjacency.', icon: Icons.format_list_numbered, color: const Color(0xFF1B5E20), builder: () => const g57.GameScreen()),
  GameMeta(id: 58, slug: 'numbrix', name: 'Numbrix', category: 'Number', description: 'Place consecutive numbers orthogonally adjacent.', icon: Icons.linear_scale, color: const Color(0xFF0D47A1), builder: () => const g58.GameScreen()),
  GameMeta(id: 59, slug: 'calcudoku', name: 'Calcudoku', category: 'Number', description: 'Cage arithmetic with no digit repeats.', icon: Icons.calculate, color: const Color(0xFFBF360C), builder: () => const g59.GameScreen()),
  GameMeta(id: 60, slug: 'suguru', name: 'Suguru', category: 'Number', description: 'Fill regions 1–N, no same digit adjacent.', icon: Icons.interests, color: const Color(0xFF4A148C), builder: () => const g60.GameScreen()),
  GameMeta(id: 61, slug: 'galaxies', name: 'Galaxies', category: 'Deduction', description: 'Create rotationally-symmetric regions around dots.', icon: Icons.blur_circular, color: const Color(0xFF283593), builder: () => const g61.GameScreen()),
  GameMeta(id: 62, slug: 'yin_yang', name: 'Yin-Yang', category: 'Deduction', description: 'Color cells black/white; each color stays connected.', icon: Icons.brightness_medium, color: const Color(0xFF212121), builder: () => const g62.GameScreen()),
  GameMeta(id: 63, slug: 'dominosa', name: 'Dominosa', category: 'Deduction', description: 'Find the hidden domino tiling of a number grid.', icon: Icons.view_agenda, color: const Color(0xFF00695C), builder: () => const g63.GameScreen()),
  GameMeta(id: 64, slug: 'loop_finder', name: 'Masyu', category: 'Deduction', description: 'Draw a loop obeying white and black circle rules.', icon: Icons.panorama_fish_eye, color: const Color(0xFF880E4F), builder: () => const g64.GameScreen()),
  GameMeta(id: 65, slug: 'creek', name: 'Creek', category: 'Deduction', description: 'Shade cells so water flows; corner clues constrain shading.', icon: Icons.water, color: const Color(0xFF1565C0), builder: () => const g65.GameScreen()),
  GameMeta(id: 66, slug: 'mochikoro', name: 'Mochikoro', category: 'Deduction', description: 'Shade rectangular islands each containing one size number.', icon: Icons.crop_square, color: const Color(0xFF4E342E), builder: () => const g66.GameScreen()),
  GameMeta(id: 67, slug: 'shakashaka', name: 'Shakashaka', category: 'Deduction', description: 'Place triangles forming white rectangles.', icon: Icons.change_history, color: const Color(0xFF006064), builder: () => const g67.GameScreen()),
  GameMeta(id: 68, slug: 'block_puzzle', name: 'Block Puzzle', category: 'Fitting', description: 'Drag polyomino blocks to fill lines on a 10×10 grid.', icon: Icons.dashboard, color: const Color(0xFF1A237E), builder: () => const g68.GameScreen()),
  GameMeta(id: 69, slug: 'tangram', name: 'Tangram', category: 'Spatial', description: 'Arrange 7 pieces to fill a silhouette.', icon: Icons.category, color: const Color(0xFFE65100), builder: () => const g69.GameScreen()),
  GameMeta(id: 70, slug: 'pentomino', name: 'Pentomino Fit', category: 'Fitting', description: 'Pack all 12 pentominoes into a rectangle.', icon: Icons.grid_view, color: const Color(0xFF33691E), builder: () => const g70.GameScreen()),
  GameMeta(id: 71, slug: 'color_sort', name: 'Color Sort', category: 'Sorting', description: 'Pour liquid to sort each tube by color.', icon: Icons.science, color: const Color(0xFF6A1B9A), builder: () => const g71.GameScreen()),
  GameMeta(id: 72, slug: 'water_sort', name: 'Water Sort', category: 'Sorting', description: 'Sort 4-segment tubes of colored liquid.', icon: Icons.opacity, color: const Color(0xFF0277BD), builder: () => const g72.GameScreen()),
  GameMeta(id: 73, slug: 'ball_sort', name: 'Ball Sort', category: 'Sorting', description: 'Move balls to sort each tube by color.', icon: Icons.fiber_manual_record, color: const Color(0xFFAD1457), builder: () => const g73.GameScreen()),
  GameMeta(id: 74, slug: 'peg_solitaire', name: 'Peg Solitaire', category: 'Jumping', description: 'Jump pegs to leave only one in the center.', icon: Icons.golf_course, color: const Color(0xFF37474F), builder: () => const g74.GameScreen()),
  GameMeta(id: 75, slug: 'hi_q', name: 'Hi-Q', category: 'Jumping', description: 'Diamond board peg solitaire variant.', icon: Icons.diamond, color: const Color(0xFF4527A0), builder: () => const g75.GameScreen()),
  GameMeta(id: 76, slug: 'rush_hour', name: 'Rush Hour', category: 'Sliding', description: 'Slide cars to free the red car from the traffic jam.', icon: Icons.directions_car, color: const Color(0xFFD32F2F), builder: () => const g76.GameScreen()),
  GameMeta(id: 77, slug: 'unblock_me', name: 'Unblock Me', category: 'Sliding', description: 'Slide blocks to unblock the exit piece.', icon: Icons.open_with, color: const Color(0xFFF57F17), builder: () => const g77.GameScreen()),
  GameMeta(id: 78, slug: 'parking_jam', name: 'Parking Jam', category: 'Sliding', description: 'Slide cars out of a parking lot.', icon: Icons.local_parking, color: const Color(0xFF558B2F), builder: () => const g78.GameScreen()),
  GameMeta(id: 79, slug: 'jigsaw_logic', name: 'Logic Jigsaw', category: 'Spatial', description: 'Rotate pieces so all shared edges match.', icon: Icons.extension, color: const Color(0xFF00695C), builder: () => const g79.GameScreen()),
  GameMeta(id: 80, slug: 'mirror_maze', name: 'Mirror Maze', category: 'Optics', description: 'Place mirrors to direct laser beams to targets.', icon: Icons.flip_camera_android, color: const Color(0xFF0D47A1), builder: () => const g80.GameScreen()),
  GameMeta(id: 81, slug: 'laser_logic', name: 'Laser Box', category: 'Optics', description: 'Deduce hidden mirrors from laser entry/exit points.', icon: Icons.highlight, color: const Color(0xFF212121), builder: () => const g81.GameScreen()),
  GameMeta(id: 82, slug: 'number_cross', name: 'Number Cross', category: 'Number', description: 'Remove numbers leaving unique rows/cols with target sums.', icon: Icons.cancel, color: const Color(0xFF880E4F), builder: () => const g82.GameScreen()),
  GameMeta(id: 83, slug: 'chain_sudoku', name: 'Jigsaw Sudoku', category: 'Number', description: 'Sudoku with irregular jigsaw-shaped regions.', icon: Icons.dashboard_customize, color: const Color(0xFF1A237E), builder: () => const g83.GameScreen()),
  GameMeta(id: 84, slug: 'arrow_sudoku', name: 'Arrow Sudoku', category: 'Number', description: 'Sudoku where arrow digits sum to their circle.', icon: Icons.arrow_forward, color: const Color(0xFF006064), builder: () => const g84.GameScreen()),
  GameMeta(id: 85, slug: 'killer_sudoku', name: 'Killer Sudoku', category: 'Number', description: 'Sudoku with cage sum constraints.', icon: Icons.numbers, color: const Color(0xFFB71C1C), builder: () => const g85.GameScreen()),
  GameMeta(id: 86, slug: 'queens_puzzle', name: 'N-Queens', category: 'Logic', description: 'Place N queens so none attack each other.', icon: Icons.border_outer, color: const Color(0xFF4A148C), builder: () => const g86.GameScreen()),
  GameMeta(id: 87, slug: 'knight_tour', name: "Knight's Tour", category: 'Graph', description: 'Visit every square exactly once with a knight.', icon: Icons.directions_walk, color: const Color(0xFF263238), builder: () => const g87.GameScreen()),
  GameMeta(id: 88, slug: 'map_coloring', name: 'Map Coloring', category: 'Graph', description: 'Color a map with 4 colors; no adjacent same color.', icon: Icons.map, color: const Color(0xFF33691E), builder: () => const g88.GameScreen()),
  GameMeta(id: 89, slug: 'graph_puzzle', name: 'Euler Path', category: 'Graph', description: 'Trace all edges exactly once without lifting the pen.', icon: Icons.timeline, color: const Color(0xFF00695C), builder: () => const g89.GameScreen()),
  GameMeta(id: 90, slug: 'set_game', name: 'SET', category: 'Pattern', description: 'Find sets of 3 cards where each attribute is uniform or all-different.', icon: Icons.filter_3, color: const Color(0xFF1565C0), builder: () => const g90.GameScreen()),
  GameMeta(id: 91, slug: 'math_24', name: '24 Game', category: 'Math', description: 'Use 4 numbers with arithmetic to make 24.', icon: Icons.exposure, color: const Color(0xFFE65100), builder: () => const g91.GameScreen()),
  GameMeta(id: 92, slug: 'countdown_numbers', name: 'Countdown Numbers', category: 'Math', description: 'Reach a 3-digit target using 6 numbers.', icon: Icons.timer, color: const Color(0xFF6A1B9A), builder: () => const g92.GameScreen()),
  GameMeta(id: 93, slug: 'sequence_guess', name: 'Sequence Guess', category: 'Pattern', description: 'Predict the next term in a number sequence.', icon: Icons.trending_up, color: const Color(0xFF0277BD), builder: () => const g93.GameScreen()),
  GameMeta(id: 94, slug: 'odd_one_out', name: 'Odd One Out', category: 'Pattern', description: 'Tap the item that does not belong.', icon: Icons.not_interested, color: const Color(0xFFD81B60), builder: () => const g94.GameScreen()),
  GameMeta(id: 95, slug: 'pattern_lock', name: 'Pattern Lock', category: 'Memory', description: 'Memorize and reproduce a dot-grid pattern.', icon: Icons.pattern, color: const Color(0xFF37474F), builder: () => const g95.GameScreen()),
  GameMeta(id: 96, slug: 'spatial_rotate', name: 'Mental Rotation', category: 'Spatial', description: 'Identify the correctly rotated shape.', icon: Icons.rotate_90_degrees_ccw, color: const Color(0xFF1B5E20), builder: () => const g96.GameScreen()),
  GameMeta(id: 97, slug: 'stroop_test', name: 'Stroop Challenge', category: 'Cognitive', description: 'Tap the font color, ignoring the word text.', icon: Icons.palette, color: const Color(0xFFF9A825), builder: () => const g97.GameScreen()),
  GameMeta(id: 98, slug: 'reaction_time', name: 'Reaction Time', category: 'Cognitive', description: 'Tap the flash as fast as possible.', icon: Icons.bolt, color: const Color(0xFFD32F2F), builder: () => const g98.GameScreen()),
  GameMeta(id: 99, slug: 'cipher_decode', name: 'Cipher Decoder', category: 'Word', description: 'Decode substitution cipher phrases.', icon: Icons.vpn_key, color: const Color(0xFF4527A0), builder: () => const g99.GameScreen()),
  GameMeta(id: 100, slug: 'sliding_maze', name: 'Sliding Maze', category: 'Sliding', description: 'Roll a ball through a maze by swiping.', icon: Icons.sports_handball, color: const Color(0xFF00838F), builder: () => const g100.GameScreen()),
];
