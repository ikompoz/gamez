// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline =>
      '100 логически игри. Избери една и подобри рекорда си!';

  @override
  String get homeSearchHint => 'Търси игри…';

  @override
  String get homeNoResults => 'Няма намерени игри.';

  @override
  String get homeCategoryAll => 'Всички';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsSectionLook => 'Облик';

  @override
  String get settingsColors => 'Цветове';

  @override
  String get paletteNamePow => 'Бум';

  @override
  String get paletteNameJungle => 'Джунгла';

  @override
  String get paletteNamePopArt => 'Поп арт';

  @override
  String get settingsTheme => 'Тема';

  @override
  String get settingsThemeLight => 'Светла';

  @override
  String get settingsThemeDark => 'Тъмна';

  @override
  String get settingsThemeSystem => 'Системна';

  @override
  String get settingsTextSize => 'Размер на текста';

  @override
  String get settingsTextSizeStandard => 'Стандарт';

  @override
  String get settingsTextSizeLarge => 'Голям';

  @override
  String get settingsTextSizeLarger => 'По-голям';

  @override
  String get settingsLanguage => 'Език';

  @override
  String get settingsLanguageDevice => 'Език на устройството';

  @override
  String get settingsSectionSound => 'Звук и вибрация';

  @override
  String get settingsSounds => 'Звуци';

  @override
  String get settingsSoundsSubtitle =>
      'Комиксови звукови ефекти при ходове, победи и грешки.';

  @override
  String get settingsVibration => 'Вибрация';

  @override
  String get settingsVibrationSubtitle =>
      'Леко вибриране при ходове, победи и грешки.';

  @override
  String get settingsMotion => 'Движение';

  @override
  String get settingsMotionOff =>
      'Анимациите са изключени заради настройката за намалено движение на устройството ти.';

  @override
  String get settingsMotionOn =>
      'Игрите са анимирани. За да спреш анимациите, включи намаленото движение в настройките на устройството.';

  @override
  String get settingsSectionSupport => 'Помощ и информация';

  @override
  String get settingsAbout => 'Относно';

  @override
  String get settingsLicenses => 'Лицензи';

  @override
  String get settingsAboutBlurb =>
      '100 логически игри, нарисувани като комикс.';

  @override
  String get feedbackProblemTitle => 'Докладвай проблем';

  @override
  String get feedbackIdeaTitle => 'Предложи нова функция';

  @override
  String get feedbackOtherTitle => 'Изпрати отзив';

  @override
  String get feedbackProblemSubtitle =>
      'Нещо не работи, грешно е или е объркващо';

  @override
  String get feedbackIdeaSubtitle => 'Идея, с която Gamez ще стане по-забавна';

  @override
  String get feedbackOtherSubtitle => 'Всичко друго, което искаш да знаем';

  @override
  String get feedbackProblemChip => 'Проблем';

  @override
  String get feedbackIdeaChip => 'Идея';

  @override
  String get feedbackOtherChip => 'Отзив';

  @override
  String get feedbackCouldNotOpen =>
      'Сайтът не можа да се отвори. Копирай съобщението си и го постави в ikompoz.com/contact.';

  @override
  String get feedbackCopiedPasteIt =>
      'Копирано. Постави го в ikompoz.com/contact.';

  @override
  String get feedbackCopyMessage => 'Копирай съобщението';

  @override
  String get feedbackContinue => 'Напред към ikompoz.com';

  @override
  String get feedbackProblemIntro =>
      'Разкажи ни какво се обърка. Четем всеки доклад, а с ясно описание поправяме по-бързо.';

  @override
  String get feedbackIdeaIntro =>
      'Какво би направило Gamez по-добра за теб? Четем всяка идея — нова игра, ново ниво или дребна промяна.';

  @override
  String get feedbackOtherIntro =>
      'Нещо, което харесваш, не харесваш или искаш да е различно. Четем всяко съобщение.';

  @override
  String get feedbackProblemHint =>
      'Коя игра играеше, какво стана и какво очакваше да стане?';

  @override
  String get feedbackIdeaHint =>
      'Какво искаш да играеш или правиш, а още не можеш?';

  @override
  String get feedbackOtherHint => 'Твоето съобщение';

  @override
  String feedbackMinLength(int count) {
    return 'Напиши поне $count знака.';
  }

  @override
  String get feedbackPrivacyNote =>
      'Съобщението ти се отваря на нашия сайт, където добавяш име и имейл, за да отговорим. Не пиши лични данни в самото съобщение.';

  @override
  String get feedbackIncludeDetails => 'Добави технически подробности';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'Помагат да открием причината по-бързо. Нищо в тях не те идентифицира.';

  @override
  String get feedbackHideDetails => 'Скрий подробностите';

  @override
  String get feedbackSeeDetails => 'Виж какво се изпраща';

  @override
  String get feedbackProblemThanks =>
      'Докладът ти е попълнен на сайта ни. Добави там име и имейл и натисни „Изпрати“. Четем всеки и поправяме каквото можем възможно най-бързо.';

  @override
  String get feedbackIdeaThanks =>
      'Идеята ти е попълнена на сайта ни. Добави там име и имейл и натисни „Изпрати“. Всяко предложение се чете и преценява, когато планираме следващите неща.';

  @override
  String get feedbackOtherThanks =>
      'Съобщението ти е попълнено на сайта ни. Добави там име и имейл и натисни „Изпрати“ — четем всяко.';

  @override
  String get feedbackAlmostThere => 'Почти готово';

  @override
  String get feedbackYourReference => 'Твоят номер';

  @override
  String get feedbackReferenceNote =>
      'Той е в темата. Посочи го, ако ни пишеш за това съобщение.';

  @override
  String get commonCopy => 'Копирай';

  @override
  String get commonCopied => 'Копирано';

  @override
  String get commonDone => 'Готово';

  @override
  String get commonCancel => 'Отказ';

  @override
  String get commonNewGame => 'Нова игра';

  @override
  String get gameRestartTitle => 'Да започнеш нова игра?';

  @override
  String get gameRestartBody => 'Текущият ти напредък ще бъде изгубен.';

  @override
  String get gameHowToPlay => 'Как се играе';

  @override
  String get gameNewGameTooltip => 'Нова игра';

  @override
  String get gameNewPersonalBest => 'Нов личен рекорд!';

  @override
  String get howToPlayObjective => 'Цел';

  @override
  String get howToPlayTips => 'Съвети';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'Судоку';

  @override
  String get game03Name => 'Минотърсач';

  @override
  String get game04Name => 'Змия';

  @override
  String get game05Name => 'Падащи блокчета';

  @override
  String get game06Name => 'Петнайсетка';

  @override
  String get game07Name => 'Четири в редица';

  @override
  String get game08Name => 'Нонограма';

  @override
  String get game09Name => 'Познай думата';

  @override
  String get game10Name => 'Угаси лампите';

  @override
  String get game11Name => 'Разбий кода';

  @override
  String get game12Name => 'Заливане';

  @override
  String get game13Name => 'Цветопоток';

  @override
  String get game14Name => 'Сокобан';

  @override
  String get game15Name => 'Тръби';

  @override
  String get game16Name => 'Цветно ехо';

  @override
  String get game17Name => 'Намери двойките';

  @override
  String get game18Name => 'Морски бой';

  @override
  String get game19Name => 'Бесеница';

  @override
  String get game20Name => 'Търси думи';

  @override
  String get game21Name => 'Мини кръстословица';

  @override
  String get game22Name => 'Осмица';

  @override
  String get game23Name => 'Какуро';

  @override
  String get game24Name => 'Хитори';

  @override
  String get game25Name => 'Нурикабе';

  @override
  String get game26Name => 'Слидърлинк';

  @override
  String get game27Name => 'Акари';

  @override
  String get game28Name => 'Палатки';

  @override
  String get game29Name => 'Нонограмни разрези';

  @override
  String get game30Name => 'Математически кафези';

  @override
  String get game31Name => 'Буквени сметки';

  @override
  String get game32Name => 'Магически квадрат';

  @override
  String get game33Name => 'Логически елементи';

  @override
  String get game34Name => 'Ним';

  @override
  String get game35Name => 'Точки и квадрати';

  @override
  String get game36Name => 'Морски шах';

  @override
  String get game37Name => 'Гомоку';

  @override
  String get game38Name => 'Реверси';

  @override
  String get game39Name => 'Шахматни задачи';

  @override
  String get game40Name => 'Дама';

  @override
  String get game41Name => 'Маджонг пасианс';

  @override
  String get game42Name => 'Пасианс Клондайк';

  @override
  String get game43Name => 'Фрийсел';

  @override
  String get game44Name => 'Пасианс Паяк';

  @override
  String get game45Name => 'Манкала';

  @override
  String get game46Name => 'Ханойски кули';

  @override
  String get game47Name => 'Лабиринт';

  @override
  String get game48Name => 'Най-кратък път';

  @override
  String get game49Name => 'Мостове';

  @override
  String get game50Name => 'Двоичен пъзел';

  @override
  String get game51Name => 'Загадката на Айнщайн';

  @override
  String get game52Name => 'Звездна битка';

  @override
  String get game53Name => 'Термометри';

  @override
  String get game54Name => 'Бинайро';

  @override
  String get game55Name => 'Небостъргачи';

  @override
  String get game56Name => 'Футошики';

  @override
  String get game57Name => 'Хидато';

  @override
  String get game58Name => 'Нъмбрикс';

  @override
  String get game59Name => 'Калкудоку';

  @override
  String get game60Name => 'Сугуру';

  @override
  String get game61Name => 'Галактики';

  @override
  String get game62Name => 'Ин и Ян';

  @override
  String get game63Name => 'Доминоза';

  @override
  String get game64Name => 'Машу';

  @override
  String get game65Name => 'Поточе';

  @override
  String get game66Name => 'Мочикоро';

  @override
  String get game67Name => 'Шакашака';

  @override
  String get game68Name => 'Блоков пъзел';

  @override
  String get game69Name => 'Танграм';

  @override
  String get game70Name => 'Пентомино пъзел';

  @override
  String get game71Name => 'Сортирай цветове';

  @override
  String get game72Name => 'Сортирай водата';

  @override
  String get game73Name => 'Сортирай топки';

  @override
  String get game74Name => 'Солитер с щифтове';

  @override
  String get game75Name => 'Ромб с щифтове';

  @override
  String get game76Name => 'Задръстване';

  @override
  String get game77Name => 'Бягство на блока';

  @override
  String get game78Name => 'Хаос на паркинга';

  @override
  String get game79Name => 'Логически пъзел';

  @override
  String get game80Name => 'Огледален лабиринт';

  @override
  String get game81Name => 'Лазерна кутия';

  @override
  String get game82Name => 'Числов кръст';

  @override
  String get game83Name => 'Пъзел судоку';

  @override
  String get game84Name => 'Судоку със стрелки';

  @override
  String get game85Name => 'Килър судоку';

  @override
  String get game86Name => 'N дами';

  @override
  String get game87Name => 'Обход на коня';

  @override
  String get game88Name => 'Оцвети картата';

  @override
  String get game89Name => 'Ойлеров път';

  @override
  String get game90Name => 'Тройки';

  @override
  String get game91Name => 'Игра 24';

  @override
  String get game92Name => 'Целево число';

  @override
  String get game93Name => 'Познай редицата';

  @override
  String get game94Name => 'Кой е излишен?';

  @override
  String get game95Name => 'Запомни шарката';

  @override
  String get game96Name => 'Мислено въртене';

  @override
  String get game97Name => 'Тест на Струп';

  @override
  String get game98Name => 'Време за реакция';

  @override
  String get game99Name => 'Дешифровчик';

  @override
  String get game100Name => 'Наклонен лабиринт';

  @override
  String get categoryArcade => 'Аркада';

  @override
  String get categoryCard => 'Карти';

  @override
  String get categoryChess => 'Шах';

  @override
  String get categoryCognitive => 'Когнитивни';

  @override
  String get categoryDeduction => 'Дедукция';

  @override
  String get categoryFitting => 'Нареждане';

  @override
  String get categoryGraph => 'Графи';

  @override
  String get categoryJumping => 'Скокове';

  @override
  String get categoryLogic => 'Логика';

  @override
  String get categoryMatching => 'Съвпадения';

  @override
  String get categoryMath => 'Математика';

  @override
  String get categoryMemory => 'Памет';

  @override
  String get categoryNavigation => 'Навигация';

  @override
  String get categoryNumber => 'Числа';

  @override
  String get categoryOptics => 'Оптика';

  @override
  String get categoryPath => 'Пътища';

  @override
  String get categoryPattern => 'Закономерности';

  @override
  String get categoryPuzzle => 'Пъзели';

  @override
  String get categoryRotation => 'Въртене';

  @override
  String get categorySliding => 'Плъзгане';

  @override
  String get categorySorting => 'Сортиране';

  @override
  String get categorySpatial => 'Пространство';

  @override
  String get categoryStrategy => 'Стратегия';

  @override
  String get categoryToggle => 'Превключване';

  @override
  String get categoryTwoPlayer => 'Двама играчи';

  @override
  String get categoryWord => 'Думи';

  @override
  String get game01Description => 'Слей плочки до 2048.';

  @override
  String get game02Description =>
      'Попълни 1–9 без повторения в ред, колона и квадрат.';

  @override
  String get game03Description => 'Разкривай клетки и отбелязвай мини.';

  @override
  String get game04Description => 'Яж, расти и не се блъскай в себе си.';

  @override
  String get game05Description => 'Подреждай падащи тетромино и чисти редове.';

  @override
  String get game06Description => 'Подреди плочките 1–15.';

  @override
  String get game07Description => 'Пускай пулове и нареди 4 в редица.';

  @override
  String get game08Description =>
      'Запълвай клетки по числата за редове и колони.';

  @override
  String get game09Description => 'Познай дума от 5 букви с 6 опита.';

  @override
  String get game10Description => 'Превключвай лампите, докато всички угаснат.';

  @override
  String get game11Description => 'Познай тайния код от 4 цвята.';

  @override
  String get game12Description =>
      'Завладей цялата мрежа, като избираш цветове.';

  @override
  String get game13Description => 'Свържи еднаквите точки и запълни всичко.';

  @override
  String get game14Description => 'Избутай сандъците до целите.';

  @override
  String get game15Description => 'Завърти тръбите и свържи извора с края.';

  @override
  String get game16Description => 'Повтори все по-дългата поредица от цветове.';

  @override
  String get game17Description => 'Обръщай карти и намирай еднакви двойки.';

  @override
  String get game18Description => 'Потопи вражеския флот.';

  @override
  String get game19Description => 'Познай думата, преди човечето да увисне.';

  @override
  String get game20Description => 'Намери скритите думи в мрежа от букви.';

  @override
  String get game21Description => 'Реши кръстословица 5×5.';

  @override
  String get game22Description => 'Подреди 8 плочки по ред.';

  @override
  String get game23Description => 'Попълни цифри, чиито суми отговарят.';

  @override
  String get game24Description => 'Оцвети клетки и махни повторенията.';

  @override
  String get game25Description => 'Раздели мрежата на острови и море.';

  @override
  String get game26Description => 'Начертай една затворена примка по числата.';

  @override
  String get game27Description => 'Постави крушки и освети всяка бяла клетка.';

  @override
  String get game28Description =>
      'Сложи палатки до дърветата, без да се допират.';

  @override
  String get game29Description => 'Възстанови форма от 3 лентови пъзела.';

  @override
  String get game30Description => 'Попълни мрежата по сметките в кафезите.';

  @override
  String get game31Description => 'Разгадай коя буква коя цифра е.';

  @override
  String get game32Description =>
      'Подреди числата, така че сборовете да са равни.';

  @override
  String get game33Description =>
      'Проследи сигналите през AND/OR/NOT елементи.';

  @override
  String get game34Description => 'Взимай предмети хитро, за да победиш.';

  @override
  String get game35Description => 'Затваряй квадратчета и трупай точки.';

  @override
  String get game36Description => 'Нареди три в редица.';

  @override
  String get game37Description => 'Пръв свързва 5 в редица на дъска 15×15.';

  @override
  String get game38Description => 'Обръщай пуловете и завладей дъската.';

  @override
  String get game39Description => 'Реши задачи мат в 1 и мат в 2 хода.';

  @override
  String get game40Description => 'Вземи всички пулове на противника.';

  @override
  String get game41Description => 'Махай еднакви свободни двойки плочки.';

  @override
  String get game42Description => 'Нареди четирите бои от асо до поп.';

  @override
  String get game43Description =>
      'Прибери всички карти с четири свободни клетки.';

  @override
  String get game44Description => 'Нареждай и махай пълни поредици от боя.';

  @override
  String get game45Description => 'Сей камъчета и пълни склада си.';

  @override
  String get game46Description => 'Премести кулата от дискове на друго колче.';

  @override
  String get game47Description => 'Намери пътя в генериран лабиринт.';

  @override
  String get game48Description =>
      'Гледай как BFS и A* намират най-краткия път.';

  @override
  String get game49Description => 'Свържи островите с точния брой мостове.';

  @override
  String get game50Description =>
      'Попълни 0 и 1 с равновесие и без повторения.';

  @override
  String get game51Description => 'Разбери по подсказките кой има рибата.';

  @override
  String get game52Description => 'Сложи по 2 звезди в ред, колона и област.';

  @override
  String get game53Description => 'Напълни термометрите по числата.';

  @override
  String get game54Description => 'Двоичен пъзел 6×6 с правила за равновесие.';

  @override
  String get game55Description => 'Подреди височини по видимостта от края.';

  @override
  String get game56Description =>
      'Попълни цифри според знаците за неравенство.';

  @override
  String get game57Description => 'Редици числа, съседни и по диагонал.';

  @override
  String get game58Description => 'Редици числа, съседни само по страна.';

  @override
  String get game59Description => 'Сметки в кафези без повторени цифри.';

  @override
  String get game60Description => 'Числа 1–N в областите, без еднакви до тях.';

  @override
  String get game61Description => 'Прави симетрични области около точките.';

  @override
  String get game62Description =>
      'Оцветявай черно и бяло, без да делиш цветовете.';

  @override
  String get game63Description => 'Открий скритите домина в мрежа с числа.';

  @override
  String get game64Description =>
      'Начертай примка според белите и черните кръгове.';

  @override
  String get game65Description => 'Потъмнявай клетки по числата в ъглите.';

  @override
  String get game66Description =>
      'Потъмнявай правоъгълни острови с по едно число.';

  @override
  String get game67Description =>
      'Слагай триъгълници, за да стават бели кутии.';

  @override
  String get game68Description =>
      'Влачи блокчета и пълни линии на дъска 10×10.';

  @override
  String get game69Description => 'Подреди 7 фигури, за да запълниш силует.';

  @override
  String get game70Description => 'Събери 12-те пентомина в правоъгълник.';

  @override
  String get game71Description =>
      'Преливай, докато всяка епруветка е с един цвят.';

  @override
  String get game72Description => 'Сортирай цветна вода в епруветки по 4 дяла.';

  @override
  String get game73Description => 'Мести топки и сортирай тръбите по цвят.';

  @override
  String get game74Description =>
      'Прескачай щифтове, докато остане един в средата.';

  @override
  String get game75Description => 'Солитер с щифтове на ромбовидна дъска.';

  @override
  String get game76Description => 'Плъзгай колите и изкарай червената.';

  @override
  String get game77Description => 'Плъзгай блоковете и освободи изхода.';

  @override
  String get game78Description => 'Изкарай колите от паркинга.';

  @override
  String get game79Description => 'Върти плочките, докато ръбовете съвпаднат.';

  @override
  String get game80Description =>
      'Слагай огледала и насочвай лазера към целите.';

  @override
  String get game81Description => 'Открий скритите огледала по лазерните лъчи.';

  @override
  String get game82Description => 'Зачеркни числа до уникални редове и суми.';

  @override
  String get game83Description => 'Судоку с неправилни пъзелни области.';

  @override
  String get game84Description => 'Судоку със суми по стрелки в кръг.';

  @override
  String get game85Description => 'Судоку със суми в кафези.';

  @override
  String get game86Description => 'Постави N дами, без да се бият една друга.';

  @override
  String get game87Description => 'Посети всяка клетка веднъж с коня.';

  @override
  String get game88Description => 'Оцвети карта с 4 цвята без еднакви съседи.';

  @override
  String get game89Description =>
      'Начертай всички линии веднъж, без да вдигаш.';

  @override
  String get game90Description =>
      'Намери 3 карти с еднакви или различни белези.';

  @override
  String get game91Description => 'Получи 24 от 4 числа с четирите действия.';

  @override
  String get game92Description => 'Комбинирай 6 числа до трицифрена цел.';

  @override
  String get game93Description => 'Познай следващото число в редицата.';

  @override
  String get game94Description => 'Докосни това, което не е на мястото си.';

  @override
  String get game95Description => 'Запомни и повтори шарка по точки.';

  @override
  String get game96Description => 'Познай правилно завъртяната фигура.';

  @override
  String get game97Description => 'Докосни цвета на буквите, не думата.';

  @override
  String get game98Description => 'Докосни светлината колкото може по-бързо.';

  @override
  String get game99Description => 'Разгадай фрази с разменени букви.';

  @override
  String get game100Description => 'Търкаляй топче през лабиринт с плъзгане.';

  @override
  String get commonScore => 'Точки';

  @override
  String get commonBest => 'Рекорд';

  @override
  String get commonKeepPlaying => 'Продължи играта';

  @override
  String get commonNoMovesLeft => 'Няма повече ходове';

  @override
  String commonFinalScore(Object score) {
    return 'Краен резултат: $score';
  }

  @override
  String get commonBoardSize => 'Размер на дъската';

  @override
  String get commonDifficulty => 'Трудност';

  @override
  String get commonEasy => 'Лесно';

  @override
  String get commonMedium => 'Средно';

  @override
  String get commonHard => 'Трудно';

  @override
  String get commonTime => 'Време';

  @override
  String get commonMoves => 'Ходове';

  @override
  String get commonLevel => 'Ниво';

  @override
  String get commonPause => 'Пауза';

  @override
  String get commonPlay => 'Играй';

  @override
  String get commonStart => 'Старт';

  @override
  String get commonGameOver => 'Край на играта';

  @override
  String get commonYouWin => 'Ти печелиш!';

  @override
  String get commonDrawBoardFull => 'Равенство — дъската е пълна';

  @override
  String commonCellAt(Object row, Object col) {
    return 'Ред $row, колона $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'празна';

  @override
  String commonSolvedInTime(Object time) {
    return 'Решено за $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Решено с $count хода',
      one: 'Решено с $count ход',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'Покажи подсказка';

  @override
  String get commonRetryPuzzle => 'Опитай пъзела отново';

  @override
  String get commonErase => 'Изтрий';

  @override
  String get commonDelete => 'Изтрий';

  @override
  String get commonYou => 'Ти';

  @override
  String get commonAi => 'ИИ';

  @override
  String get commonAiDifficulty => 'Ниво на ИИ';

  @override
  String get commonAiThinking => 'ИИ мисли…';

  @override
  String get commonTapNewGame => 'Натисни „Нова игра“, за да играеш пак.';

  @override
  String get commonMistakes => 'Грешки';

  @override
  String get commonSolved => 'Решени';

  @override
  String get commonStreak => 'Серия';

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
    return '$size×$size — по-лесно';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — по-трудно';
  }

  @override
  String get g01Objective =>
      'Сливай плочки, докато получиш плочка със стойност 2048.';

  @override
  String get g01Rule1 =>
      'Плъзни с пръст (или ползвай стрелките), за да преместиш всички плочки в една посока.';

  @override
  String get g01Rule2 =>
      'Две плочки с еднакво число се сливат в една с двойна стойност.';

  @override
  String get g01Rule3 =>
      'След всеки ход, който променя дъската, се появява нова 2 или 4.';

  @override
  String get g01Rule4 =>
      'Играта свършва, когато дъската е пълна и няма какво да се слее.';

  @override
  String get g01Tip1 =>
      'Дръж най-голямата плочка в ъгъл и подреждай редица към нея.';

  @override
  String get g01Tip2 =>
      'Не плъзгай в посока, която ще отмести най-голямата ти плочка.';

  @override
  String g01Reached(Object tile) {
    return 'Стигна до $tile!';
  }

  @override
  String get g01KeepGoing => 'Продължи за по-висок резултат.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size до $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size до $target — по-трудно';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size до $target — по-просторно';
  }

  @override
  String get g01Footer => 'Плъзни, за да местиш плочките.';

  @override
  String get g02Objective =>
      'Попълни всяка празна клетка, така че всеки ред, колона и квадрат 3×3 да съдържат цифрите от 1 до 9 точно веднъж.';

  @override
  String get g02Rule1 =>
      'Докосни клетка, за да я избереш, после докосни цифра, за да я впишеш.';

  @override
  String get g02Rule2 =>
      'Докосни същата цифра отново — или клавиша за триене — за да изчистиш клетка.';

  @override
  String get g02Rule3 =>
      'Началните числа са с удебелен шрифт и не могат да се променят.';

  @override
  String get g02Rule4 =>
      'Повторените цифри се открояват, за да забележиш лесно грешките.';

  @override
  String get g02Tip1 =>
      'Търси редове, колони или квадрати, в които вече има осем цифри.';

  @override
  String get g02Tip2 =>
      'Ползвай подсказка, ако заседнеш — тя попълва правилно една клетка.';

  @override
  String get g02RevealCell => 'Разкрий клетка';

  @override
  String g02CellsLeft(Object count) {
    return 'Остават: $count';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ползвани $count подсказки — реши без подсказки за рекорд.',
      one: 'Ползвана $count подсказка — реши без подсказки за рекорд.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => 'Разкрий всяка клетка, под която няма мина.';

  @override
  String get g03Rule1 =>
      'Докосни клетка, за да я разкриеш. Първото докосване винаги е безопасно.';

  @override
  String get g03Rule2 =>
      'Числото показва колко мини са в съседство с клетката.';

  @override
  String get g03Rule3 =>
      'Задръж клетка, за да сложиш флаг на предполагаема мина.';

  @override
  String get g03Rule4 =>
      'Докосни разкрито число, чиито мини са отбелязани с флаг, за да отвориш останалите клетки.';

  @override
  String get g03Rule5 => 'Ако разкриеш мина, рундът свършва.';

  @override
  String get g03Tip1 =>
      'Започни от средата — първото докосване винаги отваря цяла област.';

  @override
  String get g03Tip2 =>
      'Ако „1“ докосва точно една скрита клетка, тази клетка е мина.';

  @override
  String g03ClearedIn(Object time) {
    return 'Изчистено за $time';
  }

  @override
  String get g03HitMine => 'Настъпи мина';

  @override
  String get g03MinesShown => 'Останалите мини са показани в червено.';

  @override
  String get g03Mines => 'Мини';

  @override
  String get g03Reveal => 'Разкрий';

  @override
  String get g03Flag => 'Флаг';

  @override
  String get g03Flagged => 'с флаг';

  @override
  String get g03Hidden => 'скрита';

  @override
  String get g03Mine => 'мина';

  @override
  String get g04Objective =>
      'Изяж колкото може повече храна, без да се блъснеш.';

  @override
  String get g04Rule1 =>
      'Плъзни с пръст или ползвай стрелките, за да управляваш змията.';

  @override
  String get g04Rule2 => 'Всяко парче храна носи 10 точки и удължава змията.';

  @override
  String get g04Rule3 => 'Колкото по-дълга е змията, толкова по-бърза.';

  @override
  String get g04Rule4 => 'Удар в стена или в собственото ти тяло слага край.';

  @override
  String get g04Tip1 =>
      'Спокойно следвай опашката си — тя се отмества от пътя.';

  @override
  String get g04Tip2 =>
      'В началото се дръж към краищата и остави средата свободна.';

  @override
  String get g04Perfect => 'Перфектна игра — запълни дъската!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'Дължина $length · Точки $score';
  }

  @override
  String get g04Length => 'Дължина';

  @override
  String get g04FooterRunning => 'Плъзни, за да завиеш.';

  @override
  String get g04FooterIdle => 'Плъзни или натисни „Играй“, за да започнеш.';

  @override
  String get g05Objective =>
      'Изчисти колкото може повече редове, преди купчината да стигне горе.';

  @override
  String get g05Rule1 =>
      'Плъзни наляво или надясно, за да местиш падащата фигура; докосни, за да я завъртиш.';

  @override
  String get g05Rule2 => 'Плъзни надолу, за да пуснеш фигурата веднага.';

  @override
  String get g05Rule3 =>
      'Запълни цял ред, за да го изчистиш и да спечелиш точки.';

  @override
  String get g05Rule4 => 'Няколко реда наведнъж носят много повече точки.';

  @override
  String get g05Rule5 =>
      'На всеки десет реда нивото се вдига и фигурите падат по-бързо.';

  @override
  String get g05Tip1 => 'Бледият контур показва къде ще падне фигурата.';

  @override
  String get g05Tip2 =>
      'Задръж фигура, която още не можеш да поставиш, и я върни по-късно.';

  @override
  String get g05Tip3 =>
      'Остави една колона свободна за дълга фигура и изчисти четири реда наведнъж.';

  @override
  String get g05Lines => 'Редове';

  @override
  String get g05ToppedOut => 'Купчината стигна горе';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return 'Редове: $lines · Ниво: $level';
  }

  @override
  String get g05FieldRunning =>
      'Игрално поле. Докосни за завъртане; плъзни за местене или пускане.';

  @override
  String get g05FieldIdle => 'Игрално поле. Докосни за старт.';

  @override
  String get g05Hold => 'Задръж';

  @override
  String get g05Next => 'Следваща';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: празно';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: фигура $piece';
  }

  @override
  String get g05MoveLeft => 'Наляво';

  @override
  String get g05Rotate => 'Завърти';

  @override
  String get g05HardDrop => 'Пусни веднага';

  @override
  String get g05MoveRight => 'Надясно';

  @override
  String get g06Objective =>
      'Плъзгай плочките, докато се наредят от 1 до 15, с празното място накрая.';

  @override
  String get g06Rule1 =>
      'Докосни плочка в същия ред или колона като празното място.';

  @override
  String get g06Rule2 =>
      'Всички плочки между избраната и празното място се плъзгат наведнъж.';

  @override
  String get g06Rule3 => 'Плочките, които вече са на мястото си, са откроени.';

  @override
  String get g06Tip1 =>
      'Нареди първо горния ред, после лявата колона и продължи навътре.';

  @override
  String get g06Tip2 => 'Всяка раздадена дъска със сигурност е решима.';

  @override
  String get g06Placed => 'На място';

  @override
  String get g06Footer => 'Докосни повдигната плочка, за да я плъзнеш.';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return 'Плочка $value, ред $row, колона $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return 'Плочка $value, ред $row, колона $col, може да се мести';
  }

  @override
  String get g07Objective => 'Нареди четири свои пула в редица преди ИИ.';

  @override
  String get g07Rule1 => 'Докосни колона, за да пуснеш пул в нея.';

  @override
  String get g07Rule2 => 'Пуловете се трупат отдолу нагоре.';

  @override
  String get g07Rule3 =>
      'Печелят четири в редица — хоризонтално, вертикално или по диагонал.';

  @override
  String get g07Rule4 => 'Ако дъската се запълни без линия, е равенство.';

  @override
  String get g07Tip1 => 'Средната колона участва в най-много печеливши линии.';

  @override
  String get g07Tip2 => 'Търси ход, който ти дава две заплахи наведнъж.';

  @override
  String get g07FourInRow => 'Четири в редица.';

  @override
  String get g07AiWins => 'ИИ печели';

  @override
  String get g07TryCentre => 'Следващия път опитай средната колона.';

  @override
  String get g07YourTurn => 'Твой ред — докосни колона, за да пуснеш пул.';

  @override
  String g07ColumnDrop(Object col) {
    return 'Колона $col, докосни за пускане';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'Колона $col, пълна';
  }

  @override
  String get g08Objective =>
      'Запълни клетките, които образуват скритата картинка.';

  @override
  String get g08Rule1 =>
      'Числата до ред или колона са поредиците от запълнени клетки по ред.';

  @override
  String get g08Rule2 =>
      'Указание „3 1“ значи три запълнени, поне една празнина, после една запълнена.';

  @override
  String get g08Rule3 =>
      'Докосни клетка, за да я запълниш; докосни пак, за да я изчистиш.';

  @override
  String get g08Rule4 =>
      'Ползвай режима с кръстчета, за да отбелязваш празните клетки.';

  @override
  String get g08Rule5 => 'Указанието избледнява, щом линията му отговаря.';

  @override
  String get g08Tip1 =>
      'Започни с най-дългите поредици — те имат най-малко възможни места.';

  @override
  String get g08Tip2 =>
      'Всеки пъзел се решава с логика; никога не се налага да гадаеш.';

  @override
  String get g08ClearMarks => 'Изчисти отметките';

  @override
  String get g08Left => 'Остават';

  @override
  String get g08Complete => 'Картината готова!';

  @override
  String get g08NoMistakes => 'Решено без нито една грешка.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count грешки по пътя.',
      one: '$count грешка по пътя.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'Запълни';

  @override
  String get g08Cross => 'Кръстче';

  @override
  String get g08Filled => 'запълнена';

  @override
  String get g08Crossed => 'зачеркната';

  @override
  String get g09Objective =>
      'Познай скритата дума от пет букви в рамките на шест опита.';

  @override
  String get g09Rule1 =>
      'Напиши дума от пет букви и натисни Enter, за да я изпратиш.';

  @override
  String get g09Rule2 =>
      'Зелена плочка значи, че буквата е вярна и на правилното място.';

  @override
  String get g09Rule3 =>
      'Жълта плочка значи, че буквата е в думата, но на друго място.';

  @override
  String get g09Rule4 => 'Сива плочка значи, че буквата изобщо не е в думата.';

  @override
  String get g09Rule5 =>
      'Клавиатурата се оцветява, докато научаваш повече за всяка буква.';

  @override
  String get g09Rule6 =>
      'Труден режим (пламъчето, преди първия опит): трябва да ползваш всяка получена подсказка — зелените букви остават на място, жълтите трябва да присъстват.';

  @override
  String get g09Tip1 => 'Започни с дума с много гласни и чести съгласни.';

  @override
  String get g09Tip2 =>
      'Повторена буква получава само толкова оцветявания, колкото пъти я има в отговора.';

  @override
  String get g09HardOn => 'Труден режим: подсказките са задължителни';

  @override
  String get g09HardOff => 'Трудният режим е изключен';

  @override
  String get g09TooShort => 'Няма достатъчно букви';

  @override
  String get g09NotAWord => 'Не е в списъка с думи';

  @override
  String get g09RoundOver => 'Рундът приключи';

  @override
  String get g09UseHints => 'Ползвай подсказките';

  @override
  String g09MustPlace(Object position, Object letter) {
    return 'Буква $position трябва да е $letter.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'Опитът трябва да съдържа $letter.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Решено с $count опита',
      one: 'Решено с $count опит',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'Серия: $count';
  }

  @override
  String get g09NextWord => 'Следваща дума';

  @override
  String g09WordWas(Object word) {
    return 'Думата беше $word';
  }

  @override
  String get g09StreakReset => 'Серията ти се нулира.';

  @override
  String get g09TryAnother => 'Опитай друга';

  @override
  String get g09HardModeOnTooltip => 'Труден режим е включен';

  @override
  String get g09HardModeTooltip => 'Труден режим (преди първия опит)';

  @override
  String get g09Tries => 'Опити';

  @override
  String get g09Correct => 'вярна';

  @override
  String get g09WrongPlace => 'грешно място';

  @override
  String get g09NotInWord => 'не е в думата';

  @override
  String get g09NotSubmitted => 'неизпратена';

  @override
  String get g09Enter => 'ENTER';

  @override
  String get g10Objective => 'Угаси всички лампи.';

  @override
  String get g10Rule1 =>
      'Докосването на лампа я превключва заедно с четирите ѝ съседни.';

  @override
  String get g10Rule2 => 'Съседите по диагонал не се променят.';

  @override
  String get g10Rule3 =>
      'Двойно натискане на една лампа връща всичко, както е било.';

  @override
  String get g10Rule4 => 'Всеки раздаден пъзел е решим.';

  @override
  String get g10Tip1 =>
      'Работи отгоре надолу: изчисти горния ред, после ползвай реда под него.';

  @override
  String get g10Tip2 =>
      'Редът няма значение — важно е само кои лампи натискаш и колко пъти.';

  @override
  String get g10Lit => 'Светещи';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Всички лампи угаснаха с $count хода',
      one: 'Всички лампи угаснаха с $count ход',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'Докосни лампа, за да превключиш нея и съседите ѝ.';

  @override
  String get g10On => 'свети';

  @override
  String get g10Off => 'угасена';

  @override
  String get commonColorBlue => 'Син';

  @override
  String get commonColorYellow => 'Жълт';

  @override
  String get commonColorGreen => 'Зелен';

  @override
  String get commonColorRed => 'Червен';

  @override
  String get commonColorPurple => 'Лилав';

  @override
  String get commonColorCyan => 'Циан';

  @override
  String get commonColorPink => 'Розов';

  @override
  String get commonColorOrange => 'Оранжев';

  @override
  String get commonColorLime => 'Лайм';

  @override
  String get commonColorNavy => 'Тъмносин';

  @override
  String get commonNormal => 'Нормално';

  @override
  String get commonUndo => 'Отмени';

  @override
  String get commonRestart => 'Отначало';

  @override
  String get commonNewPuzzle => 'Нов пъзел';

  @override
  String get commonNextPuzzle => 'Следващ пъзел';

  @override
  String get commonNextLevel => 'Следващо ниво';

  @override
  String get commonPlayAgain => 'Играй пак';

  @override
  String get commonChooseLevel => 'Избери ниво';

  @override
  String get commonPairs => 'Двойки';

  @override
  String get commonFound => 'Намерени';

  @override
  String get commonWins => 'Победи';

  @override
  String commonBestTime(Object time) {
    return 'Най-добро време: $time';
  }

  @override
  String get commonOutOfMoves => 'Няма ходове';

  @override
  String get commonDirUp => 'нагоре';

  @override
  String get commonDirDown => 'надолу';

  @override
  String get commonDirLeft => 'наляво';

  @override
  String get commonDirRight => 'надясно';

  @override
  String get g11Objective =>
      'Открий скрития код от четири цвята в рамките на десет опита.';

  @override
  String get g11Rule1 =>
      'Докосни гнездо, за да го избереш, после докосни цвят, за да го поставиш.';

  @override
  String get g11Rule2 => 'Изпрати, щом и четирите гнезда са запълнени.';

  @override
  String get g11Rule3 => 'Плътно щифтче значи верен цвят на верното място.';

  @override
  String get g11Rule4 => 'Кухо щифтче значи верен цвят на грешно място.';

  @override
  String get g11Rule5 =>
      'Позициите на щифтчетата не показват за кое гнездо се отнасят.';

  @override
  String get g11Tip1 =>
      'Първо провери кои цветове изобщо участват, после ги подреди.';

  @override
  String get g11Tip2 =>
      'Подсказката попълва опит, който отговаря на всичко, което вече знаеш.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · цветове: $colors';
  }

  @override
  String get g11SuggestGuess => 'Предложи опит';

  @override
  String get g11Tries => 'Опити';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Разбит с $count опита',
      one: 'Разбит с $count опит',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'Няма повече опити';

  @override
  String g11CodeWas(Object code) {
    return 'Кодът беше $code.';
  }

  @override
  String get g11EmptySlot => 'Празно гнездо';

  @override
  String get g11FilledSlot => 'Заето гнездо';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return 'Точни: $exact, разместени: $misplaced';
  }

  @override
  String get g11Submit => 'Изпрати опита';

  @override
  String get g12Objective =>
      'Залей цялата дъска с един цвят, преди ходовете да свършат.';

  @override
  String get g12Rule1 => 'Твоята област започва от горния ляв ъгъл.';

  @override
  String get g12Rule2 => 'Избери цвят, за да пребоядисаш цялата си област.';

  @override
  String get g12Rule3 =>
      'Всички допиращи се клетки с този цвят се присъединяват към областта ти.';

  @override
  String get g12Rule4 =>
      'Клетките се свързват само нагоре, надолу, наляво и надясно — никога по диагонал.';

  @override
  String get g12Tip1 =>
      'Всяко цветно квадратче показва колко клетки ще спечелиш с него.';

  @override
  String get g12Tip2 =>
      'Най-голямата незабавна печалба не винаги е най-добрият ход в дългосрочен план.';

  @override
  String get g12PlayBestMove => 'Изиграй най-добрия ход';

  @override
  String get g12Claimed => 'Завладени';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залято с $count хода',
      one: 'Залято с $count ход',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return 'Резерв: $count.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return 'Завладени $percent%.';
  }

  @override
  String get g12CurrentColour => 'Текущ цвят';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Печели $count клетки',
      one: 'Печели $count клетка',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective =>
      'Свържи всяка двойка еднакви точки и запълни всяка клетка.';

  @override
  String get g13Rule1 =>
      'Прекарай пръст от едната точка до другата от двойката, за да начертаеш тръба.';

  @override
  String get g13Rule2 =>
      'Тръбите не могат да се пресичат — минеш ли през друга тръба, тя се прекъсва.';

  @override
  String get g13Rule3 =>
      'Върни пръста си по тръбата, за да изтриеш част от нея.';

  @override
  String get g13Rule4 => 'Пъзелът е решен само когато всяка клетка е покрита.';

  @override
  String get g13Tip1 =>
      'Започни с точките в ъглите и по краищата — пътищата им са по-малко.';

  @override
  String get g13Tip2 =>
      'Ако до клетка може да стигне само един цвят, той трябва да мине през нея.';

  @override
  String get g13ClearAll => 'Изтрий всички тръби';

  @override
  String get g13Filled => 'Запълнени';

  @override
  String get g13Won => 'Всички тръби са свързани';

  @override
  String g13WonDetail(Object count) {
    return 'Дъската е запълнена с $count цвята.';
  }

  @override
  String get g13Hint => 'Плъзни от точка до еднаквата на нея.';

  @override
  String get g14Objective => 'Избутай всеки сандък върху отбелязана цел.';

  @override
  String get g14Rule1 => 'Плъзни с пръст или ползвай стрелките, за да ходиш.';

  @override
  String get g14Rule2 => 'Ако тръгнеш към сандък, го избутваш с една клетка.';

  @override
  String get g14Rule3 =>
      'Можеш само да буташ, никога да дърпаш, и то по един сандък.';

  @override
  String get g14Rule4 =>
      'Сандък със стени от две съседни страни никога повече не може да се премести.';

  @override
  String get g14Tip1 =>
      'Избутаните в ъгъл сандъци засядат; играта ще те предупреди.';

  @override
  String get g14Tip2 =>
      'Отменяй смело — да планираш напред е по-добре от гадаене.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Нивото е преминато с $count хода',
      one: 'Нивото е преминато с $count ход',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count избутвания.',
      one: '$count избутване.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'Сандък е заседнал в ъгъл';

  @override
  String get g14StuckDetail => 'Отмени или започни нивото отначало.';

  @override
  String get g14Boxes => 'Сандъци';

  @override
  String get g14Done => 'Готови';

  @override
  String get g14Wall => 'стена';

  @override
  String get g14You => 'ти';

  @override
  String get g14YouOnGoal => 'ти, върху цел';

  @override
  String get g14Box => 'сандък';

  @override
  String get g14BoxOnGoal => 'сандък, върху цел';

  @override
  String get g14Goal => 'цел';

  @override
  String get g14Floor => 'под';

  @override
  String get g14LevelFirstSteps => 'Първи стъпки';

  @override
  String get g14LevelTwoBoxes => 'Два сандъка';

  @override
  String get g14LevelCornerStore => 'Магазинът на ъгъла';

  @override
  String get g14LevelSideBySide => 'Един до друг';

  @override
  String get g14LevelCorridor => 'Коридорът';

  @override
  String get g14LevelCrossing => 'Кръстовище';

  @override
  String get g14LevelThreeInARow => 'Три в редица';

  @override
  String get g14LevelAroundTheBlock => 'Около квартала';

  @override
  String get g14LevelPantry => 'Килерът';

  @override
  String get g14LevelZigZag => 'Зигзаг';

  @override
  String get g14LevelFourCorners => 'Четири ъгъла';

  @override
  String get g14LevelWarehouse => 'Складът';

  @override
  String get g15Objective =>
      'Завърти тръбите, така че всяка плочка да е свързана с извора.';

  @override
  String get g15Rule1 =>
      'Докосни плочка, за да я завъртиш на четвърт оборот по часовниковата стрелка.';

  @override
  String get g15Rule2 => 'Водата тече от горния ляв ъгъл.';

  @override
  String get g15Rule3 => 'Пълните тръби са откроени; сухите остават бледи.';

  @override
  String get g15Rule4 =>
      'Пъзелът е решен, когато водата стига до всяка плочка и няма отворени тръби.';

  @override
  String get g15Tip1 =>
      'Работи навън от извора — захранената плочка вече е наред.';

  @override
  String get g15Tip2 =>
      'Ъгловите и крайните плочки имат по-малко възможни положения.';

  @override
  String get g15FixTile => 'Оправи една плочка';

  @override
  String get g15Turns => 'Обороти';

  @override
  String get g15Fed => 'С вода';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Мрежата е готова с $count завъртания',
      one: 'Мрежата е готова с $count завъртане',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'Докосни плочка, за да я завъртиш.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'отворена $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'извор, отворен $sides, $state';
  }

  @override
  String get g15Flowing => 'с вода';

  @override
  String get g15Dry => 'суха';

  @override
  String get g16Objective =>
      'Повтори поредицата от цветове. Тя расте с един всеки рунд.';

  @override
  String get g16Rule1 => 'Гледай как бутоните светват един след друг.';

  @override
  String get g16Rule2 => 'Докосни ги в същия ред.';

  @override
  String get g16Rule3 => 'Един грешен бутон слага край.';

  @override
  String get g16Rule4 => 'Поредицата се ускорява на всеки пет рунда.';

  @override
  String get g16Tip1 =>
      'Казвай цветовете на глас — звукът се помни по-лесно от гледката.';

  @override
  String get g16Tip2 =>
      'Раздели дългите поредици на двойки, вместо да помниш списък.';

  @override
  String get g16PressStart => 'Натисни „Старт“, за да играеш';

  @override
  String get g16Watch => 'Гледай поредицата…';

  @override
  String g16YourTurn(Object count) {
    return 'Твой ред — остават $count';
  }

  @override
  String g16Reached(Object level) {
    return 'Стигна до ниво $level';
  }

  @override
  String g16Lit(Object color) {
    return '$color, свети';
  }

  @override
  String get g17Objective =>
      'Намери всички двойки с възможно най-малко ходове.';

  @override
  String get g17Rule1 => 'Докосни карта, за да я обърнеш.';

  @override
  String get g17Rule2 => 'Обърни две карти: ако съвпадат, остават отворени.';

  @override
  String get g17Rule3 => 'Ако не съвпадат, и двете се обръщат обратно.';

  @override
  String get g17Rule4 => 'Един ход е една обърната двойка карти.';

  @override
  String get g17Tip1 =>
      'Работи по един ъгъл — мястото се помни по-лесно от символа.';

  @override
  String get g17Tip2 =>
      'Когато обърнеш нова карта, кажи си каква е и къде стои.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Всички двойки намерени с $count хода · $time',
      one: 'Всички двойки намерени с $count ход · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'Ново раздаване';

  @override
  String get g17Hint => 'Докосни две карти, за да намериш двойка.';

  @override
  String get g17Matched => 'намерена';

  @override
  String get g17FaceUp => 'отворена';

  @override
  String get g17FaceDown => 'обърната';

  @override
  String g17Card(Object number, Object state) {
    return 'Карта $number, $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return 'Карта $number, $state, символ $symbol';
  }

  @override
  String get g18Objective =>
      'Потопи всичките пет вражески кораба, преди компютърът да потопи твоите.';

  @override
  String get g18Rule1 => 'Докосни клетка от вражеската мрежа, за да стреляш.';

  @override
  String get g18Rule2 =>
      'Червена клетка значи попадение, бледа точка — пропуск.';

  @override
  String get g18Rule3 => 'Корабите са дълги 5, 4, 3, 3 и 2 клетки.';

  @override
  String get g18Rule4 =>
      'Компютърът отвръща на огъня след всеки твой изстрел. От менюто избираш колко добре се цели: на „Лесно“ стреля наслуки, на „Нормално“ търси около попадението, на „Трудно“ се цели там, където още може да са корабите ти.';

  @override
  String get g18Tip1 =>
      'Обхождай по диагонална решетка — никой кораб не може да се скрие.';

  @override
  String get g18Tip2 =>
      'След попадение обхождай реда и колоната, за да намериш останалото.';

  @override
  String get g18FirstShot => 'Направи първия си изстрел.';

  @override
  String get g18YouSank => 'Потопи вражески кораб!';

  @override
  String get g18Hit => 'Попадение!';

  @override
  String get g18Miss => 'Пропуск.';

  @override
  String g18TheySank(Object event) {
    return '$event Потопиха един твой кораб.';
  }

  @override
  String get g18Opponent => 'Противник';

  @override
  String get g18AiEasy => 'Лесно — стреля наслуки';

  @override
  String get g18AiNormal => 'Нормално — търси след попадение';

  @override
  String get g18AiHard => 'Трудно — цели се, където има място';

  @override
  String get g18Shots => 'Изстрели';

  @override
  String get g18Enemy => 'Враг';

  @override
  String get g18Yours => 'Твои';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вражеският флот е унищожен с $count изстрела',
      one: 'Вражеският флот е унищожен с $count изстрел',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'Флотът ти е потопен';

  @override
  String get g18NewBattle => 'Нова битка';

  @override
  String get g18EnemyWaters => 'Вражески води';

  @override
  String get g18TapToFire => 'Докосни, за да стреляш';

  @override
  String get g18YourFleet => 'Твоят флот';

  @override
  String get g18IncomingFire => 'Вражески огън';

  @override
  String get g18HitCell => 'попадение';

  @override
  String g18HitSunk(Object ship) {
    return 'попадение, $ship потъна';
  }

  @override
  String get g18MissCell => 'пропуск';

  @override
  String get g18Unknown => 'неизвестна';

  @override
  String get g18Carrier => 'Самолетоносач';

  @override
  String get g18Battleship => 'Линкор';

  @override
  String get g18Cruiser => 'Крайцер';

  @override
  String get g18Submarine => 'Подводница';

  @override
  String get g18Destroyer => 'Разрушител';

  @override
  String get g19Objective => 'Познай скритата дума буква по буква.';

  @override
  String get g19Rule1 => 'Докосни буква, за да я предположиш.';

  @override
  String get g19Rule2 =>
      'Верните букви се разкриват навсякъде, където се срещат.';

  @override
  String get g19Rule3 =>
      'Всяка грешна буква дорисува още една част от фигурата.';

  @override
  String get g19Rule4 => 'След шест грешни опита рундът е загубен.';

  @override
  String get g19Tip1 => 'Започни с гласните — всяка дума има поне една.';

  @override
  String get g19Tip2 =>
      'Категорията е истинска подсказка; ползвай я, за да стесниш кръга.';

  @override
  String get g19WordLength => 'Дължина на думата';

  @override
  String get g19AnyLength => 'Всякаква дължина';

  @override
  String get g19Easy => 'Лесно — 8 букви или повече';

  @override
  String get g19Medium => 'Средно — 7 букви';

  @override
  String get g19Hard => 'Трудно — 6 букви или по-малко';

  @override
  String get g19Lives => 'Животи';

  @override
  String g19YouGot(Object word) {
    return 'Позна „$word“';
  }

  @override
  String g19WordWas(Object word) {
    return 'Думата беше „$word“';
  }

  @override
  String get g19NextWord => 'Следваща дума';

  @override
  String g19WordLabel(Object letters) {
    return 'Дума: $letters';
  }

  @override
  String get g19Blank => 'празна';

  @override
  String get g19NotTried => 'неизпробвана';

  @override
  String get g19Correct => 'вярна';

  @override
  String get g19Wrong => 'грешна';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return 'Грешни опити: $count от $max';
  }

  @override
  String get g19TopicAnimals => 'Животни';

  @override
  String get g19TopicFood => 'Храна и напитки';

  @override
  String get g19TopicPlaces => 'Места';

  @override
  String get g19TopicScience => 'Наука';

  @override
  String get g19TopicSport => 'Спорт и игри';

  @override
  String get g19TopicArt => 'Музика и изкуство';

  @override
  String get g19TopicEveryday => 'Всекидневие';

  @override
  String get g20Objective => 'Намери всяка скрита дума в мрежата от букви.';

  @override
  String get g20Rule1 =>
      'Думите са във всяка посока, включително наобратно и по диагонал — освен на „Лесно“, където са само отляво надясно или отгоре надолу.';

  @override
  String get g20Rule2 =>
      'Избери от менюто „Лесно“ (10×10), „Нормално“ (12×12) или „Трудно“ (14×14).';

  @override
  String get g20Rule3 =>
      'Плъзни от първата буква до последната, за да отбележиш дума.';

  @override
  String get g20Rule4 =>
      'Намерените думи се открояват и се зачеркват от списъка.';

  @override
  String get g20Rule5 => 'Пъзелът е готов, когато всички думи са намерени.';

  @override
  String get g20Tip1 =>
      'Първо търси редките букви — те бързо стесняват нещата.';

  @override
  String get g20Tip2 => 'Провери диагоналите; те се пропускат най-лесно.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size, думи: $count';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size, думи: $count, само напред';
  }

  @override
  String g20Won(Object time) {
    return 'Всички думи намерени за $time';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, намерена';
  }

  @override
  String get commonConflict => 'конфликт';

  @override
  String commonDigit(Object digit) {
    return 'Цифра $digit';
  }

  @override
  String get commonNewBoard => 'Нова дъска';

  @override
  String get commonNeeded => 'Нужни';

  @override
  String get commonFilled => 'Запълнени';

  @override
  String get commonUndecided => 'нерешена';

  @override
  String get commonCrossed => 'зачеркната';

  @override
  String get commonTarget => 'Цел';

  @override
  String get g22Objective =>
      'Плъзгай плочките, докато се наредят от 1 до 8, с празното място накрая.';

  @override
  String get g22Rule1 =>
      'Докосни плочка до празното място, за да я плъзнеш там.';

  @override
  String get g22Rule2 =>
      'По-далечните плочки в ред или колона се плъзгат заедно.';

  @override
  String get g22Rule3 => 'Всяко раздаване със сигурност е решимо.';

  @override
  String get g22Tip1 =>
      'Довърши първо горния ред, после лявата колона — остатъкът е пъзел 2×2.';

  @override
  String get g22Tip2 =>
      'Целта показва най-малкия възможен брой ходове от началната дъска.';

  @override
  String get g22Perfect => 'Перфектно — решено с най-малко възможни ходове';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Решено с $count хода (най-доброто беше $best)',
      one: 'Решено с $count ход (най-доброто беше $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'Докосни плочка до празното място, за да я плъзнеш.';

  @override
  String get g22Gap => 'Празнина';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'Плочка $value, ред $row, колона $col';
  }

  @override
  String get g22InPlace => 'на място';

  @override
  String get g22CanMove => 'подвижна';

  @override
  String get g23Objective =>
      'Попълни всяка бяла клетка с 1–9, така че всяка поредица да дава своята сума.';

  @override
  String get g23Rule1 =>
      'Указанието над диагонала е сумата на поредицата вдясно от него.';

  @override
  String get g23Rule2 =>
      'Указанието под диагонала е сумата на поредицата под него.';

  @override
  String get g23Rule3 => 'В една поредица цифра не може да се повтаря.';

  @override
  String get g23Rule4 =>
      'Докосни клетка, после докосни цифра, за да я поставиш.';

  @override
  String get g23Tip1 =>
      'Късите поредици с крайни суми са ключът: 3 в две клетки може да е само 1 и 2.';

  @override
  String get g23Tip2 =>
      'Клетка, обща за две поредици, е ограничена двойно — започни оттам.';

  @override
  String get g23Reveal => 'Покажи отговора';

  @override
  String get g23Boards => 'Дъски';

  @override
  String get g23Won => 'Всички суми излизат';

  @override
  String get g23Block => 'Блок';

  @override
  String g23Clue(Object parts) {
    return 'Указание: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'надолу $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'надясно $sum';
  }

  @override
  String get g24Objective =>
      'Оцвети клетки, така че в никой ред и колона да няма повтарящо се число.';

  @override
  String get g24Rule1 =>
      'Докосни веднъж, за да потъмниш клетка, пак — за кръгче, и пак — за да я изчистиш.';

  @override
  String get g24Rule2 =>
      'Две потъмнени клетки никога не могат да имат обща страна.';

  @override
  String get g24Rule3 =>
      'Всички непотъмнени клетки трябва да останат свързани в една област.';

  @override
  String get g24Rule4 => 'Струва си да потъмняваш само повтарящо се число.';

  @override
  String get g24Tip1 =>
      'Три еднакви числа едно до друго значат, че средното остава.';

  @override
  String get g24Tip2 =>
      'Кръгчето е бележка за теб — ползвай го за клетки, за които си доказал, че остават.';

  @override
  String get g24Repeats => 'Все още има повтарящо се число в ред или колона.';

  @override
  String get g24Touching => 'Две потъмнени клетки се допират.';

  @override
  String get g24NotRepeat => 'Потъмнена клетка не беше повторение.';

  @override
  String get g24Split =>
      'Непотъмнените клетки са разделени на отделни области.';

  @override
  String get g24ShadeOne => 'Потъмни една клетка';

  @override
  String get g24Shaded => 'Потъмнени';

  @override
  String get g24Won => 'Всеки ред и колона са чисти';

  @override
  String get g24Hint => 'Докосни клетка, за да я потъмниш.';

  @override
  String get commonShaded => 'потъмнена';

  @override
  String get g24CircledState => 'с кръгче';

  @override
  String get g25Objective =>
      'Оцвети мрежата, така че всяко число да е на остров с толкова клетки, а останалото да е едно свързано море.';

  @override
  String get g25Rule1 =>
      'Докосвай клетка, за да се редуват: празна → море → остров → празна.';

  @override
  String get g25Rule2 =>
      'Всеки остров съдържа точно едно число, равно на големината му.';

  @override
  String get g25Rule3 => 'Островите никога не се допират със страни.';

  @override
  String get g25Rule4 => 'Морето е едно цяло и не съдържа блок 2×2.';

  @override
  String get g25Tip1 =>
      'Клетка между две числа трябва да е море — не може да принадлежи и на двете.';

  @override
  String get g25Tip2 => 'Започни с единиците: всеки съсед на 1 е море.';

  @override
  String get g25Pool => 'Блок 2×2 е изцяло море.';

  @override
  String get g25SeaSplit => 'Морето е разделено на отделни части.';

  @override
  String get g25BadIsland => 'Остров е с грешна големина.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Още $count нерешени клетки.',
      one: 'Още $count нерешена клетка.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'Оцвети една клетка';

  @override
  String get g25Sea => 'Море';

  @override
  String get g25Left => 'Остават';

  @override
  String get g25Won => 'Всеки остров е с точна големина';

  @override
  String g25IslandOf(Object size) {
    return 'остров от $size';
  }

  @override
  String get g25SeaState => 'море';

  @override
  String get g25IslandState => 'остров';

  @override
  String get g26Objective => 'Начертай една затворена примка по точките.';

  @override
  String get g26Rule1 =>
      'Докосвай между две точки, за да се редуват: нищо → линия → кръстче → нищо.';

  @override
  String get g26Rule2 =>
      'Числото показва колко от четирите страни на клетката ползва примката.';

  @override
  String get g26Rule3 => 'Примката никога не се разклонява и не се пресича.';

  @override
  String get g26Rule4 =>
      'Всички линии трябва да образуват една примка, а не няколко.';

  @override
  String get g26Tip1 =>
      '0 значи, че никоя страна не се ползва — веднага сложи кръстче и на четирите.';

  @override
  String get g26Tip2 =>
      'Кръстчетата са полезни колкото линиите: изключеното ребро стеснява останалите.';

  @override
  String get g26Start => 'Докосни между две точки, за да начертаеш линия.';

  @override
  String get g26Branch => 'Точка има повече от две линии.';

  @override
  String get g26WrongClue => 'Число не отговаря на страните си.';

  @override
  String get g26LooseEnd => 'Линията има свободен край.';

  @override
  String get g26TwoLoops => 'Има повече от една примка.';

  @override
  String get g26DrawOne => 'Начертай линия';

  @override
  String get g26Lines => 'Линии';

  @override
  String get g26Won => 'Една чиста примка';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'Хоризонтално ребро от ред $row, колона $col, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'Вертикално ребро от ред $row, колона $col, $state';
  }

  @override
  String get commonBlank => 'празна';

  @override
  String get g26Line => 'линия';

  @override
  String get g27Objective =>
      'Освети всяка бяла клетка, без две крушки да си светят една на друга.';

  @override
  String get g27Rule1 =>
      'Докосвай бяла клетка, за да се редуват: празна → крушка → кръстче → празна.';

  @override
  String get g27Rule2 =>
      'Крушката осветява своята клетка и свети по реда и колоната, докато стена я спре.';

  @override
  String get g27Rule3 => 'Никоя крушка не бива да свети върху друга.';

  @override
  String get g27Rule4 =>
      'Стена с число трябва да се допира до точно толкова крушки.';

  @override
  String get g27Tip1 =>
      '0 изключва и четирите клетки до нея — веднага им сложи кръстче.';

  @override
  String get g27Tip2 =>
      '4 запълва и четирите; 3 в ъгъл е почти толкова принудително.';

  @override
  String get g27SeeEachOther => 'Две крушки си светят една на друга.';

  @override
  String get g27WrongClue => 'Стена с число има грешен брой крушки.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Още $count тъмни клетки.',
      one: 'Още $count тъмна клетка.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'Постави една крушка';

  @override
  String get g27Bulbs => 'Крушки';

  @override
  String get g27DarkPill => 'Тъмни';

  @override
  String get g27Won => 'Всяка клетка свети';

  @override
  String get commonWall => 'стена';

  @override
  String g27WallNeeding(Object count) {
    return 'стена за $count';
  }

  @override
  String get g27Lit => 'осветена';

  @override
  String get g27DarkState => 'тъмна';

  @override
  String get g27Bulb => 'крушка';

  @override
  String get g28Objective =>
      'Постави по една палатка до всяко дърво, спазвайки броя по редове и колони.';

  @override
  String get g28Rule1 =>
      'Докосвай клетка, за да се редуват: празна → палатка → трева → празна.';

  @override
  String get g28Rule2 =>
      'Всяка палатка е в двойка с едно дърво точно отгоре, отдолу, отляво или отдясно.';

  @override
  String get g28Rule3 => 'Две палатки не бива да се допират, дори в ъгъл.';

  @override
  String get g28Rule4 =>
      'Числата показват колко палатки има в реда или колоната.';

  @override
  String get g28Tip1 => 'Ред или колона с 0 можеш веднага да запълниш с трева.';

  @override
  String get g28Tip2 =>
      'Дърво само с един свободен съсед задължително има палатка там.';

  @override
  String get g28Touching => 'Две палатки се допират.';

  @override
  String get g28NoPairing => 'Палатките не се събират по двойки с дърветата.';

  @override
  String get g28WrongCount => 'Броят в ред или колона не съвпада.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остават $count палатки.',
      one: 'Остава $count палатка.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'Постави една палатка';

  @override
  String get g28Tents => 'Палатки';

  @override
  String get g28Trees => 'Дървета';

  @override
  String get g28Won => 'Всяко дърво има палатка';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Колона $column иска $count палатки',
      one: 'Колона $column иска $count палатка',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ред $row иска $count палатки',
      one: 'Ред $row иска $count палатка',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'дърво';

  @override
  String get g28Tent => 'палатка';

  @override
  String get g28Grass => 'трева';

  @override
  String get g29Objective =>
      'Запълни клетки, така че всеки ред и колона да отговарят на указанието си.';

  @override
  String get g29Rule1 =>
      'Докосвай клетка, за да се редуват: неизвестна → запълнена → изрязана → неизвестна.';

  @override
  String get g29Rule2 =>
      'Указанието изброява по ред дължините на запълнените поредици в линията.';

  @override
  String get g29Rule3 =>
      'Поредиците са разделени от поне една изрязана клетка.';

  @override
  String get g29Rule4 =>
      'Формата е открита, когато всеки ред и колона излизат вярно.';

  @override
  String get g29Tip1 =>
      'Указание, равно на дължината на линията, запълва цялата линия.';

  @override
  String get g29Tip2 =>
      'Изрязаната клетка е полезна колкото запълнената — тя разделя поредиците.';

  @override
  String get g29SettleOne => 'Реши една клетка';

  @override
  String get g29Lines => 'Линии';

  @override
  String get g29Won => 'Формата излиза вярно';

  @override
  String get g29NewShape => 'Нова форма';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остават $count линии за съвпадане.',
      one: 'Остава $count линия за съвпадане.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'Колона $column, указание $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'Ред $row, указание $runs';
  }

  @override
  String get g29Zero => 'нула';

  @override
  String get g29FilledState => 'запълнена';

  @override
  String get g29Carved => 'изрязана';

  @override
  String get g30Objective =>
      'Попълни мрежата, така че всеки ред и колона да имат всяка цифра веднъж и всеки кафез да дава целта си.';

  @override
  String get g30Rule1 =>
      'Докосни клетка, после докосни цифра, за да я поставиш.';

  @override
  String get g30Rule2 =>
      'Кафезът е групата с удебелен контур; етикетът му дава целта и действието.';

  @override
  String get g30Rule3 => 'Изваждането и делението важат в двете посоки.';

  @override
  String get g30Rule4 => 'Кафез само с число просто съдържа тази цифра.';

  @override
  String get g30Tip1 =>
      'Кафезите от една клетка са подарък — попълни ги първо.';

  @override
  String get g30Tip2 =>
      'Кафез от две клетки с голямо произведение обикновено има малко варианти.';

  @override
  String get g30FillOne => 'Попълни една клетка';

  @override
  String get g30Cages => 'Кафези';

  @override
  String get g30Won => 'Всеки кафез излиза';

  @override
  String g30Holds(Object target) {
    return 'В тази клетка е $target.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'Този кафез дава $target от $count клетки.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'кафез $label';
  }

  @override
  String get commonCpu => 'CPU';

  @override
  String get commonComputerWins => 'Компютърът печели.';

  @override
  String get commonComputerThinking => 'Компютърът мисли…';

  @override
  String get commonDraw => 'Равенство.';

  @override
  String get commonYourTurnBlack => 'Твой ред е — играеш с черните.';

  @override
  String get commonWinningLine => 'печеливша линия';

  @override
  String get commonSelected => 'избрана';

  @override
  String get commonCanMoveHere => 'може да се премести тук';

  @override
  String get commonPuzzle => 'Пъзел';

  @override
  String get g31Objective =>
      'Открий коя цифра стои зад всяка буква, така че сборът да излезе.';

  @override
  String get g31Rule1 => 'Докосни буква, после докосни цифра, за да я зададеш.';

  @override
  String get g31Rule2 => 'Всяка буква е различна цифра.';

  @override
  String get g31Rule3 => 'Никоя дума не започва с нула.';

  @override
  String get g31Rule4 => 'Пъзелът е решен, когато събирането е вярно.';

  @override
  String get g31Tip1 => 'Водещата буква на по-дълъг отговор почти винаги е 1.';

  @override
  String get g31Tip2 => 'Работи първо с най-дясната колона — там няма пренос.';

  @override
  String get g31ChoosePuzzle => 'Избери пъзел';

  @override
  String get g31RevealLetter => 'Разкрий една буква';

  @override
  String get g31Letters => 'Букви';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — решено';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'Пъзел: $puzzle';
  }

  @override
  String get g31AssignAll => 'Задай всички букви, за да провериш сбора.';

  @override
  String g31Correct(Object total) {
    return '$total — вярно';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total, а отговорът е $target';
  }

  @override
  String g31Letter(Object letter) {
    return 'Буква $letter';
  }

  @override
  String get g31Unassigned => 'незададена';

  @override
  String get g31InUse => 'заета';

  @override
  String get g32Objective =>
      'Подреди числата, така че всеки ред, колона и двата диагонала да имат еднакъв сбор.';

  @override
  String get g32Rule1 =>
      'Докосни клетка, после докосни число, за да го поставиш.';

  @override
  String get g32Rule2 => 'Всяко число се използва точно веднъж.';

  @override
  String get g32Rule3 =>
      'Тъмните клетки са ти раздадени и не могат да се местят.';

  @override
  String get g32Rule4 =>
      'Число, което вече е на дъската, се мести, когато го поставиш пак.';

  @override
  String get g32Tip1 => 'Средната клетка на 3×3 винаги е средното число, 5.';

  @override
  String get g32Tip2 => 'Запълнена линия с грешен сбор става червена.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · сбор $total';
  }

  @override
  String get g32FillOne => 'Попълни една клетка';

  @override
  String get commonPlaced => 'Поставени';

  @override
  String get g32Lines => 'Линии';

  @override
  String g32Won(Object total) {
    return 'Всяка линия дава $total';
  }

  @override
  String g32MustSum(Object total) {
    return 'Всяка линия трябва да дава $total.';
  }

  @override
  String get g32Given => 'дадена';

  @override
  String get g32LineWrong => 'грешна линия';

  @override
  String g32Number(Object number) {
    return 'Число $number';
  }

  @override
  String get g32PlacedState => 'поставено';

  @override
  String get g33Objective =>
      'Открий какво дава схемата при входните стойности, които са ти дадени.';

  @override
  String get g33Rule1 =>
      'Всеки рунд раздава входни битове. Проследи ги през елементите.';

  @override
  String get g33Rule2 => 'После предвиди изхода: докосни 0 или 1.';

  @override
  String get g33Rule3 =>
      'Щом отговориш, проводниците светват и показват какво наистина е станало.';

  @override
  String g33Rule4(Object count) {
    return 'Верните отговори подред трупат серия. След ръчно направените схеми ($count) идва „Случайна схема“ — нова всеки рунд.';
  }

  @override
  String get g33Tip1 => 'Работи отгоре надолу и записвай всеки проводник.';

  @override
  String get g33Tip2 => 'NAND и NOR са просто AND и OR с обърнат отговор.';

  @override
  String get g33ChooseCircuit => 'Избери схема';

  @override
  String get g33RandomOption => 'Случайна схема (нова всеки рунд)';

  @override
  String get g33RandomCircuit => 'Случайна схема';

  @override
  String g33HalfAdder(Object formula) {
    return 'Пренос на полусуматор: $formula';
  }

  @override
  String get g33Majority => 'Мнозинство: поне два входа са 1';

  @override
  String g33Correct(Object value) {
    return 'Вярно — изходът е $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'Изходът е $value, а не $guess';
  }

  @override
  String get g33NextCircuit => 'Следваща схема';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Дълбочина $depth · $count елемента',
      one: 'Дълбочина $depth · $count елемент',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'Друга схема';

  @override
  String get g33NewInputs => 'Нови входове, същата схема';

  @override
  String g33Input(Object name, Object value) {
    return 'Вход $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $gate от $inputs';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a и $b';
  }

  @override
  String get g33Question => 'Какво е на изхода на схемата?';

  @override
  String g33Answer(Object value) {
    return 'Отговор $value';
  }

  @override
  String get g33HintAnd => 'Изходът е 1 само когато и двата входа са 1.';

  @override
  String get g33HintOr => 'Изходът е 1, когато поне един вход е 1.';

  @override
  String get g33HintNot => 'Изходът е обратното на A. B не е свързан.';

  @override
  String get g33HintXor => 'Изходът е 1, когато входовете са различни.';

  @override
  String get g33HintNand => 'Изходът е 0 само когато и двата входа са 1.';

  @override
  String get g33HintAndOr =>
      'Приложи AND на първите два, после OR на резултата с C.';

  @override
  String get g33HintAndBOrC =>
      'Приложи OR на последните два, после AND на резултата с A.';

  @override
  String get g33HintNotXor =>
      'Първо обърни A, после приложи XOR на резултата с B.';

  @override
  String get g33HintXorNotC => 'A и B трябва да са различни, а C — 0.';

  @override
  String get g33HintNor => 'NOR е 1 само когато и двата му входа са 0.';

  @override
  String get g33HintHalfAdder => 'A трябва да е 1 и точно един от B и C.';

  @override
  String get g33HintMajority =>
      'Изходът е 1, когато поне два от трите входа са 1.';

  @override
  String get g33HintRandom =>
      'Работи елемент по елемент и записвай всеки проводник.';

  @override
  String get g34Objective =>
      'Взимай предмети от купчинките. Кой печели с последния, зависи от правилото, което избереш.';

  @override
  String get g34Rule1 =>
      'На своя ход взимаш произволен брой предмети от една купчинка.';

  @override
  String get g34Rule2 => 'Трябва да вземеш поне един.';

  @override
  String get g34Rule3 =>
      'Компютърът играе Ним безгрешно и никога не изпуска победа.';

  @override
  String get g34Rule4 =>
      'От менюто сменяш между „последният печели“ и „последният губи“.';

  @override
  String get g34Tip1 =>
      'Позицията е загубена за теб, когато XOR на всички купчинки дава нула.';

  @override
  String get g34Tip2 =>
      'Опитай да оставиш на компютъра балансирана позиция, вместо да взимаш алчно.';

  @override
  String g34TakeFrom(Object pile) {
    return 'Вземи от купчинка $pile.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'Компютърът взе $count от купчинка $pile.';
  }

  @override
  String get g34TapPile => 'Докосни купчинка, за да вземеш от нея.';

  @override
  String get g34ScoringRule => 'Правило';

  @override
  String get g34Left => 'Остават';

  @override
  String get g34WonBanner => 'Победи безгрешен играч';

  @override
  String get g34LostNormal => 'Компютърът взе последния предмет';

  @override
  String get g34LostMisere => 'Последният предмет остана за теб';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Купчинка $pile, $count предмета',
      one: 'Купчинка $pile, $count предмет',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return 'Вземи $count';
  }

  @override
  String get g34RuleNormal => 'Последният печели';

  @override
  String get g34RuleNormalDesc => 'Вземи последния предмет, за да спечелиш.';

  @override
  String get g34RuleMisere => 'Последният губи';

  @override
  String get g34RuleMisereDesc =>
      'Губи онзи, който е принуден да вземе последния предмет.';

  @override
  String get g35Objective => 'Затвори повече квадратчета от компютъра.';

  @override
  String get g35Rule1 =>
      'Докосни между две точки, за да начертаеш най-близкото до пръста ти ребро.';

  @override
  String get g35Rule2 =>
      'Ако затвориш четвъртата страна на квадратче, то е твое и играеш пак.';

  @override
  String get g35Rule3 => 'Играта свършва, когато всички ребра са начертани.';

  @override
  String get g35Rule4 => 'Печели повечето квадратчета.';

  @override
  String get g35Tip1 =>
      'Не чертай третата страна на квадратче: така го подаряваш.';

  @override
  String get g35Tip2 =>
      'Към края отваряй най-късата верига — така даваш най-малко квадратчета.';

  @override
  String get g35YourTurn => 'Твой ред — докосни между две точки.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Равни с по $count квадратчета',
      one: 'Равни с по $count квадратче',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'Хоризонтално ребро от ред $row, колона $col';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'Вертикално ребро от ред $row, колона $col';
  }

  @override
  String get g35Drawn => 'начертано';

  @override
  String get g35Open => 'свободно';

  @override
  String get g36Objective => 'Нареди знаците си в линия преди компютъра.';

  @override
  String get g36Rule1 => 'Ти си X и винаги започваш.';

  @override
  String get g36Rule2 => 'Докосни празна клетка, за да поставиш знака си.';

  @override
  String get g36Rule3 =>
      'В класическата игра трябват три в редица; в Гомоку — четири на дъска 5×5.';

  @override
  String get g36Rule4 =>
      'Линията може да е хоризонтална, вертикална или по диагонал.';

  @override
  String get g36Tip1 =>
      'Компютърът на 3×3 играе безгрешно — най-многото, което можеш да постигнеш, е равенство.';

  @override
  String get g36Tip2 => 'На 3×3 най-силното начало е средата.';

  @override
  String get g36YourTurn => 'Твой ред — ти си X.';

  @override
  String get g36Variant => 'Вариант';

  @override
  String get g36WinDrawLoss => 'П/Р/З';

  @override
  String get g36DrawBanner => 'Никой не успя да направи линия';

  @override
  String get g36Won => 'Ти стигна пръв';

  @override
  String get g36Lost => 'Компютърът стигна пръв';

  @override
  String get g36Gomoku => 'Гомоку 5×5';

  @override
  String get g37Objective => 'Нареди пет свои камъка в редица преди компютъра.';

  @override
  String get g37Rule1 => 'Ти си черните (●) и винаги започваш.';

  @override
  String get g37Rule2 => 'Докосни пресечна точка, за да поставиш камък.';

  @override
  String get g37Rule3 =>
      'Линия от пет може да е хоризонтална, вертикална или по диагонал.';

  @override
  String get g37Rule4 => 'Камъните никога не се взимат и не се махат.';

  @override
  String get g37Tip1 =>
      'Отворена тройка — три камъка със свободно място в двата края — става неудържима четворка, ако не ѝ обърнат внимание.';

  @override
  String get g37Tip2 =>
      'Гледай двата края на всяка своя линия; редица, затворена от двете страни, не може да стигне пет.';

  @override
  String get g37Tip3 => '„Отмени“ връща и твоя ход, и отговора на компютъра.';

  @override
  String get g37Full => 'Дъската е пълна — равенство.';

  @override
  String get g37WinLoss => 'П/З';

  @override
  String get g37DrawBanner => 'Никой не успя да нареди пет';

  @override
  String get g37Won => 'Пет в редица';

  @override
  String get g37Lost => 'Компютърът нареди пет пръв';

  @override
  String get g37BlackStone => 'черен камък';

  @override
  String get g37WhiteStone => 'бял камък';

  @override
  String get g38Objective => 'Завърши с повече пулове на дъската от компютъра.';

  @override
  String get g38Rule1 => 'Ти си черните (●) и винаги започваш.';

  @override
  String get g38Rule2 =>
      'Ходът трябва да заключи редица от пулове на компютъра между поставения от теб и друг твой пул.';

  @override
  String get g38Rule3 =>
      'Всеки заключен пул се обръща в твоя цвят, във всички посоки едновременно.';

  @override
  String get g38Rule4 => 'Без възможен ход пропускаш и противникът играе пак.';

  @override
  String get g38Rule5 => 'Играта свършва, когато никой не може да направи ход.';

  @override
  String get g38Tip1 =>
      'Ъглите никога не могат да се обърнат обратно — те са най-силните клетки на дъската.';

  @override
  String get g38Tip2 =>
      'Избягвай клетките до празен ъгъл; обикновено го подаряват.';

  @override
  String get g38Tip3 =>
      'Голямата преднина в началото е капан. По-малко пулове по средата често значат повече избор по-късно.';

  @override
  String g38DrawEach(Object count) {
    return 'Равенство — по $count.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'Печелиш с $you–$cpu.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'Компютърът печели с $cpu–$you.';
  }

  @override
  String get g38Passed => 'Компютърът нямаше ход — пак си ти.';

  @override
  String get g38DrawBanner => 'Дъската се раздели поравно';

  @override
  String get g38Won => 'Завърши с повече пулове';

  @override
  String get g38Lost => 'Компютърът завърши с повече пулове';

  @override
  String get g38BlackDisc => 'черен пул';

  @override
  String get g38WhiteDisc => 'бял пул';

  @override
  String get g38Playable => 'възможна';

  @override
  String get g39Objective =>
      'Намери хода, който води до мат. Белите винаги играят първи.';

  @override
  String get g39Rule1 => 'Докосни своя фигура, после докосни накъде да отиде.';

  @override
  String get g39Rule2 =>
      'Клетките, до които може да стигне по правилата, са отбелязани.';

  @override
  String get g39Rule3 =>
      'Мат в 1 иска един ход; мат в 2 — и втори след отговора на черните.';

  @override
  String get g39Rule4 =>
      'Приема се всеки ход, който наистина дава мат, а не само един записан отговор.';

  @override
  String get g39Tip1 =>
      'Първо търси шахове, после виж кой от тях царят не може да отбие.';

  @override
  String get g39Tip2 =>
      'Цар без полета за бягство често получава мат, защото собствените му фигури го затварят.';

  @override
  String get g39Tip3 =>
      '„Покажи решението“ изиграва всичко, ако предпочиташ да гледаш.';

  @override
  String get g39Solved => 'Шах и мат — браво.';

  @override
  String get g39FinishIt => 'Сега го довърши.';

  @override
  String g39Replied(Object move) {
    return 'Черните отговориха с $move. Сега го довърши.';
  }

  @override
  String get g39Wrong => 'Не този ход — опитай пак.';

  @override
  String get g39Puzzles => 'Задачи';

  @override
  String g39AllOption(Object count) {
    return 'Всички задачи ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'Мат в един ход ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'Мат в два хода — по-трудно ($count)';
  }

  @override
  String get g39Reveal => 'Покажи решението';

  @override
  String get g39MateIn1 => 'Мат в един ход';

  @override
  String get g39MateIn2 => 'Мат в два хода';

  @override
  String get commonPuzzlePrevious => 'Предишен пъзел';

  @override
  String get commonPuzzleNext => 'Следващ пъзел';

  @override
  String g39Title1(Object piece) {
    return 'Мат в 1 — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return 'Мат в 2 — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'Ключова фигура: $piece на $square. Един неин ход приключва веднага.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'Ключова фигура: $piece на $square. Започни с нея — всеки отговор на черните води до мат.';
  }

  @override
  String get g39King => 'Цар';

  @override
  String get g39Queen => 'Дама';

  @override
  String get g39Rook => 'Топ';

  @override
  String get g39Bishop => 'Офицер';

  @override
  String get g39Knight => 'Кон';

  @override
  String get g39Pawn => 'Пешка';

  @override
  String get g39WhiteKing => 'бял цар';

  @override
  String get g39WhiteQueen => 'бяла дама';

  @override
  String get g39WhiteRook => 'бял топ';

  @override
  String get g39WhiteBishop => 'бял офицер';

  @override
  String get g39WhiteKnight => 'бял кон';

  @override
  String get g39WhitePawn => 'бяла пешка';

  @override
  String get g39BlackKing => 'черен цар';

  @override
  String get g39BlackQueen => 'черна дама';

  @override
  String get g39BlackRook => 'черен топ';

  @override
  String get g39BlackBishop => 'черен офицер';

  @override
  String get g39BlackKnight => 'черен кон';

  @override
  String get g39BlackPawn => 'черна пешка';

  @override
  String get g40Objective =>
      'Вземи всички пулове на компютъра или го остави без ход.';

  @override
  String get g40Rule1 => 'Ти си червените и играеш първи, нагоре по дъската.';

  @override
  String get g40Rule2 =>
      'Пуловете се местят с една клетка по диагонал върху тъмна клетка.';

  @override
  String get g40Rule3 => 'Прескочи съседен вражески пул, за да го вземеш.';

  @override
  String get g40Rule4 =>
      'Вземането е задължително — ако има скок, трябва да го направиш.';

  @override
  String get g40Rule5 =>
      'Скок, който може да продължи, трябва да продължи в същия ход.';

  @override
  String get g40Rule6 =>
      'Пул, стигнал последния ред, става дамка, а дамката се движи в двете посоки.';

  @override
  String get g40Tip1 =>
      'Понеже вземането е задължително, подарен пул може да завлече компютъра, където не иска.';

  @override
  String get g40Tip2 =>
      'Ако задържиш задния си ред, компютърът не получава дамки.';

  @override
  String get g40Tip3 =>
      'Без вземане и без ход с обикновен пул 80 хода, играта е равна.';

  @override
  String get g40DrawStatus => 'Равенство — отдавна няма напредък.';

  @override
  String get g40KeepJumping => 'Продължавай да прескачаш.';

  @override
  String get g40MustCapture => 'Трябва да вземеш.';

  @override
  String get g40YourTurn => 'Твой ред — ти си червените.';

  @override
  String get g40DrawBanner => 'Никой не успя да напредне';

  @override
  String get g40Won => 'Изчисти дъската';

  @override
  String get g40Lost => 'Компютърът изчисти дъската';

  @override
  String get g40RedPiece => 'червен пул';

  @override
  String get g40RedKing => 'червена дамка';

  @override
  String get g40BlackPiece => 'черен пул';

  @override
  String get g40BlackKing => 'черна дамка';

  @override
  String get g40Movable => 'може да мести';

  @override
  String commonColumn(Object column) {
    return 'Колона $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'Колона $column, карта $position';
  }

  @override
  String get commonFaceDown => 'обърната';

  @override
  String commonFoundation(Object suit) {
    return 'Основа $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$rank $suit';
  }

  @override
  String get commonRankAce => 'Асо';

  @override
  String get commonRankJack => 'Вале';

  @override
  String get commonRankQueen => 'Дама';

  @override
  String get commonRankKing => 'Поп';

  @override
  String get commonSuitSpades => 'пики';

  @override
  String get commonSuitHearts => 'купи';

  @override
  String get commonSuitDiamonds => 'кари';

  @override
  String get commonSuitClubs => 'спатии';

  @override
  String get commonHome => 'Прибрани';

  @override
  String get commonNewDeal => 'Ново раздаване';

  @override
  String get commonAllFoundations => 'И четирите основи са завършени.';

  @override
  String get commonTapDestination =>
      'Докосни мястото, където да отиде картата.';

  @override
  String get commonHint => 'Подсказка';

  @override
  String get commonOpponent => 'Противник';

  @override
  String commonPlayingLevel(Object level) {
    return 'Ниво: $level';
  }

  @override
  String get commonNotRecordedHint => 'Не се записва — ползва подсказка';

  @override
  String get commonLeft => 'Остават';

  @override
  String get commonGiven => 'дадена';

  @override
  String get commonPlayable => 'възможна';

  @override
  String get g41Objective =>
      'Изчисти всичките 144 плочки, като взимаш еднакви двойки.';

  @override
  String get g41Rule1 =>
      'Плочка е свободна, когато нищо не стои върху нея и лявата или дясната ѝ страна е чиста.';

  @override
  String get g41Rule2 =>
      'Докосни две свободни плочки от един вид, за да ги вземеш.';

  @override
  String get g41Rule3 =>
      'Всяко цвете съвпада с всяко друго цвете, а всеки сезон — с всеки сезон.';

  @override
  String get g41Rule4 =>
      '„Разбъркай“ раздава наново останалите на дъската плочки, когато нямаш ходове.';

  @override
  String get g41Tip1 =>
      'Всяко раздаване може да се изчисти, но не всеки позволен ход води до победа.';

  @override
  String get g41Tip2 =>
      'Взимай първо от върха и краищата — те отключват най-много.';

  @override
  String get g41Tip3 =>
      '„Отмени“ те връща, ако заседнеш; подсказката показва двойка, с която още може да се довърши.';

  @override
  String get g41Cleared => 'Дъската е чиста.';

  @override
  String get g41NoMovesUndo => 'Няма ходове — отмени или разбъркай.';

  @override
  String get g41NoMovesShuffle => 'Няма ходове — разбъркай, за да продължиш.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остават $count плочки.',
      one: 'Остава $count плочка.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'Разбъркай';

  @override
  String get g41Shuffles => 'Разбърквания';

  @override
  String get g41NoShuffle => 'Изчистено без разбъркване';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Изчистено с $count разбърквания',
      one: 'Изчистено с $count разбъркване',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'Плочка $slot';
  }

  @override
  String get g41Free => 'свободна';

  @override
  String get g41Blocked => 'блокирана';

  @override
  String get g41Hinted => 'подсказана';

  @override
  String g41Circles(Object number) {
    return 'Кръгове $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'Бамбук $number';
  }

  @override
  String g41Characters(Object number) {
    return 'Йероглифи $number';
  }

  @override
  String get g41WindEast => 'Източен вятър';

  @override
  String get g41WindSouth => 'Южен вятър';

  @override
  String get g41WindWest => 'Западен вятър';

  @override
  String get g41WindNorth => 'Северен вятър';

  @override
  String get g41DragonRed => 'Червен дракон';

  @override
  String get g41DragonGreen => 'Зелен дракон';

  @override
  String get g41DragonWhite => 'Бял дракон';

  @override
  String g41Flower(Object number) {
    return 'Цвете $number';
  }

  @override
  String g41Season(Object number) {
    return 'Сезон $number';
  }

  @override
  String get g42Objective => 'Нареди и четирите основи от асо до поп.';

  @override
  String get g42Rule1 =>
      'Докосни карта, за да я вземеш, после докосни накъде да отиде. „Отмени“ връща ход и самото то се брои за ход.';

  @override
  String get g42Rule2 =>
      'В колоните картите се редят низходящо с редуващи се цветове.';

  @override
  String get g42Rule3 => 'Празна колона може да започне само с поп.';

  @override
  String get g42Rule4 =>
      'Поредица от карти се мести заедно само ако вече е подредена.';

  @override
  String get g42Rule5 =>
      'Докосни тестето, за да обърнеш карта — или по три наведнъж, като се играе само горната, ако избереш „Тегли по три“ от менюто. Тестето се превърта, щом свърши.';

  @override
  String get g42Tip1 =>
      'Обръщай рано скритите карти — затрупана колона е мъртъв товар.';

  @override
  String get g42Tip2 =>
      'Ако пратиш карта на основата твърде рано, може да остане без място тази, която я чака. Винаги можеш да я свалиш обратно.';

  @override
  String get g42Tip3 =>
      'Щом всички карти са отворени, довършването поема нещата.';

  @override
  String get g42EveryCardUp => 'Всички карти са отворени — довърши.';

  @override
  String g42HomeCount(Object count) {
    return 'Прибрани: $count от 52.';
  }

  @override
  String get g42Draw => 'Тегли';

  @override
  String get g42DrawOne => 'Тегли по една';

  @override
  String get g42DrawThree => 'Тегли по три — по-трудно';

  @override
  String get g42Finish => 'Довърши';

  @override
  String get g42StockRecycle => 'Тестето е празно, докосни за превъртане';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Тесте, $count карти',
      one: 'Тесте, $count карта',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'Отхвърлени';

  @override
  String get g43Objective => 'Нареди и четирите основи от асо до поп.';

  @override
  String get g43Rule1 =>
      'Всички карти са отворени от началото — нищо не е скрито.';

  @override
  String get g43Rule2 => '„Отмени“ връща ход и самото то се брои за ход.';

  @override
  String get g43Rule3 =>
      'В колоните картите се редят низходящо с редуващи се цветове.';

  @override
  String get g43Rule4 => 'Всяка карта може да започне празна колона.';

  @override
  String get g43Rule5 => 'Свободна клетка побира една карта.';

  @override
  String get g43Rule6 =>
      'Поредица се мести само ако свободните клетки могат да я пренесат карта по карта.';

  @override
  String get g43Tip1 =>
      'Лимитът за ход е (свободни клетки + 1) × 2 за всяка празна колона, така че свободните клетки ти позволяват да местиш изобщо нещо.';

  @override
  String get g43Tip2 =>
      'Празна колона струва повече, отколкото изглежда — тя удвоява това, което можеш да преместиш.';

  @override
  String get g43Tip3 =>
      'Почти всяко раздаване може да се спечели, така че задънена улица обикновено е грешен завой, а не лош късмет.';

  @override
  String get g43NoMoves => 'Няма ходове — раздай отново.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Държиш $count карти — докосни къде да отидат.',
      one: 'Държиш $count карта — докосни къде да отиде.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Можеш да преместиш $count карти наведнъж.',
      one: 'Можеш да преместиш $count карта наведнъж.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'Свободна клетка $number';
  }

  @override
  String get g44Objective =>
      'Нареди осем поредици от поп до асо. Всяка завършена напуска дъската.';

  @override
  String get g44Rule1 =>
      'Мести карта върху такава с ранг точно с едно по-висок — 7 отива върху 8.';

  @override
  String get g44Rule2 =>
      'Низходяща поредица се мести като едно цяло, ако нищо не е отгоре.';

  @override
  String get g44Rule3 => 'Всяка карта може да започне празна колона.';

  @override
  String get g44Rule4 =>
      'Раздаването добавя по една карта на всяка колона, но само когато няма празна колона.';

  @override
  String get g44Rule5 => 'Открита скрита карта се обръща.';

  @override
  String get g44Tip1 =>
      'Освобождавай колона, когато можеш — само там може да отиде поп.';

  @override
  String get g44Tip2 =>
      'Преди раздаване провери дали всяка колона ще понесе картата си; безполезно раздаване се поправя трудно.';

  @override
  String get g44Tip3 =>
      '„Отмени“ е без ограничение до последното раздаване, така че да пробваш не струва нищо.';

  @override
  String get g44AllRuns => 'Всичките осем поредици са готови.';

  @override
  String get g44HoldingOne => 'Държиш карта — докосни къде отива.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Държиш $count карти — докосни къде отиват.',
      one: 'Държиш $count карта — докосни къде отива.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'Няма ходове и няма какво да отмениш.';

  @override
  String get g44FillEmpty => 'Запълни празната колона, преди да раздаваш.';

  @override
  String get g44NoMoves => 'Няма ходове — отмени или раздай отново.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остават $count раздавания',
      one: 'Остава $count раздаване',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count скрити карти.',
      one: '$count скрита карта.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'Поредици';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return 'Готови поредици: $done от $total';
  }

  @override
  String g44Deal(Object count) {
    return 'Раздай ($count)';
  }

  @override
  String get g44CanDrop => 'може да се пусне тук';

  @override
  String get g45Objective =>
      'Завърши с повече камъчета в склада си от противника.';

  @override
  String get g45Rule1 =>
      'Докосни една от шестте си ямки, за да вземеш камъчетата ѝ.';

  @override
  String get g45Rule2 =>
      'Камъчетата се пускат по едно в ямка обратно на часовниковата стрелка, включително в твоя склад, но никога в този на противника.';

  @override
  String get g45Rule3 =>
      'Ако последното камъче падне в твоя склад, играеш пак.';

  @override
  String get g45Rule4 =>
      'Ако падне в празна ямка от твоята страна, взимаш него и всичко в отсрещната ямка.';

  @override
  String get g45Rule5 =>
      'Когато едната страна остане без камъчета, другата прибира останалите.';

  @override
  String get g45Tip1 =>
      'Допълнителните ходове се нижат — търси ямка, чиито камъчета стигат точно до склада ти, после гледай пак.';

  @override
  String get g45Tip2 =>
      'Празна ямка от твоята страна е капан, който чака да вземе нещо.';

  @override
  String get g45Tip3 =>
      'Гледай какво оставя ходът срещу празните ямки на противника.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'Печелиш с $you–$opponent.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'Противникът печели с $opponent–$you.';
  }

  @override
  String g45Draw(Object count) {
    return 'Равенство, по $count.';
  }

  @override
  String get g45Thinking => 'Противникът мисли…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Взети $count камъчета.',
      one: 'Взето $count камъче.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'Допълнителен ход — играй пак.';

  @override
  String get g45OpponentFreeTurn => 'Противникът получи допълнителен ход.';

  @override
  String get g45YourTurn => 'Твой ред — докосни една от ямките си.';

  @override
  String g45OpponentPit(Object number) {
    return 'Ямка на противника $number';
  }

  @override
  String g45YourPit(Object number) {
    return 'Твоя ямка $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, $count камъчета',
      one: '$place, $count камъче',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'Твоят склад';

  @override
  String get g45OpponentStore => 'Склад на противника';

  @override
  String get g46Objective => 'Премести цялата кула на друго колче.';

  @override
  String get g46Rule1 =>
      'Докосни колче, за да вдигнеш горния му диск, после докосни накъде да отиде.';

  @override
  String get g46Rule2 => 'Мести се само по един диск.';

  @override
  String get g46Rule3 => 'Диск никога не бива да стои върху по-малък.';

  @override
  String get g46Rule4 =>
      'Брои се, ако завършиш на което и да е от другите две колчета.';

  @override
  String get g46Tip1 =>
      'N диска искат най-малко 2^N − 1 хода: 7 за три, 63 за шест.';

  @override
  String get g46Tip2 =>
      'За да преместиш N диска, първо трябва да махнеш N−1 от пътя — това е целият пъзел в едно изречение.';

  @override
  String get g46Tip3 => '„Отмени“ е безплатно — изважда хода и от броя ти.';

  @override
  String g46SolvedPerfect(Object count) {
    return 'Решено с най-малко възможни ходове: $count.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return 'Решено. Ходове: $moves, излишни: $wasted.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'Опитай диск $disc: $from → $to.';
  }

  @override
  String get g46TapPeg => 'Докосни колче, за да го сложиш.';

  @override
  String g46MovesLeft(Object count) {
    return 'Най-малко ходове оттук: $count.';
  }

  @override
  String get g46BestPossible => 'Най-добро';

  @override
  String g46PerfectBanner(Object count) {
    return 'Перфектно — ходове: $count';
  }

  @override
  String g46FewestFor(Object count) {
    return 'Най-малкото възможно при $count диска';
  }

  @override
  String g46FewestIs(Object count) {
    return '$count е най-малкото възможно';
  }

  @override
  String get g46Discs => 'Дискове';

  @override
  String g46Peg(Object name) {
    return 'Колче $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'дискове $list';
  }

  @override
  String get g46HintTarget => 'цел на подсказката';

  @override
  String get g47Objective =>
      'Стигни от горния ляв ъгъл до звездата долу вдясно.';

  @override
  String get g47Rule1 =>
      'Плъзни по лабиринта или ползвай стрелките, за да минеш с една клетка.';

  @override
  String get g47Rule2 => 'Стените спират — минаваш само през отвор.';

  @override
  String get g47Rule3 =>
      'Във всеки лабиринт между две клетки има точно един път.';

  @override
  String get g47Rule4 =>
      'Стъпките назад също се броят, така че грешният завой струва двойно.';

  @override
  String get g47Tip1 =>
      'Подсказката показва следващия ход по най-краткия път оттам, където си, а не от началото.';

  @override
  String get g47Tip2 => 'Игра с подсказка не се записва за рекорд.';

  @override
  String get g47Tip3 =>
      'Ако следваш стената от едната страна, винаги излизаш от такъв лабиринт, макар рядко по най-краткия път.';

  @override
  String g47SolvedPerfect(Object count) {
    return 'Решено. Стъпки: $count — най-малкото възможно.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return 'Решено. Стъпки: $steps, а може с $optimal.';
  }

  @override
  String get g47RouteShown => 'Пътят е показан.';

  @override
  String get g47KeepGoing => 'Продължавай.';

  @override
  String g47TryMoving(Object direction) {
    return 'Опитай да тръгнеш $direction.';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'Най-малко стъпки оттук: $count.';
  }

  @override
  String get g47BackToStart => 'Обратно в началото';

  @override
  String get g47Steps => 'Стъпки';

  @override
  String get g47Shortest => 'Най-кратко';

  @override
  String g47PerfectBanner(Object count) {
    return 'Перфектен път — стъпки: $count';
  }

  @override
  String g47SolvedBanner(Object count) {
    return 'Решено, стъпки: $count';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'Най-краткият път беше $count стъпки';
  }

  @override
  String get g47NewMaze => 'Нов лабиринт';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'Лабиринт $size на $size. Ти си на ред $row, колона $col. Стъпки до целта: $steps.';
  }

  @override
  String get g47Solve => 'Реши';

  @override
  String g47Move(Object direction) {
    return 'Тръгни $direction';
  }

  @override
  String get g47Blocked => 'блокирано';

  @override
  String get g48Objective =>
      'Гледай как два алгоритъма за търсене намират най-краткия път в една и съща мрежа и колко различно работят.';

  @override
  String get g48Rule1 =>
      'Плъзгай по мрежата, за да чертаеш стени, или докосни стена, за да я махнеш.';

  @override
  String get g48Rule2 => 'Зеленият ъгъл е началото, а червеният — целта.';

  @override
  String get g48Rule3 =>
      'Търсенето в ширина се разлива равномерно във всички посоки.';

  @override
  String get g48Rule4 =>
      'A* се ръководи от оставащото разстояние, така че се насочва към целта.';

  @override
  String get g48Rule5 =>
      'И двата винаги дават най-краткия път — разликата е колко работа им трябва.';

  @override
  String get g48Tip1 =>
      'Пусни и двата на една мрежа, за да видиш разликата: A* обикновено преглежда малко повече от половината клетки.';

  @override
  String get g48Tip2 =>
      'Загради коридор и A* губи предимството си — догадката помага само когато правата посока е горе-долу вярна.';

  @override
  String get g48Tip3 =>
      'Случайните мрежи винаги оставят път, така че търсенето не се проваля, освен ако сам не го затвориш.';

  @override
  String get g48Searching => 'Търсене…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'Начертай стени и пусни $algorithm.';
  }

  @override
  String get g48NoRouteRemove => 'Няма път — махни стена или разбъркай.';

  @override
  String get g48NoRoute => 'Няма път до целта.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm прегледа с $count клетки по-малко от $other.';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm прегледа с $count клетки повече от $other.';
  }

  @override
  String get g48Same => 'И двата прегледаха еднакъв брой клетки.';

  @override
  String g48Found(Object steps, Object cells) {
    return 'Намерен път от $steps стъпки след преглед на $cells клетки.';
  }

  @override
  String get g48LookedAt => 'Прегледани';

  @override
  String get g48Route => 'Път';

  @override
  String get g48BestAStar => 'Рекорд A*';

  @override
  String g48Run(Object algorithm) {
    return 'Пусни $algorithm';
  }

  @override
  String get g48Random => 'Случайно';

  @override
  String get g48Clear => 'Изчисти';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm прегледа $cells клетки, път от $steps стъпки';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: клетки $cells · стъпки $steps';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'Мрежа, стени: $walls. Прегледани клетки: $cells.';
  }

  @override
  String get g48NoRouteShown => 'Няма показан път.';

  @override
  String g48RouteOf(Object steps) {
    return 'Път от $steps стъпки.';
  }

  @override
  String get g48BfsDesc => 'Търси равномерно във всички посоки.';

  @override
  String get g48AStarDesc => 'Насочва се към целта по манхатънско разстояние.';

  @override
  String get g49Objective =>
      'Свържи островите с мостове, така че всеки да има точно своя брой и всички да са в една обща мрежа.';

  @override
  String get g49Rule1 =>
      'Докосни един остров, после друг, за да построиш мост между тях.';

  @override
  String get g49Rule2 =>
      'Докосни същата двойка пак за двоен мост и още веднъж, за да ги махнеш.';

  @override
  String get g49Rule3 =>
      'Мостовете са само хоризонтални или вертикални — никога по диагонал.';

  @override
  String get g49Rule4 => 'Мостовете не се пресичат и не минават през остров.';

  @override
  String get g49Rule5 =>
      'Островът е готов, когато мостовете му са колкото числото.';

  @override
  String get g49Tip1 =>
      'Остров с 8 трябва да има по два моста и в четирите посоки, така че винаги можеш да ги начертаеш първи.';

  @override
  String get g49Tip2 =>
      'Две единици никога не се свързват — двойката би останала откъсната от останалите.';

  @override
  String get g49Tip3 =>
      'Не стига да изпълниш всички числа: островите трябва да са свързани в една група.';

  @override
  String get g49Building => 'Създава се пъзел…';

  @override
  String get g49Connected => 'Всички острови са свързани.';

  @override
  String g49NeedsMore(Object count) {
    return 'Докосни друг остров — на този му трябват още $count.';
  }

  @override
  String get g49IslandDone =>
      'Този остров е готов. Докосни друг, за да свържеш другаде.';

  @override
  String get g49NotConnected =>
      'Числата са изпълнени, но не всички острови са свързани.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Още $count острова искат мостове.',
      one: 'Още $count остров иска мостове.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'Махни мостовете';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'Остров на ред $row, колона $col, нужни $needed, построени $built';
  }

  @override
  String get g49Done => 'готов';

  @override
  String get g50Objective =>
      'Попълни всяка празна клетка с 0 или 1, без да нарушиш правило.';

  @override
  String get g50Rule1 =>
      'Докосвай клетка, за да се редуват: празна, 0, 1 и пак празна.';

  @override
  String get g50Rule2 =>
      'Не може три еднакви цифри да са една до друга — нито по ред, нито по колона.';

  @override
  String get g50Rule3 => 'Всеки ред и колона имат по равен брой 0 и 1.';

  @override
  String get g50Rule4 => 'Няма два еднакви реда, нито две еднакви колони.';

  @override
  String get g50Rule5 =>
      'Дадените цифри са оцветени и не могат да се променят.';

  @override
  String get g50Tip1 =>
      'Двойка като 0 0 налага 1 от двете страни — това търси първо.';

  @override
  String get g50Tip2 =>
      'Празно между две еднакви цифри, 1 _ 1, трябва да е другата цифра.';

  @override
  String get g50Tip3 =>
      'Когато ред вече има всичките си единици, останалите клетки са 0.';

  @override
  String get g50AllRules => 'Всички правила са спазени.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клетки нарушават правило.',
      one: '$count клетка нарушава правило.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'Мрежата е пълна, но нещо не е наред.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остават $count клетки за попълване.',
      one: 'Остава $count клетка за попълване.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'Скрий грешките';

  @override
  String get commonShowMistakes => 'Покажи грешките';

  @override
  String get commonClearEntries => 'Изтрий моите числа';

  @override
  String get commonRevealCell => 'Разкрий клетка';

  @override
  String get commonBreaksRule => 'нарушава правило';

  @override
  String get g51Objective =>
      'Разбери коя къща какво има във всяка категория и отговори на въпроса.';

  @override
  String get g51Rule1 => 'Къщите са в редица, номерирани от 1 отляво.';

  @override
  String get g51Rule2 =>
      '„Класика“ е известната загадка с пет къщи. „Лесно“, „Средно“ и „Трудно“ раздават всеки път нова с 3, 4 или 5 къщи.';

  @override
  String get g51Rule3 =>
      'Всяка стойност е точно в една къща, така че на ред в таблицата няма повторения.';

  @override
  String get g51Rule4 =>
      'Докосни клетка, за да обходиш стойностите на категорията.';

  @override
  String get g51Rule5 => 'Условията стигат за точно едно подреждане.';

  @override
  String get g51Tip1 =>
      '„Норвежецът живее в първата къща“ и „В средната къща пият мляко“ определят по една клетка направо — започни оттам.';

  @override
  String get g51Tip2 =>
      '„До“ значи от която и да е страна; „непосредствено отляво“ — не.';

  @override
  String get g51Tip3 =>
      'Списъкът с условия е винаги на едно докосване и откроява онези, на които таблицата ти противоречи.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Противоречиш на $count условия.',
      one: 'Противоречиш на $count условие.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => 'Стойност се повтаря на един и същ ред.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остават $count клетки за откриване.',
      one: 'Остава $count клетка за откриване.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'Загадка';

  @override
  String get g51ClassicOption => 'Класика (5 къщи)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level (къщи: $houses, всеки път нова)';
  }

  @override
  String get g51ClearGrid => 'Изчисти таблицата';

  @override
  String get g51StopChecking => 'Спри проверката';

  @override
  String get g51CheckWork => 'Провери решението ми';

  @override
  String get g51StartOver => 'Отначало';

  @override
  String get g51NewRiddle => 'Нова загадка';

  @override
  String get g51ClassicLine => 'Класическа загадка · 5 къщи';

  @override
  String g51SizeLine(Object level, Object houses) {
    return 'Загадка: $level · къщи: $houses';
  }

  @override
  String get g51Grid => 'Таблица';

  @override
  String get g51Clues => 'Условия';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'Условие $number. $clue';
  }

  @override
  String get g51Contradicts => 'Таблицата ти противоречи на това.';

  @override
  String g51House(Object number) {
    return 'Къща $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, къща $house';
  }

  @override
  String get g51UsedTwice => 'два пъти';

  @override
  String get g51Wrong => 'грешна';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return '$who живее в къща $house.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$a е $b.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return '$a и $b са съседи, като $a е отляво.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return '$a и $b са съседи.';
  }

  @override
  String g51Question(Object who) {
    return 'Кой е $who?';
  }

  @override
  String get g51ClassicQuestion => 'Чия е рибата?';

  @override
  String get g51Classic1 => 'Британецът живее в червената къща.';

  @override
  String get g51Classic2 => 'Шведът гледа кучета.';

  @override
  String get g51Classic3 => 'Датчанинът пие чай.';

  @override
  String get g51Classic4 => 'Зелената къща е непосредствено вляво от бялата.';

  @override
  String get g51Classic5 => 'Стопанинът на зелената къща пие кафе.';

  @override
  String get g51Classic6 => 'Пушачът на Marlboro гледа птици.';

  @override
  String get g51Classic7 => 'Стопанинът на жълтата къща пуши Dunhill.';

  @override
  String get g51Classic8 => 'Човекът в средната къща пие мляко.';

  @override
  String get g51Classic9 => 'Норвежецът живее в първата къща.';

  @override
  String get g51Classic10 => 'Пушачът на Blend живее до стопанина на котка.';

  @override
  String get g51Classic11 => 'Стопанинът на коне живее до пушача на Dunhill.';

  @override
  String get g51Classic12 => 'Пушачът на BlueMaster пие бира.';

  @override
  String get g51Classic13 => 'Германецът пуши Prince.';

  @override
  String get g51Classic14 => 'Норвежецът живее до синята къща.';

  @override
  String get g51Classic15 => 'Пушачът на Blend има съсед, който пие вода.';

  @override
  String get g51CatNationality => 'Народност';

  @override
  String get g51CatColour => 'Цвят';

  @override
  String get g51CatPet => 'Любимец';

  @override
  String get g51CatDrink => 'Напитка';

  @override
  String get g51CatHobby => 'Хоби';

  @override
  String get g51CatSmoke => 'Цигари';

  @override
  String get g51VBrit => 'Британец';

  @override
  String get g51VSwede => 'Швед';

  @override
  String get g51VDane => 'Датчанин';

  @override
  String get g51VNorwegian => 'Норвежец';

  @override
  String get g51VGerman => 'Германец';

  @override
  String get g51VItalian => 'Италианец';

  @override
  String get g51VRed => 'Червен';

  @override
  String get g51VGreen => 'Зелен';

  @override
  String get g51VWhite => 'Бял';

  @override
  String get g51VYellow => 'Жълт';

  @override
  String get g51VBlue => 'Син';

  @override
  String get g51VOrange => 'Оранжев';

  @override
  String get g51VDog => 'Куче';

  @override
  String get g51VCat => 'Котка';

  @override
  String get g51VBird => 'Птица';

  @override
  String get g51VHorse => 'Кон';

  @override
  String get g51VFish => 'Риба';

  @override
  String get g51VRabbit => 'Заек';

  @override
  String get g51VTea => 'Чай';

  @override
  String get g51VCoffee => 'Кафе';

  @override
  String get g51VMilk => 'Мляко';

  @override
  String get g51VJuice => 'Сок';

  @override
  String get g51VWater => 'Вода';

  @override
  String get g51VCocoa => 'Какао';

  @override
  String get g51VBeer => 'Бира';

  @override
  String get g51VChess => 'Шах';

  @override
  String get g51VPainting => 'Рисуване';

  @override
  String get g51VGardening => 'Градинарство';

  @override
  String get g51VCycling => 'Колело';

  @override
  String get g51VMusic => 'Музика';

  @override
  String get g51VReading => 'Четене';

  @override
  String get g51PBrit => 'британецът';

  @override
  String get g51PSwede => 'шведът';

  @override
  String get g51PDane => 'датчанинът';

  @override
  String get g51PNorwegian => 'норвежецът';

  @override
  String get g51PGerman => 'германецът';

  @override
  String get g51PItalian => 'италианецът';

  @override
  String get g51PRed => 'жителят на червената къща';

  @override
  String get g51PGreen => 'жителят на зелената къща';

  @override
  String get g51PWhite => 'жителят на бялата къща';

  @override
  String get g51PYellow => 'жителят на жълтата къща';

  @override
  String get g51PBlue => 'жителят на синята къща';

  @override
  String get g51POrange => 'жителят на оранжевата къща';

  @override
  String get g51PDog => 'стопанинът на куче';

  @override
  String get g51PCat => 'стопанинът на котка';

  @override
  String get g51PBird => 'стопанинът на птица';

  @override
  String get g51PHorse => 'стопанинът на кон';

  @override
  String get g51PFish => 'стопанинът на риба';

  @override
  String get g51PRabbit => 'стопанинът на заек';

  @override
  String get g51PTea => 'пиещият чай';

  @override
  String get g51PCoffee => 'пиещият кафе';

  @override
  String get g51PMilk => 'пиещият мляко';

  @override
  String get g51PJuice => 'пиещият сок';

  @override
  String get g51PWater => 'пиещият вода';

  @override
  String get g51PCocoa => 'пиещият какао';

  @override
  String get g51PChess => 'шахматистът';

  @override
  String get g51PPainting => 'художникът';

  @override
  String get g51PGardening => 'градинарят';

  @override
  String get g51PCycling => 'колоездачът';

  @override
  String get g51PMusic => 'музикантът';

  @override
  String get g51PReading => 'читателят';

  @override
  String get commonClearCell => 'Изчисти клетката';

  @override
  String get commonPickCellFirst => 'първо избери клетка';

  @override
  String get commonRepeated => 'повтаря';

  @override
  String commonNumberButton(Object number) {
    return 'Число $number';
  }

  @override
  String commonNumberCell(Object number) {
    return 'число $number';
  }

  @override
  String get g52Objective =>
      'Постави по две звезди във всеки ред, колона и очертана област.';

  @override
  String get g52Rule1 =>
      'Докосни веднъж за звезда, пак — за изключена клетка, и пак — за изчистване.';

  @override
  String get g52Rule2 => 'Две звезди не бива да се допират — дори по диагонал.';

  @override
  String get g52Rule3 => 'Всеки ред, колона и област имат точно две звезди.';

  @override
  String get g52Rule4 =>
      'Точките са само твои бележки; не влияят на правилата.';

  @override
  String get g52Tip1 =>
      'Област, събрана в два реда, трябва да ползва и двата, така че другите клетки в тези редове отпадат.';

  @override
  String get g52Tip2 =>
      'Щом ред има двете си звезди, изключи остатъка — това обикновено решава съседна област.';

  @override
  String get g52Tip3 =>
      'Звездата изключва всичките осем клетки около себе си — най-силният извод на дъската.';

  @override
  String get g52AllStars => 'Всеки ред, колона и област имат по две звезди.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count звезди нарушават правило.',
      one: '$count звезда нарушава правило.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong =>
      'Всички звезди са поставени, но нещо не е наред.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остават $count звезди.',
      one: 'Остава $count звезда.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'Изчисти моите отметки';

  @override
  String get g52Stars => 'Звезди';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, $count звезди',
      one: '$size×$size, $count звезда',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'Разкрий звезда';

  @override
  String g52Region(Object region) {
    return 'област $region';
  }

  @override
  String get g52Star => 'звезда';

  @override
  String get g52RuledOut => 'изключена';

  @override
  String get g53Objective =>
      'Напълни термометрите, така че числото до всеки ред и колона да е колкото клетките с живак в тях.';

  @override
  String get g53Rule1 =>
      'Живакът се качва от кръглия край и никога не оставя празнини.';

  @override
  String get g53Rule2 =>
      'Докосни клетка, за да напълниш до нея; докосни пак, за да източиш под нея.';

  @override
  String get g53Rule3 =>
      'Термометър може да е празен, пълен догоре или нещо по средата.';

  @override
  String get g53Rule4 =>
      'Всяка клетка на дъската е част от точно един термометър.';

  @override
  String get g53Tip1 =>
      'Ред, чието число е колкото ширината му, е изцяло пълен и това определя долната част на термометрите в него.';

  @override
  String get g53Tip2 =>
      'Нула изпразва всички кръгли краища в линията — а щом краят не може да се пълни, нищо над него не може.';

  @override
  String get g53Tip3 =>
      'Започвай от кръглите краища: живакът трябва да стигне до клетка, преди да продължи нататък.';

  @override
  String get g53AllMatch => 'Всеки ред и колона съвпадат.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count линии имат твърде много живак.',
      one: '$count линия има твърде много живак.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count линии още не съвпадат.',
      one: '$count линия още не съвпада.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'Изпразни всички термометри';

  @override
  String get g53LinesLeft => 'Оставащи линии';

  @override
  String get g53FillOne => 'Напълни един термометър';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'Колона $column: нужни $needed, има $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'Ред $row: нужни $needed, има $has';
  }

  @override
  String g53Thermometer(Object number) {
    return 'термометър $number';
  }

  @override
  String get g53Bulb => 'балонче';

  @override
  String get g53Tip => 'връх';

  @override
  String get g53Middle => 'среда';

  @override
  String get g53Filled => 'пълна';

  @override
  String get g54Rule2 =>
      'Не може три еднакви цифри да са една до друга — по ред или колона.';

  @override
  String get g54Rule5 => 'Оцветените цифри са дадени и не се променят.';

  @override
  String get g54Tip1 =>
      'Двойка като 1 1 налага 0 от двете страни — търси първо тях.';

  @override
  String get g54Tip2 =>
      'Празно между еднакви цифри, 0 _ 0, трябва да е другата цифра.';

  @override
  String get g54Tip3 =>
      'Всички получават един и същ дневен пъзел, така че решеният остава решен до утре.';

  @override
  String get g54DailyDone => 'Днешният пъзел е решен. Нов — утре.';

  @override
  String get g54Today => 'Днес';

  @override
  String get g54Daily => 'Дневен';

  @override
  String get g54Practice => 'Тренировка';

  @override
  String g54DailyNumber(Object day) {
    return 'Дневен №$day';
  }

  @override
  String get g55Objective =>
      'Попълни мрежата с височини на сгради, така че всяко число по края да е колкото сградите, видими от тази страна.';

  @override
  String get g55Rule1 =>
      'Всеки ред и колона ползват всяка височина от 1 до размера на мрежата веднъж.';

  @override
  String get g55Rule2 =>
      'Сградата се вижда, освен ако пред нея не стои по-висока.';

  @override
  String get g55Rule3 =>
      'Докосни клетка, после височина. Докосни същата височина пак, за да я изчистиш.';

  @override
  String get g55Rule4 =>
      'Числата извън мрежата броят видимите сгради, гледани навътре.';

  @override
  String get g55Tip1 =>
      'Указание 1 значи, че най-високата сграда е точно на този край.';

  @override
  String get g55Tip2 =>
      'Указание, равно на размера на мрежата, значи постоянно изкачване: 1, 2, 3 и т.н.';

  @override
  String get g55Tip3 =>
      'Указание 2 при 4×4 изключва най-високата сграда от двете клетки най-близо до този край.';

  @override
  String get g55AllClues => 'Всички указания съвпадат.';

  @override
  String get g55HeightRepeated => 'Височина се повтаря в ред или колона.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count линии не отговарят на указанията.',
      one: '$count линия не отговаря на указанието.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'Избери височина за тази клетка.';

  @override
  String g55HeightButton(Object height) {
    return 'Височина $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'височина $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'Горно указание $number: видими $clue, в момента $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'Долно указание $number: видими $clue, в момента $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'Ляво указание $number: видими $clue, в момента $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'Дясно указание $number: видими $clue, в момента $visible';
  }

  @override
  String get g55NoMatch => 'не съвпада';

  @override
  String get g56Objective =>
      'Попълни мрежата, така че всеки ред и колона да ползват всяка стойност веднъж и всеки знак между клетки да е верен.';

  @override
  String get g56Rule1 =>
      'Ред или колона в мрежа N×N ползва всяка стойност от 1 до N веднъж.';

  @override
  String get g56Rule2 =>
      'Знаците между клетките сочат към по-малката стойност.';

  @override
  String get g56Rule3 =>
      'Докосни клетка, после стойност. Докосни същата стойност пак, за да я изчистиш.';

  @override
  String get g56Rule4 =>
      'Само някои клетки са дадени — знаците носят по-голямата част от пъзела.';

  @override
  String get g56Tip1 =>
      'Верига от знаци в една посока определя цялата поредица: при 5×5 a < b < c < d < e може да е само 1 2 3 4 5.';

  @override
  String get g56Tip2 =>
      'Клетка от голямата страна на знак не може да е 1, а от малката — не може да е N.';

  @override
  String get g56Tip3 =>
      'Всеки знак е нужен — ако можеш да пренебрегнеш някой, някъде си сгрешил.';

  @override
  String get g56AllSigns => 'Всички знаци са верни.';

  @override
  String get g56ValueRepeated => 'Стойност се повтаря в ред или колона.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Противоречиш на $count знака.',
      one: 'Противоречиш на $count знак.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'Избери стойност за тази клетка.';

  @override
  String g56ValueButton(Object value) {
    return 'Стойност $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'стойност $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'Знак между ред $row1, колона $col1 и ред $row2, колона $col2: първата е по-малка';
  }

  @override
  String get g56Contradicted => 'нарушен';

  @override
  String get g57Objective =>
      'Попълни мрежата с числата от 1 нагоре, така че всяко да се допира до следващото.';

  @override
  String get g57Rule1 =>
      'Допирът включва и диагоналите, така че числото има до осем съседа.';

  @override
  String get g57Rule2 =>
      'Всяка клетка се ползва точно веднъж и всяко число се среща веднъж.';

  @override
  String get g57Rule3 =>
      'Докосни клетка, после число. Докосни същото число пак, за да го изчистиш.';

  @override
  String get g57Rule4 => 'Първото и последното число винаги са дадени.';

  @override
  String get g57Tip1 =>
      'Работи навън от дадено число — съседите му са единствените места за следващото.';

  @override
  String get g57Tip2 =>
      'Когато две дадени числа са близо, преброй клетките между тях: разстоянието трябва да се покрие точно.';

  @override
  String get g57Tip3 =>
      'Ъгловата клетка има само трима съседи, така че веригата обикновено минава право през нея.';

  @override
  String get g57ChainDone => 'Веригата минава докрай.';

  @override
  String get g57NumberTwice => 'Число е използвано повече от веднъж.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count числа не се допират до следващото.',
      one: '$count число не се допира до следващото.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'Избери число за тази клетка.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остават $count клетки — следващо е $next.',
      one: 'Остава $count клетка — следващо е $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'вече поставено';

  @override
  String get g57NextNeeded => 'следващото нужно';

  @override
  String get g57NotTouchingNext => 'не се допира до следващото';

  @override
  String get g58Objective =>
      'Попълни мрежата с числата от 1 нагоре, така че всяко да е до следващото.';

  @override
  String get g58Rule1 =>
      '„До“ значи само по ред или колона — диагоналите не се броят.';

  @override
  String get g58Tip1 =>
      'Само с четири посоки ъгловата клетка има двама съседи — веригата трябва да завие там.';

  @override
  String get g58Tip2 =>
      'Между две дадени числа с разлика две има точно една клетка и тя трябва да се допира до двете.';

  @override
  String get g58Tip3 =>
      'Това е Хидато без диагонали, затова всяка стъпка е много по-принудена.';

  @override
  String get g59Objective =>
      'Попълни мрежата, така че всеки ред и колона да имат всяка цифра веднъж и всеки кафез да дава целта си.';

  @override
  String get g59Rule1 =>
      'Докосни клетка, после докосни цифра, за да я поставиш.';

  @override
  String get g59Rule2 =>
      'Кафезът е групата с удебелен контур; в етикета действието е отпред, например +12 или ×24.';

  @override
  String get g59Rule3 => 'Изваждането и делението важат в двете посоки.';

  @override
  String get g59Rule4 => 'Кафез само с число просто съдържа тази цифра.';

  @override
  String get g59Tip1 =>
      'Кафез от две клетки с голямо произведение обикновено има само една подходяща двойка.';

  @override
  String get g59Tip2 =>
      'Започни там, където кафез пресича почти пълен ред — кафезът стеснява цифрата, а редът изключва останалите.';

  @override
  String get g59Tip3 =>
      'Калкудоку е същият пъзел като „Математически кафези“, само действието е отпред.';

  @override
  String get g60Objective =>
      'Попълни всяка област с числата от 1 до големината ѝ, така че никои две допиращи се клетки да нямат еднакво число.';

  @override
  String get g60Rule1 =>
      'Област от три клетки съдържа 1, 2 и 3 — всяко точно веднъж.';

  @override
  String get g60Rule2 =>
      'Допирът включва и диагоналите, така че числото има до осем съседа, в които не може да се повтаря.';

  @override
  String get g60Rule4 =>
      'Дадените числа са с удебелен шрифт и не могат да се променят.';

  @override
  String get g60Tip1 =>
      'Започни с най-малките области. Област от две клетки има само два варианта.';

  @override
  String get g60Tip2 =>
      'Една 1 изключва 1 във всичките осем клетки около нея, което често веднага решава съседна област.';

  @override
  String get g60Tip3 =>
      'Когато голяма област обгръща малка, малката обикновено се решава първа.';

  @override
  String get g60AllRegions => 'Всяка област е попълнена правилно.';

  @override
  String get g60RepeatedInRegion => 'Число се повтаря в една област.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count двойки допиращи се клетки с еднакво число.',
      one: '$count двойка допиращи се клетки с еднакво число.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'В тази област са числата от 1 до $highest — избери едно.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остават $count клетки.',
      one: 'Остава $count клетка.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'твърде голямо за тази област';

  @override
  String g60Region(Object region, Object size) {
    return 'област $region с $size клетки';
  }

  @override
  String get g61Objective =>
      'Раздели цялата мрежа на области, по една около всяка точка, така че всяка да изглежда еднакво след половин завъртане около точката си.';

  @override
  String get g61Rule1 =>
      'Всяка клетка е в точно една област, а всяка област има точно една точка.';

  @override
  String get g61Rule2 =>
      'Областта не бива да се променя при завъртане на 180° около своята точка.';

  @override
  String get g61Rule3 =>
      'Областта трябва да е свързана — клетки, допиращи се само в ъгъл, не са свързани.';

  @override
  String get g61Rule4 =>
      'Докосни клетка, за да я дадеш на най-близката възможна галактика. Докосни пак за следващите, а задръж, за да я изчистиш.';

  @override
  String get g61Tip1 =>
      'Всяко докосване взима клетката и огледалната ѝ наведнъж, така че винаги поставяш симетрична двойка.';

  @override
  String get g61Tip2 =>
      'Започни с ъглите и краищата. Клетка близо до ръба може да е само на точка близо до него, затова често има един избор.';

  @override
  String get g61Tip3 =>
      'Точка в средата на клетка може да притежава само нея; точка на ръб или ъгъл винаги има поне две или четири.';

  @override
  String get g61AllWhole => 'Всяка галактика е цяла и симетрична.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count галактики не са свързани.',
      one: '$count галактика не е свързана.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клетки нямат огледални в галактиките си.',
      one: '$count клетка няма огледална в галактиката си.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => 'Всички клетки са раздадени — провери формите.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остават $count клетки. Пълниш галактика $galaxy.',
      one: 'Остава $count клетка. Пълниш галактика $galaxy.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'Изчисти разпределението ми';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count галактики',
      one: '$size×$size · $count галактика',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return 'Галактика $number';
  }

  @override
  String g61GalaxyCell(Object number) {
    return 'галактика $number';
  }

  @override
  String get g61Unclaimed => 'свободна';

  @override
  String get g61Dot => 'точка';

  @override
  String g61OutOfReach(Object number) {
    return 'недостъпна за галактика $number';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count варианта',
      one: '$count вариант',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'Оцвети всяка клетка светло или тъмно, така че всеки цвят да е една свързана област и никой квадрат 2×2 да не е в един цвят.';

  @override
  String get g62Rule1 =>
      'Свързани значи долепени по страна — допирът в ъгъл не се брои.';

  @override
  String get g62Rule2 =>
      'Всяка клетка накрая е в единия или другия цвят; никоя не остава празна.';

  @override
  String get g62Rule3 =>
      'Докосвай клетка, за да се редуват: празна, светла, тъмна, празна.';

  @override
  String get g62Rule4 =>
      'Дадените клетки са отбелязани и не могат да се променят.';

  @override
  String get g62Tip1 =>
      'Търси клетка, в която единият цвят би направил блок 2×2. Тогава другият е задължителен.';

  @override
  String get g62Tip2 =>
      'Цвят не може да бъде ограден. Ако оцветяването на клетка би разделило област на две, тя е в другия цвят.';

  @override
  String get g62Tip3 =>
      'Ъглите са добро начало: ъгъл и двата му съседа често се решават взаимно.';

  @override
  String get g62AllWhole => 'И двете области са цели, без блок 2×2.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count квадрата 2×2 са в един цвят.',
      one: '$count квадрат 2×2 е в един цвят.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'Светлата област е на повече от едно парче.';

  @override
  String get g62DarkSplit => 'Тъмната област е на повече от едно парче.';

  @override
  String get g62BothSplit => 'И двете области са на повече от едно парче.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остават $count клетки за оцветяване.',
      one: 'Остава $count клетка за оцветяване.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'Изчисти цветовете ми';

  @override
  String get g62Light => 'светла';

  @override
  String get g62Dark => 'тъмна';

  @override
  String get g62InBlock => 'в квадрат 2 на 2 от един цвят';

  @override
  String get g63Objective =>
      'Пълен комплект домина е нареден с лицето нагоре, но линиите между тях липсват. Съчетавай съседни клетки, за да намериш всяко домино.';

  @override
  String get g63Rule1 => 'Всяко домино покрива две клетки с обща страна.';

  @override
  String get g63Rule2 =>
      'Всяко домино от комплекта се среща точно веднъж, така че две двойки не могат да са еднакви.';

  @override
  String get g63Rule3 => 'Всяка клетка е част от точно едно домино.';

  @override
  String get g63Rule4 =>
      'Докосни клетка, после съседна, за да ги съчетаеш; докосни два пъти съчетана клетка, за да я разделиш.';

  @override
  String get g63Tip1 =>
      'Започни с двойка числа, която се среща само веднъж в мрежата — това домино има само едно място.';

  @override
  String get g63Tip2 =>
      'Списъкът отдолу показва кои домина още ти липсват. Струва си да гледаш число, което се среща рядко.';

  @override
  String get g63Tip3 =>
      'Клетка в ъгъл има само два съседа, така че често се решава рано.';

  @override
  String get g63AllFound => 'Всички домина са намерени.';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'Ползваш $dominoes повече от веднъж.';
  }

  @override
  String get g63TapNeighbour => 'Сега докосни съседна клетка.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остават $count домина.',
      one: 'Остава $count домино.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'Изчисти двойките ми';

  @override
  String g63Set(Object range) {
    return 'Комплект $range';
  }

  @override
  String get g63RevealDomino => 'Разкрий домино';

  @override
  String g63Domino(Object low, Object high) {
    return 'Домино $low $high';
  }

  @override
  String get g63ToFind => 'за намиране';

  @override
  String get g63Found => 'намерено';

  @override
  String get g63Paired => 'съчетана';

  @override
  String get g63Unpaired => 'несъчетана';

  @override
  String get g63Duplicate => 'повторено домино';

  @override
  String get g64Objective =>
      'Начертай една затворена примка през кръговете. Тя минава между съседни клетки, не се пресича и не е нужно да мине през всяка.';

  @override
  String get g64Rule1 =>
      'Бял кръг: примката минава право и трябва да завие поне в една от клетките от двете му страни.';

  @override
  String get g64Rule2 =>
      'Черен кръг: примката завива в кръга и трябва да мине право през двете клетки от двете страни.';

  @override
  String get g64Rule3 =>
      'Докосни между две съседни клетки, за да начертаеш или изтриеш отсечката.';

  @override
  String get g64Rule4 => 'Всеки кръг трябва да е на примката.';

  @override
  String get g64Tip1 =>
      'Черен кръг на ръба на мрежата може да завие само по един начин, затова започни оттам.';

  @override
  String get g64Tip2 =>
      'Два бели кръга един до друг трябва да са прави, така че примката минава право през двата и завива точно след тях.';

  @override
  String get g64Tip3 =>
      'Черен кръг иска по две клетки прав път от всяка страна, така че не може да е до ръба в посоката си.';

  @override
  String get g64AllDone => 'Една примка и всички кръгове са спазени.';

  @override
  String get g64TapBetween =>
      'Докосни между две клетки, за да начертаеш отсечка.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клетки имат повече от две отсечки.',
      one: '$count клетка има повече от две отсечки.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count свободни края — примката трябва да се затвори.',
      one: '$count свободен край — примката трябва да се затвори.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count кръга не са спазени.',
      one: '$count кръг не е спазен.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Начертани $count отсечки.',
      one: 'Начертана $count отсечка.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'Изтрий примката ми';

  @override
  String get g64Circles => 'Кръгове';

  @override
  String get g64RevealSegment => 'Разкрий отсечка';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'Отсечка между ред $row1, колона $col1 и ред $row2, колона $col2';
  }

  @override
  String get g64Drawn => 'начертана';

  @override
  String get g65Objective =>
      'Потъмни клетки, така че до всеки ъгъл с число да се допират точно толкова потъмнени клетки и всички непотъмнени да останат свързани.';

  @override
  String get g65Rule1 =>
      'Числото стои в ъгъл, а не в клетка, и брои клетките около този ъгъл — четири вътре в мрежата, две по ръба, една в ъгъла ѝ.';

  @override
  String get g65Rule2 =>
      'Непотъмнените клетки образуват поточето и то трябва да е едно цяло: долепени по страна, никога само в ъгъл.';

  @override
  String get g65Rule3 =>
      'Докосвай клетка, за да се редуват: празна, потъмнена, чиста, празна.';

  @override
  String get g65Rule4 =>
      'Отбелязването като чиста е бележка за теб, а поточето се оценява по тези клетки.';

  @override
  String get g65Tip1 =>
      '0 решава всички клетки около себе си наведнъж, същото прави и 4.';

  @override
  String get g65Tip2 =>
      'Ъгълът на мрежата се допира до една клетка, така че числото му е отговорът за нея.';

  @override
  String get g65Tip3 =>
      'Пази се от потъмнен диагонал: две клетки, срещащи се само в ъгъл, не свързват поточето и диагоналът го разсича.';

  @override
  String get g65AllDone => 'Всички ъгли съвпадат и поточето е цяло.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ъгъла вече не могат да се изпълнят.',
      one: '$count ъгъл вече не може да се изпълни.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'Поточето е на повече от едно парче.';

  @override
  String get g65AllDecided => 'Всички клетки са решени — провери ъглите.';

  @override
  String get g65ClearShading => 'Изчисти оцветяването ми';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'Ъгъл $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => 'не може да се изпълни';

  @override
  String get g65Clear => 'чиста';

  @override
  String get g65BesideBroken => 'до ъгъл, който не може да се изпълни';

  @override
  String get commonTurn => 'Завърти';

  @override
  String get commonFlip => 'Обърни';

  @override
  String get commonPickPieceFirst => 'Първо избери фигура.';

  @override
  String get commonPieceNoFit => 'Фигурата не се побира там.';

  @override
  String commonPiece(Object name) {
    return 'Фигура $name';
  }

  @override
  String get commonInTray => 'в таблата';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'на дъската, ред $row, колона $col';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'завъртане $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return 'Поставени фигури: $placed от $total.';
  }

  @override
  String get g66Objective =>
      'Потъмни правоъгълник около всяко число, толкова голям, колкото казва числото, а непотъмнената вода остане на едно парче.';

  @override
  String get g66Rule1 =>
      'Всеки потъмнен блок е правоъгълник с точно едно число и площта му е равна на него.';

  @override
  String get g66Rule2 =>
      'Два потъмнени правоъгълника никога не се допират, дори в ъгъл.';

  @override
  String get g66Rule3 =>
      'Всички непотъмнени клетки трябва да са свързани по страни.';

  @override
  String get g66Rule4 => 'Никой блок 2×2 не бива да е изцяло непотъмнен.';

  @override
  String get g66Rule5 =>
      'Докосвай клетка, за да се редуват: празна, вода, потъмнена, празна.';

  @override
  String get g66Tip1 =>
      '1 е сам по себе си правоъгълник, така че всички клетки около него са вода.';

  @override
  String get g66Tip2 =>
      'Правилото против 2×2 върши работата: всеки квадрат 2×2 вода значи, че правоъгълник трябва да влезе в него.';

  @override
  String get g66Tip3 =>
      'Число близо до ръба има по-малко възможни форми — 6 на една клетка от края може да е само 2×3.';

  @override
  String get g66AllDone => 'Всички правоъгълници пасват и водата е цяла.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count блока 2×2 са изцяло вода.',
      one: '$count блок 2×2 е изцяло вода.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'Потъмнен блок не е правоъгълник.';

  @override
  String get g66WrongNumber => 'Потъмнен блок не отговаря на числото си.';

  @override
  String get g66CornerTouch => 'Два потъмнени блока се срещат в ъгъл.';

  @override
  String get g66WaterSplit => 'Водата е на повече от едно парче.';

  @override
  String get g66AllDecided =>
      'Всички клетки са решени — провери правоъгълниците.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остават $count клетки за решаване.',
      one: 'Остава $count клетка за решаване.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'вода';

  @override
  String get g67Objective =>
      'Сложи черни триъгълници в белите клетки, така че всяка останала бяла площ да е правоъгълник — изправен или наклонен на 45°.';

  @override
  String get g67Rule1 =>
      'Триъгълникът запълва половин клетка, разрязана по диагонала. Най-много един на клетка.';

  @override
  String get g67Rule2 =>
      'Числото на черна стена брои триъгълниците в клетките точно до нея.';

  @override
  String get g67Rule3 =>
      'Докосни близо до ъгъл на клетка, за да сложиш триъгълник там; докосни същия ъгъл пак, за да го махнеш.';

  @override
  String get g67Rule4 =>
      'Докосни средата на клетка, за да ѝ сложиш точка — бележка, че там няма триъгълник.';

  @override
  String get g67Tip1 => '0 значи, че всяка клетка до нея остава изцяло бяла.';

  @override
  String get g67Tip2 =>
      'Наклонените правоъгълници са обградени с триъгълници по целия ръб — четири правят най-малкия ромб.';

  @override
  String get g67Tip3 =>
      'Белият ъгъл никога не е остър: ако площ би завършила с клин от 45°, нещо наблизо не е наред.';

  @override
  String get g67AllDone => 'Всяка бяла площ е правоъгълник.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count числа вече не могат да се изпълнят.',
      one: '$count число вече не може да се изпълни.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle => 'Бяла площ вече не може да стане правоъгълник.';

  @override
  String get g67TapCorner => 'Докосни ъгъл на клетка, за да сложиш триъгълник.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Поставени $count триъгълника.',
      one: 'Поставен $count триъгълник.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'Изчисти триъгълниците ми';

  @override
  String get g67Triangles => 'Триъгълници';

  @override
  String g67WallNumbered(Object number) {
    return 'стена с число $number';
  }

  @override
  String get g67CannotMeet => 'не може да се изпълни';

  @override
  String get commonSatisfied => 'изпълнено';

  @override
  String get g67TriNE => 'триъгълник в горния десен ъгъл';

  @override
  String get g67TriSE => 'триъгълник в долния десен ъгъл';

  @override
  String get g67TriSW => 'триъгълник в долния ляв ъгъл';

  @override
  String get g67TriNW => 'триъгълник в горния ляв ъгъл';

  @override
  String get g67Dotted => 'с точка';

  @override
  String get g67BreaksRectangle => 'разваля правоъгълник';

  @override
  String get g68Objective =>
      'Нареждай фигури на дъската и чисти линии колкото можеш по-дълго.';

  @override
  String get g68Rule1 =>
      'Завлечи фигура от таблата на дъската. Или я докосни, после докосни къде да е средата ѝ.';

  @override
  String get g68Rule2 =>
      'Ред или колона с всички клетки запълнени се изчиства веднага.';

  @override
  String get g68Rule3 =>
      'Фигурите не се въртят. Нови три идват, щом поставиш и трите.';

  @override
  String get g68Rule4 =>
      'Играта свършва, когато никоя от останалите фигури не се побира.';

  @override
  String get g68Rule5 =>
      'Всяка поставена клетка носи 1 точка. Линия носи 10, а няколко наведнъж — повече: 30 за две, 60 за три.';

  @override
  String get g68Tip1 =>
      'Пази място за големия квадрат 3×3 и правата петица — те искат най-много.';

  @override
  String get g68Tip2 =>
      'Ред и колона, изчистени заедно, се броят за две линии.';

  @override
  String get g68NoRoom => 'Няма място за нито една фигура.';

  @override
  String get g68TapMiddle => 'Докосни къде да е средата на фигурата.';

  @override
  String get g68DragHint =>
      'Завлечи фигура на дъската или я докосни, после клетка.';

  @override
  String get g68Lines => 'Линии';

  @override
  String get g68NoRoomBanner => 'Няма повече място';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Краен резултат: $score · $count линии',
      one: 'Краен резултат: $score · $count линия',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'запълнена';

  @override
  String g68PieceOf(Object number) {
    return 'Фигура $number от 3';
  }

  @override
  String get g68Placed => 'поставена';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count квадратчета',
      one: '$count квадратче',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return 'ширина $width, височина $height';
  }

  @override
  String get g68FitsNowhere => 'не се побира никъде';

  @override
  String get g69Objective =>
      'Запълни точно тъмния силует с всичките седем фигури: два големи триъгълника, един среден, два малки, квадрат и успоредник.';

  @override
  String get g69Rule1 =>
      'Завлечи фигура от таблата на дъската или я докосни, после докосни дъската.';

  @override
  String get g69Rule2 =>
      'Влачи фигура по дъската, за да я преместиш. Докосни я, за да я избереш.';

  @override
  String get g69Rule3 =>
      'С бутоните под дъската завъртай избраната фигура на четвърт оборот, обръщай я или я връщай в таблата.';

  @override
  String get g69Rule4 =>
      'Фигурите не бива да се застъпват или да стърчат. Брои се всяко подреждане, което запълва формата.';

  @override
  String get g69Tip1 =>
      'Първо постави двата големи триъгълника — те определят по-голямата част от формата.';

  @override
  String get g69Tip2 => 'Само успоредникът се променя при обръщане.';

  @override
  String get g69Tip3 =>
      'Фигурата е нарисувана завъртяна на 45° спрямо обичайната, така че класическият квадрат стои на ъгъл.';

  @override
  String get g69Filled => 'Силуетът е запълнен.';

  @override
  String get g69Overlap => 'Две фигури се застъпват.';

  @override
  String get g69Spill => 'Фигура стърчи извън формата.';

  @override
  String get g69DragHint => 'Завлечи фигура върху силуета.';

  @override
  String get g69BackToTray => 'Върни в таблата';

  @override
  String g69Board(Object name, Object covered) {
    return 'Дъска, силует „$name“, покрити части: $covered от 32';
  }

  @override
  String get g69PieceLarge => 'голям триъгълник';

  @override
  String get g69PieceMedium => 'среден триъгълник';

  @override
  String get g69PieceSmall => 'малък триъгълник';

  @override
  String get g69PieceSquare => 'квадрат';

  @override
  String get g69PieceParallelogram => 'успоредник';

  @override
  String get g69Square => 'Квадрат';

  @override
  String get g69Rectangle => 'Правоъгълник';

  @override
  String get g69Triangle => 'Триъгълник';

  @override
  String get g69Parallelogram => 'Успоредник';

  @override
  String get g69Trapezoid => 'Трапец';

  @override
  String get g69House => 'Къща';

  @override
  String get g69Arrow => 'Стрела';

  @override
  String get g69Hexagon => 'Шестоъгълник';

  @override
  String get g69Sailboat => 'Платноходка';

  @override
  String get g69Tent => 'Палатка';

  @override
  String get g69Steps => 'Стъпала';

  @override
  String get g69Bridge => 'Мост';

  @override
  String get g69LetterT => 'Буква Т';

  @override
  String get g69Boot => 'Ботуш';

  @override
  String get g69Rocket => 'Ракета';

  @override
  String get g69Hourglass => 'Клепсидра';

  @override
  String get g69Lamp => 'Лампа';

  @override
  String get g69Chevron => 'Шеврон';

  @override
  String get g69Signpost => 'Пътен знак';

  @override
  String get g69Turtle => 'Костенурка';

  @override
  String get g70Objective =>
      'Побери всичките дванадесет пентомина в правоъгълника без празнини и застъпвания.';

  @override
  String get g70Rule1 =>
      'Избери фигура от таблата. Завърти или обърни с бутоните, после я завлечи на дъската или докосни къде да е средата ѝ.';

  @override
  String get g70Rule2 => 'Докосни фигура на дъската, за да я вземеш обратно.';

  @override
  String get g70Rule3 =>
      'Всяка дъска побира точно 60 клетки — дванадесет фигури по пет.';

  @override
  String get g70Rule4 =>
      'Часовникът тръгва с първата ти фигура. Най-доброто време се пази за всяка дъска.';

  @override
  String get g70Tip1 =>
      'Запълни първо ъглите и краищата; там X и U са неудобни.';

  @override
  String get g70Tip2 =>
      'Затворена празнина, чийто брой клетки не се дели на пет, не може да се запълни — подсказката казва, когато фигурите ти не могат да се довършат.';

  @override
  String get g70Tip3 => '3×20 има само две решения. 6×10 има 2339.';

  @override
  String get g70NoAnswer =>
      'Тези фигури не могат да останат всички — няма решение с тях.';

  @override
  String get commonHintTimeout => 'Не намерих подсказка навреме. Опитай пак.';

  @override
  String get g70AllFit => 'Всички 12 фигури пасват.';

  @override
  String get g70TurnHint =>
      'Завърти или обърни, после я завлечи или докосни мястото.';

  @override
  String commonLevelNumber(Object number) {
    return 'Ниво $number';
  }

  @override
  String get commonLevelPrevious => 'Предишно ниво';

  @override
  String get commonLevelNext => 'Следващо ниво';

  @override
  String get commonRestartDeal => 'Започни раздаването пак';

  @override
  String get commonPar => 'Пар';

  @override
  String commonParIs(Object par) {
    return 'Пар: $par.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'Перфектно решение — пар $par.';
  }

  @override
  String get commonColorTeal => 'Синьозелен';

  @override
  String get commonColorIndigo => 'Индиго';

  @override
  String get commonColorBrown => 'Кафяв';

  @override
  String get commonColorSilver => 'Сребрист';

  @override
  String get g71Objective =>
      'Преливай, докато всяка епруветка съдържа само един цвят.';

  @override
  String get g71Rule1 =>
      'Докосни епруветка, после докосни къде да излееш. Излива се горният цвят, колкото се побере.';

  @override
  String get g71Rule2 =>
      'Можеш да наливаш върху същия цвят или в празна епруветка.';

  @override
  String get g71Rule3 => '„Отмени“ връща ход. Всяко раздаване може да се реши.';

  @override
  String get g71Tip1 =>
      'Дръж една резервна епруветка празна колкото можеш по-дълго.';

  @override
  String get g71Tip2 =>
      'Ако заседнеш, подсказката казва дали позицията още може да се реши.';

  @override
  String get g71BallNoFit => 'Топката не може да отиде там.';

  @override
  String get g71PourNoFit => 'Не може да се излее там.';

  @override
  String get g71DeadEnd => 'Тази позиция няма решение — отмени няколко хода.';

  @override
  String get g71AllSorted => 'Всички епруветки са сортирани.';

  @override
  String get g71NoMoves => 'Няма ходове — отмени или започни отначало.';

  @override
  String get g71TapBallTarget => 'Сега докосни къде отива горната топка.';

  @override
  String get g71TapPourTarget => 'Сега докосни къде да излееш.';

  @override
  String get g71TapTube => 'Докосни епруветка, после тази за горния ѝ цвят.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сортирано с $count хода',
      one: 'Сортирано с $count ход',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return 'Епруветка $number от $count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'отдолу нагоре: $colours';
  }

  @override
  String get g71Complete => 'готова';

  @override
  String get g72Objective =>
      'Преливай, докато всяка епруветка съдържа един цвят, ниво след ниво.';

  @override
  String get g72Rule3 =>
      'Всяко ниво е постоянен пъзел — в началото шест цвята, накрая дванадесет. Всички имат решение.';

  @override
  String get g72Tip1 =>
      'Напълни рано една епруветка с един цвят: освобождаваш място за останалите.';

  @override
  String get g72Tip2 =>
      'С подсказката провери дали позицията още може да се реши.';

  @override
  String get g73Objective =>
      'Мести топките, докато всяка епруветка съдържа само един цвят.';

  @override
  String get g73Rule1 =>
      'Докосни епруветка, после докосни къде отива горната ѝ топка. Мести се по една топка.';

  @override
  String get g73Rule2 =>
      'Топка може да отиде върху топка от същия цвят или в празна епруветка.';

  @override
  String get g73Tip1 =>
      'Мести по една топка — това иска повече ходове от преливането, затова планирай реда, преди да пълниш резервна епруветка.';

  @override
  String get g74Objective =>
      'Прескачай щифтове, докато остане само един — в средната дупка.';

  @override
  String get g74Rule1 =>
      'Докосни щифт, после празна дупка на две стъпки нагоре, надолу, наляво или надясно. Прескоченият щифт се маха.';

  @override
  String get g74Rule2 =>
      'Играта свършва, когато няма скокове. Един щифт в средата е перфектен край; колкото по-малко остават, толкова по-добре.';

  @override
  String get g74Rule3 => '„Отмени“ връща един скок.';

  @override
  String get g74Tip1 => 'Изчисти рамената на кръста преди средата.';

  @override
  String get g74Tip2 =>
      'Щифтовете, останали в ъгъл на рамо, вече не могат да бъдат достигнати.';

  @override
  String get g74NoJump => 'Този щифт няма скок.';

  @override
  String get g74BadJump => 'Щифтът прескача един съсед в празна дупка.';

  @override
  String get g74DeadEnd =>
      'Тази позиция не може да се довърши — отмени няколко скока.';

  @override
  String get g74HintTimeout =>
      'Не намерих подсказка навреме оттук. Отмени и опитай пак.';

  @override
  String get g74Solved => 'Един щифт, в крайната дупка.';

  @override
  String get g74NotOnFinish => 'Остана един щифт, но не в крайната дупка.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Няма скокове. Остават $count щифта.',
      one: 'Няма скокове. Остава $count щифт.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'Докосни откроена дупка, за да скочиш там.';

  @override
  String get g74TapPeg => 'Докосни щифт, после дупката, където скача.';

  @override
  String get g74Pegs => 'Щифтове';

  @override
  String get g74Jumps => 'Скокове';

  @override
  String g74LeftCount(Object count) {
    return 'Остават: $count';
  }

  @override
  String get g74SolvedBang => 'Решено!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остават $count щифта',
      one: 'Остава $count щифт',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'Последният щифт е в крайната дупка.';

  @override
  String get g74UndoTryAnother => 'Отмени, за да опиташ друго.';

  @override
  String get g74NextPattern => 'Следваща фигура';

  @override
  String get g74PatternPrevious => 'Предишна фигура';

  @override
  String get g74PatternNext => 'Следваща фигура';

  @override
  String get g74Peg => 'щифт';

  @override
  String get g74FinishHole => 'крайна дупка';

  @override
  String get g74CanLand => 'може да кацне тук';

  @override
  String get g75Objective =>
      'Изчисти всяка фигура до един щифт в центъра на ромба.';

  @override
  String get g75Rule2 =>
      'Всяко ниво започва с различна фигура. Дупката с пръстен в средата е мястото за последния щифт.';

  @override
  String get g75Rule3 => '„Отмени“ връща скок. Всяка фигура има решение.';

  @override
  String get g75Tip1 =>
      'Работи отвън навътре: щифтовете далеч от центъра най-трудно се връщат.';

  @override
  String get g75Tip2 =>
      'Подсказката казва и кога позицията вече не може да се довърши.';

  @override
  String get g75Cross => 'Кръст';

  @override
  String get g75LowCross => 'Нисък кръст';

  @override
  String get g75LongCross => 'Дълъг кръст';

  @override
  String get g75Plus => 'Плюс';

  @override
  String get g75Tee => 'Буква Т';

  @override
  String get g75Arrow => 'Стрела';

  @override
  String get g75Fountain => 'Фонтан';

  @override
  String get g75Ring => 'Кръг';

  @override
  String get g75Pyramid => 'Пирамида';

  @override
  String get g75Hourglass => 'Клепсидра';

  @override
  String get g75Window => 'Прозорец';

  @override
  String get g75Diamond => 'Ромб';

  @override
  String get g75Square => 'Квадрат';

  @override
  String get g76Objective =>
      'Отмести другите коли, така че червената да излезе през изхода вдясно.';

  @override
  String get g76Rule1 =>
      'Колите се движат само напред и назад по своята лента.';

  @override
  String get g76Rule2 =>
      'Влачи кола, за да я плъзнеш, или я докосни и после клетка в лентата ѝ.';

  @override
  String get g76Rule3 =>
      'Един ход е едно плъзгане, колкото и далеч. Пар е най-малкият брой ходове за нивото.';

  @override
  String get g76Tip1 =>
      'Мисли отзад напред: какво трябва да мръдне, преди колата, която пречи на червената, да може?';

  @override
  String get g76Tip2 =>
      'Подсказката винаги дава първия ход от най-краткото решение.';

  @override
  String get g76CarBlocked =>
      'Пред колата има преграда. Върни я назад или освободи пътя.';

  @override
  String get g76BlockNoSlide => 'Блокът не може да се плъзне там.';

  @override
  String get g76WayOut => 'Пътят навън е свободен!';

  @override
  String get g76LotEmpty => 'Паркингът е празен!';

  @override
  String get g76DragCar =>
      'Влачи кола по лентата ѝ или я докосни, после клетка.';

  @override
  String get g76DragBlock =>
      'Влачи блок по лентата му или го докосни, после клетка.';

  @override
  String get g76TapLane => 'Докосни клетка в лентата, за да я преместиш там.';

  @override
  String g76TapCar(Object count) {
    return 'Докосни кола, за да тръгне напред, или я влачи. Остават: $count.';
  }

  @override
  String get g76FacingRight => 'сочи надясно';

  @override
  String get g76FacingLeft => 'сочи наляво';

  @override
  String get g76FacingDown => 'сочи надолу';

  @override
  String get g76FacingUp => 'сочи нагоре';

  @override
  String get g76LyingAcross => 'хоризонтално';

  @override
  String get g76StandingUp => 'вертикално';

  @override
  String g76Target(Object letter) {
    return 'Целева кола $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'Кола $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'от ред $row1, колона $col1 до ред $row2, колона $col2';
  }

  @override
  String get g77Objective =>
      'Плъзгай дървените блокове, докато червеният излезе през отвора вдясно.';

  @override
  String get g77Rule1 =>
      'Дългите блокове се плъзгат наляво и надясно, високите — нагоре и надолу.';

  @override
  String get g77Rule2 =>
      'Влачи блок, за да го плъзнеш, или го докосни и после клетка в лентата му.';

  @override
  String get g77Rule3 =>
      'Един ход е едно плъзгане, колкото и далеч. Пар е най-малкият брой ходове за нивото.';

  @override
  String get g77Tip1 =>
      'Намери блока на пътя на червения, после виж какво пречи на него.';

  @override
  String get g77Tip2 => 'Тридесет нива, от два до двадесет и пет хода.';

  @override
  String get g78Objective => 'Изкарай всяка кола от паркинга.';

  @override
  String get g78Rule1 =>
      'Колата излиза напред — накъдето гледат фаровете — щом нищо не ѝ пречи до края.';

  @override
  String get g78Rule2 =>
      'Докосни кола, за да тръгне напред колкото може, и навън, ако пътят е свободен. Влачи я, за да я върнеш назад или да я преместиш по лентата.';

  @override
  String get g78Rule3 =>
      'Един ход е едно каране или едно плъзгане. Пар е най-малкият брой ходове за нивото.';

  @override
  String get g78Tip1 =>
      'Кола с преграда отпред може да трябва да се върне назад, за да мине напречна.';

  @override
  String get g78Tip2 =>
      'Колите пред празна лента винаги могат да тръгнат първи.';

  @override
  String get g79Objective =>
      'Нареди и завърти плочките, така че всяка двойка допиращи се ръбове да съвпада, а гладките ръбове да са отвън.';

  @override
  String get g79Rule1 =>
      'Докосни плочка, за да я завъртиш на четвърт оборот по часовниковата стрелка.';

  @override
  String get g79Rule2 =>
      'Завлечи плочка върху друга, за да ги размениш — или задръж една и докосни къде да отиде.';

  @override
  String get g79Rule3 =>
      'Ръбовете съвпадат, когато имат един и същ цвят и символ.';

  @override
  String get g79Tip1 => 'Плочките с два гладки ръба са ъгли; с един — страни.';

  @override
  String get g79Tip2 => 'Първо изгради рамката, после работи навътре.';

  @override
  String get g79RedCircle => 'червен кръг';

  @override
  String get g79BlueTriangle => 'син триъгълник';

  @override
  String get g79YellowSquare => 'жълт квадрат';

  @override
  String get g79GreenDiamond => 'зелен ромб';

  @override
  String get g79Flat => 'гладък';

  @override
  String get g79AllMatch => 'Всички ръбове съвпадат.';

  @override
  String get g79TapWhere => 'Докосни къде да отиде плочката.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ръба не съвпадат.',
      one: '$count ръб не съвпада.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count релефни ръба са на рамката.',
      one: '$count релефен ръб е на рамката.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'Докосни за въртене, влачи за размяна.';

  @override
  String get g79HideMismatches => 'Скрий несъвпаденията';

  @override
  String get g79ShowMismatches => 'Покажи несъвпаденията';

  @override
  String get g79PlacePiece => 'Постави плочка';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'плочка: горе $north, вдясно $east, долу $south, вляво $west';
  }

  @override
  String get g79PickedUp => 'вдигната';

  @override
  String get g80Objective =>
      'Постави огледала, така че лазерът да мине през всяка цел.';

  @override
  String get g80Rule1 =>
      'Докосни празна клетка, за да сложиш огледало; докосни пак, за да го завъртиш, и трети път — за да го махнеш.';

  @override
  String get g80Rule2 =>
      'Всяко ниво дава точно толкова огледала, колкото трябват — не повече.';

  @override
  String get g80Rule3 =>
      'Стените спират лъча. Сивите огледала са неподвижни. Целите го пропускат.';

  @override
  String get g80Tip1 => 'Проследи лъча назад от последната цел.';

  @override
  String get g80Tip2 => 'Неподвижно огледало може да ти спести едно свое.';

  @override
  String get g80NoMirrors => 'Нямаш повече огледала — премести вече поставено.';

  @override
  String get g80AllLit => 'Всички цели са осветени.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: 'Осветени: $lit от $all цели.',
      one: 'Осветени: $lit от $all цел.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'Огледала';

  @override
  String get g80Lit => 'Осветени';

  @override
  String get g80Target => 'цел';

  @override
  String get g80TargetLit => 'осветена';

  @override
  String get g80YourMirror => 'твое огледало';

  @override
  String get g80FixedMirror => 'неподвижно огледало';

  @override
  String get commonRestartPuzzle => 'Започни пъзела отначало';

  @override
  String commonRowNumber(Object number) {
    return 'Ред $number';
  }

  @override
  String get commonColorAmber => 'Кехлибарен';

  @override
  String get g81Objective =>
      'Намери скритите в кутията огледала с колкото може по-малко лазери.';

  @override
  String get g81Rule1 =>
      'Докосни отвор на ръба, за да пуснеш лазер. Входът и изходът му се отбелязват с едно и също число.';

  @override
  String get g81Rule2 =>
      'Докосни клетка, за да отбележиш огледало там: / после \\ после нищо.';

  @override
  String get g81Rule3 =>
      'Натисни „Провери“, когато мислиш, че си ги открил. Верен си, ако всеки лазер би излязъл от твоята кутия както от истинската. Грешна проверка струва 5.';

  @override
  String get g81Tip1 =>
      'Лазер, който излиза срещу входа си, не е пресякъл огледало.';

  @override
  String get g81Tip2 =>
      'Резултатът е пуснатите лазери плюс грешните проверки — по-ниско е по-добре.';

  @override
  String get g81Top => 'горе';

  @override
  String get g81Right => 'вдясно';

  @override
  String get g81Bottom => 'долу';

  @override
  String get g81Left => 'вляво';

  @override
  String get g81AlreadyFired =>
      'Вече пуснат — този лазер каза всичко, което може.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Още не: $count лазера биха излезли другояче. Струва $cost.',
      one: 'Още не: $count лазер би излязъл другояче. Струва $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'Открил си ги.';

  @override
  String get g81TapPort => 'Докосни отвор на ръба, за да пуснеш лазер.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return 'Отбелязани огледала: $marked от $total.';
  }

  @override
  String get g81RestartBox => 'Започни кутията отначало';

  @override
  String get g81Lasers => 'Лазери';

  @override
  String g81FoundScore(Object score) {
    return 'Открити с резултат $score';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лазера',
      one: '$count лазер',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count грешни проверки',
      one: '$count грешна проверка',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'Нова кутия';

  @override
  String get commonCheck => 'Провери';

  @override
  String get g81ShowMirror => 'Покажи огледало';

  @override
  String g81Port(Object side, Object number) {
    return 'Отвор $side $number';
  }

  @override
  String get g81Fire => 'изстрел';

  @override
  String g81Shot(Object label) {
    return 'изстрел $label';
  }

  @override
  String get g81Mirror => 'огледало';

  @override
  String get g81Marked => 'белязано';

  @override
  String get g82Objective =>
      'Зачеркни числа, така че останалите във всеки ред и колона да дават числото до него — без цифра два пъти в ред или колона.';

  @override
  String get g82Rule1 =>
      'Докосни число, за да го зачеркнеш; докосни пак, за да го върнеш.';

  @override
  String get g82Rule2 =>
      'Задръж число, за да го оградиш като такова, което със сигурност остава.';

  @override
  String get g82Rule3 =>
      'Числото вдясно е целта на реда; това отдолу — на колоната. Всеки пъзел има точно едно решение.';

  @override
  String get g82Tip1 => 'Две еднакви цифри в ред: поне една трябва да отпадне.';

  @override
  String get g82Tip2 =>
      'Ред, чиито числа вече дават указанието, ги запазва всички.';

  @override
  String get g82AllMet => 'Всички суми са изпълнени без повторения.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count числа се повтарят в готов ред или колона.',
      one: '$count число се повтаря в готов ред или колона.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return 'Изпълнени суми: $met от $total.';
  }

  @override
  String get g82HideRepeats => 'Скрий повторенията';

  @override
  String get g82ShowRepeats => 'Покажи повторенията';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, цел $target, сега $sum';
  }

  @override
  String get g82CrossedOut => 'зачеркнато';

  @override
  String get g82Circled => 'ограден';

  @override
  String get g82RepeatsLine => 'повтаря се в готова линия';

  @override
  String get g83Objective =>
      'Попълни мрежата, така че всеки ред, колона и очертана област да съдържат всяка цифра веднъж.';

  @override
  String get g83Rule1 =>
      'Областите са неправилни: всяка е с удебелен контур и има толкова клетки, колкото е широка мрежата.';

  @override
  String get g83Rule2 =>
      'Докосни клетка, после цифра. Цифрите, които нарушават правило, стават червени.';

  @override
  String get g83Rule3 => 'Всеки пъзел има точно едно решение.';

  @override
  String get g83Tip1 =>
      'Области, издути в ред или колона, могат да приковат цифра към частта от реда извън тях.';

  @override
  String get g83ClearDigits => 'Изчисти моите цифри';

  @override
  String get g83Empty => 'Празна';

  @override
  String get g83Dealing => 'Раздаване на пъзел…';

  @override
  String g83InCage(Object count, Object sum) {
    return 'в кафез от $count клетки със сбор $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return 'кръг на стрелка с $count клетки';
  }

  @override
  String get g83OnArrow => 'на стрелка';

  @override
  String get g84Objective =>
      'Попълни мрежата, така че всеки ред, колона и квадрат да съдържат всяка цифра веднъж — а цифрите по всяка стрелка да дават цифрата в кръга ѝ.';

  @override
  String get g84Rule1 =>
      'Стрелката започва от кръг. Клетките по нея дават сбора на цифрата в кръга; цифрите в тях може да се повтарят, ако не са в един ред, колона или квадрат.';

  @override
  String get g84Tip1 =>
      'Кръгът винаги е по-голям от всяка една цифра по стрелката.';

  @override
  String get g84Tip2 =>
      'Стрелка от две клетки в мрежа 1–9 не може да има 1 или 2 в кръга.';

  @override
  String get g85Objective =>
      'Попълни мрежата, така че всеки ред, колона и квадрат да съдържат всяка цифра веднъж — а цифрите във всеки прекъснат кафез да дават малкото число в ъгъла му.';

  @override
  String get g85Rule1 => 'В един кафез цифра не се повтаря.';

  @override
  String get g85Rule3 =>
      'Всеки пъзел има точно едно решение, често без дадени цифри.';

  @override
  String get g85Tip1 =>
      'Всеки ред, колона и квадрат дават еднакъв сбор: 21 при 6×6, 45 при 9×9.';

  @override
  String get g85Tip2 =>
      'Кафез от две клетки със сбор 3 може да съдържа само 1 и 2.';

  @override
  String get g86Objective =>
      'Постави N дами на дъска N×N, така че никои две да не са в един ред, колона или диагонал — после намери и другите начини.';

  @override
  String get g86Rule1 =>
      'Докосни клетка, за да поставиш дама; докосни пак, за да я махнеш.';

  @override
  String get g86Rule2 =>
      'Дамите, които се бият, стават червени. Потъмнените клетки са под удар.';

  @override
  String get g86Rule3 =>
      'Всеки размер има постоянен брой решения: 2 при 4×4, 92 при 8×8. Всяко намерено се пази.';

  @override
  String get g86Tip1 =>
      'По една дама на ред и колона — започни от горния ред и слизай надолу.';

  @override
  String get g86Tip2 => 'Дама в ъгъл блокира цял диагонал.';

  @override
  String get g86HintSolved =>
      'Решено с подсказка — не се добавя в колекцията ти.';

  @override
  String get g86FoundBefore =>
      'Това вече си го намерил. Изчисти дъската и опитай друго.';

  @override
  String get g86NoAnswer => 'Няма решение с тези дами — махни една.';

  @override
  String get g86NoAttack => 'Никоя дама не бие друга.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дами са под удар.',
      one: '$count дама е под удар.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остава да поставиш $count дами.',
      one: 'Остава да поставиш $count дама.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'Скрий клетките под удар';

  @override
  String get g86ShowAttacked => 'Покажи клетките под удар';

  @override
  String get g86Queens => 'Дами';

  @override
  String get g86NewAnswer => 'Ново решение!';

  @override
  String g86AllFound(Object total, Object size) {
    return 'Откри всичките $total за $size×$size.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return 'Открити $found от $total за $size×$size.';
  }

  @override
  String get g86FindAnother => 'Намери друго';

  @override
  String get g86Clear => 'Изчисти';

  @override
  String get g86Queen => 'дама';

  @override
  String get g86UnderAttackState => 'под удар';

  @override
  String get g86Attacked => 'под удар';

  @override
  String get g87Objective =>
      'Движи коня, така че да стъпи на всяка клетка от дъската точно веднъж.';

  @override
  String get g87Rule1 =>
      'Докосни клетка, за да поставиш коня за начало. При 5×5 обходът може да започне само от отбелязаните клетки.';

  @override
  String get g87Rule2 =>
      'После докосни откроена клетка: конят се мести две клетки в едната посока и една в другата.';

  @override
  String get g87Rule3 =>
      '„Отмени“ връща ход. Числото показва кога е посетена всяка клетка.';

  @override
  String get g87Tip1 =>
      'Първо посещавай клетките с малко изходи — ъглите и краищата.';

  @override
  String get g87Tip2 =>
      'Ако винаги отиваш там, откъдето има най-малко следващи ходове, почти винаги намираш обход.';

  @override
  String get g87NoStart =>
      'Оттам не може да започне обход — избери отбелязана клетка.';

  @override
  String get g87BadMove =>
      'Конят се мести две клетки в едната посока и една в другата, на непосетена клетка.';

  @override
  String get g87TapMarked => 'Докосни отбелязана клетка за старт.';

  @override
  String get g87NoTourQuick => 'Бързо не се намери обход оттук — отмени.';

  @override
  String get g87NoTourFinish =>
      'Оттук обходът не може да се довърши — отмени няколко хода.';

  @override
  String get g87AllVisited => 'Всички клетки са посетени!';

  @override
  String get g87TapPlace => 'Докосни клетка, за да поставиш коня.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Няма ходове след $count клетки — отмени и опитай друг път.',
      one: 'Няма ходове след $count клетка — отмени и опитай друг път.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остават $count клетки.',
      one: 'Остава $count клетка.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'Посетени';

  @override
  String get g87FullTour => 'Пълен обход!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Заседна след $count клетки',
      one: 'Заседна след $count клетка',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'Всички $count клетки, по веднъж.';
  }

  @override
  String get g87UndoAnother => 'Отмени, за да намериш друг път.';

  @override
  String g87Knight(Object move) {
    return 'кон, ход $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'посетена на ход $move';
  }

  @override
  String get g87NotVisited => 'непосетена';

  @override
  String get g87CanJump => 'конят може да скочи тук';

  @override
  String get g87CanStart => 'тук може да започне обход';

  @override
  String get g88Objective =>
      'Оцвети всяка държава, така че две държави с обща граница да не са в един цвят.';

  @override
  String get g88Rule1 =>
      'Избери цвят отдолу, после докосни държава, за да я оцветиш. Докосни я пак със същия цвят или ползвай гумата, за да я изчистиш.';

  @override
  String get g88Rule2 =>
      'Държави, допиращи се само в ъгъл, нямат обща граница.';

  @override
  String get g88Rule3 =>
      'Държавите с точка са оцветени предварително и не се променят. С тях има точно едно решение.';

  @override
  String get g88Rule4 => 'Граница между две държави с един цвят става червена.';

  @override
  String get g88Tip1 =>
      'Търси държава, чиито съседи вече са в три цвята: тя трябва да вземе четвъртия.';

  @override
  String get g88Tip2 =>
      'Всеки цвят има свой знак, така че цветовете се различават и без да ги виждаш.';

  @override
  String g88ColouredIn(Object time) {
    return 'Оцветено за $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count държави',
      one: '$count държава',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'Нова карта';

  @override
  String get g88AllColoured => 'Всички държави са оцветени!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count държави съвпадат по цвят със съсед.',
      one: '$count държава съвпада по цвят със съсед.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'Избери цвят, после докосни държава.';

  @override
  String g88Paint(Object colour) {
    return 'Оцвети в $colour';
  }

  @override
  String get g88Eraser => 'Гума';

  @override
  String g88Country(Object number) {
    return 'Държава $number';
  }

  @override
  String get g88Uncoloured => 'неоцветена';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'граничи с $count държави',
      one: 'граничи с $count държава',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'в цвета на съсед';

  @override
  String get g89Objective =>
      'Мини по всяка линия точно веднъж, без да вдигаш химикалката.';

  @override
  String get g89Rule1 =>
      'Докосни точка, за да опреш химикалката, после влачи по линиите — или докосвай оградените точки една по една.';

  @override
  String get g89Rule2 =>
      'Линия се чертае само веднъж. „Отмени“ връща последната.';

  @override
  String get g89Rule3 =>
      'Ако останалите линии вече не могат да се начертаят всички, веднага разбираш.';

  @override
  String get g89Tip1 =>
      'Преброй линиите във всяка точка. Ако две точки имат нечетен брой, започни от едната — чертежът свършва в другата.';

  @override
  String get g89Tip2 =>
      'Не минавай по линия, която е единственият път обратно към още неначертаните.';

  @override
  String get g89AllDrawn => 'Всички линии са начертани!';

  @override
  String get g89TouchDot => 'Докосни точка, за да опреш химикалката.';

  @override
  String get g89Stuck => 'От тази точка няма линия — отмени.';

  @override
  String get g89CannotFinish =>
      'Останалите линии вече не могат да се начертаят — отмени.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остават $count линии.',
      one: 'Остава $count линия.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'Започни чертежа отначало';

  @override
  String get g89Lines => 'Линии';

  @override
  String g89DrawnIn(Object time) {
    return 'Начертано за $time';
  }

  @override
  String get g89NewDrawing => 'Нов чертеж';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count линии',
      one: '$count линия',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return 'Точка $number';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Остават $left от $total линии',
      one: 'Остава $left от $total линия',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'химикалката е тук';

  @override
  String get g89CanDraw => 'може да чертае дотук';

  @override
  String get g90Objective =>
      'Намирай тройки, докато тестето свърши, колкото можеш по-бързо.';

  @override
  String get g90Rule1 =>
      'Всяка карта има четири белега: брой знаци, цвят, форма и пълнеж.';

  @override
  String get g90Rule2 =>
      'Три карти са тройка, когато всеки белег е еднакъв и на трите или различен и на трите.';

  @override
  String get g90Rule3 =>
      'Докосни три карти. Тройката се маха и се заменя; иначе разбираш кой белег я разваля.';

  @override
  String get g90Rule4 =>
      'Когато на масата няма тройка, се раздават още три карти.';

  @override
  String get g90Tip1 =>
      'За всеки две карти има точно една, която ги допълва. Избери две, пресметни третата и я потърси.';

  @override
  String get g90Tip2 =>
      'Подсказката избира две карти от тройка, но тогава времето не се записва.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count кръга',
      one: '$count кръг',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count триъгълника',
      one: '$count триъгълник',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count квадрата',
      one: '$count квадрат',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'син';

  @override
  String get g90Amber => 'кехлибарен';

  @override
  String get g90Pink => 'розов';

  @override
  String get g90Solid => 'плътен';

  @override
  String get g90Striped => 'раиран';

  @override
  String get g90Outlined => 'само контур';

  @override
  String get g90FeatCount => 'брой';

  @override
  String get g90FeatColour => 'цвят';

  @override
  String get g90FeatShape => 'форма';

  @override
  String get g90FeatFill => 'пълнеж';

  @override
  String g90NotTriple(Object features) {
    return 'Не е тройка — нито всички еднакви, нито всички различни: $features.';
  }

  @override
  String get g90Triple => 'Тройка!';

  @override
  String get g90CardsAdded => 'Няма тройка на масата — добавени са 3 карти.';

  @override
  String get g90HintPicked =>
      'Избрани са две карти от тройка — намери третата.';

  @override
  String g90DeckCleared(Object time) {
    return 'Тестето е изчистено за $time';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тройки',
      one: '$count тройка',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пропуска',
      one: '$count пропуск',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'Тесте: $deck  ·  Пропуски: $misses';
  }

  @override
  String get g90TapThree => 'Докосни три карти, образуващи тройка.';

  @override
  String g90Card(Object number) {
    return 'Карта $number';
  }

  @override
  String get commonPicked => 'избрана';

  @override
  String get g93Objective => 'Открий правилото зад пет числа и кажи шестото.';

  @override
  String get g93Rule1 =>
      'Въведи отговора си с клавиатурата и натисни „Провери“. Имаш два опита.';

  @override
  String get g93Rule2 =>
      'Всеки въпрос има точно един отговор сред 50-те вида редици, които играта знае; правилото се показва после.';

  @override
  String get g93Rule3 =>
      'Верните отговори подред трупат серия. Грешка, отказ или прескачане я прекъсват; верен отговор след подсказка я запазва, но не я увеличава.';

  @override
  String get g93Tip1 =>
      'Виж разликите между числата. Ако се променят, виж разликите между разликите.';

  @override
  String get g93Tip2 =>
      'Ако числата растат много бързо, опитай да разделиш всяко на предишното.';

  @override
  String get g93Tip3 => '„Подсказка“ ти показва разликите.';

  @override
  String g93NotValue(Object value) {
    return 'Не е $value — още един опит.';
  }

  @override
  String get g93Tries => 'Опити';

  @override
  String g93SeqLabel(Object terms) {
    return 'Редица $terms, а после?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'Твоят отговор $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'Разлики: $gaps';
  }

  @override
  String get g93NextSequence => 'Следваща редица';

  @override
  String get g93GiveUp => 'Предай се';

  @override
  String get g93RightHint => 'Вярно — с подсказка.';

  @override
  String g93AnswerIs(Object answer) {
    return 'Отговорът е $answer.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'Всеки път се добавя $a.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'Всеки път се вади $a.';
  }

  @override
  String get g93SeqDoubleEach => 'Всеки път се удвоява.';

  @override
  String get g93SeqTriple => 'Всеки път се умножава по 3.';

  @override
  String get g93SeqTimesTen => 'Всеки път се умножава по 10.';

  @override
  String get g93SeqHalve => 'Всеки път се дели на 2.';

  @override
  String get g93SeqSquares => 'Квадрати: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'Добавя се $a, после $b, редуват се.';
  }

  @override
  String get g93SeqEachTwice => 'Всяко число по два пъти, нагоре.';

  @override
  String get g93SeqTriangles => 'Триъгълни числа: всеки път с едно повече.';

  @override
  String get g93SeqCubes => 'Кубове: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'Сборът на двете предишни.';

  @override
  String get g93SeqTimesFour => 'Всеки път се умножава по 4.';

  @override
  String get g93SeqTimesFive => 'Всеки път се умножава по 5.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return 'Добавя се $a, после $b, после $c: стъпката расте с 1.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return 'Добавя се $a, после $b, после $c: стъпката расте с $k.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'Квадрати плюс $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'Квадрати минус 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'Удвоява се, после се добавя $a.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'Удвоява се, после се вади $a.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return 'Умножава се по 3, после се вади $a.';
  }

  @override
  String get g93SeqPrimes => 'Прости числа.';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2, 2 × 3, 3 × 4 и т.н.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return 'Добавя се $a, после $b, после $c: стъпката се удвоява.';
  }

  @override
  String get g93SeqOddSquares => 'Квадрати на нечетни числа.';

  @override
  String get g93SeqSquaresDown => 'Квадрати, наобратно.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'Добавя се $a, после се вади $b, редуват се.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'Две редици се редуват: едната добавя $a, другата — $b.';
  }

  @override
  String get g93SeqPowersMinusOne => 'С едно по-малко от 2, 4, 8, 16 и т.н.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'Удвоява се, после се добавя $a, редуват се.';
  }

  @override
  String get g93SeqTimesOneMore =>
      'Умножава се по 2, после по 3, после по 4 и т.н.';

  @override
  String get g93SeqAddThreeBefore => 'Сборът на трите предишни.';

  @override
  String get g93SeqDoubleAddBefore =>
      'Удвои последното число и добави предишното.';

  @override
  String get g93SeqStepsSquares => 'Добавя се 1, после 4, 9, 16: квадрати.';

  @override
  String get g93SeqStepsPrimes => 'Добавя се 2, после 3, 5, 7: прости числа.';

  @override
  String get g93SeqTetrahedral =>
      'Добавят се поред триъгълните числа 1, 3, 6, 10 …';

  @override
  String get g93SeqCubesPlusOne => 'Кубове плюс 1.';

  @override
  String get g93SeqCentredSquares =>
      'Добавя се 4, после 8, после 12: стъпката расте с 4.';

  @override
  String get g93SeqPowersPlusN =>
      '2ⁿ + n: степен на двойката плюс позицията ѝ.';

  @override
  String get g93SeqCollatz =>
      'Четно число се дели на 2; нечетно — по 3 плюс 1.';

  @override
  String get g93SeqAddDigits => 'Към числото се добавят собствените му цифри.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'Накрая се дописва още едно $a.';
  }

  @override
  String get g93SeqNextDigit => 'Накрая се дописва следващата цифра.';

  @override
  String get g93SeqTimesMinusTwo => 'Всеки път се умножава по −2.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return 'Вади се $a, после $b, после $c: всеки път с едно повече.';
  }

  @override
  String get g93SeqDivideThree => 'Всеки път се дели на 3.';

  @override
  String get g93SeqTimesTwoThree => 'Умножава се по 2, после по 3, редуват се.';

  @override
  String get g93SeqPrimeSquares => 'Квадрати на прости числа.';

  @override
  String get g93SeqSumBefore => 'Всяко число е сборът на всички преди него.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'Добавя се $a, после се удвоява, редуват се.';
  }

  @override
  String get commonOpAdd => 'Събиране';

  @override
  String get commonOpSubtract => 'Изваждане';

  @override
  String get commonOpMultiply => 'Умножение';

  @override
  String get commonOpDivide => 'Деление';

  @override
  String commonPlace(Object number) {
    return 'Постави $number';
  }

  @override
  String get commonUsed => 'използвано';

  @override
  String commonMadeFrom(Object expression) {
    return 'получено от $expression';
  }

  @override
  String get commonRound => 'Рунд';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count точки',
      one: '$count точка',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'Следващ рунд';

  @override
  String get commonRight => 'Вярно!';

  @override
  String get commonMinus => 'Минус';

  @override
  String get commonLives => 'Животи';

  @override
  String get commonOutOfLives => 'Няма животи';

  @override
  String commonRightCount(Object count) {
    return 'Верни: $count';
  }

  @override
  String get commonNewRun => 'Нов опит';

  @override
  String get commonYourPick => 'твоят избор';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунди',
      one: '$count секунда',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'Ползвай всичките четири числа по веднъж с + − × ÷, за да получиш 24.';

  @override
  String get g91Rule1 =>
      'Докосни число, действие и друго число: двете стават резултата си на мястото на второто.';

  @override
  String get g91Rule2 =>
      'Продължавай, докато остане едно число. Ако е 24, печелиш.';

  @override
  String get g91Rule3 => 'Делението е точно — дроби като 8/3 се запазват.';

  @override
  String get g91Rule4 =>
      '„Отмени“ връща една стъпка. Всяка задача има решение.';

  @override
  String get g91Rule5 =>
      'Решавай задачи подред, за да трупаш серия. Подсказка, отговор или прескачане я прекъсват.';

  @override
  String get g91Tip1 =>
      'Търси две числа, които заедно дават 24 — 3 и 8, 4 и 6, 2 и 12 — и опитай да получиш едното от останалите.';

  @override
  String get g91Tip2 =>
      'Трудните задачи минават през дроб или имат много малко решения.';

  @override
  String get g91DivZero => 'Не може да се дели на нула.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'Получава се $value, а не 24 — отмени и опитай пак.';
  }

  @override
  String get g91NoLonger => 'От тези вече не може да се получи 24 — отмени.';

  @override
  String g91NextStep(Object step) {
    return 'Следваща стъпка: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression — с помощ';
  }

  @override
  String get g91NextDeal => 'Следваща задача';

  @override
  String get g91OneAnswer => 'Един отговор';

  @override
  String get g91TapNumber => 'Докосни число.';

  @override
  String get g91NowOperation => 'Сега действие — или друго число.';

  @override
  String get g91NowSecond => 'Сега второто число.';

  @override
  String get g91Answer => 'Отговор';

  @override
  String get g92Objective =>
      'Комбинирай шест числа с + − × ÷, за да се приближиш колкото можеш до целта.';

  @override
  String get g92Rule2 =>
      'Всяка стъпка трябва да дава цяло число над нулата. Не е нужно да ползваш всички числа.';

  @override
  String get g92Rule3 =>
      'Ако стигнеш целта, рундът свършва. Иначе натисни „Готово“: брои се най-близкото ти число.';

  @override
  String get g92Rule4 =>
      'Точно — 10 точки, до 5 разлика — 7, до 10 — 5. Играта е пет рунда; всяка цел може да се получи точно.';

  @override
  String get g92Tip1 =>
      'Първо стигни близо до целта с големите числа, после оправи разликата с малките.';

  @override
  String get g92Tip2 =>
      'Обичайният начин е да умножиш по малко число и после да добавиш или извадиш друго.';

  @override
  String get g92SubOrder =>
      'Извади по-малкото от по-голямото — резултатите остават над нулата.';

  @override
  String get g92NotExact => 'Не се дели без остатък.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'Точно! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'Най-близо: $value, разлика $off. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'Един начин: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'Рундове: $scores (от $max)';
  }

  @override
  String get g92Dealing => 'Раздаване…';

  @override
  String g92TargetLabel(Object target) {
    return 'Цел $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'Най-близо досега: $value (разлика $off).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Готово — $count точки',
      one: 'Готово — $count точка',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective => 'Намери едното от пет, което не е като другите.';

  @override
  String get g94Rule1 =>
      'Четири имат нещо общо — форма, цвят, вид число, група думи. Докосни петото.';

  @override
  String get g94Rule2 =>
      'Всеки рунд има точно един отговор; причината се показва след избора.';

  @override
  String get g94Rule3 =>
      'Една игра е 100 рунда с 3 живота. Грешен избор отнема живот.';

  @override
  String get g94Rule4 =>
      'Рундовете стават по-трудни: формите се различават по повече белези, числата следват по-фини правила, а думите идват от по-близки групи.';

  @override
  String get g94Tip1 =>
      'Проверявай всеки белег поред: при фигурите — формата, цвета, пълнежа и големината.';

  @override
  String get g94Tip2 =>
      'При числата опитай четни и нечетни, кратни, квадрати и прости.';

  @override
  String g94AllRounds(Object count) {
    return 'Всичките $count рунда!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'Без животи на рунд $round';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return 'Рунд $round от $total: кое не е на мястото си?';
  }

  @override
  String get g94TapOdd => 'Докосни излишния.';

  @override
  String g94RightReason(Object reason) {
    return 'Вярно! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'Не е то. $reason';
  }

  @override
  String g94Item(Object number) {
    return 'Елемент $number';
  }

  @override
  String get g94TheOdd => 'излишният';

  @override
  String get g95Objective =>
      'Гледай как се чертае шарка по точките, после я начертай пак.';

  @override
  String get g95Rule1 => 'Шарката се чертае линия по линия и после се скрива.';

  @override
  String get g95Rule2 =>
      'Начертай я с едно плъзгане — или докосни точките поред. Линия през неизползвана точка я включва, както при заключване на телефон.';

  @override
  String get g95Rule3 =>
      'Вдигни пръст, за да провериш. Шарките започват с 4 точки и растат с една на всеки два верни отговора, до 9.';

  @override
  String get g95Rule4 =>
      'Имаш 3 живота. Грешна шарка отнема един и показва вярната.';

  @override
  String get g95Tip1 =>
      'Кажи си формата: „надолу, напряко, нагоре по диагонала“.';

  @override
  String get g95Tip2 => 'Гледай откъде започва — първата точка е оградена.';

  @override
  String get g95Watch => 'Гледай…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сега я начертай — $count точки.',
      one: 'Сега я начертай — $count точка.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return 'Точки: $drawn от $total.';
  }

  @override
  String get g95NotQuite => 'Не съвсем — вярната шарка е в зелено.';

  @override
  String get g95ClearDrawing => 'Изчисти чертежа ми';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count верни шарки',
      one: '$count вярна шарка',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return 'Шарка от $count точки';
  }

  @override
  String get g95NextPattern => 'Следваща шарка';

  @override
  String g95Drawn(Object order) {
    return 'начертана $order';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'шарка $order';
  }

  @override
  String get g96Objective =>
      'Намери варианта, който е фигурата, завъртяна — но не обърната.';

  @override
  String get g96Rule1 =>
      'Един вариант е фигурата, завъртяна на четвърт, половин или три четвърти оборот. Другите са огледалният ѝ образ или фигура с преместен квадрат.';

  @override
  String g96Rule2(Object seconds) {
    return 'Всеки рунд има $seconds секунди. Верен избор носи 10 точки плюс по една за всяка оставаща секунда.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'Една игра е $rounds рунда; фигурите растат по пътя.';
  }

  @override
  String get g96Tip1 => 'Избери единия край на фигурата и я проследи наоколо.';

  @override
  String get g96Tip2 =>
      'Огледалният образ никога не съвпада след въртене — гледай от коя страна е издатината.';

  @override
  String get g96QuarterCw => 'четвърт оборот по часовника';

  @override
  String get g96HalfTurn => 'половин оборот';

  @override
  String get g96QuarterCcw => 'четвърт оборот обратно на часовника';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'Времето изтече! Вариант $option беше $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'Вярно — $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'Не е то. Вариант $option беше $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return 'Верни: $right от $total';
  }

  @override
  String g96Shape(Object shape) {
    return 'Фигура: $shape';
  }

  @override
  String get g96Which => 'Коя е завъртяна, а не обърната?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остават $count секунди',
      one: 'Остава $count секунда',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'Вариант $number';
  }

  @override
  String get g96TheTurned => 'завъртяната фигура';

  @override
  String get g97Objective =>
      'Докосни името на цвета, с който е изписана думата — а не самата дума.';

  @override
  String get g97Rule1 => 'СИН, изписано с червено мастило: докосни ЧЕРВЕН.';

  @override
  String get g97Rule2 =>
      'Понякога думата съвпада с мастилото, така че не можеш просто да я избягваш.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'Имаш $seconds секунди. Всеки грешен отговор отнема $penalty от тях и прекъсва серията.';
  }

  @override
  String get g97Rule4 =>
      'Накрая виждаш своя ефект на Струп: колко повече време ти е трябвало, когато думата и мастилото не са съвпадали.';

  @override
  String get g97Tip1 => 'Гледай цвета, не буквите — замъгли леко погледа си.';

  @override
  String get g97Tip2 =>
      'Точността е важна: грешката струва повече време от внимателен отговор.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes грешки, най-добра серия $streak.',
      one: '$mistakes грешка, най-добра серия $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'Несъвпадащите думи те забавиха с $ms мс';
  }

  @override
  String g97Faster(Object ms) {
    return 'При несъвпадащи думи беше с $ms мс по-бърз';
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
  String get g97NameInk => 'Назови цвета на МАСТИЛОТО,\nа не думата.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'Думата $word, цвят на мастилото: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'Вярно — серия $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'Грешно — −$penaltyс';
  }

  @override
  String get g98Objective => 'Докосни, щом панелът стане зелен.';

  @override
  String get g98Rule1 =>
      'Докосни панела, за да започнеш. Чакай, докато е тъмен — чакането е случайно.';

  @override
  String get g98Rule2 => 'Щом стане зелен, докосни колкото можеш по-бързо.';

  @override
  String g98Rule3(Object ms) {
    return 'Докосване преди зеленото или до $ms мс след него (по-бързо от всяка реакция, значи гадаене) е фалстарт: рундът се повтаря.';
  }

  @override
  String get g98Rule4 => 'Десет рунда; резултатът ти е средната стойност.';

  @override
  String get g98Tip1 => 'Дръж пръст точно над панела.';

  @override
  String get g98Tip2 => 'Гледай панела, а не пръста.';

  @override
  String get g98TapToStart => 'Докосни за старт';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count рунда',
      one: '$count рунд',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'СЕГА!';

  @override
  String get g98WaitGreen => 'Чакай зелено…';

  @override
  String g98RoundOf(Object round, Object total) {
    return 'Рунд $round от $total';
  }

  @override
  String get g98TooSoon => 'Твърде рано!';

  @override
  String g98TryAgain(Object round) {
    return 'Докосни, за да опиташ рунд $round пак';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms мс';
  }

  @override
  String g98TapForRound(Object round) {
    return 'Докосни за рунд $round';
  }

  @override
  String g98AverageOf(Object count) {
    return 'Средно от $count';
  }

  @override
  String get g98AvgMs => 'Ср. мс';

  @override
  String get g98BestMs => 'Рекорд мс';

  @override
  String g98AverageMs(Object ms) {
    return 'Средно $ms мс';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'Най-бързо $fastest мс, най-бавно $slowest мс';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фалстарта',
      one: '$count фалстарт',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective => 'Вкарай топчето в целта, без да падне в дупка.';

  @override
  String get g100Rule1 =>
      'Плъзни с пръст или ползвай стрелките, за да наклониш дъската. Топчето се търкаля, докато стена го спре.';

  @override
  String get g100Rule2 =>
      'Ако мине над целта, топчето пада в нея: нивото е преминато.';

  @override
  String get g100Rule3 =>
      'Ако мине над дупка, също пада и се връща в началото.';

  @override
  String g100Rule4(Object levels) {
    return 'Всяко ниво показва своя пар — най-малкия брой ходове. Премини ниво, за да отвориш следващото; нивата са $levels.';
  }

  @override
  String get g100Tip1 =>
      'Мисли отзад напред: кои стени могат да спрат топчето на една линия с целта?';

  @override
  String get g100Tip2 =>
      'Подсказката показва първия ход от най-краткия път от мястото на топчето.';

  @override
  String get g100IntoHole => 'В дупка — обратно в началото.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Ниво $level с $moves хода',
      one: 'Ниво $level с $moves ход',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'Това е пар!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'Ниво $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дупки',
      one: '$count дупка',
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
    return 'Топче на ред $ballRow, колона $ballCol; цел на ред $goalRow, колона $goalCol';
  }

  @override
  String g100Try(Object direction) {
    return 'Опитай $direction.';
  }

  @override
  String get g100Swipe => 'Плъзни, за да наклониш дъската.';

  @override
  String g100Tilt(Object direction) {
    return 'Наклони $direction';
  }

  @override
  String get g94OthersCircles => 'Всички останали са кръгове.';

  @override
  String get g94OthersTriangles => 'Всички останали са триъгълници.';

  @override
  String get g94OthersSquares => 'Всички останали са квадрати.';

  @override
  String get g94OthersPentagons => 'Всички останали са петоъгълници.';

  @override
  String get g94OthersStars => 'Всички останали са звезди.';

  @override
  String get g94OthersBlue => 'Всички останали са сини.';

  @override
  String get g94OthersAmber => 'Всички останали са кехлибарени.';

  @override
  String get g94OthersGreen => 'Всички останали са зелени.';

  @override
  String get g94OthersRed => 'Всички останали са червени.';

  @override
  String get g94OthersSolid => 'Всички останали са плътни.';

  @override
  String get g94OthersOutlined => 'Всички останали са само контури.';

  @override
  String get g94OthersLarge => 'Всички останали са големи.';

  @override
  String get g94OthersSmall => 'Всички останали са малки.';

  @override
  String get g94OthersEven => 'Всички останали са четни.';

  @override
  String get g94OthersOdd => 'Всички останали са нечетни.';

  @override
  String g94OthersMultiple(Object n) {
    return 'Всички останали са кратни на $n.';
  }

  @override
  String get g94OthersTwoDigit => 'Всички останали са двуцифрени.';

  @override
  String get g94OthersSquareNumbers => 'Всички останали са точни квадрати.';

  @override
  String get g94OthersPrime => 'Всички останали са прости числа.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'Сборът на цифрите на останалите е $n.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'Всички останали са плодове — $word не е.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'Всички останали са зеленчуци — $word не е.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'Всички останали са цветове — $word не е.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'Всички останали са бозайници — $word не е.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'Всички останали са птици — $word не е.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'Всички останали са риби — $word не е.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'Всички останали са планети — $word не е.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'Всички останали са метали — $word не е.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'Всички останали са инструменти — $word не е.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'Всички останали са дни от седмицата — $word не е.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'Всички останали са месеци — $word не е.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'Всички останали са части на тялото — $word не е.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'Всички останали са мебели — $word не е.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'Всички останали са сечива — $word не е.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'Всички останали са превозни средства — $word не е.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'Всички останали са дървета — $word не е.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'Всички останали са спортове — $word не е.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'Всички останали са метеорологични явления — $word не е.';
  }

  @override
  String g94ShapeDescription(
    Object size,
    Object fill,
    Object colour,
    Object shape,
  ) {
    return '$size $fill $colour фигура: $shape';
  }

  @override
  String get g94Circle => 'кръг';

  @override
  String get g94Triangle => 'триъгълник';

  @override
  String get g94Square => 'квадрат';

  @override
  String get g94Pentagon => 'петоъгълник';

  @override
  String get g94Star => 'звезда';

  @override
  String get g94DescBlue => 'синя';

  @override
  String get g94DescAmber => 'кехлибарена';

  @override
  String get g94DescGreen => 'зелена';

  @override
  String get g94DescRed => 'червена';

  @override
  String get g94DescSolid => 'плътна';

  @override
  String get g94DescOutlined => 'контурна';

  @override
  String get g94DescLarge => 'голяма';

  @override
  String get g94DescSmall => 'малка';

  @override
  String get g99Objective =>
      'Всяка буква от една поговорка е заменена с друга. Открий коя коя е.';

  @override
  String get g99Rule1 =>
      'Всяка буква стои за една друга, една и съща навсякъде, и никога за себе си.';

  @override
  String get g99Rule2 =>
      'Докосни буква в пъзела, после буквата, за която мислиш, че стои. Всички нейни копия се сменят заедно.';

  @override
  String get g99Rule3 =>
      'Зелените букви са подсказки и не могат да се променят. Буква, ползвана два пъти, става червена.';

  @override
  String get g99Rule4 => 'Реши без подсказки, за да запишеш най-добро време.';

  @override
  String get g99Tip1 =>
      'Еднобуквените думи са A или I. THE е най-честата трибуквена дума.';

  @override
  String get g99Tip2 => 'Най-често срещаната буква обикновено е E, T или A.';

  @override
  String get g99ClearLetters => 'Изчисти буквите ми';

  @override
  String g99CrackedIn(Object time) {
    return 'Разгадано за $time';
  }

  @override
  String get g99NewCipher => 'Нов шифър';

  @override
  String get g99AllPlacedWrong =>
      'Всички букви са поставени, но някои са грешни.';

  @override
  String get g99RedTwice => 'Червена буква е ползвана за две различни.';

  @override
  String get g99TapLetter => 'Докосни буква в пъзела.';

  @override
  String g99PickFor(Object letter) {
    return 'Сега избери за какво стои $letter.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'Шифър $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'чете се $letter';
  }

  @override
  String get g99Unknown => 'неизвестна';

  @override
  String get g99Clue => 'подсказка';

  @override
  String get g99UsedTwice => 'ползвана два пъти';

  @override
  String get g21Objective =>
      'Попълни всяка бяла клетка, така че думите водоравно и отвесно да отговарят на определенията.';

  @override
  String get g21Rule1 =>
      'Докосни клетка, за да я избереш; докосни я пак, за да смениш водоравно и отвесно.';

  @override
  String get g21Rule2 => 'Пиши с клавиатурата отдолу.';

  @override
  String get g21Rule3 => 'Откроеното определение е това, на което отговаряш.';

  @override
  String get g21Rule4 => 'Проверката отбелязва грешните букви в червено.';

  @override
  String get g21Tip1 =>
      'Започни с отговорите, в които си сигурен; пресичанията свършват останалото.';

  @override
  String get g21Tip2 => 'Сигурна пресечна буква изключва повечето варианти.';

  @override
  String get g21ChoosePuzzle => 'Избери пъзел';

  @override
  String get g21CheckLetters => 'Провери буквите';

  @override
  String get g21RevealAnswer => 'Покажи отговора';

  @override
  String g21PuzzleComplete(Object name) {
    return '„$name“ — готово';
  }

  @override
  String get g21Across => 'Водоравно';

  @override
  String get g21Down => 'Отвесно';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction — $clue';
  }

  @override
  String get g21Blocked => 'блокирана';

  @override
  String g21ClueNumber(Object number) {
    return 'определение $number';
  }

  @override
  String get g21Wrong => 'грешна';

  @override
  String g21Key(Object letter) {
    return 'Клавиш $letter';
  }

  @override
  String get settingsRate => 'Оцени Gamez';

  @override
  String get settingsRateSubtitle => 'Остави оценка или отзив в магазина.';

  @override
  String get storeCouldNotOpen => 'Страницата в магазина не може да се отвори.';

  @override
  String get updateTitle => 'Има обновление';

  @override
  String get updateBody =>
      'Излезе нова версия на Gamez. Точките и напредъкът ти се запазват.';

  @override
  String get updateNow => 'Обнови сега';

  @override
  String get updateLater => 'По-късно';

  @override
  String get updateRequiredTitle => 'Нужно е обновление';

  @override
  String get updateRequiredBody =>
      'Тази версия на Gamez вече не се поддържа. Обнови я, за да продължиш да играеш. Точките и напредъкът ти се запазват.';
}
