// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline =>
      '100 логических игр. Выбери любую и побей свой рекорд!';

  @override
  String get homeSearchHint => 'Поиск игр…';

  @override
  String get homeNoResults => 'Игры не найдены.';

  @override
  String get homeCategoryAll => 'Все';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsSectionLook => 'Оформление';

  @override
  String get settingsColors => 'Цвета';

  @override
  String get paletteNamePow => 'Бах';

  @override
  String get paletteNameJungle => 'Джунгли';

  @override
  String get paletteNamePopArt => 'Поп-арт';

  @override
  String get settingsTheme => 'Тема';

  @override
  String get settingsThemeLight => 'Светлая';

  @override
  String get settingsThemeDark => 'Тёмная';

  @override
  String get settingsThemeSystem => 'Как в системе';

  @override
  String get settingsTextSize => 'Размер текста';

  @override
  String get settingsTextSizeStandard => 'Обычный';

  @override
  String get settingsTextSizeLarge => 'Крупный';

  @override
  String get settingsTextSizeLarger => 'Очень крупный';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get settingsLanguageDevice => 'Язык устройства';

  @override
  String get settingsSectionSound => 'Звук и вибрация';

  @override
  String get settingsSounds => 'Звуки';

  @override
  String get settingsSoundsSubtitle =>
      'Комиксовые звуки при ходах, победах и ошибках.';

  @override
  String get settingsVibration => 'Вибрация';

  @override
  String get settingsVibrationSubtitle =>
      'Лёгкая вибрация при ходах, победах и ошибках.';

  @override
  String get settingsMotion => 'Анимация';

  @override
  String get settingsMotionOff =>
      'Анимация выключена: так задано в настройке уменьшения движения на устройстве.';

  @override
  String get settingsMotionOn =>
      'В играх есть анимация. Чтобы её выключить, включите уменьшение движения в настройках устройства.';

  @override
  String get settingsSectionSupport => 'Поддержка и информация';

  @override
  String get settingsAbout => 'О приложении';

  @override
  String get settingsLicenses => 'Лицензии';

  @override
  String get settingsAboutBlurb =>
      '100 логических игр, нарисованных как комикс.';

  @override
  String get feedbackProblemTitle => 'Сообщить о проблеме';

  @override
  String get feedbackIdeaTitle => 'Предложить идею';

  @override
  String get feedbackOtherTitle => 'Отправить отзыв';

  @override
  String get feedbackProblemSubtitle =>
      'Что-то сломано, работает неправильно или непонятно';

  @override
  String get feedbackIdeaSubtitle => 'Идея, с которой Gamez станет интереснее';

  @override
  String get feedbackOtherSubtitle =>
      'Всё остальное, что вы хотите нам рассказать';

  @override
  String get feedbackProblemChip => 'Проблема';

  @override
  String get feedbackIdeaChip => 'Идея';

  @override
  String get feedbackOtherChip => 'Отзыв';

  @override
  String get feedbackCouldNotOpen =>
      'Не удалось открыть сайт. Скопируйте сообщение и вставьте его на ikompoz.com/contact.';

  @override
  String get feedbackCopiedPasteIt =>
      'Скопировано. Вставьте на ikompoz.com/contact.';

  @override
  String get feedbackCopyMessage => 'Скопировать сообщение';

  @override
  String get feedbackContinue => 'Продолжить на ikompoz.com';

  @override
  String get feedbackProblemIntro =>
      'Расскажите, что пошло не так. Мы читаем каждое сообщение, а понятное описание помогает исправить быстрее.';

  @override
  String get feedbackIdeaIntro =>
      'Что сделало бы Gamez лучше для вас? Мы читаем каждую идею — новую игру, новый уровень или небольшое изменение.';

  @override
  String get feedbackOtherIntro =>
      'Что нравится, что не нравится, что хотелось бы изменить. Мы читаем каждое сообщение.';

  @override
  String get feedbackProblemHint =>
      'В какую игру вы играли, что произошло и чего вы ожидали?';

  @override
  String get feedbackIdeaHint =>
      'Во что вы хотели бы играть или что делать, чего сейчас нельзя?';

  @override
  String get feedbackOtherHint => 'Ваше сообщение';

  @override
  String feedbackMinLength(int count) {
    return 'Напишите не меньше $count символов.';
  }

  @override
  String get feedbackPrivacyNote =>
      'Сообщение откроется на нашем сайте, где вы укажете имя и e-mail, чтобы мы могли ответить. Не пишите личные данные в самом сообщении.';

  @override
  String get feedbackIncludeDetails => 'Добавить технические данные';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'Помогает быстрее найти причину. По ним вас нельзя опознать.';

  @override
  String get feedbackHideDetails => 'Скрыть данные';

  @override
  String get feedbackSeeDetails => 'Что отправляется';

  @override
  String get feedbackProblemThanks =>
      'Ваше сообщение уже заполнено на нашем сайте. Укажите там имя и e-mail и нажмите «Отправить». Мы читаем каждое и исправляем, что можем, как можно быстрее.';

  @override
  String get feedbackIdeaThanks =>
      'Ваша идея уже заполнена на нашем сайте. Укажите там имя и e-mail и нажмите «Отправить». Каждое предложение мы читаем и учитываем при планировании.';

  @override
  String get feedbackOtherThanks =>
      'Ваше сообщение уже заполнено на нашем сайте. Укажите там имя и e-mail и нажмите «Отправить» — мы читаем каждое.';

  @override
  String get feedbackAlmostThere => 'Почти готово';

  @override
  String get feedbackYourReference => 'Ваш номер обращения';

  @override
  String get feedbackReferenceNote =>
      'Он указан в теме. Назовите его, если будете писать нам об этом сообщении.';

  @override
  String get commonCopy => 'Копировать';

  @override
  String get commonCopied => 'Скопировано';

  @override
  String get commonDone => 'Готово';

  @override
  String get commonCancel => 'Отмена';

  @override
  String get commonNewGame => 'Новая игра';

  @override
  String get gameRestartTitle => 'Начать новую игру?';

  @override
  String get gameRestartBody => 'Текущий прогресс будет потерян.';

  @override
  String get gameHowToPlay => 'Как играть';

  @override
  String get gameNewGameTooltip => 'Новая игра';

  @override
  String get gameNewPersonalBest => 'Новый личный рекорд!';

  @override
  String get howToPlayObjective => 'Цель';

  @override
  String get howToPlayTips => 'Советы';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'Судоку';

  @override
  String get game03Name => 'Сапёр';

  @override
  String get game04Name => 'Змейка';

  @override
  String get game05Name => 'Падающие блоки';

  @override
  String get game06Name => 'Пятнашки';

  @override
  String get game07Name => 'Четыре в ряд';

  @override
  String get game08Name => 'Японский кроссворд';

  @override
  String get game09Name => 'Угадай слово';

  @override
  String get game10Name => 'Погаси свет';

  @override
  String get game11Name => 'Взломщик кода';

  @override
  String get game12Name => 'Заливка';

  @override
  String get game13Name => 'Потоки';

  @override
  String get game14Name => 'Сокобан';

  @override
  String get game15Name => 'Трубы';

  @override
  String get game16Name => 'Цветное эхо';

  @override
  String get game17Name => 'Найди пару';

  @override
  String get game18Name => 'Морской бой';

  @override
  String get game19Name => 'Виселица';

  @override
  String get game20Name => 'Поиск слов';

  @override
  String get game21Name => 'Мини-кроссворд';

  @override
  String get game22Name => 'Восьмёрка';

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
  String get game28Name => 'Палатки';

  @override
  String get game29Name => 'Срезы нонограммы';

  @override
  String get game30Name => 'Арифметические клетки';

  @override
  String get game31Name => 'Числовые ребусы';

  @override
  String get game32Name => 'Магический квадрат';

  @override
  String get game33Name => 'Логические вентили';

  @override
  String get game34Name => 'Ним';

  @override
  String get game35Name => 'Точки и квадраты';

  @override
  String get game36Name => 'Крестики-нолики';

  @override
  String get game37Name => 'Гомоку';

  @override
  String get game38Name => 'Реверси';

  @override
  String get game39Name => 'Шахматные задачи';

  @override
  String get game40Name => 'Шашки';

  @override
  String get game41Name => 'Маджонг-пасьянс';

  @override
  String get game42Name => 'Пасьянс «Косынка»';

  @override
  String get game43Name => 'Свободная ячейка';

  @override
  String get game44Name => 'Пасьянс «Паук»';

  @override
  String get game45Name => 'Манкала';

  @override
  String get game46Name => 'Ханойская башня';

  @override
  String get game47Name => 'Лабиринт';

  @override
  String get game48Name => 'Кратчайший путь';

  @override
  String get game49Name => 'Мосты';

  @override
  String get game50Name => 'Бинарная головоломка';

  @override
  String get game51Name => 'Загадка Эйнштейна';

  @override
  String get game52Name => 'Звёздная битва';

  @override
  String get game53Name => 'Термометры';

  @override
  String get game54Name => 'Бинайро';

  @override
  String get game55Name => 'Небоскрёбы';

  @override
  String get game56Name => 'Футошики';

  @override
  String get game57Name => 'Хидато';

  @override
  String get game58Name => 'Нумбрикс';

  @override
  String get game59Name => 'Калькудоку';

  @override
  String get game60Name => 'Сугуру';

  @override
  String get game61Name => 'Галактики';

  @override
  String get game62Name => 'Инь-Ян';

  @override
  String get game63Name => 'Доминоза';

  @override
  String get game64Name => 'Масю';

  @override
  String get game65Name => 'Ручей';

  @override
  String get game66Name => 'Мотикоро';

  @override
  String get game67Name => 'Сякасяка';

  @override
  String get game68Name => 'Блоки';

  @override
  String get game69Name => 'Танграм';

  @override
  String get game70Name => 'Пентамино';

  @override
  String get game71Name => 'Сортировка цветов';

  @override
  String get game72Name => 'Сортировка воды';

  @override
  String get game73Name => 'Сортировка шариков';

  @override
  String get game74Name => 'Солитер';

  @override
  String get game75Name => 'Солитёр-ромб';

  @override
  String get game76Name => 'Час пик';

  @override
  String get game77Name => 'Побег блока';

  @override
  String get game78Name => 'Пробка на парковке';

  @override
  String get game79Name => 'Логическая мозаика';

  @override
  String get game80Name => 'Зеркальный лабиринт';

  @override
  String get game81Name => 'Лазерная коробка';

  @override
  String get game82Name => 'Числовой крест';

  @override
  String get game83Name => 'Фигурное судоку';

  @override
  String get game84Name => 'Судоку со стрелками';

  @override
  String get game85Name => 'Судоку-киллер';

  @override
  String get game86Name => 'N ферзей';

  @override
  String get game87Name => 'Ход коня';

  @override
  String get game88Name => 'Раскраска карты';

  @override
  String get game89Name => 'Эйлеров путь';

  @override
  String get game90Name => 'Тройки';

  @override
  String get game91Name => 'Игра «24»';

  @override
  String get game92Name => 'Целевое число';

  @override
  String get game93Name => 'Угадай последовательность';

  @override
  String get game94Name => 'Найди лишнее';

  @override
  String get game95Name => 'Графический ключ';

  @override
  String get game96Name => 'Мысленное вращение';

  @override
  String get game97Name => 'Тест Струпа';

  @override
  String get game98Name => 'Время реакции';

  @override
  String get game99Name => 'Дешифровщик';

  @override
  String get game100Name => 'Скользящий лабиринт';

  @override
  String get categoryArcade => 'Аркады';

  @override
  String get categoryCard => 'Карты';

  @override
  String get categoryChess => 'Шахматы';

  @override
  String get categoryCognitive => 'Внимание и реакция';

  @override
  String get categoryDeduction => 'Дедукция';

  @override
  String get categoryFitting => 'Укладка';

  @override
  String get categoryGraph => 'Графы';

  @override
  String get categoryJumping => 'Прыжки';

  @override
  String get categoryLogic => 'Логика';

  @override
  String get categoryMatching => 'Пары';

  @override
  String get categoryMath => 'Математика';

  @override
  String get categoryMemory => 'Память';

  @override
  String get categoryNavigation => 'Навигация';

  @override
  String get categoryNumber => 'Числа';

  @override
  String get categoryOptics => 'Оптика';

  @override
  String get categoryPath => 'Пути';

  @override
  String get categoryPattern => 'Закономерности';

  @override
  String get categoryPuzzle => 'Головоломки';

  @override
  String get categoryRotation => 'Вращение';

  @override
  String get categorySliding => 'Передвижение';

  @override
  String get categorySorting => 'Сортировка';

  @override
  String get categorySpatial => 'Пространство';

  @override
  String get categoryStrategy => 'Стратегия';

  @override
  String get categoryToggle => 'Переключатели';

  @override
  String get categoryTwoPlayer => 'Для двоих';

  @override
  String get categoryWord => 'Слова';

  @override
  String get game01Description => 'Соединяй плитки до 2048.';

  @override
  String get game02Description =>
      'Расставь цифры 1–9 без повторов в строке, столбце и блоке.';

  @override
  String get game03Description => 'Открывай клетки и отмечай мины.';

  @override
  String get game04Description => 'Ешь, расти и не врезайся в себя.';

  @override
  String get game05Description => 'Складывай падающие фигуры и убирай ряды.';

  @override
  String get game06Description => 'Расставь фишки 1–15 по порядку.';

  @override
  String get game07Description => 'Бросай фишки и собери 4 в ряд.';

  @override
  String get game08Description =>
      'Закрашивай клетки по подсказкам строк и столбцов.';

  @override
  String get game09Description => 'Угадай слово из 5 букв за 6 попыток.';

  @override
  String get game10Description => 'Переключай лампы, чтобы погасить все.';

  @override
  String get game11Description => 'Разгадай секретный код из 4 цветов.';

  @override
  String get game12Description => 'Выбирай цвета и захвати всё поле.';

  @override
  String get game13Description =>
      'Соедини точки одного цвета, заполнив все клетки.';

  @override
  String get game14Description => 'Толкай ящики на целевые клетки.';

  @override
  String get game15Description =>
      'Поворачивай трубы, чтобы соединить исток и сток.';

  @override
  String get game16Description =>
      'Повторяй растущую последовательность цветов.';

  @override
  String get game17Description => 'Переворачивай карточки и находи пары.';

  @override
  String get game18Description => 'Потопи вражеский флот.';

  @override
  String get game19Description => 'Угадай слово, пока не нарисована виселица.';

  @override
  String get game20Description => 'Найди слова, спрятанные в сетке букв.';

  @override
  String get game21Description => 'Разгадай кроссворд 5×5.';

  @override
  String get game22Description => 'Расставь 8 фишек по порядку.';

  @override
  String get game23Description =>
      'Расставь цифры, чтобы суммы совпали с подсказками.';

  @override
  String get game24Description => 'Закрашивай клетки, чтобы убрать повторы.';

  @override
  String get game25Description => 'Раздели поле на острова и море.';

  @override
  String get game26Description =>
      'Нарисуй одну замкнутую петлю по числовым подсказкам.';

  @override
  String get game27Description =>
      'Расставь лампы, чтобы осветить все белые клетки.';

  @override
  String get game28Description =>
      'Ставь палатки рядом с деревьями, не касаясь друг друга.';

  @override
  String get game29Description => 'Восстанови фигуру по трём полоскам.';

  @override
  String get game30Description =>
      'Заполни поле, соблюдая арифметику каждой клетки-группы.';

  @override
  String get game31Description =>
      'Определи, какая цифра скрыта за каждой буквой.';

  @override
  String get game32Description =>
      'Расставь числа так, чтобы суммы всех линий были равны.';

  @override
  String get game33Description => 'Проследи сигналы через вентили AND/OR/NOT.';

  @override
  String get game34Description => 'Убирай предметы с умом, чтобы победить.';

  @override
  String get game35Description => 'Замыкай квадраты, чтобы набирать очки.';

  @override
  String get game36Description => 'Поставь три в ряд.';

  @override
  String get game37Description => 'Первым выстрой 5 в ряд на доске 15×15.';

  @override
  String get game38Description =>
      'Переворачивай фишки соперника и захвати доску.';

  @override
  String get game39Description => 'Решай задачи на мат в 1 и 2 хода.';

  @override
  String get game40Description => 'Забери все шашки соперника.';

  @override
  String get game41Description => 'Убирай пары одинаковых свободных костей.';

  @override
  String get game42Description => 'Собери четыре масти от туза до короля.';

  @override
  String get game43Description =>
      'Разложи все карты с помощью четырёх свободных ячеек.';

  @override
  String get game44Description =>
      'Собирай полные масти по порядку и убирай их.';

  @override
  String get game45Description => 'Раскладывай камни и наполняй свой амбар.';

  @override
  String get game46Description => 'Перенеси башню дисков на другой стержень.';

  @override
  String get game47Description => 'Пройди случайно созданный лабиринт.';

  @override
  String get game48Description => 'Смотри, как BFS и A* ищут кратчайший путь.';

  @override
  String get game49Description => 'Соедини острова нужным числом мостов.';

  @override
  String get game50Description =>
      'Расставь 0 и 1 поровну и без одинаковых рядов.';

  @override
  String get game51Description => 'По подсказкам выясни, у кого живёт рыбка.';

  @override
  String get game52Description =>
      'Поставь по 2 звезды в каждую строку, столбец и область.';

  @override
  String get game53Description =>
      'Заполняй термометры по числам строк и столбцов.';

  @override
  String get game54Description =>
      'Бинарная головоломка 6×6 с правилом равновесия.';

  @override
  String get game55Description =>
      'Расставь высоты так, чтобы видимость с краёв совпала.';

  @override
  String get game56Description => 'Расставь цифры, соблюдая знаки неравенства.';

  @override
  String get game57Description =>
      'Расставь числа подряд в соседних клетках, включая диагонали.';

  @override
  String get game58Description =>
      'Расставь числа подряд в клетках, соседних по стороне.';

  @override
  String get game59Description => 'Арифметика групп без повторов цифр.';

  @override
  String get game60Description =>
      'Заполни области числами 1–N, одинаковые не рядом.';

  @override
  String get game61Description =>
      'Создай поворотно-симметричные области вокруг точек.';

  @override
  String get game62Description =>
      'Крась клетки в чёрный и белый; каждый цвет — одной областью.';

  @override
  String get game63Description =>
      'Найди, как лежат костяшки домино в сетке чисел.';

  @override
  String get game64Description =>
      'Нарисуй петлю по правилам белых и чёрных кругов.';

  @override
  String get game65Description =>
      'Закрашивай клетки, не перекрывая воду; угловые подсказки ограничивают.';

  @override
  String get game66Description =>
      'Выдели прямоугольные острова, в каждом одно число — его площадь.';

  @override
  String get game67Description =>
      'Расставь треугольники так, чтобы получились белые прямоугольники.';

  @override
  String get game68Description =>
      'Перетаскивай блоки и заполняй линии на поле 10×10.';

  @override
  String get game69Description => 'Сложи 7 фигур так, чтобы заполнить силуэт.';

  @override
  String get game70Description => 'Уложи все 12 пентамино в прямоугольник.';

  @override
  String get game71Description =>
      'Переливай жидкость, чтобы в каждой пробирке был один цвет.';

  @override
  String get game72Description =>
      'Рассортируй пробирки с четырьмя слоями цветной воды.';

  @override
  String get game73Description =>
      'Перекладывай шарики, чтобы в каждой пробирке был один цвет.';

  @override
  String get game74Description =>
      'Перепрыгивай фишками, пока не останется одна в центре.';

  @override
  String get game75Description => 'Вариант солитера на ромбовидной доске.';

  @override
  String get game76Description =>
      'Двигай машины, чтобы вывести красную из пробки.';

  @override
  String get game77Description =>
      'Сдвигай блоки, чтобы освободить выход главной фишке.';

  @override
  String get game78Description => 'Выведи машины с парковки.';

  @override
  String get game79Description =>
      'Поворачивай детали, чтобы все общие края совпали.';

  @override
  String get game80Description =>
      'Ставь зеркала, чтобы направить луч лазера на цели.';

  @override
  String get game81Description =>
      'Найди скрытые зеркала по точкам входа и выхода луча.';

  @override
  String get game82Description =>
      'Убирай числа, чтобы в рядах не было повторов и суммы совпали.';

  @override
  String get game83Description => 'Судоку с областями неправильной формы.';

  @override
  String get game84Description =>
      'Судоку, где цифры на стрелке в сумме дают число в круге.';

  @override
  String get game85Description => 'Судоку с суммами в клетках-группах.';

  @override
  String get game86Description =>
      'Расставь N ферзей так, чтобы они не били друг друга.';

  @override
  String get game87Description => 'Обойди конём каждую клетку ровно один раз.';

  @override
  String get game88Description =>
      'Раскрась карту 4 цветами, соседи разного цвета.';

  @override
  String get game89Description =>
      'Пройди по всем линиям ровно один раз, не отрывая ручку.';

  @override
  String get game90Description =>
      'Найди 3 карты, у которых каждый признак либо одинаков, либо везде разный.';

  @override
  String get game91Description =>
      'Получи 24 из четырёх чисел с помощью арифметики.';

  @override
  String get game92Description =>
      'Составь из шести чисел трёхзначное целевое число.';

  @override
  String get game93Description => 'Угадай следующий член последовательности.';

  @override
  String get game94Description => 'Нажми на то, что здесь лишнее.';

  @override
  String get game95Description => 'Запомни и повтори узор на сетке точек.';

  @override
  String get game96Description => 'Найди правильно повёрнутую фигуру.';

  @override
  String get game97Description => 'Нажимай цвет шрифта, а не то, что написано.';

  @override
  String get game98Description => 'Нажми на вспышку как можно быстрее.';

  @override
  String get game99Description => 'Расшифруй фразы, записанные шифром замены.';

  @override
  String get game100Description => 'Кати шарик по лабиринту свайпами.';

  @override
  String get commonScore => 'Очки';

  @override
  String get commonBest => 'Рекорд';

  @override
  String get commonKeepPlaying => 'Играть дальше';

  @override
  String get commonNoMovesLeft => 'Ходов больше нет';

  @override
  String commonFinalScore(Object score) {
    return 'Итоговый счёт: $score';
  }

  @override
  String get commonBoardSize => 'Размер поля';

  @override
  String get commonDifficulty => 'Сложность';

  @override
  String get commonEasy => 'Легко';

  @override
  String get commonMedium => 'Средне';

  @override
  String get commonHard => 'Сложно';

  @override
  String get commonTime => 'Время';

  @override
  String get commonMoves => 'Ходы';

  @override
  String get commonLevel => 'Уровень';

  @override
  String get commonPause => 'Пауза';

  @override
  String get commonPlay => 'Играть';

  @override
  String get commonStart => 'Старт';

  @override
  String get commonGameOver => 'Игра окончена';

  @override
  String get commonYouWin => 'Вы победили!';

  @override
  String get commonDrawBoardFull => 'Ничья — поле заполнено';

  @override
  String commonCellAt(Object row, Object col) {
    return 'Строка $row, столбец $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'пусто';

  @override
  String commonSolvedInTime(Object time) {
    return 'Решено за $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Решено за $count хода',
      many: 'Решено за $count ходов',
      few: 'Решено за $count хода',
      one: 'Решено за $count ход',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'Показать подсказку';

  @override
  String get commonRetryPuzzle => 'Начать эту головоломку заново';

  @override
  String get commonErase => 'Стереть';

  @override
  String get commonDelete => 'Удалить';

  @override
  String get commonYou => 'Вы';

  @override
  String get commonAi => 'ИИ';

  @override
  String get commonAiDifficulty => 'Сложность ИИ';

  @override
  String get commonAiThinking => 'ИИ думает…';

  @override
  String get commonTapNewGame => 'Нажмите «Новая игра», чтобы сыграть ещё раз.';

  @override
  String get commonMistakes => 'Ошибки';

  @override
  String get commonSolved => 'Решено';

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
    return '$size×$size — легче';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — сложнее';
  }

  @override
  String get g01Objective => 'Соединяй плитки, чтобы получить плитку 2048.';

  @override
  String get g01Rule1 =>
      'Проведи пальцем (или нажми стрелку), чтобы сдвинуть все плитки в одну сторону.';

  @override
  String get g01Rule2 =>
      'Две плитки с одинаковым числом сливаются в одну с удвоенным значением.';

  @override
  String get g01Rule3 =>
      'После каждого хода, меняющего поле, появляется новая 2 или 4.';

  @override
  String get g01Rule4 =>
      'Игра заканчивается, когда поле заполнено и слияний больше нет.';

  @override
  String get g01Tip1 => 'Держи самую большую плитку в углу и строй к ней ряд.';

  @override
  String get g01Tip2 =>
      'Не сдвигай в сторону, которая уведёт самую большую плитку.';

  @override
  String g01Reached(Object tile) {
    return 'Вы собрали $tile!';
  }

  @override
  String get g01KeepGoing => 'Продолжайте, чтобы набрать больше очков.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size до $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size до $target — сложнее';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size до $target — просторнее';
  }

  @override
  String get g01Footer => 'Проведите пальцем, чтобы сдвинуть плитки.';

  @override
  String get g02Objective =>
      'Заполни пустые клетки так, чтобы в каждой строке, столбце и блоке 3×3 цифры от 1 до 9 встречались ровно по разу.';

  @override
  String get g02Rule1 => 'Нажми на клетку, затем на цифру, чтобы вписать её.';

  @override
  String get g02Rule2 =>
      'Нажми ту же цифру ещё раз — или кнопку «Стереть», — чтобы очистить клетку.';

  @override
  String get g02Rule3 =>
      'Исходные подсказки выделены жирным, их нельзя изменить.';

  @override
  String get g02Rule4 =>
      'Повторяющиеся цифры подсвечиваются, чтобы ошибки было легко заметить.';

  @override
  String get g02Tip1 =>
      'Ищи строки, столбцы и блоки, где уже стоят восемь цифр.';

  @override
  String get g02Tip2 =>
      'Застрял — возьми подсказку: она верно заполнит одну клетку.';

  @override
  String get g02RevealCell => 'Открыть одну клетку';

  @override
  String g02CellsLeft(Object count) {
    return 'Осталось $count';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Использовано $count подсказки — для рекорда решайте без подсказок.',
      many:
          'Использовано $count подсказок — для рекорда решайте без подсказок.',
      few: 'Использовано $count подсказки — для рекорда решайте без подсказок.',
      one: 'Использована $count подсказка — для рекорда решайте без подсказок.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => 'Открой все клетки, где нет мин.';

  @override
  String get g03Rule1 =>
      'Нажми на клетку, чтобы открыть её. Первое нажатие всегда безопасно.';

  @override
  String get g03Rule2 => 'Число показывает, сколько мин касается этой клетки.';

  @override
  String get g03Rule3 =>
      'Долгое нажатие ставит флажок на подозрительную клетку.';

  @override
  String get g03Rule4 =>
      'Нажми на открытое число, у которого отмечены все мины, чтобы открыть остальное.';

  @override
  String get g03Rule5 => 'Откроешь мину — раунд окончен.';

  @override
  String get g03Tip1 =>
      'Начинай с центра — первое нажатие всегда открывает целую область.';

  @override
  String get g03Tip2 =>
      '«1» рядом ровно с одной закрытой клеткой значит, что в ней мина.';

  @override
  String g03ClearedIn(Object time) {
    return 'Разминировано за $time';
  }

  @override
  String get g03HitMine => 'Вы подорвались на мине';

  @override
  String get g03MinesShown => 'Остальные мины показаны красным.';

  @override
  String get g03Mines => 'Мины';

  @override
  String get g03Reveal => 'Открыть';

  @override
  String get g03Flag => 'Флажок';

  @override
  String get g03Flagged => 'с флажком';

  @override
  String get g03Hidden => 'закрыта';

  @override
  String get g03Mine => 'мина';

  @override
  String get g04Objective => 'Съешь как можно больше, не врезавшись.';

  @override
  String get g04Rule1 => 'Управляй змейкой свайпами или стрелками.';

  @override
  String get g04Rule2 => 'Каждая еда даёт 10 очков и удлиняет змейку.';

  @override
  String get g04Rule3 => 'Чем длиннее змейка, тем она быстрее.';

  @override
  String get g04Rule4 => 'Врезался в стену или в себя — игра окончена.';

  @override
  String get g04Tip1 =>
      'За своим хвостом можно ползти безопасно — он успевает уйти.';

  @override
  String get g04Tip2 => 'Сначала держись краёв, оставляя центр свободным.';

  @override
  String get g04Perfect => 'Идеальная игра — вы заполнили всё поле!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'Длина $length · Очки $score';
  }

  @override
  String get g04Length => 'Длина';

  @override
  String get g04FooterRunning => 'Свайпы — повороты.';

  @override
  String get g04FooterIdle =>
      'Сделайте свайп или нажмите «Играть», чтобы начать.';

  @override
  String get g05Objective =>
      'Убери как можно больше рядов, пока стопка не дошла до верха.';

  @override
  String get g05Rule1 =>
      'Свайп влево или вправо двигает фигуру, нажатие поворачивает её.';

  @override
  String get g05Rule2 => 'Свайп вниз мгновенно роняет фигуру.';

  @override
  String get g05Rule3 =>
      'Заполни ряд целиком, чтобы убрать его и получить очки.';

  @override
  String get g05Rule4 => 'Несколько рядов за раз дают гораздо больше очков.';

  @override
  String get g05Rule5 =>
      'Каждые десять рядов уровень растёт, а фигуры падают быстрее.';

  @override
  String get g05Tip1 => 'Бледный контур показывает, куда упадёт фигура.';

  @override
  String get g05Tip2 =>
      'Отложи фигуру, которую пока некуда поставить, и верни её позже.';

  @override
  String get g05Tip3 =>
      'Оставь один столбец пустым под длинную фигуру, чтобы убрать четыре ряда сразу.';

  @override
  String get g05Lines => 'Ряды';

  @override
  String get g05ToppedOut => 'Стопка дошла до верха';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return 'Ряды: $lines · Уровень: $level';
  }

  @override
  String get g05FieldRunning =>
      'Игровое поле. Нажмите, чтобы повернуть; свайп — двигать или сбросить.';

  @override
  String get g05FieldIdle => 'Игровое поле. Нажмите, чтобы начать.';

  @override
  String get g05Hold => 'Запас';

  @override
  String get g05Next => 'Далее';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: пусто';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: фигура $piece';
  }

  @override
  String get g05MoveLeft => 'Влево';

  @override
  String get g05Rotate => 'Повернуть';

  @override
  String get g05HardDrop => 'Сбросить';

  @override
  String get g05MoveRight => 'Вправо';

  @override
  String get g06Objective =>
      'Передвигай фишки, пока они не встанут от 1 до 15, а пустое место — в конце.';

  @override
  String get g06Rule1 =>
      'Нажми на любую фишку в одной строке или столбце с пустым местом.';

  @override
  String get g06Rule2 =>
      'Все фишки между выбранной и пустым местом сдвигаются разом.';

  @override
  String get g06Rule3 => 'Фишки на своём месте подсвечиваются.';

  @override
  String get g06Tip1 =>
      'Сначала собери верхнюю строку, потом левый столбец и двигайся к центру.';

  @override
  String get g06Tip2 => 'Каждая раскладка гарантированно решаема.';

  @override
  String get g06Placed => 'На месте';

  @override
  String get g06Footer => 'Нажмите на приподнятую фишку, чтобы сдвинуть её.';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return 'Фишка $value, строка $row, столбец $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return 'Фишка $value, строка $row, столбец $col, можно сдвинуть';
  }

  @override
  String get g07Objective => 'Выстрой четыре своих фишки в ряд раньше ИИ.';

  @override
  String get g07Rule1 => 'Нажми на столбец, чтобы бросить туда фишку.';

  @override
  String get g07Rule2 => 'Фишки укладываются снизу вверх.';

  @override
  String get g07Rule3 =>
      'Побеждают четыре в ряд — по горизонтали, вертикали или диагонали.';

  @override
  String get g07Rule4 => 'Если поле заполнилось без ряда — ничья.';

  @override
  String get g07Tip1 =>
      'Центральный столбец входит в наибольшее число выигрышных рядов.';

  @override
  String get g07Tip2 => 'Ищи ход, создающий сразу две угрозы.';

  @override
  String get g07FourInRow => 'Четыре в ряд.';

  @override
  String get g07AiWins => 'Победил ИИ';

  @override
  String get g07TryCentre => 'В следующий раз попробуйте центральный столбец.';

  @override
  String get g07YourTurn =>
      'Ваш ход — нажмите на столбец, чтобы бросить фишку.';

  @override
  String g07ColumnDrop(Object col) {
    return 'Столбец $col, нажмите, чтобы бросить';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'Столбец $col, заполнен';
  }

  @override
  String get g08Objective =>
      'Закрась клетки, из которых складывается скрытый рисунок.';

  @override
  String get g08Rule1 =>
      'Числа у строки или столбца — это по порядку длины групп закрашенных клеток.';

  @override
  String get g08Rule2 =>
      'Подсказка «3 1» — три закрашенные, минимум один пропуск, затем одна.';

  @override
  String get g08Rule3 =>
      'Нажми на клетку, чтобы закрасить; ещё раз — чтобы очистить.';

  @override
  String get g08Rule4 =>
      'Режимом крестика отмечай клетки, которые точно пустые.';

  @override
  String get g08Rule5 => 'Подсказка бледнеет, когда ряд ей соответствует.';

  @override
  String get g08Tip1 =>
      'Начинай с самых длинных подсказок — у них меньше всего вариантов.';

  @override
  String get g08Tip2 =>
      'Каждую головоломку можно решить логикой — угадывать не нужно.';

  @override
  String get g08ClearMarks => 'Очистить пометки';

  @override
  String get g08Left => 'Осталось';

  @override
  String get g08Complete => 'Рисунок готов!';

  @override
  String get g08NoMistakes => 'Решено без единой ошибки.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ошибки по ходу.',
      many: '$count ошибок по ходу.',
      few: '$count ошибки по ходу.',
      one: '$count ошибка по ходу.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'Закрасить';

  @override
  String get g08Cross => 'Крестик';

  @override
  String get g08Filled => 'закрашена';

  @override
  String get g08Crossed => 'зачёркнута';

  @override
  String get g09Objective =>
      'Угадай загаданное слово из пяти букв за шесть попыток.';

  @override
  String get g09Rule1 => 'Набери слово из пяти букв и нажми «Ввод».';

  @override
  String get g09Rule2 => 'Зелёная клетка — буква верная и на своём месте.';

  @override
  String get g09Rule3 =>
      'Жёлтая клетка — буква есть в слове, но в другом месте.';

  @override
  String get g09Rule4 => 'Серая клетка — такой буквы в слове нет.';

  @override
  String get g09Rule5 =>
      'Клавиатура раскрашивается по мере того, как вы узнаёте буквы.';

  @override
  String get g09Rule6 =>
      'Сложный режим (огонёк, до первой попытки): все показанные подсказки обязательны — зелёные буквы остаются на месте, жёлтые должны быть в слове.';

  @override
  String get g09Tip1 =>
      'Начинай со слова, где много гласных и частых согласных.';

  @override
  String get g09Tip2 =>
      'Повторяющаяся буква отмечается столько раз, сколько она есть в ответе.';

  @override
  String get g09HardOn => 'Сложный режим: показанные подсказки обязательны';

  @override
  String get g09HardOff => 'Сложный режим выключен';

  @override
  String get g09TooShort => 'Мало букв';

  @override
  String get g09NotAWord => 'Нет в словаре';

  @override
  String get g09RoundOver => 'Раунд окончен';

  @override
  String get g09UseHints => 'Используйте подсказки';

  @override
  String g09MustPlace(Object position, Object letter) {
    return 'Буква $position должна быть $letter.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'В слове должна быть $letter.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отгадано за $count попытки',
      many: 'Отгадано за $count попыток',
      few: 'Отгадано за $count попытки',
      one: 'Отгадано с $count попытки',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'Серия: $count';
  }

  @override
  String get g09NextWord => 'Следующее слово';

  @override
  String g09WordWas(Object word) {
    return 'Загаданное слово: $word';
  }

  @override
  String get g09StreakReset => 'Серия обнулилась.';

  @override
  String get g09TryAnother => 'Ещё одно';

  @override
  String get g09HardModeOnTooltip => 'Сложный режим включён';

  @override
  String get g09HardModeTooltip => 'Сложный режим (до первой попытки)';

  @override
  String get g09Tries => 'Попытки';

  @override
  String get g09Correct => 'верно';

  @override
  String get g09WrongPlace => 'не на месте';

  @override
  String get g09NotInWord => 'нет в слове';

  @override
  String get g09NotSubmitted => 'не отправлено';

  @override
  String get g09Enter => 'ВВОД';

  @override
  String get g10Objective => 'Погаси все лампы.';

  @override
  String get g10Rule1 => 'Нажатие переключает лампу и четыре соседние.';

  @override
  String get g10Rule2 => 'Соседи по диагонали не меняются.';

  @override
  String get g10Rule3 => 'Два нажатия на одну лампу отменяют друг друга.';

  @override
  String get g10Rule4 => 'Каждая задача решаема.';

  @override
  String get g10Tip1 =>
      'Иди сверху вниз: погаси верхний ряд, затем работай рядом ниже.';

  @override
  String get g10Tip2 =>
      'Порядок не важен — важно, какие лампы нажаты и сколько раз.';

  @override
  String get g10Lit => 'Горят';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Всё погашено за $count хода',
      many: 'Всё погашено за $count ходов',
      few: 'Всё погашено за $count хода',
      one: 'Всё погашено за $count ход',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'Нажмите на лампу, чтобы переключить её и соседей.';

  @override
  String get g10On => 'горит';

  @override
  String get g10Off => 'не горит';

  @override
  String get commonColorBlue => 'Синий';

  @override
  String get commonColorYellow => 'Жёлтый';

  @override
  String get commonColorGreen => 'Зелёный';

  @override
  String get commonColorRed => 'Красный';

  @override
  String get commonColorPurple => 'Фиолетовый';

  @override
  String get commonColorCyan => 'Голубой';

  @override
  String get commonColorPink => 'Розовый';

  @override
  String get commonColorOrange => 'Оранжевый';

  @override
  String get commonColorLime => 'Салатовый';

  @override
  String get commonColorNavy => 'Тёмно-синий';

  @override
  String get commonNormal => 'Нормально';

  @override
  String get commonUndo => 'Отменить';

  @override
  String get commonRestart => 'Заново';

  @override
  String get commonNewPuzzle => 'Новая головоломка';

  @override
  String get commonNextPuzzle => 'Следующая головоломка';

  @override
  String get commonNextLevel => 'Следующий уровень';

  @override
  String get commonPlayAgain => 'Играть снова';

  @override
  String get commonChooseLevel => 'Выбрать уровень';

  @override
  String get commonPairs => 'Пары';

  @override
  String get commonFound => 'Найдено';

  @override
  String get commonWins => 'Победы';

  @override
  String commonBestTime(Object time) {
    return 'Лучшее время: $time';
  }

  @override
  String get commonOutOfMoves => 'Ходы закончились';

  @override
  String get commonDirUp => 'вверх';

  @override
  String get commonDirDown => 'вниз';

  @override
  String get commonDirLeft => 'влево';

  @override
  String get commonDirRight => 'вправо';

  @override
  String get g11Objective =>
      'Разгадайте скрытый код из четырёх цветов за десять попыток.';

  @override
  String get g11Rule1 =>
      'Нажмите на ячейку, чтобы выбрать её, затем на цвет, чтобы поставить его.';

  @override
  String get g11Rule2 =>
      'Отправьте попытку, когда заполнены все четыре ячейки.';

  @override
  String get g11Rule3 =>
      'Закрашенная фишка: цвет верный и стоит на своём месте.';

  @override
  String get g11Rule4 =>
      'Пустая фишка: цвет верный, но стоит не на своём месте.';

  @override
  String get g11Rule5 =>
      'Положение фишек не говорит, к какой ячейке они относятся.';

  @override
  String get g11Tip1 =>
      'Сначала выясните, какие цвета вообще есть в коде, затем расставьте их.';

  @override
  String get g11Tip2 =>
      'Подсказка подставит попытку, которая согласуется со всем, что вы уже знаете.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · цветов: $colors';
  }

  @override
  String get g11SuggestGuess => 'Подсказать попытку';

  @override
  String get g11Tries => 'Попытки';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Код разгадан за $count попытки',
      many: 'Код разгадан за $count попыток',
      few: 'Код разгадан за $count попытки',
      one: 'Код разгадан за $count попытку',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'Попытки закончились';

  @override
  String g11CodeWas(Object code) {
    return 'Код был такой: $code.';
  }

  @override
  String get g11EmptySlot => 'Пустая ячейка';

  @override
  String get g11FilledSlot => 'Заполненная ячейка';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return 'на месте: $exact, не на месте: $misplaced';
  }

  @override
  String get g11Submit => 'Проверить';

  @override
  String get g12Objective =>
      'Залейте всё поле одним цветом, пока не закончились ходы.';

  @override
  String get g12Rule1 => 'Ваша область начинается в левом верхнем углу.';

  @override
  String get g12Rule2 => 'Выберите цвет, чтобы перекрасить всю свою область.';

  @override
  String get g12Rule3 =>
      'Соседние клетки этого цвета присоединяются к вашей области.';

  @override
  String get g12Rule4 =>
      'Клетки соединяются только по вертикали и горизонтали, не по диагонали.';

  @override
  String get g12Tip1 => 'На каждом цвете видно, сколько клеток он принесёт.';

  @override
  String get g12Tip2 =>
      'Самый большой выигрыш сейчас — не всегда лучший ход в долгую.';

  @override
  String get g12PlayBestMove => 'Сделать лучший ход';

  @override
  String get g12Claimed => 'Захвачено';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залито за $count хода',
      many: 'Залито за $count ходов',
      few: 'Залито за $count хода',
      one: 'Залито за $count ход',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return 'В запасе: $count.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return 'Захвачено $percent%.';
  }

  @override
  String get g12CurrentColour => 'Текущий цвет';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Даёт $count клетки',
      many: 'Даёт $count клеток',
      few: 'Даёт $count клетки',
      one: 'Даёт $count клетку',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective =>
      'Соедините каждую пару одинаковых точек и заполните все клетки.';

  @override
  String get g13Rule1 =>
      'Проведите от точки к её паре, чтобы нарисовать трубу.';

  @override
  String get g13Rule2 =>
      'Трубы не пересекаются: если провести по чужой трубе, она укоротится.';

  @override
  String get g13Rule3 => 'Проведите назад по трубе, чтобы стереть её часть.';

  @override
  String get g13Rule4 => 'Головоломка решена, только когда заняты все клетки.';

  @override
  String get g13Tip1 =>
      'Начинайте с точек в углах и у краёв — у них меньше путей.';

  @override
  String get g13Tip2 =>
      'Если до клетки может дотянуться только один цвет, она его.';

  @override
  String get g13ClearAll => 'Стереть все трубы';

  @override
  String get g13Filled => 'Заполнено';

  @override
  String get g13Won => 'Все трубы соединены';

  @override
  String g13WonDetail(Object count) {
    return 'Поле заполнено, цветов: $count.';
  }

  @override
  String get g13Hint => 'Проведите от точки к её паре.';

  @override
  String get g14Objective =>
      'Затолкайте каждый ящик на отмеченную клетку-цель.';

  @override
  String get g14Rule1 => 'Чтобы идти, проведите пальцем или нажмите стрелки.';

  @override
  String get g14Rule2 => 'Шагнув в ящик, вы сдвигаете его на одну клетку.';

  @override
  String get g14Rule3 =>
      'Ящики можно только толкать, не тянуть, и только по одному.';

  @override
  String get g14Rule4 =>
      'Ящик, у которого стены с двух соседних сторон, больше не сдвинуть.';

  @override
  String get g14Tip1 => 'Ящик в углу застревает навсегда — игра предупредит.';

  @override
  String get g14Tip2 => 'Смело отменяйте ходы: продумать лучше, чем угадывать.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Уровень пройден за $count хода',
      many: 'Уровень пройден за $count ходов',
      few: 'Уровень пройден за $count хода',
      one: 'Уровень пройден за $count ход',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Толчков: $count.',
      many: 'Толчков: $count.',
      few: 'Толчков: $count.',
      one: 'Толчков: $count.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'Ящик застрял в углу';

  @override
  String get g14StuckDetail => 'Отмените ход или начните уровень заново.';

  @override
  String get g14Boxes => 'Ящики';

  @override
  String get g14Done => 'Пройдено';

  @override
  String get g14Wall => 'стена';

  @override
  String get g14You => 'вы';

  @override
  String get g14YouOnGoal => 'вы, на цели';

  @override
  String get g14Box => 'ящик';

  @override
  String get g14BoxOnGoal => 'ящик, на цели';

  @override
  String get g14Goal => 'цель';

  @override
  String get g14Floor => 'пол';

  @override
  String get g14LevelFirstSteps => 'Первые шаги';

  @override
  String get g14LevelTwoBoxes => 'Два ящика';

  @override
  String get g14LevelCornerStore => 'Магазин на углу';

  @override
  String get g14LevelSideBySide => 'Бок о бок';

  @override
  String get g14LevelCorridor => 'Коридор';

  @override
  String get g14LevelCrossing => 'Перекрёсток';

  @override
  String get g14LevelThreeInARow => 'Три в ряд';

  @override
  String get g14LevelAroundTheBlock => 'Вокруг квартала';

  @override
  String get g14LevelPantry => 'Кладовая';

  @override
  String get g14LevelZigZag => 'Зигзаг';

  @override
  String get g14LevelFourCorners => 'Четыре угла';

  @override
  String get g14LevelWarehouse => 'Склад';

  @override
  String get g15Objective =>
      'Поворачивайте трубы, чтобы каждая клетка была соединена с источником.';

  @override
  String get g15Rule1 =>
      'Нажмите на клетку, чтобы повернуть её на четверть оборота по часовой стрелке.';

  @override
  String get g15Rule2 => 'Вода течёт из левого верхнего угла.';

  @override
  String get g15Rule3 => 'Трубы с водой подсвечены, сухие остаются тусклыми.';

  @override
  String get g15Rule4 =>
      'Головоломка решена, когда вода есть везде и ни одна труба не открыта.';

  @override
  String get g15Tip1 =>
      'Двигайтесь от источника наружу: клетка с водой уже на месте.';

  @override
  String get g15Tip2 => 'У угловых и крайних клеток меньше вариантов поворота.';

  @override
  String get g15FixTile => 'Повернуть одну клетку';

  @override
  String get g15Turns => 'Повороты';

  @override
  String get g15Fed => 'С водой';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сеть собрана за $count поворота',
      many: 'Сеть собрана за $count поворотов',
      few: 'Сеть собрана за $count поворота',
      one: 'Сеть собрана за $count поворот',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'Нажмите на клетку, чтобы повернуть её.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'открыта: $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'источник, открыта: $sides, $state';
  }

  @override
  String get g15Flowing => 'с водой';

  @override
  String get g15Dry => 'сухая';

  @override
  String get g16Objective =>
      'Повторите последовательность цветов. Каждый раунд она длиннее на один.';

  @override
  String get g16Rule1 => 'Смотрите, в каком порядке загораются кнопки.';

  @override
  String get g16Rule2 => 'Нажмите их в том же порядке.';

  @override
  String get g16Rule3 => 'Одна ошибка — и игра окончена.';

  @override
  String get g16Rule4 => 'Каждые пять раундов последовательность ускоряется.';

  @override
  String get g16Tip1 =>
      'Проговаривайте цвета вслух — звук запомнить легче, чем картинку.';

  @override
  String get g16Tip2 =>
      'Разбивайте длинные последовательности на пары, а не заучивайте список.';

  @override
  String get g16PressStart => 'Нажмите «Старт», чтобы начать';

  @override
  String get g16Watch => 'Смотрите на последовательность…';

  @override
  String g16YourTurn(Object count) {
    return 'Ваш ход — осталось $count';
  }

  @override
  String g16Reached(Object level) {
    return 'Вы дошли до уровня $level';
  }

  @override
  String g16Lit(Object color) {
    return '$color, горит';
  }

  @override
  String get g17Objective =>
      'Найдите все пары за как можно меньшее число ходов.';

  @override
  String get g17Rule1 => 'Нажмите на карту, чтобы открыть её.';

  @override
  String get g17Rule2 =>
      'Откройте две карты: если они одинаковые, они остаются открытыми.';

  @override
  String get g17Rule3 => 'Если нет, обе снова закрываются.';

  @override
  String get g17Rule4 => 'Один ход — это две открытые карты.';

  @override
  String get g17Tip1 =>
      'Работайте по одному углу — место запомнить легче, чем символ.';

  @override
  String get g17Tip2 =>
      'Открыв новую карту, назовите про себя, что на ней и где она лежит.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Все пары за $count хода · $time',
      many: 'Все пары за $count ходов · $time',
      few: 'Все пары за $count хода · $time',
      one: 'Все пары за $count ход · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'Новая раздача';

  @override
  String get g17Hint => 'Откройте две карты, чтобы найти пару.';

  @override
  String get g17Matched => 'найдена пара';

  @override
  String get g17FaceUp => 'открыта';

  @override
  String get g17FaceDown => 'закрыта';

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
      'Потопите все пять вражеских кораблей раньше, чем компьютер потопит ваши.';

  @override
  String get g18Rule1 => 'Нажмите на клетку вражеского поля, чтобы выстрелить.';

  @override
  String get g18Rule2 => 'Красная клетка — попадание, бледная точка — промах.';

  @override
  String get g18Rule3 => 'Длина кораблей: 5, 4, 3, 3 и 2 клетки.';

  @override
  String get g18Rule4 =>
      'Компьютер отвечает после каждого вашего выстрела. В меню выберите, как метко он стреляет: «Легко» — наугад, «Нормально» — добивает вокруг попадания, «Сложно» — целится туда, где ещё могут быть ваши корабли.';

  @override
  String get g18Tip1 =>
      'Прочёсывайте поле в шахматном порядке по диагоналям — так ни один корабль не спрячется.';

  @override
  String get g18Tip2 =>
      'После попадания проверьте строку и столбец, чтобы найти остаток корабля.';

  @override
  String get g18FirstShot => 'Сделайте первый выстрел.';

  @override
  String get g18YouSank => 'Вы потопили вражеский корабль!';

  @override
  String get g18Hit => 'Прямое попадание!';

  @override
  String get g18Miss => 'Мимо.';

  @override
  String g18TheySank(Object event) {
    return '$event Противник потопил ваш корабль.';
  }

  @override
  String get g18Opponent => 'Противник';

  @override
  String get g18AiEasy => 'Легко — стреляет наугад';

  @override
  String get g18AiNormal => 'Нормально — добивает после попадания';

  @override
  String get g18AiHard => 'Сложно — целится туда, где помещаются корабли';

  @override
  String get g18Shots => 'Выстрелы';

  @override
  String get g18Enemy => 'Враг';

  @override
  String get g18Yours => 'Ваши';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вражеский флот уничтожен за $count выстрела',
      many: 'Вражеский флот уничтожен за $count выстрелов',
      few: 'Вражеский флот уничтожен за $count выстрела',
      one: 'Вражеский флот уничтожен за $count выстрел',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'Ваш флот потоплен';

  @override
  String get g18NewBattle => 'Новый бой';

  @override
  String get g18EnemyWaters => 'Вражеские воды';

  @override
  String get g18TapToFire => 'Нажмите, чтобы стрелять';

  @override
  String get g18YourFleet => 'Ваш флот';

  @override
  String get g18IncomingFire => 'Огонь противника';

  @override
  String get g18HitCell => 'попадание';

  @override
  String g18HitSunk(Object ship) {
    return 'попадание, $ship: потоплен';
  }

  @override
  String get g18MissCell => 'промах';

  @override
  String get g18Unknown => 'неизвестно';

  @override
  String get g18Carrier => 'Авианосец';

  @override
  String get g18Battleship => 'Линкор';

  @override
  String get g18Cruiser => 'Крейсер';

  @override
  String get g18Submarine => 'Подводная лодка';

  @override
  String get g18Destroyer => 'Эсминец';

  @override
  String get g19Objective => 'Отгадайте загаданное слово по буквам.';

  @override
  String get g19Rule1 => 'Нажмите на букву, чтобы назвать её.';

  @override
  String get g19Rule2 => 'Угаданная буква открывается везде, где она есть.';

  @override
  String get g19Rule3 => 'Каждая неверная буква дорисовывает часть фигурки.';

  @override
  String get g19Rule4 => 'Шесть ошибок — и раунд проигран.';

  @override
  String get g19Tip1 => 'Начните с гласных — они есть в каждом слове.';

  @override
  String get g19Tip2 =>
      'Категория — настоящая подсказка, она сужает круг слов.';

  @override
  String get g19WordLength => 'Длина слова';

  @override
  String get g19AnyLength => 'Любая длина';

  @override
  String get g19Easy => 'Легко — от 8 букв';

  @override
  String get g19Medium => 'Средне — 7 букв';

  @override
  String get g19Hard => 'Сложно — до 6 букв';

  @override
  String get g19Lives => 'Жизни';

  @override
  String g19YouGot(Object word) {
    return 'Вы отгадали «$word»';
  }

  @override
  String g19WordWas(Object word) {
    return 'Было слово «$word»';
  }

  @override
  String get g19NextWord => 'Следующее слово';

  @override
  String g19WordLabel(Object letters) {
    return 'Слово: $letters';
  }

  @override
  String get g19Blank => 'пусто';

  @override
  String get g19NotTried => 'не названа';

  @override
  String get g19Correct => 'есть в слове';

  @override
  String get g19Wrong => 'нет в слове';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return 'Ошибок: $count из $max';
  }

  @override
  String get g19TopicAnimals => 'Животные';

  @override
  String get g19TopicFood => 'Еда и напитки';

  @override
  String get g19TopicPlaces => 'Места';

  @override
  String get g19TopicScience => 'Наука';

  @override
  String get g19TopicSport => 'Спорт и игры';

  @override
  String get g19TopicArt => 'Музыка и искусство';

  @override
  String get g19TopicEveryday => 'Повседневное';

  @override
  String get g20Objective => 'Найдите все слова, спрятанные в сетке букв.';

  @override
  String get g20Rule1 =>
      'Слова идут в любом направлении, в том числе задом наперёд и по диагонали, — кроме уровня «Легко», где они идут только слева направо или сверху вниз.';

  @override
  String get g20Rule2 =>
      'В меню выберите «Легко» (10×10), «Нормально» (12×12) или «Сложно» (14×14).';

  @override
  String get g20Rule3 =>
      'Проведите от первой буквы слова до последней, чтобы отметить его.';

  @override
  String get g20Rule4 =>
      'Найденные слова подсвечиваются и вычёркиваются из списка.';

  @override
  String get g20Rule5 => 'Головоломка решена, когда найдены все слова.';

  @override
  String get g20Tip1 => 'Сначала ищите редкие буквы — они быстро сужают поиск.';

  @override
  String get g20Tip2 => 'Проверяйте диагонали — их проще всего пропустить.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size, слов: $count';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size, слов: $count, только вперёд';
  }

  @override
  String g20Won(Object time) {
    return 'Все слова найдены за $time';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, найдено';
  }

  @override
  String get commonConflict => 'конфликт';

  @override
  String commonDigit(Object digit) {
    return 'Цифра $digit';
  }

  @override
  String get commonNewBoard => 'Новое поле';

  @override
  String get commonNeeded => 'Нужно';

  @override
  String get commonFilled => 'Заполнено';

  @override
  String get commonUndecided => 'не решено';

  @override
  String get commonCrossed => 'зачёркнуто';

  @override
  String get commonTarget => 'Цель';

  @override
  String get g22Objective =>
      'Двигайте плитки, пока не выстроятся от 1 до 8 с пустой клеткой в конце.';

  @override
  String get g22Rule1 =>
      'Нажмите на плитку рядом с пустой клеткой, чтобы сдвинуть её.';

  @override
  String get g22Rule2 =>
      'Плитки дальше по строке или столбцу сдвигаются вместе.';

  @override
  String get g22Rule3 => 'Любая раскладка гарантированно решаема.';

  @override
  String get g22Tip1 =>
      'Сначала соберите верхнюю строку, затем левый столбец — останется головоломка 2×2.';

  @override
  String get g22Tip2 =>
      'Цель показывает наименьшее возможное число ходов от начальной раскладки.';

  @override
  String get g22Perfect => 'Идеально — решено за наименьшее число ходов';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Решено за $count хода (минимум — $best)',
      many: 'Решено за $count ходов (минимум — $best)',
      few: 'Решено за $count хода (минимум — $best)',
      one: 'Решено за $count ход (минимум — $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'Нажмите на плитку рядом с пустой клеткой.';

  @override
  String get g22Gap => 'Пусто';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'Плитка $value, строка $row, столбец $col';
  }

  @override
  String get g22InPlace => 'на месте';

  @override
  String get g22CanMove => 'можно сдвинуть';

  @override
  String get g23Objective =>
      'Заполните белые клетки цифрами 1–9 так, чтобы каждая полоска давала сумму из подсказки.';

  @override
  String get g23Rule1 => 'Число над диагональю — сумма полоски справа.';

  @override
  String get g23Rule2 => 'Число под диагональю — сумма полоски снизу.';

  @override
  String get g23Rule3 => 'Внутри одной полоски цифры не повторяются.';

  @override
  String get g23Rule4 => 'Нажмите на клетку, затем на цифру.';

  @override
  String get g23Tip1 =>
      'Начинайте с коротких полосок с крайними суммами: 3 в двух клетках — только 1 и 2.';

  @override
  String get g23Tip2 =>
      'Клетка на пересечении двух полосок ограничена дважды — начните с неё.';

  @override
  String get g23Reveal => 'Показать ответ';

  @override
  String get g23Boards => 'Поля';

  @override
  String get g23Won => 'Все суммы сошлись';

  @override
  String get g23Block => 'Закрашенная клетка';

  @override
  String g23Clue(Object parts) {
    return 'Подсказка: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'вниз $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'вправо $sum';
  }

  @override
  String get g24Objective =>
      'Закрасьте клетки так, чтобы ни одно число не повторялось в строках и столбцах.';

  @override
  String get g24Rule1 =>
      'Одно нажатие закрашивает клетку, второе обводит, третье очищает.';

  @override
  String get g24Rule2 => 'Закрашенные клетки не могут соприкасаться сторонами.';

  @override
  String get g24Rule3 =>
      'Все незакрашенные клетки должны оставаться одной связной областью.';

  @override
  String get g24Rule4 => 'Закрашивать стоит только повторяющиеся числа.';

  @override
  String get g24Tip1 => 'Три одинаковых числа подряд — среднее остаётся.';

  @override
  String get g24Tip2 =>
      'Обводка — заметка для себя: отмечайте клетки, которые точно остаются.';

  @override
  String get g24Repeats => 'В строке или столбце ещё повторяется число.';

  @override
  String get g24Touching => 'Две закрашенные клетки соприкасаются.';

  @override
  String get g24NotRepeat => 'Закрашена клетка без повтора.';

  @override
  String get g24Split => 'Незакрашенные клетки распались на отдельные области.';

  @override
  String get g24ShadeOne => 'Закрасить одну клетку';

  @override
  String get g24Shaded => 'Закрашено';

  @override
  String get g24Won => 'Повторов в строках и столбцах больше нет';

  @override
  String get g24Hint => 'Нажмите на клетку, чтобы закрасить её.';

  @override
  String get commonShaded => 'закрашена';

  @override
  String get g24CircledState => 'обведена';

  @override
  String get g25Objective =>
      'Раскрасьте сетку так, чтобы каждое число стояло на острове такого размера, а остальное было единым морем.';

  @override
  String get g25Rule1 =>
      'Нажимайте на клетку по кругу: пусто → море → остров → пусто.';

  @override
  String get g25Rule2 =>
      'На каждом острове ровно одно число, равное его размеру.';

  @override
  String get g25Rule3 => 'Острова не соприкасаются сторонами.';

  @override
  String get g25Rule4 => 'Море — единое целое без квадратов 2×2.';

  @override
  String get g25Tip1 =>
      'Клетка между двумя числами — море: она не может принадлежать обоим.';

  @override
  String get g25Tip2 => 'Начните с единиц: все соседи 1 — море.';

  @override
  String get g25Pool => 'Квадрат 2×2 целиком из моря.';

  @override
  String get g25SeaSplit => 'Море распалось на отдельные части.';

  @override
  String get g25BadIsland => 'У острова неправильный размер.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не решено ещё $count клетки.',
      many: 'Не решено ещё $count клеток.',
      few: 'Не решены ещё $count клетки.',
      one: 'Не решена ещё $count клетка.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'Раскрасить одну клетку';

  @override
  String get g25Sea => 'Море';

  @override
  String get g25Left => 'Осталось';

  @override
  String get g25Won => 'Все острова нужного размера';

  @override
  String g25IslandOf(Object size) {
    return 'остров из $size';
  }

  @override
  String get g25SeaState => 'море';

  @override
  String get g25IslandState => 'остров';

  @override
  String get g26Objective => 'Нарисуйте по точкам одну замкнутую петлю.';

  @override
  String get g26Rule1 =>
      'Нажимайте между двумя точками по кругу: пусто → линия → крестик → пусто.';

  @override
  String get g26Rule2 =>
      'Число показывает, сколько из четырёх сторон клетки проходит петля.';

  @override
  String get g26Rule3 => 'Петля не ветвится и не пересекает себя.';

  @override
  String get g26Rule4 =>
      'Все линии должны составить одну петлю, а не несколько.';

  @override
  String get g26Tip1 =>
      '0 означает, что ни одна сторона не используется, — сразу зачеркните все четыре.';

  @override
  String get g26Tip2 =>
      'Крестики полезны не меньше линий: исключённая сторона сужает остальные варианты.';

  @override
  String get g26Start => 'Нажмите между двумя точками, чтобы провести линию.';

  @override
  String get g26Branch => 'У точки больше двух линий.';

  @override
  String get g26WrongClue => 'Число не совпадает с отмеченными сторонами.';

  @override
  String get g26LooseEnd => 'У линии есть свободный конец.';

  @override
  String get g26TwoLoops => 'Петель больше одной.';

  @override
  String get g26DrawOne => 'Провести одну линию';

  @override
  String get g26Lines => 'Линии';

  @override
  String get g26Won => 'Одна чистая петля';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'Горизонтальная сторона от строки $row, столбца $col, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'Вертикальная сторона от строки $row, столбца $col, $state';
  }

  @override
  String get commonBlank => 'пусто';

  @override
  String get g26Line => 'линия';

  @override
  String get g27Objective =>
      'Осветите все белые клетки так, чтобы лампочки не светили друг на друга.';

  @override
  String get g27Rule1 =>
      'Нажимайте на белую клетку по кругу: пусто → лампа → крестик → пусто.';

  @override
  String get g27Rule2 =>
      'Лампа освещает свою клетку и светит вдоль строки и столбца до стены.';

  @override
  String get g27Rule3 => 'Лампа не может светить на другую лампу.';

  @override
  String get g27Rule4 => 'Стена с числом касается ровно стольких ламп.';

  @override
  String get g27Tip1 =>
      '0 исключает все четыре соседние клетки — сразу зачеркните их.';

  @override
  String get g27Tip2 =>
      '4 заполняет все четыре; 3 в углу почти так же однозначна.';

  @override
  String get g27SeeEachOther => 'Две лампы светят друг на друга.';

  @override
  String get g27WrongClue => 'У стены с числом неверное количество ламп.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не освещено ещё $count клетки.',
      many: 'Не освещено ещё $count клеток.',
      few: 'Не освещены ещё $count клетки.',
      one: 'Не освещена ещё $count клетка.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'Поставить одну лампу';

  @override
  String get g27Bulbs => 'Лампы';

  @override
  String get g27DarkPill => 'Темно';

  @override
  String get g27Won => 'Все клетки освещены';

  @override
  String get commonWall => 'стена';

  @override
  String g27WallNeeding(Object count) {
    return 'стена с числом $count';
  }

  @override
  String get g27Lit => 'освещена';

  @override
  String get g27DarkState => 'темно';

  @override
  String get g27Bulb => 'лампа';

  @override
  String get g28Objective =>
      'Поставьте палатку рядом с каждым деревом, соблюдая числа у строк и столбцов.';

  @override
  String get g28Rule1 =>
      'Нажимайте на клетку по кругу: пусто → палатка → трава → пусто.';

  @override
  String get g28Rule2 =>
      'Каждая палатка в паре с деревом прямо сверху, снизу, слева или справа.';

  @override
  String get g28Rule3 => 'Палатки не касаются друг друга, даже углами.';

  @override
  String get g28Rule4 =>
      'Числа показывают, сколько палаток в этой строке или столбце.';

  @override
  String get g28Tip1 => 'Строку или столбец с 0 сразу заполняйте травой.';

  @override
  String get g28Tip2 =>
      'Если у дерева один свободный сосед, палатка стоит там.';

  @override
  String get g28Touching => 'Две палатки соприкасаются.';

  @override
  String get g28NoPairing => 'Палатки не разбиваются на пары с деревьями.';

  @override
  String get g28WrongCount => 'Число в строке или столбце не совпадает.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось поставить $count палатки.',
      many: 'Осталось поставить $count палаток.',
      few: 'Осталось поставить $count палатки.',
      one: 'Осталось поставить $count палатку.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'Поставить одну палатку';

  @override
  String get g28Tents => 'Палатки';

  @override
  String get g28Trees => 'Деревья';

  @override
  String get g28Won => 'У каждого дерева своя палатка';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'В столбце $column нужно $count палатки',
      many: 'В столбце $column нужно $count палаток',
      few: 'В столбце $column нужны $count палатки',
      one: 'В столбце $column нужна $count палатка',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'В строке $row нужно $count палатки',
      many: 'В строке $row нужно $count палаток',
      few: 'В строке $row нужны $count палатки',
      one: 'В строке $row нужна $count палатка',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'дерево';

  @override
  String get g28Tent => 'палатка';

  @override
  String get g28Grass => 'трава';

  @override
  String get g29Objective =>
      'Закрасьте клетки так, чтобы каждая строка и столбец совпали с подсказкой.';

  @override
  String get g29Rule1 =>
      'Нажимайте на клетку по кругу: неизвестно → закрашено → вырезано → неизвестно.';

  @override
  String get g29Rule2 =>
      'Подсказка перечисляет по порядку длины закрашенных отрезков в линии.';

  @override
  String get g29Rule3 => 'Отрезки разделены хотя бы одной вырезанной клеткой.';

  @override
  String get g29Rule4 =>
      'Фигура найдена, когда все строки и столбцы совпадают.';

  @override
  String get g29Tip1 =>
      'Подсказка, равная длине линии, закрашивает её целиком.';

  @override
  String get g29Tip2 =>
      'Вырезать клетку так же полезно, как закрасить: это разделяет отрезки.';

  @override
  String get g29SettleOne => 'Решить одну клетку';

  @override
  String get g29Lines => 'Линии';

  @override
  String get g29Won => 'Фигура собрана верно';

  @override
  String get g29NewShape => 'Новая фигура';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не совпадает ещё $count линии.',
      many: 'Не совпадает ещё $count линий.',
      few: 'Не совпадают ещё $count линии.',
      one: 'Не совпадает ещё $count линия.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'Столбец $column, подсказка $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'Строка $row, подсказка $runs';
  }

  @override
  String get g29Zero => 'ноль';

  @override
  String get g29FilledState => 'закрашена';

  @override
  String get g29Carved => 'вырезана';

  @override
  String get g30Objective =>
      'Заполните сетку так, чтобы в каждой строке и столбце каждая цифра была один раз, а каждая клетка-группа давала свою цель.';

  @override
  String get g30Rule1 => 'Нажмите на клетку, затем на цифру.';

  @override
  String get g30Rule2 =>
      'Клетка-группа обведена жирной линией; надпись указывает цель и действие.';

  @override
  String get g30Rule3 => 'Вычитание и деление работают в любом порядке.';

  @override
  String get g30Rule4 =>
      'Клетка-группа с одним числом просто содержит эту цифру.';

  @override
  String get g30Tip1 =>
      'Группы из одной клетки — подарок, заполните их первыми.';

  @override
  String get g30Tip2 =>
      'У группы из двух клеток с большим произведением обычно мало вариантов.';

  @override
  String get g30FillOne => 'Заполнить одну клетку';

  @override
  String get g30Cages => 'Группы';

  @override
  String get g30Won => 'Все группы сошлись';

  @override
  String g30Holds(Object target) {
    return 'В этой клетке $target.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'Эта группа даёт $target, клеток: $count.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'группа $label';
  }

  @override
  String get commonCpu => 'Комп.';

  @override
  String get commonComputerWins => 'Компьютер победил.';

  @override
  String get commonComputerThinking => 'Компьютер думает…';

  @override
  String get commonDraw => 'Ничья.';

  @override
  String get commonYourTurnBlack => 'Ваш ход — вы играете чёрными.';

  @override
  String get commonWinningLine => 'выигрышная линия';

  @override
  String get commonSelected => 'выбрано';

  @override
  String get commonCanMoveHere => 'можно пойти сюда';

  @override
  String get commonPuzzle => 'Задача';

  @override
  String get g31Objective =>
      'Определите, какую цифру обозначает каждая буква, чтобы сумма сошлась.';

  @override
  String get g31Rule1 =>
      'Нажмите на букву, затем на цифру, чтобы назначить её.';

  @override
  String get g31Rule2 => 'У каждой буквы своя цифра.';

  @override
  String get g31Rule3 => 'Ни одно слово не может начинаться с нуля.';

  @override
  String get g31Rule4 => 'Задача решена, когда сложение верно.';

  @override
  String get g31Tip1 =>
      'Первая буква более длинного ответа почти всегда равна 1.';

  @override
  String get g31Tip2 =>
      'Начните с правого столбца — в него не приходит перенос.';

  @override
  String get g31ChoosePuzzle => 'Выбрать задачу';

  @override
  String get g31RevealLetter => 'Открыть одну букву';

  @override
  String get g31Letters => 'Буквы';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — решено';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'Задача: $puzzle';
  }

  @override
  String get g31AssignAll =>
      'Назначьте цифры всем буквам, чтобы проверить сумму.';

  @override
  String g31Correct(Object total) {
    return '$total — верно';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total, а в ответе $target';
  }

  @override
  String g31Letter(Object letter) {
    return 'Буква $letter';
  }

  @override
  String get g31Unassigned => 'не назначена';

  @override
  String get g31InUse => 'занята';

  @override
  String get g32Objective =>
      'Расставьте числа так, чтобы суммы во всех строках, столбцах и обеих диагоналях были равны.';

  @override
  String get g32Rule1 =>
      'Нажмите на клетку, затем на число, чтобы поставить его.';

  @override
  String get g32Rule2 => 'Каждое число используется ровно один раз.';

  @override
  String get g32Rule3 => 'Тёмные клетки заданы заранее и не меняются.';

  @override
  String get g32Rule4 =>
      'Число, уже стоящее на поле, переместится, если поставить его снова.';

  @override
  String get g32Tip1 => 'В квадрате 3×3 в центре всегда среднее число — 5.';

  @override
  String get g32Tip2 =>
      'Заполненная линия с неверной суммой подсвечивается красным.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · сумма $total';
  }

  @override
  String get g32FillOne => 'Заполнить одну клетку';

  @override
  String get commonPlaced => 'Поставлено';

  @override
  String get g32Lines => 'Линии';

  @override
  String g32Won(Object total) {
    return 'Каждая линия даёт $total';
  }

  @override
  String g32MustSum(Object total) {
    return 'Сумма каждой линии должна быть $total.';
  }

  @override
  String get g32Given => 'задано';

  @override
  String get g32LineWrong => 'линия неверна';

  @override
  String g32Number(Object number) {
    return 'Число $number';
  }

  @override
  String get g32PlacedState => 'поставлено';

  @override
  String get g33Objective =>
      'Определите, что выдаст схема при заданных входах.';

  @override
  String get g33Rule1 =>
      'Каждый раунд задаёт входные биты. Проведите их через вентили.';

  @override
  String get g33Rule2 => 'Затем предскажите выход: нажмите 0 или 1.';

  @override
  String get g33Rule3 =>
      'После ответа провода подсвечиваются и показывают, что было на самом деле.';

  @override
  String g33Rule4(Object count) {
    return 'Верные ответы подряд складываются в серию. После $count готовых схем идёт «Случайная схема» — каждый раунд новая.';
  }

  @override
  String get g33Tip1 =>
      'Идите сверху вниз, записывая значение каждого провода.';

  @override
  String get g33Tip2 => 'NAND и NOR — это AND и OR с инвертированным ответом.';

  @override
  String get g33ChooseCircuit => 'Выбрать схему';

  @override
  String get g33RandomOption => 'Случайная схема (новая каждый раунд)';

  @override
  String get g33RandomCircuit => 'Случайная схема';

  @override
  String g33HalfAdder(Object formula) {
    return 'Перенос полусумматора: $formula';
  }

  @override
  String get g33Majority => 'Большинство: два или больше входов равны 1';

  @override
  String g33Correct(Object value) {
    return 'Верно — на выходе $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'На выходе $value, а не $guess';
  }

  @override
  String get g33NextCircuit => 'Следующая схема';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Глубина $depth · $count вентиля',
      many: 'Глубина $depth · $count вентилей',
      few: 'Глубина $depth · $count вентиля',
      one: 'Глубина $depth · $count вентиль',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'Другая схема';

  @override
  String get g33NewInputs => 'Новые входы, та же схема';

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
  String get g33Question => 'Что выдаст схема?';

  @override
  String g33Answer(Object value) {
    return 'Ответ $value';
  }

  @override
  String get g33HintAnd => 'Выход равен 1, только если оба входа равны 1.';

  @override
  String get g33HintOr => 'Выход равен 1, если хотя бы один вход равен 1.';

  @override
  String get g33HintNot => 'Выход — инверсия A. B не подключён.';

  @override
  String get g33HintXor => 'Выход равен 1, когда входы различаются.';

  @override
  String get g33HintNand => 'Выход равен 0, только если оба входа равны 1.';

  @override
  String get g33HintAndOr =>
      'Сначала AND первых двух, затем OR результата с C.';

  @override
  String get g33HintAndBOrC =>
      'Сначала OR последних двух, затем AND результата с A.';

  @override
  String get g33HintNotXor =>
      'Сначала инвертируйте A, затем XOR результата с B.';

  @override
  String get g33HintXorNotC => 'A и B должны различаться, а C должен быть 0.';

  @override
  String get g33HintNor => 'NOR равен 1, только если оба его входа равны 0.';

  @override
  String get g33HintHalfAdder => 'A должен быть 1, и ровно один из B и C.';

  @override
  String get g33HintMajority =>
      'Выход равен 1, если хотя бы два из трёх входов равны 1.';

  @override
  String get g33HintRandom =>
      'Решайте по одному вентилю, записывая каждый провод.';

  @override
  String get g34Objective =>
      'Забирайте предметы из кучек. Что значит взять последний, решает выбранное правило.';

  @override
  String get g34Rule1 =>
      'В свой ход заберите сколько угодно предметов из одной кучки.';

  @override
  String get g34Rule2 => 'Взять нужно хотя бы один.';

  @override
  String get g34Rule3 =>
      'Компьютер играет в ним идеально — он не упускает победу.';

  @override
  String get g34Rule4 =>
      'Переключайте «последний выигрывает» и «последний проигрывает» в меню.';

  @override
  String get g34Tip1 =>
      'Позиция для вас проиграна, если XOR всех кучек равен нулю.';

  @override
  String get g34Tip2 =>
      'Старайтесь оставлять компьютеру сбалансированную позицию, а не брать жадно.';

  @override
  String g34TakeFrom(Object pile) {
    return 'Берите из кучки $pile.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'Компьютер взял $count из кучки $pile.';
  }

  @override
  String get g34TapPile => 'Нажмите на кучку, чтобы брать из неё.';

  @override
  String get g34ScoringRule => 'Правило победы';

  @override
  String get g34Left => 'Осталось';

  @override
  String get g34WonBanner => 'Вы обыграли идеального игрока';

  @override
  String get g34LostNormal => 'Компьютер забрал последний предмет';

  @override
  String get g34LostMisere => 'Вам достался последний предмет';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Кучка $pile, $count предмета',
      many: 'Кучка $pile, $count предметов',
      few: 'Кучка $pile, $count предмета',
      one: 'Кучка $pile, $count предмет',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return 'Взять $count';
  }

  @override
  String get g34RuleNormal => 'Последний выигрывает';

  @override
  String get g34RuleNormalDesc => 'Заберите последний предмет, чтобы победить.';

  @override
  String get g34RuleMisere => 'Последний проигрывает';

  @override
  String get g34RuleMisereDesc =>
      'Проигрывает тот, кому придётся взять последний предмет.';

  @override
  String get g35Objective => 'Замкните больше квадратов, чем компьютер.';

  @override
  String get g35Rule1 =>
      'Нажмите между двумя точками, чтобы провести ближайшую к пальцу линию.';

  @override
  String get g35Rule2 =>
      'Замкнув четвёртую сторону квадрата, вы забираете его — и ходите снова.';

  @override
  String get g35Rule3 => 'Игра заканчивается, когда проведены все линии.';

  @override
  String get g35Rule4 => 'Побеждает тот, у кого больше квадратов.';

  @override
  String get g35Tip1 =>
      'Не проводите третью сторону квадрата: так вы его отдаёте.';

  @override
  String get g35Tip2 =>
      'В конце открывайте самую короткую цепочку — так отдадите меньше всего.';

  @override
  String get g35YourTurn => 'Ваш ход — нажмите между двумя точками.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Поровну: по $count квадрата',
      many: 'Поровну: по $count квадратов',
      few: 'Поровну: по $count квадрата',
      one: 'Поровну: по $count квадрату',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'Горизонтальная линия от строки $row, столбца $col';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'Вертикальная линия от строки $row, столбца $col';
  }

  @override
  String get g35Drawn => 'проведена';

  @override
  String get g35Open => 'свободна';

  @override
  String get g36Objective => 'Выстройте свои знаки в линию раньше компьютера.';

  @override
  String get g36Rule1 => 'Вы играете крестиками и всегда ходите первым.';

  @override
  String get g36Rule2 => 'Нажмите на пустую клетку, чтобы поставить свой знак.';

  @override
  String get g36Rule3 =>
      'В классике нужно три в ряд, в гомоку — четыре на поле 5×5.';

  @override
  String get g36Rule4 =>
      'Линия может идти по горизонтали, вертикали или диагонали.';

  @override
  String get g36Tip1 =>
      'На поле 3×3 компьютер играет идеально — лучшее, чего можно добиться, это ничья.';

  @override
  String get g36Tip2 => 'На поле 3×3 сильнейший первый ход — в центр.';

  @override
  String get g36YourTurn => 'Ваш ход — вы играете крестиками.';

  @override
  String get g36Variant => 'Вариант';

  @override
  String get g36WinDrawLoss => 'П/Н/П';

  @override
  String get g36DrawBanner => 'Никто не смог собрать линию';

  @override
  String get g36Won => 'Вы успели первым';

  @override
  String get g36Lost => 'Компьютер успел первым';

  @override
  String get g36Gomoku => 'Гомоку 5×5';

  @override
  String get g37Objective =>
      'Выстройте пять своих камней в ряд раньше компьютера.';

  @override
  String get g37Rule1 => 'Вы играете чёрными (●) и всегда ходите первым.';

  @override
  String get g37Rule2 => 'Нажмите на пересечение, чтобы поставить камень.';

  @override
  String get g37Rule3 =>
      'Пятёрка может идти по горизонтали, вертикали или диагонали.';

  @override
  String get g37Rule4 => 'Камни никогда не снимаются с доски.';

  @override
  String get g37Tip1 =>
      'Открытая тройка — три камня со свободными концами — превращается в неостановимую четвёрку, если её не закрыть.';

  @override
  String get g37Tip2 =>
      'Следите за обоими концами каждой линии: зажатая с двух сторон до пяти не дорастёт.';

  @override
  String get g37Tip3 =>
      'Отмена возвращает ваш ход вместе с ответом компьютера.';

  @override
  String get g37Full => 'Доска заполнена — ничья.';

  @override
  String get g37WinLoss => 'П/П';

  @override
  String get g37DrawBanner => 'Никто не собрал пятёрку';

  @override
  String get g37Won => 'Пять в ряд';

  @override
  String get g37Lost => 'Компьютер первым собрал пятёрку';

  @override
  String get g37BlackStone => 'чёрный камень';

  @override
  String get g37WhiteStone => 'белый камень';

  @override
  String get g38Objective =>
      'Закончите партию с бо́льшим числом фишек на доске, чем у компьютера.';

  @override
  String get g38Rule1 => 'Вы играете чёрными (●) и всегда ходите первым.';

  @override
  String get g38Rule2 =>
      'Ход должен зажать линию фишек компьютера между поставленной фишкой и одной из ваших.';

  @override
  String get g38Rule3 =>
      'Все зажатые фишки переворачиваются в ваш цвет — сразу во всех направлениях.';

  @override
  String get g38Rule4 =>
      'Если хода нет, вы пропускаете, и соперник ходит снова.';

  @override
  String get g38Rule5 => 'Игра заканчивается, когда ходов нет ни у кого.';

  @override
  String get g38Tip1 =>
      'Угловые фишки перевернуть нельзя — это самые сильные клетки доски.';

  @override
  String get g38Tip2 =>
      'Избегайте клеток рядом с пустым углом: обычно они его отдают.';

  @override
  String get g38Tip3 =>
      'Большой ранний перевес — ловушка. Меньше фишек в середине партии часто даёт больше выбора потом.';

  @override
  String g38DrawEach(Object count) {
    return 'Ничья — по $count.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'Вы победили со счётом $you:$cpu.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'Компьютер победил со счётом $cpu:$you.';
  }

  @override
  String get g38Passed => 'У компьютера не было хода — снова ваш ход.';

  @override
  String get g38DrawBanner => 'Доска поделена поровну';

  @override
  String get g38Won => 'У вас больше фишек';

  @override
  String get g38Lost => 'У компьютера больше фишек';

  @override
  String get g38BlackDisc => 'чёрная фишка';

  @override
  String get g38WhiteDisc => 'белая фишка';

  @override
  String get g38Playable => 'можно ходить';

  @override
  String get g39Objective =>
      'Найдите ход, который вынуждает мат. Белые всегда ходят первыми.';

  @override
  String get g39Rule1 =>
      'Нажмите на свою фигуру, затем на клетку, куда она должна пойти.';

  @override
  String get g39Rule2 =>
      'Клетки, куда фигура может пойти по правилам, отмечены.';

  @override
  String get g39Rule3 =>
      'Мат в 1 ход — один ход; мат в 2 хода — ещё один после ответа чёрных.';

  @override
  String get g39Rule4 =>
      'Засчитывается любой ход, который действительно ставит мат, а не только записанный ответ.';

  @override
  String get g39Tip1 =>
      'Сначала ищите шахи, потом — от какого из них королю не уйти.';

  @override
  String get g39Tip2 =>
      'Королю без свободных полей часто ставят мат, потому что его запирают свои же фигуры.';

  @override
  String get g39Tip3 =>
      'Кнопка «Показать решение» разыграет ответ, если хотите его увидеть.';

  @override
  String get g39Solved => 'Мат — отлично сыграно.';

  @override
  String get g39FinishIt => 'Теперь добейте.';

  @override
  String g39Replied(Object move) {
    return 'Чёрные ответили $move. Теперь добейте.';
  }

  @override
  String get g39Wrong => 'Не тот ход — попробуйте ещё.';

  @override
  String get g39Puzzles => 'Задачи';

  @override
  String g39AllOption(Object count) {
    return 'Все задачи ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'Мат в 1 ход ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'Мат в 2 хода — сложнее ($count)';
  }

  @override
  String get g39Reveal => 'Показать решение';

  @override
  String get g39MateIn1 => 'Мат в 1 ход';

  @override
  String get g39MateIn2 => 'Мат в 2 хода';

  @override
  String get commonPuzzlePrevious => 'Предыдущая задача';

  @override
  String get commonPuzzleNext => 'Следующая задача';

  @override
  String g39Title1(Object piece) {
    return 'Мат в 1 ход — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return 'Мат в 2 хода — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'Ключевая фигура — $piece на $square. Один из её ходов сразу всё решает.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'Ключевая фигура — $piece на $square. Начните с неё — любой ответ чёрных ведёт к мату.';
  }

  @override
  String get g39King => 'Король';

  @override
  String get g39Queen => 'Ферзь';

  @override
  String get g39Rook => 'Ладья';

  @override
  String get g39Bishop => 'Слон';

  @override
  String get g39Knight => 'Конь';

  @override
  String get g39Pawn => 'Пешка';

  @override
  String get g39WhiteKing => 'белый король';

  @override
  String get g39WhiteQueen => 'белый ферзь';

  @override
  String get g39WhiteRook => 'белая ладья';

  @override
  String get g39WhiteBishop => 'белый слон';

  @override
  String get g39WhiteKnight => 'белый конь';

  @override
  String get g39WhitePawn => 'белая пешка';

  @override
  String get g39BlackKing => 'чёрный король';

  @override
  String get g39BlackQueen => 'чёрный ферзь';

  @override
  String get g39BlackRook => 'чёрная ладья';

  @override
  String get g39BlackBishop => 'чёрный слон';

  @override
  String get g39BlackKnight => 'чёрный конь';

  @override
  String get g39BlackPawn => 'чёрная пешка';

  @override
  String get g40Objective =>
      'Заберите все шашки компьютера или оставьте его без ходов.';

  @override
  String get g40Rule1 =>
      'Вы играете красными, ходите первым и двигаетесь вверх по доске.';

  @override
  String get g40Rule2 =>
      'Шашки ходят на одну клетку по диагонали по тёмным полям.';

  @override
  String get g40Rule3 =>
      'Перепрыгните соседнюю шашку соперника, чтобы её взять.';

  @override
  String get g40Rule4 => 'Бить обязательно — если можно взять, нужно брать.';

  @override
  String get g40Rule5 =>
      'Если взятие можно продолжить, его нужно продолжить в тот же ход.';

  @override
  String get g40Rule6 =>
      'Дойдя до последнего ряда, шашка становится дамкой, а дамка ходит в обе стороны.';

  @override
  String get g40Tip1 =>
      'Раз бить обязательно, жертва шашки может затянуть компьютер туда, куда он не хотел.';

  @override
  String get g40Tip2 =>
      'Удерживая свой последний ряд, вы не даёте компьютеру получить дамку.';

  @override
  String get g40Tip3 =>
      'Если 80 ходов не было взятий и ходов простых шашек, объявляется ничья.';

  @override
  String get g40DrawStatus => 'Ничья — давно нет продвижения.';

  @override
  String get g40KeepJumping => 'Бейте дальше — это обязательно.';

  @override
  String get g40MustCapture => 'Нужно бить.';

  @override
  String get g40YourTurn => 'Ваш ход — вы играете красными.';

  @override
  String get g40DrawBanner => 'Ни одна сторона не смогла продвинуться';

  @override
  String get g40Won => 'Вы очистили доску';

  @override
  String get g40Lost => 'Компьютер очистил доску';

  @override
  String get g40RedPiece => 'красная шашка';

  @override
  String get g40RedKing => 'красная дамка';

  @override
  String get g40BlackPiece => 'чёрная шашка';

  @override
  String get g40BlackKing => 'чёрная дамка';

  @override
  String get g40Movable => 'может ходить';

  @override
  String commonColumn(Object column) {
    return 'Столбец $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'Столбец $column, карта $position';
  }

  @override
  String get commonFaceDown => 'рубашкой вверх';

  @override
  String commonFoundation(Object suit) {
    return 'База $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$rank $suit';
  }

  @override
  String get commonRankAce => 'туз';

  @override
  String get commonRankJack => 'валет';

  @override
  String get commonRankQueen => 'дама';

  @override
  String get commonRankKing => 'король';

  @override
  String get commonSuitSpades => 'пик';

  @override
  String get commonSuitHearts => 'червей';

  @override
  String get commonSuitDiamonds => 'бубен';

  @override
  String get commonSuitClubs => 'треф';

  @override
  String get commonHome => 'В базе';

  @override
  String get commonNewDeal => 'Новая раздача';

  @override
  String get commonAllFoundations => 'Все четыре базы собраны.';

  @override
  String get commonTapDestination => 'Нажмите, куда положить карту.';

  @override
  String get commonHint => 'Подсказка';

  @override
  String get commonOpponent => 'Соперник';

  @override
  String commonPlayingLevel(Object level) {
    return 'Уровень: $level';
  }

  @override
  String get commonNotRecordedHint => 'Не засчитано — вы брали подсказку';

  @override
  String get commonLeft => 'Осталось';

  @override
  String get commonGiven => 'задано';

  @override
  String get commonPlayable => 'можно ходить';

  @override
  String get g41Objective =>
      'Уберите все 144 костяшки, снимая одинаковые пары.';

  @override
  String get g41Rule1 =>
      'Костяшка свободна, если на ней ничего не лежит и слева или справа от неё пусто.';

  @override
  String get g41Rule2 =>
      'Нажмите на две одинаковые свободные костяшки, чтобы снять их.';

  @override
  String get g41Rule3 =>
      'Любой цветок подходит к любому цветку, любой сезон — к любому сезону.';

  @override
  String get g41Rule4 =>
      'Когда ходов нет, «Перемешать» раскладывает оставшиеся костяшки заново.';

  @override
  String get g41Tip1 =>
      'Любую раскладку можно разобрать, но не каждый допустимый ход ведёт к победе.';

  @override
  String get g41Tip2 =>
      'Сначала снимайте верхние и крайние костяшки — они открывают больше всего.';

  @override
  String get g41Tip3 =>
      'Отмена выручит, если вы застряли; подсказка покажет пару, которая ещё ведёт к финишу.';

  @override
  String get g41Cleared => 'Поле очищено.';

  @override
  String get g41NoMovesUndo => 'Ходов нет — отмените или перемешайте.';

  @override
  String get g41NoMovesShuffle => 'Ходов нет — перемешайте, чтобы продолжить.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count костяшки.',
      many: 'Осталось $count костяшек.',
      few: 'Осталось $count костяшки.',
      one: 'Осталась $count костяшка.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'Перемешать';

  @override
  String get g41Shuffles => 'Перемешано';

  @override
  String get g41NoShuffle => 'Очищено без перемешивания';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Очищено, $count перемешивания',
      many: 'Очищено, $count перемешиваний',
      few: 'Очищено, $count перемешивания',
      one: 'Очищено, $count перемешивание',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'Костяшка $slot';
  }

  @override
  String get g41Free => 'свободна';

  @override
  String get g41Blocked => 'заблокирована';

  @override
  String get g41Hinted => 'подсказана';

  @override
  String g41Circles(Object number) {
    return 'Круги $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'Бамбук $number';
  }

  @override
  String g41Characters(Object number) {
    return 'Знаки $number';
  }

  @override
  String get g41WindEast => 'Восточный ветер';

  @override
  String get g41WindSouth => 'Южный ветер';

  @override
  String get g41WindWest => 'Западный ветер';

  @override
  String get g41WindNorth => 'Северный ветер';

  @override
  String get g41DragonRed => 'Красный дракон';

  @override
  String get g41DragonGreen => 'Зелёный дракон';

  @override
  String get g41DragonWhite => 'Белый дракон';

  @override
  String g41Flower(Object number) {
    return 'Цветок $number';
  }

  @override
  String g41Season(Object number) {
    return 'Сезон $number';
  }

  @override
  String get g42Objective => 'Соберите все четыре базы от туза до короля.';

  @override
  String get g42Rule1 =>
      'Нажмите на карту, чтобы взять её, затем — куда её положить. Отмена возвращает ход, но сама считается ходом.';

  @override
  String get g42Rule2 => 'На столе карты кладутся по убыванию, чередуя цвета.';

  @override
  String get g42Rule3 => 'Пустой столбец можно начать только королём.';

  @override
  String get g42Rule4 =>
      'Ряд карт переносится целиком, только если он уже упорядочен.';

  @override
  String get g42Rule5 =>
      'Нажмите на колоду, чтобы открыть карту, — или сразу три (играть можно только верхней), если выбрать в меню «По три». Закончившаяся колода используется снова.';

  @override
  String get g42Tip1 =>
      'Открывайте закрытые карты пораньше — заваленный столбец только мешает.';

  @override
  String get g42Tip2 =>
      'Слишком рано отправленная в базу карта может оставить без места ту, которой она была нужна. Её всегда можно вернуть.';

  @override
  String get g42Tip3 =>
      'Когда все карты открыты, «Доиграть» закончит партию сам.';

  @override
  String get g42EveryCardUp => 'Все карты открыты — доиграйте.';

  @override
  String g42HomeCount(Object count) {
    return 'В базе $count из 52.';
  }

  @override
  String get g42Draw => 'Сдача';

  @override
  String get g42DrawOne => 'По одной карте';

  @override
  String get g42DrawThree => 'По три — сложнее';

  @override
  String get g42Finish => 'Доиграть';

  @override
  String get g42StockRecycle => 'Колода пуста, нажмите, чтобы начать заново';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Колода, $count карты',
      many: 'Колода, $count карт',
      few: 'Колода, $count карты',
      one: 'Колода, $count карта',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'Сброс';

  @override
  String get g43Objective => 'Соберите все четыре базы от туза до короля.';

  @override
  String get g43Rule1 =>
      'Все карты открыты с самого начала — ничего не спрятано.';

  @override
  String get g43Rule2 => 'Отмена возвращает ход, но сама считается ходом.';

  @override
  String get g43Rule3 => 'На столе карты кладутся по убыванию, чередуя цвета.';

  @override
  String get g43Rule4 => 'Пустой столбец можно начать любой картой.';

  @override
  String get g43Rule5 => 'В свободной ячейке помещается одна карта.';

  @override
  String get g43Rule6 =>
      'Ряд переносится, только если свободные ячейки могли бы перенести его по одной карте.';

  @override
  String get g43Tip1 =>
      'Предел переноса — (свободные ячейки + 1) × 2 за каждый пустой столбец, так что свободные ячейки — это то, что вообще позволяет ходить.';

  @override
  String get g43Tip2 =>
      'Освободить столбец полезнее, чем кажется, — это удваивает объём переноса.';

  @override
  String get g43Tip3 =>
      'Почти любую раздачу можно выиграть, так что тупик — обычно ошибка, а не невезение.';

  @override
  String get g43NoMoves => 'Ходов нет — раздайте заново.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'В руке $count карты — выберите, куда положить.',
      many: 'В руке $count карт — выберите, куда положить.',
      few: 'В руке $count карты — выберите, куда положить.',
      one: 'В руке $count карта — выберите, куда положить.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Можно перенести $count карты за раз.',
      many: 'Можно перенести $count карт за раз.',
      few: 'Можно перенести $count карты за раз.',
      one: 'Можно перенести $count карту за раз.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'Свободная ячейка $number';
  }

  @override
  String get g44Objective =>
      'Соберите восемь рядов от короля до туза. Каждый готовый ряд уходит со стола.';

  @override
  String get g44Rule1 =>
      'Кладите карту на карту ровно на ранг старше — 7 на 8.';

  @override
  String get g44Rule2 =>
      'Убывающий ряд переносится целиком, если на нём ничего не лежит.';

  @override
  String get g44Rule3 => 'Пустой столбец можно начать любой картой.';

  @override
  String get g44Rule4 =>
      'Раздача добавляет по карте в каждый столбец, но только если пустых нет.';

  @override
  String get g44Rule5 => 'Открывшаяся закрытая карта переворачивается.';

  @override
  String get g44Tip1 =>
      'Освобождайте столбец, когда можете, — только туда можно положить короля.';

  @override
  String get g44Tip2 =>
      'Перед раздачей проверьте, что каждый столбец сможет принять новую карту: от бесполезной раздачи трудно оправиться.';

  @override
  String get g44Tip3 =>
      'Отмена не ограничена до последней раздачи, так что пробовать ничего не стоит.';

  @override
  String get g44AllRuns => 'Все восемь рядов собраны.';

  @override
  String get g44HoldingOne => 'В руке карта — нажмите, куда её положить.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'В руке $count карты — нажмите, куда положить.',
      many: 'В руке $count карт — нажмите, куда положить.',
      few: 'В руке $count карты — нажмите, куда положить.',
      one: 'В руке $count карта — нажмите, куда положить.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'Ходов нет, и отменять нечего.';

  @override
  String get g44FillEmpty => 'Заполните пустой столбец перед раздачей.';

  @override
  String get g44NoMoves => 'Ходов нет — отмените или раздайте ещё.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count раздачи',
      many: 'Осталось $count раздач',
      few: 'Осталось $count раздачи',
      one: 'Осталась $count раздача',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count карты закрыты.',
      many: '$count карт закрыто.',
      few: '$count карты закрыты.',
      one: '$count карта закрыта.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'Ряды';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return 'Собрано рядов: $done из $total';
  }

  @override
  String g44Deal(Object count) {
    return 'Раздать ($count)';
  }

  @override
  String get g44CanDrop => 'можно положить сюда';

  @override
  String get g45Objective =>
      'Закончите игру с бо́льшим числом камней в своём амбаре, чем у соперника.';

  @override
  String get g45Rule1 =>
      'Нажмите на одну из своих шести лунок, чтобы взять камни.';

  @override
  String get g45Rule2 =>
      'Камни раскладываются по одному в лунку против часовой стрелки — в свой амбар, но никогда в амбар соперника.';

  @override
  String get g45Rule3 =>
      'Если последний камень попал в ваш амбар, вы ходите снова.';

  @override
  String get g45Rule4 =>
      'Если он попал в пустую лунку на вашей стороне, вы забираете его и всё из лунки напротив.';

  @override
  String get g45Rule5 =>
      'Когда у одной стороны кончаются камни, другая забирает оставшиеся.';

  @override
  String get g45Tip1 =>
      'Свободные ходы идут цепочкой — ищите лунку, камни из которой ровно доходят до амбара, а потом ищите снова.';

  @override
  String get g45Tip2 =>
      'Пустая лунка на вашей стороне — ловушка, ждущая захвата.';

  @override
  String get g45Tip3 =>
      'Следите, что ваш ход оставляет напротив пустых лунок соперника.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'Вы победили со счётом $you:$opponent.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'Соперник победил со счётом $opponent:$you.';
  }

  @override
  String g45Draw(Object count) {
    return 'Ничья: по $count.';
  }

  @override
  String get g45Thinking => 'Соперник думает…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Захвачено $count камня.',
      many: 'Захвачено $count камней.',
      few: 'Захвачено $count камня.',
      one: 'Захвачен $count камень.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'Свободный ход — ходите снова.';

  @override
  String get g45OpponentFreeTurn => 'Соперник получил свободный ход.';

  @override
  String get g45YourTurn => 'Ваш ход — нажмите на одну из своих лунок.';

  @override
  String g45OpponentPit(Object number) {
    return 'Лунка соперника $number';
  }

  @override
  String g45YourPit(Object number) {
    return 'Ваша лунка $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, $count камня',
      many: '$place, $count камней',
      few: '$place, $count камня',
      one: '$place, $count камень',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'Ваш амбар';

  @override
  String get g45OpponentStore => 'Амбар соперника';

  @override
  String get g46Objective => 'Перенесите всю башню на другой стержень.';

  @override
  String get g46Rule1 =>
      'Нажмите на стержень, чтобы взять верхний диск, затем — куда его положить.';

  @override
  String get g46Rule2 => 'За раз перемещается только один диск.';

  @override
  String get g46Rule3 => 'Диск нельзя класть на меньший.';

  @override
  String get g46Rule4 =>
      'Засчитывается финиш на любом из двух других стержней.';

  @override
  String get g46Tip1 =>
      'Для N дисков нужно минимум 2^N − 1 ходов: 7 для трёх, 63 для шести.';

  @override
  String get g46Tip2 =>
      'Чтобы перенести N дисков, сначала уберите с дороги N−1 — вот и вся головоломка в одной фразе.';

  @override
  String get g46Tip3 => 'Отмена бесплатна — ход вычитается и из счётчика.';

  @override
  String g46SolvedPerfect(Object count) {
    return 'Решено за $count — меньше нельзя.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return 'Решено за $moves, лишних: $wasted.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'Попробуйте диск $disc: $from → $to.';
  }

  @override
  String get g46TapPeg => 'Нажмите на стержень, чтобы положить диск.';

  @override
  String g46MovesLeft(Object count) {
    return 'Отсюда минимум ходов: $count.';
  }

  @override
  String get g46BestPossible => 'Минимум';

  @override
  String g46PerfectBanner(Object count) {
    return 'Идеально — ходов: $count';
  }

  @override
  String g46FewestFor(Object count) {
    return 'Меньше нельзя для дисков: $count';
  }

  @override
  String g46FewestIs(Object count) {
    return 'Минимум — $count';
  }

  @override
  String get g46Discs => 'Диски';

  @override
  String g46Peg(Object name) {
    return 'Стержень $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'диски $list';
  }

  @override
  String get g46HintTarget => 'цель подсказки';

  @override
  String get g47Objective =>
      'Дойдите из левого верхнего угла до звезды в правом нижнем.';

  @override
  String get g47Rule1 =>
      'Проведите по лабиринту или нажмите стрелку, чтобы сдвинуться на клетку.';

  @override
  String get g47Rule2 =>
      'Стены не пропускают — пройти можно только через проход.';

  @override
  String get g47Rule3 =>
      'В каждом лабиринте между любыми двумя клетками ровно один путь.';

  @override
  String get g47Rule4 =>
      'Шаги назад тоже считаются, так что неверный поворот стоит вдвойне.';

  @override
  String get g47Tip1 =>
      'Подсказка показывает следующий шаг кратчайшего пути от того места, где вы стоите, а не от старта.';

  @override
  String get g47Tip2 => 'Прохождение с подсказкой не засчитывается в рекорд.';

  @override
  String get g47Tip3 =>
      'Если идти вдоль стены с одной стороны, из идеального лабиринта всегда выйдешь, но редко кратчайшим путём.';

  @override
  String g47SolvedPerfect(Object count) {
    return 'Решено, шагов: $count — меньше нельзя.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return 'Решено, шагов: $steps; можно было за $optimal.';
  }

  @override
  String get g47RouteShown => 'Путь показан.';

  @override
  String get g47KeepGoing => 'Продолжайте.';

  @override
  String g47TryMoving(Object direction) {
    return 'Попробуйте: $direction.';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'Отсюда минимум шагов: $count.';
  }

  @override
  String get g47BackToStart => 'Вернуться к старту';

  @override
  String get g47Steps => 'Шаги';

  @override
  String get g47Shortest => 'Кратчайший';

  @override
  String g47PerfectBanner(Object count) {
    return 'Идеальный путь — шагов: $count';
  }

  @override
  String g47SolvedBanner(Object count) {
    return 'Решено, шагов: $count';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'Кратчайший путь — шагов: $count';
  }

  @override
  String get g47NewMaze => 'Новый лабиринт';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'Лабиринт $size на $size. Вы в строке $row, столбце $col. До цели шагов: $steps.';
  }

  @override
  String get g47Solve => 'Решить';

  @override
  String g47Move(Object direction) {
    return 'Шаг: $direction';
  }

  @override
  String get g47Blocked => 'закрыто';

  @override
  String get g48Objective =>
      'Посмотрите, как два алгоритма поиска находят кратчайший путь по одной сетке и насколько по-разному они работают.';

  @override
  String get g48Rule1 =>
      'Проводите по сетке, чтобы рисовать стены, или нажмите на стену, чтобы убрать её.';

  @override
  String get g48Rule2 => 'Зелёный угол — старт, красный — цель.';

  @override
  String get g48Rule3 => 'Поиск в ширину расходится равномерно во все стороны.';

  @override
  String get g48Rule4 =>
      'A* ориентируется на оставшееся расстояние и поэтому целится в цель.';

  @override
  String get g48Rule5 =>
      'Оба всегда находят кратчайший путь — разница в том, сколько работы на это уходит.';

  @override
  String get g48Tip1 =>
      'Запустите оба на одной сетке: A* обычно просматривает чуть больше половины клеток.';

  @override
  String get g48Tip2 =>
      'Перегородите коридор — и A* теряет преимущество: оценка помогает, только когда прямая примерно верна.';

  @override
  String get g48Tip3 =>
      'В случайной сетке путь всегда открыт, так что поиск не провалится, если вы сами его не закроете.';

  @override
  String get g48Searching => 'Поиск…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'Нарисуйте стены и запустите $algorithm.';
  }

  @override
  String get g48NoRouteRemove =>
      'Пути нет — уберите стену или сгенерируйте заново.';

  @override
  String get g48NoRoute => 'Пути к цели нет.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm просмотрел на $count клеток меньше, чем $other.';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm просмотрел на $count клеток больше, чем $other.';
  }

  @override
  String get g48Same => 'Оба просмотрели одинаковое число клеток.';

  @override
  String g48Found(Object steps, Object cells) {
    return 'Путь найден: шагов $steps, просмотрено клеток $cells.';
  }

  @override
  String get g48LookedAt => 'Просмотрено';

  @override
  String get g48Route => 'Путь';

  @override
  String get g48BestAStar => 'Рекорд A*';

  @override
  String g48Run(Object algorithm) {
    return 'Запустить $algorithm';
  }

  @override
  String get g48Random => 'Случайно';

  @override
  String get g48Clear => 'Очистить';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm: просмотрено клеток $cells, путь $steps шагов';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: клеток $cells · шагов $steps';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'Сетка, стен: $walls. Просмотрено клеток: $cells.';
  }

  @override
  String get g48NoRouteShown => 'Путь не показан.';

  @override
  String g48RouteOf(Object steps) {
    return 'Путь: шагов $steps.';
  }

  @override
  String get g48BfsDesc => 'Исследует равномерно во все стороны.';

  @override
  String get g48AStarDesc => 'Целится в цель по манхэттенскому расстоянию.';

  @override
  String get g49Objective =>
      'Соедините острова мостами так, чтобы у каждого было ровно столько, сколько указано, и все острова составили одну группу.';

  @override
  String get g49Rule1 =>
      'Нажмите на один остров, затем на другой, чтобы построить между ними мост.';

  @override
  String get g49Rule2 =>
      'Нажмите ту же пару ещё раз для двойного моста и ещё раз, чтобы убрать.';

  @override
  String get g49Rule3 =>
      'Мосты идут только по горизонтали или вертикали — не по диагонали.';

  @override
  String get g49Rule4 => 'Мосты не пересекаются и не проходят над островами.';

  @override
  String get g49Rule5 =>
      'Остров готов, когда число мостов совпадает с его числом.';

  @override
  String get g49Tip1 =>
      'Острову с числом 8 нужны по два моста во все четыре стороны — их всегда можно рисовать первыми.';

  @override
  String get g49Tip2 =>
      'Две единицы рядом соединять нельзя — пара окажется отрезанной от остальных.';

  @override
  String get g49Tip3 =>
      'Выполнить все числа мало — острова должны составлять одну группу.';

  @override
  String get g49Building => 'Создаём задачу…';

  @override
  String get g49Connected => 'Все острова соединены.';

  @override
  String g49NeedsMore(Object count) {
    return 'Нажмите на другой остров — этому нужно ещё $count.';
  }

  @override
  String get g49IslandDone =>
      'Этот остров готов. Нажмите на другой, чтобы соединять в другом месте.';

  @override
  String get g49NotConnected =>
      'Все числа выполнены, но острова соединены не все.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count острова ещё нуждаются в мостах.',
      many: '$count островам ещё нужны мосты.',
      few: '$count островам ещё нужны мосты.',
      one: '$count острову ещё нужны мосты.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'Убрать мосты';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'Остров в строке $row, столбце $col: нужно $needed, есть $built';
  }

  @override
  String get g49Done => 'готов';

  @override
  String get g50Objective =>
      'Заполните каждую пустую клетку 0 или 1, не нарушив правил.';

  @override
  String get g50Rule1 =>
      'Нажимайте на клетку по кругу: пусто, 0, 1, снова пусто.';

  @override
  String get g50Rule2 =>
      'Три одинаковые цифры не могут стоять подряд ни по горизонтали, ни по вертикали.';

  @override
  String get g50Rule3 =>
      'В каждой строке и каждом столбце нулей столько же, сколько единиц.';

  @override
  String get g50Rule4 =>
      'Никакие две строки и никакие два столбца не могут совпадать.';

  @override
  String get g50Rule5 => 'Заданные цифры затенены, их нельзя менять.';

  @override
  String get g50Tip1 =>
      'Пара вроде 0 0 требует 1 с обеих сторон — ищите такие ходы в первую очередь.';

  @override
  String get g50Tip2 =>
      'Пропуск между двумя одинаковыми цифрами, 1 _ 1, заполняется другой цифрой.';

  @override
  String get g50Tip3 =>
      'Если в строке уже все единицы, остальные клетки — нули.';

  @override
  String get g50AllRules => 'Все правила соблюдены.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клетки нарушают правило.',
      many: '$count клеток нарушают правило.',
      few: '$count клетки нарушают правило.',
      one: '$count клетка нарушает правило.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'Сетка заполнена, но что-то не так.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось заполнить $count клетки.',
      many: 'Осталось заполнить $count клеток.',
      few: 'Осталось заполнить $count клетки.',
      one: 'Осталось заполнить $count клетку.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'Скрыть ошибки';

  @override
  String get commonShowMistakes => 'Показать ошибки';

  @override
  String get commonClearEntries => 'Стереть мои цифры';

  @override
  String get commonRevealCell => 'Открыть клетку';

  @override
  String get commonBreaksRule => 'нарушает правило';

  @override
  String get g51Objective =>
      'Выясните, какому дому принадлежит каждое значение каждой категории, — и ответьте на вопрос.';

  @override
  String get g51Rule1 =>
      'Дома стоят в ряд и пронумерованы слева направо, начиная с 1.';

  @override
  String get g51Rule2 =>
      '«Классика» — знаменитая загадка о пяти домах. «Легко», «Средне» и «Сложно» каждый раз создают новую загадку на 3, 4 или 5 домов.';

  @override
  String get g51Rule3 =>
      'Каждое значение встречается ровно в одном доме, поэтому в строке таблицы значения не повторяются.';

  @override
  String get g51Rule4 =>
      'Нажимайте на клетку, чтобы перебирать значения этой категории.';

  @override
  String get g51Rule5 =>
      'Подсказок достаточно, чтобы определить одно-единственное расположение.';

  @override
  String get g51Tip1 =>
      '«Норвежец живёт в первом доме» и «в среднем доме пьют молоко» сразу задают по клетке — начните с них.';

  @override
  String get g51Tip2 =>
      '«Рядом» — с любой стороны, а «сразу слева» — только слева.';

  @override
  String get g51Tip3 =>
      'Список подсказок всегда под рукой и выделяет те, которым ваша таблица сейчас противоречит.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Нарушено $count подсказки.',
      many: 'Нарушено $count подсказок.',
      few: 'Нарушены $count подсказки.',
      one: 'Нарушена $count подсказка.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => 'Одно значение стоит в строке дважды.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось вычислить $count клетки.',
      many: 'Осталось вычислить $count клеток.',
      few: 'Осталось вычислить $count клетки.',
      one: 'Осталось вычислить $count клетку.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'Загадка';

  @override
  String get g51ClassicOption => 'Классика (5 домов)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level (домов: $houses, каждый раз новая)';
  }

  @override
  String get g51ClearGrid => 'Очистить таблицу';

  @override
  String get g51StopChecking => 'Не проверять';

  @override
  String get g51CheckWork => 'Проверить мою таблицу';

  @override
  String get g51StartOver => 'Начать заново';

  @override
  String get g51NewRiddle => 'Новая загадка';

  @override
  String get g51ClassicLine => 'Классическая загадка · 5 домов';

  @override
  String g51SizeLine(Object level, Object houses) {
    return 'Загадка: $level · домов: $houses';
  }

  @override
  String get g51Grid => 'Таблица';

  @override
  String get g51Clues => 'Подсказки';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'Подсказка $number. $clue';
  }

  @override
  String get g51Contradicts => 'Ваша таблица ей противоречит.';

  @override
  String g51House(Object number) {
    return 'Дом $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, дом $house';
  }

  @override
  String get g51UsedTwice => 'повторяется';

  @override
  String get g51Wrong => 'неверно';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return '$who живёт в доме $house.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$a — это $b.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return '$a и $b — соседи, причём $a живёт слева.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return '$a и $b живут в соседних домах.';
  }

  @override
  String g51Question(Object who) {
    return 'Кто $who?';
  }

  @override
  String get g51ClassicQuestion => 'Кто держит рыбку?';

  @override
  String get g51Classic1 => 'Британец живёт в красном доме.';

  @override
  String get g51Classic2 => 'Швед держит собак.';

  @override
  String get g51Classic3 => 'Датчанин пьёт чай.';

  @override
  String get g51Classic4 => 'Зелёный дом стоит сразу слева от белого.';

  @override
  String get g51Classic5 => 'Хозяин зелёного дома пьёт кофе.';

  @override
  String get g51Classic6 => 'Тот, кто курит Marlboro, держит птиц.';

  @override
  String get g51Classic7 => 'Хозяин жёлтого дома курит Dunhill.';

  @override
  String get g51Classic8 => 'Жилец среднего дома пьёт молоко.';

  @override
  String get g51Classic9 => 'Норвежец живёт в первом доме.';

  @override
  String get g51Classic10 => 'Курильщик Blend живёт рядом с хозяином кошек.';

  @override
  String get g51Classic11 =>
      'Хозяин лошадей живёт рядом с курильщиком Dunhill.';

  @override
  String get g51Classic12 => 'Курильщик BlueMaster пьёт пиво.';

  @override
  String get g51Classic13 => 'Немец курит Prince.';

  @override
  String get g51Classic14 => 'Норвежец живёт рядом с синим домом.';

  @override
  String get g51Classic15 => 'Сосед курильщика Blend пьёт воду.';

  @override
  String get g51CatNationality => 'Национальность';

  @override
  String get g51CatColour => 'Цвет';

  @override
  String get g51CatPet => 'Питомец';

  @override
  String get g51CatDrink => 'Напиток';

  @override
  String get g51CatHobby => 'Хобби';

  @override
  String get g51CatSmoke => 'Сигареты';

  @override
  String get g51VBrit => 'Британец';

  @override
  String get g51VSwede => 'Швед';

  @override
  String get g51VDane => 'Датчанин';

  @override
  String get g51VNorwegian => 'Норвежец';

  @override
  String get g51VGerman => 'Немец';

  @override
  String get g51VItalian => 'Итальянец';

  @override
  String get g51VRed => 'Красный';

  @override
  String get g51VGreen => 'Зелёный';

  @override
  String get g51VWhite => 'Белый';

  @override
  String get g51VYellow => 'Жёлтый';

  @override
  String get g51VBlue => 'Синий';

  @override
  String get g51VOrange => 'Оранжевый';

  @override
  String get g51VDog => 'Собака';

  @override
  String get g51VCat => 'Кошка';

  @override
  String get g51VBird => 'Птица';

  @override
  String get g51VHorse => 'Лошадь';

  @override
  String get g51VFish => 'Рыбка';

  @override
  String get g51VRabbit => 'Кролик';

  @override
  String get g51VTea => 'Чай';

  @override
  String get g51VCoffee => 'Кофе';

  @override
  String get g51VMilk => 'Молоко';

  @override
  String get g51VJuice => 'Сок';

  @override
  String get g51VWater => 'Вода';

  @override
  String get g51VCocoa => 'Какао';

  @override
  String get g51VBeer => 'Пиво';

  @override
  String get g51VChess => 'Шахматы';

  @override
  String get g51VPainting => 'Живопись';

  @override
  String get g51VGardening => 'Садоводство';

  @override
  String get g51VCycling => 'Велоспорт';

  @override
  String get g51VMusic => 'Музыка';

  @override
  String get g51VReading => 'Чтение';

  @override
  String get g51PBrit => 'британец';

  @override
  String get g51PSwede => 'швед';

  @override
  String get g51PDane => 'датчанин';

  @override
  String get g51PNorwegian => 'норвежец';

  @override
  String get g51PGerman => 'немец';

  @override
  String get g51PItalian => 'итальянец';

  @override
  String get g51PRed => 'жилец красного дома';

  @override
  String get g51PGreen => 'жилец зелёного дома';

  @override
  String get g51PWhite => 'жилец белого дома';

  @override
  String get g51PYellow => 'жилец жёлтого дома';

  @override
  String get g51PBlue => 'жилец синего дома';

  @override
  String get g51POrange => 'жилец оранжевого дома';

  @override
  String get g51PDog => 'хозяин собаки';

  @override
  String get g51PCat => 'хозяин кошки';

  @override
  String get g51PBird => 'хозяин птицы';

  @override
  String get g51PHorse => 'хозяин лошади';

  @override
  String get g51PFish => 'хозяин рыбки';

  @override
  String get g51PRabbit => 'хозяин кролика';

  @override
  String get g51PTea => 'любитель чая';

  @override
  String get g51PCoffee => 'любитель кофе';

  @override
  String get g51PMilk => 'любитель молока';

  @override
  String get g51PJuice => 'любитель сока';

  @override
  String get g51PWater => 'любитель воды';

  @override
  String get g51PCocoa => 'любитель какао';

  @override
  String get g51PChess => 'шахматист';

  @override
  String get g51PPainting => 'художник';

  @override
  String get g51PGardening => 'садовод';

  @override
  String get g51PCycling => 'велосипедист';

  @override
  String get g51PMusic => 'музыкант';

  @override
  String get g51PReading => 'любитель чтения';

  @override
  String get commonClearCell => 'Очистить клетку';

  @override
  String get commonPickCellFirst => 'сначала выберите клетку';

  @override
  String get commonRepeated => 'повтор';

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
      'Поставьте по две звезды в каждую строку, каждый столбец и каждую обведённую область.';

  @override
  String get g52Rule1 =>
      'Нажмите на клетку один раз — звезда, второй — клетка исключена, третий — очистить.';

  @override
  String get g52Rule2 =>
      'Звёзды не могут касаться друг друга — даже по диагонали.';

  @override
  String get g52Rule3 =>
      'В каждой строке, столбце и области ровно две звезды, не больше.';

  @override
  String get g52Rule4 => 'Точки — лишь ваши пометки; на правила они не влияют.';

  @override
  String get g52Tip1 =>
      'Область, умещающаяся в две строки, займёт обе, поэтому все остальные клетки этих строк исключены.';

  @override
  String get g52Tip2 =>
      'Когда в строке уже две звезды, исключите остальные клетки — обычно это решает соседнюю область.';

  @override
  String get g52Tip3 =>
      'Звезда исключает все восемь клеток вокруг себя — это самый сильный ход мысли на поле.';

  @override
  String get g52AllStars => 'В каждой строке, столбце и области по две звезды.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count звезды нарушают правило.',
      many: '$count звёзд нарушают правило.',
      few: '$count звезды нарушают правило.',
      one: '$count звезда нарушает правило.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong => 'Все звёзды расставлены, но что-то не так.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось поставить $count звезды.',
      many: 'Осталось поставить $count звёзд.',
      few: 'Осталось поставить $count звезды.',
      one: 'Осталось поставить $count звезду.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'Стереть мои пометки';

  @override
  String get g52Stars => 'Звёзды';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, $count звезды',
      many: '$size×$size, $count звёзд',
      few: '$size×$size, $count звезды',
      one: '$size×$size, $count звезда',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'Открыть звезду';

  @override
  String g52Region(Object region) {
    return 'область $region';
  }

  @override
  String get g52Star => 'звезда';

  @override
  String get g52RuledOut => 'исключена';

  @override
  String get g53Objective =>
      'Заполните термометры так, чтобы число у каждой строки и столбца совпадало с количеством клеток с ртутью.';

  @override
  String get g53Rule1 =>
      'Ртуть поднимается от круглой колбы и не оставляет пропусков.';

  @override
  String get g53Rule2 =>
      'Нажмите на клетку, чтобы заполнить до неё; нажмите ещё раз, чтобы слить ниже неё.';

  @override
  String get g53Rule3 =>
      'Термометр может быть пустым, полным или заполненным частично.';

  @override
  String get g53Rule4 =>
      'Каждая клетка поля принадлежит ровно одному термометру.';

  @override
  String get g53Tip1 =>
      'Строка с числом, равным её ширине, заполнена целиком — это задаёт низ каждого пересекающего её термометра.';

  @override
  String get g53Tip2 =>
      'Ноль опустошает все колбы в этой линии, а если колба не может наполниться, то и выше неё ничего не будет.';

  @override
  String get g53Tip3 =>
      'Идите от колб: ртуть должна дойти до клетки, прежде чем заполнится что-то дальше.';

  @override
  String get g53AllMatch => 'Все строки и столбцы совпадают.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'В $count линии слишком много ртути.',
      many: 'В $count линиях слишком много ртути.',
      few: 'В $count линиях слишком много ртути.',
      one: 'В $count линии слишком много ртути.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count линии пока не совпадают.',
      many: '$count линий пока не совпадают.',
      few: '$count линии пока не совпадают.',
      one: '$count линия пока не совпадает.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'Слить все термометры';

  @override
  String get g53LinesLeft => 'Осталось линий';

  @override
  String get g53FillOne => 'Заполнить один термометр';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'Столбец $column: нужно $needed, есть $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'Строка $row: нужно $needed, есть $has';
  }

  @override
  String g53Thermometer(Object number) {
    return 'термометр $number';
  }

  @override
  String get g53Bulb => 'колба';

  @override
  String get g53Tip => 'верх';

  @override
  String get g53Middle => 'середина';

  @override
  String get g53Filled => 'заполнено';

  @override
  String get g54Rule2 =>
      'Три одинаковые цифры не могут стоять подряд ни по горизонтали, ни по вертикали.';

  @override
  String get g54Rule5 => 'Затенённые цифры заданы и не меняются.';

  @override
  String get g54Tip1 =>
      'Пара вроде 1 1 требует 0 с обеих сторон — ищите такие в первую очередь.';

  @override
  String get g54Tip2 =>
      'Промежуток между одинаковыми цифрами, 0 _ 0, получает другую цифру.';

  @override
  String get g54Tip3 =>
      'Ежедневная головоломка у всех одна, и решённая остаётся решённой до завтра.';

  @override
  String get g54DailyDone =>
      'Сегодняшняя головоломка решена. Завтра будет новая.';

  @override
  String get g54Today => 'Сегодня';

  @override
  String get g54Daily => 'Ежедневная';

  @override
  String get g54Practice => 'Тренировка';

  @override
  String g54DailyNumber(Object day) {
    return 'Ежедневная № $day';
  }

  @override
  String get g55Objective =>
      'Заполните поле высотами домов так, чтобы каждое число у края совпадало с количеством домов, видимых с этой стороны.';

  @override
  String get g55Rule1 =>
      'В каждой строке и столбце каждая высота от 1 до размера поля встречается один раз.';

  @override
  String get g55Rule2 => 'Дом виден, если перед ним нет более высокого.';

  @override
  String get g55Rule3 =>
      'Нажмите на клетку, затем на высоту. Повторное нажатие той же высоты стирает её.';

  @override
  String get g55Rule4 =>
      'Числа снаружи считают дома, видимые при взгляде внутрь поля.';

  @override
  String get g55Tip1 =>
      'Число 1 означает, что самый высокий дом стоит у самого края.';

  @override
  String get g55Tip2 =>
      'Число, равное размеру поля, значит, что линия растёт по порядку: 1, 2, 3 и так далее.';

  @override
  String get g55Tip3 =>
      'Число 2 на поле 4×4 исключает самый высокий дом из двух клеток, ближайших к этому краю.';

  @override
  String get g55AllClues => 'Все подсказки совпадают.';

  @override
  String get g55HeightRepeated => 'Высота повторяется в строке или столбце.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count линии не совпадают с подсказками.',
      many: '$count линий не совпадают с подсказками.',
      few: '$count линии не совпадают с подсказками.',
      one: '$count линия не совпадает с подсказкой.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'Выберите высоту для этой клетки.';

  @override
  String g55HeightButton(Object height) {
    return 'Высота $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'высота $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'Подсказка сверху $number: видно $clue, сейчас $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'Подсказка снизу $number: видно $clue, сейчас $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'Подсказка слева $number: видно $clue, сейчас $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'Подсказка справа $number: видно $clue, сейчас $visible';
  }

  @override
  String get g55NoMatch => 'не совпадает';

  @override
  String get g56Objective =>
      'Заполните поле так, чтобы в каждой строке и столбце каждое значение было один раз и выполнялся каждый знак неравенства между клетками.';

  @override
  String get g56Rule1 =>
      'В строке или столбце поля N×N каждое значение от 1 до N встречается один раз.';

  @override
  String get g56Rule2 => 'Знаки между клетками указывают на меньшее значение.';

  @override
  String get g56Rule3 =>
      'Нажмите на клетку, затем на значение. Повторное нажатие того же значения стирает его.';

  @override
  String get g56Rule4 =>
      'Задано лишь несколько клеток — основную работу делают знаки.';

  @override
  String get g56Tip1 =>
      'Цепочка знаков в одну сторону задаёт весь ряд: на поле 5×5 a < b < c < d < e может быть только 1 2 3 4 5.';

  @override
  String get g56Tip2 =>
      'Клетка с большей стороны знака не может быть 1, а с меньшей — N.';

  @override
  String get g56Tip3 =>
      'Каждый знак нужен — если один можно не учитывать, где-то ошибка.';

  @override
  String get g56AllSigns => 'Все знаки выполнены.';

  @override
  String get g56ValueRepeated => 'Значение повторяется в строке или столбце.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Нарушено $count знака.',
      many: 'Нарушено $count знаков.',
      few: 'Нарушены $count знака.',
      one: 'Нарушен $count знак.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'Выберите значение для этой клетки.';

  @override
  String g56ValueButton(Object value) {
    return 'Значение $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'значение $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'Знак между строкой $row1 столбцом $col1 и строкой $row2 столбцом $col2: первая меньше';
  }

  @override
  String get g56Contradicted => 'нарушен';

  @override
  String get g57Objective =>
      'Заполните поле числами начиная с 1 так, чтобы каждое число касалось следующего.';

  @override
  String get g57Rule1 =>
      'Касание считается и по диагонали, так что у числа до восьми соседей.';

  @override
  String get g57Rule2 =>
      'Каждая клетка используется ровно один раз, и каждое число встречается один раз.';

  @override
  String get g57Rule3 =>
      'Нажмите на клетку, затем на число. Повторное нажатие того же числа стирает его.';

  @override
  String get g57Rule4 => 'Первое и последнее числа всегда заданы.';

  @override
  String get g57Tip1 =>
      'Идите от заданного числа: следующее может стоять только среди его соседей.';

  @override
  String get g57Tip2 =>
      'Если два заданных числа близки, посчитайте клетки между ними: разрыв нужно заполнить точно.';

  @override
  String get g57Tip3 =>
      'У угловой клетки всего три соседа, поэтому цепочка обычно проходит прямо через неё.';

  @override
  String get g57ChainDone => 'Цепочка проходит от начала до конца.';

  @override
  String get g57NumberTwice => 'Число использовано больше одного раза.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count числа не касаются следующего.',
      many: '$count чисел не касаются следующего.',
      few: '$count числа не касаются следующего.',
      one: '$count число не касается следующего.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'Выберите число для этой клетки.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count клетки — следующее число $next.',
      many: 'Осталось $count клеток — следующее число $next.',
      few: 'Осталось $count клетки — следующее число $next.',
      one: 'Осталась $count клетка — следующее число $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'уже стоит';

  @override
  String get g57NextNeeded => 'нужно следующим';

  @override
  String get g57NotTouchingNext => 'не касается следующего';

  @override
  String get g58Objective =>
      'Заполните поле числами начиная с 1 так, чтобы каждое число стояло рядом со следующим.';

  @override
  String get g58Rule1 =>
      '«Рядом» — только по горизонтали или вертикали, диагонали не считаются.';

  @override
  String get g58Tip1 =>
      'При четырёх направлениях у угловой клетки два соседа — цепочка обязана там повернуть.';

  @override
  String get g58Tip2 =>
      'Между двумя заданными числами с разницей в два ровно одна клетка, и она касается обоих.';

  @override
  String get g58Tip3 =>
      'Это Хидато без диагоналей, поэтому каждый шаг гораздо более вынужденный.';

  @override
  String get g59Objective =>
      'Заполните поле так, чтобы в каждой строке и столбце каждая цифра была один раз, а каждая клетка-группа давала свой результат.';

  @override
  String get g59Rule1 =>
      'Нажмите на клетку, затем на цифру, чтобы поставить её.';

  @override
  String get g59Rule2 =>
      'Клетка-группа обведена жирной линией; её подпись начинается со знака операции, например +12 или ×24.';

  @override
  String get g59Rule3 => 'Вычитание и деление работают в любом порядке.';

  @override
  String get g59Rule4 =>
      'Группа с одним числом без знака просто содержит эту цифру.';

  @override
  String get g59Tip1 =>
      'Для группы из двух клеток с большим произведением обычно подходит только одна пара.';

  @override
  String get g59Tip2 =>
      'Начните там, где группа пересекает почти заполненную строку: группа сужает выбор цифры, а строка исключает остальное.';

  @override
  String get g59Tip3 =>
      'Калькудоку — та же головоломка, что «Арифметические клетки», только знак операции стоит впереди.';

  @override
  String get g60Objective =>
      'Заполните каждую область числами от 1 до её размера так, чтобы соседние клетки не содержали одинаковых чисел.';

  @override
  String get g60Rule1 =>
      'Область из трёх клеток содержит 1, 2 и 3 — каждое ровно один раз.';

  @override
  String get g60Rule2 =>
      'Касание считается и по диагонали, так что у числа до восьми соседей, где оно не может повторяться.';

  @override
  String get g60Rule4 => 'Заданные числа напечатаны жирным и не меняются.';

  @override
  String get g60Tip1 =>
      'Начните с самых маленьких областей. У области из двух клеток всего два варианта.';

  @override
  String get g60Tip2 =>
      'Единица исключает 1 во всех восьми клетках вокруг, что часто сразу решает соседнюю область.';

  @override
  String get g60Tip3 =>
      'Если большая область огибает маленькую, обычно первой решается маленькая.';

  @override
  String get g60AllRegions => 'Все области заполнены верно.';

  @override
  String get g60RepeatedInRegion => 'Число повторяется внутри области.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пары соседних клеток с одинаковыми числами.',
      many: '$count пар соседних клеток с одинаковыми числами.',
      few: '$count пары соседних клеток с одинаковыми числами.',
      one: '$count пара соседних клеток с одинаковым числом.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'В этой области числа от 1 до $highest — выберите одно.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count клетки.',
      many: 'Осталось $count клеток.',
      few: 'Осталось $count клетки.',
      one: 'Осталась $count клетка.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'слишком большое для этой области';

  @override
  String g60Region(Object region, Object size) {
    return 'область $region, клеток: $size';
  }

  @override
  String get g61Objective =>
      'Разделите всё поле на области, по одной вокруг каждой точки, чтобы каждая область не менялась при повороте на пол-оборота вокруг своей точки.';

  @override
  String get g61Rule1 =>
      'Каждая клетка принадлежит ровно одной области, и в каждой области ровно одна точка.';

  @override
  String get g61Rule2 =>
      'Область не должна меняться при повороте на 180° вокруг своей точки.';

  @override
  String get g61Rule3 =>
      'Область должна быть связной — клетки, касающиеся только углом, не соединены.';

  @override
  String get g61Rule4 =>
      'Нажмите на клетку, чтобы отдать её ближайшей галактике, которая может её взять. Нажимайте ещё, чтобы перебрать другие, а долгое нажатие очищает клетку.';

  @override
  String get g61Tip1 =>
      'Каждое нажатие занимает клетку и её отражение сразу, так что вы всегда ставите симметричную пару.';

  @override
  String get g61Tip2 =>
      'Начинайте с углов и краёв. Клетка у края может принадлежать только точке у того же края, так что выбор часто единственный.';

  @override
  String get g61Tip3 =>
      'Точка в центре клетки может владеть только этой клеткой; точка на стороне или в углу всегда владеет минимум двумя или четырьмя.';

  @override
  String get g61AllWhole => 'Все галактики целы и симметричны.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count галактики не связны.',
      many: '$count галактик не связны.',
      few: '$count галактики не связны.',
      one: '$count галактика не связна.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У $count клетки нет отражения в галактике.',
      many: 'У $count клеток нет отражения в их галактике.',
      few: 'У $count клеток нет отражения в их галактике.',
      one: 'У $count клетки нет отражения в её галактике.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => 'Все клетки заняты — проверьте формы.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count свободной клетки. Заполняется галактика $galaxy.',
      many: 'Осталось $count свободных клеток. Заполняется галактика $galaxy.',
      few: 'Осталось $count свободные клетки. Заполняется галактика $galaxy.',
      one: 'Осталась $count свободная клетка. Заполняется галактика $galaxy.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'Стереть мою разметку';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count галактики',
      many: '$size×$size · $count галактик',
      few: '$size×$size · $count галактики',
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
    return 'недоступна для галактики $number';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count варианта',
      many: '$count вариантов',
      few: '$count варианта',
      one: '$count вариант',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'Окрасьте каждую клетку в светлый или тёмный цвет так, чтобы каждый цвет образовал одну связную область и ни один квадрат 2×2 не был одноцветным.';

  @override
  String get g62Rule1 =>
      'Связность — по сторонам клеток; касание углом не считается.';

  @override
  String get g62Rule2 => 'Каждая клетка в итоге окрашена; пустых не остаётся.';

  @override
  String get g62Rule3 =>
      'Нажимайте на клетку для смены: пусто, светлая, тёмная, пусто.';

  @override
  String get g62Rule4 => 'Заданные клетки отмечены и не меняются.';

  @override
  String get g62Tip1 =>
      'Ищите клетку, где один цвет дал бы квадрат 2×2. Тогда нужен другой цвет.';

  @override
  String get g62Tip2 =>
      'Цвет нельзя отрезать. Если окраска клетки разрежет область надвое, клетка должна быть другого цвета.';

  @override
  String get g62Tip3 =>
      'Углы — хорошее начало: угол и два его соседа часто определяют друг друга.';

  @override
  String get g62AllWhole => 'Обе области цельные, квадратов 2×2 нет.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count квадрата 2×2 одного цвета.',
      many: '$count квадратов 2×2 одного цвета.',
      few: '$count квадрата 2×2 одного цвета.',
      one: '$count квадрат 2×2 одного цвета.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'Светлая область распалась на части.';

  @override
  String get g62DarkSplit => 'Тёмная область распалась на части.';

  @override
  String get g62BothSplit => 'Обе области распались на части.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось окрасить $count клетки.',
      many: 'Осталось окрасить $count клеток.',
      few: 'Осталось окрасить $count клетки.',
      one: 'Осталось окрасить $count клетку.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'Стереть мои цвета';

  @override
  String get g62Light => 'светлая';

  @override
  String get g62Dark => 'тёмная';

  @override
  String get g62InBlock => 'в одноцветном квадрате 2×2';

  @override
  String get g63Objective =>
      'Полный набор костей домино выложен лицом вверх, но линии между ними стёрты. Объединяйте соседние клетки в пары, чтобы найти каждую кость.';

  @override
  String get g63Rule1 => 'Каждая кость занимает две клетки с общей стороной.';

  @override
  String get g63Rule2 =>
      'Каждая кость набора встречается ровно один раз, поэтому две пары не могут совпадать.';

  @override
  String get g63Rule3 => 'Каждая клетка принадлежит ровно одной кости.';

  @override
  String get g63Rule4 =>
      'Нажмите клетку, а затем соседнюю, чтобы соединить их; дважды нажмите на клетку в паре, чтобы разъединить.';

  @override
  String get g63Tip1 =>
      'Начните с пары чисел, которая встречается на поле лишь раз, — у этой кости только одно место.';

  @override
  String get g63Tip2 =>
      'Список ниже показывает, какие кости ещё не найдены. Присмотритесь к числу, которое встречается редко.';

  @override
  String get g63Tip3 =>
      'У угловой клетки всего два соседа, поэтому она часто решается рано.';

  @override
  String get g63AllFound => 'Все кости найдены.';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'Вы использовали $dominoes больше одного раза.';
  }

  @override
  String get g63TapNeighbour => 'Теперь нажмите на соседнюю клетку.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось найти $count кости.',
      many: 'Осталось найти $count костей.',
      few: 'Осталось найти $count кости.',
      one: 'Осталось найти $count кость.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'Стереть мои пары';

  @override
  String g63Set(Object range) {
    return 'Набор $range';
  }

  @override
  String get g63RevealDomino => 'Открыть кость';

  @override
  String g63Domino(Object low, Object high) {
    return 'Кость $low $high';
  }

  @override
  String get g63ToFind => 'ещё не найдена';

  @override
  String get g63Found => 'найдена';

  @override
  String get g63Paired => 'в паре';

  @override
  String get g63Unpaired => 'без пары';

  @override
  String get g63Duplicate => 'повтор кости';

  @override
  String get g64Objective =>
      'Нарисуйте одну замкнутую петлю через кружки. Она идёт между соседними клетками, не пересекает себя и не обязана проходить через все клетки.';

  @override
  String get g64Rule1 =>
      'Белый кружок: петля проходит прямо и должна повернуть хотя бы в одной из соседних клеток по ходу.';

  @override
  String get g64Rule2 =>
      'Чёрный кружок: петля поворачивает в нём и идёт прямо через обе следующие клетки по обе стороны.';

  @override
  String get g64Rule3 =>
      'Нажмите между двумя соседними клетками, чтобы нарисовать или стереть отрезок.';

  @override
  String get g64Rule4 => 'Каждый кружок должен лежать на петле.';

  @override
  String get g64Tip1 =>
      'Чёрный кружок у края может повернуть лишь одним способом — начните с него.';

  @override
  String get g64Tip2 =>
      'Два белых кружка рядом идут прямо, поэтому петля проходит их напрямую и должна повернуть сразу за ними.';

  @override
  String get g64Tip3 =>
      'Чёрному кружку нужно по две свободные клетки с каждой стороны, поэтому он не может стоять вплотную к краю в направлении хода.';

  @override
  String get g64AllDone => 'Одна петля, и все кружки соблюдены.';

  @override
  String get g64TapBetween =>
      'Нажмите между двумя клетками, чтобы нарисовать отрезок.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У $count клетки больше двух отрезков.',
      many: 'У $count клеток больше двух отрезков.',
      few: 'У $count клеток больше двух отрезков.',
      one: 'У $count клетки больше двух отрезков.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count свободного конца — петля должна замкнуться.',
      many: '$count свободных концов — петля должна замкнуться.',
      few: '$count свободных конца — петля должна замкнуться.',
      one: '$count свободный конец — петля должна замкнуться.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не выполнено $count кружка.',
      many: 'Не выполнено $count кружков.',
      few: 'Не выполнены $count кружка.',
      one: 'Не выполнен $count кружок.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Нарисовано $count отрезка.',
      many: 'Нарисовано $count отрезков.',
      few: 'Нарисовано $count отрезка.',
      one: 'Нарисован $count отрезок.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'Стереть мою петлю';

  @override
  String get g64Circles => 'Кружки';

  @override
  String get g64RevealSegment => 'Открыть отрезок';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'Отрезок между строкой $row1 столбцом $col1 и строкой $row2 столбцом $col2';
  }

  @override
  String get g64Drawn => 'нарисован';

  @override
  String get g65Objective =>
      'Закрасьте клетки так, чтобы каждый пронумерованный угол касался ровно стольких закрашенных клеток, а все незакрашенные оставались связаны.';

  @override
  String get g65Rule1 =>
      'Число стоит в углу, а не в клетке, и считает клетки вокруг этого угла: четыре внутри поля, две у края, одну в углу поля.';

  @override
  String get g65Rule2 =>
      'Незакрашенные клетки образуют ручей, и он должен быть цельным: клетки связаны сторонами, а не только углами.';

  @override
  String get g65Rule3 =>
      'Нажимайте на клетку для смены: пусто, закрашена, свободна, пусто.';

  @override
  String get g65Rule4 =>
      'Отметка «свободна» — пометка для себя, и ручей проверяется по ним.';

  @override
  String get g65Tip1 => '0 сразу определяет все клетки вокруг, и 4 тоже.';

  @override
  String get g65Tip2 =>
      'Угол поля касается одной клетки, поэтому его число сразу даёт ответ для неё.';

  @override
  String get g65Tip3 =>
      'Следите за закрашенной диагональю: клетки, касающиеся лишь углом, не соединяют ручей, так что диагональ режет его надвое.';

  @override
  String get g65AllDone => 'Все углы совпадают, и ручей цельный.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count угла уже не выполнить.',
      many: '$count углов уже не выполнить.',
      few: '$count угла уже не выполнить.',
      one: '$count угол уже не выполнить.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'Ручей распался на части.';

  @override
  String get g65AllDecided => 'Все клетки определены — проверьте углы.';

  @override
  String get g65ClearShading => 'Стереть мою закраску';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'Угол $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => 'не выполнить';

  @override
  String get g65Clear => 'свободна';

  @override
  String get g65BesideBroken => 'рядом с невыполнимым углом';

  @override
  String get commonTurn => 'Повернуть';

  @override
  String get commonFlip => 'Отразить';

  @override
  String get commonPickPieceFirst => 'Сначала выберите фигуру.';

  @override
  String get commonPieceNoFit => 'Эта фигура туда не помещается.';

  @override
  String commonPiece(Object name) {
    return 'Фигура $name';
  }

  @override
  String get commonInTray => 'в лотке';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'на поле, строка $row, столбец $col';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'поворот $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return 'Поставлено фигур: $placed из $total.';
  }

  @override
  String get g66Objective =>
      'Закрасьте вокруг каждого числа прямоугольник такой площади, как говорит число, оставив незакрашенную воду цельной.';

  @override
  String get g66Rule1 =>
      'Каждый закрашенный блок — прямоугольник ровно с одним числом, и его площадь равна этому числу.';

  @override
  String get g66Rule2 =>
      'Два закрашенных прямоугольника никогда не касаются, даже углом.';

  @override
  String get g66Rule3 =>
      'Все незакрашенные клетки должны быть связаны сторонами.';

  @override
  String get g66Rule4 =>
      'Ни один квадрат 2×2 не может быть полностью незакрашенным.';

  @override
  String get g66Rule5 =>
      'Нажимайте на клетку для смены: пусто, вода, закрашена, пусто.';

  @override
  String get g66Tip1 =>
      '1 — это прямоугольник сам по себе, поэтому все клетки вокруг — вода.';

  @override
  String get g66Tip2 =>
      'Главную работу делает правило 2×2: любой квадрат 2×2 из воды значит, что в него должен зайти прямоугольник.';

  @override
  String get g66Tip3 =>
      'У числа у края меньше вариантов формы: 6 в одной клетке от края может быть только 2×3.';

  @override
  String get g66AllDone => 'Все прямоугольники на месте, и вода цельная.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count квадрата 2×2 целиком из воды.',
      many: '$count квадратов 2×2 целиком из воды.',
      few: '$count квадрата 2×2 целиком из воды.',
      one: '$count квадрат 2×2 целиком из воды.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'Закрашенный блок — не прямоугольник.';

  @override
  String get g66WrongNumber => 'Закрашенный блок не совпадает со своим числом.';

  @override
  String get g66CornerTouch => 'Два закрашенных блока касаются углом.';

  @override
  String get g66WaterSplit => 'Вода распалась на части.';

  @override
  String get g66AllDecided =>
      'Все клетки определены — проверьте прямоугольники.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось решить $count клетки.',
      many: 'Осталось решить $count клеток.',
      few: 'Осталось решить $count клетки.',
      one: 'Осталось решить $count клетку.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'вода';

  @override
  String get g67Objective =>
      'Ставьте чёрные треугольники в белые клетки так, чтобы каждая оставшаяся белая область была прямоугольником — прямым или повёрнутым на 45°.';

  @override
  String get g67Rule1 =>
      'Треугольник занимает пол-клетки, разрезанной по диагонали. Не больше одного на клетку.';

  @override
  String get g67Rule2 =>
      'Число на чёрной стене считает треугольники в клетках прямо рядом с ней.';

  @override
  String get g67Rule3 =>
      'Нажмите у угла клетки, чтобы поставить треугольник в этот угол; нажмите тот же угол ещё раз, чтобы убрать.';

  @override
  String get g67Rule4 =>
      'Нажмите в центр клетки, чтобы поставить точку — пометку, что треугольника там нет.';

  @override
  String get g67Tip1 =>
      '0 значит, что все клетки рядом остаются полностью белыми.';

  @override
  String get g67Tip2 =>
      'Повёрнутые прямоугольники обрамлены треугольниками по всему краю — четыре дают самый маленький ромб.';

  @override
  String get g67Tip3 =>
      'Белый угол не бывает острым: если область заканчивается клином в 45°, рядом ошибка.';

  @override
  String get g67AllDone => 'Каждая белая область — прямоугольник.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count числа уже не выполнить.',
      many: '$count чисел уже не выполнить.',
      few: '$count числа уже не выполнить.',
      one: '$count число уже не выполнить.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle =>
      'Белая область уже не может стать прямоугольником.';

  @override
  String get g67TapCorner =>
      'Нажмите угол клетки, чтобы поставить треугольник.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Поставлено $count треугольника.',
      many: 'Поставлено $count треугольников.',
      few: 'Поставлено $count треугольника.',
      one: 'Поставлен $count треугольник.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'Стереть мои треугольники';

  @override
  String get g67Triangles => 'Треугольники';

  @override
  String g67WallNumbered(Object number) {
    return 'стена с числом $number';
  }

  @override
  String get g67CannotMeet => 'не выполнить';

  @override
  String get commonSatisfied => 'выполнено';

  @override
  String get g67TriNE => 'треугольник в северо-восточном углу';

  @override
  String get g67TriSE => 'треугольник в юго-восточном углу';

  @override
  String get g67TriSW => 'треугольник в юго-западном углу';

  @override
  String get g67TriNW => 'треугольник в северо-западном углу';

  @override
  String get g67Dotted => 'с точкой';

  @override
  String get g67BreaksRectangle => 'нарушает прямоугольник';

  @override
  String get g68Objective =>
      'Ставьте фигуры на поле и очищайте линии как можно дольше.';

  @override
  String get g68Rule1 =>
      'Перетащите фигуру из лотка на поле. Или нажмите на фигуру, а затем туда, где должна быть её середина.';

  @override
  String get g68Rule2 =>
      'Полностью заполненная строка или столбец сразу очищается.';

  @override
  String get g68Rule3 =>
      'Фигуры нельзя поворачивать. Когда все три поставлены, приходят три новые.';

  @override
  String get g68Rule4 =>
      'Игра заканчивается, когда ни одна из оставшихся фигур не помещается.';

  @override
  String get g68Rule5 =>
      'Каждая поставленная клетка даёт 1 очко. Линия — 10, а несколько сразу — больше: 30 за две, 60 за три.';

  @override
  String get g68Tip1 =>
      'Оставляйте место для большого квадрата 3×3 и прямой пятёрки — им нужно больше всего места.';

  @override
  String get g68Tip2 =>
      'Одновременная очистка строки и столбца считается как две линии.';

  @override
  String get g68NoRoom => 'Ни одной фигуре больше нет места.';

  @override
  String get g68TapMiddle => 'Нажмите туда, где будет середина фигуры.';

  @override
  String get g68DragHint =>
      'Перетащите фигуру на поле или нажмите на неё, а потом на клетку.';

  @override
  String get g68Lines => 'Линии';

  @override
  String get g68NoRoomBanner => 'Места нет';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Итог: $score · $count линии',
      many: 'Итог: $score · $count линий',
      few: 'Итог: $score · $count линии',
      one: 'Итог: $score · $count линия',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'занята';

  @override
  String g68PieceOf(Object number) {
    return 'Фигура $number из 3';
  }

  @override
  String get g68Placed => 'поставлена';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клетки',
      many: '$count клеток',
      few: '$count клетки',
      one: '$count клетка',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return '$width в ширину, $height в высоту';
  }

  @override
  String get g68FitsNowhere => 'никуда не помещается';

  @override
  String get g69Objective =>
      'Заполните тёмный силуэт ровно всеми семью фигурами: два больших треугольника, средний, два маленьких, квадрат и параллелограмм.';

  @override
  String get g69Rule1 =>
      'Перетащите фигуру из лотка на поле или нажмите на неё, а потом на поле.';

  @override
  String get g69Rule2 =>
      'Перетаскивайте фигуру на поле, чтобы сдвинуть её. Нажмите, чтобы выбрать.';

  @override
  String get g69Rule3 =>
      'Кнопками под полем поверните выбранную фигуру на четверть оборота, отразите её или верните в лоток.';

  @override
  String get g69Rule4 =>
      'Фигуры не могут перекрываться или выступать. Засчитывается любое расположение, заполняющее форму.';

  @override
  String get g69Tip1 =>
      'Сначала ставьте два больших треугольника — они определяют большую часть фигуры.';

  @override
  String get g69Tip2 => 'При отражении меняется только параллелограмм.';

  @override
  String get g69Tip3 =>
      'Фигура нарисована повёрнутой на 45° относительно обычной картинки, поэтому классический квадрат стоит на углу.';

  @override
  String get g69Filled => 'Силуэт заполнен.';

  @override
  String get g69Overlap => 'Две фигуры перекрываются.';

  @override
  String get g69Spill => 'Фигура выступает за силуэт.';

  @override
  String get g69DragHint => 'Перетащите фигуру на силуэт.';

  @override
  String get g69BackToTray => 'Вернуть в лоток';

  @override
  String g69Board(Object name, Object covered) {
    return 'Поле, силуэт «$name», закрыто $covered из 32 частей';
  }

  @override
  String get g69PieceLarge => 'большой треугольник';

  @override
  String get g69PieceMedium => 'средний треугольник';

  @override
  String get g69PieceSmall => 'маленький треугольник';

  @override
  String get g69PieceSquare => 'квадрат';

  @override
  String get g69PieceParallelogram => 'параллелограмм';

  @override
  String get g69Square => 'Квадрат';

  @override
  String get g69Rectangle => 'Прямоугольник';

  @override
  String get g69Triangle => 'Треугольник';

  @override
  String get g69Parallelogram => 'Параллелограмм';

  @override
  String get g69Trapezoid => 'Трапеция';

  @override
  String get g69House => 'Дом';

  @override
  String get g69Arrow => 'Стрела';

  @override
  String get g69Hexagon => 'Шестиугольник';

  @override
  String get g69Sailboat => 'Парусник';

  @override
  String get g69Tent => 'Палатка';

  @override
  String get g69Steps => 'Ступени';

  @override
  String get g69Bridge => 'Мост';

  @override
  String get g69LetterT => 'Буква T';

  @override
  String get g69Boot => 'Сапог';

  @override
  String get g69Rocket => 'Ракета';

  @override
  String get g69Hourglass => 'Песочные часы';

  @override
  String get g69Lamp => 'Лампа';

  @override
  String get g69Chevron => 'Шеврон';

  @override
  String get g69Signpost => 'Указатель';

  @override
  String get g69Turtle => 'Черепаха';

  @override
  String get g70Objective =>
      'Уложите все двенадцать пентамино в прямоугольник без пустот и наложений.';

  @override
  String get g70Rule1 =>
      'Выберите фигуру в лотке. Поверните или отразите её кнопками, затем перетащите на поле или нажмите туда, где должна быть её середина.';

  @override
  String get g70Rule2 => 'Нажмите на фигуру на поле, чтобы снова взять её.';

  @override
  String get g70Rule3 =>
      'На каждом поле ровно 60 клеток — двенадцать фигур по пять.';

  @override
  String get g70Rule4 =>
      'Отсчёт времени начинается с первой фигуры. Лучшее время сохраняется для каждого поля.';

  @override
  String get g70Tip1 => 'Сначала заполняйте углы и края; X и U там неудобны.';

  @override
  String get g70Tip2 =>
      'Замкнутую пустоту, размер которой не кратен пяти, заполнить нельзя — подсказка скажет, если ваши фигуры уже не дадут решения.';

  @override
  String get g70Tip3 => 'У 3×20 всего два решения. У 6×10 — 2339.';

  @override
  String get g70NoAnswer =>
      'Все эти фигуры остаться не могут — ни одно решение их не сохраняет.';

  @override
  String get commonHintTimeout =>
      'Подсказку не удалось найти вовремя. Попробуйте ещё раз.';

  @override
  String get g70AllFit => 'Все двенадцать фигур на месте.';

  @override
  String get g70TurnHint =>
      'Поверните или отразите её, затем перетащите или нажмите, куда поставить.';

  @override
  String commonLevelNumber(Object number) {
    return 'Уровень $number';
  }

  @override
  String get commonLevelPrevious => 'Предыдущий уровень';

  @override
  String get commonLevelNext => 'Следующий уровень';

  @override
  String get commonRestartDeal => 'Начать эту раскладку заново';

  @override
  String get commonPar => 'Норма';

  @override
  String commonParIs(Object par) {
    return 'Норма — $par.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'Идеальное решение — норма $par.';
  }

  @override
  String get commonColorTeal => 'Бирюзовый';

  @override
  String get commonColorIndigo => 'Индиго';

  @override
  String get commonColorBrown => 'Коричневый';

  @override
  String get commonColorSilver => 'Серебристый';

  @override
  String get g71Objective =>
      'Переливайте, пока в каждой пробирке не останется один цвет.';

  @override
  String get g71Rule1 =>
      'Нажмите на пробирку, затем туда, куда переливать. Переливается верхний цвет — столько, сколько поместится.';

  @override
  String get g71Rule2 =>
      'Переливать можно на тот же цвет или в пустую пробирку.';

  @override
  String get g71Rule3 => 'Отмена возвращает ход. Каждая раскладка решаема.';

  @override
  String get g71Tip1 => 'Держите одну пробирку пустой как можно дольше.';

  @override
  String get g71Tip2 =>
      'Если застряли, подсказка скажет, решаема ли ещё позиция.';

  @override
  String get g71BallNoFit => 'Этот шарик туда нельзя.';

  @override
  String get g71PourNoFit => 'Туда это не перелить.';

  @override
  String get g71DeadEnd => 'Эта позиция нерешаема — отмените несколько ходов.';

  @override
  String get g71AllSorted => 'Все пробирки рассортированы.';

  @override
  String get g71NoMoves => 'Ходов нет — отмените или начните заново.';

  @override
  String get g71TapBallTarget => 'Теперь нажмите, куда положить верхний шарик.';

  @override
  String get g71TapPourTarget => 'Теперь нажмите, куда переливать.';

  @override
  String get g71TapTube =>
      'Нажмите на пробирку, затем на ту, куда переместить её верхний цвет.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Рассортировано за $count хода',
      many: 'Рассортировано за $count ходов',
      few: 'Рассортировано за $count хода',
      one: 'Рассортировано за $count ход',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return 'Пробирка $number из $count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'снизу вверх: $colours';
  }

  @override
  String get g71Complete => 'готова';

  @override
  String get g72Objective =>
      'Переливайте, пока в каждой пробирке не останется один цвет, уровень за уровнем.';

  @override
  String get g72Rule3 =>
      'Каждый уровень — постоянная головоломка: сначала шесть цветов, к концу двенадцать. Все решаемы.';

  @override
  String get g72Tip1 =>
      'Заполните пробирку одним цветом пораньше — это освободит место для остальных.';

  @override
  String get g72Tip2 => 'Подсказка покажет, решаема ли ещё позиция.';

  @override
  String get g73Objective =>
      'Перекладывайте шарики, пока в каждой пробирке не останется один цвет.';

  @override
  String get g73Rule1 =>
      'Нажмите на пробирку, затем туда, куда пойдёт её верхний шарик. За ход перемещается один шарик.';

  @override
  String get g73Rule2 =>
      'Шарик можно положить на шарик того же цвета или в пустую пробирку.';

  @override
  String get g73Tip1 =>
      'По одному шарику — это больше ходов, чем переливание; продумайте порядок, прежде чем занять запасную пробирку.';

  @override
  String get g74Objective =>
      'Перепрыгивайте фишками, пока не останется одна — в центральной лунке.';

  @override
  String get g74Rule1 =>
      'Нажмите на фишку, затем на пустую лунку через одну — вверх, вниз, влево или вправо. Перепрыгнутая фишка снимается.';

  @override
  String get g74Rule2 =>
      'Игра заканчивается, когда прыжков нет. Одна фишка в центре — идеальный финал; чем меньше фишек осталось, тем лучше.';

  @override
  String get g74Rule3 => 'Отмена возвращает прыжок.';

  @override
  String get g74Tip1 => 'Очистите лучи креста раньше середины.';

  @override
  String get g74Tip2 => 'Фишки, застрявшие в углу луча, уже не достать.';

  @override
  String get g74NoJump => 'Этой фишке некуда прыгнуть.';

  @override
  String get g74BadJump => 'Фишка прыгает через соседнюю в пустую лунку.';

  @override
  String get g74DeadEnd =>
      'Эту позицию не довести до конца — отмените несколько прыжков.';

  @override
  String get g74HintTimeout =>
      'Отсюда подсказку не удалось найти вовремя. Отмените ход и попробуйте снова.';

  @override
  String get g74Solved => 'Осталась одна фишка — в финишной лунке.';

  @override
  String get g74NotOnFinish => 'Осталась одна фишка — но не в финишной лунке.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Прыжков нет. Осталось $count фишки.',
      many: 'Прыжков нет. Осталось $count фишек.',
      few: 'Прыжков нет. Осталось $count фишки.',
      one: 'Прыжков нет. Осталась $count фишка.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole =>
      'Нажмите на подсвеченную лунку, чтобы прыгнуть туда.';

  @override
  String get g74TapPeg => 'Нажмите на фишку, затем на лунку, куда она прыгнет.';

  @override
  String get g74Pegs => 'Фишки';

  @override
  String get g74Jumps => 'Прыжки';

  @override
  String g74LeftCount(Object count) {
    return 'осталось $count';
  }

  @override
  String get g74SolvedBang => 'Решено!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count фишки',
      many: 'Осталось $count фишек',
      few: 'Осталось $count фишки',
      one: 'Осталась $count фишка',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'Последняя фишка стоит в финишной лунке.';

  @override
  String get g74UndoTryAnother => 'Отмените ход, чтобы попробовать иначе.';

  @override
  String get g74NextPattern => 'Следующая фигура';

  @override
  String get g74PatternPrevious => 'Предыдущая фигура';

  @override
  String get g74PatternNext => 'Следующая фигура';

  @override
  String get g74Peg => 'фишка';

  @override
  String get g74FinishHole => 'финишная лунка';

  @override
  String get g74CanLand => 'можно прыгнуть сюда';

  @override
  String get g75Objective =>
      'Сведите каждую фигуру к одной фишке в центре ромба.';

  @override
  String get g75Rule2 =>
      'Каждый уровень начинается с другой фигуры. Последняя фишка должна оказаться в обведённой лунке в центре.';

  @override
  String get g75Rule3 => 'Отмена возвращает прыжок. Каждая фигура решаема.';

  @override
  String get g75Tip1 =>
      'Двигайтесь снаружи внутрь: фишкам вдали от центра труднее всего вернуться.';

  @override
  String get g75Tip2 =>
      'Подсказка также сообщит, если позицию уже не довести до конца.';

  @override
  String get g75Cross => 'Крест';

  @override
  String get g75LowCross => 'Низкий крест';

  @override
  String get g75LongCross => 'Длинный крест';

  @override
  String get g75Plus => 'Плюс';

  @override
  String get g75Tee => 'Тавр';

  @override
  String get g75Arrow => 'Стрела';

  @override
  String get g75Fountain => 'Фонтан';

  @override
  String get g75Ring => 'Кольцо';

  @override
  String get g75Pyramid => 'Пирамида';

  @override
  String get g75Hourglass => 'Песочные часы';

  @override
  String get g75Window => 'Окно';

  @override
  String get g75Diamond => 'Ромб';

  @override
  String get g75Square => 'Квадрат';

  @override
  String get g76Objective =>
      'Раздвиньте другие машины, чтобы красная выехала через выезд справа.';

  @override
  String get g76Rule1 =>
      'Машины двигаются только вперёд и назад по своему ряду.';

  @override
  String get g76Rule2 =>
      'Перетащите машину или нажмите на неё, а затем на клетку в её ряду.';

  @override
  String get g76Rule3 =>
      'Ход — это один сдвиг на любое расстояние. Норма — наименьшее число ходов для уровня.';

  @override
  String get g76Tip1 =>
      'Думайте с конца: что должно сдвинуться, прежде чем сможет уехать машина, загораживающая красную?';

  @override
  String get g76Tip2 => 'Подсказка всегда даёт первый ход кратчайшего решения.';

  @override
  String get g76CarBlocked =>
      'Этой машине мешают спереди. Сдайте назад или освободите путь.';

  @override
  String get g76BlockNoSlide => 'Этот блок туда не сдвинуть.';

  @override
  String get g76WayOut => 'Путь свободен!';

  @override
  String get g76LotEmpty => 'Стоянка пуста!';

  @override
  String get g76DragCar =>
      'Перетащите машину по её ряду или нажмите на неё, а затем на клетку.';

  @override
  String get g76DragBlock =>
      'Перетащите блок по его ряду или нажмите на него, а затем на клетку.';

  @override
  String get g76TapLane => 'Нажмите клетку в его ряду, чтобы сдвинуть туда.';

  @override
  String g76TapCar(Object count) {
    return 'Нажмите на машину, чтобы она поехала вперёд, или перетащите её. Осталось: $count.';
  }

  @override
  String get g76FacingRight => 'смотрит вправо';

  @override
  String get g76FacingLeft => 'смотрит влево';

  @override
  String get g76FacingDown => 'смотрит вниз';

  @override
  String get g76FacingUp => 'смотрит вверх';

  @override
  String get g76LyingAcross => 'лежит поперёк';

  @override
  String get g76StandingUp => 'стоит вертикально';

  @override
  String g76Target(Object letter) {
    return 'Цель $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'Машина $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'от строки $row1 столбца $col1 до строки $row2 столбца $col2';
  }

  @override
  String get g77Objective =>
      'Двигайте деревянные блоки, пока красный не сможет выскользнуть через проём справа.';

  @override
  String get g77Rule1 =>
      'Горизонтальные блоки двигаются влево-вправо, вертикальные — вверх-вниз.';

  @override
  String get g77Rule2 =>
      'Перетащите блок или нажмите на него, а затем на клетку в его ряду.';

  @override
  String get g77Rule3 =>
      'Ход — это один сдвиг на любое расстояние. Норма — наименьшее число ходов для уровня.';

  @override
  String get g77Tip1 =>
      'Найдите блок на пути красного, а затем — что мешает ему.';

  @override
  String get g77Tip2 => 'Тридцать уровней — от двух ходов до двадцати пяти.';

  @override
  String get g78Objective => 'Выведите все машины со стоянки.';

  @override
  String get g78Rule1 =>
      'Машина выезжает вперёд — туда, куда смотрят фары, — когда до края ничего не мешает.';

  @override
  String get g78Rule2 =>
      'Нажмите на машину, чтобы она проехала вперёд как можно дальше и выехала, если путь свободен. Перетащите, чтобы сдать назад или сдвинуть по ряду.';

  @override
  String get g78Rule3 =>
      'Ход — это один проезд или один сдвиг. Норма — наименьшее число ходов для уровня.';

  @override
  String get g78Tip1 =>
      'Машине, которой мешают спереди, иногда нужно сдать назад, чтобы пропустить пересекающую.';

  @override
  String get g78Tip2 =>
      'Машины, смотрящие на пустой ряд, всегда могут ехать первыми.';

  @override
  String get g79Objective =>
      'Расставьте и поверните фрагменты так, чтобы все соприкасающиеся края совпадали, а ровные края шли по всему внешнему контуру.';

  @override
  String get g79Rule1 =>
      'Нажмите на фрагмент, чтобы повернуть его на четверть по часовой стрелке.';

  @override
  String get g79Rule2 =>
      'Перетащите фрагмент на другой, чтобы поменять их местами, или удерживайте его и нажмите, куда поставить.';

  @override
  String get g79Rule3 => 'Края совпадают, если у них одинаковые цвет и символ.';

  @override
  String get g79Tip1 =>
      'Фрагменты с двумя ровными краями — углы, с одним — края.';

  @override
  String get g79Tip2 => 'Сначала соберите рамку, затем идите внутрь.';

  @override
  String get g79RedCircle => 'красный круг';

  @override
  String get g79BlueTriangle => 'синий треугольник';

  @override
  String get g79YellowSquare => 'жёлтый квадрат';

  @override
  String get g79GreenDiamond => 'зелёный ромб';

  @override
  String get g79Flat => 'ровный';

  @override
  String get g79AllMatch => 'Все края совпадают.';

  @override
  String get g79TapWhere => 'Нажмите, куда поставить этот фрагмент.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не совпадают $count края.',
      many: 'Не совпадают $count краёв.',
      few: 'Не совпадают $count края.',
      one: 'Не совпадает $count край.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фигурного края на внешнем контуре.',
      many: '$count фигурных краёв на внешнем контуре.',
      few: '$count фигурных края на внешнем контуре.',
      one: '$count фигурный край на внешнем контуре.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'Нажмите — повернуть, перетащите — поменять.';

  @override
  String get g79HideMismatches => 'Скрыть несовпадения';

  @override
  String get g79ShowMismatches => 'Показать несовпадения';

  @override
  String get g79PlacePiece => 'Поставить фрагмент';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'фрагмент: север $north, восток $east, юг $south, запад $west';
  }

  @override
  String get g79PickedUp => 'поднят';

  @override
  String get g80Objective =>
      'Расставьте зеркала так, чтобы лазер прошёл через каждую мишень.';

  @override
  String get g80Rule1 =>
      'Нажмите на пустую клетку, чтобы поставить зеркало; ещё раз — повернуть, третий раз — убрать.';

  @override
  String get g80Rule2 =>
      'Каждый уровень даёт ровно столько зеркал, сколько нужно, — не больше.';

  @override
  String get g80Rule3 =>
      'Стены останавливают луч. Серые зеркала закреплены. Мишени пропускают луч.';

  @override
  String get g80Tip1 => 'Проследите луч назад от последней мишени.';

  @override
  String get g80Tip2 => 'Закреплённое зеркало может сэкономить одно ваше.';

  @override
  String get g80NoMirrors =>
      'Зеркал не осталось — переставьте одно из поставленных.';

  @override
  String get g80AllLit => 'Все мишени освещены.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: 'Освещено $lit из $all мишени.',
      many: 'Освещено $lit из $all мишеней.',
      few: 'Освещено $lit из $all мишеней.',
      one: 'Освещено $lit из $all мишени.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'Зеркала';

  @override
  String get g80Lit => 'Освещено';

  @override
  String get g80Target => 'мишень';

  @override
  String get g80TargetLit => 'освещена';

  @override
  String get g80YourMirror => 'ваше зеркало';

  @override
  String get g80FixedMirror => 'закреплённое зеркало';

  @override
  String get commonRestartPuzzle => 'Начать эту головоломку заново';

  @override
  String commonRowNumber(Object number) {
    return 'Строка $number';
  }

  @override
  String get commonColorAmber => 'Янтарный';

  @override
  String get g81Objective =>
      'Найдите зеркала, спрятанные в ящике, используя как можно меньше лазеров.';

  @override
  String get g81Rule1 =>
      'Нажмите на порт у края, чтобы запустить лазер. Вход и выход отмечаются одним номером.';

  @override
  String get g81Rule2 =>
      'Нажмите на клетку, чтобы отметить зеркало: / затем \\ затем ничего.';

  @override
  String get g81Rule3 =>
      'Нажмите «Проверить», когда решите, что нашли их. Вы правы, если каждый лазер вышел бы из вашего ящика так же, как из настоящего. Неверная проверка стоит 5.';

  @override
  String get g81Tip1 =>
      'Лазер, вышедший напротив входа, не встретил ни одного зеркала.';

  @override
  String get g81Tip2 =>
      'Счёт — выпущенные лазеры плюс неверные проверки; чем меньше, тем лучше.';

  @override
  String get g81Top => 'сверху';

  @override
  String get g81Right => 'справа';

  @override
  String get g81Bottom => 'снизу';

  @override
  String get g81Left => 'слева';

  @override
  String get g81AlreadyFired => 'Уже запущен — этот лазер сказал всё, что мог.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Пока нет: $count лазера вышли бы иначе. Это стоило $cost.',
      many: 'Пока нет: $count лазеров вышли бы иначе. Это стоило $cost.',
      few: 'Пока нет: $count лазера вышли бы иначе. Это стоило $cost.',
      one: 'Пока нет: $count лазер вышел бы иначе. Это стоило $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'Вы их нашли.';

  @override
  String get g81TapPort => 'Нажмите на порт у края, чтобы запустить лазер.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return 'Отмечено зеркал: $marked из $total.';
  }

  @override
  String get g81RestartBox => 'Начать этот ящик заново';

  @override
  String get g81Lasers => 'Лазеры';

  @override
  String g81FoundScore(Object score) {
    return 'Найдены со счётом $score';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лазера',
      many: '$count лазеров',
      few: '$count лазера',
      one: '$count лазер',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count неверной проверки',
      many: '$count неверных проверок',
      few: '$count неверные проверки',
      one: '$count неверная проверка',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'Новый ящик';

  @override
  String get commonCheck => 'Проверить';

  @override
  String get g81ShowMirror => 'Показать зеркало';

  @override
  String g81Port(Object side, Object number) {
    return 'Порт $side $number';
  }

  @override
  String get g81Fire => 'запустить';

  @override
  String g81Shot(Object label) {
    return 'выстрел $label';
  }

  @override
  String get g81Mirror => 'зеркало';

  @override
  String get g81Marked => 'отмечено';

  @override
  String get g82Objective =>
      'Вычёркивайте числа, чтобы оставшиеся в каждой строке и столбце давали в сумме подсказку рядом, без повторов цифр в строке или столбце.';

  @override
  String get g82Rule1 =>
      'Нажмите на число, чтобы вычеркнуть; ещё раз — чтобы вернуть.';

  @override
  String get g82Rule2 =>
      'Удерживайте число, чтобы обвести его как точно остающееся.';

  @override
  String get g82Rule3 =>
      'Подсказка справа — цель строки, снизу — цель столбца. У каждой головоломки ровно одно решение.';

  @override
  String get g82Tip1 =>
      'Две одинаковые цифры в строке — хотя бы одну нужно вычеркнуть.';

  @override
  String get g82Tip2 =>
      'Строка, числа которой уже дают подсказку, сохраняет их все.';

  @override
  String get g82AllMet => 'Все суммы сошлись, повторов нет.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count числа повторяются в готовой строке или столбце.',
      many: '$count чисел повторяются в готовой строке или столбце.',
      few: '$count числа повторяются в готовой строке или столбце.',
      one: '$count число повторяется в готовой строке или столбце.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return 'Сошлось сумм: $met из $total.';
  }

  @override
  String get g82HideRepeats => 'Скрыть повторы';

  @override
  String get g82ShowRepeats => 'Показать повторы';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, цель $target, сейчас $sum';
  }

  @override
  String get g82CrossedOut => 'вычеркнуто';

  @override
  String get g82Circled => 'обведено';

  @override
  String get g82RepeatsLine => 'повтор в готовой линии';

  @override
  String get g83Objective =>
      'Заполните поле так, чтобы в каждой строке, столбце и обведённой области каждая цифра была один раз.';

  @override
  String get g83Rule1 =>
      'Области неправильной формы: каждая обведена жирно и содержит столько клеток, какова ширина поля.';

  @override
  String get g83Rule2 =>
      'Нажмите на клетку, затем на цифру. Цифры, нарушающие правило, становятся красными.';

  @override
  String get g83Rule3 => 'У каждой головоломки ровно одно решение.';

  @override
  String get g83Tip1 =>
      'Области, заходящие в строку или столбец, могут закрепить цифру за частью строки вне их.';

  @override
  String get g83ClearDigits => 'Стереть мои цифры';

  @override
  String get g83Empty => 'Пусто';

  @override
  String get g83Dealing => 'Готовим головоломку…';

  @override
  String g83InCage(Object count, Object sum) {
    return 'в клетке из $count с суммой $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return 'кружок стрелки из $count';
  }

  @override
  String get g83OnArrow => 'на стрелке';

  @override
  String get g84Objective =>
      'Заполните поле так, чтобы в каждой строке, столбце и блоке каждая цифра была один раз, а цифры вдоль каждой стрелки давали в сумме цифру в её кружке.';

  @override
  String get g84Rule1 =>
      'Стрелка начинается в кружке. Клетки вдоль неё дают в сумме цифру кружка; они могут повторяться, если не стоят в одной строке, столбце или блоке.';

  @override
  String get g84Tip1 => 'Кружок всегда больше любой цифры на его стрелке.';

  @override
  String get g84Tip2 =>
      'У стрелки из двух клеток на поле 1–9 в кружке не может быть 1 или 2.';

  @override
  String get g85Objective =>
      'Заполните поле так, чтобы в каждой строке, столбце и блоке каждая цифра была один раз, а цифры в каждой пунктирной клетке давали в сумме маленькое число в её углу.';

  @override
  String get g85Rule1 => 'Внутри клетки цифры не повторяются.';

  @override
  String get g85Rule3 =>
      'У каждой головоломки ровно одно решение, часто без заданных цифр.';

  @override
  String get g85Tip1 =>
      'Каждая строка, столбец и блок дают одну сумму: 21 на 6×6, 45 на 9×9.';

  @override
  String get g85Tip2 =>
      'Клетка из двух клеток с суммой 3 может содержать только 1 и 2.';

  @override
  String get g86Objective =>
      'Расставьте N ферзей на доске N×N так, чтобы никакие два не стояли на одной строке, столбце или диагонали, — а затем найдите все остальные способы.';

  @override
  String get g86Rule1 =>
      'Нажмите на клетку, чтобы поставить ферзя; ещё раз — чтобы убрать.';

  @override
  String get g86Rule2 =>
      'Ферзи, бьющие друг друга, становятся красными. Затенённые клетки под ударом.';

  @override
  String get g86Rule3 =>
      'У каждого размера своё число решений: 2 на 4×4, 92 на 8×8. Каждое найденное решение сохраняется.';

  @override
  String get g86Tip1 =>
      'По одному ферзю на строку и столбец — начинайте с верхней строки и идите вниз.';

  @override
  String get g86Tip2 => 'Ферзь в углу перекрывает целую диагональ.';

  @override
  String get g86HintSolved => 'Решено с подсказкой — в коллекцию не добавлено.';

  @override
  String get g86FoundBefore =>
      'Это решение вы уже находили. Очистите доску и попробуйте другое.';

  @override
  String get g86NoAnswer =>
      'Ни одно решение не сохраняет этих ферзей — уберите одного.';

  @override
  String get g86NoAttack => 'Ни один ферзь не бьёт другого.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ферзя под ударом.',
      many: '$count ферзей под ударом.',
      few: '$count ферзя под ударом.',
      one: '$count ферзь под ударом.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось поставить $count ферзя.',
      many: 'Осталось поставить $count ферзей.',
      few: 'Осталось поставить $count ферзя.',
      one: 'Осталось поставить $count ферзя.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'Скрыть клетки под ударом';

  @override
  String get g86ShowAttacked => 'Показать клетки под ударом';

  @override
  String get g86Queens => 'Ферзи';

  @override
  String get g86NewAnswer => 'Новое решение!';

  @override
  String g86AllFound(Object total, Object size) {
    return 'Вы нашли все $total решений для $size×$size.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return 'Найдено $found из $total для $size×$size.';
  }

  @override
  String get g86FindAnother => 'Найти ещё';

  @override
  String get g86Clear => 'Очистить';

  @override
  String get g86Queen => 'ферзь';

  @override
  String get g86UnderAttackState => 'под ударом';

  @override
  String get g86Attacked => 'под боем';

  @override
  String get g87Objective =>
      'Ведите коня так, чтобы он побывал на каждой клетке доски ровно один раз.';

  @override
  String get g87Rule1 =>
      'Нажмите на клетку, чтобы поставить туда коня для начала. На доске 5×5 обход можно начать только с отмеченных клеток.';

  @override
  String get g87Rule2 =>
      'Затем нажимайте на подсвеченную клетку: конь ходит на две клетки в одну сторону и на одну в другую.';

  @override
  String get g87Rule3 =>
      '«Отменить» возвращает ход. Число показывает, когда клетка была посещена.';

  @override
  String get g87Tip1 =>
      'Сначала посещайте клетки с малым числом выходов — углы и края.';

  @override
  String get g87Tip2 =>
      'Если всегда ходить на клетку с наименьшим числом дальнейших ходов, обход почти всегда находится.';

  @override
  String get g87NoStart =>
      'Отсюда обход не начать — выберите отмеченную клетку.';

  @override
  String get g87BadMove =>
      'Конь ходит на две клетки в одну сторону и на одну в другую, на ещё не посещённую клетку.';

  @override
  String get g87TapMarked => 'Нажмите на отмеченную клетку, чтобы начать.';

  @override
  String get g87NoTourQuick =>
      'Отсюда быстро обход не нашёлся — попробуйте отменить ходы.';

  @override
  String get g87NoTourFinish =>
      'Отсюда обход не завершить — отмените несколько ходов.';

  @override
  String get g87AllVisited => 'Все клетки пройдены!';

  @override
  String get g87TapPlace => 'Нажмите на клетку, чтобы поставить коня.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ходов нет после $count клетки — отмените и попробуйте другой путь.',
      many:
          'Ходов нет после $count клеток — отмените и попробуйте другой путь.',
      few: 'Ходов нет после $count клеток — отмените и попробуйте другой путь.',
      one: 'Ходов нет после $count клетки — отмените и попробуйте другой путь.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count клетки.',
      many: 'Осталось $count клеток.',
      few: 'Осталось $count клетки.',
      one: 'Осталась $count клетка.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'Пройдено';

  @override
  String get g87FullTour => 'Полный обход!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Тупик после $count клетки',
      many: 'Тупик после $count клеток',
      few: 'Тупик после $count клеток',
      one: 'Тупик после $count клетки',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'Все $count клеток, каждая по разу.';
  }

  @override
  String get g87UndoAnother => 'Отмените, чтобы найти другой путь.';

  @override
  String g87Knight(Object move) {
    return 'конь, ход $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'пройдена на ходу $move';
  }

  @override
  String get g87NotVisited => 'не пройдена';

  @override
  String get g87CanJump => 'конь может прыгнуть сюда';

  @override
  String get g87CanStart => 'отсюда можно начать обход';

  @override
  String get g88Objective =>
      'Раскрасьте все страны так, чтобы у соседей по границе цвета различались.';

  @override
  String get g88Rule1 =>
      'Выберите цвет внизу и нажмите на страну, чтобы залить её. Нажмите ещё раз тем же цветом или возьмите ластик, чтобы стереть.';

  @override
  String get g88Rule2 =>
      'Страны, касающиеся только углом, не считаются соседями.';

  @override
  String get g88Rule3 =>
      'Страны с точкой уже окрашены и не меняются. Они оставляют ровно одно решение.';

  @override
  String get g88Rule4 =>
      'Граница между двумя странами одного цвета становится красной.';

  @override
  String get g88Tip1 =>
      'Ищите страну, у соседей которой уже три цвета: ей достаётся четвёртый.';

  @override
  String get g88Tip2 =>
      'У каждого цвета свой значок, так что их можно различить, не видя цвета.';

  @override
  String g88ColouredIn(Object time) {
    return 'Раскрашено за $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count страны',
      many: '$count стран',
      few: '$count страны',
      one: '$count страна',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'Новая карта';

  @override
  String get g88AllColoured => 'Все страны раскрашены!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count страны совпадают по цвету с соседом.',
      many: '$count стран совпадают по цвету с соседом.',
      few: '$count страны совпадают по цвету с соседом.',
      one: '$count страна совпадает по цвету с соседом.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'Выберите цвет и нажмите на страну.';

  @override
  String g88Paint(Object colour) {
    return 'Красить: $colour';
  }

  @override
  String get g88Eraser => 'Ластик';

  @override
  String g88Country(Object number) {
    return 'Страна $number';
  }

  @override
  String get g88Uncoloured => 'не окрашена';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'граничит с $count страны',
      many: 'граничит с $count странами',
      few: 'граничит с $count странами',
      one: 'граничит с $count страной',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'тот же цвет, что у соседа';

  @override
  String get g89Objective =>
      'Обведите каждую линию ровно один раз, не отрывая ручки.';

  @override
  String get g89Rule1 =>
      'Коснитесь точки, чтобы поставить ручку, и ведите по линиям — или нажимайте обведённые точки одну за другой.';

  @override
  String get g89Rule2 =>
      'Каждую линию можно провести только раз. «Отменить» убирает последнюю линию.';

  @override
  String get g89Rule3 =>
      'Если оставшиеся линии уже не провести все, вы узнаете об этом сразу.';

  @override
  String get g89Tip1 =>
      'Посчитайте линии у каждой точки. Если у двух точек их нечётное число, начните с одной — рисунок закончится на другой.';

  @override
  String get g89Tip2 =>
      'Не проходите линию, которая — единственный путь назад к ещё не нарисованным линиям.';

  @override
  String get g89AllDrawn => 'Все линии нарисованы!';

  @override
  String get g89TouchDot => 'Коснитесь точки, чтобы поставить ручку.';

  @override
  String get g89Stuck => 'От этой точки линий не осталось — отмените.';

  @override
  String get g89CannotFinish =>
      'Оставшиеся линии уже не провести все — отмените.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count линии.',
      many: 'Осталось $count линий.',
      few: 'Осталось $count линии.',
      one: 'Осталась $count линия.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'Начать этот рисунок заново';

  @override
  String get g89Lines => 'Линии';

  @override
  String g89DrawnIn(Object time) {
    return 'Нарисовано за $time';
  }

  @override
  String get g89NewDrawing => 'Новый рисунок';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count линии',
      many: '$count линий',
      few: '$count линии',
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
      other: 'осталось $left из $total линии',
      many: 'осталось $left из $total линий',
      few: 'осталось $left из $total линий',
      one: 'осталось $left из $total линии',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'ручка здесь';

  @override
  String get g89CanDraw => 'можно провести сюда';

  @override
  String get g90Objective =>
      'Находите тройки, пока не кончится колода, как можно быстрее.';

  @override
  String get g90Rule1 =>
      'У каждой карты четыре признака: число фигур, их цвет, форма и заливка.';

  @override
  String get g90Rule2 =>
      'Три карты — тройка, если каждый признак у всех трёх одинаков или у всех трёх разный.';

  @override
  String get g90Rule3 =>
      'Нажмите на три карты. Тройка убирается и заменяется; если нет — вам скажут, какой признак мешает.';

  @override
  String get g90Rule4 => 'Если на столе нет тройки, сдаются ещё три карты.';

  @override
  String get g90Tip1 =>
      'Любые две карты дополняет ровно одна. Выберите две, вычислите третью и ищите её.';

  @override
  String get g90Tip2 =>
      'Подсказка выбирает две карты тройки, но время тогда не засчитывается.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count круга',
      many: '$count кругов',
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
      other: '$count треугольника',
      many: '$count треугольников',
      few: '$count треугольника',
      one: '$count треугольник',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count квадрата',
      many: '$count квадратов',
      few: '$count квадрата',
      one: '$count квадрат',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'синий';

  @override
  String get g90Amber => 'янтарный';

  @override
  String get g90Pink => 'розовый';

  @override
  String get g90Solid => 'сплошная заливка';

  @override
  String get g90Striped => 'в полоску';

  @override
  String get g90Outlined => 'только контур';

  @override
  String get g90FeatCount => 'количество';

  @override
  String get g90FeatColour => 'цвет';

  @override
  String get g90FeatShape => 'форма';

  @override
  String get g90FeatFill => 'заливка';

  @override
  String g90NotTriple(Object features) {
    return 'Не тройка — ни всё одинаково, ни всё разное: $features.';
  }

  @override
  String get g90Triple => 'Тройка!';

  @override
  String get g90CardsAdded => 'На столе нет тройки — добавлено 3 карты.';

  @override
  String get g90HintPicked => 'Выбраны две карты тройки — найдите третью.';

  @override
  String g90DeckCleared(Object time) {
    return 'Колода разобрана за $time';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count тройки',
      many: '$count троек',
      few: '$count тройки',
      one: '$count тройка',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count промаха',
      many: '$count промахов',
      few: '$count промаха',
      one: '$count промах',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'Колода: $deck  ·  Промахи: $misses';
  }

  @override
  String get g90TapThree => 'Нажмите на три карты, образующие тройку.';

  @override
  String g90Card(Object number) {
    return 'Карта $number';
  }

  @override
  String get commonPicked => 'выбрана';

  @override
  String get g93Objective => 'Найдите правило пяти чисел и назовите шестое.';

  @override
  String get g93Rule1 =>
      'Введите ответ на клавиатуре и нажмите «Проверить». У вас две попытки.';

  @override
  String get g93Rule2 =>
      'У каждого вопроса ровно один ответ среди 50 видов последовательностей, известных игре; правило показывается потом.';

  @override
  String get g93Rule3 =>
      'Правильные ответы подряд дают серию. Ошибка, сдача или пропуск её обрывают; верный ответ после подсказки серию сохраняет, но не увеличивает.';

  @override
  String get g93Tip1 =>
      'Посмотрите на разности между числами. Если они меняются — на разности между разностями.';

  @override
  String get g93Tip2 =>
      'Если числа растут очень быстро, поделите каждое на предыдущее.';

  @override
  String get g93Tip3 => 'Подсказка показывает разности.';

  @override
  String g93NotValue(Object value) {
    return 'Не $value — ещё одна попытка.';
  }

  @override
  String get g93Tries => 'Попытки';

  @override
  String g93SeqLabel(Object terms) {
    return 'Последовательность $terms, что дальше?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'Ваш ответ $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'Разности: $gaps';
  }

  @override
  String get g93NextSequence => 'Следующая';

  @override
  String get g93GiveUp => 'Сдаться';

  @override
  String get g93RightHint => 'Верно — с подсказкой.';

  @override
  String g93AnswerIs(Object answer) {
    return 'Ответ: $answer.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'Каждый раз прибавляем $a.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'Каждый раз вычитаем $a.';
  }

  @override
  String get g93SeqDoubleEach => 'Каждый раз удваиваем.';

  @override
  String get g93SeqTriple => 'Каждый раз умножаем на 3.';

  @override
  String get g93SeqTimesTen => 'Каждый раз умножаем на 10.';

  @override
  String get g93SeqHalve => 'Каждый раз делим пополам.';

  @override
  String get g93SeqSquares => 'Квадраты: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'Поочерёдно прибавляем $a и $b.';
  }

  @override
  String get g93SeqEachTwice => 'Каждое число дважды, по возрастанию.';

  @override
  String get g93SeqTriangles =>
      'Треугольные числа: каждый раз прибавляем на один больше.';

  @override
  String get g93SeqCubes => 'Кубы: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'Складываем два предыдущих числа.';

  @override
  String get g93SeqTimesFour => 'Каждый раз умножаем на 4.';

  @override
  String get g93SeqTimesFive => 'Каждый раз умножаем на 5.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return 'Прибавляем $a, затем $b, затем $c: шаг растёт на 1.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return 'Прибавляем $a, затем $b, затем $c: шаг растёт на $k.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'Квадраты плюс $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'Квадраты минус 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'Удваиваем, затем прибавляем $a.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'Удваиваем, затем вычитаем $a.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return 'Умножаем на 3, затем вычитаем $a.';
  }

  @override
  String get g93SeqPrimes => 'Простые числа.';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2, 2 × 3, 3 × 4 и так далее.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return 'Прибавляем $a, затем $b, затем $c: шаг удваивается.';
  }

  @override
  String get g93SeqOddSquares => 'Квадраты нечётных чисел.';

  @override
  String get g93SeqSquaresDown => 'Квадраты по убыванию.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'Поочерёдно прибавляем $a и вычитаем $b.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'Чередуются две последовательности: одна прибавляет $a, другая — $b.';
  }

  @override
  String get g93SeqPowersMinusOne =>
      'На один меньше, чем 2, 4, 8, 16 и так далее.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'Поочерёдно удваиваем и прибавляем $a.';
  }

  @override
  String get g93SeqTimesOneMore =>
      'Умножаем на 2, затем на 3, затем на 4 и так далее.';

  @override
  String get g93SeqAddThreeBefore => 'Складываем три предыдущих числа.';

  @override
  String get g93SeqDoubleAddBefore =>
      'Удваиваем последнее число и прибавляем предыдущее.';

  @override
  String get g93SeqStepsSquares => 'Прибавляем 1, затем 4, 9, 16: квадраты.';

  @override
  String get g93SeqStepsPrimes => 'Прибавляем 2, затем 3, 5, 7: простые числа.';

  @override
  String get g93SeqTetrahedral =>
      'Прибавляем по очереди треугольные числа 1, 3, 6, 10…';

  @override
  String get g93SeqCubesPlusOne => 'Кубы плюс 1.';

  @override
  String get g93SeqCentredSquares =>
      'Прибавляем 4, затем 8, затем 12: шаг растёт на 4.';

  @override
  String get g93SeqPowersPlusN => '2ⁿ + n: степень двойки плюс её номер.';

  @override
  String get g93SeqCollatz =>
      'Чётное делим пополам, нечётное умножаем на 3 и прибавляем 1.';

  @override
  String get g93SeqAddDigits => 'К числу прибавляем сумму его цифр.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'Приписываем в конце ещё одну $a.';
  }

  @override
  String get g93SeqNextDigit => 'Приписываем в конце следующую цифру.';

  @override
  String get g93SeqTimesMinusTwo => 'Каждый раз умножаем на −2.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return 'Вычитаем $a, затем $b, затем $c: каждый раз на один больше.';
  }

  @override
  String get g93SeqDivideThree => 'Каждый раз делим на 3.';

  @override
  String get g93SeqTimesTwoThree => 'Поочерёдно умножаем на 2 и на 3.';

  @override
  String get g93SeqPrimeSquares => 'Квадраты простых чисел.';

  @override
  String get g93SeqSumBefore => 'Каждое число — сумма всех предыдущих.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'Поочерёдно прибавляем $a и удваиваем.';
  }

  @override
  String get commonOpAdd => 'Сложить';

  @override
  String get commonOpSubtract => 'Вычесть';

  @override
  String get commonOpMultiply => 'Умножить';

  @override
  String get commonOpDivide => 'Разделить';

  @override
  String commonPlace(Object number) {
    return 'Место $number';
  }

  @override
  String get commonUsed => 'использовано';

  @override
  String commonMadeFrom(Object expression) {
    return 'получено из $expression';
  }

  @override
  String get commonRound => 'Раунд';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count очка',
      many: '$count очков',
      few: '$count очка',
      one: '$count очко',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'Следующий раунд';

  @override
  String get commonRight => 'Верно!';

  @override
  String get commonMinus => 'Минус';

  @override
  String get commonLives => 'Жизни';

  @override
  String get commonOutOfLives => 'Жизни кончились';

  @override
  String commonRightCount(Object count) {
    return 'Верно: $count';
  }

  @override
  String get commonNewRun => 'Новый забег';

  @override
  String get commonYourPick => 'ваш выбор';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунды',
      many: '$count секунд',
      few: '$count секунды',
      one: '$count секунда',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'Используйте все четыре числа по одному разу и + − × ÷, чтобы получить 24.';

  @override
  String get g91Rule1 =>
      'Нажмите число, действие, затем другое число: оба превращаются в результат на месте второго.';

  @override
  String get g91Rule2 =>
      'Продолжайте, пока не останется одно число. Если это 24 — вы победили.';

  @override
  String get g91Rule3 => 'Деление точное — дроби вроде 8/3 сохраняются.';

  @override
  String get g91Rule4 =>
      '«Отменить» возвращает шаг. Каждую раздачу можно решить.';

  @override
  String get g91Rule5 =>
      'Решайте раздачи подряд, чтобы набрать серию. Подсказка, ответ или пропуск её обрывают.';

  @override
  String get g91Tip1 =>
      'Ищите два числа, дающих вместе 24 — 3 и 8, 4 и 6, 2 и 12, — и соберите одно из остальных.';

  @override
  String get g91Tip2 =>
      'В сложных раздачах по пути нужна дробь, или решений совсем мало.';

  @override
  String get g91DivZero => 'На ноль делить нельзя.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'Получилось $value, а не 24 — отмените и попробуйте снова.';
  }

  @override
  String get g91NoLonger => 'Из этих чисел 24 уже не получить — отмените.';

  @override
  String g91NextStep(Object step) {
    return 'Следующий шаг: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression — с помощью';
  }

  @override
  String get g91NextDeal => 'Следующая раздача';

  @override
  String get g91OneAnswer => 'Один из ответов';

  @override
  String get g91TapNumber => 'Нажмите на число.';

  @override
  String get g91NowOperation => 'Теперь действие — или другое число.';

  @override
  String get g91NowSecond => 'Теперь второе число.';

  @override
  String get g91Answer => 'Ответ';

  @override
  String get g92Objective =>
      'Комбинируйте шесть чисел с + − × ÷, чтобы подойти к цели как можно ближе.';

  @override
  String get g92Rule2 =>
      'Каждый шаг должен давать целое число больше нуля. Все числа использовать не обязательно.';

  @override
  String get g92Rule3 =>
      'Попали в цель — раунд окончен. Иначе нажмите «Готово»: засчитывается ближайшее число.';

  @override
  String get g92Rule4 =>
      'Точно — 10, в пределах 5 — 7, в пределах 10 — 5. Игра — пять раундов; любую цель можно получить точно.';

  @override
  String get g92Tip1 =>
      'Сначала подойдите к цели большими числами, затем поправьте разницу маленькими.';

  @override
  String get g92Tip2 =>
      'Обычно умножают на небольшое число и прибавляют или вычитают другое.';

  @override
  String get g92SubOrder =>
      'Вычитайте меньшее из большего — результаты остаются больше нуля.';

  @override
  String get g92NotExact => 'Нацело не делится.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'Точно! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'Ближе всего: $value, разница $off. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'Один способ: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'Раунды: $scores (из $max)';
  }

  @override
  String get g92Dealing => 'Раздаём…';

  @override
  String g92TargetLabel(Object target) {
    return 'Цель $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'Пока ближе всего: $value (разница $off).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Готово — $count очка',
      many: 'Готово — $count очков',
      few: 'Готово — $count очка',
      one: 'Готово — $count очко',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective => 'Найдите среди пяти тот, что лишний.';

  @override
  String get g94Rule1 =>
      'У четырёх есть что-то общее — форма, цвет, вид числа, группа слов. Нажмите на пятый.';

  @override
  String get g94Rule2 =>
      'В каждом раунде ровно один ответ; причина показывается после выбора.';

  @override
  String get g94Rule3 => 'Забег — 100 раундов и 3 жизни. Ошибка стоит жизни.';

  @override
  String get g94Rule4 =>
      'Раунды усложняются: формы различаются сильнее, числа подчиняются тоньшим правилам, слова берутся из близких групп.';

  @override
  String get g94Tip1 =>
      'Проверяйте признаки по очереди: у фигур — форму, цвет, заливку и размер.';

  @override
  String get g94Tip2 =>
      'Для чисел проверьте чётность, кратность, квадраты и простые.';

  @override
  String g94AllRounds(Object count) {
    return 'Все $count раундов!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'Жизни кончились в раунде $round';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return 'Раунд $round из $total: что лишнее?';
  }

  @override
  String get g94TapOdd => 'Нажмите на лишний.';

  @override
  String g94RightReason(Object reason) {
    return 'Верно! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'Не тот. $reason';
  }

  @override
  String g94Item(Object number) {
    return 'Элемент $number';
  }

  @override
  String get g94TheOdd => 'лишний';

  @override
  String get g95Objective =>
      'Запомните узор на точках, затем нарисуйте его снова.';

  @override
  String get g95Rule1 => 'Узор рисуется линия за линией, затем скрывается.';

  @override
  String get g95Rule2 =>
      'Нарисуйте одним движением — или нажимайте точки по порядку. Линия через неиспользованную точку захватывает её, как на блокировке телефона.';

  @override
  String get g95Rule3 =>
      'Отпустите палец для проверки. Узоры начинаются с 4 точек и растут на одну каждые два верных ответа, до 9.';

  @override
  String get g95Rule4 =>
      'У вас 3 жизни. Неверный узор стоит одну и показывает правильный.';

  @override
  String get g95Tip1 =>
      'Проговорите форму про себя: «вниз, вбок, вверх по диагонали».';

  @override
  String get g95Tip2 => 'Следите за началом — первая точка обведена.';

  @override
  String get g95Watch => 'Смотрите…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Теперь нарисуйте — $count точки.',
      many: 'Теперь нарисуйте — $count точек.',
      few: 'Теперь нарисуйте — $count точки.',
      one: 'Теперь нарисуйте — $count точка.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return 'Точек: $drawn из $total.';
  }

  @override
  String get g95NotQuite => 'Не совсем — правильный узор зелёным.';

  @override
  String get g95ClearDrawing => 'Стереть мой рисунок';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count узора верно',
      many: '$count узоров верно',
      few: '$count узора верно',
      one: '$count узор верно',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return 'Узор из $count точек';
  }

  @override
  String get g95NextPattern => 'Следующий узор';

  @override
  String g95Drawn(Object order) {
    return 'нарисована $order-й';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'в узоре $order-я';
  }

  @override
  String get g96Objective =>
      'Найдите вариант, где фигура повёрнута, а не отражена.';

  @override
  String get g96Rule1 =>
      'Один вариант — фигура, повёрнутая на четверть, половину или три четверти оборота. Остальные — её зеркальное отражение или фигура со сдвинутой клеткой.';

  @override
  String g96Rule2(Object seconds) {
    return 'На раунд $seconds секунд. Верный выбор даёт 10 плюс очко за каждую оставшуюся секунду.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'Забег — $rounds раундов; фигуры постепенно растут.';
  }

  @override
  String get g96Tip1 =>
      'Выберите один конец фигуры и проследите за ним при повороте.';

  @override
  String get g96Tip2 =>
      'Зеркальное отражение поворотом не совместить — смотрите, с какой стороны выступ.';

  @override
  String get g96QuarterCw => 'четверть оборота по часовой стрелке';

  @override
  String get g96HalfTurn => 'пол-оборота';

  @override
  String get g96QuarterCcw => 'четверть оборота против часовой стрелки';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'Время! Вариант $option — это $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'Верно — $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'Не тот. Вариант $option — это $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return 'Верно $right из $total';
  }

  @override
  String g96Shape(Object shape) {
    return 'Фигура: $shape';
  }

  @override
  String get g96Which => 'Какая повёрнута, а не отражена?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count секунды',
      many: 'Осталось $count секунд',
      few: 'Осталось $count секунды',
      one: 'Осталась $count секунда',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'Вариант $number';
  }

  @override
  String get g96TheTurned => 'повёрнутая фигура';

  @override
  String get g97Objective =>
      'Нажмите название цвета, которым напечатано слово, — а не само слово.';

  @override
  String get g97Rule1 => 'СИНИЙ красными буквами: нажмите КРАСНЫЙ.';

  @override
  String get g97Rule2 =>
      'Иногда слово совпадает с цветом, так что просто избегать его не выйдет.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'У вас $seconds секунд. Каждая ошибка отнимает $penalty и обрывает серию.';
  }

  @override
  String get g97Rule4 =>
      'В конце вы увидите свой эффект Струпа: насколько дольше вы отвечали, когда слово и цвет расходились.';

  @override
  String get g97Tip1 =>
      'Смотрите на цвет, а не на буквы — слегка расфокусируйте взгляд.';

  @override
  String get g97Tip2 =>
      'Точность важна: ошибка стоит больше времени, чем аккуратный ответ.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes ошибки, лучшая серия $streak.',
      many: '$mistakes ошибок, лучшая серия $streak.',
      few: '$mistakes ошибки, лучшая серия $streak.',
      one: '$mistakes ошибка, лучшая серия $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'Несовпадающие слова замедлили вас на $ms мс';
  }

  @override
  String g97Faster(Object ms) {
    return 'На несовпадающих словах вы были быстрее на $ms мс';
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
  String get g97NameInk => 'Назовите цвет ЧЕРНИЛ,\nа не слово.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'Слово $word, цвет: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'Верно — серия $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'Неверно — −$penalty с';
  }

  @override
  String get g98Objective => 'Нажмите, как только панель станет зелёной.';

  @override
  String get g98Rule1 =>
      'Нажмите на панель, чтобы начать. Ждите, пока она тёмная, — ожидание случайное.';

  @override
  String get g98Rule2 => 'Когда она станет зелёной, нажмите как можно быстрее.';

  @override
  String g98Rule3(Object ms) {
    return 'Нажатие до зелёного или в пределах $ms мс после него (быстрее любой реакции, то есть наугад) — фальстарт: раунд повторяется.';
  }

  @override
  String get g98Rule4 => 'Десять раундов; результат — среднее.';

  @override
  String get g98Tip1 => 'Держите палец прямо над панелью.';

  @override
  String get g98Tip2 => 'Смотрите на панель, а не на палец.';

  @override
  String get g98TapToStart => 'Нажмите, чтобы начать';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раунда',
      many: '$count раундов',
      few: '$count раунда',
      one: '$count раунд',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'ЖМИТЕ!';

  @override
  String get g98WaitGreen => 'Ждите зелёного…';

  @override
  String g98RoundOf(Object round, Object total) {
    return 'Раунд $round из $total';
  }

  @override
  String get g98TooSoon => 'Слишком рано!';

  @override
  String g98TryAgain(Object round) {
    return 'Нажмите, чтобы повторить раунд $round';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms мс';
  }

  @override
  String g98TapForRound(Object round) {
    return 'Нажмите для раунда $round';
  }

  @override
  String g98AverageOf(Object count) {
    return 'Среднее из $count';
  }

  @override
  String get g98AvgMs => 'Сред. мс';

  @override
  String get g98BestMs => 'Рекорд мс';

  @override
  String g98AverageMs(Object ms) {
    return 'Среднее $ms мс';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'Быстрее всего $fastest мс, медленнее всего $slowest мс';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фальстарта',
      many: '$count фальстартов',
      few: '$count фальстарта',
      one: '$count фальстарт',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective => 'Закатите шарик в цель, не провалившись в яму.';

  @override
  String get g100Rule1 =>
      'Проводите пальцем, жмите стрелки или клавиши со стрелками, чтобы наклонить поле. Шарик катится, пока его не остановит стена.';

  @override
  String get g100Rule2 =>
      'Прокатившись через цель, шарик падает в неё: уровень пройден.';

  @override
  String get g100Rule3 =>
      'Прокатившись через яму, он тоже падает — и возвращается на старт.';

  @override
  String g100Rule4(Object levels) {
    return 'На каждом уровне указан пар — наименьшее число ходов. Пройдите уровень, чтобы открыть следующий; всего их $levels.';
  }

  @override
  String get g100Tip1 =>
      'Думайте с конца: какие стены могут остановить шарик на одной линии с целью?';

  @override
  String get g100Tip2 =>
      'Подсказка показывает первый ход кратчайшего пути от шарика.';

  @override
  String get g100IntoHole => 'В яму — обратно на старт.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Уровень $level за $moves хода',
      many: 'Уровень $level за $moves ходов',
      few: 'Уровень $level за $moves хода',
      one: 'Уровень $level за $moves ход',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'Это пар!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'Уровень $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ямы',
      many: '$count ям',
      few: '$count ямы',
      one: '$count яма',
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
    return 'Шарик: строка $ballRow, столбец $ballCol; цель: строка $goalRow, столбец $goalCol';
  }

  @override
  String g100Try(Object direction) {
    return 'Попробуйте: $direction.';
  }

  @override
  String get g100Swipe => 'Проведите пальцем, чтобы наклонить поле.';

  @override
  String g100Tilt(Object direction) {
    return 'Наклонить: $direction';
  }

  @override
  String get g94OthersCircles => 'Все остальные — круги.';

  @override
  String get g94OthersTriangles => 'Все остальные — треугольники.';

  @override
  String get g94OthersSquares => 'Все остальные — квадраты.';

  @override
  String get g94OthersPentagons => 'Все остальные — пятиугольники.';

  @override
  String get g94OthersStars => 'Все остальные — звёзды.';

  @override
  String get g94OthersBlue => 'Все остальные — синие.';

  @override
  String get g94OthersAmber => 'Все остальные — янтарные.';

  @override
  String get g94OthersGreen => 'Все остальные — зелёные.';

  @override
  String get g94OthersRed => 'Все остальные — красные.';

  @override
  String get g94OthersSolid => 'Все остальные — закрашенные.';

  @override
  String get g94OthersOutlined => 'Все остальные — только контуры.';

  @override
  String get g94OthersLarge => 'Все остальные — большие.';

  @override
  String get g94OthersSmall => 'Все остальные — маленькие.';

  @override
  String get g94OthersEven => 'Все остальные — чётные.';

  @override
  String get g94OthersOdd => 'Все остальные — нечётные.';

  @override
  String g94OthersMultiple(Object n) {
    return 'Все остальные делятся на $n.';
  }

  @override
  String get g94OthersTwoDigit => 'Все остальные — двузначные.';

  @override
  String get g94OthersSquareNumbers => 'Все остальные — точные квадраты.';

  @override
  String get g94OthersPrime => 'Все остальные — простые числа.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'У всех остальных сумма цифр равна $n.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'Остальные четыре — фрукты, а $word — нет.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'Остальные четыре — овощи, а $word — нет.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'Остальные четыре — цвета, а $word — нет.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'Остальные четыре — млекопитающие, а $word — нет.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'Остальные четыре — птицы, а $word — нет.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'Остальные четыре — рыбы, а $word — нет.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'Остальные четыре — планеты, а $word — нет.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'Остальные четыре — металлы, а $word — нет.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'Остальные четыре — музыкальные инструменты, а $word — нет.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'Остальные четыре — дни недели, а $word — нет.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'Остальные четыре — месяцы, а $word — нет.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'Остальные четыре — части тела, а $word — нет.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'Остальные четыре — мебель, а $word — нет.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'Остальные четыре — рабочие инструменты, а $word — нет.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'Остальные четыре — транспортные средства, а $word — нет.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'Остальные четыре — деревья, а $word — нет.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'Остальные четыре — виды спорта, а $word — нет.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'Остальные четыре — погодные явления, а $word — нет.';
  }

  @override
  String g94ShapeDescription(
    Object size,
    Object fill,
    Object colour,
    Object shape,
  ) {
    return '$shape: $colour, $fill, $size';
  }

  @override
  String get g94Circle => 'круг';

  @override
  String get g94Triangle => 'треугольник';

  @override
  String get g94Square => 'квадрат';

  @override
  String get g94Pentagon => 'пятиугольник';

  @override
  String get g94Star => 'звезда';

  @override
  String get g94DescBlue => 'синий цвет';

  @override
  String get g94DescAmber => 'янтарный цвет';

  @override
  String get g94DescGreen => 'зелёный цвет';

  @override
  String get g94DescRed => 'красный цвет';

  @override
  String get g94DescSolid => 'с заливкой';

  @override
  String get g94DescOutlined => 'только контур';

  @override
  String get g94DescLarge => 'большой размер';

  @override
  String get g94DescSmall => 'маленький размер';

  @override
  String get g99Objective =>
      'Каждая буква пословицы заменена другой. Выясните, какая какой.';

  @override
  String get g99Rule1 =>
      'Каждая буква обозначает одну другую букву, везде одну и ту же, и никогда саму себя.';

  @override
  String get g99Rule2 =>
      'Нажмите букву в шифре, затем букву, которую она, по-вашему, обозначает. Все такие же буквы меняются вместе.';

  @override
  String get g99Rule3 =>
      'Зелёные буквы — подсказки, их нельзя изменить. Буква, использованная дважды, становится красной.';

  @override
  String get g99Rule4 => 'Решите без подсказок, чтобы установить лучшее время.';

  @override
  String get g99Tip1 =>
      'Слова из одной буквы — обычно И, В, А или С. НЕ — очень частое слово.';

  @override
  String get g99Tip2 => 'Чаще всего встречаются буквы О, Е и А.';

  @override
  String get g99ClearLetters => 'Стереть мои буквы';

  @override
  String g99CrackedIn(Object time) {
    return 'Разгадано за $time';
  }

  @override
  String get g99NewCipher => 'Новый шифр';

  @override
  String get g99AllPlacedWrong =>
      'Все буквы расставлены, но некоторые неверны.';

  @override
  String get g99RedTwice => 'Красная буква использована для двух разных букв.';

  @override
  String get g99TapLetter => 'Нажмите букву в шифре.';

  @override
  String g99PickFor(Object letter) {
    return 'Теперь выберите, что обозначает $letter.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'Шифр $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'читается как $letter';
  }

  @override
  String get g99Unknown => 'не разгадана';

  @override
  String get g99Clue => 'подсказка';

  @override
  String get g99UsedTwice => 'использована дважды';

  @override
  String get g21Objective =>
      'Заполните все белые клетки так, чтобы слова по горизонтали и вертикали подходили к своим определениям.';

  @override
  String get g21Rule1 =>
      'Нажмите клетку, чтобы выбрать её; нажмите ещё раз, чтобы переключиться между горизонталью и вертикалью.';

  @override
  String get g21Rule2 => 'Вводите буквы с клавиатуры внизу.';

  @override
  String get g21Rule3 =>
      'Выделенное определение — то, на которое вы сейчас отвечаете.';

  @override
  String get g21Rule4 => 'Проверка выделяет неверные буквы красным.';

  @override
  String get g21Tip1 =>
      'Начните с ответов, в которых уверены, — пересечения подскажут остальное.';

  @override
  String get g21Tip2 =>
      'Надёжная буква на пересечении отсекает почти все варианты.';

  @override
  String get g21ChoosePuzzle => 'Выбрать кроссворд';

  @override
  String get g21CheckLetters => 'Проверить буквы';

  @override
  String get g21RevealAnswer => 'Показать этот ответ';

  @override
  String g21PuzzleComplete(Object name) {
    return '«$name» разгадан';
  }

  @override
  String get g21Across => 'По горизонтали';

  @override
  String get g21Down => 'По вертикали';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction: $clue';
  }

  @override
  String get g21Blocked => 'закрашена';

  @override
  String g21ClueNumber(Object number) {
    return 'определение $number';
  }

  @override
  String get g21Wrong => 'неверно';

  @override
  String g21Key(Object letter) {
    return 'Клавиша $letter';
  }

  @override
  String get settingsRate => 'Оценить Gamez';

  @override
  String get settingsRateSubtitle =>
      'Поставьте оценку или напишите отзыв в магазине приложений.';

  @override
  String get storeCouldNotOpen =>
      'Сейчас не удалось открыть страницу в магазине приложений.';

  @override
  String get updateTitle => 'Доступно обновление';

  @override
  String get updateBody =>
      'Вышла новая версия Gamez. Ваши результаты и прогресс сохранятся.';

  @override
  String get updateNow => 'Обновить';

  @override
  String get updateLater => 'Позже';

  @override
  String get updateRequiredTitle => 'Требуется обновление';

  @override
  String get updateRequiredBody =>
      'Эта версия Gamez больше не поддерживается. Обновите её, чтобы продолжить играть. Ваши результаты и прогресс сохранятся.';
}
