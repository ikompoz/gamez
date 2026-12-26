// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Serbian (`sr`).
class AppLocalizationsSr extends AppLocalizations {
  AppLocalizationsSr([String locale = 'sr']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline =>
      '100 логичких игара. Изабери једну и обори свој рекорд!';

  @override
  String get homeSearchHint => 'Тражи игре…';

  @override
  String get homeNoResults => 'Нема пронађених игара.';

  @override
  String get homeCategoryAll => 'Све';

  @override
  String get settingsTitle => 'Подешавања';

  @override
  String get settingsSectionLook => 'Изглед';

  @override
  String get settingsColors => 'Боје';

  @override
  String get paletteNamePow => 'Бам';

  @override
  String get paletteNameJungle => 'Џунгла';

  @override
  String get paletteNamePopArt => 'Поп-арт';

  @override
  String get settingsTheme => 'Тема';

  @override
  String get settingsThemeLight => 'Светла';

  @override
  String get settingsThemeDark => 'Тамна';

  @override
  String get settingsThemeSystem => 'Системска';

  @override
  String get settingsTextSize => 'Величина текста';

  @override
  String get settingsTextSizeStandard => 'Обичан';

  @override
  String get settingsTextSizeLarge => 'Велики';

  @override
  String get settingsTextSizeLarger => 'Већи';

  @override
  String get settingsLanguage => 'Језик';

  @override
  String get settingsLanguageDevice => 'Језик уређаја';

  @override
  String get settingsSectionSound => 'Звук и вибрација';

  @override
  String get settingsSounds => 'Звуци';

  @override
  String get settingsSoundsSubtitle =>
      'Стрип звучни ефекти за потезе, победе и грешке.';

  @override
  String get settingsVibration => 'Вибрација';

  @override
  String get settingsVibrationSubtitle =>
      'Кратка вибрација за потезе, победе и грешке.';

  @override
  String get settingsMotion => 'Кретање';

  @override
  String get settingsMotionOff =>
      'Анимације су искључене, јер је на уређају укључено смањење кретања.';

  @override
  String get settingsMotionOn =>
      'Игре су анимиране. Укључи смањење кретања у подешавањима уређаја да искључиш анимације.';

  @override
  String get settingsSectionSupport => 'Подршка и инфо';

  @override
  String get settingsAbout => 'О апликацији';

  @override
  String get settingsLicenses => 'Лиценце';

  @override
  String get settingsAboutBlurb => '100 логичких игара, нацртаних као стрип.';

  @override
  String get feedbackProblemTitle => 'Пријави проблем';

  @override
  String get feedbackIdeaTitle => 'Предложи функцију';

  @override
  String get feedbackOtherTitle => 'Пошаљи утиске';

  @override
  String get feedbackProblemSubtitle =>
      'Нешто не ради, погрешно је или збуњује';

  @override
  String get feedbackIdeaSubtitle => 'Идеја како да Gamez буде забавнији';

  @override
  String get feedbackOtherSubtitle => 'Све остало што желиш да нам кажеш';

  @override
  String get feedbackProblemChip => 'Проблем';

  @override
  String get feedbackIdeaChip => 'Идеја';

  @override
  String get feedbackOtherChip => 'Утисак';

  @override
  String get feedbackCouldNotOpen =>
      'Сајт није могао да се отвори. Копирај поруку и налепи је на ikompoz.com/contact.';

  @override
  String get feedbackCopiedPasteIt =>
      'Копирано. Налепи на ikompoz.com/contact.';

  @override
  String get feedbackCopyMessage => 'Копирај моју поруку';

  @override
  String get feedbackContinue => 'Настави на ikompoz.com';

  @override
  String get feedbackProblemIntro =>
      'Реци нам шта је пошло по злу. Читамо сваку пријаву, а јасан опис помаже да се брже поправи.';

  @override
  String get feedbackIdeaIntro =>
      'Шта би Gamez учинило бољим за тебе? Читамо сваку идеју, било да је нова игра, нови ниво или ситна измена.';

  @override
  String get feedbackOtherIntro =>
      'Нешто што ти се свиђа, нешто што ти се не свиђа, нешто што би да буде другачије. Читамо сваку поруку.';

  @override
  String get feedbackProblemHint =>
      'Коју игру си играо, шта се десило и шта је требало да се деси?';

  @override
  String get feedbackIdeaHint =>
      'Шта би волео да играш или радиш, а сада не можеш?';

  @override
  String get feedbackOtherHint => 'Твоја порука';

  @override
  String feedbackMinLength(int count) {
    return 'Напиши бар толико знакова: $count.';
  }

  @override
  String get feedbackPrivacyNote =>
      'Порука се отвара на нашем сајту, где додајеш име и имејл да бисмо могли да одговоримо. Не уноси личне податке у саму поруку.';

  @override
  String get feedbackIncludeDetails => 'Додај техничке детаље';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'Помажу нам да брже нађемо узрок. Ништа у њима не открива ко си.';

  @override
  String get feedbackHideDetails => 'Сакриј детаље';

  @override
  String get feedbackSeeDetails => 'Погледај шта се шаље';

  @override
  String get feedbackProblemThanks =>
      'Твоја пријава је унета на нашем сајту. Тамо додај име и имејл и притисни „Send“. Читамо сваку и поправљамо што можемо најбрже што можемо.';

  @override
  String get feedbackIdeaThanks =>
      'Твоја идеја је унета на нашем сајту. Тамо додај име и имејл и притисни „Send“. Сваки предлог читамо и разматрамо кад планирамо шта следеће правимо.';

  @override
  String get feedbackOtherThanks =>
      'Твоја порука је унета на нашем сајту. Тамо додај име и имејл и притисни „Send“ — читамо сваку.';

  @override
  String get feedbackAlmostThere => 'Још само мало';

  @override
  String get feedbackYourReference => 'Твоја референца';

  @override
  String get feedbackReferenceNote =>
      'Налази се у наслову. Наведи је ако нам пишеш о овој поруци.';

  @override
  String get commonCopy => 'Копирај';

  @override
  String get commonCopied => 'Копирано';

  @override
  String get commonDone => 'Готово';

  @override
  String get commonCancel => 'Откажи';

  @override
  String get commonNewGame => 'Нова игра';

  @override
  String get gameRestartTitle => 'Започети нову игру?';

  @override
  String get gameRestartBody => 'Тренутни напредак ће бити изгубљен.';

  @override
  String get gameHowToPlay => 'Како се игра';

  @override
  String get gameNewGameTooltip => 'Нова игра';

  @override
  String get gameNewPersonalBest => 'Нови лични рекорд!';

  @override
  String get howToPlayObjective => 'Циљ';

  @override
  String get howToPlayTips => 'Савети';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'Судоку';

  @override
  String get game03Name => 'Миноловац';

  @override
  String get game04Name => 'Змијица';

  @override
  String get game05Name => 'Падајући блокови';

  @override
  String get game06Name => 'Слагалица 15';

  @override
  String get game07Name => 'Четири у низу';

  @override
  String get game08Name => 'Нонограм';

  @override
  String get game09Name => 'Погоди реч';

  @override
  String get game10Name => 'Угаси светла';

  @override
  String get game11Name => 'Разбијач шифре';

  @override
  String get game12Name => 'Поплава боја';

  @override
  String get game13Name => 'Токови боја';

  @override
  String get game14Name => 'Сокобан';

  @override
  String get game15Name => 'Цеви';

  @override
  String get game16Name => 'Ехо боја';

  @override
  String get game17Name => 'Игра меморије';

  @override
  String get game18Name => 'Подморнице';

  @override
  String get game19Name => 'Вешала';

  @override
  String get game20Name => 'Осмосмерка';

  @override
  String get game21Name => 'Мини укрштеница';

  @override
  String get game22Name => 'Слагалица 8';

  @override
  String get game23Name => 'Какуро';

  @override
  String get game24Name => 'Хитори';

  @override
  String get game25Name => 'Нурикабе';

  @override
  String get game26Name => 'Слидерлинк';

  @override
  String get game27Name => 'Акари';

  @override
  String get game28Name => 'Шатори';

  @override
  String get game29Name => 'Нонограм пресеци';

  @override
  String get game30Name => 'Рачунски кавези';

  @override
  String get game31Name => 'Алфаметика';

  @override
  String get game32Name => 'Магични квадрат';

  @override
  String get game33Name => 'Логичка кола';

  @override
  String get game34Name => 'Ним';

  @override
  String get game35Name => 'Квадратићи';

  @override
  String get game36Name => 'Икс-окс';

  @override
  String get game37Name => 'Гомоку';

  @override
  String get game38Name => 'Реверси';

  @override
  String get game39Name => 'Шаховски задаци';

  @override
  String get game40Name => 'Даме';

  @override
  String get game41Name => 'Махјонг пасијанс';

  @override
  String get game42Name => 'Пасијанс Клондајк';

  @override
  String get game43Name => 'Фрисел';

  @override
  String get game44Name => 'Пасијанс Паук';

  @override
  String get game45Name => 'Манкала';

  @override
  String get game46Name => 'Ханојске куле';

  @override
  String get game47Name => 'Лавиринт';

  @override
  String get game48Name => 'Најкраћи пут';

  @override
  String get game49Name => 'Мостови';

  @override
  String get game50Name => 'Бинарна загонетка';

  @override
  String get game51Name => 'Ајнштајнова загонетка';

  @override
  String get game52Name => 'Звездана битка';

  @override
  String get game53Name => 'Термометри';

  @override
  String get game54Name => 'Бинаиро';

  @override
  String get game55Name => 'Небодери';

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
  String get game61Name => 'Галаксије';

  @override
  String get game62Name => 'Јин-јанг';

  @override
  String get game63Name => 'Доминоса';

  @override
  String get game64Name => 'Масју';

  @override
  String get game65Name => 'Поток';

  @override
  String get game66Name => 'Мочикоро';

  @override
  String get game67Name => 'Шакашака';

  @override
  String get game68Name => 'Блок загонетка';

  @override
  String get game69Name => 'Танграм';

  @override
  String get game70Name => 'Пентомино';

  @override
  String get game71Name => 'Сортирање боја';

  @override
  String get game72Name => 'Сортирање воде';

  @override
  String get game73Name => 'Сортирање куглица';

  @override
  String get game74Name => 'Солитер клиновима';

  @override
  String get game75Name => 'Дијамантски клинови';

  @override
  String get game76Name => 'Гужва на путу';

  @override
  String get game77Name => 'Бекство блока';

  @override
  String get game78Name => 'Хаос на паркингу';

  @override
  String get game79Name => 'Логичка слагалица';

  @override
  String get game80Name => 'Лавиринт огледала';

  @override
  String get game81Name => 'Ласерска кутија';

  @override
  String get game82Name => 'Укрштени бројеви';

  @override
  String get game83Name => 'Неправилни судоку';

  @override
  String get game84Name => 'Судоку са стрелицама';

  @override
  String get game85Name => 'Килер судоку';

  @override
  String get game86Name => 'N дама';

  @override
  String get game87Name => 'Скакачев обилазак';

  @override
  String get game88Name => 'Бојење мапе';

  @override
  String get game89Name => 'Ојлеров пут';

  @override
  String get game90Name => 'Тројке';

  @override
  String get game91Name => 'Игра 24';

  @override
  String get game92Name => 'Циљни број';

  @override
  String get game93Name => 'Погоди низ';

  @override
  String get game94Name => 'Уљез';

  @override
  String get game95Name => 'Шара по сећању';

  @override
  String get game96Name => 'Ментална ротација';

  @override
  String get game97Name => 'Струпов изазов';

  @override
  String get game98Name => 'Време реакције';

  @override
  String get game99Name => 'Дешифровање';

  @override
  String get game100Name => 'Клизни лавиринт';

  @override
  String get categoryArcade => 'Аркаде';

  @override
  String get categoryCard => 'Карте';

  @override
  String get categoryChess => 'Шах';

  @override
  String get categoryCognitive => 'Когниција';

  @override
  String get categoryDeduction => 'Дедукција';

  @override
  String get categoryFitting => 'Уклапање';

  @override
  String get categoryGraph => 'Графови';

  @override
  String get categoryJumping => 'Скакање';

  @override
  String get categoryLogic => 'Логика';

  @override
  String get categoryMatching => 'Упаривање';

  @override
  String get categoryMath => 'Математика';

  @override
  String get categoryMemory => 'Памћење';

  @override
  String get categoryNavigation => 'Навигација';

  @override
  String get categoryNumber => 'Бројеви';

  @override
  String get categoryOptics => 'Оптика';

  @override
  String get categoryPath => 'Путеви';

  @override
  String get categoryPattern => 'Обрасци';

  @override
  String get categoryPuzzle => 'Загонетке';

  @override
  String get categoryRotation => 'Ротација';

  @override
  String get categorySliding => 'Клизање';

  @override
  String get categorySorting => 'Сортирање';

  @override
  String get categorySpatial => 'Просторне';

  @override
  String get categoryStrategy => 'Стратегија';

  @override
  String get categoryToggle => 'Прекидачи';

  @override
  String get categoryTwoPlayer => 'За два играча';

  @override
  String get categoryWord => 'Речи';

  @override
  String get game01Description => 'Спајај плочице до 2048.';

  @override
  String get game02Description =>
      'Упиши цифре 1–9 без понављања у реду, колони и блоку.';

  @override
  String get game03Description => 'Откривај поља и обележи мине.';

  @override
  String get game04Description => 'Једи, расти и не удари у себе.';

  @override
  String get game05Description => 'Слажи падајуће тетромине и чисти редове.';

  @override
  String get game06Description => 'Поређај плочице 1–15 клизањем.';

  @override
  String get game07Description => 'Убацуј жетоне и спој 4 у низу.';

  @override
  String get game08Description => 'Попуни поља по бројевима редова и колона.';

  @override
  String get game09Description => 'Погоди реч од 5 слова из 6 покушаја.';

  @override
  String get game10Description => 'Пребацуј светла док сва не угасиш.';

  @override
  String get game11Description => 'Погоди тајну шифру од 4 боје.';

  @override
  String get game12Description => 'Освоји целу мрежу бирањем боја.';

  @override
  String get game13Description => 'Споји тачке истих боја и попуни сва поља.';

  @override
  String get game14Description => 'Гурај кутије на циљна поља.';

  @override
  String get game15Description => 'Окрећи цеви и споји извор с одводом.';

  @override
  String get game16Description => 'Понови све дужи низ боја.';

  @override
  String get game17Description => 'Окрећи карте и нађи парове.';

  @override
  String get game18Description => 'Потопи непријатељску флоту.';

  @override
  String get game19Description =>
      'Погоди реч пре него што фигура буде обешена.';

  @override
  String get game20Description => 'Нађи скривене речи у мрежи слова.';

  @override
  String get game21Description => 'Реши укрштеницу 5×5.';

  @override
  String get game22Description => 'Поређај 8 плочица клизањем.';

  @override
  String get game23Description => 'Упиши цифре да низови дају задате збирове.';

  @override
  String get game24Description => 'Осенчи поља да нема поновљених бројева.';

  @override
  String get game25Description => 'Подели мрежу на острва и море.';

  @override
  String get game26Description => 'Нацртај једну затворену петљу по бројевима.';

  @override
  String get game27Description => 'Постави сијалице да осветле сва бела поља.';

  @override
  String get game28Description => 'Постави шаторе уз дрвеће да се не додирују.';

  @override
  String get game29Description => 'Састави облик из 3 тракасте загонетке.';

  @override
  String get game30Description => 'Попуни мрежу да сваки кавез даје резултат.';

  @override
  String get game31Description => 'Реши загонетке где слова замењују цифре.';

  @override
  String get game32Description => 'Поређај бројеве да сви збирови буду исти.';

  @override
  String get game33Description => 'Прати сигнале кроз AND/OR/NOT кола.';

  @override
  String get game34Description => 'Мудро узимај предмете и победи.';

  @override
  String get game35Description => 'Затварај квадратиће и скупљај поене.';

  @override
  String get game36Description => 'Спој три у низу.';

  @override
  String get game37Description => 'Ко први споји 5 у низу на табли 15×15.';

  @override
  String get game38Description => 'Преврћи жетоне противника и освоји таблу.';

  @override
  String get game39Description => 'Реши задатке мат у 1 и у 2 потеза.';

  @override
  String get game40Description => 'Поједи све противничке фигуре.';

  @override
  String get game41Description => 'Уклањај слободне парове истих плочица.';

  @override
  String get game42Description => 'Сложи четири боје од аса до краља.';

  @override
  String get game43Description => 'Очисти све карте уз четири слободна поља.';

  @override
  String get game44Description => 'Слажи и уклањај пуне низове исте боје.';

  @override
  String get game45Description => 'Сеј камење и напуни своје складиште.';

  @override
  String get game46Description => 'Премести гомилу дискова на други штап.';

  @override
  String get game47Description => 'Прођи кроз насумично направљен лавиринт.';

  @override
  String get game48Description => 'Гледај како BFS/A* траже најкраћи пут.';

  @override
  String get game49Description => 'Повежи острва правим бројем мостова.';

  @override
  String get game50Description => 'Попуни 0 и 1 уз равнотежу и без дупликата.';

  @override
  String get game51Description => 'Откриј по траговима ко има рибу.';

  @override
  String get game52Description => 'Постави по 2 звезде у ред, колону и област.';

  @override
  String get game53Description =>
      'Пуни термометре по бројевима редова и колона.';

  @override
  String get game54Description => 'Бинарна мрежа 6×6 са правилима равнотеже.';

  @override
  String get game55Description => 'Упиши висине да се слажу видљиве зграде.';

  @override
  String get game56Description => 'Упиши цифре уз знакове мање и веће.';

  @override
  String get game57Description => 'Поређај узастопне бројеве, и дијагонално.';

  @override
  String get game58Description =>
      'Поређај узастопне бројеве усправно и водоравно.';

  @override
  String get game59Description => 'Кавези с рачуном без понављања цифара.';

  @override
  String get game60Description => 'Попуни области 1–N без истих суседа.';

  @override
  String get game61Description => 'Направи симетричне области око тачака.';

  @override
  String get game62Description =>
      'Обоји поља црно и бело; свака боја је спојена.';

  @override
  String get game63Description => 'Нађи скривени распоред домина.';

  @override
  String get game64Description =>
      'Нацртај петљу по правилима белих и црних кругова.';

  @override
  String get game65Description => 'Осенчи поља по бројевима на угловима.';

  @override
  String get game66Description =>
      'Осенчи правоугаона острва са по једним бројем.';

  @override
  String get game67Description => 'Троугловима направи беле правоугаонике.';

  @override
  String get game68Description =>
      'Превлачи блокове и пуни линије на мрежи 10×10.';

  @override
  String get game69Description => 'Сложи 7 делова у силуету.';

  @override
  String get game70Description => 'Уклопи свих 12 пентомина у правоугаоник.';

  @override
  String get game71Description =>
      'Претачи течност и разврстај боје по епруветама.';

  @override
  String get game72Description => 'Разврстај боје у епруветама од 4 дела.';

  @override
  String get game73Description => 'Премештај куглице и разврстај их по бојама.';

  @override
  String get game74Description =>
      'Прескачи клинове док не остане један у средини.';

  @override
  String get game75Description =>
      'Солитер с клиновима на табли у облику ромба.';

  @override
  String get game76Description => 'Померај аутомобиле да ослободиш црвени.';

  @override
  String get game77Description => 'Клизај блокове да ослободиш излазни.';

  @override
  String get game78Description => 'Извези аутомобиле с паркинга.';

  @override
  String get game79Description =>
      'Окрећи плочице да се заједничке ивице слажу.';

  @override
  String get game80Description =>
      'Постави огледала да усмериш ласер ка метама.';

  @override
  String get game81Description => 'Откриј скривена огледала по излазу ласера.';

  @override
  String get game82Description =>
      'Уклони бројеве да редови и колоне дају збир.';

  @override
  String get game83Description => 'Судоку с областима неправилног облика.';

  @override
  String get game84Description => 'Судоку где цифре на стрелици дају круг.';

  @override
  String get game85Description => 'Судоку с кавезима и збировима.';

  @override
  String get game86Description => 'Постави N дама да се не нападају.';

  @override
  String get game87Description => 'Обиђи свако поље тачно једном скакачем.';

  @override
  String get game88Description => 'Обој мапу с 4 боје без истих суседа.';

  @override
  String get game89Description => 'Пређи све ивице једном не дижући оловку.';

  @override
  String get game90Description =>
      'Нађи 3 карте с истим или различитим особинама.';

  @override
  String get game91Description =>
      'Од 4 броја рачунским операцијама направи 24.';

  @override
  String get game92Description => 'Споји 6 бројева да добијеш троцифрен циљ.';

  @override
  String get game93Description => 'Предвиди следећи члан низа бројева.';

  @override
  String get game94Description => 'Додирни оно што не припада.';

  @override
  String get game95Description => 'Запамти и понови шару на мрежи тачака.';

  @override
  String get game96Description => 'Препознај исправно окренут облик.';

  @override
  String get game97Description => 'Додирни боју слова, а не значење речи.';

  @override
  String get game98Description => 'Додирни бљесак што брже можеш.';

  @override
  String get game99Description => 'Реши фразе са замењеним словима.';

  @override
  String get game100Description => 'Котрљај куглицу кроз лавиринт превлачењем.';

  @override
  String get commonScore => 'Поени';

  @override
  String get commonBest => 'Рекорд';

  @override
  String get commonKeepPlaying => 'Настави игру';

  @override
  String get commonNoMovesLeft => 'Нема више потеза';

  @override
  String commonFinalScore(Object score) {
    return 'Коначан резултат: $score';
  }

  @override
  String get commonBoardSize => 'Величина табле';

  @override
  String get commonDifficulty => 'Тежина';

  @override
  String get commonEasy => 'Лако';

  @override
  String get commonMedium => 'Средње';

  @override
  String get commonHard => 'Тешко';

  @override
  String get commonTime => 'Време';

  @override
  String get commonMoves => 'Потези';

  @override
  String get commonLevel => 'Ниво';

  @override
  String get commonPause => 'Пауза';

  @override
  String get commonPlay => 'Играј';

  @override
  String get commonStart => 'Почни';

  @override
  String get commonGameOver => 'Крај игре';

  @override
  String get commonYouWin => 'Победа!';

  @override
  String get commonDrawBoardFull => 'Нерешено — табла је пуна';

  @override
  String commonCellAt(Object row, Object col) {
    return 'Ред $row, колона $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'празно';

  @override
  String commonSolvedInTime(Object time) {
    return 'Решено за $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Решено у $count потеза',
      few: 'Решено у $count потеза',
      one: 'Решено у $count потезу',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'Прикажи помоћ';

  @override
  String get commonRetryPuzzle => 'Понови ову загонетку';

  @override
  String get commonErase => 'Обриши';

  @override
  String get commonDelete => 'Избриши';

  @override
  String get commonYou => 'Ти';

  @override
  String get commonAi => 'AI';

  @override
  String get commonAiDifficulty => 'Јачина AI-ја';

  @override
  String get commonAiThinking => 'AI размишља…';

  @override
  String get commonTapNewGame => 'Додирни „Нова игра“ да играш поново.';

  @override
  String get commonMistakes => 'Грешке';

  @override
  String get commonSolved => 'Решено';

  @override
  String get commonStreak => 'Низ';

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
    return '$size×$size — лакше';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — теже';
  }

  @override
  String get g01Objective =>
      'Спајај плочице док не добијеш плочицу вредну 2048.';

  @override
  String get g01Rule1 =>
      'Превуци прстом (или користи стрелице) да све плочице клизну у једном смеру.';

  @override
  String get g01Rule2 =>
      'Две плочице са истим бројем спајају се у једну дупло вреднију.';

  @override
  String get g01Rule3 =>
      'Нова 2 или 4 појављује се после сваког потеза који мења таблу.';

  @override
  String get g01Rule4 =>
      'Игра се завршава кад је табла пуна и нема више спајања.';

  @override
  String get g01Tip1 => 'Држи највећу плочицу у углу и гради ред ка њој.';

  @override
  String get g01Tip2 =>
      'Не превлачи у смеру који би померио твоју највећу плочицу из угла.';

  @override
  String g01Reached(Object tile) {
    return 'Имаш плочицу $tile!';
  }

  @override
  String get g01KeepGoing => 'Настави за већи резултат.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size до $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size до $target — теже';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size до $target — пространије';
  }

  @override
  String get g01Footer => 'Превуци да помериш плочице.';

  @override
  String get g02Objective =>
      'Попуни сва празна поља тако да сваки ред, колона и блок 3×3 садрже цифре од 1 до 9 тачно једном.';

  @override
  String get g02Rule1 =>
      'Додирни поље да га изабереш, па додирни цифру да је упишеш.';

  @override
  String get g02Rule2 =>
      'Додирни исту цифру поново — или тастер за брисање — да испразниш поље.';

  @override
  String get g02Rule3 => 'Почетне цифре су подебљане и не могу да се мењају.';

  @override
  String get g02Rule4 => 'Поновљене цифре су истакнуте да се грешке лако уоче.';

  @override
  String get g02Tip1 =>
      'Тражи редове, колоне или блокове који већ имају осам цифара.';

  @override
  String get g02Tip2 => 'Ако запнеш, узми помоћ — тачно попуни једно поље.';

  @override
  String get g02RevealCell => 'Откриј једно поље';

  @override
  String g02CellsLeft(Object count) {
    return 'Остало: $count';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Искоришћено $count помоћи — реши без помоћи да поставиш рекорд.',
      few: 'Искоришћене $count помоћи — реши без помоћи да поставиш рекорд.',
      one: 'Искоришћена $count помоћ — реши без помоћи да поставиш рекорд.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => 'Откриј свако поље које не крије мину.';

  @override
  String get g03Rule1 =>
      'Додирни поље да га откријеш. Први додир је увек безбедан.';

  @override
  String get g03Rule2 => 'Број ти говори колико мина додирује то поље.';

  @override
  String get g03Rule3 =>
      'Дуго притисни поље да заставицом обележиш сумњиву мину.';

  @override
  String get g03Rule4 =>
      'Додирни откривен број чије су све мине обележене да откријеш остала поља око њега.';

  @override
  String get g03Rule5 => 'Ако откријеш мину, партија је готова.';

  @override
  String get g03Tip1 =>
      'Почни од средине — први додир увек отвара читаву област.';

  @override
  String get g03Tip2 =>
      'Ако „1“ додирује тачно једно скривено поље, на том пољу је мина.';

  @override
  String g03ClearedIn(Object time) {
    return 'Очишћено за $time';
  }

  @override
  String get g03HitMine => 'Нагазио си мину';

  @override
  String get g03MinesShown => 'Преостале мине су приказане црвеном бојом.';

  @override
  String get g03Mines => 'Мине';

  @override
  String get g03Reveal => 'Откриј';

  @override
  String get g03Flag => 'Обележи';

  @override
  String get g03Flagged => 'обележено';

  @override
  String get g03Hidden => 'скривено';

  @override
  String get g03Mine => 'мина';

  @override
  String get g04Objective => 'Поједи што више хране без судара.';

  @override
  String get g04Rule1 =>
      'Превуци прстом или користи стрелице да управљаш змијом.';

  @override
  String get g04Rule2 => 'Сваки комад хране доноси 10 поена и продужава змију.';

  @override
  String get g04Rule3 => 'Змија је све бржа како расте.';

  @override
  String get g04Rule4 => 'Ударац у зид или сопствено тело завршава игру.';

  @override
  String get g04Tip1 =>
      'Можеш безбедно да пратиш свој реп — он се склања с пута.';

  @override
  String get g04Tip2 => 'У почетку се држи ивица и остави средину слободну.';

  @override
  String get g04Perfect => 'Савршена игра — попунио си таблу!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'Дужина $length · Поени $score';
  }

  @override
  String get g04Length => 'Дужина';

  @override
  String get g04FooterRunning => 'Превуци да скренеш.';

  @override
  String get g04FooterIdle => 'Превуци или притисни „Играј“ за почетак.';

  @override
  String get g05Objective =>
      'Очисти што више редова пре него што гомила стигне до врха.';

  @override
  String get g05Rule1 =>
      'Превуци лево или десно да помериш фигуру; додирни је да је окренеш.';

  @override
  String get g05Rule2 => 'Превуци надоле да одмах спустиш фигуру.';

  @override
  String get g05Rule3 => 'Попуни цео ред да га очистиш и освојиш поене.';

  @override
  String get g05Rule4 =>
      'Чишћење више редова одједном доноси много више поена.';

  @override
  String get g05Rule5 =>
      'На сваких десет редова ниво расте и фигуре падају брже.';

  @override
  String get g05Tip1 => 'Бледи обрис показује где ће фигура пасти.';

  @override
  String get g05Tip2 =>
      'Сачувај фигуру коју не можеш да ставиш и врати је касније.';

  @override
  String get g05Tip3 =>
      'Остави једну колону отворену за дугачку фигуру да очистиш четири реда одједном.';

  @override
  String get g05Lines => 'Редови';

  @override
  String get g05ToppedOut => 'Гомила је стигла до врха';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return 'Редови: $lines · Ниво: $level';
  }

