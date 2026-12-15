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

  @override
  String get commonScore => 'Score';

  @override
  String get commonBest => 'Best';

  @override
  String get commonKeepPlaying => 'Keep Playing';

  @override
  String get commonNoMovesLeft => 'No moves left';

  @override
  String commonFinalScore(Object score) {
    return 'Final score: $score';
  }

  @override
  String get commonBoardSize => 'Board size';

  @override
  String get commonDifficulty => 'Difficulty';

  @override
  String get commonEasy => 'Easy';

  @override
  String get commonMedium => 'Medium';

  @override
  String get commonHard => 'Hard';

  @override
  String get commonTime => 'Time';

  @override
  String get commonMoves => 'Moves';

  @override
  String get commonLevel => 'Level';

  @override
  String get commonPause => 'Pause';

  @override
  String get commonPlay => 'Play';

  @override
  String get commonStart => 'Start';

  @override
  String get commonGameOver => 'Game over';

  @override
  String get commonYouWin => 'You win!';

  @override
  String get commonDrawBoardFull => 'Draw — the board is full';

  @override
  String commonCellAt(Object col, Object row) {
    return 'Row $row, column $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'empty';

  @override
  String commonSolvedInTime(Object time) {
    return 'Solved in $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Solved in $count moves',
      one: 'Solved in $count move',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'Show a hint';

  @override
  String get commonRetryPuzzle => 'Retry this puzzle';

  @override
  String get commonErase => 'Erase';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonYou => 'You';

  @override
  String get commonAi => 'AI';

  @override
  String get commonAiDifficulty => 'AI difficulty';

  @override
  String get commonAiThinking => 'The AI is thinking…';

  @override
  String get commonTapNewGame => 'Tap New Game to play again.';

  @override
  String get commonMistakes => 'Mistakes';

  @override
  String get commonSolved => 'Solved';

  @override
  String get commonStreak => 'Streak';

  @override
  String commonLevelWithSize(Object cols, Object level, Object rows) {
    return '$level · $rows×$cols';
  }

  @override
  String commonGridSize(Object size) {
    return '$size×$size';
  }

  @override
  String commonGridSizeEasier(Object size) {
    return '$size×$size — easier';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — harder';
  }

  @override
  String get g01Objective => 'Merge tiles to create a tile worth 2048.';

  @override
  String get g01Rule1 =>
      'Swipe (or use the arrow keys) to slide every tile in one direction.';

  @override
  String get g01Rule2 =>
      'Two tiles with the same number merge into one worth double.';

  @override
  String get g01Rule3 =>
      'A new 2 or 4 appears after every move that changes the board.';

  @override
  String get g01Rule4 =>
      'The game ends when the board is full and no merges remain.';

  @override
  String get g01Tip1 =>
      'Keep your largest tile in a corner and build a row toward it.';

  @override
  String get g01Tip2 =>
      'Avoid swiping in the direction that would move your biggest tile away.';

  @override
  String g01Reached(Object tile) {
    return 'You reached $tile!';
  }

  @override
  String get g01KeepGoing => 'Keep going for a higher score.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size to $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size to $target — harder';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size to $target — roomier';
  }

  @override
  String get g01Footer => 'Swipe to move the tiles.';

  @override
  String get g02Objective =>
      'Fill every empty cell so each row, column and 3×3 box contains the digits 1 to 9 exactly once.';

  @override
  String get g02Rule1 =>
      'Tap a cell to select it, then tap a digit to fill it in.';

  @override
  String get g02Rule2 =>
      'Tap the same digit again — or use the erase key — to clear a cell.';

  @override
  String get g02Rule3 =>
      'The starting clues are shown in bold and cannot be changed.';

  @override
  String get g02Rule4 =>
      'Duplicated digits are highlighted so mistakes are easy to spot.';

  @override
  String get g02Tip1 =>
      'Look for rows, columns or boxes that already have eight digits.';

  @override
  String get g02Tip2 =>
      'Use a hint if you get stuck — it fills one cell correctly.';

  @override
  String get g02RevealCell => 'Reveal one cell';

  @override
  String g02CellsLeft(Object count) {
    return '$count left';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hints used — solve without hints to set a record.',
      one: '$count hint used — solve without hints to set a record.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => 'Reveal every square that does not hide a mine.';

  @override
  String get g03Rule1 =>
      'Tap a square to reveal it. The first tap is always safe.';

  @override
  String get g03Rule2 => 'A number tells you how many mines touch that square.';

  @override
  String get g03Rule3 => 'Long-press a square to flag a suspected mine.';

  @override
  String get g03Rule4 =>
      'Tap a revealed number with all its mines flagged to clear the rest.';

  @override
  String get g03Rule5 => 'Reveal a mine and the round ends.';

  @override
  String get g03Tip1 =>
      'Start in the middle — the opening tap always clears a whole region.';

  @override
  String get g03Tip2 =>
      'A \"1\" touching exactly one hidden square means that square is a mine.';

  @override
  String g03ClearedIn(Object time) {
    return 'Cleared in $time';
  }

  @override
  String get g03HitMine => 'You hit a mine';

  @override
  String get g03MinesShown => 'The remaining mines are shown in red.';

  @override
  String get g03Mines => 'Mines';

  @override
  String get g03Reveal => 'Reveal';

  @override
  String get g03Flag => 'Flag';

  @override
  String get g03Flagged => 'flagged';

  @override
  String get g03Hidden => 'hidden';

  @override
  String get g03Mine => 'mine';

  @override
  String get g04Objective => 'Eat as much food as you can without crashing.';

  @override
  String get g04Rule1 => 'Swipe, or use the arrow keys, to steer the snake.';

  @override
  String get g04Rule2 =>
      'Each piece of food scores 10 points and makes the snake longer.';

  @override
  String get g04Rule3 => 'The snake speeds up as it grows.';

  @override
  String get g04Rule4 => 'Hitting a wall or your own body ends the run.';

  @override
  String get g04Tip1 =>
      'You can safely follow your own tail — it moves out of the way.';

  @override
  String get g04Tip2 => 'Keep to the edges early on and leave the middle open.';

  @override
  String get g04Perfect => 'Perfect run — you filled the board!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'Length $length · Score $score';
  }

  @override
  String get g04Length => 'Length';

  @override
  String get g04FooterRunning => 'Swipe to steer.';

  @override
  String get g04FooterIdle => 'Swipe or press play to begin.';

  @override
  String get g05Objective =>
      'Clear as many lines as you can before the stack reaches the top.';

  @override
  String get g05Rule1 =>
      'Swipe left or right to move the falling piece; tap to rotate it.';

  @override
  String get g05Rule2 => 'Swipe down to drop the piece instantly.';

  @override
  String get g05Rule3 => 'Fill an entire row to clear it and score.';

  @override
  String get g05Rule4 => 'Clearing several rows at once scores much more.';

  @override
  String get g05Rule5 =>
      'Every ten lines raises the level and the pieces fall faster.';

  @override
  String get g05Tip1 => 'The faint outline shows where the piece will land.';

  @override
  String get g05Tip2 =>
      'Hold a piece you cannot place yet and bring it back later.';

  @override
  String get g05Tip3 =>
      'Keep one column open for a long piece to score a four-line clear.';

  @override
  String get g05Lines => 'Lines';

  @override
  String get g05ToppedOut => 'Stack topped out';

  @override
  String g05LinesLevel(Object level, Object lines) {
    return 'Lines: $lines · Level: $level';
  }

  @override
  String get g05FieldRunning =>
      'Playing field. Tap to rotate; swipe to move or drop.';

  @override
  String get g05FieldIdle => 'Playing field. Tap to start.';

  @override
  String get g05Hold => 'Hold';

  @override
  String get g05Next => 'Next';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: empty';
  }

  @override
  String g05SlotPiece(Object piece, Object slot) {
    return '$slot: $piece piece';
  }

  @override
  String get g05MoveLeft => 'Move left';

  @override
  String get g05Rotate => 'Rotate';

  @override
  String get g05HardDrop => 'Hard drop';

  @override
  String get g05MoveRight => 'Move right';

  @override
  String get g06Objective =>
      'Slide the tiles until they read 1 to 15, with the gap last.';

  @override
  String get g06Rule1 =>
      'Tap any tile in the same row or column as the empty space.';

  @override
  String get g06Rule2 =>
      'The whole row or column between the tile and the gap slides at once.';

  @override
  String get g06Rule3 => 'Tiles already in the right place are highlighted.';

  @override
  String get g06Tip1 =>
      'Solve the top row first, then the left column, and work inward.';

  @override
  String get g06Tip2 => 'Every board dealt is guaranteed solvable.';

  @override
  String get g06Placed => 'Placed';

  @override
  String get g06Footer => 'Tap a raised tile to slide it.';

  @override
  String g06Tile(Object col, Object row, Object value) {
    return 'Tile $value, row $row, column $col';
  }

  @override
  String g06TileMovable(Object col, Object row, Object value) {
    return 'Tile $value, row $row, column $col, can move';
  }

  @override
  String get g07Objective =>
      'Line up four of your discs in a row before the AI does.';

  @override
  String get g07Rule1 => 'Tap a column to drop a disc into it.';

  @override
  String get g07Rule2 => 'Discs stack from the bottom up.';

  @override
  String get g07Rule3 => 'Four in a row wins — across, down, or diagonally.';

  @override
  String get g07Rule4 => 'The board filling up with no line is a draw.';

  @override
  String get g07Tip1 =>
      'The centre column takes part in the most winning lines.';

  @override
  String get g07Tip2 => 'Watch for a move that gives you two threats at once.';

  @override
  String get g07FourInRow => 'Four in a row.';

  @override
  String get g07AiWins => 'The AI wins';

  @override
  String get g07TryCentre => 'Try the centre column next time.';

  @override
  String get g07YourTurn => 'Your turn — tap a column to drop a disc.';

  @override
  String g07ColumnDrop(Object col) {
    return 'Column $col, tap to drop';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'Column $col, full';
  }

  @override
  String get g08Objective =>
      'Fill the squares that make up the hidden picture.';

  @override
  String get g08Rule1 =>
      'Numbers beside a row or column list the runs of filled squares in order.';

  @override
  String get g08Rule2 =>
      'A clue of \"3 1\" means three filled, at least one gap, then one filled.';

  @override
  String get g08Rule3 => 'Tap a square to fill it; tap again to clear it.';

  @override
  String get g08Rule4 =>
      'Use the cross mode to note squares you know are empty.';

  @override
  String get g08Rule5 => 'A clue turns faint once the line matches it.';

  @override
  String get g08Tip1 =>
      'Start with the longest clues — they have the fewest possible positions.';

  @override
  String get g08Tip2 =>
      'Every puzzle can be solved by deduction; you never need to guess.';

  @override
  String get g08ClearMarks => 'Clear marks';

  @override
  String get g08Left => 'Left';

  @override
  String get g08Complete => 'Picture complete!';

  @override
  String get g08NoMistakes => 'Solved without a single mistake.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mistakes along the way.',
      one: '$count mistake along the way.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'Fill';

  @override
  String get g08Cross => 'Cross';

  @override
  String get g08Filled => 'filled';

  @override
  String get g08Crossed => 'crossed out';

  @override
  String get g09Objective =>
      'Guess the hidden five-letter word within six tries.';

  @override
  String get g09Rule1 =>
      'Type a five-letter word and press Enter to submit it.';

  @override
  String get g09Rule2 =>
      'A green tile means the letter is correct and in the right place.';

  @override
  String get g09Rule3 =>
      'A yellow tile means the letter is in the word but somewhere else.';

  @override
  String get g09Rule4 =>
      'A grey tile means the letter is not in the word at all.';

  @override
  String get g09Rule5 =>
      'The keyboard colours in as you learn what each letter does.';

  @override
  String get g09Rule6 =>
      'Hard mode (the flame, before your first guess): every hint you have been shown must be used — green letters stay put, yellow letters must appear.';

  @override
  String get g09Tip1 =>
      'Open with a word rich in vowels and common consonants.';

  @override
  String get g09Tip2 =>
      'A repeated letter only shows as many marks as the answer contains.';

  @override
  String get g09HardOn => 'Hard mode: revealed hints must be used';

  @override
  String get g09HardOff => 'Hard mode off';

  @override
  String get g09TooShort => 'Not enough letters';

  @override
  String get g09NotAWord => 'Not in word list';

  @override
  String get g09RoundOver => 'The round is over';

  @override
  String get g09UseHints => 'Use the hints';

  @override
  String g09MustPlace(Object letter, Object position) {
    return 'Letter $position must be $letter.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'The guess must contain $letter.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Solved in $count tries',
      one: 'Solved in $count try',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'Streak: $count';
  }

  @override
  String get g09NextWord => 'Next Word';

  @override
  String g09WordWas(Object word) {
    return 'The word was $word';
  }

  @override
  String get g09StreakReset => 'Your streak has reset.';

  @override
  String get g09TryAnother => 'Try Another';

  @override
  String get g09HardModeOnTooltip => 'Hard mode is on';

  @override
  String get g09HardModeTooltip => 'Hard mode (before your first guess)';

  @override
  String get g09Tries => 'Tries';

  @override
  String get g09Correct => 'correct';

  @override
  String get g09WrongPlace => 'wrong place';

  @override
  String get g09NotInWord => 'not in word';

  @override
  String get g09NotSubmitted => 'not submitted';

  @override
  String get g09Enter => 'ENTER';

  @override
  String get g10Objective => 'Turn every light off.';

  @override
  String get g10Rule1 =>
      'Tapping a light toggles it and the four lights next to it.';

  @override
  String get g10Rule2 => 'Diagonal neighbours are not affected.';

  @override
  String get g10Rule3 => 'Pressing the same light twice undoes itself.';

  @override
  String get g10Rule4 => 'Every puzzle dealt can be solved.';

  @override
  String get g10Tip1 =>
      'Work down the board: clear the top row, then use the row beneath it.';

  @override
  String get g10Tip2 =>
      'Order does not matter — only which lights you press, and how often.';

  @override
  String get g10Lit => 'Lit';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'All lights out in $count moves',
      one: 'All lights out in $count move',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'Tap a light to toggle it and its neighbours.';

  @override
  String get g10On => 'on';

  @override
  String get g10Off => 'off';
}
