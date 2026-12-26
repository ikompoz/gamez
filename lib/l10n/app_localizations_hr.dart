// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline =>
      '100 logičkih igara. Odaberi jednu i nadmaši svoj rekord!';

  @override
  String get homeSearchHint => 'Traži igre…';

  @override
  String get homeNoResults => 'Nema pronađenih igara.';

  @override
  String get homeCategoryAll => 'Sve';

  @override
  String get settingsTitle => 'Postavke';

  @override
  String get settingsSectionLook => 'Izgled';

  @override
  String get settingsColors => 'Boje';

  @override
  String get paletteNamePow => 'Bum';

  @override
  String get paletteNameJungle => 'Džungla';

  @override
  String get paletteNamePopArt => 'Pop-art';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeLight => 'Svijetla';

  @override
  String get settingsThemeDark => 'Tamna';

  @override
  String get settingsThemeSystem => 'Kao sustav';

  @override
  String get settingsTextSize => 'Veličina teksta';

  @override
  String get settingsTextSizeStandard => 'Obična';

  @override
  String get settingsTextSizeLarge => 'Velika';

  @override
  String get settingsTextSizeLarger => 'Veća';

  @override
  String get settingsLanguage => 'Jezik';

  @override
  String get settingsLanguageDevice => 'Jezik uređaja';

  @override
  String get settingsSectionSound => 'Zvuk i vibracija';

  @override
  String get settingsSounds => 'Zvukovi';

  @override
  String get settingsSoundsSubtitle =>
      'Stripovski zvukovi za poteze, pobjede i greške.';

  @override
  String get settingsVibration => 'Vibracija';

  @override
  String get settingsVibrationSubtitle =>
      'Lagana vibracija za poteze, pobjede i greške.';

  @override
  String get settingsMotion => 'Animacije';

  @override
  String get settingsMotionOff =>
      'Animacije su isključene, prema postavci za smanjeno kretanje na uređaju.';

  @override
  String get settingsMotionOn =>
      'Igre su animirane. Za isključivanje animacija uključi smanjeno kretanje u postavkama uređaja.';

  @override
  String get settingsSectionSupport => 'Pomoć i informacije';

  @override
  String get settingsAbout => 'O aplikaciji';

  @override
  String get settingsLicenses => 'Licence';

  @override
  String get settingsAboutBlurb => '100 logičkih igara, nacrtanih kao strip.';

  @override
  String get feedbackProblemTitle => 'Prijavi problem';

  @override
  String get feedbackIdeaTitle => 'Predloži novu mogućnost';

  @override
  String get feedbackOtherTitle => 'Pošalji dojam';

  @override
  String get feedbackProblemSubtitle => 'Nešto ne radi, krivo je ili zbunjuje';

  @override
  String get feedbackIdeaSubtitle => 'Ideja s kojom bi Gamez bio zabavniji';

  @override
  String get feedbackOtherSubtitle => 'Sve ostalo što nam želiš reći';

  @override
  String get feedbackProblemChip => 'Problem';

  @override
  String get feedbackIdeaChip => 'Ideja';

  @override
  String get feedbackOtherChip => 'Dojam';

  @override
  String get feedbackCouldNotOpen =>
      'Web-stranicu nije moguće otvoriti. Kopiraj poruku i zalijepi je na ikompoz.com/contact.';

  @override
  String get feedbackCopiedPasteIt =>
      'Kopirano. Zalijepi na ikompoz.com/contact.';

  @override
  String get feedbackCopyMessage => 'Kopiraj moju poruku';

  @override
  String get feedbackContinue => 'Nastavi na ikompoz.com';

  @override
  String get feedbackProblemIntro =>
      'Reci nam što je pošlo po zlu. Čitamo svaku prijavu, a jasan opis ubrzava popravak.';

  @override
  String get feedbackIdeaIntro =>
      'Što bi ti Gamez učinilo boljim? Čitamo svaku ideju, bila to nova igra, nova razina ili mala promjena.';

  @override
  String get feedbackOtherIntro =>
      'Nešto što ti se sviđa, nešto što ti se ne sviđa, nešto što bi moglo biti drukčije. Čitamo svaku poruku.';

  @override
  String get feedbackProblemHint =>
      'Koju si igru igrao, što se dogodilo i što si očekivao da će se dogoditi?';

  @override
  String get feedbackIdeaHint =>
      'Što bi volio igrati ili raditi, a danas ne možeš?';

  @override
  String get feedbackOtherHint => 'Tvoja poruka';

  @override
  String feedbackMinLength(int count) {
    return 'Minimalan broj znakova: $count.';
  }

  @override
  String get feedbackPrivacyNote =>
      'Poruka se otvara na našoj web-stranici, gdje dodaš ime i e-adresu kako bismo mogli odgovoriti. U samu poruku nemoj upisivati osobne podatke.';

  @override
  String get feedbackIncludeDetails => 'Uključi tehničke pojedinosti';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'Pomaže nam brže pronaći uzrok. Ništa od toga ne otkriva tko si.';

  @override
  String get feedbackHideDetails => 'Sakrij pojedinosti';

  @override
  String get feedbackSeeDetails => 'Pogledaj što se šalje';

  @override
  String get feedbackProblemThanks =>
      'Tvoja je prijava upisana na našoj web-stranici. Ondje dodaj ime i e-adresu pa pritisni Pošalji. Čitamo svaku i popravljamo što možemo što brže možemo.';

  @override
  String get feedbackIdeaThanks =>
      'Tvoja je ideja upisana na našoj web-stranici. Ondje dodaj ime i e-adresu pa pritisni Pošalji. Svaki prijedlog čitamo i važemo kad planiramo što dalje.';

  @override
  String get feedbackOtherThanks =>
      'Tvoja je poruka upisana na našoj web-stranici. Ondje dodaj ime i e-adresu pa pritisni Pošalji — čitamo svaku.';

  @override
  String get feedbackAlmostThere => 'Još malo';

  @override
  String get feedbackYourReference => 'Tvoja oznaka';

  @override
  String get feedbackReferenceNote =>
      'Nalazi se u predmetu. Navedi je ako nam pišeš o ovoj poruci.';

  @override
  String get commonCopy => 'Kopiraj';

  @override
  String get commonCopied => 'Kopirano';

  @override
  String get commonDone => 'Gotovo';

  @override
  String get commonCancel => 'Odustani';

  @override
  String get commonNewGame => 'Nova igra';

  @override
  String get gameRestartTitle => 'Započeti novu igru?';

  @override
  String get gameRestartBody => 'Trenutačni napredak bit će izgubljen.';

  @override
  String get gameHowToPlay => 'Kako se igra';

  @override
  String get gameNewGameTooltip => 'Nova igra';

  @override
  String get gameNewPersonalBest => 'Novi osobni rekord!';

  @override
  String get howToPlayObjective => 'Cilj';

  @override
  String get howToPlayTips => 'Savjeti';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'Sudoku';

  @override
  String get game03Name => 'Minolovac';

  @override
  String get game04Name => 'Zmija';

  @override
  String get game05Name => 'Padajući blokovi';

  @override
  String get game06Name => 'Slagalica 15';

  @override
  String get game07Name => 'Četiri u nizu';

  @override
  String get game08Name => 'Nonogram';

  @override
  String get game09Name => 'Pogodi riječ';

  @override
  String get game10Name => 'Ugasi svjetla';

  @override
  String get game11Name => 'Razbijač šifri';

  @override
  String get game12Name => 'Poplava boja';

  @override
  String get game13Name => 'Tok boja';

  @override
  String get game14Name => 'Sokoban';

  @override
  String get game15Name => 'Cijevi';

  @override
  String get game16Name => 'Jeka boja';

  @override
  String get game17Name => 'Memory parovi';

  @override
  String get game18Name => 'Potapanje brodova';

  @override
  String get game19Name => 'Vješala';

  @override
  String get game20Name => 'Osmosmjerka';

  @override
  String get game21Name => 'Mini križaljka';

  @override
  String get game22Name => 'Slagalica 8';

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
  String get game28Name => 'Šatori';

  @override
  String get game29Name => 'Nonogram rezovi';

  @override
  String get game30Name => 'Računski kavezi';

  @override
  String get game31Name => 'Kriptaritmi';

  @override
  String get game32Name => 'Magični kvadrat';

  @override
  String get game33Name => 'Logički sklopovi';

  @override
  String get game34Name => 'Nim';

  @override
  String get game35Name => 'Kvadratići';

  @override
  String get game36Name => 'Križić-kružić';

  @override
  String get game37Name => 'Gomoku';

  @override
  String get game38Name => 'Reversi';

  @override
  String get game39Name => 'Šahovski problemi';

  @override
  String get game40Name => 'Dama';

  @override
  String get game41Name => 'Mahjong pasijans';

  @override
  String get game42Name => 'Pasijans Klondike';

  @override
  String get game43Name => 'FreeCell';

  @override
  String get game44Name => 'Pasijans Pauk';

  @override
  String get game45Name => 'Mancala';

  @override
  String get game46Name => 'Hanojski toranj';

  @override
  String get game47Name => 'Labirint';

  @override
  String get game48Name => 'Najkraći put';

  @override
  String get game49Name => 'Mostovi';

  @override
  String get game50Name => 'Binarna zagonetka';

  @override
  String get game51Name => 'Einsteinova zagonetka';

  @override
  String get game52Name => 'Zvjezdana bitka';

  @override
  String get game53Name => 'Termometri';

  @override
  String get game54Name => 'Binairo';

  @override
  String get game55Name => 'Neboderi';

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
  String get game61Name => 'Galaksije';

  @override
  String get game62Name => 'Yin-Yang';

  @override
  String get game63Name => 'Dominosa';

  @override
  String get game64Name => 'Masyu';

  @override
  String get game65Name => 'Potok';

  @override
  String get game66Name => 'Mochikoro';

  @override
  String get game67Name => 'Shakashaka';

  @override
  String get game68Name => 'Blok slagalica';

  @override
  String get game69Name => 'Tangram';

  @override
  String get game70Name => 'Pentomino';

  @override
  String get game71Name => 'Sortiranje boja';

  @override
  String get game72Name => 'Sortiranje vode';

  @override
  String get game73Name => 'Sortiranje kuglica';

  @override
  String get game74Name => 'Skakanje klinova';

  @override
  String get game75Name => 'Dijamantni klinovi';

  @override
  String get game76Name => 'Prometna gužva';

  @override
  String get game77Name => 'Bijeg bloka';

  @override
  String get game78Name => 'Kaos na parkiralištu';

  @override
  String get game79Name => 'Logička slagalica';

  @override
  String get game80Name => 'Zrcalni labirint';

  @override
  String get game81Name => 'Laserska kutija';

  @override
  String get game82Name => 'Križ brojeva';

  @override
  String get game83Name => 'Nepravilni sudoku';

  @override
  String get game84Name => 'Sudoku sa strelicama';

  @override
  String get game85Name => 'Killer sudoku';

  @override
  String get game86Name => 'N dama';

  @override
  String get game87Name => 'Skakačev obilazak';

  @override
  String get game88Name => 'Bojanje karte';

  @override
  String get game89Name => 'Eulerov put';

  @override
  String get game90Name => 'Trojke';

  @override
  String get game91Name => 'Igra 24';

  @override
  String get game92Name => 'Ciljni broj';

  @override
  String get game93Name => 'Pogodi niz';

  @override
  String get game94Name => 'Pronađi uljeza';

  @override
  String get game95Name => 'Zapamti uzorak';

  @override
  String get game96Name => 'Mentalna rotacija';

  @override
  String get game97Name => 'Stroopov izazov';

  @override
  String get game98Name => 'Brzina reakcije';

  @override
  String get game99Name => 'Dešifriranje';

  @override
  String get game100Name => 'Klizni labirint';

  @override
  String get categoryArcade => 'Arkade';

  @override
  String get categoryCard => 'Karte';

  @override
  String get categoryChess => 'Šah';

  @override
  String get categoryCognitive => 'Kognitivne';

  @override
  String get categoryDeduction => 'Dedukcija';

  @override
  String get categoryFitting => 'Slaganje';

  @override
  String get categoryGraph => 'Grafovi';

  @override
  String get categoryJumping => 'Skakanje';

  @override
  String get categoryLogic => 'Logika';

  @override
  String get categoryMatching => 'Parovi';

  @override
  String get categoryMath => 'Matematika';

  @override
  String get categoryMemory => 'Pamćenje';

  @override
  String get categoryNavigation => 'Snalaženje';

  @override
  String get categoryNumber => 'Brojevi';

  @override
  String get categoryOptics => 'Optika';

  @override
  String get categoryPath => 'Putevi';

  @override
  String get categoryPattern => 'Uzorci';

  @override
  String get categoryPuzzle => 'Zagonetke';

  @override
  String get categoryRotation => 'Okretanje';

  @override
  String get categorySliding => 'Klizanje';

  @override
  String get categorySorting => 'Razvrstavanje';

  @override
  String get categorySpatial => 'Prostorne';

  @override
  String get categoryStrategy => 'Strategija';

  @override
  String get categoryToggle => 'Prekidači';

  @override
  String get categoryTwoPlayer => 'Za dva igrača';

  @override
  String get categoryWord => 'Riječi';

  @override
  String get game01Description => 'Spajaj pločice do 2048.';

  @override
  String get game02Description =>
      'Upiši 1–9 bez ponavljanja u redu, stupcu i kvadratu.';

  @override
  String get game03Description => 'Otkrivaj polja i označavaj mine.';

  @override
  String get game04Description => 'Jedi, rasti i pazi da ne udariš u sebe.';

  @override
  String get game05Description => 'Slaži padajuće blokove i čisti redove.';

  @override
  String get game06Description => 'Posloži pločice 1–15 po redu.';

  @override
  String get game07Description => 'Ubacuj žetone i spoji 4 u nizu.';

  @override
  String get game08Description =>
      'Ispuni polja prema brojevima uz redove i stupce.';

  @override
  String get game09Description => 'Pogodi riječ od 5 slova u 6 pokušaja.';

  @override
  String get game10Description => 'Prebacuj svjetla dok sva ne ugasiš.';

  @override
  String get game11Description => 'Pogodi tajnu šifru od 4 boje.';

  @override
  String get game12Description => 'Osvoji cijelu mrežu birajući boje.';

  @override
  String get game13Description => 'Spoji točke iste boje i ispuni sva polja.';

  @override
  String get game14Description => 'Gurni kutije na ciljna polja.';

  @override
  String get game15Description => 'Okreći cijevi i spoji izvor s odvodom.';

  @override
  String get game16Description => 'Ponovi niz boja koji stalno raste.';

  @override
  String get game17Description => 'Okreći karte i pronađi parove.';

  @override
  String get game18Description => 'Potopi neprijateljsku flotu.';

  @override
  String get game19Description =>
      'Pogodi riječ prije nego što vješala budu nacrtana.';

  @override
  String get game20Description => 'Pronađi skrivene riječi u mreži slova.';

  @override
  String get game21Description => 'Riješi križaljku 5×5.';

  @override
  String get game22Description => 'Posloži 8 pločica po redu.';

  @override
  String get game23Description => 'Upiši znamenke da zbrojevi odgovaraju.';

  @override
  String get game24Description => 'Osjenčaj polja i ukloni ponavljanja.';

  @override
  String get game25Description => 'Podijeli mrežu na otoke i more.';

  @override
  String get game26Description =>
      'Nacrtaj jednu zatvorenu petlju prema brojevima.';

  @override
  String get game27Description =>
      'Postavi žarulje da osvijetliš sva bijela polja.';

  @override
  String get game28Description =>
      'Postavi šatore uz stabla tako da se ne dodiruju.';

  @override
  String get game29Description => 'Složi oblik iz 3 trakaste zagonetke.';

  @override
  String get game30Description => 'Ispuni mrežu prema računima u kavezima.';

  @override
  String get game31Description => 'Zamijeni slova znamenkama i riješi.';

  @override
  String get game32Description =>
      'Rasporedi brojeve da svi zbrojevi budu isti.';

  @override
  String get game33Description => 'Prati bitove kroz sklopove AND/OR/NOT.';

  @override
  String get game34Description => 'Mudro uzimaj predmete i pobijedi.';

  @override
  String get game35Description => 'Zatvaraj kvadratiće i skupljaj bodove.';

  @override
  String get game36Description => 'Složi tri u nizu.';

  @override
  String get game37Description => 'Prvi složi 5 u nizu na ploči 15×15.';

  @override
  String get game38Description =>
      'Okreći protivničke žetone i zavladaj pločom.';

  @override
  String get game39Description => 'Riješi mat u 1 i mat u 2 poteza.';

  @override
  String get game40Description => 'Pojedi sve protivničke figure.';

  @override
  String get game41Description => 'Uklanjaj parove slobodnih pločica.';

  @override
  String get game42Description => 'Složi temelje po bojama od asa do kralja.';

  @override
  String get game43Description => 'Očisti sve karte uz četiri slobodna mjesta.';

  @override
  String get game44Description => 'Slaži i uklanjaj cijele nizove u boji.';

  @override
  String get game45Description => 'Sij kamenčiće i napuni svoje spremište.';

  @override
  String get game46Description => 'Premjesti hrpu diskova na drugi štap.';

  @override
  String get game47Description => 'Snađi se u nasumičnom labirintu.';

  @override
  String get game48Description => 'Gledaj kako BFS/A* traži najkraći put.';

  @override
  String get game49Description => 'Spoji otoke pravim brojem mostova.';

  @override
  String get game50Description => 'Upiši 0 i 1 uz ravnotežu i bez ponavljanja.';

  @override
  String get game51Description => 'Iz tragova otkrij tko ima ribu.';

  @override
  String get game52Description => 'Stavi 2 zvijezde u red, stupac i područje.';

  @override
  String get game53Description => 'Puni termometre prema brojevima.';

  @override
  String get game54Description => 'Binarna mreža 6×6 s pravilima ravnoteže.';

  @override
  String get game55Description =>
      'Upiši visine tako da brojevi uz rub odgovaraju.';

  @override
  String get game56Description => 'Upiši znamenke uz znakove nejednakosti.';

  @override
  String get game57Description => 'Niži uzastopne brojeve, i dijagonalno.';

  @override
  String get game58Description => 'Niži uzastopne brojeve vodoravno i okomito.';

  @override
  String get game59Description => 'Računski kavezi bez ponavljanja znamenaka.';

  @override
  String get game60Description =>
      'Ispuni područja 1–N, isti brojevi se ne dodiruju.';

  @override
  String get game61Description => 'Stvori simetrična područja oko točaka.';

  @override
  String get game62Description => 'Oboji polja; svaka boja ostaje povezana.';

  @override
  String get game63Description => 'Pronađi skrivene domino pločice u mreži.';

  @override
  String get game64Description =>
      'Nacrtaj petlju prema bijelim i crnim krugovima.';

  @override
  String get game65Description => 'Sjenčaj polja prema brojevima u kutovima.';

  @override
  String get game66Description =>
      'Sjenčaj pravokutne otoke s po jednim brojem.';

  @override
  String get game67Description =>
      'Postavi trokute da nastanu bijeli pravokutnici.';

  @override
  String get game68Description =>
      'Povlači blokove i puni linije na mreži 10×10.';

  @override
  String get game69Description => 'Posloži 7 likova i ispuni siluetu.';

  @override
  String get game70Description => 'Složi svih 12 pentomina u pravokutnik.';

  @override
  String get game71Description => 'Pretači tekućinu dok svaka boja nije sama.';

  @override
  String get game72Description => 'Posloži epruvete s 4 sloja tekućine.';

  @override
  String get game73Description => 'Premještaj kuglice i sortiraj po bojama.';

  @override
  String get game74Description => 'Preskači klinove dok ne ostane samo jedan.';

  @override
  String get game75Description => 'Klinovi na ploči u obliku romba.';

  @override
  String get game76Description => 'Pomiči aute da crveni izađe iz gužve.';

  @override
  String get game77Description => 'Pomiči blokove i oslobodi izlazni.';

  @override
  String get game78Description => 'Izvezi aute s parkirališta.';

  @override
  String get game79Description => 'Okreći dijelove da se svi rubovi slažu.';

  @override
  String get game80Description => 'Zrcalima usmjeri lasere na mete.';

  @override
  String get game81Description => 'Otkrij skrivena zrcala prema laserima.';

  @override
  String get game82Description => 'Križaj brojeve do zadanih zbrojeva.';

  @override
  String get game83Description => 'Sudoku s nepravilnim područjima.';

  @override
  String get game84Description => 'Znamenke na strelici daju broj u krugu.';

  @override
  String get game85Description => 'Sudoku sa zbrojevima u kavezima.';

  @override
  String get game86Description => 'Postavi N dama da se ne napadaju.';

  @override
  String get game87Description => 'Posjeti svako polje skakačem točno jednom.';

  @override
  String get game88Description => 'Oboji kartu s 4 boje; susjedi se razlikuju.';

  @override
  String get game89Description =>
      'Prijeđi sve crte jednom, bez dizanja olovke.';

  @override
  String get game90Description =>
      '3 karte: svako obilježje isto ili različito.';

  @override
  String get game91Description => 'Od 4 broja računanjem napravi 24.';

  @override
  String get game92Description =>
      'Spoji 6 brojeva i pogodi troznamenkasti cilj.';

  @override
  String get game93Description => 'Predvidi sljedeći član brojevnog niza.';

  @override
  String get game94Description => 'Dodirni ono što ne pripada.';

  @override
  String get game95Description => 'Zapamti i ponovi uzorak na točkama.';

  @override
  String get game96Description => 'Prepoznaj ispravno okrenut oblik.';

  @override
  String get game97Description => 'Dodirni boju slova, ne gledaj značenje.';

  @override
  String get game98Description => 'Dodirni bljesak što brže možeš.';

  @override
  String get game99Description => 'Dešifriraj rečenice sa zamjenom slova.';

  @override
  String get game100Description => 'Povlačenjem vodi kuglicu kroz labirint.';

  @override
  String get commonScore => 'Bodovi';

  @override
  String get commonBest => 'Rekord';

  @override
  String get commonKeepPlaying => 'Igraj dalje';

  @override
  String get commonNoMovesLeft => 'Nema više poteza';

  @override
  String commonFinalScore(Object score) {
    return 'Konačni rezultat: $score';
  }

  @override
  String get commonBoardSize => 'Veličina ploče';

  @override
  String get commonDifficulty => 'Težina';

  @override
  String get commonEasy => 'Lako';

  @override
  String get commonMedium => 'Srednje';

  @override
  String get commonHard => 'Teško';

  @override
  String get commonTime => 'Vrijeme';

  @override
  String get commonMoves => 'Potezi';

  @override
  String get commonLevel => 'Razina';

  @override
  String get commonPause => 'Pauza';

  @override
  String get commonPlay => 'Igraj';

  @override
  String get commonStart => 'Start';

  @override
  String get commonGameOver => 'Kraj igre';

  @override
  String get commonYouWin => 'Pobjeda!';

  @override
  String get commonDrawBoardFull => 'Neriješeno — ploča je puna';

  @override
  String commonCellAt(Object row, Object col) {
    return 'Red $row, stupac $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'prazno';

  @override
  String commonSolvedInTime(Object time) {
    return 'Riješeno za $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Riješeno u $count poteza',
      few: 'Riješeno u $count poteza',
      one: 'Riješeno u $count potezu',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'Pokaži pomoć';

  @override
  String get commonRetryPuzzle => 'Ponovi ovu zagonetku';

  @override
  String get commonErase => 'Obriši';

  @override
  String get commonDelete => 'Izbriši';

  @override
  String get commonYou => 'Ti';

  @override
  String get commonAi => 'AI';

  @override
  String get commonAiDifficulty => 'Jačina AI-ja';

  @override
  String get commonAiThinking => 'AI razmišlja…';

  @override
  String get commonTapNewGame => 'Dodirni Nova igra za novu partiju.';

  @override
  String get commonMistakes => 'Greške';

  @override
  String get commonSolved => 'Riješeno';

  @override
  String get commonStreak => 'Niz';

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
    return '$size×$size — lakše';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — teže';
  }

  @override
  String get g01Objective => 'Spajaj pločice i napravi pločicu vrijednu 2048.';

  @override
  String get g01Rule1 =>
      'Povuci prstom (ili koristi strelice) da sve pločice klizneš u jednom smjeru.';

  @override
  String get g01Rule2 =>
      'Dvije pločice s istim brojem spajaju se u jednu dvostruke vrijednosti.';

  @override
  String get g01Rule3 =>
      'Nakon svakog poteza koji promijeni ploču pojavljuje se nova 2 ili 4.';

  @override
  String get g01Rule4 =>
      'Igra završava kad je ploča puna i nema više spajanja.';

  @override
  String get g01Tip1 => 'Najveću pločicu drži u kutu i slaži niz prema njoj.';

  @override
  String get g01Tip2 =>
      'Izbjegavaj potez u smjeru koji bi pomaknuo najveću pločicu.';

  @override
  String g01Reached(Object tile) {
    return 'Dosegnuta pločica $tile!';
  }

  @override
  String get g01KeepGoing => 'Nastavi za još veći rezultat.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size do $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size do $target — teže';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size do $target — prostranije';
  }

  @override
  String get g01Footer => 'Povuci prstom za pomicanje pločica.';

  @override
  String get g02Objective =>
      'Ispuni sva prazna polja tako da svaki red, stupac i kvadrat 3×3 sadrži znamenke od 1 do 9 točno jednom.';

  @override
  String get g02Rule1 =>
      'Dodirni polje da ga odabereš, a zatim znamenku da je upišeš.';

  @override
  String get g02Rule2 =>
      'Ponovno dodirni istu znamenku — ili tipku za brisanje — da isprazniš polje.';

  @override
  String get g02Rule3 =>
      'Početne znamenke su podebljane i ne mogu se mijenjati.';

  @override
  String get g02Rule4 =>
      'Ponovljene znamenke su istaknute pa se greške lako uoče.';

  @override
  String get g02Tip1 =>
      'Potraži redove, stupce ili kvadrate koji već imaju osam znamenaka.';

  @override
  String get g02Tip2 => 'Ako zapneš, zatraži pomoć — točno ispuni jedno polje.';

  @override
  String get g02RevealCell => 'Otkrij jedno polje';

  @override
  String g02CellsLeft(Object count) {
    return 'Ostalo: $count';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Iskorišteno je $count pomoći — za rekord rješavaj bez pomoći.',
      few: 'Iskorištene su $count pomoći — za rekord rješavaj bez pomoći.',
      one: 'Iskorištena je $count pomoć — za rekord rješavaj bez pomoći.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => 'Otkrij sva polja koja ne skrivaju minu.';

  @override
  String get g03Rule1 =>
      'Dodirni polje da ga otkriješ. Prvi je dodir uvijek siguran.';

  @override
  String get g03Rule2 => 'Broj govori koliko mina dodiruje to polje.';

  @override
  String get g03Rule3 =>
      'Dugo pritisni polje da zastavicom označiš moguću minu.';

  @override
  String get g03Rule4 =>
      'Dodirni otkriveni broj čije su sve mine označene da otvoriš ostala polja.';

  @override
  String get g03Rule5 => 'Otkriješ li minu, partija je gotova.';

  @override
  String get g03Tip1 =>
      'Kreni od sredine — prvi dodir uvijek očisti cijelo područje.';

  @override
  String get g03Tip2 =>
      'Ako \"1\" dodiruje točno jedno skriveno polje, na njemu je mina.';

  @override
  String g03ClearedIn(Object time) {
    return 'Očišćeno za $time';
  }

  @override
  String get g03HitMine => 'Pogođena mina';

  @override
  String get g03MinesShown => 'Preostale mine prikazane su crveno.';

  @override
  String get g03Mines => 'Mine';

  @override
  String get g03Reveal => 'Otkrij';

  @override
  String get g03Flag => 'Zastava';

  @override
  String get g03Flagged => 'označeno';

  @override
  String get g03Hidden => 'skriveno';

  @override
  String get g03Mine => 'mina';

  @override
  String get g04Objective => 'Pojedi što više hrane bez sudara.';

  @override
  String get g04Rule1 =>
      'Povuci prstom ili koristi strelice za upravljanje zmijom.';

  @override
  String get g04Rule2 => 'Svaki zalogaj donosi 10 bodova i produljuje zmiju.';

  @override
  String get g04Rule3 => 'Zmija ubrzava kako raste.';

  @override
  String get g04Rule4 => 'Udarac u zid ili vlastito tijelo završava igru.';

  @override
  String get g04Tip1 =>
      'Možeš sigurno pratiti vlastiti rep — on se miče s puta.';

  @override
  String get g04Tip2 => 'U početku se drži rubova i ostavi sredinu slobodnom.';

  @override
  String get g04Perfect => 'Savršena igra — ploča je puna!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'Duljina $length · Bodovi $score';
  }

  @override
  String get g04Length => 'Duljina';

  @override
  String get g04FooterRunning => 'Povuci za smjer.';

  @override
  String get g04FooterIdle => 'Povuci ili pritisni Igraj za početak.';

  @override
  String get g05Objective =>
      'Očisti što više redova prije nego što hrpa dođe do vrha.';

  @override
  String get g05Rule1 =>
      'Povuci lijevo ili desno za pomicanje bloka; dodirni za okretanje.';

  @override
  String get g05Rule2 => 'Povuci dolje da blok odmah padne.';

  @override
  String get g05Rule3 => 'Ispuni cijeli red da ga očistiš i osvojiš bodove.';

  @override
  String get g05Rule4 =>
      'Čišćenje više redova odjednom donosi puno više bodova.';

  @override
  String get g05Rule5 =>
      'Svakih deset redova raste razina i blokovi padaju brže.';

  @override
  String get g05Tip1 => 'Blijedi obris pokazuje kamo će blok pasti.';

  @override
  String get g05Tip2 =>
      'Blok koji još ne možeš smjestiti spremi i vrati ga kasnije.';

  @override
  String get g05Tip3 =>
      'Ostavi jedan stupac slobodan za dugački blok i očisti četiri reda odjednom.';

  @override
  String get g05Lines => 'Redovi';

  @override
  String get g05ToppedOut => 'Hrpa je došla do vrha';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return 'Redovi: $lines · Razina: $level';
  }

  @override
  String get g05FieldRunning =>
      'Polje za igru. Dodirni za okretanje; povuci za pomak ili pad.';

  @override
  String get g05FieldIdle => 'Polje za igru. Dodirni za početak.';

  @override
  String get g05Hold => 'Spremi';

  @override
  String get g05Next => 'Sljedeći';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: prazno';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: blok $piece';
  }

  @override
  String get g05MoveLeft => 'Pomakni lijevo';

  @override
  String get g05Rotate => 'Okreni';

  @override
  String get g05HardDrop => 'Spusti odmah';

  @override
  String get g05MoveRight => 'Pomakni desno';

  @override
  String get g06Objective =>
      'Pomiči pločice dok ne budu poredane od 1 do 15, s prazninom na kraju.';

  @override
  String get g06Rule1 =>
      'Dodirni bilo koju pločicu u istom redu ili stupcu kao prazno mjesto.';

  @override
  String get g06Rule2 =>
      'Cijeli red ili stupac između pločice i praznine klizne odjednom.';

  @override
  String get g06Rule3 => 'Pločice koje su već na pravom mjestu su istaknute.';

  @override
  String get g06Tip1 =>
      'Najprije složi gornji red, zatim lijevi stupac i nastavi prema unutra.';

  @override
  String get g06Tip2 => 'Svaka podijeljena ploča sigurno je rješiva.';

  @override
  String get g06Placed => 'Na mjestu';

  @override
  String get g06Footer => 'Dodirni izdignutu pločicu da je pomakneš.';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return 'Pločica $value, red $row, stupac $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return 'Pločica $value, red $row, stupac $col, može se pomaknuti';
  }

  @override
  String get g07Objective => 'Složi četiri svoja žetona u niz prije AI-ja.';

  @override
  String get g07Rule1 => 'Dodirni stupac da u njega ubaciš žeton.';

  @override
  String get g07Rule2 => 'Žetoni se slažu odozdo prema gore.';

  @override
  String get g07Rule3 =>
      'Pobjeđuje četiri u nizu — vodoravno, okomito ili dijagonalno.';

  @override
  String get g07Rule4 => 'Ako se ploča napuni bez niza, neriješeno je.';

  @override
  String get g07Tip1 => 'Središnji stupac sudjeluje u najviše dobitnih nizova.';

  @override
  String get g07Tip2 => 'Traži potez koji ti daje dvije prijetnje odjednom.';

  @override
  String get g07FourInRow => 'Četiri u nizu.';

  @override
  String get g07AiWins => 'AI pobjeđuje';

  @override
  String get g07TryCentre => 'Sljedeći put probaj središnji stupac.';

  @override
  String get g07YourTurn => 'Ti si na potezu — dodirni stupac i ubaci žeton.';

  @override
  String g07ColumnDrop(Object col) {
    return 'Stupac $col, dodirni za ubacivanje';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'Stupac $col, pun';
  }

  @override
  String get g08Objective => 'Ispuni polja koja tvore skrivenu sliku.';

  @override
  String get g08Rule1 =>
      'Brojevi uz red ili stupac redom navode nizove ispunjenih polja.';

  @override
  String get g08Rule2 =>
      'Trag \"3 1\" znači tri ispunjena, barem jedna praznina, zatim jedno ispunjeno.';

  @override
  String get g08Rule3 =>
      'Dodirni polje da ga ispuniš; dodirni ponovno da ga isprazniš.';

  @override
  String get g08Rule4 =>
      'U načinu križića označi polja za koja znaš da su prazna.';

  @override
  String get g08Rule5 => 'Trag izblijedi kad mu linija odgovara.';

  @override
  String get g08Tip1 =>
      'Počni s najduljim tragovima — imaju najmanje mogućih položaja.';

  @override
  String get g08Tip2 =>
      'Svaka se zagonetka može riješiti logikom; nikad ne moraš pogađati.';

  @override
  String get g08ClearMarks => 'Obriši oznake';

  @override
  String get g08Left => 'Ostalo';

  @override
  String get g08Complete => 'Slika je gotova!';

  @override
  String get g08NoMistakes => 'Riješeno bez ijedne greške.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usput $count grešaka.',
      few: 'Usput $count greške.',
      one: 'Usput $count greška.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'Ispuni';

  @override
  String get g08Cross => 'Križić';

  @override
  String get g08Filled => 'ispunjeno';

  @override
  String get g08Crossed => 'prekriženo';

  @override
  String get g09Objective =>
      'Pogodi skrivenu riječ od pet slova u šest pokušaja.';

  @override
  String get g09Rule1 =>
      'Upiši riječ od pet slova i pritisni Enter da je pošalješ.';

  @override
  String get g09Rule2 =>
      'Zelena pločica znači da je slovo točno i na pravom mjestu.';

  @override
  String get g09Rule3 =>
      'Žuta pločica znači da je slovo u riječi, ali na drugom mjestu.';

  @override
  String get g09Rule4 => 'Siva pločica znači da slova uopće nema u riječi.';

  @override
  String get g09Rule5 =>
      'Tipkovnica se boji kako otkrivaš što koje slovo znači.';

  @override
  String get g09Rule6 =>
      'Teški način (plamen, prije prvog pokušaja): svaki dobiveni trag mora se iskoristiti — zelena slova ostaju na mjestu, žuta se moraju pojaviti.';

  @override
  String get g09Tip1 =>
      'Počni riječju bogatom samoglasnicima i čestim suglasnicima.';

  @override
  String get g09Tip2 =>
      'Ponovljeno slovo dobiva samo onoliko oznaka koliko ih ima u rješenju.';

  @override
  String get g09HardOn => 'Teški način: otkriveni tragovi su obvezni';

  @override
  String get g09HardOff => 'Teški način isključen';

  @override
  String get g09TooShort => 'Premalo slova';

  @override
  String get g09NotAWord => 'Riječi nema na popisu';

  @override
  String get g09RoundOver => 'Runda je gotova';

  @override
  String get g09UseHints => 'Iskoristi tragove';

  @override
  String g09MustPlace(Object position, Object letter) {
    return 'Slovo na mjestu $position mora biti $letter.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'Riječ mora sadržavati slovo $letter.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Riješeno u $count pokušaja',
      few: 'Riješeno u $count pokušaja',
      one: 'Riješeno u $count pokušaju',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'Niz: $count';
  }

  @override
  String get g09NextWord => 'Sljedeća riječ';

  @override
  String g09WordWas(Object word) {
    return 'Riječ je bila $word';
  }

  @override
  String get g09StreakReset => 'Tvoj niz je poništen.';

  @override
  String get g09TryAnother => 'Nova riječ';

  @override
  String get g09HardModeOnTooltip => 'Teški način je uključen';

  @override
  String get g09HardModeTooltip => 'Teški način (prije prvog pokušaja)';

  @override
  String get g09Tries => 'Pokušaji';

  @override
  String get g09Correct => 'točno';

  @override
  String get g09WrongPlace => 'krivo mjesto';

  @override
  String get g09NotInWord => 'nije u riječi';

  @override
  String get g09NotSubmitted => 'nije poslano';

  @override
  String get g09Enter => 'ENTER';

  @override
  String get g10Objective => 'Ugasi sva svjetla.';

  @override
  String get g10Rule1 =>
      'Dodir na svjetlo mijenja njega i četiri susjedna svjetla.';

  @override
  String get g10Rule2 => 'Dijagonalni susjedi se ne mijenjaju.';

  @override
  String get g10Rule3 =>
      'Dva pritiska na isto svjetlo međusobno se poništavaju.';

  @override
  String get g10Rule4 => 'Svaka podijeljena zagonetka ima rješenje.';

  @override
  String get g10Tip1 =>
      'Radi prema dolje: očisti gornji red pritiscima u redu ispod njega.';

  @override
  String get g10Tip2 =>
      'Redoslijed nije važan — samo koja svjetla pritisneš i koliko puta.';

  @override
  String get g10Lit => 'Upaljeno';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sva svjetla ugašena u $count poteza',
      few: 'Sva svjetla ugašena u $count poteza',
      one: 'Sva svjetla ugašena u $count potezu',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'Dodirni svjetlo da promijeniš njega i susjede.';

  @override
  String get g10On => 'upaljeno';

  @override
  String get g10Off => 'ugašeno';

  @override
  String get commonColorBlue => 'Plava';

  @override
  String get commonColorYellow => 'Žuta';

  @override
  String get commonColorGreen => 'Zelena';

  @override
  String get commonColorRed => 'Crvena';

  @override
  String get commonColorPurple => 'Ljubičasta';

  @override
  String get commonColorCyan => 'Cijan';

  @override
  String get commonColorPink => 'Roza';

  @override
  String get commonColorOrange => 'Narančasta';

  @override
  String get commonColorLime => 'Limeta';

  @override
  String get commonColorNavy => 'Tamnoplava';

  @override
  String get commonNormal => 'Obično';

  @override
  String get commonUndo => 'Poništi';

  @override
  String get commonRestart => 'Ispočetka';

  @override
  String get commonNewPuzzle => 'Nova zagonetka';

  @override
  String get commonNextPuzzle => 'Sljedeća zagonetka';

  @override
  String get commonNextLevel => 'Sljedeća razina';

  @override
  String get commonPlayAgain => 'Igraj ponovno';

  @override
  String get commonChooseLevel => 'Odaberi razinu';

  @override
  String get commonPairs => 'Parovi';

  @override
  String get commonFound => 'Nađeno';

  @override
  String get commonWins => 'Pobjede';

  @override
  String commonBestTime(Object time) {
    return 'Najbolje vrijeme: $time';
  }

  @override
  String get commonOutOfMoves => 'Nema više poteza';

  @override
  String get commonDirUp => 'gore';

  @override
  String get commonDirDown => 'dolje';

  @override
  String get commonDirLeft => 'lijevo';

  @override
  String get commonDirRight => 'desno';

  @override
  String get g11Objective =>
      'Otkrij skrivenu šifru od četiri boje u deset pokušaja.';

  @override
  String get g11Rule1 =>
      'Dodirni mjesto da ga odabereš, a zatim boju da je postaviš.';

  @override
  String get g11Rule2 => 'Pošalji pokušaj kad su sva četiri mjesta popunjena.';

  @override
  String get g11Rule3 => 'Puni klin znači da je boja točna i na pravom mjestu.';

  @override
  String get g11Rule4 =>
      'Šuplji klin znači da je boja točna, ali na krivom mjestu.';

  @override
  String get g11Rule5 => 'Položaj klinova ne govori na koje se mjesto odnose.';

  @override
  String get g11Tip1 =>
      'Najprije provjeri koje se boje uopće pojavljuju, a zatim ih rasporedi.';

  @override
  String get g11Tip2 =>
      'Pomoć upisuje pokušaj koji se slaže sa svime što već znaš.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · broj boja: $colors';
  }

  @override
  String get g11SuggestGuess => 'Predloži pokušaj';

  @override
  String get g11Tries => 'Pokušaji';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Šifra razbijena u $count pokušaja',
      few: 'Šifra razbijena u $count pokušaja',
      one: 'Šifra razbijena u $count pokušaju',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'Nema više pokušaja';

  @override
  String g11CodeWas(Object code) {
    return 'Šifra je bila $code.';
  }

  @override
  String get g11EmptySlot => 'Prazno mjesto';

  @override
  String get g11FilledSlot => 'Popunjeno mjesto';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return 'točnih: $exact, na krivom mjestu: $misplaced';
  }

  @override
  String get g11Submit => 'Pošalji pokušaj';

  @override
  String get g12Objective =>
      'Preplavi cijelu ploču jednom bojom prije nego što ostaneš bez poteza.';

  @override
  String get g12Rule1 => 'Tvoje područje počinje u gornjem lijevom kutu.';

  @override
  String get g12Rule2 => 'Odaberi boju i prebojit ćeš cijelo svoje područje.';

  @override
  String get g12Rule3 => 'Susjedna polja te boje pridružuju se tvom području.';

  @override
  String get g12Rule4 =>
      'Polja se spajaju samo gore, dolje, lijevo i desno — nikad dijagonalno.';

  @override
  String get g12Tip1 => 'Svaki uzorak boje pokazuje koliko bi polja donio.';

  @override
  String get g12Tip2 =>
      'Najveći trenutačni dobitak nije uvijek najbolji dugoročni potez.';

  @override
  String get g12PlayBestMove => 'Odigraj najbolji potez';

  @override
  String get g12Claimed => 'Osvojeno';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Preplavljeno u $count poteza',
      few: 'Preplavljeno u $count poteza',
      one: 'Preplavljeno u $count potezu',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return 'Poteza viška: $count.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return 'Osvojeno $percent%.';
  }

  @override
  String get g12CurrentColour => 'Trenutačna boja';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Donosi $count polja',
      few: 'Donosi $count polja',
      one: 'Donosi $count polje',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective =>
      'Spoji svaki par istih točaka i ispuni svako polje.';

  @override
  String get g13Rule1 =>
      'Povuci od jedne točke do njezina para da nacrtaš cijev.';

  @override
  String get g13Rule2 =>
      'Cijevi se ne smiju križati — crtanje preko druge cijevi skraćuje je.';

  @override
  String get g13Rule3 => 'Povuci natrag po cijevi da poništiš njezin dio.';

  @override
  String get g13Rule4 =>
      'Zagonetka je riješena tek kad su sva polja pokrivena.';

  @override
  String get g13Tip1 =>
      'Počni s točkama u kutovima i uz rubove — imaju manje mogućih putova.';

  @override
  String get g13Tip2 =>
      'Ako do polja može doći samo jedna boja, ta ga boja mora iskoristiti.';

  @override
  String get g13ClearAll => 'Obriši sve cijevi';

  @override
  String get g13Filled => 'Ispunjeno';

  @override
  String get g13Won => 'Sve su cijevi spojene';

  @override
  String g13WonDetail(Object count) {
    return 'Ploča ispunjena, broj boja: $count.';
  }

  @override
  String get g13Hint => 'Povuci od točke do njezina para.';

  @override
  String get g14Objective => 'Gurni svaku kutiju na označeno ciljno polje.';

  @override
  String get g14Rule1 => 'Za hodanje povuci prstom ili koristi strelice.';

  @override
  String get g14Rule2 => 'Kad hodaš u kutiju, gurneš je za jedno polje.';

  @override
  String get g14Rule3 =>
      'Možeš samo gurati — nikad povlačiti — i to po jednu kutiju.';

  @override
  String get g14Rule4 =>
      'Kutija uz zidove na dvije susjedne strane više se ne može pomaknuti.';

  @override
  String get g14Tip1 => 'Kutije gurnute u kut zapinju; igra će te upozoriti.';

  @override
  String get g14Tip2 =>
      'Slobodno poništavaj — planiranje unaprijed bolje je od nagađanja.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Razina riješena u $count poteza',
      few: 'Razina riješena u $count poteza',
      one: 'Razina riješena u $count potezu',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count guranja.',
      few: '$count guranja.',
      one: '$count guranje.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'Kutija je zapela u kutu';

  @override
  String get g14StuckDetail => 'Poništi potez ili ponovi razinu.';

  @override
  String get g14Boxes => 'Kutije';

  @override
  String get g14Done => 'Gotovo';

  @override
  String get g14Wall => 'zid';

  @override
  String get g14You => 'ti';

  @override
  String get g14YouOnGoal => 'ti, na cilju';

  @override
  String get g14Box => 'kutija';

  @override
  String get g14BoxOnGoal => 'kutija na cilju';

  @override
  String get g14Goal => 'cilj';

  @override
  String get g14Floor => 'pod';

  @override
  String get g14LevelFirstSteps => 'Prvi koraci';

  @override
  String get g14LevelTwoBoxes => 'Dvije kutije';

  @override
  String get g14LevelCornerStore => 'Dućan na uglu';

  @override
  String get g14LevelSideBySide => 'Jedna uz drugu';

  @override
  String get g14LevelCorridor => 'Hodnik';

  @override
  String get g14LevelCrossing => 'Križanje';

  @override
  String get g14LevelThreeInARow => 'Tri u nizu';

  @override
  String get g14LevelAroundTheBlock => 'Oko bloka';

  @override
  String get g14LevelPantry => 'Smočnica';

  @override
  String get g14LevelZigZag => 'Cik-cak';

  @override
  String get g14LevelFourCorners => 'Četiri kuta';

  @override
  String get g14LevelWarehouse => 'Skladište';

  @override
  String get g15Objective =>
      'Okreći cijevi tako da je svaka pločica spojena s izvorom.';

  @override
  String get g15Rule1 =>
      'Dodirni pločicu da je okreneš za četvrtinu kruga udesno.';

  @override
  String get g15Rule2 => 'Voda teče iz gornjeg lijevog kuta.';

  @override
  String get g15Rule3 =>
      'Napunjene cijevi su istaknute, a suhe ostaju blijede.';

  @override
  String get g15Rule4 =>
      'Zagonetka je riješena kad je svaka pločica napojena i nijedna cijev nije otvorena.';

  @override
  String get g15Tip1 =>
      'Radi od izvora prema van — napojena pločica je riješena.';

  @override
  String get g15Tip2 => 'Kutne i rubne pločice imaju manje ispravnih položaja.';

  @override
  String get g15FixTile => 'Popravi pločicu';

  @override
  String get g15Turns => 'Okreti';

  @override
  String get g15Fed => 'Napojeno';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mreža dovršena u $count okreta',
      few: 'Mreža dovršena u $count okreta',
      one: 'Mreža dovršena u $count okretu',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'Dodirni pločicu da je okreneš.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'otvori: $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'izvor, otvori: $sides, $state';
  }

  @override
  String get g15Flowing => 's vodom';

  @override
  String get g15Dry => 'suho';

  @override
  String get g16Objective => 'Ponovi niz boja. Svake runde dulji je za jednu.';

  @override
  String get g16Rule1 => 'Gledaj kako gumbi redom zasvijetle.';

  @override
  String get g16Rule2 => 'Dodirni ih istim redoslijedom.';

  @override
  String get g16Rule3 => 'Jedan krivi gumb i igra je gotova.';

  @override
  String get g16Rule4 => 'Niz se ubrzava svakih pet rundi.';

  @override
  String get g16Tip1 =>
      'Izgovaraj boje naglas — zvuk je lakše zapamtiti nego sliku.';

  @override
  String get g16Tip2 => 'Duge nizove dijeli u parove umjesto da pamtiš popis.';

  @override
  String get g16PressStart => 'Pritisni Start za igru';

  @override
  String get g16Watch => 'Gledaj niz…';

  @override
  String g16YourTurn(Object count) {
    return 'Ti si na redu — još $count';
  }

  @override
  String g16Reached(Object level) {
    return 'Dosegnuta razina $level';
  }

  @override
  String g16Lit(Object color) {
    return '$color, svijetli';
  }

  @override
  String get g17Objective => 'Pronađi sve parove u što manje poteza.';

  @override
  String get g17Rule1 => 'Dodirni kartu da je okreneš licem gore.';

  @override
  String get g17Rule2 =>
      'Okreni dvije karte: ako se podudaraju, ostaju otvorene.';

  @override
  String get g17Rule3 => 'Ako se ne podudaraju, obje se vraćaju.';

  @override
  String get g17Rule4 => 'Potez je jedan par okrenutih karata.';

  @override
  String get g17Tip1 =>
      'Radi kut po kut — položaj je lakše zapamtiti nego simbol.';

  @override
  String get g17Tip2 =>
      'Kad okreneš novu kartu, imenuj što je i gdje se nalazi.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Svi parovi nađeni u $count poteza · $time',
      few: 'Svi parovi nađeni u $count poteza · $time',
      one: 'Svi parovi nađeni u $count potezu · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'Novo dijeljenje';

  @override
  String get g17Hint => 'Dodirni dvije karte i pronađi par.';

  @override
  String get g17Matched => 'upareno';

  @override
  String get g17FaceUp => 'licem gore';

  @override
  String get g17FaceDown => 'licem dolje';

  @override
  String g17Card(Object number, Object state) {
    return 'Karta $number, $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return 'Karta $number, $state, simbol $symbol';
  }

  @override
  String get g18Objective =>
      'Potopi svih pet neprijateljskih brodova prije nego što računalo potopi tvoje.';

  @override
  String get g18Rule1 => 'Dodirni polje na neprijateljskoj mreži da gađaš.';

  @override
  String get g18Rule2 => 'Crveno polje je pogodak, a blijeda točka promašaj.';

  @override
  String get g18Rule3 => 'Brodovi su dugi 5, 4, 3, 3 i 2 polja.';

  @override
  String get g18Rule4 =>
      'Računalo uzvraća nakon svakog tvog gađanja. U izborniku odaberi koliko dobro cilja: Lako gađa nasumce, Obično lovi oko pogotka, Teško cilja ondje gdje bi tvoji brodovi još mogli biti.';

  @override
  String get g18Tip1 =>
      'Gađaj u dijagonalnoj rešetki — nijedan se brod ne može sakriti.';

  @override
  String get g18Tip2 => 'Kad pogodiš, idi po redu i stupcu da nađeš ostatak.';

  @override
  String get g18FirstShot => 'Ispali prvi hitac.';

  @override
  String get g18YouSank => 'Potopljen neprijateljski brod!';

  @override
  String get g18Hit => 'Pogodak!';

  @override
  String get g18Miss => 'Promašaj.';

  @override
  String g18TheySank(Object event) {
    return '$event Potopili su jedan tvoj brod.';
  }

  @override
  String get g18Opponent => 'Protivnik';

  @override
  String get g18AiEasy => 'Lako — gađa nasumce';

  @override
  String get g18AiNormal => 'Obično — lovi nakon pogotka';

  @override
  String get g18AiHard => 'Teško — cilja gdje brodovi stanu';

  @override
  String get g18Shots => 'Hici';

  @override
  String get g18Enemy => 'Protivnik';

  @override
  String get g18Yours => 'Tvoji';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Neprijateljska flota uništena u $count hitaca',
      few: 'Neprijateljska flota uništena u $count hica',
      one: 'Neprijateljska flota uništena u $count hicu',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'Tvoja je flota potopljena';

  @override
  String get g18NewBattle => 'Nova bitka';

  @override
  String get g18EnemyWaters => 'Neprijateljske vode';

  @override
  String get g18TapToFire => 'Dodirni i gađaj';

  @override
  String get g18YourFleet => 'Tvoja flota';

  @override
  String get g18IncomingFire => 'Na udaru';

  @override
  String get g18HitCell => 'pogodak';

  @override
  String g18HitSunk(Object ship) {
    return 'pogodak, $ship potopljen';
  }

  @override
  String get g18MissCell => 'promašaj';

  @override
  String get g18Unknown => 'nepoznato';

  @override
  String get g18Carrier => 'Nosač aviona';

  @override
  String get g18Battleship => 'Bojni brod';

  @override
  String get g18Cruiser => 'Krstarica';

  @override
  String get g18Submarine => 'Podmornica';

  @override
  String get g18Destroyer => 'Razarač';

  @override
  String get g19Objective => 'Pogodi skrivenu riječ slovo po slovo.';

  @override
  String get g19Rule1 => 'Dodirni slovo da ga pogađaš.';

  @override
  String get g19Rule2 => 'Točna slova otkrivaju se na svim mjestima.';

  @override
  String get g19Rule3 => 'Svako krivo slovo crta novi dio figure.';

  @override
  String get g19Rule4 => 'Šest krivih pokušaja i runda je izgubljena.';

  @override
  String get g19Tip1 =>
      'Počni sa samoglasnicima — svaka riječ ima barem jedan.';

  @override
  String get g19Tip2 => 'Kategorija je prava pomoć; njome suzi izbor.';

  @override
  String get g19WordLength => 'Duljina riječi';

  @override
  String get g19AnyLength => 'Bilo koja duljina';

  @override
  String get g19Easy => 'Lako — 8 ili više slova';

  @override
  String get g19Medium => 'Srednje — 7 slova';

  @override
  String get g19Hard => 'Teško — 6 ili manje slova';

  @override
  String get g19Lives => 'Životi';

  @override
  String g19YouGot(Object word) {
    return 'Pogođeno: \"$word\"';
  }

  @override
  String g19WordWas(Object word) {
    return 'Riječ je bila \"$word\"';
  }

  @override
  String get g19NextWord => 'Sljedeća riječ';

  @override
  String g19WordLabel(Object letters) {
    return 'Riječ: $letters';
  }

  @override
  String get g19Blank => 'prazno';

  @override
  String get g19NotTried => 'nije probano';

  @override
  String get g19Correct => 'točno';

  @override
  String get g19Wrong => 'krivo';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return 'Krivih pokušaja: $count od $max';
  }

  @override
  String get g19TopicAnimals => 'Životinje';

  @override
  String get g19TopicFood => 'Hrana i piće';

  @override
  String get g19TopicPlaces => 'Mjesta';

  @override
  String get g19TopicScience => 'Znanost';

  @override
  String get g19TopicSport => 'Sport i igre';

  @override
  String get g19TopicArt => 'Glazba i umjetnost';

  @override
  String get g19TopicEveryday => 'Svakodnevica';

  @override
  String get g20Objective => 'Pronađi sve skrivene riječi u mreži slova.';

  @override
  String get g20Rule1 =>
      'Riječi idu u svim smjerovima, i unatrag i dijagonalno — osim na Lako, gdje idu samo slijeva nadesno ili prema dolje.';

  @override
  String get g20Rule2 =>
      'U izborniku odaberi Lako (10×10), Obično (12×12) ili Teško (14×14).';

  @override
  String get g20Rule3 => 'Povuci od prvog do posljednjeg slova da uzmeš riječ.';

  @override
  String get g20Rule4 => 'Nađene riječi su istaknute i prekrižene na popisu.';

  @override
  String get g20Rule5 => 'Zagonetka je gotova kad su nađene sve riječi.';

  @override
  String get g20Tip1 => 'Najprije traži rijetka slova — brzo suze izbor.';

  @override
  String get g20Tip2 => 'Provjeri dijagonale; njih je najlakše previdjeti.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size, riječi: $count';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size, riječi: $count, samo naprijed';
  }

  @override
  String g20Won(Object time) {
    return 'Sve riječi nađene za $time';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, nađeno';
  }

  @override
  String get commonConflict => 'sukob';

  @override
  String commonDigit(Object digit) {
    return 'Znamenka $digit';
  }

  @override
  String get commonNewBoard => 'Nova ploča';

  @override
  String get commonNeeded => 'Potrebno';

  @override
  String get commonFilled => 'Ispunjeno';

  @override
  String get commonUndecided => 'neodlučeno';

  @override
  String get commonCrossed => 'prekriženo';

  @override
  String get commonTarget => 'Cilj';

  @override
  String get g22Objective =>
      'Pomiči pločice dok ne budu od 1 do 8, s prazninom na kraju.';

  @override
  String get g22Rule1 => 'Dodirni pločicu uz prazninu da klizne u nju.';

  @override
  String get g22Rule2 => 'Udaljenije pločice u redu ili stupcu klize zajedno.';

  @override
  String get g22Rule3 => 'Svako dijeljenje sigurno je rješivo.';

  @override
  String get g22Tip1 =>
      'Najprije složi gornji red, zatim lijevi stupac — ostatak je zagonetka 2×2.';

  @override
  String get g22Tip2 =>
      'Cilj pokazuje najmanji mogući broj poteza od početne ploče.';

  @override
  String get g22Perfect => 'Savršeno — riješeno u najmanjem broju poteza';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Riješeno u $count poteza (najbolje moguće: $best)',
      few: 'Riješeno u $count poteza (najbolje moguće: $best)',
      one: 'Riješeno u $count potezu (najbolje moguće: $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'Dodirni pločicu uz prazninu da klizne.';

  @override
  String get g22Gap => 'Praznina';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'Pločica $value, red $row, stupac $col';
  }

  @override
  String get g22InPlace => 'na mjestu';

  @override
  String get g22CanMove => 'pomična';

  @override
  String get g23Objective =>
      'Ispuni sva bijela polja brojevima 1–9 tako da zbroj svakog niza odgovara tragu.';

  @override
  String get g23Rule1 => 'Broj iznad dijagonale je zbroj niza desno od njega.';

  @override
  String get g23Rule2 => 'Broj ispod dijagonale je zbroj niza ispod njega.';

  @override
  String get g23Rule3 =>
      'Nijedna se znamenka ne smije ponoviti unutar istog niza.';

  @override
  String get g23Rule4 => 'Dodirni polje, a zatim znamenku da je upišeš.';

  @override
  String get g23Tip1 =>
      'Kratki nizovi s krajnjim zbrojevima su ulaz: 3 u dva polja mogu biti samo 1 i 2.';

  @override
  String get g23Tip2 =>
      'Polje koje dijele dva niza ima dva ograničenja — počni ondje.';

  @override
  String get g23Reveal => 'Otkrij rješenje';

  @override
  String get g23Boards => 'Ploče';

  @override
  String get g23Won => 'Svi se zbrojevi slažu';

  @override
  String get g23Block => 'Crno polje';

  @override
  String g23Clue(Object parts) {
    return 'Trag: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'okomito $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'vodoravno $sum';
  }

  @override
  String get g24Objective =>
      'Osjenčaj polja tako da se nijedan broj ne ponavlja u redu ni stupcu.';

  @override
  String get g24Rule1 =>
      'Dodirni jednom za sjenčanje, ponovno za zaokruživanje, treći put za brisanje.';

  @override
  String get g24Rule2 =>
      'Dva osjenčana polja nikad ne smiju dijeliti stranicu.';

  @override
  String get g24Rule3 =>
      'Sva neosjenčana polja moraju ostati povezana u jedno područje.';

  @override
  String get g24Rule4 => 'Isplati se sjenčati samo broj koji se ponavlja.';

  @override
  String get g24Tip1 => 'Kod tri ista broja zaredom srednji ostaje.';

  @override
  String get g24Tip2 =>
      'Kružić je bilješka za tebe — koristi ga za polja koja sigurno ostaju.';

  @override
  String get g24Repeats => 'Neki se broj još ponavlja u redu ili stupcu.';

  @override
  String get g24Touching => 'Dva osjenčana polja se dodiruju.';

  @override
  String get g24NotRepeat => 'Osjenčano polje nije bilo ponavljanje.';

  @override
  String get g24Split => 'Neosjenčana polja razdvojena su na više područja.';

  @override
  String get g24ShadeOne => 'Osjenčaj polje';

  @override
  String get g24Shaded => 'Osjenčano';

  @override
  String get g24Won => 'Svaki red i stupac je čist';

  @override
  String get g24Hint => 'Dodirni polje da ga osjenčaš.';

  @override
  String get commonShaded => 'osjenčano';

  @override
  String get g24CircledState => 'zaokruženo';

  @override
  String get g25Objective =>
      'Oboji mrežu tako da svaki broj leži na otoku te veličine, a ostatak je jedno povezano more.';

  @override
  String get g25Rule1 =>
      'Dodirom polja mijenjaj: prazno → more → otok → prazno.';

  @override
  String get g25Rule2 =>
      'Svaki otok ima točno jedan broj, jednak svojoj veličini.';

  @override
  String get g25Rule3 => 'Otoci se nikad ne dodiruju stranicama.';

  @override
  String get g25Rule4 => 'More je sve u jednom komadu i nema bloka 2×2.';

  @override
  String get g25Tip1 =>
      'Polje između dva broja mora biti more — ne može pripadati obama.';

  @override
  String get g25Tip2 => 'Počni s jedinicama: svaki susjed broja 1 je more.';

  @override
  String get g25Pool => 'Blok 2×2 je sav u moru.';

  @override
  String get g25SeaSplit => 'More je razdvojeno na više dijelova.';

  @override
  String get g25BadIsland => 'Jedan otok je krive veličine.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count neodlučenih polja.',
      few: 'Još $count neodlučena polja.',
      one: 'Još $count neodlučeno polje.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'Oboji jedno polje';

  @override
  String get g25Sea => 'More';

  @override
  String get g25Left => 'Ostalo';

  @override
  String get g25Won => 'Svaki otok je prave veličine';

  @override
  String g25IslandOf(Object size) {
    return 'otok veličine $size';
  }

  @override
  String get g25SeaState => 'more';

  @override
  String get g25IslandState => 'otok';

  @override
  String get g26Objective => 'Nacrtaj jednu zatvorenu petlju po točkama.';

  @override
  String get g26Rule1 =>
      'Dodirom između dvije točke mijenjaj: ništa → crta → križić → ništa.';

  @override
  String get g26Rule2 =>
      'Broj govori koliko od četiri stranice tog polja petlja koristi.';

  @override
  String get g26Rule3 => 'Petlja se nikad ne grana i ne siječe samu sebe.';

  @override
  String get g26Rule4 => 'Sve crte moraju činiti jednu petlju, a ne više njih.';

  @override
  String get g26Tip1 =>
      '0 znači da se nijedna stranica ne koristi — odmah prekriži sve četiri.';

  @override
  String get g26Tip2 =>
      'Križići su korisni koliko i crte: isključena stranica sužava ostale.';

  @override
  String get g26Start => 'Dodirni između dvije točke i povuci crtu.';

  @override
  String get g26Branch => 'Neka točka ima više od dvije crte.';

  @override
  String get g26WrongClue => 'Broj se ne slaže sa stranicama.';

  @override
  String get g26LooseEnd => 'Crta ima slobodan kraj.';

  @override
  String get g26TwoLoops => 'Postoji više od jedne petlje.';

  @override
  String get g26DrawOne => 'Nacrtaj jednu crtu';

  @override
  String get g26Lines => 'Crte';

  @override
  String get g26Won => 'Jedna čista petlja';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'Vodoravni brid od reda $row, stupca $col, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'Okomiti brid od reda $row, stupca $col, $state';
  }

  @override
  String get commonBlank => 'prazno';

  @override
  String get g26Line => 'crta';

  @override
  String get g27Objective =>
      'Osvijetli sva bijela polja, a da nijedne dvije žarulje ne svijetle jedna na drugu.';

  @override
  String get g27Rule1 =>
      'Dodirom bijelog polja mijenjaj: prazno → žarulja → križić → prazno.';

  @override
  String get g27Rule2 =>
      'Žarulja osvjetljava svoje polje i sjaji po redu i stupcu dok je zid ne zaustavi.';

  @override
  String get g27Rule3 => 'Nijedna žarulja ne smije svijetliti na drugu.';

  @override
  String get g27Rule4 => 'Zid s brojem mora dodirivati točno toliko žarulja.';

  @override
  String get g27Tip1 =>
      '0 isključuje sva četiri polja uz zid — odmah ih prekriži.';

  @override
  String get g27Tip2 =>
      '4 popunjava sva četiri; 3 u kutu gotovo je jednako određena.';

  @override
  String get g27SeeEachOther => 'Dvije žarulje svijetle jedna na drugu.';

  @override
  String get g27WrongClue => 'Zid s brojem ima krivi broj žarulja.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count tamnih polja.',
      few: 'Još $count tamna polja.',
      one: 'Još $count tamno polje.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'Postavi žarulju';

  @override
  String get g27Bulbs => 'Žarulje';

  @override
  String get g27DarkPill => 'Tamno';

  @override
  String get g27Won => 'Sva polja svijetle';

  @override
  String get commonWall => 'zid';

  @override
  String g27WallNeeding(Object count) {
    return 'zid koji traži $count';
  }

  @override
  String get g27Lit => 'svijetli';

  @override
  String get g27DarkState => 'tamno';

  @override
  String get g27Bulb => 'žarulja';

  @override
  String get g28Objective =>
      'Uz svako stablo razapni šator, pazeći na brojeve u redovima i stupcima.';

  @override
  String get g28Rule1 =>
      'Dodirom polja mijenjaj: prazno → šator → trava → prazno.';

  @override
  String get g28Rule2 =>
      'Svaki šator ide uz jedno stablo točno iznad, ispod, lijevo ili desno.';

  @override
  String get g28Rule3 => 'Šatori se ne smiju dodirivati, ni kutom.';

  @override
  String get g28Rule4 =>
      'Brojevi govore koliko šatora pripada tom redu ili stupcu.';

  @override
  String get g28Tip1 => 'Red ili stupac s 0 odmah se može popuniti travom.';

  @override
  String get g28Tip2 =>
      'Stablo sa samo jednim slobodnim susjedom prisiljava šator ondje.';

  @override
  String get g28Touching => 'Dva se šatora dodiruju.';

  @override
  String get g28NoPairing => 'Šatori se ne uparuju sa stablima.';

  @override
  String get g28WrongCount => 'Broj u redu ili stupcu ne odgovara.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count šatora za razapeti.',
      few: 'Još $count šatora za razapeti.',
      one: 'Još $count šator za razapeti.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'Razapni šator';

  @override
  String get g28Tents => 'Šatori';

  @override
  String get g28Trees => 'Stabla';

  @override
  String get g28Won => 'Svako stablo ima šator';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Stupac $column treba $count šatora',
      few: 'Stupac $column treba $count šatora',
      one: 'Stupac $column treba $count šator',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Red $row treba $count šatora',
      few: 'Red $row treba $count šatora',
      one: 'Red $row treba $count šator',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'stablo';

  @override
  String get g28Tent => 'šator';

  @override
  String get g28Grass => 'trava';

  @override
  String get g29Objective =>
      'Ispuni polja tako da svaki red i stupac odgovaraju tragu.';

  @override
  String get g29Rule1 =>
      'Dodirom polja mijenjaj: nepoznato → ispunjeno → izrezano → nepoznato.';

  @override
  String get g29Rule2 =>
      'Trag redom navodi duljine ispunjenih nizova na toj liniji.';

  @override
  String get g29Rule3 => 'Nizovi su odvojeni barem jednim izrezanim poljem.';

  @override
  String get g29Rule4 => 'Oblik je pronađen kad su svi redovi i stupci točni.';

  @override
  String get g29Tip1 => 'Trag jednak duljini linije ispunjava cijelu liniju.';

  @override
  String get g29Tip2 =>
      'Izrezati polje korisno je koliko i ispuniti ga — razdvaja nizove.';

  @override
  String get g29SettleOne => 'Riješi jedno polje';

  @override
  String get g29Lines => 'Linije';

  @override
  String get g29Won => 'Oblik je točan';

  @override
  String get g29NewShape => 'Novi oblik';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count linija za uskladiti.',
      few: 'Još $count linije za uskladiti.',
      one: 'Još $count linija za uskladiti.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'Stupac $column, trag $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'Red $row, trag $runs';
  }

  @override
  String get g29Zero => 'nula';

  @override
  String get g29FilledState => 'ispunjeno';

  @override
  String get g29Carved => 'izrezano';

  @override
  String get g30Objective =>
      'Ispuni mrežu tako da svaki red i stupac sadrže svaku znamenku jednom, a svaki kavez pogodi svoj cilj.';

  @override
  String get g30Rule1 => 'Dodirni polje, a zatim znamenku da je upišeš.';

  @override
  String get g30Rule2 =>
      'Kavez je skupina obrubljena debelom crtom; oznaka daje cilj i računsku radnju.';

  @override
  String get g30Rule3 => 'Oduzimanje i dijeljenje vrijede u oba smjera.';

  @override
  String get g30Rule4 =>
      'Kavez sa samim brojem jednostavno sadrži tu znamenku.';

  @override
  String get g30Tip1 => 'Kavezi od jednog polja su besplatni — ispuni ih prvo.';

  @override
  String get g30Tip2 =>
      'Kavez od dva polja s velikim umnoškom obično ima malo mogućnosti.';

  @override
  String get g30FillOne => 'Ispuni jedno polje';

  @override
  String get g30Cages => 'Kavezi';

  @override
  String get g30Won => 'Svi kavezi se slažu';

  @override
  String g30Holds(Object target) {
    return 'U ovom je polju $target.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'Cilj kaveza: $target, broj polja: $count.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'kavez $label';
  }

  @override
  String get commonCpu => 'CPU';

  @override
  String get commonComputerWins => 'Računalo pobjeđuje.';

  @override
  String get commonComputerThinking => 'Računalo razmišlja…';

  @override
  String get commonDraw => 'Neriješeno.';

  @override
  String get commonYourTurnBlack => 'Ti si na potezu — igraš crnima.';

  @override
  String get commonWinningLine => 'dobitni niz';

  @override
  String get commonSelected => 'odabrano';

  @override
  String get commonCanMoveHere => 'potez ovamo moguć';

  @override
  String get commonPuzzle => 'Zagonetka';

  @override
  String get g31Objective =>
      'Otkrij koju znamenku svako slovo predstavlja da račun bude točan.';

  @override
  String get g31Rule1 => 'Dodirni slovo, a zatim znamenku da mu je dodijeliš.';

  @override
  String get g31Rule2 => 'Svako slovo ima drugu znamenku.';

  @override
  String get g31Rule3 => 'Nijedna riječ ne smije počinjati nulom.';

  @override
  String get g31Rule4 => 'Zagonetka je gotova kad je zbrajanje točno.';

  @override
  String get g31Tip1 => 'Početno slovo duljeg zbroja gotovo je uvijek 1.';

  @override
  String get g31Tip2 =>
      'Najprije riješi krajnji desni stupac — u njega se ništa ne prenosi.';

  @override
  String get g31ChoosePuzzle => 'Odaberi zagonetku';

  @override
  String get g31RevealLetter => 'Otkrij jedno slovo';

  @override
  String get g31Letters => 'Slova';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — riješeno';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'Zagonetka: $puzzle';
  }

  @override
  String get g31AssignAll => 'Dodijeli sva slova da provjeriš zbroj.';

  @override
  String g31Correct(Object total) {
    return '$total — točno';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total, a rezultat je $target';
  }

  @override
  String g31Letter(Object letter) {
    return 'Slovo $letter';
  }

  @override
  String get g31Unassigned => 'nedodijeljeno';

  @override
  String get g31InUse => 'zauzeto';

  @override
  String get g32Objective =>
      'Rasporedi brojeve tako da svaki red, stupac i obje dijagonale daju isti zbroj.';

  @override
  String get g32Rule1 => 'Dodirni polje, a zatim broj da ga staviš.';

  @override
  String get g32Rule2 => 'Svaki se broj koristi točno jednom.';

  @override
  String get g32Rule3 => 'Tamna polja su zadana i ne mogu se pomicati.';

  @override
  String get g32Rule4 =>
      'Broj koji je već na ploči premješta se kad ga ponovno staviš.';

  @override
  String get g32Tip1 => 'Srednje polje kvadrata 3×3 uvijek je srednji broj, 5.';

  @override
  String get g32Tip2 => 'Linija koja je puna, a pogrešna, prikazuje se crveno.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · zbroj $total';
  }

  @override
  String get g32FillOne => 'Ispuni jedno polje';

  @override
  String get commonPlaced => 'Stavljeno';

  @override
  String get g32Lines => 'Linije';

  @override
  String g32Won(Object total) {
    return 'Zbroj svake linije je $total';
  }

  @override
  String g32MustSum(Object total) {
    return 'Zbroj svake linije mora biti $total.';
  }

  @override
  String get g32Given => 'zadano';

  @override
  String get g32LineWrong => 'kriva linija';

  @override
  String g32Number(Object number) {
    return 'Broj $number';
  }

  @override
  String get g32PlacedState => 'stavljeno';

  @override
  String get g33Objective => 'Otkrij što sklop daje za zadane ulaze.';

  @override
  String get g33Rule1 =>
      'Svaka runda zadaje ulazne bitove. Prati ih kroz sklopove.';

  @override
  String get g33Rule2 => 'Zatim predvidi izlaz: dodirni 0 ili 1.';

  @override
  String get g33Rule3 =>
      'Kad odgovoriš, žice zasvijetle i pokažu što se stvarno dogodilo.';

  @override
  String g33Rule4(Object count) {
    return 'Točni odgovori zaredom grade niz. Nakon $count ručno izrađenih sklopova dolazi Nasumični sklop: svake runde novi.';
  }

  @override
  String get g33Tip1 => 'Radi od vrha prema dnu i usput zapiši svaku žicu.';

  @override
  String get g33Tip2 => 'NAND i NOR su samo AND i OR s obrnutim rezultatom.';

  @override
  String get g33ChooseCircuit => 'Odaberi sklop';

  @override
  String get g33RandomOption => 'Nasumični sklop (novi svake runde)';

  @override
  String get g33RandomCircuit => 'Nasumični sklop';

  @override
  String g33HalfAdder(Object formula) {
    return 'Prijenos poluzbrajala: $formula';
  }

  @override
  String get g33Majority => 'Većina: dva ili više ulaza su 1';

  @override
  String g33Correct(Object value) {
    return 'Točno — izlaz je $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'Izlaz je $value, a ne $guess';
  }

  @override
  String get g33NextCircuit => 'Sljedeći sklop';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dubina $depth · $count vrata',
      few: 'Dubina $depth · $count vrata',
      one: 'Dubina $depth · $count vrata',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'Drugi sklop';

  @override
  String get g33NewInputs => 'Novi ulazi, isti sklop';

  @override
  String g33Input(Object name, Object value) {
    return 'Ulaz $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $gate od $inputs';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a i $b';
  }

  @override
  String get g33Question => 'Što je izlaz sklopa?';

  @override
  String g33Answer(Object value) {
    return 'Odgovor $value';
  }

  @override
  String get g33HintAnd => 'Izlaz je 1 samo kad su oba ulaza 1.';

  @override
  String get g33HintOr => 'Izlaz je 1 kad je barem jedan ulaz 1.';

  @override
  String get g33HintNot => 'Izlaz je obrnuti A. B nije spojen.';

  @override
  String get g33HintXor => 'Izlaz je 1 kad se ulazi razlikuju.';

  @override
  String get g33HintNand => 'Izlaz je 0 samo kad su oba ulaza 1.';

  @override
  String get g33HintAndOr => 'AND prva dva, zatim OR s C.';

  @override
  String get g33HintAndBOrC => 'OR zadnja dva, zatim AND s A.';

  @override
  String get g33HintNotXor => 'Najprije obrni A, zatim XOR rezultat s B.';

  @override
  String get g33HintXorNotC => 'A i B moraju biti različiti, a C mora biti 0.';

  @override
  String get g33HintNor => 'NOR je 1 samo kad su oba ulaza 0.';

  @override
  String get g33HintHalfAdder => 'A mora biti 1, a od B i C točno jedan.';

  @override
  String get g33HintMajority => 'Izlaz je 1 kad su barem dva od tri ulaza 1.';

  @override
  String get g33HintRandom => 'Rješavaj vrata po vrata i zapisuj svaku žicu.';

  @override
  String get g34Objective =>
      'Uzimaj predmete s hrpa. Što znači uzeti zadnji, određuje pravilo koje odabereš.';

  @override
  String get g34Rule1 =>
      'Na svom potezu uzmi koliko god predmeta s jedne hrpe.';

  @override
  String get g34Rule2 => 'Moraš uzeti barem jedan.';

  @override
  String get g34Rule3 =>
      'Računalo igra Nim savršeno — nikad ne propusti pobjedu.';

  @override
  String get g34Rule4 =>
      'U izborniku biraj između „zadnji pobjeđuje” i „zadnji gubi”.';

  @override
  String get g34Tip1 =>
      'Pozicija je za tebe izgubljena kad XOR svih hrpa daje nulu.';

  @override
  String get g34Tip2 =>
      'Radije nastoji računalu predati uravnoteženu poziciju nego pohlepno uzimati.';

  @override
  String g34TakeFrom(Object pile) {
    return 'Uzmi s hrpe $pile.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'Računalo je s hrpe $pile uzelo: $count.';
  }

  @override
  String get g34TapPile => 'Dodirni hrpu da uzmeš s nje.';

  @override
  String get g34ScoringRule => 'Pravilo pobjede';

  @override
  String get g34Left => 'Ostalo';

  @override
  String get g34WonBanner => 'Pobijeđen savršeni igrač';

  @override
  String get g34LostNormal => 'Računalo je uzelo zadnji predmet';

  @override
  String get g34LostMisere => 'Zadnji predmet ostao je tebi';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hrpa $pile, $count predmeta',
      few: 'Hrpa $pile, $count predmeta',
      one: 'Hrpa $pile, $count predmet',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return 'Uzmi $count';
  }

  @override
  String get g34RuleNormal => 'Zadnji pobjeđuje';

  @override
  String get g34RuleNormalDesc => 'Uzmi posljednji predmet i pobijedi.';

  @override
  String get g34RuleMisere => 'Zadnji gubi';

  @override
  String get g34RuleMisereDesc => 'Tko mora uzeti posljednji predmet, gubi.';

  @override
  String get g35Objective => 'Zatvori više kvadratića od računala.';

  @override
  String get g35Rule1 =>
      'Dodirni između dvije točke da nacrtaš crtu najbližu prstu.';

  @override
  String get g35Rule2 =>
      'Kad nacrtaš četvrtu stranu kvadratića, on je tvoj — i opet si na potezu.';

  @override
  String get g35Rule3 => 'Igra završava kad su nacrtane sve crte.';

  @override
  String get g35Rule4 => 'Pobjeđuje više kvadratića.';

  @override
  String get g35Tip1 =>
      'Izbjegavaj crtati treću stranu kvadratića: time ga predaješ.';

  @override
  String get g35Tip2 =>
      'Pri kraju otvori najkraći lanac da prepustiš najmanje kvadratića.';

  @override
  String get g35YourTurn => 'Ti si na potezu — dodirni između dvije točke.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Izjednačeno: po $count kvadratića',
      few: 'Izjednačeno: po $count kvadratića',
      one: 'Izjednačeno: po $count kvadratić',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'Vodoravna crta od reda $row, stupca $col';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'Okomita crta od reda $row, stupca $col';
  }

  @override
  String get g35Drawn => 'nacrtano';

  @override
  String get g35Open => 'slobodno';

  @override
  String get g36Objective => 'Složi svoje znakove u niz prije računala.';

  @override
  String get g36Rule1 => 'Ti si X i uvijek igraš prvi.';

  @override
  String get g36Rule2 => 'Dodirni prazno polje da staviš svoj znak.';

  @override
  String get g36Rule3 =>
      'Klasična igra traži tri u nizu; Gomoku traži četiri na ploči 5×5.';

  @override
  String get g36Rule4 => 'Niz može biti vodoravan, okomit ili dijagonalan.';

  @override
  String get g36Tip1 =>
      'Računalo na 3×3 igra savršeno — najviše što možeš iznuditi je neriješeno.';

  @override
  String get g36Tip2 => 'Na 3×3 zauzimanje središta najjače je otvaranje.';

  @override
  String get g36YourTurn => 'Ti si na potezu — igraš X.';

  @override
  String get g36Variant => 'Inačica';

  @override
  String get g36WinDrawLoss => 'P/N/I';

  @override
  String get g36DrawBanner => 'Nitko nije mogao složiti niz';

  @override
  String get g36Won => 'Stigao si prvi';

  @override
  String get g36Lost => 'Računalo je stiglo prvo';

  @override
  String get g36Gomoku => 'Gomoku 5×5';

  @override
  String get g37Objective => 'Složi pet svojih kamenčića u niz prije računala.';

  @override
  String get g37Rule1 => 'Igraš crnima (●) i uvijek počinješ.';

  @override
  String get g37Rule2 => 'Dodirni sjecište da postaviš kamenčić.';

  @override
  String get g37Rule3 =>
      'Niz od pet može biti vodoravan, okomit ili dijagonalan.';

  @override
  String get g37Rule4 => 'Kamenčići se nikad ne uzimaju niti uklanjaju.';

  @override
  String get g37Tip1 =>
      'Otvorena trojka — tri kamenčića s mjestom na oba kraja — ako je zanemariš, postaje nezaustavljiva četvorka.';

  @override
  String get g37Tip2 =>
      'Pazi na oba kraja svakog niza; niz zatvoren s obje strane nikad ne može doći do pet.';

  @override
  String get g37Tip3 => 'Poništi vraća tvoj potez i odgovor računala zajedno.';

  @override
  String get g37Full => 'Ploča je puna — neriješeno.';

  @override
  String get g37WinLoss => 'P/I';

  @override
  String get g37DrawBanner => 'Nitko nije složio pet';

  @override
  String get g37Won => 'Pet u nizu';

  @override
  String get g37Lost => 'Računalo je prvo složilo pet';

  @override
  String get g37BlackStone => 'crni kamenčić';

  @override
  String get g37WhiteStone => 'bijeli kamenčić';

  @override
  String get g38Objective => 'Na kraju imaj više žetona na ploči od računala.';

  @override
  String get g38Rule1 => 'Igraš crnima (●) i uvijek počinješ.';

  @override
  String get g38Rule2 =>
      'Potez mora zatvoriti niz računalovih žetona između postavljenog i jednog tvog.';

  @override
  String get g38Rule3 =>
      'Svaki zarobljeni žeton prelazi u tvoju boju, u svim smjerovima odjednom.';

  @override
  String get g38Rule4 =>
      'Ako nemaš dopušten potez, preskačeš i druga strana igra ponovno.';

  @override
  String get g38Rule5 => 'Igra završava kad nijedna strana ne može igrati.';

  @override
  String get g38Tip1 =>
      'Kutovi se nikad ne mogu vratiti — to su najjača polja na ploči.';

  @override
  String get g38Tip2 =>
      'Izbjegavaj polja uz prazan kut; obično ga predaju protivniku.';

  @override
  String get g38Tip3 =>
      'Veliko rano vodstvo je zamka. Manje žetona sredinom igre često znači više izbora poslije.';

  @override
  String g38DrawEach(Object count) {
    return 'Neriješeno — po $count.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'Pobjeđuješ $you–$cpu.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'Računalo pobjeđuje $cpu–$you.';
  }

  @override
  String get g38Passed => 'Računalo nije imalo potez — opet si ti.';

  @override
  String get g38DrawBanner => 'Ploča je podijeljena jednako';

  @override
  String get g38Won => 'Završio si s više žetona';

  @override
  String get g38Lost => 'Računalo je završilo s više žetona';

  @override
  String get g38BlackDisc => 'crni žeton';

  @override
  String get g38WhiteDisc => 'bijeli žeton';

  @override
  String get g38Playable => 'igrivo';

  @override
  String get g39Objective =>
      'Nađi potez koji iznuđuje mat. Bijeli uvijek igra prvi.';

  @override
  String get g39Rule1 => 'Dodirni svoju figuru, a zatim polje kamo treba ići.';

  @override
  String get g39Rule2 => 'Polja na koja smije doći su označena.';

  @override
  String get g39Rule3 =>
      'Mat u 1 treba jedan potez; mat u 2 treba i drugi nakon odgovora crnog.';

  @override
  String get g39Rule4 =>
      'Prihvaća se svaki potez koji stvarno daje mat, ne samo jedno pohranjeno rješenje.';

  @override
  String get g39Tip1 =>
      'Najprije traži šahove, a zatim se pitaj na koje od njih kralj ne može odgovoriti.';

  @override
  String get g39Tip2 =>
      'Kralj bez polja za bijeg često dobije mat jer ga zatvaraju vlastite figure.';

  @override
  String get g39Tip3 =>
      'Ako radije želiš vidjeti rješenje, prikazat će se cijelo.';

  @override
  String get g39Solved => 'Šah-mat — bravo.';

  @override
  String get g39FinishIt => 'Sada dovrši.';

  @override
  String g39Replied(Object move) {
    return 'Crni je odgovorio $move. Sada dovrši.';
  }

  @override
  String get g39Wrong => 'Nije to — pokušaj ponovno.';

  @override
  String get g39Puzzles => 'Problemi';

  @override
  String g39AllOption(Object count) {
    return 'Svi problemi ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'Mat u jednom ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'Mat u dva — teže ($count)';
  }

  @override
  String get g39Reveal => 'Otkrij rješenje';

  @override
  String get g39MateIn1 => 'Mat u jednom';

  @override
  String get g39MateIn2 => 'Mat u dva';

  @override
  String get commonPuzzlePrevious => 'Prethodna zagonetka';

  @override
  String get commonPuzzleNext => 'Sljedeća zagonetka';

  @override
  String g39Title1(Object piece) {
    return 'Mat u 1 — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return 'Mat u 2 — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'Ključna figura: $piece na $square. Jedan njezin potez odmah završava.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'Ključna figura: $piece na $square. Kreni s njom — svaki odgovor crnog vodi u mat.';
  }

  @override
  String get g39King => 'Kralj';

  @override
  String get g39Queen => 'Dama';

  @override
  String get g39Rook => 'Top';

  @override
  String get g39Bishop => 'Lovac';

  @override
  String get g39Knight => 'Skakač';

  @override
  String get g39Pawn => 'Pješak';

  @override
  String get g39WhiteKing => 'bijeli kralj';

  @override
  String get g39WhiteQueen => 'bijela dama';

  @override
  String get g39WhiteRook => 'bijeli top';

  @override
  String get g39WhiteBishop => 'bijeli lovac';

  @override
  String get g39WhiteKnight => 'bijeli skakač';

  @override
  String get g39WhitePawn => 'bijeli pješak';

  @override
  String get g39BlackKing => 'crni kralj';

  @override
  String get g39BlackQueen => 'crna dama';

  @override
  String get g39BlackRook => 'crni top';

  @override
  String get g39BlackBishop => 'crni lovac';

  @override
  String get g39BlackKnight => 'crni skakač';

  @override
  String get g39BlackPawn => 'crni pješak';

  @override
  String get g40Objective =>
      'Uzmi sve figure računala ili ga ostavi bez poteza.';

  @override
  String get g40Rule1 => 'Igraš crvenima i počinješ, krećući se prema gore.';

  @override
  String get g40Rule2 =>
      'Figure se kreću po jedno polje dijagonalno na tamno polje.';

  @override
  String get g40Rule3 => 'Preskoči susjednu protivničku figuru da je uzmeš.';

  @override
  String get g40Rule4 =>
      'Uzimanje je obvezno — ako skok postoji, moraš ga napraviti.';

  @override
  String get g40Rule5 =>
      'Skok koji se može nastaviti mora se nastaviti u istom potezu.';

  @override
  String get g40Rule6 =>
      'Figura koja stigne do zadnjeg reda postaje dama, a dama se kreće u oba smjera.';

  @override
  String get g40Tip1 =>
      'Budući da je uzimanje obvezno, ponuđenom figurom možeš računalo odvući kamo nije htjelo.';

  @override
  String get g40Tip2 =>
      'Čuvanje zadnjeg reda sprječava računalo da dobije damu.';

  @override
  String get g40Tip3 =>
      'Ako 80 poteza nema uzimanja ni pomaka običnih figura, neriješeno je.';

  @override
  String get g40DrawStatus => 'Neriješeno — neko vrijeme bez napretka.';

  @override
  String get g40KeepJumping => 'Nastavi skakati — moraš.';

  @override
  String get g40MustCapture => 'Moraš uzeti.';

  @override
  String get g40YourTurn => 'Ti si na potezu — igraš crvenima.';

  @override
  String get g40DrawBanner => 'Nijedna strana nije napredovala';

  @override
  String get g40Won => 'Očistio si ploču';

  @override
  String get g40Lost => 'Računalo je očistilo ploču';

  @override
  String get g40RedPiece => 'crvena figura';

  @override
  String get g40RedKing => 'crvena dama';

  @override
  String get g40BlackPiece => 'crna figura';

  @override
  String get g40BlackKing => 'crna dama';

  @override
  String get g40Movable => 'pomična';

  @override
  String commonColumn(Object column) {
    return 'Stupac $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'Stupac $column, karta $position';
  }

  @override
  String get commonFaceDown => 'licem dolje';

  @override
  String commonFoundation(Object suit) {
    return 'Temelj: $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$rank $suit';
  }

  @override
  String get commonRankAce => 'As';

  @override
  String get commonRankJack => 'Dečko';

  @override
  String get commonRankQueen => 'Dama';

  @override
  String get commonRankKing => 'Kralj';

  @override
  String get commonSuitSpades => 'pik';

  @override
  String get commonSuitHearts => 'herc';

  @override
  String get commonSuitDiamonds => 'karo';

  @override
  String get commonSuitClubs => 'tref';

  @override
  String get commonHome => 'Složeno';

  @override
  String get commonNewDeal => 'Novo dijeljenje';

  @override
  String get commonAllFoundations => 'Sva četiri temelja su složena.';

  @override
  String get commonTapDestination => 'Dodirni kamo karta treba ići.';

  @override
  String get commonHint => 'Pomoć';

  @override
  String get commonOpponent => 'Protivnik';

  @override
  String commonPlayingLevel(Object level) {
    return 'Igraš: $level';
  }

  @override
  String get commonNotRecordedHint => 'Ne bilježi se — tražio si pomoć';

  @override
  String get commonLeft => 'Ostalo';

  @override
  String get commonGiven => 'zadano';

  @override
  String get commonPlayable => 'igrivo';

  @override
  String get g41Objective => 'Očisti svih 144 pločica uzimajući parove.';

  @override
  String get g41Rule1 =>
      'Pločica je slobodna kad na njoj ništa ne leži i kad joj je lijeva ili desna strana čista.';

  @override
  String get g41Rule2 =>
      'Dodirni dvije slobodne pločice iste vrste da ih uzmeš.';

  @override
  String get g41Rule3 =>
      'Svaki cvijet odgovara svakom cvijetu, a svako godišnje doba svakom dobu.';

  @override
  String get g41Rule4 =>
      'Miješanje ponovno dijeli preostale pločice kad ostaneš bez poteza.';

  @override
  String get g41Tip1 =>
      'Svako se dijeljenje može očistiti, ali ne vodi svaki dopušteni potez do pobjede.';

  @override
  String get g41Tip2 =>
      'Najprije uzimaj pločice s vrha i krajeva — one oslobađaju najviše.';

  @override
  String get g41Tip3 =>
      'Poništi vraća korak ako zapneš; pomoć pokazuje par koji još vodi do kraja.';

  @override
  String get g41Cleared => 'Ploča očišćena.';

  @override
  String get g41NoMovesUndo => 'Nema poteza — poništi ili promiješaj.';

  @override
  String get g41NoMovesShuffle => 'Nema poteza — promiješaj za nastavak.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ostalo je $count pločica.',
      few: 'Ostale su $count pločice.',
      one: 'Ostala je $count pločica.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'Promiješaj';

  @override
  String get g41Shuffles => 'Miješanja';

  @override
  String get g41NoShuffle => 'Očišćeno bez miješanja';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Očišćeno uz $count miješanja',
      few: 'Očišćeno uz $count miješanja',
      one: 'Očišćeno uz $count miješanje',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'Pločica $slot';
  }

  @override
  String get g41Free => 'slobodna';

  @override
  String get g41Blocked => 'blokirana';

  @override
  String get g41Hinted => 'predložena';

  @override
  String g41Circles(Object number) {
    return 'Krugovi $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'Bambus $number';
  }

  @override
  String g41Characters(Object number) {
    return 'Znakovi $number';
  }

  @override
  String get g41WindEast => 'Istočni vjetar';

  @override
  String get g41WindSouth => 'Južni vjetar';

  @override
  String get g41WindWest => 'Zapadni vjetar';

  @override
  String get g41WindNorth => 'Sjeverni vjetar';

  @override
  String get g41DragonRed => 'Crveni zmaj';

  @override
  String get g41DragonGreen => 'Zeleni zmaj';

  @override
  String get g41DragonWhite => 'Bijeli zmaj';

  @override
  String g41Flower(Object number) {
    return 'Cvijet $number';
  }

  @override
  String g41Season(Object number) {
    return 'Doba $number';
  }

  @override
  String get g42Objective => 'Složi sva četiri temelja od asa do kralja.';

  @override
  String get g42Rule1 =>
      'Dodirni kartu da je uzmeš, a zatim mjesto kamo ide. Poništi vraća potez; i to se broji kao potez.';

  @override
  String get g42Rule2 =>
      'U stupcima se karte slažu prema dolje naizmjeničnih boja.';

  @override
  String get g42Rule3 => 'Samo kralj može započeti prazan stupac.';

  @override
  String get g42Rule4 =>
      'Niz karata pomiče se zajedno samo ako je već poredan.';

  @override
  String get g42Rule5 =>
      'Dodirni špil da okreneš kartu — ili tri odjednom, a igriva je samo gornja, ako u izborniku odabereš Vuci tri. Kad se špil potroši, vraća se.';

  @override
  String get g42Tip1 =>
      'Rano okreći skrivene karte — zatrpan stupac je mrtvi teret.';

  @override
  String get g42Tip2 =>
      'Prerano slanje karte na temelj može ostaviti na cjedilu onu kojoj je trebala. Uvijek je možeš vratiti dolje.';

  @override
  String get g42Tip3 => 'Kad su sve karte otvorene, završavanje preuzima.';

  @override
  String get g42EveryCardUp => 'Sve su karte otvorene — dovrši.';

  @override
  String g42HomeCount(Object count) {
    return 'Složeno $count od 52.';
  }

  @override
  String get g42Draw => 'Vuci';

  @override
  String get g42DrawOne => 'Vuci jednu kartu';

  @override
  String get g42DrawThree => 'Vuci tri — teže';

  @override
  String get g42Finish => 'Dovrši';

  @override
  String get g42StockRecycle => 'Špil prazan, dodirni za vraćanje';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Špil, $count karata',
      few: 'Špil, $count karte',
      one: 'Špil, $count karta',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'Otpad';

  @override
  String get g43Objective => 'Složi sva četiri temelja od asa do kralja.';

  @override
  String get g43Rule1 =>
      'Sve su karte otvorene od početka — ništa nije skriveno.';

  @override
  String get g43Rule2 => 'Poništi vraća potez; i to se broji kao potez.';

  @override
  String get g43Rule3 =>
      'U stupcima se karte slažu prema dolje naizmjeničnih boja.';

  @override
  String get g43Rule4 => 'Prazan stupac može započeti bilo koja karta.';

  @override
  String get g43Rule5 => 'Slobodno mjesto prima jednu kartu.';

  @override
  String get g43Rule6 =>
      'Niz se pomiče samo ako ga slobodna mjesta mogu prenijeti kartu po kartu.';

  @override
  String get g43Tip1 =>
      'Granica pomaka je (slobodna mjesta + 1) × 2 za svaki prazan stupac, pa ti slobodna mjesta omogućuju da uopće nešto pomakneš.';

  @override
  String get g43Tip2 =>
      'Pražnjenje stupca vrijedi više nego što izgleda — udvostručuje koliko možeš premjestiti.';

  @override
  String get g43Tip3 =>
      'Gotovo se svako dijeljenje može dobiti, pa je slijepa ulica obično krivi potez, a ne loša sreća.';

  @override
  String get g43NoMoves => 'Nema poteza — podijeli ponovno.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Držiš $count karata — dodirni odredište.',
      few: 'Držiš $count karte — dodirni odredište.',
      one: 'Držiš $count kartu — dodirni odredište.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Možeš pomaknuti $count karata odjednom.',
      few: 'Možeš pomaknuti $count karte odjednom.',
      one: 'Možeš pomaknuti $count kartu odjednom.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'Slobodno mjesto $number';
  }

  @override
  String get g44Objective =>
      'Složi osam nizova od kralja do asa. Svaki dovršeni niz napušta ploču.';

  @override
  String get g44Rule1 =>
      'Stavi kartu na kartu točno za jedan veću — 7 ide na 8.';

  @override
  String get g44Rule2 =>
      'Silazni niz pomiče se kao cjelina ako na njemu ništa ne leži.';

  @override
  String get g44Rule3 => 'Prazan stupac može započeti bilo koja karta.';

  @override
  String get g44Rule4 =>
      'Dijeljenje dodaje po jednu kartu u svaki stupac, ali samo kad nijedan stupac nije prazan.';

  @override
  String get g44Rule5 => 'Otkrivena karta licem dolje sama se okrene.';

  @override
  String get g44Tip1 =>
      'Isprazni stupac kad možeš — to je jedino mjesto za kralja.';

  @override
  String get g44Tip2 =>
      'Prije dijeljenja provjeri može li svaki stupac primiti kartu koju će dobiti; iz neiskoristivog dijeljenja teško se izvući.';

  @override
  String get g44Tip3 =>
      'Poništavanje je neograničeno do zadnjeg dijeljenja, pa isprobavanje ne košta ništa.';

  @override
  String get g44AllRuns => 'Svih osam nizova je složeno.';

  @override
  String get g44HoldingOne => 'Držiš kartu — dodirni kamo ide.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Držiš $count karata — dodirni kamo idu.',
      few: 'Držiš $count karte — dodirni kamo idu.',
      one: 'Držiš $count kartu — dodirni kamo ide.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'Nema poteza i nema se što poništiti.';

  @override
  String get g44FillEmpty => 'Popuni prazan stupac prije dijeljenja.';

  @override
  String get g44NoMoves => 'Nema poteza — poništi ili podijeli ponovno.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count dijeljenja',
      few: 'Još $count dijeljenja',
      one: 'Još $count dijeljenje',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count karata licem dolje.',
      few: '$count karte licem dolje.',
      one: '$count karta licem dolje.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'Nizovi';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return 'Složeno nizova: $done od $total';
  }

  @override
  String g44Deal(Object count) {
    return 'Podijeli ($count)';
  }

  @override
  String get g44CanDrop => 'može ovamo';

  @override
  String get g45Objective =>
      'Na kraju imaj više kamenčića u spremištu od protivnika.';

  @override
  String get g45Rule1 =>
      'Dodirni jednu od svojih šest jamica da uzmeš njezine kamenčiće.';

  @override
  String get g45Rule2 =>
      'Kamenčići se spuštaju po jedan u jamicu, suprotno od kazaljke na satu, i u tvoje spremište, ali nikad u protivničko.';

  @override
  String get g45Rule3 =>
      'Ako zadnji kamenčić padne u tvoje spremište, igraš ponovno.';

  @override
  String get g45Rule4 =>
      'Ako padne u praznu jamicu na tvojoj strani, uzimaš ga i sve iz jamice nasuprot.';

  @override
  String get g45Rule5 =>
      'Kad jedna strana ostane bez kamenčića, druga zadržava ostatak.';

  @override
  String get g45Tip1 =>
      'Slobodni potezi se nadovezuju — traži jamicu čiji broj točno doseže tvoje spremište, pa traži opet.';

  @override
  String get g45Tip2 =>
      'Prazna jamica na tvojoj strani zamka je koja čeka uzimanje.';

  @override
  String get g45Tip3 =>
      'Pazi što potez ostavlja nasuprot protivničkim praznim jamicama.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'Pobjeđuješ $you–$opponent.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'Protivnik pobjeđuje $opponent–$you.';
  }

  @override
  String g45Draw(Object count) {
    return 'Neriješeno, po $count.';
  }

  @override
  String get g45Thinking => 'Protivnik razmišlja…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uzeto $count kamenčića.',
      few: 'Uzeta $count kamenčića.',
      one: 'Uzet $count kamenčić.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'Dodatni potez — igraj opet.';

  @override
  String get g45OpponentFreeTurn => 'Protivnik ima dodatni potez.';

  @override
  String get g45YourTurn => 'Ti si na potezu — dodirni jednu od svojih jamica.';

  @override
  String g45OpponentPit(Object number) {
    return 'Protivnička jamica $number';
  }

  @override
  String g45YourPit(Object number) {
    return 'Tvoja jamica $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, $count kamenčića',
      few: '$place, $count kamenčića',
      one: '$place, $count kamenčić',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'Tvoje spremište';

  @override
  String get g45OpponentStore => 'Protivničko spremište';

  @override
  String get g46Objective => 'Premjesti cijelu hrpu na drugi štap.';

  @override
  String get g46Rule1 =>
      'Dodirni štap da podigneš gornji disk, a zatim mjesto kamo ide.';

  @override
  String get g46Rule2 => 'Pomiče se samo jedan disk odjednom.';

  @override
  String get g46Rule3 => 'Disk nikad ne smije ležati na manjem.';

  @override
  String get g46Rule4 => 'Vrijedi završiti na bilo kojem od druga dva štapa.';

  @override
  String get g46Tip1 =>
      'Za N diskova treba najmanje 2^N − 1 poteza: 7 za tri, 63 za šest.';

  @override
  String get g46Tip2 =>
      'Za pomak N diskova najprije moraš skloniti N−1, i to je cijela zagonetka u jednoj rečenici.';

  @override
  String get g46Tip3 =>
      'Poništavanje je besplatno — potez se i skida s brojača.';

  @override
  String g46SolvedPerfect(Object count) {
    return 'Riješeno, poteza: $count — najmanje moguće.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return 'Riješeno, poteza: $moves, viška: $wasted.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'Probaj disk $disc: $from → $to.';
  }

  @override
  String get g46TapPeg => 'Dodirni štap da ga spustiš.';

  @override
  String g46MovesLeft(Object count) {
    return 'Odavde najmanje poteza: $count.';
  }

  @override
  String get g46BestPossible => 'Najbolje';

  @override
  String g46PerfectBanner(Object count) {
    return 'Savršeno — poteza: $count';
  }

  @override
  String g46FewestFor(Object count) {
    return 'Najmanje moguće za $count diskova';
  }

  @override
  String g46FewestIs(Object count) {
    return '$count je najmanje moguće';
  }

  @override
  String get g46Discs => 'Diskovi';

  @override
  String g46Peg(Object name) {
    return 'Štap $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'diskovi $list';
  }

  @override
  String get g46HintTarget => 'cilj iz pomoći';

  @override
  String get g47Objective =>
      'Prijeđi od gornjeg lijevog kuta do zvijezde dolje desno.';

  @override
  String get g47Rule1 =>
      'Povuci prstom po labirintu ili koristi strelice za pomak od jednog polja.';

  @override
  String get g47Rule2 =>
      'Zidovi priječe kretanje — možeš proći samo kroz otvor.';

  @override
  String get g47Rule3 =>
      'Svaki labirint ima točno jedan put između bilo koja dva polja.';

  @override
  String get g47Rule4 =>
      'Broje se i koraci unatrag, pa te krivi smjer košta dvostruko.';

  @override
  String get g47Tip1 =>
      'Pomoć pokazuje sljedeći korak najkraćeg puta od mjesta gdje jesi, a ne od početka.';

  @override
  String get g47Tip2 =>
      'Pokušaj u kojem si tražio pomoć ne bilježi se kao rekord.';

  @override
  String get g47Tip3 =>
      'Ako stalno pratiš zid s jedne strane, uvijek ćeš izaći iz savršenog labirinta, ali rijetko najkraćim putem.';

  @override
  String g47SolvedPerfect(Object count) {
    return 'Riješeno, koraka: $count — najmanje moguće.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return 'Riješeno, koraka: $steps — moglo je $optimal.';
  }

  @override
  String get g47RouteShown => 'Put je prikazan.';

  @override
  String get g47KeepGoing => 'Samo dalje.';

  @override
  String g47TryMoving(Object direction) {
    return 'Probaj krenuti $direction.';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'Odavde najmanje koraka: $count.';
  }

  @override
  String get g47BackToStart => 'Natrag na start';

  @override
  String get g47Steps => 'Koraci';

  @override
  String get g47Shortest => 'Najkraći';

  @override
  String g47PerfectBanner(Object count) {
    return 'Savršen put — koraka: $count';
  }

  @override
  String g47SolvedBanner(Object count) {
    return 'Riješeno, koraka: $count';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'Najkraći put imao je koraka: $count';
  }

  @override
  String get g47NewMaze => 'Novi labirint';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'Labirint $size puta $size. Nalaziš se u redu $row, stupcu $col. Koraka do cilja: $steps.';
  }

  @override
  String get g47Solve => 'Riješi';

  @override
  String g47Move(Object direction) {
    return 'Pomakni $direction';
  }

  @override
  String get g47Blocked => 'zatvoreno';

  @override
  String get g48Objective =>
      'Gledaj kako dva algoritma pretraživanja nalaze najkraći put kroz istu mrežu i koliko se razlikuju.';

  @override
  String get g48Rule1 =>
      'Povlači po mreži da crtaš zidove ili dodirni zid da ga ukloniš.';

  @override
  String get g48Rule2 => 'Zeleni kut je start, a crveni cilj.';

  @override
  String get g48Rule3 =>
      'Pretraživanje u širinu širi se jednako u svim smjerovima.';

  @override
  String get g48Rule4 =>
      'A* se vodi preostalom udaljenošću, pa cilja prema odredištu.';

  @override
  String get g48Rule5 =>
      'Oba uvijek daju najkraći put — razlika je koliko posla pritom obave.';

  @override
  String get g48Tip1 =>
      'Pokreni oba na istoj mreži: A* obično pregleda tek nešto više od pola polja.';

  @override
  String get g48Tip2 =>
      'Pregradi hodnik zidom i A* gubi prednost — procjena pomaže samo kad je izravan smjer otprilike točan.';

  @override
  String get g48Tip3 =>
      'Nasumične mreže uvijek ostave otvoren put, pa pretraga ne uspije samo ako ga sam zatvoriš.';

  @override
  String get g48Searching => 'Pretražujem…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'Nacrtaj zidove pa pokreni $algorithm.';
  }

  @override
  String get g48NoRouteRemove =>
      'Nema puta — ukloni zid ili stvori novu mrežu.';

  @override
  String get g48NoRoute => 'Do cilja nema puta.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm je pregledao polja manje: $count (u odnosu na $other).';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm je pregledao polja više: $count (u odnosu na $other).';
  }

  @override
  String get g48Same => 'Oba su pregledala jednak broj polja.';

  @override
  String g48Found(Object steps, Object cells) {
    return 'Put pronađen, koraka: $steps, pregledanih polja: $cells.';
  }

  @override
  String get g48LookedAt => 'Pregledano';

  @override
  String get g48Route => 'Put';

  @override
  String get g48BestAStar => 'Rekord A*';

  @override
  String g48Run(Object algorithm) {
    return 'Pokreni $algorithm';
  }

  @override
  String get g48Random => 'Nasumce';

  @override
  String get g48Clear => 'Obriši';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm: pregledanih polja $cells, koraka u putu $steps';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: polja $cells · koraka $steps';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'Mreža, zidova: $walls. Pretraženih polja: $cells.';
  }

  @override
  String get g48NoRouteShown => 'Put nije prikazan.';

  @override
  String g48RouteOf(Object steps) {
    return 'Put, koraka: $steps.';
  }

  @override
  String get g48BfsDesc => 'Istražuje jednako u svim smjerovima.';

  @override
  String get g48AStarDesc => 'Cilja odredište pomoću Manhattan udaljenosti.';

  @override
  String get g49Objective =>
      'Spoji otoke mostovima tako da svaki ima točno svoj broj i da svi čine jednu skupinu.';

  @override
  String get g49Rule1 =>
      'Dodirni jedan otok, pa drugi, da izgradiš most među njima.';

  @override
  String get g49Rule2 =>
      'Dodirni isti par ponovno za dvostruki most, i još jednom za brisanje.';

  @override
  String get g49Rule3 =>
      'Mostovi idu ravno vodoravno ili okomito — nikad dijagonalno.';

  @override
  String get g49Rule4 =>
      'Mostovi se ne smiju križati ni prelaziti preko otoka.';

  @override
  String get g49Rule5 => 'Otok je gotov kad mu broj mostova odgovara broju.';

  @override
  String get g49Tip1 =>
      'Otok s 8 mora imati dva mosta u sva četiri smjera pa ih je uvijek sigurno nacrtati prve.';

  @override
  String get g49Tip2 =>
      '1 se nikad ne može spojiti s 1 — taj bi par ostao odsječen od ostalih.';

  @override
  String get g49Tip3 =>
      'Nije dovoljno ispuniti sve brojeve: svi otoci moraju biti povezani u jednu skupinu.';

  @override
  String get g49Building => 'Izrađujem zagonetku…';

  @override
  String get g49Connected => 'Svi su otoci povezani.';

  @override
  String g49NeedsMore(Object count) {
    return 'Dodirni drugi otok — ovom treba još $count.';
  }

  @override
  String get g49IslandDone =>
      'Ovaj je otok gotov. Dodirni drugi da spajaš drugdje.';

  @override
  String get g49NotConnected =>
      'Svi su brojevi ispunjeni, ali otoci nisu svi povezani.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count otoka treba mostove.',
      few: 'Još $count otoka trebaju mostove.',
      one: 'Još $count otok treba mostove.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'Ukloni mostove';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'Otok u redu $row, stupcu $col, treba $needed, ima $built';
  }

  @override
  String get g49Done => 'gotov';

  @override
  String get g50Objective =>
      'Ispuni svako prazno polje s 0 ili 1 bez kršenja pravila.';

  @override
  String get g50Rule1 => 'Dodirom polja mijenjaj: prazno, 0, 1, opet prazno.';

  @override
  String get g50Rule2 =>
      'Tri iste znamenke ne smiju biti jedna do druge, ni vodoravno ni okomito.';

  @override
  String get g50Rule3 => 'U svakom redu i stupcu ima jednako 0 i 1.';

  @override
  String get g50Rule4 =>
      'Nijedna dva reda i nijedna dva stupca ne smiju biti ista.';

  @override
  String get g50Rule5 => 'Zadane su znamenke osjenčane i ne mogu se mijenjati.';

  @override
  String get g50Tip1 =>
      'Par poput 0 0 nameće 1 s obje strane — to prvo potraži.';

  @override
  String get g50Tip2 =>
      'U prazninu između dvije iste znamenke, 1 _ 1, mora doći druga znamenka.';

  @override
  String get g50Tip3 =>
      'Kad red već ima sve jedinice, sva preostala polja su 0.';

  @override
  String get g50AllRules => 'Sva su pravila ispunjena.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count polja krši pravilo.',
      few: '$count polja krše pravilo.',
      one: '$count polje krši pravilo.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'Mreža je puna, ali nešto nije u redu.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count polja za ispuniti.',
      few: 'Još $count polja za ispuniti.',
      one: 'Još $count polje za ispuniti.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'Sakrij greške';

  @override
  String get commonShowMistakes => 'Pokaži greške';

  @override
  String get commonClearEntries => 'Obriši moje unose';

  @override
  String get commonRevealCell => 'Otkrij polje';

  @override
  String get commonBreaksRule => 'krši pravilo';

  @override
  String get g51Objective =>
      'Otkrij koja kuća ima koju vrijednost iz svake kategorije — pa odgovori na pitanje.';

  @override
  String get g51Rule1 => 'Kuće stoje u nizu, numerirane od 1 slijeva.';

  @override
  String get g51Rule2 =>
      'Klasična je slavna zagonetka s pet kuća. Lako, Srednje i Teško svaki put daju novu zagonetku s 3, 4 ili 5 kuća.';

  @override
  String get g51Rule3 =>
      'Svaka se vrijednost pojavljuje u točno jednoj kući, pa se ne ponavlja u istom redu tablice.';

  @override
  String get g51Rule4 => 'Dodirom polja listaj vrijednosti te kategorije.';

  @override
  String get g51Rule5 => 'Tragovi su dovoljni za točno jedan raspored.';

  @override
  String get g51Tip1 =>
      '„Norvežanin živi u prvoj kući” i „u srednjoj kući pije se mlijeko” izravno određuju polja — počni ondje.';

  @override
  String get g51Tip2 =>
      '„Pokraj” znači s bilo koje strane; „neposredno lijevo od” ne.';

  @override
  String get g51Tip3 =>
      'Popis tragova uvijek je na dodir, a označeni su oni kojima tvoja tablica trenutačno proturječi.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Proturječi $count tragova.',
      few: 'Proturječe $count traga.',
      one: 'Proturječi $count trag.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => 'Neka je vrijednost dvaput u istom redu.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count polja za otkriti.',
      few: 'Još $count polja za otkriti.',
      one: 'Još $count polje za otkriti.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'Zagonetka';

  @override
  String get g51ClassicOption => 'Klasična (5 kuća)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level (broj kuća: $houses, svaki put nova)';
  }

  @override
  String get g51ClearGrid => 'Isprazni tablicu';

  @override
  String get g51StopChecking => 'Prekini provjeru';

  @override
  String get g51CheckWork => 'Provjeri rješenje';

  @override
  String get g51StartOver => 'Ispočetka';

  @override
  String get g51NewRiddle => 'Nova zagonetka';

  @override
  String get g51ClassicLine => 'Klasična zagonetka · 5 kuća';

  @override
  String g51SizeLine(Object level, Object houses) {
    return '$level zagonetka · broj kuća: $houses';
  }

  @override
  String get g51Grid => 'Tablica';

  @override
  String get g51Clues => 'Tragovi';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'Trag $number. $clue';
  }

  @override
  String get g51Contradicts => 'Tvoja tablica tome proturječi.';

  @override
  String g51House(Object number) {
    return 'Kuća $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, kuća $house';
  }

  @override
  String get g51UsedTwice => 'dvaput';

  @override
  String get g51Wrong => 'krivo';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return '$who živi u kući $house.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$a je $b.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return 'Susjedi, slijeva nadesno: $a, $b.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return 'Susjedi su: $a i $b.';
  }

  @override
  String g51Question(Object who) {
    return 'Tko je $who?';
  }

  @override
  String get g51ClassicQuestion => 'Tko ima ribu?';

  @override
  String get g51Classic1 => 'Britanac živi u crvenoj kući.';

  @override
  String get g51Classic2 => 'Šveđanin ima pse.';

  @override
  String get g51Classic3 => 'Danac pije čaj.';

  @override
  String get g51Classic4 => 'Zelena je kuća neposredno lijevo od bijele.';

  @override
  String get g51Classic5 => 'Vlasnik zelene kuće pije kavu.';

  @override
  String get g51Classic6 => 'Tko puši Marlboro, drži ptice.';

  @override
  String get g51Classic7 => 'Vlasnik žute kuće puši Dunhill.';

  @override
  String get g51Classic8 => 'Čovjek u srednjoj kući pije mlijeko.';

  @override
  String get g51Classic9 => 'Norvežanin živi u prvoj kući.';

  @override
  String get g51Classic10 => 'Tko puši Blend, živi pokraj vlasnika mačke.';

  @override
  String get g51Classic11 => 'Vlasnik konja živi pokraj pušača Dunhilla.';

  @override
  String get g51Classic12 => 'Pušač BlueMastera pije pivo.';

  @override
  String get g51Classic13 => 'Nijemac puši Prince.';

  @override
  String get g51Classic14 => 'Norvežanin živi pokraj plave kuće.';

  @override
  String get g51Classic15 => 'Pušač Blenda ima susjeda koji pije vodu.';

  @override
  String get g51CatNationality => 'Narodnost';

  @override
  String get g51CatColour => 'Boja';

  @override
  String get g51CatPet => 'Ljubimac';

  @override
  String get g51CatDrink => 'Piće';

  @override
  String get g51CatHobby => 'Hobi';

  @override
  String get g51CatSmoke => 'Cigarete';

  @override
  String get g51VBrit => 'Britanac';

  @override
  String get g51VSwede => 'Šveđanin';

  @override
  String get g51VDane => 'Danac';

  @override
  String get g51VNorwegian => 'Norvežanin';

  @override
  String get g51VGerman => 'Nijemac';

  @override
  String get g51VItalian => 'Talijan';

  @override
  String get g51VRed => 'Crvena';

  @override
  String get g51VGreen => 'Zelena';

  @override
  String get g51VWhite => 'Bijela';

  @override
  String get g51VYellow => 'Žuta';

  @override
  String get g51VBlue => 'Plava';

  @override
  String get g51VOrange => 'Narančasta';

  @override
  String get g51VDog => 'Pas';

  @override
  String get g51VCat => 'Mačka';

  @override
  String get g51VBird => 'Ptica';

  @override
  String get g51VHorse => 'Konj';

  @override
  String get g51VFish => 'Riba';

  @override
  String get g51VRabbit => 'Zec';

  @override
  String get g51VTea => 'Čaj';

  @override
  String get g51VCoffee => 'Kava';

  @override
  String get g51VMilk => 'Mlijeko';

  @override
  String get g51VJuice => 'Sok';

  @override
  String get g51VWater => 'Voda';

  @override
  String get g51VCocoa => 'Kakao';

  @override
  String get g51VBeer => 'Pivo';

  @override
  String get g51VChess => 'Šah';

  @override
  String get g51VPainting => 'Slikanje';

  @override
  String get g51VGardening => 'Vrtlarenje';

  @override
  String get g51VCycling => 'Bicikl';

  @override
  String get g51VMusic => 'Glazba';

  @override
  String get g51VReading => 'Čitanje';

  @override
  String get g51PBrit => 'Britanac';

  @override
  String get g51PSwede => 'Šveđanin';

  @override
  String get g51PDane => 'Danac';

  @override
  String get g51PNorwegian => 'Norvežanin';

  @override
  String get g51PGerman => 'Nijemac';

  @override
  String get g51PItalian => 'Talijan';

  @override
  String get g51PRed => 'osoba u crvenoj kući';

  @override
  String get g51PGreen => 'osoba u zelenoj kući';

  @override
  String get g51PWhite => 'osoba u bijeloj kući';

  @override
  String get g51PYellow => 'osoba u žutoj kući';

  @override
  String get g51PBlue => 'osoba u plavoj kući';

  @override
  String get g51POrange => 'osoba u narančastoj kući';

  @override
  String get g51PDog => 'vlasnik psa';

  @override
  String get g51PCat => 'vlasnik mačke';

  @override
  String get g51PBird => 'vlasnik ptice';

  @override
  String get g51PHorse => 'vlasnik konja';

  @override
  String get g51PFish => 'vlasnik ribe';

  @override
  String get g51PRabbit => 'vlasnik zeca';

  @override
  String get g51PTea => 'ljubitelj čaja';

  @override
  String get g51PCoffee => 'ljubitelj kave';

  @override
  String get g51PMilk => 'ljubitelj mlijeka';

  @override
  String get g51PJuice => 'ljubitelj soka';

  @override
  String get g51PWater => 'ljubitelj vode';

  @override
  String get g51PCocoa => 'ljubitelj kakaa';

  @override
  String get g51PChess => 'šahist';

  @override
  String get g51PPainting => 'slikar';

  @override
  String get g51PGardening => 'vrtlar';

  @override
  String get g51PCycling => 'biciklist';

  @override
  String get g51PMusic => 'glazbenik';

  @override
  String get g51PReading => 'čitatelj';

  @override
  String get commonClearCell => 'Isprazni polje';

  @override
  String get commonPickCellFirst => 'najprije odaberi polje';

  @override
  String get commonRepeated => 'duplo';

  @override
  String commonNumberButton(Object number) {
    return 'Broj $number';
  }

  @override
  String commonNumberCell(Object number) {
    return 'broj $number';
  }

  @override
  String get g52Objective =>
      'Stavi dvije zvijezde u svaki red, svaki stupac i svako obrubljeno područje.';

  @override
  String get g52Rule1 =>
      'Dodirni polje jednom za zvijezdu, ponovno za isključenje, treći put za brisanje.';

  @override
  String get g52Rule2 =>
      'Nijedne dvije zvijezde ne smiju se dodirivati — ni dijagonalno.';

  @override
  String get g52Rule3 =>
      'Svaki red, stupac i područje primaju točno dvije zvijezde.';

  @override
  String get g52Rule4 => 'Točke su samo tvoje bilješke; ne utječu na pravila.';

  @override
  String get g52Tip1 =>
      'Područje stisnuto u dva reda mora zauzeti oba, pa su sva druga polja u tim redovima isključena.';

  @override
  String get g52Tip2 =>
      'Kad red dobije dvije zvijezde, isključi ostatak — to obično riješi susjedno područje.';

  @override
  String get g52Tip3 =>
      'Zvijezda isključuje svih osam polja oko sebe, što je najjači pojedinačni zaključak na ploči.';

  @override
  String get g52AllStars =>
      'Svaki red, stupac i područje imaju dvije zvijezde.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zvijezda krši pravilo.',
      few: '$count zvijezde krše pravilo.',
      one: '$count zvijezda krši pravilo.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong =>
      'Sve su zvijezde stavljene, ali nešto nije u redu.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count zvijezda za staviti.',
      few: 'Još $count zvijezde za staviti.',
      one: 'Još $count zvijezda za staviti.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'Obriši moje oznake';

  @override
  String get g52Stars => 'Zvijezde';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, $count zvijezda',
      few: '$size×$size, $count zvijezde',
      one: '$size×$size, $count zvijezda',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'Otkrij zvijezdu';

  @override
  String g52Region(Object region) {
    return 'područje $region';
  }

  @override
  String get g52Star => 'zvijezda';

  @override
  String get g52RuledOut => 'isključeno';

  @override
  String get g53Objective =>
      'Napuni termometre tako da broj uz svaki red i stupac odgovara broju polja sa živom.';

  @override
  String get g53Rule1 =>
      'Živa se diže od okruglog spremnika i ne ostavlja praznine.';

  @override
  String get g53Rule2 =>
      'Dodirni polje da napuniš do njega; dodirni ponovno da ispustiš ispod njega.';

  @override
  String get g53Rule3 =>
      'Termometar može ostati prazan, biti pun do vrha ili bilo gdje između.';

  @override
  String get g53Rule4 =>
      'Svako polje na ploči pripada točno jednom termometru.';

  @override
  String get g53Tip1 =>
      'Red čiji je broj jednak širini mora biti posve pun, što određuje dno svakog termometra koji ga siječe.';

  @override
  String get g53Tip2 =>
      'Broj nula prazni svaki spremnik u toj liniji — a ako se spremnik ne može napuniti, ne može ni ništa iznad njega.';

  @override
  String get g53Tip3 =>
      'Kreni od spremnika: živa mora doći do polja prije nego što se ispuni ono iza.';

  @override
  String get g53AllMatch => 'Svi redovi i stupci se slažu.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linija ima previše žive.',
      few: '$count linije imaju previše žive.',
      one: '$count linija ima previše žive.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linija se još ne slaže.',
      few: '$count linije se još ne slažu.',
      one: '$count linija se još ne slaže.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'Isprazni sve termometre';

  @override
  String get g53LinesLeft => 'Preostale linije';

  @override
  String get g53FillOne => 'Napuni jedan termometar';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'Stupac $column: treba $needed, ima $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'Red $row: treba $needed, ima $has';
  }

  @override
  String g53Thermometer(Object number) {
    return 'termometar $number';
  }

  @override
  String get g53Bulb => 'spremnik';

  @override
  String get g53Tip => 'vrh';

  @override
  String get g53Middle => 'sredina';

  @override
  String get g53Filled => 'puno';

  @override
  String get g54Rule2 =>
      'Tri iste znamenke ne smiju biti zajedno, ni vodoravno ni okomito.';

  @override
  String get g54Rule5 => 'Osjenčane su znamenke zadane i ne mogu se mijenjati.';

  @override
  String get g54Tip1 =>
      'Par poput 1 1 nameće 0 s obje strane — to prvo potraži.';

  @override
  String get g54Tip2 =>
      'U prazninu između istih znamenaka, 0 _ 0, mora doći druga znamenka.';

  @override
  String get g54Tip3 =>
      'Svi dobivaju istu dnevnu zagonetku, pa riješena ostaje riješena do sutra.';

  @override
  String get g54DailyDone =>
      'Današnja je zagonetka riješena. Sutra stiže nova.';

  @override
  String get g54Today => 'Danas';

  @override
  String get g54Daily => 'Dnevna';

  @override
  String get g54Practice => 'Vježba';

  @override
  String g54DailyNumber(Object day) {
    return 'Dnevna br. $day';
  }

  @override
  String get g55Objective =>
      'Ispuni mrežu visinama zgrada tako da svaki rubni broj odgovara broju zgrada vidljivih s te strane.';

  @override
  String get g55Rule1 =>
      'Svaki red i stupac koriste svaku visinu od 1 do veličine mreže jednom.';

  @override
  String get g55Rule2 => 'Zgrada se vidi osim ako je ispred nje neka viša.';

  @override
  String get g55Rule3 =>
      'Dodirni polje, a zatim visinu. Ponovni dodir iste visine briše je.';

  @override
  String get g55Rule4 =>
      'Brojevi izvan mreže broje zgrade vidljive gledajući prema unutra.';

  @override
  String get g55Tip1 => 'Trag 1 znači da je najviša zgrada odmah na tom rubu.';

  @override
  String get g55Tip2 =>
      'Trag jednak veličini mreže znači da niz stalno raste: 1, 2, 3 i tako dalje.';

  @override
  String get g55Tip3 =>
      'Na mreži 4×4 trag 2 isključuje najvišu zgradu iz dva polja najbliža tom rubu.';

  @override
  String get g55AllClues => 'Svi se tragovi slažu.';

  @override
  String get g55HeightRepeated => 'Neka se visina ponavlja u redu ili stupcu.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linija ne odgovara tragu.',
      few: '$count linije ne odgovaraju tragu.',
      one: '$count linija ne odgovara tragu.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'Odaberi visinu za to polje.';

  @override
  String g55HeightButton(Object height) {
    return 'Visina $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'visina $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'Gornji trag $number: vidljivo treba $clue, sada $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'Donji trag $number: vidljivo treba $clue, sada $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'Lijevi trag $number: vidljivo treba $clue, sada $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'Desni trag $number: vidljivo treba $clue, sada $visible';
  }

  @override
  String get g55NoMatch => 'ne slaže se';

  @override
  String get g56Objective =>
      'Ispuni mrežu tako da svaki red i stupac koriste svaku vrijednost jednom i da vrijedi svaki znak nejednakosti.';

  @override
  String get g56Rule1 =>
      'Red ili stupac mreže N×N koristi svaku vrijednost od 1 do N jednom.';

  @override
  String get g56Rule2 =>
      'Znakovi među poljima pokazuju prema manjoj vrijednosti.';

  @override
  String get g56Rule3 =>
      'Dodirni polje, a zatim vrijednost. Ponovni dodir iste vrijednosti briše je.';

  @override
  String get g56Rule4 =>
      'Zadana su samo neka polja — znakovi nose većinu zagonetke.';

  @override
  String get g56Tip1 =>
      'Lanac znakova u istom smjeru određuje cijeli niz: na 5×5, a < b < c < d < e može biti samo 1 2 3 4 5.';

  @override
  String get g56Tip2 =>
      'Polje na većoj strani znaka nikad nije 1, a ono na manjoj nikad N.';

  @override
  String get g56Tip3 =>
      'Svaki je znak potreban — ako neki možeš zanemariti, negdje si pogriješio.';

  @override
  String get g56AllSigns => 'Svaki znak vrijedi.';

  @override
  String get g56ValueRepeated =>
      'Neka se vrijednost ponavlja u redu ili stupcu.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Proturječi $count znakova.',
      few: 'Proturječe $count znaka.',
      one: 'Proturječi $count znak.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'Odaberi vrijednost za to polje.';

  @override
  String g56ValueButton(Object value) {
    return 'Vrijednost $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'vrijednost $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'Znak između reda $row1, stupca $col1 i reda $row2, stupca $col2: prvi je manji';
  }

  @override
  String get g56Contradicted => 'prekršen';

  @override
  String get g57Objective =>
      'Ispuni mrežu brojevima od 1 naviše tako da svaki broj dodiruje sljedeći.';

  @override
  String get g57Rule1 =>
      'Dodir uključuje dijagonale, pa broj ima do osam susjeda.';

  @override
  String get g57Rule2 =>
      'Svako se polje koristi točno jednom i svaki se broj pojavljuje jednom.';

  @override
  String get g57Rule3 =>
      'Dodirni polje, a zatim broj. Ponovni dodir istog broja briše ga.';

  @override
  String get g57Rule4 => 'Prvi i zadnji broj uvijek su zadani.';

  @override
  String get g57Tip1 =>
      'Radi od zadanog broja prema van — njegovi susjedi jedina su mjesta za sljedeći broj.';

  @override
  String get g57Tip2 =>
      'Kad su dva zadana broja blizu, prebroji polja među njima: razmak se mora točno premostiti.';

  @override
  String get g57Tip3 =>
      'Kutno polje ima samo tri susjeda, pa lanac obično mora proći ravno kroz njega.';

  @override
  String get g57ChainDone => 'Lanac je povezan do kraja.';

  @override
  String get g57NumberTwice => 'Neki je broj upotrijebljen više puta.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count brojeva ne dodiruje sljedeći.',
      few: '$count broja ne dodiruju sljedeći.',
      one: '$count broj ne dodiruje sljedeći.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'Odaberi broj za to polje.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count polja — sljedeći je $next.',
      few: 'Još $count polja — sljedeći je $next.',
      one: 'Još $count polje — sljedeći je $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'već postavljen';

  @override
  String get g57NextNeeded => 'sljedeći potreban';

  @override
  String get g57NotTouchingNext => 'ne dodiruje sljedeći';

  @override
  String get g58Objective =>
      'Ispuni mrežu brojevima od 1 naviše tako da svaki broj bude uz sljedeći.';

  @override
  String get g58Rule1 =>
      'Uz znači samo vodoravno ili okomito — dijagonale se ne broje.';

  @override
  String get g58Tip1 =>
      'Uz samo četiri smjera kutno polje ima dva susjeda — lanac ondje mora skrenuti.';

  @override
  String get g58Tip2 =>
      'Dva zadana broja koja se razlikuju za dva imaju točno jedno polje među sobom i ono mora dodirivati oba.';

  @override
  String get g58Tip3 =>
      'Ovo je Hidato bez dijagonala, pa je svaki korak mnogo određeniji.';

  @override
  String get g59Objective =>
      'Ispuni mrežu tako da svaki red i stupac sadrže svaku znamenku jednom, a svaki kavez pogodi svoj cilj.';

  @override
  String get g59Rule1 => 'Dodirni polje, a zatim znamenku da je upišeš.';

  @override
  String get g59Rule2 =>
      'Kavez je skupina obrubljena debelom crtom; na oznaci je najprije radnja, npr. +12 ili ×24.';

  @override
  String get g59Rule3 => 'Oduzimanje i dijeljenje vrijede u oba smjera.';

  @override
  String get g59Rule4 =>
      'Kavez sa samim brojem jednostavno sadrži tu znamenku.';

  @override
  String get g59Tip1 =>
      'Kavez od dva polja s velikim umnoškom obično ima samo jedan par koji odgovara.';

  @override
  String get g59Tip2 =>
      'Počni ondje gdje se kavez križa s gotovo punim redom — kavez sužava znamenku, a red isključuje ostale.';

  @override
  String get g59Tip3 =>
      'Calcudoku je ista zagonetka kao Računski kavezi, samo je radnja napisana prva.';

  @override
  String get g60Objective =>
      'Ispuni svako područje brojevima od 1 do njegove veličine tako da dva polja koja se dodiruju nemaju isti broj.';

  @override
  String get g60Rule1 =>
      'Područje od tri polja sadrži 1, 2 i 3 — svaki točno jednom.';

  @override
  String get g60Rule2 =>
      'Dodir uključuje dijagonale, pa broj ima do osam susjeda u kojima se ne smije ponoviti.';

  @override
  String get g60Rule4 => 'Zadani su brojevi podebljani i ne mogu se mijenjati.';

  @override
  String get g60Tip1 =>
      'Počni s najmanjim područjima. Područje od dva polja ima samo dva rasporeda.';

  @override
  String get g60Tip2 =>
      '1 isključuje 1 u svih osam polja oko sebe, što često odmah riješi susjedno područje.';

  @override
  String get g60Tip3 =>
      'Kad veliko područje obavija malo, malo se obično riješi prvo.';

  @override
  String get g60AllRegions => 'Sva su područja ispravno ispunjena.';

  @override
  String get g60RepeatedInRegion => 'Neki se broj ponavlja unutar područja.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parova polja koja se dodiruju ima isti broj.',
      few: '$count para polja koja se dodiruju imaju isti broj.',
      one: '$count par polja koja se dodiruju ima isti broj.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'To područje sadrži od 1 do $highest — odaberi jedan.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count polja.',
      few: 'Još $count polja.',
      one: 'Još $count polje.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'prevelik za ovo područje';

  @override
  String g60Region(Object region, Object size) {
    return 'područje $region, broj polja: $size';
  }

  @override
  String get g61Objective =>
      'Podijeli cijelu mrežu na područja, po jedno oko svake točke, tako da svako izgleda isto nakon pola okreta oko svoje točke.';

  @override
  String get g61Rule1 =>
      'Svako polje pripada točno jednom području, a svako područje ima točno jednu točku.';

  @override
  String get g61Rule2 =>
      'Područje mora ostati nepromijenjeno nakon okreta od 180° oko svoje točke.';

  @override
  String get g61Rule3 =>
      'Područje mora biti povezano — polja koja se dodiruju samo kutom nisu spojena.';

  @override
  String get g61Rule4 =>
      'Dodirni polje da ga daš najbližoj galaksiji koja ga može primiti. Ponovnim dodirom mijenjaš ostale, a dugim pritiskom brišeš.';

  @override
  String get g61Tip1 =>
      'Svaki dodir zauzima polje i njegov zrcalni par odjednom, pa uvijek postavljaš simetričan par.';

  @override
  String get g61Tip2 =>
      'Kreni od kutova i rubova. Polje uz rub može pripadati samo točki blizu tog ruba, pa je često samo jedan izbor.';

  @override
  String get g61Tip3 =>
      'Točka usred polja može sama imati to polje; točka na bridu ili kutu uvijek ima barem dva ili četiri.';

  @override
  String get g61AllWhole => 'Sve su galaksije cijele i simetrične.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count galaksija nije povezano.',
      few: '$count galaksije nisu povezane.',
      one: '$count galaksija nije povezana.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count polja nema zrcalni par u svojoj galaksiji.',
      few: '$count polja nemaju zrcalni par u svojoj galaksiji.',
      one: '$count polje nema zrcalni par u svojoj galaksiji.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => 'Sva su polja zauzeta — provjeri oblike.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count polja. Puniš galaksiju $galaxy.',
      few: 'Još $count polja. Puniš galaksiju $galaxy.',
      one: 'Još $count polje. Puniš galaksiju $galaxy.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'Obriši moja polja';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count galaksija',
      few: '$size×$size · $count galaksije',
      one: '$size×$size · $count galaksija',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return 'Galaksija $number';
  }

  @override
  String g61GalaxyCell(Object number) {
    return 'galaksija $number';
  }

  @override
  String get g61Unclaimed => 'slobodno';

  @override
  String get g61Dot => 'točka';

  @override
  String g61OutOfReach(Object number) {
    return 'izvan dosega galaksije $number';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mogućnosti',
      few: '$count mogućnosti',
      one: '$count mogućnost',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'Oboji svako polje svijetlo ili tamno tako da svaka boja čini jedno povezano područje i nijedan kvadrat 2×2 nije sav iste boje.';

  @override
  String get g62Rule1 =>
      'Povezano znači spojeno stranicama — dodir kutom se ne računa.';

  @override
  String get g62Rule2 =>
      'Svako polje na kraju ima jednu od dvije boje; nijedno ne ostaje prazno.';

  @override
  String get g62Rule3 =>
      'Dodirom polja mijenjaj: prazno, svijetlo, tamno, prazno.';

  @override
  String get g62Rule4 => 'Zadana su polja označena i ne mogu se mijenjati.';

  @override
  String get g62Tip1 =>
      'Potraži polje gdje bi jedna boja stvorila blok 2×2. Tada je druga boja nužna.';

  @override
  String get g62Tip2 =>
      'Boja se ne smije odsjeći. Ako bi bojenje polja podijelilo područje nadvoje, mora biti druga boja.';

  @override
  String get g62Tip3 =>
      'Kutovi su dobar početak: kut i dva susjeda često se međusobno određuju.';

  @override
  String get g62AllWhole => 'Oba su područja cijela, bez bloka 2×2.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kvadrata 2×2 sve je iste boje.',
      few: '$count kvadrata 2×2 sva su iste boje.',
      one: '$count kvadrat 2×2 sav je iste boje.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'Svijetlo područje ima više dijelova.';

  @override
  String get g62DarkSplit => 'Tamno područje ima više dijelova.';

  @override
  String get g62BothSplit => 'Oba područja imaju više dijelova.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count polja za obojiti.',
      few: 'Još $count polja za obojiti.',
      one: 'Još $count polje za obojiti.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'Obriši moje boje';

  @override
  String get g62Light => 'svijetlo';

  @override
  String get g62Dark => 'tamno';

  @override
  String get g62InBlock => 'u kvadratu 2×2 jedne boje';

  @override
  String get g63Objective =>
      'Cijeli komplet domina položen je licem gore, ali nedostaju crte među njima. Spari susjedna polja i pronađi svaku pločicu.';

  @override
  String get g63Rule1 =>
      'Svaka domino pločica pokriva dva polja sa zajedničkom stranicom.';

  @override
  String get g63Rule2 =>
      'Svaka pločica iz kompleta pojavljuje se točno jednom, pa dva para ne smiju biti ista.';

  @override
  String get g63Rule3 => 'Svako polje pripada točno jednoj pločici.';

  @override
  String get g63Rule4 =>
      'Dodirni polje pa susjedno da ih spariš; sparenom polju dodirni dvaput da ga razdvojiš.';

  @override
  String get g63Tip1 =>
      'Počni s parom brojeva koji se u cijeloj mreži pojavljuje samo jednom — ta pločica ima samo jedno moguće mjesto.';

  @override
  String get g63Tip2 =>
      'Popis dolje pokazuje koje pločice još nedostaju. Broj koji se javlja na malo mjesta vrijedi pogledati.';

  @override
  String get g63Tip3 =>
      'Kutno polje ima samo dva susjeda pa se često riješi rano.';

  @override
  String get g63AllFound => 'Sve su pločice pronađene.';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'Više puta upotrijebljeno: $dominoes.';
  }

  @override
  String get g63TapNeighbour => 'Sada dodirni susjedno polje.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count pločica za pronaći.',
      few: 'Još $count pločice za pronaći.',
      one: 'Još $count pločica za pronaći.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'Obriši moje parove';

  @override
  String g63Set(Object range) {
    return 'Komplet $range';
  }

  @override
  String get g63RevealDomino => 'Otkrij pločicu';

  @override
  String g63Domino(Object low, Object high) {
    return 'Pločica $low $high';
  }

  @override
  String get g63ToFind => 'za pronaći';

  @override
  String get g63Found => 'nađeno';

  @override
  String get g63Paired => 'spareno';

  @override
  String get g63Unpaired => 'nespareno';

  @override
  String get g63Duplicate => 'dvostruka pločica';

  @override
  String get g64Objective =>
      'Nacrtaj jednu zatvorenu petlju kroz krugove. Petlja ide među susjednim poljima, ne siječe se i ne mora proći svako polje.';

  @override
  String get g64Rule1 =>
      'Bijeli krug: petlja prolazi ravno i mora skrenuti u barem jednom od polja s obje strane.';

  @override
  String get g64Rule2 =>
      'Crni krug: petlja u krugu skreće i mora ići ravno kroz oba susjedna polja.';

  @override
  String get g64Rule3 =>
      'Dodirni između dva susjedna polja da nacrtaš ili obrišeš dio.';

  @override
  String get g64Rule4 => 'Svaki krug mora biti na petlji.';

  @override
  String get g64Tip1 =>
      'Crni krug na rubu mreže može skrenuti samo na jedan način, pa počni ondje.';

  @override
  String get g64Tip2 =>
      'Dva bijela kruga jedan do drugog moraju oba ići ravno, pa petlja prolazi ravno kroz oba i mora skrenuti odmah iza njih.';

  @override
  String get g64Tip3 =>
      'Crni krug treba dva polja ravnog puta sa svake strane, pa nikad ne može biti uz rub u smjeru u kojem ide.';

  @override
  String get g64AllDone => 'Jedna petlja i svi krugovi zadovoljeni.';

  @override
  String get g64TapBetween => 'Dodirni između dva polja da nacrtaš dio.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count polja ima više od dva dijela.',
      few: '$count polja imaju više od dva dijela.',
      one: '$count polje ima više od dva dijela.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count slobodnih krajeva — petlja se mora zatvoriti.',
      few: '$count slobodna kraja — petlja se mora zatvoriti.',
      one: '$count slobodan kraj — petlja se mora zatvoriti.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count krugova nije zadovoljeno.',
      few: '$count kruga nisu zadovoljena.',
      one: '$count krug nije zadovoljen.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nacrtano $count dijelova.',
      few: 'Nacrtana $count dijela.',
      one: 'Nacrtan $count dio.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'Obriši moju petlju';

  @override
  String get g64Circles => 'Krugovi';

  @override
  String get g64RevealSegment => 'Otkrij jedan dio';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'Dio između reda $row1, stupca $col1 i reda $row2, stupca $col2';
  }

  @override
  String get g64Drawn => 'nacrtano';

  @override
  String get g65Objective =>
      'Osjenčaj neka polja tako da svaki numerirani kut dodiruje točno toliko osjenčanih polja, a sva neosjenčana ostanu povezana.';

  @override
  String get g65Rule1 =>
      'Broj stoji na kutu, a ne u polju, i broji polja oko tog kuta — četiri unutar mreže, dva na rubu, jedno u kutu mreže.';

  @override
  String get g65Rule2 =>
      'Neosjenčana polja čine potok i on mora biti u jednom komadu: polja spojena stranicama, nikad samo kutom.';

  @override
  String get g65Rule3 =>
      'Dodirom polja mijenjaj: prazno, osjenčano, čisto, prazno.';

  @override
  String get g65Rule4 =>
      'Oznaka čistog polja tvoja je bilješka i potok se procjenjuje prema njima.';

  @override
  String get g65Tip1 => '0 odmah rješava sva polja oko sebe, kao i 4.';

  @override
  String get g65Tip2 =>
      'Kut mreže dodiruje jedno polje, pa je njegov broj izravno odgovor za to polje.';

  @override
  String get g65Tip3 =>
      'Pazi na osjenčanu dijagonalu: polja koja se dodiruju samo kutom ne spajaju potok, pa ga dijagonala presiječe.';

  @override
  String get g65AllDone => 'Svi se kutovi slažu i potok je cijel.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kutova više se ne može zadovoljiti.',
      few: '$count kuta više se ne mogu zadovoljiti.',
      one: '$count kut više se ne može zadovoljiti.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'Potok je u više dijelova.';

  @override
  String get g65AllDecided => 'Sva su polja odlučena — provjeri kutove.';

  @override
  String get g65ClearShading => 'Obriši moje sjenčanje';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'Kut $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => 'ne može se ispuniti';

  @override
  String get g65Clear => 'čisto';

  @override
  String get g65BesideBroken => 'uz kut koji se ne može zadovoljiti';

  @override
  String get commonTurn => 'Okreni';

  @override
  String get commonFlip => 'Zrcali';

  @override
  String get commonPickPieceFirst => 'Najprije odaberi lik.';

  @override
  String get commonPieceNoFit => 'Taj lik ondje ne stane.';

  @override
  String commonPiece(Object name) {
    return 'Lik $name';
  }

  @override
  String get commonInTray => 'u ladici';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'na ploči u redu $row, stupcu $col';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'okret $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return 'Postavljeno likova: $placed od $total.';
  }

  @override
  String get g66Objective =>
      'Osjenčaj pravokutnik oko svakog broja, veličine koju broj kaže, a neosjenčana voda neka ostane u jednom komadu.';

  @override
  String get g66Rule1 =>
      'Svaki osjenčani blok je pravokutnik s točno jednim brojem, a njegova je površina jednaka tom broju.';

  @override
  String get g66Rule2 =>
      'Dva osjenčana pravokutnika nikad se ne dodiruju, ni kutom.';

  @override
  String get g66Rule3 =>
      'Sva neosjenčana polja moraju biti povezana stranicama.';

  @override
  String get g66Rule4 => 'Nijedan blok 2×2 ne smije biti posve neosjenčan.';

  @override
  String get g66Rule5 =>
      'Dodirom polja mijenjaj: prazno, voda, osjenčano, prazno.';

  @override
  String get g66Tip1 =>
      '1 je sam svoj pravokutnik, pa je svako polje oko njega voda.';

  @override
  String get g66Tip2 =>
      'Pravilo o bloku 2×2 nosi posao: svaki 2×2 vode znači da neki pravokutnik mora ući u njega.';

  @override
  String get g66Tip3 =>
      'Broj blizu ruba ima manje mogućih oblika — 6 jedno polje od ruba može biti samo 2×3.';

  @override
  String get g66AllDone => 'Svi pravokutnici stanu i voda je cijela.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blokova 2×2 sve je voda.',
      few: '$count bloka 2×2 sva su voda.',
      one: '$count blok 2×2 sav je voda.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'Osjenčani blok nije pravokutnik.';

  @override
  String get g66WrongNumber => 'Osjenčani blok ne odgovara broju.';

  @override
  String get g66CornerTouch => 'Dva osjenčana bloka dodiruju se kutom.';

  @override
  String get g66WaterSplit => 'Voda je u više dijelova.';

  @override
  String get g66AllDecided => 'Sva su polja odlučena — provjeri pravokutnike.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count polja za odlučiti.',
      few: 'Još $count polja za odlučiti.',
      one: 'Još $count polje za odlučiti.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'voda';

  @override
  String get g67Objective =>
      'Postavi crne trokute u bijela polja tako da svako preostalo bijelo područje bude pravokutnik — uspravan ili nagnut za 45°.';

  @override
  String get g67Rule1 =>
      'Trokut ispunjava pola polja, rezano od kuta do kuta. Najviše jedan po polju.';

  @override
  String get g67Rule2 =>
      'Broj na crnom zidu broji trokute u poljima izravno pokraj njega.';

  @override
  String get g67Rule3 =>
      'Dodirni blizu kuta polja da ondje staviš trokut; dodirni isti kut ponovno da ga ukloniš.';

  @override
  String get g67Rule4 =>
      'Dodirni sredinu polja da staviš točku, bilješku da ondje ne ide trokut.';

  @override
  String get g67Tip1 =>
      '0 znači da sva polja pokraj njega ostaju posve bijela.';

  @override
  String get g67Tip2 =>
      'Nagnuti pravokutnici grade se od trokuta po cijelom obodu — četiri čine najmanji romb.';

  @override
  String get g67Tip3 =>
      'Bijeli kut nikad ne smije biti šiljast: ako područje završava klinom od 45°, nešto u blizini ne valja.';

  @override
  String get g67AllDone => 'Sva bijela područja su pravokutnici.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count brojeva više se ne može ispuniti.',
      few: '$count broja više se ne mogu ispuniti.',
      one: '$count broj više se ne može ispuniti.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle =>
      'Bijelo područje više ne može biti pravokutnik.';

  @override
  String get g67TapCorner => 'Dodirni kut polja da staviš trokut.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Postavljeno $count trokuta.',
      few: 'Postavljena $count trokuta.',
      one: 'Postavljen $count trokut.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'Obriši moje trokute';

  @override
  String get g67Triangles => 'Trokuti';

  @override
  String g67WallNumbered(Object number) {
    return 'zid s brojem $number';
  }

  @override
  String get g67CannotMeet => 'ne može se ispuniti';

  @override
  String get commonSatisfied => 'ispunjeno';

  @override
  String get g67TriNE => 'trokut u sjeveroistočnom kutu';

  @override
  String get g67TriSE => 'trokut u jugoistočnom kutu';

  @override
  String get g67TriSW => 'trokut u jugozapadnom kutu';

  @override
  String get g67TriNW => 'trokut u sjeverozapadnom kutu';

  @override
  String get g67Dotted => 's točkom';

  @override
  String get g67BreaksRectangle => 'kvari pravokutnik';

  @override
  String get g68Objective =>
      'Slaži likove na ploču i čisti linije što dulje možeš.';

  @override
  String get g68Rule1 =>
      'Povuci lik iz ladice na ploču. Ili dodirni lik, pa mjesto gdje treba biti njegova sredina.';

  @override
  String get g68Rule2 =>
      'Red ili stupac sa svim popunjenim poljima odmah se briše.';

  @override
  String get g68Rule3 =>
      'Likovi se ne mogu okretati. Novi komplet od tri stiže kad postaviš sva tri.';

  @override
  String get g68Rule4 => 'Igra završava kad nijedan preostali lik ne stane.';

  @override
  String get g68Rule5 =>
      'Svako postavljeno polje donosi 1 bod. Linija donosi 10, a više odjednom više: 30 za dvije, 60 za tri.';

  @override
  String get g68Tip1 =>
      'Ostavi mjesta za veliki kvadrat 3×3 i ravnu peticu — trebaju najviše prostora.';

  @override
  String get g68Tip2 =>
      'Red i stupac očišćeni zajedno računaju se kao dvije linije.';

  @override
  String get g68NoRoom => 'Nema mjesta ni za jedan lik.';

  @override
  String get g68TapMiddle => 'Dodirni gdje ide sredina lika.';

  @override
  String get g68DragHint => 'Povuci lik na ploču ili dodirni njega pa polje.';

  @override
  String get g68Lines => 'Linije';

  @override
  String get g68NoRoomBanner => 'Nema više mjesta';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Konačni rezultat: $score · $count linija',
      few: 'Konačni rezultat: $score · $count linije',
      one: 'Konačni rezultat: $score · $count linija',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'popunjeno';

  @override
  String g68PieceOf(Object number) {
    return 'Lik $number od 3';
  }

  @override
  String get g68Placed => 'postavljen';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count polja',
      few: '$count polja',
      one: '$count polje',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return 'širina $width, visina $height';
  }

  @override
  String get g68FitsNowhere => 'nigdje ne stane';

  @override
  String get g69Objective =>
      'Točno ispuni tamnu siluetu sa svih sedam likova: dva velika trokuta, jedan srednji, dva mala, kvadrat i paralelogram.';

  @override
  String get g69Rule1 =>
      'Povuci lik iz ladice na ploču ili ga dodirni, pa dodirni ploču.';

  @override
  String get g69Rule2 =>
      'Povuci lik na ploči da ga pomakneš. Dodirni ga da ga odabereš.';

  @override
  String get g69Rule3 =>
      'Odabrani lik okreni za četvrtinu kruga, zrcali ili vrati u ladicu gumbima ispod ploče.';

  @override
  String get g69Rule4 =>
      'Likovi se ne smiju preklapati ni stršiti. Vrijedi svaki raspored koji ispuni oblik.';

  @override
  String get g69Tip1 =>
      'Najprije postavi dva velika trokuta — određuju većinu oblika.';

  @override
  String get g69Tip2 => 'Zrcaljenjem se mijenja samo paralelogram.';

  @override
  String get g69Tip3 =>
      'Figura je okrenuta za 45° u odnosu na uobičajenu sliku, pa klasični kvadrat stoji na kutu.';

  @override
  String get g69Filled => 'Silueta je ispunjena.';

  @override
  String get g69Overlap => 'Dva se lika preklapaju.';

  @override
  String get g69Spill => 'Neki lik strši izvan oblika.';

  @override
  String get g69DragHint => 'Povuci lik na siluetu.';

  @override
  String get g69BackToTray => 'Vrati u ladicu';

  @override
  String g69Board(Object name, Object covered) {
    return 'Ploča, silueta: $name, pokriveno $covered od 32 dijela';
  }

  @override
  String get g69PieceLarge => 'veliki trokut';

  @override
  String get g69PieceMedium => 'srednji trokut';

  @override
  String get g69PieceSmall => 'mali trokut';

  @override
  String get g69PieceSquare => 'kvadrat';

  @override
  String get g69PieceParallelogram => 'paralelogram';

  @override
  String get g69Square => 'Kvadrat';

  @override
  String get g69Rectangle => 'Pravokutnik';

  @override
  String get g69Triangle => 'Trokut';

  @override
  String get g69Parallelogram => 'Paralelogram';

  @override
  String get g69Trapezoid => 'Trapez';

  @override
  String get g69House => 'Kuća';

  @override
  String get g69Arrow => 'Strelica';

  @override
  String get g69Hexagon => 'Šesterokut';

  @override
  String get g69Sailboat => 'Jedrilica';

  @override
  String get g69Tent => 'Šator';

  @override
  String get g69Steps => 'Stepenice';

  @override
  String get g69Bridge => 'Most';

  @override
  String get g69LetterT => 'Slovo T';

  @override
  String get g69Boot => 'Čizma';

  @override
  String get g69Rocket => 'Raketa';

  @override
  String get g69Hourglass => 'Pješčani sat';

  @override
  String get g69Lamp => 'Lampa';

  @override
  String get g69Chevron => 'Ševron';

  @override
  String get g69Signpost => 'Putokaz';

  @override
  String get g69Turtle => 'Kornjača';

  @override
  String get g70Objective =>
      'Smjesti svih dvanaest pentomina u pravokutnik, bez praznina i preklapanja.';

  @override
  String get g70Rule1 =>
      'Odaberi lik iz ladice. Okreni ga ili zrcali gumbima, zatim ga povuci na ploču ili dodirni gdje treba biti njegova sredina.';

  @override
  String get g70Rule2 => 'Dodirni lik na ploči da ga vratiš.';

  @override
  String get g70Rule3 =>
      'Svaka ploča ima točno 60 polja — dvanaest likova po pet.';

  @override
  String get g70Rule4 =>
      'Vrijeme kreće s prvim likom. Najbolje vrijeme čuva se za svaku ploču.';

  @override
  String get g70Tip1 =>
      'Najprije ispuni kutove i rubove; X i U ondje su nezgodni.';

  @override
  String get g70Tip2 =>
      'Zatvorena praznina koja nije višekratnik od pet polja ne može se ispuniti — pomoć će reći kad se likovi ne mogu dovršiti.';

  @override
  String get g70Tip3 => '3×20 ima samo dva rješenja. 6×10 ih ima 2339.';

  @override
  String get g70NoAnswer =>
      'Ovi likovi ne mogu svi ostati — nijedno rješenje ih ne zadržava.';

  @override
  String get commonHintTimeout =>
      'Pomoć nije pronađena na vrijeme. Pokušaj ponovno.';

  @override
  String get g70AllFit => 'Svih dvanaest likova stane.';

  @override
  String get g70TurnHint =>
      'Okreni ili zrcali ga, pa ga povuci ili dodirni kamo ide.';

  @override
  String commonLevelNumber(Object number) {
    return 'Razina $number';
  }

  @override
  String get commonLevelPrevious => 'Prethodna razina';

  @override
  String get commonLevelNext => 'Sljedeća razina';

  @override
  String get commonRestartDeal => 'Ponovi ovo dijeljenje';

  @override
  String get commonPar => 'Par';

  @override
  String commonParIs(Object par) {
    return 'Par je $par.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'Savršeno rješenje — par je $par.';
  }

  @override
  String get commonColorTeal => 'Tirkizna';

  @override
  String get commonColorIndigo => 'Indigo';

  @override
  String get commonColorBrown => 'Smeđa';

  @override
  String get commonColorSilver => 'Srebrna';

  @override
  String get g71Objective =>
      'Pretači dok u svakoj epruveti ne bude samo jedna boja.';

  @override
  String get g71Rule1 =>
      'Dodirni epruvetu, a zatim kamo da točiš. Lije se gornja boja, koliko stane.';

  @override
  String get g71Rule2 => 'Možeš točiti na istu boju ili u praznu epruvetu.';

  @override
  String get g71Rule3 =>
      'Poništi vraća potez. Svako se dijeljenje može riješiti.';

  @override
  String get g71Tip1 => 'Što dulje drži jednu epruvetu praznom.';

  @override
  String get g71Tip2 =>
      'Ako zapneš, pomoć kaže može li se položaj još riješiti.';

  @override
  String get g71BallNoFit => 'Ta kuglica ne može onamo.';

  @override
  String get g71PourNoFit => 'To se ondje ne može uliti.';

  @override
  String get g71DeadEnd =>
      'Ovaj se položaj ne može riješiti — poništi nekoliko poteza.';

  @override
  String get g71AllSorted => 'Sve su epruvete sortirane.';

  @override
  String get g71NoMoves => 'Nema poteza — poništi ili kreni ispočetka.';

  @override
  String get g71TapBallTarget => 'Sada dodirni kamo ide gornja kuglica.';

  @override
  String get g71TapPourTarget => 'Sada dodirni kamo točiti.';

  @override
  String get g71TapTube => 'Dodirni epruvetu pa onu u koju ide gornja boja.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sortirano u $count poteza',
      few: 'Sortirano u $count poteza',
      one: 'Sortirano u $count potezu',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return 'Epruveta $number od $count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'od dna prema vrhu: $colours';
  }

  @override
  String get g71Complete => 'gotovo';

  @override
  String get g72Objective =>
      'Pretači dok u svakoj epruveti ne bude samo jedna boja, razinu po razinu.';

  @override
  String get g72Rule3 =>
      'Svaka je razina stalna zagonetka — isprva šest boja, pri kraju dvanaest. Svaka se može riješiti.';

  @override
  String get g72Tip1 =>
      'Rano napuni jednu epruvetu jednom bojom: oslobađa mjesto za ostale.';

  @override
  String get g72Tip2 =>
      'Pomoću pomoći provjeri može li se položaj još riješiti.';

  @override
  String get g73Objective =>
      'Premještaj kuglice dok u svakoj epruveti ne bude samo jedna boja.';

  @override
  String get g73Rule1 =>
      'Dodirni epruvetu, a zatim kamo ide gornja kuglica. Pomiče se jedna kuglica odjednom.';

  @override
  String get g73Rule2 =>
      'Kuglica može na kuglicu iste boje ili u praznu epruvetu.';

  @override
  String get g73Tip1 =>
      'Premještanje jedne po jedne kuglice treba više poteza nego pretakanje — isplaniraj redoslijed prije punjenja prazne epruvete.';

  @override
  String get g74Objective =>
      'Preskači klinove dok ne ostane jedan — u središnjoj rupi.';

  @override
  String get g74Rule1 =>
      'Dodirni klin, a zatim praznu rupu udaljenu dva koraka gore, dolje, lijevo ili desno. Preskočeni klin se uklanja.';

  @override
  String get g74Rule2 =>
      'Igra završava kad nema više skokova. Jedan klin u sredini savršen je kraj; što manje klinova, to bolje.';

  @override
  String get g74Rule3 => 'Poništi vraća skok.';

  @override
  String get g74Tip1 => 'Očisti krakove križa prije sredine.';

  @override
  String get g74Tip2 =>
      'Klinovi ostavljeni u kutu kraka više se ne mogu dohvatiti.';

  @override
  String get g74NoJump => 'Taj klin nema skok.';

  @override
  String get g74BadJump => 'Klin preskače jednog susjeda u praznu rupu.';

  @override
  String get g74DeadEnd =>
      'Ovaj se položaj ne može dovršiti — poništi koji skok.';

  @override
  String get g74HintTimeout =>
      'Pomoć nije pronađena na vrijeme. Poništi i pokušaj ponovno.';

  @override
  String get g74Solved => 'Jedan klin, i to na ciljnoj rupi.';

  @override
  String get g74NotOnFinish => 'Jedan klin — ali ne na ciljnoj rupi.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nema više skokova. Ostalo je $count klinova.',
      few: 'Nema više skokova. Ostala su $count klina.',
      one: 'Nema više skokova. Ostao je $count klin.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'Dodirni istaknutu rupu da skočiš onamo.';

  @override
  String get g74TapPeg => 'Dodirni klin, pa rupu na koju skače.';

  @override
  String get g74Pegs => 'Klinovi';

  @override
  String get g74Jumps => 'Skokovi';

  @override
  String g74LeftCount(Object count) {
    return 'Ostalo: $count';
  }

  @override
  String get g74SolvedBang => 'Riješeno!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ostalo $count klinova',
      few: 'Ostala $count klina',
      one: 'Ostao $count klin',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'Zadnji klin stoji na ciljnoj rupi.';

  @override
  String get g74UndoTryAnother => 'Poništi i probaj drugačije.';

  @override
  String get g74NextPattern => 'Sljedeći uzorak';

  @override
  String get g74PatternPrevious => 'Prethodni uzorak';

  @override
  String get g74PatternNext => 'Sljedeći uzorak';

  @override
  String get g74Peg => 'klin';

  @override
  String get g74FinishHole => 'ciljna rupa';

  @override
  String get g74CanLand => 'može sletjeti ovdje';

  @override
  String get g75Objective =>
      'Očisti svaki uzorak do jednog klina, u središtu romba.';

  @override
  String get g75Rule2 =>
      'Svaka razina počinje drugim uzorkom. Zaokružena rupa u sredini mjesto je gdje zadnji klin mora stati.';

  @override
  String get g75Rule3 => 'Poništi vraća skok. Svaki se uzorak može riješiti.';

  @override
  String get g75Tip1 =>
      'Radi izvana prema unutra: klinovima daleko od središta treba najviše pomoći da se vrate.';

  @override
  String get g75Tip2 => 'Pomoć kaže i kad se položaj više ne može dovršiti.';

  @override
  String get g75Cross => 'Križ';

  @override
  String get g75LowCross => 'Niski križ';

  @override
  String get g75LongCross => 'Dugi križ';

  @override
  String get g75Plus => 'Plus';

  @override
  String get g75Tee => 'Slovo T';

  @override
  String get g75Arrow => 'Strelica';

  @override
  String get g75Fountain => 'Fontana';

  @override
  String get g75Ring => 'Prsten';

  @override
  String get g75Pyramid => 'Piramida';

  @override
  String get g75Hourglass => 'Pješčani sat';

  @override
  String get g75Window => 'Prozor';

  @override
  String get g75Diamond => 'Romb';

  @override
  String get g75Square => 'Kvadrat';

  @override
  String get g76Objective =>
      'Skloni druge aute da crveni auto može izaći kroz izlaz s desne strane.';

  @override
  String get g76Rule1 =>
      'Auti se pomiču samo naprijed i natrag, svojom trakom.';

  @override
  String get g76Rule2 =>
      'Povuci auto da ga pomakneš ili ga dodirni, pa polje u njegovoj traci.';

  @override
  String get g76Rule3 =>
      'Potez je jedno pomicanje, koliko god daleko. Par je najmanji broj poteza za razinu.';

  @override
  String get g76Tip1 =>
      'Razmišljaj unatrag: što se mora pomaknuti da bi se pomaknuo auto koji blokira crveni?';

  @override
  String get g76Tip2 => 'Pomoć uvijek daje prvi potez najkraćeg rješenja.';

  @override
  String get g76CarBlocked =>
      'Taj je auto sprijeda blokiran. Vozi ga unatrag ili očisti put.';

  @override
  String get g76BlockNoSlide => 'Taj blok ne može onamo.';

  @override
  String get g76WayOut => 'Put van je slobodan!';

  @override
  String get g76LotEmpty => 'Parkiralište je prazno!';

  @override
  String get g76DragCar => 'Povuci auto trakom ili ga dodirni, pa polje.';

  @override
  String get g76DragBlock => 'Povuci blok trakom ili ga dodirni, pa polje.';

  @override
  String get g76TapLane =>
      'Dodirni polje u njegovoj traci da ga pomakneš onamo.';

  @override
  String g76TapCar(Object count) {
    return 'Dodirni auto da krene naprijed ili ga povuci. Ostalo: $count.';
  }

  @override
  String get g76FacingRight => 'okrenut udesno';

  @override
  String get g76FacingLeft => 'okrenut ulijevo';

  @override
  String get g76FacingDown => 'okrenut prema dolje';

  @override
  String get g76FacingUp => 'okrenut prema gore';

  @override
  String get g76LyingAcross => 'vodoravno';

  @override
  String get g76StandingUp => 'okomito';

  @override
  String g76Target(Object letter) {
    return 'Ciljni $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'Vozilo $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'od reda $row1, stupca $col1 do reda $row2, stupca $col2';
  }

  @override
  String get g77Objective =>
      'Pomiči drvene blokove dok crveni ne izađe kroz otvor s desne strane.';

  @override
  String get g77Rule1 =>
      'Dugi blokovi klize lijevo i desno; visoki gore i dolje.';

  @override
  String get g77Rule2 =>
      'Povuci blok da ga pomakneš ili ga dodirni, pa polje u njegovoj traci.';

  @override
  String get g77Rule3 =>
      'Potez je jedno pomicanje, koliko god daleko. Par je najmanji broj poteza za razinu.';

  @override
  String get g77Tip1 =>
      'Nađi blok koji smeta crvenom, pa se pitaj što blokira njega.';

  @override
  String get g77Tip2 => 'Trideset razina, od dva do dvadeset pet poteza.';

  @override
  String get g78Objective => 'Izvezi sve aute s parkirališta.';

  @override
  String get g78Rule1 =>
      'Auto izlazi vozeći naprijed — kamo gledaju farovi — čim mu ništa ne smeta do ruba.';

  @override
  String get g78Rule2 =>
      'Dodirni auto da vozi naprijed koliko može, i van ako je put slobodan. Povuci ga da ga vratiš unatrag ili pomakneš trakom.';

  @override
  String get g78Rule3 =>
      'Potez je jedna vožnja ili pomak. Par je najmanji broj poteza za razinu.';

  @override
  String get g78Tip1 =>
      'Autu blokiranom sprijeda možda treba vožnja unatrag da propusti poprečni auto.';

  @override
  String get g78Tip2 => 'Auti okrenuti prema praznoj traci uvijek mogu prvi.';

  @override
  String get g79Objective =>
      'Postavi i okreni dijelove tako da se svaki par dodirnih rubova slaže, a ravni rubovi budu uokolo izvana.';

  @override
  String get g79Rule1 => 'Dodirni dio da ga okreneš za četvrtinu kruga udesno.';

  @override
  String get g79Rule2 =>
      'Povuci dio na drugi da ih zamijeniš — ili ga dugo pritisni, pa dodirni kamo ide.';

  @override
  String get g79Rule3 => 'Rubovi se slažu kad imaju istu boju i simbol.';

  @override
  String get g79Tip1 => 'Dijelovi s dva ravna ruba su kutni; s jednim, rubni.';

  @override
  String get g79Tip2 => 'Najprije složi okvir, pa radi prema unutra.';

  @override
  String get g79RedCircle => 'crveni krug';

  @override
  String get g79BlueTriangle => 'plavi trokut';

  @override
  String get g79YellowSquare => 'žuti kvadrat';

  @override
  String get g79GreenDiamond => 'zeleni romb';

  @override
  String get g79Flat => 'ravno';

  @override
  String get g79AllMatch => 'Svi se rubovi slažu.';

  @override
  String get g79TapWhere => 'Dodirni kamo treba ići ovaj dio.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rubova se ne slaže.',
      few: '$count ruba se ne slažu.',
      one: '$count rub se ne slaže.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count oblikovanih rubova je na okviru.',
      few: '$count oblikovana ruba su na okviru.',
      one: '$count oblikovani rub je na okviru.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'Dodirni za okret, povuci za zamjenu.';

  @override
  String get g79HideMismatches => 'Sakrij neslaganja';

  @override
  String get g79ShowMismatches => 'Pokaži neslaganja';

  @override
  String get g79PlacePiece => 'Postavi dio';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'dio: sjever $north, istok $east, jug $south, zapad $west';
  }

  @override
  String get g79PickedUp => 'podignut';

  @override
  String get g80Objective =>
      'Postavi zrcala tako da laser prođe kroz svaku metu.';

  @override
  String get g80Rule1 =>
      'Dodirni prazno polje da staviš zrcalo; ponovno da ga okreneš, a treći put da ga ukloniš.';

  @override
  String get g80Rule2 =>
      'Svaka razina daje točno onoliko zrcala koliko treba — ni više.';

  @override
  String get g80Rule3 =>
      'Zidovi zaustavljaju zraku. Siva zrcala su nepomična. Mete je propuštaju.';

  @override
  String get g80Tip1 => 'Prati zraku unatrag od zadnje mete.';

  @override
  String get g80Tip2 => 'Nepomično zrcalo može ti uštedjeti jedno vlastito.';

  @override
  String get g80NoMirrors => 'Nema više zrcala — premjesti neko postavljeno.';

  @override
  String get g80AllLit => 'Sve su mete osvijetljene.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: 'Osvijetljeno meta: $lit od $all.',
      few: 'Osvijetljeno meta: $lit od $all.',
      one: 'Osvijetljeno meta: $lit od $all.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'Zrcala';

  @override
  String get g80Lit => 'Svijetli';

  @override
  String get g80Target => 'meta';

  @override
  String get g80TargetLit => 'svijetli';

  @override
  String get g80YourMirror => 'tvoje zrcalo';

  @override
  String get g80FixedMirror => 'nepomično zrcalo';

  @override
  String get commonRestartPuzzle => 'Zagonetka ispočetka';

  @override
  String commonRowNumber(Object number) {
    return 'Red $number';
  }

  @override
  String get commonColorAmber => 'Jantarna';

  @override
  String get g81Objective =>
      'Nađi zrcala skrivena u kutiji sa što manje lasera.';

  @override
  String get g81Rule1 =>
      'Dodirni otvor na rubu da ispališ laser. Ulaz i izlaz označeni su istim brojem.';

  @override
  String get g81Rule2 =>
      'Dodirni polje da ondje označiš zrcalo: / pa \\ pa ništa.';

  @override
  String get g81Rule3 =>
      'Pritisni Provjeri kad misliš da si ih našao. U pravu si kad bi svaki laser iz tvoje kutije izašao kao iz prave. Kriva provjera stoji 5.';

  @override
  String get g81Tip1 =>
      'Laser koji izađe nasuprot ulazu nije prešao nijedno zrcalo.';

  @override
  String get g81Tip2 =>
      'Rezultat su ispaljeni laseri i krive provjere — manje je bolje.';

  @override
  String get g81Top => 'gore';

  @override
  String get g81Right => 'desno';

  @override
  String get g81Bottom => 'dolje';

  @override
  String get g81Left => 'lijevo';

  @override
  String get g81AlreadyFired =>
      'Već ispaljen — taj je laser rekao sve što može.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još ne: $count lasera izašlo bi drukčije. Kazna: $cost.',
      few: 'Još ne: $count lasera izašla bi drukčije. Kazna: $cost.',
      one: 'Još ne: $count laser izašao bi drukčije. Kazna: $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'Našao si ih.';

  @override
  String get g81TapPort => 'Dodirni otvor na rubu i ispali laser.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return 'Označeno zrcala: $marked od $total.';
  }

  @override
  String get g81RestartBox => 'Kutija ispočetka';

  @override
  String get g81Lasers => 'Laseri';

  @override
  String g81FoundScore(Object score) {
    return 'Pronađeno s rezultatom $score';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lasera',
      few: '$count lasera',
      one: '$count laser',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count krivih provjera',
      few: '$count krive provjere',
      one: '$count kriva provjera',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'Nova kutija';

  @override
  String get commonCheck => 'Provjeri';

  @override
  String get g81ShowMirror => 'Pokaži zrcalo';

  @override
  String g81Port(Object side, Object number) {
    return 'Otvor $side $number';
  }

  @override
  String get g81Fire => 'ispali';

  @override
  String g81Shot(Object label) {
    return 'hitac $label';
  }

  @override
  String get g81Mirror => 'zrcalo';

  @override
  String get g81Marked => 'označeno';

  @override
  String get g82Objective =>
      'Prekriži brojeve tako da preostali u svakom redu i stupcu daju zbroj uz njih — bez iste znamenke dvaput u redu ili stupcu.';

  @override
  String get g82Rule1 =>
      'Dodirni broj da ga prekrižiš; dodirni ponovno da ga vratiš.';

  @override
  String get g82Rule2 =>
      'Dugo pritisni broj da ga zaokružiš kao onaj koji sigurno ostaje.';

  @override
  String get g82Rule3 =>
      'Broj desno cilj je reda, a onaj ispod cilj stupca. Svaka zagonetka ima točno jedno rješenje.';

  @override
  String get g82Tip1 => 'Dvije iste znamenke u redu: barem jedna mora ispasti.';

  @override
  String get g82Tip2 =>
      'Red čiji zbroj već odgovara tragu zadržava sve brojeve.';

  @override
  String get g82AllMet => 'Svi su zbrojevi točni, bez ponavljanja.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count brojeva ponavlja se u dovršenom redu ili stupcu.',
      few: '$count broja ponavljaju se u dovršenom redu ili stupcu.',
      one: '$count broj ponavlja se u dovršenom redu ili stupcu.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return 'Točnih zbrojeva: $met od $total.';
  }

  @override
  String get g82HideRepeats => 'Sakrij ponavljanja';

  @override
  String get g82ShowRepeats => 'Pokaži ponavljanja';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, cilj $target, sada $sum';
  }

  @override
  String get g82CrossedOut => 'prekriženo';

  @override
  String get g82Circled => 'zaokruženo';

  @override
  String get g82RepeatsLine => 'ponavlja se u gotovom nizu';

  @override
  String get g83Objective =>
      'Ispuni mrežu tako da svaki red, stupac i obrubljeno područje sadrže svaku znamenku jednom.';

  @override
  String get g83Rule1 =>
      'Područja su nepravilna: svako je obrubljeno debelom crtom i ima onoliko polja koliko je mreža široka.';

  @override
  String get g83Rule2 =>
      'Dodirni polje pa znamenku. Znamenke koje krše pravilo postaju crvene.';

  @override
  String get g83Rule3 => 'Svaka zagonetka ima točno jedno rješenje.';

  @override
  String get g83Tip1 =>
      'Područja koja strše u red ili stupac mogu prikovati znamenku na dio reda izvan njih.';

  @override
  String get g83ClearDigits => 'Obriši moje znamenke';

  @override
  String get g83Empty => 'Prazno';

  @override
  String get g83Dealing => 'Pripremam zagonetku…';

  @override
  String g83InCage(Object count, Object sum) {
    return 'u kavezu s brojem polja $count i zbrojem $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return 'krug strelice, duljina $count';
  }

  @override
  String get g83OnArrow => 'na strelici';

  @override
  String get g84Objective =>
      'Ispuni mrežu tako da svaki red, stupac i kvadrat sadrže svaku znamenku jednom — a znamenke duž strelice zbrajaju se u znamenku u krugu.';

  @override
  String get g84Rule1 =>
      'Strelica počinje u krugu. Polja duž nje zbrajaju se u znamenku kruga; smiju se ponavljati ako nisu u istom redu, stupcu ili kvadratu.';

  @override
  String get g84Tip1 =>
      'Krug je uvijek veći od bilo koje znamenke na strelici.';

  @override
  String get g84Tip2 =>
      'Strelica od dva polja na mreži 1–9 nikad nema krug 1 ni 2.';

  @override
  String get g85Objective =>
      'Ispuni mrežu tako da svaki red, stupac i kvadrat sadrže svaku znamenku jednom — a znamenke u svakom iscrtkanom kavezu daju mali broj u kutu.';

  @override
  String get g85Rule1 => 'Znamenka se u kavezu ne ponavlja.';

  @override
  String get g85Rule3 =>
      'Svaka zagonetka ima točno jedno rješenje, često bez zadanih znamenaka.';

  @override
  String get g85Tip1 =>
      'Svaki red, stupac i kvadrat imaju isti zbroj: 21 na 6×6, 45 na 9×9.';

  @override
  String get g85Tip2 => 'Kavez od dva polja sa zbrojem 3 sadrži samo 1 i 2.';

  @override
  String get g86Objective =>
      'Postavi N dama na ploču N×N tako da nijedne dvije ne dijele red, stupac ni dijagonalu — pa nađi i sve druge načine.';

  @override
  String get g86Rule1 =>
      'Dodirni polje da staviš damu; dodirni ponovno da je ukloniš.';

  @override
  String get g86Rule2 =>
      'Dame koje se napadaju postaju crvene. Osjenčana polja su napadnuta.';

  @override
  String get g86Rule3 =>
      'Svaka veličina ima stalan broj rješenja: 2 na 4×4, 92 na 8×8. Svako koje nađeš ostaje spremljeno.';

  @override
  String get g86Tip1 =>
      'Jedna dama po redu i stupcu — kreni od gornjeg reda prema dolje.';

  @override
  String get g86Tip2 => 'Dama u kutu blokira cijelu dijagonalu.';

  @override
  String get g86HintSolved =>
      'Riješeno uz pomoć — ne dodaje se u tvoju zbirku.';

  @override
  String get g86FoundBefore =>
      'Ovo si već našao. Isprazni ploču i probaj drugo.';

  @override
  String get g86NoAnswer =>
      'Nijedno rješenje ne zadržava ove dame — ukloni jednu.';

  @override
  String get g86NoAttack => 'Nijedna dama ne napada drugu.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dama je napadnuto.',
      few: '$count dame su napadnute.',
      one: '$count dama je napadnuta.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count dama za staviti.',
      few: 'Još $count dame za staviti.',
      one: 'Još $count dama za staviti.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'Sakrij napadnuta polja';

  @override
  String get g86ShowAttacked => 'Pokaži napadnuta polja';

  @override
  String get g86Queens => 'Dame';

  @override
  String get g86NewAnswer => 'Novo rješenje!';

  @override
  String g86AllFound(Object total, Object size) {
    return 'Našao si svih $total za $size×$size.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return 'Nađeno $found od $total za $size×$size.';
  }

  @override
  String get g86FindAnother => 'Nađi drugo';

  @override
  String get g86Clear => 'Isprazni';

  @override
  String get g86Queen => 'dama';

  @override
  String get g86UnderAttackState => 'napadnuta';

  @override
  String get g86Attacked => 'napadnuto';

  @override
  String get g87Objective =>
      'Pomiči skakača tako da na svako polje ploče stane točno jednom.';

  @override
  String get g87Rule1 =>
      'Dodirni polje da ondje postaviš skakača za početak. Na 5×5 obilazak mogu početi samo označena polja.';

  @override
  String get g87Rule2 =>
      'Zatim dodirni istaknuto polje: skakač ide dva polja u jednom smjeru i jedno u drugom.';

  @override
  String get g87Rule3 =>
      'Poništi vraća potez. Broj pokazuje kada je polje posjećeno.';

  @override
  String get g87Tip1 =>
      'Najprije posjeti polja s malo izlaza — kutove i rubove.';

  @override
  String get g87Tip2 =>
      'Ako uvijek ideš na polje s najmanje daljnjih poteza, gotovo uvijek nađeš obilazak.';

  @override
  String get g87NoStart =>
      'Odande obilazak ne može početi — odaberi označeno polje.';

  @override
  String get g87BadMove =>
      'Skakač ide dva polja u jednom smjeru i jedno u drugom, na još neposjećeno polje.';

  @override
  String get g87TapMarked => 'Dodirni označeno polje za početak.';

  @override
  String get g87NoTourQuick =>
      'Odavde obilazak nije brzo nađen — probaj poništiti.';

  @override
  String get g87NoTourFinish =>
      'Odavde se obilazak ne može dovršiti — poništi nekoliko poteza.';

  @override
  String get g87AllVisited => 'Svako polje posjećeno!';

  @override
  String get g87TapPlace => 'Dodirni polje da postaviš skakača.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Nema više poteza nakon $count polja — poništi i probaj drugačije.',
      few: 'Nema više poteza nakon $count polja — poništi i probaj drugačije.',
      one: 'Nema više poteza nakon $count polja — poništi i probaj drugačije.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count polja.',
      few: 'Još $count polja.',
      one: 'Još $count polje.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'Posjećeno';

  @override
  String get g87FullTour => 'Potpun obilazak!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zapeo nakon $count polja',
      few: 'Zapeo nakon $count polja',
      one: 'Zapeo nakon $count polja',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'Svako polje jednom, ukupno: $count.';
  }

  @override
  String get g87UndoAnother => 'Poništi i probaj drugi put.';

  @override
  String g87Knight(Object move) {
    return 'skakač, potez $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'posjećeno u potezu $move';
  }

  @override
  String get g87NotVisited => 'nije posjećeno';

  @override
  String get g87CanJump => 'skakač može skočiti ovamo';

  @override
  String get g87CanStart => 'ovdje obilazak može početi';

  @override
  String get g88Objective =>
      'Oboji svaku državu tako da dvije države sa zajedničkom granicom nemaju istu boju.';

  @override
  String get g88Rule1 =>
      'Odaberi boju dolje, pa dodirni državu da je obojiš. Dodirni je ponovno istom bojom ili gumicom da je očistiš.';

  @override
  String get g88Rule2 =>
      'Države koje se dodiruju samo u kutu nemaju zajedničku granicu.';

  @override
  String get g88Rule3 =>
      'Države s točkom već su obojene i ne mogu se mijenjati. One dopuštaju točno jedno rješenje.';

  @override
  String get g88Rule4 =>
      'Granica između dviju država iste boje postaje crvena.';

  @override
  String get g88Tip1 =>
      'Traži državu čiji susjedi već imaju tri boje: mora dobiti četvrtu.';

  @override
  String get g88Tip2 =>
      'Svaka boja ima svoj znak, pa ih možeš razlikovati i bez gledanja boja.';

  @override
  String g88ColouredIn(Object time) {
    return 'Obojeno za $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count država',
      few: '$count države',
      one: '$count država',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'Nova karta';

  @override
  String get g88AllColoured => 'Sve su države obojene!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count država ima sukob sa susjedom.',
      few: '$count države imaju sukob sa susjedom.',
      one: '$count država ima sukob sa susjedom.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'Odaberi boju pa dodirni državu.';

  @override
  String g88Paint(Object colour) {
    return 'Oboji: $colour';
  }

  @override
  String get g88Eraser => 'Gumica';

  @override
  String g88Country(Object number) {
    return 'Država $number';
  }

  @override
  String get g88Uncoloured => 'neobojeno';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'graniči s $count država',
      few: 'graniči s $count države',
      one: 'graniči s $count državom',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'ista boja kao susjed';

  @override
  String get g89Objective =>
      'Prijeđi preko svake crte točno jednom, bez dizanja olovke.';

  @override
  String get g89Rule1 =>
      'Dodirni točku da spustiš olovku pa povlači po crtama — ili dodiruj zaokružene točke redom.';

  @override
  String get g89Rule2 =>
      'Crta se može nacrtati samo jednom. Poništi vraća zadnju crtu.';

  @override
  String get g89Rule3 =>
      'Čim se preostale crte više ne mogu sve nacrtati, odmah se javlja.';

  @override
  String get g89Tip1 =>
      'Prebroji crte u svakoj točki. Ako dvije imaju neparan broj, kreni iz jedne — crtanje završava u drugoj.';

  @override
  String get g89Tip2 =>
      'Nemoj prijeći crtu koja je jedini povratak do crta koje još nisi nacrtao.';

  @override
  String get g89AllDrawn => 'Sve su crte nacrtane!';

  @override
  String get g89TouchDot => 'Dodirni točku da spustiš olovku.';

  @override
  String get g89Stuck => 'Iz ove točke nema crte — poništi.';

  @override
  String get g89CannotFinish =>
      'Preostale crte više se ne mogu sve nacrtati — poništi.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Još $count crta.',
      few: 'Još $count crte.',
      one: 'Još $count crta.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'Crtež ispočetka';

  @override
  String get g89Lines => 'Crte';

  @override
  String g89DrawnIn(Object time) {
    return 'Nacrtano za $time';
  }

  @override
  String get g89NewDrawing => 'Novi crtež';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count crta',
      few: '$count crte',
      one: '$count crta',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return 'Točka $number';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'preostalo $left od $total crta',
      few: 'preostalo $left od $total crte',
      one: 'preostalo $left od $total crte',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'olovka ovdje';

  @override
  String get g89CanDraw => 'može se crtati do';

  @override
  String get g90Objective =>
      'Nalazi trojke dok se špil ne potroši, što brže možeš.';

  @override
  String get g90Rule1 =>
      'Svaka karta ima četiri obilježja: koliko znakova, njihovu boju, oblik i ispunu.';

  @override
  String get g90Rule2 =>
      'Tri karte su trojka kad je svako obilježje isto na sve tri ili različito na sve tri.';

  @override
  String get g90Rule3 =>
      'Dodirni tri karte. Trojka se uklanja i zamjenjuje; ako nije trojka, kaže ti koje je obilježje kvari.';

  @override
  String get g90Rule4 => 'Kad na stolu nema trojke, dijele se još tri karte.';

  @override
  String get g90Tip1 =>
      'Za svake dvije karte postoji točno jedna koja ih upotpunjuje. Odaberi dvije, odredi treću i potraži je.';

  @override
  String get g90Tip2 =>
      'Pomoć odabere dvije karte trojke, ali tada se vrijeme ne bilježi.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count krugova',
      few: '$count kruga',
      one: '$count krug',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trokuta',
      few: '$count trokuta',
      one: '$count trokut',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kvadrata',
      few: '$count kvadrata',
      one: '$count kvadrat',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'plavo';

  @override
  String get g90Amber => 'jantarno';

  @override
  String get g90Pink => 'roza';

  @override
  String get g90Solid => 'puno';

  @override
  String get g90Striped => 'prugasto';

  @override
  String get g90Outlined => 'samo obrub';

  @override
  String get g90FeatCount => 'broj';

  @override
  String get g90FeatColour => 'boja';

  @override
  String get g90FeatShape => 'oblik';

  @override
  String get g90FeatFill => 'ispuna';

  @override
  String g90NotTriple(Object features) {
    return 'Nije trojka — ni sve isto ni sve različito: $features.';
  }

  @override
  String get g90Triple => 'Trojka!';

  @override
  String get g90CardsAdded => 'Nema trojke na stolu — dodane su 3 karte.';

  @override
  String get g90HintPicked => 'Odabrane su dvije karte trojke — nađi treću.';

  @override
  String g90DeckCleared(Object time) {
    return 'Špil očišćen za $time';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trojki',
      few: '$count trojke',
      one: '$count trojka',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count promašaja',
      few: '$count promašaja',
      one: '$count promašaj',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'Špil: $deck  ·  Promašaji: $misses';
  }

  @override
  String get g90TapThree => 'Dodirni tri karte koje čine trojku.';

  @override
  String g90Card(Object number) {
    return 'Karta $number';
  }

  @override
  String get commonPicked => 'uzeto';

  @override
  String get g93Objective => 'Otkrij pravilo iza pet brojeva i reci šesti.';

  @override
  String get g93Rule1 =>
      'Upiši odgovor na tipkovnici i pritisni Provjeri. Imaš dva pokušaja.';

  @override
  String get g93Rule2 =>
      'Svako pitanje ima točno jedan odgovor među 50 vrsta nizova koje igra poznaje; pravilo se prikaže nakon toga.';

  @override
  String get g93Rule3 =>
      'Točni odgovori zaredom grade niz. Krivi odgovor, odustajanje ili preskakanje prekidaju ga; točan odgovor uz pomoć ga čuva, ali ne povećava.';

  @override
  String get g93Tip1 =>
      'Gledaj razlike među brojevima. Ako se razlike mijenjaju, gledaj razlike među razlikama.';

  @override
  String get g93Tip2 =>
      'Ako brojevi jako brzo rastu, probaj svaki podijeliti s prethodnim.';

  @override
  String get g93Tip3 => 'Pomoć pokazuje razlike.';

  @override
  String g93NotValue(Object value) {
    return 'Nije $value — još jedan pokušaj.';
  }

  @override
  String get g93Tries => 'Pokušaji';

  @override
  String g93SeqLabel(Object terms) {
    return 'Niz $terms, što slijedi?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'Tvoj odgovor $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'Razlike: $gaps';
  }

  @override
  String get g93NextSequence => 'Sljedeći niz';

  @override
  String get g93GiveUp => 'Odustani';

  @override
  String get g93RightHint => 'Točno — uz pomoć.';

  @override
  String g93AnswerIs(Object answer) {
    return 'Odgovor je $answer.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'Svaki put dodaj $a.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'Svaki put oduzmi $a.';
  }

  @override
  String get g93SeqDoubleEach => 'Svaki put udvostruči.';

  @override
  String get g93SeqTriple => 'Svaki put množi s 3.';

  @override
  String get g93SeqTimesTen => 'Svaki put množi s 10.';

  @override
  String get g93SeqHalve => 'Svaki put prepolovi.';

  @override
  String get g93SeqSquares => 'Kvadrati: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'Naizmjence dodaj $a pa $b.';
  }

  @override
  String get g93SeqEachTwice => 'Svaki broj dvaput, redom naviše.';

  @override
  String get g93SeqTriangles => 'Trokutni brojevi: svaki put dodaj jedan više.';

  @override
  String get g93SeqCubes => 'Kubovi: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'Zbroji dva prethodna broja.';

  @override
  String get g93SeqTimesFour => 'Svaki put množi s 4.';

  @override
  String get g93SeqTimesFive => 'Svaki put množi s 5.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return 'Dodaj $a, pa $b, pa $c: korak raste za 1.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return 'Dodaj $a, pa $b, pa $c: korak raste za $k.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'Kvadrati plus $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'Kvadrati minus 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'Udvostruči pa dodaj $a.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'Udvostruči pa oduzmi $a.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return 'Pomnoži s 3 pa oduzmi $a.';
  }

  @override
  String get g93SeqPrimes => 'Prosti brojevi.';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2, 2 × 3, 3 × 4 i tako dalje.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return 'Dodaj $a, pa $b, pa $c: korak se udvostručuje.';
  }

  @override
  String get g93SeqOddSquares => 'Kvadrati neparnih brojeva.';

  @override
  String get g93SeqSquaresDown => 'Kvadrati, redom unatrag.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'Naizmjence dodaj $a pa oduzmi $b.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'Dva niza se izmjenjuju: jedan dodaje $a, drugi $b.';
  }

  @override
  String get g93SeqPowersMinusOne =>
      'Za jedan manje od 2, 4, 8, 16 i tako dalje.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'Naizmjence udvostruči pa dodaj $a.';
  }

  @override
  String get g93SeqTimesOneMore => 'Pomnoži s 2, pa s 3, pa s 4 i tako dalje.';

  @override
  String get g93SeqAddThreeBefore => 'Zbroji tri prethodna broja.';

  @override
  String get g93SeqDoubleAddBefore =>
      'Udvostruči zadnji broj i dodaj onaj prije.';

  @override
  String get g93SeqStepsSquares => 'Dodaj 1, pa 4, pa 9, pa 16: kvadrati.';

  @override
  String get g93SeqStepsPrimes => 'Dodaj 2, pa 3, pa 5, pa 7: prosti brojevi.';

  @override
  String get g93SeqTetrahedral => 'Redom dodaj trokutne brojeve 1, 3, 6, 10 …';

  @override
  String get g93SeqCubesPlusOne => 'Kubovi plus 1.';

  @override
  String get g93SeqCentredSquares => 'Dodaj 4, pa 8, pa 12: korak raste za 4.';

  @override
  String get g93SeqPowersPlusN => '2ⁿ + n: potencija broja dva plus mjesto.';

  @override
  String get g93SeqCollatz =>
      'Paran broj prepolovi; neparan pomnoži s 3 i dodaj 1.';

  @override
  String get g93SeqAddDigits => 'Broju dodaj njegove znamenke.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'Na kraj dopiši još jedan $a.';
  }

  @override
  String get g93SeqNextDigit => 'Na kraj dopiši sljedeću znamenku.';

  @override
  String get g93SeqTimesMinusTwo => 'Svaki put množi s −2.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return 'Oduzmi $a, pa $b, pa $c: svaki put jedan više.';
  }

  @override
  String get g93SeqDivideThree => 'Svaki put dijeli s 3.';

  @override
  String get g93SeqTimesTwoThree => 'Naizmjence množi s 2 pa s 3.';

  @override
  String get g93SeqPrimeSquares => 'Kvadrati prostih brojeva.';

  @override
  String get g93SeqSumBefore => 'Svaki je broj zbroj svih prethodnih.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'Naizmjence dodaj $a pa udvostruči.';
  }

  @override
  String get commonOpAdd => 'Zbroji';

  @override
  String get commonOpSubtract => 'Oduzmi';

  @override
  String get commonOpMultiply => 'Pomnoži';

  @override
  String get commonOpDivide => 'Podijeli';

  @override
  String commonPlace(Object number) {
    return 'Stavi $number';
  }

  @override
  String get commonUsed => 'iskorišteno';

  @override
  String commonMadeFrom(Object expression) {
    return 'dobiveno iz $expression';
  }

  @override
  String get commonRound => 'Runda';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bodova',
      few: '$count boda',
      one: '$count bod',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'Sljedeća runda';

  @override
  String get commonRight => 'Točno!';

  @override
  String get commonMinus => 'Minus';

  @override
  String get commonLives => 'Životi';

  @override
  String get commonOutOfLives => 'Nema više života';

  @override
  String commonRightCount(Object count) {
    return 'Točnih: $count';
  }

  @override
  String get commonNewRun => 'Novi pokušaj';

  @override
  String get commonYourPick => 'tvoj odabir';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekundi',
      few: '$count sekunde',
      one: '$count sekunda',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'Upotrijebi sva četiri broja, svaki jednom, uz + − × ÷ i dobij 24.';

  @override
  String get g91Rule1 =>
      'Dodirni broj, radnju pa drugi broj: ta dva postaju rezultat, na mjestu drugog broja.';

  @override
  String get g91Rule2 =>
      'Nastavi dok ne ostane jedan broj. Ako je 24, pobjeđuješ.';

  @override
  String get g91Rule3 => 'Dijeljenje je točno — razlomci poput 8/3 se čuvaju.';

  @override
  String get g91Rule4 =>
      'Poništi vraća korak. Svako se dijeljenje brojeva može riješiti.';

  @override
  String get g91Rule5 =>
      'Rješavaj zadatke zaredom za niz. Pomoć, odgovor ili preskakanje prekidaju niz.';

  @override
  String get g91Tip1 =>
      'Traži dva broja koja zajedno daju 24 — 3 i 8, 4 i 6, 2 i 12 — i probaj jedan sastaviti od ostalih.';

  @override
  String get g91Tip2 =>
      'Teški zadaci trebaju razlomak usput ili imaju vrlo malo rješenja.';

  @override
  String get g91DivZero => 'Ne može se dijeliti s nulom.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'To daje $value, ne 24 — poništi i pokušaj ponovno.';
  }

  @override
  String get g91NoLonger =>
      'Od ovih se brojeva više ne može dobiti 24 — poništi.';

  @override
  String g91NextStep(Object step) {
    return 'Sljedeći korak: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression — uz pomoć';
  }

  @override
  String get g91NextDeal => 'Novi zadatak';

  @override
  String get g91OneAnswer => 'Jedno rješenje';

  @override
  String get g91TapNumber => 'Dodirni broj.';

  @override
  String get g91NowOperation => 'Sada radnja — ili drugi broj.';

  @override
  String get g91NowSecond => 'Sada drugi broj.';

  @override
  String get g91Answer => 'Rješenje';

  @override
  String get g92Objective =>
      'Spoji šest brojeva uz + − × ÷ da dođeš što bliže cilju.';

  @override
  String get g92Rule2 =>
      'Svaki korak mora dati cijeli broj veći od nule. Ne moraš iskoristiti sve brojeve.';

  @override
  String get g92Rule3 =>
      'Pogodiš li cilj, runda završava. Inače pritisni Gotovo: računa se najbliži broj.';

  @override
  String get g92Rule4 =>
      'Točan pogodak nosi 10 bodova, do 5 razlike 7, do 10 razlike 5. Igra ima pet rundi; svaki se cilj može točno dobiti.';

  @override
  String get g92Tip1 =>
      'Najprije se velikim brojevima približi cilju, a razliku popravi malima.';

  @override
  String get g92Tip2 =>
      'Obično pomaže množenje malim brojem i zatim zbrajanje ili oduzimanje drugog.';

  @override
  String get g92SubOrder =>
      'Oduzmi manji od većeg — rezultati ostaju veći od nule.';

  @override
  String get g92NotExact => 'To se ne dijeli bez ostatka.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'Točno! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'Najbliže: $value, razlika $off. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'Jedan način: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'Runde: $scores (od $max)';
  }

  @override
  String get g92Dealing => 'Dijelim…';

  @override
  String g92TargetLabel(Object target) {
    return 'Cilj $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'Zasad najbliže: $value (razlika $off).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gotovo — $count bodova',
      few: 'Gotovo — $count boda',
      one: 'Gotovo — $count bod',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective => 'Nađi jednu od pet stavki koja ne pripada.';

  @override
  String get g94Rule1 =>
      'Četiri stavke imaju nešto zajedničko — oblik, boju, vrstu broja ili skupinu riječi. Dodirni petu.';

  @override
  String get g94Rule2 =>
      'Svaka runda ima točno jedan odgovor; nakon odabira prikaže se razlog.';

  @override
  String get g94Rule3 =>
      'Pokušaj ima 100 rundi i 3 života. Krivi odabir košta život.';

  @override
  String get g94Rule4 =>
      'Runde postaju teže: oblici se razlikuju na više načina, brojevi slijede suptilnija pravila, a riječi dolaze iz bližih skupina.';

  @override
  String get g94Tip1 =>
      'Provjeri svako obilježje redom: kod oblika oblik, boju, ispunu i veličinu.';

  @override
  String get g94Tip2 =>
      'Kod brojeva probaj parne i neparne, višekratnike, kvadrate i proste.';

  @override
  String g94AllRounds(Object count) {
    return 'Svih $count rundi!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'Ostao bez života u rundi $round';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return 'Runda $round od $total: što ne pripada?';
  }

  @override
  String get g94TapOdd => 'Dodirni uljeza.';

  @override
  String g94RightReason(Object reason) {
    return 'Točno! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'Nije to. $reason';
  }

  @override
  String g94Item(Object number) {
    return 'Stavka $number';
  }

  @override
  String get g94TheOdd => 'uljez';

  @override
  String get g95Objective =>
      'Pogledaj uzorak nacrtan na točkama pa ga nacrtaj ponovno.';

  @override
  String get g95Rule1 => 'Uzorak se crta crtu po crtu, a zatim sakrije.';

  @override
  String get g95Rule2 =>
      'Nacrtaj ga jednim potezom prsta — ili dodiruj točke redom. Crta koja prijeđe preko neiskorištene točke uključuje je, kao kod zaključavanja mobitela.';

  @override
  String get g95Rule3 =>
      'Podigni prst za provjeru. Uzorci počinju s 4 točke i rastu za jednu nakon svaka dva točna, do 9.';

  @override
  String get g95Rule4 =>
      'Imaš 3 života. Krivi uzorak košta jedan i pokaže točan.';

  @override
  String get g95Tip1 =>
      'Izgovori oblik sebi: „dolje, preko, gore po dijagonali”.';

  @override
  String get g95Tip2 => 'Pazi gdje počinje — prva je točka zaokružena.';

  @override
  String get g95Watch => 'Gledaj…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sada ga nacrtaj — $count točaka.',
      few: 'Sada ga nacrtaj — $count točke.',
      one: 'Sada ga nacrtaj — $count točka.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return 'Točaka: $drawn od $total.';
  }

  @override
  String get g95NotQuite => 'Ne sasvim — točan uzorak je zelen.';

  @override
  String get g95ClearDrawing => 'Obriši moj crtež';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count točnih uzoraka',
      few: '$count točna uzorka',
      one: '$count točan uzorak',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return 'Uzorak, točaka: $count';
  }

  @override
  String get g95NextPattern => 'Sljedeći uzorak';

  @override
  String g95Drawn(Object order) {
    return 'nacrtano $order';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'uzorak $order';
  }

  @override
  String get g96Objective =>
      'Nađi opciju koja je okrenuti oblik — ne zrcaljeni.';

  @override
  String get g96Rule1 =>
      'Jedna opcija je oblik okrenut za četvrtinu, pola ili tri četvrtine. Ostale su njegov zrcalni lik ili oblik s jednim pomaknutim poljem.';

  @override
  String g96Rule2(Object seconds) {
    return 'Svaka runda traje sekundi: $seconds. Točan odabir nosi 10 bodova i po jedan za svaku preostalu sekundu.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'Pokušaj ima rundi: $rounds; oblici putem rastu.';
  }

  @override
  String get g96Tip1 => 'Odaberi jedan kraj oblika i prati ga uokolo.';

  @override
  String get g96Tip2 =>
      'Zrcalni se lik okretanjem nikad ne može poklopiti — pazi na kojoj je strani izbočina.';

  @override
  String get g96QuarterCw => 'četvrtina okreta udesno';

  @override
  String get g96HalfTurn => 'pola okreta';

  @override
  String get g96QuarterCcw => 'četvrtina okreta ulijevo';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'Vrijeme! Opcija $option bila je $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'Točno — $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'Nije ta. Opcija $option bila je $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return 'Točnih: $right od $total';
  }

  @override
  String g96Shape(Object shape) {
    return 'Oblik: $shape';
  }

  @override
  String get g96Which => 'Koji je okrenut, a ne zrcaljen?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Preostalo vrijeme, $count sekundi',
      few: 'Preostalo vrijeme, $count sekunde',
      one: 'Preostalo vrijeme, $count sekunda',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'Opcija $number';
  }

  @override
  String get g96TheTurned => 'okrenuti oblik';

  @override
  String get g97Objective =>
      'Dodirni naziv boje kojom je riječ ispisana — ne samu riječ.';

  @override
  String get g97Rule1 => 'PLAVA ispisano crvenom bojom: dodirni CRVENA.';

  @override
  String get g97Rule2 =>
      'Ponekad riječ odgovara svojoj boji, pa je ne možeš samo izbjegavati.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'Imaš sekundi: $seconds. Svaki krivi odgovor oduzima $penalty s i prekida niz.';
  }

  @override
  String get g97Rule4 =>
      'Na kraju vidiš svoj Stroopov učinak: koliko ti je duže trebalo kad se riječ i boja nisu slagale.';

  @override
  String get g97Tip1 => 'Gledaj boju, ne slova — malo zamuti pogled.';

  @override
  String get g97Tip2 =>
      'Točnost je važna: greška košta više vremena od pažljivog odgovora.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes grešaka, najdulji niz $streak.',
      few: '$mistakes greške, najdulji niz $streak.',
      one: '$mistakes greška, najdulji niz $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'Neslaganje riječi i boje usporilo te za $ms ms';
  }

  @override
  String g97Faster(Object ms) {
    return 'Kod neslaganja si bio brži za $ms ms';
  }

  @override
  String g97Effect(Object effect, Object summary) {
    return '$effect. $summary';
  }

  @override
  String g97SecondsShort(Object count) {
    return '$count s';
  }

  @override
  String get g97NameInk => 'Reci BOJU slova,\nne riječ.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'Riječ $word, boja slova: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'Točno — niz $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'Krivo — −$penalty s';
  }

  @override
  String get g98Objective => 'Dodirni čim ploča pozeleni.';

  @override
  String get g98Rule1 =>
      'Dodirni ploču za početak. Čekaj dok je tamna — čekanje je nasumično.';

  @override
  String get g98Rule2 => 'Kad pozeleni, dodirni što brže možeš.';

  @override
  String g98Rule3(Object ms) {
    return 'Dodir prije zelenog, ili unutar $ms ms od njega (brže nego što itko može reagirati, dakle nagađanje), lažni je start: runda se ponavlja.';
  }

  @override
  String get g98Rule4 => 'Deset rundi; rezultat je prosjek.';

  @override
  String get g98Tip1 => 'Drži prst tik iznad ploče.';

  @override
  String get g98Tip2 => 'Gledaj ploču, a ne prst.';

  @override
  String get g98TapToStart => 'Dodirni za početak';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rundi',
      few: '$count runde',
      one: '$count runda',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'DODIRNI!';

  @override
  String get g98WaitGreen => 'Čekaj zeleno…';

  @override
  String g98RoundOf(Object round, Object total) {
    return 'Runda $round od $total';
  }

  @override
  String get g98TooSoon => 'Prerano!';

  @override
  String g98TryAgain(Object round) {
    return 'Dodirni i ponovi rundu $round';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms ms';
  }

  @override
  String g98TapForRound(Object round) {
    return 'Dodirni za rundu $round';
  }

  @override
  String g98AverageOf(Object count) {
    return 'Prosjek od $count';
  }

  @override
  String get g98AvgMs => 'Prosj.ms';

  @override
  String get g98BestMs => 'Rekord ms';

  @override
  String g98AverageMs(Object ms) {
    return 'Prosjek $ms ms';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'Najbrže $fastest ms, najsporije $slowest ms';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lažnih startova',
      few: '$count lažna starta',
      one: '$count lažni start',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective => 'Dovedi kuglicu do cilja a da ne upadne u rupu.';

  @override
  String get g100Rule1 =>
      'Povuci prstom ili koristi strelice da nagneš ploču. Kuglica se kotrlja dok je zid ne zaustavi.';

  @override
  String get g100Rule2 =>
      'Kad prijeđe preko cilja, upada u njega: razina riješena.';

  @override
  String get g100Rule3 =>
      'Kad prijeđe preko rupe, upada i vraća se na početak.';

  @override
  String g100Rule4(Object levels) {
    return 'Svaka razina pokazuje par, najmanji broj poteza. Riješi razinu da otvoriš sljedeću; ukupno ih je $levels.';
  }

  @override
  String get g100Tip1 =>
      'Razmišljaj unatrag: koji bi zidovi zaustavili kuglicu u liniji s ciljem?';

  @override
  String get g100Tip2 =>
      'Pomoć pokazuje prvi potez najkraćeg puta od mjesta kuglice.';

  @override
  String get g100IntoHole => 'U rupu — natrag na početak.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Razina $level: $moves poteza',
      few: 'Razina $level: $moves poteza',
      one: 'Razina $level: $moves potez',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'To je par!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'Razina $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rupa',
      few: '$count rupe',
      one: '$count rupa',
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
    return 'Kuglica u redu $ballRow, stupcu $ballCol; cilj u redu $goalRow, stupcu $goalCol';
  }

  @override
  String g100Try(Object direction) {
    return 'Probaj $direction.';
  }

  @override
  String get g100Swipe => 'Povuci da nagneš ploču.';

  @override
  String g100Tilt(Object direction) {
    return 'Nagni $direction';
  }

  @override
  String get g94OthersCircles => 'Ostali su svi krugovi.';

  @override
  String get g94OthersTriangles => 'Ostali su svi trokuti.';

  @override
  String get g94OthersSquares => 'Ostali su svi kvadrati.';

  @override
  String get g94OthersPentagons => 'Ostali su svi peterokuti.';

  @override
  String get g94OthersStars => 'Ostale su sve zvijezde.';

  @override
  String get g94OthersBlue => 'Ostali su svi plavi.';

  @override
  String get g94OthersAmber => 'Ostali su svi jantarni.';

  @override
  String get g94OthersGreen => 'Ostali su svi zeleni.';

  @override
  String get g94OthersRed => 'Ostali su svi crveni.';

  @override
  String get g94OthersSolid => 'Ostali su svi puni.';

  @override
  String get g94OthersOutlined => 'Ostali su svi samo obrubljeni.';

  @override
  String get g94OthersLarge => 'Ostali su svi veliki.';

  @override
  String get g94OthersSmall => 'Ostali su svi mali.';

  @override
  String get g94OthersEven => 'Ostali su svi parni.';

  @override
  String get g94OthersOdd => 'Ostali su svi neparni.';

  @override
  String g94OthersMultiple(Object n) {
    return 'Ostali su svi višekratnici broja $n.';
  }

  @override
  String get g94OthersTwoDigit => 'Ostali su svi dvoznamenkasti.';

  @override
  String get g94OthersSquareNumbers => 'Ostali su svi kvadrati brojeva.';

  @override
  String get g94OthersPrime => 'Ostali su svi prosti brojevi.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'Ostalima je zbroj znamenaka $n.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'Ostalo je sve voće — $word nije.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'Ostalo je sve povrće — $word nije.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'Ostalo su sve boje — $word nije.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'Ostali su svi sisavci — $word nije.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'Ostale su sve ptice — $word nije.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'Ostale su sve ribe — $word nije.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'Ostali su svi planeti — $word nije.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'Ostali su svi metali — $word nije.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'Ostala su sve glazbala — $word nije.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'Ostali su svi dani u tjednu — $word nije.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'Ostali su svi mjeseci — $word nije.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'Ostali su svi dijelovi tijela — $word nije.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'Ostalo je sve namještaj — $word nije.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'Ostali su svi alati — $word nije.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'Ostala su sva vozila — $word nije.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'Ostala su sva stabla — $word nije.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'Ostali su svi sportovi — $word nije.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'Ostale su sve vremenske pojave — $word nije.';
  }

  @override
  String g94ShapeDescription(
    Object size,
    Object fill,
    Object colour,
    Object shape,
  ) {
    return '$size $fill $colour figura: $shape';
  }

  @override
  String get g94Circle => 'krug';

  @override
  String get g94Triangle => 'trokut';

  @override
  String get g94Square => 'kvadrat';

  @override
  String get g94Pentagon => 'peterokut';

  @override
  String get g94Star => 'zvijezda';

  @override
  String get g94DescBlue => 'plava';

  @override
  String get g94DescAmber => 'jantarna';

  @override
  String get g94DescGreen => 'zelena';

  @override
  String get g94DescRed => 'crvena';

  @override
  String get g94DescSolid => 'puna';

  @override
  String get g94DescOutlined => 'obrubljena';

  @override
  String get g94DescLarge => 'velika';

  @override
  String get g94DescSmall => 'mala';

  @override
  String get g99Objective =>
      'Svako slovo poslovice zamijenjeno je drugim. Otkrij koje je koje.';

  @override
  String get g99Rule1 =>
      'Svako slovo stoji za jedno drugo, isto posvuda, i nikad za samo sebe.';

  @override
  String get g99Rule2 =>
      'Dodirni slovo u zagonetki, a zatim slovo za koje misliš da stoji. Svi se primjerci mijenjaju zajedno.';

  @override
  String get g99Rule3 =>
      'Zelena slova su zadana i ne mogu se mijenjati. Slovo koje si upotrijebio dvaput postaje crveno.';

  @override
  String get g99Rule4 => 'Riješi bez pomoći da postaviš najbolje vrijeme.';

  @override
  String get g99Tip1 =>
      'Riječi od jednog slova su A ili I. THE je najčešća riječ od tri slova.';

  @override
  String get g99Tip2 => 'Slovo koje se najčešće javlja obično je E, T ili A.';

  @override
  String get g99ClearLetters => 'Obriši moja slova';

  @override
  String g99CrackedIn(Object time) {
    return 'Razbijeno za $time';
  }

  @override
  String get g99NewCipher => 'Nova šifra';

  @override
  String get g99AllPlacedWrong => 'Sva su slova stavljena, ali neka su kriva.';

  @override
  String get g99RedTwice => 'Crveno slovo stoji za dva različita.';

  @override
  String get g99TapLetter => 'Dodirni slovo u zagonetki.';

  @override
  String g99PickFor(Object letter) {
    return 'Sada odaberi za što stoji $letter.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'Šifra $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'čita se $letter';
  }

  @override
  String get g99Unknown => 'nepoznato';

  @override
  String get g99Clue => 'zadano';

  @override
  String get g99UsedTwice => 'dvaput upotrijebljeno';

  @override
  String get g21Objective =>
      'Popuni sva bijela polja tako da vodoravni i okomiti odgovori odgovaraju tragovima.';

  @override
  String get g21Rule1 =>
      'Dodirni polje da ga odabereš; dodirni ponovno za vodoravno/okomito.';

  @override
  String get g21Rule2 => 'Piši tipkovnicom ispod.';

  @override
  String get g21Rule3 => 'Istaknuti trag je onaj na koji odgovaraš.';

  @override
  String get g21Rule4 => 'Provjera označi kriva slova crvenom bojom.';

  @override
  String get g21Tip1 =>
      'Počni s odgovorima u koje si siguran; križanja će učiniti ostalo.';

  @override
  String get g21Tip2 =>
      'Pouzdano slovo na križanju isključuje većinu mogućnosti.';

  @override
  String get g21ChoosePuzzle => 'Odaberi zagonetku';

  @override
  String get g21CheckLetters => 'Provjeri slova';

  @override
  String get g21RevealAnswer => 'Otkrij ovaj odgovor';

  @override
  String g21PuzzleComplete(Object name) {
    return '„$name” riješeno';
  }

  @override
  String get g21Across => 'Vodoravno';

  @override
  String get g21Down => 'Okomito';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction — $clue';
  }

  @override
  String get g21Blocked => 'zatvoreno';

  @override
  String g21ClueNumber(Object number) {
    return 'trag $number';
  }

  @override
  String get g21Wrong => 'krivo';

  @override
  String g21Key(Object letter) {
    return 'Tipka $letter';
  }

  @override
  String get settingsRate => 'Ocijeni Gamez';

  @override
  String get settingsRateSubtitle => 'Ostavi ocjenu ili recenziju u trgovini.';

  @override
  String get storeCouldNotOpen =>
      'Stranicu trgovine trenutačno nije moguće otvoriti.';

  @override
  String get updateTitle => 'Dostupno je ažuriranje';

  @override
  String get updateBody =>
      'Izašla je nova verzija aplikacije Gamez. Tvoji rezultati i napredak ostaju kakvi jesu.';

  @override
  String get updateNow => 'Ažuriraj sada';

  @override
  String get updateLater => 'Kasnije';

  @override
  String get updateRequiredTitle => 'Potrebno je ažuriranje';

  @override
  String get updateRequiredBody =>
      'Ova verzija aplikacije Gamez više nije podržana. Ažuriraj je za nastavak igranja. Tvoji rezultati i napredak ostaju kakvi jesu.';
}
