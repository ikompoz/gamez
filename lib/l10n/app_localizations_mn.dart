// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Mongolian (`mn`).
class AppLocalizationsMn extends AppLocalizations {
  AppLocalizationsMn([String locale = 'mn']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline =>
      '100 логик тоглоом. Нэгийг сонгоод амжилтаа ахиулаарай!';

  @override
  String get homeSearchHint => 'Тоглоом хайх…';

  @override
  String get homeNoResults => 'Тоглоом олдсонгүй.';

  @override
  String get homeCategoryAll => 'Бүгд';

  @override
  String get settingsTitle => 'Тохиргоо';

  @override
  String get settingsSectionLook => 'Харагдац';

  @override
  String get settingsColors => 'Өнгө';

  @override
  String get paletteNamePow => 'Паа';

  @override
  String get paletteNameJungle => 'Ширэнгэ';

  @override
  String get paletteNamePopArt => 'Поп арт';

  @override
  String get settingsTheme => 'Загвар';

  @override
  String get settingsThemeLight => 'Цайвар';

  @override
  String get settingsThemeDark => 'Бараан';

  @override
  String get settingsThemeSystem => 'Системийн';

  @override
  String get settingsTextSize => 'Бичгийн хэмжээ';

  @override
  String get settingsTextSizeStandard => 'Энгийн';

  @override
  String get settingsTextSizeLarge => 'Том';

  @override
  String get settingsTextSizeLarger => 'Илүү том';

  @override
  String get settingsLanguage => 'Хэл';

  @override
  String get settingsLanguageDevice => 'Төхөөрөмжийн хэл';

  @override
  String get settingsSectionSound => 'Дуу ба чичиргээ';

  @override
  String get settingsSounds => 'Дуу';

  @override
  String get settingsSoundsSubtitle =>
      'Нүүдэл, ялалт, алдаанд комик дуу гарна.';

  @override
  String get settingsVibration => 'Чичиргээ';

  @override
  String get settingsVibrationSubtitle =>
      'Нүүдэл, ялалт, алдаанд зөөлөн чичирнэ.';

  @override
  String get settingsMotion => 'Хөдөлгөөн';

  @override
  String get settingsMotionOff =>
      'Төхөөрөмжийн «хөдөлгөөн багасгах» тохиргооны дагуу хөдөлгөөнт дүрс унтарсан байна.';

  @override
  String get settingsMotionOn =>
      'Тоглоомууд хөдөлгөөнтэй. Унтраах бол төхөөрөмжийн тохиргоонд «хөдөлгөөн багасгах»-ыг асаана уу.';

  @override
  String get settingsSectionSupport => 'Тусламж ба мэдээлэл';

  @override
  String get settingsAbout => 'Тухай';

  @override
  String get settingsLicenses => 'Лиценз';

  @override
  String get settingsAboutBlurb => 'Комик ном шиг зурсан 100 логик тоглоом.';

  @override
  String get feedbackProblemTitle => 'Асуудал мэдээлэх';

  @override
  String get feedbackIdeaTitle => 'Шинэ боломж санал болгох';

  @override
  String get feedbackOtherTitle => 'Санал илгээх';

  @override
  String get feedbackProblemSubtitle => 'Эвдэрсэн, буруу эсвэл ойлгомжгүй зүйл';

  @override
  String get feedbackIdeaSubtitle => 'Gamez-ийг илүү хөгжилтэй болгох санаа';

  @override
  String get feedbackOtherSubtitle => 'Бидэнд хэлмээр өөр аливаа зүйл';

  @override
  String get feedbackProblemChip => 'Асуудал';

  @override
  String get feedbackIdeaChip => 'Санаа';

  @override
  String get feedbackOtherChip => 'Санал';

  @override
  String get feedbackCouldNotOpen =>
      'Вэбсайтыг нээж чадсангүй. Мессежээ хуулаад ikompoz.com/contact дээр буулгана уу.';

  @override
  String get feedbackCopiedPasteIt =>
      'Хууллаа. ikompoz.com/contact дээр буулгана уу.';

  @override
  String get feedbackCopyMessage => 'Мессежээ хуулах';

  @override
  String get feedbackContinue => 'ikompoz.com дээр үргэлжлүүлэх';

  @override
  String get feedbackProblemIntro =>
      'Юу болсныг бидэнд хэлээрэй. Бид мэдээлэл бүрийг уншдаг, тодорхой тайлбарласан бол хурдан засагдана.';

  @override
  String get feedbackIdeaIntro =>
      'Gamez-ийг танд илүү таалагдуулах зүйл юу вэ? Шинэ тоглоом, шинэ түвшин, жижиг өөрчлөлт байсан ч бид санаа бүрийг уншдаг.';

  @override
  String get feedbackOtherIntro =>
      'Таалагдсан, таалагдаагүй, өөр байгаасай гэсэн зүйлээ бичээрэй. Бид мессеж бүрийг уншдаг.';

  @override
  String get feedbackProblemHint =>
      'Ямар тоглоом тоглож байсан, юу болсон, юу болно гэж бодсон бэ?';

  @override
  String get feedbackIdeaHint =>
      'Өнөөдөр хийж чадахгүй байгаа юуг тоглох эсвэл хийхийг хүсэж байна вэ?';

  @override
  String get feedbackOtherHint => 'Таны мессеж';

  @override
  String feedbackMinLength(int count) {
    return 'Дор хаяж $count тэмдэгт бичнэ үү.';
  }

  @override
  String get feedbackPrivacyNote =>
      'Таны мессеж манай вэбсайтад нээгдэнэ. Хариу өгөхийн тулд тэнд нэр, имэйлээ нэмнэ. Мессеж дотроо хувийн мэдээлэл бүү оруулаарай.';

  @override
  String get feedbackIncludeDetails => 'Техникийн мэдээлэл хавсаргах';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'Шалтгааныг хурдан олоход тусална. Таныг таних зүйл агуулаагүй.';

  @override
  String get feedbackHideDetails => 'Мэдээллийг нуух';

  @override
  String get feedbackSeeDetails => 'Илгээх зүйлийг харах';

  @override
  String get feedbackProblemThanks =>
      'Таны мэдээллийг манай вэбсайтад бөглөлөө. Тэнд нэр, имэйлээ нэмээд «Илгээх»-ийг дарна уу. Бид бүгдийг уншиж, чадах бүхнээ аль болох хурдан засдаг.';

  @override
  String get feedbackIdeaThanks =>
      'Таны санааг манай вэбсайтад бөглөлөө. Тэнд нэр, имэйлээ нэмээд «Илгээх»-ийг дарна уу. Дараа юу хийхээ төлөвлөхдөө санал бүрийг уншиж, тооцдог.';

  @override
  String get feedbackOtherThanks =>
      'Таны мессежийг манай вэбсайтад бөглөлөө. Тэнд нэр, имэйлээ нэмээд «Илгээх»-ийг дарна уу — бид бүгдийг уншдаг.';

  @override
  String get feedbackAlmostThere => 'Бараг боллоо';

  @override
  String get feedbackYourReference => 'Таны лавлах дугаар';

  @override
  String get feedbackReferenceNote =>
      'Гарчигт нь байгаа. Энэ мессежийн талаар бидэнд бичихдээ дурдаарай.';

  @override
  String get commonCopy => 'Хуулах';

  @override
  String get commonCopied => 'Хуулсан';

  @override
  String get commonDone => 'Болсон';

  @override
  String get commonCancel => 'Болих';

  @override
  String get commonNewGame => 'Шинэ тоглоом';

  @override
  String get gameRestartTitle => 'Шинэ тоглоом эхлүүлэх үү?';

  @override
  String get gameRestartBody => 'Одоогийн явц устах болно.';

  @override
  String get gameHowToPlay => 'Хэрхэн тоглох';

  @override
  String get gameNewGameTooltip => 'Шинэ тоглоом';

  @override
  String get gameNewPersonalBest => 'Шинэ дээд амжилт!';

  @override
  String get howToPlayObjective => 'Зорилго';

  @override
  String get howToPlayTips => 'Зөвлөмж';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'Судоку';

  @override
  String get game03Name => 'Мина хайгч';

  @override
  String get game04Name => 'Могой';

  @override
  String get game05Name => 'Унадаг блок';

  @override
  String get game06Name => '15-ын оньсого';

  @override
  String get game07Name => 'Дөрөв эгнүүлэх';

  @override
  String get game08Name => 'Нонограм';

  @override
  String get game09Name => 'Үг таах';

  @override
  String get game10Name => 'Гэрэл унтраах';

  @override
  String get game11Name => 'Код тайлагч';

  @override
  String get game12Name => 'Өнгө дүүргэх';

  @override
  String get game13Name => 'Өнгөт зам';

  @override
  String get game14Name => 'Сокобан';

  @override
  String get game15Name => 'Хоолой';

  @override
  String get game16Name => 'Өнгөний цуурай';

  @override
  String get game17Name => 'Хос олох';

  @override
  String get game18Name => 'Тэнгисийн тулаан';

  @override
  String get game19Name => 'Дүүжлүүр';

  @override
  String get game20Name => 'Үг хайх';

  @override
  String get game21Name => 'Мини кроссворд';

  @override
  String get game22Name => '8-ын оньсого';

  @override
  String get game23Name => 'Какуро';

  @override
  String get game24Name => 'Хитори';

  @override
  String get game25Name => 'Нурикабэ';

  @override
  String get game26Name => 'Слизерлинк';

  @override
  String get game27Name => 'Акари';

  @override
  String get game28Name => 'Майхан';

  @override
  String get game29Name => 'Нонограм зүсэм';

  @override
  String get game30Name => 'Арифметик тор';

  @override
  String get game31Name => 'Үсгэн бодлого';

  @override
  String get game32Name => 'Шидэт квадрат';

  @override
  String get game33Name => 'Логик хаалга';

  @override
  String get game34Name => 'Ним';

  @override
  String get game35Name => 'Цэг ба нүд';

  @override
  String get game36Name => 'Х-Тэг';

  @override
  String get game37Name => 'Гомоку';

  @override
  String get game38Name => 'Реверси';

  @override
  String get game39Name => 'Шатрын бодлого';

  @override
  String get game40Name => 'Даам';

  @override
  String get game41Name => 'Мажонг пасьянс';

  @override
  String get game42Name => 'Клондайк пасьянс';

  @override
  String get game43Name => 'ФриСелл';

  @override
  String get game44Name => 'Аалзан пасьянс';

  @override
  String get game45Name => 'Манкала';

  @override
  String get game46Name => 'Ханойн цамхаг';

  @override
  String get game47Name => 'Лабиринт';

  @override
  String get game48Name => 'Хамгийн дөт зам';

  @override
  String get game49Name => 'Гүүр';

  @override
  String get game50Name => 'Хоёртын оньсого';

  @override
  String get game51Name => 'Эйнштейний оньсого';

  @override
  String get game52Name => 'Одны тулаан';

  @override
  String get game53Name => 'Термометр';

  @override
  String get game54Name => 'Бинайро';

  @override
  String get game55Name => 'Тэнгэр шүргэгч';

  @override
  String get game56Name => 'Футошики';

  @override
  String get game57Name => 'Хидато';

  @override
  String get game58Name => 'Нумбрикс';

  @override
  String get game59Name => 'Калкудоку';

  @override
  String get game60Name => 'Сугуру';

  @override
  String get game61Name => 'Галактик';

  @override
  String get game62Name => 'Инь-Ян';

  @override
  String get game63Name => 'Доминоза';

  @override
  String get game64Name => 'Масю';

  @override
  String get game65Name => 'Горхи';

  @override
  String get game66Name => 'Мочикоро';

  @override
  String get game67Name => 'Шакашака';

  @override
  String get game68Name => 'Блок өрөлт';

  @override
  String get game69Name => 'Танграм';

  @override
  String get game70Name => 'Пентомино';

  @override
  String get game71Name => 'Өнгө ангилах';

  @override
  String get game72Name => 'Ус ангилах';

  @override
  String get game73Name => 'Бөмбөг ангилах';

  @override
  String get game74Name => 'Гадас пасьянс';

  @override
  String get game75Name => 'Алмаазан гадас';

  @override
  String get game76Name => 'Замын түгжрэл';

  @override
  String get game77Name => 'Блок чөлөөлөх';

  @override
  String get game78Name => 'Зогсоолын бужигнаан';

  @override
  String get game79Name => 'Логик эвлүүлэг';

  @override
  String get game80Name => 'Толин лабиринт';

  @override
  String get game81Name => 'Лазер хайрцаг';

  @override
  String get game82Name => 'Тоон огтлолцол';

  @override
  String get game83Name => 'Эвлүүлэг судоку';

  @override
  String get game84Name => 'Сумтай судоку';

  @override
  String get game85Name => 'Киллер судоку';

  @override
  String get game86Name => 'N бэрс';

  @override
  String get game87Name => 'Морины аялал';

  @override
  String get game88Name => 'Газрын зураг будах';

  @override
  String get game89Name => 'Эйлерийн зам';

  @override
  String get game90Name => 'Гурвал';

  @override
  String get game91Name => '24 тоглоом';

  @override
  String get game92Name => 'Зорилтот тоо';

  @override
  String get game93Name => 'Дараалал таах';

  @override
  String get game94Name => 'Илүүг ол';

  @override
  String get game95Name => 'Хээ түгжээ';

  @override
  String get game96Name => 'Оюуны эргүүлэг';

  @override
  String get game97Name => 'Струпын сорил';

  @override
  String get game98Name => 'Урвалын хугацаа';

  @override
  String get game99Name => 'Шифр тайлагч';

  @override
  String get game100Name => 'Гулсдаг лабиринт';

  @override
  String get categoryArcade => 'Аркад';

  @override
  String get categoryCard => 'Хөзөр';

  @override
  String get categoryChess => 'Шатар';

  @override
  String get categoryCognitive => 'Танин мэдэхүй';

  @override
  String get categoryDeduction => 'Дүгнэлт';

  @override
  String get categoryFitting => 'Багтаах';

  @override
  String get categoryGraph => 'Граф';

  @override
  String get categoryJumping => 'Үсрэлт';

  @override
  String get categoryLogic => 'Логик';

  @override
  String get categoryMatching => 'Хослуулах';

  @override
  String get categoryMath => 'Математик';

  @override
  String get categoryMemory => 'Санах ой';

  @override
  String get categoryNavigation => 'Чиг олох';

  @override
  String get categoryNumber => 'Тоо';

  @override
  String get categoryOptics => 'Оптик';

  @override
  String get categoryPath => 'Зам';

  @override
  String get categoryPattern => 'Хэв маяг';

  @override
  String get categoryPuzzle => 'Оньсого';

  @override
  String get categoryRotation => 'Эргүүлэх';

  @override
  String get categorySliding => 'Гулсуулах';

  @override
  String get categorySorting => 'Ангилах';

  @override
  String get categorySpatial => 'Орон зай';

  @override
  String get categoryStrategy => 'Стратеги';

  @override
  String get categoryToggle => 'Унтраалга';

  @override
  String get categoryTwoPlayer => 'Хоёр тоглогч';

  @override
  String get categoryWord => 'Үг';

  @override
  String get game01Description => 'Хавтан нэгтгэж 2048-д хүр.';

  @override
  String get game02Description =>
      '1–9 цифрийг мөр, багана, хэсэгт давхцуулалгүй бөглө.';

  @override
  String get game03Description => 'Нүд нээж, минаг тугаар тэмдэглэ.';

  @override
  String get game04Description => 'Хоол ид, урт бол, өөрийгөө бүү мөргө.';

  @override
  String get game05Description => 'Унаж буй блокуудыг өрж мөр арилга.';

  @override
  String get game06Description =>
      '1–15 хавтанг дарааллаар нь гулсуулж байрлуул.';

  @override
  String get game07Description => 'Дискээ унагаж 4-ийг эгнүүл.';

  @override
  String get game08Description => 'Мөр, баганын сэжүүрээр нүд будна.';

  @override
  String get game09Description => '5 үсэгтэй үгийг 6 оролдлогоор таа.';

  @override
  String get game10Description => 'Бүх гэрлийг унтраа.';

  @override
  String get game11Description => '4 өнгөт нууц кодыг таа.';

  @override
  String get game12Description => 'Өнгө сонгож талбайг бүхэлд нь эзэл.';

  @override
  String get game13Description =>
      'Ижил өнгийн цэгүүдийг холбож бүх нүдийг дүүргэ.';

  @override
  String get game14Description => 'Хайрцгуудыг байранд нь түлх.';

  @override
  String get game15Description =>
      'Хоолойг эргүүлж эх үүсвэрээс хүлээн авагчид холбо.';

  @override
  String get game16Description => 'Уртсаж буй өнгөний дарааллыг давт.';

  @override
  String get game17Description => 'Хөзөр эргүүлж ижил хосыг ол.';

  @override
  String get game18Description => 'Дайсны флотыг живүүл.';

  @override
  String get game19Description => 'Дүүжилсэн хүн зурагдахаас өмнө үгийг таа.';

  @override
  String get game20Description => 'Үсгэн тороос далд үгсийг ол.';

  @override
  String get game21Description => '5×5 кроссворд тайл.';

  @override
  String get game22Description => '8 хавтанг дараалуулж гулсуул.';

  @override
  String get game23Description =>
      'Нийлбэр нь сэжүүрт тоотой таарахаар цифр бөглө.';

  @override
  String get game24Description => 'Нүд будаж давхардсан тоог арилга.';

  @override
  String get game25Description => 'Торыг арал, далайд хуваа.';

  @override
  String get game26Description => 'Тоон сэжүүрт нийцсэн нэг битүү гогцоо зур.';

  @override
  String get game27Description =>
      'Цагаан нүд бүрийг гэрэлтүүлэхээр чийдэн тавь.';

  @override
  String get game28Description =>
      'Мод бүрийн хажууд, хоорондоо хүрэхгүйгээр майхан бос.';

  @override
  String get game29Description => '3 зурвас оньсогоос дүрсийг сэргээ.';

  @override
  String get game30Description => 'Хэсгийн үйлдэлд нийцэхээр торыг бөглө.';

  @override
  String get game31Description => 'Үсгийг цифрээр орлуулах оньсогыг тайл.';

  @override
  String get game32Description => 'Бүх эгнээний нийлбэрийг тэнцүү болго.';

  @override
  String get game33Description =>
      'Битийн дохиог AND/OR/NOT хаалгаар дамжуулж мөрд.';

  @override
  String get game34Description => 'Объектыг стратегиар авч ял.';

  @override
  String get game35Description => 'Нүд хааж оноо ав.';

  @override
  String get game36Description => 'Гурвыг эгнүүл.';

  @override
  String get game37Description => '15×15 талбайд 5-ыг түрүүлж эгнүүл.';

  @override
  String get game38Description => 'Өрсөлдөгчийн дискийг эргүүлж талбайг эзэл.';

  @override
  String get game39Description => '1 ба 2 нүүдлийн мат бодлого тайл.';

  @override
  String get game40Description => 'Өрсөлдөгчийн бүх хөлгийг ид.';

  @override
  String get game41Description => 'Чөлөөт ижил хавтангийн хосыг ав.';

  @override
  String get game42Description => 'Тамгаас Ноён хүртэл дөрвөн суурь бүрдүүл.';

  @override
  String get game43Description => 'Дөрвөн чөлөөт нүдээр бүх хөзрийг цэвэрлэ.';

  @override
  String get game44Description => 'Ижил өнгийн бүрэн дараалал бүрдүүлж ав.';

  @override
  String get game45Description => 'Чулуу тарааж агуулахаа дүүргэ.';

  @override
  String get game46Description => 'Дискийн овоолгыг өөр шон руу зөө.';

  @override
  String get game47Description => 'Санамсаргүй үүссэн лабиринтаар яв.';

  @override
  String get game48Description => 'BFS/A* дөт замыг хэрхэн олохыг хар.';

  @override
  String get game49Description => 'Арлуудыг зөв тооны гүүрээр холбо.';

  @override
  String get game50Description => '0, 1-ийг тэнцвэр, давхцалгүй дүрмээр бөглө.';

  @override
  String get game51Description => 'Сэжүүрээр загасны эзнийг ол.';

  @override
  String get game52Description => 'Мөр, багана, муж бүрд 2 од байрлуул.';

  @override
  String get game53Description =>
      'Мөр, баганын тоонд таарахаар термометр дүүргэ.';

  @override
  String get game54Description => 'Тэнцвэрийн дүрэмтэй 6×6 хоёртын тор.';

  @override
  String get game55Description => 'Захын харагдах тоонд таарсан өндөр бөглө.';

  @override
  String get game56Description => 'Тэнцэтгэл бишийн нөхцөлөөр цифр бөглө.';

  @override
  String get game57Description => 'Дараалсан тоог диагональ оролцуулан залга.';

  @override
  String get game58Description => 'Дараалсан тоог хажуу талаар залга.';

  @override
  String get game59Description => 'Цифр давтагдахгүй арифметик хэсгүүд.';

  @override
  String get game60Description =>
      'Муж бүрийг 1–N-ээр бөглө, ижил цифр зэрэгцэхгүй.';

  @override
  String get game61Description =>
      'Цэгүүдийг тойрсон эргэлтийн тэгш хэмтэй муж үүсгэ.';

  @override
  String get game62Description =>
      'Нүдийг хар/цагаанаар буд; өнгө бүр холбоотой.';

  @override
  String get game63Description => 'Тоон торон дахь далд доминог ол.';

  @override
  String get game64Description => 'Цагаан, хар дугуйн дүрмээр гогцоо зур.';

  @override
  String get game65Description =>
      'Ус урсахаар нүд буд; булангийн сэжүүр хязгаарлана.';

  @override
  String get game66Description => 'Тус бүр нэг тоотой тэгш өнцөгт арлыг буд.';

  @override
  String get game67Description => 'Цагаан тэгш өнцөгт үүсгэх гурвалжин тавь.';

  @override
  String get game68Description => 'Блокуудыг чирж 10×10 торын эгнээг дүүргэ.';

  @override
  String get game69Description => '7 хэсгээр дүрсийн сүүдрийг дүүргэ.';

  @override
  String get game70Description => '12 пентоминог тэгш өнцөгтөд багтаа.';

  @override
  String get game71Description => 'Шингэнийг юүлж хоолой бүрийг өнгөөр ангил.';

  @override
  String get game72Description => '4 үетэй хоолой дахь өнгөт шингэнийг ангил.';

  @override
  String get game73Description => 'Бөмбөг зөөж хоолой бүрийг өнгөөр ангил.';

  @override
  String get game74Description => 'Гадсыг үсэргэж төвд нэгийг үлдээ.';

  @override
  String get game75Description => 'Ромбо талбайн гадас пасьянсын хувилбар.';

  @override
  String get game76Description =>
      'Улаан машиныг түгжрэлээс гаргахаар машинуудыг гулсуул.';

  @override
  String get game77Description => 'Гарах блокыг чөлөөлөхөөр блокуудыг гулсуул.';

  @override
  String get game78Description => 'Машинуудыг зогсоолоос гарга.';

  @override
  String get game79Description =>
      'Хэсгүүдийг эргүүлж ирмэгийг таарч байхаар байрлуул.';

  @override
  String get game80Description => 'Толь тавьж лазерыг бай руу чиглүүл.';

  @override
  String get game81Description => 'Лазерын орох, гарах цэгээр далд толийг таа.';

  @override
  String get game82Description => 'Тоо хасаж давхцалгүй, нийлбэрт хүр.';

  @override
  String get game83Description => 'Жигд бус эвлүүлэг хэлбэрийн мужтай судоку.';

  @override
  String get game84Description =>
      'Сумын цифрүүдийн нийлбэр дугуйд тэнцэх судоку.';

  @override
  String get game85Description => 'Нийлбэртэй хэсэгтэй судоку.';

  @override
  String get game86Description => 'Бэрсүүдийг бие биеэ идэхгүй байрлуул.';

  @override
  String get game87Description => 'Морьтой нүд бүрээр яг нэг удаа яв.';

  @override
  String get game88Description =>
      'Газрын зургийг 4 өнгөөр будна; хөрш ижил өнгөгүй.';

  @override
  String get game89Description => 'Үзгээ өргөлгүй бүх шугамыг нэг удаа зур.';

  @override
  String get game90Description =>
      'Шинж бүр бүгд ижил эсвэл бүгд өөр 3 хөзрийг ол.';

  @override
  String get game91Description => '4 тоогоор үйлдэл хийж 24 гарга.';

  @override
  String get game92Description => '6 тоог нэгтгэж 3 оронтой зорилтод хүр.';

  @override
  String get game93Description => 'Тоон дарааллын дараагийн гишүүнийг таа.';

  @override
  String get game94Description => 'Хамаарахгүй зүйлийг дар.';

  @override
  String get game95Description => 'Цэгэн торын хээг цээжилж давтан зур.';

  @override
  String get game96Description => 'Зөв эргүүлсэн дүрсийг тань.';

  @override
  String get game97Description => 'Үгийг үл тоож, бичгийн өнгийг дар.';

  @override
  String get game98Description => 'Гялсхийхэд аль болох хурдан дар.';

  @override
  String get game99Description => 'Орлуулах шифртэй өгүүлбэр тайл.';

  @override
  String get game100Description => 'Шудраад бөмбөгийг лабиринтаар өнхрүүл.';

  @override
  String get commonScore => 'Оноо';

  @override
  String get commonBest => 'Шилдэг';

  @override
  String get commonKeepPlaying => 'Үргэлжлүүлэх';

  @override
  String get commonNoMovesLeft => 'Хийх нүүдэл алга';

  @override
  String commonFinalScore(Object score) {
    return 'Эцсийн оноо: $score';
  }

  @override
  String get commonBoardSize => 'Талбайн хэмжээ';

  @override
  String get commonDifficulty => 'Хүндрэл';

  @override
  String get commonEasy => 'Амар';

  @override
  String get commonMedium => 'Дунд';

  @override
  String get commonHard => 'Хэцүү';

  @override
  String get commonTime => 'Хугацаа';

  @override
  String get commonMoves => 'Нүүдэл';

  @override
  String get commonLevel => 'Түвшин';

  @override
  String get commonPause => 'Зогсоох';

  @override
  String get commonPlay => 'Тоглох';

  @override
  String get commonStart => 'Эхлэх';

  @override
  String get commonGameOver => 'Тоглоом дууслаа';

  @override
  String get commonYouWin => 'Та яллаа!';

  @override
  String get commonDrawBoardFull => 'Тэнцлээ — талбай дүүрсэн';

  @override
  String commonCellAt(Object row, Object col) {
    return '$row-р мөр, $col-р багана';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'хоосон';

  @override
  String commonSolvedInTime(Object time) {
    return 'Тайлсан хугацаа: $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нүүдлээр тайллаа',
      one: '$count нүүдлээр тайллаа',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'Зөвлөгөө харах';

  @override
  String get commonRetryPuzzle => 'Энэ оньсогыг дахин оролдох';

  @override
  String get commonErase => 'Арилгах';

  @override
  String get commonDelete => 'Устгах';

  @override
  String get commonYou => 'Та';

  @override
  String get commonAi => 'AI';

  @override
  String get commonAiDifficulty => 'AI-ийн түвшин';

  @override
  String get commonAiThinking => 'AI бодож байна…';

  @override
  String get commonTapNewGame => 'Дахин тоглох бол «Шинэ тоглоом»-ыг дарна уу.';

  @override
  String get commonMistakes => 'Алдаа';

  @override
  String get commonSolved => 'Тайлсан';

  @override
  String get commonStreak => 'Цуврал';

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
    return '$size×$size — амархан';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — хэцүү';
  }

  @override
  String get g01Objective =>
      'Хавтангуудыг нэгтгэж 2048 утгатай хавтан бүтээнэ.';

  @override
  String get g01Rule1 =>
      'Шудрах (эсвэл сумтай товч) замаар бүх хавтанг нэг чигт гулсуулна.';

  @override
  String get g01Rule2 =>
      'Ижил тоотой хоёр хавтан нийлж хоёр дахин их тоотой нэг хавтан болно.';

  @override
  String get g01Rule3 =>
      'Талбайг өөрчилсөн нүүдэл бүрийн дараа шинэ 2 эсвэл 4 гарч ирнэ.';

  @override
  String get g01Rule4 =>
      'Талбай дүүрч, нэгтгэх боломжгүй болоход тоглоом дуусна.';

  @override
  String get g01Tip1 =>
      'Хамгийн том хавтангаа буланд байлгаж, түүн рүү чиглэсэн эгнээ бүрдүүл.';

  @override
  String get g01Tip2 =>
      'Хамгийн том хавтанг холдуулах чиглэлд шудрахаас зайлсхий.';

  @override
  String g01Reached(Object tile) {
    return 'Та $tile-д хүрлээ!';
  }

  @override
  String get g01KeepGoing => 'Илүү өндөр оноо авахаар үргэлжлүүл.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size, зорилт $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size, зорилт $target — хэцүү';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size, зорилт $target — уужим';
  }

  @override
  String get g01Footer => 'Шудраад хавтангуудыг хөдөлгө.';

  @override
  String get g02Objective =>
      'Мөр, багана, 3×3 хэсэг бүрт 1-ээс 9 хүртэлх цифр яг нэг удаа орохоор хоосон нүд бүрийг бөглөнө.';

  @override
  String get g02Rule1 => 'Нүдийг дарж сонгоод, бөглөх цифрээ дарна.';

  @override
  String get g02Rule2 =>
      'Нүдийг цэвэрлэхдээ ижил цифрийг дахин дарах эсвэл арилгах товч ашиглана.';

  @override
  String get g02Rule3 =>
      'Анхнаас өгсөн тоонууд тодоор харагдах бөгөөд өөрчлөх боломжгүй.';

  @override
  String get g02Rule4 =>
      'Давхцсан цифрүүд тодруулагддаг тул алдааг амархан олно.';

  @override
  String get g02Tip1 =>
      'Найман цифр аль хэдийн орсон мөр, багана, хэсгийг хай.';

  @override
  String get g02Tip2 => 'Гацвал зөвлөгөө ав — нэг нүдийг зөв бөглөж өгнө.';

  @override
  String get g02RevealCell => 'Нэг нүд нээх';

  @override
  String g02CellsLeft(Object count) {
    return '$count үлдсэн';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зөвлөгөө авсан — амжилт тогтоох бол зөвлөгөөгүй тайл.',
      one: '$count зөвлөгөө авсан — амжилт тогтоох бол зөвлөгөөгүй тайл.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => 'Минагүй бүх нүдийг нээ.';

  @override
  String get g03Rule1 => 'Нүдийг дарж нээнэ. Эхний даралт үргэлж аюулгүй.';

  @override
  String get g03Rule2 =>
      'Тоо нь тухайн нүдтэй зэргэлдээ хэдэн мина байгааг заана.';

  @override
  String get g03Rule3 => 'Мина байх сэжигтэй нүдийг удаан дарж туг тавина.';

  @override
  String get g03Rule4 =>
      'Бүх мина нь тугтай болсон нээлттэй тоог дарвал үлдсэн нүд нээгдэнэ.';

  @override
  String get g03Rule5 => 'Мина нээвэл үе дуусна.';

  @override
  String get g03Tip1 =>
      'Дундаас эхэл — эхний даралт үргэлж бүтэн хэсэг нээдэг.';

  @override
  String get g03Tip2 => '«1» яг нэг далд нүдтэй зэргэлдээ байвал тэр нүд мина.';

  @override
  String g03ClearedIn(Object time) {
    return 'Цэвэрлэсэн хугацаа: $time';
  }

  @override
  String get g03HitMine => 'Та мина дээр гишгэлээ';

  @override
  String get g03MinesShown => 'Үлдсэн миныг улаанаар харууллаа.';

  @override
  String get g03Mines => 'Мина';

  @override
  String get g03Reveal => 'Нээх';

  @override
  String get g03Flag => 'Туг';

  @override
  String get g03Flagged => 'тугтай';

  @override
  String get g03Hidden => 'далд';

  @override
  String get g03Mine => 'мина';

  @override
  String get g04Objective => 'Мөргөхгүйгээр аль болох их хоол ид.';

  @override
  String get g04Rule1 => 'Шудрах эсвэл сумтай товчоор могойг удирдана.';

  @override
  String get g04Rule2 => 'Хоол бүр 10 оноо өгч, могойг уртасгана.';

  @override
  String get g04Rule3 => 'Могой уртсах тусам хурдасна.';

  @override
  String get g04Rule4 => 'Хана эсвэл өөрийн биеийг мөргөвөл тоглолт дуусна.';

  @override
  String get g04Tip1 => 'Өөрийн сүүлийг дагахад аюулгүй — сүүл замаас гарна.';

  @override
  String get g04Tip2 => 'Эхэндээ ирмэгээр явж, дундах хэсгийг чөлөөтэй үлдээ.';

  @override
  String get g04Perfect => 'Төгс тоглолт — та талбайг дүүргэлээ!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'Урт $length · Оноо $score';
  }

  @override
  String get g04Length => 'Урт';

  @override
  String get g04FooterRunning => 'Шудраад удирд.';

  @override
  String get g04FooterIdle => 'Эхлэхийн тулд шудрах эсвэл «Тоглох»-ыг дар.';

  @override
  String get g05Objective =>
      'Овоолго дээд хэсэгт хүрэхээс өмнө аль болох олон мөр арилга.';

  @override
  String get g05Rule1 =>
      'Унаж буй дүрсийг зүүн, баруун тийш шудран зөөж, дарж эргүүлнэ.';

  @override
  String get g05Rule2 => 'Доош шудрахад дүрс шууд унана.';

  @override
  String get g05Rule3 => 'Бүтэн мөрийг дүүргэвэл арилж, оноо өгнө.';

  @override
  String get g05Rule4 =>
      'Хэд хэдэн мөрийг зэрэг арилгавал хамаагүй их оноо авна.';

  @override
  String get g05Rule5 =>
      'Арван мөр тутамд түвшин нэмэгдэж, дүрсүүд хурдан унана.';

  @override
  String get g05Tip1 => 'Бүдэг хүрээ нь дүрс хаана буухыг харуулна.';

  @override
  String get g05Tip2 => 'Тавих боломжгүй дүрсийг хадгалаад дараа нь гаргаж ир.';

  @override
  String get g05Tip3 =>
      'Урт дүрсэнд нэг багана нээлттэй үлдээж, дөрвөн мөр зэрэг арилга.';

  @override
  String get g05Lines => 'Мөр';

  @override
  String get g05ToppedOut => 'Овоолго дээд хэсэгт хүрлээ';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return 'Мөр: $lines · Түвшин: $level';
  }

