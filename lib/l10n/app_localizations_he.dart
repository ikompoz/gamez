// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline => '100 משחקי היגיון. בחרו אחד ושברו את השיא!';

  @override
  String get homeSearchHint => 'חיפוש משחקים…';

  @override
  String get homeNoResults => 'לא נמצאו משחקים.';

  @override
  String get homeCategoryAll => 'הכל';

  @override
  String get settingsTitle => 'הגדרות';

  @override
  String get settingsSectionLook => 'מראה';

  @override
  String get settingsColors => 'צבעים';

  @override
  String get paletteNamePow => 'פאו';

  @override
  String get paletteNameJungle => 'ג׳ונגל';

  @override
  String get paletteNamePopArt => 'פופ ארט';

  @override
  String get settingsTheme => 'ערכה';

  @override
  String get settingsThemeLight => 'בהיר';

  @override
  String get settingsThemeDark => 'כהה';

  @override
  String get settingsThemeSystem => 'מערכת';

  @override
  String get settingsTextSize => 'גודל טקסט';

  @override
  String get settingsTextSizeStandard => 'רגיל';

  @override
  String get settingsTextSizeLarge => 'גדול';

  @override
  String get settingsTextSizeLarger => 'גדול יותר';

  @override
  String get settingsLanguage => 'שפה';

  @override
  String get settingsLanguageDevice => 'שפת המכשיר';

  @override
  String get settingsSectionSound => 'צליל ורטט';

  @override
  String get settingsSounds => 'צלילים';

  @override
  String get settingsSoundsSubtitle =>
      'אפקטים קוליים בסגנון קומיקס למהלכים, לניצחונות ולטעויות.';

  @override
  String get settingsVibration => 'רטט';

  @override
  String get settingsVibrationSubtitle => 'רטט קל במהלכים, בניצחונות ובטעויות.';

  @override
  String get settingsMotion => 'תנועה';

  @override
  String get settingsMotionOff =>
      'האנימציות כבויות, בהתאם להגדרת הפחתת התנועה במכשיר.';

  @override
  String get settingsMotionOn =>
      'יש אנימציות במשחקים. כדי לכבות אותן, הפעילו את הפחתת התנועה בהגדרות המכשיר.';

  @override
  String get settingsSectionSupport => 'תמיכה ומידע';

  @override
  String get settingsAbout => 'אודות';

  @override
  String get settingsLicenses => 'רישיונות';

  @override
  String get settingsAboutBlurb => '100 משחקי היגיון, בסגנון חוברת קומיקס.';

  @override
  String get feedbackProblemTitle => 'דיווח על בעיה';

  @override
  String get feedbackIdeaTitle => 'הצעת תכונה';

  @override
  String get feedbackOtherTitle => 'שליחת משוב';

  @override
  String get feedbackProblemSubtitle => 'משהו מקולקל, שגוי או מבלבל';

  @override
  String get feedbackIdeaSubtitle => 'רעיון שיהפוך את Gamez למהנה יותר';

  @override
  String get feedbackOtherSubtitle => 'כל דבר אחר שתרצו שנדע';

  @override
  String get feedbackProblemChip => 'בעיה';

  @override
  String get feedbackIdeaChip => 'רעיון';

  @override
  String get feedbackOtherChip => 'משוב';

  @override
  String get feedbackCouldNotOpen =>
      'לא הצלחנו לפתוח את האתר. העתיקו את ההודעה והדביקו אותה בכתובת ikompoz.com/contact.';

  @override
  String get feedbackCopiedPasteIt =>
      'הועתק. הדביקו בכתובת ikompoz.com/contact.';

  @override
  String get feedbackCopyMessage => 'העתקת ההודעה';

  @override
  String get feedbackContinue => 'להמשיך ב־ikompoz.com';

  @override
  String get feedbackProblemIntro =>
      'ספרו לנו מה השתבש. אנחנו קוראים כל דיווח, ותיאור ברור עוזר לתקן מהר יותר.';

  @override
  String get feedbackIdeaIntro =>
      'מה ישפר את Gamez בשבילכם? אנחנו קוראים כל רעיון, בין אם זה משחק חדש, שלב חדש או שינוי קטן.';

  @override
  String get feedbackOtherIntro =>
      'משהו שאהבתם, משהו שלא, משהו שהייתם רוצים אחרת. אנחנו קוראים כל הודעה.';

  @override
  String get feedbackProblemHint =>
      'באיזה משחק שיחקתם, מה קרה ומה ציפיתם שיקרה?';

  @override
  String get feedbackIdeaHint =>
      'במה הייתם רוצים לשחק או מה לעשות שעדיין אי אפשר?';

  @override
  String get feedbackOtherHint => 'ההודעה שלכם';

  @override
  String feedbackMinLength(int count) {
    return 'יש לכתוב לפחות $count תווים.';
  }

  @override
  String get feedbackPrivacyNote =>
      'ההודעה תיפתח באתר שלנו, ושם תוסיפו שם ואימייל כדי שנוכל לענות. נא לא לכלול פרטים אישיים בהודעה עצמה.';

  @override
  String get feedbackIncludeDetails => 'לצרף פרטים טכניים';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'עוזר לנו למצוא את הסיבה מהר יותר. אין בהם שום דבר שמזהה אתכם.';

  @override
  String get feedbackHideDetails => 'הסתרת פרטים';

  @override
  String get feedbackSeeDetails => 'מה בדיוק נשלח?';

  @override
  String get feedbackProblemThanks =>
      'הדיווח מולא באתר שלנו. הוסיפו שם ואימייל ולחצו על שליחה. אנחנו קוראים כל דיווח ומתקנים מה שאפשר, מהר ככל שנוכל.';

  @override
  String get feedbackIdeaThanks =>
      'הרעיון מולא באתר שלנו. הוסיפו שם ואימייל ולחצו על שליחה. כל הצעה נקראת ונשקלת כשאנחנו מתכננים מה לבנות הלאה.';

  @override
  String get feedbackOtherThanks =>
      'ההודעה מולאה באתר שלנו. הוסיפו שם ואימייל ולחצו על שליחה — אנחנו קוראים כל הודעה.';

  @override
  String get feedbackAlmostThere => 'כמעט סיימנו';

  @override
  String get feedbackYourReference => 'מספר הפנייה';

  @override
  String get feedbackReferenceNote =>
      'הוא מופיע בנושא. ציינו אותו אם תכתבו לנו על ההודעה הזו.';

  @override
  String get commonCopy => 'העתקה';

  @override
  String get commonCopied => 'הועתק';

  @override
  String get commonDone => 'סיום';

  @override
  String get commonCancel => 'ביטול';

  @override
  String get commonNewGame => 'משחק חדש';

  @override
  String get gameRestartTitle => 'להתחיל משחק חדש?';

  @override
  String get gameRestartBody => 'ההתקדמות הנוכחית תאבד.';

  @override
  String get gameHowToPlay => 'איך משחקים';

  @override
  String get gameNewGameTooltip => 'משחק חדש';

  @override
  String get gameNewPersonalBest => 'שיא אישי חדש!';

  @override
  String get howToPlayObjective => 'מטרה';

  @override
  String get howToPlayTips => 'טיפים';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'סודוקו';

  @override
  String get game03Name => 'שולה מוקשים';

  @override
  String get game04Name => 'נחש';

  @override
  String get game05Name => 'בלוקים נופלים';

  @override
  String get game06Name => 'פאזל 15';

  @override
  String get game07Name => 'ארבע בשורה';

  @override
  String get game08Name => 'שחור ופתור';

  @override
  String get game09Name => 'ניחוש מילה';

  @override
  String get game10Name => 'כיבוי אורות';

  @override
  String get game11Name => 'פיצוח הקוד';

  @override
  String get game12Name => 'הצפת צבעים';

  @override
  String get game13Name => 'זרימת צבעים';

  @override
  String get game14Name => 'סוקובן';

  @override
  String get game15Name => 'צינורות';

  @override
  String get game16Name => 'הד צבעים';

  @override
  String get game17Name => 'משחק הזיכרון';

  @override
  String get game18Name => 'קרב ימי';

  @override
  String get game19Name => 'איש תלוי';

  @override
  String get game20Name => 'תפזורת';

  @override
  String get game21Name => 'תשבץ מיני';

  @override
  String get game22Name => 'פאזל 8';

  @override
  String get game23Name => 'קאקורו';

  @override
  String get game24Name => 'היטורי';

  @override
  String get game25Name => 'נוריקאבה';

  @override
  String get game26Name => 'סליתרלינק';

  @override
  String get game27Name => 'אקארי';

  @override
  String get game28Name => 'אוהלים';

  @override
  String get game29Name => 'פרוסות שחור ופתור';

  @override
  String get game30Name => 'כלובי חשבון';

  @override
  String get game31Name => 'חשבון אותיות';

  @override
  String get game32Name => 'ריבוע קסם';

  @override
  String get game33Name => 'שערים לוגיים';

  @override
  String get game34Name => 'נים';

  @override
  String get game35Name => 'נקודות וריבועים';

  @override
  String get game36Name => 'איקס עיגול';

  @override
  String get game37Name => 'גומוקו';

  @override
  String get game38Name => 'רברסי';

  @override
  String get game39Name => 'חידות שחמט';

  @override
  String get game40Name => 'דמקה';

  @override
  String get game41Name => 'מהג׳ונג סוליטר';

  @override
  String get game42Name => 'סוליטר קלונדייק';

  @override
  String get game43Name => 'פריסל';

  @override
  String get game44Name => 'ספיידר סוליטר';

  @override
  String get game45Name => 'מנקלה';

  @override
  String get game46Name => 'מגדלי האנוי';

  @override
  String get game47Name => 'מבוך';

  @override
  String get game48Name => 'הדרך הקצרה';

  @override
  String get game49Name => 'גשרים';

  @override
  String get game50Name => 'חידה בינארית';

  @override
  String get game51Name => 'חידת איינשטיין';

  @override
  String get game52Name => 'קרב כוכבים';

  @override
  String get game53Name => 'מדחומים';

  @override
  String get game54Name => 'בינאירו';

  @override
  String get game55Name => 'גורדי שחקים';

  @override
  String get game56Name => 'פוטושיקי';

  @override
  String get game57Name => 'הידאטו';

  @override
  String get game58Name => 'נומבריקס';

  @override
  String get game59Name => 'קלקודוקו';

  @override
  String get game60Name => 'סוגורו';

  @override
  String get game61Name => 'גלקסיות';

  @override
  String get game62Name => 'יין־יאנג';

  @override
  String get game63Name => 'דומינוזה';

  @override
  String get game64Name => 'מאסיו';

  @override
  String get game65Name => 'נחל';

  @override
  String get game66Name => 'מוצ׳יקורו';

  @override
  String get game67Name => 'שאקאשאקה';

  @override
  String get game68Name => 'פאזל בלוקים';

  @override
  String get game69Name => 'טנגרם';

  @override
  String get game70Name => 'פנטומינו';

  @override
  String get game71Name => 'מיון צבעים';

  @override
  String get game72Name => 'מיון מים';

  @override
  String get game73Name => 'מיון כדורים';

  @override
  String get game74Name => 'סוליטר יתדות';

  @override
  String get game75Name => 'יתדות ביהלום';

  @override
  String get game76Name => 'פקק תנועה';

  @override
  String get game77Name => 'בריחת הבלוק';

  @override
  String get game78Name => 'כאוס בחניון';

  @override
  String get game79Name => 'פאזל היגיון';

  @override
  String get game80Name => 'מבוך מראות';

  @override
  String get game81Name => 'קופסת לייזר';

  @override
  String get game82Name => 'תשבץ מספרים';

  @override
  String get game83Name => 'סודוקו ג׳יגסו';

  @override
  String get game84Name => 'סודוקו חצים';

  @override
  String get game85Name => 'סודוקו קילר';

  @override
  String get game86Name => 'N מלכות';

  @override
  String get game87Name => 'מסע הפרש';

  @override
  String get game88Name => 'צביעת מפה';

  @override
  String get game89Name => 'מסלול אוילר';

  @override
  String get game90Name => 'שלישיות';

  @override
  String get game91Name => 'משחק 24';

  @override
  String get game92Name => 'מספר יעד';

  @override
  String get game93Name => 'ניחוש סדרה';

  @override
  String get game94Name => 'יוצא דופן';

  @override
  String get game95Name => 'נעילת תבנית';

  @override
  String get game96Name => 'סיבוב מנטלי';

  @override
  String get game97Name => 'אתגר סטרופ';

  @override
  String get game98Name => 'זמן תגובה';

  @override
  String get game99Name => 'פענוח צופן';

  @override
  String get game100Name => 'מבוך החלקה';

  @override
  String get categoryArcade => 'ארקייד';

  @override
  String get categoryCard => 'קלפים';

  @override
  String get categoryChess => 'שחמט';

  @override
  String get categoryCognitive => 'קוגניציה';

  @override
  String get categoryDeduction => 'הסקה';

  @override
  String get categoryFitting => 'התאמה';

  @override
  String get categoryGraph => 'גרפים';

  @override
  String get categoryJumping => 'קפיצות';

  @override
  String get categoryLogic => 'לוגיקה';

  @override
  String get categoryMatching => 'זוגות';

  @override
  String get categoryMath => 'חשבון';

  @override
  String get categoryMemory => 'זיכרון';

  @override
  String get categoryNavigation => 'ניווט';

  @override
  String get categoryNumber => 'מספרים';

  @override
  String get categoryOptics => 'אופטיקה';

  @override
  String get categoryPath => 'נתיבים';

  @override
  String get categoryPattern => 'תבניות';

  @override
  String get categoryPuzzle => 'חידות';

  @override
  String get categoryRotation => 'סיבוב';

  @override
  String get categorySliding => 'הזזה';

  @override
  String get categorySorting => 'מיון';

  @override
  String get categorySpatial => 'מרחבי';

  @override
  String get categoryStrategy => 'אסטרטגיה';

  @override
  String get categoryToggle => 'מתגים';

  @override
  String get categoryTwoPlayer => 'שני שחקנים';

  @override
  String get categoryWord => 'מילים';

  @override
  String get game01Description => 'מזגו אריחים עד 2048.';

  @override
  String get game02Description => 'מלאו 1–9 בלי חזרות בשורה, בעמודה או בריבוע.';

  @override
  String get game03Description => 'חשפו משבצות וסמנו מוקשים בדגל.';

  @override
  String get game04Description => 'אכלו, גדלו והימנעו מעצמכם.';

  @override
  String get game05Description => 'ערמו צורות נופלות ונקו שורות.';

  @override
  String get game06Description => 'סדרו את האריחים 1–15 לפי הסדר.';

  @override
  String get game07Description => 'הפילו דיסקיות וחברו 4 בשורה.';

  @override
  String get game08Description => 'מלאו משבצות לפי רמזי הרצפים.';

  @override
  String get game09Description => 'נחשו מילה בת 5 אותיות ב־6 ניסיונות.';

  @override
  String get game10Description => 'הפכו אורות עד שכולם כבויים.';

  @override
  String get game11Description => 'נחשו את קוד 4 הצבעים הסודי.';

  @override
  String get game12Description => 'כבשו את כל הלוח בבחירת צבעים.';

  @override
  String get game13Description => 'חברו נקודות זהות בצבע ומלאו את כל המשבצות.';

  @override
  String get game14Description => 'דחפו ארגזים אל משבצות היעד.';

  @override
  String get game15Description => 'סובבו צינורות וחברו מהמקור לניקוז.';

  @override
  String get game16Description => 'חזרו על רצף צבעים שהולך ומתארך.';

  @override
  String get game17Description => 'הפכו קלפים ומצאו זוגות תואמים.';

  @override
  String get game18Description => 'הטביעו את צי האויב.';

  @override
  String get game19Description => 'נחשו את המילה לפני שהאיש נתלה.';

  @override
  String get game20Description => 'מצאו מילים מוסתרות ברשת אותיות.';

  @override
  String get game21Description => 'פתרו תשבץ בגודל 5×5.';

  @override
  String get game22Description => 'הזיזו 8 אריחים לפי הסדר.';

  @override
  String get game23Description => 'מלאו ספרות כך שהרצפים יסתכמו ברמזים.';

  @override
  String get game24Description => 'השחירו משבצות כדי לבטל מספרים כפולים.';

  @override
  String get game25Description => 'חלקו את הרשת לאיים ולים.';

  @override
  String get game26Description => 'ציירו לולאה סגורה אחת לפי המספרים.';

  @override
  String get game27Description => 'הציבו נורות שיאירו כל משבצת לבנה.';

  @override
  String get game28Description => 'הציבו אוהלים ליד עצים בלי שיגעו זה בזה.';

  @override
  String get game29Description => 'שחזרו צורה מ־3 חידות פסים.';

  @override
  String get game30Description => 'מלאו את הרשת לפי החשבון בכלובים.';

  @override
  String get game31Description => 'פענחו חידות שבהן אותיות מחליפות ספרות.';

  @override
  String get game32Description => 'סדרו מספרים כך שכל השורות יסתכמו שווה.';

  @override
  String get game33Description => 'עקבו אחרי ביטים בשערי AND/OR/NOT.';

  @override
  String get game34Description => 'הוציאו חפצים בתבונה כדי לנצח.';

  @override
  String get game35Description => 'סגרו ריבועים וצברו נקודות.';

  @override
  String get game36Description => 'השיגו שלושה בשורה.';

  @override
  String get game37Description => 'הראשון לחבר 5 בשורה בלוח 15×15.';

  @override
  String get game38Description => 'הפכו דיסקיות של היריב ושלטו בלוח.';

  @override
  String get game39Description => 'פתרו חידות מט במהלך 1 ובמהלכים 2.';

  @override
  String get game40Description => 'לכדו את כל כלי היריב.';

  @override
  String get game41Description => 'הסירו זוגות אריחים פנויים תואמים.';

  @override
  String get game42Description => 'בנו ארבע ערימות יעד מאס עד מלך.';

  @override
  String get game43Description => 'נקו את כל הקלפים עם ארבעה תאים פנויים.';

  @override
  String get game44Description => 'בנו והסירו רצפים שלמים באותה צורה.';

  @override
  String get game45Description => 'זרעו אבנים ומלאו את המאגר.';

  @override
  String get game46Description => 'העבירו את ערימת הדיסקיות למוט אחר.';

  @override
  String get game47Description => 'נווטו במבוך שנוצר אקראית.';

  @override
  String get game48Description => 'צפו ב־BFS ו־A* מוצאים את הדרך הקצרה.';

  @override
  String get game49Description => 'חברו איים במספר הגשרים הנכון.';

  @override
  String get game50Description => 'מלאו 0 ו־1 באיזון וללא כפילויות.';

  @override
  String get game51Description => 'הסיקו מהרמזים למי יש דג.';

  @override
  String get game52Description => 'הציבו 2 כוכבים בכל שורה, עמודה ואזור.';

  @override
  String get game53Description => 'מלאו מדחומים לפי ספירת השורות והעמודות.';

  @override
  String get game54Description => 'חידה בינארית 6×6 עם כללי איזון.';

  @override
  String get game55Description => 'מלאו גבהים לפי רמזי הנראות בקצוות.';

  @override
  String get game56Description => 'מלאו ספרות לפי סימני אי־שוויון.';

  @override
  String get game57Description => 'הציבו מספרים עוקבים, גם באלכסון.';

  @override
  String get game58Description => 'הציבו מספרים עוקבים בסמיכות ישרה.';

  @override
  String get game59Description => 'חשבון בכלובים בלי ספרות חוזרות.';

  @override
  String get game60Description => 'מלאו אזורים 1–N בלי שכנים זהים.';

  @override
  String get game61Description => 'צרו אזורים סימטריים סביב נקודות.';

  @override
  String get game62Description => 'צבעו בשחור ולבן; כל צבע נשאר מחובר.';

  @override
  String get game63Description => 'מצאו את פיזור הדומינו ברשת מספרים.';

  @override
  String get game64Description => 'ציירו לולאה לפי עיגולים לבנים ושחורים.';

  @override
  String get game65Description => 'השחירו משבצות כך שהמים יזרמו, לפי פינות.';

  @override
  String get game66Description => 'השחירו מלבנים שכל אחד מכיל מספר אחד.';

  @override
  String get game67Description => 'הציבו משולשים שיוצרים מלבנים לבנים.';

  @override
  String get game68Description => 'גררו בלוקים ומלאו שורות בלוח 10×10.';

  @override
  String get game69Description => 'סדרו 7 חלקים כדי למלא צללית.';

  @override
  String get game70Description => 'ארזו 12 פנטומינו לתוך מלבן.';

  @override
  String get game71Description => 'מזגו נוזלים ומיינו כל מבחנה לפי צבע.';

  @override
  String get game72Description => 'מיינו מבחנות של 4 שכבות צבעוניות.';

  @override
  String get game73Description => 'הזיזו כדורים ומיינו כל מבחנה לפי צבע.';

  @override
  String get game74Description => 'דלגו ביתדות עד שתישאר אחת במרכז.';

  @override
  String get game75Description => 'סוליטר יתדות בלוח בצורת יהלום.';

  @override
  String get game76Description => 'הזיזו מכוניות ושחררו את המכונית האדומה.';

  @override
  String get game77Description => 'הזיזו בלוקים ופנו את חלק היציאה.';

  @override
  String get game78Description => 'הוציאו מכוניות מהחניון.';

  @override
  String get game79Description => 'סובבו חלקים עד שכל הצלעות תואמות.';

  @override
  String get game80Description => 'הציבו מראות וכוונו לייזר למטרות.';

  @override
  String get game81Description => 'הסיקו היכן המראות לפי קרני הלייזר.';

  @override
  String get game82Description => 'מחקו מספרים בלי כפילויות ובסכומי יעד.';

  @override
  String get game83Description => 'סודוקו עם אזורים בצורות לא סדירות.';

  @override
  String get game84Description => 'ספרות החץ מסתכמות לעיגול שלו.';

  @override
  String get game85Description => 'סודוקו עם אילוצי סכום בכלובים.';

  @override
  String get game86Description => 'הציבו N מלכות בלי שיאיימו זו על זו.';

  @override
  String get game87Description => 'בקרו בכל משבצת פעם אחת עם פרש.';

  @override
  String get game88Description => 'צבעו מפה ב־4 צבעים בלי שכנים זהים.';

  @override
  String get game89Description => 'עברו על כל הקווים פעם אחת בלי להרים את העט.';

  @override
  String get game90Description => 'מצאו 3 קלפים שכל תכונה בהם זהה או שונה.';

  @override
  String get game91Description => 'הגיעו ל־24 בעזרת 4 מספרים וחשבון.';

  @override
  String get game92Description => 'שלבו 6 מספרים אל יעד תלת־ספרתי.';

  @override
  String get game93Description => 'נחשו את האיבר הבא בסדרה.';

  @override
  String get game94Description => 'הקישו על הפריט שלא שייך.';

  @override
  String get game95Description => 'זכרו תבנית נקודות ושחזרו אותה.';

  @override
  String get game96Description => 'זהו את הצורה שסובבה נכון.';

  @override
  String get game97Description => 'הקישו על צבע הגופן, לא על המילה.';

  @override
  String get game98Description => 'הקישו על ההבזק מהר ככל האפשר.';

  @override
  String get game99Description => 'פענחו משפטים בצופן החלפה.';

  @override
  String get game100Description => 'גלגלו כדור במבוך בהחלקה.';

  @override
  String get commonScore => 'ניקוד';

  @override
  String get commonBest => 'שיא';

  @override
  String get commonKeepPlaying => 'להמשיך לשחק';

  @override
  String get commonNoMovesLeft => 'לא נשארו מהלכים';

  @override
  String commonFinalScore(Object score) {
    return 'ניקוד סופי: $score';
  }

  @override
  String get commonBoardSize => 'גודל הלוח';

  @override
  String get commonDifficulty => 'רמת קושי';

  @override
  String get commonEasy => 'קל';

  @override
  String get commonMedium => 'בינוני';

  @override
  String get commonHard => 'קשה';

  @override
  String get commonTime => 'זמן';

  @override
  String get commonMoves => 'מהלכים';

  @override
  String get commonLevel => 'שלב';

  @override
  String get commonPause => 'השהיה';

  @override
  String get commonPlay => 'שחקו';

  @override
  String get commonStart => 'התחלה';

  @override
  String get commonGameOver => 'המשחק נגמר';

  @override
  String get commonYouWin => 'ניצחתם!';

  @override
  String get commonDrawBoardFull => 'תיקו — הלוח מלא';

  @override
  String commonCellAt(Object row, Object col) {
    return 'שורה $row, עמודה $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'ריק';

  @override
  String commonSolvedInTime(Object time) {
    return 'נפתר! זמן: $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נפתר ב־$count מהלכים',
      two: 'נפתר בשני מהלכים',
      one: 'נפתר במהלך אחד',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'הצגת רמז';

  @override
  String get commonRetryPuzzle => 'לנסות שוב את החידה';

  @override
  String get commonErase => 'מחיקה';

  @override
  String get commonDelete => 'מחיקה';

  @override
  String get commonYou => 'אתם';

  @override
  String get commonAi => 'AI';

  @override
  String get commonAiDifficulty => 'רמת המחשב';

  @override
  String get commonAiThinking => 'המחשב חושב…';

  @override
  String get commonTapNewGame => 'הקישו על משחק חדש כדי לשחק שוב.';

  @override
  String get commonMistakes => 'טעויות';

  @override
  String get commonSolved => 'נפתר';

  @override
  String get commonStreak => 'רצף';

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
    return '$size×$size — קל יותר';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — קשה יותר';
  }

  @override
  String get g01Objective => 'מזגו אריחים כדי ליצור אריח בשווי 2048.';

  @override
  String get g01Rule1 =>
      'החליקו (או השתמשו במקשי החצים) כדי להזיז את כל האריחים לכיוון אחד.';

  @override
  String get g01Rule2 => 'שני אריחים עם אותו מספר מתמזגים לאחד בשווי כפול.';

  @override
  String get g01Rule3 => 'אחרי כל מהלך שמשנה את הלוח מופיע 2 או 4 חדש.';

  @override
  String get g01Rule4 => 'המשחק נגמר כשהלוח מלא ואין עוד מיזוגים אפשריים.';

  @override
  String get g01Tip1 => 'שמרו את האריח הגדול ביותר בפינה ובנו שורה לכיוונו.';

  @override
  String get g01Tip2 =>
      'הימנעו מהחלקה לכיוון שיזיז את האריח הגדול ביותר ממקומו.';

  @override
  String g01Reached(Object tile) {
    return 'הגעתם אל $tile!';
  }

  @override
  String get g01KeepGoing => 'המשיכו כדי להגדיל את הניקוד.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size עד $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size עד $target — קשה יותר';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size עד $target — מרווח יותר';
  }

  @override
  String get g01Footer => 'החליקו כדי להזיז את האריחים.';

  @override
  String get g02Objective =>
      'מלאו כל משבצת ריקה כך שכל שורה, עמודה וריבוע 3×3 יכילו את הספרות 1 עד 9 פעם אחת בדיוק.';

  @override
  String get g02Rule1 =>
      'הקישו על משבצת כדי לבחור אותה, ואז הקישו על ספרה כדי למלא אותה.';

  @override
  String get g02Rule2 =>
      'הקישו שוב על אותה ספרה — או על מקש המחיקה — כדי לנקות משבצת.';

  @override
  String get g02Rule3 => 'המספרים ההתחלתיים מוצגים בהדגשה ואי אפשר לשנות אותם.';

  @override
  String get g02Rule4 => 'ספרות כפולות מודגשות כדי שקל יהיה לזהות טעויות.';

  @override
  String get g02Tip1 =>
      'חפשו שורות, עמודות או ריבועים שכבר יש בהם שמונה ספרות.';

  @override
  String get g02Tip2 => 'נתקעתם? השתמשו ברמז — הוא ממלא משבצת אחת נכון.';

  @override
  String get g02RevealCell => 'חשיפת משבצת אחת';

  @override
  String g02CellsLeft(Object count) {
    return 'נותרו $count';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'השתמשתם ב־$count רמזים — פתרו בלי רמזים כדי לקבוע שיא.',
      two: 'השתמשתם בשני רמזים — פתרו בלי רמזים כדי לקבוע שיא.',
      one: 'השתמשתם ברמז אחד — פתרו בלי רמזים כדי לקבוע שיא.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => 'חשפו את כל המשבצות שאין בהן מוקש.';

  @override
  String get g03Rule1 =>
      'הקישו על משבצת כדי לחשוף אותה. ההקשה הראשונה תמיד בטוחה.';

  @override
  String get g03Rule2 => 'מספר מראה כמה מוקשים נוגעים במשבצת.';

  @override
  String get g03Rule3 => 'לחיצה ארוכה על משבצת מסמנת בדגל מוקש חשוד.';

  @override
  String get g03Rule4 =>
      'הקישו על מספר חשוף שכל המוקשים שלו מסומנים כדי לנקות את השאר.';

  @override
  String get g03Rule5 => 'חשפתם מוקש והסיבוב נגמר.';

  @override
  String get g03Tip1 => 'התחילו באמצע — ההקשה הראשונה תמיד פותחת אזור שלם.';

  @override
  String get g03Tip2 => 'אם המספר 1 נוגע רק במשבצת מוסתרת אחת, יש בה מוקש.';

  @override
  String g03ClearedIn(Object time) {
    return 'הלוח נוקה! זמן: $time';
  }

  @override
  String get g03HitMine => 'עליתם על מוקש';

  @override
  String get g03MinesShown => 'המוקשים שנותרו מוצגים באדום.';

  @override
  String get g03Mines => 'מוקשים';

  @override
  String get g03Reveal => 'חשיפה';

  @override
  String get g03Flag => 'דגל';

  @override
  String get g03Flagged => 'מסומן בדגל';

  @override
  String get g03Hidden => 'מוסתר';

  @override
  String get g03Mine => 'מוקש';

  @override
  String get g04Objective => 'אכלו כמה שיותר אוכל בלי להתנגש.';

  @override
  String get g04Rule1 => 'החליקו, או השתמשו במקשי החצים, כדי לכוון את הנחש.';

  @override
  String get g04Rule2 => 'כל פיסת אוכל מזכה ב־10 נקודות ומאריכה את הנחש.';

  @override
  String get g04Rule3 => 'הנחש מאיץ ככל שהוא גדל.';

  @override
  String get g04Rule4 => 'פגיעה בקיר או בגוף שלכם מסיימת את הריצה.';

  @override
  String get g04Tip1 => 'אפשר לעקוב בבטחה אחרי הזנב — הוא זז מהדרך.';

  @override
  String get g04Tip2 => 'בהתחלה הישארו ליד הקצוות והשאירו את המרכז פנוי.';

  @override
  String get g04Perfect => 'ריצה מושלמת — מילאתם את הלוח!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'אורך $length · ניקוד $score';
  }

  @override
  String get g04Length => 'אורך';

  @override
  String get g04FooterRunning => 'החליקו כדי לנווט.';

  @override
  String get g04FooterIdle => 'החליקו או הקישו על שחקו כדי להתחיל.';

  @override
  String get g05Objective => 'נקו כמה שיותר שורות לפני שהערימה מגיעה לראש.';

  @override
  String get g05Rule1 =>
      'החליקו שמאלה או ימינה כדי להזיז את החלק הנופל; הקישו כדי לסובב אותו.';

  @override
  String get g05Rule2 => 'החליקו למטה כדי להפיל את החלק מיד.';

  @override
  String get g05Rule3 => 'מלאו שורה שלמה כדי לנקות אותה ולקבל ניקוד.';

  @override
  String get g05Rule4 => 'ניקוי כמה שורות בבת אחת שווה הרבה יותר.';

  @override
  String get g05Rule5 => 'כל עשר שורות עולים שלב והחלקים נופלים מהר יותר.';

  @override
  String get g05Tip1 => 'קו המתאר החלש מראה היכן החלק ינחת.';

  @override
  String get g05Tip2 => 'שמרו בצד חלק שעדיין אין לו מקום והחזירו אותו אחר כך.';

  @override
  String get g05Tip3 =>
      'השאירו עמודה אחת פנויה לחלק ארוך כדי לנקות ארבע שורות בבת אחת.';

  @override
  String get g05Lines => 'שורות';

  @override
  String get g05ToppedOut => 'הערימה הגיעה לראש';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return 'שורות: $lines · שלב: $level';
  }

  @override
  String get g05FieldRunning =>
      'שדה המשחק. הקישו לסיבוב; החליקו להזזה או להפלה.';

  @override
  String get g05FieldIdle => 'שדה המשחק. הקישו להתחלה.';

  @override
  String get g05Hold => 'שמירה';

  @override
  String get g05Next => 'הבא';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: ריק';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: חלק $piece';
  }

  @override
  String get g05MoveLeft => 'הזזה שמאלה';

  @override
  String get g05Rotate => 'סיבוב';

  @override
  String get g05HardDrop => 'הפלה מיידית';

  @override
  String get g05MoveRight => 'הזזה ימינה';

  @override
  String get g06Objective =>
      'הזיזו את האריחים עד שיסודרו מ־1 עד 15, כשהרווח אחרון.';

  @override
  String get g06Rule1 => 'הקישו על אריח באותה שורה או עמודה של המקום הריק.';

  @override
  String get g06Rule2 => 'כל השורה או העמודה שבין האריח לרווח זזה בבת אחת.';

  @override
  String get g06Rule3 => 'אריחים שכבר במקומם מודגשים.';

  @override
  String get g06Tip1 =>
      'פתרו קודם את השורה העליונה, אחר כך את העמודה השמאלית, והתקדמו פנימה.';

  @override
  String get g06Tip2 => 'כל לוח שמחולק ניתן לפתרון.';

  @override
  String get g06Placed => 'במקומם';

  @override
  String get g06Footer => 'הקישו על אריח מוגבה כדי להזיז אותו.';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return 'אריח $value, שורה $row, עמודה $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return 'אריח $value, שורה $row, עמודה $col, אפשר להזיז';
  }

  @override
  String get g07Objective => 'סדרו ארבע דיסקיות שלכם בשורה לפני המחשב.';

  @override
  String get g07Rule1 => 'הקישו על עמודה כדי להפיל לתוכה דיסקית.';

  @override
  String get g07Rule2 => 'הדיסקיות נערמות מלמטה למעלה.';

  @override
  String get g07Rule3 => 'ארבע בשורה מנצחות — לרוחב, לאורך או באלכסון.';

  @override
  String get g07Rule4 => 'אם הלוח מתמלא בלי רצף כזה, זה תיקו.';

  @override
  String get g07Tip1 => 'העמודה האמצעית משתתפת בהכי הרבה רצפים מנצחים.';

  @override
  String get g07Tip2 => 'חפשו מהלך שיוצר שני איומים בבת אחת.';

  @override
  String get g07FourInRow => 'ארבע בשורה.';

  @override
  String get g07AiWins => 'המחשב ניצח';

  @override
  String get g07TryCentre => 'בפעם הבאה נסו את העמודה האמצעית.';

  @override
  String get g07YourTurn => 'תורכם — הקישו על עמודה כדי להפיל דיסקית.';

  @override
  String g07ColumnDrop(Object col) {
    return 'עמודה $col, הקישו להפלה';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'עמודה $col, מלאה';
  }

  @override
  String get g08Objective => 'מלאו את המשבצות שמרכיבות את התמונה הנסתרת.';

  @override
  String get g08Rule1 =>
      'המספרים ליד שורה או עמודה מציינים לפי הסדר את רצפי המשבצות המלאות.';

  @override
  String get g08Rule2 =>
      'רמז כמו 3 1 אומר שלוש מלאות, לפחות רווח אחד, ואז אחת מלאה.';

  @override
  String get g08Rule3 => 'הקישו על משבצת כדי למלא אותה; הקישו שוב כדי לנקות.';

  @override
  String get g08Rule4 => 'במצב איקס אפשר לסמן משבצות שאתם יודעים שהן ריקות.';

  @override
  String get g08Rule5 => 'הרמז דוהה כשהשורה תואמת אותו.';

  @override
  String get g08Tip1 =>
      'התחילו ברמזים הארוכים — יש להם הכי פחות מיקומים אפשריים.';

  @override
  String get g08Tip2 => 'אפשר לפתור כל חידה בהיגיון; אף פעם לא צריך לנחש.';

  @override
  String get g08ClearMarks => 'מחיקת סימונים';

  @override
  String get g08Left => 'נותרו';

  @override
  String get g08Complete => 'התמונה הושלמה!';

  @override
  String get g08NoMistakes => 'נפתר בלי אף טעות.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count טעויות בדרך.',
      two: 'שתי טעויות בדרך.',
      one: 'טעות אחת בדרך.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'מילוי';

  @override
  String get g08Cross => 'איקס';

  @override
  String get g08Filled => 'מלאה';

  @override
  String get g08Crossed => 'מסומנת באיקס';

  @override
  String get g09Objective =>
      'נחשו את המילה הנסתרת בת חמש האותיות בתוך שישה ניסיונות.';

  @override
  String get g09Rule1 => 'הקלידו מילה בת חמש אותיות ולחצו על מקש השליחה.';

  @override
  String get g09Rule2 => 'אריח ירוק אומר שהאות נכונה ובמקום הנכון.';

  @override
  String get g09Rule3 => 'אריח צהוב אומר שהאות נמצאת במילה אבל במקום אחר.';

  @override
  String get g09Rule4 => 'אריח אפור אומר שהאות לא נמצאת במילה בכלל.';

  @override
  String get g09Rule5 => 'המקלדת נצבעת ככל שמתגלה מה קורה עם כל אות.';

  @override
  String get g09Rule6 =>
      'מצב קשה (הלהבה, לפני הניחוש הראשון): חייבים להשתמש בכל רמז שנחשף — אותיות ירוקות נשארות במקומן ואותיות צהובות חייבות להופיע.';

  @override
  String get g09Tip1 => 'פתחו במילה עשירה בתנועות ובעיצורים נפוצים.';

  @override
  String get g09Tip2 => 'אות שחוזרת מסומנת רק כמספר הפעמים שהיא מופיעה בתשובה.';

  @override
  String get g09HardOn => 'מצב קשה: חובה להשתמש ברמזים שנחשפו';

  @override
  String get g09HardOff => 'מצב קשה כבוי';

  @override
  String get g09TooShort => 'אין מספיק אותיות';

  @override
  String get g09NotAWord => 'לא ברשימת המילים';

  @override
  String get g09RoundOver => 'הסיבוב נגמר';

  @override
  String get g09UseHints => 'השתמשו ברמזים';

  @override
  String g09MustPlace(Object position, Object letter) {
    return 'האות במקום $position חייבת להיות $letter.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'הניחוש חייב לכלול את האות $letter.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נפתר ב־$count ניסיונות',
      two: 'נפתר בשני ניסיונות',
      one: 'נפתר בניסיון אחד',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'רצף: $count';
  }

  @override
  String get g09NextWord => 'המילה הבאה';

  @override
  String g09WordWas(Object word) {
    return 'המילה הייתה $word';
  }

  @override
  String get g09StreakReset => 'הרצף התאפס.';

  @override
  String get g09TryAnother => 'לנסות מילה אחרת';

  @override
  String get g09HardModeOnTooltip => 'מצב קשה פועל';

  @override
  String get g09HardModeTooltip => 'מצב קשה (לפני הניחוש הראשון)';

  @override
  String get g09Tries => 'ניסיונות';

  @override
  String get g09Correct => 'נכון';

  @override
  String get g09WrongPlace => 'מקום שגוי';

  @override
  String get g09NotInWord => 'לא במילה';

  @override
  String get g09NotSubmitted => 'טרם נשלח';

  @override
  String get g09Enter => 'שליחה';

  @override
  String get g10Objective => 'כבו את כל האורות.';

  @override
  String get g10Rule1 => 'הקשה על אור הופכת את מצבו ואת מצב ארבעת השכנים שלו.';

  @override
  String get g10Rule2 => 'שכנים באלכסון לא מושפעים.';

  @override
  String get g10Rule3 => 'לחיצה פעמיים על אותו אור מבטלת את עצמה.';

  @override
  String get g10Rule4 => 'כל חידה שמחולקת ניתנת לפתרון.';

  @override
  String get g10Tip1 =>
      'עבדו מלמעלה למטה: כבו את השורה העליונה בעזרת השורה שמתחתיה.';

  @override
  String get g10Tip2 => 'הסדר לא משנה — רק על אילו אורות לוחצים וכמה פעמים.';

  @override
  String get g10Lit => 'דולקים';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'כל האורות כבו ב־$count מהלכים',
      two: 'כל האורות כבו בשני מהלכים',
      one: 'כל האורות כבו במהלך אחד',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'הקישו על אור כדי להפוך אותו ואת שכניו.';

  @override
  String get g10On => 'דולק';

  @override
  String get g10Off => 'כבוי';

  @override
  String get commonColorBlue => 'כחול';

  @override
  String get commonColorYellow => 'צהוב';

  @override
  String get commonColorGreen => 'ירוק';

  @override
  String get commonColorRed => 'אדום';

  @override
  String get commonColorPurple => 'סגול';

  @override
  String get commonColorCyan => 'טורקיז';

  @override
  String get commonColorPink => 'ורוד';

  @override
  String get commonColorOrange => 'כתום';

  @override
  String get commonColorLime => 'ליים';

  @override
  String get commonColorNavy => 'כחול כהה';

  @override
  String get commonNormal => 'רגיל';

  @override
  String get commonUndo => 'ביטול מהלך';

  @override
  String get commonRestart => 'מההתחלה';

  @override
  String get commonNewPuzzle => 'חידה חדשה';

  @override
  String get commonNextPuzzle => 'החידה הבאה';

  @override
  String get commonNextLevel => 'השלב הבא';

  @override
  String get commonPlayAgain => 'לשחק שוב';

  @override
  String get commonChooseLevel => 'בחירת שלב';

  @override
  String get commonPairs => 'זוגות';

  @override
  String get commonFound => 'נמצאו';

  @override
  String get commonWins => 'ניצחונות';

  @override
  String commonBestTime(Object time) {
    return 'זמן שיא: $time';
  }

  @override
  String get commonOutOfMoves => 'נגמרו המהלכים';

  @override
  String get commonDirUp => 'למעלה';

  @override
  String get commonDirDown => 'למטה';

  @override
  String get commonDirLeft => 'שמאלה';

  @override
  String get commonDirRight => 'ימינה';

  @override
  String get g11Objective =>
      'פענחו את הקוד הסודי בן ארבעת הצבעים בתוך עשרה ניחושים.';

  @override
  String get g11Rule1 =>
      'הקישו על חריץ כדי לבחור אותו, ואז על צבע כדי להניח אותו.';

  @override
  String get g11Rule2 => 'שלחו כשכל ארבעת החריצים מלאים.';

  @override
  String get g11Rule3 => 'פין מלא אומר שצבע נכון ובמקום הנכון.';

  @override
  String get g11Rule4 => 'פין חלול אומר שצבע נכון אבל במקום שגוי.';

  @override
  String get g11Rule5 => 'מיקום הפינים לא מגלה לאיזה חריץ הם מתייחסים.';

  @override
  String get g11Tip1 => 'התחילו בבדיקה אילו צבעים בכלל מופיעים, ואז מקמו אותם.';

  @override
  String get g11Tip2 => 'רמז ממלא ניחוש שמתאים לכל מה שכבר ידוע.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · $colors צבעים';
  }

  @override
  String get g11SuggestGuess => 'הצעת ניחוש';

  @override
  String get g11Tries => 'ניסיונות';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'פוצח ב־$count ניחושים',
      two: 'פוצח בשני ניחושים',
      one: 'פוצח בניחוש אחד',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'נגמרו הניחושים';

  @override
  String g11CodeWas(Object code) {
    return 'הקוד היה $code.';
  }

  @override
  String get g11EmptySlot => 'חריץ ריק';

  @override
  String get g11FilledSlot => 'חריץ מלא';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return 'מדויקים: $exact, במקום שגוי: $misplaced';
  }

  @override
  String get g11Submit => 'שליחת ניחוש';

  @override
  String get g12Objective => 'הציפו את כל הלוח בצבע אחד לפני שנגמרים המהלכים.';

  @override
  String get g12Rule1 => 'האזור שלכם מתחיל בפינה השמאלית העליונה.';

  @override
  String get g12Rule2 => 'בחרו צבע כדי לצבוע מחדש את כל האזור שלכם.';

  @override
  String get g12Rule3 => 'משבצות סמוכות בצבע הזה מצטרפות לאזור.';

  @override
  String get g12Rule4 =>
      'משבצות מתחברות רק למעלה, למטה, שמאלה וימינה — אף פעם לא באלכסון.';

  @override
  String get g12Tip1 => 'כל דוגמית צבע מראה כמה משבצות תרוויחו ממנה.';

  @override
  String get g12Tip2 =>
      'הרווח המיידי הגדול ביותר הוא לא תמיד המהלך הטוב לטווח ארוך.';

  @override
  String get g12PlayBestMove => 'לשחק את המהלך הטוב';

  @override
  String get g12Claimed => 'נכבשו';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הוצף ב־$count מהלכים',
      two: 'הוצף בשני מהלכים',
      one: 'הוצף במהלך אחד',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return 'מהלכים שנשארו: $count.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return 'נכבשו $percent%.';
  }

  @override
  String get g12CurrentColour => 'הצבע הנוכחי';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'רווח של $count משבצות',
      two: 'רווח של שתי משבצות',
      one: 'רווח של משבצת אחת',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective => 'חברו כל זוג נקודות זהות ומלאו את כל המשבצות.';

  @override
  String get g13Rule1 => 'גררו מנקודה אחת אל בת הזוג שלה כדי לצייר צינור.';

  @override
  String get g13Rule2 =>
      'צינורות לא יכולים להצטלב — ציור מעל צינור אחר קוטע אותו.';

  @override
  String get g13Rule3 => 'גררו אחורה לאורך צינור כדי לבטל חלק ממנו.';

  @override
  String get g13Rule4 => 'החידה נפתרת רק כשכל המשבצות מכוסות.';

  @override
  String get g13Tip1 => 'התחילו בנקודות שבפינות ובקצוות — יש להן פחות מסלולים.';

  @override
  String get g13Tip2 =>
      'אם רק צבע אחד יכול להגיע למשבצת, הצבע הזה חייב לעבור בה.';

  @override
  String get g13ClearAll => 'מחיקת כל הצינורות';

  @override
  String get g13Filled => 'מלאות';

  @override
  String get g13Won => 'כל הצינורות מחוברים';

  @override
  String g13WonDetail(Object count) {
    return 'הלוח מלא. צבעים: $count.';
  }

  @override
  String get g13Hint => 'גררו מנקודה אל בת הזוג שלה.';

  @override
  String get g14Objective => 'דחפו כל ארגז אל משבצת יעד מסומנת.';

  @override
  String get g14Rule1 => 'החליקו, או השתמשו במקשי החצים, כדי ללכת.';

  @override
  String get g14Rule2 => 'הליכה אל תוך ארגז דוחפת אותו משבצת אחת.';

  @override
  String get g14Rule3 => 'אפשר רק לדחוף — לא למשוך — ורק ארגז אחד בכל פעם.';

  @override
  String get g14Rule4 => 'ארגז עם קירות בשני צדדים סמוכים לא יזוז יותר לעולם.';

  @override
  String get g14Tip1 => 'ארגזים שנדחפו לפינה תקועים; המשחק יזהיר אתכם.';

  @override
  String get g14Tip2 => 'בטלו מהלכים בחופשיות — תכנון מראש עדיף על ניחוש.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'השלב הושלם ב־$count מהלכים',
      two: 'השלב הושלם בשני מהלכים',
      one: 'השלב הושלם במהלך אחד',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count דחיפות.',
      two: 'שתי דחיפות.',
      one: 'דחיפה אחת.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'ארגז תקוע בפינה';

  @override
  String get g14StuckDetail => 'בטלו מהלך או התחילו את השלב מחדש.';

  @override
  String get g14Boxes => 'ארגזים';

  @override
  String get g14Done => 'הושלמו';

  @override
  String get g14Wall => 'קיר';

  @override
  String get g14You => 'אתם';

  @override
  String get g14YouOnGoal => 'אתם, על משבצת יעד';

  @override
  String get g14Box => 'ארגז';

  @override
  String get g14BoxOnGoal => 'ארגז, על משבצת יעד';

  @override
  String get g14Goal => 'יעד';

  @override
  String get g14Floor => 'רצפה';

  @override
  String get g14LevelFirstSteps => 'צעדים ראשונים';

  @override
  String get g14LevelTwoBoxes => 'שני ארגזים';

  @override
  String get g14LevelCornerStore => 'המכולת שבפינה';

  @override
  String get g14LevelSideBySide => 'זה לצד זה';

  @override
  String get g14LevelCorridor => 'המסדרון';

  @override
  String get g14LevelCrossing => 'הצומת';

  @override
  String get g14LevelThreeInARow => 'שלושה בשורה';

  @override
  String get g14LevelAroundTheBlock => 'סביב הבלוק';

  @override
  String get g14LevelPantry => 'המזווה';

  @override
  String get g14LevelZigZag => 'זיגזג';

  @override
  String get g14LevelFourCorners => 'ארבע פינות';

  @override
  String get g14LevelWarehouse => 'המחסן';

  @override
  String get g15Objective =>
      'סובבו את הצינורות כך שכל האריחים יהיו מחוברים למקור.';

  @override
  String get g15Rule1 =>
      'הקישו על אריח כדי לסובב אותו רבע סיבוב עם כיוון השעון.';

  @override
  String get g15Rule2 => 'המים זורמים מהפינה השמאלית העליונה.';

  @override
  String get g15Rule3 => 'צינורות מלאים מודגשים; יבשים נשארים עמומים.';

  @override
  String get g15Rule4 => 'החידה נפתרת כשכל אריח מקבל מים ואין צינור פתוח.';

  @override
  String get g15Tip1 => 'התקדמו החוצה מהמקור — אריח שמקבל מים כבר מסודר.';

  @override
  String get g15Tip2 => 'לאריחים בפינות ובקצוות יש פחות כיוונים אפשריים.';

  @override
  String get g15FixTile => 'תיקון אריח אחד';

  @override
  String get g15Turns => 'סיבובים';

  @override
  String get g15Fed => 'מוזנים';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הרשת הושלמה ב־$count סיבובים',
      two: 'הרשת הושלמה בשני סיבובים',
      one: 'הרשת הושלמה בסיבוב אחד',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'הקישו על אריח כדי לסובב אותו.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'פתוח: $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'מקור, פתוח: $sides, $state';
  }

  @override
  String get g15Flowing => 'עם מים';

  @override
  String get g15Dry => 'יבש';

  @override
  String get g16Objective => 'חזרו על רצף הצבעים. בכל סיבוב הוא מתארך באחד.';

  @override
  String get g16Rule1 => 'צפו בכפתורים שנדלקים לפי הסדר.';

  @override
  String get g16Rule2 => 'הקישו עליהם באותו סדר.';

  @override
  String get g16Rule3 => 'כפתור שגוי אחד מסיים את הריצה.';

  @override
  String get g16Rule4 => 'הרצף מואץ כל חמישה סיבובים.';

  @override
  String get g16Tip1 => 'אמרו את הצבעים בקול — קל יותר לזכור צליל ממראה.';

  @override
  String get g16Tip2 => 'חלקו רצפים ארוכים לזוגות במקום לשנן רשימה.';

  @override
  String get g16PressStart => 'הקישו על התחלה כדי לשחק';

  @override
  String get g16Watch => 'צפו ברצף…';

  @override
  String g16YourTurn(Object count) {
    return 'תורכם — נותרו $count';
  }

  @override
  String g16Reached(Object level) {
    return 'הגעתם לשלב $level';
  }

  @override
  String g16Lit(Object color) {
    return '$color, דולק';
  }

  @override
  String get g17Objective => 'מצאו את כל הזוגות התואמים בכמה שפחות מהלכים.';

  @override
  String get g17Rule1 => 'הקישו על קלף כדי להפוך אותו.';

  @override
  String get g17Rule2 => 'הפכו שני קלפים: אם הם תואמים, הם נשארים גלויים.';

  @override
  String get g17Rule3 => 'אם הם לא תואמים, שניהם מתהפכים בחזרה.';

  @override
  String get g17Rule4 => 'מהלך הוא זוג קלפים אחד שנחשף.';

  @override
  String get g17Tip1 =>
      'עבדו על פינה אחת בכל פעם — קל יותר לזכור מיקום מאשר סמל.';

  @override
  String get g17Tip2 => 'כשאתם הופכים קלף חדש, אמרו מה הוא ואיפה הוא.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'כל הזוגות נמצאו ב־$count מהלכים · $time',
      two: 'כל הזוגות נמצאו בשני מהלכים · $time',
      one: 'כל הזוגות נמצאו במהלך אחד · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'חלוקה חדשה';

  @override
  String get g17Hint => 'הקישו על שני קלפים כדי למצוא זוג.';

  @override
  String get g17Matched => 'נמצא זוג';

  @override
  String get g17FaceUp => 'גלוי';

  @override
  String get g17FaceDown => 'הפוך';

  @override
  String g17Card(Object number, Object state) {
    return 'קלף $number, $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return 'קלף $number, $state, סמל $symbol';
  }

  @override
  String get g18Objective =>
      'הטביעו את כל חמש ספינות האויב לפני שהמחשב יטביע את שלכם.';

  @override
  String get g18Rule1 => 'הקישו על משבצת בלוח האויב כדי לירות.';

  @override
  String get g18Rule2 => 'משבצת אדומה היא פגיעה, נקודה חיוורת היא החטאה.';

  @override
  String get g18Rule3 => 'אורכי הספינות: 5, 4, 3, 3 ו־2 משבצות.';

  @override
  String get g18Rule4 =>
      'המחשב יורה בחזרה אחרי כל ירייה שלכם. בחרו בתפריט כמה הוא מדייק: קל יורה באקראי, רגיל מחפש סביב פגיעה, קשה מכוון למקומות שבהם הספינות שלכם עוד יכולות להיות.';

  @override
  String get g18Tip1 => 'סרקו בדוגמת אלכסונים — אף ספינה לא תוכל להסתתר.';

  @override
  String get g18Tip2 =>
      'אחרי פגיעה, עברו לאורך השורה והעמודה כדי למצוא את השאר.';

  @override
  String get g18FirstShot => 'ירו את הירייה הראשונה.';

  @override
  String get g18YouSank => 'הטבעתם ספינת אויב!';

  @override
  String get g18Hit => 'פגיעה ישירה!';

  @override
  String get g18Miss => 'החטאה.';

  @override
  String g18TheySank(Object event) {
    return '$event האויב הטביע אחת משלכם.';
  }

  @override
  String get g18Opponent => 'יריב';

  @override
  String get g18AiEasy => 'קל — יורה באקראי';

  @override
  String get g18AiNormal => 'רגיל — מחפש אחרי פגיעה';

  @override
  String get g18AiHard => 'קשה — מכוון לאן שספינות נכנסות';

  @override
  String get g18Shots => 'יריות';

  @override
  String get g18Enemy => 'אויב';

  @override
  String get g18Yours => 'שלכם';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'צי האויב הושמד ב־$count יריות',
      two: 'צי האויב הושמד בשתי יריות',
      one: 'צי האויב הושמד בירייה אחת',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'הצי שלכם הוטבע';

  @override
  String get g18NewBattle => 'קרב חדש';

  @override
  String get g18EnemyWaters => 'מימי האויב';

  @override
  String get g18TapToFire => 'הקישו כדי לירות';

  @override
  String get g18YourFleet => 'הצי שלכם';

  @override
  String get g18IncomingFire => 'אש נכנסת';

  @override
  String get g18HitCell => 'פגיעה';

  @override
  String g18HitSunk(Object ship) {
    return 'פגיעה, $ship טובעה';
  }

  @override
  String get g18MissCell => 'החטאה';

  @override
  String get g18Unknown => 'לא ידוע';

  @override
  String get g18Carrier => 'נושאת מטוסים';

  @override
  String get g18Battleship => 'אוניית מערכה';

  @override
  String get g18Cruiser => 'סיירת';

  @override
  String get g18Submarine => 'צוללת';

  @override
  String get g18Destroyer => 'משחתת';

  @override
  String get g19Objective => 'נחשו את המילה הנסתרת, אות אחר אות.';

  @override
  String get g19Rule1 => 'הקישו על אות כדי לנחש אותה.';

  @override
  String get g19Rule2 => 'אותיות נכונות נחשפות בכל מקום שבו הן מופיעות.';

  @override
  String get g19Rule3 => 'כל אות שגויה מציירת עוד חלק בדמות.';

  @override
  String get g19Rule4 => 'אחרי שישה ניחושים שגויים הסיבוב אבוד.';

  @override
  String get g19Tip1 => 'התחילו בתנועות — בכל מילה יש לפחות אחת.';

  @override
  String get g19Tip2 => 'הקטגוריה היא רמז אמיתי; השתמשו בה כדי לצמצם אפשרויות.';

  @override
  String get g19WordLength => 'אורך המילה';

  @override
  String get g19AnyLength => 'כל אורך';

  @override
  String get g19Easy => 'קל — 8 אותיות או יותר';

  @override
  String get g19Medium => 'בינוני — 7 אותיות';

  @override
  String get g19Hard => 'קשה — 6 אותיות או פחות';

  @override
  String get g19Lives => 'חיים';

  @override
  String g19YouGot(Object word) {
    return 'ניחשתם את $word';
  }

  @override
  String g19WordWas(Object word) {
    return 'המילה הייתה $word';
  }

  @override
  String get g19NextWord => 'המילה הבאה';

  @override
  String g19WordLabel(Object letters) {
    return 'מילה: $letters';
  }

  @override
  String get g19Blank => 'ריק';

  @override
  String get g19NotTried => 'טרם נוסתה';

  @override
  String get g19Correct => 'נכונה';

  @override
  String get g19Wrong => 'שגויה';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return 'ניחושים שגויים: $count מתוך $max';
  }

  @override
  String get g19TopicAnimals => 'חיות';

  @override
  String get g19TopicFood => 'אוכל ושתייה';

  @override
  String get g19TopicPlaces => 'מקומות';

  @override
  String get g19TopicScience => 'מדע';

  @override
  String get g19TopicSport => 'ספורט ומשחקים';

  @override
  String get g19TopicArt => 'מוזיקה ואמנות';

  @override
  String get g19TopicEveryday => 'יום־יום';

  @override
  String get g20Objective => 'מצאו את כל המילים המוסתרות ברשת האותיות.';

  @override
  String get g20Rule1 =>
      'המילים כתובות בכל כיוון, גם הפוך ובאלכסון — חוץ מרמת קל, שבה הן רק משמאל לימין או מלמעלה למטה.';

  @override
  String get g20Rule2 => 'בחרו בתפריט קל (10×10), רגיל (12×12) או קשה (14×14).';

  @override
  String get g20Rule3 => 'גררו מהאות הראשונה עד האחרונה כדי לסמן מילה.';

  @override
  String get g20Rule4 => 'מילים שנמצאו מודגשות ונמחקות מהרשימה.';

  @override
  String get g20Rule5 => 'החידה הושלמה כשכל המילים נמצאו.';

  @override
  String get g20Tip1 =>
      'חפשו קודם אותיות נדירות — הן מצמצמות מהר את האפשרויות.';

  @override
  String get g20Tip2 => 'בדקו את האלכסונים; הכי קל לפספס אותם.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size, מילים: $count';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size, מילים: $count, רק קדימה';
  }

  @override
  String g20Won(Object time) {
    return 'כל המילים נמצאו! זמן: $time';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, נמצאה';
  }

  @override
  String get commonConflict => 'התנגשות';

  @override
  String commonDigit(Object digit) {
    return 'ספרה $digit';
  }

  @override
  String get commonNewBoard => 'לוח חדש';

  @override
  String get commonNeeded => 'נדרש';

  @override
  String get commonFilled => 'מלאות';

  @override
  String get commonUndecided => 'לא הוחלט';

  @override
  String get commonCrossed => 'חצוי';

  @override
  String get commonTarget => 'יעד';

  @override
  String get g22Objective =>
      'הזיזו את האריחים עד שיסודרו מ־1 עד 8 כשהרווח אחרון.';

  @override
  String get g22Rule1 => 'הקישו על אריח שליד הרווח כדי להזיז אותו אליו.';

  @override
  String get g22Rule2 => 'אריחים רחוקים יותר באותה שורה או עמודה זזים כקבוצה.';

  @override
  String get g22Rule3 => 'כל חלוקה ניתנת לפתרון.';

  @override
  String get g22Tip1 =>
      'סיימו קודם את השורה העליונה, אחר כך את העמודה השמאלית — ומה שנשאר הוא פאזל 2×2.';

  @override
  String get g22Tip2 => 'היעד מראה את מספר המהלכים המינימלי מהלוח ההתחלתי.';

  @override
  String get g22Perfect => 'מושלם — נפתר במספר המהלכים המינימלי';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נפתר ב־$count מהלכים (הכי טוב שאפשר: $best)',
      two: 'נפתר בשני מהלכים (הכי טוב שאפשר: $best)',
      one: 'נפתר במהלך אחד (הכי טוב שאפשר: $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'הקישו על אריח שליד הרווח כדי להזיז אותו.';

  @override
  String get g22Gap => 'רווח';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'אריח $value, שורה $row, עמודה $col';
  }

  @override
  String get g22InPlace => 'במקומו';

  @override
  String get g22CanMove => 'אפשר להזיז';

  @override
  String get g23Objective =>
      'מלאו כל משבצת לבנה בספרה 1–9 כך שסכום כל רצף יהיה כמו הרמז שלו.';

  @override
  String get g23Rule1 => 'רמז שמעל האלכסון הוא סכום הרצף שמימינו.';

  @override
  String get g23Rule2 => 'רמז שמתחת לאלכסון הוא סכום הרצף שמתחתיו.';

  @override
  String get g23Rule3 => 'ספרה לא יכולה לחזור בתוך אותו רצף.';

  @override
  String get g23Rule4 => 'הקישו על משבצת, ואז על ספרה כדי להניח אותה.';

  @override
  String get g23Tip1 =>
      'רצפים קצרים עם סכומים קיצוניים הם נקודת הפתיחה: 3 בשתי משבצות יכול להיות רק 1 ו־2.';

  @override
  String get g23Tip2 => 'משבצת ששייכת לשני רצפים מוגבלת פעמיים — התחילו שם.';

  @override
  String get g23Reveal => 'חשיפת הפתרון';

  @override
  String get g23Boards => 'לוחות';

  @override
  String get g23Won => 'כל הרצפים מסתכמים נכון';

  @override
  String get g23Block => 'משבצת חסומה';

  @override
  String g23Clue(Object parts) {
    return 'רמז: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'למטה $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'לרוחב $sum';
  }

  @override
  String get g24Objective =>
      'השחירו משבצות כך שאף מספר לא יחזור באף שורה או עמודה.';

  @override
  String get g24Rule1 =>
      'הקשה אחת משחירה משבצת, עוד אחת מקיפה אותה בעיגול, ועוד אחת מנקה.';

  @override
  String get g24Rule2 => 'שתי משבצות מושחרות לעולם לא יכולות לגעת בצלע.';

  @override
  String get g24Rule3 =>
      'כל המשבצות שלא הושחרו חייבות להישאר מחוברות באזור אחד.';

  @override
  String get g24Rule4 => 'כדאי להשחיר רק מספר שחוזר.';

  @override
  String get g24Tip1 => 'כשיש שלושה מספרים זהים ברצף, האמצעי נשאר.';

  @override
  String get g24Tip2 =>
      'העיגול הוא הערה לעצמכם — השתמשו בו למשבצות שהוכחתם שחייבות להישאר.';

  @override
  String get g24Repeats => 'עדיין יש מספר שחוזר בשורה או בעמודה.';

  @override
  String get g24Touching => 'שתי משבצות מושחרות נוגעות.';

  @override
  String get g24NotRepeat => 'משבצת מושחרת לא הייתה כפולה.';

  @override
  String get g24Split => 'המשבצות הלא מושחרות מפוצלות לאזורים נפרדים.';

  @override
  String get g24ShadeOne => 'השחרת משבצת';

  @override
  String get g24Shaded => 'מושחרות';

  @override
  String get g24Won => 'כל השורות והעמודות תקינות';

  @override
  String get g24Hint => 'הקישו על משבצת כדי להשחיר אותה.';

  @override
  String get commonShaded => 'מושחרת';

  @override
  String get g24CircledState => 'בעיגול';

  @override
  String get g25Objective =>
      'צבעו את הרשת כך שכל מספר יהיה על אי בגודל הזה, וכל השאר ים אחד מחובר.';

  @override
  String get g25Rule1 => 'הקישו על משבצת כדי להחליף: ריק → ים → אי → ריק.';

  @override
  String get g25Rule2 => 'בכל אי יש מספר אחד בדיוק, ששווה לגודלו.';

  @override
  String get g25Rule3 => 'איים אף פעם לא נוגעים זה בזה בצלע.';

  @override
  String get g25Rule4 => 'הים הוא גוש אחד ואין בו אף ריבוע 2×2.';

  @override
  String get g25Tip1 =>
      'משבצת בין שני מספרים חייבת להיות ים — היא לא יכולה להשתייך לשניהם.';

  @override
  String get g25Tip2 => 'התחילו מה־1: כל השכנות של 1 הן ים.';

  @override
  String get g25Pool => 'יש ריבוע 2×2 שכולו ים.';

  @override
  String get g25SeaSplit => 'הים מפוצל לחלקים נפרדים.';

  @override
  String get g25BadIsland => 'יש אי בגודל שגוי.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשארו $count משבצות לא מוכרעות.',
      two: 'נשארו שתי משבצות לא מוכרעות.',
      one: 'נשארה משבצת אחת לא מוכרעת.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'צביעת משבצת';

  @override
  String get g25Sea => 'ים';

  @override
  String get g25Left => 'נותרו';

  @override
  String get g25Won => 'כל האיים בגודל הנכון';

  @override
  String g25IslandOf(Object size) {
    return 'אי בגודל $size';
  }

  @override
  String get g25SeaState => 'ים';

  @override
  String get g25IslandState => 'אי';

  @override
  String get g26Objective => 'ציירו לולאה סגורה אחת לאורך הנקודות.';

  @override
  String get g26Rule1 =>
      'הקישו בין שתי נקודות כדי להחליף: כלום → קו → איקס → כלום.';

  @override
  String get g26Rule2 => 'מספר אומר כמה מארבע צלעות המשבצת הלולאה משתמשת בהן.';

  @override
  String get g26Rule3 => 'הלולאה אף פעם לא מתפצלת ולא חוצה את עצמה.';

  @override
  String get g26Rule4 => 'כל הקווים חייבים ליצור לולאה אחת, לא כמה.';

  @override
  String get g26Tip1 => '0 אומר שאף צלע לא בשימוש — סמנו מיד איקס על כל הארבע.';

  @override
  String get g26Tip2 => 'איקסים שימושיים כמו קווים: פסילת צלע מצמצמת את השאר.';

  @override
  String get g26Start => 'הקישו בין שתי נקודות כדי לצייר קו.';

  @override
  String get g26Branch => 'יש נקודה עם יותר משני קווים.';

  @override
  String get g26WrongClue => 'יש מספר שלא מתאים לצלעות שלו.';

  @override
  String get g26LooseEnd => 'לקו יש קצה פתוח.';

  @override
  String get g26TwoLoops => 'יש יותר מלולאה אחת.';

  @override
  String get g26DrawOne => 'ציור קו אחד';

  @override
  String get g26Lines => 'קווים';

  @override
  String get g26Won => 'לולאה אחת נקייה';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'צלע לרוחב משורה $row, עמודה $col, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'צלע למטה משורה $row, עמודה $col, $state';
  }

  @override
  String get commonBlank => 'ריק';

  @override
  String get g26Line => 'קו';

  @override
  String get g27Objective =>
      'האירו כל משבצת לבנה בלי ששתי נורות יאירו זו על זו.';

  @override
  String get g27Rule1 =>
      'הקישו על משבצת לבנה כדי להחליף: ריק → נורה → איקס → ריק.';

  @override
  String get g27Rule2 =>
      'נורה מאירה את המשבצת שלה ואת השורה והעמודה עד שקיר עוצר אותה.';

  @override
  String get g27Rule3 => 'אף נורה לא יכולה להאיר על נורה אחרת.';

  @override
  String get g27Rule4 => 'קיר ממוספר חייב לגעת בדיוק במספר הזה של נורות.';

  @override
  String get g27Tip1 =>
      '0 פוסל את כל ארבע המשבצות שלידו — סמנו אותן באיקס מיד.';

  @override
  String get g27Tip2 => '4 ממלא את כל הארבע; 3 בקצה הלוח כמעט כופה את הפתרון.';

  @override
  String get g27SeeEachOther => 'שתי נורות מאירות זו על זו.';

  @override
  String get g27WrongClue => 'לקיר ממוספר יש מספר נורות שגוי.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count משבצות עדיין חשוכות.',
      two: 'שתי משבצות עדיין חשוכות.',
      one: 'משבצת אחת עדיין חשוכה.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'הצבת נורה';

  @override
  String get g27Bulbs => 'נורות';

  @override
  String get g27DarkPill => 'חשוכות';

  @override
  String get g27Won => 'כל המשבצות מוארות';

  @override
  String get commonWall => 'קיר';

  @override
  String g27WallNeeding(Object count) {
    return 'קיר שצריך $count';
  }

  @override
  String get g27Lit => 'מוארת';

  @override
  String get g27DarkState => 'חשוכה';

  @override
  String get g27Bulb => 'נורה';

  @override
  String get g28Objective =>
      'הקימו אוהל ליד כל עץ, לפי המספרים בשורות ובעמודות.';

  @override
  String get g28Rule1 => 'הקישו על משבצת כדי להחליף: ריק → אוהל → דשא → ריק.';

  @override
  String get g28Rule2 =>
      'כל אוהל משויך לעץ אחד שנמצא ישר מעליו, מתחתיו, משמאלו או מימינו.';

  @override
  String get g28Rule3 => 'שני אוהלים לא יכולים לגעת זה בזה, גם לא בפינה.';

  @override
  String get g28Rule4 => 'המספרים אומרים כמה אוהלים שייכים לשורה או לעמודה.';

  @override
  String get g28Tip1 => 'שורה או עמודה עם 0 אפשר למלא מיד בדשא.';

  @override
  String get g28Tip2 => 'עץ עם שכנה פנויה אחת בלבד מחייב שם אוהל.';

  @override
  String get g28Touching => 'שני אוהלים נוגעים.';

  @override
  String get g28NoPairing => 'אי אפשר לשייך את האוהלים לעצים אחד לאחד.';

  @override
  String get g28WrongCount => 'מספר בשורה או בעמודה לא מתאים.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשאר להקים עוד $count אוהלים.',
      two: 'נשאר להקים עוד שני אוהלים.',
      one: 'נשאר להקים עוד אוהל אחד.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'הקמת אוהל';

  @override
  String get g28Tents => 'אוהלים';

  @override
  String get g28Trees => 'עצים';

  @override
  String get g28Won => 'לכל עץ יש אוהל';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'בעמודה $column דרושים $count אוהלים',
      two: 'בעמודה $column דרושים שני אוהלים',
      one: 'בעמודה $column דרוש אוהל אחד',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'בשורה $row דרושים $count אוהלים',
      two: 'בשורה $row דרושים שני אוהלים',
      one: 'בשורה $row דרוש אוהל אחד',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'עץ';

  @override
  String get g28Tent => 'אוהל';

  @override
  String get g28Grass => 'דשא';

  @override
  String get g29Objective =>
      'מלאו את המשבצות כך שכל שורה ועמודה יתאימו לרמז שלהן.';

  @override
  String get g29Rule1 =>
      'הקישו על משבצת כדי להחליף: לא ידוע → מלאה → מגולפת → לא ידוע.';

  @override
  String get g29Rule2 =>
      'הרמז מפרט לפי הסדר את אורכי הרצפים המלאים לאורך השורה או העמודה.';

  @override
  String get g29Rule3 => 'בין רצפים יש לפחות משבצת מגולפת אחת.';

  @override
  String get g29Rule4 => 'הצורה נמצאה כשכל שורה ועמודה תואמות.';

  @override
  String get g29Tip1 => 'רמז ששווה לאורך השורה ממלא את כולה.';

  @override
  String get g29Tip2 => 'גילוף משבצת שימושי כמו מילוי — הוא מפריד בין הרצפים.';

  @override
  String get g29SettleOne => 'הכרעת משבצת';

  @override
  String get g29Lines => 'שורות';

  @override
  String get g29Won => 'הצורה נקראת נכון';

  @override
  String get g29NewShape => 'צורה חדשה';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשארו $count שורות להתאים.',
      two: 'נשארו שתי שורות להתאים.',
      one: 'נשארה שורה אחת להתאים.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'עמודה $column, רמז $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'שורה $row, רמז $runs';
  }

  @override
  String get g29Zero => 'אפס';

  @override
  String get g29FilledState => 'מלאה';

  @override
  String get g29Carved => 'מגולפת';

  @override
  String get g30Objective =>
      'מלאו את הרשת כך שבכל שורה ועמודה תופיע כל ספרה פעם אחת, וכל כלוב יגיע ליעד שלו.';

  @override
  String get g30Rule1 => 'הקישו על משבצת, ואז על ספרה כדי להניח אותה.';

  @override
  String get g30Rule2 =>
      'כלוב הוא קבוצה המוקפת בקו מודגש; התווית שלו מציינת את היעד ואת הפעולה.';

  @override
  String get g30Rule3 => 'חיסור וחילוק עובדים בשני הכיוונים.';

  @override
  String get g30Rule4 => 'כלוב עם מספר בלבד פשוט מכיל את הספרה הזו.';

  @override
  String get g30Tip1 => 'כלובים של משבצת אחת הם מתנה — מלאו אותם קודם.';

  @override
  String get g30Tip2 =>
      'לכלוב של שתי משבצות עם מכפלה גדולה יש בדרך כלל מעט אפשרויות.';

  @override
  String get g30FillOne => 'מילוי משבצת';

  @override
  String get g30Cages => 'כלובים';

  @override
  String get g30Won => 'כל הכלובים מסתדרים';

  @override
  String g30Holds(Object target) {
    return 'המשבצת הזו מכילה $target.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'הכלוב הזה יוצר $target. משבצות בו: $count.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'כלוב $label';
  }

  @override
  String get commonCpu => 'מחשב';

  @override
  String get commonComputerWins => 'המחשב ניצח.';

  @override
  String get commonComputerThinking => 'המחשב חושב…';

  @override
  String get commonDraw => 'תיקו.';

  @override
  String get commonYourTurnBlack => 'תורכם — אתם בשחור.';

  @override
  String get commonWinningLine => 'שורה מנצחת';

  @override
  String get commonSelected => 'נבחר';

  @override
  String get commonCanMoveHere => 'אפשר לזוז לכאן';

  @override
  String get commonPuzzle => 'חידה';

  @override
  String get g31Objective =>
      'גלו איזו ספרה מייצגת כל אות כך שהחיבור יהיה נכון.';

  @override
  String get g31Rule1 => 'הקישו על אות, ואז על ספרה כדי לשייך אותה.';

  @override
  String get g31Rule2 => 'לכל אות ספרה שונה.';

  @override
  String get g31Rule3 => 'אף מילה לא יכולה להתחיל באפס.';

  @override
  String get g31Rule4 => 'החידה נפתרה כשהחיבור נכון.';

  @override
  String get g31Tip1 => 'האות הראשונה של תשובה ארוכה יותר היא כמעט תמיד 1.';

  @override
  String get g31Tip2 => 'התחילו בעמודה הימנית ביותר — אין אליה נשיאה.';

  @override
  String get g31ChoosePuzzle => 'בחירת חידה';

  @override
  String get g31RevealLetter => 'חשיפת אות אחת';

  @override
  String get g31Letters => 'אותיות';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — נפתרה';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'חידה: $puzzle';
  }

  @override
  String get g31AssignAll => 'שייכו ספרה לכל אות כדי לבדוק את החיבור.';

  @override
  String g31Correct(Object total) {
    return '$total — נכון';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total, אבל התשובה היא $target';
  }

  @override
  String g31Letter(Object letter) {
    return 'אות $letter';
  }

  @override
  String get g31Unassigned => 'לא שויכה';

  @override
  String get g31InUse => 'בשימוש';

  @override
  String get g32Objective =>
      'סדרו את המספרים כך שכל שורה, עמודה ושני האלכסונים יסתכמו באותו סכום.';

  @override
  String get g32Rule1 => 'הקישו על משבצת, ואז על מספר כדי להניח אותו.';

  @override
  String get g32Rule2 => 'כל מספר משמש פעם אחת בדיוק.';

  @override
  String get g32Rule3 => 'המשבצות הכהות חולקו מראש ואי אפשר להזיז אותן.';

  @override
  String get g32Rule4 => 'מספר שכבר על הלוח עובר כשמניחים אותו שוב.';

  @override
  String get g32Tip1 => 'המשבצת האמצעית ב־3×3 היא תמיד המספר האמצעי, 5.';

  @override
  String get g32Tip2 => 'שורה מלאה ושגויה תוצג באדום.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · סכום $total';
  }

  @override
  String get g32FillOne => 'מילוי משבצת';

  @override
  String get commonPlaced => 'הונחו';

  @override
  String get g32Lines => 'שורות';

  @override
  String g32Won(Object total) {
    return 'כל השורות מסתכמות ב־$total';
  }

  @override
  String g32MustSum(Object total) {
    return 'כל שורה חייבת להסתכם ב־$total.';
  }

  @override
  String get g32Given => 'נתון';

  @override
  String get g32LineWrong => 'שורה שגויה';

  @override
  String g32Number(Object number) {
    return 'מספר $number';
  }

  @override
  String get g32PlacedState => 'הונח';

  @override
  String get g33Objective => 'גלו מה המעגל מוציא עבור הקלטים שקיבלתם.';

  @override
  String get g33Rule1 => 'בכל סיבוב מחולקים ביטי קלט. עקבו אחריהם דרך השערים.';

  @override
  String get g33Rule2 => 'אחר כך נחשו את הפלט: הקישו 0 או 1.';

  @override
  String get g33Rule3 => 'אחרי התשובה החוטים נדלקים ומראים מה קרה באמת.';

  @override
  String g33Rule4(Object count) {
    return 'תשובות נכונות ברצף בונות רצף. אחרי $count המעגלים המעוצבים ביד מגיע מעגל אקראי: חדש בכל סיבוב.';
  }

  @override
  String get g33Tip1 => 'עברו מלמעלה למטה ורשמו כל חוט תוך כדי.';

  @override
  String get g33Tip2 => 'NAND ו־NOR הם פשוט AND ו־OR עם תשובה הפוכה.';

  @override
  String get g33ChooseCircuit => 'בחירת מעגל';

  @override
  String get g33RandomOption => 'מעגל אקראי (חדש בכל סיבוב)';

  @override
  String get g33RandomCircuit => 'מעגל אקראי';

  @override
  String g33HalfAdder(Object formula) {
    return 'נשא של חצי מחבר: $formula';
  }

  @override
  String get g33Majority => 'רוב: לפחות שני קלטים הם 1';

  @override
  String g33Correct(Object value) {
    return 'נכון — הפלט הוא $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'הפלט הוא $value, לא $guess';
  }

  @override
  String get g33NextCircuit => 'המעגל הבא';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'עומק $depth · $count שערים',
      two: 'עומק $depth · שני שערים',
      one: 'עומק $depth · שער אחד',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'מעגל אחר';

  @override
  String get g33NewInputs => 'קלטים חדשים, אותו מעגל';

  @override
  String g33Input(Object name, Object value) {
    return 'קלט $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $gate של $inputs';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a וגם $b';
  }

  @override
  String get g33Question => 'מה הפלט של המעגל?';

  @override
  String g33Answer(Object value) {
    return 'תשובה $value';
  }

  @override
  String get g33HintAnd => 'הפלט הוא 1 רק כששני הקלטים הם 1.';

  @override
  String get g33HintOr => 'הפלט הוא 1 כשלפחות קלט אחד הוא 1.';

  @override
  String get g33HintNot => 'הפלט הוא ההפך מ־A. ל־B אין חיבור.';

  @override
  String get g33HintXor => 'הפלט הוא 1 כשהקלטים שונים.';

  @override
  String get g33HintNand => 'הפלט הוא 0 רק כששני הקלטים הם 1.';

  @override
  String get g33HintAndOr => 'עשו AND לשני הראשונים, ואז OR עם C.';

  @override
  String get g33HintAndBOrC => 'עשו OR לשני האחרונים, ואז AND עם A.';

  @override
  String get g33HintNotXor => 'הפכו קודם את A, ואז עשו XOR עם B.';

  @override
  String get g33HintXorNotC => 'A ו־B חייבים להיות שונים, ו־C חייב להיות 0.';

  @override
  String get g33HintNor => 'NOR הוא 1 רק כששני הקלטים שלו הם 0.';

  @override
  String get g33HintHalfAdder => 'A חייב להיות 1, ובדיוק אחד מ־B או C.';

  @override
  String get g33HintMajority => 'הפלט הוא 1 כשלפחות שניים משלושת הקלטים הם 1.';

  @override
  String get g33HintRandom => 'עבדו שער אחר שער ורשמו כל חוט.';

  @override
  String get g34Objective =>
      'קחו חפצים מהערימות. מה קורה למי שלוקח את האחרון תלוי בכלל שבוחרים.';

  @override
  String get g34Rule1 => 'בתורכם, קחו כמה חפצים שתרצו מערימה אחת.';

  @override
  String get g34Rule2 => 'חייבים לקחת לפחות אחד.';

  @override
  String get g34Rule3 => 'המחשב משחק נים מושלם — הוא לא מפספס ניצחון.';

  @override
  String get g34Rule4 =>
      'אפשר להחליף בתפריט בין האחרון מנצח לבין האחרון מפסיד.';

  @override
  String get g34Tip1 => 'המצב אבוד לכם כשה־XOR של כל הערימות הוא אפס.';

  @override
  String get g34Tip2 => 'נסו להשאיר למחשב מצב מאוזן במקום לקחת בחמדנות.';

  @override
  String g34TakeFrom(Object pile) {
    return 'קחו מערימה $pile.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'המחשב לקח $count מערימה $pile.';
  }

  @override
  String get g34TapPile => 'הקישו על ערימה כדי לקחת ממנה.';

  @override
  String get g34ScoringRule => 'כלל ניצחון';

  @override
  String get g34Left => 'נותרו';

  @override
  String get g34WonBanner => 'ניצחתם שחקן מושלם';

  @override
  String get g34LostNormal => 'המחשב לקח את החפץ האחרון';

  @override
  String get g34LostMisere => 'נשארתם עם החפץ האחרון';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ערימה $pile, $count חפצים',
      two: 'ערימה $pile, שני חפצים',
      one: 'ערימה $pile, חפץ אחד',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return 'לקחת $count';
  }

  @override
  String get g34RuleNormal => 'האחרון מנצח';

  @override
  String get g34RuleNormalDesc => 'לקיחת החפץ האחרון מנצחת.';

  @override
  String get g34RuleMisere => 'האחרון מפסיד';

  @override
  String get g34RuleMisereDesc => 'מי שנאלץ לקחת את החפץ האחרון מפסיד.';

  @override
  String get g35Objective => 'סגרו יותר ריבועים מהמחשב.';

  @override
  String get g35Rule1 => 'הקישו בין שתי נקודות כדי לצייר את הצלע הקרובה לאצבע.';

  @override
  String get g35Rule2 => 'סגירת הצלע הרביעית של ריבוע מזכה בו — ומשחקים שוב.';

  @override
  String get g35Rule3 => 'המשחק נגמר כשכל הצלעות צוירו.';

  @override
  String get g35Rule4 => 'מי שיש לו הכי הרבה ריבועים מנצח.';

  @override
  String get g35Tip1 =>
      'הימנעו מציור הצלע השלישית של ריבוע: זה מוסר אותו ליריב.';

  @override
  String get g35Tip2 =>
      'בשלב מאוחר, פתיחת השרשרת הקצרה ביותר מוותרת על הכי פחות ריבועים.';

  @override
  String get g35YourTurn => 'תורכם — הקישו בין שתי נקודות.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'תיקו, $count ריבועים לכל צד',
      two: 'תיקו, שני ריבועים לכל צד',
      one: 'תיקו, ריבוע אחד לכל צד',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'צלע לרוחב משורה $row, עמודה $col';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'צלע למטה משורה $row, עמודה $col';
  }

  @override
  String get g35Drawn => 'מצוירת';

  @override
  String get g35Open => 'פתוחה';

  @override
  String get g36Objective => 'סדרו את הסימנים שלכם בשורה לפני המחשב.';

  @override
  String get g36Rule1 => 'אתם X ותמיד משחקים ראשונים.';

  @override
  String get g36Rule2 => 'הקישו על משבצת ריקה כדי לסמן.';

  @override
  String get g36Rule3 =>
      'בגרסה הקלאסית צריך שלושה בשורה; בגומוקו צריך ארבעה בלוח 5×5.';

  @override
  String get g36Rule4 => 'הרצף יכול להיות לרוחב, לאורך או באלכסון.';

  @override
  String get g36Tip1 =>
      'המחשב ב־3×3 משחק מושלם — הכי טוב שאפשר להשיג הוא תיקו.';

  @override
  String get g36Tip2 => 'ב־3×3, לתפוס את המרכז קודם היא הפתיחה החזקה ביותר.';

  @override
  String get g36YourTurn => 'תורכם — אתם X.';

  @override
  String get g36Variant => 'גרסה';

  @override
  String get g36WinDrawLoss => 'נ/ת/ה';

  @override
  String get g36DrawBanner => 'אף אחד לא הצליח ליצור רצף';

  @override
  String get g36Won => 'הגעתם ראשונים';

  @override
  String get g36Lost => 'המחשב הגיע ראשון';

  @override
  String get g36Gomoku => 'גומוקו 5×5';

  @override
  String get g37Objective => 'סדרו חמש אבנים שלכם בשורה לפני המחשב.';

  @override
  String get g37Rule1 => 'אתם בשחור (●) ותמיד משחקים ראשונים.';

  @override
  String get g37Rule2 => 'הקישו על צומת כדי להניח אבן.';

  @override
  String get g37Rule3 => 'רצף של חמש יכול להיות לרוחב, לאורך או באלכסון.';

  @override
  String get g37Rule4 => 'אבנים לעולם לא נלכדות ולא מוסרות.';

  @override
  String get g37Tip1 =>
      'שלישייה פתוחה — שלוש אבנים עם מקום בשני הקצוות — הופכת לרביעייה בלתי ניתנת לעצירה אם מתעלמים ממנה.';

  @override
  String get g37Tip2 =>
      'שימו לב לשני הקצוות של כל רצף; רצף שחסום משני צדדיו לעולם לא יגיע לחמש.';

  @override
  String get g37Tip3 => 'ביטול מחזיר גם את המהלך שלכם וגם את תגובת המחשב.';

  @override
  String get g37Full => 'הלוח מלא — תיקו.';

  @override
  String get g37WinLoss => 'נ/ה';

  @override
  String get g37DrawBanner => 'אף צד לא הגיע לחמש';

  @override
  String get g37Won => 'חמש בשורה';

  @override
  String get g37Lost => 'המחשב הגיע לחמש ראשון';

  @override
  String get g37BlackStone => 'אבן שחורה';

  @override
  String get g37WhiteStone => 'אבן לבנה';

  @override
  String get g38Objective => 'סיימו עם יותר דיסקיות על הלוח מהמחשב.';

  @override
  String get g38Rule1 => 'אתם בשחור (●) ותמיד משחקים ראשונים.';

  @override
  String get g38Rule2 =>
      'מהלך חייב ללכוד שורה של דיסקיות המחשב בין הדיסקית שאתם מניחים לדיסקית אחרת שלכם.';

  @override
  String get g38Rule3 =>
      'כל דיסקית לכודה מתהפכת לצבע שלכם, בכל הכיוונים בבת אחת.';

  @override
  String get g38Rule4 => 'בלי מהלך חוקי מדלגים, והצד השני משחק שוב.';

  @override
  String get g38Rule5 => 'המשחק נגמר כששני הצדדים לא יכולים לזוז.';

  @override
  String get g38Tip1 =>
      'פינות אי אפשר להפוך בחזרה — הן המשבצות החזקות ביותר בלוח.';

  @override
  String get g38Tip2 =>
      'הימנעו מהמשבצות שליד פינה ריקה; הן בדרך כלל מוסרות אותה.';

  @override
  String get g38Tip3 =>
      'יתרון גדול בתחילת המשחק הוא מלכודת. פחות דיסקיות באמצע המשחק משמעו לרוב יותר אפשרויות בהמשך.';

  @override
  String g38DrawEach(Object count) {
    return 'תיקו — $count לכל צד.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'ניצחתם $you–$cpu.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'המחשב ניצח $cpu–$you.';
  }

  @override
  String get g38Passed => 'למחשב לא היה מהלך — שוב תורכם.';

  @override
  String get g38DrawBanner => 'הלוח התחלק שווה בשווה';

  @override
  String get g38Won => 'סיימתם עם יותר דיסקיות';

  @override
  String get g38Lost => 'המחשב סיים עם יותר דיסקיות';

  @override
  String get g38BlackDisc => 'דיסקית שחורה';

  @override
  String get g38WhiteDisc => 'דיסקית לבנה';

  @override
  String get g38Playable => 'אפשר לשחק';

  @override
  String get g39Objective => 'מצאו את המהלך שמביא למט. הלבן תמיד מתחיל.';

  @override
  String get g39Rule1 =>
      'הקישו על אחד הכלים שלכם, ואז על המקום שאליו הוא יזוז.';

  @override
  String get g39Rule2 => 'המשבצות שהוא יכול להגיע אליהן באופן חוקי מסומנות.';

  @override
  String get g39Rule3 =>
      'מט במהלך 1 דורש מהלך אחד; מט במהלכים 2 דורש מהלך נוסף אחרי תגובת השחור.';

  @override
  String get g39Rule4 => 'כל מהלך שבאמת נותן מט מתקבל, לא רק תשובה אחת שמורה.';

  @override
  String get g39Tip1 =>
      'חפשו קודם שחים, ואז שאלו על איזה מהם המלך לא יכול לענות.';

  @override
  String get g39Tip2 =>
      'מלך בלי משבצות בריחה לעתים קרובות מקבל מט מכלי כשהכלים שלו עצמו חוסמים אותו.';

  @override
  String get g39Tip3 => 'אם תרצו לראות, לחצן החשיפה משחק את הפתרון עד הסוף.';

  @override
  String get g39Solved => 'מט — כל הכבוד.';

  @override
  String get g39FinishIt => 'עכשיו סיימו.';

  @override
  String g39Replied(Object move) {
    return 'השחור שיחק $move. עכשיו סיימו.';
  }

  @override
  String get g39Wrong => 'לא זה — נסו שוב.';

  @override
  String get g39Puzzles => 'חידות';

  @override
  String g39AllOption(Object count) {
    return 'כל החידות ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'מט במהלך אחד ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'מט בשני מהלכים — קשה יותר ($count)';
  }

  @override
  String get g39Reveal => 'חשיפת הפתרון';

  @override
  String get g39MateIn1 => 'מט במהלך אחד';

  @override
  String get g39MateIn2 => 'מט בשני מהלכים';

  @override
  String get commonPuzzlePrevious => 'החידה הקודמת';

  @override
  String get commonPuzzleNext => 'החידה הבאה';

  @override
  String g39Title1(Object piece) {
    return 'מט במהלך 1 — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return 'מט במהלכים 2 — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'כלי מפתח: $piece ב־$square. אחד המהלכים שלו מסיים מיד.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'כלי מפתח: $piece ב־$square. התחילו בו — כל תגובה של השחור נופלת למט.';
  }

  @override
  String get g39King => 'מלך';

  @override
  String get g39Queen => 'מלכה';

  @override
  String get g39Rook => 'צריח';

  @override
  String get g39Bishop => 'רץ';

  @override
  String get g39Knight => 'פרש';

  @override
  String get g39Pawn => 'רגלי';

  @override
  String get g39WhiteKing => 'מלך לבן';

  @override
  String get g39WhiteQueen => 'מלכה לבנה';

  @override
  String get g39WhiteRook => 'צריח לבן';

  @override
  String get g39WhiteBishop => 'רץ לבן';

  @override
  String get g39WhiteKnight => 'פרש לבן';

  @override
  String get g39WhitePawn => 'רגלי לבן';

  @override
  String get g39BlackKing => 'מלך שחור';

  @override
  String get g39BlackQueen => 'מלכה שחורה';

  @override
  String get g39BlackRook => 'צריח שחור';

  @override
  String get g39BlackBishop => 'רץ שחור';

  @override
  String get g39BlackKnight => 'פרש שחור';

  @override
  String get g39BlackPawn => 'רגלי שחור';

  @override
  String get g40Objective =>
      'קחו את כל הכלים של המחשב, או השאירו אותו בלי מהלך.';

  @override
  String get g40Rule1 => 'אתם באדום ומשחקים ראשונים, במעלה הלוח.';

  @override
  String get g40Rule2 => 'הכלים זזים משבצת אחת באלכסון אל משבצת כהה.';

  @override
  String get g40Rule3 => 'דלגו מעל כלי אויב סמוך כדי לאכול אותו.';

  @override
  String get g40Rule4 => 'האכילה היא חובה — אם יש דילוג, חייבים לבצע אותו.';

  @override
  String get g40Rule5 => 'דילוג שאפשר להמשיך חייב להימשך, באותו תור.';

  @override
  String get g40Rule6 =>
      'כלי שמגיע לשורה הרחוקה מוכתר למלך, ומלך זז לשני הכיוונים.';

  @override
  String get g40Tip1 =>
      'בגלל שהאכילה היא חובה, הקרבת כלי יכולה לגרור את המחשב למקום שלא רצה.';

  @override
  String get g40Tip2 => 'שמירה על השורה האחורית מונעת מהמחשב להכתיר.';

  @override
  String get g40Tip3 =>
      'אם אין אכילה או מהלך של כלי רגיל במשך 80 תורות, המשחק הוא תיקו.';

  @override
  String get g40DrawStatus => 'תיקו — אין התקדמות כבר זמן מה.';

  @override
  String get g40KeepJumping => 'המשיכו לדלג — חובה.';

  @override
  String get g40MustCapture => 'חובה לאכול.';

  @override
  String get g40YourTurn => 'תורכם — אתם באדום.';

  @override
  String get g40DrawBanner => 'אף צד לא הצליח להתקדם';

  @override
  String get g40Won => 'ניקיתם את הלוח';

  @override
  String get g40Lost => 'המחשב ניקה את הלוח';

  @override
  String get g40RedPiece => 'כלי אדום';

  @override
  String get g40RedKing => 'מלך אדום';

  @override
  String get g40BlackPiece => 'כלי שחור';

  @override
  String get g40BlackKing => 'מלך שחור';

  @override
  String get g40Movable => 'יכול לזוז';

  @override
  String commonColumn(Object column) {
    return 'עמודה $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'עמודה $column, קלף $position';
  }

  @override
  String get commonFaceDown => 'הפוך';

  @override
  String commonFoundation(Object suit) {
    return 'ערימת יעד $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$rank $suit';
  }

  @override
  String get commonRankAce => 'אס';

  @override
  String get commonRankJack => 'נסיך';

  @override
  String get commonRankQueen => 'מלכה';

  @override
  String get commonRankKing => 'מלך';

  @override
  String get commonSuitSpades => 'עלה';

  @override
  String get commonSuitHearts => 'לב';

  @override
  String get commonSuitDiamonds => 'יהלום';

  @override
  String get commonSuitClubs => 'תלתן';

  @override
  String get commonHome => 'ביעד';

  @override
  String get commonNewDeal => 'חלוקה חדשה';

  @override
  String get commonAllFoundations => 'כל ארבע ערימות היעד הושלמו.';

  @override
  String get commonTapDestination => 'הקישו על המקום שאליו הקלף יעבור.';

  @override
  String get commonHint => 'רמז';

  @override
  String get commonOpponent => 'יריב';

  @override
  String commonPlayingLevel(Object level) {
    return 'רמה נוכחית: $level';
  }

  @override
  String get commonNotRecordedHint => 'לא נרשם — השתמשתם ברמז';

  @override
  String get commonLeft => 'נותרו';

  @override
  String get commonGiven => 'נתון';

  @override
  String get commonPlayable => 'אפשר לשחק';

  @override
  String get g41Objective => 'נקו את כל 144 האריחים בלקיחת זוגות תואמים.';

  @override
  String get g41Rule1 =>
      'אריח פנוי כשאין עליו דבר והצד השמאלי או הימני שלו פתוח.';

  @override
  String get g41Rule2 => 'הקישו על שני אריחים פנויים מאותו סוג כדי לקחת אותם.';

  @override
  String get g41Rule3 => 'כל פרח תואם לכל פרח אחר, וכל עונה לכל עונה.';

  @override
  String get g41Rule4 => 'ערבוב מחלק מחדש את האריחים שנותרו כשנגמרים המהלכים.';

  @override
  String get g41Tip1 =>
      'אפשר לנקות כל חלוקה, אבל לא כל מהלך חוקי מוביל לניצחון.';

  @override
  String get g41Tip2 =>
      'קחו קודם אריחים מלמעלה ומהקצוות — הם משחררים הכי הרבה.';

  @override
  String get g41Tip3 =>
      'אם נתקעתם, ביטול מחזיר אחורה; רמז מראה זוג שעדיין מוביל לסיום.';

  @override
  String get g41Cleared => 'הלוח נוקה.';

  @override
  String get g41NoMovesUndo => 'לא נשארו מהלכים — בטלו או ערבבו.';

  @override
  String get g41NoMovesShuffle => 'לא נשארו מהלכים — ערבבו כדי להמשיך.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשארו $count אריחים.',
      two: 'נשארו שני אריחים.',
      one: 'נשאר אריח אחד.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'ערבוב';

  @override
  String get g41Shuffles => 'ערבובים';

  @override
  String get g41NoShuffle => 'נוקה בלי ערבוב';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נוקה עם $count ערבובים',
      two: 'נוקה עם שני ערבובים',
      one: 'נוקה עם ערבוב אחד',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'אריח $slot';
  }

  @override
  String get g41Free => 'פנוי';

  @override
  String get g41Blocked => 'חסום';

  @override
  String get g41Hinted => 'מומלץ';

  @override
  String g41Circles(Object number) {
    return 'עיגולים $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'במבוק $number';
  }

  @override
  String g41Characters(Object number) {
    return 'סימניות $number';
  }

  @override
  String get g41WindEast => 'רוח מזרחית';

  @override
  String get g41WindSouth => 'רוח דרומית';

  @override
  String get g41WindWest => 'רוח מערבית';

  @override
  String get g41WindNorth => 'רוח צפונית';

  @override
  String get g41DragonRed => 'דרקון אדום';

  @override
  String get g41DragonGreen => 'דרקון ירוק';

  @override
  String get g41DragonWhite => 'דרקון לבן';

  @override
  String g41Flower(Object number) {
    return 'פרח $number';
  }

  @override
  String g41Season(Object number) {
    return 'עונה $number';
  }

  @override
  String get g42Objective => 'בנו את כל ארבע ערימות היעד מאס ועד מלך.';

  @override
  String get g42Rule1 =>
      'הקישו על קלף כדי להרים אותו, ואז על היעד. ביטול מחזיר מהלך; הוא נספר כמהלך בעצמו.';

  @override
  String get g42Rule2 => 'בעמודות, הקלפים נערמים בסדר יורד ובצבעים מתחלפים.';

  @override
  String get g42Rule3 => 'רק מלך יכול לפתוח עמודה ריקה.';

  @override
  String get g42Rule4 => 'רצף קלפים זז יחד רק אם הוא כבר בסדר.';

  @override
  String get g42Rule5 =>
      'הקישו על הקופה כדי להפוך קלף — או שלושה בבת אחת, כשרק העליון שמיש, אם תבחרו בתפריט שליפת שלושה. הקופה מתמלאת מחדש כשהיא נגמרת.';

  @override
  String get g42Tip1 => 'הפכו את הקלפים ההפוכים מוקדם — עמודה קבורה היא נטל.';

  @override
  String get g42Tip2 =>
      'שליחת קלף לערימת יעד מוקדם מדי עלולה לתקוע את הקלף שהיה זקוק לו. תמיד אפשר להוריד אותו בחזרה.';

  @override
  String get g42Tip3 => 'כשכל הקלפים גלויים, אפשר להשלים אוטומטית.';

  @override
  String get g42EveryCardUp => 'כל הקלפים גלויים — השלימו.';

  @override
  String g42HomeCount(Object count) {
    return '$count מתוך 52 ביעד.';
  }

  @override
  String get g42Draw => 'שליפה';

  @override
  String get g42DrawOne => 'שליפת קלף אחד';

  @override
  String get g42DrawThree => 'שליפת שלושה — קשה יותר';

  @override
  String get g42Finish => 'השלמה';

  @override
  String get g42StockRecycle => 'הקופה ריקה, הקישו למילוי';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'קופה, $count קלפים',
      two: 'קופה, שני קלפים',
      one: 'קופה, קלף אחד',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'ערימת השלכה';

  @override
  String get g43Objective => 'בנו את כל ארבע ערימות היעד מאס ועד מלך.';

  @override
  String get g43Rule1 => 'כל הקלפים גלויים מההתחלה — שום דבר לא מוסתר.';

  @override
  String get g43Rule2 => 'ביטול מחזיר מהלך; הוא נספר כמהלך בעצמו.';

  @override
  String get g43Rule3 => 'בעמודות, הקלפים נערמים בסדר יורד ובצבעים מתחלפים.';

  @override
  String get g43Rule4 => 'כל קלף יכול לפתוח עמודה ריקה.';

  @override
  String get g43Rule5 => 'תא פנוי מחזיק קלף אחד.';

  @override
  String get g43Rule6 =>
      'רצף זז רק אם התאים הפנויים יכולים להעביר אותו קלף אחר קלף.';

  @override
  String get g43Tip1 =>
      'מגבלת ההזזה היא (תאים פנויים + 1) × 2 על כל עמודה ריקה, ולכן שמירה על תאים פנויים היא מה שמאפשר לזוז בכלל.';

  @override
  String get g43Tip2 =>
      'ריקון עמודה שווה יותר ממה שנדמה — הוא מכפיל את מה שאפשר להעביר.';

  @override
  String get g43Tip3 =>
      'כמעט כל חלוקה פתירה, אז מבוי סתום הוא לרוב פנייה שגויה ולא מזל רע.';

  @override
  String get g43NoMoves => 'לא נשארו מהלכים — חלקו מחדש.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'בידכם $count קלפים — הקישו על יעד.',
      two: 'בידכם שני קלפים — הקישו על יעד.',
      one: 'בידכם קלף אחד — הקישו על יעד.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'אפשר להזיז $count קלפים בבת אחת.',
      two: 'אפשר להזיז שני קלפים בבת אחת.',
      one: 'אפשר להזיז קלף אחד בבת אחת.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'תא פנוי $number';
  }

  @override
  String get g44Objective =>
      'בנו שמונה רצפים ממלך עד אס. כל רצף שהושלם יוצא מהלוח.';

  @override
  String get g44Rule1 =>
      'הניחו קלף על קלף שגבוה ממנו בדרגה אחת בדיוק — 7 הולך על 8.';

  @override
  String get g44Rule2 => 'רצף יורד זז כיחידה אחת אם שום דבר לא מונח עליו.';

  @override
  String get g44Rule3 => 'כל קלף יכול לפתוח עמודה ריקה.';

  @override
  String get g44Rule4 => 'חלוקה מוסיפה קלף לכל עמודה, אבל רק כשאין עמודה ריקה.';

  @override
  String get g44Rule5 => 'חשיפת קלף הפוך הופכת אותו.';

  @override
  String get g44Tip1 =>
      'רוקנו עמודה כשאפשר — זה המקום היחיד שבו מלך יכול לשבת.';

  @override
  String get g44Tip2 =>
      'לפני חלוקה, בדקו שכל עמודה יכולה לקלוט את הקלף שהיא עומדת לקבל; קשה להתאושש מחלוקה שאי אפשר להשתמש בה.';

  @override
  String get g44Tip3 =>
      'ביטול הוא ללא הגבלה עד החלוקה האחרונה, כך שניסוי לא עולה כלום.';

  @override
  String get g44AllRuns => 'כל שמונת הרצפים הושלמו.';

  @override
  String get g44HoldingOne => 'בידכם קלף — הקישו על היעד.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'בידכם $count קלפים — הקישו על היעד.',
      two: 'בידכם שני קלפים — הקישו על היעד.',
      one: 'בידכם קלף אחד — הקישו על היעד.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'לא נשארו מהלכים ואין מה לבטל.';

  @override
  String get g44FillEmpty => 'מלאו את העמודה הריקה לפני החלוקה.';

  @override
  String get g44NoMoves => 'לא נשארו מהלכים — בטלו או חלקו מחדש.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשארו $count חלוקות',
      two: 'נשארו שתי חלוקות',
      one: 'נשארה חלוקה אחת',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קלפים הפוכים.',
      two: 'שני קלפים הפוכים.',
      one: 'קלף הפוך אחד.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'רצפים';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return 'הושלמו $done מתוך $total רצפים';
  }

  @override
  String g44Deal(Object count) {
    return 'חלוקה ($count)';
  }

  @override
  String get g44CanDrop => 'אפשר להניח כאן';

  @override
  String get g45Objective => 'סיימו עם יותר אבנים במאגר שלכם מאשר ליריב.';

  @override
  String get g45Rule1 => 'הקישו על אחת משש הגומות שלכם כדי להרים את האבנים.';

  @override
  String get g45Rule2 =>
      'מפזרים אבן בכל גומה נגד כיוון השעון, גם למאגר שלכם אבל אף פעם לא למאגר היריב.';

  @override
  String get g45Rule3 => 'אם האבן האחרונה נוחתת במאגר שלכם, אתם משחקים שוב.';

  @override
  String get g45Rule4 =>
      'אם היא נוחתת בגומה ריקה בצד שלכם, אתם לוכדים אותה ואת כל מה שבגומה שממול.';

  @override
  String get g45Rule5 => 'כשלצד אחד נגמרות האבנים, הצד השני שומר את מה שנשאר.';

  @override
  String get g45Tip1 =>
      'תורות חינם יכולים להשתרשר — חפשו גומה שמספר האבנים בה מגיע בדיוק למאגר, ואז חפשו שוב.';

  @override
  String get g45Tip2 => 'גומה ריקה בצד שלכם היא מלכודת שמחכה ללכידה.';

  @override
  String get g45Tip3 => 'שימו לב מה מהלך משאיר מול הגומות הריקות של היריב.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'ניצחתם $you–$opponent.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'היריב ניצח $opponent–$you.';
  }

  @override
  String g45Draw(Object count) {
    return 'תיקו, $count לכל צד.';
  }

  @override
  String get g45Thinking => 'היריב חושב…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נלכדו $count אבנים.',
      two: 'נלכדו שתי אבנים.',
      one: 'נלכדה אבן אחת.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'תור חינם — שחקו שוב.';

  @override
  String get g45OpponentFreeTurn => 'היריב זכה בתור חינם.';

  @override
  String get g45YourTurn => 'תורכם — הקישו על אחת הגומות שלכם.';

  @override
  String g45OpponentPit(Object number) {
    return 'גומת יריב $number';
  }

  @override
  String g45YourPit(Object number) {
    return 'גומה שלכם $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, $count אבנים',
      two: '$place, שתי אבנים',
      one: '$place, אבן אחת',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'המאגר שלכם';

  @override
  String get g45OpponentStore => 'מאגר היריב';

  @override
  String get g46Objective => 'העבירו את כל הערימה למוט אחר.';

  @override
  String get g46Rule1 =>
      'הקישו על מוט כדי להרים את הדיסקית העליונה, ואז על היעד.';

  @override
  String get g46Rule2 => 'מזיזים רק דיסקית אחת בכל פעם.';

  @override
  String get g46Rule3 => 'דיסקית לעולם לא מונחת על דיסקית קטנה ממנה.';

  @override
  String get g46Rule4 => 'סיום באחד משני המוטות האחרים נחשב.';

  @override
  String get g46Tip1 =>
      '‏N דיסקיות דורשות לכל הפחות 2^N − 1 מהלכים: 7 לשלוש, 63 לשש.';

  @override
  String get g46Tip2 =>
      'כדי להזיז N דיסקיות צריך קודם לפנות N−1 מהדרך, וזו כל החידה במשפט אחד.';

  @override
  String get g46Tip3 => 'ביטול הוא חינם — הוא מוריד את המהלך גם מהספירה.';

  @override
  String g46SolvedPerfect(Object count) {
    return 'נפתר. מהלכים: $count — המינימום האפשרי.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return 'נפתר. מהלכים: $moves, מיותרים: $wasted.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'נסו את דיסקית $disc: $from → $to.';
  }

  @override
  String get g46TapPeg => 'הקישו על מוט כדי להניח אותה.';

  @override
  String g46MovesLeft(Object count) {
    return 'לפחות $count מהלכים מכאן.';
  }

  @override
  String get g46BestPossible => 'הכי טוב';

  @override
  String g46PerfectBanner(Object count) {
    return 'מושלם — מהלכים: $count';
  }

  @override
  String g46FewestFor(Object count) {
    return 'המינימום האפשרי לדיסקיות: $count';
  }

  @override
  String g46FewestIs(Object count) {
    return '$count הוא המינימום האפשרי';
  }

  @override
  String get g46Discs => 'דיסקיות';

  @override
  String g46Peg(Object name) {
    return 'מוט $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'דיסקיות $list';
  }

  @override
  String get g46HintTarget => 'יעד הרמז';

  @override
  String get g47Objective =>
      'לכו מהפינה השמאלית העליונה אל הכוכב שבימנית התחתונה.';

  @override
  String get g47Rule1 =>
      'החליקו על המבוך, או השתמשו בחצים, כדי לזוז משבצת אחת.';

  @override
  String get g47Rule2 => 'קירות חוסמים את הדרך — אפשר לעבור רק דרך פתח.';

  @override
  String get g47Rule3 => 'בכל מבוך יש בדיוק מסלול אחד בין כל שתי משבצות.';

  @override
  String get g47Rule4 => 'גם צעדים אחורה נספרים, כך שפנייה שגויה עולה פעמיים.';

  @override
  String get g47Tip1 =>
      'הרמז מראה את המהלך הבא במסלול הקצר ביותר מהמקום שבו אתם, לא מההתחלה.';

  @override
  String get g47Tip2 => 'ריצה עם רמז לא נרשמת כשיא.';

  @override
  String get g47Tip3 =>
      'הליכה לאורך קיר בצד אחד תמיד מוציאה ממבוך מושלם, אם כי לרוב לא בדרך הקצרה.';

  @override
  String g47SolvedPerfect(Object count) {
    return 'נפתר. צעדים: $count — המינימום האפשרי.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return 'נפתר. צעדים: $steps, ואפשר היה $optimal.';
  }

  @override
  String get g47RouteShown => 'המסלול מוצג.';

  @override
  String get g47KeepGoing => 'המשיכו.';

  @override
  String g47TryMoving(Object direction) {
    return 'נסו לזוז $direction.';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'לפחות $count צעדים מכאן.';
  }

  @override
  String get g47BackToStart => 'חזרה להתחלה';

  @override
  String get g47Steps => 'צעדים';

  @override
  String get g47Shortest => 'הקצר';

  @override
  String g47PerfectBanner(Object count) {
    return 'מסלול מושלם — צעדים: $count';
  }

  @override
  String g47SolvedBanner(Object count) {
    return 'נפתר. צעדים: $count';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'המסלול הקצר ביותר: $count צעדים';
  }

  @override
  String get g47NewMaze => 'מבוך חדש';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'מבוך, $size על $size. אתם בשורה $row, עמודה $col. מרחק מהיעד בצעדים: $steps.';
  }

  @override
  String get g47Solve => 'פתרון';

  @override
  String g47Move(Object direction) {
    return 'לזוז $direction';
  }

  @override
  String get g47Blocked => 'חסום';

  @override
  String get g48Objective =>
      'צפו בשני אלגוריתמי חיפוש מוצאים את הדרך הקצרה באותה רשת, וראו כמה שונה הם עובדים.';

  @override
  String get g48Rule1 =>
      'גררו על הרשת כדי לצייר קירות, או הקישו על קיר כדי להסיר אותו.';

  @override
  String get g48Rule2 => 'הפינה הירוקה היא ההתחלה והאדומה היא היעד.';

  @override
  String get g48Rule3 => 'חיפוש לרוחב מתפשט באופן שווה לכל כיוון.';

  @override
  String get g48Rule4 =>
      '‏A* משתמש במרחק שנותר כמדריך, ולכן הוא מכוון אל היעד.';

  @override
  String get g48Rule5 =>
      'שניהם תמיד מחזירים מסלול קצר ביותר — ההבדל הוא בכמות העבודה הדרושה למציאתו.';

  @override
  String get g48Tip1 =>
      'הריצו את שניהם על אותה רשת כדי לראות את ההבדל: A* בודק לרוב קצת יותר מחצי מהמשבצות.';

  @override
  String get g48Tip2 =>
      'חסמו מסדרון ו־A* מאבד את היתרון — הניחוש עוזר רק כשהקו הישר נכון בערך.';

  @override
  String get g48Tip3 =>
      'ברשתות אקראיות תמיד נשאר מסלול פתוח, כך שחיפוש לא נכשל אלא אם סגרתם אותו בעצמכם.';

  @override
  String get g48Searching => 'מחפש…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'ציירו קירות, ואז הפעילו $algorithm.';
  }

  @override
  String get g48NoRouteRemove => 'אין מסלול — הסירו קיר או ערבבו מחדש.';

  @override
  String get g48NoRoute => 'אין מסלול אל היעד.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm בדק $count משבצות פחות לעומת $other.';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm בדק $count משבצות יותר לעומת $other.';
  }

  @override
  String get g48Same => 'שניהם בדקו אותו מספר משבצות.';

  @override
  String g48Found(Object steps, Object cells) {
    return 'נמצא מסלול. צעדים: $steps, משבצות שנבדקו: $cells.';
  }

  @override
  String get g48LookedAt => 'נבדקו';

  @override
  String get g48Route => 'מסלול';

  @override
  String get g48BestAStar => 'שיא A*';

  @override
  String g48Run(Object algorithm) {
    return 'הפעלת $algorithm';
  }

  @override
  String get g48Random => 'אקראי';

  @override
  String get g48Clear => 'ניקוי';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm: משבצות שנבדקו $cells, צעדים במסלול $steps';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: משבצות $cells · צעדים $steps';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'רשת, קירות: $walls. משבצות שנבדקו: $cells.';
  }

  @override
  String get g48NoRouteShown => 'לא מוצג מסלול.';

  @override
  String g48RouteOf(Object steps) {
    return 'מסלול, צעדים: $steps.';
  }

  @override
  String get g48BfsDesc => 'חוקר באופן שווה לכל הכיוונים.';

  @override
  String get g48AStarDesc => 'מכוון אל היעד לפי מרחק מנהטן.';

  @override
  String get g49Objective =>
      'חברו את כל האיים בגשרים כך שלכל אי יהיה בדיוק המספר שלו, וכולם יהיו מחוברים לקבוצה אחת.';

  @override
  String get g49Rule1 => 'הקישו על אי, ואז על אי אחר, כדי לבנות גשר ביניהם.';

  @override
  String get g49Rule2 =>
      'הקישו שוב על אותו זוג לגשר כפול, ופעם נוספת כדי למחוק.';

  @override
  String get g49Rule3 => 'הגשרים ישרים, לרוחב או לאורך — אף פעם לא באלכסון.';

  @override
  String get g49Rule4 => 'גשרים לא יכולים להצטלב או לעבור מעל אי.';

  @override
  String get g49Rule5 => 'אי הושלם כשמספר הגשרים שלו תואם למספר שעליו.';

  @override
  String get g49Tip1 =>
      'אי עם 8 חייב שני גשרים בכל ארבעת הכיוונים, ולכן תמיד בטוח לצייר אותם קודם.';

  @override
  String get g49Tip2 =>
      'אי עם 1 ליד אי עם 1 לעולם לא יחוברו — זה ינתק את הזוג מכל השאר.';

  @override
  String get g49Tip3 =>
      'להשלים כל מספר לא מספיק: כל האיים חייבים להתחבר לקבוצה אחת.';

  @override
  String get g49Building => 'בונים חידה…';

  @override
  String get g49Connected => 'כל האיים מחוברים.';

  @override
  String g49NeedsMore(Object count) {
    return 'הקישו על אי נוסף. גשרים שחסרים לאי הזה: $count.';
  }

  @override
  String get g49IslandDone => 'האי הזה הושלם. הקישו על אחר כדי לחבר במקום אחר.';

  @override
  String get g49NotConnected => 'כל המספרים התקיימו, אבל לא כל האיים מחוברים.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count איים עדיין צריכים גשרים.',
      two: 'שני איים עדיין צריכים גשרים.',
      one: 'אי אחד עדיין צריך גשרים.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'מחיקת גשרים';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'אי בשורה $row, עמודה $col, צריך $needed, יש $built';
  }

  @override
  String get g49Done => 'הושלם';

  @override
  String get g50Objective => 'מלאו כל משבצת ריקה ב־0 או 1 בלי להפר כלל.';

  @override
  String get g50Rule1 => 'הקישו על משבצת כדי להחליף: ריק, 0, 1, ושוב ריק.';

  @override
  String get g50Rule2 =>
      'אסור ששלוש ספרות זהות יהיו זו ליד זו, לרוחב או לאורך.';

  @override
  String get g50Rule3 => 'בכל שורה ועמודה יש מספר שווה של 0 ושל 1.';

  @override
  String get g50Rule4 => 'אין שתי שורות זהות, ואין שתי עמודות זהות.';

  @override
  String get g50Rule5 => 'ספרות נתונות מוצללות ואי אפשר לשנות אותן.';

  @override
  String get g50Tip1 => 'זוג כמו 0 0 מחייב 1 משני הצדדים — זה המהלך לחפש קודם.';

  @override
  String get g50Tip2 =>
      'רווח בין שתי ספרות זהות, 1 _ 1, חייב לקבל את הספרה השנייה.';

  @override
  String get g50Tip3 => 'כשלשורה כבר יש את כל ה־1, כל משבצת שנותרה היא 0.';

  @override
  String get g50AllRules => 'כל הכללים מתקיימים.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count משבצות מפרות כלל.',
      two: 'שתי משבצות מפרות כלל.',
      one: 'משבצת אחת מפרה כלל.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'הרשת מלאה אבל משהו לא בסדר.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשארו $count משבצות למלא.',
      two: 'נשארו שתי משבצות למלא.',
      one: 'נשארה משבצת אחת למלא.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'הסתרת טעויות';

  @override
  String get commonShowMistakes => 'הצגת טעויות';

  @override
  String get commonClearEntries => 'מחיקת מה שהזנתי';

  @override
  String get commonRevealCell => 'חשיפת משבצת';

  @override
  String get commonBreaksRule => 'מפר כלל';

  @override
  String get g51Objective =>
      'גלו איזה בית מחזיק כל ערך בכל קטגוריה — ואז ענו על השאלה.';

  @override
  String get g51Rule1 => 'הבתים עומדים בשורה, ממוספרים מ־1 משמאל.';

  @override
  String get g51Rule2 =>
      'הקלאסית היא חידת חמשת הבתים המפורסמת. קל, בינוני וקשה מגישים בכל פעם חידה חדשה של 3, 4 או 5 בתים.';

  @override
  String get g51Rule3 =>
      'כל ערך מופיע בבית אחד בדיוק, כך שאין ערך שחוזר בשורה ברשת.';

  @override
  String get g51Rule4 => 'הקישו על משבצת כדי לעבור בין הערכים של הקטגוריה.';

  @override
  String get g51Rule5 => 'הרמזים מספיקים כדי לקבוע סידור אחד ויחיד.';

  @override
  String get g51Tip1 =>
      'הרמזים הנורווגי גר בבית הראשון ובבית האמצעי שותים חלב קובעים כל אחד משבצת מיד — התחילו שם.';

  @override
  String get g51Tip2 => 'ליד פירושו מכל צד; מיד משמאל — לא.';

  @override
  String get g51Tip3 =>
      'רשימת הרמזים תמיד במרחק הקשה, והיא מדגישה את אלה שהרשת שלכם סותרת כרגע.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count רמזים נסתרים.',
      two: 'שני רמזים נסתרים.',
      one: 'רמז אחד נסתר.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => 'ערך משמש פעמיים באותה שורה.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשארו $count משבצות לפענוח.',
      two: 'נשארו שתי משבצות לפענוח.',
      one: 'נשארה משבצת אחת לפענוח.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'חידה';

  @override
  String get g51ClassicOption => 'קלאסית (5 בתים)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level ($houses בתים, חדשה בכל פעם)';
  }

  @override
  String get g51ClearGrid => 'ניקוי הרשת';

  @override
  String get g51StopChecking => 'הפסקת הבדיקה';

  @override
  String get g51CheckWork => 'בדיקת הפתרון שלי';

  @override
  String get g51StartOver => 'מההתחלה';

  @override
  String get g51NewRiddle => 'חידה חדשה';

  @override
  String get g51ClassicLine => 'חידה קלאסית · 5 בתים';

  @override
  String g51SizeLine(Object level, Object houses) {
    return 'חידה: $level · $houses בתים';
  }

  @override
  String get g51Grid => 'רשת';

  @override
  String get g51Clues => 'רמזים';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'רמז $number. $clue';
  }

  @override
  String get g51Contradicts => 'הרשת שלכם סותרת את זה.';

  @override
  String g51House(Object number) {
    return 'בית $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, בית $house';
  }

  @override
  String get g51UsedTwice => 'בשימוש כפול';

  @override
  String get g51Wrong => 'שגוי';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return '$who גר בבית $house.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$a הוא $b.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return 'מיד מימין לביתו של $a גר $b.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return '$a הוא שכן של $b.';
  }

  @override
  String g51Question(Object who) {
    return 'מי הוא $who?';
  }

  @override
  String get g51ClassicQuestion => 'למי יש את הדג?';

  @override
  String get g51Classic1 => 'הבריטי גר בבית האדום.';

  @override
  String get g51Classic2 => 'השוודי מגדל כלבים.';

  @override
  String get g51Classic3 => 'הדני שותה תה.';

  @override
  String get g51Classic4 => 'הבית הירוק נמצא מיד משמאל לבית הלבן.';

  @override
  String get g51Classic5 => 'בעל הבית הירוק שותה קפה.';

  @override
  String get g51Classic6 => 'מי שמעשן Marlboro מגדל ציפורים.';

  @override
  String get g51Classic7 => 'בעל הבית הצהוב מעשן Dunhill.';

  @override
  String get g51Classic8 => 'האיש שבבית האמצעי שותה חלב.';

  @override
  String get g51Classic9 => 'הנורווגי גר בבית הראשון.';

  @override
  String get g51Classic10 => 'מי שמעשן Blend גר ליד בעל החתול.';

  @override
  String get g51Classic11 => 'מי שמגדל סוסים גר ליד מעשן Dunhill.';

  @override
  String get g51Classic12 => 'מעשן BlueMaster שותה בירה.';

  @override
  String get g51Classic13 => 'הגרמני מעשן Prince.';

  @override
  String get g51Classic14 => 'הנורווגי גר ליד הבית הכחול.';

  @override
  String get g51Classic15 => 'למעשן Blend יש שכן ששותה מים.';

  @override
  String get g51CatNationality => 'לאום';

  @override
  String get g51CatColour => 'צבע';

  @override
  String get g51CatPet => 'חיית מחמד';

  @override
  String get g51CatDrink => 'משקה';

  @override
  String get g51CatHobby => 'תחביב';

  @override
  String get g51CatSmoke => 'סיגריות';

  @override
  String get g51VBrit => 'בריטי';

  @override
  String get g51VSwede => 'שוודי';

  @override
  String get g51VDane => 'דני';

  @override
  String get g51VNorwegian => 'נורווגי';

  @override
  String get g51VGerman => 'גרמני';

  @override
  String get g51VItalian => 'איטלקי';

  @override
  String get g51VRed => 'אדום';

  @override
  String get g51VGreen => 'ירוק';

  @override
  String get g51VWhite => 'לבן';

  @override
  String get g51VYellow => 'צהוב';

  @override
  String get g51VBlue => 'כחול';

  @override
  String get g51VOrange => 'כתום';

  @override
  String get g51VDog => 'כלב';

  @override
  String get g51VCat => 'חתול';

  @override
  String get g51VBird => 'ציפור';

  @override
  String get g51VHorse => 'סוס';

  @override
  String get g51VFish => 'דג';

  @override
  String get g51VRabbit => 'ארנב';

  @override
  String get g51VTea => 'תה';

  @override
  String get g51VCoffee => 'קפה';

  @override
  String get g51VMilk => 'חלב';

  @override
  String get g51VJuice => 'מיץ';

  @override
  String get g51VWater => 'מים';

  @override
  String get g51VCocoa => 'קקאו';

  @override
  String get g51VBeer => 'בירה';

  @override
  String get g51VChess => 'שחמט';

  @override
  String get g51VPainting => 'ציור';

  @override
  String get g51VGardening => 'גינון';

  @override
  String get g51VCycling => 'אופניים';

  @override
  String get g51VMusic => 'מוזיקה';

  @override
  String get g51VReading => 'קריאה';

  @override
  String get g51PBrit => 'הבריטי';

  @override
  String get g51PSwede => 'השוודי';

  @override
  String get g51PDane => 'הדני';

  @override
  String get g51PNorwegian => 'הנורווגי';

  @override
  String get g51PGerman => 'הגרמני';

  @override
  String get g51PItalian => 'האיטלקי';

  @override
  String get g51PRed => 'האדם שבבית האדום';

  @override
  String get g51PGreen => 'האדם שבבית הירוק';

  @override
  String get g51PWhite => 'האדם שבבית הלבן';

  @override
  String get g51PYellow => 'האדם שבבית הצהוב';

  @override
  String get g51PBlue => 'האדם שבבית הכחול';

  @override
  String get g51POrange => 'האדם שבבית הכתום';

  @override
  String get g51PDog => 'בעל הכלב';

  @override
  String get g51PCat => 'בעל החתול';

  @override
  String get g51PBird => 'בעל הציפור';

  @override
  String get g51PHorse => 'בעל הסוס';

  @override
  String get g51PFish => 'בעל הדג';

  @override
  String get g51PRabbit => 'בעל הארנב';

  @override
  String get g51PTea => 'שותה התה';

  @override
  String get g51PCoffee => 'שותה הקפה';

  @override
  String get g51PMilk => 'שותה החלב';

  @override
  String get g51PJuice => 'שותה המיץ';

  @override
  String get g51PWater => 'שותה המים';

  @override
  String get g51PCocoa => 'שותה הקקאו';

  @override
  String get g51PChess => 'שחקן השחמט';

  @override
  String get g51PPainting => 'הצייר';

  @override
  String get g51PGardening => 'הגנן';

  @override
  String get g51PCycling => 'רוכב האופניים';

  @override
  String get g51PMusic => 'המוזיקאי';

  @override
  String get g51PReading => 'הקורא';

  @override
  String get commonClearCell => 'ניקוי המשבצת';

  @override
  String get commonPickCellFirst => 'בחרו קודם משבצת';

  @override
  String get commonRepeated => 'כפול';

  @override
  String commonNumberButton(Object number) {
    return 'מספר $number';
  }

  @override
  String commonNumberCell(Object number) {
    return 'מספר $number';
  }

  @override
  String get g52Objective =>
      'הציבו שני כוכבים בכל שורה, בכל עמודה ובכל אזור מסומן.';

  @override
  String get g52Rule1 =>
      'הקשה אחת על משבצת לכוכב, שוב כדי לפסול אותה, ושוב כדי לנקות.';

  @override
  String get g52Rule2 => 'אסור ששני כוכבים ייגעו — גם לא באלכסון.';

  @override
  String get g52Rule3 =>
      'כל שורה, עמודה ואזור מקבלים בדיוק שני כוכבים, לא יותר.';

  @override
  String get g52Rule4 => 'הנקודות הן הערות שלכם בלבד; הן לא משפיעות על הכללים.';

  @override
  String get g52Tip1 =>
      'אזור שנדחס לשתי שורות חייב להשתמש בשתיהן, ולכן כל משבצת אחרת בשורות האלה נפסלת.';

  @override
  String get g52Tip2 =>
      'כשלשורה יש שני כוכבים, פסלו את השאר — זה לרוב מכריע אזור שכן.';

  @override
  String get g52Tip3 =>
      'כוכב פוסל את כל שמונה המשבצות שסביבו, וזו ההסקה החזקה ביותר בלוח.';

  @override
  String get g52AllStars => 'בכל שורה, עמודה ואזור יש שני כוכבים.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count כוכבים מפרים כלל.',
      two: 'שני כוכבים מפרים כלל.',
      one: 'כוכב אחד מפר כלל.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong => 'כל הכוכבים הוצבו, אבל משהו לא בסדר.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשארו להציב $count כוכבים.',
      two: 'נשארו להציב שני כוכבים.',
      one: 'נשאר להציב כוכב אחד.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'מחיקת הסימונים שלי';

  @override
  String get g52Stars => 'כוכבים';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, $count כוכבים',
      two: '$size×$size, שני כוכבים',
      one: '$size×$size, כוכב אחד',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'חשיפת כוכב';

  @override
  String g52Region(Object region) {
    return 'אזור $region';
  }

  @override
  String get g52Star => 'כוכב';

  @override
  String get g52RuledOut => 'נפסלה';

  @override
  String get g53Objective =>
      'מלאו כל מדחום כך שהמספר ליד כל שורה ועמודה יתאים למספר המשבצות שיש בהן כספית.';

  @override
  String get g53Rule1 =>
      'הכספית עולה מהקצה העגול של הפקעת ולעולם לא משאירה רווח.';

  @override
  String get g53Rule2 =>
      'הקישו על משבצת כדי למלא עד אליה; הקישו שוב כדי לרוקן מתחתיה.';

  @override
  String get g53Rule3 => 'מדחום יכול להישאר ריק, מלא עד הסוף או כל מצב ביניים.';

  @override
  String get g53Rule4 => 'כל משבצת בלוח שייכת למדחום אחד בדיוק.';

  @override
  String get g53Tip1 =>
      'שורה שהרמז שלה שווה לרוחבה חייבת להיות מלאה לגמרי, וזה קובע את תחתית כל מדחום שחוצה אותה.';

  @override
  String get g53Tip2 =>
      'רמז אפס מרוקן כל פקעת בשורה — ופקעת שלא יכולה להתמלא אומרת שגם שום דבר מעליה לא יתמלא.';

  @override
  String get g53Tip3 =>
      'התחילו מהפקעות: הכספית חייבת להגיע למשבצת לפני שמשהו אחריה יתמלא.';

  @override
  String get g53AllMatch => 'כל השורות והעמודות תואמות.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ב־$count שורות או עמודות יש יותר מדי כספית.',
      two: 'בשתי שורות או עמודות יש יותר מדי כספית.',
      one: 'בשורה או עמודה אחת יש יותר מדי כספית.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שורות או עמודות עוד לא תואמות.',
      two: 'שתי שורות או עמודות עוד לא תואמות.',
      one: 'שורה או עמודה אחת עוד לא תואמת.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'ריקון כל המדחומים';

  @override
  String get g53LinesLeft => 'שורות שנותרו';

  @override
  String get g53FillOne => 'מילוי מדחום אחד';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'בעמודה $column צריך $needed, יש $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'בשורה $row צריך $needed, יש $has';
  }

  @override
  String g53Thermometer(Object number) {
    return 'מדחום $number';
  }

  @override
  String get g53Bulb => 'פקעת';

  @override
  String get g53Tip => 'קצה';

  @override
  String get g53Middle => 'אמצע';

  @override
  String get g53Filled => 'מלאה';

  @override
  String get g54Rule2 => 'אסור ששלוש ספרות זהות יהיו יחד, לרוחב או לאורך.';

  @override
  String get g54Rule5 => 'הספרות המוצללות נתונות ואי אפשר לשנות אותן.';

  @override
  String get g54Tip1 => 'זוג כמו 1 1 מחייב 0 משני הצדדים — חפשו אותם קודם.';

  @override
  String get g54Tip2 =>
      'רווח בין ספרות זהות, 0 _ 0, חייב לקבל את הספרה השנייה.';

  @override
  String get g54Tip3 =>
      'כולם מקבלים אותה חידה יומית, כך שחידה שנפתרה נשארת פתורה עד מחר.';

  @override
  String get g54DailyDone => 'החידה של היום נפתרה. מחר תהיה חדשה.';

  @override
  String get g54Today => 'היום';

  @override
  String get g54Daily => 'יומית';

  @override
  String get g54Practice => 'אימון';

  @override
  String g54DailyNumber(Object day) {
    return 'יומית #$day';
  }

  @override
  String get g55Objective =>
      'מלאו את הרשת בגובהי בניינים כך שכל מספר בקצה יתאים למספר הבניינים הנראים מאותו צד.';

  @override
  String get g55Rule1 =>
      'בכל שורה ועמודה כל גובה מ־1 עד גודל הרשת מופיע פעם אחת.';

  @override
  String get g55Rule2 => 'בניין נראה אלא אם עומד לפניו בניין גבוה יותר.';

  @override
  String get g55Rule3 =>
      'הקישו על משבצת, ואז על גובה. הקישו שוב על אותו גובה כדי לנקות.';

  @override
  String get g55Rule4 =>
      'המספרים שמחוץ לרשת סופרים את הבניינים הנראים כשמסתכלים פנימה.';

  @override
  String get g55Tip1 => 'רמז 1 אומר שהבניין הגבוה ביותר נמצא ממש בקצה הזה.';

  @override
  String get g55Tip2 =>
      'רמז ששווה לגודל הרשת אומר שהשורה עולה בהדרגה: 1, 2, 3 וכן הלאה.';

  @override
  String get g55Tip3 =>
      'רמז 2 ברשת 4×4 פוסל את הבניין הגבוה ביותר משתי המשבצות הקרובות לקצה.';

  @override
  String get g55AllClues => 'כל הרמזים תואמים.';

  @override
  String get g55HeightRepeated => 'גובה חוזר בשורה או בעמודה.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שורות או עמודות לא תואמות לרמזים.',
      two: 'שתי שורות או עמודות לא תואמות לרמזים.',
      one: 'שורה או עמודה אחת לא תואמת לרמז.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'בחרו גובה למשבצת הזו.';

  @override
  String g55HeightButton(Object height) {
    return 'גובה $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'גובה $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'רמז עליון $number: אמורים להיראות $clue, כרגע $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'רמז תחתון $number: אמורים להיראות $clue, כרגע $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'רמז שמאלי $number: אמורים להיראות $clue, כרגע $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'רמז ימני $number: אמורים להיראות $clue, כרגע $visible';
  }

  @override
  String get g55NoMatch => 'לא תואם';

  @override
  String get g56Objective =>
      'מלאו את הרשת כך שבכל שורה ועמודה כל ערך מופיע פעם אחת, וכל סימן אי־שוויון בין שתי משבצות מתקיים.';

  @override
  String get g56Rule1 =>
      'בשורה או בעמודה ברשת N×N מופיע כל ערך מ־1 עד N פעם אחת.';

  @override
  String get g56Rule2 => 'הסימנים בין המשבצות מצביעים אל הערך הקטן.';

  @override
  String get g56Rule3 =>
      'הקישו על משבצת, ואז על ערך. הקישו שוב על אותו ערך כדי לנקות.';

  @override
  String get g56Rule4 =>
      'רק חלק מהמשבצות נתונות — הסימנים נושאים את רוב החידה.';

  @override
  String get g56Tip1 =>
      'שרשרת סימנים באותו כיוון קובעת את כל הרצף: ברשת 5×5, a < b < c < d < e יכול להיות רק 1 2 3 4 5.';

  @override
  String get g56Tip2 =>
      'משבצת בצד הגדול של סימן לעולם לא תהיה 1, ומשבצת בצד הקטן לעולם לא תהיה N.';

  @override
  String get g56Tip3 =>
      'כל סימן בחידה נחוץ — אם אפשר להתעלם מאחד, טעיתם איפשהו.';

  @override
  String get g56AllSigns => 'כל הסימנים מתקיימים.';

  @override
  String get g56ValueRepeated => 'ערך חוזר בשורה או בעמודה.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count סימנים נסתרים.',
      two: 'שני סימנים נסתרים.',
      one: 'סימן אחד נסתר.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'בחרו ערך למשבצת הזו.';

  @override
  String g56ValueButton(Object value) {
    return 'ערך $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'ערך $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'סימן בין שורה $row1 עמודה $col1 לבין שורה $row2 עמודה $col2: הראשונה קטנה יותר';
  }

  @override
  String get g56Contradicted => 'נסתר';

  @override
  String get g57Objective =>
      'מלאו את הרשת במספרים מ־1 ומעלה כך שכל מספר ייגע בבא אחריו.';

  @override
  String get g57Rule1 => 'נגיעה כוללת אלכסונים, ולכן למספר יש עד שמונה שכנים.';

  @override
  String get g57Rule2 => 'כל משבצת בשימוש פעם אחת, וכל מספר מופיע פעם אחת.';

  @override
  String get g57Rule3 =>
      'הקישו על משבצת, ואז על מספר. הקישו שוב על אותו מספר כדי לנקות.';

  @override
  String get g57Rule4 => 'המספר הראשון והאחרון תמיד נתונים.';

  @override
  String get g57Tip1 =>
      'התקדמו ממספר נתון החוצה — השכנים שלו הם המקומות היחידים למספר הבא.';

  @override
  String get g57Tip2 =>
      'כששני מספרים נתונים קרובים זה לזה, ספרו את המשבצות ביניהם: צריך לגשר על הפער בדיוק.';

  @override
  String get g57Tip3 =>
      'למשבצת פינה יש רק שלושה שכנים, ולכן השרשרת עוברת לרוב ישר דרכה.';

  @override
  String get g57ChainDone => 'השרשרת שלמה מתחילתה ועד סופה.';

  @override
  String get g57NumberTwice => 'מספר משמש יותר מפעם אחת.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מספרים לא נוגעים בבא אחריהם.',
      two: 'שני מספרים לא נוגעים בבא אחריהם.',
      one: 'מספר אחד לא נוגע בבא אחריו.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'בחרו מספר למשבצת הזו.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשארו $count משבצות — הבא בתור $next.',
      two: 'נשארו שתי משבצות — הבא בתור $next.',
      one: 'נשארה משבצת אחת — הבא בתור $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'כבר הונח';

  @override
  String get g57NextNeeded => 'הבא הנדרש';

  @override
  String get g57NotTouchingNext => 'לא נוגע בבא אחריו';

  @override
  String get g58Objective =>
      'מלאו את הרשת במספרים מ־1 ומעלה כך שכל מספר יהיה ליד הבא אחריו.';

  @override
  String get g58Rule1 => 'ליד פירושו רק לרוחב או לאורך — אלכסונים לא נחשבים.';

  @override
  String get g58Tip1 =>
      'עם ארבעה כיוונים בלבד, למשבצת פינה יש שני שכנים — השרשרת חייבת לפנות שם.';

  @override
  String get g58Tip2 =>
      'בין שני מספרים נתונים שההפרש ביניהם שתיים יש בדיוק משבצת אחת, והיא חייבת לגעת בשניהם.';

  @override
  String get g58Tip3 => 'זהו הידאטו בלי אלכסונים, ולכן כל צעד הרבה יותר מוכרח.';

  @override
  String get g59Objective =>
      'מלאו את הרשת כך שבכל שורה ועמודה תופיע כל ספרה פעם אחת, וכל כלוב יגיע ליעד שלו.';

  @override
  String get g59Rule1 => 'הקישו על משבצת, ואז על ספרה כדי להניח אותה.';

  @override
  String get g59Rule2 =>
      'כלוב הוא קבוצה המוקפת בקו מודגש; בתווית שלו הפעולה מופיעה קודם, כמו ‎+12‎ או ‎×24‎.';

  @override
  String get g59Rule3 => 'חיסור וחילוק עובדים בשני הכיוונים.';

  @override
  String get g59Rule4 => 'כלוב עם מספר בלבד פשוט מכיל את הספרה הזו.';

  @override
  String get g59Tip1 =>
      'לכלוב של שתי משבצות עם מכפלה גדולה יש לרוב רק זוג אחד שמתאים.';

  @override
  String get g59Tip2 =>
      'התחילו במקום שבו כלוב חוצה שורה כמעט מלאה — הכלוב מצמצם את הספרה והשורה פוסלת את השאר.';

  @override
  String get g59Tip3 =>
      'קלקודוקו היא אותה חידה כמו כלובי חשבון, כשהפעולה כתובה קודם.';

  @override
  String get g60Objective =>
      'מלאו כל אזור במספרים מ־1 ועד גודלו, כך שאין שתי משבצות נוגעות עם אותו מספר.';

  @override
  String get g60Rule1 =>
      'אזור של שלוש משבצות מכיל 1, 2 ו־3 — כל אחד בדיוק פעם אחת.';

  @override
  String get g60Rule2 =>
      'נגיעה כוללת אלכסונים, ולכן למספר יש עד שמונה שכנים שבהם אסור לו לחזור.';

  @override
  String get g60Rule4 => 'המספרים הנתונים מודפסים בהדגשה ואי אפשר לשנות אותם.';

  @override
  String get g60Tip1 =>
      'התחילו באזורים הקטנים ביותר. לאזור של שתי משבצות יש רק שני סידורים.';

  @override
  String get g60Tip2 =>
      '1 פוסל את 1 בכל שמונה המשבצות שסביבו, וזה מכריע לא פעם אזור שכן מיד.';

  @override
  String get g60Tip3 => 'כשאזור גדול עוטף אזור קטן, הקטן נפתר בדרך כלל ראשון.';

  @override
  String get g60AllRegions => 'כל האזורים מלאים נכון.';

  @override
  String get g60RepeatedInRegion => 'מספר חוזר בתוך אזור.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count זוגות של משבצות נוגעות חולקים מספר.',
      two: 'שני זוגות של משבצות נוגעות חולקים מספר.',
      one: 'זוג אחד של משבצות נוגעות חולק מספר.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'באזור הזה 1 עד $highest — בחרו אחד.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשארו $count משבצות.',
      two: 'נשארו שתי משבצות.',
      one: 'נשארה משבצת אחת.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'גדול מדי לאזור הזה';

  @override
  String g60Region(Object region, Object size) {
    return 'אזור $region בגודל $size';
  }

  @override
  String get g61Objective =>
      'חלקו את כל הרשת לאזורים, אחד סביב כל נקודה, כך שכל אזור נראה אותו דבר אחרי חצי סיבוב סביב הנקודה שלו.';

  @override
  String get g61Rule1 =>
      'כל משבצת שייכת לאזור אחד בדיוק, ובכל אזור נקודה אחת בדיוק.';

  @override
  String get g61Rule2 =>
      'אזור חייב להישאר זהה אחרי סיבוב של 180° סביב הנקודה שלו.';

  @override
  String get g61Rule3 =>
      'אזור חייב להיות מחובר — משבצות שנוגעות רק בפינה אינן מחוברות.';

  @override
  String get g61Rule4 =>
      'הקישו על משבצת כדי לתת אותה לגלקסיה הקרובה שיכולה לקבל אותה. הקישו שוב כדי לעבור בין האחרות, ולחיצה ארוכה מנקה.';

  @override
  String get g61Tip1 =>
      'כל הקשה תופסת את המשבצת ואת תמונת המראה שלה יחד, כך שתמיד מניחים זוג סימטרי.';

  @override
  String get g61Tip2 =>
      'התחילו בפינות ובקצוות. משבצת קרובה לשוליים יכולה להשתייך רק לנקודה שליד אותם שוליים, ולכן לרוב יש רק אפשרות אחת.';

  @override
  String get g61Tip3 =>
      'נקודה במרכז משבצת יכולה להחזיק את המשבצת לבדה; נקודה על צלע או פינה תמיד מחזיקה לפחות שתיים או ארבע.';

  @override
  String get g61AllWhole => 'כל הגלקסיות שלמות וסימטריות.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count גלקסיות לא מחוברות.',
      two: 'שתי גלקסיות לא מחוברות.',
      one: 'גלקסיה אחת לא מחוברת.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ל־$count משבצות אין תמונת מראה בגלקסיה שלהן.',
      two: 'לשתי משבצות אין תמונת מראה בגלקסיה שלהן.',
      one: 'למשבצת אחת אין תמונת מראה בגלקסיה שלה.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => 'כל המשבצות שויכו — בדקו את הצורות.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשארו $count משבצות לשייך. ממלאים את גלקסיה $galaxy.',
      two: 'נשארו שתי משבצות לשייך. ממלאים את גלקסיה $galaxy.',
      one: 'נשארה משבצת אחת לשייך. ממלאים את גלקסיה $galaxy.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'מחיקת השיוכים שלי';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count גלקסיות',
      two: '$size×$size · שתי גלקסיות',
      one: '$size×$size · גלקסיה אחת',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return 'גלקסיה $number';
  }

  @override
  String g61GalaxyCell(Object number) {
    return 'גלקסיה $number';
  }

  @override
  String get g61Unclaimed => 'לא משויכת';

  @override
  String get g61Dot => 'נקודה';

  @override
  String g61OutOfReach(Object number) {
    return 'מחוץ להישג של גלקסיה $number';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count אפשרויות',
      two: 'שתי אפשרויות',
      one: 'אפשרות אחת',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'צבעו כל משבצת בבהיר או כהה כך שכל צבע יוצר אזור אחד מחובר, ואין ריבוע 2×2 בצבע אחד.';

  @override
  String get g62Rule1 => 'מחובר פירושו צלע אל צלע — נגיעה בפינה לא נחשבת.';

  @override
  String get g62Rule2 => 'כל משבצת מקבלת צבע אחד או אחר; אף אחת לא נשארת ריקה.';

  @override
  String get g62Rule3 => 'הקישו על משבצת כדי להחליף: ריק, בהיר, כהה, ריק.';

  @override
  String get g62Rule4 => 'משבצות נתונות מסומנות ואי אפשר לשנות אותן.';

  @override
  String get g62Tip1 =>
      'חפשו משבצת שבה צבע אחד ייצור בלוק 2×2. הצבע השני הוא אז מוכרח.';

  @override
  String get g62Tip2 =>
      'אי אפשר לבודד צבע. אם צביעת משבצת תחתוך אזור לשניים, היא חייבת להיות בצבע השני.';

  @override
  String get g62Tip3 =>
      'הפינות הן התחלה טובה: פינה ושתי שכנותיה קובעות לא פעם זו את זו.';

  @override
  String get g62AllWhole => 'שני האזורים שלמים, בלי בלוק 2×2.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ריבועי 2×2 בצבע אחיד.',
      two: 'שני ריבועי 2×2 בצבע אחיד.',
      one: 'ריבוע 2×2 אחד בצבע אחיד.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'האזור הבהיר מפוצל ליותר מחלק אחד.';

  @override
  String get g62DarkSplit => 'האזור הכהה מפוצל ליותר מחלק אחד.';

  @override
  String get g62BothSplit => 'שני האזורים מפוצלים ליותר מחלק אחד.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשארו $count משבצות לצבוע.',
      two: 'נשארו שתי משבצות לצבוע.',
      one: 'נשארה משבצת אחת לצבוע.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'מחיקת הצבעים שלי';

  @override
  String get g62Light => 'בהיר';

  @override
  String get g62Dark => 'כהה';

  @override
  String get g62InBlock => 'בריבוע 2×2 בצבע אחד';

  @override
  String get g63Objective =>
      'סט שלם של אבני דומינו פרוס בגלוי, אבל הקווים ביניהן חסרים. צמדו משבצות שכנות כדי למצוא את כל האבנים.';

  @override
  String get g63Rule1 => 'כל אבן מכסה שתי משבצות עם צלע משותפת.';

  @override
  String get g63Rule2 =>
      'כל אבן בסט מופיעה בדיוק פעם אחת, ולכן אין שני זוגות זהים.';

  @override
  String get g63Rule3 => 'כל משבצת שייכת לאבן אחת בדיוק.';

  @override
  String get g63Rule4 =>
      'הקישו על משבצת ואז על שכנה כדי לצמד; הקישו פעמיים על משבצת מצומדת כדי לפרק.';

  @override
  String get g63Tip1 =>
      'התחילו בזוג מספרים שמופיע רק פעם אחת בכל הרשת — לאבן הזו יש מקום אפשרי אחד בלבד.';

  @override
  String get g63Tip2 =>
      'הטבלה למטה מראה אילו אבנים עוד חסרות. כדאי לבדוק מספר שמופיע במקומות מעטים.';

  @override
  String get g63Tip3 =>
      'למשבצת פינה יש רק שתי שכנות, ולכן היא מוכרעת לעתים קרובות מוקדם.';

  @override
  String get g63AllFound => 'כל האבנים נמצאו.';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'אבנים שבשימוש יותר מפעם אחת: $dominoes.';
  }

  @override
  String get g63TapNeighbour => 'עכשיו הקישו על משבצת שכנה.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'עוד $count אבנים למצוא.',
      two: 'עוד שתי אבנים למצוא.',
      one: 'עוד אבן אחת למצוא.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'מחיקת הצימודים שלי';

  @override
  String g63Set(Object range) {
    return 'סט $range';
  }

  @override
  String get g63RevealDomino => 'חשיפת אבן';

  @override
  String g63Domino(Object low, Object high) {
    return 'אבן $low $high';
  }

  @override
  String get g63ToFind => 'עוד לא נמצאה';

  @override
  String get g63Found => 'נמצאה';

  @override
  String get g63Paired => 'מצומדת';

  @override
  String get g63Unpaired => 'לא מצומדת';

  @override
  String get g63Duplicate => 'אבן כפולה';

  @override
  String get g64Objective =>
      'ציירו לולאה סגורה אחת דרך העיגולים. הלולאה עוברת בין משבצות שכנות, לא חוצה את עצמה, ולא חייבת לעבור בכל משבצת.';

  @override
  String get g64Rule1 =>
      'עיגול לבן: הלולאה עוברת ישר דרכו, וחייבת לפנות לפחות באחת המשבצות משני צדדיו.';

  @override
  String get g64Rule2 =>
      'עיגול שחור: הלולאה פונה בעיגול, וחייבת להמשיך ישר דרך שתי המשבצות משני הצדדים.';

  @override
  String get g64Rule3 =>
      'הקישו בין שתי משבצות שכנות כדי לצייר או למחוק את הקטע.';

  @override
  String get g64Rule4 => 'כל עיגול חייב להיות על הלולאה.';

  @override
  String get g64Tip1 =>
      'לעיגול שחור בקצה הרשת יש רק דרך אחת לפנות, לכן התחילו שם.';

  @override
  String get g64Tip2 =>
      'שני עיגולים לבנים זה ליד זה חייבים שניהם לעבור ישר, ולכן הלולאה ממשיכה ישר דרך שניהם וחייבת לפנות מיד אחריהם.';

  @override
  String get g64Tip3 =>
      'לעיגול שחור דרושות שתי משבצות של דרך ישרה מכל צד, ולכן הקו לעולם לא יוצא ממנו לעבר שוליים שנמצאים לידו.';

  @override
  String get g64AllDone => 'לולאה אחת, וכל העיגולים מתקיימים.';

  @override
  String get g64TapBetween => 'הקישו בין שתי משבצות כדי לצייר קטע.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ל־$count משבצות יש יותר משני קטעים.',
      two: 'לשתי משבצות יש יותר משני קטעים.',
      one: 'למשבצת אחת יש יותר משני קטעים.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קצוות פתוחים — הלולאה חייבת להיסגר.',
      two: 'שני קצוות פתוחים — הלולאה חייבת להיסגר.',
      one: 'קצה פתוח אחד — הלולאה חייבת להיסגר.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count עיגולים לא מתקיימים.',
      two: 'שני עיגולים לא מתקיימים.',
      one: 'עיגול אחד לא מתקיים.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'צוירו $count קטעים.',
      two: 'צוירו שני קטעים.',
      one: 'צויר קטע אחד.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'מחיקת הלולאה שלי';

  @override
  String get g64Circles => 'עיגולים';

  @override
  String get g64RevealSegment => 'חשיפת קטע';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'קטע בין שורה $row1 עמודה $col1 לבין שורה $row2 עמודה $col2';
  }

  @override
  String get g64Drawn => 'מצויר';

  @override
  String get g65Objective =>
      'השחירו משבצות כך שבכל פינה ממוספרת יגעו בדיוק כמספרה משבצות מושחרות, וכל המשבצות הלא מושחרות יישארו מחוברות.';

  @override
  String get g65Rule1 =>
      'המספר יושב על פינה, לא בתוך משבצת, וסופר את המשבצות סביבה — ארבע בתוך הרשת, שתיים לאורך קצה, אחת בפינת הרשת.';

  @override
  String get g65Rule2 =>
      'המשבצות הלא מושחרות יוצרות את הנחל, והוא חייב להיות חתיכה אחת: משבצות מחוברות צלע אל צלע, לא רק בפינה.';

  @override
  String get g65Rule3 => 'הקישו על משבצת כדי להחליף: ריק, מושחרת, פנויה, ריק.';

  @override
  String get g65Rule4 =>
      'סימון משבצת כפנויה הוא הערה לעצמכם, והנחל נבדק לפיהן.';

  @override
  String get g65Tip1 => '0 מכריע מיד את כל המשבצות שסביבו, וגם 4.';

  @override
  String get g65Tip2 =>
      'פינת הרשת נוגעת במשבצת אחת, ולכן המספר שלה הוא התשובה למשבצת הזו.';

  @override
  String get g65Tip3 =>
      'היזהרו מאלכסון מושחר: שתי משבצות שנפגשות רק בפינה לא מחברות את הנחל, ולכן אלכסון חותך אותו לשניים.';

  @override
  String get g65AllDone => 'כל הפינות תואמות והנחל שלם.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פינות כבר לא יכולות להתקיים.',
      two: 'שתי פינות כבר לא יכולות להתקיים.',
      one: 'פינה אחת כבר לא יכולה להתקיים.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'הנחל מפוצל ליותר מחלק אחד.';

  @override
  String get g65AllDecided => 'כל המשבצות הוכרעו — בדקו את הפינות.';

  @override
  String get g65ClearShading => 'מחיקת ההשחרות שלי';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'פינה $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => 'לא יכולה להתקיים';

  @override
  String get g65Clear => 'פנויה';

  @override
  String get g65BesideBroken => 'ליד פינה שלא יכולה להתקיים';

  @override
  String get commonTurn => 'סיבוב';

  @override
  String get commonFlip => 'היפוך';

  @override
  String get commonPickPieceFirst => 'בחרו קודם חלק.';

  @override
  String get commonPieceNoFit => 'החלק הזה לא מתאים לשם.';

  @override
  String commonPiece(Object name) {
    return 'חלק $name';
  }

  @override
  String get commonInTray => 'במגש';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'על הלוח בשורה $row, עמודה $col';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'סיבוב $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return 'הונחו $placed מתוך $total חלקים.';
  }

  @override
  String get g66Objective =>
      'השחירו מלבן סביב כל מספר, בגודל שהמספר אומר, כשהמים הלא מושחרים נשארים חתיכה אחת.';

  @override
  String get g66Rule1 =>
      'כל בלוק מושחר הוא מלבן עם מספר אחד בדיוק, ושטחו שווה למספר.';

  @override
  String get g66Rule2 => 'שני מלבנים מושחרים לעולם לא נוגעים, גם לא בפינה.';

  @override
  String get g66Rule3 => 'כל המשבצות הלא מושחרות חייבות להתחבר, צלע אל צלע.';

  @override
  String get g66Rule4 => 'אסור שבלוק 2×2 יהיה כולו לא מושחר.';

  @override
  String get g66Rule5 => 'הקישו על משבצת כדי להחליף: ריק, מים, מושחרת, ריק.';

  @override
  String get g66Tip1 => '1 הוא מלבן בפני עצמו, ולכן כל המשבצות שסביבו הן מים.';

  @override
  String get g66Tip2 =>
      'כלל ה־2×2 הוא שעושה את העבודה: כל 2×2 של מים אומר שמלבן חייב להגיע אליו.';

  @override
  String get g66Tip3 =>
      'למספר ליד קצה יש פחות צורות אפשריות — 6 במרחק משבצת אחת מהצד יכול להיות רק 2×3.';

  @override
  String get g66AllDone => 'כל המלבנים מתאימים והמים שלמים.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count בלוקים של 2×2 כולם מים.',
      two: 'שני בלוקים של 2×2 כולם מים.',
      one: 'בלוק 2×2 אחד כולו מים.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'בלוק מושחר אינו מלבן.';

  @override
  String get g66WrongNumber => 'בלוק מושחר לא תואם למספר שלו.';

  @override
  String get g66CornerTouch => 'שני בלוקים מושחרים נפגשים בפינה.';

  @override
  String get g66WaterSplit => 'המים מפוצלים ליותר מחלק אחד.';

  @override
  String get g66AllDecided => 'כל המשבצות הוכרעו — בדקו את המלבנים.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשארו $count משבצות להחלטה.',
      two: 'נשארו שתי משבצות להחלטה.',
      one: 'נשארה משבצת אחת להחלטה.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'מים';

  @override
  String get g67Objective =>
      'הציבו משולשים שחורים במשבצות הלבנות כך שכל אזור לבן שנשאר הוא מלבן — ישר, או מוטה ב־45°.';

  @override
  String get g67Rule1 =>
      'משולש ממלא חצי משבצת, חתוך מפינה לפינה. לכל היותר אחד במשבצת.';

  @override
  String get g67Rule2 => 'מספר על קיר שחור סופר את המשולשים במשבצות שממש לידו.';

  @override
  String get g67Rule3 =>
      'הקישו ליד פינה של משבצת כדי להניח בה משולש; הקישו שוב על אותה פינה כדי להסיר.';

  @override
  String get g67Rule4 =>
      'הקישו על אמצע המשבצת כדי לסמן נקודה, הערה לעצמכם שאין שם משולש.';

  @override
  String get g67Tip1 => '0 אומר שכל המשבצות שלידו נשארות לבנות לגמרי.';

  @override
  String get g67Tip2 =>
      'מלבנים מוטים בנויים ממשולשים לאורך כל ההיקף — ארבעה יוצרים את היהלום הקטן ביותר.';

  @override
  String get g67Tip3 =>
      'פינה לבנה אף פעם לא יכולה להיות מחודדת: אם אזור היה נגמר בחוד של 45°, משהו שגוי בסביבה.';

  @override
  String get g67AllDone => 'כל אזור לבן הוא מלבן.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מספרים כבר לא יכולים להתקיים.',
      two: 'שני מספרים כבר לא יכולים להתקיים.',
      one: 'מספר אחד כבר לא יכול להתקיים.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle => 'אזור לבן כבר לא יכול להיות מלבן.';

  @override
  String get g67TapCorner => 'הקישו על פינה של משבצת כדי להניח משולש.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הונחו $count משולשים.',
      two: 'הונחו שני משולשים.',
      one: 'הונח משולש אחד.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'מחיקת המשולשים שלי';

  @override
  String get g67Triangles => 'משולשים';

  @override
  String g67WallNumbered(Object number) {
    return 'קיר עם המספר $number';
  }

  @override
  String get g67CannotMeet => 'לא יכול להתקיים';

  @override
  String get commonSatisfied => 'התקיים';

  @override
  String get g67TriNE => 'משולש בפינה הצפון־מזרחית';

  @override
  String get g67TriSE => 'משולש בפינה הדרום־מזרחית';

  @override
  String get g67TriSW => 'משולש בפינה הדרום־מערבית';

  @override
  String get g67TriNW => 'משולש בפינה הצפון־מערבית';

  @override
  String get g67Dotted => 'עם נקודה';

  @override
  String get g67BreaksRectangle => 'מקלקל מלבן';

  @override
  String get g68Objective => 'התאימו חלקים ללוח ונקו שורות כמה זמן שתוכלו.';

  @override
  String get g68Rule1 =>
      'גררו חלק מהמגש אל הלוח. או הקישו על חלק, ואז על המקום שבו יהיה מרכזו.';

  @override
  String get g68Rule2 => 'שורה או עמודה שכל המשבצות בה מלאות מתנקה מיד.';

  @override
  String get g68Rule3 =>
      'אי אפשר לסובב חלקים. סט חדש של שלושה מגיע כששלושתם הונחו.';

  @override
  String get g68Rule4 => 'המשחק נגמר כשאף אחד מהחלקים שנשארו לא נכנס.';

  @override
  String get g68Rule5 =>
      'כל משבצת שמונחת שווה נקודה. שורה שווה 10, וניקוי כמה בבת אחת שווה יותר: 30 לשתיים, 60 לשלוש.';

  @override
  String get g68Tip1 =>
      'השאירו מקום לריבוע הגדול 3×3 ולחמישייה הישרה — הם צריכים הכי הרבה מקום.';

  @override
  String get g68Tip2 => 'ניקוי שורה ועמודה יחד נחשב שתי שורות.';

  @override
  String get g68NoRoom => 'לא נשאר מקום לאף חלק.';

  @override
  String get g68TapMiddle => 'הקישו על המקום שבו יהיה מרכז החלק.';

  @override
  String get g68DragHint => 'גררו חלק ללוח, או הקישו עליו ואז על משבצת.';

  @override
  String get g68Lines => 'שורות';

  @override
  String get g68NoRoomBanner => 'אין יותר מקום';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ניקוד סופי: $score · $count שורות',
      two: 'ניקוד סופי: $score · שתי שורות',
      one: 'ניקוד סופי: $score · שורה אחת',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'תפוסה';

  @override
  String g68PieceOf(Object number) {
    return 'חלק $number מתוך 3';
  }

  @override
  String get g68Placed => 'הונח';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count משבצות',
      two: 'שתי משבצות',
      one: 'משבצת אחת',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return 'רוחב $width, גובה $height';
  }

  @override
  String get g68FitsNowhere => 'לא נכנס בשום מקום';

  @override
  String get g69Objective =>
      'מלאו את הצללית הכהה בדיוק עם כל שבעת החלקים: שני משולשים גדולים, משולש בינוני, שני משולשים קטנים, ריבוע ומקבילית.';

  @override
  String get g69Rule1 => 'גררו חלק מהמגש ללוח, או הקישו עליו ואז על הלוח.';

  @override
  String get g69Rule2 =>
      'גררו חלק על הלוח כדי להזיז אותו. הקישו עליו כדי לבחור אותו.';

  @override
  String get g69Rule3 =>
      'בכפתורים שמתחת ללוח אפשר לסובב את החלק הנבחר ברבע סיבוב, להפוך אותו או להחזיר אותו למגש.';

  @override
  String get g69Rule4 =>
      'חלקים לא יכולים לחפוף או לבלוט החוצה. כל סידור שממלא את הצורה נחשב.';

  @override
  String get g69Tip1 =>
      'הניחו קודם את שני המשולשים הגדולים — הם קובעים את רוב הצורה.';

  @override
  String get g69Tip2 => 'רק המקבילית משתנה כשהופכים אותה.';

  @override
  String get g69Tip3 =>
      'הדמות מצוירת בסיבוב של 45° מהתמונה הרגילה, כך שהריבוע הקלאסי עומד על הפינה.';

  @override
  String get g69Filled => 'הצללית מלאה.';

  @override
  String get g69Overlap => 'שני חלקים חופפים.';

  @override
  String get g69Spill => 'חלק בולט מחוץ לצורה.';

  @override
  String get g69DragHint => 'גררו חלק אל הצללית.';

  @override
  String get g69BackToTray => 'חזרה למגש';

  @override
  String g69Board(Object name, Object covered) {
    return 'לוח, צללית $name, מכוסים $covered מתוך 32 חלקים';
  }

  @override
  String get g69PieceLarge => 'משולש גדול';

  @override
  String get g69PieceMedium => 'משולש בינוני';

  @override
  String get g69PieceSmall => 'משולש קטן';

  @override
  String get g69PieceSquare => 'ריבוע';

  @override
  String get g69PieceParallelogram => 'מקבילית';

  @override
  String get g69Square => 'ריבוע';

  @override
  String get g69Rectangle => 'מלבן';

  @override
  String get g69Triangle => 'משולש';

  @override
  String get g69Parallelogram => 'מקבילית';

  @override
  String get g69Trapezoid => 'טרפז';

  @override
  String get g69House => 'בית';

  @override
  String get g69Arrow => 'חץ';

  @override
  String get g69Hexagon => 'משושה';

  @override
  String get g69Sailboat => 'מפרשית';

  @override
  String get g69Tent => 'אוהל';

  @override
  String get g69Steps => 'מדרגות';

  @override
  String get g69Bridge => 'גשר';

  @override
  String get g69LetterT => 'האות T';

  @override
  String get g69Boot => 'מגף';

  @override
  String get g69Rocket => 'טיל';

  @override
  String get g69Hourglass => 'שעון חול';

  @override
  String get g69Lamp => 'מנורה';

  @override
  String get g69Chevron => 'שברון';

  @override
  String get g69Signpost => 'תמרור';

  @override
  String get g69Turtle => 'צב';

  @override
  String get g70Objective =>
      'התאימו את כל שנים־עשר הפנטומינו למלבן, בלי רווחים ובלי חפיפות.';

  @override
  String get g70Rule1 =>
      'בחרו חלק מהמגש. סובבו או הפכו אותו בכפתורים, ואז גררו אותו ללוח או הקישו על המקום שבו יהיה מרכזו.';

  @override
  String get g70Rule2 => 'הקישו על חלק בלוח כדי להרים אותו שוב.';

  @override
  String get g70Rule3 => 'בכל לוח בדיוק 60 משבצות — שנים־עשר חלקים של חמש.';

  @override
  String get g70Rule4 => 'השעון מתחיל עם החלק הראשון. זמן השיא נשמר לכל לוח.';

  @override
  String get g70Tip1 => 'מלאו קודם את הפינות והקצוות; ה־X וה־U מסורבלים שם.';

  @override
  String get g70Tip2 =>
      'רווח סגור שאינו כפולה של חמש משבצות לעולם לא יתמלא — הרמז יגיד לכם כשאי אפשר להשלים את החלקים.';

  @override
  String get g70Tip3 => 'ל־3×20 יש רק שני פתרונות. ל־6×10 יש 2,339.';

  @override
  String get g70NoAnswer =>
      'החלקים האלה לא יכולים כולם להישאר — אין פתרון שמשאיר אותם.';

  @override
  String get commonHintTimeout => 'לא נמצא רמז בזמן. נסו שוב.';

  @override
  String get g70AllFit => 'כל שנים־עשר החלקים נכנסו.';

  @override
  String get g70TurnHint => 'סובבו או הפכו, ואז גררו או הקישו על היעד.';

  @override
  String commonLevelNumber(Object number) {
    return 'שלב $number';
  }

  @override
  String get commonLevelPrevious => 'השלב הקודם';

  @override
  String get commonLevelNext => 'השלב הבא';

  @override
  String get commonRestartDeal => 'להתחיל את החלוקה מחדש';

  @override
  String get commonPar => 'פאר';

  @override
  String commonParIs(Object par) {
    return 'הפאר הוא $par.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'פתרון מושלם — הפאר הוא $par.';
  }

  @override
  String get commonColorTeal => 'ירוק־כחול';

  @override
  String get commonColorIndigo => 'אינדיגו';

  @override
  String get commonColorBrown => 'חום';

  @override
  String get commonColorSilver => 'כסוף';

  @override
  String get g71Objective => 'מזגו עד שבכל מבחנה יש צבע אחד בלבד.';

  @override
  String get g71Rule1 =>
      'הקישו על מבחנה, ואז על היעד. הצבע העליון נשפך, כמה שנכנס.';

  @override
  String get g71Rule2 => 'אפשר למזוג על אותו צבע או לתוך מבחנה ריקה.';

  @override
  String get g71Rule3 => 'ביטול מחזיר מהלך. כל חלוקה ניתנת לפתרון.';

  @override
  String get g71Tip1 => 'השאירו מבחנה פנויה כמה שיותר זמן.';

  @override
  String get g71Tip2 => 'אם נתקעתם, הרמז יגיד אם עדיין אפשר לפתור את המצב.';

  @override
  String get g71BallNoFit => 'הכדור הזה לא יכול לעבור לשם.';

  @override
  String get g71PourNoFit => 'אי אפשר למזוג את זה לשם.';

  @override
  String get g71DeadEnd => 'אי אפשר לפתור את המצב — בטלו כמה מהלכים.';

  @override
  String get g71AllSorted => 'כל המבחנות ממוינות.';

  @override
  String get g71NoMoves => 'לא נשארו מהלכים — בטלו או התחילו מחדש.';

  @override
  String get g71TapBallTarget => 'עכשיו הקישו על היעד לכדור העליון.';

  @override
  String get g71TapPourTarget => 'עכשיו הקישו על היעד למזיגה.';

  @override
  String get g71TapTube => 'הקישו על מבחנה, ואז על זו שאליה יעבור הצבע העליון.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'מוין ב־$count מהלכים',
      two: 'מוין בשני מהלכים',
      one: 'מוין במהלך אחד',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return 'מבחנה $number מתוך $count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'מלמטה למעלה: $colours';
  }

  @override
  String get g71Complete => 'שלמה';

  @override
  String get g72Objective => 'מזגו עד שבכל מבחנה יש צבע אחד, שלב אחר שלב.';

  @override
  String get g72Rule3 =>
      'כל שלב הוא חידה קבועה — שישה צבעים בהתחלה, שנים־עשר בסוף. כולן ניתנות לפתרון.';

  @override
  String get g72Tip1 => 'מלאו מבחנה בצבע אחד מוקדם: זה מפנה מקום לשאר.';

  @override
  String get g72Tip2 => 'השתמשו ברמז כדי לבדוק אם עדיין אפשר לפתור את המצב.';

  @override
  String get g73Objective => 'הזיזו את הכדורים עד שבכל מבחנה יש צבע אחד.';

  @override
  String get g73Rule1 =>
      'הקישו על מבחנה, ואז על היעד לכדור העליון. זז כדור אחד בכל פעם.';

  @override
  String get g73Rule2 =>
      'כדור יכול לעבור על כדור באותו צבע או לתוך מבחנה ריקה.';

  @override
  String get g73Tip1 =>
      'הזזה של כדור אחד בכל פעם דורשת יותר מהלכים ממזיגה — תכננו את הסדר לפני שתמלאו מבחנה פנויה.';

  @override
  String get g74Objective => 'דלגו ביתדות עד שנשארת אחת — בחור שבמרכז.';

  @override
  String get g74Rule1 =>
      'הקישו על יתד, ואז על חור ריק במרחק שני צעדים, למעלה, למטה, שמאלה או ימינה. היתד שמדלגים מעליה מוסרת.';

  @override
  String get g74Rule2 =>
      'המשחק נגמר כשאין יותר דילוגים. יתד אחת במרכז היא סיום מושלם; כמה שנשארות פחות, כך טוב יותר.';

  @override
  String get g74Rule3 => 'ביטול מחזיר דילוג.';

  @override
  String get g74Tip1 => 'נקו את זרועות הצלב לפני האמצע.';

  @override
  String get g74Tip2 => 'ליתדות שנתקעות בפינה של זרוע אי אפשר להגיע שוב.';

  @override
  String get g74NoJump => 'ליתד הזו אין דילוג.';

  @override
  String get g74BadJump => 'יתד מדלגת מעל שכנה אחת אל חור ריק.';

  @override
  String get g74DeadEnd => 'אי אפשר לסיים את המצב — בטלו כמה דילוגים.';

  @override
  String get g74HintTimeout => 'לא נמצא רמז בזמן מהמצב הזה. בטלו ונסו שוב.';

  @override
  String get g74Solved => 'נשארה יתד אחת, בחור הסיום.';

  @override
  String get g74NotOnFinish => 'נשארה יתד אחת — אבל לא בחור הסיום.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'אין יותר דילוגים. נשארו $count יתדות.',
      two: 'אין יותר דילוגים. נשארו שתי יתדות.',
      one: 'אין יותר דילוגים. נשארה יתד אחת.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'הקישו על חור מודגש כדי לדלג אליו.';

  @override
  String get g74TapPeg => 'הקישו על יתד, ואז על החור שאליו היא מדלגת.';

  @override
  String get g74Pegs => 'יתדות';

  @override
  String get g74Jumps => 'דילוגים';

  @override
  String g74LeftCount(Object count) {
    return 'נותרו $count';
  }

  @override
  String get g74SolvedBang => 'נפתר!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשארו $count יתדות',
      two: 'נשארו שתי יתדות',
      one: 'נשארה יתד אחת',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'היתד האחרונה עומדת בחור הסיום.';

  @override
  String get g74UndoTryAnother => 'בטלו כדי לנסות דרך אחרת.';

  @override
  String get g74NextPattern => 'התבנית הבאה';

  @override
  String get g74PatternPrevious => 'התבנית הקודמת';

  @override
  String get g74PatternNext => 'התבנית הבאה';

  @override
  String get g74Peg => 'יתד';

  @override
  String get g74FinishHole => 'חור סיום';

  @override
  String get g74CanLand => 'אפשר לנחות כאן';

  @override
  String get g75Objective => 'נקו כל תבנית עד יתד אחת, במרכז היהלום.';

  @override
  String get g75Rule2 =>
      'כל שלב מתחיל מתבנית אחרת. היתד האחרונה חייבת לעמוד בחור המוקף באמצע.';

  @override
  String get g75Rule3 => 'ביטול מחזיר דילוג. כל תבנית ניתנת לפתרון.';

  @override
  String get g75Tip1 =>
      'התקדמו מבחוץ פנימה: ליתדות הרחוקות מהמרכז קשה יותר לחזור.';

  @override
  String get g75Tip2 => 'הרמז גם יגיד כשכבר אי אפשר לסיים את המצב.';

  @override
  String get g75Cross => 'צלב';

  @override
  String get g75LowCross => 'צלב נמוך';

  @override
  String get g75LongCross => 'צלב ארוך';

  @override
  String get g75Plus => 'פלוס';

  @override
  String get g75Tee => 'צורת T';

  @override
  String get g75Arrow => 'חץ';

  @override
  String get g75Fountain => 'מזרקה';

  @override
  String get g75Ring => 'טבעת';

  @override
  String get g75Pyramid => 'פירמידה';

  @override
  String get g75Hourglass => 'שעון חול';

  @override
  String get g75Window => 'חלון';

  @override
  String get g75Diamond => 'יהלום';

  @override
  String get g75Square => 'ריבוע';

  @override
  String get g76Objective =>
      'פנו את שאר המכוניות מהדרך כדי שהמכונית האדומה תצא ביציאה שמימין.';

  @override
  String get g76Rule1 => 'מכוניות נעות רק קדימה ואחורה, לאורך הנתיב שלהן.';

  @override
  String get g76Rule2 =>
      'גררו מכונית כדי להזיז אותה, או הקישו עליה ואז על משבצת בנתיב שלה.';

  @override
  String get g76Rule3 =>
      'מהלך הוא תזוזה אחת, בכל מרחק. הפאר הוא המספר המינימלי של מהלכים שהשלב דורש.';

  @override
  String get g76Tip1 =>
      'עבדו מהסוף להתחלה: מה חייב לזוז לפני שהמכונית שחוסמת את האדומה תוכל לזוז?';

  @override
  String get g76Tip2 => 'הרמז תמיד נותן את המהלך הראשון בפתרון קצר ביותר.';

  @override
  String get g76CarBlocked => 'המכונית חסומה מלפנים. סעו לאחור או פנו את הדרך.';

  @override
  String get g76BlockNoSlide => 'הבלוק לא יכול להחליק לשם.';

  @override
  String get g76WayOut => 'הדרך החוצה פנויה!';

  @override
  String get g76LotEmpty => 'החניון ריק!';

  @override
  String get g76DragCar => 'גררו מכונית בנתיב שלה, או הקישו עליה ואז על משבצת.';

  @override
  String get g76DragBlock => 'גררו בלוק בנתיב שלו, או הקישו עליו ואז על משבצת.';

  @override
  String get g76TapLane => 'הקישו על משבצת בנתיב כדי להזיז לשם.';

  @override
  String g76TapCar(Object count) {
    return 'הקישו על מכונית לנסיעה קדימה, או גררו אותה. נותרו $count.';
  }

  @override
  String get g76FacingRight => 'פונה ימינה';

  @override
  String get g76FacingLeft => 'פונה שמאלה';

  @override
  String get g76FacingDown => 'פונה למטה';

  @override
  String get g76FacingUp => 'פונה למעלה';

  @override
  String get g76LyingAcross => 'לרוחב';

  @override
  String get g76StandingUp => 'לאורך';

  @override
  String g76Target(Object letter) {
    return 'יעד $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'רכב $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'משורה $row1 עמודה $col1 עד שורה $row2 עמודה $col2';
  }

  @override
  String get g77Objective =>
      'החליקו את בלוקי העץ עד שהבלוק האדום יוכל לצאת דרך הפתח שמימין.';

  @override
  String get g77Rule1 =>
      'בלוקים ארוכים מחליקים שמאלה וימינה; בלוקים גבוהים מחליקים למעלה ולמטה.';

  @override
  String get g77Rule2 =>
      'גררו בלוק כדי להחליק אותו, או הקישו עליו ואז על משבצת בנתיב שלו.';

  @override
  String get g77Rule3 =>
      'מהלך הוא החלקה אחת, בכל מרחק. הפאר הוא המספר המינימלי של מהלכים בשלב.';

  @override
  String get g77Tip1 => 'מצאו את הבלוק שחוסם את האדום, ואז בדקו מה חוסם אותו.';

  @override
  String get g77Tip2 => 'שלושים שלבים, משני מהלכים ועד עשרים וחמישה.';

  @override
  String get g78Objective => 'הוציאו את כל המכוניות מהחניון.';

  @override
  String get g78Rule1 =>
      'מכונית יוצאת בנסיעה קדימה — לכיוון הפנסים הקדמיים — כשאין דבר בדרך אל הקצה.';

  @override
  String get g78Rule2 =>
      'הקישו על מכונית כדי לנסוע קדימה כמה שאפשר, וגם לצאת אם הדרך פנויה. גררו כדי להחזיר לאחור או להזיז בנתיב.';

  @override
  String get g78Rule3 =>
      'מהלך הוא נסיעה אחת או החלקה אחת. הפאר הוא המספר המינימלי של מהלכים בשלב.';

  @override
  String get g78Tip1 =>
      'מכונית שחסומה מלפנים אולי צריכה לנסוע לאחור כדי לתת למכונית חוצה לעבור.';

  @override
  String get g78Tip2 => 'מכוניות שפונות לנתיב ריק תמיד יכולות לצאת ראשונות.';

  @override
  String get g79Objective =>
      'הניחו וסובבו את החלקים כך שכל זוג צלעות נוגעות יתאם, והצלעות החלקות יהיו מסביב בחוץ.';

  @override
  String get g79Rule1 =>
      'הקישו על חלק כדי לסובב אותו רבע סיבוב עם כיוון השעון.';

  @override
  String get g79Rule2 =>
      'גררו חלק על חלק אחר כדי להחליף ביניהם — או לחצו לחיצה ארוכה ואז הקישו על היעד.';

  @override
  String get g79Rule3 => 'צלעות תואמות כשיש להן אותו צבע ואותו סמל.';

  @override
  String get g79Tip1 => 'חלקים עם שתי צלעות חלקות הם פינות; עם אחת, צד.';

  @override
  String get g79Tip2 => 'בנו קודם את המסגרת, ואז התקדמו פנימה.';

  @override
  String get g79RedCircle => 'עיגול אדום';

  @override
  String get g79BlueTriangle => 'משולש כחול';

  @override
  String get g79YellowSquare => 'ריבוע צהוב';

  @override
  String get g79GreenDiamond => 'מעוין ירוק';

  @override
  String get g79Flat => 'חלק';

  @override
  String get g79AllMatch => 'כל הצלעות תואמות.';

  @override
  String get g79TapWhere => 'הקישו על המקום שאליו החלק יעבור.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count צלעות לא תואמות.',
      two: 'שתי צלעות לא תואמות.',
      one: 'צלע אחת לא תואמת.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count צלעות מעוצבות נמצאות על המסגרת.',
      two: 'שתי צלעות מעוצבות נמצאות על המסגרת.',
      one: 'צלע מעוצבת אחת נמצאת על המסגרת.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'הקשה לסיבוב, גרירה להחלפה.';

  @override
  String get g79HideMismatches => 'הסתרת אי־התאמות';

  @override
  String get g79ShowMismatches => 'הצגת אי־התאמות';

  @override
  String get g79PlacePiece => 'הנחת חלק';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'חלק: צפון $north, מזרח $east, דרום $south, מערב $west';
  }

  @override
  String get g79PickedUp => 'הורם';

  @override
  String get g80Objective => 'הציבו מראות כך שהלייזר יעבור דרך כל המטרות.';

  @override
  String get g80Rule1 =>
      'הקישו על משבצת ריקה כדי להניח מראה; הקישו שוב כדי לסובב, ופעם שלישית כדי להסיר.';

  @override
  String get g80Rule2 => 'כל שלב נותן בדיוק כמה מראות שצריך — לא יותר.';

  @override
  String get g80Rule3 =>
      'קירות עוצרים את הקרן. מראות אפורות קבועות. מטרות מעבירות אותה.';

  @override
  String get g80Tip1 => 'עקבו אחרי הקרן לאחור מהמטרה האחרונה.';

  @override
  String get g80Tip2 => 'מראה קבועה יכולה לחסוך לכם אחת משלכם.';

  @override
  String get g80NoMirrors => 'לא נשארו מראות — הזיזו אחת שהנחתם.';

  @override
  String get g80AllLit => 'כל המטרות מוארות.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: 'מטרות מוארות: $lit מתוך $all.',
      two: 'מטרות מוארות: $lit מתוך $all.',
      one: 'מטרות מוארות: $lit מתוך $all.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'מראות';

  @override
  String get g80Lit => 'מוארות';

  @override
  String get g80Target => 'מטרה';

  @override
  String get g80TargetLit => 'מוארת';

  @override
  String get g80YourMirror => 'המראה שלכם';

  @override
  String get g80FixedMirror => 'מראה קבועה';

  @override
  String get commonRestartPuzzle => 'להתחיל את החידה מחדש';

  @override
  String commonRowNumber(Object number) {
    return 'שורה $number';
  }

  @override
  String get commonColorAmber => 'ענבר';

  @override
  String get g81Objective =>
      'מצאו את המראות החבויות בקופסה, עם כמה שפחות לייזרים.';

  @override
  String get g81Rule1 =>
      'הקישו על פתח בקצה כדי לירות לייזר פנימה. מקום הכניסה ומקום היציאה מסומנים באותו מספר.';

  @override
  String get g81Rule2 =>
      'הקישו על משבצת כדי לסמן בה מראה: / אחר כך \\ ואז כלום.';

  @override
  String get g81Rule3 =>
      'לחצו על בדיקה כשנראה לכם שמצאתם. אתם צודקים כשכל לייזר ייצא מהקופסה שלכם בדיוק כמו מהאמיתית. בדיקה שגויה עולה 5.';

  @override
  String get g81Tip1 => 'לייזר שיוצא מול המקום שבו נכנס לא עבר באף מראה.';

  @override
  String get g81Tip2 =>
      'הניקוד הוא לייזרים שנורו ועוד בדיקות שגויות — כמה שנמוך יותר, טוב יותר.';

  @override
  String get g81Top => 'למעלה';

  @override
  String get g81Right => 'ימין';

  @override
  String get g81Bottom => 'למטה';

  @override
  String get g81Left => 'שמאל';

  @override
  String get g81AlreadyFired =>
      'כבר נורה — הלייזר הזה סיפר לכם כל מה שהוא יכול.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'עוד לא: $count לייזרים היו יוצאים אחרת. זה עלה $cost.',
      two: 'עוד לא: שני לייזרים היו יוצאים אחרת. זה עלה $cost.',
      one: 'עוד לא: לייזר אחד היה יוצא אחרת. זה עלה $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'מצאתם אותן.';

  @override
  String get g81TapPort => 'הקישו על פתח בקצה כדי לירות לייזר.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return 'סומנו $marked מתוך $total מראות.';
  }

  @override
  String get g81RestartBox => 'להתחיל את הקופסה מחדש';

  @override
  String get g81Lasers => 'לייזרים';

  @override
  String g81FoundScore(Object score) {
    return 'נמצאו עם ניקוד $score';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count לייזרים',
      two: 'שני לייזרים',
      one: 'לייזר אחד',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count בדיקות שגויות',
      two: 'שתי בדיקות שגויות',
      one: 'בדיקה שגויה אחת',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'קופסה חדשה';

  @override
  String get commonCheck => 'בדיקה';

  @override
  String get g81ShowMirror => 'הצגת מראה';

  @override
  String g81Port(Object side, Object number) {
    return 'פתח $side $number';
  }

  @override
  String get g81Fire => 'ירי';

  @override
  String g81Shot(Object label) {
    return 'ירייה $label';
  }

  @override
  String get g81Mirror => 'מראה';

  @override
  String get g81Marked => 'מסומן';

  @override
  String get g82Objective =>
      'מחקו מספרים כך שמה שנשאר בכל שורה ועמודה יסתכם ברמז שלידה — בלי ספרה כפולה בשורה או בעמודה.';

  @override
  String get g82Rule1 => 'הקישו על מספר כדי למחוק אותו; הקישו שוב כדי להחזיר.';

  @override
  String get g82Rule2 =>
      'לחיצה ארוכה על מספר מקיפה אותו בעיגול כמספר שבטוח נשאר.';

  @override
  String get g82Rule3 =>
      'הרמז מימין הוא היעד של השורה; זה שלמטה, של העמודה. לכל חידה פתרון אחד בדיוק.';

  @override
  String get g82Tip1 => 'שתי ספרות זהות בשורה: לפחות אחת חייבת להימחק.';

  @override
  String get g82Tip2 => 'שורה שהמספרים בה כבר מסתכמים לרמז משאירה את כולם.';

  @override
  String get g82AllMet => 'כל הסכומים מתקיימים, בלי חזרות.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מספרים חוזרים בשורה או עמודה שהושלמה.',
      two: 'שני מספרים חוזרים בשורה או עמודה שהושלמה.',
      one: 'מספר אחד חוזר בשורה או עמודה שהושלמה.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return 'התקיימו $met מתוך $total סכומים.';
  }

  @override
  String get g82HideRepeats => 'הסתרת חזרות';

  @override
  String get g82ShowRepeats => 'הצגת חזרות';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, יעד $target, כעת $sum';
  }

  @override
  String get g82CrossedOut => 'מחוק';

  @override
  String get g82Circled => 'בעיגול';

  @override
  String get g82RepeatsLine => 'חוזר בשורה שהושלמה';

  @override
  String get g83Objective =>
      'מלאו את הרשת כך שבכל שורה, עמודה ואזור מסומן תופיע כל ספרה פעם אחת.';

  @override
  String get g83Rule1 =>
      'האזורים לא סדירים: כל אחד מוקף בקו מודגש, ומכיל משבצות כמספר רוחב הרשת.';

  @override
  String get g83Rule2 =>
      'הקישו על משבצת, ואז על ספרה. ספרות שמפרות כלל מאדימות.';

  @override
  String get g83Rule3 => 'לכל חידה פתרון אחד בדיוק.';

  @override
  String get g83Tip1 =>
      'אזורים שבולטים לתוך שורה או עמודה יכולים לקבע ספרה בחלק השורה שמחוץ להם.';

  @override
  String get g83ClearDigits => 'מחיקת הספרות שלי';

  @override
  String get g83Empty => 'ריק';

  @override
  String get g83Dealing => 'מכינים חידה…';

  @override
  String g83InCage(Object count, Object sum) {
    return 'בכלוב בגודל $count שסכומו $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return 'עיגול של חץ באורך $count';
  }

  @override
  String get g83OnArrow => 'על חץ';

  @override
  String get g84Objective =>
      'מלאו את הרשת כך שבכל שורה, עמודה וריבוע תופיע כל ספרה פעם אחת — והספרות לאורך כל חץ מסתכמות לספרה שבעיגול שלו.';

  @override
  String get g84Rule1 =>
      'חץ מתחיל בעיגול. המשבצות לאורך גוף החץ מסתכמות לספרת העיגול; הן יכולות לחזור אם אינן באותה שורה, עמודה או ריבוע.';

  @override
  String get g84Tip1 => 'עיגול תמיד גדול מכל ספרה בודדת על החץ שלו.';

  @override
  String get g84Tip2 =>
      'בחץ של שתי משבצות ברשת 1–9 העיגול לעולם לא יכול להיות 1 או 2.';

  @override
  String get g85Objective =>
      'מלאו את הרשת כך שבכל שורה, עמודה וריבוע תופיע כל ספרה פעם אחת — והספרות בכל כלוב מקווקו מסתכמות למספר הקטן בפינתו.';

  @override
  String get g85Rule1 => 'אין ספרה שחוזרת בתוך כלוב.';

  @override
  String get g85Rule3 => 'לכל חידה פתרון אחד בדיוק, לרוב בלי ספרות נתונות.';

  @override
  String get g85Tip1 =>
      'כל שורה, עמודה וריבוע מסתכמים לאותו סכום: 21 ברשת 6×6, 45 ברשת 9×9.';

  @override
  String get g85Tip2 => 'כלוב של שתי משבצות עם סכום 3 יכול להכיל רק 1 ו־2.';

  @override
  String get g86Objective =>
      'הציבו N מלכות בלוח N×N כך שאין שתיים באותה שורה, עמודה או אלכסון — ואז מצאו את כל שאר הדרכים.';

  @override
  String get g86Rule1 => 'הקישו על משבצת כדי להציב מלכה; הקישו שוב כדי להסיר.';

  @override
  String get g86Rule2 =>
      'מלכות שמאיימות זו על זו מאדימות. משבצות מוצללות נמצאות תחת איום.';

  @override
  String get g86Rule3 =>
      'לכל גודל מספר פתרונות קבוע: 2 ב־4×4, 92 ב־8×8. כל פתרון שמוצאים נשמר.';

  @override
  String get g86Tip1 =>
      'מלכה אחת בכל שורה ובכל עמודה — התחילו מהשורה העליונה ורדו.';

  @override
  String get g86Tip2 => 'מלכה בפינה חוסמת אלכסון שלם.';

  @override
  String get g86HintSolved => 'נפתר בעזרת רמז — לא נוסף לאוסף שלכם.';

  @override
  String get g86FoundBefore => 'את זה כבר מצאתם. נקו את הלוח ונסו אחר.';

  @override
  String get g86NoAnswer => 'אין פתרון שמשאיר את המלכות האלה — הסירו אחת.';

  @override
  String get g86NoAttack => 'אף מלכה לא מאיימת על אחרת.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מלכות תחת איום.',
      two: 'שתי מלכות תחת איום.',
      one: 'מלכה אחת תחת איום.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשארו $count מלכות להציב.',
      two: 'נשארו שתי מלכות להציב.',
      one: 'נשארה מלכה אחת להציב.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'הסתרת משבצות מאוימות';

  @override
  String get g86ShowAttacked => 'הצגת משבצות מאוימות';

  @override
  String get g86Queens => 'מלכות';

  @override
  String get g86NewAnswer => 'פתרון חדש!';

  @override
  String g86AllFound(Object total, Object size) {
    return 'מצאתם את כל $total הפתרונות ל־$size×$size.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return 'נמצאו $found מתוך $total ל־$size×$size.';
  }

  @override
  String get g86FindAnother => 'למצוא עוד אחד';

  @override
  String get g86Clear => 'ניקוי';

  @override
  String get g86Queen => 'מלכה';

  @override
  String get g86UnderAttackState => 'תחת איום';

  @override
  String get g86Attacked => 'מאוימת';

  @override
  String get g87Objective =>
      'הזיזו את הפרש כך שינחת על כל משבצת בלוח פעם אחת בדיוק.';

  @override
  String get g87Rule1 =>
      'הקישו על משבצת כדי להציב בה את הפרש להתחלה. בלוח 5×5 רק משבצות מסומנות יכולות להתחיל מסע.';

  @override
  String get g87Rule2 =>
      'אחר כך הקישו על משבצת מודגשת: פרש זז שתי משבצות בכיוון אחד ומשבצת אחת בכיוון אחר.';

  @override
  String get g87Rule3 => 'ביטול מחזיר מהלך. מספר מראה מתי ביקרו בכל משבצת.';

  @override
  String get g87Tip1 => 'בקרו קודם במשבצות עם מעט דרכי יציאה — פינות וקצוות.';

  @override
  String get g87Tip2 =>
      'אם תמיד עוברים למשבצת עם הכי מעט המשכים, כמעט תמיד מוצאים מסע.';

  @override
  String get g87NoStart => 'אף מסע לא יכול להתחיל שם — בחרו משבצת מסומנת.';

  @override
  String get g87BadMove =>
      'פרש זז שתי משבצות בכיוון אחד ואחת בכיוון אחר, אל משבצת שעוד לא ביקרו בה.';

  @override
  String get g87TapMarked => 'הקישו על משבצת מסומנת להתחלה.';

  @override
  String get g87NoTourQuick => 'לא נמצא מהר מסע מכאן — נסו לבטל.';

  @override
  String get g87NoTourFinish => 'אי אפשר להשלים מסע מכאן — בטלו כמה מהלכים.';

  @override
  String get g87AllVisited => 'ביקרתם בכל המשבצות!';

  @override
  String get g87TapPlace => 'הקישו על משבצת כדי להציב את הפרש.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'אין יותר מהלכים אחרי $count משבצות — בטלו ונסו דרך אחרת.',
      two: 'אין יותר מהלכים אחרי שתי משבצות — בטלו ונסו דרך אחרת.',
      one: 'אין יותר מהלכים אחרי משבצת אחת — בטלו ונסו דרך אחרת.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשארו $count משבצות.',
      two: 'נשארו שתי משבצות.',
      one: 'נשארה משבצת אחת.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'ביקרתם';

  @override
  String get g87FullTour => 'מסע מלא!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נתקעתם אחרי $count משבצות',
      two: 'נתקעתם אחרי שתי משבצות',
      one: 'נתקעתם אחרי משבצת אחת',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'כל $count המשבצות, כל אחת פעם אחת.';
  }

  @override
  String get g87UndoAnother => 'בטלו כדי למצוא דרך אחרת.';

  @override
  String g87Knight(Object move) {
    return 'פרש, מהלך $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'ביקור במהלך $move';
  }

  @override
  String get g87NotVisited => 'לא ביקרו';

  @override
  String get g87CanJump => 'הפרש יכול לקפוץ לכאן';

  @override
  String get g87CanStart => 'מסע יכול להתחיל כאן';

  @override
  String get g88Objective =>
      'צבעו כל מדינה כך שלשתי מדינות עם גבול משותף לא יהיה אותו צבע.';

  @override
  String get g88Rule1 =>
      'בחרו צבע למטה, ואז הקישו על מדינה כדי לצבוע אותה. הקישו שוב עם אותו צבע, או השתמשו במחק, כדי לנקות.';

  @override
  String get g88Rule2 => 'מדינות שנפגשות רק בפינה לא חולקות גבול.';

  @override
  String get g88Rule3 =>
      'מדינות עם נקודה מגיעות צבועות ואי אפשר לשנותן. הן מאפשרות פתרון אחד בדיוק.';

  @override
  String get g88Rule4 => 'גבול בין שתי מדינות באותו צבע מאדים.';

  @override
  String get g88Tip1 =>
      'חפשו מדינה ששכנותיה כבר מציגות שלושה צבעים: היא חייבת לקבל את הרביעי.';

  @override
  String get g88Tip2 =>
      'לכל צבע סימן משלו, כך שאפשר להבדיל בין צבעים גם בלי לראות אותם.';

  @override
  String g88ColouredIn(Object time) {
    return 'נצבע! זמן: $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מדינות',
      two: 'שתי מדינות',
      one: 'מדינה אחת',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'מפה חדשה';

  @override
  String get g88AllColoured => 'כל המדינות צבועות!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מדינות מתנגשות עם שכנה.',
      two: 'שתי מדינות מתנגשות עם שכנה.',
      one: 'מדינה אחת מתנגשת עם שכנה.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'בחרו צבע, ואז הקישו על מדינה.';

  @override
  String g88Paint(Object colour) {
    return 'צביעה: $colour';
  }

  @override
  String get g88Eraser => 'מחק';

  @override
  String g88Country(Object number) {
    return 'מדינה $number';
  }

  @override
  String get g88Uncoloured => 'לא צבועה';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'גובלת ב־$count מדינות',
      two: 'גובלת בשתי מדינות',
      one: 'גובלת במדינה אחת',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'אותו צבע כמו שכנה';

  @override
  String get g89Objective => 'ציירו מעל כל קו פעם אחת בדיוק בלי להרים את העט.';

  @override
  String get g89Rule1 =>
      'געו בנקודה כדי להניח את העט, ואז גררו לאורך הקווים — או הקישו על נקודות מסומנות בזו אחר זו.';

  @override
  String get g89Rule2 => 'אפשר לצייר קו רק פעם אחת. ביטול מחזיר את הקו האחרון.';

  @override
  String get g89Rule3 => 'אם כבר אי אפשר לצייר את כל הקווים שנותרו, תדעו מיד.';

  @override
  String get g89Tip1 =>
      'ספרו את הקווים בכל נקודה. אם לשתי נקודות מספר אי־זוגי, התחילו באחת מהן — הציור יסתיים בשנייה.';

  @override
  String get g89Tip2 =>
      'הימנעו ממעבר בקו שהוא הדרך היחידה חזרה לקווים שעוד לא ציירתם.';

  @override
  String get g89AllDrawn => 'כל הקווים צוירו!';

  @override
  String get g89TouchDot => 'געו בנקודה כדי להניח את העט.';

  @override
  String get g89Stuck => 'לא נשאר קו מהנקודה הזו — בטלו.';

  @override
  String get g89CannotFinish => 'כבר אי אפשר לצייר את כל הקווים שנותרו — בטלו.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשארו $count קווים.',
      two: 'נשארו שני קווים.',
      one: 'נשאר קו אחד.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'להתחיל את הציור מחדש';

  @override
  String get g89Lines => 'קווים';

  @override
  String g89DrawnIn(Object time) {
    return 'צויר! זמן: $time';
  }

  @override
  String get g89NewDrawing => 'ציור חדש';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קווים',
      two: 'שני קווים',
      one: 'קו אחד',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return 'נקודה $number';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'קווים שנותרו: $left מתוך $total',
      two: 'קווים שנותרו: $left מתוך $total',
      one: 'קווים שנותרו: $left מתוך $total',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'העט כאן';

  @override
  String get g89CanDraw => 'אפשר לצייר אל כאן';

  @override
  String get g90Objective => 'מצאו שלישיות עד שהחפיסה נגמרת, מהר ככל שתוכלו.';

  @override
  String get g90Rule1 =>
      'לכל קלף ארבע תכונות: כמה סימנים, הצבע, הצורה והמילוי.';

  @override
  String get g90Rule2 =>
      'שלושה קלפים הם שלישייה כשכל תכונה זהה בשלושתם, או שונה בשלושתם.';

  @override
  String get g90Rule3 =>
      'הקישו על שלושה קלפים. שלישייה נלקחת ומוחלפת; אם לא, תדעו איזו תכונה מקלקלת אותה.';

  @override
  String get g90Rule4 => 'כשאין שלישייה על השולחן, מחולקים עוד שלושה קלפים.';

  @override
  String get g90Tip1 =>
      'לכל שני קלפים יש בדיוק קלף אחד שמשלים אותם. בחרו שניים, חשבו מה השלישי, ואז חפשו אותו.';

  @override
  String get g90Tip2 => 'רמז בוחר שני קלפים של שלישייה, אבל אז הזמן לא נרשם.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count עיגולים',
      two: 'שני עיגולים',
      one: 'עיגול אחד',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count משולשים',
      two: 'שני משולשים',
      one: 'משולש אחד',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ריבועים',
      two: 'שני ריבועים',
      one: 'ריבוע אחד',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'כחול';

  @override
  String get g90Amber => 'ענבר';

  @override
  String get g90Pink => 'ורוד';

  @override
  String get g90Solid => 'מלא';

  @override
  String get g90Striped => 'מפוספס';

  @override
  String get g90Outlined => 'מתאר בלבד';

  @override
  String get g90FeatCount => 'כמות';

  @override
  String get g90FeatColour => 'צבע';

  @override
  String get g90FeatShape => 'צורה';

  @override
  String get g90FeatFill => 'מילוי';

  @override
  String g90NotTriple(Object features) {
    return 'זו לא שלישייה — לא הכל זהה ולא הכל שונה: $features.';
  }

  @override
  String get g90Triple => 'שלישייה!';

  @override
  String get g90CardsAdded => 'אין שלישייה על השולחן — נוספו 3 קלפים.';

  @override
  String get g90HintPicked => 'נבחרו שני קלפים של שלישייה — מצאו את השלישי.';

  @override
  String g90DeckCleared(Object time) {
    return 'החפיסה נגמרה! זמן: $time';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שלישיות',
      two: 'שתי שלישיות',
      one: 'שלישייה אחת',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count החטאות',
      two: 'שתי החטאות',
      one: 'החטאה אחת',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'חפיסה: $deck  ·  החטאות: $misses';
  }

  @override
  String get g90TapThree => 'הקישו על שלושה קלפים שיוצרים שלישייה.';

  @override
  String g90Card(Object number) {
    return 'קלף $number';
  }

  @override
  String get commonPicked => 'נבחר';

  @override
  String get g93Objective => 'גלו את הכלל שמאחורי חמישה מספרים ותנו את השישי.';

  @override
  String get g93Rule1 =>
      'הקלידו את התשובה במקלדת ולחצו על בדיקה. יש לכם שני ניסיונות.';

  @override
  String get g93Rule2 =>
      'לכל שאלה יש תשובה אחת בדיוק מבין 50 סוגי הסדרות שהמשחק מכיר; הכלל מוצג לאחר מכן.';

  @override
  String get g93Rule3 =>
      'תשובות נכונות ברצף בונות רצף. תשובה שגויה, ויתור או דילוג מסיימים אותו; תשובה נכונה אחרי רמז שומרת עליו אבל לא מוסיפה לו.';

  @override
  String get g93Tip1 =>
      'בדקו את ההפרשים בין המספרים. אם ההפרשים משתנים, בדקו את ההפרשים בין ההפרשים.';

  @override
  String get g93Tip2 => 'אם המספרים גדלים מהר מאוד, נסו לחלק כל אחד בקודמו.';

  @override
  String get g93Tip3 => 'רמז מראה לכם את ההפרשים.';

  @override
  String g93NotValue(Object value) {
    return 'לא $value — עוד ניסיון אחד.';
  }

  @override
  String get g93Tries => 'ניסיונות';

  @override
  String g93SeqLabel(Object terms) {
    return 'הסדרה $terms, ומה אחר כך?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'התשובה שלכם $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'הפרשים: $gaps';
  }

  @override
  String get g93NextSequence => 'הסדרה הבאה';

  @override
  String get g93GiveUp => 'ויתור';

  @override
  String get g93RightHint => 'נכון — בעזרת רמז.';

  @override
  String g93AnswerIs(Object answer) {
    return 'התשובה היא $answer.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'להוסיף $a בכל פעם.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'להחסיר $a בכל פעם.';
  }

  @override
  String get g93SeqDoubleEach => 'להכפיל ב־2 בכל פעם.';

  @override
  String get g93SeqTriple => 'לכפול ב־3 בכל פעם.';

  @override
  String get g93SeqTimesTen => 'לכפול ב־10 בכל פעם.';

  @override
  String get g93SeqHalve => 'לחלק ב־2 בכל פעם.';

  @override
  String get g93SeqSquares => 'ריבועים: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'להוסיף $a, ואז $b, לסירוגין.';
  }

  @override
  String get g93SeqEachTwice => 'כל מספר פעמיים, בספירה עולה.';

  @override
  String get g93SeqTriangles => 'מספרים משולשיים: בכל פעם מוסיפים אחד יותר.';

  @override
  String get g93SeqCubes => 'מספרי קוביות: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'לחבר את שני המספרים הקודמים.';

  @override
  String get g93SeqTimesFour => 'לכפול ב־4 בכל פעם.';

  @override
  String get g93SeqTimesFive => 'לכפול ב־5 בכל פעם.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return 'להוסיף $a, אחר כך $b, אחר כך $c: הצעד גדל ב־1.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return 'להוסיף $a, אחר כך $b, אחר כך $c: הצעד גדל ב־$k.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'ריבועים ועוד $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'ריבועים פחות 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'להכפיל, ואז להוסיף $a.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'להכפיל, ואז להחסיר $a.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return 'לכפול ב־3, ואז להחסיר $a.';
  }

  @override
  String get g93SeqPrimes => 'מספרים ראשוניים.';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2, 2 × 3, 3 × 4, וכן הלאה.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return 'להוסיף $a, אחר כך $b, אחר כך $c: הצעד מוכפל.';
  }

  @override
  String get g93SeqOddSquares => 'ריבועים של מספרים אי־זוגיים.';

  @override
  String get g93SeqSquaresDown => 'ריבועים, בספירה יורדת.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'להוסיף $a, ואז להחסיר $b, לסירוגין.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'שתי סדרות לסירוגין: באחת מוסיפים $a, בשנייה $b.';
  }

  @override
  String get g93SeqPowersMinusOne => 'אחד פחות מ־2, 4, 8, 16, וכן הלאה.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'להכפיל, ואז להוסיף $a, לסירוגין.';
  }

  @override
  String get g93SeqTimesOneMore =>
      'לכפול ב־2, אחר כך ב־3, אחר כך ב־4, וכן הלאה.';

  @override
  String get g93SeqAddThreeBefore => 'לחבר את שלושת המספרים הקודמים.';

  @override
  String get g93SeqDoubleAddBefore =>
      'להכפיל את המספר האחרון ולהוסיף את זה שלפניו.';

  @override
  String get g93SeqStepsSquares =>
      'להוסיף 1, אחר כך 4, אחר כך 9, אחר כך 16: ריבועים.';

  @override
  String get g93SeqStepsPrimes =>
      'להוסיף 2, אחר כך 3, אחר כך 5, אחר כך 7: ראשוניים.';

  @override
  String get g93SeqTetrahedral =>
      'להוסיף את המספרים המשולשיים 1, 3, 6, 10 … בזה אחר זה.';

  @override
  String get g93SeqCubesPlusOne => 'מספרי קוביות ועוד 1.';

  @override
  String get g93SeqCentredSquares =>
      'להוסיף 4, אחר כך 8, אחר כך 12: הצעד גדל ב־4.';

  @override
  String get g93SeqPowersPlusN => '‏2ⁿ + n: חזקה של 2 ועוד המיקום שלה.';

  @override
  String get g93SeqCollatz =>
      'מספר זוגי מחלקים ב־2; אי־זוגי כופלים ב־3 ומוסיפים 1.';

  @override
  String get g93SeqAddDigits => 'להוסיף למספר את הספרות שלו.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'לכתוב עוד $a אחד בסוף.';
  }

  @override
  String get g93SeqNextDigit => 'לכתוב את הספרה הבאה בסוף.';

  @override
  String get g93SeqTimesMinusTwo => 'לכפול ב־−2 בכל פעם.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return 'להחסיר $a, אחר כך $b, אחר כך $c: בכל פעם אחד יותר.';
  }

  @override
  String get g93SeqDivideThree => 'לחלק ב־3 בכל פעם.';

  @override
  String get g93SeqTimesTwoThree => 'לכפול ב־2, ואז ב־3, לסירוגין.';

  @override
  String get g93SeqPrimeSquares => 'ריבועים של מספרים ראשוניים.';

  @override
  String get g93SeqSumBefore => 'כל מספר הוא סכום כל המספרים שלפניו.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'להוסיף $a, ואז להכפיל, לסירוגין.';
  }

  @override
  String get commonOpAdd => 'חיבור';

  @override
  String get commonOpSubtract => 'חיסור';

  @override
  String get commonOpMultiply => 'כפל';

  @override
  String get commonOpDivide => 'חילוק';

  @override
  String commonPlace(Object number) {
    return 'הנחת $number';
  }

  @override
  String get commonUsed => 'בשימוש';

  @override
  String commonMadeFrom(Object expression) {
    return 'נוצר מתוך $expression';
  }

  @override
  String get commonRound => 'סיבוב';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count נקודות',
      two: 'שתי נקודות',
      one: 'נקודה אחת',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'הסיבוב הבא';

  @override
  String get commonRight => 'נכון!';

  @override
  String get commonMinus => 'מינוס';

  @override
  String get commonLives => 'חיים';

  @override
  String get commonOutOfLives => 'נגמרו החיים';

  @override
  String commonRightCount(Object count) {
    return 'תשובות נכונות: $count';
  }

  @override
  String get commonNewRun => 'ריצה חדשה';

  @override
  String get commonYourPick => 'הבחירה שלכם';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שניות',
      two: 'שתי שניות',
      one: 'שנייה אחת',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'השתמשו בכל ארבעת המספרים, כל אחד פעם אחת, עם + − × ÷ כדי להגיע ל־24.';

  @override
  String get g91Rule1 =>
      'הקישו על מספר, על פעולה, ואז על מספר נוסף: שניהם הופכים לתוצאה, במקום של המספר השני.';

  @override
  String get g91Rule2 => 'המשיכו עד שנשאר מספר אחד. אם הוא 24, ניצחתם.';

  @override
  String get g91Rule3 => 'החילוק מדויק — שברים כמו 8/3 נשמרים.';

  @override
  String get g91Rule4 => 'ביטול מחזיר צעד. לכל חלוקה יש פתרון.';

  @override
  String get g91Rule5 =>
      'פתרו חלוקות ברצף כדי לבנות רצף. רמז, תשובה או דילוג מסיימים את הרצף.';

  @override
  String get g91Tip1 =>
      'חפשו שני מספרים שיוצרים יחד 24 — 3 ו־8, 4 ו־6, 2 ו־12 — ונסו לבנות אחד מהם מהשאר.';

  @override
  String get g91Tip2 => 'בחלוקות קשות צריך שבר בדרך, או שיש מעט מאוד תשובות.';

  @override
  String get g91DivZero => 'אי אפשר לחלק באפס.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'זה יוצא $value, לא 24 — בטלו ונסו שוב.';
  }

  @override
  String get g91NoLonger => 'כבר אי אפשר להגיע מאלה ל־24 — בטלו.';

  @override
  String g91NextStep(Object step) {
    return 'הצעד הבא: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression — בעזרה';
  }

  @override
  String get g91NextDeal => 'החלוקה הבאה';

  @override
  String get g91OneAnswer => 'תשובה אחת';

  @override
  String get g91TapNumber => 'הקישו על מספר.';

  @override
  String get g91NowOperation => 'עכשיו פעולה — או מספר אחר.';

  @override
  String get g91NowSecond => 'עכשיו המספר השני.';

  @override
  String get g91Answer => 'תשובה';

  @override
  String get g92Objective =>
      'שלבו שישה מספרים עם + − × ÷ כדי להתקרב ככל האפשר ליעד.';

  @override
  String get g92Rule2 =>
      'כל צעד חייב לתת מספר שלם וגדול מאפס. לא חובה להשתמש בכל המספרים.';

  @override
  String get g92Rule3 =>
      'פגיעה ביעד מסיימת את הסיבוב. אחרת לחצו על סיום: המספר הקרוב ביותר נספר.';

  @override
  String get g92Rule4 =>
      'פגיעה מדויקת שווה 10, בטווח 5 שווה 7, בטווח 10 שווה 5. משחק הוא חמישה סיבובים; אפשר להגיע בדיוק לכל יעד.';

  @override
  String get g92Tip1 =>
      'התקרבו ליעד קודם עם המספרים הגדולים, ואז תקנו את ההפרש עם הקטנים.';

  @override
  String get g92Tip2 => 'כפל במספר קטן והוספה או החסרה של אחר היא הדרך הרגילה.';

  @override
  String get g92SubOrder => 'מחסרים את הקטן מהגדול — התוצאות נשארות מעל אפס.';

  @override
  String get g92NotExact => 'זה לא מתחלק בדיוק.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'מדויק! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'הכי קרוב: $value, במרחק $off. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'דרך אחת: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'סיבובים: $scores (מתוך $max)';
  }

  @override
  String get g92Dealing => 'מחלקים…';

  @override
  String g92TargetLabel(Object target) {
    return 'יעד $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'הכי קרוב עד כה: $value (במרחק $off).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'סיום — $count נקודות',
      two: 'סיום — שתי נקודות',
      one: 'סיום — נקודה אחת',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective => 'מצאו את הפריט האחד מתוך חמישה שלא שייך.';

  @override
  String get g94Rule1 =>
      'ארבעה פריטים חולקים משהו — צורה, צבע, סוג מספר, קבוצת מילים. הקישו על החמישי.';

  @override
  String get g94Rule2 => 'בכל סיבוב תשובה אחת בדיוק; הסיבה מוצגת אחרי הבחירה.';

  @override
  String get g94Rule3 =>
      'ריצה היא 100 סיבובים עם 3 חיים. בחירה שגויה עולה חיים.';

  @override
  String get g94Rule4 =>
      'הסיבובים נעשים קשים יותר: הצורות משתנות ביותר דרכים, המספרים לפי כללים עדינים יותר והמילים מקבוצות קרובות יותר.';

  @override
  String get g94Tip1 =>
      'בדקו כל תכונה בתורה: בצורות, את הצורה, הצבע, המילוי והגודל.';

  @override
  String get g94Tip2 =>
      'במספרים, נסו זוגי ואי־זוגי, כפולות, ריבועים וראשוניים.';

  @override
  String g94AllRounds(Object count) {
    return 'כל $count הסיבובים!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'החיים נגמרו בסיבוב $round';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return 'סיבוב $round מתוך $total: מה לא שייך?';
  }

  @override
  String get g94TapOdd => 'הקישו על יוצא הדופן.';

  @override
  String g94RightReason(Object reason) {
    return 'נכון! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'לא זה. $reason';
  }

  @override
  String g94Item(Object number) {
    return 'פריט $number';
  }

  @override
  String get g94TheOdd => 'יוצא הדופן';

  @override
  String get g95Objective =>
      'צפו בתבנית שמצוירת על הנקודות, ואז ציירו אותה שוב.';

  @override
  String get g95Rule1 => 'התבנית מצוירת קו אחר קו, ואז מוסתרת.';

  @override
  String get g95Rule2 =>
      'ציירו אותה בהחלקה אחת — או הקישו על הנקודות לפי הסדר. קו שעובר מעל נקודה שלא נוצלה מצרף אותה, כמו בנעילת טלפון.';

  @override
  String get g95Rule3 =>
      'הרימו את האצבע כדי לבדוק. התבניות מתחילות ב־4 נקודות וגדלות באחת על כל שתי תשובות נכונות, עד 9.';

  @override
  String get g95Rule4 =>
      'יש לכם 3 חיים. תבנית שגויה עולה אחד ומציגה את הנכונה.';

  @override
  String get g95Tip1 => 'תארו לעצמכם את הצורה: למטה, לרוחב, במעלה האלכסון.';

  @override
  String get g95Tip2 => 'שימו לב מאיפה מתחילים — הנקודה הראשונה מוקפת.';

  @override
  String get g95Watch => 'צפו…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'עכשיו ציירו — $count נקודות.',
      two: 'עכשיו ציירו — שתי נקודות.',
      one: 'עכשיו ציירו — נקודה אחת.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return '$drawn מתוך $total נקודות.';
  }

  @override
  String get g95NotQuite => 'לא בדיוק — התבנית הנכונה בירוק.';

  @override
  String get g95ClearDrawing => 'מחיקת הציור שלי';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count תבניות נכונות',
      two: 'שתי תבניות נכונות',
      one: 'תבנית נכונה אחת',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return 'תבנית של $count נקודות';
  }

  @override
  String get g95NextPattern => 'התבנית הבאה';

  @override
  String g95Drawn(Object order) {
    return 'צוירה $order';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'תבנית $order';
  }

  @override
  String get g96Objective => 'מצאו את האפשרות שהיא הצורה מסובבת — לא הפוכה.';

  @override
  String get g96Rule1 =>
      'אפשרות אחת היא הצורה מסובבת ברבע, בחצי או בשלושה רבעים. האחרות הן תמונת המראה שלה, או צורה עם משבצת אחת שהוזזה.';

  @override
  String g96Rule2(Object seconds) {
    return 'בכל סיבוב יש $seconds שניות. בחירה נכונה שווה 10 ועוד נקודה על כל שנייה שנשארה.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'ריצה היא $rounds סיבובים; הצורות גדלות עם הזמן.';
  }

  @override
  String get g96Tip1 => 'בחרו קצה אחד של הצורה ועקבו אחריו מסביב.';

  @override
  String get g96Tip2 =>
      'תמונת מראה אף פעם לא תתאים בסיבוב — בדקו באיזה צד הבליטה.';

  @override
  String get g96QuarterCw => 'רבע סיבוב עם כיוון השעון';

  @override
  String get g96HalfTurn => 'חצי סיבוב';

  @override
  String get g96QuarterCcw => 'רבע סיבוב נגד כיוון השעון';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'נגמר הזמן! אפשרות $option הייתה $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'נכון — $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'לא זו. אפשרות $option הייתה $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return 'נכונות: $right מתוך $total';
  }

  @override
  String g96Shape(Object shape) {
    return 'צורה: $shape';
  }

  @override
  String get g96Which => 'איזו מסובבת ולא הפוכה?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשארו $count שניות',
      two: 'נשארו שתי שניות',
      one: 'נשארה שנייה אחת',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'אפשרות $number';
  }

  @override
  String get g96TheTurned => 'הצורה המסובבת';

  @override
  String get g97Objective =>
      'הקישו על שם הצבע שבו המילה כתובה — לא על המילה עצמה.';

  @override
  String get g97Rule1 => 'המילה כחול כתובה בדיו אדומה: הקישו על אדום.';

  @override
  String get g97Rule2 =>
      'לפעמים המילה תואמת לדיו, כך שאי אפשר פשוט להתעלם ממנה.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'יש לכם $seconds שניות. כל תשובה שגויה עולה $penalty מהן ומסיימת את הרצף.';
  }

  @override
  String get g97Rule4 =>
      'בסוף תראו את אפקט סטרופ האישי: כמה זמן נוסף לקח לכם כשהמילה והדיו לא התאימו.';

  @override
  String get g97Tip1 => 'הסתכלו על הצבע, לא על האותיות — טשטשו קצת את המבט.';

  @override
  String get g97Tip2 => 'הדיוק חשוב: טעות עולה יותר זמן מתשובה זהירה.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes טעויות, רצף שיא $streak.',
      two: 'שתי טעויות, רצף שיא $streak.',
      one: 'טעות אחת, רצף שיא $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'מילים לא תואמות האטו אתכם ב־$ms ms';
  }

  @override
  String g97Faster(Object ms) {
    return 'במילים לא תואמות הייתם מהירים ב־$ms ms';
  }

  @override
  String g97Effect(Object effect, Object summary) {
    return '$effect. $summary';
  }

  @override
  String g97SecondsShort(Object count) {
    return '$count שנ׳';
  }

  @override
  String get g97NameInk => 'ציינו את צבע הדיו,\nלא את המילה.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'המילה $word, צבע הדיו: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'נכון — רצף $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'שגוי — −$penalty שנ׳';
  }

  @override
  String get g98Objective => 'הקישו ברגע שהלוח הופך ירוק.';

  @override
  String get g98Rule1 =>
      'הקישו על הלוח כדי להתחיל. חכו כשהוא כהה — ההמתנה אקראית.';

  @override
  String get g98Rule2 => 'כשהוא הופך ירוק, הקישו מהר ככל שתוכלו.';

  @override
  String g98Rule3(Object ms) {
    return 'הקשה לפני הירוק, או בתוך $ms ms ממנו (מהר מכל תגובה אנושית, כלומר ניחוש), היא פתיחה שגויה: הסיבוב מתבצע שוב.';
  }

  @override
  String get g98Rule4 => 'עשרה סיבובים; הניקוד הוא הממוצע.';

  @override
  String get g98Tip1 => 'הניחו אצבע ממש מעל הלוח.';

  @override
  String get g98Tip2 => 'הסתכלו על הלוח, לא על האצבע.';

  @override
  String get g98TapToStart => 'הקישו להתחלה';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count סיבובים',
      two: 'שני סיבובים',
      one: 'סיבוב אחד',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'הקישו!';

  @override
  String get g98WaitGreen => 'חכו לירוק…';

  @override
  String g98RoundOf(Object round, Object total) {
    return 'סיבוב $round מתוך $total';
  }

  @override
  String get g98TooSoon => 'מוקדם מדי!';

  @override
  String g98TryAgain(Object round) {
    return 'הקישו כדי לנסות שוב את סיבוב $round';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms ms';
  }

  @override
  String g98TapForRound(Object round) {
    return 'הקישו לסיבוב $round';
  }

  @override
  String g98AverageOf(Object count) {
    return 'ממוצע של $count';
  }

  @override
  String get g98AvgMs => 'ממוצע';

  @override
  String get g98BestMs => 'שיא ms';

  @override
  String g98AverageMs(Object ms) {
    return 'ממוצע $ms ms';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'הכי מהיר $fastest ms, הכי איטי $slowest ms';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פתיחות שגויות',
      two: 'שתי פתיחות שגויות',
      one: 'פתיחה שגויה אחת',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective => 'גלגלו את הכדור אל היעד בלי ליפול לחור.';

  @override
  String get g100Rule1 =>
      'החליקו, השתמשו בחצים או במקשי החצים כדי להטות את הלוח. הכדור מתגלגל עד שקיר עוצר אותו.';

  @override
  String get g100Rule2 => 'גלגול מעל היעד מפיל את הכדור פנימה: השלב הושלם.';

  @override
  String get g100Rule3 =>
      'גלגול מעל חור מפיל את הכדור גם שם — והוא חוזר להתחלה.';

  @override
  String g100Rule4(Object levels) {
    return 'בכל שלב מוצג הפאר, מספר המהלכים המינימלי. השלימו שלב כדי לפתוח את הבא; יש $levels שלבים.';
  }

  @override
  String get g100Tip1 =>
      'חשבו אחורה: אילו קירות יכולים לעצור את הכדור בקו אחד עם היעד?';

  @override
  String get g100Tip2 =>
      'רמז מראה את המהלך הראשון בדרך קצרה ביותר ממקום הכדור.';

  @override
  String get g100IntoHole => 'נפל לחור — חזרה להתחלה.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'שלב $level ב־$moves מהלכים',
      two: 'שלב $level בשני מהלכים',
      one: 'שלב $level במהלך אחד',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'זה פאר!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'שלב $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count חורים',
      two: 'שני חורים',
      one: 'חור אחד',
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
    return 'הכדור בשורה $ballRow, עמודה $ballCol; היעד בשורה $goalRow, עמודה $goalCol';
  }

  @override
  String g100Try(Object direction) {
    return 'נסו $direction.';
  }

  @override
  String get g100Swipe => 'החליקו כדי להטות את הלוח.';

  @override
  String g100Tilt(Object direction) {
    return 'הטיה $direction';
  }

  @override
  String get g94OthersCircles => 'כל השאר עיגולים.';

  @override
  String get g94OthersTriangles => 'כל השאר משולשים.';

  @override
  String get g94OthersSquares => 'כל השאר ריבועים.';

  @override
  String get g94OthersPentagons => 'כל השאר מחומשים.';

  @override
  String get g94OthersStars => 'כל השאר כוכבים.';

  @override
  String get g94OthersBlue => 'כל השאר כחולים.';

  @override
  String get g94OthersAmber => 'כל השאר בצבע ענבר.';

  @override
  String get g94OthersGreen => 'כל השאר ירוקים.';

  @override
  String get g94OthersRed => 'כל השאר אדומים.';

  @override
  String get g94OthersSolid => 'כל השאר מלאים.';

  @override
  String get g94OthersOutlined => 'כל השאר במתאר בלבד.';

  @override
  String get g94OthersLarge => 'כל השאר גדולים.';

  @override
  String get g94OthersSmall => 'כל השאר קטנים.';

  @override
  String get g94OthersEven => 'כל השאר זוגיים.';

  @override
  String get g94OthersOdd => 'כל השאר אי־זוגיים.';

  @override
  String g94OthersMultiple(Object n) {
    return 'כל השאר כפולות של $n.';
  }

  @override
  String get g94OthersTwoDigit => 'כל השאר מספרים דו־ספרתיים.';

  @override
  String get g94OthersSquareNumbers => 'כל השאר מספרים ריבועיים.';

  @override
  String get g94OthersPrime => 'כל השאר מספרים ראשוניים.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'בכל השאר סכום הספרות הוא $n.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'כל השאר פירות — $word לא.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'כל השאר ירקות — $word לא.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'כל השאר צבעים — $word לא.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'כל השאר יונקים — $word לא.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'כל השאר ציפורים — $word לא.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'כל השאר דגים — $word לא.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'כל השאר כוכבי לכת — $word לא.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'כל השאר מתכות — $word לא.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'כל השאר כלי נגינה — $word לא.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'כל השאר ימי השבוע — $word לא.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'כל השאר חודשים — $word לא.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'כל השאר איברי גוף — $word לא.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'כל השאר רהיטים — $word לא.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'כל השאר כלי עבודה — $word לא.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'כל השאר כלי תחבורה — $word לא.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'כל השאר עצים — $word לא.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'כל השאר ענפי ספורט — $word לא.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'כל השאר תופעות מזג אוויר — $word לא.';
  }

  @override
  String g94ShapeDescription(
    Object size,
    Object fill,
    Object colour,
    Object shape,
  ) {
    return '$shape $colour $fill $size';
  }

  @override
  String get g94Circle => 'עיגול';

  @override
  String get g94Triangle => 'משולש';

  @override
  String get g94Square => 'ריבוע';

  @override
  String get g94Pentagon => 'מחומש';

  @override
  String get g94Star => 'כוכב';

  @override
  String get g94DescBlue => 'כחול';

  @override
  String get g94DescAmber => 'בצבע ענבר';

  @override
  String get g94DescGreen => 'ירוק';

  @override
  String get g94DescRed => 'אדום';

  @override
  String get g94DescSolid => 'מלא';

  @override
  String get g94DescOutlined => 'במתאר בלבד';

  @override
  String get g94DescLarge => 'גדול';

  @override
  String get g94DescSmall => 'קטן';

  @override
  String get g99Objective => 'כל אות בפתגם הוחלפה באחרת. גלו איזו היא איזו.';

  @override
  String get g99Rule1 =>
      'כל אות מייצגת אות אחרת אחת, אותה אחת לאורך כל המשפט, ואף פעם לא את עצמה.';

  @override
  String get g99Rule2 =>
      'הקישו על אות בחידה, ואז על האות שאתם חושבים שהיא מייצגת. כל המופעים משתנים יחד.';

  @override
  String get g99Rule3 =>
      'אותיות ירוקות הן רמזים ואי אפשר לשנות אותן. אות שהשתמשתם בה פעמיים מאדימה.';

  @override
  String get g99Rule4 => 'פתרו בלי רמזים כדי לקבוע זמן שיא.';

  @override
  String get g99Tip1 =>
      'מילים של אות אחת הן A או I. המילה THE היא המילה הנפוצה ביותר בת שלוש אותיות.';

  @override
  String get g99Tip2 => 'האות המופיעה הכי הרבה היא לעתים קרובות E, T או A.';

  @override
  String get g99ClearLetters => 'מחיקת האותיות שלי';

  @override
  String g99CrackedIn(Object time) {
    return 'פוצח! זמן: $time';
  }

  @override
  String get g99NewCipher => 'צופן חדש';

  @override
  String get g99AllPlacedWrong => 'כל האותיות הונחו, אבל חלקן שגויות.';

  @override
  String get g99RedTwice => 'אות אדומה משמשת לשתי אותיות שונות.';

  @override
  String get g99TapLetter => 'הקישו על אות בחידה.';

  @override
  String g99PickFor(Object letter) {
    return 'עכשיו בחרו מה $letter מייצגת.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'צופן $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'נקראת $letter';
  }

  @override
  String get g99Unknown => 'לא ידוע';

  @override
  String get g99Clue => 'רמז';

  @override
  String get g99UsedTwice => 'בשימוש כפול';

  @override
  String get g21Objective =>
      'מלאו כל משבצת לבנה כך שהתשובות במאוזן ובמאונך יתאימו להגדרות.';

  @override
  String get g21Rule1 =>
      'הקישו על משבצת כדי לבחור אותה; הקישו שוב כדי להחליף בין מאוזן למאונך.';

  @override
  String get g21Rule2 => 'הקלידו במקלדת שלמטה.';

  @override
  String get g21Rule3 => 'ההגדרה המודגשת היא זו שעליה אתם עונים.';

  @override
  String get g21Rule4 => 'בדיקה מסמנת אותיות שגויות באדום.';

  @override
  String get g21Tip1 => 'התחילו בתשובות שאתם בטוחים בהן; ההצלבות יעשו את השאר.';

  @override
  String get g21Tip2 =>
      'אות מצטלבת שאתם סומכים עליה פוסלת את רוב האפשרויות האחרות.';

  @override
  String get g21ChoosePuzzle => 'בחירת תשבץ';

  @override
  String get g21CheckLetters => 'בדיקת אותיות';

  @override
  String get g21RevealAnswer => 'חשיפת התשובה';

  @override
  String g21PuzzleComplete(Object name) {
    return '“$name” הושלם';
  }

  @override
  String get g21Across => 'מאוזן';

  @override
  String get g21Down => 'מאונך';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction — $clue';
  }

  @override
  String get g21Blocked => 'חסומה';

  @override
  String g21ClueNumber(Object number) {
    return 'הגדרה $number';
  }

  @override
  String get g21Wrong => 'שגוי';

  @override
  String g21Key(Object letter) {
    return 'מקש $letter';
  }

  @override
  String get settingsRate => 'דרגו את Gamez';

  @override
  String get settingsRateSubtitle => 'השאירו דירוג או ביקורת בחנות.';

  @override
  String get storeCouldNotOpen => 'לא הצלחנו לפתוח את דף החנות כרגע.';

  @override
  String get updateTitle => 'יש עדכון זמין';

  @override
  String get updateBody => 'יצאה גרסה חדשה של Gamez. הניקוד וההתקדמות נשמרים.';

  @override
  String get updateNow => 'לעדכן עכשיו';

  @override
  String get updateLater => 'אחר כך';

  @override
  String get updateRequiredTitle => 'נדרש עדכון';

  @override
  String get updateRequiredBody =>
      'הגרסה הזו של Gamez כבר לא נתמכת. עדכנו כדי להמשיך לשחק. הניקוד וההתקדמות נשמרים.';
}
