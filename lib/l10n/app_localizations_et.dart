// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Estonian (`et`).
class AppLocalizationsEt extends AppLocalizations {
  AppLocalizationsEt([String locale = 'et']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline => '100 loogikamängu. Vali üks ja löö oma rekord!';

  @override
  String get homeSearchHint => 'Otsi mänge…';

  @override
  String get homeNoResults => 'Mänge ei leitud.';

  @override
  String get homeCategoryAll => 'Kõik';

  @override
  String get settingsTitle => 'Seaded';

  @override
  String get settingsSectionLook => 'Välimus';

  @override
  String get settingsColors => 'Värvid';

  @override
  String get paletteNamePow => 'Pow';

  @override
  String get paletteNameJungle => 'Džungel';

  @override
  String get paletteNamePopArt => 'Popkunst';

  @override
  String get settingsTheme => 'Teema';

  @override
  String get settingsThemeLight => 'Hele';

  @override
  String get settingsThemeDark => 'Tume';

  @override
  String get settingsThemeSystem => 'Süsteemne';

  @override
  String get settingsTextSize => 'Teksti suurus';

  @override
  String get settingsTextSizeStandard => 'Tavaline';

  @override
  String get settingsTextSizeLarge => 'Suur';

  @override
  String get settingsTextSizeLarger => 'Suurem';

  @override
  String get settingsLanguage => 'Keel';

  @override
  String get settingsLanguageDevice => 'Seadme keel';

  @override
  String get settingsSectionSound => 'Heli ja vibratsioon';

  @override
  String get settingsSounds => 'Helid';

  @override
  String get settingsSoundsSubtitle =>
      'Koomiksilikud heliefektid käikude, võitude ja vigade puhul.';

  @override
  String get settingsVibration => 'Vibratsioon';

  @override
  String get settingsVibrationSubtitle =>
      'Kerge värin käikude, võitude ja vigade puhul.';

  @override
  String get settingsMotion => 'Liikumine';

  @override
  String get settingsMotionOff =>
      'Animatsioonid on väljas, sest seadmes on liikumise vähendamine sisse lülitatud.';

  @override
  String get settingsMotionOn =>
      'Mängudes on animatsioonid. Nende väljalülitamiseks lülita seadme seadetes sisse liikumise vähendamine.';

  @override
  String get settingsSectionSupport => 'Abi ja teave';

  @override
  String get settingsAbout => 'Rakendusest';

  @override
  String get settingsLicenses => 'Litsentsid';

  @override
  String get settingsAboutBlurb => '100 loogikamängu koomiksistiilis.';

  @override
  String get feedbackProblemTitle => 'Teata probleemist';

  @override
  String get feedbackIdeaTitle => 'Paku välja uus funktsioon';

  @override
  String get feedbackOtherTitle => 'Saada tagasisidet';

  @override
  String get feedbackProblemSubtitle => 'Midagi on katki, vale või segane';

  @override
  String get feedbackIdeaSubtitle => 'Idee, mis teeks Gamezi lõbusamaks';

  @override
  String get feedbackOtherSubtitle => 'Kõik muu, mida soovid meile öelda';

  @override
  String get feedbackProblemChip => 'Probleem';

  @override
  String get feedbackIdeaChip => 'Idee';

  @override
  String get feedbackOtherChip => 'Tagasiside';

  @override
  String get feedbackCouldNotOpen =>
      'Veebilehte ei õnnestunud avada. Kopeeri sõnum ja kleebi see hoopis aadressil ikompoz.com/contact.';

  @override
  String get feedbackCopiedPasteIt =>
      'Kopeeritud. Kleebi see aadressil ikompoz.com/contact.';

  @override
  String get feedbackCopyMessage => 'Kopeeri mu sõnum';

  @override
  String get feedbackContinue => 'Jätka lehel ikompoz.com';

  @override
  String get feedbackProblemIntro =>
      'Räägi, mis läks valesti. Loeme iga teadet ja selge kirjeldus aitab vea kiiremini parandada.';

  @override
  String get feedbackIdeaIntro =>
      'Mis teeks Gamezi sinu jaoks paremaks? Loeme iga ideed, olgu see uus mäng, uus tase või väike muudatus.';

  @override
  String get feedbackOtherIntro =>
      'Mis sulle meeldib, mis mitte või mida sooviksid teisiti. Loeme iga sõnumit.';

  @override
  String get feedbackProblemHint =>
      'Millist mängu mängisid, mis juhtus ja mida ootasid?';

  @override
  String get feedbackIdeaHint =>
      'Mida tahaksid mängida või teha, mida praegu ei saa?';

  @override
  String get feedbackOtherHint => 'Sinu sõnum';

  @override
  String feedbackMinLength(int count) {
    return 'Kirjuta vähemalt $count tähemärki.';
  }

  @override
  String get feedbackPrivacyNote =>
      'Sõnum avaneb meie veebilehel, kus lisad oma nime ja e-posti aadressi, et saaksime vastata. Ära palun kirjuta sõnumisse endasse isikuandmeid.';

  @override
  String get feedbackIncludeDetails => 'Lisa tehnilised andmed';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'Aitab meil põhjuse kiiremini leida. Need ei võimalda sind tuvastada.';

  @override
  String get feedbackHideDetails => 'Peida üksikasjad';

  @override
  String get feedbackSeeDetails => 'Vaata, mida saadetakse';

  @override
  String get feedbackProblemThanks =>
      'Sinu teade on meie veebilehel täidetud. Lisa seal oma nimi ja e-posti aadress ning vajuta Send. Loeme kõiki ja parandame, mida saame, nii kiiresti kui võimalik.';

  @override
  String get feedbackIdeaThanks =>
      'Sinu idee on meie veebilehel täidetud. Lisa seal oma nimi ja e-posti aadress ning vajuta Send. Loeme iga ettepanekut ja arvestame sellega edasisi plaane tehes.';

  @override
  String get feedbackOtherThanks =>
      'Sinu sõnum on meie veebilehel täidetud. Lisa seal oma nimi ja e-posti aadress ning vajuta Send — loeme kõiki.';

  @override
  String get feedbackAlmostThere => 'Peaaegu valmis';

  @override
  String get feedbackYourReference => 'Sinu viitenumber';

  @override
  String get feedbackReferenceNote =>
      'See on teemareal. Maini seda, kui kirjutad meile selle sõnumi kohta.';

  @override
  String get commonCopy => 'Kopeeri';

  @override
  String get commonCopied => 'Kopeeritud';

  @override
  String get commonDone => 'Valmis';

  @override
  String get commonCancel => 'Tühista';

  @override
  String get commonNewGame => 'Uus mäng';

  @override
  String get gameRestartTitle => 'Kas alustada uut mängu?';

  @override
  String get gameRestartBody => 'Praegune seis läheb kaotsi.';

  @override
  String get gameHowToPlay => 'Kuidas mängida';

  @override
  String get gameNewGameTooltip => 'Uus mäng';

  @override
  String get gameNewPersonalBest => 'Uus isiklik rekord!';

  @override
  String get howToPlayObjective => 'Eesmärk';

  @override
  String get howToPlayTips => 'Nipid';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'Sudoku';

  @override
  String get game03Name => 'Miinipilduja';

  @override
  String get game04Name => 'Ussimäng';

  @override
  String get game05Name => 'Kukkuvad klotsid';

  @override
  String get game06Name => '15 klotsi';

  @override
  String get game07Name => 'Neli ritta';

  @override
  String get game08Name => 'Nonogramm';

  @override
  String get game09Name => 'Sõnaarvamine';

  @override
  String get game10Name => 'Tuled kustu';

  @override
  String get game11Name => 'Koodimurdja';

  @override
  String get game12Name => 'Värviuputus';

  @override
  String get game13Name => 'Värvivood';

  @override
  String get game14Name => 'Sokoban';

  @override
  String get game15Name => 'Torud';

  @override
  String get game16Name => 'Värvikaja';

  @override
  String get game17Name => 'Mälupaarid';

  @override
  String get game18Name => 'Laevade pommitamine';

  @override
  String get game19Name => 'Poomismäng';

  @override
  String get game20Name => 'Sõnaotsing';

  @override
  String get game21Name => 'Mini-ristsõna';

  @override
  String get game22Name => '8 klotsi';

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
  String get game28Name => 'Telgid';

  @override
  String get game29Name => 'Nonogrammi viilud';

  @override
  String get game30Name => 'Arvupuurid';

  @override
  String get game31Name => 'Tähearvutus';

  @override
  String get game32Name => 'Maagiline ruut';

  @override
  String get game33Name => 'Loogikaelemendid';

  @override
  String get game34Name => 'Nim';

  @override
  String get game35Name => 'Punktid ja kastid';

  @override
  String get game36Name => 'Trips-traps-trull';

  @override
  String get game37Name => 'Gomoku';

  @override
  String get game38Name => 'Reversi';

  @override
  String get game39Name => 'Maleülesanded';

  @override
  String get game40Name => 'Kabe';

  @override
  String get game41Name => 'Mahjongi pasjanss';

  @override
  String get game42Name => 'Klondike’i pasjanss';

  @override
  String get game43Name => 'FreeCell';

  @override
  String get game44Name => 'Ämblikupasjanss';

  @override
  String get game45Name => 'Mancala';

  @override
  String get game46Name => 'Hanoi tornid';

  @override
  String get game47Name => 'Labürint';

  @override
  String get game48Name => 'Lühim tee';

  @override
  String get game49Name => 'Sillad';

  @override
  String get game50Name => 'Binaarmõistatus';

  @override
  String get game51Name => 'Einsteini mõistatus';

  @override
  String get game52Name => 'Tähelahing';

  @override
  String get game53Name => 'Termomeetrid';

  @override
  String get game54Name => 'Binairo';

  @override
  String get game55Name => 'Pilvelõhkujad';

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
  String get game61Name => 'Galaktikad';

  @override
  String get game62Name => 'Yin-Yang';

  @override
  String get game63Name => 'Dominosa';

  @override
  String get game64Name => 'Masyu';

  @override
  String get game65Name => 'Oja';

  @override
  String get game66Name => 'Mochikoro';

  @override
  String get game67Name => 'Shakashaka';

  @override
  String get game68Name => 'Klotsimõistatus';

  @override
  String get game69Name => 'Tangram';

  @override
  String get game70Name => 'Pentomino';

  @override
  String get game71Name => 'Värvisortimine';

  @override
  String get game72Name => 'Veesortimine';

  @override
  String get game73Name => 'Pallisortimine';

  @override
  String get game74Name => 'Pulgasolitaar';

  @override
  String get game75Name => 'Teemantpulgad';

  @override
  String get game76Name => 'Liiklusummik';

  @override
  String get game77Name => 'Klotsipõgenemine';

  @override
  String get game78Name => 'Parkimiskaos';

  @override
  String get game79Name => 'Loogikapusle';

  @override
  String get game80Name => 'Peeglilabürint';

  @override
  String get game81Name => 'Laserikast';

  @override
  String get game82Name => 'Arvurist';

  @override
  String get game83Name => 'Pusle-Sudoku';

  @override
  String get game84Name => 'Noole-Sudoku';

  @override
  String get game85Name => 'Killer-Sudoku';

  @override
  String get game86Name => 'N lippu';

  @override
  String get game87Name => 'Ratsu teekond';

  @override
  String get game88Name => 'Kaardi värvimine';

  @override
  String get game89Name => 'Euleri tee';

  @override
  String get game90Name => 'Kolmikud';

  @override
  String get game91Name => '24 mäng';

  @override
  String get game92Name => 'Sihtarv';

  @override
  String get game93Name => 'Arvujada';

  @override
  String get game94Name => 'Leia üleliigne';

  @override
  String get game95Name => 'Mustrilukk';

  @override
  String get game96Name => 'Mõttepööre';

  @override
  String get game97Name => 'Stroopi test';

  @override
  String get game98Name => 'Reaktsiooniaeg';

  @override
  String get game99Name => 'Šifrimurdja';

  @override
  String get game100Name => 'Libisev labürint';

  @override
  String get categoryArcade => 'Arkaad';

  @override
  String get categoryCard => 'Kaardid';

  @override
  String get categoryChess => 'Male';

  @override
  String get categoryCognitive => 'Tunnetus';

  @override
  String get categoryDeduction => 'Järeldus';

  @override
  String get categoryFitting => 'Sobitamine';

  @override
  String get categoryGraph => 'Graafid';

  @override
  String get categoryJumping => 'Hüpped';

  @override
  String get categoryLogic => 'Loogika';

  @override
  String get categoryMatching => 'Paarid';

  @override
  String get categoryMath => 'Matemaatika';

  @override
  String get categoryMemory => 'Mälu';

  @override
  String get categoryNavigation => 'Navigeerimine';

  @override
  String get categoryNumber => 'Arvud';

  @override
  String get categoryOptics => 'Optika';

  @override
  String get categoryPath => 'Rajad';

  @override
  String get categoryPattern => 'Mustrid';

  @override
  String get categoryPuzzle => 'Nuputamine';

  @override
  String get categoryRotation => 'Pööramine';

  @override
  String get categorySliding => 'Nihutamine';

  @override
  String get categorySorting => 'Sortimine';

  @override
  String get categorySpatial => 'Ruumiline';

  @override
  String get categoryStrategy => 'Strateegia';

  @override
  String get categoryToggle => 'Lülitid';

  @override
  String get categoryTwoPlayer => 'Kahele';

  @override
  String get categoryWord => 'Sõnad';

  @override
  String get game01Description => 'Liida klotse, kuni saad 2048.';

  @override
  String get game02Description =>
      'Täida numbritega 1–9 ilma kordusteta reas, veerus ja ruudus.';

  @override
  String get game03Description => 'Ava ruute ja märgi miinid lipuga.';

  @override
  String get game04Description => 'Söö, kasva pikemaks ja väldi iseennast.';

  @override
  String get game05Description => 'Lao kukkuvaid tetrominosid ja puhasta ridu.';

  @override
  String get game06Description => 'Nihuta klotsid 1–15 õigesse järjekorda.';

  @override
  String get game07Description => 'Poeta kettaid ja saa 4 ritta.';

  @override
  String get game08Description => 'Täida lahtreid rea- ja veeruarvude järgi.';

  @override
  String get game09Description => 'Arva ära 5-täheline sõna 6 katsega.';

  @override
  String get game10Description => 'Lülita kõik tuled kustu.';

  @override
  String get game11Description => 'Arva ära salajane 4 värvi kood.';

  @override
  String get game12Description => 'Valluta värve valides kogu ruudustik.';

  @override
  String get game13Description =>
      'Ühenda sama värvi punktid ja täida kõik lahtrid.';

  @override
  String get game14Description => 'Lükka kastid sihtruutudele.';

  @override
  String get game15Description =>
      'Pööra torujuppe, et ühendada allikas väljundiga.';

  @override
  String get game16Description => 'Korda järjest pikenevat värvijada.';

  @override
  String get game17Description => 'Pööra kaarte ja leia sobivad paarid.';

  @override
  String get game18Description => 'Uputa vaenlase laevastik.';

  @override
  String get game19Description =>
      'Arva sõna ära, enne kui poodu on joonistatud.';

  @override
  String get game20Description => 'Leia täheruudustikust peidetud sõnad.';

  @override
  String get game21Description => 'Lahenda 5×5 ristsõna.';

  @override
  String get game22Description => 'Nihuta 8 klotsi järjekorda.';

  @override
  String get game23Description =>
      'Täida numbrid nii, et read annaksid vihje summad.';

  @override
  String get game24Description =>
      'Varjuta lahtreid, et kaotada korduvad arvud.';

  @override
  String get game25Description => 'Jaga ruudustik saarteks ja mereks.';

  @override
  String get game26Description =>
      'Joonista üks suletud silmus arvvihjete järgi.';

  @override
  String get game27Description =>
      'Paiguta lambid, et valgustada kõik valged lahtrid.';

  @override
  String get game28Description =>
      'Pane telgid puude kõrvale, ilma et need puutuksid.';

  @override
  String get game29Description => 'Taasta kujund 3 ribamõistatuse abil.';

  @override
  String get game30Description => 'Täida ruudustik puuride tehete järgi.';

  @override
  String get game31Description =>
      'Lahenda tähtede ja numbrite asendusmõistatusi.';

  @override
  String get game32Description =>
      'Paiguta arvud nii, et kõik summad oleksid võrdsed.';

  @override
  String get game33Description =>
      'Jälgi bittide teed läbi AND-, OR- ja NOT-elementide.';

  @override
  String get game34Description =>
      'Võidu saavutamiseks eemalda esemeid targalt.';

  @override
  String get game35Description => 'Sulge kaste ja kogu punkte.';

  @override
  String get game36Description => 'Saa kolm ritta.';

  @override
  String get game37Description => 'Esimesena 5 ritta 15×15 laual.';

  @override
  String get game38Description => 'Pööra vastase kettaid ja valitse lauda.';

  @override
  String get game39Description =>
      'Lahenda ühe- ja kahekäigulisi mati ülesandeid.';

  @override
  String get game40Description => 'Löö kõik vastase nupud.';

  @override
  String get game41Description => 'Eemalda sobivad vabad klotsipaarid.';

  @override
  String get game42Description => 'Ehita neli mastialust ässast kuningani.';

  @override
  String get game43Description => 'Korista kõik kaardid nelja vaba pesa abil.';

  @override
  String get game44Description => 'Ehita ja eemalda terveid mastiridu.';

  @override
  String get game45Description => 'Külva kive, et täita oma varasalv.';

  @override
  String get game46Description => 'Tõsta kettavirn teisele pulgale.';

  @override
  String get game47Description => 'Leia tee läbi juhuslikult loodud labürindi.';

  @override
  String get game48Description => 'Vaata, kuidas BFS ja A* leiavad lühima tee.';

  @override
  String get game49Description => 'Ühenda saared õige arvu sildadega.';

  @override
  String get game50Description =>
      'Täida 0-de ja 1-dega tasakaalu ja erinevuse reegleid järgides.';

  @override
  String get game51Description => 'Tuleta vihjete põhjal, kellel on kala.';

  @override
  String get game52Description =>
      'Pane igasse ritta, veergu ja piirkonda 2 tähte.';

  @override
  String get game53Description =>
      'Täida termomeetrid rea- ja veeruarvude järgi.';

  @override
  String get game54Description => '6×6 binaarruudustik tasakaalureeglitega.';

  @override
  String get game55Description =>
      'Täida kõrgused nii, et servade nähtavusvihjed klapiksid.';

  @override
  String get game56Description => 'Täida numbrid võrratusmärke järgides.';

  @override
  String get game57Description =>
      'Paiguta järjestikused arvud, ka diagonaalis kõrvuti.';

  @override
  String get game58Description =>
      'Järjestikused arvud peavad olema külgepidi kõrvuti.';

  @override
  String get game59Description => 'Puuritehted ilma korduvate numbriteta.';

  @override
  String get game60Description =>
      'Täida alad 1–N, sama number ei tohi puutuda.';

  @override
  String get game61Description =>
      'Loo punktide ümber pöördsümmeetrilised alad.';

  @override
  String get game62Description =>
      'Värvi lahtrid mustaks ja valgeks; kumbki värv jääb ühtseks.';

  @override
  String get game63Description =>
      'Leia arvuruudustikust peidetud doominokivid.';

  @override
  String get game64Description =>
      'Joonista silmus valgete ja mustade ringide reeglite järgi.';

  @override
  String get game65Description =>
      'Varjuta lahtreid nii, et vesi saaks voolata; nurgaarvud piiravad.';

  @override
  String get game66Description =>
      'Varjuta ristkülikukujulised saared, igas üks suuruse arv.';

  @override
  String get game67Description =>
      'Paiguta kolmnurki, et tekiksid valged ristkülikud.';

  @override
  String get game68Description =>
      'Lohista klotse ja täida read 10×10 ruudustikus.';

  @override
  String get game69Description => 'Täida siluett 7 tükiga.';

  @override
  String get game70Description => 'Mahuta kõik 12 pentominot ristkülikusse.';

  @override
  String get game71Description =>
      'Vala vedelikku ja sordi katsutid värvi järgi.';

  @override
  String get game72Description =>
      'Sordi 4 kihiga katsutites värvilist vedelikku.';

  @override
  String get game73Description => 'Liiguta palle ja sordi torud värvi järgi.';

  @override
  String get game74Description => 'Hüppa pulkadega, kuni keskele jääb üks.';

  @override
  String get game75Description =>
      'Pulgasolitaari variant teemandikujulisel laual.';

  @override
  String get game76Description =>
      'Nihuta autosid ja vabasta punane auto ummikust.';

  @override
  String get game77Description => 'Nihuta klotse ja vabasta väljapääsuklots.';

  @override
  String get game78Description => 'Sõida autod parklast välja.';

  @override
  String get game79Description =>
      'Pööra tükke, kuni kõik ühised servad klapivad.';

  @override
  String get game80Description =>
      'Paiguta peeglid, et laserkiir jõuaks märkideni.';

  @override
  String get game81Description =>
      'Tuleta peidetud peeglid laseri sisenemis- ja väljumispunktidest.';

  @override
  String get game82Description =>
      'Eemalda arvud, et read ja veerud annaksid õige summa.';

  @override
  String get game83Description =>
      'Sudoku ebakorrapäraste puslekujuliste aladega.';

  @override
  String get game84Description => 'Sudoku, kus noole numbrite summa on ringis.';

  @override
  String get game85Description => 'Sudoku puuride summadega.';

  @override
  String get game86Description =>
      'Paiguta N lippu nii, et need ei ründaks üksteist.';

  @override
  String get game87Description => 'Käi ratsuga igal ruudul täpselt üks kord.';

  @override
  String get game88Description =>
      'Värvi kaart 4 värviga; naabrid ei tohi olla sama värvi.';

  @override
  String get game89Description =>
      'Tõmba kõik servad täpselt üks kord pliiatsit tõstmata.';

  @override
  String get game90Description =>
      'Leia 3 kaarti, mille tunnused on kõik samad või kõik erinevad.';

  @override
  String get game91Description => 'Tee 4 arvust tehetega 24.';

  @override
  String get game92Description =>
      'Kombineeri 6 arvu, et saada kolmekohaline sihtarv.';

  @override
  String get game93Description => 'Ennusta arvujada järgmine liige.';

  @override
  String get game94Description => 'Puuduta seda, mis teistega ei sobi.';

  @override
  String get game95Description =>
      'Jäta punktimuster meelde ja joonista see järele.';

  @override
  String get game96Description => 'Leia õigesti pööratud kujund.';

  @override
  String get game97Description => 'Puuduta kirja värvi, mitte sõna teksti.';

  @override
  String get game98Description =>
      'Puuduta sähvatust nii kiiresti kui võimalik.';

  @override
  String get game99Description => 'Dekodeeri asendusšifriga fraase.';

  @override
  String get game100Description => 'Veereta palli libistades läbi labürindi.';

  @override
  String get commonScore => 'Skoor';

  @override
  String get commonBest => 'Rekord';

  @override
  String get commonKeepPlaying => 'Mängi edasi';

  @override
  String get commonNoMovesLeft => 'Käike pole enam';

  @override
  String commonFinalScore(Object score) {
    return 'Lõpptulemus: $score';
  }

  @override
  String get commonBoardSize => 'Laua suurus';

  @override
  String get commonDifficulty => 'Raskusaste';

  @override
  String get commonEasy => 'Lihtne';

  @override
  String get commonMedium => 'Paras';

  @override
  String get commonHard => 'Raske';

  @override
  String get commonTime => 'Aeg';

  @override
  String get commonMoves => 'Käigud';

  @override
  String get commonLevel => 'Tase';

  @override
  String get commonPause => 'Paus';

  @override
  String get commonPlay => 'Mängi';

  @override
  String get commonStart => 'Alusta';

  @override
  String get commonGameOver => 'Mäng läbi';

  @override
  String get commonYouWin => 'Võitsid!';

  @override
  String get commonDrawBoardFull => 'Viik — laud on täis';

  @override
  String commonCellAt(Object row, Object col) {
    return 'Rida $row, veerg $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'tühi';

  @override
  String commonSolvedInTime(Object time) {
    return 'Lahendamise aeg: $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lahendatud $count käiguga',
      one: 'Lahendatud $count käiguga',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'Näita vihjet';

  @override
  String get commonRetryPuzzle => 'Proovi seda mõistatust uuesti';

  @override
  String get commonErase => 'Kustuta';

  @override
  String get commonDelete => 'Kustuta';

  @override
  String get commonYou => 'Sina';

  @override
  String get commonAi => 'TI';

  @override
  String get commonAiDifficulty => 'TI tugevus';

  @override
  String get commonAiThinking => 'TI mõtleb…';

  @override
  String get commonTapNewGame => 'Uuesti mängimiseks puuduta „Uus mäng“.';

  @override
  String get commonMistakes => 'Vead';

  @override
  String get commonSolved => 'Lahendatud';

  @override
  String get commonStreak => 'Seeria';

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
    return '$size×$size — lihtsam';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — raskem';
  }

  @override
  String get g01Objective => 'Liida klotse, kuni tekib klots väärtusega 2048.';

  @override
  String get g01Rule1 =>
      'Libista sõrmega (või kasuta nooleklahve), et kõik klotsid ühes suunas nihutada.';

  @override
  String get g01Rule2 =>
      'Kaks sama arvuga klotsi liituvad üheks kahekordse väärtusega klotsiks.';

  @override
  String get g01Rule3 => 'Pärast iga lauda muutvat käiku ilmub uus 2 või 4.';

  @override
  String get g01Rule4 =>
      'Mäng lõpeb, kui laud on täis ja ühtegi klotsi ei saa liita.';

  @override
  String get g01Tip1 =>
      'Hoia suurimat klotsi nurgas ja ehita selle poole rida.';

  @override
  String get g01Tip2 =>
      'Väldi libistamist suunas, mis viiks suurima klotsi nurgast ära.';

  @override
  String g01Reached(Object tile) {
    return 'Saavutasid $tile!';
  }

  @override
  String get g01KeepGoing => 'Jätka, et saada kõrgem skoor.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size, siht $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size, siht $target — raskem';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size, siht $target — avaram';
  }

  @override
  String get g01Footer => 'Klotside nihutamiseks libista.';

  @override
  String get g02Objective =>
      'Täida kõik tühjad lahtrid nii, et igas reas, veerus ja 3×3 ruudus oleksid numbrid 1 kuni 9 täpselt üks kord.';

  @override
  String get g02Rule1 =>
      'Puuduta lahtrit, et see valida, ja siis numbrit, et see sisestada.';

  @override
  String get g02Rule2 =>
      'Lahtri tühjendamiseks puuduta sama numbrit uuesti või kasuta kustutusklahvi.';

  @override
  String get g02Rule3 =>
      'Algsed numbrid on paksus kirjas ja neid ei saa muuta.';

  @override
  String get g02Rule4 =>
      'Korduvad numbrid tõstetakse esile, et vead oleksid hästi näha.';

  @override
  String get g02Tip1 =>
      'Otsi ridu, veerge või ruute, kus on juba kaheksa numbrit.';

  @override
  String get g02Tip2 =>
      'Kui jääd hätta, kasuta vihjet — see täidab ühe lahtri õigesti.';

  @override
  String get g02RevealCell => 'Ava üks lahter';

  @override
  String g02CellsLeft(Object count) {
    return 'Jäänud: $count';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kasutatud $count vihjet — rekordiks lahenda vihjeteta.',
      one: 'Kasutatud $count vihje — rekordiks lahenda vihjeteta.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => 'Ava kõik ruudud, mille all pole miini.';

  @override
  String get g03Rule1 =>
      'Puuduta ruutu, et see avada. Esimene puudutus on alati ohutu.';

  @override
  String get g03Rule2 => 'Arv näitab, mitu miini selle ruuduga külgneb.';

  @override
  String get g03Rule3 =>
      'Hoia ruutu pikalt all, et märkida oletatav miin lipuga.';

  @override
  String get g03Rule4 =>
      'Puuduta avatud arvu, mille kõik miinid on lipuga märgitud, et avada ülejäänud naabrid.';

  @override
  String get g03Rule5 => 'Kui avad miini, on voor läbi.';

  @override
  String get g03Tip1 =>
      'Alusta keskelt — esimene puudutus avab alati terve ala.';

  @override
  String get g03Tip2 =>
      'Kui „1“ puutub kokku täpselt ühe peidetud ruuduga, on seal miin.';

  @override
  String g03ClearedIn(Object time) {
    return 'Puhastamise aeg: $time';
  }

  @override
  String get g03HitMine => 'Astusid miini otsa';

  @override
  String get g03MinesShown => 'Ülejäänud miinid on näidatud punasega.';

  @override
  String get g03Mines => 'Miinid';

  @override
  String get g03Reveal => 'Ava';

  @override
  String get g03Flag => 'Lipp';

  @override
  String get g03Flagged => 'lipuga';

  @override
  String get g03Hidden => 'peidus';

  @override
  String get g03Mine => 'miin';

  @override
  String get g04Objective =>
      'Söö nii palju toitu kui suudad, ilma millegi otsa sõitmata.';

  @override
  String get g04Rule1 => 'Juhi ussi libistades või nooleklahvidega.';

  @override
  String get g04Rule2 => 'Iga toidupala annab 10 punkti ja teeb ussi pikemaks.';

  @override
  String get g04Rule3 => 'Kasvades liigub uss aina kiiremini.';

  @override
  String get g04Rule4 => 'Seina või oma keha tabamine lõpetab mängu.';

  @override
  String get g04Tip1 =>
      'Oma sabale võid julgelt järgneda — see liigub eest ära.';

  @override
  String get g04Tip2 => 'Alguses hoia servade lähedale ja jäta keskosa vabaks.';

  @override
  String get g04Perfect => 'Täiuslik mäng — täitsid kogu laua!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'Pikkus $length · Skoor $score';
  }

  @override
  String get g04Length => 'Pikkus';

  @override
  String get g04FooterRunning => 'Juhtimiseks libista.';

  @override
  String get g04FooterIdle => 'Alustamiseks libista või vajuta „Mängi“.';

  @override
  String get g05Objective =>
      'Puhasta võimalikult palju ridu, enne kui virn jõuab üles.';

  @override
  String get g05Rule1 =>
      'Libista vasakule või paremale, et kukkuvat tükki liigutada; puuduta, et seda pöörata.';

  @override
  String get g05Rule2 => 'Libista alla, et tükk kohe kukutada.';

  @override
  String get g05Rule3 => 'Täida terve rida, et see kaoks ja annaks punkte.';

  @override
  String get g05Rule4 =>
      'Mitme rea korraga puhastamine annab palju rohkem punkte.';

  @override
  String get g05Rule5 =>
      'Iga kümne reaga tõuseb tase ja tükid kukuvad kiiremini.';

  @override
  String get g05Tip1 => 'Õrn piirjoon näitab, kuhu tükk maandub.';

  @override
  String get g05Tip2 =>
      'Kui tükki veel paigutada ei saa, pane see hoidlasse ja too hiljem tagasi.';

  @override
  String get g05Tip3 =>
      'Hoia üks veerg pika tüki jaoks vaba, et puhastada neli rida korraga.';

  @override
  String get g05Lines => 'Read';

  @override
  String get g05ToppedOut => 'Virn jõudis üles';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return 'Read: $lines · Tase: $level';
  }

