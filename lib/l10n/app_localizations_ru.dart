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
  String commonCellAt(Object col, Object row) {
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
  String commonLevelWithSize(Object cols, Object level, Object rows) {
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
  String g05LinesLevel(Object level, Object lines) {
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
  String g05SlotPiece(Object piece, Object slot) {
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
  String g06Tile(Object col, Object row, Object value) {
    return 'Фишка $value, строка $row, столбец $col';
  }

  @override
  String g06TileMovable(Object col, Object row, Object value) {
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
  String g09MustPlace(Object letter, Object position) {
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
}
