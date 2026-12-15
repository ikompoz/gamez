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
}
