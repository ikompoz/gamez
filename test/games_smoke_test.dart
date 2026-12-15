// Widget smoke tests: verify every game screen renders without crashing.
// Each test pumps the GameScreen widget and checks that a Scaffold is present.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:gamez/games/game_01_twenty_forty_eight/game_screen.dart' as g01;
import 'package:gamez/games/game_02_sudoku/game_screen.dart' as g02;
import 'package:gamez/games/game_03_minesweeper/game_screen.dart' as g03;
import 'package:gamez/games/game_04_snake/game_screen.dart' as g04;
import 'package:gamez/games/game_05_tetris/game_screen.dart' as g05;
import 'package:gamez/games/game_06_fifteen_puzzle/game_screen.dart' as g06;
import 'package:gamez/games/game_07_connect_four/game_screen.dart' as g07;
import 'package:gamez/games/game_08_nonogram/game_screen.dart' as g08;
import 'package:gamez/games/game_09_wordle/game_screen.dart' as g09;
import 'package:gamez/games/game_10_lights_out/game_screen.dart' as g10;
import 'package:gamez/games/game_11_mastermind/game_screen.dart' as g11;
import 'package:gamez/games/game_12_flood_fill/game_screen.dart' as g12;
import 'package:gamez/games/game_13_flow_free/game_screen.dart' as g13;
import 'package:gamez/games/game_14_sokoban/game_screen.dart' as g14;
import 'package:gamez/games/game_15_pipes/game_screen.dart' as g15;
import 'package:gamez/games/game_16_simon_says/game_screen.dart' as g16;
import 'package:gamez/games/game_17_memory_match/game_screen.dart' as g17;
import 'package:gamez/games/game_18_battleship/game_screen.dart' as g18;
import 'package:gamez/games/game_19_hangman/game_screen.dart' as g19;
import 'package:gamez/games/game_20_word_search/game_screen.dart' as g20;
import 'package:gamez/games/game_21_crossword/game_screen.dart' as g21;
import 'package:gamez/games/game_22_number_puzzle/game_screen.dart' as g22;
import 'package:gamez/games/game_23_kakuro/game_screen.dart' as g23;
import 'package:gamez/games/game_24_hitori/game_screen.dart' as g24;
import 'package:gamez/games/game_25_nurikabe/game_screen.dart' as g25;
import 'package:gamez/games/game_26_slitherlink/game_screen.dart' as g26;
import 'package:gamez/games/game_27_akari/game_screen.dart' as g27;
import 'package:gamez/games/game_28_tents/game_screen.dart' as g28;
import 'package:gamez/games/game_29_picross_3d/game_screen.dart' as g29;
import 'package:gamez/games/game_30_kenken/game_screen.dart' as g30;
import 'package:gamez/games/game_31_alphametic/game_screen.dart' as g31;
import 'package:gamez/games/game_32_magic_square/game_screen.dart' as g32;
import 'package:gamez/games/game_33_logic_gates/game_screen.dart' as g33;
import 'package:gamez/games/game_34_nim/game_screen.dart' as g34;
import 'package:gamez/games/game_35_dots_and_boxes/game_screen.dart' as g35;
import 'package:gamez/games/game_36_tic_tac_toe/game_screen.dart' as g36;
import 'package:gamez/games/game_37_gomoku/game_screen.dart' as g37;
import 'package:gamez/games/game_38_reversi/game_screen.dart' as g38;
import 'package:gamez/games/game_39_chess_puzzles/game_screen.dart' as g39;
import 'package:gamez/games/game_40_checkers/game_screen.dart' as g40;
import 'package:gamez/games/game_41_mahjong_solitaire/game_screen.dart' as g41;
import 'package:gamez/games/game_42_solitaire/game_screen.dart' as g42;
import 'package:gamez/games/game_43_freecell/game_screen.dart' as g43;
import 'package:gamez/games/game_44_spider_solitaire/game_screen.dart' as g44;
import 'package:gamez/games/game_45_mancala/game_screen.dart' as g45;
import 'package:gamez/games/game_46_towers_of_hanoi/game_screen.dart' as g46;
import 'package:gamez/games/game_47_maze/game_screen.dart' as g47;
import 'package:gamez/games/game_48_path_finder/game_screen.dart' as g48;
import 'package:gamez/games/game_49_bridges/game_screen.dart' as g49;
import 'package:gamez/games/game_50_binary_puzzle/game_screen.dart' as g50;
import 'package:gamez/games/game_51_einstein_riddle/game_screen.dart' as g51;
import 'package:gamez/games/game_52_star_battle/game_screen.dart' as g52;
import 'package:gamez/games/game_53_thermometers/game_screen.dart' as g53;
import 'package:gamez/games/game_54_binairo/game_screen.dart' as g54;
import 'package:gamez/games/game_55_skyscraper/game_screen.dart' as g55;
import 'package:gamez/games/game_56_futoshiki/game_screen.dart' as g56;
import 'package:gamez/games/game_57_hidato/game_screen.dart' as g57;
import 'package:gamez/games/game_58_numbrix/game_screen.dart' as g58;
import 'package:gamez/games/game_59_calcudoku/game_screen.dart' as g59;
import 'package:gamez/games/game_60_suguru/game_screen.dart' as g60;
import 'package:gamez/games/game_61_galaxies/game_screen.dart' as g61;
import 'package:gamez/games/game_62_yin_yang/game_screen.dart' as g62;
import 'package:gamez/games/game_63_dominosa/game_screen.dart' as g63;
import 'package:gamez/games/game_64_masyu/game_screen.dart' as g64;
import 'package:gamez/games/game_65_creek/game_screen.dart' as g65;
import 'package:gamez/games/game_66_mochikoro/game_screen.dart' as g66;
import 'package:gamez/games/game_67_shakashaka/game_screen.dart' as g67;
import 'package:gamez/games/game_68_block_puzzle/game_screen.dart' as g68;
import 'package:gamez/games/game_69_tangram/game_screen.dart' as g69;
import 'package:gamez/games/game_70_pentomino/game_screen.dart' as g70;
import 'package:gamez/games/game_71_color_sort/game_screen.dart' as g71;
import 'package:gamez/games/game_72_water_sort/game_screen.dart' as g72;
import 'package:gamez/games/game_73_ball_sort/game_screen.dart' as g73;
import 'package:gamez/games/game_74_peg_solitaire/game_screen.dart' as g74;
import 'package:gamez/games/game_75_hi_q/game_screen.dart' as g75;
import 'package:gamez/games/game_76_rush_hour/game_screen.dart' as g76;
import 'package:gamez/games/game_77_unblock_me/game_screen.dart' as g77;
import 'package:gamez/games/game_78_parking_jam/game_screen.dart' as g78;
import 'package:gamez/games/game_79_logic_jigsaw/game_screen.dart' as g79;
import 'package:gamez/games/game_80_mirror_maze/game_screen.dart' as g80;
import 'package:gamez/games/game_81_laser_logic/game_screen.dart' as g81;
import 'package:gamez/games/game_82_number_cross/game_screen.dart' as g82;
import 'package:gamez/games/game_83_chain_sudoku/game_screen.dart' as g83;
import 'package:gamez/games/game_84_arrow_sudoku/game_screen.dart' as g84;
import 'package:gamez/games/game_85_killer_sudoku/game_screen.dart' as g85;
import 'package:gamez/games/game_86_queens_puzzle/game_screen.dart' as g86;
import 'package:gamez/games/game_87_knight_tour/game_screen.dart' as g87;
import 'package:gamez/games/game_88_map_coloring/game_screen.dart' as g88;
import 'package:gamez/games/game_89_graph_puzzle/game_screen.dart' as g89;
import 'package:gamez/games/game_90_set_game/game_screen.dart' as g90;
import 'package:gamez/games/game_91_math_24/game_screen.dart' as g91;
import 'package:gamez/games/game_92_countdown_numbers/game_screen.dart' as g92;
import 'package:gamez/games/game_93_sequence_guess/game_screen.dart' as g93;
import 'package:gamez/games/game_94_odd_one_out/game_screen.dart' as g94;
import 'package:gamez/games/game_95_pattern_lock/game_screen.dart' as g95;
import 'package:gamez/games/game_96_spatial_rotate/game_screen.dart' as g96;
import 'package:gamez/games/game_97_stroop_test/game_screen.dart' as g97;
import 'package:gamez/games/game_98_reaction_time/game_screen.dart' as g98;
import 'package:gamez/games/game_99_cipher_decode/game_screen.dart' as g99;
import 'package:gamez/games/game_100_sliding_maze/game_screen.dart' as g100;

