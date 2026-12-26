// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline =>
      '100 logických her. Vyber si jednu a překonej svůj rekord!';

  @override
  String get homeSearchHint => 'Hledat hry…';

  @override
  String get homeNoResults => 'Žádné hry nenalezeny.';

  @override
  String get homeCategoryAll => 'Vše';

  @override
  String get settingsTitle => 'Nastavení';

  @override
  String get settingsSectionLook => 'Vzhled';

  @override
  String get settingsColors => 'Barvy';

  @override
  String get paletteNamePow => 'Pow';

  @override
  String get paletteNameJungle => 'Džungle';

  @override
  String get paletteNamePopArt => 'Pop art';

  @override
  String get settingsTheme => 'Motiv';

  @override
  String get settingsThemeLight => 'Světlý';

  @override
  String get settingsThemeDark => 'Tmavý';

  @override
  String get settingsThemeSystem => 'Systémový';

  @override
  String get settingsTextSize => 'Velikost textu';

  @override
  String get settingsTextSizeStandard => 'Běžná';

  @override
  String get settingsTextSizeLarge => 'Velká';

  @override
  String get settingsTextSizeLarger => 'Větší';

  @override
  String get settingsLanguage => 'Jazyk';

  @override
  String get settingsLanguageDevice => 'Jazyk zařízení';

  @override
  String get settingsSectionSound => 'Zvuk a vibrace';

  @override
  String get settingsSounds => 'Zvuky';

  @override
  String get settingsSoundsSubtitle =>
      'Komiksové zvukové efekty při tazích, výhrách a chybách.';

  @override
  String get settingsVibration => 'Vibrace';

  @override
  String get settingsVibrationSubtitle =>
      'Lehké zavibrování při tazích, výhrách a chybách.';

  @override
  String get settingsMotion => 'Pohyb';

  @override
  String get settingsMotionOff =>
      'Animace jsou vypnuté podle nastavení omezení pohybu ve tvém zařízení.';

  @override
  String get settingsMotionOn =>
      'Hry jsou animované. Animace vypneš zapnutím omezení pohybu v nastavení zařízení.';

  @override
  String get settingsSectionSupport => 'Podpora a informace';

  @override
  String get settingsAbout => 'O aplikaci';

  @override
  String get settingsLicenses => 'Licence';

  @override
  String get settingsAboutBlurb =>
      '100 logických her nakreslených jako komiks.';

  @override
  String get feedbackProblemTitle => 'Nahlásit problém';

  @override
  String get feedbackIdeaTitle => 'Navrhnout funkci';

  @override
  String get feedbackOtherTitle => 'Poslat názor';

  @override
  String get feedbackProblemSubtitle => 'Něco je rozbité, špatně nebo matoucí';

  @override
  String get feedbackIdeaSubtitle =>
      'Nápad, díky kterému bude Gamez zábavnější';

  @override
  String get feedbackOtherSubtitle => 'Cokoli dalšího, co bychom měli vědět';

  @override
  String get feedbackProblemChip => 'Problém';

  @override
  String get feedbackIdeaChip => 'Nápad';

  @override
  String get feedbackOtherChip => 'Názor';

  @override
  String get feedbackCouldNotOpen =>
      'Web se nepodařilo otevřít. Zkopíruj svou zprávu a vlož ji na ikompoz.com/contact.';

  @override
  String get feedbackCopiedPasteIt =>
      'Zkopírováno. Vlož to na ikompoz.com/contact.';

  @override
  String get feedbackCopyMessage => 'Kopírovat zprávu';

  @override
  String get feedbackContinue => 'Pokračovat na ikompoz.com';

  @override
  String get feedbackProblemIntro =>
      'Napiš nám, co se pokazilo. Čteme každé hlášení a díky jasnému popisu chybu opravíme rychleji.';

  @override
  String get feedbackIdeaIntro =>
      'Co by pro tebe Gamez vylepšilo? Čteme každý nápad, ať jde o novou hru, novou úroveň nebo malou změnu.';

  @override
  String get feedbackOtherIntro =>
      'Co se ti líbí, co ne a co bys chtěl jinak. Čteme každou zprávu.';

  @override
  String get feedbackProblemHint =>
      'Jakou hru jsi hrál, co se stalo a co se mělo stát?';

  @override
  String get feedbackIdeaHint =>
      'Co bys chtěl hrát nebo dělat, ale zatím to nejde?';

  @override
  String get feedbackOtherHint => 'Tvoje zpráva';

  @override
  String feedbackMinLength(int count) {
    return 'Napiš alespoň $count znaků.';
  }

  @override
  String get feedbackPrivacyNote =>
      'Zpráva se otevře na našem webu, kde doplníš jméno a e-mail, abychom mohli odpovědět. Do samotné zprávy prosím nepiš osobní údaje.';

  @override
  String get feedbackIncludeDetails => 'Přiložit technické údaje';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'Pomůžou nám rychleji najít příčinu. Nic v nich tě neidentifikuje.';

  @override
  String get feedbackHideDetails => 'Skrýt údaje';

  @override
  String get feedbackSeeDetails => 'Zobrazit, co se odesílá';

  @override
  String get feedbackProblemThanks =>
      'Hlášení je vyplněné na našem webu. Doplň tam jméno a e-mail a klepni na Odeslat. Čteme každé a opravíme, co můžeme, co nejrychleji.';

  @override
  String get feedbackIdeaThanks =>
      'Nápad je vyplněný na našem webu. Doplň tam jméno a e-mail a klepni na Odeslat. Každý návrh čteme a zvažujeme ho, když plánujeme, co dál.';

  @override
  String get feedbackOtherThanks =>
      'Zpráva je vyplněná na našem webu. Doplň tam jméno a e-mail a klepni na Odeslat — čteme každou.';

  @override
  String get feedbackAlmostThere => 'Už skoro';

  @override
  String get feedbackYourReference => 'Tvoje reference';

  @override
  String get feedbackReferenceNote =>
      'Je v předmětu. Uveď ji, když nám k této zprávě budeš psát.';

  @override
  String get commonCopy => 'Kopírovat';

  @override
  String get commonCopied => 'Zkopírováno';

  @override
  String get commonDone => 'Hotovo';

  @override
  String get commonCancel => 'Zrušit';

  @override
  String get commonNewGame => 'Nová hra';

  @override
  String get gameRestartTitle => 'Začít novou hru?';

  @override
  String get gameRestartBody => 'Tvůj dosavadní postup se ztratí.';

  @override
  String get gameHowToPlay => 'Jak hrát';

  @override
  String get gameNewGameTooltip => 'Nová hra';

  @override
  String get gameNewPersonalBest => 'Nový osobní rekord!';

  @override
  String get howToPlayObjective => 'Cíl';

  @override
  String get howToPlayTips => 'Tipy';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'Sudoku';

  @override
  String get game03Name => 'Hledání min';

  @override
  String get game04Name => 'Had';

  @override
  String get game05Name => 'Padající kostky';

  @override
  String get game06Name => 'Patnáctka';

  @override
  String get game07Name => 'Čtyři v řadě';

  @override
  String get game08Name => 'Malované křížovky';

  @override
  String get game09Name => 'Hádej slovo';

  @override
  String get game10Name => 'Zhasni světla';

  @override
  String get game11Name => 'Lamač kódů';

  @override
  String get game12Name => 'Zaplav barvou';

  @override
  String get game13Name => 'Toky barev';

  @override
  String get game14Name => 'Sokoban';

  @override
  String get game15Name => 'Potrubí';

  @override
  String get game16Name => 'Ozvěna barev';

  @override
  String get game17Name => 'Pexeso';

  @override
  String get game18Name => 'Námořní bitva';

  @override
  String get game19Name => 'Šibenice';

  @override
  String get game20Name => 'Osmisměrka';

  @override
  String get game21Name => 'Mini křížovka';

  @override
  String get game22Name => 'Osmička';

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
  String get game28Name => 'Stany';

  @override
  String get game29Name => 'Nonogramové řezy';

  @override
  String get game30Name => 'Matematické klece';

  @override
  String get game31Name => 'Algebrogramy';

  @override
  String get game32Name => 'Magický čtverec';

  @override
  String get game33Name => 'Logická hradla';

  @override
  String get game34Name => 'Nim';

  @override
  String get game35Name => 'Čtverečky';

  @override
  String get game36Name => 'Piškvorky';

  @override
  String get game37Name => 'Gomoku';

  @override
  String get game38Name => 'Reversi';

  @override
  String get game39Name => 'Šachové úlohy';

  @override
  String get game40Name => 'Dáma';

  @override
  String get game41Name => 'Mahjong solitaire';

  @override
  String get game42Name => 'Pasiáns Klondike';

  @override
  String get game43Name => 'FreeCell';

  @override
  String get game44Name => 'Pasiáns Pavouk';

  @override
  String get game45Name => 'Mancala';

  @override
  String get game46Name => 'Hanojské věže';

  @override
  String get game47Name => 'Bludiště';

  @override
  String get game48Name => 'Nejkratší cesta';

  @override
  String get game49Name => 'Mosty';

  @override
  String get game50Name => 'Binární hlavolam';

  @override
  String get game51Name => 'Einsteinova hádanka';

  @override
  String get game52Name => 'Hvězdná bitva';

  @override
  String get game53Name => 'Teploměry';

  @override
  String get game54Name => 'Binairo';

  @override
  String get game55Name => 'Mrakodrapy';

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
  String get game61Name => 'Galaxie';

  @override
  String get game62Name => 'Jin a jang';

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
  String get game68Name => 'Blokové puzzle';

  @override
  String get game69Name => 'Tangram';

  @override
  String get game70Name => 'Pentomino';

  @override
  String get game71Name => 'Třídění barev';

  @override
  String get game72Name => 'Třídění vody';

  @override
  String get game73Name => 'Třídění kuliček';

  @override
  String get game74Name => 'Kolíčkový solitér';

  @override
  String get game75Name => 'Diamantové kolíky';

  @override
  String get game76Name => 'Dopravní zácpa';

  @override
  String get game77Name => 'Útěk bloků';

  @override
  String get game78Name => 'Parkovací chaos';

  @override
  String get game79Name => 'Logické puzzle';

  @override
  String get game80Name => 'Zrcadlové bludiště';

  @override
  String get game81Name => 'Laserová krabice';

  @override
  String get game82Name => 'Číselný kříž';

  @override
  String get game83Name => 'Puzzle sudoku';

  @override
  String get game84Name => 'Šípkové sudoku';

  @override
  String get game85Name => 'Killer sudoku';

  @override
  String get game86Name => 'N dam';

  @override
  String get game87Name => 'Jezdcova procházka';

  @override
  String get game88Name => 'Obarvování map';

  @override
  String get game89Name => 'Eulerovský tah';

  @override
  String get game90Name => 'Trojice';

  @override
  String get game91Name => 'Hra 24';

  @override
  String get game92Name => 'Cílové číslo';

  @override
  String get game93Name => 'Hádej posloupnost';

  @override
  String get game94Name => 'Co nepatří';

  @override
  String get game95Name => 'Vzor na zámek';

  @override
  String get game96Name => 'Mentální rotace';

  @override
  String get game97Name => 'Stroopův test';

  @override
  String get game98Name => 'Reakční doba';

  @override
  String get game99Name => 'Luštitel šifer';

  @override
  String get game100Name => 'Kutálející se kulička';

  @override
  String get categoryArcade => 'Arkáda';

  @override
  String get categoryCard => 'Karty';

  @override
  String get categoryChess => 'Šachy';

  @override
  String get categoryCognitive => 'Kognitivní';

  @override
  String get categoryDeduction => 'Dedukce';

  @override
  String get categoryFitting => 'Skládání';

  @override
  String get categoryGraph => 'Grafy';

  @override
  String get categoryJumping => 'Skákání';

  @override
  String get categoryLogic => 'Logika';

  @override
  String get categoryMatching => 'Párování';

  @override
  String get categoryMath => 'Matematika';

  @override
  String get categoryMemory => 'Paměť';

  @override
  String get categoryNavigation => 'Navigace';

  @override
  String get categoryNumber => 'Čísla';

  @override
  String get categoryOptics => 'Optika';

  @override
  String get categoryPath => 'Cesty';

  @override
  String get categoryPattern => 'Vzory';

  @override
  String get categoryPuzzle => 'Hlavolam';

  @override
  String get categoryRotation => 'Otáčení';

  @override
  String get categorySliding => 'Posouvání';

  @override
  String get categorySorting => 'Třídění';

  @override
  String get categorySpatial => 'Prostorové';

  @override
  String get categoryStrategy => 'Strategie';

  @override
  String get categoryToggle => 'Přepínání';

  @override
  String get categoryTwoPlayer => 'Pro dva hráče';

  @override
  String get categoryWord => 'Slovní';

  @override
  String get game01Description => 'Spojuj dlaždice až do 2048.';

  @override
  String get game02Description =>
      'Doplň číslice 1–9 bez opakování v řádku, sloupci i bloku.';

  @override
  String get game03Description => 'Odkrývej pole a označuj miny.';

  @override
  String get game04Description => 'Jez, rosť a nenarážej do sebe.';

  @override
  String get game05Description => 'Skládej padající tetromina a maž řady.';

  @override
  String get game06Description => 'Seřaď dlaždice 1–15 posouváním.';

  @override
  String get game07Description => 'Vhazuj žetony a spoj 4 v řadě.';

  @override
  String get game08Description =>
      'Vybarvuj pole podle čísel u řádků a sloupců.';

  @override
  String get game09Description => 'Uhodni slovo o 5 písmenech na 6 pokusů.';

  @override
  String get game10Description => 'Přepínej světla, dokud všechna nezhasnou.';

  @override
  String get game11Description => 'Uhodni tajný kód ze 4 barev.';

  @override
  String get game12Description => 'Volbou barev ovládni celou mřížku.';

  @override
  String get game13Description =>
      'Spoj stejnobarevné tečky a zaplň všechna pole.';

  @override
  String get game14Description => 'Dotlač bedny na cílová pole.';

  @override
  String get game15Description => 'Otáčej trubky a propoj zdroj s cílem.';

  @override
  String get game16Description => 'Opakuj stále delší řadu barev.';

  @override
  String get game17Description => 'Otáčej karty a hledej stejné dvojice.';

  @override
  String get game18Description => 'Potop nepřátelskou flotilu.';

  @override
  String get game19Description =>
      'Uhodni slovo dřív, než se nakreslí oběšenec.';

  @override
  String get game20Description => 'Najdi slova ukrytá v mřížce písmen.';

  @override
  String get game21Description => 'Vylušti křížovku 5×5.';

  @override
  String get game22Description => 'Seřaď 8 dlaždic posouváním.';

  @override
  String get game23Description =>
      'Doplň číslice, aby bloky daly zadaný součet.';

  @override
  String get game24Description => 'Vybarvuj pole, ať se čísla neopakují.';

  @override
  String get game25Description => 'Rozděl mřížku na ostrovy a moře.';

  @override
  String get game26Description =>
      'Nakresli jednu uzavřenou smyčku podle čísel.';

  @override
  String get game27Description =>
      'Rozmísti žárovky a osvětli všechna bílá pole.';

  @override
  String get game28Description => 'Postav stany ke stromům, ať se nedotýkají.';

  @override
  String get game29Description => 'Slož tvar ze tří pásových hlavolamů.';

  @override
  String get game30Description => 'Vyplň mřížku a splň výpočty v klecích.';

  @override
  String get game31Description =>
      'Rozlušti, která číslice je za kterým písmenem.';

  @override
  String get game32Description =>
      'Srovnej čísla tak, aby všechny linie daly stejný součet.';

  @override
  String get game33Description => 'Sleduj signály přes hradla AND/OR/NOT.';

  @override
  String get game34Description => 'Chytře odebírej předměty a vyhraj.';

  @override
  String get game35Description => 'Uzavírej čtverečky a sbírej body.';

  @override
  String get game36Description => 'Seřaď tři v řadě.';

  @override
  String get game37Description => 'Spoj jako první 5 v řadě na desce 15×15.';

  @override
  String get game38Description => 'Otáčej soupeřovy kameny a ovládni desku.';

  @override
  String get game39Description => 'Řeš úlohy na mat 1. a 2. tahem.';

  @override
  String get game40Description => 'Seber všechny soupeřovy kameny.';

  @override
  String get game41Description => 'Odebírej dvojice volných stejných kamenů.';

  @override
  String get game42Description => 'Postav čtyři barvy od esa po krále.';

  @override
  String get game43Description => 'Ukliď všechny karty přes čtyři volná pole.';

  @override
  String get game44Description => 'Skládej a odstraňuj celé barevné řady.';

  @override
  String get game45Description => 'Rozsévej kameny a plň svůj sklad.';

  @override
  String get game46Description => 'Přesuň sloupec disků na jiný kolík.';

  @override
  String get game47Description => 'Projdi náhodně vytvořeným bludištěm.';

  @override
  String get game48Description =>
      'Sleduj, jak BFS a A* hledají nejkratší cestu.';

  @override
  String get game49Description => 'Spoj ostrovy správným počtem mostů.';

  @override
  String get game50Description => 'Doplň 0 a 1 vyváženě a bez opakování.';

  @override
  String get game51Description => 'Zjisti z nápověd, komu patří ryba.';

  @override
  String get game52Description =>
      'Umísti 2 hvězdy do řádku, sloupce i oblasti.';

  @override
  String get game53Description => 'Naplň teploměry podle počtů v řadách.';

  @override
  String get game54Description => 'Binární hlavolam 6×6 s pravidly rovnováhy.';

  @override
  String get game55Description => 'Doplň výšky podle počtu viditelných budov.';

  @override
  String get game56Description => 'Doplň číslice podle znamének nerovnosti.';

  @override
  String get game57Description => 'Doplň po sobě jdoucí čísla, i šikmo.';

  @override
  String get game58Description => 'Doplň po sobě jdoucí čísla vedle sebe.';

  @override
  String get game59Description => 'Výpočty v klecích bez opakování číslic.';

  @override
  String get game60Description =>
      'Vyplň oblasti 1–N, stejné číslice se nedotýkají.';

  @override
  String get game61Description => 'Vytvoř kolem teček souměrné oblasti.';

  @override
  String get game62Description =>
      'Vybarvi pole tak, aby barvy zůstaly spojené.';

  @override
  String get game63Description => 'Najdi skryté domino v mřížce čísel.';

  @override
  String get game64Description =>
      'Nakresli smyčku podle bílých a černých koleček.';

  @override
  String get game65Description =>
      'Stínuj pole, ať voda teče; rohová čísla radí.';

  @override
  String get game66Description =>
      'Vybarvi obdélníkové ostrovy s číslem velikosti.';

  @override
  String get game67Description =>
      'Umísti trojúhelníky a vytvoř bílé obdélníky.';

  @override
  String get game68Description => 'Tahej dílky a plň řady na mřížce 10×10.';

  @override
  String get game69Description => 'Sestav 7 dílků do tvaru siluety.';

  @override
  String get game70Description => 'Poskládej všech 12 pentomin do obdélníku.';

  @override
  String get game71Description =>
      'Přelévej tekutinu a roztřiď zkumavky podle barev.';

  @override
  String get game72Description =>
      'Roztřiď zkumavky se 4 díly barevné tekutiny.';

  @override
  String get game73Description => 'Přesouvej kuličky a roztřiď je podle barev.';

  @override
  String get game74Description => 'Přeskakuj kolíky, až zbude jeden uprostřed.';

  @override
  String get game75Description =>
      'Kolíčkový solitér na desce tvaru kosočtverce.';

  @override
  String get game76Description => 'Uhni auty a pusť červené auto ze zácpy.';

  @override
  String get game77Description => 'Posouvej bloky a uvolni cestu k východu.';

  @override
  String get game78Description => 'Dostaň auta z parkoviště.';

  @override
  String get game79Description => 'Otáčej dílky, aby sousední hrany seděly.';

  @override
  String get game80Description => 'Stav zrcadla a naveď laser na cíle.';

  @override
  String get game81Description => 'Odhal skrytá zrcadla podle drah laseru.';

  @override
  String get game82Description => 'Škrtej čísla, ať sedí součty bez opakování.';

  @override
  String get game83Description => 'Sudoku s nepravidelnými oblastmi.';

  @override
  String get game84Description =>
      'Sudoku, kde číslice na šipce dávají kroužek.';

  @override
  String get game85Description => 'Sudoku se součty v klecích.';

  @override
  String get game86Description => 'Postav N dam, aby se neohrožovaly.';

  @override
  String get game87Description => 'Navštiv jezdcem každé pole právě jednou.';

  @override
  String get game88Description => 'Vybarvi mapu 4 barvami bez sousedních shod.';

  @override
  String get game89Description =>
      'Projdi všechny hrany jedním tahem, každou jednou.';

  @override
  String get game90Description =>
      'Najdi 3 karty se znaky všemi stejnými, nebo různými.';

  @override
  String get game91Description => 'Ze 4 čísel a početních operací udělej 24.';

  @override
  String get game92Description => 'Spoj 6 čísel a doraž na trojciferný cíl.';

  @override
  String get game93Description => 'Odhadni další člen číselné řady.';

  @override
  String get game94Description => 'Klepni na to, co do skupiny nepatří.';

  @override
  String get game95Description =>
      'Zapamatuj si vzor v mřížce teček a zopakuj ho.';

  @override
  String get game96Description => 'Urči správně otočený tvar.';

  @override
  String get game97Description => 'Klepni na barvu písma, ne na slovo.';

  @override
  String get game98Description => 'Klepni na záblesk co nejrychleji.';

  @override
  String get game99Description => 'Rozlušti věty zakódované záměnou písmen.';

  @override
  String get game100Description => 'Přejížděním proveď kuličku bludištěm.';

  @override
  String get commonScore => 'Skóre';

  @override
  String get commonBest => 'Rekord';

  @override
  String get commonKeepPlaying => 'Hrát dál';

  @override
  String get commonNoMovesLeft => 'Žádné další tahy';

  @override
  String commonFinalScore(Object score) {
    return 'Konečné skóre: $score';
  }

  @override
  String get commonBoardSize => 'Velikost desky';

  @override
  String get commonDifficulty => 'Obtížnost';

  @override
  String get commonEasy => 'Lehká';

  @override
  String get commonMedium => 'Střední';

  @override
  String get commonHard => 'Těžká';

  @override
  String get commonTime => 'Čas';

  @override
  String get commonMoves => 'Tahy';

  @override
  String get commonLevel => 'Úroveň';

  @override
  String get commonPause => 'Pauza';

  @override
  String get commonPlay => 'Hrát';

  @override
  String get commonStart => 'Start';

  @override
  String get commonGameOver => 'Konec hry';

  @override
  String get commonYouWin => 'Vyhráváš!';

  @override
  String get commonDrawBoardFull => 'Remíza — deska je plná';

  @override
  String commonCellAt(Object row, Object col) {
    return 'Řádek $row, sloupec $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'prázdné';

  @override
  String commonSolvedInTime(Object time) {
    return 'Vyřešeno za $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vyřešeno na $count tahů',
      few: 'Vyřešeno na $count tahy',
      one: 'Vyřešeno na $count tah',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'Zobrazit nápovědu';

  @override
  String get commonRetryPuzzle => 'Zkusit hlavolam znovu';

  @override
  String get commonErase => 'Smazat';

  @override
  String get commonDelete => 'Odstranit';

  @override
  String get commonYou => 'Ty';

  @override
  String get commonAi => 'AI';

  @override
  String get commonAiDifficulty => 'Obtížnost AI';

  @override
  String get commonAiThinking => 'AI přemýšlí…';

  @override
  String get commonTapNewGame => 'Klepnutím na Nová hra si zahraješ znovu.';

  @override
  String get commonMistakes => 'Chyby';

  @override
  String get commonSolved => 'Vyřešeno';

  @override
  String get commonStreak => 'Série';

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
    return '$size×$size — lehčí';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — těžší';
  }

  @override
  String get g01Objective =>
      'Spojuj dlaždice a vytvoř dlaždici s hodnotou 2048.';

  @override
  String get g01Rule1 =>
      'Přejetím (nebo šipkami) posuneš všechny dlaždice jedním směrem.';

  @override
  String get g01Rule2 =>
      'Dvě dlaždice se stejným číslem se spojí v jednu s dvojnásobnou hodnotou.';

  @override
  String get g01Rule3 =>
      'Po každém tahu, který změní desku, se objeví nová 2 nebo 4.';

  @override
  String get g01Rule4 => 'Hra končí, když je deska plná a nic už nejde spojit.';

  @override
  String get g01Tip1 => 'Drž největší dlaždici v rohu a stav k ní řadu.';

  @override
  String get g01Tip2 =>
      'Nepřejížděj směrem, kterým by se tvá největší dlaždice posunula pryč.';

  @override
  String g01Reached(Object tile) {
    return 'Dosaženo: $tile!';
  }

  @override
  String get g01KeepGoing => 'Pokračuj a nahraj vyšší skóre.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size do $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size do $target — těžší';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size do $target — prostornější';
  }

  @override
  String get g01Footer => 'Přejetím posouváš dlaždice.';

  @override
  String get g02Objective =>
      'Vyplň všechna prázdná pole tak, aby každý řádek, sloupec i blok 3×3 obsahoval číslice 1 až 9 právě jednou.';

  @override
  String get g02Rule1 =>
      'Klepnutím vyber pole a pak klepni na číslici, kterou chceš vyplnit.';

  @override
  String get g02Rule2 =>
      'Pole vymažeš dalším klepnutím na stejnou číslici — nebo tlačítkem pro mazání.';

  @override
  String get g02Rule3 => 'Počáteční číslice jsou tučné a nelze je měnit.';

  @override
  String get g02Rule4 =>
      'Opakované číslice jsou zvýrazněné, takže chyby snadno najdeš.';

  @override
  String get g02Tip1 =>
      'Hledej řádky, sloupce nebo bloky, kde už je osm číslic.';

  @override
  String get g02Tip2 =>
      'Když se zasekneš, použij nápovědu — správně vyplní jedno pole.';

  @override
  String get g02RevealCell => 'Odkrýt jedno pole';

  @override
  String g02CellsLeft(Object count) {
    return 'Zbývá $count';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Použito $count nápověd — rekord vytvoříš jen bez nápověd.',
      few: 'Použity $count nápovědy — rekord vytvoříš jen bez nápověd.',
      one: 'Použita $count nápověda — rekord vytvoříš jen bez nápověd.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => 'Odkryj všechna pole, pod kterými není mina.';

  @override
  String get g03Rule1 =>
      'Klepnutím pole odkryješ. První klepnutí je vždy bezpečné.';

  @override
  String get g03Rule2 => 'Číslo říká, kolik min se tohoto pole dotýká.';

  @override
  String get g03Rule3 =>
      'Dlouhým stisknutím pole označíš vlaječkou podezřelou minu.';

  @override
  String get g03Rule4 =>
      'Klepnutím na odkryté číslo, které má všechny miny označené, odkryješ zbytek.';

  @override
  String get g03Rule5 => 'Když odkryješ minu, kolo končí.';

  @override
  String get g03Tip1 =>
      'Začni uprostřed — první klepnutí vždy vyčistí celou oblast.';

  @override
  String get g03Tip2 =>
      '„1“, která se dotýká právě jednoho skrytého pole, znamená, že je tam mina.';

  @override
  String g03ClearedIn(Object time) {
    return 'Vyčištěno za $time';
  }

  @override
  String get g03HitMine => 'Šlápnutí na minu';

  @override
  String get g03MinesShown => 'Zbylé miny jsou zobrazené červeně.';

  @override
  String get g03Mines => 'Miny';

  @override
  String get g03Reveal => 'Odkrýt';

  @override
  String get g03Flag => 'Vlajka';

  @override
  String get g03Flagged => 's vlajkou';

  @override
  String get g03Hidden => 'skryté';

  @override
  String get g03Mine => 'mina';

  @override
  String get g04Objective => 'Sněz co nejvíc jídla bez nárazu.';

  @override
  String get g04Rule1 => 'Hada řídíš přejetím nebo šipkami.';

  @override
  String get g04Rule2 => 'Každé sousto přidá 10 bodů a hada prodlouží.';

  @override
  String get g04Rule3 => 'Čím je had delší, tím je rychlejší.';

  @override
  String get g04Rule4 => 'Nárazem do zdi nebo do vlastního těla hra končí.';

  @override
  String get g04Tip1 => 'Klidně jdi za vlastním ocasem — uhne ti z cesty.';

  @override
  String get g04Tip2 => 'Zpočátku se drž okrajů a střed nech volný.';

  @override
  String get g04Perfect => 'Dokonalá hra — zaplněná celá deska!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'Délka $length · Skóre $score';
  }

  @override
  String get g04Length => 'Délka';

  @override
  String get g04FooterRunning => 'Přejetím zatáčíš.';

  @override
  String get g04FooterIdle => 'Přejeď nebo stiskni hrát a začni.';

  @override
  String get g05Objective =>
      'Vymaž co nejvíc řad, než se hromada dostane nahoru.';

  @override
  String get g05Rule1 =>
      'Padající dílek posouváš přejetím doleva a doprava, klepnutím ho otočíš.';

  @override
  String get g05Rule2 => 'Přejetím dolů dílek okamžitě shodíš.';

  @override
  String get g05Rule3 => 'Zaplněním celé řady ji vymažeš a získáš body.';

  @override
  String get g05Rule4 => 'Za vymazání více řad najednou je mnohem víc bodů.';

  @override
  String get g05Rule5 =>
      'Po každých deseti řadách se zvýší úroveň a dílky padají rychleji.';

  @override
  String get g05Tip1 => 'Slabý obrys ukazuje, kam dílek dopadne.';

  @override
  String get g05Tip2 =>
      'Dílek, který zatím nemáš kam dát, odlož a vrať ho do hry později.';

  @override
  String get g05Tip3 =>
      'Nech si jeden sloupec volný pro dlouhý dílek a vymaž čtyři řady najednou.';

  @override
  String get g05Lines => 'Řady';

  @override
  String get g05ToppedOut => 'Hromada dosáhla vrchu';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return 'Řady: $lines · Úroveň: $level';
  }

  @override
  String get g05FieldRunning =>
      'Hrací plocha. Klepnutím otočíš, přejetím posuneš nebo shodíš.';

  @override
  String get g05FieldIdle => 'Hrací plocha. Klepnutím začneš.';

  @override
  String get g05Hold => 'Odložit';

  @override
  String get g05Next => 'Další';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: prázdné';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: dílek $piece';
  }

  @override
  String get g05MoveLeft => 'Posunout doleva';

  @override
  String get g05Rotate => 'Otočit';

  @override
  String get g05HardDrop => 'Shodit dolů';

  @override
  String get g05MoveRight => 'Posunout doprava';

  @override
  String get g06Objective =>
      'Posouvej dlaždice, dokud nepůjdou popořadě od 1 do 15 a mezera nebude na konci.';

  @override
  String get g06Rule1 =>
      'Klepni na libovolnou dlaždici ve stejném řádku nebo sloupci jako prázdné místo.';

  @override
  String get g06Rule2 =>
      'Celý úsek řádku nebo sloupce mezi dlaždicí a mezerou se posune najednou.';

  @override
  String get g06Rule3 => 'Dlaždice na správném místě jsou zvýrazněné.';

  @override
  String get g06Tip1 =>
      'Nejdřív vyřeš horní řádek, pak levý sloupec a postupuj dovnitř.';

  @override
  String get g06Tip2 => 'Každé rozdání jde zaručeně vyřešit.';

  @override
  String get g06Placed => 'Na místě';

  @override
  String get g06Footer => 'Klepnutím na zvednutou dlaždici ji posuneš.';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return 'Dlaždice $value, řádek $row, sloupec $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return 'Dlaždice $value, řádek $row, sloupec $col, lze posunout';
  }

  @override
  String get g07Objective => 'Seřaď čtyři své žetony do řady dřív než AI.';

  @override
  String get g07Rule1 => 'Klepnutím na sloupec do něj vhodíš žeton.';

  @override
  String get g07Rule2 => 'Žetony se skládají odspodu nahoru.';

  @override
  String get g07Rule3 =>
      'Vyhrává čtveřice v řadě — vodorovně, svisle nebo šikmo.';

  @override
  String get g07Rule4 => 'Zaplní-li se deska bez řady, je to remíza.';

  @override
  String get g07Tip1 => 'Prostřední sloupec je součástí nejvíce vítězných řad.';

  @override
  String get g07Tip2 => 'Hledej tah, který vytvoří dvě hrozby najednou.';

  @override
  String get g07FourInRow => 'Čtyři v řadě.';

  @override
  String get g07AiWins => 'Vyhrává AI';

  @override
  String get g07TryCentre => 'Příště zkus prostřední sloupec.';

  @override
  String get g07YourTurn => 'Jsi na tahu — klepni na sloupec a vhoď žeton.';

  @override
  String g07ColumnDrop(Object col) {
    return 'Sloupec $col, klepnutím vhodíš';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'Sloupec $col, plný';
  }

  @override
  String get g08Objective => 'Vybarvi pole, která tvoří skrytý obrázek.';

  @override
  String get g08Rule1 =>
      'Čísla vedle řádku nebo sloupce udávají po řadě délky bloků vybarvených polí.';

  @override
  String get g08Rule2 =>
      'Zadání „3 1“ znamená tři vybarvená, aspoň jedna mezera a pak jedno vybarvené.';

  @override
  String get g08Rule3 => 'Klepnutím pole vybarvíš, dalším klepnutím vymažeš.';

  @override
  String get g08Rule4 =>
      'V režimu křížků si označíš pole, která jsou určitě prázdná.';

  @override
  String get g08Rule5 => 'Zadání zbledne, když mu řada odpovídá.';

  @override
  String get g08Tip1 => 'Začni nejdelšími čísly — mají nejméně možných poloh.';

  @override
  String get g08Tip2 =>
      'Každou křížovku lze vyřešit logicky, hádat nikdy nemusíš.';

  @override
  String get g08ClearMarks => 'Vymazat značky';

  @override
  String get g08Left => 'Zbývá';

  @override
  String get g08Complete => 'Obrázek je hotový!';

  @override
  String get g08NoMistakes => 'Vyřešeno bez jediné chyby.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Po cestě $count chyb.',
      few: 'Po cestě $count chyby.',
      one: 'Po cestě $count chyba.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'Vybarvit';

  @override
  String get g08Cross => 'Křížek';

  @override
  String get g08Filled => 'vybarvené';

  @override
  String get g08Crossed => 'škrtnuté';

  @override
  String get g09Objective => 'Uhodni skryté pětipísmenné slovo na šest pokusů.';

  @override
  String get g09Rule1 => 'Napiš pětipísmenné slovo a potvrď ho klávesou Enter.';

  @override
  String get g09Rule2 =>
      'Zelená dlaždice znamená správné písmeno na správném místě.';

  @override
  String get g09Rule3 =>
      'Žlutá dlaždice znamená, že písmeno ve slově je, ale jinde.';

  @override
  String get g09Rule4 =>
      'Šedá dlaždice znamená, že písmeno ve slově vůbec není.';

  @override
  String get g09Rule5 =>
      'Klávesnice se vybarvuje podle toho, co o písmenech zjistíš.';

  @override
  String get g09Rule6 =>
      'Těžký režim (plamínek, před prvním pokusem): musíš použít všechny zobrazené nápovědy — zelená písmena zůstávají na místě a žlutá se musí objevit.';

  @override
  String get g09Tip1 => 'Začni slovem bohatým na samohlásky a časté souhlásky.';

  @override
  String get g09Tip2 =>
      'Opakované písmeno dostane jen tolik značek, kolikrát je v hledaném slově.';

  @override
  String get g09HardOn => 'Těžký režim: nápovědy se musí použít';

  @override
  String get g09HardOff => 'Těžký režim vypnut';

  @override
  String get g09TooShort => 'Málo písmen';

  @override
  String get g09NotAWord => 'Slovo není v seznamu';

  @override
  String get g09RoundOver => 'Kolo skončilo';

  @override
  String get g09UseHints => 'Použij nápovědy';

  @override
  String g09MustPlace(Object position, Object letter) {
    return '$position. písmeno musí být $letter.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'Tip musí obsahovat $letter.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uhodnuto na $count pokusů',
      few: 'Uhodnuto na $count pokusy',
      one: 'Uhodnuto na $count pokus',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'Série: $count';
  }

  @override
  String get g09NextWord => 'Další slovo';

  @override
  String g09WordWas(Object word) {
    return 'Hledané slovo: $word';
  }

  @override
  String get g09StreakReset => 'Série se vynulovala.';

  @override
  String get g09TryAnother => 'Zkusit jiné';

  @override
  String get g09HardModeOnTooltip => 'Těžký režim je zapnutý';

  @override
  String get g09HardModeTooltip => 'Těžký režim (před prvním pokusem)';

  @override
  String get g09Tries => 'Pokusy';

  @override
  String get g09Correct => 'správně';

  @override
  String get g09WrongPlace => 'špatné místo';

  @override
  String get g09NotInWord => 'není ve slově';

  @override
  String get g09NotSubmitted => 'neodesláno';

  @override
  String get g09Enter => 'ENTER';

  @override
  String get g10Objective => 'Zhasni všechna světla.';

  @override
  String get g10Rule1 => 'Klepnutím na světlo přepneš je i čtyři sousední.';

  @override
  String get g10Rule2 => 'Sousedé po úhlopříčce se nemění.';

  @override
  String get g10Rule3 => 'Dvojí stisknutí téhož světla se vyruší.';

  @override
  String get g10Rule4 => 'Každé zadání jde vyřešit.';

  @override
  String get g10Tip1 =>
      'Postupuj shora dolů: vyčisti horní řádek pomocí řádku pod ním.';

  @override
  String get g10Tip2 =>
      'Na pořadí nezáleží — jen na tom, která světla stiskneš a kolikrát.';

  @override
  String get g10Lit => 'Svítí';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vše zhasnuto na $count tahů',
      few: 'Vše zhasnuto na $count tahy',
      one: 'Vše zhasnuto na $count tah',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'Klepnutím na světlo přepneš je i jeho sousedy.';

  @override
  String get g10On => 'svítí';

  @override
  String get g10Off => 'nesvítí';

  @override
  String get commonColorBlue => 'Modrá';

  @override
  String get commonColorYellow => 'Žlutá';

  @override
  String get commonColorGreen => 'Zelená';

  @override
  String get commonColorRed => 'Červená';

  @override
  String get commonColorPurple => 'Fialová';

  @override
  String get commonColorCyan => 'Azurová';

  @override
  String get commonColorPink => 'Růžová';

  @override
  String get commonColorOrange => 'Oranžová';

  @override
  String get commonColorLime => 'Limetková';

  @override
  String get commonColorNavy => 'Tmavomodrá';

  @override
  String get commonNormal => 'Normální';

  @override
  String get commonUndo => 'Zpět';

  @override
  String get commonRestart => 'Restartovat';

  @override
  String get commonNewPuzzle => 'Nový hlavolam';

  @override
  String get commonNextPuzzle => 'Další hlavolam';

  @override
  String get commonNextLevel => 'Další úroveň';

  @override
  String get commonPlayAgain => 'Hrát znovu';

  @override
  String get commonChooseLevel => 'Vybrat úroveň';

  @override
  String get commonPairs => 'Páry';

  @override
  String get commonFound => 'Nalezeno';

  @override
  String get commonWins => 'Výhry';

  @override
  String commonBestTime(Object time) {
    return 'Nejlepší čas: $time';
  }

  @override
  String get commonOutOfMoves => 'Došly tahy';

  @override
  String get commonDirUp => 'nahoru';

  @override
  String get commonDirDown => 'dolů';

  @override
  String get commonDirLeft => 'doleva';

  @override
  String get commonDirRight => 'doprava';

  @override
  String get g11Objective => 'Odhal skrytý kód ze čtyř barev na deset pokusů.';

  @override
  String get g11Rule1 =>
      'Klepnutím vyber místo a pak klepni na barvu, kterou tam chceš dát.';

  @override
  String get g11Rule2 => 'Odešli, až budou zaplněná všechna čtyři místa.';

  @override
  String get g11Rule3 => 'Plný kolík znamená správnou barvu na správném místě.';

  @override
  String get g11Rule4 => 'Dutý kolík znamená správnou barvu na špatném místě.';

  @override
  String get g11Rule5 => 'Pořadí kolíků neříká, kterého místa se týkají.';

  @override
  String get g11Tip1 =>
      'Nejdřív zjisti, které barvy v kódu vůbec jsou, a pak je umísti.';

  @override
  String get g11Tip2 => 'Nápověda doplní tip, který odpovídá všemu, co už víš.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · barev: $colors';
  }

  @override
  String get g11SuggestGuess => 'Navrhnout pokus';

  @override
  String get g11Tries => 'Pokusy';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rozluštěno na $count pokusů',
      few: 'Rozluštěno na $count pokusy',
      one: 'Rozluštěno na $count pokus',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'Došly pokusy';

  @override
  String g11CodeWas(Object code) {
    return 'Kód byl $code.';
  }

  @override
  String get g11EmptySlot => 'Prázdné místo';

  @override
  String get g11FilledSlot => 'Obsazené místo';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return 'Přesně: $exact, jinde: $misplaced';
  }

  @override
  String get g11Submit => 'Odeslat pokus';

  @override
  String get g12Objective =>
      'Zaplav celou desku jedinou barvou, než ti dojdou tahy.';

  @override
  String get g12Rule1 => 'Tvoje oblast začíná v levém horním rohu.';

  @override
  String get g12Rule2 => 'Vyber barvu, která přebarví celou tvou oblast.';

  @override
  String get g12Rule3 =>
      'Všechna sousední pole této barvy se k oblasti připojí.';

  @override
  String get g12Rule4 =>
      'Pole se spojují jen nahoře, dole, vlevo a vpravo — nikdy po úhlopříčce.';

  @override
  String get g12Tip1 => 'U každé barvy vidíš, kolik polí by ti přinesla.';

  @override
  String get g12Tip2 =>
      'Největší okamžitý zisk není vždy nejlepší dlouhodobý tah.';

  @override
  String get g12PlayBestMove => 'Zahrát nejlepší tah';

  @override
  String get g12Claimed => 'Zabráno';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zaplaveno na $count tahů',
      few: 'Zaplaveno na $count tahy',
      one: 'Zaplaveno na $count tah',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return 'V záloze zbylo: $count.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return 'Zabráno $percent %.';
  }

  @override
  String get g12CurrentColour => 'Aktuální barva';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Získá $count polí',
      few: 'Získá $count pole',
      one: 'Získá $count pole',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective =>
      'Spoj každou dvojici stejných teček a vyplň všechna pole.';

  @override
  String get g13Rule1 =>
      'Táhni od jedné tečky k její dvojici a nakreslíš potrubí.';

  @override
  String get g13Rule2 =>
      'Potrubí se nesmí křížit — kreslením přes jiné potrubí ho přerušíš.';

  @override
  String get g13Rule3 => 'Tažením zpět po potrubí jeho část zrušíš.';

  @override
  String get g13Rule4 =>
      'Hlavolam je vyřešený, až když jsou zakrytá všechna pole.';

  @override
  String get g13Tip1 => 'Začni tečkami v rozích a u okrajů — mají méně cest.';

  @override
  String get g13Tip2 =>
      'Pokud se na pole dostane jen jedna barva, musí ho použít.';

  @override
  String get g13ClearAll => 'Vymazat všechna potrubí';

  @override
  String get g13Filled => 'Vyplněno';

  @override
  String get g13Won => 'Všechna potrubí spojena';

  @override
  String g13WonDetail(Object count) {
    return 'Deska je vyplněná. Barvy: $count.';
  }

  @override
  String get g13Hint => 'Táhni od tečky k její stejnobarevné dvojici.';

  @override
  String get g14Objective => 'Dotlač každou bednu na označené cílové pole.';

  @override
  String get g14Rule1 => 'Choď přejetím nebo šipkami.';

  @override
  String get g14Rule2 => 'Když vejdeš do bedny, posuneš ji o jedno pole.';

  @override
  String get g14Rule3 =>
      'Bedny můžeš jen tlačit — nikdy táhnout — a vždy jen jednu.';

  @override
  String get g14Rule4 =>
      'Bedna se zdmi na dvou sousedních stranách už se nikdy nepohne.';

  @override
  String get g14Tip1 =>
      'Bedny natlačené do rohu zůstanou uvězněné; hra tě upozorní.';

  @override
  String get g14Tip2 =>
      'Tahy klidně vracej — plánovat dopředu je lepší než hádat.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Úroveň dokončena na $count tahů',
      few: 'Úroveň dokončena na $count tahy',
      one: 'Úroveň dokončena na $count tah',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count potlačení.',
      few: '$count potlačení.',
      one: '$count potlačení.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'Bedna uvízla v rohu';

  @override
  String get g14StuckDetail => 'Vrať tah, nebo začni úroveň znovu.';

  @override
  String get g14Boxes => 'Bedny';

  @override
  String get g14Done => 'Hotovo';

  @override
  String get g14Wall => 'zeď';

  @override
  String get g14You => 'ty';

  @override
  String get g14YouOnGoal => 'ty, na cíli';

  @override
  String get g14Box => 'bedna';

  @override
  String get g14BoxOnGoal => 'bedna na cíli';

  @override
  String get g14Goal => 'cíl';

  @override
  String get g14Floor => 'podlaha';

  @override
  String get g14LevelFirstSteps => 'První kroky';

  @override
  String get g14LevelTwoBoxes => 'Dvě bedny';

  @override
  String get g14LevelCornerStore => 'Obchod na rohu';

  @override
  String get g14LevelSideBySide => 'Bok po boku';

  @override
  String get g14LevelCorridor => 'Chodba';

  @override
  String get g14LevelCrossing => 'Křižovatka';

  @override
  String get g14LevelThreeInARow => 'Tři v řadě';

  @override
  String get g14LevelAroundTheBlock => 'Kolem bloku';

  @override
  String get g14LevelPantry => 'Spižírna';

  @override
  String get g14LevelZigZag => 'Cik cak';

  @override
  String get g14LevelFourCorners => 'Čtyři rohy';

  @override
  String get g14LevelWarehouse => 'Sklad';

  @override
  String get g15Objective =>
      'Otáčej trubky tak, aby byla každá dlaždice napojená na zdroj.';

  @override
  String get g15Rule1 =>
      'Klepnutím dlaždici otočíš o čtvrt otáčky po směru hodin.';

  @override
  String get g15Rule2 => 'Voda teče z levého horního rohu.';

  @override
  String get g15Rule3 =>
      'Naplněné trubky jsou zvýrazněné, suché zůstávají tlumené.';

  @override
  String get g15Rule4 =>
      'Hlavolam je vyřešený, když voda teče do všech dlaždic a žádná trubka nezůstane otevřená.';

  @override
  String get g15Tip1 => 'Postupuj od zdroje ven — dlaždice s vodou je hotová.';

  @override
  String get g15Tip2 =>
      'Dlaždice v rozích a na krajích mají méně možných poloh.';

  @override
  String get g15FixTile => 'Opravit dlaždici';

  @override
  String get g15Turns => 'Otočení';

  @override
  String get g15Fed => 'S vodou';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Síť hotová na $count otočení',
      few: 'Síť hotová na $count otočení',
      one: 'Síť hotová na $count otočení',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'Klepnutím na dlaždici ji otočíš.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'otevřeno: $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'zdroj, otevřeno: $sides, $state';
  }

  @override
  String get g15Flowing => 's vodou';

  @override
  String get g15Dry => 'suché';

  @override
  String get g16Objective =>
      'Zopakuj řadu barev. Každé kolo se o jednu prodlouží.';

  @override
  String get g16Rule1 => 'Sleduj, v jakém pořadí se tlačítka rozsvěcují.';

  @override
  String get g16Rule2 => 'Klepni na ně ve stejném pořadí.';

  @override
  String get g16Rule3 => 'Jedno špatné tlačítko a hra končí.';

  @override
  String get g16Rule4 => 'Po každých pěti kolech se řada zrychlí.';

  @override
  String get g16Tip1 =>
      'Říkej si barvy nahlas — zvuk se pamatuje snáz než obraz.';

  @override
  String get g16Tip2 =>
      'Dlouhé řady si rozděl do dvojic místo učení celého seznamu.';

  @override
  String get g16PressStart => 'Stiskni Start a hraj';

  @override
  String get g16Watch => 'Sleduj řadu…';

  @override
  String g16YourTurn(Object count) {
    return 'Jsi na tahu — zbývá $count';
  }

  @override
  String g16Reached(Object level) {
    return 'Dosažená úroveň: $level';
  }

  @override
  String g16Lit(Object color) {
    return '$color, svítí';
  }

  @override
  String get g17Objective => 'Najdi všechny dvojice na co nejméně tahů.';

  @override
  String get g17Rule1 => 'Klepnutím kartu otočíš lícem nahoru.';

  @override
  String get g17Rule2 => 'Otoč dvě karty: když se shodují, zůstanou otočené.';

  @override
  String get g17Rule3 => 'Když se neshodují, obě se otočí zpět.';

  @override
  String get g17Rule4 => 'Tah je jedna otočená dvojice karet.';

  @override
  String get g17Tip1 =>
      'Postupuj po rozích — místo se pamatuje snáz než symbol.';

  @override
  String get g17Tip2 =>
      'Když otočíš novou kartu, řekni si, co to je a kde leží.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Všechny páry na $count tahů · $time',
      few: 'Všechny páry na $count tahy · $time',
      one: 'Všechny páry na $count tah · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'Nové rozdání';

  @override
  String get g17Hint => 'Klepni na dvě karty a hledej dvojici.';

  @override
  String get g17Matched => 'nalezená';

  @override
  String get g17FaceUp => 'lícem nahoru';

  @override
  String get g17FaceDown => 'lícem dolů';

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
      'Potop všech pět nepřátelských lodí dřív, než počítač potopí tvé.';

  @override
  String get g18Rule1 => 'Klepnutím na pole v nepřátelské mřížce vystřelíš.';

  @override
  String get g18Rule2 => 'Červené pole je zásah, bledá tečka je voda vedle.';

  @override
  String get g18Rule3 => 'Lodě jsou dlouhé 5, 4, 3, 3 a 2 pole.';

  @override
  String get g18Rule4 =>
      'Po každém tvém výstřelu střílí počítač. Jak dobře míří, zvolíš v nabídce: Lehká střílí náhodně, Normální hledá kolem zásahu, Těžká míří tam, kde ještě mohou být tvé lodě.';

  @override
  String get g18Tip1 =>
      'Prohledávej po úhlopříčné mřížce — žádná loď se v ní neschová.';

  @override
  String get g18Tip2 =>
      'Po zásahu postupuj po řádku a sloupci a najdi zbytek lodi.';

  @override
  String get g18FirstShot => 'Vystřel první ránu.';

  @override
  String get g18YouSank => 'Nepřátelská loď je potopená!';

  @override
  String get g18Hit => 'Přímý zásah!';

  @override
  String get g18Miss => 'Vedle.';

  @override
  String g18TheySank(Object event) {
    return '$event Potopili ti loď.';
  }

  @override
  String get g18Opponent => 'Soupeř';

  @override
  String get g18AiEasy => 'Lehká — střílí náhodně';

  @override
  String get g18AiNormal => 'Normální — hledá po zásahu';

  @override
  String get g18AiHard => 'Těžká — míří, kam se lodě vejdou';

  @override
  String get g18Shots => 'Výstřely';

  @override
  String get g18Enemy => 'Nepřítel';

  @override
  String get g18Yours => 'Tvoje';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Flotila zničena na $count výstřelů',
      few: 'Flotila zničena na $count výstřely',
      one: 'Flotila zničena na $count výstřel',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'Tvá flotila je potopená';

  @override
  String get g18NewBattle => 'Nová bitva';

  @override
  String get g18EnemyWaters => 'Nepřátelské vody';

  @override
  String get g18TapToFire => 'Klepnutím střílíš';

  @override
  String get g18YourFleet => 'Tvá flotila';

  @override
  String get g18IncomingFire => 'Palba na tebe';

  @override
  String get g18HitCell => 'zásah';

  @override
  String g18HitSunk(Object ship) {
    return 'zásah, potopeno: $ship';
  }

  @override
  String get g18MissCell => 'vedle';

  @override
  String get g18Unknown => 'neznámé';

  @override
  String get g18Carrier => 'Letadlová loď';

  @override
  String get g18Battleship => 'Bitevní loď';

  @override
  String get g18Cruiser => 'Křižník';

  @override
  String get g18Submarine => 'Ponorka';

  @override
  String get g18Destroyer => 'Torpédoborec';

  @override
  String get g19Objective => 'Uhodni skryté slovo po jednom písmenu.';

  @override
  String get g19Rule1 => 'Klepnutím na písmeno ho tipneš.';

  @override
  String get g19Rule2 => 'Správná písmena se odkryjí všude, kde jsou.';

  @override
  String get g19Rule3 =>
      'Každé špatné písmeno přikreslí další část postavičky.';

  @override
  String get g19Rule4 => 'Po šesti chybných tipech je kolo prohrané.';

  @override
  String get g19Tip1 => 'Začni samohláskami — každé slovo aspoň jednu má.';

  @override
  String get g19Tip2 => 'Kategorie je skutečná nápověda; zúží ti výběr.';

  @override
  String get g19WordLength => 'Délka slova';

  @override
  String get g19AnyLength => 'Libovolná délka';

  @override
  String get g19Easy => 'Lehká — 8 písmen a víc';

  @override
  String get g19Medium => 'Střední — 7 písmen';

  @override
  String get g19Hard => 'Těžká — 6 písmen a méně';

  @override
  String get g19Lives => 'Životy';

  @override
  String g19YouGot(Object word) {
    return 'Uhodnuto: „$word“';
  }

  @override
  String g19WordWas(Object word) {
    return 'Slovo bylo „$word“';
  }

  @override
  String get g19NextWord => 'Další slovo';

  @override
  String g19WordLabel(Object letters) {
    return 'Slovo: $letters';
  }

  @override
  String get g19Blank => 'volné';

  @override
  String get g19NotTried => 'nezkoušeno';

  @override
  String get g19Correct => 'správně';

  @override
  String get g19Wrong => 'špatně';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return 'Chybné tipy: $count z $max';
  }

  @override
  String get g19TopicAnimals => 'Zvířata';

  @override
  String get g19TopicFood => 'Jídlo a pití';

  @override
  String get g19TopicPlaces => 'Místa';

  @override
  String get g19TopicScience => 'Věda';

  @override
  String get g19TopicSport => 'Sport a hry';

  @override
  String get g19TopicArt => 'Hudba a umění';

  @override
  String get g19TopicEveryday => 'Běžný život';

  @override
  String get g20Objective => 'Najdi v mřížce písmen všechna skrytá slova.';

  @override
  String get g20Rule1 =>
      'Slova vedou všemi směry, i pozpátku a šikmo — kromě Lehké, kde jdou jen zleva doprava nebo dolů.';

  @override
  String get g20Rule2 =>
      'V nabídce vyber Lehkou (10×10), Normální (12×12) nebo Těžkou (14×14).';

  @override
  String get g20Rule3 =>
      'Slovo označíš tažením od prvního písmene k poslednímu.';

  @override
  String get g20Rule4 => 'Nalezená slova se zvýrazní a škrtnou ze seznamu.';

  @override
  String get g20Rule5 => 'Hlavolam je hotový, když najdeš všechna slova.';

  @override
  String get g20Tip1 => 'Nejdřív hledej vzácná písmena — rychle zúží výběr.';

  @override
  String get g20Tip2 => 'Zkontroluj úhlopříčky; ty se přehlédnou nejsnáz.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size, slov: $count';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size, slov: $count, jen dopředu';
  }

  @override
  String g20Won(Object time) {
    return 'Všechna slova nalezena za $time';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, nalezeno';
  }

  @override
  String get commonConflict => 'konflikt';

  @override
  String commonDigit(Object digit) {
    return 'Číslice $digit';
  }

  @override
  String get commonNewBoard => 'Nová deska';

  @override
  String get commonNeeded => 'Potřeba';

  @override
  String get commonFilled => 'Vyplněno';

  @override
  String get commonUndecided => 'nerozhodnuto';

  @override
  String get commonCrossed => 'překřížené';

  @override
  String get commonTarget => 'Cíl';

  @override
  String get g22Objective =>
      'Posouvej dlaždice, dokud nepůjdou popořadě od 1 do 8 a mezera nebude na konci.';

  @override
  String get g22Rule1 =>
      'Klepnutím na dlaždici vedle mezery ji zasuneš dovnitř.';

  @override
  String get g22Rule2 =>
      'Dlaždice dál v řádku nebo sloupci se posouvají jako skupina.';

  @override
  String get g22Rule3 => 'Každé rozdání jde zaručeně vyřešit.';

  @override
  String get g22Tip1 =>
      'Nejdřív dokonči horní řádek, pak levý sloupec — zbytek je hlavolam 2×2.';

  @override
  String get g22Tip2 =>
      'Cíl ukazuje nejmenší možný počet tahů z výchozí desky.';

  @override
  String get g22Perfect => 'Dokonalé — vyřešeno na nejmenší možný počet tahů';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vyřešeno na $count tahů (nejlépe šlo $best)',
      few: 'Vyřešeno na $count tahy (nejlépe šlo $best)',
      one: 'Vyřešeno na $count tah (nejlépe šlo $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'Klepnutím na dlaždici u mezery ji posuneš.';

  @override
  String get g22Gap => 'Mezera';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'Dlaždice $value, řádek $row, sloupec $col';
  }

  @override
  String get g22InPlace => 'na místě';

  @override
  String get g22CanMove => 'lze posunout';

  @override
  String get g23Objective =>
      'Vyplň všechna bílá pole číslicemi 1–9 tak, aby každý blok dal zadaný součet.';

  @override
  String get g23Rule1 => 'Číslo nad úhlopříčkou je součet bloku vpravo od něj.';

  @override
  String get g23Rule2 => 'Číslo pod úhlopříčkou je součet bloku pod ním.';

  @override
  String get g23Rule3 => 'V jednom bloku se žádná číslice nesmí opakovat.';

  @override
  String get g23Rule4 =>
      'Klepni na pole a pak na číslici, kterou tam chceš dát.';

  @override
  String get g23Tip1 =>
      'Cesta dovnitř vede přes krátké bloky s krajními součty: 3 ve dvou polích může být jen 1 a 2.';

  @override
  String get g23Tip2 => 'Pole sdílené dvěma bloky má dvě omezení — začni tam.';

  @override
  String get g23Reveal => 'Odkrýt řešení';

  @override
  String get g23Boards => 'Desky';

  @override
  String get g23Won => 'Všechny součty sedí';

  @override
  String get g23Block => 'Blok';

  @override
  String g23Clue(Object parts) {
    return 'Zadání: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'svisle $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'vodorovně $sum';
  }

  @override
  String get g24Objective =>
      'Vystínuj pole tak, aby se v žádném řádku ani sloupci neopakovalo číslo.';

  @override
  String get g24Rule1 =>
      'Jedním klepnutím pole vystínuješ, dalším zakroužkuješ, dalším vymažeš.';

  @override
  String get g24Rule2 => 'Dvě stínovaná pole se nikdy nesmí dotýkat stranou.';

  @override
  String get g24Rule3 =>
      'Všechna nestínovaná pole musí zůstat spojená v jednu oblast.';

  @override
  String get g24Rule4 => 'Stínovat se vyplatí jen opakované číslo.';

  @override
  String get g24Tip1 =>
      'Jsou-li tři stejná čísla vedle sebe, prostřední zůstane.';

  @override
  String get g24Tip2 =>
      'Kroužek je poznámka pro tebe — použij ho u polí, o kterých víš, že musí zůstat.';

  @override
  String get g24Repeats => 'V řádku nebo sloupci se stále opakuje číslo.';

  @override
  String get g24Touching => 'Dvě stínovaná pole se dotýkají.';

  @override
  String get g24NotRepeat => 'Stínované pole neobsahovalo opakované číslo.';

  @override
  String get g24Split => 'Nestínovaná pole jsou rozdělená na oddělené oblasti.';

  @override
  String get g24ShadeOne => 'Vystínovat pole';

  @override
  String get g24Shaded => 'Stínované';

  @override
  String get g24Won => 'Všechny řádky i sloupce jsou v pořádku';

  @override
  String get g24Hint => 'Klepnutím na pole ho vystínuješ.';

  @override
  String get commonShaded => 'stínované';

  @override
  String get g24CircledState => 'zakroužkované';

  @override
  String get g25Objective =>
      'Vybarvi mřížku tak, aby každé číslo leželo na ostrově této velikosti a zbytek tvořil jedno souvislé moře.';

  @override
  String get g25Rule1 =>
      'Klepnutím pole přepínáš: prázdné → moře → ostrov → prázdné.';

  @override
  String get g25Rule2 =>
      'Na každém ostrově je právě jedno číslo, které udává jeho velikost.';

  @override
  String get g25Rule3 => 'Ostrovy se nikdy nedotýkají stranami.';

  @override
  String get g25Rule4 => 'Moře je jeden celek a neobsahuje žádný blok 2×2.';

  @override
  String get g25Tip1 =>
      'Pole mezi dvěma čísly musí být moře — nemůže patřit oběma.';

  @override
  String get g25Tip2 => 'Začni u jedniček: každý soused jedničky je moře.';

  @override
  String get g25Pool => 'Blok 2×2 je celý moře.';

  @override
  String get g25SeaSplit => 'Moře je rozdělené na oddělené části.';

  @override
  String get g25BadIsland => 'Některý ostrov má špatnou velikost.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá rozhodnout $count polí.',
      few: 'Zbývá rozhodnout $count pole.',
      one: 'Zbývá rozhodnout $count pole.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'Vybarvit pole';

  @override
  String get g25Sea => 'Moře';

  @override
  String get g25Left => 'Zbývá';

  @override
  String get g25Won => 'Všechny ostrovy mají správnou velikost';

  @override
  String g25IslandOf(Object size) {
    return 'ostrov velikosti $size';
  }

  @override
  String get g25SeaState => 'moře';

  @override
  String get g25IslandState => 'ostrov';

  @override
  String get g26Objective => 'Nakresli mezi tečkami jednu uzavřenou smyčku.';

  @override
  String get g26Rule1 =>
      'Klepnutím mezi dvěma tečkami přepínáš: nic → čára → křížek → nic.';

  @override
  String get g26Rule2 => 'Číslo říká, kolik ze čtyř stran pole smyčka využívá.';

  @override
  String get g26Rule3 => 'Smyčka se nikdy nevětví ani nekříží.';

  @override
  String get g26Rule4 => 'Všechny čáry musí tvořit jednu smyčku, ne několik.';

  @override
  String get g26Tip1 =>
      '0 znamená, že se nepoužije žádná strana — hned dej křížky na všechny čtyři.';

  @override
  String get g26Tip2 =>
      'Křížky jsou stejně užitečné jako čáry: vyloučená hrana zúží zbytek.';

  @override
  String get g26Start => 'Klepnutím mezi dvěma tečkami nakreslíš čáru.';

  @override
  String get g26Branch => 'Z jedné tečky vedou víc než dvě čáry.';

  @override
  String get g26WrongClue => 'Některé číslo neodpovídá svým stranám.';

  @override
  String get g26LooseEnd => 'Čára má volný konec.';

  @override
  String get g26TwoLoops => 'Smyček je víc než jedna.';

  @override
  String get g26DrawOne => 'Nakreslit čáru';

  @override
  String get g26Lines => 'Čáry';

  @override
  String get g26Won => 'Jedna čistá smyčka';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'Vodorovná hrana od řádku $row, sloupce $col, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'Svislá hrana od řádku $row, sloupce $col, $state';
  }

  @override
  String get commonBlank => 'volné';

  @override
  String get g26Line => 'čára';

  @override
  String get g27Objective =>
      'Osvětli všechna bílá pole tak, aby na sebe žádné dvě žárovky nesvítily.';

  @override
  String get g27Rule1 =>
      'Klepnutím na bílé pole přepínáš: prázdné → žárovka → křížek → prázdné.';

  @override
  String get g27Rule2 =>
      'Žárovka osvětlí své pole a svítí po řádku i sloupci, dokud ji nezastaví zeď.';

  @override
  String get g27Rule3 => 'Žádná žárovka nesmí svítit na jinou.';

  @override
  String get g27Rule4 =>
      'Očíslovaná zeď se musí dotýkat přesně tolika žárovek.';

  @override
  String get g27Tip1 =>
      '0 vylučuje všechna čtyři sousední pole — hned je označ křížkem.';

  @override
  String get g27Tip2 =>
      '4 zaplní všechny čtyři; 3 v rohu je skoro stejně jednoznačná.';

  @override
  String get g27SeeEachOther => 'Dvě žárovky na sebe svítí.';

  @override
  String get g27WrongClue => 'U očíslované zdi nesedí počet žárovek.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá $count tmavých polí.',
      few: 'Zbývají $count tmavá pole.',
      one: 'Zbývá $count tmavé pole.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'Umístit žárovku';

  @override
  String get g27Bulbs => 'Žárovky';

  @override
  String get g27DarkPill => 'Tma';

  @override
  String get g27Won => 'Všechna pole svítí';

  @override
  String get commonWall => 'zeď';

  @override
  String g27WallNeeding(Object count) {
    return 'zeď s číslem $count';
  }

  @override
  String get g27Lit => 'svítí';

  @override
  String get g27DarkState => 'tmavé';

  @override
  String get g27Bulb => 'žárovka';

  @override
  String get g28Objective =>
      'Postav ke každému stromu jeden stan tak, aby seděly počty v řádcích a sloupcích.';

  @override
  String get g28Rule1 =>
      'Klepnutím na pole přepínáš: prázdné → stan → tráva → prázdné.';

  @override
  String get g28Rule2 =>
      'Každý stan patří k jednomu stromu přímo nad, pod, vlevo nebo vpravo.';

  @override
  String get g28Rule3 => 'Žádné dva stany se nesmí dotýkat, ani rohem.';

  @override
  String get g28Rule4 =>
      'Čísla udávají, kolik stanů patří do daného řádku nebo sloupce.';

  @override
  String get g28Tip1 =>
      'Řádek nebo sloupec s 0 můžeš hned celý zaplnit trávou.';

  @override
  String get g28Tip2 => 'Strom s jediným volným sousedem tam stan vynucuje.';

  @override
  String get g28Touching => 'Dva stany se dotýkají.';

  @override
  String get g28NoPairing => 'Stany se nedají spárovat se stromy.';

  @override
  String get g28WrongCount => 'Nesedí počet v řádku nebo sloupci.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá postavit $count stanů.',
      few: 'Zbývá postavit $count stany.',
      one: 'Zbývá postavit $count stan.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'Postavit stan';

  @override
  String get g28Tents => 'Stany';

  @override
  String get g28Trees => 'Stromy';

  @override
  String get g28Won => 'Každý strom má svůj stan';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sloupec $column potřebuje $count stanů',
      few: 'Sloupec $column potřebuje $count stany',
      one: 'Sloupec $column potřebuje $count stan',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Řádek $row potřebuje $count stanů',
      few: 'Řádek $row potřebuje $count stany',
      one: 'Řádek $row potřebuje $count stan',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'strom';

  @override
  String get g28Tent => 'stan';

  @override
  String get g28Grass => 'tráva';

  @override
  String get g29Objective =>
      'Vyplň pole tak, aby každý řádek i sloupec odpovídal zadání.';

  @override
  String get g29Rule1 =>
      'Klepnutím pole přepínáš: neznámé → vyplněné → vyřezané → neznámé.';

  @override
  String get g29Rule2 =>
      'Zadání udává po řadě délky vyplněných bloků v dané linii.';

  @override
  String get g29Rule3 => 'Bloky odděluje aspoň jedno vyřezané pole.';

  @override
  String get g29Rule4 => 'Tvar je nalezen, když všechny řádky i sloupce sedí.';

  @override
  String get g29Tip1 => 'Zadání rovné délce linie vyplní celou linii.';

  @override
  String get g29Tip2 =>
      'Vyřezat pole je stejně užitečné jako ho vyplnit — rozdělí bloky.';

  @override
  String get g29SettleOne => 'Určit jedno pole';

  @override
  String get g29Lines => 'Linie';

  @override
  String get g29Won => 'Tvar sedí';

  @override
  String get g29NewShape => 'Nový tvar';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá $count linií.',
      few: 'Zbývají $count linie.',
      one: 'Zbývá $count linie.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'Sloupec $column, zadání $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'Řádek $row, zadání $runs';
  }

  @override
  String get g29Zero => 'nula';

  @override
  String get g29FilledState => 'vyplněné';

  @override
  String get g29Carved => 'vyřezané';

  @override
  String get g30Objective =>
      'Vyplň mřížku tak, aby každý řádek i sloupec obsahoval každou číslici jednou a každá klec dala svůj cíl.';

  @override
  String get g30Rule1 =>
      'Klepni na pole a pak na číslici, kterou tam chceš dát.';

  @override
  String get g30Rule2 =>
      'Klec je skupina s tučným obrysem; popisek udává cíl a operaci.';

  @override
  String get g30Rule3 => 'U odčítání a dělení nezáleží na pořadí.';

  @override
  String get g30Rule4 => 'Klec s pouhým číslem obsahuje právě tuto číslici.';

  @override
  String get g30Tip1 =>
      'Klece o jednom poli jsou zadarmo — vyplň je jako první.';

  @override
  String get g30Tip2 =>
      'Klec o dvou polích s velkým součinem má obvykle málo možností.';

  @override
  String get g30FillOne => 'Vyplnit pole';

  @override
  String get g30Cages => 'Klece';

  @override
  String get g30Won => 'Všechny klece sedí';

  @override
  String g30Holds(Object target) {
    return 'V tomto poli je $target.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'Tato klec dá $target z počtu polí: $count.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'klec $label';
  }

  @override
  String get commonCpu => 'CPU';

  @override
  String get commonComputerWins => 'Vyhrává počítač.';

  @override
  String get commonComputerThinking => 'Počítač přemýšlí…';

  @override
  String get commonDraw => 'Remíza.';

  @override
  String get commonYourTurnBlack => 'Jsi na tahu — hraješ za černé.';

  @override
  String get commonWinningLine => 'vítězná řada';

  @override
  String get commonSelected => 'vybráno';

  @override
  String get commonCanMoveHere => 'lze sem táhnout';

  @override
  String get commonPuzzle => 'Hlavolam';

  @override
  String get g31Objective =>
      'Zjisti, jakou číslici které písmeno znamená, aby součet vyšel.';

  @override
  String get g31Rule1 =>
      'Klepni na písmeno a pak na číslici, kterou mu přiřadíš.';

  @override
  String get g31Rule2 => 'Každé písmeno má jinou číslici.';

  @override
  String get g31Rule3 => 'Žádné slovo nesmí začínat nulou.';

  @override
  String get g31Rule4 => 'Hlavolam je vyřešený, když sčítání sedí.';

  @override
  String get g31Tip1 => 'První písmeno delšího výsledku je skoro vždy 1.';

  @override
  String get g31Tip2 =>
      'Začni u sloupce nejvíc vpravo — nepřichází do něj žádný přenos.';

  @override
  String get g31ChoosePuzzle => 'Vybrat hlavolam';

  @override
  String get g31RevealLetter => 'Odkrýt jedno písmeno';

  @override
  String get g31Letters => 'Písmena';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — vyřešeno';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'Hlavolam: $puzzle';
  }

  @override
  String get g31AssignAll => 'Přiřaď všechna písmena a součet se zkontroluje.';

  @override
  String g31Correct(Object total) {
    return '$total — správně';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total, ale výsledek má být $target';
  }

  @override
  String g31Letter(Object letter) {
    return 'Písmeno $letter';
  }

  @override
  String get g31Unassigned => 'nepřiřazeno';

  @override
  String get g31InUse => 'obsazená';

  @override
  String get g32Objective =>
      'Srovnej čísla tak, aby každý řádek, sloupec i obě úhlopříčky daly stejný součet.';

  @override
  String get g32Rule1 => 'Klepni na pole a pak na číslo, které tam chceš dát.';

  @override
  String get g32Rule2 => 'Každé číslo se použije právě jednou.';

  @override
  String get g32Rule3 => 'Tmavá pole byla rozdána a nelze s nimi hýbat.';

  @override
  String get g32Rule4 =>
      'Číslo, které už na desce je, se při novém umístění přesune.';

  @override
  String get g32Tip1 => 'Uprostřed čtverce 3×3 je vždy prostřední číslo, 5.';

  @override
  String get g32Tip2 => 'Plná a chybná linie se zobrazí červeně.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · součet $total';
  }

  @override
  String get g32FillOne => 'Vyplnit pole';

  @override
  String get commonPlaced => 'Umístěno';

  @override
  String get g32Lines => 'Linie';

  @override
  String g32Won(Object total) {
    return 'Každá linie dává $total';
  }

  @override
  String g32MustSum(Object total) {
    return 'Každá linie musí dávat $total.';
  }

  @override
  String get g32Given => 'zadané';

  @override
  String get g32LineWrong => 'chybná linie';

  @override
  String g32Number(Object number) {
    return 'Číslo $number';
  }

  @override
  String get g32PlacedState => 'umístěné';

  @override
  String get g33Objective => 'Zjisti, co obvod vydá pro zadané vstupy.';

  @override
  String get g33Rule1 =>
      'Každé kolo dostaneš vstupní bity. Sleduj je přes hradla.';

  @override
  String get g33Rule2 => 'Pak odhadni výstup: klepni na 0 nebo 1.';

  @override
  String get g33Rule3 =>
      'Po odpovědi se vodiče rozsvítí a ukážou, co se doopravdy stalo.';

  @override
  String g33Rule4(Object count) {
    return 'Správné odpovědi po sobě tvoří sérii. Po $count ručně navržených obvodech přijde Náhodný obvod: každé kolo nový.';
  }

  @override
  String get g33Tip1 =>
      'Postupuj shora dolů a zapisuj si hodnotu každého vodiče.';

  @override
  String get g33Tip2 => 'NAND a NOR jsou jen AND a OR s obrácenou odpovědí.';

  @override
  String get g33ChooseCircuit => 'Vybrat obvod';

  @override
  String get g33RandomOption => 'Náhodný obvod (každé kolo nový)';

  @override
  String get g33RandomCircuit => 'Náhodný obvod';

  @override
  String g33HalfAdder(Object formula) {
    return 'Přenos poloviční sčítačky: $formula';
  }

  @override
  String get g33Majority => 'Většina: aspoň dva vstupy jsou 1';

  @override
  String g33Correct(Object value) {
    return 'Správně — výstup je $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'Výstup je $value, ne $guess';
  }

  @override
  String get g33NextCircuit => 'Další obvod';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hloubka $depth · $count hradel',
      few: 'Hloubka $depth · $count hradla',
      one: 'Hloubka $depth · $count hradlo',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'Jiný obvod';

  @override
  String get g33NewInputs => 'Nové vstupy, stejný obvod';

  @override
  String g33Input(Object name, Object value) {
    return 'Vstup $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $gate ze vstupů $inputs';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a a $b';
  }

  @override
  String get g33Question => 'Co bude na výstupu obvodu?';

  @override
  String g33Answer(Object value) {
    return 'Odpověď $value';
  }

  @override
  String get g33HintAnd => 'Výstup je 1, jen když jsou oba vstupy 1.';

  @override
  String get g33HintOr => 'Výstup je 1, když je aspoň jeden vstup 1.';

  @override
  String get g33HintNot => 'Výstup je opak A. B není připojené.';

  @override
  String get g33HintXor => 'Výstup je 1, když se vstupy liší.';

  @override
  String get g33HintNand => 'Výstup je 0, jen když jsou oba vstupy 1.';

  @override
  String get g33HintAndOr => 'Udělej AND prvních dvou a pak OR s C.';

  @override
  String get g33HintAndBOrC => 'Udělej OR posledních dvou a pak AND s A.';

  @override
  String get g33HintNotXor => 'Nejdřív obrať A, pak udělej XOR s B.';

  @override
  String get g33HintXorNotC => 'A a B se musí lišit a C musí být 0.';

  @override
  String get g33HintNor => 'NOR je 1, jen když jsou oba vstupy 0.';

  @override
  String get g33HintHalfAdder => 'A musí být 1 a právě jedno z B nebo C.';

  @override
  String get g33HintMajority =>
      'Výstup je 1, když jsou aspoň dva ze tří vstupů 1.';

  @override
  String get g33HintRandom =>
      'Postupuj po jednom hradle a zapisuj si každý vodič.';

  @override
  String get g34Objective =>
      'Odebírej předměty z hromádek. Kdo bere poslední, určuje zvolené pravidlo.';

  @override
  String get g34Rule1 =>
      'Na tahu vezmi libovolný počet předmětů z jedné hromádky.';

  @override
  String get g34Rule2 => 'Musíš vzít aspoň jeden.';

  @override
  String get g34Rule3 => 'Počítač hraje Nim dokonale — výhru nikdy nepropásne.';

  @override
  String get g34Rule4 =>
      'V nabídce přepneš mezi „poslední vyhrává“ a „poslední prohrává“.';

  @override
  String get g34Tip1 =>
      'Pozice je pro tebe prohraná, když XOR všech hromádek dá nulu.';

  @override
  String get g34Tip2 =>
      'Snaž se počítači nechat vyrovnanou pozici, místo abys hltavě bral.';

  @override
  String g34TakeFrom(Object pile) {
    return 'Vezmi z hromádky $pile.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'Počítač vzal z hromádky $pile tento počet: $count.';
  }

  @override
  String get g34TapPile => 'Klepni na hromádku, ze které chceš brát.';

  @override
  String get g34ScoringRule => 'Pravidlo výhry';

  @override
  String get g34Left => 'Zbývá';

  @override
  String get g34WonBanner => 'Porazil jsi dokonalého hráče';

  @override
  String get g34LostNormal => 'Počítač vzal poslední předmět';

  @override
  String get g34LostMisere => 'Zůstal ti poslední předmět';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hromádka $pile, $count předmětů',
      few: 'Hromádka $pile, $count předměty',
      one: 'Hromádka $pile, $count předmět',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return 'Vzít $count';
  }

  @override
  String get g34RuleNormal => 'Poslední vyhrává';

  @override
  String get g34RuleNormalDesc => 'Kdo vezme poslední předmět, vyhrává.';

  @override
  String get g34RuleMisere => 'Poslední prohrává';

  @override
  String get g34RuleMisereDesc => 'Kdo musí vzít poslední předmět, prohrává.';

  @override
  String get g35Objective => 'Uzavři víc čtverečků než počítač.';

  @override
  String get g35Rule1 => 'Klepnutím mezi dvě tečky nakreslíš nejbližší hranu.';

  @override
  String get g35Rule2 =>
      'Uzavřením čtvrté strany čtvereček získáš — a hraješ znovu.';

  @override
  String get g35Rule3 => 'Hra končí, když jsou nakreslené všechny hrany.';

  @override
  String get g35Rule4 => 'Vyhrává, kdo má víc čtverečků.';

  @override
  String get g35Tip1 => 'Nekresli třetí stranu čtverečku: daruješ ho soupeři.';

  @override
  String get g35Tip2 =>
      'Ke konci otevři nejkratší řetěz, tím rozdáš nejméně čtverečků.';

  @override
  String get g35YourTurn => 'Jsi na tahu — klepni mezi dvě tečky.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vyrovnáno: oba mají $count čtverečků',
      few: 'Vyrovnáno: oba mají $count čtverečky',
      one: 'Vyrovnáno: oba mají $count čtvereček',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'Vodorovná hrana od řádku $row, sloupce $col';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'Svislá hrana od řádku $row, sloupce $col';
  }

  @override
  String get g35Drawn => 'nakreslená';

  @override
  String get g35Open => 'volná';

  @override
  String get g36Objective => 'Seřaď své značky do řady dřív než počítač.';

  @override
  String get g36Rule1 => 'Máš X a vždy začínáš.';

  @override
  String get g36Rule2 => 'Klepnutím na prázdné pole uděláš značku.';

  @override
  String get g36Rule3 => 'Klasika chce tři v řadě; Gomoku čtyři na desce 5×5.';

  @override
  String get g36Rule4 => 'Řada může vést vodorovně, svisle nebo šikmo.';

  @override
  String get g36Tip1 =>
      'Počítač na 3×3 hraje dokonale — nejvíc si vynutíš remízu.';

  @override
  String get g36Tip2 => 'Na 3×3 je nejsilnější zahájení obsadit střed.';

  @override
  String get g36YourTurn => 'Jsi na tahu — máš X.';

  @override
  String get g36Variant => 'Varianta';

  @override
  String get g36WinDrawLoss => 'V/R/P';

  @override
  String get g36DrawBanner => 'Řadu si nikdo nevynutil';

  @override
  String get g36Won => 'Byl jsi rychlejší';

  @override
  String get g36Lost => 'Počítač byl rychlejší';

  @override
  String get g36Gomoku => 'Gomoku 5×5';

  @override
  String get g37Objective => 'Seřaď pět svých kamenů do řady dřív než počítač.';

  @override
  String get g37Rule1 => 'Hraješ za černé (●) a vždy začínáš.';

  @override
  String get g37Rule2 => 'Klepnutím na průsečík položíš kámen.';

  @override
  String get g37Rule3 => 'Řada pěti může vést vodorovně, svisle nebo šikmo.';

  @override
  String get g37Rule4 => 'Kameny se nikdy neberou ani neodstraňují.';

  @override
  String get g37Tip1 =>
      'Otevřená trojka — tři kameny s místem na obou koncích — se po přehlédnutí změní v nezastavitelnou čtyřku.';

  @override
  String get g37Tip2 =>
      'Hlídej oba konce každé své řady; řada zablokovaná z obou stran pětku nedá.';

  @override
  String get g37Tip3 => 'Zpět vrátí tvůj tah i odpověď počítače najednou.';

  @override
  String get g37Full => 'Deska je plná — remíza.';

  @override
  String get g37WinLoss => 'V/P';

  @override
  String get g37DrawBanner => 'Pětku nesložil nikdo';

  @override
  String get g37Won => 'Pět v řadě';

  @override
  String get g37Lost => 'Počítač měl pětku dřív';

  @override
  String get g37BlackStone => 'černý kámen';

  @override
  String get g37WhiteStone => 'bílý kámen';

  @override
  String get g38Objective => 'Měj na konci na desce víc kamenů než počítač.';

  @override
  String get g38Rule1 => 'Hraješ za černé (●) a vždy začínáš.';

  @override
  String get g38Rule2 =>
      'Tah musí sevřít řadu kamenů počítače mezi kamenem, který pokládáš, a některým tvým.';

  @override
  String get g38Rule3 =>
      'Každý sevřený kámen se otočí na tvou barvu, ve všech směrech najednou.';

  @override
  String get g38Rule4 =>
      'Když nemáš platný tah, vynecháš a hraje druhá strana znovu.';

  @override
  String get g38Rule5 => 'Hra končí, když nemůže táhnout ani jedna strana.';

  @override
  String get g38Tip1 =>
      'Rohy už nejde otočit zpět — jsou to nejsilnější pole na desce.';

  @override
  String get g38Tip2 =>
      'Vyhýbej se polím vedle prázdného rohu; obvykle ho přenechají soupeři.';

  @override
  String get g38Tip3 =>
      'Velký náskok na začátku je past. Méně kamenů uprostřed hry často znamená víc možností později.';

  @override
  String g38DrawEach(Object count) {
    return 'Remíza — $count : $count.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'Vyhráváš $you–$cpu.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'Počítač vyhrává $cpu–$you.';
  }

  @override
  String get g38Passed => 'Počítač neměl tah — hraješ znovu.';

  @override
  String get g38DrawBanner => 'Deska se rozdělila napůl';

  @override
  String get g38Won => 'Skončil jsi s více kameny';

  @override
  String get g38Lost => 'Počítač skončil s více kameny';

  @override
  String get g38BlackDisc => 'černý kámen';

  @override
  String get g38WhiteDisc => 'bílý kámen';

  @override
  String get g38Playable => 'lze táhnout';

  @override
  String get g39Objective => 'Najdi tah, který vynutí mat. Bílý vždy začíná.';

  @override
  String get g39Rule1 => 'Klepni na svou figurku a pak tam, kam má jít.';

  @override
  String get g39Rule2 => 'Pole, kam smí táhnout, jsou označená.';

  @override
  String get g39Rule3 =>
      'Mat prvním tahem vyžaduje jeden tah; mat druhým ještě druhý po odpovědi černého.';

  @override
  String get g39Rule4 =>
      'Uzná se každý tah, který skutečně dá mat, nejen jedna uložená odpověď.';

  @override
  String get g39Tip1 =>
      'Nejdřív hledej šachy a pak se ptej, na který král nedokáže odpovědět.';

  @override
  String get g39Tip2 =>
      'Král bez únikových polí často dostane mat od figury, protože ho blokují vlastní.';

  @override
  String get g39Tip3 => 'Tlačítkem Odkrýt si řešení necháš přehrát.';

  @override
  String get g39Solved => 'Šach mat — dobře!';

  @override
  String get g39FinishIt => 'A teď to doraz.';

  @override
  String g39Replied(Object move) {
    return 'Černý odpověděl $move. Teď to doraz.';
  }

  @override
  String get g39Wrong => 'To není ono — zkus to znovu.';

  @override
  String get g39Puzzles => 'Úlohy';

  @override
  String g39AllOption(Object count) {
    return 'Všechny úlohy ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'Mat 1. tahem ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'Mat 2. tahem — těžší ($count)';
  }

  @override
  String get g39Reveal => 'Odkrýt řešení';

  @override
  String get g39MateIn1 => 'Mat 1. tahem';

  @override
  String get g39MateIn2 => 'Mat 2. tahem';

  @override
  String get commonPuzzlePrevious => 'Předchozí hlavolam';

  @override
  String get commonPuzzleNext => 'Další hlavolam';

  @override
  String g39Title1(Object piece) {
    return 'Mat 1. tahem — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return 'Mat 2. tahem — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'Klíčová figura: $piece na $square. Jeden její tah hru hned ukončí.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'Klíčová figura: $piece na $square. Začni jí — každá odpověď černého skončí matem.';
  }

  @override
  String get g39King => 'Král';

  @override
  String get g39Queen => 'Dáma';

  @override
  String get g39Rook => 'Věž';

  @override
  String get g39Bishop => 'Střelec';

  @override
  String get g39Knight => 'Jezdec';

  @override
  String get g39Pawn => 'Pěšec';

  @override
  String get g39WhiteKing => 'bílý král';

  @override
  String get g39WhiteQueen => 'bílá dáma';

  @override
  String get g39WhiteRook => 'bílá věž';

  @override
  String get g39WhiteBishop => 'bílý střelec';

  @override
  String get g39WhiteKnight => 'bílý jezdec';

  @override
  String get g39WhitePawn => 'bílý pěšec';

  @override
  String get g39BlackKing => 'černý král';

  @override
  String get g39BlackQueen => 'černá dáma';

  @override
  String get g39BlackRook => 'černá věž';

  @override
  String get g39BlackBishop => 'černý střelec';

  @override
  String get g39BlackKnight => 'černý jezdec';

  @override
  String get g39BlackPawn => 'černý pěšec';

  @override
  String get g40Objective =>
      'Seber počítači všechny kameny, nebo mu nenech žádný tah.';

  @override
  String get g40Rule1 => 'Máš červené a začínáš směrem nahoru po desce.';

  @override
  String get g40Rule2 =>
      'Kameny se posouvají o jedno pole šikmo na tmavé pole.';

  @override
  String get g40Rule3 => 'Sousední soupeřův kámen sebereš přeskočením.';

  @override
  String get g40Rule4 => 'Braní je povinné — když můžeš skákat, musíš.';

  @override
  String get g40Rule5 =>
      'Pokud lze v braní pokračovat, musíš pokračovat v témže tahu.';

  @override
  String get g40Rule6 =>
      'Kámen, který dojde na poslední řadu, se stane dámou a táhne oběma směry.';

  @override
  String get g40Tip1 =>
      'Protože je braní povinné, nabídnutým kamenem můžeš počítač zatáhnout tam, kam nechtěl.';

  @override
  String get g40Tip2 => 'Když držíš svou zadní řadu, počítač nedostane dámu.';

  @override
  String get g40Tip3 =>
      'Bez braní a tahu obyčejným kamenem po 80 tahů je hra remíza.';

  @override
  String get g40DrawStatus => 'Remíza — dlouho bez pokroku.';

  @override
  String get g40KeepJumping => 'Skákej dál — musíš.';

  @override
  String get g40MustCapture => 'Musíš brát.';

  @override
  String get g40YourTurn => 'Jsi na tahu — máš červené.';

  @override
  String get g40DrawBanner => 'Ani jedna strana se nepohnula dál';

  @override
  String get g40Won => 'Vyčistil jsi desku';

  @override
  String get g40Lost => 'Počítač vyčistil desku';

  @override
  String get g40RedPiece => 'červený kámen';

  @override
  String get g40RedKing => 'červená dáma';

  @override
  String get g40BlackPiece => 'černý kámen';

  @override
  String get g40BlackKing => 'černá dáma';

  @override
  String get g40Movable => 'může táhnout';

  @override
  String commonColumn(Object column) {
    return 'Sloupec $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'Sloupec $column, karta $position';
  }

  @override
  String get commonFaceDown => 'lícem dolů';

  @override
  String commonFoundation(Object suit) {
    return 'Cílová hromádka: $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$rank ($suit)';
  }

  @override
  String get commonRankAce => 'Eso';

  @override
  String get commonRankJack => 'Kluk';

  @override
  String get commonRankQueen => 'Dáma';

  @override
  String get commonRankKing => 'Král';

  @override
  String get commonSuitSpades => 'piky';

  @override
  String get commonSuitHearts => 'srdce';

  @override
  String get commonSuitDiamonds => 'káry';

  @override
  String get commonSuitClubs => 'kříže';

  @override
  String get commonHome => 'Doma';

  @override
  String get commonNewDeal => 'Nové rozdání';

  @override
  String get commonAllFoundations =>
      'Všechny čtyři cílové hromádky jsou hotové.';

  @override
  String get commonTapDestination => 'Klepni tam, kam má karta jít.';

  @override
  String get commonHint => 'Nápověda';

  @override
  String get commonOpponent => 'Soupeř';

  @override
  String commonPlayingLevel(Object level) {
    return 'Hraješ: $level';
  }

  @override
  String get commonNotRecordedHint => 'Nezapsáno — použita nápověda';

  @override
  String get commonLeft => 'Zbývá';

  @override
  String get commonGiven => 'zadané';

  @override
  String get commonPlayable => 'lze hrát';

  @override
  String get g41Objective =>
      'Vyčisti všech 144 kamenů odebíráním stejných dvojic.';

  @override
  String get g41Rule1 =>
      'Kámen je volný, když na něm nic neleží a má volnou levou nebo pravou stranu.';

  @override
  String get g41Rule2 =>
      'Klepni na dva volné kameny stejného druhu a odeber je.';

  @override
  String get g41Rule3 =>
      'Každá květina se páruje s jinou květinou a každé roční období s jiným obdobím.';

  @override
  String get g41Rule4 =>
      'Když dojdou tahy, zamíchání rozdá zbylé kameny na desce znovu.';

  @override
  String get g41Tip1 =>
      'Každé rozdání lze vyčistit, ale ne každý platný tah vede k výhře.';

  @override
  String get g41Tip2 => 'Nejdřív ber kameny shora a z konců — uvolní nejvíc.';

  @override
  String get g41Tip3 =>
      'Když se zablokuješ, vrať tah; nápověda ukáže dvojici, po které lze ještě dohrát.';

  @override
  String get g41Cleared => 'Deska vyčištěna.';

  @override
  String get g41NoMovesUndo => 'Žádné tahy — vrať tah, nebo zamíchej.';

  @override
  String get g41NoMovesShuffle => 'Žádné tahy — zamíchej a pokračuj.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá $count kamenů.',
      few: 'Zbývají $count kameny.',
      one: 'Zbývá $count kámen.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'Zamíchat';

  @override
  String get g41Shuffles => 'Zamíchání';

  @override
  String get g41NoShuffle => 'Vyčištěno bez míchání';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vyčištěno s $count zamícháními',
      few: 'Vyčištěno se $count zamícháními',
      one: 'Vyčištěno s $count zamícháním',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'Kámen $slot';
  }

  @override
  String get g41Free => 'volný';

  @override
  String get g41Blocked => 'zablokovaný';

  @override
  String get g41Hinted => 'doporučený';

  @override
  String g41Circles(Object number) {
    return 'Kruhy $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'Bambusy $number';
  }

  @override
  String g41Characters(Object number) {
    return 'Znaky $number';
  }

  @override
  String get g41WindEast => 'Východní vítr';

  @override
  String get g41WindSouth => 'Jižní vítr';

  @override
  String get g41WindWest => 'Západní vítr';

  @override
  String get g41WindNorth => 'Severní vítr';

  @override
  String get g41DragonRed => 'Červený drak';

  @override
  String get g41DragonGreen => 'Zelený drak';

  @override
  String get g41DragonWhite => 'Bílý drak';

  @override
  String g41Flower(Object number) {
    return 'Květina $number';
  }

  @override
  String g41Season(Object number) {
    return 'Roční období $number';
  }

  @override
  String get g42Objective =>
      'Postav všechny čtyři cílové hromádky od esa po krále.';

  @override
  String get g42Rule1 =>
      'Klepnutím kartu vezmeš a dalším klepnutím určíš, kam půjde. Zpět vrátí tah; samo se také počítá jako tah.';

  @override
  String get g42Rule2 =>
      'Ve sloupcích se karty skládají sestupně se střídáním barev.';

  @override
  String get g42Rule3 => 'Prázdný sloupec smí začít jen král.';

  @override
  String get g42Rule4 =>
      'Skupina karet se přesune najednou, jen když už je seřazená.';

  @override
  String get g42Rule5 =>
      'Klepnutím na balíček otočíš kartu — nebo tři najednou, z nichž lze hrát jen vrchní, pokud v nabídce zvolíš Lízání po třech. Když balíček dojde, otočí se znovu.';

  @override
  String get g42Tip1 =>
      'Otáčej zakryté karty co nejdřív — zasypaný sloupec je mrtvá váha.';

  @override
  String get g42Tip2 =>
      'Když pošleš kartu na cílovou hromádku moc brzy, můžeš zablokovat jinou, která ji potřebovala. Vždy ji můžeš vzít zpět.';

  @override
  String get g42Tip3 =>
      'Jakmile jsou všechny karty lícem nahoru, dokončení to dohraje.';

  @override
  String get g42EveryCardUp => 'Všechny karty jsou otočené — dokonči to.';

  @override
  String g42HomeCount(Object count) {
    return 'Doma: $count z 52.';
  }

  @override
  String get g42Draw => 'Lízání';

  @override
  String get g42DrawOne => 'Lízat po jedné';

  @override
  String get g42DrawThree => 'Lízat po třech — těžší';

  @override
  String get g42Finish => 'Dokončit';

  @override
  String get g42StockRecycle => 'Balíček je prázdný, klepnutím otoč';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Balíček, $count karet',
      few: 'Balíček, $count karty',
      one: 'Balíček, $count karta',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'Odhazovací';

  @override
  String get g43Objective =>
      'Postav všechny čtyři cílové hromádky od esa po krále.';

  @override
  String get g43Rule1 =>
      'Všechny karty jsou od začátku lícem nahoru — nic není skryté.';

  @override
  String get g43Rule2 => 'Zpět vrátí tah; samo se také počítá jako tah.';

  @override
  String get g43Rule3 =>
      'Ve sloupcích se karty skládají sestupně se střídáním barev.';

  @override
  String get g43Rule4 => 'Prázdný sloupec smí začít jakákoli karta.';

  @override
  String get g43Rule5 => 'Volné pole pojme jednu kartu.';

  @override
  String get g43Rule6 =>
      'Skupinu lze přesunout, jen když by ji volná pole přenesla po jedné kartě.';

  @override
  String get g43Tip1 =>
      'Limit přesunu je (volná pole + 1) × 2 za každý prázdný sloupec, takže volná pole ti vůbec umožňují něco přesouvat.';

  @override
  String get g43Tip2 =>
      'Vyprázdnit sloupec má větší cenu, než se zdá — zdvojnásobí, kolik přesuneš.';

  @override
  String get g43Tip3 =>
      'Skoro každé rozdání lze vyhrát, takže slepá ulička je obvykle špatný tah, ne smůla.';

  @override
  String get g43NoMoves => 'Žádné tahy — rozdej znovu.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Držíš $count karet — klepni na cíl.',
      few: 'Držíš $count karty — klepni na cíl.',
      one: 'Držíš $count kartu — klepni na cíl.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Najednou lze přesunout $count karet.',
      few: 'Najednou lze přesunout $count karty.',
      one: 'Najednou lze přesunout $count kartu.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'Volné pole $number';
  }

  @override
  String get g44Objective =>
      'Postav osm řad od krále po eso. Každá hotová řada zmizí z desky.';

  @override
  String get g44Rule1 =>
      'Kartu přesuň na kartu přesně o jednu hodnotu vyšší — sedmička patří na osmičku.';

  @override
  String get g44Rule2 =>
      'Sestupná řada se přesouvá jako celek, pokud na ní nic neleží.';

  @override
  String get g44Rule3 => 'Prázdný sloupec smí začít jakákoli karta.';

  @override
  String get g44Rule4 =>
      'Rozdáním přibude do každého sloupce karta, ale jen když žádný není prázdný.';

  @override
  String get g44Rule5 => 'Odkrytá zakrytá karta se otočí.';

  @override
  String get g44Tip1 =>
      'Vyprázdni sloupec, když to jde — jen tam může jít král.';

  @override
  String get g44Tip2 =>
      'Před rozdáním zkontroluj, že každý sloupec může kartu přijmout; z nepoužitelného rozdání se těžko zotavuje.';

  @override
  String get g44Tip3 =>
      'Zpět je neomezené až po poslední rozdání, takže zkoušení nic nestojí.';

  @override
  String get g44AllRuns => 'Všech osm řad hotovo.';

  @override
  String get g44HoldingOne => 'Držíš kartu — klepni tam, kam má jít.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Držíš $count karet — klepni tam, kam mají jít.',
      few: 'Držíš $count karty — klepni tam, kam mají jít.',
      one: 'Držíš $count kartu — klepni tam, kam má jít.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'Žádné tahy a není co vrátit.';

  @override
  String get g44FillEmpty => 'Před rozdáním zaplň prázdný sloupec.';

  @override
  String get g44NoMoves => 'Žádné tahy — vrať tah, nebo rozdej.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá $count rozdání',
      few: 'Zbývají $count rozdání',
      one: 'Zbývá $count rozdání',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count karet lícem dolů.',
      few: '$count karty lícem dolů.',
      one: '$count karta lícem dolů.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'Řady';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return 'Hotové řady: $done z $total';
  }

  @override
  String g44Deal(Object count) {
    return 'Rozdat ($count)';
  }

  @override
  String get g44CanDrop => 'lze sem položit';

  @override
  String get g45Objective => 'Měj na konci ve skladu víc kamenů než soupeř.';

  @override
  String get g45Rule1 =>
      'Klepnutím na jeden ze svých šesti důlků vezmeš jeho kameny.';

  @override
  String get g45Rule2 =>
      'Kameny se rozdávají po jednom do důlků proti směru hodin, i do tvého skladu, ale nikdy do soupeřova.';

  @override
  String get g45Rule3 =>
      'Když poslední kámen skončí v tvém skladu, hraješ znovu.';

  @override
  String get g45Rule4 =>
      'Když skončí v prázdném důlku na tvé straně, získáš ho a vše z protějšího důlku.';

  @override
  String get g45Rule5 =>
      'Když jedné straně dojdou kameny, druhá si nechá zbytek.';

  @override
  String get g45Tip1 =>
      'Tahy navíc se řetězí — hledej důlek, jehož počet přesně dosáhne tvého skladu, a pak hledej znovu.';

  @override
  String get g45Tip2 =>
      'Prázdný důlek na tvé straně je past čekající na zajetí.';

  @override
  String get g45Tip3 => 'Hlídej, co tah nechá naproti prázdným důlkům soupeře.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'Vyhráváš $you–$opponent.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'Soupeř vyhrává $opponent–$you.';
  }

  @override
  String g45Draw(Object count) {
    return 'Remíza $count : $count.';
  }

  @override
  String get g45Thinking => 'Soupeř přemýšlí…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Získáno $count kamenů.',
      few: 'Získány $count kameny.',
      one: 'Získán $count kámen.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'Tah navíc — hraj znovu.';

  @override
  String get g45OpponentFreeTurn => 'Soupeř získal tah navíc.';

  @override
  String get g45YourTurn => 'Jsi na tahu — klepni na svůj důlek.';

  @override
  String g45OpponentPit(Object number) {
    return 'Soupeřův důlek $number';
  }

  @override
  String g45YourPit(Object number) {
    return 'Tvůj důlek $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, $count kamenů',
      few: '$place, $count kameny',
      one: '$place, $count kámen',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'Tvůj sklad';

  @override
  String get g45OpponentStore => 'Soupeřův sklad';

  @override
  String get g46Objective => 'Přesuň celý sloupec na jiný kolík.';

  @override
  String get g46Rule1 =>
      'Klepnutím na kolík zvedneš vrchní disk, dalším určíš, kam ho dát.';

  @override
  String get g46Rule2 => 'Najednou se pohybuje jen jeden disk.';

  @override
  String get g46Rule3 => 'Disk nesmí nikdy ležet na menším.';

  @override
  String get g46Rule4 => 'Platí dokončení na kterémkoli z druhých dvou kolíků.';

  @override
  String get g46Tip1 =>
      'N disků zabere nejméně 2^N − 1 tahů: 7 pro tři, 63 pro šest.';

  @override
  String get g46Tip2 =>
      'Abys přesunul N disků, musíš nejdřív uklidit N−1 z cesty — to je celý hlavolam v jedné větě.';

  @override
  String get g46Tip3 => 'Zpět nic nestojí — tah se odečte i z počítadla.';

  @override
  String g46SolvedPerfect(Object count) {
    return 'Vyřešeno na nejméně tahů: $count.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return 'Vyřešeno. Tahy: $moves, navíc: $wasted.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'Zkus disk $disc: $from → $to.';
  }

  @override
  String get g46TapPeg => 'Klepnutím na kolík disk položíš.';

  @override
  String g46MovesLeft(Object count) {
    return 'Odsud nejméně tahů: $count.';
  }

  @override
  String get g46BestPossible => 'Nejméně tahů';

  @override
  String g46PerfectBanner(Object count) {
    return 'Dokonalé — tahy: $count';
  }

  @override
  String g46FewestFor(Object count) {
    return 'Nejméně možných tahů, počet disků: $count';
  }

  @override
  String g46FewestIs(Object count) {
    return '$count je nejmenší možný počet';
  }

  @override
  String get g46Discs => 'Disky';

  @override
  String g46Peg(Object name) {
    return 'Kolík $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'disky $list';
  }

  @override
  String get g46HintTarget => 'cíl nápovědy';

  @override
  String get g47Objective =>
      'Dojdi z levého horního rohu ke hvězdě vpravo dole.';

  @override
  String get g47Rule1 =>
      'Přejetím po bludišti nebo šipkami se posuneš o jedno pole.';

  @override
  String get g47Rule2 => 'Zdi pohyb blokují — projít lze jen otvorem.';

  @override
  String get g47Rule3 =>
      'Mezi dvěma poli vede v každém bludišti právě jedna cesta.';

  @override
  String get g47Rule4 =>
      'Kroky se počítají i zpátky, takže špatná odbočka stojí dvojnásob.';

  @override
  String get g47Tip1 =>
      'Nápověda ukáže další krok nejkratší cesty od tvého místa, ne od startu.';

  @override
  String get g47Tip2 => 'Hra s nápovědou se nezapisuje jako rekord.';

  @override
  String get g47Tip3 =>
      'Sledováním zdi po jedné straně se z dokonalého bludiště vždy dostaneš, i když málokdy nejkratší cestou.';

  @override
  String g47SolvedPerfect(Object count) {
    return 'Vyřešeno na nejméně kroků: $count.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return 'Kroků: $steps, šlo to na $optimal.';
  }

  @override
  String get g47RouteShown => 'Cesta je zobrazená.';

  @override
  String get g47KeepGoing => 'Jen tak dál.';

  @override
  String g47TryMoving(Object direction) {
    return 'Zkus jít $direction.';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'Odsud nejméně kroků: $count.';
  }

  @override
  String get g47BackToStart => 'Zpět na start';

  @override
  String get g47Steps => 'Kroky';

  @override
  String get g47Shortest => 'Nejkratší';

  @override
  String g47PerfectBanner(Object count) {
    return 'Dokonalá cesta — kroky: $count';
  }

  @override
  String g47SolvedBanner(Object count) {
    return 'Vyřešeno, kroky: $count';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'Nejkratší cesta měla kroků: $count';
  }

  @override
  String get g47NewMaze => 'Nové bludiště';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'Bludiště $size×$size. Jsi na řádku $row, sloupci $col. Do cíle kroků: $steps.';
  }

  @override
  String get g47Solve => 'Vyřešit';

  @override
  String g47Move(Object direction) {
    return 'Jít $direction';
  }

  @override
  String get g47Blocked => 'zeď';

  @override
  String get g48Objective =>
      'Sleduj, jak dva vyhledávací algoritmy najdou nejkratší cestu stejnou mřížkou a jak odlišně pracují.';

  @override
  String get g48Rule1 =>
      'Tažením po mřížce kreslíš zdi, klepnutím zeď odstraníš.';

  @override
  String get g48Rule2 => 'Zelený roh je start a červený roh cíl.';

  @override
  String get g48Rule3 =>
      'Prohledávání do šířky se šíří rovnoměrně všemi směry.';

  @override
  String get g48Rule4 =>
      'A* se řídí zbývající vzdáleností, a míří proto k cíli.';

  @override
  String get g48Rule5 =>
      'Oba vždy vrátí nejkratší cestu — liší se v tom, kolik práce na ni potřebují.';

  @override
  String get g48Tip1 =>
      'Spusť oba na stejné mřížce a uvidíš rozdíl: A* obvykle projde jen o málo víc než polovinu polí.';

  @override
  String get g48Tip2 =>
      'Zazdi chodbu a A* ztratí výhodu — odhad pomáhá, jen když je přímý směr zhruba správný.';

  @override
  String get g48Tip3 =>
      'Náhodné mřížky vždy nechávají cestu volnou, takže hledání neselže, dokud ji sám nezavřeš.';

  @override
  String get g48Searching => 'Hledám…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'Nakresli zdi a spusť $algorithm.';
  }

  @override
  String get g48NoRouteRemove => 'Žádná cesta — odeber zeď nebo zamíchej.';

  @override
  String get g48NoRoute => 'K cíli nevede žádná cesta.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm prošel méně polí než $other (rozdíl $count).';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm prošel víc polí než $other (rozdíl $count).';
  }

  @override
  String get g48Same => 'Oba prošly stejný počet polí.';

  @override
  String g48Found(Object steps, Object cells) {
    return 'Cesta nalezena. Kroky: $steps, prošlá pole: $cells.';
  }

  @override
  String get g48LookedAt => 'Prošlo';

  @override
  String get g48Route => 'Cesta';

  @override
  String get g48BestAStar => 'Rekord A*';

  @override
  String g48Run(Object algorithm) {
    return 'Spustit $algorithm';
  }

  @override
  String get g48Random => 'Náhodně';

  @override
  String get g48Clear => 'Vymazat';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm: prošlá pole $cells, cesta: $steps kroků';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: pole $cells · kroky $steps';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'Mřížka, zdi: $walls. Prohledaná pole: $cells.';
  }

  @override
  String get g48NoRouteShown => 'Žádná cesta není zobrazená.';

  @override
  String g48RouteOf(Object steps) {
    return 'Cesta, kroky: $steps.';
  }

  @override
  String get g48BfsDesc => 'Prohledává rovnoměrně všemi směry.';

  @override
  String get g48AStarDesc => 'Míří k cíli pomocí manhattanské vzdálenosti.';

  @override
  String get g49Objective =>
      'Spoj ostrovy mosty tak, aby měl každý přesně svůj počet a všechny ostrovy tvořily jednu skupinu.';

  @override
  String get g49Rule1 =>
      'Klepni na jeden ostrov a pak na druhý, a postavíš mezi nimi most.';

  @override
  String get g49Rule2 =>
      'Dalším klepnutím na stejnou dvojici vznikne dvojitý most, dalším se vymaže.';

  @override
  String get g49Rule3 => 'Mosty vedou jen vodorovně nebo svisle — nikdy šikmo.';

  @override
  String get g49Rule4 => 'Mosty se nesmí křížit ani vést přes ostrov.';

  @override
  String get g49Rule5 =>
      'Ostrov je hotový, když počet jeho mostů odpovídá číslu.';

  @override
  String get g49Tip1 =>
      'Ostrov s 8 musí mít dva mosty do všech čtyř směrů, ty lze vždy bezpečně nakreslit jako první.';

  @override
  String get g49Tip2 =>
      'Dvě jedničky vedle sebe nikdy nespojíš — dvojice by se odřízla od ostatních.';

  @override
  String get g49Tip3 =>
      'Splnit všechna čísla nestačí: ostrovy musí být spojené v jednu skupinu.';

  @override
  String get g49Building => 'Stavím hlavolam…';

  @override
  String get g49Connected => 'Všechny ostrovy spojené.';

  @override
  String g49NeedsMore(Object count) {
    return 'Klepni na jiný ostrov — tomuto chybí mosty: $count.';
  }

  @override
  String get g49IslandDone =>
      'Tento ostrov je hotový. Klepni na jiný a spoj jinde.';

  @override
  String get g49NotConnected =>
      'Čísla sedí, ale ostrovy nejsou všechny propojené.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ostrovů ještě potřebuje mosty.',
      few: '$count ostrovy ještě potřebují mosty.',
      one: '$count ostrov ještě potřebuje mosty.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'Smazat mosty';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'Ostrov na řádku $row, sloupci $col, potřebuje $needed, má $built';
  }

  @override
  String get g49Done => 'hotovo';

  @override
  String get g50Objective =>
      'Vyplň všechna prázdná pole 0 nebo 1 bez porušení pravidel.';

  @override
  String get g50Rule1 =>
      'Klepnutím pole přepínáš: prázdné, 0, 1, znovu prázdné.';

  @override
  String get g50Rule2 =>
      'Vedle sebe nesmí být tři stejné číslice, vodorovně ani svisle.';

  @override
  String get g50Rule3 => 'V každém řádku i sloupci je stejně 0 jako 1.';

  @override
  String get g50Rule4 => 'Žádné dva řádky ani dva sloupce nesmí být stejné.';

  @override
  String get g50Rule5 => 'Zadané číslice jsou stínované a nelze je měnit.';

  @override
  String get g50Tip1 =>
      'Dvojice jako 0 0 vynutí z obou stran 1 — tenhle tah hledej nejdřív.';

  @override
  String get g50Tip2 =>
      'Mezera mezi dvěma stejnými číslicemi, 1 _ 1, musí dostat tu druhou.';

  @override
  String get g50Tip3 =>
      'Když má řádek všechny své 1, každé zbývající pole je 0.';

  @override
  String get g50AllRules => 'Všechna pravidla splněna.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count polí porušuje pravidlo.',
      few: '$count pole porušují pravidlo.',
      one: '$count pole porušuje pravidlo.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'Mřížka je plná, ale něco není v pořádku.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá vyplnit $count polí.',
      few: 'Zbývá vyplnit $count pole.',
      one: 'Zbývá vyplnit $count pole.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'Skrýt chyby';

  @override
  String get commonShowMistakes => 'Zobrazit chyby';

  @override
  String get commonClearEntries => 'Vymazat mé zápisy';

  @override
  String get commonRevealCell => 'Odkrýt pole';

  @override
  String get commonBreaksRule => 'porušuje pravidlo';

  @override
  String get g51Objective =>
      'Zjisti, co který dům má v každé kategorii — a odpověz na otázku.';

  @override
  String get g51Rule1 => 'Domy stojí v řadě, číslované od 1 zleva.';

  @override
  String get g51Rule2 =>
      'Klasika je slavná hádanka o pěti domech. Lehká, Střední a Těžká pokaždé rozdají novou hádanku se 3, 4 nebo 5 domy.';

  @override
  String get g51Rule3 =>
      'Každá hodnota patří právě jednomu domu, takže se v řádku mřížky neopakuje.';

  @override
  String get g51Rule4 => 'Klepnutím na pole přepínáš hodnoty dané kategorie.';

  @override
  String get g51Rule5 => 'Nápovědy stačí k určení jediného uspořádání.';

  @override
  String get g51Tip1 =>
      '„Nor bydlí v prvním domě“ a „v prostředním domě se pije mléko“ rovnou určí pole — začni tam.';

  @override
  String get g51Tip2 => '„Vedle“ znamená z kterékoli strany; „hned vlevo“ ne.';

  @override
  String get g51Tip3 =>
      'Seznam nápověd je po ruce na jedno klepnutí a zvýrazní ty, se kterými tvá mřížka nesouhlasí.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nápověd nesedí.',
      few: '$count nápovědy nesedí.',
      one: '$count nápověda nesedí.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => 'V jednom řádku je hodnota použita dvakrát.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá vyřešit $count polí.',
      few: 'Zbývá vyřešit $count pole.',
      one: 'Zbývá vyřešit $count pole.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'Hádanka';

  @override
  String get g51ClassicOption => 'Klasika (5 domů)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level (domy: $houses, pokaždé nová)';
  }

  @override
  String get g51ClearGrid => 'Vymazat mřížku';

  @override
  String get g51StopChecking => 'Ukončit kontrolu';

  @override
  String get g51CheckWork => 'Zkontrolovat';

  @override
  String get g51StartOver => 'Začít znovu';

  @override
  String get g51NewRiddle => 'Nová hádanka';

  @override
  String get g51ClassicLine => 'Klasická hádanka · 5 domů';

  @override
  String g51SizeLine(Object level, Object houses) {
    return '$level hádanka · domy: $houses';
  }

  @override
  String get g51Grid => 'Mřížka';

  @override
  String get g51Clues => 'Nápovědy';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'Nápověda $number. $clue';
  }

  @override
  String get g51Contradicts => 'Tvá mřížka s tím nesouhlasí.';

  @override
  String g51House(Object number) {
    return 'Dům $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, dům $house';
  }

  @override
  String get g51UsedTwice => 'použito dvakrát';

  @override
  String get g51Wrong => 'špatně';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return 'V domě $house bydlí $who.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$a je $b.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return 'Hned vlevo od domu, kde bydlí $b, bydlí $a.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return 'Vedle domu, kde bydlí $b, bydlí $a.';
  }

  @override
  String g51Question(Object who) {
    return 'Kdo je $who?';
  }

  @override
  String get g51ClassicQuestion => 'Komu patří ryba?';

  @override
  String get g51Classic1 => 'Brit bydlí v červeném domě.';

  @override
  String get g51Classic2 => 'Švéd chová psy.';

  @override
  String get g51Classic3 => 'Dán pije čaj.';

  @override
  String get g51Classic4 => 'Zelený dům stojí hned vlevo od bílého.';

  @override
  String get g51Classic5 => 'Majitel zeleného domu pije kávu.';

  @override
  String get g51Classic6 => 'Kdo kouří Marlboro, chová ptáky.';

  @override
  String get g51Classic7 => 'Majitel žlutého domu kouří Dunhill.';

  @override
  String get g51Classic8 => 'Muž v prostředním domě pije mléko.';

  @override
  String get g51Classic9 => 'Nor bydlí v prvním domě.';

  @override
  String get g51Classic10 => 'Kuřák Blendu bydlí vedle majitele kočky.';

  @override
  String get g51Classic11 => 'Chovatel koní bydlí vedle kuřáka Dunhillu.';

  @override
  String get g51Classic12 => 'Kuřák BlueMasteru pije pivo.';

  @override
  String get g51Classic13 => 'Němec kouří Prince.';

  @override
  String get g51Classic14 => 'Nor bydlí vedle modrého domu.';

  @override
  String get g51Classic15 => 'Kuřák Blendu má souseda, který pije vodu.';

  @override
  String get g51CatNationality => 'Národnost';

  @override
  String get g51CatColour => 'Barva';

  @override
  String get g51CatPet => 'Mazlíček';

  @override
  String get g51CatDrink => 'Nápoj';

  @override
  String get g51CatHobby => 'Koníček';

  @override
  String get g51CatSmoke => 'Cigarety';

  @override
  String get g51VBrit => 'Brit';

  @override
  String get g51VSwede => 'Švéd';

  @override
  String get g51VDane => 'Dán';

  @override
  String get g51VNorwegian => 'Nor';

  @override
  String get g51VGerman => 'Němec';

  @override
  String get g51VItalian => 'Ital';

  @override
  String get g51VRed => 'Červená';

  @override
  String get g51VGreen => 'Zelená';

  @override
  String get g51VWhite => 'Bílá';

  @override
  String get g51VYellow => 'Žlutá';

  @override
  String get g51VBlue => 'Modrá';

  @override
  String get g51VOrange => 'Oranžová';

  @override
  String get g51VDog => 'Pes';

  @override
  String get g51VCat => 'Kočka';

  @override
  String get g51VBird => 'Pták';

  @override
  String get g51VHorse => 'Kůň';

  @override
  String get g51VFish => 'Ryba';

  @override
  String get g51VRabbit => 'Králík';

  @override
  String get g51VTea => 'Čaj';

  @override
  String get g51VCoffee => 'Káva';

  @override
  String get g51VMilk => 'Mléko';

  @override
  String get g51VJuice => 'Džus';

  @override
  String get g51VWater => 'Voda';

  @override
  String get g51VCocoa => 'Kakao';

  @override
  String get g51VBeer => 'Pivo';

  @override
  String get g51VChess => 'Šachy';

  @override
  String get g51VPainting => 'Malování';

  @override
  String get g51VGardening => 'Zahradničení';

  @override
  String get g51VCycling => 'Kolo';

  @override
  String get g51VMusic => 'Hudba';

  @override
  String get g51VReading => 'Čtení';

  @override
  String get g51PBrit => 'Brit';

  @override
  String get g51PSwede => 'Švéd';

  @override
  String get g51PDane => 'Dán';

  @override
  String get g51PNorwegian => 'Nor';

  @override
  String get g51PGerman => 'Němec';

  @override
  String get g51PItalian => 'Ital';

  @override
  String get g51PRed => 'obyvatel červeného domu';

  @override
  String get g51PGreen => 'obyvatel zeleného domu';

  @override
  String get g51PWhite => 'obyvatel bílého domu';

  @override
  String get g51PYellow => 'obyvatel žlutého domu';

  @override
  String get g51PBlue => 'obyvatel modrého domu';

  @override
  String get g51POrange => 'obyvatel oranžového domu';

  @override
  String get g51PDog => 'majitel psa';

  @override
  String get g51PCat => 'majitel kočky';

  @override
  String get g51PBird => 'majitel ptáka';

  @override
  String get g51PHorse => 'majitel koně';

  @override
  String get g51PFish => 'majitel ryby';

  @override
  String get g51PRabbit => 'majitel králíka';

  @override
  String get g51PTea => 'milovník čaje';

  @override
  String get g51PCoffee => 'milovník kávy';

  @override
  String get g51PMilk => 'milovník mléka';

  @override
  String get g51PJuice => 'milovník džusu';

  @override
  String get g51PWater => 'milovník vody';

  @override
  String get g51PCocoa => 'milovník kakaa';

  @override
  String get g51PChess => 'šachista';

  @override
  String get g51PPainting => 'malíř';

  @override
  String get g51PGardening => 'zahradník';

  @override
  String get g51PCycling => 'cyklista';

  @override
  String get g51PMusic => 'hudebník';

  @override
  String get g51PReading => 'čtenář';

  @override
  String get commonClearCell => 'Vymazat pole';

  @override
  String get commonPickCellFirst => 'nejdřív vyber pole';

  @override
  String get commonRepeated => 'dvojité';

  @override
  String commonNumberButton(Object number) {
    return 'Číslo $number';
  }

  @override
  String commonNumberCell(Object number) {
    return 'číslo $number';
  }

  @override
  String get g52Objective =>
      'Umísti dvě hvězdy do každého řádku, sloupce i ohraničené oblasti.';

  @override
  String get g52Rule1 =>
      'Jedním klepnutím dáš hvězdu, dalším označíš pole za vyloučené, dalším vymažeš.';

  @override
  String get g52Rule2 =>
      'Žádné dvě hvězdy se nesmí dotýkat — ani po úhlopříčce.';

  @override
  String get g52Rule3 =>
      'Každý řádek, sloupec i oblast má právě dvě hvězdy, ne víc.';

  @override
  String get g52Rule4 =>
      'Tečky jsou jen tvé poznámky; na pravidla nemají vliv.';

  @override
  String get g52Tip1 =>
      'Oblast stlačená do dvou řádků musí využít oba, takže ostatní pole v nich jsou vyloučená.';

  @override
  String get g52Tip2 =>
      'Jakmile má řádek obě hvězdy, vylouč zbytek — obvykle tím vyřešíš sousední oblast.';

  @override
  String get g52Tip3 =>
      'Hvězda vylučuje všech osm polí kolem, a to je nejsilnější dedukce na desce.';

  @override
  String get g52AllStars => 'Každý řádek, sloupec i oblast má dvě hvězdy.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hvězd porušuje pravidlo.',
      few: '$count hvězdy porušují pravidlo.',
      one: '$count hvězda porušuje pravidlo.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong => 'Všechny hvězdy umístěné, ale něco nesedí.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá umístit $count hvězd.',
      few: 'Zbývá umístit $count hvězdy.',
      one: 'Zbývá umístit $count hvězdu.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'Vymazat mé značky';

  @override
  String get g52Stars => 'Hvězdy';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, $count hvězd',
      few: '$size×$size, $count hvězdy',
      one: '$size×$size, $count hvězda',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'Odkrýt hvězdu';

  @override
  String g52Region(Object region) {
    return 'oblast $region';
  }

  @override
  String get g52Star => 'hvězda';

  @override
  String get g52RuledOut => 'vyloučené';

  @override
  String get g53Objective =>
      'Naplň teploměry tak, aby číslo u každého řádku a sloupce odpovídalo počtu jeho polí se rtutí.';

  @override
  String get g53Rule1 =>
      'Rtuť stoupá od kulaté baňky a nikdy nevynechá mezeru.';

  @override
  String get g53Rule2 =>
      'Klepnutím na pole naplníš teploměr až po ně; dalším klepnutím ho vypustíš pod ně.';

  @override
  String get g53Rule3 => 'Teploměr může být prázdný, plný nebo cokoli mezi.';

  @override
  String get g53Rule4 => 'Každé pole na desce patří právě jednomu teploměru.';

  @override
  String get g53Tip1 =>
      'Řádek s číslem rovným své šířce musí být plný, což určuje spodek všech teploměrů, které ho protínají.';

  @override
  String get g53Tip2 =>
      'Nula vyprázdní všechny baňky v řadě — a co nejde naplnit v baňce, nejde ani nad ní.';

  @override
  String get g53Tip3 =>
      'Postupuj od baněk: rtuť musí dojít na pole, než se naplní cokoli za ním.';

  @override
  String get g53AllMatch => 'Všechny řádky i sloupce sedí.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count řad má moc rtuti.',
      few: '$count řady mají moc rtuti.',
      one: '$count řada má moc rtuti.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count řad ještě nesedí.',
      few: '$count řady ještě nesedí.',
      one: '$count řada ještě nesedí.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'Vypustit všechny teploměry';

  @override
  String get g53LinesLeft => 'Zbývající řady';

  @override
  String get g53FillOne => 'Naplnit jeden teploměr';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'Sloupec $column potřebuje $needed, má $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'Řádek $row potřebuje $needed, má $has';
  }

  @override
  String g53Thermometer(Object number) {
    return 'teploměr $number';
  }

  @override
  String get g53Bulb => 'baňka';

  @override
  String get g53Tip => 'hrot';

  @override
  String get g53Middle => 'střed';

  @override
  String get g53Filled => 'naplněné';

  @override
  String get g54Rule2 =>
      'Vedle sebe nesmí být tři stejné číslice, vodorovně ani svisle.';

  @override
  String get g54Rule5 => 'Stínované číslice jsou zadané a nelze je měnit.';

  @override
  String get g54Tip1 =>
      'Dvojice jako 1 1 vynutí z obou stran 0 — hledej je nejdřív.';

  @override
  String get g54Tip2 =>
      'Mezera mezi stejnými číslicemi, 0 _ 0, musí dostat tu druhou.';

  @override
  String get g54Tip3 =>
      'Denní hlavolam je pro všechny stejný, takže vyřešený zůstane vyřešený do zítřka.';

  @override
  String get g54DailyDone => 'Dnešní hlavolam je hotový. Zítra bude nový.';

  @override
  String get g54Today => 'Dnes';

  @override
  String get g54Daily => 'Denní';

  @override
  String get g54Practice => 'Trénink';

  @override
  String g54DailyNumber(Object day) {
    return 'Denní #$day';
  }

  @override
  String get g55Objective =>
      'Vyplň mřížku výškami budov tak, aby číslo na okraji odpovídalo počtu budov viditelných z té strany.';

  @override
  String get g55Rule1 =>
      'Každý řádek i sloupec použije každou výšku od 1 po velikost mřížky právě jednou.';

  @override
  String get g55Rule2 => 'Budovu je vidět, dokud před ní nestojí vyšší.';

  @override
  String get g55Rule3 =>
      'Klepni na pole a pak na výšku. Dalším klepnutím na stejnou výšku ji vymažeš.';

  @override
  String get g55Rule4 =>
      'Čísla kolem mřížky počítají budovy viditelné při pohledu dovnitř.';

  @override
  String get g55Tip1 =>
      'Číslo 1 znamená, že nejvyšší budova stojí hned u toho okraje.';

  @override
  String get g55Tip2 =>
      'Číslo rovné velikosti mřížky znamená, že řada stoupá: 1, 2, 3 a tak dál.';

  @override
  String get g55Tip3 =>
      'Číslo 2 na 4×4 vylučuje nejvyšší budovu ze dvou polí nejblíž tomuto okraji.';

  @override
  String get g55AllClues => 'Všechna čísla sedí.';

  @override
  String get g55HeightRepeated => 'V řádku nebo sloupci se opakuje výška.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count řad neodpovídá číslu.',
      few: '$count řady neodpovídají číslu.',
      one: '$count řada neodpovídá číslu.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'Vyber výšku pro toto pole.';

  @override
  String g55HeightButton(Object height) {
    return 'Výška $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'výška $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'Horní číslo $number: vidět $clue, teď $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'Dolní číslo $number: vidět $clue, teď $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'Levé číslo $number: vidět $clue, teď $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'Pravé číslo $number: vidět $clue, teď $visible';
  }

  @override
  String get g55NoMatch => 'nesedí';

  @override
  String get g56Objective =>
      'Vyplň mřížku tak, aby každý řádek i sloupec obsahoval každou hodnotu jednou a platila všechna znaménka mezi poli.';

  @override
  String get g56Rule1 =>
      'V řádku i sloupci mřížky N×N je každá hodnota od 1 do N jednou.';

  @override
  String get g56Rule2 => 'Znaménka mezi poli ukazují hrotem na menší hodnotu.';

  @override
  String get g56Rule3 =>
      'Klepni na pole a pak na hodnotu. Dalším klepnutím na stejnou hodnotu ji vymažeš.';

  @override
  String get g56Rule4 =>
      'Zadaných polí je jen pár — většinu hlavolamu nesou znaménka.';

  @override
  String get g56Tip1 =>
      'Řetěz znamének mířících stejným směrem určí celou řadu: na 5×5 může a < b < c < d < e být jen 1 2 3 4 5.';

  @override
  String get g56Tip2 =>
      'Pole na větší straně znaménka nikdy není 1 a na menší straně nikdy N.';

  @override
  String get g56Tip3 =>
      'Každé znaménko v hlavolamu je potřeba — můžeš-li některé ignorovat, někde máš chybu.';

  @override
  String get g56AllSigns => 'Všechna znaménka platí.';

  @override
  String get g56ValueRepeated => 'V řádku nebo sloupci se opakuje hodnota.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count znamének neplatí.',
      few: '$count znaménka neplatí.',
      one: '$count znaménko neplatí.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'Vyber hodnotu pro toto pole.';

  @override
  String g56ValueButton(Object value) {
    return 'Hodnota $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'hodnota $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'Znaménko mezi řádkem $row1, sloupcem $col1 a řádkem $row2, sloupcem $col2: první je menší';
  }

  @override
  String get g56Contradicted => 'porušené';

  @override
  String get g57Objective =>
      'Vyplň mřížku čísly od 1 tak, aby se každé číslo dotýkalo následujícího.';

  @override
  String get g57Rule1 =>
      'Dotek platí i po úhlopříčce, takže číslo má až osm sousedů.';

  @override
  String get g57Rule2 =>
      'Každé pole se použije právě jednou a každé číslo se objeví jednou.';

  @override
  String get g57Rule3 =>
      'Klepni na pole a pak na číslo. Dalším klepnutím na stejné číslo ho vymažeš.';

  @override
  String get g57Rule4 => 'První a poslední číslo jsou vždy zadané.';

  @override
  String get g57Tip1 =>
      'Postupuj od zadaného čísla — další číslo může být jen u jeho sousedů.';

  @override
  String get g57Tip2 =>
      'Když jsou dvě zadaná čísla blízko sebe, spočítej pole mezi nimi: mezeru musíš překlenout přesně.';

  @override
  String get g57Tip3 =>
      'Rohové pole má jen tři sousedy, takže řetěz jím obvykle musí projít.';

  @override
  String get g57ChainDone => 'Řetěz je celý spojený.';

  @override
  String get g57NumberTwice => 'Některé číslo je použité víckrát.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count čísel se nedotýká dalšího.',
      few: '$count čísla se nedotýkají dalšího.',
      one: '$count číslo se nedotýká dalšího.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'Vyber číslo pro toto pole.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá $count polí — další je $next.',
      few: 'Zbývají $count pole — další je $next.',
      one: 'Zbývá $count pole — další je $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'už umístěné';

  @override
  String get g57NextNeeded => 'potřebné jako další';

  @override
  String get g57NotTouchingNext => 'nedotýká se dalšího';

  @override
  String get g58Objective =>
      'Vyplň mřížku čísly od 1 tak, aby každé číslo sousedilo s následujícím.';

  @override
  String get g58Rule1 =>
      'Sousedit znamená jen vodorovně nebo svisle — šikmo se nepočítá.';

  @override
  String get g58Tip1 =>
      'Se čtyřmi směry má rohové pole dva sousedy — řetěz tam musí zatočit.';

  @override
  String get g58Tip2 =>
      'Mezi dvěma zadanými čísly, která se liší o dvě, je právě jedno pole a musí sousedit s oběma.';

  @override
  String get g58Tip3 =>
      'Je to Hidato bez úhlopříček, takže každý krok je mnohem jednoznačnější.';

  @override
  String get g59Objective =>
      'Vyplň mřížku tak, aby každý řádek i sloupec obsahoval každou číslici jednou a každá klec dala svůj cíl.';

  @override
  String get g59Rule1 =>
      'Klepni na pole a pak na číslici, kterou tam chceš dát.';

  @override
  String get g59Rule2 =>
      'Klec je skupina s tučným obrysem; popisek se čte nejdřív operace, například +12 nebo ×24.';

  @override
  String get g59Rule3 => 'U odčítání a dělení nezáleží na pořadí.';

  @override
  String get g59Rule4 => 'Klec s pouhým číslem obsahuje právě tuto číslici.';

  @override
  String get g59Tip1 =>
      'Klec o dvou polích s velkým součinem má obvykle jen jednu vhodnou dvojici.';

  @override
  String get g59Tip2 =>
      'Začni tam, kde se klec kříží s téměř plným řádkem — klec zúží číslici a řádek vyloučí ostatní.';

  @override
  String get g59Tip3 =>
      'Calcudoku je stejný hlavolam jako Matematické klece, jen operace je napsaná první.';

  @override
  String get g60Objective =>
      'Vyplň každou oblast čísly od 1 po její velikost tak, aby se žádná dvě stejná čísla nedotýkala.';

  @override
  String get g60Rule1 =>
      'Oblast o třech polích obsahuje 1, 2 a 3 — každé právě jednou.';

  @override
  String get g60Rule2 =>
      'Dotek platí i po úhlopříčce, takže číslo má až osm sousedů, kde se nesmí opakovat.';

  @override
  String get g60Rule4 => 'Zadaná čísla jsou tučná a nelze je měnit.';

  @override
  String get g60Tip1 =>
      'Začni nejmenšími oblastmi. Oblast o dvou polích má jen dvě možnosti.';

  @override
  String get g60Tip2 =>
      'Jednička vylučuje 1 ve všech osmi polích kolem, což často hned vyřeší sousední oblast.';

  @override
  String get g60Tip3 =>
      'Když velká oblast obtéká malou, malá se obvykle vyřeší dřív.';

  @override
  String get g60AllRegions => 'Všechny oblasti jsou správně vyplněné.';

  @override
  String get g60RepeatedInRegion => 'V jedné oblasti se opakuje číslo.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dvojic dotýkajících se polí má stejné číslo.',
      few: '$count dvojice dotýkajících se polí mají stejné číslo.',
      one: '$count dvojice dotýkajících se polí má stejné číslo.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'Tato oblast má čísla 1 až $highest — vyber jedno.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá $count polí.',
      few: 'Zbývají $count pole.',
      one: 'Zbývá $count pole.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'na tuto oblast příliš velké';

  @override
  String g60Region(Object region, Object size) {
    return 'oblast $region, pole: $size';
  }

  @override
  String get g61Objective =>
      'Rozděl celou mřížku na oblasti, jednu kolem každé tečky, aby každá po otočení o půl kola kolem své tečky vypadala stejně.';

  @override
  String get g61Rule1 =>
      'Každé pole patří právě do jedné oblasti a každá oblast má právě jednu tečku.';

  @override
  String get g61Rule2 =>
      'Oblast se nesmí změnit otočením o 180° kolem své tečky.';

  @override
  String get g61Rule3 =>
      'Oblast musí být souvislá — pole dotýkající se jen rohem spojená nejsou.';

  @override
  String get g61Rule4 =>
      'Klepnutím dáš pole nejbližší galaxii, která ho může vzít. Dalším klepnutím projdeš ostatní, dlouhým stisknutím ho vymažeš.';

  @override
  String get g61Tip1 =>
      'Každé klepnutí zabere pole i jeho zrcadlový obraz, takže vždy umísťuješ souměrnou dvojici.';

  @override
  String get g61Tip2 =>
      'Začni v rozích a u okrajů. Pole u okraje může patřit jen tečce u stejného okraje, takže často je jen jedna možnost.';

  @override
  String get g61Tip3 =>
      'Tečka uprostřed pole může mít to pole sama; tečka na hraně nebo rohu vlastní vždy aspoň dvě nebo čtyři.';

  @override
  String get g61AllWhole => 'Všechny galaxie jsou celé a souměrné.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count galaxií není souvislých.',
      few: '$count galaxie nejsou souvislé.',
      one: '$count galaxie není souvislá.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count polí nemá ve své galaxii zrcadlový protějšek.',
      few: '$count pole nemají ve své galaxii zrcadlový protějšek.',
      one: '$count pole nemá ve své galaxii zrcadlový protějšek.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => 'Všechna pole jsou zabraná — zkontroluj tvary.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá zabrat $count polí. Plníš galaxii $galaxy.',
      few: 'Zbývá zabrat $count pole. Plníš galaxii $galaxy.',
      one: 'Zbývá zabrat $count pole. Plníš galaxii $galaxy.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'Vymazat mé přiřazení';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count galaxií',
      few: '$size×$size · $count galaxie',
      one: '$size×$size · $count galaxie',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return 'Galaxie $number';
  }

  @override
  String g61GalaxyCell(Object number) {
    return 'galaxie $number';
  }

  @override
  String get g61Unclaimed => 'volné';

  @override
  String get g61Dot => 'tečka';

  @override
  String g61OutOfReach(Object number) {
    return 'mimo dosah galaxie $number';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count možností',
      few: '$count možnosti',
      one: '$count možnost',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'Vybarvi každé pole světle nebo tmavě tak, aby každá barva tvořila jednu souvislou oblast a žádný čtverec 2×2 nebyl jednobarevný.';

  @override
  String get g62Rule1 =>
      'Souvislé znamená spojené hranami — dotek rohem se nepočítá.';

  @override
  String get g62Rule2 =>
      'Každé pole dostane jednu z barev; žádné nezůstane prázdné.';

  @override
  String get g62Rule3 =>
      'Klepnutím pole přepínáš: prázdné, světlé, tmavé, prázdné.';

  @override
  String get g62Rule4 => 'Zadaná pole jsou označená a nelze je měnit.';

  @override
  String get g62Tip1 =>
      'Hledej pole, kde by jedna barva vytvořila blok 2×2. Pak je druhá barva vynucená.';

  @override
  String get g62Tip2 =>
      'Barvu nelze odříznout. Pokud by obarvení pole rozdělilo oblast na dvě, musí mít druhou barvu.';

  @override
  String get g62Tip3 =>
      'Rohy jsou dobrý začátek: roh a jeho dva sousedé se často navzájem určí.';

  @override
  String get g62AllWhole => 'Obě oblasti jsou celé a bez bloku 2×2.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count čtverců 2×2 je jednobarevných.',
      few: '$count čtverce 2×2 jsou jednobarevné.',
      one: '$count čtverec 2×2 je jednobarevný.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'Světlá oblast je rozdělená na víc částí.';

  @override
  String get g62DarkSplit => 'Tmavá oblast je rozdělená na víc částí.';

  @override
  String get g62BothSplit => 'Obě oblasti jsou rozdělené na víc částí.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá vybarvit $count polí.',
      few: 'Zbývá vybarvit $count pole.',
      one: 'Zbývá vybarvit $count pole.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'Vymazat mé barvy';

  @override
  String get g62Light => 'světlé';

  @override
  String get g62Dark => 'tmavé';

  @override
  String get g62InBlock => 'v jednobarevném čtverci 2 × 2';

  @override
  String get g63Objective =>
      'Celá sada domina leží lícem nahoru, ale chybí čáry mezi kostkami. Spoj sousední pole a najdi všechny kostky.';

  @override
  String get g63Rule1 => 'Každá kostka zakrývá dvě pole se společnou hranou.';

  @override
  String get g63Rule2 =>
      'Každá kostka sady se objeví právě jednou, takže žádné dvě dvojice nesmí být stejné.';

  @override
  String get g63Rule3 => 'Každé pole patří právě jedné kostce.';

  @override
  String get g63Rule4 =>
      'Klepni na pole a pak na sousední a spojíš je; dvojím klepnutím na spojené pole je rozdělíš.';

  @override
  String get g63Tip1 =>
      'Začni dvojicí čísel, která je v mřížce jen jednou — ta kostka má jen jedno možné místo.';

  @override
  String get g63Tip2 =>
      'Přehled dole ukazuje, které kostky ještě chybí. Vyplatí se sledovat číslo, které je na málo místech.';

  @override
  String get g63Tip3 =>
      'Rohové pole má jen dva sousedy, takže se často vyřeší brzy.';

  @override
  String get g63AllFound => 'Všechny kostky jsou na místě.';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'Víc než jednou použito: $dominoes.';
  }

  @override
  String get g63TapNeighbour => 'Teď klepni na sousední pole.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá najít $count kostek.',
      few: 'Zbývá najít $count kostky.',
      one: 'Zbývá najít $count kostku.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'Vymazat mé dvojice';

  @override
  String g63Set(Object range) {
    return 'Sada $range';
  }

  @override
  String get g63RevealDomino => 'Odkrýt kostku';

  @override
  String g63Domino(Object low, Object high) {
    return 'Kostka $low $high';
  }

  @override
  String get g63ToFind => 'zbývá najít';

  @override
  String get g63Found => 'nalezeno';

  @override
  String get g63Paired => 'spárované';

  @override
  String get g63Unpaired => 'nespárované';

  @override
  String get g63Duplicate => 'dvojitá kostka';

  @override
  String get g64Objective =>
      'Nakresli jednu uzavřenou smyčku přes kolečka. Vede mezi sousedními poli, nikdy se nekříží a nemusí projít všemi poli.';

  @override
  String get g64Rule1 =>
      'Bílé kolečko: smyčka projde rovně a aspoň v jednom z polí na obou stranách musí zatočit.';

  @override
  String get g64Rule2 =>
      'Černé kolečko: smyčka v kolečku zatočí a v obou polích po stranách musí vést rovně.';

  @override
  String get g64Rule3 =>
      'Klepnutím mezi dvě sousední pole úsek nakreslíš nebo smažeš.';

  @override
  String get g64Rule4 => 'Každé kolečko musí ležet na smyčce.';

  @override
  String get g64Tip1 =>
      'Černé kolečko na okraji mřížky má jen jednu možnost zatočení, začni tam.';

  @override
  String get g64Tip2 =>
      'Dvě bílá kolečka vedle sebe musí vést rovně, takže smyčka projde oběma rovně a hned za nimi zatočí.';

  @override
  String get g64Tip3 =>
      'Černé kolečko potřebuje na každé straně dvě pole rovně, takže nemůže být u okraje ve směru, kterým vede.';

  @override
  String get g64AllDone => 'Jedna smyčka a všechna kolečka splněná.';

  @override
  String get g64TapBetween => 'Klepnutím mezi dvě pole nakreslíš úsek.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count polí má víc než dva úseky.',
      few: '$count pole mají víc než dva úseky.',
      one: '$count pole má víc než dva úseky.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count volných konců — smyčka se musí uzavřít.',
      few: '$count volné konce — smyčka se musí uzavřít.',
      one: '$count volný konec — smyčka se musí uzavřít.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count koleček není splněno.',
      few: '$count kolečka nejsou splněná.',
      one: '$count kolečko není splněné.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nakresleno $count úseků.',
      few: 'Nakresleny $count úseky.',
      one: 'Nakreslen $count úsek.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'Vymazat mou smyčku';

  @override
  String get g64Circles => 'Kolečka';

  @override
  String get g64RevealSegment => 'Odkrýt úsek';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'Úsek mezi řádkem $row1, sloupcem $col1 a řádkem $row2, sloupcem $col2';
  }

  @override
  String get g64Drawn => 'nakreslený';

  @override
  String get g65Objective =>
      'Vystínuj některá pole tak, aby se každého očíslovaného rohu dotýkal přesně ten počet stínovaných polí a nestínovaná zůstala spojená.';

  @override
  String get g65Rule1 =>
      'Číslo leží na rohu, ne v poli, a počítá pole kolem rohu — čtyři uvnitř mřížky, dvě na okraji, jedno v rohu mřížky.';

  @override
  String get g65Rule2 =>
      'Nestínovaná pole tvoří potok a ten musí být celý: pole spojená hranami, nikdy jen rohem.';

  @override
  String get g65Rule3 =>
      'Klepnutím pole přepínáš: prázdné, stínované, volné, prázdné.';

  @override
  String get g65Rule4 =>
      'Označení pole jako volného je tvá poznámka a podle ní se potok posuzuje.';

  @override
  String get g65Tip1 => 'Nula hned určí všechna pole kolem a čtyřka taky.';

  @override
  String get g65Tip2 =>
      'Roh mřížky se dotýká jediného pole, takže jeho číslo je přímo odpověď pro to pole.';

  @override
  String get g65Tip3 =>
      'Pozor na stínovanou úhlopříčku: dvě pole dotýkající se jen rohem potok nespojí, takže ho úhlopříčka rozdělí.';

  @override
  String get g65AllDone => 'Všechny rohy sedí a potok je celý.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rohů už nejde splnit.',
      few: '$count rohy už nejde splnit.',
      one: '$count roh už nejde splnit.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'Potok je rozdělený na víc částí.';

  @override
  String get g65AllDecided => 'Všechna pole jsou rozhodnutá — zkontroluj rohy.';

  @override
  String get g65ClearShading => 'Vymazat mé stínování';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'Roh $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => 'nelze splnit';

  @override
  String get g65Clear => 'volné';

  @override
  String get g65BesideBroken => 'vedle rohu, který nelze splnit';

  @override
  String get commonTurn => 'Otočit';

  @override
  String get commonFlip => 'Překlopit';

  @override
  String get commonPickPieceFirst => 'Nejdřív vyber dílek.';

  @override
  String get commonPieceNoFit => 'Ten dílek se tam nevejde.';

  @override
  String commonPiece(Object name) {
    return 'Dílek $name';
  }

  @override
  String get commonInTray => 'v zásobníku';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'na desce: řádek $row, sloupec $col';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'otočení $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return 'Umístěné dílky: $placed z $total.';
  }

  @override
  String get g66Objective =>
      'Kolem každého čísla vybarvi obdélník tak velký, jak číslo říká, a nevybarvenou vodu nech v jednom celku.';

  @override
  String get g66Rule1 =>
      'Každý vybarvený blok je obdélník s právě jedním číslem a jeho obsah se tomu číslu rovná.';

  @override
  String get g66Rule2 =>
      'Dva vybarvené obdélníky se nikdy nedotýkají, ani rohem.';

  @override
  String get g66Rule3 => 'Všechna nevybarvená pole musí být spojená hranami.';

  @override
  String get g66Rule4 => 'Žádný blok 2×2 nesmí být celý nevybarvený.';

  @override
  String get g66Rule5 =>
      'Klepnutím pole přepínáš: prázdné, voda, vybarvené, prázdné.';

  @override
  String get g66Tip1 =>
      'Jednička je sama sobě obdélníkem, takže všechna pole kolem jsou voda.';

  @override
  String get g66Tip2 =>
      'Nejvíc pomáhá pravidlo o 2×2: každý vodní blok 2×2 znamená, že do něj musí zasáhnout obdélník.';

  @override
  String get g66Tip3 =>
      'Číslo u okraje má méně možných tvarů — šestka jedno pole od strany může být jen 2×3.';

  @override
  String get g66AllDone => 'Všechny obdélníky sedí a voda je celá.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bloků 2×2 je celých z vody.',
      few: '$count bloky 2×2 jsou celé z vody.',
      one: '$count blok 2×2 je celý z vody.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'Některý vybarvený blok není obdélník.';

  @override
  String get g66WrongNumber => 'Některý vybarvený blok neodpovídá číslu.';

  @override
  String get g66CornerTouch => 'Dva vybarvené bloky se dotýkají rohem.';

  @override
  String get g66WaterSplit => 'Voda je rozdělená na víc částí.';

  @override
  String get g66AllDecided =>
      'Všechna pole jsou rozhodnutá — zkontroluj obdélníky.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá rozhodnout $count polí.',
      few: 'Zbývá rozhodnout $count pole.',
      one: 'Zbývá rozhodnout $count pole.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'voda';

  @override
  String get g67Objective =>
      'Umísti černé trojúhelníky do bílých polí tak, aby každá zbylá bílá plocha byla obdélník — rovný nebo pootočený o 45°.';

  @override
  String get g67Rule1 =>
      'Trojúhelník vyplní půl pole rozříznutého z rohu do rohu. V poli je nejvýš jeden.';

  @override
  String get g67Rule2 =>
      'Číslo na černé zdi udává počet trojúhelníků v polích hned vedle.';

  @override
  String get g67Rule3 =>
      'Klepnutím u rohu pole tam dáš trojúhelník; dalším klepnutím na stejný roh ho odebereš.';

  @override
  String get g67Rule4 =>
      'Klepnutím doprostřed pole ho označíš tečkou jako poznámku, že tam trojúhelník nepatří.';

  @override
  String get g67Tip1 => 'Nula znamená, že všechna sousední pole zůstanou bílá.';

  @override
  String get g67Tip2 =>
      'Pootočené obdélníky mají trojúhelníky po celém obvodu — čtyři vytvoří nejmenší kosočtverec.';

  @override
  String get g67Tip3 =>
      'Bílý roh nesmí být nikdy ostrý: když by plocha končila klínem 45°, v okolí je něco špatně.';

  @override
  String get g67AllDone => 'Každá bílá plocha je obdélník.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count čísel už nejde splnit.',
      few: '$count čísla už nejde splnit.',
      one: '$count číslo už nejde splnit.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle => 'Některá bílá plocha už nemůže být obdélník.';

  @override
  String get g67TapCorner => 'Klepni na roh pole a umísti trojúhelník.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Umístěno $count trojúhelníků.',
      few: 'Umístěny $count trojúhelníky.',
      one: 'Umístěn $count trojúhelník.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'Vymazat mé trojúhelníky';

  @override
  String get g67Triangles => 'Trojúhelníky';

  @override
  String g67WallNumbered(Object number) {
    return 'zeď s číslem $number';
  }

  @override
  String get g67CannotMeet => 'nelze splnit';

  @override
  String get commonSatisfied => 'splněno';

  @override
  String get g67TriNE => 'trojúhelník v pravém horním rohu';

  @override
  String get g67TriSE => 'trojúhelník v pravém dolním rohu';

  @override
  String get g67TriSW => 'trojúhelník v levém dolním rohu';

  @override
  String get g67TriNW => 'trojúhelník v levém horním rohu';

  @override
  String get g67Dotted => 's tečkou';

  @override
  String get g67BreaksRectangle => 'kazí obdélník';

  @override
  String get g68Objective =>
      'Umísťuj dílky na desku a maž řady, jak dlouho vydržíš.';

  @override
  String get g68Rule1 =>
      'Přetáhni dílek ze zásobníku na desku. Nebo na dílek klepni a pak klepni, kam má přijít jeho střed.';

  @override
  String get g68Rule2 => 'Plný řádek nebo sloupec se hned vymaže.';

  @override
  String get g68Rule3 =>
      'Dílky nelze otáčet. Nová trojice přijde, až umístíš všechny tři.';

  @override
  String get g68Rule4 => 'Hra končí, když se žádný zbývající dílek nevejde.';

  @override
  String get g68Rule5 =>
      'Každé umístěné pole je za 1 bod. Řada je za 10 a víc řad najednou za víc: 30 za dvě, 60 za tři.';

  @override
  String get g68Tip1 =>
      'Nech si místo na velký čtverec 3×3 a rovnou pětku — potřebují nejvíc prostoru.';

  @override
  String get g68Tip2 =>
      'Vymazání řádku a sloupce najednou se počítá jako dvě řady.';

  @override
  String get g68NoRoom => 'Pro žádný dílek už není místo.';

  @override
  String get g68TapMiddle => 'Klepni, kam má přijít střed dílku.';

  @override
  String get g68DragHint =>
      'Přetáhni dílek na desku, nebo klepni na dílek a pak na pole.';

  @override
  String get g68Lines => 'Řady';

  @override
  String get g68NoRoomBanner => 'Došlo místo';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Konečné skóre: $score · $count řad',
      few: 'Konečné skóre: $score · $count řady',
      one: 'Konečné skóre: $score · $count řada',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'obsazené';

  @override
  String g68PieceOf(Object number) {
    return 'Dílek $number ze 3';
  }

  @override
  String get g68Placed => 'umístěný';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count polí',
      few: '$count pole',
      one: '$count pole',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return 'šířka $width, výška $height';
  }

  @override
  String get g68FitsNowhere => 'nikam se nevejde';

  @override
  String get g69Objective =>
      'Vyplň tmavou siluetu přesně všemi sedmi dílky: dvěma velkými trojúhelníky, středním, dvěma malými, čtvercem a rovnoběžníkem.';

  @override
  String get g69Rule1 =>
      'Přetáhni dílek ze zásobníku na desku, nebo na něj klepni a pak klepni na desku.';

  @override
  String get g69Rule2 =>
      'Dílek na desce přesuneš tažením. Klepnutím ho vybereš.';

  @override
  String get g69Rule3 =>
      'Vybraný dílek otoč o čtvrt otáčky, překlop ho nebo ho tlačítky pod deskou vrať do zásobníku.';

  @override
  String get g69Rule4 =>
      'Dílky se nesmí překrývat ani přečnívat. Platí každé uspořádání, které tvar vyplní.';

  @override
  String get g69Tip1 =>
      'Nejdřív umísti dva velké trojúhelníky — určí většinu tvaru.';

  @override
  String get g69Tip2 => 'Překlopením se mění jen rovnoběžník.';

  @override
  String get g69Tip3 =>
      'Obrazec je oproti obvyklému obrázku otočený o 45°, takže klasický čtverec stojí na rohu.';

  @override
  String get g69Filled => 'Silueta je vyplněná.';

  @override
  String get g69Overlap => 'Dva dílky se překrývají.';

  @override
  String get g69Spill => 'Některý dílek přečnívá z tvaru.';

  @override
  String get g69DragHint => 'Přetáhni dílek na siluetu.';

  @override
  String get g69BackToTray => 'Zpět do zásobníku';

  @override
  String g69Board(Object name, Object covered) {
    return 'Deska, silueta $name, zakryto $covered ze 32 částí';
  }

  @override
  String get g69PieceLarge => 'velký trojúhelník';

  @override
  String get g69PieceMedium => 'střední trojúhelník';

  @override
  String get g69PieceSmall => 'malý trojúhelník';

  @override
  String get g69PieceSquare => 'čtverec';

  @override
  String get g69PieceParallelogram => 'rovnoběžník';

  @override
  String get g69Square => 'Čtverec';

  @override
  String get g69Rectangle => 'Obdélník';

  @override
  String get g69Triangle => 'Trojúhelník';

  @override
  String get g69Parallelogram => 'Rovnoběžník';

  @override
  String get g69Trapezoid => 'Lichoběžník';

  @override
  String get g69House => 'Dům';

  @override
  String get g69Arrow => 'Šipka';

  @override
  String get g69Hexagon => 'Šestiúhelník';

  @override
  String get g69Sailboat => 'Plachetnice';

  @override
  String get g69Tent => 'Stan';

  @override
  String get g69Steps => 'Schody';

  @override
  String get g69Bridge => 'Most';

  @override
  String get g69LetterT => 'Písmeno T';

  @override
  String get g69Boot => 'Bota';

  @override
  String get g69Rocket => 'Raketa';

  @override
  String get g69Hourglass => 'Hodiny';

  @override
  String get g69Lamp => 'Lampa';

  @override
  String get g69Chevron => 'Krokev';

  @override
  String get g69Signpost => 'Rozcestník';

  @override
  String get g69Turtle => 'Želva';

  @override
  String get g70Objective =>
      'Vlož všech dvanáct pentomin do obdélníku bez mezer a překryvů.';

  @override
  String get g70Rule1 =>
      'Vyber dílek ze zásobníku. Otoč ho nebo překlop tlačítky a přetáhni na desku, nebo klepni, kam má přijít jeho střed.';

  @override
  String get g70Rule2 => 'Klepnutím na dílek na desce ho zase vezmeš.';

  @override
  String get g70Rule3 =>
      'Každá deska má přesně 60 polí — dvanáct dílků po pěti.';

  @override
  String get g70Rule4 =>
      'Čas běží od prvního dílku. Nejlepší čas se ukládá pro každou desku.';

  @override
  String get g70Tip1 =>
      'Nejdřív zaplň rohy a okraje; X a U se tam kladou těžko.';

  @override
  String get g70Tip2 =>
      'Uzavřenou mezeru, jejíž počet polí není násobkem pěti, nikdy nezaplníš — nápověda ti řekne, že dílky nejde doplnit.';

  @override
  String get g70Tip3 => '3×20 má jen dvě řešení. 6×10 jich má 2 339.';

  @override
  String get g70NoAnswer =>
      'Tyto dílky tu nemohou zůstat všechny — žádné řešení je nenechá.';

  @override
  String get commonHintTimeout =>
      'Nápovědu se nepodařilo včas najít. Zkus to znovu.';

  @override
  String get g70AllFit => 'Všech dvanáct dílků sedí.';

  @override
  String get g70TurnHint =>
      'Otoč nebo překlop ho a přetáhni, nebo klepni na místo.';

  @override
  String commonLevelNumber(Object number) {
    return 'Úroveň $number';
  }

  @override
  String get commonLevelPrevious => 'Předchozí úroveň';

  @override
  String get commonLevelNext => 'Další úroveň';

  @override
  String get commonRestartDeal => 'Začít rozdání znovu';

  @override
  String get commonPar => 'Par';

  @override
  String commonParIs(Object par) {
    return 'Par je $par.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'Dokonalé řešení — par je $par.';
  }

  @override
  String get commonColorTeal => 'Petrolejová';

  @override
  String get commonColorIndigo => 'Indigo';

  @override
  String get commonColorBrown => 'Hnědá';

  @override
  String get commonColorSilver => 'Stříbrná';

  @override
  String get g71Objective =>
      'Přelévej, dokud v každé zkumavce nebude jen jedna barva.';

  @override
  String get g71Rule1 =>
      'Klepni na zkumavku a pak tam, kam lít. Vrchní barva se přelije, kolik se vejde.';

  @override
  String get g71Rule2 => 'Lít můžeš na stejnou barvu nebo do prázdné zkumavky.';

  @override
  String get g71Rule3 => 'Zpět vrátí tah. Každé rozdání jde vyřešit.';

  @override
  String get g71Tip1 => 'Drž náhradní zkumavku prázdnou co nejdéle.';

  @override
  String get g71Tip2 =>
      'Když se zasekneš, nápověda řekne, zda lze pozici ještě vyřešit.';

  @override
  String get g71BallNoFit => 'Ta kulička tam nemůže.';

  @override
  String get g71PourNoFit => 'Tam přelít nejde.';

  @override
  String get g71DeadEnd => 'Tuhle pozici nelze vyřešit — vrať několik tahů.';

  @override
  String get g71AllSorted => 'Všechny zkumavky jsou roztříděné.';

  @override
  String get g71NoMoves => 'Žádné tahy — vrať tah, nebo začni znovu.';

  @override
  String get g71TapBallTarget => 'Teď klepni, kam má jít horní kulička.';

  @override
  String get g71TapPourTarget => 'Teď klepni, kam lít.';

  @override
  String get g71TapTube =>
      'Klepni na zkumavku a pak na tu, kam přelít vrchní barvu.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Roztříděno na $count tahů',
      few: 'Roztříděno na $count tahy',
      one: 'Roztříděno na $count tah',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return 'Zkumavka $number z $count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'odspodu nahoru: $colours';
  }

  @override
  String get g71Complete => 'hotovo';

  @override
  String get g72Objective =>
      'Přelévej, dokud v každé zkumavce nebude jen jedna barva, úroveň po úrovni.';

  @override
  String get g72Rule3 =>
      'Každá úroveň je pevné zadání — nejdřív šest barev, na konci dvanáct. Všechny jdou vyřešit.';

  @override
  String get g72Tip1 =>
      'Brzy naplň zkumavku jednou barvou: uvolní místo pro ostatní.';

  @override
  String get g72Tip2 => 'Nápovědou zkontroluješ, zda lze pozici ještě vyřešit.';

  @override
  String get g73Objective =>
      'Přesouvej kuličky, dokud v každé zkumavce nebude jen jedna barva.';

  @override
  String get g73Rule1 =>
      'Klepni na zkumavku a pak tam, kam má jít její horní kulička. Pohybuje se vždy jen jedna.';

  @override
  String get g73Rule2 =>
      'Kulička smí na kuličku stejné barvy nebo do prázdné zkumavky.';

  @override
  String get g73Tip1 =>
      'Přesouvání po jedné zabere víc tahů než přelévání — pořadí si naplánuj, než zaplníš náhradní zkumavku.';

  @override
  String get g74Objective =>
      'Přeskakuj kolíky, dokud nezůstane jeden — v prostřední díře.';

  @override
  String get g74Rule1 =>
      'Klepni na kolík a pak na prázdnou díru o dvě místa nahoru, dolů, vlevo nebo vpravo. Přeskočený kolík se odebere.';

  @override
  String get g74Rule2 =>
      'Hra končí, když už nejde skočit. Jeden kolík uprostřed je dokonalý konec; čím méně kolíků zbude, tím lépe.';

  @override
  String get g74Rule3 => 'Zpět vrátí skok.';

  @override
  String get g74Tip1 => 'Vyčisti ramena kříže dřív než střed.';

  @override
  String get g74Tip2 =>
      'Kolíky uvízlé v rohu ramene už nikdy nepůjde dosáhnout.';

  @override
  String get g74NoJump => 'Tento kolík nemůže skočit.';

  @override
  String get g74BadJump => 'Kolík přeskočí jednoho souseda do prázdné díry.';

  @override
  String get g74DeadEnd => 'Tuhle pozici nelze dohrát — vrať několik skoků.';

  @override
  String get g74HintTimeout =>
      'Odsud se nápovědu nepodařilo včas najít. Vrať tah a zkus to znovu.';

  @override
  String get g74Solved => 'Zbyl jeden kolík, v cílové díře.';

  @override
  String get g74NotOnFinish => 'Zbyl jeden kolík — ale ne v cílové díře.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Žádné skoky. Zbývá $count kolíků.',
      few: 'Žádné skoky. Zbývají $count kolíky.',
      one: 'Žádné skoky. Zbývá $count kolík.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'Klepnutím na zvýrazněnou díru tam skočíš.';

  @override
  String get g74TapPeg => 'Klepni na kolík a pak na díru, kam skočí.';

  @override
  String get g74Pegs => 'Kolíky';

  @override
  String get g74Jumps => 'Skoky';

  @override
  String g74LeftCount(Object count) {
    return 'Zbývá $count';
  }

  @override
  String get g74SolvedBang => 'Vyřešeno!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá $count kolíků',
      few: 'Zbývají $count kolíky',
      one: 'Zbývá $count kolík',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'Poslední kolík stojí v cílové díře.';

  @override
  String get g74UndoTryAnother => 'Vrať tah a zkus to jinak.';

  @override
  String get g74NextPattern => 'Další vzor';

  @override
  String get g74PatternPrevious => 'Předchozí vzor';

  @override
  String get g74PatternNext => 'Další vzor';

  @override
  String get g74Peg => 'kolík';

  @override
  String get g74FinishHole => 'cílová díra';

  @override
  String get g74CanLand => 'sem lze doskočit';

  @override
  String get g75Objective =>
      'Vyčisti každý vzor až na jeden kolík, uprostřed kosočtverce.';

  @override
  String get g75Rule2 =>
      'Každá úroveň začíná jiným vzorem. Poslední kolík musí stát v obkroužené díře uprostřed.';

  @override
  String get g75Rule3 => 'Zpět vrátí skok. Každý vzor jde vyřešit.';

  @override
  String get g75Tip1 =>
      'Postupuj zvenčí dovnitř: kolíky daleko od středu potřebují nejvíc pomoci.';

  @override
  String get g75Tip2 => 'Nápověda ti také řekne, že pozici už nelze dohrát.';

  @override
  String get g75Cross => 'Kříž';

  @override
  String get g75LowCross => 'Nízký kříž';

  @override
  String get g75LongCross => 'Dlouhý kříž';

  @override
  String get g75Plus => 'Plus';

  @override
  String get g75Tee => 'Téčko';

  @override
  String get g75Arrow => 'Šipka';

  @override
  String get g75Fountain => 'Fontána';

  @override
  String get g75Ring => 'Kruh';

  @override
  String get g75Pyramid => 'Pyramida';

  @override
  String get g75Hourglass => 'Hodiny';

  @override
  String get g75Window => 'Okno';

  @override
  String get g75Diamond => 'Kosočtverec';

  @override
  String get g75Square => 'Čtverec';

  @override
  String get g76Objective =>
      'Posuň ostatní auta z cesty, aby červené auto vyjelo východem vpravo.';

  @override
  String get g76Rule1 => 'Auta jezdí jen dopředu a dozadu ve svém pruhu.';

  @override
  String get g76Rule2 =>
      'Táhni auto, nebo na něj klepni a pak na pole v jeho pruhu.';

  @override
  String get g76Rule3 =>
      'Tah je jedno posunutí, ať jakkoli daleké. Par je nejmenší počet tahů úrovně.';

  @override
  String get g76Tip1 =>
      'Uvažuj pozpátku: co se musí pohnout, aby se mohlo hnout auto, které blokuje červené?';

  @override
  String get g76Tip2 => 'Nápověda vždy ukáže první tah nejkratšího řešení.';

  @override
  String get g76CarBlocked =>
      'Autu v cestě něco stojí. Couvni, nebo uvolni cestu.';

  @override
  String get g76BlockNoSlide => 'Tam blok posunout nejde.';

  @override
  String get g76WayOut => 'Cesta ven je volná!';

  @override
  String get g76LotEmpty => 'Parkoviště je prázdné!';

  @override
  String get g76DragCar =>
      'Táhni auto v pruhu, nebo na něj klepni a pak na pole.';

  @override
  String get g76DragBlock =>
      'Táhni blok v pruhu, nebo na něj klepni a pak na pole.';

  @override
  String get g76TapLane => 'Klepni na pole v pruhu a auto se tam posune.';

  @override
  String g76TapCar(Object count) {
    return 'Klepni na auto, pojede vpřed, nebo ho táhni. Zbývá $count.';
  }

  @override
  String get g76FacingRight => 'směřuje doprava';

  @override
  String get g76FacingLeft => 'směřuje doleva';

  @override
  String get g76FacingDown => 'směřuje dolů';

  @override
  String get g76FacingUp => 'směřuje nahoru';

  @override
  String get g76LyingAcross => 'vodorovně';

  @override
  String get g76StandingUp => 'svisle';

  @override
  String g76Target(Object letter) {
    return 'Cíl $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'Vozidlo $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'od řádku $row1, sloupce $col1 po řádek $row2, sloupec $col2';
  }

  @override
  String get g77Objective =>
      'Posouvej dřevěné bloky, dokud červený blok nevyjede mezerou vpravo.';

  @override
  String get g77Rule1 =>
      'Dlouhé bloky se posouvají vlevo a vpravo, vysoké nahoru a dolů.';

  @override
  String get g77Rule2 =>
      'Táhni blok, nebo na něj klepni a pak na pole v jeho pruhu.';

  @override
  String get g77Rule3 =>
      'Tah je jedno posunutí, ať jakkoli daleké. Par je nejmenší počet tahů úrovně.';

  @override
  String get g77Tip1 =>
      'Najdi blok, který stojí červenému v cestě, a pak se ptej, co blokuje jeho.';

  @override
  String get g77Tip2 => 'Třicet úrovní, od dvou tahů do dvaceti pěti.';

  @override
  String get g78Objective => 'Dostaň z parkoviště všechna auta.';

  @override
  String get g78Rule1 =>
      'Auto vyjede dopředu — kam míří světlomety — když mu nic nestojí v cestě k okraji.';

  @override
  String get g78Rule2 =>
      'Klepnutím auto pojede vpřed, co nejdál to jde, a vyjede, je-li cesta volná. Tažením s ním couvneš nebo ho posuneš v pruhu.';

  @override
  String get g78Rule3 =>
      'Tah je jedna jízda nebo posun. Par je nejmenší počet tahů úrovně.';

  @override
  String get g78Tip1 =>
      'Auto s překážkou vpředu může potřebovat couvnout, aby pustilo křižující.';

  @override
  String get g78Tip2 => 'Auta mířící do prázdného pruhu mohou vyjet hned.';

  @override
  String get g79Objective =>
      'Umísti a otoč dílky tak, aby si všechny dotýkající se hrany odpovídaly a po obvodu byly rovné hrany.';

  @override
  String get g79Rule1 =>
      'Klepnutím dílek otočíš o čtvrt otáčky po směru hodin.';

  @override
  String get g79Rule2 =>
      'Přetažením dílku na jiný je prohodíš — nebo jeden dlouze podrž a klepni, kam patří.';

  @override
  String get g79Rule3 => 'Hrany sedí, když mají stejnou barvu a symbol.';

  @override
  String get g79Tip1 =>
      'Dílky se dvěma rovnými hranami jsou rohy, s jednou strany.';

  @override
  String get g79Tip2 => 'Nejdřív postav okraj a pak postupuj dovnitř.';

  @override
  String get g79RedCircle => 'červený kruh';

  @override
  String get g79BlueTriangle => 'modrý trojúhelník';

  @override
  String get g79YellowSquare => 'žlutý čtverec';

  @override
  String get g79GreenDiamond => 'zelený kosočtverec';

  @override
  String get g79Flat => 'rovná';

  @override
  String get g79AllMatch => 'Všechny hrany sedí.';

  @override
  String get g79TapWhere => 'Klepni, kam má dílek přijít.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hran nesedí.',
      few: '$count hrany nesedí.',
      one: '$count hrana nesedí.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tvarovaných hran je na okraji.',
      few: '$count tvarované hrany jsou na okraji.',
      one: '$count tvarovaná hrana je na okraji.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'Klepnutím otočíš, tažením prohodíš.';

  @override
  String get g79HideMismatches => 'Skrýt neshody';

  @override
  String get g79ShowMismatches => 'Zobrazit neshody';

  @override
  String get g79PlacePiece => 'Umístit dílek';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'dílek: sever $north, východ $east, jih $south, západ $west';
  }

  @override
  String get g79PickedUp => 'zvednutý';

  @override
  String get g80Objective =>
      'Rozmísti zrcadla tak, aby laser prošel všemi cíli.';

  @override
  String get g80Rule1 =>
      'Klepnutím na prázdné pole dáš zrcadlo; dalším ho otočíš a třetím ho odebereš.';

  @override
  String get g80Rule2 =>
      'Každá úroveň dává přesně tolik zrcadel, kolik je třeba — ne víc.';

  @override
  String get g80Rule3 =>
      'Zdi paprsek zastaví. Šedá zrcadla jsou pevná. Cíle ho propustí.';

  @override
  String get g80Tip1 => 'Sleduj paprsek pozpátku od posledního cíle.';

  @override
  String get g80Tip2 => 'Pevné zrcadlo ti může ušetřit jedno vlastní.';

  @override
  String get g80NoMirrors => 'Žádná zrcadla nezbývají — přesuň už postavené.';

  @override
  String get g80AllLit => 'Všechny cíle svítí.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: 'Rozsvícené cíle: $lit z $all.',
      few: 'Rozsvícené cíle: $lit z $all.',
      one: 'Rozsvícené cíle: $lit z $all.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'Zrcadla';

  @override
  String get g80Lit => 'Svítí';

  @override
  String get g80Target => 'cíl';

  @override
  String get g80TargetLit => 'svítí';

  @override
  String get g80YourMirror => 'tvoje zrcadlo';

  @override
  String get g80FixedMirror => 'pevné zrcadlo';

  @override
  String get commonRestartPuzzle => 'Začít hlavolam znovu';

  @override
  String commonRowNumber(Object number) {
    return 'Řádek $number';
  }

  @override
  String get commonColorAmber => 'Jantarová';

  @override
  String get g81Objective =>
      'Najdi zrcadla ukrytá v krabici s co nejmenším počtem laserů.';

  @override
  String get g81Rule1 =>
      'Klepnutím na otvor na okraji vystřelíš laser. Vstup i výstup se označí stejným číslem.';

  @override
  String get g81Rule2 =>
      'Klepnutím na pole tam označíš zrcadlo: / pak \\ pak nic.';

  @override
  String get g81Rule3 =>
      'Až je podle tebe máš, stiskni Ověřit. Vyhráváš, když by z tvé krabice každý laser vyšel stejně jako z té skutečné. Chybné ověření stojí 5.';

  @override
  String get g81Tip1 =>
      'Laser, který vyjde naproti místu vstupu, nepotkal žádné zrcadlo.';

  @override
  String get g81Tip2 =>
      'Skóre jsou vystřelené lasery plus chybná ověření — čím méně, tím lépe.';

  @override
  String get g81Top => 'nahoře';

  @override
  String get g81Right => 'vpravo';

  @override
  String get g81Bottom => 'dole';

  @override
  String get g81Left => 'vlevo';

  @override
  String get g81AlreadyFired => 'Už vystřeleno — ten laser ti řekl všechno.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ještě ne: $count laserů by vyšlo jinak. Stálo to $cost.',
      few: 'Ještě ne: $count lasery by vyšly jinak. Stálo to $cost.',
      one: 'Ještě ne: $count laser by vyšel jinak. Stálo to $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'Našel jsi je.';

  @override
  String get g81TapPort => 'Klepni na otvor na okraji a vystřel laser.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return 'Označená zrcadla: $marked z $total.';
  }

  @override
  String get g81RestartBox => 'Začít krabici znovu';

  @override
  String get g81Lasers => 'Lasery';

  @override
  String g81FoundScore(Object score) {
    return 'Nalezeno se skóre $score';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count laserů',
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
      other: '$count chybných ověření',
      few: '$count chybná ověření',
      one: '$count chybné ověření',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'Nová krabice';

  @override
  String get commonCheck => 'Ověřit';

  @override
  String get g81ShowMirror => 'Ukázat zrcadlo';

  @override
  String g81Port(Object side, Object number) {
    return 'Otvor $side $number';
  }

  @override
  String get g81Fire => 'vystřelit';

  @override
  String g81Shot(Object label) {
    return 'výstřel $label';
  }

  @override
  String get g81Mirror => 'zrcadlo';

  @override
  String get g81Marked => 'označené';

  @override
  String get g82Objective =>
      'Škrtej čísla tak, aby zbylá v každém řádku a sloupci dala součet uvedený vedle — a žádná číslice se v řadě neopakovala.';

  @override
  String get g82Rule1 => 'Klepnutím číslo škrtneš, dalším ho vrátíš.';

  @override
  String get g82Rule2 =>
      'Dlouhým stisknutím číslo zakroužkuješ jako to, které určitě zůstane.';

  @override
  String get g82Rule3 =>
      'Číslo vpravo je cíl řádku, číslo dole cíl sloupce. Každý hlavolam má právě jedno řešení.';

  @override
  String get g82Tip1 => 'Dvě stejné číslice v řadě: aspoň jedna musí pryč.';

  @override
  String get g82Tip2 => 'Řada, jejíž čísla už dávají cíl, si nechá všechna.';

  @override
  String get g82AllMet => 'Všechny součty sedí bez opakování.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count čísel se v hotové řadě opakuje.',
      few: '$count čísla se v hotové řadě opakují.',
      one: '$count číslo se v hotové řadě opakuje.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return 'Splněné součty: $met z $total.';
  }

  @override
  String get g82HideRepeats => 'Skrýt opakování';

  @override
  String get g82ShowRepeats => 'Zobrazit opakování';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, cíl $target, teď $sum';
  }

  @override
  String get g82CrossedOut => 'škrtnuté';

  @override
  String get g82Circled => 'zakroužkované';

  @override
  String get g82RepeatsLine => 'opakuje se v hotové řadě';

  @override
  String get g83Objective =>
      'Vyplň mřížku tak, aby každý řádek, sloupec i ohraničená oblast obsahovaly každou číslici jednou.';

  @override
  String get g83Rule1 =>
      'Oblasti jsou nepravidelné: každá má tučný obrys a tolik polí, jak široká je mřížka.';

  @override
  String get g83Rule2 =>
      'Klepni na pole a pak na číslici. Číslice porušující pravidla zčervenají.';

  @override
  String get g83Rule3 => 'Každý hlavolam má právě jedno řešení.';

  @override
  String get g83Tip1 =>
      'Oblasti vyčnívající do řádku nebo sloupce mohou číslici vázat na zbytek řady mimo ně.';

  @override
  String get g83ClearDigits => 'Vymazat mé číslice';

  @override
  String get g83Empty => 'Prázdné';

  @override
  String get g83Dealing => 'Připravuji hlavolam…';

  @override
  String g83InCage(Object count, Object sum) {
    return 'v kleci (polí: $count) se součtem $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return 'kroužek šipky o délce $count';
  }

  @override
  String get g83OnArrow => 'na šipce';

  @override
  String get g84Objective =>
      'Vyplň mřížku tak, aby řádky, sloupce i bloky měly každou číslici jednou — a číslice podél šipky daly číslici v kroužku.';

  @override
  String get g84Rule1 =>
      'Šipka začíná v kroužku. Pole podél ní dají dohromady číslici v kroužku; mohou se opakovat, pokud nejsou ve stejném řádku, sloupci nebo bloku.';

  @override
  String get g84Tip1 =>
      'Kroužek je vždy větší než kterákoli číslice na jeho šipce.';

  @override
  String get g84Tip2 =>
      'Šipka o dvou polích v mřížce 1–9 nikdy nemá kroužek 1 nebo 2.';

  @override
  String get g85Objective =>
      'Vyplň mřížku tak, aby řádky, sloupce i bloky měly každou číslici jednou — a číslice v každé čárkované kleci daly malé číslo v rohu.';

  @override
  String get g85Rule1 => 'V kleci se žádná číslice neopakuje.';

  @override
  String get g85Rule3 =>
      'Každý hlavolam má právě jedno řešení, často bez zadaných číslic.';

  @override
  String get g85Tip1 =>
      'Každý řádek, sloupec i blok má stejný součet: 21 na 6×6, 45 na 9×9.';

  @override
  String get g85Tip2 => 'Klec o dvou polích se součtem 3 může mít jen 1 a 2.';

  @override
  String get g86Objective =>
      'Postav N dam na desku N×N tak, aby žádné dvě nesdílely řádek, sloupec ani úhlopříčku — a pak najdi všechny další způsoby.';

  @override
  String get g86Rule1 => 'Klepnutím na pole dáš dámu, dalším ji odebereš.';

  @override
  String get g86Rule2 =>
      'Dámy, které se ohrožují, zčervenají. Stínovaná pole jsou pod útokem.';

  @override
  String get g86Rule3 =>
      'Každá velikost má pevný počet řešení: 2 na 4×4, 92 na 8×8. Každé nalezené se uloží.';

  @override
  String get g86Tip1 =>
      'Jedna dáma na řádek i sloupec — začni horním řádkem a postupuj dolů.';

  @override
  String get g86Tip2 => 'Dáma v rohu blokuje celou úhlopříčku.';

  @override
  String get g86HintSolved => 'Vyřešeno s nápovědou — do sbírky se nepřidá.';

  @override
  String get g86FoundBefore =>
      'Tohle řešení už máš. Vyčisti desku a zkus jiné.';

  @override
  String get g86NoAnswer => 'S těmito dámami řešení není — jednu odeber.';

  @override
  String get g86NoAttack => 'Žádná dáma neohrožuje jinou.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dam je pod útokem.',
      few: '$count dámy jsou pod útokem.',
      one: '$count dáma je pod útokem.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá umístit $count dam.',
      few: 'Zbývá umístit $count dámy.',
      one: 'Zbývá umístit $count dámu.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'Skrýt ohrožená pole';

  @override
  String get g86ShowAttacked => 'Zobrazit ohrožená pole';

  @override
  String get g86Queens => 'Dámy';

  @override
  String get g86NewAnswer => 'Nové řešení!';

  @override
  String g86AllFound(Object total, Object size) {
    return 'Našel jsi všech $total pro $size×$size.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return 'Nalezeno $found z $total pro $size×$size.';
  }

  @override
  String get g86FindAnother => 'Najít další';

  @override
  String get g86Clear => 'Vymazat';

  @override
  String get g86Queen => 'dáma';

  @override
  String get g86UnderAttackState => 'pod útokem';

  @override
  String get g86Attacked => 'ohrožené';

  @override
  String get g87Objective =>
      'Pohybuj jezdcem tak, aby na každé pole desky skočil právě jednou.';

  @override
  String get g87Rule1 =>
      'Klepnutím na pole tam na začátek postavíš jezdce. Na 5×5 může procházka začít jen na označených polích.';

  @override
  String get g87Rule2 =>
      'Pak klepni na zvýrazněné pole: jezdec jde o dvě pole jedním směrem a o jedno kolmo.';

  @override
  String get g87Rule3 =>
      'Zpět vrátí tah. Číslo ukazuje, kdy bylo pole navštíveno.';

  @override
  String get g87Tip1 =>
      'Nejdřív navštěvuj pole s málo možnostmi úniku — rohy a okraje.';

  @override
  String get g87Tip2 =>
      'Skok na pole s nejmenším počtem dalších tahů skoro vždy vede k cíli.';

  @override
  String get g87NoStart =>
      'Odtud procházka začít nemůže — vyber označené pole.';

  @override
  String get g87BadMove =>
      'Jezdec jde o dvě pole jedním směrem a jedno kolmo, na pole, kde ještě nebyl.';

  @override
  String get g87TapMarked => 'Klepni na označené pole a začni.';

  @override
  String get g87NoTourQuick =>
      'Odsud se procházka rychle nenašla — zkus vrátit tah.';

  @override
  String get g87NoTourFinish =>
      'Odsud už procházku nelze dokončit — vrať několik tahů.';

  @override
  String get g87AllVisited => 'Všechna pole navštívena!';

  @override
  String get g87TapPlace => 'Klepnutím na pole umístíš jezdce.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Po $count polích už žádné tahy — vrať a zkus to jinak.',
      few: 'Po $count polích už žádné tahy — vrať a zkus to jinak.',
      one: 'Po $count poli už žádné tahy — vrať a zkus to jinak.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá $count polí.',
      few: 'Zbývají $count pole.',
      one: 'Zbývá $count pole.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'Navštíveno';

  @override
  String get g87FullTour => 'Celá procházka!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uvíznutí po $count polích',
      few: 'Uvíznutí po $count polích',
      one: 'Uvíznutí po $count poli',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'Všech $count polí, každé jednou.';
  }

  @override
  String get g87UndoAnother => 'Vrať tah a najdi jinou cestu.';

  @override
  String g87Knight(Object move) {
    return 'jezdec, tah $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'navštíveno v tahu $move';
  }

  @override
  String get g87NotVisited => 'nenavštíveno';

  @override
  String get g87CanJump => 'jezdec sem může skočit';

  @override
  String get g87CanStart => 'tady může procházka začít';

  @override
  String get g88Objective =>
      'Obarvi každou zemi tak, aby žádné dvě sousedící země neměly stejnou barvu.';

  @override
  String get g88Rule1 =>
      'Vyber barvu dole a klepnutím vybarvi zemi. Dalším klepnutím stejnou barvou nebo gumou ji vymažeš.';

  @override
  String get g88Rule2 => 'Země, které se dotýkají jen rohem, spolu nesousedí.';

  @override
  String get g88Rule3 =>
      'Země s tečkou už jsou obarvené a nelze je měnit. Umožňují právě jedno řešení.';

  @override
  String get g88Rule4 => 'Hranice mezi dvěma zeměmi stejné barvy zčervená.';

  @override
  String get g88Tip1 =>
      'Hledej zemi, jejíž sousedé už mají tři barvy: ta musí dostat čtvrtou.';

  @override
  String get g88Tip2 =>
      'Každá barva má svou značku, takže barvy rozlišíš i bez jejich vidění.';

  @override
  String g88ColouredIn(Object time) {
    return 'Vybarveno za $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zemí',
      few: '$count země',
      one: '$count země',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'Nová mapa';

  @override
  String get g88AllColoured => 'Všechny země obarvené!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zemí koliduje se sousedem.',
      few: '$count země kolidují se sousedem.',
      one: '$count země koliduje se sousedem.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'Vyber barvu a klepni na zemi.';

  @override
  String g88Paint(Object colour) {
    return 'Barva: $colour';
  }

  @override
  String get g88Eraser => 'Guma';

  @override
  String g88Country(Object number) {
    return 'Země $number';
  }

  @override
  String get g88Uncoloured => 'neobarvená';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sousedí s $count zeměmi',
      few: 'sousedí se $count zeměmi',
      one: 'sousedí s $count zemí',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'stejná barva jako soused';

  @override
  String get g89Objective =>
      'Překresli každou čáru právě jednou bez zvednutí pera.';

  @override
  String get g89Rule1 =>
      'Dotkni se tečky, tím přiložíš pero, a táhni po čarách — nebo klepej na zakroužkované tečky jednu po druhé.';

  @override
  String get g89Rule2 =>
      'Čáru lze nakreslit jen jednou. Zpět vrátí poslední čáru.';

  @override
  String get g89Rule3 =>
      'Pokud zbylé čáry už nelze všechny nakreslit, hned se to dozvíš.';

  @override
  String get g89Tip1 =>
      'Spočítej čáry v každé tečce. Mají-li dvě tečky lichý počet, začni v jedné z nich — kresba skončí v druhé.';

  @override
  String get g89Tip2 =>
      'Nepřecházej po čáře, která je jedinou cestou zpět k nenakresleným čarám.';

  @override
  String get g89AllDrawn => 'Všechny čáry nakresleny!';

  @override
  String get g89TouchDot => 'Dotkni se tečky a přilož pero.';

  @override
  String get g89Stuck => 'Z této tečky už žádná čára nevede — vrať tah.';

  @override
  String get g89CannotFinish =>
      'Zbylé čáry už nelze všechny nakreslit — vrať tah.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá $count čar.',
      few: 'Zbývají $count čáry.',
      one: 'Zbývá $count čára.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'Začít kresbu znovu';

  @override
  String get g89Lines => 'Čáry';

  @override
  String g89DrawnIn(Object time) {
    return 'Nakresleno za $time';
  }

  @override
  String get g89NewDrawing => 'Nová kresba';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count čar',
      few: '$count čáry',
      one: '$count čára',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return 'Tečka $number';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Zbývá $left z $total čar',
      few: 'Zbývá $left z $total čar',
      one: 'Zbývá $left z $total čáry',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'pero je tady';

  @override
  String get g89CanDraw => 'lze kreslit sem';

  @override
  String get g90Objective =>
      'Hledej trojice, dokud nedojde balíček, co nejrychleji.';

  @override
  String get g90Rule1 =>
      'Každá karta má čtyři znaky: počet značek, barvu, tvar a výplň.';

  @override
  String get g90Rule2 =>
      'Tři karty tvoří trojici, když je každý znak u všech tří stejný, nebo u všech tří různý.';

  @override
  String get g90Rule3 =>
      'Klepni na tři karty. Trojice se odebere a nahradí; jinak se dozvíš, který znak ji kazí.';

  @override
  String get g90Rule4 =>
      'Když na stole žádná trojice není, rozdají se další tři karty.';

  @override
  String get g90Tip1 =>
      'Ke každým dvěma kartám existuje právě jedna třetí. Vyber dvě, odvoď třetí a hledej ji.';

  @override
  String get g90Tip2 =>
      'Nápověda vybere dvě karty trojice, ale čas se pak nezapisuje.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kruhů',
      few: '$count kruhy',
      one: '$count kruh',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trojúhelníků',
      few: '$count trojúhelníky',
      one: '$count trojúhelník',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count čtverců',
      few: '$count čtverce',
      one: '$count čtverec',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'modrá';

  @override
  String get g90Amber => 'jantarová';

  @override
  String get g90Pink => 'růžová';

  @override
  String get g90Solid => 'plná';

  @override
  String get g90Striped => 'šrafovaná';

  @override
  String get g90Outlined => 'obrysová';

  @override
  String get g90FeatCount => 'počet';

  @override
  String get g90FeatColour => 'barva';

  @override
  String get g90FeatShape => 'tvar';

  @override
  String get g90FeatFill => 'výplň';

  @override
  String g90NotTriple(Object features) {
    return 'Není to trojice — ani všechny stejné, ani všechny různé: $features.';
  }

  @override
  String get g90Triple => 'Trojice!';

  @override
  String get g90CardsAdded => 'Na stole není trojice — přibyly 3 karty.';

  @override
  String get g90HintPicked => 'Dvě karty trojice jsou vybrané — najdi třetí.';

  @override
  String g90DeckCleared(Object time) {
    return 'Balíček vyčištěn za $time';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trojic',
      few: '$count trojice',
      one: '$count trojice',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count omylů',
      few: '$count omyly',
      one: '$count omyl',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'Balíček: $deck  ·  Omyly: $misses';
  }

  @override
  String get g90TapThree => 'Klepni na tři karty tvořící trojici.';

  @override
  String g90Card(Object number) {
    return 'Karta $number';
  }

  @override
  String get commonPicked => 'zvoleno';

  @override
  String get g93Objective => 'Zjisti pravidlo za pěti čísly a doplň šesté.';

  @override
  String get g93Rule1 =>
      'Napiš odpověď na klávesnici a stiskni Ověřit. Máš dva pokusy.';

  @override
  String get g93Rule2 =>
      'Každá otázka má mezi 50 druhy posloupností, které hra zná, právě jednu odpověď; pravidlo se pak ukáže.';

  @override
  String get g93Rule3 =>
      'Správné odpovědi po sobě tvoří sérii. Špatná, vzdání nebo přeskočení ji ukončí; správná po nápovědě ji zachová, ale neprodlouží.';

  @override
  String get g93Tip1 =>
      'Podívej se na rozdíly mezi čísly. Pokud se mění, podívej se na rozdíly mezi rozdíly.';

  @override
  String get g93Tip2 =>
      'Rostou-li čísla velmi rychle, zkus každé vydělit předchozím.';

  @override
  String get g93Tip3 => 'Nápověda ukáže rozdíly.';

  @override
  String g93NotValue(Object value) {
    return '$value to není — ještě jeden pokus.';
  }

  @override
  String get g93Tries => 'Pokusy';

  @override
  String g93SeqLabel(Object terms) {
    return 'Posloupnost $terms, co dál?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'Tvá odpověď $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'Rozdíly: $gaps';
  }

  @override
  String get g93NextSequence => 'Další posloupnost';

  @override
  String get g93GiveUp => 'Vzdát to';

  @override
  String get g93RightHint => 'Správně — s nápovědou.';

  @override
  String g93AnswerIs(Object answer) {
    return 'Odpověď je $answer.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'Pokaždé přičti $a.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'Pokaždé odečti $a.';
  }

  @override
  String get g93SeqDoubleEach => 'Pokaždé zdvojnásob.';

  @override
  String get g93SeqTriple => 'Pokaždé vynásob 3.';

  @override
  String get g93SeqTimesTen => 'Pokaždé vynásob 10.';

  @override
  String get g93SeqHalve => 'Pokaždé vyděl 2.';

  @override
  String get g93SeqSquares => 'Čtvercová čísla: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'Střídavě přičti $a a pak $b.';
  }

  @override
  String get g93SeqEachTwice => 'Každé číslo dvakrát, vzestupně.';

  @override
  String get g93SeqTriangles => 'Trojúhelníková čísla: přičítej o jedna víc.';

  @override
  String get g93SeqCubes => 'Krychlová čísla: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'Sečti dvě předchozí čísla.';

  @override
  String get g93SeqTimesFour => 'Pokaždé vynásob 4.';

  @override
  String get g93SeqTimesFive => 'Pokaždé vynásob 5.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return 'Přičti $a, pak $b, pak $c: krok roste o 1.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return 'Přičti $a, pak $b, pak $c: krok roste o $k.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'Čtvercová čísla plus $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'Čtvercová čísla minus 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'Zdvojnásob a přičti $a.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'Zdvojnásob a odečti $a.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return 'Vynásob 3 a odečti $a.';
  }

  @override
  String get g93SeqPrimes => 'Prvočísla.';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2, 2 × 3, 3 × 4 a tak dál.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return 'Přičti $a, pak $b, pak $c: krok se zdvojuje.';
  }

  @override
  String get g93SeqOddSquares => 'Druhé mocniny lichých čísel.';

  @override
  String get g93SeqSquaresDown => 'Čtvercová čísla sestupně.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'Střídavě přičti $a a odečti $b.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'Střídají se dvě řady: jedna přičítá $a, druhá $b.';
  }

  @override
  String get g93SeqPowersMinusOne => 'O jedna méně než 2, 4, 8, 16 a tak dál.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'Střídavě zdvojnásob a přičti $a.';
  }

  @override
  String get g93SeqTimesOneMore => 'Násob 2, pak 3, pak 4 a tak dál.';

  @override
  String get g93SeqAddThreeBefore => 'Sečti tři předchozí čísla.';

  @override
  String get g93SeqDoubleAddBefore =>
      'Zdvojnásob poslední číslo a přičti předposlední.';

  @override
  String get g93SeqStepsSquares =>
      'Přičti 1, pak 4, pak 9, pak 16: čtvercová čísla.';

  @override
  String get g93SeqStepsPrimes => 'Přičti 2, pak 3, pak 5, pak 7: prvočísla.';

  @override
  String get g93SeqTetrahedral =>
      'Přičítej postupně trojúhelníková čísla 1, 3, 6, 10 …';

  @override
  String get g93SeqCubesPlusOne => 'Krychlová čísla plus 1.';

  @override
  String get g93SeqCentredSquares => 'Přičti 4, pak 8, pak 12: krok roste o 4.';

  @override
  String get g93SeqPowersPlusN => '2ⁿ + n: mocnina dvou plus pořadí.';

  @override
  String get g93SeqCollatz => 'Sudé vyděl 2; liché vynásob 3 a přičti 1.';

  @override
  String get g93SeqAddDigits => 'Přičti k číslu součet jeho číslic.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'Na konec připiš další $a.';
  }

  @override
  String get g93SeqNextDigit => 'Na konec připiš další číslici.';

  @override
  String get g93SeqTimesMinusTwo => 'Pokaždé vynásob −2.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return 'Odečti $a, pak $b, pak $c: pokaždé o jedna víc.';
  }

  @override
  String get g93SeqDivideThree => 'Pokaždé vyděl 3.';

  @override
  String get g93SeqTimesTwoThree => 'Střídavě vynásob 2 a 3.';

  @override
  String get g93SeqPrimeSquares => 'Druhé mocniny prvočísel.';

  @override
  String get g93SeqSumBefore => 'Každé číslo je součtem všech předchozích.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'Střídavě přičti $a a zdvojnásob.';
  }

  @override
  String get commonOpAdd => 'Sčítání';

  @override
  String get commonOpSubtract => 'Odčítání';

  @override
  String get commonOpMultiply => 'Násobení';

  @override
  String get commonOpDivide => 'Dělení';

  @override
  String commonPlace(Object number) {
    return 'Umístit $number';
  }

  @override
  String get commonUsed => 'použito';

  @override
  String commonMadeFrom(Object expression) {
    return 'vzniklo z $expression';
  }

  @override
  String get commonRound => 'Kolo';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bodů',
      few: '$count body',
      one: '$count bod',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'Další kolo';

  @override
  String get commonRight => 'Správně!';

  @override
  String get commonMinus => 'Minus';

  @override
  String get commonLives => 'Životy';

  @override
  String get commonOutOfLives => 'Došly životy';

  @override
  String commonRightCount(Object count) {
    return 'Správně: $count';
  }

  @override
  String get commonNewRun => 'Nová série';

  @override
  String get commonYourPick => 'tvá volba';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekund',
      few: '$count sekundy',
      one: '$count sekunda',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'Použij všechna čtyři čísla, každé jednou, s + − × ÷ tak, aby vyšlo 24.';

  @override
  String get g91Rule1 =>
      'Klepni na číslo, operaci a další číslo: z obou se stane výsledek na místě druhého čísla.';

  @override
  String get g91Rule2 =>
      'Pokračuj, dokud nezbude jedno číslo. Je-li to 24, vyhráváš.';

  @override
  String get g91Rule3 => 'Dělení je přesné — zlomky jako 8/3 se zachovají.';

  @override
  String get g91Rule4 => 'Zpět vrátí krok. Každé zadání jde vyřešit.';

  @override
  String get g91Rule5 =>
      'Vyřešená zadání po sobě tvoří sérii. Nápověda, odpověď nebo přeskočení sérii ukončí.';

  @override
  String get g91Tip1 =>
      'Hledej dvě čísla, která dohromady dají 24 — 3 a 8, 4 a 6, 2 a 12 — a zkus jedno z nich složit ze zbytku.';

  @override
  String get g91Tip2 =>
      'Těžká zadání potřebují po cestě zlomek, nebo mají jen pár řešení.';

  @override
  String get g91DivZero => 'Nulou dělit nelze.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'Vychází $value, ne 24 — vrať a zkus to znovu.';
  }

  @override
  String get g91NoLonger => 'Z těchto čísel už 24 nevyjde — vrať tah.';

  @override
  String g91NextStep(Object step) {
    return 'Další krok: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression — s pomocí';
  }

  @override
  String get g91NextDeal => 'Další zadání';

  @override
  String get g91OneAnswer => 'Jedno řešení';

  @override
  String get g91TapNumber => 'Klepni na číslo.';

  @override
  String get g91NowOperation => 'Teď operaci — nebo jiné číslo.';

  @override
  String get g91NowSecond => 'Teď druhé číslo.';

  @override
  String get g91Answer => 'Řešení';

  @override
  String get g92Objective =>
      'Spoj šest čísel pomocí + − × ÷ a dostaň se co nejblíž k cíli.';

  @override
  String get g92Rule2 =>
      'Každý krok musí dát celé číslo větší než nula. Nemusíš použít všechna čísla.';

  @override
  String get g92Rule3 =>
      'Trefíš-li cíl, kolo končí. Jinak stiskni Hotovo: počítá se tvé nejbližší číslo.';

  @override
  String get g92Rule4 =>
      'Přesný zásah je za 10, do 5 za 7, do 10 za 5 bodů. Hra má pět kol; každý cíl lze trefit přesně.';

  @override
  String get g92Tip1 =>
      'Nejdřív se k cíli přibliž velkými čísly a rozdíl dorovnej malými.';

  @override
  String get g92Tip2 =>
      'Obvyklá cesta je vynásobit malým číslem a pak přičíst nebo odečíst jiné.';

  @override
  String get g92SubOrder =>
      'Menší odečítej od většího — výsledky zůstávají nad nulou.';

  @override
  String get g92NotExact => 'To nejde beze zbytku.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'Přesně! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'Nejblíž: $value, rozdíl $off. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'Jedna cesta: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'Kola: $scores (z $max)';
  }

  @override
  String get g92Dealing => 'Rozdávám…';

  @override
  String g92TargetLabel(Object target) {
    return 'Cíl $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'Zatím nejblíž: $value (rozdíl $off).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hotovo — $count bodů',
      few: 'Hotovo — $count body',
      one: 'Hotovo — $count bod',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective =>
      'Najdi z pěti tu jedinou věc, která nepatří mezi ostatní.';

  @override
  String get g94Rule1 =>
      'Čtyři položky mají něco společného — tvar, barvu, druh čísla, skupinu slov. Klepni na pátou.';

  @override
  String get g94Rule2 =>
      'Každé kolo má právě jednu odpověď; důvod se ukáže po výběru.';

  @override
  String get g94Rule3 => 'Hra má 100 kol a 3 životy. Špatný výběr stojí život.';

  @override
  String get g94Rule4 =>
      'Kola jsou postupně těžší: tvary se liší víc způsoby, čísla mají jemnější pravidla a slova pocházejí z bližších skupin.';

  @override
  String get g94Tip1 =>
      'Zkontroluj postupně každý znak: u tvarů tvar, barvu, výplň a velikost.';

  @override
  String get g94Tip2 =>
      'U čísel zkus sudá a lichá, násobky, čtverce a prvočísla.';

  @override
  String g94AllRounds(Object count) {
    return 'Všech $count kol!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'Životy došly v kole $round';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return 'Kolo $round z $total: co sem nepatří?';
  }

  @override
  String get g94TapOdd => 'Klepni na to, co nepatří.';

  @override
  String g94RightReason(Object reason) {
    return 'Správně! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'Tohle ne. $reason';
  }

  @override
  String g94Item(Object number) {
    return 'Položka $number';
  }

  @override
  String get g94TheOdd => 'ta, co nepatří';

  @override
  String get g95Objective =>
      'Sleduj, jak se na tečkách kreslí vzor, a pak ho nakresli znovu.';

  @override
  String get g95Rule1 => 'Vzor se kreslí čáru po čáře a pak zmizí.';

  @override
  String get g95Rule2 =>
      'Nakresli ho jedním tahem — nebo klepej na tečky po pořadí. Čára přes nepoužitou tečku ji zapojí, jako u zámku telefonu.';

  @override
  String get g95Rule3 =>
      'Po zvednutí prstu se ověří. Vzory začínají na 4 tečkách a po každých dvou správných přibude jedna, až do 9.';

  @override
  String get g95Rule4 =>
      'Máš 3 životy. Špatný vzor stojí jeden a ukáže správný.';

  @override
  String get g95Tip1 => 'Popiš si tvar slovy: „dolů, do strany, šikmo nahoru“.';

  @override
  String get g95Tip2 => 'Sleduj, kde začíná — první tečka je zakroužkovaná.';

  @override
  String get g95Watch => 'Sleduj…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Teď nakresli — $count teček.',
      few: 'Teď nakresli — $count tečky.',
      one: 'Teď nakresli — $count tečka.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return 'Tečky: $drawn z $total.';
  }

  @override
  String get g95NotQuite => 'Ne tak docela — správný vzor je zeleně.';

  @override
  String get g95ClearDrawing => 'Vymazat mou kresbu';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count správných vzorů',
      few: '$count správné vzory',
      one: '$count správný vzor',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return 'Vzor, počet teček: $count';
  }

  @override
  String get g95NextPattern => 'Další vzor';

  @override
  String g95Drawn(Object order) {
    return 'nakresleno $order';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'vzor $order';
  }

  @override
  String get g96Objective =>
      'Najdi možnost, která je otočený tvar — ne zrcadlený.';

  @override
  String get g96Rule1 =>
      'Jedna možnost je tvar otočený o čtvrt, půl nebo tři čtvrtiny. Ostatní jsou jeho zrcadlový obraz nebo tvar s jedním posunutým čtverečkem.';

  @override
  String g96Rule2(Object seconds) {
    return 'Každé kolo má tento čas v sekundách: $seconds. Správná volba je za 10 bodů a bod za každou zbývající sekundu.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'Hra má tento počet kol: $rounds; tvary se během ní zvětšují.';
  }

  @override
  String get g96Tip1 => 'Vyber jeden konec tvaru a sleduj ho dokola.';

  @override
  String get g96Tip2 =>
      'Zrcadlový obraz otáčením nikdy nesrovnáš — hledej, na které straně je výstupek.';

  @override
  String get g96QuarterCw => 'o čtvrt otáčky po směru hodin';

  @override
  String get g96HalfTurn => 'o půl otáčky';

  @override
  String get g96QuarterCcw => 'o čtvrt otáčky proti směru hodin';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'Čas! Možnost $option byla otočená $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'Správně — $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'Tahle ne. Možnost $option byla otočená $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return 'Správně $right z $total';
  }

  @override
  String g96Shape(Object shape) {
    return 'Tvar: $shape';
  }

  @override
  String get g96Which => 'Který je otočený, ne zrcadlený?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zbývá $count sekund',
      few: 'Zbývají $count sekundy',
      one: 'Zbývá $count sekunda',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'Možnost $number';
  }

  @override
  String get g96TheTurned => 'otočený tvar';

  @override
  String get g97Objective =>
      'Klepni na název barvy, kterou je slovo vytištěné — ne na slovo samotné.';

  @override
  String get g97Rule1 => 'MODRÁ vytištěná červeně: klepni na ČERVENOU.';

  @override
  String get g97Rule2 =>
      'Někdy slovo se svou barvou souhlasí, takže ho nemůžeš prostě přeskakovat.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'Máš tento počet sekund: $seconds. Každá chyba jich stojí $penalty a ukončí sérii.';
  }

  @override
  String get g97Rule4 =>
      'Na konci uvidíš svůj Stroopův efekt: o kolik déle ti trvalo, když se slovo a barva neshodovaly.';

  @override
  String get g97Tip1 =>
      'Dívej se na barvu, ne na písmena — lehce rozostři oči.';

  @override
  String get g97Tip2 =>
      'Přesnost je důležitá: chyba stojí víc času než pečlivá odpověď.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes chyb, nejlepší série $streak.',
      few: '$mistakes chyby, nejlepší série $streak.',
      one: '$mistakes chyba, nejlepší série $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'Neshodná slova tě zpomalila o $ms ms';
  }

  @override
  String g97Faster(Object ms) {
    return 'U neshodných slov jsi byl o $ms ms rychlejší';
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
  String get g97NameInk => 'Jmenuj barvu PÍSMA,\nne slovo.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'Slovo $word, barva písma: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'Správně — série $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'Špatně — −$penalty s';
  }

  @override
  String get g98Objective => 'Klepni, jakmile panel zezelená.';

  @override
  String get g98Rule1 =>
      'Klepnutím na panel začneš. Počkej, dokud je tmavý — čekání je náhodné.';

  @override
  String get g98Rule2 => 'Až zezelená, klepni co nejrychleji.';

  @override
  String g98Rule3(Object ms) {
    return 'Klepnutí před zelenou nebo do $ms ms po ní (rychleji, než kdo dokáže reagovat, tedy tip) je předčasný start: kolo se opakuje.';
  }

  @override
  String get g98Rule4 => 'Deset kol; skóre je průměr.';

  @override
  String get g98Tip1 => 'Měj prst těsně nad panelem.';

  @override
  String get g98Tip2 => 'Sleduj panel, ne prst.';

  @override
  String get g98TapToStart => 'Klepnutím začni';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kol',
      few: '$count kola',
      one: '$count kolo',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'TEĎ!';

  @override
  String get g98WaitGreen => 'Čekej na zelenou…';

  @override
  String g98RoundOf(Object round, Object total) {
    return 'Kolo $round z $total';
  }

  @override
  String get g98TooSoon => 'Moc brzy!';

  @override
  String g98TryAgain(Object round) {
    return 'Klepni a zkus kolo $round znovu';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms ms';
  }

  @override
  String g98TapForRound(Object round) {
    return 'Klepni pro kolo $round';
  }

  @override
  String g98AverageOf(Object count) {
    return 'Průměr z $count';
  }

  @override
  String get g98AvgMs => 'Ø ms';

  @override
  String get g98BestMs => 'Rekord ms';

  @override
  String g98AverageMs(Object ms) {
    return 'Průměr $ms ms';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'Nejrychlejší $fastest ms, nejpomalejší $slowest ms';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count předčasných startů',
      few: '$count předčasné starty',
      one: '$count předčasný start',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective => 'Dokutálej kuličku do cíle, aniž spadne do díry.';

  @override
  String get g100Rule1 =>
      'Přejeď, použij šipky nebo klávesy se šipkami a nakloň desku. Kulička se kutálí, dokud ji nezastaví zeď.';

  @override
  String get g100Rule2 => 'Přejetím přes cíl kulička zapadne: úroveň hotová.';

  @override
  String get g100Rule3 =>
      'Přejetím přes díru zapadne také — a vrátí se na start.';

  @override
  String g100Rule4(Object levels) {
    return 'Každá úroveň ukazuje par, nejmenší počet tahů. Dokončením otevřeš další; úrovní je $levels.';
  }

  @override
  String get g100Tip1 =>
      'Přemýšlej pozpátku: které zdi by mohly zastavit kuličku v přímce s cílem?';

  @override
  String get g100Tip2 =>
      'Nápověda ukáže první tah nejkratší cesty od místa, kde kulička je.';

  @override
  String get g100IntoHole => 'Do díry — zpět na start.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Úroveň $level na $moves tahů',
      few: 'Úroveň $level na $moves tahy',
      one: 'Úroveň $level na $moves tah',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'To je par!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'Úroveň $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count děr',
      few: '$count díry',
      one: '$count díra',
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
    return 'Kulička na řádku $ballRow, sloupci $ballCol; cíl na řádku $goalRow, sloupci $goalCol';
  }

  @override
  String g100Try(Object direction) {
    return 'Zkus $direction.';
  }

  @override
  String get g100Swipe => 'Přejetím nakloníš desku.';

  @override
  String g100Tilt(Object direction) {
    return 'Naklonit $direction';
  }

  @override
  String get g94OthersCircles => 'Ostatní jsou samé kruhy.';

  @override
  String get g94OthersTriangles => 'Ostatní jsou samé trojúhelníky.';

  @override
  String get g94OthersSquares => 'Ostatní jsou samé čtverce.';

  @override
  String get g94OthersPentagons => 'Ostatní jsou samé pětiúhelníky.';

  @override
  String get g94OthersStars => 'Ostatní jsou samé hvězdy.';

  @override
  String get g94OthersBlue => 'Ostatní jsou všechny modré.';

  @override
  String get g94OthersAmber => 'Ostatní jsou všechny jantarové.';

  @override
  String get g94OthersGreen => 'Ostatní jsou všechny zelené.';

  @override
  String get g94OthersRed => 'Ostatní jsou všechny červené.';

  @override
  String get g94OthersSolid => 'Ostatní jsou všechny plné.';

  @override
  String get g94OthersOutlined => 'Ostatní jsou všechny jen obrysové.';

  @override
  String get g94OthersLarge => 'Ostatní jsou všechny velké.';

  @override
  String get g94OthersSmall => 'Ostatní jsou všechny malé.';

  @override
  String get g94OthersEven => 'Ostatní jsou všechna sudá.';

  @override
  String get g94OthersOdd => 'Ostatní jsou všechna lichá.';

  @override
  String g94OthersMultiple(Object n) {
    return 'Ostatní jsou násobky čísla $n.';
  }

  @override
  String get g94OthersTwoDigit => 'Ostatní jsou dvojciferná čísla.';

  @override
  String get g94OthersSquareNumbers => 'Ostatní jsou čtvercová čísla.';

  @override
  String get g94OthersPrime => 'Ostatní jsou prvočísla.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'Ostatní mají ciferný součet $n.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'Ostatní jsou ovoce — $word ne.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'Ostatní jsou zelenina — $word ne.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'Ostatní jsou barvy — $word ne.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'Ostatní jsou savci — $word ne.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'Ostatní jsou ptáci — $word ne.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'Ostatní jsou ryby — $word ne.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'Ostatní jsou planety — $word ne.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'Ostatní jsou kovy — $word ne.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'Ostatní jsou hudební nástroje — $word ne.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'Ostatní jsou dny v týdnu — $word ne.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'Ostatní jsou měsíce — $word ne.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'Ostatní jsou části těla — $word ne.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'Ostatní jsou nábytek — $word ne.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'Ostatní jsou nářadí — $word ne.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'Ostatní jsou dopravní prostředky — $word ne.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'Ostatní jsou stromy — $word ne.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'Ostatní jsou sporty — $word ne.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'Ostatní jsou druhy počasí — $word ne.';
  }

  @override
  String g94ShapeDescription(
    Object size,
    Object fill,
    Object colour,
    Object shape,
  ) {
    return '$shape: velikost $size, výplň $fill, barva $colour';
  }

  @override
  String get g94Circle => 'kruh';

  @override
  String get g94Triangle => 'trojúhelník';

  @override
  String get g94Square => 'čtverec';

  @override
  String get g94Pentagon => 'pětiúhelník';

  @override
  String get g94Star => 'hvězda';

  @override
  String get g94DescBlue => 'modrá';

  @override
  String get g94DescAmber => 'jantarová';

  @override
  String get g94DescGreen => 'zelená';

  @override
  String get g94DescRed => 'červená';

  @override
  String get g94DescSolid => 'plná';

  @override
  String get g94DescOutlined => 'obrysová';

  @override
  String get g94DescLarge => 'velká';

  @override
  String get g94DescSmall => 'malá';

  @override
  String get g99Objective =>
      'Každé písmeno přísloví bylo vyměněno za jiné. Zjisti, které je které.';

  @override
  String get g99Rule1 =>
      'Každé písmeno zastupuje jiné, všude stejně, a nikdy samo sebe.';

  @override
  String get g99Rule2 =>
      'Klepni na písmeno v hádance a pak na písmeno, které podle tebe zastupuje. Všechny výskyty se změní najednou.';

  @override
  String get g99Rule3 =>
      'Zelená písmena jsou nápovědy a nelze je měnit. Dvakrát použité písmeno zčervená.';

  @override
  String get g99Rule4 => 'Vyřeš to bez nápověd a zapíše se nejlepší čas.';

  @override
  String get g99Tip1 =>
      'Jednopísmenná slova jsou A nebo I. THE je nejčastější třípísmenné slovo.';

  @override
  String get g99Tip2 =>
      'Nejčastěji se objevující písmeno je často E, T nebo A.';

  @override
  String get g99ClearLetters => 'Vymazat má písmena';

  @override
  String g99CrackedIn(Object time) {
    return 'Rozluštěno za $time';
  }

  @override
  String get g99NewCipher => 'Nová šifra';

  @override
  String get g99AllPlacedWrong =>
      'Všechna písmena jsou doplněná, ale některá špatně.';

  @override
  String get g99RedTwice => 'Červené písmeno je použité pro dvě různá.';

  @override
  String get g99TapLetter => 'Klepni na písmeno v hádance.';

  @override
  String g99PickFor(Object letter) {
    return 'Teď vyber, co znamená $letter.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'Šifra $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'čte se $letter';
  }

  @override
  String get g99Unknown => 'neznámé';

  @override
  String get g99Clue => 'nápověda';

  @override
  String get g99UsedTwice => 'použito dvakrát';

  @override
  String get g21Objective =>
      'Vyplň všechna bílá pole tak, aby slova vodorovně i svisle odpovídala zadání.';

  @override
  String get g21Rule1 =>
      'Klepnutím pole vybereš; dalším klepnutím přepneš vodorovně/svisle.';

  @override
  String get g21Rule2 => 'Piš na klávesnici dole.';

  @override
  String get g21Rule3 => 'Zvýrazněné zadání je to, které právě řešíš.';

  @override
  String get g21Rule4 => 'Kontrola označí špatná písmena červeně.';

  @override
  String get g21Tip1 =>
      'Začni slovy, kterými si jistě víš rady; křížení udělá zbytek.';

  @override
  String get g21Tip2 =>
      'Písmeno z křížení, kterému věříš, vyloučí většinu možností.';

  @override
  String get g21ChoosePuzzle => 'Vybrat křížovku';

  @override
  String get g21CheckLetters => 'Zkontrolovat písmena';

  @override
  String get g21RevealAnswer => 'Odkrýt toto slovo';

  @override
  String g21PuzzleComplete(Object name) {
    return '„$name“ – hotovo';
  }

  @override
  String get g21Across => 'Vodorovně';

  @override
  String get g21Down => 'Svisle';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction — $clue';
  }

  @override
  String get g21Blocked => 'blokováno';

  @override
  String g21ClueNumber(Object number) {
    return 'zadání $number';
  }

  @override
  String get g21Wrong => 'špatně';

  @override
  String g21Key(Object letter) {
    return 'Klávesa $letter';
  }

  @override
  String get settingsRate => 'Ohodnotit Gamez';

  @override
  String get settingsRateSubtitle => 'Napiš hodnocení nebo recenzi v obchodě.';

  @override
  String get storeCouldNotOpen => 'Stránku v obchodě teď nejde otevřít.';

  @override
  String get updateTitle => 'Dostupná aktualizace';

  @override
  String get updateBody =>
      'Vyšla nová verze Gamez. Tvoje skóre i postup zůstanou zachované.';

  @override
  String get updateNow => 'Aktualizovat';

  @override
  String get updateLater => 'Později';

  @override
  String get updateRequiredTitle => 'Je nutná aktualizace';

  @override
  String get updateRequiredBody =>
      'Tato verze Gamez už není podporovaná. Aktualizuj ji, abys mohl hrát dál. Tvoje skóre i postup zůstanou zachované.';
}
