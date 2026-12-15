// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline => '100 logic games. Pick one and beat your best!';

  @override
  String get homeSearchHint => 'Search games…';

  @override
  String get homeNoResults => 'No games found.';

  @override
  String get homeCategoryAll => 'All';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSectionLook => 'Look & feel';

  @override
  String get settingsColors => 'Colors';

  @override
  String get paletteNamePow => 'Pow';

  @override
  String get paletteNameJungle => 'Jungle';

  @override
  String get paletteNamePopArt => 'Pop art';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsTextSize => 'Text size';

  @override
  String get settingsTextSizeStandard => 'Standard';

  @override
  String get settingsTextSizeLarge => 'Large';

  @override
  String get settingsTextSizeLarger => 'Larger';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageDevice => 'Device language';

  @override
  String get settingsSectionSound => 'Sound & vibration';

  @override
  String get settingsSounds => 'Sounds';

  @override
  String get settingsSoundsSubtitle =>
      'Comic sound effects on moves, wins and mistakes.';

  @override
  String get settingsVibration => 'Vibration';

  @override
  String get settingsVibrationSubtitle =>
      'A light buzz on moves, wins and mistakes.';

  @override
  String get settingsMotion => 'Motion';

  @override
  String get settingsMotionOff =>
      'Animations are off, following your device\'s reduce-motion setting.';

  @override
  String get settingsMotionOn =>
      'Games animate. Turn on reduce motion in your device settings to switch animations off.';

  @override
  String get settingsSectionSupport => 'Support & info';

  @override
  String get settingsAbout => 'About';

  @override
  String get settingsLicenses => 'Licenses';

  @override
  String get settingsAboutBlurb => '100 logic games, drawn as a comic book.';

  @override
  String get feedbackProblemTitle => 'Report a problem';

  @override
  String get feedbackIdeaTitle => 'Suggest a feature';

  @override
  String get feedbackOtherTitle => 'Send feedback';

  @override
  String get feedbackProblemSubtitle => 'Something broken, wrong or confusing';

  @override
  String get feedbackIdeaSubtitle => 'An idea that would make Gamez more fun';

  @override
  String get feedbackOtherSubtitle => 'Anything else you\'d like us to know';

  @override
  String get feedbackProblemChip => 'Problem';

  @override
  String get feedbackIdeaChip => 'Idea';

  @override
  String get feedbackOtherChip => 'Feedback';

  @override
  String get feedbackCouldNotOpen =>
      'Couldn\'t open the website. Copy your message and paste it at ikompoz.com/contact instead.';

  @override
  String get feedbackCopiedPasteIt =>
      'Copied. Paste it at ikompoz.com/contact.';

  @override
  String get feedbackCopyMessage => 'Copy my message';

  @override
  String get feedbackContinue => 'Continue on ikompoz.com';

  @override
  String get feedbackProblemIntro =>
      'Tell us what went wrong. We read every report, and a clear description gets it fixed faster.';

  @override
  String get feedbackIdeaIntro =>
      'What would make Gamez better for you? We read every idea, whether it\'s a new game, a new level or a small change.';

  @override
  String get feedbackOtherIntro =>
      'Something you like, something you don\'t, something you wish were different. We read every message.';

  @override
  String get feedbackProblemHint =>
      'Which game were you playing, what happened, and what did you expect to happen?';

  @override
  String get feedbackIdeaHint =>
      'What would you like to play or do that you can\'t today?';

  @override
  String get feedbackOtherHint => 'Your message';

  @override
  String feedbackMinLength(int count) {
    return 'Write at least $count characters.';
  }

  @override
  String get feedbackPrivacyNote =>
      'Your message opens on our website, where you add your name and email so we can reply. Please don\'t put personal details in the message itself.';

  @override
  String get feedbackIncludeDetails => 'Include technical details';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'Helps us find the cause faster. Nothing in them identifies you.';

  @override
  String get feedbackHideDetails => 'Hide details';

  @override
  String get feedbackSeeDetails => 'See what\'s sent';

  @override
  String get feedbackProblemThanks =>
      'Your report is filled in on our website. Add your name and email there and press Send. We read every one, and fix what we can as fast as we can.';

  @override
  String get feedbackIdeaThanks =>
      'Your idea is filled in on our website. Add your name and email there and press Send. Every suggestion is read and weighed when we plan what to build next.';

  @override
  String get feedbackOtherThanks =>
      'Your message is filled in on our website. Add your name and email there and press Send — we read every one.';

  @override
  String get feedbackAlmostThere => 'Almost there';

  @override
  String get feedbackYourReference => 'Your reference';

  @override
  String get feedbackReferenceNote =>
      'It\'s in the subject. Quote it if you write to us about this message.';

  @override
  String get commonCopy => 'Copy';

  @override
  String get commonCopied => 'Copied';

  @override
  String get commonDone => 'Done';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonNewGame => 'New Game';

  @override
  String get gameRestartTitle => 'Start a new game?';

  @override
  String get gameRestartBody => 'Your current progress will be lost.';

  @override
  String get gameHowToPlay => 'How to play';

  @override
  String get gameNewGameTooltip => 'New game';

  @override
  String get gameNewPersonalBest => 'New personal best!';

  @override
  String get howToPlayObjective => 'Objective';

  @override
  String get howToPlayTips => 'Tips';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'Sudoku';

  @override
  String get game03Name => 'Minesweeper';

  @override
  String get game04Name => 'Snake';

  @override
  String get game05Name => 'Tetris';

  @override
  String get game06Name => '15 Puzzle';

  @override
  String get game07Name => 'Connect Four';

  @override
  String get game08Name => 'Nonogram';

  @override
  String get game09Name => 'Wordle';

  @override
  String get game10Name => 'Lights Out';

  @override
  String get game11Name => 'Mastermind';

  @override
  String get game12Name => 'Flood Fill';

  @override
  String get game13Name => 'Flow Free';

  @override
  String get game14Name => 'Sokoban';

  @override
  String get game15Name => 'Pipes';

  @override
  String get game16Name => 'Simon Says';

  @override
  String get game17Name => 'Memory Match';

  @override
  String get game18Name => 'Battleship';

  @override
  String get game19Name => 'Hangman';

  @override
  String get game20Name => 'Word Search';

  @override
  String get game21Name => 'Mini Crossword';

  @override
  String get game22Name => '8 Puzzle';

  @override
  String get game23Name => 'Kakuro';

  @override
  String get game24Name => 'Hitori';

  @override
  String get game25Name => 'Nurikabe';

  @override
  String get game26Name => 'Slitherlink';

  @override
  String get game27Name => 'Akari';

  @override
  String get game28Name => 'Tents';

  @override
  String get game29Name => 'Picross Slice';

  @override
  String get game30Name => 'KenKen';

  @override
  String get game31Name => 'Alphametics';

  @override
  String get game32Name => 'Magic Square';

  @override
  String get game33Name => 'Logic Gates';

  @override
  String get game34Name => 'Nim';

  @override
  String get game35Name => 'Dots & Boxes';

  @override
  String get game36Name => 'Tic-Tac-Toe';

  @override
  String get game37Name => 'Gomoku';

  @override
  String get game38Name => 'Reversi';

  @override
  String get game39Name => 'Chess Puzzles';

  @override
  String get game40Name => 'Checkers';

  @override
  String get game41Name => 'Mahjong Solitaire';

  @override
  String get game42Name => 'Klondike Solitaire';

  @override
  String get game43Name => 'FreeCell';

  @override
  String get game44Name => 'Spider Solitaire';

  @override
  String get game45Name => 'Mancala';

  @override
  String get game46Name => 'Towers of Hanoi';

  @override
  String get game47Name => 'Maze';

  @override
  String get game48Name => 'Shortest Path';

  @override
  String get game49Name => 'Bridges';

  @override
  String get game50Name => 'Binary Puzzle';

  @override
  String get game51Name => 'Einstein\'s Riddle';

  @override
  String get game52Name => 'Star Battle';

  @override
  String get game53Name => 'Thermometers';

  @override
  String get game54Name => 'Binairo';

  @override
  String get game55Name => 'Skyscrapers';

  @override
  String get game56Name => 'Futoshiki';

  @override
  String get game57Name => 'Hidato';

  @override
  String get game58Name => 'Numbrix';

  @override
  String get game59Name => 'Calcudoku';

  @override
  String get game60Name => 'Suguru';

  @override
  String get game61Name => 'Galaxies';

  @override
  String get game62Name => 'Yin-Yang';

  @override
  String get game63Name => 'Dominosa';

  @override
  String get game64Name => 'Masyu';

  @override
  String get game65Name => 'Creek';

  @override
  String get game66Name => 'Mochikoro';

  @override
  String get game67Name => 'Shakashaka';

  @override
  String get game68Name => 'Block Puzzle';

  @override
  String get game69Name => 'Tangram';

  @override
  String get game70Name => 'Pentomino Fit';

  @override
  String get game71Name => 'Color Sort';

  @override
  String get game72Name => 'Water Sort';

  @override
  String get game73Name => 'Ball Sort';

  @override
  String get game74Name => 'Peg Solitaire';

  @override
  String get game75Name => 'Hi-Q';

  @override
  String get game76Name => 'Rush Hour';

  @override
  String get game77Name => 'Unblock Me';

  @override
  String get game78Name => 'Parking Jam';

  @override
  String get game79Name => 'Logic Jigsaw';

  @override
  String get game80Name => 'Mirror Maze';

  @override
  String get game81Name => 'Laser Box';

  @override
  String get game82Name => 'Number Cross';

  @override
  String get game83Name => 'Jigsaw Sudoku';

  @override
  String get game84Name => 'Arrow Sudoku';

  @override
  String get game85Name => 'Killer Sudoku';

  @override
  String get game86Name => 'N-Queens';

  @override
  String get game87Name => 'Knight\'s Tour';

  @override
  String get game88Name => 'Map Coloring';

  @override
  String get game89Name => 'Euler Path';

  @override
  String get game90Name => 'Triples';

  @override
  String get game91Name => '24 Game';

  @override
  String get game92Name => 'Target Numbers';

  @override
  String get game93Name => 'Sequence Guess';

  @override
  String get game94Name => 'Odd One Out';

  @override
  String get game95Name => 'Pattern Lock';

  @override
  String get game96Name => 'Mental Rotation';

  @override
  String get game97Name => 'Stroop Challenge';

  @override
  String get game98Name => 'Reaction Time';

  @override
  String get game99Name => 'Cipher Decoder';

  @override
  String get game100Name => 'Sliding Maze';

  @override
  String get categoryArcade => 'Arcade';

  @override
  String get categoryCard => 'Card';

  @override
  String get categoryChess => 'Chess';

  @override
  String get categoryCognitive => 'Cognitive';

  @override
  String get categoryDeduction => 'Deduction';

  @override
  String get categoryFitting => 'Fitting';

  @override
  String get categoryGraph => 'Graph';

  @override
  String get categoryJumping => 'Jumping';

  @override
  String get categoryLogic => 'Logic';

  @override
  String get categoryMatching => 'Matching';

  @override
  String get categoryMath => 'Math';

  @override
  String get categoryMemory => 'Memory';

  @override
  String get categoryNavigation => 'Navigation';

  @override
  String get categoryNumber => 'Number';

  @override
  String get categoryOptics => 'Optics';

  @override
  String get categoryPath => 'Path';

  @override
  String get categoryPattern => 'Pattern';

  @override
  String get categoryPuzzle => 'Puzzle';

  @override
  String get categoryRotation => 'Rotation';

  @override
  String get categorySliding => 'Sliding';

  @override
  String get categorySorting => 'Sorting';

  @override
  String get categorySpatial => 'Spatial';

  @override
  String get categoryStrategy => 'Strategy';

  @override
  String get categoryToggle => 'Toggle';

  @override
  String get categoryTwoPlayer => 'Two-player';

  @override
  String get categoryWord => 'Word';

  @override
  String get game01Description => 'Merge tiles to reach 2048.';

  @override
  String get game02Description =>
      'Fill digits 1–9 with no repeats per row, column, or box.';

  @override
  String get game03Description => 'Reveal cells and flag mines.';

  @override
  String get game04Description => 'Eat food, grow longer, avoid yourself.';

  @override
  String get game05Description => 'Stack falling tetrominoes and clear lines.';

  @override
  String get game06Description => 'Slide tiles 1–15 into order.';

  @override
  String get game07Description => 'Drop discs to connect 4 in a row.';

  @override
  String get game08Description => 'Fill cells by row/column run clues.';

  @override
  String get game09Description => 'Guess the 5-letter word in 6 tries.';

  @override
  String get game10Description => 'Toggle lights to turn them all off.';

  @override
  String get game11Description => 'Guess the secret 4-color code.';

  @override
  String get game12Description => 'Capture the whole grid by choosing colors.';

  @override
  String get game13Description =>
      'Connect matching colored dots filling all cells.';

  @override
  String get game14Description => 'Push boxes onto goal squares.';

  @override
  String get game15Description =>
      'Rotate pipe tiles to connect source to sink.';

  @override
  String get game16Description => 'Repeat a growing color sequence.';

  @override
  String get game17Description => 'Flip cards and find matching pairs.';

  @override
  String get game18Description => 'Sink the enemy fleet.';

  @override
  String get game19Description => 'Guess the word before the hangman is drawn.';

  @override
  String get game20Description => 'Find hidden words in a letter grid.';

  @override
  String get game21Description => 'Solve a 5×5 crossword puzzle.';

  @override
  String get game22Description => 'Slide 8 tiles into order.';

  @override
  String get game23Description => 'Fill digits so runs sum to clue values.';

  @override
  String get game24Description => 'Shade cells to eliminate duplicate numbers.';

  @override
  String get game25Description => 'Divide grid into islands and sea.';

  @override
  String get game26Description =>
      'Draw a single closed loop satisfying number clues.';

  @override
  String get game27Description => 'Place bulbs to illuminate every white cell.';

  @override
  String get game28Description =>
      'Place tents adjacent to trees without touching.';

  @override
  String get game29Description => 'Reconstruct a shape from 3 strip puzzles.';

  @override
  String get game30Description => 'Fill the grid satisfying cage arithmetic.';

  @override
  String get game31Description =>
      'Decode letter-to-digit substitution puzzles.';

  @override
  String get game32Description => 'Arrange numbers so all lines sum equally.';

  @override
  String get game33Description => 'Trace bit signals through AND/OR/NOT gates.';

  @override
  String get game34Description => 'Remove objects strategically to win.';

  @override
  String get game35Description => 'Complete boxes to score points.';

  @override
  String get game36Description => 'Get three in a row.';

  @override
  String get game37Description =>
      'First to connect 5 in a row on a 15×15 board.';

  @override
  String get game38Description => 'Flip opponent discs to dominate the board.';

  @override
  String get game39Description => 'Solve mate-in-1 and mate-in-2 puzzles.';

  @override
  String get game40Description => 'Capture all opponent pieces.';

  @override
  String get game41Description => 'Remove matching free tile pairs.';

  @override
  String get game42Description =>
      'Build four suit foundations from Ace to King.';

  @override
  String get game43Description => 'Clear all cards using four free cells.';

  @override
  String get game44Description => 'Build and remove complete suit sequences.';

  @override
  String get game45Description => 'Sow stones to fill your store.';

  @override
  String get game46Description => 'Move the disc stack to another peg.';

  @override
  String get game47Description => 'Navigate a procedurally generated maze.';

  @override
  String get game48Description => 'Visualize BFS/A* finding the shortest path.';

  @override
  String get game49Description =>
      'Connect islands with the right number of bridges.';

  @override
  String get game50Description =>
      'Fill 0s and 1s satisfying balance and uniqueness.';

  @override
  String get game51Description => 'Deduce who owns the fish from clues.';

  @override
  String get game52Description => 'Place 2 stars per row, column, and region.';

  @override
  String get game53Description =>
      'Fill thermometers matching row/column counts.';

  @override
  String get game54Description => '6×6 binary grid puzzle with balance rules.';

  @override
  String get game55Description =>
      'Fill heights so edge visibility clues match.';

  @override
  String get game56Description =>
      'Fill digits satisfying inequality constraints.';

  @override
  String get game57Description =>
      'Place consecutive numbers with diagonal adjacency.';

  @override
  String get game58Description =>
      'Place consecutive numbers orthogonally adjacent.';

  @override
  String get game59Description => 'Cage arithmetic with no digit repeats.';

  @override
  String get game60Description => 'Fill regions 1–N, no same digit adjacent.';

  @override
  String get game61Description =>
      'Create rotationally-symmetric regions around dots.';

  @override
  String get game62Description =>
      'Color cells black/white; each color stays connected.';

  @override
  String get game63Description =>
      'Find the hidden domino tiling of a number grid.';

  @override
  String get game64Description =>
      'Draw a loop obeying white and black circle rules.';

  @override
  String get game65Description =>
      'Shade cells so water flows; corner clues constrain shading.';

  @override
  String get game66Description =>
      'Shade rectangular islands each containing one size number.';

  @override
  String get game67Description => 'Place triangles forming white rectangles.';

  @override
  String get game68Description =>
      'Drag polyomino blocks to fill lines on a 10×10 grid.';

  @override
  String get game69Description => 'Arrange 7 pieces to fill a silhouette.';

  @override
  String get game70Description => 'Pack all 12 pentominoes into a rectangle.';

  @override
  String get game71Description => 'Pour liquid to sort each tube by color.';

  @override
  String get game72Description => 'Sort 4-segment tubes of colored liquid.';

  @override
  String get game73Description => 'Move balls to sort each tube by color.';

  @override
  String get game74Description => 'Jump pegs to leave only one in the center.';

  @override
  String get game75Description => 'Diamond board peg solitaire variant.';

  @override
  String get game76Description =>
      'Slide cars to free the red car from the traffic jam.';

  @override
  String get game77Description => 'Slide blocks to unblock the exit piece.';

  @override
  String get game78Description => 'Slide cars out of a parking lot.';

  @override
  String get game79Description => 'Rotate pieces so all shared edges match.';

  @override
  String get game80Description =>
      'Place mirrors to direct laser beams to targets.';

  @override
  String get game81Description =>
      'Deduce hidden mirrors from laser entry/exit points.';

  @override
  String get game82Description =>
      'Remove numbers leaving unique rows/cols with target sums.';

  @override
  String get game83Description =>
      'Sudoku with irregular jigsaw-shaped regions.';

  @override
  String get game84Description =>
      'Sudoku where arrow digits sum to their circle.';

  @override
  String get game85Description => 'Sudoku with cage sum constraints.';

  @override
  String get game86Description => 'Place N queens so none attack each other.';

  @override
  String get game87Description =>
      'Visit every square exactly once with a knight.';

  @override
  String get game88Description =>
      'Color a map with 4 colors; no adjacent same color.';

  @override
  String get game89Description =>
      'Trace all edges exactly once without lifting the pen.';

  @override
  String get game90Description =>
      'Find 3 cards whose features are each all-same or all-different.';

  @override
  String get game91Description => 'Use 4 numbers with arithmetic to make 24.';

  @override
  String get game92Description =>
      'Combine 6 numbers to reach a 3-digit target.';

  @override
  String get game93Description => 'Predict the next term in a number sequence.';

  @override
  String get game94Description => 'Tap the item that does not belong.';

  @override
  String get game95Description => 'Memorize and reproduce a dot-grid pattern.';

  @override
  String get game96Description => 'Identify the correctly rotated shape.';

  @override
  String get game97Description => 'Tap the font color, ignoring the word text.';

  @override
  String get game98Description => 'Tap the flash as fast as possible.';

  @override
  String get game99Description => 'Decode substitution cipher phrases.';

  @override
  String get game100Description => 'Roll a ball through a maze by swiping.';
}
