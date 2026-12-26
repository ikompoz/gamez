// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline =>
      '100 logikai játék. Válassz egyet, és döntsd meg a rekordod!';

  @override
  String get homeSearchHint => 'Játék keresése…';

  @override
  String get homeNoResults => 'Nincs ilyen játék.';

  @override
  String get homeCategoryAll => 'Mind';

  @override
  String get settingsTitle => 'Beállítások';

  @override
  String get settingsSectionLook => 'Megjelenés';

  @override
  String get settingsColors => 'Színek';

  @override
  String get paletteNamePow => 'Bum';

  @override
  String get paletteNameJungle => 'Dzsungel';

  @override
  String get paletteNamePopArt => 'Pop-art';

  @override
  String get settingsTheme => 'Téma';

  @override
  String get settingsThemeLight => 'Világos';

  @override
  String get settingsThemeDark => 'Sötét';

  @override
  String get settingsThemeSystem => 'Rendszer';

  @override
  String get settingsTextSize => 'Betűméret';

  @override
  String get settingsTextSizeStandard => 'Normál';

  @override
  String get settingsTextSizeLarge => 'Nagy';

  @override
  String get settingsTextSizeLarger => 'Nagyobb';

  @override
  String get settingsLanguage => 'Nyelv';

  @override
  String get settingsLanguageDevice => 'Eszköz nyelve';

  @override
  String get settingsSectionSound => 'Hang és rezgés';

  @override
  String get settingsSounds => 'Hangok';

  @override
  String get settingsSoundsSubtitle =>
      'Képregényes hangeffektek lépésnél, győzelemnél és hibánál.';

  @override
  String get settingsVibration => 'Rezgés';

  @override
  String get settingsVibrationSubtitle =>
      'Finom rezgés lépésnél, győzelemnél és hibánál.';

  @override
  String get settingsMotion => 'Mozgás';

  @override
  String get settingsMotionOff =>
      'Az animációk ki vannak kapcsolva az eszközöd mozgáscsökkentési beállítása szerint.';

  @override
  String get settingsMotionOn =>
      'A játékok animáltak. Az animációk kikapcsolásához kapcsold be a mozgáscsökkentést az eszköz beállításaiban.';

  @override
  String get settingsSectionSupport => 'Súgó és infó';

  @override
  String get settingsAbout => 'Névjegy';

  @override
  String get settingsLicenses => 'Licencek';

  @override
  String get settingsAboutBlurb => '100 logikai játék képregénystílusban.';

  @override
  String get feedbackProblemTitle => 'Hiba bejelentése';

  @override
  String get feedbackIdeaTitle => 'Új funkció javaslása';

  @override
  String get feedbackOtherTitle => 'Visszajelzés';

  @override
  String get feedbackProblemSubtitle => 'Valami elromlott, hibás vagy zavaró';

  @override
  String get feedbackIdeaSubtitle => 'Ötlet, amitől a Gamez még jobb lenne';

  @override
  String get feedbackOtherSubtitle => 'Bármi más, amit elmondanál nekünk';

  @override
  String get feedbackProblemChip => 'Hiba';

  @override
  String get feedbackIdeaChip => 'Ötlet';

  @override
  String get feedbackOtherChip => 'Vélemény';

  @override
  String get feedbackCouldNotOpen =>
      'Nem sikerült megnyitni a weboldalt. Másold ki az üzeneted, és illeszd be itt: ikompoz.com/contact.';

  @override
  String get feedbackCopiedPasteIt =>
      'Kimásolva. Illeszd be itt: ikompoz.com/contact.';

  @override
  String get feedbackCopyMessage => 'Üzenet másolása';

  @override
  String get feedbackContinue => 'Tovább: ikompoz.com';

  @override
  String get feedbackProblemIntro =>
      'Írd meg, mi romlott el. Minden bejelentést elolvasunk, és egy pontos leírással hamarabb ki tudjuk javítani.';

  @override
  String get feedbackIdeaIntro =>
      'Mitől lenne számodra jobb a Gamez? Minden ötletet elolvasunk, legyen szó új játékról, új szintről vagy apró változtatásról.';

  @override
  String get feedbackOtherIntro =>
      'Valami, ami tetszik, ami nem, vagy amit másképp szeretnél. Minden üzenetet elolvasunk.';

  @override
  String get feedbackProblemHint =>
      'Melyik játékkal játszottál, mi történt, és mire számítottál?';

  @override
  String get feedbackIdeaHint =>
      'Mivel játszanál, vagy mit csinálnál, amit most még nem lehet?';

  @override
  String get feedbackOtherHint => 'Az üzeneted';

  @override
  String feedbackMinLength(int count) {
    return 'Írj legalább $count karaktert.';
  }

  @override
  String get feedbackPrivacyNote =>
      'Az üzeneted a weboldalunkon nyílik meg, ahol megadod a neved és az e-mail-címed, hogy válaszolhassunk. Magába az üzenetbe kérjük, ne írj személyes adatot.';

  @override
  String get feedbackIncludeDetails => 'Műszaki adatok csatolása';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'Segít gyorsabban megtalálni az okot. Semmi nem azonosít be belőlük.';

  @override
  String get feedbackHideDetails => 'Adatok elrejtése';

  @override
  String get feedbackSeeDetails => 'Mit küldünk el?';

  @override
  String get feedbackProblemThanks =>
      'A bejelentésed ki van töltve a weboldalunkon. Add meg ott a neved és az e-mail-címed, majd nyomd meg a küldés gombot. Mindet elolvassuk, és amit lehet, a lehető leghamarabb javítjuk.';

  @override
  String get feedbackIdeaThanks =>
      'Az ötleted ki van töltve a weboldalunkon. Add meg ott a neved és az e-mail-címed, majd nyomd meg a küldés gombot. Minden javaslatot elolvasunk és mérlegelünk a tervezéskor.';

  @override
  String get feedbackOtherThanks =>
      'Az üzeneted ki van töltve a weboldalunkon. Add meg ott a neved és az e-mail-címed, majd nyomd meg a küldés gombot — mindet elolvassuk.';

  @override
  String get feedbackAlmostThere => 'Mindjárt kész';

  @override
  String get feedbackYourReference => 'Hivatkozási szám';

  @override
  String get feedbackReferenceNote =>
      'A tárgyban szerepel. Hivatkozz rá, ha ezzel az üzenettel kapcsolatban írsz nekünk.';

  @override
  String get commonCopy => 'Másolás';

  @override
  String get commonCopied => 'Kimásolva';

  @override
  String get commonDone => 'Kész';

  @override
  String get commonCancel => 'Mégse';

  @override
  String get commonNewGame => 'Új játék';

  @override
  String get gameRestartTitle => 'Új játékot kezdesz?';

  @override
  String get gameRestartBody => 'A jelenlegi állásod elvész.';

  @override
  String get gameHowToPlay => 'Játékszabály';

  @override
  String get gameNewGameTooltip => 'Új játék';

  @override
  String get gameNewPersonalBest => 'Új egyéni rekord!';

  @override
  String get howToPlayObjective => 'Cél';

  @override
  String get howToPlayTips => 'Tanácsok';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'Sudoku';

  @override
  String get game03Name => 'Aknakereső';

  @override
  String get game04Name => 'Kígyó';

  @override
  String get game05Name => 'Hulló blokkok';

  @override
  String get game06Name => '15-ös kirakó';

  @override
  String get game07Name => 'Négy egy sorban';

  @override
  String get game08Name => 'Nonogram';

  @override
  String get game09Name => 'Szókitaláló';

  @override
  String get game10Name => 'Lámpaoltás';

  @override
  String get game11Name => 'Kódtörő';

  @override
  String get game12Name => 'Színáradat';

  @override
  String get game13Name => 'Színfolyam';

  @override
  String get game14Name => 'Sokoban';

  @override
  String get game15Name => 'Csövek';

  @override
  String get game16Name => 'Színvisszhang';

  @override
  String get game17Name => 'Memóriajáték';

  @override
  String get game18Name => 'Torpedó';

  @override
  String get game19Name => 'Akasztófa';

  @override
  String get game20Name => 'Szókereső';

  @override
  String get game21Name => 'Mini keresztrejtvény';

  @override
  String get game22Name => '8-as kirakó';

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
  String get game28Name => 'Sátrak';

  @override
  String get game29Name => 'Nonogram szeletek';

  @override
  String get game30Name => 'Számketrecek';

  @override
  String get game31Name => 'Betűrejtvény';

  @override
  String get game32Name => 'Bűvös négyzet';

  @override
  String get game33Name => 'Logikai kapuk';

  @override
  String get game34Name => 'Nim';

  @override
  String get game35Name => 'Pontok és dobozok';

  @override
  String get game36Name => 'Tic-tac-toe';

  @override
  String get game37Name => 'Gomoku';

  @override
  String get game38Name => 'Reversi';

  @override
  String get game39Name => 'Sakkfeladványok';

  @override
  String get game40Name => 'Dáma';

  @override
  String get game41Name => 'Mahjong pasziánsz';

  @override
  String get game42Name => 'Klondike pasziánsz';

  @override
  String get game43Name => 'FreeCell';

  @override
  String get game44Name => 'Pók pasziánsz';

  @override
  String get game45Name => 'Mancala';

  @override
  String get game46Name => 'Hanoi tornyai';

  @override
  String get game47Name => 'Labirintus';

  @override
  String get game48Name => 'Legrövidebb út';

  @override
  String get game49Name => 'Hidak';

  @override
  String get game50Name => 'Bináris rejtvény';

  @override
  String get game51Name => 'Einstein-fejtörő';

  @override
  String get game52Name => 'Csillagcsata';

  @override
  String get game53Name => 'Hőmérők';

  @override
  String get game54Name => 'Binairo';

  @override
  String get game55Name => 'Felhőkarcolók';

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
  String get game61Name => 'Galaxisok';

  @override
  String get game62Name => 'Yin-Yang';

  @override
  String get game63Name => 'Dominosa';

  @override
  String get game64Name => 'Masyu';

  @override
  String get game65Name => 'Patak';

  @override
  String get game66Name => 'Mochikoro';

  @override
  String get game67Name => 'Shakashaka';

  @override
  String get game68Name => 'Blokk kirakó';

  @override
  String get game69Name => 'Tangram';

  @override
  String get game70Name => 'Pentominó';

  @override
  String get game71Name => 'Színválogató';

  @override
  String get game72Name => 'Vízválogató';

  @override
  String get game73Name => 'Golyóválogató';

  @override
  String get game74Name => 'Pöcökszoliter';

  @override
  String get game75Name => 'Rombusz szoliter';

  @override
  String get game76Name => 'Dugó';

  @override
  String get game77Name => 'Blokkszöktetés';

  @override
  String get game78Name => 'Parkolókáosz';

  @override
  String get game79Name => 'Logikai kirakó';

  @override
  String get game80Name => 'Tükörlabirintus';

  @override
  String get game81Name => 'Lézerdoboz';

  @override
  String get game82Name => 'Számkereszt';

  @override
  String get game83Name => 'Kirakós Sudoku';

  @override
  String get game84Name => 'Nyilas Sudoku';

  @override
  String get game85Name => 'Killer Sudoku';

  @override
  String get game86Name => 'N vezér';

  @override
  String get game87Name => 'Huszár bejárása';

  @override
  String get game88Name => 'Térképszínezés';

  @override
  String get game89Name => 'Euler-út';

  @override
  String get game90Name => 'Hármasok';

  @override
  String get game91Name => '24-es játék';

  @override
  String get game92Name => 'Célszám';

  @override
  String get game93Name => 'Sorozatfejtő';

  @override
  String get game94Name => 'Kakukktojás';

  @override
  String get game95Name => 'Mintazár';

  @override
  String get game96Name => 'Mentális forgatás';

  @override
  String get game97Name => 'Stroop-próba';

  @override
  String get game98Name => 'Reakcióidő';

  @override
  String get game99Name => 'Titkosírás-fejtő';

  @override
  String get game100Name => 'Gurulólabirintus';

  @override
  String get categoryArcade => 'Árkád';

  @override
  String get categoryCard => 'Kártya';

  @override
  String get categoryChess => 'Sakk';

  @override
  String get categoryCognitive => 'Kognitív';

  @override
  String get categoryDeduction => 'Dedukció';

  @override
  String get categoryFitting => 'Illesztés';

  @override
  String get categoryGraph => 'Gráf';

  @override
  String get categoryJumping => 'Ugrálás';

  @override
  String get categoryLogic => 'Logika';

  @override
  String get categoryMatching => 'Párosítás';

  @override
  String get categoryMath => 'Matek';

  @override
  String get categoryMemory => 'Memória';

  @override
  String get categoryNavigation => 'Navigáció';

  @override
  String get categoryNumber => 'Számok';

  @override
  String get categoryOptics => 'Optika';

  @override
  String get categoryPath => 'Útvonal';

  @override
  String get categoryPattern => 'Minták';

  @override
  String get categoryPuzzle => 'Fejtörő';

  @override
  String get categoryRotation => 'Forgatás';

  @override
  String get categorySliding => 'Tologatás';

  @override
  String get categorySorting => 'Rendezés';

  @override
  String get categorySpatial => 'Térbeli';

  @override
  String get categoryStrategy => 'Stratégia';

  @override
  String get categoryToggle => 'Kapcsolás';

  @override
  String get categoryTwoPlayer => 'Kétszemélyes';

  @override
  String get categoryWord => 'Szavak';

  @override
  String get game01Description => 'Olvaszd össze a lapkákat 2048-ig.';

  @override
  String get game02Description =>
      'Írd be az 1–9 számjegyeket ismétlés nélkül minden sorba, oszlopba és blokkba.';

  @override
  String get game03Description => 'Fedd fel a mezőket, jelöld az aknákat.';

  @override
  String get game04Description => 'Egyél, nőj, és ne harapj magadba.';

  @override
  String get game05Description =>
      'Rakd egymásra a hulló idomokat, és tüntess el sorokat.';

  @override
  String get game06Description => 'Told sorrendbe az 1–15 lapkákat.';

  @override
  String get game07Description =>
      'Dobálj korongokat, és rakj ki 4-et egy sorban.';

  @override
  String get game08Description =>
      'Színezd ki a mezőket a sorok és oszlopok számai alapján.';

  @override
  String get game09Description => 'Találd ki az 5 betűs szót 6 próbából.';

  @override
  String get game10Description =>
      'Kapcsolgasd a lámpákat, amíg mind ki nem alszik.';

  @override
  String get game11Description => 'Találd ki a titkos 4 színű kódot.';

  @override
  String get game12Description =>
      'Színválasztással hódítsd meg az egész táblát.';

  @override
  String get game13Description =>
      'Kösd össze az azonos színű pontokat, és töltsd ki a mezőket.';

  @override
  String get game14Description => 'Told a ládákat a célmezőkre.';

  @override
  String get game15Description =>
      'Forgasd a csöveket, hogy eljusson a víz a forrástól a célig.';

  @override
  String get game16Description => 'Ismételd meg az egyre hosszabb színsort.';

  @override
  String get game17Description =>
      'Fordítsd fel a kártyákat, és keresd meg a párokat.';

  @override
  String get game18Description => 'Süllyeszd el az ellenséges flottát.';

  @override
  String get game19Description =>
      'Találd ki a szót, mielőtt elkészül az akasztófa.';

  @override
  String get game20Description =>
      'Keresd meg az elrejtett szavakat a betűrácsban.';

  @override
  String get game21Description => 'Fejts meg egy 5×5-ös keresztrejtvényt.';

  @override
  String get game22Description => 'Told sorrendbe a 8 lapkát.';

  @override
  String get game23Description =>
      'Írj számokat úgy, hogy a sorozatok kiadják az összegeket.';

  @override
  String get game24Description =>
      'Satírozz be mezőket, hogy ne legyen ismétlődő szám.';

  @override
  String get game25Description => 'Oszd fel a rácsot szigetekre és tengerre.';

  @override
  String get game26Description =>
      'Rajzolj egyetlen zárt hurkot a számok szerint.';

  @override
  String get game27Description =>
      'Rakj le lámpákat, hogy minden fehér mező világos legyen.';

  @override
  String get game28Description =>
      'Állíts sátrakat a fák mellé úgy, hogy ne érintkezzenek.';

  @override
  String get game29Description => 'Rakd össze az alakzatot 3 sávfeladványból.';

  @override
  String get game30Description =>
      'Töltsd ki a rácsot a ketrecek műveletei szerint.';

  @override
  String get game31Description =>
      'Fejtsd meg a betűk helyén álló számjegyeket.';

  @override
  String get game32Description =>
      'Rendezd a számokat úgy, hogy minden vonal összege azonos legyen.';

  @override
  String get game33Description =>
      'Kövesd a bitek útját ÉS/VAGY/NEM kapukon át.';

  @override
  String get game34Description => 'Vedd el ügyesen a tárgyakat, és győzz.';

  @override
  String get game35Description => 'Zárj be négyzeteket, és gyűjts pontot.';

  @override
  String get game36Description => 'Rakj ki hármat egy sorban.';

  @override
  String get game37Description =>
      'Rakj ki elsőként 5-öt egy sorban a 15×15-ös táblán.';

  @override
  String get game38Description =>
      'Fordítsd át az ellenfél korongjait, és uralkodj a táblán.';

  @override
  String get game39Description =>
      'Oldj meg egy- és kétlépéses mattfeladványokat.';

  @override
  String get game40Description => 'Üsd le az ellenfél összes bábuját.';

  @override
  String get game41Description => 'Vedd le az egyforma szabad lapkapárokat.';

  @override
  String get game42Description =>
      'Építs négy színenkénti sort ásztól királyig.';

  @override
  String get game43Description =>
      'Pakold el az összes lapot négy szabad hely segítségével.';

  @override
  String get game44Description =>
      'Építs teljes, egyszínű sorokat, és vedd le őket.';

  @override
  String get game45Description => 'Vesd el a köveket, és töltsd meg a tárad.';

  @override
  String get game46Description => 'Vidd át a korongtornyot egy másik rúdra.';

  @override
  String get game47Description =>
      'Juss át egy véletlenszerűen generált labirintuson.';

  @override
  String get game48Description =>
      'Nézd meg, hogyan találja meg a BFS és az A* a legrövidebb utat.';

  @override
  String get game49Description =>
      'Kösd össze a szigeteket a megfelelő számú híddal.';

  @override
  String get game50Description =>
      'Tölts ki 0-kkal és 1-esekkel, egyensúlyosan és ismétlés nélkül.';

  @override
  String get game51Description => 'Következtesd ki a nyomokból, kié a hal.';

  @override
  String get game52Description =>
      'Helyezz el 2 csillagot minden sorban, oszlopban és tartományban.';

  @override
  String get game53Description =>
      'Töltsd fel a hőmérőket a sorok és oszlopok számai szerint.';

  @override
  String get game54Description =>
      '6×6-os bináris rácsfeladvány egyensúlyszabályokkal.';

  @override
  String get game55Description =>
      'Írj be magasságokat a szélső számok szerint.';

  @override
  String get game56Description => 'Írj be számokat a relációs jelek szerint.';

  @override
  String get game57Description =>
      'Írd be a számokat sorban; átlósan is érintkezhetnek.';

  @override
  String get game58Description =>
      'Írd be a számokat sorban, oldalszomszédosan.';

  @override
  String get game59Description => 'Ketrecszámtan ismétlődő számjegyek nélkül.';

  @override
  String get game60Description =>
      'Töltsd a tartományokat 1–N számokkal, azonosak ne érintkezzenek.';

  @override
  String get game61Description =>
      'Alkoss forgásszimmetrikus területeket a pontok körül.';

  @override
  String get game62Description =>
      'Színezd a mezőket; mindkét szín maradjon összefüggő.';

  @override
  String get game63Description =>
      'Keresd meg a rejtett dominókat a számrácsban.';

  @override
  String get game64Description =>
      'Rajzolj hurkot a fehér és fekete körök szabályai szerint.';

  @override
  String get game65Description =>
      'Satírozz mezőket a sarkokon lévő számok szerint.';

  @override
  String get game66Description =>
      'Satírozz téglalapokat, mindegyikben egy méretszámmal.';

  @override
  String get game67Description =>
      'Rakj háromszögeket, hogy fehér téglalapok alakuljanak ki.';

  @override
  String get game68Description =>
      'Húzd a blokkokat, és töltsd ki a sorokat a 10×10-es rácson.';

  @override
  String get game69Description =>
      'Rendezz el 7 elemet, hogy kitöltsd a sziluettet.';

  @override
  String get game70Description => 'Pakold mind a 12 pentominót egy téglalapba.';

  @override
  String get game71Description =>
      'Öntsd szét a folyadékot, hogy minden cső egyszínű legyen.';

  @override
  String get game72Description =>
      'Válogasd szét a 4 részes csövek színes folyadékait.';

  @override
  String get game73Description =>
      'Rakosgasd a golyókat, hogy minden cső egyszínű legyen.';

  @override
  String get game74Description => 'Ugrass, amíg csak egy pöcök marad középen.';

  @override
  String get game75Description => 'Pöcökszoliter rombusz alakú táblán.';

  @override
  String get game76Description =>
      'Told el az autókat, hogy a piros kijusson a dugóból.';

  @override
  String get game77Description =>
      'Told el a blokkokat, hogy szabad legyen a kijárat.';

  @override
  String get game78Description => 'Vidd ki az autókat a parkolóból.';

  @override
  String get game79Description =>
      'Forgasd az elemeket, hogy minden közös él egyezzen.';

  @override
  String get game80Description =>
      'Helyezz el tükröket, hogy a lézer elérje a célokat.';

  @override
  String get game81Description =>
      'Következtesd ki a rejtett tükröket a lézer be- és kilépési pontjaiból.';

  @override
  String get game82Description =>
      'Töröld a számokat, hogy a sorok és oszlopok összege stimmeljen.';

  @override
  String get game83Description => 'Sudoku szabálytalan alakú tartományokkal.';

  @override
  String get game84Description => 'Sudoku, ahol a nyíl számai kiadják a körét.';

  @override
  String get game85Description => 'Sudoku ketrecösszeg-megkötésekkel.';

  @override
  String get game86Description =>
      'Helyezz el N vezért úgy, hogy ne üssék egymást.';

  @override
  String get game87Description =>
      'Járj be minden mezőt pontosan egyszer a huszárral.';

  @override
  String get game88Description =>
      'Színezz térképet 4 színnel; szomszédok ne egyezzenek.';

  @override
  String get game89Description =>
      'Rajzold végig az összes élt a toll felemelése nélkül.';

  @override
  String get game90Description =>
      'Keress 3 lapot, amelyek minden tulajdonsága egyforma vagy mind különböző.';

  @override
  String get game91Description => 'Alkoss 24-et 4 számból alapműveletekkel.';

  @override
  String get game92Description => 'Alkoss háromjegyű célszámot 6 számból.';

  @override
  String get game93Description => 'Találd ki a számsorozat következő tagját.';

  @override
  String get game94Description => 'Koppints arra, amelyik nem illik a sorba.';

  @override
  String get game95Description =>
      'Jegyezd meg a pontrács mintáját, és rajzold le.';

  @override
  String get game96Description =>
      'Válaszd ki a helyesen elforgatott alakzatot.';

  @override
  String get game97Description =>
      'Koppints a betűszínre, ne a szó jelentésére figyelj.';

  @override
  String get game98Description =>
      'Koppints a felvillanásra, amilyen gyorsan csak tudsz.';

  @override
  String get game99Description =>
      'Fejtsd meg a betűcserés rejtjelezett mondásokat.';

  @override
  String get game100Description =>
      'Gurítsd a golyót húzással a labirintuson át.';

  @override
  String get commonScore => 'Pont';

  @override
  String get commonBest => 'Rekord';

  @override
  String get commonKeepPlaying => 'Játék folytatása';

  @override
  String get commonNoMovesLeft => 'Nincs több lépés';

  @override
  String commonFinalScore(Object score) {
    return 'Végső pontszám: $score';
  }

  @override
  String get commonBoardSize => 'Tábla mérete';

  @override
  String get commonDifficulty => 'Nehézség';

  @override
  String get commonEasy => 'Könnyű';

  @override
  String get commonMedium => 'Közepes';

  @override
  String get commonHard => 'Nehéz';

  @override
  String get commonTime => 'Idő';

  @override
  String get commonMoves => 'Lépések';

  @override
  String get commonLevel => 'Szint';

  @override
  String get commonPause => 'Szünet';

  @override
  String get commonPlay => 'Játék';

  @override
  String get commonStart => 'Start';

  @override
  String get commonGameOver => 'Vége a játéknak';

  @override
  String get commonYouWin => 'Győztél!';

  @override
  String get commonDrawBoardFull => 'Döntetlen — betelt a tábla';

  @override
  String commonCellAt(Object row, Object col) {
    return '$row. sor, $col. oszlop';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'üres';

  @override
  String commonSolvedInTime(Object time) {
    return 'Megoldva, idő: $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Megoldva $count lépésben',
      one: 'Megoldva $count lépésben',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'Kérek segítséget';

  @override
  String get commonRetryPuzzle => 'Feladvány újrapróbálása';

  @override
  String get commonErase => 'Törlés';

  @override
  String get commonDelete => 'Törlés';

  @override
  String get commonYou => 'Te';

  @override
  String get commonAi => 'Gép';

  @override
  String get commonAiDifficulty => 'A gép erőssége';

  @override
  String get commonAiThinking => 'A gép gondolkodik…';

  @override
  String get commonTapNewGame => 'Új körhöz koppints az Új játék gombra.';

  @override
  String get commonMistakes => 'Hibák';

  @override
  String get commonSolved => 'Megoldva';

  @override
  String get commonStreak => 'Sorozat';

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
    return '$size×$size — könnyebb';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — nehezebb';
  }

  @override
  String get g01Objective =>
      'Olvaszd össze a lapkákat, amíg 2048-as lapkát nem kapsz.';

  @override
  String get g01Rule1 =>
      'Húzással (vagy a nyílbillentyűkkel) minden lapka egy irányba csúszik.';

  @override
  String get g01Rule2 =>
      'Két azonos számú lapka egy kétszer akkora értékűvé olvad össze.';

  @override
  String get g01Rule3 =>
      'Minden olyan lépés után, amely változtat a táblán, megjelenik egy új 2-es vagy 4-es.';

  @override
  String get g01Rule4 =>
      'A játék akkor ér véget, ha a tábla betelt, és nincs több összeolvasztás.';

  @override
  String get g01Tip1 =>
      'Tartsd a legnagyobb lapkát egy sarokban, és felé építs egy sort.';

  @override
  String get g01Tip2 =>
      'Ne húzz olyan irányba, amely elmozdítaná a legnagyobb lapkát.';

  @override
  String g01Reached(Object tile) {
    return 'Elérted: $tile!';
  }

  @override
  String get g01KeepGoing => 'Folytasd a nagyobb pontszámért!';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size, cél: $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size, cél: $target — nehezebb';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size, cél: $target — tágasabb';
  }

  @override
  String get g01Footer => 'Húzással mozgasd a lapkákat.';

  @override
  String get g02Objective =>
      'Töltsd ki az összes üres mezőt úgy, hogy minden sorban, oszlopban és 3×3-as blokkban az 1–9 számjegyek pontosan egyszer szerepeljenek.';

  @override
  String get g02Rule1 =>
      'Koppints egy mezőre, majd egy számjegyre, hogy beírd.';

  @override
  String get g02Rule2 =>
      'Koppints újra ugyanarra a számjegyre — vagy a radírra — a mező törléséhez.';

  @override
  String get g02Rule3 =>
      'A kezdő számok félkövérek, és nem változtathatók meg.';

  @override
  String get g02Rule4 =>
      'Az ismétlődő számjegyek kiemelve jelennek meg, így könnyű észrevenni a hibát.';

  @override
  String get g02Tip1 =>
      'Keress olyan sort, oszlopot vagy blokkot, amelyben már nyolc számjegy van.';

  @override
  String get g02Tip2 =>
      'Ha elakadsz, kérj segítséget — egy mezőt helyesen kitölt.';

  @override
  String get g02RevealCell => 'Mező felfedése';

  @override
  String g02CellsLeft(Object count) {
    return 'Még hátra: $count';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count segítség felhasználva — rekordhoz oldd meg segítség nélkül.',
      one: '$count segítség felhasználva — rekordhoz oldd meg segítség nélkül.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => 'Fedj fel minden mezőt, amely nem rejt aknát.';

  @override
  String get g03Rule1 =>
      'Koppints egy mezőre a felfedéséhez. Az első koppintás mindig biztonságos.';

  @override
  String get g03Rule2 =>
      'A szám azt mutatja, hány akna szomszédos azzal a mezővel.';

  @override
  String get g03Rule3 => 'Hosszan nyomva zászlót tehetsz a gyanús mezőre.';

  @override
  String get g03Rule4 =>
      'Koppints egy felfedett számra, ha minden aknája meg van jelölve: a többi szomszédja felfedődik.';

  @override
  String get g03Rule5 => 'Ha aknát fedsz fel, a kör véget ér.';

  @override
  String get g03Tip1 =>
      'Kezdd középen — az első koppintás mindig egy egész területet nyit meg.';

  @override
  String get g03Tip2 =>
      'Ha egy „1” pontosan egy rejtett mezővel szomszédos, az a mező akna.';

  @override
  String g03ClearedIn(Object time) {
    return 'Megtisztítva, idő: $time';
  }

  @override
  String get g03HitMine => 'Aknára léptél';

  @override
  String get g03MinesShown => 'A megmaradt aknák pirossal látszanak.';

  @override
  String get g03Mines => 'Aknák';

  @override
  String get g03Reveal => 'Felfedés';

  @override
  String get g03Flag => 'Zászló';

  @override
  String get g03Flagged => 'megjelölve';

  @override
  String get g03Hidden => 'rejtett';

  @override
  String get g03Mine => 'akna';

  @override
  String get g04Objective => 'Egyél minél több ételt ütközés nélkül.';

  @override
  String get g04Rule1 =>
      'Húzással vagy a nyílbillentyűkkel irányítsd a kígyót.';

  @override
  String get g04Rule2 => 'Minden falat 10 pontot ér, és hosszabbítja a kígyót.';

  @override
  String get g04Rule3 => 'A kígyó növekedés közben gyorsul.';

  @override
  String get g04Rule4 =>
      'Ha falnak vagy a saját testednek ütközöl, a menet véget ér.';

  @override
  String get g04Tip1 =>
      'A saját farkad biztonsággal követheted — mindig odébb csúszik.';

  @override
  String get g04Tip2 =>
      'Az elején maradj a szélek mentén, és hagyd szabadon a közepet.';

  @override
  String get g04Perfect => 'Tökéletes menet — betöltötted a táblát!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'Hossz: $length · Pont: $score';
  }

  @override
  String get g04Length => 'Hossz';

  @override
  String get g04FooterRunning => 'Húzással kormányozz.';

  @override
  String get g04FooterIdle =>
      'A kezdéshez húzz, vagy nyomd meg a Játék gombot.';

  @override
  String get g05Objective =>
      'Tüntess el minél több sort, mielőtt a torony eléri a tetejét.';

  @override
  String get g05Rule1 =>
      'Húzz balra vagy jobbra a hulló elem mozgatásához; koppints a forgatásához.';

  @override
  String get g05Rule2 => 'Húzz lefelé, hogy az elem azonnal leessen.';

  @override
  String get g05Rule3 =>
      'Tölts ki egy teljes sort, hogy eltűnjön és pontot érjen.';

  @override
  String get g05Rule4 => 'Több sor egyszerre sokkal több pontot ér.';

  @override
  String get g05Rule5 =>
      'Minden tizedik sor után nő a szint, és gyorsabban hullanak az elemek.';

  @override
  String get g05Tip1 => 'A halvány körvonal mutatja, hova érkezik az elem.';

  @override
  String get g05Tip2 =>
      'Tedd félre azt az elemet, amelyet még nem tudsz elhelyezni, és hozd vissza később.';

  @override
  String get g05Tip3 =>
      'Hagyj szabadon egy oszlopot a hosszú elemnek, hogy egyszerre négy sort tüntess el.';

  @override
  String get g05Lines => 'Sorok';

  @override
  String get g05ToppedOut => 'A torony elérte a tetejét';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return 'Sorok: $lines · Szint: $level';
  }

  @override
  String get g05FieldRunning =>
      'Játéktér. Koppints a forgatáshoz; húzz a mozgatáshoz vagy ejtéshez.';

  @override
  String get g05FieldIdle => 'Játéktér. Koppints a kezdéshez.';

  @override
  String get g05Hold => 'Félre';

  @override
  String get g05Next => 'Következő';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: üres';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: $piece elem';
  }

  @override
  String get g05MoveLeft => 'Mozgatás balra';

  @override
  String get g05Rotate => 'Forgatás';

  @override
  String get g05HardDrop => 'Azonnali ejtés';

  @override
  String get g05MoveRight => 'Mozgatás jobbra';

  @override
  String get g06Objective =>
      'Told a lapkákat 1-től 15-ig sorrendbe, az üres hely legyen az utolsó.';

  @override
  String get g06Rule1 =>
      'Koppints bármelyik lapkára az üres hely sorában vagy oszlopában.';

  @override
  String get g06Rule2 =>
      'A lapka és az üres hely közötti egész sor vagy oszlop egyszerre csúszik.';

  @override
  String get g06Rule3 => 'A jó helyen lévő lapkák kiemelve látszanak.';

  @override
  String get g06Tip1 =>
      'Előbb a felső sort rakd ki, aztán a bal oszlopot, és haladj befelé.';

  @override
  String get g06Tip2 => 'Minden leosztott tábla garantáltan megoldható.';

  @override
  String get g06Placed => 'Helyükön';

  @override
  String get g06Footer => 'Koppints egy kiemelkedő lapkára a tolásához.';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return '$value. lapka, $row. sor, $col. oszlop';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return '$value. lapka, $row. sor, $col. oszlop, mozgatható';
  }

  @override
  String get g07Objective => 'Rakj ki négy korongot egy vonalban a gép előtt.';

  @override
  String get g07Rule1 => 'Koppints egy oszlopra, hogy korongot dobj bele.';

  @override
  String get g07Rule2 => 'A korongok alulról felfelé gyűlnek.';

  @override
  String get g07Rule3 =>
      'Négy egy vonalban nyer — vízszintesen, függőlegesen vagy átlósan.';

  @override
  String get g07Rule4 => 'Ha a tábla betelik vonal nélkül, döntetlen.';

  @override
  String get g07Tip1 => 'A középső oszlop vesz részt a legtöbb nyerő vonalban.';

  @override
  String get g07Tip2 =>
      'Figyeld az olyan lépést, amely egyszerre két fenyegetést ad.';

  @override
  String get g07FourInRow => 'Négy egy sorban.';

  @override
  String get g07AiWins => 'A gép nyert';

  @override
  String get g07TryCentre => 'Legközelebb próbáld a középső oszlopot.';

  @override
  String get g07YourTurn =>
      'Te jössz — koppints egy oszlopra a korong bedobásához.';

  @override
  String g07ColumnDrop(Object col) {
    return '$col. oszlop, koppints a bedobáshoz';
  }

  @override
  String g07ColumnFull(Object col) {
    return '$col. oszlop, megtelt';
  }

  @override
  String get g08Objective =>
      'Töltsd ki azokat a mezőket, amelyek a rejtett képet alkotják.';

  @override
  String get g08Rule1 =>
      'A sorok és oszlopok melletti számok sorrendben megadják a kitöltött szakaszok hosszát.';

  @override
  String get g08Rule2 =>
      'A „3 1” három kitöltött mezőt, legalább egy hézagot, majd egy kitöltött mezőt jelent.';

  @override
  String get g08Rule3 =>
      'Koppints egy mezőre a kitöltéséhez; újabb koppintás törli.';

  @override
  String get g08Rule4 => 'Az X móddal jelöld a biztosan üres mezőket.';

  @override
  String get g08Rule5 => 'A szám elhalványul, ha a sor már megfelel neki.';

  @override
  String get g08Tip1 =>
      'Kezdd a legnagyobb számokkal — ezeknek van a legkevesebb lehetséges helyük.';

  @override
  String get g08Tip2 =>
      'Minden feladvány logikával megoldható; sosem kell találgatnod.';

  @override
  String get g08ClearMarks => 'Jelölések törlése';

  @override
  String get g08Left => 'Hátra';

  @override
  String get g08Complete => 'Kész a kép!';

  @override
  String get g08NoMistakes => 'Egyetlen hiba nélkül megoldva.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Közben $count hibát ejtettél.',
      one: 'Közben $count hibát ejtettél.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'Kitöltés';

  @override
  String get g08Cross => 'X jel';

  @override
  String get g08Filled => 'kitöltött';

  @override
  String get g08Crossed => 'áthúzva';

  @override
  String get g09Objective => 'Találd ki a rejtett ötbetűs szót hat próbából.';

  @override
  String get g09Rule1 => 'Írj be egy ötbetűs szót, és az Enterrel küldd el.';

  @override
  String get g09Rule2 =>
      'A zöld mező azt jelenti, hogy a betű jó, és a helyén van.';

  @override
  String get g09Rule3 =>
      'A sárga mező azt jelenti, hogy a betű benne van a szóban, de máshol.';

  @override
  String get g09Rule4 =>
      'A szürke mező azt jelenti, hogy a betű nincs benne a szóban.';

  @override
  String get g09Rule5 =>
      'A billentyűzet is színeződik, ahogy kiderül, mit tudunk az egyes betűkről.';

  @override
  String get g09Rule6 =>
      'Nehéz mód (a láng ikon, az első tipp előtt): minden kapott jelzést fel kell használni — a zöld betűk a helyükön maradnak, a sárgáknak szerepelniük kell.';

  @override
  String get g09Tip1 =>
      'Kezdj magánhangzókban és gyakori mássalhangzókban gazdag szóval.';

  @override
  String get g09Tip2 =>
      'Az ismétlődő betű csak annyi jelzést kap, ahányszor a megoldásban szerepel.';

  @override
  String get g09HardOn => 'Nehéz mód: a jelzéseket fel kell használni';

  @override
  String get g09HardOff => 'Nehéz mód kikapcsolva';

  @override
  String get g09TooShort => 'Túl kevés betű';

  @override
  String get g09NotAWord => 'Nincs a szólistában';

  @override
  String get g09RoundOver => 'A kör véget ért';

  @override
  String get g09UseHints => 'Használd a jelzéseket';

  @override
  String g09MustPlace(Object position, Object letter) {
    return 'A(z) $position. betű legyen ez: $letter.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'A tippben szerepelnie kell ennek: $letter.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Megoldva $count próbából',
      one: 'Megoldva $count próbából',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'Sorozat: $count';
  }

  @override
  String get g09NextWord => 'Következő szó';

  @override
  String g09WordWas(Object word) {
    return 'A szó ez volt: $word';
  }

  @override
  String get g09StreakReset => 'A sorozatod lenullázódott.';

  @override
  String get g09TryAnother => 'Jöhet még egy';

  @override
  String get g09HardModeOnTooltip => 'Nehéz mód bekapcsolva';

  @override
  String get g09HardModeTooltip => 'Nehéz mód (az első tipp előtt)';

  @override
  String get g09Tries => 'Próbák';

  @override
  String get g09Correct => 'jó';

  @override
  String get g09WrongPlace => 'rossz helyen';

  @override
  String get g09NotInWord => 'nincs a szóban';

  @override
  String get g09NotSubmitted => 'nincs elküldve';

  @override
  String get g09Enter => 'ENTER';

  @override
  String get g10Objective => 'Kapcsolj le minden lámpát.';

  @override
  String get g10Rule1 =>
      'Egy lámpára koppintva az és a négy szomszédja is átkapcsol.';

  @override
  String get g10Rule2 => 'Az átlós szomszédok nem változnak.';

  @override
  String get g10Rule3 =>
      'Ha ugyanazt a lámpát kétszer nyomod meg, visszaáll minden.';

  @override
  String get g10Rule4 => 'Minden leosztott feladvány megoldható.';

  @override
  String get g10Tip1 =>
      'Haladj lefelé: oltsd le a felső sort az alatta lévő sor segítségével.';

  @override
  String get g10Tip2 =>
      'A sorrend nem számít — csak az, mely lámpákat nyomod meg, és hányszor.';

  @override
  String get g10Lit => 'Égő';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Minden lámpa lekapcsolva $count lépésben',
      one: 'Minden lámpa lekapcsolva $count lépésben',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer =>
      'Koppints egy lámpára: az és a szomszédai átkapcsolnak.';

  @override
  String get g10On => 'ég';

  @override
  String get g10Off => 'nem ég';

  @override
  String get commonColorBlue => 'Kék';

  @override
  String get commonColorYellow => 'Sárga';

  @override
  String get commonColorGreen => 'Zöld';

  @override
  String get commonColorRed => 'Piros';

  @override
  String get commonColorPurple => 'Lila';

  @override
  String get commonColorCyan => 'Cián';

  @override
  String get commonColorPink => 'Rózsaszín';

  @override
  String get commonColorOrange => 'Narancs';

  @override
  String get commonColorLime => 'Világoszöld';

  @override
  String get commonColorNavy => 'Sötétkék';

  @override
  String get commonNormal => 'Normál';

  @override
  String get commonUndo => 'Visszavonás';

  @override
  String get commonRestart => 'Újrakezdés';

  @override
  String get commonNewPuzzle => 'Új feladvány';

  @override
  String get commonNextPuzzle => 'Következő feladvány';

  @override
  String get commonNextLevel => 'Következő szint';

  @override
  String get commonPlayAgain => 'Új kör';

  @override
  String get commonChooseLevel => 'Válassz szintet';

  @override
  String get commonPairs => 'Párok';

  @override
  String get commonFound => 'Megvan';

  @override
  String get commonWins => 'Győzelmek';

  @override
  String commonBestTime(Object time) {
    return 'Legjobb idő: $time';
  }

  @override
  String get commonOutOfMoves => 'Elfogytak a lépések';

  @override
  String get commonDirUp => 'fel';

  @override
  String get commonDirDown => 'le';

  @override
  String get commonDirLeft => 'balra';

  @override
  String get commonDirRight => 'jobbra';

  @override
  String get g11Objective =>
      'Fejtsd meg a rejtett négyszínű kódot tíz próbából.';

  @override
  String get g11Rule1 => 'Koppints egy helyre, majd egy színre, hogy odatedd.';

  @override
  String get g11Rule2 => 'Küldd be, ha mind a négy hely megtelt.';

  @override
  String get g11Rule3 =>
      'A teli pötty azt jelenti: egy szín jó, és a helyén van.';

  @override
  String get g11Rule4 =>
      'Az üres pötty azt jelenti: egy szín jó, de rossz helyen van.';

  @override
  String get g11Rule5 =>
      'A pöttyök helye nem árulja el, melyik helyre vonatkoznak.';

  @override
  String get g11Tip1 =>
      'Először derítsd ki, mely színek szerepelnek, aztán keresd meg a helyüket.';

  @override
  String get g11Tip2 =>
      'A segítség olyan tippet ír be, amely megfelel mindennek, amit már tudsz.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · $colors szín';
  }

  @override
  String get g11SuggestGuess => 'Javasolj tippet';

  @override
  String get g11Tries => 'Próbák';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Feltörve $count tippből',
      one: 'Feltörve $count tippből',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'Elfogytak a próbák';

  @override
  String g11CodeWas(Object code) {
    return 'A kód ez volt: $code.';
  }

  @override
  String get g11EmptySlot => 'Üres hely';

  @override
  String get g11FilledSlot => 'Foglalt hely';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return '$exact pontos, $misplaced rossz helyen';
  }

  @override
  String get g11Submit => 'Tipp beküldése';

  @override
  String get g12Objective =>
      'Áraszd el az egész táblát egyetlen színnel, mielőtt elfogynak a lépések.';

  @override
  String get g12Rule1 => 'A területed a bal felső sarokból indul.';

  @override
  String get g12Rule2 => 'Válassz színt, és az egész területed átszíneződik.';

  @override
  String get g12Rule3 =>
      'Az azonos színű szomszédos mezők a területedhez csatlakoznak.';

  @override
  String get g12Rule4 =>
      'A mezők csak fent, lent, balra és jobbra kapcsolódnak — átlósan sosem.';

  @override
  String get g12Tip1 => 'Minden színminta mutatja, hány mezőt nyernél vele.';

  @override
  String get g12Tip2 =>
      'A legnagyobb azonnali nyereség nem mindig a legjobb hosszú távon.';

  @override
  String get g12PlayBestMove => 'Legjobb lépés megtétele';

  @override
  String get g12Claimed => 'Elfoglalva';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elárasztva $count lépésben',
      one: 'Elárasztva $count lépésben',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return 'Megmaradt lépés: $count.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return '$percent% elfoglalva.';
  }

  @override
  String get g12CurrentColour => 'Jelenlegi szín';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mezőt nyer',
      one: '$count mezőt nyer',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective =>
      'Kösd össze az összes pontpárt, és tölts ki minden mezőt.';

  @override
  String get g13Rule1 =>
      'Húzz az egyik ponttól a párjáig, hogy csövet rajzolj.';

  @override
  String get g13Rule2 =>
      'A csövek nem keresztezhetik egymást — a ráhúzás elvágja a másik csövet.';

  @override
  String get g13Rule3 =>
      'Húzz visszafelé a csövön, hogy egy részét visszavond.';

  @override
  String get g13Rule4 =>
      'A feladvány csak akkor megoldott, ha minden mező le van fedve.';

  @override
  String get g13Tip1 =>
      'Kezdd a sarkokban és a széleken lévő pontokkal — kevesebb útjuk van.';

  @override
  String get g13Tip2 =>
      'Ha egy mezőt csak egy szín érhet el, annak a színnek kell ott átmennie.';

  @override
  String get g13ClearAll => 'Összes cső törlése';

  @override
  String get g13Filled => 'Kitöltve';

  @override
  String get g13Won => 'Minden cső összekötve';

  @override
  String g13WonDetail(Object count) {
    return 'A tábla megtelt, színek száma: $count.';
  }

  @override
  String get g13Hint => 'Húzz egy ponttól a párjáig.';

  @override
  String get g14Objective =>
      'Told az összes ládát egy-egy megjelölt célmezőre.';

  @override
  String get g14Rule1 => 'Húzással vagy a nyílbillentyűkkel lépkedhetsz.';

  @override
  String get g14Rule2 => 'Ha ládának mész neki, egy mezővel odébb tolod.';

  @override
  String get g14Rule3 =>
      'Csak tolni tudsz — húzni nem —, és egyszerre csak egy ládát.';

  @override
  String get g14Rule4 =>
      'Az a láda, amelynek két szomszédos oldalán fal van, többé nem mozdítható.';

  @override
  String get g14Tip1 => 'A sarokba tolt láda beragad; a játék figyelmeztet.';

  @override
  String get g14Tip2 =>
      'Bátran vond vissza — az előre tervezés többet ér a találgatásnál.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Szint teljesítve $count lépésben',
      one: 'Szint teljesítve $count lépésben',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tolás.',
      one: '$count tolás.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'Egy láda beragadt a sarokba';

  @override
  String get g14StuckDetail => 'Vond vissza, vagy kezdd újra a szintet.';

  @override
  String get g14Boxes => 'Ládák';

  @override
  String get g14Done => 'Kész';

  @override
  String get g14Wall => 'fal';

  @override
  String get g14You => 'te';

  @override
  String get g14YouOnGoal => 'te, célmezőn';

  @override
  String get g14Box => 'láda';

  @override
  String get g14BoxOnGoal => 'láda célmezőn';

  @override
  String get g14Goal => 'célmező';

  @override
  String get g14Floor => 'padló';

  @override
  String get g14LevelFirstSteps => 'Első lépések';

  @override
  String get g14LevelTwoBoxes => 'Két láda';

  @override
  String get g14LevelCornerStore => 'Sarki bolt';

  @override
  String get g14LevelSideBySide => 'Egymás mellett';

  @override
  String get g14LevelCorridor => 'A folyosó';

  @override
  String get g14LevelCrossing => 'Kereszteződés';

  @override
  String get g14LevelThreeInARow => 'Három egy sorban';

  @override
  String get g14LevelAroundTheBlock => 'A tömb körül';

  @override
  String get g14LevelPantry => 'A kamra';

  @override
  String get g14LevelZigZag => 'Cikcakk';

  @override
  String get g14LevelFourCorners => 'Négy sarok';

  @override
  String get g14LevelWarehouse => 'A raktár';

  @override
  String get g15Objective =>
      'Forgasd a csöveket úgy, hogy minden lapka a forráshoz csatlakozzon.';

  @override
  String get g15Rule1 =>
      'Koppints egy lapkára, hogy negyed fordulatot forduljon az óramutató járásával egyezően.';

  @override
  String get g15Rule2 => 'A víz a bal felső sarokból indul.';

  @override
  String get g15Rule3 =>
      'A vízzel telt csövek kiemelve látszanak; a szárazak halványak.';

  @override
  String get g15Rule4 =>
      'A feladvány megoldott, ha minden lapka kap vizet, és egy cső sem marad nyitva.';

  @override
  String get g15Tip1 =>
      'Haladj a forrástól kifelé — a vizet kapó lapka a helyén van.';

  @override
  String get g15Tip2 =>
      'A sarok- és szélső lapkáknak kevesebb érvényes állásuk van.';

  @override
  String get g15FixTile => 'Egy lapka javítása';

  @override
  String get g15Turns => 'Forgatás';

  @override
  String get g15Fed => 'Vizes';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hálózat kész $count forgatással',
      one: 'Hálózat kész $count forgatással',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'Koppints egy lapkára a forgatásához.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'nyitott oldalak: $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'forrás, nyitott oldalak: $sides, $state';
  }

  @override
  String get g15Flowing => 'vízzel telt';

  @override
  String get g15Dry => 'száraz';

  @override
  String get g16Objective =>
      'Ismételd meg a színsort. Minden körben eggyel hosszabb lesz.';

  @override
  String get g16Rule1 => 'Figyeld, milyen sorrendben gyulladnak ki a gombok.';

  @override
  String get g16Rule2 => 'Koppints rájuk ugyanabban a sorrendben.';

  @override
  String get g16Rule3 => 'Egyetlen rossz gomb véget vet a menetnek.';

  @override
  String get g16Rule4 => 'A sorozat ötkörönként felgyorsul.';

  @override
  String get g16Tip1 =>
      'Mondd ki hangosan a színeket — a hangot könnyebb megjegyezni, mint a látványt.';

  @override
  String get g16Tip2 =>
      'A hosszú sorozatot bontsd párokra, ne listaként tanuld meg.';

  @override
  String get g16PressStart => 'Nyomd meg a Startot a kezdéshez';

  @override
  String get g16Watch => 'Figyeld a sorozatot…';

  @override
  String g16YourTurn(Object count) {
    return 'Te jössz — még $count van hátra';
  }

  @override
  String g16Reached(Object level) {
    return 'Elért szint: $level';
  }

  @override
  String g16Lit(Object color) {
    return '$color, világít';
  }

  @override
  String get g17Objective =>
      'Találd meg az összes párt a lehető legkevesebb lépésből.';

  @override
  String get g17Rule1 => 'Koppints egy lapra a felfordításához.';

  @override
  String get g17Rule2 => 'Fordíts fel két lapot: ha egyeznek, fent maradnak.';

  @override
  String get g17Rule3 => 'Ha nem egyeznek, mindkettő visszafordul.';

  @override
  String get g17Rule4 => 'Egy lépés egy felfordított lappár.';

  @override
  String get g17Tip1 =>
      'Egyszerre egy sarkot dolgozz fel — a helyet könnyebb megjegyezni, mint a jelet.';

  @override
  String get g17Tip2 =>
      'Ha új lapot fordítasz fel, mondd ki, mi az, és hol van.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Minden pár megvan $count lépésben · $time',
      one: 'Minden pár megvan $count lépésben · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'Új osztás';

  @override
  String get g17Hint => 'Koppints két lapra, hogy párt találj.';

  @override
  String get g17Matched => 'megtalálva';

  @override
  String get g17FaceUp => 'felfordítva';

  @override
  String get g17FaceDown => 'lefordítva';

  @override
  String g17Card(Object number, Object state) {
    return '$number. lap, $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return '$number. lap, $state, jel: $symbol';
  }

  @override
  String get g18Objective =>
      'Süllyeszd el mind az öt ellenséges hajót, mielőtt a gép elsüllyeszti a tieidet.';

  @override
  String get g18Rule1 =>
      'Koppints az ellenséges tábla egy mezőjére a lövéshez.';

  @override
  String get g18Rule2 => 'A piros mező találat, a halvány pont mellé ment.';

  @override
  String get g18Rule3 => 'A hajók 5, 4, 3, 3 és 2 mező hosszúak.';

  @override
  String get g18Rule4 =>
      'Minden lövésed után a gép visszalő. A menüben választhatod ki, mennyire pontos: Könnyű esetén véletlenszerűen lő, Normál esetén a találat körül keres, Nehéz esetén oda céloz, ahol még lehetnek a hajóid.';

  @override
  String get g18Tip1 =>
      'Lőj átlós rácsban — egyetlen hajó sem bújhat el előle.';

  @override
  String get g18Tip2 =>
      'Ha eltaláltál egy hajót, haladj a sorban és az oszlopban a többiért.';

  @override
  String get g18FirstShot => 'Add le az első lövést.';

  @override
  String get g18YouSank => 'Elsüllyesztettél egy ellenséges hajót!';

  @override
  String get g18Hit => 'Telitalálat!';

  @override
  String get g18Miss => 'Mellé.';

  @override
  String g18TheySank(Object event) {
    return '$event Elsüllyesztették egy hajódat.';
  }

  @override
  String get g18Opponent => 'Ellenfél';

  @override
  String get g18AiEasy => 'Könnyű — vaktában lő';

  @override
  String get g18AiNormal => 'Normál — a találat körül keres';

  @override
  String get g18AiHard => 'Nehéz — a lehetséges helyekre céloz';

  @override
  String get g18Shots => 'Lövések';

  @override
  String get g18Enemy => 'Ellenség';

  @override
  String get g18Yours => 'Tiéd';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Az ellenséges flotta elpusztítva $count lövésből',
      one: 'Az ellenséges flotta elpusztítva $count lövésből',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'A flottádat elsüllyesztették';

  @override
  String get g18NewBattle => 'Új csata';

  @override
  String get g18EnemyWaters => 'Ellenséges vizek';

  @override
  String get g18TapToFire => 'Koppints a lövéshez';

  @override
  String get g18YourFleet => 'A te flottád';

  @override
  String get g18IncomingFire => 'Bejövő tűz';

  @override
  String get g18HitCell => 'találat';

  @override
  String g18HitSunk(Object ship) {
    return 'találat, elsüllyedt: $ship';
  }

  @override
  String get g18MissCell => 'mellé';

  @override
  String get g18Unknown => 'ismeretlen';

  @override
  String get g18Carrier => 'Anyahajó';

  @override
  String get g18Battleship => 'Csatahajó';

  @override
  String get g18Cruiser => 'Cirkáló';

  @override
  String get g18Submarine => 'Tengeralattjáró';

  @override
  String get g18Destroyer => 'Romboló';

  @override
  String get g19Objective => 'Találd ki a rejtett szót betűnként.';

  @override
  String get g19Rule1 => 'Koppints egy betűre a tippeléshez.';

  @override
  String get g19Rule2 => 'A jó betűk minden előfordulási helyükön megjelennek.';

  @override
  String get g19Rule3 => 'Minden rossz betű az ábra újabb részét rajzolja meg.';

  @override
  String get g19Rule4 => 'Hat rossz tipp után a kör elveszett.';

  @override
  String get g19Tip1 =>
      'Kezdd a magánhangzókkal — minden szóban van legalább egy.';

  @override
  String get g19Tip2 =>
      'A kategória valódi segítség; szűkítsd vele a lehetőségeket.';

  @override
  String get g19WordLength => 'Szóhossz';

  @override
  String get g19AnyLength => 'Bármilyen hossz';

  @override
  String get g19Easy => 'Könnyű — 8 vagy több betű';

  @override
  String get g19Medium => 'Közepes — 7 betű';

  @override
  String get g19Hard => 'Nehéz — 6 vagy kevesebb betű';

  @override
  String get g19Lives => 'Élet';

  @override
  String g19YouGot(Object word) {
    return 'Kitaláltad: „$word”';
  }

  @override
  String g19WordWas(Object word) {
    return 'A szó ez volt: „$word”';
  }

  @override
  String get g19NextWord => 'Következő szó';

  @override
  String g19WordLabel(Object letters) {
    return 'Szó: $letters';
  }

  @override
  String get g19Blank => 'üres';

  @override
  String get g19NotTried => 'nem próbált';

  @override
  String get g19Correct => 'helyes';

  @override
  String get g19Wrong => 'rossz';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return '$max lehetséges hibából $count';
  }

  @override
  String get g19TopicAnimals => 'Állatok';

  @override
  String get g19TopicFood => 'Étel és ital';

  @override
  String get g19TopicPlaces => 'Helyek';

  @override
  String get g19TopicScience => 'Tudomány';

  @override
  String get g19TopicSport => 'Sport és játékok';

  @override
  String get g19TopicArt => 'Zene és művészet';

  @override
  String get g19TopicEveryday => 'Hétköznapok';

  @override
  String get g20Objective =>
      'Keresd meg az összes elrejtett szót a betűrácsban.';

  @override
  String get g20Rule1 =>
      'A szavak bármelyik irányban állhatnak, visszafelé és átlósan is — kivéve Könnyű szinten, ahol csak balról jobbra vagy lefelé.';

  @override
  String get g20Rule2 =>
      'A menüben választhatsz: Könnyű (10×10), Normál (12×12) vagy Nehéz (14×14).';

  @override
  String get g20Rule3 =>
      'Húzz az első betűtől az utolsóig, hogy megjelöld a szót.';

  @override
  String get g20Rule4 =>
      'A megtalált szavak kiemelve látszanak, és lekerülnek a listáról.';

  @override
  String get g20Rule5 => 'A feladvány kész, ha minden szó megvan.';

  @override
  String get g20Tip1 =>
      'Először a ritka betűket keresd — gyorsan leszűkítik a lehetőségeket.';

  @override
  String get g20Tip2 => 'Nézd át az átlókat; ezeket a legkönnyebb elnézni.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size, $count szó';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size, $count szó, csak előre';
  }

  @override
  String g20Won(Object time) {
    return 'Minden szó megvan, idő: $time';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, megtalálva';
  }

  @override
  String get commonConflict => 'ütközés';

  @override
  String commonDigit(Object digit) {
    return 'Számjegy: $digit';
  }

  @override
  String get commonNewBoard => 'Új tábla';

  @override
  String get commonNeeded => 'Szükséges';

  @override
  String get commonFilled => 'Kitöltve';

  @override
  String get commonUndecided => 'eldöntetlen';

  @override
  String get commonCrossed => 'áthúzva';

  @override
  String get commonTarget => 'Cél';

  @override
  String get g22Objective =>
      'Told a lapkákat 1-től 8-ig sorrendbe, az üres hely legyen az utolsó.';

  @override
  String get g22Rule1 =>
      'Koppints az üres hely melletti lapkára, hogy becsússzon.';

  @override
  String get g22Rule2 =>
      'A sorban vagy oszlopban távolabbi lapkák csoportosan csúsznak.';

  @override
  String get g22Rule3 => 'Minden leosztás garantáltan megoldható.';

  @override
  String get g22Tip1 =>
      'Előbb a felső sort rakd ki, majd a bal oszlopot — a többi már egy 2×2-es feladvány.';

  @override
  String get g22Tip2 =>
      'A cél a kezdőállásból elérhető legkevesebb lépést mutatja.';

  @override
  String get g22Perfect => 'Tökéletes — a lehető legkevesebb lépésben megoldva';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Megoldva $count lépésben (a legjobb: $best)',
      one: 'Megoldva $count lépésben (a legjobb: $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'Koppints egy szomszédos lapkára a tolásához.';

  @override
  String get g22Gap => 'Üres hely';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return '$value. lapka, $row. sor, $col. oszlop';
  }

  @override
  String get g22InPlace => 'a helyén';

  @override
  String get g22CanMove => 'mozgatható';

  @override
  String get g23Objective =>
      'Tölts ki minden fehér mezőt 1–9 számjeggyel úgy, hogy minden sorozat összege a megadott szám legyen.';

  @override
  String get g23Rule1 =>
      'Az átló feletti szám a tőle jobbra lévő sorozat összege.';

  @override
  String get g23Rule2 => 'Az átló alatti szám az alatta lévő sorozat összege.';

  @override
  String get g23Rule3 =>
      'Egy sorozaton belül egyetlen számjegy sem ismétlődhet.';

  @override
  String get g23Rule4 => 'Koppints egy mezőre, majd egy számjegyre.';

  @override
  String get g23Tip1 =>
      'A rövid, szélsőséges összegű sorozatok a kulcs: két mezőn a 3 csak 1 és 2 lehet.';

  @override
  String get g23Tip2 =>
      'A két sorozathoz tartozó mezőt kétszeresen köti a szabály — kezdd ott.';

  @override
  String get g23Reveal => 'Megoldás mutatása';

  @override
  String get g23Boards => 'Táblák';

  @override
  String get g23Won => 'Minden sorozat stimmel';

  @override
  String get g23Block => 'Tiltott mező';

  @override
  String g23Clue(Object parts) {
    return 'Összeg: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'lefelé $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'jobbra $sum';
  }

  @override
  String get g24Objective =>
      'Satírozz be mezőket úgy, hogy egy sorban vagy oszlopban se ismétlődjön szám.';

  @override
  String get g24Rule1 =>
      'Egy koppintás satíroz, a második bekarikáz, a harmadik töröl.';

  @override
  String get g24Rule2 => 'Két satírozott mező sosem érintkezhet oldalával.';

  @override
  String get g24Rule3 =>
      'Minden satírozatlan mezőnek egyetlen összefüggő területet kell alkotnia.';

  @override
  String get g24Rule4 => 'Csak ismétlődő számot érdemes besatírozni.';

  @override
  String get g24Tip1 =>
      'Ha három azonos szám áll egymás mellett, a középső marad.';

  @override
  String get g24Tip2 =>
      'A karika magadnak szóló jegyzet — azokra a mezőkre tedd, amelyekről beláttad, hogy maradnak.';

  @override
  String get g24Repeats => 'Egy szám még ismétlődik egy sorban vagy oszlopban.';

  @override
  String get g24Touching => 'Két satírozott mező érintkezik.';

  @override
  String get g24NotRepeat => 'Egy satírozott szám nem is ismétlődött.';

  @override
  String get g24Split => 'A satírozatlan mezők külön részekre szakadtak.';

  @override
  String get g24ShadeOne => 'Egy mező satírozása';

  @override
  String get g24Shaded => 'Satírozva';

  @override
  String get g24Won => 'Minden sor és oszlop rendben';

  @override
  String get g24Hint => 'Koppints egy mezőre a satírozáshoz.';

  @override
  String get commonShaded => 'satírozott';

  @override
  String get g24CircledState => 'bekarikázva';

  @override
  String get g25Objective =>
      'Fesd ki a rácsot úgy, hogy minden szám egy akkora szigeten legyen, a többi pedig egyetlen összefüggő tenger.';

  @override
  String get g25Rule1 =>
      'Egy mező koppintásra váltakozik: üres → tenger → sziget → üres.';

  @override
  String get g25Rule2 =>
      'Minden szigeten pontosan egy szám van, amely a sziget méretét adja.';

  @override
  String get g25Rule3 => 'A szigetek oldalukkal sosem érintkeznek.';

  @override
  String get g25Rule4 =>
      'A tenger egy darabból áll, és nincs benne 2×2-es tömb.';

  @override
  String get g25Tip1 =>
      'Két szám közötti mező csak tenger lehet — nem tartozhat mindkettőhöz.';

  @override
  String get g25Tip2 => 'Kezdd az 1-esekkel: az 1 minden szomszédja tenger.';

  @override
  String get g25Pool => 'Egy 2×2-es tömb teljesen tenger.';

  @override
  String get g25SeaSplit => 'A tenger külön részekre szakadt.';

  @override
  String get g25BadIsland => 'Egy sziget mérete nem jó.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count eldöntetlen mező.',
      one: 'Még $count eldöntetlen mező.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'Egy mező kifestése';

  @override
  String get g25Sea => 'Víz';

  @override
  String get g25Left => 'Hátra';

  @override
  String get g25Won => 'Minden sziget a megfelelő méretű';

  @override
  String g25IslandOf(Object size) {
    return '$size méretű sziget';
  }

  @override
  String get g25SeaState => 'víz';

  @override
  String get g25IslandState => 'sziget';

  @override
  String get g26Objective => 'Rajzolj egyetlen zárt hurkot a pontok mentén.';

  @override
  String get g26Rule1 =>
      'Koppints két pont közé, váltakozva: semmi → vonal → X → semmi.';

  @override
  String get g26Rule2 =>
      'A szám azt mutatja, a mező négy oldalából hányat használ a hurok.';

  @override
  String get g26Rule3 => 'A hurok sosem ágazik el, és nem keresztezi önmagát.';

  @override
  String get g26Rule4 =>
      'Minden vonalnak egyetlen hurkot kell alkotnia, nem többet.';

  @override
  String get g26Tip1 =>
      'A 0 azt jelenti, hogy egyik oldal sem kell — rögtön X-eld mind a négyet.';

  @override
  String get g26Tip2 =>
      'Az X ugyanolyan hasznos, mint a vonal: egy él kizárása szűkíti a többit.';

  @override
  String get g26Start => 'Koppints két pont közé vonal rajzolásához.';

  @override
  String get g26Branch => 'Egy pontból kettőnél több vonal indul.';

  @override
  String get g26WrongClue => 'Egy szám nem egyezik az oldalaival.';

  @override
  String get g26LooseEnd => 'A vonalnak szabad vége van.';

  @override
  String get g26TwoLoops => 'Egynél több hurok van.';

  @override
  String get g26DrawOne => 'Egy vonal rajzolása';

  @override
  String get g26Lines => 'Vonalak';

  @override
  String get g26Won => 'Egy szép hurok';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'Vízszintes él, $row. sor, $col. oszlop, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'Függőleges él, $row. sor, $col. oszlop, $state';
  }

  @override
  String get commonBlank => 'üres';

  @override
  String get g26Line => 'vonal';

  @override
  String get g27Objective =>
      'Világíts meg minden fehér mezőt úgy, hogy két lámpa se világítson egymásra.';

  @override
  String get g27Rule1 =>
      'Koppints egy fehér mezőre, váltakozva: üres → lámpa → X → üres.';

  @override
  String get g27Rule2 =>
      'A lámpa a saját mezőjét világítja meg, és a sorban, oszlopban a falig fénylik.';

  @override
  String get g27Rule3 => 'Egy lámpa sem világíthat rá másik lámpára.';

  @override
  String get g27Rule4 =>
      'A számozott falnak pontosan annyi lámpa szomszédja kell legyen.';

  @override
  String get g27Tip1 =>
      'A 0 mind a négy szomszédos mezőt kizárja — rögtön X-eld őket.';

  @override
  String get g27Tip2 =>
      'A 4 mind a négyet kitölti; a szélen lévő 3 is majdnem ennyire egyértelmű.';

  @override
  String get g27SeeEachOther => 'Két lámpa egymásra világít.';

  @override
  String get g27WrongClue => 'Egy számozott falnál rossz a lámpák száma.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count sötét mező.',
      one: 'Még $count sötét mező.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'Egy lámpa lerakása';

  @override
  String get g27Bulbs => 'Lámpák';

  @override
  String get g27DarkPill => 'Sötét';

  @override
  String get g27Won => 'Minden mező világos';

  @override
  String get commonWall => 'fal';

  @override
  String g27WallNeeding(Object count) {
    return 'fal, ennyi lámpa kell: $count';
  }

  @override
  String get g27Lit => 'világos';

  @override
  String get g27DarkState => 'sötét';

  @override
  String get g27Bulb => 'lámpa';

  @override
  String get g28Objective =>
      'Verj fel egy sátrat minden fa mellé, a sorok és oszlopok számai szerint.';

  @override
  String get g28Rule1 =>
      'Koppints egy mezőre, váltakozva: üres → sátor → fű → üres.';

  @override
  String get g28Rule2 =>
      'Minden sátor egy közvetlenül felette, alatta, balra vagy jobbra lévő fához tartozik.';

  @override
  String get g28Rule3 => 'Két sátor nem érintkezhet, még sarkával sem.';

  @override
  String get g28Rule4 =>
      'A számok megmutatják, hány sátor tartozik az adott sorba vagy oszlopba.';

  @override
  String get g28Tip1 =>
      'A 0-val jelölt sort vagy oszlopot rögtön kitöltheted fűvel.';

  @override
  String get g28Tip2 =>
      'Ha egy fának csak egy szabad szomszédja van, oda sátor kell.';

  @override
  String get g28Touching => 'Két sátor érintkezik.';

  @override
  String get g28NoPairing => 'A sátrak nem párosíthatók a fákkal.';

  @override
  String get g28WrongCount => 'Egy sor vagy oszlop száma nem egyezik.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count sátrat kell felverni.',
      one: 'Még $count sátrat kell felverni.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'Egy sátor felverése';

  @override
  String get g28Tents => 'Sátrak';

  @override
  String get g28Trees => 'Fák';

  @override
  String get g28Won => 'Minden fának van sátra';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$column. oszlop: $count sátor kell',
      one: '$column. oszlop: $count sátor kell',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$row. sor: $count sátor kell',
      one: '$row. sor: $count sátor kell',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'fa';

  @override
  String get g28Tent => 'sátor';

  @override
  String get g28Grass => 'fű';

  @override
  String get g29Objective =>
      'Töltsd ki a mezőket úgy, hogy minden sor és oszlop megfeleljen a számainak.';

  @override
  String get g29Rule1 =>
      'Koppints egy mezőre, váltakozva: ismeretlen → kitöltött → kivésett → ismeretlen.';

  @override
  String get g29Rule2 =>
      'A számok a vonal mentén lévő kitöltött szakaszok hosszát adják, sorrendben.';

  @override
  String get g29Rule3 =>
      'A szakaszokat legalább egy kivésett mező választja el.';

  @override
  String get g29Rule4 => 'Az alakzat megvan, ha minden sor és oszlop helyes.';

  @override
  String get g29Tip1 =>
      'Ha a szám a vonal hosszával egyenlő, az egész vonal kitöltött.';

  @override
  String get g29Tip2 =>
      'Egy mező kivésése ugyanolyan hasznos, mint a kitöltése — szétválasztja a szakaszokat.';

  @override
  String get g29SettleOne => 'Egy mező eldöntése';

  @override
  String get g29Lines => 'Vonalak';

  @override
  String get g29Won => 'Az alakzat stimmel';

  @override
  String get g29NewShape => 'Új alakzat';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count vonal nem stimmel.',
      one: 'Még $count vonal nem stimmel.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return '$column. oszlop számai: $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return '$row. sor számai: $runs';
  }

  @override
  String get g29Zero => 'nulla';

  @override
  String get g29FilledState => 'kitöltött';

  @override
  String get g29Carved => 'kivésett';

  @override
  String get g30Objective =>
      'Töltsd ki a rácsot úgy, hogy minden sorban és oszlopban minden számjegy egyszer szerepeljen, és minden ketrec kiadja a célszámot.';

  @override
  String get g30Rule1 => 'Koppints egy mezőre, majd egy számjegyre.';

  @override
  String get g30Rule2 =>
      'A ketrec a vastag vonallal körülvett csoport; a felirata a célszámot és a műveletet adja.';

  @override
  String get g30Rule3 => 'A kivonás és az osztás mindkét sorrendben érvényes.';

  @override
  String get g30Rule4 =>
      'A puszta számot viselő ketrecbe egyszerűen az a számjegy kerül.';

  @override
  String get g30Tip1 =>
      'Az egymezős ketrecek ingyen vannak — ezeket töltsd ki először.';

  @override
  String get g30Tip2 =>
      'Egy kétmezős, nagy szorzatú ketrecnek általában kevés lehetősége van.';

  @override
  String get g30FillOne => 'Egy mező kitöltése';

  @override
  String get g30Cages => 'Ketrecek';

  @override
  String get g30Won => 'Minden ketrec stimmel';

  @override
  String g30Holds(Object target) {
    return 'Ebben a mezőben $target van.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'A ketrec célszáma $target, mezők száma: $count.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'ketrec: $label';
  }

  @override
  String get commonCpu => 'Gép';

  @override
  String get commonComputerWins => 'A gép nyert.';

  @override
  String get commonComputerThinking => 'A gép gondolkodik…';

  @override
  String get commonDraw => 'Döntetlen.';

  @override
  String get commonYourTurnBlack => 'Te jössz — a feketékkel vagy.';

  @override
  String get commonWinningLine => 'nyerő sor';

  @override
  String get commonSelected => 'kijelölve';

  @override
  String get commonCanMoveHere => 'ide léphetsz';

  @override
  String get commonPuzzle => 'Feladvány';

  @override
  String get g31Objective =>
      'Találd ki, melyik betű melyik számjegyet jelöli, hogy kijöjjön az összeg.';

  @override
  String get g31Rule1 =>
      'Koppints egy betűre, majd egy számjegyre a hozzárendeléshez.';

  @override
  String get g31Rule2 => 'Minden betű más számjegyet jelöl.';

  @override
  String get g31Rule3 => 'Egy szó sem kezdődhet nullával.';

  @override
  String get g31Rule4 => 'A feladvány kész, ha az összeadás helyes.';

  @override
  String get g31Tip1 => 'A hosszabb eredmény első betűje szinte mindig 1.';

  @override
  String get g31Tip2 => 'Kezdd a jobb szélső oszloppal — oda nem jön átvitel.';

  @override
  String get g31ChoosePuzzle => 'Válassz feladványt';

  @override
  String get g31RevealLetter => 'Egy betű felfedése';

  @override
  String get g31Letters => 'Betűk';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — megoldva';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'Feladvány: $puzzle';
  }

  @override
  String get g31AssignAll => 'Az ellenőrzéshez minden betűnek adj számot.';

  @override
  String g31Correct(Object total) {
    return '$total — helyes';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total, de az eredmény $target';
  }

  @override
  String g31Letter(Object letter) {
    return '$letter betű';
  }

  @override
  String get g31Unassigned => 'nincs hozzárendelve';

  @override
  String get g31InUse => 'foglalt';

  @override
  String get g32Objective =>
      'Rendezd el a számokat úgy, hogy minden sor, oszlop és mindkét átló összege ugyanannyi legyen.';

  @override
  String get g32Rule1 => 'Koppints egy mezőre, majd egy számra, hogy odatedd.';

  @override
  String get g32Rule2 => 'Minden szám pontosan egyszer szerepel.';

  @override
  String get g32Rule3 =>
      'A sötét mezők előre meg vannak adva, és nem mozgathatók.';

  @override
  String get g32Rule4 => 'A táblán lévő szám átkerül, ha újra leteszed.';

  @override
  String get g32Tip1 =>
      'A 3×3-as négyzet közepén mindig a középső szám, az 5 áll.';

  @override
  String get g32Tip2 => 'A betelt, de hibás vonal pirosan látszik.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · összeg: $total';
  }

  @override
  String get g32FillOne => 'Mező kitöltése';

  @override
  String get commonPlaced => 'Lerakva';

  @override
  String get g32Lines => 'Vonalak';

  @override
  String g32Won(Object total) {
    return 'Minden vonal összege $total';
  }

  @override
  String g32MustSum(Object total) {
    return 'Minden vonal összege legyen $total.';
  }

  @override
  String get g32Given => 'megadott';

  @override
  String get g32LineWrong => 'hibás vonal';

  @override
  String g32Number(Object number) {
    return 'Szám: $number';
  }

  @override
  String get g32PlacedState => 'lerakva';

  @override
  String get g33Objective =>
      'Derítsd ki, mit ad ki az áramkör a kapott bemenetekre.';

  @override
  String get g33Rule1 =>
      'Minden kör bemeneti biteket oszt. Kövesd őket a kapukon át.';

  @override
  String get g33Rule2 =>
      'Ezután jósold meg a kimenetet: koppints a 0 vagy az 1 gombra.';

  @override
  String get g33Rule3 =>
      'Válasz után a vezetékek kivilágosodnak, és megmutatják, mi történt valójában.';

  @override
  String g33Rule4(Object count) {
    return 'Az egymás utáni jó válaszok sorozatot építenek. A $count kézzel készített áramkör után jön a Véletlen áramkör: minden körben egy új.';
  }

  @override
  String get g33Tip1 =>
      'Haladj fentről lefelé, és közben jegyezd fel minden vezeték értékét.';

  @override
  String get g33Tip2 =>
      'A NAND és a NOR csak AND és OR, megfordított eredménnyel.';

  @override
  String get g33ChooseCircuit => 'Válassz áramkört';

  @override
  String get g33RandomOption => 'Véletlen áramkör (minden körben új)';

  @override
  String get g33RandomCircuit => 'Véletlen áramkör';

  @override
  String g33HalfAdder(Object formula) {
    return 'Félösszeadó átvitele: $formula';
  }

  @override
  String get g33Majority => 'Többség: legalább két bemenet 1';

  @override
  String g33Correct(Object value) {
    return 'Helyes — a kimenet: $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'A kimenet $value, nem $guess';
  }

  @override
  String get g33NextCircuit => 'Következő áramkör';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mélység: $depth · $count kapu',
      one: 'Mélység: $depth · $count kapu',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'Másik áramkör';

  @override
  String get g33NewInputs => 'Új bemenetek, ugyanaz az áramkör';

  @override
  String g33Input(Object name, Object value) {
    return 'Bemenet: $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $gate, bemenet: $inputs';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a és $b';
  }

  @override
  String get g33Question => 'Mi az áramkör kimenete?';

  @override
  String g33Answer(Object value) {
    return 'Válasz: $value';
  }

  @override
  String get g33HintAnd => 'A kimenet csak akkor 1, ha mindkét bemenet 1.';

  @override
  String get g33HintOr => 'A kimenet 1, ha legalább az egyik bemenet 1.';

  @override
  String get g33HintNot => 'A kimenet A ellentettje. B nincs bekötve.';

  @override
  String get g33HintXor => 'A kimenet 1, ha a bemenetek különböznek.';

  @override
  String get g33HintNand => 'A kimenet csak akkor 0, ha mindkét bemenet 1.';

  @override
  String get g33HintAndOr =>
      'Az első kettőn AND, majd az eredményen és C-n OR.';

  @override
  String get g33HintAndBOrC =>
      'Az utolsó kettőn OR, majd az eredményen és A-n AND.';

  @override
  String get g33HintNotXor =>
      'Előbb fordítsd meg A-t, majd XOR az eredményre és B-re.';

  @override
  String get g33HintXorNotC => 'A és B legyen különböző, C pedig 0.';

  @override
  String get g33HintNor => 'A NOR csak akkor 1, ha mindkét bemenete 0.';

  @override
  String get g33HintHalfAdder =>
      'A legyen 1, és B vagy C közül pontosan az egyik.';

  @override
  String get g33HintMajority =>
      'A kimenet 1, ha a három bemenetből legalább kettő 1.';

  @override
  String get g33HintRandom =>
      'Haladj kapunként, és jegyezd fel minden vezeték értékét.';

  @override
  String get g34Objective =>
      'Vegyél el tárgyakat a kupacokból. Hogy az utolsót elvevő nyer vagy veszít, a választott szabálytól függ.';

  @override
  String get g34Rule1 =>
      'A lépésedben egyetlen kupacból vehetsz el tetszőleges számú tárgyat.';

  @override
  String get g34Rule2 => 'Legalább egyet el kell venned.';

  @override
  String get g34Rule3 =>
      'A gép tökéletesen játssza a Nimet — sosem hagy ki nyerő lépést.';

  @override
  String get g34Rule4 =>
      'A menüben válthatsz az „utolsó nyer” és az „utolsó veszít” szabály között.';

  @override
  String get g34Tip1 =>
      'Az állás számodra vesztes, ha a kupacok méretének XOR-összege nulla.';

  @override
  String get g34Tip2 =>
      'Mohó elvétel helyett inkább kiegyensúlyozott állást hagyj a gépre.';

  @override
  String g34TakeFrom(Object pile) {
    return 'Vegyél el a(z) $pile. kupacból.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'A gép elvett $count darabot, kupac: $pile.';
  }

  @override
  String get g34TapPile => 'Koppints egy kupacra az elvételhez.';

  @override
  String get g34ScoringRule => 'Győzelmi szabály';

  @override
  String get g34Left => 'Maradt';

  @override
  String get g34WonBanner => 'Legyőztél egy tökéletes játékost';

  @override
  String get g34LostNormal => 'A gép vette el az utolsó tárgyat';

  @override
  String get g34LostMisere => 'Rád maradt az utolsó tárgy';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$pile. kupac, $count tárgy',
      one: '$pile. kupac, $count tárgy',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return 'Elvesz: $count';
  }

  @override
  String get g34RuleNormal => 'Az utolsó nyer';

  @override
  String get g34RuleNormalDesc => 'Az utolsó tárgy elvétele nyer.';

  @override
  String get g34RuleMisere => 'Az utolsó veszít';

  @override
  String get g34RuleMisereDesc =>
      'Aki kénytelen elvenni az utolsó tárgyat, veszít.';

  @override
  String get g35Objective => 'Zárj be több négyzetet, mint a gép.';

  @override
  String get g35Rule1 =>
      'Koppints két pont közé: az ujjadhoz legközelebbi él rajzolódik meg.';

  @override
  String get g35Rule2 =>
      'A négyzet negyedik oldalát behúzva a tiéd lesz — és újra te jössz.';

  @override
  String get g35Rule3 =>
      'A játék akkor ér véget, ha minden él meg van rajzolva.';

  @override
  String get g35Rule4 => 'A több négyzet nyer.';

  @override
  String get g35Tip1 =>
      'Ne húzd be egy négyzet harmadik oldalát, mert átadod az ellenfélnek.';

  @override
  String get g35Tip2 =>
      'A végén a legrövidebb láncot nyisd meg: így adod át a legkevesebb négyzetet.';

  @override
  String get g35YourTurn => 'Te jössz — koppints két pont közé.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Döntetlen állás: $count–$count négyzet',
      one: 'Döntetlen állás: $count–$count négyzet',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'Vízszintes él, $row. sor, $col. oszlop';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'Függőleges él, $row. sor, $col. oszlop';
  }

  @override
  String get g35Drawn => 'behúzva';

  @override
  String get g35Open => 'szabad';

  @override
  String get g36Objective => 'Rakd ki a jeleidet egy vonalban a gép előtt.';

  @override
  String get g36Rule1 => 'Te vagy az X, és mindig te kezdesz.';

  @override
  String get g36Rule2 => 'Koppints egy üres mezőre a jeled elhelyezéséhez.';

  @override
  String get g36Rule3 =>
      'A klasszikus játékban három kell egy sorban; a Gomokuban 5×5-ös táblán négy.';

  @override
  String get g36Rule4 => 'A vonal lehet vízszintes, függőleges vagy átlós.';

  @override
  String get g36Tip1 =>
      'A 3×3-as gép tökéletesen játszik — legfeljebb döntetlent érhetsz el.';

  @override
  String get g36Tip2 => '3×3-on a közép elfoglalása a legerősebb nyitás.';

  @override
  String get g36YourTurn => 'Te jössz — te vagy az X.';

  @override
  String get g36Variant => 'Változat';

  @override
  String get g36WinDrawLoss => 'GY/D/V';

  @override
  String get g36DrawBanner => 'Senki sem tudott vonalat kirakni';

  @override
  String get g36Won => 'Te értél oda előbb';

  @override
  String get g36Lost => 'A gép ért oda előbb';

  @override
  String get g36Gomoku => 'Gomoku 5×5';

  @override
  String get g37Objective => 'Rakj ki öt követ egy vonalban a gép előtt.';

  @override
  String get g37Rule1 => 'Te vagy a fekete (●), és mindig te kezdesz.';

  @override
  String get g37Rule2 => 'Koppints egy metszéspontra egy kő lerakásához.';

  @override
  String get g37Rule3 => 'Az ötös sor lehet vízszintes, függőleges vagy átlós.';

  @override
  String get g37Rule4 => 'A köveket sosem lehet leütni vagy levenni.';

  @override
  String get g37Tip1 =>
      'A nyitott hármas — három kő, mindkét végén hellyel — megállíthatatlan négyessé válik, ha figyelmen kívül hagyják.';

  @override
  String get g37Tip2 =>
      'Figyeld minden sorod mindkét végét: a két oldalról lezárt sor sosem lehet ötös.';

  @override
  String get g37Tip3 =>
      'A visszavonás a te lépésedet és a gép válaszát együtt veszi vissza.';

  @override
  String get g37Full => 'Betelt a tábla — döntetlen.';

  @override
  String get g37WinLoss => 'GY/V';

  @override
  String get g37DrawBanner => 'Egyik fél sem rakott ki ötöt';

  @override
  String get g37Won => 'Öt egy sorban';

  @override
  String get g37Lost => 'A gép rakta ki előbb az ötöt';

  @override
  String get g37BlackStone => 'fekete kő';

  @override
  String get g37WhiteStone => 'fehér kő';

  @override
  String get g38Objective =>
      'A végén neked legyen több korongod a táblán, mint a gépnek.';

  @override
  String get g38Rule1 => 'Te vagy a fekete (●), és mindig te kezdesz.';

  @override
  String get g38Rule2 =>
      'A lépéssel a gép korongjainak egy sorát kell közrefognod a lerakott korongod és egy másik saját korongod között.';

  @override
  String get g38Rule3 =>
      'Minden közrefogott korong a te színedre fordul, minden irányban egyszerre.';

  @override
  String get g38Rule4 =>
      'Ha nincs szabályos lépésed, passzolsz, és az ellenfél jön újra.';

  @override
  String get g38Rule5 => 'A játék akkor ér véget, ha egyik fél sem tud lépni.';

  @override
  String get g38Tip1 =>
      'A sarkok sosem fordíthatók vissza — ezek a tábla legerősebb mezői.';

  @override
  String get g38Tip2 =>
      'Kerüld az üres sarok melletti mezőket; általában átadják a sarkot.';

  @override
  String get g38Tip3 =>
      'A korai nagy előny csapda. A játék közepén a kevesebb korong gyakran több későbbi lehetőséget jelent.';

  @override
  String g38DrawEach(Object count) {
    return 'Döntetlen — mindkettőtöknek $count.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'Győztél: $you–$cpu.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'A gép nyert: $cpu–$you.';
  }

  @override
  String get g38Passed => 'A gép nem tudott lépni — újra te jössz.';

  @override
  String get g38DrawBanner => 'A tábla egyenlően oszlott meg';

  @override
  String get g38Won => 'Neked lett több korongod';

  @override
  String get g38Lost => 'A gépnek lett több korongja';

  @override
  String get g38BlackDisc => 'fekete korong';

  @override
  String get g38WhiteDisc => 'fehér korong';

  @override
  String get g38Playable => 'léphető';

  @override
  String get g39Objective =>
      'Találd meg a mattot kikényszerítő lépést. Mindig világos kezd.';

  @override
  String get g39Rule1 =>
      'Koppints az egyik bábudra, majd arra a mezőre, ahová lépnie kell.';

  @override
  String get g39Rule2 => 'A szabályosan elérhető mezők meg vannak jelölve.';

  @override
  String get g39Rule3 =>
      'Az egylépéses matthoz egy lépés kell; a kétlépéseshez egy második is sötét válasza után.';

  @override
  String get g39Rule4 =>
      'Minden valóban mattot adó lépés elfogadott, nem csak az eltárolt megoldás.';

  @override
  String get g39Tip1 =>
      'Először a sakkokat keresd, majd nézd meg, melyikre nincs válasza a királynak.';

  @override
  String get g39Tip2 =>
      'A menekülőmező nélküli királyt gyakran azért lehet mattolni, mert a saját bábui állják el az útját.';

  @override
  String get g39Tip3 =>
      'A Megoldás gomb lejátssza a megoldást, ha inkább megnéznéd.';

  @override
  String get g39Solved => 'Sakk-matt — szép volt.';

  @override
  String get g39FinishIt => 'Most fejezd be.';

  @override
  String g39Replied(Object move) {
    return 'Sötét válasza: $move. Most fejezd be.';
  }

  @override
  String get g39Wrong => 'Nem ez — próbáld újra.';

  @override
  String get g39Puzzles => 'Feladványok';

  @override
  String g39AllOption(Object count) {
    return 'Minden feladvány ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'Matt egy lépésben ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'Matt két lépésben — nehezebb ($count)';
  }

  @override
  String get g39Reveal => 'Megoldás mutatása';

  @override
  String get g39MateIn1 => 'Matt 1 lépésben';

  @override
  String get g39MateIn2 => 'Matt 2 lépésben';

  @override
  String get commonPuzzlePrevious => 'Előző feladvány';

  @override
  String get commonPuzzleNext => 'Következő feladvány';

  @override
  String g39Title1(Object piece) {
    return 'Matt 1 lépésben — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return 'Matt 2 lépésben — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'Kulcsbábu: $piece, mező: $square. Egyik lépése azonnal véget vet a játszmának.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'Kulcsbábu: $piece, mező: $square. Vele kezdj — sötét minden válasza mattba fut.';
  }

  @override
  String get g39King => 'Király';

  @override
  String get g39Queen => 'Vezér';

  @override
  String get g39Rook => 'Bástya';

  @override
  String get g39Bishop => 'Futó';

  @override
  String get g39Knight => 'Huszár';

  @override
  String get g39Pawn => 'Gyalog';

  @override
  String get g39WhiteKing => 'fehér király';

  @override
  String get g39WhiteQueen => 'fehér vezér';

  @override
  String get g39WhiteRook => 'fehér bástya';

  @override
  String get g39WhiteBishop => 'fehér futó';

  @override
  String get g39WhiteKnight => 'fehér huszár';

  @override
  String get g39WhitePawn => 'fehér gyalog';

  @override
  String get g39BlackKing => 'fekete király';

  @override
  String get g39BlackQueen => 'fekete vezér';

  @override
  String get g39BlackRook => 'fekete bástya';

  @override
  String get g39BlackBishop => 'fekete futó';

  @override
  String get g39BlackKnight => 'fekete huszár';

  @override
  String get g39BlackPawn => 'fekete gyalog';

  @override
  String get g40Objective =>
      'Üsd le a gép összes korongját, vagy ne hagyj neki lépést.';

  @override
  String get g40Rule1 =>
      'Te vagy a piros, és te lépsz először, felfelé a táblán.';

  @override
  String get g40Rule2 => 'A korongok egy mezőt lépnek átlósan, sötét mezőre.';

  @override
  String get g40Rule3 =>
      'Ugorj át egy szomszédos ellenséges korongot, hogy leüsd.';

  @override
  String get g40Rule4 => 'Az ütés kötelező — ha lehet ugrani, ugranod kell.';

  @override
  String get g40Rule5 =>
      'Ha az ugrás folytatható, ugyanabban a lépésben folytatnod kell.';

  @override
  String get g40Rule6 =>
      'Az utolsó sort elérő korongból dáma lesz, amely mindkét irányba léphet.';

  @override
  String get g40Tip1 =>
      'Mivel az ütés kötelező, egy korong felajánlásával oda csalhatod a gépet, ahová nem akart menni.';

  @override
  String get g40Tip2 =>
      'Ha megtartod a hátsó sorodat, a gép nem tud dámát csinálni.';

  @override
  String get g40Tip3 =>
      'Ha 80 körön át nincs ütés vagy sima korong lépése, a játszma döntetlen.';

  @override
  String get g40DrawStatus => 'Döntetlen — egy ideje nincs előrelépés.';

  @override
  String get g40KeepJumping => 'Ugorj tovább — kötelező.';

  @override
  String get g40MustCapture => 'Ütnöd kell.';

  @override
  String get g40YourTurn => 'Te jössz — te vagy a piros.';

  @override
  String get g40DrawBanner => 'Egyik fél sem tudott előrelépni';

  @override
  String get g40Won => 'Letisztítottad a táblát';

  @override
  String get g40Lost => 'A gép letisztította a táblát';

  @override
  String get g40RedPiece => 'piros korong';

  @override
  String get g40RedKing => 'piros dáma';

  @override
  String get g40BlackPiece => 'fekete korong';

  @override
  String get g40BlackKing => 'fekete dáma';

  @override
  String get g40Movable => 'léphet';

  @override
  String commonColumn(Object column) {
    return '$column. oszlop';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return '$column. oszlop, $position. lap';
  }

  @override
  String get commonFaceDown => 'lefordítva';

  @override
  String commonFoundation(Object suit) {
    return 'Alaphalom: $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$suit $rank';
  }

  @override
  String get commonRankAce => 'Ász';

  @override
  String get commonRankJack => 'Bubi';

  @override
  String get commonRankQueen => 'Dáma';

  @override
  String get commonRankKing => 'Király';

  @override
  String get commonSuitSpades => 'pikk';

  @override
  String get commonSuitHearts => 'kőr';

  @override
  String get commonSuitDiamonds => 'káró';

  @override
  String get commonSuitClubs => 'treff';

  @override
  String get commonHome => 'Hazaért';

  @override
  String get commonNewDeal => 'Új osztás';

  @override
  String get commonAllFoundations => 'Mind a négy alaphalom kész.';

  @override
  String get commonTapDestination => 'Koppints oda, ahová a lapot teszed.';

  @override
  String get commonHint => 'Segítség';

  @override
  String get commonOpponent => 'Ellenfél';

  @override
  String commonPlayingLevel(Object level) {
    return 'Szint: $level';
  }

  @override
  String get commonNotRecordedHint =>
      'Nem számít rekordnak — segítséget kértél';

  @override
  String get commonLeft => 'Hátra';

  @override
  String get commonGiven => 'megadott';

  @override
  String get commonPlayable => 'kijátszható';

  @override
  String get g41Objective =>
      'Tüntesd el mind a 144 lapkát egyforma párok levételével.';

  @override
  String get g41Rule1 =>
      'Egy lapka akkor szabad, ha nincs rajta semmi, és a bal vagy a jobb oldala üres.';

  @override
  String get g41Rule2 => 'Koppints két egyforma szabad lapkára a levételükhöz.';

  @override
  String get g41Rule3 =>
      'Bármelyik virág párja bármelyik virág, bármelyik évszaké pedig bármelyik évszak.';

  @override
  String get g41Rule4 =>
      'Ha elfogynak a lépések, a keverés újraosztja a táblán maradt lapkákat.';

  @override
  String get g41Tip1 =>
      'Minden leosztás kirakható, de nem minden szabályos lépés vezet győzelemhez.';

  @override
  String get g41Tip2 =>
      'Először a legfelső és a sorvégi lapkákat vedd le — ezek szabadítják fel a legtöbbet.';

  @override
  String get g41Tip3 =>
      'A visszavonás segít, ha elakadsz; a segítség olyan párt mutat, amellyel még kirakható a tábla.';

  @override
  String get g41Cleared => 'Letisztítva.';

  @override
  String get g41NoMovesUndo => 'Nincs lépés — vond vissza vagy keverj.';

  @override
  String get g41NoMovesShuffle => 'Nincs több lépés — keverj a folytatáshoz.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count lapka.',
      one: 'Még $count lapka.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'Keverés';

  @override
  String get g41Shuffles => 'Keverések';

  @override
  String get g41NoShuffle => 'Keverés nélkül kirakva';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kirakva $count keveréssel',
      one: 'Kirakva $count keveréssel',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return '$slot. lapka';
  }

  @override
  String get g41Free => 'szabad';

  @override
  String get g41Blocked => 'lefogott';

  @override
  String get g41Hinted => 'javasolt';

  @override
  String g41Circles(Object number) {
    return 'Karika $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'Bambusz $number';
  }

  @override
  String g41Characters(Object number) {
    return 'Írásjel $number';
  }

  @override
  String get g41WindEast => 'Keleti szél';

  @override
  String get g41WindSouth => 'Déli szél';

  @override
  String get g41WindWest => 'Nyugati szél';

  @override
  String get g41WindNorth => 'Északi szél';

  @override
  String get g41DragonRed => 'Vörös sárkány';

  @override
  String get g41DragonGreen => 'Zöld sárkány';

  @override
  String get g41DragonWhite => 'Fehér sárkány';

  @override
  String g41Flower(Object number) {
    return 'Virág $number';
  }

  @override
  String g41Season(Object number) {
    return 'Évszak $number';
  }

  @override
  String get g42Objective =>
      'Építsd fel mind a négy alaphalmot ásztól királyig.';

  @override
  String get g42Rule1 =>
      'Koppints egy lapra a felvételéhez, majd oda, ahová teszed. A visszavonás visszaveszi a lépést, és maga is lépésnek számít.';

  @override
  String get g42Rule2 =>
      'Az asztali oszlopokban a lapok lefelé, váltakozó színben rakhatók egymásra.';

  @override
  String get g42Rule3 => 'Üres oszlopot csak király kezdhet.';

  @override
  String get g42Rule4 =>
      'Több lap csak akkor mozgatható együtt, ha már sorban áll.';

  @override
  String get g42Rule5 =>
      'Koppints a talonra egy lap felfordításához — vagy hármasával, ahol csak a felső játszható ki, ha a menüben a Három lap húzása módot választod. Ha elfogy, a talon újraindul.';

  @override
  String get g42Tip1 =>
      'A lefordított lapokat minél előbb fordítsd fel — a betemetett oszlop holt teher.';

  @override
  String get g42Tip2 =>
      'Ha túl korán küldesz lapot az alaphalomra, elakadhat az, amelyiknek szüksége lett volna rá. Mindig visszaveheted.';

  @override
  String get g42Tip3 => 'Ha minden lap látszik, a befejezés gomb veszi át.';

  @override
  String get g42EveryCardUp => 'Minden lap látszik — fejezd be.';

  @override
  String g42HomeCount(Object count) {
    return 'Hazaért: $count az 52-ből.';
  }

  @override
  String get g42Draw => 'Húzás';

  @override
  String get g42DrawOne => 'Egy lap húzása';

  @override
  String get g42DrawThree => 'Három lap — nehezebb';

  @override
  String get g42Finish => 'Befejezés';

  @override
  String get g42StockRecycle => 'Üres talon, koppints az újraindításhoz';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Talon, $count lap',
      one: 'Talon, $count lap',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'Eldobott';

  @override
  String get g43Objective =>
      'Építsd fel mind a négy alaphalmot ásztól királyig.';

  @override
  String get g43Rule1 => 'Minden lap kezdettől látszik — semmi sincs elrejtve.';

  @override
  String get g43Rule2 =>
      'A visszavonás visszaveszi a lépést, és maga is lépésnek számít.';

  @override
  String get g43Rule3 =>
      'Az asztali oszlopokban a lapok lefelé, váltakozó színben rakhatók egymásra.';

  @override
  String get g43Rule4 => 'Üres oszlopot bármelyik lap kezdhet.';

  @override
  String get g43Rule5 => 'Egy szabad helyre egy lap fér.';

  @override
  String get g43Rule6 =>
      'Több lap csak akkor mozgatható, ha a szabad helyek segítségével egyenként is átvihető lenne.';

  @override
  String get g43Tip1 =>
      'A mozgatási korlát (szabad helyek + 1) × 2 minden üres oszlopra, ezért a szabad helyek teszik lehetővé, hogy egyáltalán bármit mozgass.';

  @override
  String get g43Tip2 =>
      'Egy oszlop kiürítése többet ér, mint hinnéd — megduplázza, mennyit tudsz átvinni.';

  @override
  String get g43Tip3 =>
      'Szinte minden leosztás megnyerhető, ezért a zsákutca általában rossz lépés, nem balszerencse.';

  @override
  String get g43NoMoves => 'Nincs több lépés — ossz újra.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lap a kezedben — koppints a célhelyre.',
      one: '$count lap a kezedben — koppints a célhelyre.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Egyszerre $count lap mozgatható.',
      one: 'Egyszerre $count lap mozgatható.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return '$number. szabad hely';
  }

  @override
  String get g44Objective =>
      'Építs nyolc sort királytól ászig. Minden teljes sor lekerül a tábláról.';

  @override
  String get g44Rule1 =>
      'Lapot pontosan eggyel nagyobb rangúra tehetsz — a 7-es a 8-asra kerül.';

  @override
  String get g44Rule2 => 'A csökkenő sor egyben mozog, ha nincs rajta más.';

  @override
  String get g44Rule3 => 'Üres oszlopot bármelyik lap kezdhet.';

  @override
  String get g44Rule4 =>
      'Az osztás minden oszlopra egy lapot tesz, de csak ha egyik oszlop sem üres.';

  @override
  String get g44Rule5 => 'A felszabaduló lefordított lap felfordul.';

  @override
  String get g44Tip1 =>
      'Üríts ki egy oszlopot, amikor lehet — a királyt csak oda teheted.';

  @override
  String get g44Tip2 =>
      'Osztás előtt nézd meg, hogy minden oszlop tudja-e fogadni az érkező lapot; a rossz osztásból nehéz felállni.';

  @override
  String get g44Tip3 =>
      'A visszavonás az utolsó osztásig korlátlan, ezért bátran kipróbálhatsz bármit.';

  @override
  String get g44AllRuns => 'Mind a nyolc sor kész.';

  @override
  String get g44HoldingOne => 'Egy lap a kezedben — koppints a helyére.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lap a kezedben — koppints a helyükre.',
      one: '$count lap a kezedben — koppints a helyére.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'Nincs lépés, és nincs mit visszavonni.';

  @override
  String get g44FillEmpty => 'Osztás előtt töltsd ki az üres oszlopot.';

  @override
  String get g44NoMoves => 'Nincs több lépés — vond vissza, vagy ossz újra.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count osztás',
      one: 'Még $count osztás',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lefordított lap.',
      one: '$count lefordított lap.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'Sorok';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return '$total sorból $done kész';
  }

  @override
  String g44Deal(Object count) {
    return 'Osztás ($count)';
  }

  @override
  String get g44CanDrop => 'ide teheted';

  @override
  String get g45Objective =>
      'A végén több kő legyen a táradban, mint az ellenfélében.';

  @override
  String get g45Rule1 => 'Koppints a hat gödröd egyikére a kövei felvételéhez.';

  @override
  String get g45Rule2 =>
      'A kövek az óramutató járásával ellentétesen, gödrönként egyesével hullanak, a saját táradba is, de az ellenfélébe soha.';

  @override
  String get g45Rule3 => 'Ha az utolsó kő a táradba esik, újra te lépsz.';

  @override
  String get g45Rule4 =>
      'Ha a saját oldaladon üres gödörbe esik, elfogod azt a követ és a szemközti gödör teljes tartalmát.';

  @override
  String get g45Rule5 =>
      'Ha az egyik oldalon elfogynak a kövek, a maradék a másik játékosé.';

  @override
  String get g45Tip1 =>
      'A ráadáslépések láncba fűzhetők — keress olyan gödröt, amelynek a kövei pontosan a táradig érnek, majd keress újra.';

  @override
  String get g45Tip2 =>
      'A saját oldaladon lévő üres gödör lehetőség az elfogásra.';

  @override
  String get g45Tip3 =>
      'Figyeld, mit hagy a lépésed az ellenfél üres gödreivel szemben.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'Győztél: $you–$opponent.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'Az ellenfél nyert: $opponent–$you.';
  }

  @override
  String g45Draw(Object count) {
    return 'Döntetlen, mindkettőtöknek $count.';
  }

  @override
  String get g45Thinking => 'Az ellenfél gondolkodik…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count követ elfogtál.',
      one: '$count követ elfogtál.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'Ráadás — újra te jössz.';

  @override
  String get g45OpponentFreeTurn => 'Az ellenfél ráadáslépést kapott.';

  @override
  String get g45YourTurn => 'Te jössz — koppints az egyik gödrödre.';

  @override
  String g45OpponentPit(Object number) {
    return 'Ellenfél gödre: $number';
  }

  @override
  String g45YourPit(Object number) {
    return 'A te gödröd: $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, $count kő',
      one: '$place, $count kő',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'Saját tár';

  @override
  String get g45OpponentStore => 'Ellenfél tára';

  @override
  String get g46Objective => 'Vidd át az egész tornyot egy másik rúdra.';

  @override
  String get g46Rule1 =>
      'Koppints egy rúdra a felső korong felemeléséhez, majd oda, ahová teszed.';

  @override
  String get g46Rule2 => 'Egyszerre csak egy korong mozoghat.';

  @override
  String get g46Rule3 => 'Korong sosem kerülhet nála kisebbre.';

  @override
  String get g46Rule4 => 'Bármelyik másik rúdra átviheted, mindkettő számít.';

  @override
  String get g46Tip1 =>
      'N korong legalább 2^N − 1 lépést igényel: háromnál 7, hatnál 63.';

  @override
  String get g46Tip2 =>
      'N korong átviteléhez előbb N−1 korongot kell félretenni — ez a feladvány egy mondatban.';

  @override
  String get g46Tip3 =>
      'A visszavonás ingyen van — a lépést is levonja a számlálóból.';

  @override
  String g46SolvedPerfect(Object count) {
    return 'Megoldva $count lépésben — ennél kevesebb nem lehet.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return 'Megoldva $moves lépésben, $wasted lépéssel több a szükségesnél.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'Próbáld: $disc. korong, $from → $to.';
  }

  @override
  String get g46TapPeg => 'Koppints egy rúdra a lerakáshoz.';

  @override
  String g46MovesLeft(Object count) {
    return 'Innen legalább $count lépés.';
  }

  @override
  String get g46BestPossible => 'Minimum';

  @override
  String g46PerfectBanner(Object count) {
    return 'Tökéletes — $count lépés';
  }

  @override
  String g46FewestFor(Object count) {
    return '$count korongnál ez a lehető legkevesebb';
  }

  @override
  String g46FewestIs(Object count) {
    return '$count a lehető legkevesebb';
  }

  @override
  String get g46Discs => 'Korongok';

  @override
  String g46Peg(Object name) {
    return '$name rúd';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'korongok: $list';
  }

  @override
  String get g46HintTarget => 'javasolt cél';

  @override
  String get g47Objective =>
      'Juss el a bal felső sarokból a jobb alsó csillagig.';

  @override
  String get g47Rule1 =>
      'Húzz a labirintuson, vagy használd a nyilakat az egy mezős lépéshez.';

  @override
  String get g47Rule2 => 'A falak megállítanak — csak nyíláson léphetsz át.';

  @override
  String get g47Rule3 =>
      'Minden labirintusban pontosan egy út vezet bármely két mező között.';

  @override
  String get g47Rule4 =>
      'A visszafelé tett lépés is számít, így a rossz kanyar kétszer kerül lépésbe.';

  @override
  String get g47Tip1 =>
      'A segítség a jelenlegi helyedről mutatja a legrövidebb út következő lépését, nem a rajttól.';

  @override
  String get g47Tip2 =>
      'A segítséggel teljesített menet nem kerül rekordként mentésre.';

  @override
  String get g47Tip3 =>
      'Ha végig az egyik falat követed, a labirintusból mindig kijutsz, de ritkán a legrövidebb úton.';

  @override
  String g47SolvedPerfect(Object count) {
    return 'Megoldva $count lépéssel — ennél kevesebb nem lehet.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return 'Megoldva $steps lépéssel — $optimal is elég lett volna.';
  }

  @override
  String get g47RouteShown => 'Az útvonal látszik.';

  @override
  String get g47KeepGoing => 'Csak így!';

  @override
  String g47TryMoving(Object direction) {
    return 'Próbálj erre lépni: $direction.';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'Innen legalább $count lépés.';
  }

  @override
  String get g47BackToStart => 'Vissza a rajthoz';

  @override
  String get g47Steps => 'Lépés';

  @override
  String get g47Shortest => 'Legrövidebb';

  @override
  String g47PerfectBanner(Object count) {
    return 'Tökéletes út — $count lépés';
  }

  @override
  String g47SolvedBanner(Object count) {
    return 'Megoldva $count lépéssel';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'A legrövidebb út $count lépés volt';
  }

  @override
  String get g47NewMaze => 'Új labirintus';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'Labirintus, $size×$size. Helyed: $row. sor, $col. oszlop. Lépések a célig: $steps.';
  }

  @override
  String get g47Solve => 'Megoldás';

  @override
  String g47Move(Object direction) {
    return 'Lépés: $direction';
  }

  @override
  String get g47Blocked => 'elzárva';

  @override
  String get g48Objective =>
      'Nézd meg, hogyan talál két keresőalgoritmus legrövidebb utat ugyanazon a rácson, és mennyire másképp dolgoznak.';

  @override
  String get g48Rule1 =>
      'Húzz a rácson falak rajzolásához, vagy koppints egyre a törléséhez.';

  @override
  String get g48Rule2 => 'A zöld sarok a rajt, a piros sarok a cél.';

  @override
  String get g48Rule3 =>
      'A szélességi keresés minden irányba egyenletesen terjed.';

  @override
  String get g48Rule4 =>
      'Az A* a hátralévő távolságot használja iránytűnek, ezért a cél felé tart.';

  @override
  String get g48Rule5 =>
      'Mindkettő mindig legrövidebb utat ad — a különbség az, mennyi munkába kerül megtalálni.';

  @override
  String get g48Tip1 =>
      'Futtasd mindkettőt ugyanazon a rácson: az A* általában alig több mint fele annyi mezőt vizsgál meg.';

  @override
  String get g48Tip2 =>
      'Zárj el egy folyosót, és az A* elveszti az előnyét — a becslés csak akkor segít, ha az egyenes irány nagyjából helyes.';

  @override
  String get g48Tip3 =>
      'A véletlen rácsok mindig hagynak nyitott utat, így a keresés csak akkor hiúsul meg, ha te zárod el.';

  @override
  String get g48Searching => 'Keresés…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'Rajzolj falakat, majd futtasd: $algorithm.';
  }

  @override
  String get g48NoRouteRemove =>
      'Nincs út — törölj egy falat, vagy sorsolj újat.';

  @override
  String get g48NoRoute => 'Nincs út a célig.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm $count mezővel kevesebbet vizsgált, mint $other.';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm $count mezővel többet vizsgált, mint $other.';
  }

  @override
  String get g48Same => 'Mindkettő ugyanannyi mezőt vizsgált meg.';

  @override
  String g48Found(Object steps, Object cells) {
    return 'Út találva: $steps lépés, megvizsgált mezők: $cells.';
  }

  @override
  String get g48LookedAt => 'Vizsgált';

  @override
  String get g48Route => 'Út';

  @override
  String get g48BestAStar => 'A* rekord';

  @override
  String g48Run(Object algorithm) {
    return 'Futtatás: $algorithm';
  }

  @override
  String get g48Random => 'Véletlen';

  @override
  String get g48Clear => 'Törlés';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm: megvizsgált mezők: $cells, út: $steps lépés';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: $cells mező · $steps lépés';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'Rács, falak: $walls. Átvizsgált mezők: $cells.';
  }

  @override
  String get g48NoRouteShown => 'Nincs megjelenített út.';

  @override
  String g48RouteOf(Object steps) {
    return '$steps lépéses út.';
  }

  @override
  String get g48BfsDesc => 'Egyenletesen minden irányba halad.';

  @override
  String get g48AStarDesc => 'A cél felé tart a Manhattan-távolság alapján.';

  @override
  String get g49Objective =>
      'Kösd össze a szigeteket hidakkal úgy, hogy mindegyiknek pontosan annyi hídja legyen, amennyi a száma, és mind egy csoportot alkosson.';

  @override
  String get g49Rule1 =>
      'Koppints egy szigetre, majd egy másikra, hogy hidat építs közéjük.';

  @override
  String get g49Rule2 =>
      'Ugyanarra a párra újra koppintva dupla híd lesz, még egyszer koppintva törlődik.';

  @override
  String get g49Rule3 =>
      'A hidak vízszintesen vagy függőlegesen futnak — átlósan sosem.';

  @override
  String get g49Rule4 =>
      'A hidak nem keresztezhetik egymást, és nem mehetnek át szigeten.';

  @override
  String get g49Rule5 =>
      'Egy sziget akkor kész, ha a hídjai száma megegyezik a számával.';

  @override
  String get g49Tip1 =>
      'A 8-as szigetnek mind a négy irányba két híd kell, így ezeket mindig biztonsággal megrajzolhatod először.';

  @override
  String get g49Tip2 =>
      'Az 1-est a másik 1-essel sosem lehet összekötni — ez elzárná őket a többiektől.';

  @override
  String get g49Tip3 =>
      'Nem elég, ha minden szám stimmel: a szigeteknek mind egyetlen csoportba kell kapcsolódniuk.';

  @override
  String get g49Building => 'Feladvány készül…';

  @override
  String get g49Connected => 'Minden sziget összekötve.';

  @override
  String g49NeedsMore(Object count) {
    return 'Koppints egy másik szigetre — ennek még $count híd kell.';
  }

  @override
  String get g49IslandDone =>
      'Ez a sziget kész. Koppints egy másikra a kapcsoláshoz.';

  @override
  String get g49NotConnected =>
      'Minden szám stimmel, de a szigetek nem mind kapcsolódnak össze.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count szigetnek kell híd.',
      one: 'Még $count szigetnek kell híd.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'Hidak törlése';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'Sziget: $row. sor, $col. oszlop, kell $needed, megvan $built';
  }

  @override
  String get g49Done => 'kész';

  @override
  String get g50Objective =>
      'Tölts ki minden üres mezőt 0-val vagy 1-gyel úgy, hogy egy szabályt se sérts.';

  @override
  String get g50Rule1 =>
      'Egy mező koppintásra váltakozik: üres, 0, 1, újra üres.';

  @override
  String get g50Rule2 =>
      'Három azonos számjegy nem állhat egymás mellett, sem vízszintesen, sem függőlegesen.';

  @override
  String get g50Rule3 =>
      'Minden sorban és oszlopban ugyanannyi 0 van, mint 1-es.';

  @override
  String get g50Rule4 =>
      'Nem lehet két egyforma sor, és nem lehet két egyforma oszlop.';

  @override
  String get g50Rule5 =>
      'A megadott számjegyek árnyékoltak, és nem változtathatók meg.';

  @override
  String get g50Tip1 =>
      'Egy 0 0 pár mindkét oldalára 1-est kényszerít — ezt keresd először.';

  @override
  String get g50Tip2 =>
      'Két azonos számjegy közötti hézagba, 1 _ 1, a másik számjegy kerül.';

  @override
  String get g50Tip3 =>
      'Ha egy sorban már megvan az összes 1-es, a többi mező 0.';

  @override
  String get g50AllRules => 'Minden szabály teljesül.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mező sért szabályt.',
      one: '$count mező sért szabályt.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'A rács betelt, de valami nem jó.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count kitöltendő mező.',
      one: 'Még $count kitöltendő mező.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'Hibák elrejtése';

  @override
  String get commonShowMistakes => 'Hibák mutatása';

  @override
  String get commonClearEntries => 'Beírásaim törlése';

  @override
  String get commonRevealCell => 'Mező felfedése';

  @override
  String get commonBreaksRule => 'szabályt sért';

  @override
  String get g51Objective =>
      'Derítsd ki, melyik házhoz melyik érték tartozik minden kategóriából — majd válaszolj a kérdésre.';

  @override
  String get g51Rule1 => 'A házak sorban állnak, balról 1-től számozva.';

  @override
  String get g51Rule2 =>
      'A Klasszikus a híres ötházas fejtörő. A Könnyű, a Közepes és a Nehéz mindig új, 3, 4 vagy 5 házas fejtörőt ad.';

  @override
  String get g51Rule3 =>
      'Minden érték pontosan egy házban szerepel, ezért a rács egyik sorában sem ismétlődik érték.';

  @override
  String get g51Rule4 =>
      'Koppints egy mezőre az adott kategória értékeinek váltogatásához.';

  @override
  String get g51Rule5 => 'A nyomok pontosan egy elrendezést határoznak meg.';

  @override
  String get g51Tip1 =>
      '„A norvég az első házban lakik” és „a középső ház lakója tejet iszik” — mindkettő rögtön kitölt egy mezőt, kezdd ezekkel.';

  @override
  String get g51Tip2 =>
      'A „mellette” bármelyik oldalt jelentheti; a „közvetlenül balra” nem.';

  @override
  String get g51Tip3 =>
      'A nyomok listája egy koppintásra van, és kiemeli azokat, amelyeknek a rácsod ellentmond.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question Válasz: $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nyomnak ellentmondasz.',
      one: '$count nyomnak ellentmondasz.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => 'Egy érték kétszer szerepel ugyanabban a sorban.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count kiderítendő mező.',
      one: 'Még $count kiderítendő mező.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'Fejtörő';

  @override
  String get g51ClassicOption => 'Klasszikus (5 ház)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level ($houses ház, mindig új)';
  }

  @override
  String get g51ClearGrid => 'Rács törlése';

  @override
  String get g51StopChecking => 'Ellenőrzés vége';

  @override
  String get g51CheckWork => 'Ellenőrzés';

  @override
  String get g51StartOver => 'Elölről';

  @override
  String get g51NewRiddle => 'Új fejtörő';

  @override
  String get g51ClassicLine => 'Klasszikus fejtörő · 5 ház';

  @override
  String g51SizeLine(Object level, Object houses) {
    return '$level fejtörő · $houses ház';
  }

  @override
  String get g51Grid => 'Rács';

  @override
  String get g51Clues => 'Nyomok';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return '$number. nyom. $clue';
  }

  @override
  String get g51Contradicts => 'A rácsod ennek ellentmond.';

  @override
  String g51House(Object number) {
    return '$number. ház';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, $house. ház';
  }

  @override
  String get g51UsedTwice => 'kétszer szerepel';

  @override
  String get g51Wrong => 'rossz';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return 'A(z) $house. házban lakik: $who.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return 'Ugyanaz a személy: $a és $b.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return 'Balról jobbra egymás mellett lakik: $a, majd $b.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return 'Egymás szomszédja: $a és $b.';
  }

  @override
  String g51Question(Object who) {
    return 'Ki $who?';
  }

  @override
  String get g51ClassicQuestion => 'Kié a hal?';

  @override
  String get g51Classic1 => 'A brit a piros házban lakik.';

  @override
  String get g51Classic2 => 'A svéd kutyát tart.';

  @override
  String get g51Classic3 => 'A dán teát iszik.';

  @override
  String get g51Classic4 => 'A zöld ház közvetlenül a fehér háztól balra áll.';

  @override
  String get g51Classic5 => 'A zöld ház lakója kávét iszik.';

  @override
  String get g51Classic6 => 'Aki Marlborót szív, madarat tart.';

  @override
  String get g51Classic7 => 'A sárga ház lakója Dunhillt szív.';

  @override
  String get g51Classic8 => 'A középső ház lakója tejet iszik.';

  @override
  String get g51Classic9 => 'A norvég az első házban lakik.';

  @override
  String get g51Classic10 => 'A Blendet szívó ember a macskatartó szomszédja.';

  @override
  String get g51Classic11 => 'A lovat tartó ember a Dunhillt szívó szomszédja.';

  @override
  String get g51Classic12 => 'A BlueMastert szívó ember sört iszik.';

  @override
  String get g51Classic13 => 'A német Prince-t szív.';

  @override
  String get g51Classic14 => 'A norvég a kék ház szomszédja.';

  @override
  String get g51Classic15 =>
      'A Blendet szívó embernek van vizet ivó szomszédja.';

  @override
  String get g51CatNationality => 'Nemzetiség';

  @override
  String get g51CatColour => 'Szín';

  @override
  String get g51CatPet => 'Állat';

  @override
  String get g51CatDrink => 'Ital';

  @override
  String get g51CatHobby => 'Hobbi';

  @override
  String get g51CatSmoke => 'Cigaretta';

  @override
  String get g51VBrit => 'Brit';

  @override
  String get g51VSwede => 'Svéd';

  @override
  String get g51VDane => 'Dán';

  @override
  String get g51VNorwegian => 'Norvég';

  @override
  String get g51VGerman => 'Német';

  @override
  String get g51VItalian => 'Olasz';

  @override
  String get g51VRed => 'Piros';

  @override
  String get g51VGreen => 'Zöld';

  @override
  String get g51VWhite => 'Fehér';

  @override
  String get g51VYellow => 'Sárga';

  @override
  String get g51VBlue => 'Kék';

  @override
  String get g51VOrange => 'Narancs';

  @override
  String get g51VDog => 'Kutya';

  @override
  String get g51VCat => 'Macska';

  @override
  String get g51VBird => 'Madár';

  @override
  String get g51VHorse => 'Ló';

  @override
  String get g51VFish => 'Hal';

  @override
  String get g51VRabbit => 'Nyúl';

  @override
  String get g51VTea => 'Tea';

  @override
  String get g51VCoffee => 'Kávé';

  @override
  String get g51VMilk => 'Tej';

  @override
  String get g51VJuice => 'Lé';

  @override
  String get g51VWater => 'Víz';

  @override
  String get g51VCocoa => 'Kakaó';

  @override
  String get g51VBeer => 'Sör';

  @override
  String get g51VChess => 'Sakk';

  @override
  String get g51VPainting => 'Festés';

  @override
  String get g51VGardening => 'Kertészkedés';

  @override
  String get g51VCycling => 'Bringázás';

  @override
  String get g51VMusic => 'Zene';

  @override
  String get g51VReading => 'Olvasás';

  @override
  String get g51PBrit => 'a brit';

  @override
  String get g51PSwede => 'a svéd';

  @override
  String get g51PDane => 'a dán';

  @override
  String get g51PNorwegian => 'a norvég';

  @override
  String get g51PGerman => 'a német';

  @override
  String get g51PItalian => 'az olasz';

  @override
  String get g51PRed => 'a piros ház lakója';

  @override
  String get g51PGreen => 'a zöld ház lakója';

  @override
  String get g51PWhite => 'a fehér ház lakója';

  @override
  String get g51PYellow => 'a sárga ház lakója';

  @override
  String get g51PBlue => 'a kék ház lakója';

  @override
  String get g51POrange => 'a narancssárga ház lakója';

  @override
  String get g51PDog => 'a kutya gazdája';

  @override
  String get g51PCat => 'a macska gazdája';

  @override
  String get g51PBird => 'a madár gazdája';

  @override
  String get g51PHorse => 'a ló gazdája';

  @override
  String get g51PFish => 'a hal gazdája';

  @override
  String get g51PRabbit => 'a nyúl gazdája';

  @override
  String get g51PTea => 'a teaivó';

  @override
  String get g51PCoffee => 'a kávéivó';

  @override
  String get g51PMilk => 'a tejivó';

  @override
  String get g51PJuice => 'a léivó';

  @override
  String get g51PWater => 'a vízivó';

  @override
  String get g51PCocoa => 'a kakaóivó';

  @override
  String get g51PChess => 'a sakkozó';

  @override
  String get g51PPainting => 'a festő';

  @override
  String get g51PGardening => 'a kertész';

  @override
  String get g51PCycling => 'a bringás';

  @override
  String get g51PMusic => 'a zenész';

  @override
  String get g51PReading => 'az olvasó';

  @override
  String get commonClearCell => 'Mező törlése';

  @override
  String get commonPickCellFirst => 'előbb válassz mezőt';

  @override
  String get commonRepeated => 'ismétlődik';

  @override
  String commonNumberButton(Object number) {
    return 'Szám: $number';
  }

  @override
  String commonNumberCell(Object number) {
    return 'szám: $number';
  }

  @override
  String get g52Objective =>
      'Tegyél két csillagot minden sorba, oszlopba és körülhatárolt tartományba.';

  @override
  String get g52Rule1 =>
      'Egy koppintás csillagot tesz, a második kizárja a mezőt, a harmadik törli.';

  @override
  String get g52Rule2 => 'Két csillag sosem érintkezhet — átlósan sem.';

  @override
  String get g52Rule3 =>
      'Minden sor, oszlop és tartomány pontosan két csillagot kap, nem többet.';

  @override
  String get g52Rule4 =>
      'A pöttyök csak a saját jegyzeteid; a szabályokat nem érintik.';

  @override
  String get g52Tip1 =>
      'Ha egy tartomány két sorba szorul, mindkettőt használnia kell, így e sorok többi mezője kizárható.';

  @override
  String get g52Tip2 =>
      'Ha egy sorban megvan a két csillag, zárd ki a többit — ez általában eldönt egy szomszédos tartományt.';

  @override
  String get g52Tip3 =>
      'Egy csillag kizárja a körülötte lévő nyolc mezőt — ez a tábla legerősebb következtetése.';

  @override
  String get g52AllStars =>
      'Minden sorban, oszlopban és tartományban két csillag van.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count csillag sért szabályt.',
      one: '$count csillag sért szabályt.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong => 'Minden csillag a táblán, de valami nem jó.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count csillagot kell lerakni.',
      one: 'Még $count csillagot kell lerakni.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'Jelöléseim törlése';

  @override
  String get g52Stars => 'Csillagok';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, $count csillag',
      one: '$size×$size, $count csillag',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'Egy csillag felfedése';

  @override
  String g52Region(Object region) {
    return '$region. tartomány';
  }

  @override
  String get g52Star => 'csillag';

  @override
  String get g52RuledOut => 'kizárva';

  @override
  String get g53Objective =>
      'Töltsd fel a hőmérőket úgy, hogy minden sor és oszlop melletti szám megegyezzen a higannyal teli mezők számával.';

  @override
  String get g53Rule1 =>
      'A higany a kerek gömbtől indul felfelé, és sosem marad hézag.';

  @override
  String get g53Rule2 =>
      'Koppints egy mezőre az odáig töltéshez; újra koppintva az alá ürül.';

  @override
  String get g53Rule3 =>
      'Egy hőmérő maradhat üres, lehet tele, vagy bármi a kettő között.';

  @override
  String get g53Rule4 =>
      'A tábla minden mezője pontosan egy hőmérőhöz tartozik.';

  @override
  String get g53Tip1 =>
      'Ha egy sor száma a szélességével egyenlő, a sor teljesen tele van, ez rögzíti a rajta átmenő hőmérők alját.';

  @override
  String get g53Tip2 =>
      'A nulla a vonal minden gömbjét kiüríti — és ha egy gömb nem telhet meg, felette sem telhet semmi.';

  @override
  String get g53Tip3 =>
      'Indulj a gömböktől: a higanynak el kell érnie egy mezőt, mielőtt azon túl bármi megtelhetne.';

  @override
  String get g53AllMatch => 'Minden sor és oszlop stimmel.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vonalban túl sok a higany.',
      one: '$count vonalban túl sok a higany.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vonal még nem stimmel.',
      one: '$count vonal még nem stimmel.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'Összes hőmérő ürítése';

  @override
  String get g53LinesLeft => 'Hibás vonal';

  @override
  String get g53FillOne => 'Egy hőmérő feltöltése';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return '$column. oszlop: kell $needed, van $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return '$row. sor: kell $needed, van $has';
  }

  @override
  String g53Thermometer(Object number) {
    return '$number. hőmérő';
  }

  @override
  String get g53Bulb => 'gömb';

  @override
  String get g53Tip => 'vége';

  @override
  String get g53Middle => 'közepe';

  @override
  String get g53Filled => 'feltöltve';

  @override
  String get g54Rule2 =>
      'Három azonos számjegy nem állhat egymás mellett, sem vízszintesen, sem függőlegesen.';

  @override
  String get g54Rule5 =>
      'Az árnyékolt számjegyek adottak, és nem változtathatók meg.';

  @override
  String get g54Tip1 =>
      'Egy 1 1 pár mindkét oldalára 0-t kényszerít — ezeket keresd először.';

  @override
  String get g54Tip2 =>
      'Két azonos számjegy közötti hézagba, 0 _ 0, a másik számjegy kerül.';

  @override
  String get g54Tip3 =>
      'A napi feladvány mindenkinek ugyanaz, így a megoldott holnapig megoldott marad.';

  @override
  String get g54DailyDone => 'A mai feladvány kész. Holnap jön az új.';

  @override
  String get g54Today => 'Ma';

  @override
  String get g54Daily => 'Napi';

  @override
  String get g54Practice => 'Gyakorlás';

  @override
  String g54DailyNumber(Object day) {
    return 'Napi #$day';
  }

  @override
  String get g55Objective =>
      'Töltsd ki a rácsot épületmagasságokkal úgy, hogy minden szélső szám megegyezzen az arról látható épületek számával.';

  @override
  String get g55Rule1 =>
      'Minden sorban és oszlopban 1-től a rács méretéig minden magasság egyszer szerepel.';

  @override
  String get g55Rule2 => 'Egy épület látszik, hacsak nem áll előtte magasabb.';

  @override
  String get g55Rule3 =>
      'Koppints egy mezőre, majd egy magasságra. Ugyanarra újra koppintva törlődik.';

  @override
  String get g55Rule4 =>
      'A rácson kívüli számok a befelé nézve látható épületeket számolják.';

  @override
  String get g55Tip1 =>
      'Az 1-es azt jelenti, hogy a legmagasabb épület közvetlenül annál a szélnél áll.';

  @override
  String get g55Tip2 =>
      'Ha a szám a rács méretével egyenlő, a vonal egyenletesen emelkedik: 1, 2, 3 és így tovább.';

  @override
  String get g55Tip3 =>
      '4×4-en a 2-es kizárja a legmagasabb épületet a szélhez legközelebbi két mezőből.';

  @override
  String get g55AllClues => 'Minden szám stimmel.';

  @override
  String get g55HeightRepeated =>
      'Egy magasság ismétlődik egy sorban vagy oszlopban.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vonal nem egyezik a számával.',
      one: '$count vonal nem egyezik a számával.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'Válassz magasságot ehhez a mezőhöz.';

  @override
  String g55HeightButton(Object height) {
    return 'Magasság: $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'magasság: $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'Felső szám $number: $clue látható, most $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'Alsó szám $number: $clue látható, most $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'Bal szám $number: $clue látható, most $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'Jobb szám $number: $clue látható, most $visible';
  }

  @override
  String get g55NoMatch => 'nem egyezik';

  @override
  String get g56Objective =>
      'Töltsd ki a rácsot úgy, hogy minden sorban és oszlopban minden érték egyszer szerepeljen, és minden mezők közti jel igaz legyen.';

  @override
  String get g56Rule1 =>
      'Egy N×N-es rács minden sorában és oszlopában 1-től N-ig minden érték egyszer szerepel.';

  @override
  String get g56Rule2 => 'A mezők közti jelek a kisebb érték felé mutatnak.';

  @override
  String get g56Rule3 =>
      'Koppints egy mezőre, majd egy értékre. Ugyanarra újra koppintva törlődik.';

  @override
  String get g56Rule4 =>
      'Csak néhány mező adott — a feladvány nagy részét a jelek hordozzák.';

  @override
  String get g56Tip1 =>
      'Az egy irányba mutató jelek lánca rögzíti az egész sort: 5×5-ön az a < b < c < d < e csak 1 2 3 4 5 lehet.';

  @override
  String get g56Tip2 =>
      'A jel nagyobb oldalán álló mező sosem lehet 1, a kisebb oldalán álló sosem lehet N.';

  @override
  String get g56Tip3 =>
      'A feladványban minden jel szükséges — ha egyet figyelmen kívül hagyhatsz, valahol hibáztál.';

  @override
  String get g56AllSigns => 'Minden jel teljesül.';

  @override
  String get g56ValueRepeated =>
      'Egy érték ismétlődik egy sorban vagy oszlopban.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jel nem teljesül.',
      one: '$count jel nem teljesül.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'Válassz értéket ehhez a mezőhöz.';

  @override
  String g56ValueButton(Object value) {
    return 'Érték: $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'érték: $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'Jel a(z) $row1. sor $col1. oszlop és a(z) $row2. sor $col2. oszlop között: az első a kisebb';
  }

  @override
  String get g56Contradicted => 'sérül';

  @override
  String get g57Objective =>
      'Töltsd ki a rácsot 1-től felfelé úgy, hogy minden szám érintkezzen a következővel.';

  @override
  String get g57Rule1 =>
      'Az átlós érintkezés is számít, így egy számnak legfeljebb nyolc szomszédja van.';

  @override
  String get g57Rule2 =>
      'Minden mező pontosan egyszer szerepel, és minden szám egyszer fordul elő.';

  @override
  String get g57Rule3 =>
      'Koppints egy mezőre, majd egy számra. Ugyanarra újra koppintva törlődik.';

  @override
  String get g57Rule4 => 'Az első és az utolsó szám mindig adott.';

  @override
  String get g57Tip1 =>
      'Egy adott számtól haladj kifelé — a következő szám csak a szomszédaiba kerülhet.';

  @override
  String get g57Tip2 =>
      'Ha két adott szám közel van egymáshoz, számold meg a köztük lévő mezőket: a hézagot pontosan át kell hidalni.';

  @override
  String get g57Tip3 =>
      'A sarokmezőnek csak három szomszédja van, ezért a láncnak általában át kell haladnia rajta.';

  @override
  String get g57ChainDone => 'A lánc végigér.';

  @override
  String get g57NumberTwice => 'Egy szám többször is szerepel.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count szám nem érintkezik a következővel.',
      one: '$count szám nem érintkezik a következővel.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'Válassz számot ehhez a mezőhöz.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count mező — a következő: $next.',
      one: 'Még $count mező — a következő: $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'már a táblán';

  @override
  String get g57NextNeeded => 'ez következik';

  @override
  String get g57NotTouchingNext => 'nem érintkezik a következővel';

  @override
  String get g58Objective =>
      'Töltsd ki a rácsot 1-től felfelé úgy, hogy minden szám a rá következő mellett legyen.';

  @override
  String get g58Rule1 =>
      'A „mellett” csak vízszintesen vagy függőlegesen érvényes — átlósan nem.';

  @override
  String get g58Tip1 =>
      'Mivel csak négy irány van, a sarokmezőnek két szomszédja van — a láncnak ott fordulnia kell.';

  @override
  String get g58Tip2 =>
      'Két, egymástól kettővel eltérő adott szám között pontosan egy mező van, és mindkettővel érintkeznie kell.';

  @override
  String get g58Tip3 =>
      'Ez átlók nélküli Hidato, ezért minden lépés sokkal kötöttebb.';

  @override
  String get g59Objective =>
      'Töltsd ki a rácsot úgy, hogy minden sorban és oszlopban minden számjegy egyszer szerepeljen, és minden ketrec kiadja a célszámot.';

  @override
  String get g59Rule1 => 'Koppints egy mezőre, majd egy számjegyre.';

  @override
  String get g59Rule2 =>
      'A ketrec a vastag vonallal körülvett csoport; a feliratán elöl a művelet áll, például +12 vagy ×24.';

  @override
  String get g59Rule3 => 'A kivonás és az osztás mindkét sorrendben érvényes.';

  @override
  String get g59Rule4 =>
      'A puszta számot viselő ketrecbe egyszerűen az a számjegy kerül.';

  @override
  String get g59Tip1 =>
      'A nagy szorzatú kétmezős ketrecbe általában csak egy pár illik.';

  @override
  String get g59Tip2 =>
      'Kezdd ott, ahol egy ketrec egy majdnem teli sort keresztez — a ketrec szűkíti a számjegyet, a sor kizárja a többit.';

  @override
  String get g59Tip3 =>
      'A Calcudoku ugyanaz a feladvány, mint a Számketrecek, csak itt a művelet áll elöl.';

  @override
  String get g60Objective =>
      'Töltsd ki minden tartományt 1-től a méretéig terjedő számokkal úgy, hogy két érintkező mezőben ne legyen ugyanaz a szám.';

  @override
  String get g60Rule1 =>
      'Egy háromcellás tartományban 1, 2 és 3 van — mindegyik pontosan egyszer.';

  @override
  String get g60Rule2 =>
      'Az átlós érintkezés is számít, így egy szám legfeljebb nyolc szomszédjában nem ismétlődhet.';

  @override
  String get g60Rule4 =>
      'A megadott számok félkövérek, és nem változtathatók meg.';

  @override
  String get g60Tip1 =>
      'Kezdd a legkisebb tartományokkal. A kétcellásnak csak két elrendezése van.';

  @override
  String get g60Tip2 =>
      'Egy 1-es kizárja az 1-et a körülötte lévő nyolc mezőből, ami gyakran rögtön eldönt egy szomszédos tartományt.';

  @override
  String get g60Tip3 =>
      'Ha egy nagy tartomány körbeölel egy kicsit, általában a kicsi oldódik meg előbb.';

  @override
  String get g60AllRegions => 'Minden tartomány jól ki van töltve.';

  @override
  String get g60RepeatedInRegion =>
      'Egy szám ismétlődik egy tartományon belül.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count érintkező mezőpárban azonos a szám.',
      one: '$count érintkező mezőpárban azonos a szám.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'Ebbe a tartományba 1-től $highest számig kerülhet — válassz egyet.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count mező.',
      one: 'Még $count mező.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'túl nagy ehhez a tartományhoz';

  @override
  String g60Region(Object region, Object size) {
    return '$region. tartomány, mezőinek száma: $size';
  }

  @override
  String get g61Objective =>
      'Oszd fel a rácsot területekre, mindegyik egy pont köré, hogy minden terület a pontja körül félfordulattal elforgatva ugyanolyan legyen.';

  @override
  String get g61Rule1 =>
      'Minden mező pontosan egy területhez tartozik, és minden területben pontosan egy pont van.';

  @override
  String get g61Rule2 =>
      'A terület a saját pontja körüli 180°-os elforgatásra nem változhat.';

  @override
  String get g61Rule3 =>
      'A területnek összefüggőnek kell lennie — a csak sarkukkal érintkező mezők nem kapcsolódnak.';

  @override
  String get g61Rule4 =>
      'Koppints egy mezőre, hogy a legközelebbi alkalmas galaxishoz kerüljön. Újabb koppintásokkal válthatsz a többi között, hosszan nyomva törlöd.';

  @override
  String get g61Tip1 =>
      'Minden koppintás a mezőt és a tükörképét egyszerre foglalja el, így mindig szimmetrikus párt teszel le.';

  @override
  String get g61Tip2 =>
      'Kezdd a sarkoknál és a széleken. A perem menti mező csak a közeli pontok egyikéhez tartozhat, gyakran egyetlen lehetőséggel.';

  @override
  String get g61Tip3 =>
      'A mező közepén lévő pont egyedül is birtokolhatja a mezőt; az élen vagy sarkon lévő mindig legalább kettőt vagy négyet birtokol.';

  @override
  String get g61AllWhole => 'Minden galaxis teljes és szimmetrikus.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count galaxis nem összefüggő.',
      one: '$count galaxis nem összefüggő.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mezőnek nincs tükörképe a galaxisában.',
      one: '$count mezőnek nincs tükörképe a galaxisában.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed =>
      'Minden mező foglalt — ellenőrizd az alakzatokat.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count szabad mező. Most ezt töltöd: $galaxy. galaxis.',
      one: 'Még $count szabad mező. Most ezt töltöd: $galaxy. galaxis.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'Foglalásaim törlése';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count galaxis',
      one: '$size×$size · $count galaxis',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return '$number. galaxis';
  }

  @override
  String g61GalaxyCell(Object number) {
    return '$number. galaxis';
  }

  @override
  String get g61Unclaimed => 'szabad';

  @override
  String get g61Dot => 'pont';

  @override
  String g61OutOfReach(Object number) {
    return 'a(z) $number. galaxis nem éri el';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lehetőség',
      one: '$count lehetőség',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'Színezd minden mezőt világosra vagy sötétre úgy, hogy mindkét szín egy-egy összefüggő területet alkosson, és ne legyen egyszínű 2×2-es négyzet.';

  @override
  String get g62Rule1 =>
      'Összefüggő azt jelenti, hogy oldalukkal kapcsolódnak — a sarokérintkezés nem számít.';

  @override
  String get g62Rule2 =>
      'Minden mező végül az egyik színt kapja; egy sem marad üresen.';

  @override
  String get g62Rule3 =>
      'Egy mező koppintásra váltakozik: üres, világos, sötét, üres.';

  @override
  String get g62Rule4 =>
      'A megadott mezők meg vannak jelölve, és nem változtathatók.';

  @override
  String get g62Tip1 =>
      'Keress olyan mezőt, ahol az egyik szín 2×2-es tömböt alkotna. Ekkor a másik szín kötelező.';

  @override
  String get g62Tip2 =>
      'Egy szín nem zárható el. Ha egy mező színezése kettévágna egy területet, akkor a másik színű kell legyen.';

  @override
  String get g62Tip3 =>
      'A sarkok jó kezdés: egy sarok és két szomszédja gyakran eldönti egymást.';

  @override
  String get g62AllWhole => 'Mindkét terület teljes, 2×2-es tömb nélkül.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 2×2-es négyzet egyszínű.',
      one: '$count 2×2-es négyzet egyszínű.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'A világos terület több darabból áll.';

  @override
  String get g62DarkSplit => 'A sötét terület több darabból áll.';

  @override
  String get g62BothSplit => 'Mindkét terület több darabból áll.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count kiszínezendő mező.',
      one: 'Még $count kiszínezendő mező.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'Színeim törlése';

  @override
  String get g62Light => 'világos';

  @override
  String get g62Dark => 'sötét';

  @override
  String get g62InBlock => 'egyszínű 2×2-es négyzetben';

  @override
  String get g63Objective =>
      'Egy teljes dominókészlet látható a táblán, de a köztük lévő vonalak hiányoznak. Párosítsd a szomszédos mezőket, hogy minden dominót megtalálj.';

  @override
  String get g63Rule1 =>
      'Minden dominó két, oldalával szomszédos mezőt fed le.';

  @override
  String get g63Rule2 =>
      'A készlet minden dominója pontosan egyszer szerepel, így két pár nem lehet egyforma.';

  @override
  String get g63Rule3 => 'Minden mező pontosan egy dominóhoz tartozik.';

  @override
  String get g63Rule4 =>
      'Koppints egy mezőre, majd egy szomszédjára a párosításhoz; a párosított mezőre kétszer koppintva bontod.';

  @override
  String get g63Tip1 =>
      'Kezdd egy olyan számpárral, amely az egész rácson csak egyszer fordul elő — annak csak egy helye lehet.';

  @override
  String get g63Tip2 =>
      'Az alsó összesítő mutatja, mely dominók hiányoznak. Érdemes megnézni azt a számot, amely kevés helyen van.';

  @override
  String get g63Tip3 =>
      'A sarokmezőnek csak két szomszédja van, ezért gyakran hamar eldől.';

  @override
  String get g63AllFound => 'Minden dominó megvan.';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'Ezeket többször használtad: $dominoes.';
  }

  @override
  String get g63TapNeighbour => 'Koppints egy szomszédos mezőre.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count dominót kell megtalálni.',
      one: 'Még $count dominót kell megtalálni.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'Párosításaim törlése';

  @override
  String g63Set(Object range) {
    return 'A(z) $range készlet';
  }

  @override
  String get g63RevealDomino => 'Egy dominó felfedése';

  @override
  String g63Domino(Object low, Object high) {
    return '$low–$high dominó';
  }

  @override
  String get g63ToFind => 'még keresendő';

  @override
  String get g63Found => 'megtalálva';

  @override
  String get g63Paired => 'párosítva';

  @override
  String get g63Unpaired => 'párosítatlan';

  @override
  String get g63Duplicate => 'dupla dominó';

  @override
  String get g64Objective =>
      'Rajzolj egy zárt hurkot a körökön át. A hurok szomszédos mezők között halad, nem keresztezi magát, és nem kell minden mezőt érintenie.';

  @override
  String get g64Rule1 =>
      'Fehér kör: a hurok egyenesen halad át rajta, és legalább az egyik szomszédos mezőben fordulnia kell.';

  @override
  String get g64Rule2 =>
      'Fekete kör: a hurok a körnél fordul, és mindkét oldalon a szomszédos mezőn egyenesen kell áthaladnia.';

  @override
  String get g64Rule3 =>
      'Koppints két szomszédos mező közé a szakasz rajzolásához vagy törléséhez.';

  @override
  String get g64Rule4 => 'Minden körnek a hurkon kell lennie.';

  @override
  String get g64Tip1 =>
      'A rács szélén lévő fekete kör csak egyféleképpen fordulhat, ezért ott kezdd.';

  @override
  String get g64Tip2 =>
      'Két egymás melletti fehér körön egyenesen kell áthaladni, így a huroknak közvetlenül utánuk kell fordulnia.';

  @override
  String get g64Tip3 =>
      'A fekete körnek mindkét oldalon két mező egyenes szakasz kell, ezért a haladási irányában sosem lehet a perem mellett.';

  @override
  String get g64AllDone => 'Egy hurok, és minden kör teljesül.';

  @override
  String get g64TapBetween =>
      'Koppints két mező közé egy szakasz rajzolásához.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mezőben kettőnél több szakasz van.',
      one: '$count mezőben kettőnél több szakasz van.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count szabad vég — a huroknak záródnia kell.',
      one: '$count szabad vég — a huroknak záródnia kell.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kör nem teljesül.',
      one: '$count kör nem teljesül.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count szakasz megrajzolva.',
      one: '$count szakasz megrajzolva.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'Hurkom törlése';

  @override
  String get g64Circles => 'Körök';

  @override
  String get g64RevealSegment => 'Szakasz felfedése';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'Szakasz a(z) $row1. sor $col1. oszlop és a(z) $row2. sor $col2. oszlop között';
  }

  @override
  String get g64Drawn => 'megrajzolva';

  @override
  String get g65Objective =>
      'Satírozz be mezőket úgy, hogy minden számozott sarkot pontosan annyi satírozott mező érintsen, és a satírozatlan mezők mind összefüggjenek.';

  @override
  String get g65Rule1 =>
      'A szám egy sarkon van, nem mezőben, és a körülötte lévő mezőket számolja: a rácson belül négyet, a szélen kettőt, a rács sarkában egyet.';

  @override
  String get g65Rule2 =>
      'A satírozatlan mezők alkotják a patakot, amely egy darabból áll: a mezők oldalukkal kapcsolódnak, sosem csak sarkukkal.';

  @override
  String get g65Rule3 =>
      'Egy mező koppintásra váltakozik: üres, satírozott, tiszta, üres.';

  @override
  String get g65Rule4 =>
      'A tisztának jelölés saját jegyzet, a patakot ezek alapján ítéljük meg.';

  @override
  String get g65Tip1 =>
      'A 0 egyszerre eldönti az összes körülötte lévő mezőt, és a 4 is.';

  @override
  String get g65Tip2 =>
      'A rács sarka egy mezőt érint, ezért a száma rögtön megadja a mező állapotát.';

  @override
  String get g65Tip3 =>
      'Figyelj a satírozott átlóra: a csak sarkukban érintkező mezők nem kapcsolják össze a patakot, az átló kettévágja.';

  @override
  String get g65AllDone => 'Minden sarok stimmel, és a patak egy darabban van.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sarok már nem teljesíthető.',
      one: '$count sarok már nem teljesíthető.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'A patak több darabból áll.';

  @override
  String get g65AllDecided => 'Minden mező eldőlt — ellenőrizd a sarkokat.';

  @override
  String get g65ClearShading => 'Satírozásom törlése';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'Sarok $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => 'nem teljesíthető';

  @override
  String get g65Clear => 'tiszta';

  @override
  String get g65BesideBroken => 'nem teljesíthető sarok mellett';

  @override
  String get commonTurn => 'Forgatás';

  @override
  String get commonFlip => 'Tükrözés';

  @override
  String get commonPickPieceFirst => 'Előbb válassz elemet.';

  @override
  String get commonPieceNoFit => 'Az az elem ott nem fér el.';

  @override
  String commonPiece(Object name) {
    return 'Elem: $name';
  }

  @override
  String get commonInTray => 'a tálcán';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'a táblán, $row. sor, $col. oszlop';
  }

  @override
  String commonTurnNumber(Object turn) {
    return '$turn. forgatás';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return '$total elemből $placed a helyén.';
  }

  @override
  String get g66Objective =>
      'Satírozz téglalapot minden szám köré, a számnak megfelelő méretben úgy, hogy a satírozatlan víz egy darabban maradjon.';

  @override
  String get g66Rule1 =>
      'Minden satírozott tömb téglalap, amelyben pontosan egy szám van, és a területe egyenlő a számmal.';

  @override
  String get g66Rule2 =>
      'Két satírozott téglalap sosem érintkezik, még sarkával sem.';

  @override
  String get g66Rule3 =>
      'A satírozatlan mezőknek oldalukkal mind össze kell kapcsolódniuk.';

  @override
  String get g66Rule4 =>
      'Egyetlen 2×2-es tömb sem lehet teljesen satírozatlan.';

  @override
  String get g66Rule5 =>
      'Egy mező koppintásra váltakozik: üres, víz, satírozott, üres.';

  @override
  String get g66Tip1 =>
      'Az 1-es önmagában egy téglalap, ezért minden körülötte lévő mező víz.';

  @override
  String get g66Tip2 =>
      'A 2×2 tilalma dolgozik a legtöbbet: ha egy 2×2-es rész víz lenne, egy téglalapnak bele kell nyúlnia.';

  @override
  String get g66Tip3 =>
      'A szélhez közeli számnak kevesebb alakzata lehet — egy 6-os a széltől egy mezőre csak 2×3-as lehet.';

  @override
  String get g66AllDone => 'Minden téglalap jó, és a víz egy darabban van.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 2×2-es tömb teljesen víz.',
      one: '$count 2×2-es tömb teljesen víz.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'Egy satírozott tömb nem téglalap.';

  @override
  String get g66WrongNumber => 'Egy satírozott tömb nem egyezik a számával.';

  @override
  String get g66CornerTouch => 'Két satírozott tömb a sarkán érintkezik.';

  @override
  String get g66WaterSplit => 'A víz több darabból áll.';

  @override
  String get g66AllDecided => 'Minden mező eldőlt — ellenőrizd a téglalapokat.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count eldöntetlen mező.',
      one: 'Még $count eldöntetlen mező.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'víz';

  @override
  String get g67Objective =>
      'Tegyél fekete háromszögeket a fehér mezőkbe úgy, hogy minden megmaradó fehér terület téglalap legyen — egyenes vagy 45°-ban elforgatott.';

  @override
  String get g67Rule1 =>
      'A háromszög átlósan a mező felét tölti ki. Mezőnként legfeljebb egy lehet.';

  @override
  String get g67Rule2 =>
      'A fekete fal száma a közvetlenül mellette lévő mezők háromszögeit számolja.';

  @override
  String get g67Rule3 =>
      'Koppints egy mező sarkának közelébe, hogy oda háromszög kerüljön; ugyanarra a sarokra újra koppintva eltűnik.';

  @override
  String get g67Rule4 =>
      'Koppints a mező közepére a pont elhelyezéséhez: ez jegyzet, hogy oda nem kerül háromszög.';

  @override
  String get g67Tip1 =>
      'A 0 azt jelenti, hogy minden mellette lévő mező teljesen fehér marad.';

  @override
  String get g67Tip2 =>
      'Az elforgatott téglalapok peremét végig háromszögek alkotják — a legkisebb rombuszhoz négy kell.';

  @override
  String get g67Tip3 =>
      'A fehér sarok sosem lehet hegyes: ha egy terület 45°-os ékben végződne, valami nincs rendben a közelben.';

  @override
  String get g67AllDone => 'Minden fehér terület téglalap.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count szám már nem teljesíthető.',
      one: '$count szám már nem teljesíthető.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle => 'Egy fehér terület már nem lehet téglalap.';

  @override
  String get g67TapCorner =>
      'Koppints egy mező sarkára a háromszög lerakásához.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count háromszög lerakva.',
      one: '$count háromszög lerakva.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'Háromszögeim törlése';

  @override
  String get g67Triangles => 'Háromszög';

  @override
  String g67WallNumbered(Object number) {
    return 'számozott fal: $number';
  }

  @override
  String get g67CannotMeet => 'nem teljesíthető';

  @override
  String get commonSatisfied => 'teljesült';

  @override
  String get g67TriNE => 'háromszög az északkeleti sarokban';

  @override
  String get g67TriSE => 'háromszög a délkeleti sarokban';

  @override
  String get g67TriSW => 'háromszög a délnyugati sarokban';

  @override
  String get g67TriNW => 'háromszög az északnyugati sarokban';

  @override
  String get g67Dotted => 'ponttal';

  @override
  String get g67BreaksRectangle => 'elront egy téglalapot';

  @override
  String get g68Objective =>
      'Illeszd az elemeket a táblára, és törölj sorokat, ameddig csak tudsz.';

  @override
  String get g68Rule1 =>
      'Húzz egy elemet a tálcáról a táblára. Vagy koppints az elemre, majd oda, ahová a közepe kerüljön.';

  @override
  String get g68Rule2 =>
      'Ha egy sor vagy oszlop minden mezője megtelt, rögtön eltűnik.';

  @override
  String get g68Rule3 =>
      'Az elemek nem forgathatók. Ha mind a hármat leraktad, új három érkezik.';

  @override
  String get g68Rule4 =>
      'A játék akkor ér véget, ha a megmaradt elemek egyike sem fér el.';

  @override
  String get g68Rule5 =>
      'Minden lerakott mező 1 pont. Egy vonal 10 pont, és több egyszerre többet ér: kettő 30, három 60.';

  @override
  String get g68Tip1 =>
      'Hagyj helyet a nagy 3×3-as négyzetnek és az ötös egyenesnek — ezeknek kell a legtöbb hely.';

  @override
  String get g68Tip2 =>
      'Egy sor és egy oszlop együttes törlése két vonalnak számít.';

  @override
  String get g68NoRoom => 'Egy elem sem fér már el.';

  @override
  String get g68TapMiddle => 'Koppints oda, ahová az elem közepe kerüljön.';

  @override
  String get g68DragHint =>
      'Húzz egy elemet a táblára, vagy koppints rá, majd egy mezőre.';

  @override
  String get g68Lines => 'Vonalak';

  @override
  String get g68NoRoomBanner => 'Nincs több hely';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Végső pontszám: $score · $count vonal',
      one: 'Végső pontszám: $score · $count vonal',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'foglalt';

  @override
  String g68PieceOf(Object number) {
    return '$number. elem a 3-ból';
  }

  @override
  String get g68Placed => 'lerakva';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mező',
      one: '$count mező',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return '$width széles, $height magas';
  }

  @override
  String get g68FitsNowhere => 'sehová sem fér be';

  @override
  String get g69Objective =>
      'Töltsd ki pontosan a sötét sziluettet mind a hét elemmel: két nagy, egy közepes és két kis háromszög, egy négyzet és egy paralelogramma.';

  @override
  String get g69Rule1 =>
      'Húzz egy elemet a tálcáról a táblára, vagy koppints rá, majd a táblára.';

  @override
  String get g69Rule2 =>
      'A táblán lévő elemet húzással mozgathatod. Koppintással kijelölöd.';

  @override
  String get g69Rule3 =>
      'A tábla alatti gombokkal a kijelölt elemet negyed fordulattal forgathatod, tükrözheted, vagy visszateheted a tálcára.';

  @override
  String get g69Rule4 =>
      'Az elemek nem fedhetik egymást és nem lóghatnak ki. Bármely kitöltő elrendezés számít.';

  @override
  String get g69Tip1 =>
      'Először a két nagy háromszöget tedd le — ezek az alakzat nagy részét eldöntik.';

  @override
  String get g69Tip2 => 'Tükrözéskor csak a paralelogramma változik.';

  @override
  String get g69Tip3 =>
      'Az ábra a szokásos képhez képest 45°-kal el van forgatva, ezért a klasszikus négyzet a sarkán áll.';

  @override
  String get g69Filled => 'A sziluett kitöltve.';

  @override
  String get g69Overlap => 'Két elem fedi egymást.';

  @override
  String get g69Spill => 'Egy elem kilóg az alakzatból.';

  @override
  String get g69DragHint => 'Húzz egy elemet a sziluettre.';

  @override
  String get g69BackToTray => 'Vissza a tálcára';

  @override
  String g69Board(Object name, Object covered) {
    return 'Tábla, sziluett: $name, 32 részből $covered lefedve';
  }

  @override
  String get g69PieceLarge => 'nagy háromszög';

  @override
  String get g69PieceMedium => 'közepes háromszög';

  @override
  String get g69PieceSmall => 'kis háromszög';

  @override
  String get g69PieceSquare => 'négyzet';

  @override
  String get g69PieceParallelogram => 'paralelogramma';

  @override
  String get g69Square => 'Négyzet';

  @override
  String get g69Rectangle => 'Téglalap';

  @override
  String get g69Triangle => 'Háromszög';

  @override
  String get g69Parallelogram => 'Paralelogramma';

  @override
  String get g69Trapezoid => 'Trapéz';

  @override
  String get g69House => 'Ház';

  @override
  String get g69Arrow => 'Nyíl';

  @override
  String get g69Hexagon => 'Hatszög';

  @override
  String get g69Sailboat => 'Vitorlás';

  @override
  String get g69Tent => 'Sátor';

  @override
  String get g69Steps => 'Lépcső';

  @override
  String get g69Bridge => 'Híd';

  @override
  String get g69LetterT => 'T betű';

  @override
  String get g69Boot => 'Csizma';

  @override
  String get g69Rocket => 'Rakéta';

  @override
  String get g69Hourglass => 'Homokóra';

  @override
  String get g69Lamp => 'Lámpa';

  @override
  String get g69Chevron => 'Ék';

  @override
  String get g69Signpost => 'Útjelző tábla';

  @override
  String get g69Turtle => 'Teknős';

  @override
  String get g70Objective =>
      'Illeszd be mind a tizenkét pentominót a téglalapba hézag és átfedés nélkül.';

  @override
  String get g70Rule1 =>
      'Válassz elemet a tálcáról. Forgasd vagy tükrözd a gombokkal, majd húzd a táblára, vagy koppints oda, ahová a közepe kerüljön.';

  @override
  String get g70Rule2 => 'Koppints a táblán lévő elemre, hogy visszavedd.';

  @override
  String get g70Rule3 => 'Minden tábla pontosan 60 mezős — tizenkét ötös elem.';

  @override
  String get g70Rule4 =>
      'Az óra az első elemmel indul. A legjobb időd táblánként megmarad.';

  @override
  String get g70Tip1 =>
      'Először a sarkokat és a széleket töltsd ki; az X és az U ott nehézkes.';

  @override
  String get g70Tip2 =>
      'Az olyan bezárt hézag, amelynek mezőszáma nem osztható öttel, sosem tölthető ki — a segítség jelzi, ha az elemeid nem fejezhetők be.';

  @override
  String get g70Tip3 =>
      'A 3×20-asnak csak két megoldása van. A 6×10-esnek 2339.';

  @override
  String get g70NoAnswer =>
      'Ezek az elemek nem maradhatnak így — nincs megoldás velük.';

  @override
  String get commonHintTimeout =>
      'Nem sikerült időben segítséget találni. Próbáld újra.';

  @override
  String get g70AllFit => 'Mind a tizenkét elem a helyén.';

  @override
  String get g70TurnHint =>
      'Forgasd vagy tükrözd, majd húzd be, vagy koppints a helyére.';

  @override
  String commonLevelNumber(Object number) {
    return '$number. szint';
  }

  @override
  String get commonLevelPrevious => 'Előző szint';

  @override
  String get commonLevelNext => 'Következő szint';

  @override
  String get commonRestartDeal => 'Osztás újrakezdése';

  @override
  String get commonPar => 'Par';

  @override
  String commonParIs(Object par) {
    return 'A par: $par.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'Tökéletes megoldás — a par: $par.';
  }

  @override
  String get commonColorTeal => 'Kékeszöld';

  @override
  String get commonColorIndigo => 'Indigó';

  @override
  String get commonColorBrown => 'Barna';

  @override
  String get commonColorSilver => 'Ezüst';

  @override
  String get g71Objective =>
      'Öntögess, amíg minden csőben csak egyféle szín nem marad.';

  @override
  String get g71Rule1 =>
      'Koppints egy csőre, majd oda, ahová öntesz. A felső szín ömlik át, amennyi elfér.';

  @override
  String get g71Rule2 => 'Azonos színre vagy üres csőbe önthetsz.';

  @override
  String get g71Rule3 =>
      'A visszavonás visszaveszi a lépést. Minden leosztás megoldható.';

  @override
  String get g71Tip1 =>
      'Tarts meg egy üres tartalék csövet, ameddig csak lehet.';

  @override
  String get g71Tip2 =>
      'Ha elakadsz, a segítség megmondja, megoldható-e még az állás.';

  @override
  String get g71BallNoFit => 'Az a golyó oda nem mehet.';

  @override
  String get g71PourNoFit => 'Oda nem lehet ezt önteni.';

  @override
  String get g71DeadEnd =>
      'Ez az állás nem oldható meg — vonj vissza néhány lépést.';

  @override
  String get g71AllSorted => 'Minden cső szétválogatva.';

  @override
  String get g71NoMoves => 'Nincs lépés — vond vissza, vagy kezdd újra.';

  @override
  String get g71TapBallTarget => 'Koppints oda, ahová a felső golyó menjen.';

  @override
  String get g71TapPourTarget => 'Koppints oda, ahová öntesz.';

  @override
  String get g71TapTube =>
      'Koppints egy csőre, majd arra, ahová a felső szín menjen.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Szétválogatva $count lépésben',
      one: 'Szétválogatva $count lépésben',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return '$number. cső, összesen $count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'alulról felfelé: $colours';
  }

  @override
  String get g71Complete => 'kész';

  @override
  String get g72Objective =>
      'Öntögess, amíg minden cső egyszínű nem lesz, szintről szintre.';

  @override
  String get g72Rule3 =>
      'Minden szint rögzített feladvány — eleinte hat, a végén tizenkét színnel. Mind megoldható.';

  @override
  String get g72Tip1 =>
      'Tölts meg korán egy csövet egy színnel: helyet szabadít fel a többinek.';

  @override
  String get g72Tip2 =>
      'A segítséggel ellenőrizheted, megoldható-e még az állás.';

  @override
  String get g73Objective =>
      'Rakosgasd a golyókat, amíg minden csőben csak egy szín nem marad.';

  @override
  String get g73Rule1 =>
      'Koppints egy csőre, majd oda, ahová a felső golyó menjen. Egyszerre egy golyó mozog.';

  @override
  String get g73Rule2 => 'Golyó azonos színű golyóra vagy üres csőbe kerülhet.';

  @override
  String get g73Tip1 =>
      'Egyenként pakolva több lépés kell, mint öntéskor — tervezd meg a sorrendet, mielőtt feltöltesz egy tartalék csövet.';

  @override
  String get g74Objective =>
      'Ugrass a pöckökkel, amíg egy marad — a középső lyukban.';

  @override
  String get g74Rule1 =>
      'Koppints egy pöckre, majd egy két lépésre lévő üres lyukra fent, lent, balra vagy jobbra. Az átugrott pöcök lekerül.';

  @override
  String get g74Rule2 =>
      'A játék akkor ér véget, ha nincs több ugrás. Egy középső pöcök a tökéletes; minél kevesebb marad, annál jobb.';

  @override
  String get g74Rule3 => 'A visszavonás visszaveszi az ugrást.';

  @override
  String get g74Tip1 => 'A kereszt karjait ürítsd ki, mielőtt a közepét.';

  @override
  String get g74Tip2 => 'Egy kar sarkában rekedt pöckök sosem érhetők el újra.';

  @override
  String get g74NoJump => 'Ezzel a pöckkel nem lehet ugrani.';

  @override
  String get g74BadJump =>
      'A pöcök egy szomszédot átugorva üres lyukba érkezik.';

  @override
  String get g74DeadEnd =>
      'Ez az állás nem fejezhető be — vonj vissza néhány ugrást.';

  @override
  String get g74HintTimeout =>
      'Innen nem sikerült időben segítséget találni. Vonj vissza, és próbáld újra.';

  @override
  String get g74Solved => 'Egy pöcök maradt, a céllyukban.';

  @override
  String get g74NotOnFinish => 'Egy pöcök maradt — de nem a céllyukban.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nincs több ugrás. $count pöcök maradt.',
      one: 'Nincs több ugrás. $count pöcök maradt.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'Koppints egy kiemelt lyukra, hogy odaugorj.';

  @override
  String get g74TapPeg => 'Koppints egy pöckre, majd a lyukra, ahová ugrik.';

  @override
  String get g74Pegs => 'Pöcök';

  @override
  String get g74Jumps => 'Ugrás';

  @override
  String g74LeftCount(Object count) {
    return '$count maradt';
  }

  @override
  String get g74SolvedBang => 'Megoldva!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pöcök maradt',
      one: '$count pöcök maradt',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'Az utolsó pöcök a céllyukban áll.';

  @override
  String get g74UndoTryAnother => 'Vond vissza, és próbáld másképp.';

  @override
  String get g74NextPattern => 'Következő ábra';

  @override
  String get g74PatternPrevious => 'Előző ábra';

  @override
  String get g74PatternNext => 'Következő ábra';

  @override
  String get g74Peg => 'pöcök';

  @override
  String get g74FinishHole => 'céllyuk';

  @override
  String get g74CanLand => 'ide ugorhatsz';

  @override
  String get g75Objective =>
      'Minden ábrából csak egyetlen pöcök maradjon, a rombusz közepén.';

  @override
  String get g75Rule2 =>
      'Minden szint más ábráról indul. A középső karikás lyukban kell állnia az utolsó pöcöknek.';

  @override
  String get g75Rule3 =>
      'A visszavonás visszaveszi az ugrást. Minden ábra megoldható.';

  @override
  String get g75Tip1 =>
      'Kívülről befelé haladj: a középtől távoli pöcköknek kell a legtöbb segítség a visszajutáshoz.';

  @override
  String get g75Tip2 =>
      'A segítség azt is jelzi, ha egy állás már nem fejezhető be.';

  @override
  String get g75Cross => 'Kereszt';

  @override
  String get g75LowCross => 'Alsó kereszt';

  @override
  String get g75LongCross => 'Hosszú kereszt';

  @override
  String get g75Plus => 'Plusz';

  @override
  String get g75Tee => 'T-alak';

  @override
  String get g75Arrow => 'Nyíl';

  @override
  String get g75Fountain => 'Szökőkút';

  @override
  String get g75Ring => 'Gyűrű';

  @override
  String get g75Pyramid => 'Piramis';

  @override
  String get g75Hourglass => 'Homokóra';

  @override
  String get g75Window => 'Ablak';

  @override
  String get g75Diamond => 'Rombusz';

  @override
  String get g75Square => 'Négyzet';

  @override
  String get g76Objective =>
      'Told félre a többi autót, hogy a piros kijusson a jobb oldali kijáraton.';

  @override
  String get g76Rule1 =>
      'Az autók csak előre és hátra mozoghatnak a saját sávjukban.';

  @override
  String get g76Rule2 =>
      'Húzd az autót, vagy koppints rá, majd a sávja egy mezőjére.';

  @override
  String get g76Rule3 =>
      'Egy lépés egy csúsztatás, bármilyen messzire. A par a szinthez szükséges legkevesebb lépés.';

  @override
  String get g76Tip1 =>
      'Gondolkodj visszafelé: minek kell elmozdulnia, mielőtt a pirosat elzáró autó elmozdulhat?';

  @override
  String get g76Tip2 =>
      'A segítség mindig a legrövidebb megoldás első lépését adja.';

  @override
  String get g76CarBlocked =>
      'Az autó elől el van zárva. Tolass vissza, vagy szabadítsd fel az utat.';

  @override
  String get g76BlockNoSlide => 'Az a blokk oda nem csúsztatható.';

  @override
  String get g76WayOut => 'Szabad a kijárat!';

  @override
  String get g76LotEmpty => 'Üres a parkoló!';

  @override
  String get g76DragCar =>
      'Húzz egy autót a sávjában, vagy koppints rá, majd egy mezőre.';

  @override
  String get g76DragBlock =>
      'Húzz egy blokkot a sávjában, vagy koppints rá, majd egy mezőre.';

  @override
  String get g76TapLane => 'Koppints a sávja egy mezőjére, hogy odacsúsztasd.';

  @override
  String g76TapCar(Object count) {
    return 'Koppints egy autóra, hogy előrehajtson, vagy húzd. Még $count.';
  }

  @override
  String get g76FacingRight => 'jobbra néz';

  @override
  String get g76FacingLeft => 'balra néz';

  @override
  String get g76FacingDown => 'lefelé néz';

  @override
  String get g76FacingUp => 'felfelé néz';

  @override
  String get g76LyingAcross => 'vízszintes';

  @override
  String get g76StandingUp => 'függőleges';

  @override
  String g76Target(Object letter) {
    return 'Célautó: $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'Jármű: $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'innen: $row1. sor $col1. oszlop, ide: $row2. sor $col2. oszlop';
  }

  @override
  String get g77Objective =>
      'Told a fa blokkokat, amíg a piros blokk ki nem csúszik a jobb oldali nyíláson.';

  @override
  String get g77Rule1 =>
      'A hosszú blokkok balra-jobbra, a magasak fel-le csúsznak.';

  @override
  String get g77Rule2 =>
      'Húzd a blokkot, vagy koppints rá, majd a sávja egy mezőjére.';

  @override
  String get g77Rule3 =>
      'Egy lépés egy csúsztatás, bármilyen messzire. A par a szinthez szükséges legkevesebb lépés.';

  @override
  String get g77Tip1 =>
      'Keresd meg a piros blokk útjában állót, majd azt, hogy azt mi állja el.';

  @override
  String get g77Tip2 => 'Harminc szint, két lépéstől huszonötig.';

  @override
  String get g78Objective => 'Vidd ki az összes autót a parkolóból.';

  @override
  String get g78Rule1 =>
      'Az autó előre hajt ki — amerre a fényszórói néznek —, ha a szélig semmi nincs az útjában.';

  @override
  String get g78Rule2 =>
      'Koppints egy autóra, hogy előrehajtson, ameddig tud, szabad úton akár ki is. Húzd, hogy hátratolass vagy a sávjában mozgasd.';

  @override
  String get g78Rule3 =>
      'Egy lépés egy hajtás vagy egy csúsztatás. A par a szinthez szükséges legkevesebb lépés.';

  @override
  String get g78Tip1 =>
      'Az elöl elzárt autónak talán hátrálnia kell, hogy egy keresztező autó átmehessen.';

  @override
  String get g78Tip2 => 'Az üres sáv felé néző autó mindig mehet elsőnek.';

  @override
  String get g79Objective =>
      'Rakd és forgasd az elemeket úgy, hogy minden érintkező él egyezzen, a sima élek pedig körben a külső szélen legyenek.';

  @override
  String get g79Rule1 =>
      'Koppints egy elemre, hogy negyed fordulatot forduljon az óramutató járásával egyezően.';

  @override
  String get g79Rule2 =>
      'Húzz egy elemet egy másikra a cseréhez — vagy nyomd hosszan, majd koppints a helyére.';

  @override
  String get g79Rule3 =>
      'Az élek akkor egyeznek, ha azonos a színük és a jelük.';

  @override
  String get g79Tip1 => 'Két sima éllel sarokelem, egy sima éllel széle elem.';

  @override
  String get g79Tip2 => 'Először a keretet rakd ki, aztán haladj befelé.';

  @override
  String get g79RedCircle => 'piros kör';

  @override
  String get g79BlueTriangle => 'kék háromszög';

  @override
  String get g79YellowSquare => 'sárga négyzet';

  @override
  String get g79GreenDiamond => 'zöld rombusz';

  @override
  String get g79Flat => 'sima';

  @override
  String get g79AllMatch => 'Minden él egyezik.';

  @override
  String get g79TapWhere => 'Koppints oda, ahová az elem kerüljön.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count él nem egyezik.',
      one: '$count él nem egyezik.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mintás él van a kereten.',
      one: '$count mintás él van a kereten.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'Koppintás: forgatás, húzás: csere.';

  @override
  String get g79HideMismatches => 'Eltérések elrejtése';

  @override
  String get g79ShowMismatches => 'Eltérések mutatása';

  @override
  String get g79PlacePiece => 'Elem lerakása';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'elem, észak: $north, kelet: $east, dél: $south, nyugat: $west';
  }

  @override
  String get g79PickedUp => 'felvéve';

  @override
  String get g80Objective =>
      'Tegyél le tükröket úgy, hogy a lézer minden célon áthaladjon.';

  @override
  String get g80Rule1 =>
      'Koppints egy üres mezőre a tükör lerakásához; újra koppintva elfordul, harmadszorra eltűnik.';

  @override
  String get g80Rule2 =>
      'Minden szint pontosan annyi tükröt ad, amennyi kell — nem többet.';

  @override
  String get g80Rule3 =>
      'A falak megállítják a sugarat. A szürke tükrök rögzítettek. A célok átengedik.';

  @override
  String get g80Tip1 => 'Kövesd a sugarat visszafelé az utolsó céltól.';

  @override
  String get g80Tip2 =>
      'Egy rögzített tükör megspórolhat egyet a sajátjaidból.';

  @override
  String get g80NoMirrors => 'Nincs több tükör — mozgass át egy lerakottat.';

  @override
  String get g80AllLit => 'Minden cél világít.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: '$all célból $lit világít.',
      one: '$all célból $lit világít.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'Tükrök';

  @override
  String get g80Lit => 'Világít';

  @override
  String get g80Target => 'cél';

  @override
  String get g80TargetLit => 'világít';

  @override
  String get g80YourMirror => 'a te tükröd';

  @override
  String get g80FixedMirror => 'rögzített tükör';

  @override
  String get commonRestartPuzzle => 'Feladvány újrakezdése';

  @override
  String commonRowNumber(Object number) {
    return '$number. sor';
  }

  @override
  String get commonColorAmber => 'Borostyán';

  @override
  String get g81Objective =>
      'Találd meg a dobozban rejtett tükröket a lehető legkevesebb lézerrel.';

  @override
  String get g81Rule1 =>
      'Koppints egy szélső nyílásra, hogy lézert lőj be. A belépés és a kilépés helyét azonos szám jelöli.';

  @override
  String get g81Rule2 =>
      'Koppints egy mezőre a tükör jelöléséhez: / majd \\ majd semmi.';

  @override
  String get g81Rule3 =>
      'Ha úgy gondolod, megvannak, nyomd meg az Ellenőrzést. Akkor jó, ha minden lézer ugyanúgy lépne ki a te dobozodból, mint a valódiból. A rossz ellenőrzés 5-be kerül.';

  @override
  String get g81Tip1 =>
      'Ha a lézer a belépéssel szemben jön ki, nem keresztezett tükröt.';

  @override
  String get g81Tip2 =>
      'A pontszám a kilőtt lézerek és a rossz ellenőrzések összege — a kisebb a jobb.';

  @override
  String get g81Top => 'felül';

  @override
  String get g81Right => 'jobbra';

  @override
  String get g81Bottom => 'alul';

  @override
  String get g81Left => 'balra';

  @override
  String get g81AlreadyFired => 'Már kilőtted — ez a lézer mindent elmondott.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még nem: $count lézer máshol jönne ki. Ára: $cost.',
      one: 'Még nem: $count lézer máshol jönne ki. Ára: $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'Megtaláltad őket.';

  @override
  String get g81TapPort => 'Koppints egy szélső nyílásra a lövéshez.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return '$total tükörből $marked jelölve.';
  }

  @override
  String get g81RestartBox => 'Doboz újrakezdése';

  @override
  String get g81Lasers => 'Lézer';

  @override
  String g81FoundScore(Object score) {
    return 'Megtalálva, pontszám: $score';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lézer',
      one: '$count lézer',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rossz ellenőrzés',
      one: '$count rossz ellenőrzés',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'Új doboz';

  @override
  String get commonCheck => 'Ellenőrzés';

  @override
  String get g81ShowMirror => 'Egy tükör mutatása';

  @override
  String g81Port(Object side, Object number) {
    return 'Nyílás: $side $number';
  }

  @override
  String get g81Fire => 'lövés';

  @override
  String g81Shot(Object label) {
    return 'lövés: $label';
  }

  @override
  String get g81Mirror => 'tükör';

  @override
  String get g81Marked => 'jelölt';

  @override
  String get g82Objective =>
      'Húzz át számokat úgy, hogy a sorokban és oszlopokban maradók összege a mellettük lévő szám legyen — és egy sorban vagy oszlopban ne legyen kétszer ugyanaz a számjegy.';

  @override
  String get g82Rule1 =>
      'Koppints egy számra az áthúzásához; újra koppintva visszahozod.';

  @override
  String get g82Rule2 =>
      'Hosszan nyomva bekarikázod azt a számot, amelyet biztosan megtartasz.';

  @override
  String get g82Rule3 =>
      'A jobb oldali szám a sor célja, az alsó az oszlopé. Minden feladványnak pontosan egy megoldása van.';

  @override
  String get g82Tip1 =>
      'Két azonos számjegy egy sorban: legalább az egyiknek mennie kell.';

  @override
  String get g82Tip2 =>
      'Ha egy sor számainak összege már a célszám, mindet megtartja.';

  @override
  String get g82AllMet => 'Minden összeg teljesül, ismétlés nélkül.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count szám ismétlődik egy kész sorban vagy oszlopban.',
      one: '$count szám ismétlődik egy kész sorban vagy oszlopban.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return '$total összegből $met teljesül.';
  }

  @override
  String get g82HideRepeats => 'Ismétlődések elrejtése';

  @override
  String get g82ShowRepeats => 'Ismétlődések mutatása';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, cél: $target, most: $sum';
  }

  @override
  String get g82CrossedOut => 'áthúzva';

  @override
  String get g82Circled => 'bekarikázva';

  @override
  String get g82RepeatsLine => 'ismétlődik egy kész sorban';

  @override
  String get g83Objective =>
      'Töltsd ki a rácsot úgy, hogy minden sorban, oszlopban és körülhatárolt tartományban minden számjegy egyszer szerepeljen.';

  @override
  String get g83Rule1 =>
      'A tartományok szabálytalanok: vastag vonal veszi körül őket, és annyi mezőből állnak, amilyen széles a rács.';

  @override
  String get g83Rule2 =>
      'Koppints egy mezőre, majd egy számjegyre. A szabályt sértő számjegyek pirosra váltanak.';

  @override
  String get g83Rule3 => 'Minden feladványnak pontosan egy megoldása van.';

  @override
  String get g83Tip1 =>
      'A sorba vagy oszlopba benyúló tartományok a sor rajtuk kívüli részéhez köthetnek egy számjegyet.';

  @override
  String get g83ClearDigits => 'Számjegyeim törlése';

  @override
  String get g83Empty => 'Üres';

  @override
  String get g83Dealing => 'Feladvány készül…';

  @override
  String g83InCage(Object count, Object sum) {
    return '$count mezős ketrecben, összege $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return 'nyíl köre, a nyíl mezőinek száma: $count';
  }

  @override
  String get g83OnArrow => 'nyílon';

  @override
  String get g84Objective =>
      'Töltsd ki a rácsot úgy, hogy minden sorban, oszlopban és blokkban minden számjegy egyszer szerepeljen — és a nyilak mentén álló számok összege a körben lévő számjegy legyen.';

  @override
  String get g84Rule1 =>
      'A nyíl egy körből indul. A szárán lévő mezők összege a kör számjegye; ismétlődhetnek, ha nem egy sorban, oszlopban vagy blokkban vannak.';

  @override
  String get g84Tip1 =>
      'A kör mindig nagyobb, mint a nyíl bármelyik számjegye.';

  @override
  String get g84Tip2 =>
      'Egy 1–9 rácson a kétmezős nyíl köre sosem lehet 1 vagy 2.';

  @override
  String get g85Objective =>
      'Töltsd ki a rácsot úgy, hogy minden sorban, oszlopban és blokkban minden számjegy egyszer szerepeljen — és a szaggatott ketrecek számjegyeinek összege a sarkukban lévő kis szám legyen.';

  @override
  String get g85Rule1 => 'Egy ketrecen belül nem ismétlődhet számjegy.';

  @override
  String get g85Rule3 =>
      'Minden feladványnak pontosan egy megoldása van, gyakran megadott számjegy nélkül.';

  @override
  String get g85Tip1 =>
      'Minden sor, oszlop és blokk összege ugyanannyi: 6×6-on 21, 9×9-en 45.';

  @override
  String get g85Tip2 => 'A 3 összegű kétmezős ketrec csak 1 és 2 lehet.';

  @override
  String get g86Objective =>
      'Tegyél N vezért egy N×N-es táblára úgy, hogy ne osszanak meg sort, oszlopot vagy átlót — majd keresd meg az összes többi módot.';

  @override
  String get g86Rule1 =>
      'Koppints egy mezőre a vezér lerakásához; újra koppintva leveszed.';

  @override
  String get g86Rule2 =>
      'Az egymást ütő vezérek pirosra váltanak. Az árnyékolt mezők ütés alatt állnak.';

  @override
  String get g86Rule3 =>
      'Minden méretnek rögzített számú megoldása van: 4×4-en 2, 8×8-on 92. Minden megtalált megoldás megmarad.';

  @override
  String get g86Tip1 =>
      'Soronként és oszloponként egy vezér — kezdd a felső sortól, és haladj lefelé.';

  @override
  String get g86Tip2 => 'A sarokban álló vezér egy egész átlót zár le.';

  @override
  String get g86HintSolved =>
      'Segítséggel megoldva — nem kerül a gyűjteményedbe.';

  @override
  String get g86FoundBefore =>
      'Ezt már megtaláltad. Ürítsd ki a táblát, és keress másikat.';

  @override
  String get g86NoAnswer =>
      'Ezekkel a vezérekkel nincs megoldás — vegyél le egyet.';

  @override
  String get g86NoAttack => 'Egy vezér sem üti a másikat.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vezér ütés alatt áll.',
      one: '$count vezér ütés alatt áll.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count vezért kell lerakni.',
      one: 'Még $count vezért kell lerakni.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'Ütött mezők elrejtése';

  @override
  String get g86ShowAttacked => 'Ütött mezők mutatása';

  @override
  String get g86Queens => 'Vezérek';

  @override
  String get g86NewAnswer => 'Új megoldás!';

  @override
  String g86AllFound(Object total, Object size) {
    return 'Megtaláltad mind a(z) $total megoldást ($size×$size).';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return '$total megoldásból $found megvan ($size×$size).';
  }

  @override
  String get g86FindAnother => 'Keress még egyet';

  @override
  String get g86Clear => 'Törlés';

  @override
  String get g86Queen => 'vezér';

  @override
  String get g86UnderAttackState => 'ütés alatt';

  @override
  String get g86Attacked => 'ütött';

  @override
  String get g87Objective =>
      'Léptesd a huszárt úgy, hogy a tábla minden mezőjére pontosan egyszer kerüljön.';

  @override
  String get g87Rule1 =>
      'Koppints egy mezőre, hogy onnan induljon a huszár. 5×5-ön csak a jelölt mezőkről indulhat bejárás.';

  @override
  String get g87Rule2 =>
      'Utána koppints egy kiemelt mezőre: a huszár két mezőt lép az egyik, egyet a másik irányba.';

  @override
  String get g87Rule3 =>
      'A visszavonás visszaveszi a lépést. Szám mutatja, mikor jártál egy mezőn.';

  @override
  String get g87Tip1 =>
      'Először a kevés kijárattal rendelkező mezőket látogasd meg — a sarkokat és a széleket.';

  @override
  String get g87Tip2 =>
      'Ha mindig oda lépsz, ahonnan a legkevesebb lépés vezet tovább, szinte mindig találsz bejárást.';

  @override
  String get g87NoStart => 'Onnan nem indulhat bejárás — válassz jelölt mezőt.';

  @override
  String get g87BadMove =>
      'A huszár két mezőt lép az egyik, egyet a másik irányba, még nem látogatott mezőre.';

  @override
  String get g87TapMarked => 'Koppints egy jelölt mezőre a kezdéshez.';

  @override
  String get g87NoTourQuick =>
      'Innen nem találtunk gyorsan bejárást — próbáld visszavonni.';

  @override
  String get g87NoTourFinish =>
      'Innen nem fejezhető be a bejárás — vonj vissza pár lépést.';

  @override
  String get g87AllVisited => 'Minden mező bejárva!';

  @override
  String get g87TapPlace => 'Koppints egy mezőre a huszár lerakásához.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count mező után nincs több lépés — vond vissza, és próbáld másképp.',
      one:
          '$count mező után nincs több lépés — vond vissza, és próbáld másképp.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count mező.',
      one: 'Még $count mező.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'Bejárva';

  @override
  String get g87FullTour => 'Teljes bejárás!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elakadás $count mező után',
      one: 'Elakadás $count mező után',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'Mind a(z) $count mező, mindegyik egyszer.';
  }

  @override
  String get g87UndoAnother => 'Vond vissza, és keress másik utat.';

  @override
  String g87Knight(Object move) {
    return 'huszár, lépés: $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'bejárva a(z) $move. lépésben';
  }

  @override
  String get g87NotVisited => 'még nem járt itt';

  @override
  String get g87CanJump => 'a huszár ide ugorhat';

  @override
  String get g87CanStart => 'itt indulhat a bejárás';

  @override
  String get g88Objective =>
      'Színezd ki az összes országot úgy, hogy két határos országnak ne legyen azonos a színe.';

  @override
  String get g88Rule1 =>
      'Válassz alul egy színt, majd koppints egy országra a kitöltéséhez. Ugyanazzal a színnel újra koppintva, vagy a radírral törölheted.';

  @override
  String get g88Rule2 => 'A csak sarokban érintkező országok nem határosak.';

  @override
  String get g88Rule3 =>
      'A pöttyös országok előre ki vannak színezve, és nem változtathatók. Pontosan egy megoldást engednek.';

  @override
  String get g88Rule4 => 'Két azonos színű ország közti határ pirossá válik.';

  @override
  String get g88Tip1 =>
      'Keress olyan országot, amelynek szomszédai már három színt mutatnak: annak a negyedik jár.';

  @override
  String get g88Tip2 =>
      'Minden színnek saját jele van, így látás nélkül is megkülönböztethetők.';

  @override
  String g88ColouredIn(Object time) {
    return 'Kiszínezve, idő: $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ország',
      one: '$count ország',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'Új térkép';

  @override
  String get g88AllColoured => 'Minden ország kiszínezve!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ország ütközik a szomszédjával.',
      one: '$count ország ütközik a szomszédjával.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'Válassz színt, majd koppints egy országra.';

  @override
  String g88Paint(Object colour) {
    return 'Festés: $colour';
  }

  @override
  String get g88Eraser => 'Radír';

  @override
  String g88Country(Object number) {
    return '$number. ország';
  }

  @override
  String get g88Uncoloured => 'színtelen';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count országgal határos',
      one: '$count országgal határos',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'azonos szín a szomszéddal';

  @override
  String get g89Objective =>
      'Húzz végig minden vonalon pontosan egyszer a toll felemelése nélkül.';

  @override
  String get g89Rule1 =>
      'Érints meg egy pontot a toll letevéséhez, majd húzz a vonalak mentén — vagy koppints sorra a karikás pontokra.';

  @override
  String get g89Rule2 =>
      'Egy vonalat csak egyszer lehet megrajzolni. A visszavonás az utolsó vonalat törli.';

  @override
  String get g89Rule3 =>
      'Ha a megmaradt vonalakat már nem lehet mind megrajzolni, azonnal szólunk.';

  @override
  String get g89Tip1 =>
      'Számold meg az egyes pontokból induló vonalakat. Ha két pontnál páratlan a szám, az egyiknél kezdj — a rajz a másiknál ér véget.';

  @override
  String get g89Tip2 =>
      'Ne lépj át olyan vonalon, amely az egyetlen visszaút a még meg nem rajzoltakhoz.';

  @override
  String get g89AllDrawn => 'Minden vonal megrajzolva!';

  @override
  String get g89TouchDot => 'Érints meg egy pontot a toll letevéséhez.';

  @override
  String get g89Stuck => 'Ebből a pontból nincs több vonal — vond vissza.';

  @override
  String get g89CannotFinish =>
      'A megmaradt vonalak már nem rajzolhatók meg mind — vond vissza.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Még $count vonal.',
      one: 'Még $count vonal.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'Rajz újrakezdése';

  @override
  String get g89Lines => 'Vonalak';

  @override
  String g89DrawnIn(Object time) {
    return 'Megrajzolva, idő: $time';
  }

  @override
  String get g89NewDrawing => 'Új rajz';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vonal',
      one: '$count vonal',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return '$number. pont';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total vonalból $left van hátra',
      one: '$total vonalból $left van hátra',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'itt a toll';

  @override
  String get g89CanDraw => 'ide húzhatsz';

  @override
  String get g90Objective =>
      'Gyűjts hármasokat, amíg elfogy a pakli, minél gyorsabban.';

  @override
  String get g90Rule1 =>
      'Minden lapnak négy tulajdonsága van: a jelek száma, színe, alakja és kitöltése.';

  @override
  String get g90Rule2 =>
      'Három lap akkor hármas, ha mindegyik tulajdonság mindhárom lapon egyforma, vagy mindhárom lapon különböző.';

  @override
  String get g90Rule3 =>
      'Koppints három lapra. A hármast elvesszük és pótoljuk; ha nem az, megmondjuk, melyik tulajdonság rontja el.';

  @override
  String get g90Rule4 =>
      'Ha nincs hármas az asztalon, még három lapot osztunk.';

  @override
  String get g90Tip1 =>
      'Bármely két laphoz pontosan egy harmadik illik. Válassz kettőt, gondold ki a harmadikat, majd keresd meg.';

  @override
  String get g90Tip2 =>
      'A segítség egy hármas két lapját választja ki, de ekkor az időd nem kerül mentésre.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kör',
      one: '$count kör',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count háromszög',
      one: '$count háromszög',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count négyzet',
      one: '$count négyzet',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'kék';

  @override
  String get g90Amber => 'borostyán';

  @override
  String get g90Pink => 'rózsaszín';

  @override
  String get g90Solid => 'telt';

  @override
  String get g90Striped => 'csíkos';

  @override
  String get g90Outlined => 'körvonalas';

  @override
  String get g90FeatCount => 'darabszám';

  @override
  String get g90FeatColour => 'szín';

  @override
  String get g90FeatShape => 'alak';

  @override
  String get g90FeatFill => 'kitöltés';

  @override
  String g90NotTriple(Object features) {
    return 'Nem hármas — sem mind egyforma, sem mind különböző: $features.';
  }

  @override
  String get g90Triple => 'Hármas!';

  @override
  String get g90CardsAdded => 'Nincs hármas az asztalon — 3 új lap érkezett.';

  @override
  String get g90HintPicked =>
      'Egy hármas két lapja ki van jelölve — keresd meg a harmadikat.';

  @override
  String g90DeckCleared(Object time) {
    return 'Pakli elfogyott, idő: $time';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hármas',
      one: '$count hármas',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tévesztés',
      one: '$count tévesztés',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'Pakli: $deck  ·  Tévesztés: $misses';
  }

  @override
  String get g90TapThree => 'Koppints három lapra, amelyek hármast alkotnak.';

  @override
  String g90Card(Object number) {
    return '$number. lap';
  }

  @override
  String get commonPicked => 'kiválasztva';

  @override
  String get g93Objective =>
      'Fejtsd meg az öt szám mögötti szabályt, és add meg a hatodikat.';

  @override
  String get g93Rule1 =>
      'Írd be a választ a számbillentyűzeten, és nyomd meg az Ellenőrzést. Két próbád van.';

  @override
  String get g93Rule2 =>
      'Minden kérdésnek pontosan egy válasza van a játék által ismert 50 sorozattípus között; a szabályt utána megmutatjuk.';

  @override
  String get g93Rule3 =>
      'Az egymás utáni jó válaszok sorozatot építenek. A rossz válasz, a feladás vagy a kihagyás megszakítja; a segítséggel adott jó válasz megtartja, de nem növeli.';

  @override
  String get g93Tip1 =>
      'Nézd a számok közti különbségeket. Ha azok változnak, nézd a különbségek különbségeit.';

  @override
  String get g93Tip2 =>
      'Ha a számok nagyon gyorsan nőnek, oszd el mindegyiket az előzővel.';

  @override
  String get g93Tip3 => 'A segítség megmutatja a különbségeket.';

  @override
  String g93NotValue(Object value) {
    return 'Nem $value — még egy próba.';
  }

  @override
  String get g93Tries => 'Próbák';

  @override
  String g93SeqLabel(Object terms) {
    return 'Sorozat: $terms, mi jön?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'A válaszod: $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'Különbségek: $gaps';
  }

  @override
  String get g93NextSequence => 'Következő sorozat';

  @override
  String get g93GiveUp => 'Feladom';

  @override
  String get g93RightHint => 'Helyes — segítséggel.';

  @override
  String g93AnswerIs(Object answer) {
    return 'A válasz: $answer.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'Mindig hozzáadunk ennyit: $a.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'Mindig kivonunk ennyit: $a.';
  }

  @override
  String get g93SeqDoubleEach => 'Mindig megduplázzuk.';

  @override
  String get g93SeqTriple => 'Mindig megszorozzuk 3-mal.';

  @override
  String get g93SeqTimesTen => 'Mindig megszorozzuk 10-zel.';

  @override
  String get g93SeqHalve => 'Mindig megfelezzük.';

  @override
  String get g93SeqSquares => 'Négyzetszámok: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'Felváltva hozzáadunk ennyit: $a, majd ennyit: $b.';
  }

  @override
  String get g93SeqEachTwice => 'Minden szám kétszer, felfelé számolva.';

  @override
  String get g93SeqTriangles =>
      'Háromszögszámok: mindig eggyel többet adunk hozzá.';

  @override
  String get g93SeqCubes => 'Köbszámok: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'Az előző két szám összege.';

  @override
  String get g93SeqTimesFour => 'Mindig megszorozzuk 4-gyel.';

  @override
  String get g93SeqTimesFive => 'Mindig megszorozzuk 5-tel.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return 'Hozzáadás: $a, $b, $c — a lépés 1-gyel nő.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return 'Hozzáadás: $a, $b, $c — a lépés növekedése: $k.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'Négyzetszámok plusz $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'Négyzetszámok mínusz 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'Duplázzuk, majd hozzáadunk ennyit: $a.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'Duplázzuk, majd kivonunk ennyit: $a.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return 'Megszorozzuk 3-mal, majd kivonunk ennyit: $a.';
  }

  @override
  String get g93SeqPrimes => 'Prímszámok.';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2, 2 × 3, 3 × 4 és így tovább.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return 'Hozzáadás: $a, $b, $c — a lépés duplázódik.';
  }

  @override
  String get g93SeqOddSquares => 'Páratlan számok négyzetei.';

  @override
  String get g93SeqSquaresDown => 'Négyzetszámok visszafelé.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'Felváltva hozzáadunk ennyit: $a, majd kivonunk ennyit: $b.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'Két sorozat váltakozik: az egyikben a lépés $a, a másikban $b.';
  }

  @override
  String get g93SeqPowersMinusOne =>
      'Eggyel kevesebb, mint 2, 4, 8, 16 és így tovább.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'Felváltva duplázzuk, majd hozzáadunk ennyit: $a.';
  }

  @override
  String get g93SeqTimesOneMore =>
      'Szorzás 2-vel, majd 3-mal, majd 4-gyel és így tovább.';

  @override
  String get g93SeqAddThreeBefore => 'Az előző három szám összege.';

  @override
  String get g93SeqDoubleAddBefore =>
      'Az utolsó szám duplájához hozzáadjuk az előtte lévőt.';

  @override
  String get g93SeqStepsSquares =>
      'Hozzáadunk 1-et, 4-et, 9-et, 16-ot: négyzetszámokat.';

  @override
  String get g93SeqStepsPrimes =>
      'Hozzáadunk 2-t, 3-at, 5-öt, 7-et: prímszámokat.';

  @override
  String get g93SeqTetrahedral =>
      'Sorra hozzáadjuk a háromszögszámokat: 1, 3, 6, 10 …';

  @override
  String get g93SeqCubesPlusOne => 'Köbszámok plusz 1.';

  @override
  String get g93SeqCentredSquares =>
      'Hozzáadunk 4-et, 8-at, 12-t: a lépés 4-gyel nő.';

  @override
  String get g93SeqPowersPlusN => '2ⁿ + n: kettő hatványa plusz a sorszáma.';

  @override
  String get g93SeqCollatz =>
      'A párosat felezzük; a páratlant 3-mal szorozzuk, plusz 1.';

  @override
  String get g93SeqAddDigits => 'Hozzáadjuk a szám saját számjegyeit.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'A végére még egy ilyen számjegyet írunk: $a.';
  }

  @override
  String get g93SeqNextDigit => 'A végére a következő számjegyet írjuk.';

  @override
  String get g93SeqTimesMinusTwo => 'Mindig megszorozzuk −2-vel.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return 'Kivonás: $a, $b, $c — mindig eggyel több.';
  }

  @override
  String get g93SeqDivideThree => 'Mindig elosztjuk 3-mal.';

  @override
  String get g93SeqTimesTwoThree => 'Felváltva szorzunk 2-vel, majd 3-mal.';

  @override
  String get g93SeqPrimeSquares => 'Prímszámok négyzetei.';

  @override
  String get g93SeqSumBefore => 'Minden szám az összes előtte lévő összege.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'Felváltva hozzáadunk ennyit: $a, majd duplázunk.';
  }

  @override
  String get commonOpAdd => 'Összeadás';

  @override
  String get commonOpSubtract => 'Kivonás';

  @override
  String get commonOpMultiply => 'Szorzás';

  @override
  String get commonOpDivide => 'Osztás';

  @override
  String commonPlace(Object number) {
    return '$number beírása';
  }

  @override
  String get commonUsed => 'felhasználva';

  @override
  String commonMadeFrom(Object expression) {
    return 'ebből lett: $expression';
  }

  @override
  String get commonRound => 'Kör';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pont',
      one: '$count pont',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'Következő kör';

  @override
  String get commonRight => 'Helyes!';

  @override
  String get commonMinus => 'Mínusz';

  @override
  String get commonLives => 'Élet';

  @override
  String get commonOutOfLives => 'Elfogytak az életek';

  @override
  String commonRightCount(Object count) {
    return '$count helyes';
  }

  @override
  String get commonNewRun => 'Új menet';

  @override
  String get commonYourPick => 'a választásod';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count másodperc',
      one: '$count másodperc',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'Használd fel mind a négy számot egyszer, a + − × ÷ jelekkel, hogy 24 legyen az eredmény.';

  @override
  String get g91Rule1 =>
      'Koppints egy számra, egy műveletre, majd egy másik számra: a kettőből az eredmény lesz, a második szám helyén.';

  @override
  String get g91Rule2 => 'Folytasd, amíg egy szám marad. Ha az 24, nyertél.';

  @override
  String get g91Rule3 =>
      'Az osztás pontos — a törtek, például a 8/3, megmaradnak.';

  @override
  String get g91Rule4 =>
      'A visszavonás egy lépést visszavesz. Minden leosztás megoldható.';

  @override
  String get g91Rule5 =>
      'Oldj meg egymás után feladatokat a sorozathoz. A segítség, a megoldás vagy a kihagyás megszakítja.';

  @override
  String get g91Tip1 =>
      'Keress két számot, amelyből együtt 24 lesz — 3 és 8, 4 és 6, 2 és 12 —, és a többiből próbáld előállítani az egyiket.';

  @override
  String get g91Tip2 =>
      'A nehéz feladatoknál útközben tört kell, vagy nagyon kevés a megoldás.';

  @override
  String get g91DivZero => 'Nullával nem lehet osztani.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'Ez $value, nem 24 — vond vissza, és próbáld újra.';
  }

  @override
  String get g91NoLonger => 'Ezekből már nem lehet 24 — vond vissza.';

  @override
  String g91NextStep(Object step) {
    return 'Következő lépés: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression — segítséggel';
  }

  @override
  String get g91NextDeal => 'Következő';

  @override
  String get g91OneAnswer => 'Egy megoldás';

  @override
  String get g91TapNumber => 'Koppints egy számra.';

  @override
  String get g91NowOperation => 'Most egy művelet — vagy másik szám.';

  @override
  String get g91NowSecond => 'Most a második szám.';

  @override
  String get g91Answer => 'Megoldás';

  @override
  String get g92Objective =>
      'Kombinálj hat számot a + − × ÷ jelekkel, hogy minél közelebb juss a célszámhoz.';

  @override
  String get g92Rule2 =>
      'Minden lépés eredménye nullánál nagyobb egész szám legyen. Nem kell minden számot felhasználni.';

  @override
  String get g92Rule3 =>
      'Ha eltalálod a célt, a kör véget ér. Ha nem, nyomd meg a Kész gombot: a legközelebbi számod számít.';

  @override
  String get g92Rule4 =>
      'Pontos találat 10, 5-ön belül 7, 10-en belül 5 pont. Egy játék öt kör; minden cél pontosan előállítható.';

  @override
  String get g92Tip1 =>
      'Először a nagy számokkal közelítsd meg a célt, majd a kicsikkel igazítsd ki a különbséget.';

  @override
  String get g92Tip2 =>
      'A szokásos út: szorzás egy kis számmal, majd egy másik hozzáadása vagy kivonása.';

  @override
  String get g92SubOrder =>
      'A nagyobbból vond ki a kisebbet — az eredmény maradjon nulla felett.';

  @override
  String get g92NotExact => 'Ez nem osztható maradék nélkül.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'Pontos! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'Legközelebbi: $value, eltérés: $off. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'Egy megoldás: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'Körök: $scores (ennyiből: $max)';
  }

  @override
  String get g92Dealing => 'Osztás…';

  @override
  String g92TargetLabel(Object target) {
    return 'Cél: $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'Eddig a legközelebb: $value (eltérés: $off).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kész — $count pont',
      one: 'Kész — $count pont',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective =>
      'Találd meg az öt közül azt, amelyik nem illik oda.';

  @override
  String get g94Rule1 =>
      'Négy elemben van valami közös — alak, szín, számfajta, szócsoport. Koppints az ötödikre.';

  @override
  String get g94Rule2 =>
      'Minden körnek pontosan egy válasza van; az indokot a választás után mutatjuk.';

  @override
  String get g94Rule3 =>
      'Egy menet 100 kör, 3 élettel. A rossz választás egy életbe kerül.';

  @override
  String get g94Rule4 =>
      'A körök egyre nehezebbek: az alakok többféleképpen térnek el, a számok finomabb szabályt követnek, a szavak közelebbi csoportokból jönnek.';

  @override
  String get g94Tip1 =>
      'Nézd végig sorra a tulajdonságokat: alakoknál az alakot, színt, kitöltést és méretet.';

  @override
  String get g94Tip2 =>
      'Számoknál nézd a páros–páratlant, a többszöröseket, a négyzet- és prímszámokat.';

  @override
  String g94AllRounds(Object count) {
    return 'Mind a(z) $count kör!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'Elfogytak az életek, kör: $round';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return '$total körből a(z) $round.: melyik nem illik oda?';
  }

  @override
  String get g94TapOdd => 'Koppints a kakukktojásra.';

  @override
  String g94RightReason(Object reason) {
    return 'Helyes! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'Nem ez. $reason';
  }

  @override
  String g94Item(Object number) {
    return '$number. elem';
  }

  @override
  String get g94TheOdd => 'a kakukktojás';

  @override
  String get g95Objective =>
      'Figyeld a pontokra rajzolt mintát, majd rajzold le újra.';

  @override
  String get g95Rule1 => 'A minta vonalanként rajzolódik ki, majd eltűnik.';

  @override
  String get g95Rule2 =>
      'Rajzold meg egy húzással — vagy koppints sorban a pontokra. A vonal az útjába eső szabad pontot is beveszi, mint a telefon képernyőzárán.';

  @override
  String get g95Rule3 =>
      'Emeld fel az ujjad az ellenőrzéshez. A minták 4 ponttal indulnak, két jó válaszonként eggyel nőnek, legfeljebb 9-ig.';

  @override
  String get g95Rule4 =>
      '3 életed van. A rossz minta egyet elvesz, és megmutatja a helyeset.';

  @override
  String get g95Tip1 =>
      'Mondd magadban az alakot: „le, keresztbe, átlósan fel”.';

  @override
  String get g95Tip2 =>
      'Figyeld, honnan indul — az első pont be van karikázva.';

  @override
  String get g95Watch => 'Figyelj…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rajzold le — $count pont.',
      one: 'Rajzold le — $count pont.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return '$total pontból $drawn.';
  }

  @override
  String get g95NotQuite => 'Nem egészen — a helyes minta zölddel látszik.';

  @override
  String get g95ClearDrawing => 'Rajzom törlése';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count helyes minta',
      one: '$count helyes minta',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return '$count pontos minta';
  }

  @override
  String get g95NextPattern => 'Következő minta';

  @override
  String g95Drawn(Object order) {
    return 'megrajzolva: $order';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'minta: $order';
  }

  @override
  String get g96Objective =>
      'Keresd meg azt a lehetőséget, amelyik az alakzat elforgatva — nem tükrözve.';

  @override
  String get g96Rule1 =>
      'Az egyik lehetőség az alakzat negyed, fél vagy háromnegyed fordulattal elforgatva. A többi a tükörképe, vagy egy mezőnyit átrakott alakzat.';

  @override
  String g96Rule2(Object seconds) {
    return 'Minden körre $seconds másodperc jut. A jó választás 10 pont, plusz egy minden megmaradt másodpercért.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'Egy menet $rounds kör; az alakzatok közben nőnek.';
  }

  @override
  String get g96Tip1 => 'Válaszd ki az alakzat egyik végét, és kövesd körbe.';

  @override
  String get g96Tip2 =>
      'A tükörkép forgatással sosem egyezik — figyeld, melyik oldalon van a kitüremkedés.';

  @override
  String get g96QuarterCw => 'negyed fordulat jobbra';

  @override
  String get g96HalfTurn => 'fél fordulat';

  @override
  String get g96QuarterCcw => 'negyed fordulat balra';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'Lejárt az idő! Megoldás: $option. lehetőség, $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'Helyes — $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'Nem ez. Megoldás: $option. lehetőség, $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return '$total válaszból $right helyes';
  }

  @override
  String g96Shape(Object shape) {
    return 'Alakzat: $shape';
  }

  @override
  String get g96Which => 'Melyik van elforgatva, nem tükrözve?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hátralévő idő: $count másodperc',
      one: 'Hátralévő idő: $count másodperc',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return '$number. lehetőség';
  }

  @override
  String get g96TheTurned => 'az elforgatott alak';

  @override
  String get g97Objective =>
      'Koppints annak a színnek a nevére, amellyel a szó nyomtatva van — ne magára a szóra.';

  @override
  String get g97Rule1 => 'KÉK szó piros tintával: koppints a PIROS gombra.';

  @override
  String get g97Rule2 =>
      'Néha a szó és a tinta egyezik, ezért nem lehet egyszerűen kerülni.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return '$seconds másodperced van. Minden rossz válasz $penalty másodpercbe kerül, és megszakítja a sorozatod.';
  }

  @override
  String get g97Rule4 =>
      'A végén láthatod a saját Stroop-hatásodat: mennyivel voltál lassabb, amikor a szó és a tinta eltért.';

  @override
  String get g97Tip1 =>
      'A színre figyelj, ne a betűkre — hunyorogj egy kicsit.';

  @override
  String get g97Tip2 =>
      'A pontosság számít: egy hiba több időbe kerül, mint egy megfontolt válasz.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes hiba, legjobb sorozat: $streak.',
      one: '$mistakes hiba, legjobb sorozat: $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'Az eltérő szavak $ms ms-mal lassítottak';
  }

  @override
  String g97Faster(Object ms) {
    return 'Az eltérő szavaknál $ms ms-mal gyorsabb voltál';
  }

  @override
  String g97Effect(Object effect, Object summary) {
    return '$effect. $summary';
  }

  @override
  String g97SecondsShort(Object count) {
    return '$count mp';
  }

  @override
  String get g97NameInk => 'A TINTA színét mondd,\nne a szót.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'A szó: $word, tintaszín: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'Helyes — sorozat: $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'Rossz — −$penalty mp';
  }

  @override
  String get g98Objective => 'Koppints, amint a mező zöldre vált.';

  @override
  String get g98Rule1 =>
      'Koppints a mezőre a kezdéshez. Várj, amíg sötét — a várakozás véletlenszerű.';

  @override
  String get g98Rule2 =>
      'Amikor zöldre vált, koppints, amilyen gyorsan csak tudsz.';

  @override
  String g98Rule3(Object ms) {
    return 'A zöld előtti, vagy azt követő $ms ms-on belüli koppintás (ennél gyorsabban senki sem reagál, tehát találgatás) hibás rajt: a kör újraindul.';
  }

  @override
  String get g98Rule4 => 'Tíz kör; a pontszámod az átlag.';

  @override
  String get g98Tip1 => 'Tartsd az ujjad éppen a mező felett.';

  @override
  String get g98Tip2 => 'A mezőt figyeld, ne az ujjad.';

  @override
  String get g98TapToStart => 'Koppints a kezdéshez';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kör',
      one: '$count kör',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'KOPP!';

  @override
  String get g98WaitGreen => 'Várd a zöldet…';

  @override
  String g98RoundOf(Object round, Object total) {
    return '$total körből a(z) $round.';
  }

  @override
  String get g98TooSoon => 'Túl korán!';

  @override
  String g98TryAgain(Object round) {
    return 'Koppints a(z) $round. kör újrapróbálásához';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms ms';
  }

  @override
  String g98TapForRound(Object round) {
    return 'Koppints: $round. kör';
  }

  @override
  String g98AverageOf(Object count) {
    return '$count kör átlaga';
  }

  @override
  String get g98AvgMs => 'Átlag ms';

  @override
  String get g98BestMs => 'Rekord ms';

  @override
  String g98AverageMs(Object ms) {
    return 'Átlag: $ms ms';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'Leggyorsabb: $fastest ms, leglassabb: $slowest ms';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hibás rajt',
      one: '$count hibás rajt',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective =>
      'Gurítsd a golyót a célba úgy, hogy ne essen lyukba.';

  @override
  String get g100Rule1 =>
      'Húzással, a nyilakkal vagy a nyílbillentyűkkel döntsd a táblát. A golyó a falig gurul.';

  @override
  String get g100Rule2 => 'Ha a célon gurul át, beleesik: a szint teljesítve.';

  @override
  String get g100Rule3 =>
      'A lyukon átgurulva is beleesik — és visszakerül a rajtra.';

  @override
  String g100Rule4(Object levels) {
    return 'Minden szint mutatja a part, vagyis a lehető legkevesebb lépést. Egy szint teljesítése megnyitja a következőt; összesen $levels van.';
  }

  @override
  String get g100Tip1 =>
      'Gondolkodj visszafelé: mely falak állíthatnák meg a golyót a céllal egy vonalban?';

  @override
  String get g100Tip2 =>
      'A segítség a golyó jelenlegi helyéről induló legrövidebb út első lépését mutatja.';

  @override
  String get g100IntoHole => 'Lyukba esett — vissza a rajthoz.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: '$level. szint $moves lépésben',
      one: '$level. szint $moves lépésben',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'Ez a par!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'Szint: $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lyuk',
      one: '$count lyuk',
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
    return 'Golyó: $ballRow. sor, $ballCol. oszlop; cél: $goalRow. sor, $goalCol. oszlop';
  }

  @override
  String g100Try(Object direction) {
    return 'Próbáld: $direction.';
  }

  @override
  String get g100Swipe => 'Húzással döntsd a táblát.';

  @override
  String g100Tilt(Object direction) {
    return 'Döntés: $direction';
  }

  @override
  String get g94OthersCircles => 'A többi mind kör.';

  @override
  String get g94OthersTriangles => 'A többi mind háromszög.';

  @override
  String get g94OthersSquares => 'A többi mind négyzet.';

  @override
  String get g94OthersPentagons => 'A többi mind ötszög.';

  @override
  String get g94OthersStars => 'A többi mind csillag.';

  @override
  String get g94OthersBlue => 'A többi mind kék.';

  @override
  String get g94OthersAmber => 'A többi mind borostyán.';

  @override
  String get g94OthersGreen => 'A többi mind zöld.';

  @override
  String get g94OthersRed => 'A többi mind piros.';

  @override
  String get g94OthersSolid => 'A többi mind telt.';

  @override
  String get g94OthersOutlined => 'A többi mind körvonalas.';

  @override
  String get g94OthersLarge => 'A többi mind nagy.';

  @override
  String get g94OthersSmall => 'A többi mind kicsi.';

  @override
  String get g94OthersEven => 'A többi mind páros.';

  @override
  String get g94OthersOdd => 'A többi mind páratlan.';

  @override
  String g94OthersMultiple(Object n) {
    return 'A többi mind a(z) $n többszöröse.';
  }

  @override
  String get g94OthersTwoDigit => 'A többi mind kétjegyű szám.';

  @override
  String get g94OthersSquareNumbers => 'A többi mind négyzetszám.';

  @override
  String get g94OthersPrime => 'A többi mind prímszám.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'A többiben a számjegyek összege $n.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'A többi mind gyümölcs — ez nem: $word.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'A többi mind zöldség — ez nem: $word.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'A többi mind szín — ez nem: $word.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'A többi mind emlős — ez nem: $word.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'A többi mind madár — ez nem: $word.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'A többi mind hal — ez nem: $word.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'A többi mind bolygó — ez nem: $word.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'A többi mind fém — ez nem: $word.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'A többi mind hangszer — ez nem: $word.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'A többi mind a hét egy napja — ez nem: $word.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'A többi mind hónap — ez nem: $word.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'A többi mind testrész — ez nem: $word.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'A többi mind bútor — ez nem: $word.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'A többi mind szerszám — ez nem: $word.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'A többi mind jármű — ez nem: $word.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'A többi mind fa — ez nem: $word.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'A többi mind sportág — ez nem: $word.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'A többi mind időjárási jelenség — ez nem: $word.';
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
  String get g94Circle => 'kör';

  @override
  String get g94Triangle => 'háromszög';

  @override
  String get g94Square => 'négyzet';

  @override
  String get g94Pentagon => 'ötszög';

  @override
  String get g94Star => 'csillag';

  @override
  String get g94DescBlue => 'kék';

  @override
  String get g94DescAmber => 'borostyán';

  @override
  String get g94DescGreen => 'zöld';

  @override
  String get g94DescRed => 'piros';

  @override
  String get g94DescSolid => 'telt';

  @override
  String get g94DescOutlined => 'körvonalas';

  @override
  String get g94DescLarge => 'nagy';

  @override
  String get g94DescSmall => 'kicsi';

  @override
  String get g99Objective =>
      'Egy közmondás minden betűjét másikra cseréltük. Derítsd ki, melyik melyik.';

  @override
  String get g99Rule1 =>
      'Minden betű egy másik betűt jelöl, végig ugyanazt, és sosem önmagát.';

  @override
  String get g99Rule2 =>
      'Koppints egy betűre a feladványban, majd arra, amelyiket szerinted jelöli. Minden előfordulása együtt változik.';

  @override
  String get g99Rule3 =>
      'A zöld betűk támpontok, és nem változtathatók. A kétszer használt betű pirosra vált.';

  @override
  String get g99Rule4 => 'Oldd meg segítség nélkül a legjobb időhöz.';

  @override
  String get g99Tip1 =>
      'Az egybetűs angol szó A vagy I. A leggyakoribb hárombetűs szó a THE.';

  @override
  String get g99Tip2 =>
      'A leggyakrabban felbukkanó betű általában E, T vagy A.';

  @override
  String get g99ClearLetters => 'Betűim törlése';

  @override
  String g99CrackedIn(Object time) {
    return 'Feltörve, idő: $time';
  }

  @override
  String get g99NewCipher => 'Új titkosírás';

  @override
  String get g99AllPlacedWrong => 'Minden betű a helyén, de néhány rossz.';

  @override
  String get g99RedTwice => 'A piros betűt két különbözőre használod.';

  @override
  String get g99TapLetter => 'Koppints egy betűre a feladványban.';

  @override
  String g99PickFor(Object letter) {
    return 'Válaszd ki, mit jelöl: $letter.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'Rejtjel: $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'jelentése: $letter';
  }

  @override
  String get g99Unknown => 'ismeretlen';

  @override
  String get g99Clue => 'támpont';

  @override
  String get g99UsedTwice => 'kétszer használt';

  @override
  String get g21Objective =>
      'Töltsd ki az összes fehér mezőt úgy, hogy a vízszintes és függőleges megfejtések illeszkedjenek a meghatározásokhoz.';

  @override
  String get g21Rule1 =>
      'Koppints egy mezőre a kijelöléséhez; újabb koppintással válts vízszintes és függőleges között.';

  @override
  String get g21Rule2 => 'Gépelj az alsó billentyűzettel.';

  @override
  String get g21Rule3 => 'A kiemelt meghatározás az, amelyet éppen megfejtesz.';

  @override
  String get g21Rule4 => 'Az ellenőrzés pirossal jelöli a rossz betűket.';

  @override
  String get g21Tip1 =>
      'Kezdd a biztos megfejtésekkel; a kereszteződések elvégzik a többit.';

  @override
  String get g21Tip2 =>
      'Egy megbízható keresztbetű a legtöbb lehetőséget kizárja.';

  @override
  String get g21ChoosePuzzle => 'Válassz rejtvényt';

  @override
  String get g21CheckLetters => 'Betűk ellenőrzése';

  @override
  String get g21RevealAnswer => 'Megfejtés felfedése';

  @override
  String g21PuzzleComplete(Object name) {
    return '„$name” megfejtve';
  }

  @override
  String get g21Across => 'Vízszintes';

  @override
  String get g21Down => 'Függőleges';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction — $clue';
  }

  @override
  String get g21Blocked => 'fekete';

  @override
  String g21ClueNumber(Object number) {
    return '$number. meghatározás';
  }

  @override
  String get g21Wrong => 'rossz';

  @override
  String g21Key(Object letter) {
    return 'Billentyű: $letter';
  }

  @override
  String get settingsRate => 'Gamez értékelése';

  @override
  String get settingsRateSubtitle =>
      'Értékelj vagy írj véleményt az áruházban.';

  @override
  String get storeCouldNotOpen =>
      'Most nem sikerült megnyitni az áruház oldalát.';

  @override
  String get updateTitle => 'Frissítés érhető el';

  @override
  String get updateBody =>
      'Megjelent a Gamez új verziója. A pontjaid és az eredményeid megmaradnak.';

  @override
  String get updateNow => 'Frissítés most';

  @override
  String get updateLater => 'Később';

  @override
  String get updateRequiredTitle => 'Frissítés szükséges';

  @override
  String get updateRequiredBody =>
      'A Gamez ezen verziója már nem támogatott. A játék folytatásához frissítsd. A pontjaid és az eredményeid megmaradnak.';
}