  @override
  String get g05FieldRunning =>
      'Mänguväli. Puuduta pööramiseks; libista liigutamiseks või kukutamiseks.';

  @override
  String get g05FieldIdle => 'Mänguväli. Puuduta alustamiseks.';

  @override
  String get g05Hold => 'Hoidla';

  @override
  String get g05Next => 'Järgmine';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: tühi';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: tükk $piece';
  }

  @override
  String get g05MoveLeft => 'Liiguta vasakule';

  @override
  String get g05Rotate => 'Pööra';

  @override
  String get g05HardDrop => 'Kukuta kohe';

  @override
  String get g05MoveRight => 'Liiguta paremale';

  @override
  String get g06Objective =>
      'Nihuta klotse, kuni need on järjekorras 1 kuni 15 ja tühi koht on viimane.';

  @override
  String get g06Rule1 =>
      'Puuduta mõnda klotsi, mis on tühja kohaga samas reas või veerus.';

  @override
  String get g06Rule2 =>
      'Kogu rea või veeru osa klotsi ja tühja koha vahel nihkub korraga.';

  @override
  String get g06Rule3 => 'Õigel kohal olevad klotsid on esile tõstetud.';

  @override
  String get g06Tip1 =>
      'Lahenda esmalt ülemine rida, siis vasak veerg ja liigu sissepoole.';

  @override
  String get g06Tip2 => 'Iga jagatud seis on kindlasti lahendatav.';

  @override
  String get g06Placed => 'Paigas';

  @override
  String get g06Footer => 'Nihutamiseks puuduta esile tõusnud klotsi.';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return 'Klots $value, rida $row, veerg $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return 'Klots $value, rida $row, veerg $col, saab liigutada';
  }

  @override
  String get g07Objective => 'Saa neli oma ketast ritta enne kui TI.';

  @override
  String get g07Rule1 => 'Puuduta veergu, et sinna ketas poetada.';

  @override
  String get g07Rule2 => 'Kettad kuhjuvad alt üles.';

  @override
  String get g07Rule3 => 'Neli ritta võidab — rõhtsalt, püsti või diagonaalis.';

  @override
  String get g07Rule4 => 'Kui laud täitub ja rida pole, on viik.';

  @override
  String get g07Tip1 => 'Keskmine veerg osaleb kõige rohkemates võiduridades.';

  @override
  String get g07Tip2 => 'Otsi käiku, mis tekitab korraga kaks ähvardust.';

  @override
  String get g07FourInRow => 'Neli ritta.';

  @override
  String get g07AiWins => 'TI võidab';

  @override
  String get g07TryCentre => 'Järgmine kord proovi keskmist veergu.';

  @override
  String get g07YourTurn => 'Sinu käik — puuduta veergu, et ketas poetada.';

  @override
  String g07ColumnDrop(Object col) {
    return 'Veerg $col, puuduta poetamiseks';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'Veerg $col, täis';
  }

  @override
  String get g08Objective => 'Täida ruudud, mis moodustavad peidetud pildi.';

  @override
  String get g08Rule1 =>
      'Rea või veeru kõrval olevad arvud näitavad järjest täidetud ruutude rühmi õiges järjekorras.';

  @override
  String get g08Rule2 =>
      'Vihje „3 1“ tähendab kolme täidetud ruutu, vähemalt üht vahet ja siis üht täidetud ruutu.';

  @override
  String get g08Rule3 =>
      'Puuduta ruutu, et see täita; puuduta uuesti, et tühjendada.';

  @override
  String get g08Rule4 =>
      'Ristirežiimis saad märkida ruudud, mis on kindlasti tühjad.';

  @override
  String get g08Rule5 => 'Vihje muutub tuhmiks, kui rida sellele vastab.';

  @override
  String get g08Tip1 =>
      'Alusta pikimatest vihjetest — neil on kõige vähem võimalikke asukohti.';

  @override
  String get g08Tip2 =>
      'Iga mõistatuse saab lahendada loogikaga; kunagi pole vaja arvata.';

  @override
  String get g08ClearMarks => 'Kustuta märgid';

  @override
  String get g08Left => 'Jäänud';

  @override
  String get g08Complete => 'Pilt on valmis!';

  @override
  String get g08NoMistakes => 'Lahendatud ühegi veata.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Teel tegid $count viga.',
      one: 'Teel tegid $count vea.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'Täida';

  @override
  String get g08Cross => 'Rist';

  @override
  String get g08Filled => 'täidetud';

  @override
  String get g08Crossed => 'maha tõmmatud';

  @override
  String get g09Objective =>
      'Arva ära peidetud viietäheline sõna kuue katsega.';

  @override
  String get g09Rule1 =>
      'Tipi viietäheline sõna ja vajuta selle saatmiseks ENTER.';

  @override
  String get g09Rule2 =>
      'Roheline ruut tähendab, et täht on õige ja õiges kohas.';

  @override
  String get g09Rule3 =>
      'Kollane ruut tähendab, et täht on sõnas, aga teises kohas.';

  @override
  String get g09Rule4 => 'Hall ruut tähendab, et tähte pole sõnas üldse.';

  @override
  String get g09Rule5 =>
      'Klaviatuur värvub vastavalt sellele, mida iga tähe kohta teada saad.';

  @override
  String get g09Rule6 =>
      'Raske režiim (leek, enne esimest pakkumist): kõiki saadud vihjeid tuleb kasutada — rohelised tähed jäävad paigale, kollased tähed peavad esinema.';

  @override
  String get g09Tip1 =>
      'Alusta sõnaga, kus on palju täishäälikuid ja levinud kaashäälikuid.';

  @override
  String get g09Tip2 =>
      'Korduv täht saab vaid nii palju märke, kui mitu korda see vastuses esineb.';

  @override
  String get g09HardOn => 'Raske režiim: vihjeid tuleb kasutada';

  @override
  String get g09HardOff => 'Raske režiim väljas';

  @override
  String get g09TooShort => 'Tähti on liiga vähe';

  @override
  String get g09NotAWord => 'Seda sõna pole loendis';

  @override
  String get g09RoundOver => 'Voor on läbi';

  @override
  String get g09UseHints => 'Kasuta vihjeid';

  @override
  String g09MustPlace(Object position, Object letter) {
    return 'Täht $position peab olema $letter.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'Pakkumises peab olema täht $letter.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lahendatud $count katsega',
      one: 'Lahendatud $count katsega',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'Seeria: $count';
  }

  @override
  String get g09NextWord => 'Järgmine sõna';

  @override
  String g09WordWas(Object word) {
    return 'Õige sõna: $word';
  }

  @override
  String get g09StreakReset => 'Sinu seeria nullistus.';

  @override
  String get g09TryAnother => 'Proovi järgmist';

  @override
  String get g09HardModeOnTooltip => 'Raske režiim on sees';

  @override
  String get g09HardModeTooltip => 'Raske režiim (enne esimest pakkumist)';

  @override
  String get g09Tries => 'Katsed';

  @override
  String get g09Correct => 'õige';

  @override
  String get g09WrongPlace => 'vale koht';

  @override
  String get g09NotInWord => 'pole sõnas';

  @override
  String get g09NotSubmitted => 'saatmata';

  @override
  String get g09Enter => 'ENTER';

  @override
  String get g10Objective => 'Kustuta kõik tuled.';

  @override
  String get g10Rule1 =>
      'Tule puudutamine lülitab selle ja neli kõrvalasuvat tuld ümber.';

  @override
  String get g10Rule2 => 'Diagonaalsed naabrid ei muutu.';

  @override
  String get g10Rule3 => 'Sama tule kaks korda vajutamine tühistab iseenda.';

  @override
  String get g10Rule4 => 'Iga jagatud mõistatus on lahendatav.';

  @override
  String get g10Tip1 =>
      'Liigu ülalt alla: kustuta ülemine rida, kasutades selle all olevat rida.';

  @override
  String get g10Tip2 =>
      'Järjekord ei loe — loeb vaid, milliseid tulesid vajutad ja mitu korda.';

  @override
  String get g10Lit => 'Põleb';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kõik tuled kustutatud $count käiguga',
      one: 'Kõik tuled kustutatud $count käiguga',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'Puuduta tuld, et lülitada seda ja selle naabreid.';

  @override
  String get g10On => 'põleb';

  @override
  String get g10Off => 'kustus';

  @override
  String get commonColorBlue => 'Sinine';

  @override
  String get commonColorYellow => 'Kollane';

  @override
  String get commonColorGreen => 'Roheline';

  @override
  String get commonColorRed => 'Punane';

  @override
  String get commonColorPurple => 'Lilla';

  @override
  String get commonColorCyan => 'Tsüaan';

  @override
  String get commonColorPink => 'Roosa';

  @override
  String get commonColorOrange => 'Oranž';

  @override
  String get commonColorLime => 'Laimiroheline';

  @override
  String get commonColorNavy => 'Tumesinine';

  @override
  String get commonNormal => 'Tavaline';

  @override
  String get commonUndo => 'Tagasi';

  @override
  String get commonRestart => 'Uuesti';

  @override
  String get commonNewPuzzle => 'Uus mõistatus';

  @override
  String get commonNextPuzzle => 'Järgmine mõistatus';

  @override
  String get commonNextLevel => 'Järgmine tase';

  @override
  String get commonPlayAgain => 'Mängi uuesti';

  @override
  String get commonChooseLevel => 'Vali tase';

  @override
  String get commonPairs => 'Paarid';

  @override
  String get commonFound => 'Leitud';

  @override
  String get commonWins => 'Võidud';

  @override
  String commonBestTime(Object time) {
    return 'Parim aeg: $time';
  }

  @override
  String get commonOutOfMoves => 'Käigud otsas';

  @override
  String get commonDirUp => 'üles';

  @override
  String get commonDirDown => 'alla';

  @override
  String get commonDirLeft => 'vasakule';

  @override
  String get commonDirRight => 'paremale';

  @override
  String get g11Objective =>
      'Leia peidetud neljavärviline kood kümne pakkumisega.';

  @override
  String get g11Rule1 =>
      'Puuduta pesa, et see valida, ja siis värvi, et see paigutada.';

  @override
  String get g11Rule2 => 'Saada pakkumine, kui kõik neli pesa on täidetud.';

  @override
  String get g11Rule3 =>
      'Täidetud tihvt tähendab, et üks värv on õige ja õiges kohas.';

  @override
  String get g11Rule4 =>
      'Õõnes tihvt tähendab, et üks värv on õige, aga vales kohas.';

  @override
  String get g11Rule5 =>
      'Tihvtide asukoht ei näita, millise pesa kohta need käivad.';

  @override
  String get g11Tip1 =>
      'Kõigepealt uuri, millised värvid üldse esinevad, ja siis paiguta need.';

  @override
  String get g11Tip2 =>
      'Vihje koostab pakkumise, mis sobib kõige sellega, mida juba tead.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · värve: $colors';
  }

  @override
  String get g11SuggestGuess => 'Soovita pakkumist';

  @override
  String get g11Tries => 'Katsed';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Murtud $count pakkumisega',
      one: 'Murtud $count pakkumisega',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'Pakkumised otsas';

  @override
  String g11CodeWas(Object code) {
    return 'Kood oli $code.';
  }

  @override
  String get g11EmptySlot => 'Tühi pesa';

  @override
  String get g11FilledSlot => 'Täidetud pesa';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return 'täpseid: $exact, vales kohas: $misplaced';
  }

  @override
  String get g11Submit => 'Saada pakkumine';

  @override
  String get g12Objective =>
      'Uputa kogu laud ühe värviga, enne kui käigud otsa saavad.';

  @override
  String get g12Rule1 => 'Sinu ala algab ülemisest vasakust nurgast.';

  @override
  String get g12Rule2 => 'Vali värv, et kogu oma ala üle värvida.';

  @override
  String get g12Rule3 =>
      'Kõik külgnevad sama värvi lahtrid liituvad sinu alaga.';

  @override
  String get g12Rule4 =>
      'Lahtrid ühenduvad ainult üles, alla, vasakule ja paremale — mitte kunagi diagonaalis.';

  @override
  String get g12Tip1 =>
      'Iga värvinupp näitab, mitu lahtrit sa sellega võidaksid.';

  @override
  String get g12Tip2 =>
      'Suurim kohene võit pole alati pikas plaanis parim käik.';

  @override
  String get g12PlayBestMove => 'Tee parim käik';

  @override
  String get g12Claimed => 'Vallutatud';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Uputatud $count käiguga',
      one: 'Uputatud $count käiguga',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return 'Varuks jäi: $count.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return '$percent% vallutatud.';
  }

  @override
  String get g12CurrentColour => 'Praegune värv';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lisab $count lahtrit',
      one: 'Lisab $count lahtri',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective =>
      'Ühenda iga sama värvi punktipaar ja täida kõik ruudud.';

  @override
  String get g13Rule1 =>
      'Toru joonistamiseks lohista ühest punktist selle paarilise juurde.';

  @override
  String get g13Rule2 =>
      'Torud ei tohi ristuda — teise toru peale joonistamine lõikab selle lühemaks.';

  @override
  String get g13Rule3 => 'Lohista mööda toru tagasi, et osa sellest tühistada.';

  @override
  String get g13Rule4 =>
      'Mõistatus on lahendatud alles siis, kui kõik ruudud on kaetud.';

  @override
  String get g13Tip1 =>
      'Alusta nurkades ja servades olevatest punktidest — neil on vähem teid.';

  @override
  String get g13Tip2 =>
      'Kui ruutu pääseb vaid üks värv, peab see värv seda kasutama.';

  @override
  String get g13ClearAll => 'Kustuta kõik torud';

  @override
  String get g13Filled => 'Täidetud';

  @override
  String get g13Won => 'Kõik torud on ühendatud';

  @override
  String g13WonDetail(Object count) {
    return 'Laud on täidetud, värve: $count.';
  }

  @override
  String get g13Hint => 'Lohista punktist selle paarilise juurde.';

  @override
  String get g14Objective => 'Lükka kõik kastid märgitud sihtruutudele.';

  @override
  String get g14Rule1 => 'Kõndimiseks libista või kasuta nooleklahve.';

  @override
  String get g14Rule2 =>
      'Kasti vastu astudes lükkad selle ühe ruudu võrra edasi.';

  @override
  String get g14Rule3 =>
      'Saad ainult lükata, mitte tõmmata, ja korraga vaid üht kasti.';

  @override
  String get g14Rule4 =>
      'Kasti, mille kahel kõrvuti küljel on sein, ei saa enam kunagi liigutada.';

  @override
  String get g14Tip1 => 'Nurka lükatud kast jääb kinni; mäng hoiatab sind.';

  @override
  String get g14Tip2 =>
      'Võta käike julgelt tagasi — ette mõtlemine on parem kui arvamine.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tase läbitud $count käiguga',
      one: 'Tase läbitud $count käiguga',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lükkamist.',
      one: '$count lükkamine.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'Kast on nurka kinni jäänud';

  @override
  String get g14StuckDetail => 'Võta käik tagasi või alusta uuesti.';

  @override
  String get g14Boxes => 'Kastid';

  @override
  String get g14Done => 'Valmis';

  @override
  String get g14Wall => 'sein';

  @override
  String get g14You => 'sina';

  @override
  String get g14YouOnGoal => 'sina, sihtruudul';

  @override
  String get g14Box => 'kast';

  @override
  String get g14BoxOnGoal => 'kast, sihtruudul';

  @override
  String get g14Goal => 'sihtruut';

  @override
  String get g14Floor => 'põrand';

  @override
  String get g14LevelFirstSteps => 'Esimesed sammud';

  @override
  String get g14LevelTwoBoxes => 'Kaks kasti';

  @override
  String get g14LevelCornerStore => 'Nurgapood';

  @override
  String get g14LevelSideBySide => 'Kõrvuti';

  @override
  String get g14LevelCorridor => 'Koridor';

  @override
  String get g14LevelCrossing => 'Ristmik';

  @override
  String get g14LevelThreeInARow => 'Kolm järjest';

  @override
  String get g14LevelAroundTheBlock => 'Ümber kvartali';

  @override
  String get g14LevelPantry => 'Sahver';

  @override
  String get g14LevelZigZag => 'Siksak';

  @override
  String get g14LevelFourCorners => 'Neli nurka';

  @override
  String get g14LevelWarehouse => 'Ladu';

  @override
  String get g15Objective =>
      'Pööra torusid nii, et iga ruut oleks allikaga ühendatud.';

  @override
  String get g15Rule1 =>
      'Puuduta ruutu, et pöörata seda veerandpöörde võrra päripäeva.';

  @override
  String get g15Rule2 => 'Vesi voolab ülemisest vasakust nurgast.';

  @override
  String get g15Rule3 =>
      'Veega torud on esile tõstetud, kuivad jäävad tuhmiks.';

  @override
  String get g15Rule4 =>
      'Mõistatus on lahendatud, kui vesi jõuab igasse ruutu ja ükski toru ei jää lahti.';

  @override
  String get g15Tip1 => 'Liigu allikast väljapoole — veega ruut on paigas.';

  @override
  String get g15Tip2 => 'Nurga- ja servaruutudel on vähem sobivaid asendeid.';

  @override
  String get g15FixTile => 'Paranda üks jupp';

  @override
  String get g15Turns => 'Pöörded';

  @override
  String get g15Fed => 'Veega';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Võrk valmis $count pöördega',
      one: 'Võrk valmis $count pöördega',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'Puuduta juppi, et seda pöörata.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'avatud küljed: $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'allikas, avatud küljed: $sides, $state';
  }

  @override
  String get g15Flowing => 'veega';

  @override
  String get g15Dry => 'kuiv';

  @override
  String get g16Objective =>
      'Korda värvijada. See pikeneb igas voorus ühe võrra.';

  @override
  String get g16Rule1 => 'Vaata, mis järjekorras nupud süttivad.';

  @override
  String get g16Rule2 => 'Puuduta neid samas järjekorras.';

  @override
  String get g16Rule3 => 'Üks vale nupp lõpetab mängu.';

  @override
  String get g16Rule4 => 'Jada muutub iga viie vooruga kiiremaks.';

  @override
  String get g16Tip1 =>
      'Ütle värvid valjusti — heli on lihtsam meeles pidada kui pilti.';

  @override
  String get g16Tip2 =>
      'Jaga pikad jadad paarideks, selle asemel et tervet loendit pähe õppida.';

  @override
  String get g16PressStart => 'Vajuta „Alusta“';

  @override
  String get g16Watch => 'Jälgi jada…';

  @override
  String g16YourTurn(Object count) {
    return 'Sinu kord — jäänud: $count';
  }

  @override
  String g16Reached(Object level) {
    return 'Jõudsid tasemele $level';
  }

  @override
  String g16Lit(Object color) {
    return '$color, põleb';
  }

  @override
  String get g17Objective => 'Leia kõik paarid võimalikult väheste käikudega.';

  @override
  String get g17Rule1 => 'Puuduta kaarti, et see ümber pöörata.';

  @override
  String get g17Rule2 =>
      'Pööra kaks kaarti: kui need sobivad, jäävad need avatuks.';

  @override
  String get g17Rule3 => 'Kui need ei sobi, pöörduvad mõlemad tagasi.';

  @override
  String get g17Rule4 => 'Üks käik on kahe kaardi pööramine.';

  @override
  String get g17Tip1 =>
      'Uuri üht nurka korraga — asukohta on lihtsam meeles pidada kui sümbolit.';

  @override
  String get g17Tip2 =>
      'Kui pöörad uue kaardi, nimeta mõttes, mis see on ja kus see asub.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kõik paarid leitud $count käiguga · $time',
      one: 'Kõik paarid leitud $count käiguga · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'Uus jagamine';

  @override
  String get g17Hint => 'Paari leidmiseks puuduta kaht kaarti.';

  @override
  String get g17Matched => 'leitud';

  @override
  String get g17FaceUp => 'avatud';

  @override
  String get g17FaceDown => 'tagurpidi';

  @override
  String g17Card(Object number, Object state) {
    return 'Kaart $number, $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return 'Kaart $number, $state, sümbol $symbol';
  }

  @override
  String get g18Objective =>
      'Uputa kõik viis vaenlase laeva, enne kui arvuti uputab sinu omad.';

  @override
  String get g18Rule1 => 'Tulistamiseks puuduta ruutu vaenlase väljal.';

  @override
  String get g18Rule2 => 'Punane ruut on tabamus, hele täpp möödalask.';

  @override
  String get g18Rule3 => 'Laevad on 5, 4, 3, 3 ja 2 ruutu pikad.';

  @override
  String get g18Rule4 =>
      'Arvuti vastab igale sinu lasule. Vali menüüst, kui täpselt ta sihib: lihtsal tasemel tulistab juhuslikult, tavalisel otsib tabamuse ümbrusest, raskel sihib sinna, kus su laevad veel olla võivad.';

  @override
  String get g18Tip1 =>
      'Tulista diagonaalse võrgustikuna — ükski laev ei pääse selle eest.';

  @override
  String get g18Tip2 =>
      'Kui tabad, liigu mööda rida ja veergu, et leida ülejäänud osad.';

  @override
  String get g18FirstShot => 'Tee oma esimene lask.';

  @override
  String get g18YouSank => 'Uputasid vaenlase laeva!';

  @override
  String get g18Hit => 'Täistabamus!';

  @override
  String get g18Miss => 'Mööda.';

  @override
  String g18TheySank(Object event) {
    return '$event Vastane uputas ühe sinu laeva.';
  }

  @override
  String get g18Opponent => 'Vastane';

  @override
  String get g18AiEasy => 'Lihtne — tulistab juhuslikult';

  @override
  String get g18AiNormal => 'Tavaline — jälitab pärast tabamust';

  @override
  String get g18AiHard => 'Raske — sihib sinna, kuhu laev mahub';

  @override
  String get g18Shots => 'Lasud';

  @override
  String get g18Enemy => 'Vaenlane';

  @override
  String get g18Yours => 'Sinu';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vaenlase laevastik hävitatud $count lasuga',
      one: 'Vaenlase laevastik hävitatud $count lasuga',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'Sinu laevastik uputati';

  @override
  String get g18NewBattle => 'Uus lahing';

  @override
  String get g18EnemyWaters => 'Vaenlase veed';

  @override
  String get g18TapToFire => 'Puuduta tulistamiseks';

  @override
  String get g18YourFleet => 'Sinu laevastik';

  @override
  String get g18IncomingFire => 'Vaenlase tuli';

  @override
  String get g18HitCell => 'tabamus';

  @override
  String g18HitSunk(Object ship) {
    return 'tabamus, uputatud: $ship';
  }

  @override
  String get g18MissCell => 'möödalask';

  @override
  String get g18Unknown => 'teadmata';

  @override
  String get g18Carrier => 'Lennukikandja';

  @override
  String get g18Battleship => 'Lahingulaev';

  @override
  String get g18Cruiser => 'Ristleja';

  @override
  String get g18Submarine => 'Allveelaev';

  @override
  String get g18Destroyer => 'Hävitaja';

  @override
  String get g19Objective => 'Arva peidetud sõna ära üks täht korraga.';

  @override
  String get g19Rule1 => 'Tähe pakkumiseks puuduta seda.';

  @override
  String get g19Rule2 => 'Õiged tähed ilmuvad kõikjal, kus need sõnas on.';

  @override
  String get g19Rule3 => 'Iga vale täht lisab joonisele uue osa.';

  @override
  String get g19Rule4 => 'Kuue vale pakkumise järel on voor kaotatud.';

  @override
  String get g19Tip1 => 'Alusta täishäälikutest — igas sõnas on vähemalt üks.';

  @override
  String get g19Tip2 =>
      'Teema on päris vihje; kasuta seda valiku kitsendamiseks.';

  @override
  String get g19WordLength => 'Sõna pikkus';

  @override
  String get g19AnyLength => 'Suvaline pikkus';

  @override
  String get g19Easy => 'Lihtne — 8 tähte või rohkem';

  @override
  String get g19Medium => 'Paras — 7 tähte';

  @override
  String get g19Hard => 'Raske — 6 tähte või vähem';

  @override
  String get g19Lives => 'Elud';

  @override
  String g19YouGot(Object word) {
    return 'Arvasid ära: „$word“';
  }

  @override
  String g19WordWas(Object word) {
    return 'Õige sõna oli „$word“';
  }

  @override
  String get g19NextWord => 'Järgmine sõna';

  @override
  String g19WordLabel(Object letters) {
    return 'Sõna: $letters';
  }

  @override
  String get g19Blank => 'tühi';

  @override
  String get g19NotTried => 'proovimata';

  @override
  String get g19Correct => 'õige';

  @override
  String get g19Wrong => 'vale';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return 'Valesid pakkumisi: $count/$max';
  }

  @override
  String get g19TopicAnimals => 'Loomad';

  @override
  String get g19TopicFood => 'Söök ja jook';

  @override
  String get g19TopicPlaces => 'Kohad';

  @override
  String get g19TopicScience => 'Teadus';

  @override
  String get g19TopicSport => 'Sport ja mängud';

  @override
  String get g19TopicArt => 'Muusika ja kunst';

  @override
  String get g19TopicEveryday => 'Igapäevaelu';

  @override
  String get g20Objective => 'Leia täheruudustikust kõik peidetud sõnad.';

  @override
  String get g20Rule1 =>
      'Sõnad võivad kulgeda igas suunas, ka tagurpidi ja diagonaalis — välja arvatud lihtsal tasemel, kus need kulgevad ainult vasakult paremale või ülalt alla.';

  @override
  String get g20Rule2 =>
      'Vali menüüst lihtne (10×10), tavaline (12×12) või raske (14×14) tase.';

  @override
  String get g20Rule3 => 'Sõna märkimiseks lohista esimesest tähest viimaseni.';

  @override
  String get g20Rule4 =>
      'Leitud sõnad tõstetakse esile ja kriipsutatakse loendist maha.';

  @override
  String get g20Rule5 => 'Mõistatus on lahendatud, kui kõik sõnad on leitud.';

  @override
  String get g20Tip1 =>
      'Otsi esmalt haruldasi tähti — need kitsendavad otsingut kiiresti.';

  @override
  String get g20Tip2 =>
      'Kontrolli diagonaale; neid on kõige kergem tähele panemata jätta.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size, sõnu: $count';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size, sõnu: $count, ainult pärisuunas';
  }

  @override
  String g20Won(Object time) {
    return 'Kõik sõnad leitud ajaga $time';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, leitud';
  }

  @override
  String get commonConflict => 'konflikt';

  @override
  String commonDigit(Object digit) {
    return 'Number $digit';
  }

  @override
  String get commonNewBoard => 'Uus laud';

  @override
  String get commonNeeded => 'Vajalik';

  @override
  String get commonFilled => 'Täidetud';

  @override
  String get commonUndecided => 'otsustamata';

  @override
  String get commonCrossed => 'ristiga';

  @override
  String get commonTarget => 'Siht';

  @override
  String get g22Objective =>
      'Nihuta klotse, kuni need on järjekorras 1 kuni 8 ja tühi koht on viimane.';

  @override
  String get g22Rule1 =>
      'Puuduta tühja koha kõrval olevat klotsi, et see sinna nihutada.';

  @override
  String get g22Rule2 =>
      'Reas või veerus kaugemal olevad klotsid nihkuvad koos rühmana.';

  @override
  String get g22Rule3 => 'Iga jagatud seis on kindlasti lahendatav.';

  @override
  String get g22Tip1 =>
      'Lahenda esmalt ülemine rida, siis vasak veerg — ülejäänu on 2×2 mõistatus.';

  @override
  String get g22Tip2 =>
      'Siht näitab väikseimat võimalikku käikude arvu sinu algseisust.';

  @override
  String get g22Perfect =>
      'Täiuslik — lahendatud väikseima võimaliku käikude arvuga';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lahendatud $count käiguga (parim võimalik: $best)',
      one: 'Lahendatud $count käiguga (parim võimalik: $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'Nihutamiseks puuduta tühja koha kõrval olevat klotsi.';

  @override
  String get g22Gap => 'Tühi koht';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'Klots $value, rida $row, veerg $col';
  }

  @override
  String get g22InPlace => 'paigas';

  @override
  String get g22CanMove => 'saab liigutada';

  @override
  String get g23Objective =>
      'Täida kõik valged ruudud numbritega 1–9 nii, et iga lõigu summa võrduks vihjega.';

  @override
  String get g23Rule1 =>
      'Diagonaali kohal olev vihje on sellest paremal oleva lõigu summa.';

  @override
  String get g23Rule2 =>
      'Diagonaali all olev vihje on sellest allpool oleva lõigu summa.';

  @override
  String get g23Rule3 => 'Ühes lõigus ei tohi ükski number korduda.';

  @override
  String get g23Rule4 => 'Puuduta ruutu ja siis numbrit, et see sisestada.';

  @override
  String get g23Tip1 =>
      'Alusta lühikestest äärmusliku summaga lõikudest: 3 kahes ruudus saab olla ainult 1 ja 2.';

  @override
  String get g23Tip2 =>
      'Kahe lõigu ühine ruut on kahekordselt piiratud — alusta sealt.';

  @override
  String get g23Reveal => 'Näita vastust';

  @override
  String get g23Boards => 'Lauad';

  @override
  String get g23Won => 'Kõik summad klapivad';

  @override
  String get g23Block => 'Suletud ruut';

  @override
  String g23Clue(Object parts) {
    return 'Vihje: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'alla $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'paremale $sum';
  }

  @override
  String get g24Objective =>
      'Varjuta ruute nii, et üheski reas ega veerus ei korduks ükski arv.';

  @override
  String get g24Rule1 =>
      'Puuduta üks kord ruudu varjutamiseks, teist korda selle ringitamiseks ja kolmandat korda tühjendamiseks.';

  @override
  String get g24Rule2 => 'Kahel varjutatud ruudul ei tohi olla ühist serva.';

  @override
  String get g24Rule3 =>
      'Kõik varjutamata ruudud peavad moodustama ühe ühendatud ala.';

  @override
  String get g24Rule4 => 'Varjutada tasub ainult korduvat arvu.';

  @override
  String get g24Tip1 =>
      'Kui samas reas on kolm järjestikust sama arvu, jääb keskmine alles.';

  @override
  String get g24Tip2 =>
      'Ringitamine on märge iseendale — kasuta seda ruutude jaoks, mis on tõestatult alles jäävad.';

  @override
  String get g24Repeats => 'Reas või veerus kordub veel mõni arv.';

  @override
  String get g24Touching => 'Kaks varjutatud ruutu puutuvad kokku.';

  @override
  String get g24NotRepeat => 'Varjutatud ruudu arv ei kordunud.';

  @override
  String get g24Split => 'Varjutamata ruudud on jagunenud eraldi aladeks.';

  @override
  String get g24ShadeOne => 'Varjuta üks ruut';

  @override
  String get g24Shaded => 'Varjutatud';

  @override
  String get g24Won => 'Kõik read ja veerud on korras';

  @override
  String get g24Hint => 'Puuduta ruutu, et see varjutada.';

  @override
  String get commonShaded => 'varjutatud';

  @override
  String get g24CircledState => 'ringitatud';

  @override
  String get g25Objective =>
      'Värvi ruudustik nii, et iga arv asuks sama suurel saarel ja ülejäänu oleks üks ühendatud meri.';

  @override
  String get g25Rule1 =>
      'Lahtri puudutamine vahetab seisu: tühi → meri → saar → tühi.';

  @override
  String get g25Rule2 =>
      'Igal saarel on täpselt üks arv, mis võrdub saare suurusega.';

  @override
  String get g25Rule3 => 'Saared ei puutu kunagi külgepidi kokku.';

  @override
  String get g25Rule4 => 'Meri on ühes tükis ja selles pole 2×2 plokki.';

  @override
  String get g25Tip1 =>
      'Kahe arvu vahel olev lahter peab olema meri — see ei saa kuuluda mõlemale.';

  @override
  String get g25Tip2 => 'Alusta ühtedest: iga 1 naaber on meri.';

  @override
  String get g25Pool => '2×2 plokk on üleni meri.';

  @override
  String get g25SeaSplit => 'Meri on jagunenud eraldi osadeks.';

  @override
  String get g25BadIsland => 'Mõni saar on vale suurusega.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Otsustamata on veel $count lahtrit.',
      one: 'Otsustamata on veel $count lahter.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'Värvi üks lahter';

  @override
  String get g25Sea => 'Meri';

  @override
  String get g25Left => 'Jäänud';

  @override
  String get g25Won => 'Kõik saared on õige suurusega';

  @override
  String g25IslandOf(Object size) {
    return 'saar suurusega $size';
  }

  @override
  String get g25SeaState => 'meri';

  @override
  String get g25IslandState => 'saar';

  @override
  String get g26Objective => 'Joonista mööda punkte üks suletud silmus.';

  @override
  String get g26Rule1 =>
      'Kahe punkti vahel puudutades vahetub: tühi → joon → rist → tühi.';

  @override
  String get g26Rule2 =>
      'Arv näitab, mitut selle lahtri neljast küljest silmus kasutab.';

  @override
  String get g26Rule3 => 'Silmus ei hargne ega ristu iseendaga.';

  @override
  String get g26Rule4 =>
      'Kõik jooned peavad moodustama ühe silmuse, mitte mitu.';

  @override
  String get g26Tip1 =>
      '0 tähendab, et ühtegi külge ei kasutata — märgi kohe kõik neli ristiga.';

  @override
  String get g26Tip2 =>
      'Ristid on sama kasulikud kui jooned: serva välistamine kitsendab ülejäänut.';

  @override
  String get g26Start => 'Joone tõmbamiseks puuduta kahe punkti vahel.';

  @override
  String get g26Branch => 'Ühest punktist väljub üle kahe joone.';

  @override
  String get g26WrongClue => 'Mõni arv ei klapi külgede arvuga.';

  @override
  String get g26LooseEnd => 'Joonel on lahtine ots.';

  @override
  String get g26TwoLoops => 'Silmuseid on rohkem kui üks.';

  @override
  String get g26DrawOne => 'Tõmba üks joon';

  @override
  String get g26Lines => 'Jooned';

  @override
  String get g26Won => 'Üks puhas silmus';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'Serv rõhtsalt, rida $row, veerg $col, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'Serv püsti, rida $row, veerg $col, $state';
  }

  @override
  String get commonBlank => 'tühi';

  @override
  String get g26Line => 'joon';

  @override
  String get g27Objective =>
      'Valgusta kõik valged ruudud nii, et ükski lamp ei paistaks teisele.';

  @override
  String get g27Rule1 =>
      'Valge ruudu puudutamine vahetab seisu: tühi → lamp → rist → tühi.';

  @override
  String get g27Rule2 =>
      'Lamp valgustab oma ruutu ning paistab mööda rida ja veergu kuni seinani.';

  @override
  String get g27Rule3 => 'Ükski lamp ei tohi paista teisele lambile.';

  @override
  String get g27Rule4 => 'Arvuga sein peab külgnema täpselt nii mitme lambiga.';

  @override
  String get g27Tip1 =>
      '0 välistab kõik neli kõrvalruutu — märgi need kohe ristiga.';

  @override
  String get g27Tip2 =>
      '4 täidab kõik neli; nurgas olev 3 on peaaegu sama kindel.';

  @override
  String get g27SeeEachOther => 'Kaks lampi paistavad teineteisele.';

  @override
  String get g27WrongClue => 'Arvuga seina juures on vale arv lampe.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Veel $count ruutu on pimedad.',
      one: 'Veel $count ruut on pime.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'Pane üks lamp';

  @override
  String get g27Bulbs => 'Lambid';

  @override
  String get g27DarkPill => 'Pimedad';

  @override
  String get g27Won => 'Kõik ruudud on valged';

  @override
  String get commonWall => 'sein';

  @override
  String g27WallNeeding(Object count) {
    return 'sein, vajab lampe: $count';
  }

  @override
  String get g27Lit => 'valge';

  @override
  String get g27DarkState => 'pime';

  @override
  String get g27Bulb => 'lamp';

  @override
  String get g28Objective =>
      'Püstita iga puu kõrvale üks telk nii, et rea- ja veeruarvud klapiksid.';

  @override
  String get g28Rule1 =>
      'Ruudu puudutamine vahetab seisu: tühi → telk → rohi → tühi.';

  @override
  String get g28Rule2 =>
      'Iga telk kuulub paari ühe puuga, mis on otse üleval, all, vasakul või paremal.';

  @override
  String get g28Rule3 =>
      'Kaks telki ei tohi kokku puutuda, isegi mitte nurgast.';

  @override
  String get g28Rule4 =>
      'Arvud näitavad, mitu telki peab selles reas või veerus olema.';

  @override
  String get g28Tip1 => '0-ga märgitud rea või veeru saab kohe rohuga täita.';

  @override
  String get g28Tip2 =>
      'Kui puul on ainult üks vaba naaber, peab telk olema seal.';

  @override
  String get g28Touching => 'Kaks telki puutuvad kokku.';

  @override
  String get g28NoPairing => 'Telgid ei moodusta puudega paare.';

  @override
  String get g28WrongCount => 'Mõne rea või veeru arv ei klapi.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Püstitada on veel $count telki.',
      one: 'Püstitada on veel $count telk.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'Püstita üks telk';

  @override
  String get g28Tents => 'Telgid';

  @override
  String get g28Trees => 'Puud';

  @override
  String get g28Won => 'Igal puul on oma telk';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Veerg $column vajab $count telki',
      one: 'Veerg $column vajab $count telki',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rida $row vajab $count telki',
      one: 'Rida $row vajab $count telki',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'puu';

  @override
  String get g28Tent => 'telk';

  @override
  String get g28Grass => 'rohi';

  @override
  String get g29Objective =>
      'Täida lahtrid nii, et iga rida ja veerg vastaks oma vihjele.';

  @override
  String get g29Rule1 =>
      'Lahtri puudutamine vahetab seisu: teadmata → täidetud → välja lõigatud → teadmata.';

  @override
  String get g29Rule2 =>
      'Vihje loetleb selle joone täidetud lõikude pikkused õiges järjekorras.';

  @override
  String get g29Rule3 => 'Lõike eraldab vähemalt üks välja lõigatud lahter.';

  @override
  String get g29Rule4 => 'Kujund on leitud, kui iga rida ja veerg on õige.';

  @override
  String get g29Tip1 => 'Kui vihje võrdub joone pikkusega, täida kogu joon.';

  @override
  String get g29Tip2 =>
      'Lahtri väljalõikamine on sama kasulik kui täitmine — see jagab lõigud.';

  @override
  String get g29SettleOne => 'Lahenda üks lahter';

  @override
  String get g29Lines => 'Jooned';

  @override
  String get g29Won => 'Kujund on õige';

  @override
  String get g29NewShape => 'Uus kujund';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sobitada on veel $count joont.',
      one: 'Sobitada on veel $count joon.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'Veerg $column, vihje $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'Rida $row, vihje $runs';
  }

  @override
  String get g29Zero => 'null';

  @override
  String get g29FilledState => 'täidetud';

  @override
  String get g29Carved => 'välja lõigatud';

  @override
  String get g30Objective =>
      'Täida ruudustik nii, et igas reas ja veerus oleks iga number üks kord ning iga puur annaks oma sihtarvu.';

  @override
  String get g30Rule1 => 'Puuduta lahtrit ja siis numbrit, et see sisestada.';

  @override
  String get g30Rule2 =>
      'Puur on paksu joonega piiratud rühm; selle silt näitab sihtarvu ja tehtemärki.';

  @override
  String get g30Rule3 => 'Lahutamine ja jagamine kehtivad mõlemas järjekorras.';

  @override
  String get g30Rule4 => 'Ainult arvuga puuris on lihtsalt see number.';

  @override
  String get g30Tip1 =>
      'Ühelahtrilised puurid on kingitus — täida need kõigepealt.';

  @override
  String get g30Tip2 =>
      'Kahe lahtri puuril, mille korrutis on suur, on tavaliselt vähe variante.';

  @override
  String get g30FillOne => 'Täida üks lahter';

  @override
  String get g30Cages => 'Puurid';

  @override
  String get g30Won => 'Kõik puurid klapivad';

  @override
  String g30Holds(Object target) {
    return 'Selles lahtris on $target.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'Selle puuri sihtarv on $target, lahtreid: $count.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'puur $label';
  }

  @override
  String get commonCpu => 'CPU';

  @override
  String get commonComputerWins => 'Arvuti võidab.';

  @override
  String get commonComputerThinking => 'Arvuti mõtleb…';

  @override
  String get commonDraw => 'Viik.';

  @override
  String get commonYourTurnBlack => 'Sinu käik — mängid mustadega.';

  @override
  String get commonWinningLine => 'võidurida';

  @override
  String get commonSelected => 'valitud';

  @override
  String get commonCanMoveHere => 'siia saab käia';

  @override
  String get commonPuzzle => 'Mõistatus';

  @override
  String get g31Objective =>
      'Leia, millist numbrit iga täht tähistab, et tehe klapiks.';

  @override
  String get g31Rule1 => 'Puuduta tähte ja siis numbrit, et need siduda.';

  @override
  String get g31Rule2 => 'Igale tähele vastab erinev number.';

  @override
  String get g31Rule3 => 'Ükski sõna ei tohi alata nulliga.';

  @override
  String get g31Rule4 => 'Mõistatus on lahendatud, kui liitmine on õige.';

  @override
  String get g31Tip1 => 'Pikema vastuse esimene täht on peaaegu alati 1.';

  @override
  String get g31Tip2 =>
      'Alusta parempoolseimast veerust — sinna ei tule ülekannet.';

  @override
  String get g31ChoosePuzzle => 'Vali mõistatus';

  @override
  String get g31RevealLetter => 'Ava üks täht';

  @override
  String get g31Letters => 'Tähed';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — lahendatud';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'Mõistatus: $puzzle';
  }

  @override
  String get g31AssignAll => 'Summa kontrollimiseks määra iga tähe number.';

  @override
  String g31Correct(Object total) {
    return '$total — õige';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total, aga vastus peaks olema $target';
  }

  @override
  String g31Letter(Object letter) {
    return 'Täht $letter';
  }

  @override
  String get g31Unassigned => 'määramata';

  @override
  String get g31InUse => 'kasutusel';

  @override
  String get g32Objective =>
      'Paiguta arvud nii, et iga rea, veeru ja mõlema diagonaali summa oleks sama.';

  @override
  String get g32Rule1 => 'Puuduta ruutu ja siis arvu, et see paigutada.';

  @override
  String get g32Rule2 => 'Iga arvu kasutatakse täpselt üks kord.';

  @override
  String get g32Rule3 =>
      'Tumedad ruudud on ette antud ja neid ei saa liigutada.';

  @override
  String get g32Rule4 =>
      'Juba laual olev arv liigub, kui selle uuesti paigutad.';

  @override
  String get g32Tip1 => '3×3 ruudu keskmises lahtris on alati keskmine arv 5.';

  @override
  String get g32Tip2 => 'Täis, aga vale joon on näidatud punasega.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · summa $total';
  }

  @override
  String get g32FillOne => 'Täida üks ruut';

  @override
  String get commonPlaced => 'Paigas';

  @override
  String get g32Lines => 'Jooned';

  @override
  String g32Won(Object total) {
    return 'Iga joone summa on $total';
  }

  @override
  String g32MustSum(Object total) {
    return 'Iga joone summa peab olema $total.';
  }

  @override
  String get g32Given => 'ette antud';

  @override
  String get g32LineWrong => 'joon vale';

  @override
  String g32Number(Object number) {
    return 'Arv $number';
  }

  @override
  String get g32PlacedState => 'paigas';

  @override
  String get g33Objective =>
      'Leia, mida skeem antud sisendite korral väljastab.';

  @override
  String get g33Rule1 =>
      'Iga voor annab sisendbitid. Jälgi neid läbi loogikaelementide.';

  @override
  String get g33Rule2 => 'Seejärel ennusta väljundit: puuduta 0 või 1.';

  @override
  String get g33Rule3 =>
      'Pärast vastamist süttivad juhtmed ja näitavad, mis tegelikult juhtus.';

  @override
  String g33Rule4(Object count) {
    return 'Järjestikused õiged vastused moodustavad seeria. Pärast käsitsi tehtud skeeme (kokku $count) tuleb juhuslik skeem: igas voorus uus.';
  }

  @override
  String get g33Tip1 => 'Liigu ülalt alla ja märgi iga juhtme väärtus üles.';

  @override
  String get g33Tip2 =>
      'NAND ja NOR on lihtsalt AND ja OR, mille vastus on pööratud.';

  @override
  String get g33ChooseCircuit => 'Vali skeem';

  @override
  String get g33RandomOption => 'Juhuslik skeem (uus igas voorus)';

  @override
  String get g33RandomCircuit => 'Juhuslik skeem';

  @override
  String g33HalfAdder(Object formula) {
    return 'Poolliitja ülekanne: $formula';
  }

  @override
  String get g33Majority => 'Enamus: vähemalt kaks sisendit on 1';

  @override
  String g33Correct(Object value) {
    return 'Õige — väljund on $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'Väljund on $value, mitte $guess';
  }

  @override
  String get g33NextCircuit => 'Järgmine skeem';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sügavus $depth · $count elementi',
      one: 'Sügavus $depth · $count element',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'Teine skeem';

  @override
  String get g33NewInputs => 'Uued sisendid, sama skeem';

  @override
  String g33Input(Object name, Object value) {
    return 'Sisend $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $gate sisenditega $inputs';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a ja $b';
  }

  @override
  String get g33Question => 'Mida skeem väljastab?';

  @override
  String g33Answer(Object value) {
    return 'Vastus $value';
  }

  @override
  String get g33HintAnd =>
      'Väljund on 1 ainult siis, kui mõlemad sisendid on 1.';

  @override
  String get g33HintOr => 'Väljund on 1, kui vähemalt üks sisend on 1.';

  @override
  String get g33HintNot => 'Väljund on A vastand. B pole ühendatud.';

  @override
  String get g33HintXor => 'Väljund on 1, kui sisendid erinevad.';

  @override
  String get g33HintNand =>
      'Väljund on 0 ainult siis, kui mõlemad sisendid on 1.';

  @override
  String get g33HintAndOr =>
      'Tee kahele esimesele AND ja seejärel tulemusele ning C-le OR.';

  @override
  String get g33HintAndBOrC =>
      'Tee kahele viimasele OR ja seejärel tulemusele ning A-le AND.';

  @override
  String get g33HintNotXor =>
      'Pööra esmalt A ja tee siis tulemusele ning B-le XOR.';

  @override
  String get g33HintXorNotC => 'A ja B peavad erinema ning C peab olema 0.';

  @override
  String get g33HintNor => 'NOR on 1 ainult siis, kui mõlemad sisendid on 0.';

  @override
  String get g33HintHalfAdder => 'A peab olema 1 ja B-st või C-st täpselt üks.';

  @override
  String get g33HintMajority =>
      'Väljund on 1, kui kolmest sisendist vähemalt kaks on 1.';

  @override
  String get g33HintRandom =>
      'Lahenda üks element korraga ja kirjuta iga juhtme väärtus üles.';

  @override
  String get g34Objective =>
      'Võta hunnikutest esemeid. Viimase võtja saatuse määrab valitud reegel.';

  @override
  String get g34Rule1 =>
      'Oma käigul võta ühest hunnikust suvaline arv esemeid.';

  @override
  String get g34Rule2 => 'Vähemalt üks tuleb võtta.';

  @override
  String get g34Rule3 =>
      'Arvuti mängib Nimi veatult — ta ei jäta võitu kunagi kasutamata.';

  @override
  String get g34Rule4 =>
      'Menüüst saab valida „viimane võidab“ või „viimane kaotab“.';

  @override
  String get g34Tip1 =>
      'Seis on sinu jaoks kaotatud, kui kõigi hunnikute XOR on null.';

  @override
  String get g34Tip2 =>
      'Püüa jätta arvutile tasakaalus seis, mitte ära võta ahnelt.';

  @override
  String g34TakeFrom(Object pile) {
    return 'Võta hunnikust $pile.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'Arvuti võttis hunnikust $pile nii palju: $count.';
  }

  @override
  String get g34TapPile => 'Puuduta hunnikut, et sealt võtta.';

  @override
  String get g34ScoringRule => 'Võidureegel';

  @override
  String get g34Left => 'Alles';

  @override
  String get g34WonBanner => 'Võitsid täiusliku mängija';

  @override
  String get g34LostNormal => 'Arvuti võttis viimase eseme';

  @override
  String get g34LostMisere => 'Viimane ese jäi sulle';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hunnik $pile, $count eset',
      one: 'Hunnik $pile, $count ese',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return 'Võta $count';
  }

  @override
  String get g34RuleNormal => 'Viimane võidab';

  @override
  String get g34RuleNormalDesc => 'Võitmiseks võta viimane ese.';

  @override
  String get g34RuleMisere => 'Viimane kaotab';

  @override
  String get g34RuleMisereDesc => 'Kes peab võtma viimase eseme, kaotab.';

  @override
  String get g35Objective => 'Sulge rohkem kaste kui arvuti.';

  @override
  String get g35Rule1 =>
      'Puuduta kahe punkti vahel, et joonistada sõrmele lähim serv.';

  @override
  String get g35Rule2 =>
      'Kasti neljanda külje joonistamine annab kasti sulle — ja käid uuesti.';

  @override
  String get g35Rule3 => 'Mäng lõpeb, kui kõik servad on joonistatud.';

  @override
  String get g35Rule4 => 'Võidab see, kellel on kõige rohkem kaste.';

  @override
  String get g35Tip1 =>
      'Väldi kasti kolmanda külje joonistamist: see annab kasti vastasele.';

  @override
  String get g35Tip2 =>
      'Mängu lõpus lühima ahela avamine annab ära kõige vähem kaste.';

  @override
  String get g35YourTurn => 'Sinu käik — puuduta kahe punkti vahel.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Viik: kummalgi $count kasti',
      one: 'Viik: kummalgi $count kast',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'Serv rõhtsalt, rida $row, veerg $col';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'Serv püsti, rida $row, veerg $col';
  }

  @override
  String get g35Drawn => 'joonistatud';

  @override
  String get g35Open => 'vaba';

  @override
  String get g36Objective => 'Saa oma märgid ritta enne kui arvuti.';

  @override
  String get g36Rule1 => 'Sina oled X ja käid alati esimesena.';

  @override
  String get g36Rule2 => 'Puuduta tühja ruutu, et panna sinna oma märk.';

  @override
  String get g36Rule3 =>
      'Klassikalises on vaja kolm ritta; Gomokus neli 5×5 laual.';

  @override
  String get g36Rule4 => 'Rida võib kulgeda rõhtsalt, püsti või diagonaalis.';

  @override
  String get g36Tip1 =>
      '3×3 laual mängib arvuti veatult — parim, mida saavutada saad, on viik.';

  @override
  String get g36Tip2 => '3×3 laual on keskkoha hõivamine tugevaim avakäik.';

  @override
  String get g36YourTurn => 'Sinu käik — oled X.';

  @override
  String get g36Variant => 'Variant';

  @override
  String get g36WinDrawLoss => 'V/V/K';

  @override
  String get g36DrawBanner => 'Rida ei saanud keegi kokku';

  @override
  String get g36Won => 'Jõudsid esimesena';

  @override
  String get g36Lost => 'Arvuti jõudis esimesena';

  @override
  String get g36Gomoku => 'Gomoku 5×5';

  @override
  String get g37Objective => 'Saa viis oma kivi ritta enne kui arvuti.';

  @override
  String get g37Rule1 => 'Sina mängid mustadega (●) ja käid alati esimesena.';

  @override
  String get g37Rule2 => 'Kivi panemiseks puuduta joonte ristumiskohta.';

  @override
  String get g37Rule3 =>
      'Viiene rida võib kulgeda rõhtsalt, püsti või diagonaalis.';

  @override
  String get g37Rule4 => 'Kive ei lööda ega eemaldata kunagi.';

  @override
  String get g37Tip1 =>
      'Lahtine kolmik — kolm kivi, mille mõlemas otsas on ruumi — muutub tähelepanuta jätmisel peatamatuks nelikuks.';

  @override
  String get g37Tip2 =>
      'Jälgi iga rea mõlemat otsa; mõlemalt poolt blokeeritud rida ei saa kunagi viieseks.';

  @override
  String get g37Tip3 =>
      'Tagasivõtmine tühistab korraga sinu käigu ja arvuti vastuse.';

  @override
  String get g37Full => 'Laud on täis — viik.';

  @override
  String get g37WinLoss => 'V/K';

  @override
  String get g37DrawBanner => 'Kumbki ei saanud viit ritta';

  @override
  String get g37Won => 'Viis ritta';

  @override
  String get g37Lost => 'Arvuti sai viis enne';

  @override
  String get g37BlackStone => 'must kivi';

  @override
  String get g37WhiteStone => 'valge kivi';

  @override
  String get g38Objective =>
      'Lõpeta nii, et sul on laual rohkem kettaid kui arvutil.';

  @override
  String get g38Rule1 => 'Sina mängid mustadega (●) ja käid alati esimesena.';

  @override
  String get g38Rule2 =>
      'Käiguga peab jääma arvuti ketaste rida sinu pandud ketta ja mõne teise sinu ketta vahele.';

  @override
  String get g38Rule3 =>
      'Kõik vahele jäänud kettad pöörduvad sinu värvi, kõigis suundades korraga.';

  @override
  String get g38Rule4 =>
      'Kui lubatud käiku pole, jääb sinu kord vahele ja vastane käib uuesti.';

  @override
  String get g38Rule5 => 'Mäng lõpeb, kui kumbki ei saa käia.';

  @override
  String get g38Tip1 =>
      'Nurkasid ei saa kunagi tagasi pöörata — need on laua tugevaimad ruudud.';

  @override
  String get g38Tip2 =>
      'Väldi tühja nurga kõrval olevaid ruute; tavaliselt annab see nurga vastasele.';

  @override
  String get g38Tip3 =>
      'Suur varajane edumaa on lõks. Vähem kettaid mängu keskel tähendab sageli rohkem valikuid hiljem.';

  @override
  String g38DrawEach(Object count) {
    return 'Viik — kummalgi $count.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'Sina võidad $you–$cpu.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'Arvuti võidab $cpu–$you.';
  }

  @override
  String get g38Passed => 'Arvutil polnud käiku — jälle sinu kord.';

  @override
  String get g38DrawBanner => 'Laud jagunes võrdselt';

  @override
  String get g38Won => 'Sul oli rohkem kettaid';

  @override
  String get g38Lost => 'Arvutil oli lõpuks rohkem kettaid';

  @override
  String get g38BlackDisc => 'must ketas';

  @override
  String get g38WhiteDisc => 'valge ketas';

  @override
  String get g38Playable => 'käidav';

  @override
  String get g39Objective => 'Leia käik, mis sunnib mati. Valge alustab alati.';

  @override
  String get g39Rule1 =>
      'Puuduta oma malendit ja siis ruutu, kuhu see peab minema.';

  @override
  String get g39Rule2 =>
      'Ruudud, kuhu see saab seaduslikult käia, on märgitud.';

  @override
  String get g39Rule3 =>
      'Ühekäiguline matt nõuab üht käiku, kahekäiguline veel teist pärast musta vastust.';

  @override
  String get g39Rule4 =>
      'Arvestatakse iga käiku, mis päriselt mati annab, mitte ainult üht salvestatud vastust.';

  @override
  String get g39Tip1 =>
      'Otsi esmalt tule andmisi ja küsi, millisele neist kuningas ei saa vastata.';

  @override
  String get g39Tip2 =>
      'Põgenemisruutudeta kuningas saab sageli mati malendilt, mille tee tema enda malendid blokeerivad.';

  @override
  String get g39Tip3 =>
      '„Näita lahendust“ mängib lahenduse läbi, kui soovid seda lihtsalt näha.';

  @override
  String get g39Solved => 'Matt — hästi mängitud.';

  @override
  String get g39FinishIt => 'Nüüd lõpeta see.';

  @override
  String g39Replied(Object move) {
    return 'Must vastas $move. Nüüd lõpeta see.';
  }

  @override
  String get g39Wrong => 'Mitte see — proovi uuesti.';

  @override
  String get g39Puzzles => 'Ülesanded';

  @override
  String g39AllOption(Object count) {
    return 'Kõik ülesanded ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'Matt ühe käiguga ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'Matt kahe käiguga — raskem ($count)';
  }

  @override
  String get g39Reveal => 'Näita lahendust';

  @override
  String get g39MateIn1 => 'Matt 1 käiguga';

  @override
  String get g39MateIn2 => 'Matt 2 käiguga';

  @override
  String get commonPuzzlePrevious => 'Eelmine mõistatus';

  @override
  String get commonPuzzleNext => 'Järgmine mõistatus';

  @override
  String g39Title1(Object piece) {
    return 'Matt 1 käiguga — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return 'Matt 2 käiguga — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'Võtmemalend: $piece väljal $square. Üks tema käikudest lõpetab mängu kohe.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'Võtmemalend: $piece väljal $square. Alusta sellega — iga musta vastus viib matini.';
  }

  @override
  String get g39King => 'Kuningas';

  @override
  String get g39Queen => 'Lipp';

  @override
  String get g39Rook => 'Vanker';

  @override
  String get g39Bishop => 'Oda';

  @override
  String get g39Knight => 'Ratsu';

  @override
  String get g39Pawn => 'Ettur';

  @override
  String get g39WhiteKing => 'valge kuningas';

  @override
  String get g39WhiteQueen => 'valge lipp';

  @override
  String get g39WhiteRook => 'valge vanker';

  @override
  String get g39WhiteBishop => 'valge oda';

  @override
  String get g39WhiteKnight => 'valge ratsu';

  @override
  String get g39WhitePawn => 'valge ettur';

  @override
  String get g39BlackKing => 'must kuningas';

  @override
  String get g39BlackQueen => 'must lipp';

  @override
  String get g39BlackRook => 'must vanker';

  @override
  String get g39BlackBishop => 'must oda';

  @override
  String get g39BlackKnight => 'must ratsu';

  @override
  String get g39BlackPawn => 'must ettur';

  @override
  String get g40Objective => 'Löö kõik arvuti nupud või jäta ta käiguta.';

  @override
  String get g40Rule1 =>
      'Sina mängid punastega ja käid esimesena, laual ülespoole.';

  @override
  String get g40Rule2 =>
      'Nupud liiguvad ühe ruudu võrra diagonaalis tumedale ruudule.';

  @override
  String get g40Rule3 =>
      'Vastase nupu löömiseks hüppa üle selle kõrvalasuva nupu.';

  @override
  String get g40Rule4 =>
      'Löömine on kohustuslik — kui hüpe on võimalik, pead selle tegema.';

  @override
  String get g40Rule5 =>
      'Kui hüpet saab jätkata, tuleb seda samal käigul teha.';

  @override
  String get g40Rule6 =>
      'Viimasele reale jõudnud nupp saab tammiks ja tamm liigub mõlemas suunas.';

  @override
  String get g40Tip1 =>
      'Kuna löömine on kohustuslik, saad nuppu pakkudes meelitada arvuti sinna, kuhu ta minna ei tahtnud.';

  @override
  String get g40Tip2 => 'Tagumise rea hoidmine takistab arvutil tammi saada.';

  @override
  String get g40Tip3 =>
      'Kui 80 käigu jooksul pole ühtegi löömist ega lihtnupu käiku, on mäng viik.';

  @override
  String get g40DrawStatus => 'Viik — tükk aega pole edasiminekut olnud.';

  @override
  String get g40KeepJumping => 'Hüppa edasi — see on kohustuslik.';

  @override
  String get g40MustCapture => 'Pead lööma.';

  @override
  String get g40YourTurn => 'Sinu käik — mängid punastega.';

  @override
  String get g40DrawBanner => 'Kumbki ei saanud edasi';

  @override
  String get g40Won => 'Puhastasid laua';

  @override
  String get g40Lost => 'Arvuti puhastas laua';

  @override
  String get g40RedPiece => 'punane nupp';

  @override
  String get g40RedKing => 'punane tamm';

  @override
  String get g40BlackPiece => 'must nupp';

  @override
  String get g40BlackKing => 'must tamm';

  @override
  String get g40Movable => 'käidav';

  @override
  String commonColumn(Object column) {
    return 'Veerg $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'Veerg $column, kaart $position';
  }

  @override
  String get commonFaceDown => 'tagurpidi';

  @override
  String commonFoundation(Object suit) {
    return '$suit alus';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$suit $rank';
  }

  @override
  String get commonRankAce => 'Äss';

  @override
  String get commonRankJack => 'Soldat';

  @override
  String get commonRankQueen => 'Emand';

  @override
  String get commonRankKing => 'Kuningas';

  @override
  String get commonSuitSpades => 'poti';

  @override
  String get commonSuitHearts => 'ärtu';

  @override
  String get commonSuitDiamonds => 'ruutu';

  @override
  String get commonSuitClubs => 'risti';

  @override
  String get commonHome => 'Kodus';

  @override
  String get commonNewDeal => 'Uus jagamine';

  @override
  String get commonAllFoundations => 'Kõik neli alust on täis.';

  @override
  String get commonTapDestination => 'Puuduta kohta, kuhu kaart peab minema.';

  @override
  String get commonHint => 'Vihje';

  @override
  String get commonOpponent => 'Vastane';

  @override
  String commonPlayingLevel(Object level) {
    return 'Raskusaste: $level';
  }

  @override
  String get commonNotRecordedHint => 'Ei lähe kirja — kasutasid vihjet';

  @override
  String get commonLeft => 'Alles';

  @override
  String get commonGiven => 'ette antud';

  @override
  String get commonPlayable => 'käidav';

  @override
  String get g41Objective => 'Puhasta kõik 144 klotsi, võttes sobivaid paare.';

  @override
  String get g41Rule1 =>
      'Klots on vaba, kui sellel pole midagi peal ja selle vasak või parem külg on vaba.';

  @override
  String get g41Rule2 => 'Sama liiki kahe vaba klotsi võtmiseks puuduta neid.';

  @override
  String get g41Rule3 =>
      'Iga lill sobib iga teise lillega ja iga aastaaeg iga aastaajaga.';

  @override
  String get g41Rule4 =>
      'Kui käigud otsa saavad, jagab segamine laual olevad klotsid uuesti.';

  @override
  String get g41Tip1 =>
      'Iga seisu saab puhastada, aga mitte iga lubatud käik ei vii võiduni.';

  @override
  String get g41Tip2 =>
      'Võta klotse kõigepealt ülevalt ja otstest — need vabastavad kõige rohkem.';

  @override
  String get g41Tip3 =>
      'Kui jääd kinni, võta käike tagasi; vihje näitab paari, millega saab veel lõpuni jõuda.';

  @override
  String get g41Cleared => 'Laud on puhas.';

  @override
  String get g41NoMovesUndo => 'Käike pole — võta tagasi või sega.';

  @override
  String get g41NoMovesShuffle => 'Käike pole enam — jätkamiseks sega.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alles on $count klotsi.',
      one: 'Alles on $count klots.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'Sega';

  @override
  String get g41Shuffles => 'Segamised';

  @override
  String get g41NoShuffle => 'Puhastatud segamata';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Puhastatud $count segamisega',
      one: 'Puhastatud $count segamisega',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'Klots $slot';
  }

  @override
  String get g41Free => 'vaba';

  @override
  String get g41Blocked => 'blokeeritud';

  @override
  String get g41Hinted => 'soovitatud';

  @override
  String g41Circles(Object number) {
    return 'Ringid $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'Bambus $number';
  }

  @override
  String g41Characters(Object number) {
    return 'Hieroglüüfid $number';
  }

  @override
  String get g41WindEast => 'Idatuul';

  @override
  String get g41WindSouth => 'Lõunatuul';

  @override
  String get g41WindWest => 'Läänetuul';

  @override
  String get g41WindNorth => 'Põhjatuul';

  @override
  String get g41DragonRed => 'Punane draakon';

  @override
  String get g41DragonGreen => 'Roheline draakon';

  @override
  String get g41DragonWhite => 'Valge draakon';

  @override
  String g41Flower(Object number) {
    return 'Lill $number';
  }

  @override
  String g41Season(Object number) {
    return 'Aastaaeg $number';
  }

  @override
  String get g42Objective => 'Ehita kõik neli alust ässast kuningani.';

  @override
  String get g42Rule1 =>
      'Puuduta kaarti, et see üles võtta, ja siis kohta, kuhu see peab minema. „Tagasi“ võtab käigu tagasi, kuid loeb ka ise käiguks.';

  @override
  String get g42Rule2 =>
      'Mänguväljal laotakse kaarte kahanevalt, värve vaheldumisi.';

  @override
  String get g42Rule3 => 'Tühja veergu võib alustada ainult kuningas.';

  @override
  String get g42Rule4 =>
      'Kaartide rida liigub koos ainult siis, kui see on juba järjestuses.';

  @override
  String get g42Rule5 =>
      'Puuduta pakki, et pöörata üks kaart — või kolm korraga, millest saab mängida vaid ülemist, kui valid menüüst „Võta kolm“. Kui pakk saab otsa, pööratakse see ringi.';

  @override
  String get g42Tip1 =>
      'Pööra tagurpidi kaardid varakult ümber — maetud veerg on surnud koorem.';

  @override
  String get g42Tip2 =>
      'Liiga vara alusele saadetud kaart võib jätta hätta teise kaardi, mis seda vajas. Saad selle alati tagasi tuua.';

  @override
  String get g42Tip3 => 'Kui kõik kaardid on avatud, teeb „Lõpeta“ ülejäänu.';

  @override
  String get g42EveryCardUp => 'Kõik kaardid on avatud — lõpeta.';

  @override
  String g42HomeCount(Object count) {
    return 'Alustel $count kaarti 52-st.';
  }

  @override
  String get g42Draw => 'Võta';

  @override
  String get g42DrawOne => 'Võta üks kaart';

  @override
  String get g42DrawThree => 'Võta kolm — raskem';

  @override
  String get g42Finish => 'Lõpeta';

  @override
  String get g42StockRecycle => 'Pakk tühi, puuduta ringi pööramiseks';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pakk, $count kaarti',
      one: 'Pakk, $count kaart',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'Mahapandud';

  @override
  String get g43Objective => 'Ehita kõik neli alust ässast kuningani.';

  @override
  String get g43Rule1 =>
      'Kõik kaardid on algusest peale avatud — midagi pole peidus.';

  @override
  String get g43Rule2 =>
      '„Tagasi“ võtab käigu tagasi, kuid loeb ka ise käiguks.';

  @override
  String get g43Rule3 =>
      'Mänguväljal laotakse kaarte kahanevalt, värve vaheldumisi.';

  @override
  String get g43Rule4 => 'Tühja veergu võib alustada iga kaart.';

  @override
  String get g43Rule5 => 'Vabasse pessa mahub üks kaart.';

  @override
  String get g43Rule6 =>
      'Rida liigub ainult siis, kui vabad pesad suudaksid seda üks kaart korraga kanda.';

  @override
  String get g43Tip1 =>
      'Liigutamise piir on (vabad pesad + 1) × 2 iga tühja veeru kohta, seega just vabad pesad võimaldavad üldse midagi liigutada.';

  @override
  String get g43Tip2 =>
      'Veeru tühjendamine on väärtuslikum, kui paistab — see kahekordistab liigutatava hulga.';

  @override
  String get g43Tip3 =>
      'Peaaegu iga seisu saab võita, nii et ummik tähendab tavaliselt valet käiku, mitte halba õnne.';

  @override
  String get g43NoMoves => 'Käike pole enam — jaga uuesti.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Käes on $count kaarti — puuduta sihtkohta.',
      one: 'Käes on $count kaart — puuduta sihtkohta.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Korraga saab liigutada $count kaarti.',
      one: 'Korraga saab liigutada $count kaardi.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'Vaba pesa $number';
  }

  @override
  String get g44Objective =>
      'Ehita kaheksa rida kuningast ässani. Iga valmis rida lahkub laualt.';

  @override
  String get g44Rule1 =>
      'Tõsta kaart täpselt ühe võrra kõrgema kaardi peale — 7 läheb 8 peale.';

  @override
  String get g44Rule2 =>
      'Kahanev rida liigub ühe tervikuna, kui selle peal midagi pole.';

  @override
  String get g44Rule3 => 'Tühja veergu võib alustada iga kaart.';

  @override
  String get g44Rule4 =>
      'Jagamine lisab igale veerule ühe kaardi, kuid ainult siis, kui ükski veerg pole tühi.';

  @override
  String get g44Rule5 => 'Vabaks saanud tagurpidi kaart pöördub ümber.';

  @override
  String get g44Tip1 =>
      'Tühjenda veerg, kui saad — see on ainus koht, kuhu kuningas läheb.';

  @override
  String get g44Tip2 =>
      'Enne jagamist veendu, et iga veerg suudab saabuvat kaarti vastu võtta; kasutut jagamist on raske parandada.';

  @override
  String get g44Tip3 =>
      'Tagasi saab võtta piiramatult kuni viimase jagamiseni, nii et proovimine ei maksa midagi.';

  @override
  String get g44AllRuns => 'Kõik kaheksa rida on valmis.';

  @override
  String get g44HoldingOne => 'Kaart käes — puuduta, kuhu see läheb.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Käes on $count kaarti — puuduta, kuhu need lähevad.',
      one: 'Käes on $count kaart — puuduta, kuhu see läheb.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'Käike pole enam ja tagasi pole midagi võtta.';

  @override
  String get g44FillEmpty => 'Täida tühi veerg enne jagamist.';

  @override
  String get g44NoMoves => 'Käike pole — võta tagasi või jaga uuesti.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jagamist jäänud',
      one: '$count jagamine jäänud',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kaarti tagurpidi.',
      one: '$count kaart tagurpidi.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'Read';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return 'Valmis ridu: $done/$total';
  }

  @override
  String g44Deal(Object count) {
    return 'Jaga ($count)';
  }

  @override
  String get g44CanDrop => 'siia saab panna';

  @override
  String get g45Objective =>
      'Lõpeta nii, et sinu varasalves on rohkem kive kui vastasel.';

  @override
  String get g45Rule1 =>
      'Puuduta üht oma kuuest august, et selle kivid üles võtta.';

  @override
  String get g45Rule2 =>
      'Kivid pillatakse ükshaaval aukudesse vastupäeva, ka sinu salve, kuid mitte kunagi vastase omasse.';

  @override
  String get g45Rule3 => 'Kui viimane kivi langeb sinu salve, käid uuesti.';

  @override
  String get g45Rule4 =>
      'Kui see langeb sinu poolel tühja auku, saad selle kivi ja kõik vastasaugus olevad kivid.';

  @override
  String get g45Rule5 =>
      'Kui ühel poolel kivid otsa saavad, jääb teisele kõik allesjäänu.';

  @override
  String get g45Tip1 =>
      'Lisakäigud aheldavad — otsi auk, mille kivide arv viib täpselt salve, ja otsi siis veel.';

  @override
  String get g45Tip2 => 'Tühi auk sinu poolel on lõks, mis ootab saagiks.';

  @override
  String get g45Tip3 =>
      'Jälgi, mis jääb pärast käiku vastase tühjade aukude vastu.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'Sina võidad $you–$opponent.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'Vastane võidab $opponent–$you.';
  }

  @override
  String g45Draw(Object count) {
    return 'Viik, kummalgi $count.';
  }

  @override
  String get g45Thinking => 'Vastane mõtleb…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Said $count kivi.',
      one: 'Said $count kivi.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'Lisakäik — käi uuesti.';

  @override
  String get g45OpponentFreeTurn => 'Vastane teenis lisakäigu.';

  @override
  String get g45YourTurn => 'Sinu käik — puuduta üht oma auku.';

  @override
  String g45OpponentPit(Object number) {
    return 'Vastase auk $number';
  }

  @override
  String g45YourPit(Object number) {
    return 'Sinu auk $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, $count kivi',
      one: '$place, $count kivi',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'Sinu salv';

  @override
  String get g45OpponentStore => 'Vastase salv';

  @override
  String get g46Objective => 'Tõsta kogu virn teisele pulgale.';

  @override
  String get g46Rule1 =>
      'Puuduta pulka, et tõsta selle ülemine ketas, ja siis kohta, kuhu see peab minema.';

  @override
  String get g46Rule2 => 'Korraga liigub ainult üks ketas.';

  @override
  String get g46Rule3 => 'Ketas ei tohi kunagi olla väiksema peal.';

  @override
  String get g46Rule4 =>
      'Lõpetamine ükskõik kummal ülejäänud kahest pulgast loeb.';

  @override
  String get g46Tip1 =>
      'N ketast vajab parimal juhul 2^N − 1 käiku: kolme puhul 7, kuue puhul 63.';

  @override
  String get g46Tip2 =>
      'N ketta tõstmiseks tuleb esmalt N−1 eest ära liigutada — see ongi kogu mõistatus ühes lauses.';

  @override
  String get g46Tip3 =>
      '„Tagasi“ on tasuta — see võtab käigu ka sinu loendurist maha.';

  @override
  String g46SolvedPerfect(Object count) {
    return 'Lahendatud $count käiguga — vähim võimalik.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return 'Lahendatud $moves käiguga, mida on $wasted võrra vajalikust rohkem.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'Proovi ketast $disc: $from → $to.';
  }

  @override
  String get g46TapPeg => 'Puuduta pulka, et ketas panna.';

  @override
  String g46MovesLeft(Object count) {
    return 'Siit on parimal juhul jäänud käike: $count.';
  }

  @override
  String get g46BestPossible => 'Parim võimalik';

  @override
  String g46PerfectBanner(Object count) {
    return 'Täiuslik — käike: $count';
  }

  @override
  String g46FewestFor(Object count) {
    return 'Vähim võimalik, kettaid: $count';
  }

  @override
  String g46FewestIs(Object count) {
    return 'Vähim võimalik käikude arv on $count';
  }

  @override
  String get g46Discs => 'Kettad';

  @override
  String g46Peg(Object name) {
    return 'Pulk $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'kettad $list';
  }

  @override
  String get g46HintTarget => 'vihje sihtkoht';

  @override
  String get g47Objective =>
      'Kõnni ülemisest vasakust nurgast alumises paremas nurgas oleva täheni.';

  @override
  String get g47Rule1 =>
      'Ühe lahtri võrra liikumiseks libista labürindil või kasuta nooleklahve.';

  @override
  String get g47Rule2 =>
      'Seinad takistavad liikumist — läbi pääseb ainult avast.';

  @override
  String get g47Rule3 =>
      'Igas labürindis on kahe lahtri vahel täpselt üks tee.';

  @override
  String get g47Rule4 =>
      'Sammud loevad ka tagasi liikudes, nii et vale pööre maksab topelt.';

  @override
  String get g47Tip1 =>
      'Vihje näitab järgmist sammu lühimal teel sinu praegusest asukohast, mitte algusest.';

  @override
  String get g47Tip2 => 'Vihjet kasutanud katset rekordina kirja ei panda.';

  @override
  String get g47Tip3 =>
      'Ühte seina mööda liikudes pääseb täiuslikust labürindist alati välja, kuigi harva lühimat teed pidi.';

  @override
  String g47SolvedPerfect(Object count) {
    return 'Lahendatud $count sammuga — vähim võimalik.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return 'Lahendatud $steps sammuga — võimalik oli $optimal.';
  }

  @override
  String get g47RouteShown => 'Tee on näidatud.';

  @override
  String get g47KeepGoing => 'Jätka.';

  @override
  String g47TryMoving(Object direction) {
    return 'Proovi liikuda $direction.';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'Siit on parimal juhul jäänud samme: $count.';
  }

  @override
  String get g47BackToStart => 'Tagasi algusesse';

  @override
  String get g47Steps => 'Sammud';

  @override
  String get g47Shortest => 'Lühim';

  @override
  String g47PerfectBanner(Object count) {
    return 'Täiuslik tee — samme: $count';
  }

  @override
  String g47SolvedBanner(Object count) {
    return 'Lahendatud $count sammuga';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'Lühima tee pikkus oli $count sammu';
  }

  @override
  String get g47NewMaze => 'Uus labürint';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'Labürint, suurus $size×$size. Oled: rida $row, veerg $col. Samme sihini: $steps.';
  }

  @override
  String get g47Solve => 'Lahenda';

  @override
  String g47Move(Object direction) {
    return 'Liigu $direction';
  }

  @override
  String get g47Blocked => 'blokeeritud';

  @override
  String get g48Objective =>
      'Vaata, kuidas kaks otsingualgoritmi leiavad samas ruudustikus lühima tee ja kui erinevalt nad töötavad.';

  @override
  String get g48Rule1 =>
      'Seinte joonistamiseks lohista ruudustikul; seina eemaldamiseks puuduta seda.';

  @override
  String get g48Rule2 => 'Roheline nurk on algus ja punane nurk on siht.';

  @override
  String get g48Rule3 => 'Laiuti otsing levib ühtlaselt igas suunas.';

  @override
  String get g48Rule4 =>
      'A* juhindub sihini jäänud kaugusest, seega suundub ta sihi poole.';

  @override
  String get g48Rule5 =>
      'Mõlemad leiavad alati lühima tee — erinevus on selles, kui palju tööd selleks kulub.';

  @override
  String get g48Tip1 =>
      'Erinevuse nägemiseks käivita mõlemad samas ruudustikus: A* vaatab tavaliselt veidi üle poole nii palju lahtreid.';

  @override
  String get g48Tip2 =>
      'Sulge koridor seinaga ja A* kaotab eelise — oletus aitab vaid siis, kui otsesuund on enam-vähem õige.';

  @override
  String get g48Tip3 =>
      'Juhuslikes ruudustikes jääb tee alati avatuks, seega otsing ei ebaõnnestu, kui sa just ise teed ei sulge.';

  @override
  String get g48Searching => 'Otsin…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'Joonista seinad ja käivita $algorithm.';
  }

  @override
  String get g48NoRouteRemove => 'Teed pole — eemalda sein või loo uus.';

  @override
  String get g48NoRoute => 'Sihini teed pole.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm vaatas $count lahtrit vähem kui $other.';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm vaatas $count lahtrit rohkem kui $other.';
  }

  @override
  String get g48Same => 'Mõlemad vaatasid sama arvu lahtreid.';

  @override
  String g48Found(Object steps, Object cells) {
    return 'Leitud tee pikkus: $steps sammu. Vaadatud lahtreid: $cells.';
  }

  @override
  String get g48LookedAt => 'Vaadatud';

  @override
  String get g48Route => 'Tee';

  @override
  String get g48BestAStar => 'Parim A*';

  @override
  String g48Run(Object algorithm) {
    return 'Käivita $algorithm';
  }

  @override
  String get g48Random => 'Juhuslik';

  @override
  String get g48Clear => 'Tühjenda';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm vaatas lahtreid: $cells, tee pikkus: $steps sammu';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: lahtreid $cells · samme $steps';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'Ruudustik, seinu: $walls. Läbi otsitud lahtreid: $cells.';
  }

  @override
  String get g48NoRouteShown => 'Teed pole näidatud.';

  @override
  String g48RouteOf(Object steps) {
    return 'Tee pikkus: $steps sammu.';
  }

  @override
  String get g48BfsDesc => 'Uurib ühtlaselt kõiki suundi.';

  @override
  String get g48AStarDesc => 'Suundub sihile Manhattani kauguse järgi.';

  @override
  String get g49Objective =>
      'Ühenda kõik saared sildadega nii, et igaühel oleks täpselt tema arv sildu ja kõik saared oleksid ühes rühmas.';

  @override
  String get g49Rule1 => 'Silla ehitamiseks puuduta üht saart ja siis teist.';

  @override
  String get g49Rule2 =>
      'Kaksiksilla saamiseks puuduta sama paari uuesti ja veel kord, et see kustutada.';

  @override
  String get g49Rule3 =>
      'Sillad kulgevad otse rõhtsalt või püsti — mitte kunagi diagonaalis.';

  @override
  String get g49Rule4 => 'Sillad ei tohi omavahel ristuda ega üle saare minna.';

  @override
  String get g49Rule5 =>
      'Saar on valmis, kui sildade arv vastab selle numbrile.';

  @override
  String get g49Tip1 =>
      'Saarel numbriga 8 peab igas neljas suunas olema kaks silda, seega võib need alati esimesena tõmmata.';

  @override
  String get g49Tip2 =>
      'Kaht 1-ga saart ei saa omavahel ühendada — paar jääks muust eraldi.';

  @override
  String get g49Tip3 =>
      'Kõigi arvude täitmisest ei piisa: saared peavad kõik moodustama ühe rühma.';

  @override
  String get g49Building => 'Koostan mõistatust…';

  @override
  String get g49Connected => 'Kõik saared on ühendatud.';

  @override
  String g49NeedsMore(Object count) {
    return 'Puuduta teist saart — sellel on veel puudu: $count.';
  }

  @override
  String get g49IslandDone =>
      'See saar on valmis. Muude ühenduste jaoks puuduta teist.';

  @override
  String get g49NotConnected =>
      'Arvud on täidetud, kuid saared pole kõik ühendatud.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Veel $count saart vajab sildu.',
      one: 'Veel $count saar vajab sildu.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'Eemalda sillad';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'Saar: rida $row, veerg $col, vaja $needed, olemas $built';
  }

  @override
  String get g49Done => 'valmis';

  @override
  String get g50Objective =>
      'Täida iga tühi lahter 0 või 1-ga ühtegi reeglit rikkumata.';

  @override
  String get g50Rule1 =>
      'Lahtri puudutamine vahetab seisu: tühi, 0, 1, jälle tühi.';

  @override
  String get g50Rule2 =>
      'Kolm sama numbrit ei tohi olla järjest, ei rõhtsalt ega püsti.';

  @override
  String get g50Rule3 => 'Igas reas ja veerus on 0-sid sama palju kui 1-sid.';

  @override
  String get g50Rule4 =>
      'Kaks rida ei tohi olla ühesugused ja kaks veergu samuti mitte.';

  @override
  String get g50Rule5 =>
      'Ette antud numbrid on varjutatud ja neid ei saa muuta.';

  @override
  String get g50Tip1 =>
      'Paar nagu 0 0 sunnib mõlemale poole 1 — seda käiku otsi esimesena.';

  @override
  String get g50Tip2 =>
      'Kahe sama numbri vahel olev tühik, 1 _ 1, peab saama teise numbri.';

  @override
  String get g50Tip3 =>
      'Kui real on juba kõik 1-d olemas, on kõik ülejäänud lahtrid 0.';

  @override
  String get g50AllRules => 'Kõik reeglid on täidetud.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lahtrit rikuvad reeglit.',
      one: '$count lahter rikub reeglit.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'Ruudustik on täis, aga miski on valesti.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Täita on veel $count lahtrit.',
      one: 'Täita on veel $count lahter.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'Peida vead';

  @override
  String get commonShowMistakes => 'Näita vigu';

  @override
  String get commonClearEntries => 'Kustuta minu sisestused';

  @override
  String get commonRevealCell => 'Ava üks lahter';

  @override
  String get commonBreaksRule => 'rikub reeglit';

  @override
  String get g51Objective =>
      'Selgita välja, millises majas on iga kategooria iga väärtus — ja vasta siis küsimusele.';

  @override
  String get g51Rule1 =>
      'Majad seisavad reas, nummerdatud vasakult alates 1-st.';

  @override
  String get g51Rule2 =>
      '„Klassika“ on kuulus viie majaga mõistatus. Lihtne, paras ja raske annavad iga kord uue 3, 4 või 5 majaga mõistatuse.';

  @override
  String get g51Rule3 =>
      'Iga väärtus esineb täpselt ühes majas, seega ühes ruudustiku reas väärtus ei kordu.';

  @override
  String get g51Rule4 =>
      'Puuduta lahtrit, et vahetada selle kategooria väärtusi.';

  @override
  String get g51Rule5 => 'Vihjetest piisab, et määrata üks ja ainus paigutus.';

  @override
  String get g51Tip1 =>
      '„Norralane elab esimeses majas“ ja „keskmises majas juuakse piima“ määravad kumbki ühe lahtri kohe — alusta sealt.';

  @override
  String get g51Tip2 =>
      '„Kõrval“ tähendab kummal pool tahes; „otse vasakul“ mitte.';

  @override
  String get g51Tip3 =>
      'Vihjete loend on alati ühe puudutuse kaugusel ja tõstab esile need, millega su ruudustik praegu vastuolus on.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vihjega on vastuolu.',
      one: '$count vihjega on vastuolu.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => 'Samas reas on mõni väärtus kaks korda.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lahendada on veel $count lahtrit.',
      one: 'Lahendada on veel $count lahter.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'Mõistatus';

  @override
  String get g51ClassicOption => 'Klassika (5 maja)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level ($houses maja, iga kord uus)';
  }

  @override
  String get g51ClearGrid => 'Tühjenda ruudustik';

  @override
  String get g51StopChecking => 'Lõpeta kontroll';

  @override
  String get g51CheckWork => 'Kontrolli lahendust';

  @override
  String get g51StartOver => 'Alusta uuesti';

  @override
  String get g51NewRiddle => 'Uus mõistatus';

  @override
  String get g51ClassicLine => 'Klassika · 5 maja';

  @override
  String g51SizeLine(Object level, Object houses) {
    return '$level mõistatus · maju: $houses';
  }

  @override
  String get g51Grid => 'Ruudustik';

  @override
  String get g51Clues => 'Vihjed';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'Vihje $number. $clue';
  }

  @override
  String get g51Contradicts => 'Sinu ruudustik on sellega vastuolus.';

  @override
  String g51House(Object number) {
    return 'Maja $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, maja $house';
  }

  @override
  String get g51UsedTwice => 'kaks korda';

  @override
  String get g51Wrong => 'vale';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return '$who elab majas number $house.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$a on $b.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return '$a elab majas, mis on otse vasakul majast, kus elab $b.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return '$a elab selle maja kõrval, kus elab $b.';
  }

  @override
  String g51Question(Object who) {
    return 'Kes on $who?';
  }

  @override
  String get g51ClassicQuestion => 'Kellel on kala?';

  @override
  String get g51Classic1 => 'Britt elab punases majas.';

  @override
  String get g51Classic2 => 'Rootslane peab koeri.';

  @override
  String get g51Classic3 => 'Taanlane joob teed.';

  @override
  String get g51Classic4 => 'Roheline maja on otse valgest majast vasakul.';

  @override
  String get g51Classic5 => 'Rohelise maja omanik joob kohvi.';

  @override
  String get g51Classic6 => 'Marlboro suitsetaja peab linde.';

  @override
  String get g51Classic7 => 'Kollase maja omanik suitsetab Dunhilli.';

  @override
  String get g51Classic8 => 'Keskmise maja elanik joob piima.';

  @override
  String get g51Classic9 => 'Norralane elab esimeses majas.';

  @override
  String get g51Classic10 => 'Blendi suitsetaja elab kassiomaniku kõrval.';

  @override
  String get g51Classic11 => 'Hobusepidaja elab Dunhilli suitsetaja kõrval.';

  @override
  String get g51Classic12 => 'BlueMasteri suitsetaja joob õlut.';

  @override
  String get g51Classic13 => 'Sakslane suitsetab Prince’i.';

  @override
  String get g51Classic14 => 'Norralane elab sinise maja kõrval.';

  @override
  String get g51Classic15 => 'Blendi suitsetaja naaber joob vett.';

  @override
  String get g51CatNationality => 'Rahvus';

  @override
  String get g51CatColour => 'Värv';

  @override
  String get g51CatPet => 'Loom';

  @override
  String get g51CatDrink => 'Jook';

  @override
  String get g51CatHobby => 'Hobi';

  @override
  String get g51CatSmoke => 'Sigaret';

  @override
  String get g51VBrit => 'Britt';

  @override
  String get g51VSwede => 'Rootslane';

  @override
  String get g51VDane => 'Taanlane';

  @override
  String get g51VNorwegian => 'Norralane';

  @override
  String get g51VGerman => 'Sakslane';

  @override
  String get g51VItalian => 'Itaallane';

  @override
  String get g51VRed => 'Punane';

  @override
  String get g51VGreen => 'Roheline';

  @override
  String get g51VWhite => 'Valge';

  @override
  String get g51VYellow => 'Kollane';

  @override
  String get g51VBlue => 'Sinine';

  @override
  String get g51VOrange => 'Oranž';

  @override
  String get g51VDog => 'Koer';

  @override
  String get g51VCat => 'Kass';

  @override
  String get g51VBird => 'Lind';

  @override
  String get g51VHorse => 'Hobune';

  @override
  String get g51VFish => 'Kala';

  @override
  String get g51VRabbit => 'Jänes';

  @override
  String get g51VTea => 'Tee';

  @override
  String get g51VCoffee => 'Kohv';

  @override
  String get g51VMilk => 'Piim';

  @override
  String get g51VJuice => 'Mahl';

  @override
  String get g51VWater => 'Vesi';

  @override
  String get g51VCocoa => 'Kakao';

  @override
  String get g51VBeer => 'Õlu';

  @override
  String get g51VChess => 'Male';

  @override
  String get g51VPainting => 'Maal';

  @override
  String get g51VGardening => 'Aiandus';

  @override
  String get g51VCycling => 'Rattasõit';

  @override
  String get g51VMusic => 'Muusika';

  @override
  String get g51VReading => 'Lugemine';

  @override
  String get g51PBrit => 'britt';

  @override
  String get g51PSwede => 'rootslane';

  @override
  String get g51PDane => 'taanlane';

  @override
  String get g51PNorwegian => 'norralane';

  @override
  String get g51PGerman => 'sakslane';

  @override
  String get g51PItalian => 'itaallane';

  @override
  String get g51PRed => 'punase maja elanik';

  @override
  String get g51PGreen => 'rohelise maja elanik';

  @override
  String get g51PWhite => 'valge maja elanik';

  @override
  String get g51PYellow => 'kollase maja elanik';

  @override
  String get g51PBlue => 'sinise maja elanik';

  @override
  String get g51POrange => 'oranži maja elanik';

  @override
  String get g51PDog => 'koeraomanik';

  @override
  String get g51PCat => 'kassiomanik';

  @override
  String get g51PBird => 'linnuomanik';

  @override
  String get g51PHorse => 'hobuseomanik';

  @override
  String get g51PFish => 'kalaomanik';

  @override
  String get g51PRabbit => 'jäneseomanik';

  @override
  String get g51PTea => 'teejooja';

  @override
  String get g51PCoffee => 'kohvijooja';

  @override
  String get g51PMilk => 'piimajooja';

  @override
  String get g51PJuice => 'mahlajooja';

  @override
  String get g51PWater => 'veejooja';

  @override
  String get g51PCocoa => 'kakaojooja';

  @override
  String get g51PChess => 'maletaja';

  @override
  String get g51PPainting => 'maalija';

  @override
  String get g51PGardening => 'aednik';

  @override
  String get g51PCycling => 'rattur';

  @override
  String get g51PMusic => 'muusik';

  @override
  String get g51PReading => 'lugeja';

  @override
  String get commonClearCell => 'Tühjenda lahter';

  @override
  String get commonPickCellFirst => 'vali enne lahter';

  @override
  String get commonRepeated => 'kordub';

  @override
  String commonNumberButton(Object number) {
    return 'Number $number';
  }

  @override
  String commonNumberCell(Object number) {
    return 'number $number';
  }

  @override
  String get g52Objective =>
      'Paiguta kaks tähte igasse ritta, igasse veergu ja igasse piiratud piirkonda.';

  @override
  String get g52Rule1 =>
      'Puuduta lahtrit üks kord tähe jaoks, uuesti välistamise märkimiseks ja veel kord tühjendamiseks.';

  @override
  String get g52Rule2 =>
      'Kaks tähte ei tohi puutuda — isegi mitte diagonaalis.';

  @override
  String get g52Rule3 =>
      'Igasse ritta, veergu ja piirkonda läheb täpselt kaks tähte, mitte rohkem.';

  @override
  String get g52Rule4 =>
      'Punktid on vaid sinu enda märkmed; need ei mõjuta reegleid.';

  @override
  String get g52Tip1 =>
      'Kahte ritta surutud piirkond peab kasutama mõlemat, seega on nende ridade kõik muud lahtrid välistatud.';

  @override
  String get g52Tip2 =>
      'Kui real on kaks tähte, välista ülejäänu — see lahendab tavaliselt naaberpiirkonna.';

  @override
  String get g52Tip3 =>
      'Täht välistab kõik kaheksa ümbritsevat lahtrit — see on laua tugevaim üksik järeldus.';

  @override
  String get g52AllStars => 'Igas reas, veerus ja piirkonnas on kaks tähte.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tähte rikuvad reeglit.',
      one: '$count täht rikub reeglit.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong => 'Kõik tähed on paigas, aga miski on valesti.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Paigutada on veel $count tähte.',
      one: 'Paigutada on veel $count täht.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'Kustuta minu märgid';

  @override
  String get g52Stars => 'Tähed';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, $count tähte',
      one: '$size×$size, $count täht',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'Ava üks täht';

  @override
  String g52Region(Object region) {
    return 'piirkond $region';
  }

  @override
  String get g52Star => 'täht';

  @override
  String get g52RuledOut => 'välistatud';

  @override
  String get g53Objective =>
      'Täida kõik termomeetrid nii, et iga rea ja veeru kõrval olev arv vastaks elavhõbedaga täidetud lahtrite arvule.';

  @override
  String get g53Rule1 =>
      'Elavhõbe tõuseb ümarast kolvist ega jäta kunagi vahet.';

  @override
  String get g53Rule2 =>
      'Puuduta lahtrit, et täita kuni selleni; puuduta uuesti, et tühjendada sellest allapoole.';

  @override
  String get g53Rule3 =>
      'Termomeetri võib jätta tühjaks, täita lõpuni või ükskõik kui kõrgele.';

  @override
  String get g53Rule4 => 'Iga lahter laual kuulub täpselt ühele termomeetrile.';

  @override
  String get g53Tip1 =>
      'Rida, mille arv võrdub selle laiusega, peab olema üleni täis, mis määrab kõigi seda ristavate termomeetrite alumise osa.';

  @override
  String get g53Tip2 =>
      'Vihje null tühjendab selle joone kõik kolvid — ja kui kolbi ei saa täita, ei saa ka midagi selle kohal.';

  @override
  String get g53Tip3 =>
      'Alusta kolbidest: elavhõbe peab jõudma lahtrini, enne kui miski selle taga saab täituda.';

  @override
  String get g53AllMatch => 'Kõik read ja veerud klapivad.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count joonel on liiga palju elavhõbedat.',
      one: '$count joonel on liiga palju elavhõbedat.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count joont ei klapi veel.',
      one: '$count joon ei klapi veel.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'Tühjenda termomeetrid';

  @override
  String get g53LinesLeft => 'Lahtisi jooni';

  @override
  String get g53FillOne => 'Täida üks termomeeter';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'Veerg $column: vaja $needed, olemas $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'Rida $row: vaja $needed, olemas $has';
  }

  @override
  String g53Thermometer(Object number) {
    return 'termomeeter $number';
  }

  @override
  String get g53Bulb => 'kolb';

  @override
  String get g53Tip => 'ots';

  @override
  String get g53Middle => 'keskosa';

  @override
  String get g53Filled => 'täidetud';

  @override
  String get g54Rule2 =>
      'Kolm sama numbrit ei tohi olla järjest, ei rõhtsalt ega püsti.';

  @override
  String get g54Rule5 =>
      'Varjutatud numbrid on ette antud ja neid ei saa muuta.';

  @override
  String get g54Tip1 =>
      'Paar nagu 1 1 sunnib mõlemale poole 0 — otsi neid esimesena.';

  @override
  String get g54Tip2 =>
      'Sama numbri vahel olev tühik, 0 _ 0, peab saama teise numbri.';

  @override
  String get g54Tip3 =>
      'Kõik saavad päevas sama mõistatuse, nii et lahendatu jääb homseni lahendatuks.';

  @override
  String get g54DailyDone => 'Tänane mõistatus on lahendatud. Homme tuleb uus.';

  @override
  String get g54Today => 'Täna';

  @override
  String get g54Daily => 'Päevane';

  @override
  String get g54Practice => 'Harjutus';

  @override
  String g54DailyNumber(Object day) {
    return 'Päevamõistatus nr $day';
  }

  @override
  String get g55Objective =>
      'Täida ruudustik majade kõrgustega nii, et iga servaarv vastaks sellelt küljelt näha olevate majade arvule.';

  @override
  String get g55Rule1 =>
      'Igas reas ja veerus on kõik kõrgused 1-st ruudustiku suuruseni üks kord.';

  @override
  String get g55Rule2 =>
      'Maja on näha, kui selle ees ei seisa midagi kõrgemat.';

  @override
  String get g55Rule3 =>
      'Puuduta lahtrit ja siis kõrgust. Kustutamiseks puuduta sama kõrgust uuesti.';

  @override
  String get g55Rule4 =>
      'Ruudustikust väljas olevad arvud näitavad, mitu maja on sealt sisse vaadates näha.';

  @override
  String get g55Tip1 =>
      'Vihje 1 tähendab, et kõrgeim maja on kohe selle serva ääres.';

  @override
  String get g55Tip2 =>
      'Vihje, mis võrdub ruudustiku suurusega, tähendab ühtlaselt tõusvat rida: 1, 2, 3 ja nii edasi.';

  @override
  String get g55Tip3 =>
      'Vihje 2 välistab 4×4 ruudustikus kõrgeima maja kahest sellele servale lähimast lahtrist.';

  @override
  String get g55AllClues => 'Kõik vihjed klapivad.';

  @override
  String get g55HeightRepeated => 'Reas või veerus kordub mõni kõrgus.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count joont ei vasta vihjetele.',
      one: '$count joon ei vasta vihjele.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'Vali selle lahtri kõrgus.';

  @override
  String g55HeightButton(Object height) {
    return 'Kõrgus $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'kõrgus $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'Ülemine vihje $number: näha peab olema $clue, praegu $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'Alumine vihje $number: näha peab olema $clue, praegu $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'Vasak vihje $number: näha peab olema $clue, praegu $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'Parem vihje $number: näha peab olema $clue, praegu $visible';
  }

  @override
  String get g55NoMatch => 'ei klapi';

  @override
  String get g56Objective =>
      'Täida ruudustik nii, et igas reas ja veerus oleks iga väärtus üks kord ja kõik lahtrite vahelised võrratusmärgid kehtiksid.';

  @override
  String get g56Rule1 =>
      'N×N ruudustiku reas ja veerus on iga väärtus 1-st N-ni üks kord.';

  @override
  String get g56Rule2 =>
      'Lahtrite vahel olevad märgid osutavad väiksema väärtuse poole.';

  @override
  String get g56Rule3 =>
      'Puuduta lahtrit ja siis väärtust. Kustutamiseks puuduta sama väärtust uuesti.';

  @override
  String get g56Rule4 =>
      'Ainult mõned lahtrid on ette antud — märgid kannavad suurema osa mõistatusest.';

  @override
  String get g56Tip1 =>
      'Samas suunas näitavate märkide ahel määrab kogu rea: 5×5 puhul saab a < b < c < d < e olla ainult 1 2 3 4 5.';

  @override
  String get g56Tip2 =>
      'Märgi suurema poole lahter ei saa kunagi olla 1 ja väiksema poole lahter ei saa olla N.';

  @override
  String get g56Tip3 =>
      'Iga märk on vajalik — kui mõnda saab eirata, oled kuskil eksinud.';

  @override
  String get g56AllSigns => 'Kõik märgid kehtivad.';

  @override
  String get g56ValueRepeated => 'Reas või veerus kordub mõni väärtus.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count märgiga on vastuolu.',
      one: '$count märgiga on vastuolu.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'Vali selle lahtri väärtus.';

  @override
  String g56ValueButton(Object value) {
    return 'Väärtus $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'väärtus $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'Märk rea $row1 veeru $col1 ja rea $row2 veeru $col2 vahel: esimene on väiksem';
  }

  @override
  String get g56Contradicted => 'vastuolus';

  @override
  String get g57Objective =>
      'Täida ruudustik arvudega alates 1-st nii, et iga arv puutuks järgmist.';

  @override
  String get g57Rule1 =>
      'Puutumine hõlmab ka diagonaale, nii et arvul on kuni kaheksa naabrit.';

  @override
  String get g57Rule2 =>
      'Iga lahtrit kasutatakse täpselt üks kord ja iga arv esineb üks kord.';

  @override
  String get g57Rule3 =>
      'Puuduta lahtrit ja siis arvu. Kustutamiseks puuduta sama arvu uuesti.';

  @override
  String get g57Rule4 => 'Esimene ja viimane arv on alati ette antud.';

  @override
  String get g57Tip1 =>
      'Liigu ette antud arvust väljapoole — järgmine arv saab olla ainult selle naabrite seas.';

  @override
  String get g57Tip2 =>
      'Kui kaks ette antud arvu on teineteisest mõne võrra eemal, loe nende vahelised lahtrid üle: vahe tuleb täpselt täita.';

  @override
  String get g57Tip3 =>
      'Nurgalahtril on ainult kolm naabrit, nii et ahel peab tavaliselt sealt läbi minema.';

  @override
  String get g57ChainDone => 'Ahel jookseb lõpuni.';

  @override
  String get g57NumberTwice => 'Mõni arv on kasutusel mitu korda.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arvu ei puutu järgmist.',
      one: '$count arv ei puutu järgmist.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'Vali selle lahtri arv.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jäänud on $count lahtrit — järgmine on $next.',
      one: 'Jäänud on $count lahter — järgmine on $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'juba paigas';

  @override
  String get g57NextNeeded => 'järgmisena vaja';

  @override
  String get g57NotTouchingNext => 'ei puutu järgmist';

  @override
  String get g58Objective =>
      'Täida ruudustik arvudega alates 1-st nii, et iga arv asuks järgmise kõrval.';

  @override
  String get g58Rule1 =>
      'Kõrval tähendab ainult rõhtsalt või püsti — diagonaalid ei loe.';

  @override
  String get g58Tip1 =>
      'Ainult nelja suunaga on nurgalahtril kaks naabrit — ahel peab seal pöörama.';

  @override
  String get g58Tip2 =>
      'Kahe võrra erineva ette antud arvu vahel on täpselt üks lahter, mis peab puutuma mõlemat.';

  @override
  String get g58Tip3 =>
      'See on Hidato ilma diagonaalideta, mis teeb iga sammu palju sunnitumaks.';

  @override
  String get g59Objective =>
      'Täida ruudustik nii, et igas reas ja veerus oleks iga number üks kord ning iga puur annaks oma sihtarvu.';

  @override
  String get g59Rule1 => 'Puuduta lahtrit ja siis numbrit, et see sisestada.';

  @override
  String get g59Rule2 =>
      'Puur on paksu joonega piiratud rühm; sildil on enne tehtemärk, näiteks +12 või ×24.';

  @override
  String get g59Rule3 => 'Lahutamine ja jagamine kehtivad mõlemas järjekorras.';

  @override
  String get g59Rule4 => 'Ainult arvuga puuris on lihtsalt see number.';

  @override
  String get g59Tip1 =>
      'Kahe lahtri puuril, mille korrutis on suur, sobib tavaliselt ainult üks paar.';

  @override
  String get g59Tip2 =>
      'Alusta kohast, kus puur ja peaaegu täis rida ristuvad — puur kitsendab numbrit ja rida välistab ülejäänud.';

  @override
  String get g59Tip3 =>
      'Calcudoku on sama mõistatus mis Arvupuurid, ainult tehtemärk on eespool.';

  @override
  String get g60Objective =>
      'Täida iga ala arvudega 1 kuni ala suurus nii, et kaks puutuvat lahtrit ei sisaldaks sama arvu.';

  @override
  String get g60Rule1 =>
      'Kolme lahtri alas on 1, 2 ja 3 — igaüks täpselt üks kord.';

  @override
  String get g60Rule2 =>
      'Puutumine hõlmab ka diagonaale, nii et arvul on kuni kaheksa naabrit, kus see ei tohi korduda.';

  @override
  String get g60Rule4 =>
      'Ette antud arvud on paksus kirjas ja neid ei saa muuta.';

  @override
  String get g60Tip1 =>
      'Alusta väikseimatest aladest. Kahe lahtri alal on vaid kaks paigutust.';

  @override
  String get g60Tip2 =>
      'Arv 1 välistab 1 kõigis kaheksas ümbritsevas lahtris, mis lahendab sageli kohe naaberala.';

  @override
  String get g60Tip3 =>
      'Kui suur ala ümbritseb väikest, laheneb väike tavaliselt enne.';

  @override
  String get g60AllRegions => 'Kõik alad on õigesti täidetud.';

  @override
  String get g60RepeatedInRegion => 'Mõni arv kordub ala sees.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paari puutuvaid lahtreid sisaldab sama arvu.',
      one: '$count paar puutuvaid lahtreid sisaldab sama arvu.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'Selles alas on arvud 1 kuni $highest — vali üks.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jäänud on $count lahtrit.',
      one: 'Jäänud on $count lahter.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'selle ala jaoks liiga suur';

  @override
  String g60Region(Object region, Object size) {
    return 'ala $region, lahtreid: $size';
  }

  @override
  String get g61Objective =>
      'Jaga kogu ruudustik aladeks, üks iga punkti ümber, nii et iga ala näeks pärast poolpööret ümber oma punkti välja samasugune.';

  @override
  String get g61Rule1 =>
      'Iga lahter kuulub täpselt ühte alasse ja igas alas on täpselt üks punkt.';

  @override
  String get g61Rule2 =>
      'Ala peab jääma samaks, kui seda pöörata 180° ümber oma punkti.';

  @override
  String get g61Rule3 =>
      'Ala peab olema ühendatud — vaid nurgast puutuvad lahtrid pole ühendatud.';

  @override
  String get g61Rule4 =>
      'Puuduta lahtrit, et anda see lähimale sobivale galaktikale. Puuduta uuesti, et liikuda teiste vahel, ja hoia pikalt, et see tühjendada.';

  @override
  String get g61Tip1 =>
      'Iga puudutus võtab lahtri ja selle peegelpildi korraga, nii et paigutad alati sümmeetrilise paari.';

  @override
  String get g61Tip2 =>
      'Alusta nurkadest ja servadest. Serva lähedal olev lahter saab kuuluda vaid sama serva lähedal olevale punktile, seega on sageli vaid üks valik.';

  @override
  String get g61Tip3 =>
      'Lahtri keskel olev punkt võib omada ainult seda lahtrit; serval või nurgal olev punkt omab alati vähemalt kaht või nelja.';

  @override
  String get g61AllWhole => 'Kõik galaktikad on terved ja sümmeetrilised.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count galaktikat pole ühendatud.',
      one: '$count galaktika pole ühendatud.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lahtril pole oma galaktikas peegelpilti.',
      one: '$count lahtril pole oma galaktikas peegelpilti.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => 'Kõik lahtrid on määratud — kontrolli kujundeid.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Määrata on veel $count lahtrit. Täidad galaktikat $galaxy.',
      one: 'Määrata on veel $count lahter. Täidad galaktikat $galaxy.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'Kustuta minu määrangud';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count galaktikat',
      one: '$size×$size · $count galaktika',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return 'Galaktika $number';
  }

  @override
  String g61GalaxyCell(Object number) {
    return 'galaktika $number';
  }

  @override
  String get g61Unclaimed => 'määramata';

  @override
  String get g61Dot => 'punkt';

  @override
  String g61OutOfReach(Object number) {
    return 'galaktika $number ei ulatu siia';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count valikut',
      one: '$count valik',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'Värvi iga lahter heledaks või tumedaks nii, et kumbki värv moodustaks ühe ühendatud ala ja ükski 2×2 ruut poleks üleni üht värvi.';

  @override
  String get g62Rule1 =>
      'Ühendatud tähendab külg külje kõrval — nurgast puutumine ei loe.';

  @override
  String get g62Rule2 =>
      'Iga lahter saab ühe või teise värvi; ükski ei jää tühjaks.';

  @override
  String get g62Rule3 =>
      'Lahtri puudutamine vahetab seisu: tühi, hele, tume, tühi.';

  @override
  String get g62Rule4 => 'Ette antud lahtrid on märgitud ja neid ei saa muuta.';

  @override
  String get g62Tip1 =>
      'Otsi lahtrit, kus üks värv tekitaks 2×2 ploki. Siis on teine värv sunnitud.';

  @override
  String get g62Tip2 =>
      'Värvi ei tohi eraldada. Kui lahtri värvimine lõikaks ala kaheks, peab see olema teist värvi.';

  @override
  String get g62Tip3 =>
      'Nurkadest on hea alustada: nurk ja selle kaks naabrit määravad sageli üksteist.';

  @override
  String get g62AllWhole => 'Mõlemad alad on terved, 2×2 plokke pole.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 2×2 ruutu on üleni üht värvi.',
      one: '$count 2×2 ruut on üleni üht värvi.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'Hele ala on mitmes tükis.';

  @override
  String get g62DarkSplit => 'Tume ala on mitmes tükis.';

  @override
  String get g62BothSplit => 'Mõlemad alad on mitmes tükis.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Värvida on veel $count lahtrit.',
      one: 'Värvida on veel $count lahter.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'Kustuta minu värvid';

  @override
  String get g62Light => 'hele';

  @override
  String get g62Dark => 'tume';

  @override
  String get g62InBlock => 'ühevärvilises 2×2 ruudus';

  @override
  String get g63Objective =>
      'Täielik doominokomplekt on laotud pildiga üles, kuid nendevahelised jooned puuduvad. Paarista naaberlahtrid, et leida kõik kivid.';

  @override
  String get g63Rule1 => 'Iga doominokivi katab kaks ühise servaga lahtrit.';

  @override
  String get g63Rule2 =>
      'Komplekti iga kivi esineb täpselt üks kord, nii et kaks paari ei tohi olla ühesugused.';

  @override
  String get g63Rule3 => 'Iga lahter kuulub täpselt ühele kivile.';

  @override
  String get g63Rule4 =>
      'Puuduta üht lahtrit ja siis naabrit, et need paarida; paari lõhkumiseks puuduta paaritud lahtrit kaks korda.';

  @override
  String get g63Tip1 =>
      'Alusta arvupaarist, mis esineb kogu ruudustikus ainult üks kord — sellel kivil on vaid üks võimalik koht.';

  @override
  String get g63Tip2 =>
      'All olev loend näitab, millised kivid on veel puudu. Vähestes kohtades esinev arv väärib tähelepanu.';

  @override
  String get g63Tip3 =>
      'Nurgalahtril on ainult kaks naabrit, seega laheneb see sageli varakult.';

  @override
  String get g63AllFound => 'Kõik doominokivid on leitud.';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'Mitu korda on kasutatud: $dominoes.';
  }

  @override
  String get g63TapNeighbour => 'Nüüd puuduta naaberlahtrit.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Leida on veel $count kivi.',
      one: 'Leida on veel $count kivi.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'Kustuta minu paarid';

  @override
  String g63Set(Object range) {
    return 'Komplekt $range';
  }

  @override
  String get g63RevealDomino => 'Ava üks kivi';

  @override
  String g63Domino(Object low, Object high) {
    return 'Doominokivi $low $high';
  }

  @override
  String get g63ToFind => 'veel leida';

  @override
  String get g63Found => 'leitud';

  @override
  String get g63Paired => 'paaris';

  @override
  String get g63Unpaired => 'paarita';

  @override
  String get g63Duplicate => 'topeltkivi';

  @override
  String get g64Objective =>
      'Joonista üks suletud silmus läbi ringide. Silmus kulgeb naaberlahtrite vahel, ei ristu iseendaga ega pea läbima iga lahtrit.';

  @override
  String get g64Rule1 =>
      'Valge ring: silmus läheb otse läbi ja peab pöörama vähemalt ühes kahest kõrvalolevast lahtrist.';

  @override
  String get g64Rule2 =>
      'Must ring: silmus pöörab ringi juures ja peab mõlemal pool kõrvallahtrist otse läbi minema.';

  @override
  String get g64Rule3 =>
      'Lõigu joonistamiseks või kustutamiseks puuduta kahe naaberlahtri vahel.';

  @override
  String get g64Rule4 => 'Kõik ringid peavad asuma silmusel.';

  @override
  String get g64Tip1 =>
      'Ruudustiku serval oleval mustal ringil on vaid üks pööramisviis, seega alusta sealt.';

  @override
  String get g64Tip2 =>
      'Kaks kõrvuti valget ringi peavad mõlemad otse minema, nii et silmus läheb neist otse läbi ja pöörab kohe nende järel.';

  @override
  String get g64Tip3 =>
      'Must ring vajab kummalgi pool kaks lahtrit sirget teed, seega ei saa see olla oma liikumissuunas serva kõrval.';

  @override
  String get g64AllDone => 'Üks silmus ja kõik ringid on täidetud.';

  @override
  String get g64TapBetween => 'Lõigu joonistamiseks puuduta kahe lahtri vahel.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lahtris on üle kahe lõigu.',
      one: '$count lahtris on üle kahe lõigu.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lahtist otsa — silmus peab sulguma.',
      one: '$count lahtine ots — silmus peab sulguma.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ringi tingimus on täitmata.',
      one: '$count ringi tingimus on täitmata.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Joonistatud on $count lõiku.',
      one: 'Joonistatud on $count lõik.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'Kustuta minu silmus';

  @override
  String get g64Circles => 'Ringid';

  @override
  String get g64RevealSegment => 'Ava üks lõik';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'Lõik rea $row1 veeru $col1 ja rea $row2 veeru $col2 vahel';
  }

  @override
  String get g64Drawn => 'joonistatud';

  @override
  String get g65Objective =>
      'Varjuta osa lahtreid nii, et iga arvuga nurka puudutaks täpselt nii mitu varjutatud lahtrit ja kõik varjutamata lahtrid jääksid ühendatuks.';

  @override
  String get g65Rule1 =>
      'Arv asub nurgal, mitte lahtris, ja loeb selle nurga ümber olevaid lahtreid — ruudustiku sees neli, serval kaks, ruudustiku nurgas üks.';

  @override
  String get g65Rule2 =>
      'Varjutamata lahtrid moodustavad oja, mis peab olema ühes tükis: lahtrid on ühendatud külgepidi, mitte kunagi ainult nurgast.';

  @override
  String get g65Rule3 =>
      'Lahtri puudutamine vahetab seisu: tühi, varjutatud, puhas, tühi.';

  @override
  String get g65Rule4 =>
      'Lahtri puhtaks märkimine on märge iseendale ja oja hinnatakse nende järgi.';

  @override
  String get g65Tip1 =>
      '0 lahendab kõik ümbritsevad lahtrid korraga ja 4 samuti.';

  @override
  String get g65Tip2 =>
      'Ruudustiku nurk puutub ühte lahtrisse, seega on selle arv otse selle lahtri vastus.';

  @override
  String get g65Tip3 =>
      'Jälgi varjutatud diagonaali: ainult nurgast kohtuvad kaks lahtrit ei ühenda oja, nii et diagonaal lõikab selle kaheks.';

  @override
  String get g65AllDone => 'Kõik nurgad klapivad ja oja on terve.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nurga tingimust ei saa enam täita.',
      one: '$count nurga tingimust ei saa enam täita.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'Oja on mitmes tükis.';

  @override
  String get g65AllDecided => 'Kõik lahtrid on otsustatud — kontrolli nurki.';

  @override
  String get g65ClearShading => 'Kustuta minu varjutused';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'Nurk $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => 'ei saa täita';

  @override
  String get g65Clear => 'puhas';

  @override
  String get g65BesideBroken => 'täitmatu nurga kõrval';

  @override
  String get commonTurn => 'Pööra';

  @override
  String get commonFlip => 'Peegelda';

  @override
  String get commonPickPieceFirst => 'Vali enne tükk.';

  @override
  String get commonPieceNoFit => 'See tükk ei mahu sinna.';

  @override
  String commonPiece(Object name) {
    return 'Tükk $name';
  }

  @override
  String get commonInTray => 'kandikul';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'laual, rida $row, veerg $col';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'pööre $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return 'Paigutatud tükke: $placed/$total.';
  }

  @override
  String get g66Objective =>
      'Varjuta iga arvu ümber nii suur ristkülik, kui arv ütleb, jättes varjutamata vee ühes tükis.';

  @override
  String get g66Rule1 =>
      'Iga varjutatud plokk on ristkülik, milles on täpselt üks arv, ja selle pindala võrdub selle arvuga.';

  @override
  String get g66Rule2 =>
      'Kaks varjutatud ristkülikut ei puutu kunagi, isegi mitte nurgast.';

  @override
  String get g66Rule3 =>
      'Varjutamata lahtrid peavad olema kõik külgepidi ühendatud.';

  @override
  String get g66Rule4 => 'Ükski 2×2 plokk ei tohi olla üleni varjutamata.';

  @override
  String get g66Rule5 =>
      'Lahtri puudutamine vahetab seisu: tühi, vesi, varjutatud, tühi.';

  @override
  String get g66Tip1 =>
      '1 on omaette ristkülik, seega on kõik ümbritsevad lahtrid vesi.';

  @override
  String get g66Tip2 =>
      'Just 2×2 reegel teeb töö ära: iga 2×2 veeala tähendab, et mõni ristkülik peab sinna ulatuma.';

  @override
  String get g66Tip3 =>
      'Serva lähedal oleval arvul on vähem kujusid — 6, mis on servast ühe lahtri kaugusel, saab olla ainult 2×3.';

  @override
  String get g66AllDone => 'Kõik ristkülikud sobivad ja vesi on terve.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 2×2 plokki on üleni vesi.',
      one: '$count 2×2 plokk on üleni vesi.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'Mõni varjutatud plokk pole ristkülik.';

  @override
  String get g66WrongNumber => 'Mõni varjutatud plokk ei vasta oma arvule.';

  @override
  String get g66CornerTouch => 'Kaks varjutatud plokki kohtuvad nurgast.';

  @override
  String get g66WaterSplit => 'Vesi on mitmes tükis.';

  @override
  String get g66AllDecided =>
      'Kõik lahtrid on otsustatud — kontrolli ristkülikuid.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Otsustada on veel $count lahtrit.',
      one: 'Otsustada on veel $count lahter.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'vesi';

  @override
  String get g67Objective =>
      'Paiguta valgetesse lahtritesse mustad kolmnurgad nii, et iga järele jääv valge ala oleks ristkülik — püstine või 45° kallutatud.';

  @override
  String get g67Rule1 =>
      'Kolmnurk täidab poole lahtrist, lõigatuna nurgast nurka. Igas lahtris kõige rohkem üks.';

  @override
  String get g67Rule2 =>
      'Mustal seinal olev arv näitab kolmnurkade arvu otse selle kõrval olevates lahtrites.';

  @override
  String get g67Rule3 =>
      'Puuduta lahtri nurga lähedal, et panna sinna kolmnurk; eemaldamiseks puuduta sama nurka uuesti.';

  @override
  String get g67Rule4 =>
      'Puuduta lahtri keskosa, et panna sinna punkt — märge iseendale, et kolmnurka sinna ei tule.';

  @override
  String get g67Tip1 =>
      '0 tähendab, et kõik kõrvalolevad lahtrid jäävad üleni valgeks.';

  @override
  String get g67Tip2 =>
      'Kallutatud ristkülikud koosnevad servas igast küljest kolmnurkadest — neli moodustavad väikseima rombi.';

  @override
  String get g67Tip3 =>
      'Valge nurk ei tohi kunagi olla terav: kui ala lõpeks 45° kiiluga, on lähedal midagi valesti.';

  @override
  String get g67AllDone => 'Kõik valged alad on ristkülikud.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arvu ei saa enam täita.',
      one: '$count arvu ei saa enam täita.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle => 'Mõni valge ala ei saa enam olla ristkülik.';

  @override
  String get g67TapCorner => 'Kolmnurga panemiseks puuduta lahtri nurka.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Paigutatud on $count kolmnurka.',
      one: 'Paigutatud on $count kolmnurk.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'Kustuta minu kolmnurgad';

  @override
  String get g67Triangles => 'Kolmnurgad';

  @override
  String g67WallNumbered(Object number) {
    return 'sein arvuga $number';
  }

  @override
  String get g67CannotMeet => 'ei saa täita';

  @override
  String get commonSatisfied => 'täidetud';

  @override
  String get g67TriNE => 'kolmnurk kirdenurgas';

  @override
  String get g67TriSE => 'kolmnurk kagunurgas';

  @override
  String get g67TriSW => 'kolmnurk edelanurgas';

  @override
  String get g67TriNW => 'kolmnurk loodenurgas';

  @override
  String get g67Dotted => 'punktiga';

  @override
  String get g67BreaksRectangle => 'rikub ristkülikut';

  @override
  String get g68Objective =>
      'Sobita tükke lauale ja puhasta ridu nii kaua kui suudad.';

  @override
  String get g68Rule1 =>
      'Lohista tükk kandikult lauale. Või puuduta tükki ja siis kohta, kuhu selle keskosa peab minema.';

  @override
  String get g68Rule2 =>
      'Rida või veerg, mille kõik ruudud on täidetud, kaob kohe.';

  @override
  String get g68Rule3 =>
      'Tükke ei saa pöörata. Uus kolmene komplekt tuleb, kui kõik kolm on paigas.';

  @override
  String get g68Rule4 => 'Mäng lõpeb, kui ükski järelejäänud tükk ei mahu.';

  @override
  String get g68Rule5 =>
      'Iga pandud ruut annab 1 punkti. Rida annab 10 ja mitme korraga puhastamine rohkem: kaks 30, kolm 60.';

  @override
  String get g68Tip1 =>
      'Jäta ruumi suurele 3×3 ruudule ja sirgele viisikule — need vajavad kõige rohkem kohta.';

  @override
  String get g68Tip2 => 'Rea ja veeru korraga puhastamine loeb kahe joonena.';

  @override
  String get g68NoRoom => 'Ühelegi tükile pole enam ruumi.';

  @override
  String get g68TapMiddle => 'Puuduta kohta, kuhu tüki keskosa läheb.';

  @override
  String get g68DragHint =>
      'Lohista tükk lauale või puuduta seda ja siis ruutu.';

  @override
  String get g68Lines => 'Jooned';

  @override
  String get g68NoRoomBanner => 'Ruum on otsas';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lõpptulemus: $score · $count joont',
      one: 'Lõpptulemus: $score · $count joon',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'täidetud';

  @override
  String g68PieceOf(Object number) {
    return 'Tükk $number/3';
  }

  @override
  String get g68Placed => 'paigas';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruutu',
      one: '$count ruut',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return 'laius $width, kõrgus $height';
  }

  @override
  String get g68FitsNowhere => 'ei mahu kuhugi';

  @override
  String get g69Objective =>
      'Täida tume siluett täpselt kõigi seitsme tükiga: kaks suurt kolmnurka, keskmine kolmnurk, kaks väikest kolmnurka, ruut ja rööpkülik.';

  @override
  String get g69Rule1 =>
      'Lohista tükk kandikult lauale või puuduta seda ja siis lauda.';

  @override
  String get g69Rule2 =>
      'Tüki liigutamiseks lohista seda laual. Valimiseks puuduta.';

  @override
  String get g69Rule3 =>
      'Laua all olevate nuppudega saad valitud tükki veerandpöörde võrra pöörata, ümber keerata või kandikule tagasi saata.';

  @override
  String get g69Rule4 =>
      'Tükid ei tohi kattuda ega välja ulatuda. Loeb iga paigutus, mis kujundi täidab.';

  @override
  String get g69Tip1 =>
      'Pane kõigepealt kaks suurt kolmnurka — need määravad suurema osa kujundist.';

  @override
  String get g69Tip2 => 'Ümber keerates muutub ainult rööpkülik.';

  @override
  String get g69Tip3 =>
      'Kujund on tavapildiga võrreldes 45° pööratud, nii et klassikaline ruut seisab nurgal.';

  @override
  String get g69Filled => 'Siluett on täidetud.';

  @override
  String get g69Overlap => 'Kaks tükki kattuvad.';

  @override
  String get g69Spill => 'Üks tükk ulatub kujundist välja.';

  @override
  String get g69DragHint => 'Lohista tükk siluetile.';

  @override
  String get g69BackToTray => 'Tagasi kandikule';

  @override
  String g69Board(Object name, Object covered) {
    return 'Laud, siluett: $name, kaetud $covered/32 osa';
  }

  @override
  String get g69PieceLarge => 'suur kolmnurk';

  @override
  String get g69PieceMedium => 'keskmine kolmnurk';

  @override
  String get g69PieceSmall => 'väike kolmnurk';

  @override
  String get g69PieceSquare => 'ruut';

  @override
  String get g69PieceParallelogram => 'rööpkülik';

  @override
  String get g69Square => 'Ruut';

  @override
  String get g69Rectangle => 'Ristkülik';

  @override
  String get g69Triangle => 'Kolmnurk';

  @override
  String get g69Parallelogram => 'Rööpkülik';

  @override
  String get g69Trapezoid => 'Trapets';

  @override
  String get g69House => 'Maja';

  @override
  String get g69Arrow => 'Nool';

  @override
  String get g69Hexagon => 'Kuusnurk';

  @override
  String get g69Sailboat => 'Purjekas';

  @override
  String get g69Tent => 'Telk';

  @override
  String get g69Steps => 'Astmed';

  @override
  String get g69Bridge => 'Sild';

  @override
  String get g69LetterT => 'T-täht';

  @override
  String get g69Boot => 'Saabas';

  @override
  String get g69Rocket => 'Rakett';

  @override
  String get g69Hourglass => 'Liivakell';

  @override
  String get g69Lamp => 'Lamp';

  @override
  String get g69Chevron => 'Nurk';

  @override
  String get g69Signpost => 'Teeviit';

  @override
  String get g69Turtle => 'Kilpkonn';

  @override
  String get g70Objective =>
      'Sobita kõik kaksteist pentominot ristkülikusse ilma vahede ja kattumisteta.';

  @override
  String get g70Rule1 =>
      'Vali kandikult tükk. Pööra või keera seda nuppudega, siis lohista lauale või puuduta kohta, kuhu selle keskosa peab minema.';

  @override
  String get g70Rule2 => 'Laual oleva tüki tagasivõtmiseks puuduta seda.';

  @override
  String get g70Rule3 =>
      'Iga laud mahutab täpselt 60 ruutu — kaksteist viieruudulist tükki.';

  @override
  String get g70Rule4 =>
      'Kell käivitub esimese tükiga. Iga laua parim aeg jääb meelde.';

  @override
  String get g70Tip1 =>
      'Täida kõigepealt nurgad ja servad; X ja U on seal kohmakad.';

  @override
  String get g70Tip2 =>
      'Suletud tühikut, mille ruutude arv pole viiega jaguv, ei saa kunagi täita — vihje ütleb, kui sinu tükkidega ei saa lõpetada.';

  @override
  String get g70Tip3 =>
      '3×20 laual on vaid kaks lahendust. 6×10 laual on neid 2339.';

  @override
  String get g70NoAnswer =>
      'Need tükid ei saa kõik jääda — ühtegi lahendust nendega pole.';

  @override
  String get commonHintTimeout =>
      'Vihjet ei leitud õigeks ajaks. Proovi uuesti.';

  @override
  String get g70AllFit => 'Kõik kaksteist tükki mahuvad.';

  @override
  String get g70TurnHint =>
      'Pööra või keera, siis lohista või puuduta sihtkohta.';

  @override
  String commonLevelNumber(Object number) {
    return 'Tase $number';
  }

  @override
  String get commonLevelPrevious => 'Eelmine tase';

  @override
  String get commonLevelNext => 'Järgmine tase';

  @override
  String get commonRestartDeal => 'Alusta seda jagamist uuesti';

  @override
  String get commonPar => 'Par';

  @override
  String commonParIs(Object par) {
    return 'Par on $par.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'Täiuslik lahendus — par on $par.';
  }

  @override
  String get commonColorTeal => 'Sinakasroheline';

  @override
  String get commonColorIndigo => 'Indigo';

  @override
  String get commonColorBrown => 'Pruun';

  @override
  String get commonColorSilver => 'Hõbedane';

  @override
  String get g71Objective => 'Vala, kuni igas katsutis on ainult üks värv.';

  @override
  String get g71Rule1 =>
      'Puuduta katsutit ja siis kohta, kuhu valada. Valatakse ülemist värvi nii palju, kui mahub.';

  @override
  String get g71Rule2 => 'Valada saab sama värvi peale või tühja katsutisse.';

  @override
  String get g71Rule3 =>
      '„Tagasi“ võtab käigu tagasi. Iga seisu saab lahendada.';

  @override
  String get g71Tip1 => 'Hoia üht varukatsutit tühjana nii kaua kui suudad.';

  @override
  String get g71Tip2 =>
      'Kui jääd kinni, ütleb vihje, kas seisu saab veel lahendada.';

  @override
  String get g71BallNoFit => 'See pall sinna minna ei saa.';

  @override
  String get g71PourNoFit => 'Sinna seda valada ei saa.';

  @override
  String get g71DeadEnd =>
      'Seda seisu ei saa lahendada — võta mõni käik tagasi.';

  @override
  String get g71AllSorted => 'Kõik katsutid on sorditud.';

  @override
  String get g71NoMoves => 'Käike pole — võta tagasi või alusta uuesti.';

  @override
  String get g71TapBallTarget => 'Nüüd puuduta, kuhu ülemine pall läheb.';

  @override
  String get g71TapPourTarget => 'Nüüd puuduta, kuhu valada.';

  @override
  String get g71TapTube =>
      'Puuduta katsutit ja siis katsutit, kuhu ülemine värv viia.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sorditud $count käiguga',
      one: 'Sorditud $count käiguga',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return 'Katsuti $number/$count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'alt üles: $colours';
  }

  @override
  String get g71Complete => 'valmis';

  @override
  String get g72Objective =>
      'Vala, kuni igas katsutis on ainult üks värv, tase taseme haaval.';

  @override
  String get g72Rule3 =>
      'Iga tase on kindel mõistatus — alguses kuus värvi, lõpus kaksteist. Kõik on lahendatavad.';

  @override
  String get g72Tip1 =>
      'Täida varakult üks katsuti ühe värviga: see vabastab teistele ruumi.';

  @override
  String get g72Tip2 =>
      'Vihje abil saad kontrollida, kas seisu saab veel lahendada.';

  @override
  String get g73Objective =>
      'Liiguta palle, kuni igas torus on ainult üks värv.';

  @override
  String get g73Rule1 =>
      'Puuduta toru ja siis kohta, kuhu selle ülemine pall läheb. Korraga liigub üks pall.';

  @override
  String get g73Rule2 =>
      'Palli saab panna sama värvi palli peale või tühja torusse.';

  @override
  String get g73Tip1 =>
      'Ühe palli kaupa liigutamine nõuab rohkem käike kui valamine — planeeri järjekord enne varutoru täitmist.';

  @override
  String get g74Objective =>
      'Hüppa pulkadega, kuni alles on üks — keskmises augus.';

  @override
  String get g74Rule1 =>
      'Puuduta pulka ja siis tühja auku kahe sammu kaugusel üleval, all, vasakul või paremal. Pulk, millest üle hüpatakse, eemaldatakse.';

  @override
  String get g74Rule2 =>
      'Mäng lõpeb, kui hüppeid enam pole. Üks pulk keskel on täiuslik lõpp; mida vähem pulki, seda parem.';

  @override
  String get g74Rule3 => '„Tagasi“ võtab hüppe tagasi.';

  @override
  String get g74Tip1 => 'Puhasta risti harud enne keskosa.';

  @override
  String get g74Tip2 => 'Haru nurka üksi jäänud pulkadeni ei saa enam kunagi.';

  @override
  String get g74NoJump => 'Sellel pulgal pole hüpet.';

  @override
  String get g74BadJump => 'Pulk hüppab üle ühe naabri tühja auku.';

  @override
  String get g74DeadEnd =>
      'Seda seisu ei saa lõpetada — võta mõni hüpe tagasi.';

  @override
  String get g74HintTimeout =>
      'Siit ei leitud vihjet õigeks ajaks. Võta tagasi ja proovi uuesti.';

  @override
  String get g74Solved => 'Üks pulk alles, lõpuaugus.';

  @override
  String get g74NotOnFinish => 'Üks pulk alles — aga mitte lõpuaugus.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hüppeid pole enam. Alles on $count pulka.',
      one: 'Hüppeid pole enam. Alles on $count pulk.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'Hüppamiseks puuduta esile tõstetud auku.';

  @override
  String get g74TapPeg => 'Puuduta pulka ja siis auku, kuhu see hüppab.';

  @override
  String get g74Pegs => 'Pulgad';

  @override
  String get g74Jumps => 'Hüpped';

  @override
  String g74LeftCount(Object count) {
    return '$count alles';
  }

  @override
  String get g74SolvedBang => 'Lahendatud!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pulka alles',
      one: '$count pulk alles',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'Viimane pulk seisab lõpuaugus.';

  @override
  String get g74UndoTryAnother => 'Võta tagasi ja proovi teisiti.';

  @override
  String get g74NextPattern => 'Järgmine muster';

  @override
  String get g74PatternPrevious => 'Eelmine muster';

  @override
  String get g74PatternNext => 'Järgmine muster';

  @override
  String get g74Peg => 'pulk';

  @override
  String get g74FinishHole => 'lõpuauk';

  @override
  String get g74CanLand => 'siia saab maanduda';

  @override
  String get g75Objective =>
      'Puhasta iga muster üheainsa pulgani teemandi keskel.';

  @override
  String get g75Rule2 =>
      'Iga tase algab erineva mustriga. Keskel olev rõngaga auk on koht, kus viimane pulk peab seisma.';

  @override
  String get g75Rule3 =>
      '„Tagasi“ võtab hüppe tagasi. Iga mustri saab lahendada.';

  @override
  String get g75Tip1 =>
      'Tööta väljast sissepoole: keskmest kaugel olevad pulgad vajavad tagasijõudmiseks kõige rohkem abi.';

  @override
  String get g75Tip2 => 'Vihje ütleb ka, kui seisu ei saa enam lõpetada.';

  @override
  String get g75Cross => 'Rist';

  @override
  String get g75LowCross => 'Madal rist';

  @override
  String get g75LongCross => 'Pikk rist';

  @override
  String get g75Plus => 'Pluss';

  @override
  String get g75Tee => 'T-kuju';

  @override
  String get g75Arrow => 'Nool';

  @override
  String get g75Fountain => 'Purskkaev';

  @override
  String get g75Ring => 'Rõngas';

  @override
  String get g75Pyramid => 'Püramiid';

  @override
  String get g75Hourglass => 'Liivakell';

  @override
  String get g75Window => 'Aken';

  @override
  String get g75Diamond => 'Teemant';

  @override
  String get g75Square => 'Ruut';

  @override
  String get g76Objective =>
      'Nihuta teised autod eest, et punane auto saaks paremal olevast väljapääsust välja sõita.';

  @override
  String get g76Rule1 => 'Autod liiguvad ainult edasi ja tagasi oma rajal.';

  @override
  String get g76Rule2 =>
      'Lohista autot, et seda nihutada, või puuduta seda ja siis ruutu selle rajal.';

  @override
  String get g76Rule3 =>
      'Käik on üks nihutamine, ükskõik kui kaugele. Par on vähim käikude arv, mida tase vajab.';

  @override
  String get g76Tip1 =>
      'Mõtle tagantpoolt: mis peab liikuma, enne kui punast blokeeriv auto saab liikuda?';

  @override
  String get g76Tip2 => 'Vihje annab alati lühima lahenduse esimese käigu.';

  @override
  String get g76CarBlocked =>
      'Autol on tee ees kinni. Tagurda või tee tee vabaks.';

  @override
  String get g76BlockNoSlide => 'See klots sinna nihkuda ei saa.';

  @override
  String get g76WayOut => 'Väljapääs on vaba!';

  @override
  String get g76LotEmpty => 'Parkla on tühi!';

  @override
  String get g76DragCar =>
      'Lohista autot selle rajal või puuduta seda ja siis ruutu.';

  @override
  String get g76DragBlock =>
      'Lohista klotsi selle rajal või puuduta seda ja siis ruutu.';

  @override
  String get g76TapLane => 'Puuduta ruutu selle rajal, et see sinna nihutada.';

  @override
  String g76TapCar(Object count) {
    return 'Puuduta autot, et see edasi sõidutada, või lohista. Alles: $count.';
  }

  @override
  String get g76FacingRight => 'suunaga paremale';

  @override
  String get g76FacingLeft => 'suunaga vasakule';

  @override
  String get g76FacingDown => 'suunaga alla';

  @override
  String get g76FacingUp => 'suunaga üles';

  @override
  String get g76LyingAcross => 'põiki';

  @override
  String get g76StandingUp => 'püsti';

  @override
  String g76Target(Object letter) {
    return 'Sihtmärk $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'Sõiduk $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'rea $row1 veerust $col1 rea $row2 veeruni $col2';
  }

  @override
  String get g77Objective =>
      'Nihuta puitklotse, kuni punane klots saab paremal olevast avast välja libiseda.';

  @override
  String get g77Rule1 =>
      'Pikad klotsid liiguvad vasakule ja paremale, kõrged üles ja alla.';

  @override
  String get g77Rule2 =>
      'Lohista klotsi, et seda nihutada, või puuduta seda ja siis ruutu selle rajal.';

  @override
  String get g77Rule3 =>
      'Käik on üks nihutamine, ükskõik kui kaugele. Par on vähim käikude arv, mida tase vajab.';

  @override
  String get g77Tip1 =>
      'Leia punase klotsi teel olev klots ja küsi siis, mis seda blokeerib.';

  @override
  String get g77Tip2 =>
      'Kolmkümmend taset, kahest käigust kuni kahekümne viieni.';

  @override
  String get g78Objective => 'Vii kõik autod parklast välja.';

  @override
  String get g78Rule1 =>
      'Auto sõidab välja edaspidi — tulede suunas — kui serveni pole midagi ees.';

  @override
  String get g78Rule2 =>
      'Puuduta autot, et see nii kaugele edasi sõita kui võimalik, vaba tee korral välja. Lohista autot, et tagurdada või mööda rada liigutada.';

  @override
  String get g78Rule3 =>
      'Käik on üks sõit või nihutamine. Par on vähim käikude arv, mida tase vajab.';

  @override
  String get g78Tip1 =>
      'Eest blokeeritud auto peab vahel tagurdama, et ristuv auto läbi lasta.';

  @override
  String get g78Tip2 =>
      'Tühja raja poole suunatud autod saavad alati esimesena sõita.';

  @override
  String get g79Objective =>
      'Paiguta ja pööra tükid nii, et iga puutuvate servade paar klapiks ja siledad servad jääksid ringina väljapoole.';

  @override
  String get g79Rule1 =>
      'Puuduta tükki, et pöörata see veerandpöörde võrra päripäeva.';

  @override
  String get g79Rule2 =>
      'Lohista tükk teise peale, et need vahetada — või hoia ühte pikalt all ja puuduta siis kohta, kuhu see peab minema.';

  @override
  String get g79Rule3 => 'Servad klapivad, kui neil on sama värv ja sümbol.';

  @override
  String get g79Tip1 =>
      'Kahe sileda servaga tükid on nurgad, ühe sileda servaga küljed.';

  @override
  String get g79Tip2 => 'Ehita kõigepealt raam ja liigu siis sissepoole.';

  @override
  String get g79RedCircle => 'punane ring';

  @override
  String get g79BlueTriangle => 'sinine kolmnurk';

  @override
  String get g79YellowSquare => 'kollane ruut';

  @override
  String get g79GreenDiamond => 'roheline romb';

  @override
  String get g79Flat => 'sile';

  @override
  String get g79AllMatch => 'Kõik servad klapivad.';

  @override
  String get g79TapWhere => 'Puuduta, kuhu see tükk peab minema.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serva ei klapi.',
      one: '$count serv ei klapi.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Äärel on $count kujuga serva.',
      one: 'Äärel on $count kujuga serv.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'Puuduta pööramiseks, lohista vahetamiseks.';

  @override
  String get g79HideMismatches => 'Peida sobimatused';

  @override
  String get g79ShowMismatches => 'Näita sobimatusi';

  @override
  String get g79PlacePiece => 'Pane üks tükk';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'tükk: põhjas $north, idas $east, lõunas $south, läänes $west';
  }

  @override
  String get g79PickedUp => 'üles võetud';

  @override
  String get g80Objective =>
      'Paiguta peeglid nii, et laser läbiks kõik märklauad.';

  @override
  String get g80Rule1 =>
      'Puuduta tühja ruutu peegli panemiseks; puuduta uuesti selle pööramiseks ja kolmandat korda eemaldamiseks.';

  @override
  String get g80Rule2 =>
      'Igal tasemel on täpselt nii palju peegleid, kui vaja — mitte rohkem.';

  @override
  String get g80Rule3 =>
      'Seinad peatavad kiire. Hallid peeglid on kinnitatud. Märklauad lasevad kiire läbi.';

  @override
  String get g80Tip1 => 'Jälita kiirt tagurpidi viimasest märklauast.';

  @override
  String get g80Tip2 => 'Kinnitatud peegel võib säästa ühe sinu peegli.';

  @override
  String get g80NoMirrors => 'Peegleid pole enam — tõsta mõni paigutatu ümber.';

  @override
  String get g80AllLit => 'Kõik märklauad põlevad.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: 'Põlevaid märklaudu: $lit/$all.',
      one: 'Põlevaid märklaudu: $lit/$all.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'Peeglid';

  @override
  String get g80Lit => 'Põleb';

  @override
  String get g80Target => 'märklaud';

  @override
  String get g80TargetLit => 'põleb';

  @override
  String get g80YourMirror => 'sinu peegel';

  @override
  String get g80FixedMirror => 'kinnitatud peegel';

  @override
  String get commonRestartPuzzle => 'Alusta mõistatust uuesti';

  @override
  String commonRowNumber(Object number) {
    return 'Rida $number';
  }

  @override
  String get commonColorAmber => 'Merevaik';

  @override
  String get g81Objective =>
      'Leia kasti peidetud peeglid, kasutades võimalikult vähe lasereid.';

  @override
  String get g81Rule1 =>
      'Laseri saatmiseks puuduta serval olevat porti. Sisenemis- ja väljumiskoht märgitakse sama arvuga.';

  @override
  String get g81Rule2 =>
      'Puuduta ruutu, et märkida seal peegel: / siis \\ siis mitte midagi.';

  @override
  String get g81Rule3 =>
      'Vajuta „Kontrolli“, kui arvad, et oled need leidnud. Sul on õigus, kui iga laser väljuks sinu kastist samamoodi kui päris kastist. Vale kontroll maksab 5.';

  @override
  String get g81Tip1 =>
      'Laser, mis väljub sisenemiskoha vastasküljelt, ei kohanud ühtegi peeglit.';

  @override
  String get g81Tip2 =>
      'Skoor on lastud laserid pluss valed kontrollid — väiksem on parem.';

  @override
  String get g81Top => 'ülal';

  @override
  String get g81Right => 'paremal';

  @override
  String get g81Bottom => 'all';

  @override
  String get g81Left => 'vasakul';

  @override
  String get g81AlreadyFired => 'Juba lastud — see laser on kõik öelnud.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Veel mitte: $count laserit väljuks teisiti. See maksis $cost.',
      one: 'Veel mitte: $count laser väljuks teisiti. See maksis $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'Leidsid need üles.';

  @override
  String get g81TapPort => 'Laseri saatmiseks puuduta serval olevat porti.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return 'Märgitud peegleid: $marked/$total.';
  }

  @override
  String get g81RestartBox => 'Alusta seda kasti uuesti';

  @override
  String get g81Lasers => 'Laserid';

  @override
  String g81FoundScore(Object score) {
    return 'Leitud, skoor $score';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count laserit',
      one: '$count laser',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vale kontrolli',
      one: '$count vale kontroll',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'Uus kast';

  @override
  String get commonCheck => 'Kontrolli';

  @override
  String get g81ShowMirror => 'Näita üht peeglit';

  @override
  String g81Port(Object side, Object number) {
    return 'Port $side $number';
  }

  @override
  String get g81Fire => 'tulista';

  @override
  String g81Shot(Object label) {
    return 'lask $label';
  }

  @override
  String get g81Mirror => 'peegel';

  @override
  String get g81Marked => 'märgitud';

  @override
  String get g82Objective =>
      'Kriipsuta arve maha nii, et igas reas ja veerus alles jäänud arvude summa vastaks kõrval olevale vihjele — ilma korduva numbrita reas või veerus.';

  @override
  String get g82Rule1 =>
      'Puuduta arvu, et see maha kriipsutada; puuduta uuesti, et tagasi tuua.';

  @override
  String get g82Rule2 =>
      'Hoia arvu pikalt all, et ringitada see kui kindlasti alles jääv.';

  @override
  String get g82Rule3 =>
      'Paremal olev vihje on rea siht, all olev veeru oma. Igal mõistatusel on täpselt üks lahendus.';

  @override
  String get g82Tip1 => 'Kaks võrdset numbrit reas: vähemalt üks peab kaduma.';

  @override
  String get g82Tip2 =>
      'Rida, mille arvude summa võrdub vihjega, jätab kõik juba alles.';

  @override
  String get g82AllMet => 'Kõik summad on täidetud ja kordusi pole.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arvu korduvad valmis reas või veerus.',
      one: '$count arv kordub valmis reas või veerus.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return 'Täidetud summasid: $met/$total.';
  }

  @override
  String get g82HideRepeats => 'Peida kordused';

  @override
  String get g82ShowRepeats => 'Näita kordusi';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, siht $target, praegu $sum';
  }

  @override
  String get g82CrossedOut => 'maha tõmmatud';

  @override
  String get g82Circled => 'ringitatud';

  @override
  String get g82RepeatsLine => 'kordub valmis joonel';

  @override
  String get g83Objective =>
      'Täida ruudustik nii, et igas reas, veerus ja piiratud alas oleks iga number üks kord.';

  @override
  String get g83Rule1 =>
      'Alad on ebakorrapärased: igaüks on paksu joonega piiratud ja sisaldab nii palju ruute, kui lai on ruudustik.';

  @override
  String get g83Rule2 =>
      'Puuduta ruutu ja siis numbrit. Reeglit rikkuvad numbrid muutuvad punaseks.';

  @override
  String get g83Rule3 => 'Igal mõistatusel on täpselt üks lahendus.';

  @override
  String get g83Tip1 =>
      'Ritta või veergu ulatuvad alad võivad siduda numbri rea selle osaga, mis jääb neist väljapoole.';

  @override
  String get g83ClearDigits => 'Kustuta minu numbrid';

  @override
  String get g83Empty => 'Tühi';

  @override
  String get g83Dealing => 'Koostan mõistatust…';

  @override
  String g83InCage(Object count, Object sum) {
    return 'puuris, lahtreid $count, summa $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return 'noole ring, ruute $count';
  }

  @override
  String get g83OnArrow => 'noolel';

  @override
  String get g84Objective =>
      'Täida ruudustik nii, et igas reas, veerus ja ruudus oleks iga number üks kord — ja iga noole numbrite summa võrduks selle ringis oleva numbriga.';

  @override
  String get g84Rule1 =>
      'Nool algab ringist. Selle varre ruutude summa annab ringi numbri; need võivad korduda, kui pole samas reas, veerus ega ruudus.';

  @override
  String get g84Tip1 => 'Ring on alati suurem kui ükski number selle noolel.';

  @override
  String get g84Tip2 =>
      '1–9 ruudustikus ei saa kahe ruuduga noole ring olla kunagi 1 ega 2.';

  @override
  String get g85Objective =>
      'Täida ruudustik nii, et igas reas, veerus ja ruudus oleks iga number üks kord — ja iga katkendjoonega puuri numbrite summa võrduks selle nurgas oleva väikese arvuga.';

  @override
  String get g85Rule1 => 'Puuris ei tohi ükski number korduda.';

  @override
  String get g85Rule3 =>
      'Igal mõistatusel on täpselt üks lahendus, sageli ilma ühegi ette antud numbrita.';

  @override
  String get g85Tip1 =>
      'Iga rea, veeru ja ruudu summa on sama: 6×6 puhul 21, 9×9 puhul 45.';

  @override
  String get g85Tip2 =>
      'Kahe ruuduga puur summaga 3 saab sisaldada ainult 1 ja 2.';

  @override
  String get g86Objective =>
      'Paiguta N lippu N×N lauale nii, et kaks ei oleks samas reas, veerus ega diagonaalis — ja leia siis kõik teised viisid.';

  @override
  String get g86Rule1 =>
      'Puuduta ruutu lipu panemiseks; puuduta uuesti, et see eemaldada.';

  @override
  String get g86Rule2 =>
      'Üksteist ründavad lipud muutuvad punaseks. Varjutatud ruudud on rünnaku all.';

  @override
  String get g86Rule3 =>
      'Igal suurusel on kindel arv lahendusi: 4×4 laual 2, 8×8 laual 92. Iga leitud lahendus jääb alles.';

  @override
  String get g86Tip1 =>
      'Üks lipp reas ja veerus — alusta ülemisest reast ja liigu allapoole.';

  @override
  String get g86Tip2 => 'Nurgas olev lipp blokeerib terve diagonaali.';

  @override
  String get g86HintSolved => 'Lahendatud vihjega — sinu kogusse ei lisata.';

  @override
  String get g86FoundBefore =>
      'Selle oled juba leidnud. Tühjenda laud ja proovi teist.';

  @override
  String get g86NoAnswer => 'Nende lippudega lahendust pole — eemalda üks.';

  @override
  String get g86NoAttack => 'Ükski lipp ei ründa teist.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lippu on rünnaku all.',
      one: '$count lipp on rünnaku all.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Panna on veel $count lippu.',
      one: 'Panna on veel $count lipp.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'Peida rünnatud ruudud';

  @override
  String get g86ShowAttacked => 'Näita rünnatud ruute';

  @override
  String get g86Queens => 'Lipud';

  @override
  String get g86NewAnswer => 'Uus lahendus!';

  @override
  String g86AllFound(Object total, Object size) {
    return 'Leidsid kõik $total lahendust laual $size×$size.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return 'Leitud $found/$total laual $size×$size.';
  }

  @override
  String get g86FindAnother => 'Otsi veel';

  @override
  String get g86Clear => 'Tühjenda';

  @override
  String get g86Queen => 'lipp';

  @override
  String get g86UnderAttackState => 'rünnaku all';

  @override
  String get g86Attacked => 'rünnatud';

  @override
  String get g87Objective =>
      'Liiguta ratsut nii, et see maanduks igal laua ruudul täpselt üks kord.';

  @override
  String get g87Rule1 =>
      'Puuduta ruutu, et panna ratsu sinna alustama. 5×5 laual saab teekonda alustada ainult märgitud ruutudelt.';

  @override
  String get g87Rule2 =>
      'Seejärel puuduta esile tõstetud ruutu: ratsu liigub kaks ruutu ühes suunas ja ühe ruudu teises.';

  @override
  String get g87Rule3 =>
      '„Tagasi“ võtab käigu tagasi. Arv näitab, millal igat ruutu külastati.';

  @override
  String get g87Tip1 =>
      'Külasta esmalt väheste väljapääsudega ruute — nurki ja servi.';

  @override
  String get g87Tip2 =>
      'Kui liigud alati ruudule, millelt on kõige vähem edasikäike, leiad peaaegu alati teekonna.';

  @override
  String get g87NoStart =>
      'Sealt ei saa teekonda alustada — vali märgitud ruut.';

  @override
  String get g87BadMove =>
      'Ratsu liigub kaks ruutu ühes ja ühe teises suunas, veel külastamata ruudule.';

  @override
  String get g87TapMarked => 'Alustamiseks puuduta märgitud ruutu.';

  @override
  String get g87NoTourQuick =>
      'Siit ei leitud kiiresti teekonda — proovi tagasi võtta.';

  @override
  String get g87NoTourFinish =>
      'Siit ei saa teekonda lõpetada — võta mõni käik tagasi.';

  @override
  String get g87AllVisited => 'Kõik ruudud külastatud!';

  @override
  String get g87TapPlace => 'Ratsu panemiseks puuduta ruutu.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pärast $count ruutu pole käike — võta tagasi ja proovi teisiti.',
      one: 'Pärast $count ruutu pole käike — võta tagasi ja proovi teisiti.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jäänud on $count ruutu.',
      one: 'Jäänud on $count ruut.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'Külastatud';

  @override
  String get g87FullTour => 'Täisteekond!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kinni pärast $count ruutu',
      one: 'Kinni pärast $count ruutu',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'Kõik $count ruutu, igaüks üks kord.';
  }

  @override
  String get g87UndoAnother => 'Võta tagasi ja otsi teine tee.';

  @override
  String g87Knight(Object move) {
    return 'ratsu, käik $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'külastatud käigul $move';
  }

  @override
  String get g87NotVisited => 'külastamata';

  @override
  String get g87CanJump => 'ratsu saab siia hüpata';

  @override
  String get g87CanStart => 'siit saab teekonda alustada';

  @override
  String get g88Objective =>
      'Värvi kõik riigid nii, et ühist piiri jagavad kaks riiki poleks sama värvi.';

  @override
  String get g88Rule1 =>
      'Vali all värv ja puuduta riiki, et see täita. Tühjendamiseks puuduta sama värviga uuesti või kasuta kustutajat.';

  @override
  String get g88Rule2 => 'Riigid, mis kohtuvad ainult nurgas, ei jaga piiri.';

  @override
  String get g88Rule3 =>
      'Täpiga riigid tulid juba värvitult ja neid ei saa muuta. Nad lubavad täpselt üht lahendust.';

  @override
  String get g88Rule4 => 'Kahe sama värvi riigi vaheline piir muutub punaseks.';

  @override
  String get g88Tip1 =>
      'Otsi riiki, mille naabritel on juba kolm värvi: see peab saama neljanda.';

  @override
  String get g88Tip2 =>
      'Igal värvil on oma märk, nii et värve saab eristada ka neid nägemata.';

  @override
  String g88ColouredIn(Object time) {
    return 'Värvimise aeg: $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count riiki',
      one: '$count riik',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'Uus kaart';

  @override
  String get g88AllColoured => 'Kõik riigid on värvitud!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count riiki lähevad naabriga kokku.',
      one: '$count riik läheb naabriga kokku.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'Vali värv ja puuduta riiki.';

  @override
  String g88Paint(Object colour) {
    return 'Värv: $colour';
  }

  @override
  String get g88Eraser => 'Kustutaja';

  @override
  String g88Country(Object number) {
    return 'Riik $number';
  }

  @override
  String get g88Uncoloured => 'värvimata';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'piirneb $count riigiga',
      one: 'piirneb $count riigiga',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'naabriga sama värv';

  @override
  String get g89Objective =>
      'Tõmba iga joon täpselt üks kord üle, pliiatsit tõstmata.';

  @override
  String get g89Rule1 =>
      'Pliiatsi panemiseks puuduta punkti ja lohista mööda jooni — või puuduta üksteise järel ringiga punkte.';

  @override
  String get g89Rule2 =>
      'Joont saab tõmmata ainult üks kord. „Tagasi“ võtab viimase joone tagasi.';

  @override
  String get g89Rule3 =>
      'Kui ülejäänud jooni ei saa enam kõiki tõmmata, öeldakse seda kohe.';

  @override
  String get g89Tip1 =>
      'Loe iga punkti jooned kokku. Kui kahel punktil on paaritu arv, alusta ühest neist — joonis lõpeb teises.';

  @override
  String get g89Tip2 =>
      'Väldi joone ületamist, mis on ainus tee tagasi veel tõmbamata joonteni.';

  @override
  String get g89AllDrawn => 'Kõik jooned on tõmmatud!';

  @override
  String get g89TouchDot => 'Pliiatsi panemiseks puuduta punkti.';

  @override
  String get g89Stuck => 'Sellest punktist pole joont — võta tagasi.';

  @override
  String get g89CannotFinish =>
      'Ülejäänud jooni ei saa enam kõiki tõmmata — võta tagasi.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jäänud on $count joont.',
      one: 'Jäänud on $count joon.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'Alusta joonist uuesti';

  @override
  String get g89Lines => 'Jooned';

  @override
  String g89DrawnIn(Object time) {
    return 'Joonistamise aeg: $time';
  }

  @override
  String get g89NewDrawing => 'Uus joonis';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count joont',
      one: '$count joon',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return 'Punkt $number';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'jäänud jooni: $left/$total',
      one: 'jäänud jooni: $left/$total',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'pliiats siin';

  @override
  String get g89CanDraw => 'siia saab tõmmata';

  @override
  String get g90Objective =>
      'Leia võimalikult kiiresti kolmikuid, kuni pakk otsa saab.';

  @override
  String get g90Rule1 =>
      'Igal kaardil on neli tunnust: märkide arv, värv, kuju ja täide.';

  @override
  String get g90Rule2 =>
      'Kolm kaarti on kolmik, kui iga tunnus on kõigil kolmel sama või kõigil kolmel erinev.';

  @override
  String get g90Rule3 =>
      'Puuduta kolme kaarti. Kolmik võetakse ära ja asendatakse; kui mitte, öeldakse, milline tunnus seda rikub.';

  @override
  String get g90Rule4 => 'Kui laual pole kolmikut, jagatakse veel kolm kaarti.';

  @override
  String get g90Tip1 =>
      'Igal kahel kaardil on täpselt üks kaart, mis need täiendab. Vali kaks, mõtle kolmas välja ja otsi see üles.';

  @override
  String get g90Tip2 =>
      'Vihje valib kaks kolmiku kaarti, kuid siis aega kirja ei panda.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ringi',
      one: '$count ring',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kolmnurka',
      one: '$count kolmnurk',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruutu',
      one: '$count ruut',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'sinine';

  @override
  String get g90Amber => 'merevaigukarva';

  @override
  String get g90Pink => 'roosa';

  @override
  String get g90Solid => 'täidetud';

  @override
  String get g90Striped => 'triibuline';

  @override
  String get g90Outlined => 'kontuuriga';

  @override
  String get g90FeatCount => 'arv';

  @override
  String get g90FeatColour => 'värv';

  @override
  String get g90FeatShape => 'kuju';

  @override
  String get g90FeatFill => 'täide';

  @override
  String g90NotTriple(Object features) {
    return 'Pole kolmik — mõni tunnus pole ei kõigil sama ega kõigil erinev: $features.';
  }

  @override
  String get g90Triple => 'Kolmik!';

  @override
  String get g90CardsAdded => 'Laual polnud kolmikut — lisati 3 kaarti.';

  @override
  String get g90HintPicked => 'Kolmiku kaks kaarti on valitud — leia kolmas.';

  @override
  String g90DeckCleared(Object time) {
    return 'Paki läbimise aeg: $time';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kolmikut',
      one: '$count kolmik',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eksimust',
      one: '$count eksimus',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'Pakk: $deck  ·  Eksimusi: $misses';
  }

  @override
  String get g90TapThree => 'Puuduta kolme kaarti, mis moodustavad kolmiku.';

  @override
  String g90Card(Object number) {
    return 'Kaart $number';
  }

  @override
  String get commonPicked => 'valitud';

  @override
  String get g93Objective => 'Leia viie arvu taga olev reegel ja ütle kuues.';

  @override
  String get g93Rule1 =>
      'Tipi vastus klahvistikul ja vajuta „Kontrolli“. Sul on kaks katset.';

  @override
  String get g93Rule2 =>
      'Igal küsimusel on mängus tuntud 50 jadatüübi seas täpselt üks vastus; reeglit näidatakse pärast.';

  @override
  String get g93Rule3 =>
      'Järjestikused õiged vastused koguvad seeriat. Vale vastus, loobumine või vahelejätmine lõpetab selle; õige vastus pärast vihjet säilitab seeria, aga ei lisa sellele.';

  @override
  String get g93Tip1 =>
      'Vaata arvude vahesid. Kui vahed muutuvad, vaata vahede vahesid.';

  @override
  String get g93Tip2 =>
      'Kui arvud kasvavad väga kiiresti, proovi iga arvu eelmisega jagada.';

  @override
  String get g93Tip3 => 'Vihje näitab vahed sinu eest.';

  @override
  String g93NotValue(Object value) {
    return 'Mitte $value — veel üks katse.';
  }

  @override
  String get g93Tries => 'Katsed';

  @override
  String g93SeqLabel(Object terms) {
    return 'Jada $terms, mis järgneb?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'Sinu vastus $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'Vahed: $gaps';
  }

  @override
  String get g93NextSequence => 'Järgmine jada';

  @override
  String get g93GiveUp => 'Loobu';

  @override
  String get g93RightHint => 'Õige — vihje abil.';

  @override
  String g93AnswerIs(Object answer) {
    return 'Vastus on $answer.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'Iga kord liida $a.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'Iga kord lahuta $a.';
  }

  @override
  String get g93SeqDoubleEach => 'Iga kord kahekordista.';

  @override
  String get g93SeqTriple => 'Iga kord korruta 3-ga.';

  @override
  String get g93SeqTimesTen => 'Iga kord korruta 10-ga.';

  @override
  String get g93SeqHalve => 'Iga kord poolita.';

  @override
  String get g93SeqSquares => 'Ruutarvud: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'Liida vaheldumisi $a, siis $b.';
  }

  @override
  String get g93SeqEachTwice => 'Iga arv kaks korda, kasvavas järjekorras.';

  @override
  String get g93SeqTriangles =>
      'Kolmnurkarvud: iga kord liida ühe võrra rohkem.';

  @override
  String get g93SeqCubes => 'Kuuparvud: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'Liida kaks eelmist arvu.';

  @override
  String get g93SeqTimesFour => 'Iga kord korruta 4-ga.';

  @override
  String get g93SeqTimesFive => 'Iga kord korruta 5-ga.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return 'Liida $a, siis $b, siis $c: samm kasvab 1 võrra.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return 'Liida $a, siis $b, siis $c: sammu kasv on $k.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'Ruutarvud, millele on liidetud $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'Ruutarvud miinus 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'Kahekordista, siis liida $a.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'Kahekordista, siis lahuta $a.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return 'Korruta 3-ga, siis lahuta $a.';
  }

  @override
  String get g93SeqPrimes => 'Algarvud.';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2, 2 × 3, 3 × 4 ja nii edasi.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return 'Liida $a, siis $b, siis $c: samm kahekordistub.';
  }

  @override
  String get g93SeqOddSquares => 'Paaritute arvude ruudud.';

  @override
  String get g93SeqSquaresDown => 'Ruutarvud kahanevas järjekorras.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'Vaheldumisi liida $a ja lahuta $b.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'Kaks jada vaheldumisi: ühes liidetakse $a, teises $b.';
  }

  @override
  String get g93SeqPowersMinusOne =>
      'Ühe võrra väiksem kui 2, 4, 8, 16 ja nii edasi.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'Vaheldumisi kahekordista ja liida $a.';
  }

  @override
  String get g93SeqTimesOneMore =>
      'Korruta 2-ga, siis 3-ga, siis 4-ga ja nii edasi.';

  @override
  String get g93SeqAddThreeBefore => 'Liida kolm eelmist arvu.';

  @override
  String get g93SeqDoubleAddBefore =>
      'Kahekordista viimane arv ja liida sellele eelmine.';

  @override
  String get g93SeqStepsSquares =>
      'Liida 1, siis 4, siis 9, siis 16: ruutarvud.';

  @override
  String get g93SeqStepsPrimes => 'Liida 2, siis 3, siis 5, siis 7: algarvud.';

  @override
  String get g93SeqTetrahedral => 'Liida järjest kolmnurkarve 1, 3, 6, 10 …';

  @override
  String get g93SeqCubesPlusOne => 'Kuuparvud pluss 1.';

  @override
  String get g93SeqCentredSquares =>
      'Liida 4, siis 8, siis 12: samm kasvab 4 võrra.';

  @override
  String get g93SeqPowersPlusN =>
      '2ⁿ + n: kahe aste pluss selle järjekorranumber.';

  @override
  String get g93SeqCollatz =>
      'Paarisarv poolita; paaritu korral korruta 3-ga ja liida 1.';

  @override
  String get g93SeqAddDigits => 'Liida arvule tema enda numbrid.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'Kirjuta lõppu veel üks $a.';
  }

  @override
  String get g93SeqNextDigit => 'Kirjuta lõppu järgmine number.';

  @override
  String get g93SeqTimesMinusTwo => 'Iga kord korruta −2-ga.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return 'Lahuta $a, siis $b, siis $c: iga kord ühe võrra rohkem.';
  }

  @override
  String get g93SeqDivideThree => 'Iga kord jaga 3-ga.';

  @override
  String get g93SeqTimesTwoThree => 'Vaheldumisi korruta 2-ga ja 3-ga.';

  @override
  String get g93SeqPrimeSquares => 'Algarvude ruudud.';

  @override
  String get g93SeqSumBefore => 'Iga arv on kõigi eelnevate arvude summa.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'Vaheldumisi liida $a ja kahekordista.';
  }

  @override
  String get commonOpAdd => 'Liida';

  @override
  String get commonOpSubtract => 'Lahuta';

  @override
  String get commonOpMultiply => 'Korruta';

  @override
  String get commonOpDivide => 'Jaga';

  @override
  String commonPlace(Object number) {
    return 'Pane $number';
  }

  @override
  String get commonUsed => 'kasutatud';

  @override
  String commonMadeFrom(Object expression) {
    return 'saadud tehtest $expression';
  }

  @override
  String get commonRound => 'Voor';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punkti',
      one: '$count punkt',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'Järgmine voor';

  @override
  String get commonRight => 'Õige!';

  @override
  String get commonMinus => 'Miinus';

  @override
  String get commonLives => 'Elud';

  @override
  String get commonOutOfLives => 'Elud otsas';

  @override
  String commonRightCount(Object count) {
    return 'Õigeid: $count';
  }

  @override
  String get commonNewRun => 'Uus katse';

  @override
  String get commonYourPick => 'sinu valik';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekundit',
      one: '$count sekund',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'Kasuta kõiki nelja arvu, igaüht üks kord, tehetega + − × ÷, et saada 24.';

  @override
  String get g91Rule1 =>
      'Puuduta arvu, tehtemärki ja siis teist arvu: need kaks muutuvad tulemuseks teise arvu kohal.';

  @override
  String get g91Rule2 =>
      'Jätka, kuni alles on üks arv. Kui see on 24, oled võitnud.';

  @override
  String get g91Rule3 => 'Jagamine on täpne — murrud nagu 8/3 jäävad alles.';

  @override
  String get g91Rule4 => '„Tagasi“ võtab sammu tagasi. Iga seis on lahendatav.';

  @override
  String get g91Rule5 =>
      'Lahenda järjest, et koguda seeriat. Vihje, vastuse vaatamine või vahelejätmine lõpetab seeria.';

  @override
  String get g91Tip1 =>
      'Otsi kaks arvu, mis annavad koos 24 — 3 ja 8, 4 ja 6, 2 ja 12 — ja püüa üks neist ülejäänutest kokku panna.';

  @override
  String get g91Tip2 =>
      'Raske seis vajab teel murdu või sellel on väga vähe lahendusi.';

  @override
  String get g91DivZero => 'Nulliga jagada ei saa.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'See annab $value, mitte 24 — võta tagasi ja proovi uuesti.';
  }

  @override
  String get g91NoLonger => 'Nendest arvudest ei saa enam 24 — võta tagasi.';

  @override
  String g91NextStep(Object step) {
    return 'Järgmine samm: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression — abiga';
  }

  @override
  String get g91NextDeal => 'Järgmine ülesanne';

  @override
  String get g91OneAnswer => 'Üks lahendus';

  @override
  String get g91TapNumber => 'Puuduta arvu.';

  @override
  String get g91NowOperation => 'Nüüd vali tehe — või teine arv.';

  @override
  String get g91NowSecond => 'Nüüd teine arv.';

  @override
  String get g91Answer => 'Vastus';

  @override
  String get g92Objective =>
      'Kombineeri kuut arvu tehetega + − × ÷, et jõuda sihtarvule võimalikult lähedale.';

  @override
  String get g92Rule2 =>
      'Iga samm peab andma nullist suurema täisarvu. Kõiki arve ei pea kasutama.';

  @override
  String get g92Rule3 =>
      'Kui tabad sihtarvu, on voor läbi. Muidu vajuta „Valmis“: loeb sinu lähim arv.';

  @override
  String get g92Rule4 =>
      'Täpne tulemus annab 10, kuni 5 kaugusel 7 ja kuni 10 kaugusel 5 punkti. Mängus on viis vooru; iga sihtarvu saab täpselt teha.';

  @override
  String get g92Tip1 =>
      'Jõua suurte arvudega sihile lähedale ja paranda vahe väikestega.';

  @override
  String get g92Tip2 =>
      'Tavaline tee on korrutada väikese arvuga ja siis teist liita või lahutada.';

  @override
  String get g92SubOrder =>
      'Lahuta suuremast väiksem — tulemus peab olema üle nulli.';

  @override
  String get g92NotExact => 'See ei jagu täpselt.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'Täpselt! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'Lähim: $value, erinevus $off. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'Üks viis: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'Voorud: $scores (maksimum $max)';
  }

  @override
  String get g92Dealing => 'Jagan…';

  @override
  String g92TargetLabel(Object target) {
    return 'Sihtarv $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'Seni lähim: $value (erinevus $off).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Valmis — $count punkti',
      one: 'Valmis — $count punkt',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective => 'Leia viie seast see üks, mis teistega ei sobi.';

  @override
  String get g94Rule1 =>
      'Neljal asjal on midagi ühist — kuju, värv, arvu liik või sõnarühm. Puuduta viiendat.';

  @override
  String get g94Rule2 =>
      'Igal voorul on täpselt üks vastus; põhjendus näidatakse pärast valikut.';

  @override
  String get g94Rule3 =>
      'Üks mäng on 100 vooru ja 3 elu. Vale valik maksab ühe elu.';

  @override
  String get g94Rule4 =>
      'Voorud muutuvad järjest raskemaks: kujundid erinevad rohkemal moel, arvudel on peenemad reeglid ja sõnad tulevad lähedasematest rühmadest.';

  @override
  String get g94Tip1 =>
      'Kontrolli kordamööda iga tunnust: kujundite puhul kuju, värvi, täidet ja suurust.';

  @override
  String get g94Tip2 =>
      'Arvude puhul proovi paaris ja paaritu, kordseid, ruute ja algarve.';

  @override
  String g94AllRounds(Object count) {
    return 'Kõik $count vooru!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'Elud said otsa voorus $round';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return 'Voor $round/$total: milline ei sobi?';
  }

  @override
  String get g94TapOdd => 'Puuduta üleliigset.';

  @override
  String g94RightReason(Object reason) {
    return 'Õige! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'Mitte see. $reason';
  }

  @override
  String g94Item(Object number) {
    return 'Asi $number';
  }

  @override
  String get g94TheOdd => 'üleliigne';

  @override
  String get g95Objective =>
      'Vaata, kuidas punktidele joonistatakse muster, ja joonista see siis uuesti.';

  @override
  String get g95Rule1 =>
      'Muster joonistatakse joon joone haaval ja siis peidetakse.';

  @override
  String get g95Rule2 =>
      'Joonista see ühe tõmbega — või puuduta punkte järjekorras. Üle kasutamata punkti minev joon võtab selle kaasa, nagu telefoni lukul.';

  @override
  String get g95Rule3 =>
      'Kontrollimiseks tõsta sõrm. Mustrid algavad 4 punktist ja kasvavad iga kahe õige vastusega ühe võrra, kuni 9-ni.';

  @override
  String get g95Rule4 => 'Sul on 3 elu. Vale muster võtab ühe ja näitab õiget.';

  @override
  String get g95Tip1 => 'Ütle kuju mõttes: „alla, üle, diagonaalis üles“.';

  @override
  String get g95Tip2 => 'Jälgi, kust see algab — esimene punkt on ringiga.';

  @override
  String get g95Watch => 'Vaata…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nüüd joonista — $count punkti.',
      one: 'Nüüd joonista — $count punkt.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return 'Punkte: $drawn/$total.';
  }

  @override
  String get g95NotQuite => 'Päris mitte — õige muster on rohelisega.';

  @override
  String get g95ClearDrawing => 'Kustuta minu joonis';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mustrit õigesti',
      one: '$count muster õigesti',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return '$count punkti muster';
  }

  @override
  String get g95NextPattern => 'Järgmine muster';

  @override
  String g95Drawn(Object order) {
    return 'joonistatud $order';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'muster $order';
  }

  @override
  String get g96Objective =>
      'Leia variant, mis on pööratud kujund — mitte peegelpilt.';

  @override
  String get g96Rule1 =>
      'Üks variant on kujund veerand, pool või kolmveerand pööret pööratuna. Teised on selle peegelpilt või ühe nihutatud ruuduga kujund.';

  @override
  String g96Rule2(Object seconds) {
    return 'Igal voorul on $seconds sekundit. Õige valik annab 10 ja veel punkti iga järelejäänud sekundi eest.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'Mängus on $rounds vooru; kujundid kasvavad mängu jooksul.';
  }

  @override
  String get g96Tip1 => 'Vali kujundi üks ots ja jälgi seda ringi.';

  @override
  String get g96Tip2 =>
      'Peegelpilti ei saa kunagi pööramisega sobitada — vaata, kummal pool on kühm.';

  @override
  String get g96QuarterCw => 'veerandpööre päripäeva';

  @override
  String get g96HalfTurn => 'poolpööre';

  @override
  String get g96QuarterCcw => 'veerandpööre vastupäeva';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'Aeg! Variant $option oli $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'Õige — $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'Mitte see. Variant $option oli $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return 'Õigeid: $right/$total';
  }

  @override
  String g96Shape(Object shape) {
    return 'Kujund: $shape';
  }

  @override
  String get g96Which => 'Milline on pööratud, mitte peegeldatud?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aega jäänud: $count sekundit',
      one: 'Aega jäänud: $count sekund',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'Variant $number';
  }

  @override
  String get g96TheTurned => 'pööratud kujund';

  @override
  String get g97Objective =>
      'Puuduta selle värvi nime, millega sõna on trükitud — mitte sõna ennast.';

  @override
  String get g97Rule1 => 'SININE punase tindiga: puuduta PUNANE.';

  @override
  String get g97Rule2 =>
      'Vahel sobib sõna oma tindiga, nii et seda ei saa lihtsalt vältida.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'Sul on aega $seconds sekundit. Iga vale vastus maksab neist $penalty ja lõpetab seeria.';
  }

  @override
  String get g97Rule4 =>
      'Lõpus näed oma Stroopi efekti: kui palju kauem kulus aega, kui sõna ja tint ei klappinud.';

  @override
  String get g97Tip1 =>
      'Vaata värvi, mitte tähti — lase pilgul veidi hägustuda.';

  @override
  String get g97Tip2 =>
      'Täpsus loeb: viga maksab rohkem aega kui hoolikas vastus.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes viga, parim seeria $streak.',
      one: '$mistakes viga, parim seeria $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'Sobimatud sõnad tegid sind $ms ms aeglasemaks';
  }

  @override
  String g97Faster(Object ms) {
    return 'Sobimatute sõnade puhul olid $ms ms kiirem';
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
  String get g97NameInk => 'Nimeta TINDI värv,\nmitte sõna.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'Sõna $word, tindi värv: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'Õige — seeria $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'Vale — −$penalty s';
  }

  @override
  String get g98Objective => 'Puuduta kohe, kui paneel läheb roheliseks.';

  @override
  String get g98Rule1 =>
      'Alustamiseks puuduta paneeli. Oota, kuni see on tume — ooteaeg on juhuslik.';

  @override
  String get g98Rule2 =>
      'Kui see läheb roheliseks, puuduta nii kiiresti kui suudad.';

  @override
  String g98Rule3(Object ms) {
    return 'Puudutus enne rohelist või $ms ms jooksul sellest (kiirem, kui keegi suudab reageerida, seega oletus) on valestart: voor mängitakse uuesti.';
  }

  @override
  String get g98Rule4 => 'Kümme vooru; sinu tulemus on keskmine.';

  @override
  String get g98Tip1 => 'Hoia sõrm vahetult paneeli kohal.';

  @override
  String get g98Tip2 => 'Vaata paneeli, mitte sõrme.';

  @override
  String get g98TapToStart => 'Puuduta alustamiseks';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vooru',
      one: '$count voor',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'PUUDUTA!';

  @override
  String get g98WaitGreen => 'Oota rohelist…';

  @override
  String g98RoundOf(Object round, Object total) {
    return 'Voor $round/$total';
  }

  @override
  String get g98TooSoon => 'Liiga vara!';

  @override
  String g98TryAgain(Object round) {
    return 'Puuduta, et proovida vooru $round uuesti';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms ms';
  }

  @override
  String g98TapForRound(Object round) {
    return 'Puuduta: voor $round';
  }

  @override
  String g98AverageOf(Object count) {
    return 'Keskmine, voore: $count';
  }

  @override
  String get g98AvgMs => 'Kesk. ms';

  @override
  String get g98BestMs => 'Parim ms';

  @override
  String g98AverageMs(Object ms) {
    return 'Keskmine $ms ms';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'Kiireim $fastest ms, aeglaseim $slowest ms';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count valestarti',
      one: '$count valestart',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective => 'Veereta pall sihtkohta auku kukkumata.';

  @override
  String get g100Rule1 =>
      'Laua kallutamiseks libista või kasuta nooli või nooleklahve. Pall veereb, kuni sein selle peatab.';

  @override
  String get g100Rule2 =>
      'Üle sihtkoha veeredes kukub pall sisse: tase on läbitud.';

  @override
  String get g100Rule3 =>
      'Üle augu veeredes kukub pall samuti sisse — ja läheb tagasi algusesse.';

  @override
  String g100Rule4(Object levels) {
    return 'Igal tasemel on näidatud par ehk vähim käikude arv. Järgmise avamiseks läbi tase; tasemeid on $levels.';
  }

  @override
  String get g100Tip1 =>
      'Mõtle tagurpidi: millised seinad võiksid peatada palli sihtkohaga ühel joonel?';

  @override
  String get g100Tip2 =>
      'Vihje näitab lühima tee esimest käiku palli praegusest asukohast.';

  @override
  String get g100IntoHole => 'Auku — tagasi algusesse.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Tase $level: $moves käiku',
      one: 'Tase $level: $moves käik',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'See on par!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'Tase $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count auku',
      one: '$count auk',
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
    return 'Pall: rida $ballRow, veerg $ballCol; sihtkoht: rida $goalRow, veerg $goalCol';
  }

  @override
  String g100Try(Object direction) {
    return 'Proovi: $direction.';
  }

  @override
  String get g100Swipe => 'Laua kallutamiseks libista.';

  @override
  String g100Tilt(Object direction) {
    return 'Kalluta $direction';
  }

  @override
  String get g94OthersCircles => 'Teised on kõik ringid.';

  @override
  String get g94OthersTriangles => 'Teised on kõik kolmnurgad.';

  @override
  String get g94OthersSquares => 'Teised on kõik ruudud.';

  @override
  String get g94OthersPentagons => 'Teised on kõik viisnurgad.';

  @override
  String get g94OthersStars => 'Teised on kõik tähed.';

  @override
  String get g94OthersBlue => 'Teised on kõik sinised.';

  @override
  String get g94OthersAmber => 'Teised on kõik merevaigukarva.';

  @override
  String get g94OthersGreen => 'Teised on kõik rohelised.';

  @override
  String get g94OthersRed => 'Teised on kõik punased.';

  @override
  String get g94OthersSolid => 'Teised on kõik täidetud.';

  @override
  String get g94OthersOutlined => 'Teised on kõik kontuuriga.';

  @override
  String get g94OthersLarge => 'Teised on kõik suured.';

  @override
  String get g94OthersSmall => 'Teised on kõik väikesed.';

  @override
  String get g94OthersEven => 'Teised on kõik paarisarvud.';

  @override
  String get g94OthersOdd => 'Teised on kõik paaritud.';

  @override
  String g94OthersMultiple(Object n) {
    return 'Teised jaguvad kõik arvuga $n.';
  }

  @override
  String get g94OthersTwoDigit => 'Teised on kõik kahekohalised arvud.';

  @override
  String get g94OthersSquareNumbers => 'Teised on kõik ruutarvud.';

  @override
  String get g94OthersPrime => 'Teised on kõik algarvud.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'Teiste arvude numbrite summa on $n.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'Teised on kõik puuviljad — $word ei ole.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'Teised on kõik köögiviljad — $word ei ole.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'Teised on kõik värvid — $word ei ole.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'Teised on kõik imetajad — $word ei ole.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'Teised on kõik linnud — $word ei ole.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'Teised on kõik kalad — $word ei ole.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'Teised on kõik planeedid — $word ei ole.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'Teised on kõik metallid — $word ei ole.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'Teised on kõik pillid — $word ei ole.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'Teised on kõik nädalapäevad — $word ei ole.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'Teised on kõik kuud — $word ei ole.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'Teised on kõik kehaosad — $word ei ole.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'Teised on kõik mööbliesemed — $word ei ole.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'Teised on kõik tööriistad — $word ei ole.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'Teised on kõik sõidukid — $word ei ole.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'Teised on kõik puud — $word ei ole.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'Teised on kõik spordialad — $word ei ole.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'Teised on kõik ilmanähtused — $word ei ole.';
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
  String get g94Circle => 'ring';

  @override
  String get g94Triangle => 'kolmnurk';

  @override
  String get g94Square => 'ruut';

  @override
  String get g94Pentagon => 'viisnurk';

  @override
  String get g94Star => 'täht';

  @override
  String get g94DescBlue => 'sinine';

  @override
  String get g94DescAmber => 'merevaigukarva';

  @override
  String get g94DescGreen => 'roheline';

  @override
  String get g94DescRed => 'punane';

  @override
  String get g94DescSolid => 'täidetud';

  @override
  String get g94DescOutlined => 'kontuuriga';

  @override
  String get g94DescLarge => 'suur';

  @override
  String get g94DescSmall => 'väike';

  @override
  String get g99Objective =>
      'Vanasõna iga täht on teisega asendatud. Selgita välja, mis on mis.';

  @override
  String get g99Rule1 =>
      'Iga täht tähistab üht teist tähte, läbivalt sama, ega kunagi iseennast.';

  @override
  String get g99Rule2 =>
      'Puuduta mõistatuses tähte ja siis tähte, mida see sinu arvates tähistab. Kõik koopiad muutuvad korraga.';

  @override
  String get g99Rule3 =>
      'Rohelised tähed on vihjed ja neid ei saa muuta. Kaks korda kasutatud täht muutub punaseks.';

  @override
  String get g99Rule4 => 'Parima aja saamiseks lahenda ilma vihjeteta.';

  @override
  String get g99Tip1 =>
      'Inglise keeles on ühetäheline sõna A või I. THE on levinuim kolmetäheline sõna.';

  @override
  String get g99Tip2 => 'Kõige sagedamini esinev täht on tihti E, T või A.';

  @override
  String get g99ClearLetters => 'Kustuta minu tähed';

  @override
  String g99CrackedIn(Object time) {
    return 'Lahtimurdmise aeg: $time';
  }

  @override
  String get g99NewCipher => 'Uus šiffer';

  @override
  String get g99AllPlacedWrong => 'Kõik tähed on paigas, aga mõni on vale.';

  @override
  String get g99RedTwice => 'Punane täht on kasutusel kahe erineva tähe kohta.';

  @override
  String get g99TapLetter => 'Puuduta mõistatuses tähte.';

  @override
  String g99PickFor(Object letter) {
    return 'Nüüd vali, mida $letter tähistab.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'Šifritäht $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'loetakse $letter';
  }

  @override
  String get g99Unknown => 'teadmata';

  @override
  String get g99Clue => 'vihje';

  @override
  String get g99UsedTwice => 'kaks korda';

  @override
  String get g21Objective =>
      'Täida kõik valged ruudud nii, et paremale ja alla kulgevad vastused sobiksid vihjetega.';

  @override
  String get g21Rule1 =>
      'Puuduta ruutu, et see valida; puuduta uuesti, et vahetada suunda.';

  @override
  String get g21Rule2 => 'Kirjuta alloleva klaviatuuriga.';

  @override
  String get g21Rule3 =>
      'Esile tõstetud vihje käib sõna kohta, mida praegu täidad.';

  @override
  String get g21Rule4 => 'Kontroll märgib valed tähed punasega.';

  @override
  String get g21Tip1 =>
      'Alusta vastustest, milles oled kindel; ristumised teevad ülejäänu.';

  @override
  String get g21Tip2 => 'Kindel ristuv täht välistab enamiku teisi variante.';

  @override
  String get g21ChoosePuzzle => 'Vali ristsõna';

  @override
  String get g21CheckLetters => 'Kontrolli tähti';

  @override
  String get g21RevealAnswer => 'Näita seda vastust';

  @override
  String g21PuzzleComplete(Object name) {
    return '„$name“ on lahendatud';
  }

  @override
  String get g21Across => 'Paremale';

  @override
  String get g21Down => 'Alla';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction — $clue';
  }

  @override
  String get g21Blocked => 'suletud';

  @override
  String g21ClueNumber(Object number) {
    return 'vihje $number';
  }

  @override
  String get g21Wrong => 'vale';

  @override
  String g21Key(Object letter) {
    return 'Klahv $letter';
  }

  @override
  String get settingsRate => 'Hinda Gamezi';

  @override
  String get settingsRateSubtitle => 'Jäta poes hinnang või arvustus.';

  @override
  String get storeCouldNotOpen => 'Poe lehte ei õnnestu praegu avada.';

  @override
  String get updateTitle => 'Uuendus saadaval';

  @override
  String get updateBody =>
      'Ilmunud on Gamezi uus versioon. Sinu tulemused ja edenemine jäävad alles.';

  @override
  String get updateNow => 'Uuenda kohe';

  @override
  String get updateLater => 'Hiljem';

  @override
  String get updateRequiredTitle => 'Uuendus on vajalik';

  @override
  String get updateRequiredBody =>
      'Seda Gamezi versiooni enam ei toetata. Edasi mängimiseks uuenda rakendust. Sinu tulemused ja edenemine jäävad alles.';
}