  @override
  String get g05FieldRunning =>
      'Поље за игру. Додирни за окрет; превуци за померање или спуштање.';

  @override
  String get g05FieldIdle => 'Поље за игру. Додирни за почетак.';

  @override
  String get g05Hold => 'Чувај';

  @override
  String get g05Next => 'Следећа';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: празно';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: фигура $piece';
  }

  @override
  String get g05MoveLeft => 'Помери лево';

  @override
  String get g05Rotate => 'Окрени';

  @override
  String get g05HardDrop => 'Спусти одмах';

  @override
  String get g05MoveRight => 'Помери десно';

  @override
  String get g06Objective =>
      'Померај плочице док не буду поређане од 1 до 15, са празнином на крају.';

  @override
  String get g06Rule1 =>
      'Додирни било коју плочицу у истом реду или колони као празно место.';

  @override
  String get g06Rule2 => 'Цео низ између плочице и празнине клизне одједном.';

  @override
  String get g06Rule3 => 'Плочице које су већ на свом месту су истакнуте.';

  @override
  String get g06Tip1 =>
      'Прво реши горњи ред, затим леву колону, па напредуј ка унутра.';

  @override
  String get g06Tip2 => 'Свака подељена табла сигурно може да се реши.';

  @override
  String get g06Placed => 'На месту';

  @override
  String get g06Footer => 'Додирни издигнуту плочицу да клизне.';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return 'Плочица $value, ред $row, колона $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return 'Плочица $value, ред $row, колона $col, може да се помери';
  }

  @override
  String get g07Objective =>
      'Поређај четири своја жетона у низ пре него што то уради AI.';

  @override
  String get g07Rule1 => 'Додирни колону да убациш жетон у њу.';

  @override
  String get g07Rule2 => 'Жетони се слажу одоздо нагоре.';

  @override
  String get g07Rule3 =>
      'Побеђују четири у низу — водоравно, усправно или дијагонално.';

  @override
  String get g07Rule4 => 'Ако се табла попуни без низа, нерешено је.';

  @override
  String get g07Tip1 => 'Средња колона учествује у највише победничких низова.';

  @override
  String get g07Tip2 => 'Тражи потез који ти даје две претње одједном.';

  @override
  String get g07FourInRow => 'Четири у низу.';

  @override
  String get g07AiWins => 'AI побеђује';

  @override
  String get g07TryCentre => 'Следећи пут пробај средњу колону.';

  @override
  String get g07YourTurn => 'Ти си на потезу — додирни колону да убациш жетон.';

  @override
  String g07ColumnDrop(Object col) {
    return 'Колона $col, додирни да убациш';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'Колона $col, пуна';
  }

  @override
  String get g08Objective => 'Попуни поља која чине скривену слику.';

  @override
  String get g08Rule1 =>
      'Бројеви поред реда или колоне редом наводе групе попуњених поља.';

  @override
  String get g08Rule2 =>
      'Ознака „3 1“ значи три попуњена, бар један размак, па једно попуњено.';

  @override
  String get g08Rule3 =>
      'Додирни поље да га попуниш; додирни поново да га испразниш.';

  @override
  String get g08Rule4 =>
      'Користи режим крстића да забележиш поља за која знаш да су празна.';

  @override
  String get g08Rule5 => 'Ознака побледи кад се низ поклопи с њом.';

  @override
  String get g08Tip1 =>
      'Почни од највећих бројева — имају најмање могућих положаја.';

  @override
  String get g08Tip2 =>
      'Свака загонетка се решава дедукцијом; никад не мораш да погађаш.';

  @override
  String get g08ClearMarks => 'Обриши ознаке';

  @override
  String get g08Left => 'Остало';

  @override
  String get g08Complete => 'Слика је готова!';

  @override
  String get g08NoMistakes => 'Решено без иједне грешке.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count грешака успут.',
      few: '$count грешке успут.',
      one: '$count грешка успут.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'Попуни';

  @override
  String get g08Cross => 'Крстић';

  @override
  String get g08Filled => 'попуњено';

  @override
  String get g08Crossed => 'прецртано';

  @override
  String get g09Objective =>
      'Погоди скривену реч од пет слова у шест покушаја.';

  @override
  String get g09Rule1 =>
      'Укуцај реч од пет слова и притисни „УНЕСИ“ да је пошаљеш.';

  @override
  String get g09Rule2 =>
      'Зелена плочица значи да је слово тачно и на правом месту.';

  @override
  String get g09Rule3 =>
      'Жута плочица значи да је слово у речи, али на другом месту.';

  @override
  String get g09Rule4 => 'Сива плочица значи да тог слова уопште нема у речи.';

  @override
  String get g09Rule5 =>
      'Тастатура се боји како откриваш шта је са сваким словом.';

  @override
  String get g09Rule6 =>
      'Тежи режим (пламен, пре првог покушаја): мораш да искористиш сваку добијену помоћ — зелена слова остају на месту, жута морају да се појаве.';

  @override
  String get g09Tip1 => 'Почни речју пуном самогласника и честих сугласника.';

  @override
  String get g09Tip2 =>
      'Поновљено слово добија само онолико ознака колико их има у решењу.';

  @override
  String get g09HardOn => 'Тежи режим: откривено мора да се користи';

  @override
  String get g09HardOff => 'Тежи режим искључен';

  @override
  String get g09TooShort => 'Нема довољно слова';

  @override
  String get g09NotAWord => 'Нема је на списку речи';

  @override
  String get g09RoundOver => 'Партија је завршена';

  @override
  String get g09UseHints => 'Искористи трагове';

  @override
  String g09MustPlace(Object position, Object letter) {
    return 'Слово на месту $position мора бити $letter.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'Покушај мора да садржи $letter.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Решено из $count покушаја',
      few: 'Решено из $count покушаја',
      one: 'Решено из $count покушаја',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'Низ: $count';
  }

  @override
  String get g09NextWord => 'Следећа реч';

  @override
  String g09WordWas(Object word) {
    return 'Реч је била $word';
  }

  @override
  String get g09StreakReset => 'Твој низ је прекинут.';

  @override
  String get g09TryAnother => 'Пробај другу';

  @override
  String get g09HardModeOnTooltip => 'Тежи режим је укључен';

  @override
  String get g09HardModeTooltip => 'Тежи режим (пре првог покушаја)';

  @override
  String get g09Tries => 'Покушаји';

  @override
  String get g09Correct => 'тачно';

  @override
  String get g09WrongPlace => 'погрешно место';

  @override
  String get g09NotInWord => 'није у речи';

  @override
  String get g09NotSubmitted => 'није послато';

  @override
  String get g09Enter => 'УНЕСИ';

  @override
  String get g10Objective => 'Угаси свако светло.';

  @override
  String get g10Rule1 => 'Додир на светло пребацује њега и четири суседна.';

  @override
  String get g10Rule2 => 'Дијагонални суседи се не мењају.';

  @override
  String get g10Rule3 => 'Двапут притиснуто исто светло поништава само себе.';

  @override
  String get g10Rule4 => 'Свака задата загонетка може да се реши.';

  @override
  String get g10Tip1 =>
      'Иди одозго надоле: очисти горњи ред, па користи ред испод њега.';

  @override
  String get g10Tip2 =>
      'Редослед није битан — само која светла притискаш и колико пута.';

  @override
  String get g10Lit => 'Упаљено';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сва светла угашена у $count потеза',
      few: 'Сва светла угашена у $count потеза',
      one: 'Сва светла угашена у $count потезу',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'Додирни светло да пребациш њега и суседе.';

  @override
  String get g10On => 'упаљено';

  @override
  String get g10Off => 'угашено';

  @override
  String get commonColorBlue => 'Плава';

  @override
  String get commonColorYellow => 'Жута';

  @override
  String get commonColorGreen => 'Зелена';

  @override
  String get commonColorRed => 'Црвена';

  @override
  String get commonColorPurple => 'Љубичаста';

  @override
  String get commonColorCyan => 'Цијан';

  @override
  String get commonColorPink => 'Розе';

  @override
  String get commonColorOrange => 'Наранџаста';

  @override
  String get commonColorLime => 'Лимета';

  @override
  String get commonColorNavy => 'Тамноплава';

  @override
  String get commonNormal => 'Нормално';

  @override
  String get commonUndo => 'Опозови';

  @override
  String get commonRestart => 'Изнова';

  @override
  String get commonNewPuzzle => 'Нова загонетка';

  @override
  String get commonNextPuzzle => 'Следећа загонетка';

  @override
  String get commonNextLevel => 'Следећи ниво';

  @override
  String get commonPlayAgain => 'Играј поново';

  @override
  String get commonChooseLevel => 'Изабери ниво';

  @override
  String get commonPairs => 'Парови';

  @override
  String get commonFound => 'Нађено';

  @override
  String get commonWins => 'Победе';

  @override
  String commonBestTime(Object time) {
    return 'Најбоље време: $time';
  }

  @override
  String get commonOutOfMoves => 'Нема више потеза';

  @override
  String get commonDirUp => 'горе';

  @override
  String get commonDirDown => 'доле';

  @override
  String get commonDirLeft => 'лево';

  @override
  String get commonDirRight => 'десно';

  @override
  String get g11Objective =>
      'Откриј скривену шифру од четири боје у десет покушаја.';

  @override
  String get g11Rule1 =>
      'Додирни место да га изабереш, па додирни боју да је ставиш.';

  @override
  String get g11Rule2 => 'Пошаљи кад попуниш сва четири места.';

  @override
  String get g11Rule3 =>
      'Пуна чиодица значи да је боја тачна и на правом месту.';

  @override
  String get g11Rule4 =>
      'Празна чиодица значи да је боја тачна, али на погрешном месту.';

  @override
  String get g11Rule5 => 'Положај чиодица не говори на које се место односе.';

  @override
  String get g11Tip1 =>
      'Прво провери које се боје уопште јављају, па их распореди.';

  @override
  String get g11Tip2 =>
      'Помоћ уноси покушај који се слаже са свим што већ знаш.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · боје: $colors';
  }

  @override
  String get g11SuggestGuess => 'Предложи покушај';

  @override
  String get g11Tries => 'Покушаји';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Разбијено из $count покушаја',
      few: 'Разбијено из $count покушаја',
      one: 'Разбијено из $count покушаја',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'Нема више покушаја';

  @override
  String g11CodeWas(Object code) {
    return 'Шифра је била $code.';
  }

  @override
  String get g11EmptySlot => 'Празно место';

  @override
  String get g11FilledSlot => 'Попуњено место';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return 'тачних: $exact, на погрешном месту: $misplaced';
  }

  @override
  String get g11Submit => 'Пошаљи покушај';

  @override
  String get g12Objective =>
      'Преплави целу таблу једном бојом пре него што потрошиш потезе.';

  @override
  String get g12Rule1 => 'Твоја област почиње у горњем левом углу.';

  @override
  String get g12Rule2 => 'Изабери боју да префарбаш целу своју област.';

  @override
  String get g12Rule3 =>
      'Сва суседна поља те боје придружују се твојој области.';

  @override
  String get g12Rule4 =>
      'Поља се спајају само горе, доле, лево и десно — никад дијагонално.';

  @override
  String get g12Tip1 => 'Свака боја показује колико би ти поља донела.';

  @override
  String get g12Tip2 =>
      'Највећи тренутни добитак није увек најбољи дугорочни потез.';

  @override
  String get g12PlayBestMove => 'Одиграј најбољи потез';

  @override
  String get g12Claimed => 'Освојено';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Преплављено у $count потеза',
      few: 'Преплављено у $count потеза',
      one: 'Преплављено у $count потезу',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return 'Преостало: $count.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return 'Освојено $percent%.';
  }

  @override
  String get g12CurrentColour => 'Тренутна боја';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добитак: $count поља',
      few: 'Добитак: $count поља',
      one: 'Добитак: $count поље',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective => 'Споји сваки пар истих тачака и попуни сва поља.';

  @override
  String get g13Rule1 => 'Превуци од једне тачке до њеног пара да нацрташ цев.';

  @override
  String get g13Rule2 =>
      'Цеви не смеју да се укрштају — цртање преко друге цеви је прекида.';

  @override
  String get g13Rule3 => 'Врати се уназад дуж цеви да поништиш њен део.';

  @override
  String get g13Rule4 => 'Загонетка је решена тек кад су сва поља покривена.';

  @override
  String get g13Tip1 =>
      'Почни од тачака у угловима и уз ивице — имају мање путања.';

  @override
  String get g13Tip2 =>
      'Ако до неког поља може само једна боја, та боја мора да прође кроз њега.';

  @override
  String get g13ClearAll => 'Обриши све цеви';

  @override
  String get g13Filled => 'Попуњено';

  @override
  String get g13Won => 'Све цеви су спојене';

  @override
  String g13WonDetail(Object count) {
    return 'Табла је попуњена; боја: $count.';
  }

  @override
  String get g13Hint => 'Превуци од тачке до њеног пара.';

  @override
  String get g14Objective => 'Угурај сваку кутију на обележено циљно поље.';

  @override
  String get g14Rule1 => 'Превуци прстом или користи стрелице да се крећеш.';

  @override
  String get g14Rule2 => 'Кад кренеш у кутију, гурнеш је за једно поље.';

  @override
  String get g14Rule3 =>
      'Можеш само да гураш — никад да вучеш — и то једну по једну кутију.';

  @override
  String get g14Rule4 =>
      'Кутија са зидовима на две суседне стране више не може да се помери.';

  @override
  String get g14Tip1 =>
      'Кутије угуране у угао су заглављене; игра ће те упозорити.';

  @override
  String get g14Tip2 => 'Слободно опозивај — планирање је боље од погађања.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ниво пређен у $count потеза',
      few: 'Ниво пређен у $count потеза',
      one: 'Ниво пређен у $count потезу',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count гурања.',
      few: '$count гурања.',
      one: '$count гурање.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'Кутија је заглављена у углу';

  @override
  String get g14StuckDetail => 'Опозови или почни ниво изнова.';

  @override
  String get g14Boxes => 'Кутије';

  @override
  String get g14Done => 'Готово';

  @override
  String get g14Wall => 'зид';

  @override
  String get g14You => 'ти';

  @override
  String get g14YouOnGoal => 'ти, на циљу';

  @override
  String get g14Box => 'кутија';

  @override
  String get g14BoxOnGoal => 'кутија, на циљу';

  @override
  String get g14Goal => 'циљ';

  @override
  String get g14Floor => 'под';

  @override
  String get g14LevelFirstSteps => 'Први кораци';

  @override
  String get g14LevelTwoBoxes => 'Две кутије';

  @override
  String get g14LevelCornerStore => 'Продавница на ћошку';

  @override
  String get g14LevelSideBySide => 'Једна уз другу';

  @override
  String get g14LevelCorridor => 'Ходник';

  @override
  String get g14LevelCrossing => 'Раскрсница';

  @override
  String get g14LevelThreeInARow => 'Три у низу';

  @override
  String get g14LevelAroundTheBlock => 'Око блока';

  @override
  String get g14LevelPantry => 'Остава';

  @override
  String get g14LevelZigZag => 'Цик-цак';

  @override
  String get g14LevelFourCorners => 'Четири угла';

  @override
  String get g14LevelWarehouse => 'Складиште';

  @override
  String get g15Objective =>
      'Окрећи цеви тако да свако поље буде повезано са извором.';

  @override
  String get g15Rule1 => 'Додирни поље да га окренеш за четврт круга удесно.';

  @override
  String get g15Rule2 => 'Вода тече из горњег левог угла.';

  @override
  String get g15Rule3 => 'Пуне цеви су истакнуте; суве остају бледе.';

  @override
  String get g15Rule4 =>
      'Загонетка је решена кад вода стигне у свако поље и ниједна цев не остане отворена.';

  @override
  String get g15Tip1 => 'Напредуј од извора ка споља — поље с водом је решено.';

  @override
  String get g15Tip2 =>
      'Поља у угловима и уз ивице имају мање исправних положаја.';

  @override
  String get g15FixTile => 'Намести једно поље';

  @override
  String get g15Turns => 'Окрети';

  @override
  String get g15Fed => 'С водом';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Мрежа спојена у $count окрета',
      few: 'Мрежа спојена у $count окрета',
      one: 'Мрежа спојена у $count окрету',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'Додирни поље да га окренеш.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'отворено: $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'извор, отворено: $sides, $state';
  }

  @override
  String get g15Flowing => 'вода тече';

  @override
  String get g15Dry => 'суво';

  @override
  String get g16Objective => 'Понови низ боја. Сваке рунде је дужи за један.';

  @override
  String get g16Rule1 => 'Гледај како се поља редом пале.';

  @override
  String get g16Rule2 => 'Додирни их истим редоследом.';

  @override
  String get g16Rule3 => 'Једно погрешно поље завршава игру.';

  @override
  String get g16Rule4 => 'Низ се убрзава на сваких пет рунди.';

  @override
  String get g16Tip1 => 'Изговарај боје наглас — звук се лакше памти од слике.';

  @override
  String get g16Tip2 => 'Дуге низове дели на парове уместо да памтиш списак.';

  @override
  String get g16PressStart => 'Притисни „Почни“ за игру';

  @override
  String get g16Watch => 'Гледај низ…';

  @override
  String g16YourTurn(Object count) {
    return 'Ти си на потезу — још: $count';
  }

  @override
  String g16Reached(Object level) {
    return 'Стигао си до нивоа $level';
  }

  @override
  String g16Lit(Object color) {
    return '$color, светли';
  }

  @override
  String get g17Objective => 'Нађи све парове у што мање потеза.';

  @override
  String get g17Rule1 => 'Додирни карту да је окренеш лицем нагоре.';

  @override
  String get g17Rule2 => 'Окрени две карте: ако су исте, остају отворене.';

  @override
  String get g17Rule3 => 'Ако нису исте, обе се окрећу назад.';

  @override
  String get g17Rule4 => 'Један потез је један пар окренутих карата.';

  @override
  String get g17Tip1 =>
      'Ради један по један угао — положај се лакше памти од симбола.';

  @override
  String get g17Tip2 =>
      'Кад окренеш нову карту, изговори шта је и где се налази.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сви парови нађени у $count потеза · $time',
      few: 'Сви парови нађени у $count потеза · $time',
      one: 'Сви парови нађени у $count потезу · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'Нова подела';

  @override
  String get g17Hint => 'Додирни две карте да нађеш пар.';

  @override
  String get g17Matched => 'упарена';

  @override
  String get g17FaceUp => 'отворена';

  @override
  String get g17FaceDown => 'затворена';

  @override
  String g17Card(Object number, Object state) {
    return 'Карта $number, $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return 'Карта $number, $state, симбол $symbol';
  }

  @override
  String get g18Objective =>
      'Потопи свих пет непријатељских бродова пре него што рачунар потопи твоје.';

  @override
  String get g18Rule1 => 'Додирни поље на непријатељској мрежи да гађаш.';

  @override
  String get g18Rule2 => 'Црвено поље је погодак, бледа тачка је промашај.';

  @override
  String get g18Rule3 => 'Бродови су дугачки 5, 4, 3, 3 и 2 поља.';

  @override
  String get g18Rule4 =>
      'Рачунар узвраћа ватру после сваког твог пуцња. Из менија изабери колико добро гађа: Лако гађа насумично, Нормално трага око поготка, Тешко гађа тамо где твоји бродови још могу да буду.';

  @override
  String get g18Tip1 =>
      'Гађај по дијагоналној мрежи — ниједан брод не може да се сакрије од ње.';

  @override
  String get g18Tip2 => 'Кад погодиш, провери ред и колону да нађеш остатак.';

  @override
  String get g18FirstShot => 'Испали први пуцањ.';

  @override
  String get g18YouSank => 'Потопио си непријатељски брод!';

  @override
  String get g18Hit => 'Погодак!';

  @override
  String get g18Miss => 'Промашај.';

  @override
  String g18TheySank(Object event) {
    return '$event Потопили су ти један брод.';
  }

  @override
  String get g18Opponent => 'Противник';

  @override
  String get g18AiEasy => 'Лако — гађа насумично';

  @override
  String get g18AiNormal => 'Нормално — трага после поготка';

  @override
  String get g18AiHard => 'Тешко — гађа где бродови стају';

  @override
  String get g18Shots => 'Пуцњи';

  @override
  String get g18Enemy => 'Његови';

  @override
  String get g18Yours => 'Твоји';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Непријатељска флота уништена из $count пуцњева',
      few: 'Непријатељска флота уништена из $count пуцња',
      one: 'Непријатељска флота уништена из $count пуцња',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'Твоја флота је потопљена';

  @override
  String get g18NewBattle => 'Нова битка';

  @override
  String get g18EnemyWaters => 'Непријатељске воде';

  @override
  String get g18TapToFire => 'Додирни да гађаш';

  @override
  String get g18YourFleet => 'Твоја флота';

  @override
  String get g18IncomingFire => 'Долазна ватра';

  @override
  String get g18HitCell => 'погодак';

  @override
  String g18HitSunk(Object ship) {
    return 'погодак, $ship: потопљен';
  }

  @override
  String get g18MissCell => 'промашај';

  @override
  String get g18Unknown => 'непознато';

  @override
  String get g18Carrier => 'Носач авиона';

  @override
  String get g18Battleship => 'Бојни брод';

  @override
  String get g18Cruiser => 'Крстарица';

  @override
  String get g18Submarine => 'Подморница';

  @override
  String get g18Destroyer => 'Разарач';

  @override
  String get g19Objective => 'Погоди скривену реч слово по слово.';

  @override
  String get g19Rule1 => 'Додирни слово да погађаш.';

  @override
  String get g19Rule2 => 'Тачна слова се откривају свуда где се јављају.';

  @override
  String get g19Rule3 => 'Свако погрешно слово црта нови део фигуре.';

  @override
  String get g19Rule4 => 'После шест промашаја партија је изгубљена.';

  @override
  String get g19Tip1 => 'Почни самогласницима — свака реч има бар један.';

  @override
  String get g19Tip2 =>
      'Категорија је права помоћ; искористи је да сузиш избор.';

  @override
  String get g19WordLength => 'Дужина речи';

  @override
  String get g19AnyLength => 'Било која дужина';

  @override
  String get g19Easy => 'Лако — 8 или више слова';

  @override
  String get g19Medium => 'Средње — 7 слова';

  @override
  String get g19Hard => 'Тешко — 6 или мање слова';

  @override
  String get g19Lives => 'Животи';

  @override
  String g19YouGot(Object word) {
    return 'Погодио си „$word“';
  }

  @override
  String g19WordWas(Object word) {
    return 'Реч је била „$word“';
  }

  @override
  String get g19NextWord => 'Следећа реч';

  @override
  String g19WordLabel(Object letters) {
    return 'Реч: $letters';
  }

  @override
  String get g19Blank => 'празно';

  @override
  String get g19NotTried => 'није пробано';

  @override
  String get g19Correct => 'тачно';

  @override
  String get g19Wrong => 'погрешно';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return 'Погрешни покушаји: $count од $max';
  }

  @override
  String get g19TopicAnimals => 'Животиње';

  @override
  String get g19TopicFood => 'Храна и пиће';

  @override
  String get g19TopicPlaces => 'Места';

  @override
  String get g19TopicScience => 'Наука';

  @override
  String get g19TopicSport => 'Спорт и игре';

  @override
  String get g19TopicArt => 'Музика и уметност';

  @override
  String get g19TopicEveryday => 'Свакодневица';

  @override
  String get g20Objective => 'Нађи све скривене речи у мрежи слова.';

  @override
  String get g20Rule1 =>
      'Речи иду у свим смеровима, и уназад и дијагонално — осим на лаком нивоу, где иду само слева надесно или надоле.';

  @override
  String get g20Rule2 =>
      'У менију изабери Лако (10×10), Нормално (12×12) или Тешко (14×14).';

  @override
  String get g20Rule3 => 'Превуци од првог до последњег слова да означиш реч.';

  @override
  String get g20Rule4 => 'Нађене речи су истакнуте и прецртане на списку.';

  @override
  String get g20Rule5 => 'Загонетка је решена кад нађеш све речи.';

  @override
  String get g20Tip1 => 'Прво тражи ретка слова — брзо сужавају избор.';

  @override
  String get g20Tip2 => 'Провери дијагонале; њих је најлакше превидети.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size, речи: $count';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size, речи: $count, само унапред';
  }

  @override
  String g20Won(Object time) {
    return 'Све речи нађене за $time';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, нађено';
  }

  @override
  String get commonConflict => 'сукоб';

  @override
  String commonDigit(Object digit) {
    return 'Цифра $digit';
  }

  @override
  String get commonNewBoard => 'Нова табла';

  @override
  String get commonNeeded => 'Потребно';

  @override
  String get commonFilled => 'Попуњено';

  @override
  String get commonUndecided => 'неодређено';

  @override
  String get commonCrossed => 'прецртано';

  @override
  String get commonTarget => 'Циљ';

  @override
  String get g22Objective =>
      'Померај плочице док не буду поређане од 1 до 8, са празнином на крају.';

  @override
  String get g22Rule1 => 'Додирни плочицу поред празнине да клизне у њу.';

  @override
  String get g22Rule2 => 'Даље плочице у реду или колони клизе заједно.';

  @override
  String get g22Rule3 => 'Свака подела сигурно може да се реши.';

  @override
  String get g22Tip1 =>
      'Прво заврши горњи ред, затим леву колону — остатак је слагалица 2×2.';

  @override
  String get g22Tip2 =>
      'Циљ показује најмањи могући број потеза од почетне табле.';

  @override
  String get g22Perfect => 'Савршено — решено у најмање могућих потеза';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Решено у $count потеза (најбоље могуће: $best)',
      few: 'Решено у $count потеза (најбоље могуће: $best)',
      one: 'Решено у $count потезу (најбоље могуће: $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'Додирни плочицу уз празнину да клизне.';

  @override
  String get g22Gap => 'Празнина';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'Плочица $value, ред $row, колона $col';
  }

  @override
  String get g22InPlace => 'на месту';

  @override
  String get g22CanMove => 'може да клизне';

  @override
  String get g23Objective =>
      'Попуни сва бела поља цифрама 1–9 тако да сваки низ даје свој задати збир.';

  @override
  String get g23Rule1 => 'Број изнад дијагонале је збир низа десно од њега.';

  @override
  String get g23Rule2 => 'Број испод дијагонале је збир низа испод њега.';

  @override
  String get g23Rule3 => 'Ниједна цифра не сме да се понови у истом низу.';

  @override
  String get g23Rule4 => 'Додирни поље, па додирни цифру да је упишеш.';

  @override
  String get g23Tip1 =>
      'Кратки низови с крајњим збировима су улаз: 3 у два поља могу бити само 1 и 2.';

  @override
  String get g23Tip2 =>
      'Поље које деле два низа ограничено је двоструко — крени оданде.';

  @override
  String get g23Reveal => 'Откриј решење';

  @override
  String get g23Boards => 'Табле';

  @override
  String get g23Won => 'Сви збирови се слажу';

  @override
  String get g23Block => 'Блокирано поље';

  @override
  String g23Clue(Object parts) {
    return 'Задати збир: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'надоле $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'удесно $sum';
  }

  @override
  String get g24Objective =>
      'Осенчи поља тако да се ниједан број не понавља ни у једном реду ни колони.';

  @override
  String get g24Rule1 =>
      'Додирни једном да осенчиш поље, поново да га заокружиш, трећи пут да га очистиш.';

  @override
  String get g24Rule2 => 'Два осенчена поља не смеју да деле ивицу.';

  @override
  String get g24Rule3 =>
      'Сва неосенчена поља морају остати повезана у једну целину.';

  @override
  String get g24Rule4 => 'Вреди сенчити само број који се понавља.';

  @override
  String get g24Tip1 => 'Код три иста броја у низу, средњи остаје.';

  @override
  String get g24Tip2 =>
      'Заокруживање је белешка за тебе — користи га за поља за која си доказао да морају остати.';

  @override
  String get g24Repeats => 'Неки број се још понавља у реду или колони.';

  @override
  String get g24Touching => 'Два осенчена поља се додирују.';

  @override
  String get g24NotRepeat => 'Осенчено поље није било дупликат.';

  @override
  String get g24Split => 'Неосенчена поља су раздвојена на одвојене целине.';

  @override
  String get g24ShadeOne => 'Осенчи једно поље';

  @override
  String get g24Shaded => 'Осенчено';

  @override
  String get g24Won => 'Сви редови и колоне су чисти';

  @override
  String get g24Hint => 'Додирни поље да га осенчиш.';

  @override
  String get commonShaded => 'осенчено';

  @override
  String get g24CircledState => 'заокружено';

  @override
  String get g25Objective =>
      'Обоји мрежу тако да сваки број буде на острву те величине, а остало буде једно повезано море.';

  @override
  String get g25Rule1 =>
      'Додирни поље да мења стање: празно → море → острво → празно.';

  @override
  String get g25Rule2 =>
      'Свако острво садржи тачно један број, једнак његовој величини.';

  @override
  String get g25Rule3 => 'Острва се никад не додирују странама.';

  @override
  String get g25Rule4 => 'Море је из једног дела и нема блок 2×2.';

  @override
  String get g25Tip1 =>
      'Поље између два броја мора бити море — не може припадати обома.';

  @override
  String get g25Tip2 => 'Почни од јединица: сваки сусед јединице је море.';

  @override
  String get g25Pool => 'Блок 2×2 је цео море.';

  @override
  String get g25SeaSplit => 'Море је раздвојено на одвојене делове.';

  @override
  String get g25BadIsland => 'Неко острво има погрешну величину.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Још $count поља је неодређено.',
      few: 'Још $count поља су неодређена.',
      one: 'Још $count поље је неодређено.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'Обоји једно поље';

  @override
  String get g25Sea => 'Море';

  @override
  String get g25Left => 'Остало';

  @override
  String get g25Won => 'Сва острва су праве величине';

  @override
  String g25IslandOf(Object size) {
    return 'острво величине $size';
  }

  @override
  String get g25SeaState => 'море';

  @override
  String get g25IslandState => 'острво';

  @override
  String get g26Objective => 'Нацртај једну затворену петљу дуж тачака.';

  @override
  String get g26Rule1 =>
      'Додирни између две тачке да мењаш: ништа → линија → крстић → ништа.';

  @override
  String get g26Rule2 =>
      'Број казује колико од четири стране тог поља петља користи.';

  @override
  String get g26Rule3 => 'Петља се никад не грана и не пресеца саму себе.';

  @override
  String get g26Rule4 => 'Све линије морају да чине једну петљу, а не више.';

  @override
  String get g26Tip1 =>
      '0 значи да се ниједна страна не користи — одмах прецртај све четири.';

  @override
  String get g26Tip2 =>
      'Крстићи су корисни колико и линије: искључивање ивице сужава остало.';

  @override
  String get g26Start => 'Додирни између две тачке да нацрташ линију.';

  @override
  String get g26Branch => 'Из неке тачке иду више од две линије.';

  @override
  String get g26WrongClue => 'Неки број се не слаже са странама.';

  @override
  String get g26LooseEnd => 'Линија има слободан крај.';

  @override
  String get g26TwoLoops => 'Постоји више од једне петље.';

  @override
  String get g26DrawOne => 'Нацртај једну линију';

  @override
  String get g26Lines => 'Линије';

  @override
  String get g26Won => 'Једна чиста петља';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'Водоравна ивица од реда $row, колона $col, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'Усправна ивица од реда $row, колона $col, $state';
  }

  @override
  String get commonBlank => 'празно';

  @override
  String get g26Line => 'црта';

  @override
  String get g27Objective =>
      'Осветли свако бело поље тако да две сијалице не осветљавају једна другу.';

  @override
  String get g27Rule1 =>
      'Додирни бело поље да мењаш: празно → сијалица → крстић → празно.';

  @override
  String get g27Rule2 =>
      'Сијалица осветљава своје поље и светли дуж реда и колоне док је зид не заустави.';

  @override
  String get g27Rule3 => 'Ниједна сијалица не сме да осветљава другу.';

  @override
  String get g27Rule4 => 'Зид с бројем мора да додирује тачно толико сијалица.';

  @override
  String get g27Tip1 =>
      '0 искључује сва четири поља поред — одмах их прецртај.';

  @override
  String get g27Tip2 =>
      '4 попуњава сва четири; 3 у углу је скоро исто тако одређено.';

  @override
  String get g27SeeEachOther => 'Две сијалице осветљавају једна другу.';

  @override
  String get g27WrongClue => 'Неки зид с бројем има погрешан број сијалица.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Још $count поља је у мраку.',
      few: 'Још $count поља су у мраку.',
      one: 'Још $count поље је у мраку.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'Постави сијалицу';

  @override
  String get g27Bulbs => 'Сијалице';

  @override
  String get g27DarkPill => 'У мраку';

  @override
  String get g27Won => 'Свако поље је осветљено';

  @override
  String get commonWall => 'зид';

  @override
  String g27WallNeeding(Object count) {
    return 'зид који тражи $count';
  }

  @override
  String get g27Lit => 'осветљено';

  @override
  String get g27DarkState => 'мрачно';

  @override
  String get g27Bulb => 'сијалица';

  @override
  String get g28Objective =>
      'Разапни по један шатор поред сваког дрвета, тако да се слажу бројеви редова и колона.';

  @override
  String get g28Rule1 =>
      'Додирни поље да мењаш: празно → шатор → трава → празно.';

  @override
  String get g28Rule2 =>
      'Сваки шатор је у пару с једним дрветом непосредно изнад, испод, лево или десно.';

  @override
  String get g28Rule3 => 'Два шатора не смеју да се додирују, чак ни ћошком.';

  @override
  String get g28Rule4 =>
      'Бројеви казују колико шатора припада том реду или колони.';

  @override
  String get g28Tip1 => 'Ред или колона с 0 може одмах да се попуни травом.';

  @override
  String get g28Tip2 =>
      'Дрво са само једним слободним суседом тамо мора имати шатор.';

  @override
  String get g28Touching => 'Два шатора се додирују.';

  @override
  String get g28NoPairing => 'Шатори се не могу упарити с дрвећем.';

  @override
  String get g28WrongCount => 'Број у неком реду или колони се не слаже.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Треба разапети још $count шатора.',
      few: 'Треба разапети још $count шатора.',
      one: 'Треба разапети још $count шатор.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'Разапни један шатор';

  @override
  String get g28Tents => 'Шатори';

  @override
  String get g28Trees => 'Дрвеће';

  @override
  String get g28Won => 'Свако дрво има свој шатор';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У колону $column иде $count шатора',
      few: 'У колону $column иду $count шатора',
      one: 'У колону $column иде $count шатор',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У ред $row иде $count шатора',
      few: 'У ред $row иду $count шатора',
      one: 'У ред $row иде $count шатор',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'дрво';

  @override
  String get g28Tent => 'шатор';

  @override
  String get g28Grass => 'трава';

  @override
  String get g29Objective =>
      'Попуни поља тако да сваки ред и колона одговарају својим бројевима.';

  @override
  String get g29Rule1 =>
      'Додирни поље да мењаш: непознато → попуњено → исклесано → непознато.';

  @override
  String get g29Rule2 =>
      'Бројеви редом наводе дужине попуњених група дуж те линије.';

  @override
  String get g29Rule3 => 'Групе су раздвојене бар једним исклесаним пољем.';

  @override
  String get g29Rule4 =>
      'Облик је пронађен кад се сваки ред и колона тачно читају.';

  @override
  String get g29Tip1 => 'Број једнак дужини линије попуњава целу линију.';

  @override
  String get g29Tip2 =>
      'Исклесати поље је корисно колико и попунити га — дели групе.';

  @override
  String get g29SettleOne => 'Реши једно поље';

  @override
  String get g29Lines => 'Линије';

  @override
  String get g29Won => 'Облик се тачно чита';

  @override
  String get g29NewShape => 'Нови облик';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Још $count линија не одговара.',
      few: 'Још $count линије не одговарају.',
      one: 'Још $count линија не одговара.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'Колона $column, бројеви $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'Ред $row, бројеви $runs';
  }

  @override
  String get g29Zero => 'нула';

  @override
  String get g29FilledState => 'попуњено';

  @override
  String get g29Carved => 'исклесано';

  @override
  String get g30Objective =>
      'Попуни мрежу тако да сваки ред и колона садрже сваку цифру једном, а сваки кавез даје задати резултат.';

  @override
  String get g30Rule1 => 'Додирни поље, па додирни цифру да је упишеш.';

  @override
  String get g30Rule2 =>
      'Кавез је група поља подебљаног обруба; ознака даје резултат и операцију.';

  @override
  String get g30Rule3 => 'Одузимање и дељење важе у оба смера.';

  @override
  String get g30Rule4 => 'Кавез с голим бројем једноставно садржи ту цифру.';

  @override
  String get g30Tip1 => 'Кавези од једног поља су поклон — прво њих попуни.';

  @override
  String get g30Tip2 =>
      'Кавез од два поља с великим производом обично има мало могућности.';

  @override
  String get g30FillOne => 'Попуни једно поље';

  @override
  String get g30Cages => 'Кавези';

  @override
  String get g30Won => 'Сви кавези се слажу';

  @override
  String g30Holds(Object target) {
    return 'У овом пољу је $target.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'Овај кавез даје $target; поља: $count.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'кавез $label';
  }

  @override
  String get commonCpu => 'CPU';

  @override
  String get commonComputerWins => 'Рачунар побеђује.';

  @override
  String get commonComputerThinking => 'Рачунар размишља…';

  @override
  String get commonDraw => 'Нерешено.';

  @override
  String get commonYourTurnBlack => 'Ти си на потезу — играш црним.';

  @override
  String get commonWinningLine => 'победнички низ';

  @override
  String get commonSelected => 'изабрано';

  @override
  String get commonCanMoveHere => 'може овде';

  @override
  String get commonPuzzle => 'Загонетка';

  @override
  String get g31Objective =>
      'Откриј коју цифру означава свако слово да би сабирање било тачно.';

  @override
  String get g31Rule1 => 'Додирни слово, па додирни цифру да му је доделиш.';

  @override
  String get g31Rule2 => 'Свако слово има другу цифру.';

  @override
  String get g31Rule3 => 'Ниједна реч не почиње нулом.';

  @override
  String get g31Rule4 => 'Загонетка је решена кад је сабирање тачно.';

  @override
  String get g31Tip1 => 'Прво слово дужег резултата скоро увек је 1.';

  @override
  String get g31Tip2 => 'Почни од крајње десне колоне — у њу нема преноса.';

  @override
  String get g31ChoosePuzzle => 'Изабери загонетку';

  @override
  String get g31RevealLetter => 'Откриј једно слово';

  @override
  String get g31Letters => 'Слова';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — решено';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'Загонетка: $puzzle';
  }

  @override
  String get g31AssignAll => 'Додели цифру сваком слову да провериш збир.';

  @override
  String g31Correct(Object total) {
    return '$total — тачно';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total, а резултат гласи $target';
  }

  @override
  String g31Letter(Object letter) {
    return 'Слово $letter';
  }

  @override
  String get g31Unassigned => 'недодељено';

  @override
  String get g31InUse => 'заузето';

  @override
  String get g32Objective =>
      'Поређај бројеве тако да сваки ред, колона и обе дијагонале дају исти збир.';

  @override
  String get g32Rule1 => 'Додирни поље, па додирни број да га поставиш.';

  @override
  String get g32Rule2 => 'Сваки број се користи тачно једном.';

  @override
  String get g32Rule3 => 'Тамна поља су задата и не могу да се померају.';

  @override
  String get g32Rule4 =>
      'Број који је већ на табли премешта се кад га поново поставиш.';

  @override
  String get g32Tip1 => 'Средње поље квадрата 3×3 увек је средњи број, 5.';

  @override
  String get g32Tip2 => 'Линија која је пуна и погрешна биће приказана црвено.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · збир $total';
  }

  @override
  String get g32FillOne => 'Попуни једно поље';

  @override
  String get commonPlaced => 'Стављено';

  @override
  String get g32Lines => 'Линије';

  @override
  String g32Won(Object total) {
    return 'Свака линија даје $total';
  }

  @override
  String g32MustSum(Object total) {
    return 'Свака линија мора да да збир $total.';
  }

  @override
  String get g32Given => 'задато';

  @override
  String get g32LineWrong => 'погрешна линија';

  @override
  String g32Number(Object number) {
    return 'Број $number';
  }

  @override
  String get g32PlacedState => 'стављен';

  @override
  String get g33Objective => 'Одреди шта коло даје на излазу за задате улазе.';

  @override
  String get g33Rule1 => 'Свака рунда даје улазне битове. Прати их кроз кола.';

  @override
  String get g33Rule2 => 'Затим предвиди излаз: додирни 0 или 1.';

  @override
  String get g33Rule3 =>
      'Кад одговориш, жице засветле и покажу шта се стварно десило.';

  @override
  String g33Rule4(Object count) {
    return 'Тачни одговори заредом граде низ. После ручно направљених кола (њих $count) долази насумично коло: ново у свакој рунди.';
  }

  @override
  String get g33Tip1 => 'Ради одозго надоле и записуј сваку жицу.';

  @override
  String get g33Tip2 => 'NAND и NOR су само AND и OR са обрнутим резултатом.';

  @override
  String get g33ChooseCircuit => 'Изабери коло';

  @override
  String get g33RandomOption => 'Насумично коло (ново сваке рунде)';

  @override
  String get g33RandomCircuit => 'Насумично коло';

  @override
  String g33HalfAdder(Object formula) {
    return 'Пренос полусабирача: $formula';
  }

  @override
  String get g33Majority => 'Већина: два или више улаза су 1';

  @override
  String g33Correct(Object value) {
    return 'Тачно — излаз је $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'Излаз је $value, а не $guess';
  }

  @override
  String get g33NextCircuit => 'Следеће коло';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Дубина $depth · $count капија',
      few: 'Дубина $depth · $count капије',
      one: 'Дубина $depth · $count капија',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'Друго коло';

  @override
  String get g33NewInputs => 'Нови улази, исто коло';

  @override
  String g33Input(Object name, Object value) {
    return 'Улаз $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $gate, улази $inputs';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a и $b';
  }

  @override
  String get g33Question => 'Шта коло даје на излазу?';

  @override
  String g33Answer(Object value) {
    return 'Одговор $value';
  }

  @override
  String get g33HintAnd => 'Излаз је 1 само кад су оба улаза 1.';

  @override
  String get g33HintOr => 'Излаз је 1 кад је бар један улаз 1.';

  @override
  String get g33HintNot => 'Излаз је супротан од A. B није повезан.';

  @override
  String get g33HintXor => 'Излаз је 1 кад се улази разликују.';

  @override
  String get g33HintNand => 'Излаз је 0 само кад су оба улаза 1.';

  @override
  String get g33HintAndOr => 'Прво AND прва два, затим OR тог резултата са C.';

  @override
  String get g33HintAndBOrC =>
      'Прво OR последња два, затим AND тог резултата са A.';

  @override
  String get g33HintNotXor => 'Прво обрни A, затим XOR резултата са B.';

  @override
  String get g33HintXorNotC => 'A и B морају да се разликују, а C мора бити 0.';

  @override
  String get g33HintNor => 'NOR је 1 само кад су оба улаза 0.';

  @override
  String get g33HintHalfAdder => 'A мора бити 1 и тачно један од B или C.';

  @override
  String get g33HintMajority => 'Излаз је 1 кад су бар два од три улаза 1.';

  @override
  String get g33HintRandom => 'Ради једно по једно коло и записуј сваку жицу.';

  @override
  String get g34Objective =>
      'Узимај предмете са гомила. Ко узме последњи, одређује изабрано правило.';

  @override
  String get g34Rule1 =>
      'На свом потезу узми било колико предмета са једне гомиле.';

  @override
  String get g34Rule2 => 'Мораш да узмеш бар један.';

  @override
  String get g34Rule3 => 'Рачунар игра савршен Ним — никад не пропушта победу.';

  @override
  String get g34Rule4 =>
      'У менију бирај између „последњи побеђује“ и „последњи губи“.';

  @override
  String get g34Tip1 =>
      'Положај је изгубљен за тебе кад је XOR свих гомила нула.';

  @override
  String get g34Tip2 =>
      'Радије препусти рачунару уравнотежен положај него да похлепно узимаш.';

  @override
  String g34TakeFrom(Object pile) {
    return 'Узми са гомиле $pile.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'Рачунар је узео предмета: $count, са гомиле $pile.';
  }

  @override
  String get g34TapPile => 'Додирни гомилу да узмеш са ње.';

  @override
  String get g34ScoringRule => 'Правило победе';

  @override
  String get g34Left => 'Остало';

  @override
  String get g34WonBanner => 'Победио си савршеног играча';

  @override
  String get g34LostNormal => 'Рачунар је узео последњи предмет';

  @override
  String get g34LostMisere => 'Теби је остао последњи предмет';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Гомила $pile, $count предмета',
      few: 'Гомила $pile, $count предмета',
      one: 'Гомила $pile, $count предмет',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return 'Узми $count';
  }

  @override
  String get g34RuleNormal => 'Последњи побеђује';

  @override
  String get g34RuleNormalDesc => 'Узми последњи предмет и победи.';

  @override
  String get g34RuleMisere => 'Последњи губи';

  @override
  String get g34RuleMisereDesc => 'Губи онај ко мора да узме последњи предмет.';

  @override
  String get g35Objective => 'Затвори више квадратића од рачунара.';

  @override
  String get g35Rule1 =>
      'Додирни између две тачке да нацрташ ивицу најближу прсту.';

  @override
  String get g35Rule2 =>
      'Кад затвориш четврту страну квадратића, он је твој — и опет си на потезу.';

  @override
  String get g35Rule3 => 'Игра се завршава кад су све ивице нацртане.';

  @override
  String get g35Rule4 => 'Побеђује ко има највише квадратића.';

  @override
  String get g35Tip1 => 'Не цртај трећу страну квадратића: тиме га поклањаш.';

  @override
  String get g35Tip2 =>
      'Касније у игри, отварање најкраћег ланца даје најмање квадратића.';

  @override
  String get g35YourTurn => 'Ти си на потезу — додирни између две тачке.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Изједначено, по $count квадратића',
      few: 'Изједначено, по $count квадратића',
      one: 'Изједначено, по $count квадратић',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'Водоравна ивица од реда $row, колона $col';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'Усправна ивица од реда $row, колона $col';
  }

  @override
  String get g35Drawn => 'нацртана';

  @override
  String get g35Open => 'слободна';

  @override
  String get g36Objective => 'Поређај своје знакове у низ пре рачунара.';

  @override
  String get g36Rule1 => 'Ти си X и увек играш први.';

  @override
  String get g36Rule2 => 'Додирни празно поље да ставиш свој знак.';

  @override
  String get g36Rule3 =>
      'Класична игра тражи три у низу; гомоку тражи четири на табли 5×5.';

  @override
  String get g36Rule4 => 'Низ може ићи водоравно, усправно или дијагонално.';

  @override
  String get g36Tip1 =>
      'Рачунар на 3×3 игра савршено — најбоље што можеш је нерешено.';

  @override
  String get g36Tip2 => 'На 3×3 је најјаче отварање узети средину.';

  @override
  String get g36YourTurn => 'Ти си на потезу — играш X.';

  @override
  String get g36Variant => 'Варијанта';

  @override
  String get g36WinDrawLoss => 'П/Н/И';

  @override
  String get g36DrawBanner => 'Нико није могао да направи низ';

  @override
  String get g36Won => 'Стигао си први';

  @override
  String get g36Lost => 'Рачунар је стигао први';

  @override
  String get g36Gomoku => 'Гомоку 5×5';

  @override
  String get g37Objective => 'Поређај пет својих камена у низ пре рачунара.';

  @override
  String get g37Rule1 => 'Ти си црни (●) и увек играш први.';

  @override
  String get g37Rule2 => 'Додирни пресек да ставиш камен.';

  @override
  String get g37Rule3 =>
      'Низ од пет може ићи водоравно, усправно или дијагонално.';

  @override
  String get g37Rule4 => 'Камење се никад не заробљава и не уклања.';

  @override
  String get g37Tip1 =>
      'Отворена тројка — три камена са слободним крајевима — ако се занемари, постаје незаустављива четворка.';

  @override
  String get g37Tip2 =>
      'Пази на оба краја сваког низа; низ затворен са обе стране никад не може стићи до пет.';

  @override
  String get g37Tip3 => 'Опозив враћа твој потез и одговор рачунара заједно.';

  @override
  String get g37Full => 'Табла је пуна — нерешено.';

  @override
  String get g37WinLoss => 'П/И';

  @override
  String get g37DrawBanner => 'Нико није могао да споји пет';

  @override
  String get g37Won => 'Пет у низу';

  @override
  String get g37Lost => 'Рачунар је први спојио пет';

  @override
  String get g37BlackStone => 'црни камен';

  @override
  String get g37WhiteStone => 'бели камен';

  @override
  String get g38Objective => 'Заврши са више жетона на табли од рачунара.';

  @override
  String get g38Rule1 => 'Ти си црни (●) и увек играш први.';

  @override
  String get g38Rule2 =>
      'Потез мора да укљешти низ жетона рачунара између жетона који стављаш и неког твог.';

  @override
  String get g38Rule3 =>
      'Сваки укљештени жетон прелази у твоју боју, у свим смеровима одједном.';

  @override
  String get g38Rule4 =>
      'Ако немаш дозвољен потез, прескачеш, а друга страна игра поново.';

  @override
  String get g38Rule5 => 'Игра се завршава кад ниједна страна не може да игра.';

  @override
  String get g38Tip1 =>
      'Углови се никад не могу преврнути назад — то су најјача поља на табли.';

  @override
  String get g38Tip2 =>
      'Избегавај поља уз празан угао; обично га поклањају противнику.';

  @override
  String get g38Tip3 =>
      'Велика рана предност је замка. Мање жетона у средини партије често значи више избора касније.';

  @override
  String g38DrawEach(Object count) {
    return 'Нерешено — по $count.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'Победа $you–$cpu.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'Рачунар побеђује $cpu–$you.';
  }

  @override
  String get g38Passed => 'Рачунар није имао потез — опет си ти на реду.';

  @override
  String get g38DrawBanner => 'Табла је подељена напола';

  @override
  String get g38Won => 'Имаш више жетона';

  @override
  String get g38Lost => 'Рачунар има више жетона';

  @override
  String get g38BlackDisc => 'црни жетон';

  @override
  String get g38WhiteDisc => 'бели жетон';

  @override
  String get g38Playable => 'може се играти';

  @override
  String get g39Objective => 'Нађи потез који води у мат. Бели увек игра први.';

  @override
  String get g39Rule1 => 'Додирни своју фигуру, па поље на које треба да иде.';

  @override
  String get g39Rule2 => 'Поља на која сме да стане су означена.';

  @override
  String get g39Rule3 =>
      'Мат у 1 тражи један потез; мат у 2 тражи и други, после одговора црног.';

  @override
  String get g39Rule4 =>
      'Прихвата се сваки потез који заиста матира, а не само један задати одговор.';

  @override
  String get g39Tip1 =>
      'Прво тражи шахове, па провери на који од њих краљ не може да одговори.';

  @override
  String get g39Tip2 =>
      'Краља без слободних поља често матира фигура јер га његове сопствене фигуре блокирају.';

  @override
  String get g39Tip3 => 'Откривање одигра решење ако желиш да га видиш.';

  @override
  String get g39Solved => 'Шах-мат — браво.';

  @override
  String get g39FinishIt => 'Сад га заврши.';

  @override
  String g39Replied(Object move) {
    return 'Црни је одиграо $move. Сад заврши.';
  }

  @override
  String get g39Wrong => 'Није тај потез — пробај поново.';

  @override
  String get g39Puzzles => 'Задаци';

  @override
  String g39AllOption(Object count) {
    return 'Сви задаци ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'Мат у једном потезу ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'Мат у два — теже ($count)';
  }

  @override
  String get g39Reveal => 'Откриј решење';

  @override
  String get g39MateIn1 => 'Мат у 1 потезу';

  @override
  String get g39MateIn2 => 'Мат у 2 потеза';

  @override
  String get commonPuzzlePrevious => 'Претходна загонетка';

  @override
  String get commonPuzzleNext => 'Следећа загонетка';

  @override
  String g39Title1(Object piece) {
    return 'Мат у 1 — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return 'Мат у 2 — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'Кључна фигура: $piece на $square. Један њен потез одмах завршава.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'Кључна фигура: $piece на $square. Почни њом — сваки одговор црног води у мат.';
  }

  @override
  String get g39King => 'Краљ';

  @override
  String get g39Queen => 'Дама';

  @override
  String get g39Rook => 'Топ';

  @override
  String get g39Bishop => 'Ловац';

  @override
  String get g39Knight => 'Скакач';

  @override
  String get g39Pawn => 'Пешак';

  @override
  String get g39WhiteKing => 'бели краљ';

  @override
  String get g39WhiteQueen => 'бела дама';

  @override
  String get g39WhiteRook => 'бели топ';

  @override
  String get g39WhiteBishop => 'бели ловац';

  @override
  String get g39WhiteKnight => 'бели скакач';

  @override
  String get g39WhitePawn => 'бели пешак';

  @override
  String get g39BlackKing => 'црни краљ';

  @override
  String get g39BlackQueen => 'црна дама';

  @override
  String get g39BlackRook => 'црни топ';

  @override
  String get g39BlackBishop => 'црни ловац';

  @override
  String get g39BlackKnight => 'црни скакач';

  @override
  String get g39BlackPawn => 'црни пешак';

  @override
  String get g40Objective =>
      'Поједи све фигуре рачунара или га остави без потеза.';

  @override
  String get g40Rule1 => 'Ти си црвени и играш први, навише по табли.';

  @override
  String get g40Rule2 =>
      'Фигуре се крећу за једно поље дијагонално на тамно поље.';

  @override
  String get g40Rule3 => 'Прескочи суседну противничку фигуру да је поједеш.';

  @override
  String get g40Rule4 => 'Једење је обавезно — ако можеш да скочиш, мораш.';

  @override
  String get g40Rule5 =>
      'Скок који може да се настави мора да се настави, у истом потезу.';

  @override
  String get g40Rule6 =>
      'Фигура која стигне до последњег реда постаје дама, а дама иде у оба смера.';

  @override
  String get g40Tip1 =>
      'Пошто је једење обавезно, нуђењем фигуре можеш да одвучеш рачунар тамо где не жели.';

  @override
  String get g40Tip2 => 'Ако чуваш свој задњи ред, рачунар тешко добија даму.';

  @override
  String get g40Tip3 =>
      'Ако 80 потеза нема једења ни потеза обичном фигуром, партија је нерешена.';

  @override
  String get g40DrawStatus => 'Нерешено — дуго нема напретка.';

  @override
  String get g40KeepJumping => 'Настави да скачеш — мораш.';

  @override
  String get g40MustCapture => 'Мораш да једеш.';

  @override
  String get g40YourTurn => 'Ти си на потезу — играш црвеним.';

  @override
  String get g40DrawBanner => 'Ниједна страна није могла да напредује';

  @override
  String get g40Won => 'Очистио си таблу';

  @override
  String get g40Lost => 'Рачунар је очистио таблу';

  @override
  String get g40RedPiece => 'црвена фигура';

  @override
  String get g40RedKing => 'црвена дама';

  @override
  String get g40BlackPiece => 'црна фигура';

  @override
  String get g40BlackKing => 'црна дама';

  @override
  String get g40Movable => 'може да се помери';

  @override
  String commonColumn(Object column) {
    return 'Колона $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'Колона $column, карта $position';
  }

  @override
  String get commonFaceDown => 'окренута надоле';

  @override
  String commonFoundation(Object suit) {
    return 'Темељ: $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$rank, $suit';
  }

  @override
  String get commonRankAce => 'Ас';

  @override
  String get commonRankJack => 'Жандар';

  @override
  String get commonRankQueen => 'Дама';

  @override
  String get commonRankKing => 'Краљ';

  @override
  String get commonSuitSpades => 'пик';

  @override
  String get commonSuitHearts => 'херц';

  @override
  String get commonSuitDiamonds => 'каро';

  @override
  String get commonSuitClubs => 'треф';

  @override
  String get commonHome => 'Сложено';

  @override
  String get commonNewDeal => 'Нова подела';

  @override
  String get commonAllFoundations => 'Сва четири темеља су сложена.';

  @override
  String get commonTapDestination => 'Додирни где карта треба да иде.';

  @override
  String get commonHint => 'Помоћ';

  @override
  String get commonOpponent => 'Противник';

  @override
  String commonPlayingLevel(Object level) {
    return 'Ниво игре: $level';
  }

  @override
  String get commonNotRecordedHint => 'Не уписује се — користио си помоћ';

  @override
  String get commonLeft => 'Остало';

  @override
  String get commonGiven => 'задато';

  @override
  String get commonPlayable => 'може се играти';

  @override
  String get g41Objective => 'Очисти свих 144 плочице узимајући исте парове.';

  @override
  String get g41Rule1 =>
      'Плочица је слободна кад ништа не лежи на њој и лева или десна страна јој је отворена.';

  @override
  String get g41Rule2 => 'Додирни две слободне исте плочице да их узмеш.';

  @override
  String get g41Rule3 =>
      'Сваки цвет се упарује са сваким цветом, а свако годишње доба са сваким годишњим добом.';

  @override
  String get g41Rule4 =>
      'Мешање поново дели преостале плочице кад останеш без потеза.';

  @override
  String get g41Tip1 =>
      'Свака подела се може очистити, али не води сваки дозвољен потез ка победи.';

  @override
  String get g41Tip2 =>
      'Прво узимај плочице с врха и са крајева — оне највише откључавају.';

  @override
  String get g41Tip3 =>
      'Опозив враћа корак ако се заглавиш; помоћ показује пар који и даље води до краја.';

  @override
  String get g41Cleared => 'Табла је очишћена.';

  @override
  String get g41NoMovesUndo => 'Нема потеза — опозови или промешај.';

  @override
  String get g41NoMovesShuffle => 'Нема потеза — промешај да наставиш.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остало је $count плочица.',
      few: 'Остале су $count плочице.',
      one: 'Остала је $count плочица.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'Промешај';

  @override
  String get g41Shuffles => 'Мешања';

  @override
  String get g41NoShuffle => 'Очишћено без мешања';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Очишћено уз $count мешања',
      few: 'Очишћено уз $count мешања',
      one: 'Очишћено уз $count мешање',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'Плочица $slot';
  }

  @override
  String get g41Free => 'слободна';

  @override
  String get g41Blocked => 'блокирана';

  @override
  String get g41Hinted => 'предложена';

  @override
  String g41Circles(Object number) {
    return 'Кругови $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'Бамбус $number';
  }

  @override
  String g41Characters(Object number) {
    return 'Знакови $number';
  }

  @override
  String get g41WindEast => 'Источни ветар';

  @override
  String get g41WindSouth => 'Јужни ветар';

  @override
  String get g41WindWest => 'Западни ветар';

  @override
  String get g41WindNorth => 'Северни ветар';

  @override
  String get g41DragonRed => 'Црвени змај';

  @override
  String get g41DragonGreen => 'Зелени змај';

  @override
  String get g41DragonWhite => 'Бели змај';

  @override
  String g41Flower(Object number) {
    return 'Цвет $number';
  }

  @override
  String g41Season(Object number) {
    return 'Годишње доба $number';
  }

  @override
  String get g42Objective => 'Сложи сва четири темеља од аса до краља.';

  @override
  String get g42Rule1 =>
      'Додирни карту да је узмеш, па место где треба да иде. Опозив враћа потез, а и сам се рачуна као потез.';

  @override
  String get g42Rule2 =>
      'У колонама се карте слажу надоле, наизменичним бојама.';

  @override
  String get g42Rule3 => 'Само краљ може да заузме празну колону.';

  @override
  String get g42Rule4 =>
      'Низ карата се помера заједно само ако је већ поређан.';

  @override
  String get g42Rule5 =>
      'Додирни шпил да окренеш карту — или три одједном, где се игра само горња, ако у менију изабереш „Вуци три“. Кад се шпил потроши, враћа се.';

  @override
  String get g42Tip1 =>
      'Рано окрећи карте лицем надоле — затрпана колона је мртав терет.';

  @override
  String get g42Tip2 =>
      'Ако карту пребрзо пошаљеш на темељ, може да заглави ону којој је требала. Увек је можеш вратити доле.';

  @override
  String get g42Tip3 =>
      'Кад су све карте откривене, преузима дугме за завршетак.';

  @override
  String get g42EveryCardUp => 'Све карте су откривене — заврши.';

  @override
  String g42HomeCount(Object count) {
    return 'Сложено: $count од 52.';
  }

  @override
  String get g42Draw => 'Вуци';

  @override
  String get g42DrawOne => 'Вуци једну карту';

  @override
  String get g42DrawThree => 'Вуци три — теже';

  @override
  String get g42Finish => 'Заврши';

  @override
  String get g42StockRecycle => 'Шпил је празан, додирни да га вратиш';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Шпил, $count карата',
      few: 'Шпил, $count карте',
      one: 'Шпил, $count карта',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'Одбачене';

  @override
  String get g43Objective => 'Сложи сва четири темеља од аса до краља.';

  @override
  String get g43Rule1 =>
      'Све карте су откривене од почетка — ништа није скривено.';

  @override
  String get g43Rule2 => 'Опозив враћа потез, а и сам се рачуна као потез.';

  @override
  String get g43Rule3 =>
      'У колонама се карте слажу надоле, наизменичним бојама.';

  @override
  String get g43Rule4 => 'Свака карта може да заузме празну колону.';

  @override
  String get g43Rule5 => 'У слободно поље стаје једна карта.';

  @override
  String get g43Rule6 =>
      'Низ се помера само ако слободна поља могу да га пренесу карту по карту.';

  @override
  String get g43Tip1 =>
      'Ограничење је (слободна поља + 1) × 2 за сваку празну колону, па слободна поља омогућавају уопште било какво померање.';

  @override
  String get g43Tip2 =>
      'Испражњена колона вреди више него што изгледа — удвостручује колико можеш да пренесеш.';

  @override
  String get g43Tip3 =>
      'Скоро свака подела се може решити, па је ћорсокак обично погрешан потез, а не лоша срећа.';

  @override
  String get g43NoMoves => 'Нема потеза — подели поново.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Држиш $count карата — додирни одредиште.',
      few: 'Држиш $count карте — додирни одредиште.',
      one: 'Држиш $count карту — додирни одредиште.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Можеш одједном да преместиш $count карата.',
      few: 'Можеш одједном да преместиш $count карте.',
      one: 'Можеш одједном да преместиш $count карту.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'Слободно поље $number';
  }

  @override
  String get g44Objective =>
      'Сложи осам низова од краља до аса. Сваки сложен низ напушта таблу.';

  @override
  String get g44Rule1 =>
      'Премести карту на ону тачно за један јачу — 7 иде на 8.';

  @override
  String get g44Rule2 =>
      'Опадајући низ се помера као целина ако ништа не лежи на њему.';

  @override
  String get g44Rule3 => 'Свака карта може да заузме празну колону.';

  @override
  String get g44Rule4 =>
      'Дељење додаје по једну карту у сваку колону, али само кад нема празних колона.';

  @override
  String get g44Rule5 => 'Откривена карта лицем надоле се окреће.';

  @override
  String get g44Tip1 =>
      'Испразни колону кад можеш — то је једино место за краља.';

  @override
  String get g44Tip2 =>
      'Пре дељења провери да ли свака колона може да прими нову карту; лоше дељење се тешко исправља.';

  @override
  String get g44Tip3 =>
      'Опозив је неограничен до последњег дељења, па пробање не кошта ништа.';

  @override
  String get g44AllRuns => 'Свих осам низова је сложено.';

  @override
  String get g44HoldingOne => 'Држиш карту — додирни куда иде.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Држиш $count карата — додирни куда иду.',
      few: 'Држиш $count карте — додирни куда иду.',
      one: 'Држиш $count карту — додирни куда иде.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'Нема потеза и нема шта да се опозове.';

  @override
  String get g44FillEmpty => 'Попуни празну колону пре дељења.';

  @override
  String get g44NoMoves => 'Нема потеза — опозови или подели поново.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остало је још $count дељења',
      few: 'Остала су још $count дељења',
      one: 'Остало је још $count дељење',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count карата је лицем надоле.',
      few: '$count карте су лицем надоле.',
      one: '$count карта је лицем надоле.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'Низови';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return 'Сложени низови: $done од $total';
  }

  @override
  String g44Deal(Object count) {
    return 'Подели ($count)';
  }

  @override
  String get g44CanDrop => 'може овде';

  @override
  String get g45Objective => 'Заврши са више камења у складишту од противника.';

  @override
  String get g45Rule1 => 'Додирни једну од својих шест рупа да покупиш камење.';

  @override
  String get g45Rule2 =>
      'Камење се спушта по један у рупу, супротно казаљци на сату, и у твоје складиште, али никад у противничко.';

  @override
  String get g45Rule3 =>
      'Ако последњи камен падне у твоје складиште, играш поново.';

  @override
  String get g45Rule4 =>
      'Ако падне у празну рупу на твојој страни, освајаш тај камен и све из супротне рупе.';

  @override
  String get g45Rule5 =>
      'Кад једна страна остане без камења, другој припада оно што је преостало.';

  @override
  String get g45Tip1 =>
      'Бесплатни потези се ређају — тражи рупу чији број тачно стиже до складишта, па тражи опет.';

  @override
  String get g45Tip2 => 'Празна рупа на твојој страни је замка која чека плен.';

  @override
  String get g45Tip3 =>
      'Пази шта потез оставља насупрот празним рупама противника.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'Победа $you–$opponent.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'Противник побеђује $opponent–$you.';
  }

  @override
  String g45Draw(Object count) {
    return 'Нерешено, по $count.';
  }

  @override
  String get g45Thinking => 'Противник размишља…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Освојено $count каменова.',
      few: 'Освојена $count камена.',
      one: 'Освојен $count камен.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'Бесплатан потез — играј опет.';

  @override
  String get g45OpponentFreeTurn => 'Противник добија бесплатан потез.';

  @override
  String get g45YourTurn => 'Ти си на потезу — додирни своју рупу.';

  @override
  String g45OpponentPit(Object number) {
    return 'Противникова рупа $number';
  }

  @override
  String g45YourPit(Object number) {
    return 'Твоја рупа $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, $count каменова',
      few: '$place, $count камена',
      one: '$place, $count камен',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'Твоје складиште';

  @override
  String get g45OpponentStore => 'Складиште противника';

  @override
  String get g46Objective => 'Премести целу гомилу на други штап.';

  @override
  String get g46Rule1 =>
      'Додирни штап да подигнеш горњи диск, па додирни где треба да иде.';

  @override
  String get g46Rule2 => 'Помера се само један диск одједном.';

  @override
  String get g46Rule3 => 'Диск никад не сме да буде на мањем диску.';

  @override
  String get g46Rule4 => 'Важи ако завршиш на било ком од друга два штапа.';

  @override
  String get g46Tip1 =>
      'N дискова у најбољем случају тражи 2^N − 1 потеза: 7 за три, 63 за шест.';

  @override
  String get g46Tip2 =>
      'Да би преместио N дискова, прво мораш да склониш N−1 — то је цела загонетка у једној реченици.';

  @override
  String get g46Tip3 => 'Опозив је бесплатан — одузима потез и из бројача.';

  @override
  String g46SolvedPerfect(Object count) {
    return 'Решено за $count потеза — најмање могуће.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return 'Решено за $moves потеза; вишак: $wasted.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'Пробај диск $disc: $from → $to.';
  }

  @override
  String get g46TapPeg => 'Додирни штап да га спустиш.';

  @override
  String g46MovesLeft(Object count) {
    return 'Најмањи број потеза одавде: $count.';
  }

  @override
  String get g46BestPossible => 'Најбоље';

  @override
  String g46PerfectBanner(Object count) {
    return 'Савршено — потеза: $count';
  }

  @override
  String g46FewestFor(Object count) {
    return 'Најмање могуће, дискова: $count';
  }

  @override
  String g46FewestIs(Object count) {
    return '$count је најмање могуће';
  }

  @override
  String get g46Discs => 'Дискови';

  @override
  String g46Peg(Object name) {
    return 'Штап $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'дискови $list';
  }

  @override
  String get g46HintTarget => 'предложени циљ';

  @override
  String get g47Objective => 'Дођи од горњег левог угла до звезде доле десно.';

  @override
  String get g47Rule1 =>
      'Превуци по лавиринту или користи стрелице да пређеш једно поље.';

  @override
  String get g47Rule2 => 'Зидови блокирају кретање — пролазиш само кроз отвор.';

  @override
  String get g47Rule3 =>
      'Сваки лавиринт има тачно један пут између било која два поља.';

  @override
  String get g47Rule4 =>
      'Рачунају се и кораци уназад, па те погрешно скретање кошта двоструко.';

  @override
  String get g47Tip1 =>
      'Помоћ показује следећи потез на најкраћем путу од места где си, а не од почетка.';

  @override
  String get g47Tip2 =>
      'Партија у којој си користио помоћ не уписује се као рекорд.';

  @override
  String get g47Tip3 =>
      'Праћење зида с једне стране увек изводи из савршеног лавиринта, мада ретко најкраћим путем.';

  @override
  String g47SolvedPerfect(Object count) {
    return 'Решено у $count корака — најмање могуће.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return 'Решено у $steps корака — могло је у $optimal.';
  }

  @override
  String get g47RouteShown => 'Пут је приказан.';

  @override
  String get g47KeepGoing => 'Само напред.';

  @override
  String g47TryMoving(Object direction) {
    return 'Пробај да идеш: $direction.';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'Најмањи број корака одавде: $count.';
  }

  @override
  String get g47BackToStart => 'Назад на старт';

  @override
  String get g47Steps => 'Кораци';

  @override
  String get g47Shortest => 'Најкраће';

  @override
  String g47PerfectBanner(Object count) {
    return 'Савршен пут — кораци: $count';
  }

  @override
  String g47SolvedBanner(Object count) {
    return 'Решено, кораци: $count';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'Најкраћи пут, кораци: $count';
  }

  @override
  String get g47NewMaze => 'Нови лавиринт';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'Лавиринт $size пута $size. Ти си у реду $row, колони $col. Корака до циља: $steps.';
  }

  @override
  String get g47Solve => 'Реши';

  @override
  String g47Move(Object direction) {
    return 'Помери: $direction';
  }

  @override
  String get g47Blocked => 'блокирано';

  @override
  String get g48Objective =>
      'Гледај како два алгоритма траже најкраћи пут кроз исту мрежу и колико различито раде.';

  @override
  String get g48Rule1 =>
      'Превлачи по мрежи да црташ зидове или додирни зид да га уклониш.';

  @override
  String get g48Rule2 => 'Зелени угао је почетак, а црвени циљ.';

  @override
  String get g48Rule3 =>
      'Претрага у ширину равномерно се шири у свим смеровима.';

  @override
  String get g48Rule4 =>
      'A* користи преостало растојање као водич, па циља ка циљу.';

  @override
  String get g48Rule5 =>
      'Оба увек враћају најкраћи пут — разлика је у томе колико посла уложе да га нађу.';

  @override
  String get g48Tip1 =>
      'Покрени оба на истој мрежи да видиш разлику: A* обично гледа једва нешто више од половине поља.';

  @override
  String get g48Tip2 =>
      'Зазидај ходник и A* губи предност — процена помаже само кад је права линија отприлике тачна.';

  @override
  String get g48Tip3 =>
      'Насумичне мреже увек остављају пут отвореним, па претрага не пада док га сам не затвориш.';

  @override
  String get g48Searching => 'Тражим…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'Нацртај зидове, па покрени $algorithm.';
  }

  @override
  String get g48NoRouteRemove =>
      'Нема пута — уклони зид или насумично направи мрежу.';

  @override
  String get g48NoRoute => 'Нема пута до циља.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm је прегледао мање поља него $other; разлика: $count.';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm је прегледао више поља него $other; разлика: $count.';
  }

  @override
  String get g48Same => 'Оба су прегледала исти број поља.';

  @override
  String g48Found(Object steps, Object cells) {
    return 'Пут нађен. Кораци: $steps, прегледана поља: $cells.';
  }

  @override
  String get g48LookedAt => 'Прегледано';

  @override
  String get g48Route => 'Пут';

  @override
  String get g48BestAStar => 'Рекорд A*';

  @override
  String g48Run(Object algorithm) {
    return 'Покрени $algorithm';
  }

  @override
  String get g48Random => 'Насумично';

  @override
  String get g48Clear => 'Очисти';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm: прегледана поља $cells, пут $steps корака';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: поља $cells · кораци $steps';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'Мрежа, зидови: $walls. Претражена поља: $cells.';
  }

  @override
  String get g48NoRouteShown => 'Пут није приказан.';

  @override
  String g48RouteOf(Object steps) {
    return 'Пут, кораци: $steps.';
  }

  @override
  String get g48BfsDesc => 'Истражује равномерно у свим смеровима.';

  @override
  String get g48AStarDesc => 'Циља ка циљу помоћу Менхетн растојања.';

  @override
  String get g49Objective =>
      'Повежи сва острва мостовима тако да свако има тачно свој број, а сва острва чине једну целину.';

  @override
  String get g49Rule1 =>
      'Додирни једно острво, па друго, да изградиш мост између њих.';

  @override
  String get g49Rule2 =>
      'Додирни исти пар поново за дупли мост, а још једном да га уклониш.';

  @override
  String get g49Rule3 =>
      'Мостови иду право водоравно или усправно — никад дијагонално.';

  @override
  String get g49Rule4 =>
      'Мостови не смеју да се укрштају ни да прелазе преко острва.';

  @override
  String get g49Rule5 =>
      'Острво је готово кад се број мостова поклопи с његовим бројем.';

  @override
  String get g49Tip1 =>
      'Острво с бројем 8 мора имати по два моста у сва четири смера, па је њих увек сигурно нацртати прве.';

  @override
  String get g49Tip2 =>
      'Два острва с бројем 1 никад не смеју да се споје — тај пар би остао одсечен од свих.';

  @override
  String get g49Tip3 =>
      'Није довољно испунити бројеве: сва острва морају чинити једну целину.';

  @override
  String get g49Building => 'Правим загонетку…';

  @override
  String get g49Connected => 'Сва острва су повезана.';

  @override
  String g49NeedsMore(Object count) {
    return 'Додирни друго острво — овом треба још: $count.';
  }

  @override
  String get g49IslandDone =>
      'Ово острво је готово. Додирни друго да повежеш негде другде.';

  @override
  String get g49NotConnected =>
      'Сви бројеви су испуњени, али острва нису сва повезана.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Још $count острва чека мостове.',
      few: 'Још $count острва чекају мостове.',
      one: 'Још $count острво чека мостове.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'Уклони мостове';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'Острво, ред $row, колона $col, треба $needed, има $built';
  }

  @override
  String get g49Done => 'готово';

  @override
  String get g50Objective =>
      'Попуни свако празно поље са 0 или 1 а да не прекршиш ниједно правило.';

  @override
  String get g50Rule1 => 'Додирни поље да мењаш: празно, 0, 1, па опет празно.';

  @override
  String get g50Rule2 =>
      'Три исте цифре не смеју бити једна поред друге, ни водоравно ни усправно.';

  @override
  String get g50Rule3 =>
      'Сваки ред и свака колона имају једнак број нула и јединица.';

  @override
  String get g50Rule4 => 'Ниједна два реда ни две колоне не смеју бити исти.';

  @override
  String get g50Rule5 => 'Задате цифре су осенчене и не могу да се мењају.';

  @override
  String get g50Tip1 => 'Пар као 0 0 захтева 1 са обе стране — то прво тражи.';

  @override
  String get g50Tip2 =>
      'Празнина између две исте цифре, 1 _ 1, мора добити другу цифру.';

  @override
  String get g50Tip3 =>
      'Кад ред већ има све своје јединице, сва преостала поља су нуле.';

  @override
  String get g50AllRules => 'Сва правила су испуњена.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count поља крши правило.',
      few: '$count поља крше правило.',
      one: '$count поље крши правило.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'Мрежа је пуна, али нешто није у реду.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остало је $count поља за попуњавање.',
      few: 'Остала су $count поља за попуњавање.',
      one: 'Остало је $count поље за попуњавање.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'Сакриј грешке';

  @override
  String get commonShowMistakes => 'Прикажи грешке';

  @override
  String get commonClearEntries => 'Обриши моје уносе';

  @override
  String get commonRevealCell => 'Откриј поље';

  @override
  String get commonBreaksRule => 'крши правило';

  @override
  String get g51Objective =>
      'Утврди која кућа има коју вредност сваке категорије — па одговори на питање.';

  @override
  String get g51Rule1 => 'Куће су у низу, нумерисане од 1 слева.';

  @override
  String get g51Rule2 =>
      'Класична је чувена загонетка са пет кућа. Лако, Средње и Тешко сваки пут дају нову загонетку са 3, 4 или 5 кућа.';

  @override
  String get g51Rule3 =>
      'Свака вредност се јавља у тачно једној кући, па се у реду мреже ништа не понавља.';

  @override
  String get g51Rule4 => 'Додирни поље да мењаш вредности те категорије.';

  @override
  String get g51Rule5 => 'Трагови су довољни за тачно један распоред.';

  @override
  String get g51Tip1 =>
      '„Норвежанин живи у првој кући“ и „у средњој кући се пије млеко“ одмах одређују поље — крени оданде.';

  @override
  String get g51Tip2 =>
      '„Поред“ значи с било које стране; „непосредно лево“ не.';

  @override
  String get g51Tip3 =>
      'Списак трагова је увек на додир и истиче оне којима твоја мрежа тренутно противречи.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count трагова је прекршено.',
      few: '$count трага су прекршена.',
      one: '$count траг је прекршен.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => 'Нека вредност се два пута јавља у истом реду.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остаје да решиш $count поља.',
      few: 'Остаје да решиш $count поља.',
      one: 'Остаје да решиш $count поље.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'Загонетка';

  @override
  String get g51ClassicOption => 'Класична (5 кућа)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level (кућа: $houses, увек нова)';
  }

  @override
  String get g51ClearGrid => 'Очисти мрежу';

  @override
  String get g51StopChecking => 'Прекини проверу';

  @override
  String get g51CheckWork => 'Провери моје решење';

  @override
  String get g51StartOver => 'Почни изнова';

  @override
  String get g51NewRiddle => 'Нова загонетка';

  @override
  String get g51ClassicLine => 'Класична загонетка · 5 кућа';

  @override
  String g51SizeLine(Object level, Object houses) {
    return '$level загонетка · кућа: $houses';
  }

  @override
  String get g51Grid => 'Мрежа';

  @override
  String get g51Clues => 'Трагови';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'Траг $number. $clue';
  }

  @override
  String get g51Contradicts => 'Твоја мрежа противречи овоме.';

  @override
  String g51House(Object number) {
    return 'Кућа $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, кућа $house';
  }

  @override
  String get g51UsedTwice => 'искоришћено двапут';

  @override
  String get g51Wrong => 'погрешно';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return '$who живи у кући $house.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$a је $b.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return '$a и $b: први живи непосредно лево од другог.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return '$a и $b су суседи.';
  }

  @override
  String g51Question(Object who) {
    return 'Ко је $who?';
  }

  @override
  String get g51ClassicQuestion => 'Ко има рибу?';

  @override
  String get g51Classic1 => 'Британац живи у црвеној кући.';

  @override
  String get g51Classic2 => 'Швеђанин гаји псе.';

  @override
  String get g51Classic3 => 'Данац пије чај.';

  @override
  String get g51Classic4 => 'Зелена кућа је непосредно лево од беле.';

  @override
  String get g51Classic5 => 'Власник зелене куће пије кафу.';

  @override
  String get g51Classic6 => 'Особа која пуши Marlboro гаји птице.';

  @override
  String get g51Classic7 => 'Власник жуте куће пуши Dunhill.';

  @override
  String get g51Classic8 => 'Човек у средњој кући пије млеко.';

  @override
  String get g51Classic9 => 'Норвежанин живи у првој кући.';

  @override
  String get g51Classic10 => 'Човек који пуши Blend живи поред власника мачке.';

  @override
  String get g51Classic11 =>
      'Човек који гаји коње живи поред пушача Dunhill-а.';

  @override
  String get g51Classic12 => 'Пушач BlueMaster-а пије пиво.';

  @override
  String get g51Classic13 => 'Немац пуши Prince.';

  @override
  String get g51Classic14 => 'Норвежанин живи поред плаве куће.';

  @override
  String get g51Classic15 => 'Пушач Blend-а има комшију који пије воду.';

  @override
  String get g51CatNationality => 'Народност';

  @override
  String get g51CatColour => 'Боја';

  @override
  String get g51CatPet => 'Љубимац';

  @override
  String get g51CatDrink => 'Пиће';

  @override
  String get g51CatHobby => 'Хоби';

  @override
  String get g51CatSmoke => 'Цигарете';

  @override
  String get g51VBrit => 'Британац';

  @override
  String get g51VSwede => 'Швеђанин';

  @override
  String get g51VDane => 'Данац';

  @override
  String get g51VNorwegian => 'Норвежанин';

  @override
  String get g51VGerman => 'Немац';

  @override
  String get g51VItalian => 'Италијан';

  @override
  String get g51VRed => 'Црвена';

  @override
  String get g51VGreen => 'Зелена';

  @override
  String get g51VWhite => 'Бела';

  @override
  String get g51VYellow => 'Жута';

  @override
  String get g51VBlue => 'Плава';

  @override
  String get g51VOrange => 'Наранџаста';

  @override
  String get g51VDog => 'Пас';

  @override
  String get g51VCat => 'Мачка';

  @override
  String get g51VBird => 'Птица';

  @override
  String get g51VHorse => 'Коњ';

  @override
  String get g51VFish => 'Риба';

  @override
  String get g51VRabbit => 'Зец';

  @override
  String get g51VTea => 'Чај';

  @override
  String get g51VCoffee => 'Кафа';

  @override
  String get g51VMilk => 'Млеко';

  @override
  String get g51VJuice => 'Сок';

  @override
  String get g51VWater => 'Вода';

  @override
  String get g51VCocoa => 'Какао';

  @override
  String get g51VBeer => 'Пиво';

  @override
  String get g51VChess => 'Шах';

  @override
  String get g51VPainting => 'Сликање';

  @override
  String get g51VGardening => 'Баштованство';

  @override
  String get g51VCycling => 'Бицикл';

  @override
  String get g51VMusic => 'Музика';

  @override
  String get g51VReading => 'Читање';

  @override
  String get g51PBrit => 'Британац';

  @override
  String get g51PSwede => 'Швеђанин';

  @override
  String get g51PDane => 'Данац';

  @override
  String get g51PNorwegian => 'Норвежанин';

  @override
  String get g51PGerman => 'Немац';

  @override
  String get g51PItalian => 'Италијан';

  @override
  String get g51PRed => 'особа из црвене куће';

  @override
  String get g51PGreen => 'особа из зелене куће';

  @override
  String get g51PWhite => 'особа из беле куће';

  @override
  String get g51PYellow => 'особа из жуте куће';

  @override
  String get g51PBlue => 'особа из плаве куће';

  @override
  String get g51POrange => 'особа из наранџасте куће';

  @override
  String get g51PDog => 'власник пса';

  @override
  String get g51PCat => 'власник мачке';

  @override
  String get g51PBird => 'власник птице';

  @override
  String get g51PHorse => 'власник коња';

  @override
  String get g51PFish => 'власник рибе';

  @override
  String get g51PRabbit => 'власник зеца';

  @override
  String get g51PTea => 'љубитељ чаја';

  @override
  String get g51PCoffee => 'љубитељ кафе';

  @override
  String get g51PMilk => 'љубитељ млека';

  @override
  String get g51PJuice => 'љубитељ сока';

  @override
  String get g51PWater => 'љубитељ воде';

  @override
  String get g51PCocoa => 'љубитељ какаа';

  @override
  String get g51PChess => 'шахиста';

  @override
  String get g51PPainting => 'сликар';

  @override
  String get g51PGardening => 'баштован';

  @override
  String get g51PCycling => 'бициклиста';

  @override
  String get g51PMusic => 'музичар';

  @override
  String get g51PReading => 'читалац';

  @override
  String get commonClearCell => 'Испразни поље';

  @override
  String get commonPickCellFirst => 'прво изабери поље';

  @override
  String get commonRepeated => 'поновљено';

  @override
  String commonNumberButton(Object number) {
    return 'Број $number';
  }

  @override
  String commonNumberCell(Object number) {
    return 'број $number';
  }

  @override
  String get g52Objective =>
      'Постави две звезде у сваки ред, сваку колону и сваку уоквирену област.';

  @override
  String get g52Rule1 =>
      'Додирни поље једном за звезду, поново да га искључиш, трећи пут да га очистиш.';

  @override
  String get g52Rule2 =>
      'Две звезде не смеју да се додирују — чак ни дијагонално.';

  @override
  String get g52Rule3 =>
      'Сваки ред, колона и област добијају тачно две звезде, не више.';

  @override
  String get g52Rule4 => 'Тачке су само твоје белешке; не утичу на правила.';

  @override
  String get g52Tip1 =>
      'Област стешњена у два реда мора да искористи оба, па су сва друга поља тих редова искључена.';

  @override
  String get g52Tip2 =>
      'Кад ред добије две звезде, искључи остатак — то обично решава суседну област.';

  @override
  String get g52Tip3 =>
      'Звезда искључује свих осам поља око себе, што је најјачи појединачни закључак на табли.';

  @override
  String get g52AllStars => 'Сваки ред, колона и област имају две звезде.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count звезда крши правило.',
      few: '$count звезде крше правило.',
      one: '$count звезда крши правило.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong =>
      'Све звезде су постављене, али нешто није у реду.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остаје да поставиш $count звезда.',
      few: 'Остаје да поставиш $count звезде.',
      one: 'Остаје да поставиш $count звезду.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'Обриши моје ознаке';

  @override
  String get g52Stars => 'Звезде';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, $count звезда',
      few: '$size×$size, $count звезде',
      one: '$size×$size, $count звезда',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'Откриј једну звезду';

  @override
  String g52Region(Object region) {
    return 'област $region';
  }

  @override
  String get g52Star => 'звезда';

  @override
  String get g52RuledOut => 'искључено';

  @override
  String get g53Objective =>
      'Напуни термометре тако да број поред сваког реда и колоне одговара броју поља са живом.';

  @override
  String get g53Rule1 =>
      'Жива расте од округлог резервоара и никад не оставља празнину.';

  @override
  String get g53Rule2 =>
      'Додирни поље да напуниш до њега; додирни га поново да испустиш испод њега.';

  @override
  String get g53Rule3 =>
      'Термометар може бити празан, пун до врха или негде између.';

  @override
  String get g53Rule4 => 'Свако поље на табли припада тачно једном термометру.';

  @override
  String get g53Tip1 =>
      'Ред чији је број једнак ширини мора бити сав пун, што одређује дно сваког термометра који га сече.';

  @override
  String get g53Tip2 =>
      'Број нула празни сваки резервоар у тој линији — а ако резервоар не може да се напуни, не може ни ништа изнад њега.';

  @override
  String get g53Tip3 =>
      'Крени од резервоара: жива мора да стигне до поља пре него што се напуни било шта иза њега.';

  @override
  String get g53AllMatch => 'Сви редови и колоне се слажу.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count линија има превише живе.',
      few: '$count линије имају превише живе.',
      one: '$count линија има превише живе.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count линија се још не слаже.',
      few: '$count линије се још не слажу.',
      one: '$count линија се још не слаже.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'Испразни све термометре';

  @override
  String get g53LinesLeft => 'Преостале линије';

  @override
  String get g53FillOne => 'Напуни један термометар';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'Колона $column: треба $needed, има $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'Ред $row: треба $needed, има $has';
  }

  @override
  String g53Thermometer(Object number) {
    return 'термометар $number';
  }

  @override
  String get g53Bulb => 'резервоар';

  @override
  String get g53Tip => 'врх';

  @override
  String get g53Middle => 'средина';

  @override
  String get g53Filled => 'напуњено';

  @override
  String get g54Rule2 =>
      'Три исте цифре не смеју бити заједно, ни водоравно ни усправно.';

  @override
  String get g54Rule5 => 'Осенчене цифре су задате и не могу да се мењају.';

  @override
  String get g54Tip1 => 'Пар као 1 1 захтева 0 са обе стране — то прво тражи.';

  @override
  String get g54Tip2 =>
      'Празнина између истих цифара, 0 _ 0, мора добити другу цифру.';

  @override
  String get g54Tip3 =>
      'Сви добијају исту дневну загонетку, па решена остаје решена до сутра.';

  @override
  String get g54DailyDone => 'Данашња загонетка је решена. Нова стиже сутра.';

  @override
  String get g54Today => 'Данас';

  @override
  String get g54Daily => 'Дневна';

  @override
  String get g54Practice => 'Вежба';

  @override
  String g54DailyNumber(Object day) {
    return 'Дневна #$day';
  }

  @override
  String get g55Objective =>
      'Попуни мрежу висинама зграда тако да сваки број на ивици одговара броју зграда видљивих с те стране.';

  @override
  String get g55Rule1 =>
      'Сваки ред и колона користе сваку висину од 1 до величине мреже по једном.';

  @override
  String get g55Rule2 => 'Зграда се види ако испред ње не стоји виша.';

  @override
  String get g55Rule3 =>
      'Додирни поље, па висину. Додирни исту висину поново да је обришеш.';

  @override
  String get g55Rule4 =>
      'Бројеви изван мреже броје зграде које се виде гледајући унутра.';

  @override
  String get g55Tip1 => 'Број 1 значи да је највиша зграда баш уз ту ивицу.';

  @override
  String get g55Tip2 =>
      'Број једнак величини мреже значи да линија стално расте: 1, 2, 3 и тако даље.';

  @override
  String get g55Tip3 =>
      'Број 2 на мрежи 4×4 искључује највишу зграду из два поља најближа тој ивици.';

  @override
  String get g55AllClues => 'Сви бројеви се слажу.';

  @override
  String get g55HeightRepeated => 'Нека висина се понавља у реду или колони.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count линија се не слаже с бројем.',
      few: '$count линије се не слажу с бројем.',
      one: '$count линија се не слаже с бројем.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'Изабери висину за то поље.';

  @override
  String g55HeightButton(Object height) {
    return 'Висина $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'висина $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'Горњи број $number: треба $clue, сада се види $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'Доњи број $number: треба $clue, сада се види $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'Леви број $number: треба $clue, сада се види $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'Десни број $number: треба $clue, сада се види $visible';
  }

  @override
  String get g55NoMatch => 'не слаже се';

  @override
  String get g56Objective =>
      'Попуни мрежу тако да сваки ред и колона користе сваку вредност једном, а сваки знак неједнакости између два поља важи.';

  @override
  String get g56Rule1 =>
      'Ред или колона мреже N×N користи сваку вредност од 1 до N једном.';

  @override
  String get g56Rule2 => 'Знакови између поља показују на мању вредност.';

  @override
  String get g56Rule3 =>
      'Додирни поље, па вредност. Додирни исту вредност поново да је обришеш.';

  @override
  String get g56Rule4 =>
      'Само нека поља су задата — знакови носе већи део загонетке.';

  @override
  String get g56Tip1 =>
      'Ланац знакова у истом смеру одређује цео низ: на 5×5, a < b < c < d < e може бити само 1 2 3 4 5.';

  @override
  String get g56Tip2 =>
      'Поље на већој страни знака никад не може бити 1, а на мањој никад N.';

  @override
  String get g56Tip3 =>
      'Сваки знак у загонетки је потребан — ако неки можеш да занемариш, негде си погрешио.';

  @override
  String get g56AllSigns => 'Сви знакови важе.';

  @override
  String get g56ValueRepeated => 'Нека вредност се понавља у реду или колони.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count знакова је прекршено.',
      few: '$count знака су прекршена.',
      one: '$count знак је прекршен.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'Изабери вредност за то поље.';

  @override
  String g56ValueButton(Object value) {
    return 'Вредност $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'вредност $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'Знак између реда $row1, колоне $col1 и реда $row2, колоне $col2: прво је мање';
  }

  @override
  String get g56Contradicted => 'прекршено';

  @override
  String get g57Objective =>
      'Попуни мрежу бројевима од 1 навише тако да сваки додирује следећи.';

  @override
  String get g57Rule1 =>
      'Додир важи и дијагонално, па број има до осам суседа.';

  @override
  String get g57Rule2 =>
      'Свако поље се користи тачно једном и сваки број се јавља једном.';

  @override
  String get g57Rule3 =>
      'Додирни поље, па број. Додирни исти број поново да га обришеш.';

  @override
  String get g57Rule4 => 'Први и последњи број су увек задати.';

  @override
  String get g57Tip1 =>
      'Шири се од задатог броја — његови суседи су једина места за следећи.';

  @override
  String get g57Tip2 =>
      'Кад су два задата броја близу, преброј поља између: размак мора тачно да се премости.';

  @override
  String get g57Tip3 =>
      'Угаоно поље има само три суседа, па ланац обично пролази право кроз њега.';

  @override
  String get g57ChainDone => 'Ланац тече од почетка до краја.';

  @override
  String get g57NumberTwice => 'Неки број је искоришћен више пута.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бројева не додирује следећи.',
      few: '$count броја не додирују следећи.',
      one: '$count број не додирује следећи.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'Изабери број за то поље.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остало је $count поља — следећи је $next.',
      few: 'Остала су $count поља — следећи је $next.',
      one: 'Остало је $count поље — следећи је $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'већ стављен';

  @override
  String get g57NextNeeded => 'следећи на реду';

  @override
  String get g57NotTouchingNext => 'не додирује следећи';

  @override
  String get g58Objective =>
      'Попуни мрежу бројевима од 1 навише тако да сваки стоји поред оног после њега.';

  @override
  String get g58Rule1 =>
      '„Поред“ значи само водоравно или усправно — дијагонале се не рачунају.';

  @override
  String get g58Tip1 =>
      'Са само четири смера, угаоно поље има два суседа — ланац мора ту да скрене.';

  @override
  String get g58Tip2 =>
      'Два задата броја која се разликују за два имају тачно једно поље између, које додирује оба.';

  @override
  String get g58Tip3 =>
      'Ово је Хидато без дијагонала, па је сваки корак много одређенији.';

  @override
  String get g59Objective =>
      'Попуни мрежу тако да сваки ред и колона садрже сваку цифру једном, а сваки кавез даје задати резултат.';

  @override
  String get g59Rule1 => 'Додирни поље, па додирни цифру да је упишеш.';

  @override
  String get g59Rule2 =>
      'Кавез је група поља подебљаног обруба; ознака прво наводи операцију, као +12 или ×24.';

  @override
  String get g59Rule3 => 'Одузимање и дељење важе у оба смера.';

  @override
  String get g59Rule4 => 'Кавез с голим бројем једноставно садржи ту цифру.';

  @override
  String get g59Tip1 =>
      'Кавез од два поља с великим производом обично има само један пар који се уклапа.';

  @override
  String get g59Tip2 =>
      'Почни тамо где се кавез укршта с готово пуним редом — кавез сужава цифру, а ред искључује остале.';

  @override
  String get g59Tip3 =>
      'Калкудоку је иста загонетка као Рачунски кавези, само се операција пише прва.';

  @override
  String get g60Objective =>
      'Попуни сваку област бројевима од 1 до њене величине, тако да два суседна поља немају исти број.';

  @override
  String get g60Rule1 =>
      'Област од три поља садржи 1, 2 и 3 — сваки тачно једном.';

  @override
  String get g60Rule2 =>
      'Додир важи и дијагонално, па број има до осам суседа у којима не сме да се понови.';

  @override
  String get g60Rule4 => 'Задати бројеви су подебљани и не могу да се мењају.';

  @override
  String get g60Tip1 =>
      'Почни од најмањих области. Област од два поља има само два распореда.';

  @override
  String get g60Tip2 =>
      'Јединица искључује јединицу из свих осам поља око себе, што често одмах решава суседну област.';

  @override
  String get g60Tip3 =>
      'Кад велика област обавија малу, мала се обично решава прва.';

  @override
  String get g60AllRegions => 'Све области су тачно попуњене.';

  @override
  String get g60RepeatedInRegion => 'Неки број се понавља унутар области.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count парова суседних поља дели број.',
      few: '$count пара суседних поља дели број.',
      one: '$count пар суседних поља дели број.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'Та област садржи од 1 до $highest — изабери један.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остало је $count поља.',
      few: 'Остала су $count поља.',
      one: 'Остало је $count поље.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'превелико за ову област';

  @override
  String g60Region(Object region, Object size) {
    return 'област $region, поља: $size';
  }

  @override
  String get g61Objective =>
      'Подели целу мрежу на области, по једну око сваке тачке, тако да свака изгледа исто после окрета за пола круга око своје тачке.';

  @override
  String get g61Rule1 =>
      'Свако поље припада тачно једној области, а свака област има тачно једну тачку.';

  @override
  String get g61Rule2 =>
      'Област мора остати иста после окрета од 180° око своје тачке.';

  @override
  String get g61Rule3 =>
      'Област мора бити спојена — поља која се додирују само ћошком нису повезана.';

  @override
  String get g61Rule4 =>
      'Додирни поље да га даш најближој галаксији која може да га узме. Додирни поново да мењаш остале, а дуго притисни да га очистиш.';

  @override
  String get g61Tip1 =>
      'Сваки додир узима поље и његов одраз одједном, па увек стављаш симетричан пар.';

  @override
  String get g61Tip2 =>
      'Почни од углова и ивица. Поље уз руб може припадати само тачки уз исти руб, па често има само један избор.';

  @override
  String get g61Tip3 =>
      'Тачка у средини поља може имати само то поље; тачка на ивици или углу увек има бар два или четири.';

  @override
  String get g61AllWhole => 'Свака галаксија је цела и симетрична.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count галаксија није спојено.',
      few: '$count галаксије нису спојене.',
      one: '$count галаксија није спојена.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count поља нема одраз у својој галаксији.',
      few: '$count поља немају одраз у својој галаксији.',
      one: '$count поље нема одраз у својој галаксији.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => 'Сва поља су заузета — провери облике.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остало је $count поља. Попуњаваш галаксију $galaxy.',
      few: 'Остала су $count поља. Попуњаваш галаксију $galaxy.',
      one: 'Остало је $count поље. Попуњаваш галаксију $galaxy.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'Обриши моје доделе';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count галаксија',
      few: '$size×$size · $count галаксије',
      one: '$size×$size · $count галаксија',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return 'Галаксија $number';
  }

  @override
  String g61GalaxyCell(Object number) {
    return 'галаксија $number';
  }

  @override
  String get g61Unclaimed => 'слободно';

  @override
  String get g61Dot => 'тачка';

  @override
  String g61OutOfReach(Object number) {
    return 'ван домашаја галаксије $number';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count опција',
      few: '$count опције',
      one: '$count опција',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'Обоји свако поље светло или тамно тако да свака боја чини једну повезану област, а ниједан квадрат 2×2 није цео једне боје.';

  @override
  String get g62Rule1 =>
      'Повезано значи спојено ивицом — додир ћошком се не рачуна.';

  @override
  String get g62Rule2 =>
      'Свако поље на крају добија једну боју; ниједно не остаје празно.';

  @override
  String get g62Rule3 =>
      'Додирни поље да мењаш: празно, светло, тамно, празно.';

  @override
  String get g62Rule4 => 'Задата поља су означена и не могу да се мењају.';

  @override
  String get g62Tip1 =>
      'Тражи поље где би једна боја направила блок 2×2. Онда је друга боја обавезна.';

  @override
  String get g62Tip2 =>
      'Боја не сме да се зазида. Ако би бојење поља пресекло област на два дела, мора бити друга боја.';

  @override
  String get g62Tip3 =>
      'Углови су добар почетак: угао и два суседа често се међусобно решавају.';

  @override
  String get g62AllWhole => 'Обе области су целе, без блока 2×2.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count квадрата 2×2 је цело једне боје.',
      few: '$count квадрата 2×2 су цела једне боје.',
      one: '$count квадрат 2×2 је цео једне боје.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'Светла област је из више делова.';

  @override
  String get g62DarkSplit => 'Тамна област је из више делова.';

  @override
  String get g62BothSplit => 'Обе области су из више делова.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остало је $count поља за бојење.',
      few: 'Остала су $count поља за бојење.',
      one: 'Остало је $count поље за бојење.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'Обриши моје боје';

  @override
  String get g62Light => 'светло';

  @override
  String get g62Dark => 'тамно';

  @override
  String get g62InBlock => 'у квадрату 2×2 једне боје';

  @override
  String get g63Objective =>
      'Комплет домина је поређан лицем нагоре, али линије између њих недостају. Упари суседна поља да нађеш сваку домину.';

  @override
  String get g63Rule1 => 'Свака домина покрива два поља која деле ивицу.';

  @override
  String get g63Rule2 =>
      'Свака домина из комплета јавља се тачно једном, па два пара не смеју бити иста.';

  @override
  String get g63Rule3 => 'Свако поље припада тачно једној домини.';

  @override
  String get g63Rule4 =>
      'Додирни једно поље па суседно да их упариш; додирни упарено поље двапут да раскинеш пар.';

  @override
  String get g63Tip1 =>
      'Почни од пара бројева који се на целој мрежи јавља само једном — та домина има само једно место.';

  @override
  String get g63Tip2 =>
      'Преглед испод показује које домине још дугујеш. Број који се јавља на мало места вреди погледати.';

  @override
  String get g63Tip3 =>
      'Поље у углу има само два суседа, па се често рано одреди.';

  @override
  String get g63AllFound => 'Свака домина је на броју.';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'Више пута су искоришћене: $dominoes.';
  }

  @override
  String get g63TapNeighbour => 'Сад додирни суседно поље.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Још $count домина треба наћи.',
      few: 'Још $count домине треба наћи.',
      one: 'Још $count домину треба наћи.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'Обриши моје парове';

  @override
  String g63Set(Object range) {
    return 'Комплет $range';
  }

  @override
  String get g63RevealDomino => 'Откриј једну домину';

  @override
  String g63Domino(Object low, Object high) {
    return 'Домина $low $high';
  }

  @override
  String get g63ToFind => 'још треба наћи';

  @override
  String get g63Found => 'нађено';

  @override
  String get g63Paired => 'упарено';

  @override
  String get g63Unpaired => 'неупарено';

  @override
  String get g63Duplicate => 'дупла домина';

  @override
  String get g64Objective =>
      'Нацртај једну затворену петљу кроз кругове. Петља иде између суседних поља, не пресеца себе и не мора да прође кроз свако поље.';

  @override
  String get g64Rule1 =>
      'Бели круг: петља пролази право и мора да скрене бар у једном од суседних поља с обе стране.';

  @override
  String get g64Rule2 =>
      'Црни круг: петља скреће у кругу и мора да иде право кроз оба суседна поља с обе стране.';

  @override
  String get g64Rule3 =>
      'Додирни између два суседна поља да нацрташ или обришеш тај сегмент.';

  @override
  String get g64Rule4 => 'Сваки круг мора бити на петљи.';

  @override
  String get g64Tip1 =>
      'Црни круг на ивици мреже може да скрене само на један начин, па почни оданде.';

  @override
  String get g64Tip2 =>
      'Два бела круга један поред другог морају оба ићи право, па петља иде право кроз оба и мора да скрене одмах иза њих.';

  @override
  String get g64Tip3 =>
      'Црни круг тражи два поља правог пута са сваке стране, па никад не може стајати уз ивицу у смеру у ком иде.';

  @override
  String get g64AllDone => 'Једна петља и сви кругови су испуњени.';

  @override
  String get g64TapBetween => 'Додирни између два поља да нацрташ сегмент.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count поља има више од два сегмента.',
      few: '$count поља имају више од два сегмента.',
      one: '$count поље има више од два сегмента.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count слободних крајева — петља мора да се затвори.',
      few: '$count слободна краја — петља мора да се затвори.',
      one: '$count слободан крај — петља мора да се затвори.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count кругова није испуњено.',
      few: '$count круга нису испуњена.',
      one: '$count круг није испуњен.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Нацртано је $count сегмената.',
      few: 'Нацртана су $count сегмента.',
      one: 'Нацртан је $count сегмент.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'Обриши моју петљу';

  @override
  String get g64Circles => 'Кругови';

  @override
  String get g64RevealSegment => 'Откриј сегмент';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'Сегмент између реда $row1, колоне $col1 и реда $row2, колоне $col2';
  }

  @override
  String get g64Drawn => 'нацртано';

  @override
  String get g65Objective =>
      'Осенчи нека поља тако да сваки нумерисани угао додирује тачно толико осенчених поља, а сва неосенчена остану спојена.';

  @override
  String get g65Rule1 =>
      'Број стоји на углу, а не у пољу, и броји поља око тог угла — четири унутар мреже, два на ивици, једно у углу мреже.';

  @override
  String get g65Rule2 =>
      'Неосенчена поља чине поток, који мора бити из једног дела: поља спојена ивицом, никад само ћошком.';

  @override
  String get g65Rule3 =>
      'Додирни поље да мењаш: празно, осенчено, чисто, празно.';

  @override
  String get g65Rule4 =>
      'Означавање поља као чистог је белешка за тебе, а поток се оцењује по њима.';

  @override
  String get g65Tip1 => '0 одмах решава сва поља око себе, а и 4 исто.';

  @override
  String get g65Tip2 =>
      'Угао мреже додирује једно поље, па је његов број директан одговор за то поље.';

  @override
  String get g65Tip3 =>
      'Пази на осенчену дијагоналу: два поља која се додирују само ћошком не спајају поток, па га дијагонала пресеца.';

  @override
  String get g65AllDone => 'Сви углови се слажу и поток је цео.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count углова више не може да се испуни.',
      few: '$count угла више не могу да се испуне.',
      one: '$count угао више не може да се испуни.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'Поток је из више делова.';

  @override
  String get g65AllDecided => 'Сва поља су одређена — провери углове.';

  @override
  String get g65ClearShading => 'Обриши моје сенчење';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'Угао $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => 'не може да се испуни';

  @override
  String get g65Clear => 'чисто';

  @override
  String get g65BesideBroken => 'поред угла који не може да се испуни';

  @override
  String get commonTurn => 'Окрени';

  @override
  String get commonFlip => 'Преврни';

  @override
  String get commonPickPieceFirst => 'Прво изабери фигуру.';

  @override
  String get commonPieceNoFit => 'Та фигура не стаје тамо.';

  @override
  String commonPiece(Object name) {
    return 'Фигура $name';
  }

  @override
  String get commonInTray => 'на послужавнику';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'на табли: ред $row, колона $col';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'окрет $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return 'Постављено фигура: $placed од $total.';
  }

  @override
  String get g66Objective =>
      'Осенчи правоугаоник око сваког броја, толико велики колико број каже, тако да неосенчена вода остане из једног дела.';

  @override
  String get g66Rule1 =>
      'Сваки осенчени блок је правоугаоник с тачно једним бројем, а његова површина једнака је том броју.';

  @override
  String get g66Rule2 =>
      'Два осенчена правоугаоника се не додирују, чак ни ћошком.';

  @override
  String get g66Rule3 => 'Сва неосенчена поља морају бити спојена ивицом.';

  @override
  String get g66Rule4 => 'Ниједан блок 2×2 не сме бити цео неосенчен.';

  @override
  String get g66Rule5 =>
      'Додирни поље да мењаш: празно, вода, осенчено, празно.';

  @override
  String get g66Tip1 =>
      '1 је сам свој правоугаоник, па је свако поље око њега вода.';

  @override
  String get g66Tip2 =>
      'Правило без 2×2 ради највећи посао: сваки квадрат 2×2 воде значи да правоугаоник мора да дође до њега.';

  @override
  String get g66Tip3 =>
      'Број уз ивицу има мање могућих облика — 6 на једно поље од стране може бити само 2×3.';

  @override
  String get g66AllDone => 'Сви правоугаоници се уклапају и вода је цела.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count блокова 2×2 је цело од воде.',
      few: '$count блока 2×2 су цела од воде.',
      one: '$count блок 2×2 је цео од воде.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'Неки осенчени блок није правоугаоник.';

  @override
  String get g66WrongNumber => 'Неки осенчени блок не одговара свом броју.';

  @override
  String get g66CornerTouch => 'Два осенчена блока се додирују ћошком.';

  @override
  String get g66WaterSplit => 'Вода је из више делова.';

  @override
  String get g66AllDecided => 'Сва поља су одређена — провери правоугаонике.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остало је да одлучиш $count поља.',
      few: 'Остало је да одлучиш $count поља.',
      one: 'Остало је да одлучиш $count поље.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'вода';

  @override
  String get g67Objective =>
      'Постави црне троуглове у бела поља тако да свака преостала бела површина буде правоугаоник — усправан или нагнут за 45°.';

  @override
  String get g67Rule1 =>
      'Троугао испуњава пола поља, пресеченог од угла до угла. Највише један по пољу.';

  @override
  String get g67Rule2 =>
      'Број на црном зиду броји троуглове у пољима непосредно поред њега.';

  @override
  String get g67Rule3 =>
      'Додирни близу угла поља да ставиш троугао у тај угао; додирни исти угао поново да га уклониш.';

  @override
  String get g67Rule4 =>
      'Додирни средину поља да ставиш тачку, белешку да тамо нема троугла.';

  @override
  String get g67Tip1 => '0 значи да свако поље поред остаје потпуно бело.';

  @override
  String get g67Tip2 =>
      'Нагнути правоугаоници се праве од троуглова по целом ободу — четири чине најмањи ромб.';

  @override
  String get g67Tip3 =>
      'Бели угао никад не може бити шиљат: ако би се површина завршила клином од 45°, нешто поред је погрешно.';

  @override
  String get g67AllDone => 'Свака бела површина је правоугаоник.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бројева више не може да се испуни.',
      few: '$count броја више не могу да се испуне.',
      one: '$count број више не може да се испуни.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle =>
      'Нека бела површина више не може бити правоугаоник.';

  @override
  String get g67TapCorner => 'Додирни угао поља да поставиш троугао.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Постављено је $count троуглова.',
      few: 'Постављена су $count троугла.',
      one: 'Постављен је $count троугао.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'Обриши моје троуглове';

  @override
  String get g67Triangles => 'Троуглови';

  @override
  String g67WallNumbered(Object number) {
    return 'зид с бројем $number';
  }

  @override
  String get g67CannotMeet => 'не може да се испуни';

  @override
  String get commonSatisfied => 'испуњено';

  @override
  String get g67TriNE => 'троугао у североисточном углу';

  @override
  String get g67TriSE => 'троугао у југоисточном углу';

  @override
  String get g67TriSW => 'троугао у југозападном углу';

  @override
  String get g67TriNW => 'троугао у северозападном углу';

  @override
  String get g67Dotted => 'с тачком';

  @override
  String get g67BreaksRectangle => 'квари правоугаоник';

  @override
  String get g68Objective =>
      'Уклапај фигуре на таблу и чисти линије што дуже можеш.';

  @override
  String get g68Rule1 =>
      'Превуци фигуру с послужавника на таблу. Или додирни фигуру, па место где треба да буде њена средина.';

  @override
  String get g68Rule2 =>
      'Ред или колона са свим попуњеним пољима одмах се чисти.';

  @override
  String get g68Rule3 =>
      'Фигуре не могу да се окрећу. Нови комплет од три стиже кад поставиш све три.';

  @override
  String get g68Rule4 =>
      'Игра се завршава кад ниједна преостала фигура не стаје.';

  @override
  String get g68Rule5 =>
      'Свако постављено поље доноси 1 поен. Линија носи 10, а чишћење више одједном носи више: 30 за две, 60 за три.';

  @override
  String get g68Tip1 =>
      'Чувај место за велики квадрат 3×3 и праву петорку — траже највише простора.';

  @override
  String get g68Tip2 =>
      'Чишћење реда и колоне заједно рачуна се као две линије.';

  @override
  String get g68NoRoom => 'Нема више места ни за једну фигуру.';

  @override
  String get g68TapMiddle => 'Додирни где иде средина фигуре.';

  @override
  String get g68DragHint => 'Превуци фигуру на таблу или је додирни па поље.';

  @override
  String get g68Lines => 'Линије';

  @override
  String get g68NoRoomBanner => 'Нема места';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Коначан резултат: $score · $count линија',
      few: 'Коначан резултат: $score · $count линије',
      one: 'Коначан резултат: $score · $count линија',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'попуњено';

  @override
  String g68PieceOf(Object number) {
    return 'Фигура $number од 3';
  }

  @override
  String get g68Placed => 'постављена';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count поља',
      few: '$count поља',
      one: '$count поље',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return 'ширина $width, висина $height';
  }

  @override
  String get g68FitsNowhere => 'нигде не стаје';

  @override
  String get g69Objective =>
      'Тачно попуни тамну силуету са свих седам делова: два велика троугла, један средњи, два мала, квадрат и паралелограм.';

  @override
  String get g69Rule1 =>
      'Превуци део с послужавника на таблу или га додирни, па додирни таблу.';

  @override
  String get g69Rule2 =>
      'Превуци део по табли да га помериш. Додирни га да га изабереш.';

  @override
  String get g69Rule3 =>
      'Дугмићима испод табле окрени изабрани део за четврт круга, преврни га или врати на послужавник.';

  @override
  String get g69Rule4 =>
      'Делови не смеју да се преклапају ни да вире. Важи сваки распоред који попуни облик.';

  @override
  String get g69Tip1 =>
      'Прво постави два велика троугла — они одређују већи део облика.';

  @override
  String get g69Tip2 => 'Само се паралелограм мења кад се преврне.';

  @override
  String get g69Tip3 =>
      'Фигура је нацртана окренута за 45° у односу на уобичајену слику, па класични квадрат стоји на ћошку.';

  @override
  String get g69Filled => 'Силуета је попуњена.';

  @override
  String get g69Overlap => 'Два дела се преклапају.';

  @override
  String get g69Spill => 'Неки део вири из облика.';

  @override
  String get g69DragHint => 'Превуци део на силуету.';

  @override
  String get g69BackToTray => 'На послужавник';

  @override
  String g69Board(Object name, Object covered) {
    return 'Табла, силуета $name, покривено делова: $covered од 32';
  }

  @override
  String get g69PieceLarge => 'велики троугао';

  @override
  String get g69PieceMedium => 'средњи троугао';

  @override
  String get g69PieceSmall => 'мали троугао';

  @override
  String get g69PieceSquare => 'квадрат';

  @override
  String get g69PieceParallelogram => 'паралелограм';

  @override
  String get g69Square => 'Квадрат';

  @override
  String get g69Rectangle => 'Правоугаоник';

  @override
  String get g69Triangle => 'Троугао';

  @override
  String get g69Parallelogram => 'Паралелограм';

  @override
  String get g69Trapezoid => 'Трапез';

  @override
  String get g69House => 'Кућа';

  @override
  String get g69Arrow => 'Стрела';

  @override
  String get g69Hexagon => 'Шестоугао';

  @override
  String get g69Sailboat => 'Једрилица';

  @override
  String get g69Tent => 'Шатор';

  @override
  String get g69Steps => 'Степенице';

  @override
  String get g69Bridge => 'Мост';

  @override
  String get g69LetterT => 'Слово Т';

  @override
  String get g69Boot => 'Чизма';

  @override
  String get g69Rocket => 'Ракета';

  @override
  String get g69Hourglass => 'Пешчани сат';

  @override
  String get g69Lamp => 'Лампа';

  @override
  String get g69Chevron => 'Шеврон';

  @override
  String get g69Signpost => 'Путоказ';

  @override
  String get g69Turtle => 'Корњача';

  @override
  String get g70Objective =>
      'Уклопи свих дванаест пентомина у правоугаоник, без празнина и преклапања.';

  @override
  String get g70Rule1 =>
      'Изабери фигуру с послужавника. Дугмићима је окрени или преврни, па је превуци на таблу или додирни где треба да буде њена средина.';

  @override
  String get g70Rule2 => 'Додирни фигуру на табли да је вратиш.';

  @override
  String get g70Rule3 =>
      'Свака табла има тачно 60 поља — дванаест фигура по пет.';

  @override
  String get g70Rule4 =>
      'Сат креће с првом фигуром. Најбоље време се чува за сваку таблу.';

  @override
  String get g70Tip1 => 'Прво попуни углове и ивице; X и U су тамо незгодни.';

  @override
  String get g70Tip2 =>
      'Затворена празнина чији број поља није дељив с пет никад не може да се попуни — помоћ ће ти рећи кад твоје фигуре не могу да се доврше.';

  @override
  String get g70Tip3 => '3×20 има само два решења. 6×10 има 2,339.';

  @override
  String get g70NoAnswer =>
      'Ове фигуре не могу све да остану — нема решења које их чува.';

  @override
  String get commonHintTimeout => 'Помоћ није нађена на време. Покушај поново.';

  @override
  String get g70AllFit => 'Свих дванаест фигура стаје.';

  @override
  String get g70TurnHint =>
      'Окрени је или преврни, па је превуци или додирни где иде.';

  @override
  String commonLevelNumber(Object number) {
    return 'Ниво $number';
  }

  @override
  String get commonLevelPrevious => 'Претходни ниво';

  @override
  String get commonLevelNext => 'Следећи ниво';

  @override
  String get commonRestartDeal => 'Почни ову поделу изнова';

  @override
  String get commonPar => 'Пар';

  @override
  String commonParIs(Object par) {
    return 'Пар је $par.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'Савршено решење — пар је $par.';
  }

  @override
  String get commonColorTeal => 'Тиркизна';

  @override
  String get commonColorIndigo => 'Индиго';

  @override
  String get commonColorBrown => 'Браон';

  @override
  String get commonColorSilver => 'Сребрна';

  @override
  String get g71Objective => 'Претачи док свака епрувета не буде једне боје.';

  @override
  String get g71Rule1 =>
      'Додирни епрувету, па додирни где да сипаш. Сипа се горња боја, колико стане.';

  @override
  String get g71Rule2 => 'Можеш да сипаш на исту боју или у празну епрувету.';

  @override
  String get g71Rule3 => 'Опозив враћа потез. Свака подела може да се реши.';

  @override
  String get g71Tip1 => 'Држи једну празну епрувету што дуже можеш.';

  @override
  String get g71Tip2 =>
      'Ако запнеш, помоћ каже да ли положај још може да се реши.';

  @override
  String get g71BallNoFit => 'Та куглица не може тамо.';

  @override
  String get g71PourNoFit => 'То не може тамо да се сипа.';

  @override
  String get g71DeadEnd =>
      'Овај положај не може да се реши — опозови неке потезе.';

  @override
  String get g71AllSorted => 'Све епрувете су разврстане.';

  @override
  String get g71NoMoves => 'Нема потеза — опозови или почни изнова.';

  @override
  String get g71TapBallTarget => 'Сад додирни где иде горња куглица.';

  @override
  String get g71TapPourTarget => 'Сад додирни где да сипаш.';

  @override
  String get g71TapTube =>
      'Додирни епрувету, па ону у коју да пребациш горњу боју.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Разврстано у $count потеза',
      few: 'Разврстано у $count потеза',
      one: 'Разврстано у $count потезу',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return 'Епрувета $number од $count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'одоздо нагоре: $colours';
  }

  @override
  String get g71Complete => 'готова';

  @override
  String get g72Objective =>
      'Претачи док свака епрувета не буде једне боје, ниво по ниво.';

  @override
  String get g72Rule3 =>
      'Сваки ниво је стална загонетка — на почетку шест боја, на крају дванаест. Свака може да се реши.';

  @override
  String get g72Tip1 =>
      'Рано напуни епрувету једном бојом: то ослобађа место за остале.';

  @override
  String get g72Tip2 =>
      'Узми помоћ да провериш да ли положај још може да се реши.';

  @override
  String get g73Objective =>
      'Премештај куглице док свака епрувета не буде једне боје.';

  @override
  String get g73Rule1 =>
      'Додирни епрувету, па где иде њена горња куглица. Помера се једна по једна.';

  @override
  String get g73Rule2 =>
      'Куглица може на куглицу исте боје или у празну епрувету.';

  @override
  String get g73Tip1 =>
      'Пребацивање по једне куглице тражи више потеза од претакања — испланирај редослед пре него што напуниш резервну епрувету.';

  @override
  String get g74Objective =>
      'Прескачи клинове док не остане само један — у средњој рупи.';

  @override
  String get g74Rule1 =>
      'Додирни клин, па празну рупу два корака даље, горе, доле, лево или десно. Прескочени клин се уклања.';

  @override
  String get g74Rule2 =>
      'Игра се завршава кад нема више скокова. Један клин у средини је савршен крај; што мање клинова, то боље.';

  @override
  String get g74Rule3 => 'Опозив враћа скок.';

  @override
  String get g74Tip1 => 'Прво очисти краке крста, па средину.';

  @override
  String get g74Tip2 =>
      'Клинови заглављени у углу крака више не могу да се дохвате.';

  @override
  String get g74NoJump => 'Тај клин нема скок.';

  @override
  String get g74BadJump => 'Клин прескаче једног суседа у празну рупу.';

  @override
  String get g74DeadEnd =>
      'Овај положај не може да се доврши — опозови неке скокове.';

  @override
  String get g74HintTimeout =>
      'Помоћ одавде није нађена на време. Опозови и покушај поново.';

  @override
  String get g74Solved => 'Остао је један клин, на циљној рупи.';

  @override
  String get g74NotOnFinish => 'Остао је један клин — али не на циљној рупи.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Нема више скокова. Остало је $count клинова.',
      few: 'Нема више скокова. Остала су $count клина.',
      one: 'Нема више скокова. Остао је $count клин.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'Додирни истакнуту рупу да скочиш тамо.';

  @override
  String get g74TapPeg => 'Додирни клин, па рупу у коју скаче.';

  @override
  String get g74Pegs => 'Клинови';

  @override
  String get g74Jumps => 'Скокови';

  @override
  String g74LeftCount(Object count) {
    return 'Остало: $count';
  }

  @override
  String get g74SolvedBang => 'Решено!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остало је $count клинова',
      few: 'Остала су $count клина',
      one: 'Остао је $count клин',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'Последњи клин стоји на циљној рупи.';

  @override
  String get g74UndoTryAnother => 'Опозови да пробаш другачије.';

  @override
  String get g74NextPattern => 'Следећи облик';

  @override
  String get g74PatternPrevious => 'Претходни облик';

  @override
  String get g74PatternNext => 'Следећи облик';

  @override
  String get g74Peg => 'клин';

  @override
  String get g74FinishHole => 'циљна рупа';

  @override
  String get g74CanLand => 'може да слети овде';

  @override
  String get g75Objective =>
      'Очисти сваки облик до једног клина, у средини ромба.';

  @override
  String get g75Rule2 =>
      'Сваки ниво почиње другим обликом. Прстеном означена рупа у средини је место где мора стати последњи клин.';

  @override
  String get g75Rule3 => 'Опозив враћа скок. Сваки облик може да се реши.';

  @override
  String get g75Tip1 =>
      'Ради споља ка унутра: клиновима далеко од средине најтеже је да се врате.';

  @override
  String get g75Tip2 =>
      'Помоћ ти каже и кад положај више не може да се доврши.';

  @override
  String get g75Cross => 'Крст';

  @override
  String get g75LowCross => 'Низак крст';

  @override
  String get g75LongCross => 'Дуги крст';

  @override
  String get g75Plus => 'Плус';

  @override
  String get g75Tee => 'Слово Т';

  @override
  String get g75Arrow => 'Стрела';

  @override
  String get g75Fountain => 'Фонтана';

  @override
  String get g75Ring => 'Прстен';

  @override
  String get g75Pyramid => 'Пирамида';

  @override
  String get g75Hourglass => 'Пешчани сат';

  @override
  String get g75Window => 'Прозор';

  @override
  String get g75Diamond => 'Ромб';

  @override
  String get g75Square => 'Квадрат';

  @override
  String get g76Objective =>
      'Склони остале аутомобиле да црвени изађе кроз излаз десно.';

  @override
  String get g76Rule1 =>
      'Аутомобили се крећу само напред и назад, својом траком.';

  @override
  String get g76Rule2 =>
      'Превуци аутомобил да га помериш или га додирни, па поље у његовој траци.';

  @override
  String get g76Rule3 =>
      'Потез је једно померање, колико год далеко. Пар је најмањи број потеза за ниво.';

  @override
  String get g76Tip1 =>
      'Размишљај уназад: шта мора да се помери пре него што може аутомобил који блокира црвени?';

  @override
  String get g76Tip2 => 'Помоћ увек даје први потез најкраћег решења.';

  @override
  String get g76CarBlocked =>
      'Тај аутомобил је блокиран напред. Врати га или ослободи пут.';

  @override
  String get g76BlockNoSlide => 'Тај блок не може да клизне тамо.';

  @override
  String get g76WayOut => 'Излаз је слободан!';

  @override
  String get g76LotEmpty => 'Паркинг је празан!';

  @override
  String get g76DragCar =>
      'Превуци аутомобил његовом траком или га додирни, па поље.';

  @override
  String get g76DragBlock =>
      'Превуци блок његовом траком или га додирни, па поље.';

  @override
  String get g76TapLane => 'Додирни поље у његовој траци да га тамо помериш.';

  @override
  String g76TapCar(Object count) {
    return 'Додирни аутомобил да крене напред или га превуци. Остало: $count.';
  }

  @override
  String get g76FacingRight => 'окренут удесно';

  @override
  String get g76FacingLeft => 'окренут улево';

  @override
  String get g76FacingDown => 'окренут надоле';

  @override
  String get g76FacingUp => 'окренут нагоре';

  @override
  String get g76LyingAcross => 'водоравно';

  @override
  String get g76StandingUp => 'усправно';

  @override
  String g76Target(Object letter) {
    return 'Циљ $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'Возило $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'од реда $row1, колоне $col1 до реда $row2, колоне $col2';
  }

  @override
  String get g77Objective =>
      'Клизај дрвене блокове док црвени не буде могао да изађе кроз отвор десно.';

  @override
  String get g77Rule1 => 'Дуги блокови клизе лево и десно; високи горе и доле.';

  @override
  String get g77Rule2 =>
      'Превуци блок да клизне или га додирни, па поље у његовој траци.';

  @override
  String get g77Rule3 =>
      'Потез је једно померање, колико год далеко. Пар је најмањи број потеза за ниво.';

  @override
  String get g77Tip1 =>
      'Нађи блок који стоји на путу црвеном, па се запитај шта њега блокира.';

  @override
  String get g77Tip2 => 'Тридесет нивоа, од два потеза до двадесет пет.';

  @override
  String get g78Objective => 'Извези све аутомобиле с паркинга.';

  @override
  String get g78Rule1 =>
      'Аутомобил излази напред — куда гледају фарови — кад му ништа не стоји на путу до ивице.';

  @override
  String get g78Rule2 =>
      'Додирни аутомобил да крене напред колико може, напоље ако је пут чист. Превуци га да га вратиш или помериш траком.';

  @override
  String get g78Rule3 =>
      'Потез је једна вожња или једно померање. Пар је најмањи број потеза за ниво.';

  @override
  String get g78Tip1 =>
      'Аутомобил блокиран напред можда мора да се врати да пропусти онај који пресеца пут.';

  @override
  String get g78Tip2 => 'Аутомобили окренути ка празној траци увек могу први.';

  @override
  String get g79Objective =>
      'Постави и окрени плочице тако да се сваки пар ивица које се додирују слаже, а равне ивице буду свуда споља.';

  @override
  String get g79Rule1 =>
      'Додирни плочицу да је окренеш за четврт круга удесно.';

  @override
  String get g79Rule2 =>
      'Превуци плочицу на другу да их замениш — или дуго притисни једну, па додирни где треба да иде.';

  @override
  String get g79Rule3 => 'Ивице се слажу кад имају исту боју и симбол.';

  @override
  String get g79Tip1 =>
      'Плочице с две равне ивице су углови; с једном, стране.';

  @override
  String get g79Tip2 => 'Прво направи оквир, па напредуј ка унутра.';

  @override
  String get g79RedCircle => 'црвени круг';

  @override
  String get g79BlueTriangle => 'плави троугао';

  @override
  String get g79YellowSquare => 'жути квадрат';

  @override
  String get g79GreenDiamond => 'зелени ромб';

  @override
  String get g79Flat => 'равно';

  @override
  String get g79AllMatch => 'Све ивице се слажу.';

  @override
  String get g79TapWhere => 'Додирни где ова плочица треба да иде.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ивица се не слаже.',
      few: '$count ивице се не слажу.',
      one: '$count ивица се не слаже.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count обликованих ивица је на оквиру.',
      few: '$count обликоване ивице су на оквиру.',
      one: '$count обликована ивица је на оквиру.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'Додирни да окренеш, превуци да замениш.';

  @override
  String get g79HideMismatches => 'Сакриј неслагања';

  @override
  String get g79ShowMismatches => 'Прикажи неслагања';

  @override
  String get g79PlacePiece => 'Постави плочицу';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'плочица: север $north, исток $east, југ $south, запад $west';
  }

  @override
  String get g79PickedUp => 'подигнуто';

  @override
  String get g80Objective =>
      'Постави огледала тако да ласер прође кроз сваку мету.';

  @override
  String get g80Rule1 =>
      'Додирни празно поље да ставиш огледало; додирни поново да га окренеш, а трећи пут да га уклониш.';

  @override
  String get g80Rule2 =>
      'Сваки ниво даје тачно онолико огледала колико треба — не више.';

  @override
  String get g80Rule3 =>
      'Зидови заустављају зрак. Сива огледала су непокретна. Мете га пропуштају.';

  @override
  String get g80Tip1 => 'Прати зрак уназад од последње мете.';

  @override
  String get g80Tip2 => 'Непокретно огледало може да ти уштеди једно твоје.';

  @override
  String get g80NoMirrors =>
      'Нема више огледала — премести неко које си ставио.';

  @override
  String get g80AllLit => 'Све мете су осветљене.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: 'Осветљено мета: $lit од $all.',
      few: 'Осветљено мета: $lit од $all.',
      one: 'Осветљено мета: $lit од $all.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'Огледала';

  @override
  String get g80Lit => 'Светле';

  @override
  String get g80Target => 'мета';

  @override
  String get g80TargetLit => 'светли';

  @override
  String get g80YourMirror => 'твоје огледало';

  @override
  String get g80FixedMirror => 'непокретно огледало';

  @override
  String get commonRestartPuzzle => 'Почни ову загонетку изнова';

  @override
  String commonRowNumber(Object number) {
    return 'Ред $number';
  }

  @override
  String get commonColorAmber => 'Ћилибарна';

  @override
  String get g81Objective =>
      'Нађи огледала скривена у кутији, користећи што мање ласера.';

  @override
  String get g81Rule1 =>
      'Додирни отвор на ивици да пустиш ласер унутра. Улаз и излаз означени су истим бројем.';

  @override
  String get g81Rule2 => 'Додирни поље да означиш огледало: / па \\ па ништа.';

  @override
  String get g81Rule3 =>
      'Притисни „Провери“ кад мислиш да си их нашао. У праву си ако би сваки ласер из твоје кутије изашао као из праве. Погрешна провера кошта 5.';

  @override
  String get g81Tip1 =>
      'Ласер који изађе наспрам улаза није прешао ниједно огледало.';

  @override
  String get g81Tip2 =>
      'Резултат су испаљени ласери плус погрешне провере — мање је боље.';

  @override
  String get g81Top => 'горе';

  @override
  String get g81Right => 'десно';

  @override
  String get g81Bottom => 'доле';

  @override
  String get g81Left => 'лево';

  @override
  String get g81AlreadyFired =>
      'Већ испаљен — тај ласер ти је рекао све што може.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Још не: $count ласера би изашло другачије. Цена: $cost.',
      few: 'Још не: $count ласера би изашла другачије. Цена: $cost.',
      one: 'Још не: $count ласер би изашао другачије. Цена: $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'Нашао си их.';

  @override
  String get g81TapPort => 'Додирни отвор на ивици да испалиш ласер.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return 'Означено огледала: $marked од $total.';
  }

  @override
  String get g81RestartBox => 'Почни ову кутију изнова';

  @override
  String get g81Lasers => 'Ласери';

  @override
  String g81FoundScore(Object score) {
    return 'Нађено, резултат: $score';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ласера',
      few: '$count ласера',
      one: '$count ласер',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count погрешних провера',
      few: '$count погрешне провере',
      one: '$count погрешна провера',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'Нова кутија';

  @override
  String get commonCheck => 'Провери';

  @override
  String get g81ShowMirror => 'Покажи огледало';

  @override
  String g81Port(Object side, Object number) {
    return 'Отвор $side $number';
  }

  @override
  String get g81Fire => 'пали';

  @override
  String g81Shot(Object label) {
    return 'хитац $label';
  }

  @override
  String get g81Mirror => 'огледало';

  @override
  String get g81Marked => 'означено';

  @override
  String get g82Objective =>
      'Прецртавај бројеве тако да преостали у сваком реду и колони дају број поред њих — без исте цифре двапут у реду или колони.';

  @override
  String get g82Rule1 =>
      'Додирни број да га прецрташ; додирни поново да га вратиш.';

  @override
  String get g82Rule2 =>
      'Дуго притисни број да га заокружиш као онај који сигурно остаје.';

  @override
  String get g82Rule3 =>
      'Број десно је циљ реда; онај доле, циљ колоне. Свака загонетка има тачно једно решење.';

  @override
  String get g82Tip1 => 'Две исте цифре у реду: бар једна мора да оде.';

  @override
  String get g82Tip2 => 'Ред чији бројеви већ дају свој збир задржава све.';

  @override
  String get g82AllMet => 'Сви збирови су постигнути, без понављања.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count бројева се понавља у готовом реду или колони.',
      few: '$count броја се понављају у готовом реду или колони.',
      one: '$count број се понавља у готовом реду или колони.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return 'Постигнути збирови: $met од $total.';
  }

  @override
  String get g82HideRepeats => 'Сакриј понављања';

  @override
  String get g82ShowRepeats => 'Прикажи понављања';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, циљ $target, сада $sum';
  }

  @override
  String get g82CrossedOut => 'прецртано';

  @override
  String get g82Circled => 'заокружено';

  @override
  String get g82RepeatsLine => 'понавља се у готовој линији';

  @override
  String get g83Objective =>
      'Попуни мрежу тако да сваки ред, свака колона и свака уоквирена област садрже сваку цифру једном.';

  @override
  String get g83Rule1 =>
      'Области су неправилне: свака је подебљано уоквирена и има онолико поља колико је мрежа широка.';

  @override
  String get g83Rule2 =>
      'Додирни поље, па цифру. Цифре које крше правило постају црвене.';

  @override
  String get g83Rule3 => 'Свака загонетка има тачно једно решење.';

  @override
  String get g83Tip1 =>
      'Области које задиру у ред или колону могу приковати цифру за део реда ван њих.';

  @override
  String get g83ClearDigits => 'Обриши моје цифре';

  @override
  String get g83Empty => 'Празно';

  @override
  String get g83Dealing => 'Правим загонетку…';

  @override
  String g83InCage(Object count, Object sum) {
    return 'у кавезу (поља: $count) са збиром $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return 'круг стрелице дужине $count';
  }

  @override
  String get g83OnArrow => 'на стрелици';

  @override
  String get g84Objective =>
      'Попуни мрежу тако да сваки ред, колона и блок садрже сваку цифру једном — а цифре дуж сваке стрелице дају цифру у њеном кругу.';

  @override
  String get g84Rule1 =>
      'Стрелица почиње у кругу. Поља дуж ње дају збир цифре у кругу; могу да се понављају ако нису у истом реду, колони или блоку.';

  @override
  String get g84Tip1 => 'Круг је увек већи од сваке цифре на својој стрелици.';

  @override
  String get g84Tip2 =>
      'Стрелица од два поља на мрежи 1–9 никад не може имати круг 1 или 2.';

  @override
  String get g85Objective =>
      'Попуни мрежу тако да сваки ред, колона и блок садрже сваку цифру једном — а цифре у сваком испрекиданом кавезу дају мали број у његовом углу.';

  @override
  String get g85Rule1 => 'Ниједна цифра се не понавља у кавезу.';

  @override
  String get g85Rule3 =>
      'Свака загонетка има тачно једно решење, често без задатих цифара.';

  @override
  String get g85Tip1 =>
      'Сваки ред, колона и блок дају исти збир: 21 на 6×6, 45 на 9×9.';

  @override
  String get g85Tip2 => 'Кавез од два поља са збиром 3 може имати само 1 и 2.';

  @override
  String get g86Objective =>
      'Постави N дама на таблу N×N тако да ниједне две не деле ред, колону ни дијагоналу — па нађи и све остале начине.';

  @override
  String get g86Rule1 =>
      'Додирни поље да поставиш даму; додирни поново да је уклониш.';

  @override
  String get g86Rule2 =>
      'Даме које се нападају постају црвене. Осенчена поља су под нападом.';

  @override
  String get g86Rule3 =>
      'Свака величина има одређен број решења: 2 на 4×4, 92 на 8×8. Свако које нађеш се чува.';

  @override
  String get g86Tip1 =>
      'Једна дама по реду и по колони — почни од горњег реда и иди надоле.';

  @override
  String get g86Tip2 => 'Дама у углу блокира целу дијагоналу.';

  @override
  String get g86HintSolved => 'Решено уз помоћ — не додаје се у збирку.';

  @override
  String get g86FoundBefore =>
      'Ово решење си већ нашао. Очисти таблу и пробај друго.';

  @override
  String get g86NoAnswer =>
      'Ниједно решење не задржава ове даме — уклони неку.';

  @override
  String get g86NoAttack => 'Ниједна дама не напада другу.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дама је под нападом.',
      few: '$count даме су под нападом.',
      one: '$count дама је под нападом.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остаје да поставиш $count дама.',
      few: 'Остаје да поставиш $count даме.',
      one: 'Остаје да поставиш $count даму.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'Сакриј нападнута поља';

  @override
  String get g86ShowAttacked => 'Прикажи нападнута поља';

  @override
  String get g86Queens => 'Даме';

  @override
  String get g86NewAnswer => 'Ново решење!';

  @override
  String g86AllFound(Object total, Object size) {
    return 'Нашао си свих $total за $size×$size.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return 'Нађено $found од $total за $size×$size.';
  }

  @override
  String get g86FindAnother => 'Нађи још';

  @override
  String get g86Clear => 'Очисти';

  @override
  String get g86Queen => 'дама';

  @override
  String get g86UnderAttackState => 'под нападом';

  @override
  String get g86Attacked => 'нападнуто';

  @override
  String get g87Objective =>
      'Померај скакача тако да стане на свако поље табле тачно једном.';

  @override
  String get g87Rule1 =>
      'Додирни поље да тамо поставиш скакача за почетак. На 5×5 обилазак могу да почну само означена поља.';

  @override
  String get g87Rule2 =>
      'Затим додирни истакнуто поље: скакач иде два поља у једном смеру и једно у другом.';

  @override
  String get g87Rule3 =>
      'Опозив враћа потез. Број показује кад је поље посећено.';

  @override
  String get g87Tip1 => 'Прво посети поља с мало излаза — углове и ивице.';

  @override
  String get g87Tip2 =>
      'Ако увек идеш на поље с најмање даљих потеза, скоро увек нађеш обилазак.';

  @override
  String get g87NoStart =>
      'Оданде не може да почне обилазак — изабери означено поље.';

  @override
  String get g87BadMove =>
      'Скакач иде два поља у једном смеру и једно у другом, на још непосећено поље.';

  @override
  String get g87TapMarked => 'Додирни означено поље за почетак.';

  @override
  String get g87NoTourQuick =>
      'Обилазак одавде није брзо нађен — пробај да опозовеш.';

  @override
  String get g87NoTourFinish =>
      'Одавде не може да се доврши обилазак — опозови неке потезе.';

  @override
  String get g87AllVisited => 'Сва поља су посећена!';

  @override
  String get g87TapPlace => 'Додирни поље да поставиш скакача.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Нема потеза после $count поља — опозови па пробај другачије.',
      few: 'Нема потеза после $count поља — опозови па пробај другачије.',
      one: 'Нема потеза после $count поља — опозови па пробај другачије.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остало је $count поља.',
      few: 'Остала су $count поља.',
      one: 'Остало је $count поље.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'Посећено';

  @override
  String get g87FullTour => 'Цео обилазак!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Заглављен после $count поља',
      few: 'Заглављен после $count поља',
      one: 'Заглављен после $count поља',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'Свих $count поља, свако једном.';
  }

  @override
  String get g87UndoAnother => 'Опозови да нађеш други пут.';

  @override
  String g87Knight(Object move) {
    return 'скакач, потез $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'посећено у потезу $move';
  }

  @override
  String get g87NotVisited => 'није посећено';

  @override
  String get g87CanJump => 'скакач може да скочи овде';

  @override
  String get g87CanStart => 'обилазак може почети овде';

  @override
  String get g88Objective =>
      'Обој сваку земљу тако да две земље које деле границу немају исту боју.';

  @override
  String get g88Rule1 =>
      'Изабери боју испод, па додирни земљу да је обојиш. Додирни је поново истом бојом или користи гумицу да је очистиш.';

  @override
  String get g88Rule2 => 'Земље које се додирују само у углу не деле границу.';

  @override
  String get g88Rule3 =>
      'Земље с тачком су већ обојене и не могу да се мењају. Оне допуштају тачно једно решење.';

  @override
  String get g88Rule4 => 'Граница између две земље исте боје постаје црвена.';

  @override
  String get g88Tip1 =>
      'Тражи земљу чији суседи већ имају три боје: она мора добити четврту.';

  @override
  String get g88Tip2 =>
      'Свака боја има свој знак, па се боје разликују и без гледања.';

  @override
  String g88ColouredIn(Object time) {
    return 'Обојено за $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count земаља',
      few: '$count земље',
      one: '$count земља',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'Нова мапа';

  @override
  String get g88AllColoured => 'Све земље су обојене!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count земаља се сукобљава са суседом.',
      few: '$count земље се сукобљавају са суседом.',
      one: '$count земља се сукобљава са суседом.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'Изабери боју, па додирни земљу.';

  @override
  String g88Paint(Object colour) {
    return 'Боја: $colour';
  }

  @override
  String get g88Eraser => 'Гумица';

  @override
  String g88Country(Object number) {
    return 'Земља $number';
  }

  @override
  String get g88Uncoloured => 'необојена';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'суседних земаља: $count',
      few: 'суседних земаља: $count',
      one: 'суседних земаља: $count',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'иста боја као сусед';

  @override
  String get g89Objective =>
      'Пређи сваку линију тачно једном не подижући оловку.';

  @override
  String get g89Rule1 =>
      'Додирни тачку да спустиш оловку, па превлачи дуж линија — или додируј једну по једну заокружену тачку.';

  @override
  String get g89Rule2 =>
      'Линија се може нацртати само једном. Опозив враћа последњу линију.';

  @override
  String get g89Rule3 =>
      'Ако преостале линије више не могу све да се нацртају, одмах ћеш сазнати.';

  @override
  String get g89Tip1 =>
      'Преброј линије у свакој тачки. Ако две тачке имају непаран број, почни од једне — цртање се завршава у другој.';

  @override
  String get g89Tip2 =>
      'Не прелази линију која је једини пут назад до линија које још ниси нацртао.';

  @override
  String get g89AllDrawn => 'Све линије су нацртане!';

  @override
  String get g89TouchDot => 'Додирни тачку да спустиш оловку.';

  @override
  String get g89Stuck => 'Из ове тачке нема више линија — опозови.';

  @override
  String get g89CannotFinish =>
      'Преостале линије више не могу све да се нацртају — опозови.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остало је $count линија.',
      few: 'Остале су $count линије.',
      one: 'Остала је $count линија.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'Почни цртеж изнова';

  @override
  String get g89Lines => 'Линије';

  @override
  String g89DrawnIn(Object time) {
    return 'Нацртано за $time';
  }

  @override
  String get g89NewDrawing => 'Нови цртеж';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count линија',
      few: '$count линије',
      one: '$count линија',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return 'Тачка $number';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Преостале линије: $left од $total',
      few: 'Преостале линије: $left од $total',
      one: 'Преостале линије: $left од $total',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'оловка је овде';

  @override
  String get g89CanDraw => 'може до овде';

  @override
  String get g90Objective =>
      'Налази тројке док се шпил не потроши, што брже можеш.';

  @override
  String get g90Rule1 =>
      'Свака карта има четири особине: број знакова, боју, облик и испуну.';

  @override
  String get g90Rule2 =>
      'Три карте су тројка кад је свака особина иста на све три или различита на све три.';

  @override
  String get g90Rule3 =>
      'Додирни три карте. Тројка се уклања и замењује; ако није, добићеш објашњење која особина је квари.';

  @override
  String get g90Rule4 => 'Кад на столу нема тројке, дели се још три карте.';

  @override
  String get g90Tip1 =>
      'За сваке две карте постоји тачно једна која их допуњује. Изабери две, смисли трећу, па је потражи.';

  @override
  String get g90Tip2 =>
      'Помоћ бира две карте тројке, али тада се време не уписује.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count кругова',
      few: '$count круга',
      one: '$count круг',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count троуглова',
      few: '$count троугла',
      one: '$count троугао',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count квадрата',
      few: '$count квадрата',
      one: '$count квадрат',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'плаво';

  @override
  String get g90Amber => 'ћилибарно';

  @override
  String get g90Pink => 'розе';

  @override
  String get g90Solid => 'пуно';

  @override
  String get g90Striped => 'шрафирано';

  @override
  String get g90Outlined => 'само обрис';

  @override
  String get g90FeatCount => 'број';

  @override
  String get g90FeatColour => 'боја';

  @override
  String get g90FeatShape => 'облик';

  @override
  String get g90FeatFill => 'испуна';

  @override
  String g90NotTriple(Object features) {
    return 'Није тројка — нити су све исте нити све различите: $features.';
  }

  @override
  String get g90Triple => 'Тројка!';

  @override
  String get g90CardsAdded => 'Нема тројке на столу — додате су 3 карте.';

  @override
  String get g90HintPicked => 'Изабране су две карте тројке — нађи трећу.';

  @override
  String g90DeckCleared(Object time) {
    return 'Шпил је потрошен за $time';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тројки',
      few: '$count тројке',
      one: '$count тројка',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count промашаја',
      few: '$count промашаја',
      one: '$count промашај',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'Шпил: $deck  ·  Промашаји: $misses';
  }

  @override
  String get g90TapThree => 'Додирни три карте које чине тројку.';

  @override
  String g90Card(Object number) {
    return 'Карта $number';
  }

  @override
  String get commonPicked => 'изабрано';

  @override
  String get g93Objective => 'Откриј правило пет бројева и наведи шести.';

  @override
  String get g93Rule1 =>
      'Унеси одговор на тастатури и притисни „Провери“. Имаш два покушаја.';

  @override
  String get g93Rule2 =>
      'Свако питање има тачно један одговор међу 50 врста низова које игра познаје; правило се приказује после.';

  @override
  String get g93Rule3 =>
      'Тачни одговори заредом граде низ. Погрешан одговор, одустајање или прескакање га прекидају; тачан одговор после помоћи га чува, али не увећава.';

  @override
  String get g93Tip1 =>
      'Гледај размаке између бројева. Ако се мењају, гледај размаке између размака.';

  @override
  String get g93Tip2 => 'Ако бројеви расту врло брзо, подели сваки претходним.';

  @override
  String get g93Tip3 => 'Помоћ ти показује размаке.';

  @override
  String g93NotValue(Object value) {
    return 'Није $value — још један покушај.';
  }

  @override
  String get g93Tries => 'Покушаји';

  @override
  String g93SeqLabel(Object terms) {
    return 'Низ $terms, па шта?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'Твој одговор $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'Размаци: $gaps';
  }

  @override
  String get g93NextSequence => 'Следећи низ';

  @override
  String get g93GiveUp => 'Одустани';

  @override
  String get g93RightHint => 'Тачно — уз помоћ.';

  @override
  String g93AnswerIs(Object answer) {
    return 'Одговор је $answer.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'Сваки пут додај $a.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'Сваки пут одузми $a.';
  }

  @override
  String get g93SeqDoubleEach => 'Сваки пут удвостручи.';

  @override
  String get g93SeqTriple => 'Сваки пут помножи са 3.';

  @override
  String get g93SeqTimesTen => 'Сваки пут помножи са 10.';

  @override
  String get g93SeqHalve => 'Сваки пут преполови.';

  @override
  String get g93SeqSquares => 'Квадрати: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'Наизменично додај $a, па $b.';
  }

  @override
  String get g93SeqEachTwice => 'Сваки број двапут, бројећи навише.';

  @override
  String get g93SeqTriangles =>
      'Троугаони бројеви: сваки пут додај један више.';

  @override
  String get g93SeqCubes => 'Кубови: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'Сабери два претходна броја.';

  @override
  String get g93SeqTimesFour => 'Сваки пут помножи са 4.';

  @override
  String get g93SeqTimesFive => 'Сваки пут помножи са 5.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return 'Додај $a, па $b, па $c: корак расте за 1.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return 'Додај $a, па $b, па $c: корак расте за $k.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'Квадрати плус $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'Квадрати минус 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'Удвостручи, па додај $a.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'Удвостручи, па одузми $a.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return 'Помножи са 3, па одузми $a.';
  }

  @override
  String get g93SeqPrimes => 'Прости бројеви.';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2, 2 × 3, 3 × 4 и тако даље.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return 'Додај $a, па $b, па $c: корак се удвостручује.';
  }

  @override
  String get g93SeqOddSquares => 'Квадрати непарних бројева.';

  @override
  String get g93SeqSquaresDown => 'Квадрати, одбројавајући наниже.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'Наизменично додај $a, па одузми $b.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'Два низа се смењују: један додаје $a, други $b.';
  }

  @override
  String get g93SeqPowersMinusOne =>
      'За један мање од 2, 4, 8, 16 и тако даље.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'Наизменично удвостручи, па додај $a.';
  }

  @override
  String get g93SeqTimesOneMore =>
      'Помножи са 2, па са 3, па са 4 и тако даље.';

  @override
  String get g93SeqAddThreeBefore => 'Сабери три претходна броја.';

  @override
  String get g93SeqDoubleAddBefore =>
      'Удвостручи последњи број и додај онај пре њега.';

  @override
  String get g93SeqStepsSquares => 'Додај 1, па 4, па 9, па 16: квадрати.';

  @override
  String get g93SeqStepsPrimes => 'Додај 2, па 3, па 5, па 7: прости бројеви.';

  @override
  String get g93SeqTetrahedral => 'Редом додај троугаоне бројеве 1, 3, 6, 10 …';

  @override
  String get g93SeqCubesPlusOne => 'Кубови плус 1.';

  @override
  String get g93SeqCentredSquares => 'Додај 4, па 8, па 12: корак расте за 4.';

  @override
  String get g93SeqPowersPlusN => '2ⁿ + n: степен двојке плус редни број.';

  @override
  String get g93SeqCollatz =>
      'Паран број преполови; непаран помножи са 3 и додај 1.';

  @override
  String get g93SeqAddDigits => 'Броју додај његове цифре.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'Допиши још једну цифру $a на крај.';
  }

  @override
  String get g93SeqNextDigit => 'Допиши следећу цифру на крај.';

  @override
  String get g93SeqTimesMinusTwo => 'Сваки пут помножи са −2.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return 'Одузми $a, па $b, па $c: сваки пут један више.';
  }

  @override
  String get g93SeqDivideThree => 'Сваки пут подели са 3.';

  @override
  String get g93SeqTimesTwoThree => 'Наизменично помножи са 2, па са 3.';

  @override
  String get g93SeqPrimeSquares => 'Квадрати простих бројева.';

  @override
  String get g93SeqSumBefore => 'Сваки број је збир свих бројева пре њега.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'Наизменично додај $a, па удвостручи.';
  }

  @override
  String get commonOpAdd => 'Сабери';

  @override
  String get commonOpSubtract => 'Одузми';

  @override
  String get commonOpMultiply => 'Помножи';

  @override
  String get commonOpDivide => 'Подели';

  @override
  String commonPlace(Object number) {
    return 'Постави $number';
  }

  @override
  String get commonUsed => 'искоришћено';

  @override
  String commonMadeFrom(Object expression) {
    return 'добијено из $expression';
  }

  @override
  String get commonRound => 'Рунда';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count поена',
      few: '$count поена',
      one: '$count поен',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'Следећа рунда';

  @override
  String get commonRight => 'Тачно!';

  @override
  String get commonMinus => 'Минус';

  @override
  String get commonLives => 'Животи';

  @override
  String get commonOutOfLives => 'Нема више живота';

  @override
  String commonRightCount(Object count) {
    return 'Тачних: $count';
  }

  @override
  String get commonNewRun => 'Нови круг';

  @override
  String get commonYourPick => 'твој избор';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунди',
      few: '$count секунде',
      one: '$count секунда',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'Искористи сва четири броја, сваки једном, са + − × ÷ да добијеш 24.';

  @override
  String get g91Rule1 =>
      'Додирни број, операцију, па други број: та два постају њихов резултат, на месту другог броја.';

  @override
  String get g91Rule2 => 'Настави док не остане један број. Ако је 24, победа!';

  @override
  String get g91Rule3 => 'Дељење је тачно — разломци као 8/3 се задржавају.';

  @override
  String get g91Rule4 => 'Опозив враћа корак. Свака подела може да се реши.';

  @override
  String get g91Rule5 =>
      'Решавај поделе заредом да градиш низ. Помоћ, одговор или прескакање прекидају низ.';

  @override
  String get g91Tip1 =>
      'Тражи два броја која заједно дају 24 — 3 и 8, 4 и 6, 2 и 12 — и покушај да један направиш од осталих.';

  @override
  String get g91Tip2 =>
      'Тешке поделе успут траже разломак или имају врло мало решења.';

  @override
  String get g91DivZero => 'Не може се делити нулом.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'То даје $value, а не 24 — опозови и пробај поново.';
  }

  @override
  String get g91NoLonger => 'Од ових се више не може добити 24 — опозови.';

  @override
  String g91NextStep(Object step) {
    return 'Следећи корак: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression — уз помоћ';
  }

  @override
  String get g91NextDeal => 'Нови задатак';

  @override
  String get g91OneAnswer => 'Једно решење';

  @override
  String get g91TapNumber => 'Додирни број.';

  @override
  String get g91NowOperation => 'Сад операција — или други број.';

  @override
  String get g91NowSecond => 'Сад други број.';

  @override
  String get g91Answer => 'Решење';

  @override
  String get g92Objective =>
      'Комбинуј шест бројева са + − × ÷ да се што више приближиш циљном броју.';

  @override
  String get g92Rule2 =>
      'Сваки корак мора дати цео број већи од нуле. Не мораш да искористиш све бројеве.';

  @override
  String get g92Rule3 =>
      'Погоди циљ и рунда се завршава. Иначе притисни „Готово“: рачуна се најближи број.';

  @override
  String get g92Rule4 =>
      'Тачно носи 10, у оквиру 5 носи 7, у оквиру 10 носи 5. Игра има пет рунди; сваки циљ може тачно да се добије.';

  @override
  String get g92Tip1 =>
      'Прво се великим бројевима приближи циљу, па разлику намири малим.';

  @override
  String get g92Tip2 =>
      'Уобичајен пут је множење малим бројем па додавање или одузимање другог.';

  @override
  String get g92SubOrder =>
      'Мањи одузми од већег — резултати остају изнад нуле.';

  @override
  String get g92NotExact => 'То се не дели без остатка.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'Тачно! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'Најближе: $value, разлика $off. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'Један начин: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'Рунде: $scores (од $max)';
  }

  @override
  String get g92Dealing => 'Делим…';

  @override
  String g92TargetLabel(Object target) {
    return 'Циљ $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'Најближе досад: $value (разлика $off).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Готово — $count поена',
      few: 'Готово — $count поена',
      one: 'Готово — $count поен',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective => 'Нађи један од пет предмета који не припада.';

  @override
  String get g94Rule1 =>
      'Четири имају нешто заједничко — облик, боју, врсту броја, групу речи. Додирни пети.';

  @override
  String get g94Rule2 =>
      'Свака рунда има тачно један одговор; разлог се приказује после избора.';

  @override
  String get g94Rule3 =>
      'Игра има 100 рунди и 3 живота. Погрешан избор кошта живот.';

  @override
  String get g94Rule4 =>
      'Рунде су све теже: облици се разликују на више начина, бројеви прате суптилнија правила, а речи су из сроднијих група.';

  @override
  String get g94Tip1 =>
      'Провери редом сваку особину: код облика облик, боју, испуну и величину.';

  @override
  String get g94Tip2 =>
      'Код бројева пробај парне и непарне, садржаоце, квадрате и просте.';

  @override
  String g94AllRounds(Object count) {
    return 'Свих $count рунди!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'Нема више живота у рунди $round';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return 'Рунда $round од $total: шта не припада?';
  }

  @override
  String get g94TapOdd => 'Додирни уљеза.';

  @override
  String g94RightReason(Object reason) {
    return 'Тачно! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'Није тај. $reason';
  }

  @override
  String g94Item(Object number) {
    return 'Ставка $number';
  }

  @override
  String get g94TheOdd => 'уљез';

  @override
  String get g95Objective =>
      'Гледај шару нацртану на тачкама, па је нацртај поново.';

  @override
  String get g95Rule1 => 'Шара се црта линију по линију, а затим сакрива.';

  @override
  String get g95Rule2 =>
      'Нацртај је једним покретом — или додируј тачке редом. Линија која пређе преко неискоришћене тачке укључује и њу, као на закључавању телефона.';

  @override
  String get g95Rule3 =>
      'Подигни прст да провериш. Шаре почињу с 4 тачке и расту за једну на свака два тачна одговора, до 9.';

  @override
  String get g95Rule4 =>
      'Имаш 3 живота. Погрешна шара кошта један и показује тачну.';

  @override
  String get g95Tip1 => 'Изговори облик у себи: „доле, преко, уз дијагоналу“.';

  @override
  String get g95Tip2 => 'Гледај где почиње — прва тачка је заокружена.';

  @override
  String get g95Watch => 'Гледај…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сад нацртај — $count тачака.',
      few: 'Сад нацртај — $count тачке.',
      one: 'Сад нацртај — $count тачка.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return 'Тачке: $drawn од $total.';
  }

  @override
  String get g95NotQuite => 'Није сасвим — тачна шара је зелена.';

  @override
  String get g95ClearDrawing => 'Обриши мој цртеж';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тачних шара',
      few: '$count тачне шаре',
      one: '$count тачна шара',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return 'Шара, тачака: $count';
  }

  @override
  String get g95NextPattern => 'Следећа шара';

  @override
  String g95Drawn(Object order) {
    return 'нацртано $order';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'шара $order';
  }

  @override
  String get g96Objective => 'Нађи опцију која је окренут облик — не преврнут.';

  @override
  String get g96Rule1 =>
      'Једна опција је облик окренут за четврт, пола или три четвртине круга. Остале су његов одраз у огледалу или облик с једним помереним квадратом.';

  @override
  String g96Rule2(Object seconds) {
    return 'Свака рунда траје $seconds секунди. Тачан избор носи 10 плус по поен за сваку преосталу секунду.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'Партија има $rounds рунди; облици расту како напредујеш.';
  }

  @override
  String get g96Tip1 => 'Изабери један крај облика и прати га унаоколо.';

  @override
  String get g96Tip2 =>
      'Одраз у огледалу никад не може да се окрене да се поклопи — гледај на којој је страни избочина.';

  @override
  String get g96QuarterCw => 'четврт круга удесно';

  @override
  String get g96HalfTurn => 'пола круга';

  @override
  String get g96QuarterCcw => 'четврт круга улево';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'Време! Опција $option: $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'Тачно — $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'Није тај. Опција $option: $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return 'тачних $right од $total';
  }

  @override
  String g96Shape(Object shape) {
    return 'Облик: $shape';
  }

  @override
  String get g96Which => 'Који је окренут, а не преврнут?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Преостало време: $count секунди',
      few: 'Преостало време: $count секунде',
      one: 'Преостало време: $count секунда',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'Опција $number';
  }

  @override
  String get g96TheTurned => 'окренути облик';

  @override
  String get g97Objective =>
      'Додирни назив боје којом је реч исписана — а не саму реч.';

  @override
  String get g97Rule1 => 'Реч ПЛАВА исписана црвеним словима: додирни ЦРВЕНА.';

  @override
  String get g97Rule2 =>
      'Понекад се реч поклапа с бојом, па је не можеш једноставно избегавати.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'Имаш $seconds секунди. Сваки погрешан одговор кошта $penalty од њих и прекида низ.';
  }

  @override
  String get g97Rule4 =>
      'На крају видиш свој Струпов ефекат: колико ти је дуже требало кад се реч и боја нису слагале.';

  @override
  String get g97Tip1 => 'Гледај боју, а не слова — мало замагли поглед.';

  @override
  String get g97Tip2 =>
      'Тачност је важна: грешка кошта више времена од пажљивог одговора.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes грешака, најбољи низ $streak.',
      few: '$mistakes грешке, најбољи низ $streak.',
      one: '$mistakes грешка, најбољи низ $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'Неслагање речи и боје те је успорило за $ms ms';
  }

  @override
  String g97Faster(Object ms) {
    return 'Код речи с неслагањем било ти је брже за $ms ms';
  }

  @override
  String g97Effect(Object effect, Object summary) {
    return '$effect. $summary';
  }

  @override
  String g97SecondsShort(Object count) {
    return '$count с';
  }

  @override
  String get g97NameInk => 'Реци боју СЛОВА,\nа не реч.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'Реч $word, боја слова: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'Тачно — низ $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'Погрешно — −$penaltyс';
  }

  @override
  String get g98Objective => 'Додирни чим се површина позелени.';

  @override
  String get g98Rule1 =>
      'Додирни површину да почнеш. Чекај док је тамна — чекање је насумично.';

  @override
  String get g98Rule2 => 'Кад позелени, додирни што брже можеш.';

  @override
  String g98Rule3(Object ms) {
    return 'Додир пре зеленог или у року од $ms ms после њега (брже него што ико може да реагује, дакле погађање) је лош старт: рунда се понавља.';
  }

  @override
  String get g98Rule4 => 'Десет рунди; резултат је просек.';

  @override
  String get g98Tip1 => 'Држи прст тик изнад површине.';

  @override
  String get g98Tip2 => 'Гледај површину, а не прст.';

  @override
  String get g98TapToStart => 'Додирни за почетак';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count рунди',
      few: '$count рунде',
      one: '$count рунда',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'ДОДИРНИ!';

  @override
  String get g98WaitGreen => 'Чекај зелено…';

  @override
  String g98RoundOf(Object round, Object total) {
    return 'Рунда $round од $total';
  }

  @override
  String get g98TooSoon => 'Прерано!';

  @override
  String g98TryAgain(Object round) {
    return 'Додирни да поновиш рунду $round';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms ms';
  }

  @override
  String g98TapForRound(Object round) {
    return 'Додирни за рунду $round';
  }

  @override
  String g98AverageOf(Object count) {
    return 'Просек, рунди: $count';
  }

  @override
  String get g98AvgMs => 'Просек ms';

  @override
  String get g98BestMs => 'Рекорд ms';

  @override
  String g98AverageMs(Object ms) {
    return 'Просек $ms ms';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'Најбрже $fastest ms, најспорије $slowest ms';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лоших стартова',
      few: '$count лоша старта',
      one: '$count лош старт',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective => 'Дотерај куглицу до циља не упадајући у рупу.';

  @override
  String get g100Rule1 =>
      'Превуци, користи стрелице на екрану или тастатури да нагнеш таблу. Куглица се котрља док је зид не заустави.';

  @override
  String get g100Rule2 =>
      'Кад куглица пређе преко циља, упада: ниво је пређен.';

  @override
  String get g100Rule3 =>
      'Ако пређе преко рупе, и у њу упада — и враћа се на старт.';

  @override
  String g100Rule4(Object levels) {
    return 'Сваки ниво има свој пар, најмањи број потеза за решење. Пређи ниво да отвориш следећи; има их $levels.';
  }

  @override
  String get g100Tip1 =>
      'Размишљај уназад: који зидови би зауставили куглицу у линији с циљем?';

  @override
  String get g100Tip2 =>
      'Помоћ показује први потез најкраћег пута од места где је куглица.';

  @override
  String get g100IntoHole => 'У рупу — назад на старт.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Ниво $level у $moves потеза',
      few: 'Ниво $level у $moves потеза',
      one: 'Ниво $level у $moves потезу',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'То је пар!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'Ниво $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count рупа',
      few: '$count рупе',
      one: '$count рупа',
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
    return 'Куглица: ред $ballRow, колона $ballCol; циљ: ред $goalRow, колона $goalCol';
  }

  @override
  String g100Try(Object direction) {
    return 'Пробај: $direction.';
  }

  @override
  String get g100Swipe => 'Превуци да нагнеш таблу.';

  @override
  String g100Tilt(Object direction) {
    return 'Нагни: $direction';
  }

  @override
  String get g94OthersCircles => 'Сви остали су кругови.';

  @override
  String get g94OthersTriangles => 'Сви остали су троуглови.';

  @override
  String get g94OthersSquares => 'Сви остали су квадрати.';

  @override
  String get g94OthersPentagons => 'Сви остали су петоуглови.';

  @override
  String get g94OthersStars => 'Све остале су звезде.';

  @override
  String get g94OthersBlue => 'Сви остали су плави.';

  @override
  String get g94OthersAmber => 'Сви остали су ћилибарни.';

  @override
  String get g94OthersGreen => 'Сви остали су зелени.';

  @override
  String get g94OthersRed => 'Сви остали су црвени.';

  @override
  String get g94OthersSolid => 'Сви остали су пуни.';

  @override
  String get g94OthersOutlined => 'Сви остали су само обриси.';

  @override
  String get g94OthersLarge => 'Сви остали су велики.';

  @override
  String get g94OthersSmall => 'Сви остали су мали.';

  @override
  String get g94OthersEven => 'Сви остали су парни.';

  @override
  String get g94OthersOdd => 'Сви остали су непарни.';

  @override
  String g94OthersMultiple(Object n) {
    return 'Сви остали су садржаоци броја $n.';
  }

  @override
  String get g94OthersTwoDigit => 'Сви остали су двоцифрени бројеви.';

  @override
  String get g94OthersSquareNumbers => 'Сви остали су квадрати бројева.';

  @override
  String get g94OthersPrime => 'Сви остали су прости бројеви.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'Код свих осталих збир цифара је $n.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'Све остало је воће — $word није.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'Све остало је поврће — $word није.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'Све остале речи су боје — $word није.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'Сви остали су сисари — $word није.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'Све остале су птице — $word није.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'Све остале су рибе — $word није.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'Све остале су планете — $word није.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'Сви остали су метали — $word није.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'Сви остали су инструменти — $word није.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'Сви остали су дани у недељи — $word није.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'Сви остали су месеци — $word није.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'Све остало су делови тела — $word није.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'Све остало је намештај — $word није.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'Све остало је алат — $word није.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'Сва остала су возила — $word није.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'Све остало је дрвеће — $word није.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'Сви остали су спортови — $word није.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'Све остало су временске појаве — $word није.';
  }

  @override
  String g94ShapeDescription(
    Object size,
    Object fill,
    Object colour,
    Object shape,
  ) {
    return '$shape: $size, $fill, $colour';
  }

  @override
  String get g94Circle => 'круг';

  @override
  String get g94Triangle => 'троугао';

  @override
  String get g94Square => 'квадрат';

  @override
  String get g94Pentagon => 'петоугао';

  @override
  String get g94Star => 'звезда';

  @override
  String get g94DescBlue => 'плава боја';

  @override
  String get g94DescAmber => 'ћилибарна боја';

  @override
  String get g94DescGreen => 'зелена боја';

  @override
  String get g94DescRed => 'црвена боја';

  @override
  String get g94DescSolid => 'пуна фигура';

  @override
  String get g94DescOutlined => 'само обрис';

  @override
  String get g94DescLarge => 'велика';

  @override
  String get g94DescSmall => 'мала';

  @override
  String get g99Objective =>
      'Свако слово пословице замењено је другим. Открј које је које.';

  @override
  String get g99Rule1 =>
      'Свако слово стоји уместо једног другог, исто свуда, и никад уместо самог себе.';

  @override
  String get g99Rule2 =>
      'Додирни слово у загонетки, па слово за које мислиш да га замењује. Сва јављања се мењају заједно.';

  @override
  String get g99Rule3 =>
      'Зелена слова су задата и не могу да се мењају. Слово које си искористио двапут постаје црвено.';

  @override
  String get g99Rule4 => 'Реши без помоћи да поставиш најбоље време.';

  @override
  String get g99Tip1 =>
      'Речи од једног слова су A или I. THE је најчешћа реч од три слова.';

  @override
  String get g99Tip2 => 'Слово које се најчешће јавља често је E, T или A.';

  @override
  String get g99ClearLetters => 'Обриши моја слова';

  @override
  String g99CrackedIn(Object time) {
    return 'Разбијено за $time';
  }

  @override
  String get g99NewCipher => 'Нова шифра';

  @override
  String get g99AllPlacedWrong =>
      'Сва слова су постављена, али нека су погрешна.';

  @override
  String get g99RedTwice => 'Црвено слово је искоришћено за два различита.';

  @override
  String get g99TapLetter => 'Додирни слово у загонетки.';

  @override
  String g99PickFor(Object letter) {
    return 'Сад изабери шта $letter замењује.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'Шифровано $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'чита се $letter';
  }

  @override
  String get g99Unknown => 'непознато';

  @override
  String get g99Clue => 'траг';

  @override
  String get g99UsedTwice => 'искоришћено двапут';

  @override
  String get g21Objective =>
      'Попуни сва бела поља тако да водоравни и усправни одговори одговарају описима.';

  @override
  String get g21Rule1 =>
      'Додирни поље да га изабереш; додирни поново да промениш смер водоравно/усправно.';

  @override
  String get g21Rule2 => 'Куцај на тастатури испод.';

  @override
  String get g21Rule3 => 'Истакнути опис је онај на који одговараш.';

  @override
  String get g21Rule4 => 'Провера означава погрешна слова црвеном бојом.';

  @override
  String get g21Tip1 =>
      'Почни од одговора у које си сигуран; укрштања ће урадити остало.';

  @override
  String get g21Tip2 =>
      'Поуздано укрштено слово искључује већину других могућности.';

  @override
  String get g21ChoosePuzzle => 'Изабери загонетку';

  @override
  String get g21CheckLetters => 'Провери слова';

  @override
  String get g21RevealAnswer => 'Откриј овај одговор';

  @override
  String g21PuzzleComplete(Object name) {
    return '„$name“ је решена';
  }

  @override
  String get g21Across => 'Водоравно';

  @override
  String get g21Down => 'Усправно';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction — $clue';
  }

  @override
  String get g21Blocked => 'црно поље';

  @override
  String g21ClueNumber(Object number) {
    return 'опис $number';
  }

  @override
  String get g21Wrong => 'погрешно';

  @override
  String g21Key(Object letter) {
    return 'Тастер $letter';
  }

  @override
  String get settingsRate => 'Оцени Gamez';

  @override
  String get settingsRateSubtitle => 'Остави оцену или рецензију у продавници.';

  @override
  String get storeCouldNotOpen =>
      'Страница продавнице тренутно не може да се отвори.';

  @override
  String get updateTitle => 'Доступно ажурирање';

  @override
  String get updateBody =>
      'Изашла је нова верзија Gamez. Твоји резултати и напредак остају исти.';

  @override
  String get updateNow => 'Ажурирај';

  @override
  String get updateLater => 'Касније';

  @override
  String get updateRequiredTitle => 'Потребно ажурирање';

  @override
  String get updateRequiredBody =>
      'Ова верзија Gamez више није подржана. Ажурирај је да наставиш да играш. Твоји резултати и напредак остају исти.';
}
