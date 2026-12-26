// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline =>
      '100 logiikkapeliä. Valitse yksi ja riko ennätyksesi!';

  @override
  String get homeSearchHint => 'Etsi pelejä…';

  @override
  String get homeNoResults => 'Pelejä ei löytynyt.';

  @override
  String get homeCategoryAll => 'Kaikki';

  @override
  String get settingsTitle => 'Asetukset';

  @override
  String get settingsSectionLook => 'Ulkoasu';

  @override
  String get settingsColors => 'Värit';

  @override
  String get paletteNamePow => 'Pam';

  @override
  String get paletteNameJungle => 'Viidakko';

  @override
  String get paletteNamePopArt => 'Poptaide';

  @override
  String get settingsTheme => 'Teema';

  @override
  String get settingsThemeLight => 'Vaalea';

  @override
  String get settingsThemeDark => 'Tumma';

  @override
  String get settingsThemeSystem => 'Järjestelmä';

  @override
  String get settingsTextSize => 'Tekstin koko';

  @override
  String get settingsTextSizeStandard => 'Normaali';

  @override
  String get settingsTextSizeLarge => 'Suuri';

  @override
  String get settingsTextSizeLarger => 'Suurempi';

  @override
  String get settingsLanguage => 'Kieli';

  @override
  String get settingsLanguageDevice => 'Laitteen kieli';

  @override
  String get settingsSectionSound => 'Ääni ja värinä';

  @override
  String get settingsSounds => 'Äänet';

  @override
  String get settingsSoundsSubtitle =>
      'Sarjakuvamaiset ääniefektit siirroissa, voitoissa ja virheissä.';

  @override
  String get settingsVibration => 'Värinä';

  @override
  String get settingsVibrationSubtitle =>
      'Kevyt värähdys siirroissa, voitoissa ja virheissä.';

  @override
  String get settingsMotion => 'Liike';

  @override
  String get settingsMotionOff =>
      'Animaatiot ovat pois päältä laitteesi liikkeen vähennys -asetuksen mukaisesti.';

  @override
  String get settingsMotionOn =>
      'Pelit on animoitu. Voit poistaa animaatiot ottamalla liikkeen vähennyksen käyttöön laitteen asetuksista.';

  @override
  String get settingsSectionSupport => 'Tuki ja tiedot';

  @override
  String get settingsAbout => 'Tietoja';

  @override
  String get settingsLicenses => 'Lisenssit';

  @override
  String get settingsAboutBlurb =>
      '100 logiikkapeliä sarjakuvatyyliin piirrettyinä.';

  @override
  String get feedbackProblemTitle => 'Ilmoita ongelmasta';

  @override
  String get feedbackIdeaTitle => 'Ehdota uutta ominaisuutta';

  @override
  String get feedbackOtherTitle => 'Lähetä palautetta';

  @override
  String get feedbackProblemSubtitle => 'Jokin on rikki, väärin tai hämmentää';

  @override
  String get feedbackIdeaSubtitle => 'Idea, joka tekisi Gamezista hauskemman';

  @override
  String get feedbackOtherSubtitle =>
      'Mitä tahansa muuta, mitä haluat kertoa meille';

  @override
  String get feedbackProblemChip => 'Ongelma';

  @override
  String get feedbackIdeaChip => 'Idea';

  @override
  String get feedbackOtherChip => 'Palaute';

  @override
  String get feedbackCouldNotOpen =>
      'Sivustoa ei voitu avata. Kopioi viestisi ja liitä se osoitteessa ikompoz.com/contact.';

  @override
  String get feedbackCopiedPasteIt =>
      'Kopioitu. Liitä se osoitteessa ikompoz.com/contact.';

  @override
  String get feedbackCopyMessage => 'Kopioi viestini';

  @override
  String get feedbackContinue => 'Jatka: ikompoz.com';

  @override
  String get feedbackProblemIntro =>
      'Kerro, mikä meni vikaan. Luemme jokaisen ilmoituksen, ja selkeä kuvaus nopeuttaa korjausta.';

  @override
  String get feedbackIdeaIntro =>
      'Mikä tekisi Gamezista sinulle paremman? Luemme jokaisen idean, oli se uusi peli, uusi taso tai pieni muutos.';

  @override
  String get feedbackOtherIntro =>
      'Jotain, mistä pidät, jotain, mistä et pidä, tai jotain, minkä toivoisit olevan toisin. Luemme jokaisen viestin.';

  @override
  String get feedbackProblemHint =>
      'Mitä peliä pelasit, mitä tapahtui ja mitä odotit tapahtuvan?';

  @override
  String get feedbackIdeaHint =>
      'Mitä haluaisit pelata tai tehdä, mutta et vielä voi?';

  @override
  String get feedbackOtherHint => 'Viestisi';

  @override
  String feedbackMinLength(int count) {
    return 'Merkkejä on kirjoitettava vähintään $count.';
  }

  @override
  String get feedbackPrivacyNote =>
      'Viestisi avautuu verkkosivustollamme, jossa lisäät nimesi ja sähköpostiosoitteesi, jotta voimme vastata. Älä kirjoita henkilötietoja itse viestiin.';

  @override
  String get feedbackIncludeDetails => 'Liitä tekniset tiedot';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'Auttaa löytämään syyn nopeammin. Tiedoista ei voi tunnistaa sinua.';

  @override
  String get feedbackHideDetails => 'Piilota tiedot';

  @override
  String get feedbackSeeDetails => 'Katso, mitä lähetetään';

  @override
  String get feedbackProblemThanks =>
      'Ilmoituksesi on täytetty valmiiksi sivustollamme. Lisää siellä nimesi ja sähköpostiosoitteesi ja paina Lähetä. Luemme jokaisen ja korjaamme minkä voimme niin nopeasti kuin voimme.';

  @override
  String get feedbackIdeaThanks =>
      'Ideasi on täytetty valmiiksi sivustollamme. Lisää siellä nimesi ja sähköpostiosoitteesi ja paina Lähetä. Jokainen ehdotus luetaan ja otetaan huomioon, kun suunnittelemme seuraavaksi tehtävää.';

  @override
  String get feedbackOtherThanks =>
      'Viestisi on täytetty valmiiksi sivustollamme. Lisää siellä nimesi ja sähköpostiosoitteesi ja paina Lähetä — luemme jokaisen.';

  @override
  String get feedbackAlmostThere => 'Melkein valmis';

  @override
  String get feedbackYourReference => 'Viitenumerosi';

  @override
  String get feedbackReferenceNote =>
      'Se näkyy aiherivillä. Mainitse se, jos kirjoitat meille tästä viestistä.';

  @override
  String get commonCopy => 'Kopioi';

  @override
  String get commonCopied => 'Kopioitu';

  @override
  String get commonDone => 'Valmis';

  @override
  String get commonCancel => 'Peruuta';

  @override
  String get commonNewGame => 'Uusi peli';

  @override
  String get gameRestartTitle => 'Aloitetaanko uusi peli?';

  @override
  String get gameRestartBody => 'Nykyinen edistymisesi menetetään.';

  @override
  String get gameHowToPlay => 'Peliohjeet';

  @override
  String get gameNewGameTooltip => 'Uusi peli';

  @override
  String get gameNewPersonalBest => 'Uusi oma ennätys!';

  @override
  String get howToPlayObjective => 'Tavoite';

  @override
  String get howToPlayTips => 'Vinkit';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'Sudoku';

  @override
  String get game03Name => 'Miinaharava';

  @override
  String get game04Name => 'Matopeli';

  @override
  String get game05Name => 'Putoavat palikat';

  @override
  String get game06Name => '15-peli';

  @override
  String get game07Name => 'Neljän suora';

  @override
  String get game08Name => 'Nonogrammi';

  @override
  String get game09Name => 'Sana-arvaus';

  @override
  String get game10Name => 'Valot pois';

  @override
  String get game11Name => 'Koodinmurtaja';

  @override
  String get game12Name => 'Väritulva';

  @override
  String get game13Name => 'Värivirrat';

  @override
  String get game14Name => 'Sokoban';

  @override
  String get game15Name => 'Putket';

  @override
  String get game16Name => 'Värikaiku';

  @override
  String get game17Name => 'Muistipeli';

  @override
  String get game18Name => 'Laivanupotus';

  @override
  String get game19Name => 'Hirsipuu';

  @override
  String get game20Name => 'Sanaetsintä';

  @override
  String get game21Name => 'Miniristikko';

  @override
  String get game22Name => '8-peli';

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
  String get game28Name => 'Teltat';

  @override
  String get game29Name => 'Nonogrammiviipaleet';

  @override
  String get game30Name => 'Laskuhäkit';

  @override
  String get game31Name => 'Kirjainlaskut';

  @override
  String get game32Name => 'Taikaneliö';

  @override
  String get game33Name => 'Logiikkaportit';

  @override
  String get game34Name => 'Nim';

  @override
  String get game35Name => 'Pisteet ja laatikot';

  @override
  String get game36Name => 'Ristinolla';

  @override
  String get game37Name => 'Gomoku';

  @override
  String get game38Name => 'Reversi';

  @override
  String get game39Name => 'Shakkitehtävät';

  @override
  String get game40Name => 'Tammi';

  @override
  String get game41Name => 'Mahjong-pasianssi';

  @override
  String get game42Name => 'Klondike-pasianssi';

  @override
  String get game43Name => 'FreeCell';

  @override
  String get game44Name => 'Spider-pasianssi';

  @override
  String get game45Name => 'Mancala';

  @override
  String get game46Name => 'Hanoin tornit';

  @override
  String get game47Name => 'Labyrintti';

  @override
  String get game48Name => 'Lyhin reitti';

  @override
  String get game49Name => 'Sillat';

  @override
  String get game50Name => 'Binääripulma';

  @override
  String get game51Name => 'Einsteinin arvoitus';

  @override
  String get game52Name => 'Tähtitaistelu';

  @override
  String get game53Name => 'Lämpömittarit';

  @override
  String get game54Name => 'Binairo';

  @override
  String get game55Name => 'Pilvenpiirtäjät';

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
  String get game61Name => 'Galaksit';

  @override
  String get game62Name => 'Yin-Yang';

  @override
  String get game63Name => 'Dominosa';

  @override
  String get game64Name => 'Masyu';

  @override
  String get game65Name => 'Puro';

  @override
  String get game66Name => 'Mochikoro';

  @override
  String get game67Name => 'Shakashaka';

  @override
  String get game68Name => 'Palikkapulma';

  @override
  String get game69Name => 'Tangram';

  @override
  String get game70Name => 'Pentominot';

  @override
  String get game71Name => 'Värilajittelu';

  @override
  String get game72Name => 'Vesilajittelu';

  @override
  String get game73Name => 'Pallolajittelu';

  @override
  String get game74Name => 'Tappipasianssi';

  @override
  String get game75Name => 'Timanttitapit';

  @override
  String get game76Name => 'Liikenneruuhka';

  @override
  String get game77Name => 'Palikkapako';

  @override
  String get game78Name => 'Parkkikaaos';

  @override
  String get game79Name => 'Logiikkapalapeli';

  @override
  String get game80Name => 'Peililabyrintti';

  @override
  String get game81Name => 'Laserlaatikko';

  @override
  String get game82Name => 'Lukuristi';

  @override
  String get game83Name => 'Palapelisudoku';

  @override
  String get game84Name => 'Nuolisudoku';

  @override
  String get game85Name => 'Killer-sudoku';

  @override
  String get game86Name => 'N-daamit';

  @override
  String get game87Name => 'Ratsun kierros';

  @override
  String get game88Name => 'Kartanväritys';

  @override
  String get game89Name => 'Eulerin polku';

  @override
  String get game90Name => 'Kolmoset';

  @override
  String get game91Name => '24-peli';

  @override
  String get game92Name => 'Tavoiteluku';

  @override
  String get game93Name => 'Arvaa lukujono';

  @override
  String get game94Name => 'Mikä ei kuulu?';

  @override
  String get game95Name => 'Kuviolukko';

  @override
  String get game96Name => 'Mentaalirotaatio';

  @override
  String get game97Name => 'Stroop-haaste';

  @override
  String get game98Name => 'Reaktioaika';

  @override
  String get game99Name => 'Salakirjoitus';

  @override
  String get game100Name => 'Kallistuslabyrintti';

  @override
  String get categoryArcade => 'Arcade';

  @override
  String get categoryCard => 'Kortit';

  @override
  String get categoryChess => 'Shakki';

  @override
  String get categoryCognitive => 'Kognitio';

  @override
  String get categoryDeduction => 'Päättely';

  @override
  String get categoryFitting => 'Sovittelu';

  @override
  String get categoryGraph => 'Graafit';

  @override
  String get categoryJumping => 'Hyppely';

  @override
  String get categoryLogic => 'Logiikka';

  @override
  String get categoryMatching => 'Parit';

  @override
  String get categoryMath => 'Matikka';

  @override
  String get categoryMemory => 'Muisti';

  @override
  String get categoryNavigation => 'Suunnistus';

  @override
  String get categoryNumber => 'Numerot';

  @override
  String get categoryOptics => 'Optiikka';

  @override
  String get categoryPath => 'Polut';

  @override
  String get categoryPattern => 'Kuviot';

  @override
  String get categoryPuzzle => 'Pulmat';

  @override
  String get categoryRotation => 'Kääntely';

  @override
  String get categorySliding => 'Liu’utus';

  @override
  String get categorySorting => 'Lajittelu';

  @override
  String get categorySpatial => 'Avaruudelliset';

  @override
  String get categoryStrategy => 'Strategia';

  @override
  String get categoryToggle => 'Kytkimet';

  @override
  String get categoryTwoPlayer => 'Kaksinpeli';

  @override
  String get categoryWord => 'Sanat';

  @override
  String get game01Description => 'Yhdistä laattoja ja saavuta 2048.';

  @override
  String get game02Description =>
      'Täytä numerot 1–9 niin, ettei rivillä, sarakkeessa tai laatikossa ole toistoja.';

  @override
  String get game03Description => 'Avaa ruudut ja merkitse miinat.';

  @override
  String get game04Description => 'Syö ruokaa, kasva ja väistä itseäsi.';

  @override
  String get game05Description =>
      'Pinoa putoavia tetrominoja ja tyhjennä rivejä.';

  @override
  String get game06Description => 'Liu’uta laatat 1–15 järjestykseen.';

  @override
  String get game07Description => 'Pudota kiekkoja ja saa neljä peräkkäin.';

  @override
  String get game08Description =>
      'Täytä ruudut rivien ja sarakkeiden vihjeillä.';

  @override
  String get game09Description => 'Arvaa 5-kirjaiminen sana 6 yrityksellä.';

  @override
  String get game10Description => 'Sammuta kaikki valot kytkimillä.';

  @override
  String get game11Description => 'Arvaa salainen 4 värin koodi.';

  @override
  String get game12Description => 'Valtaa koko ruudukko värejä valitsemalla.';

  @override
  String get game13Description => 'Yhdistä väriparit ja täytä kaikki ruudut.';

  @override
  String get game14Description => 'Työnnä laatikot maaliruutuihin.';

  @override
  String get game15Description => 'Käännä putkia ja johda vesi joka laattaan.';

  @override
  String get game16Description => 'Toista pitenevä värisarja.';

  @override
  String get game17Description => 'Käännä kortteja ja löydä parit.';

  @override
  String get game18Description => 'Upota vihollisen laivasto.';

  @override
  String get game19Description => 'Arvaa sana ennen kuin ukko on hirressä.';

  @override
  String get game20Description => 'Etsi piilosanat kirjainruudukosta.';

  @override
  String get game21Description => 'Ratkaise 5×5-ristikko.';

  @override
  String get game22Description => 'Liu’uta 8 laattaa järjestykseen.';

  @override
  String get game23Description => 'Täytä jaksot niin, että summat täsmäävät.';

  @override
  String get game24Description => 'Tummenna ruutuja ja poista tuplaluvut.';

  @override
  String get game25Description => 'Jaa ruudukko saariksi ja mereksi.';

  @override
  String get game26Description =>
      'Piirrä yksi suljettu lenkki vihjeiden mukaan.';

  @override
  String get game27Description => 'Sytytä lamput ja valaise kaikki ruudut.';

  @override
  String get game28Description => 'Pystytä teltat puiden viereen erilleen.';

  @override
  String get game29Description => 'Kokoa muoto kolmen kaistalepulman avulla.';

  @override
  String get game30Description => 'Täytä ruudukko häkkien laskujen mukaan.';

  @override
  String get game31Description => 'Selvitä, mikä numero kukin kirjain on.';

  @override
  String get game32Description =>
      'Järjestä luvut niin, että summat ovat samat.';

  @override
  String get game33Description =>
      'Seuraa bittejä AND-, OR- ja NOT-porttien läpi.';

  @override
  String get game34Description => 'Poista esineitä taktisesti ja voita.';

  @override
  String get game35Description => 'Sulje laatikoita ja kerää pisteitä.';

  @override
  String get game36Description => 'Saa kolmen suora.';

  @override
  String get game37Description =>
      'Saa ensimmäisenä viiden suora 15×15-laudalla.';

  @override
  String get game38Description =>
      'Käännä vastustajan kiekkoja ja valtaa lauta.';

  @override
  String get game39Description =>
      'Ratkaise matti yhdellä ja kahdella siirrolla.';

  @override
  String get game40Description => 'Lyö kaikki vastustajan nappulat.';

  @override
  String get game41Description => 'Poista vapaat laattaparit.';

  @override
  String get game42Description => 'Kokoa neljä maata ässästä kuninkaaseen.';

  @override
  String get game43Description =>
      'Tyhjennä kortit neljän vapaan paikan avulla.';

  @override
  String get game44Description => 'Kokoa ja poista kokonaisia maajonoja.';

  @override
  String get game45Description => 'Kylvä kiviä ja täytä varastosi.';

  @override
  String get game46Description => 'Siirrä kiekkopino toiseen tappiin.';

  @override
  String get game47Description => 'Löydä tie satunnaisessa labyrintissa.';

  @override
  String get game48Description =>
      'Katso, miten BFS ja A* löytävät lyhimmän reitin.';

  @override
  String get game49Description => 'Yhdistä saaret oikealla siltamäärällä.';

  @override
  String get game50Description =>
      'Täytä 0:t ja 1:t tasapainossa ja ilman toistoa.';

  @override
  String get game51Description => 'Päättele vihjeistä, kenellä on kala.';

  @override
  String get game52Description =>
      'Kaksi tähteä riville, sarakkeeseen ja alueelle.';

  @override
  String get game53Description =>
      'Täytä mittarit rivien ja sarakkeiden mukaan.';

  @override
  String get game54Description => '6×6-binääripulma tasapainosäännöillä.';

  @override
  String get game55Description => 'Aseta korkeudet näkyvyysvihjeiden mukaan.';

  @override
  String get game56Description => 'Täytä numerot epäyhtälöiden mukaan.';

  @override
  String get game57Description =>
      'Sijoita peräkkäiset luvut, vinotkin naapurit.';

  @override
  String get game58Description => 'Sijoita peräkkäiset luvut vierekkäin.';

  @override
  String get game59Description => 'Häkkien laskut ilman numeroiden toistoa.';

  @override
  String get game60Description =>
      'Täytä alueet 1–N, ei samaa numeroa vierekkäin.';

  @override
  String get game61Description =>
      'Rajaa pisteiden ympärille symmetriset alueet.';

  @override
  String get game62Description => 'Väritä ruudut; kumpikin väri pysyy yhtenä.';

  @override
  String get game63Description =>
      'Löydä dominonappuloiden paikat lukuruudukosta.';

  @override
  String get game64Description =>
      'Piirrä lenkki valkoisten ja mustien ehdoilla.';

  @override
  String get game65Description => 'Tummenna ruutuja nurkkavihjeiden mukaan.';

  @override
  String get game66Description => 'Tummenna suorakulmiot, joissa on yksi luku.';

  @override
  String get game67Description => 'Aseta kolmioita ja muodosta suorakulmioita.';

  @override
  String get game68Description =>
      'Vedä palikoita ja täytä rivejä 10×10-ruudukossa.';

  @override
  String get game69Description => 'Täytä varjokuvio seitsemällä palalla.';

  @override
  String get game70Description => 'Pakkaa 12 pentominoa suorakulmioon.';

  @override
  String get game71Description =>
      'Kaada nestettä ja lajittele putket väreittäin.';

  @override
  String get game72Description => 'Lajittele neljän kerroksen värinesteputket.';

  @override
  String get game73Description =>
      'Siirrä palloja ja lajittele putket väreittäin.';

  @override
  String get game74Description => 'Hyppää tapeilla, kunnes keskelle jää yksi.';

  @override
  String get game75Description =>
      'Tappipasianssi timantinmuotoisella laudalla.';

  @override
  String get game76Description =>
      'Liu’uta autot ja vapauta punainen auto ruuhkasta.';

  @override
  String get game77Description => 'Liu’uta palikoita ja avaa tie ulos.';

  @override
  String get game78Description => 'Liu’uta autot ulos parkkipaikalta.';

  @override
  String get game79Description => 'Käännä palat niin, että reunat sopivat.';

  @override
  String get game80Description => 'Ohjaa lasersäde peileillä maaleihin.';

  @override
  String get game81Description => 'Päättele piilopeilit laserin reiteistä.';

  @override
  String get game82Description => 'Poista lukuja niin, että summat täsmäävät.';

  @override
  String get game83Description =>
      'Sudoku, jonka alueet ovat palapelin muotoisia.';

  @override
  String get game84Description =>
      'Sudoku, jossa nuolen numerot antavat ympyrän.';

  @override
  String get game85Description => 'Sudoku, jossa häkeillä on summat.';

  @override
  String get game86Description =>
      'Sijoita N daamia, jotka eivät uhkaa toisiaan.';

  @override
  String get game87Description => 'Käy ratsulla jokaisessa ruudussa kerran.';

  @override
  String get game88Description =>
      'Väritä kartta 4 värillä, ei samaa vierekkäin.';

  @override
  String get game89Description =>
      'Piirrä kaikki viivat kerran nostamatta kynää.';

  @override
  String get game90Description =>
      'Etsi 3 korttia: piirteet samat tai kaikki eri.';

  @override
  String get game91Description => 'Tee neljästä luvusta laskemalla 24.';

  @override
  String get game92Description =>
      'Yhdistä 6 lukua ja saavuta kolminumeroinen luku.';

  @override
  String get game93Description => 'Ennusta lukujonon seuraava luku.';

  @override
  String get game94Description => 'Napauta joukkoon kuulumatonta.';

  @override
  String get game95Description => 'Muista pistekuvio ja piirrä se uudelleen.';

  @override
  String get game96Description => 'Tunnista oikein käännetty muoto.';

  @override
  String get game97Description => 'Napauta musteen väri, älä lue sanaa.';

  @override
  String get game98Description => 'Napauta välähdystä mahdollisimman nopeasti.';

  @override
  String get game99Description => 'Pura korvaussalakirjoitetut lauseet.';

  @override
  String get game100Description =>
      'Vieritä pallo labyrintin läpi pyyhkäisemällä.';

  @override
  String get commonScore => 'Pisteet';

  @override
  String get commonBest => 'Ennätys';

  @override
  String get commonKeepPlaying => 'Jatka pelaamista';

  @override
  String get commonNoMovesLeft => 'Ei enää siirtoja';

  @override
  String commonFinalScore(Object score) {
    return 'Lopulliset pisteet: $score';
  }

  @override
  String get commonBoardSize => 'Laudan koko';

  @override
  String get commonDifficulty => 'Vaikeustaso';

  @override
  String get commonEasy => 'Helppo';

  @override
  String get commonMedium => 'Keski';

  @override
  String get commonHard => 'Vaikea';

  @override
  String get commonTime => 'Aika';

  @override
  String get commonMoves => 'Siirrot';

  @override
  String get commonLevel => 'Taso';

  @override
  String get commonPause => 'Tauko';

  @override
  String get commonPlay => 'Pelaa';

  @override
  String get commonStart => 'Aloita';

  @override
  String get commonGameOver => 'Peli ohi';

  @override
  String get commonYouWin => 'Voitit!';

  @override
  String get commonDrawBoardFull => 'Tasapeli — lauta on täynnä';

  @override
  String commonCellAt(Object row, Object col) {
    return 'Rivi $row, sarake $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'tyhjä';

  @override
  String commonSolvedInTime(Object time) {
    return 'Ratkaisuaika: $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ratkaistu $count siirrolla',
      one: 'Ratkaistu $count siirrolla',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'Näytä vihje';

  @override
  String get commonRetryPuzzle => 'Yritä tätä pulmaa uudelleen';

  @override
  String get commonErase => 'Pyyhi';

  @override
  String get commonDelete => 'Poista';

  @override
  String get commonYou => 'Sinä';

  @override
  String get commonAi => 'AI';

  @override
  String get commonAiDifficulty => 'Tekoälyn taso';

  @override
  String get commonAiThinking => 'Tekoäly miettii…';

  @override
  String get commonTapNewGame => 'Pelaa uudelleen napauttamalla Uusi peli.';

  @override
  String get commonMistakes => 'Virheet';

  @override
  String get commonSolved => 'Ratkaistu';

  @override
  String get commonStreak => 'Putki';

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
    return '$size×$size — helpompi';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — vaikeampi';
  }

  @override
  String get g01Objective =>
      'Yhdistele laattoja, kunnes saat laatan, jonka arvo on 2048.';

  @override
  String get g01Rule1 =>
      'Pyyhkäise (tai käytä nuolinäppäimiä), niin kaikki laatat liukuvat yhteen suuntaan.';

  @override
  String get g01Rule2 =>
      'Kaksi samanlukuista laattaa yhdistyy yhdeksi kaksinkertaiseksi laataksi.';

  @override
  String get g01Rule3 =>
      'Jokaisen lautaa muuttavan siirron jälkeen ilmestyy uusi 2 tai 4.';

  @override
  String get g01Rule4 =>
      'Peli päättyy, kun lauta on täynnä eikä mitään voi enää yhdistää.';

  @override
  String get g01Tip1 =>
      'Pidä suurin laatta nurkassa ja rakenna riviä sitä kohti.';

  @override
  String get g01Tip2 =>
      'Vältä pyyhkäisyä suuntaan, joka siirtäisi suurimman laatan pois paikaltaan.';

  @override
  String g01Reached(Object tile) {
    return 'Saavutit luvun $tile!';
  }

  @override
  String get g01KeepGoing => 'Jatka ja kerää lisää pisteitä.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size, tavoite $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size, tavoite $target — vaikeampi';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size, tavoite $target — väljempi';
  }

  @override
  String get g01Footer => 'Siirrä laattoja pyyhkäisemällä.';

  @override
  String get g02Objective =>
      'Täytä tyhjät ruudut niin, että jokaisella rivillä, sarakkeessa ja 3×3-laatikossa on numerot 1–9 täsmälleen kerran.';

  @override
  String get g02Rule1 =>
      'Valitse ruutu napauttamalla ja täytä se napauttamalla numeroa.';

  @override
  String get g02Rule2 =>
      'Tyhjennä ruutu napauttamalla samaa numeroa uudelleen tai käyttämällä pyyhintänäppäintä.';

  @override
  String get g02Rule3 =>
      'Alkuperäiset numerot näkyvät lihavoituina, eikä niitä voi muuttaa.';

  @override
  String get g02Rule4 =>
      'Toistuvat numerot korostetaan, joten virheet on helppo huomata.';

  @override
  String get g02Tip1 =>
      'Etsi rivejä, sarakkeita tai laatikoita, joissa on jo kahdeksan numeroa.';

  @override
  String get g02Tip2 =>
      'Jos jäät jumiin, käytä vihje — se täyttää yhden ruudun oikein.';

  @override
  String get g02RevealCell => 'Paljasta yksi ruutu';

  @override
  String g02CellsLeft(Object count) {
    return '$count jäljellä';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count vihjettä käytetty — ennätykseen tarvitaan ratkaisu ilman vihjeitä.',
      one:
          '$count vihje käytetty — ennätykseen tarvitaan ratkaisu ilman vihjeitä.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => 'Avaa kaikki ruudut, joissa ei ole miinaa.';

  @override
  String get g03Rule1 =>
      'Avaa ruutu napauttamalla. Ensimmäinen napautus on aina turvallinen.';

  @override
  String get g03Rule2 => 'Numero kertoo, kuinka monta miinaa koskettaa ruutua.';

  @override
  String get g03Rule3 =>
      'Merkitse epäilty miina lipulla painamalla ruutua pitkään.';

  @override
  String get g03Rule4 =>
      'Kun numeron kaikki miinat on liputettu, avaa loput viereiset ruudut napauttamalla numeroa.';

  @override
  String get g03Rule5 => 'Jos avaat miinan, erä päättyy.';

  @override
  String get g03Tip1 =>
      'Aloita keskeltä — ensimmäinen napautus avaa aina kokonaisen alueen.';

  @override
  String get g03Tip2 =>
      'Jos ”1” koskettaa täsmälleen yhtä avaamatonta ruutua, siinä ruudussa on miina.';

  @override
  String g03ClearedIn(Object time) {
    return 'Raivausaika: $time';
  }

  @override
  String get g03HitMine => 'Osuit miinaan';

  @override
  String get g03MinesShown => 'Jäljelle jääneet miinat näkyvät punaisina.';

  @override
  String get g03Mines => 'Miinat';

  @override
  String get g03Reveal => 'Avaa';

  @override
  String get g03Flag => 'Liputa';

  @override
  String get g03Flagged => 'liputettu';

  @override
  String get g03Hidden => 'avaamaton';

  @override
  String get g03Mine => 'miina';

  @override
  String get g04Objective => 'Syö mahdollisimman paljon ruokaa törmäämättä.';

  @override
  String get g04Rule1 => 'Ohjaa matoa pyyhkäisemällä tai nuolinäppäimillä.';

  @override
  String get g04Rule2 =>
      'Jokainen ruokapala antaa 10 pistettä ja pidentää matoa.';

  @override
  String get g04Rule3 => 'Mato nopeutuu kasvaessaan.';

  @override
  String get g04Rule4 => 'Törmäys seinään tai omaan vartaloon päättää pelin.';

  @override
  String get g04Tip1 =>
      'Omaa häntää voi seurata turvallisesti — se väistyy tieltä.';

  @override
  String get g04Tip2 => 'Pysy aluksi reunoilla ja jätä keskusta vapaaksi.';

  @override
  String get g04Perfect => 'Täydellinen suoritus — täytit koko laudan!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'Pituus $length · Pisteet $score';
  }

  @override
  String get g04Length => 'Pituus';

  @override
  String get g04FooterRunning => 'Ohjaa pyyhkäisemällä.';

  @override
  String get g04FooterIdle => 'Aloita pyyhkäisemällä tai painamalla Pelaa.';

  @override
  String get g05Objective =>
      'Tyhjennä mahdollisimman monta riviä ennen kuin pino yltää ylös asti.';

  @override
  String get g05Rule1 =>
      'Siirrä putoavaa palaa pyyhkäisemällä vasemmalle tai oikealle ja käännä sitä napauttamalla.';

  @override
  String get g05Rule2 => 'Pudota pala heti alas pyyhkäisemällä alaspäin.';

  @override
  String get g05Rule3 => 'Täytä koko rivi, niin se katoaa ja saat pisteitä.';

  @override
  String get g05Rule4 =>
      'Usean rivin tyhjentäminen kerralla antaa paljon enemmän pisteitä.';

  @override
  String get g05Rule5 =>
      'Joka kymmenes rivi nostaa tasoa, ja palat putoavat nopeammin.';

  @override
  String get g05Tip1 => 'Haalea ääriviiva näyttää, mihin pala laskeutuu.';

  @override
  String get g05Tip2 =>
      'Laita talteen pala, jota et vielä voi sijoittaa, ja ota se käyttöön myöhemmin.';

  @override
  String get g05Tip3 =>
      'Pidä yksi sarake auki pitkälle palalle, niin saat neljä riviä kerralla.';

  @override
  String get g05Lines => 'Rivit';

  @override
  String get g05ToppedOut => 'Pino ylsi ylös asti';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return 'Rivit: $lines · Taso: $level';
  }

  @override
  String get g05FieldRunning =>
      'Pelikenttä. Käännä napauttamalla; siirrä tai pudota pyyhkäisemällä.';

  @override
  String get g05FieldIdle => 'Pelikenttä. Aloita napauttamalla.';

  @override
  String get g05Hold => 'Talteen';

  @override
  String get g05Next => 'Seuraava';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: tyhjä';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: pala $piece';
  }

  @override
  String get g05MoveLeft => 'Siirrä vasemmalle';

  @override
  String get g05Rotate => 'Käännä';

  @override
  String get g05HardDrop => 'Pudota heti';

  @override
  String get g05MoveRight => 'Siirrä oikealle';

  @override
  String get g06Objective =>
      'Liu’uta laatat järjestykseen 1–15 niin, että tyhjä paikka on viimeisenä.';

  @override
  String get g06Rule1 =>
      'Napauta mitä tahansa laattaa, joka on samalla rivillä tai samassa sarakkeessa kuin tyhjä paikka.';

  @override
  String get g06Rule2 =>
      'Kaikki laatan ja tyhjän paikan väliset laatat liukuvat kerralla.';

  @override
  String get g06Rule3 => 'Oikealla paikallaan olevat laatat korostetaan.';

  @override
  String get g06Tip1 =>
      'Ratkaise ensin ylärivi, sitten vasen sarake, ja etene sisäänpäin.';

  @override
  String get g06Tip2 => 'Jokainen jaettu lauta on varmasti ratkaistavissa.';

  @override
  String get g06Placed => 'Paikallaan';

  @override
  String get g06Footer => 'Liu’uta kohollaan olevaa laattaa napauttamalla.';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return 'Laatta $value, rivi $row, sarake $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return 'Laatta $value, rivi $row, sarake $col, voi siirtää';
  }

  @override
  String get g07Objective =>
      'Saa neljä kiekkoasi suoraan riviin ennen tekoälyä.';

  @override
  String get g07Rule1 => 'Pudota kiekko sarakkeeseen napauttamalla sitä.';

  @override
  String get g07Rule2 => 'Kiekot pinoutuvat alhaalta ylöspäin.';

  @override
  String get g07Rule3 => 'Neljän suora voittaa — vaakaan, pystyyn tai vinoon.';

  @override
  String get g07Rule4 => 'Jos lauta täyttyy ilman suoraa, tulee tasapeli.';

  @override
  String get g07Tip1 => 'Keskisarake kuuluu useimpiin voittoriveihin.';

  @override
  String get g07Tip2 =>
      'Etsi siirtoa, joka antaa sinulle kaksi uhkaa yhtä aikaa.';

  @override
  String get g07FourInRow => 'Neljän suora.';

  @override
  String get g07AiWins => 'Tekoäly voitti';

  @override
  String get g07TryCentre => 'Kokeile ensi kerralla keskisaraketta.';

  @override
  String get g07YourTurn =>
      'Sinun vuorosi — pudota kiekko napauttamalla saraketta.';

  @override
  String g07ColumnDrop(Object col) {
    return 'Sarake $col, pudota napauttamalla';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'Sarake $col, täynnä';
  }

  @override
  String get g08Objective => 'Täytä ruudut, joista piilokuva muodostuu.';

  @override
  String get g08Rule1 =>
      'Rivin tai sarakkeen vieressä olevat luvut kertovat täytettyjen ruutujen jaksot järjestyksessä.';

  @override
  String get g08Rule2 =>
      'Vihje ”3 1” tarkoittaa: kolme täytettyä, vähintään yksi väli ja sitten yksi täytetty.';

  @override
  String get g08Rule3 =>
      'Täytä ruutu napauttamalla; tyhjennä napauttamalla uudelleen.';

  @override
  String get g08Rule4 =>
      'Merkitse rastitilassa ruudut, joiden tiedät olevan tyhjiä.';

  @override
  String get g08Rule5 => 'Vihje himmenee, kun rivi vastaa sitä.';

  @override
  String get g08Tip1 =>
      'Aloita pisimmistä vihjeistä — niillä on vähiten mahdollisia paikkoja.';

  @override
  String get g08Tip2 =>
      'Jokaisen pulman voi ratkaista päättelemällä; arvata ei tarvitse koskaan.';

  @override
  String get g08ClearMarks => 'Tyhjennä merkinnät';

  @override
  String get g08Left => 'Jäljellä';

  @override
  String get g08Complete => 'Kuva valmis!';

  @override
  String get g08NoMistakes => 'Ratkaistu ilman ainuttakaan virhettä.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count virhettä matkan varrella.',
      one: '$count virhe matkan varrella.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'Täytä';

  @override
  String get g08Cross => 'Rasti';

  @override
  String get g08Filled => 'täytetty';

  @override
  String get g08Crossed => 'rastittu yli';

  @override
  String get g09Objective =>
      'Arvaa piilotettu viisikirjaiminen sana kuudella yrityksellä.';

  @override
  String get g09Rule1 =>
      'Kirjoita viisikirjaiminen sana ja lähetä se painamalla Enter.';

  @override
  String get g09Rule2 =>
      'Vihreä laatta tarkoittaa, että kirjain on oikein ja oikealla paikalla.';

  @override
  String get g09Rule3 =>
      'Keltainen laatta tarkoittaa, että kirjain on sanassa mutta muualla.';

  @override
  String get g09Rule4 =>
      'Harmaa laatta tarkoittaa, että kirjain ei ole sanassa lainkaan.';

  @override
  String get g09Rule5 =>
      'Näppäimistö värittyy sitä mukaa kuin opit, mitä kustakin kirjaimesta tiedetään.';

  @override
  String get g09Rule6 =>
      'Vaikea tila (liekki, ennen ensimmäistä arvausta): kaikkia saamiasi vihjeitä on käytettävä — vihreät kirjaimet pysyvät paikoillaan ja keltaisten on oltava mukana.';

  @override
  String get g09Tip1 =>
      'Aloita sanalla, jossa on paljon vokaaleja ja yleisiä konsonantteja.';

  @override
  String get g09Tip2 =>
      'Toistuva kirjain saa vain niin monta merkintää kuin vastauksessa on sitä kirjainta.';

  @override
  String get g09HardOn => 'Vaikea tila: saadut vihjeet on käytettävä';

  @override
  String get g09HardOff => 'Vaikea tila pois';

  @override
  String get g09TooShort => 'Liian vähän kirjaimia';

  @override
  String get g09NotAWord => 'Sana ei ole sanalistalla';

  @override
  String get g09RoundOver => 'Erä on päättynyt';

  @override
  String get g09UseHints => 'Käytä vihjeet';

  @override
  String g09MustPlace(Object position, Object letter) {
    return 'Kohdassa $position on oltava $letter.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'Arvauksessa on oltava kirjain $letter.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ratkaistu $count yrityksellä',
      one: 'Ratkaistu $count yrityksellä',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'Putki: $count';
  }

  @override
  String get g09NextWord => 'Seuraava sana';

  @override
  String g09WordWas(Object word) {
    return 'Sana oli $word';
  }

  @override
  String get g09StreakReset => 'Putkesi nollautui.';

  @override
  String get g09TryAnother => 'Uusi yritys';

  @override
  String get g09HardModeOnTooltip => 'Vaikea tila on päällä';

  @override
  String get g09HardModeTooltip => 'Vaikea tila (ennen ensimmäistä arvausta)';

  @override
  String get g09Tries => 'Yritykset';

  @override
  String get g09Correct => 'oikein';

  @override
  String get g09WrongPlace => 'väärä paikka';

  @override
  String get g09NotInWord => 'ei ole sanassa';

  @override
  String get g09NotSubmitted => 'ei lähetetty';

  @override
  String get g09Enter => 'ENTER';

  @override
  String get g10Objective => 'Sammuta kaikki valot.';

  @override
  String get g10Rule1 =>
      'Valon napauttaminen vaihtaa sen ja neljän viereisen valon tilan.';

  @override
  String get g10Rule2 => 'Vinottain olevat naapurit eivät muutu.';

  @override
  String get g10Rule3 => 'Saman valon painaminen kahdesti kumoaa itsensä.';

  @override
  String get g10Rule4 => 'Jokaisen jaetun pulman voi ratkaista.';

  @override
  String get g10Tip1 =>
      'Etene ylhäältä alas: tyhjennä ylärivi ja käytä sitten sen alla olevaa riviä.';

  @override
  String get g10Tip2 =>
      'Järjestyksellä ei ole väliä — vain sillä, mitä valoja painat ja kuinka monta kertaa.';

  @override
  String get g10Lit => 'Päällä';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kaikki valot sammutettu $count siirrolla',
      one: 'Kaikki valot sammutettu $count siirrolla',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'Napauta valoa: se ja sen naapurit vaihtuvat.';

  @override
  String get g10On => 'päällä';

  @override
  String get g10Off => 'pois';

  @override
  String get commonColorBlue => 'Sininen';

  @override
  String get commonColorYellow => 'Keltainen';

  @override
  String get commonColorGreen => 'Vihreä';

  @override
  String get commonColorRed => 'Punainen';

  @override
  String get commonColorPurple => 'Violetti';

  @override
  String get commonColorCyan => 'Syaani';

  @override
  String get commonColorPink => 'Pinkki';

  @override
  String get commonColorOrange => 'Oranssi';

  @override
  String get commonColorLime => 'Limetti';

  @override
  String get commonColorNavy => 'Laivastonsini';

  @override
  String get commonNormal => 'Normaali';

  @override
  String get commonUndo => 'Kumoa';

  @override
  String get commonRestart => 'Alusta';

  @override
  String get commonNewPuzzle => 'Uusi pulma';

  @override
  String get commonNextPuzzle => 'Seuraava pulma';

  @override
  String get commonNextLevel => 'Seuraava taso';

  @override
  String get commonPlayAgain => 'Pelaa uudelleen';

  @override
  String get commonChooseLevel => 'Valitse taso';

  @override
  String get commonPairs => 'Parit';

  @override
  String get commonFound => 'Löydetty';

  @override
  String get commonWins => 'Voitot';

  @override
  String commonBestTime(Object time) {
    return 'Paras aika: $time';
  }

  @override
  String get commonOutOfMoves => 'Siirrot loppuivat';

  @override
  String get commonDirUp => 'ylös';

  @override
  String get commonDirDown => 'alas';

  @override
  String get commonDirLeft => 'vasemmalle';

  @override
  String get commonDirRight => 'oikealle';

  @override
  String get g11Objective =>
      'Selvitä piilotettu neljän värin koodi kymmenellä arvauksella.';

  @override
  String get g11Rule1 =>
      'Valitse paikka napauttamalla ja sijoita siihen väri napauttamalla.';

  @override
  String get g11Rule2 => 'Lähetä arvaus, kun kaikki neljä paikkaa on täytetty.';

  @override
  String get g11Rule3 =>
      'Täysi nasta tarkoittaa, että väri on oikea ja oikealla paikalla.';

  @override
  String get g11Rule4 =>
      'Ontto nasta tarkoittaa, että väri on oikea mutta väärällä paikalla.';

  @override
  String get g11Rule5 =>
      'Nastojen sijainti ei kerro, mitä paikkaa ne koskevat.';

  @override
  String get g11Tip1 =>
      'Testaa ensin, mitkä värit ylipäätään ovat mukana, ja sijoita ne sitten.';

  @override
  String get g11Tip2 =>
      'Vihje täyttää arvauksen, joka sopii kaikkeen jo tietämääsi.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · värejä $colors';
  }

  @override
  String get g11SuggestGuess => 'Ehdota arvausta';

  @override
  String get g11Tries => 'Yritykset';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Murrettu $count arvauksella',
      one: 'Murrettu $count arvauksella',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'Arvaukset loppuivat';

  @override
  String g11CodeWas(Object code) {
    return 'Koodi oli $code.';
  }

  @override
  String get g11EmptySlot => 'Tyhjä paikka';

  @override
  String get g11FilledSlot => 'Täytetty paikka';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return 'oikein $exact, väärällä paikalla $misplaced';
  }

  @override
  String get g11Submit => 'Lähetä arvaus';

  @override
  String get g12Objective =>
      'Täytä koko lauta yhdellä värillä ennen kuin siirrot loppuvat.';

  @override
  String get g12Rule1 => 'Alueesi alkaa vasemmasta yläkulmasta.';

  @override
  String get g12Rule2 =>
      'Valitse väri, niin koko alueesi vaihtuu sen väriseksi.';

  @override
  String get g12Rule3 =>
      'Kaikki aluettasi koskettavat samanväriset ruudut liittyvät siihen.';

  @override
  String get g12Rule4 =>
      'Ruudut yhdistyvät vain ylös, alas, vasemmalle ja oikealle — eivät koskaan vinottain.';

  @override
  String get g12Tip1 =>
      'Jokainen värinappi näyttää, kuinka monta ruutua sillä saisit.';

  @override
  String get g12Tip2 =>
      'Suurin välitön hyöty ei aina ole pitkällä tähtäimellä paras siirto.';

  @override
  String get g12PlayBestMove => 'Pelaa paras siirto';

  @override
  String get g12Claimed => 'Vallattu';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Täytetty $count siirrolla',
      one: 'Täytetty $count siirrolla',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return 'Siirtoja yli: $count.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return '$percent % vallattu.';
  }

  @override
  String get g12CurrentColour => 'Nykyinen väri';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tuo $count ruutua',
      one: 'Tuo $count ruudun',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective =>
      'Yhdistä jokainen samanvärinen pistepari ja täytä kaikki ruudut.';

  @override
  String get g13Rule1 => 'Piirrä putki vetämällä pisteestä sen pariin.';

  @override
  String get g13Rule2 =>
      'Putket eivät saa risteytyä — toisen putken yli piirtäminen katkaisee sen.';

  @override
  String get g13Rule3 =>
      'Kumoa osa putkesta vetämällä takaisinpäin sitä pitkin.';

  @override
  String get g13Rule4 =>
      'Pulma on ratkaistu vasta, kun jokainen ruutu on peitetty.';

  @override
  String get g13Tip1 =>
      'Aloita nurkissa ja reunoilla olevista pisteistä — niillä on vähemmän reittejä.';

  @override
  String get g13Tip2 =>
      'Jos ruutuun pääsee vain yhdellä värillä, sen värin on kuljettava sen kautta.';

  @override
  String get g13ClearAll => 'Tyhjennä kaikki putket';

  @override
  String get g13Filled => 'Täytetty';

  @override
  String get g13Won => 'Kaikki putket yhdistetty';

  @override
  String g13WonDetail(Object count) {
    return 'Lauta täytetty. Värejä: $count.';
  }

  @override
  String get g13Hint => 'Vedä pisteestä sen pariin.';

  @override
  String get g14Objective =>
      'Työnnä jokainen laatikko merkittyyn maaliruutuun.';

  @override
  String get g14Rule1 => 'Kävele pyyhkäisemällä tai nuolinäppäimillä.';

  @override
  String get g14Rule2 => 'Kun kävelet laatikkoa päin, se siirtyy yhden ruudun.';

  @override
  String get g14Rule3 =>
      'Voit vain työntää — et koskaan vetää — ja vain yhtä laatikkoa kerrallaan.';

  @override
  String get g14Rule4 =>
      'Laatikkoa, jolla on seinä kahdella vierekkäisellä sivulla, ei voi enää liikuttaa.';

  @override
  String get g14Tip1 =>
      'Nurkkaan työnnetty laatikko jää jumiin; peli varoittaa sinua.';

  @override
  String get g14Tip2 =>
      'Kumoa vapaasti — etukäteen suunnittelu voittaa arvailun.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Taso läpäisty $count siirrolla',
      one: 'Taso läpäisty $count siirrolla',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count työntöä.',
      one: '$count työntö.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'Laatikko on jumissa nurkassa';

  @override
  String get g14StuckDetail => 'Kumoa tai aloita taso alusta.';

  @override
  String get g14Boxes => 'Laatikot';

  @override
  String get g14Done => 'Valmiit';

  @override
  String get g14Wall => 'seinä';

  @override
  String get g14You => 'sinä';

  @override
  String get g14YouOnGoal => 'sinä maaliruudussa';

  @override
  String get g14Box => 'laatikko';

  @override
  String get g14BoxOnGoal => 'laatikko maalissa';

  @override
  String get g14Goal => 'maali';

  @override
  String get g14Floor => 'lattia';

  @override
  String get g14LevelFirstSteps => 'Ensiaskeleet';

  @override
  String get g14LevelTwoBoxes => 'Kaksi laatikkoa';

  @override
  String get g14LevelCornerStore => 'Lähikauppa';

  @override
  String get g14LevelSideBySide => 'Rinnakkain';

  @override
  String get g14LevelCorridor => 'Käytävä';

  @override
  String get g14LevelCrossing => 'Risteys';

  @override
  String get g14LevelThreeInARow => 'Kolme rivissä';

  @override
  String get g14LevelAroundTheBlock => 'Korttelin ympäri';

  @override
  String get g14LevelPantry => 'Ruokakomero';

  @override
  String get g14LevelZigZag => 'Siksak';

  @override
  String get g14LevelFourCorners => 'Neljä nurkkaa';

  @override
  String get g14LevelWarehouse => 'Varasto';

  @override
  String get g15Objective =>
      'Käännä putkia niin, että jokainen laatta on yhteydessä lähteeseen.';

  @override
  String get g15Rule1 =>
      'Käännä laattaa neljänneskierros myötäpäivään napauttamalla.';

  @override
  String get g15Rule2 => 'Vesi virtaa vasemmasta yläkulmasta.';

  @override
  String get g15Rule3 =>
      'Täyttyneet putket korostetaan; kuivat pysyvät himmeinä.';

  @override
  String get g15Rule4 =>
      'Pulma on ratkaistu, kun vesi yltää jokaiseen laattaan eikä yhtään putkea jää auki.';

  @override
  String get g15Tip1 =>
      'Etene lähteestä ulospäin — vettä saava laatta on valmis.';

  @override
  String get g15Tip2 =>
      'Nurkka- ja reunalaatoilla on vähemmän mahdollisia asentoja.';

  @override
  String get g15FixTile => 'Korjaa yksi laatta';

  @override
  String get g15Turns => 'Käännöt';

  @override
  String get g15Fed => 'Vesi yltää';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Verkko valmis $count käännöllä',
      one: 'Verkko valmis $count käännöllä',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'Käännä laattaa napauttamalla.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'auki $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'lähde, auki $sides, $state';
  }

  @override
  String get g15Flowing => 'vettä';

  @override
  String get g15Dry => 'kuiva';

  @override
  String get g16Objective =>
      'Toista värisarja. Se pitenee yhdellä joka erässä.';

  @override
  String get g16Rule1 => 'Katso, missä järjestyksessä näppäimet syttyvät.';

  @override
  String get g16Rule2 => 'Napauta ne samassa järjestyksessä.';

  @override
  String get g16Rule3 => 'Yksi väärä näppäin päättää pelin.';

  @override
  String get g16Rule4 => 'Sarja nopeutuu viiden erän välein.';

  @override
  String get g16Tip1 =>
      'Sano värit ääneen — äänet on helpompi muistaa kuin näkymät.';

  @override
  String get g16Tip2 =>
      'Pilko pitkät sarjat pareiksi sen sijaan, että opettelet listaa.';

  @override
  String get g16PressStart => 'Aloita painamalla Aloita';

  @override
  String get g16Watch => 'Katso sarjaa…';

  @override
  String g16YourTurn(Object count) {
    return 'Sinun vuorosi — $count jäljellä';
  }

  @override
  String g16Reached(Object level) {
    return 'Pääsit tasolle $level';
  }

  @override
  String g16Lit(Object color) {
    return '$color, palaa';
  }

  @override
  String get g17Objective =>
      'Löydä kaikki parit mahdollisimman vähillä siirroilla.';

  @override
  String get g17Rule1 => 'Käännä kortti näkyviin napauttamalla.';

  @override
  String get g17Rule2 =>
      'Käännä kaksi korttia: jos ne ovat pari, ne jäävät näkyviin.';

  @override
  String get g17Rule3 => 'Jos ne eivät ole pari, molemmat kääntyvät takaisin.';

  @override
  String get g17Rule4 => 'Yksi siirto on kahden kortin kääntäminen.';

  @override
  String get g17Tip1 =>
      'Käy läpi nurkka kerrallaan — paikka muistuu mieleen helpommin kuin kuvio.';

  @override
  String get g17Tip2 =>
      'Kun käännät uuden kortin, nimeä mielessäsi mikä se on ja missä se on.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kaikki parit löydetty $count siirrolla · $time',
      one: 'Kaikki parit löydetty $count siirrolla · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'Uusi jako';

  @override
  String get g17Hint => 'Etsi pari napauttamalla kahta korttia.';

  @override
  String get g17Matched => 'löydetty';

  @override
  String get g17FaceUp => 'näkyvissä';

  @override
  String get g17FaceDown => 'kuva alaspäin';

  @override
  String g17Card(Object number, Object state) {
    return 'Kortti $number, $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return 'Kortti $number, $state, kuvio $symbol';
  }

  @override
  String get g18Objective =>
      'Upota kaikki viisi vihollisen laivaa ennen kuin tietokone upottaa omasi.';

  @override
  String get g18Rule1 => 'Ammu napauttamalla ruutua vihollisen ruudukossa.';

  @override
  String get g18Rule2 => 'Punainen ruutu on osuma, vaalea piste huti.';

  @override
  String get g18Rule3 => 'Laivojen pituudet ovat 5, 4, 3, 3 ja 2 ruutua.';

  @override
  String get g18Rule4 =>
      'Tietokone ampuu takaisin jokaisen laukauksesi jälkeen. Valitse sen tarkkuus valikosta: Helppo ampuu satunnaisesti, Normaali etsii osuman ympäriltä, Vaikea tähtää sinne, missä laivasi voivat vielä olla.';

  @override
  String get g18Tip1 =>
      'Käy ruudukko läpi vinona ristikkona — yksikään laiva ei voi piiloutua siltä.';

  @override
  String get g18Tip2 =>
      'Kun osut, etene riviä ja saraketta pitkin ja etsi loput.';

  @override
  String get g18FirstShot => 'Ammu ensimmäinen laukaus.';

  @override
  String get g18YouSank => 'Upotit vihollisen laivan!';

  @override
  String get g18Hit => 'Suora osuma!';

  @override
  String get g18Miss => 'Ohi meni.';

  @override
  String g18TheySank(Object event) {
    return '$event Yksi laivasi upposi.';
  }

  @override
  String get g18Opponent => 'Vastustaja';

  @override
  String get g18AiEasy => 'Helppo — ampuu arpoen';

  @override
  String get g18AiNormal => 'Normaali — jahtaa osuman jälkeen';

  @override
  String get g18AiHard => 'Vaikea — tähtää laivojen paikkoihin';

  @override
  String get g18Shots => 'Ammukset';

  @override
  String get g18Enemy => 'Vihu';

  @override
  String get g18Yours => 'Omat';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vihollisen laivasto tuhottu $count laukauksella',
      one: 'Vihollisen laivasto tuhottu $count laukauksella',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'Laivastosi upotettiin';

  @override
  String get g18NewBattle => 'Uusi taistelu';

  @override
  String get g18EnemyWaters => 'Vihollisen vedet';

  @override
  String get g18TapToFire => 'Ammu napauttamalla';

  @override
  String get g18YourFleet => 'Sinun laivasi';

  @override
  String get g18IncomingFire => 'Vihollisen tuli';

  @override
  String get g18HitCell => 'osuma';

  @override
  String g18HitSunk(Object ship) {
    return 'osuma, upotettu: $ship';
  }

  @override
  String get g18MissCell => 'huti';

  @override
  String get g18Unknown => 'tuntematon';

  @override
  String get g18Carrier => 'Lentotukialus';

  @override
  String get g18Battleship => 'Taistelulaiva';

  @override
  String get g18Cruiser => 'Risteilijä';

  @override
  String get g18Submarine => 'Sukellusvene';

  @override
  String get g18Destroyer => 'Hävittäjä';

  @override
  String get g19Objective => 'Arvaa piilotettu sana kirjain kerrallaan.';

  @override
  String get g19Rule1 => 'Arvaa kirjain napauttamalla sitä.';

  @override
  String get g19Rule2 => 'Oikeat kirjaimet paljastuvat kaikkiin kohtiinsa.';

  @override
  String get g19Rule3 => 'Jokainen väärä kirjain piirtää ukkoon uuden osan.';

  @override
  String get g19Rule4 => 'Kuusi väärää arvausta, ja erä on hävitty.';

  @override
  String get g19Tip1 =>
      'Aloita vokaaleista — jokaisessa sanassa on ainakin yksi.';

  @override
  String get g19Tip2 => 'Aihe on oikea vihje; rajaa sen avulla vaihtoehtoja.';

  @override
  String get g19WordLength => 'Sanan pituus';

  @override
  String get g19AnyLength => 'Mikä tahansa pituus';

  @override
  String get g19Easy => 'Helppo — vähintään 8 kirjainta';

  @override
  String get g19Medium => 'Keski — 7 kirjainta';

  @override
  String get g19Hard => 'Vaikea — enintään 6 kirjainta';

  @override
  String get g19Lives => 'Elämät';

  @override
  String g19YouGot(Object word) {
    return 'Arvasit sanan ”$word”';
  }

  @override
  String g19WordWas(Object word) {
    return 'Sana oli ”$word”';
  }

  @override
  String get g19NextWord => 'Seuraava sana';

  @override
  String g19WordLabel(Object letters) {
    return 'Sana: $letters';
  }

  @override
  String get g19Blank => 'tyhjä';

  @override
  String get g19NotTried => 'ei kokeiltu';

  @override
  String get g19Correct => 'oikein';

  @override
  String get g19Wrong => 'väärin';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return 'Vääriä arvauksia $count/$max';
  }

  @override
  String get g19TopicAnimals => 'Eläimet';

  @override
  String get g19TopicFood => 'Ruoka ja juoma';

  @override
  String get g19TopicPlaces => 'Paikat';

  @override
  String get g19TopicScience => 'Tiede';

  @override
  String get g19TopicSport => 'Urheilu ja pelit';

  @override
  String get g19TopicArt => 'Musiikki ja taide';

  @override
  String get g19TopicEveryday => 'Arki';

  @override
  String get g20Objective => 'Löydä kaikki kirjainruudukkoon piilotetut sanat.';

  @override
  String get g20Rule1 =>
      'Sanat voivat kulkea mihin suuntaan tahansa, myös takaperin ja vinoon — paitsi Helpossa, jossa ne kulkevat vain vasemmalta oikealle tai alaspäin.';

  @override
  String get g20Rule2 =>
      'Valitse valikosta Helppo (10×10), Normaali (12×12) tai Vaikea (14×14).';

  @override
  String get g20Rule3 =>
      'Vedä ensimmäisestä kirjaimesta viimeiseen, niin sana on sinun.';

  @override
  String get g20Rule4 =>
      'Löydetyt sanat korostetaan ja yliviivataan luettelosta.';

  @override
  String get g20Rule5 => 'Pulma on valmis, kun kaikki sanat on löydetty.';

  @override
  String get g20Tip1 =>
      'Etsi ensin harvinaisia kirjaimia — ne rajaavat nopeasti.';

  @override
  String get g20Tip2 => 'Tarkista vinorivit; ne jäävät helpoimmin huomaamatta.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size, sanoja $count';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size, sanoja $count, vain etuperin';
  }

  @override
  String g20Won(Object time) {
    return 'Kaikki sanat löytyivät ajassa $time';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, löydetty';
  }

  @override
  String get commonConflict => 'ristiriita';

  @override
  String commonDigit(Object digit) {
    return 'Numero $digit';
  }

  @override
  String get commonNewBoard => 'Uusi lauta';

  @override
  String get commonNeeded => 'Tarvitaan';

  @override
  String get commonFilled => 'Täytetty';

  @override
  String get commonUndecided => 'ratkaisematta';

  @override
  String get commonCrossed => 'rastittu';

  @override
  String get commonTarget => 'Tavoite';

  @override
  String get g22Objective =>
      'Liu’uta laatat järjestykseen 1–8 niin, että tyhjä paikka on viimeisenä.';

  @override
  String get g22Rule1 =>
      'Liu’uta laatta tyhjään paikkaan napauttamalla sen viereistä laattaa.';

  @override
  String get g22Rule2 =>
      'Kauempana samalla rivillä tai sarakkeessa olevat laatat liukuvat ryhmänä.';

  @override
  String get g22Rule3 => 'Jokainen jako on varmasti ratkaistavissa.';

  @override
  String get g22Tip1 =>
      'Tee ensin ylärivi ja sitten vasen sarake — loppu on 2×2-pulma.';

  @override
  String get g22Tip2 =>
      'Tavoite näyttää pienimmän mahdollisen siirtomäärän aloituslaudaltasi.';

  @override
  String get g22Perfect =>
      'Täydellistä — ratkaistu pienimmällä mahdollisella siirtomäärällä';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ratkaistu $count siirrolla (paras mahdollinen: $best)',
      one: 'Ratkaistu $count siirrolla (paras mahdollinen: $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint =>
      'Liu’uta tyhjän paikan viereistä laattaa napauttamalla.';

  @override
  String get g22Gap => 'Tyhjä paikka';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'Laatta $value, rivi $row, sarake $col';
  }

  @override
  String get g22InPlace => 'paikallaan';

  @override
  String get g22CanMove => 'voi siirtää';

  @override
  String get g23Objective =>
      'Täytä valkoiset ruudut numeroilla 1–9 niin, että jokaisen jakson summa vastaa vihjettä.';

  @override
  String get g23Rule1 =>
      'Lävistäjän yläpuolella oleva vihje on oikealle jatkuvan jakson summa.';

  @override
  String get g23Rule2 =>
      'Lävistäjän alapuolella oleva vihje on alaspäin jatkuvan jakson summa.';

  @override
  String get g23Rule3 => 'Sama numero ei saa toistua samassa jaksossa.';

  @override
  String get g23Rule4 => 'Napauta ruutua ja sitten numeroa sijoittaaksesi sen.';

  @override
  String get g23Tip1 =>
      'Lyhyet jaksot, joilla on äärimmäinen summa, ovat avain: 3 kahdessa ruudussa voi olla vain 1 ja 2.';

  @override
  String get g23Tip2 =>
      'Kahden jakson yhteistä ruutua rajoittaa kaksi ehtoa — aloita sieltä.';

  @override
  String get g23Reveal => 'Paljasta vastaus';

  @override
  String get g23Boards => 'Laudat';

  @override
  String get g23Won => 'Kaikki summat täsmäävät';

  @override
  String get g23Block => 'Estoruutu';

  @override
  String g23Clue(Object parts) {
    return 'Vihje: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'alas $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'vaakaan $sum';
  }

  @override
  String get g24Objective =>
      'Tummenna ruutuja niin, ettei mikään luku toistu millään rivillä tai sarakkeessa.';

  @override
  String get g24Rule1 =>
      'Tummenna ruutu napauttamalla kerran, ympyröi napauttamalla uudelleen ja tyhjennä kolmannella kerralla.';

  @override
  String get g24Rule2 =>
      'Kahdella tummennetulla ruudulla ei saa olla yhteistä sivua.';

  @override
  String get g24Rule3 =>
      'Tummentamattomien ruutujen on pysyttävä yhtenä yhtenäisenä alueena.';

  @override
  String get g24Rule4 => 'Vain toistuvaa lukua kannattaa koskaan tummentaa.';

  @override
  String get g24Tip1 =>
      'Kun kolme samaa lukua on peräkkäin, keskimmäinen jää näkyviin.';

  @override
  String get g24Tip2 =>
      'Ympyrä on muistiinpano itsellesi — käytä sitä ruutuihin, joiden tiedät varmasti jäävän.';

  @override
  String get g24Repeats => 'Jokin luku toistuu yhä rivillä tai sarakkeessa.';

  @override
  String get g24Touching => 'Kaksi tummennettua ruutua koskettaa toisiaan.';

  @override
  String get g24NotRepeat => 'Jokin tummennettu ruutu ei ollut toisto.';

  @override
  String get g24Split =>
      'Tummentamattomat ruudut jakautuvat erillisiin alueisiin.';

  @override
  String get g24ShadeOne => 'Tummenna yksi ruutu';

  @override
  String get g24Shaded => 'Tummennettu';

  @override
  String get g24Won => 'Kaikki rivit ja sarakkeet ovat kunnossa';

  @override
  String get g24Hint => 'Tummenna ruutu napauttamalla.';

  @override
  String get commonShaded => 'tummennettu';

  @override
  String get g24CircledState => 'ympyröity';

  @override
  String get g25Objective =>
      'Väritä ruudukko niin, että jokainen luku on kokoaan vastaavalla saarella ja loput ovat yhtä yhtenäistä merta.';

  @override
  String get g25Rule1 =>
      'Napauta ruutua vaihtaaksesi: tyhjä → meri → saari → tyhjä.';

  @override
  String get g25Rule2 =>
      'Jokaisella saarella on täsmälleen yksi luku, joka kertoo sen koon.';

  @override
  String get g25Rule3 => 'Saaret eivät koskaan kosketa toisiaan sivuittain.';

  @override
  String get g25Rule4 => 'Meri on yhtenäinen, eikä siinä ole 2×2-lohkoa.';

  @override
  String get g25Tip1 =>
      'Kahden luvun välisen ruudun on oltava merta — se ei voi kuulua molempiin.';

  @override
  String get g25Tip2 => 'Aloita ykkösistä: ykkösen jokainen naapuri on merta.';

  @override
  String get g25Pool => 'Jokin 2×2-lohko on kokonaan merta.';

  @override
  String get g25SeaSplit => 'Meri on jakautunut erillisiin osiin.';

  @override
  String get g25BadIsland => 'Jonkin saaren koko on väärä.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruutua yhä ratkaisematta.',
      one: '$count ruutu yhä ratkaisematta.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'Väritä yksi ruutu';

  @override
  String get g25Sea => 'Meri';

  @override
  String get g25Left => 'Jäljellä';

  @override
  String get g25Won => 'Jokainen saari on oikean kokoinen';

  @override
  String g25IslandOf(Object size) {
    return 'saari, koko $size';
  }

  @override
  String get g25SeaState => 'meri';

  @override
  String get g25IslandState => 'saari';

  @override
  String get g26Objective => 'Piirrä yksi suljettu lenkki pisteiden välille.';

  @override
  String get g26Rule1 =>
      'Napauta kahden pisteen väliä vaihtaaksesi: ei mitään → viiva → rasti → ei mitään.';

  @override
  String get g26Rule2 =>
      'Luku kertoo, kuinka monta ruudun neljästä sivusta lenkki käyttää.';

  @override
  String get g26Rule3 =>
      'Lenkki ei koskaan haaraudu eikä risteä itsensä kanssa.';

  @override
  String get g26Rule4 =>
      'Kaikkien viivojen on muodostettava yksi lenkki, ei useita.';

  @override
  String get g26Tip1 =>
      '0 tarkoittaa, ettei yhtään sivua käytetä — rastita heti kaikki neljä.';

  @override
  String get g26Tip2 =>
      'Rastit ovat yhtä hyödyllisiä kuin viivat: sivun sulkeminen pois rajaa muita.';

  @override
  String get g26Start => 'Piirrä viiva napauttamalla kahden pisteen väliä.';

  @override
  String get g26Branch => 'Pisteeseen tulee yli kaksi viivaa.';

  @override
  String get g26WrongClue => 'Jokin luku ei vastaa ruudun sivuja.';

  @override
  String get g26LooseEnd => 'Viivalla on irtonainen pää.';

  @override
  String get g26TwoLoops => 'Lenkkejä on useampi kuin yksi.';

  @override
  String get g26DrawOne => 'Piirrä yksi viiva';

  @override
  String get g26Lines => 'Viivat';

  @override
  String get g26Won => 'Yksi ehjä lenkki';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'Vaakaväli, rivi $row, sarake $col, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'Pystyväli, rivi $row, sarake $col, $state';
  }

  @override
  String get commonBlank => 'tyhjä';

  @override
  String get g26Line => 'viiva';

  @override
  String get g27Objective =>
      'Valaise kaikki valkoiset ruudut niin, etteivät lamput valaise toisiaan.';

  @override
  String get g27Rule1 =>
      'Napauta valkoista ruutua vaihtaaksesi: tyhjä → lamppu → rasti → tyhjä.';

  @override
  String get g27Rule2 =>
      'Lamppu valaisee oman ruutunsa ja loistaa riviä ja saraketta pitkin, kunnes seinä pysäyttää valon.';

  @override
  String get g27Rule3 => 'Lamppu ei saa valaista toista lamppua.';

  @override
  String get g27Rule4 =>
      'Numeroidun seinän vieressä on oltava täsmälleen niin monta lamppua.';

  @override
  String get g27Tip1 =>
      '0 sulkee pois kaikki neljä viereistä ruutua — rastita ne heti.';

  @override
  String get g27Tip2 =>
      '4 täyttää kaikki neljä; nurkassa oleva 3 on lähes yhtä pakottava.';

  @override
  String get g27SeeEachOther => 'Kaksi lamppua valaisee toisiaan.';

  @override
  String get g27WrongClue => 'Jonkin numeroidun seinän lamppumäärä on väärä.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruutua vielä pimeänä.',
      one: '$count ruutu vielä pimeänä.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'Aseta yksi lamppu';

  @override
  String get g27Bulbs => 'Lamput';

  @override
  String get g27DarkPill => 'Pimeät';

  @override
  String get g27Won => 'Kaikki ruudut ovat valaistuja';

  @override
  String get commonWall => 'seinä';

  @override
  String g27WallNeeding(Object count) {
    return 'seinä, vaatii $count';
  }

  @override
  String get g27Lit => 'valaistu';

  @override
  String get g27DarkState => 'pimeä';

  @override
  String get g27Bulb => 'lamppu';

  @override
  String get g28Objective =>
      'Pystytä jokaisen puun viereen yksi teltta rivien ja sarakkeiden lukujen mukaan.';

  @override
  String get g28Rule1 =>
      'Napauta ruutua vaihtaaksesi: tyhjä → teltta → ruoho → tyhjä.';

  @override
  String get g28Rule2 =>
      'Jokainen teltta kuuluu yhdelle puulle suoraan sen ylä-, ala-, vasemmalla tai oikealla puolella.';

  @override
  String get g28Rule3 =>
      'Kaksi telttaa ei saa koskettaa toisiaan, ei edes kulmasta.';

  @override
  String get g28Rule4 =>
      'Luvut kertovat, kuinka monta telttaa rivillä tai sarakkeessa on.';

  @override
  String get g28Tip1 =>
      'Rivin tai sarakkeen, jossa on 0, voi heti täyttää ruoholla.';

  @override
  String get g28Tip2 =>
      'Puu, jolla on vain yksi vapaa naapuri, pakottaa teltan siihen.';

  @override
  String get g28Touching => 'Kaksi telttaa koskettaa toisiaan.';

  @override
  String get g28NoPairing => 'Teltat ja puut eivät muodosta pareja.';

  @override
  String get g28WrongCount => 'Jonkin rivin tai sarakkeen määrä ei täsmää.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count telttaa vielä pystyttämättä.',
      one: '$count teltta vielä pystyttämättä.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'Pystytä yksi teltta';

  @override
  String get g28Tents => 'Teltat';

  @override
  String get g28Trees => 'Puut';

  @override
  String get g28Won => 'Jokaisella puulla on telttansa';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sarake $column tarvitsee $count telttaa',
      one: 'Sarake $column tarvitsee $count teltan',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rivi $row tarvitsee $count telttaa',
      one: 'Rivi $row tarvitsee $count teltan',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'puu';

  @override
  String get g28Tent => 'teltta';

  @override
  String get g28Grass => 'ruoho';

  @override
  String get g29Objective =>
      'Täytä ruudut niin, että jokainen rivi ja sarake vastaa vihjettään.';

  @override
  String get g29Rule1 =>
      'Napauta ruutua vaihtaaksesi: tuntematon → täytetty → poistettu → tuntematon.';

  @override
  String get g29Rule2 =>
      'Vihje luettelee rivin täytettyjen jaksojen pituudet järjestyksessä.';

  @override
  String get g29Rule3 => 'Jaksojen välissä on vähintään yksi poistettu ruutu.';

  @override
  String get g29Rule4 =>
      'Muoto on löytynyt, kun jokainen rivi ja sarake on oikein.';

  @override
  String get g29Tip1 => 'Rivin pituinen vihje täyttää koko rivin.';

  @override
  String get g29Tip2 =>
      'Ruudun poistaminen on yhtä hyödyllistä kuin täyttäminen — se erottaa jaksot.';

  @override
  String get g29SettleOne => 'Ratkaise yksi ruutu';

  @override
  String get g29Lines => 'Rivit';

  @override
  String get g29Won => 'Muoto on oikein';

  @override
  String get g29NewShape => 'Uusi muoto';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count riviä vielä väärin.',
      one: '$count rivi vielä väärin.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'Sarake $column, vihje $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'Rivi $row, vihje $runs';
  }

  @override
  String get g29Zero => 'nolla';

  @override
  String get g29FilledState => 'täytetty';

  @override
  String get g29Carved => 'poistettu';

  @override
  String get g30Objective =>
      'Täytä ruudukko niin, että jokaisella rivillä ja sarakkeessa on jokainen numero kerran ja jokainen häkki antaa tavoitelukunsa.';

  @override
  String get g30Rule1 => 'Napauta ruutua ja sitten numeroa sijoittaaksesi sen.';

  @override
  String get g30Rule2 =>
      'Häkki on lihavoidulla reunalla rajattu ryhmä; sen merkintä kertoo tavoiteluvun ja laskutoimituksen.';

  @override
  String get g30Rule3 => 'Vähennys- ja jakolasku toimivat kummin päin tahansa.';

  @override
  String get g30Rule4 =>
      'Häkki, jossa on pelkkä luku, sisältää yksinkertaisesti sen numeron.';

  @override
  String get g30Tip1 => 'Yhden ruudun häkit ovat ilmaisia — täytä ne ensin.';

  @override
  String get g30Tip2 =>
      'Kahden ruudun häkissä, jolla on suuri tulo, on yleensä vain harvoja vaihtoehtoja.';

  @override
  String get g30FillOne => 'Täytä yksi ruutu';

  @override
  String get g30Cages => 'Häkit';

  @override
  String get g30Won => 'Kaikki häkit täsmäävät';

  @override
  String g30Holds(Object target) {
    return 'Tässä ruudussa on $target.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'Häkin tulos: $target, ruutuja: $count.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'häkki $label';
  }

  @override
  String get commonCpu => 'Kone';

  @override
  String get commonComputerWins => 'Tietokone voittaa.';

  @override
  String get commonComputerThinking => 'Tietokone miettii…';

  @override
  String get commonDraw => 'Tasapeli.';

  @override
  String get commonYourTurnBlack => 'Sinun vuorosi — pelaat mustilla.';

  @override
  String get commonWinningLine => 'voittorivi';

  @override
  String get commonSelected => 'valittu';

  @override
  String get commonCanMoveHere => 'tähän voi siirtää';

  @override
  String get commonPuzzle => 'Pulma';

  @override
  String get g31Objective =>
      'Selvitä, mitä numeroa kukin kirjain vastaa, jotta lasku pitää paikkansa.';

  @override
  String get g31Rule1 => 'Napauta kirjainta ja sitten numeroa liittääksesi ne.';

  @override
  String get g31Rule2 => 'Jokaisella kirjaimella on eri numero.';

  @override
  String get g31Rule3 => 'Mikään sana ei voi alkaa nollalla.';

  @override
  String get g31Rule4 => 'Pulma on valmis, kun yhteenlasku on oikein.';

  @override
  String get g31Tip1 =>
      'Pidemmän vastauksen ensimmäinen kirjain on lähes aina 1.';

  @override
  String get g31Tip2 =>
      'Aloita oikeanpuoleisimmasta sarakkeesta — sinne ei tule muistinumeroa.';

  @override
  String get g31ChoosePuzzle => 'Valitse pulma';

  @override
  String get g31RevealLetter => 'Paljasta yksi kirjain';

  @override
  String get g31Letters => 'Kirjaimet';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — ratkaistu';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'Pulma: $puzzle';
  }

  @override
  String get g31AssignAll =>
      'Anna jokaiselle kirjaimelle numero tarkistaaksesi summan.';

  @override
  String g31Correct(Object total) {
    return '$total — oikein';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total, mutta vastauksen pitäisi olla $target';
  }

  @override
  String g31Letter(Object letter) {
    return 'Kirjain $letter';
  }

  @override
  String get g31Unassigned => 'ei numeroa';

  @override
  String get g31InUse => 'käytössä';

  @override
  String get g32Objective =>
      'Järjestä luvut niin, että jokaisen rivin, sarakkeen ja molempien lävistäjien summa on sama.';

  @override
  String get g32Rule1 => 'Napauta ruutua ja sitten lukua sijoittaaksesi sen.';

  @override
  String get g32Rule2 => 'Jokaista lukua käytetään täsmälleen kerran.';

  @override
  String get g32Rule3 =>
      'Tummat ruudut on annettu valmiiksi, eikä niitä voi siirtää.';

  @override
  String get g32Rule4 =>
      'Jo laudalla oleva luku siirtyy, kun sijoitat sen uudelleen.';

  @override
  String get g32Tip1 =>
      '3×3-neliön keskiruudussa on aina keskimmäinen luku, 5.';

  @override
  String get g32Tip2 => 'Täysi mutta väärä rivi näkyy punaisena.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · summa $total';
  }

  @override
  String get g32FillOne => 'Täytä yksi ruutu';

  @override
  String get commonPlaced => 'Asetettu';

  @override
  String get g32Lines => 'Rivit';

  @override
  String g32Won(Object total) {
    return 'Jokaisen rivin summa on $total';
  }

  @override
  String g32MustSum(Object total) {
    return 'Jokaisen rivin summan on oltava $total.';
  }

  @override
  String get g32Given => 'annettu';

  @override
  String get g32LineWrong => 'väärä rivi';

  @override
  String g32Number(Object number) {
    return 'Luku $number';
  }

  @override
  String get g32PlacedState => 'sijoitettu';

  @override
  String get g33Objective =>
      'Selvitä, mitä piiri antaa ulos annetuilla syötteillä.';

  @override
  String get g33Rule1 =>
      'Jokaisessa erässä saat syötebitit. Seuraa ne porttien läpi.';

  @override
  String get g33Rule2 => 'Ennusta sitten ulostulo: napauta 0 tai 1.';

  @override
  String get g33Rule3 =>
      'Kun olet vastannut, johdot syttyvät ja näyttävät, mitä todella tapahtui.';

  @override
  String g33Rule4(Object count) {
    return 'Peräkkäiset oikeat vastaukset kasvattavat putkea. Käsin tehtyjen piirien (yhteensä $count) jälkeen tulee Satunnainen piiri: uusi joka erässä.';
  }

  @override
  String get g33Tip1 => 'Etene ylhäältä alas ja kirjaa jokaisen johdon arvo.';

  @override
  String get g33Tip2 =>
      'NAND ja NOR ovat vain AND ja OR, joiden vastaus on käännetty.';

  @override
  String get g33ChooseCircuit => 'Valitse piiri';

  @override
  String get g33RandomOption => 'Satunnainen piiri (uusi joka erässä)';

  @override
  String get g33RandomCircuit => 'Satunnainen piiri';

  @override
  String g33HalfAdder(Object formula) {
    return 'Puolisummaimen muistibitti: $formula';
  }

  @override
  String get g33Majority => 'Enemmistö: vähintään kaksi syötettä on 1';

  @override
  String g33Correct(Object value) {
    return 'Oikein — ulostulo on $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'Ulostulo on $value, ei $guess';
  }

  @override
  String get g33NextCircuit => 'Seuraava piiri';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Syvyys $depth · $count porttia',
      one: 'Syvyys $depth · $count portti',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'Toinen piiri';

  @override
  String get g33NewInputs => 'Uudet syötteet, sama piiri';

  @override
  String g33Input(Object name, Object value) {
    return 'Syöte $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $gate, syötteet $inputs';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a ja $b';
  }

  @override
  String get g33Question => 'Mitä piiri antaa ulos?';

  @override
  String g33Answer(Object value) {
    return 'Vastaus $value';
  }

  @override
  String get g33HintAnd => 'Ulostulo on 1 vain, kun molemmat syötteet ovat 1.';

  @override
  String get g33HintOr => 'Ulostulo on 1, kun vähintään yksi syöte on 1.';

  @override
  String get g33HintNot =>
      'Ulostulo on A:n käänteisarvo. B:tä ei ole kytketty.';

  @override
  String get g33HintXor => 'Ulostulo on 1, kun syötteet eroavat toisistaan.';

  @override
  String get g33HintNand => 'Ulostulo on 0 vain, kun molemmat syötteet ovat 1.';

  @override
  String get g33HintAndOr =>
      'Laske kahden ensimmäisen AND ja sitten sen ja C:n OR.';

  @override
  String get g33HintAndBOrC =>
      'Laske kahden viimeisen OR ja sitten sen ja A:n AND.';

  @override
  String get g33HintNotXor =>
      'Käännä ensin A ja laske sitten tuloksen ja B:n XOR.';

  @override
  String get g33HintXorNotC => 'A:n ja B:n on erottava, ja C:n on oltava 0.';

  @override
  String get g33HintNor => 'NOR on 1 vain, kun sen molemmat syötteet ovat 0.';

  @override
  String get g33HintHalfAdder =>
      'A:n on oltava 1 ja täsmälleen yhden syötteistä B tai C.';

  @override
  String get g33HintMajority =>
      'Ulostulo on 1, kun vähintään kaksi kolmesta syötteestä on 1.';

  @override
  String get g33HintRandom =>
      'Käsittele yksi portti kerrallaan ja kirjaa jokainen johto.';

  @override
  String get g34Objective =>
      'Ota esineitä kasoista. Valitsemasi sääntö määrää, miten viimeisen ottajan käy.';

  @override
  String get g34Rule1 =>
      'Ota vuorollasi mikä tahansa määrä esineitä yhdestä kasasta.';

  @override
  String get g34Rule2 => 'Sinun on otettava vähintään yksi.';

  @override
  String get g34Rule3 =>
      'Tietokone pelaa Nimiä virheettömästi — se ei koskaan ohita voittoa.';

  @override
  String get g34Rule4 =>
      'Vaihda sääntöjen ”viimeinen voittaa” ja ”viimeinen häviää” välillä valikosta.';

  @override
  String get g34Tip1 =>
      'Asema on sinulle hävitty, kun kaikkien kasojen XOR-summa on nolla.';

  @override
  String get g34Tip2 =>
      'Jätä tietokoneelle mieluummin tasapainoinen asema kuin ota ahneesti.';

  @override
  String g34TakeFrom(Object pile) {
    return 'Ota kasasta $pile.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'Tietokone otti $count kasasta $pile.';
  }

  @override
  String get g34TapPile => 'Ota esineitä napauttamalla kasaa.';

  @override
  String get g34ScoringRule => 'Voittosääntö';

  @override
  String get g34Left => 'Jäljellä';

  @override
  String get g34WonBanner => 'Voitit täydellisen pelaajan';

  @override
  String get g34LostNormal => 'Tietokone otti viimeisen esineen';

  @override
  String get g34LostMisere => 'Sinulle jäi viimeinen esine';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kasa $pile, $count esinettä',
      one: 'Kasa $pile, $count esine',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return 'Ota $count';
  }

  @override
  String get g34RuleNormal => 'Viimeinen voittaa';

  @override
  String get g34RuleNormalDesc => 'Voita ottamalla viimeinen esine.';

  @override
  String get g34RuleMisere => 'Viimeinen häviää';

  @override
  String get g34RuleMisereDesc =>
      'Se, joka joutuu ottamaan viimeisen esineen, häviää.';

  @override
  String get g35Objective => 'Sulje enemmän laatikoita kuin tietokone.';

  @override
  String get g35Rule1 =>
      'Napauta kahden pisteen väliä piirtääksesi sormeasi lähimmän sivun.';

  @override
  String get g35Rule2 =>
      'Kun suljet laatikon neljännen sivun, saat sen ja pelaat uudelleen.';

  @override
  String get g35Rule3 => 'Peli päättyy, kun kaikki sivut on piirretty.';

  @override
  String get g35Rule4 => 'Eniten laatikoita voittaa.';

  @override
  String get g35Tip1 =>
      'Vältä piirtämästä laatikon kolmatta sivua: se antaa laatikon vastustajalle.';

  @override
  String get g35Tip2 =>
      'Lopussa lyhimmän ketjun avaaminen luovuttaa vähiten laatikoita.';

  @override
  String get g35YourTurn => 'Sinun vuorosi — napauta kahden pisteen väliä.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tasan, $count laatikkoa kummallakin',
      one: 'Tasan, $count laatikko kummallakin',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'Vaakaväli, rivi $row, sarake $col';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'Pystyväli, rivi $row, sarake $col';
  }

  @override
  String get g35Drawn => 'piirretty';

  @override
  String get g35Open => 'avoin';

  @override
  String get g36Objective => 'Saa merkkisi suoraan riviin ennen tietokonetta.';

  @override
  String get g36Rule1 => 'Pelaat risteillä (X) ja aloitat aina.';

  @override
  String get g36Rule2 => 'Aseta merkkisi napauttamalla tyhjää ruutua.';

  @override
  String get g36Rule3 =>
      'Perinteisessä tarvitaan kolmen suora, Gomokussa neljän suora 5×5-laudalla.';

  @override
  String get g36Rule4 => 'Suora voi kulkea vaakaan, pystyyn tai vinoon.';

  @override
  String get g36Tip1 =>
      '3×3-laudalla tietokone pelaa virheettömästi — parhaimmillaan saat tasapelin.';

  @override
  String get g36Tip2 =>
      '3×3-laudalla keskiruudun valtaaminen ensin on vahvin aloitus.';

  @override
  String get g36YourTurn => 'Sinun vuorosi — olet X.';

  @override
  String get g36Variant => 'Muunnos';

  @override
  String get g36WinDrawLoss => 'V/T/H';

  @override
  String get g36DrawBanner => 'Kumpikaan ei saanut suoraa';

  @override
  String get g36Won => 'Ehdit ensin';

  @override
  String get g36Lost => 'Tietokone ehti ensin';

  @override
  String get g36Gomoku => 'Gomoku 5×5';

  @override
  String get g37Objective =>
      'Saa viisi kiveäsi suoraan riviin ennen tietokonetta.';

  @override
  String get g37Rule1 => 'Pelaat mustilla (●) ja aloitat aina.';

  @override
  String get g37Rule2 => 'Aseta kivi napauttamalla risteyskohtaa.';

  @override
  String get g37Rule3 => 'Viiden suora voi kulkea vaakaan, pystyyn tai vinoon.';

  @override
  String get g37Rule4 => 'Kiviä ei koskaan lyödä eikä poisteta.';

  @override
  String get g37Tip1 =>
      'Avoin kolmonen — kolme kiveä, joiden molemmissa päissä on tilaa — muuttuu pysäyttämättömäksi neloseksi, jos sitä ei torjuta.';

  @override
  String get g37Tip2 =>
      'Pidä silmällä rivien molempia päitä; kummastakin päästä suljettu jakso ei voi koskaan yltää viiteen.';

  @override
  String get g37Tip3 =>
      'Kumoa peruu sekä siirtosi että tietokoneen vastauksen.';

  @override
  String get g37Full => 'Lauta on täynnä — tasapeli.';

  @override
  String get g37WinLoss => 'V/H';

  @override
  String get g37DrawBanner => 'Kumpikaan ei saanut viittä';

  @override
  String get g37Won => 'Viiden suora';

  @override
  String get g37Lost => 'Tietokone sai viiden ensin';

  @override
  String get g37BlackStone => 'musta kivi';

  @override
  String get g37WhiteStone => 'valkoinen kivi';

  @override
  String get g38Objective =>
      'Lopeta peli niin, että sinulla on laudalla enemmän kiekkoja kuin tietokoneella.';

  @override
  String get g38Rule1 => 'Pelaat mustilla (●) ja aloitat aina.';

  @override
  String get g38Rule2 =>
      'Siirron on saarrettava tietokoneen kiekkorivi asettamasi kiekon ja jonkin oman kiekkosi väliin.';

  @override
  String get g38Rule3 =>
      'Jokainen saarrettu kiekko kääntyy sinun väriseksesi, kaikkiin suuntiin yhtä aikaa.';

  @override
  String get g38Rule4 =>
      'Jos sinulla ei ole laillista siirtoa, vuorosi jää väliin ja vastustaja pelaa uudelleen.';

  @override
  String get g38Rule5 => 'Peli päättyy, kun kumpikaan ei voi siirtää.';

  @override
  String get g38Tip1 =>
      'Nurkkakiekkoja ei voi koskaan kääntää takaisin — nurkat ovat laudan vahvimmat ruudut.';

  @override
  String get g38Tip2 =>
      'Vältä tyhjän nurkan viereisiä ruutuja; ne antavat yleensä nurkan vastustajalle.';

  @override
  String get g38Tip3 =>
      'Suuri johto alussa on ansa. Vähemmän kiekkoja keskipelissä tarkoittaa usein enemmän vaihtoehtoja myöhemmin.';

  @override
  String g38DrawEach(Object count) {
    return 'Tasapeli — $count kummallakin.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'Voitit $you–$cpu.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'Tietokone voittaa $cpu–$you.';
  }

  @override
  String get g38Passed =>
      'Tietokoneella ei ollut siirtoa — sinun vuorosi uudelleen.';

  @override
  String get g38DrawBanner => 'Lauta jakautui tasan';

  @override
  String get g38Won => 'Sinulla oli enemmän kiekkoja';

  @override
  String get g38Lost => 'Tietokoneella oli enemmän kiekkoja';

  @override
  String get g38BlackDisc => 'musta kiekko';

  @override
  String get g38WhiteDisc => 'valkoinen kiekko';

  @override
  String get g38Playable => 'pelattavissa';

  @override
  String get g39Objective =>
      'Löydä siirto, joka pakottaa shakkimattiin. Valkoinen aloittaa aina.';

  @override
  String get g39Rule1 =>
      'Napauta omaa nappulaasi ja sitten ruutua, johon se siirretään.';

  @override
  String get g39Rule2 =>
      'Ruudut, joihin se voi laillisesti siirtyä, on merkitty.';

  @override
  String get g39Rule3 =>
      'Matti yhdellä vaatii yhden siirron; matti kahdella vaatii toisen siirron mustan vastauksen jälkeen.';

  @override
  String get g39Rule4 =>
      'Mikä tahansa oikeasti mattaava siirto hyväksytään, ei vain yksi tallennettu vastaus.';

  @override
  String get g39Tip1 =>
      'Etsi ensin shakit ja kysy sitten, mihin niistä kuningas ei voi vastata.';

  @override
  String get g39Tip2 =>
      'Kuninkaan, jolla ei ole pakoruutuja, mattaa usein nappula, jonka omat nappulat ovat sulkeneet sen sisään.';

  @override
  String get g39Tip3 =>
      'Näytä ratkaisu pelaa sen läpi, jos haluat mieluummin nähdä sen.';

  @override
  String get g39Solved => 'Shakkimatti — hienoa.';

  @override
  String get g39FinishIt => 'Viimeistele nyt.';

  @override
  String g39Replied(Object move) {
    return 'Musta vastasi: $move. Viimeistele nyt.';
  }

  @override
  String get g39Wrong => 'Ei se — yritä uudelleen.';

  @override
  String get g39Puzzles => 'Tehtävät';

  @override
  String g39AllOption(Object count) {
    return 'Kaikki tehtävät ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'Matti yhdellä ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'Matti kahdella — vaikeampi ($count)';
  }

  @override
  String get g39Reveal => 'Näytä ratkaisu';

  @override
  String get g39MateIn1 => 'Matti yhdellä';

  @override
  String get g39MateIn2 => 'Matti kahdella';

  @override
  String get commonPuzzlePrevious => 'Edellinen pulma';

  @override
  String get commonPuzzleNext => 'Seuraava pulma';

  @override
  String g39Title1(Object piece) {
    return 'Matti yhdellä — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return 'Matti kahdella — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'Avainnappula: $piece, ruutu $square. Yksi sen siirroista päättää pelin heti.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'Avainnappula: $piece, ruutu $square. Aloita sillä — jokainen mustan vastaus johtaa mattiin.';
  }

  @override
  String get g39King => 'Kuningas';

  @override
  String get g39Queen => 'Daami';

  @override
  String get g39Rook => 'Torni';

  @override
  String get g39Bishop => 'Lähetti';

  @override
  String get g39Knight => 'Ratsu';

  @override
  String get g39Pawn => 'Sotilas';

  @override
  String get g39WhiteKing => 'valkoinen kuningas';

  @override
  String get g39WhiteQueen => 'valkoinen daami';

  @override
  String get g39WhiteRook => 'valkoinen torni';

  @override
  String get g39WhiteBishop => 'valkoinen lähetti';

  @override
  String get g39WhiteKnight => 'valkoinen ratsu';

  @override
  String get g39WhitePawn => 'valkoinen sotilas';

  @override
  String get g39BlackKing => 'musta kuningas';

  @override
  String get g39BlackQueen => 'musta daami';

  @override
  String get g39BlackRook => 'musta torni';

  @override
  String get g39BlackBishop => 'musta lähetti';

  @override
  String get g39BlackKnight => 'musta ratsu';

  @override
  String get g39BlackPawn => 'musta sotilas';

  @override
  String get g40Objective =>
      'Lyö kaikki tietokoneen nappulat tai jätä se ilman siirtoja.';

  @override
  String get g40Rule1 => 'Pelaat punaisilla ja aloitat, suuntana ylöspäin.';

  @override
  String get g40Rule2 =>
      'Nappulat siirtyvät yhden ruudun vinoon tummalle ruudulle.';

  @override
  String get g40Rule3 => 'Lyö viereinen vihollisnappula hyppäämällä sen yli.';

  @override
  String get g40Rule4 =>
      'Lyöminen on pakollista — jos hyppy on mahdollinen, se on tehtävä.';

  @override
  String get g40Rule5 =>
      'Jos hyppyä voi jatkaa, sitä on jatkettava samalla vuorolla.';

  @override
  String get g40Rule6 =>
      'Vastakkaiselle riville päässyt nappula kruunataan, ja kuningas liikkuu molempiin suuntiin.';

  @override
  String get g40Tip1 =>
      'Koska lyöminen on pakollista, nappulan uhraaminen voi houkutella tietokoneen minne se ei halunnut.';

  @override
  String get g40Tip2 =>
      'Kun pidät takarivin täynnä, tietokone ei pääse kruunaamaan.';

  @override
  String get g40Tip3 =>
      'Jos 80 vuoroon ei lyödä eikä tavallista nappulaa siirretä, peli on tasan.';

  @override
  String get g40DrawStatus => 'Tasapeli — peli ei ole edennyt aikoihin.';

  @override
  String get g40KeepJumping => 'Jatka hyppäämistä — on pakko.';

  @override
  String get g40MustCapture => 'Sinun on lyötävä.';

  @override
  String get g40YourTurn => 'Sinun vuorosi — pelaat punaisilla.';

  @override
  String get g40DrawBanner => 'Kumpikaan ei päässyt etenemään';

  @override
  String get g40Won => 'Tyhjensit laudan';

  @override
  String get g40Lost => 'Tietokone tyhjensi laudan';

  @override
  String get g40RedPiece => 'punainen nappula';

  @override
  String get g40RedKing => 'punainen tammi';

  @override
  String get g40BlackPiece => 'musta nappula';

  @override
  String get g40BlackKing => 'musta tammi';

  @override
  String get g40Movable => 'voi siirtää';

  @override
  String commonColumn(Object column) {
    return 'Sarake $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'Sarake $column, kortti $position';
  }

  @override
  String get commonFaceDown => 'kuvapuoli alaspäin';

  @override
  String commonFoundation(Object suit) {
    return 'Peruspino: $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$rank ($suit)';
  }

  @override
  String get commonRankAce => 'Ässä';

  @override
  String get commonRankJack => 'Jätkä';

  @override
  String get commonRankQueen => 'Rouva';

  @override
  String get commonRankKing => 'Kuningas';

  @override
  String get commonSuitSpades => 'pata';

  @override
  String get commonSuitHearts => 'hertta';

  @override
  String get commonSuitDiamonds => 'ruutu';

  @override
  String get commonSuitClubs => 'risti';

  @override
  String get commonHome => 'Kotona';

  @override
  String get commonNewDeal => 'Uusi jako';

  @override
  String get commonAllFoundations => 'Kaikki neljä peruspinoa ovat valmiit.';

  @override
  String get commonTapDestination => 'Napauta kohtaa, johon kortti siirretään.';

  @override
  String get commonHint => 'Vihje';

  @override
  String get commonOpponent => 'Vastustaja';

  @override
  String commonPlayingLevel(Object level) {
    return 'Pelissä: $level';
  }

  @override
  String get commonNotRecordedHint => 'Ei tallennettu — käytit vihjettä';

  @override
  String get commonLeft => 'Jäljellä';

  @override
  String get commonGiven => 'annettu';

  @override
  String get commonPlayable => 'pelattavissa';

  @override
  String get g41Objective => 'Poista kaikki 144 laattaa ottamalla pareja.';

  @override
  String get g41Rule1 =>
      'Laatta on vapaa, kun sen päällä ei ole mitään ja sen vasen tai oikea reuna on avoin.';

  @override
  String get g41Rule2 =>
      'Ota kaksi samanlaista vapaata laattaa napauttamalla niitä.';

  @override
  String get g41Rule3 =>
      'Mikä tahansa kukka sopii mihin tahansa kukkaan ja mikä tahansa vuodenaika mihin tahansa vuodenaikaan.';

  @override
  String get g41Rule4 =>
      'Sekoita jakaa laudalle jääneet laatat uudelleen, kun siirrot loppuvat.';

  @override
  String get g41Tip1 =>
      'Jokaisen jaon voi tyhjentää, mutta kaikki lailliset siirrot eivät johda voittoon.';

  @override
  String get g41Tip2 =>
      'Ota ensin ylimmät ja päissä olevat laatat — ne vapauttavat eniten.';

  @override
  String get g41Tip3 =>
      'Jos ajaudut umpikujaan, Kumoa palauttaa askeleen; vihje näyttää parin, jolla voi yhä päästä loppuun.';

  @override
  String get g41Cleared => 'Lauta tyhjennetty.';

  @override
  String get g41NoMovesUndo => 'Ei siirtoja — kumoa tai sekoita.';

  @override
  String get g41NoMovesShuffle => 'Ei siirtoja — jatka sekoittamalla.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count laattaa jäljellä.',
      one: '$count laatta jäljellä.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'Sekoita';

  @override
  String get g41Shuffles => 'Sekoitukset';

  @override
  String get g41NoShuffle => 'Tyhjennetty sekoittamatta';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tyhjennetty $count sekoituksella',
      one: 'Tyhjennetty $count sekoituksella',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'Laatta $slot';
  }

  @override
  String get g41Free => 'vapaa';

  @override
  String get g41Blocked => 'estetty';

  @override
  String get g41Hinted => 'vinkattu';

  @override
  String g41Circles(Object number) {
    return 'Ympyrät $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'Bambu $number';
  }

  @override
  String g41Characters(Object number) {
    return 'Merkit $number';
  }

  @override
  String get g41WindEast => 'Itätuuli';

  @override
  String get g41WindSouth => 'Etelätuuli';

  @override
  String get g41WindWest => 'Länsituuli';

  @override
  String get g41WindNorth => 'Pohjoistuuli';

  @override
  String get g41DragonRed => 'Punainen lohikäärme';

  @override
  String get g41DragonGreen => 'Vihreä lohikäärme';

  @override
  String get g41DragonWhite => 'Valkoinen lohikäärme';

  @override
  String g41Flower(Object number) {
    return 'Kukka $number';
  }

  @override
  String g41Season(Object number) {
    return 'Vuodenaika $number';
  }

  @override
  String get g42Objective =>
      'Kokoa kaikki neljä peruspinoa ässästä kuninkaaseen.';

  @override
  String get g42Rule1 =>
      'Poimi kortti napauttamalla ja napauta sitten kohdetta. Kumoa peruu siirron; se lasketaan itsekin siirroksi.';

  @override
  String get g42Rule2 =>
      'Pelipinoissa kortit pinotaan laskevasti vuorotellen värin mukaan.';

  @override
  String get g42Rule3 => 'Vain kuninkaalla voi aloittaa tyhjän sarakkeen.';

  @override
  String get g42Rule4 =>
      'Korttijono siirtyy yhdessä vain, jos se on jo järjestyksessä.';

  @override
  String get g42Rule5 =>
      'Käännä kortti napauttamalla nostopakkaa — tai kolme kerralla, joista vain päällimmäistä voi pelata, jos valitset valikosta kolmen noston. Nostopakka kierrätetään, kun se loppuu.';

  @override
  String get g42Tip1 =>
      'Käännä alaspäin olevat kortit varhain — haudattu sarake on turha painolasti.';

  @override
  String get g42Tip2 =>
      'Kortin vieminen peruspinoon liian aikaisin voi jättää jumiin sen, joka olisi tarvinnut sitä. Voit aina ottaa sen takaisin alas.';

  @override
  String get g42Tip3 =>
      'Kun kaikki kortit ovat näkyvissä, viimeistely hoitaa loput.';

  @override
  String get g42EveryCardUp => 'Kaikki kortit näkyvissä — viimeistele.';

  @override
  String g42HomeCount(Object count) {
    return '$count/52 kotona.';
  }

  @override
  String get g42Draw => 'Nosta';

  @override
  String get g42DrawOne => 'Nosta yksi kortti';

  @override
  String get g42DrawThree => 'Nosta kolme — vaikeampi';

  @override
  String get g42Finish => 'Viimeistele';

  @override
  String get g42StockRecycle => 'Nostopakka tyhjä, kierrätä napauttamalla';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nostopakka, $count korttia',
      one: 'Nostopakka, $count kortti',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'Poistopakka';

  @override
  String get g43Objective =>
      'Kokoa kaikki neljä peruspinoa ässästä kuninkaaseen.';

  @override
  String get g43Rule1 =>
      'Kaikki kortit näkyvät alusta asti — mikään ei ole piilossa.';

  @override
  String get g43Rule2 => 'Kumoa peruu siirron; se lasketaan itsekin siirroksi.';

  @override
  String get g43Rule3 =>
      'Pelipinoissa kortit pinotaan laskevasti vuorotellen värin mukaan.';

  @override
  String get g43Rule4 =>
      'Millä tahansa kortilla voi aloittaa tyhjän sarakkeen.';

  @override
  String get g43Rule5 => 'Vapaaseen paikkaan mahtuu yksi kortti.';

  @override
  String get g43Rule6 =>
      'Jono siirtyy vain, jos vapaat paikat riittäisivät sen siirtämiseen kortti kerrallaan.';

  @override
  String get g43Tip1 =>
      'Siirron enimmäiskoko on (vapaat paikat + 1) × 2 jokaista tyhjää saraketta kohti, joten paikkojen pitäminen vapaina mahdollistaa siirtämisen ylipäätään.';

  @override
  String get g43Tip2 =>
      'Sarakkeen tyhjentäminen on arvokkaampaa kuin näyttää — se kaksinkertaistaa siirrettävän määrän.';

  @override
  String get g43Tip3 =>
      'Lähes jokainen jako on voitettavissa, joten umpikuja johtuu yleensä väärästä valinnasta eikä huonosta tuurista.';

  @override
  String get g43NoMoves => 'Ei siirtoja — jaa uudelleen.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kädessä $count korttia — napauta kohdetta.',
      one: 'Kädessä $count kortti — napauta kohdetta.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Voit siirtää $count korttia kerralla.',
      one: 'Voit siirtää $count kortin kerralla.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'Vapaa paikka $number';
  }

  @override
  String get g44Objective =>
      'Kokoa kahdeksan jonoa kuninkaasta ässään. Jokainen valmis jono poistuu laudalta.';

  @override
  String get g44Rule1 =>
      'Siirrä kortti täsmälleen yhtä arvoa suuremman päälle — 7 menee 8:n päälle.';

  @override
  String get g44Rule2 =>
      'Laskeva jono siirtyy yhtenä kokonaisuutena, jos sen päällä ei ole mitään.';

  @override
  String get g44Rule3 =>
      'Millä tahansa kortilla voi aloittaa tyhjän sarakkeen.';

  @override
  String get g44Rule4 =>
      'Jako lisää yhden kortin jokaiseen sarakkeeseen, mutta vain kun mikään sarake ei ole tyhjä.';

  @override
  String get g44Rule5 => 'Paljastunut alaspäin oleva kortti kääntyy näkyviin.';

  @override
  String get g44Tip1 =>
      'Tyhjennä sarake, kun voit — se on ainoa paikka, johon kuningas mahtuu.';

  @override
  String get g44Tip2 =>
      'Tarkista ennen jakoa, että jokainen sarake kestää saamansa kortin; käyttökelvottomasta jaosta on vaikea toipua.';

  @override
  String get g44Tip3 =>
      'Voit kumota rajattomasti viimeisimpään jakoon asti, joten kokeilu ei maksa mitään.';

  @override
  String get g44AllRuns => 'Kaikki kahdeksan jonoa valmiina.';

  @override
  String get g44HoldingOne => 'Kortti kädessä — napauta kohdetta.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kädessä $count korttia — napauta kohdetta.',
      one: 'Kädessä $count kortti — napauta kohdetta.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'Ei siirtoja eikä mitään kumottavaa.';

  @override
  String get g44FillEmpty => 'Täytä tyhjä sarake ennen jakamista.';

  @override
  String get g44NoMoves => 'Ei siirtoja — kumoa tai jaa uudelleen.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jakoa jäljellä',
      one: '$count jako jäljellä',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count korttia alaspäin.',
      one: '$count kortti alaspäin.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'Jonot';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return 'Valmiit jonot $done/$total';
  }

  @override
  String g44Deal(Object count) {
    return 'Jaa ($count)';
  }

  @override
  String get g44CanDrop => 'voi pudottaa tähän';

  @override
  String get g45Objective =>
      'Lopeta peli niin, että varastossasi on enemmän kiviä kuin vastustajalla.';

  @override
  String get g45Rule1 => 'Poimi kivet napauttamalla yhtä kuudesta kuopastasi.';

  @override
  String get g45Rule2 =>
      'Kivet pudotetaan yksi kuoppaa kohti vastapäivään, omaan varastoosi mutta ei koskaan vastustajan.';

  @override
  String get g45Rule3 =>
      'Jos viimeinen kivi päätyy varastoosi, pelaat uudelleen.';

  @override
  String get g45Rule4 =>
      'Jos se päätyy omalla puolellasi tyhjään kuoppaan, saat sen ja kaikki vastapäisen kuopan kivet.';

  @override
  String get g45Rule5 =>
      'Kun toisen puolen kivet loppuvat, toinen pitää jäljelle jääneet.';

  @override
  String get g45Tip1 =>
      'Lisävuorot ketjuuntuvat — etsi kuoppa, jonka kivimäärä yltää täsmälleen varastoosi, ja katso sitten uudelleen.';

  @override
  String get g45Tip2 =>
      'Tyhjä kuoppa omalla puolellasi on ansa, joka odottaa saalista.';

  @override
  String get g45Tip3 =>
      'Tarkkaile, mitä siirto jättää vastustajan tyhjien kuoppien vastapäätä.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'Voitit $you–$opponent.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'Vastustaja voittaa $opponent–$you.';
  }

  @override
  String g45Draw(Object count) {
    return 'Tasapeli, $count kummallakin.';
  }

  @override
  String get g45Thinking => 'Vastustaja miettii…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Saalistettu $count kiveä.',
      one: 'Saalistettu $count kivi.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'Lisävuoro — pelaa uudelleen.';

  @override
  String get g45OpponentFreeTurn => 'Vastustaja sai lisävuoron.';

  @override
  String get g45YourTurn => 'Sinun vuorosi — napauta yhtä kuopistasi.';

  @override
  String g45OpponentPit(Object number) {
    return 'Vastustajan kuoppa $number';
  }

  @override
  String g45YourPit(Object number) {
    return 'Kuoppasi $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, $count kiveä',
      one: '$place, $count kivi',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'Sinun varastosi';

  @override
  String get g45OpponentStore => 'Vastustajan varasto';

  @override
  String get g46Objective => 'Siirrä koko pino toiseen tappiin.';

  @override
  String get g46Rule1 =>
      'Nosta ylin kiekko napauttamalla tappia ja napauta sitten kohdetta.';

  @override
  String get g46Rule2 => 'Vain yksi kiekko liikkuu kerrallaan.';

  @override
  String get g46Rule3 => 'Kiekko ei saa koskaan olla pienemmän päällä.';

  @override
  String get g46Rule4 =>
      'Kumpi tahansa kahdesta muusta tapista kelpaa maaliksi.';

  @override
  String get g46Tip1 =>
      'N kiekkoa vaatii parhaimmillaankin 2^N − 1 siirtoa: kolmella 7, kuudella 63.';

  @override
  String get g46Tip2 =>
      'N kiekon siirtämiseksi on ensin siirrettävä N−1 pois tieltä, ja siinä on koko pulma yhdessä lauseessa.';

  @override
  String get g46Tip3 =>
      'Kumoa on ilmainen — se myös poistaa siirron laskurista.';

  @override
  String g46SolvedPerfect(Object count) {
    return 'Ratkaistu, siirtoja $count — vähin mahdollinen.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return 'Ratkaistu, siirtoja $moves, joista ylimääräisiä $wasted.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'Kokeile kiekkoa $disc: $from → $to.';
  }

  @override
  String get g46TapPeg => 'Aseta kiekko napauttamalla tappia.';

  @override
  String g46MovesLeft(Object count) {
    return 'Siirtoja tästä vähintään: $count.';
  }

  @override
  String get g46BestPossible => 'Paras arvo';

  @override
  String g46PerfectBanner(Object count) {
    return 'Täydellistä — siirtoja $count';
  }

  @override
  String g46FewestFor(Object count) {
    return 'Vähin mahdollinen, kun kiekkoja on $count';
  }

  @override
  String g46FewestIs(Object count) {
    return 'Vähin mahdollinen määrä on $count';
  }

  @override
  String get g46Discs => 'Kiekot';

  @override
  String g46Peg(Object name) {
    return 'Tappi $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'kiekot $list';
  }

  @override
  String get g46HintTarget => 'vihjeen kohde';

  @override
  String get g47Objective =>
      'Kulje vasemmasta yläkulmasta oikean alakulman tähdelle.';

  @override
  String get g47Rule1 =>
      'Liiku ruutu kerrallaan pyyhkäisemällä labyrinttia tai nuolinäppäimillä.';

  @override
  String get g47Rule2 => 'Seinät estävät liikkeen — voit kulkea vain aukoista.';

  @override
  String get g47Rule3 =>
      'Jokaisessa labyrintissa on täsmälleen yksi reitti minkä tahansa kahden ruudun välillä.';

  @override
  String get g47Rule4 =>
      'Myös takaisin kulkeminen lasketaan askeliin, joten väärä käännös maksaa kaksinkertaisesti.';

  @override
  String get g47Tip1 =>
      'Vihje näyttää seuraavan siirron lyhimmällä reitillä nykyisestä paikastasi, ei alusta.';

  @override
  String get g47Tip2 =>
      'Vihjettä käyttänyttä suoritusta ei tallenneta ennätykseksi.';

  @override
  String get g47Tip3 =>
      'Yhtä seinää seuraamalla pääsee aina ulos täydellisestä labyrintista, joskin harvoin lyhintä reittiä.';

  @override
  String g47SolvedPerfect(Object count) {
    return 'Ratkaistu, askelia $count — vähin mahdollinen.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return 'Ratkaistu, askelia $steps — mahdollinen oli $optimal.';
  }

  @override
  String get g47RouteShown => 'Reitti näkyy.';

  @override
  String get g47KeepGoing => 'Jatka vain.';

  @override
  String g47TryMoving(Object direction) {
    return 'Kokeile siirtyä $direction.';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'Askelia tästä vähintään: $count.';
  }

  @override
  String get g47BackToStart => 'Takaisin alkuun';

  @override
  String get g47Steps => 'Askeleet';

  @override
  String get g47Shortest => 'Lyhin';

  @override
  String g47PerfectBanner(Object count) {
    return 'Täydellinen reitti — askelia $count';
  }

  @override
  String g47SolvedBanner(Object count) {
    return 'Ratkaistu, askelia $count';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'Lyhimmällä reitillä oli askelia $count';
  }

  @override
  String get g47NewMaze => 'Uusi labyrintti';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'Labyrintti, $size kertaa $size. Olet rivillä $row, sarakkeessa $col. Askelia maaliin: $steps.';
  }

  @override
  String get g47Solve => 'Ratkaise';

  @override
  String g47Move(Object direction) {
    return 'Siirry $direction';
  }

  @override
  String get g47Blocked => 'estetty';

  @override
  String get g48Objective =>
      'Katso, kun kaksi hakualgoritmia etsivät lyhimmän reitin samassa ruudukossa, ja huomaa, miten eri tavoin ne toimivat.';

  @override
  String get g48Rule1 =>
      'Piirrä seiniä vetämällä ruudukossa tai poista seinä napauttamalla.';

  @override
  String get g48Rule2 => 'Vihreä nurkka on lähtö ja punainen nurkka maali.';

  @override
  String get g48Rule3 => 'Leveyshaku leviää tasaisesti joka suuntaan.';

  @override
  String get g48Rule4 =>
      'A* käyttää oppaana jäljellä olevaa etäisyyttä, joten se suuntaa kohti maalia.';

  @override
  String get g48Rule5 =>
      'Molemmat palauttavat aina lyhimmän reitin — ero on siinä, paljonko työtä sen löytäminen vaatii.';

  @override
  String get g48Tip1 =>
      'Aja molemmat samassa ruudukossa nähdäksesi eron: A* tutkii yleensä vain hieman yli puolet yhtä monesta ruudusta.';

  @override
  String get g48Tip2 =>
      'Sulje käytävä seinillä, niin A* menettää etunsa — arvio auttaa vain, kun suora suunta on suunnilleen oikea.';

  @override
  String get g48Tip3 =>
      'Satunnaisissa ruudukoissa reitti pysyy aina auki, joten haku epäonnistuu vain, jos suljet sen itse.';

  @override
  String get g48Searching => 'Etsitään…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'Piirrä seinät ja aja sitten $algorithm.';
  }

  @override
  String get g48NoRouteRemove => 'Ei reittiä — poista seinä tai arvo uusi.';

  @override
  String get g48NoRoute => 'Maaliin ei ole reittiä.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm tarkisti vähemmän ruutuja kuin $other (ero $count).';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm tarkisti enemmän ruutuja kuin $other (ero $count).';
  }

  @override
  String get g48Same => 'Molemmat tarkistivat yhtä monta ruutua.';

  @override
  String g48Found(Object steps, Object cells) {
    return 'Reitti löytyi. Askelia: $steps, tarkistettuja ruutuja: $cells.';
  }

  @override
  String get g48LookedAt => 'Tutkittu';

  @override
  String get g48Route => 'Reitti';

  @override
  String get g48BestAStar => 'Paras A*';

  @override
  String g48Run(Object algorithm) {
    return 'Aja $algorithm';
  }

  @override
  String get g48Random => 'Arvo';

  @override
  String get g48Clear => 'Tyhjennä';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm: tarkistettuja ruutuja $cells, reitin askelia $steps';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: ruutuja $cells · askelia $steps';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'Ruudukko, seiniä $walls. Tutkittuja ruutuja: $cells.';
  }

  @override
  String get g48NoRouteShown => 'Reittiä ei näytetä.';

  @override
  String g48RouteOf(Object steps) {
    return 'Reitti, askelia $steps.';
  }

  @override
  String get g48BfsDesc => 'Tutkii tasaisesti joka suuntaan.';

  @override
  String get g48AStarDesc => 'Suuntaa maaliin Manhattan-etäisyyden avulla.';

  @override
  String get g49Objective =>
      'Yhdistä saaret silloilla niin, että jokaisella on täsmälleen lukunsa verran siltoja ja kaikki saaret ovat yhtä ryhmää.';

  @override
  String get g49Rule1 =>
      'Rakenna silta napauttamalla ensin yhtä saarta ja sitten toista.';

  @override
  String get g49Rule2 =>
      'Napauta samaa paria uudelleen saadaksesi kaksoissillan ja vielä kerran poistaaksesi sen.';

  @override
  String get g49Rule3 =>
      'Sillat kulkevat suoraan vaakaan tai pystyyn — eivät koskaan vinoon.';

  @override
  String get g49Rule4 =>
      'Sillat eivät saa risteytyä eivätkä kulkea saaren yli.';

  @override
  String get g49Rule5 =>
      'Saari on valmis, kun sen siltojen määrä vastaa sen lukua.';

  @override
  String get g49Tip1 =>
      'Saari, jossa on 8, tarvitsee kaksi siltaa kaikkiin neljään suuntaan, joten ne voi aina turvallisesti piirtää ensin.';

  @override
  String get g49Tip2 =>
      'Kahta vierekkäistä ykköstä ei voi koskaan yhdistää — pari jäisi erilleen muista.';

  @override
  String get g49Tip3 =>
      'Lukujen täyttäminen ei riitä: kaikkien saarten on oltava yhtä ryhmää.';

  @override
  String get g49Building => 'Pulmaa rakennetaan…';

  @override
  String get g49Connected => 'Kaikki saaret yhdistetty.';

  @override
  String g49NeedsMore(Object count) {
    return 'Napauta toista saarta — tästä puuttuu siltoja: $count.';
  }

  @override
  String get g49IslandDone =>
      'Tämä saari on valmis. Napauta toista yhdistääksesi muualle.';

  @override
  String get g49NotConnected =>
      'Luvut täyttyvät, mutta kaikki saaret eivät ole yhteydessä.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saarta tarvitsee yhä siltoja.',
      one: '$count saari tarvitsee yhä siltoja.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'Poista sillat';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'Saari rivillä $row, sarakkeessa $col, tarvitsee $needed, on $built';
  }

  @override
  String get g49Done => 'valmis';

  @override
  String get g50Objective =>
      'Täytä jokainen tyhjä ruutu nollalla tai ykkösellä sääntöjä rikkomatta.';

  @override
  String get g50Rule1 =>
      'Napauta ruutua vaihtaaksesi: tyhjä, 0, 1, taas tyhjä.';

  @override
  String get g50Rule2 =>
      'Kolmea samaa numeroa ei saa olla peräkkäin vaakaan eikä pystyyn.';

  @override
  String get g50Rule3 =>
      'Jokaisella rivillä ja sarakkeessa on yhtä monta nollaa ja ykköstä.';

  @override
  String get g50Rule4 =>
      'Kaksi riviä ei saa olla samanlaisia, eikä kaksi saraketta.';

  @override
  String get g50Rule5 =>
      'Valmiit numerot on tummennettu, eikä niitä voi muuttaa.';

  @override
  String get g50Tip1 =>
      'Pari kuten 0 0 pakottaa ykkösen molemmille puolille — etsi sitä ensin.';

  @override
  String get g50Tip2 =>
      'Kahden saman numeron väliin, 1 _ 1, on tultava toinen numero.';

  @override
  String get g50Tip3 =>
      'Kun rivillä on jo kaikki ykköset, loput ruudut ovat nollia.';

  @override
  String get g50AllRules => 'Kaikki säännöt täyttyvät.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruutua rikkoo sääntöä.',
      one: '$count ruutu rikkoo sääntöä.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'Ruudukko on täysi, mutta jokin on vialla.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruutua vielä täytettävänä.',
      one: '$count ruutu vielä täytettävänä.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'Piilota virheet';

  @override
  String get commonShowMistakes => 'Näytä virheet';

  @override
  String get commonClearEntries => 'Tyhjennä omat merkintäni';

  @override
  String get commonRevealCell => 'Paljasta ruutu';

  @override
  String get commonBreaksRule => 'rikkoo sääntöä';

  @override
  String get g51Objective =>
      'Selvitä, missä talossa kunkin luokan jokainen arvo on — ja vastaa sitten kysymykseen.';

  @override
  String get g51Rule1 =>
      'Talot ovat rivissä, numeroituina vasemmalta alkaen ykkösestä.';

  @override
  String get g51Rule2 =>
      'Klassinen on kuuluisa viiden talon arvoitus. Helppo, Keski ja Vaikea arpovat joka kerta uuden 3, 4 tai 5 talon arvoituksen.';

  @override
  String get g51Rule3 =>
      'Jokainen arvo esiintyy täsmälleen yhdessä talossa, joten ruudukon rivillä mikään arvo ei toistu.';

  @override
  String get g51Rule4 => 'Napauta ruutua selataksesi luokan arvoja.';

  @override
  String get g51Rule5 =>
      'Vihjeet riittävät määräämään yhden järjestyksen eikä muita.';

  @override
  String get g51Tip1 =>
      '”Norjalainen asuu ensimmäisessä talossa” ja ”keskitalossa juodaan maitoa” lukitsevat kumpikin yhden ruudun suoraan — aloita niistä.';

  @override
  String get g51Tip2 =>
      '”Naapurissa” tarkoittaa kumpaa tahansa puolta; ”heti vasemmalla” ei.';

  @override
  String get g51Tip3 =>
      'Vihjelista on aina napautuksen päässä, ja se korostaa vihjeet, joiden kanssa ruudukkosi on nyt ristiriidassa.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vihjettä on ristiriidassa.',
      one: '$count vihje on ristiriidassa.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice =>
      'Samaa arvoa on käytetty kahdesti samalla rivillä.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruutua vielä selvitettävänä.',
      one: '$count ruutu vielä selvitettävänä.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'Arvoitus';

  @override
  String get g51ClassicOption => 'Klassinen (5 taloa)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level ($houses taloa, aina uusi)';
  }

  @override
  String get g51ClearGrid => 'Tyhjennä ruudukko';

  @override
  String get g51StopChecking => 'Lopeta tarkistus';

  @override
  String get g51CheckWork => 'Tarkista vastaukseni';

  @override
  String get g51StartOver => 'Aloita alusta';

  @override
  String get g51NewRiddle => 'Uusi arvoitus';

  @override
  String get g51ClassicLine => 'Klassinen arvoitus · 5 taloa';

  @override
  String g51SizeLine(Object level, Object houses) {
    return 'Arvoitus: $level · taloja $houses';
  }

  @override
  String get g51Grid => 'Ruudukko';

  @override
  String get g51Clues => 'Vihjeet';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'Vihje $number. $clue';
  }

  @override
  String get g51Contradicts => 'Ruudukkosi on ristiriidassa tämän kanssa.';

  @override
  String g51House(Object number) {
    return 'Talo $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, talo $house';
  }

  @override
  String get g51UsedTwice => 'käytetty kahdesti';

  @override
  String get g51Wrong => 'väärin';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return 'Talossa $house asuu $who.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return 'Sama henkilö: $a ja $b.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return 'Naapurit vasemmalta oikealle: $a, $b.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return 'Naapureita ovat $a ja $b.';
  }

  @override
  String g51Question(Object who) {
    return 'Kuka on $who?';
  }

  @override
  String get g51ClassicQuestion => 'Kenellä on kala?';

  @override
  String get g51Classic1 => 'Britti asuu punaisessa talossa.';

  @override
  String get g51Classic2 => 'Ruotsalaisella on koiria.';

  @override
  String get g51Classic3 => 'Tanskalainen juo teetä.';

  @override
  String get g51Classic4 =>
      'Vihreä talo on heti valkoisen talon vasemmalla puolella.';

  @override
  String get g51Classic5 => 'Vihreän talon omistaja juo kahvia.';

  @override
  String get g51Classic6 => 'Marlboroa polttava pitää lintuja.';

  @override
  String get g51Classic7 => 'Keltaisen talon omistaja polttaa Dunhillia.';

  @override
  String get g51Classic8 => 'Keskimmäisen talon asukas juo maitoa.';

  @override
  String get g51Classic9 => 'Norjalainen asuu ensimmäisessä talossa.';

  @override
  String get g51Classic10 =>
      'Blendiä polttava asuu kissanomistajan naapurissa.';

  @override
  String get g51Classic11 =>
      'Hevosia pitävä asuu Dunhillia polttavan naapurissa.';

  @override
  String get g51Classic12 => 'BlueMasteria polttava juo olutta.';

  @override
  String get g51Classic13 => 'Saksalainen polttaa Princeä.';

  @override
  String get g51Classic14 => 'Norjalainen asuu sinisen talon naapurissa.';

  @override
  String get g51Classic15 => 'Blendiä polttavalla on naapuri, joka juo vettä.';

  @override
  String get g51CatNationality => 'Kotimaa';

  @override
  String get g51CatColour => 'Väri';

  @override
  String get g51CatPet => 'Lemmikki';

  @override
  String get g51CatDrink => 'Juoma';

  @override
  String get g51CatHobby => 'Harrastus';

  @override
  String get g51CatSmoke => 'Tupakka';

  @override
  String get g51VBrit => 'Britannia';

  @override
  String get g51VSwede => 'Ruotsi';

  @override
  String get g51VDane => 'Tanska';

  @override
  String get g51VNorwegian => 'Norja';

  @override
  String get g51VGerman => 'Saksa';

  @override
  String get g51VItalian => 'Italia';

  @override
  String get g51VRed => 'Punainen';

  @override
  String get g51VGreen => 'Vihreä';

  @override
  String get g51VWhite => 'Valkoinen';

  @override
  String get g51VYellow => 'Keltainen';

  @override
  String get g51VBlue => 'Sininen';

  @override
  String get g51VOrange => 'Oranssi';

  @override
  String get g51VDog => 'Koira';

  @override
  String get g51VCat => 'Kissa';

  @override
  String get g51VBird => 'Lintu';

  @override
  String get g51VHorse => 'Hevonen';

  @override
  String get g51VFish => 'Kala';

  @override
  String get g51VRabbit => 'Kani';

  @override
  String get g51VTea => 'Tee';

  @override
  String get g51VCoffee => 'Kahvi';

  @override
  String get g51VMilk => 'Maito';

  @override
  String get g51VJuice => 'Mehu';

  @override
  String get g51VWater => 'Vesi';

  @override
  String get g51VCocoa => 'Kaakao';

  @override
  String get g51VBeer => 'Olut';

  @override
  String get g51VChess => 'Shakki';

  @override
  String get g51VPainting => 'Maalaus';

  @override
  String get g51VGardening => 'Puutarha';

  @override
  String get g51VCycling => 'Pyöräily';

  @override
  String get g51VMusic => 'Musiikki';

  @override
  String get g51VReading => 'Lukeminen';

  @override
  String get g51PBrit => 'britti';

  @override
  String get g51PSwede => 'ruotsalainen';

  @override
  String get g51PDane => 'tanskalainen';

  @override
  String get g51PNorwegian => 'norjalainen';

  @override
  String get g51PGerman => 'saksalainen';

  @override
  String get g51PItalian => 'italialainen';

  @override
  String get g51PRed => 'punaisen talon asukas';

  @override
  String get g51PGreen => 'vihreän talon asukas';

  @override
  String get g51PWhite => 'valkoisen talon asukas';

  @override
  String get g51PYellow => 'keltaisen talon asukas';

  @override
  String get g51PBlue => 'sinisen talon asukas';

  @override
  String get g51POrange => 'oranssin talon asukas';

  @override
  String get g51PDog => 'koiran omistaja';

  @override
  String get g51PCat => 'kissan omistaja';

  @override
  String get g51PBird => 'linnun omistaja';

  @override
  String get g51PHorse => 'hevosen omistaja';

  @override
  String get g51PFish => 'kalan omistaja';

  @override
  String get g51PRabbit => 'kanin omistaja';

  @override
  String get g51PTea => 'teen juoja';

  @override
  String get g51PCoffee => 'kahvin juoja';

  @override
  String get g51PMilk => 'maidon juoja';

  @override
  String get g51PJuice => 'mehun juoja';

  @override
  String get g51PWater => 'veden juoja';

  @override
  String get g51PCocoa => 'kaakaon juoja';

  @override
  String get g51PChess => 'shakinpelaaja';

  @override
  String get g51PPainting => 'maalari';

  @override
  String get g51PGardening => 'puutarhuri';

  @override
  String get g51PCycling => 'pyöräilijä';

  @override
  String get g51PMusic => 'muusikko';

  @override
  String get g51PReading => 'lukija';

  @override
  String get commonClearCell => 'Tyhjennä ruutu';

  @override
  String get commonPickCellFirst => 'valitse ensin ruutu';

  @override
  String get commonRepeated => 'toistuu';

  @override
  String commonNumberButton(Object number) {
    return 'Numero $number';
  }

  @override
  String commonNumberCell(Object number) {
    return 'numero $number';
  }

  @override
  String get g52Objective =>
      'Sijoita kaksi tähteä jokaiselle riville, jokaiseen sarakkeeseen ja jokaiselle rajatulle alueelle.';

  @override
  String get g52Rule1 =>
      'Napauta ruutua kerran saadaksesi tähden, uudelleen merkitäksesi sen poissuljetuksi ja vielä kerran tyhjentääksesi.';

  @override
  String get g52Rule2 =>
      'Kaksi tähteä ei saa koskettaa toisiaan — ei edes vinosti.';

  @override
  String get g52Rule3 =>
      'Jokaisella rivillä, sarakkeessa ja alueella on täsmälleen kaksi tähteä, ei enempää.';

  @override
  String get g52Rule4 =>
      'Pisteet ovat vain omia merkintöjäsi; ne eivät vaikuta sääntöihin.';

  @override
  String get g52Tip1 =>
      'Kahteen riviin puristetun alueen on käytettävä molemmat, joten rivien muut ruudut voi sulkea pois.';

  @override
  String get g52Tip2 =>
      'Kun rivillä on kaksi tähteä, sulje loput pois — se ratkaisee yleensä viereisen alueen.';

  @override
  String get g52Tip3 =>
      'Tähti sulkee pois kaikki kahdeksan ympäröivää ruutua; se on laudan vahvin yksittäinen päättely.';

  @override
  String get g52AllStars =>
      'Jokaisella rivillä, sarakkeessa ja alueella on kaksi tähteä.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tähteä rikkoo sääntöä.',
      one: '$count tähti rikkoo sääntöä.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong =>
      'Kaikki tähdet on sijoitettu, mutta jokin on vialla.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tähteä vielä sijoitettavana.',
      one: '$count tähti vielä sijoitettavana.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'Tyhjennä merkintäni';

  @override
  String get g52Stars => 'Tähdet';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, $count tähteä',
      one: '$size×$size, $count tähti',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'Paljasta tähti';

  @override
  String g52Region(Object region) {
    return 'alue $region';
  }

  @override
  String get g52Star => 'tähti';

  @override
  String get g52RuledOut => 'poissuljettu';

  @override
  String get g53Objective =>
      'Täytä lämpömittarit niin, että rivin tai sarakkeen vieressä oleva luku vastaa niiden ruutujen määrää, joissa on elohopeaa.';

  @override
  String get g53Rule1 =>
      'Elohopea nousee pyöreästä säiliöpäästä eikä jätä koskaan rakoa.';

  @override
  String get g53Rule2 =>
      'Täytä ruutuun asti napauttamalla sitä; tyhjennä sen alapuolelle napauttamalla uudelleen.';

  @override
  String get g53Rule3 =>
      'Mittari voi jäädä tyhjäksi, täyttyä huippuun asti tai jäädä mihin tahansa väliin.';

  @override
  String get g53Rule4 =>
      'Jokainen laudan ruutu kuuluu täsmälleen yhteen mittariin.';

  @override
  String get g53Tip1 =>
      'Rivin, jonka vihje on sen leveys, on oltava kokonaan täysi, mikä lukitsee jokaisen sitä leikkaavan mittarin alaosan.';

  @override
  String get g53Tip2 =>
      'Vihje nolla tyhjentää jokaisen rivillä olevan säiliön — ja jos säiliö ei voi täyttyä, ei mikään sen yläpuolellakaan.';

  @override
  String get g53Tip3 =>
      'Etene säiliöistä: elohopean on yllettävä ruutuun ennen kuin mikään sen jälkeen voi täyttyä.';

  @override
  String get g53AllMatch => 'Kaikki rivit ja sarakkeet täsmäävät.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rivillä on liikaa elohopeaa.',
      one: '$count rivillä on liikaa elohopeaa.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count riviä ei vielä täsmää.',
      one: '$count rivi ei vielä täsmää.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'Tyhjennä kaikki mittarit';

  @override
  String get g53LinesLeft => 'Rivejä jäljellä';

  @override
  String get g53FillOne => 'Täytä yksi mittari';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'Sarake $column: tarvitaan $needed, on $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'Rivi $row: tarvitaan $needed, on $has';
  }

  @override
  String g53Thermometer(Object number) {
    return 'lämpömittari $number';
  }

  @override
  String get g53Bulb => 'säiliö';

  @override
  String get g53Tip => 'kärki';

  @override
  String get g53Middle => 'keskiosa';

  @override
  String get g53Filled => 'täytetty';

  @override
  String get g54Rule2 =>
      'Kolmea samaa numeroa ei saa olla peräkkäin vaakaan eikä pystyyn.';

  @override
  String get g54Rule5 =>
      'Tummennetut numerot on annettu, eikä niitä voi muuttaa.';

  @override
  String get g54Tip1 =>
      'Pari kuten 1 1 pakottaa nollan molemmille puolille — etsi niitä ensin.';

  @override
  String get g54Tip2 =>
      'Kahden saman numeron väliin, 0 _ 0, on tultava toinen numero.';

  @override
  String get g54Tip3 =>
      'Kaikki saavat saman päivän pulman, joten ratkaistu pysyy ratkaistuna huomiseen.';

  @override
  String get g54DailyDone => 'Päivän pulma on ratkaistu. Uusi tulee huomenna.';

  @override
  String get g54Today => 'Tänään';

  @override
  String get g54Daily => 'Päivittäin';

  @override
  String get g54Practice => 'Harjoitus';

  @override
  String g54DailyNumber(Object day) {
    return 'Päivän #$day';
  }

  @override
  String get g55Objective =>
      'Täytä ruudukko rakennusten korkeuksilla niin, että jokainen reunaluku vastaa siltä puolelta näkyvien rakennusten määrää.';

  @override
  String get g55Rule1 =>
      'Jokaisella rivillä ja sarakkeessa on jokainen korkeus 1:stä ruudukon kokoon kerran.';

  @override
  String get g55Rule2 => 'Rakennus näkyy, ellei sen edessä ole korkeampaa.';

  @override
  String get g55Rule3 =>
      'Napauta ruutua ja sitten korkeutta. Tyhjennä napauttamalla samaa korkeutta uudelleen.';

  @override
  String get g55Rule4 =>
      'Ruudukon ulkopuoliset luvut kertovat, montako rakennusta sisään katsottaessa näkyy.';

  @override
  String get g55Tip1 =>
      'Vihje 1 tarkoittaa, että korkein rakennus on aivan sillä reunalla.';

  @override
  String get g55Tip2 =>
      'Ruudukon kokoa vastaava vihje tarkoittaa tasaista nousua: 1, 2, 3 ja niin edelleen.';

  @override
  String get g55Tip3 =>
      'Vihje 2 4×4-ruudukossa sulkee korkeimman rakennuksen pois kahdesta reunaa lähimmästä ruudusta.';

  @override
  String get g55AllClues => 'Kaikki vihjeet täsmäävät.';

  @override
  String get g55HeightRepeated =>
      'Jokin korkeus toistuu rivillä tai sarakkeessa.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count riviä ei vastaa vihjettään.',
      one: '$count rivi ei vastaa vihjettään.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'Valitse ruudulle korkeus.';

  @override
  String g55HeightButton(Object height) {
    return 'Korkeus $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'korkeus $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'Ylävihje $number: näkyvissä pitäisi olla $clue, nyt $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'Alavihje $number: näkyvissä pitäisi olla $clue, nyt $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'Vasen vihje $number: näkyvissä pitäisi olla $clue, nyt $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'Oikea vihje $number: näkyvissä pitäisi olla $clue, nyt $visible';
  }

  @override
  String get g55NoMatch => 'ei täsmää';

  @override
  String get g56Objective =>
      'Täytä ruudukko niin, että jokaisella rivillä ja sarakkeessa on jokainen arvo kerran ja jokainen ruutujen välinen epäyhtälömerkki pitää.';

  @override
  String get g56Rule1 =>
      'N×N-ruudukon rivillä tai sarakkeessa on jokainen arvo 1–N kerran.';

  @override
  String get g56Rule2 =>
      'Ruutujen väliset merkit osoittavat pienempään arvoon.';

  @override
  String get g56Rule3 =>
      'Napauta ruutua ja sitten arvoa. Tyhjennä napauttamalla samaa arvoa uudelleen.';

  @override
  String get g56Rule4 =>
      'Vain osa ruuduista on annettu — merkit kantavat suurimman osan pulmasta.';

  @override
  String get g56Tip1 =>
      'Samaan suuntaan osoittavien merkkien ketju lukitsee koko jakson: 5×5:ssä a < b < c < d < e voi olla vain 1 2 3 4 5.';

  @override
  String get g56Tip2 =>
      'Merkin suuremmalla puolella oleva ruutu ei voi koskaan olla 1, eikä pienemmällä puolella oleva N.';

  @override
  String get g56Tip3 =>
      'Jokaista pulman merkkiä tarvitaan — jos voit jättää jonkin huomiotta, olet tehnyt jossain virheen.';

  @override
  String get g56AllSigns => 'Kaikki merkit pitävät.';

  @override
  String get g56ValueRepeated => 'Jokin arvo toistuu rivillä tai sarakkeessa.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count merkkiä on ristiriidassa.',
      one: '$count merkki on ristiriidassa.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'Valitse ruudulle arvo.';

  @override
  String g56ValueButton(Object value) {
    return 'Arvo $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'arvo $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'Merkki rivin $row1 sarakkeen $col1 ja rivin $row2 sarakkeen $col2 välillä: ensimmäinen on pienempi';
  }

  @override
  String get g56Contradicted => 'ristiriidassa';

  @override
  String get g57Objective =>
      'Täytä ruudukko luvuilla ykkösestä alkaen niin, että jokainen luku koskettaa seuraavaa.';

  @override
  String get g57Rule1 =>
      'Koskettaminen kattaa myös vinot, joten luvulla on enintään kahdeksan naapuria.';

  @override
  String get g57Rule2 =>
      'Jokainen ruutu käytetään täsmälleen kerran, ja jokainen luku esiintyy kerran.';

  @override
  String get g57Rule3 =>
      'Napauta ruutua ja sitten lukua. Tyhjennä napauttamalla samaa lukua uudelleen.';

  @override
  String get g57Rule4 => 'Ensimmäinen ja viimeinen luku on aina annettu.';

  @override
  String get g57Tip1 =>
      'Etene annetusta luvusta ulospäin — seuraava luku voi mennä vain sen naapureihin.';

  @override
  String get g57Tip2 =>
      'Kun kaksi annettua lukua ovat lähellä toisiaan, laske niiden väliset ruudut: väli on täytettävä täsmälleen.';

  @override
  String get g57Tip3 =>
      'Nurkkaruudulla on vain kolme naapuria, joten ketjun on yleensä kuljettava sen läpi.';

  @override
  String get g57ChainDone => 'Ketju kulkee alusta loppuun.';

  @override
  String get g57NumberTwice => 'Jotain lukua on käytetty useammin kuin kerran.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lukua ei kosketa seuraavaa.',
      one: '$count luku ei kosketa seuraavaa.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'Valitse ruudulle luku.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruutua jäljellä — seuraava on $next.',
      one: '$count ruutu jäljellä — seuraava on $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'jo sijoitettu';

  @override
  String get g57NextNeeded => 'seuraavaksi tarvitaan';

  @override
  String get g57NotTouchingNext => 'ei kosketa seuraavaa';

  @override
  String get g58Objective =>
      'Täytä ruudukko luvuilla ykkösestä alkaen niin, että jokainen luku on seuraavansa vieressä.';

  @override
  String get g58Rule1 =>
      'Vieressä tarkoittaa vain vaakaan tai pystyyn — vinottaisia ei lasketa.';

  @override
  String get g58Tip1 =>
      'Kun suuntia on vain neljä, nurkkaruudulla on kaksi naapuria — ketjun on käännyttävä siinä.';

  @override
  String get g58Tip2 =>
      'Kahden annetun luvun välissä, joiden ero on kaksi, on täsmälleen yksi ruutu, ja sen on kosketettava molempia.';

  @override
  String get g58Tip3 =>
      'Tämä on Hidato ilman vinosuuntia, joten jokainen askel on paljon pakotetumpi.';

  @override
  String get g59Objective =>
      'Täytä ruudukko niin, että jokaisella rivillä ja sarakkeessa on jokainen numero kerran ja jokainen häkki antaa tavoitelukunsa.';

  @override
  String get g59Rule1 => 'Napauta ruutua ja sitten numeroa sijoittaaksesi sen.';

  @override
  String get g59Rule2 =>
      'Häkki on lihavoidulla reunalla rajattu ryhmä; sen merkinnässä laskutoimitus on ensin, kuten +12 tai ×24.';

  @override
  String get g59Rule3 => 'Vähennys- ja jakolasku toimivat kummin päin tahansa.';

  @override
  String get g59Rule4 =>
      'Häkki, jossa on pelkkä luku, sisältää yksinkertaisesti sen numeron.';

  @override
  String get g59Tip1 =>
      'Kahden ruudun häkkiin, jolla on suuri tulo, sopii yleensä vain yksi pari.';

  @override
  String get g59Tip2 =>
      'Aloita sieltä, missä häkki ja lähes täysi rivi kohtaavat — häkki rajaa numeron ja rivi sulkee loput pois.';

  @override
  String get g59Tip3 =>
      'Calcudoku on sama pulma kuin Laskuhäkit, mutta laskutoimitus kirjoitetaan ensin.';

  @override
  String get g60Objective =>
      'Täytä jokainen alue luvuilla ykkösestä alueen kokoon niin, ettei kahdessa toisiaan koskettavassa ruudussa ole samaa lukua.';

  @override
  String get g60Rule1 =>
      'Kolmen ruudun alueella on luvut 1, 2 ja 3 — kukin täsmälleen kerran.';

  @override
  String get g60Rule2 =>
      'Koskettaminen kattaa myös vinot, joten luvulla on enintään kahdeksan naapuria, joissa sitä ei saa toistaa.';

  @override
  String get g60Rule4 => 'Annetut luvut on lihavoitu, eikä niitä voi muuttaa.';

  @override
  String get g60Tip1 =>
      'Aloita pienimmistä alueista. Kahden ruudun alueella on vain kaksi järjestystä.';

  @override
  String get g60Tip2 =>
      'Ykkönen sulkee ykkösen pois kaikista kahdeksasta ympäröivästä ruudusta, mikä usein ratkaisee viereisen alueen heti.';

  @override
  String get g60Tip3 =>
      'Kun suuri alue kiertää pienen, pieni ratkeaa yleensä ensin.';

  @override
  String get g60AllRegions => 'Kaikki alueet on täytetty oikein.';

  @override
  String get g60RepeatedInRegion => 'Jokin luku toistuu alueen sisällä.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count koskettavaa ruutuparia sisältää saman luvun.',
      one: '$count koskettava ruutupari sisältää saman luvun.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'Alueella on luvut 1–$highest — valitse yksi.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruutua jäljellä.',
      one: '$count ruutu jäljellä.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'liian suuri tälle alueelle';

  @override
  String g60Region(Object region, Object size) {
    return 'alue $region, ruutuja $size';
  }

  @override
  String get g61Objective =>
      'Jaa koko ruudukko alueisiin, yksi kunkin pisteen ympärille, niin että jokainen alue näyttää samalta puolikierroksen jälkeen pisteensä ympäri.';

  @override
  String get g61Rule1 =>
      'Jokainen ruutu kuuluu täsmälleen yhteen alueeseen, ja jokaisella alueella on täsmälleen yksi piste.';

  @override
  String get g61Rule2 =>
      'Alueen on pysyttävä samana, kun sitä käännetään 180° oman pisteensä ympäri.';

  @override
  String get g61Rule3 =>
      'Alueen on oltava yhtenäinen — vain kulmasta koskettavat ruudut eivät ole yhteydessä.';

  @override
  String get g61Rule4 =>
      'Napauta ruutua antaaksesi sen lähimmälle galaksille, joka voi ottaa sen. Selaa muita napauttamalla uudelleen ja tyhjennä pitkällä painalluksella.';

  @override
  String get g61Tip1 =>
      'Jokainen napautus valtaa ruudun ja sen peilikuvan kerralla, joten sijoitat aina symmetrisen parin.';

  @override
  String get g61Tip2 =>
      'Aloita nurkista ja reunoista. Reunan lähellä oleva ruutu voi kuulua vain saman reunan lähellä olevalle pisteelle, joten vaihtoehtoja on usein vain yksi.';

  @override
  String get g61Tip3 =>
      'Ruudun keskellä oleva piste voi omistaa ruudun yksin; reunalla tai kulmassa oleva piste omistaa aina vähintään kaksi tai neljä.';

  @override
  String get g61AllWhole => 'Kaikki galaksit ovat ehjiä ja symmetrisiä.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count galaksia ei ole yhtenäisiä.',
      one: '$count galaksi ei ole yhtenäinen.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruudulta puuttuu peilikuva galaksistaan.',
      one: '$count ruudulta puuttuu peilikuva galaksistaan.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => 'Kaikki ruudut on vallattu — tarkista muodot.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruutua vielä vallattavana. Täytät galaksia $galaxy.',
      one: '$count ruutu vielä vallattavana. Täytät galaksia $galaxy.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'Tyhjennä valtaukseni';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count galaksia',
      one: '$size×$size · $count galaksi',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return 'Galaksi $number';
  }

  @override
  String g61GalaxyCell(Object number) {
    return 'galaksi $number';
  }

  @override
  String get g61Unclaimed => 'vapaa';

  @override
  String get g61Dot => 'piste';

  @override
  String g61OutOfReach(Object number) {
    return 'ei galaksin $number ulottuvilla';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vaihtoehtoa',
      one: '$count vaihtoehto',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'Väritä jokainen ruutu vaaleaksi tai tummaksi niin, että kumpikin väri muodostaa yhtenäisen alueen eikä mikään 2×2-neliö ole kokonaan yksivärinen.';

  @override
  String get g62Rule1 =>
      'Yhtenäinen tarkoittaa sivuista kiinni olevaa — kulmasta koskettaminen ei riitä.';

  @override
  String get g62Rule2 =>
      'Jokainen ruutu saa jommankumman värin; yhtään ei jää tyhjäksi.';

  @override
  String get g62Rule3 =>
      'Napauta ruutua vaihtaaksesi: tyhjä, vaalea, tumma, tyhjä.';

  @override
  String get g62Rule4 => 'Annetut ruudut on merkitty, eikä niitä voi muuttaa.';

  @override
  String get g62Tip1 =>
      'Etsi ruutu, jossa yksi väri tekisi 2×2-lohkon. Silloin toinen väri on pakollinen.';

  @override
  String get g62Tip2 =>
      'Väriä ei voi eristää. Jos ruudun värittäminen katkaisisi alueen kahtia, sen on oltava toista väriä.';

  @override
  String get g62Tip3 =>
      'Nurkat ovat hyvä alku: nurkka ja sen kaksi naapuria ratkaisevat usein toisensa.';

  @override
  String get g62AllWhole =>
      'Molemmat alueet ovat yhtenäisiä, eikä 2×2-lohkoja ole.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 2×2-neliötä on kokonaan yhtä väriä.',
      one: '$count 2×2-neliö on kokonaan yhtä väriä.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'Vaalea alue on useampana palana.';

  @override
  String get g62DarkSplit => 'Tumma alue on useampana palana.';

  @override
  String get g62BothSplit => 'Molemmat alueet ovat useampana palana.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruutua vielä värittämättä.',
      one: '$count ruutu vielä värittämättä.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'Tyhjennä värini';

  @override
  String get g62Light => 'vaalea';

  @override
  String get g62Dark => 'tumma';

  @override
  String get g62InBlock => 'yksivärisessä 2×2-neliössä';

  @override
  String get g63Objective =>
      'Täysi dominosarja on asetettu kuvapuoli ylöspäin, mutta nappuloiden väliset rajat puuttuvat. Löydä jokainen nappula yhdistämällä vierekkäisiä ruutuja.';

  @override
  String get g63Rule1 =>
      'Jokainen domino peittää kaksi ruutua, joilla on yhteinen sivu.';

  @override
  String get g63Rule2 =>
      'Sarjan jokainen domino esiintyy täsmälleen kerran, joten kaksi paria ei saa olla samanlaisia.';

  @override
  String get g63Rule3 => 'Jokainen ruutu kuuluu täsmälleen yhteen dominoon.';

  @override
  String get g63Rule4 =>
      'Yhdistä pari napauttamalla ruutua ja sitten naapuria; pura se napauttamalla paritettua ruutua kahdesti.';

  @override
  String get g63Tip1 =>
      'Aloita lukuparista, joka esiintyy koko ruudukossa vain kerran — sillä dominolla on vain yksi mahdollinen paikka.';

  @override
  String get g63Tip2 =>
      'Alla oleva lista näyttää, mitä dominoita vielä puuttuu. Harvassa paikassa esiintyvä luku kannattaa tutkia.';

  @override
  String get g63Tip3 =>
      'Nurkkaruudulla on vain kaksi naapuria, joten se ratkeaa usein varhain.';

  @override
  String get g63AllFound => 'Kaikki dominot on löydetty.';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'Olet käyttänyt useammin kuin kerran: $dominoes.';
  }

  @override
  String get g63TapNeighbour => 'Napauta nyt viereistä ruutua.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dominoa vielä löytämättä.',
      one: '$count domino vielä löytämättä.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'Tyhjennä parini';

  @override
  String g63Set(Object range) {
    return 'Sarja $range';
  }

  @override
  String get g63RevealDomino => 'Paljasta domino';

  @override
  String g63Domino(Object low, Object high) {
    return 'Domino $low $high';
  }

  @override
  String get g63ToFind => 'vielä löytämättä';

  @override
  String get g63Found => 'löydetty';

  @override
  String get g63Paired => 'paritettu';

  @override
  String get g63Unpaired => 'parittamaton';

  @override
  String get g63Duplicate => 'tupladomino';

  @override
  String get g64Objective =>
      'Piirrä yksi suljettu lenkki ympyröiden kautta. Lenkki kulkee vierekkäisten ruutujen välillä, ei koskaan risteä itsensä kanssa eikä sen tarvitse käydä jokaisessa ruudussa.';

  @override
  String get g64Rule1 =>
      'Valkoinen ympyrä: lenkki kulkee suoraan läpi, ja sen on käännyttävä ainakin toisessa viereisistä ruuduista.';

  @override
  String get g64Rule2 =>
      'Musta ympyrä: lenkki kääntyy ympyrässä, ja sen on kuljettava suoraan kummankin puolen ruudun läpi.';

  @override
  String get g64Rule3 =>
      'Piirrä tai pyyhi osuus napauttamalla kahden vierekkäisen ruudun väliä.';

  @override
  String get g64Rule4 => 'Jokaisen ympyrän on oltava lenkillä.';

  @override
  String get g64Tip1 =>
      'Ruudukon reunalla olevalla mustalla ympyrällä on vain yksi tapa kääntyä, joten aloita siitä.';

  @override
  String get g64Tip2 =>
      'Kahden vierekkäisen valkoisen ympyrän on kummankin mentävä suoraan, joten lenkki kulkee suoraan molempien läpi ja kääntyy heti niiden jälkeen.';

  @override
  String get g64Tip3 =>
      'Musta ympyrä tarvitsee kaksi vapaata suoraa ruutua kummallekin puolelle, joten se ei voi olla reunan vieressä kulkusuuntaan nähden.';

  @override
  String get g64AllDone => 'Yksi lenkki, ja kaikki ympyrät täyttyvät.';

  @override
  String get g64TapBetween => 'Piirrä osuus napauttamalla kahden ruudun väliä.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruudussa on yli kaksi osuutta.',
      one: '$count ruudussa on yli kaksi osuutta.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count irtonaista päätä — lenkin on sulkeuduttava.',
      one: '$count irtonainen pää — lenkin on sulkeuduttava.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ympyrää ei täyty.',
      one: '$count ympyrä ei täyty.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osuutta piirretty.',
      one: '$count osuus piirretty.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'Pyyhi lenkkini';

  @override
  String get g64Circles => 'Ympyrät';

  @override
  String get g64RevealSegment => 'Paljasta osuus';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'Osuus rivin $row1 sarakkeen $col1 ja rivin $row2 sarakkeen $col2 välillä';
  }

  @override
  String get g64Drawn => 'piirretty';

  @override
  String get g65Objective =>
      'Tummenna ruutuja niin, että jokaista numeroitua kulmaa koskettaa täsmälleen niin monta tummennettua ruutua ja kaikki tummentamattomat ruudut pysyvät yhteydessä.';

  @override
  String get g65Rule1 =>
      'Luku on kulmassa, ei ruudussa, ja se laskee kulman ympärillä olevat ruudut — ruudukon sisällä neljä, reunalla kaksi ja nurkassa yhden.';

  @override
  String get g65Rule2 =>
      'Tummentamattomat ruudut muodostavat puron, jonka on oltava yhtenäinen: ruudut kiinni sivuista, ei koskaan vain kulmasta.';

  @override
  String get g65Rule3 =>
      'Napauta ruutua vaihtaaksesi: tyhjä, tummennettu, avoin, tyhjä.';

  @override
  String get g65Rule4 =>
      'Ruudun merkitseminen avoimeksi on muistiinpano itsellesi, ja puro arvioidaan sen perusteella.';

  @override
  String get g65Tip1 =>
      '0 ratkaisee kaikki sen ympärillä olevat ruudut kerralla, ja 4 tekee samoin.';

  @override
  String get g65Tip2 =>
      'Ruudukon nurkka koskettaa yhtä ruutua, joten sen luku on suoraan vastaus sille ruudulle.';

  @override
  String get g65Tip3 =>
      'Varo tummennettua vinoriviä: vain kulmasta kohtaavat ruudut eivät yhdistä puroa, joten vinorivi katkaisee sen kahtia.';

  @override
  String get g65AllDone => 'Kaikki kulmat täsmäävät ja puro on ehjä.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kulmaa ei voi enää täyttää.',
      one: '$count kulmaa ei voi enää täyttää.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'Puro on useampana palana.';

  @override
  String get g65AllDecided => 'Kaikki ruudut on päätetty — tarkista kulmat.';

  @override
  String get g65ClearShading => 'Poista tummennukseni';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'Kulma $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => 'ei voi täyttää';

  @override
  String get g65Clear => 'avoin';

  @override
  String get g65BesideBroken => 'kulman vieressä, jota ei voi täyttää';

  @override
  String get commonTurn => 'Käännä';

  @override
  String get commonFlip => 'Peilaa';

  @override
  String get commonPickPieceFirst => 'Valitse ensin pala.';

  @override
  String get commonPieceNoFit => 'Se pala ei mahdu siihen.';

  @override
  String commonPiece(Object name) {
    return 'Pala $name';
  }

  @override
  String get commonInTray => 'tarjottimella';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'laudalla, rivi $row, sarake $col';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'kierto $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return 'Paloja asetettu: $placed/$total.';
  }

  @override
  String get g66Objective =>
      'Tummenna jokaisen luvun ympärille luvun kokoinen suorakulmio niin, että tummentamaton vesi pysyy yhtenäisenä.';

  @override
  String get g66Rule1 =>
      'Jokainen tummennettu lohko on suorakulmio, jossa on täsmälleen yksi luku ja jonka pinta-ala vastaa sitä.';

  @override
  String get g66Rule2 =>
      'Kaksi tummennettua suorakulmiota ei koskaan kosketa toisiaan, ei edes kulmasta.';

  @override
  String get g66Rule3 =>
      'Tummentamattomien ruutujen on oltava kaikki yhteydessä sivuista.';

  @override
  String get g66Rule4 => 'Mikään 2×2-lohko ei saa olla kokonaan tummentamaton.';

  @override
  String get g66Rule5 =>
      'Napauta ruutua vaihtaaksesi: tyhjä, vesi, tummennettu, tyhjä.';

  @override
  String get g66Tip1 =>
      'Ykkönen on oma suorakulmionsa, joten kaikki sen ympärillä olevat ruudut ovat vettä.';

  @override
  String get g66Tip2 =>
      '2×2-sääntö tekee varsinaisen työn: jos 2×2-alue on vettä, suorakulmion on ulotuttava siihen.';

  @override
  String get g66Tip3 =>
      'Reunan lähellä olevalla luvulla on vähemmän muotoja — ruudun päässä reunasta oleva 6 voi olla vain 2×3.';

  @override
  String get g66AllDone => 'Kaikki suorakulmiot sopivat ja vesi on yhtenäinen.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 2×2-lohkoa on kokonaan vettä.',
      one: '$count 2×2-lohko on kokonaan vettä.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'Jokin tummennettu lohko ei ole suorakulmio.';

  @override
  String get g66WrongNumber => 'Jokin tummennettu lohko ei vastaa lukuaan.';

  @override
  String get g66CornerTouch => 'Kaksi tummennettua lohkoa kohtaa kulmasta.';

  @override
  String get g66WaterSplit => 'Vesi on useampana palana.';

  @override
  String get g66AllDecided =>
      'Kaikki ruudut on päätetty — tarkista suorakulmiot.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruutua vielä ratkaisematta.',
      one: '$count ruutu vielä ratkaisematta.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'vesi';

  @override
  String get g67Objective =>
      'Sijoita mustia kolmioita valkoisiin ruutuihin niin, että jokainen jäljelle jäävä valkoinen alue on suorakulmio — suora tai 45° kallistettu.';

  @override
  String get g67Rule1 =>
      'Kolmio täyttää puolet ruudusta kulmasta kulmaan leikattuna. Ruutuun mahtuu enintään yksi.';

  @override
  String get g67Rule2 =>
      'Mustalla seinällä oleva luku laskee aivan sen vieressä olevien ruutujen kolmiot.';

  @override
  String get g67Rule3 =>
      'Aseta kolmio ruudun kulmaan napauttamalla kulman läheltä; poista se napauttamalla samaa kulmaa uudelleen.';

  @override
  String get g67Rule4 =>
      'Merkitse ruutu pisteellä napauttamalla sen keskeltä, muistiinpanoksi, ettei sinne tule kolmiota.';

  @override
  String get g67Tip1 =>
      '0 tarkoittaa, että jokainen viereinen ruutu jää kokonaan valkoiseksi.';

  @override
  String get g67Tip2 =>
      'Kallistetut suorakulmiot rakentuvat kolmioista reunaa myöten — pienin vinoneliö vaatii neljä.';

  @override
  String get g67Tip3 =>
      'Valkoinen kulma ei koskaan voi olla terävä: jos alue päättyisi 45° kiilaan, jokin lähellä on vialla.';

  @override
  String get g67AllDone => 'Jokainen valkoinen alue on suorakulmio.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lukua ei voi enää täyttää.',
      one: '$count lukua ei voi enää täyttää.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle =>
      'Jokin valkoinen alue ei voi enää olla suorakulmio.';

  @override
  String get g67TapCorner => 'Aseta kolmio napauttamalla ruudun kulmaa.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kolmiota asetettu.',
      one: '$count kolmio asetettu.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'Poista kolmioni';

  @override
  String get g67Triangles => 'Kolmiot';

  @override
  String g67WallNumbered(Object number) {
    return 'seinä, luku $number';
  }

  @override
  String get g67CannotMeet => 'ei voi täyttää';

  @override
  String get commonSatisfied => 'täyttyy';

  @override
  String get g67TriNE => 'kolmio koilliskulmassa';

  @override
  String get g67TriSE => 'kolmio kaakkoiskulmassa';

  @override
  String get g67TriSW => 'kolmio lounaiskulmassa';

  @override
  String get g67TriNW => 'kolmio luoteiskulmassa';

  @override
  String get g67Dotted => 'pisteellä';

  @override
  String get g67BreaksRectangle => 'rikkoo suorakulmion';

  @override
  String get g68Objective =>
      'Sovita palat laudalle ja tyhjennä rivejä niin kauan kuin voit.';

  @override
  String get g68Rule1 =>
      'Vedä pala tarjottimelta laudalle. Tai napauta palaa ja sitten kohtaa, johon sen keskikohta tulee.';

  @override
  String get g68Rule2 =>
      'Rivi tai sarake, jonka jokainen ruutu on täytetty, tyhjenee heti.';

  @override
  String get g68Rule3 =>
      'Paloja ei voi kääntää. Uudet kolme tulevat, kun kaikki kolme on sijoitettu.';

  @override
  String get g68Rule4 =>
      'Peli päättyy, kun yksikään jäljellä oleva pala ei mahdu.';

  @override
  String get g68Rule5 =>
      'Jokainen sijoitettu ruutu antaa 1 pisteen. Rivi antaa 10, ja useamman tyhjentäminen kerralla enemmän: 30 kahdesta, 60 kolmesta.';

  @override
  String get g68Tip1 =>
      'Jätä tilaa isolle 3×3-neliölle ja viiden suoralle — ne vievät eniten tilaa.';

  @override
  String get g68Tip2 =>
      'Rivin ja sarakkeen tyhjentäminen yhdessä lasketaan kahdeksi riviksi.';

  @override
  String get g68NoRoom => 'Yksikään pala ei enää mahdu.';

  @override
  String get g68TapMiddle => 'Napauta kohtaa, johon palan keskikohta tulee.';

  @override
  String get g68DragHint =>
      'Vedä pala laudalle tai napauta palaa ja sitten ruutua.';

  @override
  String get g68Lines => 'Rivit';

  @override
  String get g68NoRoomBanner => 'Ei tilaa enää';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lopputulos: $score · $count riviä',
      one: 'Lopputulos: $score · $count rivi',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'täytetty';

  @override
  String g68PieceOf(Object number) {
    return 'Pala $number/3';
  }

  @override
  String get g68Placed => 'sijoitettu';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruutua',
      one: '$count ruutu',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return 'leveys $width, korkeus $height';
  }

  @override
  String get g68FitsNowhere => 'ei mahdu mihinkään';

  @override
  String get g69Objective =>
      'Täytä tumma varjokuvio täsmälleen kaikilla seitsemällä palalla: kaksi suurta kolmiota, keskikokoinen kolmio, kaksi pientä kolmiota, neliö ja suunnikas.';

  @override
  String get g69Rule1 =>
      'Vedä pala tarjottimelta laudalle tai napauta palaa ja sitten lautaa.';

  @override
  String get g69Rule2 =>
      'Siirrä laudalla olevaa palaa vetämällä. Valitse se napauttamalla.';

  @override
  String get g69Rule3 =>
      'Käännä valittua palaa neljänneskierros, peilaa se tai palauta se tarjottimelle laudan alla olevilla painikkeilla.';

  @override
  String get g69Rule4 =>
      'Palat eivät saa mennä päällekkäin eivätkä ulottua kuvion yli. Mikä tahansa kuvion täyttävä asettelu kelpaa.';

  @override
  String get g69Tip1 =>
      'Aseta ensin kaksi suurta kolmiota — ne ratkaisevat suurimman osan muodosta.';

  @override
  String get g69Tip2 => 'Vain suunnikas muuttuu, kun sen peilaa.';

  @override
  String get g69Tip3 =>
      'Kuvio on piirretty 45° käännettynä tavalliseen kuvaan nähden, joten klassinen neliö seisoo kulmallaan.';

  @override
  String get g69Filled => 'Varjokuvio on täytetty.';

  @override
  String get g69Overlap => 'Kaksi palaa on päällekkäin.';

  @override
  String get g69Spill => 'Jokin pala ulottuu kuvion yli.';

  @override
  String get g69DragHint => 'Vedä pala varjokuvioon.';

  @override
  String get g69BackToTray => 'Takaisin tarjottimelle';

  @override
  String g69Board(Object name, Object covered) {
    return 'Lauta, varjokuvio $name, peitetty $covered/32 osaa';
  }

  @override
  String get g69PieceLarge => 'suuri kolmio';

  @override
  String get g69PieceMedium => 'keskikokoinen kolmio';

  @override
  String get g69PieceSmall => 'pieni kolmio';

  @override
  String get g69PieceSquare => 'neliö';

  @override
  String get g69PieceParallelogram => 'suunnikas';

  @override
  String get g69Square => 'Neliö';

  @override
  String get g69Rectangle => 'Suorakulmio';

  @override
  String get g69Triangle => 'Kolmio';

  @override
  String get g69Parallelogram => 'Suunnikas';

  @override
  String get g69Trapezoid => 'Trapetsi';

  @override
  String get g69House => 'Talo';

  @override
  String get g69Arrow => 'Nuoli';

  @override
  String get g69Hexagon => 'Kuusikulmio';

  @override
  String get g69Sailboat => 'Purjevene';

  @override
  String get g69Tent => 'Teltta';

  @override
  String get g69Steps => 'Portaat';

  @override
  String get g69Bridge => 'Silta';

  @override
  String get g69LetterT => 'T-kirjain';

  @override
  String get g69Boot => 'Saapas';

  @override
  String get g69Rocket => 'Raketti';

  @override
  String get g69Hourglass => 'Tiimalasi';

  @override
  String get g69Lamp => 'Lamppu';

  @override
  String get g69Chevron => 'Kulma';

  @override
  String get g69Signpost => 'Tienviitta';

  @override
  String get g69Turtle => 'Kilpikonna';

  @override
  String get g70Objective =>
      'Sovita kaikki kaksitoista pentominoa suorakulmioon ilman rakoja ja päällekkäisyyksiä.';

  @override
  String get g70Rule1 =>
      'Valitse pala tarjottimelta. Käännä tai peilaa se painikkeilla ja vedä se sitten laudalle tai napauta kohtaa, johon sen keskikohta tulee.';

  @override
  String get g70Rule2 => 'Poimi pala takaisin napauttamalla sitä laudalla.';

  @override
  String get g70Rule3 =>
      'Jokaisella laudalla on täsmälleen 60 ruutua — kaksitoista viiden palaa.';

  @override
  String get g70Rule4 =>
      'Kello käynnistyy ensimmäisestä palasta. Paras aikasi tallennetaan jokaiselle laudalle erikseen.';

  @override
  String get g70Tip1 =>
      'Täytä ensin nurkat ja reunat; X ja U ovat siellä hankalia.';

  @override
  String get g70Tip2 =>
      'Suljettua rakoa, jonka koko ei ole viiden monikerta, ei voi koskaan täyttää — vihje kertoo, kun palojasi ei voi enää täydentää.';

  @override
  String get g70Tip3 =>
      '3×20:llä on vain kaksi ratkaisua. 6×10:llä niitä on 2 339.';

  @override
  String get g70NoAnswer =>
      'Kaikki palat eivät voi jäädä — yksikään ratkaisu ei säilytä niitä.';

  @override
  String get commonHintTimeout =>
      'Vihjettä ei löytynyt ajoissa. Yritä uudelleen.';

  @override
  String get g70AllFit => 'Kaikki kaksitoista palaa mahtuvat.';

  @override
  String get g70TurnHint =>
      'Käännä tai peilaa, vedä sitten laudalle tai napauta kohtaa.';

  @override
  String commonLevelNumber(Object number) {
    return 'Taso $number';
  }

  @override
  String get commonLevelPrevious => 'Edellinen taso';

  @override
  String get commonLevelNext => 'Seuraava taso';

  @override
  String get commonRestartDeal => 'Aloita tämä jako alusta';

  @override
  String get commonPar => 'Par';

  @override
  String commonParIs(Object par) {
    return 'Par on $par.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'Täydellinen ratkaisu — par on $par.';
  }

  @override
  String get commonColorTeal => 'Sinivihreä';

  @override
  String get commonColorIndigo => 'Indigo';

  @override
  String get commonColorBrown => 'Ruskea';

  @override
  String get commonColorSilver => 'Hopea';

  @override
  String get g71Objective =>
      'Kaada, kunnes jokaisessa putkessa on vain yhtä väriä.';

  @override
  String get g71Rule1 =>
      'Napauta putkea ja sitten kohdetta. Päällimmäinen väri valuu niin paljon kuin mahtuu.';

  @override
  String get g71Rule2 => 'Voit kaataa saman värin päälle tai tyhjään putkeen.';

  @override
  String get g71Rule3 => 'Kumoa peruu siirron. Jokaisen jaon voi ratkaista.';

  @override
  String get g71Tip1 => 'Pidä yksi varaputki tyhjänä niin pitkään kuin voit.';

  @override
  String get g71Tip2 =>
      'Jos jäät jumiin, vihje kertoo, voiko asemaa vielä ratkaista.';

  @override
  String get g71BallNoFit => 'Pallo ei voi mennä sinne.';

  @override
  String get g71PourNoFit => 'Sitä ei voi kaataa sinne.';

  @override
  String get g71DeadEnd => 'Tätä asemaa ei voi ratkaista — kumoa siirtoja.';

  @override
  String get g71AllSorted => 'Kaikki putket on lajiteltu.';

  @override
  String get g71NoMoves => 'Ei siirtoja — kumoa tai aloita alusta.';

  @override
  String get g71TapBallTarget => 'Napauta nyt kohtaa, johon ylin pallo menee.';

  @override
  String get g71TapPourTarget => 'Napauta nyt kaatokohtaa.';

  @override
  String get g71TapTube =>
      'Napauta putkea ja sitten putkea, johon ylin väri siirretään.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lajiteltu $count siirrolla',
      one: 'Lajiteltu $count siirrolla',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return 'Putki $number/$count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'alhaalta ylös: $colours';
  }

  @override
  String get g71Complete => 'valmis';

  @override
  String get g72Objective =>
      'Kaada, kunnes jokaisessa putkessa on vain yhtä väriä, taso kerrallaan.';

  @override
  String get g72Rule3 =>
      'Jokainen taso on kiinteä pulma — aluksi kuusi väriä, lopussa kaksitoista. Kaikki voi ratkaista.';

  @override
  String get g72Tip1 =>
      'Täytä jokin putki yhdellä värillä varhain: se vapauttaa tilaa muille.';

  @override
  String get g72Tip2 => 'Tarkista vihjeellä, voiko asemaa vielä ratkaista.';

  @override
  String get g73Objective =>
      'Siirrä palloja, kunnes jokaisessa putkessa on vain yhtä väriä.';

  @override
  String get g73Rule1 =>
      'Napauta putkea ja sitten kohtaa, johon sen ylin pallo menee. Yksi pallo siirtyy kerrallaan.';

  @override
  String get g73Rule2 =>
      'Pallon voi siirtää samanvärisen pallon päälle tai tyhjään putkeen.';

  @override
  String get g73Tip1 =>
      'Yhden pallon siirtäminen kerralla vie enemmän siirtoja kuin kaataminen — suunnittele järjestys ennen varaputken täyttämistä.';

  @override
  String get g74Objective =>
      'Hyppää tapeilla, kunnes jäljellä on yksi — keskireiässä.';

  @override
  String get g74Rule1 =>
      'Napauta tappia ja sitten tyhjää reikää kahden askeleen päässä ylhäällä, alhaalla, vasemmalla tai oikealla. Ylihypätty tappi poistuu.';

  @override
  String get g74Rule2 =>
      'Peli päättyy, kun hyppyjä ei enää ole. Yksi tappi keskellä on täydellinen lopputulos; mitä vähemmän tappeja jää, sen parempi.';

  @override
  String get g74Rule3 => 'Kumoa peruu hypyn.';

  @override
  String get g74Tip1 => 'Tyhjennä ristin sakarat ennen keskustaa.';

  @override
  String get g74Tip2 =>
      'Sakaran nurkkaan yksin jäävään tappiin ei enää koskaan päästä.';

  @override
  String get g74NoJump => 'Tällä tapilla ei ole hyppyä.';

  @override
  String get g74BadJump => 'Tappi hyppää yhden naapurin yli tyhjään reikään.';

  @override
  String get g74DeadEnd => 'Tätä asemaa ei voi viedä loppuun — kumoa hyppyjä.';

  @override
  String get g74HintTimeout =>
      'Vihjettä ei löytynyt ajoissa. Kumoa ja yritä uudelleen.';

  @override
  String get g74Solved => 'Yksi tappi jäljellä maalireiässä.';

  @override
  String get g74NotOnFinish => 'Yksi tappi jäljellä — mutta ei maalireiässä.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ei hyppyjä. $count tappia jäljellä.',
      one: 'Ei hyppyjä. $count tappi jäljellä.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'Hyppää napauttamalla korostettua reikää.';

  @override
  String get g74TapPeg => 'Napauta tappia ja sitten reikää, johon se hyppää.';

  @override
  String get g74Pegs => 'Tapit';

  @override
  String get g74Jumps => 'Hypyt';

  @override
  String g74LeftCount(Object count) {
    return '$count jäljellä';
  }

  @override
  String get g74SolvedBang => 'Ratkaistu!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tappia jäljellä',
      one: '$count tappi jäljellä',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'Viimeinen tappi on maalireiässä.';

  @override
  String get g74UndoTryAnother => 'Kumoa ja kokeile toista tapaa.';

  @override
  String get g74NextPattern => 'Seuraava kuvio';

  @override
  String get g74PatternPrevious => 'Edellinen kuvio';

  @override
  String get g74PatternNext => 'Seuraava kuvio';

  @override
  String get g74Peg => 'tappi';

  @override
  String get g74FinishHole => 'maalireikä';

  @override
  String get g74CanLand => 'tähän voi hypätä';

  @override
  String get g75Objective =>
      'Vähennä jokainen kuvio yhteen tappiin, joka on timantin keskellä.';

  @override
  String get g75Rule2 =>
      'Jokainen taso alkaa eri kuviosta. Viimeisen tapin on päädyttävä keskellä olevaan rengastettuun reikään.';

  @override
  String get g75Rule3 => 'Kumoa peruu hypyn. Jokaisen kuvion voi ratkaista.';

  @override
  String get g75Tip1 =>
      'Etene ulkoa sisään: kaukana keskustasta olevat tapit tarvitsevat eniten apua takaisin.';

  @override
  String get g75Tip2 =>
      'Vihje kertoo myös, kun asemaa ei voi enää viedä loppuun.';

  @override
  String get g75Cross => 'Risti';

  @override
  String get g75LowCross => 'Matala risti';

  @override
  String get g75LongCross => 'Pitkä risti';

  @override
  String get g75Plus => 'Plus';

  @override
  String get g75Tee => 'T-kuvio';

  @override
  String get g75Arrow => 'Nuoli';

  @override
  String get g75Fountain => 'Lähde';

  @override
  String get g75Ring => 'Rengas';

  @override
  String get g75Pyramid => 'Pyramidi';

  @override
  String get g75Hourglass => 'Tiimalasi';

  @override
  String get g75Window => 'Ikkuna';

  @override
  String get g75Diamond => 'Timantti';

  @override
  String get g75Square => 'Neliö';

  @override
  String get g76Objective =>
      'Liu’uta muut autot tieltä, jotta punainen auto pääsee ajamaan ulos oikealta.';

  @override
  String get g76Rule1 =>
      'Autot liukuvat vain eteen- ja taaksepäin omalla kaistallaan.';

  @override
  String get g76Rule2 =>
      'Liu’uta autoa vetämällä tai napauta sitä ja sitten ruutua sen kaistalla.';

  @override
  String get g76Rule3 =>
      'Siirto on yksi liu’utus, kuinka pitkä tahansa. Par on pienin siirtomäärä, jolla taso ratkeaa.';

  @override
  String get g76Tip1 =>
      'Mieti takaperin: minkä on liikuttava ennen kuin punaisen edessä oleva auto voi liikkua?';

  @override
  String get g76Tip2 =>
      'Vihje antaa aina lyhimmän ratkaisun ensimmäisen siirron.';

  @override
  String get g76CarBlocked => 'Auton edessä on este. Peruuta tai raivaa tie.';

  @override
  String get g76BlockNoSlide => 'Palikka ei voi liukua sinne.';

  @override
  String get g76WayOut => 'Tie ulos on vapaa!';

  @override
  String get g76LotEmpty => 'Parkkipaikka on tyhjä!';

  @override
  String get g76DragCar =>
      'Vedä autoa kaistallaan tai napauta sitä ja sitten ruutua.';

  @override
  String get g76DragBlock =>
      'Vedä palikkaa kaistallaan tai napauta sitä ja sitten ruutua.';

  @override
  String get g76TapLane => 'Liu’uta napauttamalla ruutua sen kaistalla.';

  @override
  String g76TapCar(Object count) {
    return 'Aja auto eteen napauttamalla tai vedä sitä. $count jäljellä.';
  }

  @override
  String get g76FacingRight => 'nokka oikealle';

  @override
  String get g76FacingLeft => 'nokka vasemmalle';

  @override
  String get g76FacingDown => 'nokka alas';

  @override
  String get g76FacingUp => 'nokka ylös';

  @override
  String get g76LyingAcross => 'vaakasuunnassa';

  @override
  String get g76StandingUp => 'pystysuunnassa';

  @override
  String g76Target(Object letter) {
    return 'Kohde $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'Ajoneuvo $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'rivin $row1 sarakkeesta $col1 rivin $row2 sarakkeeseen $col2';
  }

  @override
  String get g77Objective =>
      'Liu’uta puupalikoita, kunnes punainen palikka pääsee liukumaan ulos oikealla olevasta aukosta.';

  @override
  String get g77Rule1 =>
      'Pitkät palikat liukuvat vasemmalle ja oikealle; korkeat ylös ja alas.';

  @override
  String get g77Rule2 =>
      'Liu’uta palikkaa vetämällä tai napauta sitä ja sitten ruutua sen kaistalla.';

  @override
  String get g77Rule3 =>
      'Siirto on yksi liu’utus, kuinka pitkä tahansa. Par on pienin siirtomäärä, jolla taso ratkeaa.';

  @override
  String get g77Tip1 =>
      'Etsi punaisen palikan tiellä oleva palikka ja kysy sitten, mikä estää sitä.';

  @override
  String get g77Tip2 =>
      'Kolmekymmentä tasoa, kahdesta siirrosta kahteenkymmeneenviiteen.';

  @override
  String get g78Objective => 'Saa kaikki autot pois parkkipaikalta.';

  @override
  String get g78Rule1 =>
      'Auto ajaa ulos eteenpäin — ajovalojensa suuntaan — kun reunalle asti ei ole mitään tiellä.';

  @override
  String get g78Rule2 =>
      'Aja autoa eteen napauttamalla niin pitkälle kuin se pääsee, ulos jos tie on vapaa. Peruuta tai siirrä autoa kaistallaan vetämällä.';

  @override
  String get g78Rule3 =>
      'Siirto on yksi ajo tai liu’utus. Par on pienin siirtomäärä, jolla taso ratkeaa.';

  @override
  String get g78Tip1 =>
      'Edestä tukitun auton voi joutua peruuttamaan, jotta risteävä auto pääsee läpi.';

  @override
  String get g78Tip2 =>
      'Autot, joiden edessä on tyhjä kaista, voivat aina lähteä ensin.';

  @override
  String get g79Objective =>
      'Sijoita ja käännä palat niin, että kaikki toisiaan koskettavat reunat sopivat yhteen ja tasaiset reunat jäävät ulkokehälle.';

  @override
  String get g79Rule1 =>
      'Käännä palaa neljänneskierros myötäpäivään napauttamalla.';

  @override
  String get g79Rule2 =>
      'Vaihda paloja vetämällä toisen päälle — tai paina yhtä pitkään ja napauta sitten sen uutta paikkaa.';

  @override
  String get g79Rule3 => 'Reunat sopivat, kun niillä on sama väri ja symboli.';

  @override
  String get g79Tip1 =>
      'Kahden tasaisen reunan palat ovat nurkkia; yhden tasaisen reunan palat reunapaloja.';

  @override
  String get g79Tip2 => 'Rakenna ensin reunus ja etene sisäänpäin.';

  @override
  String get g79RedCircle => 'punainen ympyrä';

  @override
  String get g79BlueTriangle => 'sininen kolmio';

  @override
  String get g79YellowSquare => 'keltainen neliö';

  @override
  String get g79GreenDiamond => 'vihreä vinoneliö';

  @override
  String get g79Flat => 'tasan';

  @override
  String get g79AllMatch => 'Kaikki reunat sopivat.';

  @override
  String get g79TapWhere => 'Napauta, mihin tämä pala kuuluu.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reunaa ei sovi.',
      one: '$count reuna ei sovi.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count muotoiltua reunaa on ulkokehällä.',
      one: '$count muotoiltu reuna on ulkokehällä.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'Napauta kääntääksesi, vedä vaihtaaksesi.';

  @override
  String get g79HideMismatches => 'Piilota virheparit';

  @override
  String get g79ShowMismatches => 'Näytä virheparit';

  @override
  String get g79PlacePiece => 'Aseta yksi pala';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'pala: pohjoinen $north, itä $east, etelä $south, länsi $west';
  }

  @override
  String get g79PickedUp => 'poimittu';

  @override
  String get g80Objective =>
      'Aseta peilit niin, että laser kulkee jokaisen maalin läpi.';

  @override
  String get g80Rule1 =>
      'Aseta peili napauttamalla tyhjää ruutua; käännä se napauttamalla uudelleen ja poista kolmannella kerralla.';

  @override
  String get g80Rule2 =>
      'Jokaisessa tasossa on juuri niin monta peiliä kuin tarvitaan — ei enempää.';

  @override
  String get g80Rule3 =>
      'Seinät pysäyttävät säteen. Harmaat peilit ovat kiinteitä. Maalit päästävät säteen läpi.';

  @override
  String get g80Tip1 => 'Seuraa sädettä takaperin viimeisestä maalista.';

  @override
  String get g80Tip2 => 'Kiinteä peili voi säästää yhden omistasi.';

  @override
  String get g80NoMirrors => 'Peilit loppuivat — siirrä jo asettamaasi.';

  @override
  String get g80AllLit => 'Kaikki maalit ovat valaistut.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: '$lit/$all maalia valaistu.',
      one: '$lit/$all maali valaistu.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'Peilit';

  @override
  String get g80Lit => 'Valaistu';

  @override
  String get g80Target => 'maali';

  @override
  String get g80TargetLit => 'valaistu';

  @override
  String get g80YourMirror => 'oma peilisi';

  @override
  String get g80FixedMirror => 'kiinteä peili';

  @override
  String get commonRestartPuzzle => 'Aloita tämä pulma alusta';

  @override
  String commonRowNumber(Object number) {
    return 'Rivi $number';
  }

  @override
  String get commonColorAmber => 'Meripihka';

  @override
  String get g81Objective =>
      'Löydä laatikkoon piilotetut peilit mahdollisimman vähillä lasereilla.';

  @override
  String get g81Rule1 =>
      'Ammu laser sisään napauttamalla reunan porttia. Sisäänmeno- ja ulostulokohta merkitään samalla numerolla.';

  @override
  String get g81Rule2 =>
      'Merkitse peili napauttamalla ruutua: / sitten \\ ja sitten ei mitään.';

  @override
  String get g81Rule3 =>
      'Paina Tarkista, kun uskot löytäneesi ne. Olet oikeassa, kun jokainen laser tulisi laatikostasi ulos aivan kuten oikeasta. Väärä tarkistus maksaa 5.';

  @override
  String get g81Tip1 =>
      'Laser, joka tulee ulos vastapäätä sisäänmenoaan, ei osunut yhteenkään peiliin.';

  @override
  String get g81Tip2 =>
      'Pisteet ovat ammutut laserit plus väärät tarkistukset — pienempi on parempi.';

  @override
  String get g81Top => 'ylhäällä';

  @override
  String get g81Right => 'oikealla';

  @override
  String get g81Bottom => 'alhaalla';

  @override
  String get g81Left => 'vasemmalla';

  @override
  String get g81AlreadyFired =>
      'Ammuttu jo — tämä laser kertoi kaiken minkä voi.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ei vielä: $count laseria tulisi ulos eri kohdasta. Hinta: $cost.',
      one: 'Ei vielä: $count laser tulisi ulos eri kohdasta. Hinta: $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'Löysit ne.';

  @override
  String get g81TapPort => 'Ammu laser napauttamalla reunan porttia.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return 'Peilejä merkitty $marked/$total.';
  }

  @override
  String get g81RestartBox => 'Aloita tämä laatikko alusta';

  @override
  String get g81Lasers => 'Laserit';

  @override
  String g81FoundScore(Object score) {
    return 'Löydetty, pisteet: $score';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count laseria',
      one: '$count laser',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count väärää tarkistusta',
      one: '$count väärä tarkistus',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'Uusi laatikko';

  @override
  String get commonCheck => 'Tarkista';

  @override
  String get g81ShowMirror => 'Näytä peili';

  @override
  String g81Port(Object side, Object number) {
    return 'Portti $side $number';
  }

  @override
  String get g81Fire => 'ammu';

  @override
  String g81Shot(Object label) {
    return 'laukaus $label';
  }

  @override
  String get g81Mirror => 'peili';

  @override
  String get g81Marked => 'merkitty';

  @override
  String get g82Objective =>
      'Yliviivaa lukuja niin, että rivin ja sarakkeen jäljelle jäävät antavat viereisen vihjeen summan — ilman samaa numeroa kahdesti rivillä tai sarakkeessa.';

  @override
  String get g82Rule1 =>
      'Yliviivaa luku napauttamalla; palauta se napauttamalla uudelleen.';

  @override
  String get g82Rule2 => 'Ympyröi varmasti jäävä luku painamalla sitä pitkään.';

  @override
  String get g82Rule3 =>
      'Oikealla oleva vihje on rivin tavoite, alla oleva sarakkeen. Jokaisella pulmalla on täsmälleen yksi ratkaisu.';

  @override
  String get g82Tip1 =>
      'Kaksi samaa numeroa rivillä: ainakin toisen on lähdettävä.';

  @override
  String get g82Tip2 =>
      'Rivi, jonka luvut antavat jo vihjeen summan, säilyttää ne kaikki.';

  @override
  String get g82AllMet => 'Kaikki summat täsmäävät ilman toistoja.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lukua toistuu valmiilla rivillä tai sarakkeella.',
      one: '$count luku toistuu valmiilla rivillä tai sarakkeella.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return 'Summia täynnä $met/$total.';
  }

  @override
  String get g82HideRepeats => 'Piilota toistot';

  @override
  String get g82ShowRepeats => 'Näytä toistot';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, tavoite $target, nyt $sum';
  }

  @override
  String get g82CrossedOut => 'viivattu';

  @override
  String get g82Circled => 'ympyröity';

  @override
  String get g82RepeatsLine => 'toistuu valmiilla rivillä';

  @override
  String get g83Objective =>
      'Täytä ruudukko niin, että jokaisella rivillä, sarakkeella ja rajatulla alueella on jokainen numero kerran.';

  @override
  String get g83Rule1 =>
      'Alueet ovat epäsäännöllisiä: jokainen on rajattu lihavalla, ja siinä on yhtä monta ruutua kuin ruudukko on leveä.';

  @override
  String get g83Rule2 =>
      'Napauta ruutua ja sitten numeroa. Sääntöä rikkovat numerot muuttuvat punaisiksi.';

  @override
  String get g83Rule3 => 'Jokaisella pulmalla on täsmälleen yksi ratkaisu.';

  @override
  String get g83Tip1 =>
      'Riville tai sarakkeelle pullistuvat alueet voivat lukita numeron siihen riviosaan, joka jää niiden ulkopuolelle.';

  @override
  String get g83ClearDigits => 'Tyhjennä numeroni';

  @override
  String get g83Empty => 'Tyhjä';

  @override
  String get g83Dealing => 'Pulmaa jaetaan…';

  @override
  String g83InCage(Object count, Object sum) {
    return 'häkissä, ruutuja $count, summa $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return 'nuolen ympyrä, ruutuja $count';
  }

  @override
  String get g83OnArrow => 'nuolella';

  @override
  String get g84Objective =>
      'Täytä ruudukko niin, että jokaisella rivillä, sarakkeella ja laatikolla on jokainen numero kerran — ja kunkin nuolen numeroiden summa on sen ympyrän numero.';

  @override
  String get g84Rule1 =>
      'Nuoli alkaa ympyrästä. Sen varren ruutujen summa on ympyrän numero; ne saavat toistua, jos ne eivät ole samalla rivillä, sarakkeella tai laatikossa.';

  @override
  String get g84Tip1 =>
      'Ympyrä on aina suurempi kuin mikään yksittäinen numero nuolellaan.';

  @override
  String get g84Tip2 =>
      'Kahden ruudun nuolella ei 1–9-ruudukossa voi koskaan olla ympyrässä 1 tai 2.';

  @override
  String get g85Objective =>
      'Täytä ruudukko niin, että jokaisella rivillä, sarakkeella ja laatikolla on jokainen numero kerran — ja kunkin katkoviivahäkin numerot antavat sen nurkassa olevan pienen luvun.';

  @override
  String get g85Rule1 => 'Sama numero ei toistu häkin sisällä.';

  @override
  String get g85Rule3 =>
      'Jokaisella pulmalla on täsmälleen yksi ratkaisu, usein ilman annettuja numeroita.';

  @override
  String get g85Tip1 =>
      'Jokaisen rivin, sarakkeen ja laatikon summa on sama: 21 ruudukossa 6×6 ja 45 ruudukossa 9×9.';

  @override
  String get g85Tip2 =>
      'Kahden ruudun häkissä, jonka summa on 3, voi olla vain 1 ja 2.';

  @override
  String get g86Objective =>
      'Sijoita N daamia N×N-laudalle niin, ettei kaksi ole samalla rivillä, sarakkeella tai lävistäjällä — ja etsi sitten kaikki muut tavat.';

  @override
  String get g86Rule1 =>
      'Aseta daami napauttamalla ruutua; poista se napauttamalla uudelleen.';

  @override
  String get g86Rule2 =>
      'Toisiaan uhkaavat daamit muuttuvat punaisiksi. Tummennetut ruudut ovat uhattuja.';

  @override
  String get g86Rule3 =>
      'Jokaisella koolla on kiinteä määrä ratkaisuja: 2 laudalla 4×4, 92 laudalla 8×8. Kaikki löytämäsi säilytetään.';

  @override
  String get g86Tip1 =>
      'Yksi daami riviä ja saraketta kohti — aloita ylimmältä riviltä ja etene alas.';

  @override
  String get g86Tip2 => 'Nurkassa oleva daami tukkii koko lävistäjän.';

  @override
  String get g86HintSolved =>
      'Ratkaistu vihjeen avulla — ei lisätty kokoelmaasi.';

  @override
  String get g86FoundBefore =>
      'Olet löytänyt tämän jo. Tyhjennä lauta ja kokeile toista.';

  @override
  String get g86NoAnswer =>
      'Yksikään ratkaisu ei säilytä näitä daameja — poista yksi.';

  @override
  String get g86NoAttack => 'Mikään daami ei uhkaa toista.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count daamia on uhattuna.',
      one: '$count daami on uhattuna.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count daamia vielä sijoitettavana.',
      one: '$count daami vielä sijoitettavana.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'Piilota uhatut ruudut';

  @override
  String get g86ShowAttacked => 'Näytä uhatut ruudut';

  @override
  String get g86Queens => 'Daamit';

  @override
  String get g86NewAnswer => 'Uusi ratkaisu!';

  @override
  String g86AllFound(Object total, Object size) {
    return 'Olet löytänyt kaikki koon $size×$size ratkaisut ($total).';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return 'Löydetty $found/$total koolle $size×$size.';
  }

  @override
  String get g86FindAnother => 'Etsi toinen';

  @override
  String get g86Clear => 'Tyhjennä';

  @override
  String get g86Queen => 'daami';

  @override
  String get g86UnderAttackState => 'uhattuna';

  @override
  String get g86Attacked => 'uhattu';

  @override
  String get g87Objective =>
      'Liikuta ratsua niin, että se käy laudan jokaisessa ruudussa täsmälleen kerran.';

  @override
  String get g87Rule1 =>
      'Aseta ratsu alkuun napauttamalla ruutua. 5×5-laudalla kierroksen voi aloittaa vain merkityistä ruuduista.';

  @override
  String get g87Rule2 =>
      'Napauta sitten korostettua ruutua: ratsu siirtyy kaksi ruutua yhteen suuntaan ja yhden toiseen.';

  @override
  String get g87Rule3 =>
      'Kumoa peruu siirron. Numero näyttää, milloin ruudussa käytiin.';

  @override
  String get g87Tip1 =>
      'Käy ensin ruuduissa, joista on vähän ulospääsyjä — nurkissa ja reunoilla.';

  @override
  String get g87Tip2 =>
      'Kun siirryt aina ruutuun, josta on vähiten jatkosiirtoja, kierros löytyy lähes aina.';

  @override
  String get g87NoStart =>
      'Sieltä ei voi aloittaa kierrosta — valitse merkitty ruutu.';

  @override
  String get g87BadMove =>
      'Ratsu siirtyy kaksi ruutua yhteen suuntaan ja yhden toiseen, ruutuun jossa ei ole vielä käyty.';

  @override
  String get g87TapMarked => 'Aloita napauttamalla merkittyä ruutua.';

  @override
  String get g87NoTourQuick =>
      'Kierrosta ei löytynyt nopeasti — kokeile kumota.';

  @override
  String get g87NoTourFinish =>
      'Kierrosta ei voi enää viedä loppuun — kumoa siirtoja.';

  @override
  String get g87AllVisited => 'Jokaisessa ruudussa on käyty!';

  @override
  String get g87TapPlace => 'Aseta ratsu napauttamalla ruutua.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ei siirtoja $count ruudun jälkeen — kumoa ja kokeile muuta.',
      one: 'Ei siirtoja $count ruudun jälkeen — kumoa ja kokeile muuta.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruutua jäljellä.',
      one: '$count ruutu jäljellä.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'Käyty';

  @override
  String get g87FullTour => 'Kokonainen kierros!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jumissa $count ruudun jälkeen',
      one: 'Jumissa $count ruudun jälkeen',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'Kaikki $count ruutua, kukin kerran.';
  }

  @override
  String get g87UndoAnother => 'Kumoa ja etsi toinen tapa.';

  @override
  String g87Knight(Object move) {
    return 'ratsu, siirto $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'käyty siirrolla $move';
  }

  @override
  String get g87NotVisited => 'ei käyty';

  @override
  String get g87CanJump => 'ratsu voi hypätä tähän';

  @override
  String get g87CanStart => 'kierros voi alkaa tästä';

  @override
  String get g88Objective =>
      'Väritä jokainen maa niin, ettei kahdella rajanaapurilla ole samaa väriä.';

  @override
  String get g88Rule1 =>
      'Valitse alta väri ja täytä maa napauttamalla sitä. Tyhjennä se napauttamalla uudelleen samalla värillä tai käyttämällä pyyhekumia.';

  @override
  String get g88Rule2 =>
      'Vain kulmasta kohtaavilla mailla ei ole yhteistä rajaa.';

  @override
  String get g88Rule3 =>
      'Pisteellä merkityt maat on väritetty valmiiksi, eikä niitä voi muuttaa. Ne sallivat täsmälleen yhden ratkaisun.';

  @override
  String get g88Rule4 =>
      'Kahden samanvärisen maan välinen raja muuttuu punaiseksi.';

  @override
  String get g88Tip1 =>
      'Etsi maa, jonka naapureissa on jo kolme väriä: sen on saatava neljäs.';

  @override
  String get g88Tip2 =>
      'Jokaisella värillä on oma merkkinsä, joten värit erottaa näkemättäkin niitä.';

  @override
  String g88ColouredIn(Object time) {
    return 'Väritetty ajassa $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maata',
      one: '$count maa',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'Uusi kartta';

  @override
  String get g88AllColoured => 'Kaikki maat väritetty!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maata törmää naapurinsa kanssa.',
      one: '$count maa törmää naapurinsa kanssa.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'Valitse väri ja napauta maata.';

  @override
  String g88Paint(Object colour) {
    return 'Maalaa: $colour';
  }

  @override
  String get g88Eraser => 'Pyyhin';

  @override
  String g88Country(Object number) {
    return 'Maa $number';
  }

  @override
  String get g88Uncoloured => 'värittämätön';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'rajoittuu $count maahan',
      one: 'rajoittuu $count maahan',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'sama väri kuin naapurilla';

  @override
  String get g89Objective =>
      'Piirrä jokaisen viivan yli täsmälleen kerran nostamatta kynää.';

  @override
  String get g89Rule1 =>
      'Laske kynä koskettamalla pistettä ja vedä viivoja pitkin — tai napauta rengastettuja pisteitä yksi kerrallaan.';

  @override
  String get g89Rule2 =>
      'Viivan voi piirtää vain kerran. Kumoa poistaa viimeisen viivan.';

  @override
  String get g89Rule3 =>
      'Jos jäljellä olevia viivoja ei voi enää piirtää kaikkia, saat siitä heti tiedon.';

  @override
  String get g89Tip1 =>
      'Laske viivat jokaisessa pisteessä. Jos kahdessa pisteessä on pariton määrä, aloita toisesta — piirros päättyy toiseen.';

  @override
  String get g89Tip2 =>
      'Älä käytä viivaa, joka on ainoa reitti takaisin vielä piirtämättömiin viivoihin.';

  @override
  String get g89AllDrawn => 'Kaikki viivat piirretty!';

  @override
  String get g89TouchDot => 'Laske kynä koskettamalla pistettä.';

  @override
  String get g89Stuck => 'Tästä pisteestä ei lähde viivaa — kumoa.';

  @override
  String get g89CannotFinish =>
      'Jäljellä olevia viivoja ei voi piirtää — kumoa.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viivaa jäljellä.',
      one: '$count viiva jäljellä.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'Aloita tämä piirros alusta';

  @override
  String get g89Lines => 'Viivat';

  @override
  String g89DrawnIn(Object time) {
    return 'Piirretty ajassa $time';
  }

  @override
  String get g89NewDrawing => 'Uusi piirros';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viivaa',
      one: '$count viiva',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return 'Piste $number';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$left/$total viivaa jäljellä',
      one: '$left/$total viiva jäljellä',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'kynä tässä';

  @override
  String get g89CanDraw => 'tänne voi piirtää';

  @override
  String get g90Objective =>
      'Löydä kolmosia, kunnes pakka loppuu, niin nopeasti kuin voit.';

  @override
  String get g90Rule1 =>
      'Jokaisella kortilla on neljä piirrettä: merkkien määrä, väri, muoto ja täyttö.';

  @override
  String get g90Rule2 =>
      'Kolme korttia on kolmonen, kun jokainen piirre on kaikissa kolmessa sama tai kaikissa kolmessa eri.';

  @override
  String get g90Rule3 =>
      'Napauta kolmea korttia. Kolmonen poistetaan ja korvataan; muuten saat tietää, mikä piirre rikkoo sen.';

  @override
  String get g90Rule4 =>
      'Kun pöydällä ei ole kolmosta, jaetaan kolme korttia lisää.';

  @override
  String get g90Tip1 =>
      'Mille tahansa kahdelle kortille on täsmälleen yksi täydentävä kortti. Valitse kaksi, päättele kolmas ja etsi se.';

  @override
  String get g90Tip2 =>
      'Vihje valitsee kolmosen kaksi korttia, mutta silloin aikaa ei tallenneta.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ympyrää',
      one: '$count ympyrä',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kolmiota',
      one: '$count kolmio',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neliötä',
      one: '$count neliö',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'sininen';

  @override
  String get g90Amber => 'meripihka';

  @override
  String get g90Pink => 'pinkki';

  @override
  String get g90Solid => 'täytetty';

  @override
  String get g90Striped => 'raidallinen';

  @override
  String get g90Outlined => 'vain ääriviiva';

  @override
  String get g90FeatCount => 'määrä';

  @override
  String get g90FeatColour => 'väri';

  @override
  String get g90FeatShape => 'muoto';

  @override
  String get g90FeatFill => 'täyttö';

  @override
  String g90NotTriple(Object features) {
    return 'Ei kolmonen — ei kaikki samoja eikä kaikki eri: $features.';
  }

  @override
  String get g90Triple => 'Kolmonen!';

  @override
  String get g90CardsAdded => 'Ei kolmosta pöydällä — 3 korttia lisää.';

  @override
  String get g90HintPicked =>
      'Kolmosen kaksi korttia on valittu — etsi kolmas.';

  @override
  String g90DeckCleared(Object time) {
    return 'Pakka tyhjennetty ajassa $time';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kolmosta',
      one: '$count kolmonen',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hutia',
      one: '$count huti',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'Pakka: $deck  ·  Hudit: $misses';
  }

  @override
  String get g90TapThree =>
      'Napauta kolmea korttia, jotka muodostavat kolmosen.';

  @override
  String g90Card(Object number) {
    return 'Kortti $number';
  }

  @override
  String get commonPicked => 'poimittu';

  @override
  String get g93Objective =>
      'Päättele viiden luvun sääntö ja anna kuudes luku.';

  @override
  String get g93Rule1 =>
      'Kirjoita vastauksesi näppäimistöllä ja paina Tarkista. Sinulla on kaksi yritystä.';

  @override
  String get g93Rule2 =>
      'Jokaisella kysymyksellä on täsmälleen yksi vastaus pelin tuntemista 50 jonotyypistä; sääntö näytetään jälkeenpäin.';

  @override
  String get g93Rule3 =>
      'Peräkkäiset oikeat vastaukset kasvattavat putkea. Väärä vastaus, luovuttaminen tai ohittaminen katkaisee sen; vihjeen jälkeen oikea vastaus säilyttää putken muttei kasvata sitä.';

  @override
  String get g93Tip1 =>
      'Katso lukujen välisiä eroja. Jos erot muuttuvat, katso erojen välisiä eroja.';

  @override
  String get g93Tip2 =>
      'Jos luvut kasvavat hyvin nopeasti, kokeile jakaa kukin edellisellä.';

  @override
  String get g93Tip3 => 'Vihje näyttää erot puolestasi.';

  @override
  String g93NotValue(Object value) {
    return 'Ei $value — vielä yksi yritys.';
  }

  @override
  String get g93Tries => 'Yritykset';

  @override
  String g93SeqLabel(Object terms) {
    return 'Lukujono $terms, mitä sitten?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'Vastauksesi $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'Erot: $gaps';
  }

  @override
  String get g93NextSequence => 'Seuraava jono';

  @override
  String get g93GiveUp => 'Luovuta';

  @override
  String get g93RightHint => 'Oikein — vihjeen kanssa.';

  @override
  String g93AnswerIs(Object answer) {
    return 'Vastaus on $answer.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'Lisää $a joka kerta.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'Vähennä $a joka kerta.';
  }

  @override
  String get g93SeqDoubleEach => 'Tuplaa joka kerta.';

  @override
  String get g93SeqTriple => 'Kerro kolmella joka kerta.';

  @override
  String get g93SeqTimesTen => 'Kerro kymmenellä joka kerta.';

  @override
  String get g93SeqHalve => 'Puolita joka kerta.';

  @override
  String get g93SeqSquares => 'Neliöluvut: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'Lisää vuorotellen $a ja $b.';
  }

  @override
  String get g93SeqEachTwice => 'Jokainen luku kahdesti, ylöspäin laskien.';

  @override
  String get g93SeqTriangles => 'Kolmioluvut: lisää aina yksi enemmän.';

  @override
  String get g93SeqCubes => 'Kuutioluvut: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'Laske kaksi edellistä lukua yhteen.';

  @override
  String get g93SeqTimesFour => 'Kerro neljällä joka kerta.';

  @override
  String get g93SeqTimesFive => 'Kerro viidellä joka kerta.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return 'Lisää $a, sitten $b, sitten $c: askel kasvaa yhdellä.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return 'Lisää $a, sitten $b, sitten $c: askeleen kasvu on $k.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'Neliöluvut plus $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'Neliöluvut miinus 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'Tuplaa ja lisää $a.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'Tuplaa ja vähennä $a.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return 'Kerro kolmella ja vähennä $a.';
  }

  @override
  String get g93SeqPrimes => 'Alkuluvut.';

  @override
  String get g93SeqOblong =>
      'n × (n + 1): 1 × 2, 2 × 3, 3 × 4 ja niin edelleen.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return 'Lisää $a, sitten $b, sitten $c: askel tuplaantuu.';
  }

  @override
  String get g93SeqOddSquares => 'Parittomien lukujen neliöt.';

  @override
  String get g93SeqSquaresDown => 'Neliöluvut alaspäin.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'Lisää $a ja vähennä $b vuorotellen.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'Kaksi jonoa vuorottelee: toiseen lisätään $a, toiseen $b.';
  }

  @override
  String get g93SeqPowersMinusOne =>
      'Yhtä vähemmän kuin 2, 4, 8, 16 ja niin edelleen.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'Vuorotellen tuplaa ja lisää $a.';
  }

  @override
  String get g93SeqTimesOneMore =>
      'Kerro 2:lla, sitten 3:lla, sitten 4:llä ja niin edelleen.';

  @override
  String get g93SeqAddThreeBefore => 'Laske kolme edellistä lukua yhteen.';

  @override
  String get g93SeqDoubleAddBefore =>
      'Tuplaa viimeinen luku ja lisää sitä edeltävä.';

  @override
  String get g93SeqStepsSquares =>
      'Lisää 1, sitten 4, sitten 9, sitten 16: neliöluvut.';

  @override
  String get g93SeqStepsPrimes =>
      'Lisää 2, sitten 3, sitten 5, sitten 7: alkuluvut.';

  @override
  String get g93SeqTetrahedral => 'Lisää vuorollaan kolmioluvut 1, 3, 6, 10 …';

  @override
  String get g93SeqCubesPlusOne => 'Kuutioluvut plus 1.';

  @override
  String get g93SeqCentredSquares =>
      'Lisää 4, sitten 8, sitten 12: askel kasvaa neljällä.';

  @override
  String get g93SeqPowersPlusN =>
      '2ⁿ + n: kahden potenssi plus järjestysnumero.';

  @override
  String get g93SeqCollatz =>
      'Puolita parillinen luku; pariton kerrotaan 3:lla ja lisätään 1.';

  @override
  String get g93SeqAddDigits => 'Lisää lukuun sen omat numerot.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'Kirjoita loppuun vielä yksi $a.';
  }

  @override
  String get g93SeqNextDigit => 'Kirjoita loppuun seuraava numero.';

  @override
  String get g93SeqTimesMinusTwo => 'Kerro luvulla −2 joka kerta.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return 'Vähennä $a, sitten $b, sitten $c: aina yksi enemmän.';
  }

  @override
  String get g93SeqDivideThree => 'Jaa kolmella joka kerta.';

  @override
  String get g93SeqTimesTwoThree => 'Kerro vuorotellen 2:lla ja 3:lla.';

  @override
  String get g93SeqPrimeSquares => 'Alkulukujen neliöt.';

  @override
  String get g93SeqSumBefore => 'Jokainen luku on kaikkien edellisten summa.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'Vuorotellen lisää $a ja tuplaa.';
  }

  @override
  String get commonOpAdd => 'Lisää';

  @override
  String get commonOpSubtract => 'Vähennä';

  @override
  String get commonOpMultiply => 'Kerro';

  @override
  String get commonOpDivide => 'Jaa';

  @override
  String commonPlace(Object number) {
    return 'Aseta $number';
  }

  @override
  String get commonUsed => 'käytetty';

  @override
  String commonMadeFrom(Object expression) {
    return 'muodostettu: $expression';
  }

  @override
  String get commonRound => 'Erä';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pistettä',
      one: '$count piste',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'Seuraava erä';

  @override
  String get commonRight => 'Oikein!';

  @override
  String get commonMinus => 'Miinus';

  @override
  String get commonLives => 'Elämät';

  @override
  String get commonOutOfLives => 'Elämät loppuivat';

  @override
  String commonRightCount(Object count) {
    return '$count oikein';
  }

  @override
  String get commonNewRun => 'Uusi yritys';

  @override
  String get commonYourPick => 'valintasi';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekuntia',
      one: '$count sekunti',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'Käytä kaikkia neljää lukua, kutakin kerran, laskutoimituksilla + − × ÷ ja saa 24.';

  @override
  String get g91Rule1 =>
      'Napauta lukua, laskutoimitusta ja toista lukua: niiden tulos ilmestyy toisen luvun paikalle.';

  @override
  String get g91Rule2 =>
      'Jatka, kunnes jäljellä on yksi luku. Jos se on 24, voitat.';

  @override
  String get g91Rule3 => 'Jakolasku on tarkka — murtoluvut kuten 8/3 säilyvät.';

  @override
  String get g91Rule4 =>
      'Kumoa peruu yhden vaiheen. Jokaisen jaon voi ratkaista.';

  @override
  String get g91Rule5 =>
      'Kasvata putkea ratkaisemalla jakoja peräkkäin. Vihje, vastaus tai ohittaminen katkaisee putken.';

  @override
  String get g91Tip1 =>
      'Etsi kaksi lukua, joista yhdessä saa 24 — 3 ja 8, 4 ja 6, 2 ja 12 — ja yritä muodostaa toinen lopuista.';

  @override
  String get g91Tip2 =>
      'Vaikeissa jaoissa tarvitaan matkan varrella murtolukua, tai ratkaisuja on hyvin vähän.';

  @override
  String get g91DivZero => 'Nollalla ei voi jakaa.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'Tulos on $value, ei 24 — kumoa ja yritä uudelleen.';
  }

  @override
  String get g91NoLonger => 'Näistä ei voi enää saada lukua 24 — kumoa.';

  @override
  String g91NextStep(Object step) {
    return 'Seuraava vaihe: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression — avun kanssa';
  }

  @override
  String get g91NextDeal => 'Seuraava jako';

  @override
  String get g91OneAnswer => 'Yksi ratkaisu';

  @override
  String get g91TapNumber => 'Napauta lukua.';

  @override
  String get g91NowOperation => 'Nyt laskutoimitus — tai toinen luku.';

  @override
  String get g91NowSecond => 'Nyt toinen luku.';

  @override
  String get g91Answer => 'Vastaus';

  @override
  String get g92Objective =>
      'Yhdistä kuusi lukua laskutoimituksilla + − × ÷ ja pääse mahdollisimman lähelle tavoitetta.';

  @override
  String get g92Rule2 =>
      'Jokaisen vaiheen tuloksen on oltava positiivinen kokonaisluku. Kaikkia lukuja ei tarvitse käyttää.';

  @override
  String get g92Rule3 =>
      'Kun osut tavoitteeseen, erä päättyy. Muuten paina Valmis: lähin lukusi lasketaan.';

  @override
  String get g92Rule4 =>
      'Tarkka tulos antaa 10, enintään 5 päässä 7 ja enintään 10 päässä 5. Peli on viisi erää; jokaisen tavoitteen voi saavuttaa tarkasti.';

  @override
  String get g92Tip1 =>
      'Pääse ensin lähelle tavoitetta suurilla luvuilla ja korjaa ero sitten pienillä.';

  @override
  String get g92Tip2 =>
      'Tavallinen keino on kertoa pienellä luvulla ja lisätä tai vähentää toinen.';

  @override
  String get g92SubOrder =>
      'Vähennä pienempi suuremmasta — tulos pysyy positiivisena.';

  @override
  String get g92NotExact => 'Jako ei mene tasan.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'Tarkka! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'Lähin: $value, erotus $off. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'Yksi tapa: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'Erät: $scores (yhteensä enintään $max)';
  }

  @override
  String get g92Dealing => 'Jaetaan…';

  @override
  String g92TargetLabel(Object target) {
    return 'Tavoite $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'Lähin tähän mennessä: $value (erotus $off).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Valmis — $count pistettä',
      one: 'Valmis — $count piste',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective => 'Löydä viidestä se, joka ei kuulu joukkoon.';

  @override
  String get g94Rule1 =>
      'Neljällä on jotain yhteistä — muoto, väri, lukutyyppi tai sanaryhmä. Napauta viidettä.';

  @override
  String get g94Rule2 =>
      'Jokaisessa erässä on täsmälleen yksi vastaus; perustelu näytetään valinnan jälkeen.';

  @override
  String get g94Rule3 =>
      'Peli on 100 erää ja 3 elämää. Väärä valinta maksaa yhden elämän.';

  @override
  String get g94Rule4 =>
      'Erät vaikeutuvat: muodot vaihtelevat useammin tavoin, luvut noudattavat hienovaraisempia sääntöjä ja sanat tulevat lähempää toisiaan olevista ryhmistä.';

  @override
  String get g94Tip1 =>
      'Käy piirteet läpi yksi kerrallaan: muodoissa muoto, väri, täyttö ja koko.';

  @override
  String get g94Tip2 =>
      'Luvuissa kokeile parillisuutta, monikertoja, neliöitä ja alkulukuja.';

  @override
  String g94AllRounds(Object count) {
    return 'Kaikki $count erää!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'Elämät loppuivat erässä $round';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return 'Erä $round/$total: mikä ei kuulu joukkoon?';
  }

  @override
  String get g94TapOdd => 'Napauta joukkoon kuulumatonta.';

  @override
  String g94RightReason(Object reason) {
    return 'Oikein! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'Ei se. $reason';
  }

  @override
  String g94Item(Object number) {
    return 'Kohde $number';
  }

  @override
  String get g94TheOdd => 'joukkoon kuulumaton';

  @override
  String get g95Objective =>
      'Katso pisteille piirrettävä kuvio ja piirrä se sitten itse.';

  @override
  String get g95Rule1 =>
      'Kuvio piirretään viiva kerrallaan ja piilotetaan sitten.';

  @override
  String get g95Rule2 =>
      'Piirrä se yhdellä pyyhkäisyllä — tai napauta pisteet järjestyksessä. Käyttämättömän pisteen yli kulkeva viiva liittää sen mukaan, kuten puhelimen lukituksessa.';

  @override
  String get g95Rule3 =>
      'Tarkista nostamalla sormi. Kuviot alkavat neljästä pisteestä ja kasvavat yhdellä joka toisesta oikeasta vastauksesta, enintään yhdeksään.';

  @override
  String get g95Rule4 =>
      'Sinulla on 3 elämää. Väärä kuvio maksaa yhden ja näyttää oikean.';

  @override
  String get g95Tip1 =>
      'Kuvaile muoto itsellesi: ”alas, sivulle, vinosti ylös”.';

  @override
  String get g95Tip2 =>
      'Katso, mistä se alkaa — ensimmäinen piste on rengastettu.';

  @override
  String get g95Watch => 'Katso…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Piirrä nyt — $count pistettä.',
      one: 'Piirrä nyt — $count piste.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return '$drawn/$total pistettä.';
  }

  @override
  String get g95NotQuite => 'Ei aivan — oikea kuvio on vihreällä.';

  @override
  String get g95ClearDrawing => 'Tyhjennä piirrokseni';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kuviota oikein',
      one: '$count kuvio oikein',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return '$count pisteen kuvio';
  }

  @override
  String get g95NextPattern => 'Seuraava kuvio';

  @override
  String g95Drawn(Object order) {
    return 'piirretty $order';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'kuvio $order';
  }

  @override
  String get g96Objective =>
      'Etsi vaihtoehto, jossa muotoa on käännetty — ei peilattu.';

  @override
  String get g96Rule1 =>
      'Yksi vaihtoehto on muoto käännettynä neljännes-, puoli- tai kolme neljäsosakierrosta. Muut ovat sen peilikuva tai muoto, jossa yhtä ruutua on siirretty.';

  @override
  String g96Rule2(Object seconds) {
    return 'Jokaisessa erässä on aikaa $seconds sekuntia. Oikea valinta antaa 10 pistettä ja lisäksi pisteen jokaista jäljellä olevaa sekuntia kohti.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'Peli kestää $rounds erää; muodot kasvavat sen edetessä.';
  }

  @override
  String get g96Tip1 => 'Valitse muodon yksi pää ja seuraa sitä ympäri.';

  @override
  String get g96Tip2 =>
      'Peilikuvaa ei voi koskaan kääntää sopivaksi — katso, millä puolella kohouma on.';

  @override
  String get g96QuarterCw => 'neljänneskierros myötäpäivään';

  @override
  String get g96HalfTurn => 'puoli kierrosta';

  @override
  String get g96QuarterCcw => 'neljänneskierros vastapäivään';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'Aika loppui! Vaihtoehto $option oli $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'Oikein — $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'Ei se. Vaihtoehto $option oli $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return '$right/$total oikein';
  }

  @override
  String g96Shape(Object shape) {
    return 'Muoto: $shape';
  }

  @override
  String get g96Which => 'Mikä on käännetty, ei peilattu?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aikaa jäljellä $count sekuntia',
      one: 'Aikaa jäljellä $count sekunti',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'Vaihtoehto $number';
  }

  @override
  String get g96TheTurned => 'käännetty muoto';

  @override
  String get g97Objective =>
      'Napauta sen värin nimeä, jolla sana on painettu — älä itse sanaa.';

  @override
  String get g97Rule1 => 'SININEN punaisella musteella: napauta PUNAINEN.';

  @override
  String get g97Rule2 =>
      'Joskus sana vastaa musteen väriä, joten sitä ei voi vain vältellä.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'Sinulla on $seconds sekuntia. Jokainen väärä vastaus vie niistä $penalty ja katkaisee putken.';
  }

  @override
  String get g97Rule4 =>
      'Lopussa näet oman Stroop-ilmiösi: paljonko kauemmin sinulta kesti, kun sana ja muste olivat ristiriidassa.';

  @override
  String get g97Tip1 =>
      'Katso väriä, älä kirjaimia — anna katseen hieman sumentua.';

  @override
  String get g97Tip2 =>
      'Tarkkuus ratkaisee: virhe maksaa enemmän aikaa kuin harkittu vastaus.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes virhettä, paras putki $streak.',
      one: '$mistakes virhe, paras putki $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'Ristiriitaiset sanat hidastivat sinua $ms ms';
  }

  @override
  String g97Faster(Object ms) {
    return 'Olit $ms ms nopeampi ristiriitaisissa sanoissa';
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
  String get g97NameInk => 'Nimeä MUSTEEN väri,\nei sanaa.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'Sana $word, musteen väri: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'Oikein — putki $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'Väärin — −$penalty s';
  }

  @override
  String get g98Objective => 'Napauta heti, kun ruutu muuttuu vihreäksi.';

  @override
  String get g98Rule1 =>
      'Aloita napauttamalla ruutua. Odota, kun se on tumma — odotusaika on satunnainen.';

  @override
  String get g98Rule2 =>
      'Kun se muuttuu vihreäksi, napauta niin nopeasti kuin voit.';

  @override
  String g98Rule3(Object ms) {
    return 'Napautus ennen vihreää tai $ms ms:n sisällä siitä (nopeammin kuin kukaan voi reagoida, siis arvaus) on varaslähtö: erä pelataan uudelleen.';
  }

  @override
  String get g98Rule4 => 'Kymmenen erää; tuloksesi on keskiarvo.';

  @override
  String get g98Tip1 => 'Pidä sormea aivan ruudun yläpuolella.';

  @override
  String get g98Tip2 => 'Katso ruutua, älä sormea.';

  @override
  String get g98TapToStart => 'Aloita napauttamalla';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erää',
      one: '$count erä',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'NAPAUTA!';

  @override
  String get g98WaitGreen => 'Odota vihreää…';

  @override
  String g98RoundOf(Object round, Object total) {
    return 'Erä $round/$total';
  }

  @override
  String get g98TooSoon => 'Liian aikaisin!';

  @override
  String g98TryAgain(Object round) {
    return 'Yritä erää $round uudelleen napauttamalla';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms ms';
  }

  @override
  String g98TapForRound(Object round) {
    return 'Napauta: erä $round';
  }

  @override
  String g98AverageOf(Object count) {
    return 'Keskiarvo, eriä $count';
  }

  @override
  String get g98AvgMs => 'Ka. ms';

  @override
  String get g98BestMs => 'Paras ms';

  @override
  String g98AverageMs(Object ms) {
    return 'Keskiarvo $ms ms';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'Nopein $fastest ms, hitain $slowest ms';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count varaslähtöä',
      one: '$count varaslähtö',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective => 'Vieritä pallo maaliin putoamatta reikään.';

  @override
  String get g100Rule1 =>
      'Kallista lautaa pyyhkäisemällä, nuolipainikkeilla tai nuolinäppäimillä. Pallo vierii, kunnes seinä pysäyttää sen.';

  @override
  String get g100Rule2 =>
      'Maalin yli vieriessään pallo putoaa sisään: taso läpäisty.';

  @override
  String get g100Rule3 =>
      'Myös reiän yli vieriessään pallo putoaa — ja palaa alkuun.';

  @override
  String g100Rule4(Object levels) {
    return 'Jokainen taso näyttää parinsa, pienimmän mahdollisen siirtomäärän. Läpäise taso avataksesi seuraavan; tasoja on $levels.';
  }

  @override
  String get g100Tip1 =>
      'Mieti takaperin: mitkä seinät voisivat pysäyttää pallon maalin suuntaan?';

  @override
  String get g100Tip2 =>
      'Vihje näyttää lyhimmän reitin ensimmäisen siirron pallon nykyisestä paikasta.';

  @override
  String get g100IntoHole => 'Reikään — takaisin alkuun.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Taso $level, $moves siirtoa',
      one: 'Taso $level, $moves siirto',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'Se on par!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'Taso $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reikää',
      one: '$count reikä',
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
    return 'Pallo: rivi $ballRow, sarake $ballCol; maali: rivi $goalRow, sarake $goalCol';
  }

  @override
  String g100Try(Object direction) {
    return 'Kokeile: $direction.';
  }

  @override
  String get g100Swipe => 'Kallista lautaa pyyhkäisemällä.';

  @override
  String g100Tilt(Object direction) {
    return 'Kallista $direction';
  }

  @override
  String get g94OthersCircles => 'Muut ovat ympyröitä.';

  @override
  String get g94OthersTriangles => 'Muut ovat kolmioita.';

  @override
  String get g94OthersSquares => 'Muut ovat neliöitä.';

  @override
  String get g94OthersPentagons => 'Muut ovat viisikulmioita.';

  @override
  String get g94OthersStars => 'Muut ovat tähtiä.';

  @override
  String get g94OthersBlue => 'Muut ovat sinisiä.';

  @override
  String get g94OthersAmber => 'Muut ovat meripihkan värisiä.';

  @override
  String get g94OthersGreen => 'Muut ovat vihreitä.';

  @override
  String get g94OthersRed => 'Muut ovat punaisia.';

  @override
  String get g94OthersSolid => 'Muut ovat täytettyjä.';

  @override
  String get g94OthersOutlined => 'Muut ovat pelkkiä ääriviivoja.';

  @override
  String get g94OthersLarge => 'Muut ovat suuria.';

  @override
  String get g94OthersSmall => 'Muut ovat pieniä.';

  @override
  String get g94OthersEven => 'Muut ovat parillisia.';

  @override
  String get g94OthersOdd => 'Muut ovat parittomia.';

  @override
  String g94OthersMultiple(Object n) {
    return 'Muut ovat luvun $n monikertoja.';
  }

  @override
  String get g94OthersTwoDigit => 'Muut ovat kaksinumeroisia lukuja.';

  @override
  String get g94OthersSquareNumbers => 'Muut ovat neliölukuja.';

  @override
  String get g94OthersPrime => 'Muut ovat alkulukuja.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'Muiden numeroiden summa on $n.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'Muut ovat hedelmiä — $word ei ole.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'Muut ovat vihanneksia — $word ei ole.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'Muut ovat värejä — $word ei ole.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'Muut ovat nisäkkäitä — $word ei ole.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'Muut ovat lintuja — $word ei ole.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'Muut ovat kaloja — $word ei ole.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'Muut ovat planeettoja — $word ei ole.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'Muut ovat metalleja — $word ei ole.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'Muut ovat soittimia — $word ei ole.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'Muut ovat viikonpäiviä — $word ei ole.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'Muut ovat kuukausia — $word ei ole.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'Muut ovat kehonosia — $word ei ole.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'Muut ovat huonekaluja — $word ei ole.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'Muut ovat työkaluja — $word ei ole.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'Muut ovat kulkuneuvoja — $word ei ole.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'Muut ovat puita — $word ei ole.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'Muut ovat urheilulajeja — $word ei ole.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'Muut ovat säätiloja — $word ei ole.';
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
  String get g94Circle => 'ympyrä';

  @override
  String get g94Triangle => 'kolmio';

  @override
  String get g94Square => 'neliö';

  @override
  String get g94Pentagon => 'viisikulmio';

  @override
  String get g94Star => 'tähti';

  @override
  String get g94DescBlue => 'sininen';

  @override
  String get g94DescAmber => 'meripihkanvärinen';

  @override
  String get g94DescGreen => 'vihreä';

  @override
  String get g94DescRed => 'punainen';

  @override
  String get g94DescSolid => 'täytetty';

  @override
  String get g94DescOutlined => 'ääriviivainen';

  @override
  String get g94DescLarge => 'suuri';

  @override
  String get g94DescSmall => 'pieni';

  @override
  String get g99Objective =>
      'Sananlaskun jokainen kirjain on vaihdettu toiseen. Selvitä, mikä vastaa mitäkin.';

  @override
  String get g99Rule1 =>
      'Jokainen kirjain tarkoittaa yhtä toista kirjainta, koko ajan samaa, eikä koskaan itseään.';

  @override
  String get g99Rule2 =>
      'Napauta pulman kirjainta ja sitten kirjainta, jota uskot sen tarkoittavan. Kaikki sen esiintymät muuttuvat yhdessä.';

  @override
  String get g99Rule3 =>
      'Vihreät kirjaimet ovat vihjeitä, eikä niitä voi muuttaa. Kahdesti käyttämäsi kirjain muuttuu punaiseksi.';

  @override
  String get g99Rule4 => 'Ratkaise ilman vihjeitä saadaksesi ennätysajan.';

  @override
  String get g99Tip1 =>
      'Yhden kirjaimen sanat ovat A tai I. THE on yleisin kolmikirjaiminen sana.';

  @override
  String get g99Tip2 => 'Useimmin esiintyvä kirjain on usein E, T tai A.';

  @override
  String get g99ClearLetters => 'Tyhjennä kirjaimeni';

  @override
  String g99CrackedIn(Object time) {
    return 'Purettu ajassa $time';
  }

  @override
  String get g99NewCipher => 'Uusi salakirjoitus';

  @override
  String get g99AllPlacedWrong =>
      'Kaikki kirjaimet on sijoitettu, mutta osa on väärin.';

  @override
  String get g99RedTwice =>
      'Punaista kirjainta on käytetty kahdelle eri kirjaimelle.';

  @override
  String get g99TapLetter => 'Napauta pulman kirjainta.';

  @override
  String g99PickFor(Object letter) {
    return 'Valitse nyt, mitä $letter tarkoittaa.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'Salakirjain $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'luetaan $letter';
  }

  @override
  String get g99Unknown => 'tuntematon';

  @override
  String get g99Clue => 'vihje';

  @override
  String get g99UsedTwice => 'käytetty kahdesti';

  @override
  String get g21Objective =>
      'Täytä valkoiset ruudut niin, että vaaka- ja pystysanat vastaavat vihjeitään.';

  @override
  String get g21Rule1 =>
      'Valitse ruutu napauttamalla; napauta uudelleen vaihtaaksesi vaaka- ja pystysuunnan välillä.';

  @override
  String get g21Rule2 => 'Kirjoita alla olevalla näppäimistöllä.';

  @override
  String get g21Rule3 => 'Korostettu vihje on se, johon vastaat.';

  @override
  String get g21Rule4 => 'Tarkistus merkitsee väärät kirjaimet punaisella.';

  @override
  String get g21Tip1 =>
      'Aloita varmoista vastauksista; risteykset hoitavat loput.';

  @override
  String get g21Tip2 =>
      'Luotettava risteyskirjain karsii suurimman osan vaihtoehdoista.';

  @override
  String get g21ChoosePuzzle => 'Valitse ristikko';

  @override
  String get g21CheckLetters => 'Tarkista kirjaimet';

  @override
  String get g21RevealAnswer => 'Paljasta tämä vastaus';

  @override
  String g21PuzzleComplete(Object name) {
    return '”$name” valmis';
  }

  @override
  String get g21Across => 'Vaakasuora';

  @override
  String get g21Down => 'Pystysuora';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction — $clue';
  }

  @override
  String get g21Blocked => 'estetty';

  @override
  String g21ClueNumber(Object number) {
    return 'vihje $number';
  }

  @override
  String get g21Wrong => 'väärin';

  @override
  String g21Key(Object letter) {
    return 'Näppäin $letter';
  }

  @override
  String get settingsRate => 'Arvioi Gamez';

  @override
  String get settingsRateSubtitle =>
      'Anna arvosana tai arvostelu sovelluskaupassa.';

  @override
  String get storeCouldNotOpen => 'Kaupan sivua ei juuri nyt voitu avata.';

  @override
  String get updateTitle => 'Päivitys saatavilla';

  @override
  String get updateBody =>
      'Gamezista on uusi versio. Pisteesi ja edistymisesi säilyvät ennallaan.';

  @override
  String get updateNow => 'Päivitä nyt';

  @override
  String get updateLater => 'Myöhemmin';

  @override
  String get updateRequiredTitle => 'Päivitys vaaditaan';

  @override
  String get updateRequiredBody =>
      'Tätä Gamez-versiota ei enää tueta. Päivitä, niin voit jatkaa pelaamista. Pisteesi ja edistymisesi säilyvät ennallaan.';
}