  @override
  String get g05FieldRunning =>
      'Тоглох талбай. Дарж эргүүлнэ, шудран зөөх эсвэл унагана.';

  @override
  String get g05FieldIdle => 'Тоглох талбай. Дарж эхлүүл.';

  @override
  String get g05Hold => 'Хадгал';

  @override
  String get g05Next => 'Дараагийн';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: хоосон';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: $piece дүрс';
  }

  @override
  String get g05MoveLeft => 'Зүүн тийш';

  @override
  String get g05Rotate => 'Эргүүлэх';

  @override
  String get g05HardDrop => 'Шууд унагах';

  @override
  String get g05MoveRight => 'Баруун тийш';

  @override
  String get g06Objective =>
      'Хавтангуудыг 1-ээс 15 хүртэл дараалуулж, хоосон зайг хамгийн сүүлд үлдээ.';

  @override
  String get g06Rule1 =>
      'Хоосон зайтай нэг мөр эсвэл баганад байгаа хавтанг дарна.';

  @override
  String get g06Rule2 =>
      'Тухайн хавтан ба хоосон зайн хоорондох бүх эгнээ зэрэг гулсана.';

  @override
  String get g06Rule3 => 'Зөв байрандаа байгаа хавтан тодорно.';

  @override
  String get g06Tip1 =>
      'Эхлээд дээд мөр, дараа нь зүүн баганыг эвлүүлээд дотогш үргэлжлүүл.';

  @override
  String get g06Tip2 => 'Тараасан талбай бүрийг тайлах боломжтой.';

  @override
  String get g06Placed => 'Байрандаа';

  @override
  String get g06Footer => 'Товгор хавтанг дарж гулсуулна.';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return '$value хавтан, $row-р мөр, $col-р багана';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return '$value хавтан, $row-р мөр, $col-р багана, хөдөлж чадна';
  }

  @override
  String get g07Objective => 'AI-аас өмнө дөрвөн дискээ нэг эгнээнд байрлуул.';

  @override
  String get g07Rule1 => 'Баганыг дарж диск унагана.';

  @override
  String get g07Rule2 => 'Дискүүд доороосоо дээш овоорно.';

  @override
  String get g07Rule3 =>
      'Хэвтээ, босоо, диагональ чиглэлд дөрөв эгнүүлбэл ялна.';

  @override
  String get g07Rule4 => 'Эгнээгүйгээр талбай дүүрвэл тэнцэнэ.';

  @override
  String get g07Tip1 => 'Дунд багана хамгийн олон ялах эгнээнд оролцдог.';

  @override
  String get g07Tip2 => 'Нэг дор хоёр аюул үүсгэх нүүдлийг ажигла.';

  @override
  String get g07FourInRow => 'Дөрөв эгнүүллээ.';

  @override
  String get g07AiWins => 'AI яллаа';

  @override
  String get g07TryCentre => 'Дараагийн удаа дунд баганыг туршаарай.';

  @override
  String get g07YourTurn => 'Таны ээлж — багана дарж диск унагана уу.';

  @override
  String g07ColumnDrop(Object col) {
    return '$col-р багана, дарж унагана';
  }

  @override
  String g07ColumnFull(Object col) {
    return '$col-р багана, дүүрсэн';
  }

  @override
  String get g08Objective => 'Далд зургийг бүрдүүлэх нүднүүдийг буд.';

  @override
  String get g08Rule1 =>
      'Мөр, баганын хажуух тоонууд будсан нүдний бүлгүүдийг дарааллаар нь заана.';

  @override
  String get g08Rule2 =>
      '«3 1» сэжүүр гэдэг нь гурван будсан нүд, дор хаяж нэг зай, дараа нь нэг будсан нүд.';

  @override
  String get g08Rule3 => 'Нүдийг дарж будна; дахин дарж арилгана.';

  @override
  String get g08Rule4 =>
      'Хоосон гэдгийг нь мэдэж буй нүдээ загалмайн горимоор тэмдэглэ.';

  @override
  String get g08Rule5 => 'Эгнээ сэжүүртэйгээ таармагц сэжүүр бүдгэрнэ.';

  @override
  String get g08Tip1 =>
      'Хамгийн урт сэжүүрээс эхэл — тэдний байрлах боломж цөөн.';

  @override
  String get g08Tip2 => 'Оньсого бүрийг логикоор тайлна, таах шаардлагагүй.';

  @override
  String get g08ClearMarks => 'Тэмдгийг арилгах';

  @override
  String get g08Left => 'Үлдсэн';

  @override
  String get g08Complete => 'Зураг бүрдлээ!';

  @override
  String get g08NoMistakes => 'Нэг ч алдаагүй тайллаа.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Явцад $count алдаа гарсан.',
      one: 'Явцад $count алдаа гарсан.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'Будах';

  @override
  String get g08Cross => 'Загалмай';

  @override
  String get g08Filled => 'будсан';

  @override
  String get g08Crossed => 'загалмайлсан';

  @override
  String get g09Objective =>
      'Далд таван үсэгтэй үгийг зургаан оролдлогод таана.';

  @override
  String get g09Rule1 => 'Таван үсэгтэй үг бичээд «ОРУУЛ» дарж илгээнэ.';

  @override
  String get g09Rule2 =>
      'Ногоон хавтан бол үсэг зөв бөгөөд зөв байрандаа байна.';

  @override
  String get g09Rule3 =>
      'Шар хавтан бол үсэг үгэнд байгаа ч өөр байранд байна.';

  @override
  String get g09Rule4 => 'Саарал хавтан бол үсэг үгэнд огт байхгүй.';

  @override
  String get g09Rule5 => 'Үсэг бүрийн талаар мэдэх тусам гар өнгөөр будагдана.';

  @override
  String get g09Rule6 =>
      'Хэцүү горим (эхний таалтын өмнөх дөл): гарсан бүх сэжүүрийг ашиглах ёстой — ногоон үсэг байрандаа үлдэж, шар үсэг заавал орно.';

  @override
  String get g09Tip1 => 'Эгшиг болон түгээмэл гийгүүлэгчээр баялаг үгээр эхэл.';

  @override
  String get g09Tip2 =>
      'Давтагдсан үсэг хариултад байгаа тоогоор л тэмдэглэгдэнэ.';

  @override
  String get g09HardOn => 'Хэцүү горим: сэжүүрийг заавал ашиглана';

  @override
  String get g09HardOff => 'Хэцүү горим унтарсан';

  @override
  String get g09TooShort => 'Үсэг дутуу байна';

  @override
  String get g09NotAWord => 'Үгийн санд алга';

  @override
  String get g09RoundOver => 'Үе дууссан';

  @override
  String get g09UseHints => 'Сэжүүрийг ашигла';

  @override
  String g09MustPlace(Object position, Object letter) {
    return '$position-р үсэг $letter байх ёстой.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'Таалтад $letter үсэг орсон байх ёстой.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count оролдлогоор тайллаа',
      one: '$count оролдлогоор тайллаа',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'Цуврал: $count';
  }

  @override
  String get g09NextWord => 'Дараагийн үг';

  @override
  String g09WordWas(Object word) {
    return 'Үг нь: $word';
  }

  @override
  String get g09StreakReset => 'Цуврал тань тэглэгдлээ.';

  @override
  String get g09TryAnother => 'Өөр үг оролдох';

  @override
  String get g09HardModeOnTooltip => 'Хэцүү горим асаалттай';

  @override
  String get g09HardModeTooltip => 'Хэцүү горим (эхний таалтын өмнө)';

  @override
  String get g09Tries => 'Оролдлого';

  @override
  String get g09Correct => 'зөв';

  @override
  String get g09WrongPlace => 'буруу байранд';

  @override
  String get g09NotInWord => 'үгэнд байхгүй';

  @override
  String get g09NotSubmitted => 'илгээгээгүй';

  @override
  String get g09Enter => 'ОРУУЛ';

  @override
  String get g10Objective => 'Бүх гэрлийг унтраа.';

  @override
  String get g10Rule1 =>
      'Гэрэл дарахад тэр болон зэргэлдээх дөрвөн гэрэл асаж унтарна.';

  @override
  String get g10Rule2 => 'Диагоналийн хөршүүдэд нөлөөлөхгүй.';

  @override
  String get g10Rule3 => 'Нэг гэрлийг хоёр дарвал буцаад хэвэндээ орно.';

  @override
  String get g10Rule4 => 'Тараасан оньсого бүрийг тайлах боломжтой.';

  @override
  String get g10Tip1 =>
      'Дээрээс доош яв: дээд мөрийг унтраагаад доорх мөрийг нь ашигла.';

  @override
  String get g10Tip2 =>
      'Дараалал хамаагүй — зөвхөн аль гэрлийг хэдэн удаа дарах нь чухал.';

  @override
  String get g10Lit => 'Асаалттай';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нүүдлээр бүх гэрлийг унтраалаа',
      one: '$count нүүдлээр бүх гэрлийг унтраалаа',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'Гэрлийг дарвал тэр болон хөршүүд нь асаж унтарна.';

  @override
  String get g10On => 'асаалттай';

  @override
  String get g10Off => 'унтарсан';

  @override
  String get commonColorBlue => 'Хөх';

  @override
  String get commonColorYellow => 'Шар';

  @override
  String get commonColorGreen => 'Ногоон';

  @override
  String get commonColorRed => 'Улаан';

  @override
  String get commonColorPurple => 'Нил ягаан';

  @override
  String get commonColorCyan => 'Цэнхэр';

  @override
  String get commonColorPink => 'Ягаан';

  @override
  String get commonColorOrange => 'Улбар шар';

  @override
  String get commonColorLime => 'Цайвар ногоон';

  @override
  String get commonColorNavy => 'Хар хөх';

  @override
  String get commonNormal => 'Энгийн';

  @override
  String get commonUndo => 'Буцаах';

  @override
  String get commonRestart => 'Дахин эхлэх';

  @override
  String get commonNewPuzzle => 'Шинэ оньсого';

  @override
  String get commonNextPuzzle => 'Дараагийн оньсого';

  @override
  String get commonNextLevel => 'Дараагийн түвшин';

  @override
  String get commonPlayAgain => 'Дахин тоглох';

  @override
  String get commonChooseLevel => 'Түвшин сонгох';

  @override
  String get commonPairs => 'Хос';

  @override
  String get commonFound => 'Олсон';

  @override
  String get commonWins => 'Ялалт';

  @override
  String commonBestTime(Object time) {
    return 'Шилдэг хугацаа: $time';
  }

  @override
  String get commonOutOfMoves => 'Нүүдэл дууслаа';

  @override
  String get commonDirUp => 'дээш';

  @override
  String get commonDirDown => 'доош';

  @override
  String get commonDirLeft => 'зүүн';

  @override
  String get commonDirRight => 'баруун';

  @override
  String get g11Objective => 'Далд дөрвөн өнгөт кодыг арван таалтад тайл.';

  @override
  String get g11Rule1 => 'Нүхийг дарж сонгоод, өнгө дарж тавина.';

  @override
  String get g11Rule2 => 'Дөрвөн нүх бүгд дүүрмэгц илгээнэ.';

  @override
  String get g11Rule3 =>
      'Дүүрэн хадаас бол нэг өнгө зөв бөгөөд зөв байранд байна.';

  @override
  String get g11Rule4 =>
      'Хөндий хадаас бол нэг өнгө зөв ч буруу байранд байна.';

  @override
  String get g11Rule5 => 'Хадаасны байрлал аль нүхийг заахыг хэлдэггүй.';

  @override
  String get g11Tip1 =>
      'Эхлээд ямар өнгөнүүд байгааг шалгаад, дараа нь байрлуул.';

  @override
  String get g11Tip2 =>
      'Зөвлөгөө нь мэдэж буй бүхэнтэй тань нийцэх таалтыг бөглөнө.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · $colors өнгө';
  }

  @override
  String get g11SuggestGuess => 'Таалт санал болгох';

  @override
  String get g11Tries => 'Оролдлого';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count таалтаар тайллаа',
      one: '$count таалтаар тайллаа',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'Таалт дууслаа';

  @override
  String g11CodeWas(Object code) {
    return 'Код нь: $code.';
  }

  @override
  String get g11EmptySlot => 'Хоосон нүх';

  @override
  String get g11FilledSlot => 'Дүүрсэн нүх';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return '$exact яг таарсан, $misplaced байр буруу';
  }

  @override
  String get g11Submit => 'Таалтаа илгээх';

  @override
  String get g12Objective =>
      'Нүүдэл дуусахаас өмнө бүх талбайг нэг өнгөөр дүүргэ.';

  @override
  String get g12Rule1 => 'Таны муж зүүн дээд булангаас эхэлнэ.';

  @override
  String get g12Rule2 => 'Өнгө сонгож бүх мужаа дахин буд.';

  @override
  String get g12Rule3 => 'Тэр өнгийн зэргэлдээ нүднүүд таны мужид нэгдэнэ.';

  @override
  String get g12Rule4 =>
      'Нүднүүд зөвхөн дээш, доош, зүүн, баруунаар холбогдоно — диагоналиар биш.';

  @override
  String get g12Tip1 => 'Өнгөний дээж бүр хэдэн нүд хожихыг харуулна.';

  @override
  String get g12Tip2 =>
      'Одоо хамгийн их хожих нь урт хугацаанд үргэлж сайн байдаггүй.';

  @override
  String get g12PlayBestMove => 'Шилдэг нүүдэл хийх';

  @override
  String get g12Claimed => 'Эзэлсэн';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нүүдлээр дүүргэлээ',
      one: '$count нүүдлээр дүүргэлээ',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return '$count нүүдэл үлдсэн.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return '$percent% эзэлсэн.';
  }

  @override
  String get g12CurrentColour => 'Одоогийн өнгө';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нүд нэмнэ',
      one: '$count нүд нэмнэ',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective =>
      'Ижил цэгийн хос бүрийг холбож, бүх нүдийг дүүргэ.';

  @override
  String get g13Rule1 => 'Нэг цэгээс хос цэг рүү чирж хоолой татна.';

  @override
  String get g13Rule2 =>
      'Хоолойнууд огтлолцож болохгүй — өөр хоолой дээгүүр татвал тэр нь тасарна.';

  @override
  String get g13Rule3 => 'Хоолойг буцаан чирж хэсгийг нь буцаана.';

  @override
  String get g13Rule4 => 'Бүх нүд дүүрсэн үед л оньсого тайлагдана.';

  @override
  String get g13Tip1 => 'Булан, ирмэгийн цэгүүдээс эхэл — тэдэнд зам цөөн.';

  @override
  String get g13Tip2 =>
      'Нүдэнд зөвхөн нэг өнгө хүрч чадвал тэр өнгө заавал дайрна.';

  @override
  String get g13ClearAll => 'Бүх хоолойг арилгах';

  @override
  String get g13Filled => 'Дүүрсэн';

  @override
  String get g13Won => 'Бүх хоолой холбогдлоо';

  @override
  String g13WonDetail(Object count) {
    return 'Талбай $count өнгөөр дүүрлээ.';
  }

  @override
  String get g13Hint => 'Цэгээс хос цэг рүү нь чирнэ.';

  @override
  String get g14Objective => 'Хайрцаг бүрийг тэмдэглэсэн байранд түлх.';

  @override
  String get g14Rule1 => 'Шудрах эсвэл сумтай товчоор алхана.';

  @override
  String get g14Rule2 => 'Хайрцаг руу алхвал нэг нүд түлхэнэ.';

  @override
  String get g14Rule3 =>
      'Зөвхөн түлхэнэ — татахгүй — бас нэг удаад нэг хайрцаг.';

  @override
  String get g14Rule4 =>
      'Зэргэлдээ хоёр талдаа ханатай хайрцгийг дахиж хөдөлгөх боломжгүй.';

  @override
  String get g14Tip1 =>
      'Буланд түлхсэн хайрцаг гацна; тоглоом танд анхааруулна.';

  @override
  String get g14Tip2 =>
      'Буцаахаас бүү айгаарай — урьдчилан төлөвлөх нь таахаас дээр.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нүүдлээр түвшнийг давлаа',
      one: '$count нүүдлээр түвшнийг давлаа',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count түлхэлт.',
      one: '$count түлхэлт.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'Хайрцаг буланд гацсан';

  @override
  String get g14StuckDetail => 'Буцаах эсвэл түвшнийг дахин эхлэх.';

  @override
  String get g14Boxes => 'Хайрцаг';

  @override
  String get g14Done => 'Болсон';

  @override
  String get g14Wall => 'хана';

  @override
  String get g14You => 'та';

  @override
  String get g14YouOnGoal => 'та, байран дээр';

  @override
  String get g14Box => 'хайрцаг';

  @override
  String get g14BoxOnGoal => 'хайрцаг, байрандаа';

  @override
  String get g14Goal => 'байр';

  @override
  String get g14Floor => 'шал';

  @override
  String get g14LevelFirstSteps => 'Эхний алхам';

  @override
  String get g14LevelTwoBoxes => 'Хоёр хайрцаг';

  @override
  String get g14LevelCornerStore => 'Булангийн дэлгүүр';

  @override
  String get g14LevelSideBySide => 'Зэрэгцэн';

  @override
  String get g14LevelCorridor => 'Коридор';

  @override
  String get g14LevelCrossing => 'Уулзвар';

  @override
  String get g14LevelThreeInARow => 'Гурав эгнээ';

  @override
  String get g14LevelAroundTheBlock => 'Хорооллыг тойрч';

  @override
  String get g14LevelPantry => 'Агуулах өрөө';

  @override
  String get g14LevelZigZag => 'Зигзаг';

  @override
  String get g14LevelFourCorners => 'Дөрвөн булан';

  @override
  String get g14LevelWarehouse => 'Агуулах';

  @override
  String get g15Objective =>
      'Бүх хавтан эх үүсвэртэй холбогдохоор хоолойг эргүүл.';

  @override
  String get g15Rule1 =>
      'Хавтанг дарж цагийн зүүний дагуу дөрөвний нэг эргүүлнэ.';

  @override
  String get g15Rule2 => 'Ус зүүн дээд булангаас урсана.';

  @override
  String get g15Rule3 => 'Устай хоолой тод, хуурай нь бүдэг харагдана.';

  @override
  String get g15Rule4 =>
      'Бүх хавтан усаар хангагдаж, нээлттэй хоолой үлдэхгүй бол тайлагдана.';

  @override
  String get g15Tip1 =>
      'Эх үүсвэрээс гадагш ажилла — устай болсон хавтан шийдэгдсэн.';

  @override
  String get g15Tip2 => 'Булан, ирмэгийн хавтанд зөв чиглэл цөөн.';

  @override
  String get g15FixTile => 'Нэг хавтанг засах';

  @override
  String get g15Turns => 'Эргэлт';

  @override
  String get g15Fed => 'Устай';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count эргэлтээр сүлжээг бүрдүүллээ',
      one: '$count эргэлтээр сүлжээг бүрдүүллээ',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'Хавтанг дарж эргүүлнэ.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'нээлттэй: $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'эх үүсвэр, нээлттэй: $sides, $state';
  }

  @override
  String get g15Flowing => 'урсаж буй';

  @override
  String get g15Dry => 'хуурай';

  @override
  String get g16Objective => 'Өнгөний дарааллыг давт. Үе бүрд нэгээр уртасна.';

  @override
  String get g16Rule1 => 'Товчнууд дарааллаараа асахыг ажигла.';

  @override
  String get g16Rule2 => 'Ижил дарааллаар эргүүлэн дар.';

  @override
  String get g16Rule3 => 'Нэг буруу товч тоглолтыг дуусгана.';

  @override
  String get g16Rule4 => 'Таван үе тутамд дараалал хурдасна.';

  @override
  String get g16Tip1 =>
      'Өнгөнүүдийг дуудаж хэл — харснаас сонссон нь санахад амар.';

  @override
  String get g16Tip2 => 'Урт дарааллыг жагсаалт биш, хос хосоор нь цээжил.';

  @override
  String get g16PressStart => '«Эхлэх»-ийг дарна уу';

  @override
  String get g16Watch => 'Дарааллыг ажигла…';

  @override
  String g16YourTurn(Object count) {
    return 'Таны ээлж — $count үлдлээ';
  }

  @override
  String g16Reached(Object level) {
    return 'Та $level-р түвшинд хүрлээ';
  }

  @override
  String g16Lit(Object color) {
    return '$color, ассан';
  }

  @override
  String get g17Objective => 'Аль болох цөөн нүүдлээр бүх ижил хосыг ол.';

  @override
  String get g17Rule1 => 'Хөзрийг дарж нүүрээр нь эргүүл.';

  @override
  String get g17Rule2 => 'Хоёр хөзөр эргүүл: таарвал нээлттэй үлдэнэ.';

  @override
  String get g17Rule3 => 'Таарахгүй бол хоёулаа буцаж эргэнэ.';

  @override
  String get g17Rule4 => 'Нэг нүүдэл гэдэг нь нэг хос хөзөр эргүүлэх.';

  @override
  String get g17Tip1 =>
      'Нэг буланг эхэлж ажилла — байрлалыг дүрсээс амархан санана.';

  @override
  String get g17Tip2 =>
      'Шинэ хөзөр эргүүлэхдээ юу болох, хаана байгааг нь нэрлэ.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нүүдлээр бүх хосыг оллоо · $time',
      one: '$count нүүдлээр бүх хосыг оллоо · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'Дахин тараах';

  @override
  String get g17Hint => 'Хоёр хөзөр дарж хос ол.';

  @override
  String get g17Matched => 'таарсан';

  @override
  String get g17FaceUp => 'дээш харсан';

  @override
  String get g17FaceDown => 'доош харсан';

  @override
  String g17Card(Object number, Object state) {
    return '$number-р хөзөр, $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return '$number-р хөзөр, $state, дүрс $symbol';
  }

  @override
  String get g18Objective =>
      'Компьютер таны хөлгүүдийг живүүлэхээс өмнө дайсны таван хөлгийг живүүл.';

  @override
  String get g18Rule1 => 'Дайсны талбайн нүдийг дарж буудна.';

  @override
  String get g18Rule2 => 'Улаан нүд бол оносон, цайвар цэг бол алдсан.';

  @override
  String get g18Rule3 => 'Хөлгүүд 5, 4, 3, 3, 2 нүдний урттай.';

  @override
  String get g18Rule4 =>
      'Таны буудалт бүрийн дараа компьютер хариу буудна. Онох чадварыг нь цэснээс сонго: «Амар» санамсаргүй, «Энгийн» оносон газрын орчмыг шалгана, «Хэцүү» таны хөлөг байж болох газрыг онилно.';

  @override
  String get g18Tip1 =>
      'Диагоналийн тороор шалга — ямар ч хөлөг нуугдаж чадахгүй.';

  @override
  String get g18Tip2 => 'Онож чадвал мөр, баганын дагуу үлдсэнийг нь хай.';

  @override
  String get g18FirstShot => 'Эхний буудалтаа хий.';

  @override
  String get g18YouSank => 'Та дайсны хөлөг живүүллээ!';

  @override
  String get g18Hit => 'Шууд оносон!';

  @override
  String get g18Miss => 'Алдлаа.';

  @override
  String g18TheySank(Object event) {
    return '$event Тэд таны нэг хөлгийг живүүллээ.';
  }

  @override
  String get g18Opponent => 'Өрсөлдөгч';

  @override
  String get g18AiEasy => 'Амар — санамсаргүй';

  @override
  String get g18AiNormal => 'Энгийн — оносны дараа хайна';

  @override
  String get g18AiHard => 'Хэцүү — хөлөг багтах газрыг онилно';

  @override
  String get g18Shots => 'Буудалт';

  @override
  String get g18Enemy => 'Дайсан';

  @override
  String get g18Yours => 'Таных';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Дайсны флотыг $count буудалтаар устгалаа',
      one: 'Дайсны флотыг $count буудалтаар устгалаа',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'Таны флот живлээ';

  @override
  String get g18NewBattle => 'Шинэ тулаан';

  @override
  String get g18EnemyWaters => 'Дайсны ус';

  @override
  String get g18TapToFire => 'Дарж буудна';

  @override
  String get g18YourFleet => 'Таны флот';

  @override
  String get g18IncomingFire => 'Дайсны гал';

  @override
  String get g18HitCell => 'оносон';

  @override
  String g18HitSunk(Object ship) {
    return 'оносон, $ship живсэн';
  }

  @override
  String get g18MissCell => 'алдсан';

  @override
  String get g18Unknown => 'тодорхойгүй';

  @override
  String get g18Carrier => 'Онгоц тээгч';

  @override
  String get g18Battleship => 'Байлдааны хөлөг';

  @override
  String get g18Cruiser => 'Крейсер';

  @override
  String get g18Submarine => 'Шумбагч онгоц';

  @override
  String get g18Destroyer => 'Эсминец';

  @override
  String get g19Objective => 'Далд үгийг нэг нэг үсгээр таа.';

  @override
  String get g19Rule1 => 'Үсгийг дарж таана.';

  @override
  String get g19Rule2 => 'Зөв үсэг байгаа бүх газартаа нээгдэнэ.';

  @override
  String get g19Rule3 => 'Буруу үсэг бүр дүрсний нэг хэсгийг зурна.';

  @override
  String get g19Rule4 => 'Зургаан буруу таалтаар үе алдана.';

  @override
  String get g19Tip1 => 'Эгшгээс эхэл — үг бүрд дор хаяж нэг эгшиг бий.';

  @override
  String get g19Tip2 =>
      'Ангилал нь жинхэнэ сэжүүр; хайх хүрээг нарийсгахад ашигла.';

  @override
  String get g19WordLength => 'Үгийн урт';

  @override
  String get g19AnyLength => 'Ямар ч урт';

  @override
  String get g19Easy => 'Амар — 8 ба түүнээс олон үсэг';

  @override
  String get g19Medium => 'Дунд — 7 үсэг';

  @override
  String get g19Hard => 'Хэцүү — 6 ба түүнээс цөөн үсэг';

  @override
  String get g19Lives => 'Амь';

  @override
  String g19YouGot(Object word) {
    return '«$word» үгийг таалаа';
  }

  @override
  String g19WordWas(Object word) {
    return 'Үг нь «$word» байлаа';
  }

  @override
  String get g19NextWord => 'Дараагийн үг';

  @override
  String g19WordLabel(Object letters) {
    return 'Үг: $letters';
  }

  @override
  String get g19Blank => 'хоосон';

  @override
  String get g19NotTried => 'туршаагүй';

  @override
  String get g19Correct => 'зөв';

  @override
  String get g19Wrong => 'буруу';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return 'Буруу таалт: $count/$max';
  }

  @override
  String get g19TopicAnimals => 'Амьтад';

  @override
  String get g19TopicFood => 'Хоол ба ундаа';

  @override
  String get g19TopicPlaces => 'Газар';

  @override
  String get g19TopicScience => 'Шинжлэх ухаан';

  @override
  String get g19TopicSport => 'Спорт ба тоглоом';

  @override
  String get g19TopicArt => 'Хөгжим ба урлаг';

  @override
  String get g19TopicEveryday => 'Өдөр тутам';

  @override
  String get g20Objective => 'Үсгэн торон дахь бүх далд үгийг ол.';

  @override
  String get g20Rule1 =>
      'Үгс бүх чиглэлд, урвуу болон диагоналиар ч байрлана — харин «Амар»-т зөвхөн зүүнээс баруун эсвэл доош.';

  @override
  String get g20Rule2 =>
      'Цэснээс «Амар» (10×10), «Энгийн» (12×12) эсвэл «Хэцүү» (14×14) сонго.';

  @override
  String get g20Rule3 => 'Эхний үсгээс сүүлийн үсэг хүртэл чирж үгийг авна.';

  @override
  String get g20Rule4 => 'Олсон үгс тодорч, жагсаалтаас зурагдана.';

  @override
  String get g20Rule5 => 'Бүх үг олдвол оньсого дуусна.';

  @override
  String get g20Tip1 => 'Эхлээд ховор үсгийг хай — хүрээг хурдан нарийсгана.';

  @override
  String get g20Tip2 =>
      'Диагоналиудыг шалга; тэднийг хамгийн амархан алгасдаг.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size, $count үг';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size, $count үг, зөвхөн урагш';
  }

  @override
  String g20Won(Object time) {
    return 'Бүх үгийг $time-д оллоо';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, олдсон';
  }

  @override
  String get commonConflict => 'зөрчил';

  @override
  String commonDigit(Object digit) {
    return '$digit цифр';
  }

  @override
  String get commonNewBoard => 'Шинэ талбай';

  @override
  String get commonNeeded => 'Хэрэгтэй';

  @override
  String get commonFilled => 'Дүүрсэн';

  @override
  String get commonUndecided => 'шийдээгүй';

  @override
  String get commonCrossed => 'зурсан';

  @override
  String get commonTarget => 'Зорилт';

  @override
  String get g22Objective =>
      'Хавтангуудыг 1-ээс 8 хүртэл дараалуулж, хоосон зайг хамгийн сүүлд үлдээ.';

  @override
  String get g22Rule1 => 'Хоосон зайны хажуух хавтанг дарж гулсуул.';

  @override
  String get g22Rule2 =>
      'Мөр, баганад цааш байгаа хавтангууд бүлгээрээ гулсана.';

  @override
  String get g22Rule3 => 'Тараалт бүрийг тайлах боломжтой.';

  @override
  String get g22Tip1 =>
      'Эхлээд дээд мөр, дараа нь зүүн багана — үлдсэн нь 2×2 оньсого.';

  @override
  String get g22Tip2 =>
      'Зорилт нь эхний байрлалаас хийх хамгийн цөөн нүүдлийг харуулна.';

  @override
  String get g22Perfect => 'Төгс — хамгийн цөөн нүүдлээр тайллаа';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нүүдлээр тайллаа (хамгийн сайн нь $best)',
      one: '$count нүүдлээр тайллаа (хамгийн сайн нь $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'Хоосон зайны дэргэдэх хавтанг дарна.';

  @override
  String get g22Gap => 'Хоосон зай';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return '$value хавтан, $row-р мөр, $col-р багана';
  }

  @override
  String get g22InPlace => 'байрандаа';

  @override
  String get g22CanMove => 'хөдөлж чадна';

  @override
  String get g23Objective =>
      'Эгнээ бүрийн нийлбэр сэжүүртэйгээ тэнцэхээр цагаан нүд бүрийг 1–9 цифрээр бөглө.';

  @override
  String get g23Rule1 =>
      'Диагоналийн дээрх сэжүүр баруун талын эгнээний нийлбэр.';

  @override
  String get g23Rule2 => 'Диагоналийн доорх сэжүүр доорх эгнээний нийлбэр.';

  @override
  String get g23Rule3 => 'Нэг эгнээнд цифр давтагдаж болохгүй.';

  @override
  String get g23Rule4 => 'Нүдийг дараад, цифр дарж тавина.';

  @override
  String get g23Tip1 =>
      'Хэт их, бага нийлбэртэй богино эгнээ бол түлхүүр: хоёр нүдэнд 3 гэвэл зөвхөн 1, 2.';

  @override
  String get g23Tip2 =>
      'Хоёр эгнээнд харьяалагдах нүд хоёр талаас хязгаарлагдана — тэндээс эхэл.';

  @override
  String get g23Reveal => 'Хариуг нээх';

  @override
  String get g23Boards => 'Талбай';

  @override
  String get g23Won => 'Бүх эгнээ таарлаа';

  @override
  String get g23Block => 'Хаалт';

  @override
  String g23Clue(Object parts) {
    return 'Сэжүүр: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'босоо $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'хэвтээ $sum';
  }

  @override
  String get g24Objective => 'Мөр, багана бүрд тоо давтагдахгүйгээр нүд буд.';

  @override
  String get g24Rule1 =>
      'Нэг дарж будна, дахиж дарж дугуйлна, дахиж дарж арилгана.';

  @override
  String get g24Rule2 => 'Будсан хоёр нүд ирмэгээрээ зэргэлдэж болохгүй.';

  @override
  String get g24Rule3 =>
      'Будаагүй бүх нүд нэг хэсэг болж холбоотой байх ёстой.';

  @override
  String get g24Rule4 => 'Зөвхөн давтагдсан тоог л будах нь утгатай.';

  @override
  String get g24Tip1 =>
      'Нэг эгнээнд ижил тоо гурав дараалбал дундах нь үлдэнэ.';

  @override
  String get g24Tip2 =>
      'Дугуйлах нь өөртөө тэмдэглэл — заавал үлдэх нь батлагдсан нүдэнд ашигла.';

  @override
  String get g24Repeats => 'Мөр эсвэл баганад тоо давтагдсан хэвээр.';

  @override
  String get g24Touching => 'Будсан хоёр нүд зэргэлдэж байна.';

  @override
  String get g24NotRepeat => 'Будсан нүд давтагдаагүй тоо байлаа.';

  @override
  String get g24Split => 'Будаагүй нүднүүд тусдаа хэсгүүдэд хуваагдсан.';

  @override
  String get g24ShadeOne => 'Нэг нүд будах';

  @override
  String get g24Shaded => 'Будсан';

  @override
  String get g24Won => 'Бүх мөр, багана цэвэр болсон';

  @override
  String get g24Hint => 'Нүдийг дарж будна.';

  @override
  String get commonShaded => 'будсан';

  @override
  String get g24CircledState => 'дугуйлсан';

  @override
  String get g25Objective =>
      'Тоо бүр тэр хэмжээтэй арал дээр, үлдсэн нь нэг холбоотой далай байхаар торыг буд.';

  @override
  String get g25Rule1 => 'Нүдийг дарж сольно: хоосон → далай → арал → хоосон.';

  @override
  String get g25Rule2 => 'Арал бүр яг нэг тоотой бөгөөд тэр нь арлын хэмжээ.';

  @override
  String get g25Rule3 => 'Арлууд хажуу талаараа хэзээ ч зэргэлдэхгүй.';

  @override
  String get g25Rule4 => 'Далай нэг бүхэл бөгөөд 2×2 блокгүй.';

  @override
  String get g25Tip1 =>
      'Хоёр тооны хоорондох нүд заавал далай — хоёуланд нь харьяалагдаж чадахгүй.';

  @override
  String get g25Tip2 => '1-үүдээс эхэл: 1-ийн бүх хөрш далай.';

  @override
  String get g25Pool => '2×2 блок бүхэлдээ далай болсон.';

  @override
  String get g25SeaSplit => 'Далай тусдаа хэсгүүдэд хуваагдсан.';

  @override
  String get g25BadIsland => 'Арлын хэмжээ буруу байна.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нүд шийдэгдээгүй.',
      one: '$count нүд шийдэгдээгүй.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'Нэг нүд будах';

  @override
  String get g25Sea => 'Ус';

  @override
  String get g25Left => 'Үлдсэн';

  @override
  String get g25Won => 'Бүх арлын хэмжээ зөв';

  @override
  String g25IslandOf(Object size) {
    return '$size хэмжээтэй арал';
  }

  @override
  String get g25SeaState => 'ус';

  @override
  String get g25IslandState => 'арал';

  @override
  String get g26Objective => 'Цэгүүдийн дагуу нэг битүү гогцоо зур.';

  @override
  String get g26Rule1 =>
      'Хоёр цэгийн хооронд дарж сольно: хоосон → шугам → загалмай → хоосон.';

  @override
  String get g26Rule2 =>
      'Тоо нь гогцоо тэр нүдний дөрвөн талаас хэдийг ашиглахыг заана.';

  @override
  String get g26Rule3 => 'Гогцоо хэзээ ч салаалахгүй, өөрийгөө огтлохгүй.';

  @override
  String get g26Rule4 => 'Бүх шугам олон биш, нэг гогцоо үүсгэнэ.';

  @override
  String get g26Tip1 =>
      '0 гэдэг нь талуудаас нэг ч ашиглахгүй — дөрвийг нь шууд загалмайл.';

  @override
  String get g26Tip2 =>
      'Загалмай шугамтай адил хэрэгтэй: талыг хасах нь бусдыг нарийсгана.';

  @override
  String get g26Start => 'Хоёр цэгийн хооронд дарж шугам зур.';

  @override
  String get g26Branch => 'Нэг цэг хоёроос олон шугамтай.';

  @override
  String get g26WrongClue => 'Тоо талуудтайгаа таарахгүй байна.';

  @override
  String get g26LooseEnd => 'Шугамын үзүүр задгай байна.';

  @override
  String get g26TwoLoops => 'Нэгээс олон гогцоо байна.';

  @override
  String get g26DrawOne => 'Нэг шугам зурах';

  @override
  String get g26Lines => 'Шугам';

  @override
  String get g26Won => 'Төгс нэг гогцоо';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return '$row-р мөр, $col-р багананаас хэвтээ тал, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return '$row-р мөр, $col-р багананаас босоо тал, $state';
  }

  @override
  String get commonBlank => 'хоосон';

  @override
  String get g26Line => 'зураас';

  @override
  String get g27Objective =>
      'Чийдэнгүүд бие биеэ гэрэлтүүлэхгүйгээр бүх цагаан нүдийг гэрэлтүүл.';

  @override
  String get g27Rule1 =>
      'Цагаан нүдийг дарж сольно: хоосон → чийдэн → загалмай → хоосон.';

  @override
  String get g27Rule2 =>
      'Чийдэн өөрийн нүдээ гэрэлтүүлж, хана зогсоох хүртэл мөр, баганаар тусна.';

  @override
  String get g27Rule3 => 'Чийдэн өөр чийдэн дээр тусаж болохгүй.';

  @override
  String get g27Rule4 => 'Тоотой хана яг тийм тооны чийдэнтэй зэргэлдэнэ.';

  @override
  String get g27Tip1 => '0 нь хажуугийн дөрвөн нүдийг хасна — шууд загалмайл.';

  @override
  String get g27Tip2 =>
      '4 бол дөрвийг бүгдийг дүүргэнэ; буланд байгаа 3 бараг адил албадна.';

  @override
  String get g27SeeEachOther => 'Хоёр чийдэн бие бие дээрээ тусаж байна.';

  @override
  String get g27WrongClue => 'Тоотой хананы чийдэнгийн тоо буруу.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нүд харанхуй хэвээр.',
      one: '$count нүд харанхуй хэвээр.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'Нэг чийдэн тавих';

  @override
  String get g27Bulbs => 'Чийдэн';

  @override
  String get g27DarkPill => 'Харанхуй';

  @override
  String get g27Won => 'Бүх нүд гэрэлтлээ';

  @override
  String get commonWall => 'хана';

  @override
  String g27WallNeeding(Object count) {
    return '$count чийдэн хэрэгтэй хана';
  }

  @override
  String get g27Lit => 'гэрэлтэй';

  @override
  String get g27DarkState => 'харанхуй';

  @override
  String get g27Bulb => 'чийдэн';

  @override
  String get g28Objective =>
      'Мөр, баганын тоонд таарахаар мод бүрийн хажууд нэг майхан бос.';

  @override
  String get g28Rule1 => 'Нүдийг дарж сольно: хоосон → майхан → өвс → хоосон.';

  @override
  String get g28Rule2 =>
      'Майхан бүр яг дээр, доор, зүүн, баруунд нь байгаа нэг модтой хосолно.';

  @override
  String get g28Rule3 => 'Хоёр майхан буланд нь ч хүрч болохгүй.';

  @override
  String get g28Rule4 =>
      'Тоонууд тухайн мөр, баганад хэдэн майхан байхыг заана.';

  @override
  String get g28Tip1 => '0 гэсэн мөр, баганыг шууд өвсөөр дүүргэж болно.';

  @override
  String get g28Tip2 => 'Чөлөөт хөрш ганцтай мод тэнд майхан шаардана.';

  @override
  String get g28Touching => 'Хоёр майхан хүрэлцэж байна.';

  @override
  String get g28NoPairing => 'Майхнууд модтой хосолсонгүй.';

  @override
  String get g28WrongCount => 'Мөр эсвэл баганын тоо таарахгүй байна.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Дахиад $count майхан босгоно.',
      one: 'Дахиад $count майхан босгоно.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'Нэг майхан босгох';

  @override
  String get g28Tents => 'Майхан';

  @override
  String get g28Trees => 'Мод';

  @override
  String get g28Won => 'Мод бүр майхантай боллоо';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$column-р баганад $count майхан хэрэгтэй',
      one: '$column-р баганад $count майхан хэрэгтэй',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$row-р мөрөнд $count майхан хэрэгтэй',
      one: '$row-р мөрөнд $count майхан хэрэгтэй',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'мод';

  @override
  String get g28Tent => 'майхан';

  @override
  String get g28Grass => 'өвс';

  @override
  String get g29Objective =>
      'Мөр, багана бүр сэжүүртэйгээ таарахаар нүднүүдийг дүүргэ.';

  @override
  String get g29Rule1 =>
      'Нүдийг дарж сольно: тодорхойгүй → дүүрсэн → зорсон → тодорхойгүй.';

  @override
  String get g29Rule2 =>
      'Сэжүүр тухайн эгнээн дэх дүүрсэн бүлгүүдийн уртыг дарааллаар нь жагсаана.';

  @override
  String get g29Rule3 => 'Бүлгүүд дор хаяж нэг зорсон нүдээр тусгаарлагдана.';

  @override
  String get g29Rule4 => 'Бүх мөр, багана зөв уншигдвал дүрс олдоно.';

  @override
  String get g29Tip1 =>
      'Эгнээний урттай тэнцүү сэжүүр эгнээг бүтнээр дүүргэнэ.';

  @override
  String get g29Tip2 =>
      'Нүдийг зорох нь дүүргэхтэй адил хэрэгтэй — бүлгүүдийг хуваана.';

  @override
  String get g29SettleOne => 'Нэг нүд шийдэх';

  @override
  String get g29Lines => 'Эгнээ';

  @override
  String get g29Won => 'Дүрс зөв уншигдлаа';

  @override
  String get g29NewShape => 'Шинэ дүрс';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count эгнээ тааруулах үлдсэн.',
      one: '$count эгнээ тааруулах үлдсэн.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return '$column-р баганын сэжүүр $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return '$row-р мөрийн сэжүүр $runs';
  }

  @override
  String get g29Zero => 'тэг';

  @override
  String get g29FilledState => 'дүүрсэн';

  @override
  String get g29Carved => 'зорсон';

  @override
  String get g30Objective =>
      'Мөр, багана бүрд цифр нэг удаа орж, хэсэг бүр зорилтдоо хүрэхээр торыг бөглө.';

  @override
  String get g30Rule1 => 'Нүдийг дараад, цифр дарж тавина.';

  @override
  String get g30Rule2 =>
      'Хэсэг бол тод хүрээтэй бүлэг; шошго нь зорилт тоо болон үйлдлийг заана.';

  @override
  String get g30Rule3 => 'Хасах, хуваах үйлдэл аль ч дарааллаар болно.';

  @override
  String get g30Rule4 => 'Зөвхөн тоотой хэсэг тэр цифрийг л агуулна.';

  @override
  String get g30Tip1 => 'Ганц нүдтэй хэсэг үнэгүй — эхлээд бөглө.';

  @override
  String get g30Tip2 =>
      'Их үржвэртэй хоёр нүдтэй хэсэг ихэвчлэн цөөн хувилбартай.';

  @override
  String get g30FillOne => 'Нэг нүд бөглөх';

  @override
  String get g30Cages => 'Хэсэг';

  @override
  String get g30Won => 'Бүх хэсэг таарлаа';

  @override
  String g30Holds(Object target) {
    return 'Энэ нүдэнд $target байна.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'Энэ хэсэг $count нүднээс $target гаргана.';
  }

  @override
  String g30CageAnchor(Object label) {
    return '$label хэсэг';
  }

  @override
  String get commonCpu => 'CPU';

  @override
  String get commonComputerWins => 'Компьютер яллаа.';

  @override
  String get commonComputerThinking => 'Компьютер бодож байна…';

  @override
  String get commonDraw => 'Тэнцлээ.';

  @override
  String get commonYourTurnBlack => 'Таны ээлж — та хар талд.';

  @override
  String get commonWinningLine => 'ялсан шугам';

  @override
  String get commonSelected => 'сонгосон';

  @override
  String get commonCanMoveHere => 'энд нүүж болно';

  @override
  String get commonPuzzle => 'Оньсого';

  @override
  String get g31Objective =>
      'Нийлбэр зөв гарахаар үсэг бүр аль цифр болохыг ол.';

  @override
  String get g31Rule1 => 'Үсгийг дараад, цифр дарж оноо.';

  @override
  String get g31Rule2 => 'Үсэг бүр өөр цифр авна.';

  @override
  String get g31Rule3 => 'Ямар ч үг тэгээр эхлэхгүй.';

  @override
  String get g31Rule4 => 'Нэмэлт зөв болмогц оньсого дуусна.';

  @override
  String get g31Tip1 => 'Урт хариултын эхний үсэг бараг үргэлж 1.';

  @override
  String get g31Tip2 =>
      'Эхлээд хамгийн баруун баганыг бод — тэнд шилжсэн тоо байхгүй.';

  @override
  String get g31ChoosePuzzle => 'Оньсого сонгох';

  @override
  String get g31RevealLetter => 'Нэг үсэг нээх';

  @override
  String get g31Letters => 'Үсэг';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — тайлагдлаа';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'Оньсого: $puzzle';
  }

  @override
  String get g31AssignAll => 'Нийлбэрийг шалгахын тулд бүх үсэгт цифр оноо.';

  @override
  String g31Correct(Object total) {
    return '$total — зөв';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total, гэхдээ хариу нь $target';
  }

  @override
  String g31Letter(Object letter) {
    return '$letter үсэг';
  }

  @override
  String get g31Unassigned => 'оноогоогүй';

  @override
  String get g31InUse => 'ашиглаж буй';

  @override
  String get g32Objective =>
      'Мөр, багана, хоёр диагональ бүрийн нийлбэр ижил гарахаар тоонуудыг байрлуул.';

  @override
  String get g32Rule1 => 'Нүдийг дараад, тоо дарж тавина.';

  @override
  String get g32Rule2 => 'Тоо бүрийг яг нэг удаа ашиглана.';

  @override
  String get g32Rule3 => 'Бараан нүднүүд өгөгдсөн бөгөөд хөдөлгөх боломжгүй.';

  @override
  String get g32Rule4 =>
      'Талбай дээр байгаа тоог дахин тавихад тэр нь шилжинэ.';

  @override
  String get g32Tip1 => '3×3-ын дунд нүд үргэлж дундах тоо, 5.';

  @override
  String get g32Tip2 => 'Дүүрсэн боловч буруу эгнээ улаанаар харагдана.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · нийлбэр $total';
  }

  @override
  String get g32FillOne => 'Нэг нүд бөглөх';

  @override
  String get commonPlaced => 'Тавьсан';

  @override
  String get g32Lines => 'Эгнээ';

  @override
  String g32Won(Object total) {
    return 'Бүх эгнээний нийлбэр $total';
  }

  @override
  String g32MustSum(Object total) {
    return 'Эгнээ бүрийн нийлбэр $total байх ёстой.';
  }

  @override
  String get g32Given => 'өгөгдсөн';

  @override
  String get g32LineWrong => 'эгнээ буруу';

  @override
  String g32Number(Object number) {
    return '$number тоо';
  }

  @override
  String get g32PlacedState => 'тавьсан';

  @override
  String get g33Objective => 'Өгөгдсөн оролтод хэлхээ юу гаргахыг ол.';

  @override
  String get g33Rule1 =>
      'Үе бүрд оролтын бит өгнө. Тэднийг хаалгаар дамжуулан мөрд.';

  @override
  String get g33Rule2 => 'Дараа нь гаралтыг таамагла: 0 эсвэл 1 дар.';

  @override
  String get g33Rule3 =>
      'Хариулмагц утаснууд асаж, үнэндээ юу болсныг харуулна.';

  @override
  String g33Rule4(Object count) {
    return 'Дараалсан зөв хариулт цуврал үүсгэнэ. Гараар зохиосон $count хэлхээний дараа санамсаргүй хэлхээ ирнэ: үе бүрд шинэ.';
  }

  @override
  String get g33Tip1 => 'Дээрээс доош ажиллаж, утас бүрийг бичиж яв.';

  @override
  String get g33Tip2 => 'NAND, NOR бол хариуг нь урвуулсан AND, OR юм.';

  @override
  String get g33ChooseCircuit => 'Хэлхээ сонгох';

  @override
  String get g33RandomOption => 'Санамсаргүй хэлхээ (үе бүрд шинэ)';

  @override
  String get g33RandomCircuit => 'Санамсаргүй хэлхээ';

  @override
  String g33HalfAdder(Object formula) {
    return 'Хагас нэмэгчийн шилжүүлэг: $formula';
  }

  @override
  String get g33Majority => 'Олонх: хоёр ба түүнээс олон оролт 1';

  @override
  String g33Correct(Object value) {
    return 'Зөв — гаралт $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'Гаралт $value, $guess биш';
  }

  @override
  String get g33NextCircuit => 'Дараагийн хэлхээ';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Гүн $depth · $count хаалга',
      one: 'Гүн $depth · $count хаалга',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'Өөр хэлхээ';

  @override
  String get g33NewInputs => 'Шинэ оролт, ижил хэлхээ';

  @override
  String g33Input(Object name, Object value) {
    return 'Оролт $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $inputs-ийн $gate';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a ба $b';
  }

  @override
  String get g33Question => 'Хэлхээ юу гаргах вэ?';

  @override
  String g33Answer(Object value) {
    return 'Хариу $value';
  }

  @override
  String get g33HintAnd => 'Хоёр оролт 1 үед л гаралт 1.';

  @override
  String get g33HintOr => 'Дор хаяж нэг оролт 1 үед гаралт 1.';

  @override
  String get g33HintNot => 'Гаралт нь A-ийн эсрэг. B холбогдоогүй.';

  @override
  String get g33HintXor => 'Оролтууд ялгаатай үед гаралт 1.';

  @override
  String get g33HintNand => 'Хоёр оролт 1 үед л гаралт 0.';

  @override
  String get g33HintAndOr => 'Эхний хоёрыг AND, дараа нь C-тэй OR хий.';

  @override
  String get g33HintAndBOrC => 'Сүүлийн хоёрыг OR, дараа нь A-тай AND хий.';

  @override
  String get g33HintNotXor => 'Эхлээд A-г урвуулаад, дараа нь B-тэй XOR хий.';

  @override
  String get g33HintXorNotC => 'A, B ялгаатай, C 0 байх ёстой.';

  @override
  String get g33HintNor => 'NOR хоёр оролт 0 үед л 1.';

  @override
  String get g33HintHalfAdder => 'A 1, B эсвэл C-ийн яг нэг нь 1 байх ёстой.';

  @override
  String get g33HintMajority =>
      'Гурван оролтоос дор хаяж хоёр нь 1 үед гаралт 1.';

  @override
  String get g33HintRandom => 'Нэг нэг хаалгаар ажиллаж, утас бүрийг бич.';

  @override
  String get g34Objective =>
      'Овоолгоос объект ав. Сүүлчийнхийг авсан нь юу болохыг сонгосон дүрэм шийднэ.';

  @override
  String get g34Rule1 => 'Ээлждээ нэг овоолгоос хэдэн ч объект авна.';

  @override
  String get g34Rule2 => 'Дор хаяж нэгийг авах ёстой.';

  @override
  String get g34Rule3 =>
      'Компьютер нимийг төгс тоглодог — ялалтыг хэзээ ч алдахгүй.';

  @override
  String get g34Rule4 =>
      'Цэснээс «сүүлчийнх нь ялна», «сүүлчийнх нь хожигдоно» хооронд солино.';

  @override
  String get g34Tip1 =>
      'Бүх овоолгын XOR тэг бол тэр байрлал танд алдагдалтай.';

  @override
  String get g34Tip2 =>
      'Шуналтай авахын оронд компьютерт тэнцвэртэй байрлал үлдээхийг хичээ.';

  @override
  String g34TakeFrom(Object pile) {
    return '$pile-р овоолгоос ав.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'Компьютер $pile-р овоолгоос $count-г авлаа.';
  }

  @override
  String get g34TapPile => 'Овоолгыг дарж ав.';

  @override
  String get g34ScoringRule => 'Ялах дүрэм';

  @override
  String get g34Left => 'Үлдсэн';

  @override
  String get g34WonBanner => 'Та төгс тоглогчийг яллаа';

  @override
  String get g34LostNormal => 'Компьютер сүүлчийн объектыг авлаа';

  @override
  String get g34LostMisere => 'Сүүлчийн объект танд үлдлээ';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$pile-р овоолго, $count объект',
      one: '$pile-р овоолго, $count объект',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return '$count авах';
  }

  @override
  String get g34RuleNormal => 'Сүүлчийнх нь ялна';

  @override
  String get g34RuleNormalDesc => 'Сүүлчийн объектыг авсан нь ялна.';

  @override
  String get g34RuleMisere => 'Сүүлчийнх нь хожигдоно';

  @override
  String get g34RuleMisereDesc =>
      'Сүүлчийн объектыг авахаас өөр аргагүй болсон нь хожигдоно.';

  @override
  String get g35Objective => 'Компьютерээс олон нүд хаа.';

  @override
  String get g35Rule1 =>
      'Хоёр цэгийн хооронд дарж хуруунд хамгийн ойр талыг зурна.';

  @override
  String get g35Rule2 =>
      'Нүдний дөрөв дэх талыг хааснаар эзэмшиж, дахин тоглоно.';

  @override
  String get g35Rule3 => 'Бүх тал зурагдмагц тоглоом дуусна.';

  @override
  String get g35Rule4 => 'Олон нүдтэй нь ялна.';

  @override
  String get g35Tip1 =>
      'Нүдний гурав дахь талыг зурахаас зайлсхий: тэр нүдийг өгнө.';

  @override
  String get g35Tip2 =>
      'Сүүл үед хамгийн богино гинжийг нээвэл хамгийн цөөн нүд өгнө.';

  @override
  String get g35YourTurn => 'Таны ээлж — хоёр цэгийн хооронд дарна уу.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Тус бүр $count нүдээр тэнцсэн',
      one: 'Тус бүр $count нүдээр тэнцсэн',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return '$row-р мөр, $col-р багананаас хэвтээ тал';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return '$row-р мөр, $col-р багананаас босоо тал';
  }

  @override
  String get g35Drawn => 'зурсан';

  @override
  String get g35Open => 'задгай';

  @override
  String get g36Objective => 'Компьютерээс өмнө тэмдгээ эгнүүл.';

  @override
  String get g36Rule1 => 'Та Х бөгөөд үргэлж түрүүлж нүүнэ.';

  @override
  String get g36Rule2 => 'Хоосон нүд дарж тэмдгээ тавина.';

  @override
  String get g36Rule3 =>
      'Сонгодогт гурав эгнүүлнэ; Гомокуд 5×5 талбайд дөрөв эгнүүлнэ.';

  @override
  String get g36Rule4 => 'Эгнээ хэвтээ, босоо, диагональ байж болно.';

  @override
  String get g36Tip1 =>
      '3×3 компьютер төгс тоглодог — та хамгийн ихдээ тэнцэнэ.';

  @override
  String get g36Tip2 => '3×3 дээр эхлээд төвийг авах нь хамгийн хүчтэй гараа.';

  @override
  String get g36YourTurn => 'Таны ээлж — та Х.';

  @override
  String get g36Variant => 'Төрөл';

  @override
  String get g36WinDrawLoss => 'Я/Т/Х';

  @override
  String get g36DrawBanner => 'Хэн ч эгнүүлж чадсангүй';

  @override
  String get g36Won => 'Та түрүүллээ';

  @override
  String get g36Lost => 'Компьютер түрүүллээ';

  @override
  String get g36Gomoku => 'Гомоку 5×5';

  @override
  String get g37Objective => 'Компьютерээс өмнө таван чулуугаа эгнүүл.';

  @override
  String get g37Rule1 => 'Та хар (●) бөгөөд үргэлж түрүүлж нүүнэ.';

  @override
  String get g37Rule2 => 'Огтлолцол дээр дарж чулуу тавина.';

  @override
  String get g37Rule3 =>
      'Таван чулууны эгнээ хэвтээ, босоо, диагональ байж болно.';

  @override
  String get g37Rule4 => 'Чулуу хэзээ ч идэгдэхгүй, хасагдахгүй.';

  @override
  String get g37Tip1 =>
      'Нээлттэй гурав — хоёр үзүүртээ зайтай гурван чулуу — анхаарахгүй бол зогсоохгүй дөрөв болно.';

  @override
  String get g37Tip2 =>
      'Барьж буй эгнээ бүрийн хоёр үзүүрийг ажигла; хоёр талаасаа хаагдсан эгнээ тавд хүрэхгүй.';

  @override
  String get g37Tip3 =>
      'Буцаах нь таны нүүдэл ба компьютерийн хариуг хамт буцаана.';

  @override
  String get g37Full => 'Талбай дүүрлээ — тэнцээ.';

  @override
  String get g37WinLoss => 'Я/Х';

  @override
  String get g37DrawBanner => 'Аль ч тал тавыг эгнүүлж чадсангүй';

  @override
  String get g37Won => 'Таван эгнээ';

  @override
  String get g37Lost => 'Компьютер тавыг түрүүлж эгнүүллээ';

  @override
  String get g37BlackStone => 'хар чулуу';

  @override
  String get g37WhiteStone => 'цагаан чулуу';

  @override
  String get g38Objective => 'Компьютерээс олон дисктэйгээр дуусга.';

  @override
  String get g38Rule1 => 'Та хар (●) бөгөөд үргэлж түрүүлж нүүнэ.';

  @override
  String get g38Rule2 =>
      'Нүүдэл нь тавих диск ба өөрийн нэг дискийн хооронд компьютерийн дискийн эгнээг хавчих ёстой.';

  @override
  String get g38Rule3 =>
      'Хавчигдсан диск бүр бүх чиглэлд зэрэг таны өнгө болж эргэнэ.';

  @override
  String get g38Rule4 =>
      'Боломжтой нүүдэлгүй бол өнжиж, нөгөө тал дахин тоглоно.';

  @override
  String get g38Rule5 => 'Аль ч тал нүүх боломжгүй болоход тоглоом дуусна.';

  @override
  String get g38Tip1 =>
      'Буланг буцааж эргүүлэх боломжгүй — тэд талбайн хамгийн хүчтэй нүд.';

  @override
  String get g38Tip2 =>
      'Хоосон булангийн хажуух нүднээс зайлсхий; ихэвчлэн буланг өгдөг.';

  @override
  String get g38Tip3 =>
      'Эхэндээ их давуу байх нь урхи. Дунд үед цөөн диск байвал дараа олон сонголттой болдог.';

  @override
  String g38DrawEach(Object count) {
    return 'Тэнцээ — тус бүр $count.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'Та $you–$cpu яллаа.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'Компьютер $cpu–$you яллаа.';
  }

  @override
  String get g38Passed => 'Компьютерт нүүдэл байсангүй — дахин таны ээлж.';

  @override
  String get g38DrawBanner => 'Талбай тэгш хуваагдлаа';

  @override
  String get g38Won => 'Та илүү олон дисктэй дуусгалаа';

  @override
  String get g38Lost => 'Компьютер илүү олон дисктэй дуусгалаа';

  @override
  String get g38BlackDisc => 'хар диск';

  @override
  String get g38WhiteDisc => 'цагаан диск';

  @override
  String get g38Playable => 'нүүж болно';

  @override
  String get g39Objective =>
      'Мат өгөх нүүдлийг ол. Цагаан үргэлж түрүүлж нүүнэ.';

  @override
  String get g39Rule1 => 'Өөрийн хөлгийг дараад, очих газрыг нь дарна.';

  @override
  String get g39Rule2 => 'Дүрмийн дагуу очиж болох нүднүүд тэмдэглэгдэнэ.';

  @override
  String get g39Rule3 =>
      '1 нүүдлийн матад нэг нүүдэл; 2 нүүдлийнхэд хар хариулсны дараа дахин нэг нүүдэл.';

  @override
  String get g39Rule4 =>
      'Зөвхөн хадгалсан хариу биш, үнэхээр мат өгөх ямар ч нүүдлийг зөвшөөрнө.';

  @override
  String get g39Tip1 =>
      'Эхлээд шагуудыг хай, дараа нь алинд нь ноён хариулж чадахгүйг бод.';

  @override
  String get g39Tip2 =>
      'Зугтах нүдгүй ноёныг өөрийн хөлөг нь хааснаас болж мат болдог нь олонтаа.';

  @override
  String get g39Tip3 => '«Нээх» нь шийдлийг тоглож харуулна.';

  @override
  String get g39Solved => 'Мат — гайхалтай.';

  @override
  String get g39FinishIt => 'Одоо дуусга.';

  @override
  String g39Replied(Object move) {
    return 'Хар $move нүүлээ. Одоо дуусга.';
  }

  @override
  String get g39Wrong => 'Энэ биш — дахин оролдоорой.';

  @override
  String get g39Puzzles => 'Бодлого';

  @override
  String g39AllOption(Object count) {
    return 'Бүх бодлого ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return '1 нүүдлийн мат ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return '2 нүүдлийн мат — хэцүү ($count)';
  }

  @override
  String get g39Reveal => 'Шийдлийг харах';

  @override
  String get g39MateIn1 => '1 нүүдлийн мат';

  @override
  String get g39MateIn2 => '2 нүүдлийн мат';

  @override
  String get commonPuzzlePrevious => 'Өмнөх оньсого';

  @override
  String get commonPuzzleNext => 'Дараагийн оньсого';

  @override
  String g39Title1(Object piece) {
    return '1 нүүдлийн мат — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return '2 нүүдлийн мат — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'Гол хөлөг: $square дээрх $piece. Түүний нэг нүүдэл шууд дуусгана.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'Гол хөлөг: $square дээрх $piece. Түүнээс эхэл — харын хариу бүр матад хүрнэ.';
  }

  @override
  String get g39King => 'Ноён';

  @override
  String get g39Queen => 'Бэрс';

  @override
  String get g39Rook => 'Тэрэг';

  @override
  String get g39Bishop => 'Тэмээ';

  @override
  String get g39Knight => 'Морь';

  @override
  String get g39Pawn => 'Хүү';

  @override
  String get g39WhiteKing => 'цагаан ноён';

  @override
  String get g39WhiteQueen => 'цагаан бэрс';

  @override
  String get g39WhiteRook => 'цагаан тэрэг';

  @override
  String get g39WhiteBishop => 'цагаан тэмээ';

  @override
  String get g39WhiteKnight => 'цагаан морь';

  @override
  String get g39WhitePawn => 'цагаан хүү';

  @override
  String get g39BlackKing => 'хар ноён';

  @override
  String get g39BlackQueen => 'хар бэрс';

  @override
  String get g39BlackRook => 'хар тэрэг';

  @override
  String get g39BlackBishop => 'хар тэмээ';

  @override
  String get g39BlackKnight => 'хар морь';

  @override
  String get g39BlackPawn => 'хар хүү';

  @override
  String get g40Objective =>
      'Компьютерийн бүх хөлгийг ид эсвэл нүүх аргагүй болго.';

  @override
  String get g40Rule1 => 'Та улаан бөгөөд түрүүлж дээш нүүнэ.';

  @override
  String get g40Rule2 => 'Хөлөг бараан нүд рүү диагоналиар нэг нүд нүүнэ.';

  @override
  String get g40Rule3 => 'Зэргэлдээ дайсны хөлгийг давж идэнэ.';

  @override
  String get g40Rule4 => 'Идэх нь заавал — давах боломж байвал заавал давна.';

  @override
  String get g40Rule5 =>
      'Үргэлжлүүлж давж болбол нэг ээлжид үргэлжлүүлэх ёстой.';

  @override
  String get g40Rule6 =>
      'Эсрэг талын эгнээнд хүрсэн хөлөг даам болж, хоёр чиглэлд нүүнэ.';

  @override
  String get g40Tip1 =>
      'Идэх нь заавал тул хөлөг өгч компьютерийг хүсээгүй газар нь татаж болно.';

  @override
  String get g40Tip2 =>
      'Арын эгнээгээ хадгалбал компьютерийг даам болгохоос сэргийлнэ.';

  @override
  String get g40Tip3 =>
      '80 ээлжийн турш идэлт ч, энгийн хөлгийн нүүдэл ч байхгүй бол тэнцээ.';

  @override
  String get g40DrawStatus => 'Тэнцээ — хэсэг хугацаанд ахиц гарсангүй.';

  @override
  String get g40KeepJumping => 'Үргэлжлүүлж давах ёстой.';

  @override
  String get g40MustCapture => 'Заавал идэх ёстой.';

  @override
  String get g40YourTurn => 'Таны ээлж — та улаан.';

  @override
  String get g40DrawBanner => 'Аль ч тал урагшилж чадсангүй';

  @override
  String get g40Won => 'Та талбайг цэвэрлэлээ';

  @override
  String get g40Lost => 'Компьютер талбайг цэвэрлэлээ';

  @override
  String get g40RedPiece => 'улаан хөлөг';

  @override
  String get g40RedKing => 'улаан даам';

  @override
  String get g40BlackPiece => 'хар хөлөг';

  @override
  String get g40BlackKing => 'хар даам';

  @override
  String get g40Movable => 'нүүж чадна';

  @override
  String commonColumn(Object column) {
    return '$column-р багана';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return '$column-р багана, $position-р хөзөр';
  }

  @override
  String get commonFaceDown => 'доош харсан';

  @override
  String commonFoundation(Object suit) {
    return 'Суурь: $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$suit $rank';
  }

  @override
  String get commonRankAce => 'Тамга';

  @override
  String get commonRankJack => 'Боол';

  @override
  String get commonRankQueen => 'Хатан';

  @override
  String get commonRankKing => 'Ноён';

  @override
  String get commonSuitSpades => 'гил';

  @override
  String get commonSuitHearts => 'бунд';

  @override
  String get commonSuitDiamonds => 'дөрвөлжин';

  @override
  String get commonSuitClubs => 'цэцэг';

  @override
  String get commonHome => 'Сууринд';

  @override
  String get commonNewDeal => 'Дахин тараах';

  @override
  String get commonAllFoundations => 'Дөрвөн суурь бүгд бүрдлээ.';

  @override
  String get commonTapDestination => 'Хөзөр тавих газрыг дарна уу.';

  @override
  String get commonHint => 'Зөвлөгөө';

  @override
  String get commonOpponent => 'Өрсөлдөгч';

  @override
  String commonPlayingLevel(Object level) {
    return 'Тоглож буй түвшин: $level';
  }

  @override
  String get commonNotRecordedHint => 'Тооцохгүй — та зөвлөгөө авсан';

  @override
  String get commonLeft => 'Үлдсэн';

  @override
  String get commonGiven => 'өгөгдсөн';

  @override
  String get commonPlayable => 'тоглож болно';

  @override
  String get g41Objective => 'Ижил хосуудыг авч бүх 144 хавтанг цэвэрлэ.';

  @override
  String get g41Rule1 =>
      'Дээр нь юу ч байхгүй, зүүн эсвэл баруун тал нь чөлөөтэй хавтан чөлөөт байна.';

  @override
  String get g41Rule2 => 'Ижил төрлийн хоёр чөлөөт хавтанг дарж авна.';

  @override
  String get g41Rule3 =>
      'Аливаа цэцэг өөр цэцэгтэй, аливаа улирал өөр улиралтай таарна.';

  @override
  String get g41Rule4 =>
      'Хос дуусвал «Холих» талбайд үлдсэн хавтанг дахин тараана.';

  @override
  String get g41Tip1 =>
      'Тараалт бүрийг цэвэрлэх боломжтой, гэхдээ зөвшөөрөгдсөн нүүдэл бүр ялалтад хүргэхгүй.';

  @override
  String get g41Tip2 =>
      'Эхлээд дээд ба захын хавтанг ав — тэд хамгийн их юм нээнэ.';

  @override
  String get g41Tip3 =>
      'Гацвал буцаана; зөвлөгөө дуусгах боломжтой хэвээр хосыг заана.';

  @override
  String get g41Cleared => 'Талбай цэвэрлэгдлээ.';

  @override
  String get g41NoMovesUndo => 'Нүүдэл алга — буцаах эсвэл холих.';

  @override
  String get g41NoMovesShuffle => 'Нүүдэл алга — холиод үргэлжлүүл.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хавтан үлдсэн.',
      one: '$count хавтан үлдсэн.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'Холих';

  @override
  String get g41Shuffles => 'Холилт';

  @override
  String get g41NoShuffle => 'Холилгүй цэвэрлэлээ';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count холилтоор цэвэрлэлээ',
      one: '$count холилтоор цэвэрлэлээ',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return '$slot хавтан';
  }

  @override
  String get g41Free => 'чөлөөт';

  @override
  String get g41Blocked => 'хаагдсан';

  @override
  String get g41Hinted => 'зөвлөсөн';

  @override
  String g41Circles(Object number) {
    return 'Дугуй $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'Хулс $number';
  }

  @override
  String g41Characters(Object number) {
    return 'Ханз $number';
  }

  @override
  String get g41WindEast => 'Зүүн салхи';

  @override
  String get g41WindSouth => 'Өмнөд салхи';

  @override
  String get g41WindWest => 'Баруун салхи';

  @override
  String get g41WindNorth => 'Умард салхи';

  @override
  String get g41DragonRed => 'Улаан луу';

  @override
  String get g41DragonGreen => 'Ногоон луу';

  @override
  String get g41DragonWhite => 'Цагаан луу';

  @override
  String g41Flower(Object number) {
    return 'Цэцэг $number';
  }

  @override
  String g41Season(Object number) {
    return 'Улирал $number';
  }

  @override
  String get g42Objective => 'Дөрвөн суурийг Тамгаас Ноён хүртэл бүрдүүл.';

  @override
  String get g42Rule1 =>
      'Хөзрийг дарж аваад, очих газрыг нь дар. Буцаах нь нүүдлийг буцаана; өөрөө нүүдэл гэж тооцогдоно.';

  @override
  String get g42Rule2 =>
      'Талбайд хөзрийг өнгө нь ээлжлэн буурах дарааллаар тавина.';

  @override
  String get g42Rule3 => 'Хоосон баганыг зөвхөн Ноён эхлүүлнэ.';

  @override
  String get g42Rule4 => 'Бүлэг хөзөр дараалалтай бол л хамт шилжинэ.';

  @override
  String get g42Rule5 =>
      'Нөөцийг дарж хөзөр эргүүлнэ — эсвэл цэснээс «Гурваар татах»-ыг сонговол гурваар, зөвхөн дээдхийг нь тоглоно. Дуусвал нөөц дахин эргэнэ.';

  @override
  String get g42Tip1 =>
      'Доош харсан хөзрийг эрт эргүүл — дарагдсан багана ашиггүй.';

  @override
  String get g42Tip2 =>
      'Хөзрийг суурь руу хэт эрт гаргавал хэрэгтэй нөгөө нь гацна. Буцааж буулгаж болно.';

  @override
  String get g42Tip3 => 'Бүх хөзөр дээш харвал «Дуусгах» үлдсэнийг гүйцээнэ.';

  @override
  String get g42EveryCardUp => 'Бүх хөзөр нээлттэй — дуусга.';

  @override
  String g42HomeCount(Object count) {
    return '52-оос $count нь сууринд.';
  }

  @override
  String get g42Draw => 'Татах';

  @override
  String get g42DrawOne => 'Нэгээр татах';

  @override
  String get g42DrawThree => 'Гурваар татах — хэцүү';

  @override
  String get g42Finish => 'Дуусгах';

  @override
  String get g42StockRecycle => 'Нөөц хоосон, дарж дахин эргүүлнэ';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Нөөц, $count хөзөр',
      one: 'Нөөц, $count хөзөр',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'Хаягдал';

  @override
  String get g43Objective => 'Дөрвөн суурийг Тамгаас Ноён хүртэл бүрдүүл.';

  @override
  String get g43Rule1 => 'Бүх хөзөр эхнээсээ дээш харсан — юу ч нуугдаагүй.';

  @override
  String get g43Rule2 =>
      'Буцаах нь нүүдлийг буцаана; өөрөө нүүдэл гэж тооцогдоно.';

  @override
  String get g43Rule3 =>
      'Талбайд хөзрийг өнгө нь ээлжлэн буурах дарааллаар тавина.';

  @override
  String get g43Rule4 => 'Хоосон баганыг ямар ч хөзөр эхлүүлж болно.';

  @override
  String get g43Rule5 => 'Чөлөөт нүд нэг хөзөр барина.';

  @override
  String get g43Rule6 => 'Чөлөөт нүдээр нэг нэгээр зөөж чадах бүлэг л шилжинэ.';

  @override
  String get g43Tip1 =>
      'Нүүдлийн хязгаар нь (чөлөөт нүд + 1) × 2, хоосон багана бүрд. Иймд нүдээ чөлөөтэй байлгах нь л юуг ч хөдөлгөх боломж өгнө.';

  @override
  String get g43Tip2 =>
      'Багана суллах нь санаснаас илүү үнэтэй — зөөж чадах тоог хоёр дахин болгоно.';

  @override
  String get g43Tip3 =>
      'Бараг бүх тараалтыг ялж болно, тиймээс мухардал нь азгүйдэл гэхээс буруу эргэлт.';

  @override
  String get g43NoMoves => 'Нүүдэл алга — дахин тараана уу.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хөзөр барьж байна — очих газрыг дар.',
      one: '$count хөзөр барьж байна — очих газрыг дар.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Нэг дор $count хөзөр зөөж чадна.',
      one: 'Нэг дор $count хөзөр зөөж чадна.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return '$number-р чөлөөт нүд';
  }

  @override
  String get g44Objective =>
      'Ноёноос Тамга хүртэл найман дараалал бүрдүүл. Бүрэн дараалал талбайгаас гарна.';

  @override
  String get g44Rule1 =>
      'Хөзрийг яг нэг зэрэг дээд хөзөр дээр тавина — 7-г 8 дээр.';

  @override
  String get g44Rule2 =>
      'Дээр нь юу ч байхгүй бол буурах дараалал нэг бүхэл мэт шилжинэ.';

  @override
  String get g44Rule3 => 'Хоосон баганыг ямар ч хөзөр эхлүүлж болно.';

  @override
  String get g44Rule4 =>
      'Тараах нь багана бүрд нэг хөзөр нэмнэ, гэхдээ зөвхөн хоосон багана байхгүй үед.';

  @override
  String get g44Rule5 => 'Доош харсан хөзөр нээгдмэгц эргэнэ.';

  @override
  String get g44Tip1 =>
      'Боломжтой бол багана суллаарай — Ноён зөвхөн тэнд очно.';

  @override
  String get g44Tip2 =>
      'Тараахын өмнө багана бүр ирэх хөзрөө хүлээж авч чадахыг шалга; ашиглаж болохгүй тараалтаас сэргэхэд хэцүү.';

  @override
  String get g44Tip3 =>
      'Сүүлчийн тараалт хүртэл хязгааргүй буцааж болох тул туршихад үнэ төлөхгүй.';

  @override
  String get g44AllRuns => 'Найман дараалал бүгд бүрдлээ.';

  @override
  String get g44HoldingOne => 'Хөзөр барьж байна — очих газрыг дар.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хөзөр барьж байна — очих газрыг дар.',
      one: '$count хөзөр барьж байна — очих газрыг дар.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'Нүүдэл ч, буцаах зүйл ч алга.';

  @override
  String get g44FillEmpty => 'Тараахын өмнө хоосон баганыг дүүргэ.';

  @override
  String get g44NoMoves => 'Нүүдэл алга — буцаах эсвэл тараах.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тараалт үлдсэн',
      one: '$count тараалт үлдсэн',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хөзөр доош харсан.',
      one: '$count хөзөр доош харсан.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'Дараалал';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return '$total дарааллаас $done бүрдсэн';
  }

  @override
  String g44Deal(Object count) {
    return 'Тараах ($count)';
  }

  @override
  String get g44CanDrop => 'энд тавьж болно';

  @override
  String get g45Objective => 'Өрсөлдөгчөөс олон чулууг агуулахдаа цуглуул.';

  @override
  String get g45Rule1 => 'Өөрийн зургаан нүхний нэгийг дарж чулууг нь ав.';

  @override
  String get g45Rule2 =>
      'Чулуунуудыг цагийн зүүний эсрэг нүх бүрд нэгээр, өөрийн агуулахад орно, өрсөлдөгчийнхөд орохгүй.';

  @override
  String get g45Rule3 => 'Сүүлчийн чулуу таны агуулахад буувал дахин тоглоно.';

  @override
  String get g45Rule4 =>
      'Таны талын хоосон нүхэнд буувал тэр чулуу болон эсрэг нүхний бүхнийг эзэлнэ.';

  @override
  String get g45Rule5 => 'Нэг талын чулуу дуусвал нөгөө нь үлдсэнийг авна.';

  @override
  String get g45Tip1 =>
      'Нэмэлт ээлж гинжлэгддэг — тоо нь агуулахад яг хүрэх нүхийг хай, дараа дахин хар.';

  @override
  String get g45Tip2 => 'Таны талын хоосон нүх идэлтийг хүлээсэн урхи.';

  @override
  String get g45Tip3 =>
      'Нүүдэл өрсөлдөгчийн хоосон нүхний эсрэг юу үлдээхийг ажигла.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'Та $you–$opponent яллаа.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'Өрсөлдөгч $opponent–$you яллаа.';
  }

  @override
  String g45Draw(Object count) {
    return 'Тэнцээ, тус бүр $count.';
  }

  @override
  String get g45Thinking => 'Өрсөлдөгч бодож байна…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count чулуу идсэн.',
      one: '$count чулуу идсэн.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'Нэмэлт ээлж — дахин нүү.';

  @override
  String get g45OpponentFreeTurn => 'Өрсөлдөгч нэмэлт ээлж авлаа.';

  @override
  String get g45YourTurn => 'Таны ээлж — нүхээ дарна уу.';

  @override
  String g45OpponentPit(Object number) {
    return 'Өрсөлдөгчийн $number-р нүх';
  }

  @override
  String g45YourPit(Object number) {
    return 'Таны $number-р нүх';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, $count чулуу',
      one: '$place, $count чулуу',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'Таны агуулах';

  @override
  String get g45OpponentStore => 'Өрсөлдөгчийн агуулах';

  @override
  String get g46Objective => 'Бүх овоолгыг өөр шон руу зөө.';

  @override
  String get g46Rule1 => 'Шонг дарж дээд дискийг өргөөд, очих газрыг нь дарна.';

  @override
  String get g46Rule2 => 'Нэг удаад зөвхөн нэг диск зөөнө.';

  @override
  String get g46Rule3 =>
      'Диск хэзээ ч өөрөөсөө жижиг дискний дээр тавигдахгүй.';

  @override
  String get g46Rule4 => 'Нөгөө хоёр шонгийн аль дээр дуусгасан ч тооцно.';

  @override
  String get g46Tip1 =>
      'N диск хамгийн багадаа 2^N − 1 нүүдэл: гурвыг 7, зургааг 63.';

  @override
  String get g46Tip2 =>
      'N диск зөөхийн тулд эхлээд N−1-ийг замаас холдуулна — энэ л бүх оньсогын нэг өгүүлбэр.';

  @override
  String get g46Tip3 => 'Буцаах үнэгүй — тэр нүүдлийг тооноос ч хасна.';

  @override
  String g46SolvedPerfect(Object count) {
    return '$count нүүдлээр тайллаа — боломжит хамгийн цөөн.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return '$moves нүүдлээр тайллаа, шаардлагаас $wasted-ээр их.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return '$disc-р дискийг туршаарай: $from → $to.';
  }

  @override
  String get g46TapPeg => 'Шонг дарж тавина.';

  @override
  String g46MovesLeft(Object count) {
    return 'Эндээс хамгийн багадаа $count нүүдэл.';
  }

  @override
  String get g46BestPossible => 'Хамгийн цөөн';

  @override
  String g46PerfectBanner(Object count) {
    return 'Төгс — $count нүүдэл';
  }

  @override
  String g46FewestFor(Object count) {
    return '$count дискний боломжит хамгийн цөөн нүүдэл';
  }

  @override
  String g46FewestIs(Object count) {
    return 'Боломжит хамгийн цөөн нь $count';
  }

  @override
  String get g46Discs => 'Диск';

  @override
  String g46Peg(Object name) {
    return '$name шон';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'диск: $list';
  }

  @override
  String get g46HintTarget => 'зөвлөсөн газар';

  @override
  String get g47Objective =>
      'Зүүн дээд булангаас баруун доод булангийн од руу яв.';

  @override
  String get g47Rule1 =>
      'Лабиринт дээр шудрах эсвэл сумтай товчоор нэг нүд явна.';

  @override
  String get g47Rule2 => 'Хана замыг хаана — зөвхөн нээлхийгээр гарна.';

  @override
  String get g47Rule3 =>
      'Лабиринт бүрд ямар ч хоёр нүдний хооронд яг нэг зам бий.';

  @override
  String get g47Rule4 =>
      'Буцаж явсан алхам ч тоологддог тул буруу эргэвэл хоёр дахин хохирно.';

  @override
  String get g47Tip1 =>
      'Зөвлөгөө эхнээс биш, одоо байгаа газраас хамгийн дөт замын дараагийн алхмыг харуулна.';

  @override
  String get g47Tip2 => 'Зөвлөгөө авсан тоглолтыг дээд амжилтад бүртгэхгүй.';

  @override
  String get g47Tip3 =>
      'Нэг талын ханыг даган явбал төгс лабиринтаас заавал гарна, гэхдээ дөт замаар гарах нь ховор.';

  @override
  String g47SolvedPerfect(Object count) {
    return '$count алхмаар тайллаа — боломжит хамгийн цөөн.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return '$steps алхмаар тайллаа — $optimal боломжтой байсан.';
  }

  @override
  String get g47RouteShown => 'Замыг харууллаа.';

  @override
  String get g47KeepGoing => 'Үргэлжлүүл.';

  @override
  String g47TryMoving(Object direction) {
    return '$direction чиглэлд яваад үзээрэй.';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'Эндээс хамгийн багадаа $count алхам.';
  }

  @override
  String get g47BackToStart => 'Эхлэл рүү буцах';

  @override
  String get g47Steps => 'Алхам';

  @override
  String get g47Shortest => 'Дөт зам';

  @override
  String g47PerfectBanner(Object count) {
    return 'Төгс зам — $count алхам';
  }

  @override
  String g47SolvedBanner(Object count) {
    return '$count алхмаар тайллаа';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'Хамгийн дөт зам $count алхам байсан';
  }

  @override
  String get g47NewMaze => 'Шинэ лабиринт';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'Лабиринт, $size×$size. Та $row-р мөр, $col-р баганад байна. Зорилго хүртэл $steps алхам.';
  }

  @override
  String get g47Solve => 'Тайлах';

  @override
  String g47Move(Object direction) {
    return '$direction чиглэлд явах';
  }

  @override
  String get g47Blocked => 'хаалттай';

  @override
  String get g48Objective =>
      'Хоёр хайлтын алгоритм нэг тороор дөт замыг хэрхэн олж, хэр өөрөөр ажиллахыг ажигла.';

  @override
  String get g48Rule1 => 'Тор дээр чирж хана зур, эсвэл дарж арилга.';

  @override
  String get g48Rule2 => 'Ногоон булан бол эхлэл, улаан булан бол зорилго.';

  @override
  String get g48Rule3 => 'Өргөн хайлт (BFS) бүх чиглэлд жигд тархана.';

  @override
  String get g48Rule4 => 'A* үлдсэн зайг чиг болгодог тул зорилго руу чиглэнэ.';

  @override
  String get g48Rule5 =>
      'Хоёул үргэлж дөт замыг олно — ялгаа нь түүнийг олоход хэр их ажиллах.';

  @override
  String get g48Tip1 =>
      'Нэг тор дээр хоёуланг нь ажиллуулж ялгааг хар: A* ихэвчлэн хагасаас арай олон нүд л шалгана.';

  @override
  String get g48Tip2 =>
      'Коридорыг хаавал A* давуу талаа алдана — таамаг зөвхөн шулуун чиглэл ойролцоогоор зөв үед тусална.';

  @override
  String get g48Tip3 =>
      'Санамсаргүй тор үргэлж зам нээлттэй үлдээдэг тул та өөрөө хаахгүй бол хайлт бүтэлгүйтэхгүй.';

  @override
  String get g48Searching => 'Хайж байна…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'Хана зураад, $algorithm-г ажиллуул.';
  }

  @override
  String get g48NoRouteRemove =>
      'Зам алга — хана арилгах эсвэл санамсаргүй болгох.';

  @override
  String get g48NoRoute => 'Зорилгод хүрэх зам алга.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm нь $other-ээс $count цөөн нүд шалгалаа.';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm нь $other-ээс $count олон нүд шалгалаа.';
  }

  @override
  String get g48Same => 'Хоёул адил тооны нүд шалгалаа.';

  @override
  String g48Found(Object steps, Object cells) {
    return '$cells нүд шалгаад $steps алхамтай зам олдлоо.';
  }

  @override
  String get g48LookedAt => 'Шалгасан';

  @override
  String get g48Route => 'Зам';

  @override
  String get g48BestAStar => 'Шилдэг A*';

  @override
  String g48Run(Object algorithm) {
    return '$algorithm ажиллуулах';
  }

  @override
  String get g48Random => 'Санамсаргүй';

  @override
  String get g48Clear => 'Арилгах';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm $cells нүд шалгав, зам $steps алхам';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: $cells нүд · $steps алхам';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'Тор, $walls хана. $cells нүд шалгасан.';
  }

  @override
  String get g48NoRouteShown => 'Зам харуулаагүй.';

  @override
  String g48RouteOf(Object steps) {
    return '$steps алхамтай зам.';
  }

  @override
  String get g48BfsDesc => 'Бүх чиглэлд жигд судална.';

  @override
  String get g48AStarDesc => 'Манхэттэн зайгаар зорилго руу чиглэнэ.';

  @override
  String get g49Objective =>
      'Арал бүрд яг түүний тоогоор гүүр тавьж, бүх арлыг нэг бүлэг болгон холбо.';

  @override
  String get g49Rule1 => 'Нэг арлыг дараад нөгөөг дарж хооронд нь гүүр барина.';

  @override
  String get g49Rule2 =>
      'Ижил хосыг дахин дарж давхар гүүр, дахиад дарж арилгана.';

  @override
  String get g49Rule3 =>
      'Гүүр хэвтээ эсвэл босоо чиглэлд шулуун явна — диагоналиар биш.';

  @override
  String get g49Rule4 => 'Гүүрнүүд огтлолцох, арал дээгүүр өнгөрөх ёсгүй.';

  @override
  String get g49Rule5 => 'Гүүрний тоо арлын тоотой таарвал арал бэлэн.';

  @override
  String get g49Tip1 =>
      '8 гэсэн арал дөрвөн чиглэлд бүгдэд хоёр гүүртэй байх тул эхлээд тэднийг зурахад аюулгүй.';

  @override
  String get g49Tip2 =>
      '1-ийг 1-тэй холбож болохгүй — тэр хос бусдаас тусгаарлагдана.';

  @override
  String get g49Tip3 =>
      'Бүх тоог гүйцээх нь хангалтгүй: арлууд бүгд нэг бүлэг болж холбогдох ёстой.';

  @override
  String get g49Building => 'Оньсого бэлтгэж байна…';

  @override
  String get g49Connected => 'Бүх арал холбогдлоо.';

  @override
  String g49NeedsMore(Object count) {
    return 'Өөр арал дар — энэ арлад дахиад $count хэрэгтэй.';
  }

  @override
  String get g49IslandDone =>
      'Энэ арал бэлэн. Өөр газар холбох бол өөрийг дар.';

  @override
  String get g49NotConnected =>
      'Бүх тоо таарсан ч арлууд бүгд холбогдоогүй байна.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count арлад гүүр дутуу.',
      one: '$count арлад гүүр дутуу.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'Гүүрийг арилгах';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return '$row-р мөр, $col-р багана дахь арал, $needed хэрэгтэй, $built бий';
  }

  @override
  String get g49Done => 'бэлэн';

  @override
  String get g50Objective =>
      'Дүрэм зөрчихгүйгээр хоосон нүд бүрийг 0 эсвэл 1-ээр бөглө.';

  @override
  String get g50Rule1 => 'Нүдийг дарж сольно: хоосон, 0, 1, дахин хоосон.';

  @override
  String get g50Rule2 => 'Ижил цифр гурав хэвтээ ч, босоо ч дараалж болохгүй.';

  @override
  String get g50Rule3 => 'Мөр, багана бүрд 0 ба 1-ийн тоо тэнцүү.';

  @override
  String get g50Rule4 =>
      'Хоёр мөр ижил байж болохгүй, хоёр багана ч ижил байж болохгүй.';

  @override
  String get g50Rule5 => 'Өгөгдсөн цифрүүд будагдсан бөгөөд өөрчлөх боломжгүй.';

  @override
  String get g50Tip1 =>
      '0 0 шиг хос хоёр талдаа 1-ийг албадна — эхлээд ийм нүүдэл хай.';

  @override
  String get g50Tip2 =>
      'Ижил хоёр цифрийн хоорондох зай, 1 _ 1, нөгөө цифрийг авна.';

  @override
  String get g50Tip3 => 'Мөрөнд бүх 1 аль хэдийн байвал үлдсэн нүд бүр 0.';

  @override
  String get g50AllRules => 'Бүх дүрэм биеллээ.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нүд дүрэм зөрчсөн.',
      one: '$count нүд дүрэм зөрчсөн.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'Тор дүүрсэн ч ямар нэг зүйл буруу.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Бөглөх $count нүд үлдлээ.',
      one: 'Бөглөх $count нүд үлдлээ.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'Алдааг нуух';

  @override
  String get commonShowMistakes => 'Алдааг харах';

  @override
  String get commonClearEntries => 'Миний бичсэнийг арилгах';

  @override
  String get commonRevealCell => 'Нүд нээх';

  @override
  String get commonBreaksRule => 'дүрэм зөрчсөн';

  @override
  String get g51Objective =>
      'Байшин бүрд ангилал бүрийн аль утга харгалзахыг олоод, асуултад хариул.';

  @override
  String get g51Rule1 =>
      'Байшингууд эгнэн зогсож, зүүнээс 1-ээр дугаарлагдана.';

  @override
  String get g51Rule2 =>
      '«Сонгодог» бол алдартай таван байшингийн оньсого. «Амар», «Дунд», «Хэцүү» нь удаа бүр 3, 4, 5 байшинтай шинэ оньсого өгнө.';

  @override
  String get g51Rule3 =>
      'Утга бүр яг нэг байшинд гардаг тул торын нэг мөрөнд утга давтагдахгүй.';

  @override
  String get g51Rule4 => 'Нүдийг дарж тухайн ангиллын утгуудыг сольж үзнэ.';

  @override
  String get g51Rule5 =>
      'Сэжүүрүүд зөвхөн нэг байрлалыг тодорхойлоход хангалттай.';

  @override
  String get g51Tip1 =>
      '«Норвеги хүн эхний байшинд амьдардаг», «дунд байшингийнхан сүү уудаг» хоёр нүдийг шууд тогтооно — тэндээс эхэл.';

  @override
  String get g51Tip2 =>
      '«Хажуу талд» гэдэг нь аль ч тал; «яг зүүн талд» гэдэг нь тийм биш.';

  @override
  String get g51Tip3 =>
      'Сэжүүрийн жагсаалт үргэлж ойрхон бөгөөд таны тортой зөрчилдөж буйг нь тодруулна.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сэжүүр зөрчигдсөн.',
      one: '$count сэжүүр зөрчигдсөн.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => 'Нэг мөрөнд утга хоёр удаа орсон.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Тогтоох $count нүд үлдсэн.',
      one: 'Тогтоох $count нүд үлдсэн.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'Оньсого';

  @override
  String get g51ClassicOption => 'Сонгодог (5 байшин)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level ($houses байшин, удаа бүр шинэ)';
  }

  @override
  String get g51ClearGrid => 'Торыг арилгах';

  @override
  String get g51StopChecking => 'Шалгахаа болих';

  @override
  String get g51CheckWork => 'Миний ажлыг шалгах';

  @override
  String get g51StartOver => 'Дахин эхлэх';

  @override
  String get g51NewRiddle => 'Шинэ оньсого';

  @override
  String get g51ClassicLine => 'Сонгодог оньсого · 5 байшин';

  @override
  String g51SizeLine(Object level, Object houses) {
    return '$level оньсого · $houses байшин';
  }

  @override
  String get g51Grid => 'Тор';

  @override
  String get g51Clues => 'Сэжүүр';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return '$number-р сэжүүр. $clue';
  }

  @override
  String get g51Contradicts => 'Таны тор үүнтэй зөрчилдөж байна.';

  @override
  String g51House(Object number) {
    return '$number-р байшин';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, $house-р байшин';
  }

  @override
  String get g51UsedTwice => 'хоёр удаа орсон';

  @override
  String get g51Wrong => 'буруу';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return '$who $house-р байшинд амьдардаг.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$a бол $b.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return '$a амьдардаг байшин $b амьдардаг байшингийн яг зүүн талд.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return '$a ба $b хөрш амьдардаг.';
  }

  @override
  String g51Question(Object who) {
    return '$who хэн бэ?';
  }

  @override
  String get g51ClassicQuestion => 'Загас хэнийх вэ?';

  @override
  String get g51Classic1 => 'Англи хүн улаан байшинд амьдардаг.';

  @override
  String get g51Classic2 => 'Швед хүн нохой тэжээдэг.';

  @override
  String get g51Classic3 => 'Дани хүн цай уудаг.';

  @override
  String get g51Classic4 => 'Ногоон байшин цагаан байшингийн яг зүүн талд.';

  @override
  String get g51Classic5 => 'Ногоон байшингийн эзэн кофе уудаг.';

  @override
  String get g51Classic6 => 'Marlboro татдаг хүн шувуу тэжээдэг.';

  @override
  String get g51Classic7 => 'Шар байшингийн эзэн Dunhill татдаг.';

  @override
  String get g51Classic8 => 'Дунд байшингийн эр сүү уудаг.';

  @override
  String get g51Classic9 => 'Норвеги хүн эхний байшинд амьдардаг.';

  @override
  String get g51Classic10 => 'Blend татдаг эр муур тэжээдэг хүний хөрш.';

  @override
  String get g51Classic11 => 'Морь тэжээдэг эр Dunhill татдаг хүний хөрш.';

  @override
  String get g51Classic12 => 'BlueMaster татдаг хүн шар айраг уудаг.';

  @override
  String get g51Classic13 => 'Герман хүн Prince татдаг.';

  @override
  String get g51Classic14 => 'Норвеги хүн хөх байшингийн хөрш.';

  @override
  String get g51Classic15 => 'Blend татдаг хүн ус уудаг хөрштэй.';

  @override
  String get g51CatNationality => 'Үндэс';

  @override
  String get g51CatColour => 'Өнгө';

  @override
  String get g51CatPet => 'Тэжээвэр';

  @override
  String get g51CatDrink => 'Ундаа';

  @override
  String get g51CatHobby => 'Хобби';

  @override
  String get g51CatSmoke => 'Тамхи';

  @override
  String get g51VBrit => 'Англи';

  @override
  String get g51VSwede => 'Швед';

  @override
  String get g51VDane => 'Дани';

  @override
  String get g51VNorwegian => 'Норвеги';

  @override
  String get g51VGerman => 'Герман';

  @override
  String get g51VItalian => 'Итали';

  @override
  String get g51VRed => 'Улаан';

  @override
  String get g51VGreen => 'Ногоон';

  @override
  String get g51VWhite => 'Цагаан';

  @override
  String get g51VYellow => 'Шар';

  @override
  String get g51VBlue => 'Хөх';

  @override
  String get g51VOrange => 'Улбар шар';

  @override
  String get g51VDog => 'Нохой';

  @override
  String get g51VCat => 'Муур';

  @override
  String get g51VBird => 'Шувуу';

  @override
  String get g51VHorse => 'Морь';

  @override
  String get g51VFish => 'Загас';

  @override
  String get g51VRabbit => 'Туулай';

  @override
  String get g51VTea => 'Цай';

  @override
  String get g51VCoffee => 'Кофе';

  @override
  String get g51VMilk => 'Сүү';

  @override
  String get g51VJuice => 'Шүүс';

  @override
  String get g51VWater => 'Ус';

  @override
  String get g51VCocoa => 'Какао';

  @override
  String get g51VBeer => 'Шар айраг';

  @override
  String get g51VChess => 'Шатар';

  @override
  String get g51VPainting => 'Зураг';

  @override
  String get g51VGardening => 'Цэцэрлэг';

  @override
  String get g51VCycling => 'Дугуй';

  @override
  String get g51VMusic => 'Хөгжим';

  @override
  String get g51VReading => 'Унших';

  @override
  String get g51PBrit => 'англи хүн';

  @override
  String get g51PSwede => 'швед хүн';

  @override
  String get g51PDane => 'дани хүн';

  @override
  String get g51PNorwegian => 'норвеги хүн';

  @override
  String get g51PGerman => 'герман хүн';

  @override
  String get g51PItalian => 'итали хүн';

  @override
  String get g51PRed => 'улаан байшингийн хүн';

  @override
  String get g51PGreen => 'ногоон байшингийн хүн';

  @override
  String get g51PWhite => 'цагаан байшингийн хүн';

  @override
  String get g51PYellow => 'шар байшингийн хүн';

  @override
  String get g51PBlue => 'хөх байшингийн хүн';

  @override
  String get g51POrange => 'улбар шар байшингийн хүн';

  @override
  String get g51PDog => 'нохойн эзэн';

  @override
  String get g51PCat => 'муурны эзэн';

  @override
  String get g51PBird => 'шувууны эзэн';

  @override
  String get g51PHorse => 'морины эзэн';

  @override
  String get g51PFish => 'загасны эзэн';

  @override
  String get g51PRabbit => 'туулайн эзэн';

  @override
  String get g51PTea => 'цай уугч';

  @override
  String get g51PCoffee => 'кофе уугч';

  @override
  String get g51PMilk => 'сүү уугч';

  @override
  String get g51PJuice => 'шүүс уугч';

  @override
  String get g51PWater => 'ус уугч';

  @override
  String get g51PCocoa => 'какао уугч';

  @override
  String get g51PChess => 'шатарчин';

  @override
  String get g51PPainting => 'зураач';

  @override
  String get g51PGardening => 'цэцэрлэгч';

  @override
  String get g51PCycling => 'дугуйчин';

  @override
  String get g51PMusic => 'хөгжимчин';

  @override
  String get g51PReading => 'уншигч';

  @override
  String get commonClearCell => 'Нүдийг цэвэрлэх';

  @override
  String get commonPickCellFirst => 'эхлээд нүд сонгоно уу';

  @override
  String get commonRepeated => 'давхцсан';

  @override
  String commonNumberButton(Object number) {
    return '$number тоо';
  }

  @override
  String commonNumberCell(Object number) {
    return 'тоо $number';
  }

  @override
  String get g52Objective =>
      'Мөр, багана, хүрээлсэн муж бүрд хоёр од байрлуул.';

  @override
  String get g52Rule1 =>
      'Нүдийг нэг дарвал од, дахин дарвал хассан тэмдэг, дахиад дарвал арилна.';

  @override
  String get g52Rule2 => 'Хоёр од хүрэлцэж болохгүй — диагоналиар ч.';

  @override
  String get g52Rule3 => 'Мөр, багана, муж бүр яг хоёр од авна, илүүгүй.';

  @override
  String get g52Rule4 => 'Цэгүүд зөвхөн таны тэмдэглэл; дүрэмд нөлөөлөхгүй.';

  @override
  String get g52Tip1 =>
      'Хоёр мөрөнд шахагдсан муж хоёуланг ашиглах тул тэр мөрүүдийн бусад бүх нүд хасагдана.';

  @override
  String get g52Tip2 =>
      'Мөр хоёр одтой болмогц үлдсэнийг хас — энэ ихэвчлэн хөрш мужийг шийднэ.';

  @override
  String get g52Tip3 =>
      'Од эргэн тойрны бүх найман нүдийг хасдаг нь талбайн хамгийн хүчтэй ганц дүгнэлт.';

  @override
  String get g52AllStars => 'Мөр, багана, муж бүр хоёр одтой.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count од дүрэм зөрчсөн.',
      one: '$count од дүрэм зөрчсөн.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong => 'Бүх од тавигдсан ч ямар нэг зүйл буруу.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Тавих $count од үлдсэн.',
      one: 'Тавих $count од үлдсэн.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'Тэмдэглэгээг арилгах';

  @override
  String get g52Stars => 'Од';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, $count од',
      one: '$size×$size, $count од',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'Нэг од нээх';

  @override
  String g52Region(Object region) {
    return '$region-р муж';
  }

  @override
  String get g52Star => 'од';

  @override
  String get g52RuledOut => 'хассан';

  @override
  String get g53Objective =>
      'Мөр, баганын хажуух тоо мөнгөн устай нүдний тоотой таарахаар термометр бүрийг дүүргэ.';

  @override
  String get g53Rule1 =>
      'Мөнгөн ус дугуй үзүүрээс дээш өгсөж, хэзээ ч зай үлдээхгүй.';

  @override
  String get g53Rule2 =>
      'Нүдийг дарж тэр хүртэл дүүргэ; дахин дарж түүнээс доош хоосол.';

  @override
  String get g53Rule3 =>
      'Термометр хоосон, оройдоо дүүрсэн эсвэл дундаа байж болно.';

  @override
  String get g53Rule4 => 'Талбайн нүд бүр яг нэг термометрт харьяалагдана.';

  @override
  String get g53Tip1 =>
      'Сэжүүр нь өргөнтэйгээ тэнцүү мөр бүрэн дүүрэн байх тул түүнийг огтолсон термометр бүрийн доод хэсгийг тогтооно.';

  @override
  String get g53Tip2 =>
      '0 сэжүүр тэр эгнээний бүх бөмбөлгийг хоосолно — дүүрч чадахгүй бөмбөлгийн дээрх ч мөн адил.';

  @override
  String get g53Tip3 =>
      'Бөмбөлгөөс эхэл: цаашх нүд дүүрэхээс өмнө мөнгөн ус тухайн нүдэнд хүрэх ёстой.';

  @override
  String get g53AllMatch => 'Бүх мөр, багана таарлаа.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count эгнээнд мөнгөн ус хэт их.',
      one: '$count эгнээнд мөнгөн ус хэт их.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count эгнээ таараагүй байна.',
      one: '$count эгнээ таараагүй байна.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'Бүх термометрийг хоослох';

  @override
  String get g53LinesLeft => 'Үлдсэн эгнээ';

  @override
  String get g53FillOne => 'Нэг термометр дүүргэх';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return '$column-р багана $needed хэрэгтэй, $has бий';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return '$row-р мөр $needed хэрэгтэй, $has бий';
  }

  @override
  String g53Thermometer(Object number) {
    return '$number-р термометр';
  }

  @override
  String get g53Bulb => 'бөмбөлөг';

  @override
  String get g53Tip => 'орой';

  @override
  String get g53Middle => 'дунд';

  @override
  String get g53Filled => 'дүүрсэн';

  @override
  String get g54Rule2 => 'Ижил цифр гурав хэвтээ ч, босоо ч дараалж болохгүй.';

  @override
  String get g54Rule5 => 'Будсан цифрүүд өгөгдсөн бөгөөд өөрчлөх боломжгүй.';

  @override
  String get g54Tip1 =>
      '1 1 шиг хос хоёр талдаа 0-ийг албадна — эхлээд эдгээрийг хай.';

  @override
  String get g54Tip2 =>
      'Ижил цифрүүдийн хоорондох зай, 0 _ 0, нөгөө цифрийг авна.';

  @override
  String get g54Tip3 =>
      'Бүгд өдрийн ижил оньсого авдаг тул тайлсан бол маргааш хүртэл тайлагдсан хэвээр.';

  @override
  String get g54DailyDone => 'Өнөөдрийн оньсого дууслаа. Маргааш шинэ.';

  @override
  String get g54Today => 'Өнөөдөр';

  @override
  String get g54Daily => 'Өдөр бүр';

  @override
  String get g54Practice => 'Дасгал';

  @override
  String g54DailyNumber(Object day) {
    return 'Өдрийн #$day';
  }

  @override
  String get g55Objective =>
      'Захын тоо тэр талаас харагдах байшингийн тоотой таарахаар торыг байшингийн өндрөөр бөглө.';

  @override
  String get g55Rule1 =>
      'Мөр, багана бүр 1-ээс торын хэмжээ хүртэлх өндрийг нэг нэг удаа ашиглана.';

  @override
  String get g55Rule2 => 'Өмнө нь өндөр байшин зогсохгүй бол байшин харагдана.';

  @override
  String get g55Rule3 =>
      'Нүдийг дараад өндөр сонгоно. Ижил өндрийг дахин дарвал арилна.';

  @override
  String get g55Rule4 =>
      'Торын гадна тоонууд дотогш харахад харагдах байшинг тоолно.';

  @override
  String get g55Tip1 =>
      '1 сэжүүр гэдэг нь хамгийн өндөр байшин яг тэр захад байна.';

  @override
  String get g55Tip2 =>
      'Торын хэмжээтэй тэнцүү сэжүүр бол эгнээ тогтмол өснө: 1, 2, 3 гэх мэт.';

  @override
  String get g55Tip3 =>
      '4×4 дээр 2 сэжүүр хамгийн өндөр байшинг тэр захын ойрын хоёр нүднээс хасна.';

  @override
  String get g55AllClues => 'Бүх сэжүүр таарлаа.';

  @override
  String get g55HeightRepeated => 'Мөр эсвэл баганад өндөр давтагдсан.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count эгнээ сэжүүртэйгээ таарахгүй.',
      one: '$count эгнээ сэжүүртэйгээ таарахгүй.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'Тэр нүдний өндрийг сонгоно уу.';

  @override
  String g55HeightButton(Object height) {
    return 'Өндөр $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'өндөр $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'Дээд $number-р сэжүүр: $clue харагдана, одоо $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'Доод $number-р сэжүүр: $clue харагдана, одоо $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'Зүүн $number-р сэжүүр: $clue харагдана, одоо $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'Баруун $number-р сэжүүр: $clue харагдана, одоо $visible';
  }

  @override
  String get g55NoMatch => 'таарахгүй';

  @override
  String get g56Objective =>
      'Мөр, багана бүрд утга бүр нэг удаа орж, хоёр нүдний хоорондох бүх тэмдэг биелэхээр торыг бөглө.';

  @override
  String get g56Rule1 =>
      'N×N торын мөр, багана 1-ээс N хүртэлх утга бүрийг нэг удаа ашиглана.';

  @override
  String get g56Rule2 => 'Нүдний хоорондох тэмдэг бага утга руу заана.';

  @override
  String get g56Rule3 =>
      'Нүдийг дараад утга сонгоно. Ижил утгыг дахин дарвал арилна.';

  @override
  String get g56Rule4 =>
      'Зөвхөн зарим нүд өгөгдсөн — тэмдгүүд ихэнх ачааг үүрнэ.';

  @override
  String get g56Tip1 =>
      'Нэг чиглэлтэй тэмдгийн гинж бүх дарааллыг тогтооно: 5×5 дээр a < b < c < d < e зөвхөн 1 2 3 4 5 байна.';

  @override
  String get g56Tip2 =>
      'Тэмдгийн их талын нүд хэзээ ч 1, бага талынх хэзээ ч N байхгүй.';

  @override
  String get g56Tip3 =>
      'Оньсогын бүх тэмдэг хэрэгтэй — нэгийг нь үл тоож болвол хаа нэгтээ алдаа гаргасан.';

  @override
  String get g56AllSigns => 'Бүх тэмдэг биеллээ.';

  @override
  String get g56ValueRepeated => 'Мөр эсвэл баганад утга давтагдсан.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тэмдэг зөрчигдсөн.',
      one: '$count тэмдэг зөрчигдсөн.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'Тэр нүдний утгыг сонгоно уу.';

  @override
  String g56ValueButton(Object value) {
    return 'Утга $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'утга $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return '$row1-р мөр $col1-р багана ба $row2-р мөр $col2-р баганын хоорондох тэмдэг: эхнийх нь бага';
  }

  @override
  String get g56Contradicted => 'зөрчсөн';

  @override
  String get g57Objective =>
      'Тоо бүр дараагийнхтайгаа хүрэлцэхээр 1-ээс эхлэн торыг тоогоор дүүргэ.';

  @override
  String get g57Rule1 =>
      'Хүрэлцэхэд диагональ орох тул тоо найман хөрштэй байж болно.';

  @override
  String get g57Rule2 =>
      'Нүд бүрийг яг нэг удаа ашиглаж, тоо бүр нэг удаа гарна.';

  @override
  String get g57Rule3 =>
      'Нүдийг дараад тоо сонгоно. Ижил тоог дахин дарвал арилна.';

  @override
  String get g57Rule4 => 'Эхний ба сүүлчийн тоо үргэлж өгөгдсөн.';

  @override
  String get g57Tip1 =>
      'Өгөгдсөн тооноос гадагш ажилла — дараагийн тоо зөвхөн түүний хөрш нүдэнд орно.';

  @override
  String get g57Tip2 =>
      'Өгөгдсөн хоёр тоо ойрхон байвал хоорондох нүдийг тоол: зайг яг нөхөх ёстой.';

  @override
  String get g57Tip3 =>
      'Булангийн нүд гуравхан хөрштэй тул гинж ихэвчлэн түүгээр шууд дайрна.';

  @override
  String get g57ChainDone => 'Гинж бүтнээрээ гүйцлээ.';

  @override
  String get g57NumberTwice => 'Тоо нэгээс олон удаа орсон.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тоо дараагийнхтайгаа хүрэхгүй.',
      one: '$count тоо дараагийнхтайгаа хүрэхгүй.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'Тэр нүдний тоог сонгоно уу.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нүд үлдлээ — дараагийнх $next.',
      one: '$count нүд үлдлээ — дараагийнх $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'аль хэдийн тавьсан';

  @override
  String get g57NextNeeded => 'дараагийн хэрэгтэй';

  @override
  String get g57NotTouchingNext => 'дараагийнхтай хүрэхгүй';

  @override
  String get g58Objective =>
      'Тоо бүр дараагийнхтайгаа зэрэгцэхээр 1-ээс эхлэн торыг дүүргэ.';

  @override
  String get g58Rule1 =>
      'Зэрэгцэх гэдэг нь зөвхөн хэвтээ, босоо — диагональ тооцохгүй.';

  @override
  String get g58Tip1 =>
      'Зөвхөн дөрвөн чиглэлтэй тул булангийн нүд хоёр хөрштэй — гинж тэнд эргэнэ.';

  @override
  String get g58Tip2 =>
      'Зөрүү нь хоёр байгаа өгөгдсөн хоёр тооны хооронд яг нэг нүд байж, хоёуланд хүрнэ.';

  @override
  String get g58Tip3 =>
      'Энэ бол диагональгүй Хидато тул алхам бүр илүү албадмал.';

  @override
  String get g59Objective =>
      'Мөр, багана бүрд цифр нэг удаа орж, хэсэг бүр зорилтдоо хүрэхээр торыг бөглө.';

  @override
  String get g59Rule1 => 'Нүдийг дараад, цифр дарж тавина.';

  @override
  String get g59Rule2 =>
      'Хэсэг бол тод хүрээтэй бүлэг; шошгонд үйлдэл эхэлж бичигдэнэ, жишээ нь +12 эсвэл ×24.';

  @override
  String get g59Rule3 => 'Хасах, хуваах үйлдэл аль ч дарааллаар болно.';

  @override
  String get g59Rule4 => 'Зөвхөн тоотой хэсэг тэр цифрийг л агуулна.';

  @override
  String get g59Tip1 =>
      'Их үржвэртэй хоёр нүдтэй хэсэгт ихэвчлэн ганц хос таарна.';

  @override
  String get g59Tip2 =>
      'Хэсэг ба бараг дүүрсэн мөр огтлолцох газраас эхэл — хэсэг цифрийг нарийсгаж, мөр бусдыг хасна.';

  @override
  String get g59Tip3 =>
      'Калкудоку бол үйлдлийг түрүүлж бичдэг Арифметик тортой ижил оньсого.';

  @override
  String get g60Objective =>
      'Хүрэлцсэн нүдэнд ижил тоогүйгээр муж бүрийг 1-ээс мужийн хэмжээ хүртэл бөглө.';

  @override
  String get g60Rule1 =>
      'Гурван нүдтэй муж 1, 2, 3-ыг тус бүр яг нэг удаа агуулна.';

  @override
  String get g60Rule2 =>
      'Хүрэлцэхэд диагональ орох тул тоо давтагдаж болохгүй найман хөрштэй байж болно.';

  @override
  String get g60Rule4 =>
      'Өгөгдсөн тоонууд тодоор бичигдсэн бөгөөд өөрчлөх боломжгүй.';

  @override
  String get g60Tip1 =>
      'Хамгийн жижиг мужуудаас эхэл. Хоёр нүдтэй муж хоёрхон хувилбартай.';

  @override
  String get g60Tip2 =>
      '1 эргэн тойрны найман нүднээс 1-ийг хасдаг нь ихэвчлэн хөрш мужийг шууд шийднэ.';

  @override
  String get g60Tip3 =>
      'Том муж жижиг мужийг тойрсон газарт жижиг нь ихэвчлэн түрүүлж шийдэгдэнэ.';

  @override
  String get g60AllRegions => 'Бүх муж зөв бөглөгдсөн.';

  @override
  String get g60RepeatedInRegion => 'Нэг мужид тоо давтагдсан.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хос хүрэлцсэн нүд ижил тоотой.',
      one: '$count хос хүрэлцсэн нүд ижил тоотой.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'Тэр мужид 1-ээс $highest хүртэл байна — нэгийг сонго.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нүд үлдлээ.',
      one: '$count нүд үлдлээ.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'энэ мужид хэт том';

  @override
  String g60Region(Object region, Object size) {
    return '$size нүдтэй $region-р муж';
  }

  @override
  String get g61Objective =>
      'Бүх торыг цэг бүрийг тойрсон мужуудад хуваа, муж бүр цэгээ тойрон хагас эргүүлэхэд ижил харагдана.';

  @override
  String get g61Rule1 => 'Нүд бүр яг нэг мужид, муж бүр яг нэг цэгтэй.';

  @override
  String get g61Rule2 =>
      'Муж өөрийн цэгийг тойрон 180° эргүүлэхэд өөрчлөгдөхгүй байх ёстой.';

  @override
  String get g61Rule3 =>
      'Муж холбогдсон байх ёстой — зөвхөн булангаараа хүрсэн нүд холбоотой биш.';

  @override
  String get g61Rule4 =>
      'Нүдийг дарж авч чадах хамгийн ойрын галактикт өг. Дахин дарж бусдыг сольж үз, удаан дарж арилга.';

  @override
  String get g61Tip1 =>
      'Даралт бүр нүд ба түүний толин тусгалыг зэрэг авах тул та үргэлж тэгш хэмтэй хос тавина.';

  @override
  String get g61Tip2 =>
      'Булан, ирмэгээс эхэл. Ирмэгийн ойрын нүд зөвхөн тэр ирмэгийн ойрын цэгт харьяалагдах тул ихэвчлэн ганц сонголттой.';

  @override
  String get g61Tip3 =>
      'Нүдний дунд буй цэг тэр нүдийг ганцаараа эзэмшиж болно; ирмэг, булан дээрх цэг дор хаяж хоёр эсвэл дөрвийг эзэмшинэ.';

  @override
  String get g61AllWhole => 'Бүх галактик бүтэн, тэгш хэмтэй.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count галактик холбогдоогүй.',
      one: '$count галактик холбогдоогүй.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нүд галактиктаа тусгалгүй.',
      one: '$count нүд галактиктаа тусгалгүй.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => 'Бүх нүд эзэмшигдсэн — хэлбэрийг шалга.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Эзэмшүүлэх $count нүд үлдсэн. $galaxy-р галактикийг бөглөж байна.',
      one: 'Эзэмшүүлэх $count нүд үлдсэн. $galaxy-р галактикийг бөглөж байна.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'Хуваарилалтаа арилгах';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count галактик',
      one: '$size×$size · $count галактик',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return '$number-р галактик';
  }

  @override
  String g61GalaxyCell(Object number) {
    return '$number-р галактик';
  }

  @override
  String get g61Unclaimed => 'эзэнгүй';

  @override
  String get g61Dot => 'цэг';

  @override
  String g61OutOfReach(Object number) {
    return '$number-р галактик хүрэхгүй';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сонголт',
      one: '$count сонголт',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'Өнгө бүр нэг холбоотой муж үүсгэж, 2×2 дөрвөлжин нэг өнгөтэй болохгүйгээр нүд бүрийг цайвар эсвэл бараанаар буд.';

  @override
  String get g62Rule1 =>
      'Холбоотой гэдэг нь ирмэгээрээ залгагдсан — буланд хүрэх тооцохгүй.';

  @override
  String get g62Rule2 => 'Нүд бүр аль нэг өнгөтэй болно; хоосон үлдэхгүй.';

  @override
  String get g62Rule3 => 'Нүдийг дарж сольно: хоосон, цайвар, бараан, хоосон.';

  @override
  String get g62Rule4 =>
      'Өгөгдсөн нүднүүд тэмдэглэгдсэн бөгөөд өөрчлөх боломжгүй.';

  @override
  String get g62Tip1 =>
      'Нэг өнгө нь 2×2 блок үүсгэх нүдийг хай. Тэгвэл нөгөө өнгө албадмал.';

  @override
  String get g62Tip2 =>
      'Өнгийг тусгаарлаж болохгүй. Будахад муж хоёр хуваагдах бол нөгөө өнгө байх ёстой.';

  @override
  String get g62Tip3 =>
      'Булан эхлэхэд сайн: булан ба хоёр хөрш нь ихэвчлэн бие биеэ шийднэ.';

  @override
  String get g62AllWhole => 'Хоёр муж бүтэн, 2×2 блокгүй.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 2×2 дөрвөлжин нэг өнгөтэй.',
      one: '$count 2×2 дөрвөлжин нэг өнгөтэй.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'Цайвар муж нэгээс олон хэсэгтэй.';

  @override
  String get g62DarkSplit => 'Бараан муж нэгээс олон хэсэгтэй.';

  @override
  String get g62BothSplit => 'Хоёр муж хоёулаа нэгээс олон хэсэгтэй.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Будах $count нүд үлдсэн.',
      one: 'Будах $count нүд үлдсэн.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'Өнгөө арилгах';

  @override
  String get g62Light => 'цайвар';

  @override
  String get g62Dark => 'бараан';

  @override
  String get g62InBlock => 'нэг өнгийн 2×2 дөрвөлжинд';

  @override
  String get g63Objective =>
      'Домино бүрэн багцаар нүүрээрээ тавигдсан ч тэдгээрийн хоорондох зураас алга. Хөрш нүдийг хослуулж бүх доминог ол.';

  @override
  String get g63Rule1 => 'Домино бүр ирмэгээ хуваалцсан хоёр нүд эзэлнэ.';

  @override
  String get g63Rule2 =>
      'Багцын домино бүр яг нэг удаа гарах тул хоёр хос ижил байж болохгүй.';

  @override
  String get g63Rule3 => 'Нүд бүр яг нэг домино-д харьяалагдана.';

  @override
  String get g63Rule4 =>
      'Нэг нүдийг дараад хөршийг дарж хослуул; хосолсон нүдийг хоёр дарж салга.';

  @override
  String get g63Tip1 =>
      'Бүх торонд ганцхан гарах тооны хосоос эхэл — тэр доминод ганцхан байр бий.';

  @override
  String get g63Tip2 =>
      'Доорх тооллого ямар домино дутууг харуулна. Цөөн газар гардаг тоог анхаар.';

  @override
  String get g63Tip3 =>
      'Булангийн нүд хоёрхон хөрштэй тул ихэвчлэн эрт шийдэгдэнэ.';

  @override
  String get g63AllFound => 'Бүх домино олдлоо.';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'Та $dominoes-г нэгээс олон удаа ашигласан.';
  }

  @override
  String get g63TapNeighbour => 'Одоо хөрш нүдийг дар.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Олох $count домино үлдсэн.',
      one: 'Олох $count домино үлдсэн.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'Хосыг арилгах';

  @override
  String g63Set(Object range) {
    return '$range багц';
  }

  @override
  String get g63RevealDomino => 'Нэг домино нээх';

  @override
  String g63Domino(Object low, Object high) {
    return 'Домино $low $high';
  }

  @override
  String get g63ToFind => 'олоогүй';

  @override
  String get g63Found => 'олсон';

  @override
  String get g63Paired => 'хосолсон';

  @override
  String get g63Unpaired => 'хосгүй';

  @override
  String get g63Duplicate => 'давхардсан домино';

  @override
  String get g64Objective =>
      'Дугуйнуудаар дайрсан нэг битүү гогцоо зур. Гогцоо хөрш нүдний хооронд явж, өөрийгөө огтлохгүй, бүх нүдээр дайрах албагүй.';

  @override
  String get g64Rule1 =>
      'Цагаан дугуй: гогцоо шулуун өнгөрч, хоёр талын нүдний дор хаяж нэгэнд эргэнэ.';

  @override
  String get g64Rule2 =>
      'Хар дугуй: гогцоо дугуй дээр эргэж, хоёр талын нүдээр шулуун явна.';

  @override
  String get g64Rule3 =>
      'Хөрш хоёр нүдний хооронд дарж тэр хэсгийг зурах эсвэл арилгана.';

  @override
  String get g64Rule4 => 'Дугуй бүр гогцоо дээр байх ёстой.';

  @override
  String get g64Tip1 =>
      'Торын ирмэг дээрх хар дугуй нэг л янзаар эргэх тул тэндээс эхэл.';

  @override
  String get g64Tip2 =>
      'Зэрэгцсэн хоёр цагаан дугуй шулуун байх тул гогцоо хоёуланг дайран шулуун явж, цаана нь эргэнэ.';

  @override
  String get g64Tip3 =>
      'Хар дугуйд тал бүрд хоёр нүдний шулуун зай хэрэгтэй тул явах чиглэлдээ ирмэгийн хажууд байх боломжгүй.';

  @override
  String get g64AllDone => 'Нэг гогцоо, бүх дугуй биеллээ.';

  @override
  String get g64TapBetween => 'Хоёр нүдний хооронд дарж хэсэг зур.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нүдэнд хоёроос олон хэсэг байна.',
      one: '$count нүдэнд хоёроос олон хэсэг байна.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count задгай үзүүр — гогцоо битүүрэх ёстой.',
      one: '$count задгай үзүүр — гогцоо битүүрэх ёстой.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дугуй биелээгүй.',
      one: '$count дугуй биелээгүй.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хэсэг зурсан.',
      one: '$count хэсэг зурсан.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'Гогцоог арилгах';

  @override
  String get g64Circles => 'Дугуй';

  @override
  String get g64RevealSegment => 'Нэг хэсэг нээх';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return '$row1-р мөр $col1-р багана ба $row2-р мөр $col2-р баганын хоорондох хэсэг';
  }

  @override
  String get g64Drawn => 'зурсан';

  @override
  String get g65Objective =>
      'Тоотой булан бүрд яг тийм тооны будсан нүд хүрч, будаагүй бүх нүд холбоотой байхаар зарим нүдийг буд.';

  @override
  String get g65Rule1 =>
      'Тоо нүдэнд биш буланд байх ба тэр булангийн эргэн тойрны нүдийг тоолно — дотор дөрөв, ирмэгт хоёр, торын буланд нэг.';

  @override
  String get g65Rule2 =>
      'Будаагүй нүднүүд горхи үүсгэх ба нэг бүхэл байх ёстой: ирмэгээрээ залгагдсан, буланд биш.';

  @override
  String get g65Rule3 => 'Нүдийг дарж сольно: хоосон, будсан, цэвэр, хоосон.';

  @override
  String get g65Rule4 =>
      'Нүдийг цэвэр гэж тэмдэглэх нь өөртөө тэмдэглэл бөгөөд горхийг эдгээрээр шүүнэ.';

  @override
  String get g65Tip1 => '0 эргэн тойрны бүх нүдийг шууд шийднэ, 4 ч мөн адил.';

  @override
  String get g65Tip2 =>
      'Торын булан нэг нүдтэй хүрэлцэх тул тоо нь шууд тэр нүдний хариу.';

  @override
  String get g65Tip3 =>
      'Будсан диагоналийг ажигла: зөвхөн буланд уулзсан хоёр нүд горхийг холбохгүй тул диагональ түүнийг хоёр хуваана.';

  @override
  String get g65AllDone => 'Бүх булан таарч, горхи бүтэн.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count булан одоо биелэх боломжгүй.',
      one: '$count булан одоо биелэх боломжгүй.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'Горхи нэгээс олон хэсэгтэй.';

  @override
  String get g65AllDecided => 'Бүх нүд шийдэгдсэн — булангуудыг шалга.';

  @override
  String get g65ClearShading => 'Будалтаа арилгах';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return '$row, $col булан: $value';
  }

  @override
  String get g65CannotSatisfy => 'биелэх боломжгүй';

  @override
  String get g65Clear => 'цэвэр';

  @override
  String get g65BesideBroken => 'биелэх боломжгүй булангийн хажууд';

  @override
  String get commonTurn => 'Эргүүлэх';

  @override
  String get commonFlip => 'Хөрвүүлэх';

  @override
  String get commonPickPieceFirst => 'Эхлээд дүрс сонгоно уу.';

  @override
  String get commonPieceNoFit => 'Тэр дүрс энд багтахгүй.';

  @override
  String commonPiece(Object name) {
    return '$name дүрс';
  }

  @override
  String get commonInTray => 'тавиур дээр';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'талбайн $row-р мөр, $col-р баганад';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'эргэлт $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return '$total дүрсээс $placed-г тавьсан.';
  }

  @override
  String get g66Objective =>
      'Тоо бүрийг тойруулан тооны хэмжээтэй тэгш өнцөгт буд, будаагүй ус нэг бүхэл үлдэнэ.';

  @override
  String get g66Rule1 =>
      'Будсан блок бүр яг нэг тоотой тэгш өнцөгт, талбай нь тэр тоотой тэнцүү.';

  @override
  String get g66Rule2 => 'Будсан хоёр тэгш өнцөгт буланд ч хүрэхгүй.';

  @override
  String get g66Rule3 => 'Будаагүй нүднүүд ирмэгээрээ бүгд холбогдох ёстой.';

  @override
  String get g66Rule4 => 'Ямар ч 2×2 блок бүхэлдээ будаагүй байж болохгүй.';

  @override
  String get g66Rule5 => 'Нүдийг дарж сольно: хоосон, ус, будсан, хоосон.';

  @override
  String get g66Tip1 => '1 өөрөө тэгш өнцөгт тул эргэн тойрны бүх нүд ус.';

  @override
  String get g66Tip2 =>
      '2×2 хориглох дүрэм л гол ажлыг хийнэ: 2×2 ус гарах бол тэгш өнцөгт түүн рүү орох ёстой.';

  @override
  String get g66Tip3 =>
      'Ирмэгийн ойрын тоонд боломжтой хэлбэр цөөн — захаас нэг нүдний зайтай 6 зөвхөн 2×3 байна.';

  @override
  String get g66AllDone => 'Бүх тэгш өнцөгт таарч, ус бүтэн.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 2×2 блок бүхэлдээ ус.',
      one: '$count 2×2 блок бүхэлдээ ус.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'Будсан блок тэгш өнцөгт биш байна.';

  @override
  String get g66WrongNumber => 'Будсан блок тоотойгоо таарахгүй.';

  @override
  String get g66CornerTouch => 'Будсан хоёр блок буланд уулзаж байна.';

  @override
  String get g66WaterSplit => 'Ус нэгээс олон хэсэгтэй.';

  @override
  String get g66AllDecided => 'Бүх нүд шийдэгдсэн — тэгш өнцөгтүүдийг шалга.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Шийдэх $count нүд үлдлээ.',
      one: 'Шийдэх $count нүд үлдлээ.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'ус';

  @override
  String get g67Objective =>
      'Үлдсэн цагаан хэсэг бүр тэгш өнцөгт — шулуун эсвэл 45° хазайсан — байхаар цагаан нүдэнд хар гурвалжин тавь.';

  @override
  String get g67Rule1 =>
      'Гурвалжин нүдний талыг булангаас булан руу хуваана. Нүд бүрд нэгээс илүүгүй.';

  @override
  String get g67Rule2 =>
      'Хар хананы тоо шууд хажуугийн нүднүүд дэх гурвалжныг тоолно.';

  @override
  String get g67Rule3 =>
      'Нүдний булангийн ойр дарж тэр буланд гурвалжин тавь; ижил буланг дахин дарж аваарай.';

  @override
  String get g67Rule4 =>
      'Нүдний дунд дарж цэг тавь — тэнд гурвалжин байхгүй гэсэн өөртөө тэмдэглэл.';

  @override
  String get g67Tip1 => '0 гэдэг нь хажуугийн бүх нүд бүрэн цагаан үлдэнэ.';

  @override
  String get g67Tip2 =>
      'Хазайсан тэгш өнцөгт хүрээгээрээ гурвалжнаас бүтнэ — дөрөв нь хамгийн жижиг ромб болно.';

  @override
  String get g67Tip3 =>
      'Цагаан булан хэзээ ч үзүүртэй байхгүй: хэсэг 45° шаантгаар дуусвал ойр орчим алдаатай.';

  @override
  String get g67AllDone => 'Бүх цагаан хэсэг тэгш өнцөгт.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тоо одоо биелэх боломжгүй.',
      one: '$count тоо одоо биелэх боломжгүй.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle =>
      'Цагаан хэсэг тэгш өнцөгт байж чадахгүй болсон.';

  @override
  String get g67TapCorner => 'Нүдний буланг дарж гурвалжин тавь.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гурвалжин тавьсан.',
      one: '$count гурвалжин тавьсан.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'Гурвалжныг арилгах';

  @override
  String get g67Triangles => 'Гурвалжин';

  @override
  String g67WallNumbered(Object number) {
    return '$number тоотой хана';
  }

  @override
  String get g67CannotMeet => 'биелэх боломжгүй';

  @override
  String get commonSatisfied => 'биелсэн';

  @override
  String get g67TriNE => 'зүүн хойд буланд гурвалжин';

  @override
  String get g67TriSE => 'зүүн өмнөд буланд гурвалжин';

  @override
  String get g67TriSW => 'баруун өмнөд буланд гурвалжин';

  @override
  String get g67TriNW => 'баруун хойд буланд гурвалжин';

  @override
  String get g67Dotted => 'цэгтэй';

  @override
  String get g67BreaksRectangle => 'тэгш өнцөгтийг эвдэнэ';

  @override
  String get g68Objective =>
      'Дүрсүүдийг талбайд байрлуулж, аль болох удаан эгнээ арилга.';

  @override
  String get g68Rule1 =>
      'Тавиураас дүрсийг талбай руу чир. Эсвэл дүрсийг дараад, дунд нь очих газрыг дар.';

  @override
  String get g68Rule2 => 'Бүх нүд нь дүүрсэн мөр, багана шууд арилна.';

  @override
  String get g68Rule3 =>
      'Дүрсийг эргүүлж болохгүй. Гурвыг бүгдийг тавимагц шинэ гурав ирнэ.';

  @override
  String get g68Rule4 =>
      'Үлдсэн дүрсүүдийн аль нь ч багтахгүй болоход тоглоом дуусна.';

  @override
  String get g68Rule5 =>
      'Тавьсан нүд бүр 1 оноо. Эгнээ 10 оноо, хэдийг зэрэг арилгавал их оноо: хоёрт 30, гуравт 60.';

  @override
  String get g68Tip1 =>
      'Том 3×3 дөрвөлжин ба тавт шулуунд зай үлдээ — тэдэнд хамгийн их зай хэрэгтэй.';

  @override
  String get g68Tip2 => 'Мөр, багана хамт арилгавал хоёр эгнээ гэж тооцно.';

  @override
  String get g68NoRoom => 'Ямар ч дүрс тавих зай алга.';

  @override
  String get g68TapMiddle => 'Дүрсний дунд очих газрыг дар.';

  @override
  String get g68DragHint =>
      'Дүрсийг талбай руу чир, эсвэл дүрсийг дараад нүд дар.';

  @override
  String get g68Lines => 'Эгнээ';

  @override
  String get g68NoRoomBanner => 'Зай алга';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Эцсийн оноо: $score · $count эгнээ',
      one: 'Эцсийн оноо: $score · $count эгнээ',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'дүүрсэн';

  @override
  String g68PieceOf(Object number) {
    return '3-аас $number-р дүрс';
  }

  @override
  String get g68Placed => 'тавьсан';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нүд',
      one: '$count нүд',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return 'өргөн $width, өндөр $height';
  }

  @override
  String get g68FitsNowhere => 'хаана ч багтахгүй';

  @override
  String get g69Objective =>
      'Бараан сүүдрийг долоон хэсгээр яг дүүргэ: хоёр том гурвалжин, дунд гурвалжин, хоёр жижиг гурвалжин, квадрат, параллелограмм.';

  @override
  String get g69Rule1 =>
      'Тавиураас хэсгийг талбай руу чир, эсвэл дараад талбайг дар.';

  @override
  String get g69Rule2 => 'Талбай дээрх хэсгийг чирж зөө. Дарж сонго.';

  @override
  String get g69Rule3 =>
      'Талбайн доорх товчоор сонгосон хэсгийг дөрөвний нэг эргүүл, хөрвүүл эсвэл тавиурт буцаа.';

  @override
  String get g69Rule4 =>
      'Хэсгүүд давхцах, гадагш гарах ёсгүй. Дүрсийг дүүргэх ямар ч байрлал тооцно.';

  @override
  String get g69Tip1 =>
      'Эхлээд хоёр том гурвалжныг тавь — тэд дүрсийн ихэнхийг шийднэ.';

  @override
  String get g69Tip2 => 'Зөвхөн параллелограмм хөрвүүлэхэд өөрчлөгдөнө.';

  @override
  String get g69Tip3 =>
      'Дүрс ердийн зургаас 45° эргэсэн тул сонгодог квадрат булан дээрээ зогсоно.';

  @override
  String get g69Filled => 'Сүүдэр дүүрлээ.';

  @override
  String get g69Overlap => 'Хоёр хэсэг давхцаж байна.';

  @override
  String get g69Spill => 'Хэсэг дүрсээс гарч байна.';

  @override
  String get g69DragHint => 'Хэсгийг сүүдэр рүү чир.';

  @override
  String get g69BackToTray => 'Тавиурт буцаах';

  @override
  String g69Board(Object name, Object covered) {
    return 'Талбай, $name дүрс, 32 хэсгээс $covered хучигдсан';
  }

  @override
  String get g69PieceLarge => 'том гурвалжин';

  @override
  String get g69PieceMedium => 'дунд гурвалжин';

  @override
  String get g69PieceSmall => 'жижиг гурвалжин';

  @override
  String get g69PieceSquare => 'квадрат';

  @override
  String get g69PieceParallelogram => 'параллелограмм';

  @override
  String get g69Square => 'Квадрат';

  @override
  String get g69Rectangle => 'Тэгш өнцөгт';

  @override
  String get g69Triangle => 'Гурвалжин';

  @override
  String get g69Parallelogram => 'Параллелограмм';

  @override
  String get g69Trapezoid => 'Трапец';

  @override
  String get g69House => 'Байшин';

  @override
  String get g69Arrow => 'Сум';

  @override
  String get g69Hexagon => 'Зургаан өнцөгт';

  @override
  String get g69Sailboat => 'Дарвуулт онгоц';

  @override
  String get g69Tent => 'Майхан';

  @override
  String get g69Steps => 'Шат';

  @override
  String get g69Bridge => 'Гүүр';

  @override
  String get g69LetterT => 'Т үсэг';

  @override
  String get g69Boot => 'Гутал';

  @override
  String get g69Rocket => 'Пуужин';

  @override
  String get g69Hourglass => 'Элсэн цаг';

  @override
  String get g69Lamp => 'Чийдэн';

  @override
  String get g69Chevron => 'Шеврон';

  @override
  String get g69Signpost => 'Замын заагуур';

  @override
  String get g69Turtle => 'Яст мэлхий';

  @override
  String get g70Objective =>
      'Бүх арван хоёр пентоминог цоорхой, давхцалгүйгээр тэгш өнцөгтөд багтаа.';

  @override
  String get g70Rule1 =>
      'Тавиураас дүрс сонго. Товчоор эргүүл, хөрвүүл, дараа нь талбай руу чир эсвэл дунд нь очих газрыг дар.';

  @override
  String get g70Rule2 => 'Талбай дээрх дүрсийг дарж буцаан ав.';

  @override
  String get g70Rule3 => 'Талбай бүр яг 60 нүдтэй — тавт арван хоёр дүрс.';

  @override
  String get g70Rule4 =>
      'Цаг эхний дүрсээр эхэлнэ. Талбай бүрийн шилдэг хугацааг хадгална.';

  @override
  String get g70Tip1 => 'Эхлээд булан, ирмэгийг дүүргэ; X ба U тэнд таарахгүй.';

  @override
  String get g70Tip2 =>
      'Таваар хуваагддаггүй тооны битүү цоорхойг хэзээ ч дүүргэж болохгүй — дүрсүүдээ дуусгах боломжгүй бол зөвлөгөө хэлнэ.';

  @override
  String get g70Tip3 => '3×20 хоёрхон хариутай. 6×10 нь 2,339.';

  @override
  String get g70NoAnswer =>
      'Эдгээр дүрс бүгд үлдэх боломжгүй — ямар ч хариунд багтахгүй.';

  @override
  String get commonHintTimeout =>
      'Зөвлөгөө амжиж олдсонгүй. Дахин оролдоно уу.';

  @override
  String get g70AllFit => 'Арван хоёр дүрс бүгд багтлаа.';

  @override
  String get g70TurnHint =>
      'Эргүүл эсвэл хөрвүүл, дараа нь чир эсвэл очих газрыг дар.';

  @override
  String commonLevelNumber(Object number) {
    return '$number-р түвшин';
  }

  @override
  String get commonLevelPrevious => 'Өмнөх түвшин';

  @override
  String get commonLevelNext => 'Дараагийн түвшин';

  @override
  String get commonRestartDeal => 'Энэ тараалтыг дахин эхлэх';

  @override
  String get commonPar => 'Пар';

  @override
  String commonParIs(Object par) {
    return 'Пар: $par.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'Төгс тайллаа — пар: $par.';
  }

  @override
  String get commonColorTeal => 'Ногоон хөх';

  @override
  String get commonColorIndigo => 'Индиго';

  @override
  String get commonColorBrown => 'Бор';

  @override
  String get commonColorSilver => 'Мөнгөлөг';

  @override
  String get g71Objective => 'Хоолой бүр нэг өнгөтэй болтол юүл.';

  @override
  String get g71Rule1 =>
      'Хоолойг дараад, юүлэх газрыг дар. Дээд өнгө багтах хэмжээгээрээ юүлэгдэнэ.';

  @override
  String get g71Rule2 => 'Ижил өнгө дээр эсвэл хоосон хоолой руу юүлж болно.';

  @override
  String get g71Rule3 =>
      'Буцаах нь нүүдлийг буцаана. Тараалт бүрийг тайлах боломжтой.';

  @override
  String get g71Tip1 => 'Боломжтой хугацаанд нэг хоолойг хоосон байлга.';

  @override
  String get g71Tip2 =>
      'Гацвал зөвлөгөө байрлалыг тайлах боломжтой эсэхийг хэлнэ.';

  @override
  String get g71BallNoFit => 'Бөмбөг тэнд орохгүй.';

  @override
  String get g71PourNoFit => 'Тэнд юүлэх боломжгүй.';

  @override
  String get g71DeadEnd => 'Энэ байрлалыг тайлах боломжгүй — нүүдэл буцаа.';

  @override
  String get g71AllSorted => 'Бүх хоолой ангилагдлаа.';

  @override
  String get g71NoMoves => 'Нүүдэл алга — буцаах эсвэл дахин эхлэх.';

  @override
  String get g71TapBallTarget => 'Дээд бөмбөг очих газрыг дар.';

  @override
  String get g71TapPourTarget => 'Юүлэх газрыг дар.';

  @override
  String get g71TapTube => 'Хоолойг дараад, дээд өнгийг зөөх хоолойг дар.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нүүдлээр ангиллаа',
      one: '$count нүүдлээр ангиллаа',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return '$count-оос $number-р хоолой';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'доороос дээш: $colours';
  }

  @override
  String get g71Complete => 'бэлэн';

  @override
  String get g72Objective => 'Түвшин бүрд хоолой бүр нэг өнгөтэй болтол юүл.';

  @override
  String get g72Rule3 =>
      'Түвшин бүр тогтсон оньсого — эхэндээ зургаан өнгө, эцэст нь арван хоёр. Бүгдийг тайлах боломжтой.';

  @override
  String get g72Tip1 => 'Эрт нэг хоолойг нэг өнгөөр дүүргэ: бусдад зай гарна.';

  @override
  String get g72Tip2 =>
      'Байрлалыг тайлах боломжтой эсэхийг зөвлөгөөгөөр шалга.';

  @override
  String get g73Objective => 'Хоолой бүр нэг өнгөтэй болтол бөмбөг зөө.';

  @override
  String get g73Rule1 =>
      'Хоолойг дараад, дээд бөмбөг очих газрыг дар. Нэг удаад нэг бөмбөг зөөнө.';

  @override
  String get g73Rule2 =>
      'Бөмбөг ижил өнгийн бөмбөг дээр эсвэл хоосон хоолойд орно.';

  @override
  String get g73Tip1 =>
      'Нэг нэгээр зөөх нь юүлэхээс олон нүүдэл авна — нөөц хоолойг дүүргэхээс өмнө дарааллаа төлөвлө.';

  @override
  String get g74Objective => 'Төвийн нүхэнд нэг гадас үлдтэл үсэрч яв.';

  @override
  String get g74Rule1 =>
      'Гадсыг дараад, дээш, доош, зүүн, баруун хоёр алхам зайтай хоосон нүхийг дар. Давсан гадас хасагдана.';

  @override
  String get g74Rule2 =>
      'Үсрэлт дуусахад тоглоом дуусна. Төвд нэг гадас үлдвэл төгс; цөөн үлдэх тусам сайн.';

  @override
  String get g74Rule3 => 'Буцаах нь үсрэлтийг буцаана.';

  @override
  String get g74Tip1 => 'Дундаас өмнө загалмайн гаруудыг цэвэрлэ.';

  @override
  String get g74Tip2 =>
      'Гарын буланд үлдсэн гадсанд дахин хэзээ ч хүрч чадахгүй.';

  @override
  String get g74NoJump => 'Тэр гадас үсрэх боломжгүй.';

  @override
  String get g74BadJump => 'Гадас нэг хөршийг давж хоосон нүхэнд буух ёстой.';

  @override
  String get g74DeadEnd => 'Энэ байрлалаас дуусгах боломжгүй — үсрэлт буцаа.';

  @override
  String get g74HintTimeout =>
      'Эндээс зөвлөгөө амжиж олдсонгүй. Буцаагаад дахин оролд.';

  @override
  String get g74Solved => 'Зорилтот нүхэнд нэг гадас үлдлээ.';

  @override
  String get g74NotOnFinish => 'Нэг гадас үлдсэн ч зорилтот нүхэнд биш.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Үсрэлт алга. $count гадас үлдсэн.',
      one: 'Үсрэлт алга. $count гадас үлдсэн.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'Тодруулсан нүхийг дарж үсэр.';

  @override
  String get g74TapPeg => 'Гадсыг дараад, үсрэх нүхийг дар.';

  @override
  String get g74Pegs => 'Гадас';

  @override
  String get g74Jumps => 'Үсрэлт';

  @override
  String g74LeftCount(Object count) {
    return '$count үлдсэн';
  }

  @override
  String get g74SolvedBang => 'Тайллаа!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гадас үлдсэн',
      one: '$count гадас үлдсэн',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'Сүүлчийн гадас зорилтот нүхэнд зогслоо.';

  @override
  String get g74UndoTryAnother => 'Буцаагаад өөрөөр оролдоорой.';

  @override
  String get g74NextPattern => 'Дараагийн хээ';

  @override
  String get g74PatternPrevious => 'Өмнөх хээ';

  @override
  String get g74PatternNext => 'Дараагийн хээ';

  @override
  String get g74Peg => 'гадас';

  @override
  String get g74FinishHole => 'зорилтот нүх';

  @override
  String get g74CanLand => 'энд бууж болно';

  @override
  String get g75Objective => 'Хээ бүрийг ромбын төвд нэг гадас үлдтэл цэвэрлэ.';

  @override
  String get g75Rule2 =>
      'Түвшин бүр өөр хээнээс эхэлнэ. Дунд байгаа цагирагт нүхэнд сүүлчийн гадас зогсох ёстой.';

  @override
  String get g75Rule3 =>
      'Буцаах нь үсрэлтийг буцаана. Бүх хээг тайлах боломжтой.';

  @override
  String get g75Tip1 =>
      'Гаднаас дотогш ажилла: төвөөс хол гадас буцаж очиход хамгийн их тусламж хэрэгтэй.';

  @override
  String get g75Tip2 => 'Байрлалыг дуусгах боломжгүй болсныг зөвлөгөө хэлнэ.';

  @override
  String get g75Cross => 'Крест';

  @override
  String get g75LowCross => 'Намхан крест';

  @override
  String get g75LongCross => 'Урт крест';

  @override
  String get g75Plus => 'Нэмэх';

  @override
  String get g75Tee => 'Т';

  @override
  String get g75Arrow => 'Сум';

  @override
  String get g75Fountain => 'Оргилуур';

  @override
  String get g75Ring => 'Бөгж';

  @override
  String get g75Pyramid => 'Пирамид';

  @override
  String get g75Hourglass => 'Элсэн цаг';

  @override
  String get g75Window => 'Цонх';

  @override
  String get g75Diamond => 'Ромб';

  @override
  String get g75Square => 'Квадрат';

  @override
  String get g76Objective =>
      'Улаан машин баруун талын гарцаар гарахаар бусад машиныг замаас нь холдуул.';

  @override
  String get g76Rule1 =>
      'Машинууд зөвхөн өөрийн эгнээгээр урагш, хойш гулсана.';

  @override
  String get g76Rule2 =>
      'Машиныг чирж гулсуул, эсвэл дараад эгнээний нүдийг дар.';

  @override
  String get g76Rule3 =>
      'Нэг нүүдэл бол хэр хол ч нэг гулсалт. Пар бол түвшинд шаардлагатай хамгийн цөөн нүүдэл.';

  @override
  String get g76Tip1 =>
      'Арагш бод: улааныг хаасан машин хөдлөхөөс өмнө юу хөдлөх ёстой вэ?';

  @override
  String get g76Tip2 =>
      'Зөвлөгөө үргэлж хамгийн богино шийдлийн эхний нүүдлийг өгнө.';

  @override
  String get g76CarBlocked =>
      'Тэр машины урд хаалттай. Ухраах эсвэл зам чөлөөл.';

  @override
  String get g76BlockNoSlide => 'Тэр блок тийш гулсахгүй.';

  @override
  String get g76WayOut => 'Гарах зам чөлөөтэй!';

  @override
  String get g76LotEmpty => 'Зогсоол хоосон!';

  @override
  String get g76DragCar => 'Машиныг эгнээгээр нь чир, эсвэл дараад нүд дар.';

  @override
  String get g76DragBlock => 'Блокыг эгнээгээр нь чир, эсвэл дараад нүд дар.';

  @override
  String get g76TapLane => 'Эгнээний нүдийг дарж тийш гулсуул.';

  @override
  String g76TapCar(Object count) {
    return 'Машиныг дарж урагш явуул эсвэл чир. $count үлдсэн.';
  }

  @override
  String get g76FacingRight => 'баруун тийш харсан';

  @override
  String get g76FacingLeft => 'зүүн тийш харсан';

  @override
  String get g76FacingDown => 'доош харсан';

  @override
  String get g76FacingUp => 'дээш харсан';

  @override
  String get g76LyingAcross => 'хэвтээ';

  @override
  String get g76StandingUp => 'босоо';

  @override
  String g76Target(Object letter) {
    return 'Зорилт $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'Машин $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return '$row1-р мөр $col1-р баганаас $row2-р мөр $col2-р багана хүртэл';
  }

  @override
  String get g77Objective =>
      'Улаан блок баруун талын нүхээр гулсан гарахаар модон блокуудыг гулсуул.';

  @override
  String get g77Rule1 =>
      'Урт блок зүүн, баруун; өндөр блок дээш, доош гулсана.';

  @override
  String get g77Rule2 =>
      'Блокыг чирж гулсуул, эсвэл дараад эгнээний нүдийг дар.';

  @override
  String get g77Rule3 =>
      'Нэг нүүдэл бол хэр хол ч нэг гулсалт. Пар бол түвшинд шаардлагатай хамгийн цөөн нүүдэл.';

  @override
  String get g77Tip1 =>
      'Улаан блокыг хаасан блокыг ол, дараа нь түүнийг юу хааж буйг асуу.';

  @override
  String get g77Tip2 => 'Гучин түвшин: хоёр нүүдлээс хорин тав хүртэл.';

  @override
  String get g78Objective => 'Бүх машиныг зогсоолоос гарга.';

  @override
  String get g78Rule1 =>
      'Ирмэг хүртэл замд юу ч байхгүй бол машин урагшаа — гэрэл нь харсан чиг рүү — гарна.';

  @override
  String get g78Rule2 =>
      'Машиныг дарвал чадах хэрээрээ урагш явж, зам чөлөөтэй бол гарна. Машиныг чирж ухраах эсвэл эгнээгээр нь зөөнө.';

  @override
  String get g78Rule3 =>
      'Нэг нүүдэл бол нэг явалт эсвэл гулсалт. Пар бол шаардлагатай хамгийн цөөн нүүдэл.';

  @override
  String get g78Tip1 =>
      'Урдаа хаалттай машин хөндлөн машиныг өнгөрүүлэхээр ухрах хэрэгтэй байж болно.';

  @override
  String get g78Tip2 => 'Хоосон эгнээ рүү харсан машин үргэлж эхэлж явж болно.';

  @override
  String get g79Objective =>
      'Хүрэлцэх ирмэг бүр таарч, хавтгай ирмэгүүд гадна тал бүхэлдээ байхаар хэсгүүдийг байрлуулж эргүүл.';

  @override
  String get g79Rule1 =>
      'Хэсгийг дарж цагийн зүүний дагуу дөрөвний нэг эргүүл.';

  @override
  String get g79Rule2 =>
      'Хэсгийг өөр дээр чирж соль — эсвэл удаан дараад очих газрыг дар.';

  @override
  String get g79Rule3 => 'Өнгө, тэмдэг ижил бол ирмэг таарна.';

  @override
  String get g79Tip1 =>
      'Хоёр хавтгай ирмэгтэй нь булан; нэг хавтгайтай нь тал.';

  @override
  String get g79Tip2 => 'Эхлээд хүрээг барь, дараа нь дотогш ажилла.';

  @override
  String get g79RedCircle => 'улаан дугуй';

  @override
  String get g79BlueTriangle => 'хөх гурвалжин';

  @override
  String get g79YellowSquare => 'шар квадрат';

  @override
  String get g79GreenDiamond => 'ногоон ромб';

  @override
  String get g79Flat => 'хавтгай';

  @override
  String get g79AllMatch => 'Бүх ирмэг таарлаа.';

  @override
  String get g79TapWhere => 'Энэ хэсэг очих газрыг дар.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ирмэг таарахгүй.',
      one: '$count ирмэг таарахгүй.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хээтэй ирмэг хүрээнд байна.',
      one: '$count хээтэй ирмэг хүрээнд байна.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'Дарж эргүүл, чирж соль.';

  @override
  String get g79HideMismatches => 'Таараагүйг нуух';

  @override
  String get g79ShowMismatches => 'Таараагүйг харах';

  @override
  String get g79PlacePiece => 'Нэг хэсэг тавих';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'дээд ирмэг $north, баруун $east, доод $south, зүүн $west бүхий хэсэг';
  }

  @override
  String get g79PickedUp => 'авсан';

  @override
  String get g80Objective => 'Лазер бүх байг дайрахаар толь тавь.';

  @override
  String get g80Rule1 =>
      'Хоосон нүдийг дарж толь тавь; дахин дарж эргүүл, гурав дахиад дарж ав.';

  @override
  String get g80Rule2 => 'Түвшин бүр яг хэрэгтэй тооны толь өгнө — илүүгүй.';

  @override
  String get g80Rule3 =>
      'Хана туяаг зогсооно. Саарал толь хөдлөхгүй. Бай туяаг нэвтрүүлнэ.';

  @override
  String get g80Tip1 => 'Туяаг сүүлчийн байнаас нь буцаан мөрд.';

  @override
  String get g80Tip2 => 'Хөдөлгөөнгүй толь таны нэг толийг хэмнэж чадна.';

  @override
  String get g80NoMirrors => 'Толь үлдсэнгүй — тавьсан нэгээ зөө.';

  @override
  String get g80AllLit => 'Бүх бай гэрэлтлээ.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: '$all байнаас $lit гэрэлтсэн.',
      one: '$all байнаас $lit гэрэлтсэн.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'Толь';

  @override
  String get g80Lit => 'Гэрэлтсэн';

  @override
  String get g80Target => 'бай';

  @override
  String get g80TargetLit => 'гэрэлтсэн';

  @override
  String get g80YourMirror => 'таны толь';

  @override
  String get g80FixedMirror => 'хөдөлгөөнгүй толь';

  @override
  String get commonRestartPuzzle => 'Энэ оньсогыг дахин эхлэх';

  @override
  String commonRowNumber(Object number) {
    return '$number-р мөр';
  }

  @override
  String get commonColorAmber => 'Хув шар';

  @override
  String get g81Objective =>
      'Аль болох цөөн лазераар хайрцагт нуусан толийг ол.';

  @override
  String get g81Rule1 =>
      'Захын нүхийг дарж лазер цацна. Орсон ба гарсан газрыг ижил тоогоор тэмдэглэнэ.';

  @override
  String get g81Rule2 =>
      'Нүдийг дарж толь тэмдэглэ: / дараа нь \\ дараа нь хоосон.';

  @override
  String get g81Rule3 =>
      'Олсон гэж бодвол «Шалгах»-ыг дар. Бүх лазер жинхэнэ хайрцгаас гардаг шиг таны хайрцгаас гарвал зөв. Буруу шалгалт 5 оноо.';

  @override
  String get g81Tip1 =>
      'Орсны эсрэг талаас гарсан лазер ямар ч толь огтлоогүй.';

  @override
  String get g81Tip2 =>
      'Оноо бол цацсан лазер нэмэх буруу шалгалт — бага нь сайн.';

  @override
  String get g81Top => 'дээд';

  @override
  String get g81Right => 'баруун';

  @override
  String get g81Bottom => 'доод';

  @override
  String get g81Left => 'зүүн';

  @override
  String get g81AlreadyFired =>
      'Аль хэдийн цацсан — тэр лазер мэдэх бүхнээ хэлсэн.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Болоогүй: $count лазер өөрөөр гарна. Үнэ: $cost.',
      one: 'Болоогүй: $count лазер өөрөөр гарна. Үнэ: $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'Та тэднийг оллоо.';

  @override
  String get g81TapPort => 'Захын нүхийг дарж лазер цац.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return '$total тольноос $marked тэмдэглэсэн.';
  }

  @override
  String get g81RestartBox => 'Энэ хайрцгийг дахин эхлэх';

  @override
  String get g81Lasers => 'Лазер';

  @override
  String g81FoundScore(Object score) {
    return '$score оноотойгоор оллоо';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лазер',
      one: '$count лазер',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count буруу шалгалт',
      one: '$count буруу шалгалт',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'Шинэ хайрцаг';

  @override
  String get commonCheck => 'Шалгах';

  @override
  String get g81ShowMirror => 'Нэг толь харуулах';

  @override
  String g81Port(Object side, Object number) {
    return '$side $number-р нүх';
  }

  @override
  String get g81Fire => 'цацах';

  @override
  String g81Shot(Object label) {
    return '$label буудалт';
  }

  @override
  String get g81Mirror => 'толь';

  @override
  String get g81Marked => 'тэмдэгтэй';

  @override
  String get g82Objective =>
      'Мөр, багана бүрд үлдсэн тоонуудын нийлбэр хажуух сэжүүртэй тэнцэхээр, давтагдалгүйгээр тоог дар.';

  @override
  String get g82Rule1 => 'Тоог дарж зурна; дахин дарж буцаана.';

  @override
  String get g82Rule2 => 'Заавал үлдээх тоог удаан дарж дугуйл.';

  @override
  String get g82Rule3 =>
      'Баруун талын сэжүүр мөрийн зорилт; доорх нь баганын. Оньсого бүр яг нэг хариутай.';

  @override
  String get g82Tip1 =>
      'Мөрөнд ижил хоёр цифр байвал дор хаяж нэг нь хасагдана.';

  @override
  String get g82Tip2 =>
      'Тоонуудын нийлбэр сэжүүртэйгээ тэнцсэн мөр бүгдийг нь үлдээнэ.';

  @override
  String get g82AllMet => 'Бүх нийлбэр биелж, давтагдал алга.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Дууссан мөр, баганад $count тоо давтагдсан.',
      one: 'Дууссан мөр, баганад $count тоо давтагдсан.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return '$total нийлбэрээс $met биелсэн.';
  }

  @override
  String get g82HideRepeats => 'Давтагдлыг нуух';

  @override
  String get g82ShowRepeats => 'Давтагдлыг харах';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, зорилт $target, одоо $sum';
  }

  @override
  String get g82CrossedOut => 'зурсан';

  @override
  String get g82Circled => 'дугуйлсан';

  @override
  String get g82RepeatsLine => 'дууссан эгнээнд давтагдсан';

  @override
  String get g83Objective =>
      'Мөр, багана, хүрээлсэн муж бүрд цифр нэг нэг удаа орохоор торыг бөглө.';

  @override
  String get g83Rule1 =>
      'Мужууд жигд бус: тус бүр тод хүрээтэй бөгөөд торын өргөнтэй тэнцүү тооны нүдтэй.';

  @override
  String get g83Rule2 =>
      'Нүдийг дараад цифр дар. Дүрэм зөрчсөн цифр улаан болно.';

  @override
  String get g83Rule3 => 'Оньсого бүр яг нэг хариутай.';

  @override
  String get g83Tip1 =>
      'Мөр, багана руу сунасан муж цифрийг тухайн мөрийн гадна талд нь тогтоож чадна.';

  @override
  String get g83ClearDigits => 'Цифрүүдээ арилгах';

  @override
  String get g83Empty => 'Хоосон';

  @override
  String get g83Dealing => 'Оньсого бэлтгэж байна…';

  @override
  String g83InCage(Object count, Object sum) {
    return '$sum нийлбэртэй $count нүдний хэсэгт';
  }

  @override
  String g83ArrowCircle(Object count) {
    return '$count нүдтэй сумын дугуй';
  }

  @override
  String get g83OnArrow => 'сум дээр';

  @override
  String get g84Objective =>
      'Мөр, багана, хайрцаг бүрд цифр нэг удаа орж, сум бүрийн цифрийн нийлбэр дугуйн цифртэй тэнцэхээр торыг бөглө.';

  @override
  String get g84Rule1 =>
      'Сум дугуйгаас эхэлнэ. Иш дагуух нүднүүдийн нийлбэр дугуйн цифр болно; нэг мөр, багана, хайрцагт биш бол давтагдаж болно.';

  @override
  String get g84Tip1 => 'Дугуй нь сумын ямар ч нэг цифрээс үргэлж их.';

  @override
  String get g84Tip2 =>
      '1–9 тор дээр хоёр нүдтэй сумын дугуй 1, 2 байж болохгүй.';

  @override
  String get g85Objective =>
      'Мөр, багана, хайрцаг бүрд цифр нэг удаа орж, тасархай хүрээтэй хэсэг бүрийн нийлбэр буландах жижиг тоотой тэнцэхээр торыг бөглө.';

  @override
  String get g85Rule1 => 'Хэсэгт цифр давтагдахгүй.';

  @override
  String get g85Rule3 => 'Оньсого бүр яг нэг хариутай, ихэвчлэн өгсөн цифргүй.';

  @override
  String get g85Tip1 =>
      'Мөр, багана, хайрцаг бүрийн нийлбэр ижил: 6×6-д 21, 9×9-д 45.';

  @override
  String get g85Tip2 => '3 нийлбэртэй хоёр нүдний хэсэг зөвхөн 1, 2 агуулна.';

  @override
  String get g86Objective =>
      'Хоёр бэрс нэг мөр, багана, диагональд орохгүйгээр N×N талбайд N бэрс байрлуул — дараа нь бусад бүх аргыг ол.';

  @override
  String get g86Rule1 => 'Нүдийг дарж бэрс тавь; дахин дарж ав.';

  @override
  String get g86Rule2 =>
      'Бие биеэ идэх бэрсүүд улаан болно. Будсан нүднүүд довтлогдож буй.';

  @override
  String get g86Rule3 =>
      'Хэмжээ бүр тогтсон тооны хариутай: 4×4-д 2, 8×8-д 92. Олсон хариу бүр хадгалагдана.';

  @override
  String get g86Tip1 =>
      'Мөр, багана бүрд нэг бэрс — дээд мөрөөс эхлэн доош яв.';

  @override
  String get g86Tip2 => 'Буланд байгаа бэрс бүтэн диагоналийг хаана.';

  @override
  String get g86HintSolved => 'Зөвлөгөөгөөр тайлсан — цуглуулгад нэмээгүй.';

  @override
  String get g86FoundBefore =>
      'Үүнийг өмнө нь олсон. Талбайг цэвэрлээд өөрийг оролд.';

  @override
  String get g86NoAnswer => 'Эдгээр бэрсийг үлдээх хариу алга — нэгийг ав.';

  @override
  String get g86NoAttack => 'Ямар ч бэрс нөгөөгөө идэхгүй.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бэрс довтлогдож буй.',
      one: '$count бэрс довтлогдож буй.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Тавих $count бэрс үлдсэн.',
      one: 'Тавих $count бэрс үлдсэн.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'Довтлогдсон нүдийг нуух';

  @override
  String get g86ShowAttacked => 'Довтлогдсон нүдийг харах';

  @override
  String get g86Queens => 'Бэрс';

  @override
  String get g86NewAnswer => 'Шинэ хариу!';

  @override
  String g86AllFound(Object total, Object size) {
    return '$size×$size-д бүх $total-г оллоо.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return '$size×$size-д $total-аас $found олдсон.';
  }

  @override
  String get g86FindAnother => 'Өөрийг олох';

  @override
  String get g86Clear => 'Арилгах';

  @override
  String get g86Queen => 'бэрс';

  @override
  String get g86UnderAttackState => 'довтлогдож буй';

  @override
  String get g86Attacked => 'довтлогдсон';

  @override
  String get g87Objective =>
      'Морь талбайн нүд бүр дээр яг нэг удаа буухаар хөдөлгө.';

  @override
  String get g87Rule1 =>
      'Эхлэхийн тулд нүдийг дарж морийг тавь. 5×5 дээр зөвхөн тэмдэглэсэн нүднээс аялал эхэлж болно.';

  @override
  String get g87Rule2 =>
      'Дараа нь тодруулсан нүдийг дар: морь нэг чиглэлд хоёр, нөгөөд нэг нүд явна.';

  @override
  String get g87Rule3 =>
      'Буцаах нь нүүдлийг буцаана. Тоо нь нүд бүрд хэзээ очсоныг харуулна.';

  @override
  String get g87Tip1 => 'Эхлээд гарц цөөнтэй нүднүүдэд оч — булан, ирмэг.';

  @override
  String get g87Tip2 =>
      'Цааших нүүдэл хамгийн цөөнтэй нүд рүү үргэлж явбал бараг үргэлж аялал гарна.';

  @override
  String get g87NoStart =>
      'Тэндээс аялал эхэлж болохгүй — тэмдэглэсэн нүд сонго.';

  @override
  String get g87BadMove =>
      'Морь нэг тийш хоёр, нөгөө тийш нэг нүдээр, очоогүй нүд рүү явна.';

  @override
  String get g87TapMarked => 'Эхлэхийн тулд тэмдэглэсэн нүд дар.';

  @override
  String get g87NoTourQuick =>
      'Эндээс аялал хурдан олдсонгүй — буцааж үзээрэй.';

  @override
  String get g87NoTourFinish =>
      'Эндээс аяллыг дуусгах боломжгүй — нүүдэл буцаа.';

  @override
  String get g87AllVisited => 'Бүх нүдэнд очлоо!';

  @override
  String get g87TapPlace => 'Нүдийг дарж морийг тавь.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нүдний дараа нүүдэл алга — буцааж өөрөөр оролд.',
      one: '$count нүдний дараа нүүдэл алга — буцааж өөрөөр оролд.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нүд үлдсэн.',
      one: '$count нүд үлдсэн.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'Очсон';

  @override
  String get g87FullTour => 'Бүтэн аялал!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нүдний дараа гацлаа',
      one: '$count нүдний дараа гацлаа',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'Бүх $count нүд, тус бүр нэг удаа.';
  }

  @override
  String get g87UndoAnother => 'Буцааж өөр зам олоорой.';

  @override
  String g87Knight(Object move) {
    return 'морь, $move-р нүүдэл';
  }

  @override
  String g87VisitedOn(Object move) {
    return '$move-р нүүдлээр очсон';
  }

  @override
  String get g87NotVisited => 'очоогүй';

  @override
  String get g87CanJump => 'морь энд үсэрч чадна';

  @override
  String get g87CanStart => 'эндээс аялал эхэлж болно';

  @override
  String get g88Objective =>
      'Хил залгаа хоёр улс ижил өнгөтэй болохгүйгээр улс бүрийг буд.';

  @override
  String get g88Rule1 =>
      'Доороос өнгө сонгоод улсыг дарж буд. Ижил өнгөөр дахин дарах эсвэл арилгагчаар арилгана.';

  @override
  String get g88Rule2 => 'Зөвхөн буланд уулзсан улсууд хил хуваалцдаггүй.';

  @override
  String get g88Rule3 =>
      'Цэгтэй улсууд будсан ирсэн бөгөөд өөрчлөгдөхгүй. Тэд яг нэг хариу зөвшөөрнө.';

  @override
  String get g88Rule4 => 'Ижил өнгийн хоёр улсын хил улаан болно.';

  @override
  String get g88Tip1 =>
      'Хөрш нь гурван өнгө харуулж буй улсыг хай: тэр дөрөв дэхийг авах ёстой.';

  @override
  String get g88Tip2 =>
      'Өнгө бүр өөрийн тэмдэгтэй тул өнгийг харахгүйгээр ялгаж болно.';

  @override
  String g88ColouredIn(Object time) {
    return '$time-д будлаа';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count улс',
      one: '$count улс',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'Шинэ зураг';

  @override
  String get g88AllColoured => 'Бүх улсыг будлаа!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count улс хөрштэйгөө зөрчилдөж байна.',
      one: '$count улс хөрштэйгөө зөрчилдөж байна.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'Өнгө сонгоод улсыг дар.';

  @override
  String g88Paint(Object colour) {
    return '$colour өнгөөр будах';
  }

  @override
  String get g88Eraser => 'Арилгагч';

  @override
  String g88Country(Object number) {
    return '$number-р улс';
  }

  @override
  String get g88Uncoloured => 'будаагүй';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count улстай хиллэнэ',
      one: '$count улстай хиллэнэ',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'хөрштэйгөө ижил өнгө';

  @override
  String get g89Objective => 'Үзгээ өргөхгүйгээр шугам бүрийг яг нэг удаа зур.';

  @override
  String get g89Rule1 =>
      'Цэгт хүрч үзгээ тавиад шугамаар чир — эсвэл цагирагт цэгүүдийг дараалан дар.';

  @override
  String get g89Rule2 =>
      'Шугамыг зөвхөн нэг удаа зурна. Буцаах нь сүүлийн шугамыг арилгана.';

  @override
  String get g89Rule3 =>
      'Үлдсэн шугамыг бүгдийг зурах боломжгүй болвол танд шууд хэлнэ.';

  @override
  String get g89Tip1 =>
      'Цэг бүрийн шугамыг тоол. Хоёр цэг сондгой тоотой бол нэгээс нь эхэл — зураг нөгөөд дуусна.';

  @override
  String get g89Tip2 =>
      'Зураагүй шугам руу буцах цорын ганц зам болсон шугамыг гатлахаас зайлсхий.';

  @override
  String get g89AllDrawn => 'Бүх шугамыг зурлаа!';

  @override
  String get g89TouchDot => 'Цэгт хүрч үзгээ тавь.';

  @override
  String get g89Stuck => 'Энэ цэгээс шугам алга — буцаа.';

  @override
  String get g89CannotFinish =>
      'Үлдсэн шугамыг бүгдийг зурах боломжгүй — буцаа.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count шугам үлдсэн.',
      one: '$count шугам үлдсэн.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'Энэ зургийг дахин эхлэх';

  @override
  String get g89Lines => 'Шугам';

  @override
  String g89DrawnIn(Object time) {
    return '$time-д зурлаа';
  }

  @override
  String get g89NewDrawing => 'Шинэ зураг';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count шугам',
      one: '$count шугам',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return '$number-р цэг';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total шугамаас $left үлдсэн',
      one: '$total шугамаас $left үлдсэн',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'үзэг энд';

  @override
  String get g89CanDraw => 'энд зурж болно';

  @override
  String get g90Objective =>
      'Хөзрийн багц дуусах хүртэл аль болох хурдан гурвал ол.';

  @override
  String get g90Rule1 =>
      'Хөзөр бүр дөрвөн шинжтэй: тэмдгийн тоо, өнгө, хэлбэр, дүүргэлт.';

  @override
  String get g90Rule2 =>
      'Гурван хөзөр шинж бүрээр гурвуулаа ижил эсвэл гурвуулаа өөр бол гурвал болно.';

  @override
  String get g90Rule3 =>
      'Гурван хөзөр дар. Гурвал бол авч нөхнө; үгүй бол аль шинж зөрчсөнийг хэлнэ.';

  @override
  String get g90Rule4 =>
      'Ширээн дээр гурвал байхгүй бол гурван хөзөр нэмж тараана.';

  @override
  String get g90Tip1 =>
      'Ямар ч хоёр хөзрийг гүйцээх яг нэг хөзөр бий. Хоёрыг сонгоод гурав дахийг бодож хай.';

  @override
  String get g90Tip2 =>
      'Зөвлөгөө гурвалын хоёр хөзрийг сонгох ч цагийг бүртгэхгүй.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дугуй',
      one: '$count дугуй',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гурвалжин',
      one: '$count гурвалжин',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count квадрат',
      one: '$count квадрат',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'хөх';

  @override
  String get g90Amber => 'хув шар';

  @override
  String get g90Pink => 'ягаан';

  @override
  String get g90Solid => 'дүүрэн';

  @override
  String get g90Striped => 'судалтай';

  @override
  String get g90Outlined => 'хүрээтэй';

  @override
  String get g90FeatCount => 'тоо';

  @override
  String get g90FeatColour => 'өнгө';

  @override
  String get g90FeatShape => 'хэлбэр';

  @override
  String get g90FeatFill => 'дүүргэлт';

  @override
  String g90NotTriple(Object features) {
    return 'Гурвал биш — бүгд ижил ч биш, бүгд өөр ч биш: $features.';
  }

  @override
  String get g90Triple => 'Гурвал!';

  @override
  String get g90CardsAdded => 'Ширээнд гурвал алга — 3 хөзөр нэмлээ.';

  @override
  String get g90HintPicked =>
      'Гурвалын хоёр хөзрийг сонголоо — гурав дахийг ол.';

  @override
  String g90DeckCleared(Object time) {
    return 'Багцыг $time-д дуусгалаа';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гурвал',
      one: '$count гурвал',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count алдаа',
      one: '$count алдаа',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'Багц: $deck  ·  Алдаа: $misses';
  }

  @override
  String get g90TapThree => 'Гурвал болох гурван хөзөр дар.';

  @override
  String g90Card(Object number) {
    return '$number-р хөзөр';
  }

  @override
  String get commonPicked => 'авсан';

  @override
  String get g93Objective => 'Таван тооны дүрмийг олж зургаа дахийг хэл.';

  @override
  String get g93Rule1 =>
      'Хариугаа товчоор бичээд «Шалгах»-ыг дар. Хоёр оролдлоготой.';

  @override
  String get g93Rule2 =>
      'Асуулт бүр тоглоомын мэдэх 50 төрлийн дарааллаас яг нэг хариутай; дүрмийг дараа нь харуулна.';

  @override
  String get g93Rule3 =>
      'Дараалсан зөв хариулт цуврал үүсгэнэ. Буруу, бууж өгөх эсвэл алгасах нь дуусгана; зөвлөгөөний дараах зөв хариу цувралыг хадгалах ч нэмэхгүй.';

  @override
  String get g93Tip1 =>
      'Тоонуудын хоорондох зөрүүг хар. Зөрүү өөрчлөгдвөл зөрүүгийн зөрүүг хар.';

  @override
  String get g93Tip2 => 'Тоо маш хурдан өсвөл бүрийг өмнөхөд нь хуваагаад үз.';

  @override
  String get g93Tip3 => '«Зөвлөгөө» зөрүүг харуулна.';

  @override
  String g93NotValue(Object value) {
    return '$value биш — дахиад нэг оролдлого.';
  }

  @override
  String get g93Tries => 'Оролдлого';

  @override
  String g93SeqLabel(Object terms) {
    return 'Дараалал $terms, дараа нь юу вэ?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'Таны хариу $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'Зөрүү: $gaps';
  }

  @override
  String get g93NextSequence => 'Дараагийн дараалал';

  @override
  String get g93GiveUp => 'Бууж өгөх';

  @override
  String get g93RightHint => 'Зөв — зөвлөгөөгөөр.';

  @override
  String g93AnswerIs(Object answer) {
    return 'Хариу нь $answer.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'Бүрд $a нэмнэ.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'Бүрд $a хасна.';
  }

  @override
  String get g93SeqDoubleEach => 'Бүрд хоёр дахин.';

  @override
  String get g93SeqTriple => 'Бүрд 3-аар үржүүлнэ.';

  @override
  String get g93SeqTimesTen => 'Бүрд 10-аар үржүүлнэ.';

  @override
  String get g93SeqHalve => 'Бүрд хагаслана.';

  @override
  String get g93SeqSquares => 'Квадрат тоо: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'Ээлжлэн $a, дараа $b нэмнэ.';
  }

  @override
  String get g93SeqEachTwice => 'Тоо бүр хоёр удаа, өсөж тоолно.';

  @override
  String get g93SeqTriangles => 'Гурвалжин тоо: бүрд нэгээр илүү нэмнэ.';

  @override
  String get g93SeqCubes => 'Куб тоо: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'Өмнөх хоёр тоог нэмнэ.';

  @override
  String get g93SeqTimesFour => 'Бүрд 4-өөр үржүүлнэ.';

  @override
  String get g93SeqTimesFive => 'Бүрд 5-аар үржүүлнэ.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return '$a, $b, $c нэмнэ: алхам 1-ээр өснө.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return '$a, $b, $c нэмнэ: алхам $k-ээр өснө.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'Квадрат тоо нэмэх нь $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'Квадрат тоо хасах нь 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'Хоёр дахин, дараа $a нэмнэ.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'Хоёр дахин, дараа $a хасна.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return '3-аар үржүүлж, $a хасна.';
  }

  @override
  String get g93SeqPrimes => 'Анхны тоо.';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2, 2 × 3, 3 × 4 гэх мэт.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return '$a, $b, $c нэмнэ: алхам хоёр дахин болно.';
  }

  @override
  String get g93SeqOddSquares => 'Сондгой тооны квадратууд.';

  @override
  String get g93SeqSquaresDown => 'Квадрат тоо, буурахаар.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'Ээлжлэн $a нэмж, $b хасна.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'Хоёр дараалал ээлжилнэ: нэг нь $a, нөгөө нь $b нэмнэ.';
  }

  @override
  String get g93SeqPowersMinusOne => '2, 4, 8, 16 гэх мэтээс нэгээр бага.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'Ээлжлэн хоёр дахин болгож, $a нэмнэ.';
  }

  @override
  String get g93SeqTimesOneMore => '2, дараа 3, дараа 4 гэх мэтээр үржүүлнэ.';

  @override
  String get g93SeqAddThreeBefore => 'Өмнөх гурван тоог нэмнэ.';

  @override
  String get g93SeqDoubleAddBefore =>
      'Сүүлийн тоог хоёр дахин болгож өмнөхийг нь нэмнэ.';

  @override
  String get g93SeqStepsSquares => '1, дараа 4, 9, 16 нэмнэ: квадрат тоо.';

  @override
  String get g93SeqStepsPrimes => '2, дараа 3, 5, 7 нэмнэ: анхны тоо.';

  @override
  String get g93SeqTetrahedral => 'Гурвалжин тоо 1, 3, 6, 10 … дараалан нэмнэ.';

  @override
  String get g93SeqCubesPlusOne => 'Куб тоо нэмэх нь 1.';

  @override
  String get g93SeqCentredSquares => '4, дараа 8, 12 нэмнэ: алхам 4-өөр өснө.';

  @override
  String get g93SeqPowersPlusN => '2ⁿ + n: хоёрын зэрэг нэмэх байрлал.';

  @override
  String get g93SeqCollatz =>
      'Тэгш тоог хагасла; сондгойг 3-аар үржүүлж 1 нэм.';

  @override
  String get g93SeqAddDigits => 'Тоон дээр цифрүүдийнх нь нийлбэрийг нэм.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'Төгсгөлд нь дахиад нэг $a бич.';
  }

  @override
  String get g93SeqNextDigit => 'Төгсгөлд дараагийн цифр бич.';

  @override
  String get g93SeqTimesMinusTwo => 'Бүрд −2-оор үржүүлнэ.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return '$a, $b, $c хасна: бүрд нэгээр илүү.';
  }

  @override
  String get g93SeqDivideThree => 'Бүрд 3-т хуваана.';

  @override
  String get g93SeqTimesTwoThree => 'Ээлжлэн 2, дараа 3-аар үржүүлнэ.';

  @override
  String get g93SeqPrimeSquares => 'Анхны тоонуудын квадрат.';

  @override
  String get g93SeqSumBefore => 'Тоо бүр өмнөх бүх тооны нийлбэр.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'Ээлжлэн $a нэмж, хоёр дахин болгоно.';
  }

  @override
  String get commonOpAdd => 'Нэмэх';

  @override
  String get commonOpSubtract => 'Хасах';

  @override
  String get commonOpMultiply => 'Үржүүлэх';

  @override
  String get commonOpDivide => 'Хуваах';

  @override
  String commonPlace(Object number) {
    return '$number тавих';
  }

  @override
  String get commonUsed => 'ашигласан';

  @override
  String commonMadeFrom(Object expression) {
    return '$expression үйлдлээс гарсан';
  }

  @override
  String get commonRound => 'Үе';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count оноо',
      one: '$count оноо',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'Дараагийн үе';

  @override
  String get commonRight => 'Зөв!';

  @override
  String get commonMinus => 'Хасах';

  @override
  String get commonLives => 'Амь';

  @override
  String get commonOutOfLives => 'Амь дууслаа';

  @override
  String commonRightCount(Object count) {
    return '$count зөв';
  }

  @override
  String get commonNewRun => 'Шинэ оролдлого';

  @override
  String get commonYourPick => 'таны сонголт';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунд',
      one: '$count секунд',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'Дөрвөн тоо бүрийг нэг удаа, + − × ÷ ашиглан 24 гарга.';

  @override
  String get g91Rule1 =>
      'Тоо, үйлдэл, дараа нь өөр тоо дар: хоёр тоо хоёр дахь тооны оронд үр дүн болно.';

  @override
  String get g91Rule2 => 'Нэг тоо үлдтэл үргэлжлүүл. 24 бол та яллаа.';

  @override
  String get g91Rule3 => 'Хуваалт нарийн — 8/3 зэрэг бутархай хадгалагдана.';

  @override
  String get g91Rule4 =>
      'Буцаах нь алхмыг буцаана. Тараалт бүрийг гаргаж болно.';

  @override
  String get g91Rule5 =>
      'Дараалан тайлж цуврал үүсгэ. Зөвлөгөө, хариу эсвэл алгасах нь цувралыг дуусгана.';

  @override
  String get g91Tip1 =>
      'Хамтдаа 24 болгох хоёр тоог хай — 3 ба 8, 4 ба 6, 2 ба 12 — үлдсэнээс нэгийг бүтээ.';

  @override
  String get g91Tip2 =>
      'Хэцүү тараалтад замдаа бутархай хэрэгтэй эсвэл хариу маш цөөн.';

  @override
  String get g91DivZero => 'Тэгд хувааж болохгүй.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'Энэ $value гарна, 24 биш — буцааж дахин оролд.';
  }

  @override
  String get g91NoLonger => 'Эдгээрээс 24 гаргах боломжгүй болсон — буцаа.';

  @override
  String g91NextStep(Object step) {
    return 'Дараагийн алхам: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression — тусламжтай';
  }

  @override
  String get g91NextDeal => 'Дараагийнх';

  @override
  String get g91OneAnswer => 'Нэг хариу';

  @override
  String get g91TapNumber => 'Тоо дар.';

  @override
  String get g91NowOperation => 'Одоо үйлдэл — эсвэл өөр тоо.';

  @override
  String get g91NowSecond => 'Одоо хоёр дахь тоо.';

  @override
  String get g91Answer => 'Хариу';

  @override
  String get g92Objective =>
      'Зургаан тоог + − × ÷ ашиглан зорилтод аль болох ойртуул.';

  @override
  String get g92Rule2 =>
      'Алхам бүр тэгээс их бүхэл тоо гаргах ёстой. Бүх тоог ашиглах албагүй.';

  @override
  String get g92Rule3 =>
      'Зорилтыг оновол үе дуусна. Эс бөгөөс «Болсон»-ыг дар: хамгийн ойрын тоо тань тооцогдоно.';

  @override
  String get g92Rule4 =>
      'Яг таарвал 10 оноо, 5 дотор 7, 10 дотор 5. Тоглоом таван үе; зорилт бүрийг яг гаргаж болно.';

  @override
  String get g92Tip1 =>
      'Эхлээд том тоонуудаар зорилтод ойртоод, дараа нь жижгүүдээр зөрүүг зас.';

  @override
  String get g92Tip2 =>
      'Жижиг тоогоор үржүүлж, дараа нь өөрийг нэмэх, хасах нь ердийн арга.';

  @override
  String get g92SubOrder => 'Ихээс багыг хас — үр дүн тэгээс их байна.';

  @override
  String get g92NotExact => 'Энэ бүхэл хуваагдахгүй.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'Яг! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'Хамгийн ойр: $value, зөрүү $off. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'Нэг арга: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'Үеүүд: $scores ($max-оос)';
  }

  @override
  String get g92Dealing => 'Тараж байна…';

  @override
  String g92TargetLabel(Object target) {
    return 'Зорилт $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'Одоохондоо хамгийн ойр: $value (зөрүү $off).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Болсон — $count оноо',
      one: 'Болсон — $count оноо',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective => 'Таван зүйлээс хамаарахгүй нэгийг ол.';

  @override
  String get g94Rule1 =>
      'Дөрвөн зүйл нийтлэг шинжтэй — хэлбэр, өнгө, тооны төрөл, үгийн бүлэг. Тав дахийг нь дар.';

  @override
  String get g94Rule2 =>
      'Үе бүр яг нэг хариутай; сонгосны дараа шалтгааныг харуулна.';

  @override
  String get g94Rule3 =>
      'Нэг тоглолт 3 амьтай 100 үе. Буруу сонголт нэг амь авна.';

  @override
  String get g94Rule4 =>
      'Явах тусам үе хэцүү болно: хэлбэр олон янзаар ялгарч, тоо нарийн дүрэмтэй, үг ойрын бүлгээс гарна.';

  @override
  String get g94Tip1 =>
      'Шинж бүрийг ээлжлэн шалга: хэлбэрийн хувьд хэлбэр, өнгө, дүүргэлт, хэмжээ.';

  @override
  String get g94Tip2 =>
      'Тоонд тэгш, сондгой, хуваагдах, квадрат, анхны тоог туршаарай.';

  @override
  String g94AllRounds(Object count) {
    return 'Бүх $count үе!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return '$round-р үед амь дууслаа';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return '$total-оос $round-р үе: аль нь хамаарахгүй вэ?';
  }

  @override
  String get g94TapOdd => 'Илүүг нь дар.';

  @override
  String g94RightReason(Object reason) {
    return 'Зөв! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'Энэ биш. $reason';
  }

  @override
  String g94Item(Object number) {
    return '$number-р зүйл';
  }

  @override
  String get g94TheOdd => 'илүү нь';

  @override
  String get g95Objective => 'Цэгүүд дээр зурагдах хээг ажиглаад дахин зур.';

  @override
  String get g95Rule1 => 'Хээ зураас зураасаар зурагдаад нуугдана.';

  @override
  String get g95Rule2 =>
      'Нэг шудралтаар зур — эсвэл цэгүүдийг дараалан дар. Ашиглаагүй цэг дээгүүр явсан зураас түүнийг нэгтгэнэ, утасны түгжээ шиг.';

  @override
  String get g95Rule3 =>
      'Шалгахын тулд хуруугаа өргө. Хээ 4 цэгээс эхэлж, зөв хоёр тутамд нэгээр нэмэгдэж 9 хүртэл өснө.';

  @override
  String get g95Rule4 =>
      'Танд 3 амь бий. Буруу хээ нэгийг авч зөвийг харуулна.';

  @override
  String get g95Tip1 =>
      'Хэлбэрийг өөртөө хэл: «доош, хөндлөн, диагоналиар дээш».';

  @override
  String get g95Tip2 => 'Хаанаас эхэлж буйг ажигла — эхний цэг цагирагтай.';

  @override
  String get g95Watch => 'Ажигла…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Одоо зур — $count цэг.',
      one: 'Одоо зур — $count цэг.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return '$total цэгээс $drawn.';
  }

  @override
  String get g95NotQuite => 'Арай биш — зөв хээ ногооноор байна.';

  @override
  String get g95ClearDrawing => 'Зургаа арилгах';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хээ зөв',
      one: '$count хээ зөв',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return '$count цэгтэй хээ';
  }

  @override
  String get g95NextPattern => 'Дараагийн хээ';

  @override
  String g95Drawn(Object order) {
    return 'зурсан $order';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'хээ $order';
  }

  @override
  String get g96Objective => 'Эргүүлсэн — хөрвүүлээгүй — дүрстэй сонголтыг ол.';

  @override
  String get g96Rule1 =>
      'Нэг сонголт нь дөрөвний нэг, хагас эсвэл дөрөвний гурав эргүүлсэн дүрс. Бусад нь толин дүрс эсвэл нэг квадрат нь зөөгдсөн дүрс.';

  @override
  String g96Rule2(Object seconds) {
    return 'Үе бүр $seconds секундтэй. Зөв сонголт 10 оноо, үлдсэн секунд бүрд нэг оноо нэмнэ.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'Нэг тоглолт $rounds үе; явах тусам дүрс томорно.';
  }

  @override
  String get g96Tip1 => 'Дүрсний нэг үзүүрийг сонгоод тойрон дага.';

  @override
  String get g96Tip2 =>
      'Толин дүрсийг эргүүлж таарахгүй — товгор аль талд байгааг хар.';

  @override
  String get g96QuarterCw => 'цагийн зүүний дагуу дөрөвний нэг';

  @override
  String get g96HalfTurn => 'хагас эргэлт';

  @override
  String get g96QuarterCcw => 'цагийн зүүний эсрэг дөрөвний нэг';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'Цаг дууслаа! $option-р сонголт $turn байлаа.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'Зөв — $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'Энэ биш. $option-р сонголт $turn байлаа.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return '$total-оос $right зөв';
  }

  @override
  String g96Shape(Object shape) {
    return 'Дүрс: $shape';
  }

  @override
  String get g96Which => 'Аль нь эргүүлсэн, хөрвүүлээгүй вэ?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Үлдсэн хугацаа $count секунд',
      one: 'Үлдсэн хугацаа $count секунд',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return '$number-р сонголт';
  }

  @override
  String get g96TheTurned => 'эргүүлсэн дүрс';

  @override
  String get g97Objective => 'Үгийг биш, үг ямар өнгөөр бичигдсэнийг дар.';

  @override
  String get g97Rule1 => 'Улаанаар бичсэн «ХӨХ»: УЛААНыг дар.';

  @override
  String get g97Rule2 =>
      'Заримдаа үг өнгөтэйгөө таардаг тул зүгээр л үл тоох боломжгүй.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'Танд $seconds секунд бий. Буруу хариулт бүр $penalty секунд хасаж цувралыг дуусгана.';
  }

  @override
  String get g97Rule4 =>
      'Төгсгөлд өөрийн Струпын эффектийг харна: үг, өнгө зөрөхөд хэр удсан.';

  @override
  String get g97Tip1 => 'Үсэг биш өнгийг хар — нүдээ бага зэрэг бүрэлзүүл.';

  @override
  String get g97Tip2 =>
      'Нарийвчлал чухал: алдаа нь болгоомжтой хариултаас их цаг авна.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes алдаа, шилдэг цуврал $streak.',
      one: '$mistakes алдаа, шилдэг цуврал $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'Зөрсөн үг таныг $ms мс удаашрууллаа';
  }

  @override
  String g97Faster(Object ms) {
    return 'Та зөрсөн үг дээр $ms мс хурдан байлаа';
  }

  @override
  String g97Effect(Object effect, Object summary) {
    return '$effect. $summary';
  }

  @override
  String g97SecondsShort(Object count) {
    return '$countс';
  }

  @override
  String get g97NameInk => 'ӨНГИЙГ нэрлэ,\nүгийг биш.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'Үг $word, бичгийн өнгө: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'Зөв — цуврал $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'Буруу — −$penaltyс';
  }

  @override
  String get g98Objective => 'Самбар ногоон болмогц дар.';

  @override
  String get g98Rule1 =>
      'Эхлэхийн тулд самбарыг дар. Харанхуй байхад хүлээ — хүлээх хугацаа санамсаргүй.';

  @override
  String get g98Rule2 => 'Ногоон болмогц аль болох хурдан дар.';

  @override
  String g98Rule3(Object ms) {
    return 'Ногоон болохоос өмнө эсвэл $ms мс дотор дарвал (хүн тийм хурдан урвалгүй тул таамаг) худал эхлэл: үеийг дахин явуулна.';
  }

  @override
  String get g98Rule4 => 'Арван үе; оноо нь дундаж.';

  @override
  String get g98Tip1 => 'Хуруугаа самбар дээгүүр бэлэн барь.';

  @override
  String get g98Tip2 => 'Хуруу биш самбарыг хар.';

  @override
  String get g98TapToStart => 'Дарж эхлэх';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count үе',
      one: '$count үе',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'ДАР!';

  @override
  String get g98WaitGreen => 'Ногоонг хүлээ…';

  @override
  String g98RoundOf(Object round, Object total) {
    return '$total-оос $round-р үе';
  }

  @override
  String get g98TooSoon => 'Хэт эрт!';

  @override
  String g98TryAgain(Object round) {
    return '$round-р үеийг дахин оролдох бол дар';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms мс';
  }

  @override
  String g98TapForRound(Object round) {
    return '$round-р үе рүү дар';
  }

  @override
  String g98AverageOf(Object count) {
    return '$count үеийн дундаж';
  }

  @override
  String get g98AvgMs => 'Дунд мс';

  @override
  String get g98BestMs => 'Шилдэг мс';

  @override
  String g98AverageMs(Object ms) {
    return 'Дундаж $ms мс';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'Хамгийн хурдан $fastest мс, удаан $slowest мс';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count худал эхлэл',
      one: '$count худал эхлэл',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective =>
      'Бөмбөгийг нүхэнд унагахгүйгээр зорилгод өнхрүүл.';

  @override
  String get g100Rule1 =>
      'Шудрах, сум эсвэл сумтай товчоор талбайг хазайлга. Бөмбөг хана зогсоох хүртэл өнхөрнө.';

  @override
  String get g100Rule2 =>
      'Зорилго дээгүүр өнхөрвөл бөмбөг орно: түвшин давлаа.';

  @override
  String get g100Rule3 => 'Нүх дээгүүр өнхөрвөл мөн орно — эхлэл рүү буцна.';

  @override
  String g100Rule4(Object levels) {
    return 'Түвшин бүр паар буюу хийж болох хамгийн цөөн нүүдлийг харуулна. Дараагийнхыг нээхийн тулд давах; нийт $levels бий.';
  }

  @override
  String get g100Tip1 =>
      'Арагш бод: ямар хана бөмбөгийг зорилгын шулуунд зогсоож чадах вэ?';

  @override
  String get g100Tip2 =>
      '«Зөвлөгөө» бөмбөг байгаа газраас дөт замын эхний нүүдлийг харуулна.';

  @override
  String get g100IntoHole => 'Нүхэнд орлоо — эхлэл рүү буцлаа.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: '$level-р түвшинг $moves нүүдлээр',
      one: '$level-р түвшинг $moves нүүдлээр',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'Энэ бол пар!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'Түвшин $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нүх',
      one: '$count нүх',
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
    return 'Бөмбөг $ballRow-р мөр, $ballCol-р баганад; зорилго $goalRow-р мөр, $goalCol-р баганад';
  }

  @override
  String g100Try(Object direction) {
    return '$direction чиглэлийг оролд.';
  }

  @override
  String get g100Swipe => 'Шудраад талбайг хазайлга.';

  @override
  String g100Tilt(Object direction) {
    return '$direction чиглэлд хазайлгах';
  }

  @override
  String get g94OthersCircles => 'Бусад нь бүгд дугуй.';

  @override
  String get g94OthersTriangles => 'Бусад нь бүгд гурвалжин.';

  @override
  String get g94OthersSquares => 'Бусад нь бүгд квадрат.';

  @override
  String get g94OthersPentagons => 'Бусад нь бүгд таван өнцөгт.';

  @override
  String get g94OthersStars => 'Бусад нь бүгд од.';

  @override
  String get g94OthersBlue => 'Бусад нь бүгд хөх.';

  @override
  String get g94OthersAmber => 'Бусад нь бүгд хув шар.';

  @override
  String get g94OthersGreen => 'Бусад нь бүгд ногоон.';

  @override
  String get g94OthersRed => 'Бусад нь бүгд улаан.';

  @override
  String get g94OthersSolid => 'Бусад нь бүгд дүүрэн.';

  @override
  String get g94OthersOutlined => 'Бусад нь бүгд хүрээтэй.';

  @override
  String get g94OthersLarge => 'Бусад нь бүгд том.';

  @override
  String get g94OthersSmall => 'Бусад нь бүгд жижиг.';

  @override
  String get g94OthersEven => 'Бусад нь бүгд тэгш.';

  @override
  String get g94OthersOdd => 'Бусад нь бүгд сондгой.';

  @override
  String g94OthersMultiple(Object n) {
    return 'Бусад нь бүгд $n-д хуваагдана.';
  }

  @override
  String get g94OthersTwoDigit => 'Бусад нь бүгд хоёр оронтой тоо.';

  @override
  String get g94OthersSquareNumbers => 'Бусад нь бүгд квадрат тоо.';

  @override
  String get g94OthersPrime => 'Бусад нь бүгд анхны тоо.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'Бусад нь бүгд цифрийн нийлбэр нь $n тоо.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'Бусад нь бүгд жимс — $word биш.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'Бусад нь бүгд хүнсний ногоо — $word биш.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'Бусад нь бүгд өнгө — $word биш.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'Бусад нь бүгд хөхтөн — $word биш.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'Бусад нь бүгд шувуу — $word биш.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'Бусад нь бүгд загас — $word биш.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'Бусад нь бүгд гариг — $word биш.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'Бусад нь бүгд металл — $word биш.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'Бусад нь бүгд хөгжмийн зэмсэг — $word биш.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'Бусад нь бүгд гарагийн өдөр — $word биш.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'Бусад нь бүгд сар — $word биш.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'Бусад нь бүгд биеийн хэсэг — $word биш.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'Бусад нь бүгд тавилга — $word биш.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'Бусад нь бүгд багаж — $word биш.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'Бусад нь бүгд тээврийн хэрэгсэл — $word биш.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'Бусад нь бүгд мод — $word биш.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'Бусад нь бүгд спорт — $word биш.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'Бусад нь бүгд цаг агаар — $word биш.';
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
  String get g94Circle => 'дугуй';

  @override
  String get g94Triangle => 'гурвалжин';

  @override
  String get g94Square => 'квадрат';

  @override
  String get g94Pentagon => 'таван өнцөгт';

  @override
  String get g94Star => 'од';

  @override
  String get g94DescBlue => 'хөх';

  @override
  String get g94DescAmber => 'хув шар';

  @override
  String get g94DescGreen => 'ногоон';

  @override
  String get g94DescRed => 'улаан';

  @override
  String get g94DescSolid => 'дүүрэн';

  @override
  String get g94DescOutlined => 'хүрээтэй';

  @override
  String get g94DescLarge => 'том';

  @override
  String get g94DescSmall => 'жижиг';

  @override
  String get g99Objective =>
      'Зүйр үгийн үсэг бүрийг өөр үсгээр солисон. Аль нь аль болохыг ол.';

  @override
  String get g99Rule1 =>
      'Үсэг бүр өөр нэг үсгийг орлож, туршид нь адил, өөрийгөө хэзээ ч орлохгүй.';

  @override
  String get g99Rule2 =>
      'Оньсогын үсгийг дараад, тэр нь орлож буй гэж бодож буй үсгээ дар. Бүх хуулбар нэг дор өөрчлөгдөнө.';

  @override
  String get g99Rule3 =>
      'Ногоон үсгүүд бол сэжүүр, өөрчлөхгүй. Хоёр удаа ашигласан үсэг улаан болно.';

  @override
  String get g99Rule4 => 'Шилдэг хугацаа тогтоох бол зөвлөгөөгүй тайл.';

  @override
  String get g99Tip1 =>
      'Нэг үсэгтэй үг A эсвэл I. THE бол хамгийн түгээмэл гурван үсэгтэй үг.';

  @override
  String get g99Tip2 => 'Хамгийн олон гардаг үсэг ихэвчлэн E, T эсвэл A.';

  @override
  String get g99ClearLetters => 'Үсгээ арилгах';

  @override
  String g99CrackedIn(Object time) {
    return '$time-д тайллаа';
  }

  @override
  String get g99NewCipher => 'Шинэ шифр';

  @override
  String get g99AllPlacedWrong => 'Бүх үсэг тавигдсан ч зарим нь буруу.';

  @override
  String get g99RedTwice => 'Улаан үсгийг хоёр өөр үсэгт ашигласан байна.';

  @override
  String get g99TapLetter => 'Оньсогын үсгийг дар.';

  @override
  String g99PickFor(Object letter) {
    return 'Одоо $letter юуг орлож буйг сонго.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'Шифр $letter';
  }

  @override
  String g99Reads(Object letter) {
    return '$letter гэж уншина';
  }

  @override
  String get g99Unknown => 'тодорхойгүй';

  @override
  String get g99Clue => 'сэжүүр';

  @override
  String get g99UsedTwice => 'хоёр удаа орсон';

  @override
  String get g21Objective =>
      'Хэвтээ, босоо хариултууд сэжүүртэйгээ таарахаар цагаан нүд бүрийг бөглө.';

  @override
  String get g21Rule1 =>
      'Нүдийг дарж сонгоно; дахин дарж хэвтээ/босоог солино.';

  @override
  String get g21Rule2 => 'Доорх гараар бич.';

  @override
  String get g21Rule3 => 'Тодруулсан сэжүүр бол таны одоо хариулж буй нь.';

  @override
  String get g21Rule4 => '«Шалгах» буруу үсгийг улаанаар тэмдэглэнэ.';

  @override
  String get g21Tip1 => 'Итгэлтэй хариултаас эхэл; огтлолцол бусдыг нь хийнэ.';

  @override
  String get g21Tip2 => 'Итгэдэг огтлолцсон үсэг ихэнх хувилбарыг хасна.';

  @override
  String get g21ChoosePuzzle => 'Оньсого сонгох';

  @override
  String get g21CheckLetters => 'Үсгийг шалгах';

  @override
  String get g21RevealAnswer => 'Энэ хариултыг нээх';

  @override
  String g21PuzzleComplete(Object name) {
    return '«$name» дууслаа';
  }

  @override
  String get g21Across => 'Хэвтээ';

  @override
  String get g21Down => 'Босоо';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction — $clue';
  }

  @override
  String get g21Blocked => 'хаалттай';

  @override
  String g21ClueNumber(Object number) {
    return '$number-р сэжүүр';
  }

  @override
  String get g21Wrong => 'буруу';

  @override
  String g21Key(Object letter) {
    return '$letter товч';
  }

  @override
  String get settingsRate => 'Gamez-ийг үнэлэх';

  @override
  String get settingsRateSubtitle =>
      'Дэлгүүрт үнэлгээ эсвэл сэтгэгдэл үлдээгээрэй.';

  @override
  String get storeCouldNotOpen => 'Дэлгүүрийн хуудсыг одоогоор нээж чадсангүй.';

  @override
  String get updateTitle => 'Шинэчлэлт гарлаа';

  @override
  String get updateBody =>
      'Gamez-ийн шинэ хувилбар гарлаа. Таны оноо, явц хэвээр үлдэнэ.';

  @override
  String get updateNow => 'Одоо шинэчлэх';

  @override
  String get updateLater => 'Дараа';

  @override
  String get updateRequiredTitle => 'Шинэчлэх шаардлагатай';

  @override
  String get updateRequiredBody =>
      'Gamez-ийн энэ хувилбарыг дэмжихээ больсон. Үргэлжлүүлэн тоглохын тулд шинэчилнэ үү. Таны оноо, явц хэвээр үлдэнэ.';
}