Widget _wrap(Widget child) =>
    MaterialApp(theme: ThemeData.dark(useMaterial3: true), home: child);

Future<void> _smoke(WidgetTester tester, Widget game) async {
  SharedPreferences.setMockInitialValues({});
  // Use a large surface so layouts with wide content don't overflow.
  await tester.binding.setSurfaceSize(const Size(800, 1200));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(_wrap(game));
  await tester.pump();
  expect(find.byType(Scaffold), findsAtLeastNWidgets(1));
  // Tear down the widget so pending timers are cancelled via dispose().
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 2));
}

void main() {
  group('Game smoke tests', () {
    testWidgets('01 – 2048', (t) async => _smoke(t, const g01.GameScreen()));
    testWidgets('02 – Sudoku', (t) async => _smoke(t, const g02.GameScreen()));
    testWidgets(
      '03 – Minesweeper',
      (t) async => _smoke(t, const g03.GameScreen()),
    );
    testWidgets('04 – Snake', (t) async => _smoke(t, const g04.GameScreen()));
    testWidgets('05 – Tetris', (t) async => _smoke(t, const g05.GameScreen()));
    testWidgets(
      '06 – 15 Puzzle',
      (t) async => _smoke(t, const g06.GameScreen()),
    );
    testWidgets(
      '07 – Connect Four',
      (t) async => _smoke(t, const g07.GameScreen()),
    );
    testWidgets(
      '08 – Nonogram',
      (t) async => _smoke(t, const g08.GameScreen()),
    );
    testWidgets('09 – Wordle', (t) async => _smoke(t, const g09.GameScreen()));
    testWidgets(
      '10 – Lights Out',
      (t) async => _smoke(t, const g10.GameScreen()),
    );
    testWidgets(
      '11 – Mastermind',
      (t) async => _smoke(t, const g11.GameScreen()),
    );
    testWidgets(
      '12 – Flood Fill',
      (t) async => _smoke(t, const g12.GameScreen()),
    );
    testWidgets(
      '13 – Flow Free',
      (t) async => _smoke(t, const g13.GameScreen()),
    );
    testWidgets('14 – Sokoban', (t) async => _smoke(t, const g14.GameScreen()));
    testWidgets('15 – Pipes', (t) async => _smoke(t, const g15.GameScreen()));
    testWidgets(
      '16 – Simon Says',
      (t) async => _smoke(t, const g16.GameScreen()),
    );
    testWidgets(
      '17 – Memory Match',
      (t) async => _smoke(t, const g17.GameScreen()),
    );
    testWidgets(
      '18 – Battleship',
      (t) async => _smoke(t, const g18.GameScreen()),
    );
    testWidgets('19 – Hangman', (t) async => _smoke(t, const g19.GameScreen()));
    testWidgets(
      '20 – Word Search',
      (t) async => _smoke(t, const g20.GameScreen()),
    );
    testWidgets(
      '21 – Mini Crossword',
      (t) async => _smoke(t, const g21.GameScreen()),
    );
    testWidgets(
      '22 – 8 Puzzle',
      (t) async => _smoke(t, const g22.GameScreen()),
    );
    testWidgets('23 – Kakuro', (t) async => _smoke(t, const g23.GameScreen()));
    testWidgets('24 – Hitori', (t) async => _smoke(t, const g24.GameScreen()));
    testWidgets(
      '25 – Nurikabe',
      (t) async => _smoke(t, const g25.GameScreen()),
    );
    testWidgets(
      '26 – Slitherlink',
      (t) async => _smoke(t, const g26.GameScreen()),
    );
    testWidgets('27 – Akari', (t) async => _smoke(t, const g27.GameScreen()));
    testWidgets('28 – Tents', (t) async => _smoke(t, const g28.GameScreen()));
    testWidgets(
      '29 – Picross Slice',
      (t) async => _smoke(t, const g29.GameScreen()),
    );
    testWidgets('30 – KenKen', (t) async => _smoke(t, const g30.GameScreen()));
    testWidgets(
      '31 – Alphametics',
      (t) async => _smoke(t, const g31.GameScreen()),
    );
    testWidgets(
      '32 – Magic Square',
      (t) async => _smoke(t, const g32.GameScreen()),
    );
    testWidgets(
      '33 – Logic Gates',
      (t) async => _smoke(t, const g33.GameScreen()),
    );
    testWidgets('34 – Nim', (t) async => _smoke(t, const g34.GameScreen()));
    testWidgets(
      '35 – Dots & Boxes',
      (t) async => _smoke(t, const g35.GameScreen()),
    );
    testWidgets(
      '36 – Tic-Tac-Toe',
      (t) async => _smoke(t, const g36.GameScreen()),
    );
    testWidgets('37 – Gomoku', (t) async => _smoke(t, const g37.GameScreen()));
    testWidgets('38 – Reversi', (t) async => _smoke(t, const g38.GameScreen()));
    testWidgets(
      '39 – Chess Puzzles',
      (t) async => _smoke(t, const g39.GameScreen()),
    );
    testWidgets(
      '40 – Checkers',
      (t) async => _smoke(t, const g40.GameScreen()),
    );
    testWidgets(
      '41 – Mahjong Solitaire',
      (t) async => _smoke(t, const g41.GameScreen()),
    );
    testWidgets(
      '42 – Klondike Solitaire',
      (t) async => _smoke(t, const g42.GameScreen()),
    );
    testWidgets(
      '43 – FreeCell',
      (t) async => _smoke(t, const g43.GameScreen()),
    );
    testWidgets(
      '44 – Spider Solitaire',
      (t) async => _smoke(t, const g44.GameScreen()),
    );
    testWidgets('45 – Mancala', (t) async => _smoke(t, const g45.GameScreen()));
    testWidgets(
      '46 – Towers of Hanoi',
      (t) async => _smoke(t, const g46.GameScreen()),
    );
    testWidgets('47 – Maze', (t) async => _smoke(t, const g47.GameScreen()));
    testWidgets(
      '48 – Shortest Path',
      (t) async => _smoke(t, const g48.GameScreen()),
    );
    testWidgets('49 – Bridges', (t) async => _smoke(t, const g49.GameScreen()));
    testWidgets(
      '50 – Binary Puzzle',
      (t) async => _smoke(t, const g50.GameScreen()),
    );
    testWidgets(
      '51 – Einstein Riddle',
      (t) async => _smoke(t, const g51.GameScreen()),
    );
    testWidgets(
      '52 – Star Battle',
      (t) async => _smoke(t, const g52.GameScreen()),
    );
    testWidgets(
      '53 – Thermometers',
      (t) async => _smoke(t, const g53.GameScreen()),
    );
    testWidgets('54 – Binairo', (t) async => _smoke(t, const g54.GameScreen()));
    testWidgets(
      '55 – Skyscrapers',
      (t) async => _smoke(t, const g55.GameScreen()),
    );
    testWidgets(
      '56 – Futoshiki',
      (t) async => _smoke(t, const g56.GameScreen()),
    );
    testWidgets('57 – Hidato', (t) async => _smoke(t, const g57.GameScreen()));
    testWidgets('58 – Numbrix', (t) async => _smoke(t, const g58.GameScreen()));
    testWidgets(
      '59 – Calcudoku',
      (t) async => _smoke(t, const g59.GameScreen()),
    );
    testWidgets('60 – Suguru', (t) async => _smoke(t, const g60.GameScreen()));
    testWidgets(
      '61 – Galaxies',
      (t) async => _smoke(t, const g61.GameScreen()),
    );
    testWidgets(
      '62 – Yin-Yang',
      (t) async => _smoke(t, const g62.GameScreen()),
    );
    testWidgets(
      '63 – Dominosa',
      (t) async => _smoke(t, const g63.GameScreen()),
    );
    testWidgets('64 – Masyu', (t) async => _smoke(t, const g64.GameScreen()));
    testWidgets('65 – Creek', (t) async => _smoke(t, const g65.GameScreen()));
    testWidgets(
      '66 – Mochikoro',
      (t) async => _smoke(t, const g66.GameScreen()),
    );
    testWidgets(
      '67 – Shakashaka',
      (t) async => _smoke(t, const g67.GameScreen()),
    );
    testWidgets(
      '68 – Block Puzzle',
      (t) async => _smoke(t, const g68.GameScreen()),
    );
    testWidgets('69 – Tangram', (t) async => _smoke(t, const g69.GameScreen()));
    testWidgets(
      '70 – Pentomino Fit',
      (t) async => _smoke(t, const g70.GameScreen()),
    );
    testWidgets(
      '71 – Color Sort',
      (t) async => _smoke(t, const g71.GameScreen()),
    );
    testWidgets(
      '72 – Water Sort',
      (t) async => _smoke(t, const g72.GameScreen()),
    );
    testWidgets(
      '73 – Ball Sort',
      (t) async => _smoke(t, const g73.GameScreen()),
    );
    testWidgets(
      '74 – Peg Solitaire',
      (t) async => _smoke(t, const g74.GameScreen()),
    );
    testWidgets('75 – Hi-Q', (t) async => _smoke(t, const g75.GameScreen()));
    testWidgets(
      '76 – Rush Hour',
      (t) async => _smoke(t, const g76.GameScreen()),
    );
    testWidgets(
      '77 – Unblock Me',
      (t) async => _smoke(t, const g77.GameScreen()),
    );
    testWidgets(
      '78 – Parking Jam',
      (t) async => _smoke(t, const g78.GameScreen()),
    );
    testWidgets(
      '79 – Logic Jigsaw',
      (t) async => _smoke(t, const g79.GameScreen()),
    );
    testWidgets(
      '80 – Mirror Maze',
      (t) async => _smoke(t, const g80.GameScreen()),
    );
    testWidgets(
      '81 – Laser Box',
      (t) async => _smoke(t, const g81.GameScreen()),
    );
    testWidgets(
      '82 – Number Cross',
      (t) async => _smoke(t, const g82.GameScreen()),
    );
    testWidgets(
      '83 – Jigsaw Sudoku',
      (t) async => _smoke(t, const g83.GameScreen()),
    );
    testWidgets(
      '84 – Arrow Sudoku',
      (t) async => _smoke(t, const g84.GameScreen()),
    );
    testWidgets(
      '85 – Killer Sudoku',
      (t) async => _smoke(t, const g85.GameScreen()),
    );
    testWidgets(
      '86 – N-Queens',
      (t) async => _smoke(t, const g86.GameScreen()),
    );
    testWidgets(
      '87 – Knight\'s Tour',
      (t) async => _smoke(t, const g87.GameScreen()),
    );
    testWidgets(
      '88 – Map Coloring',
      (t) async => _smoke(t, const g88.GameScreen()),
    );
    testWidgets(
      '89 – Euler Path',
      (t) async => _smoke(t, const g89.GameScreen()),
    );
    testWidgets('90 – Triples', (t) async => _smoke(t, const g90.GameScreen()));
    testWidgets('91 – 24 Game', (t) async => _smoke(t, const g91.GameScreen()));
    testWidgets(
      '92 – Target Numbers',
      (t) async => _smoke(t, const g92.GameScreen()),
    );
    testWidgets(
      '93 – Sequence Guess',
      (t) async => _smoke(t, const g93.GameScreen()),
    );
    testWidgets(
      '94 – Odd One Out',
      (t) async => _smoke(t, const g94.GameScreen()),
    );
    testWidgets(
      '95 – Pattern Lock',
      (t) async => _smoke(t, const g95.GameScreen()),
    );
    testWidgets(
      '96 – Mental Rotation',
      (t) async => _smoke(t, const g96.GameScreen()),
    );
    testWidgets(
      '97 – Stroop Challenge',
      (t) async => _smoke(t, const g97.GameScreen()),
    );
    testWidgets(
      '98 – Reaction Time',
      (t) async => _smoke(t, const g98.GameScreen()),
    );
    testWidgets(
      '99 – Cipher Decoder',
      (t) async => _smoke(t, const g99.GameScreen()),
    );
    testWidgets(
      '100 – Sliding Maze',
      (t) async => _smoke(t, const g100.GameScreen()),
    );
  });
}
