import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_af.dart';
import 'app_localizations_am.dart';
import 'app_localizations_ar.dart';
import 'app_localizations_be.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_ca.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_et.dart';
import 'app_localizations_eu.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_gl.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_hy.dart';
import 'app_localizations_id.dart';
import 'app_localizations_is.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ka.dart';
import 'app_localizations_kk.dart';
import 'app_localizations_km.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ky.dart';
import 'app_localizations_lo.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_lv.dart';
import 'app_localizations_mk.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mn.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_my.dart';
import 'app_localizations_ne.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_no.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_rm.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_si.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sq.dart';
import 'app_localizations_sr.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_sw.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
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
    Locale('en'),
    Locale('af'),
    Locale('am'),
    Locale('ar'),
    Locale('be'),
    Locale('bg'),
    Locale('bn'),
    Locale('ca'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('es'),
    Locale('et'),
    Locale('eu'),
    Locale('fa'),
    Locale('fi'),
    Locale('fil'),
    Locale('fr'),
    Locale('gl'),
    Locale('gu'),
    Locale('he'),
    Locale('hi'),
    Locale('hr'),
    Locale('hu'),
    Locale('hy'),
    Locale('id'),
    Locale('is'),
    Locale('it'),
    Locale('ja'),
    Locale('ka'),
    Locale('kk'),
    Locale('km'),
    Locale('kn'),
    Locale('ko'),
    Locale('ky'),
    Locale('lo'),
    Locale('lt'),
    Locale('lv'),
    Locale('mk'),
    Locale('ml'),
    Locale('mn'),
    Locale('mr'),
    Locale('ms'),
    Locale('my'),
    Locale('ne'),
    Locale('nl'),
    Locale('no'),
    Locale('pa'),
    Locale('pl'),
    Locale('pt'),
    Locale('rm'),
    Locale('ro'),
    Locale('ru'),
    Locale('si'),
    Locale('sk'),
    Locale('sl'),
    Locale('sq'),
    Locale('sr'),
    Locale('sv'),
    Locale('sw'),
    Locale('ta'),
    Locale('te'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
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
  /// **'Falling Blocks'**
  String get game05Name;

  /// No description provided for @game06Name.
  ///
  /// In en, this message translates to:
  /// **'15 Puzzle'**
  String get game06Name;

  /// No description provided for @game07Name.
  ///
  /// In en, this message translates to:
  /// **'Four in a Row'**
  String get game07Name;

  /// No description provided for @game08Name.
  ///
  /// In en, this message translates to:
  /// **'Nonogram'**
  String get game08Name;

  /// No description provided for @game09Name.
  ///
  /// In en, this message translates to:
  /// **'Word Guess'**
  String get game09Name;

  /// No description provided for @game10Name.
  ///
  /// In en, this message translates to:
  /// **'Lights Out'**
  String get game10Name;

  /// No description provided for @game11Name.
  ///
  /// In en, this message translates to:
  /// **'Code Breaker'**
  String get game11Name;

  /// No description provided for @game12Name.
  ///
  /// In en, this message translates to:
  /// **'Flood Fill'**
  String get game12Name;

  /// No description provided for @game13Name.
  ///
  /// In en, this message translates to:
  /// **'Color Flows'**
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
  /// **'Color Echo'**
  String get game16Name;

  /// No description provided for @game17Name.
  ///
  /// In en, this message translates to:
  /// **'Memory Match'**
  String get game17Name;

  /// No description provided for @game18Name.
  ///
  /// In en, this message translates to:
  /// **'Sea Battle'**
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
  /// **'Nonogram Slices'**
  String get game29Name;

  /// No description provided for @game30Name.
  ///
  /// In en, this message translates to:
  /// **'Math Cages'**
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
  /// **'Diamond Pegs'**
  String get game75Name;

  /// No description provided for @game76Name.
  ///
  /// In en, this message translates to:
  /// **'Traffic Jam'**
  String get game76Name;

  /// No description provided for @game77Name.
  ///
  /// In en, this message translates to:
  /// **'Block Escape'**
  String get game77Name;

  /// No description provided for @game78Name.
  ///
  /// In en, this message translates to:
  /// **'Parking Chaos'**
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
  String commonCellAt(Object row, Object col);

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
  String commonLevelWithSize(Object level, Object rows, Object cols);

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
  String g05LinesLevel(Object lines, Object level);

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
  String g05SlotPiece(Object slot, Object piece);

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
  String g06Tile(Object value, Object row, Object col);

  /// No description provided for @g06TileMovable.
  ///
  /// In en, this message translates to:
  /// **'Tile {value}, row {row}, column {col}, can move'**
  String g06TileMovable(Object value, Object row, Object col);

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
  String g09MustPlace(Object position, Object letter);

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

  /// No description provided for @commonColorBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get commonColorBlue;

  /// No description provided for @commonColorYellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get commonColorYellow;

  /// No description provided for @commonColorGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get commonColorGreen;

  /// No description provided for @commonColorRed.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get commonColorRed;

  /// No description provided for @commonColorPurple.
  ///
  /// In en, this message translates to:
  /// **'Purple'**
  String get commonColorPurple;

  /// No description provided for @commonColorCyan.
  ///
  /// In en, this message translates to:
  /// **'Cyan'**
  String get commonColorCyan;

  /// No description provided for @commonColorPink.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get commonColorPink;

  /// No description provided for @commonColorOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get commonColorOrange;

  /// No description provided for @commonColorLime.
  ///
  /// In en, this message translates to:
  /// **'Lime'**
  String get commonColorLime;

  /// No description provided for @commonColorNavy.
  ///
  /// In en, this message translates to:
  /// **'Navy'**
  String get commonColorNavy;

  /// No description provided for @commonNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get commonNormal;

  /// No description provided for @commonUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get commonUndo;

  /// No description provided for @commonRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get commonRestart;

  /// No description provided for @commonNewPuzzle.
  ///
  /// In en, this message translates to:
  /// **'New Puzzle'**
  String get commonNewPuzzle;

  /// No description provided for @commonNextPuzzle.
  ///
  /// In en, this message translates to:
  /// **'Next Puzzle'**
  String get commonNextPuzzle;

  /// No description provided for @commonNextLevel.
  ///
  /// In en, this message translates to:
  /// **'Next Level'**
  String get commonNextLevel;

  /// No description provided for @commonPlayAgain.
  ///
  /// In en, this message translates to:
  /// **'Play Again'**
  String get commonPlayAgain;

  /// No description provided for @commonChooseLevel.
  ///
  /// In en, this message translates to:
  /// **'Choose level'**
  String get commonChooseLevel;

  /// No description provided for @commonPairs.
  ///
  /// In en, this message translates to:
  /// **'Pairs'**
  String get commonPairs;

  /// No description provided for @commonFound.
  ///
  /// In en, this message translates to:
  /// **'Found'**
  String get commonFound;

  /// No description provided for @commonWins.
  ///
  /// In en, this message translates to:
  /// **'Wins'**
  String get commonWins;

  /// No description provided for @commonBestTime.
  ///
  /// In en, this message translates to:
  /// **'Best time: {time}'**
  String commonBestTime(Object time);

  /// No description provided for @commonOutOfMoves.
  ///
  /// In en, this message translates to:
  /// **'Out of moves'**
  String get commonOutOfMoves;

  /// No description provided for @commonDirUp.
  ///
  /// In en, this message translates to:
  /// **'up'**
  String get commonDirUp;

  /// No description provided for @commonDirDown.
  ///
  /// In en, this message translates to:
  /// **'down'**
  String get commonDirDown;

  /// No description provided for @commonDirLeft.
  ///
  /// In en, this message translates to:
  /// **'left'**
  String get commonDirLeft;

  /// No description provided for @commonDirRight.
  ///
  /// In en, this message translates to:
  /// **'right'**
  String get commonDirRight;

  /// No description provided for @g11Objective.
  ///
  /// In en, this message translates to:
  /// **'Work out the hidden four-colour code within ten guesses.'**
  String get g11Objective;

  /// No description provided for @g11Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a slot to select it, then tap a colour to place it.'**
  String get g11Rule1;

  /// No description provided for @g11Rule2.
  ///
  /// In en, this message translates to:
  /// **'Submit once all four slots are filled.'**
  String get g11Rule2;

  /// No description provided for @g11Rule3.
  ///
  /// In en, this message translates to:
  /// **'A filled peg means a colour is right and in the right place.'**
  String get g11Rule3;

  /// No description provided for @g11Rule4.
  ///
  /// In en, this message translates to:
  /// **'A hollow peg means a colour is right but in the wrong place.'**
  String get g11Rule4;

  /// No description provided for @g11Rule5.
  ///
  /// In en, this message translates to:
  /// **'Peg positions do not tell you which slot they refer to.'**
  String get g11Rule5;

  /// No description provided for @g11Tip1.
  ///
  /// In en, this message translates to:
  /// **'Start by testing which colours appear at all, then place them.'**
  String get g11Tip1;

  /// No description provided for @g11Tip2.
  ///
  /// In en, this message translates to:
  /// **'A hint fills in a guess that fits everything you already know.'**
  String get g11Tip2;

  /// No description provided for @g11LevelOption.
  ///
  /// In en, this message translates to:
  /// **'{level} · {colors} colours'**
  String g11LevelOption(Object level, Object colors);

  /// No description provided for @g11SuggestGuess.
  ///
  /// In en, this message translates to:
  /// **'Suggest a guess'**
  String get g11SuggestGuess;

  /// No description provided for @g11Tries.
  ///
  /// In en, this message translates to:
  /// **'Tries'**
  String get g11Tries;

  /// No description provided for @g11Cracked.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Cracked in {count} guess} other{Cracked in {count} guesses}}'**
  String g11Cracked(num count);

  /// No description provided for @g11OutOfGuesses.
  ///
  /// In en, this message translates to:
  /// **'Out of guesses'**
  String get g11OutOfGuesses;

  /// No description provided for @g11CodeWas.
  ///
  /// In en, this message translates to:
  /// **'The code was {code}.'**
  String g11CodeWas(Object code);

  /// No description provided for @g11EmptySlot.
  ///
  /// In en, this message translates to:
  /// **'Empty slot'**
  String get g11EmptySlot;

  /// No description provided for @g11FilledSlot.
  ///
  /// In en, this message translates to:
  /// **'Filled slot'**
  String get g11FilledSlot;

  /// No description provided for @g11Feedback.
  ///
  /// In en, this message translates to:
  /// **'{exact} exact, {misplaced} misplaced'**
  String g11Feedback(Object exact, Object misplaced);

  /// No description provided for @g11Submit.
  ///
  /// In en, this message translates to:
  /// **'Submit guess'**
  String get g11Submit;

  /// No description provided for @g12Objective.
  ///
  /// In en, this message translates to:
  /// **'Flood the entire board with a single colour before you run out of moves.'**
  String get g12Objective;

  /// No description provided for @g12Rule1.
  ///
  /// In en, this message translates to:
  /// **'Your region starts at the top-left corner.'**
  String get g12Rule1;

  /// No description provided for @g12Rule2.
  ///
  /// In en, this message translates to:
  /// **'Pick a colour to repaint your whole region.'**
  String get g12Rule2;

  /// No description provided for @g12Rule3.
  ///
  /// In en, this message translates to:
  /// **'Any touching cells of that colour join your region.'**
  String get g12Rule3;

  /// No description provided for @g12Rule4.
  ///
  /// In en, this message translates to:
  /// **'Cells only connect up, down, left and right — never diagonally.'**
  String get g12Rule4;

  /// No description provided for @g12Tip1.
  ///
  /// In en, this message translates to:
  /// **'Each swatch shows how many cells it would win you.'**
  String get g12Tip1;

  /// No description provided for @g12Tip2.
  ///
  /// In en, this message translates to:
  /// **'The biggest immediate gain is not always the best long-term move.'**
  String get g12Tip2;

  /// No description provided for @g12PlayBestMove.
  ///
  /// In en, this message translates to:
  /// **'Play the best move'**
  String get g12PlayBestMove;

  /// No description provided for @g12Claimed.
  ///
  /// In en, this message translates to:
  /// **'Claimed'**
  String get g12Claimed;

  /// No description provided for @g12Flooded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Flooded in {count} move} other{Flooded in {count} moves}}'**
  String g12Flooded(num count);

  /// No description provided for @g12ToSpare.
  ///
  /// In en, this message translates to:
  /// **'{count} to spare.'**
  String g12ToSpare(Object count);

  /// No description provided for @g12ClaimedPercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}% claimed.'**
  String g12ClaimedPercent(Object percent);

  /// No description provided for @g12CurrentColour.
  ///
  /// In en, this message translates to:
  /// **'Current colour'**
  String get g12CurrentColour;

  /// No description provided for @g12Gains.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Gains {count} cell} other{Gains {count} cells}}'**
  String g12Gains(num count);

  /// No description provided for @g13Objective.
  ///
  /// In en, this message translates to:
  /// **'Connect each pair of matching dots and fill every square.'**
  String get g13Objective;

  /// No description provided for @g13Rule1.
  ///
  /// In en, this message translates to:
  /// **'Drag from one dot to its partner to draw a pipe.'**
  String get g13Rule1;

  /// No description provided for @g13Rule2.
  ///
  /// In en, this message translates to:
  /// **'Pipes may not cross — drawing over another pipe cuts it short.'**
  String get g13Rule2;

  /// No description provided for @g13Rule3.
  ///
  /// In en, this message translates to:
  /// **'Drag back along a pipe to undo part of it.'**
  String get g13Rule3;

  /// No description provided for @g13Rule4.
  ///
  /// In en, this message translates to:
  /// **'The puzzle is solved only when every square is covered.'**
  String get g13Rule4;

  /// No description provided for @g13Tip1.
  ///
  /// In en, this message translates to:
  /// **'Start with dots in corners and along edges — they have fewer routes.'**
  String get g13Tip1;

  /// No description provided for @g13Tip2.
  ///
  /// In en, this message translates to:
  /// **'If a square can only be reached by one colour, that colour must use it.'**
  String get g13Tip2;

  /// No description provided for @g13ClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all pipes'**
  String get g13ClearAll;

  /// No description provided for @g13Filled.
  ///
  /// In en, this message translates to:
  /// **'Filled'**
  String get g13Filled;

  /// No description provided for @g13Won.
  ///
  /// In en, this message translates to:
  /// **'Every pipe connected'**
  String get g13Won;

  /// No description provided for @g13WonDetail.
  ///
  /// In en, this message translates to:
  /// **'Board filled with {count} colours.'**
  String g13WonDetail(Object count);

  /// No description provided for @g13Hint.
  ///
  /// In en, this message translates to:
  /// **'Drag from a dot to its matching pair.'**
  String get g13Hint;

  /// No description provided for @g14Objective.
  ///
  /// In en, this message translates to:
  /// **'Push every box onto a marked goal square.'**
  String get g14Objective;

  /// No description provided for @g14Rule1.
  ///
  /// In en, this message translates to:
  /// **'Swipe, or use the arrow keys, to walk.'**
  String get g14Rule1;

  /// No description provided for @g14Rule2.
  ///
  /// In en, this message translates to:
  /// **'Walking into a box pushes it one square.'**
  String get g14Rule2;

  /// No description provided for @g14Rule3.
  ///
  /// In en, this message translates to:
  /// **'You can only push — never pull — and only one box at a time.'**
  String get g14Rule3;

  /// No description provided for @g14Rule4.
  ///
  /// In en, this message translates to:
  /// **'A box with walls on two adjacent sides can never move again.'**
  String get g14Rule4;

  /// No description provided for @g14Tip1.
  ///
  /// In en, this message translates to:
  /// **'Boxes pushed into a corner are stuck; the game will warn you.'**
  String get g14Tip1;

  /// No description provided for @g14Tip2.
  ///
  /// In en, this message translates to:
  /// **'Undo freely — planning ahead beats guessing.'**
  String get g14Tip2;

  /// No description provided for @g14Complete.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Level complete in {count} move} other{Level complete in {count} moves}}'**
  String g14Complete(num count);

  /// No description provided for @g14Pushes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} push.} other{{count} pushes.}}'**
  String g14Pushes(num count);

  /// No description provided for @g14Stuck.
  ///
  /// In en, this message translates to:
  /// **'A box is stuck in a corner'**
  String get g14Stuck;

  /// No description provided for @g14StuckDetail.
  ///
  /// In en, this message translates to:
  /// **'Undo, or restart the level.'**
  String get g14StuckDetail;

  /// No description provided for @g14Boxes.
  ///
  /// In en, this message translates to:
  /// **'Boxes'**
  String get g14Boxes;

  /// No description provided for @g14Done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get g14Done;

  /// No description provided for @g14Wall.
  ///
  /// In en, this message translates to:
  /// **'wall'**
  String get g14Wall;

  /// No description provided for @g14You.
  ///
  /// In en, this message translates to:
  /// **'you'**
  String get g14You;

  /// No description provided for @g14YouOnGoal.
  ///
  /// In en, this message translates to:
  /// **'you, on a goal'**
  String get g14YouOnGoal;

  /// No description provided for @g14Box.
  ///
  /// In en, this message translates to:
  /// **'box'**
  String get g14Box;

  /// No description provided for @g14BoxOnGoal.
  ///
  /// In en, this message translates to:
  /// **'box, on a goal'**
  String get g14BoxOnGoal;

  /// No description provided for @g14Goal.
  ///
  /// In en, this message translates to:
  /// **'goal'**
  String get g14Goal;

  /// No description provided for @g14Floor.
  ///
  /// In en, this message translates to:
  /// **'floor'**
  String get g14Floor;

  /// No description provided for @g14LevelFirstSteps.
  ///
  /// In en, this message translates to:
  /// **'First Steps'**
  String get g14LevelFirstSteps;

  /// No description provided for @g14LevelTwoBoxes.
  ///
  /// In en, this message translates to:
  /// **'Two Boxes'**
  String get g14LevelTwoBoxes;

  /// No description provided for @g14LevelCornerStore.
  ///
  /// In en, this message translates to:
  /// **'Corner Store'**
  String get g14LevelCornerStore;

  /// No description provided for @g14LevelSideBySide.
  ///
  /// In en, this message translates to:
  /// **'Side by Side'**
  String get g14LevelSideBySide;

  /// No description provided for @g14LevelCorridor.
  ///
  /// In en, this message translates to:
  /// **'The Corridor'**
  String get g14LevelCorridor;

  /// No description provided for @g14LevelCrossing.
  ///
  /// In en, this message translates to:
  /// **'Crossing'**
  String get g14LevelCrossing;

  /// No description provided for @g14LevelThreeInARow.
  ///
  /// In en, this message translates to:
  /// **'Three in a Row'**
  String get g14LevelThreeInARow;

  /// No description provided for @g14LevelAroundTheBlock.
  ///
  /// In en, this message translates to:
  /// **'Around the Block'**
  String get g14LevelAroundTheBlock;

  /// No description provided for @g14LevelPantry.
  ///
  /// In en, this message translates to:
  /// **'The Pantry'**
  String get g14LevelPantry;

  /// No description provided for @g14LevelZigZag.
  ///
  /// In en, this message translates to:
  /// **'Zig Zag'**
  String get g14LevelZigZag;

  /// No description provided for @g14LevelFourCorners.
  ///
  /// In en, this message translates to:
  /// **'Four Corners'**
  String get g14LevelFourCorners;

  /// No description provided for @g14LevelWarehouse.
  ///
  /// In en, this message translates to:
  /// **'The Warehouse'**
  String get g14LevelWarehouse;

  /// No description provided for @g15Objective.
  ///
  /// In en, this message translates to:
  /// **'Rotate the pipes so every tile is connected to the source.'**
  String get g15Objective;

  /// No description provided for @g15Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a tile to turn it a quarter-turn clockwise.'**
  String get g15Rule1;

  /// No description provided for @g15Rule2.
  ///
  /// In en, this message translates to:
  /// **'Water flows from the top-left corner.'**
  String get g15Rule2;

  /// No description provided for @g15Rule3.
  ///
  /// In en, this message translates to:
  /// **'Filled pipes are highlighted; dry ones stay dim.'**
  String get g15Rule3;

  /// No description provided for @g15Rule4.
  ///
  /// In en, this message translates to:
  /// **'The puzzle is solved when every tile is fed and no pipe is left open.'**
  String get g15Rule4;

  /// No description provided for @g15Tip1.
  ///
  /// In en, this message translates to:
  /// **'Work outward from the source — a fed tile is settled.'**
  String get g15Tip1;

  /// No description provided for @g15Tip2.
  ///
  /// In en, this message translates to:
  /// **'Corner and edge tiles have fewer valid orientations.'**
  String get g15Tip2;

  /// No description provided for @g15FixTile.
  ///
  /// In en, this message translates to:
  /// **'Fix one tile'**
  String get g15FixTile;

  /// No description provided for @g15Turns.
  ///
  /// In en, this message translates to:
  /// **'Turns'**
  String get g15Turns;

  /// No description provided for @g15Fed.
  ///
  /// In en, this message translates to:
  /// **'Fed'**
  String get g15Fed;

  /// No description provided for @g15Won.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Network complete in {count} turn} other{Network complete in {count} turns}}'**
  String g15Won(num count);

  /// No description provided for @g15Hint.
  ///
  /// In en, this message translates to:
  /// **'Tap a tile to rotate it.'**
  String get g15Hint;

  /// No description provided for @g15Tile.
  ///
  /// In en, this message translates to:
  /// **'open {sides}, {state}'**
  String g15Tile(Object sides, Object state);

  /// No description provided for @g15SourceTile.
  ///
  /// In en, this message translates to:
  /// **'source, open {sides}, {state}'**
  String g15SourceTile(Object sides, Object state);

  /// No description provided for @g15Flowing.
  ///
  /// In en, this message translates to:
  /// **'flowing'**
  String get g15Flowing;

  /// No description provided for @g15Dry.
  ///
  /// In en, this message translates to:
  /// **'dry'**
  String get g15Dry;

  /// No description provided for @g16Objective.
  ///
  /// In en, this message translates to:
  /// **'Repeat the colour sequence. It grows by one every round.'**
  String get g16Objective;

  /// No description provided for @g16Rule1.
  ///
  /// In en, this message translates to:
  /// **'Watch the pads light up in order.'**
  String get g16Rule1;

  /// No description provided for @g16Rule2.
  ///
  /// In en, this message translates to:
  /// **'Tap them back in the same order.'**
  String get g16Rule2;

  /// No description provided for @g16Rule3.
  ///
  /// In en, this message translates to:
  /// **'One wrong pad ends the run.'**
  String get g16Rule3;

  /// No description provided for @g16Rule4.
  ///
  /// In en, this message translates to:
  /// **'The sequence speeds up every five rounds.'**
  String get g16Rule4;

  /// No description provided for @g16Tip1.
  ///
  /// In en, this message translates to:
  /// **'Say the colours out loud — sound is easier to hold than sight.'**
  String get g16Tip1;

  /// No description provided for @g16Tip2.
  ///
  /// In en, this message translates to:
  /// **'Chunk long sequences into pairs rather than memorising a list.'**
  String get g16Tip2;

  /// No description provided for @g16PressStart.
  ///
  /// In en, this message translates to:
  /// **'Press Start to play'**
  String get g16PressStart;

  /// No description provided for @g16Watch.
  ///
  /// In en, this message translates to:
  /// **'Watch the sequence…'**
  String get g16Watch;

  /// No description provided for @g16YourTurn.
  ///
  /// In en, this message translates to:
  /// **'Your turn — {count} to go'**
  String g16YourTurn(Object count);

  /// No description provided for @g16Reached.
  ///
  /// In en, this message translates to:
  /// **'You reached level {level}'**
  String g16Reached(Object level);

  /// No description provided for @g16Lit.
  ///
  /// In en, this message translates to:
  /// **'{color}, lit'**
  String g16Lit(Object color);

  /// No description provided for @g17Objective.
  ///
  /// In en, this message translates to:
  /// **'Find every matching pair in as few moves as you can.'**
  String get g17Objective;

  /// No description provided for @g17Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a card to turn it face up.'**
  String get g17Rule1;

  /// No description provided for @g17Rule2.
  ///
  /// In en, this message translates to:
  /// **'Turn two cards: if they match they stay up.'**
  String get g17Rule2;

  /// No description provided for @g17Rule3.
  ///
  /// In en, this message translates to:
  /// **'If they do not match, both turn back over.'**
  String get g17Rule3;

  /// No description provided for @g17Rule4.
  ///
  /// In en, this message translates to:
  /// **'A move is one pair of cards turned.'**
  String get g17Rule4;

  /// No description provided for @g17Tip1.
  ///
  /// In en, this message translates to:
  /// **'Work a corner at a time — position is easier to recall than symbol.'**
  String get g17Tip1;

  /// No description provided for @g17Tip2.
  ///
  /// In en, this message translates to:
  /// **'When you turn a new card, name what it is and where it sits.'**
  String get g17Tip2;

  /// No description provided for @g17Won.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{All pairs found in {count} move · {time}} other{All pairs found in {count} moves · {time}}}'**
  String g17Won(num count, Object time);

  /// No description provided for @g17NewDeal.
  ///
  /// In en, this message translates to:
  /// **'New Deal'**
  String get g17NewDeal;

  /// No description provided for @g17Hint.
  ///
  /// In en, this message translates to:
  /// **'Tap two cards to find a pair.'**
  String get g17Hint;

  /// No description provided for @g17Matched.
  ///
  /// In en, this message translates to:
  /// **'matched'**
  String get g17Matched;

  /// No description provided for @g17FaceUp.
  ///
  /// In en, this message translates to:
  /// **'face up'**
  String get g17FaceUp;

  /// No description provided for @g17FaceDown.
  ///
  /// In en, this message translates to:
  /// **'face down'**
  String get g17FaceDown;

  /// No description provided for @g17Card.
  ///
  /// In en, this message translates to:
  /// **'Card {number}, {state}'**
  String g17Card(Object number, Object state);

  /// No description provided for @g17CardSymbol.
  ///
  /// In en, this message translates to:
  /// **'Card {number}, {state}, symbol {symbol}'**
  String g17CardSymbol(Object number, Object state, Object symbol);

  /// No description provided for @g18Objective.
  ///
  /// In en, this message translates to:
  /// **'Sink all five enemy ships before the computer sinks yours.'**
  String get g18Objective;

  /// No description provided for @g18Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a square on the enemy grid to fire.'**
  String get g18Rule1;

  /// No description provided for @g18Rule2.
  ///
  /// In en, this message translates to:
  /// **'A red square is a hit, a pale dot is a miss.'**
  String get g18Rule2;

  /// No description provided for @g18Rule3.
  ///
  /// In en, this message translates to:
  /// **'Ships are 5, 4, 3, 3 and 2 squares long.'**
  String get g18Rule3;

  /// No description provided for @g18Rule4.
  ///
  /// In en, this message translates to:
  /// **'The computer fires back after every shot you take. Choose how well it aims from the menu: Easy fires at random, Normal hunts around a hit, Hard aims where your ships could still be.'**
  String get g18Rule4;

  /// No description provided for @g18Tip1.
  ///
  /// In en, this message translates to:
  /// **'Sweep in a diagonal lattice — no ship can hide from it.'**
  String get g18Tip1;

  /// No description provided for @g18Tip2.
  ///
  /// In en, this message translates to:
  /// **'Once you hit, work along the row and column to find the rest.'**
  String get g18Tip2;

  /// No description provided for @g18FirstShot.
  ///
  /// In en, this message translates to:
  /// **'Take your first shot.'**
  String get g18FirstShot;

  /// No description provided for @g18YouSank.
  ///
  /// In en, this message translates to:
  /// **'You sank an enemy ship!'**
  String get g18YouSank;

  /// No description provided for @g18Hit.
  ///
  /// In en, this message translates to:
  /// **'Direct hit!'**
  String get g18Hit;

  /// No description provided for @g18Miss.
  ///
  /// In en, this message translates to:
  /// **'You missed.'**
  String get g18Miss;

  /// No description provided for @g18TheySank.
  ///
  /// In en, this message translates to:
  /// **'{event} They sank one of yours.'**
  String g18TheySank(Object event);

  /// No description provided for @g18Opponent.
  ///
  /// In en, this message translates to:
  /// **'Opponent'**
  String get g18Opponent;

  /// No description provided for @g18AiEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy — fires at random'**
  String get g18AiEasy;

  /// No description provided for @g18AiNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal — hunts after a hit'**
  String get g18AiNormal;

  /// No description provided for @g18AiHard.
  ///
  /// In en, this message translates to:
  /// **'Hard — aims where ships fit'**
  String get g18AiHard;

  /// No description provided for @g18Shots.
  ///
  /// In en, this message translates to:
  /// **'Shots'**
  String get g18Shots;

  /// No description provided for @g18Enemy.
  ///
  /// In en, this message translates to:
  /// **'Enemy'**
  String get g18Enemy;

  /// No description provided for @g18Yours.
  ///
  /// In en, this message translates to:
  /// **'Yours'**
  String get g18Yours;

  /// No description provided for @g18Won.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Enemy fleet destroyed in {count} shot} other{Enemy fleet destroyed in {count} shots}}'**
  String g18Won(num count);

  /// No description provided for @g18Lost.
  ///
  /// In en, this message translates to:
  /// **'Your fleet was sunk'**
  String get g18Lost;

  /// No description provided for @g18NewBattle.
  ///
  /// In en, this message translates to:
  /// **'New Battle'**
  String get g18NewBattle;

  /// No description provided for @g18EnemyWaters.
  ///
  /// In en, this message translates to:
  /// **'Enemy waters'**
  String get g18EnemyWaters;

  /// No description provided for @g18TapToFire.
  ///
  /// In en, this message translates to:
  /// **'Tap to fire'**
  String get g18TapToFire;

  /// No description provided for @g18YourFleet.
  ///
  /// In en, this message translates to:
  /// **'Your fleet'**
  String get g18YourFleet;

  /// No description provided for @g18IncomingFire.
  ///
  /// In en, this message translates to:
  /// **'Incoming fire'**
  String get g18IncomingFire;

  /// No description provided for @g18HitCell.
  ///
  /// In en, this message translates to:
  /// **'hit'**
  String get g18HitCell;

  /// No description provided for @g18HitSunk.
  ///
  /// In en, this message translates to:
  /// **'hit, {ship} sunk'**
  String g18HitSunk(Object ship);

  /// No description provided for @g18MissCell.
  ///
  /// In en, this message translates to:
  /// **'miss'**
  String get g18MissCell;

  /// No description provided for @g18Unknown.
  ///
  /// In en, this message translates to:
  /// **'unknown'**
  String get g18Unknown;

  /// No description provided for @g18Carrier.
  ///
  /// In en, this message translates to:
  /// **'Carrier'**
  String get g18Carrier;

  /// No description provided for @g18Battleship.
  ///
  /// In en, this message translates to:
  /// **'Battleship'**
  String get g18Battleship;

  /// No description provided for @g18Cruiser.
  ///
  /// In en, this message translates to:
  /// **'Cruiser'**
  String get g18Cruiser;

  /// No description provided for @g18Submarine.
  ///
  /// In en, this message translates to:
  /// **'Submarine'**
  String get g18Submarine;

  /// No description provided for @g18Destroyer.
  ///
  /// In en, this message translates to:
  /// **'Destroyer'**
  String get g18Destroyer;

  /// No description provided for @g19Objective.
  ///
  /// In en, this message translates to:
  /// **'Guess the hidden word one letter at a time.'**
  String get g19Objective;

  /// No description provided for @g19Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a letter to guess it.'**
  String get g19Rule1;

  /// No description provided for @g19Rule2.
  ///
  /// In en, this message translates to:
  /// **'Correct letters are revealed wherever they appear.'**
  String get g19Rule2;

  /// No description provided for @g19Rule3.
  ///
  /// In en, this message translates to:
  /// **'Each wrong letter draws another part of the figure.'**
  String get g19Rule3;

  /// No description provided for @g19Rule4.
  ///
  /// In en, this message translates to:
  /// **'Six wrong guesses and the round is lost.'**
  String get g19Rule4;

  /// No description provided for @g19Tip1.
  ///
  /// In en, this message translates to:
  /// **'Start with vowels — every word has at least one.'**
  String get g19Tip1;

  /// No description provided for @g19Tip2.
  ///
  /// In en, this message translates to:
  /// **'The category is a real hint; use it to narrow the field.'**
  String get g19Tip2;

  /// No description provided for @g19WordLength.
  ///
  /// In en, this message translates to:
  /// **'Word length'**
  String get g19WordLength;

  /// No description provided for @g19AnyLength.
  ///
  /// In en, this message translates to:
  /// **'Any length'**
  String get g19AnyLength;

  /// No description provided for @g19Easy.
  ///
  /// In en, this message translates to:
  /// **'Easy — 8 letters or more'**
  String get g19Easy;

  /// No description provided for @g19Medium.
  ///
  /// In en, this message translates to:
  /// **'Medium — 7 letters'**
  String get g19Medium;

  /// No description provided for @g19Hard.
  ///
  /// In en, this message translates to:
  /// **'Hard — 6 letters or fewer'**
  String get g19Hard;

  /// No description provided for @g19Lives.
  ///
  /// In en, this message translates to:
  /// **'Lives'**
  String get g19Lives;

  /// No description provided for @g19YouGot.
  ///
  /// In en, this message translates to:
  /// **'You got \"{word}\"'**
  String g19YouGot(Object word);

  /// No description provided for @g19WordWas.
  ///
  /// In en, this message translates to:
  /// **'The word was \"{word}\"'**
  String g19WordWas(Object word);

  /// No description provided for @g19NextWord.
  ///
  /// In en, this message translates to:
  /// **'Next Word'**
  String get g19NextWord;

  /// No description provided for @g19WordLabel.
  ///
  /// In en, this message translates to:
  /// **'Word: {letters}'**
  String g19WordLabel(Object letters);

  /// No description provided for @g19Blank.
  ///
  /// In en, this message translates to:
  /// **'blank'**
  String get g19Blank;

  /// No description provided for @g19NotTried.
  ///
  /// In en, this message translates to:
  /// **'not tried'**
  String get g19NotTried;

  /// No description provided for @g19Correct.
  ///
  /// In en, this message translates to:
  /// **'correct'**
  String get g19Correct;

  /// No description provided for @g19Wrong.
  ///
  /// In en, this message translates to:
  /// **'wrong'**
  String get g19Wrong;

  /// No description provided for @g19WrongGuesses.
  ///
  /// In en, this message translates to:
  /// **'{count} of {max} wrong guesses'**
  String g19WrongGuesses(Object count, Object max);

  /// No description provided for @g19TopicAnimals.
  ///
  /// In en, this message translates to:
  /// **'Animals'**
  String get g19TopicAnimals;

  /// No description provided for @g19TopicFood.
  ///
  /// In en, this message translates to:
  /// **'Food & Drink'**
  String get g19TopicFood;

  /// No description provided for @g19TopicPlaces.
  ///
  /// In en, this message translates to:
  /// **'Places'**
  String get g19TopicPlaces;

  /// No description provided for @g19TopicScience.
  ///
  /// In en, this message translates to:
  /// **'Science'**
  String get g19TopicScience;

  /// No description provided for @g19TopicSport.
  ///
  /// In en, this message translates to:
  /// **'Sport & Games'**
  String get g19TopicSport;

  /// No description provided for @g19TopicArt.
  ///
  /// In en, this message translates to:
  /// **'Music & Art'**
  String get g19TopicArt;

  /// No description provided for @g19TopicEveryday.
  ///
  /// In en, this message translates to:
  /// **'Everyday'**
  String get g19TopicEveryday;

  /// No description provided for @g20Objective.
  ///
  /// In en, this message translates to:
  /// **'Find every hidden word in the letter grid.'**
  String get g20Objective;

  /// No description provided for @g20Rule1.
  ///
  /// In en, this message translates to:
  /// **'Words run in any direction, including backwards and diagonally — except on Easy, where they only run left to right or downwards.'**
  String get g20Rule1;

  /// No description provided for @g20Rule2.
  ///
  /// In en, this message translates to:
  /// **'Pick Easy (10×10), Normal (12×12) or Hard (14×14) from the menu.'**
  String get g20Rule2;

  /// No description provided for @g20Rule3.
  ///
  /// In en, this message translates to:
  /// **'Drag from the first letter to the last to claim a word.'**
  String get g20Rule3;

  /// No description provided for @g20Rule4.
  ///
  /// In en, this message translates to:
  /// **'Found words are highlighted and crossed off the list.'**
  String get g20Rule4;

  /// No description provided for @g20Rule5.
  ///
  /// In en, this message translates to:
  /// **'The puzzle is done when every word is found.'**
  String get g20Rule5;

  /// No description provided for @g20Tip1.
  ///
  /// In en, this message translates to:
  /// **'Scan for rare letters first — they narrow things down fast.'**
  String get g20Tip1;

  /// No description provided for @g20Tip2.
  ///
  /// In en, this message translates to:
  /// **'Check the diagonals; they are the easiest to overlook.'**
  String get g20Tip2;

  /// No description provided for @g20LevelOption.
  ///
  /// In en, this message translates to:
  /// **'{level} — {size}×{size}, {count} words'**
  String g20LevelOption(Object level, Object size, Object count);

  /// No description provided for @g20LevelOptionForwards.
  ///
  /// In en, this message translates to:
  /// **'{level} — {size}×{size}, {count} words, forwards only'**
  String g20LevelOptionForwards(Object level, Object size, Object count);

  /// No description provided for @g20Won.
  ///
  /// In en, this message translates to:
  /// **'All words found in {time}'**
  String g20Won(Object time);

  /// No description provided for @g20LetterFound.
  ///
  /// In en, this message translates to:
  /// **'{letter}, found'**
  String g20LetterFound(Object letter);

  /// No description provided for @commonConflict.
  ///
  /// In en, this message translates to:
  /// **'conflict'**
  String get commonConflict;

  /// No description provided for @commonDigit.
  ///
  /// In en, this message translates to:
  /// **'Digit {digit}'**
  String commonDigit(Object digit);

  /// No description provided for @commonNewBoard.
  ///
  /// In en, this message translates to:
  /// **'New Board'**
  String get commonNewBoard;

  /// No description provided for @commonNeeded.
  ///
  /// In en, this message translates to:
  /// **'Needed'**
  String get commonNeeded;

  /// No description provided for @commonFilled.
  ///
  /// In en, this message translates to:
  /// **'Filled'**
  String get commonFilled;

  /// No description provided for @commonUndecided.
  ///
  /// In en, this message translates to:
  /// **'undecided'**
  String get commonUndecided;

  /// No description provided for @commonCrossed.
  ///
  /// In en, this message translates to:
  /// **'crossed'**
  String get commonCrossed;

  /// No description provided for @commonTarget.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get commonTarget;

  /// No description provided for @g22Objective.
  ///
  /// In en, this message translates to:
  /// **'Slide the tiles until they read 1 to 8 with the gap last.'**
  String get g22Objective;

  /// No description provided for @g22Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a tile next to the gap to slide it in.'**
  String get g22Rule1;

  /// No description provided for @g22Rule2.
  ///
  /// In en, this message translates to:
  /// **'Tiles further along a row or column slide as a group.'**
  String get g22Rule2;

  /// No description provided for @g22Rule3.
  ///
  /// In en, this message translates to:
  /// **'Every deal is guaranteed solvable.'**
  String get g22Rule3;

  /// No description provided for @g22Tip1.
  ///
  /// In en, this message translates to:
  /// **'Finish the top row first, then the left column — then the rest is a 2×2 puzzle.'**
  String get g22Tip1;

  /// No description provided for @g22Tip2.
  ///
  /// In en, this message translates to:
  /// **'The target shows the fewest moves possible from your starting board.'**
  String get g22Tip2;

  /// No description provided for @g22Perfect.
  ///
  /// In en, this message translates to:
  /// **'Perfect — solved in the fewest possible moves'**
  String get g22Perfect;

  /// No description provided for @g22Solved.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Solved in {count} move (best possible was {best})} other{Solved in {count} moves (best possible was {best})}}'**
  String g22Solved(num count, Object best);

  /// No description provided for @g22Hint.
  ///
  /// In en, this message translates to:
  /// **'Tap a tile beside the gap to slide it.'**
  String get g22Hint;

  /// No description provided for @g22Gap.
  ///
  /// In en, this message translates to:
  /// **'Gap'**
  String get g22Gap;

  /// No description provided for @g22Tile.
  ///
  /// In en, this message translates to:
  /// **'Tile {value}, row {row}, column {col}'**
  String g22Tile(Object value, Object row, Object col);

  /// No description provided for @g22InPlace.
  ///
  /// In en, this message translates to:
  /// **'in place'**
  String get g22InPlace;

  /// No description provided for @g22CanMove.
  ///
  /// In en, this message translates to:
  /// **'can move'**
  String get g22CanMove;

  /// No description provided for @g23Objective.
  ///
  /// In en, this message translates to:
  /// **'Fill every white square with 1–9 so each run adds up to its clue.'**
  String get g23Objective;

  /// No description provided for @g23Rule1.
  ///
  /// In en, this message translates to:
  /// **'A clue above the diagonal is the sum of the run to its right.'**
  String get g23Rule1;

  /// No description provided for @g23Rule2.
  ///
  /// In en, this message translates to:
  /// **'A clue below the diagonal is the sum of the run beneath it.'**
  String get g23Rule2;

  /// No description provided for @g23Rule3.
  ///
  /// In en, this message translates to:
  /// **'No digit may repeat within a single run.'**
  String get g23Rule3;

  /// No description provided for @g23Rule4.
  ///
  /// In en, this message translates to:
  /// **'Tap a square, then tap a digit to place it.'**
  String get g23Rule4;

  /// No description provided for @g23Tip1.
  ///
  /// In en, this message translates to:
  /// **'Short runs with extreme sums are the way in: 3 across two squares can only be 1 and 2.'**
  String get g23Tip1;

  /// No description provided for @g23Tip2.
  ///
  /// In en, this message translates to:
  /// **'A square shared by two runs is constrained twice — start there.'**
  String get g23Tip2;

  /// No description provided for @g23Reveal.
  ///
  /// In en, this message translates to:
  /// **'Reveal the answer'**
  String get g23Reveal;

  /// No description provided for @g23Boards.
  ///
  /// In en, this message translates to:
  /// **'Boards'**
  String get g23Boards;

  /// No description provided for @g23Won.
  ///
  /// In en, this message translates to:
  /// **'Every run adds up'**
  String get g23Won;

  /// No description provided for @g23Block.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get g23Block;

  /// No description provided for @g23Clue.
  ///
  /// In en, this message translates to:
  /// **'Clue: {parts}'**
  String g23Clue(Object parts);

  /// No description provided for @g23ClueDown.
  ///
  /// In en, this message translates to:
  /// **'down {sum}'**
  String g23ClueDown(Object sum);

  /// No description provided for @g23ClueAcross.
  ///
  /// In en, this message translates to:
  /// **'across {sum}'**
  String g23ClueAcross(Object sum);

  /// No description provided for @g24Objective.
  ///
  /// In en, this message translates to:
  /// **'Shade squares so no number repeats in any row or column.'**
  String get g24Objective;

  /// No description provided for @g24Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap once to shade a square, again to circle it, again to clear it.'**
  String get g24Rule1;

  /// No description provided for @g24Rule2.
  ///
  /// In en, this message translates to:
  /// **'Two shaded squares may never share an edge.'**
  String get g24Rule2;

  /// No description provided for @g24Rule3.
  ///
  /// In en, this message translates to:
  /// **'All unshaded squares must stay connected as one region.'**
  String get g24Rule3;

  /// No description provided for @g24Rule4.
  ///
  /// In en, this message translates to:
  /// **'Only a repeated number is ever worth shading.'**
  String get g24Rule4;

  /// No description provided for @g24Tip1.
  ///
  /// In en, this message translates to:
  /// **'Three of the same number in a line means the middle one stays.'**
  String get g24Tip1;

  /// No description provided for @g24Tip2.
  ///
  /// In en, this message translates to:
  /// **'Circling is a note to yourself — use it for squares you have proved must remain.'**
  String get g24Tip2;

  /// No description provided for @g24Repeats.
  ///
  /// In en, this message translates to:
  /// **'A number still repeats in a row or column.'**
  String get g24Repeats;

  /// No description provided for @g24Touching.
  ///
  /// In en, this message translates to:
  /// **'Two shaded squares are touching.'**
  String get g24Touching;

  /// No description provided for @g24NotRepeat.
  ///
  /// In en, this message translates to:
  /// **'A shaded square was not a repeat.'**
  String get g24NotRepeat;

  /// No description provided for @g24Split.
  ///
  /// In en, this message translates to:
  /// **'The unshaded squares are split into separate regions.'**
  String get g24Split;

  /// No description provided for @g24ShadeOne.
  ///
  /// In en, this message translates to:
  /// **'Shade one square'**
  String get g24ShadeOne;

  /// No description provided for @g24Shaded.
  ///
  /// In en, this message translates to:
  /// **'Shaded'**
  String get g24Shaded;

  /// No description provided for @g24Won.
  ///
  /// In en, this message translates to:
  /// **'Every row and column is clean'**
  String get g24Won;

  /// No description provided for @g24Hint.
  ///
  /// In en, this message translates to:
  /// **'Tap a square to shade it.'**
  String get g24Hint;

  /// No description provided for @commonShaded.
  ///
  /// In en, this message translates to:
  /// **'shaded'**
  String get commonShaded;

  /// No description provided for @g24CircledState.
  ///
  /// In en, this message translates to:
  /// **'circled'**
  String get g24CircledState;

  /// No description provided for @g25Objective.
  ///
  /// In en, this message translates to:
  /// **'Paint the grid so each number sits on an island of that size, and the rest is one connected sea.'**
  String get g25Objective;

  /// No description provided for @g25Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a cell to cycle it: empty → sea → island → empty.'**
  String get g25Rule1;

  /// No description provided for @g25Rule2.
  ///
  /// In en, this message translates to:
  /// **'Every island holds exactly one number, equal to its size.'**
  String get g25Rule2;

  /// No description provided for @g25Rule3.
  ///
  /// In en, this message translates to:
  /// **'Islands never touch each other side by side.'**
  String get g25Rule3;

  /// No description provided for @g25Rule4.
  ///
  /// In en, this message translates to:
  /// **'The sea is all one piece and contains no 2×2 block.'**
  String get g25Rule4;

  /// No description provided for @g25Tip1.
  ///
  /// In en, this message translates to:
  /// **'A cell between two numbers must be sea — it cannot belong to both.'**
  String get g25Tip1;

  /// No description provided for @g25Tip2.
  ///
  /// In en, this message translates to:
  /// **'Start with the 1s: every neighbour of a 1 is sea.'**
  String get g25Tip2;

  /// No description provided for @g25Pool.
  ///
  /// In en, this message translates to:
  /// **'A 2×2 block is all sea.'**
  String get g25Pool;

  /// No description provided for @g25SeaSplit.
  ///
  /// In en, this message translates to:
  /// **'The sea is split into separate parts.'**
  String get g25SeaSplit;

  /// No description provided for @g25BadIsland.
  ///
  /// In en, this message translates to:
  /// **'An island is the wrong size.'**
  String get g25BadIsland;

  /// No description provided for @g25Undecided.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} cell still undecided.} other{{count} cells still undecided.}}'**
  String g25Undecided(num count);

  /// No description provided for @g25PaintOne.
  ///
  /// In en, this message translates to:
  /// **'Paint one cell'**
  String get g25PaintOne;

  /// No description provided for @g25Sea.
  ///
  /// In en, this message translates to:
  /// **'Sea'**
  String get g25Sea;

  /// No description provided for @g25Left.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get g25Left;

  /// No description provided for @g25Won.
  ///
  /// In en, this message translates to:
  /// **'Every island is the right size'**
  String get g25Won;

  /// No description provided for @g25IslandOf.
  ///
  /// In en, this message translates to:
  /// **'island of {size}'**
  String g25IslandOf(Object size);

  /// No description provided for @g25SeaState.
  ///
  /// In en, this message translates to:
  /// **'sea'**
  String get g25SeaState;

  /// No description provided for @g25IslandState.
  ///
  /// In en, this message translates to:
  /// **'island'**
  String get g25IslandState;

  /// No description provided for @g26Objective.
  ///
  /// In en, this message translates to:
  /// **'Draw a single closed loop along the dots.'**
  String get g26Objective;

  /// No description provided for @g26Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap between two dots to cycle: nothing → line → cross → nothing.'**
  String get g26Rule1;

  /// No description provided for @g26Rule2.
  ///
  /// In en, this message translates to:
  /// **'A number says how many of that cell’s four sides the loop uses.'**
  String get g26Rule2;

  /// No description provided for @g26Rule3.
  ///
  /// In en, this message translates to:
  /// **'The loop never branches or crosses itself.'**
  String get g26Rule3;

  /// No description provided for @g26Rule4.
  ///
  /// In en, this message translates to:
  /// **'All the lines must form one loop, not several.'**
  String get g26Rule4;

  /// No description provided for @g26Tip1.
  ///
  /// In en, this message translates to:
  /// **'A 0 means none of its sides are used — cross all four straight away.'**
  String get g26Tip1;

  /// No description provided for @g26Tip2.
  ///
  /// In en, this message translates to:
  /// **'Crosses are as useful as lines: ruling an edge out narrows the rest.'**
  String get g26Tip2;

  /// No description provided for @g26Start.
  ///
  /// In en, this message translates to:
  /// **'Tap between two dots to draw a line.'**
  String get g26Start;

  /// No description provided for @g26Branch.
  ///
  /// In en, this message translates to:
  /// **'A dot has more than two lines.'**
  String get g26Branch;

  /// No description provided for @g26WrongClue.
  ///
  /// In en, this message translates to:
  /// **'A number does not match its sides.'**
  String get g26WrongClue;

  /// No description provided for @g26LooseEnd.
  ///
  /// In en, this message translates to:
  /// **'The line has a loose end.'**
  String get g26LooseEnd;

  /// No description provided for @g26TwoLoops.
  ///
  /// In en, this message translates to:
  /// **'There is more than one loop.'**
  String get g26TwoLoops;

  /// No description provided for @g26DrawOne.
  ///
  /// In en, this message translates to:
  /// **'Draw one line'**
  String get g26DrawOne;

  /// No description provided for @g26Lines.
  ///
  /// In en, this message translates to:
  /// **'Lines'**
  String get g26Lines;

  /// No description provided for @g26Won.
  ///
  /// In en, this message translates to:
  /// **'One clean loop'**
  String get g26Won;

  /// No description provided for @g26EdgeAcross.
  ///
  /// In en, this message translates to:
  /// **'Edge across from row {row}, column {col}, {state}'**
  String g26EdgeAcross(Object row, Object col, Object state);

  /// No description provided for @g26EdgeDown.
  ///
  /// In en, this message translates to:
  /// **'Edge down from row {row}, column {col}, {state}'**
  String g26EdgeDown(Object row, Object col, Object state);

  /// No description provided for @commonBlank.
  ///
  /// In en, this message translates to:
  /// **'blank'**
  String get commonBlank;

  /// No description provided for @g26Line.
  ///
  /// In en, this message translates to:
  /// **'line'**
  String get g26Line;

  /// No description provided for @g27Objective.
  ///
  /// In en, this message translates to:
  /// **'Light every white square without any two bulbs shining on each other.'**
  String get g27Objective;

  /// No description provided for @g27Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a white square to cycle: empty → bulb → cross → empty.'**
  String get g27Rule1;

  /// No description provided for @g27Rule2.
  ///
  /// In en, this message translates to:
  /// **'A bulb lights its own square and shines along the row and column until a wall stops it.'**
  String get g27Rule2;

  /// No description provided for @g27Rule3.
  ///
  /// In en, this message translates to:
  /// **'No bulb may shine on another bulb.'**
  String get g27Rule3;

  /// No description provided for @g27Rule4.
  ///
  /// In en, this message translates to:
  /// **'A numbered wall must touch exactly that many bulbs.'**
  String get g27Rule4;

  /// No description provided for @g27Tip1.
  ///
  /// In en, this message translates to:
  /// **'A 0 rules out all four squares beside it — cross them straight away.'**
  String get g27Tip1;

  /// No description provided for @g27Tip2.
  ///
  /// In en, this message translates to:
  /// **'A 4 fills all four; a 3 in a corner is nearly as forced.'**
  String get g27Tip2;

  /// No description provided for @g27SeeEachOther.
  ///
  /// In en, this message translates to:
  /// **'Two bulbs are shining on each other.'**
  String get g27SeeEachOther;

  /// No description provided for @g27WrongClue.
  ///
  /// In en, this message translates to:
  /// **'A numbered wall has the wrong bulb count.'**
  String get g27WrongClue;

  /// No description provided for @g27Dark.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} square still dark.} other{{count} squares still dark.}}'**
  String g27Dark(num count);

  /// No description provided for @g27PlaceOne.
  ///
  /// In en, this message translates to:
  /// **'Place one bulb'**
  String get g27PlaceOne;

  /// No description provided for @g27Bulbs.
  ///
  /// In en, this message translates to:
  /// **'Bulbs'**
  String get g27Bulbs;

  /// No description provided for @g27DarkPill.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get g27DarkPill;

  /// No description provided for @g27Won.
  ///
  /// In en, this message translates to:
  /// **'Every square is lit'**
  String get g27Won;

  /// No description provided for @commonWall.
  ///
  /// In en, this message translates to:
  /// **'wall'**
  String get commonWall;

  /// No description provided for @g27WallNeeding.
  ///
  /// In en, this message translates to:
  /// **'wall needing {count}'**
  String g27WallNeeding(Object count);

  /// No description provided for @g27Lit.
  ///
  /// In en, this message translates to:
  /// **'lit'**
  String get g27Lit;

  /// No description provided for @g27DarkState.
  ///
  /// In en, this message translates to:
  /// **'dark'**
  String get g27DarkState;

  /// No description provided for @g27Bulb.
  ///
  /// In en, this message translates to:
  /// **'bulb'**
  String get g27Bulb;

  /// No description provided for @g28Objective.
  ///
  /// In en, this message translates to:
  /// **'Pitch one tent beside every tree, matching the row and column counts.'**
  String get g28Objective;

  /// No description provided for @g28Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a square to cycle: empty → tent → grass → empty.'**
  String get g28Rule1;

  /// No description provided for @g28Rule2.
  ///
  /// In en, this message translates to:
  /// **'Each tent pairs with one tree directly above, below, left or right.'**
  String get g28Rule2;

  /// No description provided for @g28Rule3.
  ///
  /// In en, this message translates to:
  /// **'No two tents may touch, not even at a corner.'**
  String get g28Rule3;

  /// No description provided for @g28Rule4.
  ///
  /// In en, this message translates to:
  /// **'The numbers say how many tents belong in that row or column.'**
  String get g28Rule4;

  /// No description provided for @g28Tip1.
  ///
  /// In en, this message translates to:
  /// **'A row or column marked 0 can be filled with grass immediately.'**
  String get g28Tip1;

  /// No description provided for @g28Tip2.
  ///
  /// In en, this message translates to:
  /// **'A tree with only one free neighbour forces a tent there.'**
  String get g28Tip2;

  /// No description provided for @g28Touching.
  ///
  /// In en, this message translates to:
  /// **'Two tents are touching.'**
  String get g28Touching;

  /// No description provided for @g28NoPairing.
  ///
  /// In en, this message translates to:
  /// **'The tents do not pair up with the trees.'**
  String get g28NoPairing;

  /// No description provided for @g28WrongCount.
  ///
  /// In en, this message translates to:
  /// **'A row or column count does not match.'**
  String get g28WrongCount;

  /// No description provided for @g28Left.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} more tent to pitch.} other{{count} more tents to pitch.}}'**
  String g28Left(num count);

  /// No description provided for @g28PitchOne.
  ///
  /// In en, this message translates to:
  /// **'Pitch one tent'**
  String get g28PitchOne;

  /// No description provided for @g28Tents.
  ///
  /// In en, this message translates to:
  /// **'Tents'**
  String get g28Tents;

  /// No description provided for @g28Trees.
  ///
  /// In en, this message translates to:
  /// **'Trees'**
  String get g28Trees;

  /// No description provided for @g28Won.
  ///
  /// In en, this message translates to:
  /// **'Every tree has its tent'**
  String get g28Won;

  /// No description provided for @g28ColumnNeeds.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Column {column} needs {count} tent} other{Column {column} needs {count} tents}}'**
  String g28ColumnNeeds(num count, Object column);

  /// No description provided for @g28RowNeeds.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Row {row} needs {count} tent} other{Row {row} needs {count} tents}}'**
  String g28RowNeeds(num count, Object row);

  /// No description provided for @g28Tree.
  ///
  /// In en, this message translates to:
  /// **'tree'**
  String get g28Tree;

  /// No description provided for @g28Tent.
  ///
  /// In en, this message translates to:
  /// **'tent'**
  String get g28Tent;

  /// No description provided for @g28Grass.
  ///
  /// In en, this message translates to:
  /// **'grass'**
  String get g28Grass;

  /// No description provided for @g29Objective.
  ///
  /// In en, this message translates to:
  /// **'Fill the cells so every row and column matches its clue.'**
  String get g29Objective;

  /// No description provided for @g29Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a cell to cycle: unknown → filled → carved away → unknown.'**
  String get g29Rule1;

  /// No description provided for @g29Rule2.
  ///
  /// In en, this message translates to:
  /// **'A clue lists the lengths of the filled runs along that line, in order.'**
  String get g29Rule2;

  /// No description provided for @g29Rule3.
  ///
  /// In en, this message translates to:
  /// **'Runs are separated by at least one carved cell.'**
  String get g29Rule3;

  /// No description provided for @g29Rule4.
  ///
  /// In en, this message translates to:
  /// **'The shape is found when every row and column reads correctly.'**
  String get g29Rule4;

  /// No description provided for @g29Tip1.
  ///
  /// In en, this message translates to:
  /// **'A clue equal to the line length fills the whole line.'**
  String get g29Tip1;

  /// No description provided for @g29Tip2.
  ///
  /// In en, this message translates to:
  /// **'Carving a cell away is as useful as filling one — it splits the runs.'**
  String get g29Tip2;

  /// No description provided for @g29SettleOne.
  ///
  /// In en, this message translates to:
  /// **'Settle one cell'**
  String get g29SettleOne;

  /// No description provided for @g29Lines.
  ///
  /// In en, this message translates to:
  /// **'Lines'**
  String get g29Lines;

  /// No description provided for @g29Won.
  ///
  /// In en, this message translates to:
  /// **'The shape reads correctly'**
  String get g29Won;

  /// No description provided for @g29NewShape.
  ///
  /// In en, this message translates to:
  /// **'New Shape'**
  String get g29NewShape;

  /// No description provided for @g29ToMatch.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} line still to match.} other{{count} lines still to match.}}'**
  String g29ToMatch(num count);

  /// No description provided for @g29ColumnClue.
  ///
  /// In en, this message translates to:
  /// **'Column {column} clue {runs}'**
  String g29ColumnClue(Object column, Object runs);

  /// No description provided for @g29RowClue.
  ///
  /// In en, this message translates to:
  /// **'Row {row} clue {runs}'**
  String g29RowClue(Object row, Object runs);

  /// No description provided for @g29Zero.
  ///
  /// In en, this message translates to:
  /// **'zero'**
  String get g29Zero;

  /// No description provided for @g29FilledState.
  ///
  /// In en, this message translates to:
  /// **'filled'**
  String get g29FilledState;

  /// No description provided for @g29Carved.
  ///
  /// In en, this message translates to:
  /// **'carved'**
  String get g29Carved;

  /// No description provided for @g30Objective.
  ///
  /// In en, this message translates to:
  /// **'Fill the grid so every row and column holds each digit once, and every cage hits its target.'**
  String get g30Objective;

  /// No description provided for @g30Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a cell, then tap a digit to place it.'**
  String get g30Rule1;

  /// No description provided for @g30Rule2.
  ///
  /// In en, this message translates to:
  /// **'A cage is the group outlined in bold; its label gives the target and the operator.'**
  String get g30Rule2;

  /// No description provided for @g30Rule3.
  ///
  /// In en, this message translates to:
  /// **'Subtraction and division work either way round.'**
  String get g30Rule3;

  /// No description provided for @g30Rule4.
  ///
  /// In en, this message translates to:
  /// **'A cage with a bare number simply holds that digit.'**
  String get g30Rule4;

  /// No description provided for @g30Tip1.
  ///
  /// In en, this message translates to:
  /// **'Single-cell cages are free — fill them in first.'**
  String get g30Tip1;

  /// No description provided for @g30Tip2.
  ///
  /// In en, this message translates to:
  /// **'A cage of two cells with a large product usually has few options.'**
  String get g30Tip2;

  /// No description provided for @g30FillOne.
  ///
  /// In en, this message translates to:
  /// **'Fill one cell'**
  String get g30FillOne;

  /// No description provided for @g30Cages.
  ///
  /// In en, this message translates to:
  /// **'Cages'**
  String get g30Cages;

  /// No description provided for @g30Won.
  ///
  /// In en, this message translates to:
  /// **'Every cage adds up'**
  String get g30Won;

  /// No description provided for @g30Holds.
  ///
  /// In en, this message translates to:
  /// **'This cell holds {target}.'**
  String g30Holds(Object target);

  /// No description provided for @g30Makes.
  ///
  /// In en, this message translates to:
  /// **'This cage makes {target} from {count} cells.'**
  String g30Makes(Object target, Object count);

  /// No description provided for @g30CageAnchor.
  ///
  /// In en, this message translates to:
  /// **'cage {label}'**
  String g30CageAnchor(Object label);

  /// No description provided for @commonCpu.
  ///
  /// In en, this message translates to:
  /// **'CPU'**
  String get commonCpu;

  /// No description provided for @commonComputerWins.
  ///
  /// In en, this message translates to:
  /// **'The computer wins.'**
  String get commonComputerWins;

  /// No description provided for @commonComputerThinking.
  ///
  /// In en, this message translates to:
  /// **'The computer is thinking…'**
  String get commonComputerThinking;

  /// No description provided for @commonDraw.
  ///
  /// In en, this message translates to:
  /// **'A draw.'**
  String get commonDraw;

  /// No description provided for @commonYourTurnBlack.
  ///
  /// In en, this message translates to:
  /// **'Your turn — you are black.'**
  String get commonYourTurnBlack;

  /// No description provided for @commonWinningLine.
  ///
  /// In en, this message translates to:
  /// **'winning line'**
  String get commonWinningLine;

  /// No description provided for @commonSelected.
  ///
  /// In en, this message translates to:
  /// **'selected'**
  String get commonSelected;

  /// No description provided for @commonCanMoveHere.
  ///
  /// In en, this message translates to:
  /// **'can move here'**
  String get commonCanMoveHere;

  /// No description provided for @commonPuzzle.
  ///
  /// In en, this message translates to:
  /// **'Puzzle'**
  String get commonPuzzle;

  /// No description provided for @g31Objective.
  ///
  /// In en, this message translates to:
  /// **'Work out which digit each letter stands for so the sum comes out.'**
  String get g31Objective;

  /// No description provided for @g31Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a letter, then tap a digit to assign it.'**
  String get g31Rule1;

  /// No description provided for @g31Rule2.
  ///
  /// In en, this message translates to:
  /// **'Every letter takes a different digit.'**
  String get g31Rule2;

  /// No description provided for @g31Rule3.
  ///
  /// In en, this message translates to:
  /// **'No word may begin with zero.'**
  String get g31Rule3;

  /// No description provided for @g31Rule4.
  ///
  /// In en, this message translates to:
  /// **'The puzzle is done when the addition is correct.'**
  String get g31Rule4;

  /// No description provided for @g31Tip1.
  ///
  /// In en, this message translates to:
  /// **'The leading letter of a longer answer is almost always 1.'**
  String get g31Tip1;

  /// No description provided for @g31Tip2.
  ///
  /// In en, this message translates to:
  /// **'Work the rightmost column first — it has no carry coming in.'**
  String get g31Tip2;

  /// No description provided for @g31ChoosePuzzle.
  ///
  /// In en, this message translates to:
  /// **'Choose puzzle'**
  String get g31ChoosePuzzle;

  /// No description provided for @g31RevealLetter.
  ///
  /// In en, this message translates to:
  /// **'Reveal one letter'**
  String get g31RevealLetter;

  /// No description provided for @g31Letters.
  ///
  /// In en, this message translates to:
  /// **'Letters'**
  String get g31Letters;

  /// No description provided for @g31Solved.
  ///
  /// In en, this message translates to:
  /// **'{puzzle} — solved'**
  String g31Solved(Object puzzle);

  /// No description provided for @g31PuzzleLabel.
  ///
  /// In en, this message translates to:
  /// **'Puzzle: {puzzle}'**
  String g31PuzzleLabel(Object puzzle);

  /// No description provided for @g31AssignAll.
  ///
  /// In en, this message translates to:
  /// **'Assign every letter to check the sum.'**
  String get g31AssignAll;

  /// No description provided for @g31Correct.
  ///
  /// In en, this message translates to:
  /// **'{total} — correct'**
  String g31Correct(Object total);

  /// No description provided for @g31Wrong.
  ///
  /// In en, this message translates to:
  /// **'{total}, but the answer reads {target}'**
  String g31Wrong(Object total, Object target);

  /// No description provided for @g31Letter.
  ///
  /// In en, this message translates to:
  /// **'Letter {letter}'**
  String g31Letter(Object letter);

  /// No description provided for @g31Unassigned.
  ///
  /// In en, this message translates to:
  /// **'unassigned'**
  String get g31Unassigned;

  /// No description provided for @g31InUse.
  ///
  /// In en, this message translates to:
  /// **'in use'**
  String get g31InUse;

  /// No description provided for @g32Objective.
  ///
  /// In en, this message translates to:
  /// **'Arrange the numbers so every row, column and both diagonals add up to the same total.'**
  String get g32Objective;

  /// No description provided for @g32Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a square, then tap a number to place it.'**
  String get g32Rule1;

  /// No description provided for @g32Rule2.
  ///
  /// In en, this message translates to:
  /// **'Each number is used exactly once.'**
  String get g32Rule2;

  /// No description provided for @g32Rule3.
  ///
  /// In en, this message translates to:
  /// **'Dark squares were dealt for you and cannot be moved.'**
  String get g32Rule3;

  /// No description provided for @g32Rule4.
  ///
  /// In en, this message translates to:
  /// **'A number already on the board moves when you place it again.'**
  String get g32Rule4;

  /// No description provided for @g32Tip1.
  ///
  /// In en, this message translates to:
  /// **'The middle square of a 3×3 is always the middle number, 5.'**
  String get g32Tip1;

  /// No description provided for @g32Tip2.
  ///
  /// In en, this message translates to:
  /// **'A line that is already full and wrong will show in red.'**
  String get g32Tip2;

  /// No description provided for @g32LevelOption.
  ///
  /// In en, this message translates to:
  /// **'{rows}×{cols} · sums to {total}'**
  String g32LevelOption(Object rows, Object cols, Object total);

  /// No description provided for @g32FillOne.
  ///
  /// In en, this message translates to:
  /// **'Fill one square'**
  String get g32FillOne;

  /// No description provided for @commonPlaced.
  ///
  /// In en, this message translates to:
  /// **'Placed'**
  String get commonPlaced;

  /// No description provided for @g32Lines.
  ///
  /// In en, this message translates to:
  /// **'Lines'**
  String get g32Lines;

  /// No description provided for @g32Won.
  ///
  /// In en, this message translates to:
  /// **'Every line sums to {total}'**
  String g32Won(Object total);

  /// No description provided for @g32MustSum.
  ///
  /// In en, this message translates to:
  /// **'Every line must sum to {total}.'**
  String g32MustSum(Object total);

  /// No description provided for @g32Given.
  ///
  /// In en, this message translates to:
  /// **'given'**
  String get g32Given;

  /// No description provided for @g32LineWrong.
  ///
  /// In en, this message translates to:
  /// **'line wrong'**
  String get g32LineWrong;

  /// No description provided for @g32Number.
  ///
  /// In en, this message translates to:
  /// **'Number {number}'**
  String g32Number(Object number);

  /// No description provided for @g32PlacedState.
  ///
  /// In en, this message translates to:
  /// **'placed'**
  String get g32PlacedState;

  /// No description provided for @g33Objective.
  ///
  /// In en, this message translates to:
  /// **'Work out what the circuit outputs for the inputs you are dealt.'**
  String get g33Objective;

  /// No description provided for @g33Rule1.
  ///
  /// In en, this message translates to:
  /// **'Each round deals the input bits. Trace them through the gates.'**
  String get g33Rule1;

  /// No description provided for @g33Rule2.
  ///
  /// In en, this message translates to:
  /// **'Then predict the output: tap 0 or 1.'**
  String get g33Rule2;

  /// No description provided for @g33Rule3.
  ///
  /// In en, this message translates to:
  /// **'Once you answer, the wires light up and show what really happened.'**
  String get g33Rule3;

  /// No description provided for @g33Rule4.
  ///
  /// In en, this message translates to:
  /// **'Right answers in a row build a streak. After the {count} hand-made circuits comes Random circuit: a new one every round.'**
  String g33Rule4(Object count);

  /// No description provided for @g33Tip1.
  ///
  /// In en, this message translates to:
  /// **'Work top to bottom, writing down each wire as you go.'**
  String get g33Tip1;

  /// No description provided for @g33Tip2.
  ///
  /// In en, this message translates to:
  /// **'NAND and NOR are just AND and OR with the answer flipped.'**
  String get g33Tip2;

  /// No description provided for @g33ChooseCircuit.
  ///
  /// In en, this message translates to:
  /// **'Choose circuit'**
  String get g33ChooseCircuit;

  /// No description provided for @g33RandomOption.
  ///
  /// In en, this message translates to:
  /// **'Random circuit (new every round)'**
  String get g33RandomOption;

  /// No description provided for @g33RandomCircuit.
  ///
  /// In en, this message translates to:
  /// **'Random circuit'**
  String get g33RandomCircuit;

  /// No description provided for @g33HalfAdder.
  ///
  /// In en, this message translates to:
  /// **'Half adder carry: {formula}'**
  String g33HalfAdder(Object formula);

  /// No description provided for @g33Majority.
  ///
  /// In en, this message translates to:
  /// **'Majority: two or more inputs are 1'**
  String get g33Majority;

  /// No description provided for @g33Correct.
  ///
  /// In en, this message translates to:
  /// **'Correct — the output is {value}'**
  String g33Correct(Object value);

  /// No description provided for @g33WrongOutput.
  ///
  /// In en, this message translates to:
  /// **'The output is {value}, not {guess}'**
  String g33WrongOutput(Object value, Object guess);

  /// No description provided for @g33NextCircuit.
  ///
  /// In en, this message translates to:
  /// **'Next Circuit'**
  String get g33NextCircuit;

  /// No description provided for @g33Depth.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Depth {depth} · {count} gate} other{Depth {depth} · {count} gates}}'**
  String g33Depth(num count, Object depth);

  /// No description provided for @g33Another.
  ///
  /// In en, this message translates to:
  /// **'Another circuit'**
  String get g33Another;

  /// No description provided for @g33NewInputs.
  ///
  /// In en, this message translates to:
  /// **'New inputs, same circuit'**
  String get g33NewInputs;

  /// No description provided for @g33Input.
  ///
  /// In en, this message translates to:
  /// **'Input {name}, {value}'**
  String g33Input(Object name, Object value);

  /// No description provided for @g33Step.
  ///
  /// In en, this message translates to:
  /// **'{wire}: {gate} of {inputs}'**
  String g33Step(Object wire, Object gate, Object inputs);

  /// No description provided for @g33TwoInputs.
  ///
  /// In en, this message translates to:
  /// **'{a} and {b}'**
  String g33TwoInputs(Object a, Object b);

  /// No description provided for @g33Question.
  ///
  /// In en, this message translates to:
  /// **'What does the circuit output?'**
  String get g33Question;

  /// No description provided for @g33Answer.
  ///
  /// In en, this message translates to:
  /// **'Answer {value}'**
  String g33Answer(Object value);

  /// No description provided for @g33HintAnd.
  ///
  /// In en, this message translates to:
  /// **'Output is 1 only when both inputs are 1.'**
  String get g33HintAnd;

  /// No description provided for @g33HintOr.
  ///
  /// In en, this message translates to:
  /// **'Output is 1 when at least one input is 1.'**
  String get g33HintOr;

  /// No description provided for @g33HintNot.
  ///
  /// In en, this message translates to:
  /// **'Output is the inverse of A. B is not connected.'**
  String get g33HintNot;

  /// No description provided for @g33HintXor.
  ///
  /// In en, this message translates to:
  /// **'Output is 1 when the inputs differ.'**
  String get g33HintXor;

  /// No description provided for @g33HintNand.
  ///
  /// In en, this message translates to:
  /// **'Output is 0 only when both inputs are 1.'**
  String get g33HintNand;

  /// No description provided for @g33HintAndOr.
  ///
  /// In en, this message translates to:
  /// **'AND the first two, then OR that with C.'**
  String get g33HintAndOr;

  /// No description provided for @g33HintAndBOrC.
  ///
  /// In en, this message translates to:
  /// **'OR the last two, then AND that with A.'**
  String get g33HintAndBOrC;

  /// No description provided for @g33HintNotXor.
  ///
  /// In en, this message translates to:
  /// **'Invert A first, then XOR the result with B.'**
  String get g33HintNotXor;

  /// No description provided for @g33HintXorNotC.
  ///
  /// In en, this message translates to:
  /// **'A and B must differ, and C must be 0.'**
  String get g33HintXorNotC;

  /// No description provided for @g33HintNor.
  ///
  /// In en, this message translates to:
  /// **'NOR is 1 only when both of its inputs are 0.'**
  String get g33HintNor;

  /// No description provided for @g33HintHalfAdder.
  ///
  /// In en, this message translates to:
  /// **'A must be 1, and exactly one of B or C.'**
  String get g33HintHalfAdder;

  /// No description provided for @g33HintMajority.
  ///
  /// In en, this message translates to:
  /// **'Output is 1 when at least two of the three inputs are 1.'**
  String get g33HintMajority;

  /// No description provided for @g33HintRandom.
  ///
  /// In en, this message translates to:
  /// **'Work one gate at a time, writing each wire down.'**
  String get g33HintRandom;

  /// No description provided for @g34Objective.
  ///
  /// In en, this message translates to:
  /// **'Take objects from the piles. Who takes the last one is set by the rule you choose.'**
  String get g34Objective;

  /// No description provided for @g34Rule1.
  ///
  /// In en, this message translates to:
  /// **'On your turn, take any number of objects from a single pile.'**
  String get g34Rule1;

  /// No description provided for @g34Rule2.
  ///
  /// In en, this message translates to:
  /// **'You must take at least one.'**
  String get g34Rule2;

  /// No description provided for @g34Rule3.
  ///
  /// In en, this message translates to:
  /// **'The computer plays perfect Nim — it never misses a win.'**
  String get g34Rule3;

  /// No description provided for @g34Rule4.
  ///
  /// In en, this message translates to:
  /// **'Switch between “last one wins” and “last one loses” from the menu.'**
  String get g34Rule4;

  /// No description provided for @g34Tip1.
  ///
  /// In en, this message translates to:
  /// **'A position is lost for you when every pile XORed together is zero.'**
  String get g34Tip1;

  /// No description provided for @g34Tip2.
  ///
  /// In en, this message translates to:
  /// **'Try to hand the computer a balanced position rather than take greedily.'**
  String get g34Tip2;

  /// No description provided for @g34TakeFrom.
  ///
  /// In en, this message translates to:
  /// **'Take from pile {pile}.'**
  String g34TakeFrom(Object pile);

  /// No description provided for @g34ComputerTook.
  ///
  /// In en, this message translates to:
  /// **'The computer took {count} from pile {pile}.'**
  String g34ComputerTook(Object count, Object pile);

  /// No description provided for @g34TapPile.
  ///
  /// In en, this message translates to:
  /// **'Tap a pile to take from it.'**
  String get g34TapPile;

  /// No description provided for @g34ScoringRule.
  ///
  /// In en, this message translates to:
  /// **'Scoring rule'**
  String get g34ScoringRule;

  /// No description provided for @g34Left.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get g34Left;

  /// No description provided for @g34WonBanner.
  ///
  /// In en, this message translates to:
  /// **'You beat a perfect player'**
  String get g34WonBanner;

  /// No description provided for @g34LostNormal.
  ///
  /// In en, this message translates to:
  /// **'The computer took the last object'**
  String get g34LostNormal;

  /// No description provided for @g34LostMisere.
  ///
  /// In en, this message translates to:
  /// **'You were left with the last object'**
  String get g34LostMisere;

  /// No description provided for @g34Pile.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Pile {pile}, {count} object} other{Pile {pile}, {count} objects}}'**
  String g34Pile(num count, Object pile);

  /// No description provided for @g34Take.
  ///
  /// In en, this message translates to:
  /// **'Take {count}'**
  String g34Take(Object count);

  /// No description provided for @g34RuleNormal.
  ///
  /// In en, this message translates to:
  /// **'Last one wins'**
  String get g34RuleNormal;

  /// No description provided for @g34RuleNormalDesc.
  ///
  /// In en, this message translates to:
  /// **'Take the final object to win.'**
  String get g34RuleNormalDesc;

  /// No description provided for @g34RuleMisere.
  ///
  /// In en, this message translates to:
  /// **'Last one loses'**
  String get g34RuleMisere;

  /// No description provided for @g34RuleMisereDesc.
  ///
  /// In en, this message translates to:
  /// **'Whoever is forced to take the final object loses.'**
  String get g34RuleMisereDesc;

  /// No description provided for @g35Objective.
  ///
  /// In en, this message translates to:
  /// **'Close more boxes than the computer.'**
  String get g35Objective;

  /// No description provided for @g35Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap between two dots to draw the edge nearest your finger.'**
  String get g35Rule1;

  /// No description provided for @g35Rule2.
  ///
  /// In en, this message translates to:
  /// **'Closing the fourth side of a box claims it — and you go again.'**
  String get g35Rule2;

  /// No description provided for @g35Rule3.
  ///
  /// In en, this message translates to:
  /// **'The game ends when every edge is drawn.'**
  String get g35Rule3;

  /// No description provided for @g35Rule4.
  ///
  /// In en, this message translates to:
  /// **'Most boxes wins.'**
  String get g35Rule4;

  /// No description provided for @g35Tip1.
  ///
  /// In en, this message translates to:
  /// **'Avoid drawing the third side of a box: it hands the box over.'**
  String get g35Tip1;

  /// No description provided for @g35Tip2.
  ///
  /// In en, this message translates to:
  /// **'Late on, opening the shortest chain gives away the fewest boxes.'**
  String get g35Tip2;

  /// No description provided for @g35YourTurn.
  ///
  /// In en, this message translates to:
  /// **'Your turn — tap between two dots.'**
  String get g35YourTurn;

  /// No description provided for @g35Level.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Level at {count} box each} other{Level at {count} boxes each}}'**
  String g35Level(num count);

  /// No description provided for @g35EdgeAcross.
  ///
  /// In en, this message translates to:
  /// **'Edge across from row {row}, column {col}'**
  String g35EdgeAcross(Object row, Object col);

  /// No description provided for @g35EdgeDown.
  ///
  /// In en, this message translates to:
  /// **'Edge down from row {row}, column {col}'**
  String g35EdgeDown(Object row, Object col);

  /// No description provided for @g35Drawn.
  ///
  /// In en, this message translates to:
  /// **'drawn'**
  String get g35Drawn;

  /// No description provided for @g35Open.
  ///
  /// In en, this message translates to:
  /// **'open'**
  String get g35Open;

  /// No description provided for @g36Objective.
  ///
  /// In en, this message translates to:
  /// **'Get your marks in a line before the computer does.'**
  String get g36Objective;

  /// No description provided for @g36Rule1.
  ///
  /// In en, this message translates to:
  /// **'You are X and always move first.'**
  String get g36Rule1;

  /// No description provided for @g36Rule2.
  ///
  /// In en, this message translates to:
  /// **'Tap an empty square to place your mark.'**
  String get g36Rule2;

  /// No description provided for @g36Rule3.
  ///
  /// In en, this message translates to:
  /// **'Classic needs three in a row; Gomoku needs four on a 5×5 board.'**
  String get g36Rule3;

  /// No description provided for @g36Rule4.
  ///
  /// In en, this message translates to:
  /// **'A line may run across, down or diagonally.'**
  String get g36Rule4;

  /// No description provided for @g36Tip1.
  ///
  /// In en, this message translates to:
  /// **'The 3×3 computer plays perfectly — the best you can force is a draw.'**
  String get g36Tip1;

  /// No description provided for @g36Tip2.
  ///
  /// In en, this message translates to:
  /// **'On 3×3, taking the centre first is the strongest opening.'**
  String get g36Tip2;

  /// No description provided for @g36YourTurn.
  ///
  /// In en, this message translates to:
  /// **'Your turn — you are X.'**
  String get g36YourTurn;

  /// No description provided for @g36Variant.
  ///
  /// In en, this message translates to:
  /// **'Variant'**
  String get g36Variant;

  /// No description provided for @g36WinDrawLoss.
  ///
  /// In en, this message translates to:
  /// **'W/D/L'**
  String get g36WinDrawLoss;

  /// No description provided for @g36DrawBanner.
  ///
  /// In en, this message translates to:
  /// **'Nobody could force a line'**
  String get g36DrawBanner;

  /// No description provided for @g36Won.
  ///
  /// In en, this message translates to:
  /// **'You got there first'**
  String get g36Won;

  /// No description provided for @g36Lost.
  ///
  /// In en, this message translates to:
  /// **'The computer got there first'**
  String get g36Lost;

  /// No description provided for @g36Gomoku.
  ///
  /// In en, this message translates to:
  /// **'Gomoku 5×5'**
  String get g36Gomoku;

  /// No description provided for @g37Objective.
  ///
  /// In en, this message translates to:
  /// **'Get five of your stones in a row before the computer does.'**
  String get g37Objective;

  /// No description provided for @g37Rule1.
  ///
  /// In en, this message translates to:
  /// **'You are black (●) and always move first.'**
  String get g37Rule1;

  /// No description provided for @g37Rule2.
  ///
  /// In en, this message translates to:
  /// **'Tap an intersection to place a stone.'**
  String get g37Rule2;

  /// No description provided for @g37Rule3.
  ///
  /// In en, this message translates to:
  /// **'A line of five may run across, down or diagonally.'**
  String get g37Rule3;

  /// No description provided for @g37Rule4.
  ///
  /// In en, this message translates to:
  /// **'Stones are never captured or removed.'**
  String get g37Rule4;

  /// No description provided for @g37Tip1.
  ///
  /// In en, this message translates to:
  /// **'An open three — three stones with space at both ends — becomes an unstoppable four if it is ignored.'**
  String get g37Tip1;

  /// No description provided for @g37Tip2.
  ///
  /// In en, this message translates to:
  /// **'Watch both ends of every line you build; a run walled off on both sides can never reach five.'**
  String get g37Tip2;

  /// No description provided for @g37Tip3.
  ///
  /// In en, this message translates to:
  /// **'Undo takes back your move and the computer’s reply together.'**
  String get g37Tip3;

  /// No description provided for @g37Full.
  ///
  /// In en, this message translates to:
  /// **'The board is full — a draw.'**
  String get g37Full;

  /// No description provided for @g37WinLoss.
  ///
  /// In en, this message translates to:
  /// **'W/L'**
  String get g37WinLoss;

  /// No description provided for @g37DrawBanner.
  ///
  /// In en, this message translates to:
  /// **'Neither side could make five'**
  String get g37DrawBanner;

  /// No description provided for @g37Won.
  ///
  /// In en, this message translates to:
  /// **'Five in a row'**
  String get g37Won;

  /// No description provided for @g37Lost.
  ///
  /// In en, this message translates to:
  /// **'The computer got five first'**
  String get g37Lost;

  /// No description provided for @g37BlackStone.
  ///
  /// In en, this message translates to:
  /// **'black stone'**
  String get g37BlackStone;

  /// No description provided for @g37WhiteStone.
  ///
  /// In en, this message translates to:
  /// **'white stone'**
  String get g37WhiteStone;

  /// No description provided for @g38Objective.
  ///
  /// In en, this message translates to:
  /// **'Finish with more discs on the board than the computer.'**
  String get g38Objective;

  /// No description provided for @g38Rule1.
  ///
  /// In en, this message translates to:
  /// **'You are black (●) and always move first.'**
  String get g38Rule1;

  /// No description provided for @g38Rule2.
  ///
  /// In en, this message translates to:
  /// **'A move must trap a line of the computer’s discs between the disc you place and one of your own.'**
  String get g38Rule2;

  /// No description provided for @g38Rule3.
  ///
  /// In en, this message translates to:
  /// **'Every trapped disc flips to your colour, in all directions at once.'**
  String get g38Rule3;

  /// No description provided for @g38Rule4.
  ///
  /// In en, this message translates to:
  /// **'With no legal move you pass, and the other side plays again.'**
  String get g38Rule4;

  /// No description provided for @g38Rule5.
  ///
  /// In en, this message translates to:
  /// **'The game ends when neither side can move.'**
  String get g38Rule5;

  /// No description provided for @g38Tip1.
  ///
  /// In en, this message translates to:
  /// **'Corners can never be flipped back — they are the strongest squares on the board.'**
  String get g38Tip1;

  /// No description provided for @g38Tip2.
  ///
  /// In en, this message translates to:
  /// **'Avoid the squares next to an empty corner; they usually hand it over.'**
  String get g38Tip2;

  /// No description provided for @g38Tip3.
  ///
  /// In en, this message translates to:
  /// **'Holding a big lead early is a trap. Fewer discs mid-game often means more choices later.'**
  String get g38Tip3;

  /// No description provided for @g38DrawEach.
  ///
  /// In en, this message translates to:
  /// **'A draw — {count} each.'**
  String g38DrawEach(Object count);

  /// No description provided for @g38YouWin.
  ///
  /// In en, this message translates to:
  /// **'You win {you}–{cpu}.'**
  String g38YouWin(Object you, Object cpu);

  /// No description provided for @g38ComputerWins.
  ///
  /// In en, this message translates to:
  /// **'The computer wins {cpu}–{you}.'**
  String g38ComputerWins(Object cpu, Object you);

  /// No description provided for @g38Passed.
  ///
  /// In en, this message translates to:
  /// **'The computer had no move — your turn again.'**
  String get g38Passed;

  /// No description provided for @g38DrawBanner.
  ///
  /// In en, this message translates to:
  /// **'The board split evenly'**
  String get g38DrawBanner;

  /// No description provided for @g38Won.
  ///
  /// In en, this message translates to:
  /// **'You finished with more discs'**
  String get g38Won;

  /// No description provided for @g38Lost.
  ///
  /// In en, this message translates to:
  /// **'The computer finished with more discs'**
  String get g38Lost;

  /// No description provided for @g38BlackDisc.
  ///
  /// In en, this message translates to:
  /// **'black disc'**
  String get g38BlackDisc;

  /// No description provided for @g38WhiteDisc.
  ///
  /// In en, this message translates to:
  /// **'white disc'**
  String get g38WhiteDisc;

  /// No description provided for @g38Playable.
  ///
  /// In en, this message translates to:
  /// **'playable'**
  String get g38Playable;

  /// No description provided for @g39Objective.
  ///
  /// In en, this message translates to:
  /// **'Find the move that forces checkmate. White always moves first.'**
  String get g39Objective;

  /// No description provided for @g39Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap one of your pieces, then tap where it should go.'**
  String get g39Rule1;

  /// No description provided for @g39Rule2.
  ///
  /// In en, this message translates to:
  /// **'The squares it can legally reach are marked.'**
  String get g39Rule2;

  /// No description provided for @g39Rule3.
  ///
  /// In en, this message translates to:
  /// **'A mate-in-1 needs a single move; a mate-in-2 needs a second after Black replies.'**
  String get g39Rule3;

  /// No description provided for @g39Rule4.
  ///
  /// In en, this message translates to:
  /// **'Any move that actually mates is accepted, not just one stored answer.'**
  String get g39Rule4;

  /// No description provided for @g39Tip1.
  ///
  /// In en, this message translates to:
  /// **'Look for checks first, then ask which of them the king cannot answer.'**
  String get g39Tip1;

  /// No description provided for @g39Tip2.
  ///
  /// In en, this message translates to:
  /// **'A king with no escape squares is often mated by a piece its own pieces are blocking in.'**
  String get g39Tip2;

  /// No description provided for @g39Tip3.
  ///
  /// In en, this message translates to:
  /// **'Reveal plays the solution out if you would rather see it.'**
  String get g39Tip3;

  /// No description provided for @g39Solved.
  ///
  /// In en, this message translates to:
  /// **'Checkmate — well played.'**
  String get g39Solved;

  /// No description provided for @g39FinishIt.
  ///
  /// In en, this message translates to:
  /// **'Now finish it.'**
  String get g39FinishIt;

  /// No description provided for @g39Replied.
  ///
  /// In en, this message translates to:
  /// **'Black replied {move}. Now finish it.'**
  String g39Replied(Object move);

  /// No description provided for @g39Wrong.
  ///
  /// In en, this message translates to:
  /// **'Not that one — try again.'**
  String get g39Wrong;

  /// No description provided for @g39Puzzles.
  ///
  /// In en, this message translates to:
  /// **'Puzzles'**
  String get g39Puzzles;

  /// No description provided for @g39AllOption.
  ///
  /// In en, this message translates to:
  /// **'All puzzles ({count})'**
  String g39AllOption(Object count);

  /// No description provided for @g39MateIn1Option.
  ///
  /// In en, this message translates to:
  /// **'Mate in one ({count})'**
  String g39MateIn1Option(Object count);

  /// No description provided for @g39MateIn2Option.
  ///
  /// In en, this message translates to:
  /// **'Mate in two — harder ({count})'**
  String g39MateIn2Option(Object count);

  /// No description provided for @g39Reveal.
  ///
  /// In en, this message translates to:
  /// **'Reveal the solution'**
  String get g39Reveal;

  /// No description provided for @g39MateIn1.
  ///
  /// In en, this message translates to:
  /// **'Mate in one'**
  String get g39MateIn1;

  /// No description provided for @g39MateIn2.
  ///
  /// In en, this message translates to:
  /// **'Mate in two'**
  String get g39MateIn2;

  /// No description provided for @commonPuzzlePrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous puzzle'**
  String get commonPuzzlePrevious;

  /// No description provided for @commonPuzzleNext.
  ///
  /// In en, this message translates to:
  /// **'Next puzzle'**
  String get commonPuzzleNext;

  /// No description provided for @g39Title1.
  ///
  /// In en, this message translates to:
  /// **'Mate in 1 — {piece}'**
  String g39Title1(Object piece);

  /// No description provided for @g39Title2.
  ///
  /// In en, this message translates to:
  /// **'Mate in 2 — {piece}'**
  String g39Title2(Object piece);

  /// No description provided for @g39Hint1.
  ///
  /// In en, this message translates to:
  /// **'Key piece: {piece} on {square}. One of its moves ends it immediately.'**
  String g39Hint1(Object piece, Object square);

  /// No description provided for @g39Hint2.
  ///
  /// In en, this message translates to:
  /// **'Key piece: {piece} on {square}. Start with it — every black reply runs into mate.'**
  String g39Hint2(Object piece, Object square);

  /// No description provided for @g39King.
  ///
  /// In en, this message translates to:
  /// **'King'**
  String get g39King;

  /// No description provided for @g39Queen.
  ///
  /// In en, this message translates to:
  /// **'Queen'**
  String get g39Queen;

  /// No description provided for @g39Rook.
  ///
  /// In en, this message translates to:
  /// **'Rook'**
  String get g39Rook;

  /// No description provided for @g39Bishop.
  ///
  /// In en, this message translates to:
  /// **'Bishop'**
  String get g39Bishop;

  /// No description provided for @g39Knight.
  ///
  /// In en, this message translates to:
  /// **'Knight'**
  String get g39Knight;

  /// No description provided for @g39Pawn.
  ///
  /// In en, this message translates to:
  /// **'Pawn'**
  String get g39Pawn;

  /// No description provided for @g39WhiteKing.
  ///
  /// In en, this message translates to:
  /// **'white king'**
  String get g39WhiteKing;

  /// No description provided for @g39WhiteQueen.
  ///
  /// In en, this message translates to:
  /// **'white queen'**
  String get g39WhiteQueen;

  /// No description provided for @g39WhiteRook.
  ///
  /// In en, this message translates to:
  /// **'white rook'**
  String get g39WhiteRook;

  /// No description provided for @g39WhiteBishop.
  ///
  /// In en, this message translates to:
  /// **'white bishop'**
  String get g39WhiteBishop;

  /// No description provided for @g39WhiteKnight.
  ///
  /// In en, this message translates to:
  /// **'white knight'**
  String get g39WhiteKnight;

  /// No description provided for @g39WhitePawn.
  ///
  /// In en, this message translates to:
  /// **'white pawn'**
  String get g39WhitePawn;

  /// No description provided for @g39BlackKing.
  ///
  /// In en, this message translates to:
  /// **'black king'**
  String get g39BlackKing;

  /// No description provided for @g39BlackQueen.
  ///
  /// In en, this message translates to:
  /// **'black queen'**
  String get g39BlackQueen;

  /// No description provided for @g39BlackRook.
  ///
  /// In en, this message translates to:
  /// **'black rook'**
  String get g39BlackRook;

  /// No description provided for @g39BlackBishop.
  ///
  /// In en, this message translates to:
  /// **'black bishop'**
  String get g39BlackBishop;

  /// No description provided for @g39BlackKnight.
  ///
  /// In en, this message translates to:
  /// **'black knight'**
  String get g39BlackKnight;

  /// No description provided for @g39BlackPawn.
  ///
  /// In en, this message translates to:
  /// **'black pawn'**
  String get g39BlackPawn;

  /// No description provided for @g40Objective.
  ///
  /// In en, this message translates to:
  /// **'Take every one of the computer’s pieces, or leave it with no move.'**
  String get g40Objective;

  /// No description provided for @g40Rule1.
  ///
  /// In en, this message translates to:
  /// **'You are red and move first, up the board.'**
  String get g40Rule1;

  /// No description provided for @g40Rule2.
  ///
  /// In en, this message translates to:
  /// **'Pieces move one square diagonally onto a dark square.'**
  String get g40Rule2;

  /// No description provided for @g40Rule3.
  ///
  /// In en, this message translates to:
  /// **'Jump an adjacent enemy piece to capture it.'**
  String get g40Rule3;

  /// No description provided for @g40Rule4.
  ///
  /// In en, this message translates to:
  /// **'Capturing is compulsory — if a jump exists you must take it.'**
  String get g40Rule4;

  /// No description provided for @g40Rule5.
  ///
  /// In en, this message translates to:
  /// **'A jump that can continue must continue, in the same turn.'**
  String get g40Rule5;

  /// No description provided for @g40Rule6.
  ///
  /// In en, this message translates to:
  /// **'Reaching the far row crowns a piece, and a king moves both ways.'**
  String get g40Rule6;

  /// No description provided for @g40Tip1.
  ///
  /// In en, this message translates to:
  /// **'Because captures are forced, offering a piece can drag the computer somewhere it did not want to go.'**
  String get g40Tip1;

  /// No description provided for @g40Tip2.
  ///
  /// In en, this message translates to:
  /// **'Holding your back row stops the computer crowning.'**
  String get g40Tip2;

  /// No description provided for @g40Tip3.
  ///
  /// In en, this message translates to:
  /// **'With no capture or man move for 80 turns the game is a draw.'**
  String get g40Tip3;

  /// No description provided for @g40DrawStatus.
  ///
  /// In en, this message translates to:
  /// **'A draw — no progress for a while.'**
  String get g40DrawStatus;

  /// No description provided for @g40KeepJumping.
  ///
  /// In en, this message translates to:
  /// **'Keep jumping — you must.'**
  String get g40KeepJumping;

  /// No description provided for @g40MustCapture.
  ///
  /// In en, this message translates to:
  /// **'You must capture.'**
  String get g40MustCapture;

  /// No description provided for @g40YourTurn.
  ///
  /// In en, this message translates to:
  /// **'Your turn — you are red.'**
  String get g40YourTurn;

  /// No description provided for @g40DrawBanner.
  ///
  /// In en, this message translates to:
  /// **'Neither side could make progress'**
  String get g40DrawBanner;

  /// No description provided for @g40Won.
  ///
  /// In en, this message translates to:
  /// **'You cleared the board'**
  String get g40Won;

  /// No description provided for @g40Lost.
  ///
  /// In en, this message translates to:
  /// **'The computer cleared the board'**
  String get g40Lost;

  /// No description provided for @g40RedPiece.
  ///
  /// In en, this message translates to:
  /// **'red piece'**
  String get g40RedPiece;

  /// No description provided for @g40RedKing.
  ///
  /// In en, this message translates to:
  /// **'red king'**
  String get g40RedKing;

  /// No description provided for @g40BlackPiece.
  ///
  /// In en, this message translates to:
  /// **'black piece'**
  String get g40BlackPiece;

  /// No description provided for @g40BlackKing.
  ///
  /// In en, this message translates to:
  /// **'black king'**
  String get g40BlackKing;

  /// No description provided for @g40Movable.
  ///
  /// In en, this message translates to:
  /// **'movable'**
  String get g40Movable;

  /// No description provided for @commonColumn.
  ///
  /// In en, this message translates to:
  /// **'Column {column}'**
  String commonColumn(Object column);

  /// No description provided for @commonColumnCard.
  ///
  /// In en, this message translates to:
  /// **'Column {column} card {position}'**
  String commonColumnCard(Object column, Object position);

  /// No description provided for @commonFaceDown.
  ///
  /// In en, this message translates to:
  /// **'face down'**
  String get commonFaceDown;

  /// No description provided for @commonFoundation.
  ///
  /// In en, this message translates to:
  /// **'Foundation {suit}'**
  String commonFoundation(Object suit);

  /// No description provided for @commonCardName.
  ///
  /// In en, this message translates to:
  /// **'{rank} of {suit}'**
  String commonCardName(Object rank, Object suit);

  /// No description provided for @commonRankAce.
  ///
  /// In en, this message translates to:
  /// **'Ace'**
  String get commonRankAce;

  /// No description provided for @commonRankJack.
  ///
  /// In en, this message translates to:
  /// **'Jack'**
  String get commonRankJack;

  /// No description provided for @commonRankQueen.
  ///
  /// In en, this message translates to:
  /// **'Queen'**
  String get commonRankQueen;

  /// No description provided for @commonRankKing.
  ///
  /// In en, this message translates to:
  /// **'King'**
  String get commonRankKing;

  /// No description provided for @commonSuitSpades.
  ///
  /// In en, this message translates to:
  /// **'spades'**
  String get commonSuitSpades;

  /// No description provided for @commonSuitHearts.
  ///
  /// In en, this message translates to:
  /// **'hearts'**
  String get commonSuitHearts;

  /// No description provided for @commonSuitDiamonds.
  ///
  /// In en, this message translates to:
  /// **'diamonds'**
  String get commonSuitDiamonds;

  /// No description provided for @commonSuitClubs.
  ///
  /// In en, this message translates to:
  /// **'clubs'**
  String get commonSuitClubs;

  /// No description provided for @commonHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get commonHome;

  /// No description provided for @commonNewDeal.
  ///
  /// In en, this message translates to:
  /// **'New Deal'**
  String get commonNewDeal;

  /// No description provided for @commonAllFoundations.
  ///
  /// In en, this message translates to:
  /// **'All four foundations complete.'**
  String get commonAllFoundations;

  /// No description provided for @commonTapDestination.
  ///
  /// In en, this message translates to:
  /// **'Tap where the card should go.'**
  String get commonTapDestination;

  /// No description provided for @commonHint.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get commonHint;

  /// No description provided for @commonOpponent.
  ///
  /// In en, this message translates to:
  /// **'Opponent'**
  String get commonOpponent;

  /// No description provided for @commonPlayingLevel.
  ///
  /// In en, this message translates to:
  /// **'Playing {level}'**
  String commonPlayingLevel(Object level);

  /// No description provided for @commonNotRecordedHint.
  ///
  /// In en, this message translates to:
  /// **'Not recorded — you used a hint'**
  String get commonNotRecordedHint;

  /// No description provided for @commonLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get commonLeft;

  /// No description provided for @commonGiven.
  ///
  /// In en, this message translates to:
  /// **'given'**
  String get commonGiven;

  /// No description provided for @commonPlayable.
  ///
  /// In en, this message translates to:
  /// **'playable'**
  String get commonPlayable;

  /// No description provided for @g41Objective.
  ///
  /// In en, this message translates to:
  /// **'Clear all 144 tiles by taking matching pairs.'**
  String get g41Objective;

  /// No description provided for @g41Rule1.
  ///
  /// In en, this message translates to:
  /// **'A tile is free when nothing rests on it and its left or right side is clear.'**
  String get g41Rule1;

  /// No description provided for @g41Rule2.
  ///
  /// In en, this message translates to:
  /// **'Tap two free tiles of the same kind to take them.'**
  String get g41Rule2;

  /// No description provided for @g41Rule3.
  ///
  /// In en, this message translates to:
  /// **'Any flower matches any other flower, and any season any season.'**
  String get g41Rule3;

  /// No description provided for @g41Rule4.
  ///
  /// In en, this message translates to:
  /// **'Shuffle redeals the tiles still on the board when you run out.'**
  String get g41Rule4;

  /// No description provided for @g41Tip1.
  ///
  /// In en, this message translates to:
  /// **'Every deal can be cleared, but not every legal move leads to a win.'**
  String get g41Tip1;

  /// No description provided for @g41Tip2.
  ///
  /// In en, this message translates to:
  /// **'Take tiles from the top and the ends first — they unlock the most.'**
  String get g41Tip2;

  /// No description provided for @g41Tip3.
  ///
  /// In en, this message translates to:
  /// **'Undo steps back if you strand yourself; a hint shows a pair that still leads to a finish.'**
  String get g41Tip3;

  /// No description provided for @g41Cleared.
  ///
  /// In en, this message translates to:
  /// **'Board cleared.'**
  String get g41Cleared;

  /// No description provided for @g41NoMovesUndo.
  ///
  /// In en, this message translates to:
  /// **'No moves left — undo or shuffle.'**
  String get g41NoMovesUndo;

  /// No description provided for @g41NoMovesShuffle.
  ///
  /// In en, this message translates to:
  /// **'No moves left — shuffle to carry on.'**
  String get g41NoMovesShuffle;

  /// No description provided for @g41TilesLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} tile left.} other{{count} tiles left.}}'**
  String g41TilesLeft(num count);

  /// No description provided for @g41Shuffle.
  ///
  /// In en, this message translates to:
  /// **'Shuffle'**
  String get g41Shuffle;

  /// No description provided for @g41Shuffles.
  ///
  /// In en, this message translates to:
  /// **'Shuffles'**
  String get g41Shuffles;

  /// No description provided for @g41NoShuffle.
  ///
  /// In en, this message translates to:
  /// **'Cleared without a shuffle'**
  String get g41NoShuffle;

  /// No description provided for @g41ClearedShuffles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Cleared in {count} shuffle} other{Cleared in {count} shuffles}}'**
  String g41ClearedShuffles(num count);

  /// No description provided for @g41Tile.
  ///
  /// In en, this message translates to:
  /// **'Tile {slot}'**
  String g41Tile(Object slot);

  /// No description provided for @g41Free.
  ///
  /// In en, this message translates to:
  /// **'free'**
  String get g41Free;

  /// No description provided for @g41Blocked.
  ///
  /// In en, this message translates to:
  /// **'blocked'**
  String get g41Blocked;

  /// No description provided for @g41Hinted.
  ///
  /// In en, this message translates to:
  /// **'hinted'**
  String get g41Hinted;

  /// No description provided for @g41Circles.
  ///
  /// In en, this message translates to:
  /// **'Circles {number}'**
  String g41Circles(Object number);

  /// No description provided for @g41Bamboo.
  ///
  /// In en, this message translates to:
  /// **'Bamboo {number}'**
  String g41Bamboo(Object number);

  /// No description provided for @g41Characters.
  ///
  /// In en, this message translates to:
  /// **'Characters {number}'**
  String g41Characters(Object number);

  /// No description provided for @g41WindEast.
  ///
  /// In en, this message translates to:
  /// **'East wind'**
  String get g41WindEast;

  /// No description provided for @g41WindSouth.
  ///
  /// In en, this message translates to:
  /// **'South wind'**
  String get g41WindSouth;

  /// No description provided for @g41WindWest.
  ///
  /// In en, this message translates to:
  /// **'West wind'**
  String get g41WindWest;

  /// No description provided for @g41WindNorth.
  ///
  /// In en, this message translates to:
  /// **'North wind'**
  String get g41WindNorth;

  /// No description provided for @g41DragonRed.
  ///
  /// In en, this message translates to:
  /// **'Red dragon'**
  String get g41DragonRed;

  /// No description provided for @g41DragonGreen.
  ///
  /// In en, this message translates to:
  /// **'Green dragon'**
  String get g41DragonGreen;

  /// No description provided for @g41DragonWhite.
  ///
  /// In en, this message translates to:
  /// **'White dragon'**
  String get g41DragonWhite;

  /// No description provided for @g41Flower.
  ///
  /// In en, this message translates to:
  /// **'Flower {number}'**
  String g41Flower(Object number);

  /// No description provided for @g41Season.
  ///
  /// In en, this message translates to:
  /// **'Season {number}'**
  String g41Season(Object number);

  /// No description provided for @g42Objective.
  ///
  /// In en, this message translates to:
  /// **'Build all four foundations from Ace up to King.'**
  String get g42Objective;

  /// No description provided for @g42Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a card to pick it up, then tap where it should go. Undo takes back a move; it counts as a move itself.'**
  String get g42Rule1;

  /// No description provided for @g42Rule2.
  ///
  /// In en, this message translates to:
  /// **'On the tableau, cards stack down in alternating colours.'**
  String get g42Rule2;

  /// No description provided for @g42Rule3.
  ///
  /// In en, this message translates to:
  /// **'Only a King may start an empty column.'**
  String get g42Rule3;

  /// No description provided for @g42Rule4.
  ///
  /// In en, this message translates to:
  /// **'A run of cards moves together only if it is already in order.'**
  String get g42Rule4;

  /// No description provided for @g42Rule5.
  ///
  /// In en, this message translates to:
  /// **'Tap the stock to turn a card — or three at a time, with only the top one playable, if you pick Draw three from the menu. The stock recycles when it runs out.'**
  String get g42Rule5;

  /// No description provided for @g42Tip1.
  ///
  /// In en, this message translates to:
  /// **'Turn up the face-down cards early — a buried column is dead weight.'**
  String get g42Tip1;

  /// No description provided for @g42Tip2.
  ///
  /// In en, this message translates to:
  /// **'Sending a card to a foundation too soon can strand the one that needed it. You can always take it back down.'**
  String get g42Tip2;

  /// No description provided for @g42Tip3.
  ///
  /// In en, this message translates to:
  /// **'Once every card is face up, finish takes over.'**
  String get g42Tip3;

  /// No description provided for @g42EveryCardUp.
  ///
  /// In en, this message translates to:
  /// **'Every card is up — finish it.'**
  String get g42EveryCardUp;

  /// No description provided for @g42HomeCount.
  ///
  /// In en, this message translates to:
  /// **'{count} of 52 home.'**
  String g42HomeCount(Object count);

  /// No description provided for @g42Draw.
  ///
  /// In en, this message translates to:
  /// **'Draw'**
  String get g42Draw;

  /// No description provided for @g42DrawOne.
  ///
  /// In en, this message translates to:
  /// **'Draw one card'**
  String get g42DrawOne;

  /// No description provided for @g42DrawThree.
  ///
  /// In en, this message translates to:
  /// **'Draw three — harder'**
  String get g42DrawThree;

  /// No description provided for @g42Finish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get g42Finish;

  /// No description provided for @g42StockRecycle.
  ///
  /// In en, this message translates to:
  /// **'Stock, empty, tap to recycle'**
  String get g42StockRecycle;

  /// No description provided for @g42Stock.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Stock, {count} card} other{Stock, {count} cards}}'**
  String g42Stock(num count);

  /// No description provided for @g42Waste.
  ///
  /// In en, this message translates to:
  /// **'Waste'**
  String get g42Waste;

  /// No description provided for @g43Objective.
  ///
  /// In en, this message translates to:
  /// **'Build all four foundations from Ace up to King.'**
  String get g43Objective;

  /// No description provided for @g43Rule1.
  ///
  /// In en, this message translates to:
  /// **'Every card is face up from the start — nothing is hidden.'**
  String get g43Rule1;

  /// No description provided for @g43Rule2.
  ///
  /// In en, this message translates to:
  /// **'Undo takes back a move; it counts as a move itself.'**
  String get g43Rule2;

  /// No description provided for @g43Rule3.
  ///
  /// In en, this message translates to:
  /// **'On the tableau, cards stack down in alternating colours.'**
  String get g43Rule3;

  /// No description provided for @g43Rule4.
  ///
  /// In en, this message translates to:
  /// **'Any card may start an empty column.'**
  String get g43Rule4;

  /// No description provided for @g43Rule5.
  ///
  /// In en, this message translates to:
  /// **'A free cell holds one card.'**
  String get g43Rule5;

  /// No description provided for @g43Rule6.
  ///
  /// In en, this message translates to:
  /// **'A run moves only if the free cells could carry it one at a time.'**
  String get g43Rule6;

  /// No description provided for @g43Tip1.
  ///
  /// In en, this message translates to:
  /// **'The move limit is (free cells + 1) × 2 for each empty column, so keeping cells free is what lets you move anything at all.'**
  String get g43Tip1;

  /// No description provided for @g43Tip2.
  ///
  /// In en, this message translates to:
  /// **'Emptying a column is worth more than it looks — it doubles what you can shift.'**
  String get g43Tip2;

  /// No description provided for @g43Tip3.
  ///
  /// In en, this message translates to:
  /// **'Almost every deal is winnable, so a dead end is usually a wrong turn rather than bad luck.'**
  String get g43Tip3;

  /// No description provided for @g43NoMoves.
  ///
  /// In en, this message translates to:
  /// **'No moves left — deal again.'**
  String get g43NoMoves;

  /// No description provided for @g43Holding.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Holding {count} card — tap a destination.} other{Holding {count} cards — tap a destination.}}'**
  String g43Holding(num count);

  /// No description provided for @g43CanMove.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Can move {count} card at once.} other{Can move {count} cards at once.}}'**
  String g43CanMove(num count);

  /// No description provided for @g43FreeCell.
  ///
  /// In en, this message translates to:
  /// **'Free cell {number}'**
  String g43FreeCell(Object number);

  /// No description provided for @g44Objective.
  ///
  /// In en, this message translates to:
  /// **'Build eight runs from King down to Ace. Each completed run leaves the board.'**
  String get g44Objective;

  /// No description provided for @g44Rule1.
  ///
  /// In en, this message translates to:
  /// **'Move a card onto one exactly one rank higher — a 7 goes on an 8.'**
  String get g44Rule1;

  /// No description provided for @g44Rule2.
  ///
  /// In en, this message translates to:
  /// **'A descending run moves as a single unit if nothing sits on top of it.'**
  String get g44Rule2;

  /// No description provided for @g44Rule3.
  ///
  /// In en, this message translates to:
  /// **'Any card may start an empty column.'**
  String get g44Rule3;

  /// No description provided for @g44Rule4.
  ///
  /// In en, this message translates to:
  /// **'Dealing adds one card to every column, but only when no column is empty.'**
  String get g44Rule4;

  /// No description provided for @g44Rule5.
  ///
  /// In en, this message translates to:
  /// **'Uncovering a face-down card turns it over.'**
  String get g44Rule5;

  /// No description provided for @g44Tip1.
  ///
  /// In en, this message translates to:
  /// **'Empty a column when you can — it is the only place a King will go.'**
  String get g44Tip1;

  /// No description provided for @g44Tip2.
  ///
  /// In en, this message translates to:
  /// **'Before dealing, check that every column can take the card it is about to get; a deal you cannot use is hard to recover from.'**
  String get g44Tip2;

  /// No description provided for @g44Tip3.
  ///
  /// In en, this message translates to:
  /// **'Undo is unlimited up to your last deal, so trying a line costs nothing.'**
  String get g44Tip3;

  /// No description provided for @g44AllRuns.
  ///
  /// In en, this message translates to:
  /// **'All eight runs complete.'**
  String get g44AllRuns;

  /// No description provided for @g44HoldingOne.
  ///
  /// In en, this message translates to:
  /// **'Holding a card — tap where it goes.'**
  String get g44HoldingOne;

  /// No description provided for @g44Holding.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Holding {count} card — tap where it goes.} other{Holding {count} cards — tap where they go.}}'**
  String g44Holding(num count);

  /// No description provided for @g44Stuck.
  ///
  /// In en, this message translates to:
  /// **'No moves left and nothing to undo.'**
  String get g44Stuck;

  /// No description provided for @g44FillEmpty.
  ///
  /// In en, this message translates to:
  /// **'Fill the empty column before dealing.'**
  String get g44FillEmpty;

  /// No description provided for @g44NoMoves.
  ///
  /// In en, this message translates to:
  /// **'No moves left — undo, or deal again.'**
  String get g44NoMoves;

  /// No description provided for @g44DealsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} deal left} other{{count} deals left}}'**
  String g44DealsLeft(num count);

  /// No description provided for @g44FaceDownCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} card face down.} other{{count} cards face down.}}'**
  String g44FaceDownCount(num count);

  /// No description provided for @g44Runs.
  ///
  /// In en, this message translates to:
  /// **'Runs'**
  String get g44Runs;

  /// No description provided for @g44RunsCompleted.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} runs completed'**
  String g44RunsCompleted(Object done, Object total);

  /// No description provided for @g44Deal.
  ///
  /// In en, this message translates to:
  /// **'Deal ({count})'**
  String g44Deal(Object count);

  /// No description provided for @g44CanDrop.
  ///
  /// In en, this message translates to:
  /// **'can drop here'**
  String get g44CanDrop;

  /// No description provided for @g45Objective.
  ///
  /// In en, this message translates to:
  /// **'Finish with more stones in your store than your opponent.'**
  String get g45Objective;

  /// No description provided for @g45Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap one of your six pits to pick up its stones.'**
  String get g45Rule1;

  /// No description provided for @g45Rule2.
  ///
  /// In en, this message translates to:
  /// **'Stones are dropped one per pit going anticlockwise, into your own store but never your opponent’s.'**
  String get g45Rule2;

  /// No description provided for @g45Rule3.
  ///
  /// In en, this message translates to:
  /// **'If the last stone lands in your store, you play again.'**
  String get g45Rule3;

  /// No description provided for @g45Rule4.
  ///
  /// In en, this message translates to:
  /// **'If it lands in an empty pit on your side, you capture that stone and everything in the pit opposite.'**
  String get g45Rule4;

  /// No description provided for @g45Rule5.
  ///
  /// In en, this message translates to:
  /// **'When one side runs out of stones, the other keeps what is left.'**
  String get g45Rule5;

  /// No description provided for @g45Tip1.
  ///
  /// In en, this message translates to:
  /// **'Free turns chain — look for a pit whose count reaches your store exactly, then look again.'**
  String get g45Tip1;

  /// No description provided for @g45Tip2.
  ///
  /// In en, this message translates to:
  /// **'An empty pit on your side is a trap waiting for a capture.'**
  String get g45Tip2;

  /// No description provided for @g45Tip3.
  ///
  /// In en, this message translates to:
  /// **'Watch what a move leaves opposite your opponent’s empty pits.'**
  String get g45Tip3;

  /// No description provided for @g45YouWin.
  ///
  /// In en, this message translates to:
  /// **'You win {you}–{opponent}.'**
  String g45YouWin(Object you, Object opponent);

  /// No description provided for @g45OpponentWins.
  ///
  /// In en, this message translates to:
  /// **'Opponent wins {opponent}–{you}.'**
  String g45OpponentWins(Object opponent, Object you);

  /// No description provided for @g45Draw.
  ///
  /// In en, this message translates to:
  /// **'A draw at {count} each.'**
  String g45Draw(Object count);

  /// No description provided for @g45Thinking.
  ///
  /// In en, this message translates to:
  /// **'Opponent thinking…'**
  String get g45Thinking;

  /// No description provided for @g45Captured.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Captured {count} stone.} other{Captured {count} stones.}}'**
  String g45Captured(num count);

  /// No description provided for @g45FreeTurn.
  ///
  /// In en, this message translates to:
  /// **'Free turn — go again.'**
  String get g45FreeTurn;

  /// No description provided for @g45OpponentFreeTurn.
  ///
  /// In en, this message translates to:
  /// **'Opponent earned a free turn.'**
  String get g45OpponentFreeTurn;

  /// No description provided for @g45YourTurn.
  ///
  /// In en, this message translates to:
  /// **'Your turn — tap one of your pits.'**
  String get g45YourTurn;

  /// No description provided for @g45OpponentPit.
  ///
  /// In en, this message translates to:
  /// **'Opponent pit {number}'**
  String g45OpponentPit(Object number);

  /// No description provided for @g45YourPit.
  ///
  /// In en, this message translates to:
  /// **'Your pit {number}'**
  String g45YourPit(Object number);

  /// No description provided for @g45Stones.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{place}, {count} stone} other{{place}, {count} stones}}'**
  String g45Stones(num count, Object place);

  /// No description provided for @g45YourStore.
  ///
  /// In en, this message translates to:
  /// **'Your store'**
  String get g45YourStore;

  /// No description provided for @g45OpponentStore.
  ///
  /// In en, this message translates to:
  /// **'Opponent store'**
  String get g45OpponentStore;

  /// No description provided for @g46Objective.
  ///
  /// In en, this message translates to:
  /// **'Move the whole stack onto another peg.'**
  String get g46Objective;

  /// No description provided for @g46Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a peg to lift its top disc, then tap where it should go.'**
  String get g46Rule1;

  /// No description provided for @g46Rule2.
  ///
  /// In en, this message translates to:
  /// **'Only one disc moves at a time.'**
  String get g46Rule2;

  /// No description provided for @g46Rule3.
  ///
  /// In en, this message translates to:
  /// **'A disc may never rest on a smaller one.'**
  String get g46Rule3;

  /// No description provided for @g46Rule4.
  ///
  /// In en, this message translates to:
  /// **'Finishing on either of the other two pegs counts.'**
  String get g46Rule4;

  /// No description provided for @g46Tip1.
  ///
  /// In en, this message translates to:
  /// **'N discs always take 2^N − 1 moves at best: 7 for three, 63 for six.'**
  String get g46Tip1;

  /// No description provided for @g46Tip2.
  ///
  /// In en, this message translates to:
  /// **'To move N discs you first have to move N−1 out of the way, which is the whole puzzle in one sentence.'**
  String get g46Tip2;

  /// No description provided for @g46Tip3.
  ///
  /// In en, this message translates to:
  /// **'Undo is free — it takes the move back off your count too.'**
  String get g46Tip3;

  /// No description provided for @g46SolvedPerfect.
  ///
  /// In en, this message translates to:
  /// **'Solved in {count} — the fewest possible.'**
  String g46SolvedPerfect(Object count);

  /// No description provided for @g46SolvedWasted.
  ///
  /// In en, this message translates to:
  /// **'Solved in {moves}, {wasted} more than needed.'**
  String g46SolvedWasted(Object moves, Object wasted);

  /// No description provided for @g46TryDisc.
  ///
  /// In en, this message translates to:
  /// **'Try disc {disc}: {from} → {to}.'**
  String g46TryDisc(Object disc, Object from, Object to);

  /// No description provided for @g46TapPeg.
  ///
  /// In en, this message translates to:
  /// **'Tap a peg to place it.'**
  String get g46TapPeg;

  /// No description provided for @g46MovesLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} moves from here at best.'**
  String g46MovesLeft(Object count);

  /// No description provided for @g46BestPossible.
  ///
  /// In en, this message translates to:
  /// **'Best possible'**
  String get g46BestPossible;

  /// No description provided for @g46PerfectBanner.
  ///
  /// In en, this message translates to:
  /// **'Perfect — {count} moves'**
  String g46PerfectBanner(Object count);

  /// No description provided for @g46FewestFor.
  ///
  /// In en, this message translates to:
  /// **'The fewest possible for {count} discs'**
  String g46FewestFor(Object count);

  /// No description provided for @g46FewestIs.
  ///
  /// In en, this message translates to:
  /// **'{count} is the fewest possible'**
  String g46FewestIs(Object count);

  /// No description provided for @g46Discs.
  ///
  /// In en, this message translates to:
  /// **'Discs'**
  String get g46Discs;

  /// No description provided for @g46Peg.
  ///
  /// In en, this message translates to:
  /// **'Peg {name}'**
  String g46Peg(Object name);

  /// No description provided for @g46PegDiscs.
  ///
  /// In en, this message translates to:
  /// **'discs {list}'**
  String g46PegDiscs(Object list);

  /// No description provided for @g46HintTarget.
  ///
  /// In en, this message translates to:
  /// **'hint target'**
  String get g46HintTarget;

  /// No description provided for @g47Objective.
  ///
  /// In en, this message translates to:
  /// **'Walk from the top-left corner to the star in the bottom-right.'**
  String get g47Objective;

  /// No description provided for @g47Rule1.
  ///
  /// In en, this message translates to:
  /// **'Swipe on the maze, or use the arrow pad, to move one cell.'**
  String get g47Rule1;

  /// No description provided for @g47Rule2.
  ///
  /// In en, this message translates to:
  /// **'Walls block movement — you can only step through an opening.'**
  String get g47Rule2;

  /// No description provided for @g47Rule3.
  ///
  /// In en, this message translates to:
  /// **'Every maze has exactly one route between any two cells.'**
  String get g47Rule3;

  /// No description provided for @g47Rule4.
  ///
  /// In en, this message translates to:
  /// **'Steps count going backwards too, so a wrong turn costs you twice.'**
  String get g47Rule4;

  /// No description provided for @g47Tip1.
  ///
  /// In en, this message translates to:
  /// **'The hint shows the next move on the shortest route from wherever you are, not from the start.'**
  String get g47Tip1;

  /// No description provided for @g47Tip2.
  ///
  /// In en, this message translates to:
  /// **'A run that used a hint is not recorded as a best score.'**
  String get g47Tip2;

  /// No description provided for @g47Tip3.
  ///
  /// In en, this message translates to:
  /// **'Following the wall on one side always gets you out of a perfect maze, though rarely by the shortest route.'**
  String get g47Tip3;

  /// No description provided for @g47SolvedPerfect.
  ///
  /// In en, this message translates to:
  /// **'Solved in {count} steps — the fewest possible.'**
  String g47SolvedPerfect(Object count);

  /// No description provided for @g47SolvedOptimal.
  ///
  /// In en, this message translates to:
  /// **'Solved in {steps} steps — {optimal} was possible.'**
  String g47SolvedOptimal(Object steps, Object optimal);

  /// No description provided for @g47RouteShown.
  ///
  /// In en, this message translates to:
  /// **'The route is shown.'**
  String get g47RouteShown;

  /// No description provided for @g47KeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going.'**
  String get g47KeepGoing;

  /// No description provided for @g47TryMoving.
  ///
  /// In en, this message translates to:
  /// **'Try moving {direction}.'**
  String g47TryMoving(Object direction);

  /// No description provided for @g47StepsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} steps from here at best.'**
  String g47StepsLeft(Object count);

  /// No description provided for @g47BackToStart.
  ///
  /// In en, this message translates to:
  /// **'Back to start'**
  String get g47BackToStart;

  /// No description provided for @g47Steps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get g47Steps;

  /// No description provided for @g47Shortest.
  ///
  /// In en, this message translates to:
  /// **'Shortest'**
  String get g47Shortest;

  /// No description provided for @g47PerfectBanner.
  ///
  /// In en, this message translates to:
  /// **'Perfect route — {count} steps'**
  String g47PerfectBanner(Object count);

  /// No description provided for @g47SolvedBanner.
  ///
  /// In en, this message translates to:
  /// **'Solved in {count} steps'**
  String g47SolvedBanner(Object count);

  /// No description provided for @g47ShortestWas.
  ///
  /// In en, this message translates to:
  /// **'{count} steps was the shortest route'**
  String g47ShortestWas(Object count);

  /// No description provided for @g47NewMaze.
  ///
  /// In en, this message translates to:
  /// **'New Maze'**
  String get g47NewMaze;

  /// No description provided for @g47Semantics.
  ///
  /// In en, this message translates to:
  /// **'Maze, {size} by {size}. You are at row {row}, column {col}. {steps} steps from the goal.'**
  String g47Semantics(Object size, Object row, Object col, Object steps);

  /// No description provided for @g47Solve.
  ///
  /// In en, this message translates to:
  /// **'Solve'**
  String get g47Solve;

  /// No description provided for @g47Move.
  ///
  /// In en, this message translates to:
  /// **'Move {direction}'**
  String g47Move(Object direction);

  /// No description provided for @g47Blocked.
  ///
  /// In en, this message translates to:
  /// **'blocked'**
  String get g47Blocked;

  /// No description provided for @g48Objective.
  ///
  /// In en, this message translates to:
  /// **'Watch two search algorithms find the shortest route through the same grid, and see how differently they work.'**
  String get g48Objective;

  /// No description provided for @g48Rule1.
  ///
  /// In en, this message translates to:
  /// **'Drag on the grid to draw walls, or tap one to remove it.'**
  String get g48Rule1;

  /// No description provided for @g48Rule2.
  ///
  /// In en, this message translates to:
  /// **'The green corner is the start and the red corner is the goal.'**
  String get g48Rule2;

  /// No description provided for @g48Rule3.
  ///
  /// In en, this message translates to:
  /// **'Breadth-first search spreads out evenly in every direction.'**
  String get g48Rule3;

  /// No description provided for @g48Rule4.
  ///
  /// In en, this message translates to:
  /// **'A* uses the distance left to go as a guide, so it aims at the goal.'**
  String get g48Rule4;

  /// No description provided for @g48Rule5.
  ///
  /// In en, this message translates to:
  /// **'Both always return a shortest route — the difference is how much work they do to find it.'**
  String get g48Rule5;

  /// No description provided for @g48Tip1.
  ///
  /// In en, this message translates to:
  /// **'Run both on one grid to see the difference: A* usually looks at little more than half as many cells.'**
  String get g48Tip1;

  /// No description provided for @g48Tip2.
  ///
  /// In en, this message translates to:
  /// **'Wall off a corridor and A* loses its advantage — the guess only helps when the direct line is roughly right.'**
  String get g48Tip2;

  /// No description provided for @g48Tip3.
  ///
  /// In en, this message translates to:
  /// **'Random grids always keep a route open, so a search never fails unless you close one yourself.'**
  String get g48Tip3;

  /// No description provided for @g48Searching.
  ///
  /// In en, this message translates to:
  /// **'Searching…'**
  String get g48Searching;

  /// No description provided for @g48DrawWalls.
  ///
  /// In en, this message translates to:
  /// **'Draw walls, then run {algorithm}.'**
  String g48DrawWalls(Object algorithm);

  /// No description provided for @g48NoRouteRemove.
  ///
  /// In en, this message translates to:
  /// **'No route — remove a wall or randomise.'**
  String get g48NoRouteRemove;

  /// No description provided for @g48NoRoute.
  ///
  /// In en, this message translates to:
  /// **'No route to the goal.'**
  String get g48NoRoute;

  /// No description provided for @g48Fewer.
  ///
  /// In en, this message translates to:
  /// **'{algorithm} looked at {count} fewer cells than {other}.'**
  String g48Fewer(Object algorithm, Object count, Object other);

  /// No description provided for @g48More.
  ///
  /// In en, this message translates to:
  /// **'{algorithm} looked at {count} more cells than {other}.'**
  String g48More(Object algorithm, Object count, Object other);

  /// No description provided for @g48Same.
  ///
  /// In en, this message translates to:
  /// **'Both looked at the same number of cells.'**
  String get g48Same;

  /// No description provided for @g48Found.
  ///
  /// In en, this message translates to:
  /// **'Route found in {steps} steps, after looking at {cells} cells.'**
  String g48Found(Object steps, Object cells);

  /// No description provided for @g48LookedAt.
  ///
  /// In en, this message translates to:
  /// **'Looked at'**
  String get g48LookedAt;

  /// No description provided for @g48Route.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get g48Route;

  /// No description provided for @g48BestAStar.
  ///
  /// In en, this message translates to:
  /// **'Best A*'**
  String get g48BestAStar;

  /// No description provided for @g48Run.
  ///
  /// In en, this message translates to:
  /// **'Run {algorithm}'**
  String g48Run(Object algorithm);

  /// No description provided for @g48Random.
  ///
  /// In en, this message translates to:
  /// **'Random'**
  String get g48Random;

  /// No description provided for @g48Clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get g48Clear;

  /// No description provided for @g48Summary.
  ///
  /// In en, this message translates to:
  /// **'{algorithm} looked at {cells} cells, route {steps} steps'**
  String g48Summary(Object algorithm, Object cells, Object steps);

  /// No description provided for @g48Line.
  ///
  /// In en, this message translates to:
  /// **'{algorithm}: {cells} cells · {steps} steps'**
  String g48Line(Object algorithm, Object cells, Object steps);

  /// No description provided for @g48Grid.
  ///
  /// In en, this message translates to:
  /// **'Grid, {walls} walls. {cells} cells searched.'**
  String g48Grid(Object walls, Object cells);

  /// No description provided for @g48NoRouteShown.
  ///
  /// In en, this message translates to:
  /// **'No route shown.'**
  String get g48NoRouteShown;

  /// No description provided for @g48RouteOf.
  ///
  /// In en, this message translates to:
  /// **'Route of {steps} steps.'**
  String g48RouteOf(Object steps);

  /// No description provided for @g48BfsDesc.
  ///
  /// In en, this message translates to:
  /// **'Explores evenly in all directions.'**
  String get g48BfsDesc;

  /// No description provided for @g48AStarDesc.
  ///
  /// In en, this message translates to:
  /// **'Aims at the goal using Manhattan distance.'**
  String get g48AStarDesc;

  /// No description provided for @g49Objective.
  ///
  /// In en, this message translates to:
  /// **'Join every island with bridges so each has exactly its number, and all islands are linked into one group.'**
  String get g49Objective;

  /// No description provided for @g49Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap one island, then another, to build a bridge between them.'**
  String get g49Rule1;

  /// No description provided for @g49Rule2.
  ///
  /// In en, this message translates to:
  /// **'Tap the same pair again for a double bridge, and once more to clear.'**
  String get g49Rule2;

  /// No description provided for @g49Rule3.
  ///
  /// In en, this message translates to:
  /// **'Bridges run straight across or straight down — never diagonally.'**
  String get g49Rule3;

  /// No description provided for @g49Rule4.
  ///
  /// In en, this message translates to:
  /// **'Bridges may not cross each other or pass over an island.'**
  String get g49Rule4;

  /// No description provided for @g49Rule5.
  ///
  /// In en, this message translates to:
  /// **'An island is done when its bridge count matches its number.'**
  String get g49Rule5;

  /// No description provided for @g49Tip1.
  ///
  /// In en, this message translates to:
  /// **'An island showing 8 must take two bridges in all four directions, so those are always safe to draw first.'**
  String get g49Tip1;

  /// No description provided for @g49Tip2.
  ///
  /// In en, this message translates to:
  /// **'A 1 next to a 1 can never be joined — that would strand the pair from everything else.'**
  String get g49Tip2;

  /// No description provided for @g49Tip3.
  ///
  /// In en, this message translates to:
  /// **'Finishing every number is not enough: the islands must all connect into a single group.'**
  String get g49Tip3;

  /// No description provided for @g49Building.
  ///
  /// In en, this message translates to:
  /// **'Building a puzzle…'**
  String get g49Building;

  /// No description provided for @g49Connected.
  ///
  /// In en, this message translates to:
  /// **'Every island connected.'**
  String get g49Connected;

  /// No description provided for @g49NeedsMore.
  ///
  /// In en, this message translates to:
  /// **'Tap another island — this one needs {count} more.'**
  String g49NeedsMore(Object count);

  /// No description provided for @g49IslandDone.
  ///
  /// In en, this message translates to:
  /// **'This island is done. Tap another to connect elsewhere.'**
  String get g49IslandDone;

  /// No description provided for @g49NotConnected.
  ///
  /// In en, this message translates to:
  /// **'All numbers met, but the islands are not all connected.'**
  String get g49NotConnected;

  /// No description provided for @g49IslandsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} island still needs bridges.} other{{count} islands still need bridges.}}'**
  String g49IslandsLeft(num count);

  /// No description provided for @g49ClearBridges.
  ///
  /// In en, this message translates to:
  /// **'Clear bridges'**
  String get g49ClearBridges;

  /// No description provided for @g49Island.
  ///
  /// In en, this message translates to:
  /// **'Island at row {row} column {col}, needs {needed}, has {built}'**
  String g49Island(Object row, Object col, Object needed, Object built);

  /// No description provided for @g49Done.
  ///
  /// In en, this message translates to:
  /// **'done'**
  String get g49Done;

  /// No description provided for @g50Objective.
  ///
  /// In en, this message translates to:
  /// **'Fill every empty cell with a 0 or a 1 without breaking a rule.'**
  String get g50Objective;

  /// No description provided for @g50Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a cell to cycle it: empty, 0, 1, empty again.'**
  String get g50Rule1;

  /// No description provided for @g50Rule2.
  ///
  /// In en, this message translates to:
  /// **'No three of the same digit may sit next to each other, across or down.'**
  String get g50Rule2;

  /// No description provided for @g50Rule3.
  ///
  /// In en, this message translates to:
  /// **'Each row and each column holds as many 0s as 1s.'**
  String get g50Rule3;

  /// No description provided for @g50Rule4.
  ///
  /// In en, this message translates to:
  /// **'No two rows may be identical, and no two columns may be identical.'**
  String get g50Rule4;

  /// No description provided for @g50Rule5.
  ///
  /// In en, this message translates to:
  /// **'Given digits are shaded and cannot be changed.'**
  String get g50Rule5;

  /// No description provided for @g50Tip1.
  ///
  /// In en, this message translates to:
  /// **'A pair like 0 0 forces a 1 on both sides — that is the move to look for first.'**
  String get g50Tip1;

  /// No description provided for @g50Tip2.
  ///
  /// In en, this message translates to:
  /// **'A gap between two matching digits, 1 _ 1, must take the other digit.'**
  String get g50Tip2;

  /// No description provided for @g50Tip3.
  ///
  /// In en, this message translates to:
  /// **'When a row already has all its 1s, every remaining cell is a 0.'**
  String get g50Tip3;

  /// No description provided for @g50AllRules.
  ///
  /// In en, this message translates to:
  /// **'Every rule satisfied.'**
  String get g50AllRules;

  /// No description provided for @g50Breaking.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} cell breaks a rule.} other{{count} cells break a rule.}}'**
  String g50Breaking(num count);

  /// No description provided for @g50FullWrong.
  ///
  /// In en, this message translates to:
  /// **'The grid is full but something is wrong.'**
  String get g50FullWrong;

  /// No description provided for @commonCellsLeftToFill.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} cell left to fill.} other{{count} cells left to fill.}}'**
  String commonCellsLeftToFill(num count);

  /// No description provided for @commonHideMistakes.
  ///
  /// In en, this message translates to:
  /// **'Hide mistakes'**
  String get commonHideMistakes;

  /// No description provided for @commonShowMistakes.
  ///
  /// In en, this message translates to:
  /// **'Show mistakes'**
  String get commonShowMistakes;

  /// No description provided for @commonClearEntries.
  ///
  /// In en, this message translates to:
  /// **'Clear my entries'**
  String get commonClearEntries;

  /// No description provided for @commonRevealCell.
  ///
  /// In en, this message translates to:
  /// **'Reveal a cell'**
  String get commonRevealCell;

  /// No description provided for @commonBreaksRule.
  ///
  /// In en, this message translates to:
  /// **'breaks a rule'**
  String get commonBreaksRule;

  /// No description provided for @g51Objective.
  ///
  /// In en, this message translates to:
  /// **'Work out which house holds each value of every category — then answer the question.'**
  String get g51Objective;

  /// No description provided for @g51Rule1.
  ///
  /// In en, this message translates to:
  /// **'The houses stand in a row, numbered from 1 on the left.'**
  String get g51Rule1;

  /// No description provided for @g51Rule2.
  ///
  /// In en, this message translates to:
  /// **'Classic is the famous five-house riddle. Easy, Medium and Hard deal a new riddle of 3, 4 or 5 houses each time.'**
  String get g51Rule2;

  /// No description provided for @g51Rule3.
  ///
  /// In en, this message translates to:
  /// **'Every value appears in exactly one house, so no value repeats in a row of the grid.'**
  String get g51Rule3;

  /// No description provided for @g51Rule4.
  ///
  /// In en, this message translates to:
  /// **'Tap a cell to cycle through that category’s values.'**
  String get g51Rule4;

  /// No description provided for @g51Rule5.
  ///
  /// In en, this message translates to:
  /// **'The clues are enough to pin down one arrangement and no other.'**
  String get g51Rule5;

  /// No description provided for @g51Tip1.
  ///
  /// In en, this message translates to:
  /// **'\"The Norwegian lives in the first house\" and \"the centre house drinks milk\" each fix a cell outright — start there.'**
  String get g51Tip1;

  /// No description provided for @g51Tip2.
  ///
  /// In en, this message translates to:
  /// **'\"Next to\" means either side; \"immediately left of\" does not.'**
  String get g51Tip2;

  /// No description provided for @g51Tip3.
  ///
  /// In en, this message translates to:
  /// **'The clue list is always a tap away, and highlights the ones your grid currently contradicts.'**
  String get g51Tip3;

  /// No description provided for @g51Solved.
  ///
  /// In en, this message translates to:
  /// **'{question} {answer}.'**
  String g51Solved(Object question, Object answer);

  /// No description provided for @g51CluesBroken.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} clue is contradicted.} other{{count} clues are contradicted.}}'**
  String g51CluesBroken(num count);

  /// No description provided for @g51ValueTwice.
  ///
  /// In en, this message translates to:
  /// **'A value is used twice in the same row.'**
  String get g51ValueTwice;

  /// No description provided for @g51CellsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} cell left to work out.} other{{count} cells left to work out.}}'**
  String g51CellsLeft(num count);

  /// No description provided for @g51RiddleMenu.
  ///
  /// In en, this message translates to:
  /// **'Riddle'**
  String get g51RiddleMenu;

  /// No description provided for @g51ClassicOption.
  ///
  /// In en, this message translates to:
  /// **'Classic (5 houses)'**
  String get g51ClassicOption;

  /// No description provided for @g51SizeOption.
  ///
  /// In en, this message translates to:
  /// **'{level} ({houses} houses, new each time)'**
  String g51SizeOption(Object level, Object houses);

  /// No description provided for @g51ClearGrid.
  ///
  /// In en, this message translates to:
  /// **'Clear the grid'**
  String get g51ClearGrid;

  /// No description provided for @g51StopChecking.
  ///
  /// In en, this message translates to:
  /// **'Stop checking'**
  String get g51StopChecking;

  /// No description provided for @g51CheckWork.
  ///
  /// In en, this message translates to:
  /// **'Check my work'**
  String get g51CheckWork;

  /// No description provided for @g51StartOver.
  ///
  /// In en, this message translates to:
  /// **'Start Over'**
  String get g51StartOver;

  /// No description provided for @g51NewRiddle.
  ///
  /// In en, this message translates to:
  /// **'New Riddle'**
  String get g51NewRiddle;

  /// No description provided for @g51ClassicLine.
  ///
  /// In en, this message translates to:
  /// **'Classic riddle · 5 houses'**
  String get g51ClassicLine;

  /// No description provided for @g51SizeLine.
  ///
  /// In en, this message translates to:
  /// **'{level} riddle · {houses} houses'**
  String g51SizeLine(Object level, Object houses);

  /// No description provided for @g51Grid.
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get g51Grid;

  /// No description provided for @g51Clues.
  ///
  /// In en, this message translates to:
  /// **'Clues'**
  String get g51Clues;

  /// No description provided for @g51ClueLabel.
  ///
  /// In en, this message translates to:
  /// **'Clue {number}. {clue}'**
  String g51ClueLabel(Object number, Object clue);

  /// No description provided for @g51Contradicts.
  ///
  /// In en, this message translates to:
  /// **'Your grid contradicts this.'**
  String get g51Contradicts;

  /// No description provided for @g51House.
  ///
  /// In en, this message translates to:
  /// **'House {number}'**
  String g51House(Object number);

  /// No description provided for @g51CellLabel.
  ///
  /// In en, this message translates to:
  /// **'{category}, house {house}'**
  String g51CellLabel(Object category, Object house);

  /// No description provided for @g51UsedTwice.
  ///
  /// In en, this message translates to:
  /// **'used twice'**
  String get g51UsedTwice;

  /// No description provided for @g51Wrong.
  ///
  /// In en, this message translates to:
  /// **'wrong'**
  String get g51Wrong;

  /// No description provided for @g51ClueAtHouse.
  ///
  /// In en, this message translates to:
  /// **'{who} lives in house {house}.'**
  String g51ClueAtHouse(Object who, Object house);

  /// No description provided for @g51ClueSame.
  ///
  /// In en, this message translates to:
  /// **'{a} is {b}.'**
  String g51ClueSame(Object a, Object b);

  /// No description provided for @g51ClueLeftOf.
  ///
  /// In en, this message translates to:
  /// **'{a} lives directly left of {b}.'**
  String g51ClueLeftOf(Object a, Object b);

  /// No description provided for @g51ClueNextTo.
  ///
  /// In en, this message translates to:
  /// **'{a} lives next to {b}.'**
  String g51ClueNextTo(Object a, Object b);

  /// No description provided for @g51Question.
  ///
  /// In en, this message translates to:
  /// **'Who is {who}?'**
  String g51Question(Object who);

  /// No description provided for @g51ClassicQuestion.
  ///
  /// In en, this message translates to:
  /// **'Who owns the fish?'**
  String get g51ClassicQuestion;

  /// No description provided for @g51Classic1.
  ///
  /// In en, this message translates to:
  /// **'The Brit lives in the red house.'**
  String get g51Classic1;

  /// No description provided for @g51Classic2.
  ///
  /// In en, this message translates to:
  /// **'The Swede keeps dogs.'**
  String get g51Classic2;

  /// No description provided for @g51Classic3.
  ///
  /// In en, this message translates to:
  /// **'The Dane drinks tea.'**
  String get g51Classic3;

  /// No description provided for @g51Classic4.
  ///
  /// In en, this message translates to:
  /// **'The green house is immediately left of the white house.'**
  String get g51Classic4;

  /// No description provided for @g51Classic5.
  ///
  /// In en, this message translates to:
  /// **'The green house’s owner drinks coffee.'**
  String get g51Classic5;

  /// No description provided for @g51Classic6.
  ///
  /// In en, this message translates to:
  /// **'The person who smokes Marlboro keeps birds.'**
  String get g51Classic6;

  /// No description provided for @g51Classic7.
  ///
  /// In en, this message translates to:
  /// **'The owner of the yellow house smokes Dunhill.'**
  String get g51Classic7;

  /// No description provided for @g51Classic8.
  ///
  /// In en, this message translates to:
  /// **'The man in the centre house drinks milk.'**
  String get g51Classic8;

  /// No description provided for @g51Classic9.
  ///
  /// In en, this message translates to:
  /// **'The Norwegian lives in the first house.'**
  String get g51Classic9;

  /// No description provided for @g51Classic10.
  ///
  /// In en, this message translates to:
  /// **'The man who smokes Blend lives next to the cat owner.'**
  String get g51Classic10;

  /// No description provided for @g51Classic11.
  ///
  /// In en, this message translates to:
  /// **'The man who keeps horses lives next to the Dunhill smoker.'**
  String get g51Classic11;

  /// No description provided for @g51Classic12.
  ///
  /// In en, this message translates to:
  /// **'The BlueMaster smoker drinks beer.'**
  String get g51Classic12;

  /// No description provided for @g51Classic13.
  ///
  /// In en, this message translates to:
  /// **'The German smokes Prince.'**
  String get g51Classic13;

  /// No description provided for @g51Classic14.
  ///
  /// In en, this message translates to:
  /// **'The Norwegian lives next to the blue house.'**
  String get g51Classic14;

  /// No description provided for @g51Classic15.
  ///
  /// In en, this message translates to:
  /// **'The Blend smoker has a neighbour who drinks water.'**
  String get g51Classic15;

  /// No description provided for @g51CatNationality.
  ///
  /// In en, this message translates to:
  /// **'Nationality'**
  String get g51CatNationality;

  /// No description provided for @g51CatColour.
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get g51CatColour;

  /// No description provided for @g51CatPet.
  ///
  /// In en, this message translates to:
  /// **'Pet'**
  String get g51CatPet;

  /// No description provided for @g51CatDrink.
  ///
  /// In en, this message translates to:
  /// **'Drink'**
  String get g51CatDrink;

  /// No description provided for @g51CatHobby.
  ///
  /// In en, this message translates to:
  /// **'Hobby'**
  String get g51CatHobby;

  /// No description provided for @g51CatSmoke.
  ///
  /// In en, this message translates to:
  /// **'Smoke'**
  String get g51CatSmoke;

  /// No description provided for @g51VBrit.
  ///
  /// In en, this message translates to:
  /// **'Brit'**
  String get g51VBrit;

  /// No description provided for @g51VSwede.
  ///
  /// In en, this message translates to:
  /// **'Swede'**
  String get g51VSwede;

  /// No description provided for @g51VDane.
  ///
  /// In en, this message translates to:
  /// **'Dane'**
  String get g51VDane;

  /// No description provided for @g51VNorwegian.
  ///
  /// In en, this message translates to:
  /// **'Norwegian'**
  String get g51VNorwegian;

  /// No description provided for @g51VGerman.
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get g51VGerman;

  /// No description provided for @g51VItalian.
  ///
  /// In en, this message translates to:
  /// **'Italian'**
  String get g51VItalian;

  /// No description provided for @g51VRed.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get g51VRed;

  /// No description provided for @g51VGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get g51VGreen;

  /// No description provided for @g51VWhite.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get g51VWhite;

  /// No description provided for @g51VYellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get g51VYellow;

  /// No description provided for @g51VBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get g51VBlue;

  /// No description provided for @g51VOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get g51VOrange;

  /// No description provided for @g51VDog.
  ///
  /// In en, this message translates to:
  /// **'Dog'**
  String get g51VDog;

  /// No description provided for @g51VCat.
  ///
  /// In en, this message translates to:
  /// **'Cat'**
  String get g51VCat;

  /// No description provided for @g51VBird.
  ///
  /// In en, this message translates to:
  /// **'Bird'**
  String get g51VBird;

  /// No description provided for @g51VHorse.
  ///
  /// In en, this message translates to:
  /// **'Horse'**
  String get g51VHorse;

  /// No description provided for @g51VFish.
  ///
  /// In en, this message translates to:
  /// **'Fish'**
  String get g51VFish;

  /// No description provided for @g51VRabbit.
  ///
  /// In en, this message translates to:
  /// **'Rabbit'**
  String get g51VRabbit;

  /// No description provided for @g51VTea.
  ///
  /// In en, this message translates to:
  /// **'Tea'**
  String get g51VTea;

  /// No description provided for @g51VCoffee.
  ///
  /// In en, this message translates to:
  /// **'Coffee'**
  String get g51VCoffee;

  /// No description provided for @g51VMilk.
  ///
  /// In en, this message translates to:
  /// **'Milk'**
  String get g51VMilk;

  /// No description provided for @g51VJuice.
  ///
  /// In en, this message translates to:
  /// **'Juice'**
  String get g51VJuice;

  /// No description provided for @g51VWater.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get g51VWater;

  /// No description provided for @g51VCocoa.
  ///
  /// In en, this message translates to:
  /// **'Cocoa'**
  String get g51VCocoa;

  /// No description provided for @g51VBeer.
  ///
  /// In en, this message translates to:
  /// **'Beer'**
  String get g51VBeer;

  /// No description provided for @g51VChess.
  ///
  /// In en, this message translates to:
  /// **'Chess'**
  String get g51VChess;

  /// No description provided for @g51VPainting.
  ///
  /// In en, this message translates to:
  /// **'Painting'**
  String get g51VPainting;

  /// No description provided for @g51VGardening.
  ///
  /// In en, this message translates to:
  /// **'Gardening'**
  String get g51VGardening;

  /// No description provided for @g51VCycling.
  ///
  /// In en, this message translates to:
  /// **'Cycling'**
  String get g51VCycling;

  /// No description provided for @g51VMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get g51VMusic;

  /// No description provided for @g51VReading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get g51VReading;

  /// No description provided for @g51PBrit.
  ///
  /// In en, this message translates to:
  /// **'the Brit'**
  String get g51PBrit;

  /// No description provided for @g51PSwede.
  ///
  /// In en, this message translates to:
  /// **'the Swede'**
  String get g51PSwede;

  /// No description provided for @g51PDane.
  ///
  /// In en, this message translates to:
  /// **'the Dane'**
  String get g51PDane;

  /// No description provided for @g51PNorwegian.
  ///
  /// In en, this message translates to:
  /// **'the Norwegian'**
  String get g51PNorwegian;

  /// No description provided for @g51PGerman.
  ///
  /// In en, this message translates to:
  /// **'the German'**
  String get g51PGerman;

  /// No description provided for @g51PItalian.
  ///
  /// In en, this message translates to:
  /// **'the Italian'**
  String get g51PItalian;

  /// No description provided for @g51PRed.
  ///
  /// In en, this message translates to:
  /// **'the person in the red house'**
  String get g51PRed;

  /// No description provided for @g51PGreen.
  ///
  /// In en, this message translates to:
  /// **'the person in the green house'**
  String get g51PGreen;

  /// No description provided for @g51PWhite.
  ///
  /// In en, this message translates to:
  /// **'the person in the white house'**
  String get g51PWhite;

  /// No description provided for @g51PYellow.
  ///
  /// In en, this message translates to:
  /// **'the person in the yellow house'**
  String get g51PYellow;

  /// No description provided for @g51PBlue.
  ///
  /// In en, this message translates to:
  /// **'the person in the blue house'**
  String get g51PBlue;

  /// No description provided for @g51POrange.
  ///
  /// In en, this message translates to:
  /// **'the person in the orange house'**
  String get g51POrange;

  /// No description provided for @g51PDog.
  ///
  /// In en, this message translates to:
  /// **'the dog owner'**
  String get g51PDog;

  /// No description provided for @g51PCat.
  ///
  /// In en, this message translates to:
  /// **'the cat owner'**
  String get g51PCat;

  /// No description provided for @g51PBird.
  ///
  /// In en, this message translates to:
  /// **'the bird owner'**
  String get g51PBird;

  /// No description provided for @g51PHorse.
  ///
  /// In en, this message translates to:
  /// **'the horse owner'**
  String get g51PHorse;

  /// No description provided for @g51PFish.
  ///
  /// In en, this message translates to:
  /// **'the fish owner'**
  String get g51PFish;

  /// No description provided for @g51PRabbit.
  ///
  /// In en, this message translates to:
  /// **'the rabbit owner'**
  String get g51PRabbit;

  /// No description provided for @g51PTea.
  ///
  /// In en, this message translates to:
  /// **'the tea drinker'**
  String get g51PTea;

  /// No description provided for @g51PCoffee.
  ///
  /// In en, this message translates to:
  /// **'the coffee drinker'**
  String get g51PCoffee;

  /// No description provided for @g51PMilk.
  ///
  /// In en, this message translates to:
  /// **'the milk drinker'**
  String get g51PMilk;

  /// No description provided for @g51PJuice.
  ///
  /// In en, this message translates to:
  /// **'the juice drinker'**
  String get g51PJuice;

  /// No description provided for @g51PWater.
  ///
  /// In en, this message translates to:
  /// **'the water drinker'**
  String get g51PWater;

  /// No description provided for @g51PCocoa.
  ///
  /// In en, this message translates to:
  /// **'the cocoa drinker'**
  String get g51PCocoa;

  /// No description provided for @g51PChess.
  ///
  /// In en, this message translates to:
  /// **'the chess player'**
  String get g51PChess;

  /// No description provided for @g51PPainting.
  ///
  /// In en, this message translates to:
  /// **'the painter'**
  String get g51PPainting;

  /// No description provided for @g51PGardening.
  ///
  /// In en, this message translates to:
  /// **'the gardener'**
  String get g51PGardening;

  /// No description provided for @g51PCycling.
  ///
  /// In en, this message translates to:
  /// **'the cyclist'**
  String get g51PCycling;

  /// No description provided for @g51PMusic.
  ///
  /// In en, this message translates to:
  /// **'the musician'**
  String get g51PMusic;

  /// No description provided for @g51PReading.
  ///
  /// In en, this message translates to:
  /// **'the reader'**
  String get g51PReading;

  /// No description provided for @commonClearCell.
  ///
  /// In en, this message translates to:
  /// **'Clear the cell'**
  String get commonClearCell;

  /// No description provided for @commonPickCellFirst.
  ///
  /// In en, this message translates to:
  /// **'pick a cell first'**
  String get commonPickCellFirst;

  /// No description provided for @commonRepeated.
  ///
  /// In en, this message translates to:
  /// **'repeated'**
  String get commonRepeated;

  /// No description provided for @commonNumberButton.
  ///
  /// In en, this message translates to:
  /// **'Number {number}'**
  String commonNumberButton(Object number);

  /// No description provided for @commonNumberCell.
  ///
  /// In en, this message translates to:
  /// **'number {number}'**
  String commonNumberCell(Object number);

  /// No description provided for @g52Objective.
  ///
  /// In en, this message translates to:
  /// **'Place two stars in every row, every column and every outlined region.'**
  String get g52Objective;

  /// No description provided for @g52Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a cell once for a star, again to mark it as ruled out, again to clear it.'**
  String get g52Rule1;

  /// No description provided for @g52Rule2.
  ///
  /// In en, this message translates to:
  /// **'No two stars may touch — not even diagonally.'**
  String get g52Rule2;

  /// No description provided for @g52Rule3.
  ///
  /// In en, this message translates to:
  /// **'Every row, column and region takes exactly two stars, no more.'**
  String get g52Rule3;

  /// No description provided for @g52Rule4.
  ///
  /// In en, this message translates to:
  /// **'The dots are only your own notes; they do not affect the rules.'**
  String get g52Rule4;

  /// No description provided for @g52Tip1.
  ///
  /// In en, this message translates to:
  /// **'A region squeezed into two rows must use both of them, so every other cell in those rows is ruled out.'**
  String get g52Tip1;

  /// No description provided for @g52Tip2.
  ///
  /// In en, this message translates to:
  /// **'Once a row has its two stars, rule out the rest of it — that usually settles a neighbouring region.'**
  String get g52Tip2;

  /// No description provided for @g52Tip3.
  ///
  /// In en, this message translates to:
  /// **'A star rules out all eight cells around it, which is the strongest single deduction on the board.'**
  String get g52Tip3;

  /// No description provided for @g52AllStars.
  ///
  /// In en, this message translates to:
  /// **'Every row, column and region has two stars.'**
  String get g52AllStars;

  /// No description provided for @g52StarsBreaking.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} star breaks a rule.} other{{count} stars break a rule.}}'**
  String g52StarsBreaking(num count);

  /// No description provided for @g52AllPlacedWrong.
  ///
  /// In en, this message translates to:
  /// **'All stars placed, but something is wrong.'**
  String get g52AllPlacedWrong;

  /// No description provided for @g52StarsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} star left to place.} other{{count} stars left to place.}}'**
  String g52StarsLeft(num count);

  /// No description provided for @commonClearMarks.
  ///
  /// In en, this message translates to:
  /// **'Clear my marks'**
  String get commonClearMarks;

  /// No description provided for @g52Stars.
  ///
  /// In en, this message translates to:
  /// **'Stars'**
  String get g52Stars;

  /// No description provided for @g52Summary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{size}×{size}, {count} star} other{{size}×{size}, {count} stars}}'**
  String g52Summary(num count, Object size);

  /// No description provided for @g52RevealStar.
  ///
  /// In en, this message translates to:
  /// **'Reveal a star'**
  String get g52RevealStar;

  /// No description provided for @g52Region.
  ///
  /// In en, this message translates to:
  /// **'region {region}'**
  String g52Region(Object region);

  /// No description provided for @g52Star.
  ///
  /// In en, this message translates to:
  /// **'star'**
  String get g52Star;

  /// No description provided for @g52RuledOut.
  ///
  /// In en, this message translates to:
  /// **'ruled out'**
  String get g52RuledOut;

  /// No description provided for @g53Objective.
  ///
  /// In en, this message translates to:
  /// **'Fill every thermometer so the number beside each row and column matches how many of its cells hold mercury.'**
  String get g53Objective;

  /// No description provided for @g53Rule1.
  ///
  /// In en, this message translates to:
  /// **'Mercury rises from the round bulb end and never leaves a gap.'**
  String get g53Rule1;

  /// No description provided for @g53Rule2.
  ///
  /// In en, this message translates to:
  /// **'Tap a cell to fill up to it; tap it again to drain back below it.'**
  String get g53Rule2;

  /// No description provided for @g53Rule3.
  ///
  /// In en, this message translates to:
  /// **'A thermometer may be left empty, filled to the top, or anywhere between.'**
  String get g53Rule3;

  /// No description provided for @g53Rule4.
  ///
  /// In en, this message translates to:
  /// **'Every cell on the board belongs to exactly one thermometer.'**
  String get g53Rule4;

  /// No description provided for @g53Tip1.
  ///
  /// In en, this message translates to:
  /// **'A row whose clue equals its width must be completely full, which fixes the bottom of every thermometer crossing it.'**
  String get g53Tip1;

  /// No description provided for @g53Tip2.
  ///
  /// In en, this message translates to:
  /// **'A clue of zero empties every bulb in that line — and a bulb that cannot fill means nothing above it can either.'**
  String get g53Tip2;

  /// No description provided for @g53Tip3.
  ///
  /// In en, this message translates to:
  /// **'Work from the bulbs: mercury has to reach a cell before anything past it can fill.'**
  String get g53Tip3;

  /// No description provided for @g53AllMatch.
  ///
  /// In en, this message translates to:
  /// **'Every row and column matches.'**
  String get g53AllMatch;

  /// No description provided for @g53TooMuch.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} line has too much mercury.} other{{count} lines have too much mercury.}}'**
  String g53TooMuch(num count);

  /// No description provided for @g53NotMatching.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} line does not match yet.} other{{count} lines do not match yet.}}'**
  String g53NotMatching(num count);

  /// No description provided for @g53DrainAll.
  ///
  /// In en, this message translates to:
  /// **'Drain every thermometer'**
  String get g53DrainAll;

  /// No description provided for @g53LinesLeft.
  ///
  /// In en, this message translates to:
  /// **'Lines left'**
  String get g53LinesLeft;

  /// No description provided for @g53FillOne.
  ///
  /// In en, this message translates to:
  /// **'Fill one thermometer'**
  String get g53FillOne;

  /// No description provided for @g53ColumnClue.
  ///
  /// In en, this message translates to:
  /// **'Column {column} needs {needed}, has {has}'**
  String g53ColumnClue(Object column, Object needed, Object has);

  /// No description provided for @g53RowClue.
  ///
  /// In en, this message translates to:
  /// **'Row {row} needs {needed}, has {has}'**
  String g53RowClue(Object row, Object needed, Object has);

  /// No description provided for @g53Thermometer.
  ///
  /// In en, this message translates to:
  /// **'thermometer {number}'**
  String g53Thermometer(Object number);

  /// No description provided for @g53Bulb.
  ///
  /// In en, this message translates to:
  /// **'bulb'**
  String get g53Bulb;

  /// No description provided for @g53Tip.
  ///
  /// In en, this message translates to:
  /// **'tip'**
  String get g53Tip;

  /// No description provided for @g53Middle.
  ///
  /// In en, this message translates to:
  /// **'middle'**
  String get g53Middle;

  /// No description provided for @g53Filled.
  ///
  /// In en, this message translates to:
  /// **'filled'**
  String get g53Filled;

  /// No description provided for @g54Rule2.
  ///
  /// In en, this message translates to:
  /// **'No three of the same digit may sit together, across or down.'**
  String get g54Rule2;

  /// No description provided for @g54Rule5.
  ///
  /// In en, this message translates to:
  /// **'Shaded digits are given and cannot be changed.'**
  String get g54Rule5;

  /// No description provided for @g54Tip1.
  ///
  /// In en, this message translates to:
  /// **'A pair like 1 1 forces a 0 on both sides — look for those first.'**
  String get g54Tip1;

  /// No description provided for @g54Tip2.
  ///
  /// In en, this message translates to:
  /// **'A gap between matching digits, 0 _ 0, must take the other digit.'**
  String get g54Tip2;

  /// No description provided for @g54Tip3.
  ///
  /// In en, this message translates to:
  /// **'Everyone gets the same daily puzzle, so a solved one stays solved until tomorrow.'**
  String get g54Tip3;

  /// No description provided for @g54DailyDone.
  ///
  /// In en, this message translates to:
  /// **'Today’s puzzle is done. A new one tomorrow.'**
  String get g54DailyDone;

  /// No description provided for @g54Today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get g54Today;

  /// No description provided for @g54Daily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get g54Daily;

  /// No description provided for @g54Practice.
  ///
  /// In en, this message translates to:
  /// **'Practice'**
  String get g54Practice;

  /// No description provided for @g54DailyNumber.
  ///
  /// In en, this message translates to:
  /// **'Daily #{day}'**
  String g54DailyNumber(Object day);

  /// No description provided for @g55Objective.
  ///
  /// In en, this message translates to:
  /// **'Fill the grid with building heights so every edge number matches how many buildings are visible from that side.'**
  String get g55Objective;

  /// No description provided for @g55Rule1.
  ///
  /// In en, this message translates to:
  /// **'Each row and column uses every height from 1 to the grid size once.'**
  String get g55Rule1;

  /// No description provided for @g55Rule2.
  ///
  /// In en, this message translates to:
  /// **'A building is visible unless something taller stands in front of it.'**
  String get g55Rule2;

  /// No description provided for @g55Rule3.
  ///
  /// In en, this message translates to:
  /// **'Tap a cell, then a height. Tap the same height again to clear it.'**
  String get g55Rule3;

  /// No description provided for @g55Rule4.
  ///
  /// In en, this message translates to:
  /// **'The numbers outside the grid count visible buildings looking in.'**
  String get g55Rule4;

  /// No description provided for @g55Tip1.
  ///
  /// In en, this message translates to:
  /// **'A clue of 1 means the tallest building is right at that edge.'**
  String get g55Tip1;

  /// No description provided for @g55Tip2.
  ///
  /// In en, this message translates to:
  /// **'A clue equal to the grid size means the line climbs steadily: 1, 2, 3, and so on.'**
  String get g55Tip2;

  /// No description provided for @g55Tip3.
  ///
  /// In en, this message translates to:
  /// **'A clue of 2 on a 4×4 rules out the tallest building from the two cells nearest that edge.'**
  String get g55Tip3;

  /// No description provided for @g55AllClues.
  ///
  /// In en, this message translates to:
  /// **'Every clue matches.'**
  String get g55AllClues;

  /// No description provided for @g55HeightRepeated.
  ///
  /// In en, this message translates to:
  /// **'A height is repeated in a row or column.'**
  String get g55HeightRepeated;

  /// No description provided for @g55LinesWrong.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} line does not match its clue.} other{{count} lines do not match their clues.}}'**
  String g55LinesWrong(num count);

  /// No description provided for @g55ChooseHeight.
  ///
  /// In en, this message translates to:
  /// **'Choose a height for that cell.'**
  String get g55ChooseHeight;

  /// No description provided for @g55HeightButton.
  ///
  /// In en, this message translates to:
  /// **'Height {height}'**
  String g55HeightButton(Object height);

  /// No description provided for @g55HeightCell.
  ///
  /// In en, this message translates to:
  /// **'height {height}'**
  String g55HeightCell(Object height);

  /// No description provided for @g55ClueTop.
  ///
  /// In en, this message translates to:
  /// **'Top clue {number}: {clue} visible, currently {visible}'**
  String g55ClueTop(Object number, Object clue, Object visible);

  /// No description provided for @g55ClueBottom.
  ///
  /// In en, this message translates to:
  /// **'Bottom clue {number}: {clue} visible, currently {visible}'**
  String g55ClueBottom(Object number, Object clue, Object visible);

  /// No description provided for @g55ClueLeft.
  ///
  /// In en, this message translates to:
  /// **'Left clue {number}: {clue} visible, currently {visible}'**
  String g55ClueLeft(Object number, Object clue, Object visible);

  /// No description provided for @g55ClueRight.
  ///
  /// In en, this message translates to:
  /// **'Right clue {number}: {clue} visible, currently {visible}'**
  String g55ClueRight(Object number, Object clue, Object visible);

  /// No description provided for @g55NoMatch.
  ///
  /// In en, this message translates to:
  /// **'does not match'**
  String get g55NoMatch;

  /// No description provided for @g56Objective.
  ///
  /// In en, this message translates to:
  /// **'Fill the grid so each row and column uses every value once, and every inequality sign between two cells holds.'**
  String get g56Objective;

  /// No description provided for @g56Rule1.
  ///
  /// In en, this message translates to:
  /// **'A row or column of an N×N grid uses each value from 1 to N once.'**
  String get g56Rule1;

  /// No description provided for @g56Rule2.
  ///
  /// In en, this message translates to:
  /// **'The signs between cells point at the smaller value.'**
  String get g56Rule2;

  /// No description provided for @g56Rule3.
  ///
  /// In en, this message translates to:
  /// **'Tap a cell, then a value. Tap the same value again to clear it.'**
  String get g56Rule3;

  /// No description provided for @g56Rule4.
  ///
  /// In en, this message translates to:
  /// **'Only some cells are given — the signs carry most of the puzzle.'**
  String get g56Rule4;

  /// No description provided for @g56Tip1.
  ///
  /// In en, this message translates to:
  /// **'A chain of signs all pointing the same way fixes the whole run: on a 5×5, a < b < c < d < e can only be 1 2 3 4 5.'**
  String get g56Tip1;

  /// No description provided for @g56Tip2.
  ///
  /// In en, this message translates to:
  /// **'A cell on the large side of a sign can never be 1, and one on the small side can never be N.'**
  String get g56Tip2;

  /// No description provided for @g56Tip3.
  ///
  /// In en, this message translates to:
  /// **'Every sign in the puzzle is needed — if you can ignore one, you have made a mistake somewhere.'**
  String get g56Tip3;

  /// No description provided for @g56AllSigns.
  ///
  /// In en, this message translates to:
  /// **'Every sign holds.'**
  String get g56AllSigns;

  /// No description provided for @g56ValueRepeated.
  ///
  /// In en, this message translates to:
  /// **'A value is repeated in a row or column.'**
  String get g56ValueRepeated;

  /// No description provided for @g56SignsBroken.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} sign is contradicted.} other{{count} signs are contradicted.}}'**
  String g56SignsBroken(num count);

  /// No description provided for @g56ChooseValue.
  ///
  /// In en, this message translates to:
  /// **'Choose a value for that cell.'**
  String get g56ChooseValue;

  /// No description provided for @g56ValueButton.
  ///
  /// In en, this message translates to:
  /// **'Value {value}'**
  String g56ValueButton(Object value);

  /// No description provided for @g56ValueCell.
  ///
  /// In en, this message translates to:
  /// **'value {value}'**
  String g56ValueCell(Object value);

  /// No description provided for @g56Sign.
  ///
  /// In en, this message translates to:
  /// **'Sign between row {row1} column {col1} and row {row2} column {col2}: the first is smaller'**
  String g56Sign(Object row1, Object col1, Object row2, Object col2);

  /// No description provided for @g56Contradicted.
  ///
  /// In en, this message translates to:
  /// **'contradicted'**
  String get g56Contradicted;

  /// No description provided for @g57Objective.
  ///
  /// In en, this message translates to:
  /// **'Fill the grid with the numbers 1 upwards so each number touches the next.'**
  String get g57Objective;

  /// No description provided for @g57Rule1.
  ///
  /// In en, this message translates to:
  /// **'Touching includes diagonals, so a number has up to eight neighbours.'**
  String get g57Rule1;

  /// No description provided for @g57Rule2.
  ///
  /// In en, this message translates to:
  /// **'Every cell is used exactly once, and every number appears once.'**
  String get g57Rule2;

  /// No description provided for @g57Rule3.
  ///
  /// In en, this message translates to:
  /// **'Tap a cell, then a number. Tap the same number again to clear it.'**
  String get g57Rule3;

  /// No description provided for @g57Rule4.
  ///
  /// In en, this message translates to:
  /// **'The first and last numbers are always given.'**
  String get g57Rule4;

  /// No description provided for @g57Tip1.
  ///
  /// In en, this message translates to:
  /// **'Work outwards from a given number — its neighbours are the only places the next number can go.'**
  String get g57Tip1;

  /// No description provided for @g57Tip2.
  ///
  /// In en, this message translates to:
  /// **'When two givens are a few apart, count the cells between them: the gap has to be bridged exactly.'**
  String get g57Tip2;

  /// No description provided for @g57Tip3.
  ///
  /// In en, this message translates to:
  /// **'A corner cell has only three neighbours, so the chain usually has to pass straight through it.'**
  String get g57Tip3;

  /// No description provided for @g57ChainDone.
  ///
  /// In en, this message translates to:
  /// **'The chain runs all the way through.'**
  String get g57ChainDone;

  /// No description provided for @g57NumberTwice.
  ///
  /// In en, this message translates to:
  /// **'A number is used more than once.'**
  String get g57NumberTwice;

  /// No description provided for @g57NotTouching.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} number does not touch the next.} other{{count} numbers do not touch the next.}}'**
  String g57NotTouching(num count);

  /// No description provided for @g57ChooseNumber.
  ///
  /// In en, this message translates to:
  /// **'Choose a number for that cell.'**
  String get g57ChooseNumber;

  /// No description provided for @g57LeftNext.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} cell left — next is {next}.} other{{count} cells left — next is {next}.}}'**
  String g57LeftNext(num count, Object next);

  /// No description provided for @g57AlreadyPlaced.
  ///
  /// In en, this message translates to:
  /// **'already placed'**
  String get g57AlreadyPlaced;

  /// No description provided for @g57NextNeeded.
  ///
  /// In en, this message translates to:
  /// **'next needed'**
  String get g57NextNeeded;

  /// No description provided for @g57NotTouchingNext.
  ///
  /// In en, this message translates to:
  /// **'does not touch the next'**
  String get g57NotTouchingNext;

  /// No description provided for @g58Objective.
  ///
  /// In en, this message translates to:
  /// **'Fill the grid with the numbers 1 upwards so each number sits next to the one after it.'**
  String get g58Objective;

  /// No description provided for @g58Rule1.
  ///
  /// In en, this message translates to:
  /// **'Next to means across or down only — diagonals do not count.'**
  String get g58Rule1;

  /// No description provided for @g58Tip1.
  ///
  /// In en, this message translates to:
  /// **'With only four directions, a corner cell has two neighbours — the chain has to turn there.'**
  String get g58Tip1;

  /// No description provided for @g58Tip2.
  ///
  /// In en, this message translates to:
  /// **'Two givens that differ by two have exactly one cell between them, and it must touch both.'**
  String get g58Tip2;

  /// No description provided for @g58Tip3.
  ///
  /// In en, this message translates to:
  /// **'This is Hidato without diagonals, which makes each step far more forced.'**
  String get g58Tip3;

  /// No description provided for @g59Objective.
  ///
  /// In en, this message translates to:
  /// **'Fill the grid so every row and column holds each digit once, and every cage hits its target.'**
  String get g59Objective;

  /// No description provided for @g59Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a cell, then tap a digit to place it.'**
  String get g59Rule1;

  /// No description provided for @g59Rule2.
  ///
  /// In en, this message translates to:
  /// **'A cage is the group outlined in bold; its label reads operator first, as in +12 or ×24.'**
  String get g59Rule2;

  /// No description provided for @g59Rule3.
  ///
  /// In en, this message translates to:
  /// **'Subtraction and division work either way round.'**
  String get g59Rule3;

  /// No description provided for @g59Rule4.
  ///
  /// In en, this message translates to:
  /// **'A cage with a bare number simply holds that digit.'**
  String get g59Rule4;

  /// No description provided for @g59Tip1.
  ///
  /// In en, this message translates to:
  /// **'A two-cell cage with a large product usually has only one pair that fits.'**
  String get g59Tip1;

  /// No description provided for @g59Tip2.
  ///
  /// In en, this message translates to:
  /// **'Start where a cage and a nearly full row cross — the cage narrows the digit and the row rules out the rest.'**
  String get g59Tip2;

  /// No description provided for @g59Tip3.
  ///
  /// In en, this message translates to:
  /// **'Calcudoku is the same puzzle as Math Cages, with the operator written first.'**
  String get g59Tip3;

  /// No description provided for @g60Objective.
  ///
  /// In en, this message translates to:
  /// **'Fill every region with the numbers 1 up to its size, so no two touching cells hold the same number.'**
  String get g60Objective;

  /// No description provided for @g60Rule1.
  ///
  /// In en, this message translates to:
  /// **'A region of three cells holds 1, 2 and 3 — each exactly once.'**
  String get g60Rule1;

  /// No description provided for @g60Rule2.
  ///
  /// In en, this message translates to:
  /// **'Touching includes diagonals, so a number has up to eight neighbours it may not repeat in.'**
  String get g60Rule2;

  /// No description provided for @g60Rule4.
  ///
  /// In en, this message translates to:
  /// **'Given numbers are printed in bold and cannot be changed.'**
  String get g60Rule4;

  /// No description provided for @g60Tip1.
  ///
  /// In en, this message translates to:
  /// **'Start with the smallest regions. A two-cell region only has two arrangements.'**
  String get g60Tip1;

  /// No description provided for @g60Tip2.
  ///
  /// In en, this message translates to:
  /// **'A 1 rules out 1 in all eight cells around it, which often settles a neighbouring region at once.'**
  String get g60Tip2;

  /// No description provided for @g60Tip3.
  ///
  /// In en, this message translates to:
  /// **'Where a large region wraps around a small one, the small one usually resolves first.'**
  String get g60Tip3;

  /// No description provided for @g60AllRegions.
  ///
  /// In en, this message translates to:
  /// **'Every region is filled correctly.'**
  String get g60AllRegions;

  /// No description provided for @g60RepeatedInRegion.
  ///
  /// In en, this message translates to:
  /// **'A number is repeated inside a region.'**
  String get g60RepeatedInRegion;

  /// No description provided for @g60PairsTouching.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} pair of touching cells shares a number.} other{{count} pairs of touching cells share a number.}}'**
  String g60PairsTouching(num count);

  /// No description provided for @g60RegionHolds.
  ///
  /// In en, this message translates to:
  /// **'That region holds 1 to {highest} — choose one.'**
  String g60RegionHolds(Object highest);

  /// No description provided for @g60CellsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} cell left.} other{{count} cells left.}}'**
  String g60CellsLeft(num count);

  /// No description provided for @g60TooLarge.
  ///
  /// In en, this message translates to:
  /// **'too large for this region'**
  String get g60TooLarge;

  /// No description provided for @g60Region.
  ///
  /// In en, this message translates to:
  /// **'region {region} of {size} cells'**
  String g60Region(Object region, Object size);

  /// No description provided for @g61Objective.
  ///
  /// In en, this message translates to:
  /// **'Divide the whole grid into regions, one around each dot, so every region looks the same after a half turn about its dot.'**
  String get g61Objective;

  /// No description provided for @g61Rule1.
  ///
  /// In en, this message translates to:
  /// **'Every cell belongs to exactly one region, and every region holds exactly one dot.'**
  String get g61Rule1;

  /// No description provided for @g61Rule2.
  ///
  /// In en, this message translates to:
  /// **'A region must be unchanged by a 180° turn about its own dot.'**
  String get g61Rule2;

  /// No description provided for @g61Rule3.
  ///
  /// In en, this message translates to:
  /// **'A region has to be joined up — cells touching only at a corner are not connected.'**
  String get g61Rule3;

  /// No description provided for @g61Rule4.
  ///
  /// In en, this message translates to:
  /// **'Tap a cell to give it to the nearest galaxy that can take it. Tap again to cycle through the others, and long-press to clear it.'**
  String get g61Rule4;

  /// No description provided for @g61Tip1.
  ///
  /// In en, this message translates to:
  /// **'Each tap claims the cell and its mirror at once, so you are always placing a symmetric pair.'**
  String get g61Tip1;

  /// No description provided for @g61Tip2.
  ///
  /// In en, this message translates to:
  /// **'Start at the corners and edges. A cell near the rim can only belong to a dot near the same rim, so there is often just one choice.'**
  String get g61Tip2;

  /// No description provided for @g61Tip3.
  ///
  /// In en, this message translates to:
  /// **'A dot in the middle of a cell can own that cell alone; a dot on an edge or corner always owns at least two or four.'**
  String get g61Tip3;

  /// No description provided for @g61AllWhole.
  ///
  /// In en, this message translates to:
  /// **'Every galaxy is whole and symmetric.'**
  String get g61AllWhole;

  /// No description provided for @g61NotJoined.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} galaxy is not joined up.} other{{count} galaxies are not joined up.}}'**
  String g61NotJoined(num count);

  /// No description provided for @g61NoMirror.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} cell has no mirror in its galaxy.} other{{count} cells have no mirror in their galaxy.}}'**
  String g61NoMirror(num count);

  /// No description provided for @g61AllClaimed.
  ///
  /// In en, this message translates to:
  /// **'Every cell is claimed — check the shapes.'**
  String get g61AllClaimed;

  /// No description provided for @g61LeftClaim.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} cell left to claim. Filling galaxy {galaxy}.} other{{count} cells left to claim. Filling galaxy {galaxy}.}}'**
  String g61LeftClaim(num count, Object galaxy);

  /// No description provided for @g61ClearClaims.
  ///
  /// In en, this message translates to:
  /// **'Clear my claims'**
  String get g61ClearClaims;

  /// No description provided for @g61Detail.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{size}×{size} · {count} galaxy} other{{size}×{size} · {count} galaxies}}'**
  String g61Detail(num count, Object size);

  /// No description provided for @g61Galaxy.
  ///
  /// In en, this message translates to:
  /// **'Galaxy {number}'**
  String g61Galaxy(Object number);

  /// No description provided for @g61GalaxyCell.
  ///
  /// In en, this message translates to:
  /// **'galaxy {number}'**
  String g61GalaxyCell(Object number);

  /// No description provided for @g61Unclaimed.
  ///
  /// In en, this message translates to:
  /// **'unclaimed'**
  String get g61Unclaimed;

  /// No description provided for @g61Dot.
  ///
  /// In en, this message translates to:
  /// **'dot'**
  String get g61Dot;

  /// No description provided for @g61OutOfReach.
  ///
  /// In en, this message translates to:
  /// **'out of reach for galaxy {number}'**
  String g61OutOfReach(Object number);

  /// No description provided for @g61Options.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} option} other{{count} options}}'**
  String g61Options(num count);

  /// No description provided for @g62Objective.
  ///
  /// In en, this message translates to:
  /// **'Colour every cell light or dark so that each colour forms one connected region, and no 2×2 square is all one colour.'**
  String get g62Objective;

  /// No description provided for @g62Rule1.
  ///
  /// In en, this message translates to:
  /// **'Connected means joined edge to edge — touching at a corner does not count.'**
  String get g62Rule1;

  /// No description provided for @g62Rule2.
  ///
  /// In en, this message translates to:
  /// **'Every cell ends up one colour or the other; none is left blank.'**
  String get g62Rule2;

  /// No description provided for @g62Rule3.
  ///
  /// In en, this message translates to:
  /// **'Tap a cell to cycle it: blank, light, dark, blank.'**
  String get g62Rule3;

  /// No description provided for @g62Rule4.
  ///
  /// In en, this message translates to:
  /// **'Given cells are marked and cannot be changed.'**
  String get g62Rule4;

  /// No description provided for @g62Tip1.
  ///
  /// In en, this message translates to:
  /// **'Look for a cell where one colour would make a 2×2 block. The other colour is then forced.'**
  String get g62Tip1;

  /// No description provided for @g62Tip2.
  ///
  /// In en, this message translates to:
  /// **'A colour cannot be walled off. If colouring a cell would cut a region in two, it must be the other colour.'**
  String get g62Tip2;

  /// No description provided for @g62Tip3.
  ///
  /// In en, this message translates to:
  /// **'Corners are a good start: a corner and its two neighbours often settle each other.'**
  String get g62Tip3;

  /// No description provided for @g62AllWhole.
  ///
  /// In en, this message translates to:
  /// **'Both regions are whole, with no 2×2 block.'**
  String get g62AllWhole;

  /// No description provided for @g62Blocks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} 2×2 square is all one colour.} other{{count} 2×2 squares are all one colour.}}'**
  String g62Blocks(num count);

  /// No description provided for @g62LightSplit.
  ///
  /// In en, this message translates to:
  /// **'The light region is in more than one piece.'**
  String get g62LightSplit;

  /// No description provided for @g62DarkSplit.
  ///
  /// In en, this message translates to:
  /// **'The dark region is in more than one piece.'**
  String get g62DarkSplit;

  /// No description provided for @g62BothSplit.
  ///
  /// In en, this message translates to:
  /// **'Both regions are in more than one piece.'**
  String get g62BothSplit;

  /// No description provided for @g62CellsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} cell left to colour.} other{{count} cells left to colour.}}'**
  String g62CellsLeft(num count);

  /// No description provided for @commonClearColours.
  ///
  /// In en, this message translates to:
  /// **'Clear my colours'**
  String get commonClearColours;

  /// No description provided for @g62Light.
  ///
  /// In en, this message translates to:
  /// **'light'**
  String get g62Light;

  /// No description provided for @g62Dark.
  ///
  /// In en, this message translates to:
  /// **'dark'**
  String get g62Dark;

  /// No description provided for @g62InBlock.
  ///
  /// In en, this message translates to:
  /// **'in a 2 by 2 square of one colour'**
  String get g62InBlock;

  /// No description provided for @g63Objective.
  ///
  /// In en, this message translates to:
  /// **'A complete set of dominoes is laid out face up, but the lines between them are missing. Pair up neighbouring cells to find every domino.'**
  String get g63Objective;

  /// No description provided for @g63Rule1.
  ///
  /// In en, this message translates to:
  /// **'Each domino covers two cells that share an edge.'**
  String get g63Rule1;

  /// No description provided for @g63Rule2.
  ///
  /// In en, this message translates to:
  /// **'Every domino in the set appears exactly once, so no two pairs may read the same.'**
  String get g63Rule2;

  /// No description provided for @g63Rule3.
  ///
  /// In en, this message translates to:
  /// **'Every cell belongs to exactly one domino.'**
  String get g63Rule3;

  /// No description provided for @g63Rule4.
  ///
  /// In en, this message translates to:
  /// **'Tap one cell then a neighbour to pair them; tap a paired cell twice to break it.'**
  String get g63Rule4;

  /// No description provided for @g63Tip1.
  ///
  /// In en, this message translates to:
  /// **'Start with a pair of numbers that appears only once on the whole grid — that domino has only one possible home.'**
  String get g63Tip1;

  /// No description provided for @g63Tip2.
  ///
  /// In en, this message translates to:
  /// **'The tally below shows which dominoes you still owe. A number that appears in few places is worth looking at.'**
  String get g63Tip2;

  /// No description provided for @g63Tip3.
  ///
  /// In en, this message translates to:
  /// **'A cell in a corner has only two neighbours, so it is often settled early.'**
  String get g63Tip3;

  /// No description provided for @g63AllFound.
  ///
  /// In en, this message translates to:
  /// **'Every domino is accounted for.'**
  String get g63AllFound;

  /// No description provided for @g63UsedTwice.
  ///
  /// In en, this message translates to:
  /// **'You have used {dominoes} more than once.'**
  String g63UsedTwice(Object dominoes);

  /// No description provided for @g63TapNeighbour.
  ///
  /// In en, this message translates to:
  /// **'Now tap a neighbouring cell.'**
  String get g63TapNeighbour;

  /// No description provided for @g63StillToFind.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} domino still to find.} other{{count} dominoes still to find.}}'**
  String g63StillToFind(num count);

  /// No description provided for @g63ClearPairings.
  ///
  /// In en, this message translates to:
  /// **'Clear my pairings'**
  String get g63ClearPairings;

  /// No description provided for @g63Set.
  ///
  /// In en, this message translates to:
  /// **'The {range} set'**
  String g63Set(Object range);

  /// No description provided for @g63RevealDomino.
  ///
  /// In en, this message translates to:
  /// **'Reveal a domino'**
  String get g63RevealDomino;

  /// No description provided for @g63Domino.
  ///
  /// In en, this message translates to:
  /// **'Domino {low} {high}'**
  String g63Domino(Object low, Object high);

  /// No description provided for @g63ToFind.
  ///
  /// In en, this message translates to:
  /// **'still to find'**
  String get g63ToFind;

  /// No description provided for @g63Found.
  ///
  /// In en, this message translates to:
  /// **'found'**
  String get g63Found;

  /// No description provided for @g63Paired.
  ///
  /// In en, this message translates to:
  /// **'paired'**
  String get g63Paired;

  /// No description provided for @g63Unpaired.
  ///
  /// In en, this message translates to:
  /// **'unpaired'**
  String get g63Unpaired;

  /// No description provided for @g63Duplicate.
  ///
  /// In en, this message translates to:
  /// **'duplicate domino'**
  String get g63Duplicate;

  /// No description provided for @g64Objective.
  ///
  /// In en, this message translates to:
  /// **'Draw one closed loop through the circles. The loop runs between neighbouring cells, never crosses itself, and need not visit every cell.'**
  String get g64Objective;

  /// No description provided for @g64Rule1.
  ///
  /// In en, this message translates to:
  /// **'A white circle: the loop passes straight through, and must turn in at least one of the cells on either side.'**
  String get g64Rule1;

  /// No description provided for @g64Rule2.
  ///
  /// In en, this message translates to:
  /// **'A black circle: the loop turns at the circle, and must run straight through both cells on either side.'**
  String get g64Rule2;

  /// No description provided for @g64Rule3.
  ///
  /// In en, this message translates to:
  /// **'Tap between two neighbouring cells to draw or erase that segment.'**
  String get g64Rule3;

  /// No description provided for @g64Rule4.
  ///
  /// In en, this message translates to:
  /// **'Every circle must lie on the loop.'**
  String get g64Rule4;

  /// No description provided for @g64Tip1.
  ///
  /// In en, this message translates to:
  /// **'A black circle on an edge of the grid has only one way to turn, so start there.'**
  String get g64Tip1;

  /// No description provided for @g64Tip2.
  ///
  /// In en, this message translates to:
  /// **'Two white circles side by side must both run straight, so the loop goes straight along both and has to turn just beyond them.'**
  String get g64Tip2;

  /// No description provided for @g64Tip3.
  ///
  /// In en, this message translates to:
  /// **'A black circle needs two cells of clear run on each side, so it can never sit next to the border in the direction it runs.'**
  String get g64Tip3;

  /// No description provided for @g64AllDone.
  ///
  /// In en, this message translates to:
  /// **'One loop, and every circle obeyed.'**
  String get g64AllDone;

  /// No description provided for @g64TapBetween.
  ///
  /// In en, this message translates to:
  /// **'Tap between two cells to draw a segment.'**
  String get g64TapBetween;

  /// No description provided for @g64Branches.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} cell has more than two segments.} other{{count} cells have more than two segments.}}'**
  String g64Branches(num count);

  /// No description provided for @g64LooseEnds.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} loose end — the loop must close.} other{{count} loose ends — the loop must close.}}'**
  String g64LooseEnds(num count);

  /// No description provided for @g64CirclesBroken.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} circle is not satisfied.} other{{count} circles are not satisfied.}}'**
  String g64CirclesBroken(num count);

  /// No description provided for @g64SegmentsDrawn.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} segment drawn.} other{{count} segments drawn.}}'**
  String g64SegmentsDrawn(num count);

  /// No description provided for @g64EraseLoop.
  ///
  /// In en, this message translates to:
  /// **'Erase my loop'**
  String get g64EraseLoop;

  /// No description provided for @g64Circles.
  ///
  /// In en, this message translates to:
  /// **'Circles'**
  String get g64Circles;

  /// No description provided for @g64RevealSegment.
  ///
  /// In en, this message translates to:
  /// **'Reveal a segment'**
  String get g64RevealSegment;

  /// No description provided for @g64Segment.
  ///
  /// In en, this message translates to:
  /// **'Segment between row {row1} column {col1} and row {row2} column {col2}'**
  String g64Segment(Object row1, Object col1, Object row2, Object col2);

  /// No description provided for @g64Drawn.
  ///
  /// In en, this message translates to:
  /// **'drawn'**
  String get g64Drawn;

  /// No description provided for @g65Objective.
  ///
  /// In en, this message translates to:
  /// **'Shade some cells so every numbered corner has exactly that many shaded cells touching it, and all the unshaded cells stay joined up.'**
  String get g65Objective;

  /// No description provided for @g65Rule1.
  ///
  /// In en, this message translates to:
  /// **'A number sits on a corner, not in a cell, and counts the cells around that corner — four inside the grid, two along an edge, one in a grid corner.'**
  String get g65Rule1;

  /// No description provided for @g65Rule2.
  ///
  /// In en, this message translates to:
  /// **'The unshaded cells form the creek, and it must be one piece: cells joined edge to edge, never only at a corner.'**
  String get g65Rule2;

  /// No description provided for @g65Rule3.
  ///
  /// In en, this message translates to:
  /// **'Tap a cell to cycle it: blank, shaded, clear, blank.'**
  String get g65Rule3;

  /// No description provided for @g65Rule4.
  ///
  /// In en, this message translates to:
  /// **'Marking a cell clear is a note to yourself, and the creek is judged on them.'**
  String get g65Rule4;

  /// No description provided for @g65Tip1.
  ///
  /// In en, this message translates to:
  /// **'A 0 settles every cell around it at once, and a 4 does the same.'**
  String get g65Tip1;

  /// No description provided for @g65Tip2.
  ///
  /// In en, this message translates to:
  /// **'A corner of the grid touches one cell, so its number is the answer for that cell outright.'**
  String get g65Tip2;

  /// No description provided for @g65Tip3.
  ///
  /// In en, this message translates to:
  /// **'Watch for a shaded diagonal: two cells meeting only at a corner do not join the creek, so a diagonal cuts it in two.'**
  String get g65Tip3;

  /// No description provided for @g65AllDone.
  ///
  /// In en, this message translates to:
  /// **'Every corner matches and the creek is whole.'**
  String get g65AllDone;

  /// No description provided for @g65CornersBroken.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} corner cannot be satisfied now.} other{{count} corners cannot be satisfied now.}}'**
  String g65CornersBroken(num count);

  /// No description provided for @g65Split.
  ///
  /// In en, this message translates to:
  /// **'The creek is in more than one piece.'**
  String get g65Split;

  /// No description provided for @g65AllDecided.
  ///
  /// In en, this message translates to:
  /// **'Every cell is decided — check the corners.'**
  String get g65AllDecided;

  /// No description provided for @g65ClearShading.
  ///
  /// In en, this message translates to:
  /// **'Clear my shading'**
  String get g65ClearShading;

  /// No description provided for @g65Corner.
  ///
  /// In en, this message translates to:
  /// **'Corner {row}, {col}: {value}'**
  String g65Corner(Object row, Object col, Object value);

  /// No description provided for @g65CannotSatisfy.
  ///
  /// In en, this message translates to:
  /// **'cannot be satisfied'**
  String get g65CannotSatisfy;

  /// No description provided for @g65Clear.
  ///
  /// In en, this message translates to:
  /// **'clear'**
  String get g65Clear;

  /// No description provided for @g65BesideBroken.
  ///
  /// In en, this message translates to:
  /// **'beside a corner that cannot be satisfied'**
  String get g65BesideBroken;

  /// No description provided for @commonTurn.
  ///
  /// In en, this message translates to:
  /// **'Turn'**
  String get commonTurn;

  /// No description provided for @commonFlip.
  ///
  /// In en, this message translates to:
  /// **'Flip'**
  String get commonFlip;

  /// No description provided for @commonPickPieceFirst.
  ///
  /// In en, this message translates to:
  /// **'Pick a piece first.'**
  String get commonPickPieceFirst;

  /// No description provided for @commonPieceNoFit.
  ///
  /// In en, this message translates to:
  /// **'That piece does not fit there.'**
  String get commonPieceNoFit;

  /// No description provided for @commonPiece.
  ///
  /// In en, this message translates to:
  /// **'Piece {name}'**
  String commonPiece(Object name);

  /// No description provided for @commonInTray.
  ///
  /// In en, this message translates to:
  /// **'in the tray'**
  String get commonInTray;

  /// No description provided for @commonOnBoardAt.
  ///
  /// In en, this message translates to:
  /// **'on the board at row {row} column {col}'**
  String commonOnBoardAt(Object row, Object col);

  /// No description provided for @commonTurnNumber.
  ///
  /// In en, this message translates to:
  /// **'turn {turn}'**
  String commonTurnNumber(Object turn);

  /// No description provided for @commonPiecesPlaced.
  ///
  /// In en, this message translates to:
  /// **'{placed} of {total} pieces placed.'**
  String commonPiecesPlaced(Object placed, Object total);

  /// No description provided for @g66Objective.
  ///
  /// In en, this message translates to:
  /// **'Shade a rectangle around each number, as large as the number says, leaving the unshaded water in one piece.'**
  String get g66Objective;

  /// No description provided for @g66Rule1.
  ///
  /// In en, this message translates to:
  /// **'Every shaded block is a rectangle holding exactly one number, and its area equals that number.'**
  String get g66Rule1;

  /// No description provided for @g66Rule2.
  ///
  /// In en, this message translates to:
  /// **'Two shaded rectangles never touch, not even at a corner.'**
  String get g66Rule2;

  /// No description provided for @g66Rule3.
  ///
  /// In en, this message translates to:
  /// **'The unshaded cells must all join up, edge to edge.'**
  String get g66Rule3;

  /// No description provided for @g66Rule4.
  ///
  /// In en, this message translates to:
  /// **'No 2×2 block may be entirely unshaded.'**
  String get g66Rule4;

  /// No description provided for @g66Rule5.
  ///
  /// In en, this message translates to:
  /// **'Tap a cell to cycle it: blank, water, shaded, blank.'**
  String get g66Rule5;

  /// No description provided for @g66Tip1.
  ///
  /// In en, this message translates to:
  /// **'A 1 is its own rectangle, so every cell around it is water.'**
  String get g66Tip1;

  /// No description provided for @g66Tip2.
  ///
  /// In en, this message translates to:
  /// **'The no-2×2 rule is the one that does the work: any 2×2 of water means a rectangle has to reach into it.'**
  String get g66Tip2;

  /// No description provided for @g66Tip3.
  ///
  /// In en, this message translates to:
  /// **'A number near an edge has fewer shapes available — a 6 one cell from the side can only be 2×3.'**
  String get g66Tip3;

  /// No description provided for @g66AllDone.
  ///
  /// In en, this message translates to:
  /// **'Every rectangle fits and the water is whole.'**
  String get g66AllDone;

  /// No description provided for @g66WaterBlocks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} 2×2 block is all water.} other{{count} 2×2 blocks are all water.}}'**
  String g66WaterBlocks(num count);

  /// No description provided for @g66NotRectangle.
  ///
  /// In en, this message translates to:
  /// **'A shaded block is not a rectangle.'**
  String get g66NotRectangle;

  /// No description provided for @g66WrongNumber.
  ///
  /// In en, this message translates to:
  /// **'A shaded block does not match its number.'**
  String get g66WrongNumber;

  /// No description provided for @g66CornerTouch.
  ///
  /// In en, this message translates to:
  /// **'Two shaded blocks meet at a corner.'**
  String get g66CornerTouch;

  /// No description provided for @g66WaterSplit.
  ///
  /// In en, this message translates to:
  /// **'The water is in more than one piece.'**
  String get g66WaterSplit;

  /// No description provided for @g66AllDecided.
  ///
  /// In en, this message translates to:
  /// **'Every cell is decided — check the rectangles.'**
  String get g66AllDecided;

  /// No description provided for @commonCellsLeftToDecide.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} cell left to decide.} other{{count} cells left to decide.}}'**
  String commonCellsLeftToDecide(num count);

  /// No description provided for @g66Water.
  ///
  /// In en, this message translates to:
  /// **'water'**
  String get g66Water;

  /// No description provided for @g67Objective.
  ///
  /// In en, this message translates to:
  /// **'Place black triangles in the white cells so that every white area left over is a rectangle — upright, or tilted 45°.'**
  String get g67Objective;

  /// No description provided for @g67Rule1.
  ///
  /// In en, this message translates to:
  /// **'A triangle fills half a cell, cut corner to corner. At most one per cell.'**
  String get g67Rule1;

  /// No description provided for @g67Rule2.
  ///
  /// In en, this message translates to:
  /// **'A number on a black wall counts the triangles in the cells directly beside it.'**
  String get g67Rule2;

  /// No description provided for @g67Rule3.
  ///
  /// In en, this message translates to:
  /// **'Tap near a corner of a cell to put a triangle in that corner; tap the same corner again to remove it.'**
  String get g67Rule3;

  /// No description provided for @g67Rule4.
  ///
  /// In en, this message translates to:
  /// **'Tap the middle of a cell to dot it, a note to yourself that no triangle goes there.'**
  String get g67Rule4;

  /// No description provided for @g67Tip1.
  ///
  /// In en, this message translates to:
  /// **'A 0 means every cell beside it stays fully white.'**
  String get g67Tip1;

  /// No description provided for @g67Tip2.
  ///
  /// In en, this message translates to:
  /// **'Tilted rectangles are built from triangles all the way round their rim — four make the smallest diamond.'**
  String get g67Tip2;

  /// No description provided for @g67Tip3.
  ///
  /// In en, this message translates to:
  /// **'A white corner can never be pointed: if an area would end in a 45° wedge, something is wrong nearby.'**
  String get g67Tip3;

  /// No description provided for @g67AllDone.
  ///
  /// In en, this message translates to:
  /// **'Every white area is a rectangle.'**
  String get g67AllDone;

  /// No description provided for @g67NumbersBroken.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} number cannot be met now.} other{{count} numbers cannot be met now.}}'**
  String g67NumbersBroken(num count);

  /// No description provided for @g67NotRectangle.
  ///
  /// In en, this message translates to:
  /// **'A white area can no longer be a rectangle.'**
  String get g67NotRectangle;

  /// No description provided for @g67TapCorner.
  ///
  /// In en, this message translates to:
  /// **'Tap a corner of a cell to place a triangle.'**
  String get g67TapCorner;

  /// No description provided for @g67TrianglesPlaced.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} triangle placed.} other{{count} triangles placed.}}'**
  String g67TrianglesPlaced(num count);

  /// No description provided for @g67ClearTriangles.
  ///
  /// In en, this message translates to:
  /// **'Clear my triangles'**
  String get g67ClearTriangles;

  /// No description provided for @g67Triangles.
  ///
  /// In en, this message translates to:
  /// **'Triangles'**
  String get g67Triangles;

  /// No description provided for @g67WallNumbered.
  ///
  /// In en, this message translates to:
  /// **'wall numbered {number}'**
  String g67WallNumbered(Object number);

  /// No description provided for @g67CannotMeet.
  ///
  /// In en, this message translates to:
  /// **'cannot be met'**
  String get g67CannotMeet;

  /// No description provided for @commonSatisfied.
  ///
  /// In en, this message translates to:
  /// **'satisfied'**
  String get commonSatisfied;

  /// No description provided for @g67TriNE.
  ///
  /// In en, this message translates to:
  /// **'triangle in the north-east corner'**
  String get g67TriNE;

  /// No description provided for @g67TriSE.
  ///
  /// In en, this message translates to:
  /// **'triangle in the south-east corner'**
  String get g67TriSE;

  /// No description provided for @g67TriSW.
  ///
  /// In en, this message translates to:
  /// **'triangle in the south-west corner'**
  String get g67TriSW;

  /// No description provided for @g67TriNW.
  ///
  /// In en, this message translates to:
  /// **'triangle in the north-west corner'**
  String get g67TriNW;

  /// No description provided for @g67Dotted.
  ///
  /// In en, this message translates to:
  /// **'dotted'**
  String get g67Dotted;

  /// No description provided for @g67BreaksRectangle.
  ///
  /// In en, this message translates to:
  /// **'breaks a rectangle'**
  String get g67BreaksRectangle;

  /// No description provided for @g68Objective.
  ///
  /// In en, this message translates to:
  /// **'Fit pieces onto the board and clear lines for as long as you can.'**
  String get g68Objective;

  /// No description provided for @g68Rule1.
  ///
  /// In en, this message translates to:
  /// **'Drag a piece from the tray onto the board. Or tap a piece, then tap where its middle should go.'**
  String get g68Rule1;

  /// No description provided for @g68Rule2.
  ///
  /// In en, this message translates to:
  /// **'A row or column with every square filled clears at once.'**
  String get g68Rule2;

  /// No description provided for @g68Rule3.
  ///
  /// In en, this message translates to:
  /// **'Pieces cannot be turned. A new set of three arrives when all three are placed.'**
  String get g68Rule3;

  /// No description provided for @g68Rule4.
  ///
  /// In en, this message translates to:
  /// **'The game ends when none of the pieces left will fit.'**
  String get g68Rule4;

  /// No description provided for @g68Rule5.
  ///
  /// In en, this message translates to:
  /// **'Each square placed scores 1. Lines score 10, and clearing several at once scores more: 30 for two, 60 for three.'**
  String get g68Rule5;

  /// No description provided for @g68Tip1.
  ///
  /// In en, this message translates to:
  /// **'Keep room for the big 3×3 square and the straight five — they need the most space.'**
  String get g68Tip1;

  /// No description provided for @g68Tip2.
  ///
  /// In en, this message translates to:
  /// **'Clearing a row and a column together counts as two lines.'**
  String get g68Tip2;

  /// No description provided for @g68NoRoom.
  ///
  /// In en, this message translates to:
  /// **'No room left for any piece.'**
  String get g68NoRoom;

  /// No description provided for @g68TapMiddle.
  ///
  /// In en, this message translates to:
  /// **'Tap where the middle of the piece goes.'**
  String get g68TapMiddle;

  /// No description provided for @g68DragHint.
  ///
  /// In en, this message translates to:
  /// **'Drag a piece onto the board, or tap it and then a square.'**
  String get g68DragHint;

  /// No description provided for @g68Lines.
  ///
  /// In en, this message translates to:
  /// **'Lines'**
  String get g68Lines;

  /// No description provided for @g68NoRoomBanner.
  ///
  /// In en, this message translates to:
  /// **'No room left'**
  String get g68NoRoomBanner;

  /// No description provided for @g68FinalScore.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Final score: {score} · {count} line} other{Final score: {score} · {count} lines}}'**
  String g68FinalScore(num count, Object score);

  /// No description provided for @g68Filled.
  ///
  /// In en, this message translates to:
  /// **'filled'**
  String get g68Filled;

  /// No description provided for @g68PieceOf.
  ///
  /// In en, this message translates to:
  /// **'Piece {number} of 3'**
  String g68PieceOf(Object number);

  /// No description provided for @g68Placed.
  ///
  /// In en, this message translates to:
  /// **'placed'**
  String get g68Placed;

  /// No description provided for @g68Squares.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} square} other{{count} squares}}'**
  String g68Squares(num count);

  /// No description provided for @g68Size.
  ///
  /// In en, this message translates to:
  /// **'{width} wide by {height} tall'**
  String g68Size(Object width, Object height);

  /// No description provided for @g68FitsNowhere.
  ///
  /// In en, this message translates to:
  /// **'does not fit anywhere'**
  String get g68FitsNowhere;

  /// No description provided for @g69Objective.
  ///
  /// In en, this message translates to:
  /// **'Fill the dark silhouette exactly with all seven pieces: two large triangles, a medium triangle, two small triangles, a square and a parallelogram.'**
  String get g69Objective;

  /// No description provided for @g69Rule1.
  ///
  /// In en, this message translates to:
  /// **'Drag a piece from the tray onto the board, or tap it and then tap the board.'**
  String get g69Rule1;

  /// No description provided for @g69Rule2.
  ///
  /// In en, this message translates to:
  /// **'Drag a piece on the board to move it. Tap it to select it.'**
  String get g69Rule2;

  /// No description provided for @g69Rule3.
  ///
  /// In en, this message translates to:
  /// **'Turn the selected piece a quarter turn, flip it over, or send it back to the tray with the buttons below the board.'**
  String get g69Rule3;

  /// No description provided for @g69Rule4.
  ///
  /// In en, this message translates to:
  /// **'Pieces may not overlap or stick out. Any arrangement that fills the shape counts.'**
  String get g69Rule4;

  /// No description provided for @g69Tip1.
  ///
  /// In en, this message translates to:
  /// **'Place the two large triangles first — they settle most of the shape.'**
  String get g69Tip1;

  /// No description provided for @g69Tip2.
  ///
  /// In en, this message translates to:
  /// **'Only the parallelogram changes when flipped.'**
  String get g69Tip2;

  /// No description provided for @g69Tip3.
  ///
  /// In en, this message translates to:
  /// **'The figure is drawn turned 45° from the usual picture, so the classic square stands on its corner.'**
  String get g69Tip3;

  /// No description provided for @g69Filled.
  ///
  /// In en, this message translates to:
  /// **'The silhouette is filled.'**
  String get g69Filled;

  /// No description provided for @g69Overlap.
  ///
  /// In en, this message translates to:
  /// **'Two pieces overlap.'**
  String get g69Overlap;

  /// No description provided for @g69Spill.
  ///
  /// In en, this message translates to:
  /// **'A piece sticks out of the shape.'**
  String get g69Spill;

  /// No description provided for @g69DragHint.
  ///
  /// In en, this message translates to:
  /// **'Drag a piece onto the silhouette.'**
  String get g69DragHint;

  /// No description provided for @g69BackToTray.
  ///
  /// In en, this message translates to:
  /// **'Back to tray'**
  String get g69BackToTray;

  /// No description provided for @g69Board.
  ///
  /// In en, this message translates to:
  /// **'Board, {name} silhouette, {covered} of 32 parts covered'**
  String g69Board(Object name, Object covered);

  /// No description provided for @g69PieceLarge.
  ///
  /// In en, this message translates to:
  /// **'large triangle'**
  String get g69PieceLarge;

  /// No description provided for @g69PieceMedium.
  ///
  /// In en, this message translates to:
  /// **'medium triangle'**
  String get g69PieceMedium;

  /// No description provided for @g69PieceSmall.
  ///
  /// In en, this message translates to:
  /// **'small triangle'**
  String get g69PieceSmall;

  /// No description provided for @g69PieceSquare.
  ///
  /// In en, this message translates to:
  /// **'square'**
  String get g69PieceSquare;

  /// No description provided for @g69PieceParallelogram.
  ///
  /// In en, this message translates to:
  /// **'parallelogram'**
  String get g69PieceParallelogram;

  /// No description provided for @g69Square.
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get g69Square;

  /// No description provided for @g69Rectangle.
  ///
  /// In en, this message translates to:
  /// **'Rectangle'**
  String get g69Rectangle;

  /// No description provided for @g69Triangle.
  ///
  /// In en, this message translates to:
  /// **'Triangle'**
  String get g69Triangle;

  /// No description provided for @g69Parallelogram.
  ///
  /// In en, this message translates to:
  /// **'Parallelogram'**
  String get g69Parallelogram;

  /// No description provided for @g69Trapezoid.
  ///
  /// In en, this message translates to:
  /// **'Trapezoid'**
  String get g69Trapezoid;

  /// No description provided for @g69House.
  ///
  /// In en, this message translates to:
  /// **'House'**
  String get g69House;

  /// No description provided for @g69Arrow.
  ///
  /// In en, this message translates to:
  /// **'Arrow'**
  String get g69Arrow;

  /// No description provided for @g69Hexagon.
  ///
  /// In en, this message translates to:
  /// **'Hexagon'**
  String get g69Hexagon;

  /// No description provided for @g69Sailboat.
  ///
  /// In en, this message translates to:
  /// **'Sailboat'**
  String get g69Sailboat;

  /// No description provided for @g69Tent.
  ///
  /// In en, this message translates to:
  /// **'Tent'**
  String get g69Tent;

  /// No description provided for @g69Steps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get g69Steps;

  /// No description provided for @g69Bridge.
  ///
  /// In en, this message translates to:
  /// **'Bridge'**
  String get g69Bridge;

  /// No description provided for @g69LetterT.
  ///
  /// In en, this message translates to:
  /// **'Letter T'**
  String get g69LetterT;

  /// No description provided for @g69Boot.
  ///
  /// In en, this message translates to:
  /// **'Boot'**
  String get g69Boot;

  /// No description provided for @g69Rocket.
  ///
  /// In en, this message translates to:
  /// **'Rocket'**
  String get g69Rocket;

  /// No description provided for @g69Hourglass.
  ///
  /// In en, this message translates to:
  /// **'Hourglass'**
  String get g69Hourglass;

  /// No description provided for @g69Lamp.
  ///
  /// In en, this message translates to:
  /// **'Lamp'**
  String get g69Lamp;

  /// No description provided for @g69Chevron.
  ///
  /// In en, this message translates to:
  /// **'Chevron'**
  String get g69Chevron;

  /// No description provided for @g69Signpost.
  ///
  /// In en, this message translates to:
  /// **'Signpost'**
  String get g69Signpost;

  /// No description provided for @g69Turtle.
  ///
  /// In en, this message translates to:
  /// **'Turtle'**
  String get g69Turtle;

  /// No description provided for @g70Objective.
  ///
  /// In en, this message translates to:
  /// **'Fit all twelve pentominoes into the rectangle, with no gaps and no overlaps.'**
  String get g70Objective;

  /// No description provided for @g70Rule1.
  ///
  /// In en, this message translates to:
  /// **'Pick a piece from the tray. Turn or flip it with the buttons, then drag it onto the board or tap where its middle should go.'**
  String get g70Rule1;

  /// No description provided for @g70Rule2.
  ///
  /// In en, this message translates to:
  /// **'Tap a piece on the board to pick it back up.'**
  String get g70Rule2;

  /// No description provided for @g70Rule3.
  ///
  /// In en, this message translates to:
  /// **'Every board holds exactly 60 squares — twelve pieces of five.'**
  String get g70Rule3;

  /// No description provided for @g70Rule4.
  ///
  /// In en, this message translates to:
  /// **'The clock starts with your first piece. Your best time is kept for each board.'**
  String get g70Rule4;

  /// No description provided for @g70Tip1.
  ///
  /// In en, this message translates to:
  /// **'Fill the corners and edges first; the X and the U are awkward there.'**
  String get g70Tip1;

  /// No description provided for @g70Tip2.
  ///
  /// In en, this message translates to:
  /// **'An enclosed gap that is not a multiple of five squares can never be filled — the hint will tell you when your pieces cannot be completed.'**
  String get g70Tip2;

  /// No description provided for @g70Tip3.
  ///
  /// In en, this message translates to:
  /// **'3×20 has just two answers. 6×10 has 2,339.'**
  String get g70Tip3;

  /// No description provided for @g70NoAnswer.
  ///
  /// In en, this message translates to:
  /// **'These pieces cannot all stay — no answer keeps them.'**
  String get g70NoAnswer;

  /// No description provided for @commonHintTimeout.
  ///
  /// In en, this message translates to:
  /// **'No hint found in time. Try again.'**
  String get commonHintTimeout;

  /// No description provided for @g70AllFit.
  ///
  /// In en, this message translates to:
  /// **'All twelve pieces fit.'**
  String get g70AllFit;

  /// No description provided for @g70TurnHint.
  ///
  /// In en, this message translates to:
  /// **'Turn or flip it, then drag it on or tap where it goes.'**
  String get g70TurnHint;

  /// No description provided for @commonLevelNumber.
  ///
  /// In en, this message translates to:
  /// **'Level {number}'**
  String commonLevelNumber(Object number);

  /// No description provided for @commonLevelPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous level'**
  String get commonLevelPrevious;

  /// No description provided for @commonLevelNext.
  ///
  /// In en, this message translates to:
  /// **'Next level'**
  String get commonLevelNext;

  /// No description provided for @commonRestartDeal.
  ///
  /// In en, this message translates to:
  /// **'Start this deal again'**
  String get commonRestartDeal;

  /// No description provided for @commonPar.
  ///
  /// In en, this message translates to:
  /// **'Par'**
  String get commonPar;

  /// No description provided for @commonParIs.
  ///
  /// In en, this message translates to:
  /// **'Par is {par}.'**
  String commonParIs(Object par);

  /// No description provided for @commonPerfectPar.
  ///
  /// In en, this message translates to:
  /// **'A perfect solve — par is {par}.'**
  String commonPerfectPar(Object par);

  /// No description provided for @commonColorTeal.
  ///
  /// In en, this message translates to:
  /// **'Teal'**
  String get commonColorTeal;

  /// No description provided for @commonColorIndigo.
  ///
  /// In en, this message translates to:
  /// **'Indigo'**
  String get commonColorIndigo;

  /// No description provided for @commonColorBrown.
  ///
  /// In en, this message translates to:
  /// **'Brown'**
  String get commonColorBrown;

  /// No description provided for @commonColorSilver.
  ///
  /// In en, this message translates to:
  /// **'Silver'**
  String get commonColorSilver;

  /// No description provided for @g71Objective.
  ///
  /// In en, this message translates to:
  /// **'Pour until every tube holds a single colour.'**
  String get g71Objective;

  /// No description provided for @g71Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a tube, then tap where to pour. The top colour pours, as much of it as fits.'**
  String get g71Rule1;

  /// No description provided for @g71Rule2.
  ///
  /// In en, this message translates to:
  /// **'You can pour onto the same colour or into an empty tube.'**
  String get g71Rule2;

  /// No description provided for @g71Rule3.
  ///
  /// In en, this message translates to:
  /// **'Undo takes back a move. Every deal can be solved.'**
  String get g71Rule3;

  /// No description provided for @g71Tip1.
  ///
  /// In en, this message translates to:
  /// **'Keep a spare tube empty for as long as you can.'**
  String get g71Tip1;

  /// No description provided for @g71Tip2.
  ///
  /// In en, this message translates to:
  /// **'If you get stuck, the hint says whether the position can still be solved.'**
  String get g71Tip2;

  /// No description provided for @g71BallNoFit.
  ///
  /// In en, this message translates to:
  /// **'That ball cannot go there.'**
  String get g71BallNoFit;

  /// No description provided for @g71PourNoFit.
  ///
  /// In en, this message translates to:
  /// **'That cannot be poured there.'**
  String get g71PourNoFit;

  /// No description provided for @g71DeadEnd.
  ///
  /// In en, this message translates to:
  /// **'This position cannot be solved — undo some moves.'**
  String get g71DeadEnd;

  /// No description provided for @g71AllSorted.
  ///
  /// In en, this message translates to:
  /// **'Every tube is sorted.'**
  String get g71AllSorted;

  /// No description provided for @g71NoMoves.
  ///
  /// In en, this message translates to:
  /// **'No moves left — undo or restart.'**
  String get g71NoMoves;

  /// No description provided for @g71TapBallTarget.
  ///
  /// In en, this message translates to:
  /// **'Now tap where the top ball goes.'**
  String get g71TapBallTarget;

  /// No description provided for @g71TapPourTarget.
  ///
  /// In en, this message translates to:
  /// **'Now tap where to pour.'**
  String get g71TapPourTarget;

  /// No description provided for @g71TapTube.
  ///
  /// In en, this message translates to:
  /// **'Tap a tube, then the tube to move its top colour to.'**
  String get g71TapTube;

  /// No description provided for @g71SortedIn.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Sorted in {count} move} other{Sorted in {count} moves}}'**
  String g71SortedIn(num count);

  /// No description provided for @g71Tube.
  ///
  /// In en, this message translates to:
  /// **'Tube {number} of {count}'**
  String g71Tube(Object number, Object count);

  /// No description provided for @g71BottomToTop.
  ///
  /// In en, this message translates to:
  /// **'bottom to top: {colours}'**
  String g71BottomToTop(Object colours);

  /// No description provided for @g71Complete.
  ///
  /// In en, this message translates to:
  /// **'complete'**
  String get g71Complete;

  /// No description provided for @g72Objective.
  ///
  /// In en, this message translates to:
  /// **'Pour until every tube holds a single colour, level by level.'**
  String get g72Objective;

  /// No description provided for @g72Rule3.
  ///
  /// In en, this message translates to:
  /// **'Each level is a fixed puzzle — six colours at first, twelve by the end. Every one can be solved.'**
  String get g72Rule3;

  /// No description provided for @g72Tip1.
  ///
  /// In en, this message translates to:
  /// **'Fill a tube with one colour early: it frees space for the rest.'**
  String get g72Tip1;

  /// No description provided for @g72Tip2.
  ///
  /// In en, this message translates to:
  /// **'Use the hint to check whether a position can still be solved.'**
  String get g72Tip2;

  /// No description provided for @g73Objective.
  ///
  /// In en, this message translates to:
  /// **'Move the balls until every tube holds a single colour.'**
  String get g73Objective;

  /// No description provided for @g73Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a tube, then tap where its top ball goes. One ball moves at a time.'**
  String get g73Rule1;

  /// No description provided for @g73Rule2.
  ///
  /// In en, this message translates to:
  /// **'A ball can go onto a ball of the same colour or into an empty tube.'**
  String get g73Rule2;

  /// No description provided for @g73Tip1.
  ///
  /// In en, this message translates to:
  /// **'Moving one ball at a time takes more moves than pouring — plan the order before you fill a spare tube.'**
  String get g73Tip1;

  /// No description provided for @g74Objective.
  ///
  /// In en, this message translates to:
  /// **'Jump pegs until one is left — in the centre hole.'**
  String get g74Objective;

  /// No description provided for @g74Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a peg, then an empty hole two steps away, up, down, left or right. The peg it jumps over is removed.'**
  String get g74Rule1;

  /// No description provided for @g74Rule2.
  ///
  /// In en, this message translates to:
  /// **'The game ends when no jump is left. One peg in the centre is a perfect finish; fewer pegs left is better.'**
  String get g74Rule2;

  /// No description provided for @g74Rule3.
  ///
  /// In en, this message translates to:
  /// **'Undo takes back a jump.'**
  String get g74Rule3;

  /// No description provided for @g74Tip1.
  ///
  /// In en, this message translates to:
  /// **'Clear the arms of the cross before the middle.'**
  String get g74Tip1;

  /// No description provided for @g74Tip2.
  ///
  /// In en, this message translates to:
  /// **'Pegs left stranded in a corner of an arm can never be reached again.'**
  String get g74Tip2;

  /// No description provided for @g74NoJump.
  ///
  /// In en, this message translates to:
  /// **'That peg has no jump.'**
  String get g74NoJump;

  /// No description provided for @g74BadJump.
  ///
  /// In en, this message translates to:
  /// **'A peg jumps over one neighbour into an empty hole.'**
  String get g74BadJump;

  /// No description provided for @g74DeadEnd.
  ///
  /// In en, this message translates to:
  /// **'This position cannot be finished — undo some jumps.'**
  String get g74DeadEnd;

  /// No description provided for @g74HintTimeout.
  ///
  /// In en, this message translates to:
  /// **'No hint found in time from here. Undo and try again.'**
  String get g74HintTimeout;

  /// No description provided for @g74Solved.
  ///
  /// In en, this message translates to:
  /// **'One peg left, on the finish hole.'**
  String get g74Solved;

  /// No description provided for @g74NotOnFinish.
  ///
  /// In en, this message translates to:
  /// **'One peg left — but not on the finish hole.'**
  String get g74NotOnFinish;

  /// No description provided for @g74Stuck.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{No jumps left. {count} peg remains.} other{No jumps left. {count} pegs remain.}}'**
  String g74Stuck(num count);

  /// No description provided for @g74TapHole.
  ///
  /// In en, this message translates to:
  /// **'Tap a highlighted hole to jump there.'**
  String get g74TapHole;

  /// No description provided for @g74TapPeg.
  ///
  /// In en, this message translates to:
  /// **'Tap a peg, then the hole it jumps to.'**
  String get g74TapPeg;

  /// No description provided for @g74Pegs.
  ///
  /// In en, this message translates to:
  /// **'Pegs'**
  String get g74Pegs;

  /// No description provided for @g74Jumps.
  ///
  /// In en, this message translates to:
  /// **'Jumps'**
  String get g74Jumps;

  /// No description provided for @g74LeftCount.
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String g74LeftCount(Object count);

  /// No description provided for @g74SolvedBang.
  ///
  /// In en, this message translates to:
  /// **'Solved!'**
  String get g74SolvedBang;

  /// No description provided for @g74PegsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} peg left} other{{count} pegs left}}'**
  String g74PegsLeft(num count);

  /// No description provided for @g74LastPegFinish.
  ///
  /// In en, this message translates to:
  /// **'The last peg stands on the finish hole.'**
  String get g74LastPegFinish;

  /// No description provided for @g74UndoTryAnother.
  ///
  /// In en, this message translates to:
  /// **'Undo to try another way.'**
  String get g74UndoTryAnother;

  /// No description provided for @g74NextPattern.
  ///
  /// In en, this message translates to:
  /// **'Next Pattern'**
  String get g74NextPattern;

  /// No description provided for @g74PatternPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous pattern'**
  String get g74PatternPrevious;

  /// No description provided for @g74PatternNext.
  ///
  /// In en, this message translates to:
  /// **'Next pattern'**
  String get g74PatternNext;

  /// No description provided for @g74Peg.
  ///
  /// In en, this message translates to:
  /// **'peg'**
  String get g74Peg;

  /// No description provided for @g74FinishHole.
  ///
  /// In en, this message translates to:
  /// **'finish hole'**
  String get g74FinishHole;

  /// No description provided for @g74CanLand.
  ///
  /// In en, this message translates to:
  /// **'can land here'**
  String get g74CanLand;

  /// No description provided for @g75Objective.
  ///
  /// In en, this message translates to:
  /// **'Clear each pattern down to one peg, in the centre of the diamond.'**
  String get g75Objective;

  /// No description provided for @g75Rule2.
  ///
  /// In en, this message translates to:
  /// **'Each level starts from a different pattern. The ringed hole in the middle is where the last peg must stand.'**
  String get g75Rule2;

  /// No description provided for @g75Rule3.
  ///
  /// In en, this message translates to:
  /// **'Undo takes back a jump. Every pattern can be solved.'**
  String get g75Rule3;

  /// No description provided for @g75Tip1.
  ///
  /// In en, this message translates to:
  /// **'Work from the outside in: pegs far from the centre need the most help to get back.'**
  String get g75Tip1;

  /// No description provided for @g75Tip2.
  ///
  /// In en, this message translates to:
  /// **'The hint also tells you when a position can no longer be finished.'**
  String get g75Tip2;

  /// No description provided for @g75Cross.
  ///
  /// In en, this message translates to:
  /// **'Cross'**
  String get g75Cross;

  /// No description provided for @g75LowCross.
  ///
  /// In en, this message translates to:
  /// **'Low Cross'**
  String get g75LowCross;

  /// No description provided for @g75LongCross.
  ///
  /// In en, this message translates to:
  /// **'Long Cross'**
  String get g75LongCross;

  /// No description provided for @g75Plus.
  ///
  /// In en, this message translates to:
  /// **'Plus'**
  String get g75Plus;

  /// No description provided for @g75Tee.
  ///
  /// In en, this message translates to:
  /// **'Tee'**
  String get g75Tee;

  /// No description provided for @g75Arrow.
  ///
  /// In en, this message translates to:
  /// **'Arrow'**
  String get g75Arrow;

  /// No description provided for @g75Fountain.
  ///
  /// In en, this message translates to:
  /// **'Fountain'**
  String get g75Fountain;

  /// No description provided for @g75Ring.
  ///
  /// In en, this message translates to:
  /// **'Ring'**
  String get g75Ring;

  /// No description provided for @g75Pyramid.
  ///
  /// In en, this message translates to:
  /// **'Pyramid'**
  String get g75Pyramid;

  /// No description provided for @g75Hourglass.
  ///
  /// In en, this message translates to:
  /// **'Hourglass'**
  String get g75Hourglass;

  /// No description provided for @g75Window.
  ///
  /// In en, this message translates to:
  /// **'Window'**
  String get g75Window;

  /// No description provided for @g75Diamond.
  ///
  /// In en, this message translates to:
  /// **'Diamond'**
  String get g75Diamond;

  /// No description provided for @g75Square.
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get g75Square;

  /// No description provided for @g76Objective.
  ///
  /// In en, this message translates to:
  /// **'Slide the other cars out of the way so the red car can drive out through the exit on the right.'**
  String get g76Objective;

  /// No description provided for @g76Rule1.
  ///
  /// In en, this message translates to:
  /// **'Cars slide only forwards and backwards, along their own lane.'**
  String get g76Rule1;

  /// No description provided for @g76Rule2.
  ///
  /// In en, this message translates to:
  /// **'Drag a car to slide it, or tap it and then a square in its lane.'**
  String get g76Rule2;

  /// No description provided for @g76Rule3.
  ///
  /// In en, this message translates to:
  /// **'A move is one slide, however far. Par is the fewest moves the level needs.'**
  String get g76Rule3;

  /// No description provided for @g76Tip1.
  ///
  /// In en, this message translates to:
  /// **'Work backwards: what must move before the car that blocks the red one can?'**
  String get g76Tip1;

  /// No description provided for @g76Tip2.
  ///
  /// In en, this message translates to:
  /// **'The hint always gives the first move of a shortest solution.'**
  String get g76Tip2;

  /// No description provided for @g76CarBlocked.
  ///
  /// In en, this message translates to:
  /// **'That car is blocked ahead. Back it up, or clear the way.'**
  String get g76CarBlocked;

  /// No description provided for @g76BlockNoSlide.
  ///
  /// In en, this message translates to:
  /// **'That block cannot slide there.'**
  String get g76BlockNoSlide;

  /// No description provided for @g76WayOut.
  ///
  /// In en, this message translates to:
  /// **'The way out is clear!'**
  String get g76WayOut;

  /// No description provided for @g76LotEmpty.
  ///
  /// In en, this message translates to:
  /// **'The lot is empty!'**
  String get g76LotEmpty;

  /// No description provided for @g76DragCar.
  ///
  /// In en, this message translates to:
  /// **'Drag a car along its lane, or tap it and then a square.'**
  String get g76DragCar;

  /// No description provided for @g76DragBlock.
  ///
  /// In en, this message translates to:
  /// **'Drag a block along its lane, or tap it and then a square.'**
  String get g76DragBlock;

  /// No description provided for @g76TapLane.
  ///
  /// In en, this message translates to:
  /// **'Tap a square in its lane to slide it there.'**
  String get g76TapLane;

  /// No description provided for @g76TapCar.
  ///
  /// In en, this message translates to:
  /// **'Tap a car to drive it forward, or drag it. {count} left.'**
  String g76TapCar(Object count);

  /// No description provided for @g76FacingRight.
  ///
  /// In en, this message translates to:
  /// **'facing right'**
  String get g76FacingRight;

  /// No description provided for @g76FacingLeft.
  ///
  /// In en, this message translates to:
  /// **'facing left'**
  String get g76FacingLeft;

  /// No description provided for @g76FacingDown.
  ///
  /// In en, this message translates to:
  /// **'facing down'**
  String get g76FacingDown;

  /// No description provided for @g76FacingUp.
  ///
  /// In en, this message translates to:
  /// **'facing up'**
  String get g76FacingUp;

  /// No description provided for @g76LyingAcross.
  ///
  /// In en, this message translates to:
  /// **'lying across'**
  String get g76LyingAcross;

  /// No description provided for @g76StandingUp.
  ///
  /// In en, this message translates to:
  /// **'standing up'**
  String get g76StandingUp;

  /// No description provided for @g76Target.
  ///
  /// In en, this message translates to:
  /// **'Target {letter}'**
  String g76Target(Object letter);

  /// No description provided for @g76Vehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle {letter}'**
  String g76Vehicle(Object letter);

  /// No description provided for @g76FromTo.
  ///
  /// In en, this message translates to:
  /// **'from row {row1} column {col1} to row {row2} column {col2}'**
  String g76FromTo(Object row1, Object col1, Object row2, Object col2);

  /// No description provided for @g77Objective.
  ///
  /// In en, this message translates to:
  /// **'Slide the wooden blocks until the red block can slide out through the gap on the right.'**
  String get g77Objective;

  /// No description provided for @g77Rule1.
  ///
  /// In en, this message translates to:
  /// **'Long blocks slide left and right; tall blocks slide up and down.'**
  String get g77Rule1;

  /// No description provided for @g77Rule2.
  ///
  /// In en, this message translates to:
  /// **'Drag a block to slide it, or tap it and then a square in its lane.'**
  String get g77Rule2;

  /// No description provided for @g77Rule3.
  ///
  /// In en, this message translates to:
  /// **'A move is one slide, however far. Par is the fewest moves a level needs.'**
  String get g77Rule3;

  /// No description provided for @g77Tip1.
  ///
  /// In en, this message translates to:
  /// **'Find the block in the red block\'s way, then ask what blocks that.'**
  String get g77Tip1;

  /// No description provided for @g77Tip2.
  ///
  /// In en, this message translates to:
  /// **'Thirty levels, from two moves up to twenty-five.'**
  String get g77Tip2;

  /// No description provided for @g78Objective.
  ///
  /// In en, this message translates to:
  /// **'Get every car out of the lot.'**
  String get g78Objective;

  /// No description provided for @g78Rule1.
  ///
  /// In en, this message translates to:
  /// **'A car drives out forwards — the way its headlights face — once nothing is in its way to the edge.'**
  String get g78Rule1;

  /// No description provided for @g78Rule2.
  ///
  /// In en, this message translates to:
  /// **'Tap a car to drive it forwards as far as it can go, out if the way is clear. Drag a car to back it up or move it along its lane.'**
  String get g78Rule2;

  /// No description provided for @g78Rule3.
  ///
  /// In en, this message translates to:
  /// **'A move is one drive or one slide. Par is the fewest moves a level needs.'**
  String get g78Rule3;

  /// No description provided for @g78Tip1.
  ///
  /// In en, this message translates to:
  /// **'A car blocked ahead may need to back up to let a crossing car through.'**
  String get g78Tip1;

  /// No description provided for @g78Tip2.
  ///
  /// In en, this message translates to:
  /// **'Cars facing an empty lane can always go first.'**
  String get g78Tip2;

  /// No description provided for @g79Objective.
  ///
  /// In en, this message translates to:
  /// **'Place and turn the pieces so that every pair of touching edges matches, with the flat edges all round the outside.'**
  String get g79Objective;

  /// No description provided for @g79Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a piece to turn it a quarter clockwise.'**
  String get g79Rule1;

  /// No description provided for @g79Rule2.
  ///
  /// In en, this message translates to:
  /// **'Drag a piece onto another to swap them — or long-press one, then tap where it should go.'**
  String get g79Rule2;

  /// No description provided for @g79Rule3.
  ///
  /// In en, this message translates to:
  /// **'Edges match when they have the same colour and symbol.'**
  String get g79Rule3;

  /// No description provided for @g79Tip1.
  ///
  /// In en, this message translates to:
  /// **'Pieces with two flat edges are corners; one flat edge, a side.'**
  String get g79Tip1;

  /// No description provided for @g79Tip2.
  ///
  /// In en, this message translates to:
  /// **'Build the border first, then work inwards.'**
  String get g79Tip2;

  /// No description provided for @g79RedCircle.
  ///
  /// In en, this message translates to:
  /// **'red circle'**
  String get g79RedCircle;

  /// No description provided for @g79BlueTriangle.
  ///
  /// In en, this message translates to:
  /// **'blue triangle'**
  String get g79BlueTriangle;

  /// No description provided for @g79YellowSquare.
  ///
  /// In en, this message translates to:
  /// **'yellow square'**
  String get g79YellowSquare;

  /// No description provided for @g79GreenDiamond.
  ///
  /// In en, this message translates to:
  /// **'green diamond'**
  String get g79GreenDiamond;

  /// No description provided for @g79Flat.
  ///
  /// In en, this message translates to:
  /// **'flat'**
  String get g79Flat;

  /// No description provided for @g79AllMatch.
  ///
  /// In en, this message translates to:
  /// **'Every edge matches.'**
  String get g79AllMatch;

  /// No description provided for @g79TapWhere.
  ///
  /// In en, this message translates to:
  /// **'Tap where this piece should go.'**
  String get g79TapWhere;

  /// No description provided for @g79EdgesWrong.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} edge does not match.} other{{count} edges do not match.}}'**
  String g79EdgesWrong(num count);

  /// No description provided for @g79RoughBorder.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} shaped edge is on the border.} other{{count} shaped edges are on the border.}}'**
  String g79RoughBorder(num count);

  /// No description provided for @g79TapTurn.
  ///
  /// In en, this message translates to:
  /// **'Tap to turn, drag to swap.'**
  String get g79TapTurn;

  /// No description provided for @g79HideMismatches.
  ///
  /// In en, this message translates to:
  /// **'Hide mismatches'**
  String get g79HideMismatches;

  /// No description provided for @g79ShowMismatches.
  ///
  /// In en, this message translates to:
  /// **'Show mismatches'**
  String get g79ShowMismatches;

  /// No description provided for @g79PlacePiece.
  ///
  /// In en, this message translates to:
  /// **'Place a piece'**
  String get g79PlacePiece;

  /// No description provided for @g79PieceEdges.
  ///
  /// In en, this message translates to:
  /// **'piece with north {north}, east {east}, south {south}, west {west}'**
  String g79PieceEdges(Object north, Object east, Object south, Object west);

  /// No description provided for @g79PickedUp.
  ///
  /// In en, this message translates to:
  /// **'picked up'**
  String get g79PickedUp;

  /// No description provided for @g80Objective.
  ///
  /// In en, this message translates to:
  /// **'Place mirrors so the laser passes through every target.'**
  String get g80Objective;

  /// No description provided for @g80Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap an empty square to place a mirror; tap again to turn it, and a third time to take it away.'**
  String get g80Rule1;

  /// No description provided for @g80Rule2.
  ///
  /// In en, this message translates to:
  /// **'Each level gives exactly as many mirrors as it needs — no more.'**
  String get g80Rule2;

  /// No description provided for @g80Rule3.
  ///
  /// In en, this message translates to:
  /// **'Walls stop the beam. Grey mirrors are fixed. Targets let it through.'**
  String get g80Rule3;

  /// No description provided for @g80Tip1.
  ///
  /// In en, this message translates to:
  /// **'Trace the beam backwards from the last target.'**
  String get g80Tip1;

  /// No description provided for @g80Tip2.
  ///
  /// In en, this message translates to:
  /// **'A fixed mirror can save you one of your own.'**
  String get g80Tip2;

  /// No description provided for @g80NoMirrors.
  ///
  /// In en, this message translates to:
  /// **'No mirrors left — move one you have placed.'**
  String get g80NoMirrors;

  /// No description provided for @g80AllLit.
  ///
  /// In en, this message translates to:
  /// **'Every target is lit.'**
  String get g80AllLit;

  /// No description provided for @g80TargetsLit.
  ///
  /// In en, this message translates to:
  /// **'{all, plural, one{{lit} of {all} target lit.} other{{lit} of {all} targets lit.}}'**
  String g80TargetsLit(num all, Object lit);

  /// No description provided for @g80Mirrors.
  ///
  /// In en, this message translates to:
  /// **'Mirrors'**
  String get g80Mirrors;

  /// No description provided for @g80Lit.
  ///
  /// In en, this message translates to:
  /// **'Lit'**
  String get g80Lit;

  /// No description provided for @g80Target.
  ///
  /// In en, this message translates to:
  /// **'target'**
  String get g80Target;

  /// No description provided for @g80TargetLit.
  ///
  /// In en, this message translates to:
  /// **'lit'**
  String get g80TargetLit;

  /// No description provided for @g80YourMirror.
  ///
  /// In en, this message translates to:
  /// **'your mirror'**
  String get g80YourMirror;

  /// No description provided for @g80FixedMirror.
  ///
  /// In en, this message translates to:
  /// **'fixed mirror'**
  String get g80FixedMirror;

  /// No description provided for @commonRestartPuzzle.
  ///
  /// In en, this message translates to:
  /// **'Start this puzzle again'**
  String get commonRestartPuzzle;

  /// No description provided for @commonRowNumber.
  ///
  /// In en, this message translates to:
  /// **'Row {number}'**
  String commonRowNumber(Object number);

  /// No description provided for @commonColorAmber.
  ///
  /// In en, this message translates to:
  /// **'Amber'**
  String get commonColorAmber;

  /// No description provided for @g81Objective.
  ///
  /// In en, this message translates to:
  /// **'Find the mirrors hidden in the box, using as few lasers as you can.'**
  String get g81Objective;

  /// No description provided for @g81Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a port on the edge to fire a laser in. Where it went in and where it came out are marked with the same number.'**
  String get g81Rule1;

  /// No description provided for @g81Rule2.
  ///
  /// In en, this message translates to:
  /// **'Tap a square to mark a mirror there: / then \\ then nothing.'**
  String get g81Rule2;

  /// No description provided for @g81Rule3.
  ///
  /// In en, this message translates to:
  /// **'Press Check when you think you have them. You are right when every laser would come out of your box just as it does from the real one. A wrong check costs 5.'**
  String get g81Rule3;

  /// No description provided for @g81Tip1.
  ///
  /// In en, this message translates to:
  /// **'A laser that comes out opposite where it went in crossed no mirror.'**
  String get g81Tip1;

  /// No description provided for @g81Tip2.
  ///
  /// In en, this message translates to:
  /// **'Score is lasers fired plus wrong checks — lower is better.'**
  String get g81Tip2;

  /// No description provided for @g81Top.
  ///
  /// In en, this message translates to:
  /// **'top'**
  String get g81Top;

  /// No description provided for @g81Right.
  ///
  /// In en, this message translates to:
  /// **'right'**
  String get g81Right;

  /// No description provided for @g81Bottom.
  ///
  /// In en, this message translates to:
  /// **'bottom'**
  String get g81Bottom;

  /// No description provided for @g81Left.
  ///
  /// In en, this message translates to:
  /// **'left'**
  String get g81Left;

  /// No description provided for @g81AlreadyFired.
  ///
  /// In en, this message translates to:
  /// **'Already fired — that laser told you all it can.'**
  String get g81AlreadyFired;

  /// No description provided for @g81NotYet.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Not yet: {count} laser would come out differently. That cost {cost}.} other{Not yet: {count} lasers would come out differently. That cost {cost}.}}'**
  String g81NotYet(num count, Object cost);

  /// No description provided for @g81FoundThem.
  ///
  /// In en, this message translates to:
  /// **'You found them.'**
  String get g81FoundThem;

  /// No description provided for @g81TapPort.
  ///
  /// In en, this message translates to:
  /// **'Tap a port on the edge to fire a laser.'**
  String get g81TapPort;

  /// No description provided for @g81MirrorsMarked.
  ///
  /// In en, this message translates to:
  /// **'{marked} of {total} mirrors marked.'**
  String g81MirrorsMarked(Object marked, Object total);

  /// No description provided for @g81RestartBox.
  ///
  /// In en, this message translates to:
  /// **'Start this box again'**
  String get g81RestartBox;

  /// No description provided for @g81Lasers.
  ///
  /// In en, this message translates to:
  /// **'Lasers'**
  String get g81Lasers;

  /// No description provided for @g81FoundScore.
  ///
  /// In en, this message translates to:
  /// **'Found with a score of {score}'**
  String g81FoundScore(Object score);

  /// No description provided for @g81LasersCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} laser} other{{count} lasers}}'**
  String g81LasersCount(num count);

  /// No description provided for @g81WrongChecks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} wrong check} other{{count} wrong checks}}'**
  String g81WrongChecks(num count);

  /// No description provided for @g81NewBox.
  ///
  /// In en, this message translates to:
  /// **'New Box'**
  String get g81NewBox;

  /// No description provided for @commonCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get commonCheck;

  /// No description provided for @g81ShowMirror.
  ///
  /// In en, this message translates to:
  /// **'Show a mirror'**
  String get g81ShowMirror;

  /// No description provided for @g81Port.
  ///
  /// In en, this message translates to:
  /// **'Port {side} {number}'**
  String g81Port(Object side, Object number);

  /// No description provided for @g81Fire.
  ///
  /// In en, this message translates to:
  /// **'fire'**
  String get g81Fire;

  /// No description provided for @g81Shot.
  ///
  /// In en, this message translates to:
  /// **'shot {label}'**
  String g81Shot(Object label);

  /// No description provided for @g81Mirror.
  ///
  /// In en, this message translates to:
  /// **'mirror'**
  String get g81Mirror;

  /// No description provided for @g81Marked.
  ///
  /// In en, this message translates to:
  /// **'marked'**
  String get g81Marked;

  /// No description provided for @g82Objective.
  ///
  /// In en, this message translates to:
  /// **'Cross out numbers so the ones left in each row and column add up to the clue beside it — with no digit twice in a row or column.'**
  String get g82Objective;

  /// No description provided for @g82Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a number to cross it out; tap again to bring it back.'**
  String get g82Rule1;

  /// No description provided for @g82Rule2.
  ///
  /// In en, this message translates to:
  /// **'Long-press a number to circle it as one you are sure to keep.'**
  String get g82Rule2;

  /// No description provided for @g82Rule3.
  ///
  /// In en, this message translates to:
  /// **'The clue on the right is the row\'s target; the one below, the column\'s. Each puzzle has exactly one answer.'**
  String get g82Rule3;

  /// No description provided for @g82Tip1.
  ///
  /// In en, this message translates to:
  /// **'Two equal digits in a row: at least one must go.'**
  String get g82Tip1;

  /// No description provided for @g82Tip2.
  ///
  /// In en, this message translates to:
  /// **'A row whose numbers add up to its clue already keeps them all.'**
  String get g82Tip2;

  /// No description provided for @g82AllMet.
  ///
  /// In en, this message translates to:
  /// **'Every sum is met, with no repeats.'**
  String get g82AllMet;

  /// No description provided for @g82Repeats.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} number repeats in a finished row or column.} other{{count} numbers repeat in a finished row or column.}}'**
  String g82Repeats(num count);

  /// No description provided for @g82SumsMet.
  ///
  /// In en, this message translates to:
  /// **'{met} of {total} sums met.'**
  String g82SumsMet(Object met, Object total);

  /// No description provided for @g82HideRepeats.
  ///
  /// In en, this message translates to:
  /// **'Hide repeats'**
  String get g82HideRepeats;

  /// No description provided for @g82ShowRepeats.
  ///
  /// In en, this message translates to:
  /// **'Show repeats'**
  String get g82ShowRepeats;

  /// No description provided for @g82Clue.
  ///
  /// In en, this message translates to:
  /// **'{what}, target {target}, now {sum}'**
  String g82Clue(Object what, Object target, Object sum);

  /// No description provided for @g82CrossedOut.
  ///
  /// In en, this message translates to:
  /// **'crossed out'**
  String get g82CrossedOut;

  /// No description provided for @g82Circled.
  ///
  /// In en, this message translates to:
  /// **'circled'**
  String get g82Circled;

  /// No description provided for @g82RepeatsLine.
  ///
  /// In en, this message translates to:
  /// **'repeats in a finished line'**
  String get g82RepeatsLine;

  /// No description provided for @g83Objective.
  ///
  /// In en, this message translates to:
  /// **'Fill the grid so every row, every column and every outlined region holds each digit once.'**
  String get g83Objective;

  /// No description provided for @g83Rule1.
  ///
  /// In en, this message translates to:
  /// **'The regions are irregular: each is outlined in bold, and holds as many squares as the grid is wide.'**
  String get g83Rule1;

  /// No description provided for @g83Rule2.
  ///
  /// In en, this message translates to:
  /// **'Tap a square, then a digit. Digits that break a rule turn red.'**
  String get g83Rule2;

  /// No description provided for @g83Rule3.
  ///
  /// In en, this message translates to:
  /// **'Every puzzle has exactly one answer.'**
  String get g83Rule3;

  /// No description provided for @g83Tip1.
  ///
  /// In en, this message translates to:
  /// **'Regions that bulge into a row or column can pin a digit to the part of the row outside them.'**
  String get g83Tip1;

  /// No description provided for @g83ClearDigits.
  ///
  /// In en, this message translates to:
  /// **'Clear my digits'**
  String get g83ClearDigits;

  /// No description provided for @g83Empty.
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get g83Empty;

  /// No description provided for @g83Dealing.
  ///
  /// In en, this message translates to:
  /// **'Dealing a puzzle…'**
  String get g83Dealing;

  /// No description provided for @g83InCage.
  ///
  /// In en, this message translates to:
  /// **'in a cage of {count} adding to {sum}'**
  String g83InCage(Object count, Object sum);

  /// No description provided for @g83ArrowCircle.
  ///
  /// In en, this message translates to:
  /// **'circle of an arrow of {count}'**
  String g83ArrowCircle(Object count);

  /// No description provided for @g83OnArrow.
  ///
  /// In en, this message translates to:
  /// **'on an arrow'**
  String get g83OnArrow;

  /// No description provided for @g84Objective.
  ///
  /// In en, this message translates to:
  /// **'Fill the grid so every row, column and box holds each digit once — and the digits along each arrow add up to the digit in its circle.'**
  String get g84Objective;

  /// No description provided for @g84Rule1.
  ///
  /// In en, this message translates to:
  /// **'An arrow starts at a circle. The squares along its shaft add up to the circle\'s digit; they may repeat if they are not in the same row, column or box.'**
  String get g84Rule1;

  /// No description provided for @g84Tip1.
  ///
  /// In en, this message translates to:
  /// **'A circle is always bigger than any one digit on its arrow.'**
  String get g84Tip1;

  /// No description provided for @g84Tip2.
  ///
  /// In en, this message translates to:
  /// **'A two-square arrow on a 1–9 grid can never have a circle of 1 or 2.'**
  String get g84Tip2;

  /// No description provided for @g85Objective.
  ///
  /// In en, this message translates to:
  /// **'Fill the grid so every row, column and box holds each digit once — and the digits in each dashed cage add up to the small number in its corner.'**
  String get g85Objective;

  /// No description provided for @g85Rule1.
  ///
  /// In en, this message translates to:
  /// **'No digit repeats within a cage.'**
  String get g85Rule1;

  /// No description provided for @g85Rule3.
  ///
  /// In en, this message translates to:
  /// **'Every puzzle has exactly one answer, often with no digits given.'**
  String get g85Rule3;

  /// No description provided for @g85Tip1.
  ///
  /// In en, this message translates to:
  /// **'Every row, column and box adds up to the same total: 21 on a 6×6, 45 on a 9×9.'**
  String get g85Tip1;

  /// No description provided for @g85Tip2.
  ///
  /// In en, this message translates to:
  /// **'A two-square cage of 3 can only hold 1 and 2.'**
  String get g85Tip2;

  /// No description provided for @g86Objective.
  ///
  /// In en, this message translates to:
  /// **'Place N queens on an N×N board so that no two share a row, a column or a diagonal — then find all the other ways.'**
  String get g86Objective;

  /// No description provided for @g86Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a square to place a queen; tap it again to take it away.'**
  String get g86Rule1;

  /// No description provided for @g86Rule2.
  ///
  /// In en, this message translates to:
  /// **'Queens that attack each other turn red. Shaded squares are under attack.'**
  String get g86Rule2;

  /// No description provided for @g86Rule3.
  ///
  /// In en, this message translates to:
  /// **'Each size has a fixed number of answers: 2 on a 4×4, 92 on an 8×8. Every answer you find is kept.'**
  String get g86Rule3;

  /// No description provided for @g86Tip1.
  ///
  /// In en, this message translates to:
  /// **'One queen per row and per column — start from the top row and work down.'**
  String get g86Tip1;

  /// No description provided for @g86Tip2.
  ///
  /// In en, this message translates to:
  /// **'A queen in a corner blocks a whole diagonal.'**
  String get g86Tip2;

  /// No description provided for @g86HintSolved.
  ///
  /// In en, this message translates to:
  /// **'Solved with a hint — not added to your collection.'**
  String get g86HintSolved;

  /// No description provided for @g86FoundBefore.
  ///
  /// In en, this message translates to:
  /// **'You have found this one before. Clear the board and try another.'**
  String get g86FoundBefore;

  /// No description provided for @g86NoAnswer.
  ///
  /// In en, this message translates to:
  /// **'No answer keeps these queens — take one away.'**
  String get g86NoAnswer;

  /// No description provided for @g86NoAttack.
  ///
  /// In en, this message translates to:
  /// **'No queen attacks another.'**
  String get g86NoAttack;

  /// No description provided for @g86UnderAttack.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} queen is under attack.} other{{count} queens are under attack.}}'**
  String g86UnderAttack(num count);

  /// No description provided for @g86LeftToPlace.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} queen left to place.} other{{count} queens left to place.}}'**
  String g86LeftToPlace(num count);

  /// No description provided for @g86HideAttacked.
  ///
  /// In en, this message translates to:
  /// **'Hide attacked squares'**
  String get g86HideAttacked;

  /// No description provided for @g86ShowAttacked.
  ///
  /// In en, this message translates to:
  /// **'Show attacked squares'**
  String get g86ShowAttacked;

  /// No description provided for @g86Queens.
  ///
  /// In en, this message translates to:
  /// **'Queens'**
  String get g86Queens;

  /// No description provided for @g86NewAnswer.
  ///
  /// In en, this message translates to:
  /// **'A new answer!'**
  String get g86NewAnswer;

  /// No description provided for @g86AllFound.
  ///
  /// In en, this message translates to:
  /// **'You have found all {total} for {size}×{size}.'**
  String g86AllFound(Object total, Object size);

  /// No description provided for @g86FoundOf.
  ///
  /// In en, this message translates to:
  /// **'{found} of {total} found for {size}×{size}.'**
  String g86FoundOf(Object found, Object total, Object size);

  /// No description provided for @g86FindAnother.
  ///
  /// In en, this message translates to:
  /// **'Find Another'**
  String get g86FindAnother;

  /// No description provided for @g86Clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get g86Clear;

  /// No description provided for @g86Queen.
  ///
  /// In en, this message translates to:
  /// **'queen'**
  String get g86Queen;

  /// No description provided for @g86UnderAttackState.
  ///
  /// In en, this message translates to:
  /// **'under attack'**
  String get g86UnderAttackState;

  /// No description provided for @g86Attacked.
  ///
  /// In en, this message translates to:
  /// **'attacked'**
  String get g86Attacked;

  /// No description provided for @g87Objective.
  ///
  /// In en, this message translates to:
  /// **'Move the knight so it lands on every square of the board exactly once.'**
  String get g87Objective;

  /// No description provided for @g87Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a square to put the knight there to start. On a 5×5 only the marked squares can begin a tour.'**
  String get g87Rule1;

  /// No description provided for @g87Rule2.
  ///
  /// In en, this message translates to:
  /// **'Then tap a highlighted square: a knight moves two squares one way and one square the other.'**
  String get g87Rule2;

  /// No description provided for @g87Rule3.
  ///
  /// In en, this message translates to:
  /// **'Undo takes back a move. A number shows when each square was visited.'**
  String get g87Rule3;

  /// No description provided for @g87Tip1.
  ///
  /// In en, this message translates to:
  /// **'Visit squares with few ways out first — corners and edges.'**
  String get g87Tip1;

  /// No description provided for @g87Tip2.
  ///
  /// In en, this message translates to:
  /// **'Always moving to the square with the fewest onward moves almost always finds a tour.'**
  String get g87Tip2;

  /// No description provided for @g87NoStart.
  ///
  /// In en, this message translates to:
  /// **'No tour can start there — pick a marked square.'**
  String get g87NoStart;

  /// No description provided for @g87BadMove.
  ///
  /// In en, this message translates to:
  /// **'A knight moves two squares one way and one the other, to a square not yet visited.'**
  String get g87BadMove;

  /// No description provided for @g87TapMarked.
  ///
  /// In en, this message translates to:
  /// **'Tap a marked square to start.'**
  String get g87TapMarked;

  /// No description provided for @g87NoTourQuick.
  ///
  /// In en, this message translates to:
  /// **'No tour found quickly from here — try undoing.'**
  String get g87NoTourQuick;

  /// No description provided for @g87NoTourFinish.
  ///
  /// In en, this message translates to:
  /// **'No tour can be finished from here — undo some moves.'**
  String get g87NoTourFinish;

  /// No description provided for @g87AllVisited.
  ///
  /// In en, this message translates to:
  /// **'Every square visited!'**
  String get g87AllVisited;

  /// No description provided for @g87TapPlace.
  ///
  /// In en, this message translates to:
  /// **'Tap a square to place the knight.'**
  String get g87TapPlace;

  /// No description provided for @g87StuckAfter.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{No moves left after {count} square — undo to try another way.} other{No moves left after {count} squares — undo to try another way.}}'**
  String g87StuckAfter(num count);

  /// No description provided for @g87SquaresLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} square left.} other{{count} squares left.}}'**
  String g87SquaresLeft(num count);

  /// No description provided for @g87Visited.
  ///
  /// In en, this message translates to:
  /// **'Visited'**
  String get g87Visited;

  /// No description provided for @g87FullTour.
  ///
  /// In en, this message translates to:
  /// **'A full tour!'**
  String get g87FullTour;

  /// No description provided for @g87StuckBanner.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Stuck after {count} square} other{Stuck after {count} squares}}'**
  String g87StuckBanner(num count);

  /// No description provided for @g87AllSquares.
  ///
  /// In en, this message translates to:
  /// **'All {count} squares, each once.'**
  String g87AllSquares(Object count);

  /// No description provided for @g87UndoAnother.
  ///
  /// In en, this message translates to:
  /// **'Undo to find another way.'**
  String get g87UndoAnother;

  /// No description provided for @g87Knight.
  ///
  /// In en, this message translates to:
  /// **'knight, move {move}'**
  String g87Knight(Object move);

  /// No description provided for @g87VisitedOn.
  ///
  /// In en, this message translates to:
  /// **'visited on move {move}'**
  String g87VisitedOn(Object move);

  /// No description provided for @g87NotVisited.
  ///
  /// In en, this message translates to:
  /// **'not visited'**
  String get g87NotVisited;

  /// No description provided for @g87CanJump.
  ///
  /// In en, this message translates to:
  /// **'knight can jump here'**
  String get g87CanJump;

  /// No description provided for @g87CanStart.
  ///
  /// In en, this message translates to:
  /// **'a tour can start here'**
  String get g87CanStart;

  /// No description provided for @g88Objective.
  ///
  /// In en, this message translates to:
  /// **'Colour every country so that no two countries sharing a border have the same colour.'**
  String get g88Objective;

  /// No description provided for @g88Rule1.
  ///
  /// In en, this message translates to:
  /// **'Pick a colour below, then tap a country to fill it. Tap it again with the same colour, or use the eraser, to clear it.'**
  String get g88Rule1;

  /// No description provided for @g88Rule2.
  ///
  /// In en, this message translates to:
  /// **'Countries that meet only at a corner do not share a border.'**
  String get g88Rule2;

  /// No description provided for @g88Rule3.
  ///
  /// In en, this message translates to:
  /// **'Countries with a dot came coloured in and cannot change. They allow exactly one answer.'**
  String get g88Rule3;

  /// No description provided for @g88Rule4.
  ///
  /// In en, this message translates to:
  /// **'A border between two countries of the same colour turns red.'**
  String get g88Rule4;

  /// No description provided for @g88Tip1.
  ///
  /// In en, this message translates to:
  /// **'Look for a country whose neighbours already show three colours: it must take the fourth.'**
  String get g88Tip1;

  /// No description provided for @g88Tip2.
  ///
  /// In en, this message translates to:
  /// **'Each colour has its own mark, so colours can be told apart without seeing them.'**
  String get g88Tip2;

  /// No description provided for @g88ColouredIn.
  ///
  /// In en, this message translates to:
  /// **'Coloured in {time}'**
  String g88ColouredIn(Object time);

  /// No description provided for @g88Countries.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} country} other{{count} countries}}'**
  String g88Countries(num count);

  /// No description provided for @g88NewMap.
  ///
  /// In en, this message translates to:
  /// **'New Map'**
  String get g88NewMap;

  /// No description provided for @g88AllColoured.
  ///
  /// In en, this message translates to:
  /// **'Every country coloured!'**
  String get g88AllColoured;

  /// No description provided for @g88Clashes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} country clashes with a neighbour.} other{{count} countries clash with a neighbour.}}'**
  String g88Clashes(num count);

  /// No description provided for @g88PickColour.
  ///
  /// In en, this message translates to:
  /// **'Pick a colour, then tap a country.'**
  String get g88PickColour;

  /// No description provided for @g88Paint.
  ///
  /// In en, this message translates to:
  /// **'Paint {colour}'**
  String g88Paint(Object colour);

  /// No description provided for @g88Eraser.
  ///
  /// In en, this message translates to:
  /// **'Eraser'**
  String get g88Eraser;

  /// No description provided for @g88Country.
  ///
  /// In en, this message translates to:
  /// **'Country {number}'**
  String g88Country(Object number);

  /// No description provided for @g88Uncoloured.
  ///
  /// In en, this message translates to:
  /// **'uncoloured'**
  String get g88Uncoloured;

  /// No description provided for @g88Borders.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{borders {count} country} other{borders {count} countries}}'**
  String g88Borders(num count);

  /// No description provided for @g88Clash.
  ///
  /// In en, this message translates to:
  /// **'same colour as a neighbour'**
  String get g88Clash;

  /// No description provided for @g89Objective.
  ///
  /// In en, this message translates to:
  /// **'Draw over every line exactly once without lifting the pen.'**
  String get g89Objective;

  /// No description provided for @g89Rule1.
  ///
  /// In en, this message translates to:
  /// **'Touch a dot to put the pen down, then drag along the lines — or tap one ringed dot after another.'**
  String get g89Rule1;

  /// No description provided for @g89Rule2.
  ///
  /// In en, this message translates to:
  /// **'A line can be drawn only once. Undo takes back the last line.'**
  String get g89Rule2;

  /// No description provided for @g89Rule3.
  ///
  /// In en, this message translates to:
  /// **'If the lines left can no longer all be drawn, you are told at once.'**
  String get g89Rule3;

  /// No description provided for @g89Tip1.
  ///
  /// In en, this message translates to:
  /// **'Count the lines at each dot. If two dots have an odd number, start at one of them — the drawing ends at the other.'**
  String get g89Tip1;

  /// No description provided for @g89Tip2.
  ///
  /// In en, this message translates to:
  /// **'Avoid crossing a line that is the only way back to lines you have not drawn yet.'**
  String get g89Tip2;

  /// No description provided for @g89AllDrawn.
  ///
  /// In en, this message translates to:
  /// **'Every line drawn!'**
  String get g89AllDrawn;

  /// No description provided for @g89TouchDot.
  ///
  /// In en, this message translates to:
  /// **'Touch a dot to put the pen down.'**
  String get g89TouchDot;

  /// No description provided for @g89Stuck.
  ///
  /// In en, this message translates to:
  /// **'No line left from this dot — undo.'**
  String get g89Stuck;

  /// No description provided for @g89CannotFinish.
  ///
  /// In en, this message translates to:
  /// **'The lines left can no longer all be drawn — undo.'**
  String get g89CannotFinish;

  /// No description provided for @g89LinesLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} line left.} other{{count} lines left.}}'**
  String g89LinesLeft(num count);

  /// No description provided for @g89RestartDrawing.
  ///
  /// In en, this message translates to:
  /// **'Start this drawing again'**
  String get g89RestartDrawing;

  /// No description provided for @g89Lines.
  ///
  /// In en, this message translates to:
  /// **'Lines'**
  String get g89Lines;

  /// No description provided for @g89DrawnIn.
  ///
  /// In en, this message translates to:
  /// **'Drawn in {time}'**
  String g89DrawnIn(Object time);

  /// No description provided for @g89NewDrawing.
  ///
  /// In en, this message translates to:
  /// **'New Drawing'**
  String get g89NewDrawing;

  /// No description provided for @g89LinesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} line} other{{count} lines}}'**
  String g89LinesCount(num count);

  /// No description provided for @commonDot.
  ///
  /// In en, this message translates to:
  /// **'Dot {number}'**
  String commonDot(Object number);

  /// No description provided for @g89LinesLeftOf.
  ///
  /// In en, this message translates to:
  /// **'{total, plural, one{{left} of {total} line left} other{{left} of {total} lines left}}'**
  String g89LinesLeftOf(num total, Object left);

  /// No description provided for @g89PenHere.
  ///
  /// In en, this message translates to:
  /// **'pen here'**
  String get g89PenHere;

  /// No description provided for @g89CanDraw.
  ///
  /// In en, this message translates to:
  /// **'can draw to'**
  String get g89CanDraw;

  /// No description provided for @g90Objective.
  ///
  /// In en, this message translates to:
  /// **'Find triples until the deck runs out, as fast as you can.'**
  String get g90Objective;

  /// No description provided for @g90Rule1.
  ///
  /// In en, this message translates to:
  /// **'Every card has four features: how many marks, their colour, their shape and their fill.'**
  String get g90Rule1;

  /// No description provided for @g90Rule2.
  ///
  /// In en, this message translates to:
  /// **'Three cards are a triple when each feature is the same on all three, or different on all three.'**
  String get g90Rule2;

  /// No description provided for @g90Rule3.
  ///
  /// In en, this message translates to:
  /// **'Tap three cards. A triple is taken away and replaced; if not, you are told which feature breaks it.'**
  String get g90Rule3;

  /// No description provided for @g90Rule4.
  ///
  /// In en, this message translates to:
  /// **'When no triple is on the table, three more cards are dealt.'**
  String get g90Rule4;

  /// No description provided for @g90Tip1.
  ///
  /// In en, this message translates to:
  /// **'Any two cards have exactly one card that completes them. Pick two and work out the third, then look for it.'**
  String get g90Tip1;

  /// No description provided for @g90Tip2.
  ///
  /// In en, this message translates to:
  /// **'A hint picks two cards of a triple, but the time is then not recorded.'**
  String get g90Tip2;

  /// No description provided for @g90Circles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} circle} other{{count} circles}}'**
  String g90Circles(num count);

  /// No description provided for @g90Triangles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} triangle} other{{count} triangles}}'**
  String g90Triangles(num count);

  /// No description provided for @g90Squares.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} square} other{{count} squares}}'**
  String g90Squares(num count);

  /// No description provided for @g90Blue.
  ///
  /// In en, this message translates to:
  /// **'blue'**
  String get g90Blue;

  /// No description provided for @g90Amber.
  ///
  /// In en, this message translates to:
  /// **'amber'**
  String get g90Amber;

  /// No description provided for @g90Pink.
  ///
  /// In en, this message translates to:
  /// **'pink'**
  String get g90Pink;

  /// No description provided for @g90Solid.
  ///
  /// In en, this message translates to:
  /// **'solid'**
  String get g90Solid;

  /// No description provided for @g90Striped.
  ///
  /// In en, this message translates to:
  /// **'striped'**
  String get g90Striped;

  /// No description provided for @g90Outlined.
  ///
  /// In en, this message translates to:
  /// **'outlined'**
  String get g90Outlined;

  /// No description provided for @g90FeatCount.
  ///
  /// In en, this message translates to:
  /// **'count'**
  String get g90FeatCount;

  /// No description provided for @g90FeatColour.
  ///
  /// In en, this message translates to:
  /// **'colour'**
  String get g90FeatColour;

  /// No description provided for @g90FeatShape.
  ///
  /// In en, this message translates to:
  /// **'shape'**
  String get g90FeatShape;

  /// No description provided for @g90FeatFill.
  ///
  /// In en, this message translates to:
  /// **'fill'**
  String get g90FeatFill;

  /// No description provided for @g90NotTriple.
  ///
  /// In en, this message translates to:
  /// **'Not a triple — neither all the same nor all different: {features}.'**
  String g90NotTriple(Object features);

  /// No description provided for @g90Triple.
  ///
  /// In en, this message translates to:
  /// **'Triple!'**
  String get g90Triple;

  /// No description provided for @g90CardsAdded.
  ///
  /// In en, this message translates to:
  /// **'No triple on the table — 3 cards added.'**
  String get g90CardsAdded;

  /// No description provided for @g90HintPicked.
  ///
  /// In en, this message translates to:
  /// **'Two cards of a triple are picked — find the third.'**
  String get g90HintPicked;

  /// No description provided for @g90DeckCleared.
  ///
  /// In en, this message translates to:
  /// **'Deck cleared in {time}'**
  String g90DeckCleared(Object time);

  /// No description provided for @g90TriplesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} triple} other{{count} triples}}'**
  String g90TriplesCount(num count);

  /// No description provided for @g90MissesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} miss} other{{count} misses}}'**
  String g90MissesCount(num count);

  /// No description provided for @g90DeckLine.
  ///
  /// In en, this message translates to:
  /// **'Deck: {deck}  ·  Misses: {misses}'**
  String g90DeckLine(Object deck, Object misses);

  /// No description provided for @g90TapThree.
  ///
  /// In en, this message translates to:
  /// **'Tap three cards that make a triple.'**
  String get g90TapThree;

  /// No description provided for @g90Card.
  ///
  /// In en, this message translates to:
  /// **'Card {number}'**
  String g90Card(Object number);

  /// No description provided for @commonPicked.
  ///
  /// In en, this message translates to:
  /// **'picked'**
  String get commonPicked;

  /// No description provided for @g93Objective.
  ///
  /// In en, this message translates to:
  /// **'Work out the rule behind five numbers and give the sixth.'**
  String get g93Objective;

  /// No description provided for @g93Rule1.
  ///
  /// In en, this message translates to:
  /// **'Type your answer on the keypad and press Check. You have two tries.'**
  String get g93Rule1;

  /// No description provided for @g93Rule2.
  ///
  /// In en, this message translates to:
  /// **'Every question has exactly one answer among the 50 kinds of sequence the game knows; the rule is shown afterwards.'**
  String get g93Rule2;

  /// No description provided for @g93Rule3.
  ///
  /// In en, this message translates to:
  /// **'Right answers in a row build a streak. A wrong answer, giving up or skipping ends it; a right answer after a hint keeps it but does not add to it.'**
  String get g93Rule3;

  /// No description provided for @g93Tip1.
  ///
  /// In en, this message translates to:
  /// **'Look at the gaps between numbers. If the gaps change, look at the gaps between the gaps.'**
  String get g93Tip1;

  /// No description provided for @g93Tip2.
  ///
  /// In en, this message translates to:
  /// **'If the numbers grow very fast, try dividing each by the one before.'**
  String get g93Tip2;

  /// No description provided for @g93Tip3.
  ///
  /// In en, this message translates to:
  /// **'Hint shows the gaps for you.'**
  String get g93Tip3;

  /// No description provided for @g93NotValue.
  ///
  /// In en, this message translates to:
  /// **'Not {value} — one more try.'**
  String g93NotValue(Object value);

  /// No description provided for @g93Tries.
  ///
  /// In en, this message translates to:
  /// **'Tries'**
  String get g93Tries;

  /// No description provided for @g93SeqLabel.
  ///
  /// In en, this message translates to:
  /// **'Sequence {terms}, then what?'**
  String g93SeqLabel(Object terms);

  /// No description provided for @g93YourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Your answer {answer}'**
  String g93YourAnswer(Object answer);

  /// No description provided for @g93Gaps.
  ///
  /// In en, this message translates to:
  /// **'Gaps: {gaps}'**
  String g93Gaps(Object gaps);

  /// No description provided for @g93NextSequence.
  ///
  /// In en, this message translates to:
  /// **'Next Sequence'**
  String get g93NextSequence;

  /// No description provided for @g93GiveUp.
  ///
  /// In en, this message translates to:
  /// **'Give up'**
  String get g93GiveUp;

  /// No description provided for @g93RightHint.
  ///
  /// In en, this message translates to:
  /// **'Right — with a hint.'**
  String get g93RightHint;

  /// No description provided for @g93AnswerIs.
  ///
  /// In en, this message translates to:
  /// **'The answer is {answer}.'**
  String g93AnswerIs(Object answer);

  /// No description provided for @g93SeqAdd.
  ///
  /// In en, this message translates to:
  /// **'Add {a} each time.'**
  String g93SeqAdd(Object a);

  /// No description provided for @g93SeqTakeAway.
  ///
  /// In en, this message translates to:
  /// **'Take away {a} each time.'**
  String g93SeqTakeAway(Object a);

  /// No description provided for @g93SeqDoubleEach.
  ///
  /// In en, this message translates to:
  /// **'Double each time.'**
  String get g93SeqDoubleEach;

  /// No description provided for @g93SeqTriple.
  ///
  /// In en, this message translates to:
  /// **'Multiply by 3 each time.'**
  String get g93SeqTriple;

  /// No description provided for @g93SeqTimesTen.
  ///
  /// In en, this message translates to:
  /// **'Multiply by 10 each time.'**
  String get g93SeqTimesTen;

  /// No description provided for @g93SeqHalve.
  ///
  /// In en, this message translates to:
  /// **'Halve each time.'**
  String get g93SeqHalve;

  /// No description provided for @g93SeqSquares.
  ///
  /// In en, this message translates to:
  /// **'Square numbers: n × n.'**
  String get g93SeqSquares;

  /// No description provided for @g93SeqTwoSteps.
  ///
  /// In en, this message translates to:
  /// **'Add {a}, then {b}, in turn.'**
  String g93SeqTwoSteps(Object a, Object b);

  /// No description provided for @g93SeqEachTwice.
  ///
  /// In en, this message translates to:
  /// **'Each number twice, counting up.'**
  String get g93SeqEachTwice;

  /// No description provided for @g93SeqTriangles.
  ///
  /// In en, this message translates to:
  /// **'Triangle numbers: add one more each time.'**
  String get g93SeqTriangles;

  /// No description provided for @g93SeqCubes.
  ///
  /// In en, this message translates to:
  /// **'Cube numbers: n × n × n.'**
  String get g93SeqCubes;

  /// No description provided for @g93SeqAddTwoBefore.
  ///
  /// In en, this message translates to:
  /// **'Add the two numbers before.'**
  String get g93SeqAddTwoBefore;

  /// No description provided for @g93SeqTimesFour.
  ///
  /// In en, this message translates to:
  /// **'Multiply by 4 each time.'**
  String get g93SeqTimesFour;

  /// No description provided for @g93SeqTimesFive.
  ///
  /// In en, this message translates to:
  /// **'Multiply by 5 each time.'**
  String get g93SeqTimesFive;

  /// No description provided for @g93SeqStepGrowsOne.
  ///
  /// In en, this message translates to:
  /// **'Add {a}, then {b}, then {c}: the step grows by 1.'**
  String g93SeqStepGrowsOne(Object a, Object b, Object c);

  /// No description provided for @g93SeqStepGrowsMore.
  ///
  /// In en, this message translates to:
  /// **'Add {a}, then {b}, then {c}: the step grows by {k}.'**
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k);

  /// No description provided for @g93SeqSquaresPlus.
  ///
  /// In en, this message translates to:
  /// **'Square numbers plus {a}.'**
  String g93SeqSquaresPlus(Object a);

  /// No description provided for @g93SeqSquaresMinusOne.
  ///
  /// In en, this message translates to:
  /// **'Square numbers minus 1.'**
  String get g93SeqSquaresMinusOne;

  /// No description provided for @g93SeqDoubleAdd.
  ///
  /// In en, this message translates to:
  /// **'Double, then add {a}.'**
  String g93SeqDoubleAdd(Object a);

  /// No description provided for @g93SeqDoubleTakeAway.
  ///
  /// In en, this message translates to:
  /// **'Double, then take away {a}.'**
  String g93SeqDoubleTakeAway(Object a);

  /// No description provided for @g93SeqTripleTakeAway.
  ///
  /// In en, this message translates to:
  /// **'Multiply by 3, then take away {a}.'**
  String g93SeqTripleTakeAway(Object a);

  /// No description provided for @g93SeqPrimes.
  ///
  /// In en, this message translates to:
  /// **'Prime numbers.'**
  String get g93SeqPrimes;

  /// No description provided for @g93SeqOblong.
  ///
  /// In en, this message translates to:
  /// **'n × (n + 1): 1 × 2, 2 × 3, 3 × 4, and so on.'**
  String get g93SeqOblong;

  /// No description provided for @g93SeqStepDoubles.
  ///
  /// In en, this message translates to:
  /// **'Add {a}, then {b}, then {c}: the step doubles.'**
  String g93SeqStepDoubles(Object a, Object b, Object c);

  /// No description provided for @g93SeqOddSquares.
  ///
  /// In en, this message translates to:
  /// **'Squares of odd numbers.'**
  String get g93SeqOddSquares;

  /// No description provided for @g93SeqSquaresDown.
  ///
  /// In en, this message translates to:
  /// **'Square numbers, counting down.'**
  String get g93SeqSquaresDown;

  /// No description provided for @g93SeqUpDown.
  ///
  /// In en, this message translates to:
  /// **'Add {a}, then take away {b}, in turn.'**
  String g93SeqUpDown(Object a, Object b);

  /// No description provided for @g93SeqTwoSequences.
  ///
  /// In en, this message translates to:
  /// **'Two sequences take turns: one adds {a}, the other adds {b}.'**
  String g93SeqTwoSequences(Object a, Object b);

  /// No description provided for @g93SeqPowersMinusOne.
  ///
  /// In en, this message translates to:
  /// **'One less than 2, 4, 8, 16, and so on.'**
  String get g93SeqPowersMinusOne;

  /// No description provided for @g93SeqDoubleAddTurn.
  ///
  /// In en, this message translates to:
  /// **'Double, then add {a}, in turn.'**
  String g93SeqDoubleAddTurn(Object a);

  /// No description provided for @g93SeqTimesOneMore.
  ///
  /// In en, this message translates to:
  /// **'Multiply by 2, then 3, then 4, and so on.'**
  String get g93SeqTimesOneMore;

  /// No description provided for @g93SeqAddThreeBefore.
  ///
  /// In en, this message translates to:
  /// **'Add the three numbers before.'**
  String get g93SeqAddThreeBefore;

  /// No description provided for @g93SeqDoubleAddBefore.
  ///
  /// In en, this message translates to:
  /// **'Double the last number and add the one before it.'**
  String get g93SeqDoubleAddBefore;

  /// No description provided for @g93SeqStepsSquares.
  ///
  /// In en, this message translates to:
  /// **'Add 1, then 4, then 9, then 16: square numbers.'**
  String get g93SeqStepsSquares;

  /// No description provided for @g93SeqStepsPrimes.
  ///
  /// In en, this message translates to:
  /// **'Add 2, then 3, then 5, then 7: prime numbers.'**
  String get g93SeqStepsPrimes;

  /// No description provided for @g93SeqTetrahedral.
  ///
  /// In en, this message translates to:
  /// **'Add the triangle numbers 1, 3, 6, 10 … in turn.'**
  String get g93SeqTetrahedral;

  /// No description provided for @g93SeqCubesPlusOne.
  ///
  /// In en, this message translates to:
  /// **'Cube numbers plus 1.'**
  String get g93SeqCubesPlusOne;

  /// No description provided for @g93SeqCentredSquares.
  ///
  /// In en, this message translates to:
  /// **'Add 4, then 8, then 12: the step grows by 4.'**
  String get g93SeqCentredSquares;

  /// No description provided for @g93SeqPowersPlusN.
  ///
  /// In en, this message translates to:
  /// **'2ⁿ + n: a power of two plus its position.'**
  String get g93SeqPowersPlusN;

  /// No description provided for @g93SeqCollatz.
  ///
  /// In en, this message translates to:
  /// **'Halve an even number; for an odd one, times 3 plus 1.'**
  String get g93SeqCollatz;

  /// No description provided for @g93SeqAddDigits.
  ///
  /// In en, this message translates to:
  /// **'Add the number\'s own digits to it.'**
  String get g93SeqAddDigits;

  /// No description provided for @g93SeqOneMoreDigit.
  ///
  /// In en, this message translates to:
  /// **'Write one more {a} on the end.'**
  String g93SeqOneMoreDigit(Object a);

  /// No description provided for @g93SeqNextDigit.
  ///
  /// In en, this message translates to:
  /// **'Write the next digit on the end.'**
  String get g93SeqNextDigit;

  /// No description provided for @g93SeqTimesMinusTwo.
  ///
  /// In en, this message translates to:
  /// **'Multiply by −2 each time.'**
  String get g93SeqTimesMinusTwo;

  /// No description provided for @g93SeqTakeAwayMore.
  ///
  /// In en, this message translates to:
  /// **'Take away {a}, then {b}, then {c}: one more each time.'**
  String g93SeqTakeAwayMore(Object a, Object b, Object c);

  /// No description provided for @g93SeqDivideThree.
  ///
  /// In en, this message translates to:
  /// **'Divide by 3 each time.'**
  String get g93SeqDivideThree;

  /// No description provided for @g93SeqTimesTwoThree.
  ///
  /// In en, this message translates to:
  /// **'Multiply by 2, then by 3, in turn.'**
  String get g93SeqTimesTwoThree;

  /// No description provided for @g93SeqPrimeSquares.
  ///
  /// In en, this message translates to:
  /// **'Squares of prime numbers.'**
  String get g93SeqPrimeSquares;

  /// No description provided for @g93SeqSumBefore.
  ///
  /// In en, this message translates to:
  /// **'Each number is the sum of all the numbers before it.'**
  String get g93SeqSumBefore;

  /// No description provided for @g93SeqAddDouble.
  ///
  /// In en, this message translates to:
  /// **'Add {a}, then double, in turn.'**
  String g93SeqAddDouble(Object a);

  /// No description provided for @commonOpAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get commonOpAdd;

  /// No description provided for @commonOpSubtract.
  ///
  /// In en, this message translates to:
  /// **'Subtract'**
  String get commonOpSubtract;

  /// No description provided for @commonOpMultiply.
  ///
  /// In en, this message translates to:
  /// **'Multiply'**
  String get commonOpMultiply;

  /// No description provided for @commonOpDivide.
  ///
  /// In en, this message translates to:
  /// **'Divide'**
  String get commonOpDivide;

  /// No description provided for @commonPlace.
  ///
  /// In en, this message translates to:
  /// **'Place {number}'**
  String commonPlace(Object number);

  /// No description provided for @commonUsed.
  ///
  /// In en, this message translates to:
  /// **'used'**
  String get commonUsed;

  /// No description provided for @commonMadeFrom.
  ///
  /// In en, this message translates to:
  /// **'made from {expression}'**
  String commonMadeFrom(Object expression);

  /// No description provided for @commonRound.
  ///
  /// In en, this message translates to:
  /// **'Round'**
  String get commonRound;

  /// No description provided for @commonPoints.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} point} other{{count} points}}'**
  String commonPoints(num count);

  /// No description provided for @commonNextRound.
  ///
  /// In en, this message translates to:
  /// **'Next Round'**
  String get commonNextRound;

  /// No description provided for @commonRight.
  ///
  /// In en, this message translates to:
  /// **'Right!'**
  String get commonRight;

  /// No description provided for @commonMinus.
  ///
  /// In en, this message translates to:
  /// **'Minus'**
  String get commonMinus;

  /// No description provided for @commonLives.
  ///
  /// In en, this message translates to:
  /// **'Lives'**
  String get commonLives;

  /// No description provided for @commonOutOfLives.
  ///
  /// In en, this message translates to:
  /// **'Out of lives'**
  String get commonOutOfLives;

  /// No description provided for @commonRightCount.
  ///
  /// In en, this message translates to:
  /// **'{count} right'**
  String commonRightCount(Object count);

  /// No description provided for @commonNewRun.
  ///
  /// In en, this message translates to:
  /// **'New Run'**
  String get commonNewRun;

  /// No description provided for @commonYourPick.
  ///
  /// In en, this message translates to:
  /// **'your pick'**
  String get commonYourPick;

  /// No description provided for @commonSecondsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} second} other{{count} seconds}}'**
  String commonSecondsCount(num count);

  /// No description provided for @g91Objective.
  ///
  /// In en, this message translates to:
  /// **'Use all four numbers, each once, with + − × ÷ to make 24.'**
  String get g91Objective;

  /// No description provided for @g91Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a number, an operation, then another number: the two become their result, in the second number\'s place.'**
  String get g91Rule1;

  /// No description provided for @g91Rule2.
  ///
  /// In en, this message translates to:
  /// **'Keep going until one number is left. If it is 24, you win.'**
  String get g91Rule2;

  /// No description provided for @g91Rule3.
  ///
  /// In en, this message translates to:
  /// **'Division is exact — fractions such as 8/3 are kept.'**
  String get g91Rule3;

  /// No description provided for @g91Rule4.
  ///
  /// In en, this message translates to:
  /// **'Undo takes back a step. Every deal can be made.'**
  String get g91Rule4;

  /// No description provided for @g91Rule5.
  ///
  /// In en, this message translates to:
  /// **'Solve deals in a row to build a streak. A hint, the answer or skipping ends the streak.'**
  String get g91Rule5;

  /// No description provided for @g91Tip1.
  ///
  /// In en, this message translates to:
  /// **'Look for two numbers that make 24 together — 3 and 8, 4 and 6, 2 and 12 — and try to build one from the rest.'**
  String get g91Tip1;

  /// No description provided for @g91Tip2.
  ///
  /// In en, this message translates to:
  /// **'Hard deals need a fraction on the way, or have very few answers.'**
  String get g91Tip2;

  /// No description provided for @g91DivZero.
  ///
  /// In en, this message translates to:
  /// **'Cannot divide by zero.'**
  String get g91DivZero;

  /// No description provided for @g91NotTwentyFour.
  ///
  /// In en, this message translates to:
  /// **'That makes {value}, not 24 — undo and try again.'**
  String g91NotTwentyFour(Object value);

  /// No description provided for @g91NoLonger.
  ///
  /// In en, this message translates to:
  /// **'24 can no longer be made from these — undo.'**
  String get g91NoLonger;

  /// No description provided for @g91NextStep.
  ///
  /// In en, this message translates to:
  /// **'Next step: {step}'**
  String g91NextStep(Object step);

  /// No description provided for @g91WithHelp.
  ///
  /// In en, this message translates to:
  /// **'{expression} — with help'**
  String g91WithHelp(Object expression);

  /// No description provided for @g91NextDeal.
  ///
  /// In en, this message translates to:
  /// **'Next Deal'**
  String get g91NextDeal;

  /// No description provided for @g91OneAnswer.
  ///
  /// In en, this message translates to:
  /// **'One answer'**
  String get g91OneAnswer;

  /// No description provided for @g91TapNumber.
  ///
  /// In en, this message translates to:
  /// **'Tap a number.'**
  String get g91TapNumber;

  /// No description provided for @g91NowOperation.
  ///
  /// In en, this message translates to:
  /// **'Now an operation — or another number.'**
  String get g91NowOperation;

  /// No description provided for @g91NowSecond.
  ///
  /// In en, this message translates to:
  /// **'Now the second number.'**
  String get g91NowSecond;

  /// No description provided for @g91Answer.
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get g91Answer;

  /// No description provided for @g92Objective.
  ///
  /// In en, this message translates to:
  /// **'Combine six numbers with + − × ÷ to get as close to the target as you can.'**
  String get g92Objective;

  /// No description provided for @g92Rule2.
  ///
  /// In en, this message translates to:
  /// **'Every step must give a whole number above zero. Not every number has to be used.'**
  String get g92Rule2;

  /// No description provided for @g92Rule3.
  ///
  /// In en, this message translates to:
  /// **'Hit the target and the round ends. Otherwise press Done: your closest number counts.'**
  String get g92Rule3;

  /// No description provided for @g92Rule4.
  ///
  /// In en, this message translates to:
  /// **'Exact scores 10, within 5 scores 7, within 10 scores 5. A game is five rounds; every target can be made exactly.'**
  String get g92Rule4;

  /// No description provided for @g92Tip1.
  ///
  /// In en, this message translates to:
  /// **'Get near the target with the large numbers first, then fix the difference with the small ones.'**
  String get g92Tip1;

  /// No description provided for @g92Tip2.
  ///
  /// In en, this message translates to:
  /// **'Multiplying by a small number and adding or taking away another is the usual way in.'**
  String get g92Tip2;

  /// No description provided for @g92SubOrder.
  ///
  /// In en, this message translates to:
  /// **'Take the smaller from the larger — results stay above zero.'**
  String get g92SubOrder;

  /// No description provided for @g92NotExact.
  ///
  /// In en, this message translates to:
  /// **'That does not divide exactly.'**
  String get g92NotExact;

  /// No description provided for @g92Exact.
  ///
  /// In en, this message translates to:
  /// **'Exact! {expression} = {target}. +10'**
  String g92Exact(Object expression, Object target);

  /// No description provided for @g92ClosestPts.
  ///
  /// In en, this message translates to:
  /// **'Closest: {value}, {off} away. +{points}'**
  String g92ClosestPts(Object value, Object off, Object points);

  /// No description provided for @g92OneWay.
  ///
  /// In en, this message translates to:
  /// **'One way: {answer} = {target}'**
  String g92OneWay(Object answer, Object target);

  /// No description provided for @g92RoundsDetail.
  ///
  /// In en, this message translates to:
  /// **'Rounds: {scores} (out of {max})'**
  String g92RoundsDetail(Object scores, Object max);

  /// No description provided for @g92Dealing.
  ///
  /// In en, this message translates to:
  /// **'Dealing…'**
  String get g92Dealing;

  /// No description provided for @g92TargetLabel.
  ///
  /// In en, this message translates to:
  /// **'Target {target}'**
  String g92TargetLabel(Object target);

  /// No description provided for @g92ClosestSoFar.
  ///
  /// In en, this message translates to:
  /// **'Closest so far: {value} ({off} away).'**
  String g92ClosestSoFar(Object value, Object off);

  /// No description provided for @g92DonePoints.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Done — {count} point} other{Done — {count} points}}'**
  String g92DonePoints(num count);

  /// No description provided for @g94Objective.
  ///
  /// In en, this message translates to:
  /// **'Find the one item of five that does not belong.'**
  String get g94Objective;

  /// No description provided for @g94Rule1.
  ///
  /// In en, this message translates to:
  /// **'Four items share something — a shape, a colour, a kind of number, a group of words. Tap the fifth.'**
  String get g94Rule1;

  /// No description provided for @g94Rule2.
  ///
  /// In en, this message translates to:
  /// **'Every round has exactly one answer; the reason is shown after you pick.'**
  String get g94Rule2;

  /// No description provided for @g94Rule3.
  ///
  /// In en, this message translates to:
  /// **'A run is 100 rounds with 3 lives. A wrong pick costs a life.'**
  String get g94Rule3;

  /// No description provided for @g94Rule4.
  ///
  /// In en, this message translates to:
  /// **'Rounds get harder as you go: shapes vary in more ways, numbers follow subtler rules, and words come from nearer groups.'**
  String get g94Rule4;

  /// No description provided for @g94Tip1.
  ///
  /// In en, this message translates to:
  /// **'Check each feature in turn: for shapes, the shape, colour, fill and size.'**
  String get g94Tip1;

  /// No description provided for @g94Tip2.
  ///
  /// In en, this message translates to:
  /// **'For numbers, try even and odd, multiples, squares and primes.'**
  String get g94Tip2;

  /// No description provided for @g94AllRounds.
  ///
  /// In en, this message translates to:
  /// **'All {count} rounds!'**
  String g94AllRounds(Object count);

  /// No description provided for @g94OutOfLivesAt.
  ///
  /// In en, this message translates to:
  /// **'Out of lives at round {round}'**
  String g94OutOfLivesAt(Object round);

  /// No description provided for @g94RoundOf.
  ///
  /// In en, this message translates to:
  /// **'Round {round} of {total}: which one does not belong?'**
  String g94RoundOf(Object round, Object total);

  /// No description provided for @g94TapOdd.
  ///
  /// In en, this message translates to:
  /// **'Tap the odd one out.'**
  String get g94TapOdd;

  /// No description provided for @g94RightReason.
  ///
  /// In en, this message translates to:
  /// **'Right! {reason}'**
  String g94RightReason(Object reason);

  /// No description provided for @g94WrongReason.
  ///
  /// In en, this message translates to:
  /// **'Not that one. {reason}'**
  String g94WrongReason(Object reason);

  /// No description provided for @g94Item.
  ///
  /// In en, this message translates to:
  /// **'Item {number}'**
  String g94Item(Object number);

  /// No description provided for @g94TheOdd.
  ///
  /// In en, this message translates to:
  /// **'the odd one out'**
  String get g94TheOdd;

  /// No description provided for @g95Objective.
  ///
  /// In en, this message translates to:
  /// **'Watch a pattern drawn on the dots, then draw it again.'**
  String get g95Objective;

  /// No description provided for @g95Rule1.
  ///
  /// In en, this message translates to:
  /// **'The pattern is drawn line by line, then hidden.'**
  String get g95Rule1;

  /// No description provided for @g95Rule2.
  ///
  /// In en, this message translates to:
  /// **'Draw it with one swipe — or tap the dots in order. A line that passes over an unused dot joins it in, as on a phone lock.'**
  String get g95Rule2;

  /// No description provided for @g95Rule3.
  ///
  /// In en, this message translates to:
  /// **'Lift your finger to check. Patterns start at 4 dots and grow by one every two right answers, up to 9.'**
  String get g95Rule3;

  /// No description provided for @g95Rule4.
  ///
  /// In en, this message translates to:
  /// **'You have 3 lives. A wrong pattern costs one and shows the right one.'**
  String get g95Rule4;

  /// No description provided for @g95Tip1.
  ///
  /// In en, this message translates to:
  /// **'Say the shape to yourself: \"down, across, up the diagonal\".'**
  String get g95Tip1;

  /// No description provided for @g95Tip2.
  ///
  /// In en, this message translates to:
  /// **'Watch where it starts — the first dot is ringed.'**
  String get g95Tip2;

  /// No description provided for @g95Watch.
  ///
  /// In en, this message translates to:
  /// **'Watch…'**
  String get g95Watch;

  /// No description provided for @g95DrawNow.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Now draw it — {count} dot.} other{Now draw it — {count} dots.}}'**
  String g95DrawNow(num count);

  /// No description provided for @g95DotsOf.
  ///
  /// In en, this message translates to:
  /// **'{drawn} of {total} dots.'**
  String g95DotsOf(Object drawn, Object total);

  /// No description provided for @g95NotQuite.
  ///
  /// In en, this message translates to:
  /// **'Not quite — the right pattern is in green.'**
  String get g95NotQuite;

  /// No description provided for @g95ClearDrawing.
  ///
  /// In en, this message translates to:
  /// **'Clear my drawing'**
  String get g95ClearDrawing;

  /// No description provided for @g95PatternsRight.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} pattern right} other{{count} patterns right}}'**
  String g95PatternsRight(num count);

  /// No description provided for @g95DotPattern.
  ///
  /// In en, this message translates to:
  /// **'{count}-dot pattern'**
  String g95DotPattern(Object count);

  /// No description provided for @g95NextPattern.
  ///
  /// In en, this message translates to:
  /// **'Next Pattern'**
  String get g95NextPattern;

  /// No description provided for @g95Drawn.
  ///
  /// In en, this message translates to:
  /// **'drawn {order}'**
  String g95Drawn(Object order);

  /// No description provided for @g95PatternOrder.
  ///
  /// In en, this message translates to:
  /// **'pattern {order}'**
  String g95PatternOrder(Object order);

  /// No description provided for @g96Objective.
  ///
  /// In en, this message translates to:
  /// **'Find the option that is the shape turned — not flipped.'**
  String get g96Objective;

  /// No description provided for @g96Rule1.
  ///
  /// In en, this message translates to:
  /// **'One option is the shape turned a quarter, half or three quarters. The others are its mirror image, or a shape with one square moved.'**
  String get g96Rule1;

  /// No description provided for @g96Rule2.
  ///
  /// In en, this message translates to:
  /// **'Each round has {seconds} seconds. A right pick scores 10 plus a point for each second left.'**
  String g96Rule2(Object seconds);

  /// No description provided for @g96Rule3.
  ///
  /// In en, this message translates to:
  /// **'A run is {rounds} rounds; the shapes grow as it goes.'**
  String g96Rule3(Object rounds);

  /// No description provided for @g96Tip1.
  ///
  /// In en, this message translates to:
  /// **'Pick one end of the shape and follow it round.'**
  String get g96Tip1;

  /// No description provided for @g96Tip2.
  ///
  /// In en, this message translates to:
  /// **'A mirror image can never be turned to match — look for the side the bump is on.'**
  String get g96Tip2;

  /// No description provided for @g96QuarterCw.
  ///
  /// In en, this message translates to:
  /// **'a quarter turn clockwise'**
  String get g96QuarterCw;

  /// No description provided for @g96HalfTurn.
  ///
  /// In en, this message translates to:
  /// **'a half turn'**
  String get g96HalfTurn;

  /// No description provided for @g96QuarterCcw.
  ///
  /// In en, this message translates to:
  /// **'a quarter turn anticlockwise'**
  String get g96QuarterCcw;

  /// No description provided for @g96TimeUp.
  ///
  /// In en, this message translates to:
  /// **'Time! Option {option} was {turn}.'**
  String g96TimeUp(Object option, Object turn);

  /// No description provided for @g96RightTurn.
  ///
  /// In en, this message translates to:
  /// **'Right — {turn}. +{points}'**
  String g96RightTurn(Object turn, Object points);

  /// No description provided for @g96NotThat.
  ///
  /// In en, this message translates to:
  /// **'Not that one. Option {option} was {turn}.'**
  String g96NotThat(Object option, Object turn);

  /// No description provided for @g96RightOf.
  ///
  /// In en, this message translates to:
  /// **'{right} of {total} right'**
  String g96RightOf(Object right, Object total);

  /// No description provided for @g96Shape.
  ///
  /// In en, this message translates to:
  /// **'Shape: {shape}'**
  String g96Shape(Object shape);

  /// No description provided for @g96Which.
  ///
  /// In en, this message translates to:
  /// **'Which is it turned, not flipped?'**
  String get g96Which;

  /// No description provided for @g96TimeLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Time left, {count} second} other{Time left, {count} seconds}}'**
  String g96TimeLeft(num count);

  /// No description provided for @g96Option.
  ///
  /// In en, this message translates to:
  /// **'Option {number}'**
  String g96Option(Object number);

  /// No description provided for @g96TheTurned.
  ///
  /// In en, this message translates to:
  /// **'the turned shape'**
  String get g96TheTurned;

  /// No description provided for @g97Objective.
  ///
  /// In en, this message translates to:
  /// **'Tap the name of the colour the word is printed in — not the word itself.'**
  String get g97Objective;

  /// No description provided for @g97Rule1.
  ///
  /// In en, this message translates to:
  /// **'BLUE printed in red ink: tap RED.'**
  String get g97Rule1;

  /// No description provided for @g97Rule2.
  ///
  /// In en, this message translates to:
  /// **'Sometimes the word matches its ink, so you cannot just avoid it.'**
  String get g97Rule2;

  /// No description provided for @g97Rule3.
  ///
  /// In en, this message translates to:
  /// **'You have {seconds} seconds. Each wrong answer costs {penalty} of them and ends your streak.'**
  String g97Rule3(Object seconds, Object penalty);

  /// No description provided for @g97Rule4.
  ///
  /// In en, this message translates to:
  /// **'At the end you see your own Stroop effect: how much longer you took when the word and ink disagreed.'**
  String get g97Rule4;

  /// No description provided for @g97Tip1.
  ///
  /// In en, this message translates to:
  /// **'Look at the colour, not the letters — blur your eyes slightly.'**
  String get g97Tip1;

  /// No description provided for @g97Tip2.
  ///
  /// In en, this message translates to:
  /// **'Accuracy matters: a mistake costs more time than a careful answer.'**
  String get g97Tip2;

  /// No description provided for @g97Summary.
  ///
  /// In en, this message translates to:
  /// **'{mistakes, plural, one{{mistakes} mistake, best streak {streak}.} other{{mistakes} mistakes, best streak {streak}.}}'**
  String g97Summary(num mistakes, Object streak);

  /// No description provided for @g97Slowed.
  ///
  /// In en, this message translates to:
  /// **'Mismatched words slowed you by {ms} ms'**
  String g97Slowed(Object ms);

  /// No description provided for @g97Faster.
  ///
  /// In en, this message translates to:
  /// **'You were {ms} ms faster on mismatched words'**
  String g97Faster(Object ms);

  /// No description provided for @g97Effect.
  ///
  /// In en, this message translates to:
  /// **'{effect}. {summary}'**
  String g97Effect(Object effect, Object summary);

  /// No description provided for @g97SecondsShort.
  ///
  /// In en, this message translates to:
  /// **'{count}s'**
  String g97SecondsShort(Object count);

  /// No description provided for @g97NameInk.
  ///
  /// In en, this message translates to:
  /// **'Name the INK colour,\nnot the word.'**
  String get g97NameInk;

  /// No description provided for @g97WordInInk.
  ///
  /// In en, this message translates to:
  /// **'The word {word}, ink colour: {ink}'**
  String g97WordInInk(Object word, Object ink);

  /// No description provided for @g97RightStreak.
  ///
  /// In en, this message translates to:
  /// **'Right — streak {streak}'**
  String g97RightStreak(Object streak);

  /// No description provided for @g97WrongPenalty.
  ///
  /// In en, this message translates to:
  /// **'Wrong — −{penalty}s'**
  String g97WrongPenalty(Object penalty);

  /// No description provided for @g98Objective.
  ///
  /// In en, this message translates to:
  /// **'Tap as soon as the panel turns green.'**
  String get g98Objective;

  /// No description provided for @g98Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap the panel to begin. Wait while it is dark — the wait is random.'**
  String get g98Rule1;

  /// No description provided for @g98Rule2.
  ///
  /// In en, this message translates to:
  /// **'When it turns green, tap as fast as you can.'**
  String get g98Rule2;

  /// No description provided for @g98Rule3.
  ///
  /// In en, this message translates to:
  /// **'Tapping before green, or within {ms} ms of it (faster than anyone can react, so a guess), is a false start: the round is run again.'**
  String g98Rule3(Object ms);

  /// No description provided for @g98Rule4.
  ///
  /// In en, this message translates to:
  /// **'Ten rounds; your score is the average.'**
  String get g98Rule4;

  /// No description provided for @g98Tip1.
  ///
  /// In en, this message translates to:
  /// **'Rest a finger just above the panel.'**
  String get g98Tip1;

  /// No description provided for @g98Tip2.
  ///
  /// In en, this message translates to:
  /// **'Watch the panel, not the finger.'**
  String get g98Tip2;

  /// No description provided for @g98TapToStart.
  ///
  /// In en, this message translates to:
  /// **'Tap to start'**
  String get g98TapToStart;

  /// No description provided for @g98RoundsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} round} other{{count} rounds}}'**
  String g98RoundsCount(num count);

  /// No description provided for @g98Tap.
  ///
  /// In en, this message translates to:
  /// **'TAP!'**
  String get g98Tap;

  /// No description provided for @g98WaitGreen.
  ///
  /// In en, this message translates to:
  /// **'Wait for green…'**
  String get g98WaitGreen;

  /// No description provided for @g98RoundOf.
  ///
  /// In en, this message translates to:
  /// **'Round {round} of {total}'**
  String g98RoundOf(Object round, Object total);

  /// No description provided for @g98TooSoon.
  ///
  /// In en, this message translates to:
  /// **'Too soon!'**
  String get g98TooSoon;

  /// No description provided for @g98TryAgain.
  ///
  /// In en, this message translates to:
  /// **'Tap to try round {round} again'**
  String g98TryAgain(Object round);

  /// No description provided for @g98Ms.
  ///
  /// In en, this message translates to:
  /// **'{ms} ms'**
  String g98Ms(Object ms);

  /// No description provided for @g98TapForRound.
  ///
  /// In en, this message translates to:
  /// **'Tap for round {round}'**
  String g98TapForRound(Object round);

  /// No description provided for @g98AverageOf.
  ///
  /// In en, this message translates to:
  /// **'Average of {count}'**
  String g98AverageOf(Object count);

  /// No description provided for @g98AvgMs.
  ///
  /// In en, this message translates to:
  /// **'Avg ms'**
  String get g98AvgMs;

  /// No description provided for @g98BestMs.
  ///
  /// In en, this message translates to:
  /// **'Best ms'**
  String get g98BestMs;

  /// No description provided for @g98AverageMs.
  ///
  /// In en, this message translates to:
  /// **'Average {ms} ms'**
  String g98AverageMs(Object ms);

  /// No description provided for @g98FastSlow.
  ///
  /// In en, this message translates to:
  /// **'Fastest {fastest} ms, slowest {slowest} ms'**
  String g98FastSlow(Object fastest, Object slowest);

  /// No description provided for @g98FalseStarts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} false start} other{{count} false starts}}'**
  String g98FalseStarts(num count);

  /// No description provided for @g100Objective.
  ///
  /// In en, this message translates to:
  /// **'Roll the ball into the goal without falling into a hole.'**
  String get g100Objective;

  /// No description provided for @g100Rule1.
  ///
  /// In en, this message translates to:
  /// **'Swipe, use the arrows or the arrow keys to tilt the board. The ball rolls until a wall stops it.'**
  String get g100Rule1;

  /// No description provided for @g100Rule2.
  ///
  /// In en, this message translates to:
  /// **'Rolling over the goal drops the ball in: level cleared.'**
  String get g100Rule2;

  /// No description provided for @g100Rule3.
  ///
  /// In en, this message translates to:
  /// **'Rolling over a hole drops it in too — and it goes back to the start.'**
  String get g100Rule3;

  /// No description provided for @g100Rule4.
  ///
  /// In en, this message translates to:
  /// **'Each level shows its par, the fewest moves it can be done in. Clear a level to open the next; there are {levels}.'**
  String g100Rule4(Object levels);

  /// No description provided for @g100Tip1.
  ///
  /// In en, this message translates to:
  /// **'Think backwards: which walls could stop the ball in line with the goal?'**
  String get g100Tip1;

  /// No description provided for @g100Tip2.
  ///
  /// In en, this message translates to:
  /// **'Hint shows the first move of a shortest way from where the ball is.'**
  String get g100Tip2;

  /// No description provided for @g100IntoHole.
  ///
  /// In en, this message translates to:
  /// **'Into a hole — back to the start.'**
  String get g100IntoHole;

  /// No description provided for @g100LevelIn.
  ///
  /// In en, this message translates to:
  /// **'{moves, plural, one{Level {level} in {moves} move} other{Level {level} in {moves} moves}}'**
  String g100LevelIn(num moves, Object level);

  /// No description provided for @g100ThatIsPar.
  ///
  /// In en, this message translates to:
  /// **'That is par!'**
  String get g100ThatIsPar;

  /// No description provided for @g100LevelInfo.
  ///
  /// In en, this message translates to:
  /// **'Level {level}/{total} · {size}×{size}'**
  String g100LevelInfo(Object level, Object total, Object size);

  /// No description provided for @g100Holes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} hole} other{{count} holes}}'**
  String g100Holes(num count);

  /// No description provided for @g100BallAt.
  ///
  /// In en, this message translates to:
  /// **'Ball at row {ballRow}, column {ballCol}; goal at row {goalRow}, column {goalCol}'**
  String g100BallAt(
    Object ballRow,
    Object ballCol,
    Object goalRow,
    Object goalCol,
  );

  /// No description provided for @g100Try.
  ///
  /// In en, this message translates to:
  /// **'Try {direction}.'**
  String g100Try(Object direction);

  /// No description provided for @g100Swipe.
  ///
  /// In en, this message translates to:
  /// **'Swipe to tilt the board.'**
  String get g100Swipe;

  /// No description provided for @g100Tilt.
  ///
  /// In en, this message translates to:
  /// **'Tilt {direction}'**
  String g100Tilt(Object direction);

  /// No description provided for @g94OthersCircles.
  ///
  /// In en, this message translates to:
  /// **'The others are all circles.'**
  String get g94OthersCircles;

  /// No description provided for @g94OthersTriangles.
  ///
  /// In en, this message translates to:
  /// **'The others are all triangles.'**
  String get g94OthersTriangles;

  /// No description provided for @g94OthersSquares.
  ///
  /// In en, this message translates to:
  /// **'The others are all squares.'**
  String get g94OthersSquares;

  /// No description provided for @g94OthersPentagons.
  ///
  /// In en, this message translates to:
  /// **'The others are all pentagons.'**
  String get g94OthersPentagons;

  /// No description provided for @g94OthersStars.
  ///
  /// In en, this message translates to:
  /// **'The others are all stars.'**
  String get g94OthersStars;

  /// No description provided for @g94OthersBlue.
  ///
  /// In en, this message translates to:
  /// **'The others are all blue.'**
  String get g94OthersBlue;

  /// No description provided for @g94OthersAmber.
  ///
  /// In en, this message translates to:
  /// **'The others are all amber.'**
  String get g94OthersAmber;

  /// No description provided for @g94OthersGreen.
  ///
  /// In en, this message translates to:
  /// **'The others are all green.'**
  String get g94OthersGreen;

  /// No description provided for @g94OthersRed.
  ///
  /// In en, this message translates to:
  /// **'The others are all red.'**
  String get g94OthersRed;

  /// No description provided for @g94OthersSolid.
  ///
  /// In en, this message translates to:
  /// **'The others are all solid.'**
  String get g94OthersSolid;

  /// No description provided for @g94OthersOutlined.
  ///
  /// In en, this message translates to:
  /// **'The others are all outlined.'**
  String get g94OthersOutlined;

  /// No description provided for @g94OthersLarge.
  ///
  /// In en, this message translates to:
  /// **'The others are all large.'**
  String get g94OthersLarge;

  /// No description provided for @g94OthersSmall.
  ///
  /// In en, this message translates to:
  /// **'The others are all small.'**
  String get g94OthersSmall;

  /// No description provided for @g94OthersEven.
  ///
  /// In en, this message translates to:
  /// **'The others are all even.'**
  String get g94OthersEven;

  /// No description provided for @g94OthersOdd.
  ///
  /// In en, this message translates to:
  /// **'The others are all odd.'**
  String get g94OthersOdd;

  /// No description provided for @g94OthersMultiple.
  ///
  /// In en, this message translates to:
  /// **'The others are all multiples of {n}.'**
  String g94OthersMultiple(Object n);

  /// No description provided for @g94OthersTwoDigit.
  ///
  /// In en, this message translates to:
  /// **'The others are all two-digit numbers.'**
  String get g94OthersTwoDigit;

  /// No description provided for @g94OthersSquareNumbers.
  ///
  /// In en, this message translates to:
  /// **'The others are all square numbers.'**
  String get g94OthersSquareNumbers;

  /// No description provided for @g94OthersPrime.
  ///
  /// In en, this message translates to:
  /// **'The others are all prime numbers.'**
  String get g94OthersPrime;

  /// No description provided for @g94OthersDigitSum.
  ///
  /// In en, this message translates to:
  /// **'The others are all numbers whose digits add up to {n}.'**
  String g94OthersDigitSum(Object n);

  /// No description provided for @g94WordsFruits.
  ///
  /// In en, this message translates to:
  /// **'The others are all fruits — {word} is not.'**
  String g94WordsFruits(Object word);

  /// No description provided for @g94WordsVegetables.
  ///
  /// In en, this message translates to:
  /// **'The others are all vegetables — {word} is not.'**
  String g94WordsVegetables(Object word);

  /// No description provided for @g94WordsColours.
  ///
  /// In en, this message translates to:
  /// **'The others are all colours — {word} is not.'**
  String g94WordsColours(Object word);

  /// No description provided for @g94WordsMammals.
  ///
  /// In en, this message translates to:
  /// **'The others are all mammals — {word} is not.'**
  String g94WordsMammals(Object word);

  /// No description provided for @g94WordsBirds.
  ///
  /// In en, this message translates to:
  /// **'The others are all birds — {word} is not.'**
  String g94WordsBirds(Object word);

  /// No description provided for @g94WordsFish.
  ///
  /// In en, this message translates to:
  /// **'The others are all fish — {word} is not.'**
  String g94WordsFish(Object word);

  /// No description provided for @g94WordsPlanets.
  ///
  /// In en, this message translates to:
  /// **'The others are all planets — {word} is not.'**
  String g94WordsPlanets(Object word);

  /// No description provided for @g94WordsMetals.
  ///
  /// In en, this message translates to:
  /// **'The others are all metals — {word} is not.'**
  String g94WordsMetals(Object word);

  /// No description provided for @g94WordsInstruments.
  ///
  /// In en, this message translates to:
  /// **'The others are all instruments — {word} is not.'**
  String g94WordsInstruments(Object word);

  /// No description provided for @g94WordsDays.
  ///
  /// In en, this message translates to:
  /// **'The others are all days of the week — {word} is not.'**
  String g94WordsDays(Object word);

  /// No description provided for @g94WordsMonths.
  ///
  /// In en, this message translates to:
  /// **'The others are all months — {word} is not.'**
  String g94WordsMonths(Object word);

  /// No description provided for @g94WordsBody.
  ///
  /// In en, this message translates to:
  /// **'The others are all body parts — {word} is not.'**
  String g94WordsBody(Object word);

  /// No description provided for @g94WordsFurniture.
  ///
  /// In en, this message translates to:
  /// **'The others are all furniture — {word} is not.'**
  String g94WordsFurniture(Object word);

  /// No description provided for @g94WordsTools.
  ///
  /// In en, this message translates to:
  /// **'The others are all tools — {word} is not.'**
  String g94WordsTools(Object word);

  /// No description provided for @g94WordsVehicles.
  ///
  /// In en, this message translates to:
  /// **'The others are all vehicles — {word} is not.'**
  String g94WordsVehicles(Object word);

  /// No description provided for @g94WordsTrees.
  ///
  /// In en, this message translates to:
  /// **'The others are all trees — {word} is not.'**
  String g94WordsTrees(Object word);

  /// No description provided for @g94WordsSports.
  ///
  /// In en, this message translates to:
  /// **'The others are all sports — {word} is not.'**
  String g94WordsSports(Object word);

  /// No description provided for @g94WordsWeather.
  ///
  /// In en, this message translates to:
  /// **'The others are all weather — {word} is not.'**
  String g94WordsWeather(Object word);

  /// No description provided for @g94ShapeDescription.
  ///
  /// In en, this message translates to:
  /// **'{size} {fill} {colour} {shape}'**
  String g94ShapeDescription(
    Object size,
    Object fill,
    Object colour,
    Object shape,
  );

  /// No description provided for @g94Circle.
  ///
  /// In en, this message translates to:
  /// **'circle'**
  String get g94Circle;

  /// No description provided for @g94Triangle.
  ///
  /// In en, this message translates to:
  /// **'triangle'**
  String get g94Triangle;

  /// No description provided for @g94Square.
  ///
  /// In en, this message translates to:
  /// **'square'**
  String get g94Square;

  /// No description provided for @g94Pentagon.
  ///
  /// In en, this message translates to:
  /// **'pentagon'**
  String get g94Pentagon;

  /// No description provided for @g94Star.
  ///
  /// In en, this message translates to:
  /// **'star'**
  String get g94Star;

  /// No description provided for @g94DescBlue.
  ///
  /// In en, this message translates to:
  /// **'blue'**
  String get g94DescBlue;

  /// No description provided for @g94DescAmber.
  ///
  /// In en, this message translates to:
  /// **'amber'**
  String get g94DescAmber;

  /// No description provided for @g94DescGreen.
  ///
  /// In en, this message translates to:
  /// **'green'**
  String get g94DescGreen;

  /// No description provided for @g94DescRed.
  ///
  /// In en, this message translates to:
  /// **'red'**
  String get g94DescRed;

  /// No description provided for @g94DescSolid.
  ///
  /// In en, this message translates to:
  /// **'solid'**
  String get g94DescSolid;

  /// No description provided for @g94DescOutlined.
  ///
  /// In en, this message translates to:
  /// **'outlined'**
  String get g94DescOutlined;

  /// No description provided for @g94DescLarge.
  ///
  /// In en, this message translates to:
  /// **'large'**
  String get g94DescLarge;

  /// No description provided for @g94DescSmall.
  ///
  /// In en, this message translates to:
  /// **'small'**
  String get g94DescSmall;

  /// No description provided for @g99Objective.
  ///
  /// In en, this message translates to:
  /// **'Each letter of a proverb has been swapped for another. Work out which is which.'**
  String get g99Objective;

  /// No description provided for @g99Rule1.
  ///
  /// In en, this message translates to:
  /// **'Every letter stands for one other letter, the same all through, and never for itself.'**
  String get g99Rule1;

  /// No description provided for @g99Rule2.
  ///
  /// In en, this message translates to:
  /// **'Tap a letter in the puzzle, then the letter you think it stands for. Every copy changes together.'**
  String get g99Rule2;

  /// No description provided for @g99Rule3.
  ///
  /// In en, this message translates to:
  /// **'Green letters are clues and cannot change. A letter you have used twice turns red.'**
  String get g99Rule3;

  /// No description provided for @g99Rule4.
  ///
  /// In en, this message translates to:
  /// **'Solve it with no hints to set a best time.'**
  String get g99Rule4;

  /// No description provided for @g99Tip1.
  ///
  /// In en, this message translates to:
  /// **'One-letter words are A or I. THE is the most common three-letter word.'**
  String get g99Tip1;

  /// No description provided for @g99Tip2.
  ///
  /// In en, this message translates to:
  /// **'The letter that turns up most is often E, T or A.'**
  String get g99Tip2;

  /// No description provided for @g99ClearLetters.
  ///
  /// In en, this message translates to:
  /// **'Clear my letters'**
  String get g99ClearLetters;

  /// No description provided for @g99CrackedIn.
  ///
  /// In en, this message translates to:
  /// **'Cracked in {time}'**
  String g99CrackedIn(Object time);

  /// No description provided for @g99NewCipher.
  ///
  /// In en, this message translates to:
  /// **'New Cipher'**
  String get g99NewCipher;

  /// No description provided for @g99AllPlacedWrong.
  ///
  /// In en, this message translates to:
  /// **'Every letter is placed, but some are wrong.'**
  String get g99AllPlacedWrong;

  /// No description provided for @g99RedTwice.
  ///
  /// In en, this message translates to:
  /// **'A red letter is used for two different ones.'**
  String get g99RedTwice;

  /// No description provided for @g99TapLetter.
  ///
  /// In en, this message translates to:
  /// **'Tap a letter in the puzzle.'**
  String get g99TapLetter;

  /// No description provided for @g99PickFor.
  ///
  /// In en, this message translates to:
  /// **'Now pick what {letter} stands for.'**
  String g99PickFor(Object letter);

  /// No description provided for @g99Cipher.
  ///
  /// In en, this message translates to:
  /// **'Cipher {letter}'**
  String g99Cipher(Object letter);

  /// No description provided for @g99Reads.
  ///
  /// In en, this message translates to:
  /// **'reads {letter}'**
  String g99Reads(Object letter);

  /// No description provided for @g99Unknown.
  ///
  /// In en, this message translates to:
  /// **'unknown'**
  String get g99Unknown;

  /// No description provided for @g99Clue.
  ///
  /// In en, this message translates to:
  /// **'clue'**
  String get g99Clue;

  /// No description provided for @g99UsedTwice.
  ///
  /// In en, this message translates to:
  /// **'used twice'**
  String get g99UsedTwice;

  /// No description provided for @g21Objective.
  ///
  /// In en, this message translates to:
  /// **'Fill every white square so the across and down answers fit their clues.'**
  String get g21Objective;

  /// No description provided for @g21Rule1.
  ///
  /// In en, this message translates to:
  /// **'Tap a square to select it; tap it again to switch across/down.'**
  String get g21Rule1;

  /// No description provided for @g21Rule2.
  ///
  /// In en, this message translates to:
  /// **'Type with the keyboard below.'**
  String get g21Rule2;

  /// No description provided for @g21Rule3.
  ///
  /// In en, this message translates to:
  /// **'The highlighted clue is the one you are answering.'**
  String get g21Rule3;

  /// No description provided for @g21Rule4.
  ///
  /// In en, this message translates to:
  /// **'Check marks any wrong letters in red.'**
  String get g21Rule4;

  /// No description provided for @g21Tip1.
  ///
  /// In en, this message translates to:
  /// **'Start with the answers you are sure of; the crossings do the rest.'**
  String get g21Tip1;

  /// No description provided for @g21Tip2.
  ///
  /// In en, this message translates to:
  /// **'A crossing letter you trust rules out most of the alternatives.'**
  String get g21Tip2;

  /// No description provided for @g21ChoosePuzzle.
  ///
  /// In en, this message translates to:
  /// **'Choose puzzle'**
  String get g21ChoosePuzzle;

  /// No description provided for @g21CheckLetters.
  ///
  /// In en, this message translates to:
  /// **'Check letters'**
  String get g21CheckLetters;

  /// No description provided for @g21RevealAnswer.
  ///
  /// In en, this message translates to:
  /// **'Reveal this answer'**
  String get g21RevealAnswer;

  /// No description provided for @g21PuzzleComplete.
  ///
  /// In en, this message translates to:
  /// **'“{name}” complete'**
  String g21PuzzleComplete(Object name);

  /// No description provided for @g21Across.
  ///
  /// In en, this message translates to:
  /// **'Across'**
  String get g21Across;

  /// No description provided for @g21Down.
  ///
  /// In en, this message translates to:
  /// **'Down'**
  String get g21Down;

  /// No description provided for @g21ClueLine.
  ///
  /// In en, this message translates to:
  /// **'{number} {direction} — {clue}'**
  String g21ClueLine(Object number, Object direction, Object clue);

  /// No description provided for @g21Blocked.
  ///
  /// In en, this message translates to:
  /// **'blocked'**
  String get g21Blocked;

  /// No description provided for @g21ClueNumber.
  ///
  /// In en, this message translates to:
  /// **'clue {number}'**
  String g21ClueNumber(Object number);

  /// No description provided for @g21Wrong.
  ///
  /// In en, this message translates to:
  /// **'wrong'**
  String get g21Wrong;

  /// No description provided for @g21Key.
  ///
  /// In en, this message translates to:
  /// **'Key {letter}'**
  String g21Key(Object letter);

  /// No description provided for @settingsRate.
  ///
  /// In en, this message translates to:
  /// **'Rate Gamez'**
  String get settingsRate;

  /// No description provided for @settingsRateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Leave a rating or a review in the store.'**
  String get settingsRateSubtitle;

  /// No description provided for @storeCouldNotOpen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the store page right now.'**
  String get storeCouldNotOpen;

  /// No description provided for @updateTitle.
  ///
  /// In en, this message translates to:
  /// **'Update available'**
  String get updateTitle;

  /// No description provided for @updateBody.
  ///
  /// In en, this message translates to:
  /// **'A new version of Gamez is out. Your scores and progress stay as they are.'**
  String get updateBody;

  /// No description provided for @updateNow.
  ///
  /// In en, this message translates to:
  /// **'Update now'**
  String get updateNow;

  /// No description provided for @updateLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get updateLater;

  /// No description provided for @updateRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Update required'**
  String get updateRequiredTitle;

  /// No description provided for @updateRequiredBody.
  ///
  /// In en, this message translates to:
  /// **'This version of Gamez is no longer supported. Update it to keep playing. Your scores and progress stay as they are.'**
  String get updateRequiredBody;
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
    'af',
    'am',
    'ar',
    'be',
    'bg',
    'bn',
    'ca',
    'cs',
    'da',
    'de',
    'el',
    'en',
    'es',
    'et',
    'eu',
    'fa',
    'fi',
    'fil',
    'fr',
    'gl',
    'gu',
    'he',
    'hi',
    'hr',
    'hu',
    'hy',
    'id',
    'is',
    'it',
    'ja',
    'ka',
    'kk',
    'km',
    'kn',
    'ko',
    'ky',
    'lo',
    'lt',
    'lv',
    'mk',
    'ml',
    'mn',
    'mr',
    'ms',
    'my',
    'ne',
    'nl',
    'no',
    'pa',
    'pl',
    'pt',
    'rm',
    'ro',
    'ru',
    'si',
    'sk',
    'sl',
    'sq',
    'sr',
    'sv',
    'sw',
    'ta',
    'te',
    'th',
    'tr',
    'uk',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'af':
      return AppLocalizationsAf();
    case 'am':
      return AppLocalizationsAm();
    case 'ar':
      return AppLocalizationsAr();
    case 'be':
      return AppLocalizationsBe();
    case 'bg':
      return AppLocalizationsBg();
    case 'bn':
      return AppLocalizationsBn();
    case 'ca':
      return AppLocalizationsCa();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'et':
      return AppLocalizationsEt();
    case 'eu':
      return AppLocalizationsEu();
    case 'fa':
      return AppLocalizationsFa();
    case 'fi':
      return AppLocalizationsFi();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'gl':
      return AppLocalizationsGl();
    case 'gu':
      return AppLocalizationsGu();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'hy':
      return AppLocalizationsHy();
    case 'id':
      return AppLocalizationsId();
    case 'is':
      return AppLocalizationsIs();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ka':
      return AppLocalizationsKa();
    case 'kk':
      return AppLocalizationsKk();
    case 'km':
      return AppLocalizationsKm();
    case 'kn':
      return AppLocalizationsKn();
    case 'ko':
      return AppLocalizationsKo();
    case 'ky':
      return AppLocalizationsKy();
    case 'lo':
      return AppLocalizationsLo();
    case 'lt':
      return AppLocalizationsLt();
    case 'lv':
      return AppLocalizationsLv();
    case 'mk':
      return AppLocalizationsMk();
    case 'ml':
      return AppLocalizationsMl();
    case 'mn':
      return AppLocalizationsMn();
    case 'mr':
      return AppLocalizationsMr();
    case 'ms':
      return AppLocalizationsMs();
    case 'my':
      return AppLocalizationsMy();
    case 'ne':
      return AppLocalizationsNe();
    case 'nl':
      return AppLocalizationsNl();
    case 'no':
      return AppLocalizationsNo();
    case 'pa':
      return AppLocalizationsPa();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'rm':
      return AppLocalizationsRm();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'si':
      return AppLocalizationsSi();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'sq':
      return AppLocalizationsSq();
    case 'sr':
      return AppLocalizationsSr();
    case 'sv':
      return AppLocalizationsSv();
    case 'sw':
      return AppLocalizationsSw();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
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
