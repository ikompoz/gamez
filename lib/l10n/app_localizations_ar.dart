// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline => '100 لعبة منطق. اختر واحدة وحطّم رقمك القياسي!';

  @override
  String get homeSearchHint => 'ابحث عن لعبة…';

  @override
  String get homeNoResults => 'لم يتم العثور على ألعاب.';

  @override
  String get homeCategoryAll => 'الكل';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsSectionLook => 'المظهر';

  @override
  String get settingsColors => 'الألوان';

  @override
  String get paletteNamePow => 'باو';

  @override
  String get paletteNameJungle => 'الغابة';

  @override
  String get paletteNamePopArt => 'فن البوب';

  @override
  String get settingsTheme => 'السمة';

  @override
  String get settingsThemeLight => 'فاتح';

  @override
  String get settingsThemeDark => 'داكن';

  @override
  String get settingsThemeSystem => 'النظام';

  @override
  String get settingsTextSize => 'حجم النص';

  @override
  String get settingsTextSizeStandard => 'عادي';

  @override
  String get settingsTextSizeLarge => 'كبير';

  @override
  String get settingsTextSizeLarger => 'أكبر';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsLanguageDevice => 'لغة الجهاز';

  @override
  String get settingsSectionSound => 'الصوت والاهتزاز';

  @override
  String get settingsSounds => 'الأصوات';

  @override
  String get settingsSoundsSubtitle =>
      'مؤثرات صوتية كرتونية عند الحركات والفوز والأخطاء.';

  @override
  String get settingsVibration => 'الاهتزاز';

  @override
  String get settingsVibrationSubtitle =>
      'اهتزاز خفيف عند الحركات والفوز والأخطاء.';

  @override
  String get settingsMotion => 'الحركة';

  @override
  String get settingsMotionOff =>
      'الحركات متوقفة اتباعًا لإعداد تقليل الحركة في جهازك.';

  @override
  String get settingsMotionOn =>
      'الألعاب متحركة. فعّل تقليل الحركة في إعدادات جهازك لإيقاف الحركات.';

  @override
  String get settingsSectionSupport => 'الدعم والمعلومات';

  @override
  String get settingsAbout => 'حول التطبيق';

  @override
  String get settingsLicenses => 'التراخيص';

  @override
  String get settingsAboutBlurb => '100 لعبة منطق مرسومة كقصة مصورة.';

  @override
  String get feedbackProblemTitle => 'الإبلاغ عن مشكلة';

  @override
  String get feedbackIdeaTitle => 'اقتراح ميزة';

  @override
  String get feedbackOtherTitle => 'إرسال ملاحظات';

  @override
  String get feedbackProblemSubtitle => 'شيء معطّل أو خاطئ أو مربك';

  @override
  String get feedbackIdeaSubtitle => 'فكرة تجعل Gamez أكثر متعة';

  @override
  String get feedbackOtherSubtitle => 'أي شيء آخر تود إخبارنا به';

  @override
  String get feedbackProblemChip => 'مشكلة';

  @override
  String get feedbackIdeaChip => 'فكرة';

  @override
  String get feedbackOtherChip => 'ملاحظات';

  @override
  String get feedbackCouldNotOpen =>
      'تعذّر فتح الموقع. انسخ رسالتك والصقها في ikompoz.com/contact بدلًا من ذلك.';

  @override
  String get feedbackCopiedPasteIt => 'تم النسخ. الصقه في ikompoz.com/contact.';

  @override
  String get feedbackCopyMessage => 'نسخ رسالتي';

  @override
  String get feedbackContinue => 'المتابعة على ikompoz.com';

  @override
  String get feedbackProblemIntro =>
      'أخبرنا بما حدث من خطأ. نقرأ كل بلاغ، والوصف الواضح يسرّع الإصلاح.';

  @override
  String get feedbackIdeaIntro =>
      'ما الذي يجعل Gamez أفضل لك؟ نقرأ كل فكرة، سواء كانت لعبة جديدة أو مستوى جديدًا أو تغييرًا بسيطًا.';

  @override
  String get feedbackOtherIntro =>
      'شيء يعجبك، أو لا يعجبك، أو تتمنى لو كان مختلفًا. نقرأ كل رسالة.';

  @override
  String get feedbackProblemHint =>
      'ما اللعبة التي كنت تلعبها، وماذا حدث، وماذا كنت تتوقع أن يحدث؟';

  @override
  String get feedbackIdeaHint => 'ما الذي تود لعبه أو فعله ولا يمكنك اليوم؟';

  @override
  String get feedbackOtherHint => 'رسالتك';

  @override
  String feedbackMinLength(int count) {
    return 'اكتب $count أحرف على الأقل.';
  }

  @override
  String get feedbackPrivacyNote =>
      'تُفتح رسالتك على موقعنا، حيث تضيف اسمك وبريدك الإلكتروني لنتمكن من الرد. لا تضع بيانات شخصية في نص الرسالة نفسه.';

  @override
  String get feedbackIncludeDetails => 'تضمين التفاصيل التقنية';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'تساعدنا على إيجاد السبب أسرع. لا شيء فيها يكشف هويتك.';

  @override
  String get feedbackHideDetails => 'إخفاء التفاصيل';

  @override
  String get feedbackSeeDetails => 'عرض ما يُرسل';

  @override
  String get feedbackProblemThanks =>
      'بلاغك جاهز على موقعنا. أضف اسمك وبريدك هناك واضغط إرسال. نقرأ كل بلاغ ونصلح ما نستطيع بأسرع ما يمكن.';

  @override
  String get feedbackIdeaThanks =>
      'فكرتك جاهزة على موقعنا. أضف اسمك وبريدك هناك واضغط إرسال. نقرأ كل اقتراح ونأخذه بعين الاعتبار عند التخطيط لما سنبنيه.';

  @override
  String get feedbackOtherThanks =>
      'رسالتك جاهزة على موقعنا. أضف اسمك وبريدك هناك واضغط إرسال — نقرأ كل رسالة.';

  @override
  String get feedbackAlmostThere => 'اقتربت';

  @override
  String get feedbackYourReference => 'رقمك المرجعي';

  @override
  String get feedbackReferenceNote =>
      'إنه في عنوان الرسالة. اذكره إذا راسلتنا بشأن هذه الرسالة.';

  @override
  String get commonCopy => 'نسخ';

  @override
  String get commonCopied => 'تم النسخ';

  @override
  String get commonDone => 'تم';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonNewGame => 'لعبة جديدة';

  @override
  String get gameRestartTitle => 'بدء لعبة جديدة؟';

  @override
  String get gameRestartBody => 'سيضيع تقدّمك الحالي.';

  @override
  String get gameHowToPlay => 'طريقة اللعب';

  @override
  String get gameNewGameTooltip => 'لعبة جديدة';

  @override
  String get gameNewPersonalBest => 'رقم قياسي شخصي جديد!';

  @override
  String get howToPlayObjective => 'الهدف';

  @override
  String get howToPlayTips => 'نصائح';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'سودوكو';

  @override
  String get game03Name => 'كاسحة الألغام';

  @override
  String get game04Name => 'الثعبان';

  @override
  String get game05Name => 'تتريس';

  @override
  String get game06Name => 'لغز الخمسة عشر';

  @override
  String get game07Name => 'أربعة في صف';

  @override
  String get game08Name => 'نونوغرام';

  @override
  String get game09Name => 'Wordle';

  @override
  String get game10Name => 'أطفئ الأنوار';

  @override
  String get game11Name => 'العقل المدبر';

  @override
  String get game12Name => 'الإغراق اللوني';

  @override
  String get game13Name => 'التدفّق';

  @override
  String get game14Name => 'سوكوبان';

  @override
  String get game15Name => 'الأنابيب';

  @override
  String get game16Name => 'سايمون يقول';

  @override
  String get game17Name => 'لعبة الذاكرة';

  @override
  String get game18Name => 'معركة السفن';

  @override
  String get game19Name => 'الرجل المشنوق';

  @override
  String get game20Name => 'البحث عن الكلمات';

  @override
  String get game21Name => 'كلمات متقاطعة مصغرة';

  @override
  String get game22Name => 'لغز الثمانية';

  @override
  String get game23Name => 'كاكورو';

  @override
  String get game24Name => 'هيتوري';

  @override
  String get game25Name => 'نوريكابي';

  @override
  String get game26Name => 'سليذرلينك';

  @override
  String get game27Name => 'أكاري';

  @override
  String get game28Name => 'الخيام';

  @override
  String get game29Name => 'شرائح النونوغرام';

  @override
  String get game30Name => 'كين كين';

  @override
  String get game31Name => 'الحساب الحرفي';

  @override
  String get game32Name => 'المربع السحري';

  @override
  String get game33Name => 'البوابات المنطقية';

  @override
  String get game34Name => 'نيم';

  @override
  String get game35Name => 'النقاط والمربعات';

  @override
  String get game36Name => 'إكس أو';

  @override
  String get game37Name => 'غوموكو';

  @override
  String get game38Name => 'ريفرسي';

  @override
  String get game39Name => 'ألغاز الشطرنج';

  @override
  String get game40Name => 'الداما';

  @override
  String get game41Name => 'ماهجونغ سوليتير';

  @override
  String get game42Name => 'سوليتير كلوندايك';

  @override
  String get game43Name => 'فري سيل';

  @override
  String get game44Name => 'سوليتير العنكبوت';

  @override
  String get game45Name => 'المنقلة';

  @override
  String get game46Name => 'أبراج هانوي';

  @override
  String get game47Name => 'المتاهة';

  @override
  String get game48Name => 'أقصر طريق';

  @override
  String get game49Name => 'الجسور';

  @override
  String get game50Name => 'اللغز الثنائي';

  @override
  String get game51Name => 'لغز أينشتاين';

  @override
  String get game52Name => 'معركة النجوم';

  @override
  String get game53Name => 'موازين الحرارة';

  @override
  String get game54Name => 'بينايرو';

  @override
  String get game55Name => 'ناطحات السحاب';

  @override
  String get game56Name => 'فوتوشيكي';

  @override
  String get game57Name => 'هيداتو';

  @override
  String get game58Name => 'نومبريكس';

  @override
  String get game59Name => 'كالكودوكو';

  @override
  String get game60Name => 'سوغورو';

  @override
  String get game61Name => 'المجرات';

  @override
  String get game62Name => 'الين واليانغ';

  @override
  String get game63Name => 'دومينوزا';

  @override
  String get game64Name => 'ماسيو';

  @override
  String get game65Name => 'الجدول';

  @override
  String get game66Name => 'موتشيكورو';

  @override
  String get game67Name => 'شاكاشاكا';

  @override
  String get game68Name => 'لغز المكعبات';

  @override
  String get game69Name => 'تانغرام';

  @override
  String get game70Name => 'البنتومينو';

  @override
  String get game71Name => 'فرز الألوان';

  @override
  String get game72Name => 'فرز الماء';

  @override
  String get game73Name => 'فرز الكرات';

  @override
  String get game74Name => 'سوليتير الأوتاد';

  @override
  String get game75Name => 'هاي-كيو';

  @override
  String get game76Name => 'ساعة الذروة';

  @override
  String get game77Name => 'حرّرني';

  @override
  String get game78Name => 'زحمة الموقف';

  @override
  String get game79Name => 'الأحجية المنطقية';

  @override
  String get game80Name => 'متاهة المرايا';

  @override
  String get game81Name => 'صندوق الليزر';

  @override
  String get game82Name => 'تقاطع الأرقام';

  @override
  String get game83Name => 'سودوكو غير منتظم';

  @override
  String get game84Name => 'سودوكو الأسهم';

  @override
  String get game85Name => 'سودوكو القاتل';

  @override
  String get game86Name => 'الملكات الثماني';

  @override
  String get game87Name => 'جولة الحصان';

  @override
  String get game88Name => 'تلوين الخريطة';

  @override
  String get game89Name => 'مسار أويلر';

  @override
  String get game90Name => 'الثلاثيات';

  @override
  String get game91Name => 'لعبة 24';

  @override
  String get game92Name => 'الرقم المستهدف';

  @override
  String get game93Name => 'خمّن المتتالية';

  @override
  String get game94Name => 'الدخيل';

  @override
  String get game95Name => 'نمط القفل';

  @override
  String get game96Name => 'الدوران الذهني';

  @override
  String get game97Name => 'تحدي ستروب';

  @override
  String get game98Name => 'زمن رد الفعل';

  @override
  String get game99Name => 'فك الشفرة';

  @override
  String get game100Name => 'المتاهة المنزلقة';

  @override
  String get categoryArcade => 'أركيد';

  @override
  String get categoryCard => 'ورق اللعب';

  @override
  String get categoryChess => 'شطرنج';

  @override
  String get categoryCognitive => 'إدراكية';

  @override
  String get categoryDeduction => 'استنتاج';

  @override
  String get categoryFitting => 'تركيب';

  @override
  String get categoryGraph => 'المخططات';

  @override
  String get categoryJumping => 'القفز';

  @override
  String get categoryLogic => 'منطق';

  @override
  String get categoryMatching => 'المطابقة';

  @override
  String get categoryMath => 'رياضيات';

  @override
  String get categoryMemory => 'الذاكرة';

  @override
  String get categoryNavigation => 'التنقل';

  @override
  String get categoryNumber => 'أرقام';

  @override
  String get categoryOptics => 'بصريات';

  @override
  String get categoryPath => 'المسارات';

  @override
  String get categoryPattern => 'الأنماط';

  @override
  String get categoryPuzzle => 'ألغاز';

  @override
  String get categoryRotation => 'التدوير';

  @override
  String get categorySliding => 'الانزلاق';

  @override
  String get categorySorting => 'الفرز';

  @override
  String get categorySpatial => 'مكانية';

  @override
  String get categoryStrategy => 'استراتيجية';

  @override
  String get categoryToggle => 'التبديل';

  @override
  String get categoryTwoPlayer => 'لاعبان';

  @override
  String get categoryWord => 'كلمات';

  @override
  String get game01Description => 'ادمج المربعات حتى تصل إلى 2048.';

  @override
  String get game02Description =>
      'املأ الأرقام 1–9 دون تكرار في الصف أو العمود أو المربع.';

  @override
  String get game03Description => 'اكشف الخانات وضع علامات على الألغام.';

  @override
  String get game04Description => 'كُل وكبُر وتجنّب نفسك.';

  @override
  String get game05Description => 'رصّ القطع المتساقطة وأزل الصفوف.';

  @override
  String get game06Description => 'حرّك المربعات 1–15 حتى تترتب.';

  @override
  String get game07Description => 'أسقط الأقراص لتصل 4 في صف.';

  @override
  String get game08Description => 'املأ الخانات وفق تلميحات الصفوف والأعمدة.';

  @override
  String get game09Description => 'خمّن الكلمة المكونة من 5 أحرف في 6 محاولات.';

  @override
  String get game10Description => 'بدّل الأنوار حتى تطفئها كلها.';

  @override
  String get game11Description => 'خمّن الرمز السري المكون من 4 ألوان.';

  @override
  String get game12Description => 'استحوذ على الشبكة كلها باختيار الألوان.';

  @override
  String get game13Description =>
      'صِل النقاط المتشابهة اللون واملأ كل الخانات.';

  @override
  String get game14Description => 'ادفع الصناديق إلى خانات الهدف.';

  @override
  String get game15Description => 'دوّر الأنابيب لتصل المصدر بالمصرف.';

  @override
  String get game16Description => 'كرّر سلسلة ألوان تزداد طولًا.';

  @override
  String get game17Description => 'اقلب البطاقات وابحث عن الأزواج المتطابقة.';

  @override
  String get game18Description => 'أغرق أسطول العدو.';

  @override
  String get game19Description => 'خمّن الكلمة قبل أن يكتمل رسم المشنوق.';

  @override
  String get game20Description => 'ابحث عن الكلمات المخفية في شبكة الحروف.';

  @override
  String get game21Description => 'حلّ لغز كلمات متقاطعة 5×5.';

  @override
  String get game22Description => 'حرّك 8 مربعات حتى تترتب.';

  @override
  String get game23Description => 'املأ الأرقام لتساوي مجاميعها التلميحات.';

  @override
  String get game24Description => 'ظلّل الخانات لإزالة الأرقام المكررة.';

  @override
  String get game25Description => 'قسّم الشبكة إلى جزر وبحر.';

  @override
  String get game26Description => 'ارسم حلقة مغلقة واحدة تحقق تلميحات الأرقام.';

  @override
  String get game27Description => 'ضع المصابيح لتضيء كل خانة بيضاء.';

  @override
  String get game28Description => 'ضع الخيام بجانب الأشجار دون أن تتلامس.';

  @override
  String get game29Description => 'أعد بناء شكل من 3 ألغاز شرائط.';

  @override
  String get game30Description => 'املأ الشبكة بما يحقق عمليات كل قفص.';

  @override
  String get game31Description => 'اكتشف الرقم الذي يمثله كل حرف.';

  @override
  String get game32Description => 'رتّب الأرقام لتتساوى مجاميع كل الخطوط.';

  @override
  String get game33Description => 'تتبّع البتات عبر بوابات AND/OR/NOT.';

  @override
  String get game34Description => 'أزل القطع بذكاء لتفوز.';

  @override
  String get game35Description => 'أكمل المربعات لتسجّل النقاط.';

  @override
  String get game36Description => 'اصنع ثلاثة في صف.';

  @override
  String get game37Description => 'أول من يصل 5 في صف على لوحة 15×15 يفوز.';

  @override
  String get game38Description => 'اقلب أقراص الخصم لتسيطر على اللوحة.';

  @override
  String get game39Description => 'حلّ ألغاز الكش مات في نقلة ونقلتين.';

  @override
  String get game40Description => 'اقتنص كل قطع الخصم.';

  @override
  String get game41Description => 'أزل أزواج القطع الحرة المتطابقة.';

  @override
  String get game42Description =>
      'ابنِ أربع قواعد حسب النوع من الآص إلى الملك.';

  @override
  String get game43Description => 'أزل كل الأوراق مستخدمًا أربع خانات حرة.';

  @override
  String get game44Description => 'كوّن تسلسلات كاملة من نوع واحد وأزلها.';

  @override
  String get game45Description => 'وزّع الحصى لتملأ مخزنك.';

  @override
  String get game46Description => 'انقل كومة الأقراص إلى وتد آخر.';

  @override
  String get game47Description => 'اعبر متاهة تُنشأ عشوائيًا.';

  @override
  String get game48Description => 'شاهد BFS وA* وهما يجدان أقصر طريق.';

  @override
  String get game49Description => 'صِل الجزر بالعدد الصحيح من الجسور.';

  @override
  String get game50Description => 'املأ الأصفار والآحاد بتوازن ودون تكرار.';

  @override
  String get game51Description => 'استنتج من التلميحات صاحب السمكة.';

  @override
  String get game52Description => 'ضع نجمتين في كل صف وعمود ومنطقة.';

  @override
  String get game53Description =>
      'املأ موازين الحرارة وفق أعداد الصفوف والأعمدة.';

  @override
  String get game54Description => 'لغز ثنائي 6×6 بقواعد التوازن.';

  @override
  String get game55Description =>
      'املأ الارتفاعات لتطابق تلميحات الرؤية من الأطراف.';

  @override
  String get game56Description => 'املأ الأرقام بما يحقق علامات التفاوت.';

  @override
  String get game57Description => 'ضع أرقامًا متتالية متجاورة ولو قطريًا.';

  @override
  String get game58Description =>
      'ضع أرقامًا متتالية متجاورة أفقيًا أو رأسيًا.';

  @override
  String get game59Description => 'عمليات الأقفاص دون تكرار الأرقام.';

  @override
  String get game60Description =>
      'املأ المناطق من 1 إلى N دون أرقام متماثلة متجاورة.';

  @override
  String get game61Description => 'كوّن مناطق متناظرة دورانيًا حول النقاط.';

  @override
  String get game62Description =>
      'لوّن الخانات بالأسود والأبيض؛ ويبقى كل لون متصلًا.';

  @override
  String get game63Description =>
      'اكتشف ترتيب قطع الدومينو المخفي في شبكة الأرقام.';

  @override
  String get game64Description =>
      'ارسم حلقة تتبع قواعد الدوائر البيضاء والسوداء.';

  @override
  String get game65Description =>
      'ظلّل الخانات ليجري الماء؛ وتلميحات الزوايا تحدد التظليل.';

  @override
  String get game66Description =>
      'كوّن جزرًا مستطيلة في كل منها رقم يساوي حجمها.';

  @override
  String get game67Description => 'ضع مثلثات تكوّن مستطيلات بيضاء.';

  @override
  String get game68Description => 'اسحب القطع لتملأ الصفوف على شبكة 10×10.';

  @override
  String get game69Description => 'رتّب القطع السبع لتملأ شكلًا ظلّيًا.';

  @override
  String get game70Description => 'ضع قطع البنتومينو الاثنتي عشرة في مستطيل.';

  @override
  String get game71Description => 'اسكب السائل لتفرز كل أنبوب حسب اللون.';

  @override
  String get game72Description => 'افرز أنابيب من 4 طبقات من السائل الملوّن.';

  @override
  String get game73Description => 'انقل الكرات لتفرز كل أنبوب حسب اللون.';

  @override
  String get game74Description => 'اقفز بالأوتاد حتى يبقى واحد في المنتصف.';

  @override
  String get game75Description => 'نسخة من سوليتير الأوتاد على لوحة ماسية.';

  @override
  String get game76Description =>
      'حرّك السيارات لتحرّر السيارة الحمراء من الزحام.';

  @override
  String get game77Description => 'حرّك القطع لتفتح الطريق لقطعة الخروج.';

  @override
  String get game78Description => 'أخرج السيارات من الموقف.';

  @override
  String get game79Description => 'دوّر القطع لتتطابق كل الحواف المشتركة.';

  @override
  String get game80Description => 'ضع المرايا لتوجّه شعاع الليزر إلى الأهداف.';

  @override
  String get game81Description =>
      'استنتج المرايا المخفية من نقاط دخول الليزر وخروجه.';

  @override
  String get game82Description =>
      'احذف الأرقام لتبقى الصفوف والأعمدة بلا تكرار وبالمجاميع المطلوبة.';

  @override
  String get game83Description => 'سودوكو بمناطق غير منتظمة الشكل.';

  @override
  String get game84Description =>
      'سودوكو تساوي فيه أرقام السهم الرقم في دائرته.';

  @override
  String get game85Description => 'سودوكو بمجاميع للأقفاص.';

  @override
  String get game86Description => 'ضع N ملكات دون أن تهاجم إحداها الأخرى.';

  @override
  String get game87Description => 'زُر كل خانة مرة واحدة فقط بالحصان.';

  @override
  String get game88Description =>
      'لوّن خريطة بأربعة ألوان دون تشابه المتجاورات.';

  @override
  String get game89Description => 'ارسم كل الحواف مرة واحدة دون رفع القلم.';

  @override
  String get game90Description =>
      'اعثر على 3 بطاقات كل صفة فيها متماثلة كلها أو مختلفة كلها.';

  @override
  String get game91Description =>
      'استخدم 4 أرقام والعمليات الحسابية لتصل إلى 24.';

  @override
  String get game92Description => 'اجمع 6 أرقام لتصل إلى هدف من 3 خانات.';

  @override
  String get game93Description => 'توقّع الحد التالي في متتالية الأرقام.';

  @override
  String get game94Description => 'المس العنصر الذي لا ينتمي إلى البقية.';

  @override
  String get game95Description => 'احفظ نمطًا على شبكة النقاط وأعد رسمه.';

  @override
  String get game96Description => 'حدّد الشكل المُدار بشكل صحيح.';

  @override
  String get game97Description => 'المس لون الخط وتجاهل معنى الكلمة.';

  @override
  String get game98Description => 'المس الوميض بأسرع ما يمكن.';

  @override
  String get game99Description => 'فكّ شفرة عبارات مكتوبة بشفرة الاستبدال.';

  @override
  String get game100Description => 'دحرج كرة عبر المتاهة بالسحب.';

  @override
  String get commonScore => 'النقاط';

  @override
  String get commonBest => 'الأفضل';

  @override
  String get commonKeepPlaying => 'تابع اللعب';

  @override
  String get commonNoMovesLeft => 'لا توجد حركات متبقية';

  @override
  String commonFinalScore(Object score) {
    return 'النتيجة النهائية: $score';
  }

  @override
  String get commonBoardSize => 'حجم اللوحة';

  @override
  String get commonDifficulty => 'الصعوبة';

  @override
  String get commonEasy => 'سهل';

  @override
  String get commonMedium => 'متوسط';

  @override
  String get commonHard => 'صعب';

  @override
  String get commonTime => 'الوقت';

  @override
  String get commonMoves => 'الحركات';

  @override
  String get commonLevel => 'المستوى';

  @override
  String get commonPause => 'إيقاف مؤقت';

  @override
  String get commonPlay => 'العب';

  @override
  String get commonStart => 'ابدأ';

  @override
  String get commonGameOver => 'انتهت اللعبة';

  @override
  String get commonYouWin => 'لقد فزت!';

  @override
  String get commonDrawBoardFull => 'تعادل — امتلأت اللوحة';

  @override
  String commonCellAt(Object col, Object row) {
    return 'الصف $row، العمود $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell، $state';
  }

  @override
  String get commonEmpty => 'فارغة';

  @override
  String commonSolvedInTime(Object time) {
    return 'حُلّت في $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حُلّت في $count حركة',
      many: 'حُلّت في $count حركة',
      few: 'حُلّت في $count حركات',
      two: 'حُلّت في حركتين',
      one: 'حُلّت في حركة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'أظهر تلميحًا';

  @override
  String get commonRetryPuzzle => 'أعد محاولة هذا اللغز';

  @override
  String get commonErase => 'مسح';

  @override
  String get commonDelete => 'حذف';

  @override
  String get commonYou => 'أنت';

  @override
  String get commonAi => 'الحاسوب';

  @override
  String get commonAiDifficulty => 'صعوبة الحاسوب';

  @override
  String get commonAiThinking => 'الحاسوب يفكر…';

  @override
  String get commonTapNewGame => 'اضغط «لعبة جديدة» لتلعب مجددًا.';

  @override
  String get commonMistakes => 'الأخطاء';

  @override
  String get commonSolved => 'المحلولة';

  @override
  String get commonStreak => 'السلسلة';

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
    return '$size×$size — أسهل';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — أصعب';
  }

  @override
  String get g01Objective => 'ادمج المربعات لتصنع مربعًا قيمته 2048.';

  @override
  String get g01Rule1 =>
      'اسحب (أو استخدم الأسهم) لتحريك كل المربعات في اتجاه واحد.';

  @override
  String get g01Rule2 => 'يندمج مربعان يحملان الرقم نفسه في مربع قيمته الضعف.';

  @override
  String get g01Rule3 => 'يظهر 2 أو 4 جديد بعد كل حركة تغيّر اللوحة.';

  @override
  String get g01Rule4 => 'تنتهي اللعبة عندما تمتلئ اللوحة ولا يبقى دمج ممكن.';

  @override
  String get g01Tip1 => 'أبقِ أكبر مربع في زاوية وابنِ صفًّا نحوه.';

  @override
  String get g01Tip2 => 'تجنّب السحب في الاتجاه الذي يبعد أكبر مربع لديك.';

  @override
  String g01Reached(Object tile) {
    return 'لقد وصلت إلى $tile!';
  }

  @override
  String get g01KeepGoing => 'تابع لتحصل على نتيجة أعلى.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size حتى $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size حتى $target — أصعب';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size حتى $target — مساحة أكبر';
  }

  @override
  String get g01Footer => 'اسحب لتحريك المربعات.';

  @override
  String get g02Objective =>
      'املأ كل خانة فارغة بحيث يحتوي كل صف وعمود ومربع 3×3 على الأرقام من 1 إلى 9 مرة واحدة فقط.';

  @override
  String get g02Rule1 => 'المس خانة لتحددها، ثم المس رقمًا لتملأها.';

  @override
  String get g02Rule2 =>
      'المس الرقم نفسه مرة أخرى — أو استخدم زر المسح — لتفريغ الخانة.';

  @override
  String get g02Rule3 => 'تظهر الأرقام المعطاة بخط عريض ولا يمكن تغييرها.';

  @override
  String get g02Rule4 => 'تُبرز الأرقام المكررة لتسهل ملاحظة الأخطاء.';

  @override
  String get g02Tip1 =>
      'ابحث عن صفوف أو أعمدة أو مربعات فيها ثمانية أرقام بالفعل.';

  @override
  String get g02Tip2 =>
      'إن علقت فاستخدم تلميحًا — فهو يملأ خانة واحدة بشكل صحيح.';

  @override
  String get g02RevealCell => 'اكشف خانة واحدة';

  @override
  String g02CellsLeft(Object count) {
    return 'المتبقي $count';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'استخدمت $count تلميح — حُلّ دون تلميحات لتسجّل رقمًا قياسيًا.',
      many: 'استخدمت $count تلميحًا — حُلّ دون تلميحات لتسجّل رقمًا قياسيًا.',
      few: 'استخدمت $count تلميحات — حُلّ دون تلميحات لتسجّل رقمًا قياسيًا.',
      two: 'استخدمت تلميحين — حُلّ دون تلميحات لتسجّل رقمًا قياسيًا.',
      one: 'استخدمت تلميحًا واحدًا — حُلّ دون تلميحات لتسجّل رقمًا قياسيًا.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => 'اكشف كل خانة لا تخفي لغمًا.';

  @override
  String get g03Rule1 => 'المس خانة لتكشفها. اللمسة الأولى آمنة دائمًا.';

  @override
  String get g03Rule2 => 'يخبرك الرقم بعدد الألغام الملاصقة لتلك الخانة.';

  @override
  String get g03Rule3 => 'اضغط مطولًا على خانة لتضع علمًا على لغم محتمل.';

  @override
  String get g03Rule4 =>
      'المس رقمًا مكشوفًا وُضعت أعلام على كل ألغامه لتكشف الباقي.';

  @override
  String get g03Rule5 => 'إذا كشفت لغمًا انتهت الجولة.';

  @override
  String get g03Tip1 =>
      'ابدأ من المنتصف — اللمسة الأولى تكشف منطقة كاملة دائمًا.';

  @override
  String get g03Tip2 =>
      'إذا لامس الرقم \"1\" خانة مخفية واحدة فقط فتلك الخانة لغم.';

  @override
  String g03ClearedIn(Object time) {
    return 'طُهّرت في $time';
  }

  @override
  String get g03HitMine => 'لقد أصبت لغمًا';

  @override
  String get g03MinesShown => 'تظهر الألغام المتبقية باللون الأحمر.';

  @override
  String get g03Mines => 'الألغام';

  @override
  String get g03Reveal => 'اكشف';

  @override
  String get g03Flag => 'علم';

  @override
  String get g03Flagged => 'عليها علم';

  @override
  String get g03Hidden => 'مخفية';

  @override
  String get g03Mine => 'لغم';

  @override
  String get g04Objective => 'كُل أكبر قدر ممكن من الطعام دون أن تصطدم.';

  @override
  String get g04Rule1 => 'اسحب، أو استخدم الأسهم، لتوجيه الثعبان.';

  @override
  String get g04Rule2 => 'كل قطعة طعام تمنح 10 نقاط وتطيل الثعبان.';

  @override
  String get g04Rule3 => 'يزداد الثعبان سرعة كلما طال.';

  @override
  String get g04Rule4 => 'الاصطدام بجدار أو بجسمك ينهي الجولة.';

  @override
  String get g04Tip1 => 'يمكنك تتبع ذيلك بأمان — فهو يبتعد عن طريقك.';

  @override
  String get g04Tip2 => 'في البداية التزم بالحواف واترك المنتصف فارغًا.';

  @override
  String get g04Perfect => 'جولة مثالية — ملأت اللوحة!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'الطول $length · النقاط $score';
  }

  @override
  String get g04Length => 'الطول';

  @override
  String get g04FooterRunning => 'اسحب للتوجيه.';

  @override
  String get g04FooterIdle => 'اسحب أو اضغط العب لتبدأ.';

  @override
  String get g05Objective =>
      'أزل أكبر عدد من الصفوف قبل أن تصل الكومة إلى الأعلى.';

  @override
  String get g05Rule1 => 'اسحب يمينًا أو يسارًا لتحريك القطعة، والمس لتدويرها.';

  @override
  String get g05Rule2 => 'اسحب لأسفل لإسقاط القطعة فورًا.';

  @override
  String get g05Rule3 => 'املأ صفًّا كاملًا لتزيله وتكسب نقاطًا.';

  @override
  String get g05Rule4 => 'إزالة عدة صفوف دفعة واحدة تمنح نقاطًا أكثر بكثير.';

  @override
  String get g05Rule5 => 'كل عشرة صفوف يرتفع المستوى وتسقط القطع أسرع.';

  @override
  String get g05Tip1 => 'يوضح الإطار الباهت مكان هبوط القطعة.';

  @override
  String get g05Tip2 => 'احتفظ بقطعة لا يمكنك وضعها الآن واستعدها لاحقًا.';

  @override
  String get g05Tip3 =>
      'اترك عمودًا فارغًا لقطعة طويلة لتزيل أربعة صفوف دفعة واحدة.';

  @override
  String get g05Lines => 'الصفوف';

  @override
  String get g05ToppedOut => 'وصلت الكومة إلى الأعلى';

  @override
  String g05LinesLevel(Object level, Object lines) {
    return 'الصفوف: $lines · المستوى: $level';
  }

  @override
  String get g05FieldRunning =>
      'ساحة اللعب. المس للتدوير، واسحب للتحريك أو الإسقاط.';

  @override
  String get g05FieldIdle => 'ساحة اللعب. المس لتبدأ.';

  @override
  String get g05Hold => 'احتفاظ';

  @override
  String get g05Next => 'التالية';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: فارغة';
  }

  @override
  String g05SlotPiece(Object piece, Object slot) {
    return '$slot: القطعة $piece';
  }

  @override
  String get g05MoveLeft => 'تحريك لليسار';

  @override
  String get g05Rotate => 'تدوير';

  @override
  String get g05HardDrop => 'إسقاط فوري';

  @override
  String get g05MoveRight => 'تحريك لليمين';

  @override
  String get g06Objective =>
      'حرّك المربعات حتى تُقرأ من 1 إلى 15 والفراغ في الأخير.';

  @override
  String get g06Rule1 => 'المس أي مربع في صف الفراغ أو عموده.';

  @override
  String get g06Rule2 =>
      'ينزلق الصف أو العمود كله بين المربع والفراغ دفعة واحدة.';

  @override
  String get g06Rule3 => 'تُبرز المربعات الموجودة في مكانها الصحيح.';

  @override
  String get g06Tip1 =>
      'رتّب الصف العلوي أولًا، ثم العمود الأيسر، واتجه إلى الداخل.';

  @override
  String get g06Tip2 => 'كل لوحة تُوزّع قابلة للحل بالتأكيد.';

  @override
  String get g06Placed => 'في مكانها';

  @override
  String get g06Footer => 'المس مربعًا بارزًا لتحريكه.';

  @override
  String g06Tile(Object col, Object row, Object value) {
    return 'المربع $value، الصف $row، العمود $col';
  }

  @override
  String g06TileMovable(Object col, Object row, Object value) {
    return 'المربع $value، الصف $row، العمود $col، يمكن تحريكه';
  }

  @override
  String get g07Objective => 'اصنع صفًّا من أربعة أقراص لك قبل الحاسوب.';

  @override
  String get g07Rule1 => 'المس عمودًا لتسقط فيه قرصًا.';

  @override
  String get g07Rule2 => 'تتراكم الأقراص من الأسفل إلى الأعلى.';

  @override
  String get g07Rule3 => 'أربعة في صف تفوز — أفقيًا أو رأسيًا أو قطريًا.';

  @override
  String get g07Rule4 => 'إذا امتلأت اللوحة دون صف فهو تعادل.';

  @override
  String get g07Tip1 => 'العمود الأوسط يدخل في أكبر عدد من الصفوف الرابحة.';

  @override
  String get g07Tip2 => 'ابحث عن حركة تمنحك تهديدين في وقت واحد.';

  @override
  String get g07FourInRow => 'أربعة في صف.';

  @override
  String get g07AiWins => 'فاز الحاسوب';

  @override
  String get g07TryCentre => 'جرّب العمود الأوسط في المرة القادمة.';

  @override
  String get g07YourTurn => 'دورك — المس عمودًا لتسقط قرصًا.';

  @override
  String g07ColumnDrop(Object col) {
    return 'العمود $col، المس للإسقاط';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'العمود $col، ممتلئ';
  }

  @override
  String get g08Objective => 'املأ الخانات التي تكوّن الصورة المخفية.';

  @override
  String get g08Rule1 =>
      'تسرد الأرقام بجوار كل صف أو عمود مجموعات الخانات المملوءة بالترتيب.';

  @override
  String get g08Rule2 =>
      'التلميح \"3 1\" يعني ثلاث خانات مملوءة، ثم فراغ واحد على الأقل، ثم خانة مملوءة.';

  @override
  String get g08Rule3 => 'المس خانة لتملأها، والمسها ثانية لتفرغها.';

  @override
  String get g08Rule4 =>
      'استخدم وضع الإشارة × لتعليم الخانات التي تعرف أنها فارغة.';

  @override
  String get g08Rule5 => 'يبهت التلميح عندما يطابقه الصف.';

  @override
  String get g08Tip1 =>
      'ابدأ بأطول التلميحات — فلها أقل عدد من المواضع الممكنة.';

  @override
  String get g08Tip2 => 'يمكن حل كل لغز بالاستنتاج؛ لا حاجة إلى التخمين أبدًا.';

  @override
  String get g08ClearMarks => 'مسح العلامات';

  @override
  String get g08Left => 'المتبقي';

  @override
  String get g08Complete => 'اكتملت الصورة!';

  @override
  String get g08NoMistakes => 'حُلّ دون خطأ واحد.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خطأ أثناء الحل.',
      many: '$count خطأً أثناء الحل.',
      few: '$count أخطاء أثناء الحل.',
      two: 'خطآن أثناء الحل.',
      one: 'خطأ واحد أثناء الحل.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'ملء';

  @override
  String get g08Cross => 'إشارة ×';

  @override
  String get g08Filled => 'مملوءة';

  @override
  String get g08Crossed => 'عليها ×';

  @override
  String get g09Objective =>
      'خمّن الكلمة المخفية المكوّنة من خمسة أحرف في ست محاولات.';

  @override
  String get g09Rule1 => 'اكتب كلمة من خمسة أحرف واضغط إدخال لإرسالها.';

  @override
  String get g09Rule2 => 'الخانة الخضراء تعني أن الحرف صحيح وفي مكانه.';

  @override
  String get g09Rule3 =>
      'الخانة الصفراء تعني أن الحرف موجود في الكلمة لكن في مكان آخر.';

  @override
  String get g09Rule4 => 'الخانة الرمادية تعني أن الحرف غير موجود في الكلمة.';

  @override
  String get g09Rule5 => 'تتلوّن لوحة المفاتيح كلما عرفت حال كل حرف.';

  @override
  String get g09Rule6 =>
      'الوضع الصعب (اللهب، قبل محاولتك الأولى): يجب استخدام كل تلميح ظهر لك — تبقى الحروف الخضراء في أماكنها وتظهر الصفراء.';

  @override
  String get g09Tip1 => 'ابدأ بكلمة غنية بحروف العلة والحروف الشائعة.';

  @override
  String get g09Tip2 => 'الحرف المكرر يُعلَّم بعدد مرات وجوده في الإجابة فقط.';

  @override
  String get g09HardOn => 'الوضع الصعب: يجب استخدام التلميحات الظاهرة';

  @override
  String get g09HardOff => 'الوضع الصعب متوقف';

  @override
  String get g09TooShort => 'الأحرف غير كافية';

  @override
  String get g09NotAWord => 'ليست في قائمة الكلمات';

  @override
  String get g09RoundOver => 'انتهت الجولة';

  @override
  String get g09UseHints => 'استخدم التلميحات';

  @override
  String g09MustPlace(Object letter, Object position) {
    return 'يجب أن يكون الحرف رقم $position هو $letter.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'يجب أن تحتوي الكلمة على $letter.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حُلّت في $count محاولة',
      many: 'حُلّت في $count محاولة',
      few: 'حُلّت في $count محاولات',
      two: 'حُلّت في محاولتين',
      one: 'حُلّت من المحاولة الأولى',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'السلسلة: $count';
  }

  @override
  String get g09NextWord => 'الكلمة التالية';

  @override
  String g09WordWas(Object word) {
    return 'كانت الكلمة $word';
  }

  @override
  String get g09StreakReset => 'عادت سلسلتك إلى الصفر.';

  @override
  String get g09TryAnother => 'جرّب كلمة أخرى';

  @override
  String get g09HardModeOnTooltip => 'الوضع الصعب مفعّل';

  @override
  String get g09HardModeTooltip => 'الوضع الصعب (قبل محاولتك الأولى)';

  @override
  String get g09Tries => 'المحاولات';

  @override
  String get g09Correct => 'صحيح';

  @override
  String get g09WrongPlace => 'في مكان خاطئ';

  @override
  String get g09NotInWord => 'ليس في الكلمة';

  @override
  String get g09NotSubmitted => 'لم تُرسل';

  @override
  String get g09Enter => 'إدخال';

  @override
  String get g10Objective => 'أطفئ كل الأنوار.';

  @override
  String get g10Rule1 => 'لمس ضوء يبدّل حالته وحالة الأضواء الأربعة المجاورة.';

  @override
  String get g10Rule2 => 'لا تتأثر الأضواء المجاورة قطريًا.';

  @override
  String get g10Rule3 => 'الضغط على الضوء نفسه مرتين يلغي أثره.';

  @override
  String get g10Rule4 => 'كل لغز يُوزّع قابل للحل.';

  @override
  String get g10Tip1 =>
      'اعمل من الأعلى إلى الأسفل: أطفئ الصف العلوي ثم استخدم الصف الذي تحته.';

  @override
  String get g10Tip2 => 'الترتيب لا يهم — المهم أي الأضواء تضغط وكم مرة.';

  @override
  String get g10Lit => 'مضاءة';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُطفئت كل الأنوار في $count حركة',
      many: 'أُطفئت كل الأنوار في $count حركة',
      few: 'أُطفئت كل الأنوار في $count حركات',
      two: 'أُطفئت كل الأنوار في حركتين',
      one: 'أُطفئت كل الأنوار في حركة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'المس ضوءًا لتبدّله مع جيرانه.';

  @override
  String get g10On => 'مضاء';

  @override
  String get g10Off => 'مطفأ';
}
