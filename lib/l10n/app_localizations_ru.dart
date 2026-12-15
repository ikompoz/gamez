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
  String get game05Name => 'Тетрис';

  @override
  String get game06Name => 'Пятнашки';

  @override
  String get game07Name => 'Четыре в ряд';

  @override
  String get game08Name => 'Японский кроссворд';

  @override
  String get game09Name => 'Wordle';

  @override
  String get game10Name => 'Погаси свет';

  @override
  String get game11Name => 'Мастермайнд';

  @override
  String get game12Name => 'Заливка';

  @override
  String get game13Name => 'Потоки';

  @override
  String get game14Name => 'Сокобан';

  @override
  String get game15Name => 'Трубы';

  @override
  String get game16Name => 'Саймон говорит';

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
  String get game30Name => 'КенКен';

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
  String get game75Name => 'Хай-Кью';

  @override
  String get game76Name => 'Час пик';

  @override
  String get game77Name => 'Освободи меня';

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
}
