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
  String get game05Name => 'Falling Blocks';

  @override
  String get game06Name => '15 Puzzle';

  @override
  String get game07Name => 'Four in a Row';

  @override
  String get game08Name => 'Nonogram';

  @override
  String get game09Name => 'Word Guess';

  @override
  String get game10Name => 'Lights Out';

  @override
  String get game11Name => 'Code Breaker';

  @override
  String get game12Name => 'Flood Fill';

  @override
  String get game13Name => 'Color Flows';

  @override
  String get game14Name => 'Sokoban';

  @override
  String get game15Name => 'Pipes';

  @override
  String get game16Name => 'Color Echo';

  @override
  String get game17Name => 'Memory Match';

  @override
  String get game18Name => 'Sea Battle';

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
  String get game29Name => 'Nonogram Slices';

  @override
  String get game30Name => 'Math Cages';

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
  String get game75Name => 'Diamond Pegs';

  @override
  String get game76Name => 'Traffic Jam';

  @override
  String get game77Name => 'Block Escape';

  @override
  String get game78Name => 'Parking Chaos';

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
  String commonCellAt(Object row, Object col) {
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
  String commonLevelWithSize(Object level, Object rows, Object cols) {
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
  String g05LinesLevel(Object lines, Object level) {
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
  String g05SlotPiece(Object slot, Object piece) {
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
  String g06Tile(Object value, Object row, Object col) {
    return 'Tile $value, row $row, column $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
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
  String g09MustPlace(Object position, Object letter) {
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

  @override
  String get commonColorBlue => 'Blue';

  @override
  String get commonColorYellow => 'Yellow';

  @override
  String get commonColorGreen => 'Green';

  @override
  String get commonColorRed => 'Red';

  @override
  String get commonColorPurple => 'Purple';

  @override
  String get commonColorCyan => 'Cyan';

  @override
  String get commonColorPink => 'Pink';

  @override
  String get commonColorOrange => 'Orange';

  @override
  String get commonColorLime => 'Lime';

  @override
  String get commonColorNavy => 'Navy';

  @override
  String get commonNormal => 'Normal';

  @override
  String get commonUndo => 'Undo';

  @override
  String get commonRestart => 'Restart';

  @override
  String get commonNewPuzzle => 'New Puzzle';

  @override
  String get commonNextPuzzle => 'Next Puzzle';

  @override
  String get commonNextLevel => 'Next Level';

  @override
  String get commonPlayAgain => 'Play Again';

  @override
  String get commonChooseLevel => 'Choose level';

  @override
  String get commonPairs => 'Pairs';

  @override
  String get commonFound => 'Found';

  @override
  String get commonWins => 'Wins';

  @override
  String commonBestTime(Object time) {
    return 'Best time: $time';
  }

  @override
  String get commonOutOfMoves => 'Out of moves';

  @override
  String get commonDirUp => 'up';

  @override
  String get commonDirDown => 'down';

  @override
  String get commonDirLeft => 'left';

  @override
  String get commonDirRight => 'right';

  @override
  String get g11Objective =>
      'Work out the hidden four-colour code within ten guesses.';

  @override
  String get g11Rule1 =>
      'Tap a slot to select it, then tap a colour to place it.';

  @override
  String get g11Rule2 => 'Submit once all four slots are filled.';

  @override
  String get g11Rule3 =>
      'A filled peg means a colour is right and in the right place.';

  @override
  String get g11Rule4 =>
      'A hollow peg means a colour is right but in the wrong place.';

  @override
  String get g11Rule5 =>
      'Peg positions do not tell you which slot they refer to.';

  @override
  String get g11Tip1 =>
      'Start by testing which colours appear at all, then place them.';

  @override
  String get g11Tip2 =>
      'A hint fills in a guess that fits everything you already know.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · $colors colours';
  }

  @override
  String get g11SuggestGuess => 'Suggest a guess';

  @override
  String get g11Tries => 'Tries';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cracked in $count guesses',
      one: 'Cracked in $count guess',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'Out of guesses';

  @override
  String g11CodeWas(Object code) {
    return 'The code was $code.';
  }

  @override
  String get g11EmptySlot => 'Empty slot';

  @override
  String get g11FilledSlot => 'Filled slot';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return '$exact exact, $misplaced misplaced';
  }

  @override
  String get g11Submit => 'Submit guess';

  @override
  String get g12Objective =>
      'Flood the entire board with a single colour before you run out of moves.';

  @override
  String get g12Rule1 => 'Your region starts at the top-left corner.';

  @override
  String get g12Rule2 => 'Pick a colour to repaint your whole region.';

  @override
  String get g12Rule3 => 'Any touching cells of that colour join your region.';

  @override
  String get g12Rule4 =>
      'Cells only connect up, down, left and right — never diagonally.';

  @override
  String get g12Tip1 => 'Each swatch shows how many cells it would win you.';

  @override
  String get g12Tip2 =>
      'The biggest immediate gain is not always the best long-term move.';

  @override
  String get g12PlayBestMove => 'Play the best move';

  @override
  String get g12Claimed => 'Claimed';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Flooded in $count moves',
      one: 'Flooded in $count move',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return '$count to spare.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return '$percent% claimed.';
  }

  @override
  String get g12CurrentColour => 'Current colour';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gains $count cells',
      one: 'Gains $count cell',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective =>
      'Connect each pair of matching dots and fill every square.';

  @override
  String get g13Rule1 => 'Drag from one dot to its partner to draw a pipe.';

  @override
  String get g13Rule2 =>
      'Pipes may not cross — drawing over another pipe cuts it short.';

  @override
  String get g13Rule3 => 'Drag back along a pipe to undo part of it.';

  @override
  String get g13Rule4 =>
      'The puzzle is solved only when every square is covered.';

  @override
  String get g13Tip1 =>
      'Start with dots in corners and along edges — they have fewer routes.';

  @override
  String get g13Tip2 =>
      'If a square can only be reached by one colour, that colour must use it.';

  @override
  String get g13ClearAll => 'Clear all pipes';

  @override
  String get g13Filled => 'Filled';

  @override
  String get g13Won => 'Every pipe connected';

  @override
  String g13WonDetail(Object count) {
    return 'Board filled with $count colours.';
  }

  @override
  String get g13Hint => 'Drag from a dot to its matching pair.';

  @override
  String get g14Objective => 'Push every box onto a marked goal square.';

  @override
  String get g14Rule1 => 'Swipe, or use the arrow keys, to walk.';

  @override
  String get g14Rule2 => 'Walking into a box pushes it one square.';

  @override
  String get g14Rule3 =>
      'You can only push — never pull — and only one box at a time.';

  @override
  String get g14Rule4 =>
      'A box with walls on two adjacent sides can never move again.';

  @override
  String get g14Tip1 =>
      'Boxes pushed into a corner are stuck; the game will warn you.';

  @override
  String get g14Tip2 => 'Undo freely — planning ahead beats guessing.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Level complete in $count moves',
      one: 'Level complete in $count move',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pushes.',
      one: '$count push.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'A box is stuck in a corner';

  @override
  String get g14StuckDetail => 'Undo, or restart the level.';

  @override
  String get g14Boxes => 'Boxes';

  @override
  String get g14Done => 'Done';

  @override
  String get g14Wall => 'wall';

  @override
  String get g14You => 'you';

  @override
  String get g14YouOnGoal => 'you, on a goal';

  @override
  String get g14Box => 'box';

  @override
  String get g14BoxOnGoal => 'box, on a goal';

  @override
  String get g14Goal => 'goal';

  @override
  String get g14Floor => 'floor';

  @override
  String get g14LevelFirstSteps => 'First Steps';

  @override
  String get g14LevelTwoBoxes => 'Two Boxes';

  @override
  String get g14LevelCornerStore => 'Corner Store';

  @override
  String get g14LevelSideBySide => 'Side by Side';

  @override
  String get g14LevelCorridor => 'The Corridor';

  @override
  String get g14LevelCrossing => 'Crossing';

  @override
  String get g14LevelThreeInARow => 'Three in a Row';

  @override
  String get g14LevelAroundTheBlock => 'Around the Block';

  @override
  String get g14LevelPantry => 'The Pantry';

  @override
  String get g14LevelZigZag => 'Zig Zag';

  @override
  String get g14LevelFourCorners => 'Four Corners';

  @override
  String get g14LevelWarehouse => 'The Warehouse';

  @override
  String get g15Objective =>
      'Rotate the pipes so every tile is connected to the source.';

  @override
  String get g15Rule1 => 'Tap a tile to turn it a quarter-turn clockwise.';

  @override
  String get g15Rule2 => 'Water flows from the top-left corner.';

  @override
  String get g15Rule3 => 'Filled pipes are highlighted; dry ones stay dim.';

  @override
  String get g15Rule4 =>
      'The puzzle is solved when every tile is fed and no pipe is left open.';

  @override
  String get g15Tip1 => 'Work outward from the source — a fed tile is settled.';

  @override
  String get g15Tip2 => 'Corner and edge tiles have fewer valid orientations.';

  @override
  String get g15FixTile => 'Fix one tile';

  @override
  String get g15Turns => 'Turns';

  @override
  String get g15Fed => 'Fed';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Network complete in $count turns',
      one: 'Network complete in $count turn',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'Tap a tile to rotate it.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'open $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'source, open $sides, $state';
  }

  @override
  String get g15Flowing => 'flowing';

  @override
  String get g15Dry => 'dry';

  @override
  String get g16Objective =>
      'Repeat the colour sequence. It grows by one every round.';

  @override
  String get g16Rule1 => 'Watch the pads light up in order.';

  @override
  String get g16Rule2 => 'Tap them back in the same order.';

  @override
  String get g16Rule3 => 'One wrong pad ends the run.';

  @override
  String get g16Rule4 => 'The sequence speeds up every five rounds.';

  @override
  String get g16Tip1 =>
      'Say the colours out loud — sound is easier to hold than sight.';

  @override
  String get g16Tip2 =>
      'Chunk long sequences into pairs rather than memorising a list.';

  @override
  String get g16PressStart => 'Press Start to play';

  @override
  String get g16Watch => 'Watch the sequence…';

  @override
  String g16YourTurn(Object count) {
    return 'Your turn — $count to go';
  }

  @override
  String g16Reached(Object level) {
    return 'You reached level $level';
  }

  @override
  String g16Lit(Object color) {
    return '$color, lit';
  }

  @override
  String get g17Objective =>
      'Find every matching pair in as few moves as you can.';

  @override
  String get g17Rule1 => 'Tap a card to turn it face up.';

  @override
  String get g17Rule2 => 'Turn two cards: if they match they stay up.';

  @override
  String get g17Rule3 => 'If they do not match, both turn back over.';

  @override
  String get g17Rule4 => 'A move is one pair of cards turned.';

  @override
  String get g17Tip1 =>
      'Work a corner at a time — position is easier to recall than symbol.';

  @override
  String get g17Tip2 =>
      'When you turn a new card, name what it is and where it sits.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'All pairs found in $count moves · $time',
      one: 'All pairs found in $count move · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'New Deal';

  @override
  String get g17Hint => 'Tap two cards to find a pair.';

  @override
  String get g17Matched => 'matched';

  @override
  String get g17FaceUp => 'face up';

  @override
  String get g17FaceDown => 'face down';

  @override
  String g17Card(Object number, Object state) {
    return 'Card $number, $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return 'Card $number, $state, symbol $symbol';
  }

  @override
  String get g18Objective =>
      'Sink all five enemy ships before the computer sinks yours.';

  @override
  String get g18Rule1 => 'Tap a square on the enemy grid to fire.';

  @override
  String get g18Rule2 => 'A red square is a hit, a pale dot is a miss.';

  @override
  String get g18Rule3 => 'Ships are 5, 4, 3, 3 and 2 squares long.';

  @override
  String get g18Rule4 =>
      'The computer fires back after every shot you take. Choose how well it aims from the menu: Easy fires at random, Normal hunts around a hit, Hard aims where your ships could still be.';

  @override
  String get g18Tip1 =>
      'Sweep in a diagonal lattice — no ship can hide from it.';

  @override
  String get g18Tip2 =>
      'Once you hit, work along the row and column to find the rest.';

  @override
  String get g18FirstShot => 'Take your first shot.';

  @override
  String get g18YouSank => 'You sank an enemy ship!';

  @override
  String get g18Hit => 'Direct hit!';

  @override
  String get g18Miss => 'You missed.';

  @override
  String g18TheySank(Object event) {
    return '$event They sank one of yours.';
  }

  @override
  String get g18Opponent => 'Opponent';

  @override
  String get g18AiEasy => 'Easy — fires at random';

  @override
  String get g18AiNormal => 'Normal — hunts after a hit';

  @override
  String get g18AiHard => 'Hard — aims where ships fit';

  @override
  String get g18Shots => 'Shots';

  @override
  String get g18Enemy => 'Enemy';

  @override
  String get g18Yours => 'Yours';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enemy fleet destroyed in $count shots',
      one: 'Enemy fleet destroyed in $count shot',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'Your fleet was sunk';

  @override
  String get g18NewBattle => 'New Battle';

  @override
  String get g18EnemyWaters => 'Enemy waters';

  @override
  String get g18TapToFire => 'Tap to fire';

  @override
  String get g18YourFleet => 'Your fleet';

  @override
  String get g18IncomingFire => 'Incoming fire';

  @override
  String get g18HitCell => 'hit';

  @override
  String g18HitSunk(Object ship) {
    return 'hit, $ship sunk';
  }

  @override
  String get g18MissCell => 'miss';

  @override
  String get g18Unknown => 'unknown';

  @override
  String get g18Carrier => 'Carrier';

  @override
  String get g18Battleship => 'Battleship';

  @override
  String get g18Cruiser => 'Cruiser';

  @override
  String get g18Submarine => 'Submarine';

  @override
  String get g18Destroyer => 'Destroyer';

  @override
  String get g19Objective => 'Guess the hidden word one letter at a time.';

  @override
  String get g19Rule1 => 'Tap a letter to guess it.';

  @override
  String get g19Rule2 => 'Correct letters are revealed wherever they appear.';

  @override
  String get g19Rule3 => 'Each wrong letter draws another part of the figure.';

  @override
  String get g19Rule4 => 'Six wrong guesses and the round is lost.';

  @override
  String get g19Tip1 => 'Start with vowels — every word has at least one.';

  @override
  String get g19Tip2 =>
      'The category is a real hint; use it to narrow the field.';

  @override
  String get g19WordLength => 'Word length';

  @override
  String get g19AnyLength => 'Any length';

  @override
  String get g19Easy => 'Easy — 8 letters or more';

  @override
  String get g19Medium => 'Medium — 7 letters';

  @override
  String get g19Hard => 'Hard — 6 letters or fewer';

  @override
  String get g19Lives => 'Lives';

  @override
  String g19YouGot(Object word) {
    return 'You got \"$word\"';
  }

  @override
  String g19WordWas(Object word) {
    return 'The word was \"$word\"';
  }

  @override
  String get g19NextWord => 'Next Word';

  @override
  String g19WordLabel(Object letters) {
    return 'Word: $letters';
  }

  @override
  String get g19Blank => 'blank';

  @override
  String get g19NotTried => 'not tried';

  @override
  String get g19Correct => 'correct';

  @override
  String get g19Wrong => 'wrong';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return '$count of $max wrong guesses';
  }

  @override
  String get g19TopicAnimals => 'Animals';

  @override
  String get g19TopicFood => 'Food & Drink';

  @override
  String get g19TopicPlaces => 'Places';

  @override
  String get g19TopicScience => 'Science';

  @override
  String get g19TopicSport => 'Sport & Games';

  @override
  String get g19TopicArt => 'Music & Art';

  @override
  String get g19TopicEveryday => 'Everyday';

  @override
  String get g20Objective => 'Find every hidden word in the letter grid.';

  @override
  String get g20Rule1 =>
      'Words run in any direction, including backwards and diagonally — except on Easy, where they only run left to right or downwards.';

  @override
  String get g20Rule2 =>
      'Pick Easy (10×10), Normal (12×12) or Hard (14×14) from the menu.';

  @override
  String get g20Rule3 =>
      'Drag from the first letter to the last to claim a word.';

  @override
  String get g20Rule4 =>
      'Found words are highlighted and crossed off the list.';

  @override
  String get g20Rule5 => 'The puzzle is done when every word is found.';

  @override
  String get g20Tip1 =>
      'Scan for rare letters first — they narrow things down fast.';

  @override
  String get g20Tip2 =>
      'Check the diagonals; they are the easiest to overlook.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size, $count words';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size, $count words, forwards only';
  }

  @override
  String g20Won(Object time) {
    return 'All words found in $time';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, found';
  }

  @override
  String get commonConflict => 'conflict';

  @override
  String commonDigit(Object digit) {
    return 'Digit $digit';
  }

  @override
  String get commonNewBoard => 'New Board';

  @override
  String get commonNeeded => 'Needed';

  @override
  String get commonFilled => 'Filled';

  @override
  String get commonUndecided => 'undecided';

  @override
  String get commonCrossed => 'crossed';

  @override
  String get commonTarget => 'Target';

  @override
  String get g22Objective =>
      'Slide the tiles until they read 1 to 8 with the gap last.';

  @override
  String get g22Rule1 => 'Tap a tile next to the gap to slide it in.';

  @override
  String get g22Rule2 =>
      'Tiles further along a row or column slide as a group.';

  @override
  String get g22Rule3 => 'Every deal is guaranteed solvable.';

  @override
  String get g22Tip1 =>
      'Finish the top row first, then the left column — then the rest is a 2×2 puzzle.';

  @override
  String get g22Tip2 =>
      'The target shows the fewest moves possible from your starting board.';

  @override
  String get g22Perfect => 'Perfect — solved in the fewest possible moves';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Solved in $count moves (best possible was $best)',
      one: 'Solved in $count move (best possible was $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'Tap a tile beside the gap to slide it.';

  @override
  String get g22Gap => 'Gap';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'Tile $value, row $row, column $col';
  }

  @override
  String get g22InPlace => 'in place';

  @override
  String get g22CanMove => 'can move';

  @override
  String get g23Objective =>
      'Fill every white square with 1–9 so each run adds up to its clue.';

  @override
  String get g23Rule1 =>
      'A clue above the diagonal is the sum of the run to its right.';

  @override
  String get g23Rule2 =>
      'A clue below the diagonal is the sum of the run beneath it.';

  @override
  String get g23Rule3 => 'No digit may repeat within a single run.';

  @override
  String get g23Rule4 => 'Tap a square, then tap a digit to place it.';

  @override
  String get g23Tip1 =>
      'Short runs with extreme sums are the way in: 3 across two squares can only be 1 and 2.';

  @override
  String get g23Tip2 =>
      'A square shared by two runs is constrained twice — start there.';

  @override
  String get g23Reveal => 'Reveal the answer';

  @override
  String get g23Boards => 'Boards';

  @override
  String get g23Won => 'Every run adds up';

  @override
  String get g23Block => 'Block';

  @override
  String g23Clue(Object parts) {
    return 'Clue: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'down $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'across $sum';
  }

  @override
  String get g24Objective =>
      'Shade squares so no number repeats in any row or column.';

  @override
  String get g24Rule1 =>
      'Tap once to shade a square, again to circle it, again to clear it.';

  @override
  String get g24Rule2 => 'Two shaded squares may never share an edge.';

  @override
  String get g24Rule3 =>
      'All unshaded squares must stay connected as one region.';

  @override
  String get g24Rule4 => 'Only a repeated number is ever worth shading.';

  @override
  String get g24Tip1 =>
      'Three of the same number in a line means the middle one stays.';

  @override
  String get g24Tip2 =>
      'Circling is a note to yourself — use it for squares you have proved must remain.';

  @override
  String get g24Repeats => 'A number still repeats in a row or column.';

  @override
  String get g24Touching => 'Two shaded squares are touching.';

  @override
  String get g24NotRepeat => 'A shaded square was not a repeat.';

  @override
  String get g24Split =>
      'The unshaded squares are split into separate regions.';

  @override
  String get g24ShadeOne => 'Shade one square';

  @override
  String get g24Shaded => 'Shaded';

  @override
  String get g24Won => 'Every row and column is clean';

  @override
  String get g24Hint => 'Tap a square to shade it.';

  @override
  String get commonShaded => 'shaded';

  @override
  String get g24CircledState => 'circled';

  @override
  String get g25Objective =>
      'Paint the grid so each number sits on an island of that size, and the rest is one connected sea.';

  @override
  String get g25Rule1 =>
      'Tap a cell to cycle it: empty → sea → island → empty.';

  @override
  String get g25Rule2 =>
      'Every island holds exactly one number, equal to its size.';

  @override
  String get g25Rule3 => 'Islands never touch each other side by side.';

  @override
  String get g25Rule4 => 'The sea is all one piece and contains no 2×2 block.';

  @override
  String get g25Tip1 =>
      'A cell between two numbers must be sea — it cannot belong to both.';

  @override
  String get g25Tip2 => 'Start with the 1s: every neighbour of a 1 is sea.';

  @override
  String get g25Pool => 'A 2×2 block is all sea.';

  @override
  String get g25SeaSplit => 'The sea is split into separate parts.';

  @override
  String get g25BadIsland => 'An island is the wrong size.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cells still undecided.',
      one: '$count cell still undecided.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'Paint one cell';

  @override
  String get g25Sea => 'Sea';

  @override
  String get g25Left => 'Left';

  @override
  String get g25Won => 'Every island is the right size';

  @override
  String g25IslandOf(Object size) {
    return 'island of $size';
  }

  @override
  String get g25SeaState => 'sea';

  @override
  String get g25IslandState => 'island';

  @override
  String get g26Objective => 'Draw a single closed loop along the dots.';

  @override
  String get g26Rule1 =>
      'Tap between two dots to cycle: nothing → line → cross → nothing.';

  @override
  String get g26Rule2 =>
      'A number says how many of that cell’s four sides the loop uses.';

  @override
  String get g26Rule3 => 'The loop never branches or crosses itself.';

  @override
  String get g26Rule4 => 'All the lines must form one loop, not several.';

  @override
  String get g26Tip1 =>
      'A 0 means none of its sides are used — cross all four straight away.';

  @override
  String get g26Tip2 =>
      'Crosses are as useful as lines: ruling an edge out narrows the rest.';

  @override
  String get g26Start => 'Tap between two dots to draw a line.';

  @override
  String get g26Branch => 'A dot has more than two lines.';

  @override
  String get g26WrongClue => 'A number does not match its sides.';

  @override
  String get g26LooseEnd => 'The line has a loose end.';

  @override
  String get g26TwoLoops => 'There is more than one loop.';

  @override
  String get g26DrawOne => 'Draw one line';

  @override
  String get g26Lines => 'Lines';

  @override
  String get g26Won => 'One clean loop';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'Edge across from row $row, column $col, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'Edge down from row $row, column $col, $state';
  }

  @override
  String get commonBlank => 'blank';

  @override
  String get g26Line => 'line';

  @override
  String get g27Objective =>
      'Light every white square without any two bulbs shining on each other.';

  @override
  String get g27Rule1 =>
      'Tap a white square to cycle: empty → bulb → cross → empty.';

  @override
  String get g27Rule2 =>
      'A bulb lights its own square and shines along the row and column until a wall stops it.';

  @override
  String get g27Rule3 => 'No bulb may shine on another bulb.';

  @override
  String get g27Rule4 => 'A numbered wall must touch exactly that many bulbs.';

  @override
  String get g27Tip1 =>
      'A 0 rules out all four squares beside it — cross them straight away.';

  @override
  String get g27Tip2 =>
      'A 4 fills all four; a 3 in a corner is nearly as forced.';

  @override
  String get g27SeeEachOther => 'Two bulbs are shining on each other.';

  @override
  String get g27WrongClue => 'A numbered wall has the wrong bulb count.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count squares still dark.',
      one: '$count square still dark.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'Place one bulb';

  @override
  String get g27Bulbs => 'Bulbs';

  @override
  String get g27DarkPill => 'Dark';

  @override
  String get g27Won => 'Every square is lit';

  @override
  String get commonWall => 'wall';

  @override
  String g27WallNeeding(Object count) {
    return 'wall needing $count';
  }

  @override
  String get g27Lit => 'lit';

  @override
  String get g27DarkState => 'dark';

  @override
  String get g27Bulb => 'bulb';

  @override
  String get g28Objective =>
      'Pitch one tent beside every tree, matching the row and column counts.';

  @override
  String get g28Rule1 => 'Tap a square to cycle: empty → tent → grass → empty.';

  @override
  String get g28Rule2 =>
      'Each tent pairs with one tree directly above, below, left or right.';

  @override
  String get g28Rule3 => 'No two tents may touch, not even at a corner.';

  @override
  String get g28Rule4 =>
      'The numbers say how many tents belong in that row or column.';

  @override
  String get g28Tip1 =>
      'A row or column marked 0 can be filled with grass immediately.';

  @override
  String get g28Tip2 =>
      'A tree with only one free neighbour forces a tent there.';

  @override
  String get g28Touching => 'Two tents are touching.';

  @override
  String get g28NoPairing => 'The tents do not pair up with the trees.';

  @override
  String get g28WrongCount => 'A row or column count does not match.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more tents to pitch.',
      one: '$count more tent to pitch.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'Pitch one tent';

  @override
  String get g28Tents => 'Tents';

  @override
  String get g28Trees => 'Trees';

  @override
  String get g28Won => 'Every tree has its tent';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Column $column needs $count tents',
      one: 'Column $column needs $count tent',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Row $row needs $count tents',
      one: 'Row $row needs $count tent',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'tree';

  @override
  String get g28Tent => 'tent';

  @override
  String get g28Grass => 'grass';

  @override
  String get g29Objective =>
      'Fill the cells so every row and column matches its clue.';

  @override
  String get g29Rule1 =>
      'Tap a cell to cycle: unknown → filled → carved away → unknown.';

  @override
  String get g29Rule2 =>
      'A clue lists the lengths of the filled runs along that line, in order.';

  @override
  String get g29Rule3 => 'Runs are separated by at least one carved cell.';

  @override
  String get g29Rule4 =>
      'The shape is found when every row and column reads correctly.';

  @override
  String get g29Tip1 => 'A clue equal to the line length fills the whole line.';

  @override
  String get g29Tip2 =>
      'Carving a cell away is as useful as filling one — it splits the runs.';

  @override
  String get g29SettleOne => 'Settle one cell';

  @override
  String get g29Lines => 'Lines';

  @override
  String get g29Won => 'The shape reads correctly';

  @override
  String get g29NewShape => 'New Shape';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lines still to match.',
      one: '$count line still to match.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'Column $column clue $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'Row $row clue $runs';
  }

  @override
  String get g29Zero => 'zero';

  @override
  String get g29FilledState => 'filled';

  @override
  String get g29Carved => 'carved';

  @override
  String get g30Objective =>
      'Fill the grid so every row and column holds each digit once, and every cage hits its target.';

  @override
  String get g30Rule1 => 'Tap a cell, then tap a digit to place it.';

  @override
  String get g30Rule2 =>
      'A cage is the group outlined in bold; its label gives the target and the operator.';

  @override
  String get g30Rule3 => 'Subtraction and division work either way round.';

  @override
  String get g30Rule4 => 'A cage with a bare number simply holds that digit.';

  @override
  String get g30Tip1 => 'Single-cell cages are free — fill them in first.';

  @override
  String get g30Tip2 =>
      'A cage of two cells with a large product usually has few options.';

  @override
  String get g30FillOne => 'Fill one cell';

  @override
  String get g30Cages => 'Cages';

  @override
  String get g30Won => 'Every cage adds up';

  @override
  String g30Holds(Object target) {
    return 'This cell holds $target.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'This cage makes $target from $count cells.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'cage $label';
  }

  @override
  String get commonCpu => 'CPU';

  @override
  String get commonComputerWins => 'The computer wins.';

  @override
  String get commonComputerThinking => 'The computer is thinking…';

  @override
  String get commonDraw => 'A draw.';

  @override
  String get commonYourTurnBlack => 'Your turn — you are black.';

  @override
  String get commonWinningLine => 'winning line';

  @override
  String get commonSelected => 'selected';

  @override
  String get commonCanMoveHere => 'can move here';

  @override
  String get commonPuzzle => 'Puzzle';

  @override
  String get g31Objective =>
      'Work out which digit each letter stands for so the sum comes out.';

  @override
  String get g31Rule1 => 'Tap a letter, then tap a digit to assign it.';

  @override
  String get g31Rule2 => 'Every letter takes a different digit.';

  @override
  String get g31Rule3 => 'No word may begin with zero.';

  @override
  String get g31Rule4 => 'The puzzle is done when the addition is correct.';

  @override
  String get g31Tip1 =>
      'The leading letter of a longer answer is almost always 1.';

  @override
  String get g31Tip2 =>
      'Work the rightmost column first — it has no carry coming in.';

  @override
  String get g31ChoosePuzzle => 'Choose puzzle';

  @override
  String get g31RevealLetter => 'Reveal one letter';

  @override
  String get g31Letters => 'Letters';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — solved';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'Puzzle: $puzzle';
  }

  @override
  String get g31AssignAll => 'Assign every letter to check the sum.';

  @override
  String g31Correct(Object total) {
    return '$total — correct';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total, but the answer reads $target';
  }

  @override
  String g31Letter(Object letter) {
    return 'Letter $letter';
  }

  @override
  String get g31Unassigned => 'unassigned';

  @override
  String get g31InUse => 'in use';

  @override
  String get g32Objective =>
      'Arrange the numbers so every row, column and both diagonals add up to the same total.';

  @override
  String get g32Rule1 => 'Tap a square, then tap a number to place it.';

  @override
  String get g32Rule2 => 'Each number is used exactly once.';

  @override
  String get g32Rule3 => 'Dark squares were dealt for you and cannot be moved.';

  @override
  String get g32Rule4 =>
      'A number already on the board moves when you place it again.';

  @override
  String get g32Tip1 =>
      'The middle square of a 3×3 is always the middle number, 5.';

  @override
  String get g32Tip2 =>
      'A line that is already full and wrong will show in red.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · sums to $total';
  }

  @override
  String get g32FillOne => 'Fill one square';

  @override
  String get commonPlaced => 'Placed';

  @override
  String get g32Lines => 'Lines';

  @override
  String g32Won(Object total) {
    return 'Every line sums to $total';
  }

  @override
  String g32MustSum(Object total) {
    return 'Every line must sum to $total.';
  }

  @override
  String get g32Given => 'given';

  @override
  String get g32LineWrong => 'line wrong';

  @override
  String g32Number(Object number) {
    return 'Number $number';
  }

  @override
  String get g32PlacedState => 'placed';

  @override
  String get g33Objective =>
      'Work out what the circuit outputs for the inputs you are dealt.';

  @override
  String get g33Rule1 =>
      'Each round deals the input bits. Trace them through the gates.';

  @override
  String get g33Rule2 => 'Then predict the output: tap 0 or 1.';

  @override
  String get g33Rule3 =>
      'Once you answer, the wires light up and show what really happened.';

  @override
  String g33Rule4(Object count) {
    return 'Right answers in a row build a streak. After the $count hand-made circuits comes Random circuit: a new one every round.';
  }

  @override
  String get g33Tip1 => 'Work top to bottom, writing down each wire as you go.';

  @override
  String get g33Tip2 =>
      'NAND and NOR are just AND and OR with the answer flipped.';

  @override
  String get g33ChooseCircuit => 'Choose circuit';

  @override
  String get g33RandomOption => 'Random circuit (new every round)';

  @override
  String get g33RandomCircuit => 'Random circuit';

  @override
  String g33HalfAdder(Object formula) {
    return 'Half adder carry: $formula';
  }

  @override
  String get g33Majority => 'Majority: two or more inputs are 1';

  @override
  String g33Correct(Object value) {
    return 'Correct — the output is $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'The output is $value, not $guess';
  }

  @override
  String get g33NextCircuit => 'Next Circuit';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Depth $depth · $count gates',
      one: 'Depth $depth · $count gate',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'Another circuit';

  @override
  String get g33NewInputs => 'New inputs, same circuit';

  @override
  String g33Input(Object name, Object value) {
    return 'Input $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $gate of $inputs';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a and $b';
  }

  @override
  String get g33Question => 'What does the circuit output?';

  @override
  String g33Answer(Object value) {
    return 'Answer $value';
  }

  @override
  String get g33HintAnd => 'Output is 1 only when both inputs are 1.';

  @override
  String get g33HintOr => 'Output is 1 when at least one input is 1.';

  @override
  String get g33HintNot => 'Output is the inverse of A. B is not connected.';

  @override
  String get g33HintXor => 'Output is 1 when the inputs differ.';

  @override
  String get g33HintNand => 'Output is 0 only when both inputs are 1.';

  @override
  String get g33HintAndOr => 'AND the first two, then OR that with C.';

  @override
  String get g33HintAndBOrC => 'OR the last two, then AND that with A.';

  @override
  String get g33HintNotXor => 'Invert A first, then XOR the result with B.';

  @override
  String get g33HintXorNotC => 'A and B must differ, and C must be 0.';

  @override
  String get g33HintNor => 'NOR is 1 only when both of its inputs are 0.';

  @override
  String get g33HintHalfAdder => 'A must be 1, and exactly one of B or C.';

  @override
  String get g33HintMajority =>
      'Output is 1 when at least two of the three inputs are 1.';

  @override
  String get g33HintRandom =>
      'Work one gate at a time, writing each wire down.';

  @override
  String get g34Objective =>
      'Take objects from the piles. Who takes the last one is set by the rule you choose.';

  @override
  String get g34Rule1 =>
      'On your turn, take any number of objects from a single pile.';

  @override
  String get g34Rule2 => 'You must take at least one.';

  @override
  String get g34Rule3 =>
      'The computer plays perfect Nim — it never misses a win.';

  @override
  String get g34Rule4 =>
      'Switch between “last one wins” and “last one loses” from the menu.';

  @override
  String get g34Tip1 =>
      'A position is lost for you when every pile XORed together is zero.';

  @override
  String get g34Tip2 =>
      'Try to hand the computer a balanced position rather than take greedily.';

  @override
  String g34TakeFrom(Object pile) {
    return 'Take from pile $pile.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'The computer took $count from pile $pile.';
  }

  @override
  String get g34TapPile => 'Tap a pile to take from it.';

  @override
  String get g34ScoringRule => 'Scoring rule';

  @override
  String get g34Left => 'Left';

  @override
  String get g34WonBanner => 'You beat a perfect player';

  @override
  String get g34LostNormal => 'The computer took the last object';

  @override
  String get g34LostMisere => 'You were left with the last object';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pile $pile, $count objects',
      one: 'Pile $pile, $count object',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return 'Take $count';
  }

  @override
  String get g34RuleNormal => 'Last one wins';

  @override
  String get g34RuleNormalDesc => 'Take the final object to win.';

  @override
  String get g34RuleMisere => 'Last one loses';

  @override
  String get g34RuleMisereDesc =>
      'Whoever is forced to take the final object loses.';

  @override
  String get g35Objective => 'Close more boxes than the computer.';

  @override
  String get g35Rule1 =>
      'Tap between two dots to draw the edge nearest your finger.';

  @override
  String get g35Rule2 =>
      'Closing the fourth side of a box claims it — and you go again.';

  @override
  String get g35Rule3 => 'The game ends when every edge is drawn.';

  @override
  String get g35Rule4 => 'Most boxes wins.';

  @override
  String get g35Tip1 =>
      'Avoid drawing the third side of a box: it hands the box over.';

  @override
  String get g35Tip2 =>
      'Late on, opening the shortest chain gives away the fewest boxes.';

  @override
  String get g35YourTurn => 'Your turn — tap between two dots.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Level at $count boxes each',
      one: 'Level at $count box each',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'Edge across from row $row, column $col';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'Edge down from row $row, column $col';
  }

  @override
  String get g35Drawn => 'drawn';

  @override
  String get g35Open => 'open';

  @override
  String get g36Objective =>
      'Get your marks in a line before the computer does.';

  @override
  String get g36Rule1 => 'You are X and always move first.';

  @override
  String get g36Rule2 => 'Tap an empty square to place your mark.';

  @override
  String get g36Rule3 =>
      'Classic needs three in a row; Gomoku needs four on a 5×5 board.';

  @override
  String get g36Rule4 => 'A line may run across, down or diagonally.';

  @override
  String get g36Tip1 =>
      'The 3×3 computer plays perfectly — the best you can force is a draw.';

  @override
  String get g36Tip2 =>
      'On 3×3, taking the centre first is the strongest opening.';

  @override
  String get g36YourTurn => 'Your turn — you are X.';

  @override
  String get g36Variant => 'Variant';

  @override
  String get g36WinDrawLoss => 'W/D/L';

  @override
  String get g36DrawBanner => 'Nobody could force a line';

  @override
  String get g36Won => 'You got there first';

  @override
  String get g36Lost => 'The computer got there first';

  @override
  String get g36Gomoku => 'Gomoku 5×5';

  @override
  String get g37Objective =>
      'Get five of your stones in a row before the computer does.';

  @override
  String get g37Rule1 => 'You are black (●) and always move first.';

  @override
  String get g37Rule2 => 'Tap an intersection to place a stone.';

  @override
  String get g37Rule3 => 'A line of five may run across, down or diagonally.';

  @override
  String get g37Rule4 => 'Stones are never captured or removed.';

  @override
  String get g37Tip1 =>
      'An open three — three stones with space at both ends — becomes an unstoppable four if it is ignored.';

  @override
  String get g37Tip2 =>
      'Watch both ends of every line you build; a run walled off on both sides can never reach five.';

  @override
  String get g37Tip3 =>
      'Undo takes back your move and the computer’s reply together.';

  @override
  String get g37Full => 'The board is full — a draw.';

  @override
  String get g37WinLoss => 'W/L';

  @override
  String get g37DrawBanner => 'Neither side could make five';

  @override
  String get g37Won => 'Five in a row';

  @override
  String get g37Lost => 'The computer got five first';

  @override
  String get g37BlackStone => 'black stone';

  @override
  String get g37WhiteStone => 'white stone';

  @override
  String get g38Objective =>
      'Finish with more discs on the board than the computer.';

  @override
  String get g38Rule1 => 'You are black (●) and always move first.';

  @override
  String get g38Rule2 =>
      'A move must trap a line of the computer’s discs between the disc you place and one of your own.';

  @override
  String get g38Rule3 =>
      'Every trapped disc flips to your colour, in all directions at once.';

  @override
  String get g38Rule4 =>
      'With no legal move you pass, and the other side plays again.';

  @override
  String get g38Rule5 => 'The game ends when neither side can move.';

  @override
  String get g38Tip1 =>
      'Corners can never be flipped back — they are the strongest squares on the board.';

  @override
  String get g38Tip2 =>
      'Avoid the squares next to an empty corner; they usually hand it over.';

  @override
  String get g38Tip3 =>
      'Holding a big lead early is a trap. Fewer discs mid-game often means more choices later.';

  @override
  String g38DrawEach(Object count) {
    return 'A draw — $count each.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'You win $you–$cpu.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'The computer wins $cpu–$you.';
  }

  @override
  String get g38Passed => 'The computer had no move — your turn again.';

  @override
  String get g38DrawBanner => 'The board split evenly';

  @override
  String get g38Won => 'You finished with more discs';

  @override
  String get g38Lost => 'The computer finished with more discs';

  @override
  String get g38BlackDisc => 'black disc';

  @override
  String get g38WhiteDisc => 'white disc';

  @override
  String get g38Playable => 'playable';

  @override
  String get g39Objective =>
      'Find the move that forces checkmate. White always moves first.';

  @override
  String get g39Rule1 => 'Tap one of your pieces, then tap where it should go.';

  @override
  String get g39Rule2 => 'The squares it can legally reach are marked.';

  @override
  String get g39Rule3 =>
      'A mate-in-1 needs a single move; a mate-in-2 needs a second after Black replies.';

  @override
  String get g39Rule4 =>
      'Any move that actually mates is accepted, not just one stored answer.';

  @override
  String get g39Tip1 =>
      'Look for checks first, then ask which of them the king cannot answer.';

  @override
  String get g39Tip2 =>
      'A king with no escape squares is often mated by a piece its own pieces are blocking in.';

  @override
  String get g39Tip3 =>
      'Reveal plays the solution out if you would rather see it.';

  @override
  String get g39Solved => 'Checkmate — well played.';

  @override
  String get g39FinishIt => 'Now finish it.';

  @override
  String g39Replied(Object move) {
    return 'Black replied $move. Now finish it.';
  }

  @override
  String get g39Wrong => 'Not that one — try again.';

  @override
  String get g39Puzzles => 'Puzzles';

  @override
  String g39AllOption(Object count) {
    return 'All puzzles ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'Mate in one ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'Mate in two — harder ($count)';
  }

  @override
  String get g39Reveal => 'Reveal the solution';

  @override
  String get g39MateIn1 => 'Mate in one';

  @override
  String get g39MateIn2 => 'Mate in two';

  @override
  String get commonPuzzlePrevious => 'Previous puzzle';

  @override
  String get commonPuzzleNext => 'Next puzzle';

  @override
  String g39Title1(Object piece) {
    return 'Mate in 1 — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return 'Mate in 2 — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'Key piece: $piece on $square. One of its moves ends it immediately.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'Key piece: $piece on $square. Start with it — every black reply runs into mate.';
  }

  @override
  String get g39King => 'King';

  @override
  String get g39Queen => 'Queen';

  @override
  String get g39Rook => 'Rook';

  @override
  String get g39Bishop => 'Bishop';

  @override
  String get g39Knight => 'Knight';

  @override
  String get g39Pawn => 'Pawn';

  @override
  String get g39WhiteKing => 'white king';

  @override
  String get g39WhiteQueen => 'white queen';

  @override
  String get g39WhiteRook => 'white rook';

  @override
  String get g39WhiteBishop => 'white bishop';

  @override
  String get g39WhiteKnight => 'white knight';

  @override
  String get g39WhitePawn => 'white pawn';

  @override
  String get g39BlackKing => 'black king';

  @override
  String get g39BlackQueen => 'black queen';

  @override
  String get g39BlackRook => 'black rook';

  @override
  String get g39BlackBishop => 'black bishop';

  @override
  String get g39BlackKnight => 'black knight';

  @override
  String get g39BlackPawn => 'black pawn';

  @override
  String get g40Objective =>
      'Take every one of the computer’s pieces, or leave it with no move.';

  @override
  String get g40Rule1 => 'You are red and move first, up the board.';

  @override
  String get g40Rule2 =>
      'Pieces move one square diagonally onto a dark square.';

  @override
  String get g40Rule3 => 'Jump an adjacent enemy piece to capture it.';

  @override
  String get g40Rule4 =>
      'Capturing is compulsory — if a jump exists you must take it.';

  @override
  String get g40Rule5 =>
      'A jump that can continue must continue, in the same turn.';

  @override
  String get g40Rule6 =>
      'Reaching the far row crowns a piece, and a king moves both ways.';

  @override
  String get g40Tip1 =>
      'Because captures are forced, offering a piece can drag the computer somewhere it did not want to go.';

  @override
  String get g40Tip2 => 'Holding your back row stops the computer crowning.';

  @override
  String get g40Tip3 =>
      'With no capture or man move for 80 turns the game is a draw.';

  @override
  String get g40DrawStatus => 'A draw — no progress for a while.';

  @override
  String get g40KeepJumping => 'Keep jumping — you must.';

  @override
  String get g40MustCapture => 'You must capture.';

  @override
  String get g40YourTurn => 'Your turn — you are red.';

  @override
  String get g40DrawBanner => 'Neither side could make progress';

  @override
  String get g40Won => 'You cleared the board';

  @override
  String get g40Lost => 'The computer cleared the board';

  @override
  String get g40RedPiece => 'red piece';

  @override
  String get g40RedKing => 'red king';

  @override
  String get g40BlackPiece => 'black piece';

  @override
  String get g40BlackKing => 'black king';

  @override
  String get g40Movable => 'movable';

  @override
  String commonColumn(Object column) {
    return 'Column $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'Column $column card $position';
  }

  @override
  String get commonFaceDown => 'face down';

  @override
  String commonFoundation(Object suit) {
    return 'Foundation $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$rank of $suit';
  }

  @override
  String get commonRankAce => 'Ace';

  @override
  String get commonRankJack => 'Jack';

  @override
  String get commonRankQueen => 'Queen';

  @override
  String get commonRankKing => 'King';

  @override
  String get commonSuitSpades => 'spades';

  @override
  String get commonSuitHearts => 'hearts';

  @override
  String get commonSuitDiamonds => 'diamonds';

  @override
  String get commonSuitClubs => 'clubs';

  @override
  String get commonHome => 'Home';

  @override
  String get commonNewDeal => 'New Deal';

  @override
  String get commonAllFoundations => 'All four foundations complete.';

  @override
  String get commonTapDestination => 'Tap where the card should go.';

  @override
  String get commonHint => 'Hint';

  @override
  String get commonOpponent => 'Opponent';

  @override
  String commonPlayingLevel(Object level) {
    return 'Playing $level';
  }

  @override
  String get commonNotRecordedHint => 'Not recorded — you used a hint';

  @override
  String get commonLeft => 'Left';

  @override
  String get commonGiven => 'given';

  @override
  String get commonPlayable => 'playable';

  @override
  String get g41Objective => 'Clear all 144 tiles by taking matching pairs.';

  @override
  String get g41Rule1 =>
      'A tile is free when nothing rests on it and its left or right side is clear.';

  @override
  String get g41Rule2 => 'Tap two free tiles of the same kind to take them.';

  @override
  String get g41Rule3 =>
      'Any flower matches any other flower, and any season any season.';

  @override
  String get g41Rule4 =>
      'Shuffle redeals the tiles still on the board when you run out.';

  @override
  String get g41Tip1 =>
      'Every deal can be cleared, but not every legal move leads to a win.';

  @override
  String get g41Tip2 =>
      'Take tiles from the top and the ends first — they unlock the most.';

  @override
  String get g41Tip3 =>
      'Undo steps back if you strand yourself; a hint shows a pair that still leads to a finish.';

  @override
  String get g41Cleared => 'Board cleared.';

  @override
  String get g41NoMovesUndo => 'No moves left — undo or shuffle.';

  @override
  String get g41NoMovesShuffle => 'No moves left — shuffle to carry on.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tiles left.',
      one: '$count tile left.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'Shuffle';

  @override
  String get g41Shuffles => 'Shuffles';

  @override
  String get g41NoShuffle => 'Cleared without a shuffle';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cleared in $count shuffles',
      one: 'Cleared in $count shuffle',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'Tile $slot';
  }

  @override
  String get g41Free => 'free';

  @override
  String get g41Blocked => 'blocked';

  @override
  String get g41Hinted => 'hinted';

  @override
  String g41Circles(Object number) {
    return 'Circles $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'Bamboo $number';
  }

  @override
  String g41Characters(Object number) {
    return 'Characters $number';
  }

  @override
  String get g41WindEast => 'East wind';

  @override
  String get g41WindSouth => 'South wind';

  @override
  String get g41WindWest => 'West wind';

  @override
  String get g41WindNorth => 'North wind';

  @override
  String get g41DragonRed => 'Red dragon';

  @override
  String get g41DragonGreen => 'Green dragon';

  @override
  String get g41DragonWhite => 'White dragon';

  @override
  String g41Flower(Object number) {
    return 'Flower $number';
  }

  @override
  String g41Season(Object number) {
    return 'Season $number';
  }

  @override
  String get g42Objective => 'Build all four foundations from Ace up to King.';

  @override
  String get g42Rule1 =>
      'Tap a card to pick it up, then tap where it should go. Undo takes back a move; it counts as a move itself.';

  @override
  String get g42Rule2 =>
      'On the tableau, cards stack down in alternating colours.';

  @override
  String get g42Rule3 => 'Only a King may start an empty column.';

  @override
  String get g42Rule4 =>
      'A run of cards moves together only if it is already in order.';

  @override
  String get g42Rule5 =>
      'Tap the stock to turn a card — or three at a time, with only the top one playable, if you pick Draw three from the menu. The stock recycles when it runs out.';

  @override
  String get g42Tip1 =>
      'Turn up the face-down cards early — a buried column is dead weight.';

  @override
  String get g42Tip2 =>
      'Sending a card to a foundation too soon can strand the one that needed it. You can always take it back down.';

  @override
  String get g42Tip3 => 'Once every card is face up, finish takes over.';

  @override
  String get g42EveryCardUp => 'Every card is up — finish it.';

  @override
  String g42HomeCount(Object count) {
    return '$count of 52 home.';
  }

  @override
  String get g42Draw => 'Draw';

  @override
  String get g42DrawOne => 'Draw one card';

  @override
  String get g42DrawThree => 'Draw three — harder';

  @override
  String get g42Finish => 'Finish';

  @override
  String get g42StockRecycle => 'Stock, empty, tap to recycle';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Stock, $count cards',
      one: 'Stock, $count card',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'Waste';

  @override
  String get g43Objective => 'Build all four foundations from Ace up to King.';

  @override
  String get g43Rule1 =>
      'Every card is face up from the start — nothing is hidden.';

  @override
  String get g43Rule2 => 'Undo takes back a move; it counts as a move itself.';

  @override
  String get g43Rule3 =>
      'On the tableau, cards stack down in alternating colours.';

  @override
  String get g43Rule4 => 'Any card may start an empty column.';

  @override
  String get g43Rule5 => 'A free cell holds one card.';

  @override
  String get g43Rule6 =>
      'A run moves only if the free cells could carry it one at a time.';

  @override
  String get g43Tip1 =>
      'The move limit is (free cells + 1) × 2 for each empty column, so keeping cells free is what lets you move anything at all.';

  @override
  String get g43Tip2 =>
      'Emptying a column is worth more than it looks — it doubles what you can shift.';

  @override
  String get g43Tip3 =>
      'Almost every deal is winnable, so a dead end is usually a wrong turn rather than bad luck.';

  @override
  String get g43NoMoves => 'No moves left — deal again.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Holding $count cards — tap a destination.',
      one: 'Holding $count card — tap a destination.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Can move $count cards at once.',
      one: 'Can move $count card at once.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'Free cell $number';
  }

  @override
  String get g44Objective =>
      'Build eight runs from King down to Ace. Each completed run leaves the board.';

  @override
  String get g44Rule1 =>
      'Move a card onto one exactly one rank higher — a 7 goes on an 8.';

  @override
  String get g44Rule2 =>
      'A descending run moves as a single unit if nothing sits on top of it.';

  @override
  String get g44Rule3 => 'Any card may start an empty column.';

  @override
  String get g44Rule4 =>
      'Dealing adds one card to every column, but only when no column is empty.';

  @override
  String get g44Rule5 => 'Uncovering a face-down card turns it over.';

  @override
  String get g44Tip1 =>
      'Empty a column when you can — it is the only place a King will go.';

  @override
  String get g44Tip2 =>
      'Before dealing, check that every column can take the card it is about to get; a deal you cannot use is hard to recover from.';

  @override
  String get g44Tip3 =>
      'Undo is unlimited up to your last deal, so trying a line costs nothing.';

  @override
  String get g44AllRuns => 'All eight runs complete.';

  @override
  String get g44HoldingOne => 'Holding a card — tap where it goes.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Holding $count cards — tap where they go.',
      one: 'Holding $count card — tap where it goes.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'No moves left and nothing to undo.';

  @override
  String get g44FillEmpty => 'Fill the empty column before dealing.';

  @override
  String get g44NoMoves => 'No moves left — undo, or deal again.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count deals left',
      one: '$count deal left',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cards face down.',
      one: '$count card face down.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'Runs';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return '$done of $total runs completed';
  }

  @override
  String g44Deal(Object count) {
    return 'Deal ($count)';
  }

  @override
  String get g44CanDrop => 'can drop here';

  @override
  String get g45Objective =>
      'Finish with more stones in your store than your opponent.';

  @override
  String get g45Rule1 => 'Tap one of your six pits to pick up its stones.';

  @override
  String get g45Rule2 =>
      'Stones are dropped one per pit going anticlockwise, into your own store but never your opponent’s.';

  @override
  String get g45Rule3 =>
      'If the last stone lands in your store, you play again.';

  @override
  String get g45Rule4 =>
      'If it lands in an empty pit on your side, you capture that stone and everything in the pit opposite.';

  @override
  String get g45Rule5 =>
      'When one side runs out of stones, the other keeps what is left.';

  @override
  String get g45Tip1 =>
      'Free turns chain — look for a pit whose count reaches your store exactly, then look again.';

  @override
  String get g45Tip2 =>
      'An empty pit on your side is a trap waiting for a capture.';

  @override
  String get g45Tip3 =>
      'Watch what a move leaves opposite your opponent’s empty pits.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'You win $you–$opponent.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'Opponent wins $opponent–$you.';
  }

  @override
  String g45Draw(Object count) {
    return 'A draw at $count each.';
  }

  @override
  String get g45Thinking => 'Opponent thinking…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Captured $count stones.',
      one: 'Captured $count stone.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'Free turn — go again.';

  @override
  String get g45OpponentFreeTurn => 'Opponent earned a free turn.';

  @override
  String get g45YourTurn => 'Your turn — tap one of your pits.';

  @override
  String g45OpponentPit(Object number) {
    return 'Opponent pit $number';
  }

  @override
  String g45YourPit(Object number) {
    return 'Your pit $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, $count stones',
      one: '$place, $count stone',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'Your store';

  @override
  String get g45OpponentStore => 'Opponent store';

  @override
  String get g46Objective => 'Move the whole stack onto another peg.';

  @override
  String get g46Rule1 =>
      'Tap a peg to lift its top disc, then tap where it should go.';

  @override
  String get g46Rule2 => 'Only one disc moves at a time.';

  @override
  String get g46Rule3 => 'A disc may never rest on a smaller one.';

  @override
  String get g46Rule4 => 'Finishing on either of the other two pegs counts.';

  @override
  String get g46Tip1 =>
      'N discs always take 2^N − 1 moves at best: 7 for three, 63 for six.';

  @override
  String get g46Tip2 =>
      'To move N discs you first have to move N−1 out of the way, which is the whole puzzle in one sentence.';

  @override
  String get g46Tip3 =>
      'Undo is free — it takes the move back off your count too.';

  @override
  String g46SolvedPerfect(Object count) {
    return 'Solved in $count — the fewest possible.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return 'Solved in $moves, $wasted more than needed.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'Try disc $disc: $from → $to.';
  }

  @override
  String get g46TapPeg => 'Tap a peg to place it.';

  @override
  String g46MovesLeft(Object count) {
    return '$count moves from here at best.';
  }

  @override
  String get g46BestPossible => 'Best possible';

  @override
  String g46PerfectBanner(Object count) {
    return 'Perfect — $count moves';
  }

  @override
  String g46FewestFor(Object count) {
    return 'The fewest possible for $count discs';
  }

  @override
  String g46FewestIs(Object count) {
    return '$count is the fewest possible';
  }

  @override
  String get g46Discs => 'Discs';

  @override
  String g46Peg(Object name) {
    return 'Peg $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'discs $list';
  }

  @override
  String get g46HintTarget => 'hint target';

  @override
  String get g47Objective =>
      'Walk from the top-left corner to the star in the bottom-right.';

  @override
  String get g47Rule1 =>
      'Swipe on the maze, or use the arrow pad, to move one cell.';

  @override
  String get g47Rule2 =>
      'Walls block movement — you can only step through an opening.';

  @override
  String get g47Rule3 =>
      'Every maze has exactly one route between any two cells.';

  @override
  String get g47Rule4 =>
      'Steps count going backwards too, so a wrong turn costs you twice.';

  @override
  String get g47Tip1 =>
      'The hint shows the next move on the shortest route from wherever you are, not from the start.';

  @override
  String get g47Tip2 =>
      'A run that used a hint is not recorded as a best score.';

  @override
  String get g47Tip3 =>
      'Following the wall on one side always gets you out of a perfect maze, though rarely by the shortest route.';

  @override
  String g47SolvedPerfect(Object count) {
    return 'Solved in $count steps — the fewest possible.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return 'Solved in $steps steps — $optimal was possible.';
  }

  @override
  String get g47RouteShown => 'The route is shown.';

  @override
  String get g47KeepGoing => 'Keep going.';

  @override
  String g47TryMoving(Object direction) {
    return 'Try moving $direction.';
  }

  @override
  String g47StepsLeft(Object count) {
    return '$count steps from here at best.';
  }

  @override
  String get g47BackToStart => 'Back to start';

  @override
  String get g47Steps => 'Steps';

  @override
  String get g47Shortest => 'Shortest';

  @override
  String g47PerfectBanner(Object count) {
    return 'Perfect route — $count steps';
  }

  @override
  String g47SolvedBanner(Object count) {
    return 'Solved in $count steps';
  }

  @override
  String g47ShortestWas(Object count) {
    return '$count steps was the shortest route';
  }

  @override
  String get g47NewMaze => 'New Maze';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'Maze, $size by $size. You are at row $row, column $col. $steps steps from the goal.';
  }

  @override
  String get g47Solve => 'Solve';

  @override
  String g47Move(Object direction) {
    return 'Move $direction';
  }

  @override
  String get g47Blocked => 'blocked';

  @override
  String get g48Objective =>
      'Watch two search algorithms find the shortest route through the same grid, and see how differently they work.';

  @override
  String get g48Rule1 =>
      'Drag on the grid to draw walls, or tap one to remove it.';

  @override
  String get g48Rule2 =>
      'The green corner is the start and the red corner is the goal.';

  @override
  String get g48Rule3 =>
      'Breadth-first search spreads out evenly in every direction.';

  @override
  String get g48Rule4 =>
      'A* uses the distance left to go as a guide, so it aims at the goal.';

  @override
  String get g48Rule5 =>
      'Both always return a shortest route — the difference is how much work they do to find it.';

  @override
  String get g48Tip1 =>
      'Run both on one grid to see the difference: A* usually looks at little more than half as many cells.';

  @override
  String get g48Tip2 =>
      'Wall off a corridor and A* loses its advantage — the guess only helps when the direct line is roughly right.';

  @override
  String get g48Tip3 =>
      'Random grids always keep a route open, so a search never fails unless you close one yourself.';

  @override
  String get g48Searching => 'Searching…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'Draw walls, then run $algorithm.';
  }

  @override
  String get g48NoRouteRemove => 'No route — remove a wall or randomise.';

  @override
  String get g48NoRoute => 'No route to the goal.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm looked at $count fewer cells than $other.';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm looked at $count more cells than $other.';
  }

  @override
  String get g48Same => 'Both looked at the same number of cells.';

  @override
  String g48Found(Object steps, Object cells) {
    return 'Route found in $steps steps, after looking at $cells cells.';
  }

  @override
  String get g48LookedAt => 'Looked at';

  @override
  String get g48Route => 'Route';

  @override
  String get g48BestAStar => 'Best A*';

  @override
  String g48Run(Object algorithm) {
    return 'Run $algorithm';
  }

  @override
  String get g48Random => 'Random';

  @override
  String get g48Clear => 'Clear';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm looked at $cells cells, route $steps steps';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: $cells cells · $steps steps';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'Grid, $walls walls. $cells cells searched.';
  }

  @override
  String get g48NoRouteShown => 'No route shown.';

  @override
  String g48RouteOf(Object steps) {
    return 'Route of $steps steps.';
  }

  @override
  String get g48BfsDesc => 'Explores evenly in all directions.';

  @override
  String get g48AStarDesc => 'Aims at the goal using Manhattan distance.';

  @override
  String get g49Objective =>
      'Join every island with bridges so each has exactly its number, and all islands are linked into one group.';

  @override
  String get g49Rule1 =>
      'Tap one island, then another, to build a bridge between them.';

  @override
  String get g49Rule2 =>
      'Tap the same pair again for a double bridge, and once more to clear.';

  @override
  String get g49Rule3 =>
      'Bridges run straight across or straight down — never diagonally.';

  @override
  String get g49Rule4 =>
      'Bridges may not cross each other or pass over an island.';

  @override
  String get g49Rule5 =>
      'An island is done when its bridge count matches its number.';

  @override
  String get g49Tip1 =>
      'An island showing 8 must take two bridges in all four directions, so those are always safe to draw first.';

  @override
  String get g49Tip2 =>
      'A 1 next to a 1 can never be joined — that would strand the pair from everything else.';

  @override
  String get g49Tip3 =>
      'Finishing every number is not enough: the islands must all connect into a single group.';

  @override
  String get g49Building => 'Building a puzzle…';

  @override
  String get g49Connected => 'Every island connected.';

  @override
  String g49NeedsMore(Object count) {
    return 'Tap another island — this one needs $count more.';
  }

  @override
  String get g49IslandDone =>
      'This island is done. Tap another to connect elsewhere.';

  @override
  String get g49NotConnected =>
      'All numbers met, but the islands are not all connected.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count islands still need bridges.',
      one: '$count island still needs bridges.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'Clear bridges';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'Island at row $row column $col, needs $needed, has $built';
  }

  @override
  String get g49Done => 'done';

  @override
  String get g50Objective =>
      'Fill every empty cell with a 0 or a 1 without breaking a rule.';

  @override
  String get g50Rule1 => 'Tap a cell to cycle it: empty, 0, 1, empty again.';

  @override
  String get g50Rule2 =>
      'No three of the same digit may sit next to each other, across or down.';

  @override
  String get g50Rule3 => 'Each row and each column holds as many 0s as 1s.';

  @override
  String get g50Rule4 =>
      'No two rows may be identical, and no two columns may be identical.';

  @override
  String get g50Rule5 => 'Given digits are shaded and cannot be changed.';

  @override
  String get g50Tip1 =>
      'A pair like 0 0 forces a 1 on both sides — that is the move to look for first.';

  @override
  String get g50Tip2 =>
      'A gap between two matching digits, 1 _ 1, must take the other digit.';

  @override
  String get g50Tip3 =>
      'When a row already has all its 1s, every remaining cell is a 0.';

  @override
  String get g50AllRules => 'Every rule satisfied.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cells break a rule.',
      one: '$count cell breaks a rule.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'The grid is full but something is wrong.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cells left to fill.',
      one: '$count cell left to fill.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'Hide mistakes';

  @override
  String get commonShowMistakes => 'Show mistakes';

  @override
  String get commonClearEntries => 'Clear my entries';

  @override
  String get commonRevealCell => 'Reveal a cell';

  @override
  String get commonBreaksRule => 'breaks a rule';

  @override
  String get g51Objective =>
      'Work out which house holds each value of every category — then answer the question.';

  @override
  String get g51Rule1 =>
      'The houses stand in a row, numbered from 1 on the left.';

  @override
  String get g51Rule2 =>
      'Classic is the famous five-house riddle. Easy, Medium and Hard deal a new riddle of 3, 4 or 5 houses each time.';

  @override
  String get g51Rule3 =>
      'Every value appears in exactly one house, so no value repeats in a row of the grid.';

  @override
  String get g51Rule4 => 'Tap a cell to cycle through that category’s values.';

  @override
  String get g51Rule5 =>
      'The clues are enough to pin down one arrangement and no other.';

  @override
  String get g51Tip1 =>
      '\"The Norwegian lives in the first house\" and \"the centre house drinks milk\" each fix a cell outright — start there.';

  @override
  String get g51Tip2 =>
      '\"Next to\" means either side; \"immediately left of\" does not.';

  @override
  String get g51Tip3 =>
      'The clue list is always a tap away, and highlights the ones your grid currently contradicts.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count clues are contradicted.',
      one: '$count clue is contradicted.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => 'A value is used twice in the same row.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cells left to work out.',
      one: '$count cell left to work out.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'Riddle';

  @override
  String get g51ClassicOption => 'Classic (5 houses)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level ($houses houses, new each time)';
  }

  @override
  String get g51ClearGrid => 'Clear the grid';

  @override
  String get g51StopChecking => 'Stop checking';

  @override
  String get g51CheckWork => 'Check my work';

  @override
  String get g51StartOver => 'Start Over';

  @override
  String get g51NewRiddle => 'New Riddle';

  @override
  String get g51ClassicLine => 'Classic riddle · 5 houses';

  @override
  String g51SizeLine(Object level, Object houses) {
    return '$level riddle · $houses houses';
  }

  @override
  String get g51Grid => 'Grid';

  @override
  String get g51Clues => 'Clues';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'Clue $number. $clue';
  }

  @override
  String get g51Contradicts => 'Your grid contradicts this.';

  @override
  String g51House(Object number) {
    return 'House $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, house $house';
  }

  @override
  String get g51UsedTwice => 'used twice';

  @override
  String get g51Wrong => 'wrong';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return '$who lives in house $house.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$a is $b.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return '$a lives directly left of $b.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return '$a lives next to $b.';
  }

  @override
  String g51Question(Object who) {
    return 'Who is $who?';
  }

  @override
  String get g51ClassicQuestion => 'Who owns the fish?';

  @override
  String get g51Classic1 => 'The Brit lives in the red house.';

  @override
  String get g51Classic2 => 'The Swede keeps dogs.';

  @override
  String get g51Classic3 => 'The Dane drinks tea.';

  @override
  String get g51Classic4 =>
      'The green house is immediately left of the white house.';

  @override
  String get g51Classic5 => 'The green house’s owner drinks coffee.';

  @override
  String get g51Classic6 => 'The person who smokes Marlboro keeps birds.';

  @override
  String get g51Classic7 => 'The owner of the yellow house smokes Dunhill.';

  @override
  String get g51Classic8 => 'The man in the centre house drinks milk.';

  @override
  String get g51Classic9 => 'The Norwegian lives in the first house.';

  @override
  String get g51Classic10 =>
      'The man who smokes Blend lives next to the cat owner.';

  @override
  String get g51Classic11 =>
      'The man who keeps horses lives next to the Dunhill smoker.';

  @override
  String get g51Classic12 => 'The BlueMaster smoker drinks beer.';

  @override
  String get g51Classic13 => 'The German smokes Prince.';

  @override
  String get g51Classic14 => 'The Norwegian lives next to the blue house.';

  @override
  String get g51Classic15 =>
      'The Blend smoker has a neighbour who drinks water.';

  @override
  String get g51CatNationality => 'Nationality';

  @override
  String get g51CatColour => 'Colour';

  @override
  String get g51CatPet => 'Pet';

  @override
  String get g51CatDrink => 'Drink';

  @override
  String get g51CatHobby => 'Hobby';

  @override
  String get g51CatSmoke => 'Smoke';

  @override
  String get g51VBrit => 'Brit';

  @override
  String get g51VSwede => 'Swede';

  @override
  String get g51VDane => 'Dane';

  @override
  String get g51VNorwegian => 'Norwegian';

  @override
  String get g51VGerman => 'German';

  @override
  String get g51VItalian => 'Italian';

  @override
  String get g51VRed => 'Red';

  @override
  String get g51VGreen => 'Green';

  @override
  String get g51VWhite => 'White';

  @override
  String get g51VYellow => 'Yellow';

  @override
  String get g51VBlue => 'Blue';

  @override
  String get g51VOrange => 'Orange';

  @override
  String get g51VDog => 'Dog';

  @override
  String get g51VCat => 'Cat';

  @override
  String get g51VBird => 'Bird';

  @override
  String get g51VHorse => 'Horse';

  @override
  String get g51VFish => 'Fish';

  @override
  String get g51VRabbit => 'Rabbit';

  @override
  String get g51VTea => 'Tea';

  @override
  String get g51VCoffee => 'Coffee';

  @override
  String get g51VMilk => 'Milk';

  @override
  String get g51VJuice => 'Juice';

  @override
  String get g51VWater => 'Water';

  @override
  String get g51VCocoa => 'Cocoa';

  @override
  String get g51VBeer => 'Beer';

  @override
  String get g51VChess => 'Chess';

  @override
  String get g51VPainting => 'Painting';

  @override
  String get g51VGardening => 'Gardening';

  @override
  String get g51VCycling => 'Cycling';

  @override
  String get g51VMusic => 'Music';

  @override
  String get g51VReading => 'Reading';

  @override
  String get g51PBrit => 'the Brit';

  @override
  String get g51PSwede => 'the Swede';

  @override
  String get g51PDane => 'the Dane';

  @override
  String get g51PNorwegian => 'the Norwegian';

  @override
  String get g51PGerman => 'the German';

  @override
  String get g51PItalian => 'the Italian';

  @override
  String get g51PRed => 'the person in the red house';

  @override
  String get g51PGreen => 'the person in the green house';

  @override
  String get g51PWhite => 'the person in the white house';

  @override
  String get g51PYellow => 'the person in the yellow house';

  @override
  String get g51PBlue => 'the person in the blue house';

  @override
  String get g51POrange => 'the person in the orange house';

  @override
  String get g51PDog => 'the dog owner';

  @override
  String get g51PCat => 'the cat owner';

  @override
  String get g51PBird => 'the bird owner';

  @override
  String get g51PHorse => 'the horse owner';

  @override
  String get g51PFish => 'the fish owner';

  @override
  String get g51PRabbit => 'the rabbit owner';

  @override
  String get g51PTea => 'the tea drinker';

  @override
  String get g51PCoffee => 'the coffee drinker';

  @override
  String get g51PMilk => 'the milk drinker';

  @override
  String get g51PJuice => 'the juice drinker';

  @override
  String get g51PWater => 'the water drinker';

  @override
  String get g51PCocoa => 'the cocoa drinker';

  @override
  String get g51PChess => 'the chess player';

  @override
  String get g51PPainting => 'the painter';

  @override
  String get g51PGardening => 'the gardener';

  @override
  String get g51PCycling => 'the cyclist';

  @override
  String get g51PMusic => 'the musician';

  @override
  String get g51PReading => 'the reader';

  @override
  String get commonClearCell => 'Clear the cell';

  @override
  String get commonPickCellFirst => 'pick a cell first';

  @override
  String get commonRepeated => 'repeated';

  @override
  String commonNumberButton(Object number) {
    return 'Number $number';
  }

  @override
  String commonNumberCell(Object number) {
    return 'number $number';
  }

  @override
  String get g52Objective =>
      'Place two stars in every row, every column and every outlined region.';

  @override
  String get g52Rule1 =>
      'Tap a cell once for a star, again to mark it as ruled out, again to clear it.';

  @override
  String get g52Rule2 => 'No two stars may touch — not even diagonally.';

  @override
  String get g52Rule3 =>
      'Every row, column and region takes exactly two stars, no more.';

  @override
  String get g52Rule4 =>
      'The dots are only your own notes; they do not affect the rules.';

  @override
  String get g52Tip1 =>
      'A region squeezed into two rows must use both of them, so every other cell in those rows is ruled out.';

  @override
  String get g52Tip2 =>
      'Once a row has its two stars, rule out the rest of it — that usually settles a neighbouring region.';

  @override
  String get g52Tip3 =>
      'A star rules out all eight cells around it, which is the strongest single deduction on the board.';

  @override
  String get g52AllStars => 'Every row, column and region has two stars.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stars break a rule.',
      one: '$count star breaks a rule.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong => 'All stars placed, but something is wrong.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stars left to place.',
      one: '$count star left to place.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'Clear my marks';

  @override
  String get g52Stars => 'Stars';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, $count stars',
      one: '$size×$size, $count star',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'Reveal a star';

  @override
  String g52Region(Object region) {
    return 'region $region';
  }

  @override
  String get g52Star => 'star';

  @override
  String get g52RuledOut => 'ruled out';

  @override
  String get g53Objective =>
      'Fill every thermometer so the number beside each row and column matches how many of its cells hold mercury.';

  @override
  String get g53Rule1 =>
      'Mercury rises from the round bulb end and never leaves a gap.';

  @override
  String get g53Rule2 =>
      'Tap a cell to fill up to it; tap it again to drain back below it.';

  @override
  String get g53Rule3 =>
      'A thermometer may be left empty, filled to the top, or anywhere between.';

  @override
  String get g53Rule4 =>
      'Every cell on the board belongs to exactly one thermometer.';

  @override
  String get g53Tip1 =>
      'A row whose clue equals its width must be completely full, which fixes the bottom of every thermometer crossing it.';

  @override
  String get g53Tip2 =>
      'A clue of zero empties every bulb in that line — and a bulb that cannot fill means nothing above it can either.';

  @override
  String get g53Tip3 =>
      'Work from the bulbs: mercury has to reach a cell before anything past it can fill.';

  @override
  String get g53AllMatch => 'Every row and column matches.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lines have too much mercury.',
      one: '$count line has too much mercury.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lines do not match yet.',
      one: '$count line does not match yet.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'Drain every thermometer';

  @override
  String get g53LinesLeft => 'Lines left';

  @override
  String get g53FillOne => 'Fill one thermometer';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'Column $column needs $needed, has $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'Row $row needs $needed, has $has';
  }

  @override
  String g53Thermometer(Object number) {
    return 'thermometer $number';
  }

  @override
  String get g53Bulb => 'bulb';

  @override
  String get g53Tip => 'tip';

  @override
  String get g53Middle => 'middle';

  @override
  String get g53Filled => 'filled';

  @override
  String get g54Rule2 =>
      'No three of the same digit may sit together, across or down.';

  @override
  String get g54Rule5 => 'Shaded digits are given and cannot be changed.';

  @override
  String get g54Tip1 =>
      'A pair like 1 1 forces a 0 on both sides — look for those first.';

  @override
  String get g54Tip2 =>
      'A gap between matching digits, 0 _ 0, must take the other digit.';

  @override
  String get g54Tip3 =>
      'Everyone gets the same daily puzzle, so a solved one stays solved until tomorrow.';

  @override
  String get g54DailyDone => 'Today’s puzzle is done. A new one tomorrow.';

  @override
  String get g54Today => 'Today';

  @override
  String get g54Daily => 'Daily';

  @override
  String get g54Practice => 'Practice';

  @override
  String g54DailyNumber(Object day) {
    return 'Daily #$day';
  }

  @override
  String get g55Objective =>
      'Fill the grid with building heights so every edge number matches how many buildings are visible from that side.';

  @override
  String get g55Rule1 =>
      'Each row and column uses every height from 1 to the grid size once.';

  @override
  String get g55Rule2 =>
      'A building is visible unless something taller stands in front of it.';

  @override
  String get g55Rule3 =>
      'Tap a cell, then a height. Tap the same height again to clear it.';

  @override
  String get g55Rule4 =>
      'The numbers outside the grid count visible buildings looking in.';

  @override
  String get g55Tip1 =>
      'A clue of 1 means the tallest building is right at that edge.';

  @override
  String get g55Tip2 =>
      'A clue equal to the grid size means the line climbs steadily: 1, 2, 3, and so on.';

  @override
  String get g55Tip3 =>
      'A clue of 2 on a 4×4 rules out the tallest building from the two cells nearest that edge.';

  @override
  String get g55AllClues => 'Every clue matches.';

  @override
  String get g55HeightRepeated => 'A height is repeated in a row or column.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lines do not match their clues.',
      one: '$count line does not match its clue.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'Choose a height for that cell.';

  @override
  String g55HeightButton(Object height) {
    return 'Height $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'height $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'Top clue $number: $clue visible, currently $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'Bottom clue $number: $clue visible, currently $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'Left clue $number: $clue visible, currently $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'Right clue $number: $clue visible, currently $visible';
  }

  @override
  String get g55NoMatch => 'does not match';

  @override
  String get g56Objective =>
      'Fill the grid so each row and column uses every value once, and every inequality sign between two cells holds.';

  @override
  String get g56Rule1 =>
      'A row or column of an N×N grid uses each value from 1 to N once.';

  @override
  String get g56Rule2 => 'The signs between cells point at the smaller value.';

  @override
  String get g56Rule3 =>
      'Tap a cell, then a value. Tap the same value again to clear it.';

  @override
  String get g56Rule4 =>
      'Only some cells are given — the signs carry most of the puzzle.';

  @override
  String get g56Tip1 =>
      'A chain of signs all pointing the same way fixes the whole run: on a 5×5, a < b < c < d < e can only be 1 2 3 4 5.';

  @override
  String get g56Tip2 =>
      'A cell on the large side of a sign can never be 1, and one on the small side can never be N.';

  @override
  String get g56Tip3 =>
      'Every sign in the puzzle is needed — if you can ignore one, you have made a mistake somewhere.';

  @override
  String get g56AllSigns => 'Every sign holds.';

  @override
  String get g56ValueRepeated => 'A value is repeated in a row or column.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count signs are contradicted.',
      one: '$count sign is contradicted.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'Choose a value for that cell.';

  @override
  String g56ValueButton(Object value) {
    return 'Value $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'value $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'Sign between row $row1 column $col1 and row $row2 column $col2: the first is smaller';
  }

  @override
  String get g56Contradicted => 'contradicted';

  @override
  String get g57Objective =>
      'Fill the grid with the numbers 1 upwards so each number touches the next.';

  @override
  String get g57Rule1 =>
      'Touching includes diagonals, so a number has up to eight neighbours.';

  @override
  String get g57Rule2 =>
      'Every cell is used exactly once, and every number appears once.';

  @override
  String get g57Rule3 =>
      'Tap a cell, then a number. Tap the same number again to clear it.';

  @override
  String get g57Rule4 => 'The first and last numbers are always given.';

  @override
  String get g57Tip1 =>
      'Work outwards from a given number — its neighbours are the only places the next number can go.';

  @override
  String get g57Tip2 =>
      'When two givens are a few apart, count the cells between them: the gap has to be bridged exactly.';

  @override
  String get g57Tip3 =>
      'A corner cell has only three neighbours, so the chain usually has to pass straight through it.';

  @override
  String get g57ChainDone => 'The chain runs all the way through.';

  @override
  String get g57NumberTwice => 'A number is used more than once.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count numbers do not touch the next.',
      one: '$count number does not touch the next.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'Choose a number for that cell.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cells left — next is $next.',
      one: '$count cell left — next is $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'already placed';

  @override
  String get g57NextNeeded => 'next needed';

  @override
  String get g57NotTouchingNext => 'does not touch the next';

  @override
  String get g58Objective =>
      'Fill the grid with the numbers 1 upwards so each number sits next to the one after it.';

  @override
  String get g58Rule1 =>
      'Next to means across or down only — diagonals do not count.';

  @override
  String get g58Tip1 =>
      'With only four directions, a corner cell has two neighbours — the chain has to turn there.';

  @override
  String get g58Tip2 =>
      'Two givens that differ by two have exactly one cell between them, and it must touch both.';

  @override
  String get g58Tip3 =>
      'This is Hidato without diagonals, which makes each step far more forced.';

  @override
  String get g59Objective =>
      'Fill the grid so every row and column holds each digit once, and every cage hits its target.';

  @override
  String get g59Rule1 => 'Tap a cell, then tap a digit to place it.';

  @override
  String get g59Rule2 =>
      'A cage is the group outlined in bold; its label reads operator first, as in +12 or ×24.';

  @override
  String get g59Rule3 => 'Subtraction and division work either way round.';

  @override
  String get g59Rule4 => 'A cage with a bare number simply holds that digit.';

  @override
  String get g59Tip1 =>
      'A two-cell cage with a large product usually has only one pair that fits.';

  @override
  String get g59Tip2 =>
      'Start where a cage and a nearly full row cross — the cage narrows the digit and the row rules out the rest.';

  @override
  String get g59Tip3 =>
      'Calcudoku is the same puzzle as Math Cages, with the operator written first.';

  @override
  String get g60Objective =>
      'Fill every region with the numbers 1 up to its size, so no two touching cells hold the same number.';

  @override
  String get g60Rule1 =>
      'A region of three cells holds 1, 2 and 3 — each exactly once.';

  @override
  String get g60Rule2 =>
      'Touching includes diagonals, so a number has up to eight neighbours it may not repeat in.';

  @override
  String get g60Rule4 =>
      'Given numbers are printed in bold and cannot be changed.';

  @override
  String get g60Tip1 =>
      'Start with the smallest regions. A two-cell region only has two arrangements.';

  @override
  String get g60Tip2 =>
      'A 1 rules out 1 in all eight cells around it, which often settles a neighbouring region at once.';

  @override
  String get g60Tip3 =>
      'Where a large region wraps around a small one, the small one usually resolves first.';

  @override
  String get g60AllRegions => 'Every region is filled correctly.';

  @override
  String get g60RepeatedInRegion => 'A number is repeated inside a region.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pairs of touching cells share a number.',
      one: '$count pair of touching cells shares a number.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'That region holds 1 to $highest — choose one.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cells left.',
      one: '$count cell left.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'too large for this region';

  @override
  String g60Region(Object region, Object size) {
    return 'region $region of $size cells';
  }

  @override
  String get g61Objective =>
      'Divide the whole grid into regions, one around each dot, so every region looks the same after a half turn about its dot.';

  @override
  String get g61Rule1 =>
      'Every cell belongs to exactly one region, and every region holds exactly one dot.';

  @override
  String get g61Rule2 =>
      'A region must be unchanged by a 180° turn about its own dot.';

  @override
  String get g61Rule3 =>
      'A region has to be joined up — cells touching only at a corner are not connected.';

  @override
  String get g61Rule4 =>
      'Tap a cell to give it to the nearest galaxy that can take it. Tap again to cycle through the others, and long-press to clear it.';

  @override
  String get g61Tip1 =>
      'Each tap claims the cell and its mirror at once, so you are always placing a symmetric pair.';

  @override
  String get g61Tip2 =>
      'Start at the corners and edges. A cell near the rim can only belong to a dot near the same rim, so there is often just one choice.';

  @override
  String get g61Tip3 =>
      'A dot in the middle of a cell can own that cell alone; a dot on an edge or corner always owns at least two or four.';

  @override
  String get g61AllWhole => 'Every galaxy is whole and symmetric.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count galaxies are not joined up.',
      one: '$count galaxy is not joined up.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cells have no mirror in their galaxy.',
      one: '$count cell has no mirror in its galaxy.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => 'Every cell is claimed — check the shapes.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cells left to claim. Filling galaxy $galaxy.',
      one: '$count cell left to claim. Filling galaxy $galaxy.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'Clear my claims';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count galaxies',
      one: '$size×$size · $count galaxy',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return 'Galaxy $number';
  }

  @override
  String g61GalaxyCell(Object number) {
    return 'galaxy $number';
  }

  @override
  String get g61Unclaimed => 'unclaimed';

  @override
  String get g61Dot => 'dot';

  @override
  String g61OutOfReach(Object number) {
    return 'out of reach for galaxy $number';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count options',
      one: '$count option',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'Colour every cell light or dark so that each colour forms one connected region, and no 2×2 square is all one colour.';

  @override
  String get g62Rule1 =>
      'Connected means joined edge to edge — touching at a corner does not count.';

  @override
  String get g62Rule2 =>
      'Every cell ends up one colour or the other; none is left blank.';

  @override
  String get g62Rule3 => 'Tap a cell to cycle it: blank, light, dark, blank.';

  @override
  String get g62Rule4 => 'Given cells are marked and cannot be changed.';

  @override
  String get g62Tip1 =>
      'Look for a cell where one colour would make a 2×2 block. The other colour is then forced.';

  @override
  String get g62Tip2 =>
      'A colour cannot be walled off. If colouring a cell would cut a region in two, it must be the other colour.';

  @override
  String get g62Tip3 =>
      'Corners are a good start: a corner and its two neighbours often settle each other.';

  @override
  String get g62AllWhole => 'Both regions are whole, with no 2×2 block.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 2×2 squares are all one colour.',
      one: '$count 2×2 square is all one colour.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'The light region is in more than one piece.';

  @override
  String get g62DarkSplit => 'The dark region is in more than one piece.';

  @override
  String get g62BothSplit => 'Both regions are in more than one piece.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cells left to colour.',
      one: '$count cell left to colour.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'Clear my colours';

  @override
  String get g62Light => 'light';

  @override
  String get g62Dark => 'dark';

  @override
  String get g62InBlock => 'in a 2 by 2 square of one colour';

  @override
  String get g63Objective =>
      'A complete set of dominoes is laid out face up, but the lines between them are missing. Pair up neighbouring cells to find every domino.';

  @override
  String get g63Rule1 => 'Each domino covers two cells that share an edge.';

  @override
  String get g63Rule2 =>
      'Every domino in the set appears exactly once, so no two pairs may read the same.';

  @override
  String get g63Rule3 => 'Every cell belongs to exactly one domino.';

  @override
  String get g63Rule4 =>
      'Tap one cell then a neighbour to pair them; tap a paired cell twice to break it.';

  @override
  String get g63Tip1 =>
      'Start with a pair of numbers that appears only once on the whole grid — that domino has only one possible home.';

  @override
  String get g63Tip2 =>
      'The tally below shows which dominoes you still owe. A number that appears in few places is worth looking at.';

  @override
  String get g63Tip3 =>
      'A cell in a corner has only two neighbours, so it is often settled early.';

  @override
  String get g63AllFound => 'Every domino is accounted for.';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'You have used $dominoes more than once.';
  }

  @override
  String get g63TapNeighbour => 'Now tap a neighbouring cell.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dominoes still to find.',
      one: '$count domino still to find.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'Clear my pairings';

  @override
  String g63Set(Object range) {
    return 'The $range set';
  }

  @override
  String get g63RevealDomino => 'Reveal a domino';

  @override
  String g63Domino(Object low, Object high) {
    return 'Domino $low $high';
  }

  @override
  String get g63ToFind => 'still to find';

  @override
  String get g63Found => 'found';

  @override
  String get g63Paired => 'paired';

  @override
  String get g63Unpaired => 'unpaired';

  @override
  String get g63Duplicate => 'duplicate domino';

  @override
  String get g64Objective =>
      'Draw one closed loop through the circles. The loop runs between neighbouring cells, never crosses itself, and need not visit every cell.';

  @override
  String get g64Rule1 =>
      'A white circle: the loop passes straight through, and must turn in at least one of the cells on either side.';

  @override
  String get g64Rule2 =>
      'A black circle: the loop turns at the circle, and must run straight through both cells on either side.';

  @override
  String get g64Rule3 =>
      'Tap between two neighbouring cells to draw or erase that segment.';

  @override
  String get g64Rule4 => 'Every circle must lie on the loop.';

  @override
  String get g64Tip1 =>
      'A black circle on an edge of the grid has only one way to turn, so start there.';

  @override
  String get g64Tip2 =>
      'Two white circles side by side must both run straight, so the loop goes straight along both and has to turn just beyond them.';

  @override
  String get g64Tip3 =>
      'A black circle needs two cells of clear run on each side, so it can never sit next to the border in the direction it runs.';

  @override
  String get g64AllDone => 'One loop, and every circle obeyed.';

  @override
  String get g64TapBetween => 'Tap between two cells to draw a segment.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cells have more than two segments.',
      one: '$count cell has more than two segments.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count loose ends — the loop must close.',
      one: '$count loose end — the loop must close.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count circles are not satisfied.',
      one: '$count circle is not satisfied.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segments drawn.',
      one: '$count segment drawn.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'Erase my loop';

  @override
  String get g64Circles => 'Circles';

  @override
  String get g64RevealSegment => 'Reveal a segment';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'Segment between row $row1 column $col1 and row $row2 column $col2';
  }

  @override
  String get g64Drawn => 'drawn';

  @override
  String get g65Objective =>
      'Shade some cells so every numbered corner has exactly that many shaded cells touching it, and all the unshaded cells stay joined up.';

  @override
  String get g65Rule1 =>
      'A number sits on a corner, not in a cell, and counts the cells around that corner — four inside the grid, two along an edge, one in a grid corner.';

  @override
  String get g65Rule2 =>
      'The unshaded cells form the creek, and it must be one piece: cells joined edge to edge, never only at a corner.';

  @override
  String get g65Rule3 => 'Tap a cell to cycle it: blank, shaded, clear, blank.';

  @override
  String get g65Rule4 =>
      'Marking a cell clear is a note to yourself, and the creek is judged on them.';

  @override
  String get g65Tip1 =>
      'A 0 settles every cell around it at once, and a 4 does the same.';

  @override
  String get g65Tip2 =>
      'A corner of the grid touches one cell, so its number is the answer for that cell outright.';

  @override
  String get g65Tip3 =>
      'Watch for a shaded diagonal: two cells meeting only at a corner do not join the creek, so a diagonal cuts it in two.';

  @override
  String get g65AllDone => 'Every corner matches and the creek is whole.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count corners cannot be satisfied now.',
      one: '$count corner cannot be satisfied now.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'The creek is in more than one piece.';

  @override
  String get g65AllDecided => 'Every cell is decided — check the corners.';

  @override
  String get g65ClearShading => 'Clear my shading';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'Corner $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => 'cannot be satisfied';

  @override
  String get g65Clear => 'clear';

  @override
  String get g65BesideBroken => 'beside a corner that cannot be satisfied';

  @override
  String get commonTurn => 'Turn';

  @override
  String get commonFlip => 'Flip';

  @override
  String get commonPickPieceFirst => 'Pick a piece first.';

  @override
  String get commonPieceNoFit => 'That piece does not fit there.';

  @override
  String commonPiece(Object name) {
    return 'Piece $name';
  }

  @override
  String get commonInTray => 'in the tray';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'on the board at row $row column $col';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'turn $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return '$placed of $total pieces placed.';
  }

  @override
  String get g66Objective =>
      'Shade a rectangle around each number, as large as the number says, leaving the unshaded water in one piece.';

  @override
  String get g66Rule1 =>
      'Every shaded block is a rectangle holding exactly one number, and its area equals that number.';

  @override
  String get g66Rule2 =>
      'Two shaded rectangles never touch, not even at a corner.';

  @override
  String get g66Rule3 => 'The unshaded cells must all join up, edge to edge.';

  @override
  String get g66Rule4 => 'No 2×2 block may be entirely unshaded.';

  @override
  String get g66Rule5 => 'Tap a cell to cycle it: blank, water, shaded, blank.';

  @override
  String get g66Tip1 =>
      'A 1 is its own rectangle, so every cell around it is water.';

  @override
  String get g66Tip2 =>
      'The no-2×2 rule is the one that does the work: any 2×2 of water means a rectangle has to reach into it.';

  @override
  String get g66Tip3 =>
      'A number near an edge has fewer shapes available — a 6 one cell from the side can only be 2×3.';

  @override
  String get g66AllDone => 'Every rectangle fits and the water is whole.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 2×2 blocks are all water.',
      one: '$count 2×2 block is all water.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'A shaded block is not a rectangle.';

  @override
  String get g66WrongNumber => 'A shaded block does not match its number.';

  @override
  String get g66CornerTouch => 'Two shaded blocks meet at a corner.';

  @override
  String get g66WaterSplit => 'The water is in more than one piece.';

  @override
  String get g66AllDecided => 'Every cell is decided — check the rectangles.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cells left to decide.',
      one: '$count cell left to decide.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'water';

  @override
  String get g67Objective =>
      'Place black triangles in the white cells so that every white area left over is a rectangle — upright, or tilted 45°.';

  @override
  String get g67Rule1 =>
      'A triangle fills half a cell, cut corner to corner. At most one per cell.';

  @override
  String get g67Rule2 =>
      'A number on a black wall counts the triangles in the cells directly beside it.';

  @override
  String get g67Rule3 =>
      'Tap near a corner of a cell to put a triangle in that corner; tap the same corner again to remove it.';

  @override
  String get g67Rule4 =>
      'Tap the middle of a cell to dot it, a note to yourself that no triangle goes there.';

  @override
  String get g67Tip1 => 'A 0 means every cell beside it stays fully white.';

  @override
  String get g67Tip2 =>
      'Tilted rectangles are built from triangles all the way round their rim — four make the smallest diamond.';

  @override
  String get g67Tip3 =>
      'A white corner can never be pointed: if an area would end in a 45° wedge, something is wrong nearby.';

  @override
  String get g67AllDone => 'Every white area is a rectangle.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count numbers cannot be met now.',
      one: '$count number cannot be met now.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle => 'A white area can no longer be a rectangle.';

  @override
  String get g67TapCorner => 'Tap a corner of a cell to place a triangle.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count triangles placed.',
      one: '$count triangle placed.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'Clear my triangles';

  @override
  String get g67Triangles => 'Triangles';

  @override
  String g67WallNumbered(Object number) {
    return 'wall numbered $number';
  }

  @override
  String get g67CannotMeet => 'cannot be met';

  @override
  String get commonSatisfied => 'satisfied';

  @override
  String get g67TriNE => 'triangle in the north-east corner';

  @override
  String get g67TriSE => 'triangle in the south-east corner';

  @override
  String get g67TriSW => 'triangle in the south-west corner';

  @override
  String get g67TriNW => 'triangle in the north-west corner';

  @override
  String get g67Dotted => 'dotted';

  @override
  String get g67BreaksRectangle => 'breaks a rectangle';

  @override
  String get g68Objective =>
      'Fit pieces onto the board and clear lines for as long as you can.';

  @override
  String get g68Rule1 =>
      'Drag a piece from the tray onto the board. Or tap a piece, then tap where its middle should go.';

  @override
  String get g68Rule2 =>
      'A row or column with every square filled clears at once.';

  @override
  String get g68Rule3 =>
      'Pieces cannot be turned. A new set of three arrives when all three are placed.';

  @override
  String get g68Rule4 => 'The game ends when none of the pieces left will fit.';

  @override
  String get g68Rule5 =>
      'Each square placed scores 1. Lines score 10, and clearing several at once scores more: 30 for two, 60 for three.';

  @override
  String get g68Tip1 =>
      'Keep room for the big 3×3 square and the straight five — they need the most space.';

  @override
  String get g68Tip2 =>
      'Clearing a row and a column together counts as two lines.';

  @override
  String get g68NoRoom => 'No room left for any piece.';

  @override
  String get g68TapMiddle => 'Tap where the middle of the piece goes.';

  @override
  String get g68DragHint =>
      'Drag a piece onto the board, or tap it and then a square.';

  @override
  String get g68Lines => 'Lines';

  @override
  String get g68NoRoomBanner => 'No room left';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Final score: $score · $count lines',
      one: 'Final score: $score · $count line',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'filled';

  @override
  String g68PieceOf(Object number) {
    return 'Piece $number of 3';
  }

  @override
  String get g68Placed => 'placed';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count squares',
      one: '$count square',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return '$width wide by $height tall';
  }

  @override
  String get g68FitsNowhere => 'does not fit anywhere';

  @override
  String get g69Objective =>
      'Fill the dark silhouette exactly with all seven pieces: two large triangles, a medium triangle, two small triangles, a square and a parallelogram.';

  @override
  String get g69Rule1 =>
      'Drag a piece from the tray onto the board, or tap it and then tap the board.';

  @override
  String get g69Rule2 =>
      'Drag a piece on the board to move it. Tap it to select it.';

  @override
  String get g69Rule3 =>
      'Turn the selected piece a quarter turn, flip it over, or send it back to the tray with the buttons below the board.';

  @override
  String get g69Rule4 =>
      'Pieces may not overlap or stick out. Any arrangement that fills the shape counts.';

  @override
  String get g69Tip1 =>
      'Place the two large triangles first — they settle most of the shape.';

  @override
  String get g69Tip2 => 'Only the parallelogram changes when flipped.';

  @override
  String get g69Tip3 =>
      'The figure is drawn turned 45° from the usual picture, so the classic square stands on its corner.';

  @override
  String get g69Filled => 'The silhouette is filled.';

  @override
  String get g69Overlap => 'Two pieces overlap.';

  @override
  String get g69Spill => 'A piece sticks out of the shape.';

  @override
  String get g69DragHint => 'Drag a piece onto the silhouette.';

  @override
  String get g69BackToTray => 'Back to tray';

  @override
  String g69Board(Object name, Object covered) {
    return 'Board, $name silhouette, $covered of 32 parts covered';
  }

  @override
  String get g69PieceLarge => 'large triangle';

  @override
  String get g69PieceMedium => 'medium triangle';

  @override
  String get g69PieceSmall => 'small triangle';

  @override
  String get g69PieceSquare => 'square';

  @override
  String get g69PieceParallelogram => 'parallelogram';

  @override
  String get g69Square => 'Square';

  @override
  String get g69Rectangle => 'Rectangle';

  @override
  String get g69Triangle => 'Triangle';

  @override
  String get g69Parallelogram => 'Parallelogram';

  @override
  String get g69Trapezoid => 'Trapezoid';

  @override
  String get g69House => 'House';

  @override
  String get g69Arrow => 'Arrow';

  @override
  String get g69Hexagon => 'Hexagon';

  @override
  String get g69Sailboat => 'Sailboat';

  @override
  String get g69Tent => 'Tent';

  @override
  String get g69Steps => 'Steps';

  @override
  String get g69Bridge => 'Bridge';

  @override
  String get g69LetterT => 'Letter T';

  @override
  String get g69Boot => 'Boot';

  @override
  String get g69Rocket => 'Rocket';

  @override
  String get g69Hourglass => 'Hourglass';

  @override
  String get g69Lamp => 'Lamp';

  @override
  String get g69Chevron => 'Chevron';

  @override
  String get g69Signpost => 'Signpost';

  @override
  String get g69Turtle => 'Turtle';

  @override
  String get g70Objective =>
      'Fit all twelve pentominoes into the rectangle, with no gaps and no overlaps.';

  @override
  String get g70Rule1 =>
      'Pick a piece from the tray. Turn or flip it with the buttons, then drag it onto the board or tap where its middle should go.';

  @override
  String get g70Rule2 => 'Tap a piece on the board to pick it back up.';

  @override
  String get g70Rule3 =>
      'Every board holds exactly 60 squares — twelve pieces of five.';

  @override
  String get g70Rule4 =>
      'The clock starts with your first piece. Your best time is kept for each board.';

  @override
  String get g70Tip1 =>
      'Fill the corners and edges first; the X and the U are awkward there.';

  @override
  String get g70Tip2 =>
      'An enclosed gap that is not a multiple of five squares can never be filled — the hint will tell you when your pieces cannot be completed.';

  @override
  String get g70Tip3 => '3×20 has just two answers. 6×10 has 2,339.';

  @override
  String get g70NoAnswer =>
      'These pieces cannot all stay — no answer keeps them.';

  @override
  String get commonHintTimeout => 'No hint found in time. Try again.';

  @override
  String get g70AllFit => 'All twelve pieces fit.';

  @override
  String get g70TurnHint =>
      'Turn or flip it, then drag it on or tap where it goes.';

  @override
  String commonLevelNumber(Object number) {
    return 'Level $number';
  }

  @override
  String get commonLevelPrevious => 'Previous level';

  @override
  String get commonLevelNext => 'Next level';

  @override
  String get commonRestartDeal => 'Start this deal again';

  @override
  String get commonPar => 'Par';

  @override
  String commonParIs(Object par) {
    return 'Par is $par.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'A perfect solve — par is $par.';
  }

  @override
  String get commonColorTeal => 'Teal';

  @override
  String get commonColorIndigo => 'Indigo';

  @override
  String get commonColorBrown => 'Brown';

  @override
  String get commonColorSilver => 'Silver';

  @override
  String get g71Objective => 'Pour until every tube holds a single colour.';

  @override
  String get g71Rule1 =>
      'Tap a tube, then tap where to pour. The top colour pours, as much of it as fits.';

  @override
  String get g71Rule2 =>
      'You can pour onto the same colour or into an empty tube.';

  @override
  String get g71Rule3 => 'Undo takes back a move. Every deal can be solved.';

  @override
  String get g71Tip1 => 'Keep a spare tube empty for as long as you can.';

  @override
  String get g71Tip2 =>
      'If you get stuck, the hint says whether the position can still be solved.';

  @override
  String get g71BallNoFit => 'That ball cannot go there.';

  @override
  String get g71PourNoFit => 'That cannot be poured there.';

  @override
  String get g71DeadEnd => 'This position cannot be solved — undo some moves.';

  @override
  String get g71AllSorted => 'Every tube is sorted.';

  @override
  String get g71NoMoves => 'No moves left — undo or restart.';

  @override
  String get g71TapBallTarget => 'Now tap where the top ball goes.';

  @override
  String get g71TapPourTarget => 'Now tap where to pour.';

  @override
  String get g71TapTube =>
      'Tap a tube, then the tube to move its top colour to.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sorted in $count moves',
      one: 'Sorted in $count move',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return 'Tube $number of $count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'bottom to top: $colours';
  }

  @override
  String get g71Complete => 'complete';

  @override
  String get g72Objective =>
      'Pour until every tube holds a single colour, level by level.';

  @override
  String get g72Rule3 =>
      'Each level is a fixed puzzle — six colours at first, twelve by the end. Every one can be solved.';

  @override
  String get g72Tip1 =>
      'Fill a tube with one colour early: it frees space for the rest.';

  @override
  String get g72Tip2 =>
      'Use the hint to check whether a position can still be solved.';

  @override
  String get g73Objective =>
      'Move the balls until every tube holds a single colour.';

  @override
  String get g73Rule1 =>
      'Tap a tube, then tap where its top ball goes. One ball moves at a time.';

  @override
  String get g73Rule2 =>
      'A ball can go onto a ball of the same colour or into an empty tube.';

  @override
  String get g73Tip1 =>
      'Moving one ball at a time takes more moves than pouring — plan the order before you fill a spare tube.';

  @override
  String get g74Objective =>
      'Jump pegs until one is left — in the centre hole.';

  @override
  String get g74Rule1 =>
      'Tap a peg, then an empty hole two steps away, up, down, left or right. The peg it jumps over is removed.';

  @override
  String get g74Rule2 =>
      'The game ends when no jump is left. One peg in the centre is a perfect finish; fewer pegs left is better.';

  @override
  String get g74Rule3 => 'Undo takes back a jump.';

  @override
  String get g74Tip1 => 'Clear the arms of the cross before the middle.';

  @override
  String get g74Tip2 =>
      'Pegs left stranded in a corner of an arm can never be reached again.';

  @override
  String get g74NoJump => 'That peg has no jump.';

  @override
  String get g74BadJump => 'A peg jumps over one neighbour into an empty hole.';

  @override
  String get g74DeadEnd =>
      'This position cannot be finished — undo some jumps.';

  @override
  String get g74HintTimeout =>
      'No hint found in time from here. Undo and try again.';

  @override
  String get g74Solved => 'One peg left, on the finish hole.';

  @override
  String get g74NotOnFinish => 'One peg left — but not on the finish hole.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No jumps left. $count pegs remain.',
      one: 'No jumps left. $count peg remains.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'Tap a highlighted hole to jump there.';

  @override
  String get g74TapPeg => 'Tap a peg, then the hole it jumps to.';

  @override
  String get g74Pegs => 'Pegs';

  @override
  String get g74Jumps => 'Jumps';

  @override
  String g74LeftCount(Object count) {
    return '$count left';
  }

  @override
  String get g74SolvedBang => 'Solved!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pegs left',
      one: '$count peg left',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'The last peg stands on the finish hole.';

  @override
  String get g74UndoTryAnother => 'Undo to try another way.';

  @override
  String get g74NextPattern => 'Next Pattern';

  @override
  String get g74PatternPrevious => 'Previous pattern';

  @override
  String get g74PatternNext => 'Next pattern';

  @override
  String get g74Peg => 'peg';

  @override
  String get g74FinishHole => 'finish hole';

  @override
  String get g74CanLand => 'can land here';

  @override
  String get g75Objective =>
      'Clear each pattern down to one peg, in the centre of the diamond.';

  @override
  String get g75Rule2 =>
      'Each level starts from a different pattern. The ringed hole in the middle is where the last peg must stand.';

  @override
  String get g75Rule3 => 'Undo takes back a jump. Every pattern can be solved.';

  @override
  String get g75Tip1 =>
      'Work from the outside in: pegs far from the centre need the most help to get back.';

  @override
  String get g75Tip2 =>
      'The hint also tells you when a position can no longer be finished.';

  @override
  String get g75Cross => 'Cross';

  @override
  String get g75LowCross => 'Low Cross';

  @override
  String get g75LongCross => 'Long Cross';

  @override
  String get g75Plus => 'Plus';

  @override
  String get g75Tee => 'Tee';

  @override
  String get g75Arrow => 'Arrow';

  @override
  String get g75Fountain => 'Fountain';

  @override
  String get g75Ring => 'Ring';

  @override
  String get g75Pyramid => 'Pyramid';

  @override
  String get g75Hourglass => 'Hourglass';

  @override
  String get g75Window => 'Window';

  @override
  String get g75Diamond => 'Diamond';

  @override
  String get g75Square => 'Square';

  @override
  String get g76Objective =>
      'Slide the other cars out of the way so the red car can drive out through the exit on the right.';

  @override
  String get g76Rule1 =>
      'Cars slide only forwards and backwards, along their own lane.';

  @override
  String get g76Rule2 =>
      'Drag a car to slide it, or tap it and then a square in its lane.';

  @override
  String get g76Rule3 =>
      'A move is one slide, however far. Par is the fewest moves the level needs.';

  @override
  String get g76Tip1 =>
      'Work backwards: what must move before the car that blocks the red one can?';

  @override
  String get g76Tip2 =>
      'The hint always gives the first move of a shortest solution.';

  @override
  String get g76CarBlocked =>
      'That car is blocked ahead. Back it up, or clear the way.';

  @override
  String get g76BlockNoSlide => 'That block cannot slide there.';

  @override
  String get g76WayOut => 'The way out is clear!';

  @override
  String get g76LotEmpty => 'The lot is empty!';

  @override
  String get g76DragCar =>
      'Drag a car along its lane, or tap it and then a square.';

  @override
  String get g76DragBlock =>
      'Drag a block along its lane, or tap it and then a square.';

  @override
  String get g76TapLane => 'Tap a square in its lane to slide it there.';

  @override
  String g76TapCar(Object count) {
    return 'Tap a car to drive it forward, or drag it. $count left.';
  }

  @override
  String get g76FacingRight => 'facing right';

  @override
  String get g76FacingLeft => 'facing left';

  @override
  String get g76FacingDown => 'facing down';

  @override
  String get g76FacingUp => 'facing up';

  @override
  String get g76LyingAcross => 'lying across';

  @override
  String get g76StandingUp => 'standing up';

  @override
  String g76Target(Object letter) {
    return 'Target $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'Vehicle $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'from row $row1 column $col1 to row $row2 column $col2';
  }

  @override
  String get g77Objective =>
      'Slide the wooden blocks until the red block can slide out through the gap on the right.';

  @override
  String get g77Rule1 =>
      'Long blocks slide left and right; tall blocks slide up and down.';

  @override
  String get g77Rule2 =>
      'Drag a block to slide it, or tap it and then a square in its lane.';

  @override
  String get g77Rule3 =>
      'A move is one slide, however far. Par is the fewest moves a level needs.';

  @override
  String get g77Tip1 =>
      'Find the block in the red block\'s way, then ask what blocks that.';

  @override
  String get g77Tip2 => 'Thirty levels, from two moves up to twenty-five.';

  @override
  String get g78Objective => 'Get every car out of the lot.';

  @override
  String get g78Rule1 =>
      'A car drives out forwards — the way its headlights face — once nothing is in its way to the edge.';

  @override
  String get g78Rule2 =>
      'Tap a car to drive it forwards as far as it can go, out if the way is clear. Drag a car to back it up or move it along its lane.';

  @override
  String get g78Rule3 =>
      'A move is one drive or one slide. Par is the fewest moves a level needs.';

  @override
  String get g78Tip1 =>
      'A car blocked ahead may need to back up to let a crossing car through.';

  @override
  String get g78Tip2 => 'Cars facing an empty lane can always go first.';

  @override
  String get g79Objective =>
      'Place and turn the pieces so that every pair of touching edges matches, with the flat edges all round the outside.';

  @override
  String get g79Rule1 => 'Tap a piece to turn it a quarter clockwise.';

  @override
  String get g79Rule2 =>
      'Drag a piece onto another to swap them — or long-press one, then tap where it should go.';

  @override
  String get g79Rule3 =>
      'Edges match when they have the same colour and symbol.';

  @override
  String get g79Tip1 =>
      'Pieces with two flat edges are corners; one flat edge, a side.';

  @override
  String get g79Tip2 => 'Build the border first, then work inwards.';

  @override
  String get g79RedCircle => 'red circle';

  @override
  String get g79BlueTriangle => 'blue triangle';

  @override
  String get g79YellowSquare => 'yellow square';

  @override
  String get g79GreenDiamond => 'green diamond';

  @override
  String get g79Flat => 'flat';

  @override
  String get g79AllMatch => 'Every edge matches.';

  @override
  String get g79TapWhere => 'Tap where this piece should go.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count edges do not match.',
      one: '$count edge does not match.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shaped edges are on the border.',
      one: '$count shaped edge is on the border.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'Tap to turn, drag to swap.';

  @override
  String get g79HideMismatches => 'Hide mismatches';

  @override
  String get g79ShowMismatches => 'Show mismatches';

  @override
  String get g79PlacePiece => 'Place a piece';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'piece with north $north, east $east, south $south, west $west';
  }

  @override
  String get g79PickedUp => 'picked up';

  @override
  String get g80Objective =>
      'Place mirrors so the laser passes through every target.';

  @override
  String get g80Rule1 =>
      'Tap an empty square to place a mirror; tap again to turn it, and a third time to take it away.';

  @override
  String get g80Rule2 =>
      'Each level gives exactly as many mirrors as it needs — no more.';

  @override
  String get g80Rule3 =>
      'Walls stop the beam. Grey mirrors are fixed. Targets let it through.';

  @override
  String get g80Tip1 => 'Trace the beam backwards from the last target.';

  @override
  String get g80Tip2 => 'A fixed mirror can save you one of your own.';

  @override
  String get g80NoMirrors => 'No mirrors left — move one you have placed.';

  @override
  String get g80AllLit => 'Every target is lit.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: '$lit of $all targets lit.',
      one: '$lit of $all target lit.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'Mirrors';

  @override
  String get g80Lit => 'Lit';

  @override
  String get g80Target => 'target';

  @override
  String get g80TargetLit => 'lit';

  @override
  String get g80YourMirror => 'your mirror';

  @override
  String get g80FixedMirror => 'fixed mirror';

  @override
  String get commonRestartPuzzle => 'Start this puzzle again';

  @override
  String commonRowNumber(Object number) {
    return 'Row $number';
  }

  @override
  String get commonColorAmber => 'Amber';

  @override
  String get g81Objective =>
      'Find the mirrors hidden in the box, using as few lasers as you can.';

  @override
  String get g81Rule1 =>
      'Tap a port on the edge to fire a laser in. Where it went in and where it came out are marked with the same number.';

  @override
  String get g81Rule2 =>
      'Tap a square to mark a mirror there: / then \\ then nothing.';

  @override
  String get g81Rule3 =>
      'Press Check when you think you have them. You are right when every laser would come out of your box just as it does from the real one. A wrong check costs 5.';

  @override
  String get g81Tip1 =>
      'A laser that comes out opposite where it went in crossed no mirror.';

  @override
  String get g81Tip2 =>
      'Score is lasers fired plus wrong checks — lower is better.';

  @override
  String get g81Top => 'top';

  @override
  String get g81Right => 'right';

  @override
  String get g81Bottom => 'bottom';

  @override
  String get g81Left => 'left';

  @override
  String get g81AlreadyFired =>
      'Already fired — that laser told you all it can.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Not yet: $count lasers would come out differently. That cost $cost.',
      one: 'Not yet: $count laser would come out differently. That cost $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'You found them.';

  @override
  String get g81TapPort => 'Tap a port on the edge to fire a laser.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return '$marked of $total mirrors marked.';
  }

  @override
  String get g81RestartBox => 'Start this box again';

  @override
  String get g81Lasers => 'Lasers';

  @override
  String g81FoundScore(Object score) {
    return 'Found with a score of $score';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lasers',
      one: '$count laser',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wrong checks',
      one: '$count wrong check',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'New Box';

  @override
  String get commonCheck => 'Check';

  @override
  String get g81ShowMirror => 'Show a mirror';

  @override
  String g81Port(Object side, Object number) {
    return 'Port $side $number';
  }

  @override
  String get g81Fire => 'fire';

  @override
  String g81Shot(Object label) {
    return 'shot $label';
  }

  @override
  String get g81Mirror => 'mirror';

  @override
  String get g81Marked => 'marked';

  @override
  String get g82Objective =>
      'Cross out numbers so the ones left in each row and column add up to the clue beside it — with no digit twice in a row or column.';

  @override
  String get g82Rule1 =>
      'Tap a number to cross it out; tap again to bring it back.';

  @override
  String get g82Rule2 =>
      'Long-press a number to circle it as one you are sure to keep.';

  @override
  String get g82Rule3 =>
      'The clue on the right is the row\'s target; the one below, the column\'s. Each puzzle has exactly one answer.';

  @override
  String get g82Tip1 => 'Two equal digits in a row: at least one must go.';

  @override
  String get g82Tip2 =>
      'A row whose numbers add up to its clue already keeps them all.';

  @override
  String get g82AllMet => 'Every sum is met, with no repeats.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count numbers repeat in a finished row or column.',
      one: '$count number repeats in a finished row or column.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return '$met of $total sums met.';
  }

  @override
  String get g82HideRepeats => 'Hide repeats';

  @override
  String get g82ShowRepeats => 'Show repeats';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, target $target, now $sum';
  }

  @override
  String get g82CrossedOut => 'crossed out';

  @override
  String get g82Circled => 'circled';

  @override
  String get g82RepeatsLine => 'repeats in a finished line';

  @override
  String get g83Objective =>
      'Fill the grid so every row, every column and every outlined region holds each digit once.';

  @override
  String get g83Rule1 =>
      'The regions are irregular: each is outlined in bold, and holds as many squares as the grid is wide.';

  @override
  String get g83Rule2 =>
      'Tap a square, then a digit. Digits that break a rule turn red.';

  @override
  String get g83Rule3 => 'Every puzzle has exactly one answer.';

  @override
  String get g83Tip1 =>
      'Regions that bulge into a row or column can pin a digit to the part of the row outside them.';

  @override
  String get g83ClearDigits => 'Clear my digits';

  @override
  String get g83Empty => 'Empty';

  @override
  String get g83Dealing => 'Dealing a puzzle…';

  @override
  String g83InCage(Object count, Object sum) {
    return 'in a cage of $count adding to $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return 'circle of an arrow of $count';
  }

  @override
  String get g83OnArrow => 'on an arrow';

  @override
  String get g84Objective =>
      'Fill the grid so every row, column and box holds each digit once — and the digits along each arrow add up to the digit in its circle.';

  @override
  String get g84Rule1 =>
      'An arrow starts at a circle. The squares along its shaft add up to the circle\'s digit; they may repeat if they are not in the same row, column or box.';

  @override
  String get g84Tip1 =>
      'A circle is always bigger than any one digit on its arrow.';

  @override
  String get g84Tip2 =>
      'A two-square arrow on a 1–9 grid can never have a circle of 1 or 2.';

  @override
  String get g85Objective =>
      'Fill the grid so every row, column and box holds each digit once — and the digits in each dashed cage add up to the small number in its corner.';

  @override
  String get g85Rule1 => 'No digit repeats within a cage.';

  @override
  String get g85Rule3 =>
      'Every puzzle has exactly one answer, often with no digits given.';

  @override
  String get g85Tip1 =>
      'Every row, column and box adds up to the same total: 21 on a 6×6, 45 on a 9×9.';

  @override
  String get g85Tip2 => 'A two-square cage of 3 can only hold 1 and 2.';

  @override
  String get g86Objective =>
      'Place N queens on an N×N board so that no two share a row, a column or a diagonal — then find all the other ways.';

  @override
  String get g86Rule1 =>
      'Tap a square to place a queen; tap it again to take it away.';

  @override
  String get g86Rule2 =>
      'Queens that attack each other turn red. Shaded squares are under attack.';

  @override
  String get g86Rule3 =>
      'Each size has a fixed number of answers: 2 on a 4×4, 92 on an 8×8. Every answer you find is kept.';

  @override
  String get g86Tip1 =>
      'One queen per row and per column — start from the top row and work down.';

  @override
  String get g86Tip2 => 'A queen in a corner blocks a whole diagonal.';

  @override
  String get g86HintSolved =>
      'Solved with a hint — not added to your collection.';

  @override
  String get g86FoundBefore =>
      'You have found this one before. Clear the board and try another.';

  @override
  String get g86NoAnswer => 'No answer keeps these queens — take one away.';

  @override
  String get g86NoAttack => 'No queen attacks another.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count queens are under attack.',
      one: '$count queen is under attack.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count queens left to place.',
      one: '$count queen left to place.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'Hide attacked squares';

  @override
  String get g86ShowAttacked => 'Show attacked squares';

  @override
  String get g86Queens => 'Queens';

  @override
  String get g86NewAnswer => 'A new answer!';

  @override
  String g86AllFound(Object total, Object size) {
    return 'You have found all $total for $size×$size.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return '$found of $total found for $size×$size.';
  }

  @override
  String get g86FindAnother => 'Find Another';

  @override
  String get g86Clear => 'Clear';

  @override
  String get g86Queen => 'queen';

  @override
  String get g86UnderAttackState => 'under attack';

  @override
  String get g86Attacked => 'attacked';

  @override
  String get g87Objective =>
      'Move the knight so it lands on every square of the board exactly once.';

  @override
  String get g87Rule1 =>
      'Tap a square to put the knight there to start. On a 5×5 only the marked squares can begin a tour.';

  @override
  String get g87Rule2 =>
      'Then tap a highlighted square: a knight moves two squares one way and one square the other.';

  @override
  String get g87Rule3 =>
      'Undo takes back a move. A number shows when each square was visited.';

  @override
  String get g87Tip1 =>
      'Visit squares with few ways out first — corners and edges.';

  @override
  String get g87Tip2 =>
      'Always moving to the square with the fewest onward moves almost always finds a tour.';

  @override
  String get g87NoStart => 'No tour can start there — pick a marked square.';

  @override
  String get g87BadMove =>
      'A knight moves two squares one way and one the other, to a square not yet visited.';

  @override
  String get g87TapMarked => 'Tap a marked square to start.';

  @override
  String get g87NoTourQuick => 'No tour found quickly from here — try undoing.';

  @override
  String get g87NoTourFinish =>
      'No tour can be finished from here — undo some moves.';

  @override
  String get g87AllVisited => 'Every square visited!';

  @override
  String get g87TapPlace => 'Tap a square to place the knight.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No moves left after $count squares — undo to try another way.',
      one: 'No moves left after $count square — undo to try another way.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count squares left.',
      one: '$count square left.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'Visited';

  @override
  String get g87FullTour => 'A full tour!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Stuck after $count squares',
      one: 'Stuck after $count square',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'All $count squares, each once.';
  }

  @override
  String get g87UndoAnother => 'Undo to find another way.';

  @override
  String g87Knight(Object move) {
    return 'knight, move $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'visited on move $move';
  }

  @override
  String get g87NotVisited => 'not visited';

  @override
  String get g87CanJump => 'knight can jump here';

  @override
  String get g87CanStart => 'a tour can start here';

  @override
  String get g88Objective =>
      'Colour every country so that no two countries sharing a border have the same colour.';

  @override
  String get g88Rule1 =>
      'Pick a colour below, then tap a country to fill it. Tap it again with the same colour, or use the eraser, to clear it.';

  @override
  String get g88Rule2 =>
      'Countries that meet only at a corner do not share a border.';

  @override
  String get g88Rule3 =>
      'Countries with a dot came coloured in and cannot change. They allow exactly one answer.';

  @override
  String get g88Rule4 =>
      'A border between two countries of the same colour turns red.';

  @override
  String get g88Tip1 =>
      'Look for a country whose neighbours already show three colours: it must take the fourth.';

  @override
  String get g88Tip2 =>
      'Each colour has its own mark, so colours can be told apart without seeing them.';

  @override
  String g88ColouredIn(Object time) {
    return 'Coloured in $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count countries',
      one: '$count country',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'New Map';

  @override
  String get g88AllColoured => 'Every country coloured!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count countries clash with a neighbour.',
      one: '$count country clashes with a neighbour.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'Pick a colour, then tap a country.';

  @override
  String g88Paint(Object colour) {
    return 'Paint $colour';
  }

  @override
  String get g88Eraser => 'Eraser';

  @override
  String g88Country(Object number) {
    return 'Country $number';
  }

  @override
  String get g88Uncoloured => 'uncoloured';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'borders $count countries',
      one: 'borders $count country',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'same colour as a neighbour';

  @override
  String get g89Objective =>
      'Draw over every line exactly once without lifting the pen.';

  @override
  String get g89Rule1 =>
      'Touch a dot to put the pen down, then drag along the lines — or tap one ringed dot after another.';

  @override
  String get g89Rule2 =>
      'A line can be drawn only once. Undo takes back the last line.';

  @override
  String get g89Rule3 =>
      'If the lines left can no longer all be drawn, you are told at once.';

  @override
  String get g89Tip1 =>
      'Count the lines at each dot. If two dots have an odd number, start at one of them — the drawing ends at the other.';

  @override
  String get g89Tip2 =>
      'Avoid crossing a line that is the only way back to lines you have not drawn yet.';

  @override
  String get g89AllDrawn => 'Every line drawn!';

  @override
  String get g89TouchDot => 'Touch a dot to put the pen down.';

  @override
  String get g89Stuck => 'No line left from this dot — undo.';

  @override
  String get g89CannotFinish =>
      'The lines left can no longer all be drawn — undo.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lines left.',
      one: '$count line left.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'Start this drawing again';

  @override
  String get g89Lines => 'Lines';

  @override
  String g89DrawnIn(Object time) {
    return 'Drawn in $time';
  }

  @override
  String get g89NewDrawing => 'New Drawing';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lines',
      one: '$count line',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return 'Dot $number';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$left of $total lines left',
      one: '$left of $total line left',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'pen here';

  @override
  String get g89CanDraw => 'can draw to';

  @override
  String get g90Objective =>
      'Find triples until the deck runs out, as fast as you can.';

  @override
  String get g90Rule1 =>
      'Every card has four features: how many marks, their colour, their shape and their fill.';

  @override
  String get g90Rule2 =>
      'Three cards are a triple when each feature is the same on all three, or different on all three.';

  @override
  String get g90Rule3 =>
      'Tap three cards. A triple is taken away and replaced; if not, you are told which feature breaks it.';

  @override
  String get g90Rule4 =>
      'When no triple is on the table, three more cards are dealt.';

  @override
  String get g90Tip1 =>
      'Any two cards have exactly one card that completes them. Pick two and work out the third, then look for it.';

  @override
  String get g90Tip2 =>
      'A hint picks two cards of a triple, but the time is then not recorded.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count circles',
      one: '$count circle',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count triangles',
      one: '$count triangle',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count squares',
      one: '$count square',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'blue';

  @override
  String get g90Amber => 'amber';

  @override
  String get g90Pink => 'pink';

  @override
  String get g90Solid => 'solid';

  @override
  String get g90Striped => 'striped';

  @override
  String get g90Outlined => 'outlined';

  @override
  String get g90FeatCount => 'count';

  @override
  String get g90FeatColour => 'colour';

  @override
  String get g90FeatShape => 'shape';

  @override
  String get g90FeatFill => 'fill';

  @override
  String g90NotTriple(Object features) {
    return 'Not a triple — neither all the same nor all different: $features.';
  }

  @override
  String get g90Triple => 'Triple!';

  @override
  String get g90CardsAdded => 'No triple on the table — 3 cards added.';

  @override
  String get g90HintPicked =>
      'Two cards of a triple are picked — find the third.';

  @override
  String g90DeckCleared(Object time) {
    return 'Deck cleared in $time';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count triples',
      one: '$count triple',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count misses',
      one: '$count miss',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'Deck: $deck  ·  Misses: $misses';
  }

  @override
  String get g90TapThree => 'Tap three cards that make a triple.';

  @override
  String g90Card(Object number) {
    return 'Card $number';
  }

  @override
  String get commonPicked => 'picked';

  @override
  String get g93Objective =>
      'Work out the rule behind five numbers and give the sixth.';

  @override
  String get g93Rule1 =>
      'Type your answer on the keypad and press Check. You have two tries.';

  @override
  String get g93Rule2 =>
      'Every question has exactly one answer among the 50 kinds of sequence the game knows; the rule is shown afterwards.';

  @override
  String get g93Rule3 =>
      'Right answers in a row build a streak. A wrong answer, giving up or skipping ends it; a right answer after a hint keeps it but does not add to it.';

  @override
  String get g93Tip1 =>
      'Look at the gaps between numbers. If the gaps change, look at the gaps between the gaps.';

  @override
  String get g93Tip2 =>
      'If the numbers grow very fast, try dividing each by the one before.';

  @override
  String get g93Tip3 => 'Hint shows the gaps for you.';

  @override
  String g93NotValue(Object value) {
    return 'Not $value — one more try.';
  }

  @override
  String get g93Tries => 'Tries';

  @override
  String g93SeqLabel(Object terms) {
    return 'Sequence $terms, then what?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'Your answer $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'Gaps: $gaps';
  }

  @override
  String get g93NextSequence => 'Next Sequence';

  @override
  String get g93GiveUp => 'Give up';

  @override
  String get g93RightHint => 'Right — with a hint.';

  @override
  String g93AnswerIs(Object answer) {
    return 'The answer is $answer.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'Add $a each time.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'Take away $a each time.';
  }

  @override
  String get g93SeqDoubleEach => 'Double each time.';

  @override
  String get g93SeqTriple => 'Multiply by 3 each time.';

  @override
  String get g93SeqTimesTen => 'Multiply by 10 each time.';

  @override
  String get g93SeqHalve => 'Halve each time.';

  @override
  String get g93SeqSquares => 'Square numbers: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'Add $a, then $b, in turn.';
  }

  @override
  String get g93SeqEachTwice => 'Each number twice, counting up.';

  @override
  String get g93SeqTriangles => 'Triangle numbers: add one more each time.';

  @override
  String get g93SeqCubes => 'Cube numbers: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'Add the two numbers before.';

  @override
  String get g93SeqTimesFour => 'Multiply by 4 each time.';

  @override
  String get g93SeqTimesFive => 'Multiply by 5 each time.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return 'Add $a, then $b, then $c: the step grows by 1.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return 'Add $a, then $b, then $c: the step grows by $k.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'Square numbers plus $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'Square numbers minus 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'Double, then add $a.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'Double, then take away $a.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return 'Multiply by 3, then take away $a.';
  }

  @override
  String get g93SeqPrimes => 'Prime numbers.';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2, 2 × 3, 3 × 4, and so on.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return 'Add $a, then $b, then $c: the step doubles.';
  }

  @override
  String get g93SeqOddSquares => 'Squares of odd numbers.';

  @override
  String get g93SeqSquaresDown => 'Square numbers, counting down.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'Add $a, then take away $b, in turn.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'Two sequences take turns: one adds $a, the other adds $b.';
  }

  @override
  String get g93SeqPowersMinusOne => 'One less than 2, 4, 8, 16, and so on.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'Double, then add $a, in turn.';
  }

  @override
  String get g93SeqTimesOneMore => 'Multiply by 2, then 3, then 4, and so on.';

  @override
  String get g93SeqAddThreeBefore => 'Add the three numbers before.';

  @override
  String get g93SeqDoubleAddBefore =>
      'Double the last number and add the one before it.';

  @override
  String get g93SeqStepsSquares =>
      'Add 1, then 4, then 9, then 16: square numbers.';

  @override
  String get g93SeqStepsPrimes =>
      'Add 2, then 3, then 5, then 7: prime numbers.';

  @override
  String get g93SeqTetrahedral =>
      'Add the triangle numbers 1, 3, 6, 10 … in turn.';

  @override
  String get g93SeqCubesPlusOne => 'Cube numbers plus 1.';

  @override
  String get g93SeqCentredSquares =>
      'Add 4, then 8, then 12: the step grows by 4.';

  @override
  String get g93SeqPowersPlusN => '2ⁿ + n: a power of two plus its position.';

  @override
  String get g93SeqCollatz =>
      'Halve an even number; for an odd one, times 3 plus 1.';

  @override
  String get g93SeqAddDigits => 'Add the number\'s own digits to it.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'Write one more $a on the end.';
  }

  @override
  String get g93SeqNextDigit => 'Write the next digit on the end.';

  @override
  String get g93SeqTimesMinusTwo => 'Multiply by −2 each time.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return 'Take away $a, then $b, then $c: one more each time.';
  }

  @override
  String get g93SeqDivideThree => 'Divide by 3 each time.';

  @override
  String get g93SeqTimesTwoThree => 'Multiply by 2, then by 3, in turn.';

  @override
  String get g93SeqPrimeSquares => 'Squares of prime numbers.';

  @override
  String get g93SeqSumBefore =>
      'Each number is the sum of all the numbers before it.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'Add $a, then double, in turn.';
  }

  @override
  String get commonOpAdd => 'Add';

  @override
  String get commonOpSubtract => 'Subtract';

  @override
  String get commonOpMultiply => 'Multiply';

  @override
  String get commonOpDivide => 'Divide';

  @override
  String commonPlace(Object number) {
    return 'Place $number';
  }

  @override
  String get commonUsed => 'used';

  @override
  String commonMadeFrom(Object expression) {
    return 'made from $expression';
  }

  @override
  String get commonRound => 'Round';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points',
      one: '$count point',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'Next Round';

  @override
  String get commonRight => 'Right!';

  @override
  String get commonMinus => 'Minus';

  @override
  String get commonLives => 'Lives';

  @override
  String get commonOutOfLives => 'Out of lives';

  @override
  String commonRightCount(Object count) {
    return '$count right';
  }

  @override
  String get commonNewRun => 'New Run';

  @override
  String get commonYourPick => 'your pick';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seconds',
      one: '$count second',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'Use all four numbers, each once, with + − × ÷ to make 24.';

  @override
  String get g91Rule1 =>
      'Tap a number, an operation, then another number: the two become their result, in the second number\'s place.';

  @override
  String get g91Rule2 =>
      'Keep going until one number is left. If it is 24, you win.';

  @override
  String get g91Rule3 => 'Division is exact — fractions such as 8/3 are kept.';

  @override
  String get g91Rule4 => 'Undo takes back a step. Every deal can be made.';

  @override
  String get g91Rule5 =>
      'Solve deals in a row to build a streak. A hint, the answer or skipping ends the streak.';

  @override
  String get g91Tip1 =>
      'Look for two numbers that make 24 together — 3 and 8, 4 and 6, 2 and 12 — and try to build one from the rest.';

  @override
  String get g91Tip2 =>
      'Hard deals need a fraction on the way, or have very few answers.';

  @override
  String get g91DivZero => 'Cannot divide by zero.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'That makes $value, not 24 — undo and try again.';
  }

  @override
  String get g91NoLonger => '24 can no longer be made from these — undo.';

  @override
  String g91NextStep(Object step) {
    return 'Next step: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression — with help';
  }

  @override
  String get g91NextDeal => 'Next Deal';

  @override
  String get g91OneAnswer => 'One answer';

  @override
  String get g91TapNumber => 'Tap a number.';

  @override
  String get g91NowOperation => 'Now an operation — or another number.';

  @override
  String get g91NowSecond => 'Now the second number.';

  @override
  String get g91Answer => 'Answer';

  @override
  String get g92Objective =>
      'Combine six numbers with + − × ÷ to get as close to the target as you can.';

  @override
  String get g92Rule2 =>
      'Every step must give a whole number above zero. Not every number has to be used.';

  @override
  String get g92Rule3 =>
      'Hit the target and the round ends. Otherwise press Done: your closest number counts.';

  @override
  String get g92Rule4 =>
      'Exact scores 10, within 5 scores 7, within 10 scores 5. A game is five rounds; every target can be made exactly.';

  @override
  String get g92Tip1 =>
      'Get near the target with the large numbers first, then fix the difference with the small ones.';

  @override
  String get g92Tip2 =>
      'Multiplying by a small number and adding or taking away another is the usual way in.';

  @override
  String get g92SubOrder =>
      'Take the smaller from the larger — results stay above zero.';

  @override
  String get g92NotExact => 'That does not divide exactly.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'Exact! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'Closest: $value, $off away. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'One way: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'Rounds: $scores (out of $max)';
  }

  @override
  String get g92Dealing => 'Dealing…';

  @override
  String g92TargetLabel(Object target) {
    return 'Target $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'Closest so far: $value ($off away).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Done — $count points',
      one: 'Done — $count point',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective => 'Find the one item of five that does not belong.';

  @override
  String get g94Rule1 =>
      'Four items share something — a shape, a colour, a kind of number, a group of words. Tap the fifth.';

  @override
  String get g94Rule2 =>
      'Every round has exactly one answer; the reason is shown after you pick.';

  @override
  String get g94Rule3 =>
      'A run is 100 rounds with 3 lives. A wrong pick costs a life.';

  @override
  String get g94Rule4 =>
      'Rounds get harder as you go: shapes vary in more ways, numbers follow subtler rules, and words come from nearer groups.';

  @override
  String get g94Tip1 =>
      'Check each feature in turn: for shapes, the shape, colour, fill and size.';

  @override
  String get g94Tip2 =>
      'For numbers, try even and odd, multiples, squares and primes.';

  @override
  String g94AllRounds(Object count) {
    return 'All $count rounds!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'Out of lives at round $round';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return 'Round $round of $total: which one does not belong?';
  }

  @override
  String get g94TapOdd => 'Tap the odd one out.';

  @override
  String g94RightReason(Object reason) {
    return 'Right! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'Not that one. $reason';
  }

  @override
  String g94Item(Object number) {
    return 'Item $number';
  }

  @override
  String get g94TheOdd => 'the odd one out';

  @override
  String get g95Objective =>
      'Watch a pattern drawn on the dots, then draw it again.';

  @override
  String get g95Rule1 => 'The pattern is drawn line by line, then hidden.';

  @override
  String get g95Rule2 =>
      'Draw it with one swipe — or tap the dots in order. A line that passes over an unused dot joins it in, as on a phone lock.';

  @override
  String get g95Rule3 =>
      'Lift your finger to check. Patterns start at 4 dots and grow by one every two right answers, up to 9.';

  @override
  String get g95Rule4 =>
      'You have 3 lives. A wrong pattern costs one and shows the right one.';

  @override
  String get g95Tip1 =>
      'Say the shape to yourself: \"down, across, up the diagonal\".';

  @override
  String get g95Tip2 => 'Watch where it starts — the first dot is ringed.';

  @override
  String get g95Watch => 'Watch…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Now draw it — $count dots.',
      one: 'Now draw it — $count dot.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return '$drawn of $total dots.';
  }

  @override
  String get g95NotQuite => 'Not quite — the right pattern is in green.';

  @override
  String get g95ClearDrawing => 'Clear my drawing';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count patterns right',
      one: '$count pattern right',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return '$count-dot pattern';
  }

  @override
  String get g95NextPattern => 'Next Pattern';

  @override
  String g95Drawn(Object order) {
    return 'drawn $order';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'pattern $order';
  }

  @override
  String get g96Objective =>
      'Find the option that is the shape turned — not flipped.';

  @override
  String get g96Rule1 =>
      'One option is the shape turned a quarter, half or three quarters. The others are its mirror image, or a shape with one square moved.';

  @override
  String g96Rule2(Object seconds) {
    return 'Each round has $seconds seconds. A right pick scores 10 plus a point for each second left.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'A run is $rounds rounds; the shapes grow as it goes.';
  }

  @override
  String get g96Tip1 => 'Pick one end of the shape and follow it round.';

  @override
  String get g96Tip2 =>
      'A mirror image can never be turned to match — look for the side the bump is on.';

  @override
  String get g96QuarterCw => 'a quarter turn clockwise';

  @override
  String get g96HalfTurn => 'a half turn';

  @override
  String get g96QuarterCcw => 'a quarter turn anticlockwise';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'Time! Option $option was $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'Right — $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'Not that one. Option $option was $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return '$right of $total right';
  }

  @override
  String g96Shape(Object shape) {
    return 'Shape: $shape';
  }

  @override
  String get g96Which => 'Which is it turned, not flipped?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Time left, $count seconds',
      one: 'Time left, $count second',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'Option $number';
  }

  @override
  String get g96TheTurned => 'the turned shape';

  @override
  String get g97Objective =>
      'Tap the name of the colour the word is printed in — not the word itself.';

  @override
  String get g97Rule1 => 'BLUE printed in red ink: tap RED.';

  @override
  String get g97Rule2 =>
      'Sometimes the word matches its ink, so you cannot just avoid it.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'You have $seconds seconds. Each wrong answer costs $penalty of them and ends your streak.';
  }

  @override
  String get g97Rule4 =>
      'At the end you see your own Stroop effect: how much longer you took when the word and ink disagreed.';

  @override
  String get g97Tip1 =>
      'Look at the colour, not the letters — blur your eyes slightly.';

  @override
  String get g97Tip2 =>
      'Accuracy matters: a mistake costs more time than a careful answer.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes mistakes, best streak $streak.',
      one: '$mistakes mistake, best streak $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'Mismatched words slowed you by $ms ms';
  }

  @override
  String g97Faster(Object ms) {
    return 'You were $ms ms faster on mismatched words';
  }

  @override
  String g97Effect(Object effect, Object summary) {
    return '$effect. $summary';
  }

  @override
  String g97SecondsShort(Object count) {
    return '${count}s';
  }

  @override
  String get g97NameInk => 'Name the INK colour,\nnot the word.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'The word $word, ink colour: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'Right — streak $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'Wrong — −${penalty}s';
  }

  @override
  String get g98Objective => 'Tap as soon as the panel turns green.';

  @override
  String get g98Rule1 =>
      'Tap the panel to begin. Wait while it is dark — the wait is random.';

  @override
  String get g98Rule2 => 'When it turns green, tap as fast as you can.';

  @override
  String g98Rule3(Object ms) {
    return 'Tapping before green, or within $ms ms of it (faster than anyone can react, so a guess), is a false start: the round is run again.';
  }

  @override
  String get g98Rule4 => 'Ten rounds; your score is the average.';

  @override
  String get g98Tip1 => 'Rest a finger just above the panel.';

  @override
  String get g98Tip2 => 'Watch the panel, not the finger.';

  @override
  String get g98TapToStart => 'Tap to start';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rounds',
      one: '$count round',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'TAP!';

  @override
  String get g98WaitGreen => 'Wait for green…';

  @override
  String g98RoundOf(Object round, Object total) {
    return 'Round $round of $total';
  }

  @override
  String get g98TooSoon => 'Too soon!';

  @override
  String g98TryAgain(Object round) {
    return 'Tap to try round $round again';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms ms';
  }

  @override
  String g98TapForRound(Object round) {
    return 'Tap for round $round';
  }

  @override
  String g98AverageOf(Object count) {
    return 'Average of $count';
  }

  @override
  String get g98AvgMs => 'Avg ms';

  @override
  String get g98BestMs => 'Best ms';

  @override
  String g98AverageMs(Object ms) {
    return 'Average $ms ms';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'Fastest $fastest ms, slowest $slowest ms';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count false starts',
      one: '$count false start',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective =>
      'Roll the ball into the goal without falling into a hole.';

  @override
  String get g100Rule1 =>
      'Swipe, use the arrows or the arrow keys to tilt the board. The ball rolls until a wall stops it.';

  @override
  String get g100Rule2 =>
      'Rolling over the goal drops the ball in: level cleared.';

  @override
  String get g100Rule3 =>
      'Rolling over a hole drops it in too — and it goes back to the start.';

  @override
  String g100Rule4(Object levels) {
    return 'Each level shows its par, the fewest moves it can be done in. Clear a level to open the next; there are $levels.';
  }

  @override
  String get g100Tip1 =>
      'Think backwards: which walls could stop the ball in line with the goal?';

  @override
  String get g100Tip2 =>
      'Hint shows the first move of a shortest way from where the ball is.';

  @override
  String get g100IntoHole => 'Into a hole — back to the start.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Level $level in $moves moves',
      one: 'Level $level in $moves move',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'That is par!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'Level $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count holes',
      one: '$count hole',
    );
    return '$_temp0';
  }

  @override
  String g100BallAt(
    Object ballRow,
    Object ballCol,
    Object goalRow,
    Object goalCol,
  ) {
    return 'Ball at row $ballRow, column $ballCol; goal at row $goalRow, column $goalCol';
  }

  @override
  String g100Try(Object direction) {
    return 'Try $direction.';
  }

  @override
  String get g100Swipe => 'Swipe to tilt the board.';

  @override
  String g100Tilt(Object direction) {
    return 'Tilt $direction';
  }

  @override
  String get g94OthersCircles => 'The others are all circles.';

  @override
  String get g94OthersTriangles => 'The others are all triangles.';

  @override
  String get g94OthersSquares => 'The others are all squares.';

  @override
  String get g94OthersPentagons => 'The others are all pentagons.';

  @override
  String get g94OthersStars => 'The others are all stars.';

  @override
  String get g94OthersBlue => 'The others are all blue.';

  @override
  String get g94OthersAmber => 'The others are all amber.';

  @override
  String get g94OthersGreen => 'The others are all green.';

  @override
  String get g94OthersRed => 'The others are all red.';

  @override
  String get g94OthersSolid => 'The others are all solid.';

  @override
  String get g94OthersOutlined => 'The others are all outlined.';

  @override
  String get g94OthersLarge => 'The others are all large.';

  @override
  String get g94OthersSmall => 'The others are all small.';

  @override
  String get g94OthersEven => 'The others are all even.';

  @override
  String get g94OthersOdd => 'The others are all odd.';

  @override
  String g94OthersMultiple(Object n) {
    return 'The others are all multiples of $n.';
  }

  @override
  String get g94OthersTwoDigit => 'The others are all two-digit numbers.';

  @override
  String get g94OthersSquareNumbers => 'The others are all square numbers.';

  @override
  String get g94OthersPrime => 'The others are all prime numbers.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'The others are all numbers whose digits add up to $n.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'The others are all fruits — $word is not.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'The others are all vegetables — $word is not.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'The others are all colours — $word is not.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'The others are all mammals — $word is not.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'The others are all birds — $word is not.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'The others are all fish — $word is not.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'The others are all planets — $word is not.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'The others are all metals — $word is not.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'The others are all instruments — $word is not.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'The others are all days of the week — $word is not.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'The others are all months — $word is not.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'The others are all body parts — $word is not.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'The others are all furniture — $word is not.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'The others are all tools — $word is not.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'The others are all vehicles — $word is not.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'The others are all trees — $word is not.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'The others are all sports — $word is not.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'The others are all weather — $word is not.';
  }

  @override
  String g94ShapeDescription(
    Object size,
    Object fill,
    Object colour,
    Object shape,
  ) {
    return '$size $fill $colour $shape';
  }

  @override
  String get g94Circle => 'circle';

  @override
  String get g94Triangle => 'triangle';

  @override
  String get g94Square => 'square';

  @override
  String get g94Pentagon => 'pentagon';

  @override
  String get g94Star => 'star';

  @override
  String get g94DescBlue => 'blue';

  @override
  String get g94DescAmber => 'amber';

  @override
  String get g94DescGreen => 'green';

  @override
  String get g94DescRed => 'red';

  @override
  String get g94DescSolid => 'solid';

  @override
  String get g94DescOutlined => 'outlined';

  @override
  String get g94DescLarge => 'large';

  @override
  String get g94DescSmall => 'small';

  @override
  String get g99Objective =>
      'Each letter of a proverb has been swapped for another. Work out which is which.';

  @override
  String get g99Rule1 =>
      'Every letter stands for one other letter, the same all through, and never for itself.';

  @override
  String get g99Rule2 =>
      'Tap a letter in the puzzle, then the letter you think it stands for. Every copy changes together.';

  @override
  String get g99Rule3 =>
      'Green letters are clues and cannot change. A letter you have used twice turns red.';

  @override
  String get g99Rule4 => 'Solve it with no hints to set a best time.';

  @override
  String get g99Tip1 =>
      'One-letter words are A or I. THE is the most common three-letter word.';

  @override
  String get g99Tip2 => 'The letter that turns up most is often E, T or A.';

  @override
  String get g99ClearLetters => 'Clear my letters';

  @override
  String g99CrackedIn(Object time) {
    return 'Cracked in $time';
  }

  @override
  String get g99NewCipher => 'New Cipher';

  @override
  String get g99AllPlacedWrong => 'Every letter is placed, but some are wrong.';

  @override
  String get g99RedTwice => 'A red letter is used for two different ones.';

  @override
  String get g99TapLetter => 'Tap a letter in the puzzle.';

  @override
  String g99PickFor(Object letter) {
    return 'Now pick what $letter stands for.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'Cipher $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'reads $letter';
  }

  @override
  String get g99Unknown => 'unknown';

  @override
  String get g99Clue => 'clue';

  @override
  String get g99UsedTwice => 'used twice';

  @override
  String get g21Objective =>
      'Fill every white square so the across and down answers fit their clues.';

  @override
  String get g21Rule1 =>
      'Tap a square to select it; tap it again to switch across/down.';

  @override
  String get g21Rule2 => 'Type with the keyboard below.';

  @override
  String get g21Rule3 => 'The highlighted clue is the one you are answering.';

  @override
  String get g21Rule4 => 'Check marks any wrong letters in red.';

  @override
  String get g21Tip1 =>
      'Start with the answers you are sure of; the crossings do the rest.';

  @override
  String get g21Tip2 =>
      'A crossing letter you trust rules out most of the alternatives.';

  @override
  String get g21ChoosePuzzle => 'Choose puzzle';

  @override
  String get g21CheckLetters => 'Check letters';

  @override
  String get g21RevealAnswer => 'Reveal this answer';

  @override
  String g21PuzzleComplete(Object name) {
    return '“$name” complete';
  }

  @override
  String get g21Across => 'Across';

  @override
  String get g21Down => 'Down';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction — $clue';
  }

  @override
  String get g21Blocked => 'blocked';

  @override
  String g21ClueNumber(Object number) {
    return 'clue $number';
  }

  @override
  String get g21Wrong => 'wrong';

  @override
  String g21Key(Object letter) {
    return 'Key $letter';
  }

  @override
  String get settingsRate => 'Rate Gamez';

  @override
  String get settingsRateSubtitle => 'Leave a rating or a review in the store.';

  @override
  String get storeCouldNotOpen => 'Couldn\'t open the store page right now.';

  @override
  String get updateTitle => 'Update available';

  @override
  String get updateBody =>
      'A new version of Gamez is out. Your scores and progress stay as they are.';

  @override
  String get updateNow => 'Update now';

  @override
  String get updateLater => 'Later';

  @override
  String get updateRequiredTitle => 'Update required';

  @override
  String get updateRequiredBody =>
      'This version of Gamez is no longer supported. Update it to keep playing. Your scores and progress stay as they are.';
}
