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
  String get game05Name => 'الكتل المتساقطة';

  @override
  String get game06Name => 'لغز الخمسة عشر';

  @override
  String get game07Name => 'أربعة في صف';

  @override
  String get game08Name => 'نونوغرام';

  @override
  String get game09Name => 'خمّن الكلمة';

  @override
  String get game10Name => 'أطفئ الأنوار';

  @override
  String get game11Name => 'كاسر الشيفرة';

  @override
  String get game12Name => 'الإغراق اللوني';

  @override
  String get game13Name => 'التدفّق';

  @override
  String get game14Name => 'سوكوبان';

  @override
  String get game15Name => 'الأنابيب';

  @override
  String get game16Name => 'صدى الألوان';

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
  String get game30Name => 'أقفاص الحساب';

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
  String get game75Name => 'أوتاد المعيّن';

  @override
  String get game76Name => 'ساعة الذروة';

  @override
  String get game77Name => 'هروب القطعة';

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
  String commonCellAt(Object row, Object col) {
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
  String commonLevelWithSize(Object level, Object rows, Object cols) {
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
  String g05LinesLevel(Object lines, Object level) {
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
  String g05SlotPiece(Object slot, Object piece) {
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
  String g06Tile(Object value, Object row, Object col) {
    return 'المربع $value، الصف $row، العمود $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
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
  String g09MustPlace(Object position, Object letter) {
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

  @override
  String get commonColorBlue => 'أزرق';

  @override
  String get commonColorYellow => 'أصفر';

  @override
  String get commonColorGreen => 'أخضر';

  @override
  String get commonColorRed => 'أحمر';

  @override
  String get commonColorPurple => 'بنفسجي';

  @override
  String get commonColorCyan => 'سماوي';

  @override
  String get commonColorPink => 'وردي';

  @override
  String get commonColorOrange => 'برتقالي';

  @override
  String get commonColorLime => 'ليموني';

  @override
  String get commonColorNavy => 'كحلي';

  @override
  String get commonNormal => 'عادي';

  @override
  String get commonUndo => 'تراجع';

  @override
  String get commonRestart => 'إعادة البدء';

  @override
  String get commonNewPuzzle => 'لغز جديد';

  @override
  String get commonNextPuzzle => 'اللغز التالي';

  @override
  String get commonNextLevel => 'المستوى التالي';

  @override
  String get commonPlayAgain => 'العب مجددًا';

  @override
  String get commonChooseLevel => 'اختر المستوى';

  @override
  String get commonPairs => 'الأزواج';

  @override
  String get commonFound => 'تم العثور';

  @override
  String get commonWins => 'الانتصارات';

  @override
  String commonBestTime(Object time) {
    return 'أفضل وقت: $time';
  }

  @override
  String get commonOutOfMoves => 'نفدت الحركات';

  @override
  String get commonDirUp => 'أعلى';

  @override
  String get commonDirDown => 'أسفل';

  @override
  String get commonDirLeft => 'يسار';

  @override
  String get commonDirRight => 'يمين';

  @override
  String get g11Objective =>
      'اكتشف الرمز السري المكوّن من أربعة ألوان خلال عشر محاولات.';

  @override
  String get g11Rule1 => 'اضغط على خانة لتحديدها، ثم اضغط على لون لوضعه فيها.';

  @override
  String get g11Rule2 => 'أرسل التخمين عندما تمتلئ الخانات الأربع.';

  @override
  String get g11Rule3 => 'الوتد المملوء يعني لونًا صحيحًا في المكان الصحيح.';

  @override
  String get g11Rule4 => 'الوتد المجوّف يعني لونًا صحيحًا في مكان خاطئ.';

  @override
  String get g11Rule5 =>
      'ترتيب الأوتاد لا يدل على الخانة التي يشير إليها كل وتد.';

  @override
  String get g11Tip1 => 'ابدأ بمعرفة الألوان الموجودة في الرمز، ثم رتّبها.';

  @override
  String get g11Tip2 => 'التلميح يملأ تخمينًا يتوافق مع كل ما تعرفه.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · $colors ألوان';
  }

  @override
  String get g11SuggestGuess => 'اقترح تخمينًا';

  @override
  String get g11Tries => 'المحاولات';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فُكّ الرمز في $count محاولة',
      many: 'فُكّ الرمز في $count محاولة',
      few: 'فُكّ الرمز في $count محاولات',
      two: 'فُكّ الرمز في محاولتين',
      one: 'فُكّ الرمز في محاولة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'نفدت المحاولات';

  @override
  String g11CodeWas(Object code) {
    return 'كان الرمز: $code.';
  }

  @override
  String get g11EmptySlot => 'خانة فارغة';

  @override
  String get g11FilledSlot => 'خانة ممتلئة';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return 'في المكان: $exact، في غير مكانه: $misplaced';
  }

  @override
  String get g11Submit => 'أرسل التخمين';

  @override
  String get g12Objective => 'اغمر اللوحة كلها بلون واحد قبل أن تنفد حركاتك.';

  @override
  String get g12Rule1 => 'تبدأ منطقتك من الزاوية العلوية اليسرى.';

  @override
  String get g12Rule2 => 'اختر لونًا لإعادة تلوين منطقتك كلها.';

  @override
  String get g12Rule3 => 'أي خلايا ملاصقة بذلك اللون تنضم إلى منطقتك.';

  @override
  String get g12Rule4 =>
      'تتصل الخلايا أعلى وأسفل ويمينًا ويسارًا فقط، لا قطريًا.';

  @override
  String get g12Tip1 => 'يبيّن كل لون عدد الخلايا التي سيكسبها لك.';

  @override
  String get g12Tip2 => 'أكبر مكسب فوري ليس دائمًا أفضل حركة على المدى البعيد.';

  @override
  String get g12PlayBestMove => 'العب أفضل حركة';

  @override
  String get g12Claimed => 'المستحوذ عليه';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'غُمرت اللوحة في $count حركة',
      many: 'غُمرت اللوحة في $count حركة',
      few: 'غُمرت اللوحة في $count حركات',
      two: 'غُمرت اللوحة في حركتين',
      one: 'غُمرت اللوحة في حركة واحدة',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return 'تبقّى $count.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return 'تم الاستحواذ على $percent٪.';
  }

  @override
  String get g12CurrentColour => 'اللون الحالي';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يكسب $count خلية',
      many: 'يكسب $count خلية',
      few: 'يكسب $count خلايا',
      two: 'يكسب خليتين',
      one: 'يكسب خلية واحدة',
      zero: 'لا يكسب خلايا',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective => 'صِل كل نقطتين متطابقتين واملأ كل المربعات.';

  @override
  String get g13Rule1 => 'اسحب من نقطة إلى شريكتها لترسم أنبوبًا.';

  @override
  String get g13Rule2 => 'لا تتقاطع الأنابيب؛ الرسم فوق أنبوب آخر يقطعه.';

  @override
  String get g13Rule3 => 'اسحب للخلف على الأنبوب لتتراجع عن جزء منه.';

  @override
  String get g13Rule4 => 'لا يُحلّ اللغز إلا عندما تُغطّى كل المربعات.';

  @override
  String get g13Tip1 => 'ابدأ بالنقاط في الزوايا وعلى الحواف؛ فطرقها أقل.';

  @override
  String get g13Tip2 =>
      'إذا لم يكن بوسع غير لون واحد الوصول إلى مربع، فعلى ذلك اللون أن يمر به.';

  @override
  String get g13ClearAll => 'امسح كل الأنابيب';

  @override
  String get g13Filled => 'المملوءة';

  @override
  String get g13Won => 'اتصلت كل الأنابيب';

  @override
  String g13WonDetail(Object count) {
    return 'امتلأت اللوحة بـ $count ألوان.';
  }

  @override
  String get g13Hint => 'اسحب من نقطة إلى النقطة المطابقة لها.';

  @override
  String get g14Objective => 'ادفع كل صندوق إلى مربع هدف مُعلَّم.';

  @override
  String get g14Rule1 => 'اسحب أو استخدم مفاتيح الأسهم للمشي.';

  @override
  String get g14Rule2 => 'المشي نحو صندوق يدفعه مربعًا واحدًا.';

  @override
  String get g14Rule3 => 'يمكنك الدفع فقط لا السحب، وصندوقًا واحدًا في كل مرة.';

  @override
  String get g14Rule4 =>
      'الصندوق المحاط بجدارين على جانبين متجاورين لا يتحرك أبدًا.';

  @override
  String get g14Tip1 => 'الصناديق المدفوعة إلى زاوية تعلق، وستنبّهك اللعبة.';

  @override
  String get g14Tip2 => 'تراجع بحرية؛ التخطيط المسبق أفضل من التخمين.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اكتمل المستوى في $count حركة',
      many: 'اكتمل المستوى في $count حركة',
      few: 'اكتمل المستوى في $count حركات',
      two: 'اكتمل المستوى في حركتين',
      one: 'اكتمل المستوى في حركة واحدة',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دفعة.',
      many: '$count دفعة.',
      few: '$count دفعات.',
      two: 'دفعتان.',
      one: 'دفعة واحدة.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'علق صندوق في زاوية';

  @override
  String get g14StuckDetail => 'تراجع، أو أعد بدء المستوى.';

  @override
  String get g14Boxes => 'الصناديق';

  @override
  String get g14Done => 'المُنجَز';

  @override
  String get g14Wall => 'جدار';

  @override
  String get g14You => 'أنت';

  @override
  String get g14YouOnGoal => 'أنت، على هدف';

  @override
  String get g14Box => 'صندوق';

  @override
  String get g14BoxOnGoal => 'صندوق، على هدف';

  @override
  String get g14Goal => 'هدف';

  @override
  String get g14Floor => 'أرضية';

  @override
  String get g14LevelFirstSteps => 'الخطوات الأولى';

  @override
  String get g14LevelTwoBoxes => 'صندوقان';

  @override
  String get g14LevelCornerStore => 'متجر الزاوية';

  @override
  String get g14LevelSideBySide => 'جنبًا إلى جنب';

  @override
  String get g14LevelCorridor => 'الممر';

  @override
  String get g14LevelCrossing => 'التقاطع';

  @override
  String get g14LevelThreeInARow => 'ثلاثة في صف';

  @override
  String get g14LevelAroundTheBlock => 'حول المبنى';

  @override
  String get g14LevelPantry => 'المخزن';

  @override
  String get g14LevelZigZag => 'متعرّج';

  @override
  String get g14LevelFourCorners => 'الزوايا الأربع';

  @override
  String get g14LevelWarehouse => 'المستودع';

  @override
  String get g15Objective => 'أدِر الأنابيب حتى تتصل كل قطعة بالمصدر.';

  @override
  String get g15Rule1 => 'اضغط على قطعة لتدويرها ربع دورة باتجاه عقارب الساعة.';

  @override
  String get g15Rule2 => 'يتدفق الماء من الزاوية العلوية اليسرى.';

  @override
  String get g15Rule3 => 'الأنابيب الممتلئة تتوهج، والجافة تبقى باهتة.';

  @override
  String get g15Rule4 =>
      'يُحلّ اللغز عندما يصل الماء إلى كل قطعة ولا يبقى أنبوب مفتوحًا.';

  @override
  String get g15Tip1 =>
      'ابدأ من المصدر واتجه للخارج؛ القطعة التي وصلها الماء قد استقرّت.';

  @override
  String get g15Tip2 => 'قطع الزوايا والحواف لها اتجاهات صالحة أقل.';

  @override
  String get g15FixTile => 'أصلح قطعة واحدة';

  @override
  String get g15Turns => 'الدورات';

  @override
  String get g15Fed => 'وصلها الماء';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اكتملت الشبكة في $count دورة',
      many: 'اكتملت الشبكة في $count دورة',
      few: 'اكتملت الشبكة في $count دورات',
      two: 'اكتملت الشبكة في دورتين',
      one: 'اكتملت الشبكة في دورة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'اضغط على قطعة لتدويرها.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'مفتوح نحو $sides، $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'المصدر، مفتوح نحو $sides، $state';
  }

  @override
  String get g15Flowing => 'يجري فيه الماء';

  @override
  String get g15Dry => 'جاف';

  @override
  String get g16Objective => 'كرّر تسلسل الألوان. يزداد لونًا واحدًا كل جولة.';

  @override
  String get g16Rule1 => 'راقب الأزرار وهي تضيء بالترتيب.';

  @override
  String get g16Rule2 => 'اضغط عليها بالترتيب نفسه.';

  @override
  String get g16Rule3 => 'زر واحد خاطئ ينهي الجولة.';

  @override
  String get g16Rule4 => 'يتسارع التسلسل كل خمس جولات.';

  @override
  String get g16Tip1 => 'قل الألوان بصوت عالٍ؛ فالصوت أسهل في الحفظ من الصورة.';

  @override
  String get g16Tip2 => 'قسّم التسلسلات الطويلة إلى أزواج بدلًا من حفظ قائمة.';

  @override
  String get g16PressStart => 'اضغط ابدأ للعب';

  @override
  String get g16Watch => 'راقب التسلسل…';

  @override
  String g16YourTurn(Object count) {
    return 'دورك — بقي $count';
  }

  @override
  String g16Reached(Object level) {
    return 'وصلت إلى المستوى $level';
  }

  @override
  String g16Lit(Object color) {
    return '$color، مضاء';
  }

  @override
  String get g17Objective =>
      'اعثر على كل الأزواج المتطابقة بأقل عدد من الحركات.';

  @override
  String get g17Rule1 => 'اضغط على بطاقة لقلبها على وجهها.';

  @override
  String get g17Rule2 => 'اقلب بطاقتين: إذا تطابقتا تبقيان مكشوفتين.';

  @override
  String get g17Rule3 => 'إذا لم تتطابقا، تنقلب كلتاهما من جديد.';

  @override
  String get g17Rule4 => 'الحركة الواحدة هي قلب بطاقتين.';

  @override
  String get g17Tip1 =>
      'اعمل على زاوية في كل مرة؛ فالموضع أسهل تذكرًا من الرمز.';

  @override
  String get g17Tip2 => 'عندما تقلب بطاقة جديدة، سمِّ ما عليها وأين تقع.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل الأزواج في $count حركة · $time',
      many: 'كل الأزواج في $count حركة · $time',
      few: 'كل الأزواج في $count حركات · $time',
      two: 'كل الأزواج في حركتين · $time',
      one: 'كل الأزواج في حركة واحدة · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'توزيع جديد';

  @override
  String get g17Hint => 'اضغط على بطاقتين لتجد زوجًا.';

  @override
  String get g17Matched => 'مطابقة';

  @override
  String get g17FaceUp => 'مكشوفة';

  @override
  String get g17FaceDown => 'مقلوبة';

  @override
  String g17Card(Object number, Object state) {
    return 'البطاقة $number، $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return 'البطاقة $number، $state، الرمز $symbol';
  }

  @override
  String get g18Objective => 'أغرق سفن العدو الخمس قبل أن يُغرق الحاسوب سفنك.';

  @override
  String get g18Rule1 => 'اضغط على مربع في شبكة العدو لتطلق النار.';

  @override
  String get g18Rule2 => 'المربع الأحمر إصابة، والنقطة الباهتة إخفاق.';

  @override
  String get g18Rule3 => 'أطوال السفن 5 و4 و3 و3 و2 مربعات.';

  @override
  String get g18Rule4 =>
      'يردّ الحاسوب بعد كل طلقة منك. اختر دقة تصويبه من القائمة: السهل يطلق عشوائيًا، والعادي يبحث حول الإصابة، والصعب يصوّب حيث يمكن أن تكون سفنك.';

  @override
  String get g18Tip1 =>
      'امسح اللوحة بنمط قطري متشابك؛ لا تستطيع أي سفينة الاختباء منه.';

  @override
  String get g18Tip2 => 'بعد الإصابة، تتبّع الصف والعمود لتجد بقية السفينة.';

  @override
  String get g18FirstShot => 'أطلق طلقتك الأولى.';

  @override
  String get g18YouSank => 'أغرقت سفينة للعدو!';

  @override
  String get g18Hit => 'إصابة مباشرة!';

  @override
  String get g18Miss => 'أخطأت.';

  @override
  String g18TheySank(Object event) {
    return '$event أغرق العدو إحدى سفنك.';
  }

  @override
  String get g18Opponent => 'الخصم';

  @override
  String get g18AiEasy => 'سهل — يطلق عشوائيًا';

  @override
  String get g18AiNormal => 'عادي — يطارد بعد الإصابة';

  @override
  String get g18AiHard => 'صعب — يصوّب حيث تتسع السفن';

  @override
  String get g18Shots => 'الطلقات';

  @override
  String get g18Enemy => 'العدو';

  @override
  String get g18Yours => 'سفنك';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'دُمّر أسطول العدو بـ $count طلقة',
      many: 'دُمّر أسطول العدو بـ $count طلقة',
      few: 'دُمّر أسطول العدو بـ $count طلقات',
      two: 'دُمّر أسطول العدو بطلقتين',
      one: 'دُمّر أسطول العدو بطلقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'غرق أسطولك';

  @override
  String get g18NewBattle => 'معركة جديدة';

  @override
  String get g18EnemyWaters => 'مياه العدو';

  @override
  String get g18TapToFire => 'اضغط لتطلق';

  @override
  String get g18YourFleet => 'أسطولك';

  @override
  String get g18IncomingFire => 'نيران العدو';

  @override
  String get g18HitCell => 'إصابة';

  @override
  String g18HitSunk(Object ship) {
    return 'إصابة، $ship غرقت';
  }

  @override
  String get g18MissCell => 'إخفاق';

  @override
  String get g18Unknown => 'مجهول';

  @override
  String get g18Carrier => 'حاملة الطائرات';

  @override
  String get g18Battleship => 'البارجة';

  @override
  String get g18Cruiser => 'الطراد';

  @override
  String get g18Submarine => 'الغواصة';

  @override
  String get g18Destroyer => 'المدمّرة';

  @override
  String get g19Objective => 'خمّن الكلمة المخفية حرفًا بحرف.';

  @override
  String get g19Rule1 => 'اضغط على حرف لتخمّنه.';

  @override
  String get g19Rule2 => 'تظهر الحروف الصحيحة في كل مكان ترد فيه.';

  @override
  String get g19Rule3 => 'كل حرف خاطئ يرسم جزءًا آخر من الشكل.';

  @override
  String get g19Rule4 => 'ستة تخمينات خاطئة وتخسر الجولة.';

  @override
  String get g19Tip1 => 'ابدأ بحروف العلة؛ فكل كلمة فيها واحد على الأقل.';

  @override
  String get g19Tip2 => 'الفئة تلميح حقيقي؛ استخدمها لتضييق الاحتمالات.';

  @override
  String get g19WordLength => 'طول الكلمة';

  @override
  String get g19AnyLength => 'أي طول';

  @override
  String get g19Easy => 'سهل — 8 أحرف أو أكثر';

  @override
  String get g19Medium => 'متوسط — 7 أحرف';

  @override
  String get g19Hard => 'صعب — 6 أحرف أو أقل';

  @override
  String get g19Lives => 'المحاولات';

  @override
  String g19YouGot(Object word) {
    return 'عرفت الكلمة «$word»';
  }

  @override
  String g19WordWas(Object word) {
    return 'كانت الكلمة «$word»';
  }

  @override
  String get g19NextWord => 'الكلمة التالية';

  @override
  String g19WordLabel(Object letters) {
    return 'الكلمة: $letters';
  }

  @override
  String get g19Blank => 'فراغ';

  @override
  String get g19NotTried => 'لم يُجرَّب';

  @override
  String get g19Correct => 'صحيح';

  @override
  String get g19Wrong => 'خطأ';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return '$count من $max تخمينات خاطئة';
  }

  @override
  String get g19TopicAnimals => 'حيوانات';

  @override
  String get g19TopicFood => 'طعام وشراب';

  @override
  String get g19TopicPlaces => 'أماكن';

  @override
  String get g19TopicScience => 'علوم';

  @override
  String get g19TopicSport => 'رياضة وألعاب';

  @override
  String get g19TopicArt => 'موسيقى وفن';

  @override
  String get g19TopicEveryday => 'الحياة اليومية';

  @override
  String get g20Objective => 'اعثر على كل الكلمات المخفية في شبكة الحروف.';

  @override
  String get g20Rule1 =>
      'تمتد الكلمات في أي اتجاه، حتى بالعكس وقطريًا، إلا في المستوى السهل حيث تمتد من اليسار إلى اليمين أو إلى الأسفل فقط.';

  @override
  String get g20Rule2 =>
      'اختر من القائمة: سهل (10×10) أو عادي (12×12) أو صعب (14×14).';

  @override
  String get g20Rule3 => 'اسحب من الحرف الأول إلى الأخير لتحديد الكلمة.';

  @override
  String get g20Rule4 => 'تُظلَّل الكلمات التي تجدها وتُشطب من القائمة.';

  @override
  String get g20Rule5 => 'ينتهي اللغز عندما تجد كل الكلمات.';

  @override
  String get g20Tip1 => 'ابحث أولًا عن الحروف النادرة؛ فهي تضيّق البحث بسرعة.';

  @override
  String get g20Tip2 => 'تحقق من الأقطار؛ فهي الأسهل في الإغفال.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size، $count كلمة';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size، $count كلمة، باتجاه القراءة فقط';
  }

  @override
  String g20Won(Object time) {
    return 'وُجدت كل الكلمات في $time';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter، تم العثور عليه';
  }

  @override
  String get commonConflict => 'تعارض';

  @override
  String commonDigit(Object digit) {
    return 'الرقم $digit';
  }

  @override
  String get commonNewBoard => 'لوحة جديدة';

  @override
  String get commonNeeded => 'المطلوب';

  @override
  String get commonFilled => 'المملوءة';

  @override
  String get commonUndecided => 'غير محسومة';

  @override
  String get commonCrossed => 'مشطوبة';

  @override
  String get commonTarget => 'الهدف';

  @override
  String get g22Objective =>
      'حرّك القطع حتى تُقرأ من 1 إلى 8 والفراغ في الأخير.';

  @override
  String get g22Rule1 => 'اضغط على قطعة بجانب الفراغ لتحريكها إليه.';

  @override
  String get g22Rule2 => 'القطع الأبعد في الصف أو العمود نفسه تنزلق معًا.';

  @override
  String get g22Rule3 => 'كل توزيع قابل للحل بالتأكيد.';

  @override
  String get g22Tip1 =>
      'أكمل الصف العلوي أولًا ثم العمود الأيسر؛ والباقي لغز 2×2.';

  @override
  String get g22Tip2 =>
      'يبيّن الهدف أقل عدد ممكن من الحركات انطلاقًا من لوحتك الأولى.';

  @override
  String get g22Perfect => 'ممتاز — حُلّ بأقل عدد ممكن من الحركات';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حُلّ في $count حركة (الأفضل الممكن $best)',
      many: 'حُلّ في $count حركة (الأفضل الممكن $best)',
      few: 'حُلّ في $count حركات (الأفضل الممكن $best)',
      two: 'حُلّ في حركتين (الأفضل الممكن $best)',
      one: 'حُلّ في حركة واحدة (الأفضل الممكن $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'اضغط على قطعة بجانب الفراغ.';

  @override
  String get g22Gap => 'الفراغ';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'القطعة $value، الصف $row، العمود $col';
  }

  @override
  String get g22InPlace => 'في مكانها';

  @override
  String get g22CanMove => 'يمكن تحريكها';

  @override
  String get g23Objective =>
      'املأ كل مربع أبيض بأرقام من 1 إلى 9 بحيث يساوي مجموع كل مقطع دليله.';

  @override
  String get g23Rule1 => 'الدليل فوق القطر هو مجموع المقطع الذي على يمينه.';

  @override
  String get g23Rule2 => 'الدليل تحت القطر هو مجموع المقطع الذي تحته.';

  @override
  String get g23Rule3 => 'لا يتكرر أي رقم داخل المقطع الواحد.';

  @override
  String get g23Rule4 => 'اضغط على مربع ثم على رقم لوضعه.';

  @override
  String get g23Tip1 =>
      'ابدأ بالمقاطع القصيرة ذات المجاميع المتطرفة: 3 في مربعين لا تكون إلا 1 و2.';

  @override
  String get g23Tip2 => 'المربع المشترك بين مقطعين مقيَّد مرتين؛ ابدأ منه.';

  @override
  String get g23Reveal => 'اكشف الحل';

  @override
  String get g23Boards => 'اللوحات';

  @override
  String get g23Won => 'كل المجاميع صحيحة';

  @override
  String get g23Block => 'مربع مغلق';

  @override
  String g23Clue(Object parts) {
    return 'الدليل: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'عموديًا $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'أفقيًا $sum';
  }

  @override
  String get g24Objective =>
      'ظلّل مربعات حتى لا يتكرر أي رقم في أي صف أو عمود.';

  @override
  String get g24Rule1 => 'اضغط مرة للتظليل، ومرة للتدوير، ومرة للمسح.';

  @override
  String get g24Rule2 => 'لا يجوز أن يتشارك مربعان مظللان ضلعًا.';

  @override
  String get g24Rule3 =>
      'يجب أن تبقى كل المربعات غير المظللة متصلة كمنطقة واحدة.';

  @override
  String get g24Rule4 => 'لا يستحق التظليل إلا الرقم المكرر.';

  @override
  String get g24Tip1 => 'ثلاثة أرقام متماثلة متتالية تعني أن الأوسط يبقى.';

  @override
  String get g24Tip2 =>
      'التدوير ملاحظة لنفسك؛ استخدمه للمربعات التي ثبت بقاؤها.';

  @override
  String get g24Repeats => 'ما زال رقم يتكرر في صف أو عمود.';

  @override
  String get g24Touching => 'مربعان مظللان متلاصقان.';

  @override
  String get g24NotRepeat => 'مربع مظلل لم يكن مكررًا.';

  @override
  String get g24Split => 'المربعات غير المظللة مقسمة إلى مناطق منفصلة.';

  @override
  String get g24ShadeOne => 'ظلّل مربعًا واحدًا';

  @override
  String get g24Shaded => 'المظللة';

  @override
  String get g24Won => 'لا تكرار في أي صف أو عمود';

  @override
  String get g24Hint => 'اضغط على مربع لتظليله.';

  @override
  String get commonShaded => 'مظلل';

  @override
  String get g24CircledState => 'مُدوَّر';

  @override
  String get g25Objective =>
      'لوّن الشبكة بحيث يقع كل رقم على جزيرة بحجمه، ويكون الباقي بحرًا واحدًا متصلًا.';

  @override
  String get g25Rule1 => 'اضغط على خلية للتبديل: فارغة ← بحر ← جزيرة ← فارغة.';

  @override
  String get g25Rule2 => 'تحمل كل جزيرة رقمًا واحدًا بالضبط يساوي حجمها.';

  @override
  String get g25Rule3 => 'لا تتلامس الجزر جنبًا إلى جنب أبدًا.';

  @override
  String get g25Rule4 => 'البحر قطعة واحدة ولا يحوي مربعًا 2×2.';

  @override
  String get g25Tip1 =>
      'الخلية بين رقمين يجب أن تكون بحرًا؛ فلا يمكن أن تنتمي إلى كليهما.';

  @override
  String get g25Tip2 => 'ابدأ بالآحاد: كل جار للرقم 1 بحر.';

  @override
  String get g25Pool => 'مربع 2×2 كله بحر.';

  @override
  String get g25SeaSplit => 'البحر مقسّم إلى أجزاء منفصلة.';

  @override
  String get g25BadIsland => 'جزيرة بحجم خاطئ.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count خلية غير محسومة.',
      many: 'بقيت $count خلية غير محسومة.',
      few: 'بقيت $count خلايا غير محسومة.',
      two: 'بقيت خليتان غير محسومتين.',
      one: 'بقيت خلية واحدة غير محسومة.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'لوّن خلية واحدة';

  @override
  String get g25Sea => 'البحر';

  @override
  String get g25Left => 'المتبقي';

  @override
  String get g25Won => 'كل الجزر بالحجم الصحيح';

  @override
  String g25IslandOf(Object size) {
    return 'جزيرة من $size';
  }

  @override
  String get g25SeaState => 'بحر';

  @override
  String get g25IslandState => 'جزيرة';

  @override
  String get g26Objective => 'ارسم حلقة مغلقة واحدة على طول النقاط.';

  @override
  String get g26Rule1 =>
      'اضغط بين نقطتين للتبديل: لا شيء ← خط ← علامة × ← لا شيء.';

  @override
  String get g26Rule2 =>
      'يبيّن الرقم عدد أضلاع الخلية الأربعة التي تمر بها الحلقة.';

  @override
  String get g26Rule3 => 'لا تتفرع الحلقة ولا تتقاطع مع نفسها أبدًا.';

  @override
  String get g26Rule4 => 'يجب أن تشكّل كل الخطوط حلقة واحدة لا عدة حلقات.';

  @override
  String get g26Tip1 => 'الصفر يعني أنه لا يُستخدم أي ضلع؛ اشطب الأربعة فورًا.';

  @override
  String get g26Tip2 => 'علامات × مفيدة كالخطوط؛ استبعاد ضلع يضيّق الباقي.';

  @override
  String get g26Start => 'اضغط بين نقطتين لترسم خطًا.';

  @override
  String get g26Branch => 'نقطة عليها أكثر من خطين.';

  @override
  String get g26WrongClue => 'رقم لا يطابق أضلاعه.';

  @override
  String get g26LooseEnd => 'للخط طرف سائب.';

  @override
  String get g26TwoLoops => 'توجد أكثر من حلقة.';

  @override
  String get g26DrawOne => 'ارسم خطًا واحدًا';

  @override
  String get g26Lines => 'الخطوط';

  @override
  String get g26Won => 'حلقة واحدة مكتملة';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'ضلع أفقي من الصف $row، العمود $col، $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'ضلع عمودي من الصف $row، العمود $col، $state';
  }

  @override
  String get commonBlank => 'فارغ';

  @override
  String get g26Line => 'خط';

  @override
  String get g27Objective =>
      'أضئ كل مربع أبيض دون أن يضيء مصباحان أحدهما على الآخر.';

  @override
  String get g27Rule1 =>
      'اضغط على مربع أبيض للتبديل: فارغ ← مصباح ← علامة × ← فارغ.';

  @override
  String get g27Rule2 =>
      'يضيء المصباح مربعه ويمتد ضوؤه على الصف والعمود حتى يوقفه جدار.';

  @override
  String get g27Rule3 => 'لا يجوز أن يضيء مصباح على مصباح آخر.';

  @override
  String get g27Rule4 =>
      'الجدار المرقّم يجب أن يلامس هذا العدد من المصابيح بالضبط.';

  @override
  String get g27Tip1 => 'الصفر يستبعد المربعات الأربعة المجاورة؛ اشطبها فورًا.';

  @override
  String get g27Tip2 => 'الرقم 4 يملأ الأربعة، و3 في الزاوية شبه محسومة كذلك.';

  @override
  String get g27SeeEachOther => 'مصباحان يضيء أحدهما على الآخر.';

  @override
  String get g27WrongClue => 'جدار مرقّم عدد مصابيحه خاطئ.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ما زال $count مربع مظلمًا.',
      many: 'ما زال $count مربعًا مظلمًا.',
      few: 'ما زالت $count مربعات مظلمة.',
      two: 'ما زال مربعان مظلمين.',
      one: 'ما زال مربع واحد مظلمًا.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'ضع مصباحًا واحدًا';

  @override
  String get g27Bulbs => 'المصابيح';

  @override
  String get g27DarkPill => 'مظلمة';

  @override
  String get g27Won => 'كل المربعات مضاءة';

  @override
  String get commonWall => 'جدار';

  @override
  String g27WallNeeding(Object count) {
    return 'جدار يحتاج $count';
  }

  @override
  String get g27Lit => 'مضاء';

  @override
  String get g27DarkState => 'مظلم';

  @override
  String get g27Bulb => 'مصباح';

  @override
  String get g28Objective =>
      'انصب خيمة بجانب كل شجرة بما يطابق أعداد الصفوف والأعمدة.';

  @override
  String get g28Rule1 => 'اضغط على مربع للتبديل: فارغ ← خيمة ← عشب ← فارغ.';

  @override
  String get g28Rule2 =>
      'تقترن كل خيمة بشجرة واحدة فوقها أو تحتها أو يسارها أو يمينها مباشرة.';

  @override
  String get g28Rule3 => 'لا تتلامس خيمتان، ولا حتى من الزاوية.';

  @override
  String get g28Rule4 => 'تبيّن الأرقام عدد الخيام في ذلك الصف أو العمود.';

  @override
  String get g28Tip1 => 'يمكن ملء الصف أو العمود المعلَّم بـ 0 بالعشب فورًا.';

  @override
  String get g28Tip2 => 'الشجرة التي لها جار حر واحد فقط تفرض وضع الخيمة فيه.';

  @override
  String get g28Touching => 'خيمتان متلامستان.';

  @override
  String get g28NoPairing => 'الخيام لا تقترن بالأشجار.';

  @override
  String get g28WrongCount => 'عدد صف أو عمود لا يطابق.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count خيمة للنصب.',
      many: 'بقيت $count خيمة للنصب.',
      few: 'بقيت $count خيام للنصب.',
      two: 'بقيت خيمتان للنصب.',
      one: 'بقيت خيمة واحدة للنصب.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'انصب خيمة واحدة';

  @override
  String get g28Tents => 'الخيام';

  @override
  String get g28Trees => 'الأشجار';

  @override
  String get g28Won => 'لكل شجرة خيمتها';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'العمود $column يحتاج $count خيمة',
      many: 'العمود $column يحتاج $count خيمة',
      few: 'العمود $column يحتاج $count خيام',
      two: 'العمود $column يحتاج خيمتين',
      one: 'العمود $column يحتاج خيمة واحدة',
      zero: 'العمود $column لا يحتاج خيامًا',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الصف $row يحتاج $count خيمة',
      many: 'الصف $row يحتاج $count خيمة',
      few: 'الصف $row يحتاج $count خيام',
      two: 'الصف $row يحتاج خيمتين',
      one: 'الصف $row يحتاج خيمة واحدة',
      zero: 'الصف $row لا يحتاج خيامًا',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'شجرة';

  @override
  String get g28Tent => 'خيمة';

  @override
  String get g28Grass => 'عشب';

  @override
  String get g29Objective => 'املأ الخلايا بحيث يطابق كل صف وعمود دليله.';

  @override
  String get g29Rule1 =>
      'اضغط على خلية للتبديل: مجهولة ← مملوءة ← محفورة ← مجهولة.';

  @override
  String get g29Rule2 =>
      'يسرد الدليل أطوال المقاطع المملوءة في ذلك الخط بالترتيب.';

  @override
  String get g29Rule3 => 'تفصل بين المقاطع خلية محفورة واحدة على الأقل.';

  @override
  String get g29Rule4 => 'يكتمل الشكل عندما يُقرأ كل صف وعمود بشكل صحيح.';

  @override
  String get g29Tip1 => 'الدليل الذي يساوي طول الخط يملؤه كله.';

  @override
  String get g29Tip2 => 'حفر خلية مفيد مثل ملئها؛ فهو يفصل المقاطع.';

  @override
  String get g29SettleOne => 'احسم خلية واحدة';

  @override
  String get g29Lines => 'الخطوط';

  @override
  String get g29Won => 'الشكل صحيح';

  @override
  String get g29NewShape => 'شكل جديد';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقي $count خط لم يطابق.',
      many: 'بقي $count خطًا لم يطابق.',
      few: 'بقيت $count خطوط لم تطابق.',
      two: 'بقي خطان لم يطابقا.',
      one: 'بقي خط واحد لم يطابق.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'العمود $column، الدليل $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'الصف $row، الدليل $runs';
  }

  @override
  String get g29Zero => 'صفر';

  @override
  String get g29FilledState => 'مملوءة';

  @override
  String get g29Carved => 'محفورة';

  @override
  String get g30Objective =>
      'املأ الشبكة بحيث يحتوي كل صف وعمود على كل رقم مرة واحدة، ويحقق كل قفص هدفه.';

  @override
  String get g30Rule1 => 'اضغط على خلية ثم على رقم لوضعه.';

  @override
  String get g30Rule2 =>
      'القفص هو المجموعة المحاطة بخط عريض؛ وعلامته تبيّن الهدف والعملية.';

  @override
  String get g30Rule3 => 'الطرح والقسمة يصلحان بأي ترتيب.';

  @override
  String get g30Rule4 => 'القفص الذي عليه رقم فقط يحتوي ذلك الرقم.';

  @override
  String get g30Tip1 => 'الأقفاص ذات الخلية الواحدة مجانية؛ املأها أولًا.';

  @override
  String get g30Tip2 =>
      'القفص ذو الخليتين بحاصل ضرب كبير له خيارات قليلة عادةً.';

  @override
  String get g30FillOne => 'املأ خلية واحدة';

  @override
  String get g30Cages => 'الأقفاص';

  @override
  String get g30Won => 'كل الأقفاص صحيحة';

  @override
  String g30Holds(Object target) {
    return 'تحتوي هذه الخلية على $target.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'هذا القفص يعطي $target من $count خلايا.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'قفص $label';
  }

  @override
  String get commonCpu => 'الحاسوب';

  @override
  String get commonComputerWins => 'فاز الحاسوب.';

  @override
  String get commonComputerThinking => 'الحاسوب يفكر…';

  @override
  String get commonDraw => 'تعادل.';

  @override
  String get commonYourTurnBlack => 'دورك — أنت تلعب بالأسود.';

  @override
  String get commonWinningLine => 'خط الفوز';

  @override
  String get commonSelected => 'محدد';

  @override
  String get commonCanMoveHere => 'يمكن التحرك هنا';

  @override
  String get commonPuzzle => 'اللغز';

  @override
  String get g31Objective => 'اكتشف الرقم الذي يمثله كل حرف لكي يصح الجمع.';

  @override
  String get g31Rule1 => 'اضغط على حرف ثم على رقم لتعيينه له.';

  @override
  String get g31Rule2 => 'لكل حرف رقم مختلف.';

  @override
  String get g31Rule3 => 'لا يجوز أن تبدأ أي كلمة بصفر.';

  @override
  String get g31Rule4 => 'ينتهي اللغز عندما يصبح الجمع صحيحًا.';

  @override
  String get g31Tip1 => 'الحرف الأول في ناتج أطول يساوي 1 في الغالب.';

  @override
  String get g31Tip2 => 'ابدأ بالعمود الأيمن — لا يأتيه أي حمل.';

  @override
  String get g31ChoosePuzzle => 'اختر لغزًا';

  @override
  String get g31RevealLetter => 'اكشف حرفًا واحدًا';

  @override
  String get g31Letters => 'الحروف';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — تم الحل';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'اللغز: $puzzle';
  }

  @override
  String get g31AssignAll => 'عيّن كل الحروف للتحقق من الجمع.';

  @override
  String g31Correct(Object total) {
    return '$total — صحيح';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total، لكن الناتج يقرأ $target';
  }

  @override
  String g31Letter(Object letter) {
    return 'الحرف $letter';
  }

  @override
  String get g31Unassigned => 'غير معيّن';

  @override
  String get g31InUse => 'مستخدم';

  @override
  String get g32Objective =>
      'رتّب الأعداد بحيث يكون مجموع كل صف وكل عمود والقطرين متساويًا.';

  @override
  String get g32Rule1 => 'اضغط على مربع ثم على عدد لوضعه.';

  @override
  String get g32Rule2 => 'يُستخدم كل عدد مرة واحدة فقط.';

  @override
  String get g32Rule3 => 'المربعات الداكنة معطاة لك ولا يمكن تحريكها.';

  @override
  String get g32Rule4 => 'العدد الموجود على اللوحة ينتقل إذا وضعته مرة أخرى.';

  @override
  String get g32Tip1 =>
      'في مربع 3×3 يكون المربع الأوسط دائمًا العدد الأوسط، 5.';

  @override
  String get g32Tip2 => 'الخط المكتمل والخاطئ يظهر باللون الأحمر.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · المجموع $total';
  }

  @override
  String get g32FillOne => 'املأ مربعًا واحدًا';

  @override
  String get commonPlaced => 'الموضوعة';

  @override
  String get g32Lines => 'الخطوط';

  @override
  String g32Won(Object total) {
    return 'مجموع كل خط $total';
  }

  @override
  String g32MustSum(Object total) {
    return 'يجب أن يكون مجموع كل خط $total.';
  }

  @override
  String get g32Given => 'معطى';

  @override
  String get g32LineWrong => 'خط خاطئ';

  @override
  String g32Number(Object number) {
    return 'العدد $number';
  }

  @override
  String get g32PlacedState => 'موضوع';

  @override
  String get g33Objective =>
      'اكتشف ما تخرجه الدائرة من أجل المدخلات المعطاة لك.';

  @override
  String get g33Rule1 => 'كل جولة تعطيك بتات الإدخال. تتبّعها عبر البوابات.';

  @override
  String get g33Rule2 => 'ثم توقّع المخرج: اضغط 0 أو 1.';

  @override
  String get g33Rule3 => 'بعد إجابتك تضيء الأسلاك وتُظهر ما حدث فعلًا.';

  @override
  String g33Rule4(Object count) {
    return 'الإجابات الصحيحة المتتالية تبني سلسلة. بعد الدوائر الـ $count المصممة يدويًا تأتي «دائرة عشوائية»: دائرة جديدة كل جولة.';
  }

  @override
  String get g33Tip1 =>
      'اعمل من الأعلى إلى الأسفل، ودوّن قيمة كل سلك أثناء ذلك.';

  @override
  String get g33Tip2 => 'NAND وNOR هما AND وOR مع قلب النتيجة.';

  @override
  String get g33ChooseCircuit => 'اختر دائرة';

  @override
  String get g33RandomOption => 'دائرة عشوائية (جديدة كل جولة)';

  @override
  String get g33RandomCircuit => 'دائرة عشوائية';

  @override
  String g33HalfAdder(Object formula) {
    return 'حمل نصف الجامع: $formula';
  }

  @override
  String get g33Majority => 'الأغلبية: مدخلان أو أكثر يساويان 1';

  @override
  String g33Correct(Object value) {
    return 'صحيح — المخرج $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'المخرج $value وليس $guess';
  }

  @override
  String get g33NextCircuit => 'الدائرة التالية';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'العمق $depth · $count بوابة',
      many: 'العمق $depth · $count بوابة',
      few: 'العمق $depth · $count بوابات',
      two: 'العمق $depth · بوابتان',
      one: 'العمق $depth · بوابة واحدة',
      zero: 'العمق $depth · بلا بوابات',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'دائرة أخرى';

  @override
  String get g33NewInputs => 'مدخلات جديدة، الدائرة نفسها';

  @override
  String g33Input(Object name, Object value) {
    return 'المدخل $name، $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $gate لـ $inputs';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a و$b';
  }

  @override
  String get g33Question => 'ما مخرج الدائرة؟';

  @override
  String g33Answer(Object value) {
    return 'الإجابة $value';
  }

  @override
  String get g33HintAnd => 'المخرج 1 فقط عندما يكون المدخلان 1.';

  @override
  String get g33HintOr => 'المخرج 1 عندما يكون مدخل واحد على الأقل 1.';

  @override
  String get g33HintNot => 'المخرج هو عكس A. المدخل B غير موصول.';

  @override
  String get g33HintXor => 'المخرج 1 عندما يختلف المدخلان.';

  @override
  String get g33HintNand => 'المخرج 0 فقط عندما يكون المدخلان 1.';

  @override
  String get g33HintAndOr => 'طبّق AND على الأوليين، ثم OR بين الناتج وC.';

  @override
  String get g33HintAndBOrC => 'طبّق OR على الأخيرين، ثم AND بين الناتج وA.';

  @override
  String get g33HintNotXor => 'اعكس A أولًا، ثم طبّق XOR بين الناتج وB.';

  @override
  String get g33HintXorNotC => 'يجب أن يختلف A وB، وأن يكون C صفرًا.';

  @override
  String get g33HintNor => 'NOR يساوي 1 فقط عندما يكون مدخلاه 0.';

  @override
  String get g33HintHalfAdder =>
      'يجب أن يكون A مساويًا 1، ومعه واحد فقط من B أو C.';

  @override
  String get g33HintMajority =>
      'المخرج 1 عندما يكون مدخلان على الأقل من الثلاثة 1.';

  @override
  String get g33HintRandom => 'اعمل على بوابة واحدة في كل مرة، ودوّن كل سلك.';

  @override
  String get g34Objective =>
      'خذ أشياء من الكومات. القاعدة التي تختارها تحدد مصير من يأخذ آخر شيء.';

  @override
  String get g34Rule1 => 'في دورك، خذ أي عدد من الأشياء من كومة واحدة.';

  @override
  String get g34Rule2 => 'يجب أن تأخذ شيئًا واحدًا على الأقل.';

  @override
  String get g34Rule3 => 'يلعب الحاسوب نيم بإتقان — لا يفوّت أي فوز.';

  @override
  String get g34Rule4 => 'بدّل بين «الأخير يفوز» و«الأخير يخسر» من القائمة.';

  @override
  String get g34Tip1 => 'الوضع خاسر لك عندما يكون XOR جميع الكومات صفرًا.';

  @override
  String get g34Tip2 => 'حاول أن تترك للحاسوب وضعًا متوازنًا بدل الأخذ بطمع.';

  @override
  String g34TakeFrom(Object pile) {
    return 'خذ من الكومة $pile.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'أخذ الحاسوب $count من الكومة $pile.';
  }

  @override
  String get g34TapPile => 'اضغط على كومة لتأخذ منها.';

  @override
  String get g34ScoringRule => 'قاعدة الفوز';

  @override
  String get g34Left => 'المتبقي';

  @override
  String get g34WonBanner => 'هزمت لاعبًا مثاليًا';

  @override
  String get g34LostNormal => 'أخذ الحاسوب آخر شيء';

  @override
  String get g34LostMisere => 'بقي لك آخر شيء';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الكومة $pile، $count شيء',
      many: 'الكومة $pile، $count شيئًا',
      few: 'الكومة $pile، $count أشياء',
      two: 'الكومة $pile، شيئان',
      one: 'الكومة $pile، شيء واحد',
      zero: 'الكومة $pile، لا أشياء',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return 'خذ $count';
  }

  @override
  String get g34RuleNormal => 'الأخير يفوز';

  @override
  String get g34RuleNormalDesc => 'خذ آخر شيء لتفوز.';

  @override
  String get g34RuleMisere => 'الأخير يخسر';

  @override
  String get g34RuleMisereDesc => 'يخسر من يُجبر على أخذ آخر شيء.';

  @override
  String get g35Objective => 'أغلق مربعات أكثر من الحاسوب.';

  @override
  String get g35Rule1 => 'اضغط بين نقطتين لرسم الضلع الأقرب إلى إصبعك.';

  @override
  String get g35Rule2 => 'إغلاق الضلع الرابع لمربع يجعله لك — وتلعب مرة أخرى.';

  @override
  String get g35Rule3 => 'تنتهي اللعبة عند رسم كل الأضلاع.';

  @override
  String get g35Rule4 => 'يفوز صاحب أكبر عدد من المربعات.';

  @override
  String get g35Tip1 => 'تجنّب رسم الضلع الثالث لمربع: فهذا يسلّمه للخصم.';

  @override
  String get g35Tip2 =>
      'في آخر اللعبة، فتح أقصر سلسلة يمنح أقل عدد من المربعات.';

  @override
  String get g35YourTurn => 'دورك — اضغط بين نقطتين.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تعادل بـ $count مربع لكلٍّ',
      many: 'تعادل بـ $count مربعًا لكلٍّ',
      few: 'تعادل بـ $count مربعات لكلٍّ',
      two: 'تعادل بمربعين لكلٍّ',
      one: 'تعادل بمربع واحد لكلٍّ',
      zero: 'تعادل بلا مربعات',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'ضلع أفقي من الصف $row، العمود $col';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'ضلع عمودي من الصف $row، العمود $col';
  }

  @override
  String get g35Drawn => 'مرسوم';

  @override
  String get g35Open => 'مفتوح';

  @override
  String get g36Objective => 'ضع علاماتك في خط واحد قبل الحاسوب.';

  @override
  String get g36Rule1 => 'أنت X وتبدأ دائمًا.';

  @override
  String get g36Rule2 => 'اضغط على مربع فارغ لوضع علامتك.';

  @override
  String get g36Rule3 =>
      'الكلاسيكية تحتاج ثلاثة في خط، وغوموكو تحتاج أربعة على لوحة 5×5.';

  @override
  String get g36Rule4 => 'يمكن أن يكون الخط أفقيًا أو عموديًا أو قطريًا.';

  @override
  String get g36Tip1 =>
      'في 3×3 يلعب الحاسوب بإتقان — أفضل ما يمكنك هو التعادل.';

  @override
  String get g36Tip2 => 'في 3×3، أخذ المركز أولًا هو أقوى افتتاح.';

  @override
  String get g36YourTurn => 'دورك — أنت X.';

  @override
  String get g36Variant => 'النوع';

  @override
  String get g36WinDrawLoss => 'ف/ت/خ';

  @override
  String get g36DrawBanner => 'لم يتمكن أحد من إكمال خط';

  @override
  String get g36Won => 'وصلت أنت أولًا';

  @override
  String get g36Lost => 'وصل الحاسوب أولًا';

  @override
  String get g36Gomoku => 'غوموكو 5×5';

  @override
  String get g37Objective => 'ضع خمسة من أحجارك في خط قبل الحاسوب.';

  @override
  String get g37Rule1 => 'أنت تلعب بالأسود (●) وتبدأ دائمًا.';

  @override
  String get g37Rule2 => 'اضغط على تقاطع لوضع حجر.';

  @override
  String get g37Rule3 => 'يمكن أن يكون خط الخمسة أفقيًا أو عموديًا أو قطريًا.';

  @override
  String get g37Rule4 => 'لا تُأسر الأحجار ولا تُزال أبدًا.';

  @override
  String get g37Tip1 =>
      'الثلاثة المفتوحة — ثلاثة أحجار بطرفين فارغين — تصبح أربعة لا تُوقف إن تُركت.';

  @override
  String get g37Tip2 =>
      'راقب طرفي كل خط تبنيه؛ فالخط المسدود من الجهتين لن يصل إلى خمسة.';

  @override
  String get g37Tip3 => 'التراجع يلغي حركتك ورد الحاسوب معًا.';

  @override
  String get g37Full => 'اللوحة ممتلئة — تعادل.';

  @override
  String get g37WinLoss => 'ف/خ';

  @override
  String get g37DrawBanner => 'لم يتمكن أي طرف من صنع خمسة';

  @override
  String get g37Won => 'خمسة في خط';

  @override
  String get g37Lost => 'صنع الحاسوب خمسة أولًا';

  @override
  String get g37BlackStone => 'حجر أسود';

  @override
  String get g37WhiteStone => 'حجر أبيض';

  @override
  String get g38Objective => 'أنهِ اللعبة بأقراص أكثر من الحاسوب على اللوحة.';

  @override
  String get g38Rule1 => 'أنت تلعب بالأسود (●) وتبدأ دائمًا.';

  @override
  String get g38Rule2 =>
      'يجب أن تحاصر الحركة خطًا من أقراص الحاسوب بين القرص الذي تضعه وأحد أقراصك.';

  @override
  String get g38Rule3 =>
      'كل قرص محاصر يقلب إلى لونك، في كل الاتجاهات دفعة واحدة.';

  @override
  String get g38Rule4 =>
      'إن لم تكن لديك حركة مسموحة تمرّر الدور ويلعب الطرف الآخر مجددًا.';

  @override
  String get g38Rule5 => 'تنتهي اللعبة عندما لا يستطيع أي طرف التحرك.';

  @override
  String get g38Tip1 => 'لا يمكن قلب الزوايا أبدًا — إنها أقوى مربعات اللوحة.';

  @override
  String get g38Tip2 =>
      'تجنّب المربعات المجاورة لزاوية فارغة؛ فهي عادة تسلّمها للخصم.';

  @override
  String get g38Tip3 =>
      'التقدم الكبير مبكرًا فخ. أقراص أقل في منتصف اللعبة تعني غالبًا خيارات أكثر لاحقًا.';

  @override
  String g38DrawEach(Object count) {
    return 'تعادل — $count لكلٍّ.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'فزت $you–$cpu.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'فاز الحاسوب $cpu–$you.';
  }

  @override
  String get g38Passed => 'لم تكن لدى الحاسوب حركة — دورك مجددًا.';

  @override
  String get g38DrawBanner => 'انقسمت اللوحة بالتساوي';

  @override
  String get g38Won => 'أنهيت بأقراص أكثر';

  @override
  String get g38Lost => 'أنهى الحاسوب بأقراص أكثر';

  @override
  String get g38BlackDisc => 'قرص أسود';

  @override
  String get g38WhiteDisc => 'قرص أبيض';

  @override
  String get g38Playable => 'متاح للعب';

  @override
  String get g39Objective =>
      'اعثر على الحركة التي تفرض كش مات. الأبيض يبدأ دائمًا.';

  @override
  String get g39Rule1 =>
      'اضغط على إحدى قطعك ثم على المربع الذي يجب أن تذهب إليه.';

  @override
  String get g39Rule2 => 'المربعات التي يمكنها بلوغها قانونيًا مُعلَّمة.';

  @override
  String get g39Rule3 =>
      'كش مات في نقلة يحتاج حركة واحدة؛ وفي نقلتين يحتاج حركة ثانية بعد رد الأسود.';

  @override
  String get g39Rule4 =>
      'تُقبل أي حركة تحقق كش مات فعلًا، لا إجابة مخزنة واحدة فقط.';

  @override
  String get g39Tip1 =>
      'ابحث عن الكشّات أولًا، ثم اسأل أيها لا يستطيع الملك الرد عليه.';

  @override
  String get g39Tip2 =>
      'الملك بلا مربعات هروب غالبًا ما يُكش مات لأن قطعه نفسها تحاصره.';

  @override
  String get g39Tip3 => 'زر الكشف يعرض الحل إن فضّلت رؤيته.';

  @override
  String get g39Solved => 'كش مات — أحسنت اللعب.';

  @override
  String get g39FinishIt => 'والآن أنهِها.';

  @override
  String g39Replied(Object move) {
    return 'ردّ الأسود بـ $move. والآن أنهِها.';
  }

  @override
  String get g39Wrong => 'ليست هذه — حاول مجددًا.';

  @override
  String get g39Puzzles => 'الألغاز';

  @override
  String g39AllOption(Object count) {
    return 'كل الألغاز ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'كش مات في نقلة ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'كش مات في نقلتين — أصعب ($count)';
  }

  @override
  String get g39Reveal => 'اكشف الحل';

  @override
  String get g39MateIn1 => 'كش مات في نقلة';

  @override
  String get g39MateIn2 => 'كش مات في نقلتين';

  @override
  String get commonPuzzlePrevious => 'اللغز السابق';

  @override
  String get commonPuzzleNext => 'اللغز التالي';

  @override
  String g39Title1(Object piece) {
    return 'كش مات في نقلة — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return 'كش مات في نقلتين — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'القطعة المفتاح: $piece في $square. إحدى حركاتها تنهي اللعبة فورًا.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'القطعة المفتاح: $piece في $square. ابدأ بها — كل رد للأسود ينتهي بكش مات.';
  }

  @override
  String get g39King => 'الملك';

  @override
  String get g39Queen => 'الوزير';

  @override
  String get g39Rook => 'الرخ';

  @override
  String get g39Bishop => 'الفيل';

  @override
  String get g39Knight => 'الحصان';

  @override
  String get g39Pawn => 'البيدق';

  @override
  String get g39WhiteKing => 'ملك أبيض';

  @override
  String get g39WhiteQueen => 'وزير أبيض';

  @override
  String get g39WhiteRook => 'رخ أبيض';

  @override
  String get g39WhiteBishop => 'فيل أبيض';

  @override
  String get g39WhiteKnight => 'حصان أبيض';

  @override
  String get g39WhitePawn => 'بيدق أبيض';

  @override
  String get g39BlackKing => 'ملك أسود';

  @override
  String get g39BlackQueen => 'وزير أسود';

  @override
  String get g39BlackRook => 'رخ أسود';

  @override
  String get g39BlackBishop => 'فيل أسود';

  @override
  String get g39BlackKnight => 'حصان أسود';

  @override
  String get g39BlackPawn => 'بيدق أسود';

  @override
  String get g40Objective => 'خذ كل قطع الحاسوب أو اتركه بلا حركة.';

  @override
  String get g40Rule1 => 'أنت تلعب بالأحمر وتبدأ، صعودًا في اللوحة.';

  @override
  String get g40Rule2 => 'تتحرك القطع مربعًا واحدًا قطريًا إلى مربع داكن.';

  @override
  String get g40Rule3 => 'اقفز فوق قطعة معادية مجاورة لأسرها.';

  @override
  String get g40Rule4 => 'الأسر إلزامي — إن وُجدت قفزة فعليك القيام بها.';

  @override
  String get g40Rule5 =>
      'القفزة التي يمكن أن تستمر يجب أن تستمر في الدور نفسه.';

  @override
  String get g40Rule6 =>
      'بلوغ الصف الأخير يتوّج القطعة ملكًا، والملك يتحرك في الاتجاهين.';

  @override
  String get g40Tip1 =>
      'لأن الأسر إلزامي، فتقديم قطعة قد يجرّ الحاسوب إلى حيث لا يريد.';

  @override
  String get g40Tip2 => 'الحفاظ على صفك الخلفي يمنع الحاسوب من التتويج.';

  @override
  String get g40Tip3 =>
      'إذا مرت 80 دورًا بلا أسر أو حركة قطعة عادية فاللعبة تعادل.';

  @override
  String get g40DrawStatus => 'تعادل — لا تقدّم منذ مدة.';

  @override
  String get g40KeepJumping => 'واصل القفز — هذا إلزامي.';

  @override
  String get g40MustCapture => 'يجب أن تأسر.';

  @override
  String get g40YourTurn => 'دورك — أنت تلعب بالأحمر.';

  @override
  String get g40DrawBanner => 'لم يتمكن أي طرف من التقدم';

  @override
  String get g40Won => 'أخليت اللوحة';

  @override
  String get g40Lost => 'أخلى الحاسوب اللوحة';

  @override
  String get g40RedPiece => 'قطعة حمراء';

  @override
  String get g40RedKing => 'ملك أحمر';

  @override
  String get g40BlackPiece => 'قطعة سوداء';

  @override
  String get g40BlackKing => 'ملك أسود';

  @override
  String get g40Movable => 'قابلة للتحريك';

  @override
  String commonColumn(Object column) {
    return 'العمود $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'العمود $column، الورقة $position';
  }

  @override
  String get commonFaceDown => 'مقلوبة';

  @override
  String commonFoundation(Object suit) {
    return 'أساس $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$rank $suit';
  }

  @override
  String get commonRankAce => 'آص';

  @override
  String get commonRankJack => 'ولد';

  @override
  String get commonRankQueen => 'بنت';

  @override
  String get commonRankKing => 'شايب';

  @override
  String get commonSuitSpades => 'البستوني';

  @override
  String get commonSuitHearts => 'الكبة';

  @override
  String get commonSuitDiamonds => 'الديناري';

  @override
  String get commonSuitClubs => 'السباتي';

  @override
  String get commonHome => 'في الأساس';

  @override
  String get commonNewDeal => 'توزيع جديد';

  @override
  String get commonAllFoundations => 'اكتملت الأسس الأربعة.';

  @override
  String get commonTapDestination => 'اضغط حيث يجب أن تذهب الورقة.';

  @override
  String get commonHint => 'تلميح';

  @override
  String get commonOpponent => 'الخصم';

  @override
  String commonPlayingLevel(Object level) {
    return 'المستوى: $level';
  }

  @override
  String get commonNotRecordedHint => 'لم يُسجَّل — استخدمت تلميحًا';

  @override
  String get commonLeft => 'المتبقي';

  @override
  String get commonGiven => 'معطى';

  @override
  String get commonPlayable => 'متاح للعب';

  @override
  String get g41Objective => 'أزل كل القطع الـ 144 بأخذ أزواج متطابقة.';

  @override
  String get g41Rule1 =>
      'تكون القطعة حرة إذا لم يكن فوقها شيء وكان جانبها الأيسر أو الأيمن خاليًا.';

  @override
  String get g41Rule2 => 'اضغط على قطعتين حرتين من النوع نفسه لأخذهما.';

  @override
  String get g41Rule3 => 'أي زهرة تطابق أي زهرة أخرى، وأي فصل يطابق أي فصل.';

  @override
  String get g41Rule4 => 'عند نفاد الحركات، يعيد «الخلط» توزيع القطع المتبقية.';

  @override
  String get g41Tip1 =>
      'يمكن إنهاء كل توزيع، لكن ليست كل حركة مسموحة تقود إلى الفوز.';

  @override
  String get g41Tip2 => 'خذ القطع من الأعلى ومن الأطراف أولًا — فهي تحرر أكثر.';

  @override
  String get g41Tip3 =>
      'التراجع ينقذك إن علقت؛ والتلميح يُظهر زوجًا لا يزال يقود إلى النهاية.';

  @override
  String get g41Cleared => 'أُخليت اللوحة.';

  @override
  String get g41NoMovesUndo => 'لا حركات متبقية — تراجع أو اخلط.';

  @override
  String get g41NoMovesShuffle => 'لا حركات متبقية — اخلط لتتابع.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count قطعة.',
      many: 'بقيت $count قطعة.',
      few: 'بقيت $count قطع.',
      two: 'بقيت قطعتان.',
      one: 'بقيت قطعة واحدة.',
      zero: 'لم تبقَ قطع.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'اخلط';

  @override
  String get g41Shuffles => 'الخلطات';

  @override
  String get g41NoShuffle => 'أُخليت دون خلط';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُخليت بـ $count خلطة',
      many: 'أُخليت بـ $count خلطة',
      few: 'أُخليت بـ $count خلطات',
      two: 'أُخليت بخلطتين',
      one: 'أُخليت بخلطة واحدة',
      zero: 'أُخليت دون خلط',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'القطعة $slot';
  }

  @override
  String get g41Free => 'حرة';

  @override
  String get g41Blocked => 'محجوبة';

  @override
  String get g41Hinted => 'مقترحة';

  @override
  String g41Circles(Object number) {
    return 'دوائر $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'خيزران $number';
  }

  @override
  String g41Characters(Object number) {
    return 'رموز $number';
  }

  @override
  String get g41WindEast => 'ريح الشرق';

  @override
  String get g41WindSouth => 'ريح الجنوب';

  @override
  String get g41WindWest => 'ريح الغرب';

  @override
  String get g41WindNorth => 'ريح الشمال';

  @override
  String get g41DragonRed => 'التنين الأحمر';

  @override
  String get g41DragonGreen => 'التنين الأخضر';

  @override
  String get g41DragonWhite => 'التنين الأبيض';

  @override
  String g41Flower(Object number) {
    return 'زهرة $number';
  }

  @override
  String g41Season(Object number) {
    return 'فصل $number';
  }

  @override
  String get g42Objective => 'ابنِ الأسس الأربعة من الآص إلى الشايب.';

  @override
  String get g42Rule1 =>
      'اضغط على ورقة لالتقاطها ثم على مكانها. التراجع يلغي حركة لكنه يُحسب حركة بحد ذاته.';

  @override
  String get g42Rule2 => 'على الطاولة تُرصّ الأوراق تنازليًا بألوان متناوبة.';

  @override
  String get g42Rule3 => 'لا يبدأ عمودًا فارغًا إلا الشايب.';

  @override
  String get g42Rule4 => 'لا تتحرك سلسلة أوراق معًا إلا إذا كانت مرتبة.';

  @override
  String get g42Rule5 =>
      'اضغط على الرزمة لقلب ورقة — أو ثلاث معًا، والعليا فقط قابلة للعب، إن اخترت «اسحب ثلاثًا» من القائمة. تُعاد الرزمة عند نفادها.';

  @override
  String get g42Tip1 => 'اكشف الأوراق المقلوبة مبكرًا — العمود المدفون عبء.';

  @override
  String get g42Tip2 =>
      'إرسال ورقة إلى الأساس مبكرًا قد يحرم ورقة كانت تحتاجها. يمكنك دائمًا إعادتها.';

  @override
  String get g42Tip3 => 'بعد كشف كل الأوراق، يتولى «الإنهاء» الباقي.';

  @override
  String get g42EveryCardUp => 'كل الأوراق مكشوفة — أنهِها.';

  @override
  String g42HomeCount(Object count) {
    return '$count من 52 في الأساس.';
  }

  @override
  String get g42Draw => 'السحب';

  @override
  String get g42DrawOne => 'اسحب ورقة واحدة';

  @override
  String get g42DrawThree => 'اسحب ثلاثًا — أصعب';

  @override
  String get g42Finish => 'إنهاء';

  @override
  String get g42StockRecycle => 'الرزمة فارغة، اضغط لإعادتها';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الرزمة، $count ورقة',
      many: 'الرزمة، $count ورقة',
      few: 'الرزمة، $count أوراق',
      two: 'الرزمة، ورقتان',
      one: 'الرزمة، ورقة واحدة',
      zero: 'الرزمة، لا أوراق',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'المهملات';

  @override
  String get g43Objective => 'ابنِ الأسس الأربعة من الآص إلى الشايب.';

  @override
  String get g43Rule1 => 'كل الأوراق مكشوفة من البداية — لا شيء مخفي.';

  @override
  String get g43Rule2 => 'التراجع يلغي حركة لكنه يُحسب حركة بحد ذاته.';

  @override
  String get g43Rule3 => 'على الطاولة تُرصّ الأوراق تنازليًا بألوان متناوبة.';

  @override
  String get g43Rule4 => 'أي ورقة يمكن أن تبدأ عمودًا فارغًا.';

  @override
  String get g43Rule5 => 'تتسع الخلية الحرة لورقة واحدة.';

  @override
  String get g43Rule6 =>
      'لا تتحرك السلسلة إلا إذا أمكن للخلايا الحرة نقلها ورقةً ورقة.';

  @override
  String get g43Tip1 =>
      'حد النقل هو (الخلايا الحرة + 1) × 2 لكل عمود فارغ، فإبقاء الخلايا حرة هو ما يتيح لك تحريك أي شيء.';

  @override
  String get g43Tip2 => 'إفراغ عمود أثمن مما يبدو — فهو يضاعف ما يمكنك نقله.';

  @override
  String get g43Tip3 =>
      'كل توزيع تقريبًا قابل للفوز، فالطريق المسدود غالبًا خطأ لا سوء حظ.';

  @override
  String get g43NoMoves => 'لا حركات متبقية — وزّع من جديد.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تحمل $count ورقة — اضغط على وجهة.',
      many: 'تحمل $count ورقة — اضغط على وجهة.',
      few: 'تحمل $count أوراق — اضغط على وجهة.',
      two: 'تحمل ورقتين — اضغط على وجهة.',
      one: 'تحمل ورقة واحدة — اضغط على وجهة.',
      zero: 'لا أوراق في يدك.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يمكن نقل $count ورقة دفعة واحدة.',
      many: 'يمكن نقل $count ورقة دفعة واحدة.',
      few: 'يمكن نقل $count أوراق دفعة واحدة.',
      two: 'يمكن نقل ورقتين دفعة واحدة.',
      one: 'يمكن نقل ورقة واحدة دفعة واحدة.',
      zero: 'لا يمكن نقل أي ورقة.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'الخلية الحرة $number';
  }

  @override
  String get g44Objective =>
      'كوّن ثماني سلاسل من الشايب إلى الآص. كل سلسلة مكتملة تغادر اللوحة.';

  @override
  String get g44Rule1 =>
      'ضع الورقة على ورقة أعلى منها برتبة واحدة بالضبط — 7 فوق 8.';

  @override
  String get g44Rule2 =>
      'تتحرك السلسلة التنازلية كوحدة واحدة إن لم يكن فوقها شيء.';

  @override
  String get g44Rule3 => 'أي ورقة يمكن أن تبدأ عمودًا فارغًا.';

  @override
  String get g44Rule4 =>
      'التوزيع يضيف ورقة إلى كل عمود، لكن فقط إن لم يكن أي عمود فارغًا.';

  @override
  String get g44Rule5 => 'الورقة المقلوبة التي تنكشف تُقلب.';

  @override
  String get g44Tip1 =>
      'أفرغ عمودًا متى استطعت — فهو المكان الوحيد الذي يذهب إليه الشايب.';

  @override
  String get g44Tip2 =>
      'قبل التوزيع تأكد أن كل عمود يستطيع استقبال الورقة القادمة؛ فالتوزيع غير المفيد يصعب التعافي منه.';

  @override
  String get g44Tip3 =>
      'التراجع غير محدود حتى آخر توزيع، فالتجربة لا تكلّف شيئًا.';

  @override
  String get g44AllRuns => 'اكتملت السلاسل الثماني.';

  @override
  String get g44HoldingOne => 'تحمل ورقة — اضغط حيث تذهب.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تحمل $count ورقة — اضغط حيث تذهب.',
      many: 'تحمل $count ورقة — اضغط حيث تذهب.',
      few: 'تحمل $count أوراق — اضغط حيث تذهب.',
      two: 'تحمل ورقتين — اضغط حيث تذهبان.',
      one: 'تحمل ورقة واحدة — اضغط حيث تذهب.',
      zero: 'لا أوراق في يدك.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'لا حركات متبقية ولا شيء للتراجع عنه.';

  @override
  String get g44FillEmpty => 'املأ العمود الفارغ قبل التوزيع.';

  @override
  String get g44NoMoves => 'لا حركات متبقية — تراجع أو وزّع من جديد.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count توزيع متبقٍّ',
      many: '$count توزيعًا متبقيًا',
      few: '$count توزيعات متبقية',
      two: 'توزيعان متبقيان',
      one: 'توزيع واحد متبقٍّ',
      zero: 'لا توزيعات متبقية',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ورقة مقلوبة.',
      many: '$count ورقة مقلوبة.',
      few: '$count أوراق مقلوبة.',
      two: 'ورقتان مقلوبتان.',
      one: 'ورقة واحدة مقلوبة.',
      zero: 'لا أوراق مقلوبة.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'السلاسل';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return 'اكتملت $done من $total سلاسل';
  }

  @override
  String g44Deal(Object count) {
    return 'وزّع ($count)';
  }

  @override
  String get g44CanDrop => 'يمكن الإفلات هنا';

  @override
  String get g45Objective => 'أنهِ اللعبة بأحجار في مخزنك أكثر من خصمك.';

  @override
  String get g45Rule1 => 'اضغط على إحدى حفرك الست لتأخذ أحجارها.';

  @override
  String get g45Rule2 =>
      'تُوزَّع الأحجار حجرًا في كل حفرة عكس عقارب الساعة، في مخزنك لا في مخزن خصمك أبدًا.';

  @override
  String get g45Rule3 => 'إذا وقع آخر حجر في مخزنك، تلعب مرة أخرى.';

  @override
  String get g45Rule4 =>
      'إذا وقع في حفرة فارغة في جهتك، تأسر ذلك الحجر وكل ما في الحفرة المقابلة.';

  @override
  String get g45Rule5 => 'عندما تنفد أحجار جهة، يحتفظ الطرف الآخر بما تبقى.';

  @override
  String get g45Tip1 =>
      'الأدوار الإضافية تتسلسل — ابحث عن حفرة يصل عدد أحجارها إلى مخزنك تمامًا، ثم ابحث مجددًا.';

  @override
  String get g45Tip2 => 'الحفرة الفارغة في جهتك فخ ينتظر أسرًا.';

  @override
  String get g45Tip3 => 'انتبه لما تتركه حركتك مقابل حفر خصمك الفارغة.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'فزت $you–$opponent.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'فاز الخصم $opponent–$you.';
  }

  @override
  String g45Draw(Object count) {
    return 'تعادل بـ $count لكلٍّ.';
  }

  @override
  String get g45Thinking => 'الخصم يفكر…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُسر $count حجر.',
      many: 'أُسر $count حجرًا.',
      few: 'أُسرت $count أحجار.',
      two: 'أُسر حجران.',
      one: 'أُسر حجر واحد.',
      zero: 'لم يُأسر شيء.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'دور إضافي — العب مجددًا.';

  @override
  String get g45OpponentFreeTurn => 'حصل الخصم على دور إضافي.';

  @override
  String get g45YourTurn => 'دورك — اضغط على إحدى حفرك.';

  @override
  String g45OpponentPit(Object number) {
    return 'حفرة الخصم $number';
  }

  @override
  String g45YourPit(Object number) {
    return 'حفرتك $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place، $count حجر',
      many: '$place، $count حجرًا',
      few: '$place، $count أحجار',
      two: '$place، حجران',
      one: '$place، حجر واحد',
      zero: '$place، لا أحجار',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'مخزنك';

  @override
  String get g45OpponentStore => 'مخزن الخصم';

  @override
  String get g46Objective => 'انقل الكومة كاملة إلى وتد آخر.';

  @override
  String get g46Rule1 =>
      'اضغط على وتد لرفع قرصه العلوي، ثم على المكان الذي يذهب إليه.';

  @override
  String get g46Rule2 => 'يتحرك قرص واحد فقط في كل مرة.';

  @override
  String get g46Rule3 => 'لا يجوز أن يستقر قرص فوق قرص أصغر منه.';

  @override
  String get g46Rule4 => 'يُحتسب الانتهاء على أي من الوتدين الآخرين.';

  @override
  String get g46Tip1 =>
      'يحتاج N من الأقراص إلى 2^N − 1 حركة على الأقل: 7 لثلاثة، و63 لستة.';

  @override
  String get g46Tip2 =>
      'لنقل N من الأقراص عليك أولًا إزاحة N−1 منها — هذا هو اللغز كله في جملة واحدة.';

  @override
  String get g46Tip3 => 'التراجع مجاني — يحذف الحركة من عدادك أيضًا.';

  @override
  String g46SolvedPerfect(Object count) {
    return 'حُلّ في $count — أقل عدد ممكن.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return 'حُلّ في $moves، بزيادة $wasted عن اللازم.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'جرّب القرص $disc: $from → $to.';
  }

  @override
  String get g46TapPeg => 'اضغط على وتد لوضعه.';

  @override
  String g46MovesLeft(Object count) {
    return '$count حركة على الأقل من هنا.';
  }

  @override
  String get g46BestPossible => 'أفضل ممكن';

  @override
  String g46PerfectBanner(Object count) {
    return 'مثالي — $count حركة';
  }

  @override
  String g46FewestFor(Object count) {
    return 'أقل عدد ممكن لـ $count أقراص';
  }

  @override
  String g46FewestIs(Object count) {
    return 'أقل عدد ممكن هو $count';
  }

  @override
  String get g46Discs => 'الأقراص';

  @override
  String g46Peg(Object name) {
    return 'الوتد $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'الأقراص $list';
  }

  @override
  String get g46HintTarget => 'هدف التلميح';

  @override
  String get g47Objective =>
      'امشِ من الزاوية العلوية اليسرى إلى النجمة في أسفل اليمين.';

  @override
  String get g47Rule1 => 'اسحب على المتاهة أو استخدم الأسهم للتحرك خلية واحدة.';

  @override
  String get g47Rule2 => 'الجدران تمنع الحركة — لا يمكنك العبور إلا من فتحة.';

  @override
  String get g47Rule3 => 'في كل متاهة طريق واحد فقط بين أي خليتين.';

  @override
  String get g47Rule4 =>
      'الخطوات للخلف تُحسب أيضًا، فالمنعطف الخاطئ يكلّفك مرتين.';

  @override
  String get g47Tip1 =>
      'يُظهر التلميح الخطوة التالية في أقصر طريق من موقعك الحالي، لا من البداية.';

  @override
  String get g47Tip2 =>
      'الجولة التي استُخدم فيها تلميح لا تُسجَّل كأفضل نتيجة.';

  @override
  String get g47Tip3 =>
      'اتباع الجدار من جهة واحدة يخرجك دائمًا من المتاهة المثالية، وإن نادرًا بأقصر طريق.';

  @override
  String g47SolvedPerfect(Object count) {
    return 'حُلّ في $count خطوة — أقل عدد ممكن.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return 'حُلّ في $steps خطوة — وكان $optimal ممكنًا.';
  }

  @override
  String get g47RouteShown => 'الطريق معروض.';

  @override
  String get g47KeepGoing => 'تابع.';

  @override
  String g47TryMoving(Object direction) {
    return 'جرّب التحرك: $direction.';
  }

  @override
  String g47StepsLeft(Object count) {
    return '$count خطوة على الأقل من هنا.';
  }

  @override
  String get g47BackToStart => 'العودة إلى البداية';

  @override
  String get g47Steps => 'الخطوات';

  @override
  String get g47Shortest => 'الأقصر';

  @override
  String g47PerfectBanner(Object count) {
    return 'طريق مثالي — $count خطوة';
  }

  @override
  String g47SolvedBanner(Object count) {
    return 'حُلّ في $count خطوة';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'أقصر طريق كان $count خطوة';
  }

  @override
  String get g47NewMaze => 'متاهة جديدة';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'متاهة $size في $size. أنت في الصف $row، العمود $col. على بُعد $steps خطوة من الهدف.';
  }

  @override
  String get g47Solve => 'حُلّ';

  @override
  String g47Move(Object direction) {
    return 'تحرك: $direction';
  }

  @override
  String get g47Blocked => 'مسدود';

  @override
  String get g48Objective =>
      'شاهد خوارزميتي بحث تجدان أقصر طريق عبر الشبكة نفسها، ولاحظ مدى اختلاف عملهما.';

  @override
  String get g48Rule1 =>
      'اسحب على الشبكة لرسم جدران، أو اضغط على جدار لإزالته.';

  @override
  String get g48Rule2 => 'الزاوية الخضراء هي البداية والحمراء هي الهدف.';

  @override
  String get g48Rule3 => 'البحث بالعرض أولًا ينتشر بالتساوي في كل الاتجاهات.';

  @override
  String get g48Rule4 => 'تستخدم A* المسافة المتبقية دليلًا، فتتجه نحو الهدف.';

  @override
  String get g48Rule5 =>
      'كلتاهما تعيدان دائمًا أقصر طريق — الفرق في مقدار الجهد المبذول لإيجاده.';

  @override
  String get g48Tip1 =>
      'شغّل الاثنتين على شبكة واحدة لترى الفرق: تفحص A* عادة ما يزيد قليلًا عن نصف الخلايا.';

  @override
  String get g48Tip2 =>
      'أغلق ممرًا فتفقد A* أفضليتها — فالتقدير لا يفيد إلا إن كان الخط المباشر صحيحًا تقريبًا.';

  @override
  String get g48Tip3 =>
      'الشبكات العشوائية تُبقي طريقًا مفتوحًا دائمًا، فلا يفشل البحث إلا إن أغلقته بنفسك.';

  @override
  String get g48Searching => 'جارٍ البحث…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'ارسم جدرانًا ثم شغّل $algorithm.';
  }

  @override
  String get g48NoRouteRemove => 'لا طريق — أزل جدارًا أو ولّد شبكة عشوائية.';

  @override
  String get g48NoRoute => 'لا طريق إلى الهدف.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return 'فحصت $algorithm خلايا أقل من $other بمقدار $count.';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return 'فحصت $algorithm خلايا أكثر من $other بمقدار $count.';
  }

  @override
  String get g48Same => 'فحصت الاثنتان العدد نفسه من الخلايا.';

  @override
  String g48Found(Object steps, Object cells) {
    return 'وُجد طريق من $steps خطوة بعد فحص $cells خلية.';
  }

  @override
  String get g48LookedAt => 'المفحوصة';

  @override
  String get g48Route => 'الطريق';

  @override
  String get g48BestAStar => 'أفضل A*';

  @override
  String g48Run(Object algorithm) {
    return 'شغّل $algorithm';
  }

  @override
  String get g48Random => 'عشوائي';

  @override
  String get g48Clear => 'مسح';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return 'فحصت $algorithm $cells خلية، والطريق $steps خطوة';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: $cells خلية · $steps خطوة';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'الشبكة، $walls جدار. فُحصت $cells خلية.';
  }

  @override
  String get g48NoRouteShown => 'لا طريق معروض.';

  @override
  String g48RouteOf(Object steps) {
    return 'طريق من $steps خطوة.';
  }

  @override
  String get g48BfsDesc => 'يستكشف بالتساوي في كل الاتجاهات.';

  @override
  String get g48AStarDesc => 'يتجه نحو الهدف باستخدام مسافة مانهاتن.';

  @override
  String get g49Objective =>
      'صِل الجزر بالجسور بحيث يكون لكل جزيرة عددها بالضبط، وتترابط كل الجزر في مجموعة واحدة.';

  @override
  String get g49Rule1 => 'اضغط على جزيرة ثم على أخرى لبناء جسر بينهما.';

  @override
  String get g49Rule2 =>
      'اضغط الزوج نفسه مجددًا لجسر مزدوج، ومرة أخرى للإزالة.';

  @override
  String get g49Rule3 => 'تمتد الجسور أفقيًا أو عموديًا — لا قطريًا أبدًا.';

  @override
  String get g49Rule4 => 'لا يجوز أن تتقاطع الجسور أو تمر فوق جزيرة.';

  @override
  String get g49Rule5 => 'تكتمل الجزيرة عندما يطابق عدد جسورها رقمها.';

  @override
  String get g49Tip1 =>
      'الجزيرة التي تُظهر 8 تأخذ جسرين في الاتجاهات الأربعة، فرسمها أولًا آمن دائمًا.';

  @override
  String get g49Tip2 =>
      'لا يمكن وصل 1 بجوار 1 أبدًا — فذلك يعزل الزوج عن البقية.';

  @override
  String get g49Tip3 =>
      'إكمال كل الأرقام لا يكفي: يجب أن تترابط كل الجزر في مجموعة واحدة.';

  @override
  String get g49Building => 'جارٍ بناء لغز…';

  @override
  String get g49Connected => 'كل الجزر متصلة.';

  @override
  String g49NeedsMore(Object count) {
    return 'اضغط على جزيرة أخرى — هذه تحتاج $count أخرى.';
  }

  @override
  String get g49IslandDone =>
      'هذه الجزيرة مكتملة. اضغط على أخرى للوصل في مكان آخر.';

  @override
  String get g49NotConnected => 'تحققت كل الأرقام، لكن الجزر ليست كلها متصلة.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جزيرة لا تزال تحتاج جسورًا.',
      many: '$count جزيرة لا تزال تحتاج جسورًا.',
      few: '$count جزر لا تزال تحتاج جسورًا.',
      two: 'جزيرتان لا تزالان تحتاجان جسورًا.',
      one: 'جزيرة واحدة لا تزال تحتاج جسورًا.',
      zero: 'لا جزر تحتاج جسورًا.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'امسح الجسور';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'جزيرة في الصف $row العمود $col، تحتاج $needed، لديها $built';
  }

  @override
  String get g49Done => 'مكتملة';

  @override
  String get g50Objective => 'املأ كل خلية فارغة بـ 0 أو 1 دون كسر أي قاعدة.';

  @override
  String get g50Rule1 => 'اضغط على خلية للتبديل: فارغة، 0، 1، ثم فارغة.';

  @override
  String get g50Rule2 =>
      'لا يجوز أن تتجاور ثلاثة أرقام متماثلة أفقيًا أو عموديًا.';

  @override
  String get g50Rule3 => 'يحتوي كل صف وكل عمود على عدد متساوٍ من 0 و1.';

  @override
  String get g50Rule4 => 'لا يجوز أن يتطابق صفان، ولا أن يتطابق عمودان.';

  @override
  String get g50Rule5 => 'الأرقام المعطاة مظللة ولا يمكن تغييرها.';

  @override
  String get g50Tip1 =>
      'زوج مثل 0 0 يفرض 1 على الجانبين — ابحث عن هذه الحركة أولًا.';

  @override
  String get g50Tip2 => 'الفراغ بين رقمين متماثلين، 1 _ 1، يأخذ الرقم الآخر.';

  @override
  String get g50Tip3 => 'عندما يكتمل عدد الآحاد في صف، فكل خلية متبقية 0.';

  @override
  String get g50AllRules => 'تحققت كل القواعد.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خلية تكسر قاعدة.',
      many: '$count خلية تكسر قاعدة.',
      few: '$count خلايا تكسر قاعدة.',
      two: 'خليتان تكسران قاعدة.',
      one: 'خلية واحدة تكسر قاعدة.',
      zero: 'لا خلايا تكسر قاعدة.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'الشبكة ممتلئة لكن هناك خطأ ما.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count خلية لملئها.',
      many: 'بقيت $count خلية لملئها.',
      few: 'بقيت $count خلايا لملئها.',
      two: 'بقيت خليتان لملئهما.',
      one: 'بقيت خلية واحدة لملئها.',
      zero: 'لا خلايا متبقية.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'أخفِ الأخطاء';

  @override
  String get commonShowMistakes => 'أظهر الأخطاء';

  @override
  String get commonClearEntries => 'امسح إدخالاتي';

  @override
  String get commonRevealCell => 'اكشف خلية';

  @override
  String get commonBreaksRule => 'تكسر قاعدة';

  @override
  String get g51Objective =>
      'اكتشف أي بيت يحمل كل قيمة من كل فئة، ثم أجب عن السؤال.';

  @override
  String get g51Rule1 => 'تقف البيوت في صف واحد، مرقّمة بدءًا من 1 على اليسار.';

  @override
  String get g51Rule2 =>
      '«الكلاسيكي» هو اللغز الشهير ذو البيوت الخمسة. أما «سهل» و«متوسط» و«صعب» فتولّد في كل مرة لغزًا جديدًا من 3 أو 4 أو 5 بيوت.';

  @override
  String get g51Rule3 =>
      'تظهر كل قيمة في بيت واحد بالضبط، فلا تتكرر أي قيمة في صف من الشبكة.';

  @override
  String get g51Rule4 => 'اضغط على خلية للتنقل بين قيم تلك الفئة.';

  @override
  String get g51Rule5 => 'تكفي الأدلة لتحديد ترتيب واحد فقط لا غير.';

  @override
  String get g51Tip1 =>
      '«النرويجي يسكن البيت الأول» و«ساكن البيت الأوسط يشرب الحليب» يحدد كلٌّ منهما خلية مباشرة، فابدأ منهما.';

  @override
  String get g51Tip2 =>
      '«بجوار» تعني على أي من الجانبين، أما «مباشرة على اليسار» فلا.';

  @override
  String get g51Tip3 =>
      'قائمة الأدلة على بعد ضغطة دائمًا، وتُبرز الأدلة التي تناقضها شبكتك حاليًا.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دليل متناقض.',
      many: '$count دليلًا متناقضًا.',
      few: '$count أدلة متناقضة.',
      two: 'دليلان متناقضان.',
      one: 'دليل واحد متناقض.',
      zero: 'لا أدلة متناقضة.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => 'استُخدمت قيمة مرتين في الصف نفسه.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count خلية لاستنتاجها.',
      many: 'بقيت $count خلية لاستنتاجها.',
      few: 'بقيت $count خلايا لاستنتاجها.',
      two: 'بقيت خليتان لاستنتاجهما.',
      one: 'بقيت خلية واحدة لاستنتاجها.',
      zero: 'لا خلايا متبقية.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'اللغز';

  @override
  String get g51ClassicOption => 'الكلاسيكي (5 بيوت)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level ($houses بيوت، جديد في كل مرة)';
  }

  @override
  String get g51ClearGrid => 'امسح الشبكة';

  @override
  String get g51StopChecking => 'أوقف التحقق';

  @override
  String get g51CheckWork => 'تحقق من حلّي';

  @override
  String get g51StartOver => 'ابدأ من جديد';

  @override
  String get g51NewRiddle => 'لغز جديد';

  @override
  String get g51ClassicLine => 'اللغز الكلاسيكي · 5 بيوت';

  @override
  String g51SizeLine(Object level, Object houses) {
    return 'لغز $level · $houses بيوت';
  }

  @override
  String get g51Grid => 'الشبكة';

  @override
  String get g51Clues => 'الأدلة';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'الدليل $number. $clue';
  }

  @override
  String get g51Contradicts => 'شبكتك تناقض هذا الدليل.';

  @override
  String g51House(Object number) {
    return 'البيت $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category، البيت $house';
  }

  @override
  String get g51UsedTwice => 'مستخدمة مرتين';

  @override
  String get g51Wrong => 'خطأ';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return '$who يسكن في البيت $house.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$a هو $b.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return '$a و$b جاران، و$a يسكن على اليسار.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return '$a و$b يسكنان في بيتين متجاورين.';
  }

  @override
  String g51Question(Object who) {
    return 'من هو $who؟';
  }

  @override
  String get g51ClassicQuestion => 'من يملك السمكة؟';

  @override
  String get g51Classic1 => 'البريطاني يسكن البيت الأحمر.';

  @override
  String get g51Classic2 => 'السويدي يربي الكلاب.';

  @override
  String get g51Classic3 => 'الدنماركي يشرب الشاي.';

  @override
  String get g51Classic4 => 'البيت الأخضر يقع مباشرة على يسار البيت الأبيض.';

  @override
  String get g51Classic5 => 'صاحب البيت الأخضر يشرب القهوة.';

  @override
  String get g51Classic6 => 'من يدخن Marlboro يربي الطيور.';

  @override
  String get g51Classic7 => 'صاحب البيت الأصفر يدخن Dunhill.';

  @override
  String get g51Classic8 => 'ساكن البيت الأوسط يشرب الحليب.';

  @override
  String get g51Classic9 => 'النرويجي يسكن البيت الأول.';

  @override
  String get g51Classic10 => 'مدخن Blend يسكن بجوار صاحب القطط.';

  @override
  String get g51Classic11 => 'صاحب الخيول يسكن بجوار مدخن Dunhill.';

  @override
  String get g51Classic12 => 'مدخن BlueMaster يشرب الجعة.';

  @override
  String get g51Classic13 => 'الألماني يدخن Prince.';

  @override
  String get g51Classic14 => 'النرويجي يسكن بجوار البيت الأزرق.';

  @override
  String get g51Classic15 => 'لمدخن Blend جار يشرب الماء.';

  @override
  String get g51CatNationality => 'الجنسية';

  @override
  String get g51CatColour => 'اللون';

  @override
  String get g51CatPet => 'الحيوان';

  @override
  String get g51CatDrink => 'المشروب';

  @override
  String get g51CatHobby => 'الهواية';

  @override
  String get g51CatSmoke => 'السجائر';

  @override
  String get g51VBrit => 'بريطاني';

  @override
  String get g51VSwede => 'سويدي';

  @override
  String get g51VDane => 'دنماركي';

  @override
  String get g51VNorwegian => 'نرويجي';

  @override
  String get g51VGerman => 'ألماني';

  @override
  String get g51VItalian => 'إيطالي';

  @override
  String get g51VRed => 'أحمر';

  @override
  String get g51VGreen => 'أخضر';

  @override
  String get g51VWhite => 'أبيض';

  @override
  String get g51VYellow => 'أصفر';

  @override
  String get g51VBlue => 'أزرق';

  @override
  String get g51VOrange => 'برتقالي';

  @override
  String get g51VDog => 'كلب';

  @override
  String get g51VCat => 'قطة';

  @override
  String get g51VBird => 'طائر';

  @override
  String get g51VHorse => 'حصان';

  @override
  String get g51VFish => 'سمكة';

  @override
  String get g51VRabbit => 'أرنب';

  @override
  String get g51VTea => 'شاي';

  @override
  String get g51VCoffee => 'قهوة';

  @override
  String get g51VMilk => 'حليب';

  @override
  String get g51VJuice => 'عصير';

  @override
  String get g51VWater => 'ماء';

  @override
  String get g51VCocoa => 'كاكاو';

  @override
  String get g51VBeer => 'جعة';

  @override
  String get g51VChess => 'الشطرنج';

  @override
  String get g51VPainting => 'الرسم';

  @override
  String get g51VGardening => 'البستنة';

  @override
  String get g51VCycling => 'ركوب الدراجات';

  @override
  String get g51VMusic => 'الموسيقى';

  @override
  String get g51VReading => 'القراءة';

  @override
  String get g51PBrit => 'البريطاني';

  @override
  String get g51PSwede => 'السويدي';

  @override
  String get g51PDane => 'الدنماركي';

  @override
  String get g51PNorwegian => 'النرويجي';

  @override
  String get g51PGerman => 'الألماني';

  @override
  String get g51PItalian => 'الإيطالي';

  @override
  String get g51PRed => 'ساكن البيت الأحمر';

  @override
  String get g51PGreen => 'ساكن البيت الأخضر';

  @override
  String get g51PWhite => 'ساكن البيت الأبيض';

  @override
  String get g51PYellow => 'ساكن البيت الأصفر';

  @override
  String get g51PBlue => 'ساكن البيت الأزرق';

  @override
  String get g51POrange => 'ساكن البيت البرتقالي';

  @override
  String get g51PDog => 'صاحب الكلب';

  @override
  String get g51PCat => 'صاحب القطة';

  @override
  String get g51PBird => 'صاحب الطائر';

  @override
  String get g51PHorse => 'صاحب الحصان';

  @override
  String get g51PFish => 'صاحب السمكة';

  @override
  String get g51PRabbit => 'صاحب الأرنب';

  @override
  String get g51PTea => 'شارب الشاي';

  @override
  String get g51PCoffee => 'شارب القهوة';

  @override
  String get g51PMilk => 'شارب الحليب';

  @override
  String get g51PJuice => 'شارب العصير';

  @override
  String get g51PWater => 'شارب الماء';

  @override
  String get g51PCocoa => 'شارب الكاكاو';

  @override
  String get g51PChess => 'لاعب الشطرنج';

  @override
  String get g51PPainting => 'الرسام';

  @override
  String get g51PGardening => 'البستاني';

  @override
  String get g51PCycling => 'راكب الدراجة';

  @override
  String get g51PMusic => 'الموسيقي';

  @override
  String get g51PReading => 'القارئ';

  @override
  String get commonClearCell => 'امسح الخلية';

  @override
  String get commonPickCellFirst => 'اختر خلية أولًا';

  @override
  String get commonRepeated => 'مكرر';

  @override
  String commonNumberButton(Object number) {
    return 'الرقم $number';
  }

  @override
  String commonNumberCell(Object number) {
    return 'الرقم $number';
  }

  @override
  String get g52Objective => 'ضع نجمتين في كل صف وكل عمود وكل منطقة محددة.';

  @override
  String get g52Rule1 =>
      'اضغط على الخلية مرة لوضع نجمة، ومرة ثانية لاستبعادها، ومرة ثالثة لمسحها.';

  @override
  String get g52Rule2 => 'لا يجوز أن تتلامس نجمتان، ولا حتى قطريًا.';

  @override
  String get g52Rule3 => 'يأخذ كل صف وعمود ومنطقة نجمتين بالضبط، لا أكثر.';

  @override
  String get g52Rule4 => 'النقاط مجرد ملاحظات لك؛ لا تؤثر في القواعد.';

  @override
  String get g52Tip1 =>
      'المنطقة المحصورة في صفين يجب أن تستخدمهما معًا، فتُستبعد بقية خلايا هذين الصفين.';

  @override
  String get g52Tip2 =>
      'حين يكتمل في الصف نجمتاه، استبعد بقيته، فهذا يحسم غالبًا منطقة مجاورة.';

  @override
  String get g52Tip3 =>
      'النجمة تستبعد الخلايا الثماني المحيطة بها، وهذا أقوى استنتاج منفرد على اللوحة.';

  @override
  String get g52AllStars => 'في كل صف وعمود ومنطقة نجمتان.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نجمة تكسر قاعدة.',
      many: '$count نجمة تكسر قاعدة.',
      few: '$count نجوم تكسر قاعدة.',
      two: 'نجمتان تكسران قاعدة.',
      one: 'نجمة واحدة تكسر قاعدة.',
      zero: 'لا نجوم تكسر قاعدة.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong => 'وُضعت كل النجوم، لكن هناك خطأ ما.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count نجمة.',
      many: 'بقيت $count نجمة.',
      few: 'بقيت $count نجوم.',
      two: 'بقيت نجمتان.',
      one: 'بقيت نجمة واحدة.',
      zero: 'لم تبقَ نجوم.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'امسح علاماتي';

  @override
  String get g52Stars => 'النجوم';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size، $count نجمة',
      many: '$size×$size، $count نجمة',
      few: '$size×$size، $count نجوم',
      two: '$size×$size، نجمتان',
      one: '$size×$size، نجمة واحدة',
      zero: '$size×$size، بلا نجوم',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'اكشف نجمة';

  @override
  String g52Region(Object region) {
    return 'المنطقة $region';
  }

  @override
  String get g52Star => 'نجمة';

  @override
  String get g52RuledOut => 'مستبعدة';

  @override
  String get g53Objective =>
      'املأ موازين الحرارة بحيث يطابق الرقم بجانب كل صف وعمود عدد خلاياه التي فيها زئبق.';

  @override
  String get g53Rule1 =>
      'يرتفع الزئبق من طرف البصيلة المستديرة ولا يترك فراغًا أبدًا.';

  @override
  String get g53Rule2 =>
      'اضغط على خلية لتملأ حتى تصل إليها، واضغط مجددًا لتفرغ إلى ما تحتها.';

  @override
  String get g53Rule3 =>
      'يمكن ترك ميزان الحرارة فارغًا أو ملؤه حتى القمة أو إلى أي حد بينهما.';

  @override
  String get g53Rule4 => 'تنتمي كل خلية في اللوحة إلى ميزان حرارة واحد بالضبط.';

  @override
  String get g53Tip1 =>
      'الصف الذي يساوي رقمه عرضه يجب أن يمتلئ كله، وهذا يحدد أسفل كل ميزان حرارة يعبره.';

  @override
  String get g53Tip2 =>
      'الرقم صفر يفرغ كل بصيلة في ذلك الخط، والبصيلة التي لا يمكن ملؤها تعني أن ما فوقها لا يمتلئ أيضًا.';

  @override
  String get g53Tip3 =>
      'ابدأ من البصيلات: يجب أن يصل الزئبق إلى خلية قبل أن يمتلئ ما بعدها.';

  @override
  String get g53AllMatch => 'كل الصفوف والأعمدة متطابقة.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خط فيها زئبق زائد.',
      many: '$count خطًا فيها زئبق زائد.',
      few: '$count خطوط فيها زئبق زائد.',
      two: 'خطان فيهما زئبق زائد.',
      one: 'خط واحد فيه زئبق زائد.',
      zero: 'لا خطوط فيها زئبق زائد.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خط لا يتطابق بعد.',
      many: '$count خطًا لا يتطابق بعد.',
      few: '$count خطوط لا تتطابق بعد.',
      two: 'خطان لا يتطابقان بعد.',
      one: 'خط واحد لا يتطابق بعد.',
      zero: 'كل الخطوط متطابقة.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'أفرغ كل الموازين';

  @override
  String get g53LinesLeft => 'خطوط متبقية';

  @override
  String get g53FillOne => 'املأ ميزانًا واحدًا';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'العمود $column يحتاج $needed، وفيه $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'الصف $row يحتاج $needed، وفيه $has';
  }

  @override
  String g53Thermometer(Object number) {
    return 'ميزان الحرارة $number';
  }

  @override
  String get g53Bulb => 'البصيلة';

  @override
  String get g53Tip => 'الطرف';

  @override
  String get g53Middle => 'الوسط';

  @override
  String get g53Filled => 'ممتلئة';

  @override
  String get g54Rule2 =>
      'لا يجوز أن تتجاور ثلاثة أرقام متماثلة أفقيًا أو رأسيًا.';

  @override
  String get g54Rule5 => 'الأرقام المظللة معطاة ولا يمكن تغييرها.';

  @override
  String get g54Tip1 => 'زوج مثل 1 1 يفرض 0 على الجانبين، فابحث عن هذه أولًا.';

  @override
  String get g54Tip2 => 'الفراغ بين رقمين متماثلين، 0 _ 0، يأخذ الرقم الآخر.';

  @override
  String get g54Tip3 =>
      'يحصل الجميع على لغز اليوم نفسه، فاللغز المحلول يبقى محلولًا حتى الغد.';

  @override
  String get g54DailyDone => 'انتهى لغز اليوم. لغز جديد غدًا.';

  @override
  String get g54Today => 'اليوم';

  @override
  String get g54Daily => 'يومي';

  @override
  String get g54Practice => 'تدريب';

  @override
  String g54DailyNumber(Object day) {
    return 'اليومي رقم $day';
  }

  @override
  String get g55Objective =>
      'املأ الشبكة بارتفاعات المباني بحيث يطابق كل رقم على الحافة عدد المباني المرئية من تلك الجهة.';

  @override
  String get g55Rule1 =>
      'يستخدم كل صف وعمود كل ارتفاع من 1 حتى حجم الشبكة مرة واحدة.';

  @override
  String get g55Rule2 => 'يكون المبنى مرئيًا ما لم يقف أمامه مبنى أطول.';

  @override
  String get g55Rule3 =>
      'اضغط على خلية ثم على ارتفاع. اضغط الارتفاع نفسه مجددًا لمسحه.';

  @override
  String get g55Rule4 =>
      'الأرقام خارج الشبكة تعدّ المباني المرئية عند النظر إلى الداخل.';

  @override
  String get g55Tip1 => 'الرقم 1 يعني أن أطول مبنى يقع عند تلك الحافة مباشرة.';

  @override
  String get g55Tip2 =>
      'الرقم المساوي لحجم الشبكة يعني أن الخط يصعد بانتظام: 1، 2، 3، وهكذا.';

  @override
  String get g55Tip3 =>
      'الرقم 2 في شبكة 4×4 يستبعد أطول مبنى من الخليتين الأقرب إلى تلك الحافة.';

  @override
  String get g55AllClues => 'كل الأدلة متطابقة.';

  @override
  String get g55HeightRepeated => 'ارتفاع مكرر في صف أو عمود.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خط لا يطابق دليله.',
      many: '$count خطًا لا يطابق دليله.',
      few: '$count خطوط لا تطابق أدلتها.',
      two: 'خطان لا يطابقان دليليهما.',
      one: 'خط واحد لا يطابق دليله.',
      zero: 'كل الخطوط تطابق أدلتها.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'اختر ارتفاعًا لتلك الخلية.';

  @override
  String g55HeightButton(Object height) {
    return 'الارتفاع $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'الارتفاع $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'الدليل العلوي $number: $clue مرئية، حاليًا $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'الدليل السفلي $number: $clue مرئية، حاليًا $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'الدليل الأيسر $number: $clue مرئية، حاليًا $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'الدليل الأيمن $number: $clue مرئية، حاليًا $visible';
  }

  @override
  String get g55NoMatch => 'لا يتطابق';

  @override
  String get g56Objective =>
      'املأ الشبكة بحيث يستخدم كل صف وعمود كل قيمة مرة واحدة، وتتحقق كل علامة تباين بين خليتين.';

  @override
  String get g56Rule1 =>
      'يستخدم كل صف أو عمود في شبكة N×N كل قيمة من 1 إلى N مرة واحدة.';

  @override
  String get g56Rule2 => 'تشير العلامات بين الخلايا إلى القيمة الأصغر.';

  @override
  String get g56Rule3 =>
      'اضغط على خلية ثم على قيمة. اضغط القيمة نفسها مجددًا لمسحها.';

  @override
  String get g56Rule4 => 'بعض الخلايا فقط معطاة، والعلامات تحمل معظم اللغز.';

  @override
  String get g56Tip1 =>
      'سلسلة علامات في الاتجاه نفسه تحدد الصف كله: في شبكة 5×5 لا يمكن أن تكون a < b < c < d < e إلا 1 2 3 4 5.';

  @override
  String get g56Tip2 =>
      'الخلية على الجانب الأكبر من العلامة لا تكون 1 أبدًا، والتي على الجانب الأصغر لا تكون N أبدًا.';

  @override
  String get g56Tip3 =>
      'كل علامة في اللغز ضرورية، فإن استطعت تجاهل إحداها فقد أخطأت في مكان ما.';

  @override
  String get g56AllSigns => 'كل العلامات متحققة.';

  @override
  String get g56ValueRepeated => 'قيمة مكررة في صف أو عمود.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count علامة متناقضة.',
      many: '$count علامة متناقضة.',
      few: '$count علامات متناقضة.',
      two: 'علامتان متناقضتان.',
      one: 'علامة واحدة متناقضة.',
      zero: 'لا علامات متناقضة.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'اختر قيمة لتلك الخلية.';

  @override
  String g56ValueButton(Object value) {
    return 'القيمة $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'القيمة $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'علامة بين الصف $row1 العمود $col1 والصف $row2 العمود $col2: الأولى أصغر';
  }

  @override
  String get g56Contradicted => 'متناقضة';

  @override
  String get g57Objective =>
      'املأ الشبكة بالأرقام بدءًا من 1 بحيث يلامس كل رقم الرقم التالي.';

  @override
  String get g57Rule1 => 'اللمس يشمل الأقطار، فللرقم حتى ثمانية جيران.';

  @override
  String get g57Rule2 =>
      'تُستخدم كل خلية مرة واحدة بالضبط، ويظهر كل رقم مرة واحدة.';

  @override
  String get g57Rule3 =>
      'اضغط على خلية ثم على رقم. اضغط الرقم نفسه مجددًا لمسحه.';

  @override
  String get g57Rule4 => 'الرقمان الأول والأخير معطيان دائمًا.';

  @override
  String get g57Tip1 =>
      'ابدأ من رقم معطى وتوسّع، فجيرانه هم المكان الوحيد للرقم التالي.';

  @override
  String get g57Tip2 =>
      'حين يتقارب رقمان معطيان، عُدّ الخلايا بينهما: يجب سد الفجوة بالضبط.';

  @override
  String get g57Tip3 =>
      'للخلية الركنية ثلاثة جيران فقط، لذا تمر السلسلة عبرها مباشرة عادة.';

  @override
  String get g57ChainDone => 'السلسلة متصلة من أولها إلى آخرها.';

  @override
  String get g57NumberTwice => 'استُخدم رقم أكثر من مرة.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رقم لا يلامس التالي.',
      many: '$count رقمًا لا يلامس التالي.',
      few: '$count أرقام لا تلامس التالي.',
      two: 'رقمان لا يلامسان التالي.',
      one: 'رقم واحد لا يلامس التالي.',
      zero: 'كل الأرقام تلامس التالي.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'اختر رقمًا لتلك الخلية.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count خلية، والتالي $next.',
      many: 'بقيت $count خلية، والتالي $next.',
      few: 'بقيت $count خلايا، والتالي $next.',
      two: 'بقيت خليتان، والتالي $next.',
      one: 'بقيت خلية واحدة، والتالي $next.',
      zero: 'لا خلايا متبقية، والتالي $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'موضوع مسبقًا';

  @override
  String get g57NextNeeded => 'التالي المطلوب';

  @override
  String get g57NotTouchingNext => 'لا يلامس التالي';

  @override
  String get g58Objective =>
      'املأ الشبكة بالأرقام بدءًا من 1 بحيث يجاور كل رقم الرقم الذي يليه.';

  @override
  String get g58Rule1 =>
      '«بجوار» تعني أفقيًا أو رأسيًا فقط، ولا تُحسب الأقطار.';

  @override
  String get g58Tip1 =>
      'مع أربعة اتجاهات فقط، للخلية الركنية جاران، فيجب أن تنعطف السلسلة عندها.';

  @override
  String get g58Tip2 =>
      'رقمان معطيان بينهما فرق اثنين تفصلهما خلية واحدة بالضبط، ويجب أن تلامس كليهما.';

  @override
  String get g58Tip3 =>
      'إنها هيداتو بلا أقطار، مما يجعل كل خطوة أكثر إلزامًا بكثير.';

  @override
  String get g59Objective =>
      'املأ الشبكة بحيث يحوي كل صف وعمود كل رقم مرة واحدة، ويحقق كل قفص هدفه.';

  @override
  String get g59Rule1 => 'اضغط على خلية ثم على رقم لوضعه.';

  @override
  String get g59Rule2 =>
      'القفص هو المجموعة المحاطة بخط عريض، وتبدأ تسميته بالعملية، مثل ‎+12 أو ‎×24.';

  @override
  String get g59Rule3 => 'الطرح والقسمة يصلحان في أي اتجاه.';

  @override
  String get g59Rule4 => 'القفص الذي يحمل رقمًا مجردًا يحتوي ذلك الرقم ببساطة.';

  @override
  String get g59Tip1 =>
      'القفص ذو الخليتين بحاصل ضرب كبير لا يناسبه غالبًا إلا زوج واحد.';

  @override
  String get g59Tip2 =>
      'ابدأ حيث يتقاطع قفص مع صف شبه ممتلئ، فالقفص يضيّق الرقم والصف يستبعد الباقي.';

  @override
  String get g59Tip3 =>
      'كالكودوكو هو اللغز نفسه مثل «أقفاص الحساب»، مع كتابة العملية أولًا.';

  @override
  String get g60Objective =>
      'املأ كل منطقة بالأرقام من 1 حتى حجمها، بحيث لا تحمل خليتان متلامستان الرقم نفسه.';

  @override
  String get g60Rule1 =>
      'المنطقة ذات الخلايا الثلاث تحوي 1 و2 و3، كلًّا منها مرة واحدة بالضبط.';

  @override
  String get g60Rule2 =>
      'اللمس يشمل الأقطار، فللرقم حتى ثمانية جيران لا يجوز أن يتكرر فيها.';

  @override
  String get g60Rule4 => 'الأرقام المعطاة مطبوعة بخط عريض ولا يمكن تغييرها.';

  @override
  String get g60Tip1 =>
      'ابدأ بأصغر المناطق، فالمنطقة ذات الخليتين لها ترتيبان فقط.';

  @override
  String get g60Tip2 =>
      'الرقم 1 يستبعد 1 من الخلايا الثماني المحيطة به، وكثيرًا ما يحسم هذا منطقة مجاورة دفعة واحدة.';

  @override
  String get g60Tip3 =>
      'حين تلتف منطقة كبيرة حول منطقة صغيرة، تُحل الصغيرة أولًا في العادة.';

  @override
  String get g60AllRegions => 'كل المناطق مملوءة بشكل صحيح.';

  @override
  String get g60RepeatedInRegion => 'رقم مكرر داخل منطقة.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count زوج من الخلايا المتلامسة يحمل الرقم نفسه.',
      many: '$count زوجًا من الخلايا المتلامسة تحمل الرقم نفسه.',
      few: '$count أزواج من الخلايا المتلامسة تحمل الرقم نفسه.',
      two: 'زوجان من الخلايا المتلامسة يحملان الرقم نفسه.',
      one: 'زوج واحد من الخلايا المتلامسة يحمل الرقم نفسه.',
      zero: 'لا خلايا متلامسة بالرقم نفسه.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'تلك المنطقة تحوي من 1 إلى $highest، فاختر رقمًا.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count خلية.',
      many: 'بقيت $count خلية.',
      few: 'بقيت $count خلايا.',
      two: 'بقيت خليتان.',
      one: 'بقيت خلية واحدة.',
      zero: 'لا خلايا متبقية.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'كبير جدًا على هذه المنطقة';

  @override
  String g60Region(Object region, Object size) {
    return 'المنطقة $region من $size خلايا';
  }

  @override
  String get g61Objective =>
      'قسّم الشبكة كلها إلى مناطق، واحدة حول كل نقطة، بحيث تبدو كل منطقة كما هي بعد نصف دورة حول نقطتها.';

  @override
  String get g61Rule1 =>
      'تنتمي كل خلية إلى منطقة واحدة بالضبط، وتحوي كل منطقة نقطة واحدة بالضبط.';

  @override
  String get g61Rule2 => 'يجب ألا تتغير المنطقة عند تدويرها 180° حول نقطتها.';

  @override
  String get g61Rule3 =>
      'يجب أن تكون المنطقة متصلة، فالخلايا التي تتلامس عند زاوية فقط غير متصلة.';

  @override
  String get g61Rule4 =>
      'اضغط على خلية لتمنحها لأقرب مجرة يمكنها أخذها. اضغط مجددًا للتنقل بين المجرات الأخرى، واضغط مطولًا لمسحها.';

  @override
  String get g61Tip1 =>
      'كل ضغطة تأخذ الخلية ونظيرتها معًا، فأنت تضع دائمًا زوجًا متناظرًا.';

  @override
  String get g61Tip2 =>
      'ابدأ بالزوايا والحواف، فالخلية القريبة من الحافة لا تنتمي إلا إلى نقطة قريبة من الحافة نفسها، وغالبًا لا يوجد إلا خيار واحد.';

  @override
  String get g61Tip3 =>
      'النقطة في وسط خلية قد تملك تلك الخلية وحدها، أما النقطة على ضلع أو زاوية فتملك دائمًا خليتين أو أربعًا على الأقل.';

  @override
  String get g61AllWhole => 'كل مجرة كاملة ومتناظرة.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجرة غير متصلة.',
      many: '$count مجرة غير متصلة.',
      few: '$count مجرات غير متصلة.',
      two: 'مجرتان غير متصلتين.',
      one: 'مجرة واحدة غير متصلة.',
      zero: 'كل المجرات متصلة.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خلية بلا نظير في مجرتها.',
      many: '$count خلية بلا نظير في مجرتها.',
      few: '$count خلايا بلا نظير في مجرتها.',
      two: 'خليتان بلا نظير في مجرتهما.',
      one: 'خلية واحدة بلا نظير في مجرتها.',
      zero: 'لكل الخلايا نظائر.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => 'كل الخلايا مأخوذة، فتحقق من الأشكال.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count خلية. تُملأ المجرة $galaxy.',
      many: 'بقيت $count خلية. تُملأ المجرة $galaxy.',
      few: 'بقيت $count خلايا. تُملأ المجرة $galaxy.',
      two: 'بقيت خليتان. تُملأ المجرة $galaxy.',
      one: 'بقيت خلية واحدة. تُملأ المجرة $galaxy.',
      zero: 'لا خلايا متبقية. تُملأ المجرة $galaxy.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'امسح اختياراتي';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count مجرة',
      many: '$size×$size · $count مجرة',
      few: '$size×$size · $count مجرات',
      two: '$size×$size · مجرتان',
      one: '$size×$size · مجرة واحدة',
      zero: '$size×$size · بلا مجرات',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return 'المجرة $number';
  }

  @override
  String g61GalaxyCell(Object number) {
    return 'المجرة $number';
  }

  @override
  String get g61Unclaimed => 'غير مأخوذة';

  @override
  String get g61Dot => 'نقطة';

  @override
  String g61OutOfReach(Object number) {
    return 'بعيدة عن متناول المجرة $number';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خيار',
      many: '$count خيارًا',
      few: '$count خيارات',
      two: 'خياران',
      one: 'خيار واحد',
      zero: 'لا خيارات',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'لوّن كل خلية بالفاتح أو الداكن بحيث يكوّن كل لون منطقة واحدة متصلة، ولا يكون أي مربع 2×2 بلون واحد.';

  @override
  String get g62Rule1 =>
      'المتصل يعني متلاصقًا ضلعًا بضلع، والتلامس عند الزاوية لا يُحسب.';

  @override
  String get g62Rule2 => 'ينتهي كل خلية بأحد اللونين، ولا تبقى أي خلية فارغة.';

  @override
  String get g62Rule3 => 'اضغط على خلية للتبديل: فارغة، فاتحة، داكنة، فارغة.';

  @override
  String get g62Rule4 => 'الخلايا المعطاة معلَّمة ولا يمكن تغييرها.';

  @override
  String get g62Tip1 =>
      'ابحث عن خلية يصنع فيها أحد اللونين مربع 2×2، فيكون اللون الآخر إلزاميًا.';

  @override
  String get g62Tip2 =>
      'لا يجوز عزل لون، فإن كان تلوين خلية سيقسم منطقة إلى قسمين فيجب أن تأخذ اللون الآخر.';

  @override
  String get g62Tip3 =>
      'الزوايا بداية جيدة، فالزاوية وجارتاها كثيرًا ما تحسم إحداها الأخرى.';

  @override
  String get g62AllWhole => 'المنطقتان كاملتان، ولا مربع 2×2.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مربع 2×2 بلون واحد.',
      many: '$count مربعًا 2×2 بلون واحد.',
      few: '$count مربعات 2×2 بلون واحد.',
      two: 'مربعان 2×2 بلون واحد.',
      one: 'مربع 2×2 واحد بلون واحد.',
      zero: 'لا مربعات 2×2 بلون واحد.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'المنطقة الفاتحة مقسومة إلى أكثر من قطعة.';

  @override
  String get g62DarkSplit => 'المنطقة الداكنة مقسومة إلى أكثر من قطعة.';

  @override
  String get g62BothSplit => 'المنطقتان مقسومتان إلى أكثر من قطعة.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count خلية للتلوين.',
      many: 'بقيت $count خلية للتلوين.',
      few: 'بقيت $count خلايا للتلوين.',
      two: 'بقيت خليتان للتلوين.',
      one: 'بقيت خلية واحدة للتلوين.',
      zero: 'لا خلايا متبقية للتلوين.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'امسح ألواني';

  @override
  String get g62Light => 'فاتحة';

  @override
  String get g62Dark => 'داكنة';

  @override
  String get g62InBlock => 'في مربع 2×2 بلون واحد';

  @override
  String get g63Objective =>
      'مجموعة كاملة من قطع الدومينو مكشوفة، لكن الخطوط بينها مفقودة. اجمع الخلايا المتجاورة أزواجًا لتجد كل قطعة.';

  @override
  String get g63Rule1 => 'تغطي كل قطعة خليتين تشتركان في ضلع.';

  @override
  String get g63Rule2 =>
      'تظهر كل قطعة في المجموعة مرة واحدة بالضبط، فلا يجوز أن يتطابق زوجان.';

  @override
  String get g63Rule3 => 'تنتمي كل خلية إلى قطعة واحدة بالضبط.';

  @override
  String get g63Rule4 =>
      'اضغط خلية ثم جارتها لتجمعهما، واضغط مرتين على خلية مقترنة لفكّ الزوج.';

  @override
  String get g63Tip1 =>
      'ابدأ بزوج أرقام لا يظهر إلا مرة واحدة في الشبكة كلها، فلتلك القطعة مكان واحد ممكن فقط.';

  @override
  String get g63Tip2 =>
      'تُظهر القائمة بالأسفل القطع التي ما زلت تحتاجها. ويستحق الرقم الذي يظهر في أماكن قليلة نظرة.';

  @override
  String get g63Tip3 => 'للخلية الركنية جاران فقط، لذا تُحسم غالبًا مبكرًا.';

  @override
  String get g63AllFound => 'وُجدت كل القطع.';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'استخدمت $dominoes أكثر من مرة.';
  }

  @override
  String get g63TapNeighbour => 'اضغط الآن على خلية مجاورة.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count قطعة.',
      many: 'بقيت $count قطعة.',
      few: 'بقيت $count قطع.',
      two: 'بقيت قطعتان.',
      one: 'بقيت قطعة واحدة.',
      zero: 'لم تبقَ قطع.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'امسح أزواجي';

  @override
  String g63Set(Object range) {
    return 'مجموعة $range';
  }

  @override
  String get g63RevealDomino => 'اكشف قطعة';

  @override
  String g63Domino(Object low, Object high) {
    return 'القطعة $low $high';
  }

  @override
  String get g63ToFind => 'لم توجد بعد';

  @override
  String get g63Found => 'وُجدت';

  @override
  String get g63Paired => 'مقترنة';

  @override
  String get g63Unpaired => 'غير مقترنة';

  @override
  String get g63Duplicate => 'قطعة مكررة';

  @override
  String get g64Objective =>
      'ارسم حلقة مغلقة واحدة تمر بالدوائر. تسير بين الخلايا المتجاورة، ولا تقطع نفسها أبدًا، ولا يلزم أن تمر بكل خلية.';

  @override
  String get g64Rule1 =>
      'الدائرة البيضاء: تمر الحلقة عبرها مستقيمة، ويجب أن تنعطف في خلية واحدة على الأقل من الخليتين على جانبيها.';

  @override
  String get g64Rule2 =>
      'الدائرة السوداء: تنعطف الحلقة عندها، ويجب أن تسير مستقيمة عبر الخليتين على كل جانب.';

  @override
  String get g64Rule3 => 'اضغط بين خليتين متجاورتين لرسم ذلك المقطع أو مسحه.';

  @override
  String get g64Rule4 => 'يجب أن تقع كل دائرة على الحلقة.';

  @override
  String get g64Tip1 =>
      'للدائرة السوداء على حافة الشبكة طريقة واحدة للانعطاف، فابدأ منها.';

  @override
  String get g64Tip2 =>
      'دائرتان بيضاوان متجاورتان تسيران مستقيمتين، فتمر الحلقة عبرهما مستقيمة وتنعطف بعدهما مباشرة.';

  @override
  String get g64Tip3 =>
      'تحتاج الدائرة السوداء إلى خليتين خاليتين على كل جانب، فلا يمكن أن تكون ملاصقة للحافة في اتجاه سيرها.';

  @override
  String get g64AllDone => 'حلقة واحدة، وكل الدوائر محققة.';

  @override
  String get g64TapBetween => 'اضغط بين خليتين لرسم مقطع.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خلية فيها أكثر من مقطعين.',
      many: '$count خلية فيها أكثر من مقطعين.',
      few: '$count خلايا فيها أكثر من مقطعين.',
      two: 'خليتان فيهما أكثر من مقطعين.',
      one: 'خلية واحدة فيها أكثر من مقطعين.',
      zero: 'لا خلايا فيها أكثر من مقطعين.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طرف سائب، ويجب أن تُغلق الحلقة.',
      many: '$count طرفًا سائبًا، ويجب أن تُغلق الحلقة.',
      few: '$count أطراف سائبة، ويجب أن تُغلق الحلقة.',
      two: 'طرفان سائبان، ويجب أن تُغلق الحلقة.',
      one: 'طرف سائب واحد، ويجب أن تُغلق الحلقة.',
      zero: 'لا أطراف سائبة.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دائرة غير محققة.',
      many: '$count دائرة غير محققة.',
      few: '$count دوائر غير محققة.',
      two: 'دائرتان غير محققتين.',
      one: 'دائرة واحدة غير محققة.',
      zero: 'كل الدوائر محققة.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'رُسم $count مقطع.',
      many: 'رُسم $count مقطعًا.',
      few: 'رُسمت $count مقاطع.',
      two: 'رُسم مقطعان.',
      one: 'رُسم مقطع واحد.',
      zero: 'لم يُرسم أي مقطع.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'امسح حلقتي';

  @override
  String get g64Circles => 'الدوائر';

  @override
  String get g64RevealSegment => 'اكشف مقطعًا';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'مقطع بين الصف $row1 العمود $col1 والصف $row2 العمود $col2';
  }

  @override
  String get g64Drawn => 'مرسوم';

  @override
  String get g65Objective =>
      'ظلّل بعض الخلايا بحيث تلامس كل زاوية مرقّمة هذا العدد بالضبط من الخلايا المظللة، وتبقى كل الخلايا غير المظللة متصلة.';

  @override
  String get g65Rule1 =>
      'يقع الرقم على زاوية لا داخل خلية، ويعدّ الخلايا حول تلك الزاوية: أربع داخل الشبكة، واثنتان على الحافة، وواحدة في ركن الشبكة.';

  @override
  String get g65Rule2 =>
      'تشكّل الخلايا غير المظللة الجدول، ويجب أن يكون قطعة واحدة: خلايا متلاصقة ضلعًا بضلع، لا عند الزاوية فقط.';

  @override
  String get g65Rule3 => 'اضغط على خلية للتبديل: فارغة، مظللة، خالية، فارغة.';

  @override
  String get g65Rule4 =>
      'تعليم الخلية بأنها خالية ملاحظة لنفسك، ويُحكم على الجدول بها.';

  @override
  String get g65Tip1 =>
      'الرقم 0 يحسم كل الخلايا حوله دفعة واحدة، وكذلك الرقم 4.';

  @override
  String get g65Tip2 =>
      'ركن الشبكة يلامس خلية واحدة، فرقمه هو جواب تلك الخلية مباشرة.';

  @override
  String get g65Tip3 =>
      'انتبه للأقطار المظللة: خليتان تلتقيان عند زاوية فقط لا تصلان الجدول، فالقطر يقسمه إلى قسمين.';

  @override
  String get g65AllDone => 'كل الزوايا متطابقة والجدول متصل.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count زاوية لم يعد ممكنًا تحقيقها.',
      many: '$count زاوية لم يعد ممكنًا تحقيقها.',
      few: '$count زوايا لم يعد ممكنًا تحقيقها.',
      two: 'زاويتان لم يعد ممكنًا تحقيقهما.',
      one: 'زاوية واحدة لم يعد ممكنًا تحقيقها.',
      zero: 'كل الزوايا ممكنة.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'الجدول مقسوم إلى أكثر من قطعة.';

  @override
  String get g65AllDecided => 'كل الخلايا محسومة، فتحقق من الزوايا.';

  @override
  String get g65ClearShading => 'امسح تظليلي';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'الزاوية $row، $col: $value';
  }

  @override
  String get g65CannotSatisfy => 'لا يمكن تحقيقها';

  @override
  String get g65Clear => 'خالية';

  @override
  String get g65BesideBroken => 'بجانب زاوية لا يمكن تحقيقها';

  @override
  String get commonTurn => 'تدوير';

  @override
  String get commonFlip => 'اقلب';

  @override
  String get commonPickPieceFirst => 'اختر قطعة أولًا.';

  @override
  String get commonPieceNoFit => 'هذه القطعة لا تتسع هناك.';

  @override
  String commonPiece(Object name) {
    return 'القطعة $name';
  }

  @override
  String get commonInTray => 'في الصينية';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'على اللوحة في الصف $row العمود $col';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'الدوران $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return 'وُضعت $placed من $total قطع.';
  }

  @override
  String get g66Objective =>
      'ظلّل مستطيلًا حول كل رقم بحجم ما يقوله الرقم، واترك الماء غير المظلل قطعة واحدة.';

  @override
  String get g66Rule1 =>
      'كل كتلة مظللة مستطيل يحوي رقمًا واحدًا بالضبط، ومساحته تساوي ذلك الرقم.';

  @override
  String get g66Rule2 => 'لا يتلامس مستطيلان مظللان أبدًا، ولا حتى عند زاوية.';

  @override
  String get g66Rule3 => 'يجب أن تتصل كل الخلايا غير المظللة ضلعًا بضلع.';

  @override
  String get g66Rule4 => 'لا يجوز أن تكون أي كتلة 2×2 غير مظللة بالكامل.';

  @override
  String get g66Rule5 => 'اضغط على خلية للتبديل: فارغة، ماء، مظللة، فارغة.';

  @override
  String get g66Tip1 => 'الرقم 1 مستطيل بذاته، فكل خلية حوله ماء.';

  @override
  String get g66Tip2 =>
      'قاعدة الـ 2×2 هي التي تقوم بالعمل: أي مربع 2×2 من الماء يعني أن مستطيلًا يجب أن يمتد إليه.';

  @override
  String get g66Tip3 =>
      'للرقم القريب من الحافة أشكال أقل، فالرقم 6 على بعد خلية من الجانب لا يكون إلا 2×3.';

  @override
  String get g66AllDone => 'كل المستطيلات مناسبة والماء متصل.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كتلة 2×2 كلها ماء.',
      many: '$count كتلة 2×2 كلها ماء.',
      few: '$count كتل 2×2 كلها ماء.',
      two: 'كتلتان 2×2 كلهما ماء.',
      one: 'كتلة 2×2 واحدة كلها ماء.',
      zero: 'لا كتل 2×2 من الماء فقط.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'كتلة مظللة ليست مستطيلًا.';

  @override
  String get g66WrongNumber => 'كتلة مظللة لا تطابق رقمها.';

  @override
  String get g66CornerTouch => 'كتلتان مظللتان تلتقيان عند زاوية.';

  @override
  String get g66WaterSplit => 'الماء مقسوم إلى أكثر من قطعة.';

  @override
  String get g66AllDecided => 'كل الخلايا محسومة، فتحقق من المستطيلات.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count خلية لحسمها.',
      many: 'بقيت $count خلية لحسمها.',
      few: 'بقيت $count خلايا لحسمها.',
      two: 'بقيت خليتان لحسمهما.',
      one: 'بقيت خلية واحدة لحسمها.',
      zero: 'لم تبقَ خلايا.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'ماء';

  @override
  String get g67Objective =>
      'ضع مثلثات سوداء في الخلايا البيضاء بحيث تكون كل منطقة بيضاء متبقية مستطيلًا، قائمًا أو مائلًا بزاوية 45°.';

  @override
  String get g67Rule1 =>
      'يملأ المثلث نصف خلية مقطوعة من زاوية إلى زاوية، وواحد على الأكثر في كل خلية.';

  @override
  String get g67Rule2 =>
      'يعدّ الرقم على الجدار الأسود المثلثات في الخلايا الملاصقة له مباشرة.';

  @override
  String get g67Rule3 =>
      'اضغط قرب زاوية خلية لتضع مثلثًا في تلك الزاوية، واضغط الزاوية نفسها مجددًا لإزالته.';

  @override
  String get g67Rule4 =>
      'اضغط وسط الخلية لتضع نقطة، وهي ملاحظة لنفسك بأنه لا مثلث هناك.';

  @override
  String get g67Tip1 => 'الرقم 0 يعني أن كل خلية بجانبه تبقى بيضاء تمامًا.';

  @override
  String get g67Tip2 =>
      'تُبنى المستطيلات المائلة من مثلثات على طول حافتها، وأربعة منها تصنع أصغر معيّن.';

  @override
  String get g67Tip3 =>
      'لا تكون الزاوية البيضاء حادة أبدًا، فإن انتهت منطقة بإسفين 45° فهناك خطأ قريب.';

  @override
  String get g67AllDone => 'كل منطقة بيضاء مستطيل.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رقم لم يعد ممكنًا تحقيقه.',
      many: '$count رقمًا لم يعد ممكنًا تحقيقه.',
      few: '$count أرقام لم يعد ممكنًا تحقيقها.',
      two: 'رقمان لم يعد ممكنًا تحقيقهما.',
      one: 'رقم واحد لم يعد ممكنًا تحقيقه.',
      zero: 'كل الأرقام ممكنة.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle => 'لم يعد ممكنًا أن تكون منطقة بيضاء مستطيلًا.';

  @override
  String get g67TapCorner => 'اضغط زاوية خلية لوضع مثلث.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'وُضع $count مثلث.',
      many: 'وُضع $count مثلثًا.',
      few: 'وُضعت $count مثلثات.',
      two: 'وُضع مثلثان.',
      one: 'وُضع مثلث واحد.',
      zero: 'لم يوضع أي مثلث.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'امسح مثلثاتي';

  @override
  String get g67Triangles => 'المثلثات';

  @override
  String g67WallNumbered(Object number) {
    return 'جدار بالرقم $number';
  }

  @override
  String get g67CannotMeet => 'لا يمكن تحقيقه';

  @override
  String get commonSatisfied => 'محقق';

  @override
  String get g67TriNE => 'مثلث في الزاوية الشمالية الشرقية';

  @override
  String get g67TriSE => 'مثلث في الزاوية الجنوبية الشرقية';

  @override
  String get g67TriSW => 'مثلث في الزاوية الجنوبية الغربية';

  @override
  String get g67TriNW => 'مثلث في الزاوية الشمالية الغربية';

  @override
  String get g67Dotted => 'عليها نقطة';

  @override
  String get g67BreaksRectangle => 'يكسر مستطيلًا';

  @override
  String get g68Objective => 'ضع القطع على اللوحة وأزل الخطوط أطول وقت ممكن.';

  @override
  String get g68Rule1 =>
      'اسحب قطعة من الصينية إلى اللوحة، أو اضغط على قطعة ثم على مكان وسطها.';

  @override
  String get g68Rule2 => 'يُزال أي صف أو عمود ممتلئ بالكامل فورًا.';

  @override
  String get g68Rule3 =>
      'لا يمكن تدوير القطع، وتصل ثلاث قطع جديدة عند وضع الثلاث كلها.';

  @override
  String get g68Rule4 => 'تنتهي اللعبة عندما لا تتسع أي من القطع المتبقية.';

  @override
  String get g68Rule5 =>
      'كل مربع يوضع يمنح نقطة واحدة، والخط 10 نقاط، وإزالة عدة خطوط معًا تمنح أكثر: 30 لاثنين، و60 لثلاثة.';

  @override
  String get g68Tip1 =>
      'احتفظ بمكان للمربع الكبير 3×3 والقطعة المستقيمة الخماسية، فهما تحتاجان أكبر مساحة.';

  @override
  String get g68Tip2 => 'إزالة صف وعمود معًا تُحسب خطين.';

  @override
  String get g68NoRoom => 'لم يعد هناك مكان لأي قطعة.';

  @override
  String get g68TapMiddle => 'اضغط حيث يذهب وسط القطعة.';

  @override
  String get g68DragHint => 'اسحب قطعة إلى اللوحة، أو اضغط عليها ثم على مربع.';

  @override
  String get g68Lines => 'الخطوط';

  @override
  String get g68NoRoomBanner => 'لا مكان';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'النتيجة النهائية: $score · $count خط',
      many: 'النتيجة النهائية: $score · $count خطًا',
      few: 'النتيجة النهائية: $score · $count خطوط',
      two: 'النتيجة النهائية: $score · خطان',
      one: 'النتيجة النهائية: $score · خط واحد',
      zero: 'النتيجة النهائية: $score · بلا خطوط',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'ممتلئة';

  @override
  String g68PieceOf(Object number) {
    return 'القطعة $number من 3';
  }

  @override
  String get g68Placed => 'موضوعة';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مربع',
      many: '$count مربعًا',
      few: '$count مربعات',
      two: 'مربعان',
      one: 'مربع واحد',
      zero: 'بلا مربعات',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return 'بعرض $width وارتفاع $height';
  }

  @override
  String get g68FitsNowhere => 'لا تتسع في أي مكان';

  @override
  String get g69Objective =>
      'املأ الظل الداكن تمامًا بالقطع السبع كلها: مثلثان كبيران، ومثلث متوسط، ومثلثان صغيران، ومربع، ومتوازي أضلاع.';

  @override
  String get g69Rule1 =>
      'اسحب قطعة من الصينية إلى اللوحة، أو اضغط عليها ثم على اللوحة.';

  @override
  String get g69Rule2 => 'اسحب قطعة على اللوحة لتحريكها، واضغط عليها لتحديدها.';

  @override
  String get g69Rule3 =>
      'بالأزرار أسفل اللوحة، دوّر القطعة المحددة ربع دورة، أو اقلبها، أو أعدها إلى الصينية.';

  @override
  String get g69Rule4 =>
      'لا يجوز أن تتداخل القطع أو تبرز خارجه، وأي ترتيب يملأ الشكل مقبول.';

  @override
  String get g69Tip1 => 'ضع المثلثين الكبيرين أولًا، فهما يحسمان معظم الشكل.';

  @override
  String get g69Tip2 => 'متوازي الأضلاع هو الوحيد الذي يتغير عند قلبه.';

  @override
  String get g69Tip3 =>
      'الشكل مرسوم مدارًا بزاوية 45° عن الصورة المعتادة، فيقف المربع التقليدي على زاويته.';

  @override
  String get g69Filled => 'امتلأ الظل.';

  @override
  String get g69Overlap => 'قطعتان متداخلتان.';

  @override
  String get g69Spill => 'قطعة بارزة خارج الشكل.';

  @override
  String get g69DragHint => 'اسحب قطعة إلى الظل.';

  @override
  String get g69BackToTray => 'أعدها إلى الصينية';

  @override
  String g69Board(Object name, Object covered) {
    return 'اللوحة، ظل $name، $covered من 32 جزءًا مغطاة';
  }

  @override
  String get g69PieceLarge => 'مثلث كبير';

  @override
  String get g69PieceMedium => 'مثلث متوسط';

  @override
  String get g69PieceSmall => 'مثلث صغير';

  @override
  String get g69PieceSquare => 'مربع';

  @override
  String get g69PieceParallelogram => 'متوازي أضلاع';

  @override
  String get g69Square => 'مربع';

  @override
  String get g69Rectangle => 'مستطيل';

  @override
  String get g69Triangle => 'مثلث';

  @override
  String get g69Parallelogram => 'متوازي أضلاع';

  @override
  String get g69Trapezoid => 'شبه منحرف';

  @override
  String get g69House => 'بيت';

  @override
  String get g69Arrow => 'سهم';

  @override
  String get g69Hexagon => 'سداسي';

  @override
  String get g69Sailboat => 'مركب شراعي';

  @override
  String get g69Tent => 'خيمة';

  @override
  String get g69Steps => 'درجات';

  @override
  String get g69Bridge => 'جسر';

  @override
  String get g69LetterT => 'الحرف T';

  @override
  String get g69Boot => 'حذاء طويل';

  @override
  String get g69Rocket => 'صاروخ';

  @override
  String get g69Hourglass => 'ساعة رملية';

  @override
  String get g69Lamp => 'مصباح';

  @override
  String get g69Chevron => 'شارة';

  @override
  String get g69Signpost => 'لافتة';

  @override
  String get g69Turtle => 'سلحفاة';

  @override
  String get g70Objective =>
      'ضع قطع البنتومينو الاثنتي عشرة كلها في المستطيل، بلا فراغات ولا تداخل.';

  @override
  String get g70Rule1 =>
      'اختر قطعة من الصينية، ودوّرها أو اقلبها بالأزرار، ثم اسحبها إلى اللوحة أو اضغط حيث يذهب وسطها.';

  @override
  String get g70Rule2 => 'اضغط على قطعة في اللوحة لالتقاطها مجددًا.';

  @override
  String get g70Rule3 =>
      'تحوي كل لوحة 60 مربعًا بالضبط: اثنتا عشرة قطعة من خمسة.';

  @override
  String get g70Rule4 =>
      'يبدأ المؤقت مع أول قطعة، ويُحفظ أفضل وقت لك لكل لوحة.';

  @override
  String get g70Tip1 =>
      'املأ الزوايا والحواف أولًا، فالقطعتان X وU صعبتان هناك.';

  @override
  String get g70Tip2 =>
      'لا يمكن ملء فراغ مغلق ليس مضاعفًا لخمسة مربعات أبدًا، وسيخبرك التلميح حين لا يمكن إكمال قطعك.';

  @override
  String get g70Tip3 => 'للوحة 3×20 حلّان فقط، وللوحة 6×10 ‏2339 حلًا.';

  @override
  String get g70NoAnswer => 'لا يمكن أن تبقى هذه القطع كلها، فلا حل يحتفظ بها.';

  @override
  String get commonHintTimeout =>
      'لم يُعثر على تلميح في الوقت المحدد. حاول مجددًا.';

  @override
  String get g70AllFit => 'القطع الاثنتا عشرة كلها في مكانها.';

  @override
  String get g70TurnHint => 'دوّرها أو اقلبها، ثم اسحبها أو اضغط حيث تذهب.';

  @override
  String commonLevelNumber(Object number) {
    return 'المستوى $number';
  }

  @override
  String get commonLevelPrevious => 'المستوى السابق';

  @override
  String get commonLevelNext => 'المستوى التالي';

  @override
  String get commonRestartDeal => 'ابدأ هذه الجولة من جديد';

  @override
  String get commonPar => 'المعيار';

  @override
  String commonParIs(Object par) {
    return 'المعيار $par.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'حل مثالي، والمعيار $par.';
  }

  @override
  String get commonColorTeal => 'أزرق مخضر';

  @override
  String get commonColorIndigo => 'نيلي';

  @override
  String get commonColorBrown => 'بني';

  @override
  String get commonColorSilver => 'فضي';

  @override
  String get g71Objective => 'اسكب حتى يحوي كل أنبوب لونًا واحدًا.';

  @override
  String get g71Rule1 =>
      'اضغط أنبوبًا ثم مكان السكب، فيُسكب اللون العلوي بقدر ما يتسع.';

  @override
  String get g71Rule2 => 'يمكنك السكب فوق اللون نفسه أو في أنبوب فارغ.';

  @override
  String get g71Rule3 => 'التراجع يلغي نقلة، وكل جولة قابلة للحل.';

  @override
  String get g71Tip1 => 'أبقِ أنبوبًا احتياطيًا فارغًا أطول وقت ممكن.';

  @override
  String get g71Tip2 =>
      'إن علقت فسيخبرك التلميح إن كان الوضع ما زال قابلًا للحل.';

  @override
  String get g71BallNoFit => 'لا يمكن وضع هذه الكرة هناك.';

  @override
  String get g71PourNoFit => 'لا يمكن السكب هناك.';

  @override
  String get g71DeadEnd => 'هذا الوضع غير قابل للحل، فتراجع عن بعض النقلات.';

  @override
  String get g71AllSorted => 'كل الأنابيب مرتبة.';

  @override
  String get g71NoMoves => 'لا نقلات متبقية، فتراجع أو أعد البدء.';

  @override
  String get g71TapBallTarget => 'اضغط الآن حيث تذهب الكرة العلوية.';

  @override
  String get g71TapPourTarget => 'اضغط الآن مكان السكب.';

  @override
  String get g71TapTube =>
      'اضغط أنبوبًا ثم الأنبوب الذي تنقل إليه لونه العلوي.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'رُتّبت في $count نقلة',
      many: 'رُتّبت في $count نقلة',
      few: 'رُتّبت في $count نقلات',
      two: 'رُتّبت في نقلتين',
      one: 'رُتّبت في نقلة واحدة',
      zero: 'رُتّبت دون نقلات',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return 'الأنبوب $number من $count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'من الأسفل إلى الأعلى: $colours';
  }

  @override
  String get g71Complete => 'مكتمل';

  @override
  String get g72Objective =>
      'اسكب حتى يحوي كل أنبوب لونًا واحدًا، مستوى بعد مستوى.';

  @override
  String get g72Rule3 =>
      'كل مستوى لغز ثابت: ستة ألوان في البداية واثنا عشر في النهاية، وكلها قابلة للحل.';

  @override
  String get g72Tip1 =>
      'املأ أنبوبًا بلون واحد مبكرًا، فهذا يفسح المجال للبقية.';

  @override
  String get g72Tip2 =>
      'استخدم التلميح لتتحقق إن كان الوضع ما زال قابلًا للحل.';

  @override
  String get g73Objective => 'انقل الكرات حتى يحوي كل أنبوب لونًا واحدًا.';

  @override
  String get g73Rule1 =>
      'اضغط أنبوبًا ثم مكان كرته العلوية. تتحرك كرة واحدة كل مرة.';

  @override
  String get g73Rule2 =>
      'يمكن وضع الكرة فوق كرة من اللون نفسه أو في أنبوب فارغ.';

  @override
  String get g73Tip1 =>
      'نقل كرة واحدة كل مرة يتطلب نقلات أكثر من السكب، فخطط للترتيب قبل أن تملأ أنبوبًا احتياطيًا.';

  @override
  String get g74Objective => 'اقفز بالأوتاد حتى يبقى واحد فقط في الثقب الأوسط.';

  @override
  String get g74Rule1 =>
      'اضغط وتدًا ثم ثقبًا فارغًا على بعد خطوتين للأعلى أو الأسفل أو اليسار أو اليمين، فيُزال الوتد الذي قُفز فوقه.';

  @override
  String get g74Rule2 =>
      'تنتهي اللعبة حين لا تبقى قفزات. وتد واحد في الوسط نهاية مثالية، وكلما قلّت الأوتاد المتبقية كان أفضل.';

  @override
  String get g74Rule3 => 'التراجع يلغي قفزة.';

  @override
  String get g74Tip1 => 'أفرغ أذرع الصليب قبل الوسط.';

  @override
  String get g74Tip2 =>
      'الأوتاد العالقة في ركن من ذراع لا يمكن الوصول إليها مجددًا.';

  @override
  String get g74NoJump => 'لا قفزة متاحة لهذا الوتد.';

  @override
  String get g74BadJump => 'يقفز الوتد فوق جاره إلى ثقب فارغ.';

  @override
  String get g74DeadEnd => 'لا يمكن إنهاء هذا الوضع، فتراجع عن بعض القفزات.';

  @override
  String get g74HintTimeout =>
      'لم يُعثر على تلميح من هنا في الوقت المحدد. تراجع وحاول مجددًا.';

  @override
  String get g74Solved => 'بقي وتد واحد، على ثقب النهاية.';

  @override
  String get g74NotOnFinish => 'بقي وتد واحد، لكنه ليس على ثقب النهاية.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لا قفزات متبقية. بقي $count وتد.',
      many: 'لا قفزات متبقية. بقي $count وتدًا.',
      few: 'لا قفزات متبقية. بقيت $count أوتاد.',
      two: 'لا قفزات متبقية. بقي وتدان.',
      one: 'لا قفزات متبقية. بقي وتد واحد.',
      zero: 'لا قفزات متبقية.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'اضغط ثقبًا مميزًا للقفز إليه.';

  @override
  String get g74TapPeg => 'اضغط وتدًا ثم الثقب الذي يقفز إليه.';

  @override
  String get g74Pegs => 'الأوتاد';

  @override
  String get g74Jumps => 'القفزات';

  @override
  String g74LeftCount(Object count) {
    return 'بقي $count';
  }

  @override
  String get g74SolvedBang => 'حُلّت!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقي $count وتد',
      many: 'بقي $count وتدًا',
      few: 'بقيت $count أوتاد',
      two: 'بقي وتدان',
      one: 'بقي وتد واحد',
      zero: 'لم يبقَ أي وتد',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'الوتد الأخير على ثقب النهاية.';

  @override
  String get g74UndoTryAnother => 'تراجع لتجرب طريقة أخرى.';

  @override
  String get g74NextPattern => 'النمط التالي';

  @override
  String get g74PatternPrevious => 'النمط السابق';

  @override
  String get g74PatternNext => 'النمط التالي';

  @override
  String get g74Peg => 'وتد';

  @override
  String get g74FinishHole => 'ثقب النهاية';

  @override
  String get g74CanLand => 'يمكن الهبوط هنا';

  @override
  String get g75Objective => 'اختصر كل نمط إلى وتد واحد في وسط المعيّن.';

  @override
  String get g75Rule2 =>
      'يبدأ كل مستوى بنمط مختلف، والثقب المحاط بحلقة في الوسط هو مكان الوتد الأخير.';

  @override
  String get g75Rule3 => 'التراجع يلغي قفزة، وكل نمط قابل للحل.';

  @override
  String get g75Tip1 =>
      'اعمل من الخارج إلى الداخل، فالأوتاد البعيدة عن الوسط تحتاج أكثر مساعدة للعودة.';

  @override
  String get g75Tip2 => 'يخبرك التلميح أيضًا حين يصبح إنهاء الوضع مستحيلًا.';

  @override
  String get g75Cross => 'صليب';

  @override
  String get g75LowCross => 'صليب منخفض';

  @override
  String get g75LongCross => 'صليب طويل';

  @override
  String get g75Plus => 'علامة الجمع';

  @override
  String get g75Tee => 'حرف T';

  @override
  String get g75Arrow => 'سهم';

  @override
  String get g75Fountain => 'نافورة';

  @override
  String get g75Ring => 'حلقة';

  @override
  String get g75Pyramid => 'هرم';

  @override
  String get g75Hourglass => 'ساعة رملية';

  @override
  String get g75Window => 'نافذة';

  @override
  String get g75Diamond => 'معيّن';

  @override
  String get g75Square => 'مربع';

  @override
  String get g76Objective =>
      'أزح السيارات الأخرى من الطريق لتخرج السيارة الحمراء من المخرج على اليمين.';

  @override
  String get g76Rule1 => 'تنزلق السيارات للأمام والخلف فقط على مسارها.';

  @override
  String get g76Rule2 =>
      'اسحب سيارة لتحريكها، أو اضغط عليها ثم على مربع في مسارها.';

  @override
  String get g76Rule3 =>
      'النقلة انزلاق واحد مهما بلغت مسافته، والمعيار هو أقل عدد نقلات يحتاجه المستوى.';

  @override
  String get g76Tip1 =>
      'فكّر بالعكس: ما الذي يجب أن يتحرك قبل أن تتحرك السيارة التي تسد الحمراء؟';

  @override
  String get g76Tip2 => 'يعطي التلميح دائمًا النقلة الأولى من أقصر حل.';

  @override
  String get g76CarBlocked =>
      'هذه السيارة محجوبة من الأمام. أرجعها للخلف أو أفسح الطريق.';

  @override
  String get g76BlockNoSlide => 'لا يمكن لهذه الكتلة الانزلاق إلى هناك.';

  @override
  String get g76WayOut => 'طريق الخروج مفتوح!';

  @override
  String get g76LotEmpty => 'الموقف فارغ!';

  @override
  String get g76DragCar => 'اسحب سيارة على مسارها، أو اضغط عليها ثم على مربع.';

  @override
  String get g76DragBlock => 'اسحب كتلة على مسارها، أو اضغط عليها ثم على مربع.';

  @override
  String get g76TapLane => 'اضغط مربعًا في مساره لتحريكه إليه.';

  @override
  String g76TapCar(Object count) {
    return 'اضغط سيارة لتتقدم، أو اسحبها. المتبقي: $count.';
  }

  @override
  String get g76FacingRight => 'متجهة يمينًا';

  @override
  String get g76FacingLeft => 'متجهة يسارًا';

  @override
  String get g76FacingDown => 'متجهة للأسفل';

  @override
  String get g76FacingUp => 'متجهة للأعلى';

  @override
  String get g76LyingAcross => 'أفقية';

  @override
  String get g76StandingUp => 'عمودية';

  @override
  String g76Target(Object letter) {
    return 'الهدف $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'المركبة $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'من الصف $row1 العمود $col1 إلى الصف $row2 العمود $col2';
  }

  @override
  String get g77Objective =>
      'حرّك الكتل الخشبية حتى تنزلق الكتلة الحمراء خارجة من الفتحة على اليمين.';

  @override
  String get g77Rule1 =>
      'تنزلق الكتل الأفقية يمينًا ويسارًا، والعمودية للأعلى والأسفل.';

  @override
  String get g77Rule2 =>
      'اسحب كتلة لتحريكها، أو اضغط عليها ثم على مربع في مسارها.';

  @override
  String get g77Rule3 =>
      'النقلة انزلاق واحد مهما بلغت مسافته، والمعيار هو أقل عدد نقلات يحتاجه المستوى.';

  @override
  String get g77Tip1 =>
      'جد الكتلة التي تعترض الحمراء، ثم اسأل ما الذي يعترض تلك.';

  @override
  String get g77Tip2 => 'ثلاثون مستوى، من نقلتين حتى خمس وعشرين.';

  @override
  String get g78Objective => 'أخرج كل السيارات من الموقف.';

  @override
  String get g78Rule1 =>
      'تخرج السيارة للأمام، في اتجاه مصابيحها، متى خلا طريقها إلى الحافة.';

  @override
  String get g78Rule2 =>
      'اضغط سيارة لتتقدم أبعد ما يمكن وتخرج إن كان الطريق خاليًا، واسحبها لترجعها أو تحركها على مسارها.';

  @override
  String get g78Rule3 =>
      'النقلة قيادة واحدة أو انزلاق واحد، والمعيار هو أقل عدد نقلات يحتاجه المستوى.';

  @override
  String get g78Tip1 =>
      'قد تحتاج سيارة محجوبة من الأمام إلى الرجوع لتمرير سيارة عابرة.';

  @override
  String get g78Tip2 =>
      'السيارات المتجهة إلى مسار فارغ يمكنها دائمًا الخروج أولًا.';

  @override
  String get g79Objective =>
      'ضع القطع ودوّرها بحيث يتطابق كل زوج من الحواف المتلامسة، وتكون الحواف المستوية على الإطار الخارجي كله.';

  @override
  String get g79Rule1 => 'اضغط قطعة لتدويرها ربع دورة باتجاه عقارب الساعة.';

  @override
  String get g79Rule2 =>
      'اسحب قطعة فوق أخرى لتبديلهما، أو اضغط مطولًا على إحداها ثم اضغط حيث يجب أن تذهب.';

  @override
  String get g79Rule3 => 'تتطابق الحواف إذا كان لها اللون والرمز نفسهما.';

  @override
  String get g79Tip1 =>
      'القطع ذات الحافتين المستويتين أركان، وذات الحافة الواحدة جوانب.';

  @override
  String get g79Tip2 => 'ابنِ الإطار أولًا ثم اعمل نحو الداخل.';

  @override
  String get g79RedCircle => 'دائرة حمراء';

  @override
  String get g79BlueTriangle => 'مثلث أزرق';

  @override
  String get g79YellowSquare => 'مربع أصفر';

  @override
  String get g79GreenDiamond => 'معيّن أخضر';

  @override
  String get g79Flat => 'مستوٍ';

  @override
  String get g79AllMatch => 'كل الحواف متطابقة.';

  @override
  String get g79TapWhere => 'اضغط حيث يجب أن تذهب هذه القطعة.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حافة غير متطابقة.',
      many: '$count حافة غير متطابقة.',
      few: '$count حواف غير متطابقة.',
      two: 'حافتان غير متطابقتين.',
      one: 'حافة واحدة غير متطابقة.',
      zero: 'كل الحواف متطابقة.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حافة مشكّلة على الإطار.',
      many: '$count حافة مشكّلة على الإطار.',
      few: '$count حواف مشكّلة على الإطار.',
      two: 'حافتان مشكّلتان على الإطار.',
      one: 'حافة مشكّلة واحدة على الإطار.',
      zero: 'لا حواف مشكّلة على الإطار.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'اضغط للتدوير، واسحب للتبديل.';

  @override
  String get g79HideMismatches => 'أخفِ عدم التطابق';

  @override
  String get g79ShowMismatches => 'أظهر عدم التطابق';

  @override
  String get g79PlacePiece => 'ضع قطعة';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'قطعة شمالها $north، وشرقها $east، وجنوبها $south، وغربها $west';
  }

  @override
  String get g79PickedUp => 'مرفوعة';

  @override
  String get g80Objective => 'ضع المرايا بحيث يمر الليزر بكل هدف.';

  @override
  String get g80Rule1 =>
      'اضغط مربعًا فارغًا لوضع مرآة، ومرة ثانية لتدويرها، وثالثة لإزالتها.';

  @override
  String get g80Rule2 =>
      'يعطيك كل مستوى عدد المرايا الذي يحتاجه بالضبط، لا أكثر.';

  @override
  String get g80Rule3 =>
      'الجدران توقف الشعاع، والمرايا الرمادية ثابتة، والأهداف تمرره.';

  @override
  String get g80Tip1 => 'تتبّع الشعاع بالعكس من الهدف الأخير.';

  @override
  String get g80Tip2 => 'قد توفر عليك مرآة ثابتة واحدة من مراياك.';

  @override
  String get g80NoMirrors => 'لم تبقَ مرايا، فانقل واحدة وضعتها.';

  @override
  String get g80AllLit => 'كل الأهداف مضاءة.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: 'أُضيء $lit من $all هدف.',
      many: 'أُضيء $lit من $all هدفًا.',
      few: 'أُضيء $lit من $all أهداف.',
      two: 'أُضيء $lit من هدفين.',
      one: 'أُضيء $lit من هدف واحد.',
      zero: 'لا أهداف.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'المرايا';

  @override
  String get g80Lit => 'المضاءة';

  @override
  String get g80Target => 'هدف';

  @override
  String get g80TargetLit => 'مضاء';

  @override
  String get g80YourMirror => 'مرآتك';

  @override
  String get g80FixedMirror => 'مرآة ثابتة';

  @override
  String get commonRestartPuzzle => 'ابدأ هذا اللغز من جديد';

  @override
  String commonRowNumber(Object number) {
    return 'الصف $number';
  }

  @override
  String get commonColorAmber => 'كهرماني';

  @override
  String get g81Objective =>
      'اعثر على المرايا المخبأة في الصندوق بأقل عدد ممكن من أشعة الليزر.';

  @override
  String get g81Rule1 =>
      'اضغط منفذًا على الحافة لإطلاق ليزر، ويُعلَّم مكان دخوله وخروجه بالرقم نفسه.';

  @override
  String get g81Rule2 => 'اضغط مربعًا لتعليم مرآة فيه: / ثم \\ ثم لا شيء.';

  @override
  String get g81Rule3 =>
      'اضغط تحقق حين تظن أنك وجدتها. تكون محقًا إذا خرج كل ليزر من صندوقك تمامًا كما يخرج من الصندوق الحقيقي. والتحقق الخاطئ يكلف 5.';

  @override
  String get g81Tip1 => 'الليزر الذي يخرج مقابل مكان دخوله لم يمر بأي مرآة.';

  @override
  String get g81Tip2 =>
      'النتيجة هي أشعة الليزر المطلقة زائد التحققات الخاطئة، والأقل أفضل.';

  @override
  String get g81Top => 'أعلى';

  @override
  String get g81Right => 'يمين';

  @override
  String get g81Bottom => 'أسفل';

  @override
  String get g81Left => 'يسار';

  @override
  String get g81AlreadyFired =>
      'أُطلق من قبل، وقد أخبرك هذا الليزر بكل ما يمكنه.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ليس بعد: $count شعاع ليزر سيخرج بشكل مختلف. كلّف ذلك $cost.',
      many: 'ليس بعد: $count شعاع ليزر سيخرج بشكل مختلف. كلّف ذلك $cost.',
      few: 'ليس بعد: $count أشعة ليزر ستخرج بشكل مختلف. كلّف ذلك $cost.',
      two: 'ليس بعد: ليزران سيخرجان بشكل مختلف. كلّف ذلك $cost.',
      one: 'ليس بعد: ليزر واحد سيخرج بشكل مختلف. كلّف ذلك $cost.',
      zero: 'ليس بعد. كلّف ذلك $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'لقد وجدتها.';

  @override
  String get g81TapPort => 'اضغط منفذًا على الحافة لإطلاق ليزر.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return 'عُلّمت $marked من $total مرايا.';
  }

  @override
  String get g81RestartBox => 'ابدأ هذا الصندوق من جديد';

  @override
  String get g81Lasers => 'الليزر';

  @override
  String g81FoundScore(Object score) {
    return 'وُجدت بنتيجة $score';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شعاع ليزر',
      many: '$count شعاع ليزر',
      few: '$count أشعة ليزر',
      two: 'ليزران',
      one: 'ليزر واحد',
      zero: 'بلا ليزر',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تحقق خاطئ',
      many: '$count تحققًا خاطئًا',
      few: '$count تحققات خاطئة',
      two: 'تحققان خاطئان',
      one: 'تحقق خاطئ واحد',
      zero: 'بلا تحقق خاطئ',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'صندوق جديد';

  @override
  String get commonCheck => 'تحقق';

  @override
  String get g81ShowMirror => 'أظهر مرآة';

  @override
  String g81Port(Object side, Object number) {
    return 'المنفذ $side $number';
  }

  @override
  String get g81Fire => 'أطلق';

  @override
  String g81Shot(Object label) {
    return 'الطلقة $label';
  }

  @override
  String get g81Mirror => 'مرآة';

  @override
  String get g81Marked => 'مُعلَّم';

  @override
  String get g82Objective =>
      'اشطب أرقامًا بحيث يساوي مجموع المتبقي في كل صف وعمود الدليل المجاور له، دون تكرار رقم في صف أو عمود.';

  @override
  String get g82Rule1 => 'اضغط رقمًا لشطبه، ومرة أخرى لإعادته.';

  @override
  String get g82Rule2 =>
      'اضغط مطولًا على رقم لتحيطه بدائرة كرقم متأكد من بقائه.';

  @override
  String get g82Rule3 =>
      'الدليل على اليمين هدف الصف، والذي في الأسفل هدف العمود، ولكل لغز حل واحد بالضبط.';

  @override
  String get g82Tip1 => 'رقمان متساويان في صف: يجب حذف أحدهما على الأقل.';

  @override
  String get g82Tip2 => 'الصف الذي يساوي مجموع أرقامه دليله يحتفظ بها كلها.';

  @override
  String get g82AllMet => 'تحققت كل المجاميع دون تكرار.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رقم يتكرر في صف أو عمود مكتمل.',
      many: '$count رقمًا يتكرر في صف أو عمود مكتمل.',
      few: '$count أرقام تتكرر في صف أو عمود مكتمل.',
      two: 'رقمان يتكرران في صف أو عمود مكتمل.',
      one: 'رقم واحد يتكرر في صف أو عمود مكتمل.',
      zero: 'لا تكرار.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return 'تحققت $met من $total مجاميع.';
  }

  @override
  String get g82HideRepeats => 'أخفِ التكرارات';

  @override
  String get g82ShowRepeats => 'أظهر التكرارات';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what، الهدف $target، الآن $sum';
  }

  @override
  String get g82CrossedOut => 'مشطوب';

  @override
  String get g82Circled => 'محاط بدائرة';

  @override
  String get g82RepeatsLine => 'يتكرر في خط مكتمل';

  @override
  String get g83Objective =>
      'املأ الشبكة بحيث يحوي كل صف وعمود ومنطقة محددة كل رقم مرة واحدة.';

  @override
  String get g83Rule1 =>
      'المناطق غير منتظمة، كل منها محدد بخط عريض ويحوي من المربعات بقدر عرض الشبكة.';

  @override
  String get g83Rule2 =>
      'اضغط مربعًا ثم رقمًا، وتتحول الأرقام المخالفة إلى الأحمر.';

  @override
  String get g83Rule3 => 'لكل لغز حل واحد بالضبط.';

  @override
  String get g83Tip1 =>
      'المناطق التي تبرز في صف أو عمود قد تحصر رقمًا في الجزء الواقع خارجها.';

  @override
  String get g83ClearDigits => 'امسح أرقامي';

  @override
  String get g83Empty => 'فارغة';

  @override
  String get g83Dealing => 'جارٍ إعداد لغز…';

  @override
  String g83InCage(Object count, Object sum) {
    return 'في قفص من $count مجموعه $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return 'دائرة سهم من $count';
  }

  @override
  String get g83OnArrow => 'على سهم';

  @override
  String get g84Objective =>
      'املأ الشبكة بحيث يحوي كل صف وعمود ومربع كل رقم مرة واحدة، ويساوي مجموع الأرقام على كل سهم الرقم في دائرته.';

  @override
  String get g84Rule1 =>
      'يبدأ السهم من دائرة، ومجموع المربعات على ساقه يساوي رقم الدائرة، ويجوز تكرارها إن لم تكن في الصف أو العمود أو المربع نفسه.';

  @override
  String get g84Tip1 => 'الدائرة دائمًا أكبر من أي رقم منفرد على سهمها.';

  @override
  String get g84Tip2 =>
      'السهم ذو المربعين على شبكة 1–9 لا يمكن أن تكون دائرته 1 أو 2.';

  @override
  String get g85Objective =>
      'املأ الشبكة بحيث يحوي كل صف وعمود ومربع كل رقم مرة واحدة، ويساوي مجموع الأرقام في كل قفص متقطع الرقم الصغير في ركنه.';

  @override
  String get g85Rule1 => 'لا يتكرر أي رقم داخل القفص.';

  @override
  String get g85Rule3 => 'لكل لغز حل واحد بالضبط، وكثيرًا بلا أرقام معطاة.';

  @override
  String get g85Tip1 => 'مجموع كل صف وعمود ومربع واحد: 21 في 6×6، و45 في 9×9.';

  @override
  String get g85Tip2 => 'القفص ذو المربعين بمجموع 3 لا يحوي إلا 1 و2.';

  @override
  String get g86Objective =>
      'ضع N ملكات على رقعة N×N بحيث لا تشترك اثنتان في صف أو عمود أو قطر، ثم اعثر على كل الطرق الأخرى.';

  @override
  String get g86Rule1 => 'اضغط مربعًا لوضع ملكة، واضغطه مرة أخرى لإزالتها.';

  @override
  String get g86Rule2 =>
      'تتحول الملكات التي تهاجم بعضها إلى الأحمر، والمربعات المظللة تحت الهجوم.';

  @override
  String get g86Rule3 =>
      'لكل حجم عدد ثابت من الحلول: 2 في 4×4، و92 في 8×8. ويُحفظ كل حل تجده.';

  @override
  String get g86Tip1 => 'ملكة واحدة لكل صف وعمود، ابدأ من الصف العلوي وانزل.';

  @override
  String get g86Tip2 => 'الملكة في الركن تسد قطرًا كاملًا.';

  @override
  String get g86HintSolved => 'حُلّ بتلميح، فلن يُضاف إلى مجموعتك.';

  @override
  String get g86FoundBefore => 'وجدت هذا الحل من قبل. امسح الرقعة وجرّب غيره.';

  @override
  String get g86NoAnswer => 'لا حل يُبقي هذه الملكات، فأزل واحدة.';

  @override
  String get g86NoAttack => 'لا ملكة تهاجم أخرى.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملكة تحت الهجوم.',
      many: '$count ملكة تحت الهجوم.',
      few: '$count ملكات تحت الهجوم.',
      two: 'ملكتان تحت الهجوم.',
      one: 'ملكة واحدة تحت الهجوم.',
      zero: 'لا ملكة تحت الهجوم.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count ملكة لوضعها.',
      many: 'بقيت $count ملكة لوضعها.',
      few: 'بقيت $count ملكات لوضعها.',
      two: 'بقيت ملكتان لوضعهما.',
      one: 'بقيت ملكة واحدة لوضعها.',
      zero: 'لم يبق ملكات لوضعها.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'أخفِ المربعات المهاجَمة';

  @override
  String get g86ShowAttacked => 'أظهر المربعات المهاجَمة';

  @override
  String get g86Queens => 'الملكات';

  @override
  String get g86NewAnswer => 'حل جديد!';

  @override
  String g86AllFound(Object total, Object size) {
    return 'وجدت كل الحلول الـ $total لرقعة $size×$size.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return 'وُجد $found من $total لرقعة $size×$size.';
  }

  @override
  String get g86FindAnother => 'اعثر على غيره';

  @override
  String get g86Clear => 'امسح';

  @override
  String get g86Queen => 'ملكة';

  @override
  String get g86UnderAttackState => 'تحت الهجوم';

  @override
  String get g86Attacked => 'مهاجَم';

  @override
  String get g87Objective =>
      'حرّك الحصان بحيث يحط على كل مربع من الرقعة مرة واحدة بالضبط.';

  @override
  String get g87Rule1 =>
      'اضغط مربعًا لتضع الحصان فيه وتبدأ. في رقعة 5×5 لا تبدأ الجولة إلا من المربعات المعلّمة.';

  @override
  String get g87Rule2 =>
      'ثم اضغط مربعًا مضيئًا: يتحرك الحصان مربعين في اتجاه ومربعًا في الاتجاه الآخر.';

  @override
  String get g87Rule3 => 'التراجع يلغي نقلة، ويبيّن رقم متى زُرت كل مربع.';

  @override
  String get g87Tip1 => 'زر المربعات قليلة المخارج أولًا: الأركان والحواف.';

  @override
  String get g87Tip2 =>
      'الانتقال دائمًا إلى المربع ذي أقل نقلات تالية يجد جولة في أغلب الأحيان.';

  @override
  String get g87NoStart => 'لا تبدأ أي جولة من هناك، فاختر مربعًا معلّمًا.';

  @override
  String get g87BadMove =>
      'يتحرك الحصان مربعين في اتجاه ومربعًا في الآخر، إلى مربع لم يُزر بعد.';

  @override
  String get g87TapMarked => 'اضغط مربعًا معلّمًا للبدء.';

  @override
  String get g87NoTourQuick => 'لم تُوجد جولة سريعًا من هنا، جرّب التراجع.';

  @override
  String get g87NoTourFinish =>
      'لا يمكن إكمال أي جولة من هنا، تراجع عن بعض النقلات.';

  @override
  String get g87AllVisited => 'زُرت كل المربعات!';

  @override
  String get g87TapPlace => 'اضغط مربعًا لوضع الحصان.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لا نقلات بعد $count مربع — تراجع لتجرب طريقًا آخر.',
      many: 'لا نقلات بعد $count مربعًا — تراجع لتجرب طريقًا آخر.',
      few: 'لا نقلات بعد $count مربعات — تراجع لتجرب طريقًا آخر.',
      two: 'لا نقلات بعد مربعين — تراجع لتجرب طريقًا آخر.',
      one: 'لا نقلات بعد مربع واحد — تراجع لتجرب طريقًا آخر.',
      zero: 'لا نقلات متبقية — تراجع لتجرب طريقًا آخر.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقي $count مربع.',
      many: 'بقي $count مربعًا.',
      few: 'بقيت $count مربعات.',
      two: 'بقي مربعان.',
      one: 'بقي مربع واحد.',
      zero: 'لم يبق أي مربع.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'المزارة';

  @override
  String get g87FullTour => 'جولة كاملة!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عالق بعد $count مربع',
      many: 'عالق بعد $count مربعًا',
      few: 'عالق بعد $count مربعات',
      two: 'عالق بعد مربعين',
      one: 'عالق بعد مربع واحد',
      zero: 'عالق',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'كل المربعات الـ $count، كل واحد مرة.';
  }

  @override
  String get g87UndoAnother => 'تراجع لتجد طريقًا آخر.';

  @override
  String g87Knight(Object move) {
    return 'الحصان، النقلة $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'زِير في النقلة $move';
  }

  @override
  String get g87NotVisited => 'لم يُزر';

  @override
  String get g87CanJump => 'يمكن للحصان القفز هنا';

  @override
  String get g87CanStart => 'يمكن أن تبدأ جولة من هنا';

  @override
  String get g88Objective =>
      'لوّن كل بلد بحيث لا يتشارك بلدان متجاوران اللون نفسه.';

  @override
  String get g88Rule1 =>
      'اختر لونًا في الأسفل ثم اضغط بلدًا لتلوينه، واضغطه مجددًا باللون نفسه أو استخدم الممحاة لمسحه.';

  @override
  String get g88Rule2 => 'البلدان التي تلتقي في ركن فقط لا تتشارك حدودًا.';

  @override
  String get g88Rule3 =>
      'البلدان ذات النقطة ملوّنة مسبقًا ولا تتغير، وتسمح بحل واحد بالضبط.';

  @override
  String get g88Rule4 => 'تتحول الحدود بين بلدين بلون واحد إلى الأحمر.';

  @override
  String get g88Tip1 =>
      'ابحث عن بلد يُظهر جيرانه ثلاثة ألوان، فلا بد أن يأخذ الرابع.';

  @override
  String get g88Tip2 => 'لكل لون علامته، فيمكن التمييز بين الألوان دون رؤيتها.';

  @override
  String g88ColouredIn(Object time) {
    return 'لُوّن في $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بلد',
      many: '$count بلدًا',
      few: '$count بلدان',
      two: 'بلدان اثنان',
      one: 'بلد واحد',
      zero: 'بلا بلدان',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'خريطة جديدة';

  @override
  String get g88AllColoured => 'لُوّنت كل البلدان!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بلد يطابق لون جاره.',
      many: '$count بلدًا يطابق لون جاره.',
      few: '$count بلدان تطابق لون جارها.',
      two: 'بلدان يطابقان لون جارهما.',
      one: 'بلد واحد يطابق لون جاره.',
      zero: 'لا تعارض مع الجيران.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'اختر لونًا ثم اضغط بلدًا.';

  @override
  String g88Paint(Object colour) {
    return 'الطلاء $colour';
  }

  @override
  String get g88Eraser => 'ممحاة';

  @override
  String g88Country(Object number) {
    return 'البلد $number';
  }

  @override
  String get g88Uncoloured => 'غير ملوّن';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يجاور $count بلد',
      many: 'يجاور $count بلدًا',
      few: 'يجاور $count بلدان',
      two: 'يجاور بلدين',
      one: 'يجاور بلدًا واحدًا',
      zero: 'بلا حدود',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'بلون جاره نفسه';

  @override
  String get g89Objective => 'ارسم فوق كل خط مرة واحدة بالضبط دون رفع القلم.';

  @override
  String get g89Rule1 =>
      'المس نقطة لتضع القلم ثم اسحب على الخطوط، أو اضغط النقاط المحاطة بحلقة واحدة تلو الأخرى.';

  @override
  String get g89Rule2 => 'لا يُرسم الخط إلا مرة واحدة، والتراجع يلغي آخر خط.';

  @override
  String get g89Rule3 =>
      'إن لم يعد ممكنًا رسم كل الخطوط المتبقية، تُبلَّغ فورًا.';

  @override
  String get g89Tip1 =>
      'عُدّ الخطوط عند كل نقطة. إن كان لنقطتين عدد فردي، فابدأ من إحداهما وسينتهي الرسم عند الأخرى.';

  @override
  String get g89Tip2 =>
      'تجنّب عبور خط هو الطريق الوحيد للعودة إلى خطوط لم ترسمها بعد.';

  @override
  String get g89AllDrawn => 'رُسمت كل الخطوط!';

  @override
  String get g89TouchDot => 'المس نقطة لتضع القلم.';

  @override
  String get g89Stuck => 'لا خط متبقٍ من هذه النقطة، تراجع.';

  @override
  String get g89CannotFinish => 'لم يعد ممكنًا رسم كل الخطوط المتبقية، تراجع.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقي $count خط.',
      many: 'بقي $count خطًا.',
      few: 'بقيت $count خطوط.',
      two: 'بقي خطان.',
      one: 'بقي خط واحد.',
      zero: 'لم يبق أي خط.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'ابدأ هذا الرسم من جديد';

  @override
  String get g89Lines => 'الخطوط';

  @override
  String g89DrawnIn(Object time) {
    return 'رُسم في $time';
  }

  @override
  String get g89NewDrawing => 'رسم جديد';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خط',
      many: '$count خطًا',
      few: '$count خطوط',
      two: 'خطان',
      one: 'خط واحد',
      zero: 'بلا خطوط',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return 'النقطة $number';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'بقي $left من $total خط',
      many: 'بقي $left من $total خطًا',
      few: 'بقي $left من $total خطوط',
      two: 'بقي $left من خطين',
      one: 'بقي $left من خط واحد',
      zero: 'لا خطوط',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'القلم هنا';

  @override
  String get g89CanDraw => 'يمكن الرسم إليها';

  @override
  String get g90Objective =>
      'اعثر على الثلاثيات حتى تنفد الرزمة، بأسرع ما يمكنك.';

  @override
  String get g90Rule1 =>
      'لكل بطاقة أربع سمات: عدد العلامات ولونها وشكلها وتعبئتها.';

  @override
  String get g90Rule2 =>
      'تكون ثلاث بطاقات ثلاثية حين تكون كل سمة متماثلة في الثلاث أو مختلفة في الثلاث.';

  @override
  String get g90Rule3 =>
      'اضغط ثلاث بطاقات، فإن كانت ثلاثية أُزيلت واستُبدلت، وإلا عرفت أي سمة تكسرها.';

  @override
  String get g90Rule4 =>
      'حين لا توجد ثلاثية على الطاولة، تُوزَّع ثلاث بطاقات أخرى.';

  @override
  String get g90Tip1 =>
      'لأي بطاقتين بطاقة واحدة بالضبط تكمّلهما. اختر اثنتين واستنتج الثالثة ثم ابحث عنها.';

  @override
  String get g90Tip2 =>
      'يختار التلميح بطاقتين من ثلاثية، لكن الوقت لا يُسجَّل حينها.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دائرة',
      many: '$count دائرة',
      few: '$count دوائر',
      two: 'دائرتان',
      one: 'دائرة واحدة',
      zero: 'بلا دوائر',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مثلث',
      many: '$count مثلثًا',
      few: '$count مثلثات',
      two: 'مثلثان',
      one: 'مثلث واحد',
      zero: 'بلا مثلثات',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مربع',
      many: '$count مربعًا',
      few: '$count مربعات',
      two: 'مربعان',
      one: 'مربع واحد',
      zero: 'بلا مربعات',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'أزرق';

  @override
  String get g90Amber => 'كهرماني';

  @override
  String get g90Pink => 'وردي';

  @override
  String get g90Solid => 'مصمت';

  @override
  String get g90Striped => 'مخطط';

  @override
  String get g90Outlined => 'محدد فقط';

  @override
  String get g90FeatCount => 'العدد';

  @override
  String get g90FeatColour => 'اللون';

  @override
  String get g90FeatShape => 'الشكل';

  @override
  String get g90FeatFill => 'التعبئة';

  @override
  String g90NotTriple(Object features) {
    return 'ليست ثلاثية، فلا تماثل ولا اختلاف تام في: $features.';
  }

  @override
  String get g90Triple => 'ثلاثية!';

  @override
  String get g90CardsAdded => 'لا ثلاثية على الطاولة، أُضيفت 3 بطاقات.';

  @override
  String get g90HintPicked => 'اختيرت بطاقتان من ثلاثية، اعثر على الثالثة.';

  @override
  String g90DeckCleared(Object time) {
    return 'أُنهيت الرزمة في $time';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ثلاثية',
      many: '$count ثلاثية',
      few: '$count ثلاثيات',
      two: 'ثلاثيتان',
      one: 'ثلاثية واحدة',
      zero: 'بلا ثلاثيات',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خطأ',
      many: '$count خطأً',
      few: '$count أخطاء',
      two: 'خطآن',
      one: 'خطأ واحد',
      zero: 'بلا أخطاء',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'الرزمة: $deck  ·  الأخطاء: $misses';
  }

  @override
  String get g90TapThree => 'اضغط ثلاث بطاقات تشكّل ثلاثية.';

  @override
  String g90Card(Object number) {
    return 'البطاقة $number';
  }

  @override
  String get commonPicked => 'مختارة';

  @override
  String get g93Objective => 'اكتشف القاعدة وراء خمسة أرقام وأعطِ السادس.';

  @override
  String get g93Rule1 =>
      'اكتب إجابتك على لوحة الأرقام واضغط تحقق. لديك محاولتان.';

  @override
  String get g93Rule2 =>
      'لكل سؤال إجابة واحدة بالضبط بين أنواع المتتاليات الخمسين التي تعرفها اللعبة، وتظهر القاعدة بعدها.';

  @override
  String get g93Rule3 =>
      'الإجابات الصحيحة المتتالية تبني سلسلة، والإجابة الخاطئة أو الاستسلام أو التخطي ينهيها، والإجابة الصحيحة بعد تلميح تحفظها دون أن تزيدها.';

  @override
  String get g93Tip1 =>
      'انظر إلى الفروق بين الأرقام، وإن تغيرت فانظر إلى الفروق بين الفروق.';

  @override
  String get g93Tip2 =>
      'إن كانت الأرقام تكبر بسرعة كبيرة، فجرّب قسمة كل رقم على الذي قبله.';

  @override
  String get g93Tip3 => 'يعرض التلميح الفروق لك.';

  @override
  String g93NotValue(Object value) {
    return 'ليس $value، لديك محاولة أخرى.';
  }

  @override
  String get g93Tries => 'المحاولات';

  @override
  String g93SeqLabel(Object terms) {
    return 'المتتالية $terms، ثم ماذا؟';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'إجابتك $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'الفروق: $gaps';
  }

  @override
  String get g93NextSequence => 'المتتالية التالية';

  @override
  String get g93GiveUp => 'استسلم';

  @override
  String get g93RightHint => 'صحيح، بمساعدة تلميح.';

  @override
  String g93AnswerIs(Object answer) {
    return 'الإجابة $answer.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'أضف $a في كل مرة.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'اطرح $a في كل مرة.';
  }

  @override
  String get g93SeqDoubleEach => 'ضاعف في كل مرة.';

  @override
  String get g93SeqTriple => 'اضرب في 3 في كل مرة.';

  @override
  String get g93SeqTimesTen => 'اضرب في 10 في كل مرة.';

  @override
  String get g93SeqHalve => 'اقسم على 2 في كل مرة.';

  @override
  String get g93SeqSquares => 'الأعداد المربعة: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'أضف $a ثم $b بالتناوب.';
  }

  @override
  String get g93SeqEachTwice => 'كل رقم مرتين، تصاعديًا.';

  @override
  String get g93SeqTriangles => 'الأعداد المثلثية: أضف واحدًا أكثر في كل مرة.';

  @override
  String get g93SeqCubes => 'الأعداد المكعبة: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'اجمع الرقمين السابقين.';

  @override
  String get g93SeqTimesFour => 'اضرب في 4 في كل مرة.';

  @override
  String get g93SeqTimesFive => 'اضرب في 5 في كل مرة.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return 'أضف $a ثم $b ثم $c: تزيد الخطوة 1.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return 'أضف $a ثم $b ثم $c: تزيد الخطوة $k.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'الأعداد المربعة زائد $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'الأعداد المربعة ناقص 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'ضاعف ثم أضف $a.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'ضاعف ثم اطرح $a.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return 'اضرب في 3 ثم اطرح $a.';
  }

  @override
  String get g93SeqPrimes => 'الأعداد الأولية.';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2، 2 × 3، 3 × 4، وهكذا.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return 'أضف $a ثم $b ثم $c: تتضاعف الخطوة.';
  }

  @override
  String get g93SeqOddSquares => 'مربعات الأعداد الفردية.';

  @override
  String get g93SeqSquaresDown => 'الأعداد المربعة تنازليًا.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'أضف $a ثم اطرح $b بالتناوب.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'متتاليتان تتناوبان: الأولى تضيف $a والأخرى تضيف $b.';
  }

  @override
  String get g93SeqPowersMinusOne => 'أقل بواحد من 2، 4، 8، 16، وهكذا.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'ضاعف ثم أضف $a بالتناوب.';
  }

  @override
  String get g93SeqTimesOneMore => 'اضرب في 2 ثم 3 ثم 4، وهكذا.';

  @override
  String get g93SeqAddThreeBefore => 'اجمع الأرقام الثلاثة السابقة.';

  @override
  String get g93SeqDoubleAddBefore => 'ضاعف الرقم الأخير وأضف الذي قبله.';

  @override
  String get g93SeqStepsSquares => 'أضف 1 ثم 4 ثم 9 ثم 16: أعداد مربعة.';

  @override
  String get g93SeqStepsPrimes => 'أضف 2 ثم 3 ثم 5 ثم 7: أعداد أولية.';

  @override
  String get g93SeqTetrahedral => 'أضف الأعداد المثلثية 1، 3، 6، 10… بالترتيب.';

  @override
  String get g93SeqCubesPlusOne => 'الأعداد المكعبة زائد 1.';

  @override
  String get g93SeqCentredSquares => 'أضف 4 ثم 8 ثم 12: تزيد الخطوة 4.';

  @override
  String get g93SeqPowersPlusN => '2ⁿ + n: قوة للعدد 2 زائد موقعها.';

  @override
  String get g93SeqCollatz =>
      'اقسم العدد الزوجي على 2، والفردي اضربه في 3 وأضف 1.';

  @override
  String get g93SeqAddDigits => 'أضف إلى العدد أرقامه نفسها.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'اكتب $a إضافيًا في النهاية.';
  }

  @override
  String get g93SeqNextDigit => 'اكتب الرقم التالي في النهاية.';

  @override
  String get g93SeqTimesMinusTwo => 'اضرب في −2 في كل مرة.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return 'اطرح $a ثم $b ثم $c: واحد أكثر في كل مرة.';
  }

  @override
  String get g93SeqDivideThree => 'اقسم على 3 في كل مرة.';

  @override
  String get g93SeqTimesTwoThree => 'اضرب في 2 ثم في 3 بالتناوب.';

  @override
  String get g93SeqPrimeSquares => 'مربعات الأعداد الأولية.';

  @override
  String get g93SeqSumBefore => 'كل رقم هو مجموع كل الأرقام التي قبله.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'أضف $a ثم ضاعف بالتناوب.';
  }

  @override
  String get commonOpAdd => 'جمع';

  @override
  String get commonOpSubtract => 'طرح';

  @override
  String get commonOpMultiply => 'ضرب';

  @override
  String get commonOpDivide => 'قسمة';

  @override
  String commonPlace(Object number) {
    return 'الموضع $number';
  }

  @override
  String get commonUsed => 'مستخدم';

  @override
  String commonMadeFrom(Object expression) {
    return 'ناتج من $expression';
  }

  @override
  String get commonRound => 'الجولة';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نقطة',
      many: '$count نقطة',
      few: '$count نقاط',
      two: 'نقطتان',
      one: 'نقطة واحدة',
      zero: 'لا نقاط',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'الجولة التالية';

  @override
  String get commonRight => 'صحيح!';

  @override
  String get commonMinus => 'سالب';

  @override
  String get commonLives => 'الأرواح';

  @override
  String get commonOutOfLives => 'نفدت الأرواح';

  @override
  String commonRightCount(Object count) {
    return '$count صحيحة';
  }

  @override
  String get commonNewRun => 'جولة جديدة';

  @override
  String get commonYourPick => 'اختيارك';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ثانية',
      many: '$count ثانية',
      few: '$count ثوانٍ',
      two: 'ثانيتان',
      one: 'ثانية واحدة',
      zero: 'لا ثوانٍ',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'استخدم الأرقام الأربعة، كل منها مرة، مع + − × ÷ لتصل إلى 24.';

  @override
  String get g91Rule1 =>
      'اضغط رقمًا ثم عملية ثم رقمًا آخر، فيصبحان ناتجهما في مكان الرقم الثاني.';

  @override
  String get g91Rule2 => 'استمر حتى يبقى رقم واحد، فإن كان 24 فزت.';

  @override
  String get g91Rule3 => 'القسمة دقيقة، وتُحفظ الكسور مثل 8/3.';

  @override
  String get g91Rule4 => 'التراجع يلغي خطوة، وكل توزيعة يمكن حلها.';

  @override
  String get g91Rule5 =>
      'حُلّ التوزيعات متتالية لتبني سلسلة، والتلميح أو الإجابة أو التخطي ينهيها.';

  @override
  String get g91Tip1 =>
      'ابحث عن رقمين يصنعان 24 معًا، مثل 3 و8 أو 4 و6 أو 2 و12، وحاول بناء أحدهما من الباقي.';

  @override
  String get g91Tip2 =>
      'التوزيعات الصعبة تحتاج كسرًا في الطريق أو لها حلول قليلة جدًا.';

  @override
  String get g91DivZero => 'لا يمكن القسمة على صفر.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'الناتج $value وليس 24، تراجع وحاول مجددًا.';
  }

  @override
  String get g91NoLonger => 'لم يعد ممكنًا صنع 24 من هذه، تراجع.';

  @override
  String g91NextStep(Object step) {
    return 'الخطوة التالية: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression، بمساعدة';
  }

  @override
  String get g91NextDeal => 'التوزيعة التالية';

  @override
  String get g91OneAnswer => 'حل واحد';

  @override
  String get g91TapNumber => 'اضغط رقمًا.';

  @override
  String get g91NowOperation => 'الآن عملية، أو رقمًا آخر.';

  @override
  String get g91NowSecond => 'الآن الرقم الثاني.';

  @override
  String get g91Answer => 'الإجابة';

  @override
  String get g92Objective =>
      'اجمع ستة أرقام بـ + − × ÷ لتقترب من الهدف قدر ما تستطيع.';

  @override
  String get g92Rule2 =>
      'يجب أن تعطي كل خطوة عددًا صحيحًا أكبر من الصفر، ولا يلزم استخدام كل الأرقام.';

  @override
  String get g92Rule3 =>
      'إن أصبت الهدف تنتهي الجولة، وإلا فاضغط تم ويُحتسب أقرب رقم لديك.';

  @override
  String get g92Rule4 =>
      'الإصابة التامة 10، وضمن 5 تساوي 7، وضمن 10 تساوي 5. اللعبة خمس جولات، وكل هدف يمكن صنعه تمامًا.';

  @override
  String get g92Tip1 =>
      'اقترب من الهدف بالأرقام الكبيرة أولًا، ثم عالج الفرق بالصغيرة.';

  @override
  String get g92Tip2 =>
      'الطريقة المعتادة هي الضرب في رقم صغير ثم جمع رقم آخر أو طرحه.';

  @override
  String get g92SubOrder => 'اطرح الأصغر من الأكبر، فالنتائج تبقى فوق الصفر.';

  @override
  String get g92NotExact => 'هذه القسمة ليست تامة.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'بالضبط! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'الأقرب: $value، بفارق $off. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'طريقة واحدة: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'الجولات: $scores (من $max)';
  }

  @override
  String get g92Dealing => 'جارٍ التوزيع…';

  @override
  String g92TargetLabel(Object target) {
    return 'الهدف $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'الأقرب حتى الآن: $value (بفارق $off).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم — $count نقطة',
      many: 'تم — $count نقطة',
      few: 'تم — $count نقاط',
      two: 'تم — نقطتان',
      one: 'تم — نقطة واحدة',
      zero: 'تم — بلا نقاط',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective => 'اعثر على العنصر الوحيد من خمسة الذي لا ينتمي.';

  @override
  String get g94Rule1 =>
      'أربعة عناصر تشترك في شيء: شكل أو لون أو نوع عدد أو مجموعة كلمات. اضغط الخامس.';

  @override
  String get g94Rule2 =>
      'لكل جولة إجابة واحدة بالضبط، ويظهر السبب بعد اختيارك.';

  @override
  String get g94Rule3 =>
      'الجولة الكاملة 100 دور و3 أرواح، والاختيار الخاطئ يكلف روحًا.';

  @override
  String get g94Rule4 =>
      'تصعب الجولات مع التقدم: تتنوع الأشكال أكثر، وتتبع الأرقام قواعد أدق، وتأتي الكلمات من مجموعات أقرب.';

  @override
  String get g94Tip1 =>
      'افحص كل سمة بدورها: في الأشكال الشكل واللون والتعبئة والحجم.';

  @override
  String get g94Tip2 =>
      'في الأرقام جرّب الزوجي والفردي والمضاعفات والمربعات والأعداد الأولية.';

  @override
  String g94AllRounds(Object count) {
    return 'كل الجولات الـ $count!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'نفدت الأرواح في الجولة $round';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return 'الجولة $round من $total: أيها لا ينتمي؟';
  }

  @override
  String get g94TapOdd => 'اضغط العنصر المختلف.';

  @override
  String g94RightReason(Object reason) {
    return 'صحيح! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'ليس هذا. $reason';
  }

  @override
  String g94Item(Object number) {
    return 'العنصر $number';
  }

  @override
  String get g94TheOdd => 'العنصر المختلف';

  @override
  String get g95Objective => 'شاهد نمطًا مرسومًا على النقاط ثم ارسمه من جديد.';

  @override
  String get g95Rule1 => 'يُرسم النمط خطًا خطًا ثم يُخفى.';

  @override
  String get g95Rule2 =>
      'ارسمه بسحبة واحدة أو اضغط النقاط بالترتيب. الخط الذي يمر فوق نقطة غير مستخدمة يضمها، كما في قفل الهاتف.';

  @override
  String get g95Rule3 =>
      'ارفع إصبعك للتحقق. تبدأ الأنماط بأربع نقاط وتزيد نقطة كل إجابتين صحيحتين حتى 9.';

  @override
  String get g95Rule4 =>
      'لديك 3 أرواح، والنمط الخاطئ يكلف روحًا ويُظهر النمط الصحيح.';

  @override
  String get g95Tip1 => 'قل الشكل لنفسك: «لأسفل، عرضًا، لأعلى قطريًا».';

  @override
  String get g95Tip2 => 'انتبه لنقطة البداية، فالنقطة الأولى محاطة بحلقة.';

  @override
  String get g95Watch => 'شاهد…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ارسمه الآن — $count نقطة.',
      many: 'ارسمه الآن — $count نقطة.',
      few: 'ارسمه الآن — $count نقاط.',
      two: 'ارسمه الآن — نقطتان.',
      one: 'ارسمه الآن — نقطة واحدة.',
      zero: 'ارسمه الآن.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return '$drawn من $total نقاط.';
  }

  @override
  String get g95NotQuite => 'ليس تمامًا، النمط الصحيح باللون الأخضر.';

  @override
  String get g95ClearDrawing => 'امسح رسمي';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نمط صحيح',
      many: '$count نمطًا صحيحًا',
      few: '$count أنماط صحيحة',
      two: 'نمطان صحيحان',
      one: 'نمط واحد صحيح',
      zero: 'لا أنماط صحيحة',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return 'نمط من $count نقاط';
  }

  @override
  String get g95NextPattern => 'النمط التالي';

  @override
  String g95Drawn(Object order) {
    return 'مرسومة رقم $order';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'النمط رقم $order';
  }

  @override
  String get g96Objective =>
      'اعثر على الخيار الذي هو الشكل مُدارًا، لا مقلوبًا.';

  @override
  String get g96Rule1 =>
      'أحد الخيارات هو الشكل مُدارًا ربع دورة أو نصفها أو ثلاثة أرباعها، والبقية صورته في المرآة أو شكل نُقل فيه مربع واحد.';

  @override
  String g96Rule2(Object seconds) {
    return 'لكل جولة $seconds ثانية، والاختيار الصحيح يكسب 10 زائد نقطة لكل ثانية متبقية.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'الجولة الكاملة $rounds دورًا، وتكبر الأشكال مع التقدم.';
  }

  @override
  String get g96Tip1 => 'اختر طرفًا من الشكل وتتبّعه أثناء الدوران.';

  @override
  String get g96Tip2 =>
      'لا يمكن تدوير الصورة المرآتية لتطابق الأصل، فانظر في أي جانب يقع النتوء.';

  @override
  String get g96QuarterCw => 'ربع دورة باتجاه عقارب الساعة';

  @override
  String get g96HalfTurn => 'نصف دورة';

  @override
  String get g96QuarterCcw => 'ربع دورة عكس عقارب الساعة';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'انتهى الوقت! الخيار $option كان $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'صحيح، $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'ليس هذا. الخيار $option كان $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return '$right من $total صحيحة';
  }

  @override
  String g96Shape(Object shape) {
    return 'الشكل: $shape';
  }

  @override
  String get g96Which => 'أيها مُدار وليس مقلوبًا؟';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الوقت المتبقي $count ثانية',
      many: 'الوقت المتبقي $count ثانية',
      few: 'الوقت المتبقي $count ثوانٍ',
      two: 'الوقت المتبقي ثانيتان',
      one: 'الوقت المتبقي ثانية واحدة',
      zero: 'انتهى الوقت',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'الخيار $number';
  }

  @override
  String get g96TheTurned => 'الشكل المُدار';

  @override
  String get g97Objective =>
      'اضغط اسم اللون الذي كُتبت به الكلمة، لا الكلمة نفسها.';

  @override
  String get g97Rule1 => 'كلمة أزرق مكتوبة بالحبر الأحمر: اضغط أحمر.';

  @override
  String get g97Rule2 => 'أحيانًا تطابق الكلمة لون حبرها، فلا يكفي أن تتجنبها.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'لديك $seconds ثانية، وكل إجابة خاطئة تكلف $penalty منها وتنهي سلسلتك.';
  }

  @override
  String get g97Rule4 =>
      'في النهاية ترى تأثير ستروب لديك: كم تأخرت أكثر حين اختلفت الكلمة عن الحبر.';

  @override
  String get g97Tip1 => 'انظر إلى اللون لا الحروف، وغبّش نظرك قليلًا.';

  @override
  String get g97Tip2 =>
      'الدقة مهمة، فالخطأ يكلف وقتًا أكثر من الإجابة المتأنية.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes خطأ، أفضل سلسلة $streak.',
      many: '$mistakes خطأً، أفضل سلسلة $streak.',
      few: '$mistakes أخطاء، أفضل سلسلة $streak.',
      two: 'خطآن، أفضل سلسلة $streak.',
      one: 'خطأ واحد، أفضل سلسلة $streak.',
      zero: 'بلا أخطاء، أفضل سلسلة $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'أبطأتك الكلمات غير المتطابقة بمقدار $ms م.ث';
  }

  @override
  String g97Faster(Object ms) {
    return 'كنت أسرع بمقدار $ms م.ث في الكلمات غير المتطابقة';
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
  String get g97NameInk => 'اذكر لون الحبر،\nلا الكلمة.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'كلمة $word، لون الحبر: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'صحيح، السلسلة $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'خطأ — −$penalty ث';
  }

  @override
  String get g98Objective => 'اضغط فور تحول اللوحة إلى الأخضر.';

  @override
  String get g98Rule1 =>
      'اضغط اللوحة للبدء، وانتظر ما دامت داكنة، فمدة الانتظار عشوائية.';

  @override
  String get g98Rule2 => 'حين تتحول إلى الأخضر، اضغط بأسرع ما يمكنك.';

  @override
  String g98Rule3(Object ms) {
    return 'الضغط قبل الأخضر أو خلال $ms م.ث منه (أسرع مما يمكن لأي أحد التفاعل، أي تخمين) بداية خاطئة، وتُعاد الجولة.';
  }

  @override
  String get g98Rule4 => 'عشر جولات، ونتيجتك هي المتوسط.';

  @override
  String get g98Tip1 => 'اجعل إصبعًا فوق اللوحة مباشرة.';

  @override
  String get g98Tip2 => 'راقب اللوحة لا الإصبع.';

  @override
  String get g98TapToStart => 'اضغط للبدء';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جولة',
      many: '$count جولة',
      few: '$count جولات',
      two: 'جولتان',
      one: 'جولة واحدة',
      zero: 'بلا جولات',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'اضغط!';

  @override
  String get g98WaitGreen => 'انتظر الأخضر…';

  @override
  String g98RoundOf(Object round, Object total) {
    return 'الجولة $round من $total';
  }

  @override
  String get g98TooSoon => 'مبكر جدًا!';

  @override
  String g98TryAgain(Object round) {
    return 'اضغط لإعادة الجولة $round';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms م.ث';
  }

  @override
  String g98TapForRound(Object round) {
    return 'اضغط للجولة $round';
  }

  @override
  String g98AverageOf(Object count) {
    return 'متوسط $count';
  }

  @override
  String get g98AvgMs => 'المتوسط م.ث';

  @override
  String get g98BestMs => 'الأفضل م.ث';

  @override
  String g98AverageMs(Object ms) {
    return 'المتوسط $ms م.ث';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'الأسرع $fastest م.ث، الأبطأ $slowest م.ث';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بداية خاطئة',
      many: '$count بداية خاطئة',
      few: '$count بدايات خاطئة',
      two: 'بدايتان خاطئتان',
      one: 'بداية خاطئة واحدة',
      zero: 'بلا بدايات خاطئة',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective => 'دحرج الكرة إلى الهدف دون أن تسقط في حفرة.';

  @override
  String get g100Rule1 =>
      'اسحب أو استخدم الأسهم أو مفاتيح الأسهم لإمالة اللوحة، وتتدحرج الكرة حتى يوقفها جدار.';

  @override
  String get g100Rule2 => 'إذا مرت الكرة فوق الهدف سقطت فيه: اجتزت المستوى.';

  @override
  String get g100Rule3 =>
      'وإذا مرت فوق حفرة سقطت فيها أيضًا وعادت إلى البداية.';

  @override
  String g100Rule4(Object levels) {
    return 'يعرض كل مستوى معدّله، وهو أقل عدد نقلات ممكن. اجتز مستوى لتفتح التالي، وعددها $levels.';
  }

  @override
  String get g100Tip1 =>
      'فكّر بالعكس: أي الجدران يمكن أن توقف الكرة على خط واحد مع الهدف؟';

  @override
  String get g100Tip2 => 'يعرض التلميح أول نقلة في أقصر طريق من موضع الكرة.';

  @override
  String get g100IntoHole => 'في حفرة، عودة إلى البداية.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'المستوى $level في $moves نقلة',
      many: 'المستوى $level في $moves نقلة',
      few: 'المستوى $level في $moves نقلات',
      two: 'المستوى $level في نقلتين',
      one: 'المستوى $level في نقلة واحدة',
      zero: 'المستوى $level بلا نقلات',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'هذا هو المعدّل!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'المستوى $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حفرة',
      many: '$count حفرة',
      few: '$count حفر',
      two: 'حفرتان',
      one: 'حفرة واحدة',
      zero: 'بلا حفر',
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
    return 'الكرة في الصف $ballRow، العمود $ballCol؛ الهدف في الصف $goalRow، العمود $goalCol';
  }

  @override
  String g100Try(Object direction) {
    return 'جرّب: $direction.';
  }

  @override
  String get g100Swipe => 'اسحب لإمالة اللوحة.';

  @override
  String g100Tilt(Object direction) {
    return 'أمِل: $direction';
  }

  @override
  String get g94OthersCircles => 'كل الأشكال الأخرى دوائر.';

  @override
  String get g94OthersTriangles => 'كل الأشكال الأخرى مثلثات.';

  @override
  String get g94OthersSquares => 'كل الأشكال الأخرى مربعات.';

  @override
  String get g94OthersPentagons => 'كل الأشكال الأخرى خماسية.';

  @override
  String get g94OthersStars => 'كل الأشكال الأخرى نجوم.';

  @override
  String get g94OthersBlue => 'كل الأشكال الأخرى زرقاء.';

  @override
  String get g94OthersAmber => 'كل الأشكال الأخرى كهرمانية.';

  @override
  String get g94OthersGreen => 'كل الأشكال الأخرى خضراء.';

  @override
  String get g94OthersRed => 'كل الأشكال الأخرى حمراء.';

  @override
  String get g94OthersSolid => 'كل الأشكال الأخرى مصمتة.';

  @override
  String get g94OthersOutlined => 'كل الأشكال الأخرى مفرغة.';

  @override
  String get g94OthersLarge => 'كل الأشكال الأخرى كبيرة.';

  @override
  String get g94OthersSmall => 'كل الأشكال الأخرى صغيرة.';

  @override
  String get g94OthersEven => 'كل الأعداد الأخرى زوجية.';

  @override
  String get g94OthersOdd => 'كل الأعداد الأخرى فردية.';

  @override
  String g94OthersMultiple(Object n) {
    return 'كل الأعداد الأخرى من مضاعفات $n.';
  }

  @override
  String get g94OthersTwoDigit => 'كل الأعداد الأخرى من رقمين.';

  @override
  String get g94OthersSquareNumbers => 'كل الأعداد الأخرى مربعات كاملة.';

  @override
  String get g94OthersPrime => 'كل الأعداد الأخرى أعداد أولية.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'مجموع أرقام كل عدد من الأعداد الأخرى يساوي $n.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'الكلمات الأربع الأخرى فواكه، أما $word فلا.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'الكلمات الأربع الأخرى خضروات، أما $word فلا.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'الكلمات الأربع الأخرى ألوان، أما $word فلا.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'الكلمات الأربع الأخرى ثدييات، أما $word فلا.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'الكلمات الأربع الأخرى طيور، أما $word فلا.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'الكلمات الأربع الأخرى أسماك، أما $word فلا.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'الكلمات الأربع الأخرى كواكب، أما $word فلا.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'الكلمات الأربع الأخرى معادن، أما $word فلا.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'الكلمات الأربع الأخرى آلات موسيقية، أما $word فلا.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'الكلمات الأربع الأخرى أيام الأسبوع، أما $word فلا.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'الكلمات الأربع الأخرى أشهر، أما $word فلا.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'الكلمات الأربع الأخرى أعضاء في الجسم، أما $word فلا.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'الكلمات الأربع الأخرى قطع أثاث، أما $word فلا.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'الكلمات الأربع الأخرى أدوات، أما $word فلا.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'الكلمات الأربع الأخرى مركبات، أما $word فلا.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'الكلمات الأربع الأخرى أشجار، أما $word فلا.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'الكلمات الأربع الأخرى رياضات، أما $word فلا.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'الكلمات الأربع الأخرى ظواهر جوية، أما $word فلا.';
  }

  @override
  String g94ShapeDescription(
    Object size,
    Object fill,
    Object colour,
    Object shape,
  ) {
    return '$shape، $colour، $fill، $size';
  }

  @override
  String get g94Circle => 'دائرة';

  @override
  String get g94Triangle => 'مثلث';

  @override
  String get g94Square => 'مربع';

  @override
  String get g94Pentagon => 'شكل خماسي';

  @override
  String get g94Star => 'نجمة';

  @override
  String get g94DescBlue => 'لون أزرق';

  @override
  String get g94DescAmber => 'لون كهرماني';

  @override
  String get g94DescGreen => 'لون أخضر';

  @override
  String get g94DescRed => 'لون أحمر';

  @override
  String get g94DescSolid => 'مع تعبئة';

  @override
  String get g94DescOutlined => 'حدود فقط';

  @override
  String get g94DescLarge => 'حجم كبير';

  @override
  String get g94DescSmall => 'حجم صغير';

  @override
  String get g99Objective =>
      'استُبدل كل حرف في مثل إنجليزي بحرف آخر. اكتشف أي حرف هو أي حرف.';

  @override
  String get g99Rule1 =>
      'كل حرف يرمز إلى حرف آخر واحد، هو نفسه في كل مكان، ولا يرمز أبدًا إلى نفسه.';

  @override
  String get g99Rule2 =>
      'اضغط حرفًا في اللغز، ثم الحرف الذي تظن أنه يرمز إليه. تتغير كل نسخه معًا.';

  @override
  String get g99Rule3 =>
      'الحروف الخضراء مفاتيح لا يمكن تغييرها. والحرف الذي استخدمته مرتين يصبح أحمر.';

  @override
  String get g99Rule4 => 'حلّه دون تلميحات لتسجيل أفضل وقت.';

  @override
  String get g99Tip1 =>
      'الكلمات المؤلفة من حرف واحد هي A أو I، وكلمة THE هي أشهر كلمة من ثلاثة أحرف.';

  @override
  String get g99Tip2 => 'الحرف الأكثر تكرارًا غالبًا E أو T أو A.';

  @override
  String get g99ClearLetters => 'امسح حروفي';

  @override
  String g99CrackedIn(Object time) {
    return 'فُكّ في $time';
  }

  @override
  String get g99NewCipher => 'شفرة جديدة';

  @override
  String get g99AllPlacedWrong => 'وُضعت كل الحروف، لكن بعضها خاطئ.';

  @override
  String get g99RedTwice => 'حرف أحمر مستخدم لحرفين مختلفين.';

  @override
  String get g99TapLetter => 'اضغط حرفًا في اللغز.';

  @override
  String g99PickFor(Object letter) {
    return 'اختر الآن ما يرمز إليه $letter.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'الحرف المشفّر $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'يُقرأ $letter';
  }

  @override
  String get g99Unknown => 'غير معروف';

  @override
  String get g99Clue => 'مفتاح';

  @override
  String get g99UsedTwice => 'مستخدم مرتين';

  @override
  String get g21Objective =>
      'املأ كل مربع أبيض بكلمات إنجليزية تطابق تلميحات الأفقي والعمودي.';

  @override
  String get g21Rule1 =>
      'اضغط مربعًا لتحديده، واضغطه مرة أخرى للتبديل بين الأفقي والعمودي.';

  @override
  String get g21Rule2 => 'اكتب بلوحة المفاتيح في الأسفل.';

  @override
  String get g21Rule3 => 'التلميح المميَّز هو الذي تجيب عنه الآن.';

  @override
  String get g21Rule4 => 'التحقق يُظهر الحروف الخاطئة باللون الأحمر.';

  @override
  String get g21Tip1 =>
      'ابدأ بالإجابات التي تثق بها، والتقاطعات تتكفّل بالباقي.';

  @override
  String get g21Tip2 => 'حرف تقاطع موثوق يستبعد معظم الاحتمالات.';

  @override
  String get g21ChoosePuzzle => 'اختر لغزًا';

  @override
  String get g21CheckLetters => 'تحقق من الحروف';

  @override
  String get g21RevealAnswer => 'اكشف هذه الإجابة';

  @override
  String g21PuzzleComplete(Object name) {
    return 'اكتمل «$name»';
  }

  @override
  String get g21Across => 'أفقي';

  @override
  String get g21Down => 'عمودي';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction: $clue';
  }

  @override
  String get g21Blocked => 'محجوب';

  @override
  String g21ClueNumber(Object number) {
    return 'التلميح $number';
  }

  @override
  String get g21Wrong => 'خطأ';

  @override
  String g21Key(Object letter) {
    return 'المفتاح $letter';
  }

  @override
  String get settingsRate => 'قيّم Gamez';

  @override
  String get settingsRateSubtitle => 'اترك تقييمًا أو مراجعة في المتجر.';

  @override
  String get storeCouldNotOpen => 'تعذّر فتح صفحة المتجر الآن.';

  @override
  String get updateTitle => 'يتوفر تحديث';

  @override
  String get updateBody =>
      'صدر إصدار جديد من Gamez. ستبقى نتائجك وتقدّمك كما هي.';

  @override
  String get updateNow => 'حدّث الآن';

  @override
  String get updateLater => 'لاحقًا';

  @override
  String get updateRequiredTitle => 'التحديث مطلوب';

  @override
  String get updateRequiredBody =>
      'هذا الإصدار من Gamez لم يعد مدعومًا. حدّثه لمواصلة اللعب. ستبقى نتائجك وتقدّمك كما هي.';
}
