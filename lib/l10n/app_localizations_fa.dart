// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline =>
      '100 بازی فکری. یکی را انتخاب کنید و رکوردتان را بشکنید!';

  @override
  String get homeSearchHint => 'جستجوی بازی…';

  @override
  String get homeNoResults => 'بازی‌ای پیدا نشد.';

  @override
  String get homeCategoryAll => 'همه';

  @override
  String get settingsTitle => 'تنظیمات';

  @override
  String get settingsSectionLook => 'ظاهر';

  @override
  String get settingsColors => 'رنگ‌ها';

  @override
  String get paletteNamePow => 'بوم';

  @override
  String get paletteNameJungle => 'جنگل';

  @override
  String get paletteNamePopArt => 'پاپ‌آرت';

  @override
  String get settingsTheme => 'پوسته';

  @override
  String get settingsThemeLight => 'روشن';

  @override
  String get settingsThemeDark => 'تیره';

  @override
  String get settingsThemeSystem => 'سیستم';

  @override
  String get settingsTextSize => 'اندازهٔ متن';

  @override
  String get settingsTextSizeStandard => 'معمولی';

  @override
  String get settingsTextSizeLarge => 'بزرگ';

  @override
  String get settingsTextSizeLarger => 'بزرگ‌تر';

  @override
  String get settingsLanguage => 'زبان';

  @override
  String get settingsLanguageDevice => 'زبان دستگاه';

  @override
  String get settingsSectionSound => 'صدا و لرزش';

  @override
  String get settingsSounds => 'صداها';

  @override
  String get settingsSoundsSubtitle =>
      'جلوه‌های صوتی کمیک برای حرکت‌ها، بردها و اشتباه‌ها.';

  @override
  String get settingsVibration => 'لرزش';

  @override
  String get settingsVibrationSubtitle =>
      'لرزش ملایم هنگام حرکت، برد و اشتباه.';

  @override
  String get settingsMotion => 'حرکت';

  @override
  String get settingsMotionOff =>
      'پویانمایی‌ها خاموش است، چون گزینهٔ کاهش حرکت در دستگاه روشن است.';

  @override
  String get settingsMotionOn =>
      'بازی‌ها پویانمایی دارند. برای خاموش کردن آن‌ها، کاهش حرکت را در تنظیمات دستگاه روشن کنید.';

  @override
  String get settingsSectionSupport => 'پشتیبانی و اطلاعات';

  @override
  String get settingsAbout => 'درباره';

  @override
  String get settingsLicenses => 'مجوزها';

  @override
  String get settingsAboutBlurb =>
      '100 بازی فکری که مثل کتاب کمیک طراحی شده‌اند.';

  @override
  String get feedbackProblemTitle => 'گزارش مشکل';

  @override
  String get feedbackIdeaTitle => 'پیشنهاد قابلیت';

  @override
  String get feedbackOtherTitle => 'ارسال بازخورد';

  @override
  String get feedbackProblemSubtitle => 'چیزی خراب، اشتباه یا گیج‌کننده است';

  @override
  String get feedbackIdeaSubtitle =>
      'ایده‌ای که Gamez را سرگرم‌کننده‌تر می‌کند';

  @override
  String get feedbackOtherSubtitle => 'هر چیز دیگری که دوست دارید بدانیم';

  @override
  String get feedbackProblemChip => 'مشکل';

  @override
  String get feedbackIdeaChip => 'ایده';

  @override
  String get feedbackOtherChip => 'بازخورد';

  @override
  String get feedbackCouldNotOpen =>
      'وب‌سایت باز نشد. پیامتان را کپی کنید و آن را در ikompoz.com/contact جای‌گذاری کنید.';

  @override
  String get feedbackCopiedPasteIt =>
      'کپی شد. آن را در ikompoz.com/contact جای‌گذاری کنید.';

  @override
  String get feedbackCopyMessage => 'کپی پیام من';

  @override
  String get feedbackContinue => 'ادامه در ikompoz.com';

  @override
  String get feedbackProblemIntro =>
      'بگویید چه مشکلی پیش آمد. همهٔ گزارش‌ها را می‌خوانیم و توضیح روشن کمک می‌کند زودتر رفعش کنیم.';

  @override
  String get feedbackIdeaIntro =>
      'چه چیزی Gamez را برایتان بهتر می‌کند؟ همهٔ ایده‌ها را می‌خوانیم؛ چه بازی تازه باشد، چه مرحلهٔ جدید یا تغییری کوچک.';

  @override
  String get feedbackOtherIntro =>
      'چیزی که دوست دارید، چیزی که دوست ندارید، چیزی که کاش جور دیگری بود. همهٔ پیام‌ها را می‌خوانیم.';

  @override
  String get feedbackProblemHint =>
      'کدام بازی را انجام می‌دادید، چه اتفاقی افتاد و انتظار داشتید چه شود؟';

  @override
  String get feedbackIdeaHint =>
      'دوست دارید چه چیزی بازی کنید یا چه کاری انجام دهید که الان نمی‌شود؟';

  @override
  String get feedbackOtherHint => 'پیام شما';

  @override
  String feedbackMinLength(int count) {
    return 'دست‌کم $count نویسه بنویسید.';
  }

  @override
  String get feedbackPrivacyNote =>
      'پیامتان در وب‌سایت ما باز می‌شود و آنجا نام و ایمیل خود را می‌نویسید تا بتوانیم پاسخ دهیم. لطفاً اطلاعات شخصی را داخل خود پیام نگذارید.';

  @override
  String get feedbackIncludeDetails => 'افزودن جزئیات فنی';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'کمک می‌کند علت را زودتر پیدا کنیم. چیزی در آن‌ها هویت شما را مشخص نمی‌کند.';

  @override
  String get feedbackHideDetails => 'پنهان کردن جزئیات';

  @override
  String get feedbackSeeDetails => 'دیدن موارد ارسالی';

  @override
  String get feedbackProblemThanks =>
      'گزارش شما در وب‌سایت ما پر شده است. نام و ایمیلتان را اضافه کنید و دکمهٔ ارسال را بزنید. همه را می‌خوانیم و هرچه بتوانیم هر چه زودتر رفع می‌کنیم.';

  @override
  String get feedbackIdeaThanks =>
      'ایدهٔ شما در وب‌سایت ما پر شده است. نام و ایمیلتان را اضافه کنید و دکمهٔ ارسال را بزنید. هر پیشنهاد خوانده می‌شود و هنگام برنامه‌ریزی کارهای بعدی سنجیده می‌شود.';

  @override
  String get feedbackOtherThanks =>
      'پیام شما در وب‌سایت ما پر شده است. نام و ایمیلتان را اضافه کنید و دکمهٔ ارسال را بزنید — همه را می‌خوانیم.';

  @override
  String get feedbackAlmostThere => 'کم مانده';

  @override
  String get feedbackYourReference => 'کد پیگیری شما';

  @override
  String get feedbackReferenceNote =>
      'در موضوع پیام آمده است. اگر دربارهٔ این پیام به ما نوشتید، آن را ذکر کنید.';

  @override
  String get commonCopy => 'کپی';

  @override
  String get commonCopied => 'کپی شد';

  @override
  String get commonDone => 'تمام';

  @override
  String get commonCancel => 'لغو';

  @override
  String get commonNewGame => 'بازی جدید';

  @override
  String get gameRestartTitle => 'بازی تازه‌ای شروع شود؟';

  @override
  String get gameRestartBody => 'پیشرفت فعلی شما از دست می‌رود.';

  @override
  String get gameHowToPlay => 'راهنمای بازی';

  @override
  String get gameNewGameTooltip => 'بازی جدید';

  @override
  String get gameNewPersonalBest => 'رکورد شخصی تازه!';

  @override
  String get howToPlayObjective => 'هدف';

  @override
  String get howToPlayTips => 'نکته‌ها';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'سودوکو';

  @override
  String get game03Name => 'مین‌روب';

  @override
  String get game04Name => 'مار';

  @override
  String get game05Name => 'بلوک‌های ریزان';

  @override
  String get game06Name => 'پازل 15';

  @override
  String get game07Name => 'چهار در یک ردیف';

  @override
  String get game08Name => 'نونوگرام';

  @override
  String get game09Name => 'حدس کلمه';

  @override
  String get game10Name => 'خاموشی چراغ‌ها';

  @override
  String get game11Name => 'رمزشکن';

  @override
  String get game12Name => 'سیل رنگ';

  @override
  String get game13Name => 'مسیر رنگی';

  @override
  String get game14Name => 'سوکوبان';

  @override
  String get game15Name => 'لوله‌ها';

  @override
  String get game16Name => 'پژواک رنگ';

  @override
  String get game17Name => 'بازی حافظه';

  @override
  String get game18Name => 'نبرد دریایی';

  @override
  String get game19Name => 'مرد آویزان';

  @override
  String get game20Name => 'کلمه‌یاب';

  @override
  String get game21Name => 'جدول کوچک';

  @override
  String get game22Name => 'پازل 8';

  @override
  String get game23Name => 'کاکورو';

  @override
  String get game24Name => 'هیتوری';

  @override
  String get game25Name => 'نوریکابه';

  @override
  String get game26Name => 'اسلیدرلینک';

  @override
  String get game27Name => 'آکاری';

  @override
  String get game28Name => 'چادرها';

  @override
  String get game29Name => 'برش‌های نونوگرام';

  @override
  String get game30Name => 'قفس‌های ریاضی';

  @override
  String get game31Name => 'حساب حروف';

  @override
  String get game32Name => 'مربع جادویی';

  @override
  String get game33Name => 'دروازه‌های منطقی';

  @override
  String get game34Name => 'نیم';

  @override
  String get game35Name => 'نقطه و مربع';

  @override
  String get game36Name => 'دوز';

  @override
  String get game37Name => 'گوموکو';

  @override
  String get game38Name => 'ریورسی';

  @override
  String get game39Name => 'معمای شطرنج';

  @override
  String get game40Name => 'چکرز';

  @override
  String get game41Name => 'ماژونگ';

  @override
  String get game42Name => 'سالیتر کلاندایک';

  @override
  String get game43Name => 'فری‌سل';

  @override
  String get game44Name => 'سالیتر عنکبوت';

  @override
  String get game45Name => 'منقله';

  @override
  String get game46Name => 'برج هانوی';

  @override
  String get game47Name => 'هزارتو';

  @override
  String get game48Name => 'کوتاه‌ترین مسیر';

  @override
  String get game49Name => 'پل‌ها';

  @override
  String get game50Name => 'معمای دودویی';

  @override
  String get game51Name => 'معمای اینشتین';

  @override
  String get game52Name => 'نبرد ستاره‌ها';

  @override
  String get game53Name => 'دماسنج';

  @override
  String get game54Name => 'بینایرو';

  @override
  String get game55Name => 'آسمان‌خراش‌ها';

  @override
  String get game56Name => 'فوتوشیکی';

  @override
  String get game57Name => 'هیداتو';

  @override
  String get game58Name => 'نامبریکس';

  @override
  String get game59Name => 'کالکودوکو';

  @override
  String get game60Name => 'سوگورو';

  @override
  String get game61Name => 'کهکشان‌ها';

  @override
  String get game62Name => 'یین و یانگ';

  @override
  String get game63Name => 'دومینوسا';

  @override
  String get game64Name => 'ماسیو';

  @override
  String get game65Name => 'جویبار';

  @override
  String get game66Name => 'موچیکورو';

  @override
  String get game67Name => 'شاکاشاکا';

  @override
  String get game68Name => 'پازل بلوکی';

  @override
  String get game69Name => 'تنگرام';

  @override
  String get game70Name => 'پنتومینو';

  @override
  String get game71Name => 'مرتب‌سازی رنگ';

  @override
  String get game72Name => 'مرتب‌سازی آب';

  @override
  String get game73Name => 'مرتب‌سازی توپ';

  @override
  String get game74Name => 'میخ‌بازی';

  @override
  String get game75Name => 'میخ‌بازی لوزی';

  @override
  String get game76Name => 'ترافیک';

  @override
  String get game77Name => 'فرار بلوک';

  @override
  String get game78Name => 'آشفتگی پارکینگ';

  @override
  String get game79Name => 'جورچین منطقی';

  @override
  String get game80Name => 'هزارتوی آینه';

  @override
  String get game81Name => 'جعبهٔ لیزر';

  @override
  String get game82Name => 'حذف عدد';

  @override
  String get game83Name => 'سودوکوی جورچینی';

  @override
  String get game84Name => 'سودوکوی پیکانی';

  @override
  String get game85Name => 'سودوکوی قاتل';

  @override
  String get game86Name => 'N وزیر';

  @override
  String get game87Name => 'گردش اسب';

  @override
  String get game88Name => 'رنگ‌آمیزی نقشه';

  @override
  String get game89Name => 'مسیر اویلر';

  @override
  String get game90Name => 'سه‌تایی';

  @override
  String get game91Name => 'بازی 24';

  @override
  String get game92Name => 'عدد هدف';

  @override
  String get game93Name => 'حدس دنباله';

  @override
  String get game94Name => 'ناجور را پیدا کن';

  @override
  String get game95Name => 'قفل الگو';

  @override
  String get game96Name => 'چرخش ذهنی';

  @override
  String get game97Name => 'چالش استروپ';

  @override
  String get game98Name => 'زمان واکنش';

  @override
  String get game99Name => 'رمزگشایی';

  @override
  String get game100Name => 'هزارتوی لغزان';

  @override
  String get categoryArcade => 'آرکید';

  @override
  String get categoryCard => 'ورق';

  @override
  String get categoryChess => 'شطرنج';

  @override
  String get categoryCognitive => 'شناختی';

  @override
  String get categoryDeduction => 'استنتاج';

  @override
  String get categoryFitting => 'چیدمان';

  @override
  String get categoryGraph => 'گراف';

  @override
  String get categoryJumping => 'پرشی';

  @override
  String get categoryLogic => 'منطق';

  @override
  String get categoryMatching => 'جفت‌یابی';

  @override
  String get categoryMath => 'ریاضی';

  @override
  String get categoryMemory => 'حافظه';

  @override
  String get categoryNavigation => 'مسیریابی';

  @override
  String get categoryNumber => 'عددی';

  @override
  String get categoryOptics => 'نور';

  @override
  String get categoryPath => 'مسیر';

  @override
  String get categoryPattern => 'الگو';

  @override
  String get categoryPuzzle => 'معما';

  @override
  String get categoryRotation => 'چرخشی';

  @override
  String get categorySliding => 'لغزشی';

  @override
  String get categorySorting => 'مرتب‌سازی';

  @override
  String get categorySpatial => 'فضایی';

  @override
  String get categoryStrategy => 'راهبردی';

  @override
  String get categoryToggle => 'کلیدی';

  @override
  String get categoryTwoPlayer => 'دونفره';

  @override
  String get categoryWord => 'کلمه';

  @override
  String get game01Description => 'کاشی‌ها را ادغام کنید تا به 2048 برسید.';

  @override
  String get game02Description =>
      'رقم‌های 1 تا 9 را بدون تکرار در هر ردیف، ستون یا مربع بنویسید.';

  @override
  String get game03Description => 'خانه‌ها را باز کنید و مین‌ها را پرچم بزنید.';

  @override
  String get game04Description => 'غذا بخورید، بلندتر شوید و به خودتان نخورید.';

  @override
  String get game05Description =>
      'قطعه‌های ریزان را روی هم بچینید و خط‌ها را پاک کنید.';

  @override
  String get game06Description => 'کاشی‌های 1 تا 15 را به ترتیب بچینید.';

  @override
  String get game07Description => 'مهره بیندازید و 4 تا را در یک ردیف بچینید.';

  @override
  String get game08Description => 'با سرنخ‌های ردیف و ستون خانه‌ها را پر کنید.';

  @override
  String get game09Description => 'کلمهٔ 5 حرفی را در 6 تلاش حدس بزنید.';

  @override
  String get game10Description => 'کلید بزنید تا همهٔ چراغ‌ها خاموش شوند.';

  @override
  String get game11Description => 'رمز مخفی 4 رنگی را حدس بزنید.';

  @override
  String get game12Description => 'با انتخاب رنگ‌ها کل جدول را بگیرید.';

  @override
  String get game13Description =>
      'نقطه‌های هم‌رنگ را وصل کنید و همهٔ خانه‌ها را پر کنید.';

  @override
  String get game14Description => 'جعبه‌ها را به خانه‌های هدف هل دهید.';

  @override
  String get game15Description =>
      'لوله‌ها را بچرخانید تا منبع به مقصد وصل شود.';

  @override
  String get game16Description => 'دنبالهٔ رو به رشد رنگ‌ها را تکرار کنید.';

  @override
  String get game17Description => 'کارت‌ها را برگردانید و جفت‌ها را پیدا کنید.';

  @override
  String get game18Description => 'ناوگان دشمن را غرق کنید.';

  @override
  String get game19Description => 'پیش از کامل شدن نقاشی، کلمه را حدس بزنید.';

  @override
  String get game20Description => 'کلمه‌های پنهان را در جدول حروف پیدا کنید.';

  @override
  String get game21Description => 'یک جدول کلمات متقاطع 5×5 حل کنید.';

  @override
  String get game22Description => '8 کاشی را به ترتیب بچینید.';

  @override
  String get game23Description =>
      'رقم‌ها را طوری بنویسید که جمع هر دسته برابر سرنخ شود.';

  @override
  String get game24Description => 'خانه‌ها را سایه بزنید تا عدد تکراری نماند.';

  @override
  String get game25Description => 'جدول را به جزیره‌ها و دریا تقسیم کنید.';

  @override
  String get game26Description => 'یک حلقهٔ بسته بکشید که با سرنخ‌ها جور باشد.';

  @override
  String get game27Description =>
      'لامپ بگذارید تا همهٔ خانه‌های سفید روشن شوند.';

  @override
  String get game28Description =>
      'کنار درخت‌ها چادر بزنید، بی‌آنکه به هم بچسبند.';

  @override
  String get game29Description => 'شکل را از روی 3 معمای نواری بازسازی کنید.';

  @override
  String get game30Description => 'جدول را مطابق محاسبهٔ قفس‌ها پر کنید.';

  @override
  String get game31Description =>
      'معماهای جایگزینی حرف با رقم را رمزگشایی کنید.';

  @override
  String get game32Description =>
      'عددها را طوری بچینید که جمع همهٔ خط‌ها برابر شود.';

  @override
  String get game33Description =>
      'سیگنال بیت‌ها را در دروازه‌های AND/OR/NOT دنبال کنید.';

  @override
  String get game34Description => 'برای بردن، حساب‌شده مهره بردارید.';

  @override
  String get game35Description => 'برای امتیاز، مربع‌ها را کامل کنید.';

  @override
  String get game36Description => 'سه تا در یک ردیف بچینید.';

  @override
  String get game37Description =>
      'روی صفحهٔ 15×15 اولین کسی باشید که 5 تا را ردیف می‌کند.';

  @override
  String get game38Description =>
      'مهره‌های حریف را برگردانید و صفحه را بگیرید.';

  @override
  String get game39Description => 'معماهای مات در یک و دو حرکت را حل کنید.';

  @override
  String get game40Description => 'همهٔ مهره‌های حریف را بگیرید.';

  @override
  String get game41Description => 'جفت‌کاشی‌های آزاد را بردارید.';

  @override
  String get game42Description => 'چهار پایهٔ خال‌ها را از آس تا شاه بسازید.';

  @override
  String get game43Description =>
      'با چهار خانهٔ آزاد همهٔ کارت‌ها را جمع کنید.';

  @override
  String get game44Description => 'دنباله‌های کامل هم‌خال بسازید و بردارید.';

  @override
  String get game45Description => 'با پخش سنگ‌ها انبار خود را پر کنید.';

  @override
  String get game46Description => 'ستون دیسک‌ها را به میلهٔ دیگر ببرید.';

  @override
  String get game47Description =>
      'در هزارتویی که خودکار ساخته می‌شود راه پیدا کنید.';

  @override
  String get game48Description =>
      'ببینید BFS/A* چطور کوتاه‌ترین مسیر را پیدا می‌کنند.';

  @override
  String get game49Description => 'جزیره‌ها را با تعداد درست پل وصل کنید.';

  @override
  String get game50Description => '0 و 1 را متعادل و بدون تکرار بنویسید.';

  @override
  String get game51Description => 'از سرنخ‌ها بفهمید ماهی مال کیست.';

  @override
  String get game52Description => 'در هر ردیف، ستون و ناحیه 2 ستاره بگذارید.';

  @override
  String get game53Description => 'دماسنج‌ها را مطابق عدد ردیف و ستون پر کنید.';

  @override
  String get game54Description => 'معمای دودویی 6×6 با قانون‌های تعادل.';

  @override
  String get game55Description =>
      'ارتفاع‌ها را مطابق سرنخ‌های دید لبه‌ها بنویسید.';

  @override
  String get game56Description => 'رقم‌ها را مطابق نشانه‌های نابرابری بنویسید.';

  @override
  String get game57Description => 'عددهای پشت‌سرهم را با همسایگی مورب بچینید.';

  @override
  String get game58Description =>
      'عددهای پشت‌سرهم را کنار هم افقی و عمودی بچینید.';

  @override
  String get game59Description => 'محاسبهٔ قفس‌ها بدون رقم تکراری.';

  @override
  String get game60Description =>
      'ناحیه‌ها را با 1 تا N پر کنید، بدون رقم یکسان کنار هم.';

  @override
  String get game61Description => 'دور نقطه‌ها ناحیه‌های متقارن چرخشی بسازید.';

  @override
  String get game62Description =>
      'خانه‌ها را سیاه یا سفید کنید؛ هر رنگ پیوسته بماند.';

  @override
  String get game63Description =>
      'چیدمان پنهان دومینوها را در جدول عدد پیدا کنید.';

  @override
  String get game64Description =>
      'حلقه‌ای مطابق قانون دایره‌های سفید و سیاه بکشید.';

  @override
  String get game65Description =>
      'سایه بزنید تا آب جاری شود؛ سرنخ گوشه‌ها محدودتان می‌کند.';

  @override
  String get game66Description =>
      'جزیره‌های مستطیلی هرکدام با یک عدد اندازه سایه بزنید.';

  @override
  String get game67Description => 'مثلث بگذارید تا مستطیل‌های سفید ساخته شوند.';

  @override
  String get game68Description =>
      'بلوک‌ها را بکشید و خط‌های جدول 10×10 را پر کنید.';

  @override
  String get game69Description => '7 قطعه را بچینید تا سایه‌نما پر شود.';

  @override
  String get game70Description => 'هر 12 پنتومینو را در یک مستطیل جا دهید.';

  @override
  String get game71Description => 'مایع بریزید تا هر لوله یک‌رنگ شود.';

  @override
  String get game72Description => 'لوله‌های 4 لایه‌ای مایع رنگی را مرتب کنید.';

  @override
  String get game73Description =>
      'توپ‌ها را جابه‌جا کنید تا هر لوله یک‌رنگ شود.';

  @override
  String get game74Description => 'با پریدن، فقط یک مهره در وسط بگذارید.';

  @override
  String get game75Description => 'گونه‌ای از میخ‌بازی روی صفحهٔ لوزی.';

  @override
  String get game76Description =>
      'ماشین‌ها را بلغزانید و ماشین قرمز را از ترافیک آزاد کنید.';

  @override
  String get game77Description =>
      'بلوک‌ها را بلغزانید تا راه قطعهٔ خروج باز شود.';

  @override
  String get game78Description => 'ماشین‌ها را از پارکینگ بیرون ببرید.';

  @override
  String get game79Description =>
      'قطعه‌ها را بچرخانید تا همهٔ لبه‌های مشترک جور شوند.';

  @override
  String get game80Description => 'آینه بگذارید تا پرتو لیزر به هدف‌ها برسد.';

  @override
  String get game81Description =>
      'از ورود و خروج لیزر، آینه‌های پنهان را بیابید.';

  @override
  String get game82Description =>
      'عددها را حذف کنید تا تکرار نماند و جمع‌ها درست شود.';

  @override
  String get game83Description => 'سودوکو با ناحیه‌های نامنظم جورچینی.';

  @override
  String get game84Description =>
      'سودوکویی که جمع رقم‌های پیکان برابر دایره است.';

  @override
  String get game85Description => 'سودوکو با قید جمع قفس‌ها.';

  @override
  String get game86Description => 'N وزیر بچینید که همدیگر را تهدید نکنند.';

  @override
  String get game87Description => 'با اسب از هر خانه دقیقاً یک بار بگذرید.';

  @override
  String get game88Description =>
      'نقشه را با 4 رنگ رنگ کنید؛ همسایه‌ها هم‌رنگ نباشند.';

  @override
  String get game89Description =>
      'همهٔ ضلع‌ها را بدون برداشتن قلم یک بار بکشید.';

  @override
  String get game90Description =>
      '3 کارت بیابید که هر ویژگی‌شان همه یکسان یا همه متفاوت باشد.';

  @override
  String get game91Description => 'با 4 عدد و چهار عمل به 24 برسید.';

  @override
  String get game92Description => '6 عدد را ترکیب کنید تا به هدف 3 رقمی برسید.';

  @override
  String get game93Description => 'جملهٔ بعدی دنبالهٔ عددی را پیش‌بینی کنید.';

  @override
  String get game94Description => 'موردی را که جور نیست بزنید.';

  @override
  String get game95Description => 'الگوی نقطه‌ها را به خاطر بسپارید و بکشید.';

  @override
  String get game96Description => 'شکل درست چرخیده را تشخیص دهید.';

  @override
  String get game97Description =>
      'رنگ نوشته را بزنید و خود کلمه را نادیده بگیرید.';

  @override
  String get game98Description => 'به محض چشمک زدن، سریع بزنید.';

  @override
  String get game99Description =>
      'جمله‌های رمزشده با جایگزینی حرف‌ها را بگشایید.';

  @override
  String get game100Description => 'با کشیدن انگشت توپ را در هزارتو بغلتانید.';

  @override
  String get commonScore => 'امتیاز';

  @override
  String get commonBest => 'رکورد';

  @override
  String get commonKeepPlaying => 'ادامهٔ بازی';

  @override
  String get commonNoMovesLeft => 'حرکتی باقی نمانده';

  @override
  String commonFinalScore(Object score) {
    return 'امتیاز نهایی: $score';
  }

  @override
  String get commonBoardSize => 'اندازهٔ صفحه';

  @override
  String get commonDifficulty => 'درجهٔ سختی';

  @override
  String get commonEasy => 'آسان';

  @override
  String get commonMedium => 'متوسط';

  @override
  String get commonHard => 'سخت';

  @override
  String get commonTime => 'زمان';

  @override
  String get commonMoves => 'حرکت‌ها';

  @override
  String get commonLevel => 'مرحله';

  @override
  String get commonPause => 'توقف';

  @override
  String get commonPlay => 'بازی';

  @override
  String get commonStart => 'شروع';

  @override
  String get commonGameOver => 'پایان بازی';

  @override
  String get commonYouWin => 'بردید!';

  @override
  String get commonDrawBoardFull => 'مساوی — صفحه پر شد';

  @override
  String commonCellAt(Object row, Object col) {
    return 'ردیف $row، ستون $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell، $state';
  }

  @override
  String get commonEmpty => 'خالی';

  @override
  String commonSolvedInTime(Object time) {
    return 'حل شد در $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'با $count حرکت حل شد',
      one: 'با $count حرکت حل شد',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'نمایش راهنمایی';

  @override
  String get commonRetryPuzzle => 'تلاش دوباره برای این معما';

  @override
  String get commonErase => 'پاک کردن';

  @override
  String get commonDelete => 'حذف';

  @override
  String get commonYou => 'شما';

  @override
  String get commonAi => 'AI';

  @override
  String get commonAiDifficulty => 'قدرت هوش مصنوعی';

  @override
  String get commonAiThinking => 'هوش مصنوعی در فکر…';

  @override
  String get commonTapNewGame => 'برای بازی دوباره «بازی جدید» را بزنید.';

  @override
  String get commonMistakes => 'اشتباه‌ها';

  @override
  String get commonSolved => 'حل‌شده';

  @override
  String get commonStreak => 'پیاپی';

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
    return '$size×$size — آسان‌تر';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — سخت‌تر';
  }

  @override
  String get g01Objective => 'کاشی‌ها را ادغام کنید تا کاشی 2048 بسازید.';

  @override
  String get g01Rule1 =>
      'انگشت بکشید (یا کلیدهای جهت را بزنید) تا همهٔ کاشی‌ها در یک جهت بلغزند.';

  @override
  String get g01Rule2 =>
      'دو کاشی با عدد یکسان به یک کاشی با دو برابر آن تبدیل می‌شوند.';

  @override
  String get g01Rule3 =>
      'بعد از هر حرکتی که صفحه را تغییر دهد، یک 2 یا 4 تازه ظاهر می‌شود.';

  @override
  String get g01Rule4 =>
      'وقتی صفحه پر شود و ادغامی ممکن نباشد، بازی تمام می‌شود.';

  @override
  String get g01Tip1 =>
      'بزرگ‌ترین کاشی را در گوشه نگه دارید و به سمت آن ردیف بسازید.';

  @override
  String get g01Tip2 =>
      'به جهتی که بزرگ‌ترین کاشی را از جایش دور می‌کند نکشید.';

  @override
  String g01Reached(Object tile) {
    return 'به $tile رسیدید!';
  }

  @override
  String get g01KeepGoing => 'برای امتیاز بیشتر ادامه دهید.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size تا $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size تا $target — سخت‌تر';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size تا $target — جادارتر';
  }

  @override
  String get g01Footer => 'برای جابه‌جایی کاشی‌ها انگشت بکشید.';

  @override
  String get g02Objective =>
      'همهٔ خانه‌های خالی را طوری پر کنید که هر ردیف، ستون و مربع 3×3 رقم‌های 1 تا 9 را دقیقاً یک بار داشته باشد.';

  @override
  String get g02Rule1 =>
      'خانه‌ای را لمس کنید تا انتخاب شود، سپس رقمی را بزنید تا در آن بنشیند.';

  @override
  String get g02Rule2 =>
      'برای خالی کردن خانه، همان رقم را دوباره بزنید یا از دکمهٔ پاک‌کن استفاده کنید.';

  @override
  String get g02Rule3 =>
      'رقم‌های اولیه پررنگ نشان داده می‌شوند و تغییر نمی‌کنند.';

  @override
  String get g02Rule4 =>
      'رقم‌های تکراری برجسته می‌شوند تا اشتباه‌ها راحت دیده شوند.';

  @override
  String get g02Tip1 => 'دنبال ردیف، ستون یا مربعی باشید که هشت رقم دارد.';

  @override
  String get g02Tip2 =>
      'اگر گیر کردید از راهنمایی استفاده کنید — یک خانه را درست پر می‌کند.';

  @override
  String get g02RevealCell => 'آشکار کردن یک خانه';

  @override
  String g02CellsLeft(Object count) {
    return '$count مانده';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count راهنمایی استفاده شد — برای ثبت رکورد بدون راهنمایی حل کنید.',
      one: '$count راهنمایی استفاده شد — برای ثبت رکورد بدون راهنمایی حل کنید.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => 'همهٔ خانه‌هایی را که مین ندارند باز کنید.';

  @override
  String get g03Rule1 =>
      'برای باز کردن خانه آن را لمس کنید. اولین لمس همیشه امن است.';

  @override
  String get g03Rule2 => 'هر عدد می‌گوید چند مین به آن خانه چسبیده است.';

  @override
  String get g03Rule3 =>
      'برای پرچم زدن روی خانه‌ای که مشکوک است، آن را نگه دارید.';

  @override
  String get g03Rule4 =>
      'وقتی همهٔ مین‌های یک عدد باز را پرچم زدید، آن عدد را لمس کنید تا بقیه باز شوند.';

  @override
  String get g03Rule5 => 'اگر مینی را باز کنید، دور تمام می‌شود.';

  @override
  String get g03Tip1 =>
      'از وسط شروع کنید — اولین لمس همیشه ناحیه‌ای کامل را باز می‌کند.';

  @override
  String get g03Tip2 =>
      'اگر «1» دقیقاً به یک خانهٔ پنهان چسبیده باشد، آن خانه مین است.';

  @override
  String g03ClearedIn(Object time) {
    return 'در $time پاک‌سازی شد';
  }

  @override
  String get g03HitMine => 'روی مین رفتید';

  @override
  String get g03MinesShown =>
      'مین‌های باقی‌مانده به رنگ قرمز نشان داده شده‌اند.';

  @override
  String get g03Mines => 'مین‌ها';

  @override
  String get g03Reveal => 'باز کردن';

  @override
  String get g03Flag => 'پرچم';

  @override
  String get g03Flagged => 'پرچم‌دار';

  @override
  String get g03Hidden => 'پنهان';

  @override
  String get g03Mine => 'مین';

  @override
  String get g04Objective => 'بدون برخورد، تا می‌توانید غذا بخورید.';

  @override
  String get g04Rule1 =>
      'برای هدایت مار انگشت بکشید یا از کلیدهای جهت استفاده کنید.';

  @override
  String get g04Rule2 => 'هر غذا 10 امتیاز دارد و مار را بلندتر می‌کند.';

  @override
  String get g04Rule3 => 'مار هرچه بزرگ‌تر شود تندتر می‌رود.';

  @override
  String get g04Rule4 => 'برخورد به دیوار یا بدن خودتان بازی را تمام می‌کند.';

  @override
  String get g04Tip1 => 'دنبال کردن دم خودتان امن است — از سر راه کنار می‌رود.';

  @override
  String get g04Tip2 => 'اول بازی کناره‌ها را بروید و وسط را باز بگذارید.';

  @override
  String get g04Perfect => 'بی‌نقص — کل صفحه را پر کردید!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'طول $length · امتیاز $score';
  }

  @override
  String get g04Length => 'طول';

  @override
  String get g04FooterRunning => 'برای هدایت بکشید.';

  @override
  String get g04FooterIdle => 'برای شروع انگشت بکشید یا دکمهٔ بازی را بزنید.';

  @override
  String get g05Objective =>
      'پیش از رسیدن ستون قطعه‌ها به بالا، تا می‌توانید خط پاک کنید.';

  @override
  String get g05Rule1 =>
      'برای جابه‌جایی قطعه به چپ یا راست بکشید؛ برای چرخاندن لمس کنید.';

  @override
  String get g05Rule2 => 'برای انداختن فوری قطعه به پایین بکشید.';

  @override
  String get g05Rule3 => 'یک ردیف کامل را پر کنید تا پاک شود و امتیاز بگیرید.';

  @override
  String get g05Rule4 => 'پاک کردن هم‌زمان چند ردیف امتیاز بسیار بیشتری دارد.';

  @override
  String get g05Rule5 =>
      'با هر ده خط، مرحله بالا می‌رود و قطعه‌ها تندتر می‌افتند.';

  @override
  String get g05Tip1 => 'طرح کم‌رنگ نشان می‌دهد قطعه کجا فرود می‌آید.';

  @override
  String get g05Tip2 =>
      'قطعه‌ای را که هنوز جایی ندارد نگه دارید و بعداً برگردانید.';

  @override
  String get g05Tip3 =>
      'یک ستون را برای قطعهٔ بلند باز نگه دارید تا چهار خط را با هم پاک کنید.';

  @override
  String get g05Lines => 'خط‌ها';

  @override
  String get g05ToppedOut => 'قطعه‌ها به بالا رسیدند';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return 'خط‌ها: $lines · مرحله: $level';
  }

  @override
  String get g05FieldRunning =>
      'زمین بازی. برای چرخاندن لمس کنید؛ برای جابه‌جایی یا انداختن بکشید.';

  @override
  String get g05FieldIdle => 'زمین بازی. برای شروع لمس کنید.';

  @override
  String get g05Hold => 'نگهدار';

  @override
  String get g05Next => 'بعدی';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: خالی';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: قطعهٔ $piece';
  }

  @override
  String get g05MoveLeft => 'حرکت به چپ';

  @override
  String get g05Rotate => 'چرخش';

  @override
  String get g05HardDrop => 'انداختن فوری';

  @override
  String get g05MoveRight => 'حرکت به راست';

  @override
  String get g06Objective =>
      'کاشی‌ها را بلغزانید تا از 1 تا 15 مرتب شوند و جای خالی آخر باشد.';

  @override
  String get g06Rule1 => 'هر کاشی هم‌ردیف یا هم‌ستون با جای خالی را لمس کنید.';

  @override
  String get g06Rule2 => 'کل کاشی‌های بین آن و جای خالی یک‌جا می‌لغزند.';

  @override
  String get g06Rule3 => 'کاشی‌هایی که سر جای خودند برجسته می‌شوند.';

  @override
  String get g06Tip1 =>
      'اول ردیف بالا، سپس ستون چپ را حل کنید و به سمت داخل بروید.';

  @override
  String get g06Tip2 => 'هر صفحه‌ای که پخش می‌شود حتماً حل‌شدنی است.';

  @override
  String get g06Placed => 'سر جا';

  @override
  String get g06Footer => 'برای لغزاندن، کاشی برجسته را لمس کنید.';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return 'کاشی $value، ردیف $row، ستون $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return 'کاشی $value، ردیف $row، ستون $col، قابل حرکت';
  }

  @override
  String get g07Objective =>
      'پیش از هوش مصنوعی، چهار مهرهٔ خود را در یک خط بچینید.';

  @override
  String get g07Rule1 => 'ستونی را لمس کنید تا مهره در آن بیفتد.';

  @override
  String get g07Rule2 => 'مهره‌ها از پایین روی هم می‌نشینند.';

  @override
  String get g07Rule3 => 'چهار تا در یک خط برنده است — افقی، عمودی یا مورب.';

  @override
  String get g07Rule4 => 'اگر صفحه بدون هیچ خطی پر شود، مساوی است.';

  @override
  String get g07Tip1 => 'ستون وسط در بیشترین خط‌های برنده نقش دارد.';

  @override
  String get g07Tip2 => 'دنبال حرکتی باشید که هم‌زمان دو تهدید بسازد.';

  @override
  String get g07FourInRow => 'چهار تا در یک ردیف.';

  @override
  String get g07AiWins => 'رایانه برد';

  @override
  String get g07TryCentre => 'دفعهٔ بعد ستون وسط را امتحان کنید.';

  @override
  String get g07YourTurn => 'نوبت شماست — ستونی را لمس کنید تا مهره بیفتد.';

  @override
  String g07ColumnDrop(Object col) {
    return 'ستون $col، برای انداختن لمس کنید';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'ستون $col، پر';
  }

  @override
  String get g08Objective => 'خانه‌هایی را که تصویر پنهان را می‌سازند پر کنید.';

  @override
  String get g08Rule1 =>
      'عددهای کنار هر ردیف یا ستون، دسته‌های خانهٔ پر را به ترتیب نشان می‌دهند.';

  @override
  String get g08Rule2 =>
      'سرنخ «3 1» یعنی سه خانهٔ پر، دست‌کم یک فاصله، سپس یک خانهٔ پر.';

  @override
  String get g08Rule3 =>
      'خانه را لمس کنید تا پر شود؛ دوباره لمس کنید تا پاک شود.';

  @override
  String get g08Rule4 =>
      'با حالت ضربدر خانه‌هایی را که می‌دانید خالی‌اند علامت بزنید.';

  @override
  String get g08Rule5 => 'وقتی خط با سرنخ بخواند، سرنخ کم‌رنگ می‌شود.';

  @override
  String get g08Tip1 =>
      'از بلندترین سرنخ‌ها شروع کنید — جاهای ممکن کمتری دارند.';

  @override
  String get g08Tip2 =>
      'همهٔ معماها با استنتاج حل می‌شوند؛ هیچ‌وقت لازم نیست حدس بزنید.';

  @override
  String get g08ClearMarks => 'پاک کردن علامت‌ها';

  @override
  String get g08Left => 'مانده';

  @override
  String get g08Complete => 'تصویر کامل شد!';

  @override
  String get g08NoMistakes => 'بدون حتی یک اشتباه حل شد.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اشتباه در مسیر.',
      one: '$count اشتباه در مسیر.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'پر کردن';

  @override
  String get g08Cross => 'ضربدر';

  @override
  String get g08Filled => 'پرشده';

  @override
  String get g08Crossed => 'خط‌خورده';

  @override
  String get g09Objective => 'کلمهٔ پنج‌حرفی پنهان را در شش تلاش حدس بزنید.';

  @override
  String get g09Rule1 =>
      'یک کلمهٔ پنج‌حرفی تایپ کنید و برای ثبت دکمهٔ ورود را بزنید.';

  @override
  String get g09Rule2 => 'کاشی سبز یعنی حرف درست است و در جای درست.';

  @override
  String get g09Rule3 => 'کاشی زرد یعنی حرف در کلمه هست اما جای دیگری.';

  @override
  String get g09Rule4 => 'کاشی خاکستری یعنی حرف اصلاً در کلمه نیست.';

  @override
  String get g09Rule5 =>
      'صفحه‌کلید با آنچه دربارهٔ هر حرف می‌فهمید رنگ می‌گیرد.';

  @override
  String get g09Rule6 =>
      'حالت سخت (شعله، پیش از اولین حدس): باید از همهٔ سرنخ‌های نمایش‌داده‌شده استفاده کنید — حروف سبز سر جایشان می‌مانند و حروف زرد باید بیایند.';

  @override
  String get g09Tip1 => 'با کلمه‌ای پر از مصوت و صامت‌های پرکاربرد شروع کنید.';

  @override
  String get g09Tip2 =>
      'حرف تکراری فقط به تعدادی که در جواب هست علامت می‌گیرد.';

  @override
  String get g09HardOn => 'حالت سخت: باید از سرنخ‌ها استفاده کنید';

  @override
  String get g09HardOff => 'حالت سخت خاموش';

  @override
  String get g09TooShort => 'حروف کافی نیست';

  @override
  String get g09NotAWord => 'در فهرست کلمه‌ها نیست';

  @override
  String get g09RoundOver => 'دور تمام شد';

  @override
  String get g09UseHints => 'از سرنخ‌ها استفاده کنید';

  @override
  String g09MustPlace(Object position, Object letter) {
    return 'حرف شمارهٔ $position باید $letter باشد.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'حدس باید حرف $letter را داشته باشد.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'با $count تلاش حل شد',
      one: 'با $count تلاش حل شد',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'پیاپی: $count';
  }

  @override
  String get g09NextWord => 'کلمهٔ بعدی';

  @override
  String g09WordWas(Object word) {
    return 'کلمه $word بود';
  }

  @override
  String get g09StreakReset => 'بردهای پیاپی صفر شد.';

  @override
  String get g09TryAnother => 'یکی دیگر';

  @override
  String get g09HardModeOnTooltip => 'حالت سخت روشن است';

  @override
  String get g09HardModeTooltip => 'حالت سخت (پیش از اولین حدس)';

  @override
  String get g09Tries => 'تلاش‌ها';

  @override
  String get g09Correct => 'درست';

  @override
  String get g09WrongPlace => 'جای نادرست';

  @override
  String get g09NotInWord => 'در کلمه نیست';

  @override
  String get g09NotSubmitted => 'ثبت‌نشده';

  @override
  String get g09Enter => 'ورود';

  @override
  String get g10Objective => 'همهٔ چراغ‌ها را خاموش کنید.';

  @override
  String get g10Rule1 =>
      'لمس هر چراغ، آن و چهار چراغ کنارش را روشن یا خاموش می‌کند.';

  @override
  String get g10Rule2 => 'همسایه‌های مورب تغییر نمی‌کنند.';

  @override
  String get g10Rule3 => 'دو بار زدن یک چراغ اثر خودش را خنثی می‌کند.';

  @override
  String get g10Rule4 => 'همهٔ معماها حل‌شدنی‌اند.';

  @override
  String get g10Tip1 =>
      'از بالا به پایین بروید: ردیف بالا را با ردیف زیرش خاموش کنید.';

  @override
  String get g10Tip2 =>
      'ترتیب مهم نیست — فقط اینکه کدام چراغ‌ها را و چند بار بزنید.';

  @override
  String get g10Lit => 'روشن';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'همهٔ چراغ‌ها با $count حرکت خاموش شد',
      one: 'همهٔ چراغ‌ها با $count حرکت خاموش شد',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'چراغی را لمس کنید تا خودش و همسایه‌هایش تغییر کنند.';

  @override
  String get g10On => 'روشن';

  @override
  String get g10Off => 'خاموش';

  @override
  String get commonColorBlue => 'آبی';

  @override
  String get commonColorYellow => 'زرد';

  @override
  String get commonColorGreen => 'سبز';

  @override
  String get commonColorRed => 'قرمز';

  @override
  String get commonColorPurple => 'بنفش';

  @override
  String get commonColorCyan => 'فیروزه‌ای';

  @override
  String get commonColorPink => 'صورتی';

  @override
  String get commonColorOrange => 'نارنجی';

  @override
  String get commonColorLime => 'مغزپسته‌ای';

  @override
  String get commonColorNavy => 'سرمه‌ای';

  @override
  String get commonNormal => 'معمولی';

  @override
  String get commonUndo => 'واگرد';

  @override
  String get commonRestart => 'از نو';

  @override
  String get commonNewPuzzle => 'معمای جدید';

  @override
  String get commonNextPuzzle => 'معمای بعدی';

  @override
  String get commonNextLevel => 'مرحلهٔ بعد';

  @override
  String get commonPlayAgain => 'دوباره بازی';

  @override
  String get commonChooseLevel => 'انتخاب مرحله';

  @override
  String get commonPairs => 'جفت‌ها';

  @override
  String get commonFound => 'پیداشده';

  @override
  String get commonWins => 'بردها';

  @override
  String commonBestTime(Object time) {
    return 'بهترین زمان: $time';
  }

  @override
  String get commonOutOfMoves => 'حرکتی نمانده';

  @override
  String get commonDirUp => 'بالا';

  @override
  String get commonDirDown => 'پایین';

  @override
  String get commonDirLeft => 'چپ';

  @override
  String get commonDirRight => 'راست';

  @override
  String get g11Objective => 'رمز پنهان چهاررنگ را در ده حدس پیدا کنید.';

  @override
  String get g11Rule1 =>
      'جایی را لمس کنید تا انتخاب شود، سپس رنگی را بزنید تا در آن قرار گیرد.';

  @override
  String get g11Rule2 => 'وقتی هر چهار جا پر شد، ثبت کنید.';

  @override
  String get g11Rule3 => 'میخ توپر یعنی یک رنگ درست و در جای درست است.';

  @override
  String get g11Rule4 => 'میخ توخالی یعنی یک رنگ درست است اما جایش نادرست.';

  @override
  String get g11Rule5 => 'جای میخ‌ها نمی‌گوید به کدام جا مربوط‌اند.';

  @override
  String get g11Tip1 =>
      'اول ببینید کدام رنگ‌ها اصلاً هستند، بعد جایشان را پیدا کنید.';

  @override
  String get g11Tip2 =>
      'راهنمایی حدسی می‌چیند که با همهٔ دانسته‌هایتان جور است.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · $colors رنگ';
  }

  @override
  String get g11SuggestGuess => 'پیشنهاد حدس';

  @override
  String get g11Tries => 'تلاش‌ها';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'با $count حدس رمز شکسته شد',
      one: 'با $count حدس رمز شکسته شد',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'حدسی نمانده';

  @override
  String g11CodeWas(Object code) {
    return 'رمز $code بود.';
  }

  @override
  String get g11EmptySlot => 'جای خالی';

  @override
  String get g11FilledSlot => 'جای پر';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return '$exact دقیق، $misplaced جابه‌جا';
  }

  @override
  String get g11Submit => 'ثبت حدس';

  @override
  String get g12Objective => 'پیش از تمام شدن حرکت‌ها، کل صفحه را یک‌رنگ کنید.';

  @override
  String get g12Rule1 => 'ناحیهٔ شما از گوشهٔ بالا سمت چپ شروع می‌شود.';

  @override
  String get g12Rule2 => 'رنگی انتخاب کنید تا کل ناحیهٔ شما به آن رنگ درآید.';

  @override
  String get g12Rule3 =>
      'خانه‌های هم‌رنگِ چسبیده به ناحیه‌تان به آن می‌پیوندند.';

  @override
  String get g12Rule4 =>
      'خانه‌ها فقط از بالا، پایین، چپ و راست وصل می‌شوند — هرگز مورب.';

  @override
  String get g12Tip1 => 'روی هر رنگ نوشته شده چند خانه به دست می‌آورید.';

  @override
  String get g12Tip2 => 'بزرگ‌ترین سود فوری همیشه بهترین حرکت بلندمدت نیست.';

  @override
  String get g12PlayBestMove => 'بهترین حرکت';

  @override
  String get g12Claimed => 'گرفته‌شده';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'با $count حرکت پر شد',
      one: 'با $count حرکت پر شد',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return '$count حرکت اضافه ماند.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return '$percent% گرفته شد.';
  }

  @override
  String get g12CurrentColour => 'رنگ فعلی';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خانه به دست می‌آید',
      one: '$count خانه به دست می‌آید',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective =>
      'هر جفت نقطهٔ هم‌رنگ را وصل کنید و همهٔ خانه‌ها را پر کنید.';

  @override
  String get g13Rule1 => 'از یک نقطه تا جفتش بکشید تا لوله رسم شود.';

  @override
  String get g13Rule2 =>
      'لوله‌ها نباید همدیگر را قطع کنند — کشیدن روی لولهٔ دیگر آن را کوتاه می‌کند.';

  @override
  String get g13Rule3 => 'روی لوله به عقب بکشید تا بخشی از آن پاک شود.';

  @override
  String get g13Rule4 =>
      'معما فقط وقتی حل می‌شود که همهٔ خانه‌ها پوشیده باشند.';

  @override
  String get g13Tip1 =>
      'از نقطه‌های گوشه و کناره شروع کنید — مسیرهای کمتری دارند.';

  @override
  String get g13Tip2 =>
      'اگر به خانه‌ای فقط یک رنگ می‌رسد، همان رنگ باید از آن بگذرد.';

  @override
  String get g13ClearAll => 'پاک کردن همهٔ لوله‌ها';

  @override
  String get g13Filled => 'پرشده';

  @override
  String get g13Won => 'همهٔ لوله‌ها وصل شد';

  @override
  String g13WonDetail(Object count) {
    return 'صفحه با $count رنگ پر شد.';
  }

  @override
  String get g13Hint => 'از یک نقطه تا جفت آن بکشید.';

  @override
  String get g14Objective =>
      'همهٔ جعبه‌ها را روی خانه‌های هدف علامت‌دار هل دهید.';

  @override
  String get g14Rule1 =>
      'برای راه رفتن انگشت بکشید یا از کلیدهای جهت استفاده کنید.';

  @override
  String get g14Rule2 => 'وقتی به جعبه‌ای بخورید، آن را یک خانه هل می‌دهید.';

  @override
  String get g14Rule3 =>
      'فقط می‌توانید هل دهید — نه بکشید — و هر بار فقط یک جعبه.';

  @override
  String get g14Rule4 =>
      'جعبه‌ای که در دو طرف کنار هم دیوار دارد دیگر تکان نمی‌خورد.';

  @override
  String get g14Tip1 =>
      'جعبه‌ای که به گوشه برود گیر می‌کند؛ بازی هشدار می‌دهد.';

  @override
  String get g14Tip2 => 'راحت واگرد کنید — برنامه‌ریزی بهتر از حدس زدن است.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مرحله با $count حرکت کامل شد',
      one: 'مرحله با $count حرکت کامل شد',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count هل.',
      one: '$count هل.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'جعبه‌ای در گوشه گیر کرده';

  @override
  String get g14StuckDetail => 'واگرد کنید یا مرحله را از نو بازی کنید.';

  @override
  String get g14Boxes => 'جعبه';

  @override
  String get g14Done => 'تمام‌شده';

  @override
  String get g14Wall => 'دیوار';

  @override
  String get g14You => 'شما';

  @override
  String get g14YouOnGoal => 'شما، روی هدف';

  @override
  String get g14Box => 'جعبه';

  @override
  String get g14BoxOnGoal => 'جعبه، روی هدف';

  @override
  String get g14Goal => 'هدف';

  @override
  String get g14Floor => 'کف';

  @override
  String get g14LevelFirstSteps => 'گام‌های اول';

  @override
  String get g14LevelTwoBoxes => 'دو جعبه';

  @override
  String get g14LevelCornerStore => 'مغازهٔ سر نبش';

  @override
  String get g14LevelSideBySide => 'دوش‌به‌دوش';

  @override
  String get g14LevelCorridor => 'راهرو';

  @override
  String get g14LevelCrossing => 'چهارراه';

  @override
  String get g14LevelThreeInARow => 'سه تا در ردیف';

  @override
  String get g14LevelAroundTheBlock => 'دور ساختمان';

  @override
  String get g14LevelPantry => 'انباری';

  @override
  String get g14LevelZigZag => 'زیگزاگ';

  @override
  String get g14LevelFourCorners => 'چهار گوشه';

  @override
  String get g14LevelWarehouse => 'انبار';

  @override
  String get g15Objective =>
      'لوله‌ها را بچرخانید تا همهٔ کاشی‌ها به منبع وصل شوند.';

  @override
  String get g15Rule1 => 'کاشی را لمس کنید تا یک ربع دور در جهت ساعت بچرخد.';

  @override
  String get g15Rule2 => 'آب از گوشهٔ بالا سمت چپ جاری می‌شود.';

  @override
  String get g15Rule3 => 'لوله‌های پرآب برجسته‌اند و خشک‌ها کم‌رنگ می‌مانند.';

  @override
  String get g15Rule4 =>
      'معما وقتی حل است که آب به همهٔ کاشی‌ها برسد و هیچ لوله‌ای باز نماند.';

  @override
  String get g15Tip1 =>
      'از منبع به بیرون پیش بروید — کاشی آب‌دار تکلیفش روشن است.';

  @override
  String get g15Tip2 => 'کاشی‌های گوشه و لبه جهت‌های درست کمتری دارند.';

  @override
  String get g15FixTile => 'درست کردن یک کاشی';

  @override
  String get g15Turns => 'چرخش‌ها';

  @override
  String get g15Fed => 'آب‌دار';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'شبکه با $count چرخش کامل شد',
      one: 'شبکه با $count چرخش کامل شد',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'برای چرخاندن، کاشی را لمس کنید.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'باز از $sides، $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'منبع، باز از $sides، $state';
  }

  @override
  String get g15Flowing => 'آب‌دار';

  @override
  String get g15Dry => 'خشک';

  @override
  String get g16Objective =>
      'دنبالهٔ رنگ‌ها را تکرار کنید. هر دور یکی به آن اضافه می‌شود.';

  @override
  String get g16Rule1 => 'ببینید دکمه‌ها به چه ترتیبی روشن می‌شوند.';

  @override
  String get g16Rule2 => 'به همان ترتیب لمسشان کنید.';

  @override
  String get g16Rule3 => 'یک دکمهٔ اشتباه بازی را تمام می‌کند.';

  @override
  String get g16Rule4 => 'سرعت دنباله هر پنج دور بیشتر می‌شود.';

  @override
  String get g16Tip1 =>
      'نام رنگ‌ها را بلند بگویید — صدا راحت‌تر از تصویر در ذهن می‌ماند.';

  @override
  String get g16Tip2 =>
      'دنباله‌های بلند را دوتادوتا بخش کنید، نه یک فهرست بلند.';

  @override
  String get g16PressStart => 'برای بازی «شروع» را بزنید';

  @override
  String get g16Watch => 'دنباله را ببینید…';

  @override
  String g16YourTurn(Object count) {
    return 'نوبت شماست — $count تا مانده';
  }

  @override
  String g16Reached(Object level) {
    return 'به مرحلهٔ $level رسیدید';
  }

  @override
  String g16Lit(Object color) {
    return '$color، روشن';
  }

  @override
  String get g17Objective => 'با کمترین حرکت همهٔ جفت‌ها را پیدا کنید.';

  @override
  String get g17Rule1 => 'کارتی را لمس کنید تا رو شود.';

  @override
  String get g17Rule2 => 'دو کارت رو کنید: اگر جفت باشند رو می‌مانند.';

  @override
  String get g17Rule3 => 'اگر جفت نباشند، هر دو دوباره برمی‌گردند.';

  @override
  String get g17Rule4 => 'هر حرکت یعنی رو کردن دو کارت.';

  @override
  String get g17Tip1 =>
      'گوشه‌به‌گوشه پیش بروید — جا راحت‌تر از نشانه به یاد می‌ماند.';

  @override
  String get g17Tip2 =>
      'هر کارت تازه‌ای که رو می‌کنید، اسم و جایش را به خودتان بگویید.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'همهٔ جفت‌ها با $count حرکت پیدا شد · $time',
      one: 'همهٔ جفت‌ها با $count حرکت پیدا شد · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'دست جدید';

  @override
  String get g17Hint => 'دو کارت را لمس کنید تا جفت پیدا شود.';

  @override
  String get g17Matched => 'جفت‌شده';

  @override
  String get g17FaceUp => 'رو';

  @override
  String get g17FaceDown => 'پشت‌ورو';

  @override
  String g17Card(Object number, Object state) {
    return 'کارت $number، $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return 'کارت $number، $state، نشانه $symbol';
  }

  @override
  String get g18Objective =>
      'پیش از آنکه رایانه کشتی‌هایتان را غرق کند، هر پنج کشتی دشمن را غرق کنید.';

  @override
  String get g18Rule1 => 'برای شلیک، خانه‌ای از جدول دشمن را لمس کنید.';

  @override
  String get g18Rule2 => 'خانهٔ قرمز یعنی اصابت و نقطهٔ کم‌رنگ یعنی خطا.';

  @override
  String get g18Rule3 => 'طول کشتی‌ها 5، 4، 3، 3 و 2 خانه است.';

  @override
  String get g18Rule4 =>
      'رایانه پس از هر شلیک شما پاسخ می‌دهد. دقت آن را از منو انتخاب کنید: آسان تصادفی شلیک می‌کند، معمولی اطراف اصابت را می‌گردد و سخت جایی را نشانه می‌گیرد که کشتی‌هایتان هنوز می‌توانند باشند.';

  @override
  String get g18Tip1 =>
      'به‌صورت مورب و یک‌درمیان بگردید — هیچ کشتی‌ای پنهان نمی‌ماند.';

  @override
  String get g18Tip2 =>
      'پس از اصابت، ردیف و ستون را دنبال کنید تا بقیه‌اش پیدا شود.';

  @override
  String get g18FirstShot => 'اولین شلیک را انجام دهید.';

  @override
  String get g18YouSank => 'یک کشتی دشمن را غرق کردید!';

  @override
  String get g18Hit => 'اصابت!';

  @override
  String get g18Miss => 'خطا رفت.';

  @override
  String g18TheySank(Object event) {
    return '$event آن‌ها یکی از کشتی‌هایتان را غرق کردند.';
  }

  @override
  String get g18Opponent => 'حریف';

  @override
  String get g18AiEasy => 'آسان — شلیک تصادفی';

  @override
  String get g18AiNormal => 'معمولی — پیگیری پس از اصابت';

  @override
  String get g18AiHard => 'سخت — نشانه‌گیری محل کشتی‌ها';

  @override
  String get g18Shots => 'شلیک‌ها';

  @override
  String get g18Enemy => 'دشمن';

  @override
  String get g18Yours => 'شما';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ناوگان دشمن با $count شلیک نابود شد',
      one: 'ناوگان دشمن با $count شلیک نابود شد',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'ناوگان شما غرق شد';

  @override
  String get g18NewBattle => 'نبرد جدید';

  @override
  String get g18EnemyWaters => 'آب‌های دشمن';

  @override
  String get g18TapToFire => 'برای شلیک لمس کنید';

  @override
  String get g18YourFleet => 'ناوگان شما';

  @override
  String get g18IncomingFire => 'آتش دشمن';

  @override
  String get g18HitCell => 'اصابت';

  @override
  String g18HitSunk(Object ship) {
    return 'اصابت، $ship غرق شد';
  }

  @override
  String get g18MissCell => 'خطا';

  @override
  String get g18Unknown => 'نامعلوم';

  @override
  String get g18Carrier => 'ناو هواپیمابر';

  @override
  String get g18Battleship => 'رزم‌ناو';

  @override
  String get g18Cruiser => 'رزم‌شکن';

  @override
  String get g18Submarine => 'زیردریایی';

  @override
  String get g18Destroyer => 'ناوشکن';

  @override
  String get g19Objective => 'کلمهٔ پنهان را حرف به حرف حدس بزنید.';

  @override
  String get g19Rule1 => 'حرفی را لمس کنید تا حدس زده شود.';

  @override
  String get g19Rule2 => 'حرف‌های درست هر جا که باشند آشکار می‌شوند.';

  @override
  String get g19Rule3 => 'هر حرف اشتباه بخش دیگری از آدمک را می‌کشد.';

  @override
  String get g19Rule4 => 'با شش حدس اشتباه، دور را می‌بازید.';

  @override
  String get g19Tip1 => 'از مصوت‌ها شروع کنید — هر کلمه دست‌کم یکی دارد.';

  @override
  String get g19Tip2 => 'دسته‌بندی سرنخ مهمی است؛ با آن دامنه را تنگ‌تر کنید.';

  @override
  String get g19WordLength => 'طول کلمه';

  @override
  String get g19AnyLength => 'هر طولی';

  @override
  String get g19Easy => 'آسان — 8 حرف یا بیشتر';

  @override
  String get g19Medium => 'متوسط — 7 حرف';

  @override
  String get g19Hard => 'سخت — 6 حرف یا کمتر';

  @override
  String get g19Lives => 'جان';

  @override
  String g19YouGot(Object word) {
    return '«$word» را پیدا کردید';
  }

  @override
  String g19WordWas(Object word) {
    return 'کلمه «$word» بود';
  }

  @override
  String get g19NextWord => 'کلمهٔ بعدی';

  @override
  String g19WordLabel(Object letters) {
    return 'کلمه: $letters';
  }

  @override
  String get g19Blank => 'خالی';

  @override
  String get g19NotTried => 'امتحان‌نشده';

  @override
  String get g19Correct => 'درست';

  @override
  String get g19Wrong => 'اشتباه';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return '$count از $max حدس اشتباه';
  }

  @override
  String get g19TopicAnimals => 'جانوران';

  @override
  String get g19TopicFood => 'خوراکی و نوشیدنی';

  @override
  String get g19TopicPlaces => 'مکان‌ها';

  @override
  String get g19TopicScience => 'علوم';

  @override
  String get g19TopicSport => 'ورزش و بازی';

  @override
  String get g19TopicArt => 'موسیقی و هنر';

  @override
  String get g19TopicEveryday => 'روزمره';

  @override
  String get g20Objective => 'همهٔ کلمه‌های پنهان در جدول حروف را پیدا کنید.';

  @override
  String get g20Rule1 =>
      'کلمه‌ها در هر جهتی می‌آیند، حتی برعکس و مورب — جز در حالت آسان که فقط از چپ به راست یا از بالا به پایین‌اند.';

  @override
  String get g20Rule2 =>
      'از منو آسان (10×10)، معمولی (12×12) یا سخت (14×14) را انتخاب کنید.';

  @override
  String get g20Rule3 => 'از حرف اول تا آخر بکشید تا کلمه ثبت شود.';

  @override
  String get g20Rule4 => 'کلمه‌های پیداشده برجسته و از فهرست خط می‌خورند.';

  @override
  String get g20Rule5 => 'وقتی همهٔ کلمه‌ها پیدا شوند، معما تمام است.';

  @override
  String get g20Tip1 =>
      'اول دنبال حرف‌های کمیاب بگردید — زود دامنه را تنگ می‌کنند.';

  @override
  String get g20Tip2 => 'قطرها را هم ببینید؛ راحت‌تر از همه از چشم می‌افتند.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size، $count کلمه';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size، $count کلمه، فقط رو به جلو';
  }

  @override
  String g20Won(Object time) {
    return 'همهٔ کلمه‌ها در $time پیدا شد';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter، پیداشده';
  }

  @override
  String get commonConflict => 'تداخل';

  @override
  String commonDigit(Object digit) {
    return 'رقم $digit';
  }

  @override
  String get commonNewBoard => 'صفحهٔ جدید';

  @override
  String get commonNeeded => 'لازم';

  @override
  String get commonFilled => 'پرشده';

  @override
  String get commonUndecided => 'نامشخص';

  @override
  String get commonCrossed => 'قطع‌شده';

  @override
  String get commonTarget => 'هدف';

  @override
  String get g22Objective =>
      'کاشی‌ها را بلغزانید تا از 1 تا 8 مرتب شوند و جای خالی آخر باشد.';

  @override
  String get g22Rule1 => 'کاشی کنار جای خالی را لمس کنید تا به آن بلغزد.';

  @override
  String get g22Rule2 => 'کاشی‌های دورتر در همان ردیف یا ستون با هم می‌لغزند.';

  @override
  String get g22Rule3 => 'هر چیدمانی حتماً حل‌شدنی است.';

  @override
  String get g22Tip1 =>
      'اول ردیف بالا و سپس ستون چپ را تمام کنید — بقیه یک معمای 2×2 است.';

  @override
  String get g22Tip2 => 'هدف، کمترین تعداد حرکت ممکن از چیدمان اولیهٔ شماست.';

  @override
  String get g22Perfect => 'بی‌نقص — با کمترین حرکت ممکن حل شد';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'با $count حرکت حل شد (بهترین ممکن $best بود)',
      one: 'با $count حرکت حل شد (بهترین ممکن $best بود)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'کاشی کنار جای خالی را لمس کنید تا بلغزد.';

  @override
  String get g22Gap => 'جای خالی';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'کاشی $value، ردیف $row، ستون $col';
  }

  @override
  String get g22InPlace => 'سر جا';

  @override
  String get g22CanMove => 'قابل حرکت';

  @override
  String get g23Objective =>
      'همهٔ خانه‌های سفید را با 1 تا 9 پر کنید تا جمع هر دسته برابر سرنخش شود.';

  @override
  String get g23Rule1 => 'سرنخ بالای قطر، جمع دستهٔ سمت راست آن است.';

  @override
  String get g23Rule2 => 'سرنخ زیر قطر، جمع دستهٔ زیر آن است.';

  @override
  String get g23Rule3 => 'هیچ رقمی در یک دسته تکرار نمی‌شود.';

  @override
  String get g23Rule4 => 'خانه‌ای را لمس کنید، سپس رقمی را بزنید.';

  @override
  String get g23Tip1 =>
      'دسته‌های کوتاه با جمع‌های خیلی کم یا زیاد راه ورودند: جمع 3 در دو خانه فقط 1 و 2 است.';

  @override
  String get g23Tip2 =>
      'خانهٔ مشترک دو دسته دو محدودیت دارد — از آنجا شروع کنید.';

  @override
  String get g23Reveal => 'نمایش جواب';

  @override
  String get g23Boards => 'جدول‌ها';

  @override
  String get g23Won => 'همهٔ جمع‌ها درست است';

  @override
  String get g23Block => 'خانهٔ بسته';

  @override
  String g23Clue(Object parts) {
    return 'سرنخ: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'عمودی $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'افقی $sum';
  }

  @override
  String get g24Objective =>
      'خانه‌ها را طوری سایه بزنید که هیچ عددی در ردیف یا ستون تکرار نشود.';

  @override
  String get g24Rule1 =>
      'یک بار لمس کنید تا سایه بخورد، دوباره تا دورش دایره بیفتد و بار سوم تا پاک شود.';

  @override
  String get g24Rule2 => 'دو خانهٔ سایه‌دار هرگز ضلع مشترک ندارند.';

  @override
  String get g24Rule3 =>
      'همهٔ خانه‌های بی‌سایه باید یک ناحیهٔ به‌هم‌پیوسته بمانند.';

  @override
  String get g24Rule4 => 'فقط سایه زدن عدد تکراری ارزش دارد.';

  @override
  String get g24Tip1 => 'سه عدد یکسان پشت سر هم در یک خط یعنی وسطی می‌ماند.';

  @override
  String get g24Tip2 =>
      'دایره یادداشتی برای خودتان است — روی خانه‌هایی که ثابت کرده‌اید می‌مانند.';

  @override
  String get g24Repeats => 'هنوز عددی در ردیف یا ستون تکرار شده است.';

  @override
  String get g24Touching => 'دو خانهٔ سایه‌دار به هم چسبیده‌اند.';

  @override
  String get g24NotRepeat => 'یک خانهٔ سایه‌دار تکراری نبوده است.';

  @override
  String get g24Split => 'خانه‌های بی‌سایه به چند ناحیهٔ جدا تقسیم شده‌اند.';

  @override
  String get g24ShadeOne => 'سایه زدن یک خانه';

  @override
  String get g24Shaded => 'سایه‌دار';

  @override
  String get g24Won => 'همهٔ ردیف‌ها و ستون‌ها درست‌اند';

  @override
  String get g24Hint => 'خانه‌ای را لمس کنید تا سایه بخورد.';

  @override
  String get commonShaded => 'سایه‌دار';

  @override
  String get g24CircledState => 'دایره‌دار';

  @override
  String get g25Objective =>
      'جدول را رنگ کنید تا هر عدد در جزیره‌ای به همان اندازه باشد و بقیه یک دریای پیوسته.';

  @override
  String get g25Rule1 =>
      'خانه را لمس کنید تا بچرخد: خالی → دریا → جزیره → خالی.';

  @override
  String get g25Rule2 => 'هر جزیره دقیقاً یک عدد دارد که برابر اندازهٔ آن است.';

  @override
  String get g25Rule3 => 'جزیره‌ها هرگز از پهلو به هم نمی‌چسبند.';

  @override
  String get g25Rule4 => 'دریا یک‌پارچه است و هیچ مربع 2×2 ندارد.';

  @override
  String get g25Tip1 =>
      'خانهٔ بین دو عدد حتماً دریاست — نمی‌تواند مال هر دو باشد.';

  @override
  String get g25Tip2 => 'از عددهای 1 شروع کنید: همهٔ همسایه‌های 1 دریا هستند.';

  @override
  String get g25Pool => 'یک مربع 2×2 تماماً دریاست.';

  @override
  String get g25SeaSplit => 'دریا به چند بخش جدا تقسیم شده است.';

  @override
  String get g25BadIsland => 'اندازهٔ یک جزیره نادرست است.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خانه هنوز نامشخص است.',
      one: '$count خانه هنوز نامشخص است.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'رنگ کردن یک خانه';

  @override
  String get g25Sea => 'دریا';

  @override
  String get g25Left => 'مانده';

  @override
  String get g25Won => 'اندازهٔ همهٔ جزیره‌ها درست است';

  @override
  String g25IslandOf(Object size) {
    return 'جزیرهٔ $size خانه‌ای';
  }

  @override
  String get g25SeaState => 'دریا';

  @override
  String get g25IslandState => 'جزیره';

  @override
  String get g26Objective => 'روی نقطه‌ها یک حلقهٔ بسته بکشید.';

  @override
  String get g26Rule1 =>
      'بین دو نقطه را لمس کنید تا بچرخد: هیچ → خط → ضربدر → هیچ.';

  @override
  String get g26Rule2 => 'هر عدد می‌گوید حلقه از چند ضلع آن خانه می‌گذرد.';

  @override
  String get g26Rule3 => 'حلقه نه شاخه می‌شود و نه خودش را قطع می‌کند.';

  @override
  String get g26Rule4 => 'همهٔ خط‌ها باید یک حلقه بسازند، نه چند تا.';

  @override
  String get g26Tip1 =>
      'عدد 0 یعنی هیچ ضلعی استفاده نمی‌شود — فوراً هر چهار تا را ضربدر بزنید.';

  @override
  String get g26Tip2 =>
      'ضربدرها به اندازهٔ خط‌ها مفیدند: رد کردن یک ضلع بقیه را محدود می‌کند.';

  @override
  String get g26Start => 'برای کشیدن خط، بین دو نقطه را لمس کنید.';

  @override
  String get g26Branch => 'یک نقطه بیش از دو خط دارد.';

  @override
  String get g26WrongClue => 'عددی با ضلع‌هایش جور نیست.';

  @override
  String get g26LooseEnd => 'خط یک سر آزاد دارد.';

  @override
  String get g26TwoLoops => 'بیش از یک حلقه هست.';

  @override
  String get g26DrawOne => 'کشیدن یک خط';

  @override
  String get g26Lines => 'خط‌ها';

  @override
  String get g26Won => 'یک حلقهٔ تمیز';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'ضلع افقی از ردیف $row، ستون $col، $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'ضلع عمودی از ردیف $row، ستون $col، $state';
  }

  @override
  String get commonBlank => 'خالی';

  @override
  String get g26Line => 'خط';

  @override
  String get g27Objective =>
      'همهٔ خانه‌های سفید را روشن کنید، بی‌آنکه دو لامپ به هم بتابند.';

  @override
  String get g27Rule1 =>
      'خانهٔ سفید را لمس کنید تا بچرخد: خالی → لامپ → ضربدر → خالی.';

  @override
  String get g27Rule2 =>
      'لامپ خانهٔ خودش را روشن می‌کند و در ردیف و ستون تا رسیدن به دیوار می‌تابد.';

  @override
  String get g27Rule3 => 'هیچ لامپی نباید به لامپ دیگری بتابد.';

  @override
  String get g27Rule4 =>
      'دیوار عددی باید دقیقاً به همان تعداد لامپ چسبیده باشد.';

  @override
  String get g27Tip1 =>
      'عدد 0 هر چهار خانهٔ کنارش را رد می‌کند — فوراً ضربدر بزنید.';

  @override
  String get g27Tip2 =>
      'عدد 4 هر چهار طرف را پر می‌کند؛ عدد 3 در گوشه هم تقریباً همین‌قدر قطعی است.';

  @override
  String get g27SeeEachOther => 'دو لامپ به هم می‌تابند.';

  @override
  String get g27WrongClue => 'تعداد لامپ‌های یک دیوار عددی نادرست است.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خانه هنوز تاریک است.',
      one: '$count خانه هنوز تاریک است.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'گذاشتن یک لامپ';

  @override
  String get g27Bulbs => 'لامپ‌ها';

  @override
  String get g27DarkPill => 'تاریک';

  @override
  String get g27Won => 'همهٔ خانه‌ها روشن شد';

  @override
  String get commonWall => 'دیوار';

  @override
  String g27WallNeeding(Object count) {
    return 'دیوار با عدد $count';
  }

  @override
  String get g27Lit => 'روشن';

  @override
  String get g27DarkState => 'تاریک';

  @override
  String get g27Bulb => 'لامپ';

  @override
  String get g28Objective =>
      'کنار هر درخت یک چادر بزنید، مطابق عدد ردیف‌ها و ستون‌ها.';

  @override
  String get g28Rule1 => 'خانه را لمس کنید تا بچرخد: خالی → چادر → چمن → خالی.';

  @override
  String get g28Rule2 =>
      'هر چادر با یک درخت درست در بالا، پایین، چپ یا راستش جفت است.';

  @override
  String get g28Rule3 => 'دو چادر نباید به هم بچسبند، حتی از گوشه.';

  @override
  String get g28Rule4 =>
      'عددها می‌گویند در آن ردیف یا ستون چند چادر باید باشد.';

  @override
  String get g28Tip1 => 'ردیف یا ستون با عدد 0 را فوراً می‌توان پر از چمن کرد.';

  @override
  String get g28Tip2 =>
      'درختی که فقط یک همسایهٔ آزاد دارد، چادر را همان‌جا می‌خواهد.';

  @override
  String get g28Touching => 'دو چادر به هم چسبیده‌اند.';

  @override
  String get g28NoPairing => 'چادرها با درخت‌ها جفت نمی‌شوند.';

  @override
  String get g28WrongCount => 'تعداد یک ردیف یا ستون جور نیست.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count چادر دیگر باید بزنید.',
      one: '$count چادر دیگر باید بزنید.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'زدن یک چادر';

  @override
  String get g28Tents => 'چادرها';

  @override
  String get g28Trees => 'درخت‌ها';

  @override
  String get g28Won => 'هر درخت چادر خود را دارد';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ستون $column به $count چادر نیاز دارد',
      one: 'ستون $column به $count چادر نیاز دارد',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ردیف $row به $count چادر نیاز دارد',
      one: 'ردیف $row به $count چادر نیاز دارد',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'درخت';

  @override
  String get g28Tent => 'چادر';

  @override
  String get g28Grass => 'چمن';

  @override
  String get g29Objective =>
      'خانه‌ها را پر کنید تا هر ردیف و ستون با سرنخش جور شود.';

  @override
  String get g29Rule1 =>
      'خانه را لمس کنید تا بچرخد: نامعلوم → پر → تراشیده → نامعلوم.';

  @override
  String get g29Rule2 => 'سرنخ، طول دسته‌های پر آن خط را به ترتیب می‌گوید.';

  @override
  String get g29Rule3 =>
      'دسته‌ها دست‌کم با یک خانهٔ تراشیده از هم جدا می‌شوند.';

  @override
  String get g29Rule4 =>
      'وقتی همهٔ ردیف‌ها و ستون‌ها درست خوانده شوند، شکل پیدا شده است.';

  @override
  String get g29Tip1 => 'سرنخی برابر طول خط، کل خط را پر می‌کند.';

  @override
  String get g29Tip2 =>
      'تراشیدن خانه به اندازهٔ پر کردن مفید است — دسته‌ها را جدا می‌کند.';

  @override
  String get g29SettleOne => 'تعیین یک خانه';

  @override
  String get g29Lines => 'خط‌ها';

  @override
  String get g29Won => 'شکل درست خوانده می‌شود';

  @override
  String get g29NewShape => 'شکل جدید';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خط هنوز جور نشده.',
      one: '$count خط هنوز جور نشده.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'سرنخ ستون $column: $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'سرنخ ردیف $row: $runs';
  }

  @override
  String get g29Zero => 'صفر';

  @override
  String get g29FilledState => 'پر';

  @override
  String get g29Carved => 'تراشیده';

  @override
  String get g30Objective =>
      'جدول را طوری پر کنید که هر ردیف و ستون هر رقم را یک بار داشته باشد و هر قفس به هدفش برسد.';

  @override
  String get g30Rule1 => 'خانه‌ای را لمس کنید، سپس رقمی را بزنید.';

  @override
  String get g30Rule2 =>
      'قفس گروهی است با دور پررنگ؛ برچسبش هدف و عملگر را می‌گوید.';

  @override
  String get g30Rule3 => 'در تفریق و تقسیم ترتیب عددها فرقی ندارد.';

  @override
  String get g30Rule4 => 'قفسی که فقط یک عدد دارد، همان رقم را می‌گیرد.';

  @override
  String get g30Tip1 => 'قفس‌های تک‌خانه‌ای رایگان‌اند — اول آن‌ها را پر کنید.';

  @override
  String get g30Tip2 =>
      'قفس دوخانه‌ای با حاصل‌ضرب بزرگ معمولاً گزینه‌های کمی دارد.';

  @override
  String get g30FillOne => 'پر کردن یک خانه';

  @override
  String get g30Cages => 'قفس‌ها';

  @override
  String get g30Won => 'همهٔ قفس‌ها درست است';

  @override
  String g30Holds(Object target) {
    return 'رقم این خانه $target است.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'این قفس با $count خانه عدد $target را می‌سازد.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'قفس $label';
  }

  @override
  String get commonCpu => 'رایانه';

  @override
  String get commonComputerWins => 'رایانه برد.';

  @override
  String get commonComputerThinking => 'رایانه در حال فکر کردن…';

  @override
  String get commonDraw => 'مساوی.';

  @override
  String get commonYourTurnBlack => 'نوبت شماست — مهرهٔ شما سیاه است.';

  @override
  String get commonWinningLine => 'خط برنده';

  @override
  String get commonSelected => 'انتخاب‌شده';

  @override
  String get commonCanMoveHere => 'می‌توان اینجا رفت';

  @override
  String get commonPuzzle => 'معما';

  @override
  String get g31Objective => 'پیدا کنید هر حرف کدام رقم است تا جمع درست شود.';

  @override
  String get g31Rule1 =>
      'حرفی را لمس کنید، سپس رقمی را بزنید تا به آن داده شود.';

  @override
  String get g31Rule2 => 'هر حرف رقم متفاوتی دارد.';

  @override
  String get g31Rule3 => 'هیچ کلمه‌ای با صفر شروع نمی‌شود.';

  @override
  String get g31Rule4 => 'وقتی جمع درست باشد، معما تمام است.';

  @override
  String get g31Tip1 => 'حرف اولِ جوابی که بلندتر است تقریباً همیشه 1 است.';

  @override
  String get g31Tip2 => 'از ستون سمت راست شروع کنید — ده‌بریک ورودی ندارد.';

  @override
  String get g31ChoosePuzzle => 'انتخاب معما';

  @override
  String get g31RevealLetter => 'آشکار کردن یک حرف';

  @override
  String get g31Letters => 'حروف';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — حل شد';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'معما: $puzzle';
  }

  @override
  String get g31AssignAll => 'برای بررسی جمع، به همهٔ حرف‌ها رقم بدهید.';

  @override
  String g31Correct(Object total) {
    return '$total — درست';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total، اما جواب $target است';
  }

  @override
  String g31Letter(Object letter) {
    return 'حرف $letter';
  }

  @override
  String get g31Unassigned => 'بدون رقم';

  @override
  String get g31InUse => 'استفاده‌شده';

  @override
  String get g32Objective =>
      'عددها را طوری بچینید که جمع هر ردیف، ستون و هر دو قطر یکسان باشد.';

  @override
  String get g32Rule1 =>
      'خانه‌ای را لمس کنید، سپس عددی را بزنید تا در آن قرار گیرد.';

  @override
  String get g32Rule2 => 'هر عدد دقیقاً یک بار استفاده می‌شود.';

  @override
  String get g32Rule3 =>
      'خانه‌های تیره از پیش داده شده‌اند و جابه‌جا نمی‌شوند.';

  @override
  String get g32Rule4 =>
      'اگر عددی که روی صفحه است دوباره گذاشته شود، جابه‌جا می‌شود.';

  @override
  String get g32Tip1 => 'خانهٔ وسط مربع 3×3 همیشه عدد میانی، یعنی 5 است.';

  @override
  String get g32Tip2 => 'خطی که پر شده و نادرست باشد قرمز می‌شود.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · جمع $total';
  }

  @override
  String get g32FillOne => 'پر کردن یک خانه';

  @override
  String get commonPlaced => 'چیده‌شده';

  @override
  String get g32Lines => 'خط‌ها';

  @override
  String g32Won(Object total) {
    return 'جمع همهٔ خط‌ها $total است';
  }

  @override
  String g32MustSum(Object total) {
    return 'جمع هر خط باید $total شود.';
  }

  @override
  String get g32Given => 'از پیش داده';

  @override
  String get g32LineWrong => 'خط نادرست';

  @override
  String g32Number(Object number) {
    return 'عدد $number';
  }

  @override
  String get g32PlacedState => 'چیده‌شده';

  @override
  String get g33Objective => 'خروجی مدار را برای ورودی‌های داده‌شده پیدا کنید.';

  @override
  String get g33Rule1 =>
      'هر دور بیت‌های ورودی داده می‌شوند. آن‌ها را از میان دروازه‌ها دنبال کنید.';

  @override
  String get g33Rule2 => 'سپس خروجی را پیش‌بینی کنید: 0 یا 1 را بزنید.';

  @override
  String get g33Rule3 =>
      'پس از پاسخ، سیم‌ها روشن می‌شوند و نشان می‌دهند واقعاً چه شد.';

  @override
  String g33Rule4(Object count) {
    return 'پاسخ‌های درست پیاپی امتیاز پیاپی می‌سازند. پس از $count مدار دست‌ساز، «مدار تصادفی» می‌آید: هر دور یک مدار تازه.';
  }

  @override
  String get g33Tip1 => 'از بالا به پایین پیش بروید و مقدار هر سیم را بنویسید.';

  @override
  String get g33Tip2 => 'NAND و NOR همان AND و OR هستند با خروجی برعکس.';

  @override
  String get g33ChooseCircuit => 'انتخاب مدار';

  @override
  String get g33RandomOption => 'مدار تصادفی (هر دور تازه)';

  @override
  String get g33RandomCircuit => 'مدار تصادفی';

  @override
  String g33HalfAdder(Object formula) {
    return 'رقم نقلی نیم‌جمع‌کننده: $formula';
  }

  @override
  String get g33Majority => 'اکثریت: دو ورودی یا بیشتر 1 باشند';

  @override
  String g33Correct(Object value) {
    return 'درست — خروجی $value است';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'خروجی $value است، نه $guess';
  }

  @override
  String get g33NextCircuit => 'مدار بعدی';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عمق $depth · $count دروازه',
      one: 'عمق $depth · $count دروازه',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'مداری دیگر';

  @override
  String get g33NewInputs => 'ورودی تازه، همان مدار';

  @override
  String g33Input(Object name, Object value) {
    return 'ورودی $name، $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $gate روی $inputs';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a و $b';
  }

  @override
  String get g33Question => 'خروجی مدار چیست؟';

  @override
  String g33Answer(Object value) {
    return 'پاسخ $value';
  }

  @override
  String get g33HintAnd => 'خروجی فقط وقتی 1 است که هر دو ورودی 1 باشند.';

  @override
  String get g33HintOr => 'خروجی وقتی 1 است که دست‌کم یک ورودی 1 باشد.';

  @override
  String get g33HintNot => 'خروجی وارونهٔ A است. B وصل نیست.';

  @override
  String get g33HintXor => 'خروجی وقتی 1 است که ورودی‌ها متفاوت باشند.';

  @override
  String get g33HintNand => 'خروجی فقط وقتی 0 است که هر دو ورودی 1 باشند.';

  @override
  String get g33HintAndOr =>
      'دو تای اول را AND کنید، سپس حاصل را با C با OR ترکیب کنید.';

  @override
  String get g33HintAndBOrC =>
      'دو تای آخر را OR کنید، سپس حاصل را با A با AND ترکیب کنید.';

  @override
  String get g33HintNotXor =>
      'اول A را وارونه کنید، سپس حاصل را با B با XOR ترکیب کنید.';

  @override
  String get g33HintXorNotC => 'A و B باید متفاوت باشند و C باید 0 باشد.';

  @override
  String get g33HintNor => 'NOR فقط وقتی 1 است که هر دو ورودی‌اش 0 باشند.';

  @override
  String get g33HintHalfAdder => 'A باید 1 باشد و دقیقاً یکی از B یا C.';

  @override
  String get g33HintMajority =>
      'خروجی وقتی 1 است که دست‌کم دو تا از سه ورودی 1 باشند.';

  @override
  String get g33HintRandom =>
      'یک دروازه در هر مرحله حساب کنید و مقدار هر سیم را بنویسید.';

  @override
  String get g34Objective =>
      'از دسته‌ها مهره بردارید. اینکه برداشتن آخرین مهره برد است یا باخت، به قانونی که انتخاب می‌کنید بستگی دارد.';

  @override
  String get g34Rule1 => 'در نوبت خود، هر تعداد مهره از فقط یک دسته بردارید.';

  @override
  String get g34Rule2 => 'دست‌کم باید یکی بردارید.';

  @override
  String get g34Rule3 =>
      'رایانه نیم را بی‌نقص بازی می‌کند — هیچ بردی را از دست نمی‌دهد.';

  @override
  String get g34Rule4 =>
      'از منو بین «آخرین بردارنده برنده» و «آخرین بردارنده بازنده» عوض کنید.';

  @override
  String get g34Tip1 =>
      'وقتی XOR همهٔ دسته‌ها صفر شود، وضعیت برای شما باخته است.';

  @override
  String get g34Tip2 =>
      'به‌جای برداشتن حریصانه، سعی کنید وضعیتی متعادل به رایانه بدهید.';

  @override
  String g34TakeFrom(Object pile) {
    return 'از دستهٔ $pile بردارید.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'رایانه $count تا از دستهٔ $pile برداشت.';
  }

  @override
  String get g34TapPile => 'برای برداشتن، دسته‌ای را لمس کنید.';

  @override
  String get g34ScoringRule => 'قانون برد';

  @override
  String get g34Left => 'مانده';

  @override
  String get g34WonBanner => 'بازیکنی بی‌نقص را بردید';

  @override
  String get g34LostNormal => 'رایانه آخرین مهره را برداشت';

  @override
  String get g34LostMisere => 'آخرین مهره برای شما ماند';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'دستهٔ $pile، $count مهره',
      one: 'دستهٔ $pile، $count مهره',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return 'برداشتن $count';
  }

  @override
  String get g34RuleNormal => 'آخری برنده';

  @override
  String get g34RuleNormalDesc => 'برای بردن آخرین مهره را بردارید.';

  @override
  String get g34RuleMisere => 'آخری بازنده';

  @override
  String get g34RuleMisereDesc => 'هرکس ناچار آخرین مهره را بردارد می‌بازد.';

  @override
  String get g35Objective => 'بیشتر از رایانه مربع ببندید.';

  @override
  String get g35Rule1 =>
      'بین دو نقطه را لمس کنید تا نزدیک‌ترین ضلع به انگشتتان کشیده شود.';

  @override
  String get g35Rule2 =>
      'بستن ضلع چهارم مربع، آن را مال شما می‌کند — و دوباره بازی می‌کنید.';

  @override
  String get g35Rule3 => 'وقتی همهٔ ضلع‌ها کشیده شوند، بازی تمام می‌شود.';

  @override
  String get g35Rule4 => 'بیشترین مربع برنده است.';

  @override
  String get g35Tip1 => 'ضلع سوم مربع را نکشید: مربع را به حریف می‌دهید.';

  @override
  String get g35Tip2 =>
      'در پایان بازی، باز کردن کوتاه‌ترین زنجیره کمترین مربع را از دست می‌دهد.';

  @override
  String get g35YourTurn => 'نوبت شماست — بین دو نقطه را لمس کنید.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مساوی با $count مربع برای هر کدام',
      one: 'مساوی با $count مربع برای هر کدام',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'ضلع افقی از ردیف $row، ستون $col';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'ضلع عمودی از ردیف $row، ستون $col';
  }

  @override
  String get g35Drawn => 'کشیده‌شده';

  @override
  String get g35Open => 'باز';

  @override
  String get g36Objective => 'پیش از رایانه علامت‌هایتان را در یک خط بچینید.';

  @override
  String get g36Rule1 => 'شما X هستید و همیشه اول بازی می‌کنید.';

  @override
  String get g36Rule2 => 'برای گذاشتن علامت، خانهٔ خالی را لمس کنید.';

  @override
  String get g36Rule3 =>
      'حالت کلاسیک سه تا در ردیف می‌خواهد؛ گوموکو چهار تا روی صفحهٔ 5×5.';

  @override
  String get g36Rule4 => 'خط می‌تواند افقی، عمودی یا مورب باشد.';

  @override
  String get g36Tip1 =>
      'رایانه در 3×3 بی‌نقص بازی می‌کند — بهترین نتیجهٔ شما مساوی است.';

  @override
  String get g36Tip2 => 'در 3×3، گرفتن خانهٔ وسط قوی‌ترین شروع است.';

  @override
  String get g36YourTurn => 'نوبت شماست — شما X هستید.';

  @override
  String get g36Variant => 'نوع';

  @override
  String get g36WinDrawLoss => 'ب/م/ش';

  @override
  String get g36DrawBanner => 'هیچ‌کس نتوانست خط بسازد';

  @override
  String get g36Won => 'شما زودتر رسیدید';

  @override
  String get g36Lost => 'رایانه زودتر رسید';

  @override
  String get g36Gomoku => 'گوموکو 5×5';

  @override
  String get g37Objective => 'پیش از رایانه پنج مهرهٔ خود را در یک خط بچینید.';

  @override
  String get g37Rule1 => 'شما سیاه (●) هستید و همیشه اول بازی می‌کنید.';

  @override
  String get g37Rule2 => 'برای گذاشتن مهره، محل تقاطع را لمس کنید.';

  @override
  String get g37Rule3 => 'خط پنج‌تایی می‌تواند افقی، عمودی یا مورب باشد.';

  @override
  String get g37Rule4 => 'مهره‌ها هرگز گرفته یا برداشته نمی‌شوند.';

  @override
  String get g37Tip1 =>
      '«سه‌تای باز» — سه مهره با جای خالی در دو سر — اگر نادیده گرفته شود به چهارتایی‌ای تبدیل می‌شود که جلویش را نمی‌توان گرفت.';

  @override
  String get g37Tip2 =>
      'دو سر هر خطی را که می‌سازید ببینید؛ خطی که از دو طرف بسته شود هرگز به پنج نمی‌رسد.';

  @override
  String get g37Tip3 => 'واگرد، حرکت شما و پاسخ رایانه را با هم برمی‌گرداند.';

  @override
  String get g37Full => 'صفحه پر است — مساوی.';

  @override
  String get g37WinLoss => 'ب/ش';

  @override
  String get g37DrawBanner => 'هیچ‌کدام پنج‌تایی نساختند';

  @override
  String get g37Won => 'پنج تا در ردیف';

  @override
  String get g37Lost => 'رایانه زودتر پنج‌تایی ساخت';

  @override
  String get g37BlackStone => 'مهرهٔ سیاه';

  @override
  String get g37WhiteStone => 'مهرهٔ سفید';

  @override
  String get g38Objective =>
      'در پایان، مهره‌های بیشتری از رایانه روی صفحه داشته باشید.';

  @override
  String get g38Rule1 => 'شما سیاه (●) هستید و همیشه اول بازی می‌کنید.';

  @override
  String get g38Rule2 =>
      'حرکت باید خطی از مهره‌های رایانه را بین مهرهٔ تازه و یکی از مهره‌های خودتان به دام بیندازد.';

  @override
  String get g38Rule3 =>
      'همهٔ مهره‌های به‌دام‌افتاده، هم‌زمان در همهٔ جهت‌ها به رنگ شما درمی‌آیند.';

  @override
  String get g38Rule4 =>
      'اگر حرکت مجازی نداشته باشید، نوبت را رد می‌کنید و حریف دوباره بازی می‌کند.';

  @override
  String get g38Rule5 => 'وقتی هیچ‌کدام نتوانند حرکت کنند، بازی تمام می‌شود.';

  @override
  String get g38Tip1 =>
      'گوشه‌ها هرگز برنمی‌گردند — قوی‌ترین خانه‌های صفحه‌اند.';

  @override
  String get g38Tip2 =>
      'از خانه‌های کنار گوشهٔ خالی دوری کنید؛ معمولاً گوشه را به حریف می‌دهند.';

  @override
  String get g38Tip3 =>
      'برتری بزرگ در اول بازی دام است. مهرهٔ کمتر در میانهٔ بازی اغلب یعنی انتخاب‌های بیشتر بعداً.';

  @override
  String g38DrawEach(Object count) {
    return 'مساوی — هر کدام $count.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'شما $you–$cpu بردید.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'رایانه $cpu–$you برد.';
  }

  @override
  String get g38Passed => 'رایانه حرکتی نداشت — دوباره نوبت شماست.';

  @override
  String get g38DrawBanner => 'صفحه مساوی تقسیم شد';

  @override
  String get g38Won => 'مهره‌های بیشتری داشتید';

  @override
  String get g38Lost => 'رایانه مهره‌های بیشتری داشت';

  @override
  String get g38BlackDisc => 'مهرهٔ سیاه';

  @override
  String get g38WhiteDisc => 'مهرهٔ سفید';

  @override
  String get g38Playable => 'قابل بازی';

  @override
  String get g39Objective =>
      'حرکتی را پیدا کنید که مات را اجباری می‌کند. سفید همیشه اول حرکت می‌کند.';

  @override
  String get g39Rule1 => 'یکی از مهره‌هایتان را لمس کنید، سپس مقصدش را.';

  @override
  String get g39Rule2 => 'خانه‌هایی که قانوناً می‌تواند برود علامت می‌خورند.';

  @override
  String get g39Rule3 =>
      'مات در یک حرکت فقط یک حرکت می‌خواهد؛ مات در دو حرکت پس از پاسخ سیاه حرکت دوم هم می‌خواهد.';

  @override
  String get g39Rule4 =>
      'هر حرکتی که واقعاً مات کند پذیرفته است، نه فقط یک پاسخ ذخیره‌شده.';

  @override
  String get g39Tip1 =>
      'اول کیش‌ها را ببینید، سپس بپرسید شاه به کدام‌شان نمی‌تواند پاسخ دهد.';

  @override
  String get g39Tip2 =>
      'شاهی که خانهٔ فرار ندارد، اغلب با مهره‌ای مات می‌شود که مهره‌های خودش راهش را بسته‌اند.';

  @override
  String get g39Tip3 =>
      'اگر ترجیح می‌دهید راه‌حل را ببینید، «نمایش راه‌حل» آن را بازی می‌کند.';

  @override
  String get g39Solved => 'کیش و مات — آفرین.';

  @override
  String get g39FinishIt => 'حالا تمامش کنید.';

  @override
  String g39Replied(Object move) {
    return 'سیاه $move بازی کرد. حالا تمامش کنید.';
  }

  @override
  String get g39Wrong => 'این نه — دوباره امتحان کنید.';

  @override
  String get g39Puzzles => 'معماها';

  @override
  String g39AllOption(Object count) {
    return 'همهٔ معماها ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'مات در یک حرکت ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'مات در دو حرکت — سخت‌تر ($count)';
  }

  @override
  String get g39Reveal => 'نمایش راه‌حل';

  @override
  String get g39MateIn1 => 'مات در یک';

  @override
  String get g39MateIn2 => 'مات در دو';

  @override
  String get commonPuzzlePrevious => 'معمای قبلی';

  @override
  String get commonPuzzleNext => 'معمای بعدی';

  @override
  String g39Title1(Object piece) {
    return 'مات در 1 — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return 'مات در 2 — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'مهرهٔ کلیدی: $piece در $square. یکی از حرکت‌هایش فوراً کار را تمام می‌کند.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'مهرهٔ کلیدی: $piece در $square. با آن شروع کنید — هر پاسخ سیاه به مات می‌رسد.';
  }

  @override
  String get g39King => 'شاه';

  @override
  String get g39Queen => 'وزیر';

  @override
  String get g39Rook => 'رخ';

  @override
  String get g39Bishop => 'فیل';

  @override
  String get g39Knight => 'اسب';

  @override
  String get g39Pawn => 'پیاده';

  @override
  String get g39WhiteKing => 'شاه سفید';

  @override
  String get g39WhiteQueen => 'وزیر سفید';

  @override
  String get g39WhiteRook => 'رخ سفید';

  @override
  String get g39WhiteBishop => 'فیل سفید';

  @override
  String get g39WhiteKnight => 'اسب سفید';

  @override
  String get g39WhitePawn => 'پیادهٔ سفید';

  @override
  String get g39BlackKing => 'شاه سیاه';

  @override
  String get g39BlackQueen => 'وزیر سیاه';

  @override
  String get g39BlackRook => 'رخ سیاه';

  @override
  String get g39BlackBishop => 'فیل سیاه';

  @override
  String get g39BlackKnight => 'اسب سیاه';

  @override
  String get g39BlackPawn => 'پیادهٔ سیاه';

  @override
  String get g40Objective =>
      'همهٔ مهره‌های رایانه را بگیرید یا حرکتی برایش نگذارید.';

  @override
  String get g40Rule1 => 'شما قرمزید و اول به سمت بالای صفحه حرکت می‌کنید.';

  @override
  String get g40Rule2 =>
      'مهره‌ها یک خانه به‌صورت مورب روی خانهٔ تیره حرکت می‌کنند.';

  @override
  String get g40Rule3 => 'برای گرفتن مهرهٔ مجاور حریف، از روی آن بپرید.';

  @override
  String get g40Rule4 => 'زدن اجباری است — اگر پرشی باشد باید انجامش دهید.';

  @override
  String get g40Rule5 =>
      'پرشی که می‌تواند ادامه یابد، در همان نوبت باید ادامه یابد.';

  @override
  String get g40Rule6 =>
      'رسیدن به ردیف آخر مهره را شاه می‌کند و شاه در هر دو جهت حرکت می‌کند.';

  @override
  String get g40Tip1 =>
      'چون زدن اجباری است، با دادن مهره می‌توانید رایانه را به جایی بکشانید که نمی‌خواهد.';

  @override
  String get g40Tip2 =>
      'نگه داشتن ردیف پشتی جلوی شاه شدن مهره‌های رایانه را می‌گیرد.';

  @override
  String get g40Tip3 =>
      'اگر 80 نوبت نه زدنی باشد و نه مهرهٔ ساده‌ای حرکت کند، بازی مساوی است.';

  @override
  String get g40DrawStatus => 'مساوی — مدتی پیشرفتی نبود.';

  @override
  String get g40KeepJumping => 'باید به پریدن ادامه دهید.';

  @override
  String get g40MustCapture => 'باید بزنید.';

  @override
  String get g40YourTurn => 'نوبت شماست — شما قرمزید.';

  @override
  String get g40DrawBanner => 'هیچ‌کدام نتوانستند پیش بروند';

  @override
  String get g40Won => 'صفحه را پاک کردید';

  @override
  String get g40Lost => 'رایانه صفحه را پاک کرد';

  @override
  String get g40RedPiece => 'مهرهٔ قرمز';

  @override
  String get g40RedKing => 'شاه قرمز';

  @override
  String get g40BlackPiece => 'مهرهٔ سیاه';

  @override
  String get g40BlackKing => 'شاه سیاه';

  @override
  String get g40Movable => 'قابل حرکت';

  @override
  String commonColumn(Object column) {
    return 'ستون $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'ستون $column کارت $position';
  }

  @override
  String get commonFaceDown => 'پشت‌ورو';

  @override
  String commonFoundation(Object suit) {
    return 'پایه: $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$rank $suit';
  }

  @override
  String get commonRankAce => 'آس';

  @override
  String get commonRankJack => 'سرباز';

  @override
  String get commonRankQueen => 'بی‌بی';

  @override
  String get commonRankKing => 'شاه';

  @override
  String get commonSuitSpades => 'پیک';

  @override
  String get commonSuitHearts => 'دل';

  @override
  String get commonSuitDiamonds => 'خشت';

  @override
  String get commonSuitClubs => 'گشنیز';

  @override
  String get commonHome => 'در پایه';

  @override
  String get commonNewDeal => 'دست جدید';

  @override
  String get commonAllFoundations => 'هر چهار پایه کامل شد.';

  @override
  String get commonTapDestination => 'روی جایی که کارت باید برود بزنید.';

  @override
  String get commonHint => 'راهنمایی';

  @override
  String get commonOpponent => 'حریف';

  @override
  String commonPlayingLevel(Object level) {
    return 'سطح بازی: $level';
  }

  @override
  String get commonNotRecordedHint => 'ثبت نشد — از راهنمایی استفاده کردید';

  @override
  String get commonLeft => 'مانده';

  @override
  String get commonGiven => 'از پیش داده';

  @override
  String get commonPlayable => 'قابل بازی';

  @override
  String get g41Objective => 'با برداشتن جفت‌ها، هر 144 کاشی را پاک کنید.';

  @override
  String get g41Rule1 =>
      'کاشی وقتی آزاد است که چیزی رویش نباشد و سمت چپ یا راستش باز باشد.';

  @override
  String get g41Rule2 => 'دو کاشی آزادِ هم‌نوع را لمس کنید تا برداشته شوند.';

  @override
  String get g41Rule3 =>
      'هر گل با هر گل دیگر و هر فصل با هر فصل دیگر جفت می‌شود.';

  @override
  String get g41Rule4 =>
      'وقتی حرکتی نماند، «بُر زدن» کاشی‌های روی صفحه را دوباره می‌چیند.';

  @override
  String get g41Tip1 =>
      'هر دستی را می‌توان پاک کرد، اما هر حرکت مجازی به برد نمی‌رسد.';

  @override
  String get g41Tip2 =>
      'اول کاشی‌های بالا و دو سر را بردارید — بیشترین کاشی را آزاد می‌کنند.';

  @override
  String get g41Tip3 =>
      'اگر گیر کردید واگرد کنید؛ راهنمایی جفتی را نشان می‌دهد که هنوز به پایان می‌رسد.';

  @override
  String get g41Cleared => 'صفحه پاک شد.';

  @override
  String get g41NoMovesUndo => 'حرکتی نمانده — واگرد کنید یا بُر بزنید.';

  @override
  String get g41NoMovesShuffle => 'حرکتی نمانده — برای ادامه بُر بزنید.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کاشی مانده.',
      one: '$count کاشی مانده.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'بُر زدن';

  @override
  String get g41Shuffles => 'بُرها';

  @override
  String get g41NoShuffle => 'بدون بُر پاک شد';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'با $count بُر پاک شد',
      one: 'با $count بُر پاک شد',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'کاشی $slot';
  }

  @override
  String get g41Free => 'آزاد';

  @override
  String get g41Blocked => 'مسدود';

  @override
  String get g41Hinted => 'پیشنهادی';

  @override
  String g41Circles(Object number) {
    return 'دایرهٔ $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'بامبوی $number';
  }

  @override
  String g41Characters(Object number) {
    return 'نویسهٔ $number';
  }

  @override
  String get g41WindEast => 'باد شرق';

  @override
  String get g41WindSouth => 'باد جنوب';

  @override
  String get g41WindWest => 'باد غرب';

  @override
  String get g41WindNorth => 'باد شمال';

  @override
  String get g41DragonRed => 'اژدهای قرمز';

  @override
  String get g41DragonGreen => 'اژدهای سبز';

  @override
  String get g41DragonWhite => 'اژدهای سفید';

  @override
  String g41Flower(Object number) {
    return 'گل $number';
  }

  @override
  String g41Season(Object number) {
    return 'فصل $number';
  }

  @override
  String get g42Objective => 'هر چهار پایه را از آس تا شاه بچینید.';

  @override
  String get g42Rule1 =>
      'کارتی را لمس کنید تا برداشته شود، سپس مقصدش را. واگرد حرکت را برمی‌گرداند و خودش یک حرکت حساب می‌شود.';

  @override
  String get g42Rule2 =>
      'در ستون‌های بازی، کارت‌ها نزولی و با رنگ‌های متناوب چیده می‌شوند.';

  @override
  String get g42Rule3 => 'فقط شاه می‌تواند ستون خالی را شروع کند.';

  @override
  String get g42Rule4 =>
      'دسته‌ای از کارت‌ها فقط وقتی با هم جابه‌جا می‌شود که از پیش مرتب باشد.';

  @override
  String get g42Rule5 =>
      'دسته‌ورق را لمس کنید تا کارتی رو شود — یا اگر «سه‌تا کشیدن» را از منو انتخاب کنید، سه کارت که فقط رویی قابل بازی است. وقتی دسته تمام شود، دوباره از آن استفاده می‌شود.';

  @override
  String get g42Tip1 =>
      'کارت‌های پشت‌ورو را زود رو کنید — ستون مدفون بار اضافه است.';

  @override
  String get g42Tip2 =>
      'فرستادن زودهنگام کارت به پایه می‌تواند کارتی را که به آن نیاز داشت گیر بیندازد. همیشه می‌توانید برش گردانید.';

  @override
  String get g42Tip3 =>
      'وقتی همهٔ کارت‌ها رو شدند، «تمام کردن» کار را ادامه می‌دهد.';

  @override
  String get g42EveryCardUp => 'همهٔ کارت‌ها رو شده‌اند — تمامش کنید.';

  @override
  String g42HomeCount(Object count) {
    return '$count از 52 در پایه.';
  }

  @override
  String get g42Draw => 'کشیدن';

  @override
  String get g42DrawOne => 'یک کارت';

  @override
  String get g42DrawThree => 'سه کارت — سخت‌تر';

  @override
  String get g42Finish => 'تمام کردن';

  @override
  String get g42StockRecycle => 'دستهٔ خالی، برای بازگرداندن بزنید';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'دسته‌ورق، $count کارت',
      one: 'دسته‌ورق، $count کارت',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'کارت‌های رو';

  @override
  String get g43Objective => 'هر چهار پایه را از آس تا شاه بچینید.';

  @override
  String get g43Rule1 => 'همهٔ کارت‌ها از آغاز رو هستند — چیزی پنهان نیست.';

  @override
  String get g43Rule2 =>
      'واگرد حرکت را برمی‌گرداند و خودش یک حرکت حساب می‌شود.';

  @override
  String get g43Rule3 =>
      'در ستون‌های بازی، کارت‌ها نزولی و با رنگ‌های متناوب چیده می‌شوند.';

  @override
  String get g43Rule4 => 'هر کارتی می‌تواند ستون خالی را شروع کند.';

  @override
  String get g43Rule5 => 'هر خانهٔ آزاد یک کارت نگه می‌دارد.';

  @override
  String get g43Rule6 =>
      'دسته فقط وقتی جابه‌جا می‌شود که خانه‌های آزاد بتوانند آن را یکی‌یکی ببرند.';

  @override
  String get g43Tip1 =>
      'سقف حرکت برابر (خانه‌های آزاد + 1) و ضرب در 2 برای هر ستون خالی است؛ پس خالی نگه داشتن خانه‌ها اجازهٔ جابه‌جایی می‌دهد.';

  @override
  String get g43Tip2 =>
      'خالی کردن یک ستون بیش از آنچه به نظر می‌رسد ارزش دارد — تعداد کارت‌های قابل جابه‌جایی را دو برابر می‌کند.';

  @override
  String get g43Tip3 =>
      'تقریباً هر دستی بردنی است؛ پس بن‌بست معمولاً از یک حرکت اشتباه است، نه بدشانسی.';

  @override
  String get g43NoMoves => 'حرکتی نمانده — دوباره پخش کنید.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کارت در دست — مقصد را بزنید.',
      one: '$count کارت در دست — مقصد را بزنید.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'می‌توان $count کارت را یک‌جا برد.',
      one: 'می‌توان $count کارت را یک‌جا برد.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'خانهٔ آزاد $number';
  }

  @override
  String get g44Objective =>
      'هشت دنباله از شاه تا آس بسازید. هر دنبالهٔ کامل از صفحه برداشته می‌شود.';

  @override
  String get g44Rule1 =>
      'کارت را روی کارتی که دقیقاً یک شماره بالاتر است بگذارید — 7 روی 8.';

  @override
  String get g44Rule2 =>
      'دنبالهٔ نزولی تا وقتی چیزی رویش نیست، یک‌جا جابه‌جا می‌شود.';

  @override
  String get g44Rule3 => 'هر کارتی می‌تواند ستون خالی را شروع کند.';

  @override
  String get g44Rule4 =>
      'پخش به هر ستون یک کارت می‌افزاید، اما فقط وقتی هیچ ستونی خالی نباشد.';

  @override
  String get g44Rule5 => 'کارت پشت‌ورو وقتی روی آن باز شود، رو می‌شود.';

  @override
  String get g44Tip1 =>
      'هر وقت توانستید ستونی را خالی کنید — تنها جایی است که شاه می‌رود.';

  @override
  String get g44Tip2 =>
      'پیش از پخش، ببینید هر ستون می‌تواند کارت تازه را بپذیرد؛ از پخشی که به کار نیاید سخت می‌شود بازگشت.';

  @override
  String get g44Tip3 =>
      'واگرد تا آخرین پخش نامحدود است؛ پس امتحان کردن هزینه‌ای ندارد.';

  @override
  String get g44AllRuns => 'هر هشت دنباله کامل شد.';

  @override
  String get g44HoldingOne => 'یک کارت در دست — مقصد را بزنید.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کارت در دست — مقصد را بزنید.',
      one: '$count کارت در دست — مقصد را بزنید.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'حرکتی نمانده و چیزی برای واگرد نیست.';

  @override
  String get g44FillEmpty => 'پیش از پخش، ستون خالی را پر کنید.';

  @override
  String get g44NoMoves => 'حرکتی نمانده — واگرد کنید یا دوباره پخش کنید.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پخش مانده',
      one: '$count پخش مانده',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کارت پشت‌ورو.',
      one: '$count کارت پشت‌ورو.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'دنباله‌ها';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return '$done از $total دنباله کامل شد';
  }

  @override
  String g44Deal(Object count) {
    return 'پخش ($count)';
  }

  @override
  String get g44CanDrop => 'می‌توان اینجا گذاشت';

  @override
  String get g45Objective => 'در پایان، سنگ‌های انبار شما بیشتر از حریف باشد.';

  @override
  String get g45Rule1 =>
      'یکی از شش گودال خود را لمس کنید تا سنگ‌هایش را بردارید.';

  @override
  String get g45Rule2 =>
      'سنگ‌ها پادساعت‌گرد، یکی در هر گودال ریخته می‌شوند؛ در انبار خودتان هم، اما هرگز در انبار حریف.';

  @override
  String get g45Rule3 =>
      'اگر آخرین سنگ در انبار خودتان بیفتد، دوباره بازی می‌کنید.';

  @override
  String get g45Rule4 =>
      'اگر در گودال خالی سمت خودتان بیفتد، آن سنگ و همهٔ سنگ‌های گودال روبه‌رو را می‌گیرید.';

  @override
  String get g45Rule5 =>
      'وقتی سنگ‌های یک طرف تمام شود، طرف دیگر باقی‌مانده‌ها را برمی‌دارد.';

  @override
  String get g45Tip1 =>
      'نوبت‌های اضافه زنجیر می‌شوند — گودالی پیدا کنید که تعدادش دقیقاً به انبار برسد، بعد دوباره نگاه کنید.';

  @override
  String get g45Tip2 => 'گودال خالی سمت شما تله‌ای منتظر گرفتن سنگ است.';

  @override
  String get g45Tip3 =>
      'ببینید حرکت شما روبه‌روی گودال‌های خالی حریف چه می‌گذارد.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'شما $you–$opponent بردید.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'حریف $opponent–$you برد.';
  }

  @override
  String g45Draw(Object count) {
    return 'مساوی، هر کدام $count.';
  }

  @override
  String get g45Thinking => 'حریف در حال فکر…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سنگ گرفته شد.',
      one: '$count سنگ گرفته شد.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'نوبت اضافه — دوباره بازی کنید.';

  @override
  String get g45OpponentFreeTurn => 'حریف نوبت اضافه گرفت.';

  @override
  String get g45YourTurn => 'نوبت شماست — یکی از گودال‌ها را بزنید.';

  @override
  String g45OpponentPit(Object number) {
    return 'گودال حریف $number';
  }

  @override
  String g45YourPit(Object number) {
    return 'گودال شما $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place، $count سنگ',
      one: '$place، $count سنگ',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'انبار شما';

  @override
  String get g45OpponentStore => 'انبار حریف';

  @override
  String get g46Objective => 'کل ستون دیسک‌ها را به میلهٔ دیگری ببرید.';

  @override
  String get g46Rule1 =>
      'میله‌ای را لمس کنید تا دیسک بالایش برداشته شود، سپس مقصد را بزنید.';

  @override
  String get g46Rule2 => 'هر بار فقط یک دیسک جابه‌جا می‌شود.';

  @override
  String get g46Rule3 => 'دیسک هرگز روی دیسک کوچک‌تر نمی‌نشیند.';

  @override
  String get g46Rule4 => 'تمام کردن روی هر یک از دو میلهٔ دیگر قبول است.';

  @override
  String get g46Tip1 =>
      'N دیسک در بهترین حالت همیشه 2^N − 1 حرکت می‌خواهد: 7 برای سه دیسک و 63 برای شش دیسک.';

  @override
  String get g46Tip2 =>
      'برای بردن N دیسک اول باید N−1 دیسک را از سر راه بردارید؛ کل معما همین است.';

  @override
  String get g46Tip3 => 'واگرد رایگان است — حرکت را از شمارش هم کم می‌کند.';

  @override
  String g46SolvedPerfect(Object count) {
    return 'با $count حرکت حل شد — کمترین ممکن.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return 'با $moves حرکت حل شد، $wasted تا بیشتر از لازم.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'دیسک $disc را امتحان کنید: $from → $to.';
  }

  @override
  String get g46TapPeg => 'برای گذاشتن، میله‌ای را لمس کنید.';

  @override
  String g46MovesLeft(Object count) {
    return 'از اینجا دست‌کم $count حرکت مانده.';
  }

  @override
  String get g46BestPossible => 'بهترین ممکن';

  @override
  String g46PerfectBanner(Object count) {
    return 'بی‌نقص — $count حرکت';
  }

  @override
  String g46FewestFor(Object count) {
    return 'کمترین حرکت ممکن برای $count دیسک';
  }

  @override
  String g46FewestIs(Object count) {
    return '$count کمترین حرکت ممکن است';
  }

  @override
  String get g46Discs => 'دیسک‌ها';

  @override
  String g46Peg(Object name) {
    return 'میلهٔ $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'دیسک‌ها: $list';
  }

  @override
  String get g46HintTarget => 'مقصد راهنمایی';

  @override
  String get g47Objective =>
      'از گوشهٔ بالا سمت چپ تا ستارهٔ پایین سمت راست بروید.';

  @override
  String get g47Rule1 =>
      'روی هزارتو انگشت بکشید یا با دکمه‌های جهت، یک خانه حرکت کنید.';

  @override
  String get g47Rule2 => 'دیوارها راه را می‌بندند — فقط از روزنه می‌توان گذشت.';

  @override
  String get g47Rule3 => 'هر هزارتو بین هر دو خانه دقیقاً یک مسیر دارد.';

  @override
  String get g47Rule4 =>
      'قدم‌های برگشت هم شمرده می‌شوند؛ پس راه اشتباه دو بار هزینه دارد.';

  @override
  String get g47Tip1 =>
      'راهنمایی، حرکت بعدی کوتاه‌ترین مسیر را از جای فعلی شما نشان می‌دهد، نه از شروع.';

  @override
  String get g47Tip2 =>
      'دوری که راهنمایی در آن استفاده شود به‌عنوان رکورد ثبت نمی‌شود.';

  @override
  String get g47Tip3 =>
      'دنبال کردن دیوار یک طرف همیشه شما را از هزارتوی کامل بیرون می‌برد، هرچند کمتر از کوتاه‌ترین راه.';

  @override
  String g47SolvedPerfect(Object count) {
    return 'با $count قدم حل شد — کمترین ممکن.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return 'با $steps قدم حل شد — $optimal قدم ممکن بود.';
  }

  @override
  String get g47RouteShown => 'مسیر نمایش داده شد.';

  @override
  String get g47KeepGoing => 'ادامه دهید.';

  @override
  String g47TryMoving(Object direction) {
    return 'به سمت $direction بروید.';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'از اینجا دست‌کم $count قدم مانده.';
  }

  @override
  String get g47BackToStart => 'برگشت به شروع';

  @override
  String get g47Steps => 'قدم‌ها';

  @override
  String get g47Shortest => 'کوتاه‌ترین';

  @override
  String g47PerfectBanner(Object count) {
    return 'مسیر بی‌نقص — $count قدم';
  }

  @override
  String g47SolvedBanner(Object count) {
    return 'با $count قدم حل شد';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'کوتاه‌ترین مسیر $count قدم بود';
  }

  @override
  String get g47NewMaze => 'هزارتوی جدید';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'هزارتوی $size در $size. شما در ردیف $row، ستون $col هستید. $steps قدم تا هدف.';
  }

  @override
  String get g47Solve => 'حل';

  @override
  String g47Move(Object direction) {
    return 'حرکت به $direction';
  }

  @override
  String get g47Blocked => 'مسدود';

  @override
  String get g48Objective =>
      'ببینید دو الگوریتم جستجو کوتاه‌ترین مسیر را در یک جدول پیدا می‌کنند و کارشان چقدر متفاوت است.';

  @override
  String get g48Rule1 =>
      'روی جدول بکشید تا دیوار بسازید، یا دیواری را لمس کنید تا حذف شود.';

  @override
  String get g48Rule2 => 'گوشهٔ سبز شروع و گوشهٔ قرمز هدف است.';

  @override
  String get g48Rule3 =>
      'جستجوی سطح‌اول به‌طور یکنواخت در همهٔ جهت‌ها پخش می‌شود.';

  @override
  String get g48Rule4 =>
      'A* فاصلهٔ باقی‌مانده را راهنما قرار می‌دهد و به سمت هدف می‌رود.';

  @override
  String get g48Rule5 =>
      'هر دو همیشه کوتاه‌ترین مسیر را می‌دهند — فرق در مقدار کارشان است.';

  @override
  String get g48Tip1 =>
      'هر دو را روی یک جدول اجرا کنید: A* معمولاً کمی بیش از نصف خانه‌ها را بررسی می‌کند.';

  @override
  String get g48Tip2 =>
      'راهرویی را دیوار بکشید تا A* برتری‌اش را از دست بدهد — حدس فقط وقتی کمک می‌کند که مسیر مستقیم تقریباً درست باشد.';

  @override
  String get g48Tip3 =>
      'جدول‌های تصادفی همیشه مسیری باز دارند؛ پس جستجو شکست نمی‌خورد مگر خودتان راه را ببندید.';

  @override
  String get g48Searching => 'در حال جستجو…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'دیوار بکشید، سپس $algorithm را اجرا کنید.';
  }

  @override
  String get g48NoRouteRemove =>
      'مسیری نیست — دیواری را بردارید یا تصادفی بسازید.';

  @override
  String get g48NoRoute => 'مسیری به هدف نیست.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm به اندازهٔ $count خانه کمتر از $other بررسی کرد.';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm به اندازهٔ $count خانه بیشتر از $other بررسی کرد.';
  }

  @override
  String get g48Same => 'هر دو تعداد برابری خانه بررسی کردند.';

  @override
  String g48Found(Object steps, Object cells) {
    return 'مسیر با $steps قدم پیدا شد، پس از بررسی $cells خانه.';
  }

  @override
  String get g48LookedAt => 'بررسی‌شده';

  @override
  String get g48Route => 'مسیر';

  @override
  String get g48BestAStar => 'رکورد A*';

  @override
  String g48Run(Object algorithm) {
    return 'اجرای $algorithm';
  }

  @override
  String get g48Random => 'تصادفی';

  @override
  String get g48Clear => 'پاک کردن';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm: $cells خانه بررسی شد، مسیر $steps قدم';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: $cells خانه · $steps قدم';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'جدول، $walls دیوار. $cells خانه جستجو شد.';
  }

  @override
  String get g48NoRouteShown => 'مسیری نمایش داده نشده.';

  @override
  String g48RouteOf(Object steps) {
    return 'مسیر $steps قدمی.';
  }

  @override
  String get g48BfsDesc => 'در همهٔ جهت‌ها یکسان کاوش می‌کند.';

  @override
  String get g48AStarDesc => 'با فاصلهٔ منهتن هدف را نشانه می‌گیرد.';

  @override
  String get g49Objective =>
      'همهٔ جزیره‌ها را با پل وصل کنید تا هر کدام دقیقاً به اندازهٔ عددش پل داشته باشد و همه یک گروه شوند.';

  @override
  String get g49Rule1 =>
      'جزیره‌ای و سپس جزیرهٔ دیگری را لمس کنید تا بینشان پل ساخته شود.';

  @override
  String get g49Rule2 =>
      'همان جفت را دوباره بزنید تا پل دوتایی شود و بار دیگر تا پاک شود.';

  @override
  String get g49Rule3 => 'پل‌ها مستقیم افقی یا عمودی‌اند — هرگز مورب.';

  @override
  String get g49Rule4 =>
      'پل‌ها نباید همدیگر را قطع کنند یا از روی جزیره بگذرند.';

  @override
  String get g49Rule5 =>
      'جزیره وقتی تمام است که تعداد پل‌هایش برابر عددش باشد.';

  @override
  String get g49Tip1 =>
      'جزیرهٔ 8 در هر چهار جهت دو پل می‌خواهد؛ پس همیشه می‌توان اول آن‌ها را کشید.';

  @override
  String get g49Tip2 =>
      'جزیرهٔ 1 کنار 1 هرگز وصل نمی‌شود — آن جفت از بقیه جدا می‌ماند.';

  @override
  String get g49Tip3 =>
      'کامل کردن عددها کافی نیست: همهٔ جزیره‌ها باید یک گروه شوند.';

  @override
  String get g49Building => 'در حال ساخت معما…';

  @override
  String get g49Connected => 'همهٔ جزیره‌ها وصل‌اند.';

  @override
  String g49NeedsMore(Object count) {
    return 'جزیرهٔ دیگری را بزنید — این یکی $count پل دیگر می‌خواهد.';
  }

  @override
  String get g49IslandDone =>
      'این جزیره تمام است. برای اتصال جای دیگر، جزیرهٔ دیگری را بزنید.';

  @override
  String get g49NotConnected =>
      'همهٔ عددها درست‌اند، اما همهٔ جزیره‌ها به هم وصل نیستند.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جزیره هنوز پل می‌خواهد.',
      one: '$count جزیره هنوز پل می‌خواهد.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'پاک کردن پل‌ها';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'جزیره در ردیف $row ستون $col، نیاز $needed، دارد $built';
  }

  @override
  String get g49Done => 'کامل';

  @override
  String get g50Objective =>
      'همهٔ خانه‌های خالی را با 0 یا 1 پر کنید، بدون شکستن قانون‌ها.';

  @override
  String get g50Rule1 => 'خانه را لمس کنید تا بچرخد: خالی، 0، 1 و دوباره خالی.';

  @override
  String get g50Rule2 =>
      'سه رقم یکسان نباید پشت سر هم بیایند، نه افقی و نه عمودی.';

  @override
  String get g50Rule3 => 'هر ردیف و ستون به تعداد برابر 0 و 1 دارد.';

  @override
  String get g50Rule4 => 'هیچ دو ردیفی و هیچ دو ستونی نباید یکسان باشند.';

  @override
  String get g50Rule5 => 'رقم‌های داده‌شده سایه دارند و تغییر نمی‌کنند.';

  @override
  String get g50Tip1 =>
      'جفتی مثل 0 0 در هر دو طرفش 1 می‌خواهد — اول دنبال همین باشید.';

  @override
  String get g50Tip2 =>
      'جای خالی بین دو رقم یکسان، 1 _ 1، باید رقم دیگر بگیرد.';

  @override
  String get g50Tip3 =>
      'وقتی ردیفی همهٔ 1ها را دارد، هر خانهٔ باقی‌مانده 0 است.';

  @override
  String get g50AllRules => 'همهٔ قانون‌ها رعایت شد.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خانه قانونی را می‌شکند.',
      one: '$count خانه قانونی را می‌شکند.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'جدول پر است، اما چیزی نادرست است.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خانه برای پر کردن مانده.',
      one: '$count خانه برای پر کردن مانده.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'پنهان کردن اشتباه‌ها';

  @override
  String get commonShowMistakes => 'نمایش اشتباه‌ها';

  @override
  String get commonClearEntries => 'پاک کردن ورودی‌های من';

  @override
  String get commonRevealCell => 'آشکار کردن خانه';

  @override
  String get commonBreaksRule => 'خلاف قانون';

  @override
  String get g51Objective =>
      'بفهمید هر مقدارِ هر دسته مال کدام خانه است — سپس به پرسش پاسخ دهید.';

  @override
  String get g51Rule1 =>
      'خانه‌ها در یک ردیف‌اند و از چپ با شمارهٔ 1 آغاز می‌شوند.';

  @override
  String get g51Rule2 =>
      '«کلاسیک» همان معمای معروف پنج خانه است. آسان، متوسط و سخت هر بار معمایی تازه با 3، 4 یا 5 خانه می‌سازند.';

  @override
  String get g51Rule3 =>
      'هر مقدار دقیقاً در یک خانه است؛ پس در یک ردیف جدول مقداری تکرار نمی‌شود.';

  @override
  String get g51Rule4 =>
      'خانه‌ای از جدول را لمس کنید تا بین مقدارهای آن دسته بچرخد.';

  @override
  String get g51Rule5 => 'سرنخ‌ها کافی‌اند تا فقط یک چیدمان ممکن باشد.';

  @override
  String get g51Tip1 =>
      '«نروژی در خانهٔ اول است» و «خانهٔ وسط شیر می‌نوشد» هر کدام یک خانه را قطعی می‌کنند — از همین‌ها شروع کنید.';

  @override
  String get g51Tip2 =>
      '«کنارِ» یعنی هر دو طرف؛ «بلافاصله سمت چپ» این‌طور نیست.';

  @override
  String get g51Tip3 =>
      'فهرست سرنخ‌ها همیشه در دسترس است و سرنخ‌هایی را که با جدول شما نمی‌خوانند برجسته می‌کند.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سرنخ نقض شده است.',
      one: '$count سرنخ نقض شده است.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => 'مقداری دو بار در یک ردیف آمده است.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خانه برای حل مانده.',
      one: '$count خانه برای حل مانده.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'معما';

  @override
  String get g51ClassicOption => 'کلاسیک (5 خانه)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level ($houses خانه، هر بار تازه)';
  }

  @override
  String get g51ClearGrid => 'پاک کردن جدول';

  @override
  String get g51StopChecking => 'توقف بررسی';

  @override
  String get g51CheckWork => 'بررسی پاسخ من';

  @override
  String get g51StartOver => 'از نو';

  @override
  String get g51NewRiddle => 'معمای جدید';

  @override
  String get g51ClassicLine => 'معمای کلاسیک · 5 خانه';

  @override
  String g51SizeLine(Object level, Object houses) {
    return 'معمای $level · $houses خانه';
  }

  @override
  String get g51Grid => 'جدول';

  @override
  String get g51Clues => 'سرنخ‌ها';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'سرنخ $number. $clue';
  }

  @override
  String get g51Contradicts => 'جدول شما با این نمی‌خواند.';

  @override
  String g51House(Object number) {
    return 'خانهٔ $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category، خانهٔ $house';
  }

  @override
  String get g51UsedTwice => 'دو بار آمده';

  @override
  String get g51Wrong => 'اشتباه';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return '$who در خانهٔ $house زندگی می‌کند.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$a همان $b است.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return '$a بلافاصله سمت چپ $b زندگی می‌کند.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return '$a کنار $b زندگی می‌کند.';
  }

  @override
  String g51Question(Object who) {
    return '$who کیست؟';
  }

  @override
  String get g51ClassicQuestion => 'ماهی مال کیست؟';

  @override
  String get g51Classic1 => 'بریتانیایی در خانهٔ قرمز است.';

  @override
  String get g51Classic2 => 'سوئدی سگ دارد.';

  @override
  String get g51Classic3 => 'دانمارکی چای می‌نوشد.';

  @override
  String get g51Classic4 => 'خانهٔ سبز بلافاصله سمت چپ خانهٔ سفید است.';

  @override
  String get g51Classic5 => 'صاحب خانهٔ سبز قهوه می‌نوشد.';

  @override
  String get g51Classic6 => 'کسی که سیگار مارلبرو می‌کشد پرنده دارد.';

  @override
  String get g51Classic7 => 'صاحب خانهٔ زرد دانهیل می‌کشد.';

  @override
  String get g51Classic8 => 'مرد خانهٔ وسط شیر می‌نوشد.';

  @override
  String get g51Classic9 => 'نروژی در خانهٔ اول است.';

  @override
  String get g51Classic10 =>
      'کسی که سیگار «بلِند» می‌کشد همسایهٔ صاحب گربه است.';

  @override
  String get g51Classic11 =>
      'مردی که اسب دارد همسایهٔ کسی است که دانهیل می‌کشد.';

  @override
  String get g51Classic12 => 'کسی که سیگار بلومستر می‌کشد آبجو می‌نوشد.';

  @override
  String get g51Classic13 => 'آلمانی پرینس می‌کشد.';

  @override
  String get g51Classic14 => 'نروژی همسایهٔ خانهٔ آبی است.';

  @override
  String get g51Classic15 =>
      'کسی که سیگار «بلِند» می‌کشد همسایه‌ای دارد که آب می‌نوشد.';

  @override
  String get g51CatNationality => 'ملیت';

  @override
  String get g51CatColour => 'رنگ';

  @override
  String get g51CatPet => 'حیوان';

  @override
  String get g51CatDrink => 'نوشیدنی';

  @override
  String get g51CatHobby => 'سرگرمی';

  @override
  String get g51CatSmoke => 'سیگار';

  @override
  String get g51VBrit => 'بریتانیایی';

  @override
  String get g51VSwede => 'سوئدی';

  @override
  String get g51VDane => 'دانمارکی';

  @override
  String get g51VNorwegian => 'نروژی';

  @override
  String get g51VGerman => 'آلمانی';

  @override
  String get g51VItalian => 'ایتالیایی';

  @override
  String get g51VRed => 'قرمز';

  @override
  String get g51VGreen => 'سبز';

  @override
  String get g51VWhite => 'سفید';

  @override
  String get g51VYellow => 'زرد';

  @override
  String get g51VBlue => 'آبی';

  @override
  String get g51VOrange => 'نارنجی';

  @override
  String get g51VDog => 'سگ';

  @override
  String get g51VCat => 'گربه';

  @override
  String get g51VBird => 'پرنده';

  @override
  String get g51VHorse => 'اسب';

  @override
  String get g51VFish => 'ماهی';

  @override
  String get g51VRabbit => 'خرگوش';

  @override
  String get g51VTea => 'چای';

  @override
  String get g51VCoffee => 'قهوه';

  @override
  String get g51VMilk => 'شیر';

  @override
  String get g51VJuice => 'آبمیوه';

  @override
  String get g51VWater => 'آب';

  @override
  String get g51VCocoa => 'کاکائو';

  @override
  String get g51VBeer => 'آبجو';

  @override
  String get g51VChess => 'شطرنج';

  @override
  String get g51VPainting => 'نقاشی';

  @override
  String get g51VGardening => 'باغبانی';

  @override
  String get g51VCycling => 'دوچرخه';

  @override
  String get g51VMusic => 'موسیقی';

  @override
  String get g51VReading => 'کتاب';

  @override
  String get g51PBrit => 'بریتانیایی';

  @override
  String get g51PSwede => 'سوئدی';

  @override
  String get g51PDane => 'دانمارکی';

  @override
  String get g51PNorwegian => 'نروژی';

  @override
  String get g51PGerman => 'آلمانی';

  @override
  String get g51PItalian => 'ایتالیایی';

  @override
  String get g51PRed => 'ساکن خانهٔ قرمز';

  @override
  String get g51PGreen => 'ساکن خانهٔ سبز';

  @override
  String get g51PWhite => 'ساکن خانهٔ سفید';

  @override
  String get g51PYellow => 'ساکن خانهٔ زرد';

  @override
  String get g51PBlue => 'ساکن خانهٔ آبی';

  @override
  String get g51POrange => 'ساکن خانهٔ نارنجی';

  @override
  String get g51PDog => 'صاحب سگ';

  @override
  String get g51PCat => 'صاحب گربه';

  @override
  String get g51PBird => 'صاحب پرنده';

  @override
  String get g51PHorse => 'صاحب اسب';

  @override
  String get g51PFish => 'صاحب ماهی';

  @override
  String get g51PRabbit => 'صاحب خرگوش';

  @override
  String get g51PTea => 'چای‌نوش';

  @override
  String get g51PCoffee => 'قهوه‌نوش';

  @override
  String get g51PMilk => 'شیرنوش';

  @override
  String get g51PJuice => 'آبمیوه‌نوش';

  @override
  String get g51PWater => 'آب‌نوش';

  @override
  String get g51PCocoa => 'کاکائونوش';

  @override
  String get g51PChess => 'شطرنج‌باز';

  @override
  String get g51PPainting => 'نقاش';

  @override
  String get g51PGardening => 'باغبان';

  @override
  String get g51PCycling => 'دوچرخه‌سوار';

  @override
  String get g51PMusic => 'موسیقی‌دان';

  @override
  String get g51PReading => 'کتاب‌خوان';

  @override
  String get commonClearCell => 'خالی کردن خانه';

  @override
  String get commonPickCellFirst => 'اول خانه‌ای را انتخاب کنید';

  @override
  String get commonRepeated => 'تکراری';

  @override
  String commonNumberButton(Object number) {
    return 'عدد $number';
  }

  @override
  String commonNumberCell(Object number) {
    return 'عدد $number';
  }

  @override
  String get g52Objective =>
      'در هر ردیف، ستون و ناحیهٔ مرزدار دو ستاره بگذارید.';

  @override
  String get g52Rule1 =>
      'یک بار لمس کنید برای ستاره، دوباره برای رد کردن خانه و بار سوم برای پاک کردن.';

  @override
  String get g52Rule2 => 'دو ستاره نباید به هم بچسبند — حتی مورب.';

  @override
  String get g52Rule3 =>
      'هر ردیف، ستون و ناحیه دقیقاً دو ستاره می‌گیرد، نه بیشتر.';

  @override
  String get g52Rule4 =>
      'نقطه‌ها فقط یادداشت شما هستند و روی قانون‌ها اثر ندارند.';

  @override
  String get g52Tip1 =>
      'ناحیه‌ای که در دو ردیف جمع شده باید هر دو را پر کند؛ پس بقیهٔ خانه‌های آن دو ردیف رد می‌شوند.';

  @override
  String get g52Tip2 =>
      'وقتی ردیفی دو ستاره گرفت، بقیه‌اش را رد کنید — معمولاً ناحیهٔ مجاور را مشخص می‌کند.';

  @override
  String get g52Tip3 =>
      'هر ستاره هشت خانهٔ دورش را رد می‌کند؛ این قوی‌ترین استنتاج صفحه است.';

  @override
  String get g52AllStars => 'هر ردیف، ستون و ناحیه دو ستاره دارد.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ستاره قانونی را می‌شکند.',
      one: '$count ستاره قانونی را می‌شکند.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong =>
      'همهٔ ستاره‌ها گذاشته شده، اما چیزی نادرست است.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ستاره برای گذاشتن مانده.',
      one: '$count ستاره برای گذاشتن مانده.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'پاک کردن علامت‌های من';

  @override
  String get g52Stars => 'ستاره‌ها';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size، $count ستاره',
      one: '$size×$size، $count ستاره',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'آشکار کردن ستاره';

  @override
  String g52Region(Object region) {
    return 'ناحیهٔ $region';
  }

  @override
  String get g52Star => 'ستاره';

  @override
  String get g52RuledOut => 'ردشده';

  @override
  String get g53Objective =>
      'دماسنج‌ها را پر کنید تا عدد کنار هر ردیف و ستون برابر خانه‌های جیوه‌دار آن شود.';

  @override
  String get g53Rule1 => 'جیوه از سر گرد بالا می‌رود و هرگز فاصله نمی‌گذارد.';

  @override
  String get g53Rule2 =>
      'خانه‌ای را لمس کنید تا تا آنجا پر شود؛ دوباره بزنید تا تا زیر آن خالی شود.';

  @override
  String get g53Rule3 =>
      'دماسنج می‌تواند خالی، پر تا بالا یا هر جایی بین این دو باشد.';

  @override
  String get g53Rule4 => 'هر خانهٔ صفحه دقیقاً مال یک دماسنج است.';

  @override
  String get g53Tip1 =>
      'ردیفی که عددش برابر عرض آن است باید کاملاً پر باشد؛ پس پایین همهٔ دماسنج‌های گذرنده از آن مشخص می‌شود.';

  @override
  String get g53Tip2 =>
      'عدد صفر همهٔ مخزن‌های آن خط را خالی می‌کند — و وقتی مخزن پر نشود، بالای آن هم پر نمی‌شود.';

  @override
  String get g53Tip3 =>
      'از مخزن‌ها شروع کنید: جیوه باید به خانه‌ای برسد تا بعدی‌ها پر شوند.';

  @override
  String get g53AllMatch => 'همهٔ ردیف‌ها و ستون‌ها جور است.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خط جیوهٔ زیادی دارد.',
      one: '$count خط جیوهٔ زیادی دارد.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خط هنوز جور نیست.',
      one: '$count خط هنوز جور نیست.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'خالی کردن همهٔ دماسنج‌ها';

  @override
  String get g53LinesLeft => 'خط‌های مانده';

  @override
  String get g53FillOne => 'پر کردن یک دماسنج';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'ستون $column نیاز $needed، دارد $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'ردیف $row نیاز $needed، دارد $has';
  }

  @override
  String g53Thermometer(Object number) {
    return 'دماسنج $number';
  }

  @override
  String get g53Bulb => 'مخزن';

  @override
  String get g53Tip => 'نوک';

  @override
  String get g53Middle => 'میانه';

  @override
  String get g53Filled => 'پرشده';

  @override
  String get g54Rule2 =>
      'سه رقم یکسان نباید کنار هم باشند، نه افقی و نه عمودی.';

  @override
  String get g54Rule5 => 'رقم‌های سایه‌دار داده شده‌اند و تغییر نمی‌کنند.';

  @override
  String get g54Tip1 =>
      'جفتی مثل 1 1 در هر دو طرفش 0 می‌خواهد — اول دنبال این‌ها بگردید.';

  @override
  String get g54Tip2 =>
      'جای خالی بین دو رقم یکسان، 0 _ 0، باید رقم دیگر بگیرد.';

  @override
  String get g54Tip3 =>
      'همه همان معمای روزانه را دارند؛ پس معمای حل‌شده تا فردا حل‌شده می‌ماند.';

  @override
  String get g54DailyDone => 'معمای امروز تمام شد. فردا یکی تازه می‌آید.';

  @override
  String get g54Today => 'امروز';

  @override
  String get g54Daily => 'روزانه';

  @override
  String get g54Practice => 'تمرین';

  @override
  String g54DailyNumber(Object day) {
    return 'روزانه #$day';
  }

  @override
  String get g55Objective =>
      'جدول را با ارتفاع ساختمان‌ها پر کنید تا هر عدد لبه برابر ساختمان‌های دیده‌شده از آن سمت باشد.';

  @override
  String get g55Rule1 =>
      'هر ردیف و ستون همهٔ ارتفاع‌ها از 1 تا اندازهٔ جدول را یک بار دارد.';

  @override
  String get g55Rule2 => 'ساختمان دیده می‌شود مگر ساختمانی بلندتر جلویش باشد.';

  @override
  String get g55Rule3 =>
      'خانه‌ای و سپس ارتفاعی را بزنید. برای پاک کردن، همان ارتفاع را دوباره بزنید.';

  @override
  String get g55Rule4 =>
      'عددهای بیرون جدول ساختمان‌های دیده‌شده از آن سمت را می‌شمارند.';

  @override
  String get g55Tip1 => 'سرنخ 1 یعنی بلندترین ساختمان درست کنار آن لبه است.';

  @override
  String get g55Tip2 =>
      'سرنخ برابر اندازهٔ جدول یعنی خط پیوسته بالا می‌رود: 1، 2، 3 و همین‌طور تا آخر.';

  @override
  String get g55Tip3 =>
      'سرنخ 2 در 4×4 بلندترین ساختمان را از دو خانهٔ نزدیک آن لبه رد می‌کند.';

  @override
  String get g55AllClues => 'همهٔ سرنخ‌ها جور است.';

  @override
  String get g55HeightRepeated => 'ارتفاعی در ردیف یا ستون تکرار شده است.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خط با سرنخشان جور نیستند.',
      one: '$count خط با سرنخش جور نیست.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'برای آن خانه ارتفاعی انتخاب کنید.';

  @override
  String g55HeightButton(Object height) {
    return 'ارتفاع $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'ارتفاع $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'سرنخ بالا $number: $clue دیده شود، اکنون $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'سرنخ پایین $number: $clue دیده شود، اکنون $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'سرنخ چپ $number: $clue دیده شود، اکنون $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'سرنخ راست $number: $clue دیده شود، اکنون $visible';
  }

  @override
  String get g55NoMatch => 'جور نیست';

  @override
  String get g56Objective =>
      'جدول را پر کنید تا هر ردیف و ستون هر مقدار را یک بار داشته باشد و همهٔ نشانه‌های نابرابری برقرار باشند.';

  @override
  String get g56Rule1 =>
      'هر ردیف یا ستون جدول N×N هر مقدار از 1 تا N را یک بار دارد.';

  @override
  String get g56Rule2 => 'نوک نشانه‌های بین خانه‌ها به سمت مقدار کوچک‌تر است.';

  @override
  String get g56Rule3 =>
      'خانه‌ای و سپس مقداری را بزنید. برای پاک کردن، همان مقدار را دوباره بزنید.';

  @override
  String get g56Rule4 =>
      'فقط بعضی خانه‌ها داده شده‌اند — بیشتر معما در نشانه‌هاست.';

  @override
  String get g56Tip1 =>
      'زنجیرهٔ نشانه‌های هم‌جهت کل دسته را مشخص می‌کند: در 5×5، a < b < c < d < e فقط 1 2 3 4 5 می‌شود.';

  @override
  String get g56Tip2 =>
      'خانهٔ سمت بزرگ‌ترِ نشانه هرگز 1 نیست و خانهٔ سمت کوچک‌تر هرگز N نیست.';

  @override
  String get g56Tip3 =>
      'همهٔ نشانه‌ها لازم‌اند — اگر بتوانید یکی را نادیده بگیرید، جایی اشتباه کرده‌اید.';

  @override
  String get g56AllSigns => 'همهٔ نشانه‌ها برقرارند.';

  @override
  String get g56ValueRepeated => 'مقداری در ردیف یا ستون تکرار شده است.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نشانه نقض شده است.',
      one: '$count نشانه نقض شده است.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'برای آن خانه مقداری انتخاب کنید.';

  @override
  String g56ValueButton(Object value) {
    return 'مقدار $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'مقدار $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'نشانه بین ردیف $row1 ستون $col1 و ردیف $row2 ستون $col2: اولی کوچک‌تر است';
  }

  @override
  String get g56Contradicted => 'نقض‌شده';

  @override
  String get g57Objective =>
      'جدول را با عددهای 1 به بالا پر کنید تا هر عدد به عدد بعدی بچسبد.';

  @override
  String get g57Rule1 =>
      'چسبیدن شامل مورب هم هست؛ پس هر عدد تا هشت همسایه دارد.';

  @override
  String get g57Rule2 =>
      'هر خانه دقیقاً یک بار استفاده می‌شود و هر عدد یک بار می‌آید.';

  @override
  String get g57Rule3 =>
      'خانه‌ای و سپس عددی را بزنید. برای پاک کردن، همان عدد را دوباره بزنید.';

  @override
  String get g57Rule4 => 'عدد اول و آخر همیشه داده شده‌اند.';

  @override
  String get g57Tip1 =>
      'از عدد داده‌شده به بیرون پیش بروید — عدد بعدی فقط در همسایه‌هایش می‌تواند باشد.';

  @override
  String get g57Tip2 =>
      'وقتی دو عدد داده‌شده فاصلهٔ کمی دارند، خانه‌های بینشان را بشمارید: فاصله باید دقیقاً پر شود.';

  @override
  String get g57Tip3 =>
      'خانهٔ گوشه فقط سه همسایه دارد؛ پس زنجیر معمولاً باید از آن رد شود.';

  @override
  String get g57ChainDone => 'زنجیر تا آخر کامل است.';

  @override
  String get g57NumberTwice => 'عددی بیش از یک بار آمده است.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عدد به عدد بعدی نمی‌چسبند.',
      one: '$count عدد به عدد بعدی نمی‌چسبد.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'برای آن خانه عددی انتخاب کنید.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خانه مانده — بعدی $next است.',
      one: '$count خانه مانده — بعدی $next است.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'قبلاً گذاشته‌شده';

  @override
  String get g57NextNeeded => 'عدد بعدی لازم';

  @override
  String get g57NotTouchingNext => 'به عدد بعدی نمی‌چسبد';

  @override
  String get g58Objective =>
      'جدول را با عددهای 1 به بالا پر کنید تا هر عدد کنار عدد بعدی باشد.';

  @override
  String get g58Rule1 => 'کنار یعنی فقط افقی یا عمودی — مورب حساب نمی‌شود.';

  @override
  String get g58Tip1 =>
      'با فقط چهار جهت، خانهٔ گوشه دو همسایه دارد — زنجیر باید آنجا بپیچد.';

  @override
  String get g58Tip2 =>
      'دو عدد داده‌شده با اختلاف دو، دقیقاً یک خانه بینشان دارند که باید به هر دو بچسبد.';

  @override
  String get g58Tip3 =>
      'این همان هیداتو بدون مورب است و هر قدم را بسیار قطعی‌تر می‌کند.';

  @override
  String get g59Objective =>
      'جدول را طوری پر کنید که هر ردیف و ستون هر رقم را یک بار داشته باشد و هر قفس به هدفش برسد.';

  @override
  String get g59Rule1 => 'خانه‌ای را لمس کنید، سپس رقمی را بزنید.';

  @override
  String get g59Rule2 =>
      'قفس گروهی است با دور پررنگ؛ برچسبش اول عملگر را می‌گوید، مثل +12 یا ×24.';

  @override
  String get g59Rule3 => 'در تفریق و تقسیم ترتیب عددها فرقی ندارد.';

  @override
  String get g59Rule4 => 'قفسی که فقط یک عدد دارد، همان رقم را می‌گیرد.';

  @override
  String get g59Tip1 =>
      'قفس دوخانه‌ای با حاصل‌ضرب بزرگ معمولاً فقط یک جفت ممکن دارد.';

  @override
  String get g59Tip2 =>
      'از جایی شروع کنید که قفس با ردیف تقریباً پر برخورد می‌کند — قفس رقم را محدود و ردیف بقیه را رد می‌کند.';

  @override
  String get g59Tip3 =>
      'کالکودوکو همان قفس‌های ریاضی است که عملگر اول نوشته می‌شود.';

  @override
  String get g60Objective =>
      'هر ناحیه را با 1 تا اندازه‌اش پر کنید تا هیچ دو خانهٔ چسبیده‌ای عدد یکسان نداشته باشند.';

  @override
  String get g60Rule1 => 'ناحیهٔ سه‌خانه‌ای 1، 2 و 3 را دقیقاً یک بار دارد.';

  @override
  String get g60Rule2 =>
      'چسبیدن شامل مورب هم هست؛ پس هر عدد تا هشت همسایه دارد که نباید تکرار شود.';

  @override
  String get g60Rule4 => 'عددهای داده‌شده پررنگ‌اند و تغییر نمی‌کنند.';

  @override
  String get g60Tip1 =>
      'از کوچک‌ترین ناحیه‌ها شروع کنید. ناحیهٔ دوخانه‌ای فقط دو چیدمان دارد.';

  @override
  String get g60Tip2 =>
      'عدد 1، 1 را از هر هشت خانهٔ دورش رد می‌کند و اغلب ناحیهٔ مجاور را فوراً مشخص می‌کند.';

  @override
  String get g60Tip3 =>
      'وقتی ناحیهٔ بزرگ دور ناحیهٔ کوچک بپیچد، معمولاً کوچک‌تر زودتر حل می‌شود.';

  @override
  String get g60AllRegions => 'همهٔ ناحیه‌ها درست پر شده‌اند.';

  @override
  String get g60RepeatedInRegion => 'عددی درون یک ناحیه تکرار شده است.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جفت خانهٔ چسبیده عدد یکسان دارند.',
      one: '$count جفت خانهٔ چسبیده عدد یکسان دارند.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'آن ناحیه 1 تا $highest دارد — یکی را انتخاب کنید.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خانه مانده.',
      one: '$count خانه مانده.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'برای این ناحیه زیادی بزرگ است';

  @override
  String g60Region(Object region, Object size) {
    return 'ناحیهٔ $region با $size خانه';
  }

  @override
  String get g61Objective =>
      'کل جدول را به ناحیه‌هایی دور هر نقطه تقسیم کنید تا هر ناحیه پس از نیم‌دور چرخش دور نقطه‌اش همان‌طور بماند.';

  @override
  String get g61Rule1 =>
      'هر خانه دقیقاً مال یک ناحیه است و هر ناحیه دقیقاً یک نقطه دارد.';

  @override
  String get g61Rule2 => 'ناحیه باید با چرخش 180° دور نقطه‌اش تغییر نکند.';

  @override
  String get g61Rule3 =>
      'ناحیه باید به‌هم‌پیوسته باشد — خانه‌هایی که فقط از گوشه به هم می‌خورند وصل نیستند.';

  @override
  String get g61Rule4 =>
      'خانه را لمس کنید تا به نزدیک‌ترین کهکشانی که می‌تواند برسد. دوباره بزنید تا بین بقیه بچرخد و برای پاک کردن نگه دارید.';

  @override
  String get g61Tip1 =>
      'هر لمس خانه و قرینه‌اش را با هم می‌گیرد؛ پس همیشه یک جفت متقارن می‌گذارید.';

  @override
  String get g61Tip2 =>
      'از گوشه‌ها و لبه‌ها شروع کنید. خانهٔ نزدیک لبه فقط مال نقطه‌ای نزدیک همان لبه است؛ پس اغلب یک گزینه هست.';

  @override
  String get g61Tip3 =>
      'نقطه‌ای در وسط یک خانه می‌تواند فقط همان خانه را داشته باشد؛ نقطه روی ضلع یا گوشه دست‌کم دو یا چهار خانه دارد.';

  @override
  String get g61AllWhole => 'همهٔ کهکشان‌ها کامل و متقارن‌اند.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کهکشان به‌هم‌پیوسته نیستند.',
      one: '$count کهکشان به‌هم‌پیوسته نیست.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خانه در کهکشانشان قرینه ندارند.',
      one: '$count خانه در کهکشانش قرینه ندارد.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => 'همهٔ خانه‌ها گرفته شده — شکل‌ها را بررسی کنید.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خانه مانده. در حال پر کردن کهکشان $galaxy.',
      one: '$count خانه مانده. در حال پر کردن کهکشان $galaxy.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'پاک کردن تخصیص‌های من';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count کهکشان',
      one: '$size×$size · $count کهکشان',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return 'کهکشان $number';
  }

  @override
  String g61GalaxyCell(Object number) {
    return 'کهکشان $number';
  }

  @override
  String get g61Unclaimed => 'بی‌صاحب';

  @override
  String get g61Dot => 'نقطه';

  @override
  String g61OutOfReach(Object number) {
    return 'برای کهکشان $number دور از دسترس';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count گزینه',
      one: '$count گزینه',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'همهٔ خانه‌ها را روشن یا تیره کنید تا هر رنگ یک ناحیهٔ پیوسته باشد و هیچ مربع 2×2 یک‌رنگ نشود.';

  @override
  String get g62Rule1 => 'پیوسته یعنی ضلع‌به‌ضلع — تماس از گوشه حساب نمی‌شود.';

  @override
  String get g62Rule2 =>
      'هر خانه در پایان یکی از دو رنگ را دارد؛ هیچ‌کدام خالی نمی‌ماند.';

  @override
  String get g62Rule3 => 'خانه را لمس کنید تا بچرخد: خالی، روشن، تیره، خالی.';

  @override
  String get g62Rule4 => 'خانه‌های داده‌شده علامت دارند و تغییر نمی‌کنند.';

  @override
  String get g62Tip1 =>
      'دنبال خانه‌ای بگردید که یک رنگ در آن مربع 2×2 می‌سازد؛ آن‌وقت رنگ دیگر قطعی است.';

  @override
  String get g62Tip2 =>
      'هیچ رنگی نباید محصور شود. اگر رنگ کردن خانه‌ای ناحیه را دو تکه کند، باید رنگ دیگر باشد.';

  @override
  String get g62Tip3 =>
      'گوشه‌ها شروع خوبی‌اند: گوشه و دو همسایه‌اش اغلب همدیگر را مشخص می‌کنند.';

  @override
  String get g62AllWhole => 'هر دو ناحیه پیوسته‌اند و مربع 2×2 ندارند.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مربع 2×2 یک‌رنگ هستند.',
      one: '$count مربع 2×2 یک‌رنگ است.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'ناحیهٔ روشن چند تکه است.';

  @override
  String get g62DarkSplit => 'ناحیهٔ تیره چند تکه است.';

  @override
  String get g62BothSplit => 'هر دو ناحیه چند تکه‌اند.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خانه برای رنگ کردن مانده.',
      one: '$count خانه برای رنگ کردن مانده.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'پاک کردن رنگ‌های من';

  @override
  String get g62Light => 'روشن';

  @override
  String get g62Dark => 'تیره';

  @override
  String get g62InBlock => 'در مربع 2 در 2 یک‌رنگ';

  @override
  String get g63Objective =>
      'یک دست کامل دومینو رو چیده شده، اما مرزهایشان پیدا نیست. خانه‌های کنار هم را جفت کنید تا همهٔ دومینوها پیدا شوند.';

  @override
  String get g63Rule1 => 'هر دومینو دو خانهٔ هم‌ضلع را می‌پوشاند.';

  @override
  String get g63Rule2 =>
      'هر دومینوی دست دقیقاً یک بار می‌آید؛ پس هیچ دو جفتی نباید یکسان باشند.';

  @override
  String get g63Rule3 => 'هر خانه دقیقاً مال یک دومینو است.';

  @override
  String get g63Rule4 =>
      'خانه‌ای و سپس همسایه‌اش را بزنید تا جفت شوند؛ خانهٔ جفت‌شده را دو بار بزنید تا جدا شود.';

  @override
  String get g63Tip1 =>
      'از جفت‌عددی شروع کنید که فقط یک بار در جدول می‌آید — آن دومینو فقط یک جا دارد.';

  @override
  String get g63Tip2 =>
      'فهرست پایین نشان می‌دهد کدام دومینوها مانده‌اند. عددی که جای کمی دارد ارزش بررسی دارد.';

  @override
  String get g63Tip3 =>
      'خانهٔ گوشه فقط دو همسایه دارد؛ پس اغلب زود مشخص می‌شود.';

  @override
  String get g63AllFound => 'همهٔ دومینوها پیدا شدند.';

  @override
  String g63UsedTwice(Object dominoes) {
    return '$dominoes را بیش از یک بار استفاده کرده‌اید.';
  }

  @override
  String get g63TapNeighbour => 'حالا خانهٔ کناری را بزنید.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دومینو هنوز مانده.',
      one: '$count دومینو هنوز مانده.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'پاک کردن جفت‌های من';

  @override
  String g63Set(Object range) {
    return 'دست $range';
  }

  @override
  String get g63RevealDomino => 'آشکار کردن دومینو';

  @override
  String g63Domino(Object low, Object high) {
    return 'دومینو $low $high';
  }

  @override
  String get g63ToFind => 'هنوز پیدانشده';

  @override
  String get g63Found => 'پیداشده';

  @override
  String get g63Paired => 'جفت‌شده';

  @override
  String get g63Unpaired => 'جفت‌نشده';

  @override
  String get g63Duplicate => 'دومینوی تکراری';

  @override
  String get g64Objective =>
      'یک حلقهٔ بسته از میان دایره‌ها بکشید. حلقه بین خانه‌های همسایه می‌رود، خودش را قطع نمی‌کند و لازم نیست از همهٔ خانه‌ها بگذرد.';

  @override
  String get g64Rule1 =>
      'دایرهٔ سفید: حلقه مستقیم رد می‌شود و باید در دست‌کم یکی از خانه‌های دو طرف بپیچد.';

  @override
  String get g64Rule2 =>
      'دایرهٔ سیاه: حلقه روی دایره می‌پیچد و باید از خانه‌های دو طرف مستقیم بگذرد.';

  @override
  String get g64Rule3 =>
      'بین دو خانهٔ همسایه را لمس کنید تا آن تکه کشیده یا پاک شود.';

  @override
  String get g64Rule4 => 'همهٔ دایره‌ها باید روی حلقه باشند.';

  @override
  String get g64Tip1 =>
      'دایرهٔ سیاه روی لبهٔ جدول فقط یک راه پیچیدن دارد؛ از آنجا شروع کنید.';

  @override
  String get g64Tip2 =>
      'دو دایرهٔ سفید کنار هم هر دو مستقیم‌اند؛ پس حلقه از هر دو راست می‌گذرد و بلافاصله بعدشان می‌پیچد.';

  @override
  String get g64Tip3 =>
      'دایرهٔ سیاه در هر طرف دو خانهٔ مستقیم می‌خواهد؛ پس در جهت حرکت کنار مرز نمی‌آید.';

  @override
  String get g64AllDone => 'یک حلقه و همهٔ دایره‌ها رعایت شد.';

  @override
  String get g64TapBetween => 'برای کشیدن تکه، بین دو خانه را لمس کنید.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خانه بیش از دو تکه دارند.',
      one: '$count خانه بیش از دو تکه دارد.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سر آزاد — حلقه باید بسته شود.',
      one: '$count سر آزاد — حلقه باید بسته شود.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دایره رعایت نشده‌اند.',
      one: '$count دایره رعایت نشده است.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تکه کشیده شد.',
      one: '$count تکه کشیده شد.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'پاک کردن حلقهٔ من';

  @override
  String get g64Circles => 'دایره‌ها';

  @override
  String get g64RevealSegment => 'آشکار کردن تکه';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'تکه بین ردیف $row1 ستون $col1 و ردیف $row2 ستون $col2';
  }

  @override
  String get g64Drawn => 'کشیده‌شده';

  @override
  String get g65Objective =>
      'خانه‌هایی را سایه بزنید تا هر گوشهٔ عددی دقیقاً همان تعداد خانهٔ سایه‌دار دورش باشد و خانه‌های بی‌سایه به هم وصل بمانند.';

  @override
  String get g65Rule1 =>
      'عدد روی گوشه است، نه داخل خانه، و خانه‌های دور آن گوشه را می‌شمارد — چهار تا داخل جدول، دو تا روی لبه و یکی در گوشهٔ جدول.';

  @override
  String get g65Rule2 =>
      'خانه‌های بی‌سایه جویبار را می‌سازند که باید یک تکه باشد: ضلع‌به‌ضلع، نه فقط از گوشه.';

  @override
  String get g65Rule3 =>
      'خانه را لمس کنید تا بچرخد: خالی، سایه‌دار، باز، خالی.';

  @override
  String get g65Rule4 =>
      'علامت «باز» یادداشت خودتان است و جویبار با همین‌ها سنجیده می‌شود.';

  @override
  String get g65Tip1 =>
      'عدد 0 همهٔ خانه‌های دورش را یک‌جا مشخص می‌کند و 4 هم همین‌طور.';

  @override
  String get g65Tip2 =>
      'گوشهٔ جدول فقط به یک خانه می‌چسبد؛ پس عددش مستقیماً جواب آن خانه است.';

  @override
  String get g65Tip3 =>
      'مراقب قطر سایه‌دار باشید: دو خانه که فقط از گوشه به هم می‌خورند جویبار را وصل نمی‌کنند؛ پس قطر آن را دو تکه می‌کند.';

  @override
  String get g65AllDone => 'همهٔ گوشه‌ها جور و جویبار یک‌پارچه است.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count گوشه دیگر برآورده نمی‌شوند.',
      one: '$count گوشه دیگر برآورده نمی‌شود.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'جویبار چند تکه است.';

  @override
  String get g65AllDecided => 'همهٔ خانه‌ها مشخص‌اند — گوشه‌ها را بررسی کنید.';

  @override
  String get g65ClearShading => 'پاک کردن سایه‌های من';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'گوشهٔ $row، $col: $value';
  }

  @override
  String get g65CannotSatisfy => 'برآورده‌نشدنی';

  @override
  String get g65Clear => 'باز';

  @override
  String get g65BesideBroken => 'کنار گوشه‌ای برآورده‌نشدنی';

  @override
  String get commonTurn => 'چرخاندن';

  @override
  String get commonFlip => 'برگرداندن';

  @override
  String get commonPickPieceFirst => 'اول قطعه‌ای را انتخاب کنید.';

  @override
  String get commonPieceNoFit => 'آن قطعه اینجا جا نمی‌شود.';

  @override
  String commonPiece(Object name) {
    return 'قطعهٔ $name';
  }

  @override
  String get commonInTray => 'در سینی';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'روی صفحه در ردیف $row ستون $col';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'چرخش $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return '$placed از $total قطعه چیده شد.';
  }

  @override
  String get g66Objective =>
      'دور هر عدد مستطیلی به همان اندازه سایه بزنید و آب بی‌سایه یک تکه بماند.';

  @override
  String get g66Rule1 =>
      'هر بلوک سایه‌دار مستطیلی است با دقیقاً یک عدد و مساحتش برابر آن عدد.';

  @override
  String get g66Rule2 =>
      'دو مستطیل سایه‌دار هرگز به هم نمی‌چسبند، حتی از گوشه.';

  @override
  String get g66Rule3 =>
      'همهٔ خانه‌های بی‌سایه باید ضلع‌به‌ضلع به هم وصل باشند.';

  @override
  String get g66Rule4 => 'هیچ مربع 2×2 نباید کاملاً بی‌سایه باشد.';

  @override
  String get g66Rule5 => 'خانه را لمس کنید تا بچرخد: خالی، آب، سایه‌دار، خالی.';

  @override
  String get g66Tip1 => 'عدد 1 خودش مستطیل است؛ پس همهٔ خانه‌های دورش آب‌اند.';

  @override
  String get g66Tip2 =>
      'قانون «نه 2×2» کار اصلی را می‌کند: هر 2×2 آب یعنی مستطیلی باید به آن برسد.';

  @override
  String get g66Tip3 =>
      'عدد نزدیک لبه شکل‌های کمتری دارد — 6 یک خانه دورتر از کناره فقط می‌تواند 2×3 باشد.';

  @override
  String get g66AllDone => 'همهٔ مستطیل‌ها جا شدند و آب یک‌پارچه است.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مربع 2×2 تماماً آب هستند.',
      one: '$count مربع 2×2 تماماً آب است.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'یک بلوک سایه‌دار مستطیل نیست.';

  @override
  String get g66WrongNumber => 'یک بلوک سایه‌دار با عددش جور نیست.';

  @override
  String get g66CornerTouch => 'دو بلوک سایه‌دار از گوشه به هم می‌خورند.';

  @override
  String get g66WaterSplit => 'آب چند تکه است.';

  @override
  String get g66AllDecided =>
      'همهٔ خانه‌ها مشخص‌اند — مستطیل‌ها را بررسی کنید.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خانه هنوز تعیین نشده.',
      one: '$count خانه هنوز تعیین نشده.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'آب';

  @override
  String get g67Objective =>
      'مثلث‌های سیاه را در خانه‌های سفید بگذارید تا هر ناحیهٔ سفید باقی‌مانده مستطیل باشد — راست یا 45° چرخیده.';

  @override
  String get g67Rule1 =>
      'مثلث نیمی از خانه را از گوشه تا گوشه پر می‌کند. هر خانه حداکثر یکی.';

  @override
  String get g67Rule2 =>
      'عدد روی دیوار سیاه، مثلث‌های خانه‌های کناری‌اش را می‌شمارد.';

  @override
  String get g67Rule3 =>
      'نزدیک گوشهٔ خانه بزنید تا مثلث آنجا بیاید؛ دوباره همان گوشه را بزنید تا برداشته شود.';

  @override
  String get g67Rule4 =>
      'وسط خانه را بزنید تا نقطه بخورد؛ یادداشتی که مثلثی آنجا نیست.';

  @override
  String get g67Tip1 => 'عدد 0 یعنی همهٔ خانه‌های کنارش کاملاً سفید می‌مانند.';

  @override
  String get g67Tip2 =>
      'مستطیل چرخیده دورتادور از مثلث ساخته می‌شود — کوچک‌ترین لوزی چهار تا دارد.';

  @override
  String get g67Tip3 =>
      'گوشهٔ سفید هرگز تیز نمی‌شود: اگر ناحیه‌ای به گوِهٔ 45° ختم شود، چیزی در اطراف اشتباه است.';

  @override
  String get g67AllDone => 'همهٔ ناحیه‌های سفید مستطیل‌اند.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عدد دیگر برآورده نمی‌شوند.',
      one: '$count عدد دیگر برآورده نمی‌شود.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle => 'ناحیه‌ای سفید دیگر نمی‌تواند مستطیل شود.';

  @override
  String get g67TapCorner => 'برای گذاشتن مثلث، گوشهٔ خانه را بزنید.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مثلث گذاشته شد.',
      one: '$count مثلث گذاشته شد.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'پاک کردن مثلث‌های من';

  @override
  String get g67Triangles => 'مثلث‌ها';

  @override
  String g67WallNumbered(Object number) {
    return 'دیوار با عدد $number';
  }

  @override
  String get g67CannotMeet => 'برآورده‌نشدنی';

  @override
  String get commonSatisfied => 'برآورده';

  @override
  String get g67TriNE => 'مثلث در گوشهٔ شمال شرقی';

  @override
  String get g67TriSE => 'مثلث در گوشهٔ جنوب شرقی';

  @override
  String get g67TriSW => 'مثلث در گوشهٔ جنوب غربی';

  @override
  String get g67TriNW => 'مثلث در گوشهٔ شمال غربی';

  @override
  String get g67Dotted => 'نقطه‌دار';

  @override
  String get g67BreaksRectangle => 'مستطیل را خراب می‌کند';

  @override
  String get g68Objective =>
      'قطعه‌ها را در صفحه جا دهید و تا می‌توانید خط پاک کنید.';

  @override
  String get g68Rule1 =>
      'قطعه‌ای را از سینی روی صفحه بکشید. یا قطعه را بزنید، سپس جای وسط آن را.';

  @override
  String get g68Rule2 =>
      'ردیف یا ستونی که همهٔ خانه‌هایش پر شود فوراً پاک می‌شود.';

  @override
  String get g68Rule3 =>
      'قطعه‌ها نمی‌چرخند. وقتی هر سه گذاشته شوند، سه تای تازه می‌آیند.';

  @override
  String get g68Rule4 =>
      'وقتی هیچ‌کدام از قطعه‌های مانده جا نشود، بازی تمام است.';

  @override
  String get g68Rule5 =>
      'هر خانهٔ گذاشته‌شده 1 امتیاز دارد. هر خط 10 امتیاز و پاک کردن چند خط با هم بیشتر: 30 برای دو خط و 60 برای سه خط.';

  @override
  String get g68Tip1 =>
      'برای مربع بزرگ 3×3 و خط پنج‌تایی جا نگه دارید — بیشترین فضا را می‌خواهند.';

  @override
  String get g68Tip2 => 'پاک کردن یک ردیف و یک ستون با هم دو خط حساب می‌شود.';

  @override
  String get g68NoRoom => 'برای هیچ قطعه‌ای جا نمانده.';

  @override
  String get g68TapMiddle => 'جای وسط قطعه را بزنید.';

  @override
  String get g68DragHint =>
      'قطعه را روی صفحه بکشید، یا آن و سپس خانه‌ای را بزنید.';

  @override
  String get g68Lines => 'خط‌ها';

  @override
  String get g68NoRoomBanner => 'جا نمانده';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'امتیاز نهایی: $score · $count خط',
      one: 'امتیاز نهایی: $score · $count خط',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'پرشده';

  @override
  String g68PieceOf(Object number) {
    return 'قطعهٔ $number از 3';
  }

  @override
  String get g68Placed => 'گذاشته‌شده';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خانه',
      one: '$count خانه',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return 'عرض $width، ارتفاع $height';
  }

  @override
  String get g68FitsNowhere => 'هیچ‌جا جا نمی‌شود';

  @override
  String get g69Objective =>
      'سایه‌نمای تیره را دقیقاً با هر هفت قطعه پر کنید: دو مثلث بزرگ، یک مثلث متوسط، دو مثلث کوچک، یک مربع و یک متوازی‌الاضلاع.';

  @override
  String get g69Rule1 =>
      'قطعه را از سینی روی صفحه بکشید، یا آن و سپس صفحه را لمس کنید.';

  @override
  String get g69Rule2 =>
      'قطعهٔ روی صفحه را بکشید تا جابه‌جا شود. برای انتخاب لمسش کنید.';

  @override
  String get g69Rule3 =>
      'با دکمه‌های زیر صفحه، قطعهٔ انتخابی را ربع دور بچرخانید، برگردانید یا به سینی پس بفرستید.';

  @override
  String get g69Rule4 =>
      'قطعه‌ها نباید روی هم بیفتند یا بیرون بزنند. هر چیدمانی که شکل را پر کند قبول است.';

  @override
  String get g69Tip1 =>
      'اول دو مثلث بزرگ را بگذارید — بیشتر شکل را مشخص می‌کنند.';

  @override
  String get g69Tip2 => 'فقط متوازی‌الاضلاع با برگرداندن تغییر می‌کند.';

  @override
  String get g69Tip3 =>
      'شکل 45° نسبت به تصویر معمول چرخیده است؛ پس مربع کلاسیک روی گوشه‌اش می‌ایستد.';

  @override
  String get g69Filled => 'سایه‌نما پر شد.';

  @override
  String get g69Overlap => 'دو قطعه روی هم افتاده‌اند.';

  @override
  String get g69Spill => 'قطعه‌ای از شکل بیرون زده است.';

  @override
  String get g69DragHint => 'قطعه‌ای را روی سایه‌نما بکشید.';

  @override
  String get g69BackToTray => 'برگشت به سینی';

  @override
  String g69Board(Object name, Object covered) {
    return 'صفحه، سایه‌نمای $name، $covered از 32 بخش پوشیده';
  }

  @override
  String get g69PieceLarge => 'مثلث بزرگ';

  @override
  String get g69PieceMedium => 'مثلث متوسط';

  @override
  String get g69PieceSmall => 'مثلث کوچک';

  @override
  String get g69PieceSquare => 'مربع';

  @override
  String get g69PieceParallelogram => 'متوازی‌الاضلاع';

  @override
  String get g69Square => 'مربع';

  @override
  String get g69Rectangle => 'مستطیل';

  @override
  String get g69Triangle => 'مثلث';

  @override
  String get g69Parallelogram => 'متوازی‌الاضلاع';

  @override
  String get g69Trapezoid => 'ذوزنقه';

  @override
  String get g69House => 'خانه';

  @override
  String get g69Arrow => 'پیکان';

  @override
  String get g69Hexagon => 'شش‌ضلعی';

  @override
  String get g69Sailboat => 'قایق بادبانی';

  @override
  String get g69Tent => 'چادر';

  @override
  String get g69Steps => 'پله‌ها';

  @override
  String get g69Bridge => 'پل';

  @override
  String get g69LetterT => 'حرف T';

  @override
  String get g69Boot => 'چکمه';

  @override
  String get g69Rocket => 'موشک';

  @override
  String get g69Hourglass => 'ساعت شنی';

  @override
  String get g69Lamp => 'چراغ';

  @override
  String get g69Chevron => 'جناغی';

  @override
  String get g69Signpost => 'تابلوی راهنما';

  @override
  String get g69Turtle => 'لاک‌پشت';

  @override
  String get g70Objective =>
      'هر دوازده پنتومینو را بدون فاصله و بدون هم‌پوشانی در مستطیل جا دهید.';

  @override
  String get g70Rule1 =>
      'قطعه‌ای از سینی بردارید. با دکمه‌ها بچرخانید یا برگردانید، سپس روی صفحه بکشید یا جای وسطش را بزنید.';

  @override
  String get g70Rule2 => 'قطعهٔ روی صفحه را بزنید تا دوباره برداشته شود.';

  @override
  String get g70Rule3 => 'هر صفحه دقیقاً 60 خانه دارد — دوازده قطعهٔ پنج‌تایی.';

  @override
  String get g70Rule4 =>
      'زمان با اولین قطعه شروع می‌شود. بهترین زمان هر صفحه نگه داشته می‌شود.';

  @override
  String get g70Tip1 =>
      'اول گوشه‌ها و لبه‌ها را پر کنید؛ X و U آنجا دردسر دارند.';

  @override
  String get g70Tip2 =>
      'فضای بسته‌ای که مضرب پنج خانه نباشد هرگز پر نمی‌شود — راهنمایی می‌گوید کِی قطعه‌هایتان تمام‌شدنی نیستند.';

  @override
  String get g70Tip3 => '3×20 فقط دو جواب دارد. 6×10 دارای 2,339 جواب است.';

  @override
  String get g70NoAnswer =>
      'این قطعه‌ها نمی‌توانند همگی بمانند — هیچ جوابی آن‌ها را نگه نمی‌دارد.';

  @override
  String get commonHintTimeout =>
      'راهنمایی به‌موقع پیدا نشد. دوباره امتحان کنید.';

  @override
  String get g70AllFit => 'هر دوازده قطعه جا شدند.';

  @override
  String get g70TurnHint =>
      'بچرخانید یا برگردانید، سپس بکشید یا مقصد را بزنید.';

  @override
  String commonLevelNumber(Object number) {
    return 'مرحلهٔ $number';
  }

  @override
  String get commonLevelPrevious => 'مرحلهٔ قبلی';

  @override
  String get commonLevelNext => 'مرحلهٔ بعدی';

  @override
  String get commonRestartDeal => 'شروع دوبارهٔ این دست';

  @override
  String get commonPar => 'پار';

  @override
  String commonParIs(Object par) {
    return 'پار برابر $par است.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'حل بی‌نقص — پار برابر $par است.';
  }

  @override
  String get commonColorTeal => 'سبزآبی';

  @override
  String get commonColorIndigo => 'نیلی';

  @override
  String get commonColorBrown => 'قهوه‌ای';

  @override
  String get commonColorSilver => 'نقره‌ای';

  @override
  String get g71Objective => 'آن‌قدر بریزید که هر لوله فقط یک رنگ داشته باشد.';

  @override
  String get g71Rule1 =>
      'لوله‌ای و سپس مقصد را بزنید. رنگ بالایی تا جایی که جا شود ریخته می‌شود.';

  @override
  String get g71Rule2 => 'می‌توانید روی همان رنگ یا در لولهٔ خالی بریزید.';

  @override
  String get g71Rule3 => 'واگرد حرکت را برمی‌گرداند. هر دستی حل‌شدنی است.';

  @override
  String get g71Tip1 => 'تا می‌توانید یک لولهٔ اضافه را خالی نگه دارید.';

  @override
  String get g71Tip2 => 'اگر گیر کردید، راهنمایی می‌گوید آیا هنوز حل‌شدنی است.';

  @override
  String get g71BallNoFit => 'آن توپ نمی‌تواند آنجا برود.';

  @override
  String get g71PourNoFit => 'آنجا نمی‌شود ریخت.';

  @override
  String get g71DeadEnd => 'این وضعیت حل‌شدنی نیست — چند حرکت واگرد کنید.';

  @override
  String get g71AllSorted => 'همهٔ لوله‌ها مرتب شدند.';

  @override
  String get g71NoMoves => 'حرکتی نمانده — واگرد کنید یا از نو.';

  @override
  String get g71TapBallTarget => 'حالا مقصد توپ بالایی را بزنید.';

  @override
  String get g71TapPourTarget => 'حالا مقصد ریختن را بزنید.';

  @override
  String get g71TapTube => 'لوله‌ای و سپس لولهٔ مقصد رنگ بالایی را بزنید.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'با $count حرکت مرتب شد',
      one: 'با $count حرکت مرتب شد',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return 'لولهٔ $number از $count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'از پایین به بالا: $colours';
  }

  @override
  String get g71Complete => 'کامل';

  @override
  String get g72Objective =>
      'مرحله به مرحله، آن‌قدر بریزید که هر لوله یک‌رنگ شود.';

  @override
  String get g72Rule3 =>
      'هر مرحله معمایی ثابت است — اول شش رنگ و در پایان دوازده رنگ. همه حل‌شدنی‌اند.';

  @override
  String get g72Tip1 =>
      'زود یک لوله را با یک رنگ پر کنید: برای بقیه جا باز می‌شود.';

  @override
  String get g72Tip2 => 'با راهنمایی ببینید وضعیت هنوز حل‌شدنی است یا نه.';

  @override
  String get g73Objective => 'توپ‌ها را جابه‌جا کنید تا هر لوله یک‌رنگ شود.';

  @override
  String get g73Rule1 =>
      'لوله‌ای و سپس مقصد توپ بالایی‌اش را بزنید. هر بار یک توپ.';

  @override
  String get g73Rule2 => 'توپ روی توپ هم‌رنگ یا در لولهٔ خالی می‌رود.';

  @override
  String get g73Tip1 =>
      'جابه‌جا کردن تک‌تک توپ‌ها حرکت بیشتری می‌خواهد — پیش از پر کردن لولهٔ اضافه، ترتیب را برنامه‌ریزی کنید.';

  @override
  String get g74Objective => 'آن‌قدر بپرید تا یک مهره بماند — در سوراخ وسط.';

  @override
  String get g74Rule1 =>
      'مهره‌ای و سپس سوراخ خالی دو قدم آن‌طرف‌تر (بالا، پایین، چپ یا راست) را بزنید. مهرهٔ زیر پرش برداشته می‌شود.';

  @override
  String get g74Rule2 =>
      'وقتی پرشی نماند بازی تمام است. یک مهره در وسط پایانی بی‌نقص است و مهرهٔ کمتر بهتر.';

  @override
  String get g74Rule3 => 'واگرد پرش را برمی‌گرداند.';

  @override
  String get g74Tip1 => 'بازوهای صلیب را پیش از وسط خالی کنید.';

  @override
  String get g74Tip2 =>
      'مهره‌های جامانده در گوشهٔ بازو دیگر دسترس‌پذیر نیستند.';

  @override
  String get g74NoJump => 'آن مهره پرشی ندارد.';

  @override
  String get g74BadJump => 'مهره از روی یک همسایه به سوراخ خالی می‌پرد.';

  @override
  String get g74DeadEnd => 'این وضعیت تمام‌شدنی نیست — چند پرش واگرد کنید.';

  @override
  String get g74HintTimeout =>
      'از اینجا راهنمایی به‌موقع پیدا نشد. واگرد کنید و دوباره امتحان کنید.';

  @override
  String get g74Solved => 'یک مهره ماند، در سوراخ پایان.';

  @override
  String get g74NotOnFinish => 'یک مهره ماند — اما نه در سوراخ پایان.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'پرشی نمانده. $count مهره باقی است.',
      one: 'پرشی نمانده. $count مهره باقی است.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'سوراخ برجسته را بزنید تا آنجا بپرد.';

  @override
  String get g74TapPeg => 'مهره‌ای و سپس سوراخ مقصدش را بزنید.';

  @override
  String get g74Pegs => 'مهره‌ها';

  @override
  String get g74Jumps => 'پرش‌ها';

  @override
  String g74LeftCount(Object count) {
    return '$count مانده';
  }

  @override
  String get g74SolvedBang => 'حل شد!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهره مانده',
      one: '$count مهره مانده',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'آخرین مهره در سوراخ پایان است.';

  @override
  String get g74UndoTryAnother => 'واگرد کنید و راه دیگری امتحان کنید.';

  @override
  String get g74NextPattern => 'الگوی بعدی';

  @override
  String get g74PatternPrevious => 'الگوی قبلی';

  @override
  String get g74PatternNext => 'الگوی بعدی';

  @override
  String get g74Peg => 'مهره';

  @override
  String get g74FinishHole => 'سوراخ پایان';

  @override
  String get g74CanLand => 'می‌توان اینجا فرود آمد';

  @override
  String get g75Objective => 'هر الگو را تا یک مهره در وسط لوزی خالی کنید.';

  @override
  String get g75Rule2 =>
      'هر مرحله با الگویی متفاوت شروع می‌شود. آخرین مهره باید در سوراخ حلقه‌دار وسط بایستد.';

  @override
  String get g75Rule3 => 'واگرد پرش را برمی‌گرداند. همهٔ الگوها حل‌شدنی‌اند.';

  @override
  String get g75Tip1 =>
      'از بیرون به درون بازی کنید: مهره‌های دور از مرکز بیشترین کمک را برای برگشت می‌خواهند.';

  @override
  String get g75Tip2 =>
      'راهنمایی همچنین می‌گوید کِی وضعیت دیگر تمام‌شدنی نیست.';

  @override
  String get g75Cross => 'صلیب';

  @override
  String get g75LowCross => 'صلیب پایین';

  @override
  String get g75LongCross => 'صلیب بلند';

  @override
  String get g75Plus => 'پلاس';

  @override
  String get g75Tee => 'تی';

  @override
  String get g75Arrow => 'پیکان';

  @override
  String get g75Fountain => 'فواره';

  @override
  String get g75Ring => 'حلقه';

  @override
  String get g75Pyramid => 'هرم';

  @override
  String get g75Hourglass => 'ساعت شنی';

  @override
  String get g75Window => 'پنجره';

  @override
  String get g75Diamond => 'لوزی';

  @override
  String get g75Square => 'مربع';

  @override
  String get g76Objective =>
      'بقیهٔ ماشین‌ها را کنار بزنید تا ماشین قرمز از خروجی سمت راست بیرون برود.';

  @override
  String get g76Rule1 => 'ماشین‌ها فقط جلو و عقب در مسیر خودشان می‌روند.';

  @override
  String get g76Rule2 =>
      'ماشین را بکشید، یا آن و سپس خانه‌ای در مسیرش را بزنید.';

  @override
  String get g76Rule3 =>
      'هر لغزش، هرچقدر دور، یک حرکت است. پار کمترین حرکت لازم مرحله است.';

  @override
  String get g76Tip1 =>
      'از آخر فکر کنید: چه چیزی باید پیش از ماشین سد راه قرمز حرکت کند؟';

  @override
  String get g76Tip2 =>
      'راهنمایی همیشه اولین حرکت کوتاه‌ترین راه‌حل را می‌دهد.';

  @override
  String get g76CarBlocked =>
      'جلوی آن ماشین بسته است. عقب ببرید یا راه را باز کنید.';

  @override
  String get g76BlockNoSlide => 'آن بلوک نمی‌تواند آنجا بلغزد.';

  @override
  String get g76WayOut => 'راه خروج باز است!';

  @override
  String get g76LotEmpty => 'پارکینگ خالی شد!';

  @override
  String get g76DragCar =>
      'ماشین را در مسیرش بکشید، یا آن و سپس خانه‌ای را بزنید.';

  @override
  String get g76DragBlock =>
      'بلوک را در مسیرش بکشید، یا آن و سپس خانه‌ای را بزنید.';

  @override
  String get g76TapLane => 'خانه‌ای در مسیرش را بزنید تا آنجا برود.';

  @override
  String g76TapCar(Object count) {
    return 'ماشین را بزنید تا جلو برود، یا بکشید. $count مانده.';
  }

  @override
  String get g76FacingRight => 'رو به راست';

  @override
  String get g76FacingLeft => 'رو به چپ';

  @override
  String get g76FacingDown => 'رو به پایین';

  @override
  String get g76FacingUp => 'رو به بالا';

  @override
  String get g76LyingAcross => 'افقی';

  @override
  String get g76StandingUp => 'عمودی';

  @override
  String g76Target(Object letter) {
    return 'هدف $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'خودروی $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'از ردیف $row1 ستون $col1 تا ردیف $row2 ستون $col2';
  }

  @override
  String get g77Objective =>
      'بلوک‌های چوبی را بلغزانید تا بلوک قرمز از شکاف سمت راست بیرون برود.';

  @override
  String get g77Rule1 =>
      'بلوک‌های دراز چپ و راست و بلوک‌های بلند بالا و پایین می‌لغزند.';

  @override
  String get g77Rule2 =>
      'بلوک را بکشید، یا آن و سپس خانه‌ای در مسیرش را بزنید.';

  @override
  String get g77Rule3 =>
      'هر لغزش، هرچقدر دور، یک حرکت است. پار کمترین حرکت لازم مرحله است.';

  @override
  String get g77Tip1 =>
      'بلوک سر راه قرمز را پیدا کنید، سپس بپرسید چه چیزی جلوی آن است.';

  @override
  String get g77Tip2 => 'سی مرحله، از دو حرکت تا بیست‌وپنج حرکت.';

  @override
  String get g78Objective => 'همهٔ ماشین‌ها را از پارکینگ بیرون ببرید.';

  @override
  String get g78Rule1 =>
      'ماشین وقتی راهش تا لبه خالی باشد، رو به جلو — سمت چراغ‌هایش — بیرون می‌رود.';

  @override
  String get g78Rule2 =>
      'ماشین را بزنید تا هرقدر می‌تواند جلو برود و اگر راه باز است بیرون برود. برای عقب بردن یا جابه‌جایی در مسیر آن را بکشید.';

  @override
  String get g78Rule3 =>
      'هر راندن یا لغزش یک حرکت است. پار کمترین حرکت لازم مرحله است.';

  @override
  String get g78Tip1 =>
      'ماشینی که جلویش بسته است شاید باید عقب برود تا ماشین عبوری رد شود.';

  @override
  String get g78Tip2 => 'ماشین‌های رو به مسیر خالی همیشه می‌توانند اول بروند.';

  @override
  String get g79Objective =>
      'قطعه‌ها را بگذارید و بچرخانید تا هر دو لبهٔ چسبیده جور شوند و لبه‌های صاف دورتادور باشند.';

  @override
  String get g79Rule1 => 'قطعه را بزنید تا یک ربع دور در جهت ساعت بچرخد.';

  @override
  String get g79Rule2 =>
      'قطعه‌ای را روی دیگری بکشید تا جایشان عوض شود — یا یکی را نگه دارید و مقصد را بزنید.';

  @override
  String get g79Rule3 => 'لبه‌ها وقتی جورند که رنگ و نشانهٔ یکسان داشته باشند.';

  @override
  String get g79Tip1 => 'قطعه با دو لبهٔ صاف گوشه است و با یک لبهٔ صاف کناره.';

  @override
  String get g79Tip2 => 'اول حاشیه را بسازید، سپس به داخل بروید.';

  @override
  String get g79RedCircle => 'دایرهٔ قرمز';

  @override
  String get g79BlueTriangle => 'مثلث آبی';

  @override
  String get g79YellowSquare => 'مربع زرد';

  @override
  String get g79GreenDiamond => 'لوزی سبز';

  @override
  String get g79Flat => 'صاف';

  @override
  String get g79AllMatch => 'همهٔ لبه‌ها جورند.';

  @override
  String get g79TapWhere => 'جای این قطعه را بزنید.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لبه جور نیستند.',
      one: '$count لبه جور نیست.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لبهٔ نقش‌دار روی حاشیه هستند.',
      one: '$count لبهٔ نقش‌دار روی حاشیه است.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'بزنید تا بچرخد، بکشید تا عوض شود.';

  @override
  String get g79HideMismatches => 'پنهان کردن ناجورها';

  @override
  String get g79ShowMismatches => 'نمایش ناجورها';

  @override
  String get g79PlacePiece => 'گذاشتن یک قطعه';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'قطعه با شمال $north، شرق $east، جنوب $south، غرب $west';
  }

  @override
  String get g79PickedUp => 'برداشته‌شده';

  @override
  String get g80Objective =>
      'آینه‌ها را طوری بگذارید که لیزر از همهٔ هدف‌ها بگذرد.';

  @override
  String get g80Rule1 =>
      'خانهٔ خالی را بزنید تا آینه بگذارید؛ دوباره تا بچرخد و بار سوم تا برداشته شود.';

  @override
  String get g80Rule2 =>
      'هر مرحله دقیقاً به اندازهٔ نیاز آینه می‌دهد — نه بیشتر.';

  @override
  String get g80Rule3 =>
      'دیوارها پرتو را متوقف می‌کنند. آینه‌های خاکستری ثابت‌اند. پرتو از هدف‌ها می‌گذرد.';

  @override
  String get g80Tip1 => 'پرتو را از آخرین هدف به عقب دنبال کنید.';

  @override
  String get g80Tip2 => 'آینهٔ ثابت می‌تواند یک آینهٔ شما را صرفه‌جویی کند.';

  @override
  String get g80NoMirrors =>
      'آینه‌ای نمانده — یکی از گذاشته‌ها را جابه‌جا کنید.';

  @override
  String get g80AllLit => 'همهٔ هدف‌ها روشن شدند.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: '$lit از $all هدف روشن شدند.',
      one: '$lit از $all هدف روشن شد.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'آینه‌ها';

  @override
  String get g80Lit => 'روشن';

  @override
  String get g80Target => 'هدف';

  @override
  String get g80TargetLit => 'روشن';

  @override
  String get g80YourMirror => 'آینهٔ شما';

  @override
  String get g80FixedMirror => 'آینهٔ ثابت';

  @override
  String get commonRestartPuzzle => 'شروع دوبارهٔ این معما';

  @override
  String commonRowNumber(Object number) {
    return 'ردیف $number';
  }

  @override
  String get commonColorAmber => 'کهربایی';

  @override
  String get g81Objective =>
      'آینه‌های پنهان در جعبه را با کمترین لیزر پیدا کنید.';

  @override
  String get g81Rule1 =>
      'درگاه لبه را بزنید تا لیزر شلیک شود. محل ورود و خروج با یک عدد علامت می‌خورند.';

  @override
  String get g81Rule2 => 'خانه را بزنید تا آینه علامت بخورد: / سپس \\ سپس هیچ.';

  @override
  String get g81Rule3 =>
      'وقتی فکر می‌کنید پیدا کرده‌اید «بررسی» را بزنید. درست است اگر هر لیزر از جعبهٔ شما همان‌طور خارج شود که از جعبهٔ واقعی. بررسی اشتباه 5 امتیاز هزینه دارد.';

  @override
  String get g81Tip1 =>
      'لیزری که روبه‌روی محل ورود خارج شود به آینه‌ای برنخورده است.';

  @override
  String get g81Tip2 =>
      'امتیاز برابر لیزرهای شلیک‌شده و بررسی‌های اشتباه است — کمتر بهتر.';

  @override
  String get g81Top => 'بالا';

  @override
  String get g81Right => 'راست';

  @override
  String get g81Bottom => 'پایین';

  @override
  String get g81Left => 'چپ';

  @override
  String get g81AlreadyFired => 'قبلاً شلیک شده — این لیزر هرچه می‌توانست گفت.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'هنوز نه: $count لیزر جور دیگری خارج می‌شوند. هزینه: $cost.',
      one: 'هنوز نه: $count لیزر جور دیگری خارج می‌شود. هزینه: $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'پیدایشان کردید.';

  @override
  String get g81TapPort => 'برای شلیک، درگاهی روی لبه را بزنید.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return '$marked از $total آینه علامت خورده.';
  }

  @override
  String get g81RestartBox => 'شروع دوبارهٔ این جعبه';

  @override
  String get g81Lasers => 'لیزرها';

  @override
  String g81FoundScore(Object score) {
    return 'پیدا شد با امتیاز $score';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لیزر',
      one: '$count لیزر',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بررسی اشتباه',
      one: '$count بررسی اشتباه',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'جعبهٔ جدید';

  @override
  String get commonCheck => 'بررسی';

  @override
  String get g81ShowMirror => 'نمایش یک آینه';

  @override
  String g81Port(Object side, Object number) {
    return 'درگاه $side $number';
  }

  @override
  String get g81Fire => 'شلیک';

  @override
  String g81Shot(Object label) {
    return 'شلیک $label';
  }

  @override
  String get g81Mirror => 'آینه';

  @override
  String get g81Marked => 'علامت‌دار';

  @override
  String get g82Objective =>
      'عددها را خط بزنید تا باقی‌ماندهٔ هر ردیف و ستون برابر سرنخ کنارش شود — بدون رقم تکراری در ردیف یا ستون.';

  @override
  String get g82Rule1 => 'عدد را بزنید تا خط بخورد؛ دوباره بزنید تا برگردد.';

  @override
  String get g82Rule2 =>
      'عدد را نگه دارید تا دورش دایره بیفتد، یعنی حتماً می‌ماند.';

  @override
  String get g82Rule3 =>
      'سرنخ سمت راست هدف ردیف و سرنخ پایین هدف ستون است. هر معما دقیقاً یک جواب دارد.';

  @override
  String get g82Tip1 => 'دو رقم یکسان در یک ردیف: دست‌کم یکی باید حذف شود.';

  @override
  String get g82Tip2 =>
      'ردیفی که جمعش از پیش برابر سرنخ است همه را نگه می‌دارد.';

  @override
  String get g82AllMet => 'همهٔ جمع‌ها درست‌اند و تکراری نیست.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عدد در ردیف یا ستون کامل تکرار شده‌اند.',
      one: '$count عدد در ردیف یا ستون کامل تکرار شده.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return '$met از $total جمع درست است.';
  }

  @override
  String get g82HideRepeats => 'پنهان کردن تکرارها';

  @override
  String get g82ShowRepeats => 'نمایش تکرارها';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what، هدف $target، اکنون $sum';
  }

  @override
  String get g82CrossedOut => 'خط‌خورده';

  @override
  String get g82Circled => 'دایره‌دار';

  @override
  String get g82RepeatsLine => 'تکرار در خط کامل';

  @override
  String get g83Objective =>
      'جدول را طوری پر کنید که هر ردیف، ستون و ناحیهٔ مرزدار هر رقم را یک بار داشته باشد.';

  @override
  String get g83Rule1 =>
      'ناحیه‌ها نامنظم‌اند: هر کدام دور پررنگ دارد و به اندازهٔ عرض جدول خانه دارد.';

  @override
  String get g83Rule2 =>
      'خانه‌ای و سپس رقمی را بزنید. رقم‌های خلاف قانون قرمز می‌شوند.';

  @override
  String get g83Rule3 => 'هر معما دقیقاً یک جواب دارد.';

  @override
  String get g83Tip1 =>
      'ناحیه‌هایی که به ردیف یا ستونی برآمدگی دارند می‌توانند رقم را به بخش بیرونی ردیف محدود کنند.';

  @override
  String get g83ClearDigits => 'پاک کردن رقم‌های من';

  @override
  String get g83Empty => 'خالی';

  @override
  String get g83Dealing => 'در حال ساخت معما…';

  @override
  String g83InCage(Object count, Object sum) {
    return 'در قفس $count خانه‌ای با جمع $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return 'دایرهٔ پیکانی با $count خانه';
  }

  @override
  String get g83OnArrow => 'روی پیکان';

  @override
  String get g84Objective =>
      'جدول را پر کنید تا هر ردیف، ستون و مربع هر رقم را یک بار داشته باشد و جمع رقم‌های هر پیکان برابر رقم دایره‌اش باشد.';

  @override
  String get g84Rule1 =>
      'پیکان از دایره شروع می‌شود. جمع خانه‌های روی آن برابر رقم دایره است؛ اگر در یک ردیف، ستون یا مربع نباشند می‌توانند تکرار شوند.';

  @override
  String get g84Tip1 => 'رقم دایره همیشه از هر رقم روی پیکانش بزرگ‌تر است.';

  @override
  String get g84Tip2 => 'پیکان دوخانه‌ای در جدول 1–9 هرگز دایرهٔ 1 یا 2 ندارد.';

  @override
  String get g85Objective =>
      'جدول را پر کنید تا هر ردیف، ستون و مربع هر رقم را یک بار داشته باشد و جمع رقم‌های هر قفس خط‌چین برابر عدد کوچک گوشه‌اش شود.';

  @override
  String get g85Rule1 => 'هیچ رقمی در یک قفس تکرار نمی‌شود.';

  @override
  String get g85Rule3 =>
      'هر معما دقیقاً یک جواب دارد، اغلب بدون هیچ رقم داده‌شده.';

  @override
  String get g85Tip1 =>
      'جمع هر ردیف، ستون و مربع یکسان است: 21 در 6×6 و 45 در 9×9.';

  @override
  String get g85Tip2 => 'قفس دوخانه‌ای با جمع 3 فقط 1 و 2 دارد.';

  @override
  String get g86Objective =>
      'N وزیر را روی صفحهٔ N×N بچینید تا هیچ دو تایی در یک ردیف، ستون یا قطر نباشند — سپس همهٔ راه‌های دیگر را پیدا کنید.';

  @override
  String get g86Rule1 =>
      'خانه را بزنید تا وزیر بگذارید؛ دوباره بزنید تا برداشته شود.';

  @override
  String get g86Rule2 =>
      'وزیرهایی که همدیگر را تهدید می‌کنند قرمز می‌شوند. خانه‌های سایه‌دار زیر حمله‌اند.';

  @override
  String get g86Rule3 =>
      'هر اندازه تعداد جواب ثابتی دارد: 2 در 4×4 و 92 در 8×8. هر جوابی که پیدا کنید نگه داشته می‌شود.';

  @override
  String get g86Tip1 =>
      'یک وزیر در هر ردیف و ستون — از ردیف بالا شروع کنید و پایین بروید.';

  @override
  String get g86Tip2 => 'وزیر در گوشه کل یک قطر را می‌بندد.';

  @override
  String get g86HintSolved => 'با راهنمایی حل شد — به مجموعه اضافه نشد.';

  @override
  String get g86FoundBefore =>
      'این جواب را قبلاً پیدا کرده‌اید. صفحه را پاک کنید و جواب دیگری بیابید.';

  @override
  String get g86NoAnswer =>
      'هیچ جوابی این وزیرها را نگه نمی‌دارد — یکی را بردارید.';

  @override
  String get g86NoAttack => 'هیچ وزیری دیگری را تهدید نمی‌کند.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count وزیر زیر حمله هستند.',
      one: '$count وزیر زیر حمله است.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count وزیر برای گذاشتن مانده.',
      one: '$count وزیر برای گذاشتن مانده.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'پنهان کردن خانه‌های زیر حمله';

  @override
  String get g86ShowAttacked => 'نمایش خانه‌های زیر حمله';

  @override
  String get g86Queens => 'وزیرها';

  @override
  String get g86NewAnswer => 'جوابی تازه!';

  @override
  String g86AllFound(Object total, Object size) {
    return 'هر $total جواب $size×$size را پیدا کردید.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return '$found از $total جواب $size×$size پیدا شد.';
  }

  @override
  String get g86FindAnother => 'جواب دیگر';

  @override
  String get g86Clear => 'پاک کردن';

  @override
  String get g86Queen => 'وزیر';

  @override
  String get g86UnderAttackState => 'زیر حمله';

  @override
  String get g86Attacked => 'تهدیدشده';

  @override
  String get g87Objective =>
      'اسب را طوری حرکت دهید که روی هر خانهٔ صفحه دقیقاً یک بار فرود بیاید.';

  @override
  String get g87Rule1 =>
      'خانه‌ای را بزنید تا اسب آنجا شروع کند. در 5×5 فقط از خانه‌های علامت‌دار می‌توان گردش را آغاز کرد.';

  @override
  String get g87Rule2 =>
      'سپس خانهٔ برجسته‌ای را بزنید: اسب دو خانه در یک جهت و یک خانه در جهت دیگر می‌رود.';

  @override
  String get g87Rule3 =>
      'واگرد حرکت را برمی‌گرداند. عدد نشان می‌دهد هر خانه کِی دیده شده.';

  @override
  String get g87Tip1 =>
      'اول به خانه‌هایی بروید که راه خروج کمی دارند — گوشه‌ها و لبه‌ها.';

  @override
  String get g87Tip2 =>
      'اگر همیشه به خانه‌ای بروید که کمترین حرکت بعدی را دارد، تقریباً همیشه گردش پیدا می‌شود.';

  @override
  String get g87NoStart =>
      'از آنجا گردشی شروع نمی‌شود — خانهٔ علامت‌دار را انتخاب کنید.';

  @override
  String get g87BadMove =>
      'اسب دو خانه در یک جهت و یک خانه در جهت دیگر، به خانهٔ دیده‌نشده می‌رود.';

  @override
  String get g87TapMarked => 'برای شروع، خانهٔ علامت‌دار را بزنید.';

  @override
  String get g87NoTourQuick => 'از اینجا زود گردشی پیدا نشد — واگرد کنید.';

  @override
  String get g87NoTourFinish =>
      'از اینجا گردشی تمام نمی‌شود — چند حرکت واگرد کنید.';

  @override
  String get g87AllVisited => 'همهٔ خانه‌ها دیده شد!';

  @override
  String get g87TapPlace => 'برای گذاشتن اسب، خانه‌ای را بزنید.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'پس از $count خانه حرکتی نمانده — واگرد کنید و راه دیگری امتحان کنید.',
      one:
          'پس از $count خانه حرکتی نمانده — واگرد کنید و راه دیگری امتحان کنید.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خانه مانده.',
      one: '$count خانه مانده.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'دیده‌شده';

  @override
  String get g87FullTour => 'گردش کامل!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'گیر پس از $count خانه',
      one: 'گیر پس از $count خانه',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'هر $count خانه، هر کدام یک بار.';
  }

  @override
  String get g87UndoAnother => 'واگرد کنید تا راه دیگری پیدا شود.';

  @override
  String g87Knight(Object move) {
    return 'اسب، حرکت $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'دیده‌شده در حرکت $move';
  }

  @override
  String get g87NotVisited => 'دیده‌نشده';

  @override
  String get g87CanJump => 'اسب می‌تواند اینجا بپرد';

  @override
  String get g87CanStart => 'گردش می‌تواند از اینجا شروع شود';

  @override
  String get g88Objective =>
      'همهٔ کشورها را رنگ کنید تا هیچ دو کشور هم‌مرزی هم‌رنگ نباشند.';

  @override
  String get g88Rule1 =>
      'رنگی از پایین انتخاب کنید و کشوری را بزنید تا پر شود. برای پاک کردن، دوباره با همان رنگ بزنید یا از پاک‌کن استفاده کنید.';

  @override
  String get g88Rule2 =>
      'کشورهایی که فقط در یک گوشه به هم می‌رسند هم‌مرز نیستند.';

  @override
  String get g88Rule3 =>
      'کشورهای نقطه‌دار از پیش رنگ شده‌اند و تغییر نمی‌کنند. آن‌ها دقیقاً یک جواب می‌گذارند.';

  @override
  String get g88Rule4 => 'مرز بین دو کشور هم‌رنگ قرمز می‌شود.';

  @override
  String get g88Tip1 =>
      'دنبال کشوری بگردید که همسایه‌هایش سه رنگ دارند: باید رنگ چهارم بگیرد.';

  @override
  String get g88Tip2 =>
      'هر رنگ نشانهٔ خودش را دارد؛ پس بدون دیدن رنگ هم قابل تشخیص است.';

  @override
  String g88ColouredIn(Object time) {
    return 'رنگ شد در $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کشور',
      one: '$count کشور',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'نقشهٔ جدید';

  @override
  String get g88AllColoured => 'همهٔ کشورها رنگ شدند!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کشور با همسایه‌هایشان هم‌رنگ‌اند.',
      one: '$count کشور با همسایه‌اش هم‌رنگ است.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'رنگی انتخاب کنید و کشوری را بزنید.';

  @override
  String g88Paint(Object colour) {
    return 'رنگ $colour';
  }

  @override
  String get g88Eraser => 'پاک‌کن';

  @override
  String g88Country(Object number) {
    return 'کشور $number';
  }

  @override
  String get g88Uncoloured => 'بی‌رنگ';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'هم‌مرز با $count کشور',
      one: 'هم‌مرز با $count کشور',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'هم‌رنگ با همسایه';

  @override
  String get g89Objective => 'بدون برداشتن قلم، روی هر خط دقیقاً یک بار بکشید.';

  @override
  String get g89Rule1 =>
      'نقطه‌ای را لمس کنید تا قلم بگذارید، سپس روی خط‌ها بکشید — یا نقطه‌های حلقه‌دار را یکی‌یکی بزنید.';

  @override
  String get g89Rule2 =>
      'هر خط فقط یک بار کشیده می‌شود. واگرد آخرین خط را برمی‌دارد.';

  @override
  String get g89Rule3 =>
      'اگر خط‌های مانده دیگر همگی کشیدنی نباشند، فوراً گفته می‌شود.';

  @override
  String get g89Tip1 =>
      'خط‌های هر نقطه را بشمارید. اگر دو نقطه تعداد فرد دارند، از یکی شروع کنید — کشیدن در دیگری تمام می‌شود.';

  @override
  String get g89Tip2 =>
      'از خطی که تنها راه برگشت به خط‌های نکشیده است رد نشوید.';

  @override
  String get g89AllDrawn => 'همهٔ خط‌ها کشیده شد!';

  @override
  String get g89TouchDot => 'برای گذاشتن قلم، نقطه‌ای را لمس کنید.';

  @override
  String get g89Stuck => 'از این نقطه خطی نمانده — واگرد کنید.';

  @override
  String get g89CannotFinish =>
      'خط‌های مانده دیگر همگی کشیدنی نیستند — واگرد کنید.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خط مانده.',
      one: '$count خط مانده.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'شروع دوبارهٔ این طرح';

  @override
  String get g89Lines => 'خط‌ها';

  @override
  String g89DrawnIn(Object time) {
    return 'کشیده شد در $time';
  }

  @override
  String get g89NewDrawing => 'طرح جدید';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خط',
      one: '$count خط',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return 'نقطهٔ $number';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$left از $total خط مانده',
      one: '$left از $total خط مانده',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'قلم اینجاست';

  @override
  String get g89CanDraw => 'می‌توان کشید تا';

  @override
  String get g90Objective =>
      'تا تمام شدن دسته، هرچه سریع‌تر سه‌تایی پیدا کنید.';

  @override
  String get g90Rule1 =>
      'هر کارت چهار ویژگی دارد: تعداد نشانه‌ها، رنگ، شکل و پرشدگی.';

  @override
  String get g90Rule2 =>
      'سه کارت سه‌تایی‌اند وقتی هر ویژگی در هر سه یکسان یا در هر سه متفاوت باشد.';

  @override
  String get g90Rule3 =>
      'سه کارت را بزنید. سه‌تایی برداشته و جایگزین می‌شود؛ وگرنه می‌گوییم کدام ویژگی آن را به هم می‌زند.';

  @override
  String get g90Rule4 => 'وقتی سه‌تایی روی میز نباشد، سه کارت دیگر پخش می‌شود.';

  @override
  String get g90Tip1 =>
      'هر دو کارت دقیقاً یک کارت تکمیل‌کننده دارند. دو تا انتخاب کنید، سومی را حساب کنید و دنبالش بگردید.';

  @override
  String get g90Tip2 =>
      'راهنمایی دو کارت از یک سه‌تایی را انتخاب می‌کند، اما زمان ثبت نمی‌شود.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دایره',
      one: '$count دایره',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مثلث',
      one: '$count مثلث',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مربع',
      one: '$count مربع',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'آبی';

  @override
  String get g90Amber => 'کهربایی';

  @override
  String get g90Pink => 'صورتی';

  @override
  String get g90Solid => 'توپر';

  @override
  String get g90Striped => 'راه‌راه';

  @override
  String get g90Outlined => 'توخالی';

  @override
  String get g90FeatCount => 'تعداد';

  @override
  String get g90FeatColour => 'رنگ';

  @override
  String get g90FeatShape => 'شکل';

  @override
  String get g90FeatFill => 'پرشدگی';

  @override
  String g90NotTriple(Object features) {
    return 'سه‌تایی نیست — نه همه یکسان و نه همه متفاوت: $features.';
  }

  @override
  String get g90Triple => 'سه‌تایی!';

  @override
  String get g90CardsAdded => 'سه‌تایی روی میز نیست — 3 کارت اضافه شد.';

  @override
  String get g90HintPicked =>
      'دو کارت یک سه‌تایی انتخاب شد — سومی را پیدا کنید.';

  @override
  String g90DeckCleared(Object time) {
    return 'دسته در $time تمام شد';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سه‌تایی',
      one: '$count سه‌تایی',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خطا',
      one: '$count خطا',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'دسته: $deck  ·  خطاها: $misses';
  }

  @override
  String get g90TapThree => 'سه کارت که سه‌تایی‌اند را بزنید.';

  @override
  String g90Card(Object number) {
    return 'کارت $number';
  }

  @override
  String get commonPicked => 'برداشته';

  @override
  String get g93Objective => 'قانون پنج عدد را پیدا کنید و عدد ششم را بگویید.';

  @override
  String get g93Rule1 =>
      'جواب را با صفحهٔ عددی تایپ و «بررسی» را بزنید. دو بار فرصت دارید.';

  @override
  String get g93Rule2 =>
      'هر پرسش دقیقاً یک جواب میان 50 نوع دنباله‌ای دارد که بازی می‌شناسد؛ قانون بعداً نشان داده می‌شود.';

  @override
  String get g93Rule3 =>
      'جواب‌های درست پشت‌سرهم زنجیرهٔ برد می‌سازند. جواب اشتباه، تسلیم یا رد کردن آن را قطع می‌کند؛ جواب درست پس از راهنمایی آن را حفظ می‌کند اما زیاد نمی‌کند.';

  @override
  String get g93Tip1 =>
      'فاصلهٔ بین عددها را ببینید. اگر فاصله‌ها تغییر می‌کنند، فاصلهٔ فاصله‌ها را ببینید.';

  @override
  String get g93Tip2 =>
      'اگر عددها خیلی سریع بزرگ می‌شوند، هر کدام را بر قبلی تقسیم کنید.';

  @override
  String get g93Tip3 => 'راهنمایی فاصله‌ها را نشان می‌دهد.';

  @override
  String g93NotValue(Object value) {
    return '$value نیست — یک فرصت دیگر.';
  }

  @override
  String get g93Tries => 'تلاش‌ها';

  @override
  String g93SeqLabel(Object terms) {
    return 'دنبالهٔ $terms، بعدش چیست؟';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'جواب شما $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'فاصله‌ها: $gaps';
  }

  @override
  String get g93NextSequence => 'دنبالهٔ بعدی';

  @override
  String get g93GiveUp => 'تسلیم';

  @override
  String get g93RightHint => 'درست — با راهنمایی.';

  @override
  String g93AnswerIs(Object answer) {
    return 'جواب $answer است.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'هر بار $a اضافه کنید.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'هر بار $a کم کنید.';
  }

  @override
  String get g93SeqDoubleEach => 'هر بار دو برابر.';

  @override
  String get g93SeqTriple => 'هر بار ضرب در 3.';

  @override
  String get g93SeqTimesTen => 'هر بار ضرب در 10.';

  @override
  String get g93SeqHalve => 'هر بار نصف.';

  @override
  String get g93SeqSquares => 'مربع کامل: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'به‌نوبت $a و سپس $b اضافه کنید.';
  }

  @override
  String get g93SeqEachTwice => 'هر عدد دو بار، رو به بالا.';

  @override
  String get g93SeqTriangles => 'عددهای مثلثی: هر بار یکی بیشتر اضافه کنید.';

  @override
  String get g93SeqCubes => 'مکعب کامل: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'دو عدد قبلی را جمع کنید.';

  @override
  String get g93SeqTimesFour => 'هر بار ضرب در 4.';

  @override
  String get g93SeqTimesFive => 'هر بار ضرب در 5.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return '$a، سپس $b، سپس $c اضافه کنید: گام 1 تا زیاد می‌شود.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return '$a، سپس $b، سپس $c اضافه کنید: گام $k تا زیاد می‌شود.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'مربع‌ها به‌علاوهٔ $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'مربع‌ها منهای 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'دو برابر، سپس $a اضافه.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'دو برابر، سپس $a کم.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return 'ضرب در 3، سپس $a کم.';
  }

  @override
  String get g93SeqPrimes => 'عددهای اول.';

  @override
  String get g93SeqOblong =>
      'n × (n + 1): 1 × 2, 2 × 3, 3 × 4 و همین‌طور تا آخر.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return '$a، سپس $b، سپس $c اضافه کنید: گام دو برابر می‌شود.';
  }

  @override
  String get g93SeqOddSquares => 'مربع عددهای فرد.';

  @override
  String get g93SeqSquaresDown => 'مربع‌ها، رو به پایین.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'به‌نوبت $a اضافه و $b کم کنید.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'دو دنباله یکی‌درمیان‌اند: یکی $a و دیگری $b اضافه می‌کند.';
  }

  @override
  String get g93SeqPowersMinusOne =>
      'یکی کمتر از 2، 4، 8، 16 و همین‌طور تا آخر.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'به‌نوبت دو برابر و سپس $a اضافه.';
  }

  @override
  String get g93SeqTimesOneMore => 'ضرب در 2، سپس 3، سپس 4 و همین‌طور تا آخر.';

  @override
  String get g93SeqAddThreeBefore => 'سه عدد قبلی را جمع کنید.';

  @override
  String get g93SeqDoubleAddBefore =>
      'عدد آخر را دو برابر و قبلی‌اش را اضافه کنید.';

  @override
  String get g93SeqStepsSquares =>
      '1، سپس 4، سپس 9، سپس 16 اضافه کنید: مربع‌ها.';

  @override
  String get g93SeqStepsPrimes =>
      '2، سپس 3، سپس 5، سپس 7 اضافه کنید: عددهای اول.';

  @override
  String get g93SeqTetrahedral =>
      'عددهای مثلثی 1، 3، 6، 10 … را به‌نوبت اضافه کنید.';

  @override
  String get g93SeqCubesPlusOne => 'مکعب‌ها به‌علاوهٔ 1.';

  @override
  String get g93SeqCentredSquares =>
      '4، سپس 8، سپس 12 اضافه کنید: گام 4 تا زیاد می‌شود.';

  @override
  String get g93SeqPowersPlusN => '2ⁿ + n: توان دو به‌علاوهٔ جایگاهش.';

  @override
  String get g93SeqCollatz =>
      'عدد زوج را نصف کنید؛ عدد فرد را در 3 ضرب و 1 اضافه کنید.';

  @override
  String get g93SeqAddDigits => 'رقم‌های خود عدد را به آن اضافه کنید.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'یک $a دیگر در آخر بنویسید.';
  }

  @override
  String get g93SeqNextDigit => 'رقم بعدی را در آخر بنویسید.';

  @override
  String get g93SeqTimesMinusTwo => 'هر بار ضرب در −2.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return '$a، سپس $b، سپس $c کم کنید: هر بار یکی بیشتر.';
  }

  @override
  String get g93SeqDivideThree => 'هر بار تقسیم بر 3.';

  @override
  String get g93SeqTimesTwoThree => 'به‌نوبت ضرب در 2 و سپس در 3.';

  @override
  String get g93SeqPrimeSquares => 'مربع عددهای اول.';

  @override
  String get g93SeqSumBefore => 'هر عدد جمع همهٔ عددهای پیش از خود است.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'به‌نوبت $a اضافه و سپس دو برابر.';
  }

  @override
  String get commonOpAdd => 'جمع';

  @override
  String get commonOpSubtract => 'تفریق';

  @override
  String get commonOpMultiply => 'ضرب';

  @override
  String get commonOpDivide => 'تقسیم';

  @override
  String commonPlace(Object number) {
    return 'گذاشتن $number';
  }

  @override
  String get commonUsed => 'استفاده‌شده';

  @override
  String commonMadeFrom(Object expression) {
    return 'ساخته‌شده از $expression';
  }

  @override
  String get commonRound => 'دور';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count امتیاز',
      one: '$count امتیاز',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'دور بعدی';

  @override
  String get commonRight => 'درست!';

  @override
  String get commonMinus => 'منها';

  @override
  String get commonLives => 'جان';

  @override
  String get commonOutOfLives => 'جانی نمانده';

  @override
  String commonRightCount(Object count) {
    return '$count درست';
  }

  @override
  String get commonNewRun => 'شروع تازه';

  @override
  String get commonYourPick => 'انتخاب شما';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ثانیه',
      one: '$count ثانیه',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'هر چهار عدد را یک بار و با + − × ÷ به‌کار ببرید تا 24 بسازید.';

  @override
  String get g91Rule1 =>
      'عددی، یک عمل و سپس عدد دیگری را بزنید: آن دو در جای عدد دوم به حاصلشان تبدیل می‌شوند.';

  @override
  String get g91Rule2 => 'ادامه دهید تا یک عدد بماند. اگر 24 باشد بردید.';

  @override
  String get g91Rule3 => 'تقسیم دقیق است — کسرهایی مثل 8/3 نگه داشته می‌شوند.';

  @override
  String get g91Rule4 => 'واگرد یک گام برمی‌گرداند. هر دستی حل‌شدنی است.';

  @override
  String get g91Rule5 =>
      'حل پیاپی دست‌ها زنجیرهٔ برد می‌سازد. راهنمایی، دیدن جواب یا رد کردن آن را قطع می‌کند.';

  @override
  String get g91Tip1 =>
      'دنبال دو عددی بگردید که با هم 24 می‌شوند — 3 و 8، 4 و 6، 2 و 12 — و یکی را از بقیه بسازید.';

  @override
  String get g91Tip2 => 'دست‌های سخت کسر می‌خواهند یا جواب‌های خیلی کمی دارند.';

  @override
  String get g91DivZero => 'تقسیم بر صفر ممکن نیست.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'حاصل $value شد، نه 24 — واگرد کنید و دوباره.';
  }

  @override
  String get g91NoLonger => 'دیگر با این‌ها نمی‌توان 24 ساخت — واگرد کنید.';

  @override
  String g91NextStep(Object step) {
    return 'گام بعدی: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression — با کمک';
  }

  @override
  String get g91NextDeal => 'دست بعدی';

  @override
  String get g91OneAnswer => 'یک جواب';

  @override
  String get g91TapNumber => 'عددی را بزنید.';

  @override
  String get g91NowOperation => 'حالا یک عمل — یا عددی دیگر.';

  @override
  String get g91NowSecond => 'حالا عدد دوم.';

  @override
  String get g91Answer => 'جواب';

  @override
  String get g92Objective =>
      'شش عدد را با + − × ÷ ترکیب کنید و تا می‌توانید به هدف نزدیک شوید.';

  @override
  String get g92Rule2 =>
      'هر گام باید عددی صحیح و بزرگ‌تر از صفر بدهد. لازم نیست همهٔ عددها به‌کار بروند.';

  @override
  String get g92Rule3 =>
      'اگر به هدف برسید دور تمام می‌شود. وگرنه «تمام» را بزنید: نزدیک‌ترین عدد شما حساب می‌شود.';

  @override
  String get g92Rule4 =>
      'دقیق 10 امتیاز، با فاصلهٔ حداکثر 5 امتیاز 7 و حداکثر 10 امتیاز 5. هر بازی پنج دور است؛ هر هدف دقیقاً ساختنی است.';

  @override
  String get g92Tip1 =>
      'اول با عددهای بزرگ نزدیک هدف شوید، سپس اختلاف را با کوچک‌ها درست کنید.';

  @override
  String get g92Tip2 =>
      'ضرب در عددی کوچک و سپس جمع یا تفریق عددی دیگر راه معمول است.';

  @override
  String get g92SubOrder =>
      'کوچک‌تر را از بزرگ‌تر کم کنید — حاصل باید بالای صفر باشد.';

  @override
  String get g92NotExact => 'این تقسیم دقیق نیست.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'دقیق! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'نزدیک‌ترین: $value، فاصله $off. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'یک راه: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'دورها: $scores (از $max)';
  }

  @override
  String get g92Dealing => 'در حال پخش…';

  @override
  String g92TargetLabel(Object target) {
    return 'هدف $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'نزدیک‌ترین تا حالا: $value (فاصله $off).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمام — $count امتیاز',
      one: 'تمام — $count امتیاز',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective => 'از پنج مورد، آن را که جور نیست پیدا کنید.';

  @override
  String get g94Rule1 =>
      'چهار مورد چیزی مشترک دارند — شکل، رنگ، نوعی عدد یا گروهی از کلمه‌ها. پنجمی را بزنید.';

  @override
  String get g94Rule2 =>
      'هر دور دقیقاً یک جواب دارد؛ دلیلش پس از انتخاب نشان داده می‌شود.';

  @override
  String get g94Rule3 =>
      'هر دوره 100 دور با 3 جان است. انتخاب اشتباه یک جان می‌برد.';

  @override
  String get g94Rule4 =>
      'دورها سخت‌تر می‌شوند: شکل‌ها بیشتر فرق می‌کنند، قانون عددها ظریف‌تر و کلمه‌ها از گروه‌های نزدیک‌تر می‌آیند.';

  @override
  String get g94Tip1 =>
      'ویژگی‌ها را یکی‌یکی بررسی کنید: در شکل‌ها، شکل، رنگ، پرشدگی و اندازه.';

  @override
  String get g94Tip2 =>
      'برای عددها، زوج و فرد، مضرب‌ها، مربع‌ها و عددهای اول را امتحان کنید.';

  @override
  String g94AllRounds(Object count) {
    return 'هر $count دور!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'جان‌ها در دور $round تمام شد';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return 'دور $round از $total: کدام جور نیست؟';
  }

  @override
  String get g94TapOdd => 'ناجور را بزنید.';

  @override
  String g94RightReason(Object reason) {
    return 'درست! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'این نه. $reason';
  }

  @override
  String g94Item(Object number) {
    return 'مورد $number';
  }

  @override
  String get g94TheOdd => 'مورد ناجور';

  @override
  String get g95Objective =>
      'الگوی کشیده‌شده روی نقطه‌ها را ببینید و دوباره بکشید.';

  @override
  String get g95Rule1 => 'الگو خط‌به‌خط کشیده و سپس پنهان می‌شود.';

  @override
  String get g95Rule2 =>
      'با یک حرکت انگشت بکشید — یا نقطه‌ها را به ترتیب بزنید. خطی که از نقطهٔ استفاده‌نشده بگذرد، مثل قفل گوشی آن را هم می‌گیرد.';

  @override
  String get g95Rule3 =>
      'برای بررسی انگشت را بردارید. الگوها از 4 نقطه شروع می‌شوند و هر دو جواب درست یکی زیاد می‌شود، تا 9.';

  @override
  String get g95Rule4 =>
      '3 جان دارید. الگوی اشتباه یکی می‌برد و درست را نشان می‌دهد.';

  @override
  String get g95Tip1 =>
      'شکل را برای خودتان بگویید: «پایین، افقی، بالا روی قطر».';

  @override
  String get g95Tip2 => 'ببینید از کجا شروع می‌شود — نقطهٔ اول حلقه دارد.';

  @override
  String get g95Watch => 'ببینید…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حالا بکشید — $count نقطه.',
      one: 'حالا بکشید — $count نقطه.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return '$drawn از $total نقطه.';
  }

  @override
  String get g95NotQuite => 'درست نبود — الگوی درست سبز است.';

  @override
  String get g95ClearDrawing => 'پاک کردن طرح من';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count الگوی درست',
      one: '$count الگوی درست',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return 'الگوی $count نقطه‌ای';
  }

  @override
  String get g95NextPattern => 'الگوی بعدی';

  @override
  String g95Drawn(Object order) {
    return 'کشیده‌شده $order';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'الگو $order';
  }

  @override
  String get g96Objective =>
      'گزینه‌ای را بیابید که همان شکل چرخیده است — نه برگردانده.';

  @override
  String get g96Rule1 =>
      'یک گزینه همان شکل است با ربع، نیم یا سه‌ربع دور چرخش. بقیه تصویر آینه‌ای‌اند یا شکلی با یک خانهٔ جابه‌جاشده.';

  @override
  String g96Rule2(Object seconds) {
    return 'هر دور $seconds ثانیه دارد. انتخاب درست 10 امتیاز و به‌ازای هر ثانیهٔ مانده یک امتیاز می‌دهد.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'هر دوره $rounds دور است؛ شکل‌ها کم‌کم بزرگ می‌شوند.';
  }

  @override
  String get g96Tip1 => 'یک سر شکل را بگیرید و دورش را دنبال کنید.';

  @override
  String get g96Tip2 =>
      'تصویر آینه‌ای هرگز با چرخش جور نمی‌شود — ببینید برآمدگی کدام سمت است.';

  @override
  String get g96QuarterCw => 'ربع دور ساعت‌گرد';

  @override
  String get g96HalfTurn => 'نیم دور';

  @override
  String get g96QuarterCcw => 'ربع دور پادساعت‌گرد';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'وقت تمام! گزینهٔ $option $turn بود.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'درست — $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'این نه. گزینهٔ $option $turn بود.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return '$right از $total درست';
  }

  @override
  String g96Shape(Object shape) {
    return 'شکل: $shape';
  }

  @override
  String get g96Which => 'کدام چرخیده است، نه برگردانده؟';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'زمان مانده، $count ثانیه',
      one: 'زمان مانده، $count ثانیه',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'گزینهٔ $number';
  }

  @override
  String get g96TheTurned => 'شکل چرخیده';

  @override
  String get g97Objective =>
      'نام رنگی را بزنید که کلمه با آن نوشته شده — نه خود کلمه.';

  @override
  String get g97Rule1 => '«آبی» با جوهر قرمز: «قرمز» را بزنید.';

  @override
  String get g97Rule2 =>
      'گاهی کلمه با رنگش یکی است؛ پس نمی‌توانید فقط از آن دوری کنید.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return '$seconds ثانیه دارید. هر جواب اشتباه $penalty ثانیه کم می‌کند و زنجیرهٔ برد را قطع می‌کند.';
  }

  @override
  String get g97Rule4 =>
      'در پایان اثر استروپ خودتان را می‌بینید: وقتی کلمه و رنگ ناهمخوان بودند چقدر کندتر بودید.';

  @override
  String get g97Tip1 => 'به رنگ نگاه کنید، نه حرف‌ها — چشم‌ها را کمی تار کنید.';

  @override
  String get g97Tip2 => 'دقت مهم است: اشتباه بیشتر از جواب سنجیده وقت می‌برد.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes اشتباه، بهترین زنجیره $streak.',
      one: '$mistakes اشتباه، بهترین زنجیره $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'کلمه‌های ناهمخوان شما را $ms میلی‌ثانیه کند کردند';
  }

  @override
  String g97Faster(Object ms) {
    return 'روی کلمه‌های ناهمخوان $ms میلی‌ثانیه سریع‌تر بودید';
  }

  @override
  String g97Effect(Object effect, Object summary) {
    return '$effect. $summary';
  }

  @override
  String g97SecondsShort(Object count) {
    return '$count ث';
  }

  @override
  String get g97NameInk => 'رنگ جوهر را بگویید،\nنه کلمه را.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'کلمهٔ $word، رنگ جوهر: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'درست — زنجیره $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'اشتباه — −$penalty ث';
  }

  @override
  String get g98Objective => 'همین که صفحه سبز شد بزنید.';

  @override
  String get g98Rule1 =>
      'برای شروع صفحه را بزنید. تا تاریک است صبر کنید — انتظار تصادفی است.';

  @override
  String get g98Rule2 => 'وقتی سبز شد، هرچه سریع‌تر بزنید.';

  @override
  String g98Rule3(Object ms) {
    return 'زدن پیش از سبز شدن، یا تا $ms میلی‌ثانیه پس از آن (سریع‌تر از واکنش هر کسی، پس حدس است)، شروع اشتباه است: دور تکرار می‌شود.';
  }

  @override
  String get g98Rule4 => 'ده دور؛ امتیاز شما میانگین آن‌هاست.';

  @override
  String get g98Tip1 => 'انگشت را کمی بالای صفحه نگه دارید.';

  @override
  String get g98Tip2 => 'به صفحه نگاه کنید، نه انگشت.';

  @override
  String get g98TapToStart => 'برای شروع بزنید';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دور',
      one: '$count دور',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'بزنید!';

  @override
  String get g98WaitGreen => 'منتظر سبز…';

  @override
  String g98RoundOf(Object round, Object total) {
    return 'دور $round از $total';
  }

  @override
  String get g98TooSoon => 'زود بود!';

  @override
  String g98TryAgain(Object round) {
    return 'برای تکرار دور $round بزنید';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms میلی‌ثانیه';
  }

  @override
  String g98TapForRound(Object round) {
    return 'برای دور $round بزنید';
  }

  @override
  String g98AverageOf(Object count) {
    return 'میانگین $count دور';
  }

  @override
  String get g98AvgMs => 'میانگین';

  @override
  String get g98BestMs => 'رکورد ms';

  @override
  String g98AverageMs(Object ms) {
    return 'میانگین $ms میلی‌ثانیه';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'سریع‌ترین $fastest ms، کندترین $slowest ms';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شروع اشتباه',
      one: '$count شروع اشتباه',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective => 'توپ را بدون افتادن در چاله به هدف برسانید.';

  @override
  String get g100Rule1 =>
      'برای کج کردن صفحه بکشید یا از فلش‌ها و کلیدهای جهت استفاده کنید. توپ تا رسیدن به دیوار می‌غلتد.';

  @override
  String get g100Rule2 =>
      'غلتیدن از روی هدف توپ را داخل می‌اندازد: مرحله تمام شد.';

  @override
  String get g100Rule3 =>
      'غلتیدن از روی چاله هم توپ را می‌اندازد — و به شروع برمی‌گردد.';

  @override
  String g100Rule4(Object levels) {
    return 'هر مرحله پار خودش را نشان می‌دهد: کمترین حرکت ممکن. با تمام کردن هر مرحله، بعدی باز می‌شود؛ $levels مرحله هست.';
  }

  @override
  String get g100Tip1 =>
      'از آخر فکر کنید: کدام دیوارها می‌توانند توپ را روبه‌روی هدف نگه دارند؟';

  @override
  String get g100Tip2 =>
      'راهنمایی اولین حرکت کوتاه‌ترین راه از جای توپ را نشان می‌دهد.';

  @override
  String get g100IntoHole => 'در چاله افتاد — از اول.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'مرحلهٔ $level با $moves حرکت',
      one: 'مرحلهٔ $level با $moves حرکت',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'برابر پار!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'مرحلهٔ $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count چاله',
      one: '$count چاله',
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
    return 'توپ در ردیف $ballRow، ستون $ballCol؛ هدف در ردیف $goalRow، ستون $goalCol';
  }

  @override
  String g100Try(Object direction) {
    return 'به سمت $direction بروید.';
  }

  @override
  String get g100Swipe => 'برای کج کردن صفحه بکشید.';

  @override
  String g100Tilt(Object direction) {
    return 'کج کردن به $direction';
  }

  @override
  String get g94OthersCircles => 'بقیه همه دایره‌اند.';

  @override
  String get g94OthersTriangles => 'بقیه همه مثلث‌اند.';

  @override
  String get g94OthersSquares => 'بقیه همه مربع‌اند.';

  @override
  String get g94OthersPentagons => 'بقیه همه پنج‌ضلعی‌اند.';

  @override
  String get g94OthersStars => 'بقیه همه ستاره‌اند.';

  @override
  String get g94OthersBlue => 'بقیه همه آبی‌اند.';

  @override
  String get g94OthersAmber => 'بقیه همه کهربایی‌اند.';

  @override
  String get g94OthersGreen => 'بقیه همه سبزند.';

  @override
  String get g94OthersRed => 'بقیه همه قرمزند.';

  @override
  String get g94OthersSolid => 'بقیه همه توپرند.';

  @override
  String get g94OthersOutlined => 'بقیه همه توخالی‌اند.';

  @override
  String get g94OthersLarge => 'بقیه همه بزرگ‌اند.';

  @override
  String get g94OthersSmall => 'بقیه همه کوچک‌اند.';

  @override
  String get g94OthersEven => 'بقیه همه زوج‌اند.';

  @override
  String get g94OthersOdd => 'بقیه همه فردند.';

  @override
  String g94OthersMultiple(Object n) {
    return 'بقیه همه مضرب $n هستند.';
  }

  @override
  String get g94OthersTwoDigit => 'بقیه همه دورقمی‌اند.';

  @override
  String get g94OthersSquareNumbers => 'بقیه همه مربع کامل‌اند.';

  @override
  String get g94OthersPrime => 'بقیه همه عدد اول‌اند.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'جمع رقم‌های همهٔ بقیه $n است.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'بقیه همه میوه‌اند — $word نیست.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'بقیه همه سبزی‌اند — $word نیست.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'بقیه همه رنگ‌اند — $word نیست.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'بقیه همه پستاندارند — $word نیست.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'بقیه همه پرنده‌اند — $word نیست.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'بقیه همه ماهی‌اند — $word نیست.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'بقیه همه سیاره‌اند — $word نیست.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'بقیه همه فلزند — $word نیست.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'بقیه همه سازند — $word نیست.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'بقیه همه روز هفته‌اند — $word نیست.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'بقیه همه ماه سال‌اند — $word نیست.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'بقیه همه عضو بدن‌اند — $word نیست.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'بقیه همه اثاث خانه‌اند — $word نیست.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'بقیه همه ابزارند — $word نیست.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'بقیه همه وسیلهٔ نقلیه‌اند — $word نیست.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'بقیه همه درخت‌اند — $word نیست.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'بقیه همه ورزش‌اند — $word نیست.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'بقیه همه پدیدهٔ هوایی‌اند — $word نیست.';
  }

  @override
  String g94ShapeDescription(
    Object size,
    Object fill,
    Object colour,
    Object shape,
  ) {
    return '$shape $size $fill $colour';
  }

  @override
  String get g94Circle => 'دایره';

  @override
  String get g94Triangle => 'مثلث';

  @override
  String get g94Square => 'مربع';

  @override
  String get g94Pentagon => 'پنج‌ضلعی';

  @override
  String get g94Star => 'ستاره';

  @override
  String get g94DescBlue => 'آبی';

  @override
  String get g94DescAmber => 'کهربایی';

  @override
  String get g94DescGreen => 'سبز';

  @override
  String get g94DescRed => 'قرمز';

  @override
  String get g94DescSolid => 'توپر';

  @override
  String get g94DescOutlined => 'توخالی';

  @override
  String get g94DescLarge => 'بزرگ';

  @override
  String get g94DescSmall => 'کوچک';

  @override
  String get g99Objective =>
      'هر حرف یک ضرب‌المثل با حرف دیگری عوض شده است. بفهمید کدام به کدام است.';

  @override
  String get g99Rule1 =>
      'هر حرف نشانهٔ یک حرف دیگر است، در سراسر متن یکسان و هرگز خودش.';

  @override
  String get g99Rule2 =>
      'حرفی در معما و سپس حرفی را که فکر می‌کنید نشانه‌اش است بزنید. همهٔ تکرارها با هم عوض می‌شوند.';

  @override
  String get g99Rule3 =>
      'حرف‌های سبز سرنخ‌اند و تغییر نمی‌کنند. حرفی که دو بار به‌کار برده‌اید قرمز می‌شود.';

  @override
  String get g99Rule4 => 'بدون راهنمایی حلش کنید تا رکورد زمان ثبت شود.';

  @override
  String get g99Tip1 =>
      'کلمه‌های تک‌حرفی A یا I هستند. THE پرتکرارترین کلمهٔ سه‌حرفی است.';

  @override
  String get g99Tip2 => 'حرفی که بیشتر از همه می‌آید اغلب E، T یا A است.';

  @override
  String get g99ClearLetters => 'پاک کردن حرف‌های من';

  @override
  String g99CrackedIn(Object time) {
    return 'رمزگشایی شد در $time';
  }

  @override
  String get g99NewCipher => 'رمز جدید';

  @override
  String get g99AllPlacedWrong =>
      'همهٔ حرف‌ها گذاشته شده، اما بعضی اشتباه‌اند.';

  @override
  String get g99RedTwice => 'حرف قرمز برای دو حرف متفاوت به‌کار رفته است.';

  @override
  String get g99TapLetter => 'حرفی در معما را بزنید.';

  @override
  String g99PickFor(Object letter) {
    return 'حالا بگویید $letter نشانهٔ چیست.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'رمز $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'خوانده می‌شود $letter';
  }

  @override
  String get g99Unknown => 'نامعلوم';

  @override
  String get g99Clue => 'سرنخ';

  @override
  String get g99UsedTwice => 'دو بار آمده';

  @override
  String get g21Objective =>
      'همهٔ خانه‌های سفید را پر کنید تا جواب‌های افقی و عمودی با سرنخ‌ها جور شوند.';

  @override
  String get g21Rule1 =>
      'خانه‌ای را لمس کنید؛ دوباره لمس کنید تا بین افقی و عمودی جابه‌جا شود.';

  @override
  String get g21Rule2 => 'با صفحه‌کلید پایین تایپ کنید.';

  @override
  String get g21Rule3 => 'سرنخ برجسته همانی است که دارید جواب می‌دهید.';

  @override
  String get g21Rule4 => '«بررسی» حرف‌های اشتباه را قرمز نشان می‌دهد.';

  @override
  String get g21Tip1 =>
      'از جواب‌هایی که مطمئنید شروع کنید؛ بقیه را تقاطع‌ها حل می‌کنند.';

  @override
  String get g21Tip2 => 'یک حرف تقاطعیِ مطمئن بیشتر گزینه‌ها را رد می‌کند.';

  @override
  String get g21ChoosePuzzle => 'انتخاب معما';

  @override
  String get g21CheckLetters => 'بررسی حروف';

  @override
  String get g21RevealAnswer => 'نمایش این جواب';

  @override
  String g21PuzzleComplete(Object name) {
    return '«$name» کامل شد';
  }

  @override
  String get g21Across => 'افقی';

  @override
  String get g21Down => 'عمودی';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction — $clue';
  }

  @override
  String get g21Blocked => 'مسدود';

  @override
  String g21ClueNumber(Object number) {
    return 'سرنخ $number';
  }

  @override
  String get g21Wrong => 'اشتباه';

  @override
  String g21Key(Object letter) {
    return 'کلید $letter';
  }

  @override
  String get settingsRate => 'امتیاز به Gamez';

  @override
  String get settingsRateSubtitle => 'در فروشگاه امتیاز دهید یا نظر بنویسید.';

  @override
  String get storeCouldNotOpen => 'فعلاً صفحهٔ فروشگاه باز نشد.';

  @override
  String get updateTitle => 'به‌روزرسانی موجود است';

  @override
  String get updateBody =>
      'نسخهٔ تازه‌ای از Gamez منتشر شده است. امتیازها و پیشرفت شما همان‌طور می‌ماند.';

  @override
  String get updateNow => 'به‌روزرسانی';

  @override
  String get updateLater => 'بعداً';

  @override
  String get updateRequiredTitle => 'به‌روزرسانی لازم است';

  @override
  String get updateRequiredBody =>
      'این نسخهٔ Gamez دیگر پشتیبانی نمی‌شود. برای ادامهٔ بازی آن را به‌روز کنید. امتیازها و پیشرفت شما همان‌طور می‌ماند.';
}
