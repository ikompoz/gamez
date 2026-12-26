// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline =>
      '100 gier logicznych. Wybierz jedną i pobij swój rekord!';

  @override
  String get homeSearchHint => 'Szukaj gier…';

  @override
  String get homeNoResults => 'Nie znaleziono gier.';

  @override
  String get homeCategoryAll => 'Wszystkie';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get settingsSectionLook => 'Wygląd';

  @override
  String get settingsColors => 'Kolory';

  @override
  String get paletteNamePow => 'Bum';

  @override
  String get paletteNameJungle => 'Dżungla';

  @override
  String get paletteNamePopArt => 'Pop-art';

  @override
  String get settingsTheme => 'Motyw';

  @override
  String get settingsThemeLight => 'Jasny';

  @override
  String get settingsThemeDark => 'Ciemny';

  @override
  String get settingsThemeSystem => 'Systemowy';

  @override
  String get settingsTextSize => 'Rozmiar tekstu';

  @override
  String get settingsTextSizeStandard => 'Zwykły';

  @override
  String get settingsTextSizeLarge => 'Duży';

  @override
  String get settingsTextSizeLarger => 'Większy';

  @override
  String get settingsLanguage => 'Język';

  @override
  String get settingsLanguageDevice => 'Język urządzenia';

  @override
  String get settingsSectionSound => 'Dźwięk i wibracje';

  @override
  String get settingsSounds => 'Dźwięki';

  @override
  String get settingsSoundsSubtitle =>
      'Komiksowe efekty dźwiękowe przy ruchach, wygranych i błędach.';

  @override
  String get settingsVibration => 'Wibracje';

  @override
  String get settingsVibrationSubtitle =>
      'Lekkie drgnięcie przy ruchach, wygranych i błędach.';

  @override
  String get settingsMotion => 'Animacje';

  @override
  String get settingsMotionOff =>
      'Animacje są wyłączone zgodnie z ustawieniem redukcji ruchu w urządzeniu.';

  @override
  String get settingsMotionOn =>
      'Gry są animowane. Włącz redukcję ruchu w ustawieniach urządzenia, aby wyłączyć animacje.';

  @override
  String get settingsSectionSupport => 'Pomoc i informacje';

  @override
  String get settingsAbout => 'O aplikacji';

  @override
  String get settingsLicenses => 'Licencje';

  @override
  String get settingsAboutBlurb =>
      '100 gier logicznych narysowanych jak komiks.';

  @override
  String get feedbackProblemTitle => 'Zgłoś problem';

  @override
  String get feedbackIdeaTitle => 'Zaproponuj funkcję';

  @override
  String get feedbackOtherTitle => 'Wyślij opinię';

  @override
  String get feedbackProblemSubtitle =>
      'Coś nie działa, jest błędne lub niejasne';

  @override
  String get feedbackIdeaSubtitle =>
      'Pomysł, dzięki któremu Gamez byłoby fajniejsze';

  @override
  String get feedbackOtherSubtitle => 'Cokolwiek jeszcze chcesz nam przekazać';

  @override
  String get feedbackProblemChip => 'Problem';

  @override
  String get feedbackIdeaChip => 'Pomysł';

  @override
  String get feedbackOtherChip => 'Opinia';

  @override
  String get feedbackCouldNotOpen =>
      'Nie udało się otworzyć strony. Skopiuj wiadomość i wklej ją na ikompoz.com/contact.';

  @override
  String get feedbackCopiedPasteIt =>
      'Skopiowano. Wklej na ikompoz.com/contact.';

  @override
  String get feedbackCopyMessage => 'Kopiuj wiadomość';

  @override
  String get feedbackContinue => 'Dalej na ikompoz.com';

  @override
  String get feedbackProblemIntro =>
      'Napisz, co poszło nie tak. Czytamy każde zgłoszenie, a jasny opis pozwala szybciej to naprawić.';

  @override
  String get feedbackIdeaIntro =>
      'Co sprawiłoby, że Gamez byłoby dla ciebie lepsze? Czytamy każdy pomysł: nową grę, nowy poziom czy drobną zmianę.';

  @override
  String get feedbackOtherIntro =>
      'Coś, co lubisz, czego nie lubisz lub co warto zmienić. Czytamy każdą wiadomość.';

  @override
  String get feedbackProblemHint =>
      'W którą grę grasz, co się stało i co miało się stać?';

  @override
  String get feedbackIdeaHint =>
      'W co chcesz zagrać albo co chcesz zrobić, a dziś się nie da?';

  @override
  String get feedbackOtherHint => 'Twoja wiadomość';

  @override
  String feedbackMinLength(int count) {
    return 'Minimalna liczba znaków: $count.';
  }

  @override
  String get feedbackPrivacyNote =>
      'Wiadomość otworzy się na naszej stronie, gdzie dodasz imię i e-mail, abyśmy mogli odpisać. Nie wpisuj w treści danych osobowych.';

  @override
  String get feedbackIncludeDetails => 'Dołącz dane techniczne';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'Pomagają szybciej znaleźć przyczynę. Nic w nich nie zdradza, kim jesteś.';

  @override
  String get feedbackHideDetails => 'Ukryj szczegóły';

  @override
  String get feedbackSeeDetails => 'Zobacz, co wysyłamy';

  @override
  String get feedbackProblemThanks =>
      'Zgłoszenie jest już wpisane na naszej stronie. Dodaj tam imię i e-mail i naciśnij „Wyślij”. Czytamy każde i naprawiamy, co się da, jak najszybciej.';

  @override
  String get feedbackIdeaThanks =>
      'Pomysł jest już wpisany na naszej stronie. Dodaj tam imię i e-mail i naciśnij „Wyślij”. Każdą sugestię czytamy i bierzemy pod uwagę przy planowaniu.';

  @override
  String get feedbackOtherThanks =>
      'Wiadomość jest już wpisana na naszej stronie. Dodaj tam imię i e-mail i naciśnij „Wyślij” — czytamy każdą.';

  @override
  String get feedbackAlmostThere => 'Prawie gotowe';

  @override
  String get feedbackYourReference => 'Numer zgłoszenia';

  @override
  String get feedbackReferenceNote =>
      'Jest w temacie. Podaj go, jeśli napiszesz do nas w tej sprawie.';

  @override
  String get commonCopy => 'Kopiuj';

  @override
  String get commonCopied => 'Skopiowano';

  @override
  String get commonDone => 'Gotowe';

  @override
  String get commonCancel => 'Anuluj';

  @override
  String get commonNewGame => 'Nowa gra';

  @override
  String get gameRestartTitle => 'Zacząć nową grę?';

  @override
  String get gameRestartBody => 'Obecne postępy przepadną.';

  @override
  String get gameHowToPlay => 'Jak grać';

  @override
  String get gameNewGameTooltip => 'Nowa gra';

  @override
  String get gameNewPersonalBest => 'Nowy rekord życiowy!';

  @override
  String get howToPlayObjective => 'Cel';

  @override
  String get howToPlayTips => 'Porady';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'Sudoku';

  @override
  String get game03Name => 'Saper';

  @override
  String get game04Name => 'Wąż';

  @override
  String get game05Name => 'Spadające klocki';

  @override
  String get game06Name => 'Piętnastka';

  @override
  String get game07Name => 'Cztery w rzędzie';

  @override
  String get game08Name => 'Nonogram';

  @override
  String get game09Name => 'Zgadnij słowo';

  @override
  String get game10Name => 'Zgaś światła';

  @override
  String get game11Name => 'Łamacz kodów';

  @override
  String get game12Name => 'Powódź barw';

  @override
  String get game13Name => 'Łącz kolory';

  @override
  String get game14Name => 'Sokoban';

  @override
  String get game15Name => 'Rury';

  @override
  String get game16Name => 'Echo kolorów';

  @override
  String get game17Name => 'Znajdź pary';

  @override
  String get game18Name => 'Statki';

  @override
  String get game19Name => 'Wisielec';

  @override
  String get game20Name => 'Wykreślanka';

  @override
  String get game21Name => 'Mini krzyżówka';

  @override
  String get game22Name => 'Ósemka';

  @override
  String get game23Name => 'Kakuro';

  @override
  String get game24Name => 'Hitori';

  @override
  String get game25Name => 'Nurikabe';

  @override
  String get game26Name => 'Slitherlink';

  @override
  String get game27Name => 'Akari';

  @override
  String get game28Name => 'Namioty';

  @override
  String get game29Name => 'Przekroje nonogramu';

  @override
  String get game30Name => 'Klatki liczbowe';

  @override
  String get game31Name => 'Kryptarytmy';

  @override
  String get game32Name => 'Kwadrat magiczny';

  @override
  String get game33Name => 'Bramki logiczne';

  @override
  String get game34Name => 'Nim';

  @override
  String get game35Name => 'Kropki i kwadraty';

  @override
  String get game36Name => 'Kółko i krzyżyk';

  @override
  String get game37Name => 'Gomoku';

  @override
  String get game38Name => 'Reversi';

  @override
  String get game39Name => 'Zadania szachowe';

  @override
  String get game40Name => 'Warcaby';

  @override
  String get game41Name => 'Mahjong pasjans';

  @override
  String get game42Name => 'Pasjans Klondike';

  @override
  String get game43Name => 'FreeCell';

  @override
  String get game44Name => 'Pasjans Pająk';

  @override
  String get game45Name => 'Mancala';

  @override
  String get game46Name => 'Wieże Hanoi';

  @override
  String get game47Name => 'Labirynt';

  @override
  String get game48Name => 'Najkrótsza droga';

  @override
  String get game49Name => 'Mosty';

  @override
  String get game50Name => 'Łamigłówka binarna';

  @override
  String get game51Name => 'Zagadka Einsteina';

  @override
  String get game52Name => 'Gwiezdna bitwa';

  @override
  String get game53Name => 'Termometry';

  @override
  String get game54Name => 'Binairo';

  @override
  String get game55Name => 'Wieżowce';

  @override
  String get game56Name => 'Futoshiki';

  @override
  String get game57Name => 'Hidato';

  @override
  String get game58Name => 'Numbrix';

  @override
  String get game59Name => 'Calcudoku';

  @override
  String get game60Name => 'Suguru';

  @override
  String get game61Name => 'Galaktyki';

  @override
  String get game62Name => 'Yin-Yang';

  @override
  String get game63Name => 'Dominosa';

  @override
  String get game64Name => 'Masyu';

  @override
  String get game65Name => 'Strumień';

  @override
  String get game66Name => 'Mochikoro';

  @override
  String get game67Name => 'Shakashaka';

  @override
  String get game68Name => 'Drewniane klocki';

  @override
  String get game69Name => 'Tangram';

  @override
  String get game70Name => 'Pentomino';

  @override
  String get game71Name => 'Sortowanie barw';

  @override
  String get game72Name => 'Sortowanie wody';

  @override
  String get game73Name => 'Sortowanie kulek';

  @override
  String get game74Name => 'Samotnik';

  @override
  String get game75Name => 'Samotnik romb';

  @override
  String get game76Name => 'Korek uliczny';

  @override
  String get game77Name => 'Ucieczka klocka';

  @override
  String get game78Name => 'Chaos na parkingu';

  @override
  String get game79Name => 'Układanka logiczna';

  @override
  String get game80Name => 'Lustrzany labirynt';

  @override
  String get game81Name => 'Skrzynka laserów';

  @override
  String get game82Name => 'Krzyż liczb';

  @override
  String get game83Name => 'Sudoku figurowe';

  @override
  String get game84Name => 'Sudoku strzałkowe';

  @override
  String get game85Name => 'Sudoku Killer';

  @override
  String get game86Name => 'N hetmanów';

  @override
  String get game87Name => 'Problem skoczka';

  @override
  String get game88Name => 'Kolorowanie mapy';

  @override
  String get game89Name => 'Ścieżka Eulera';

  @override
  String get game90Name => 'Trójki';

  @override
  String get game91Name => 'Gra w 24';

  @override
  String get game92Name => 'Cel liczbowy';

  @override
  String get game93Name => 'Zgadnij ciąg';

  @override
  String get game94Name => 'Co nie pasuje?';

  @override
  String get game95Name => 'Wzór blokady';

  @override
  String get game96Name => 'Obroty w myślach';

  @override
  String get game97Name => 'Test Stroopa';

  @override
  String get game98Name => 'Czas reakcji';

  @override
  String get game99Name => 'Rozszyfruj';

  @override
  String get game100Name => 'Kulka w labiryncie';

  @override
  String get categoryArcade => 'Arcade';

  @override
  String get categoryCard => 'Karty';

  @override
  String get categoryChess => 'Szachy';

  @override
  String get categoryCognitive => 'Poznawcze';

  @override
  String get categoryDeduction => 'Dedukcja';

  @override
  String get categoryFitting => 'Układanie';

  @override
  String get categoryGraph => 'Grafy';

  @override
  String get categoryJumping => 'Skoki';

  @override
  String get categoryLogic => 'Logika';

  @override
  String get categoryMatching => 'Dopasowanie';

  @override
  String get categoryMath => 'Matematyka';

  @override
  String get categoryMemory => 'Pamięć';

  @override
  String get categoryNavigation => 'Nawigacja';

  @override
  String get categoryNumber => 'Liczby';

  @override
  String get categoryOptics => 'Optyka';

  @override
  String get categoryPath => 'Ścieżki';

  @override
  String get categoryPattern => 'Wzory';

  @override
  String get categoryPuzzle => 'Łamigłówki';

  @override
  String get categoryRotation => 'Obroty';

  @override
  String get categorySliding => 'Przesuwanki';

  @override
  String get categorySorting => 'Sortowanie';

  @override
  String get categorySpatial => 'Przestrzenne';

  @override
  String get categoryStrategy => 'Strategia';

  @override
  String get categoryToggle => 'Przełączniki';

  @override
  String get categoryTwoPlayer => 'Dla dwojga';

  @override
  String get categoryWord => 'Słowne';

  @override
  String get game01Description => 'Łącz płytki, aż zrobisz 2048.';

  @override
  String get game02Description =>
      'Cyfry 1–9 bez powtórek w wierszu, kolumnie i kwadracie.';

  @override
  String get game03Description => 'Odkrywaj pola i oznaczaj miny.';

  @override
  String get game04Description => 'Jedz, rośnij i nie wpadaj na siebie.';

  @override
  String get game05Description => 'Układaj spadające tetromina i czyść rzędy.';

  @override
  String get game06Description => 'Ułóż płytki 1–15 po kolei.';

  @override
  String get game07Description => 'Wrzucaj krążki i połącz 4 w linii.';

  @override
  String get game08Description =>
      'Wypełniaj pola według liczb przy rzędach i kolumnach.';

  @override
  String get game09Description => 'Odgadnij słowo z 5 liter w 6 próbach.';

  @override
  String get game10Description => 'Przełączaj lampki, aż wszystkie zgasną.';

  @override
  String get game11Description => 'Odgadnij tajny kod z 4 kolorów.';

  @override
  String get game12Description => 'Przejmij całą planszę, wybierając kolory.';

  @override
  String get game13Description =>
      'Łącz kropki tego samego koloru i wypełnij pola.';

  @override
  String get game14Description => 'Przepchnij skrzynie na pola docelowe.';

  @override
  String get game15Description =>
      'Obracaj rury, by połączyć źródło z odpływami.';

  @override
  String get game16Description => 'Powtarzaj coraz dłuższą sekwencję kolorów.';

  @override
  String get game17Description => 'Odkrywaj karty i szukaj par.';

  @override
  String get game18Description => 'Zatop flotę wroga.';

  @override
  String get game19Description => 'Odgadnij słowo, zanim powstanie wisielec.';

  @override
  String get game20Description => 'Znajdź ukryte słowa w siatce liter.';

  @override
  String get game21Description => 'Rozwiąż krzyżówkę 5×5.';

  @override
  String get game22Description => 'Ułóż 8 płytek po kolei.';

  @override
  String get game23Description => 'Wpisz cyfry tak, by sumy się zgadzały.';

  @override
  String get game24Description =>
      'Zacieniaj pola, by usunąć powtórzone liczby.';

  @override
  String get game25Description => 'Podziel planszę na wyspy i morze.';

  @override
  String get game26Description =>
      'Narysuj jedną zamkniętą pętlę zgodną z liczbami.';

  @override
  String get game27Description => 'Ustaw żarówki, by oświetlić białe pola.';

  @override
  String get game28Description => 'Ustaw namioty przy drzewach, bez styku.';

  @override
  String get game29Description => 'Odtwórz kształt z 3 pasków.';

  @override
  String get game30Description =>
      'Wypełnij siatkę zgodnie z działaniami w klatkach.';

  @override
  String get game31Description =>
      'Rozszyfruj, jaką cyfrę oznacza każda litera.';

  @override
  String get game32Description =>
      'Ułóż liczby tak, by sumy w liniach były równe.';

  @override
  String get game33Description => 'Śledź sygnały przez bramki AND/OR/NOT.';

  @override
  String get game34Description => 'Zabieraj przedmioty sprytnie i wygraj.';

  @override
  String get game35Description => 'Zamykaj kwadraty i zbieraj punkty.';

  @override
  String get game36Description => 'Ułóż trzy w rzędzie.';

  @override
  String get game37Description => 'Ułóż pierwszy 5 w rzędzie na planszy 15×15.';

  @override
  String get game38Description => 'Odwracaj pionki rywala i opanuj planszę.';

  @override
  String get game39Description =>
      'Rozwiąż zadania z matem w 1 i 2 posunięciach.';

  @override
  String get game40Description => 'Zbij wszystkie pionki rywala.';

  @override
  String get game41Description => 'Zdejmuj pary wolnych kamieni.';

  @override
  String get game42Description => 'Ułóż cztery kolory od asa do króla.';

  @override
  String get game43Description =>
      'Ułóż wszystkie karty dzięki czterem wolnym polom.';

  @override
  String get game44Description =>
      'Układaj i zdejmuj pełne sekwencje w kolorze.';

  @override
  String get game45Description => 'Siej kamyki i napełnij swój magazyn.';

  @override
  String get game46Description => 'Przenieś stos krążków na inny pręt.';

  @override
  String get game47Description => 'Przejdź przez losowo tworzony labirynt.';

  @override
  String get game48Description =>
      'Zobacz, jak BFS i A* szukają najkrótszej drogi.';

  @override
  String get game49Description => 'Połącz wyspy odpowiednią liczbą mostów.';

  @override
  String get game50Description => 'Wpisuj 0 i 1: po równo i bez powtórek.';

  @override
  String get game51Description => 'Wydedukuj, kto ma rybkę.';

  @override
  String get game52Description =>
      'Po 2 gwiazdki w wierszu, kolumnie i regionie.';

  @override
  String get game53Description => 'Napełnij termometry zgodnie z liczbami.';

  @override
  String get game54Description => 'Binarna siatka 6×6 z regułami równowagi.';

  @override
  String get game55Description =>
      'Ustaw wysokości zgodnie z widocznością z brzegów.';

  @override
  String get game56Description => 'Wpisz cyfry zgodnie ze znakami nierówności.';

  @override
  String get game57Description => 'Ułóż kolejne liczby, także po skosie.';

  @override
  String get game58Description =>
      'Ułóż kolejne liczby obok siebie, bez skosów.';

  @override
  String get game59Description => 'Działania w klatkach, bez powtórek cyfr.';

  @override
  String get game60Description => 'Regiony 1–N, te same cyfry się nie stykają.';

  @override
  String get game61Description => 'Twórz symetryczne obszary wokół kropek.';

  @override
  String get game62Description => 'Czarne i białe pola — każdy kolor spójny.';

  @override
  String get game63Description => 'Znajdź ukryte kostki domina w siatce liczb.';

  @override
  String get game64Description => 'Narysuj pętlę przez białe i czarne kółka.';

  @override
  String get game65Description => 'Zacieniaj pola według liczb w rogach.';

  @override
  String get game66Description => 'Zacieniaj prostokąty, każdy z jedną liczbą.';

  @override
  String get game67Description => 'Ustaw trójkąty tak, by powstały prostokąty.';

  @override
  String get game68Description => 'Przeciągaj klocki i wypełniaj linie 10×10.';

  @override
  String get game69Description => 'Ułóż 7 klocków w sylwetkę.';

  @override
  String get game70Description => 'Zmieść 12 pentomin w prostokącie.';

  @override
  String get game71Description => 'Przelewaj płyny, by posortować kolory.';

  @override
  String get game72Description => 'Sortuj płyny w probówkach po 4 porcje.';

  @override
  String get game73Description => 'Przenoś kulki i sortuj je według koloru.';

  @override
  String get game74Description =>
      'Przeskakuj pionki, aż zostanie jeden w środku.';

  @override
  String get game75Description => 'Samotnik na planszy w kształcie rombu.';

  @override
  String get game76Description => 'Przesuwaj auta i uwolnij czerwone z korka.';

  @override
  String get game77Description => 'Przesuwaj klocki i odblokuj wyjście.';

  @override
  String get game78Description => 'Wyprowadź auta z parkingu.';

  @override
  String get game79Description => 'Obracaj elementy, by krawędzie pasowały.';

  @override
  String get game80Description => 'Ustaw lustra i skieruj laser na cele.';

  @override
  String get game81Description => 'Wydedukuj lustra z wejść i wyjść lasera.';

  @override
  String get game82Description => 'Skreślaj liczby, by sumy się zgadzały.';

  @override
  String get game83Description => 'Sudoku z nieregularnymi obszarami.';

  @override
  String get game84Description =>
      'Sudoku, w którym strzałki dają sumę w kółku.';

  @override
  String get game85Description => 'Sudoku z sumami w klatkach.';

  @override
  String get game86Description => 'Ustaw N hetmanów, by się nie atakowali.';

  @override
  String get game87Description => 'Odwiedź skoczkiem każde pole raz.';

  @override
  String get game88Description => 'Mapa w 4 kolorach, sąsiedzi w różnych.';

  @override
  String get game89Description => 'Narysuj każdą krawędź raz, bez odrywania.';

  @override
  String get game90Description => 'Trzy karty: każda cecha taka sama lub inna.';

  @override
  String get game91Description => 'Zrób 24 z 4 liczb i czterech działań.';

  @override
  String get game92Description => 'Z 6 liczb zrób trzycyfrowy cel.';

  @override
  String get game93Description => 'Przewidź następny wyraz ciągu liczb.';

  @override
  String get game94Description => 'Dotknij elementu, który tu nie pasuje.';

  @override
  String get game95Description => 'Zapamiętaj i odtwórz wzór z kropek.';

  @override
  String get game96Description => 'Wskaż poprawnie obróconą figurę.';

  @override
  String get game97Description => 'Dotknij koloru druku, nie treści słowa.';

  @override
  String get game98Description => 'Dotknij błysku jak najszybciej.';

  @override
  String get game99Description => 'Odczytaj zaszyfrowane zdania.';

  @override
  String get game100Description =>
      'Przetocz kulkę przez labirynt, przesuwając.';

  @override
  String get commonScore => 'Wynik';

  @override
  String get commonBest => 'Rekord';

  @override
  String get commonKeepPlaying => 'Graj dalej';

  @override
  String get commonNoMovesLeft => 'Brak ruchów';

  @override
  String commonFinalScore(Object score) {
    return 'Wynik końcowy: $score';
  }

  @override
  String get commonBoardSize => 'Rozmiar planszy';

  @override
  String get commonDifficulty => 'Poziom trudności';

  @override
  String get commonEasy => 'Łatwy';

  @override
  String get commonMedium => 'Średni';

  @override
  String get commonHard => 'Trudny';

  @override
  String get commonTime => 'Czas';

  @override
  String get commonMoves => 'Ruchy';

  @override
  String get commonLevel => 'Poziom';

  @override
  String get commonPause => 'Pauza';

  @override
  String get commonPlay => 'Graj';

  @override
  String get commonStart => 'Start';

  @override
  String get commonGameOver => 'Koniec gry';

  @override
  String get commonYouWin => 'Wygrana!';

  @override
  String get commonDrawBoardFull => 'Remis — plansza jest pełna';

  @override
  String commonCellAt(Object row, Object col) {
    return 'Wiersz $row, kolumna $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'puste';

  @override
  String commonSolvedInTime(Object time) {
    return 'Rozwiązane w czasie $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rozwiązane w $count ruchu',
      many: 'Rozwiązane w $count ruchach',
      few: 'Rozwiązane w $count ruchach',
      one: 'Rozwiązane w $count ruchu',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'Pokaż podpowiedź';

  @override
  String get commonRetryPuzzle => 'Spróbuj jeszcze raz';

  @override
  String get commonErase => 'Zmaż';

  @override
  String get commonDelete => 'Usuń';

  @override
  String get commonYou => 'Ty';

  @override
  String get commonAi => 'SI';

  @override
  String get commonAiDifficulty => 'Siła SI';

  @override
  String get commonAiThinking => 'SI myśli…';

  @override
  String get commonTapNewGame => 'Dotknij „Nowa gra”, aby zagrać ponownie.';

  @override
  String get commonMistakes => 'Błędy';

  @override
  String get commonSolved => 'Rozwiązane';

  @override
  String get commonStreak => 'Seria';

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
    return '$size×$size — łatwiej';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — trudniej';
  }

  @override
  String get g01Objective =>
      'Łącz płytki, aby utworzyć płytkę o wartości 2048.';

  @override
  String get g01Rule1 =>
      'Przesuń palcem (lub użyj strzałek), aby zsunąć wszystkie płytki w jedną stronę.';

  @override
  String get g01Rule2 =>
      'Dwie płytki z tą samą liczbą łączą się w jedną o podwójnej wartości.';

  @override
  String get g01Rule3 =>
      'Po każdym ruchu, który zmienia planszę, pojawia się nowa 2 lub 4.';

  @override
  String get g01Rule4 =>
      'Gra kończy się, gdy plansza jest pełna i nic nie da się połączyć.';

  @override
  String get g01Tip1 =>
      'Trzymaj największą płytkę w rogu i buduj rząd w jej stronę.';

  @override
  String get g01Tip2 =>
      'Unikaj ruchu, który odsunąłby największą płytkę z rogu.';

  @override
  String g01Reached(Object tile) {
    return 'Płytka $tile zdobyta!';
  }

  @override
  String get g01KeepGoing => 'Graj dalej po wyższy wynik.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size do $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size do $target — trudniej';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size do $target — luźniej';
  }

  @override
  String get g01Footer => 'Przesuń palcem, by ruszyć płytki.';

  @override
  String get g02Objective =>
      'Wypełnij każde puste pole, tak aby każdy wiersz, kolumna i kwadrat 3×3 zawierały cyfry od 1 do 9 dokładnie raz.';

  @override
  String get g02Rule1 =>
      'Dotknij pola, aby je wybrać, a potem cyfry, aby ją wpisać.';

  @override
  String get g02Rule2 =>
      'Dotknij tej samej cyfry ponownie — lub użyj gumki — aby wyczyścić pole.';

  @override
  String get g02Rule3 =>
      'Cyfry początkowe są pogrubione i nie można ich zmieniać.';

  @override
  String get g02Rule4 =>
      'Powtórzone cyfry są podświetlane, więc łatwo zauważyć błędy.';

  @override
  String get g02Tip1 =>
      'Szukaj wierszy, kolumn lub kwadratów, w których jest już osiem cyfr.';

  @override
  String get g02Tip2 =>
      'Gdy utkniesz, użyj podpowiedzi — wypełni poprawnie jedno pole.';

  @override
  String get g02RevealCell => 'Odkryj jedno pole';

  @override
  String g02CellsLeft(Object count) {
    return 'Zostało: $count';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Użyto $count podpowiedzi — rozwiąż bez nich, aby ustanowić rekord.',
      many:
          'Użyto $count podpowiedzi — rozwiąż bez nich, aby ustanowić rekord.',
      few: 'Użyto $count podpowiedzi — rozwiąż bez nich, aby ustanowić rekord.',
      one: 'Użyto $count podpowiedzi — rozwiąż bez nich, aby ustanowić rekord.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => 'Odkryj wszystkie pola, które nie kryją miny.';

  @override
  String get g03Rule1 =>
      'Dotknij pola, aby je odkryć. Pierwsze dotknięcie jest zawsze bezpieczne.';

  @override
  String get g03Rule2 => 'Liczba mówi, ile min sąsiaduje z tym polem.';

  @override
  String get g03Rule3 =>
      'Przytrzymaj pole, aby oznaczyć flagą podejrzaną minę.';

  @override
  String get g03Rule4 =>
      'Dotknij odkrytej liczby, gdy wszystkie jej miny mają flagi, aby odsłonić resztę.';

  @override
  String get g03Rule5 => 'Odkrycie miny kończy rundę.';

  @override
  String get g03Tip1 =>
      'Zacznij od środka — pierwsze dotknięcie zawsze odsłania cały obszar.';

  @override
  String get g03Tip2 =>
      '„1” stykająca się dokładnie z jednym zakrytym polem oznacza, że to pole jest miną.';

  @override
  String g03ClearedIn(Object time) {
    return 'Oczyszczone w czasie $time';
  }

  @override
  String get g03HitMine => 'Trafiona mina';

  @override
  String get g03MinesShown => 'Pozostałe miny są pokazane na czerwono.';

  @override
  String get g03Mines => 'Miny';

  @override
  String get g03Reveal => 'Odkryj';

  @override
  String get g03Flag => 'Flaga';

  @override
  String get g03Flagged => 'z flagą';

  @override
  String get g03Hidden => 'zakryte';

  @override
  String get g03Mine => 'mina';

  @override
  String get g04Objective => 'Zjedz jak najwięcej, nie rozbijając się.';

  @override
  String get g04Rule1 =>
      'Przesuń palcem lub użyj strzałek, aby sterować wężem.';

  @override
  String get g04Rule2 => 'Każdy kęs to 10 punktów i dłuższy wąż.';

  @override
  String get g04Rule3 => 'Im dłuższy wąż, tym szybciej pełznie.';

  @override
  String get g04Rule4 => 'Uderzenie w ścianę lub we własne ciało kończy grę.';

  @override
  String get g04Tip1 =>
      'Możesz spokojnie iść za własnym ogonem — sam się usunie.';

  @override
  String get g04Tip2 =>
      'Na początku trzymaj się brzegów i zostaw środek wolny.';

  @override
  String get g04Perfect => 'Idealna gra — plansza zapełniona!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'Długość $length · Wynik $score';
  }

  @override
  String get g04Length => 'Długość';

  @override
  String get g04FooterRunning => 'Przesuń, by skręcić.';

  @override
  String get g04FooterIdle => 'Przesuń palcem lub naciśnij „Graj”, by zacząć.';

  @override
  String get g05Objective =>
      'Wyczyść jak najwięcej linii, zanim stos sięgnie góry.';

  @override
  String get g05Rule1 =>
      'Przesuń w lewo lub prawo, aby ruszyć spadający klocek; dotknij, by go obrócić.';

  @override
  String get g05Rule2 => 'Przesuń w dół, aby klocek od razu spadł.';

  @override
  String get g05Rule3 => 'Wypełnij cały rząd, aby go usunąć i zdobyć punkty.';

  @override
  String get g05Rule4 =>
      'Usunięcie kilku rzędów naraz daje dużo więcej punktów.';

  @override
  String get g05Rule5 =>
      'Co dziesięć linii rośnie poziom i klocki spadają szybciej.';

  @override
  String get g05Tip1 => 'Blady zarys pokazuje, gdzie klocek wyląduje.';

  @override
  String get g05Tip2 =>
      'Odłóż klocek, dla którego nie masz miejsca, i użyj go później.';

  @override
  String get g05Tip3 =>
      'Zostaw jedną kolumnę dla długiego klocka, by usunąć cztery linie naraz.';

  @override
  String get g05Lines => 'Linie';

  @override
  String get g05ToppedOut => 'Stos dotarł do góry';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return 'Linie: $lines · Poziom: $level';
  }

  @override
  String get g05FieldRunning =>
      'Pole gry. Dotknij, by obrócić; przesuń, by ruszyć lub upuścić.';

  @override
  String get g05FieldIdle => 'Pole gry. Dotknij, aby zacząć.';

  @override
  String get g05Hold => 'Schowek';

  @override
  String get g05Next => 'Następny';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: pusto';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: klocek $piece';
  }

  @override
  String get g05MoveLeft => 'W lewo';

  @override
  String get g05Rotate => 'Obróć';

  @override
  String get g05HardDrop => 'Zrzuć';

  @override
  String get g05MoveRight => 'W prawo';

  @override
  String get g06Objective =>
      'Przesuwaj płytki, aż ułożą się od 1 do 15, z pustym miejscem na końcu.';

  @override
  String get g06Rule1 =>
      'Dotknij dowolnej płytki w tym samym wierszu lub kolumnie co puste miejsce.';

  @override
  String get g06Rule2 =>
      'Cały rząd płytek między nią a luką przesuwa się naraz.';

  @override
  String get g06Rule3 => 'Płytki na właściwym miejscu są podświetlone.';

  @override
  String get g06Tip1 =>
      'Najpierw ułóż górny wiersz, potem lewą kolumnę i idź do środka.';

  @override
  String get g06Tip2 => 'Każde rozdanie da się rozwiązać.';

  @override
  String get g06Placed => 'Na miejscu';

  @override
  String get g06Footer => 'Dotknij uniesionej płytki, by ją przesunąć.';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return 'Płytka $value, wiersz $row, kolumna $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return 'Płytka $value, wiersz $row, kolumna $col, można przesunąć';
  }

  @override
  String get g07Objective =>
      'Ułóż cztery swoje krążki w linii, zanim zrobi to SI.';

  @override
  String get g07Rule1 => 'Dotknij kolumny, aby wrzucić do niej krążek.';

  @override
  String get g07Rule2 => 'Krążki układają się od dołu.';

  @override
  String get g07Rule3 =>
      'Wygrywają cztery w linii — poziomo, pionowo lub po skosie.';

  @override
  String get g07Rule4 => 'Pełna plansza bez linii to remis.';

  @override
  String get g07Tip1 =>
      'Środkowa kolumna bierze udział w największej liczbie wygrywających linii.';

  @override
  String get g07Tip2 => 'Szukaj ruchu, który daje dwa zagrożenia naraz.';

  @override
  String get g07FourInRow => 'Cztery w rzędzie.';

  @override
  String get g07AiWins => 'SI wygrywa';

  @override
  String get g07TryCentre => 'Następnym razem spróbuj środkowej kolumny.';

  @override
  String get g07YourTurn => 'Twój ruch — dotknij kolumny, by wrzucić krążek.';

  @override
  String g07ColumnDrop(Object col) {
    return 'Kolumna $col, dotknij, by wrzucić';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'Kolumna $col, pełna';
  }

  @override
  String get g08Objective => 'Zamaluj pola tworzące ukryty obrazek.';

  @override
  String get g08Rule1 =>
      'Liczby przy wierszu lub kolumnie to kolejne bloki zamalowanych pól.';

  @override
  String get g08Rule2 =>
      'Wskazówka „3 1” to trzy zamalowane, co najmniej jedna przerwa i jedno zamalowane.';

  @override
  String get g08Rule3 =>
      'Dotknij pola, by je zamalować; dotknij ponownie, by wyczyścić.';

  @override
  String get g08Rule4 =>
      'W trybie krzyżyków oznaczaj pola, które na pewno są puste.';

  @override
  String get g08Rule5 => 'Wskazówka blednie, gdy linia do niej pasuje.';

  @override
  String get g08Tip1 =>
      'Zacznij od największych liczb — mają najmniej możliwych położeń.';

  @override
  String get g08Tip2 =>
      'Każdy obrazek da się rozwiązać logiką; nie trzeba zgadywać.';

  @override
  String get g08ClearMarks => 'Usuń znaczniki';

  @override
  String get g08Left => 'Zostało';

  @override
  String get g08Complete => 'Obrazek gotowy!';

  @override
  String get g08NoMistakes => 'Rozwiązane bez ani jednego błędu.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Po drodze $count błędu.',
      many: 'Po drodze $count błędów.',
      few: 'Po drodze $count błędy.',
      one: 'Po drodze $count błąd.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'Maluj';

  @override
  String get g08Cross => 'Krzyżyk';

  @override
  String get g08Filled => 'zamalowane';

  @override
  String get g08Crossed => 'skreślone';

  @override
  String get g09Objective =>
      'Odgadnij ukryte pięcioliterowe słowo w sześciu próbach.';

  @override
  String get g09Rule1 => 'Wpisz słowo z pięciu liter i naciśnij Enter.';

  @override
  String get g09Rule2 =>
      'Zielona płytka oznacza, że litera jest dobra i na swoim miejscu.';

  @override
  String get g09Rule3 =>
      'Żółta płytka oznacza, że litera jest w słowie, ale gdzie indziej.';

  @override
  String get g09Rule4 =>
      'Szara płytka oznacza, że tej litery w słowie w ogóle nie ma.';

  @override
  String get g09Rule5 =>
      'Klawiatura koloruje się, w miarę jak poznajesz litery.';

  @override
  String get g09Rule6 =>
      'Tryb trudny (płomień, przed pierwszą próbą): trzeba użyć każdej poznanej wskazówki — zielone litery zostają na miejscu, żółte muszą się pojawić.';

  @override
  String get g09Tip1 =>
      'Zacznij od słowa bogatego w samogłoski i częste spółgłoski.';

  @override
  String get g09Tip2 =>
      'Powtórzona litera dostaje tylko tyle oznaczeń, ile razy występuje w haśle.';

  @override
  String get g09HardOn => 'Tryb trudny: trzeba używać wskazówek';

  @override
  String get g09HardOff => 'Tryb trudny wyłączony';

  @override
  String get g09TooShort => 'Za mało liter';

  @override
  String get g09NotAWord => 'Brak słowa na liście';

  @override
  String get g09RoundOver => 'Runda się skończyła';

  @override
  String get g09UseHints => 'Użyj wskazówek';

  @override
  String g09MustPlace(Object position, Object letter) {
    return 'Litera $position to musi być $letter.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'Słowo musi zawierać literę $letter.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Odgadnięte w $count próby',
      many: 'Odgadnięte w $count próbach',
      few: 'Odgadnięte w $count próbach',
      one: 'Odgadnięte w $count próbie',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'Seria: $count';
  }

  @override
  String get g09NextWord => 'Następne słowo';

  @override
  String g09WordWas(Object word) {
    return 'Hasło to $word';
  }

  @override
  String get g09StreakReset => 'Seria wyzerowana.';

  @override
  String get g09TryAnother => 'Spróbuj innego';

  @override
  String get g09HardModeOnTooltip => 'Tryb trudny jest włączony';

  @override
  String get g09HardModeTooltip => 'Tryb trudny (przed pierwszą próbą)';

  @override
  String get g09Tries => 'Próby';

  @override
  String get g09Correct => 'dobrze';

  @override
  String get g09WrongPlace => 'złe miejsce';

  @override
  String get g09NotInWord => 'nie ma w słowie';

  @override
  String get g09NotSubmitted => 'niewysłane';

  @override
  String get g09Enter => 'ENTER';

  @override
  String get g10Objective => 'Zgaś wszystkie lampki.';

  @override
  String get g10Rule1 => 'Dotknięcie lampki przełącza ją i cztery sąsiednie.';

  @override
  String get g10Rule2 => 'Sąsiedzi po skosie się nie zmieniają.';

  @override
  String get g10Rule3 => 'Dwukrotne naciśnięcie tej samej lampki cofa efekt.';

  @override
  String get g10Rule4 => 'Każdą wylosowaną planszę da się rozwiązać.';

  @override
  String get g10Tip1 =>
      'Idź w dół planszy: zgaś górny rząd, naciskając rząd pod nim.';

  @override
  String get g10Tip2 =>
      'Kolejność nie ma znaczenia — liczy się, które lampki i ile razy.';

  @override
  String get g10Lit => 'Świeci';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wszystko zgaszone w $count ruchu',
      many: 'Wszystko zgaszone w $count ruchach',
      few: 'Wszystko zgaszone w $count ruchach',
      one: 'Wszystko zgaszone w $count ruchu',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'Dotknij lampki, by przełączyć ją i sąsiednie.';

  @override
  String get g10On => 'włączona';

  @override
  String get g10Off => 'zgaszona';

  @override
  String get commonColorBlue => 'Niebieski';

  @override
  String get commonColorYellow => 'Żółty';

  @override
  String get commonColorGreen => 'Zielony';

  @override
  String get commonColorRed => 'Czerwony';

  @override
  String get commonColorPurple => 'Fioletowy';

  @override
  String get commonColorCyan => 'Turkus';

  @override
  String get commonColorPink => 'Różowy';

  @override
  String get commonColorOrange => 'Oranżowy';

  @override
  String get commonColorLime => 'Limonkowy';

  @override
  String get commonColorNavy => 'Granatowy';

  @override
  String get commonNormal => 'Normalny';

  @override
  String get commonUndo => 'Cofnij';

  @override
  String get commonRestart => 'Od nowa';

  @override
  String get commonNewPuzzle => 'Nowa łamigłówka';

  @override
  String get commonNextPuzzle => 'Następna łamigłówka';

  @override
  String get commonNextLevel => 'Następny poziom';

  @override
  String get commonPlayAgain => 'Zagraj ponownie';

  @override
  String get commonChooseLevel => 'Wybierz poziom';

  @override
  String get commonPairs => 'Pary';

  @override
  String get commonFound => 'Znalezione';

  @override
  String get commonWins => 'Wygrane';

  @override
  String commonBestTime(Object time) {
    return 'Najlepszy czas: $time';
  }

  @override
  String get commonOutOfMoves => 'Koniec ruchów';

  @override
  String get commonDirUp => 'góra';

  @override
  String get commonDirDown => 'dół';

  @override
  String get commonDirLeft => 'lewo';

  @override
  String get commonDirRight => 'prawo';

  @override
  String get g11Objective =>
      'Odgadnij ukryty kod z czterech kolorów w dziesięciu próbach.';

  @override
  String get g11Rule1 =>
      'Dotknij miejsca, by je wybrać, a potem koloru, by go wstawić.';

  @override
  String get g11Rule2 => 'Wyślij, gdy wszystkie cztery miejsca są zajęte.';

  @override
  String get g11Rule3 => 'Pełny kołek oznacza dobry kolor na dobrym miejscu.';

  @override
  String get g11Rule4 => 'Pusty kołek oznacza dobry kolor na złym miejscu.';

  @override
  String get g11Rule5 =>
      'Położenie kołków nie wskazuje, którego miejsca dotyczą.';

  @override
  String get g11Tip1 =>
      'Najpierw sprawdź, które kolory w ogóle są w kodzie, potem je ustaw.';

  @override
  String get g11Tip2 =>
      'Podpowiedź wstawia próbę zgodną ze wszystkim, co już wiesz.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · kolory: $colors';
  }

  @override
  String get g11SuggestGuess => 'Zaproponuj próbę';

  @override
  String get g11Tries => 'Próby';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Złamany w $count próby',
      many: 'Złamany w $count próbach',
      few: 'Złamany w $count próbach',
      one: 'Złamany w $count próbie',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'Koniec prób';

  @override
  String g11CodeWas(Object code) {
    return 'Kod to $code.';
  }

  @override
  String get g11EmptySlot => 'Puste miejsce';

  @override
  String get g11FilledSlot => 'Zajęte miejsce';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return 'na miejscu: $exact, gdzie indziej: $misplaced';
  }

  @override
  String get g11Submit => 'Wyślij próbę';

  @override
  String get g12Objective =>
      'Zalej całą planszę jednym kolorem, zanim skończą się ruchy.';

  @override
  String get g12Rule1 => 'Twój obszar zaczyna się w lewym górnym rogu.';

  @override
  String get g12Rule2 => 'Wybierz kolor, aby przemalować cały swój obszar.';

  @override
  String get g12Rule3 => 'Stykające się pola tego koloru dołączają do obszaru.';

  @override
  String get g12Rule4 =>
      'Pola łączą się tylko w pionie i poziomie — nigdy po skosie.';

  @override
  String get g12Tip1 =>
      'Każda próbka pokazuje, ile pól możesz dzięki niej zdobyć.';

  @override
  String get g12Tip2 =>
      'Największy zysk od razu nie zawsze jest najlepszym ruchem na dłuższą metę.';

  @override
  String get g12PlayBestMove => 'Zrób najlepszy ruch';

  @override
  String get g12Claimed => 'Zdobyte';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zalane w $count ruchu',
      many: 'Zalane w $count ruchach',
      few: 'Zalane w $count ruchach',
      one: 'Zalane w $count ruchu',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return 'Zapas ruchów: $count.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return 'Zdobyto $percent%.';
  }

  @override
  String get g12CurrentColour => 'Obecny kolor';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zyskasz $count pola',
      many: 'Zyskasz $count pól',
      few: 'Zyskasz $count pola',
      one: 'Zyskasz $count pole',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective =>
      'Połącz każdą parę jednakowych kropek i wypełnij wszystkie pola.';

  @override
  String get g13Rule1 =>
      'Przeciągnij od kropki do jej pary, aby narysować rurę.';

  @override
  String get g13Rule2 =>
      'Rury nie mogą się krzyżować — narysowanie przez inną rurę ją przecina.';

  @override
  String get g13Rule3 =>
      'Przeciągnij z powrotem po rurze, aby cofnąć jej część.';

  @override
  String get g13Rule4 =>
      'Łamigłówka jest rozwiązana dopiero, gdy wszystkie pola są zakryte.';

  @override
  String get g13Tip1 =>
      'Zacznij od kropek w rogach i przy brzegach — mają mniej dróg.';

  @override
  String get g13Tip2 =>
      'Jeśli do pola może dotrzeć tylko jeden kolor, musi przez nie przejść.';

  @override
  String get g13ClearAll => 'Usuń wszystkie rury';

  @override
  String get g13Filled => 'Wypełnione';

  @override
  String get g13Won => 'Wszystkie rury połączone';

  @override
  String g13WonDetail(Object count) {
    return 'Plansza wypełniona, liczba kolorów: $count.';
  }

  @override
  String get g13Hint => 'Przeciągnij od kropki do jej pary.';

  @override
  String get g14Objective => 'Przepchnij każdą skrzynię na oznaczone pole.';

  @override
  String get g14Rule1 => 'Przesuń palcem lub użyj strzałek, aby chodzić.';

  @override
  String get g14Rule2 => 'Wejście w skrzynię popycha ją o jedno pole.';

  @override
  String get g14Rule3 =>
      'Skrzynie można tylko pchać — nigdy ciągnąć — i tylko jedną naraz.';

  @override
  String get g14Rule4 =>
      'Skrzynia przy ścianach z dwóch sąsiednich stron już się nie ruszy.';

  @override
  String get g14Tip1 => 'Skrzynie wepchnięte w róg utkną; gra cię ostrzeże.';

  @override
  String get g14Tip2 =>
      'Cofaj do woli — planowanie jest lepsze niż zgadywanie.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Poziom ukończony w $count ruchu',
      many: 'Poziom ukończony w $count ruchach',
      few: 'Poziom ukończony w $count ruchach',
      one: 'Poziom ukończony w $count ruchu',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pchnięcia.',
      many: '$count pchnięć.',
      few: '$count pchnięcia.',
      one: '$count pchnięcie.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'Skrzynia utknęła w rogu';

  @override
  String get g14StuckDetail => 'Cofnij ruch albo zacznij poziom od nowa.';

  @override
  String get g14Boxes => 'Skrzynie';

  @override
  String get g14Done => 'Gotowe';

  @override
  String get g14Wall => 'ściana';

  @override
  String get g14You => 'ty';

  @override
  String get g14YouOnGoal => 'ty, na polu docelowym';

  @override
  String get g14Box => 'skrzynia';

  @override
  String get g14BoxOnGoal => 'skrzynia na celu';

  @override
  String get g14Goal => 'cel';

  @override
  String get g14Floor => 'podłoga';

  @override
  String get g14LevelFirstSteps => 'Pierwsze kroki';

  @override
  String get g14LevelTwoBoxes => 'Dwie skrzynie';

  @override
  String get g14LevelCornerStore => 'Sklepik na rogu';

  @override
  String get g14LevelSideBySide => 'Ramię w ramię';

  @override
  String get g14LevelCorridor => 'Korytarz';

  @override
  String get g14LevelCrossing => 'Skrzyżowanie';

  @override
  String get g14LevelThreeInARow => 'Trzy w rzędzie';

  @override
  String get g14LevelAroundTheBlock => 'Dookoła kwartału';

  @override
  String get g14LevelPantry => 'Spiżarnia';

  @override
  String get g14LevelZigZag => 'Zygzak';

  @override
  String get g14LevelFourCorners => 'Cztery rogi';

  @override
  String get g14LevelWarehouse => 'Magazyn';

  @override
  String get g15Objective =>
      'Obracaj rury tak, aby każda płytka była połączona ze źródłem.';

  @override
  String get g15Rule1 =>
      'Dotknij płytki, aby obrócić ją o ćwierć obrotu w prawo.';

  @override
  String get g15Rule2 => 'Woda płynie z lewego górnego rogu.';

  @override
  String get g15Rule3 =>
      'Napełnione rury są podświetlone, suche pozostają przygaszone.';

  @override
  String get g15Rule4 =>
      'Łamigłówka jest rozwiązana, gdy woda dociera wszędzie i żadna rura nie jest otwarta.';

  @override
  String get g15Tip1 =>
      'Idź od źródła na zewnątrz — płytka z wodą jest już ustalona.';

  @override
  String get g15Tip2 =>
      'Płytki w rogach i przy brzegach mają mniej poprawnych ustawień.';

  @override
  String get g15FixTile => 'Napraw jedną płytkę';

  @override
  String get g15Turns => 'Obroty';

  @override
  String get g15Fed => 'Z wodą';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sieć gotowa w $count obrotu',
      many: 'Sieć gotowa w $count obrotach',
      few: 'Sieć gotowa w $count obrotach',
      one: 'Sieć gotowa w $count obrocie',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'Dotknij płytki, aby ją obrócić.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'otwarte $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'źródło, otwarte $sides, $state';
  }

  @override
  String get g15Flowing => 'z wodą';

  @override
  String get g15Dry => 'sucha';

  @override
  String get g16Objective =>
      'Powtórz sekwencję kolorów. Co rundę wydłuża się o jeden.';

  @override
  String get g16Rule1 => 'Patrz, w jakiej kolejności zapalają się pola.';

  @override
  String get g16Rule2 => 'Dotknij ich w tej samej kolejności.';

  @override
  String get g16Rule3 => 'Jedno złe pole kończy grę.';

  @override
  String get g16Rule4 => 'Co pięć rund sekwencja przyspiesza.';

  @override
  String get g16Tip1 =>
      'Wymawiaj kolory na głos — dźwięk łatwiej zapamiętać niż obraz.';

  @override
  String get g16Tip2 =>
      'Dziel długie sekwencje na pary, zamiast pamiętać całą listę.';

  @override
  String get g16PressStart => 'Naciśnij Start, aby grać';

  @override
  String get g16Watch => 'Patrz na sekwencję…';

  @override
  String g16YourTurn(Object count) {
    return 'Twój ruch — zostało: $count';
  }

  @override
  String g16Reached(Object level) {
    return 'Osiągnięty poziom: $level';
  }

  @override
  String g16Lit(Object color) {
    return '$color, świeci';
  }

  @override
  String get g17Objective =>
      'Znajdź wszystkie pary w jak najmniejszej liczbie ruchów.';

  @override
  String get g17Rule1 => 'Dotknij karty, aby ją odkryć.';

  @override
  String get g17Rule2 => 'Odkryj dwie karty: jeśli pasują, zostają odkryte.';

  @override
  String get g17Rule3 => 'Jeśli nie pasują, obie się zakrywają.';

  @override
  String get g17Rule4 => 'Ruch to odkrycie jednej pary kart.';

  @override
  String get g17Tip1 =>
      'Sprawdzaj po jednym rogu — miejsce łatwiej zapamiętać niż symbol.';

  @override
  String get g17Tip2 =>
      'Odkrywając nową kartę, nazwij ją i zapamiętaj, gdzie leży.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wszystkie pary w $count ruchu · $time',
      many: 'Wszystkie pary w $count ruchach · $time',
      few: 'Wszystkie pary w $count ruchach · $time',
      one: 'Wszystkie pary w $count ruchu · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'Nowe rozdanie';

  @override
  String get g17Hint => 'Dotknij dwóch kart, by znaleźć parę.';

  @override
  String get g17Matched => 'para';

  @override
  String get g17FaceUp => 'odkryta';

  @override
  String get g17FaceDown => 'zakryta';

  @override
  String g17Card(Object number, Object state) {
    return 'Karta $number, $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return 'Karta $number, $state, symbol $symbol';
  }

  @override
  String get g18Objective =>
      'Zatop pięć statków wroga, zanim komputer zatopi twoje.';

  @override
  String get g18Rule1 => 'Dotknij pola na planszy wroga, aby strzelić.';

  @override
  String get g18Rule2 => 'Czerwone pole to trafienie, blada kropka to pudło.';

  @override
  String get g18Rule3 => 'Statki mają 5, 4, 3, 3 i 2 pola długości.';

  @override
  String get g18Rule4 =>
      'Po każdym twoim strzale komputer odpowiada. W menu wybierz jego celność: Łatwy strzela losowo, Normalny szuka wokół trafień, Trudny celuje tam, gdzie mogą być twoje statki.';

  @override
  String get g18Tip1 =>
      'Strzelaj po ukośnej siatce — żaden statek się przed nią nie ukryje.';

  @override
  String get g18Tip2 =>
      'Po trafieniu szukaj reszty w tym samym wierszu i kolumnie.';

  @override
  String get g18FirstShot => 'Oddaj pierwszy strzał.';

  @override
  String get g18YouSank => 'Wrogi statek zatopiony!';

  @override
  String get g18Hit => 'Trafiony!';

  @override
  String get g18Miss => 'Pudło.';

  @override
  String g18TheySank(Object event) {
    return '$event Wróg zatopił twój statek.';
  }

  @override
  String get g18Opponent => 'Rywal';

  @override
  String get g18AiEasy => 'Łatwy — strzela losowo';

  @override
  String get g18AiNormal => 'Normalny — poluje po trafieniu';

  @override
  String get g18AiHard => 'Trudny — celuje, gdzie zmieszczą się statki';

  @override
  String get g18Shots => 'Strzały';

  @override
  String get g18Enemy => 'Wróg';

  @override
  String get g18Yours => 'Twoje';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Flota wroga zniszczona w $count strzału',
      many: 'Flota wroga zniszczona w $count strzałach',
      few: 'Flota wroga zniszczona w $count strzałach',
      one: 'Flota wroga zniszczona w $count strzale',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'Twoja flota zatonęła';

  @override
  String get g18NewBattle => 'Nowa bitwa';

  @override
  String get g18EnemyWaters => 'Wody wroga';

  @override
  String get g18TapToFire => 'Dotknij, by strzelić';

  @override
  String get g18YourFleet => 'Twoja flota';

  @override
  String get g18IncomingFire => 'Ostrzał wroga';

  @override
  String get g18HitCell => 'trafione';

  @override
  String g18HitSunk(Object ship) {
    return 'trafiony, $ship zatopiony';
  }

  @override
  String get g18MissCell => 'pudło';

  @override
  String get g18Unknown => 'nieznane';

  @override
  String get g18Carrier => 'Lotniskowiec';

  @override
  String get g18Battleship => 'Pancernik';

  @override
  String get g18Cruiser => 'Krążownik';

  @override
  String get g18Submarine => 'Okręt podwodny';

  @override
  String get g18Destroyer => 'Niszczyciel';

  @override
  String get g19Objective => 'Odgadnij ukryte słowo, litera po literze.';

  @override
  String get g19Rule1 => 'Dotknij litery, aby ją sprawdzić.';

  @override
  String get g19Rule2 =>
      'Dobre litery odkrywają się wszędzie, gdzie występują.';

  @override
  String get g19Rule3 => 'Każda zła litera dorysowuje kolejną część postaci.';

  @override
  String get g19Rule4 => 'Po sześciu błędach runda jest przegrana.';

  @override
  String get g19Tip1 =>
      'Zacznij od samogłosek — każde słowo ma przynajmniej jedną.';

  @override
  String get g19Tip2 => 'Kategoria to prawdziwa wskazówka; zawęża wybór.';

  @override
  String get g19WordLength => 'Długość słowa';

  @override
  String get g19AnyLength => 'Dowolna długość';

  @override
  String get g19Easy => 'Łatwy — 8 liter lub więcej';

  @override
  String get g19Medium => 'Średni — 7 liter';

  @override
  String get g19Hard => 'Trudny — 6 liter lub mniej';

  @override
  String get g19Lives => 'Życia';

  @override
  String g19YouGot(Object word) {
    return 'Odgadnięte: „$word”';
  }

  @override
  String g19WordWas(Object word) {
    return 'Hasło to „$word”';
  }

  @override
  String get g19NextWord => 'Następne słowo';

  @override
  String g19WordLabel(Object letters) {
    return 'Słowo: $letters';
  }

  @override
  String get g19Blank => 'puste';

  @override
  String get g19NotTried => 'niesprawdzona';

  @override
  String get g19Correct => 'dobra';

  @override
  String get g19Wrong => 'zła';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return 'Błędy: $count z $max';
  }

  @override
  String get g19TopicAnimals => 'Zwierzęta';

  @override
  String get g19TopicFood => 'Jedzenie i napoje';

  @override
  String get g19TopicPlaces => 'Miejsca';

  @override
  String get g19TopicScience => 'Nauka';

  @override
  String get g19TopicSport => 'Sport i gry';

  @override
  String get g19TopicArt => 'Muzyka i sztuka';

  @override
  String get g19TopicEveryday => 'Codzienność';

  @override
  String get g20Objective => 'Znajdź wszystkie ukryte słowa w siatce liter.';

  @override
  String get g20Rule1 =>
      'Słowa biegną w każdym kierunku, także wstecz i po skosie — oprócz poziomu Łatwy, gdzie tylko w prawo lub w dół.';

  @override
  String get g20Rule2 =>
      'W menu wybierz Łatwy (10×10), Normalny (12×12) lub Trudny (14×14).';

  @override
  String get g20Rule3 =>
      'Przeciągnij od pierwszej do ostatniej litery, aby zaznaczyć słowo.';

  @override
  String get g20Rule4 =>
      'Znalezione słowa są podświetlane i skreślane z listy.';

  @override
  String get g20Rule5 =>
      'Łamigłówka jest skończona, gdy znajdziesz wszystkie słowa.';

  @override
  String get g20Tip1 =>
      'Najpierw szukaj rzadkich liter — szybko zawężają poszukiwania.';

  @override
  String get g20Tip2 => 'Sprawdzaj przekątne; najłatwiej je przeoczyć.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size, słowa: $count';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size, słowa: $count, tylko w przód';
  }

  @override
  String g20Won(Object time) {
    return 'Wszystkie słowa znalezione w czasie $time';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, znaleziona';
  }

  @override
  String get commonConflict => 'konflikt';

  @override
  String commonDigit(Object digit) {
    return 'Cyfra $digit';
  }

  @override
  String get commonNewBoard => 'Nowa plansza';

  @override
  String get commonNeeded => 'Potrzeba';

  @override
  String get commonFilled => 'Wypełnione';

  @override
  String get commonUndecided => 'nierozstrzygnięte';

  @override
  String get commonCrossed => 'skreślone';

  @override
  String get commonTarget => 'Cel';

  @override
  String get g22Objective =>
      'Przesuwaj płytki, aż ułożą się od 1 do 8 z luką na końcu.';

  @override
  String get g22Rule1 => 'Dotknij płytki obok luki, aby ją wsunąć.';

  @override
  String get g22Rule2 =>
      'Dalsze płytki w wierszu lub kolumnie przesuwają się razem.';

  @override
  String get g22Rule3 => 'Każde rozdanie na pewno da się rozwiązać.';

  @override
  String get g22Tip1 =>
      'Najpierw górny wiersz, potem lewa kolumna — reszta to łamigłówka 2×2.';

  @override
  String get g22Tip2 =>
      'Cel pokazuje najmniejszą możliwą liczbę ruchów z planszy początkowej.';

  @override
  String get g22Perfect => 'Idealnie — najmniejsza możliwa liczba ruchów';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rozwiązane w $count ruchu (najlepiej: $best)',
      many: 'Rozwiązane w $count ruchach (najlepiej: $best)',
      few: 'Rozwiązane w $count ruchach (najlepiej: $best)',
      one: 'Rozwiązane w $count ruchu (najlepiej: $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'Dotknij płytki obok luki, by ją przesunąć.';

  @override
  String get g22Gap => 'Luka';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'Płytka $value, wiersz $row, kolumna $col';
  }

  @override
  String get g22InPlace => 'na miejscu';

  @override
  String get g22CanMove => 'można ruszyć';

  @override
  String get g23Objective =>
      'Wypełnij białe pola cyframi 1–9, tak by każdy ciąg dawał sumę ze wskazówki.';

  @override
  String get g23Rule1 =>
      'Liczba nad przekątną to suma ciągu po jej prawej stronie.';

  @override
  String get g23Rule2 => 'Liczba pod przekątną to suma ciągu poniżej.';

  @override
  String get g23Rule3 => 'W jednym ciągu cyfra nie może się powtarzać.';

  @override
  String get g23Rule4 => 'Dotknij pola, a potem cyfry, by ją wpisać.';

  @override
  String get g23Tip1 =>
      'Krótkie ciągi ze skrajnymi sumami to dobry start: 3 w dwóch polach to tylko 1 i 2.';

  @override
  String get g23Tip2 =>
      'Pole wspólne dla dwóch ciągów ma dwa ograniczenia — zacznij od niego.';

  @override
  String get g23Reveal => 'Pokaż rozwiązanie';

  @override
  String get g23Boards => 'Plansze';

  @override
  String get g23Won => 'Wszystkie sumy się zgadzają';

  @override
  String get g23Block => 'Blokada';

  @override
  String g23Clue(Object parts) {
    return 'Wskazówka: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'w dół $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'w poprzek $sum';
  }

  @override
  String get g24Objective =>
      'Zacieniaj pola tak, by w żadnym wierszu ani kolumnie liczba się nie powtarzała.';

  @override
  String get g24Rule1 =>
      'Dotknij raz, by zacienić pole, drugi raz, by zakreślić, trzeci, by wyczyścić.';

  @override
  String get g24Rule2 => 'Dwa zacienione pola nie mogą stykać się bokiem.';

  @override
  String get g24Rule3 =>
      'Wszystkie jasne pola muszą tworzyć jeden spójny obszar.';

  @override
  String get g24Rule4 => 'Zacieniać warto tylko powtórzone liczby.';

  @override
  String get g24Tip1 =>
      'Przy trzech jednakowych liczbach pod rząd środkowa zostaje.';

  @override
  String get g24Tip2 =>
      'Kółko to notatka dla ciebie — zaznaczaj nim pola, które na pewno zostają.';

  @override
  String get g24Repeats =>
      'Jakaś liczba wciąż powtarza się w wierszu lub kolumnie.';

  @override
  String get g24Touching => 'Dwa zacienione pola się stykają.';

  @override
  String get g24NotRepeat => 'Zacienione pole nie było powtórką.';

  @override
  String get g24Split => 'Jasne pola są podzielone na osobne obszary.';

  @override
  String get g24ShadeOne => 'Zacień jedno pole';

  @override
  String get g24Shaded => 'Zacienione';

  @override
  String get g24Won => 'Wiersze i kolumny bez powtórek';

  @override
  String get g24Hint => 'Dotknij pola, by je zacienić.';

  @override
  String get commonShaded => 'zacienione';

  @override
  String get g24CircledState => 'w kółku';

  @override
  String get g25Objective =>
      'Pomaluj planszę tak, by każda liczba stała na wyspie tej wielkości, a reszta była jednym morzem.';

  @override
  String get g25Rule1 =>
      'Dotykaj pola, by je zmieniać: puste → morze → wyspa → puste.';

  @override
  String get g25Rule2 =>
      'Każda wyspa ma dokładnie jedną liczbę, równą jej wielkości.';

  @override
  String get g25Rule3 => 'Wyspy nigdy nie stykają się bokami.';

  @override
  String get g25Rule4 => 'Morze jest jedną całością i nie zawiera bloku 2×2.';

  @override
  String get g25Tip1 =>
      'Pole między dwiema liczbami musi być morzem — nie może należeć do obu.';

  @override
  String get g25Tip2 => 'Zacznij od jedynek: każdy sąsiad jedynki to morze.';

  @override
  String get g25Pool => 'Blok 2×2 to samo morze.';

  @override
  String get g25SeaSplit => 'Morze jest podzielone na osobne części.';

  @override
  String get g25BadIsland => 'Wyspa ma złą wielkość.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wciąż nierozstrzygnięte: $count pola.',
      many: 'Wciąż nierozstrzygnięte: $count pól.',
      few: 'Wciąż nierozstrzygnięte: $count pola.',
      one: 'Wciąż nierozstrzygnięte: $count pole.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'Pomaluj jedno pole';

  @override
  String get g25Sea => 'Morze';

  @override
  String get g25Left => 'Zostało';

  @override
  String get g25Won => 'Wszystkie wyspy mają dobrą wielkość';

  @override
  String g25IslandOf(Object size) {
    return 'wyspa o wielkości $size';
  }

  @override
  String get g25SeaState => 'morze';

  @override
  String get g25IslandState => 'wyspa';

  @override
  String get g26Objective => 'Narysuj jedną zamkniętą pętlę po kropkach.';

  @override
  String get g26Rule1 =>
      'Dotykaj miejsca między kropkami: nic → linia → krzyżyk → nic.';

  @override
  String get g26Rule2 =>
      'Liczba mówi, ile z czterech boków pola wykorzystuje pętla.';

  @override
  String get g26Rule3 => 'Pętla nigdy się nie rozgałęzia ani nie przecina.';

  @override
  String get g26Rule4 =>
      'Wszystkie linie muszą tworzyć jedną pętlę, a nie kilka.';

  @override
  String get g26Tip1 =>
      '0 oznacza, że żaden bok nie jest użyty — od razu skreśl wszystkie cztery.';

  @override
  String get g26Tip2 =>
      'Krzyżyki są tak przydatne jak linie: wykluczenie boku zawęża resztę.';

  @override
  String get g26Start => 'Dotknij między kropkami, by narysować linię.';

  @override
  String get g26Branch => 'Z kropki wychodzą ponad dwie linie.';

  @override
  String get g26WrongClue => 'Liczba nie zgadza się z bokami.';

  @override
  String get g26LooseEnd => 'Linia ma luźny koniec.';

  @override
  String get g26TwoLoops => 'Jest więcej niż jedna pętla.';

  @override
  String get g26DrawOne => 'Narysuj jedną linię';

  @override
  String get g26Lines => 'Linie';

  @override
  String get g26Won => 'Jedna czysta pętla';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'Krawędź pozioma od wiersza $row, kolumny $col, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'Krawędź pionowa od wiersza $row, kolumny $col, $state';
  }

  @override
  String get commonBlank => 'puste';

  @override
  String get g26Line => 'linia';

  @override
  String get g27Objective =>
      'Oświetl wszystkie białe pola tak, by żadne dwie żarówki nie świeciły na siebie.';

  @override
  String get g27Rule1 =>
      'Dotykaj białego pola: puste → żarówka → krzyżyk → puste.';

  @override
  String get g27Rule2 =>
      'Żarówka oświetla swoje pole i świeci wzdłuż wiersza i kolumny aż do ściany.';

  @override
  String get g27Rule3 => 'Żarówka nie może świecić na inną żarówkę.';

  @override
  String get g27Rule4 =>
      'Ściana z liczbą musi stykać się z dokładnie tyloma żarówkami.';

  @override
  String get g27Tip1 =>
      '0 wyklucza wszystkie cztery pola obok — od razu je skreśl.';

  @override
  String get g27Tip2 =>
      '4 wypełnia wszystkie cztery; 3 w rogu jest prawie tak samo jednoznaczna.';

  @override
  String get g27SeeEachOther => 'Dwie żarówki świecą na siebie.';

  @override
  String get g27WrongClue => 'Przy ścianie z liczbą jest zła liczba żarówek.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wciąż ciemne: $count pola.',
      many: 'Wciąż ciemne: $count pól.',
      few: 'Wciąż ciemne: $count pola.',
      one: 'Wciąż ciemne: $count pole.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'Ustaw jedną żarówkę';

  @override
  String get g27Bulbs => 'Żarówki';

  @override
  String get g27DarkPill => 'Ciemne';

  @override
  String get g27Won => 'Wszystkie pola oświetlone';

  @override
  String get commonWall => 'ściana';

  @override
  String g27WallNeeding(Object count) {
    return 'ściana z liczbą $count';
  }

  @override
  String get g27Lit => 'jasne';

  @override
  String get g27DarkState => 'ciemne';

  @override
  String get g27Bulb => 'żarówka';

  @override
  String get g28Objective =>
      'Rozbij po namiocie przy każdym drzewie, zgodnie z liczbami w wierszach i kolumnach.';

  @override
  String get g28Rule1 => 'Dotykaj pola: puste → namiot → trawa → puste.';

  @override
  String get g28Rule2 =>
      'Każdy namiot łączy się z jednym drzewem tuż nad, pod, z lewej lub z prawej.';

  @override
  String get g28Rule3 => 'Namioty nie mogą się stykać, nawet rogami.';

  @override
  String get g28Rule4 =>
      'Liczby mówią, ile namiotów jest w danym wierszu lub kolumnie.';

  @override
  String get g28Tip1 => 'Wiersz lub kolumnę z 0 można od razu wypełnić trawą.';

  @override
  String get g28Tip2 => 'Drzewo z jednym wolnym sąsiadem wymusza tam namiot.';

  @override
  String get g28Touching => 'Dwa namioty się stykają.';

  @override
  String get g28NoPairing => 'Namioty nie łączą się w pary z drzewami.';

  @override
  String get g28WrongCount => 'Liczba w wierszu lub kolumnie się nie zgadza.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zostało $count namiotu do rozbicia.',
      many: 'Zostało $count namiotów do rozbicia.',
      few: 'Zostały $count namioty do rozbicia.',
      one: 'Został $count namiot do rozbicia.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'Rozbij jeden namiot';

  @override
  String get g28Tents => 'Namioty';

  @override
  String get g28Trees => 'Drzewa';

  @override
  String get g28Won => 'Każde drzewo ma namiot';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kolumna $column potrzebuje $count namiotu',
      many: 'Kolumna $column potrzebuje $count namiotów',
      few: 'Kolumna $column potrzebuje $count namiotów',
      one: 'Kolumna $column potrzebuje $count namiotu',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wiersz $row potrzebuje $count namiotu',
      many: 'Wiersz $row potrzebuje $count namiotów',
      few: 'Wiersz $row potrzebuje $count namiotów',
      one: 'Wiersz $row potrzebuje $count namiotu',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'drzewo';

  @override
  String get g28Tent => 'namiot';

  @override
  String get g28Grass => 'trawa';

  @override
  String get g29Objective =>
      'Wypełnij pola tak, by każdy wiersz i kolumna pasowały do wskazówki.';

  @override
  String get g29Rule1 => 'Dotykaj pola: nieznane → pełne → wycięte → nieznane.';

  @override
  String get g29Rule2 =>
      'Wskazówka podaje długości kolejnych bloków pełnych pól w tej linii.';

  @override
  String get g29Rule3 => 'Bloki dzieli co najmniej jedno wycięte pole.';

  @override
  String get g29Rule4 =>
      'Kształt jest znaleziony, gdy wszystkie wiersze i kolumny się zgadzają.';

  @override
  String get g29Tip1 => 'Liczba równa długości linii wypełnia ją całą.';

  @override
  String get g29Tip2 =>
      'Wycinanie pola jest tak przydatne jak wypełnianie — rozdziela bloki.';

  @override
  String get g29SettleOne => 'Ustal jedno pole';

  @override
  String get g29Lines => 'Linie';

  @override
  String get g29Won => 'Kształt się zgadza';

  @override
  String get g29NewShape => 'Nowy kształt';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Do dopasowania: $count linii.',
      many: 'Do dopasowania: $count linii.',
      few: 'Do dopasowania: $count linie.',
      one: 'Do dopasowania: $count linia.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'Kolumna $column, wskazówka $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'Wiersz $row, wskazówka $runs';
  }

  @override
  String get g29Zero => 'zero';

  @override
  String get g29FilledState => 'pełne';

  @override
  String get g29Carved => 'wycięte';

  @override
  String get g30Objective =>
      'Wypełnij siatkę tak, by każdy wiersz i kolumna miały każdą cyfrę raz, a każda klatka dawała swój wynik.';

  @override
  String get g30Rule1 => 'Dotknij pola, a potem cyfry, by ją wpisać.';

  @override
  String get g30Rule2 =>
      'Klatka to grupa w grubej ramce; jej etykieta podaje wynik i działanie.';

  @override
  String get g30Rule3 => 'Odejmowanie i dzielenie działają w obie strony.';

  @override
  String get g30Rule4 => 'Klatka z samą liczbą zawiera po prostu tę cyfrę.';

  @override
  String get g30Tip1 =>
      'Klatki z jednym polem są za darmo — wypełnij je najpierw.';

  @override
  String get g30Tip2 =>
      'Klatka z dwóch pól z dużym iloczynem ma zwykle mało możliwości.';

  @override
  String get g30FillOne => 'Wypełnij jedno pole';

  @override
  String get g30Cages => 'Klatki';

  @override
  String get g30Won => 'Wszystkie klatki się zgadzają';

  @override
  String g30Holds(Object target) {
    return 'W tym polu jest $target.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'Klatka daje wynik $target, liczba pól: $count.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'klatka $label';
  }

  @override
  String get commonCpu => 'CPU';

  @override
  String get commonComputerWins => 'Komputer wygrywa.';

  @override
  String get commonComputerThinking => 'Komputer myśli…';

  @override
  String get commonDraw => 'Remis.';

  @override
  String get commonYourTurnBlack => 'Twój ruch — grasz czarnymi.';

  @override
  String get commonWinningLine => 'wygrywająca linia';

  @override
  String get commonSelected => 'wybrane';

  @override
  String get commonCanMoveHere => 'można tu ruszyć';

  @override
  String get commonPuzzle => 'Łamigłówka';

  @override
  String get g31Objective =>
      'Ustal, jaka cyfra kryje się pod każdą literą, by działanie się zgadzało.';

  @override
  String get g31Rule1 => 'Dotknij litery, a potem cyfry, by ją przypisać.';

  @override
  String get g31Rule2 => 'Każda litera oznacza inną cyfrę.';

  @override
  String get g31Rule3 => 'Żadne słowo nie zaczyna się od zera.';

  @override
  String get g31Rule4 =>
      'Łamigłówka jest rozwiązana, gdy dodawanie się zgadza.';

  @override
  String get g31Tip1 => 'Pierwsza litera dłuższego wyniku to prawie zawsze 1.';

  @override
  String get g31Tip2 => 'Zacznij od prawej kolumny — nie ma tam przeniesienia.';

  @override
  String get g31ChoosePuzzle => 'Wybierz łamigłówkę';

  @override
  String get g31RevealLetter => 'Odkryj jedną literę';

  @override
  String get g31Letters => 'Litery';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — rozwiązane';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'Łamigłówka: $puzzle';
  }

  @override
  String get g31AssignAll => 'Przypisz wszystkie litery, by sprawdzić sumę.';

  @override
  String g31Correct(Object total) {
    return '$total — dobrze';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total, a wynik to $target';
  }

  @override
  String g31Letter(Object letter) {
    return 'Litera $letter';
  }

  @override
  String get g31Unassigned => 'nieprzypisana';

  @override
  String get g31InUse => 'zajęta';

  @override
  String get g32Objective =>
      'Ułóż liczby tak, by każdy wiersz, kolumna i obie przekątne dawały tę samą sumę.';

  @override
  String get g32Rule1 => 'Dotknij pola, a potem liczby, by ją wstawić.';

  @override
  String get g32Rule2 => 'Każda liczba jest użyta dokładnie raz.';

  @override
  String get g32Rule3 =>
      'Ciemne pola są rozdane z góry i nie można ich ruszać.';

  @override
  String get g32Rule4 =>
      'Liczba już leżąca na planszy przenosi się, gdy wstawisz ją ponownie.';

  @override
  String get g32Tip1 => 'W środku kwadratu 3×3 zawsze stoi środkowa liczba, 5.';

  @override
  String get g32Tip2 => 'Pełna, lecz błędna linia świeci na czerwono.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · suma $total';
  }

  @override
  String get g32FillOne => 'Wypełnij jedno pole';

  @override
  String get commonPlaced => 'Ułożone';

  @override
  String get g32Lines => 'Linie';

  @override
  String g32Won(Object total) {
    return 'Każda linia daje $total';
  }

  @override
  String g32MustSum(Object total) {
    return 'Każda linia musi dawać $total.';
  }

  @override
  String get g32Given => 'podane';

  @override
  String get g32LineWrong => 'błędna linia';

  @override
  String g32Number(Object number) {
    return 'Liczba $number';
  }

  @override
  String get g32PlacedState => 'wstawiona';

  @override
  String get g33Objective => 'Ustal, co daje obwód dla wylosowanych wejść.';

  @override
  String get g33Rule1 =>
      'Każda runda losuje bity wejściowe. Prowadź je przez bramki.';

  @override
  String get g33Rule2 => 'Potem przewidź wyjście: dotknij 0 lub 1.';

  @override
  String get g33Rule3 =>
      'Po odpowiedzi przewody się zapalają i pokazują, co się naprawdę stało.';

  @override
  String g33Rule4(Object count) {
    return 'Dobre odpowiedzi pod rząd tworzą serię. Po ręcznie ułożonych obwodach (liczba: $count) przychodzi obwód losowy: co rundę nowy.';
  }

  @override
  String get g33Tip1 => 'Idź z góry na dół i zapisuj każdy przewód po drodze.';

  @override
  String get g33Tip2 =>
      'NAND i NOR to po prostu AND i OR z odwróconym wynikiem.';

  @override
  String get g33ChooseCircuit => 'Wybierz obwód';

  @override
  String get g33RandomOption => 'Obwód losowy (co rundę nowy)';

  @override
  String get g33RandomCircuit => 'Obwód losowy';

  @override
  String g33HalfAdder(Object formula) {
    return 'Przeniesienie półsumatora: $formula';
  }

  @override
  String get g33Majority => 'Większość: co najmniej dwa wejścia to 1';

  @override
  String g33Correct(Object value) {
    return 'Dobrze — wyjście to $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'Wyjście to $value, a nie $guess';
  }

  @override
  String get g33NextCircuit => 'Następny obwód';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Głębokość $depth · $count bramki',
      many: 'Głębokość $depth · $count bramek',
      few: 'Głębokość $depth · $count bramki',
      one: 'Głębokość $depth · $count bramka',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'Inny obwód';

  @override
  String get g33NewInputs => 'Nowe wejścia, ten sam obwód';

  @override
  String g33Input(Object name, Object value) {
    return 'Wejście $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $gate dla $inputs';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a i $b';
  }

  @override
  String get g33Question => 'Co daje ten obwód?';

  @override
  String g33Answer(Object value) {
    return 'Odpowiedź $value';
  }

  @override
  String get g33HintAnd => 'Wyjście to 1 tylko, gdy oba wejścia to 1.';

  @override
  String get g33HintOr => 'Wyjście to 1, gdy choć jedno wejście to 1.';

  @override
  String get g33HintNot => 'Wyjście to odwrotność A. B nie jest podłączone.';

  @override
  String get g33HintXor => 'Wyjście to 1, gdy wejścia się różnią.';

  @override
  String get g33HintNand => 'Wyjście to 0 tylko, gdy oba wejścia to 1.';

  @override
  String get g33HintAndOr => 'Najpierw AND dwóch pierwszych, potem OR z C.';

  @override
  String get g33HintAndBOrC => 'Najpierw OR dwóch ostatnich, potem AND z A.';

  @override
  String get g33HintNotXor => 'Najpierw odwróć A, potem XOR wyniku z B.';

  @override
  String get g33HintXorNotC => 'A i B muszą się różnić, a C musi być 0.';

  @override
  String get g33HintNor => 'NOR to 1 tylko, gdy oba wejścia to 0.';

  @override
  String get g33HintHalfAdder => 'A musi być 1 oraz dokładnie jedno z B lub C.';

  @override
  String get g33HintMajority =>
      'Wyjście to 1, gdy co najmniej dwa z trzech wejść to 1.';

  @override
  String get g33HintRandom => 'Licz bramkę po bramce i zapisuj każdy przewód.';

  @override
  String get g34Objective =>
      'Bierz przedmioty ze stosów. O tym, co daje wzięcie ostatniego, decyduje wybrana reguła.';

  @override
  String get g34Rule1 =>
      'W swojej turze bierzesz dowolną liczbę przedmiotów z jednego stosu.';

  @override
  String get g34Rule2 => 'Trzeba wziąć co najmniej jeden.';

  @override
  String get g34Rule3 =>
      'Komputer gra w Nim bezbłędnie — nie przegapi wygranej.';

  @override
  String get g34Rule4 =>
      'W menu przełączysz „ostatni wygrywa” i „ostatni przegrywa”.';

  @override
  String get g34Tip1 =>
      'Pozycja jest dla ciebie przegrana, gdy XOR wszystkich stosów daje zero.';

  @override
  String get g34Tip2 =>
      'Staraj się podsuwać komputerowi zrównoważoną pozycję, zamiast brać zachłannie.';

  @override
  String g34TakeFrom(Object pile) {
    return 'Weź ze stosu $pile.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'Komputer wziął $count ze stosu $pile.';
  }

  @override
  String get g34TapPile => 'Dotknij stosu, by z niego wziąć.';

  @override
  String get g34ScoringRule => 'Reguła wygranej';

  @override
  String get g34Left => 'Zostało';

  @override
  String get g34WonBanner => 'Bezbłędny rywal pokonany';

  @override
  String get g34LostNormal => 'Komputer wziął ostatni przedmiot';

  @override
  String get g34LostMisere => 'Ostatni przedmiot został dla ciebie';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Stos $pile, $count przedmiotu',
      many: 'Stos $pile, $count przedmiotów',
      few: 'Stos $pile, $count przedmioty',
      one: 'Stos $pile, $count przedmiot',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return 'Weź $count';
  }

  @override
  String get g34RuleNormal => 'Ostatni wygrywa';

  @override
  String get g34RuleNormalDesc => 'Weź ostatni przedmiot, by wygrać.';

  @override
  String get g34RuleMisere => 'Ostatni przegrywa';

  @override
  String get g34RuleMisereDesc =>
      'Kto musi wziąć ostatni przedmiot, przegrywa.';

  @override
  String get g35Objective => 'Zamknij więcej kwadratów niż komputer.';

  @override
  String get g35Rule1 =>
      'Dotknij między kropkami, by narysować krawędź najbliższą palcowi.';

  @override
  String get g35Rule2 =>
      'Kto zamyka czwarty bok, zdobywa kwadrat — i gra jeszcze raz.';

  @override
  String get g35Rule3 =>
      'Gra kończy się, gdy wszystkie krawędzie są narysowane.';

  @override
  String get g35Rule4 => 'Wygrywa więcej kwadratów.';

  @override
  String get g35Tip1 =>
      'Nie rysuj trzeciego boku kwadratu: to oddaje go rywalowi.';

  @override
  String get g35Tip2 =>
      'Pod koniec otwarcie najkrótszego łańcucha oddaje najmniej kwadratów.';

  @override
  String get g35YourTurn => 'Twój ruch — dotknij między dwiema kropkami.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Remis: po $count kwadratu',
      many: 'Remis: po $count kwadratów',
      few: 'Remis: po $count kwadraty',
      one: 'Remis: po $count kwadracie',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'Krawędź pozioma od wiersza $row, kolumny $col';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'Krawędź pionowa od wiersza $row, kolumny $col';
  }

  @override
  String get g35Drawn => 'narysowana';

  @override
  String get g35Open => 'wolna';

  @override
  String get g36Objective =>
      'Ułóż swoje znaki w linii, zanim zrobi to komputer.';

  @override
  String get g36Rule1 => 'Grasz krzyżykiem i zawsze zaczynasz.';

  @override
  String get g36Rule2 => 'Dotknij pustego pola, by postawić znak.';

  @override
  String get g36Rule3 =>
      'Klasyk wymaga trzech w rzędzie; Gomoku — czterech na planszy 5×5.';

  @override
  String get g36Rule4 => 'Linia może biec poziomo, pionowo lub po skosie.';

  @override
  String get g36Tip1 =>
      'Komputer na 3×3 gra bezbłędnie — najwyżej wymusisz remis.';

  @override
  String get g36Tip2 => 'Na 3×3 najmocniejsze otwarcie to środek.';

  @override
  String get g36YourTurn => 'Twój ruch — grasz X.';

  @override
  String get g36Variant => 'Wariant';

  @override
  String get g36WinDrawLoss => 'W/R/P';

  @override
  String get g36DrawBanner => 'Nikt nie zdołał ułożyć linii';

  @override
  String get g36Won => 'Twoja linia była pierwsza';

  @override
  String get g36Lost => 'Komputer był pierwszy';

  @override
  String get g36Gomoku => 'Gomoku 5×5';

  @override
  String get g37Objective =>
      'Ułóż pięć swoich kamieni w linii, zanim zrobi to komputer.';

  @override
  String get g37Rule1 => 'Grasz czarnymi (●) i zawsze zaczynasz.';

  @override
  String get g37Rule2 => 'Dotknij przecięcia, by postawić kamień.';

  @override
  String get g37Rule3 => 'Piątka może biec poziomo, pionowo lub po skosie.';

  @override
  String get g37Rule4 => 'Kamieni nie można zbijać ani usuwać.';

  @override
  String get g37Tip1 =>
      'Otwarta trójka — trzy kamienie z wolnymi oboma końcami — zignorowana staje się czwórką nie do zatrzymania.';

  @override
  String get g37Tip2 =>
      'Pilnuj obu końców każdej linii; ciąg zablokowany z obu stron nigdy nie da piątki.';

  @override
  String get g37Tip3 =>
      'Cofnięcie zabiera twój ruch razem z odpowiedzią komputera.';

  @override
  String get g37Full => 'Plansza pełna — remis.';

  @override
  String get g37WinLoss => 'W/P';

  @override
  String get g37DrawBanner => 'Nikt nie ułożył piątki';

  @override
  String get g37Won => 'Pięć w rzędzie';

  @override
  String get g37Lost => 'Komputer ułożył piątkę pierwszy';

  @override
  String get g37BlackStone => 'czarny kamień';

  @override
  String get g37WhiteStone => 'biały kamień';

  @override
  String get g38Objective => 'Zakończ z większą liczbą pionków niż komputer.';

  @override
  String get g38Rule1 => 'Grasz czarnymi (●) i zawsze zaczynasz.';

  @override
  String get g38Rule2 =>
      'Ruch musi zamknąć linię pionków komputera między stawianym pionkiem a innym twoim.';

  @override
  String get g38Rule3 =>
      'Wszystkie zamknięte pionki zmieniają kolor na twój, we wszystkich kierunkach naraz.';

  @override
  String get g38Rule4 => 'Bez dozwolonego ruchu pasujesz i gra druga strona.';

  @override
  String get g38Rule5 => 'Gra kończy się, gdy nikt nie może się ruszyć.';

  @override
  String get g38Tip1 =>
      'Rogów nie da się odwrócić — to najmocniejsze pola na planszy.';

  @override
  String get g38Tip2 =>
      'Unikaj pól obok pustego rogu; zwykle oddają go rywalowi.';

  @override
  String get g38Tip3 =>
      'Duża przewaga na początku to pułapka. Mniej pionków w środku gry często daje więcej ruchów później.';

  @override
  String g38DrawEach(Object count) {
    return 'Remis — po $count.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'Wygrana $you–$cpu.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'Komputer wygrywa $cpu–$you.';
  }

  @override
  String get g38Passed => 'Komputer nie miał ruchu — znów twoja tura.';

  @override
  String get g38DrawBanner => 'Plansza podzielona po równo';

  @override
  String get g38Won => 'Więcej twoich pionków na koniec';

  @override
  String get g38Lost => 'Komputer ma na koniec więcej pionków';

  @override
  String get g38BlackDisc => 'czarny pionek';

  @override
  String get g38WhiteDisc => 'biały pionek';

  @override
  String get g38Playable => 'dostępne';

  @override
  String get g39Objective =>
      'Znajdź ruch, który wymusza mata. Białe zawsze zaczynają.';

  @override
  String get g39Rule1 => 'Dotknij swojej bierki, a potem pola docelowego.';

  @override
  String get g39Rule2 => 'Pola, na które może legalnie pójść, są zaznaczone.';

  @override
  String get g39Rule3 =>
      'Mat w 1 to jeden ruch; mat w 2 wymaga drugiego po odpowiedzi czarnych.';

  @override
  String get g39Rule4 =>
      'Liczy się każdy ruch, który naprawdę daje mata, nie tylko jeden zapisany.';

  @override
  String get g39Tip1 =>
      'Najpierw szukaj szachów, a potem sprawdź, na który król nie odpowie.';

  @override
  String get g39Tip2 =>
      'Króla bez pól ucieczki często matuje bierka, bo własne figury go blokują.';

  @override
  String get g39Tip3 =>
      '„Pokaż rozwiązanie” rozegra je za ciebie, jeśli wolisz je zobaczyć.';

  @override
  String get g39Solved => 'Szach-mat — brawo.';

  @override
  String get g39FinishIt => 'Teraz dokończ.';

  @override
  String g39Replied(Object move) {
    return 'Czarne odpowiedziały $move. Teraz dokończ.';
  }

  @override
  String get g39Wrong => 'To nie to — spróbuj jeszcze raz.';

  @override
  String get g39Puzzles => 'Zadania';

  @override
  String g39AllOption(Object count) {
    return 'Wszystkie zadania ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'Mat w jednym ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'Mat w dwóch — trudniej ($count)';
  }

  @override
  String get g39Reveal => 'Pokaż rozwiązanie';

  @override
  String get g39MateIn1 => 'Mat w 1 ruchu';

  @override
  String get g39MateIn2 => 'Mat w 2 ruchach';

  @override
  String get commonPuzzlePrevious => 'Poprzednia łamigłówka';

  @override
  String get commonPuzzleNext => 'Następna łamigłówka';

  @override
  String g39Title1(Object piece) {
    return 'Mat w 1 — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return 'Mat w 2 — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'Kluczowa bierka: $piece na $square. Jeden z jej ruchów od razu kończy grę.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'Kluczowa bierka: $piece na $square. Zacznij nią — każda odpowiedź czarnych prowadzi do mata.';
  }

  @override
  String get g39King => 'Król';

  @override
  String get g39Queen => 'Hetman';

  @override
  String get g39Rook => 'Wieża';

  @override
  String get g39Bishop => 'Goniec';

  @override
  String get g39Knight => 'Skoczek';

  @override
  String get g39Pawn => 'Pion';

  @override
  String get g39WhiteKing => 'biały król';

  @override
  String get g39WhiteQueen => 'biały hetman';

  @override
  String get g39WhiteRook => 'biała wieża';

  @override
  String get g39WhiteBishop => 'biały goniec';

  @override
  String get g39WhiteKnight => 'biały skoczek';

  @override
  String get g39WhitePawn => 'biały pion';

  @override
  String get g39BlackKing => 'czarny król';

  @override
  String get g39BlackQueen => 'czarny hetman';

  @override
  String get g39BlackRook => 'czarna wieża';

  @override
  String get g39BlackBishop => 'czarny goniec';

  @override
  String get g39BlackKnight => 'czarny skoczek';

  @override
  String get g39BlackPawn => 'czarny pion';

  @override
  String get g40Objective =>
      'Zbij wszystkie pionki komputera albo zostaw go bez ruchu.';

  @override
  String get g40Rule1 => 'Grasz czerwonymi i zaczynasz, idąc w górę planszy.';

  @override
  String get g40Rule2 =>
      'Pionki ruszają się o jedno pole po skosie na ciemne pole.';

  @override
  String get g40Rule3 => 'Przeskocz sąsiedni pionek wroga, by go zbić.';

  @override
  String get g40Rule4 => 'Bicie jest obowiązkowe — jeśli można bić, trzeba.';

  @override
  String get g40Rule5 =>
      'Bicie, które da się kontynuować, trzeba dokończyć w tej samej turze.';

  @override
  String get g40Rule6 =>
      'Dojście do ostatniego rzędu daje damkę, a damka chodzi w obie strony.';

  @override
  String get g40Tip1 =>
      'Bicie jest przymusowe, więc podstawiając pionka, możesz zwabić komputer, gdzie nie chciał.';

  @override
  String get g40Tip2 =>
      'Trzymanie ostatniego rzędu nie pozwala komputerowi zrobić damki.';

  @override
  String get g40Tip3 =>
      'Po 80 turach bez bicia i ruchu zwykłego pionka jest remis.';

  @override
  String get g40DrawStatus => 'Remis — od dawna brak postępu.';

  @override
  String get g40KeepJumping => 'Bij dalej — musisz.';

  @override
  String get g40MustCapture => 'Musisz bić.';

  @override
  String get g40YourTurn => 'Twój ruch — grasz czerwonymi.';

  @override
  String get g40DrawBanner => 'Nikt nie zdołał zrobić postępu';

  @override
  String get g40Won => 'Plansza oczyszczona';

  @override
  String get g40Lost => 'Komputer oczyścił planszę';

  @override
  String get g40RedPiece => 'czerwony pionek';

  @override
  String get g40RedKing => 'czerwona damka';

  @override
  String get g40BlackPiece => 'czarny pionek';

  @override
  String get g40BlackKing => 'czarna damka';

  @override
  String get g40Movable => 'może się ruszyć';

  @override
  String commonColumn(Object column) {
    return 'Kolumna $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'Kolumna $column, karta $position';
  }

  @override
  String get commonFaceDown => 'zakryta';

  @override
  String commonFoundation(Object suit) {
    return 'Stos końcowy: $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$rank $suit';
  }

  @override
  String get commonRankAce => 'As';

  @override
  String get commonRankJack => 'Walet';

  @override
  String get commonRankQueen => 'Dama';

  @override
  String get commonRankKing => 'Król';

  @override
  String get commonSuitSpades => 'pik';

  @override
  String get commonSuitHearts => 'kier';

  @override
  String get commonSuitDiamonds => 'karo';

  @override
  String get commonSuitClubs => 'trefl';

  @override
  String get commonHome => 'Odłożone';

  @override
  String get commonNewDeal => 'Nowe rozdanie';

  @override
  String get commonAllFoundations => 'Wszystkie cztery stosy końcowe gotowe.';

  @override
  String get commonTapDestination => 'Dotknij miejsca, gdzie ma trafić karta.';

  @override
  String get commonHint => 'Podpowiedź';

  @override
  String get commonOpponent => 'Rywal';

  @override
  String commonPlayingLevel(Object level) {
    return 'Poziom gry: $level';
  }

  @override
  String get commonNotRecordedHint => 'Bez zapisu — użyto podpowiedzi';

  @override
  String get commonLeft => 'Zostało';

  @override
  String get commonGiven => 'podane';

  @override
  String get commonPlayable => 'dostępne';

  @override
  String get g41Objective =>
      'Usuń wszystkie 144 kamienie, biorąc pasujące pary.';

  @override
  String get g41Rule1 =>
      'Kamień jest wolny, gdy nic na nim nie leży i ma wolny lewy lub prawy bok.';

  @override
  String get g41Rule2 =>
      'Dotknij dwóch wolnych jednakowych kamieni, by je zdjąć.';

  @override
  String get g41Rule3 =>
      'Każdy kwiat pasuje do kwiatu, a każda pora roku do pory roku.';

  @override
  String get g41Rule4 =>
      '„Tasuj” rozkłada od nowa kamienie, które zostały, gdy brak ruchów.';

  @override
  String get g41Tip1 =>
      'Każde rozdanie da się wyczyścić, ale nie każdy ruch prowadzi do wygranej.';

  @override
  String get g41Tip2 =>
      'Bierz najpierw z góry i z końców — odblokowują najwięcej.';

  @override
  String get g41Tip3 =>
      'Cofnij, gdy utkniesz; podpowiedź pokazuje parę, która wciąż prowadzi do końca.';

  @override
  String get g41Cleared => 'Plansza czysta.';

  @override
  String get g41NoMovesUndo => 'Brak ruchów — cofnij lub potasuj.';

  @override
  String get g41NoMovesShuffle => 'Brak ruchów — potasuj, by grać dalej.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zostało $count kamienia.',
      many: 'Zostało $count kamieni.',
      few: 'Zostały $count kamienie.',
      one: 'Został $count kamień.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'Tasuj';

  @override
  String get g41Shuffles => 'Tasowania';

  @override
  String get g41NoShuffle => 'Wyczyszczone bez tasowania';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wyczyszczone z $count tasowania',
      many: 'Wyczyszczone z $count tasowaniami',
      few: 'Wyczyszczone z $count tasowaniami',
      one: 'Wyczyszczone z $count tasowaniem',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'Kamień $slot';
  }

  @override
  String get g41Free => 'wolny';

  @override
  String get g41Blocked => 'zablokowany';

  @override
  String get g41Hinted => 'sugerowany';

  @override
  String g41Circles(Object number) {
    return 'Kółka $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'Bambus $number';
  }

  @override
  String g41Characters(Object number) {
    return 'Znaki $number';
  }

  @override
  String get g41WindEast => 'Wschodni wiatr';

  @override
  String get g41WindSouth => 'Południowy wiatr';

  @override
  String get g41WindWest => 'Zachodni wiatr';

  @override
  String get g41WindNorth => 'Północny wiatr';

  @override
  String get g41DragonRed => 'Czerwony smok';

  @override
  String get g41DragonGreen => 'Zielony smok';

  @override
  String get g41DragonWhite => 'Biały smok';

  @override
  String g41Flower(Object number) {
    return 'Kwiat $number';
  }

  @override
  String g41Season(Object number) {
    return 'Pora roku $number';
  }

  @override
  String get g42Objective =>
      'Zbuduj wszystkie cztery stosy końcowe od asa do króla.';

  @override
  String get g42Rule1 =>
      'Dotknij karty, by ją wziąć, a potem miejsca docelowego. Cofnięcie też liczy się jako ruch.';

  @override
  String get g42Rule2 =>
      'W kolumnach układaj karty malejąco, na przemian kolorami.';

  @override
  String get g42Rule3 => 'Pustą kolumnę może zająć tylko król.';

  @override
  String get g42Rule4 =>
      'Ciąg kart przenosi się razem tylko, gdy jest już ułożony.';

  @override
  String get g42Rule5 =>
      'Dotknij talii, by odkryć kartę — lub trzy, z których zagrać można tylko górną, gdy w menu wybierzesz dobieranie po trzy. Po wyczerpaniu talia wraca.';

  @override
  String get g42Tip1 =>
      'Odkrywaj zakryte karty wcześnie — zasypana kolumna to balast.';

  @override
  String get g42Tip2 =>
      'Zbyt wczesne odłożenie karty może uwięzić tę, która jej potrzebowała. Zawsze możesz ją zdjąć z powrotem.';

  @override
  String get g42Tip3 =>
      'Gdy wszystkie karty są odkryte, możesz użyć „Dokończ”.';

  @override
  String get g42EveryCardUp => 'Wszystkie karty odkryte — dokończ.';

  @override
  String g42HomeCount(Object count) {
    return 'Odłożone: $count z 52.';
  }

  @override
  String get g42Draw => 'Dobierz';

  @override
  String get g42DrawOne => 'Dobieraj po jednej';

  @override
  String get g42DrawThree => 'Po trzy — trudniej';

  @override
  String get g42Finish => 'Dokończ';

  @override
  String get g42StockRecycle => 'Pusta talia, dotknij, by przełożyć';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Talia, $count karty',
      many: 'Talia, $count kart',
      few: 'Talia, $count karty',
      one: 'Talia, $count karta',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'Odkryte';

  @override
  String get g43Objective =>
      'Zbuduj wszystkie cztery stosy końcowe od asa do króla.';

  @override
  String get g43Rule1 =>
      'Od początku wszystkie karty są odkryte — nic nie jest schowane.';

  @override
  String get g43Rule2 => 'Cofnięcie też liczy się jako ruch.';

  @override
  String get g43Rule3 =>
      'W kolumnach układaj karty malejąco, na przemian kolorami.';

  @override
  String get g43Rule4 => 'Pustą kolumnę może zająć dowolna karta.';

  @override
  String get g43Rule5 => 'Wolne pole mieści jedną kartę.';

  @override
  String get g43Rule6 =>
      'Ciąg przenosi się tylko, gdy wolne pola pozwoliłyby to zrobić po jednej karcie.';

  @override
  String get g43Tip1 =>
      'Limit to (wolne pola + 1) × 2 za każdą pustą kolumnę, więc to wolne pola pozwalają cokolwiek przenosić.';

  @override
  String get g43Tip2 =>
      'Opróżnienie kolumny daje więcej, niż się zdaje — podwaja to, co przeniesiesz.';

  @override
  String get g43Tip3 =>
      'Prawie każde rozdanie da się wygrać, więc ślepy zaułek to zwykle zły ruch, a nie pech.';

  @override
  String get g43NoMoves => 'Brak ruchów — rozdaj ponownie.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Trzymasz $count karty — dotknij celu.',
      many: 'Trzymasz $count kart — dotknij celu.',
      few: 'Trzymasz $count karty — dotknij celu.',
      one: 'Trzymasz $count kartę — dotknij celu.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Naraz można przenieść $count karty.',
      many: 'Naraz można przenieść $count kart.',
      few: 'Naraz można przenieść $count karty.',
      one: 'Naraz można przenieść $count kartę.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'Wolne pole $number';
  }

  @override
  String get g44Objective =>
      'Zbuduj osiem ciągów od króla do asa. Każdy ukończony schodzi z planszy.';

  @override
  String get g44Rule1 =>
      'Kładź kartę na kartę wyższą dokładnie o jeden — 7 na 8.';

  @override
  String get g44Rule2 =>
      'Malejący ciąg przenosi się w całości, jeśli nic na nim nie leży.';

  @override
  String get g44Rule3 => 'Pustą kolumnę może zająć dowolna karta.';

  @override
  String get g44Rule4 =>
      'Rozdanie dokłada po karcie do każdej kolumny, ale tylko gdy żadna nie jest pusta.';

  @override
  String get g44Rule5 => 'Odsłonięta zakryta karta odwraca się.';

  @override
  String get g44Tip1 =>
      'Opróżniaj kolumnę, gdy możesz — tylko tam pójdzie król.';

  @override
  String get g44Tip2 =>
      'Przed rozdaniem sprawdź, czy każda kolumna przyjmie nową kartę; z nieudanego rozdania trudno się podnieść.';

  @override
  String get g44Tip3 =>
      'Cofać można bez limitu do ostatniego rozdania, więc próbowanie nic nie kosztuje.';

  @override
  String get g44AllRuns => 'Wszystkie osiem ciągów gotowe.';

  @override
  String get g44HoldingOne => 'Trzymasz kartę — dotknij, gdzie ma iść.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Trzymasz $count karty — dotknij, gdzie mają iść.',
      many: 'Trzymasz $count kart — dotknij, gdzie mają iść.',
      few: 'Trzymasz $count karty — dotknij, gdzie mają iść.',
      one: 'Trzymasz $count kartę — dotknij, gdzie ma iść.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'Brak ruchów i nie ma czego cofnąć.';

  @override
  String get g44FillEmpty => 'Przed rozdaniem wypełnij pustą kolumnę.';

  @override
  String get g44NoMoves => 'Brak ruchów — cofnij lub rozdaj ponownie.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zostało $count rozdania',
      many: 'Zostało $count rozdań',
      few: 'Zostały $count rozdania',
      one: 'Zostało $count rozdanie',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zakrytej karty.',
      many: '$count zakrytych kart.',
      few: '$count zakryte karty.',
      one: '$count zakryta karta.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'Ciągi';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return 'Ukończone ciągi: $done z $total';
  }

  @override
  String g44Deal(Object count) {
    return 'Rozdaj ($count)';
  }

  @override
  String get g44CanDrop => 'można tu położyć';

  @override
  String get g45Objective =>
      'Skończ z większą liczbą kamyków w magazynie niż rywal.';

  @override
  String get g45Rule1 =>
      'Dotknij jednego z sześciu swoich dołków, by wziąć z niego kamyki.';

  @override
  String get g45Rule2 =>
      'Kamyki trafiają po jednym do dołków przeciwnie do zegara, także do twojego magazynu, ale nigdy do magazynu rywala.';

  @override
  String get g45Rule3 =>
      'Jeśli ostatni kamyk wpadnie do twojego magazynu, grasz jeszcze raz.';

  @override
  String get g45Rule4 =>
      'Jeśli trafi do pustego dołka po twojej stronie, zbijasz go razem z całą zawartością dołka naprzeciwko.';

  @override
  String get g45Rule5 =>
      'Gdy jednej stronie zabraknie kamyków, druga zabiera resztę.';

  @override
  String get g45Tip1 =>
      'Dodatkowe tury się łączą — szukaj dołka, z którego trafisz dokładnie do magazynu, i powtórz.';

  @override
  String get g45Tip2 =>
      'Pusty dołek po twojej stronie to pułapka czekająca na bicie.';

  @override
  String get g45Tip3 =>
      'Patrz, co twój ruch zostawia naprzeciw pustych dołków rywala.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'Wygrana $you–$opponent.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'Rywal wygrywa $opponent–$you.';
  }

  @override
  String g45Draw(Object count) {
    return 'Remis, po $count.';
  }

  @override
  String get g45Thinking => 'Rywal myśli…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbite $count kamyka.',
      many: 'Zbitych $count kamyków.',
      few: 'Zbite $count kamyki.',
      one: 'Zbity $count kamyk.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'Dodatkowa tura — graj dalej.';

  @override
  String get g45OpponentFreeTurn => 'Rywal zdobył dodatkową turę.';

  @override
  String get g45YourTurn => 'Twój ruch — dotknij swojego dołka.';

  @override
  String g45OpponentPit(Object number) {
    return 'Dołek rywala $number';
  }

  @override
  String g45YourPit(Object number) {
    return 'Twój dołek $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, $count kamyka',
      many: '$place, $count kamyków',
      few: '$place, $count kamyki',
      one: '$place, $count kamyk',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'Twój magazyn';

  @override
  String get g45OpponentStore => 'Magazyn rywala';

  @override
  String get g46Objective => 'Przenieś cały stos na inny pręt.';

  @override
  String get g46Rule1 =>
      'Dotknij pręta, by podnieść górny krążek, a potem miejsca docelowego.';

  @override
  String get g46Rule2 => 'Naraz przenosi się tylko jeden krążek.';

  @override
  String get g46Rule3 => 'Krążek nie może leżeć na mniejszym.';

  @override
  String get g46Rule4 =>
      'Liczy się ukończenie na dowolnym z dwóch pozostałych prętów.';

  @override
  String get g46Tip1 =>
      'N krążków wymaga w najlepszym razie 2^N − 1 ruchów: 7 dla trzech, 63 dla sześciu.';

  @override
  String get g46Tip2 =>
      'Aby przenieść N krążków, trzeba najpierw usunąć N−1 z drogi — i to cała łamigłówka w jednym zdaniu.';

  @override
  String get g46Tip3 => 'Cofanie jest darmowe — zdejmuje też ruch z licznika.';

  @override
  String g46SolvedPerfect(Object count) {
    return 'Rozwiązane w $count — to minimum.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return 'Liczba ruchów: $moves, o $wasted za dużo.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'Spróbuj krążek $disc: $from → $to.';
  }

  @override
  String get g46TapPeg => 'Dotknij pręta, by go położyć.';

  @override
  String g46MovesLeft(Object count) {
    return 'Stąd w najlepszym razie: $count.';
  }

  @override
  String get g46BestPossible => 'Minimum';

  @override
  String g46PerfectBanner(Object count) {
    return 'Idealnie — ruchy: $count';
  }

  @override
  String g46FewestFor(Object count) {
    return 'Minimum dla krążków: $count';
  }

  @override
  String g46FewestIs(Object count) {
    return '$count to minimum';
  }

  @override
  String get g46Discs => 'Krążki';

  @override
  String g46Peg(Object name) {
    return 'Pręt $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'krążki $list';
  }

  @override
  String get g46HintTarget => 'cel podpowiedzi';

  @override
  String get g47Objective =>
      'Idź z lewego górnego rogu do gwiazdki w prawym dolnym.';

  @override
  String get g47Rule1 =>
      'Przesuń palcem po labiryncie lub użyj strzałek, by przejść o jedno pole.';

  @override
  String get g47Rule2 =>
      'Ściany blokują drogę — przejdziesz tylko przez otwór.';

  @override
  String get g47Rule3 =>
      'Między dowolnymi dwoma polami jest dokładnie jedna droga.';

  @override
  String get g47Rule4 =>
      'Kroki wstecz też się liczą, więc zły skręt kosztuje podwójnie.';

  @override
  String get g47Tip1 =>
      'Podpowiedź pokazuje następny krok najkrótszej drogi od miejsca, w którym jesteś, nie od startu.';

  @override
  String get g47Tip2 => 'Gra z podpowiedzią nie jest zapisywana jako rekord.';

  @override
  String get g47Tip3 =>
      'Idąc wzdłuż jednej ściany, zawsze wyjdziesz z idealnego labiryntu, choć rzadko najkrótszą drogą.';

  @override
  String g47SolvedPerfect(Object count) {
    return 'Rozwiązane w $count krokach — to minimum.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return 'Liczba kroków: $steps — możliwe było $optimal.';
  }

  @override
  String get g47RouteShown => 'Droga jest pokazana.';

  @override
  String get g47KeepGoing => 'Idź dalej.';

  @override
  String g47TryMoving(Object direction) {
    return 'Spróbuj w $direction.';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'Stąd w najlepszym razie kroków: $count.';
  }

  @override
  String get g47BackToStart => 'Wróć na start';

  @override
  String get g47Steps => 'Kroki';

  @override
  String get g47Shortest => 'Minimum';

  @override
  String g47PerfectBanner(Object count) {
    return 'Idealna droga — kroki: $count';
  }

  @override
  String g47SolvedBanner(Object count) {
    return 'Rozwiązane, kroki: $count';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'Najkrótsza droga, kroki: $count';
  }

  @override
  String get g47NewMaze => 'Nowy labirynt';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'Labirynt $size na $size. Jesteś w wierszu $row, kolumnie $col. Kroki do celu: $steps.';
  }

  @override
  String get g47Solve => 'Rozwiąż';

  @override
  String g47Move(Object direction) {
    return 'Idź w $direction';
  }

  @override
  String get g47Blocked => 'ściana';

  @override
  String get g48Objective =>
      'Obserwuj dwa algorytmy szukające najkrótszej drogi w tej samej siatce i zobacz, jak różnie działają.';

  @override
  String get g48Rule1 =>
      'Przeciągaj po siatce, by rysować ściany, lub dotknij ściany, by ją usunąć.';

  @override
  String get g48Rule2 => 'Zielony róg to start, a czerwony to cel.';

  @override
  String get g48Rule3 =>
      'Przeszukiwanie wszerz rozchodzi się równo we wszystkich kierunkach.';

  @override
  String get g48Rule4 =>
      'A* kieruje się odległością do celu, więc celuje prosto w niego.';

  @override
  String get g48Rule5 =>
      'Oba zawsze dają najkrótszą drogę — różnią się tym, ile pracy to wymaga.';

  @override
  String get g48Tip1 =>
      'Uruchom oba na jednej siatce: A* zwykle sprawdza niewiele ponad połowę pól.';

  @override
  String get g48Tip2 =>
      'Zamknij korytarz ścianą, a A* traci przewagę — zgadywanie pomaga, gdy prosty kierunek jest mniej więcej słuszny.';

  @override
  String get g48Tip3 =>
      'Losowe siatki zawsze mają przejście, więc szukanie zawodzi tylko, gdy sam je zamkniesz.';

  @override
  String get g48Searching => 'Szukanie…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'Narysuj ściany i uruchom $algorithm.';
  }

  @override
  String get g48NoRouteRemove => 'Brak drogi — usuń ścianę lub wylosuj.';

  @override
  String get g48NoRoute => 'Brak drogi do celu.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm sprawdził o $count mniej pól niż $other.';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm sprawdził o $count więcej pól niż $other.';
  }

  @override
  String get g48Same => 'Oba sprawdziły tyle samo pól.';

  @override
  String g48Found(Object steps, Object cells) {
    return 'Liczba kroków drogi: $steps, sprawdzone pola: $cells.';
  }

  @override
  String get g48LookedAt => 'Sprawdzone';

  @override
  String get g48Route => 'Droga';

  @override
  String get g48BestAStar => 'Rekord A*';

  @override
  String g48Run(Object algorithm) {
    return 'Uruchom $algorithm';
  }

  @override
  String get g48Random => 'Losuj';

  @override
  String get g48Clear => 'Wyczyść';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm: sprawdzone pola $cells, droga: kroki $steps';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: pola $cells · kroki $steps';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'Siatka, ściany: $walls. Przeszukane pola: $cells.';
  }

  @override
  String get g48NoRouteShown => 'Żadna droga nie jest pokazana.';

  @override
  String g48RouteOf(Object steps) {
    return 'Droga, kroki: $steps.';
  }

  @override
  String get g48BfsDesc => 'Bada równo we wszystkich kierunkach.';

  @override
  String get g48AStarDesc => 'Celuje w metę, licząc odległość Manhattan.';

  @override
  String get g49Objective =>
      'Połącz wyspy mostami, tak by każda miała dokładnie swoją liczbę, a wszystkie tworzyły jedną grupę.';

  @override
  String get g49Rule1 =>
      'Dotknij jednej wyspy, potem drugiej, by zbudować między nimi most.';

  @override
  String get g49Rule2 =>
      'Ta sama para drugi raz daje most podwójny, a kolejny raz go usuwa.';

  @override
  String get g49Rule3 =>
      'Mosty biegną prosto w poziomie lub pionie — nigdy po skosie.';

  @override
  String get g49Rule4 =>
      'Mosty nie mogą się krzyżować ani przechodzić nad wyspą.';

  @override
  String get g49Rule5 =>
      'Wyspa jest gotowa, gdy liczba mostów równa się jej liczbie.';

  @override
  String get g49Tip1 =>
      'Wyspa z 8 musi mieć po dwa mosty w czterech kierunkach, więc je zawsze można rysować od razu.';

  @override
  String get g49Tip2 =>
      'Dwóch jedynek obok siebie nie wolno łączyć — para odcięłaby się od reszty.';

  @override
  String get g49Tip3 =>
      'Same liczby nie wystarczą: wszystkie wyspy muszą tworzyć jedną grupę.';

  @override
  String get g49Building => 'Tworzenie łamigłówki…';

  @override
  String get g49Connected => 'Wszystkie wyspy połączone.';

  @override
  String g49NeedsMore(Object count) {
    return 'Dotknij innej wyspy — tej brakuje mostów: $count.';
  }

  @override
  String get g49IslandDone =>
      'Ta wyspa jest gotowa. Dotknij innej, by łączyć gdzie indziej.';

  @override
  String get g49NotConnected =>
      'Liczby się zgadzają, ale nie wszystkie wyspy są połączone.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wyspy brakuje mostów.',
      many: '$count wyspom brakuje mostów.',
      few: '$count wyspom brakuje mostów.',
      one: '$count wyspie brakuje mostów.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'Usuń mosty';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'Wyspa w wierszu $row, kolumnie $col, potrzebuje $needed, ma $built';
  }

  @override
  String get g49Done => 'gotowa';

  @override
  String get g50Objective =>
      'Wpisz w każde puste pole 0 lub 1, nie łamiąc reguł.';

  @override
  String get g50Rule1 => 'Dotykaj pola: puste, 0, 1, znów puste.';

  @override
  String get g50Rule2 =>
      'Trzy takie same cyfry nie mogą stać obok siebie, w poziomie ani w pionie.';

  @override
  String get g50Rule3 => 'W każdym wierszu i kolumnie jest tyle samo 0 co 1.';

  @override
  String get g50Rule4 =>
      'Nie ma dwóch identycznych wierszy ani dwóch identycznych kolumn.';

  @override
  String get g50Rule5 => 'Podane cyfry są zacienione i nie można ich zmienić.';

  @override
  String get g50Tip1 =>
      'Para 0 0 wymusza 1 po obu stronach — tego szukaj najpierw.';

  @override
  String get g50Tip2 =>
      'Luka między jednakowymi cyframi, 1 _ 1, musi dostać drugą cyfrę.';

  @override
  String get g50Tip3 => 'Gdy wiersz ma już wszystkie jedynki, reszta to 0.';

  @override
  String get g50AllRules => 'Wszystkie reguły spełnione.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pola łamie regułę.',
      many: '$count pól łamie regułę.',
      few: '$count pola łamią regułę.',
      one: '$count pole łamie regułę.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'Siatka jest pełna, ale coś się nie zgadza.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Do wypełnienia zostało $count pola.',
      many: 'Do wypełnienia zostało $count pól.',
      few: 'Do wypełnienia zostały $count pola.',
      one: 'Do wypełnienia zostało $count pole.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'Ukryj błędy';

  @override
  String get commonShowMistakes => 'Pokaż błędy';

  @override
  String get commonClearEntries => 'Usuń moje wpisy';

  @override
  String get commonRevealCell => 'Odkryj pole';

  @override
  String get commonBreaksRule => 'łamie regułę';

  @override
  String get g51Objective =>
      'Ustal, w którym domu jest każda wartość każdej kategorii — i odpowiedz na pytanie.';

  @override
  String get g51Rule1 => 'Domy stoją w rzędzie, numerowane od 1 od lewej.';

  @override
  String get g51Rule2 =>
      'Klasyk to słynna zagadka z pięcioma domami. Łatwy, Średni i Trudny za każdym razem dają nową zagadkę z 3, 4 lub 5 domami.';

  @override
  String get g51Rule3 =>
      'Każda wartość występuje w dokładnie jednym domu, więc w wierszu siatki nic się nie powtarza.';

  @override
  String get g51Rule4 =>
      'Dotykaj pola, by przełączać wartości z danej kategorii.';

  @override
  String get g51Rule5 =>
      'Wskazówki wystarczają, by wyznaczyć tylko jedno ułożenie.';

  @override
  String get g51Tip1 =>
      '„Norweg mieszka w pierwszym domu” i „w środkowym domu pije się mleko” od razu ustalają pole — zacznij od nich.';

  @override
  String get g51Tip2 =>
      '„Obok” to dowolna strona; „bezpośrednio po lewej” — nie.';

  @override
  String get g51Tip3 =>
      'Lista wskazówek jest zawsze pod ręką i wyróżnia te, którym siatka przeczy.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sprzecznych jest $count wskazówki.',
      many: 'Sprzecznych jest $count wskazówek.',
      few: 'Sprzeczne są $count wskazówki.',
      one: 'Sprzeczna jest $count wskazówka.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice =>
      'Jakaś wartość jest użyta dwa razy w tym samym wierszu.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Do ustalenia zostało $count pola.',
      many: 'Do ustalenia zostało $count pól.',
      few: 'Do ustalenia zostały $count pola.',
      one: 'Do ustalenia zostało $count pole.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'Zagadka';

  @override
  String get g51ClassicOption => 'Klasyk (5 domów)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level (domy: $houses, za każdym razem nowa)';
  }

  @override
  String get g51ClearGrid => 'Wyczyść siatkę';

  @override
  String get g51StopChecking => 'Zakończ sprawdzanie';

  @override
  String get g51CheckWork => 'Sprawdź moje wpisy';

  @override
  String get g51StartOver => 'Od nowa';

  @override
  String get g51NewRiddle => 'Nowa zagadka';

  @override
  String get g51ClassicLine => 'Klasyczna zagadka · domy: 5';

  @override
  String g51SizeLine(Object level, Object houses) {
    return 'Zagadka: $level · domy: $houses';
  }

  @override
  String get g51Grid => 'Siatka';

  @override
  String get g51Clues => 'Wskazówki';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'Wskazówka $number. $clue';
  }

  @override
  String get g51Contradicts => 'Twoja siatka temu przeczy.';

  @override
  String g51House(Object number) {
    return 'Dom $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, dom $house';
  }

  @override
  String get g51UsedTwice => 'użyte dwa razy';

  @override
  String get g51Wrong => 'błąd';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return 'W domu $house mieszka $who.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$a to $b.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return 'Dom, w którym mieszka $a, stoi tuż po lewej od domu, w którym mieszka $b.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return '$a i $b mieszkają obok siebie.';
  }

  @override
  String g51Question(Object who) {
    return 'Kim jest $who?';
  }

  @override
  String get g51ClassicQuestion => 'Kto ma rybkę?';

  @override
  String get g51Classic1 => 'Anglik mieszka w czerwonym domu.';

  @override
  String get g51Classic2 => 'Szwed hoduje psy.';

  @override
  String get g51Classic3 => 'Duńczyk pije herbatę.';

  @override
  String get g51Classic4 => 'Zielony dom stoi tuż po lewej od białego.';

  @override
  String get g51Classic5 => 'Właściciel zielonego domu pije kawę.';

  @override
  String get g51Classic6 => 'Osoba paląca Marlboro hoduje ptaki.';

  @override
  String get g51Classic7 => 'Właściciel żółtego domu pali Dunhille.';

  @override
  String get g51Classic8 => 'Mieszkaniec środkowego domu pije mleko.';

  @override
  String get g51Classic9 => 'Norweg mieszka w pierwszym domu.';

  @override
  String get g51Classic10 => 'Palacz Blendów mieszka obok właściciela kota.';

  @override
  String get g51Classic11 => 'Hodowca koni mieszka obok palacza Dunhilli.';

  @override
  String get g51Classic12 => 'Palacz BlueMaster pije piwo.';

  @override
  String get g51Classic13 => 'Niemiec pali Prince’y.';

  @override
  String get g51Classic14 => 'Norweg mieszka obok niebieskiego domu.';

  @override
  String get g51Classic15 => 'Sąsiad palacza Blendów pije wodę.';

  @override
  String get g51CatNationality => 'Narodowość';

  @override
  String get g51CatColour => 'Kolor';

  @override
  String get g51CatPet => 'Zwierzę';

  @override
  String get g51CatDrink => 'Napój';

  @override
  String get g51CatHobby => 'Hobby';

  @override
  String get g51CatSmoke => 'Tytoń';

  @override
  String get g51VBrit => 'Anglik';

  @override
  String get g51VSwede => 'Szwed';

  @override
  String get g51VDane => 'Duńczyk';

  @override
  String get g51VNorwegian => 'Norweg';

  @override
  String get g51VGerman => 'Niemiec';

  @override
  String get g51VItalian => 'Włoch';

  @override
  String get g51VRed => 'Czerwony';

  @override
  String get g51VGreen => 'Zielony';

  @override
  String get g51VWhite => 'Biały';

  @override
  String get g51VYellow => 'Żółty';

  @override
  String get g51VBlue => 'Niebieski';

  @override
  String get g51VOrange => 'Oranżowy';

  @override
  String get g51VDog => 'Pies';

  @override
  String get g51VCat => 'Kot';

  @override
  String get g51VBird => 'Ptak';

  @override
  String get g51VHorse => 'Koń';

  @override
  String get g51VFish => 'Rybka';

  @override
  String get g51VRabbit => 'Królik';

  @override
  String get g51VTea => 'Herbata';

  @override
  String get g51VCoffee => 'Kawa';

  @override
  String get g51VMilk => 'Mleko';

  @override
  String get g51VJuice => 'Sok';

  @override
  String get g51VWater => 'Woda';

  @override
  String get g51VCocoa => 'Kakao';

  @override
  String get g51VBeer => 'Piwo';

  @override
  String get g51VChess => 'Szachy';

  @override
  String get g51VPainting => 'Malarstwo';

  @override
  String get g51VGardening => 'Ogrodnictwo';

  @override
  String get g51VCycling => 'Rower';

  @override
  String get g51VMusic => 'Muzyka';

  @override
  String get g51VReading => 'Czytanie';

  @override
  String get g51PBrit => 'Anglik';

  @override
  String get g51PSwede => 'Szwed';

  @override
  String get g51PDane => 'Duńczyk';

  @override
  String get g51PNorwegian => 'Norweg';

  @override
  String get g51PGerman => 'Niemiec';

  @override
  String get g51PItalian => 'Włoch';

  @override
  String get g51PRed => 'mieszkaniec czerwonego domu';

  @override
  String get g51PGreen => 'mieszkaniec zielonego domu';

  @override
  String get g51PWhite => 'mieszkaniec białego domu';

  @override
  String get g51PYellow => 'mieszkaniec żółtego domu';

  @override
  String get g51PBlue => 'mieszkaniec niebieskiego domu';

  @override
  String get g51POrange => 'mieszkaniec oranżowego domu';

  @override
  String get g51PDog => 'właściciel psa';

  @override
  String get g51PCat => 'właściciel kota';

  @override
  String get g51PBird => 'właściciel ptaka';

  @override
  String get g51PHorse => 'właściciel konia';

  @override
  String get g51PFish => 'właściciel rybki';

  @override
  String get g51PRabbit => 'właściciel królika';

  @override
  String get g51PTea => 'amator herbaty';

  @override
  String get g51PCoffee => 'amator kawy';

  @override
  String get g51PMilk => 'amator mleka';

  @override
  String get g51PJuice => 'amator soku';

  @override
  String get g51PWater => 'amator wody';

  @override
  String get g51PCocoa => 'amator kakao';

  @override
  String get g51PChess => 'szachista';

  @override
  String get g51PPainting => 'malarz';

  @override
  String get g51PGardening => 'ogrodnik';

  @override
  String get g51PCycling => 'rowerzysta';

  @override
  String get g51PMusic => 'muzyk';

  @override
  String get g51PReading => 'czytelnik';

  @override
  String get commonClearCell => 'Wyczyść pole';

  @override
  String get commonPickCellFirst => 'najpierw wybierz pole';

  @override
  String get commonRepeated => 'powtórka';

  @override
  String commonNumberButton(Object number) {
    return 'Liczba $number';
  }

  @override
  String commonNumberCell(Object number) {
    return 'liczba $number';
  }

  @override
  String get g52Objective =>
      'Umieść po dwie gwiazdki w każdym wierszu, kolumnie i obramowanym regionie.';

  @override
  String get g52Rule1 =>
      'Dotknij pola raz — gwiazdka, drugi raz — wykluczone, trzeci — puste.';

  @override
  String get g52Rule2 => 'Dwie gwiazdki nie mogą się stykać — nawet po skosie.';

  @override
  String get g52Rule3 =>
      'Każdy wiersz, kolumna i region ma dokładnie dwie gwiazdki.';

  @override
  String get g52Rule4 =>
      'Kropki to tylko twoje notatki; nie wpływają na reguły.';

  @override
  String get g52Tip1 =>
      'Region wciśnięty w dwa wiersze musi je zająć, więc pozostałe pola w nich odpadają.';

  @override
  String get g52Tip2 =>
      'Gdy wiersz ma dwie gwiazdki, wyklucz resztę — zwykle rozstrzyga to sąsiedni region.';

  @override
  String get g52Tip3 =>
      'Gwiazdka wyklucza osiem pól wokół — to najmocniejszy pojedynczy wniosek na planszy.';

  @override
  String get g52AllStars => 'Każdy wiersz, kolumna i region ma dwie gwiazdki.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gwiazdki łamie regułę.',
      many: '$count gwiazdek łamie regułę.',
      few: '$count gwiazdki łamią regułę.',
      one: '$count gwiazdka łamie regułę.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong =>
      'Wszystkie gwiazdki stoją, ale coś się nie zgadza.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Do ustawienia zostało $count gwiazdki.',
      many: 'Do ustawienia zostało $count gwiazdek.',
      few: 'Do ustawienia zostały $count gwiazdki.',
      one: 'Do ustawienia została $count gwiazdka.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'Usuń moje znaczniki';

  @override
  String get g52Stars => 'Gwiazdki';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, $count gwiazdki',
      many: '$size×$size, $count gwiazdek',
      few: '$size×$size, $count gwiazdki',
      one: '$size×$size, $count gwiazdka',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'Odkryj gwiazdkę';

  @override
  String g52Region(Object region) {
    return 'region $region';
  }

  @override
  String get g52Star => 'gwiazdka';

  @override
  String get g52RuledOut => 'wykluczone';

  @override
  String get g53Objective =>
      'Napełnij termometry tak, by liczba przy każdym wierszu i kolumnie zgadzała się z liczbą pól z rtęcią.';

  @override
  String get g53Rule1 =>
      'Rtęć podnosi się od okrągłej bańki i nie zostawia przerw.';

  @override
  String get g53Rule2 =>
      'Dotknij pola, by napełnić do niego; dotknij ponownie, by opróżnić poniżej.';

  @override
  String get g53Rule3 =>
      'Termometr może być pusty, pełny po brzegi lub napełniony częściowo.';

  @override
  String get g53Rule4 =>
      'Każde pole planszy należy do dokładnie jednego termometru.';

  @override
  String get g53Tip1 =>
      'Wiersz z liczbą równą szerokości musi być pełny, co ustala dół każdego termometru, który go przecina.';

  @override
  String get g53Tip2 =>
      'Zero opróżnia wszystkie bańki w linii — a skoro bańka jest pusta, nic nad nią też.';

  @override
  String get g53Tip3 =>
      'Zaczynaj od baniek: rtęć musi dojść do pola, zanim wypełni kolejne.';

  @override
  String get g53AllMatch => 'Wszystkie wiersze i kolumny się zgadzają.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'W $count linii jest za dużo rtęci.',
      many: 'W $count liniach jest za dużo rtęci.',
      few: 'W $count liniach jest za dużo rtęci.',
      one: 'W $count linii jest za dużo rtęci.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linii jeszcze się nie zgadza.',
      many: '$count linii jeszcze się nie zgadza.',
      few: '$count linie jeszcze się nie zgadzają.',
      one: '$count linia jeszcze się nie zgadza.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'Opróżnij termometry';

  @override
  String get g53LinesLeft => 'Zostało linii';

  @override
  String get g53FillOne => 'Napełnij jeden termometr';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'Kolumna $column potrzebuje $needed, ma $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'Wiersz $row potrzebuje $needed, ma $has';
  }

  @override
  String g53Thermometer(Object number) {
    return 'termometr $number';
  }

  @override
  String get g53Bulb => 'bańka';

  @override
  String get g53Tip => 'czubek';

  @override
  String get g53Middle => 'środek';

  @override
  String get g53Filled => 'pełne';

  @override
  String get g54Rule2 =>
      'Trzy takie same cyfry nie mogą stać razem, w poziomie ani w pionie.';

  @override
  String get g54Rule5 => 'Zacienione cyfry są podane i nie można ich zmienić.';

  @override
  String get g54Tip1 =>
      'Para 1 1 wymusza 0 po obu stronach — szukaj ich najpierw.';

  @override
  String get g54Tip2 =>
      'Luka między jednakowymi cyframi, 0 _ 0, musi dostać drugą cyfrę.';

  @override
  String get g54Tip3 =>
      'Wszyscy dostają tę samą łamigłówkę dnia, więc rozwiązana zostaje taka do jutra.';

  @override
  String get g54DailyDone => 'Dzisiejsza łamigłówka rozwiązana. Jutro nowa.';

  @override
  String get g54Today => 'Dzisiaj';

  @override
  String get g54Daily => 'Dzienna';

  @override
  String get g54Practice => 'Trening';

  @override
  String g54DailyNumber(Object day) {
    return 'Dzienna nr $day';
  }

  @override
  String get g55Objective =>
      'Wypełnij siatkę wysokościami budynków, tak by liczby na brzegach zgadzały się z widocznymi budynkami.';

  @override
  String get g55Rule1 =>
      'Każdy wiersz i kolumna ma każdą wysokość od 1 do rozmiaru siatki raz.';

  @override
  String get g55Rule2 => 'Budynek widać, chyba że przed nim stoi coś wyższego.';

  @override
  String get g55Rule3 =>
      'Dotknij pola, potem wysokości. Ta sama wysokość ponownie ją usuwa.';

  @override
  String get g55Rule4 =>
      'Liczby poza siatką to liczba budynków widocznych z tej strony.';

  @override
  String get g55Tip1 =>
      'Wskazówka 1 oznacza, że najwyższy budynek stoi przy samym brzegu.';

  @override
  String get g55Tip2 =>
      'Wskazówka równa rozmiarowi siatki oznacza stały wzrost: 1, 2, 3 i tak dalej.';

  @override
  String get g55Tip3 =>
      'Wskazówka 2 na 4×4 wyklucza najwyższy budynek z dwóch pól najbliżej brzegu.';

  @override
  String get g55AllClues => 'Wszystkie wskazówki się zgadzają.';

  @override
  String get g55HeightRepeated =>
      'Wysokość powtarza się w wierszu lub kolumnie.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linii nie zgadza się ze wskazówkami.',
      many: '$count linii nie zgadza się ze wskazówkami.',
      few: '$count linie nie zgadzają się ze wskazówkami.',
      one: '$count linia nie zgadza się ze wskazówką.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'Wybierz wysokość dla tego pola.';

  @override
  String g55HeightButton(Object height) {
    return 'Wysokość $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'wysokość $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'Górna wskazówka $number: widać $clue, teraz $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'Dolna wskazówka $number: widać $clue, teraz $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'Lewa wskazówka $number: widać $clue, teraz $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'Prawa wskazówka $number: widać $clue, teraz $visible';
  }

  @override
  String get g55NoMatch => 'nie zgadza się';

  @override
  String get g56Objective =>
      'Wypełnij siatkę tak, by każdy wiersz i kolumna miały każdą wartość raz, a znaki nierówności były spełnione.';

  @override
  String get g56Rule1 =>
      'Wiersz lub kolumna siatki N×N ma każdą wartość od 1 do N raz.';

  @override
  String get g56Rule2 => 'Znaki między polami wskazują mniejszą wartość.';

  @override
  String get g56Rule3 =>
      'Dotknij pola, potem wartości. Ta sama wartość ponownie ją usuwa.';

  @override
  String get g56Rule4 => 'Tylko niektóre pola są podane — resztę niosą znaki.';

  @override
  String get g56Tip1 =>
      'Łańcuch znaków w jedną stronę ustala cały ciąg: na 5×5 a < b < c < d < e to tylko 1 2 3 4 5.';

  @override
  String get g56Tip2 =>
      'Pole po większej stronie znaku nie może być 1, a po mniejszej — N.';

  @override
  String get g56Tip3 =>
      'Każdy znak jest potrzebny — jeśli któryś można pominąć, gdzieś jest błąd.';

  @override
  String get g56AllSigns => 'Wszystkie znaki się zgadzają.';

  @override
  String get g56ValueRepeated => 'Wartość powtarza się w wierszu lub kolumnie.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count znaku jest złamane.',
      many: '$count znaków jest złamanych.',
      few: '$count znaki są złamane.',
      one: '$count znak jest złamany.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'Wybierz wartość dla tego pola.';

  @override
  String g56ValueButton(Object value) {
    return 'Wartość $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'wartość $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'Znak między polem w wierszu $row1, kolumnie $col1 a polem w wierszu $row2, kolumnie $col2: pierwsze jest mniejsze';
  }

  @override
  String get g56Contradicted => 'złamany';

  @override
  String get g57Objective =>
      'Wypełnij siatkę liczbami od 1 w górę, tak by każda stykała się z następną.';

  @override
  String get g57Rule1 =>
      'Styk obejmuje też skosy, więc liczba ma do ośmiu sąsiadów.';

  @override
  String get g57Rule2 =>
      'Każde pole jest użyte dokładnie raz, a każda liczba występuje raz.';

  @override
  String get g57Rule3 =>
      'Dotknij pola, potem liczby. Ta sama liczba ponownie ją usuwa.';

  @override
  String get g57Rule4 => 'Pierwsza i ostatnia liczba są zawsze podane.';

  @override
  String get g57Tip1 =>
      'Idź od podanej liczby — następna może stać tylko obok niej.';

  @override
  String get g57Tip2 =>
      'Gdy dwie podane liczby są blisko siebie, policz pola między nimi: lukę trzeba wypełnić dokładnie.';

  @override
  String get g57Tip3 =>
      'Pole w rogu ma tylko trzech sąsiadów, więc łańcuch zwykle musi przez nie przejść.';

  @override
  String get g57ChainDone => 'Łańcuch biegnie od początku do końca.';

  @override
  String get g57NumberTwice => 'Jakaś liczba jest użyta więcej niż raz.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count liczby nie styka się z następną.',
      many: '$count liczb nie styka się z następną.',
      few: '$count liczby nie stykają się z następną.',
      one: '$count liczba nie styka się z następną.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'Wybierz liczbę dla tego pola.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zostało $count pola — następna to $next.',
      many: 'Zostało $count pól — następna to $next.',
      few: 'Zostały $count pola — następna to $next.',
      one: 'Zostało $count pole — następna to $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'już wstawiona';

  @override
  String get g57NextNeeded => 'teraz potrzebna';

  @override
  String get g57NotTouchingNext => 'nie styka się z następną';

  @override
  String get g58Objective =>
      'Wypełnij siatkę liczbami od 1 w górę, tak by każda stała obok następnej.';

  @override
  String get g58Rule1 =>
      '„Obok” to tylko w poziomie lub pionie — skosy się nie liczą.';

  @override
  String get g58Tip1 =>
      'Przy czterech kierunkach pole w rogu ma dwóch sąsiadów — łańcuch musi tam skręcić.';

  @override
  String get g58Tip2 =>
      'Między dwiema podanymi liczbami różniącymi się o dwa jest dokładnie jedno pole, stykające się z obiema.';

  @override
  String get g58Tip3 =>
      'To Hidato bez skosów, więc każdy krok jest dużo bardziej wymuszony.';

  @override
  String get g59Objective =>
      'Wypełnij siatkę tak, by każdy wiersz i kolumna miały każdą cyfrę raz, a każda klatka dawała swój wynik.';

  @override
  String get g59Rule1 => 'Dotknij pola, a potem cyfry, by ją wpisać.';

  @override
  String get g59Rule2 =>
      'Klatka to grupa w grubej ramce; etykieta ma najpierw działanie, np. +12 lub ×24.';

  @override
  String get g59Rule3 => 'Odejmowanie i dzielenie działają w obie strony.';

  @override
  String get g59Rule4 => 'Klatka z samą liczbą zawiera po prostu tę cyfrę.';

  @override
  String get g59Tip1 =>
      'Klatka z dwóch pól z dużym iloczynem ma zwykle tylko jedną pasującą parę.';

  @override
  String get g59Tip2 =>
      'Zacznij tam, gdzie klatka przecina prawie pełny wiersz — klatka zawęża cyfrę, a wiersz wyklucza resztę.';

  @override
  String get g59Tip3 =>
      'Calcudoku to ta sama łamigłówka co Klatki liczbowe, tylko działanie stoi na początku.';

  @override
  String get g60Objective =>
      'Wypełnij każdy region liczbami od 1 do jego wielkości, tak by stykające się pola nie miały tej samej liczby.';

  @override
  String get g60Rule1 =>
      'Region z trzech pól ma 1, 2 i 3 — każdą dokładnie raz.';

  @override
  String get g60Rule2 =>
      'Styk obejmuje skosy, więc liczba ma do ośmiu sąsiadów, w których nie może się powtórzyć.';

  @override
  String get g60Rule4 => 'Podane liczby są pogrubione i nie można ich zmienić.';

  @override
  String get g60Tip1 =>
      'Zacznij od najmniejszych regionów. Dwupolowy ma tylko dwa układy.';

  @override
  String get g60Tip2 =>
      '1 wyklucza 1 we wszystkich ośmiu polach wokół, co często od razu rozstrzyga sąsiedni region.';

  @override
  String get g60Tip3 =>
      'Gdy duży region otacza mały, mały zwykle rozwiązuje się pierwszy.';

  @override
  String get g60AllRegions => 'Wszystkie regiony wypełnione poprawnie.';

  @override
  String get g60RepeatedInRegion => 'Liczba powtarza się w regionie.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pary stykających się pól ma tę samą liczbę.',
      many: '$count par stykających się pól ma tę samą liczbę.',
      few: '$count pary stykających się pól mają tę samą liczbę.',
      one: '$count para stykających się pól ma tę samą liczbę.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'Ten region ma liczby od 1 do $highest — wybierz jedną.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zostało $count pola.',
      many: 'Zostało $count pól.',
      few: 'Zostały $count pola.',
      one: 'Zostało $count pole.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'za duża dla tego regionu';

  @override
  String g60Region(Object region, Object size) {
    return 'region $region, liczba pól: $size';
  }

  @override
  String get g61Objective =>
      'Podziel całą siatkę na obszary, po jednym wokół każdej kropki, tak by każdy wyglądał tak samo po obrocie o pół obrotu wokół kropki.';

  @override
  String get g61Rule1 =>
      'Każde pole należy do dokładnie jednego obszaru, a każdy obszar ma jedną kropkę.';

  @override
  String get g61Rule2 =>
      'Obszar musi być taki sam po obrocie o 180° wokół swojej kropki.';

  @override
  String get g61Rule3 =>
      'Obszar musi być spójny — pola stykające się tylko rogami nie są połączone.';

  @override
  String get g61Rule4 =>
      'Dotknij pola, by dać je najbliższej galaktyce, która może je przyjąć. Dotykaj dalej, by przełączać inne; przytrzymaj, by wyczyścić.';

  @override
  String get g61Tip1 =>
      'Każde dotknięcie zajmuje pole i jego odbicie, więc zawsze stawiasz symetryczną parę.';

  @override
  String get g61Tip2 =>
      'Zacznij od rogów i brzegów. Pole przy krawędzi może należeć tylko do kropki przy tej krawędzi, więc często jest jeden wybór.';

  @override
  String get g61Tip3 =>
      'Kropka w środku pola może mieć samo to pole; kropka na krawędzi lub rogu ma zawsze co najmniej dwa lub cztery.';

  @override
  String get g61AllWhole => 'Każda galaktyka jest cała i symetryczna.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count galaktyki nie jest spójne.',
      many: '$count galaktyk nie jest spójnych.',
      few: '$count galaktyki nie są spójne.',
      one: '$count galaktyka nie jest spójna.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pola nie ma odbicia w swojej galaktyce.',
      many: '$count pól nie ma odbicia w swojej galaktyce.',
      few: '$count pola nie mają odbicia w swojej galaktyce.',
      one: '$count pole nie ma odbicia w swojej galaktyce.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => 'Wszystkie pola zajęte — sprawdź kształty.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zostało $count pola. Wypełniasz galaktykę $galaxy.',
      many: 'Zostało $count pól. Wypełniasz galaktykę $galaxy.',
      few: 'Zostały $count pola. Wypełniasz galaktykę $galaxy.',
      one: 'Zostało $count pole. Wypełniasz galaktykę $galaxy.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'Usuń moje przydziały';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count galaktyki',
      many: '$size×$size · $count galaktyk',
      few: '$size×$size · $count galaktyki',
      one: '$size×$size · $count galaktyka',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return 'Galaktyka $number';
  }

  @override
  String g61GalaxyCell(Object number) {
    return 'galaktyka $number';
  }

  @override
  String get g61Unclaimed => 'niczyje';

  @override
  String get g61Dot => 'kropka';

  @override
  String g61OutOfReach(Object number) {
    return 'poza zasięgiem galaktyki $number';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opcji',
      many: '$count opcji',
      few: '$count opcje',
      one: '$count opcja',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'Pokoloruj każde pole na jasno lub ciemno, tak by każdy kolor tworzył jeden spójny obszar i żaden kwadrat 2×2 nie był jednego koloru.';

  @override
  String get g62Rule1 =>
      'Spójny znaczy połączony bokami — styk rogami się nie liczy.';

  @override
  String get g62Rule2 =>
      'Każde pole dostaje jeden z dwóch kolorów; żadne nie zostaje puste.';

  @override
  String get g62Rule3 => 'Dotykaj pola: puste, jasne, ciemne, puste.';

  @override
  String get g62Rule4 => 'Podane pola są oznaczone i nie można ich zmienić.';

  @override
  String get g62Tip1 =>
      'Szukaj pola, w którym jeden kolor dałby blok 2×2. Wtedy musi być drugi.';

  @override
  String get g62Tip2 =>
      'Koloru nie można odciąć. Jeśli pokolorowanie pola przecięłoby obszar, musi ono mieć drugi kolor.';

  @override
  String get g62Tip3 =>
      'Rogi to dobry start: róg i dwaj sąsiedzi często rozstrzygają się nawzajem.';

  @override
  String get g62AllWhole => 'Oba obszary spójne, bez bloku 2×2.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kwadratu 2×2 jest jednego koloru.',
      many: '$count kwadratów 2×2 jest jednego koloru.',
      few: '$count kwadraty 2×2 są jednego koloru.',
      one: '$count kwadrat 2×2 jest jednego koloru.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'Jasny obszar jest w kilku kawałkach.';

  @override
  String get g62DarkSplit => 'Ciemny obszar jest w kilku kawałkach.';

  @override
  String get g62BothSplit => 'Oba obszary są w kilku kawałkach.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Do pokolorowania zostało $count pola.',
      many: 'Do pokolorowania zostało $count pól.',
      few: 'Do pokolorowania zostały $count pola.',
      one: 'Do pokolorowania zostało $count pole.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'Usuń moje kolory';

  @override
  String get g62Light => 'jasne';

  @override
  String get g62Dark => 'ciemne';

  @override
  String get g62InBlock => 'w kwadracie 2 na 2 jednego koloru';

  @override
  String get g63Objective =>
      'Pełny zestaw domina leży odkryty, ale brakuje linii między kostkami. Łącz sąsiednie pola w pary, by znaleźć każdą kostkę.';

  @override
  String get g63Rule1 => 'Każda kostka zajmuje dwa pola o wspólnej krawędzi.';

  @override
  String get g63Rule2 =>
      'Każda kostka zestawu występuje raz, więc dwie pary nie mogą być takie same.';

  @override
  String get g63Rule3 => 'Każde pole należy do dokładnie jednej kostki.';

  @override
  String get g63Rule4 =>
      'Dotknij pola, potem sąsiada, by je połączyć; dotknij połączonego pola dwa razy, by rozłączyć.';

  @override
  String get g63Tip1 =>
      'Zacznij od pary liczb, która występuje na planszy tylko raz — ta kostka ma jedno możliwe miejsce.';

  @override
  String get g63Tip2 =>
      'Zestawienie poniżej pokazuje brakujące kostki. Warto przyjrzeć się liczbie, która występuje rzadko.';

  @override
  String get g63Tip3 =>
      'Pole w rogu ma tylko dwóch sąsiadów, więc często rozstrzyga się wcześnie.';

  @override
  String get g63AllFound => 'Wszystkie kostki znalezione.';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'Więcej niż raz użyto: $dominoes.';
  }

  @override
  String get g63TapNeighbour => 'Teraz dotknij sąsiedniego pola.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Do znalezienia: $count kostki.',
      many: 'Do znalezienia: $count kostek.',
      few: 'Do znalezienia: $count kostki.',
      one: 'Do znalezienia: $count kostka.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'Usuń moje pary';

  @override
  String g63Set(Object range) {
    return 'Zestaw $range';
  }

  @override
  String get g63RevealDomino => 'Odkryj kostkę';

  @override
  String g63Domino(Object low, Object high) {
    return 'Kostka $low $high';
  }

  @override
  String get g63ToFind => 'do znalezienia';

  @override
  String get g63Found => 'znaleziona';

  @override
  String get g63Paired => 'w parze';

  @override
  String get g63Unpaired => 'bez pary';

  @override
  String get g63Duplicate => 'powtórzona kostka';

  @override
  String get g64Objective =>
      'Narysuj jedną zamkniętą pętlę przez kółka. Biegnie między sąsiednimi polami, nie przecina się i nie musi odwiedzić wszystkich pól.';

  @override
  String get g64Rule1 =>
      'Białe kółko: pętla przechodzi prosto i musi skręcić w co najmniej jednym z pól po obu stronach.';

  @override
  String get g64Rule2 =>
      'Czarne kółko: pętla skręca na kółku i musi iść prosto przez pola po obu stronach.';

  @override
  String get g64Rule3 =>
      'Dotknij między sąsiednimi polami, by narysować lub usunąć odcinek.';

  @override
  String get g64Rule4 => 'Każde kółko musi leżeć na pętli.';

  @override
  String get g64Tip1 =>
      'Czarne kółko na brzegu siatki może skręcić tylko w jedną stronę, więc zacznij od niego.';

  @override
  String get g64Tip2 =>
      'Dwa białe kółka obok siebie muszą iść prosto, więc pętla biegnie przez oba i skręca tuż za nimi.';

  @override
  String get g64Tip3 =>
      'Czarne kółko potrzebuje dwóch prostych pól po każdej stronie, więc w kierunku biegu nie może stać przy brzegu.';

  @override
  String get g64AllDone => 'Jedna pętla, każde kółko spełnione.';

  @override
  String get g64TapBetween =>
      'Dotknij między dwoma polami, by narysować odcinek.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pola ma więcej niż dwa odcinki.',
      many: '$count pól ma więcej niż dwa odcinki.',
      few: '$count pola mają więcej niż dwa odcinki.',
      one: '$count pole ma więcej niż dwa odcinki.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count luźnego końca — pętla musi się zamknąć.',
      many: '$count luźnych końców — pętla musi się zamknąć.',
      few: '$count luźne końce — pętla musi się zamknąć.',
      one: '$count luźny koniec — pętla musi się zamknąć.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kółka nie jest spełnione.',
      many: '$count kółek nie jest spełnionych.',
      few: '$count kółka nie są spełnione.',
      one: '$count kółko nie jest spełnione.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Narysowane $count odcinka.',
      many: 'Narysowanych $count odcinków.',
      few: 'Narysowane $count odcinki.',
      one: 'Narysowany $count odcinek.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'Usuń moją pętlę';

  @override
  String get g64Circles => 'Kółka';

  @override
  String get g64RevealSegment => 'Odkryj odcinek';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'Odcinek między polem w wierszu $row1, kolumnie $col1 a polem w wierszu $row2, kolumnie $col2';
  }

  @override
  String get g64Drawn => 'narysowany';

  @override
  String get g65Objective =>
      'Zacień pola tak, by każdy róg z liczbą stykał się z dokładnie tyloma zacienionymi, a jasne pola były połączone.';

  @override
  String get g65Rule1 =>
      'Liczba stoi w rogu, nie w polu, i liczy pola wokół rogu — cztery w środku siatki, dwa przy brzegu, jedno w rogu siatki.';

  @override
  String get g65Rule2 =>
      'Jasne pola tworzą strumień, który musi być w jednym kawałku: łączą się bokami, nigdy samym rogiem.';

  @override
  String get g65Rule3 => 'Dotykaj pola: puste, zacienione, jasne, puste.';

  @override
  String get g65Rule4 =>
      'Oznaczenie pola jako jasne to notatka dla ciebie, a strumień jest oceniany po nich.';

  @override
  String get g65Tip1 =>
      '0 rozstrzyga od razu wszystkie pola wokół, tak samo 4.';

  @override
  String get g65Tip2 =>
      'Róg siatki styka się z jednym polem, więc jego liczba to od razu odpowiedź.';

  @override
  String get g65Tip3 =>
      'Uważaj na zacienioną przekątną: pola stykające się tylko rogiem nie łączą strumienia, więc przekątna go przecina.';

  @override
  String get g65AllDone => 'Wszystkie rogi się zgadzają, strumień jest cały.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rogu nie da się już spełnić.',
      many: '$count rogów nie da się już spełnić.',
      few: '$count rogów nie da się już spełnić.',
      one: '$count rogu nie da się już spełnić.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'Strumień jest w kilku kawałkach.';

  @override
  String get g65AllDecided => 'Wszystkie pola rozstrzygnięte — sprawdź rogi.';

  @override
  String get g65ClearShading => 'Usuń moje zacienienia';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'Róg $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => 'nie da się spełnić';

  @override
  String get g65Clear => 'jasne';

  @override
  String get g65BesideBroken => 'obok rogu, którego nie da się spełnić';

  @override
  String get commonTurn => 'Obróć';

  @override
  String get commonFlip => 'Odbij';

  @override
  String get commonPickPieceFirst => 'Najpierw wybierz klocek.';

  @override
  String get commonPieceNoFit => 'Ten klocek tu nie pasuje.';

  @override
  String commonPiece(Object name) {
    return 'Klocek $name';
  }

  @override
  String get commonInTray => 'w zasobniku';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'na planszy w wierszu $row, kolumnie $col';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'obrót $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return 'Ułożone klocki: $placed z $total.';
  }

  @override
  String get g66Objective =>
      'Zacień wokół każdej liczby prostokąt tej wielkości, zostawiając niezacienioną wodę w jednym kawałku.';

  @override
  String get g66Rule1 =>
      'Każdy zacieniony blok to prostokąt z jedną liczbą, a jego pole równa się tej liczbie.';

  @override
  String get g66Rule2 =>
      'Dwa zacienione prostokąty nigdy się nie stykają, nawet rogami.';

  @override
  String get g66Rule3 => 'Jasne pola muszą łączyć się ze sobą bokami.';

  @override
  String get g66Rule4 => 'Żaden blok 2×2 nie może być cały niezacieniony.';

  @override
  String get g66Rule5 => 'Dotykaj pola: puste, woda, zacienione, puste.';

  @override
  String get g66Tip1 =>
      '1 to już prostokąt, więc wszystkie pola wokół to woda.';

  @override
  String get g66Tip2 =>
      'Pracę robi reguła 2×2: każde 2×2 wody oznacza, że prostokąt musi tam sięgnąć.';

  @override
  String get g66Tip3 =>
      'Liczba przy brzegu ma mniej kształtów do wyboru — 6 o jedno pole od boku może być tylko 2×3.';

  @override
  String get g66AllDone => 'Wszystkie prostokąty pasują, woda jest cała.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bloku 2×2 to sama woda.',
      many: '$count bloków 2×2 to sama woda.',
      few: '$count bloki 2×2 to sama woda.',
      one: '$count blok 2×2 to sama woda.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'Zacieniony blok nie jest prostokątem.';

  @override
  String get g66WrongNumber => 'Zacieniony blok nie zgadza się z liczbą.';

  @override
  String get g66CornerTouch => 'Dwa zacienione bloki stykają się rogiem.';

  @override
  String get g66WaterSplit => 'Woda jest w kilku kawałkach.';

  @override
  String get g66AllDecided =>
      'Wszystkie pola rozstrzygnięte — sprawdź prostokąty.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Do rozstrzygnięcia zostało $count pola.',
      many: 'Do rozstrzygnięcia zostało $count pól.',
      few: 'Do rozstrzygnięcia zostały $count pola.',
      one: 'Do rozstrzygnięcia zostało $count pole.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'woda';

  @override
  String get g67Objective =>
      'Ustaw czarne trójkąty w białych polach tak, by każdy biały obszar był prostokątem — prostym lub obróconym o 45°.';

  @override
  String get g67Rule1 =>
      'Trójkąt zajmuje pół pola przeciętego po przekątnej. Najwyżej jeden na pole.';

  @override
  String get g67Rule2 =>
      'Liczba na czarnej ścianie liczy trójkąty w polach tuż obok.';

  @override
  String get g67Rule3 =>
      'Dotknij przy rogu pola, by wstawić trójkąt w ten róg; dotknij ponownie, by go usunąć.';

  @override
  String get g67Rule4 =>
      'Dotknij środka pola, by postawić kropkę — notatkę, że nie będzie tam trójkąta.';

  @override
  String get g67Tip1 =>
      '0 oznacza, że wszystkie pola obok zostają całkiem białe.';

  @override
  String get g67Tip2 =>
      'Obrócone prostokąty budują trójkąty wzdłuż całego brzegu — cztery tworzą najmniejszy romb.';

  @override
  String get g67Tip3 =>
      'Biały róg nie może być szpiczasty: jeśli obszar kończyłby się klinem 45°, obok jest błąd.';

  @override
  String get g67AllDone => 'Każdy biały obszar to prostokąt.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count liczby nie da się już spełnić.',
      many: '$count liczb nie da się już spełnić.',
      few: '$count liczb nie da się już spełnić.',
      one: '$count liczby nie da się już spełnić.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle => 'Biały obszar nie może już być prostokątem.';

  @override
  String get g67TapCorner => 'Dotknij rogu pola, by wstawić trójkąt.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wstawione $count trójkąta.',
      many: 'Wstawionych $count trójkątów.',
      few: 'Wstawione $count trójkąty.',
      one: 'Wstawiony $count trójkąt.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'Usuń moje trójkąty';

  @override
  String get g67Triangles => 'Trójkąty';

  @override
  String g67WallNumbered(Object number) {
    return 'ściana z liczbą $number';
  }

  @override
  String get g67CannotMeet => 'nie da się spełnić';

  @override
  String get commonSatisfied => 'spełnione';

  @override
  String get g67TriNE => 'trójkąt w prawym górnym rogu';

  @override
  String get g67TriSE => 'trójkąt w prawym dolnym rogu';

  @override
  String get g67TriSW => 'trójkąt w lewym dolnym rogu';

  @override
  String get g67TriNW => 'trójkąt w lewym górnym rogu';

  @override
  String get g67Dotted => 'z kropką';

  @override
  String get g67BreaksRectangle => 'psuje prostokąt';

  @override
  String get g68Objective =>
      'Układaj klocki na planszy i czyść linie jak najdłużej.';

  @override
  String get g68Rule1 =>
      'Przeciągnij klocek z zasobnika na planszę. Albo dotknij klocka, a potem miejsca jego środka.';

  @override
  String get g68Rule2 => 'W pełni wypełniony wiersz lub kolumna od razu znika.';

  @override
  String get g68Rule3 =>
      'Klocków nie można obracać. Nowa trójka pojawia się, gdy ułożysz wszystkie trzy.';

  @override
  String get g68Rule4 =>
      'Gra kończy się, gdy żaden pozostały klocek się nie mieści.';

  @override
  String get g68Rule5 =>
      'Każde położone pole to 1 punkt. Linia to 10, a kilka naraz daje więcej: 30 za dwie, 60 za trzy.';

  @override
  String get g68Tip1 =>
      'Zostaw miejsce na duży kwadrat 3×3 i prostą piątkę — potrzebują go najwięcej.';

  @override
  String get g68Tip2 =>
      'Wiersz i kolumna wyczyszczone razem liczą się jako dwie linie.';

  @override
  String get g68NoRoom => 'Nie ma miejsca na żaden klocek.';

  @override
  String get g68TapMiddle => 'Dotknij, gdzie ma być środek klocka.';

  @override
  String get g68DragHint =>
      'Przeciągnij klocek na planszę lub dotknij go, a potem pola.';

  @override
  String get g68Lines => 'Linie';

  @override
  String get g68NoRoomBanner => 'Brak miejsca';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wynik końcowy: $score · $count linii',
      many: 'Wynik końcowy: $score · $count linii',
      few: 'Wynik końcowy: $score · $count linie',
      one: 'Wynik końcowy: $score · $count linia',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'zajęte';

  @override
  String g68PieceOf(Object number) {
    return 'Klocek $number z 3';
  }

  @override
  String get g68Placed => 'położony';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kwadratu',
      many: '$count kwadratów',
      few: '$count kwadraty',
      one: '$count kwadrat',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return 'szerokość $width, wysokość $height';
  }

  @override
  String get g68FitsNowhere => 'nigdzie się nie mieści';

  @override
  String get g69Objective =>
      'Wypełnij ciemną sylwetkę dokładnie siedmioma klockami: dwoma dużymi trójkątami, średnim, dwoma małymi, kwadratem i równoległobokiem.';

  @override
  String get g69Rule1 =>
      'Przeciągnij klocek z zasobnika na planszę albo dotknij go, a potem planszy.';

  @override
  String get g69Rule2 =>
      'Przeciągnij klocek na planszy, by go przesunąć. Dotknij, by wybrać.';

  @override
  String get g69Rule3 =>
      'Przyciskami pod planszą obróć wybrany klocek o ćwierć obrotu, odbij go lub odłóż do zasobnika.';

  @override
  String get g69Rule4 =>
      'Klocki nie mogą się nakładać ani wystawać. Liczy się każde ułożenie wypełniające kształt.';

  @override
  String get g69Tip1 =>
      'Najpierw ułóż dwa duże trójkąty — rozstrzygają większość kształtu.';

  @override
  String get g69Tip2 => 'Tylko równoległobok zmienia się po odbiciu.';

  @override
  String get g69Tip3 =>
      'Figura jest obrócona o 45° względem zwykłego obrazka, więc klasyczny kwadrat stoi na rogu.';

  @override
  String get g69Filled => 'Sylwetka wypełniona.';

  @override
  String get g69Overlap => 'Dwa klocki się nakładają.';

  @override
  String get g69Spill => 'Klocek wystaje poza kształt.';

  @override
  String get g69DragHint => 'Przeciągnij klocek na sylwetkę.';

  @override
  String get g69BackToTray => 'Do zasobnika';

  @override
  String g69Board(Object name, Object covered) {
    return 'Plansza, sylwetka $name, wypełnione części: $covered z 32';
  }

  @override
  String get g69PieceLarge => 'duży trójkąt';

  @override
  String get g69PieceMedium => 'średni trójkąt';

  @override
  String get g69PieceSmall => 'mały trójkąt';

  @override
  String get g69PieceSquare => 'kwadrat';

  @override
  String get g69PieceParallelogram => 'równoległobok';

  @override
  String get g69Square => 'Kwadrat';

  @override
  String get g69Rectangle => 'Prostokąt';

  @override
  String get g69Triangle => 'Trójkąt';

  @override
  String get g69Parallelogram => 'Równoległobok';

  @override
  String get g69Trapezoid => 'Trapez';

  @override
  String get g69House => 'Domek';

  @override
  String get g69Arrow => 'Strzała';

  @override
  String get g69Hexagon => 'Sześciokąt';

  @override
  String get g69Sailboat => 'Żaglówka';

  @override
  String get g69Tent => 'Namiot';

  @override
  String get g69Steps => 'Schodki';

  @override
  String get g69Bridge => 'Most';

  @override
  String get g69LetterT => 'Litera T';

  @override
  String get g69Boot => 'But';

  @override
  String get g69Rocket => 'Rakieta';

  @override
  String get g69Hourglass => 'Klepsydra';

  @override
  String get g69Lamp => 'Lampa';

  @override
  String get g69Chevron => 'Szewron';

  @override
  String get g69Signpost => 'Drogowskaz';

  @override
  String get g69Turtle => 'Żółw';

  @override
  String get g70Objective =>
      'Zmieść wszystkie dwanaście pentomin w prostokącie, bez luk i nakładania.';

  @override
  String get g70Rule1 =>
      'Wybierz klocek z zasobnika. Obróć lub odbij go przyciskami, potem przeciągnij na planszę lub dotknij miejsca jego środka.';

  @override
  String get g70Rule2 => 'Dotknij klocka na planszy, by go zabrać.';

  @override
  String get g70Rule3 =>
      'Każda plansza ma dokładnie 60 pól — dwanaście klocków po pięć.';

  @override
  String get g70Rule4 =>
      'Zegar rusza z pierwszym klockiem. Najlepszy czas jest zapisywany dla każdej planszy.';

  @override
  String get g70Tip1 =>
      'Najpierw wypełnij rogi i brzegi; X i U są tam kłopotliwe.';

  @override
  String get g70Tip2 =>
      'Zamkniętej luki, która nie jest wielokrotnością pięciu pól, nie da się wypełnić — podpowiedź powie, gdy się nie uda.';

  @override
  String get g70Tip3 => '3×20 ma tylko dwa rozwiązania. 6×10 ma 2339.';

  @override
  String get g70NoAnswer =>
      'Te klocki nie mogą zostać razem — żadne rozwiązanie ich nie zachowa.';

  @override
  String get commonHintTimeout =>
      'Nie udało się znaleźć podpowiedzi na czas. Spróbuj ponownie.';

  @override
  String get g70AllFit => 'Wszystkie dwanaście klocków pasuje.';

  @override
  String get g70TurnHint =>
      'Obróć lub odbij, potem przeciągnij lub dotknij miejsca.';

  @override
  String commonLevelNumber(Object number) {
    return 'Poziom $number';
  }

  @override
  String get commonLevelPrevious => 'Poprzedni poziom';

  @override
  String get commonLevelNext => 'Następny poziom';

  @override
  String get commonRestartDeal => 'Zacznij to rozdanie od nowa';

  @override
  String get commonPar => 'Par';

  @override
  String commonParIs(Object par) {
    return 'Par wynosi $par.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'Idealne rozwiązanie — par to $par.';
  }

  @override
  String get commonColorTeal => 'Morski';

  @override
  String get commonColorIndigo => 'Indygo';

  @override
  String get commonColorBrown => 'Brązowy';

  @override
  String get commonColorSilver => 'Srebrny';

  @override
  String get g71Objective =>
      'Przelewaj, aż w każdej probówce będzie jeden kolor.';

  @override
  String get g71Rule1 =>
      'Dotknij probówki, potem tej, do której przelać. Leje się górny kolor, tyle, ile się zmieści.';

  @override
  String get g71Rule2 =>
      'Można przelać na ten sam kolor albo do pustej probówki.';

  @override
  String get g71Rule3 => '„Cofnij” cofa ruch. Każde rozdanie da się rozwiązać.';

  @override
  String get g71Tip1 => 'Jak najdłużej trzymaj jedną probówkę pustą.';

  @override
  String get g71Tip2 =>
      'Gdy utkniesz, podpowiedź powie, czy z tej pozycji da się jeszcze wygrać.';

  @override
  String get g71BallNoFit => 'Ta kulka tam nie trafi.';

  @override
  String get g71PourNoFit => 'Tam nie można przelać.';

  @override
  String get g71DeadEnd =>
      'Z tej pozycji nie da się wygrać — cofnij kilka ruchów.';

  @override
  String get g71AllSorted => 'Wszystkie probówki posortowane.';

  @override
  String get g71NoMoves => 'Brak ruchów — cofnij lub zacznij od nowa.';

  @override
  String get g71TapBallTarget => 'Teraz dotknij, gdzie ma trafić górna kulka.';

  @override
  String get g71TapPourTarget => 'Teraz dotknij, gdzie przelać.';

  @override
  String get g71TapTube =>
      'Dotknij probówki, potem tej, do której przenieść górny kolor.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Posortowane w $count ruchu',
      many: 'Posortowane w $count ruchach',
      few: 'Posortowane w $count ruchach',
      one: 'Posortowane w $count ruchu',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return 'Probówka $number z $count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'od dołu do góry: $colours';
  }

  @override
  String get g71Complete => 'gotowa';

  @override
  String get g72Objective =>
      'Przelewaj, poziom po poziomie, aż każda probówka będzie jednego koloru.';

  @override
  String get g72Rule3 =>
      'Każdy poziom to stała łamigłówka — najpierw sześć kolorów, na końcu dwanaście. Każdy da się rozwiązać.';

  @override
  String get g72Tip1 =>
      'Wcześnie zapełnij probówkę jednym kolorem: zrobi miejsce reszcie.';

  @override
  String get g72Tip2 =>
      'Użyj podpowiedzi, by sprawdzić, czy z pozycji da się wygrać.';

  @override
  String get g73Objective =>
      'Przenoś kulki, aż każda probówka będzie jednego koloru.';

  @override
  String get g73Rule1 =>
      'Dotknij probówki, potem tej, do której przenieść górną kulkę. Przenosi się jedna kulka.';

  @override
  String get g73Rule2 =>
      'Kulka może trafić na kulkę tego samego koloru albo do pustej probówki.';

  @override
  String get g73Tip1 =>
      'Po jednej kulce to więcej ruchów niż przelewanie — zaplanuj kolejność, zanim zapełnisz wolną probówkę.';

  @override
  String get g74Objective =>
      'Przeskakuj pionki, aż zostanie jeden — w środkowym otworze.';

  @override
  String get g74Rule1 =>
      'Dotknij pionka, potem pustego otworu dwa pola dalej: góra, dół, lewo, prawo. Przeskoczony pionek znika.';

  @override
  String get g74Rule2 =>
      'Gra kończy się, gdy brak skoków. Jeden pionek w środku to perfekcja; im mniej, tym lepiej.';

  @override
  String get g74Rule3 => '„Cofnij” cofa skok.';

  @override
  String get g74Tip1 => 'Oczyść ramiona krzyża przed środkiem.';

  @override
  String get g74Tip2 =>
      'Pionków utkniętych w rogu ramienia już się nie dosięgnie.';

  @override
  String get g74NoJump => 'Ten pionek nie ma skoku.';

  @override
  String get g74BadJump => 'Pionek skacze przez sąsiada do pustego otworu.';

  @override
  String get g74DeadEnd =>
      'Z tej pozycji nie da się skończyć — cofnij kilka skoków.';

  @override
  String get g74HintTimeout =>
      'Nie znaleziono na czas podpowiedzi. Cofnij i spróbuj ponownie.';

  @override
  String get g74Solved => 'Został jeden pionek, w otworze docelowym.';

  @override
  String get g74NotOnFinish =>
      'Został jeden pionek — ale nie w otworze docelowym.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Brak skoków. Zostało $count pionka.',
      many: 'Brak skoków. Zostało $count pionków.',
      few: 'Brak skoków. Zostały $count pionki.',
      one: 'Brak skoków. Został $count pionek.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'Dotknij podświetlonego otworu, by tam skoczyć.';

  @override
  String get g74TapPeg => 'Dotknij pionka, potem otworu, do którego skacze.';

  @override
  String get g74Pegs => 'Pionki';

  @override
  String get g74Jumps => 'Skoki';

  @override
  String g74LeftCount(Object count) {
    return 'Zostało: $count';
  }

  @override
  String get g74SolvedBang => 'Udało się!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zostało $count pionka',
      many: 'Zostało $count pionków',
      few: 'Zostały $count pionki',
      one: 'Został $count pionek',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'Ostatni pionek stoi w otworze docelowym.';

  @override
  String get g74UndoTryAnother => 'Cofnij, by spróbować inaczej.';

  @override
  String get g74NextPattern => 'Następny wzór';

  @override
  String get g74PatternPrevious => 'Poprzedni wzór';

  @override
  String get g74PatternNext => 'Następny wzór';

  @override
  String get g74Peg => 'pionek';

  @override
  String get g74FinishHole => 'otwór docelowy';

  @override
  String get g74CanLand => 'można tu skoczyć';

  @override
  String get g75Objective =>
      'Oczyść każdy wzór do jednego pionka w środku rombu.';

  @override
  String get g75Rule2 =>
      'Każdy poziom ma inny wzór startowy. Otwór w pierścieniu to miejsce ostatniego pionka.';

  @override
  String get g75Rule3 => '„Cofnij” cofa skok. Każdy wzór da się rozwiązać.';

  @override
  String get g75Tip1 =>
      'Pracuj od zewnątrz: pionki daleko od środka najtrudniej sprowadzić z powrotem.';

  @override
  String get g75Tip2 =>
      'Podpowiedź powie też, gdy pozycji nie da się już skończyć.';

  @override
  String get g75Cross => 'Krzyż';

  @override
  String get g75LowCross => 'Niski krzyż';

  @override
  String get g75LongCross => 'Długi krzyż';

  @override
  String get g75Plus => 'Plus';

  @override
  String get g75Tee => 'Teownik';

  @override
  String get g75Arrow => 'Strzała';

  @override
  String get g75Fountain => 'Fontanna';

  @override
  String get g75Ring => 'Ring';

  @override
  String get g75Pyramid => 'Piramida';

  @override
  String get g75Hourglass => 'Klepsydra';

  @override
  String get g75Window => 'Okno';

  @override
  String get g75Diamond => 'Romb';

  @override
  String get g75Square => 'Kwadrat';

  @override
  String get g76Objective =>
      'Odsuń inne auta, by czerwone mogło wyjechać wyjściem po prawej.';

  @override
  String get g76Rule1 => 'Auta jadą tylko w przód i w tył, po swoim pasie.';

  @override
  String get g76Rule2 =>
      'Przeciągnij auto lub dotknij go, a potem pola na jego pasie.';

  @override
  String get g76Rule3 =>
      'Ruch to jedno przesunięcie, bez względu na długość. Par to najmniejsza liczba ruchów na poziomie.';

  @override
  String get g76Tip1 =>
      'Myśl od końca: co musi ruszyć, zanim ruszy auto blokujące czerwone?';

  @override
  String get g76Tip2 =>
      'Podpowiedź zawsze daje pierwszy ruch najkrótszego rozwiązania.';

  @override
  String get g76CarBlocked =>
      'To auto ma zablokowany przód. Cofnij je lub oczyść drogę.';

  @override
  String get g76BlockNoSlide => 'Ten klocek tam nie wjedzie.';

  @override
  String get g76WayOut => 'Droga do wyjazdu wolna!';

  @override
  String get g76LotEmpty => 'Parking jest pusty!';

  @override
  String get g76DragCar =>
      'Przeciągnij auto po pasie lub dotknij go, a potem pola.';

  @override
  String get g76DragBlock =>
      'Przeciągnij klocek po pasie lub dotknij go, a potem pola.';

  @override
  String get g76TapLane => 'Dotknij pola na jego pasie, by je tam przesunąć.';

  @override
  String g76TapCar(Object count) {
    return 'Dotknij auta, by ruszyło w przód, lub przeciągnij. Zostało: $count.';
  }

  @override
  String get g76FacingRight => 'przodem w prawo';

  @override
  String get g76FacingLeft => 'przodem w lewo';

  @override
  String get g76FacingDown => 'przodem w dół';

  @override
  String get g76FacingUp => 'przodem w górę';

  @override
  String get g76LyingAcross => 'w poziomie';

  @override
  String get g76StandingUp => 'w pionie';

  @override
  String g76Target(Object letter) {
    return 'Cel $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'Pojazd $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'od wiersza $row1, kolumny $col1 do wiersza $row2, kolumny $col2';
  }

  @override
  String get g77Objective =>
      'Przesuwaj drewniane klocki, aż czerwony wyjedzie przez lukę po prawej.';

  @override
  String get g77Rule1 =>
      'Długie klocki jeżdżą w lewo i prawo, wysokie w górę i w dół.';

  @override
  String get g77Rule2 =>
      'Przeciągnij klocek lub dotknij go, a potem pola na jego torze.';

  @override
  String get g77Rule3 =>
      'Ruch to jedno przesunięcie, bez względu na długość. Par to najmniejsza liczba ruchów na poziomie.';

  @override
  String get g77Tip1 =>
      'Znajdź klocek na drodze czerwonego, a potem sprawdź, co blokuje jego.';

  @override
  String get g77Tip2 =>
      'Trzydzieści poziomów, od dwóch ruchów do dwudziestu pięciu.';

  @override
  String get g78Objective => 'Wyprowadź wszystkie auta z parkingu.';

  @override
  String get g78Rule1 =>
      'Auto wyjeżdża przodem — tam, gdzie świecą reflektory — gdy nic nie stoi na drodze do krawędzi.';

  @override
  String get g78Rule2 =>
      'Dotknij auta, by jechało w przód jak najdalej, a przy wolnej drodze wyjechało. Przeciągnij, by cofnąć lub przesunąć po pasie.';

  @override
  String get g78Rule3 =>
      'Ruch to jeden przejazd lub przesunięcie. Par to najmniejsza liczba ruchów na poziomie.';

  @override
  String get g78Tip1 =>
      'Auto z zablokowanym przodem może musieć cofnąć, by przepuścić poprzeczne.';

  @override
  String get g78Tip2 =>
      'Auta z wolnym pasem przed sobą zawsze mogą wyjechać pierwsze.';

  @override
  String get g79Objective =>
      'Ułóż i obróć elementy tak, by każda para stykających się krawędzi pasowała, a gładkie były na zewnątrz.';

  @override
  String get g79Rule1 => 'Dotknij elementu, by obrócić go o ćwierć w prawo.';

  @override
  String get g79Rule2 =>
      'Przeciągnij element na inny, by je zamienić — lub przytrzymaj i dotknij celu.';

  @override
  String get g79Rule3 => 'Krawędzie pasują, gdy mają ten sam kolor i symbol.';

  @override
  String get g79Tip1 =>
      'Elementy z dwiema gładkimi krawędziami to rogi; z jedną — boki.';

  @override
  String get g79Tip2 => 'Najpierw ułóż brzeg, potem idź do środka.';

  @override
  String get g79RedCircle => 'czerwone koło';

  @override
  String get g79BlueTriangle => 'niebieski trójkąt';

  @override
  String get g79YellowSquare => 'żółty kwadrat';

  @override
  String get g79GreenDiamond => 'zielony romb';

  @override
  String get g79Flat => 'gładka';

  @override
  String get g79AllMatch => 'Wszystkie krawędzie pasują.';

  @override
  String get g79TapWhere => 'Dotknij, gdzie ma trafić ten element.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count krawędzi nie pasuje.',
      many: '$count krawędzi nie pasuje.',
      few: '$count krawędzie nie pasują.',
      one: '$count krawędź nie pasuje.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wzorzystej krawędzi jest na brzegu.',
      many: '$count wzorzystych krawędzi jest na brzegu.',
      few: '$count wzorzyste krawędzie są na brzegu.',
      one: '$count wzorzysta krawędź jest na brzegu.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'Dotknij, by obrócić, przeciągnij, by zamienić.';

  @override
  String get g79HideMismatches => 'Ukryj niepasujące';

  @override
  String get g79ShowMismatches => 'Pokaż niepasujące';

  @override
  String get g79PlacePiece => 'Połóż element';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'element: góra $north, prawa $east, dół $south, lewa $west';
  }

  @override
  String get g79PickedUp => 'podniesiony';

  @override
  String get g80Objective =>
      'Ustaw lustra tak, by laser przeszedł przez wszystkie cele.';

  @override
  String get g80Rule1 =>
      'Dotknij pustego pola, by postawić lustro; drugi raz, by je obrócić, trzeci, by zabrać.';

  @override
  String get g80Rule2 =>
      'Każdy poziom daje dokładnie tyle luster, ile trzeba — nie więcej.';

  @override
  String get g80Rule3 =>
      'Ściany zatrzymują wiązkę. Szare lustra są na stałe. Cele ją przepuszczają.';

  @override
  String get g80Tip1 => 'Śledź wiązkę wstecz od ostatniego celu.';

  @override
  String get g80Tip2 => 'Stałe lustro może zaoszczędzić jedno twoje.';

  @override
  String get g80NoMirrors => 'Brak luster — przenieś któreś z postawionych.';

  @override
  String get g80AllLit => 'Wszystkie cele świecą.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: 'Świeci $lit z $all celu.',
      many: 'Świeci $lit z $all celów.',
      few: 'Świeci $lit z $all celów.',
      one: 'Świeci $lit z $all celu.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'Lustra';

  @override
  String get g80Lit => 'Świeci';

  @override
  String get g80Target => 'cel';

  @override
  String get g80TargetLit => 'świeci';

  @override
  String get g80YourMirror => 'twoje lustro';

  @override
  String get g80FixedMirror => 'stałe lustro';

  @override
  String get commonRestartPuzzle => 'Zacznij tę łamigłówkę od nowa';

  @override
  String commonRowNumber(Object number) {
    return 'Wiersz $number';
  }

  @override
  String get commonColorAmber => 'Bursztyn';

  @override
  String get g81Objective =>
      'Znajdź lustra ukryte w skrzynce, używając jak najmniej laserów.';

  @override
  String get g81Rule1 =>
      'Dotknij otworu na brzegu, by wystrzelić laser. Wejście i wyjście dostają ten sam numer.';

  @override
  String get g81Rule2 =>
      'Dotknij pola, by zaznaczyć lustro: / potem \\ potem nic.';

  @override
  String get g81Rule3 =>
      'Naciśnij „Sprawdź”, gdy masz je wszystkie. Masz rację, jeśli każdy laser wyszedłby z twojej skrzynki tak jak z prawdziwej. Błędne sprawdzenie kosztuje 5.';

  @override
  String get g81Tip1 =>
      'Laser wychodzący naprzeciw wejścia nie trafił na żadne lustro.';

  @override
  String get g81Tip2 =>
      'Wynik to liczba strzałów plus błędne sprawdzenia — im mniej, tym lepiej.';

  @override
  String get g81Top => 'góra';

  @override
  String get g81Right => 'prawo';

  @override
  String get g81Bottom => 'dół';

  @override
  String get g81Left => 'lewo';

  @override
  String get g81AlreadyFired =>
      'Już wystrzelony — ten laser powiedział wszystko.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jeszcze nie: $count lasera wyszłoby inaczej. Koszt: $cost.',
      many: 'Jeszcze nie: $count laserów wyszłoby inaczej. Koszt: $cost.',
      few: 'Jeszcze nie: $count lasery wyszłyby inaczej. Koszt: $cost.',
      one: 'Jeszcze nie: $count laser wyszedłby inaczej. Koszt: $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'Wszystkie znalezione.';

  @override
  String get g81TapPort => 'Dotknij otworu na brzegu, by wystrzelić laser.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return 'Zaznaczone lustra: $marked z $total.';
  }

  @override
  String get g81RestartBox => 'Zacznij skrzynkę od nowa';

  @override
  String get g81Lasers => 'Lasery';

  @override
  String g81FoundScore(Object score) {
    return 'Znalezione, wynik: $score';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lasera',
      many: '$count laserów',
      few: '$count lasery',
      one: '$count laser',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count błędnego sprawdzenia',
      many: '$count błędnych sprawdzeń',
      few: '$count błędne sprawdzenia',
      one: '$count błędne sprawdzenie',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'Nowa skrzynka';

  @override
  String get commonCheck => 'Sprawdź';

  @override
  String get g81ShowMirror => 'Pokaż lustro';

  @override
  String g81Port(Object side, Object number) {
    return 'Otwór $side $number';
  }

  @override
  String get g81Fire => 'strzelaj';

  @override
  String g81Shot(Object label) {
    return 'strzał $label';
  }

  @override
  String get g81Mirror => 'lustro';

  @override
  String get g81Marked => 'zaznaczone';

  @override
  String get g82Objective =>
      'Skreślaj liczby tak, by pozostałe w każdym wierszu i kolumnie dawały sumę obok — bez powtórek w linii.';

  @override
  String get g82Rule1 =>
      'Dotknij liczby, by ją skreślić; dotknij ponownie, by ją przywrócić.';

  @override
  String get g82Rule2 => 'Przytrzymaj liczbę, by zakreślić ją jako pewną.';

  @override
  String get g82Rule3 =>
      'Liczba po prawej to cel wiersza, a pod spodem — kolumny. Każda łamigłówka ma jedno rozwiązanie.';

  @override
  String get g82Tip1 =>
      'Dwie równe cyfry w wierszu: co najmniej jedna musi odpaść.';

  @override
  String get g82Tip2 =>
      'Wiersz, którego suma równa się wskazówce, zachowuje wszystko.';

  @override
  String get g82AllMet => 'Wszystkie sumy się zgadzają, bez powtórek.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count liczby powtarza się w gotowym wierszu lub kolumnie.',
      many: '$count liczb powtarza się w gotowym wierszu lub kolumnie.',
      few: '$count liczby powtarzają się w gotowym wierszu lub kolumnie.',
      one: '$count liczba powtarza się w gotowym wierszu lub kolumnie.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return 'Zgodne sumy: $met z $total.';
  }

  @override
  String get g82HideRepeats => 'Ukryj powtórki';

  @override
  String get g82ShowRepeats => 'Pokaż powtórki';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, cel $target, teraz $sum';
  }

  @override
  String get g82CrossedOut => 'skreślone';

  @override
  String get g82Circled => 'w kółku';

  @override
  String get g82RepeatsLine => 'powtórka w gotowej linii';

  @override
  String get g83Objective =>
      'Wypełnij siatkę tak, by każdy wiersz, kolumna i obramowany obszar miały każdą cyfrę raz.';

  @override
  String get g83Rule1 =>
      'Obszary są nieregularne: każdy ma grubą ramkę i tyle pól, ile wynosi szerokość siatki.';

  @override
  String get g83Rule2 =>
      'Dotknij pola, potem cyfry. Cyfry łamiące regułę stają się czerwone.';

  @override
  String get g83Rule3 => 'Każda łamigłówka ma dokładnie jedno rozwiązanie.';

  @override
  String get g83Tip1 =>
      'Obszary wybrzuszające się w wiersz lub kolumnę potrafią przypiąć cyfrę do reszty rzędu poza nimi.';

  @override
  String get g83ClearDigits => 'Usuń moje cyfry';

  @override
  String get g83Empty => 'Puste';

  @override
  String get g83Dealing => 'Tworzenie łamigłówki…';

  @override
  String g83InCage(Object count, Object sum) {
    return 'w klatce o sumie $sum, liczba pól: $count';
  }

  @override
  String g83ArrowCircle(Object count) {
    return 'kółko strzałki, liczba pól: $count';
  }

  @override
  String get g83OnArrow => 'na strzałce';

  @override
  String get g84Objective =>
      'Wypełnij siatkę tak, by wiersze, kolumny i kwadraty miały każdą cyfrę raz, a cyfry na strzałce dawały cyfrę w kółku.';

  @override
  String get g84Rule1 =>
      'Strzałka zaczyna się w kółku. Pola na niej sumują się do cyfry w kółku; mogą się powtarzać poza wspólnym wierszem, kolumną i kwadratem.';

  @override
  String get g84Tip1 =>
      'Cyfra w kółku jest zawsze większa niż każda pojedyncza na strzałce.';

  @override
  String get g84Tip2 =>
      'Strzałka z dwóch pól w siatce 1–9 nigdy nie ma w kółku 1 ani 2.';

  @override
  String get g85Objective =>
      'Wypełnij siatkę tak, by wiersze, kolumny i kwadraty miały każdą cyfrę raz, a cyfry w klatce dawały liczbę w jej rogu.';

  @override
  String get g85Rule1 => 'Cyfry w klatce się nie powtarzają.';

  @override
  String get g85Rule3 =>
      'Każda łamigłówka ma jedno rozwiązanie, często bez podanych cyfr.';

  @override
  String get g85Tip1 =>
      'Każdy wiersz, kolumna i kwadrat daje tę samą sumę: 21 na 6×6, 45 na 9×9.';

  @override
  String get g85Tip2 => 'Klatka z dwóch pól o sumie 3 to tylko 1 i 2.';

  @override
  String get g86Objective =>
      'Ustaw N hetmanów na planszy N×N tak, by żadni dwaj nie dzielili wiersza, kolumny ani przekątnej — potem znajdź resztę sposobów.';

  @override
  String get g86Rule1 =>
      'Dotknij pola, by postawić hetmana; dotknij ponownie, by go zdjąć.';

  @override
  String get g86Rule2 =>
      'Atakujący się hetmani świecą na czerwono. Zacienione pola są atakowane.';

  @override
  String get g86Rule3 =>
      'Każdy rozmiar ma stałą liczbę rozwiązań: 2 na 4×4, 92 na 8×8. Każde znalezione jest zapisywane.';

  @override
  String get g86Tip1 =>
      'Jeden hetman na wiersz i kolumnę — zacznij od górnego wiersza.';

  @override
  String get g86Tip2 => 'Hetman w rogu blokuje całą przekątną.';

  @override
  String get g86HintSolved =>
      'Rozwiązane z podpowiedzią — nie trafia do kolekcji.';

  @override
  String get g86FoundBefore =>
      'To rozwiązanie już masz. Wyczyść planszę i szukaj innego.';

  @override
  String get g86NoAnswer =>
      'Żadne rozwiązanie ich nie zachowa — zdejmij jednego.';

  @override
  String get g86NoAttack => 'Żaden hetman nie atakuje innego.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hetmana jest atakowane.',
      many: '$count hetmanów jest atakowanych.',
      few: '$count hetmany są atakowane.',
      one: '$count hetman jest atakowany.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zostało $count hetmana do ustawienia.',
      many: 'Zostało $count hetmanów do ustawienia.',
      few: 'Zostały $count hetmany do ustawienia.',
      one: 'Został $count hetman do ustawienia.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'Ukryj atakowane pola';

  @override
  String get g86ShowAttacked => 'Pokaż atakowane pola';

  @override
  String get g86Queens => 'Hetmany';

  @override
  String get g86NewAnswer => 'Nowe rozwiązanie!';

  @override
  String g86AllFound(Object total, Object size) {
    return 'Masz wszystkie rozwiązania ($total) dla $size×$size.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return 'Znalezione: $found z $total dla $size×$size.';
  }

  @override
  String get g86FindAnother => 'Szukaj dalej';

  @override
  String get g86Clear => 'Wyczyść';

  @override
  String get g86Queen => 'hetman';

  @override
  String get g86UnderAttackState => 'atakowany';

  @override
  String get g86Attacked => 'atakowane';

  @override
  String get g87Objective =>
      'Przesuwaj skoczka tak, by stanął na każdym polu planszy dokładnie raz.';

  @override
  String get g87Rule1 =>
      'Dotknij pola, by postawić skoczka na start. Na 5×5 trasę zaczniesz tylko z oznaczonych pól.';

  @override
  String get g87Rule2 =>
      'Potem dotknij podświetlonego pola: skoczek idzie dwa pola w jedną stronę i jedno w drugą.';

  @override
  String get g87Rule3 =>
      '„Cofnij” cofa ruch. Liczba pokazuje, kiedy pole odwiedzono.';

  @override
  String get g87Tip1 =>
      'Najpierw odwiedzaj pola z małą liczbą wyjść — rogi i brzegi.';

  @override
  String get g87Tip2 =>
      'Idąc zawsze na pole z najmniejszą liczbą dalszych ruchów, prawie zawsze znajdziesz trasę.';

  @override
  String get g87NoStart => 'Stąd nie ma trasy — wybierz oznaczone pole.';

  @override
  String get g87BadMove =>
      'Skoczek idzie dwa pola w jedną stronę i jedno w drugą, na jeszcze nieodwiedzone pole.';

  @override
  String get g87TapMarked => 'Dotknij oznaczonego pola, by zacząć.';

  @override
  String get g87NoTourQuick => 'Nie znaleziono szybko trasy — spróbuj cofnąć.';

  @override
  String get g87NoTourFinish =>
      'Stąd nie da się dokończyć trasy — cofnij kilka ruchów.';

  @override
  String get g87AllVisited => 'Wszystkie pola odwiedzone!';

  @override
  String get g87TapPlace => 'Dotknij pola, by postawić skoczka.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Brak ruchów po $count pola — cofnij i spróbuj inaczej.',
      many: 'Brak ruchów po $count polach — cofnij i spróbuj inaczej.',
      few: 'Brak ruchów po $count polach — cofnij i spróbuj inaczej.',
      one: 'Brak ruchów po $count polu — cofnij i spróbuj inaczej.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zostało $count pola.',
      many: 'Zostało $count pól.',
      few: 'Zostały $count pola.',
      one: 'Zostało $count pole.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'Odwiedzone';

  @override
  String get g87FullTour => 'Pełna trasa!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Utknięcie po $count pola',
      many: 'Utknięcie po $count polach',
      few: 'Utknięcie po $count polach',
      one: 'Utknięcie po $count polu',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'Wszystkie pola ($count), każde raz.';
  }

  @override
  String get g87UndoAnother => 'Cofnij, by znaleźć inną drogę.';

  @override
  String g87Knight(Object move) {
    return 'skoczek, ruch $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'odwiedzone w ruchu $move';
  }

  @override
  String get g87NotVisited => 'nieodwiedzone';

  @override
  String get g87CanJump => 'skoczek może tu skoczyć';

  @override
  String get g87CanStart => 'tu można zacząć trasę';

  @override
  String get g88Objective =>
      'Pokoloruj wszystkie kraje tak, by żadne dwa graniczące nie miały tego samego koloru.';

  @override
  String get g88Rule1 =>
      'Wybierz kolor poniżej i dotknij kraju, by go wypełnić. Dotknij tym samym kolorem lub użyj gumki, by wyczyścić.';

  @override
  String get g88Rule2 =>
      'Kraje stykające się tylko rogiem nie mają wspólnej granicy.';

  @override
  String get g88Rule3 =>
      'Kraje z kropką są już pokolorowane i nie można ich zmienić. Dzięki nim rozwiązanie jest tylko jedno.';

  @override
  String get g88Rule4 =>
      'Granica między krajami tego samego koloru robi się czerwona.';

  @override
  String get g88Tip1 =>
      'Szukaj kraju, którego sąsiedzi mają już trzy kolory: dostaje czwarty.';

  @override
  String get g88Tip2 =>
      'Każdy kolor ma własny znak, więc da się je odróżnić bez widzenia barw.';

  @override
  String g88ColouredIn(Object time) {
    return 'Pokolorowane w czasie $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kraju',
      many: '$count krajów',
      few: '$count kraje',
      one: '$count kraj',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'Nowa mapa';

  @override
  String get g88AllColoured => 'Wszystkie kraje pokolorowane!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kraju koliduje z sąsiadem.',
      many: '$count krajów koliduje z sąsiadem.',
      few: '$count kraje kolidują z sąsiadem.',
      one: '$count kraj koliduje z sąsiadem.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'Wybierz kolor i dotknij kraju.';

  @override
  String g88Paint(Object colour) {
    return 'Maluj: $colour';
  }

  @override
  String get g88Eraser => 'Gumka';

  @override
  String g88Country(Object number) {
    return 'Kraj $number';
  }

  @override
  String get g88Uncoloured => 'bez koloru';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'graniczy z $count kraju',
      many: 'graniczy z $count krajami',
      few: 'graniczy z $count krajami',
      one: 'graniczy z $count krajem',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'ten sam kolor co sąsiad';

  @override
  String get g89Objective =>
      'Przejedź po każdej linii dokładnie raz, nie odrywając rysika.';

  @override
  String get g89Rule1 =>
      'Dotknij kropki, by przyłożyć rysik, i ciągnij po liniach — lub dotykaj po kolei kropek w pierścieniu.';

  @override
  String get g89Rule2 =>
      'Każdą linię rysuje się tylko raz. „Cofnij” usuwa ostatnią.';

  @override
  String get g89Rule3 =>
      'Gdy pozostałych linii nie da się już narysować, dowiesz się od razu.';

  @override
  String get g89Tip1 =>
      'Policz linie przy kropkach. Jeśli dwie mają nieparzystą liczbę, zacznij od jednej z nich — skończysz w drugiej.';

  @override
  String get g89Tip2 =>
      'Unikaj przejścia linią, która jest jedyną drogą powrotną do nienarysowanych.';

  @override
  String get g89AllDrawn => 'Wszystkie linie narysowane!';

  @override
  String get g89TouchDot => 'Dotknij kropki, by przyłożyć rysik.';

  @override
  String get g89Stuck => 'Z tej kropki nie ma linii — cofnij.';

  @override
  String get g89CannotFinish =>
      'Pozostałych linii nie da się już narysować — cofnij.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zostało $count linii.',
      many: 'Zostało $count linii.',
      few: 'Zostały $count linie.',
      one: 'Została $count linia.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'Zacznij rysunek od nowa';

  @override
  String get g89Lines => 'Linie';

  @override
  String g89DrawnIn(Object time) {
    return 'Narysowane w czasie $time';
  }

  @override
  String get g89NewDrawing => 'Nowy rysunek';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linii',
      many: '$count linii',
      few: '$count linie',
      one: '$count linia',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return 'Kropka $number';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Zostało $left z $total linii',
      many: 'Zostało $left z $total linii',
      few: 'Zostało $left z $total linii',
      one: 'Zostało $left z $total linii',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'tu jest rysik';

  @override
  String get g89CanDraw => 'można tu rysować';

  @override
  String get g90Objective =>
      'Znajduj trójki, aż skończy się talia, jak najszybciej.';

  @override
  String get g90Rule1 =>
      'Każda karta ma cztery cechy: liczbę znaków, ich kolor, kształt i wypełnienie.';

  @override
  String get g90Rule2 =>
      'Trzy karty to trójka, gdy każda cecha jest na wszystkich taka sama albo na każdej inna.';

  @override
  String get g90Rule3 =>
      'Dotknij trzech kart. Trójka znika i jest zastępowana; jeśli to nie ona, dowiesz się, która cecha zawodzi.';

  @override
  String get g90Rule4 => 'Gdy na stole nie ma trójki, dochodzą trzy karty.';

  @override
  String get g90Tip1 =>
      'Do dowolnych dwóch kart pasuje dokładnie jedna trzecia. Weź dwie, wywnioskuj ją i poszukaj.';

  @override
  String get g90Tip2 =>
      'Podpowiedź wskazuje dwie karty z trójki, ale wtedy czas nie jest zapisywany.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count koła',
      many: '$count kół',
      few: '$count koła',
      one: '$count koło',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trójkąta',
      many: '$count trójkątów',
      few: '$count trójkąty',
      one: '$count trójkąt',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kwadratu',
      many: '$count kwadratów',
      few: '$count kwadraty',
      one: '$count kwadrat',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'niebieski';

  @override
  String get g90Amber => 'bursztyn';

  @override
  String get g90Pink => 'różowy';

  @override
  String get g90Solid => 'pełne';

  @override
  String get g90Striped => 'w paski';

  @override
  String get g90Outlined => 'sam kontur';

  @override
  String get g90FeatCount => 'liczba';

  @override
  String get g90FeatColour => 'kolor';

  @override
  String get g90FeatShape => 'kształt';

  @override
  String get g90FeatFill => 'wypełnienie';

  @override
  String g90NotTriple(Object features) {
    return 'To nie trójka — ani wszystkie takie same, ani wszystkie różne: $features.';
  }

  @override
  String get g90Triple => 'Trójka!';

  @override
  String get g90CardsAdded => 'Brak trójki na stole — dodano 3 karty.';

  @override
  String get g90HintPicked => 'Dwie karty z trójki wybrane — znajdź trzecią.';

  @override
  String g90DeckCleared(Object time) {
    return 'Talia oczyszczona w czasie $time';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trójki',
      many: '$count trójek',
      few: '$count trójki',
      one: '$count trójka',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pomyłki',
      many: '$count pomyłek',
      few: '$count pomyłki',
      one: '$count pomyłka',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'Talia: $deck  ·  Pomyłki: $misses';
  }

  @override
  String get g90TapThree => 'Dotknij trzech kart tworzących trójkę.';

  @override
  String g90Card(Object number) {
    return 'Karta $number';
  }

  @override
  String get commonPicked => 'wybrane';

  @override
  String get g93Objective =>
      'Odkryj regułę stojącą za pięcioma liczbami i podaj szóstą.';

  @override
  String get g93Rule1 =>
      'Wpisz odpowiedź na klawiaturze i naciśnij „Sprawdź”. Masz dwie próby.';

  @override
  String get g93Rule2 =>
      'Każde pytanie ma jedną odpowiedź wśród 50 rodzajów ciągów, które zna gra; regułę zobaczysz potem.';

  @override
  String get g93Rule3 =>
      'Dobre odpowiedzi pod rząd budują serię. Błąd, poddanie się lub pominięcie ją kończą; dobra odpowiedź po podpowiedzi ją zachowuje, ale nie wydłuża.';

  @override
  String get g93Tip1 =>
      'Patrz na różnice między liczbami. Jeśli się zmieniają, sprawdź różnice między różnicami.';

  @override
  String get g93Tip2 =>
      'Gdy liczby rosną bardzo szybko, spróbuj dzielić każdą przez poprzednią.';

  @override
  String get g93Tip3 => '„Podpowiedź” pokaże różnice.';

  @override
  String g93NotValue(Object value) {
    return 'Nie $value — jeszcze jedna próba.';
  }

  @override
  String get g93Tries => 'Próby';

  @override
  String g93SeqLabel(Object terms) {
    return 'Ciąg $terms, a potem?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'Twoja odpowiedź: $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'Różnice: $gaps';
  }

  @override
  String get g93NextSequence => 'Następny ciąg';

  @override
  String get g93GiveUp => 'Poddaję';

  @override
  String get g93RightHint => 'Dobrze — z podpowiedzią.';

  @override
  String g93AnswerIs(Object answer) {
    return 'Odpowiedź to $answer.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'Dodawaj $a za każdym razem.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'Odejmuj $a za każdym razem.';
  }

  @override
  String get g93SeqDoubleEach => 'Za każdym razem ×2.';

  @override
  String get g93SeqTriple => 'Za każdym razem ×3.';

  @override
  String get g93SeqTimesTen => 'Za każdym razem ×10.';

  @override
  String get g93SeqHalve => 'Za każdym razem ÷2.';

  @override
  String get g93SeqSquares => 'Kwadraty: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'Dodawaj na przemian $a i $b.';
  }

  @override
  String get g93SeqEachTwice => 'Każda liczba dwa razy, rosnąco.';

  @override
  String get g93SeqTriangles =>
      'Liczby trójkątne: dodajesz za każdym razem o jeden więcej.';

  @override
  String get g93SeqCubes => 'Sześciany: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'Dodaj dwie poprzednie liczby.';

  @override
  String get g93SeqTimesFour => 'Za każdym razem ×4.';

  @override
  String get g93SeqTimesFive => 'Za każdym razem ×5.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return 'Dodaj $a, potem $b, potem $c: skok rośnie o 1.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return 'Dodaj $a, potem $b, potem $c: skok rośnie o $k.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'Kwadraty plus $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'Kwadraty minus 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'Podwój, potem dodaj $a.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'Podwój, potem odejmij $a.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return 'Pomnóż przez 3, potem odejmij $a.';
  }

  @override
  String get g93SeqPrimes => 'Liczby pierwsze.';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2, 2 × 3, 3 × 4 i tak dalej.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return 'Dodaj $a, potem $b, potem $c: skok się podwaja.';
  }

  @override
  String get g93SeqOddSquares => 'Kwadraty liczb nieparzystych.';

  @override
  String get g93SeqSquaresDown => 'Kwadraty, malejąco.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'Na przemian dodaj $a i odejmij $b.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'Dwa ciągi na zmianę: jeden dodaje $a, drugi $b.';
  }

  @override
  String get g93SeqPowersMinusOne =>
      'O jeden mniej niż 2, 4, 8, 16 i tak dalej.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'Na przemian podwój i dodaj $a.';
  }

  @override
  String get g93SeqTimesOneMore =>
      'Mnóż przez 2, potem 3, potem 4 i tak dalej.';

  @override
  String get g93SeqAddThreeBefore => 'Dodaj trzy poprzednie liczby.';

  @override
  String get g93SeqDoubleAddBefore => 'Podwój ostatnią i dodaj poprzednią.';

  @override
  String get g93SeqStepsSquares => 'Dodaj 1, potem 4, 9, 16: kwadraty.';

  @override
  String get g93SeqStepsPrimes => 'Dodaj 2, potem 3, 5, 7: liczby pierwsze.';

  @override
  String get g93SeqTetrahedral =>
      'Dodawaj kolejne liczby trójkątne 1, 3, 6, 10 …';

  @override
  String get g93SeqCubesPlusOne => 'Sześciany plus 1.';

  @override
  String get g93SeqCentredSquares => 'Dodaj 4, potem 8, 12: skok rośnie o 4.';

  @override
  String get g93SeqPowersPlusN => '2ⁿ + n: potęga dwójki plus numer miejsca.';

  @override
  String get g93SeqCollatz =>
      'Parzystą liczbę dziel na pół; nieparzystą ×3 i dodaj 1.';

  @override
  String get g93SeqAddDigits => 'Dodaj do liczby sumę jej własnych cyfr.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'Dopisz na końcu jeszcze jedną cyfrę $a.';
  }

  @override
  String get g93SeqNextDigit => 'Dopisz na końcu następną cyfrę.';

  @override
  String get g93SeqTimesMinusTwo => 'Za każdym razem ×(−2).';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return 'Odejmij $a, potem $b, potem $c: za każdym razem o jeden więcej.';
  }

  @override
  String get g93SeqDivideThree => 'Za każdym razem ÷3.';

  @override
  String get g93SeqTimesTwoThree => 'Na przemian ×2 i ×3.';

  @override
  String get g93SeqPrimeSquares => 'Kwadraty liczb pierwszych.';

  @override
  String get g93SeqSumBefore => 'Każda liczba to suma wszystkich poprzednich.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'Na przemian dodaj $a i podwój.';
  }

  @override
  String get commonOpAdd => 'Dodaj';

  @override
  String get commonOpSubtract => 'Odejmij';

  @override
  String get commonOpMultiply => 'Pomnóż';

  @override
  String get commonOpDivide => 'Podziel';

  @override
  String commonPlace(Object number) {
    return 'Wstaw $number';
  }

  @override
  String get commonUsed => 'użyte';

  @override
  String commonMadeFrom(Object expression) {
    return 'powstało z $expression';
  }

  @override
  String get commonRound => 'Runda';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punktu',
      many: '$count punktów',
      few: '$count punkty',
      one: '$count punkt',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'Następna runda';

  @override
  String get commonRight => 'Dobrze!';

  @override
  String get commonMinus => 'Minus';

  @override
  String get commonLives => 'Życia';

  @override
  String get commonOutOfLives => 'Brak żyć';

  @override
  String commonRightCount(Object count) {
    return 'Trafione: $count';
  }

  @override
  String get commonNewRun => 'Nowe podejście';

  @override
  String get commonYourPick => 'twój wybór';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekundy',
      many: '$count sekund',
      few: '$count sekundy',
      one: '$count sekunda',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'Użyj wszystkich czterech liczb, każdej raz, ze znakami + − × ÷, by otrzymać 24.';

  @override
  String get g91Rule1 =>
      'Dotknij liczby, działania i drugiej liczby: obie zamienią się w wynik na miejscu drugiej.';

  @override
  String get g91Rule2 =>
      'Powtarzaj, aż zostanie jedna liczba. Jeśli to 24, wygrywasz.';

  @override
  String get g91Rule3 => 'Dzielenie jest dokładne — ułamki jak 8/3 zostają.';

  @override
  String get g91Rule4 => '„Cofnij” cofa krok. Każde rozdanie da się rozwiązać.';

  @override
  String get g91Rule5 =>
      'Rozwiązuj rozdania pod rząd, by zbudować serię. Podpowiedź, odpowiedź lub pominięcie ją kończą.';

  @override
  String get g91Tip1 =>
      'Szukaj dwóch liczb, które dają 24 — 3 i 8, 4 i 6, 2 i 12 — i spróbuj zbudować jedną z reszty.';

  @override
  String get g91Tip2 =>
      'Trudne rozdania wymagają ułamka po drodze lub mają bardzo mało rozwiązań.';

  @override
  String get g91DivZero => 'Nie można dzielić przez zero.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'To daje $value, nie 24 — cofnij i spróbuj ponownie.';
  }

  @override
  String get g91NoLonger => 'Z tych liczb nie da się już zrobić 24 — cofnij.';

  @override
  String g91NextStep(Object step) {
    return 'Następny krok: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression — z pomocą';
  }

  @override
  String get g91NextDeal => 'Następne';

  @override
  String get g91OneAnswer => 'Jedno wyjście';

  @override
  String get g91TapNumber => 'Dotknij liczby.';

  @override
  String get g91NowOperation => 'Teraz działanie — albo inna liczba.';

  @override
  String get g91NowSecond => 'Teraz druga liczba.';

  @override
  String get g91Answer => 'Odpowiedź';

  @override
  String get g92Objective =>
      'Łącz sześć liczb znakami + − × ÷, by podejść jak najbliżej celu.';

  @override
  String get g92Rule2 =>
      'Każdy krok musi dać liczbę całkowitą większą od zera. Nie trzeba użyć wszystkich liczb.';

  @override
  String get g92Rule3 =>
      'Trafienie w cel kończy rundę. W przeciwnym razie naciśnij „Gotowe”: liczy się twoja najbliższa liczba.';

  @override
  String get g92Rule4 =>
      'Dokładnie to 10 pkt, do 5 różnicy 7, do 10 różnicy 5. Gra to pięć rund; każdy cel da się uzyskać dokładnie.';

  @override
  String get g92Tip1 =>
      'Najpierw zbliż się dużymi liczbami, a potem popraw różnicę małymi.';

  @override
  String get g92Tip2 =>
      'Mnożenie przez małą liczbę i dodanie lub odjęcie innej to zwykła droga.';

  @override
  String get g92SubOrder =>
      'Odejmuj mniejszą od większej — wynik musi być większy od zera.';

  @override
  String get g92NotExact => 'To się nie dzieli bez reszty.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'Dokładnie! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'Najbliżej: $value, różnica $off. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'Jeden sposób: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'Rundy: $scores (z $max)';
  }

  @override
  String get g92Dealing => 'Rozdawanie…';

  @override
  String g92TargetLabel(Object target) {
    return 'Cel $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'Na razie najbliżej: $value (różnica $off).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gotowe — $count punktu',
      many: 'Gotowe — $count punktów',
      few: 'Gotowe — $count punkty',
      one: 'Gotowe — $count punkt',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective =>
      'Znajdź ten jeden z pięciu elementów, który nie pasuje.';

  @override
  String get g94Rule1 =>
      'Cztery elementy coś łączy — kształt, kolor, rodzaj liczby albo grupa słów. Dotknij piątego.';

  @override
  String get g94Rule2 =>
      'Każda runda ma jedną odpowiedź; powód zobaczysz po wyborze.';

  @override
  String get g94Rule3 =>
      'Jedno podejście to 100 rund i 3 życia. Błędny wybór kosztuje życie.';

  @override
  String get g94Rule4 =>
      'Rundy są coraz trudniejsze: kształty różnią się na więcej sposobów, liczby mają subtelniejsze reguły, a słowa pochodzą z bliższych grup.';

  @override
  String get g94Tip1 =>
      'Sprawdzaj po kolei cechy: przy figurach kształt, kolor, wypełnienie i rozmiar.';

  @override
  String get g94Tip2 =>
      'Przy liczbach sprawdź parzystość, wielokrotności, kwadraty i liczby pierwsze.';

  @override
  String g94AllRounds(Object count) {
    return 'Wszystkie rundy: $count!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'Brak żyć w rundzie $round';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return 'Runda $round z $total: co nie pasuje?';
  }

  @override
  String get g94TapOdd => 'Dotknij tego, co nie pasuje.';

  @override
  String g94RightReason(Object reason) {
    return 'Dobrze! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'To nie to. $reason';
  }

  @override
  String g94Item(Object number) {
    return 'Element $number';
  }

  @override
  String get g94TheOdd => 'nie pasuje';

  @override
  String get g95Objective =>
      'Obejrzyj wzór na kropkach i narysuj go jeszcze raz.';

  @override
  String get g95Rule1 => 'Wzór rysuje się linia po linii, a potem znika.';

  @override
  String get g95Rule2 =>
      'Narysuj jednym ruchem — lub dotykaj kropek po kolei. Linia mijająca niewykorzystaną kropkę włącza ją, jak w blokadzie telefonu.';

  @override
  String get g95Rule3 =>
      'Unieś palec, by sprawdzić. Wzory zaczynają od 4 kropek i rosną o jedną co dwie dobre odpowiedzi, do 9.';

  @override
  String get g95Rule4 =>
      'Masz 3 życia. Zły wzór kosztuje jedno i pokazuje dobry.';

  @override
  String get g95Tip1 =>
      'Opisuj kształt w myślach: „w dół, w bok, po skosie w górę”.';

  @override
  String get g95Tip2 =>
      'Patrz, gdzie się zaczyna — pierwsza kropka jest w pierścieniu.';

  @override
  String get g95Watch => 'Patrz…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Teraz narysuj — $count kropki.',
      many: 'Teraz narysuj — $count kropek.',
      few: 'Teraz narysuj — $count kropki.',
      one: 'Teraz narysuj — $count kropka.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return 'Kropki: $drawn z $total.';
  }

  @override
  String get g95NotQuite => 'Nie całkiem — dobry wzór jest na zielono.';

  @override
  String get g95ClearDrawing => 'Usuń mój rysunek';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dobrego wzoru',
      many: '$count dobrych wzorów',
      few: '$count dobre wzory',
      one: '$count dobry wzór',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return 'Wzór, liczba kropek: $count';
  }

  @override
  String get g95NextPattern => 'Następny wzór';

  @override
  String g95Drawn(Object order) {
    return 'narysowana $order';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'we wzorze $order';
  }

  @override
  String get g96Objective =>
      'Znajdź opcję, która jest tą figurą po obrocie — nie po odbiciu.';

  @override
  String get g96Rule1 =>
      'Jedna opcja to figura obrócona o ćwierć, pół lub trzy czwarte obrotu. Pozostałe to odbicia lustrzane albo figura z przesuniętym kwadratem.';

  @override
  String g96Rule2(Object seconds) {
    return 'Na każdą rundę jest $seconds s. Dobry wybór to 10 punktów plus punkt za każdą pozostałą sekundę.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'Liczba rund w podejściu: $rounds; figury rosną z czasem.';
  }

  @override
  String get g96Tip1 => 'Wybierz jeden koniec figury i prześledź ją dookoła.';

  @override
  String get g96Tip2 =>
      'Odbicia nie da się dopasować obrotem — sprawdź, po której stronie jest wypustka.';

  @override
  String get g96QuarterCw => 'ćwierć obrotu w prawo';

  @override
  String get g96HalfTurn => 'pół obrotu';

  @override
  String get g96QuarterCcw => 'ćwierć obrotu w lewo';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'Koniec czasu! Opcja $option: $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'Dobrze — $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'To nie ta. Opcja $option: $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return 'Dobrze: $right z $total';
  }

  @override
  String g96Shape(Object shape) {
    return 'Figura: $shape';
  }

  @override
  String get g96Which => 'Która jest obrócona, a nie odbita?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zostało $count sekundy',
      many: 'Zostało $count sekund',
      few: 'Zostały $count sekundy',
      one: 'Została $count sekunda',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'Opcja $number';
  }

  @override
  String get g96TheTurned => 'obrócona figura';

  @override
  String get g97Objective =>
      'Dotknij nazwy koloru, którym słowo jest wydrukowane — nie samego słowa.';

  @override
  String get g97Rule1 => 'NIEBIESKI napisany na czerwono: dotknij CZERWONY.';

  @override
  String get g97Rule2 =>
      'Czasem słowo pasuje do koloru, więc nie można go po prostu omijać.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'Masz $seconds s. Każda zła odpowiedź odbiera $penalty s i kończy serię.';
  }

  @override
  String get g97Rule4 =>
      'Na końcu zobaczysz swój efekt Stroopa: o ile dłużej trwało, gdy słowo i kolor się kłóciły.';

  @override
  String get g97Tip1 => 'Patrz na kolor, nie na litery — lekko rozmyj wzrok.';

  @override
  String get g97Tip2 =>
      'Liczy się celność: błąd kosztuje więcej czasu niż uważna odpowiedź.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes błędu, najlepsza seria $streak.',
      many: '$mistakes błędów, najlepsza seria $streak.',
      few: '$mistakes błędy, najlepsza seria $streak.',
      one: '$mistakes błąd, najlepsza seria $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'Niezgodne słowa spowolniły cię o $ms ms';
  }

  @override
  String g97Faster(Object ms) {
    return 'Przy niezgodnych słowach było o $ms ms szybciej';
  }

  @override
  String g97Effect(Object effect, Object summary) {
    return '$effect. $summary';
  }

  @override
  String g97SecondsShort(Object count) {
    return '${count}s';
  }

  @override
  String get g97NameInk => 'Nazwij KOLOR druku,\nnie słowo.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'Słowo $word, kolor druku: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'Dobrze — seria $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'Źle — −${penalty}s';
  }

  @override
  String get g98Objective => 'Dotknij, gdy tylko panel zrobi się zielony.';

  @override
  String get g98Rule1 =>
      'Dotknij panelu, by zacząć. Czekaj, gdy jest ciemny — czas jest losowy.';

  @override
  String get g98Rule2 => 'Gdy zrobi się zielony, dotknij jak najszybciej.';

  @override
  String g98Rule3(Object ms) {
    return 'Dotknięcie przed zielonym lub w ciągu $ms ms od niego (szybciej, niż da się zareagować, więc to zgadywanie) to falstart: runda jest powtarzana.';
  }

  @override
  String get g98Rule4 => 'Dziesięć rund; wynik to średnia.';

  @override
  String get g98Tip1 => 'Trzymaj palec tuż nad panelem.';

  @override
  String get g98Tip2 => 'Patrz na panel, nie na palec.';

  @override
  String get g98TapToStart => 'Dotknij, by zacząć';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rundy',
      many: '$count rund',
      few: '$count rundy',
      one: '$count runda',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'DOTKNIJ!';

  @override
  String get g98WaitGreen => 'Czekaj na zielony';

  @override
  String g98RoundOf(Object round, Object total) {
    return 'Runda $round z $total';
  }

  @override
  String get g98TooSoon => 'Za wcześnie!';

  @override
  String g98TryAgain(Object round) {
    return 'Dotknij, by powtórzyć rundę $round';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms ms';
  }

  @override
  String g98TapForRound(Object round) {
    return 'Dotknij: runda $round';
  }

  @override
  String g98AverageOf(Object count) {
    return 'Średnia z $count';
  }

  @override
  String get g98AvgMs => 'Śr. ms';

  @override
  String get g98BestMs => 'Rekord ms';

  @override
  String g98AverageMs(Object ms) {
    return 'Średnia $ms ms';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'Najszybciej $fastest ms, najwolniej $slowest ms';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count falstartu',
      many: '$count falstartów',
      few: '$count falstarty',
      one: '$count falstart',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective => 'Wtocz kulkę do celu, nie wpadając do dziury.';

  @override
  String get g100Rule1 =>
      'Przesuń palcem, użyj strzałek lub klawiszy, by przechylić planszę. Kulka toczy się, aż zatrzyma ją ściana.';

  @override
  String get g100Rule2 =>
      'Gdy kulka przejedzie przez cel, wpada do niego: poziom ukończony.';

  @override
  String get g100Rule3 =>
      'Przejazd przez dziurę też ją tam wrzuca — i wraca na start.';

  @override
  String g100Rule4(Object levels) {
    return 'Każdy poziom ma swoje par, czyli najmniej ruchów. Ukończ poziom, by otworzyć następny; jest ich $levels.';
  }

  @override
  String get g100Tip1 =>
      'Myśl od końca: które ściany mogą zatrzymać kulkę w linii z celem?';

  @override
  String get g100Tip2 =>
      '„Podpowiedź” pokazuje pierwszy ruch najkrótszej drogi z miejsca kulki.';

  @override
  String get g100IntoHole => 'W dziurę — wracasz na start.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Poziom $level w $moves ruchu',
      many: 'Poziom $level w $moves ruchach',
      few: 'Poziom $level w $moves ruchach',
      one: 'Poziom $level w $moves ruchu',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'To jest par!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'Poziom $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dziury',
      many: '$count dziur',
      few: '$count dziury',
      one: '$count dziura',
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
    return 'Kulka w wierszu $ballRow, kolumnie $ballCol; cel w wierszu $goalRow, kolumnie $goalCol';
  }

  @override
  String g100Try(Object direction) {
    return 'Spróbuj w $direction.';
  }

  @override
  String get g100Swipe => 'Przesuń, by przechylić planszę.';

  @override
  String g100Tilt(Object direction) {
    return 'Przechyl w $direction';
  }

  @override
  String get g94OthersCircles => 'Pozostałe to same koła.';

  @override
  String get g94OthersTriangles => 'Pozostałe to same trójkąty.';

  @override
  String get g94OthersSquares => 'Pozostałe to same kwadraty.';

  @override
  String get g94OthersPentagons => 'Pozostałe to same pięciokąty.';

  @override
  String get g94OthersStars => 'Pozostałe to same gwiazdki.';

  @override
  String get g94OthersBlue => 'Pozostałe są niebieskie.';

  @override
  String get g94OthersAmber => 'Pozostałe są bursztynowe.';

  @override
  String get g94OthersGreen => 'Pozostałe są zielone.';

  @override
  String get g94OthersRed => 'Pozostałe są czerwone.';

  @override
  String get g94OthersSolid => 'Pozostałe są pełne.';

  @override
  String get g94OthersOutlined => 'Pozostałe mają sam kontur.';

  @override
  String get g94OthersLarge => 'Pozostałe są duże.';

  @override
  String get g94OthersSmall => 'Pozostałe są małe.';

  @override
  String get g94OthersEven => 'Pozostałe są parzyste.';

  @override
  String get g94OthersOdd => 'Pozostałe są nieparzyste.';

  @override
  String g94OthersMultiple(Object n) {
    return 'Pozostałe to wielokrotności liczby $n.';
  }

  @override
  String get g94OthersTwoDigit => 'Pozostałe to liczby dwucyfrowe.';

  @override
  String get g94OthersSquareNumbers => 'Pozostałe to kwadraty liczb.';

  @override
  String get g94OthersPrime => 'Pozostałe to liczby pierwsze.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'W pozostałych suma cyfr wynosi $n.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'Reszta to owoce, a $word — nie.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'Reszta to warzywa, a $word — nie.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'Reszta to kolory, a $word — nie.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'Reszta to ssaki, a $word — nie.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'Reszta to ptaki, a $word — nie.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'Reszta to ryby, a $word — nie.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'Reszta to planety, a $word — nie.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'Reszta to metale, a $word — nie.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'Reszta to instrumenty, a $word — nie.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'Reszta to dni tygodnia, a $word — nie.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'Reszta to miesiące, a $word — nie.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'Reszta to części ciała, a $word — nie.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'Reszta to meble, a $word — nie.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'Reszta to narzędzia, a $word — nie.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'Reszta to pojazdy, a $word — nie.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'Reszta to drzewa, a $word — nie.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'Reszta to sporty, a $word — nie.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'Reszta to zjawiska pogodowe, a $word — nie.';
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
  String get g94Circle => 'koło';

  @override
  String get g94Triangle => 'trójkąt';

  @override
  String get g94Square => 'kwadrat';

  @override
  String get g94Pentagon => 'pięciokąt';

  @override
  String get g94Star => 'gwiazdka';

  @override
  String get g94DescBlue => 'kolor niebieski';

  @override
  String get g94DescAmber => 'kolor bursztyn';

  @override
  String get g94DescGreen => 'kolor zielony';

  @override
  String get g94DescRed => 'kolor czerwony';

  @override
  String get g94DescSolid => 'z wypełnieniem';

  @override
  String get g94DescOutlined => 'sam kontur';

  @override
  String get g94DescLarge => 'rozmiar duży';

  @override
  String get g94DescSmall => 'rozmiar mały';

  @override
  String get g99Objective =>
      'Każda litera przysłowia została podmieniona na inną. Ustal, która jest która.';

  @override
  String get g99Rule1 =>
      'Każda litera oznacza inną, zawsze tę samą, i nigdy samą siebie.';

  @override
  String get g99Rule2 =>
      'Dotknij litery w łamigłówce, potem litery, którą według ciebie oznacza. Zmieniają się wszystkie kopie.';

  @override
  String get g99Rule3 =>
      'Zielone litery to wskazówki i nie można ich zmienić. Litera użyta dwa razy robi się czerwona.';

  @override
  String get g99Rule4 =>
      'Rozwiąż bez podpowiedzi, by ustanowić najlepszy czas.';

  @override
  String get g99Tip1 =>
      'Słowa z jednej litery to A lub I. THE to najczęstsze słowo trzyliterowe.';

  @override
  String get g99Tip2 => 'Najczęściej występująca litera to zwykle E, T lub A.';

  @override
  String get g99ClearLetters => 'Usuń moje litery';

  @override
  String g99CrackedIn(Object time) {
    return 'Złamany w czasie $time';
  }

  @override
  String get g99NewCipher => 'Nowy szyfr';

  @override
  String get g99AllPlacedWrong => 'Wszystkie litery wstawione, ale są błędy.';

  @override
  String get g99RedTwice => 'Czerwona litera służy za dwie różne.';

  @override
  String get g99TapLetter => 'Dotknij litery w łamigłówce.';

  @override
  String g99PickFor(Object letter) {
    return 'Teraz wybierz, co oznacza $letter.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'Szyfr $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'czytana jako $letter';
  }

  @override
  String get g99Unknown => 'nieznana';

  @override
  String get g99Clue => 'wskazówka';

  @override
  String get g99UsedTwice => 'użyta dwa razy';

  @override
  String get g21Objective =>
      'Wypełnij białe pola, tak by hasła poziome i pionowe pasowały do opisów.';

  @override
  String get g21Rule1 =>
      'Dotknij pola, by je wybrać; dotknij ponownie, by zmienić poziomo/pionowo.';

  @override
  String get g21Rule2 => 'Pisz na klawiaturze poniżej.';

  @override
  String get g21Rule3 =>
      'Podświetlony opis to ten, na który teraz odpowiadasz.';

  @override
  String get g21Rule4 => '„Sprawdź” zaznacza błędne litery na czerwono.';

  @override
  String get g21Tip1 => 'Zacznij od pewnych haseł; reszta wyjdzie z krzyżowań.';

  @override
  String get g21Tip2 =>
      'Pewna litera na skrzyżowaniu wyklucza większość możliwości.';

  @override
  String get g21ChoosePuzzle => 'Wybierz krzyżówkę';

  @override
  String get g21CheckLetters => 'Sprawdź litery';

  @override
  String get g21RevealAnswer => 'Odkryj to hasło';

  @override
  String g21PuzzleComplete(Object name) {
    return '„$name” rozwiązana';
  }

  @override
  String get g21Across => 'Poziomo';

  @override
  String get g21Down => 'Pionowo';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction — $clue';
  }

  @override
  String get g21Blocked => 'czarne';

  @override
  String g21ClueNumber(Object number) {
    return 'hasło $number';
  }

  @override
  String get g21Wrong => 'błąd';

  @override
  String g21Key(Object letter) {
    return 'Klawisz $letter';
  }

  @override
  String get settingsRate => 'Oceń Gamez';

  @override
  String get settingsRateSubtitle => 'Wystaw ocenę lub opinię w sklepie.';

  @override
  String get storeCouldNotOpen => 'Nie można teraz otworzyć strony sklepu.';

  @override
  String get updateTitle => 'Dostępna aktualizacja';

  @override
  String get updateBody =>
      'Jest nowa wersja Gamez. Twoje wyniki i postępy zostają bez zmian.';

  @override
  String get updateNow => 'Aktualizuj teraz';

  @override
  String get updateLater => 'Później';

  @override
  String get updateRequiredTitle => 'Wymagana aktualizacja';

  @override
  String get updateRequiredBody =>
      'Ta wersja Gamez nie jest już obsługiwana. Zaktualizuj aplikację, aby grać dalej. Twoje wyniki i postępy zostają bez zmian.';
}
