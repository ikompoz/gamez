import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('pt'),
    Locale('ru'),
    Locale('zh'),
  ];

  /// The app's name; a brand, not translated.
  ///
  /// In en, this message translates to:
  /// **'Gamez'**
  String get appTitle;

  /// No description provided for @homeTagline.
  ///
  /// In en, this message translates to:
  /// **'100 logic games. Pick one and beat your best!'**
  String get homeTagline;

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search games…'**
  String get homeSearchHint;

  /// No description provided for @homeNoResults.
  ///
  /// In en, this message translates to:
  /// **'No games found.'**
  String get homeNoResults;

  /// No description provided for @homeCategoryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get homeCategoryAll;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsSectionLook.
  ///
  /// In en, this message translates to:
  /// **'Look & feel'**
  String get settingsSectionLook;

  /// No description provided for @settingsColors.
  ///
  /// In en, this message translates to:
  /// **'Colors'**
  String get settingsColors;

  /// A colour set named after the comic-book sound word 'Pow!'.
  ///
  /// In en, this message translates to:
  /// **'Pow'**
  String get paletteNamePow;

  /// No description provided for @paletteNameJungle.
  ///
  /// In en, this message translates to:
  /// **'Jungle'**
  String get paletteNameJungle;

  /// No description provided for @paletteNamePopArt.
  ///
  /// In en, this message translates to:
  /// **'Pop art'**
  String get paletteNamePopArt;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// No description provided for @settingsTextSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get settingsTextSize;

  /// No description provided for @settingsTextSizeStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get settingsTextSizeStandard;

  /// No description provided for @settingsTextSizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get settingsTextSizeLarge;

  /// No description provided for @settingsTextSizeLarger.
  ///
  /// In en, this message translates to:
  /// **'Larger'**
  String get settingsTextSizeLarger;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageDevice.
  ///
  /// In en, this message translates to:
  /// **'Device language'**
  String get settingsLanguageDevice;

  /// No description provided for @settingsSectionSound.
  ///
  /// In en, this message translates to:
  /// **'Sound & vibration'**
  String get settingsSectionSound;

  /// No description provided for @settingsSounds.
  ///
  /// In en, this message translates to:
  /// **'Sounds'**
  String get settingsSounds;

  /// No description provided for @settingsSoundsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Comic sound effects on moves, wins and mistakes.'**
  String get settingsSoundsSubtitle;

  /// No description provided for @settingsVibration.
  ///
  /// In en, this message translates to:
  /// **'Vibration'**
  String get settingsVibration;

  /// No description provided for @settingsVibrationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A light buzz on moves, wins and mistakes.'**
  String get settingsVibrationSubtitle;

  /// No description provided for @settingsMotion.
  ///
  /// In en, this message translates to:
  /// **'Motion'**
  String get settingsMotion;

  /// No description provided for @settingsMotionOff.
  ///
  /// In en, this message translates to:
  /// **'Animations are off, following your device\'s reduce-motion setting.'**
  String get settingsMotionOff;

  /// No description provided for @settingsMotionOn.
  ///
  /// In en, this message translates to:
  /// **'Games animate. Turn on reduce motion in your device settings to switch animations off.'**
  String get settingsMotionOn;

  /// No description provided for @settingsSectionSupport.
  ///
  /// In en, this message translates to:
  /// **'Support & info'**
  String get settingsSectionSupport;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @settingsLicenses.
  ///
  /// In en, this message translates to:
  /// **'Licenses'**
  String get settingsLicenses;

  /// No description provided for @settingsAboutBlurb.
  ///
  /// In en, this message translates to:
  /// **'100 logic games, drawn as a comic book.'**
  String get settingsAboutBlurb;

  /// No description provided for @feedbackProblemTitle.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get feedbackProblemTitle;

  /// No description provided for @feedbackIdeaTitle.
  ///
  /// In en, this message translates to:
  /// **'Suggest a feature'**
  String get feedbackIdeaTitle;

  /// No description provided for @feedbackOtherTitle.
  ///
  /// In en, this message translates to:
  /// **'Send feedback'**
  String get feedbackOtherTitle;

  /// No description provided for @feedbackProblemSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Something broken, wrong or confusing'**
  String get feedbackProblemSubtitle;

  /// No description provided for @feedbackIdeaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'An idea that would make Gamez more fun'**
  String get feedbackIdeaSubtitle;

  /// No description provided for @feedbackOtherSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Anything else you\'d like us to know'**
  String get feedbackOtherSubtitle;

  /// No description provided for @feedbackProblemChip.
  ///
  /// In en, this message translates to:
  /// **'Problem'**
  String get feedbackProblemChip;

  /// No description provided for @feedbackIdeaChip.
  ///
  /// In en, this message translates to:
  /// **'Idea'**
  String get feedbackIdeaChip;

  /// No description provided for @feedbackOtherChip.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get feedbackOtherChip;

  /// No description provided for @feedbackCouldNotOpen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the website. Copy your message and paste it at ikompoz.com/contact instead.'**
  String get feedbackCouldNotOpen;

  /// No description provided for @feedbackCopiedPasteIt.
  ///
  /// In en, this message translates to:
  /// **'Copied. Paste it at ikompoz.com/contact.'**
  String get feedbackCopiedPasteIt;

  /// No description provided for @feedbackCopyMessage.
  ///
  /// In en, this message translates to:
  /// **'Copy my message'**
  String get feedbackCopyMessage;

  /// No description provided for @feedbackContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue on ikompoz.com'**
  String get feedbackContinue;

  /// No description provided for @feedbackProblemIntro.
  ///
  /// In en, this message translates to:
  /// **'Tell us what went wrong. We read every report, and a clear description gets it fixed faster.'**
  String get feedbackProblemIntro;

  /// No description provided for @feedbackIdeaIntro.
  ///
  /// In en, this message translates to:
  /// **'What would make Gamez better for you? We read every idea, whether it\'s a new game, a new level or a small change.'**
  String get feedbackIdeaIntro;

  /// No description provided for @feedbackOtherIntro.
  ///
  /// In en, this message translates to:
  /// **'Something you like, something you don\'t, something you wish were different. We read every message.'**
  String get feedbackOtherIntro;

  /// No description provided for @feedbackProblemHint.
  ///
  /// In en, this message translates to:
  /// **'Which game were you playing, what happened, and what did you expect to happen?'**
  String get feedbackProblemHint;

  /// No description provided for @feedbackIdeaHint.
  ///
  /// In en, this message translates to:
  /// **'What would you like to play or do that you can\'t today?'**
  String get feedbackIdeaHint;

  /// No description provided for @feedbackOtherHint.
  ///
  /// In en, this message translates to:
  /// **'Your message'**
  String get feedbackOtherHint;

  /// No description provided for @feedbackMinLength.
  ///
  /// In en, this message translates to:
  /// **'Write at least {count} characters.'**
  String feedbackMinLength(int count);

  /// No description provided for @feedbackPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Your message opens on our website, where you add your name and email so we can reply. Please don\'t put personal details in the message itself.'**
  String get feedbackPrivacyNote;

  /// No description provided for @feedbackIncludeDetails.
  ///
  /// In en, this message translates to:
  /// **'Include technical details'**
  String get feedbackIncludeDetails;

  /// No description provided for @feedbackIncludeDetailsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Helps us find the cause faster. Nothing in them identifies you.'**
  String get feedbackIncludeDetailsSubtitle;

  /// No description provided for @feedbackHideDetails.
  ///
  /// In en, this message translates to:
  /// **'Hide details'**
  String get feedbackHideDetails;

  /// No description provided for @feedbackSeeDetails.
  ///
  /// In en, this message translates to:
  /// **'See what\'s sent'**
  String get feedbackSeeDetails;

  /// No description provided for @feedbackProblemThanks.
  ///
  /// In en, this message translates to:
  /// **'Your report is filled in on our website. Add your name and email there and press Send. We read every one, and fix what we can as fast as we can.'**
  String get feedbackProblemThanks;

  /// No description provided for @feedbackIdeaThanks.
  ///
  /// In en, this message translates to:
  /// **'Your idea is filled in on our website. Add your name and email there and press Send. Every suggestion is read and weighed when we plan what to build next.'**
  String get feedbackIdeaThanks;

  /// No description provided for @feedbackOtherThanks.
  ///
  /// In en, this message translates to:
  /// **'Your message is filled in on our website. Add your name and email there and press Send — we read every one.'**
  String get feedbackOtherThanks;

  /// No description provided for @feedbackAlmostThere.
  ///
  /// In en, this message translates to:
  /// **'Almost there'**
  String get feedbackAlmostThere;

  /// No description provided for @feedbackYourReference.
  ///
  /// In en, this message translates to:
  /// **'Your reference'**
  String get feedbackYourReference;

  /// No description provided for @feedbackReferenceNote.
  ///
  /// In en, this message translates to:
  /// **'It\'s in the subject. Quote it if you write to us about this message.'**
  String get feedbackReferenceNote;

  /// No description provided for @commonCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get commonCopy;

  /// No description provided for @commonCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get commonCopied;

  /// No description provided for @commonDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonNewGame.
  ///
  /// In en, this message translates to:
  /// **'New Game'**
  String get commonNewGame;

  /// No description provided for @gameRestartTitle.
  ///
  /// In en, this message translates to:
  /// **'Start a new game?'**
  String get gameRestartTitle;

  /// No description provided for @gameRestartBody.
  ///
  /// In en, this message translates to:
  /// **'Your current progress will be lost.'**
  String get gameRestartBody;

  /// No description provided for @gameHowToPlay.
  ///
  /// In en, this message translates to:
  /// **'How to play'**
  String get gameHowToPlay;

  /// No description provided for @gameNewGameTooltip.
  ///
  /// In en, this message translates to:
  /// **'New game'**
  String get gameNewGameTooltip;

  /// No description provided for @gameNewPersonalBest.
  ///
  /// In en, this message translates to:
  /// **'New personal best!'**
  String get gameNewPersonalBest;

  /// No description provided for @howToPlayObjective.
  ///
  /// In en, this message translates to:
  /// **'Objective'**
  String get howToPlayObjective;

  /// No description provided for @howToPlayTips.
  ///
  /// In en, this message translates to:
  /// **'Tips'**
  String get howToPlayTips;

  /// No description provided for @game01Name.
  ///
  /// In en, this message translates to:
  /// **'2048'**
  String get game01Name;

  /// No description provided for @game02Name.
  ///
  /// In en, this message translates to:
  /// **'Sudoku'**
  String get game02Name;

  /// No description provided for @game03Name.
  ///
  /// In en, this message translates to:
  /// **'Minesweeper'**
  String get game03Name;

  /// No description provided for @game04Name.
  ///
  /// In en, this message translates to:
  /// **'Snake'**
  String get game04Name;

  /// No description provided for @game05Name.
  ///
  /// In en, this message translates to:
  /// **'Tetris'**
  String get game05Name;

  /// No description provided for @game06Name.
  ///
  /// In en, this message translates to:
  /// **'15 Puzzle'**
  String get game06Name;

  /// No description provided for @game07Name.
  ///
  /// In en, this message translates to:
  /// **'Connect Four'**
  String get game07Name;

  /// No description provided for @game08Name.
  ///
  /// In en, this message translates to:
  /// **'Nonogram'**
  String get game08Name;

  /// No description provided for @game09Name.
  ///
  /// In en, this message translates to:
  /// **'Wordle'**
  String get game09Name;

  /// No description provided for @game10Name.
  ///
  /// In en, this message translates to:
  /// **'Lights Out'**
  String get game10Name;

  /// No description provided for @game11Name.
  ///
  /// In en, this message translates to:
  /// **'Mastermind'**
  String get game11Name;

  /// No description provided for @game12Name.
  ///
  /// In en, this message translates to:
  /// **'Flood Fill'**
  String get game12Name;

  /// No description provided for @game13Name.
  ///
  /// In en, this message translates to:
  /// **'Flow Free'**
  String get game13Name;

  /// No description provided for @game14Name.
  ///
  /// In en, this message translates to:
  /// **'Sokoban'**
  String get game14Name;

  /// No description provided for @game15Name.
  ///
  /// In en, this message translates to:
  /// **'Pipes'**
  String get game15Name;

  /// No description provided for @game16Name.
  ///
  /// In en, this message translates to:
  /// **'Simon Says'**
  String get game16Name;

  /// No description provided for @game17Name.
  ///
  /// In en, this message translates to:
  /// **'Memory Match'**
  String get game17Name;

  /// No description provided for @game18Name.
  ///
  /// In en, this message translates to:
  /// **'Battleship'**
  String get game18Name;

  /// No description provided for @game19Name.
  ///
  /// In en, this message translates to:
  /// **'Hangman'**
  String get game19Name;

  /// No description provided for @game20Name.
  ///
  /// In en, this message translates to:
  /// **'Word Search'**
  String get game20Name;

  /// No description provided for @game21Name.
  ///
  /// In en, this message translates to:
  /// **'Mini Crossword'**
  String get game21Name;

  /// No description provided for @game22Name.
  ///
  /// In en, this message translates to:
  /// **'8 Puzzle'**
  String get game22Name;

  /// No description provided for @game23Name.
  ///
  /// In en, this message translates to:
  /// **'Kakuro'**
  String get game23Name;

  /// No description provided for @game24Name.
  ///
  /// In en, this message translates to:
  /// **'Hitori'**
  String get game24Name;

  /// No description provided for @game25Name.
  ///
  /// In en, this message translates to:
  /// **'Nurikabe'**
  String get game25Name;

  /// No description provided for @game26Name.
  ///
  /// In en, this message translates to:
  /// **'Slitherlink'**
  String get game26Name;

  /// No description provided for @game27Name.
  ///
  /// In en, this message translates to:
  /// **'Akari'**
  String get game27Name;

  /// No description provided for @game28Name.
  ///
  /// In en, this message translates to:
  /// **'Tents'**
  String get game28Name;

  /// No description provided for @game29Name.
  ///
  /// In en, this message translates to:
  /// **'Picross Slice'**
  String get game29Name;

  /// No description provided for @game30Name.
  ///
  /// In en, this message translates to:
  /// **'KenKen'**
  String get game30Name;

  /// No description provided for @game31Name.
  ///
  /// In en, this message translates to:
  /// **'Alphametics'**
  String get game31Name;

  /// No description provided for @game32Name.
  ///
  /// In en, this message translates to:
  /// **'Magic Square'**
  String get game32Name;

  /// No description provided for @game33Name.
  ///
  /// In en, this message translates to:
  /// **'Logic Gates'**
  String get game33Name;

  /// No description provided for @game34Name.
  ///
  /// In en, this message translates to:
  /// **'Nim'**
  String get game34Name;

  /// No description provided for @game35Name.
  ///
  /// In en, this message translates to:
  /// **'Dots & Boxes'**
  String get game35Name;

  /// No description provided for @game36Name.
  ///
  /// In en, this message translates to:
  /// **'Tic-Tac-Toe'**
  String get game36Name;

  /// No description provided for @game37Name.
  ///
  /// In en, this message translates to:
  /// **'Gomoku'**
  String get game37Name;

  /// No description provided for @game38Name.
  ///
  /// In en, this message translates to:
  /// **'Reversi'**
  String get game38Name;

  /// No description provided for @game39Name.
  ///
  /// In en, this message translates to:
  /// **'Chess Puzzles'**
  String get game39Name;

  /// No description provided for @game40Name.
  ///
  /// In en, this message translates to:
  /// **'Checkers'**
  String get game40Name;

  /// No description provided for @game41Name.
  ///
  /// In en, this message translates to:
  /// **'Mahjong Solitaire'**
  String get game41Name;

  /// No description provided for @game42Name.
  ///
  /// In en, this message translates to:
  /// **'Klondike Solitaire'**
  String get game42Name;

  /// No description provided for @game43Name.
  ///
  /// In en, this message translates to:
  /// **'FreeCell'**
  String get game43Name;

  /// No description provided for @game44Name.
  ///
  /// In en, this message translates to:
  /// **'Spider Solitaire'**
  String get game44Name;

  /// No description provided for @game45Name.
  ///
  /// In en, this message translates to:
  /// **'Mancala'**
  String get game45Name;

  /// No description provided for @game46Name.
  ///
  /// In en, this message translates to:
  /// **'Towers of Hanoi'**
  String get game46Name;

  /// No description provided for @game47Name.
  ///
  /// In en, this message translates to:
  /// **'Maze'**
  String get game47Name;

  /// No description provided for @game48Name.
  ///
  /// In en, this message translates to:
  /// **'Shortest Path'**
  String get game48Name;

  /// No description provided for @game49Name.
  ///
  /// In en, this message translates to:
  /// **'Bridges'**
  String get game49Name;

  /// No description provided for @game50Name.
  ///
  /// In en, this message translates to:
  /// **'Binary Puzzle'**
  String get game50Name;

  /// No description provided for @game51Name.
  ///
  /// In en, this message translates to:
  /// **'Einstein\'s Riddle'**
  String get game51Name;

  /// No description provided for @game52Name.
  ///
  /// In en, this message translates to:
  /// **'Star Battle'**
  String get game52Name;

  /// No description provided for @game53Name.
  ///
  /// In en, this message translates to:
  /// **'Thermometers'**
  String get game53Name;

  /// No description provided for @game54Name.
  ///
  /// In en, this message translates to:
  /// **'Binairo'**
  String get game54Name;

  /// No description provided for @game55Name.
  ///
  /// In en, this message translates to:
  /// **'Skyscrapers'**
  String get game55Name;

  /// No description provided for @game56Name.
  ///
  /// In en, this message translates to:
  /// **'Futoshiki'**
  String get game56Name;

  /// No description provided for @game57Name.
  ///
  /// In en, this message translates to:
  /// **'Hidato'**
  String get game57Name;

  /// No description provided for @game58Name.
  ///
  /// In en, this message translates to:
  /// **'Numbrix'**
  String get game58Name;

  /// No description provided for @game59Name.
  ///
  /// In en, this message translates to:
  /// **'Calcudoku'**
  String get game59Name;

  /// No description provided for @game60Name.
  ///
  /// In en, this message translates to:
  /// **'Suguru'**
  String get game60Name;

  /// No description provided for @game61Name.
  ///
  /// In en, this message translates to:
  /// **'Galaxies'**
  String get game61Name;

  /// No description provided for @game62Name.
  ///
  /// In en, this message translates to:
  /// **'Yin-Yang'**
  String get game62Name;

  /// No description provided for @game63Name.
  ///
  /// In en, this message translates to:
  /// **'Dominosa'**
  String get game63Name;

  /// No description provided for @game64Name.
  ///
  /// In en, this message translates to:
  /// **'Masyu'**
  String get game64Name;

  /// No description provided for @game65Name.
  ///
  /// In en, this message translates to:
  /// **'Creek'**
  String get game65Name;

  /// No description provided for @game66Name.
  ///
  /// In en, this message translates to:
  /// **'Mochikoro'**
  String get game66Name;

  /// No description provided for @game67Name.
  ///
  /// In en, this message translates to:
  /// **'Shakashaka'**
  String get game67Name;

  /// No description provided for @game68Name.
  ///
  /// In en, this message translates to:
  /// **'Block Puzzle'**
  String get game68Name;

  /// No description provided for @game69Name.
  ///
  /// In en, this message translates to:
  /// **'Tangram'**
  String get game69Name;

  /// No description provided for @game70Name.
  ///
  /// In en, this message translates to:
  /// **'Pentomino Fit'**
  String get game70Name;

  /// No description provided for @game71Name.
  ///
  /// In en, this message translates to:
  /// **'Color Sort'**
  String get game71Name;

  /// No description provided for @game72Name.
  ///
  /// In en, this message translates to:
  /// **'Water Sort'**
  String get game72Name;

  /// No description provided for @game73Name.
  ///
  /// In en, this message translates to:
  /// **'Ball Sort'**
  String get game73Name;

  /// No description provided for @game74Name.
  ///
  /// In en, this message translates to:
  /// **'Peg Solitaire'**
  String get game74Name;

  /// No description provided for @game75Name.
  ///
  /// In en, this message translates to:
  /// **'Hi-Q'**
  String get game75Name;

  /// No description provided for @game76Name.
  ///
  /// In en, this message translates to:
  /// **'Rush Hour'**
  String get game76Name;

  /// No description provided for @game77Name.
  ///
  /// In en, this message translates to:
  /// **'Unblock Me'**
  String get game77Name;

  /// No description provided for @game78Name.
  ///
  /// In en, this message translates to:
  /// **'Parking Jam'**
  String get game78Name;

  /// No description provided for @game79Name.
  ///
  /// In en, this message translates to:
  /// **'Logic Jigsaw'**
  String get game79Name;

  /// No description provided for @game80Name.
  ///
  /// In en, this message translates to:
  /// **'Mirror Maze'**
  String get game80Name;

  /// No description provided for @game81Name.
  ///
  /// In en, this message translates to:
  /// **'Laser Box'**
  String get game81Name;

  /// No description provided for @game82Name.
  ///
  /// In en, this message translates to:
  /// **'Number Cross'**
  String get game82Name;

  /// No description provided for @game83Name.
  ///
  /// In en, this message translates to:
  /// **'Jigsaw Sudoku'**
  String get game83Name;

  /// No description provided for @game84Name.
  ///
  /// In en, this message translates to:
  /// **'Arrow Sudoku'**
  String get game84Name;

  /// No description provided for @game85Name.
  ///
  /// In en, this message translates to:
  /// **'Killer Sudoku'**
  String get game85Name;

  /// No description provided for @game86Name.
  ///
  /// In en, this message translates to:
  /// **'N-Queens'**
  String get game86Name;

  /// No description provided for @game87Name.
  ///
  /// In en, this message translates to:
  /// **'Knight\'s Tour'**
  String get game87Name;

  /// No description provided for @game88Name.
  ///
  /// In en, this message translates to:
  /// **'Map Coloring'**
  String get game88Name;

  /// No description provided for @game89Name.
  ///
  /// In en, this message translates to:
  /// **'Euler Path'**
  String get game89Name;

  /// No description provided for @game90Name.
  ///
  /// In en, this message translates to:
  /// **'Triples'**
  String get game90Name;

  /// No description provided for @game91Name.
  ///
  /// In en, this message translates to:
  /// **'24 Game'**
  String get game91Name;

  /// No description provided for @game92Name.
  ///
  /// In en, this message translates to:
  /// **'Target Numbers'**
  String get game92Name;

  /// No description provided for @game93Name.
  ///
  /// In en, this message translates to:
  /// **'Sequence Guess'**
  String get game93Name;

  /// No description provided for @game94Name.
  ///
  /// In en, this message translates to:
  /// **'Odd One Out'**
  String get game94Name;

  /// No description provided for @game95Name.
  ///
  /// In en, this message translates to:
  /// **'Pattern Lock'**
  String get game95Name;

  /// No description provided for @game96Name.
  ///
  /// In en, this message translates to:
  /// **'Mental Rotation'**
  String get game96Name;

  /// No description provided for @game97Name.
  ///
  /// In en, this message translates to:
  /// **'Stroop Challenge'**
  String get game97Name;

  /// No description provided for @game98Name.
  ///
  /// In en, this message translates to:
  /// **'Reaction Time'**
  String get game98Name;

  /// No description provided for @game99Name.
  ///
  /// In en, this message translates to:
  /// **'Cipher Decoder'**
  String get game99Name;

  /// No description provided for @game100Name.
  ///
  /// In en, this message translates to:
  /// **'Sliding Maze'**
  String get game100Name;

  /// No description provided for @categoryArcade.
  ///
  /// In en, this message translates to:
  /// **'Arcade'**
  String get categoryArcade;

  /// No description provided for @categoryCard.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get categoryCard;

  /// No description provided for @categoryChess.
  ///
  /// In en, this message translates to:
  /// **'Chess'**
  String get categoryChess;

  /// No description provided for @categoryCognitive.
  ///
  /// In en, this message translates to:
  /// **'Cognitive'**
  String get categoryCognitive;

  /// No description provided for @categoryDeduction.
  ///
  /// In en, this message translates to:
  /// **'Deduction'**
  String get categoryDeduction;

  /// No description provided for @categoryFitting.
  ///
  /// In en, this message translates to:
  /// **'Fitting'**
  String get categoryFitting;

  /// No description provided for @categoryGraph.
  ///
  /// In en, this message translates to:
  /// **'Graph'**
  String get categoryGraph;

  /// No description provided for @categoryJumping.
  ///
  /// In en, this message translates to:
  /// **'Jumping'**
  String get categoryJumping;

  /// No description provided for @categoryLogic.
  ///
  /// In en, this message translates to:
  /// **'Logic'**
  String get categoryLogic;

  /// No description provided for @categoryMatching.
  ///
  /// In en, this message translates to:
  /// **'Matching'**
  String get categoryMatching;

  /// No description provided for @categoryMath.
  ///
  /// In en, this message translates to:
  /// **'Math'**
  String get categoryMath;

  /// No description provided for @categoryMemory.
  ///
  /// In en, this message translates to:
  /// **'Memory'**
  String get categoryMemory;

  /// No description provided for @categoryNavigation.
  ///
  /// In en, this message translates to:
  /// **'Navigation'**
  String get categoryNavigation;

  /// No description provided for @categoryNumber.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get categoryNumber;

  /// No description provided for @categoryOptics.
  ///
  /// In en, this message translates to:
  /// **'Optics'**
  String get categoryOptics;

  /// No description provided for @categoryPath.
  ///
  /// In en, this message translates to:
  /// **'Path'**
  String get categoryPath;

  /// No description provided for @categoryPattern.
  ///
  /// In en, this message translates to:
  /// **'Pattern'**
  String get categoryPattern;

  /// No description provided for @categoryPuzzle.
  ///
  /// In en, this message translates to:
  /// **'Puzzle'**
  String get categoryPuzzle;

  /// No description provided for @categoryRotation.
  ///
  /// In en, this message translates to:
  /// **'Rotation'**
  String get categoryRotation;

  /// No description provided for @categorySliding.
  ///
  /// In en, this message translates to:
  /// **'Sliding'**
  String get categorySliding;

  /// No description provided for @categorySorting.
  ///
  /// In en, this message translates to:
  /// **'Sorting'**
  String get categorySorting;

  /// No description provided for @categorySpatial.
  ///
  /// In en, this message translates to:
  /// **'Spatial'**
  String get categorySpatial;

  /// No description provided for @categoryStrategy.
  ///
  /// In en, this message translates to:
  /// **'Strategy'**
  String get categoryStrategy;

  /// No description provided for @categoryToggle.
  ///
  /// In en, this message translates to:
  /// **'Toggle'**
  String get categoryToggle;

  /// No description provided for @categoryTwoPlayer.
  ///
  /// In en, this message translates to:
  /// **'Two-player'**
  String get categoryTwoPlayer;

  /// No description provided for @categoryWord.
  ///
  /// In en, this message translates to:
  /// **'Word'**
  String get categoryWord;

  /// No description provided for @game01Description.
  ///
  /// In en, this message translates to:
  /// **'Merge tiles to reach 2048.'**
  String get game01Description;

  /// No description provided for @game02Description.
  ///
  /// In en, this message translates to:
  /// **'Fill digits 1–9 with no repeats per row, column, or box.'**
  String get game02Description;

  /// No description provided for @game03Description.
  ///
  /// In en, this message translates to:
  /// **'Reveal cells and flag mines.'**
  String get game03Description;

  /// No description provided for @game04Description.
  ///
  /// In en, this message translates to:
  /// **'Eat food, grow longer, avoid yourself.'**
  String get game04Description;

  /// No description provided for @game05Description.
  ///
  /// In en, this message translates to:
  /// **'Stack falling tetrominoes and clear lines.'**
  String get game05Description;

  /// No description provided for @game06Description.
  ///
  /// In en, this message translates to:
  /// **'Slide tiles 1–15 into order.'**
  String get game06Description;

  /// No description provided for @game07Description.
  ///
  /// In en, this message translates to:
  /// **'Drop discs to connect 4 in a row.'**
  String get game07Description;

  /// No description provided for @game08Description.
  ///
  /// In en, this message translates to:
  /// **'Fill cells by row/column run clues.'**
  String get game08Description;

  /// No description provided for @game09Description.
  ///
  /// In en, this message translates to:
  /// **'Guess the 5-letter word in 6 tries.'**
  String get game09Description;

  /// No description provided for @game10Description.
  ///
  /// In en, this message translates to:
  /// **'Toggle lights to turn them all off.'**
  String get game10Description;

  /// No description provided for @game11Description.
  ///
  /// In en, this message translates to:
  /// **'Guess the secret 4-color code.'**
  String get game11Description;

  /// No description provided for @game12Description.
  ///
  /// In en, this message translates to:
  /// **'Capture the whole grid by choosing colors.'**
  String get game12Description;

  /// No description provided for @game13Description.
  ///
  /// In en, this message translates to:
  /// **'Connect matching colored dots filling all cells.'**
  String get game13Description;

  /// No description provided for @game14Description.
  ///
  /// In en, this message translates to:
  /// **'Push boxes onto goal squares.'**
  String get game14Description;

  /// No description provided for @game15Description.
  ///
  /// In en, this message translates to:
  /// **'Rotate pipe tiles to connect source to sink.'**
  String get game15Description;

  /// No description provided for @game16Description.
  ///
  /// In en, this message translates to:
  /// **'Repeat a growing color sequence.'**
  String get game16Description;

  /// No description provided for @game17Description.
  ///
  /// In en, this message translates to:
  /// **'Flip cards and find matching pairs.'**
  String get game17Description;

  /// No description provided for @game18Description.
  ///
  /// In en, this message translates to:
  /// **'Sink the enemy fleet.'**
  String get game18Description;

  /// No description provided for @game19Description.
  ///
  /// In en, this message translates to:
  /// **'Guess the word before the hangman is drawn.'**
  String get game19Description;

  /// No description provided for @game20Description.
  ///
  /// In en, this message translates to:
  /// **'Find hidden words in a letter grid.'**
  String get game20Description;

  /// No description provided for @game21Description.
  ///
  /// In en, this message translates to:
  /// **'Solve a 5×5 crossword puzzle.'**
  String get game21Description;

  /// No description provided for @game22Description.
  ///
  /// In en, this message translates to:
  /// **'Slide 8 tiles into order.'**
  String get game22Description;

  /// No description provided for @game23Description.
  ///
  /// In en, this message translates to:
  /// **'Fill digits so runs sum to clue values.'**
  String get game23Description;

  /// No description provided for @game24Description.
  ///
  /// In en, this message translates to:
  /// **'Shade cells to eliminate duplicate numbers.'**
  String get game24Description;

  /// No description provided for @game25Description.
  ///
  /// In en, this message translates to:
  /// **'Divide grid into islands and sea.'**
  String get game25Description;

  /// No description provided for @game26Description.
  ///
  /// In en, this message translates to:
  /// **'Draw a single closed loop satisfying number clues.'**
  String get game26Description;

  /// No description provided for @game27Description.
  ///
  /// In en, this message translates to:
  /// **'Place bulbs to illuminate every white cell.'**
  String get game27Description;

  /// No description provided for @game28Description.
  ///
  /// In en, this message translates to:
  /// **'Place tents adjacent to trees without touching.'**
  String get game28Description;

  /// No description provided for @game29Description.
  ///
  /// In en, this message translates to:
  /// **'Reconstruct a shape from 3 strip puzzles.'**
  String get game29Description;

  /// No description provided for @game30Description.
  ///
  /// In en, this message translates to:
  /// **'Fill the grid satisfying cage arithmetic.'**
  String get game30Description;

  /// No description provided for @game31Description.
  ///
  /// In en, this message translates to:
  /// **'Decode letter-to-digit substitution puzzles.'**
  String get game31Description;

  /// No description provided for @game32Description.
  ///
  /// In en, this message translates to:
  /// **'Arrange numbers so all lines sum equally.'**
  String get game32Description;

  /// No description provided for @game33Description.
  ///
  /// In en, this message translates to:
  /// **'Trace bit signals through AND/OR/NOT gates.'**
  String get game33Description;

  /// No description provided for @game34Description.
  ///
  /// In en, this message translates to:
  /// **'Remove objects strategically to win.'**
  String get game34Description;

  /// No description provided for @game35Description.
  ///
  /// In en, this message translates to:
  /// **'Complete boxes to score points.'**
  String get game35Description;

  /// No description provided for @game36Description.
  ///
  /// In en, this message translates to:
  /// **'Get three in a row.'**
  String get game36Description;

  /// No description provided for @game37Description.
  ///
  /// In en, this message translates to:
  /// **'First to connect 5 in a row on a 15×15 board.'**
  String get game37Description;

  /// No description provided for @game38Description.
  ///
  /// In en, this message translates to:
  /// **'Flip opponent discs to dominate the board.'**
  String get game38Description;

  /// No description provided for @game39Description.
  ///
  /// In en, this message translates to:
  /// **'Solve mate-in-1 and mate-in-2 puzzles.'**
  String get game39Description;

  /// No description provided for @game40Description.
  ///
  /// In en, this message translates to:
  /// **'Capture all opponent pieces.'**
  String get game40Description;

  /// No description provided for @game41Description.
  ///
  /// In en, this message translates to:
  /// **'Remove matching free tile pairs.'**
  String get game41Description;

  /// No description provided for @game42Description.
  ///
  /// In en, this message translates to:
  /// **'Build four suit foundations from Ace to King.'**
  String get game42Description;

  /// No description provided for @game43Description.
  ///
  /// In en, this message translates to:
  /// **'Clear all cards using four free cells.'**
  String get game43Description;

  /// No description provided for @game44Description.
  ///
  /// In en, this message translates to:
  /// **'Build and remove complete suit sequences.'**
  String get game44Description;

  /// No description provided for @game45Description.
  ///
  /// In en, this message translates to:
  /// **'Sow stones to fill your store.'**
  String get game45Description;

  /// No description provided for @game46Description.
  ///
  /// In en, this message translates to:
  /// **'Move the disc stack to another peg.'**
  String get game46Description;

  /// No description provided for @game47Description.
  ///
  /// In en, this message translates to:
  /// **'Navigate a procedurally generated maze.'**
  String get game47Description;

  /// No description provided for @game48Description.
  ///
  /// In en, this message translates to:
  /// **'Visualize BFS/A* finding the shortest path.'**
  String get game48Description;

  /// No description provided for @game49Description.
  ///
  /// In en, this message translates to:
  /// **'Connect islands with the right number of bridges.'**
  String get game49Description;

  /// No description provided for @game50Description.
  ///
  /// In en, this message translates to:
  /// **'Fill 0s and 1s satisfying balance and uniqueness.'**
  String get game50Description;

  /// No description provided for @game51Description.
  ///
  /// In en, this message translates to:
  /// **'Deduce who owns the fish from clues.'**
  String get game51Description;

  /// No description provided for @game52Description.
  ///
  /// In en, this message translates to:
  /// **'Place 2 stars per row, column, and region.'**
  String get game52Description;

  /// No description provided for @game53Description.
  ///
  /// In en, this message translates to:
  /// **'Fill thermometers matching row/column counts.'**
  String get game53Description;

  /// No description provided for @game54Description.
  ///
  /// In en, this message translates to:
  /// **'6×6 binary grid puzzle with balance rules.'**
  String get game54Description;

  /// No description provided for @game55Description.
  ///
  /// In en, this message translates to:
  /// **'Fill heights so edge visibility clues match.'**
  String get game55Description;

  /// No description provided for @game56Description.
  ///
  /// In en, this message translates to:
  /// **'Fill digits satisfying inequality constraints.'**
  String get game56Description;

  /// No description provided for @game57Description.
  ///
  /// In en, this message translates to:
  /// **'Place consecutive numbers with diagonal adjacency.'**
  String get game57Description;

  /// No description provided for @game58Description.
  ///
  /// In en, this message translates to:
  /// **'Place consecutive numbers orthogonally adjacent.'**
  String get game58Description;

  /// No description provided for @game59Description.
  ///
  /// In en, this message translates to:
  /// **'Cage arithmetic with no digit repeats.'**
  String get game59Description;

  /// No description provided for @game60Description.
  ///
  /// In en, this message translates to:
  /// **'Fill regions 1–N, no same digit adjacent.'**
  String get game60Description;

  /// No description provided for @game61Description.
  ///
  /// In en, this message translates to:
  /// **'Create rotationally-symmetric regions around dots.'**
  String get game61Description;

  /// No description provided for @game62Description.
  ///
  /// In en, this message translates to:
  /// **'Color cells black/white; each color stays connected.'**
  String get game62Description;

  /// No description provided for @game63Description.
  ///
  /// In en, this message translates to:
  /// **'Find the hidden domino tiling of a number grid.'**
  String get game63Description;

  /// No description provided for @game64Description.
  ///
  /// In en, this message translates to:
  /// **'Draw a loop obeying white and black circle rules.'**
  String get game64Description;

  /// No description provided for @game65Description.
  ///
  /// In en, this message translates to:
  /// **'Shade cells so water flows; corner clues constrain shading.'**
  String get game65Description;

  /// No description provided for @game66Description.
  ///
  /// In en, this message translates to:
  /// **'Shade rectangular islands each containing one size number.'**
  String get game66Description;

  /// No description provided for @game67Description.
  ///
  /// In en, this message translates to:
  /// **'Place triangles forming white rectangles.'**
  String get game67Description;

  /// No description provided for @game68Description.
  ///
  /// In en, this message translates to:
  /// **'Drag polyomino blocks to fill lines on a 10×10 grid.'**
  String get game68Description;

  /// No description provided for @game69Description.
  ///
  /// In en, this message translates to:
  /// **'Arrange 7 pieces to fill a silhouette.'**
  String get game69Description;

  /// No description provided for @game70Description.
  ///
  /// In en, this message translates to:
  /// **'Pack all 12 pentominoes into a rectangle.'**
  String get game70Description;

  /// No description provided for @game71Description.
  ///
  /// In en, this message translates to:
  /// **'Pour liquid to sort each tube by color.'**
  String get game71Description;

  /// No description provided for @game72Description.
  ///
  /// In en, this message translates to:
  /// **'Sort 4-segment tubes of colored liquid.'**
  String get game72Description;

  /// No description provided for @game73Description.
  ///
  /// In en, this message translates to:
  /// **'Move balls to sort each tube by color.'**
  String get game73Description;

  /// No description provided for @game74Description.
  ///
  /// In en, this message translates to:
  /// **'Jump pegs to leave only one in the center.'**
  String get game74Description;

  /// No description provided for @game75Description.
  ///
  /// In en, this message translates to:
  /// **'Diamond board peg solitaire variant.'**
  String get game75Description;

  /// No description provided for @game76Description.
  ///
  /// In en, this message translates to:
  /// **'Slide cars to free the red car from the traffic jam.'**
  String get game76Description;

  /// No description provided for @game77Description.
  ///
  /// In en, this message translates to:
  /// **'Slide blocks to unblock the exit piece.'**
  String get game77Description;

  /// No description provided for @game78Description.
  ///
  /// In en, this message translates to:
  /// **'Slide cars out of a parking lot.'**
  String get game78Description;

  /// No description provided for @game79Description.
  ///
  /// In en, this message translates to:
  /// **'Rotate pieces so all shared edges match.'**
  String get game79Description;

  /// No description provided for @game80Description.
  ///
  /// In en, this message translates to:
  /// **'Place mirrors to direct laser beams to targets.'**
  String get game80Description;

  /// No description provided for @game81Description.
  ///
  /// In en, this message translates to:
  /// **'Deduce hidden mirrors from laser entry/exit points.'**
  String get game81Description;

  /// No description provided for @game82Description.
  ///
  /// In en, this message translates to:
  /// **'Remove numbers leaving unique rows/cols with target sums.'**
  String get game82Description;

  /// No description provided for @game83Description.
  ///
  /// In en, this message translates to:
  /// **'Sudoku with irregular jigsaw-shaped regions.'**
  String get game83Description;

  /// No description provided for @game84Description.
  ///
  /// In en, this message translates to:
  /// **'Sudoku where arrow digits sum to their circle.'**
  String get game84Description;

  /// No description provided for @game85Description.
  ///
  /// In en, this message translates to:
  /// **'Sudoku with cage sum constraints.'**
  String get game85Description;

  /// No description provided for @game86Description.
  ///
  /// In en, this message translates to:
  /// **'Place N queens so none attack each other.'**
  String get game86Description;

  /// No description provided for @game87Description.
  ///
  /// In en, this message translates to:
  /// **'Visit every square exactly once with a knight.'**
  String get game87Description;

  /// No description provided for @game88Description.
  ///
  /// In en, this message translates to:
  /// **'Color a map with 4 colors; no adjacent same color.'**
  String get game88Description;

  /// No description provided for @game89Description.
  ///
  /// In en, this message translates to:
  /// **'Trace all edges exactly once without lifting the pen.'**
  String get game89Description;

  /// No description provided for @game90Description.
  ///
  /// In en, this message translates to:
  /// **'Find 3 cards whose features are each all-same or all-different.'**
  String get game90Description;

  /// No description provided for @game91Description.
  ///
  /// In en, this message translates to:
  /// **'Use 4 numbers with arithmetic to make 24.'**
  String get game91Description;

  /// No description provided for @game92Description.
  ///
  /// In en, this message translates to:
  /// **'Combine 6 numbers to reach a 3-digit target.'**
  String get game92Description;

  /// No description provided for @game93Description.
  ///
  /// In en, this message translates to:
  /// **'Predict the next term in a number sequence.'**
  String get game93Description;

  /// No description provided for @game94Description.
  ///
  /// In en, this message translates to:
  /// **'Tap the item that does not belong.'**
  String get game94Description;

  /// No description provided for @game95Description.
  ///
  /// In en, this message translates to:
  /// **'Memorize and reproduce a dot-grid pattern.'**
  String get game95Description;

  /// No description provided for @game96Description.
  ///
  /// In en, this message translates to:
  /// **'Identify the correctly rotated shape.'**
  String get game96Description;

  /// No description provided for @game97Description.
  ///
  /// In en, this message translates to:
  /// **'Tap the font color, ignoring the word text.'**
  String get game97Description;

  /// No description provided for @game98Description.
  ///
  /// In en, this message translates to:
  /// **'Tap the flash as fast as possible.'**
  String get game98Description;

  /// No description provided for @game99Description.
  ///
  /// In en, this message translates to:
  /// **'Decode substitution cipher phrases.'**
  String get game99Description;

  /// No description provided for @game100Description.
  ///
  /// In en, this message translates to:
  /// **'Roll a ball through a maze by swiping.'**
  String get game100Description;

  /// No description provided for @commonScore.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get commonScore;

  /// No description provided for @commonBest.
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get commonBest;

  /// No description provided for @commonKeepPlaying.
  ///
  /// In en, this message translates to:
  /// **'Keep Playing'**
  String get commonKeepPlaying;

  /// No description provided for @commonNoMovesLeft.
  ///
  /// In en, this message translates to:
  /// **'No moves left'**
  String get commonNoMovesLeft;

  /// No description provided for @commonFinalScore.
  ///
  /// In en, this message translates to:
  /// **'Final score: {score}'**
  String commonFinalScore(Object score);

  /// No description provided for @commonBoardSize.
  ///
  /// In en, this message translates to:
  /// **'Board size'**
  String get commonBoardSize;

  /// No description provided for @commonDifficulty.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get commonDifficulty;

  /// No description provided for @commonEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get commonEasy;

  /// No description provided for @commonMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get commonMedium;

  /// No description provided for @commonHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get commonHard;

  /// No description provided for @commonTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get commonTime;

  /// No description provided for @commonMoves.
  ///
  /// In en, this message translates to:
  /// **'Moves'**
  String get commonMoves;

  /// No description provided for @commonLevel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get commonLevel;

  /// No description provided for @commonPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get commonPause;

  /// No description provided for @commonPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get commonPlay;

  /// No description provided for @commonStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get commonStart;

  /// No description provided for @commonGameOver.
  ///
  /// In en, this message translates to:
  /// **'Game over'**
  String get commonGameOver;

  /// No description provided for @commonYouWin.
  ///
  /// In en, this message translates to:
  /// **'You win!'**
  String get commonYouWin;

  /// No description provided for @commonDrawBoardFull.
  ///
  /// In en, this message translates to:
  /// **'Draw — the board is full'**
  String get commonDrawBoardFull;

  /// No description provided for @commonCellAt.
  ///
  /// In en, this message translates to:
  /// **'Row {row}, column {col}'**
  String commonCellAt(Object col, Object row);

  /// No description provided for @commonCellState.
  ///
  /// In en, this message translates to:
  /// **'{cell}, {state}'**
  String commonCellState(Object cell, Object state);

  /// No description provided for @commonEmpty.
  ///
  /// In en, this message translates to:
  /// **'empty'**
  String get commonEmpty;

  /// No description provided for @commonSolvedInTime.
  ///
  /// In en, this message translates to:
  /// **'Solved in {time}'**
  String commonSolvedInTime(Object time);

  /// No description provided for @commonSolvedInMoves.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Solved in {count} move} other{Solved in {count} moves}}'**
  String commonSolvedInMoves(num count);

  /// No description provided for @commonShowHint.
  ///
  /// In en, this message translates to:
  /// **'Show a hint'**
  String get commonShowHint;

  /// No description provided for @commonRetryPuzzle.
  ///
  /// In en, this message translates to:
  /// **'Retry this puzzle'**
  String get commonRetryPuzzle;

  /// No description provided for @commonErase.
  ///
  /// In en, this message translates to:
  /// **'Erase'**
  String get commonErase;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get commonYou;

  /// No description provided for @commonAi.
  ///
  /// In en, this message translates to:
  /// **'AI'**
  String get commonAi;

  /// No description provided for @commonAiDifficulty.
  ///
  /// In en, this message translates to:
  /// **'AI difficulty'**
  String get commonAiDifficulty;

  /// No description provided for @commonAiThinking.
  ///
  /// In en, this message translates to:
  /// **'The AI is thinking…'**
  String get commonAiThinking;

  /// No description provided for @commonTapNewGame.
  ///
  /// In en, this message translates to:
  /// **'Tap New Game to play again.'**
  String get commonTapNewGame;

  /// No description provided for @commonMistakes.
  ///
  /// In en, this message translates to:
  /// **'Mistakes'**
  String get commonMistakes;

  /// No description provided for @commonSolved.
  ///
  /// In en, this message translates to:
  /// **'Solved'**
  String get commonSolved;

  /// No description provided for @commonStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get commonStreak;

  /// No description provided for @commonLevelWithSize.
  ///
  /// In en, this message translates to:
  /// **'{level} · {rows}×{cols}'**
  String commonLevelWithSize(Object cols, Object level, Object rows);

  /// No description provided for @commonGridSize.
  ///
  /// In en, this message translates to:
  /// **'{size}×{size}'**
  String commonGridSize(Object size);

  /// No description provided for @commonGridSizeEasier.
  ///
  /// In en, this message translates to:
  /// **'{size}×{size} — easier'**
  String commonGridSizeEasier(Object size);

  /// No description provided for @commonGridSizeHarder.
  ///
  /// In en, this message translates to:
  /// **'{size}×{size} — harder'**
  String commonGridSizeHarder(Object size);

  /// No description provided for @g01Objective.
  ///
  /// In en, this message translates to:
  /// **'Merge tiles to create a tile worth 2048.'**
  String get g01Objective;

  /// No description provided for @g01Rule1.
  ///
  /// In en, this message translates to:
  /// **'Swipe (or use the arrow keys) to slide every tile in one direction.'**
  String get g01Rule1;

  /// No description provided for @g01Rule2.
  ///
  /// In en, this message translates to:
  /// **'Two tiles with the same number merge into one worth double.'**
  String get g01Rule2;

  /// No description provided for @g01Rule3.
  ///
  /// In en, this message translates to:
  /// **'A new 2 or 4 appears after every move that changes the board.'**
  String get g01Rule3;

  /// No description provided for @g01Rule4.
  ///
  /// In en, this message translates to:
  /// **'The game ends when the board is full and no merges remain.'**
  String get g01Rule4;

  /// No description provided for @g01Tip1.
  ///
  /// In en, this message translates to:
  /// **'Keep your largest tile in a corner and build a row toward it.'**
  String get g01Tip1;

  /// No description provided for @g01Tip2.
  ///
  /// In en, this message translates to:
  /// **'Avoid swiping in the direction that would move your biggest tile away.'**
  String get g01Tip2;

  /// No description provided for @g01Reached.
  ///
  /// In en, this message translates to:
  /// **'You reached {tile}!'**
  String g01Reached(Object tile);

  /// No description provided for @g01KeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going for a higher score.'**
  String get g01KeepGoing;

  /// No description provided for @g01Board.
  ///
  /// In en, this message translates to:
  /// **'{size}×{size} to {target}'**
  String g01Board(Object size, Object target);

  /// No description provided for @g01BoardHarder.
  ///
  /// In en, this message translates to:
  /// **'{size}×{size} to {target} — harder'**
  String g01BoardHarder(Object size, Object target);

  /// No description provided for @g01BoardRoomier.
  ///
  /// In en, this message translates to:
  /// **'{size}×{size} to {target} — roomier'**
  String g01BoardRoomier(Object size, Object target);

  /// No description provided for @g01Footer.
  ///
  /// In en, this message translates to:
  /// **'Swipe to move the tiles.'**
  String get g01Footer;

  /// No description provided for @g02Objective.
  ///
  /// In en, this message translates to:
  /// **'Fill every empty cell so each row, column and 3×3 box contains the digits 1 to 9 exactly once.'**
  String get g02Objective;

  /// No description provided for @g02Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a cell to select it, then tap a digit to fill it in.'**
  String get g02Rule1;

  /// No description provided for @g02Rule2.
  ///
  /// In en, this message translates to:
  /// **'Tap the same digit again — or use the erase key — to clear a cell.'**
  String get g02Rule2;

  /// No description provided for @g02Rule3.
  ///
  /// In en, this message translates to:
  /// **'The starting clues are shown in bold and cannot be changed.'**
  String get g02Rule3;

  /// No description provided for @g02Rule4.
  ///
  /// In en, this message translates to:
  /// **'Duplicated digits are highlighted so mistakes are easy to spot.'**
  String get g02Rule4;

  /// No description provided for @g02Tip1.
  ///
  /// In en, this message translates to:
  /// **'Look for rows, columns or boxes that already have eight digits.'**
  String get g02Tip1;

  /// No description provided for @g02Tip2.
  ///
  /// In en, this message translates to:
  /// **'Use a hint if you get stuck — it fills one cell correctly.'**
  String get g02Tip2;

  /// No description provided for @g02RevealCell.
  ///
  /// In en, this message translates to:
  /// **'Reveal one cell'**
  String get g02RevealCell;

  /// No description provided for @g02CellsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String g02CellsLeft(Object count);

  /// No description provided for @g02HintsUsed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} hint used — solve without hints to set a record.} other{{count} hints used — solve without hints to set a record.}}'**
  String g02HintsUsed(num count);

  /// No description provided for @g03Objective.
  ///
  /// In en, this message translates to:
  /// **'Reveal every square that does not hide a mine.'**
  String get g03Objective;

  /// No description provided for @g03Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a square to reveal it. The first tap is always safe.'**
  String get g03Rule1;

  /// No description provided for @g03Rule2.
  ///
  /// In en, this message translates to:
  /// **'A number tells you how many mines touch that square.'**
  String get g03Rule2;

  /// No description provided for @g03Rule3.
  ///
  /// In en, this message translates to:
  /// **'Long-press a square to flag a suspected mine.'**
  String get g03Rule3;

  /// No description provided for @g03Rule4.
  ///
  /// In en, this message translates to:
  /// **'Tap a revealed number with all its mines flagged to clear the rest.'**
  String get g03Rule4;

  /// No description provided for @g03Rule5.
  ///
  /// In en, this message translates to:
  /// **'Reveal a mine and the round ends.'**
  String get g03Rule5;

  /// No description provided for @g03Tip1.
  ///
  /// In en, this message translates to:
  /// **'Start in the middle — the opening tap always clears a whole region.'**
  String get g03Tip1;

  /// No description provided for @g03Tip2.
  ///
  /// In en, this message translates to:
  /// **'A \"1\" touching exactly one hidden square means that square is a mine.'**
  String get g03Tip2;

  /// No description provided for @g03ClearedIn.
  ///
  /// In en, this message translates to:
  /// **'Cleared in {time}'**
  String g03ClearedIn(Object time);

  /// No description provided for @g03HitMine.
  ///
  /// In en, this message translates to:
  /// **'You hit a mine'**
  String get g03HitMine;

  /// No description provided for @g03MinesShown.
  ///
  /// In en, this message translates to:
  /// **'The remaining mines are shown in red.'**
  String get g03MinesShown;

  /// No description provided for @g03Mines.
  ///
  /// In en, this message translates to:
  /// **'Mines'**
  String get g03Mines;

  /// No description provided for @g03Reveal.
  ///
  /// In en, this message translates to:
  /// **'Reveal'**
  String get g03Reveal;

  /// No description provided for @g03Flag.
  ///
  /// In en, this message translates to:
  /// **'Flag'**
  String get g03Flag;

  /// No description provided for @g03Flagged.
  ///
  /// In en, this message translates to:
  /// **'flagged'**
  String get g03Flagged;

  /// No description provided for @g03Hidden.
  ///
  /// In en, this message translates to:
  /// **'hidden'**
  String get g03Hidden;

  /// No description provided for @g03Mine.
  ///
  /// In en, this message translates to:
  /// **'mine'**
  String get g03Mine;

  /// No description provided for @g04Objective.
  ///
  /// In en, this message translates to:
  /// **'Eat as much food as you can without crashing.'**
  String get g04Objective;

  /// No description provided for @g04Rule1.
  ///
  /// In en, this message translates to:
  /// **'Swipe, or use the arrow keys, to steer the snake.'**
  String get g04Rule1;

  /// No description provided for @g04Rule2.
  ///
  /// In en, this message translates to:
  /// **'Each piece of food scores 10 points and makes the snake longer.'**
  String get g04Rule2;

  /// No description provided for @g04Rule3.
  ///
  /// In en, this message translates to:
  /// **'The snake speeds up as it grows.'**
  String get g04Rule3;

  /// No description provided for @g04Rule4.
  ///
  /// In en, this message translates to:
  /// **'Hitting a wall or your own body ends the run.'**
  String get g04Rule4;

  /// No description provided for @g04Tip1.
  ///
  /// In en, this message translates to:
  /// **'You can safely follow your own tail — it moves out of the way.'**
  String get g04Tip1;

  /// No description provided for @g04Tip2.
  ///
  /// In en, this message translates to:
  /// **'Keep to the edges early on and leave the middle open.'**
  String get g04Tip2;

  /// No description provided for @g04Perfect.
  ///
  /// In en, this message translates to:
  /// **'Perfect run — you filled the board!'**
  String get g04Perfect;

  /// No description provided for @g04LengthScore.
  ///
  /// In en, this message translates to:
  /// **'Length {length} · Score {score}'**
  String g04LengthScore(Object length, Object score);

  /// No description provided for @g04Length.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get g04Length;

  /// No description provided for @g04FooterRunning.
  ///
  /// In en, this message translates to:
  /// **'Swipe to steer.'**
  String get g04FooterRunning;

  /// No description provided for @g04FooterIdle.
  ///
  /// In en, this message translates to:
  /// **'Swipe or press play to begin.'**
  String get g04FooterIdle;

  /// No description provided for @g05Objective.
  ///
  /// In en, this message translates to:
  /// **'Clear as many lines as you can before the stack reaches the top.'**
  String get g05Objective;

  /// No description provided for @g05Rule1.
  ///
  /// In en, this message translates to:
  /// **'Swipe left or right to move the falling piece; tap to rotate it.'**
  String get g05Rule1;

  /// No description provided for @g05Rule2.
  ///
  /// In en, this message translates to:
  /// **'Swipe down to drop the piece instantly.'**
  String get g05Rule2;

  /// No description provided for @g05Rule3.
  ///
  /// In en, this message translates to:
  /// **'Fill an entire row to clear it and score.'**
  String get g05Rule3;

  /// No description provided for @g05Rule4.
  ///
  /// In en, this message translates to:
  /// **'Clearing several rows at once scores much more.'**
  String get g05Rule4;

  /// No description provided for @g05Rule5.
  ///
  /// In en, this message translates to:
  /// **'Every ten lines raises the level and the pieces fall faster.'**
  String get g05Rule5;

  /// No description provided for @g05Tip1.
  ///
  /// In en, this message translates to:
  /// **'The faint outline shows where the piece will land.'**
  String get g05Tip1;

  /// No description provided for @g05Tip2.
  ///
  /// In en, this message translates to:
  /// **'Hold a piece you cannot place yet and bring it back later.'**
  String get g05Tip2;

  /// No description provided for @g05Tip3.
  ///
  /// In en, this message translates to:
  /// **'Keep one column open for a long piece to score a four-line clear.'**
  String get g05Tip3;

  /// No description provided for @g05Lines.
  ///
  /// In en, this message translates to:
  /// **'Lines'**
  String get g05Lines;

  /// No description provided for @g05ToppedOut.
  ///
  /// In en, this message translates to:
  /// **'Stack topped out'**
  String get g05ToppedOut;

  /// No description provided for @g05LinesLevel.
  ///
  /// In en, this message translates to:
  /// **'Lines: {lines} · Level: {level}'**
  String g05LinesLevel(Object level, Object lines);

  /// No description provided for @g05FieldRunning.
  ///
  /// In en, this message translates to:
  /// **'Playing field. Tap to rotate; swipe to move or drop.'**
  String get g05FieldRunning;

  /// No description provided for @g05FieldIdle.
  ///
  /// In en, this message translates to:
  /// **'Playing field. Tap to start.'**
  String get g05FieldIdle;

  /// No description provided for @g05Hold.
  ///
  /// In en, this message translates to:
  /// **'Hold'**
  String get g05Hold;

  /// No description provided for @g05Next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get g05Next;

  /// No description provided for @g05SlotEmpty.
  ///
  /// In en, this message translates to:
  /// **'{slot}: empty'**
  String g05SlotEmpty(Object slot);

  /// No description provided for @g05SlotPiece.
  ///
  /// In en, this message translates to:
  /// **'{slot}: {piece} piece'**
  String g05SlotPiece(Object piece, Object slot);

  /// No description provided for @g05MoveLeft.
  ///
  /// In en, this message translates to:
  /// **'Move left'**
  String get g05MoveLeft;

  /// No description provided for @g05Rotate.
  ///
  /// In en, this message translates to:
  /// **'Rotate'**
  String get g05Rotate;

  /// No description provided for @g05HardDrop.
  ///
  /// In en, this message translates to:
  /// **'Hard drop'**
  String get g05HardDrop;

  /// No description provided for @g05MoveRight.
  ///
  /// In en, this message translates to:
  /// **'Move right'**
  String get g05MoveRight;

  /// No description provided for @g06Objective.
  ///
  /// In en, this message translates to:
  /// **'Slide the tiles until they read 1 to 15, with the gap last.'**
  String get g06Objective;

  /// No description provided for @g06Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap any tile in the same row or column as the empty space.'**
  String get g06Rule1;

  /// No description provided for @g06Rule2.
  ///
  /// In en, this message translates to:
  /// **'The whole row or column between the tile and the gap slides at once.'**
  String get g06Rule2;

  /// No description provided for @g06Rule3.
  ///
  /// In en, this message translates to:
  /// **'Tiles already in the right place are highlighted.'**
  String get g06Rule3;

  /// No description provided for @g06Tip1.
  ///
  /// In en, this message translates to:
  /// **'Solve the top row first, then the left column, and work inward.'**
  String get g06Tip1;

  /// No description provided for @g06Tip2.
  ///
  /// In en, this message translates to:
  /// **'Every board dealt is guaranteed solvable.'**
  String get g06Tip2;

  /// No description provided for @g06Placed.
  ///
  /// In en, this message translates to:
  /// **'Placed'**
  String get g06Placed;

  /// No description provided for @g06Footer.
  ///
  /// In en, this message translates to:
  /// **'Tap a raised tile to slide it.'**
  String get g06Footer;

  /// No description provided for @g06Tile.
  ///
  /// In en, this message translates to:
  /// **'Tile {value}, row {row}, column {col}'**
  String g06Tile(Object col, Object row, Object value);

  /// No description provided for @g06TileMovable.
  ///
  /// In en, this message translates to:
  /// **'Tile {value}, row {row}, column {col}, can move'**
  String g06TileMovable(Object col, Object row, Object value);

  /// No description provided for @g07Objective.
  ///
  /// In en, this message translates to:
  /// **'Line up four of your discs in a row before the AI does.'**
  String get g07Objective;

  /// No description provided for @g07Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a column to drop a disc into it.'**
  String get g07Rule1;

  /// No description provided for @g07Rule2.
  ///
  /// In en, this message translates to:
  /// **'Discs stack from the bottom up.'**
  String get g07Rule2;

  /// No description provided for @g07Rule3.
  ///
  /// In en, this message translates to:
  /// **'Four in a row wins — across, down, or diagonally.'**
  String get g07Rule3;

  /// No description provided for @g07Rule4.
  ///
  /// In en, this message translates to:
  /// **'The board filling up with no line is a draw.'**
  String get g07Rule4;

  /// No description provided for @g07Tip1.
  ///
  /// In en, this message translates to:
  /// **'The centre column takes part in the most winning lines.'**
  String get g07Tip1;

  /// No description provided for @g07Tip2.
  ///
  /// In en, this message translates to:
  /// **'Watch for a move that gives you two threats at once.'**
  String get g07Tip2;

  /// No description provided for @g07FourInRow.
  ///
  /// In en, this message translates to:
  /// **'Four in a row.'**
  String get g07FourInRow;

  /// No description provided for @g07AiWins.
  ///
  /// In en, this message translates to:
  /// **'The AI wins'**
  String get g07AiWins;

  /// No description provided for @g07TryCentre.
  ///
  /// In en, this message translates to:
  /// **'Try the centre column next time.'**
  String get g07TryCentre;

  /// No description provided for @g07YourTurn.
  ///
  /// In en, this message translates to:
  /// **'Your turn — tap a column to drop a disc.'**
  String get g07YourTurn;

  /// No description provided for @g07ColumnDrop.
  ///
  /// In en, this message translates to:
  /// **'Column {col}, tap to drop'**
  String g07ColumnDrop(Object col);

  /// No description provided for @g07ColumnFull.
  ///
  /// In en, this message translates to:
  /// **'Column {col}, full'**
  String g07ColumnFull(Object col);

  /// No description provided for @g08Objective.
  ///
  /// In en, this message translates to:
  /// **'Fill the squares that make up the hidden picture.'**
  String get g08Objective;

  /// No description provided for @g08Rule1.
  ///
  /// In en, this message translates to:
  /// **'Numbers beside a row or column list the runs of filled squares in order.'**
  String get g08Rule1;

  /// No description provided for @g08Rule2.
  ///
  /// In en, this message translates to:
  /// **'A clue of \"3 1\" means three filled, at least one gap, then one filled.'**
  String get g08Rule2;

  /// No description provided for @g08Rule3.
  ///
  /// In en, this message translates to:
  /// **'Tap a square to fill it; tap again to clear it.'**
  String get g08Rule3;

  /// No description provided for @g08Rule4.
  ///
  /// In en, this message translates to:
  /// **'Use the cross mode to note squares you know are empty.'**
  String get g08Rule4;

  /// No description provided for @g08Rule5.
  ///
  /// In en, this message translates to:
  /// **'A clue turns faint once the line matches it.'**
  String get g08Rule5;

  /// No description provided for @g08Tip1.
  ///
  /// In en, this message translates to:
  /// **'Start with the longest clues — they have the fewest possible positions.'**
  String get g08Tip1;

  /// No description provided for @g08Tip2.
  ///
  /// In en, this message translates to:
  /// **'Every puzzle can be solved by deduction; you never need to guess.'**
  String get g08Tip2;

  /// No description provided for @g08ClearMarks.
  ///
  /// In en, this message translates to:
  /// **'Clear marks'**
  String get g08ClearMarks;

  /// No description provided for @g08Left.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get g08Left;

  /// No description provided for @g08Complete.
  ///
  /// In en, this message translates to:
  /// **'Picture complete!'**
  String get g08Complete;

  /// No description provided for @g08NoMistakes.
  ///
  /// In en, this message translates to:
  /// **'Solved without a single mistake.'**
  String get g08NoMistakes;

  /// No description provided for @g08MistakesAlongTheWay.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} mistake along the way.} other{{count} mistakes along the way.}}'**
  String g08MistakesAlongTheWay(num count);

  /// No description provided for @g08Fill.
  ///
  /// In en, this message translates to:
  /// **'Fill'**
  String get g08Fill;

  /// No description provided for @g08Cross.
  ///
  /// In en, this message translates to:
  /// **'Cross'**
  String get g08Cross;

  /// No description provided for @g08Filled.
  ///
  /// In en, this message translates to:
  /// **'filled'**
  String get g08Filled;

  /// No description provided for @g08Crossed.
  ///
  /// In en, this message translates to:
  /// **'crossed out'**
  String get g08Crossed;

  /// No description provided for @g09Objective.
  ///
  /// In en, this message translates to:
  /// **'Guess the hidden five-letter word within six tries.'**
  String get g09Objective;

  /// No description provided for @g09Rule1.
  ///
  /// In en, this message translates to:
  /// **'Type a five-letter word and press Enter to submit it.'**
  String get g09Rule1;

  /// No description provided for @g09Rule2.
  ///
  /// In en, this message translates to:
  /// **'A green tile means the letter is correct and in the right place.'**
  String get g09Rule2;

  /// No description provided for @g09Rule3.
  ///
  /// In en, this message translates to:
  /// **'A yellow tile means the letter is in the word but somewhere else.'**
  String get g09Rule3;

  /// No description provided for @g09Rule4.
  ///
  /// In en, this message translates to:
  /// **'A grey tile means the letter is not in the word at all.'**
  String get g09Rule4;

  /// No description provided for @g09Rule5.
  ///
  /// In en, this message translates to:
  /// **'The keyboard colours in as you learn what each letter does.'**
  String get g09Rule5;

  /// No description provided for @g09Rule6.
  ///
  /// In en, this message translates to:
  /// **'Hard mode (the flame, before your first guess): every hint you have been shown must be used — green letters stay put, yellow letters must appear.'**
  String get g09Rule6;

  /// No description provided for @g09Tip1.
  ///
  /// In en, this message translates to:
  /// **'Open with a word rich in vowels and common consonants.'**
  String get g09Tip1;

  /// No description provided for @g09Tip2.
  ///
  /// In en, this message translates to:
  /// **'A repeated letter only shows as many marks as the answer contains.'**
  String get g09Tip2;

  /// No description provided for @g09HardOn.
  ///
  /// In en, this message translates to:
  /// **'Hard mode: revealed hints must be used'**
  String get g09HardOn;

  /// No description provided for @g09HardOff.
  ///
  /// In en, this message translates to:
  /// **'Hard mode off'**
  String get g09HardOff;

  /// No description provided for @g09TooShort.
  ///
  /// In en, this message translates to:
  /// **'Not enough letters'**
  String get g09TooShort;

  /// No description provided for @g09NotAWord.
  ///
  /// In en, this message translates to:
  /// **'Not in word list'**
  String get g09NotAWord;

  /// No description provided for @g09RoundOver.
  ///
  /// In en, this message translates to:
  /// **'The round is over'**
  String get g09RoundOver;

  /// No description provided for @g09UseHints.
  ///
  /// In en, this message translates to:
  /// **'Use the hints'**
  String get g09UseHints;

  /// No description provided for @g09MustPlace.
  ///
  /// In en, this message translates to:
  /// **'Letter {position} must be {letter}.'**
  String g09MustPlace(Object letter, Object position);

  /// No description provided for @g09MustContain.
  ///
  /// In en, this message translates to:
  /// **'The guess must contain {letter}.'**
  String g09MustContain(Object letter);

  /// No description provided for @g09SolvedIn.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Solved in {count} try} other{Solved in {count} tries}}'**
  String g09SolvedIn(num count);

  /// No description provided for @g09StreakValue.
  ///
  /// In en, this message translates to:
  /// **'Streak: {count}'**
  String g09StreakValue(Object count);

  /// No description provided for @g09NextWord.
  ///
  /// In en, this message translates to:
  /// **'Next Word'**
  String get g09NextWord;

  /// No description provided for @g09WordWas.
  ///
  /// In en, this message translates to:
  /// **'The word was {word}'**
  String g09WordWas(Object word);

  /// No description provided for @g09StreakReset.
  ///
  /// In en, this message translates to:
  /// **'Your streak has reset.'**
  String get g09StreakReset;

  /// No description provided for @g09TryAnother.
  ///
  /// In en, this message translates to:
  /// **'Try Another'**
  String get g09TryAnother;

  /// No description provided for @g09HardModeOnTooltip.
  ///
  /// In en, this message translates to:
  /// **'Hard mode is on'**
  String get g09HardModeOnTooltip;

  /// No description provided for @g09HardModeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Hard mode (before your first guess)'**
  String get g09HardModeTooltip;

  /// No description provided for @g09Tries.
  ///
  /// In en, this message translates to:
  /// **'Tries'**
  String get g09Tries;

  /// No description provided for @g09Correct.
  ///
  /// In en, this message translates to:
  /// **'correct'**
  String get g09Correct;

  /// No description provided for @g09WrongPlace.
  ///
  /// In en, this message translates to:
  /// **'wrong place'**
  String get g09WrongPlace;

  /// No description provided for @g09NotInWord.
  ///
  /// In en, this message translates to:
  /// **'not in word'**
  String get g09NotInWord;

  /// No description provided for @g09NotSubmitted.
  ///
  /// In en, this message translates to:
  /// **'not submitted'**
  String get g09NotSubmitted;

  /// No description provided for @g09Enter.
  ///
  /// In en, this message translates to:
  /// **'ENTER'**
  String get g09Enter;

  /// No description provided for @g10Objective.
  ///
  /// In en, this message translates to:
  /// **'Turn every light off.'**
  String get g10Objective;

  /// No description provided for @g10Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tapping a light toggles it and the four lights next to it.'**
  String get g10Rule1;

  /// No description provided for @g10Rule2.
  ///
  /// In en, this message translates to:
  /// **'Diagonal neighbours are not affected.'**
  String get g10Rule2;

  /// No description provided for @g10Rule3.
  ///
  /// In en, this message translates to:
  /// **'Pressing the same light twice undoes itself.'**
  String get g10Rule3;

  /// No description provided for @g10Rule4.
  ///
  /// In en, this message translates to:
  /// **'Every puzzle dealt can be solved.'**
  String get g10Rule4;

  /// No description provided for @g10Tip1.
  ///
  /// In en, this message translates to:
  /// **'Work down the board: clear the top row, then use the row beneath it.'**
  String get g10Tip1;

  /// No description provided for @g10Tip2.
  ///
  /// In en, this message translates to:
  /// **'Order does not matter — only which lights you press, and how often.'**
  String get g10Tip2;

  /// No description provided for @g10Lit.
  ///
  /// In en, this message translates to:
  /// **'Lit'**
  String get g10Lit;

  /// No description provided for @g10AllOut.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{All lights out in {count} move} other{All lights out in {count} moves}}'**
  String g10AllOut(num count);

  /// No description provided for @g10Footer.
  ///
  /// In en, this message translates to:
  /// **'Tap a light to toggle it and its neighbours.'**
  String get g10Footer;

  /// No description provided for @g10On.
  ///
  /// In en, this message translates to:
  /// **'on'**
  String get g10On;

  /// No description provided for @g10Off.
  ///
  /// In en, this message translates to:
  /// **'off'**
  String get g10Off;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'id',
    'it',
    'pt',
    'ru',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
