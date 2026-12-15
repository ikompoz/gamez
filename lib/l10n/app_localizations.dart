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
