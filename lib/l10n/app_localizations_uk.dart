// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline => '100 логічних ігор. Обирайте й бийте рекорди!';

  @override
  String get homeSearchHint => 'Пошук ігор…';

  @override
  String get homeNoResults => 'Ігор не знайдено.';

  @override
  String get homeCategoryAll => 'Усі';

  @override
  String get settingsTitle => 'Налаштування';

  @override
  String get settingsSectionLook => 'Вигляд';

  @override
  String get settingsColors => 'Кольори';

  @override
  String get paletteNamePow => 'Бах';

  @override
  String get paletteNameJungle => 'Джунглі';

  @override
  String get paletteNamePopArt => 'Поп-арт';

  @override
  String get settingsTheme => 'Тема';

  @override
  String get settingsThemeLight => 'Світла';

  @override
  String get settingsThemeDark => 'Темна';

  @override
  String get settingsThemeSystem => 'Системна';

  @override
  String get settingsTextSize => 'Розмір тексту';

  @override
  String get settingsTextSizeStandard => 'Звичний';

  @override
  String get settingsTextSizeLarge => 'Великий';

  @override
  String get settingsTextSizeLarger => 'Ще більший';

  @override
  String get settingsLanguage => 'Мова';

  @override
  String get settingsLanguageDevice => 'Мова пристрою';

  @override
  String get settingsSectionSound => 'Звук і вібрація';

  @override
  String get settingsSounds => 'Звуки';

  @override
  String get settingsSoundsSubtitle =>
      'Коміксні звуки для ходів, перемог і помилок.';

  @override
  String get settingsVibration => 'Вібрація';

  @override
  String get settingsVibrationSubtitle =>
      'Легка вібрація при ходах, перемогах і помилках.';

  @override
  String get settingsMotion => 'Анімація';

  @override
  String get settingsMotionOff =>
      'Анімацію вимкнено відповідно до налаштування зменшення руху на пристрої.';

  @override
  String get settingsMotionOn =>
      'Ігри анімовані. Щоб вимкнути анімацію, увімкніть зменшення руху в налаштуваннях пристрою.';

  @override
  String get settingsSectionSupport => 'Підтримка та інфо';

  @override
  String get settingsAbout => 'Про гру';

  @override
  String get settingsLicenses => 'Ліцензії';

  @override
  String get settingsAboutBlurb => '100 логічних ігор, намальованих як комікс.';

  @override
  String get feedbackProblemTitle => 'Повідомити про проблему';

  @override
  String get feedbackIdeaTitle => 'Запропонувати функцію';

  @override
  String get feedbackOtherTitle => 'Надіслати відгук';

  @override
  String get feedbackProblemSubtitle =>
      'Щось зламане, неправильне або незрозуміле';

  @override
  String get feedbackIdeaSubtitle => 'Ідея, яка зробить Gamez цікавішим';

  @override
  String get feedbackOtherSubtitle => 'Усе інше, що нам варто знати';

  @override
  String get feedbackProblemChip => 'Проблема';

  @override
  String get feedbackIdeaChip => 'Ідея';

  @override
  String get feedbackOtherChip => 'Відгук';

  @override
  String get feedbackCouldNotOpen =>
      'Не вдалося відкрити сайт. Скопіюйте повідомлення та вставте його на ikompoz.com/contact.';

  @override
  String get feedbackCopiedPasteIt =>
      'Скопійовано. Вставте на ikompoz.com/contact.';

  @override
  String get feedbackCopyMessage => 'Копіювати повідомлення';

  @override
  String get feedbackContinue => 'Далі на ikompoz.com';

  @override
  String get feedbackProblemIntro =>
      'Розкажіть, що пішло не так. Ми читаємо кожне повідомлення, а чіткий опис допоможе виправити швидше.';

  @override
  String get feedbackIdeaIntro =>
      'Що зробило б Gamez кращим для вас? Ми читаємо кожну ідею: нова гра, новий рівень чи дрібна зміна.';

  @override
  String get feedbackOtherIntro =>
      'Щось подобається, щось ні, щось хочеться змінити. Ми читаємо кожне повідомлення.';

  @override
  String get feedbackProblemHint =>
      'У яку гру ви грали, що сталося і чого ви очікували?';

  @override
  String get feedbackIdeaHint =>
      'Що ви хотіли б грати чи робити, але поки не можете?';

  @override
  String get feedbackOtherHint => 'Ваше повідомлення';

  @override
  String feedbackMinLength(int count) {
    return 'Напишіть щонайменше стільки символів: $count.';
  }

  @override
  String get feedbackPrivacyNote =>
      'Ваше повідомлення відкриється на нашому сайті, де ви додасте ім’я та пошту для відповіді. Не пишіть особисті дані в самому повідомленні.';

  @override
  String get feedbackIncludeDetails => 'Додати технічні подробиці';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'Допомагає швидше знайти причину. Ці дані вас не ідентифікують.';

  @override
  String get feedbackHideDetails => 'Сховати подробиці';

  @override
  String get feedbackSeeDetails => 'Що буде надіслано';

  @override
  String get feedbackProblemThanks =>
      'Звіт уже заповнено на нашому сайті. Додайте там ім’я та пошту й натисніть «Надіслати». Ми читаємо кожен і якнайшвидше виправляємо, що можемо.';

  @override
  String get feedbackIdeaThanks =>
      'Ідею вже заповнено на нашому сайті. Додайте там ім’я та пошту й натисніть «Надіслати». Кожну пропозицію читаємо й враховуємо в планах.';

  @override
  String get feedbackOtherThanks =>
      'Повідомлення вже заповнено на нашому сайті. Додайте там ім’я та пошту й натисніть «Надіслати» — ми читаємо кожне.';

  @override
  String get feedbackAlmostThere => 'Майже готово';

  @override
  String get feedbackYourReference => 'Ваш номер звернення';

  @override
  String get feedbackReferenceNote =>
      'Він є в темі листа. Вкажіть його, якщо писатимете нам про це повідомлення.';

  @override
  String get commonCopy => 'Копіювати';

  @override
  String get commonCopied => 'Скопійовано';

  @override
  String get commonDone => 'Готово';

  @override
  String get commonCancel => 'Скасувати';

  @override
  String get commonNewGame => 'Нова гра';

  @override
  String get gameRestartTitle => 'Почати нову гру?';

  @override
  String get gameRestartBody => 'Поточний прогрес буде втрачено.';

  @override
  String get gameHowToPlay => 'Як грати';

  @override
  String get gameNewGameTooltip => 'Нова гра';

  @override
  String get gameNewPersonalBest => 'Новий особистий рекорд!';

  @override
  String get howToPlayObjective => 'Мета';

  @override
  String get howToPlayTips => 'Поради';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'Судоку';

  @override
  String get game03Name => 'Сапер';

  @override
  String get game04Name => 'Змійка';

  @override
  String get game05Name => 'Падаючі блоки';

  @override
  String get game06Name => 'П’ятнашки';

  @override
  String get game07Name => 'Чотири в ряд';

  @override
  String get game08Name => 'Нонограма';

  @override
  String get game09Name => 'Вгадай слово';

  @override
  String get game10Name => 'Вимкни світло';

  @override
  String get game11Name => 'Зламай код';

  @override
  String get game12Name => 'Заливка';

  @override
  String get game13Name => 'Потоки';

  @override
  String get game14Name => 'Сокобан';

  @override
  String get game15Name => 'Труби';

  @override
  String get game16Name => 'Луна кольорів';

  @override
  String get game17Name => 'Знайди пару';

  @override
  String get game18Name => 'Морський бій';

  @override
  String get game19Name => 'Шибениця';

  @override
  String get game20Name => 'Пошук слів';

  @override
  String get game21Name => 'Міні-кросворд';

  @override
  String get game22Name => 'Вісім плиток';

  @override
  String get game23Name => 'Какуро';

  @override
  String get game24Name => 'Хіторі';

  @override
  String get game25Name => 'Нурікабе';

  @override
  String get game26Name => 'Слізерлінк';

  @override
  String get game27Name => 'Акарі';

  @override
  String get game28Name => 'Намети';

  @override
  String get game29Name => 'Зрізи нонограм';

  @override
  String get game30Name => 'Арифметичні зони';

  @override
  String get game31Name => 'Числові ребуси';

  @override
  String get game32Name => 'Магічний квадрат';

  @override
  String get game33Name => 'Логічні вентилі';

  @override
  String get game34Name => 'Нім';

  @override
  String get game35Name => 'Точки й квадрати';

  @override
  String get game36Name => 'Хрестики-нулики';

  @override
  String get game37Name => 'Гомоку';

  @override
  String get game38Name => 'Реверсі';

  @override
  String get game39Name => 'Шахові задачі';

  @override
  String get game40Name => 'Шашки';

  @override
  String get game41Name => 'Маджонг-пасьянс';

  @override
  String get game42Name => 'Косинка';

  @override
  String get game43Name => 'ФріСел';

  @override
  String get game44Name => 'Пасьянс «Павук»';

  @override
  String get game45Name => 'Манкала';

  @override
  String get game46Name => 'Ханойські вежі';

  @override
  String get game47Name => 'Лабіринт';

  @override
  String get game48Name => 'Найкоротший шлях';

  @override
  String get game49Name => 'Мости';

  @override
  String get game50Name => 'Бінарна головоломка';

  @override
  String get game51Name => 'Загадка Ейнштейна';

  @override
  String get game52Name => 'Зоряна битва';

  @override
  String get game53Name => 'Термометри';

  @override
  String get game54Name => 'Бінайро';

  @override
  String get game55Name => 'Хмарочоси';

  @override
  String get game56Name => 'Футошікі';

  @override
  String get game57Name => 'Хідато';

  @override
  String get game58Name => 'Намбрікс';

  @override
  String get game59Name => 'Калькудоку';

  @override
  String get game60Name => 'Сугуру';

  @override
  String get game61Name => 'Галактики';

  @override
  String get game62Name => 'Інь-Ян';

  @override
  String get game63Name => 'Доміноса';

  @override
  String get game64Name => 'Масю';

  @override
  String get game65Name => 'Струмок';

  @override
  String get game66Name => 'Мотікоро';

  @override
  String get game67Name => 'Шакашака';

  @override
  String get game68Name => 'Блок-пазл';

  @override
  String get game69Name => 'Танграм';

  @override
  String get game70Name => 'Пентаміно';

  @override
  String get game71Name => 'Сортування кольорів';

  @override
  String get game72Name => 'Водне сортування';

  @override
  String get game73Name => 'Сортування кульок';

  @override
  String get game74Name => 'Солітер із фішками';

  @override
  String get game75Name => 'Фішки в ромбі';

  @override
  String get game76Name => 'Затор';

  @override
  String get game77Name => 'Втеча блока';

  @override
  String get game78Name => 'Паркувальний хаос';

  @override
  String get game79Name => 'Логічна мозаїка';

  @override
  String get game80Name => 'Дзеркальний лабіринт';

  @override
  String get game81Name => 'Лазерна скриня';

  @override
  String get game82Name => 'Числовий хрест';

  @override
  String get game83Name => 'Фігурне судоку';

  @override
  String get game84Name => 'Стрілкове судоку';

  @override
  String get game85Name => 'Кілер-судоку';

  @override
  String get game86Name => 'N ферзів';

  @override
  String get game87Name => 'Хід коня';

  @override
  String get game88Name => 'Розфарбуй карту';

  @override
  String get game89Name => 'Шлях Ейлера';

  @override
  String get game90Name => 'Трійки';

  @override
  String get game91Name => 'Гра 24';

  @override
  String get game92Name => 'Цільове число';

  @override
  String get game93Name => 'Вгадай послідовність';

  @override
  String get game94Name => 'Що зайве?';

  @override
  String get game95Name => 'Графічний ключ';

  @override
  String get game96Name => 'Уявне обертання';

  @override
  String get game97Name => 'Тест Струпа';

  @override
  String get game98Name => 'Швидкість реакції';

  @override
  String get game99Name => 'Дешифратор';

  @override
  String get game100Name => 'Ковзний лабіринт';

  @override
  String get categoryArcade => 'Аркада';

  @override
  String get categoryCard => 'Карти';

  @override
  String get categoryChess => 'Шахи';

  @override
  String get categoryCognitive => 'Когнітивні';

  @override
  String get categoryDeduction => 'Дедукція';

  @override
  String get categoryFitting => 'Укладання';

  @override
  String get categoryGraph => 'Графи';

  @override
  String get categoryJumping => 'Стрибки';

  @override
  String get categoryLogic => 'Логіка';

  @override
  String get categoryMatching => 'Пари';

  @override
  String get categoryMath => 'Математика';

  @override
  String get categoryMemory => 'Пам’ять';

  @override
  String get categoryNavigation => 'Навігація';

  @override
  String get categoryNumber => 'Числа';

  @override
  String get categoryOptics => 'Оптика';

  @override
  String get categoryPath => 'Шляхи';

  @override
  String get categoryPattern => 'Закономірності';

  @override
  String get categoryPuzzle => 'Головоломка';

  @override
  String get categoryRotation => 'Обертання';

  @override
  String get categorySliding => 'Пересування';

  @override
  String get categorySorting => 'Сортування';

  @override
  String get categorySpatial => 'Просторові';

  @override
  String get categoryStrategy => 'Стратегія';

  @override
  String get categoryToggle => 'Перемикачі';

  @override
  String get categoryTwoPlayer => 'Для двох';

  @override
  String get categoryWord => 'Слова';

  @override
  String get game01Description => 'Об’єднуйте плитки до 2048.';

  @override
  String get game02Description =>
      'Цифри 1–9 без повторів у рядку, стовпці, квадраті.';

  @override
  String get game03Description => 'Відкривайте клітинки й ставте прапорці.';

  @override
  String get game04Description => 'Їжте, ростіть і не вріжтеся в себе.';

  @override
  String get game05Description => 'Складайте тетроміно й прибирайте лінії.';

  @override
  String get game06Description => 'Розставте плитки 1–15 по порядку.';

  @override
  String get game07Description => 'Кидайте фішки й збирайте 4 в ряд.';

  @override
  String get game08Description => 'Зафарбовуйте клітинки за числами.';

  @override
  String get game09Description => 'Вгадайте слово з 5 букв за 6 спроб.';

  @override
  String get game10Description => 'Перемикайте лампи, доки всі не згаснуть.';

  @override
  String get game11Description => 'Вгадайте таємний код із 4 кольорів.';

  @override
  String get game12Description => 'Захопіть усе поле, обираючи кольори.';

  @override
  String get game13Description =>
      'З’єднуйте кольорові точки, заповнюючи все поле.';

  @override
  String get game14Description => 'Штовхайте ящики на цільові клітинки.';

  @override
  String get game15Description =>
      'Повертайте труби й з’єднайте їх із джерелом.';

  @override
  String get game16Description =>
      'Повторюйте дедалі довшу послідовність кольорів.';

  @override
  String get game17Description => 'Перевертайте карти й шукайте пари.';

  @override
  String get game18Description => 'Потопіть ворожий флот.';

  @override
  String get game19Description =>
      'Вгадайте слово, поки не домалювали шибеника.';

  @override
  String get game20Description => 'Знаходьте приховані слова в сітці букв.';

  @override
  String get game21Description => 'Розгадайте кросворд 5×5.';

  @override
  String get game22Description => 'Розставте 8 плиток по порядку.';

  @override
  String get game23Description =>
      'Вписуйте цифри, щоб суми збіглися з числами.';

  @override
  String get game24Description =>
      'Зафарбуйте клітинки, щоб прибрати повтори чисел.';

  @override
  String get game25Description => 'Розділіть поле на острови й море.';

  @override
  String get game26Description => 'Проведіть одну замкнену петлю за числами.';

  @override
  String get game27Description =>
      'Розставте лампи, щоб освітити всі білі клітинки.';

  @override
  String get game28Description => 'Ставте намети біля дерев, щоб не торкалися.';

  @override
  String get game29Description =>
      'Відновіть фігуру з трьох смугових головоломок.';

  @override
  String get game30Description => 'Заповніть поле за арифметикою зон.';

  @override
  String get game31Description =>
      'Розшифруйте, які цифри ховаються за буквами.';

  @override
  String get game32Description =>
      'Розставте числа так, щоб суми всіх ліній збіглися.';

  @override
  String get game33Description => 'Простежте сигнали крізь AND/OR/NOT.';

  @override
  String get game34Description =>
      'Забирайте предмети з розрахунком і перемагайте.';

  @override
  String get game35Description => 'Замикайте квадрати й набирайте очки.';

  @override
  String get game36Description => 'Зберіть три в ряд.';

  @override
  String get game37Description => 'Першим зберіть 5 у ряд на полі 15×15.';

  @override
  String get game38Description =>
      'Перевертайте фішки суперника й захопіть поле.';

  @override
  String get game39Description => 'Розв’яжіть задачі на мат в 1 і 2 ходи.';

  @override
  String get game40Description => 'Зніміть усі фігури суперника.';

  @override
  String get game41Description => 'Знімайте вільні пари однакових кісток.';

  @override
  String get game42Description => 'Зберіть чотири масті від туза до короля.';

  @override
  String get game43Description =>
      'Зберіть усі карти за допомогою чотирьох комірок.';

  @override
  String get game44Description =>
      'Складайте й прибирайте повні ряди однієї масті.';

  @override
  String get game45Description => 'Сійте камінці й наповнюйте свій склад.';

  @override
  String get game46Description => 'Перенесіть вежу з дисків на інший стрижень.';

  @override
  String get game47Description => 'Пройдіть лабіринт, створений випадково.';

  @override
  String get game48Description =>
      'Дивіться, як BFS і A* шукають найкоротший шлях.';

  @override
  String get game49Description =>
      'З’єднайте острови потрібною кількістю мостів.';

  @override
  String get game50Description => 'Заповніть 0 та 1: порівну й без повторів.';

  @override
  String get game51Description => 'Вирахуйте за підказками, чия рибка.';

  @override
  String get game52Description => 'По 2 зірки в рядку, стовпці та області.';

  @override
  String get game53Description => 'Заповнюйте термометри за числами рядків.';

  @override
  String get game54Description => 'Бінарне поле 6×6 з правилами балансу.';

  @override
  String get game55Description => 'Вписуйте висоти за числами видимості.';

  @override
  String get game56Description => 'Вписуйте цифри за знаками нерівності.';

  @override
  String get game57Description => 'Числа по порядку, сусідні навіть навскоси.';

  @override
  String get game58Description => 'Числа по порядку лише в сусідніх клітинках.';

  @override
  String get game59Description => 'Арифметика в зонах без повторів цифр.';

  @override
  String get game60Description => 'Області 1–N, без однакових поруч.';

  @override
  String get game61Description => 'Створіть симетричні області навколо точок.';

  @override
  String get game62Description =>
      'Чорні й білі клітинки, кожен колір зв’язний.';

  @override
  String get game63Description => 'Знайдіть, як на полі лежать кістки доміно.';

  @override
  String get game64Description => 'Петля за правилами білих і чорних кружків.';

  @override
  String get game65Description => 'Зафарбовуйте так, щоб вода могла текти.';

  @override
  String get game66Description => 'Прямокутні острови з одним числом кожен.';

  @override
  String get game67Description =>
      'Ставте трикутники, щоб вийшли білі прямокутники.';

  @override
  String get game68Description =>
      'Тягніть блоки й заповнюйте лінії на полі 10×10.';

  @override
  String get game69Description => 'Складіть силует із 7 фігур.';

  @override
  String get game70Description => 'Укладіть усі 12 пентаміно в прямокутник.';

  @override
  String get game71Description =>
      'Переливайте, щоб у кожній пробірці був один колір.';

  @override
  String get game72Description => 'Сортуйте пробірки з чотирьох шарів рідини.';

  @override
  String get game73Description => 'Переміщуйте кульки й сортуйте за кольором.';

  @override
  String get game74Description =>
      'Перестрибуйте фішки, щоб лишити одну в центрі.';

  @override
  String get game75Description => 'Солітер із фішками на ромбоподібному полі.';

  @override
  String get game76Description => 'Звільніть червону машину із затору.';

  @override
  String get game77Description => 'Зсуньте блоки й звільніть шлях до виходу.';

  @override
  String get game78Description => 'Виведіть машини з парковки.';

  @override
  String get game79Description => 'Повертайте плитки, щоб краї збігалися.';

  @override
  String get game80Description => 'Ставте дзеркала й спрямуйте лазер на цілі.';

  @override
  String get game81Description =>
      'Вирахуйте дзеркала за входом і виходом променя.';

  @override
  String get game82Description =>
      'Викресліть числа, щоб суми зійшлися без повторів.';

  @override
  String get game83Description => 'Судоку з областями неправильної форми.';

  @override
  String get game84Description => 'Судоку, де сума на стрілці дорівнює колу.';

  @override
  String get game85Description => 'Судоку із сумами в зонах.';

  @override
  String get game86Description =>
      'Розставте N ферзів, щоб вони не били один одного.';

  @override
  String get game87Description => 'Обійдіть конем усі клітинки рівно по разу.';

  @override
  String get game88Description => '4 кольори, і сусіди не бувають однакові.';

  @override
  String get game89Description => 'Обведіть усі лінії раз, не відриваючи пера.';

  @override
  String get game90Description =>
      'Знайдіть 3 карти: ознаки всі однакові чи різні.';

  @override
  String get game91Description => 'З 4 чисел отримайте 24.';

  @override
  String get game92Description => 'З 6 чисел отримайте тризначну ціль.';

  @override
  String get game93Description => 'Передбачте наступне число в послідовності.';

  @override
  String get game94Description => 'Торкніться зайвого предмета.';

  @override
  String get game95Description =>
      'Запам’ятайте й повторіть візерунок із точок.';

  @override
  String get game96Description => 'Знайдіть правильно повернуту фігуру.';

  @override
  String get game97Description => 'Обирайте колір шрифту, а не слово.';

  @override
  String get game98Description => 'Торкніться спалаху якнайшвидше.';

  @override
  String get game99Description => 'Розшифруйте фрази з підмінними буквами.';

  @override
  String get game100Description => 'Котіть кульку лабіринтом свайпами.';

  @override
  String get commonScore => 'Очки';

  @override
  String get commonBest => 'Рекорд';

  @override
  String get commonKeepPlaying => 'Грати далі';

  @override
  String get commonNoMovesLeft => 'Ходів не залишилося';

  @override
  String commonFinalScore(Object score) {
    return 'Підсумковий рахунок: $score';
  }

  @override
  String get commonBoardSize => 'Розмір поля';

  @override
  String get commonDifficulty => 'Складність';

  @override
  String get commonEasy => 'Легко';

  @override
  String get commonMedium => 'Середньо';

  @override
  String get commonHard => 'Складно';

  @override
  String get commonTime => 'Час';

  @override
  String get commonMoves => 'Ходи';

  @override
  String get commonLevel => 'Рівень';

  @override
  String get commonPause => 'Пауза';

  @override
  String get commonPlay => 'Грати';

  @override
  String get commonStart => 'Почати';

  @override
  String get commonGameOver => 'Гру закінчено';

  @override
  String get commonYouWin => 'Ви перемогли!';

  @override
  String get commonDrawBoardFull => 'Нічия — поле заповнене';

  @override
  String commonCellAt(Object row, Object col) {
    return 'Рядок $row, стовпець $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'пусто';

  @override
  String commonSolvedInTime(Object time) {
    return 'Розв’язано за $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Розв’язано за $count ходу',
      many: 'Розв’язано за $count ходів',
      few: 'Розв’язано за $count ходи',
      one: 'Розв’язано за $count хід',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'Показати підказку';

  @override
  String get commonRetryPuzzle => 'Спробувати ще раз';

  @override
  String get commonErase => 'Стерти';

  @override
  String get commonDelete => 'Видалити';

  @override
  String get commonYou => 'Ви';

  @override
  String get commonAi => 'ШІ';

  @override
  String get commonAiDifficulty => 'Складність ШІ';

  @override
  String get commonAiThinking => 'ШІ думає…';

  @override
  String get commonTapNewGame => 'Торкніться «Нова гра», щоб зіграти знову.';

  @override
  String get commonMistakes => 'Помилки';

  @override
  String get commonSolved => 'Розв’язано';

  @override
  String get commonStreak => 'Серія';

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
    return '$size×$size — легше';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — складніше';
  }

  @override
  String get g01Objective => 'Об’єднуйте плитки, щоб отримати плитку 2048.';

  @override
  String get g01Rule1 =>
      'Проведіть пальцем (або натисніть стрілки), щоб зсунути всі плитки в один бік.';

  @override
  String get g01Rule2 =>
      'Дві плитки з однаковим числом зливаються в одну з подвоєним.';

  @override
  String get g01Rule3 =>
      'Після кожного ходу, що змінив поле, з’являється нова двійка або четвірка.';

  @override
  String get g01Rule4 =>
      'Гра закінчується, коли поле заповнене й нічого об’єднати.';

  @override
  String get g01Tip1 =>
      'Тримайте найбільшу плитку в кутку й будуйте ряд до неї.';

  @override
  String get g01Tip2 =>
      'Не проводьте в бік, який відсуне найбільшу плитку з кутка.';

  @override
  String g01Reached(Object tile) {
    return 'Ви отримали $tile!';
  }

  @override
  String get g01KeepGoing => 'Грайте далі заради більшого рахунку.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size до $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size до $target — складніше';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size до $target — просторіше';
  }

  @override
  String get g01Footer => 'Проведіть пальцем, щоб рухати плитки.';

  @override
  String get g02Objective =>
      'Заповніть порожні клітинки так, щоб у кожному рядку, стовпці та квадраті 3×3 цифри від 1 до 9 були рівно по разу.';

  @override
  String get g02Rule1 =>
      'Торкніться клітинки, щоб вибрати її, а потім цифри, щоб вписати.';

  @override
  String get g02Rule2 =>
      'Торкніться тієї ж цифри ще раз або клавіші стирання, щоб очистити клітинку.';

  @override
  String get g02Rule3 => 'Початкові підказки виділені жирним і не змінюються.';

  @override
  String get g02Rule4 =>
      'Повторені цифри підсвічуються, щоб помилки було легко помітити.';

  @override
  String get g02Tip1 =>
      'Шукайте рядки, стовпці чи квадрати, де вже є вісім цифр.';

  @override
  String get g02Tip2 =>
      'Якщо застрягли, візьміть підказку: вона правильно заповнить одну клітинку.';

  @override
  String get g02RevealCell => 'Відкрити клітинку';

  @override
  String g02CellsLeft(Object count) {
    return 'Залишилося: $count';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Використано $count підказки — для рекорду грайте без підказок.',
      many: 'Використано $count підказок — для рекорду грайте без підказок.',
      few: 'Використано $count підказки — для рекорду грайте без підказок.',
      one: 'Використано $count підказку — для рекорду грайте без підказок.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => 'Відкрийте всі клітинки, під якими немає міни.';

  @override
  String get g03Rule1 =>
      'Торкніться клітинки, щоб відкрити її. Перший дотик завжди безпечний.';

  @override
  String get g03Rule2 => 'Число показує, скільки мін межує з цією клітинкою.';

  @override
  String get g03Rule3 =>
      'Утримуйте клітинку, щоб поставити прапорець на ймовірну міну.';

  @override
  String get g03Rule4 =>
      'Торкніться відкритого числа, усі міни якого позначені, щоб відкрити решту.';

  @override
  String get g03Rule5 => 'Відкриєте міну — раунд завершиться.';

  @override
  String get g03Tip1 =>
      'Починайте з середини: перший хід завжди відкриває цілу ділянку.';

  @override
  String get g03Tip2 =>
      'Якщо «1» торкається лише однієї закритої клітинки, там міна.';

  @override
  String g03ClearedIn(Object time) {
    return 'Очищено за $time';
  }

  @override
  String get g03HitMine => 'Ви натрапили на міну';

  @override
  String get g03MinesShown => 'Решту мін показано червоним.';

  @override
  String get g03Mines => 'Міни';

  @override
  String get g03Reveal => 'Відкрити';

  @override
  String get g03Flag => 'Прапорець';

  @override
  String get g03Flagged => 'з прапорцем';

  @override
  String get g03Hidden => 'закрита';

  @override
  String get g03Mine => 'міна';

  @override
  String get g04Objective => 'З’їжте якомога більше їжі й не розбийтеся.';

  @override
  String get g04Rule1 => 'Керуйте змійкою свайпами або клавішами зі стрілками.';

  @override
  String get g04Rule2 => 'Кожна їжа дає 10 очок і подовжує змійку.';

  @override
  String get g04Rule3 => 'Що довша змійка, то вона швидша.';

  @override
  String get g04Rule4 => 'Удар об стіну чи власне тіло завершує забіг.';

  @override
  String get g04Tip1 =>
      'За власним хвостом можна безпечно йти — він відсувається.';

  @override
  String get g04Tip2 =>
      'Спочатку тримайтеся країв, залишаючи середину вільною.';

  @override
  String get g04Perfect => 'Ідеальний забіг — ви заповнили все поле!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'Довжина $length · Очки $score';
  }

  @override
  String get g04Length => 'Довжина';

  @override
  String get g04FooterRunning => 'Свайп — щоб кермувати.';

  @override
  String get g04FooterIdle => 'Проведіть пальцем або натисніть «Грати».';

  @override
  String get g05Objective =>
      'Прибирайте якомога більше ліній, поки стос не дістав верху.';

  @override
  String get g05Rule1 =>
      'Проведіть ліворуч чи праворуч, щоб рухати фігуру; торкніться, щоб повернути.';

  @override
  String get g05Rule2 => 'Проведіть униз, щоб миттєво скинути фігуру.';

  @override
  String get g05Rule3 =>
      'Заповніть увесь рядок, щоб прибрати його й отримати очки.';

  @override
  String get g05Rule4 => 'Кілька рядків одночасно дають значно більше очок.';

  @override
  String get g05Rule5 =>
      'Кожні десять ліній рівень зростає, а фігури падають швидше.';

  @override
  String get g05Tip1 => 'Блідий контур показує, куди впаде фігура.';

  @override
  String get g05Tip2 =>
      'Відкладіть фігуру, якій поки нема місця, і поверніть її пізніше.';

  @override
  String get g05Tip3 =>
      'Лишайте один стовпець вільним для довгої фігури, щоб прибрати чотири лінії разом.';

  @override
  String get g05Lines => 'Лінії';

  @override
  String get g05ToppedOut => 'Стос дістав верху';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return 'Лінії: $lines · Рівень: $level';
  }

  @override
  String get g05FieldRunning =>
      'Ігрове поле. Торкніться — повернути; проведіть — рухати чи скинути.';

  @override
  String get g05FieldIdle => 'Ігрове поле. Торкніться, щоб почати.';

  @override
  String get g05Hold => 'Запас';

  @override
  String get g05Next => 'Далі';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: пусто';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: фігура $piece';
  }

  @override
  String get g05MoveLeft => 'Ліворуч';

  @override
  String get g05Rotate => 'Повернути';

  @override
  String get g05HardDrop => 'Скинути';

  @override
  String get g05MoveRight => 'Праворуч';

  @override
  String get g06Objective =>
      'Пересувайте плитки, доки вони не стануть від 1 до 15, а порожнє місце — в кінці.';

  @override
  String get g06Rule1 =>
      'Торкніться будь-якої плитки в одному рядку чи стовпці з порожнім місцем.';

  @override
  String get g06Rule2 =>
      'Весь відрізок рядка чи стовпця між плиткою й прогалиною зсувається одразу.';

  @override
  String get g06Rule3 => 'Плитки на своїх місцях підсвічені.';

  @override
  String get g06Tip1 =>
      'Спершу зберіть верхній рядок, потім лівий стовпець і рухайтеся всередину.';

  @override
  String get g06Tip2 => 'Кожну роздачу гарантовано можна розв’язати.';

  @override
  String get g06Placed => 'На місці';

  @override
  String get g06Footer => 'Торкніться піднятої плитки, щоб зсунути.';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return 'Плитка $value, рядок $row, стовпець $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return 'Плитка $value, рядок $row, стовпець $col, можна рухати';
  }

  @override
  String get g07Objective => 'Зберіть чотири свої фішки в ряд раніше за ШІ.';

  @override
  String get g07Rule1 => 'Торкніться стовпця, щоб кинути в нього фішку.';

  @override
  String get g07Rule2 => 'Фішки складаються знизу вгору.';

  @override
  String get g07Rule3 =>
      'Чотири в ряд перемагають — по горизонталі, вертикалі чи діагоналі.';

  @override
  String get g07Rule4 => 'Якщо поле заповнилося без лінії — нічия.';

  @override
  String get g07Tip1 =>
      'Центральний стовпець бере участь у найбільшій кількості виграшних ліній.';

  @override
  String get g07Tip2 => 'Шукайте хід, що дає одразу дві загрози.';

  @override
  String get g07FourInRow => 'Чотири в ряд.';

  @override
  String get g07AiWins => 'ШІ переміг';

  @override
  String get g07TryCentre => 'Наступного разу спробуйте центр.';

  @override
  String get g07YourTurn => 'Ваш хід — торкніться стовпця, щоб кинути фішку.';

  @override
  String g07ColumnDrop(Object col) {
    return 'Стовпець $col, торкніться, щоб кинути';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'Стовпець $col, заповнений';
  }

  @override
  String get g08Objective =>
      'Зафарбуйте клітинки, які утворюють прихований малюнок.';

  @override
  String get g08Rule1 =>
      'Числа біля рядка чи стовпця по черзі вказують довжини груп зафарбованих клітинок.';

  @override
  String get g08Rule2 =>
      'Підказка «3 1» означає: три зафарбовані, щонайменше один пропуск, потім одна.';

  @override
  String get g08Rule3 =>
      'Торкніться клітинки, щоб зафарбувати; ще раз — щоб очистити.';

  @override
  String get g08Rule4 =>
      'У режимі хрестиків позначайте клітинки, які точно порожні.';

  @override
  String get g08Rule5 => 'Підказка блідне, коли лінія їй відповідає.';

  @override
  String get g08Tip1 =>
      'Починайте з найбільших чисел — для них найменше варіантів.';

  @override
  String get g08Tip2 =>
      'Кожну головоломку можна розв’язати логікою; вгадувати не треба.';

  @override
  String get g08ClearMarks => 'Стерти позначки';

  @override
  String get g08Left => 'Лишилося';

  @override
  String get g08Complete => 'Малюнок готовий!';

  @override
  String get g08NoMistakes => 'Розв’язано без жодної помилки.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count помилки на шляху.',
      many: '$count помилок на шляху.',
      few: '$count помилки на шляху.',
      one: '$count помилка на шляху.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'Фарба';

  @override
  String get g08Cross => 'Хрестик';

  @override
  String get g08Filled => 'зафарбовано';

  @override
  String get g08Crossed => 'перекреслено';

  @override
  String get g09Objective =>
      'Вгадайте приховане слово з п’яти букв за шість спроб.';

  @override
  String get g09Rule1 =>
      'Введіть слово з п’яти букв і натисніть Enter, щоб перевірити.';

  @override
  String get g09Rule2 =>
      'Зелена плитка: буква правильна й стоїть на своєму місці.';

  @override
  String get g09Rule3 => 'Жовта плитка: буква є в слові, але в іншому місці.';

  @override
  String get g09Rule4 => 'Сіра плитка: цієї букви в слові немає.';

  @override
  String get g09Rule5 =>
      'Клавіатура зафарбовується, коли ви дізнаєтеся про кожну букву.';

  @override
  String get g09Rule6 =>
      'Складний режим (вогник, до першої спроби): усі отримані підказки обов’язкові — зелені букви лишаються на місці, жовті мають бути в слові.';

  @override
  String get g09Tip1 =>
      'Починайте зі слова, багатого на голосні та часті приголосні.';

  @override
  String get g09Tip2 =>
      'Повторена буква отримує стільки позначок, скільки разів вона є у відповіді.';

  @override
  String get g09HardOn => 'Складний режим: підказки обов’язкові';

  @override
  String get g09HardOff => 'Складний режим вимкнено';

  @override
  String get g09TooShort => 'Замало букв';

  @override
  String get g09NotAWord => 'Такого слова немає у списку';

  @override
  String get g09RoundOver => 'Раунд закінчено';

  @override
  String get g09UseHints => 'Врахуйте підказки';

  @override
  String g09MustPlace(Object position, Object letter) {
    return 'Буква $position має бути $letter.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'У слові має бути буква $letter.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Відгадано за $count спроби',
      many: 'Відгадано за $count спроб',
      few: 'Відгадано за $count спроби',
      one: 'Відгадано за $count спробу',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'Серія: $count';
  }

  @override
  String get g09NextWord => 'Наступне слово';

  @override
  String g09WordWas(Object word) {
    return 'Загадане слово: $word';
  }

  @override
  String get g09StreakReset => 'Вашу серію обнулено.';

  @override
  String get g09TryAnother => 'Ще слово';

  @override
  String get g09HardModeOnTooltip => 'Складний режим увімкнено';

  @override
  String get g09HardModeTooltip => 'Складний режим (до першої спроби)';

  @override
  String get g09Tries => 'Спроби';

  @override
  String get g09Correct => 'правильно';

  @override
  String get g09WrongPlace => 'не на місці';

  @override
  String get g09NotInWord => 'немає в слові';

  @override
  String get g09NotSubmitted => 'не надіслано';

  @override
  String get g09Enter => 'ENTER';

  @override
  String get g10Objective => 'Вимкніть усі лампи.';

  @override
  String get g10Rule1 => 'Дотик перемикає лампу та чотири сусідні.';

  @override
  String get g10Rule2 => 'Сусіди по діагоналі не змінюються.';

  @override
  String get g10Rule3 => 'Повторне натискання тієї ж лампи скасовує дію.';

  @override
  String get g10Rule4 => 'Кожну роздану головоломку можна розв’язати.';

  @override
  String get g10Tip1 =>
      'Рухайтеся згори вниз: гасіть верхній ряд, натискаючи лампи в ряду під ним.';

  @override
  String get g10Tip2 =>
      'Порядок неважливий — лише те, які лампи ви натискаєте і скільки разів.';

  @override
  String get g10Lit => 'Горить';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Усе згасло за $count ходу',
      many: 'Усе згасло за $count ходів',
      few: 'Усе згасло за $count ходи',
      one: 'Усе згасло за $count хід',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'Торкніться лампи: перемкнуться вона й сусідні.';

  @override
  String get g10On => 'увімк.';

  @override
  String get g10Off => 'вимк.';

  @override
  String get commonColorBlue => 'Синій';

  @override
  String get commonColorYellow => 'Жовтий';

  @override
  String get commonColorGreen => 'Зелений';

  @override
  String get commonColorRed => 'Червоний';

  @override
  String get commonColorPurple => 'Фіолетовий';

  @override
  String get commonColorCyan => 'Блакитний';

  @override
  String get commonColorPink => 'Рожевий';

  @override
  String get commonColorOrange => 'Помаранчевий';

  @override
  String get commonColorLime => 'Салатовий';

  @override
  String get commonColorNavy => 'Темно-синій';

  @override
  String get commonNormal => 'Звичайний';

  @override
  String get commonUndo => 'Відмінити';

  @override
  String get commonRestart => 'Спочатку';

  @override
  String get commonNewPuzzle => 'Нова головоломка';

  @override
  String get commonNextPuzzle => 'Наступна головоломка';

  @override
  String get commonNextLevel => 'Наступний рівень';

  @override
  String get commonPlayAgain => 'Грати знову';

  @override
  String get commonChooseLevel => 'Обрати рівень';

  @override
  String get commonPairs => 'Пари';

  @override
  String get commonFound => 'Знайдено';

  @override
  String get commonWins => 'Перемоги';

  @override
  String commonBestTime(Object time) {
    return 'Найкращий час: $time';
  }

  @override
  String get commonOutOfMoves => 'Ходи скінчилися';

  @override
  String get commonDirUp => 'вгору';

  @override
  String get commonDirDown => 'вниз';

  @override
  String get commonDirLeft => 'ліворуч';

  @override
  String get commonDirRight => 'праворуч';

  @override
  String get g11Objective =>
      'Розгадайте прихований код із чотирьох кольорів за десять спроб.';

  @override
  String get g11Rule1 =>
      'Торкніться комірки, щоб вибрати її, а потім кольору, щоб поставити.';

  @override
  String get g11Rule2 => 'Надішліть, коли всі чотири комірки заповнені.';

  @override
  String get g11Rule3 =>
      'Зафарбований кружок: колір правильний і на своєму місці.';

  @override
  String get g11Rule4 =>
      'Порожній кружок: колір правильний, але не на тому місці.';

  @override
  String get g11Rule5 =>
      'Порядок кружків не показує, якої комірки вони стосуються.';

  @override
  String get g11Tip1 =>
      'Спершу з’ясуйте, які кольори взагалі є, а потім розставляйте їх.';

  @override
  String get g11Tip2 =>
      'Підказка пропонує спробу, що узгоджується з усім, що вам відомо.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · кольорів: $colors';
  }

  @override
  String get g11SuggestGuess => 'Підказати спробу';

  @override
  String get g11Tries => 'Спроби';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Зламано за $count спроби',
      many: 'Зламано за $count спроб',
      few: 'Зламано за $count спроби',
      one: 'Зламано за $count спробу',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'Спроби скінчилися';

  @override
  String g11CodeWas(Object code) {
    return 'Код був $code.';
  }

  @override
  String get g11EmptySlot => 'Порожня комірка';

  @override
  String get g11FilledSlot => 'Заповнена комірка';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return 'Точно: $exact, не на місці: $misplaced';
  }

  @override
  String get g11Submit => 'Перевірити';

  @override
  String get g12Objective =>
      'Залийте все поле одним кольором, поки не скінчилися ходи.';

  @override
  String get g12Rule1 => 'Ваша область починається у верхньому лівому куті.';

  @override
  String get g12Rule2 => 'Оберіть колір, щоб перефарбувати всю свою область.';

  @override
  String get g12Rule3 =>
      'Усі дотичні клітинки цього кольору приєднуються до області.';

  @override
  String get g12Rule4 =>
      'Клітинки з’єднуються лише по вертикалі та горизонталі — ніколи по діагоналі.';

  @override
  String get g12Tip1 => 'Кожен зразок показує, скільки клітинок він вам дасть.';

  @override
  String get g12Tip2 =>
      'Найбільший приріст зараз не завжди найкращий хід надалі.';

  @override
  String get g12PlayBestMove => 'Зробити найкращий хід';

  @override
  String get g12Claimed => 'Захоплено';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залито за $count ходу',
      many: 'Залито за $count ходів',
      few: 'Залито за $count ходи',
      one: 'Залито за $count хід',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return 'У запасі: $count.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return 'Захоплено $percent%.';
  }

  @override
  String get g12CurrentColour => 'Поточний колір';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Додасть $count клітинки',
      many: 'Додасть $count клітинок',
      few: 'Додасть $count клітинки',
      one: 'Додасть $count клітинку',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective =>
      'З’єднайте кожну пару однакових точок і заповніть усі клітинки.';

  @override
  String get g13Rule1 =>
      'Тягніть від однієї точки до її пари, щоб провести трубу.';

  @override
  String get g13Rule2 =>
      'Труби не перетинаються: проведена поверх іншої обрізає її.';

  @override
  String get g13Rule3 => 'Тягніть назад уздовж труби, щоб прибрати її частину.';

  @override
  String get g13Rule4 =>
      'Головоломку розв’язано, лише коли заповнені всі клітинки.';

  @override
  String get g13Tip1 =>
      'Починайте з точок у кутах і біля країв — у них менше шляхів.';

  @override
  String get g13Tip2 =>
      'Якщо до клітинки дістатися може лише один колір, він мусить її зайняти.';

  @override
  String get g13ClearAll => 'Прибрати всі труби';

  @override
  String get g13Filled => 'Заповнено';

  @override
  String get g13Won => 'Усі труби з’єднано';

  @override
  String g13WonDetail(Object count) {
    return 'Поле заповнено кольорами: $count.';
  }

  @override
  String get g13Hint => 'Тягніть від точки до її пари.';

  @override
  String get g14Objective =>
      'Заштовхайте кожен ящик на позначену цільову клітинку.';

  @override
  String get g14Rule1 => 'Ходіть свайпами або клавішами зі стрілками.';

  @override
  String get g14Rule2 => 'Ідучи на ящик, ви зсуваєте його на одну клітинку.';

  @override
  String get g14Rule3 =>
      'Ящики можна лише штовхати, не тягнути, і лише по одному.';

  @override
  String get g14Rule4 =>
      'Ящик зі стінами з двох суміжних боків уже ніколи не зрушити.';

  @override
  String get g14Tip1 =>
      'Ящик, заштовханий у куток, застрягає; гра вас попередить.';

  @override
  String get g14Tip2 =>
      'Сміливо відміняйте ходи — планувати краще, ніж вгадувати.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Рівень пройдено за $count ходу',
      many: 'Рівень пройдено за $count ходів',
      few: 'Рівень пройдено за $count ходи',
      one: 'Рівень пройдено за $count хід',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count поштовху.',
      many: '$count поштовхів.',
      few: '$count поштовхи.',
      one: '$count поштовх.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'Ящик застряг у кутку';

  @override
  String get g14StuckDetail => 'Відмініть хід або почніть рівень знову.';

  @override
  String get g14Boxes => 'Ящики';

  @override
  String get g14Done => 'Готово';

  @override
  String get g14Wall => 'стіна';

  @override
  String get g14You => 'ви';

  @override
  String get g14YouOnGoal => 'ви на цілі';

  @override
  String get g14Box => 'ящик';

  @override
  String get g14BoxOnGoal => 'ящик на цілі';

  @override
  String get g14Goal => 'ціль';

  @override
  String get g14Floor => 'підлога';

  @override
  String get g14LevelFirstSteps => 'Перші кроки';

  @override
  String get g14LevelTwoBoxes => 'Два ящики';

  @override
  String get g14LevelCornerStore => 'Крамничка на розі';

  @override
  String get g14LevelSideBySide => 'Пліч-о-пліч';

  @override
  String get g14LevelCorridor => 'Коридор';

  @override
  String get g14LevelCrossing => 'Перехрестя';

  @override
  String get g14LevelThreeInARow => 'Три в ряд';

  @override
  String get g14LevelAroundTheBlock => 'Довкола кварталу';

  @override
  String get g14LevelPantry => 'Комора';

  @override
  String get g14LevelZigZag => 'Зигзаг';

  @override
  String get g14LevelFourCorners => 'Чотири кути';

  @override
  String get g14LevelWarehouse => 'Склад';

  @override
  String get g15Objective =>
      'Поверніть труби так, щоб кожна плитка була з’єднана з джерелом.';

  @override
  String get g15Rule1 =>
      'Торкніться плитки, щоб повернути її на чверть оберту за годинниковою стрілкою.';

  @override
  String get g15Rule2 => 'Вода тече з верхнього лівого кута.';

  @override
  String get g15Rule3 => 'Наповнені труби підсвічені, сухі лишаються тьмяними.';

  @override
  String get g15Rule4 =>
      'Розв’язано, коли вода дійшла до кожної плитки і немає відкритих кінців.';

  @override
  String get g15Tip1 => 'Рухайтеся від джерела: плитка з водою вже на місці.';

  @override
  String get g15Tip2 =>
      'Кутові та крайні плитки мають менше правильних положень.';

  @override
  String get g15FixTile => 'Виправити плитку';

  @override
  String get g15Turns => 'Повороти';

  @override
  String get g15Fed => 'З водою';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Мережу зібрано за $count повороту',
      many: 'Мережу зібрано за $count поворотів',
      few: 'Мережу зібрано за $count повороти',
      one: 'Мережу зібрано за $count поворот',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'Торкніться плитки, щоб повернути.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'відкриті боки: $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'джерело, відкриті боки: $sides, $state';
  }

  @override
  String get g15Flowing => 'з водою';

  @override
  String get g15Dry => 'суха';

  @override
  String get g16Objective =>
      'Повторюйте послідовність кольорів. Щораунду вона довшає на один.';

  @override
  String get g16Rule1 => 'Дивіться, як по черзі загоряються кнопки.';

  @override
  String get g16Rule2 => 'Торкніться їх у тому ж порядку.';

  @override
  String get g16Rule3 => 'Одна помилка завершує забіг.';

  @override
  String get g16Rule4 => 'Кожні п’ять раундів темп прискорюється.';

  @override
  String get g16Tip1 =>
      'Називайте кольори вголос — звук запам’ятати легше, ніж картинку.';

  @override
  String get g16Tip2 =>
      'Діліть довгі послідовності на пари, а не запам’ятовуйте списком.';

  @override
  String get g16PressStart => 'Натисніть «Почати»';

  @override
  String get g16Watch => 'Дивіться на послідовність…';

  @override
  String g16YourTurn(Object count) {
    return 'Ваш хід — залишилося: $count';
  }

  @override
  String g16Reached(Object level) {
    return 'Ви дійшли до рівня $level';
  }

  @override
  String g16Lit(Object color) {
    return '$color, світиться';
  }

  @override
  String get g17Objective => 'Знайдіть усі пари за якомога менше ходів.';

  @override
  String get g17Rule1 => 'Торкніться карти, щоб відкрити її.';

  @override
  String get g17Rule2 => 'Відкрийте дві: однакові лишаються відкритими.';

  @override
  String get g17Rule3 => 'Якщо не збігаються, обидві перевертаються назад.';

  @override
  String get g17Rule4 => 'Хід — це пара відкритих карт.';

  @override
  String get g17Tip1 =>
      'Беріть по кутку за раз: місце запам’ятати легше, ніж символ.';

  @override
  String get g17Tip2 => 'Відкривши нову карту, назвіть, що це і де вона.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Усі пари знайдено за $count ходу · $time',
      many: 'Усі пари знайдено за $count ходів · $time',
      few: 'Усі пари знайдено за $count ходи · $time',
      one: 'Усі пари знайдено за $count хід · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'Нова роздача';

  @override
  String get g17Hint => 'Торкніться двох карт, щоб знайти пару.';

  @override
  String get g17Matched => 'знайдена пара';

  @override
  String get g17FaceUp => 'відкрита';

  @override
  String get g17FaceDown => 'закрита';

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
      'Потопіть усі п’ять ворожих кораблів раніше, ніж комп’ютер ваші.';

  @override
  String get g18Rule1 => 'Торкніться клітинки на полі ворога, щоб вистрілити.';

  @override
  String get g18Rule2 => 'Червона клітинка — влучання, бліда крапка — промах.';

  @override
  String get g18Rule3 => 'Довжина кораблів: 5, 4, 3, 3 і 2 клітинки.';

  @override
  String get g18Rule4 =>
      'Після кожного вашого пострілу стріляє комп’ютер. Влучність обирається в меню: легко — навмання, звичайно — шукає біля влучань, складно — цілить туди, де ще можуть бути ваші кораблі.';

  @override
  String get g18Tip1 =>
      'Стріляйте по діагональній сітці — жоден корабель не сховається.';

  @override
  String get g18Tip2 =>
      'Влучивши, перевіряйте рядок і стовпець, щоб знайти решту.';

  @override
  String get g18FirstShot => 'Зробіть перший постріл.';

  @override
  String get g18YouSank => 'Ви потопили ворожий корабель!';

  @override
  String get g18Hit => 'Влучили!';

  @override
  String get g18Miss => 'Промах.';

  @override
  String g18TheySank(Object event) {
    return '$event Ворог потопив ваш корабель.';
  }

  @override
  String get g18Opponent => 'Суперник';

  @override
  String get g18AiEasy => 'Легко — стріляє навмання';

  @override
  String get g18AiNormal => 'Звичайно — полює біля влучань';

  @override
  String get g18AiHard => 'Складно — цілить, де є місце кораблям';

  @override
  String get g18Shots => 'Постріли';

  @override
  String get g18Enemy => 'Ворог';

  @override
  String get g18Yours => 'Ваші';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ворожий флот знищено за $count пострілу',
      many: 'Ворожий флот знищено за $count пострілів',
      few: 'Ворожий флот знищено за $count постріли',
      one: 'Ворожий флот знищено за $count постріл',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'Ваш флот потоплено';

  @override
  String get g18NewBattle => 'Новий бій';

  @override
  String get g18EnemyWaters => 'Ворожі води';

  @override
  String get g18TapToFire => 'Торкніться — вогонь';

  @override
  String get g18YourFleet => 'Ваш флот';

  @override
  String get g18IncomingFire => 'Вогонь ворога';

  @override
  String get g18HitCell => 'влучання';

  @override
  String g18HitSunk(Object ship) {
    return 'влучання, потоплено: $ship';
  }

  @override
  String get g18MissCell => 'промах';

  @override
  String get g18Unknown => 'невідомо';

  @override
  String get g18Carrier => 'Авіаносець';

  @override
  String get g18Battleship => 'Лінкор';

  @override
  String get g18Cruiser => 'Крейсер';

  @override
  String get g18Submarine => 'Субмарина';

  @override
  String get g18Destroyer => 'Есмінець';

  @override
  String get g19Objective => 'Вгадайте приховане слово по одній букві.';

  @override
  String get g19Rule1 => 'Торкніться букви, щоб назвати її.';

  @override
  String get g19Rule2 => 'Правильні букви відкриваються всюди, де вони є.';

  @override
  String get g19Rule3 => 'Кожна хибна буква домальовує ще частину фігурки.';

  @override
  String get g19Rule4 => 'Шість помилок — і раунд програно.';

  @override
  String get g19Tip1 => 'Починайте з голосних: вони є в кожному слові.';

  @override
  String get g19Tip2 => 'Категорія — справжня підказка, вона звужує вибір.';

  @override
  String get g19WordLength => 'Довжина слова';

  @override
  String get g19AnyLength => 'Будь-яка довжина';

  @override
  String get g19Easy => 'Легко — 8 букв і більше';

  @override
  String get g19Medium => 'Середньо — 7 букв';

  @override
  String get g19Hard => 'Складно — 6 букв і менше';

  @override
  String get g19Lives => 'Життя';

  @override
  String g19YouGot(Object word) {
    return 'Ви відгадали «$word»';
  }

  @override
  String g19WordWas(Object word) {
    return 'Загадане слово: «$word»';
  }

  @override
  String get g19NextWord => 'Наступне слово';

  @override
  String g19WordLabel(Object letters) {
    return 'Слово: $letters';
  }

  @override
  String get g19Blank => 'пусто';

  @override
  String get g19NotTried => 'не названа';

  @override
  String get g19Correct => 'правильна';

  @override
  String get g19Wrong => 'неправильна';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return 'Помилок: $count з $max';
  }

  @override
  String get g19TopicAnimals => 'Тварини';

  @override
  String get g19TopicFood => 'Їжа та напої';

  @override
  String get g19TopicPlaces => 'Місця';

  @override
  String get g19TopicScience => 'Наука';

  @override
  String get g19TopicSport => 'Спорт та ігри';

  @override
  String get g19TopicArt => 'Музика й мистецтво';

  @override
  String get g19TopicEveryday => 'Побут';

  @override
  String get g20Objective => 'Знайдіть усі приховані слова в сітці букв.';

  @override
  String get g20Rule1 =>
      'Слова йдуть у будь-якому напрямку, навіть назад і по діагоналі, — крім легкого рівня, де лише зліва направо чи згори вниз.';

  @override
  String get g20Rule2 =>
      'Оберіть у меню: легко (10×10), звичайно (12×12) або складно (14×14).';

  @override
  String get g20Rule3 =>
      'Проведіть від першої букви до останньої, щоб позначити слово.';

  @override
  String get g20Rule4 =>
      'Знайдені слова підсвічуються й викреслюються зі списку.';

  @override
  String get g20Rule5 => 'Головоломку розв’язано, коли знайдено всі слова.';

  @override
  String get g20Tip1 => 'Спершу шукайте рідкісні букви — так швидше.';

  @override
  String get g20Tip2 => 'Перевіряйте діагоналі: їх найлегше пропустити.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size, слів: $count';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size, слів: $count, лише вперед';
  }

  @override
  String g20Won(Object time) {
    return 'Усі слова знайдено за $time';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, знайдено';
  }

  @override
  String get commonConflict => 'конфлікт';

  @override
  String commonDigit(Object digit) {
    return 'Цифра $digit';
  }

  @override
  String get commonNewBoard => 'Нове поле';

  @override
  String get commonNeeded => 'Потрібно';

  @override
  String get commonFilled => 'Заповнено';

  @override
  String get commonUndecided => 'не визначено';

  @override
  String get commonCrossed => 'перекреслено';

  @override
  String get commonTarget => 'Ціль';

  @override
  String get g22Objective =>
      'Пересувайте плитки, доки не стануть від 1 до 8, а порожнє місце — в кінці.';

  @override
  String get g22Rule1 =>
      'Торкніться плитки біля прогалини, щоб зсунути її туди.';

  @override
  String get g22Rule2 => 'Дальші плитки в рядку чи стовпці зсуваються групою.';

  @override
  String get g22Rule3 => 'Кожну роздачу гарантовано можна розв’язати.';

  @override
  String get g22Tip1 =>
      'Спершу верхній рядок, потім лівий стовпець — далі залишиться головоломка 2×2.';

  @override
  String get g22Tip2 =>
      'Ціль показує найменшу можливу кількість ходів від вашої стартової позиції.';

  @override
  String get g22Perfect => 'Ідеально — мінімальна кількість ходів';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Розв’язано за $count ходу (найменше можливо: $best)',
      many: 'Розв’язано за $count ходів (найменше можливо: $best)',
      few: 'Розв’язано за $count ходи (найменше можливо: $best)',
      one: 'Розв’язано за $count хід (найменше можливо: $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'Торкніться плитки біля прогалини.';

  @override
  String get g22Gap => 'Прогалина';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'Плитка $value, рядок $row, стовпець $col';
  }

  @override
  String get g22InPlace => 'на місці';

  @override
  String get g22CanMove => 'можна рухати';

  @override
  String get g23Objective =>
      'Заповніть білі клітинки цифрами 1–9 так, щоб кожен відрізок давав свою суму.';

  @override
  String get g23Rule1 => 'Число над діагоналлю — сума відрізка праворуч.';

  @override
  String get g23Rule2 => 'Число під діагоналлю — сума відрізка під ним.';

  @override
  String get g23Rule3 => 'Цифри в межах одного відрізка не повторюються.';

  @override
  String get g23Rule4 => 'Торкніться клітинки, а потім цифри, щоб вписати її.';

  @override
  String get g23Tip1 =>
      'Починайте з коротких відрізків із крайніми сумами: 3 на дві клітинки — це лише 1 і 2.';

  @override
  String get g23Tip2 =>
      'Клітинка на перетині двох відрізків має два обмеження — починайте з неї.';

  @override
  String get g23Reveal => 'Показати відповідь';

  @override
  String get g23Boards => 'Поля';

  @override
  String get g23Won => 'Усі суми сходяться';

  @override
  String get g23Block => 'Блок';

  @override
  String g23Clue(Object parts) {
    return 'Підказка: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'вниз $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'праворуч $sum';
  }

  @override
  String get g24Objective =>
      'Зафарбуйте клітинки так, щоб у жодному рядку чи стовпці числа не повторювалися.';

  @override
  String get g24Rule1 =>
      'Один дотик зафарбовує клітинку, другий обводить кружком, третій очищає.';

  @override
  String get g24Rule2 =>
      'Зафарбовані клітинки не можуть мати спільної сторони.';

  @override
  String get g24Rule3 =>
      'Усі незафарбовані клітинки мають лишатися однією зв’язаною областю.';

  @override
  String get g24Rule4 => 'Зафарбовувати варто лише числа, що повторюються.';

  @override
  String get g24Tip1 => 'Три однакові числа поспіль: середнє лишається.';

  @override
  String get g24Tip2 =>
      'Кружок — нотатка для себе: ставте його там, де клітинка точно лишається.';

  @override
  String get g24Repeats => 'У рядку чи стовпці ще є повтор.';

  @override
  String get g24Touching => 'Дві зафарбовані клітинки торкаються.';

  @override
  String get g24NotRepeat => 'Зафарбована клітинка не була повтором.';

  @override
  String get g24Split => 'Незафарбовані клітинки розпалися на окремі області.';

  @override
  String get g24ShadeOne => 'Зафарбувати одну';

  @override
  String get g24Shaded => 'Зафарбовано';

  @override
  String get g24Won => 'Усі рядки та стовпці без повторів';

  @override
  String get g24Hint => 'Торкніться клітинки, щоб зафарбувати.';

  @override
  String get commonShaded => 'зафарбовано';

  @override
  String get g24CircledState => 'в кружку';

  @override
  String get g25Objective =>
      'Розфарбуйте поле так, щоб кожне число лежало на острові такого розміру, а решта була одним суцільним морем.';

  @override
  String get g25Rule1 =>
      'Дотик перемикає клітинку: порожня → море → острів → порожня.';

  @override
  String get g25Rule2 =>
      'Кожен острів містить рівно одне число, що дорівнює його розміру.';

  @override
  String get g25Rule3 => 'Острови ніколи не торкаються сторонами.';

  @override
  String get g25Rule4 => 'Море суцільне й не містить квадратів 2×2.';

  @override
  String get g25Tip1 =>
      'Клітинка між двома числами мусить бути морем — вона не може належати обом.';

  @override
  String get g25Tip2 => 'Почніть з одиниць: усі сусіди 1 — море.';

  @override
  String get g25Pool => 'Квадрат 2×2 повністю з моря.';

  @override
  String get g25SeaSplit => 'Море розділене на окремі частини.';

  @override
  String get g25BadIsland => 'Острів неправильного розміру.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ще не визначено $count клітинки.',
      many: 'Ще не визначено $count клітинок.',
      few: 'Ще не визначено $count клітинки.',
      one: 'Ще не визначено $count клітинку.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'Зафарбувати одну';

  @override
  String get g25Sea => 'Море';

  @override
  String get g25Left => 'Лишилося';

  @override
  String get g25Won => 'Усі острови потрібного розміру';

  @override
  String g25IslandOf(Object size) {
    return 'острів із $size';
  }

  @override
  String get g25SeaState => 'море';

  @override
  String get g25IslandState => 'острів';

  @override
  String get g26Objective => 'Проведіть одну замкнену петлю по точках.';

  @override
  String get g26Rule1 =>
      'Торкайтеся між двома точками: нічого → лінія → хрестик → нічого.';

  @override
  String get g26Rule2 =>
      'Число показує, скільки з чотирьох сторін клітинки використовує петля.';

  @override
  String get g26Rule3 => 'Петля ніколи не розгалужується й не перетинає себе.';

  @override
  String get g26Rule4 => 'Усі лінії мають утворити одну петлю, а не кілька.';

  @override
  String get g26Tip1 =>
      '0 означає, що жодна сторона не задіяна — одразу ставте хрестики на всі чотири.';

  @override
  String get g26Tip2 =>
      'Хрестики не менш корисні за лінії: виключення сторони звужує решту.';

  @override
  String get g26Start => 'Торкніться між двома точками, щоб провести лінію.';

  @override
  String get g26Branch => 'З точки виходить понад дві лінії.';

  @override
  String get g26WrongClue => 'Число не збігається з кількістю сторін.';

  @override
  String get g26LooseEnd => 'Лінія має вільний кінець.';

  @override
  String get g26TwoLoops => 'Петель більше ніж одна.';

  @override
  String get g26DrawOne => 'Провести лінію';

  @override
  String get g26Lines => 'Лінії';

  @override
  String get g26Won => 'Одна чиста петля';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'Горизонтальна сторона: рядок $row, стовпець $col, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'Вертикальна сторона: рядок $row, стовпець $col, $state';
  }

  @override
  String get commonBlank => 'пусто';

  @override
  String get g26Line => 'лінія';

  @override
  String get g27Objective =>
      'Освітіть усі білі клітинки так, щоб лампи не світили одна на одну.';

  @override
  String get g27Rule1 =>
      'Дотик перемикає білу клітинку: порожня → лампа → хрестик → порожня.';

  @override
  String get g27Rule2 =>
      'Лампа освітлює свою клітинку й світить по рядку та стовпцю до стіни.';

  @override
  String get g27Rule3 => 'Жодна лампа не може світити на іншу.';

  @override
  String get g27Rule4 => 'Стіна з числом має торкатися рівно стількох ламп.';

  @override
  String get g27Tip1 =>
      '0 виключає всі чотири сусідні клітинки — одразу ставте хрестики.';

  @override
  String get g27Tip2 =>
      '4 заповнює всі чотири; 3 в кутку майже так само однозначна.';

  @override
  String get g27SeeEachOther => 'Дві лампи світять одна на одну.';

  @override
  String get g27WrongClue => 'Біля стіни з числом неправильна кількість ламп.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки ще в темряві.',
      many: '$count клітинок ще в темряві.',
      few: '$count клітинки ще в темряві.',
      one: '$count клітинка ще в темряві.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'Поставити лампу';

  @override
  String get g27Bulbs => 'Лампи';

  @override
  String get g27DarkPill => 'Темно';

  @override
  String get g27Won => 'Усі клітинки освітлені';

  @override
  String get commonWall => 'стіна';

  @override
  String g27WallNeeding(Object count) {
    return 'стіна з числом $count';
  }

  @override
  String get g27Lit => 'освітлена';

  @override
  String get g27DarkState => 'темна';

  @override
  String get g27Bulb => 'лампа';

  @override
  String get g28Objective =>
      'Поставте по намету біля кожного дерева за числами рядків і стовпців.';

  @override
  String get g28Rule1 =>
      'Дотик перемикає клітинку: порожня → намет → трава → порожня.';

  @override
  String get g28Rule2 =>
      'Кожен намет належить одному дереву зверху, знизу, зліва чи справа.';

  @override
  String get g28Rule3 => 'Намети не можуть торкатися, навіть кутами.';

  @override
  String get g28Rule4 =>
      'Числа показують, скільки наметів у цьому рядку чи стовпці.';

  @override
  String get g28Tip1 => 'Рядок чи стовпець із 0 можна одразу заповнити травою.';

  @override
  String get g28Tip2 =>
      'Дерево з одним вільним сусідом вимагає намету саме там.';

  @override
  String get g28Touching => 'Два намети торкаються.';

  @override
  String get g28NoPairing => 'Намети не складаються в пари з деревами.';

  @override
  String get g28WrongCount => 'Кількість у рядку чи стовпці не збігається.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилося поставити $count намету.',
      many: 'Залишилося поставити $count наметів.',
      few: 'Залишилося поставити $count намети.',
      one: 'Залишилося поставити $count намет.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'Поставити намет';

  @override
  String get g28Tents => 'Намети';

  @override
  String get g28Trees => 'Дерева';

  @override
  String get g28Won => 'Кожне дерево з наметом';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Стовпцю $column потрібно $count намету',
      many: 'Стовпцю $column потрібно $count наметів',
      few: 'Стовпцю $column потрібно $count намети',
      one: 'Стовпцю $column потрібен $count намет',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Рядку $row потрібно $count намету',
      many: 'Рядку $row потрібно $count наметів',
      few: 'Рядку $row потрібно $count намети',
      one: 'Рядку $row потрібен $count намет',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'дерево';

  @override
  String get g28Tent => 'намет';

  @override
  String get g28Grass => 'трава';

  @override
  String get g29Objective =>
      'Заповніть клітинки так, щоб кожен рядок і стовпець відповідав числам.';

  @override
  String get g29Rule1 =>
      'Дотик перемикає клітинку: невідома → заповнена → вирізана → невідома.';

  @override
  String get g29Rule2 =>
      'Числа по черзі вказують довжини заповнених відрізків у цій лінії.';

  @override
  String get g29Rule3 =>
      'Відрізки розділені принаймні однією вирізаною клітинкою.';

  @override
  String get g29Rule4 => 'Фігуру знайдено, коли всі рядки й стовпці правильні.';

  @override
  String get g29Tip1 => 'Число, що дорівнює довжині лінії, заповнює її всю.';

  @override
  String get g29Tip2 =>
      'Вирізати клітинку так само корисно, як заповнити: це ділить відрізки.';

  @override
  String get g29SettleOne => 'Визначити клітинку';

  @override
  String get g29Lines => 'Лінії';

  @override
  String get g29Won => 'Фігура складена правильно';

  @override
  String get g29NewShape => 'Нова фігура';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилося узгодити $count лінії.',
      many: 'Залишилося узгодити $count ліній.',
      few: 'Залишилося узгодити $count лінії.',
      one: 'Залишилося узгодити $count лінію.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'Числа стовпця $column: $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'Числа рядка $row: $runs';
  }

  @override
  String get g29Zero => 'нуль';

  @override
  String get g29FilledState => 'заповнена';

  @override
  String get g29Carved => 'вирізана';

  @override
  String get g30Objective =>
      'Заповніть поле так, щоб у кожному рядку й стовпці цифри не повторювалися, а кожна зона давала своє число.';

  @override
  String get g30Rule1 => 'Торкніться клітинки, а потім цифри, щоб вписати її.';

  @override
  String get g30Rule2 =>
      'Зона — група, обведена жирним; її мітка задає результат і дію.';

  @override
  String get g30Rule3 => 'Віднімання й ділення рахуються в будь-якому порядку.';

  @override
  String get g30Rule4 => 'Зона з одним числом просто містить цю цифру.';

  @override
  String get g30Tip1 =>
      'Зони з однієї клітинки безкоштовні — заповніть їх спершу.';

  @override
  String get g30Tip2 =>
      'У зони з двох клітинок із великим добутком зазвичай мало варіантів.';

  @override
  String get g30FillOne => 'Заповнити клітинку';

  @override
  String get g30Cages => 'Зони';

  @override
  String get g30Won => 'Усі зони сходяться';

  @override
  String g30Holds(Object target) {
    return 'У цій клітинці $target.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'Ця зона дає $target, клітинок: $count.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'зона $label';
  }

  @override
  String get commonCpu => 'ПК';

  @override
  String get commonComputerWins => 'Комп’ютер переміг.';

  @override
  String get commonComputerThinking => 'Комп’ютер думає…';

  @override
  String get commonDraw => 'Нічия.';

  @override
  String get commonYourTurnBlack => 'Ваш хід — ви граєте чорними.';

  @override
  String get commonWinningLine => 'виграшна лінія';

  @override
  String get commonSelected => 'вибрано';

  @override
  String get commonCanMoveHere => 'можна ходити сюди';

  @override
  String get commonPuzzle => 'Головоломка';

  @override
  String get g31Objective =>
      'З’ясуйте, якій цифрі відповідає кожна буква, щоб сума зійшлася.';

  @override
  String get g31Rule1 => 'Торкніться букви, а потім цифри, щоб призначити її.';

  @override
  String get g31Rule2 => 'Кожна буква отримує свою цифру.';

  @override
  String get g31Rule3 => 'Жодне слово не починається з нуля.';

  @override
  String get g31Rule4 => 'Ребус розв’язано, коли додавання правильне.';

  @override
  String get g31Tip1 => 'Перша буква довшої відповіді майже завжди 1.';

  @override
  String get g31Tip2 =>
      'Почніть із крайнього правого стовпця — там немає переносу.';

  @override
  String get g31ChoosePuzzle => 'Обрати головоломку';

  @override
  String get g31RevealLetter => 'Відкрити одну букву';

  @override
  String get g31Letters => 'Букви';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — розв’язано';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'Ребус: $puzzle';
  }

  @override
  String get g31AssignAll => 'Призначте всі букви, щоб перевірити суму.';

  @override
  String g31Correct(Object total) {
    return '$total — правильно';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total, а має бути $target';
  }

  @override
  String g31Letter(Object letter) {
    return 'Буква $letter';
  }

  @override
  String get g31Unassigned => 'не призначено';

  @override
  String get g31InUse => 'зайнята';

  @override
  String get g32Objective =>
      'Розставте числа так, щоб кожен рядок, стовпець і обидві діагоналі давали однакову суму.';

  @override
  String get g32Rule1 =>
      'Торкніться клітинки, а потім числа, щоб поставити його.';

  @override
  String get g32Rule2 => 'Кожне число використовується рівно раз.';

  @override
  String get g32Rule3 =>
      'Темні клітинки задано від початку, їх не можна зрушити.';

  @override
  String get g32Rule4 =>
      'Число, яке вже на полі, переміщується, коли ви ставите його знову.';

  @override
  String get g32Tip1 => 'У центрі квадрата 3×3 завжди середнє число — 5.';

  @override
  String get g32Tip2 =>
      'Заповнена лінія з неправильною сумою підсвічується червоним.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · сума $total';
  }

  @override
  String get g32FillOne => 'Заповнити клітинку';

  @override
  String get commonPlaced => 'Розміщено';

  @override
  String get g32Lines => 'Лінії';

  @override
  String g32Won(Object total) {
    return 'Кожна лінія дає $total';
  }

  @override
  String g32MustSum(Object total) {
    return 'Кожна лінія має давати $total.';
  }

  @override
  String get g32Given => 'задано';

  @override
  String get g32LineWrong => 'хибна лінія';

  @override
  String g32Number(Object number) {
    return 'Число $number';
  }

  @override
  String get g32PlacedState => 'поставлено';

  @override
  String get g33Objective =>
      'З’ясуйте, що видає схема для заданих вхідних бітів.';

  @override
  String get g33Rule1 =>
      'Щораунду задаються вхідні біти. Простежте їх крізь вентилі.';

  @override
  String get g33Rule2 => 'Потім передбачте вихід: торкніться 0 або 1.';

  @override
  String get g33Rule3 =>
      'Після відповіді дроти загоряються й показують, що сталося насправді.';

  @override
  String g33Rule4(Object count) {
    return 'Правильні відповіді поспіль дають серію. Після схем, складених вручну (усього $count), іде «Випадкова схема»: щораунду нова.';
  }

  @override
  String get g33Tip1 =>
      'Рухайтеся згори вниз, записуючи значення кожного дроту.';

  @override
  String get g33Tip2 => 'NAND і NOR — це AND і OR з перевернутою відповіддю.';

  @override
  String get g33ChooseCircuit => 'Обрати схему';

  @override
  String get g33RandomOption => 'Випадкова схема (щораунду нова)';

  @override
  String get g33RandomCircuit => 'Випадкова схема';

  @override
  String g33HalfAdder(Object formula) {
    return 'Перенос напівсуматора: $formula';
  }

  @override
  String get g33Majority => 'Більшість: щонайменше два входи дорівнюють 1';

  @override
  String g33Correct(Object value) {
    return 'Правильно — на виході $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'На виході $value, а не $guess';
  }

  @override
  String get g33NextCircuit => 'Наступна схема';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Глибина $depth · $count вентиля',
      many: 'Глибина $depth · $count вентилів',
      few: 'Глибина $depth · $count вентилі',
      one: 'Глибина $depth · $count вентиль',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'Інша схема';

  @override
  String get g33NewInputs => 'Нові входи, та сама схема';

  @override
  String g33Input(Object name, Object value) {
    return 'Вхід $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $gate від $inputs';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a і $b';
  }

  @override
  String get g33Question => 'Що видає схема?';

  @override
  String g33Answer(Object value) {
    return 'Відповідь $value';
  }

  @override
  String get g33HintAnd => 'Вихід 1, лише коли обидва входи 1.';

  @override
  String get g33HintOr => 'Вихід 1, коли хоч один вхід 1.';

  @override
  String get g33HintNot => 'Вихід — обернене A. B не під’єднано.';

  @override
  String get g33HintXor => 'Вихід 1, коли входи різні.';

  @override
  String get g33HintNand => 'Вихід 0, лише коли обидва входи 1.';

  @override
  String get g33HintAndOr => 'Спершу AND двох перших, потім OR із C.';

  @override
  String get g33HintAndBOrC => 'Спершу OR двох останніх, потім AND з A.';

  @override
  String get g33HintNotXor => 'Спершу інвертуйте A, потім XOR результату з B.';

  @override
  String get g33HintXorNotC => 'A і B мають відрізнятися, а C — бути 0.';

  @override
  String get g33HintNor => 'NOR дає 1, лише коли обидва входи 0.';

  @override
  String get g33HintHalfAdder => 'A має бути 1, а з B і C — рівно один.';

  @override
  String get g33HintMajority => 'Вихід 1, коли хоч два з трьох входів 1.';

  @override
  String get g33HintRandom => 'Ідіть по одному вентилю, записуючи кожен дріт.';

  @override
  String get g34Objective =>
      'Забирайте предмети з купок. Чи виграє той, хто візьме останній, залежить від обраного правила.';

  @override
  String get g34Rule1 =>
      'У свій хід візьміть скільки завгодно предметів з однієї купки.';

  @override
  String get g34Rule2 => 'Треба взяти щонайменше один.';

  @override
  String get g34Rule3 =>
      'Комп’ютер грає в нім бездоганно й не проґавить перемогу.';

  @override
  String get g34Rule4 =>
      'Перемикайте в меню: «останній виграє» чи «останній програє».';

  @override
  String get g34Tip1 =>
      'Позиція програшна для вас, коли XOR усіх купок дорівнює нулю.';

  @override
  String get g34Tip2 =>
      'Намагайтеся залишити комп’ютеру врівноважену позицію, а не брати жадібно.';

  @override
  String g34TakeFrom(Object pile) {
    return 'Візьміть із купки $pile.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'Комп’ютер узяв $count із купки $pile.';
  }

  @override
  String get g34TapPile => 'Торкніться купки, щоб узяти з неї.';

  @override
  String get g34ScoringRule => 'Правило перемоги';

  @override
  String get g34Left => 'Лишилося';

  @override
  String get g34WonBanner => 'Ви перемогли бездоганного гравця';

  @override
  String get g34LostNormal => 'Комп’ютер забрав останній предмет';

  @override
  String get g34LostMisere => 'Вам дістався останній предмет';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Купка $pile, $count предмета',
      many: 'Купка $pile, $count предметів',
      few: 'Купка $pile, $count предмети',
      one: 'Купка $pile, $count предмет',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return 'Взяти $count';
  }

  @override
  String get g34RuleNormal => 'Останній виграє';

  @override
  String get g34RuleNormalDesc => 'Заберіть останній предмет, щоб виграти.';

  @override
  String get g34RuleMisere => 'Останній програє';

  @override
  String get g34RuleMisereDesc =>
      'Хто змушений забрати останній предмет, той програє.';

  @override
  String get g35Objective => 'Замкніть більше квадратів, ніж комп’ютер.';

  @override
  String get g35Rule1 =>
      'Торкніться між двома точками, щоб провести найближчу до пальця лінію.';

  @override
  String get g35Rule2 =>
      'Хто проводить четверту сторону квадрата, забирає його й ходить ще раз.';

  @override
  String get g35Rule3 => 'Гра закінчується, коли всі лінії проведені.';

  @override
  String get g35Rule4 => 'Перемагає той, у кого більше квадратів.';

  @override
  String get g35Tip1 =>
      'Не проводьте третю сторону квадрата: так ви його віддаєте.';

  @override
  String get g35Tip2 =>
      'Під кінець відкривайте найкоротший ланцюг — віддасте найменше квадратів.';

  @override
  String get g35YourTurn => 'Ваш хід — торкніться між точками.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Порівну: по $count квадрата',
      many: 'Порівну: по $count квадратів',
      few: 'Порівну: по $count квадрати',
      one: 'Порівну: по $count квадрату',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'Горизонтальна сторона: рядок $row, стовпець $col';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'Вертикальна сторона: рядок $row, стовпець $col';
  }

  @override
  String get g35Drawn => 'проведена';

  @override
  String get g35Open => 'вільна';

  @override
  String get g36Objective => 'Виставте свої знаки в лінію раніше за комп’ютер.';

  @override
  String get g36Rule1 => 'Ви граєте за X і завжди ходите першими.';

  @override
  String get g36Rule2 => 'Торкніться порожньої клітинки, щоб поставити знак.';

  @override
  String get g36Rule3 =>
      'У класичній грі треба три в ряд, у Гомоку — чотири на полі 5×5.';

  @override
  String get g36Rule4 =>
      'Лінія може йти по горизонталі, вертикалі чи діагоналі.';

  @override
  String get g36Tip1 =>
      'На полі 3×3 комп’ютер грає бездоганно — найбільше, чого можна досягти, це нічиєї.';

  @override
  String get g36Tip2 => 'На 3×3 найсильніший перший хід — у центр.';

  @override
  String get g36YourTurn => 'Ваш хід — ви за X.';

  @override
  String get g36Variant => 'Варіант';

  @override
  String get g36WinDrawLoss => 'В/Н/П';

  @override
  String get g36DrawBanner => 'Ніхто не зміг зібрати лінію';

  @override
  String get g36Won => 'Ви встигли першими';

  @override
  String get g36Lost => 'Комп’ютер встиг першим';

  @override
  String get g36Gomoku => 'Гомоку 5×5';

  @override
  String get g37Objective =>
      'Зберіть п’ять своїх каменів у ряд раніше за комп’ютер.';

  @override
  String get g37Rule1 => 'Ви граєте чорними (●) і завжди ходите першими.';

  @override
  String get g37Rule2 => 'Торкніться перетину, щоб поставити камінь.';

  @override
  String get g37Rule3 =>
      'П’ятірка може йти по горизонталі, вертикалі чи діагоналі.';

  @override
  String get g37Rule4 => 'Камені ніколи не захоплюють і не прибирають.';

  @override
  String get g37Tip1 =>
      'Відкрита трійка — три камені з вільними кінцями — стане невідворотною четвіркою, якщо її не помітити.';

  @override
  String get g37Tip2 =>
      'Стежте за обома кінцями кожної своєї лінії: перекрита з двох боків п’яти не набере.';

  @override
  String get g37Tip3 =>
      '«Відмінити» забирає ваш хід і відповідь комп’ютера разом.';

  @override
  String get g37Full => 'Поле заповнене — нічия.';

  @override
  String get g37WinLoss => 'В/П';

  @override
  String get g37DrawBanner => 'Ніхто не зібрав п’ять';

  @override
  String get g37Won => 'П’ять у ряд';

  @override
  String get g37Lost => 'Комп’ютер зібрав п’ять першим';

  @override
  String get g37BlackStone => 'чорний камінь';

  @override
  String get g37WhiteStone => 'білий камінь';

  @override
  String get g38Objective =>
      'Закінчіть гру з більшою кількістю фішок, ніж у комп’ютера.';

  @override
  String get g38Rule1 => 'Ви граєте чорними (●) і завжди ходите першими.';

  @override
  String get g38Rule2 =>
      'Хід має затиснути ряд фішок комп’ютера між новою фішкою та вашою.';

  @override
  String get g38Rule3 =>
      'Кожна затиснута фішка стає вашого кольору — у всіх напрямках одразу.';

  @override
  String get g38Rule4 =>
      'Якщо ходити нікуди, ви пропускаєте, а суперник ходить знову.';

  @override
  String get g38Rule5 => 'Гра закінчується, коли жоден не може ходити.';

  @override
  String get g38Tip1 =>
      'Кутові фішки перевернути вже неможливо — це найсильніші клітинки.';

  @override
  String get g38Tip2 =>
      'Уникайте клітинок біля порожнього кута: зазвичай вони віддають його.';

  @override
  String get g38Tip3 =>
      'Рання велика перевага — пастка. Менше фішок у середині гри часто дає більше ходів потім.';

  @override
  String g38DrawEach(Object count) {
    return 'Нічия — по $count.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'Ви перемогли $you–$cpu.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'Комп’ютер переміг $cpu–$you.';
  }

  @override
  String get g38Passed => 'У комп’ютера немає ходу — знову ваш.';

  @override
  String get g38DrawBanner => 'Поле поділено порівну';

  @override
  String get g38Won => 'У вас більше фішок';

  @override
  String get g38Lost => 'У комп’ютера більше фішок';

  @override
  String get g38BlackDisc => 'чорна фішка';

  @override
  String get g38WhiteDisc => 'біла фішка';

  @override
  String get g38Playable => 'можна ходити';

  @override
  String get g39Objective =>
      'Знайдіть хід, що змушує мат. Білі завжди ходять першими.';

  @override
  String get g39Rule1 =>
      'Торкніться своєї фігури, а потім клітинки, куди її поставити.';

  @override
  String get g39Rule2 => 'Доступні для неї клітинки позначені.';

  @override
  String get g39Rule3 =>
      'Мат в 1 хід — один хід; мат у 2 ходи потребує другого після відповіді чорних.';

  @override
  String get g39Rule4 =>
      'Приймається будь-який матовий хід, а не лише збережений.';

  @override
  String get g39Tip1 =>
      'Спершу шукайте шахи, а потім — від якого з них королю не захиститися.';

  @override
  String get g39Tip2 =>
      'Королю без вільних полів часто мат ставить фігура, бо його блокують власні.';

  @override
  String get g39Tip3 =>
      '«Показати» програє розв’язок, якщо хочете його побачити.';

  @override
  String get g39Solved => 'Мат — чудова гра.';

  @override
  String get g39FinishIt => 'Тепер добийте.';

  @override
  String g39Replied(Object move) {
    return 'Чорні відповіли $move. Тепер добийте.';
  }

  @override
  String get g39Wrong => 'Не той хід — спробуйте ще.';

  @override
  String get g39Puzzles => 'Задачі';

  @override
  String g39AllOption(Object count) {
    return 'Усі задачі ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'Мат в 1 хід ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'Мат у 2 ходи — складніше ($count)';
  }

  @override
  String get g39Reveal => 'Показати розв’язок';

  @override
  String get g39MateIn1 => 'Мат в 1 хід';

  @override
  String get g39MateIn2 => 'Мат у 2 ходи';

  @override
  String get commonPuzzlePrevious => 'Попередня головоломка';

  @override
  String get commonPuzzleNext => 'Наступна головоломка';

  @override
  String g39Title1(Object piece) {
    return 'Мат в 1 хід — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return 'Мат у 2 ходи — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'Ключова фігура: $piece на $square. Один її хід одразу все вирішує.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'Ключова фігура: $piece на $square. Почніть з неї — кожна відповідь чорних веде до мату.';
  }

  @override
  String get g39King => 'Король';

  @override
  String get g39Queen => 'Ферзь';

  @override
  String get g39Rook => 'Тура';

  @override
  String get g39Bishop => 'Слон';

  @override
  String get g39Knight => 'Кінь';

  @override
  String get g39Pawn => 'Пішак';

  @override
  String get g39WhiteKing => 'білий король';

  @override
  String get g39WhiteQueen => 'білий ферзь';

  @override
  String get g39WhiteRook => 'біла тура';

  @override
  String get g39WhiteBishop => 'білий слон';

  @override
  String get g39WhiteKnight => 'білий кінь';

  @override
  String get g39WhitePawn => 'білий пішак';

  @override
  String get g39BlackKing => 'чорний король';

  @override
  String get g39BlackQueen => 'чорний ферзь';

  @override
  String get g39BlackRook => 'чорна тура';

  @override
  String get g39BlackBishop => 'чорний слон';

  @override
  String get g39BlackKnight => 'чорний кінь';

  @override
  String get g39BlackPawn => 'чорний пішак';

  @override
  String get g40Objective =>
      'Зніміть усі шашки комп’ютера або залиште його без ходу.';

  @override
  String get g40Rule1 =>
      'Ви граєте червоними й ходите першими, вгору по дошці.';

  @override
  String get g40Rule2 => 'Шашки ходять на одну темну клітинку по діагоналі.';

  @override
  String get g40Rule3 => 'Щоб побити сусідню шашку ворога, перестрибніть її.';

  @override
  String get g40Rule4 =>
      'Бити обов’язково: якщо можна стрибнути, треба це зробити.';

  @override
  String get g40Rule5 =>
      'Якщо бій можна продовжити, його треба продовжити тим самим ходом.';

  @override
  String get g40Rule6 =>
      'Дійшовши до останнього ряду, шашка стає дамкою й ходить в обидва боки.';

  @override
  String get g40Tip1 =>
      'Через обов’язковий бій жертва шашки може заманити комп’ютер туди, куди він не хотів.';

  @override
  String get g40Tip2 => 'Тримаючи задній ряд, ви не дасте комп’ютеру дамку.';

  @override
  String get g40Tip3 =>
      'Якщо 80 ходів немає боїв і ходів простими шашками — нічия.';

  @override
  String get g40DrawStatus => 'Нічия — давно немає прогресу.';

  @override
  String get g40KeepJumping => 'Бийте далі — це обов’язково.';

  @override
  String get g40MustCapture => 'Треба бити.';

  @override
  String get g40YourTurn => 'Ваш хід — ви червоні.';

  @override
  String get g40DrawBanner => 'Ніхто не зміг просунутися';

  @override
  String get g40Won => 'Ви очистили дошку';

  @override
  String get g40Lost => 'Комп’ютер очистив дошку';

  @override
  String get g40RedPiece => 'червона шашка';

  @override
  String get g40RedKing => 'червона дамка';

  @override
  String get g40BlackPiece => 'чорна шашка';

  @override
  String get g40BlackKing => 'чорна дамка';

  @override
  String get g40Movable => 'може ходити';

  @override
  String commonColumn(Object column) {
    return 'Стовпець $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'Стовпець $column, карта $position';
  }

  @override
  String get commonFaceDown => 'сорочкою догори';

  @override
  String commonFoundation(Object suit) {
    return 'База: $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$rank, $suit';
  }

  @override
  String get commonRankAce => 'Туз';

  @override
  String get commonRankJack => 'Валет';

  @override
  String get commonRankQueen => 'Дама';

  @override
  String get commonRankKing => 'Король';

  @override
  String get commonSuitSpades => 'піки';

  @override
  String get commonSuitHearts => 'черви';

  @override
  String get commonSuitDiamonds => 'бубни';

  @override
  String get commonSuitClubs => 'трефи';

  @override
  String get commonHome => 'У базах';

  @override
  String get commonNewDeal => 'Нова роздача';

  @override
  String get commonAllFoundations => 'Усі чотири бази зібрано.';

  @override
  String get commonTapDestination => 'Торкніться, куди покласти карту.';

  @override
  String get commonHint => 'Підказка';

  @override
  String get commonOpponent => 'Суперник';

  @override
  String commonPlayingLevel(Object level) {
    return 'Рівень гри: $level';
  }

  @override
  String get commonNotRecordedHint => 'Не зараховано: ви брали підказку';

  @override
  String get commonLeft => 'Лишилося';

  @override
  String get commonGiven => 'задано';

  @override
  String get commonPlayable => 'можна грати';

  @override
  String get g41Objective => 'Зніміть усі 144 кістки, підбираючи пари.';

  @override
  String get g41Rule1 =>
      'Кістка вільна, коли на ній нічого немає й вільний лівий чи правий бік.';

  @override
  String get g41Rule2 =>
      'Торкніться двох вільних однакових кісток, щоб зняти їх.';

  @override
  String get g41Rule3 =>
      'Будь-яка квітка пасує до будь-якої квітки, пора року — до пори року.';

  @override
  String get g41Rule4 =>
      '«Перемішати» перероздає кістки, що лишилися, коли ходів немає.';

  @override
  String get g41Tip1 =>
      'Кожну роздачу можна розібрати, але не кожен дозволений хід веде до перемоги.';

  @override
  String get g41Tip2 =>
      'Знімайте спершу згори й з країв — вони відкривають найбільше.';

  @override
  String get g41Tip3 =>
      '«Відмінити» поверне вас, якщо зайшли в глухий кут; підказка показує пару, що веде до кінця.';

  @override
  String get g41Cleared => 'Поле очищено.';

  @override
  String get g41NoMovesUndo => 'Немає ходів — відмініть або перемішайте.';

  @override
  String get g41NoMovesShuffle => 'Немає ходів — перемішайте й грайте далі.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилося $count кістки.',
      many: 'Залишилося $count кісток.',
      few: 'Залишилося $count кістки.',
      one: 'Залишилася $count кістка.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'Перемішати';

  @override
  String get g41Shuffles => 'Перемішано';

  @override
  String get g41NoShuffle => 'Без жодного перемішування';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Очищено з $count перемішування',
      many: 'Очищено з $count перемішуваннями',
      few: 'Очищено з $count перемішуваннями',
      one: 'Очищено з $count перемішуванням',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'Кістка $slot';
  }

  @override
  String get g41Free => 'вільна';

  @override
  String get g41Blocked => 'заблокована';

  @override
  String get g41Hinted => 'підказана';

  @override
  String g41Circles(Object number) {
    return 'Кола $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'Бамбуки $number';
  }

  @override
  String g41Characters(Object number) {
    return 'Символи $number';
  }

  @override
  String get g41WindEast => 'Східний вітер';

  @override
  String get g41WindSouth => 'Південний вітер';

  @override
  String get g41WindWest => 'Західний вітер';

  @override
  String get g41WindNorth => 'Північний вітер';

  @override
  String get g41DragonRed => 'Червоний дракон';

  @override
  String get g41DragonGreen => 'Зелений дракон';

  @override
  String get g41DragonWhite => 'Білий дракон';

  @override
  String g41Flower(Object number) {
    return 'Квітка $number';
  }

  @override
  String g41Season(Object number) {
    return 'Пора року $number';
  }

  @override
  String get g42Objective => 'Складіть усі чотири бази від туза до короля.';

  @override
  String get g42Rule1 =>
      'Торкніться карти, щоб взяти її, а потім місця для неї. «Відмінити» повертає хід і саме рахується як хід.';

  @override
  String get g42Rule2 => 'У стовпцях карти складають донизу, чергуючи кольори.';

  @override
  String get g42Rule3 => 'У порожній стовпець можна покласти лише короля.';

  @override
  String get g42Rule4 =>
      'Кілька карт переміщуються разом, лише якщо вже йдуть по порядку.';

  @override
  String get g42Rule5 =>
      'Торкніться колоди, щоб відкрити карту — або три, з яких грати можна лише верхньою, якщо обрали в меню «Здача по три». Колода повторюється, коли закінчується.';

  @override
  String get g42Tip1 =>
      'Відкривайте закриті карти якомога раніше — захований стовпець лише заважає.';

  @override
  String get g42Tip2 =>
      'Зарано відправлена в базу карта може залишити без місця ту, що її потребувала. Її завжди можна повернути.';

  @override
  String get g42Tip3 => 'Коли всі карти відкриті, можна дограти автоматично.';

  @override
  String get g42EveryCardUp => 'Усі карти відкриті — добийте.';

  @override
  String g42HomeCount(Object count) {
    return 'У базах $count із 52.';
  }

  @override
  String get g42Draw => 'Здати';

  @override
  String get g42DrawOne => 'Здача по одній';

  @override
  String get g42DrawThree => 'Здача по три — складніше';

  @override
  String get g42Finish => 'Дограти';

  @override
  String get g42StockRecycle => 'Колода порожня — торкніться, щоб повторити';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Колода, $count карти',
      many: 'Колода, $count карт',
      few: 'Колода, $count карти',
      one: 'Колода, $count карта',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'Скид';

  @override
  String get g43Objective => 'Складіть усі чотири бази від туза до короля.';

  @override
  String get g43Rule1 =>
      'Усі карти відкриті від початку — нічого не приховано.';

  @override
  String get g43Rule2 => '«Відмінити» повертає хід і саме рахується як хід.';

  @override
  String get g43Rule3 => 'У стовпцях карти складають донизу, чергуючи кольори.';

  @override
  String get g43Rule4 => 'У порожній стовпець можна покласти будь-яку карту.';

  @override
  String get g43Rule5 => 'У вільній комірці — одна карта.';

  @override
  String get g43Rule6 =>
      'Низка карт переміщується, лише якщо комірки дають перенести її по одній.';

  @override
  String get g43Tip1 =>
      'Межа переносу — (вільні комірки + 1) × 2 за кожен порожній стовпець, тож вільні комірки дозволяють узагалі щось рухати.';

  @override
  String get g43Tip2 =>
      'Порожній стовпець вартий більше, ніж здається: він подвоює те, що можна перенести.';

  @override
  String get g43Tip3 =>
      'Майже кожну роздачу можна виграти, тож глухий кут — це зазвичай хибний хід, а не невдача.';

  @override
  String get g43NoMoves => 'Немає ходів — роздайте знову.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У руці $count карти — торкніться місця.',
      many: 'У руці $count карт — торкніться місця.',
      few: 'У руці $count карти — торкніться місця.',
      one: 'У руці $count карта — торкніться місця.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Можна перенести $count карти за раз.',
      many: 'Можна перенести $count карт за раз.',
      few: 'Можна перенести $count карти за раз.',
      one: 'Можна перенести $count карту за раз.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'Вільна комірка $number';
  }

  @override
  String get g44Objective =>
      'Складіть вісім рядів від короля до туза. Кожен зібраний ряд зникає з поля.';

  @override
  String get g44Rule1 =>
      'Кладіть карту на ту, що рівно на один ранг старша — 7 на 8.';

  @override
  String get g44Rule2 =>
      'Спадний ряд рухається як одне ціле, якщо на ньому нічого немає.';

  @override
  String get g44Rule3 => 'У порожній стовпець можна покласти будь-яку карту.';

  @override
  String get g44Rule4 =>
      'Роздача додає по карті в кожен стовпець, але лише коли порожніх немає.';

  @override
  String get g44Rule5 => 'Відкрита зверху закрита карта перевертається.';

  @override
  String get g44Tip1 =>
      'Звільняйте стовпці, коли можете — тільки туди піде король.';

  @override
  String get g44Tip2 =>
      'Перед роздачею перевірте, чи кожен стовпець прийме нову карту: невдалу роздачу важко виправити.';

  @override
  String get g44Tip3 =>
      'Відміна необмежена до останньої роздачі, тож пробувати нічого не коштує.';

  @override
  String get g44AllRuns => 'Усі вісім рядів зібрано.';

  @override
  String get g44HoldingOne => 'Карта в руці — торкніться, куди її покласти.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У руці $count карти — торкніться місця.',
      many: 'У руці $count карт — торкніться місця.',
      few: 'У руці $count карти — торкніться місця.',
      one: 'У руці $count карта — торкніться місця.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'Немає ходів і нічого відмінити.';

  @override
  String get g44FillEmpty => 'Перед роздачею заповніть порожній стовпець.';

  @override
  String get g44NoMoves => 'Немає ходів — відмініть або роздайте знову.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Лишилося $count роздачі',
      many: 'Лишилося $count роздач',
      few: 'Лишилося $count роздачі',
      one: 'Лишилася $count роздача',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count закритої карти.',
      many: '$count закритих карт.',
      few: '$count закриті карти.',
      one: '$count закрита карта.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'Ряди';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return 'Зібрано рядів: $done з $total';
  }

  @override
  String g44Deal(Object count) {
    return 'Здати ($count)';
  }

  @override
  String get g44CanDrop => 'можна покласти сюди';

  @override
  String get g45Objective =>
      'Наприкінці майте більше камінців у своєму складі, ніж суперник.';

  @override
  String get g45Rule1 =>
      'Торкніться однієї з шести своїх лунок, щоб узяти камінці.';

  @override
  String get g45Rule2 =>
      'Камінці кладуть по одному проти годинникової стрілки, у свій склад, але ніколи в склад суперника.';

  @override
  String get g45Rule3 =>
      'Якщо останній камінець потрапив у ваш склад, ходіть знову.';

  @override
  String get g45Rule4 =>
      'Якщо він потрапив у порожню лунку на вашому боці, ви забираєте його й усе з лунки навпроти.';

  @override
  String get g45Rule5 =>
      'Коли в одного боку закінчуються камінці, другий забирає решту.';

  @override
  String get g45Tip1 =>
      'Додаткові ходи йдуть ланцюгом: шукайте лунку, чия кількість рівно доходить до складу, і дивіться знову.';

  @override
  String get g45Tip2 => 'Порожня лунка на вашому боці — пастка для захоплення.';

  @override
  String get g45Tip3 =>
      'Стежте, що хід лишає навпроти порожніх лунок суперника.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'Ви перемогли $you–$opponent.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'Суперник переміг $opponent–$you.';
  }

  @override
  String g45Draw(Object count) {
    return 'Нічия — по $count.';
  }

  @override
  String get g45Thinking => 'Суперник думає…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Захоплено $count камінця.',
      many: 'Захоплено $count камінців.',
      few: 'Захоплено $count камінці.',
      one: 'Захоплено $count камінець.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'Додатковий хід — ходіть ще.';

  @override
  String get g45OpponentFreeTurn => 'Суперник ходить ще раз.';

  @override
  String get g45YourTurn => 'Ваш хід — торкніться своєї лунки.';

  @override
  String g45OpponentPit(Object number) {
    return 'Лунка суперника $number';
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
      other: '$place, $count камінця',
      many: '$place, $count камінців',
      few: '$place, $count камінці',
      one: '$place, $count камінець',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'Ваш склад';

  @override
  String get g45OpponentStore => 'Склад суперника';

  @override
  String get g46Objective => 'Перенесіть усю вежу на інший стрижень.';

  @override
  String get g46Rule1 =>
      'Торкніться стрижня, щоб підняти верхній диск, а потім місця для нього.';

  @override
  String get g46Rule2 => 'За раз рухається лише один диск.';

  @override
  String get g46Rule3 => 'Диск не можна класти на менший.';

  @override
  String get g46Rule4 =>
      'Зараховується вежа на будь-якому з двох інших стрижнів.';

  @override
  String get g46Tip1 =>
      'N дисків у найкращому разі потребують 2^N − 1 ходів: 7 для трьох, 63 для шести.';

  @override
  String get g46Tip2 =>
      'Щоб перенести N дисків, спершу треба прибрати N−1 — у цьому вся головоломка.';

  @override
  String get g46Tip3 =>
      '«Відмінити» безкоштовне — хід знімається і з лічильника.';

  @override
  String g46SolvedPerfect(Object count) {
    return 'Ходів: $count — це мінімум.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return 'Ходів: $moves, на $wasted більше, ніж треба.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'Спробуйте диск $disc: $from → $to.';
  }

  @override
  String get g46TapPeg => 'Торкніться стрижня, щоб поставити.';

  @override
  String g46MovesLeft(Object count) {
    return 'Найменше ходів звідси: $count.';
  }

  @override
  String get g46BestPossible => 'Мінімум';

  @override
  String g46PerfectBanner(Object count) {
    return 'Ідеально — ходів: $count';
  }

  @override
  String g46FewestFor(Object count) {
    return 'Мінімум для такої кількості дисків: $count';
  }

  @override
  String g46FewestIs(Object count) {
    return 'Мінімум — $count';
  }

  @override
  String get g46Discs => 'Диски';

  @override
  String g46Peg(Object name) {
    return 'Стрижень $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'диски $list';
  }

  @override
  String get g46HintTarget => 'ціль підказки';

  @override
  String get g47Objective =>
      'Пройдіть від верхнього лівого кута до зірки внизу праворуч.';

  @override
  String get g47Rule1 =>
      'Проведіть пальцем по лабіринту або натисніть стрілки, щоб ступити на клітинку.';

  @override
  String get g47Rule2 => 'Стіни не пускають: пройти можна лише в отвір.';

  @override
  String get g47Rule3 => 'Між будь-якими двома клітинками є рівно один шлях.';

  @override
  String get g47Rule4 =>
      'Кроки назад теж рахуються, тож помилка коштує вдвічі.';

  @override
  String get g47Tip1 =>
      'Підказка показує наступний крок найкоротшим шляхом звідси, а не від старту.';

  @override
  String get g47Tip2 => 'Забіг із підказкою не зараховується в рекорд.';

  @override
  String get g47Tip3 =>
      'Тримаючись однієї стіни, з такого лабіринту завжди вийдете, хоч рідко найкоротшим шляхом.';

  @override
  String g47SolvedPerfect(Object count) {
    return 'Кроків: $count — це мінімум.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return 'Кроків: $steps, а можна було $optimal.';
  }

  @override
  String get g47RouteShown => 'Шлях показано.';

  @override
  String get g47KeepGoing => 'Уперед.';

  @override
  String g47TryMoving(Object direction) {
    return 'Спробуйте рухатися $direction.';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'Найменше кроків звідси: $count.';
  }

  @override
  String get g47BackToStart => 'До старту';

  @override
  String get g47Steps => 'Кроки';

  @override
  String get g47Shortest => 'Мінімум';

  @override
  String g47PerfectBanner(Object count) {
    return 'Ідеальний шлях — кроків: $count';
  }

  @override
  String g47SolvedBanner(Object count) {
    return 'Пройдено за кроки: $count';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'Найкоротший шлях — кроків: $count';
  }

  @override
  String get g47NewMaze => 'Новий лабіринт';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'Лабіринт $size на $size. Ви в рядку $row, стовпці $col. До цілі кроків: $steps.';
  }

  @override
  String get g47Solve => 'Шлях';

  @override
  String g47Move(Object direction) {
    return 'Рухатися $direction';
  }

  @override
  String get g47Blocked => 'закрито';

  @override
  String get g48Objective =>
      'Дивіться, як два алгоритми пошуку знаходять найкоротший шлях на одному полі і як по-різному вони працюють.';

  @override
  String get g48Rule1 =>
      'Тягніть по полю, щоб малювати стіни, або торкніться стіни, щоб прибрати.';

  @override
  String get g48Rule2 => 'Зелений кут — старт, червоний — ціль.';

  @override
  String get g48Rule3 => 'Пошук у ширину рівномірно розходиться в усі боки.';

  @override
  String get g48Rule4 =>
      'A* орієнтується на відстань до цілі, тому прямує до неї.';

  @override
  String get g48Rule5 =>
      'Обидва завжди дають найкоротший шлях — різниця в тому, скільки роботи це коштує.';

  @override
  String get g48Tip1 =>
      'Запустіть обидва на одному полі: A* зазвичай переглядає трохи більше половини клітинок.';

  @override
  String get g48Tip2 =>
      'Перегородіть коридор — і A* втратить перевагу: здогад допомагає, лише коли пряма лінія приблизно правильна.';

  @override
  String get g48Tip3 =>
      'У випадковому полі шлях завжди є, тож пошук не зазнає невдачі, якщо ви самі його не перекриєте.';

  @override
  String get g48Searching => 'Пошук…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'Намалюйте стіни й запустіть $algorithm.';
  }

  @override
  String get g48NoRouteRemove =>
      'Шляху немає — приберіть стіну чи змініть поле.';

  @override
  String get g48NoRoute => 'Шляху до цілі немає.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm: переглянуто на $count клітинок менше, ніж $other.';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm: переглянуто на $count клітинок більше, ніж $other.';
  }

  @override
  String get g48Same => 'Обидва переглянули однаково клітинок.';

  @override
  String g48Found(Object steps, Object cells) {
    return 'Шлях знайдено: кроків $steps, переглянуто клітинок $cells.';
  }

  @override
  String get g48LookedAt => 'Переглянуто';

  @override
  String get g48Route => 'Шлях';

  @override
  String get g48BestAStar => 'Рекорд A*';

  @override
  String g48Run(Object algorithm) {
    return '$algorithm: пуск';
  }

  @override
  String get g48Random => 'Випадково';

  @override
  String get g48Clear => 'Очистити';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm: переглянуто клітинок $cells, шлях $steps кроків';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: клітинок $cells · кроків $steps';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'Поле, стін: $walls. Переглянуто клітинок: $cells.';
  }

  @override
  String get g48NoRouteShown => 'Шлях не показано.';

  @override
  String g48RouteOf(Object steps) {
    return 'Шлях, кроків: $steps.';
  }

  @override
  String get g48BfsDesc => 'Рівномірно досліджує всі боки.';

  @override
  String get g48AStarDesc => 'Прямує до цілі за манхеттенською відстанню.';

  @override
  String get g49Objective =>
      'З’єднайте острови мостами так, щоб кожен мав свою кількість, а всі острови були однією групою.';

  @override
  String get g49Rule1 =>
      'Торкніться одного острова, потім другого, щоб збудувати міст.';

  @override
  String get g49Rule2 =>
      'Та сама пара ще раз — подвійний міст, ще раз — прибрати.';

  @override
  String get g49Rule3 =>
      'Мости йдуть прямо вбік або вниз — ніколи по діагоналі.';

  @override
  String get g49Rule4 => 'Мости не перетинаються й не проходять над островом.';

  @override
  String get g49Rule5 =>
      'Острів готовий, коли кількість мостів дорівнює його числу.';

  @override
  String get g49Tip1 =>
      'Острів із 8 потребує по два мости в усі чотири боки, тож їх сміливо малюйте першими.';

  @override
  String get g49Tip2 =>
      'Дві одиниці поруч не з’єднують — пара відрізалася б від решти.';

  @override
  String get g49Tip3 =>
      'Зійтися всім числам замало: усі острови мають бути однією групою.';

  @override
  String get g49Building => 'Створюємо головоломку…';

  @override
  String get g49Connected => 'Усі острови з’єднано.';

  @override
  String g49NeedsMore(Object count) {
    return 'Торкніться іншого острова — цьому треба ще $count.';
  }

  @override
  String get g49IslandDone =>
      'Цей острів готовий. Торкніться іншого, щоб будувати деінде.';

  @override
  String get g49NotConnected =>
      'Усі числа зійшлися, але не всі острови з’єднані.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count острова ще потрібні мости.',
      many: '$count островам ще потрібні мости.',
      few: '$count островам ще потрібні мости.',
      one: '$count острову ще потрібні мости.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'Прибрати мости';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'Острів: рядок $row, стовпець $col, треба $needed, є $built';
  }

  @override
  String get g49Done => 'готово';

  @override
  String get g50Objective =>
      'Заповніть порожні клітинки нулями чи одиницями, не порушуючи правил.';

  @override
  String get g50Rule1 => 'Дотик перемикає клітинку: порожня, 0, 1, порожня.';

  @override
  String get g50Rule2 =>
      'Три однакові цифри поспіль заборонені — ні в рядку, ні в стовпці.';

  @override
  String get g50Rule3 =>
      'У кожному рядку й стовпці нулів стільки ж, скільки одиниць.';

  @override
  String get g50Rule4 =>
      'Двох однакових рядків або двох однакових стовпців не буває.';

  @override
  String get g50Rule5 => 'Задані цифри затінені й не змінюються.';

  @override
  String get g50Tip1 =>
      'Пара 0 0 вимагає 1 з обох боків — шукайте такі ходи першими.';

  @override
  String get g50Tip2 =>
      'Прогалина між однаковими цифрами, 1 _ 1, має бути іншою цифрою.';

  @override
  String get g50Tip3 => 'Якщо в рядку вже всі одиниці, решта клітинок — нулі.';

  @override
  String get g50AllRules => 'Усі правила дотримано.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки порушують правило.',
      many: '$count клітинок порушують правило.',
      few: '$count клітинки порушують правило.',
      one: '$count клітинка порушує правило.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'Поле заповнене, але щось не так.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилося заповнити $count клітинки.',
      many: 'Залишилося заповнити $count клітинок.',
      few: 'Залишилося заповнити $count клітинки.',
      one: 'Залишилося заповнити $count клітинку.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'Сховати помилки';

  @override
  String get commonShowMistakes => 'Показати помилки';

  @override
  String get commonClearEntries => 'Очистити мої записи';

  @override
  String get commonRevealCell => 'Відкрити клітинку';

  @override
  String get commonBreaksRule => 'порушує правило';

  @override
  String get g51Objective =>
      'З’ясуйте, в якому будинку що є з кожної категорії, а тоді дайте відповідь на питання.';

  @override
  String get g51Rule1 => 'Будинки стоять у ряд і пронумеровані зліва від 1.';

  @override
  String get g51Rule2 =>
      'Класика — відома загадка на п’ять будинків. «Легко», «Середньо» й «Складно» щоразу дають нову на 3, 4 чи 5 будинків.';

  @override
  String get g51Rule3 =>
      'Кожне значення є рівно в одному будинку, тож у рядку таблиці нічого не повторюється.';

  @override
  String get g51Rule4 =>
      'Торкайтеся клітинки, щоб перебирати значення категорії.';

  @override
  String get g51Rule5 => 'Підказок досить, щоб визначити єдиний варіант.';

  @override
  String get g51Tip1 =>
      '«Норвежець живе в першому будинку» та «в центрі п’ють молоко» одразу фіксують клітинку — почніть із них.';

  @override
  String get g51Tip2 =>
      '«Поруч» означає з будь-якого боку, а «одразу ліворуч» — ні.';

  @override
  String get g51Tip3 =>
      'Список підказок завжди під рукою й виділяє ті, яким суперечить ваша таблиця.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count підказки порушено.',
      many: '$count підказок порушено.',
      few: '$count підказки порушено.',
      one: '$count підказку порушено.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => 'Значення двічі в одному рядку.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилося вирахувати $count клітинки.',
      many: 'Залишилося вирахувати $count клітинок.',
      few: 'Залишилося вирахувати $count клітинки.',
      one: 'Залишилося вирахувати $count клітинку.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'Загадка';

  @override
  String get g51ClassicOption => 'Класика (5 будинків)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level (будинків: $houses, щоразу нова)';
  }

  @override
  String get g51ClearGrid => 'Очистити таблицю';

  @override
  String get g51StopChecking => 'Не перевіряти';

  @override
  String get g51CheckWork => 'Перевірити';

  @override
  String get g51StartOver => 'Спочатку';

  @override
  String get g51NewRiddle => 'Нова загадка';

  @override
  String get g51ClassicLine => 'Класична загадка · 5 будинків';

  @override
  String g51SizeLine(Object level, Object houses) {
    return 'Загадка: $level · будинків: $houses';
  }

  @override
  String get g51Grid => 'Таблиця';

  @override
  String get g51Clues => 'Підказки';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'Підказка $number. $clue';
  }

  @override
  String get g51Contradicts => 'Ваша таблиця суперечить цьому.';

  @override
  String g51House(Object number) {
    return 'Будинок $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, будинок $house';
  }

  @override
  String get g51UsedTwice => 'використано двічі';

  @override
  String get g51Wrong => 'помилка';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return 'У будинку $house живе $who.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return 'Це та сама людина: $a і $b.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return 'Одразу ліворуч живе $a, а праворуч — $b.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return 'По сусідству живуть $a і $b.';
  }

  @override
  String g51Question(Object who) {
    return 'Хто $who?';
  }

  @override
  String get g51ClassicQuestion => 'Хто тримає рибку?';

  @override
  String get g51Classic1 => 'Британець живе в червоному будинку.';

  @override
  String get g51Classic2 => 'Швед тримає собак.';

  @override
  String get g51Classic3 => 'Данець п’є чай.';

  @override
  String get g51Classic4 => 'Зелений будинок стоїть одразу ліворуч від білого.';

  @override
  String get g51Classic5 => 'Господар зеленого будинку п’є каву.';

  @override
  String get g51Classic6 => 'Той, хто курить Marlboro, тримає птахів.';

  @override
  String get g51Classic7 => 'Господар жовтого будинку курить Dunhill.';

  @override
  String get g51Classic8 => 'Чоловік із центрального будинку п’є молоко.';

  @override
  String get g51Classic9 => 'Норвежець живе в першому будинку.';

  @override
  String get g51Classic10 =>
      'Той, хто курить Blend, живе поруч із власником кота.';

  @override
  String get g51Classic11 =>
      'Той, хто тримає коней, живе поруч із курцем Dunhill.';

  @override
  String get g51Classic12 => 'Курець BlueMaster п’є пиво.';

  @override
  String get g51Classic13 => 'Німець курить Prince.';

  @override
  String get g51Classic14 => 'Норвежець живе поруч із синім будинком.';

  @override
  String get g51Classic15 => 'У курця Blend є сусід, який п’є воду.';

  @override
  String get g51CatNationality => 'Національність';

  @override
  String get g51CatColour => 'Колір';

  @override
  String get g51CatPet => 'Тварина';

  @override
  String get g51CatDrink => 'Напій';

  @override
  String get g51CatHobby => 'Хобі';

  @override
  String get g51CatSmoke => 'Сигарети';

  @override
  String get g51VBrit => 'Британець';

  @override
  String get g51VSwede => 'Швед';

  @override
  String get g51VDane => 'Данець';

  @override
  String get g51VNorwegian => 'Норвежець';

  @override
  String get g51VGerman => 'Німець';

  @override
  String get g51VItalian => 'Італієць';

  @override
  String get g51VRed => 'Червоний';

  @override
  String get g51VGreen => 'Зелений';

  @override
  String get g51VWhite => 'Білий';

  @override
  String get g51VYellow => 'Жовтий';

  @override
  String get g51VBlue => 'Синій';

  @override
  String get g51VOrange => 'Помаранчевий';

  @override
  String get g51VDog => 'Пес';

  @override
  String get g51VCat => 'Кіт';

  @override
  String get g51VBird => 'Птах';

  @override
  String get g51VHorse => 'Кінь';

  @override
  String get g51VFish => 'Рибка';

  @override
  String get g51VRabbit => 'Кролик';

  @override
  String get g51VTea => 'Чай';

  @override
  String get g51VCoffee => 'Кава';

  @override
  String get g51VMilk => 'Молоко';

  @override
  String get g51VJuice => 'Сік';

  @override
  String get g51VWater => 'Вода';

  @override
  String get g51VCocoa => 'Какао';

  @override
  String get g51VBeer => 'Пиво';

  @override
  String get g51VChess => 'Шахи';

  @override
  String get g51VPainting => 'Живопис';

  @override
  String get g51VGardening => 'Садівництво';

  @override
  String get g51VCycling => 'Велоспорт';

  @override
  String get g51VMusic => 'Музика';

  @override
  String get g51VReading => 'Читання';

  @override
  String get g51PBrit => 'британець';

  @override
  String get g51PSwede => 'швед';

  @override
  String get g51PDane => 'данець';

  @override
  String get g51PNorwegian => 'норвежець';

  @override
  String get g51PGerman => 'німець';

  @override
  String get g51PItalian => 'італієць';

  @override
  String get g51PRed => 'мешканець червоного будинку';

  @override
  String get g51PGreen => 'мешканець зеленого будинку';

  @override
  String get g51PWhite => 'мешканець білого будинку';

  @override
  String get g51PYellow => 'мешканець жовтого будинку';

  @override
  String get g51PBlue => 'мешканець синього будинку';

  @override
  String get g51POrange => 'мешканець помаранчевого будинку';

  @override
  String get g51PDog => 'власник пса';

  @override
  String get g51PCat => 'власник кота';

  @override
  String get g51PBird => 'власник птаха';

  @override
  String get g51PHorse => 'власник коня';

  @override
  String get g51PFish => 'власник рибки';

  @override
  String get g51PRabbit => 'власник кролика';

  @override
  String get g51PTea => 'любитель чаю';

  @override
  String get g51PCoffee => 'любитель кави';

  @override
  String get g51PMilk => 'любитель молока';

  @override
  String get g51PJuice => 'любитель соку';

  @override
  String get g51PWater => 'любитель води';

  @override
  String get g51PCocoa => 'любитель какао';

  @override
  String get g51PChess => 'шахіст';

  @override
  String get g51PPainting => 'художник';

  @override
  String get g51PGardening => 'садівник';

  @override
  String get g51PCycling => 'велосипедист';

  @override
  String get g51PMusic => 'музикант';

  @override
  String get g51PReading => 'читач';

  @override
  String get commonClearCell => 'Очистити клітинку';

  @override
  String get commonPickCellFirst => 'спершу виберіть клітинку';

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
      'Поставте по дві зірки в кожен рядок, стовпець і обведену область.';

  @override
  String get g52Rule1 =>
      'Один дотик — зірка, другий — позначка «тут ні», третій — очистити.';

  @override
  String get g52Rule2 => 'Дві зірки не можуть торкатися — навіть кутами.';

  @override
  String get g52Rule3 =>
      'У кожному рядку, стовпці та області рівно дві зірки, не більше.';

  @override
  String get g52Rule4 =>
      'Крапки — лише ваші нотатки, на правила вони не впливають.';

  @override
  String get g52Tip1 =>
      'Область, затиснута у два рядки, займає обидва, тож інші клітинки цих рядків відпадають.';

  @override
  String get g52Tip2 =>
      'Коли в рядку вже дві зірки, виключіть решту — зазвичай це визначає сусідню область.';

  @override
  String get g52Tip3 =>
      'Зірка виключає всі вісім клітинок довкола — це найсильніший висновок на полі.';

  @override
  String get g52AllStars => 'У кожному рядку, стовпці та області по дві зірки.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зірки порушують правило.',
      many: '$count зірок порушують правило.',
      few: '$count зірки порушують правило.',
      one: '$count зірка порушує правило.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong => 'Усі зірки розставлені, але щось не так.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилося поставити $count зірки.',
      many: 'Залишилося поставити $count зірок.',
      few: 'Залишилося поставити $count зірки.',
      one: 'Залишилося поставити $count зірку.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'Стерти мої позначки';

  @override
  String get g52Stars => 'Зірки';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, $count зірки',
      many: '$size×$size, $count зірок',
      few: '$size×$size, $count зірки',
      one: '$size×$size, $count зірка',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'Відкрити зірку';

  @override
  String g52Region(Object region) {
    return 'область $region';
  }

  @override
  String get g52Star => 'зірка';

  @override
  String get g52RuledOut => 'виключено';

  @override
  String get g53Objective =>
      'Заповніть термометри так, щоб число біля кожного рядка й стовпця дорівнювало кількості клітинок зі ртуттю.';

  @override
  String get g53Rule1 =>
      'Ртуть піднімається від круглої колби й не залишає пропусків.';

  @override
  String get g53Rule2 =>
      'Торкніться клітинки, щоб заповнити до неї; ще раз — щоб злити нижче.';

  @override
  String get g53Rule3 =>
      'Термометр може бути порожнім, повним чи заповненим частково.';

  @override
  String get g53Rule4 =>
      'Кожна клітинка поля належить рівно одному термометру.';

  @override
  String get g53Tip1 =>
      'Рядок із числом, рівним його ширині, заповнений увесь, і це фіксує низ усіх термометрів, що його перетинають.';

  @override
  String get g53Tip2 =>
      'Нуль спорожнює всі колби в лінії — а без колби нічого вище не заповниться.';

  @override
  String get g53Tip3 =>
      'Ідіть від колб: ртуть має дійти до клітинки, перш ніж заповниться наступна.';

  @override
  String get g53AllMatch => 'Усі рядки та стовпці збігаються.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У $count лінії забагато ртуті.',
      many: 'У $count лініях забагато ртуті.',
      few: 'У $count лініях забагато ртуті.',
      one: 'У $count лінії забагато ртуті.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лінії ще не збігаються.',
      many: '$count ліній ще не збігаються.',
      few: '$count лінії ще не збігаються.',
      one: '$count лінія ще не збігається.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'Злити всі термометри';

  @override
  String get g53LinesLeft => 'Лінії лишилися';

  @override
  String get g53FillOne => 'Заповнити термометр';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'Стовпець $column: треба $needed, є $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'Рядок $row: треба $needed, є $has';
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
  String get g53Filled => 'заповнено';

  @override
  String get g54Rule2 =>
      'Три однакові цифри поспіль заборонені — ні в рядку, ні в стовпці.';

  @override
  String get g54Rule5 => 'Затінені цифри задані й не змінюються.';

  @override
  String get g54Tip1 =>
      'Пара 1 1 вимагає 0 з обох боків — шукайте такі першими.';

  @override
  String get g54Tip2 =>
      'Прогалина між однаковими цифрами, 0 _ 0, має бути іншою цифрою.';

  @override
  String get g54Tip3 =>
      'Щоденна головоломка в усіх однакова, тож розв’язана лишається такою до завтра.';

  @override
  String get g54DailyDone => 'Сьогоднішню розв’язано. Завтра буде нова.';

  @override
  String get g54Today => 'Сьогодні';

  @override
  String get g54Daily => 'Щоденна';

  @override
  String get g54Practice => 'Тренування';

  @override
  String g54DailyNumber(Object day) {
    return 'Щоденна №$day';
  }

  @override
  String get g55Objective =>
      'Заповніть поле висотами будинків так, щоб кожне крайнє число дорівнювало кількості видимих з того боку будинків.';

  @override
  String get g55Rule1 =>
      'У кожному рядку й стовпці кожна висота від 1 до розміру поля — по разу.';

  @override
  String get g55Rule2 => 'Будинок видно, якщо перед ним не стоїть вищий.';

  @override
  String get g55Rule3 =>
      'Торкніться клітинки, потім висоти. Та сама висота ще раз очищає.';

  @override
  String get g55Rule4 =>
      'Числа зовні поля рахують будинки, видимі з цього боку.';

  @override
  String get g55Tip1 =>
      'Число 1 означає, що найвищий будинок стоїть біля самого краю.';

  @override
  String get g55Tip2 =>
      'Число, рівне розміру поля, означає рівне зростання: 1, 2, 3 і так далі.';

  @override
  String get g55Tip3 =>
      'Число 2 на полі 4×4 забороняє найвищий будинок у двох найближчих до краю клітинках.';

  @override
  String get g55AllClues => 'Усі числа збігаються.';

  @override
  String get g55HeightRepeated => 'Висота повторюється в рядку чи стовпці.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лінії не відповідають числу.',
      many: '$count ліній не відповідають числу.',
      few: '$count лінії не відповідають числу.',
      one: '$count лінія не відповідає числу.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'Оберіть висоту для цієї клітинки.';

  @override
  String g55HeightButton(Object height) {
    return 'Висота $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'висота $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'Верхнє число $number: треба бачити $clue, зараз $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'Нижнє число $number: треба бачити $clue, зараз $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'Ліве число $number: треба бачити $clue, зараз $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'Праве число $number: треба бачити $clue, зараз $visible';
  }

  @override
  String get g55NoMatch => 'не збігається';

  @override
  String get g56Objective =>
      'Заповніть поле так, щоб у кожному рядку й стовпці кожне значення було раз, а всі знаки нерівності виконувалися.';

  @override
  String get g56Rule1 =>
      'У рядку чи стовпці поля N×N кожне значення від 1 до N — по разу.';

  @override
  String get g56Rule2 =>
      'Гострий кінець знака між клітинками показує на менше значення.';

  @override
  String get g56Rule3 =>
      'Торкніться клітинки, потім значення. Те саме ще раз очищає.';

  @override
  String get g56Rule4 => 'Задано лише деякі клітинки — решту підказують знаки.';

  @override
  String get g56Tip1 =>
      'Ланцюг однонаправлених знаків фіксує весь відрізок: на 5×5 a < b < c < d < e — це лише 1 2 3 4 5.';

  @override
  String get g56Tip2 => 'На більшому боці знака не буває 1, а на меншому — N.';

  @override
  String get g56Tip3 =>
      'Кожен знак потрібен — якщо якийсь можна не враховувати, десь є помилка.';

  @override
  String get g56AllSigns => 'Усі знаки виконані.';

  @override
  String get g56ValueRepeated => 'Значення повторюється в рядку чи стовпці.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count знаки порушено.',
      many: '$count знаків порушено.',
      few: '$count знаки порушено.',
      one: '$count знак порушено.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'Оберіть значення для цієї клітинки.';

  @override
  String g56ValueButton(Object value) {
    return 'Значення $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'значення $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'Знак між рядком $row1 стовпцем $col1 та рядком $row2 стовпцем $col2: перше менше';
  }

  @override
  String get g56Contradicted => 'порушено';

  @override
  String get g57Objective =>
      'Заповніть поле числами від 1 так, щоб кожне торкалося наступного.';

  @override
  String get g57Rule1 =>
      'Дотик рахується й по діагоналі, тож у числа до восьми сусідів.';

  @override
  String get g57Rule2 =>
      'Кожна клітинка зайнята рівно раз, і кожне число з’являється раз.';

  @override
  String get g57Rule3 =>
      'Торкніться клітинки, потім числа. Те саме ще раз очищає.';

  @override
  String get g57Rule4 => 'Перше й останнє числа завжди задані.';

  @override
  String get g57Tip1 =>
      'Ідіть від заданого числа — наступне може стати лише в сусідніх клітинках.';

  @override
  String get g57Tip2 =>
      'Якщо два задані числа близькі, порахуйте клітинки між ними: проміжок треба перекрити точно.';

  @override
  String get g57Tip3 =>
      'У кутової клітинки лише три сусіди, тож ланцюг зазвичай проходить крізь неї наскрізь.';

  @override
  String get g57ChainDone => 'Ланцюг проходить до кінця.';

  @override
  String get g57NumberTwice => 'Число використано більше одного разу.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count числа не торкаються наступного.',
      many: '$count чисел не торкаються наступного.',
      few: '$count числа не торкаються наступного.',
      one: '$count число не торкається наступного.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'Оберіть число для цієї клітинки.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилося $count клітинки — далі $next.',
      many: 'Залишилося $count клітинок — далі $next.',
      few: 'Залишилося $count клітинки — далі $next.',
      one: 'Залишилася $count клітинка — далі $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'уже стоїть';

  @override
  String get g57NextNeeded => 'наступне потрібне';

  @override
  String get g57NotTouchingNext => 'не торкається наступного';

  @override
  String get g58Objective =>
      'Заповніть поле числами від 1 так, щоб кожне стояло поруч із наступним.';

  @override
  String get g58Rule1 =>
      'Поруч — лише по горизонталі чи вертикалі, діагоналі не рахуються.';

  @override
  String get g58Tip1 =>
      'Маючи лише чотири напрямки, кутова клітинка має двох сусідів — там ланцюг повертає.';

  @override
  String get g58Tip2 =>
      'Між двома заданими числами з різницею 2 рівно одна клітинка, і вона торкається обох.';

  @override
  String get g58Tip3 =>
      'Це Хідато без діагоналей, тому кожен крок значно визначеніший.';

  @override
  String get g59Objective =>
      'Заповніть поле так, щоб у кожному рядку й стовпці цифри не повторювалися, а кожна зона давала своє число.';

  @override
  String get g59Rule1 => 'Торкніться клітинки, потім цифри, щоб вписати її.';

  @override
  String get g59Rule2 =>
      'Зона — група, обведена жирним; у мітці спершу дія: +12 чи ×24.';

  @override
  String get g59Rule3 => 'Віднімання й ділення рахуються в будь-якому порядку.';

  @override
  String get g59Rule4 => 'Зона з одним числом просто містить цю цифру.';

  @override
  String get g59Tip1 =>
      'У зони з двох клітинок із великим добутком зазвичай лише одна пара.';

  @override
  String get g59Tip2 =>
      'Починайте там, де зона перетинає майже повний рядок: зона звужує цифру, а рядок відсіює решту.';

  @override
  String get g59Tip3 =>
      'Калькудоку — та сама головоломка, що й «Арифметичні зони», тільки дія написана першою.';

  @override
  String get g60Objective =>
      'Заповніть кожну область числами від 1 до її розміру так, щоб однакові числа не торкалися.';

  @override
  String get g60Rule1 =>
      'В області з трьох клітинок стоять 1, 2 і 3 — по разу.';

  @override
  String get g60Rule2 =>
      'Дотик рахується й по діагоналі, тож число не може повторюватися в жодному з восьми сусідів.';

  @override
  String get g60Rule4 => 'Задані числа виділені жирним і не змінюються.';

  @override
  String get g60Tip1 =>
      'Починайте з найменших областей. В області з двох клітинок лише два варіанти.';

  @override
  String get g60Tip2 =>
      'Одиниця виключає 1 в усіх восьми клітинках довкола — це часто одразу визначає сусідню область.';

  @override
  String get g60Tip3 =>
      'Коли велика область огортає малу, зазвичай спершу розв’язується мала.';

  @override
  String get g60AllRegions => 'Усі області заповнені правильно.';

  @override
  String get g60RepeatedInRegion => 'Число повторюється всередині області.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пари сусідніх клітинок мають однакове число.',
      many: '$count пар сусідніх клітинок мають однакове число.',
      few: '$count пари сусідніх клітинок мають однакове число.',
      one: '$count пара сусідніх клітинок має однакове число.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'В області числа від 1 до $highest — оберіть одне.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилося $count клітинки.',
      many: 'Залишилося $count клітинок.',
      few: 'Залишилося $count клітинки.',
      one: 'Залишилася $count клітинка.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'завелике для цієї області';

  @override
  String g60Region(Object region, Object size) {
    return 'область $region, клітинок: $size';
  }

  @override
  String get g61Objective =>
      'Поділіть усе поле на області, по одній біля кожної точки, щоб кожна після пів оберту навколо своєї точки виглядала так само.';

  @override
  String get g61Rule1 =>
      'Кожна клітинка належить рівно одній області, і в кожній області рівно одна точка.';

  @override
  String get g61Rule2 =>
      'Область не змінюється при повороті на 180° навколо своєї точки.';

  @override
  String get g61Rule3 =>
      'Область має бути зв’язною: клітинки, що торкаються лише кутом, не з’єднані.';

  @override
  String get g61Rule4 =>
      'Торкніться клітинки, щоб віддати її найближчій галактиці, яка може її взяти. Ще дотик — наступна, утримання — очистити.';

  @override
  String get g61Tip1 =>
      'Кожен дотик займає клітинку та її дзеркальну одразу, тож ви завжди ставите симетричну пару.';

  @override
  String get g61Tip2 =>
      'Починайте з кутів і країв. Клітинка біля краю належить лише точці біля того ж краю, тож часто варіант один.';

  @override
  String get g61Tip3 =>
      'Точка посередині клітинки може володіти нею сама; точка на стороні чи куті — щонайменше двома чи чотирма.';

  @override
  String get g61AllWhole => 'Кожна галактика цілісна й симетрична.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count галактики не зв’язані.',
      many: '$count галактик не зв’язані.',
      few: '$count галактики не зв’язані.',
      one: '$count галактика не зв’язана.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки не мають дзеркальних у своїй галактиці.',
      many: '$count клітинок не мають дзеркальних у своїй галактиці.',
      few: '$count клітинки не мають дзеркальних у своїй галактиці.',
      one: '$count клітинка не має дзеркальної в своїй галактиці.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => 'Усі клітинки зайняті — перевірте форми.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилося $count клітинки. Заповнюється галактика $galaxy.',
      many: 'Залишилося $count клітинок. Заповнюється галактика $galaxy.',
      few: 'Залишилося $count клітинки. Заповнюється галактика $galaxy.',
      one: 'Залишилася $count клітинка. Заповнюється галактика $galaxy.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'Очистити мої клітинки';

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
  String get g61Unclaimed => 'вільна';

  @override
  String get g61Dot => 'точка';

  @override
  String g61OutOfReach(Object number) {
    return 'недосяжна для галактики $number';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count варіанта',
      many: '$count варіантів',
      few: '$count варіанти',
      one: '$count варіант',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'Зафарбуйте кожну клітинку світлим чи темним так, щоб кожен колір був однією областю і не було одноколірних квадратів 2×2.';

  @override
  String get g62Rule1 =>
      'Зв’язність — це з’єднання сторонами; дотик кутом не рахується.';

  @override
  String get g62Rule2 =>
      'Кожна клітинка стає того чи іншого кольору, порожніх немає.';

  @override
  String get g62Rule3 =>
      'Дотик перемикає клітинку: порожня, світла, темна, порожня.';

  @override
  String get g62Rule4 => 'Задані клітинки позначені й не змінюються.';

  @override
  String get g62Tip1 =>
      'Шукайте клітинку, де один колір утворив би квадрат 2×2. Тоді обов’язковий інший.';

  @override
  String get g62Tip2 =>
      'Колір не можна відрізати. Якщо зафарбовування розділило б область надвоє, клітинка іншого кольору.';

  @override
  String get g62Tip3 =>
      'З кутів зручно починати: кут і два його сусіди часто визначають один одного.';

  @override
  String get g62AllWhole => 'Обидві області цілісні, квадратів 2×2 немає.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count квадрата 2×2 одного кольору.',
      many: '$count квадратів 2×2 одного кольору.',
      few: '$count квадрати 2×2 одного кольору.',
      one: '$count квадрат 2×2 одного кольору.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'Світла область розпалася на частини.';

  @override
  String get g62DarkSplit => 'Темна область розпалася на частини.';

  @override
  String get g62BothSplit => 'Обидві області розпалися на частини.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилося зафарбувати $count клітинки.',
      many: 'Залишилося зафарбувати $count клітинок.',
      few: 'Залишилося зафарбувати $count клітинки.',
      one: 'Залишилося зафарбувати $count клітинку.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'Стерти мої кольори';

  @override
  String get g62Light => 'світла';

  @override
  String get g62Dark => 'темна';

  @override
  String get g62InBlock => 'в одноколірному квадраті 2 на 2';

  @override
  String get g63Objective =>
      'Повний набір доміно викладено, але межі між кістками зникли. Об’єднуйте сусідні клітинки в пари й знайдіть усі кістки.';

  @override
  String get g63Rule1 =>
      'Кожна кістка покриває дві клітинки зі спільною стороною.';

  @override
  String get g63Rule2 =>
      'Кожна кістка набору є рівно раз, тож двох однакових пар не буває.';

  @override
  String get g63Rule3 => 'Кожна клітинка належить рівно одній кістці.';

  @override
  String get g63Rule4 =>
      'Торкніться клітинки та сусідньої, щоб об’єднати; двічі — на парній, щоб роз’єднати.';

  @override
  String get g63Tip1 =>
      'Почніть з пари чисел, яка на полі трапляється лише раз: для неї є тільки одне місце.';

  @override
  String get g63Tip2 =>
      'Лічильник знизу показує, яких кісток ще бракує. Варто придивитися до чисел, що рідко трапляються.';

  @override
  String get g63Tip3 =>
      'У кутової клітинки лише два сусіди, тож вона часто визначається рано.';

  @override
  String get g63AllFound => 'Усі кістки знайдено.';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'Повторно використано: $dominoes.';
  }

  @override
  String get g63TapNeighbour => 'Тепер торкніться сусідньої клітинки.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилося знайти $count кістки.',
      many: 'Залишилося знайти $count кісток.',
      few: 'Залишилося знайти $count кістки.',
      one: 'Залишилося знайти $count кістку.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'Роз’єднати мої пари';

  @override
  String g63Set(Object range) {
    return 'Набір $range';
  }

  @override
  String get g63RevealDomino => 'Відкрити кістку';

  @override
  String g63Domino(Object low, Object high) {
    return 'Кістка $low $high';
  }

  @override
  String get g63ToFind => 'ще треба знайти';

  @override
  String get g63Found => 'знайдено';

  @override
  String get g63Paired => 'у парі';

  @override
  String get g63Unpaired => 'без пари';

  @override
  String get g63Duplicate => 'дубль кістки';

  @override
  String get g64Objective =>
      'Проведіть одну замкнену петлю через кружки. Вона йде між сусідніми клітинками, не перетинає себе й не мусить заходити в кожну.';

  @override
  String get g64Rule1 =>
      'Білий кружок: петля проходить прямо й повертає хоч в одній із сусідніх клітинок.';

  @override
  String get g64Rule2 =>
      'Чорний кружок: петля повертає на кружку й іде прямо крізь обидві сусідні клітинки.';

  @override
  String get g64Rule3 =>
      'Торкайтеся між двома сусідніми клітинками, щоб намалювати чи стерти відрізок.';

  @override
  String get g64Rule4 => 'Кожен кружок має лежати на петлі.';

  @override
  String get g64Tip1 =>
      'У чорного кружка на краю поля лише один спосіб повернути — почніть з нього.';

  @override
  String get g64Tip2 =>
      'Два білі кружки поруч мають іти прямо, тож петля проходить обидва і повертає одразу за ними.';

  @override
  String get g64Tip3 =>
      'Чорному кружку потрібні по дві прямі клітинки з кожного боку, тож біля краю в тому напрямку він стояти не може.';

  @override
  String get g64AllDone => 'Одна петля, усі кружки виконано.';

  @override
  String get g64TapBetween =>
      'Торкніться між клітинками, щоб намалювати відрізок.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки мають понад два відрізки.',
      many: '$count клітинок мають понад два відрізки.',
      few: '$count клітинки мають понад два відрізки.',
      one: '$count клітинка має понад два відрізки.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count вільного кінця — петля має замкнутися.',
      many: '$count вільних кінців — петля має замкнутися.',
      few: '$count вільні кінці — петля має замкнутися.',
      one: '$count вільний кінець — петля має замкнутися.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count кружка не виконано.',
      many: '$count кружків не виконано.',
      few: '$count кружки не виконано.',
      one: '$count кружок не виконано.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Намальовано $count відрізка.',
      many: 'Намальовано $count відрізків.',
      few: 'Намальовано $count відрізки.',
      one: 'Намальовано $count відрізок.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'Стерти мою петлю';

  @override
  String get g64Circles => 'Кружки';

  @override
  String get g64RevealSegment => 'Відкрити відрізок';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'Відрізок між рядком $row1 стовпцем $col1 та рядком $row2 стовпцем $col2';
  }

  @override
  String get g64Drawn => 'намальовано';

  @override
  String get g65Objective =>
      'Зафарбуйте клітинки так, щоб кожен кут із числом торкався рівно стількох зафарбованих, а всі незафарбовані з’єднувалися.';

  @override
  String get g65Rule1 =>
      'Число стоїть на куті, а не в клітинці, і рахує клітинки довкола: чотири всередині поля, дві на краю, одну в куті поля.';

  @override
  String get g65Rule2 =>
      'Незафарбовані клітинки — струмок, і він цілий: клітинки з’єднуються сторонами, а не лише кутами.';

  @override
  String get g65Rule3 =>
      'Дотик перемикає клітинку: порожня, зафарбована, чиста, порожня.';

  @override
  String get g65Rule4 =>
      'Позначка «чиста» — нотатка для вас, і струмок оцінюється за такими клітинками.';

  @override
  String get g65Tip1 => '0 одразу визначає всі клітинки довкола, як і 4.';

  @override
  String get g65Tip2 =>
      'Кут поля торкається однієї клітинки, тож його число — готова відповідь для неї.';

  @override
  String get g65Tip3 =>
      'Остерігайтеся зафарбованої діагоналі: клітинки, що торкаються лише кутом, не з’єднують струмок і ділять його надвоє.';

  @override
  String get g65AllDone => 'Усі кути збігаються, струмок цілий.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count кута вже не виконати.',
      many: '$count кутів уже не виконати.',
      few: '$count кути вже не виконати.',
      one: '$count кут уже не виконати.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'Струмок розпався на частини.';

  @override
  String get g65AllDecided => 'Усі клітинки визначені — перевірте кути.';

  @override
  String get g65ClearShading => 'Стерти мою штриховку';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'Кут $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => 'неможливо виконати';

  @override
  String get g65Clear => 'чиста';

  @override
  String get g65BesideBroken => 'біля кута, який уже не виконати';

  @override
  String get commonTurn => 'Повернути';

  @override
  String get commonFlip => 'Дзеркалити';

  @override
  String get commonPickPieceFirst => 'Спершу виберіть фігуру.';

  @override
  String get commonPieceNoFit => 'Ця фігура тут не поміститься.';

  @override
  String commonPiece(Object name) {
    return 'Фігура $name';
  }

  @override
  String get commonInTray => 'у лотку';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'на полі: рядок $row, стовпець $col';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'поворот $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return 'Розміщено фігур: $placed з $total.';
  }

  @override
  String get g66Objective =>
      'Зафарбуйте прямокутник біля кожного числа такої площі, як воно вказує, лишивши незафарбовану воду цілою.';

  @override
  String get g66Rule1 =>
      'Кожен зафарбований блок — прямокутник з одним числом, і його площа дорівнює цьому числу.';

  @override
  String get g66Rule2 => 'Два прямокутники не торкаються, навіть кутами.';

  @override
  String get g66Rule3 =>
      'Усі незафарбовані клітинки мають з’єднуватися сторонами.';

  @override
  String get g66Rule4 =>
      'Жоден квадрат 2×2 не може бути повністю незафарбованим.';

  @override
  String get g66Rule5 =>
      'Дотик перемикає клітинку: порожня, вода, зафарбована, порожня.';

  @override
  String get g66Tip1 =>
      '1 сама є прямокутником, тож усі клітинки довкола неї — вода.';

  @override
  String get g66Tip2 =>
      'Найсильніше правило про 2×2: якщо є квадрат води, якийсь прямокутник мусить зайти в нього.';

  @override
  String get g66Tip3 =>
      'Біля краю в числа менше форм: 6 за одну клітинку від краю може бути лише 2×3.';

  @override
  String get g66AllDone => 'Усі прямокутники на місці, вода ціла.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count квадрата 2×2 повністю з води.',
      many: '$count квадратів 2×2 повністю з води.',
      few: '$count квадрати 2×2 повністю з води.',
      one: '$count квадрат 2×2 повністю з води.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'Зафарбований блок не є прямокутником.';

  @override
  String get g66WrongNumber => 'Зафарбований блок не відповідає числу.';

  @override
  String get g66CornerTouch => 'Два блоки торкаються кутами.';

  @override
  String get g66WaterSplit => 'Вода розділена на частини.';

  @override
  String get g66AllDecided =>
      'Усі клітинки визначені — перевірте прямокутники.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилося визначити $count клітинки.',
      many: 'Залишилося визначити $count клітинок.',
      few: 'Залишилося визначити $count клітинки.',
      one: 'Залишилося визначити $count клітинку.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'вода';

  @override
  String get g67Objective =>
      'Ставте чорні трикутники в білі клітинки так, щоб кожна біла ділянка була прямокутником — прямим або під 45°.';

  @override
  String get g67Rule1 =>
      'Трикутник займає пів клітинки, розрізаної з кута в кут. Не більше одного на клітинку.';

  @override
  String get g67Rule2 =>
      'Число на чорній стіні рахує трикутники в клітинках поруч із нею.';

  @override
  String get g67Rule3 =>
      'Торкніться біля кута клітинки, щоб поставити туди трикутник; той самий кут ще раз прибирає.';

  @override
  String get g67Rule4 =>
      'Торкніться середини клітинки, щоб поставити точку — нотатку, що тут трикутника не буде.';

  @override
  String get g67Tip1 =>
      '0 означає, що всі клітинки поруч лишаються повністю білими.';

  @override
  String get g67Tip2 =>
      'Нахилені прямокутники мають трикутники по всьому краю; найменший ромб — із чотирьох.';

  @override
  String get g67Tip3 =>
      'Білий кут не може бути гострим: якщо ділянка закінчується клином 45°, щось поруч не так.';

  @override
  String get g67AllDone => 'Кожна біла ділянка — прямокутник.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count числа вже не виконати.',
      many: '$count чисел уже не виконати.',
      few: '$count числа вже не виконати.',
      one: '$count число вже не виконати.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle => 'Біла ділянка вже не стане прямокутником.';

  @override
  String get g67TapCorner =>
      'Торкніться кута клітинки, щоб поставити трикутник.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Поставлено $count трикутника.',
      many: 'Поставлено $count трикутників.',
      few: 'Поставлено $count трикутники.',
      one: 'Поставлено $count трикутник.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'Прибрати мої трикутники';

  @override
  String get g67Triangles => 'Трикутники';

  @override
  String g67WallNumbered(Object number) {
    return 'стіна з числом $number';
  }

  @override
  String get g67CannotMeet => 'неможливо виконати';

  @override
  String get commonSatisfied => 'виконано';

  @override
  String get g67TriNE => 'трикутник у північно-східному куті';

  @override
  String get g67TriSE => 'трикутник у південно-східному куті';

  @override
  String get g67TriSW => 'трикутник у південно-західному куті';

  @override
  String get g67TriNW => 'трикутник у північно-західному куті';

  @override
  String get g67Dotted => 'з точкою';

  @override
  String get g67BreaksRectangle => 'ламає прямокутник';

  @override
  String get g68Objective =>
      'Розміщуйте фігури на полі й прибирайте лінії якомога довше.';

  @override
  String get g68Rule1 =>
      'Перетягніть фігуру з лотка на поле. Або торкніться фігури, а потім місця для її середини.';

  @override
  String get g68Rule2 => 'Повністю заповнений рядок чи стовпець одразу зникає.';

  @override
  String get g68Rule3 =>
      'Фігури не повертаються. Три нові з’являються, коли розміщені всі три.';

  @override
  String get g68Rule4 =>
      'Гра закінчується, коли жодна з решти фігур не влазить.';

  @override
  String get g68Rule5 =>
      'Кожна поставлена клітинка дає 1 очко. Лінія — 10, а кілька разом — більше: 30 за дві, 60 за три.';

  @override
  String get g68Tip1 =>
      'Лишайте місце для великого квадрата 3×3 та прямої п’ятірки — їм треба найбільше.';

  @override
  String get g68Tip2 => 'Рядок і стовпець разом рахуються як дві лінії.';

  @override
  String get g68NoRoom => 'Не лишилося місця для жодної фігури.';

  @override
  String get g68TapMiddle => 'Торкніться, де буде середина фігури.';

  @override
  String get g68DragHint =>
      'Перетягніть фігуру або торкніться її, а потім клітинки.';

  @override
  String get g68Lines => 'Лінії';

  @override
  String get g68NoRoomBanner => 'Нема місця';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Підсумок: $score · $count лінії',
      many: 'Підсумок: $score · $count ліній',
      few: 'Підсумок: $score · $count лінії',
      one: 'Підсумок: $score · $count лінія',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'заповнено';

  @override
  String g68PieceOf(Object number) {
    return 'Фігура $number з 3';
  }

  @override
  String get g68Placed => 'поставлено';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count клітинки',
      many: '$count клітинок',
      few: '$count клітинки',
      one: '$count клітинка',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return 'ширина $width, висота $height';
  }

  @override
  String get g68FitsNowhere => 'ніде не поміститься';

  @override
  String get g69Objective =>
      'Заповніть темний силует усіма сімома фігурами: два великі трикутники, один середній, два малі, квадрат і паралелограм.';

  @override
  String get g69Rule1 =>
      'Перетягніть фігуру з лотка на поле або торкніться її, а потім поля.';

  @override
  String get g69Rule2 =>
      'Перетягуйте фігуру по полю, щоб рухати; торкніться, щоб вибрати.';

  @override
  String get g69Rule3 =>
      'Кнопками під полем поверніть вибрану фігуру на чверть, віддзеркальте чи поверніть у лоток.';

  @override
  String get g69Rule4 =>
      'Фігури не можуть накладатися чи виступати. Зараховується будь-яке заповнення.';

  @override
  String get g69Tip1 =>
      'Спершу ставте два великі трикутники — вони визначають більшість форми.';

  @override
  String get g69Tip2 => 'Лише паралелограм змінюється від віддзеркалення.';

  @override
  String get g69Tip3 =>
      'Фігуру намальовано повернутою на 45° від звичної картинки, тож класичний квадрат стоїть на куті.';

  @override
  String get g69Filled => 'Силует заповнено.';

  @override
  String get g69Overlap => 'Дві фігури накладаються.';

  @override
  String get g69Spill => 'Фігура виступає за контур.';

  @override
  String get g69DragHint => 'Перетягніть фігуру на силует.';

  @override
  String get g69BackToTray => 'Назад у лоток';

  @override
  String g69Board(Object name, Object covered) {
    return 'Поле, силует «$name», покрито $covered з 32 частин';
  }

  @override
  String get g69PieceLarge => 'великий трикутник';

  @override
  String get g69PieceMedium => 'середній трикутник';

  @override
  String get g69PieceSmall => 'малий трикутник';

  @override
  String get g69PieceSquare => 'квадрат';

  @override
  String get g69PieceParallelogram => 'паралелограм';

  @override
  String get g69Square => 'Квадрат';

  @override
  String get g69Rectangle => 'Прямокутник';

  @override
  String get g69Triangle => 'Трикутник';

  @override
  String get g69Parallelogram => 'Паралелограм';

  @override
  String get g69Trapezoid => 'Трапеція';

  @override
  String get g69House => 'Дім';

  @override
  String get g69Arrow => 'Стріла';

  @override
  String get g69Hexagon => 'Шестикутник';

  @override
  String get g69Sailboat => 'Вітрильник';

  @override
  String get g69Tent => 'Намет';

  @override
  String get g69Steps => 'Сходинки';

  @override
  String get g69Bridge => 'Міст';

  @override
  String get g69LetterT => 'Буква Т';

  @override
  String get g69Boot => 'Чобіт';

  @override
  String get g69Rocket => 'Ракета';

  @override
  String get g69Hourglass => 'Пісковий годинник';

  @override
  String get g69Lamp => 'Лампа';

  @override
  String get g69Chevron => 'Шеврон';

  @override
  String get g69Signpost => 'Дороговказ';

  @override
  String get g69Turtle => 'Черепаха';

  @override
  String get g70Objective =>
      'Укладіть усі дванадцять пентаміно в прямокутник без прогалин і накладань.';

  @override
  String get g70Rule1 =>
      'Виберіть фігуру в лотку. Поверніть чи віддзеркальте кнопками, а потім перетягніть або торкніться, де буде її середина.';

  @override
  String get g70Rule2 => 'Торкніться фігури на полі, щоб зняти її.';

  @override
  String get g70Rule3 =>
      'На кожному полі рівно 60 клітинок — дванадцять фігур по п’ять.';

  @override
  String get g70Rule4 =>
      'Годинник іде з першої фігури. Найкращий час зберігається для кожного поля.';

  @override
  String get g70Tip1 => 'Спершу заповнюйте кути й краї: X та U там незручні.';

  @override
  String get g70Tip2 =>
      'Замкнену прогалину, не кратну п’яти клітинкам, не заповнити — підказка скаже, коли фігури не складуться.';

  @override
  String get g70Tip3 => 'У 3×20 лише дві відповіді. У 6×10 — 2 339.';

  @override
  String get g70NoAnswer =>
      'Усі ці фігури лишити не можна — жодна відповідь їх не зберігає.';

  @override
  String get commonHintTimeout =>
      'Не вдалося вчасно знайти підказку. Спробуйте ще раз.';

  @override
  String get g70AllFit => 'Усі дванадцять фігур на місці.';

  @override
  String get g70TurnHint => 'Поверніть чи віддзеркальте, потім поставте.';

  @override
  String commonLevelNumber(Object number) {
    return 'Рівень $number';
  }

  @override
  String get commonLevelPrevious => 'Попередній рівень';

  @override
  String get commonLevelNext => 'Наступний рівень';

  @override
  String get commonRestartDeal => 'Почати цю роздачу знову';

  @override
  String get commonPar => 'Пар';

  @override
  String commonParIs(Object par) {
    return 'Пар — $par.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'Ідеальне рішення — пар $par.';
  }

  @override
  String get commonColorTeal => 'Бірюзовий';

  @override
  String get commonColorIndigo => 'Індиго';

  @override
  String get commonColorBrown => 'Коричневий';

  @override
  String get commonColorSilver => 'Срібний';

  @override
  String get g71Objective =>
      'Переливайте, доки в кожній пробірці не буде одного кольору.';

  @override
  String get g71Rule1 =>
      'Торкніться пробірки, потім тієї, куди лити. Переливається верхній колір, скільки влізе.';

  @override
  String get g71Rule2 =>
      'Лити можна на той самий колір або в порожню пробірку.';

  @override
  String get g71Rule3 =>
      '«Відмінити» повертає хід. Кожну роздачу можна розв’язати.';

  @override
  String get g71Tip1 => 'Якомога довше тримайте одну пробірку порожньою.';

  @override
  String get g71Tip2 =>
      'Якщо застрягли, підказка скаже, чи ще можна розв’язати позицію.';

  @override
  String get g71BallNoFit => 'Ця кулька туди не піде.';

  @override
  String get g71PourNoFit => 'Туди не можна перелити.';

  @override
  String get g71DeadEnd => 'Позицію не розв’язати — відмініть кілька ходів.';

  @override
  String get g71AllSorted => 'Усі пробірки відсортовано.';

  @override
  String get g71NoMoves => 'Ходів нема — відмініть або почніть знову.';

  @override
  String get g71TapBallTarget => 'Торкніться, куди покласти верхню кульку.';

  @override
  String get g71TapPourTarget => 'Торкніться, куди лити.';

  @override
  String get g71TapTube =>
      'Торкніться пробірки, потім тієї, куди перелити верхній колір.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Відсортовано за $count ходу',
      many: 'Відсортовано за $count ходів',
      few: 'Відсортовано за $count ходи',
      one: 'Відсортовано за $count хід',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return 'Пробірка $number з $count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'знизу догори: $colours';
  }

  @override
  String get g71Complete => 'готова';

  @override
  String get g72Objective =>
      'Переливайте, доки в кожній пробірці не буде одного кольору, рівень за рівнем.';

  @override
  String get g72Rule3 =>
      'Кожен рівень — незмінна головоломка: спочатку шість кольорів, наприкінці дванадцять. Усі розв’язуються.';

  @override
  String get g72Tip1 =>
      'Заповніть пробірку одним кольором рано: це звільнить місце для інших.';

  @override
  String get g72Tip2 =>
      'Підказкою перевіряйте, чи ще можна розв’язати позицію.';

  @override
  String get g73Objective =>
      'Переміщуйте кульки, доки в кожній пробірці не буде одного кольору.';

  @override
  String get g73Rule1 =>
      'Торкніться пробірки, потім тієї, куди йде верхня кулька. Рухається по одній.';

  @override
  String get g73Rule2 =>
      'Кульку можна класти на кульку того ж кольору або в порожню пробірку.';

  @override
  String get g73Tip1 =>
      'По одній кульці ходів більше, ніж переливанням — сплануйте порядок, перш ніж займати вільну пробірку.';

  @override
  String get g74Objective =>
      'Перестрибуйте фішки, доки не лишиться одна — в центральній лунці.';

  @override
  String get g74Rule1 =>
      'Торкніться фішки, потім порожньої лунки за два кроки вгору, вниз, ліворуч чи праворуч. Перестрибнута фішка знімається.';

  @override
  String get g74Rule2 =>
      'Гра закінчується, коли стрибати нікуди. Одна фішка в центрі — ідеально; що менше фішок, то краще.';

  @override
  String get g74Rule3 => '«Відмінити» повертає стрибок.';

  @override
  String get g74Tip1 => 'Спершу очистіть плечі хреста, потім середину.';

  @override
  String get g74Tip2 =>
      'До фішок, що застрягли в кутку плеча, вже не дістатися.';

  @override
  String get g74NoJump => 'Ця фішка не може стрибнути.';

  @override
  String get g74BadJump => 'Фішка стрибає через сусідню в порожню лунку.';

  @override
  String get g74DeadEnd => 'Позицію не завершити — відмініть кілька стрибків.';

  @override
  String get g74HintTimeout =>
      'Звідси вчасно не знайти підказку. Відмініть хід і спробуйте ще.';

  @override
  String get g74Solved => 'Одна фішка, і саме в потрібній лунці.';

  @override
  String get g74NotOnFinish => 'Одна фішка, але не в потрібній лунці.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Стрибків нема. Залишилося $count фішки.',
      many: 'Стрибків нема. Залишилося $count фішок.',
      few: 'Стрибків нема. Залишилося $count фішки.',
      one: 'Стрибків нема. Залишилася $count фішка.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'Торкніться підсвіченої лунки, щоб стрибнути.';

  @override
  String get g74TapPeg => 'Торкніться фішки, потім лунки для стрибка.';

  @override
  String get g74Pegs => 'Фішки';

  @override
  String get g74Jumps => 'Стрибки';

  @override
  String g74LeftCount(Object count) {
    return 'Лишилося: $count';
  }

  @override
  String get g74SolvedBang => 'Готово!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилося $count фішки',
      many: 'Залишилося $count фішок',
      few: 'Залишилося $count фішки',
      one: 'Залишилася $count фішка',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'Остання фішка стоїть у фінішній лунці.';

  @override
  String get g74UndoTryAnother => 'Відмініть і спробуйте інакше.';

  @override
  String get g74NextPattern => 'Далі';

  @override
  String get g74PatternPrevious => 'Попередній візерунок';

  @override
  String get g74PatternNext => 'Наступний візерунок';

  @override
  String get g74Peg => 'фішка';

  @override
  String get g74FinishHole => 'фінішна лунка';

  @override
  String get g74CanLand => 'можна стрибнути сюди';

  @override
  String get g75Objective =>
      'Зведіть кожен візерунок до однієї фішки в центрі ромба.';

  @override
  String get g75Rule2 =>
      'Кожен рівень починається з іншого візерунка. Остання фішка має стояти в обведеній лунці посередині.';

  @override
  String get g75Rule3 =>
      '«Відмінити» повертає стрибок. Кожен візерунок можна розв’язати.';

  @override
  String get g75Tip1 =>
      'Ідіть ззовні досередини: фішкам далеко від центру найважче повернутися.';

  @override
  String get g75Tip2 =>
      'Підказка також повідомить, коли позицію вже не завершити.';

  @override
  String get g75Cross => 'Хрест';

  @override
  String get g75LowCross => 'Низький хрест';

  @override
  String get g75LongCross => 'Довгий хрест';

  @override
  String get g75Plus => 'Плюс';

  @override
  String get g75Tee => 'Буква Т';

  @override
  String get g75Arrow => 'Стріла';

  @override
  String get g75Fountain => 'Фонтан';

  @override
  String get g75Ring => 'Кільце';

  @override
  String get g75Pyramid => 'Піраміда';

  @override
  String get g75Hourglass => 'Пісковий годинник';

  @override
  String get g75Window => 'Вікно';

  @override
  String get g75Diamond => 'Ромб';

  @override
  String get g75Square => 'Квадрат';

  @override
  String get g76Objective =>
      'Відсуньте інші машини, щоб червона виїхала через вихід праворуч.';

  @override
  String get g76Rule1 => 'Машини їдуть лише вперед і назад своєю смугою.';

  @override
  String get g76Rule2 =>
      'Тягніть машину або торкніться її, а потім клітинки в її смузі.';

  @override
  String get g76Rule3 =>
      'Один хід — один зсув на будь-яку відстань. Пар — найменша кількість ходів для рівня.';

  @override
  String get g76Tip1 =>
      'Думайте з кінця: що має рушити, перш ніж рушить та, що блокує червону?';

  @override
  String get g76Tip2 =>
      'Підказка завжди дає перший хід найкоротшого розв’язку.';

  @override
  String get g76CarBlocked =>
      'Машину попереду заблоковано. Здайте назад або звільніть шлях.';

  @override
  String get g76BlockNoSlide => 'Блок туди не зсунути.';

  @override
  String get g76WayOut => 'Вихід вільний!';

  @override
  String get g76LotEmpty => 'Стоянка порожня!';

  @override
  String get g76DragCar =>
      'Тягніть машину смугою або торкніться її та клітинки.';

  @override
  String get g76DragBlock =>
      'Тягніть блок смугою або торкніться його та клітинки.';

  @override
  String get g76TapLane => 'Торкніться клітинки в її смузі, щоб зсунути туди.';

  @override
  String g76TapCar(Object count) {
    return 'Торкніться машини, щоб рушити вперед, або тягніть. Лишилося: $count.';
  }

  @override
  String get g76FacingRight => 'капотом праворуч';

  @override
  String get g76FacingLeft => 'капотом ліворуч';

  @override
  String get g76FacingDown => 'капотом униз';

  @override
  String get g76FacingUp => 'капотом угору';

  @override
  String get g76LyingAcross => 'горизонтально';

  @override
  String get g76StandingUp => 'вертикально';

  @override
  String g76Target(Object letter) {
    return 'Ціль $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'Машина $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'від рядка $row1 стовпця $col1 до рядка $row2 стовпця $col2';
  }

  @override
  String get g77Objective =>
      'Пересувайте дерев’яні блоки, доки червоний не вийде через отвір праворуч.';

  @override
  String get g77Rule1 =>
      'Довгі блоки їздять ліворуч і праворуч, високі — вгору та вниз.';

  @override
  String get g77Rule2 =>
      'Тягніть блок або торкніться його, а потім клітинки в його смузі.';

  @override
  String get g77Rule3 =>
      'Один хід — один зсув на будь-яку відстань. Пар — найменша кількість ходів для рівня.';

  @override
  String get g77Tip1 =>
      'Знайдіть блок на шляху червоного, а потім — що блокує його.';

  @override
  String get g77Tip2 => 'Тридцять рівнів: від двох ходів до двадцяти п’яти.';

  @override
  String get g78Objective => 'Виведіть усі машини з парковки.';

  @override
  String get g78Rule1 =>
      'Машина виїжджає вперед — куди дивляться фари — щойно на шляху до краю нічого немає.';

  @override
  String get g78Rule2 =>
      'Торкніться машини, щоб їхала вперед якомога далі, а якщо шлях вільний — геть. Тягніть, щоб здати назад чи рушити смугою.';

  @override
  String get g78Rule3 =>
      'Один хід — один виїзд або зсув. Пар — найменша кількість ходів для рівня.';

  @override
  String get g78Tip1 =>
      'Заблокованій машині, можливо, треба здати назад, щоб пропустити поперечну.';

  @override
  String get g78Tip2 =>
      'Машини перед порожньою смугою завжди можуть виїхати першими.';

  @override
  String get g79Objective =>
      'Розставте й поверніть плитки так, щоб сусідні краї збігалися, а рівні були по периметру.';

  @override
  String get g79Rule1 =>
      'Торкніться плитки, щоб повернути на чверть за годинниковою стрілкою.';

  @override
  String get g79Rule2 =>
      'Перетягніть плитку на іншу, щоб поміняти, або затисніть одну й торкніться потрібного місця.';

  @override
  String get g79Rule3 =>
      'Краї збігаються, коли мають однаковий колір і символ.';

  @override
  String get g79Tip1 =>
      'Плитки з двома рівними краями — кутові, з одним — крайні.';

  @override
  String get g79Tip2 => 'Спершу зберіть рамку, потім рухайтеся всередину.';

  @override
  String get g79RedCircle => 'червоне коло';

  @override
  String get g79BlueTriangle => 'синій трикутник';

  @override
  String get g79YellowSquare => 'жовтий квадрат';

  @override
  String get g79GreenDiamond => 'зелений ромб';

  @override
  String get g79Flat => 'рівний';

  @override
  String get g79AllMatch => 'Усі краї збігаються.';

  @override
  String get g79TapWhere => 'Торкніться, куди поставити плитку.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count краю не збігаються.',
      many: '$count країв не збігаються.',
      few: '$count краї не збігаються.',
      one: '$count край не збігається.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фігурного краю на периметрі.',
      many: '$count фігурних країв на периметрі.',
      few: '$count фігурні краї на периметрі.',
      one: '$count фігурний край на периметрі.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'Торкніться — повернути, тягніть — поміняти.';

  @override
  String get g79HideMismatches => 'Сховати невідповідності';

  @override
  String get g79ShowMismatches => 'Показати невідповідності';

  @override
  String get g79PlacePiece => 'Поставити плитку';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'плитка: північ $north, схід $east, південь $south, захід $west';
  }

  @override
  String get g79PickedUp => 'піднята';

  @override
  String get g80Objective =>
      'Поставте дзеркала так, щоб лазер пройшов через усі цілі.';

  @override
  String get g80Rule1 =>
      'Торкніться порожньої клітинки, щоб поставити дзеркало; ще раз — повернути, втретє — прибрати.';

  @override
  String get g80Rule2 =>
      'На кожному рівні дзеркал рівно стільки, скільки треба.';

  @override
  String get g80Rule3 =>
      'Стіни зупиняють промінь. Сірі дзеркала нерухомі. Крізь цілі промінь проходить.';

  @override
  String get g80Tip1 => 'Простежте промінь назад від останньої цілі.';

  @override
  String get g80Tip2 => 'Нерухоме дзеркало може заощадити одне ваше.';

  @override
  String get g80NoMirrors => 'Дзеркал не лишилося — перемістіть поставлене.';

  @override
  String get g80AllLit => 'Усі цілі освітлені.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: 'Освітлено $lit з $all цілі.',
      many: 'Освітлено $lit з $all цілей.',
      few: 'Освітлено $lit з $all цілей.',
      one: 'Освітлено $lit з $all цілі.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'Дзеркала';

  @override
  String get g80Lit => 'Світять';

  @override
  String get g80Target => 'ціль';

  @override
  String get g80TargetLit => 'світиться';

  @override
  String get g80YourMirror => 'ваше дзеркало';

  @override
  String get g80FixedMirror => 'нерухоме дзеркало';

  @override
  String get commonRestartPuzzle => 'Почати головоломку знову';

  @override
  String commonRowNumber(Object number) {
    return 'Рядок $number';
  }

  @override
  String get commonColorAmber => 'Бурштиновий';

  @override
  String get g81Objective =>
      'Знайдіть приховані у скрині дзеркала, витративши якомога менше лазерів.';

  @override
  String get g81Rule1 =>
      'Торкніться порту на краю, щоб пустити лазер. Місця входу й виходу позначаються однаковим числом.';

  @override
  String get g81Rule2 =>
      'Торкніться клітинки, щоб позначити дзеркало: /, потім \\, потім нічого.';

  @override
  String get g81Rule3 =>
      'Натисніть «Перевірити», коли вважаєте, що знайшли. Успіх — якщо кожен лазер виходив би з вашої скрині так само, як зі справжньої. Хибна перевірка коштує 5.';

  @override
  String get g81Tip1 =>
      'Лазер, що вийшов навпроти входу, не перетнув жодного дзеркала.';

  @override
  String get g81Tip2 =>
      'Рахунок — це пущені лазери плюс хибні перевірки; що менше, то краще.';

  @override
  String get g81Top => 'верх';

  @override
  String get g81Right => 'праворуч';

  @override
  String get g81Bottom => 'низ';

  @override
  String get g81Left => 'ліворуч';

  @override
  String get g81AlreadyFired => 'Уже пущено — цей лазер усе сказав.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ще ні: $count лазера вийшли б інакше. Це коштує $cost.',
      many: 'Ще ні: $count лазерів вийшли б інакше. Це коштує $cost.',
      few: 'Ще ні: $count лазери вийшли б інакше. Це коштує $cost.',
      one: 'Ще ні: $count лазер вийшов би інакше. Це коштує $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'Ви їх знайшли.';

  @override
  String get g81TapPort => 'Торкніться порту на краю, щоб пустити лазер.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return 'Позначено дзеркал: $marked з $total.';
  }

  @override
  String get g81RestartBox => 'Почати цю скриню знову';

  @override
  String get g81Lasers => 'Лазери';

  @override
  String g81FoundScore(Object score) {
    return 'Знайдено з рахунком $score';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лазера',
      many: '$count лазерів',
      few: '$count лазери',
      one: '$count лазер',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хибної перевірки',
      many: '$count хибних перевірок',
      few: '$count хибні перевірки',
      one: '$count хибна перевірка',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'Нова скриня';

  @override
  String get commonCheck => 'Перевірити';

  @override
  String get g81ShowMirror => 'Показати дзеркало';

  @override
  String g81Port(Object side, Object number) {
    return 'Порт: $side $number';
  }

  @override
  String get g81Fire => 'пуск';

  @override
  String g81Shot(Object label) {
    return 'постріл $label';
  }

  @override
  String get g81Mirror => 'дзеркало';

  @override
  String get g81Marked => 'позначка';

  @override
  String get g82Objective =>
      'Викресліть числа так, щоб решта в кожному рядку й стовпці давала суму збоку — без повторів цифр.';

  @override
  String get g82Rule1 =>
      'Торкніться числа, щоб викреслити; ще раз — повернути.';

  @override
  String get g82Rule2 =>
      'Утримуйте число, щоб обвести його як те, що точно лишається.';

  @override
  String get g82Rule3 =>
      'Число праворуч — мета рядка, знизу — стовпця. Кожна головоломка має одну відповідь.';

  @override
  String get g82Tip1 => 'Дві однакові цифри в рядку: хоч одну треба прибрати.';

  @override
  String get g82Tip2 =>
      'Якщо сума чисел рядка вже дорівнює меті, лишаються всі.';

  @override
  String get g82AllMet => 'Усі суми зійшлися без повторів.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count числа повторюються в готовому рядку чи стовпці.',
      many: '$count чисел повторюються в готовому рядку чи стовпці.',
      few: '$count числа повторюються в готовому рядку чи стовпці.',
      one: '$count число повторюється в готовому рядку чи стовпці.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return 'Зійшлося сум: $met з $total.';
  }

  @override
  String get g82HideRepeats => 'Сховати повтори';

  @override
  String get g82ShowRepeats => 'Показати повтори';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, мета $target, зараз $sum';
  }

  @override
  String get g82CrossedOut => 'викреслено';

  @override
  String get g82Circled => 'в кружку';

  @override
  String get g82RepeatsLine => 'повтор у готовій лінії';

  @override
  String get g83Objective =>
      'Заповніть поле так, щоб кожен рядок, стовпець і обведена область містили кожну цифру раз.';

  @override
  String get g83Rule1 =>
      'Області неправильної форми: обведені жирним і мають стільки клітинок, скільки ширина поля.';

  @override
  String get g83Rule2 =>
      'Торкніться клітинки, потім цифри. Цифри, що порушують правило, червоніють.';

  @override
  String get g83Rule3 => 'Кожна головоломка має рівно одну відповідь.';

  @override
  String get g83Tip1 =>
      'Області, що заходять у рядок чи стовпець, можуть закріпити цифру в частині рядка поза ними.';

  @override
  String get g83ClearDigits => 'Стерти мої цифри';

  @override
  String get g83Empty => 'Пусто';

  @override
  String get g83Dealing => 'Створюємо головоломку…';

  @override
  String g83InCage(Object count, Object sum) {
    return 'у зоні з кількістю клітинок $count, сума $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return 'коло стрілки з кількістю клітинок $count';
  }

  @override
  String get g83OnArrow => 'на стрілці';

  @override
  String get g84Objective =>
      'Заповніть поле так, щоб у рядках, стовпцях і квадратах цифри не повторювалися, а сума на кожній стрілці дорівнювала цифрі в її колі.';

  @override
  String get g84Rule1 =>
      'Стрілка починається з кола. Клітинки вздовж неї дають суму цифри в колі; вони можуть повторюватися, якщо не в одному рядку, стовпці чи квадраті.';

  @override
  String get g84Tip1 =>
      'Коло завжди більше за будь-яку окрему цифру на стрілці.';

  @override
  String get g84Tip2 =>
      'Стрілка на дві клітинки в полі 1–9 не може мати в колі 1 чи 2.';

  @override
  String get g85Objective =>
      'Заповніть поле так, щоб у рядках, стовпцях і квадратах цифри не повторювалися, а цифри в кожній пунктирній зоні давали число в її куті.';

  @override
  String get g85Rule1 => 'У зоні цифри не повторюються.';

  @override
  String get g85Rule3 =>
      'Кожна головоломка має одну відповідь, часто без жодної заданої цифри.';

  @override
  String get g85Tip1 =>
      'Усі рядки, стовпці й квадрати мають однакову суму: 21 на 6×6, 45 на 9×9.';

  @override
  String get g85Tip2 => 'Зона з двох клітинок із сумою 3 містить лише 1 і 2.';

  @override
  String get g86Objective =>
      'Розставте N ферзів на дошці N×N так, щоб жодні два не стояли в одному рядку, стовпці чи діагоналі, — а потім знайдіть усі інші способи.';

  @override
  String get g86Rule1 =>
      'Торкніться клітинки, щоб поставити ферзя; ще раз — прибрати.';

  @override
  String get g86Rule2 =>
      'Ферзі, що б’ють один одного, червоніють. Затінені клітинки під боєм.';

  @override
  String get g86Rule3 =>
      'Для кожного розміру кількість відповідей стала: 2 на 4×4, 92 на 8×8. Знайдені зберігаються.';

  @override
  String get g86Tip1 =>
      'По ферзю в кожному рядку та стовпці — починайте згори й ідіть униз.';

  @override
  String get g86Tip2 => 'Ферзь у кутку перекриває цілу діагональ.';

  @override
  String get g86HintSolved => 'Розв’язано з підказкою — в колекцію не додано.';

  @override
  String get g86FoundBefore =>
      'Це вже знайдено. Очистіть дошку й спробуйте інше.';

  @override
  String get g86NoAnswer =>
      'З цими ферзями відповіді немає — приберіть одного.';

  @override
  String get g86NoAttack => 'Жоден ферзь не б’є іншого.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ферзя під боєм.',
      many: '$count ферзів під боєм.',
      few: '$count ферзі під боєм.',
      one: '$count ферзь під боєм.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилося поставити $count ферзя.',
      many: 'Залишилося поставити $count ферзів.',
      few: 'Залишилося поставити $count ферзі.',
      one: 'Залишилося поставити $count ферзя.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'Сховати клітинки під боєм';

  @override
  String get g86ShowAttacked => 'Показати клітинки під боєм';

  @override
  String get g86Queens => 'Ферзі';

  @override
  String get g86NewAnswer => 'Нова відповідь!';

  @override
  String g86AllFound(Object total, Object size) {
    return 'Ви знайшли всі $total для $size×$size.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return 'Знайдено $found з $total для $size×$size.';
  }

  @override
  String get g86FindAnother => 'Шукати ще';

  @override
  String get g86Clear => 'Очистити';

  @override
  String get g86Queen => 'ферзь';

  @override
  String get g86UnderAttackState => 'під боєм';

  @override
  String get g86Attacked => 'під боєм';

  @override
  String get g87Objective =>
      'Ведіть коня так, щоб він побував на кожній клітинці дошки рівно раз.';

  @override
  String get g87Rule1 =>
      'Торкніться клітинки, щоб поставити туди коня. На 5×5 почати можна лише з позначених.';

  @override
  String get g87Rule2 =>
      'Далі торкайтеся підсвічених: кінь ходить на дві клітинки в один бік і одну в інший.';

  @override
  String get g87Rule3 =>
      '«Відмінити» повертає хід. Число показує, коли клітинку відвідано.';

  @override
  String get g87Tip1 =>
      'Спершу відвідуйте клітинки з малою кількістю виходів — кути та краї.';

  @override
  String get g87Tip2 =>
      'Якщо завжди йти туди, звідки найменше подальших ходів, обхід майже завжди знайдеться.';

  @override
  String get g87NoStart =>
      'Звідти обхід не почати — оберіть позначену клітинку.';

  @override
  String get g87BadMove =>
      'Кінь ходить на дві клітинки в один бік і одну в інший, на ще не відвідану клітинку.';

  @override
  String get g87TapMarked => 'Торкніться позначеної клітинки.';

  @override
  String get g87NoTourQuick =>
      'Обхід звідси швидко не знайшовся — відмініть хід.';

  @override
  String get g87NoTourFinish => 'Звідси обхід не завершити — відмініть ходи.';

  @override
  String get g87AllVisited => 'Усі клітинки відвідано!';

  @override
  String get g87TapPlace => 'Торкніться клітинки, щоб поставити коня.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ходів нема після $count клітинки — відмініть і спробуйте інакше.',
      many: 'Ходів нема після $count клітинок — відмініть і спробуйте інакше.',
      few: 'Ходів нема після $count клітинок — відмініть і спробуйте інакше.',
      one: 'Ходів нема після $count клітинки — відмініть і спробуйте інакше.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилося $count клітинки.',
      many: 'Залишилося $count клітинок.',
      few: 'Залишилося $count клітинки.',
      one: 'Залишилася $count клітинка.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'Відвідано';

  @override
  String get g87FullTour => 'Повний обхід!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Глухий кут після $count клітинки',
      many: 'Глухий кут після $count клітинок',
      few: 'Глухий кут після $count клітинок',
      one: 'Глухий кут після $count клітинки',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'Усі клітинки по разу, всього: $count.';
  }

  @override
  String get g87UndoAnother => 'Відмініть і знайдіть інший шлях.';

  @override
  String g87Knight(Object move) {
    return 'кінь, хід $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'відвідано на ході $move';
  }

  @override
  String get g87NotVisited => 'не відвідано';

  @override
  String get g87CanJump => 'кінь може стрибнути сюди';

  @override
  String get g87CanStart => 'звідси можна почати обхід';

  @override
  String get g88Objective =>
      'Розфарбуйте кожну країну так, щоб сусідні країни зі спільним кордоном мали різні кольори.';

  @override
  String get g88Rule1 =>
      'Оберіть колір унизу й торкніться країни. Той самий колір ще раз або гумка очищає.';

  @override
  String get g88Rule2 =>
      'Країни, що торкаються лише кутом, не мають спільного кордону.';

  @override
  String get g88Rule3 =>
      'Країни з крапкою вже розфарбовані й не змінюються. Відповідь лише одна.';

  @override
  String get g88Rule4 => 'Кордон між країнами одного кольору стає червоним.';

  @override
  String get g88Tip1 =>
      'Шукайте країну, чиї сусіди вже мають три кольори: їй дістається четвертий.';

  @override
  String get g88Tip2 =>
      'Кожен колір має свою позначку, тож їх можна розрізнити й не бачачи кольорів.';

  @override
  String g88ColouredIn(Object time) {
    return 'Розфарбовано за $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count країни',
      many: '$count країн',
      few: '$count країни',
      one: '$count країна',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'Нова карта';

  @override
  String get g88AllColoured => 'Усі країни розфарбовано!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count країни мають конфлікт із сусідами.',
      many: '$count країн мають конфлікт із сусідами.',
      few: '$count країни мають конфлікт із сусідами.',
      one: '$count країна має конфлікт із сусідом.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'Оберіть колір і торкніться країни.';

  @override
  String g88Paint(Object colour) {
    return 'Фарбувати: $colour';
  }

  @override
  String get g88Eraser => 'Гумка';

  @override
  String g88Country(Object number) {
    return 'Країна $number';
  }

  @override
  String get g88Uncoloured => 'без кольору';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'межує з $count країни',
      many: 'межує з $count країнами',
      few: 'межує з $count країнами',
      one: 'межує з $count країною',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'того ж кольору, що й сусід';

  @override
  String get g89Objective =>
      'Обведіть кожну лінію рівно раз, не відриваючи пера.';

  @override
  String get g89Rule1 =>
      'Торкніться точки, щоб поставити перо, і ведіть по лініях — або торкайтеся обведених точок по черзі.';

  @override
  String get g89Rule2 =>
      'Лінію можна провести лише раз. «Відмінити» повертає останню.';

  @override
  String get g89Rule3 =>
      'Якщо решту ліній уже не провести, вам одразу скажуть.';

  @override
  String get g89Tip1 =>
      'Порахуйте лінії біля точок. Якщо дві мають непарне число, почніть з однієї — закінчите в іншій.';

  @override
  String get g89Tip2 =>
      'Не переходьте лінією, яка є єдиним шляхом назад до ще не проведених.';

  @override
  String get g89AllDrawn => 'Усі лінії проведено!';

  @override
  String get g89TouchDot => 'Торкніться точки, щоб поставити перо.';

  @override
  String get g89Stuck => 'З цієї точки ліній нема — відмініть.';

  @override
  String get g89CannotFinish => 'Решту ліній уже не провести — відмініть.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилося $count лінії.',
      many: 'Залишилося $count ліній.',
      few: 'Залишилося $count лінії.',
      one: 'Залишилася $count лінія.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'Почати малюнок знову';

  @override
  String get g89Lines => 'Лінії';

  @override
  String g89DrawnIn(Object time) {
    return 'Намальовано за $time';
  }

  @override
  String get g89NewDrawing => 'Новий малюнок';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лінії',
      many: '$count ліній',
      few: '$count лінії',
      one: '$count лінія',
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
      other: 'Залишилося ліній: $left з $total',
      many: 'Залишилося ліній: $left з $total',
      few: 'Залишилося ліній: $left з $total',
      one: 'Залишилося ліній: $left з $total',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'перо тут';

  @override
  String get g89CanDraw => 'можна вести сюди';

  @override
  String get g90Objective =>
      'Знаходьте трійки, поки не закінчиться колода, якомога швидше.';

  @override
  String get g90Rule1 =>
      'Кожна карта має чотири ознаки: кількість знаків, колір, форму й заливку.';

  @override
  String get g90Rule2 =>
      'Три карти — трійка, коли кожна ознака в усіх трьох однакова або в усіх різна.';

  @override
  String get g90Rule3 =>
      'Торкніться трьох карт. Трійка знімається й замінюється; якщо ні — дізнаєтеся, яка ознака заважає.';

  @override
  String get g90Rule4 => 'Якщо на столі трійки нема, роздаються ще три карти.';

  @override
  String get g90Tip1 =>
      'Для будь-яких двох карт є рівно одна третя. Оберіть дві, вирахуйте третю й знайдіть її.';

  @override
  String get g90Tip2 =>
      'Підказка обирає дві карти трійки, але тоді час не зараховується.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count кола',
      many: '$count кіл',
      few: '$count кола',
      one: '$count коло',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count трикутника',
      many: '$count трикутників',
      few: '$count трикутники',
      one: '$count трикутник',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count квадрата',
      many: '$count квадратів',
      few: '$count квадрати',
      one: '$count квадрат',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'синій';

  @override
  String get g90Amber => 'бурштиновий';

  @override
  String get g90Pink => 'рожевий';

  @override
  String get g90Solid => 'суцільний';

  @override
  String get g90Striped => 'смугастий';

  @override
  String get g90Outlined => 'контурний';

  @override
  String get g90FeatCount => 'кількість';

  @override
  String get g90FeatColour => 'колір';

  @override
  String get g90FeatShape => 'форма';

  @override
  String get g90FeatFill => 'заливка';

  @override
  String g90NotTriple(Object features) {
    return 'Не трійка: не всі однакові й не всі різні — $features.';
  }

  @override
  String get g90Triple => 'Трійка!';

  @override
  String get g90CardsAdded => 'Трійки на столі нема — додано 3 карти.';

  @override
  String get g90HintPicked => 'Дві карти трійки обрано — знайдіть третю.';

  @override
  String g90DeckCleared(Object time) {
    return 'Колоду розібрано за $time';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count трійки',
      many: '$count трійок',
      few: '$count трійки',
      one: '$count трійка',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count помилки',
      many: '$count помилок',
      few: '$count помилки',
      one: '$count помилка',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'Колода: $deck  ·  Помилки: $misses';
  }

  @override
  String get g90TapThree => 'Торкніться трьох карт, що утворюють трійку.';

  @override
  String g90Card(Object number) {
    return 'Карта $number';
  }

  @override
  String get commonPicked => 'обрано';

  @override
  String get g93Objective => 'Знайдіть правило п’яти чисел і назвіть шосте.';

  @override
  String get g93Rule1 =>
      'Введіть відповідь на клавіатурі й натисніть «Перевірити». Є дві спроби.';

  @override
  String get g93Rule2 =>
      'Серед 50 видів послідовностей гри кожне завдання має одну відповідь; правило покажуть опісля.';

  @override
  String get g93Rule3 =>
      'Правильні відповіді поспіль дають серію. Помилка, здача чи пропуск її обривають; відповідь після підказки її зберігає, але не збільшує.';

  @override
  String get g93Tip1 =>
      'Дивіться на різниці між числами. Якщо вони змінюються — на різниці різниць.';

  @override
  String get g93Tip2 =>
      'Якщо числа ростуть дуже швидко, діліть кожне на попереднє.';

  @override
  String get g93Tip3 => 'Підказка покаже різниці.';

  @override
  String g93NotValue(Object value) {
    return 'Не $value — ще одна спроба.';
  }

  @override
  String get g93Tries => 'Спроби';

  @override
  String g93SeqLabel(Object terms) {
    return 'Послідовність $terms, а далі?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'Ваша відповідь $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'Різниці: $gaps';
  }

  @override
  String get g93NextSequence => 'Далі';

  @override
  String get g93GiveUp => 'Здаюся';

  @override
  String get g93RightHint => 'Правильно, з підказкою.';

  @override
  String g93AnswerIs(Object answer) {
    return 'Відповідь: $answer.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'Щоразу додаємо $a.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'Щоразу віднімаємо $a.';
  }

  @override
  String get g93SeqDoubleEach => 'Щоразу подвоюємо.';

  @override
  String get g93SeqTriple => 'Щоразу множимо на 3.';

  @override
  String get g93SeqTimesTen => 'Щоразу множимо на 10.';

  @override
  String get g93SeqHalve => 'Щоразу ділимо на 2.';

  @override
  String get g93SeqSquares => 'Квадрати чисел: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'По черзі додаємо $a, потім $b.';
  }

  @override
  String get g93SeqEachTwice => 'Кожне число двічі, по зростанню.';

  @override
  String get g93SeqTriangles => 'Трикутні числа: щоразу додаємо на 1 більше.';

  @override
  String get g93SeqCubes => 'Куби чисел: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'Сума двох попередніх чисел.';

  @override
  String get g93SeqTimesFour => 'Щоразу множимо на 4.';

  @override
  String get g93SeqTimesFive => 'Щоразу множимо на 5.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return 'Додаємо $a, потім $b, потім $c: крок росте на 1.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return 'Додаємо $a, потім $b, потім $c: крок росте на $k.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'Квадрати чисел плюс $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'Квадрати чисел мінус 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'Подвоюємо й додаємо $a.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'Подвоюємо й віднімаємо $a.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return 'Множимо на 3 й віднімаємо $a.';
  }

  @override
  String get g93SeqPrimes => 'Прості числа.';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2, 2 × 3, 3 × 4 і так далі.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return 'Додаємо $a, потім $b, потім $c: крок подвоюється.';
  }

  @override
  String get g93SeqOddSquares => 'Квадрати непарних чисел.';

  @override
  String get g93SeqSquaresDown => 'Квадрати чисел за спаданням.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'По черзі додаємо $a і віднімаємо $b.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'Дві послідовності чергуються: одна додає $a, інша $b.';
  }

  @override
  String get g93SeqPowersMinusOne => 'На 1 менше за 2, 4, 8, 16 і так далі.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'По черзі подвоюємо й додаємо $a.';
  }

  @override
  String get g93SeqTimesOneMore =>
      'Множимо на 2, потім на 3, потім на 4 і так далі.';

  @override
  String get g93SeqAddThreeBefore => 'Сума трьох попередніх чисел.';

  @override
  String get g93SeqDoubleAddBefore =>
      'Подвоюємо останнє число й додаємо попереднє.';

  @override
  String get g93SeqStepsSquares => 'Додаємо 1, потім 4, 9, 16: квадрати чисел.';

  @override
  String get g93SeqStepsPrimes => 'Додаємо 2, потім 3, 5, 7: прості числа.';

  @override
  String get g93SeqTetrahedral =>
      'По черзі додаємо трикутні числа 1, 3, 6, 10 …';

  @override
  String get g93SeqCubesPlusOne => 'Куби чисел плюс 1.';

  @override
  String get g93SeqCentredSquares => 'Додаємо 4, потім 8, 12: крок росте на 4.';

  @override
  String get g93SeqPowersPlusN => '2ⁿ + n: степінь двійки плюс номер місця.';

  @override
  String get g93SeqCollatz => 'Парне ділимо на 2; непарне: на 3 і плюс 1.';

  @override
  String get g93SeqAddDigits => 'Додаємо до числа суму його цифр.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'Дописуємо в кінець ще одну $a.';
  }

  @override
  String get g93SeqNextDigit => 'Дописуємо в кінець наступну цифру.';

  @override
  String get g93SeqTimesMinusTwo => 'Щоразу множимо на −2.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return 'Віднімаємо $a, потім $b, потім $c: щоразу на 1 більше.';
  }

  @override
  String get g93SeqDivideThree => 'Щоразу ділимо на 3.';

  @override
  String get g93SeqTimesTwoThree => 'По черзі множимо на 2, потім на 3.';

  @override
  String get g93SeqPrimeSquares => 'Квадрати простих чисел.';

  @override
  String get g93SeqSumBefore => 'Кожне число — сума всіх попередніх.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'По черзі додаємо $a і подвоюємо.';
  }

  @override
  String get commonOpAdd => 'Додати';

  @override
  String get commonOpSubtract => 'Відняти';

  @override
  String get commonOpMultiply => 'Помножити';

  @override
  String get commonOpDivide => 'Поділити';

  @override
  String commonPlace(Object number) {
    return 'Поставити $number';
  }

  @override
  String get commonUsed => 'використано';

  @override
  String commonMadeFrom(Object expression) {
    return 'отримано з $expression';
  }

  @override
  String get commonRound => 'Раунд';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count очка',
      many: '$count очок',
      few: '$count очки',
      one: '$count очко',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'Далі';

  @override
  String get commonRight => 'Правильно!';

  @override
  String get commonMinus => 'Мінус';

  @override
  String get commonLives => 'Життя';

  @override
  String get commonOutOfLives => 'Життя скінчилися';

  @override
  String commonRightCount(Object count) {
    return 'Правильно: $count';
  }

  @override
  String get commonNewRun => 'Новий забіг';

  @override
  String get commonYourPick => 'ваш вибір';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунди',
      many: '$count секунд',
      few: '$count секунди',
      one: '$count секунда',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'Використайте всі чотири числа по разу з + − × ÷, щоб отримати 24.';

  @override
  String get g91Rule1 =>
      'Торкніться числа, дії та іншого числа: вони стають результатом на місці другого.';

  @override
  String get g91Rule2 =>
      'Продовжуйте, поки не лишиться одне число. Якщо це 24 — ви перемогли.';

  @override
  String get g91Rule3 => 'Ділення точне — дроби на кшталт 8/3 зберігаються.';

  @override
  String get g91Rule4 =>
      '«Відмінити» повертає крок. Кожна роздача має розв’язок.';

  @override
  String get g91Rule5 =>
      'Розв’язуйте поспіль, щоб тримати серію. Підказка, відповідь чи пропуск її обривають.';

  @override
  String get g91Tip1 =>
      'Шукайте два числа, що разом дають 24 — 3 і 8, 4 і 6, 2 і 12, — і складіть одне з них з решти.';

  @override
  String get g91Tip2 =>
      'Складні роздачі потребують дробу по дорозі або мають дуже мало відповідей.';

  @override
  String get g91DivZero => 'Ділити на нуль не можна.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'Вийшло $value, а не 24 — відмініть і спробуйте ще.';
  }

  @override
  String get g91NoLonger => 'З цих чисел 24 вже не вийде — відмініть.';

  @override
  String g91NextStep(Object step) {
    return 'Наступний крок: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression — з допомогою';
  }

  @override
  String get g91NextDeal => 'Далі';

  @override
  String get g91OneAnswer => 'Одна відповідь';

  @override
  String get g91TapNumber => 'Торкніться числа.';

  @override
  String get g91NowOperation => 'Тепер дія — або інше число.';

  @override
  String get g91NowSecond => 'Тепер друге число.';

  @override
  String get g91Answer => 'Відповідь';

  @override
  String get g92Objective =>
      'Комбінуйте шість чисел з + − × ÷, щоб якомога ближче підійти до цілі.';

  @override
  String get g92Rule2 =>
      'Кожен крок має давати ціле число більше нуля. Не обов’язково використовувати всі числа.';

  @override
  String get g92Rule3 =>
      'Влучите в ціль — раунд завершено. Інакше натисніть «Готово»: зарахується найближче число.';

  @override
  String get g92Rule4 =>
      'Точно — 10 очок, у межах 5 — 7, у межах 10 — 5. Гра — п’ять раундів; кожну ціль можна отримати точно.';

  @override
  String get g92Tip1 =>
      'Спершу наблизьтеся великими числами, а потім виправте різницю малими.';

  @override
  String get g92Tip2 =>
      'Зазвичай шлях такий: помножити на мале число й додати чи відняти інше.';

  @override
  String get g92SubOrder =>
      'Віднімайте менше від більшого — результат більший за нуль.';

  @override
  String get g92NotExact => 'Без остачі не ділиться.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'Точно! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'Найближче: $value, різниця $off. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'Один зі шляхів: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'Раунди: $scores (з $max)';
  }

  @override
  String get g92Dealing => 'Роздаємо…';

  @override
  String g92TargetLabel(Object target) {
    return 'Ціль $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'Поки найближче: $value (різниця $off).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Готово — $count очка',
      many: 'Готово — $count очок',
      few: 'Готово — $count очки',
      one: 'Готово — $count очко',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective => 'Знайдіть один із п’яти, що не пасує до решти.';

  @override
  String get g94Rule1 =>
      'Чотири мають щось спільне: форму, колір, тип числа чи групу слів. Торкніться п’ятого.';

  @override
  String get g94Rule2 =>
      'У кожному раунді одна відповідь; причину покажуть після вибору.';

  @override
  String get g94Rule3 => 'Забіг — 100 раундів і 3 життя. Помилка коштує життя.';

  @override
  String get g94Rule4 =>
      'Раунди складніші: форми різняться більше, правила чисел тонші, а слова з ближчих груп.';

  @override
  String get g94Tip1 =>
      'Перевіряйте ознаки по черзі: у фігур — форму, колір, заливку й розмір.';

  @override
  String get g94Tip2 =>
      'У чисел пробуйте парність, кратність, квадрати й прості числа.';

  @override
  String g94AllRounds(Object count) {
    return 'Усі $count раундів!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'Життя скінчилися на раунді $round';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return 'Раунд $round з $total: що тут зайве?';
  }

  @override
  String get g94TapOdd => 'Торкніться зайвого.';

  @override
  String g94RightReason(Object reason) {
    return 'Правильно! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'Не те. $reason';
  }

  @override
  String g94Item(Object number) {
    return 'Предмет $number';
  }

  @override
  String get g94TheOdd => 'зайвий';

  @override
  String get g95Objective =>
      'Подивіться, як малюють візерунок по точках, і повторіть його.';

  @override
  String get g95Rule1 => 'Візерунок малюють лінія за лінією, а потім ховають.';

  @override
  String get g95Rule2 =>
      'Намалюйте одним рухом або торкайтеся точок по черзі. Лінія через вільну точку захоплює її, як на телефоні.';

  @override
  String get g95Rule3 =>
      'Відпустіть палець для перевірки. Візерунки починаються з 4 точок і ростуть на одну кожні дві правильні відповіді, до 9.';

  @override
  String get g95Rule4 =>
      'У вас 3 життя. Хибний візерунок забирає одне й показує правильний.';

  @override
  String get g95Tip1 =>
      'Промовте форму про себе: «вниз, убік, вгору по діагоналі».';

  @override
  String get g95Tip2 => 'Стежте, де він починається: перша точка обведена.';

  @override
  String get g95Watch => 'Дивіться…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Тепер намалюйте — $count точки.',
      many: 'Тепер намалюйте — $count точок.',
      few: 'Тепер намалюйте — $count точки.',
      one: 'Тепер намалюйте — $count точка.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return 'Точок: $drawn з $total.';
  }

  @override
  String get g95NotQuite => 'Не зовсім — правильний показано зеленим.';

  @override
  String get g95ClearDrawing => 'Стерти мій малюнок';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count правильного візерунка',
      many: '$count правильних візерунків',
      few: '$count правильні візерунки',
      one: '$count правильний візерунок',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return 'Візерунок, точок: $count';
  }

  @override
  String get g95NextPattern => 'Далі';

  @override
  String g95Drawn(Object order) {
    return 'намальована $order';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'у візерунку $order';
  }

  @override
  String get g96Objective =>
      'Знайдіть варіант, де фігуру повернуто, а не віддзеркалено.';

  @override
  String get g96Rule1 =>
      'Один варіант — фігура, повернута на чверть, пів чи три чверті. Інші — її дзеркало чи фігура з одним зсунутим квадратом.';

  @override
  String g96Rule2(Object seconds) {
    return 'На раунд $seconds секунд. Правильний вибір дає 10 очок і по очку за кожну зайву секунду.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'Забіг — $rounds раундів; фігури ростуть.';
  }

  @override
  String get g96Tip1 => 'Оберіть один кінець фігури й простежте за ним.';

  @override
  String get g96Tip2 =>
      'Дзеркальну фігуру не повернути до збігу — дивіться, з якого боку виступ.';

  @override
  String get g96QuarterCw => 'чверть оберту за стрілкою';

  @override
  String get g96HalfTurn => 'пів оберту';

  @override
  String get g96QuarterCcw => 'чверть оберту проти стрілки';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'Час вийшов! Варіант $option — $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'Правильно — $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'Не той. Варіант $option — $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return 'Правильно: $right з $total';
  }

  @override
  String g96Shape(Object shape) {
    return 'Фігура: $shape';
  }

  @override
  String get g96Which => 'Де вона повернута, а не віддзеркалена?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Залишилося $count секунди',
      many: 'Залишилося $count секунд',
      few: 'Залишилося $count секунди',
      one: 'Залишилася $count секунда',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'Варіант $number';
  }

  @override
  String get g96TheTurned => 'повернута фігура';

  @override
  String get g97Objective =>
      'Торкніться назви кольору, яким надруковано слово, а не самого слова.';

  @override
  String get g97Rule1 => 'Слово СИНІЙ, написане червоним: тисніть ЧЕРВОНИЙ.';

  @override
  String get g97Rule2 =>
      'Іноді слово збігається з кольором, тож просто уникати його не вийде.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'У вас $seconds секунд. Кожна помилка забирає $penalty з них і обриває серію.';
  }

  @override
  String get g97Rule4 =>
      'Наприкінці побачите свій ефект Струпа: наскільки довше ви думали, коли слово й колір різнилися.';

  @override
  String get g97Tip1 =>
      'Дивіться на колір, а не на букви — трохи розфокусуйте погляд.';

  @override
  String get g97Tip2 =>
      'Точність важлива: помилка коштує більше часу, ніж обдумана відповідь.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes помилки, найкраща серія $streak.',
      many: '$mistakes помилок, найкраща серія $streak.',
      few: '$mistakes помилки, найкраща серія $streak.',
      one: '$mistakes помилка, найкраща серія $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'Невідповідні слова сповільнили вас на $ms мс';
  }

  @override
  String g97Faster(Object ms) {
    return 'На невідповідних словах ви були на $ms мс швидші';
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
  String get g97NameInk => 'Назвіть КОЛІР букв,\nа не слово.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'Слово $word, колір букв: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'Правильно — серія $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'Помилка — −$penalty с';
  }

  @override
  String get g98Objective => 'Торкніться, щойно панель стане зеленою.';

  @override
  String get g98Rule1 =>
      'Торкніться панелі, щоб почати. Чекайте, поки вона темна, — час очікування випадковий.';

  @override
  String get g98Rule2 => 'Коли вона позеленіє, торкайтеся якнайшвидше.';

  @override
  String g98Rule3(Object ms) {
    return 'Дотик до зеленого або протягом $ms мс після (швидше за людську реакцію, тобто наосліп) — фальстарт: раунд повторюється.';
  }

  @override
  String get g98Rule4 => 'Десять раундів; ваш результат — середнє.';

  @override
  String get g98Tip1 => 'Тримайте палець трохи над панеллю.';

  @override
  String get g98Tip2 => 'Дивіться на панель, а не на палець.';

  @override
  String get g98TapToStart => 'Торкніться, щоб почати';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раунду',
      many: '$count раундів',
      few: '$count раунди',
      one: '$count раунд',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'ТИСНИ!';

  @override
  String get g98WaitGreen => 'Чекайте зеленого…';

  @override
  String g98RoundOf(Object round, Object total) {
    return 'Раунд $round з $total';
  }

  @override
  String get g98TooSoon => 'Зарано!';

  @override
  String g98TryAgain(Object round) {
    return 'Торкніться, щоб повторити раунд $round';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms мс';
  }

  @override
  String g98TapForRound(Object round) {
    return 'Торкніться: раунд $round';
  }

  @override
  String g98AverageOf(Object count) {
    return 'Середнє з $count';
  }

  @override
  String get g98AvgMs => 'Сер. мс';

  @override
  String get g98BestMs => 'Рекорд мс';

  @override
  String g98AverageMs(Object ms) {
    return 'Середнє $ms мс';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'Найшвидше $fastest мс, найповільніше $slowest мс';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фальстарту',
      many: '$count фальстартів',
      few: '$count фальстарти',
      one: '$count фальстарт',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective => 'Закотіть кульку в ціль, не впавши в яму.';

  @override
  String get g100Rule1 =>
      'Проведіть пальцем або натисніть стрілки, щоб нахилити поле. Кулька котиться, доки не впреться в стіну.';

  @override
  String get g100Rule2 =>
      'Прокотившись по цілі, кулька провалюється в неї — рівень пройдено.';

  @override
  String get g100Rule3 =>
      'Прокотившись по ямі, вона теж падає — і повертається на старт.';

  @override
  String g100Rule4(Object levels) {
    return 'Кожен рівень показує пар — найменшу кількість ходів. Пройдіть рівень, щоб відкрити наступний; усього їх $levels.';
  }

  @override
  String get g100Tip1 =>
      'Думайте з кінця: які стіни можуть зупинити кульку навпроти цілі?';

  @override
  String get g100Tip2 =>
      'Підказка показує перший хід найкоротшого шляху звідси.';

  @override
  String get g100IntoHole => 'У яму — назад на старт.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Рівень $level за $moves ходу',
      many: 'Рівень $level за $moves ходів',
      few: 'Рівень $level за $moves ходи',
      one: 'Рівень $level за $moves хід',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'Це пар!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'Рівень $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ями',
      many: '$count ям',
      few: '$count ями',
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
    return 'Кулька: рядок $ballRow, стовпець $ballCol; ціль: рядок $goalRow, стовпець $goalCol';
  }

  @override
  String g100Try(Object direction) {
    return 'Спробуйте $direction.';
  }

  @override
  String get g100Swipe => 'Проведіть, щоб нахилити поле.';

  @override
  String g100Tilt(Object direction) {
    return 'Нахилити $direction';
  }

  @override
  String get g94OthersCircles => 'Решта — усі круги.';

  @override
  String get g94OthersTriangles => 'Решта — усі трикутники.';

  @override
  String get g94OthersSquares => 'Решта — усі квадрати.';

  @override
  String get g94OthersPentagons => 'Решта — усі п’ятикутники.';

  @override
  String get g94OthersStars => 'Решта — усі зірки.';

  @override
  String get g94OthersBlue => 'Решта — усі сині.';

  @override
  String get g94OthersAmber => 'Решта — усі бурштинові.';

  @override
  String get g94OthersGreen => 'Решта — усі зелені.';

  @override
  String get g94OthersRed => 'Решта — усі червоні.';

  @override
  String get g94OthersSolid => 'Решта — усі суцільні.';

  @override
  String get g94OthersOutlined => 'Решта — усі лише контури.';

  @override
  String get g94OthersLarge => 'Решта — усі великі.';

  @override
  String get g94OthersSmall => 'Решта — усі малі.';

  @override
  String get g94OthersEven => 'Решта — усі парні.';

  @override
  String get g94OthersOdd => 'Решта — усі непарні.';

  @override
  String g94OthersMultiple(Object n) {
    return 'Решта — усі кратні $n.';
  }

  @override
  String get g94OthersTwoDigit => 'Решта — усі двозначні.';

  @override
  String get g94OthersSquareNumbers => 'Решта — усі квадрати чисел.';

  @override
  String get g94OthersPrime => 'Решта — усі прості числа.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'Решта — числа із сумою цифр $n.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'Решта — фрукти, а $word — ні.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'Решта — овочі, а $word — ні.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'Решта — кольори, а $word — ні.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'Решта — ссавці, а $word — ні.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'Решта — птахи, а $word — ні.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'Решта — риби, а $word — ні.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'Решта — планети, а $word — ні.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'Решта — метали, а $word — ні.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'Решта — музичні інструменти, а $word — ні.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'Решта — дні тижня, а $word — ні.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'Решта — місяці, а $word — ні.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'Решта — частини тіла, а $word — ні.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'Решта — меблі, а $word — ні.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'Решта — інструменти для роботи, а $word — ні.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'Решта — транспорт, а $word — ні.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'Решта — дерева, а $word — ні.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'Решта — види спорту, а $word — ні.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'Решта — явища погоди, а $word — ні.';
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
  String get g94Triangle => 'трикутник';

  @override
  String get g94Square => 'квадрат';

  @override
  String get g94Pentagon => 'п’ятикутник';

  @override
  String get g94Star => 'зірка';

  @override
  String get g94DescBlue => 'синій колір';

  @override
  String get g94DescAmber => 'бурштиновий колір';

  @override
  String get g94DescGreen => 'зелений колір';

  @override
  String get g94DescRed => 'червоний колір';

  @override
  String get g94DescSolid => 'суцільна заливка';

  @override
  String get g94DescOutlined => 'лише контур';

  @override
  String get g94DescLarge => 'великий розмір';

  @override
  String get g94DescSmall => 'малий розмір';

  @override
  String get g99Objective =>
      'Кожну букву прислів’я замінено на іншу. З’ясуйте, яка є яка.';

  @override
  String get g99Rule1 =>
      'Кожна буква заміняє одну іншу, всюди однаково, і ніколи саму себе.';

  @override
  String get g99Rule2 =>
      'Торкніться букви в головоломці, а потім тієї, яку вона, на вашу думку, означає. Усі копії змінюються разом.';

  @override
  String get g99Rule3 =>
      'Зелені букви — підказки, їх не змінити. Буква, використана двічі, червоніє.';

  @override
  String get g99Rule4 => 'Розв’яжіть без підказок, щоб установити рекорд часу.';

  @override
  String get g99Tip1 =>
      'Однобуквені слова — A чи I. THE — найчастіше трибуквене слово.';

  @override
  String get g99Tip2 => 'Найчастіша буква — зазвичай E, T або A.';

  @override
  String get g99ClearLetters => 'Стерти мої букви';

  @override
  String g99CrackedIn(Object time) {
    return 'Зламано за $time';
  }

  @override
  String get g99NewCipher => 'Новий шифр';

  @override
  String get g99AllPlacedWrong => 'Усі букви поставлені, але деякі хибні.';

  @override
  String get g99RedTwice => 'Червона буква використана для двох різних.';

  @override
  String get g99TapLetter => 'Торкніться букви в головоломці.';

  @override
  String g99PickFor(Object letter) {
    return 'Тепер оберіть, що означає $letter.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'Шифр $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'читається $letter';
  }

  @override
  String get g99Unknown => 'невідомо';

  @override
  String get g99Clue => 'підказка';

  @override
  String get g99UsedTwice => 'використано двічі';

  @override
  String get g21Objective =>
      'Заповніть усі білі клітинки так, щоб слова по горизонталі й вертикалі відповідали підказкам.';

  @override
  String get g21Rule1 =>
      'Торкніться клітинки, щоб вибрати її; ще раз — щоб змінити напрямок.';

  @override
  String get g21Rule2 => 'Вводьте букви клавіатурою внизу.';

  @override
  String get g21Rule3 => 'Підсвічене визначення — те, що ви розгадуєте.';

  @override
  String get g21Rule4 => 'Перевірка позначає неправильні букви червоним.';

  @override
  String get g21Tip1 =>
      'Почніть із певних відповідей, а перетини зроблять решту.';

  @override
  String get g21Tip2 =>
      'Надійна буква на перетині відсіює більшість варіантів.';

  @override
  String get g21ChoosePuzzle => 'Обрати кросворд';

  @override
  String get g21CheckLetters => 'Перевірити букви';

  @override
  String get g21RevealAnswer => 'Показати це слово';

  @override
  String g21PuzzleComplete(Object name) {
    return '«$name» розгадано';
  }

  @override
  String get g21Across => 'По горизонталі';

  @override
  String get g21Down => 'По вертикалі';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction — $clue';
  }

  @override
  String get g21Blocked => 'заблоковано';

  @override
  String g21ClueNumber(Object number) {
    return 'визначення $number';
  }

  @override
  String get g21Wrong => 'помилка';

  @override
  String g21Key(Object letter) {
    return 'Клавіша $letter';
  }

  @override
  String get settingsRate => 'Оцінити Gamez';

  @override
  String get settingsRateSubtitle => 'Залиште оцінку чи відгук у крамниці.';

  @override
  String get storeCouldNotOpen =>
      'Зараз не вдається відкрити сторінку крамниці.';

  @override
  String get updateTitle => 'Доступне оновлення';

  @override
  String get updateBody =>
      'Вийшла нова версія Gamez. Ваші рекорди та прогрес збережуться.';

  @override
  String get updateNow => 'Оновити зараз';

  @override
  String get updateLater => 'Пізніше';

  @override
  String get updateRequiredTitle => 'Потрібне оновлення';

  @override
  String get updateRequiredBody =>
      'Ця версія Gamez більше не підтримується. Оновіть її, щоб грати далі. Ваші рекорди та прогрес збережуться.';
}
