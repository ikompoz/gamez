// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Albanian (`sq`).
class AppLocalizationsSq extends AppLocalizations {
  AppLocalizationsSq([String locale = 'sq']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline =>
      '100 lojëra logjike. Zgjidh një dhe thyej rekordin!';

  @override
  String get homeSearchHint => 'Kërko lojëra…';

  @override
  String get homeNoResults => 'Asnjë lojë nuk u gjet.';

  @override
  String get homeCategoryAll => 'Krejt';

  @override
  String get settingsTitle => 'Cilësimet';

  @override
  String get settingsSectionLook => 'Pamja';

  @override
  String get settingsColors => 'Ngjyrat';

  @override
  String get paletteNamePow => 'Pow';

  @override
  String get paletteNameJungle => 'Xhungla';

  @override
  String get paletteNamePopArt => 'Pop art';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeLight => 'E çelët';

  @override
  String get settingsThemeDark => 'Errët';

  @override
  String get settingsThemeSystem => 'Sistemi';

  @override
  String get settingsTextSize => 'Madhësia e tekstit';

  @override
  String get settingsTextSizeStandard => 'Normale';

  @override
  String get settingsTextSizeLarge => 'E madhe';

  @override
  String get settingsTextSizeLarger => 'Më e madhe';

  @override
  String get settingsLanguage => 'Gjuha';

  @override
  String get settingsLanguageDevice => 'Gjuha e pajisjes';

  @override
  String get settingsSectionSound => 'Zëri dhe dridhja';

  @override
  String get settingsSounds => 'Tingujt';

  @override
  String get settingsSoundsSubtitle =>
      'Efekte zanore komike për lëvizjet, fitoret dhe gabimet.';

  @override
  String get settingsVibration => 'Dridhja';

  @override
  String get settingsVibrationSubtitle =>
      'Një dridhje e lehtë për lëvizjet, fitoret dhe gabimet.';

  @override
  String get settingsMotion => 'Lëvizja';

  @override
  String get settingsMotionOff =>
      'Animacionet janë fikur, sipas cilësimit të pajisjes për zvogëlimin e lëvizjes.';

  @override
  String get settingsMotionOn =>
      'Lojërat kanë animacione. Për t\'i fikur, aktivizo zvogëlimin e lëvizjes te cilësimet e pajisjes.';

  @override
  String get settingsSectionSupport => 'Ndihmë dhe informacion';

  @override
  String get settingsAbout => 'Rreth nesh';

  @override
  String get settingsLicenses => 'Licencat';

  @override
  String get settingsAboutBlurb =>
      '100 lojëra logjike, të vizatuara si libër me stripa.';

  @override
  String get feedbackProblemTitle => 'Raporto një problem';

  @override
  String get feedbackIdeaTitle => 'Sugjero një veçori';

  @override
  String get feedbackOtherTitle => 'Dërgo mendimin';

  @override
  String get feedbackProblemSubtitle =>
      'Diçka e prishur, e gabuar ose e paqartë';

  @override
  String get feedbackIdeaSubtitle => 'Një ide që do ta bënte Gamez më argëtues';

  @override
  String get feedbackOtherSubtitle => 'Çdo gjë tjetër që do të na thoshe';

  @override
  String get feedbackProblemChip => 'Problem';

  @override
  String get feedbackIdeaChip => 'Ide';

  @override
  String get feedbackOtherChip => 'Mendim';

  @override
  String get feedbackCouldNotOpen =>
      'Faqja nuk u hap. Kopjo mesazhin dhe ngjite te ikompoz.com/contact.';

  @override
  String get feedbackCopiedPasteIt =>
      'U kopjua. Ngjite te ikompoz.com/contact.';

  @override
  String get feedbackCopyMessage => 'Kopjo mesazhin tim';

  @override
  String get feedbackContinue => 'Vazhdo te ikompoz.com';

  @override
  String get feedbackProblemIntro =>
      'Na trego çfarë shkoi keq. Lexojmë çdo raport dhe një përshkrim i qartë e zgjidh më shpejt.';

  @override
  String get feedbackIdeaIntro =>
      'Çfarë do ta bënte Gamez më të mirë për ty? Lexojmë çdo ide, qoftë lojë e re, nivel i ri apo ndryshim i vogël.';

  @override
  String get feedbackOtherIntro =>
      'Diçka që të pëlqen, diçka që s\'të pëlqen, diçka që do ta doje ndryshe. Lexojmë çdo mesazh.';

  @override
  String get feedbackProblemHint =>
      'Cilën lojë po luaje, çfarë ndodhi dhe çfarë prisje të ndodhte?';

  @override
  String get feedbackIdeaHint =>
      'Çfarë do të doje të luaje ose të bëje që sot nuk mundesh?';

  @override
  String get feedbackOtherHint => 'Mesazhi yt';

  @override
  String feedbackMinLength(int count) {
    return 'Shkruaj të paktën $count karaktere.';
  }

  @override
  String get feedbackPrivacyNote =>
      'Mesazhi hapet në faqen tonë, ku shton emrin dhe email-in që të të përgjigjemi. Mos vendos të dhëna personale brenda mesazhit.';

  @override
  String get feedbackIncludeDetails => 'Përfshi të dhënat teknike';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'Na ndihmon ta gjejmë shkakun më shpejt. Asgjë prej tyre nuk të identifikon.';

  @override
  String get feedbackHideDetails => 'Fshih detajet';

  @override
  String get feedbackSeeDetails => 'Shiko çfarë dërgohet';

  @override
  String get feedbackProblemThanks =>
      'Raporti yt është plotësuar në faqen tonë. Shto atje emrin dhe email-in dhe shtyp Dërgo. I lexojmë të gjithë dhe rregullojmë çfarë mundemi sa më shpejt.';

  @override
  String get feedbackIdeaThanks =>
      'Ideja jote është plotësuar në faqen tonë. Shto atje emrin dhe email-in dhe shtyp Dërgo. Çdo sugjerim lexohet dhe peshohet kur planifikojmë hapat e ardhshëm.';

  @override
  String get feedbackOtherThanks =>
      'Mesazhi yt është plotësuar në faqen tonë. Shto atje emrin dhe email-in dhe shtyp Dërgo — i lexojmë të gjithë.';

  @override
  String get feedbackAlmostThere => 'Pothuajse gati';

  @override
  String get feedbackYourReference => 'Referenca jote';

  @override
  String get feedbackReferenceNote =>
      'Ndodhet te subjekti. Përmende nëse na shkruan për këtë mesazh.';

  @override
  String get commonCopy => 'Kopjo';

  @override
  String get commonCopied => 'U kopjua';

  @override
  String get commonDone => 'Gati';

  @override
  String get commonCancel => 'Anulo';

  @override
  String get commonNewGame => 'Lojë e re';

  @override
  String get gameRestartTitle => 'Të fillohet lojë e re?';

  @override
  String get gameRestartBody => 'Përparimi yt i tanishëm do të humbasë.';

  @override
  String get gameHowToPlay => 'Si luhet';

  @override
  String get gameNewGameTooltip => 'Lojë e re';

  @override
  String get gameNewPersonalBest => 'Rekord i ri personal!';

  @override
  String get howToPlayObjective => 'Qëllimi';

  @override
  String get howToPlayTips => 'Këshilla';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'Sudoku';

  @override
  String get game03Name => 'Fusha e minave';

  @override
  String get game04Name => 'Gjarpri';

  @override
  String get game05Name => 'Blloqet që bien';

  @override
  String get game06Name => 'Enigma 15';

  @override
  String get game07Name => 'Katër në rresht';

  @override
  String get game08Name => 'Nonogram';

  @override
  String get game09Name => 'Gjej fjalën';

  @override
  String get game10Name => 'Fik dritat';

  @override
  String get game11Name => 'Thyej kodin';

  @override
  String get game12Name => 'Vërshimi';

  @override
  String get game13Name => 'Rrjedhat';

  @override
  String get game14Name => 'Sokoban';

  @override
  String get game15Name => 'Tubat';

  @override
  String get game16Name => 'Jehona e ngjyrave';

  @override
  String get game17Name => 'Gjej çiftet';

  @override
  String get game18Name => 'Beteja detare';

  @override
  String get game19Name => 'I varuri';

  @override
  String get game20Name => 'Kërko fjalë';

  @override
  String get game21Name => 'Mini fjalëkryq';

  @override
  String get game22Name => 'Enigma 8';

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
  String get game28Name => 'Tendat';

  @override
  String get game29Name => 'Prerje Nonogram';

  @override
  String get game30Name => 'Kafazet e numrave';

  @override
  String get game31Name => 'Shkronja-numra';

  @override
  String get game32Name => 'Katrori magjik';

  @override
  String get game33Name => 'Portat logjike';

  @override
  String get game34Name => 'Nim';

  @override
  String get game35Name => 'Pika dhe kuti';

  @override
  String get game36Name => 'X dhe O';

  @override
  String get game37Name => 'Gomoku';

  @override
  String get game38Name => 'Reversi';

  @override
  String get game39Name => 'Enigma shahu';

  @override
  String get game40Name => 'Dama';

  @override
  String get game41Name => 'Mahjong pasians';

  @override
  String get game42Name => 'Pasians Klondike';

  @override
  String get game43Name => 'FreeCell';

  @override
  String get game44Name => 'Pasians Merimanga';

  @override
  String get game45Name => 'Mancala';

  @override
  String get game46Name => 'Kullat e Hanoit';

  @override
  String get game47Name => 'Labirinti';

  @override
  String get game48Name => 'Rruga më e shkurtër';

  @override
  String get game49Name => 'Urat';

  @override
  String get game50Name => 'Enigma binare';

  @override
  String get game51Name => 'Enigma e Ajnshtajnit';

  @override
  String get game52Name => 'Beteja e yjeve';

  @override
  String get game53Name => 'Termometrat';

  @override
  String get game54Name => 'Binairo';

  @override
  String get game55Name => 'Rrokaqiejt';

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
  String get game61Name => 'Galaktikat';

  @override
  String get game62Name => 'Yin-Yang';

  @override
  String get game63Name => 'Dominosa';

  @override
  String get game64Name => 'Masyu';

  @override
  String get game65Name => 'Përroi';

  @override
  String get game66Name => 'Mochikoro';

  @override
  String get game67Name => 'Shakashaka';

  @override
  String get game68Name => 'Enigmë me blloqe';

  @override
  String get game69Name => 'Tangram';

  @override
  String get game70Name => 'Pentomino';

  @override
  String get game71Name => 'Rendit ngjyrat';

  @override
  String get game72Name => 'Rendit ujin';

  @override
  String get game73Name => 'Rendit topat';

  @override
  String get game74Name => 'Solitaire me kunja';

  @override
  String get game75Name => 'Kunja diamant';

  @override
  String get game76Name => 'Bllokim trafiku';

  @override
  String get game77Name => 'Ikja e bllokut';

  @override
  String get game78Name => 'Kaos në parking';

  @override
  String get game79Name => 'Puzzle logjik';

  @override
  String get game80Name => 'Labirinti i pasqyrave';

  @override
  String get game81Name => 'Kutia e laserit';

  @override
  String get game82Name => 'Kryqi i numrave';

  @override
  String get game83Name => 'Sudoku figurë';

  @override
  String get game84Name => 'Sudoku me shigjeta';

  @override
  String get game85Name => 'Sudoku vrasës';

  @override
  String get game86Name => 'N-Damat';

  @override
  String get game87Name => 'Udhëtimi i kalit';

  @override
  String get game88Name => 'Ngjyros hartën';

  @override
  String get game89Name => 'Rruga e Eulerit';

  @override
  String get game90Name => 'Treshe';

  @override
  String get game91Name => 'Loja 24';

  @override
  String get game92Name => 'Numri synim';

  @override
  String get game93Name => 'Gjej vargun';

  @override
  String get game94Name => 'Cili s\'përket?';

  @override
  String get game95Name => 'Modeli i fshehtë';

  @override
  String get game96Name => 'Rrotullim mendor';

  @override
  String get game97Name => 'Sfida Stroop';

  @override
  String get game98Name => 'Koha e reagimit';

  @override
  String get game99Name => 'Zbërthe shifrën';

  @override
  String get game100Name => 'Labirint rrëshqitës';

  @override
  String get categoryArcade => 'Arkadë';

  @override
  String get categoryCard => 'Letra';

  @override
  String get categoryChess => 'Shah';

  @override
  String get categoryCognitive => 'Njohëse';

  @override
  String get categoryDeduction => 'Deduksion';

  @override
  String get categoryFitting => 'Vendosje';

  @override
  String get categoryGraph => 'Grafe';

  @override
  String get categoryJumping => 'Kërcime';

  @override
  String get categoryLogic => 'Logjikë';

  @override
  String get categoryMatching => 'Çiftime';

  @override
  String get categoryMath => 'Matematikë';

  @override
  String get categoryMemory => 'Kujtesë';

  @override
  String get categoryNavigation => 'Orientim';

  @override
  String get categoryNumber => 'Numra';

  @override
  String get categoryOptics => 'Optikë';

  @override
  String get categoryPath => 'Shtigje';

  @override
  String get categoryPattern => 'Modele';

  @override
  String get categoryPuzzle => 'Enigma';

  @override
  String get categoryRotation => 'Rrotullim';

  @override
  String get categorySliding => 'Rrëshqitje';

  @override
  String get categorySorting => 'Renditje';

  @override
  String get categorySpatial => 'Hapësinore';

  @override
  String get categoryStrategy => 'Strategji';

  @override
  String get categoryToggle => 'Çelësa';

  @override
  String get categoryTwoPlayer => 'Dy lojtarë';

  @override
  String get categoryWord => 'Fjalë';

  @override
  String get game01Description => 'Bashko pllakat deri në 2048.';

  @override
  String get game02Description =>
      'Plotëso shifrat 1–9 pa përsëritje në rresht, kolonë ose kuti.';

  @override
  String get game03Description => 'Zbulo qelizat dhe shëno minat.';

  @override
  String get game04Description =>
      'Ha ushqim, rritu dhe mos u përplas me veten.';

  @override
  String get game05Description =>
      'Stivo tetromino që bien dhe pastro rreshtat.';

  @override
  String get game06Description => 'Rendit pllakat 1–15 duke i rrëshqitur.';

  @override
  String get game07Description => 'Lësho disqe për të lidhur 4 në rresht.';

  @override
  String get game08Description =>
      'Mbush qelizat sipas numrave të rreshtave dhe kolonave.';

  @override
  String get game09Description => 'Gjej fjalën me 5 shkronja për 6 prova.';

  @override
  String get game10Description =>
      'Ndiz e fik dritat derisa të gjitha të fiken.';

  @override
  String get game11Description => 'Gjej kodin sekret me 4 ngjyra.';

  @override
  String get game12Description => 'Pushto gjithë fushën duke zgjedhur ngjyra.';

  @override
  String get game13Description =>
      'Lidh pikat me ngjyrë të njëjtë dhe mbush qelizat.';

  @override
  String get game14Description => 'Shtyj kutitë mbi katrorët synim.';

  @override
  String get game15Description =>
      'Rrotullo tubat që të lidhësh burimin me daljen.';

  @override
  String get game16Description => 'Përsërit një varg ngjyrash që rritet.';

  @override
  String get game17Description => 'Kthe letrat dhe gjej çiftet e njëjta.';

  @override
  String get game18Description => 'Fundos flotën armike.';

  @override
  String get game19Description => 'Gjej fjalën para se të vizatohet i varuri.';

  @override
  String get game20Description =>
      'Gjej fjalët e fshehura në rrjetën e shkronjave.';

  @override
  String get game21Description => 'Zgjidh një fjalëkryq 5×5.';

  @override
  String get game22Description => 'Rendit 8 pllaka duke i rrëshqitur.';

  @override
  String get game23Description => 'Mbush shifrat që grupet të japin shumat.';

  @override
  String get game24Description =>
      'Hijezo qelizat për të hequr numrat e përsëritur.';

  @override
  String get game25Description => 'Ndaje rrjetën në ishuj dhe det.';

  @override
  String get game26Description =>
      'Vizato një lak të mbyllur që përputhet me numrat.';

  @override
  String get game27Description =>
      'Vendos llamba për të ndriçuar çdo qelizë të bardhë.';

  @override
  String get game28Description => 'Vendos tenda pranë pemëve pa u prekur.';

  @override
  String get game29Description => 'Rindërto formën nga 3 enigma me shirita.';

  @override
  String get game30Description =>
      'Mbush rrjetën duke plotësuar aritmetikën e kafazeve.';

  @override
  String get game31Description => 'Zbërthe enigmat ku shkronjat janë shifra.';

  @override
  String get game32Description =>
      'Rendit numrat që çdo vijë të ketë të njëjtën shumë.';

  @override
  String get game33Description =>
      'Ndiq sinjalet e biteve nëpër portat AND/OR/NOT.';

  @override
  String get game34Description => 'Hiq objekte me strategji për të fituar.';

  @override
  String get game35Description => 'Mbyll kutitë për të fituar pikë.';

  @override
  String get game36Description => 'Bëj tre në rresht.';

  @override
  String get game37Description =>
      'Fiton kush lidh i pari 5 në rresht në fushën 15×15.';

  @override
  String get game38Description =>
      'Kthe disqet e kundërshtarit dhe zotëro fushën.';

  @override
  String get game39Description =>
      'Zgjidh enigmat mat për 1 dhe mat për 2 lëvizje.';

  @override
  String get game40Description => 'Kap të gjithë gurët e kundërshtarit.';

  @override
  String get game41Description => 'Hiq çiftet e pllakave të lira.';

  @override
  String get game42Description =>
      'Ndërto katër bazat e ngjyrave nga Asi te Mbreti.';

  @override
  String get game43Description => 'Pastro letrat me katër qeliza të lira.';

  @override
  String get game44Description =>
      'Ndërto e hiq vargje të plota të së njëjtës ngjyrë.';

  @override
  String get game45Description => 'Mbill gurët për të mbushur depon.';

  @override
  String get game46Description =>
      'Zhvendos grumbullin e disqeve te një shkop tjetër.';

  @override
  String get game47Description => 'Kalo një labirint të krijuar rastësisht.';

  @override
  String get game48Description =>
      'Shiko si BFS dhe A* gjejnë rrugën më të shkurtër.';

  @override
  String get game49Description => 'Lidh ishujt me numrin e duhur të urave.';

  @override
  String get game50Description =>
      'Mbush me 0 dhe 1 duke ruajtur balancën dhe veçantinë.';

  @override
  String get game51Description => 'Zbulo me të dhëna kush e ka peshkun.';

  @override
  String get game52Description => 'Vendos 2 yje për rresht, kolonë dhe zonë.';

  @override
  String get game53Description => 'Mbush termometrat sipas numrave të vijave.';

  @override
  String get game54Description => 'Enigmë binare 6×6 me rregulla balancimi.';

  @override
  String get game55Description =>
      'Mbush lartësitë sipas numrave të shikueshmërisë.';

  @override
  String get game56Description => 'Mbush shifrat duke respektuar pabarazitë.';

  @override
  String get game57Description =>
      'Vendos numra radhazi, fqinjë edhe diagonalisht.';

  @override
  String get game58Description =>
      'Vendos numra radhazi, ngjitur drejtpërdrejt.';

  @override
  String get game59Description =>
      'Aritmetikë kafazesh pa shifra të përsëritura.';

  @override
  String get game60Description => 'Mbush zonat 1–N pa shifra të njëjta fqinje.';

  @override
  String get game61Description =>
      'Krijo zona simetrike me rrotullim rreth pikave.';

  @override
  String get game62Description =>
      'Ngjyros qelizat bardh/zi; çdo ngjyrë mbetet e lidhur.';

  @override
  String get game63Description =>
      'Gjej dominot e fshehura në rrjetën e numrave.';

  @override
  String get game64Description =>
      'Vizato një lak sipas rregullave të rrathëve.';

  @override
  String get game65Description =>
      'Hijezo qelizat që uji të rrjedhë; qoshet kufizojnë.';

  @override
  String get game66Description =>
      'Hijezo ishuj drejtkëndëshë me nga një numër.';

  @override
  String get game67Description =>
      'Vendos trekëndësha që formojnë drejtkëndëshë të bardhë.';

  @override
  String get game68Description =>
      'Tërhiq blloqe për të mbushur vijat në rrjetë 10×10.';

  @override
  String get game69Description => 'Vendos 7 copë për të mbushur siluetën.';

  @override
  String get game70Description => 'Paketo të 12 pentominot në drejtkëndësh.';

  @override
  String get game71Description =>
      'Hidh lëngun që çdo epruvetë të ketë një ngjyrë.';

  @override
  String get game72Description =>
      'Rendit epruvetat me 4 shtresa lëngu me ngjyrë.';

  @override
  String get game73Description =>
      'Lëviz topat që çdo epruvetë të ketë një ngjyrë.';

  @override
  String get game74Description => 'Kërce me kunja derisa të mbetet një në mes.';

  @override
  String get game75Description => 'Variant solitaire me kunja në diamant.';

  @override
  String get game76Description =>
      'Rrëshqit makinat për të liruar makinën e kuqe.';

  @override
  String get game77Description => 'Rrëshqit blloqet që të dalë copa kryesore.';

  @override
  String get game78Description => 'Nxirr makinat nga parkingu.';

  @override
  String get game79Description =>
      'Rrotullo copat që anët e përbashkëta të përputhen.';

  @override
  String get game80Description =>
      'Vendos pasqyra për të drejtuar lazerin te synimet.';

  @override
  String get game81Description =>
      'Zbulo pasqyrat e fshehura nga hyrjet dhe daljet.';

  @override
  String get game82Description => 'Hiq numra që shumat të dalin pa përsëritje.';

  @override
  String get game83Description => 'Sudoku me zona të çrregullta.';

  @override
  String get game84Description =>
      'Sudoku ku shifrat në shigjetë japin rrethin.';

  @override
  String get game85Description => 'Sudoku me kufizime shumash në kafaze.';

  @override
  String get game86Description =>
      'Vendos N dama që asnjëra të mos sulmojë tjetrën.';

  @override
  String get game87Description =>
      'Vizito çdo katror saktësisht një herë me kalin.';

  @override
  String get game88Description =>
      'Ngjyros hartën me 4 ngjyra; fqinjët ndryshe.';

  @override
  String get game89Description =>
      'Vizato çdo vijë një herë pa ngritur stilolapsin.';

  @override
  String get game90Description =>
      'Gjej 3 letra me veti të gjitha njësoj ose ndryshe.';

  @override
  String get game91Description => 'Përdor 4 numra me veprime për të bërë 24.';

  @override
  String get game92Description => 'Kombino 6 numra për një synim trishifror.';

  @override
  String get game93Description => 'Parashiko kufizën tjetër të vargut.';

  @override
  String get game94Description => 'Prek atë që nuk i përket grupit.';

  @override
  String get game95Description => 'Mbaj mend dhe përsërit modelin me pika.';

  @override
  String get game96Description => 'Gjej formën e rrotulluar saktë.';

  @override
  String get game97Description => 'Prek ngjyrën e shkrimit, jo fjalën.';

  @override
  String get game98Description => 'Prek ndezjen sa më shpejt të mundesh.';

  @override
  String get game99Description => 'Zbërthe fraza të koduara me zëvendësim.';

  @override
  String get game100Description =>
      'Rrokullis topin në labirint duke rrëshqitur.';

  @override
  String get commonScore => 'Pikë';

  @override
  String get commonBest => 'Rekord';

  @override
  String get commonKeepPlaying => 'Vazhdo të luash';

  @override
  String get commonNoMovesLeft => 'S\'ka më lëvizje';

  @override
  String commonFinalScore(Object score) {
    return 'Rezultati përfundimtar: $score';
  }

  @override
  String get commonBoardSize => 'Madhësia e fushës';

  @override
  String get commonDifficulty => 'Vështirësia';

  @override
  String get commonEasy => 'Lehtë';

  @override
  String get commonMedium => 'Mesme';

  @override
  String get commonHard => 'Vështirë';

  @override
  String get commonTime => 'Koha';

  @override
  String get commonMoves => 'Lëvizje';

  @override
  String get commonLevel => 'Niveli';

  @override
  String get commonPause => 'Pauzë';

  @override
  String get commonPlay => 'Luaj';

  @override
  String get commonStart => 'Fillo';

  @override
  String get commonGameOver => 'Loja mbaroi';

  @override
  String get commonYouWin => 'Fitove!';

  @override
  String get commonDrawBoardFull => 'Barazim — fusha është plot';

  @override
  String commonCellAt(Object row, Object col) {
    return 'Rreshti $row, kolona $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'bosh';

  @override
  String commonSolvedInTime(Object time) {
    return 'U zgjidh për $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'U zgjidh me $count lëvizje',
      one: 'U zgjidh me $count lëvizje',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'Shfaq një ndihmë';

  @override
  String get commonRetryPuzzle => 'Provo sërish këtë enigmë';

  @override
  String get commonErase => 'Fshi';

  @override
  String get commonDelete => 'Fshi';

  @override
  String get commonYou => 'Ti';

  @override
  String get commonAi => 'IA';

  @override
  String get commonAiDifficulty => 'Vështirësia e IA-së';

  @override
  String get commonAiThinking => 'IA po mendon…';

  @override
  String get commonTapNewGame => 'Prek Lojë e re për të luajtur sërish.';

  @override
  String get commonMistakes => 'Gabime';

  @override
  String get commonSolved => 'Zgjidhur';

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
    return '$size×$size — më lehtë';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size — më vështirë';
  }

  @override
  String get g01Objective => 'Bashko pllakat për të krijuar një me vlerë 2048.';

  @override
  String get g01Rule1 =>
      'Rrëshqit (ose përdor shigjetat) për t\'i shtyrë të gjitha pllakat në një drejtim.';

  @override
  String get g01Rule2 =>
      'Dy pllaka me të njëjtin numër bashkohen në një me vlerë të dyfishtë.';

  @override
  String get g01Rule3 =>
      'Pas çdo lëvizjeje që ndryshon fushën shfaqet një 2 ose 4 i ri.';

  @override
  String get g01Rule4 =>
      'Loja mbaron kur fusha është plot dhe s\'ka më bashkime.';

  @override
  String get g01Tip1 =>
      'Mbaje pllakën më të madhe në një qoshe dhe ndërto një rresht drejt saj.';

  @override
  String get g01Tip2 =>
      'Shmang rrëshqitjen në drejtimin që do ta largonte pllakën më të madhe.';

  @override
  String g01Reached(Object tile) {
    return 'Arrite $tile!';
  }

  @override
  String get g01KeepGoing => 'Vazhdo për një rezultat më të lartë.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size deri në $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size deri në $target — më vështirë';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size deri në $target — më e gjerë';
  }

  @override
  String get g01Footer => 'Rrëshqit për të lëvizur pllakat.';

  @override
  String get g02Objective =>
      'Mbush çdo qelizë bosh që çdo rresht, kolonë dhe kuti 3×3 të ketë shifrat 1 deri 9 saktësisht një herë.';

  @override
  String get g02Rule1 =>
      'Prek një qelizë për ta zgjedhur, pastaj prek një shifër për ta shkruar.';

  @override
  String get g02Rule2 =>
      'Prek sërish të njëjtën shifër — ose përdor tastin e fshirjes — për ta zbrazur qelizën.';

  @override
  String get g02Rule3 =>
      'Numrat fillestarë shfaqen të theksuar dhe nuk mund të ndryshohen.';

  @override
  String get g02Rule4 =>
      'Shifrat e përsëritura theksohen që gabimet të dallohen lehtë.';

  @override
  String get g02Tip1 =>
      'Kërko rreshta, kolona ose kuti që kanë tashmë tetë shifra.';

  @override
  String get g02Tip2 =>
      'Nëse ngec, përdor një ndihmë — plotëson saktë një qelizë.';

  @override
  String get g02RevealCell => 'Zbulo një qelizë';

  @override
  String g02CellsLeft(Object count) {
    return 'Mbeten $count';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'U përdorën $count ndihma — zgjidhe pa ndihmë për rekord.',
      one: 'U përdor $count ndihmë — zgjidhe pa ndihmë për rekord.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective => 'Zbulo çdo katror që nuk fsheh minë.';

  @override
  String get g03Rule1 =>
      'Prek një katror për ta zbuluar. Prekja e parë është gjithmonë e sigurt.';

  @override
  String get g03Rule2 => 'Numri tregon sa mina prekin atë katror.';

  @override
  String get g03Rule3 =>
      'Mbaje të shtypur një katror për të vënë flamur te një minë e dyshuar.';

  @override
  String get g03Rule4 =>
      'Prek një numër të zbuluar, kur të gjitha minat e tij kanë flamur, për të hapur të tjerët.';

  @override
  String get g03Rule5 => 'Nëse zbulon një minë, raundi mbaron.';

  @override
  String get g03Tip1 =>
      'Fillo nga mesi — prekja e parë hap gjithmonë një zonë të tërë.';

  @override
  String get g03Tip2 =>
      'Një \"1\" që prek vetëm një katror të fshehur do të thotë se ai katror është minë.';

  @override
  String g03ClearedIn(Object time) {
    return 'U pastrua për $time';
  }

  @override
  String get g03HitMine => 'Goditje në minë';

  @override
  String get g03MinesShown => 'Minat e mbetura shfaqen me të kuqe.';

  @override
  String get g03Mines => 'Mina';

  @override
  String get g03Reveal => 'Zbulo';

  @override
  String get g03Flag => 'Flamur';

  @override
  String get g03Flagged => 'me flamur';

  @override
  String get g03Hidden => 'fshehur';

  @override
  String get g03Mine => 'minë';

  @override
  String get g04Objective => 'Ha sa më shumë ushqim pa u përplasur.';

  @override
  String get g04Rule1 =>
      'Rrëshqit ose përdor shigjetat për të drejtuar gjarprin.';

  @override
  String get g04Rule2 => 'Çdo copë ushqimi jep 10 pikë dhe e zgjat gjarprin.';

  @override
  String get g04Rule3 => 'Gjarpri shpejtohet ndërsa rritet.';

  @override
  String get g04Rule4 => 'Goditja e murit ose e trupit tënd e mbyll lojën.';

  @override
  String get g04Tip1 =>
      'Mund ta ndjekësh pa rrezik bishtin tënd — ai largohet nga rruga.';

  @override
  String get g04Tip2 => 'Në fillim qëndro nga anët dhe lëre mesin të lirë.';

  @override
  String get g04Perfect => 'Lojë e përsosur — e mbushe fushën!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'Gjatësia $length · Pikë $score';
  }

  @override
  String get g04Length => 'Gjatësia';

  @override
  String get g04FooterRunning => 'Rrëshqit për drejtim.';

  @override
  String get g04FooterIdle => 'Rrëshqit ose shtyp luaj për të filluar.';

  @override
  String get g05Objective =>
      'Pastro sa më shumë rreshta para se stiva të arrijë lart.';

  @override
  String get g05Rule1 =>
      'Rrëshqit majtas ose djathtas për të lëvizur copën; prek për ta rrotulluar.';

  @override
  String get g05Rule2 => 'Rrëshqit poshtë për ta lëshuar copën menjëherë.';

  @override
  String get g05Rule3 =>
      'Mbush një rresht të tërë për ta pastruar dhe fituar pikë.';

  @override
  String get g05Rule4 =>
      'Pastrimi i disa rreshtave njëherësh jep shumë më tepër pikë.';

  @override
  String get g05Rule5 =>
      'Çdo dhjetë rreshta rritet niveli dhe copat bien më shpejt.';

  @override
  String get g05Tip1 => 'Vija e zbehtë tregon ku do të ulet copa.';

  @override
  String get g05Tip2 =>
      'Ruaj një copë që s\'mund ta vendosësh ende dhe ktheje më vonë.';

  @override
  String get g05Tip3 =>
      'Mbaj një kolonë të lirë për një copë të gjatë, që të pastrosh katër rreshta.';

  @override
  String get g05Lines => 'Vija';

  @override
  String get g05ToppedOut => 'Stiva arriti majën';

  @override
  String g05LinesLevel(Object lines, Object level) {
    return 'Vija: $lines · Niveli: $level';
  }

  @override
  String get g05FieldRunning =>
      'Fusha e lojës. Prek për rrotullim; rrëshqit për lëvizje ose lëshim.';

  @override
  String get g05FieldIdle => 'Fusha e lojës. Prek për të nisur.';

  @override
  String get g05Hold => 'Ruaj';

  @override
  String get g05Next => 'Tjetra';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: bosh';
  }

  @override
  String g05SlotPiece(Object slot, Object piece) {
    return '$slot: copa $piece';
  }

  @override
  String get g05MoveLeft => 'Lëviz majtas';

  @override
  String get g05Rotate => 'Rrotullo';

  @override
  String get g05HardDrop => 'Lësho menjëherë';

  @override
  String get g05MoveRight => 'Lëviz djathtas';

  @override
  String get g06Objective =>
      'Rrëshqit pllakat derisa të lexohen 1 deri 15, me boshllëkun në fund.';

  @override
  String get g06Rule1 =>
      'Prek çdo pllakë në të njëjtin rresht ose kolonë me vendin bosh.';

  @override
  String get g06Rule2 =>
      'I gjithë rreshti ose kolona mes pllakës dhe boshllëkut rrëshqet njëherësh.';

  @override
  String get g06Rule3 => 'Pllakat që janë në vendin e duhur theksohen.';

  @override
  String get g06Tip1 =>
      'Zgjidh fillimisht rreshtin e sipërm, pastaj kolonën e majtë dhe vazhdo nga brenda.';

  @override
  String get g06Tip2 => 'Çdo fushë e ndarë ka patjetër zgjidhje.';

  @override
  String get g06Placed => 'Në vend';

  @override
  String get g06Footer => 'Prek një pllakë të ngritur për ta rrëshqitur.';

  @override
  String g06Tile(Object value, Object row, Object col) {
    return 'Pllaka $value, rreshti $row, kolona $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
    return 'Pllaka $value, rreshti $row, kolona $col, mund të lëvizë';
  }

  @override
  String get g07Objective => 'Rendit katër disqet e tua në rresht para IA-së.';

  @override
  String get g07Rule1 => 'Prek një kolonë për të lëshuar një disk.';

  @override
  String get g07Rule2 => 'Disqet grumbullohen nga poshtë lart.';

  @override
  String get g07Rule3 =>
      'Katër në rresht fitojnë — horizontalisht, vertikalisht ose diagonalisht.';

  @override
  String get g07Rule4 => 'Nëse fusha mbushet pa asnjë vijë, është barazim.';

  @override
  String get g07Tip1 => 'Kolona e mesit merr pjesë në më shumë vija fituese.';

  @override
  String get g07Tip2 => 'Kërko një lëvizje që të jep dy kërcënime njëherësh.';

  @override
  String get g07FourInRow => 'Katër në rresht.';

  @override
  String get g07AiWins => 'IA fiton';

  @override
  String get g07TryCentre => 'Herën tjetër provo kolonën e mesit.';

  @override
  String get g07YourTurn =>
      'Radha jote — prek një kolonë për të lëshuar diskun.';

  @override
  String g07ColumnDrop(Object col) {
    return 'Kolona $col, prek për të lëshuar';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'Kolona $col, plot';
  }

  @override
  String get g08Objective => 'Mbush katrorët që formojnë figurën e fshehur.';

  @override
  String get g08Rule1 =>
      'Numrat pranë rreshtit ose kolonës tregojnë me radhë grupet e katrorëve të mbushur.';

  @override
  String get g08Rule2 =>
      'Shenja \"3 1\" do të thotë tre të mbushur, të paktën një boshllëk, pastaj një i mbushur.';

  @override
  String get g08Rule3 =>
      'Prek një katror për ta mbushur; prek sërish për ta zbrazur.';

  @override
  String get g08Rule4 =>
      'Përdor mënyrën me kryq për të shënuar katrorët që di se janë bosh.';

  @override
  String get g08Rule5 => 'Numri zbehet kur vija përputhet me të.';

  @override
  String get g08Tip1 =>
      'Fillo me numrat më të mëdhenj — kanë më pak pozicione të mundshme.';

  @override
  String get g08Tip2 =>
      'Çdo enigmë zgjidhet me deduksion; s\'ke nevojë të hamendësosh.';

  @override
  String get g08ClearMarks => 'Fshi shenjat';

  @override
  String get g08Left => 'Mbeten';

  @override
  String get g08Complete => 'Figura u plotësua!';

  @override
  String get g08NoMistakes => 'U zgjidh pa asnjë gabim.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gabime gjatë rrugës.',
      one: '$count gabim gjatë rrugës.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'Mbush';

  @override
  String get g08Cross => 'Kryq';

  @override
  String get g08Filled => 'mbushur';

  @override
  String get g08Crossed => 'shënuar me kryq';

  @override
  String get g09Objective =>
      'Gjej fjalën e fshehur me pesë shkronja brenda gjashtë provave.';

  @override
  String get g09Rule1 =>
      'Shkruaj një fjalë me pesë shkronja dhe shtyp Enter për ta dërguar.';

  @override
  String get g09Rule2 =>
      'Pllaka jeshile do të thotë se shkronja është e saktë dhe në vendin e duhur.';

  @override
  String get g09Rule3 =>
      'Pllaka e verdhë do të thotë se shkronja është në fjalë, por diku tjetër.';

  @override
  String get g09Rule4 =>
      'Pllaka gri do të thotë se shkronja nuk është fare në fjalë.';

  @override
  String get g09Rule5 => 'Tastiera ngjyroset ndërsa mëson ç\'bën çdo shkronjë.';

  @override
  String get g09Rule6 =>
      'Mënyra e vështirë (flaka, para provës së parë): çdo ndihmë e shfaqur duhet përdorur — shkronjat jeshile mbeten në vend, të verdhat duhet të shfaqen.';

  @override
  String get g09Tip1 =>
      'Fillo me një fjalë plot zanore dhe bashkëtingëllore të shpeshta.';

  @override
  String get g09Tip2 =>
      'Një shkronjë e përsëritur shënohet vetëm aq herë sa e përmban përgjigjja.';

  @override
  String get g09HardOn =>
      'Mënyra e vështirë: ndihmat e shfaqura duhen përdorur';

  @override
  String get g09HardOff => 'Mënyra e vështirë fikur';

  @override
  String get g09TooShort => 'Shkronja të pakta';

  @override
  String get g09NotAWord => 'Nuk është në listë';

  @override
  String get g09RoundOver => 'Raundi mbaroi';

  @override
  String get g09UseHints => 'Përdor ndihmat';

  @override
  String g09MustPlace(Object position, Object letter) {
    return 'Shkronja $position duhet të jetë $letter.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'Prova duhet të përmbajë $letter.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'U zgjidh me $count prova',
      one: 'U zgjidh me $count provë',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'Seria: $count';
  }

  @override
  String get g09NextWord => 'Fjala tjetër';

  @override
  String g09WordWas(Object word) {
    return 'Fjala ishte $word';
  }

  @override
  String get g09StreakReset => 'Seria jote u rivendos.';

  @override
  String get g09TryAnother => 'Provo tjetër';

  @override
  String get g09HardModeOnTooltip => 'Mënyra e vështirë aktive';

  @override
  String get g09HardModeTooltip => 'Mënyra e vështirë (para provës së parë)';

  @override
  String get g09Tries => 'Prova';

  @override
  String get g09Correct => 'saktë';

  @override
  String get g09WrongPlace => 'vend i gabuar';

  @override
  String get g09NotInWord => 'jo në fjalë';

  @override
  String get g09NotSubmitted => 'e padërguar';

  @override
  String get g09Enter => 'ENTER';

  @override
  String get g10Objective => 'Fik çdo dritë.';

  @override
  String get g10Rule1 =>
      'Prekja e një drite ndryshon atë dhe katër dritat pranë saj.';

  @override
  String get g10Rule2 => 'Fqinjët diagonalë nuk preken.';

  @override
  String get g10Rule3 => 'Shtypja e së njëjtës dritë dy herë e anulon veten.';

  @override
  String get g10Rule4 => 'Çdo enigmë e ndarë mund të zgjidhet.';

  @override
  String get g10Tip1 =>
      'Puno nga lart poshtë: pastro rreshtin e sipërm, pastaj përdor atë nën të.';

  @override
  String get g10Tip2 =>
      'Radha nuk ka rëndësi — vetëm cilat drita shtyp dhe sa herë.';

  @override
  String get g10Lit => 'Ndezur';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Të gjitha dritat u fikën me $count lëvizje',
      one: 'Të gjitha dritat u fikën me $count lëvizje',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer => 'Prek një dritë për ta ndryshuar atë dhe fqinjët.';

  @override
  String get g10On => 'ndezur';

  @override
  String get g10Off => 'fikur';

  @override
  String get commonColorBlue => 'Blu';

  @override
  String get commonColorYellow => 'E verdhë';

  @override
  String get commonColorGreen => 'Jeshile';

  @override
  String get commonColorRed => 'E kuqe';

  @override
  String get commonColorPurple => 'Vjollcë';

  @override
  String get commonColorCyan => 'Cian';

  @override
  String get commonColorPink => 'Rozë';

  @override
  String get commonColorOrange => 'Portokalli';

  @override
  String get commonColorLime => 'Laim';

  @override
  String get commonColorNavy => 'Blu e errët';

  @override
  String get commonNormal => 'Normale';

  @override
  String get commonUndo => 'Zhbëj';

  @override
  String get commonRestart => 'Rifillo';

  @override
  String get commonNewPuzzle => 'Enigmë e re';

  @override
  String get commonNextPuzzle => 'Enigma tjetër';

  @override
  String get commonNextLevel => 'Niveli tjetër';

  @override
  String get commonPlayAgain => 'Luaj sërish';

  @override
  String get commonChooseLevel => 'Zgjidh nivelin';

  @override
  String get commonPairs => 'Çifte';

  @override
  String get commonFound => 'Gjetur';

  @override
  String get commonWins => 'Fitore';

  @override
  String commonBestTime(Object time) {
    return 'Koha rekord: $time';
  }

  @override
  String get commonOutOfMoves => 'S\'ka lëvizje';

  @override
  String get commonDirUp => 'lart';

  @override
  String get commonDirDown => 'poshtë';

  @override
  String get commonDirLeft => 'majtas';

  @override
  String get commonDirRight => 'djathtas';

  @override
  String get g11Objective =>
      'Zbulo kodin e fshehur me katër ngjyra brenda dhjetë provave.';

  @override
  String get g11Rule1 =>
      'Prek një vend për ta zgjedhur, pastaj prek një ngjyrë për ta vendosur.';

  @override
  String get g11Rule2 => 'Dërgo provën kur të katër vendet janë plot.';

  @override
  String get g11Rule3 =>
      'Kunji i mbushur do të thotë se një ngjyrë është e saktë dhe në vendin e duhur.';

  @override
  String get g11Rule4 =>
      'Kunji bosh do të thotë se një ngjyrë është e saktë, por në vend të gabuar.';

  @override
  String get g11Rule5 =>
      'Pozicioni i kunjave nuk tregon se për cilin vend bëhet fjalë.';

  @override
  String get g11Tip1 =>
      'Fillo duke provuar cilat ngjyra janë fare, pastaj vendosi.';

  @override
  String get g11Tip2 =>
      'Ndihma plotëson një provë që përputhet me gjithçka që di.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · $colors ngjyra';
  }

  @override
  String get g11SuggestGuess => 'Sugjero një provë';

  @override
  String get g11Tries => 'Prova';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'U thye me $count prova',
      one: 'U thye me $count provë',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'S\'ka më prova';

  @override
  String g11CodeWas(Object code) {
    return 'Kodi ishte $code.';
  }

  @override
  String get g11EmptySlot => 'Vend bosh';

  @override
  String get g11FilledSlot => 'Vend i mbushur';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return '$exact të sakta, $misplaced në vend të gabuar';
  }

  @override
  String get g11Submit => 'Dërgo provën';

  @override
  String get g12Objective =>
      'Mbulo gjithë fushën me një ngjyrë para se të mbarojnë lëvizjet.';

  @override
  String get g12Rule1 => 'Zona jote fillon nga qoshja lart majtas.';

  @override
  String get g12Rule2 =>
      'Zgjidh një ngjyrë për të ringjyrosur gjithë zonën tënde.';

  @override
  String get g12Rule3 =>
      'Qelizat që e prekin zonën dhe kanë atë ngjyrë i bashkohen.';

  @override
  String get g12Rule4 =>
      'Qelizat lidhen vetëm lart, poshtë, majtas e djathtas — kurrë diagonalisht.';

  @override
  String get g12Tip1 => 'Çdo ngjyrë tregon sa qeliza do të të sillte.';

  @override
  String get g12Tip2 =>
      'Fitimi më i madh i menjëhershëm s\'është gjithmonë lëvizja më e mirë afatgjatë.';

  @override
  String get g12PlayBestMove => 'Luaj lëvizjen më të mirë';

  @override
  String get g12Claimed => 'Pushtuar';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'U mbulua me $count lëvizje',
      one: 'U mbulua me $count lëvizje',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return '$count të tepërta.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return '$percent% e pushtuar.';
  }

  @override
  String get g12CurrentColour => 'Ngjyra aktuale';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fiton $count qeliza',
      one: 'Fiton $count qelizë',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective =>
      'Lidh çdo çift pikash të njëjta dhe mbush çdo katror.';

  @override
  String get g13Rule1 =>
      'Tërhiq nga një pikë te çifti i saj për të vizatuar tubin.';

  @override
  String get g13Rule2 =>
      'Tubat s\'mund të kryqëzohen — vizatimi mbi tjetrin e pret atë.';

  @override
  String get g13Rule3 =>
      'Tërhiq mbrapsht përgjatë tubit për të zhbërë një pjesë të tij.';

  @override
  String get g13Rule4 =>
      'Enigma zgjidhet vetëm kur çdo katror është i mbuluar.';

  @override
  String get g13Tip1 => 'Fillo me pikat në qoshe dhe anë — kanë më pak rrugë.';

  @override
  String get g13Tip2 =>
      'Nëse në një katror arrin vetëm një ngjyrë, ajo ngjyrë duhet ta përdorë.';

  @override
  String get g13ClearAll => 'Fshi të gjithë tubat';

  @override
  String get g13Filled => 'Mbushur';

  @override
  String get g13Won => 'Të gjithë tubat u lidhën';

  @override
  String g13WonDetail(Object count) {
    return 'Fusha u mbush me $count ngjyra.';
  }

  @override
  String get g13Hint => 'Tërhiq nga një pikë te çifti i saj.';

  @override
  String get g14Objective => 'Shtyj çdo kuti mbi një katror synim të shënuar.';

  @override
  String get g14Rule1 => 'Rrëshqit ose përdor shigjetat për të ecur.';

  @override
  String get g14Rule2 => 'Kur ecën drejt një kutie, e shtyn një katror.';

  @override
  String get g14Rule3 =>
      'Mund vetëm të shtysh — kurrë të tërheqësh — dhe një kuti njëherësh.';

  @override
  String get g14Rule4 => 'Kutia me mure në dy anë fqinje nuk lëviz më kurrë.';

  @override
  String get g14Tip1 =>
      'Kutitë e shtyra në qoshe ngecin; loja do të të paralajmërojë.';

  @override
  String get g14Tip2 =>
      'Zhbëj pa frikë — të planifikosh është më mirë se të hamendësosh.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Niveli u kalua me $count lëvizje',
      one: 'Niveli u kalua me $count lëvizje',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shtytje.',
      one: '$count shtytje.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'Një kuti ka ngecur në qoshe';

  @override
  String get g14StuckDetail => 'Zhbëj ose rifillo nivelin.';

  @override
  String get g14Boxes => 'Kuti';

  @override
  String get g14Done => 'Gati';

  @override
  String get g14Wall => 'mur';

  @override
  String get g14You => 'ti';

  @override
  String get g14YouOnGoal => 'ti, mbi synim';

  @override
  String get g14Box => 'kuti';

  @override
  String get g14BoxOnGoal => 'kuti, mbi synim';

  @override
  String get g14Goal => 'synim';

  @override
  String get g14Floor => 'dysheme';

  @override
  String get g14LevelFirstSteps => 'Hapat e parë';

  @override
  String get g14LevelTwoBoxes => 'Dy kuti';

  @override
  String get g14LevelCornerStore => 'Dyqani i qoshes';

  @override
  String get g14LevelSideBySide => 'Krah për krah';

  @override
  String get g14LevelCorridor => 'Korridori';

  @override
  String get g14LevelCrossing => 'Kryqëzimi';

  @override
  String get g14LevelThreeInARow => 'Tre në rresht';

  @override
  String get g14LevelAroundTheBlock => 'Rreth bllokut';

  @override
  String get g14LevelPantry => 'Qilari';

  @override
  String get g14LevelZigZag => 'Zigzag';

  @override
  String get g14LevelFourCorners => 'Katër qoshet';

  @override
  String get g14LevelWarehouse => 'Depoja';

  @override
  String get g15Objective =>
      'Rrotullo tubat që çdo pllakë të lidhet me burimin.';

  @override
  String get g15Rule1 =>
      'Prek një pllakë për ta kthyer çerek rrotullimi në drejtimin orar.';

  @override
  String get g15Rule2 => 'Uji rrjedh nga qoshja lart majtas.';

  @override
  String get g15Rule3 => 'Tubat me ujë theksohen; të thatët mbeten të zbehtë.';

  @override
  String get g15Rule4 =>
      'Enigma zgjidhet kur çdo pllakë ka ujë dhe asnjë tub s\'mbetet i hapur.';

  @override
  String get g15Tip1 =>
      'Puno nga burimi jashtë — pllaka me ujë është e rregulluar.';

  @override
  String get g15Tip2 =>
      'Pllakat në qoshe dhe anë kanë më pak pozicione të vlefshme.';

  @override
  String get g15FixTile => 'Rregullo një pllakë';

  @override
  String get g15Turns => 'Kthime';

  @override
  String get g15Fed => 'Me ujë';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rrjeti u plotësua me $count kthime',
      one: 'Rrjeti u plotësua me $count kthim',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'Prek një pllakë për ta rrotulluar.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'hapur $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'burim, hapur $sides, $state';
  }

  @override
  String get g15Flowing => 'me ujë';

  @override
  String get g15Dry => 'thatë';

  @override
  String get g16Objective =>
      'Përsërit vargun e ngjyrave. Rritet me një në çdo raund.';

  @override
  String get g16Rule1 => 'Shiko butonat të ndriçohen me radhë.';

  @override
  String get g16Rule2 => 'Prekji në të njëjtën radhë.';

  @override
  String get g16Rule3 => 'Një buton i gabuar e mbyll lojën.';

  @override
  String get g16Rule4 => 'Vargu shpejtohet çdo pesë raunde.';

  @override
  String get g16Tip1 =>
      'Thuaji ngjyrat me zë — tingulli mbahet mend më lehtë se pamja.';

  @override
  String get g16Tip2 => 'Ndaji vargjet e gjata në çifte, jo si një listë.';

  @override
  String get g16PressStart => 'Shtyp Fillo për të luajtur';

  @override
  String get g16Watch => 'Vëzhgo vargun…';

  @override
  String g16YourTurn(Object count) {
    return 'Radha jote — edhe $count';
  }

  @override
  String g16Reached(Object level) {
    return 'Arrite nivelin $level';
  }

  @override
  String g16Lit(Object color) {
    return '$color, ndezur';
  }

  @override
  String get g17Objective => 'Gjej çdo çift me sa më pak lëvizje.';

  @override
  String get g17Rule1 => 'Prek një letër për ta kthyer me faqe lart.';

  @override
  String get g17Rule2 => 'Kthe dy letra: nëse përputhen, mbeten të hapura.';

  @override
  String get g17Rule3 => 'Nëse nuk përputhen, të dyja kthehen përsëri.';

  @override
  String get g17Rule4 => 'Një lëvizje është një çift letrash i kthyer.';

  @override
  String get g17Tip1 =>
      'Puno një qoshe njëherësh — vendi mbahet mend më lehtë se simboli.';

  @override
  String get g17Tip2 => 'Kur kthen letër të re, thuaj ç\'është dhe ku ndodhet.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Të gjitha çiftet për $count lëvizje · $time',
      one: 'Të gjitha çiftet për $count lëvizje · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'Ndarje e re';

  @override
  String get g17Hint => 'Prek dy letra për të gjetur një çift.';

  @override
  String get g17Matched => 'gjetur';

  @override
  String get g17FaceUp => 'me faqe lart';

  @override
  String get g17FaceDown => 'me faqe poshtë';

  @override
  String g17Card(Object number, Object state) {
    return 'Letra $number, $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return 'Letra $number, $state, simboli $symbol';
  }

  @override
  String get g18Objective =>
      'Fundos të pesë anijet armike para se kompjuteri të fundosë tuat.';

  @override
  String get g18Rule1 => 'Prek një katror në rrjetën armike për të gjuajtur.';

  @override
  String get g18Rule2 =>
      'Katrori i kuq është goditje, pika e zbehtë është gabim.';

  @override
  String get g18Rule3 => 'Anijet janë të gjata 5, 4, 3, 3 dhe 2 katrorë.';

  @override
  String get g18Rule4 =>
      'Kompjuteri të përgjigjet pas çdo goditjeje tënde. Zgjidh te menyja sa mirë shënjestron: Lehtë gjuan rastësisht, Normale kërkon rreth një goditjeje, Vështirë synon ku anijet e tua mund të jenë ende.';

  @override
  String get g18Tip1 =>
      'Kërko në një rrjetë diagonale — asnjë anije s\'mund t\'i fshihet.';

  @override
  String get g18Tip2 =>
      'Pasi të godasësh, vazhdo përgjatë rreshtit dhe kolonës për pjesën tjetër.';

  @override
  String get g18FirstShot => 'Bëj goditjen e parë.';

  @override
  String get g18YouSank => 'Fundose një anije armike!';

  @override
  String get g18Hit => 'Në shenjë!';

  @override
  String get g18Miss => 'Gabove.';

  @override
  String g18TheySank(Object event) {
    return '$event Të fundosën një anije.';
  }

  @override
  String get g18Opponent => 'Kundërshtar';

  @override
  String get g18AiEasy => 'Lehtë — gjuan rastësisht';

  @override
  String get g18AiNormal => 'Normale — ndjek pas goditjes';

  @override
  String get g18AiHard => 'Vështirë — synon ku nxënë anijet';

  @override
  String get g18Shots => 'Gjuajtje';

  @override
  String get g18Enemy => 'Armiku';

  @override
  String get g18Yours => 'Tuat';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Flota armike u shkatërrua me $count gjuajtje',
      one: 'Flota armike u shkatërrua me $count gjuajtje',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'Flota jote u fundos';

  @override
  String get g18NewBattle => 'Betejë e re';

  @override
  String get g18EnemyWaters => 'Ujërat armike';

  @override
  String get g18TapToFire => 'Prek për të gjuajtur';

  @override
  String get g18YourFleet => 'Flota jote';

  @override
  String get g18IncomingFire => 'Zjarri armik';

  @override
  String get g18HitCell => 'goditje';

  @override
  String g18HitSunk(Object ship) {
    return 'goditje, $ship u fundos';
  }

  @override
  String get g18MissCell => 'gabim';

  @override
  String get g18Unknown => 'e panjohur';

  @override
  String get g18Carrier => 'Aeroplanmbajtëse';

  @override
  String get g18Battleship => 'Luftanije';

  @override
  String get g18Cruiser => 'Kryqëzor';

  @override
  String get g18Submarine => 'Nëndetëse';

  @override
  String get g18Destroyer => 'Shkatërruese';

  @override
  String get g19Objective => 'Gjej fjalën e fshehur shkronjë pas shkronje.';

  @override
  String get g19Rule1 => 'Prek një shkronjë për ta provuar.';

  @override
  String get g19Rule2 => 'Shkronjat e sakta shfaqen kudo që ndodhen.';

  @override
  String get g19Rule3 =>
      'Çdo shkronjë e gabuar vizaton një pjesë tjetër të figurës.';

  @override
  String get g19Rule4 => 'Gjashtë gabime dhe raundi humbet.';

  @override
  String get g19Tip1 => 'Fillo me zanoret — çdo fjalë ka të paktën një.';

  @override
  String get g19Tip2 =>
      'Kategoria është ndihmë e vërtetë; përdore për të ngushtuar kërkimin.';

  @override
  String get g19WordLength => 'Gjatësia e fjalës';

  @override
  String get g19AnyLength => 'Çdo gjatësi';

  @override
  String get g19Easy => 'Lehtë — 8 shkronja ose më shumë';

  @override
  String get g19Medium => 'Mesme — 7 shkronja';

  @override
  String get g19Hard => 'Vështirë — 6 shkronja ose më pak';

  @override
  String get g19Lives => 'Jetë';

  @override
  String g19YouGot(Object word) {
    return 'E gjete “$word”';
  }

  @override
  String g19WordWas(Object word) {
    return 'Fjala ishte “$word”';
  }

  @override
  String get g19NextWord => 'Fjala tjetër';

  @override
  String g19WordLabel(Object letters) {
    return 'Fjala: $letters';
  }

  @override
  String get g19Blank => 'bosh';

  @override
  String get g19NotTried => 'e paprovuar';

  @override
  String get g19Correct => 'e saktë';

  @override
  String get g19Wrong => 'gabim';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return '$count nga $max prova të gabuara';
  }

  @override
  String get g19TopicAnimals => 'Kafshë';

  @override
  String get g19TopicFood => 'Ushqime dhe pije';

  @override
  String get g19TopicPlaces => 'Vende';

  @override
  String get g19TopicScience => 'Shkencë';

  @override
  String get g19TopicSport => 'Sport dhe lojëra';

  @override
  String get g19TopicArt => 'Muzikë dhe art';

  @override
  String get g19TopicEveryday => 'Të përditshme';

  @override
  String get g20Objective =>
      'Gjej çdo fjalë të fshehur në rrjetën e shkronjave.';

  @override
  String get g20Rule1 =>
      'Fjalët shkojnë në çdo drejtim, edhe mbrapsht e diagonalisht — përveç nivelit Lehtë, ku shkojnë vetëm nga e majta në të djathtë ose poshtë.';

  @override
  String get g20Rule2 =>
      'Zgjidh te menyja Lehtë (10×10), Normale (12×12) ose Vështirë (14×14).';

  @override
  String get g20Rule3 =>
      'Tërhiq nga shkronja e parë te e fundit për ta marrë fjalën.';

  @override
  String get g20Rule4 => 'Fjalët e gjetura theksohen dhe fshihen nga lista.';

  @override
  String get g20Rule5 => 'Enigma përfundon kur gjenden të gjitha fjalët.';

  @override
  String get g20Tip1 =>
      'Kërko fillimisht shkronjat e rralla — ngushtojnë shpejt kërkimin.';

  @override
  String get g20Tip2 => 'Kontrollo diagonalet; anashkalohen më lehtë.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level — $size×$size, $count fjalë';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level — $size×$size, $count fjalë, vetëm përpara';
  }

  @override
  String g20Won(Object time) {
    return 'Të gjitha fjalët u gjetën për $time';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, e gjetur';
  }

  @override
  String get commonConflict => 'konflikt';

  @override
  String commonDigit(Object digit) {
    return 'Shifra $digit';
  }

  @override
  String get commonNewBoard => 'Fushë e re';

  @override
  String get commonNeeded => 'Duhen';

  @override
  String get commonFilled => 'Mbushur';

  @override
  String get commonUndecided => 'pa vendosur';

  @override
  String get commonCrossed => 'kryqëzuar';

  @override
  String get commonTarget => 'Synimi';

  @override
  String get g22Objective =>
      'Rrëshqit pllakat derisa të lexohen 1 deri 8, me boshllëkun në fund.';

  @override
  String get g22Rule1 => 'Prek një pllakë pranë boshllëkut për ta futur aty.';

  @override
  String get g22Rule2 =>
      'Pllakat më larg në rresht ose kolonë rrëshqasin si grup.';

  @override
  String get g22Rule3 => 'Çdo ndarje ka patjetër zgjidhje.';

  @override
  String get g22Tip1 =>
      'Përfundo fillimisht rreshtin e sipërm, pastaj kolonën e majtë — pjesa tjetër është enigmë 2×2.';

  @override
  String get g22Tip2 =>
      'Synimi tregon numrin më të vogël të lëvizjeve nga pozicioni fillestar.';

  @override
  String get g22Perfect => 'E përsosur — u zgjidh me sa më pak lëvizje';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'U zgjidh me $count lëvizje (më e mira ishte $best)',
      one: 'U zgjidh me $count lëvizje (më e mira ishte $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'Prek një pllakë pranë boshllëkut për ta rrëshqitur.';

  @override
  String get g22Gap => 'Boshllëk';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'Pllaka $value, rreshti $row, kolona $col';
  }

  @override
  String get g22InPlace => 'në vend';

  @override
  String get g22CanMove => 'mund të lëvizë';

  @override
  String get g23Objective =>
      'Mbush çdo katror të bardhë me 1–9 që çdo grup të japë shumën e vet.';

  @override
  String get g23Rule1 =>
      'Numri mbi diagonale është shuma e grupit në të djathtë të tij.';

  @override
  String get g23Rule2 => 'Numri nën diagonale është shuma e grupit poshtë tij.';

  @override
  String get g23Rule3 => 'Asnjë shifër nuk përsëritet brenda një grupi.';

  @override
  String get g23Rule4 => 'Prek një katror, pastaj një shifër për ta vendosur.';

  @override
  String get g23Tip1 =>
      'Fillo me grupet e shkurtra me shuma skajore: 3 në dy katrorë mund të jetë vetëm 1 dhe 2.';

  @override
  String get g23Tip2 =>
      'Katrori i përbashkët i dy grupeve ka dy kufizime — fillo aty.';

  @override
  String get g23Reveal => 'Zbulo përgjigjen';

  @override
  String get g23Boards => 'Fusha';

  @override
  String get g23Won => 'Çdo shumë del saktë';

  @override
  String get g23Block => 'Bllok';

  @override
  String g23Clue(Object parts) {
    return 'Përkufizimi: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'poshtë $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'djathtas $sum';
  }

  @override
  String get g24Objective =>
      'Hijezo katrorët që asnjë numër të mos përsëritet në rresht ose kolonë.';

  @override
  String get g24Rule1 =>
      'Prek një herë për të hijezuar, sërish për ta rrethuar, sërish për ta zbrazur.';

  @override
  String get g24Rule2 =>
      'Dy katrorë të hijezuar s\'mund të kenë brinjë të përbashkët.';

  @override
  String get g24Rule3 =>
      'Katrorët e pahijezuar duhet të mbeten të lidhur si një zonë.';

  @override
  String get g24Rule4 => 'Ia vlen të hijezohet vetëm një numër i përsëritur.';

  @override
  String get g24Tip1 =>
      'Kur tre numra të njëjtë janë në radhë, ai i mesit mbetet.';

  @override
  String get g24Tip2 =>
      'Rrethimi është shënim për ty — përdore për katrorët që ke vërtetuar se mbeten.';

  @override
  String get g24Repeats => 'Një numër ende përsëritet në rresht ose kolonë.';

  @override
  String get g24Touching => 'Dy katrorë të hijezuar preken.';

  @override
  String get g24NotRepeat => 'Një katror i hijezuar s\'ishte përsëritje.';

  @override
  String get g24Split => 'Katrorët e pahijezuar janë ndarë në zona të veçanta.';

  @override
  String get g24ShadeOne => 'Hijezo një katror';

  @override
  String get g24Shaded => 'Hijezuar';

  @override
  String get g24Won => 'Çdo rresht dhe kolonë është i pastër';

  @override
  String get g24Hint => 'Prek një katror për ta hijezuar.';

  @override
  String get commonShaded => 'e hijezuar';

  @override
  String get g24CircledState => 'rrethuar';

  @override
  String get g25Objective =>
      'Ngjyros rrjetën që çdo numër të jetë në një ishull të asaj madhësie dhe pjesa tjetër të jetë një det i lidhur.';

  @override
  String get g25Rule1 =>
      'Prek një qelizë për ta ndërruar: bosh → det → ishull → bosh.';

  @override
  String get g25Rule2 =>
      'Çdo ishull ka saktësisht një numër, të barabartë me madhësinë e tij.';

  @override
  String get g25Rule3 => 'Ishujt nuk preken kurrë brinjë për brinjë.';

  @override
  String get g25Rule4 => 'Deti është i gjithi një dhe nuk ka bllok 2×2.';

  @override
  String get g25Tip1 =>
      'Qeliza mes dy numrave duhet të jetë det — s\'mund t\'i përkasë të dyve.';

  @override
  String get g25Tip2 => 'Fillo me 1-shat: çdo fqinj i një 1-shi është det.';

  @override
  String get g25Pool => 'Një bllok 2×2 është i gjithi det.';

  @override
  String get g25SeaSplit => 'Deti është ndarë në pjesë të veçanta.';

  @override
  String get g25BadIsland => 'Një ishull ka madhësi të gabuar.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count qeliza ende të pavendosura.',
      one: '$count qelizë ende e pavendosur.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'Ngjyros një qelizë';

  @override
  String get g25Sea => 'Det';

  @override
  String get g25Left => 'Mbeten';

  @override
  String get g25Won => 'Çdo ishull ka madhësinë e duhur';

  @override
  String g25IslandOf(Object size) {
    return 'ishull me $size';
  }

  @override
  String get g25SeaState => 'det';

  @override
  String get g25IslandState => 'ishull';

  @override
  String get g26Objective =>
      'Vizato një lak të vetëm të mbyllur përgjatë pikave.';

  @override
  String get g26Rule1 =>
      'Prek mes dy pikave për të ndërruar: asgjë → vijë → kryq → asgjë.';

  @override
  String get g26Rule2 =>
      'Numri tregon sa nga katër brinjët e asaj qelize përdor laku.';

  @override
  String get g26Rule3 => 'Laku nuk degëzohet e nuk kryqëzon veten.';

  @override
  String get g26Rule4 => 'Të gjitha vijat duhet të formojnë një lak, jo disa.';

  @override
  String get g26Tip1 =>
      '0 do të thotë se asnjë brinjë s\'përdoret — vër kryq te të katra menjëherë.';

  @override
  String get g26Tip2 =>
      'Kryqet vlejnë sa vijat: përjashtimi i një brinje ngushton të tjerat.';

  @override
  String get g26Start => 'Prek mes dy pikave për të vizatuar vijë.';

  @override
  String get g26Branch => 'Një pikë ka më shumë se dy vija.';

  @override
  String get g26WrongClue => 'Një numër s\'përputhet me brinjët e tij.';

  @override
  String get g26LooseEnd => 'Vija ka një skaj të lirë.';

  @override
  String get g26TwoLoops => 'Ka më shumë se një lak.';

  @override
  String get g26DrawOne => 'Vizato një vijë';

  @override
  String get g26Lines => 'Vija';

  @override
  String get g26Won => 'Një lak i pastër';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'Brinja horizontale nga rreshti $row, kolona $col, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'Brinja vertikale nga rreshti $row, kolona $col, $state';
  }

  @override
  String get commonBlank => 'bosh';

  @override
  String get g26Line => 'vijë';

  @override
  String get g27Objective =>
      'Ndriço çdo katror të bardhë pa lejuar që dy llamba të ndriçojnë njëra-tjetrën.';

  @override
  String get g27Rule1 =>
      'Prek një katror të bardhë për të ndërruar: bosh → llambë → kryq → bosh.';

  @override
  String get g27Rule2 =>
      'Llamba ndriçon katrorin e vet, si dhe rreshtin e kolonën derisa ta ndalë muri.';

  @override
  String get g27Rule3 => 'Asnjë llambë s\'duhet të ndriçojë një tjetër.';

  @override
  String get g27Rule4 => 'Muri me numër duhet të prekë saktësisht aq llamba.';

  @override
  String get g27Tip1 =>
      '0 përjashton të katër katrorët pranë — vër kryq menjëherë.';

  @override
  String get g27Tip2 =>
      '4 mbush të katër; 3 në qoshe është pothuajse po aq i detyruar.';

  @override
  String get g27SeeEachOther => 'Dy llamba po ndriçojnë njëra-tjetrën.';

  @override
  String get g27WrongClue => 'Një mur me numër ka numër të gabuar llambash.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count katrorë ende në errësirë.',
      one: '$count katror ende në errësirë.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'Vendos një llambë';

  @override
  String get g27Bulbs => 'Llamba';

  @override
  String get g27DarkPill => 'Errët';

  @override
  String get g27Won => 'Çdo katror është i ndriçuar';

  @override
  String get commonWall => 'mur';

  @override
  String g27WallNeeding(Object count) {
    return 'mur që kërkon $count';
  }

  @override
  String get g27Lit => 'ndriçuar';

  @override
  String get g27DarkState => 'errët';

  @override
  String get g27Bulb => 'llambë';

  @override
  String get g28Objective =>
      'Ngri një tendë pranë çdo peme, sipas numrave të rreshtave dhe kolonave.';

  @override
  String get g28Rule1 =>
      'Prek një katror për të ndërruar: bosh → tendë → bar → bosh.';

  @override
  String get g28Rule2 =>
      'Çdo tendë lidhet me një pemë drejtpërdrejt lart, poshtë, majtas ose djathtas.';

  @override
  String get g28Rule3 => 'Dy tenda s\'mund të preken, as në qoshe.';

  @override
  String get g28Rule4 =>
      'Numrat tregojnë sa tenda i takojnë atij rreshti ose kolone.';

  @override
  String get g28Tip1 =>
      'Rreshti ose kolona me 0 mund të mbushet menjëherë me bar.';

  @override
  String get g28Tip2 => 'Pema me vetëm një fqinj të lirë e detyron tendën aty.';

  @override
  String get g28Touching => 'Dy tenda po preken.';

  @override
  String get g28NoPairing => 'Tendat nuk çiftohen me pemët.';

  @override
  String get g28WrongCount => 'Numri i një rreshti ose kolone nuk përputhet.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Edhe $count tenda për të ngritur.',
      one: 'Edhe $count tendë për të ngritur.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'Ngri një tendë';

  @override
  String get g28Tents => 'Tenda';

  @override
  String get g28Trees => 'Pemë';

  @override
  String get g28Won => 'Çdo pemë ka tendën e vet';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kolona $column ka nevojë për $count tenda',
      one: 'Kolona $column ka nevojë për $count tendë',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rreshti $row ka nevojë për $count tenda',
      one: 'Rreshti $row ka nevojë për $count tendë',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'pemë';

  @override
  String get g28Tent => 'tendë';

  @override
  String get g28Grass => 'bar';

  @override
  String get g29Objective =>
      'Mbush qelizat që çdo rresht dhe kolonë të përputhet me numrin e vet.';

  @override
  String get g29Rule1 =>
      'Prek një qelizë për të ndërruar: e panjohur → e mbushur → e gdhendur → e panjohur.';

  @override
  String get g29Rule2 =>
      'Numri rendit gjatësitë e grupeve të mbushura përgjatë asaj vije, me radhë.';

  @override
  String get g29Rule3 => 'Grupet ndahen me të paktën një qelizë të gdhendur.';

  @override
  String get g29Rule4 =>
      'Forma gjendet kur çdo rresht dhe kolonë lexohet saktë.';

  @override
  String get g29Tip1 =>
      'Numri i barabartë me gjatësinë e vijës e mbush gjithë vijën.';

  @override
  String get g29Tip2 =>
      'Gdhendja e një qelize vlen sa mbushja — ajo ndan grupet.';

  @override
  String get g29SettleOne => 'Cakto një qelizë';

  @override
  String get g29Lines => 'Vija';

  @override
  String get g29Won => 'Forma lexohet saktë';

  @override
  String get g29NewShape => 'Formë e re';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Edhe $count vija për t\'u përputhur.',
      one: 'Edhe $count vijë për t\'u përputhur.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'Kolona $column, numrat $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'Rreshti $row, numrat $runs';
  }

  @override
  String get g29Zero => 'zero';

  @override
  String get g29FilledState => 'mbushur';

  @override
  String get g29Carved => 'e gdhendur';

  @override
  String get g30Objective =>
      'Mbush rrjetën që çdo rresht dhe kolonë të ketë çdo shifër një herë dhe çdo kafaz të arrijë synimin.';

  @override
  String get g30Rule1 => 'Prek një qelizë, pastaj një shifër për ta vendosur.';

  @override
  String get g30Rule2 =>
      'Kafazi është grupi me kontur të trashë; etiketa jep synimin dhe veprimin.';

  @override
  String get g30Rule3 => 'Zbritja dhe pjesëtimi funksionojnë në cilëndo radhë.';

  @override
  String get g30Rule4 => 'Kafazi me vetëm numër mban pikërisht atë shifër.';

  @override
  String get g30Tip1 => 'Kafazet me një qelizë janë falas — mbushi fillimisht.';

  @override
  String get g30Tip2 =>
      'Kafazi me dy qeliza dhe prodhim të madh zakonisht ka pak mundësi.';

  @override
  String get g30FillOne => 'Mbush një qelizë';

  @override
  String get g30Cages => 'Kafaze';

  @override
  String get g30Won => 'Çdo kafaz del saktë';

  @override
  String g30Holds(Object target) {
    return 'Kjo qelizë mban $target.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'Ky kafaz jep $target nga $count qeliza.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'kafazi $label';
  }

  @override
  String get commonCpu => 'CPU';

  @override
  String get commonComputerWins => 'Kompjuteri fiton.';

  @override
  String get commonComputerThinking => 'Kompjuteri po mendon…';

  @override
  String get commonDraw => 'Barazim.';

  @override
  String get commonYourTurnBlack => 'Radha jote — luan me të zezat.';

  @override
  String get commonWinningLine => 'vija fituese';

  @override
  String get commonSelected => 'zgjedhur';

  @override
  String get commonCanMoveHere => 'mund të lëvizë këtu';

  @override
  String get commonPuzzle => 'Enigma';

  @override
  String get g31Objective =>
      'Gjej cilën shifër përfaqëson çdo shkronjë që shuma të dalë.';

  @override
  String get g31Rule1 =>
      'Prek një shkronjë, pastaj një shifër për t\'ia caktuar.';

  @override
  String get g31Rule2 => 'Çdo shkronjë merr një shifër të ndryshme.';

  @override
  String get g31Rule3 => 'Asnjë fjalë nuk fillon me zero.';

  @override
  String get g31Rule4 => 'Enigma përfundon kur mbledhja është e saktë.';

  @override
  String get g31Tip1 =>
      'Shkronja e parë e një përgjigjeje më të gjatë është pothuajse gjithmonë 1.';

  @override
  String get g31Tip2 =>
      'Puno fillimisht kolonën më të djathtë — s\'ka mbartje.';

  @override
  String get g31ChoosePuzzle => 'Zgjidh enigmën';

  @override
  String get g31RevealLetter => 'Zbulo një shkronjë';

  @override
  String get g31Letters => 'Shkronja';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle — zgjidhur';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'Enigma: $puzzle';
  }

  @override
  String get g31AssignAll => 'Cakto çdo shkronjë për të kontrolluar shumën.';

  @override
  String g31Correct(Object total) {
    return '$total — saktë';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total, por përgjigjja është $target';
  }

  @override
  String g31Letter(Object letter) {
    return 'Shkronja $letter';
  }

  @override
  String get g31Unassigned => 'e pacaktuar';

  @override
  String get g31InUse => 'në përdorim';

  @override
  String get g32Objective =>
      'Rendit numrat që çdo rresht, kolonë dhe të dy diagonalet të japin të njëjtën shumë.';

  @override
  String get g32Rule1 => 'Prek një katror, pastaj një numër për ta vendosur.';

  @override
  String get g32Rule2 => 'Çdo numër përdoret saktësisht një herë.';

  @override
  String get g32Rule3 => 'Katrorët e errët janë dhënë dhe nuk lëvizin.';

  @override
  String get g32Rule4 => 'Numri që është në fushë lëviz kur e vendos sërish.';

  @override
  String get g32Tip1 =>
      'Katrori i mesit i 3×3 është gjithmonë numri i mesit, 5.';

  @override
  String get g32Tip2 => 'Vija e plotë dhe e gabuar shfaqet me të kuqe.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · shuma $total';
  }

  @override
  String get g32FillOne => 'Mbush një katror';

  @override
  String get commonPlaced => 'Vendosur';

  @override
  String get g32Lines => 'Vija';

  @override
  String g32Won(Object total) {
    return 'Çdo vijë jep $total';
  }

  @override
  String g32MustSum(Object total) {
    return 'Çdo vijë duhet të japë $total.';
  }

  @override
  String get g32Given => 'e dhënë';

  @override
  String get g32LineWrong => 'vijë e gabuar';

  @override
  String g32Number(Object number) {
    return 'Numri $number';
  }

  @override
  String get g32PlacedState => 'vendosur';

  @override
  String get g33Objective =>
      'Gjej çfarë jep qarku për hyrjet që të janë dhënë.';

  @override
  String get g33Rule1 => 'Çdo raund jep bitet hyrëse. Ndiqi nëpër porta.';

  @override
  String get g33Rule2 => 'Pastaj parashiko daljen: prek 0 ose 1.';

  @override
  String get g33Rule3 =>
      'Pasi të përgjigjesh, telat ndizen dhe tregojnë ç\'ndodhi vërtet.';

  @override
  String g33Rule4(Object count) {
    return 'Përgjigjet e sakta radhazi krijojnë seri. Pas $count qarqeve të punuara me dorë vjen Qark i rastit: një i ri në çdo raund.';
  }

  @override
  String get g33Tip1 => 'Puno nga lart poshtë, duke shënuar çdo tel.';

  @override
  String get g33Tip2 =>
      'NAND dhe NOR janë thjesht AND dhe OR me përgjigje të përmbysur.';

  @override
  String get g33ChooseCircuit => 'Zgjidh qarkun';

  @override
  String get g33RandomOption => 'Qark i rastit (i ri në çdo raund)';

  @override
  String get g33RandomCircuit => 'Qark i rastit';

  @override
  String g33HalfAdder(Object formula) {
    return 'Mbartja e gjysmëmbledhësit: $formula';
  }

  @override
  String get g33Majority => 'Shumica: dy ose më shumë hyrje janë 1';

  @override
  String g33Correct(Object value) {
    return 'Saktë — dalja është $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'Dalja është $value, jo $guess';
  }

  @override
  String get g33NextCircuit => 'Qarku tjetër';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Thellësia $depth · $count porta',
      one: 'Thellësia $depth · $count portë',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'Qark tjetër';

  @override
  String get g33NewInputs => 'Hyrje të reja, i njëjti qark';

  @override
  String g33Input(Object name, Object value) {
    return 'Hyrja $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $gate e $inputs';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a dhe $b';
  }

  @override
  String get g33Question => 'Çfarë jep qarku në dalje?';

  @override
  String g33Answer(Object value) {
    return 'Përgjigjja $value';
  }

  @override
  String get g33HintAnd => 'Dalja është 1 vetëm kur të dyja hyrjet janë 1.';

  @override
  String get g33HintOr => 'Dalja është 1 kur të paktën një hyrje është 1.';

  @override
  String get g33HintNot => 'Dalja është e kundërta e A. B nuk është e lidhur.';

  @override
  String get g33HintXor => 'Dalja është 1 kur hyrjet ndryshojnë.';

  @override
  String get g33HintNand => 'Dalja është 0 vetëm kur të dyja hyrjet janë 1.';

  @override
  String get g33HintAndOr => 'Bëj AND për dy të parat, pastaj OR me C.';

  @override
  String get g33HintAndBOrC => 'Bëj OR për dy të fundit, pastaj AND me A.';

  @override
  String get g33HintNotXor => 'Përmbys fillimisht A, pastaj XOR me B.';

  @override
  String get g33HintXorNotC => 'A dhe B duhet të ndryshojnë, dhe C të jetë 0.';

  @override
  String get g33HintNor => 'NOR është 1 vetëm kur të dyja hyrjet janë 0.';

  @override
  String get g33HintHalfAdder =>
      'A duhet të jetë 1, dhe saktësisht njëri nga B ose C.';

  @override
  String get g33HintMajority =>
      'Dalja është 1 kur të paktën dy nga tri hyrjet janë 1.';

  @override
  String get g33HintRandom => 'Puno portë pas porte, duke shënuar çdo tel.';

  @override
  String get g34Objective =>
      'Merr objekte nga grumbujt. Kush merr të fundit varet nga rregulli që zgjedh.';

  @override
  String get g34Rule1 =>
      'Në radhën tënde, merr sa objekte të duash nga një grumbull.';

  @override
  String get g34Rule2 => 'Duhet të marrësh të paktën një.';

  @override
  String get g34Rule3 =>
      'Kompjuteri luan Nim në mënyrë të përsosur — nuk e humb kurrë fitoren.';

  @override
  String get g34Rule4 =>
      'Ndërro te menyja mes “i fundit fiton” dhe “i fundit humbet”.';

  @override
  String get g34Tip1 =>
      'Pozicioni është humbës për ty kur XOR i të gjithë grumbujve është zero.';

  @override
  String get g34Tip2 =>
      'Përpiqu t\'i lësh kompjuterit një pozicion të balancuar, jo të marrësh me lakmi.';

  @override
  String g34TakeFrom(Object pile) {
    return 'Merr nga grumbulli $pile.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'Kompjuteri mori $count nga grumbulli $pile.';
  }

  @override
  String get g34TapPile => 'Prek një grumbull për të marrë prej tij.';

  @override
  String get g34ScoringRule => 'Rregulli i fitores';

  @override
  String get g34Left => 'Mbeten';

  @override
  String get g34WonBanner => 'Munde një lojtar të përsosur';

  @override
  String get g34LostNormal => 'Kompjuteri mori objektin e fundit';

  @override
  String get g34LostMisere => 'Të mbeti objekti i fundit';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Grumbulli $pile, $count objekte',
      one: 'Grumbulli $pile, $count objekt',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return 'Merr $count';
  }

  @override
  String get g34RuleNormal => 'I fundit fiton';

  @override
  String get g34RuleNormalDesc => 'Merr objektin e fundit për të fituar.';

  @override
  String get g34RuleMisere => 'I fundit humbet';

  @override
  String get g34RuleMisereDesc =>
      'Kush detyrohet të marrë objektin e fundit, humbet.';

  @override
  String get g35Objective => 'Mbyll më shumë kuti se kompjuteri.';

  @override
  String get g35Rule1 =>
      'Prek mes dy pikave për të vizatuar brinjën më pranë gishtit.';

  @override
  String get g35Rule2 =>
      'Kur mbyll brinjën e katërt të kutisë, e merr — dhe luan sërish.';

  @override
  String get g35Rule3 => 'Loja mbaron kur vizatohen të gjitha brinjët.';

  @override
  String get g35Rule4 => 'Fiton kush ka më shumë kuti.';

  @override
  String get g35Tip1 =>
      'Mos vizato brinjën e tretë të kutisë: ia dhuron tjetrit.';

  @override
  String get g35Tip2 =>
      'Në fund, hapja e zinxhirit më të shkurtër jep më pak kuti.';

  @override
  String get g35YourTurn => 'Radha jote — prek mes dy pikave.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Barazim me $count kuti secili',
      one: 'Barazim me $count kuti secili',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'Brinja horizontale nga rreshti $row, kolona $col';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'Brinja vertikale nga rreshti $row, kolona $col';
  }

  @override
  String get g35Drawn => 'vizatuar';

  @override
  String get g35Open => 'hapur';

  @override
  String get g36Objective => 'Rendit shenjat e tua në vijë para kompjuterit.';

  @override
  String get g36Rule1 => 'Ti je X dhe luan gjithmonë i pari.';

  @override
  String get g36Rule2 => 'Prek një katror bosh për të vënë shenjën.';

  @override
  String get g36Rule3 =>
      'Klasikja kërkon tre në rresht; Gomoku katër në fushë 5×5.';

  @override
  String get g36Rule4 =>
      'Vija mund të jetë horizontale, vertikale ose diagonale.';

  @override
  String get g36Tip1 =>
      'Kompjuteri 3×3 luan përsosur — më e mira që mund të arrish është barazimi.';

  @override
  String get g36Tip2 =>
      'Në 3×3, të marrësh mesin i pari është hapja më e fortë.';

  @override
  String get g36YourTurn => 'Radha jote — je X.';

  @override
  String get g36Variant => 'Varianti';

  @override
  String get g36WinDrawLoss => 'F/B/H';

  @override
  String get g36DrawBanner => 'Askush s\'arriti të bënte vijë';

  @override
  String get g36Won => 'Arrite i pari';

  @override
  String get g36Lost => 'Kompjuteri arriti i pari';

  @override
  String get g36Gomoku => 'Gomoku 5×5';

  @override
  String get g37Objective => 'Rendit pesë gurë në rresht para kompjuterit.';

  @override
  String get g37Rule1 => 'Ti je i zi (●) dhe luan gjithmonë i pari.';

  @override
  String get g37Rule2 => 'Prek një kryqëzim për të vendosur gur.';

  @override
  String get g37Rule3 =>
      'Vija me pesë mund të jetë horizontale, vertikale ose diagonale.';

  @override
  String get g37Rule4 => 'Gurët nuk kapen e nuk hiqen kurrë.';

  @override
  String get g37Tip1 =>
      'Një treshe e hapur — tre gurë me vend në të dy skajet — bëhet katërshe e pandalshme nëse shpërfillet.';

  @override
  String get g37Tip2 =>
      'Vëzhgo të dy skajet e çdo vije; vargu i mbyllur nga të dyja anët s\'arrin kurrë pesë.';

  @override
  String get g37Tip3 =>
      'Zhbëj e kthen lëvizjen tënde dhe përgjigjen e kompjuterit bashkë.';

  @override
  String get g37Full => 'Fusha është plot — barazim.';

  @override
  String get g37WinLoss => 'F/H';

  @override
  String get g37DrawBanner => 'Asnjëra palë s\'bëri pesë';

  @override
  String get g37Won => 'Pesë në rresht';

  @override
  String get g37Lost => 'Kompjuteri bëri pesë i pari';

  @override
  String get g37BlackStone => 'gur i zi';

  @override
  String get g37WhiteStone => 'gur i bardhë';

  @override
  String get g38Objective =>
      'Përfundo me më shumë disqe në fushë se kompjuteri.';

  @override
  String get g38Rule1 => 'Ti je i zi (●) dhe luan gjithmonë i pari.';

  @override
  String get g38Rule2 =>
      'Lëvizja duhet të rrethojë një varg disqesh të kompjuterit mes diskut që vendos dhe një tëndit.';

  @override
  String get g38Rule3 =>
      'Çdo disk i rrethuar merr ngjyrën tënde, në të gjitha drejtimet njëherësh.';

  @override
  String get g38Rule4 =>
      'Pa lëvizje të lejuar, kalon radhën dhe tjetri luan sërish.';

  @override
  String get g38Rule5 => 'Loja mbaron kur asnjëra palë s\'mund të lëvizë.';

  @override
  String get g38Tip1 =>
      'Qoshet nuk kthehen kurrë mbrapsht — janë katrorët më të fortë.';

  @override
  String get g38Tip2 =>
      'Shmang katrorët pranë qoshes bosh; zakonisht ia dorëzojnë tjetrit.';

  @override
  String get g38Tip3 =>
      'Epërsia e madhe herët është kurth. Më pak disqe në mes të lojës shpesh do të thotë më shumë zgjedhje.';

  @override
  String g38DrawEach(Object count) {
    return 'Barazim — $count secili.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'Fiton ti $you–$cpu.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'Fiton kompjuteri $cpu–$you.';
  }

  @override
  String get g38Passed => 'Kompjuteri s\'kishte lëvizje — radha jote sërish.';

  @override
  String get g38DrawBanner => 'Fusha u nda përgjysmë';

  @override
  String get g38Won => 'Përfundove me më shumë disqe';

  @override
  String get g38Lost => 'Kompjuteri përfundoi me më shumë disqe';

  @override
  String get g38BlackDisc => 'disk i zi';

  @override
  String get g38WhiteDisc => 'disk i bardhë';

  @override
  String get g38Playable => 'e luajtshme';

  @override
  String get g39Objective =>
      'Gjej lëvizjen që detyron matin. I bardhi luan gjithmonë i pari.';

  @override
  String get g39Rule1 =>
      'Prek një figurë tënden, pastaj vendin ku duhet të shkojë.';

  @override
  String get g39Rule2 => 'Katrorët ku mund të shkojë ligjërisht janë shënuar.';

  @override
  String get g39Rule3 =>
      'Mati për 1 do një lëvizje; mati për 2 do një të dytë pas përgjigjes së të ziut.';

  @override
  String get g39Rule4 =>
      'Pranohet çdo lëvizje që jep vërtet mat, jo vetëm përgjigjja e ruajtur.';

  @override
  String get g39Tip1 =>
      'Kërko fillimisht shahet, pastaj pyet cilit mbreti s\'mund t\'i përgjigjet.';

  @override
  String get g39Tip2 =>
      'Mbretit pa katrorë shpëtimi shpesh i bëhet mat nga figura që e mbyllin figurat e veta.';

  @override
  String get g39Tip3 => 'Zbulo e luan zgjidhjen nëse preferon ta shohësh.';

  @override
  String get g39Solved => 'Shah mat — bukur!';

  @override
  String get g39FinishIt => 'Tani përfundoje.';

  @override
  String g39Replied(Object move) {
    return 'I ziu luajti $move. Tani përfundoje.';
  }

  @override
  String get g39Wrong => 'Jo ajo — provo sërish.';

  @override
  String get g39Puzzles => 'Enigma';

  @override
  String g39AllOption(Object count) {
    return 'Të gjitha enigmat ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'Mat për një ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'Mat për dy — më vështirë ($count)';
  }

  @override
  String get g39Reveal => 'Zbulo zgjidhjen';

  @override
  String get g39MateIn1 => 'Mat për një';

  @override
  String get g39MateIn2 => 'Mat për dy';

  @override
  String get commonPuzzlePrevious => 'Enigma e mëparshme';

  @override
  String get commonPuzzleNext => 'Enigma tjetër';

  @override
  String g39Title1(Object piece) {
    return 'Mat për 1 — $piece';
  }

  @override
  String g39Title2(Object piece) {
    return 'Mat për 2 — $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'Figura kyç: $piece në $square. Një nga lëvizjet e saj e mbyll menjëherë.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'Figura kyç: $piece në $square. Fillo me të — çdo përgjigje e të ziut çon në mat.';
  }

  @override
  String get g39King => 'Mbret';

  @override
  String get g39Queen => 'Dama';

  @override
  String get g39Rook => 'Top';

  @override
  String get g39Bishop => 'Oficer';

  @override
  String get g39Knight => 'Kalë';

  @override
  String get g39Pawn => 'Ushtar';

  @override
  String get g39WhiteKing => 'mbret i bardhë';

  @override
  String get g39WhiteQueen => 'damë e bardhë';

  @override
  String get g39WhiteRook => 'top i bardhë';

  @override
  String get g39WhiteBishop => 'oficer i bardhë';

  @override
  String get g39WhiteKnight => 'kalë i bardhë';

  @override
  String get g39WhitePawn => 'ushtar i bardhë';

  @override
  String get g39BlackKing => 'mbret i zi';

  @override
  String get g39BlackQueen => 'damë e zezë';

  @override
  String get g39BlackRook => 'top i zi';

  @override
  String get g39BlackBishop => 'oficer i zi';

  @override
  String get g39BlackKnight => 'kalë i zi';

  @override
  String get g39BlackPawn => 'ushtar i zi';

  @override
  String get g40Objective =>
      'Merr të gjithë gurët e kompjuterit ose lëre pa lëvizje.';

  @override
  String get g40Rule1 => 'Ti je i kuq dhe luan i pari, drejt lart.';

  @override
  String get g40Rule2 =>
      'Gurët lëvizin një katror diagonalisht në katror të errët.';

  @override
  String get g40Rule3 => 'Kërce mbi gurin fqinj të kundërshtarit për ta kapur.';

  @override
  String get g40Rule4 =>
      'Kapja është e detyrueshme — nëse ka kërcim, duhet ta bësh.';

  @override
  String get g40Rule5 =>
      'Kërcimi që mund të vazhdojë duhet të vazhdojë, në të njëjtën radhë.';

  @override
  String get g40Rule6 =>
      'Guri që arrin rreshtin e fundit bëhet damë dhe lëviz në të dy drejtimet.';

  @override
  String get g40Tip1 =>
      'Meqë kapjet janë të detyruara, ofrimi i një guri mund ta tërheqë kompjuterin ku s\'donte.';

  @override
  String get g40Tip2 =>
      'Të mbash rreshtin e fundit e pengon kompjuterin të bëjë damë.';

  @override
  String get g40Tip3 =>
      'Pa kapje ose lëvizje guri për 80 radhë, loja është barazim.';

  @override
  String get g40DrawStatus => 'Barazim — prej kohësh pa përparim.';

  @override
  String get g40KeepJumping => 'Vazhdo të kërcesh — duhet.';

  @override
  String get g40MustCapture => 'Duhet të kapësh.';

  @override
  String get g40YourTurn => 'Radha jote — je i kuqi.';

  @override
  String get g40DrawBanner => 'Asnjëra palë s\'bëri përparim';

  @override
  String get g40Won => 'E pastrove fushën';

  @override
  String get g40Lost => 'Kompjuteri e pastroi fushën';

  @override
  String get g40RedPiece => 'gur i kuq';

  @override
  String get g40RedKing => 'damë e kuqe';

  @override
  String get g40BlackPiece => 'gur i zi';

  @override
  String get g40BlackKing => 'damë e zezë';

  @override
  String get g40Movable => 'e lëvizshme';

  @override
  String commonColumn(Object column) {
    return 'Kolona $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'Kolona $column, letra $position';
  }

  @override
  String get commonFaceDown => 'me faqe poshtë';

  @override
  String commonFoundation(Object suit) {
    return 'Baza $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$rank $suit';
  }

  @override
  String get commonRankAce => 'As';

  @override
  String get commonRankJack => 'Fant';

  @override
  String get commonRankQueen => 'Dama';

  @override
  String get commonRankKing => 'Mbret';

  @override
  String get commonSuitSpades => 'maç';

  @override
  String get commonSuitHearts => 'kupa';

  @override
  String get commonSuitDiamonds => 'karo';

  @override
  String get commonSuitClubs => 'spathi';

  @override
  String get commonHome => 'Në bazë';

  @override
  String get commonNewDeal => 'Ndarje e re';

  @override
  String get commonAllFoundations => 'Të katër bazat u plotësuan.';

  @override
  String get commonTapDestination => 'Prek vendin ku duhet të shkojë letra.';

  @override
  String get commonHint => 'Ndihmë';

  @override
  String get commonOpponent => 'Kundërshtar';

  @override
  String commonPlayingLevel(Object level) {
    return 'Duke luajtur: $level';
  }

  @override
  String get commonNotRecordedHint => 'Nuk regjistrohet — përdore një ndihmë';

  @override
  String get commonLeft => 'Mbeten';

  @override
  String get commonGiven => 'e dhënë';

  @override
  String get commonPlayable => 'e luajtshme';

  @override
  String get g41Objective =>
      'Pastro të 144 pllakat duke marrë çifte të njëjta.';

  @override
  String get g41Rule1 =>
      'Pllaka është e lirë kur s\'ka gjë sipër dhe ana e majtë ose e djathtë është e lirë.';

  @override
  String get g41Rule2 =>
      'Prek dy pllaka të lira të të njëjtit lloj për t\'i marrë.';

  @override
  String get g41Rule3 =>
      'Çdo lule përputhet me çdo lule tjetër, dhe çdo stinë me çdo stinë.';

  @override
  String get g41Rule4 =>
      'Përziej i rindan pllakat e mbetura kur të mbarojnë lëvizjet.';

  @override
  String get g41Tip1 =>
      'Çdo ndarje mund të pastrohet, por jo çdo lëvizje e lejuar çon te fitorja.';

  @override
  String get g41Tip2 =>
      'Merr fillimisht pllakat lart dhe në skaje — hapin më shumë.';

  @override
  String get g41Tip3 =>
      'Zhbëj të kthen nëse ngec; ndihma tregon një çift që ende çon në fund.';

  @override
  String get g41Cleared => 'Fusha u pastrua.';

  @override
  String get g41NoMovesUndo => 'S\'ka lëvizje — zhbëj ose përziej.';

  @override
  String get g41NoMovesShuffle => 'S\'ka lëvizje — përziej për të vazhduar.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mbeten $count pllaka.',
      one: 'Mbetet $count pllakë.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'Përziej';

  @override
  String get g41Shuffles => 'Përzierje';

  @override
  String get g41NoShuffle => 'Pastruar pa përzierje';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'U pastrua me $count përzierje',
      one: 'U pastrua me $count përzierje',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'Pllaka $slot';
  }

  @override
  String get g41Free => 'e lirë';

  @override
  String get g41Blocked => 'e bllokuar';

  @override
  String get g41Hinted => 'e sugjeruar';

  @override
  String g41Circles(Object number) {
    return 'Rrathë $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'Bambu $number';
  }

  @override
  String g41Characters(Object number) {
    return 'Karaktere $number';
  }

  @override
  String get g41WindEast => 'Era lindore';

  @override
  String get g41WindSouth => 'Era jugore';

  @override
  String get g41WindWest => 'Era perëndimore';

  @override
  String get g41WindNorth => 'Era veriore';

  @override
  String get g41DragonRed => 'Dragoi i kuq';

  @override
  String get g41DragonGreen => 'Dragoi jeshil';

  @override
  String get g41DragonWhite => 'Dragoi i bardhë';

  @override
  String g41Flower(Object number) {
    return 'Lulja $number';
  }

  @override
  String g41Season(Object number) {
    return 'Stina $number';
  }

  @override
  String get g42Objective => 'Ndërto të katër bazat nga Asi deri te Mbreti.';

  @override
  String get g42Rule1 =>
      'Prek një letër për ta marrë, pastaj vendin ku duhet të shkojë. Zhbëj e kthen lëvizjen; vetë numërohet si lëvizje.';

  @override
  String get g42Rule2 =>
      'Në tavolinë, letrat vendosen poshtë me ngjyra të alternuara.';

  @override
  String get g42Rule3 => 'Vetëm Mbreti mund të fillojë një kolonë bosh.';

  @override
  String get g42Rule4 =>
      'Një varg letrash lëviz bashkë vetëm nëse është tashmë në radhë.';

  @override
  String get g42Rule5 =>
      'Prek pirgun për të kthyer një letër — ose tri njëherësh, ku luhet vetëm e sipërmja, nëse zgjedh Tërhiq tri te menyja. Pirgu riciklohet kur mbaron.';

  @override
  String get g42Tip1 =>
      'Kthe herët letrat me faqe poshtë — kolona e varrosur është barrë e kotë.';

  @override
  String get g42Tip2 =>
      'Të çosh shumë herët një letër te baza mund të lërë pa vend atë që i duhej. Gjithmonë mund ta zbresësh.';

  @override
  String get g42Tip3 =>
      'Kur të gjitha letrat janë me faqe lart, përfundimi merr komandën.';

  @override
  String get g42EveryCardUp => 'Të gjitha letrat janë hapur — përfundoje.';

  @override
  String g42HomeCount(Object count) {
    return '$count nga 52 në bazë.';
  }

  @override
  String get g42Draw => 'Tërhiq';

  @override
  String get g42DrawOne => 'Tërhiq një letër';

  @override
  String get g42DrawThree => 'Tërhiq tri — më vështirë';

  @override
  String get g42Finish => 'Përfundo';

  @override
  String get g42StockRecycle => 'Pirgu, bosh, prek për ta ricikluar';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pirgu, $count letra',
      one: 'Pirgu, $count letër',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'Mbetjet';

  @override
  String get g43Objective => 'Ndërto të katër bazat nga Asi deri te Mbreti.';

  @override
  String get g43Rule1 =>
      'Të gjitha letrat janë me faqe lart që në fillim — asgjë s\'fshihet.';

  @override
  String get g43Rule2 => 'Zhbëj e kthen lëvizjen; vetë numërohet si lëvizje.';

  @override
  String get g43Rule3 =>
      'Në tavolinë, letrat vendosen poshtë me ngjyra të alternuara.';

  @override
  String get g43Rule4 => 'Çdo letër mund të fillojë një kolonë bosh.';

  @override
  String get g43Rule5 => 'Një qelizë e lirë mban një letër.';

  @override
  String get g43Rule6 =>
      'Vargu lëviz vetëm nëse qelizat e lira mund ta mbartnin një nga një.';

  @override
  String get g43Tip1 =>
      'Kufiri i lëvizjes është (qeliza të lira + 1) × 2 për çdo kolonë bosh, prandaj qelizat e lira të lejojnë të lëvizësh çfarëdo.';

  @override
  String get g43Tip2 =>
      'Të zbrazësh një kolonë vlen më shumë se duket — dyfishon sa mund të lëvizësh.';

  @override
  String get g43Tip3 =>
      'Pothuajse çdo ndarje fitohet, ndaj ngecja zakonisht është lëvizje e gabuar, jo fat i keq.';

  @override
  String get g43NoMoves => 'S\'ka lëvizje — ndaj sërish.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Po mban $count letra — prek vendin.',
      one: 'Po mban $count letër — prek vendin.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mund të lëvizin $count letra njëherësh.',
      one: 'Mund të lëvizë $count letër njëherësh.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'Qeliza e lirë $number';
  }

  @override
  String get g44Objective =>
      'Ndërto tetë vargje nga Mbreti te Asi. Çdo varg i plotë del nga fusha.';

  @override
  String get g44Rule1 =>
      'Lëvize një letër mbi një saktësisht një gradë më lart — 7 shkon mbi 8.';

  @override
  String get g44Rule2 =>
      'Vargu zbritës lëviz si një njësi nëse s\'ka gjë sipër.';

  @override
  String get g44Rule3 => 'Çdo letër mund të fillojë një kolonë bosh.';

  @override
  String get g44Rule4 =>
      'Ndarja shton një letër në çdo kolonë, vetëm kur asnjë kolonë s\'është bosh.';

  @override
  String get g44Rule5 => 'Zbulimi i letrës me faqe poshtë e kthen atë.';

  @override
  String get g44Tip1 =>
      'Zbraz një kolonë kur mundesh — është i vetmi vend për Mbretin.';

  @override
  String get g44Tip2 =>
      'Para ndarjes, kontrollo që çdo kolonë të pranojë letrën që do marrë; një ndarje e papërdorshme riparohet me vështirësi.';

  @override
  String get g44Tip3 =>
      'Zhbëj është i pakufizuar deri te ndarja e fundit, ndaj të provosh një rrugë s\'kushton gjë.';

  @override
  String get g44AllRuns => 'Të tetë vargjet u plotësuan.';

  @override
  String get g44HoldingOne => 'Po mban një letër — prek ku shkon.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Po mban $count letra — prek ku shkojnë.',
      one: 'Po mban $count letër — prek ku shkon.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'S\'ka lëvizje e asgjë për të zhbërë.';

  @override
  String get g44FillEmpty => 'Mbush kolonën bosh para se të ndash.';

  @override
  String get g44NoMoves => 'S\'ka lëvizje — zhbëj ose ndaj sërish.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mbeten $count ndarje',
      one: 'Mbetet $count ndarje',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count letra me faqe poshtë.',
      one: '$count letër me faqe poshtë.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'Vargje';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return '$done nga $total vargje të plota';
  }

  @override
  String g44Deal(Object count) {
    return 'Ndaj ($count)';
  }

  @override
  String get g44CanDrop => 'mund të lëshohet këtu';

  @override
  String get g45Objective =>
      'Përfundo me më shumë gurë në depo se kundërshtari.';

  @override
  String get g45Rule1 =>
      'Prek një nga gjashtë gropat e tua për të marrë gurët.';

  @override
  String get g45Rule2 =>
      'Gurët lëshohen një për gropë në drejtim antiorar, edhe në depon tënde, por kurrë në të kundërshtarit.';

  @override
  String get g45Rule3 => 'Nëse guri i fundit bie në depon tënde, luan sërish.';

  @override
  String get g45Rule4 =>
      'Nëse bie në gropë bosh në anën tënde, kap atë gur dhe gjithçka në gropën përballë.';

  @override
  String get g45Rule5 =>
      'Kur njëra anë mbetet pa gurë, tjetra mban çfarë ka mbetur.';

  @override
  String get g45Tip1 =>
      'Radhët falas lidhen zinxhir — kërko gropën që arrin saktësisht depon, pastaj kërko sërish.';

  @override
  String get g45Tip2 => 'Gropa bosh në anën tënde është kurth që pret kapje.';

  @override
  String get g45Tip3 =>
      'Shiko çfarë lë lëvizja përballë gropave bosh të kundërshtarit.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'Fiton ti $you–$opponent.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'Fiton kundërshtari $opponent–$you.';
  }

  @override
  String g45Draw(Object count) {
    return 'Barazim me $count secili.';
  }

  @override
  String get g45Thinking => 'Kundërshtari po mendon…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'U kapën $count gurë.',
      one: 'U kap $count gur.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'Radhë falas — luaj sërish.';

  @override
  String get g45OpponentFreeTurn => 'Kundërshtari fitoi radhë falas.';

  @override
  String get g45YourTurn => 'Radha jote — prek një nga gropat.';

  @override
  String g45OpponentPit(Object number) {
    return 'Gropa $number e kundërshtarit';
  }

  @override
  String g45YourPit(Object number) {
    return 'Gropa jote $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, $count gurë',
      one: '$place, $count gur',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'Depoja jote';

  @override
  String get g45OpponentStore => 'Depoja e kundërshtarit';

  @override
  String get g46Objective => 'Zhvendos gjithë grumbullin te një shkop tjetër.';

  @override
  String get g46Rule1 =>
      'Prek një shkop për të ngritur diskun e sipërm, pastaj vendin ku duhet të shkojë.';

  @override
  String get g46Rule2 => 'Vetëm një disk lëviz njëherësh.';

  @override
  String get g46Rule3 =>
      'Një disk s\'mund të qëndrojë kurrë mbi një më të vogël.';

  @override
  String get g46Rule4 =>
      'Vlen të përfundosh te cilido nga dy shkopinjtë e tjerë.';

  @override
  String get g46Tip1 =>
      'N disqe duan gjithmonë të paktën 2^N − 1 lëvizje: 7 për tre, 63 për gjashtë.';

  @override
  String get g46Tip2 =>
      'Për të zhvendosur N disqe duhet fillimisht të largosh N−1, që është gjithë enigma në një fjali.';

  @override
  String get g46Tip3 => 'Zhbëj është falas — e heq lëvizjen edhe nga numërimi.';

  @override
  String g46SolvedPerfect(Object count) {
    return 'U zgjidh me $count — sa më pak të mundshme.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return 'U zgjidh me $moves, $wasted më shumë se duhej.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'Provo diskun $disc: $from → $to.';
  }

  @override
  String get g46TapPeg => 'Prek një shkop për ta vendosur.';

  @override
  String g46MovesLeft(Object count) {
    return 'Të paktën $count lëvizje nga këtu.';
  }

  @override
  String get g46BestPossible => 'Më e mira';

  @override
  String g46PerfectBanner(Object count) {
    return 'E përsosur — $count lëvizje';
  }

  @override
  String g46FewestFor(Object count) {
    return 'Sa më pak të mundshme për $count disqe';
  }

  @override
  String g46FewestIs(Object count) {
    return '$count është minimumi i mundshëm';
  }

  @override
  String get g46Discs => 'Disqe';

  @override
  String g46Peg(Object name) {
    return 'Shkopi $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'disqet $list';
  }

  @override
  String get g46HintTarget => 'synimi i ndihmës';

  @override
  String get g47Objective =>
      'Ec nga qoshja lart majtas te ylli poshtë djathtas.';

  @override
  String get g47Rule1 =>
      'Rrëshqit mbi labirint ose përdor shigjetat për të lëvizur një qelizë.';

  @override
  String get g47Rule2 =>
      'Muret bllokojnë — mund të kalosh vetëm nga një hapje.';

  @override
  String get g47Rule3 =>
      'Çdo labirint ka saktësisht një rrugë mes çdo dy qelizash.';

  @override
  String get g47Rule4 =>
      'Numërohen edhe hapat mbrapsht, ndaj një kthesë e gabuar kushton dy herë.';

  @override
  String get g47Tip1 =>
      'Ndihma tregon lëvizjen tjetër të rrugës më të shkurtër nga ku je, jo nga fillimi.';

  @override
  String get g47Tip2 => 'Loja me ndihmë nuk regjistrohet si rekord.';

  @override
  String get g47Tip3 =>
      'Duke ndjekur murin në njërën anë del gjithmonë nga labirinti i përsosur, por rrallë me rrugën më të shkurtër.';

  @override
  String g47SolvedPerfect(Object count) {
    return 'U zgjidh me $count hapa — sa më pak të mundshme.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return 'U zgjidh me $steps hapa — mund të ishte $optimal.';
  }

  @override
  String get g47RouteShown => 'Rruga po shfaqet.';

  @override
  String get g47KeepGoing => 'Vazhdo.';

  @override
  String g47TryMoving(Object direction) {
    return 'Provo të lëvizësh $direction.';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'Të paktën $count hapa nga këtu.';
  }

  @override
  String get g47BackToStart => 'Kthehu në fillim';

  @override
  String get g47Steps => 'Hapa';

  @override
  String get g47Shortest => 'Minimumi';

  @override
  String g47PerfectBanner(Object count) {
    return 'Rrugë e përsosur — $count hapa';
  }

  @override
  String g47SolvedBanner(Object count) {
    return 'U zgjidh me $count hapa';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'Rruga më e shkurtër ishte $count hapa';
  }

  @override
  String get g47NewMaze => 'Labirint i ri';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'Labirint $size me $size. Je në rreshtin $row, kolonën $col. $steps hapa nga synimi.';
  }

  @override
  String get g47Solve => 'Zgjidh';

  @override
  String g47Move(Object direction) {
    return 'Lëviz $direction';
  }

  @override
  String get g47Blocked => 'bllokuar';

  @override
  String get g48Objective =>
      'Shiko dy algoritme kërkimi të gjejnë rrugën më të shkurtër në të njëjtën rrjetë dhe sa ndryshe punojnë.';

  @override
  String get g48Rule1 =>
      'Tërhiq mbi rrjetë për të vizatuar mure ose prek njërin për ta hequr.';

  @override
  String get g48Rule2 => 'Qoshja jeshile është nisja dhe e kuqja është synimi.';

  @override
  String get g48Rule3 => 'Kërkimi në gjerësi përhapet njëlloj në çdo drejtim.';

  @override
  String get g48Rule4 =>
      'A* udhëhiqet nga largësia që mbetet, ndaj synon drejt qëllimit.';

  @override
  String get g48Rule5 =>
      'Të dy kthejnë gjithmonë rrugën më të shkurtër — ndryshimi është sa punë bëjnë për ta gjetur.';

  @override
  String get g48Tip1 =>
      'Ekzekuto të dy mbi një rrjetë për të parë ndryshimin: A* zakonisht sheh pak më shumë se gjysmën e qelizave.';

  @override
  String get g48Tip2 =>
      'Mbyll një korridor dhe A* e humb epërsinë — hamendja ndihmon vetëm kur vija e drejtë është afërsisht e saktë.';

  @override
  String get g48Tip3 =>
      'Rrjetat e rastit lënë gjithmonë një rrugë të hapur, ndaj kërkimi dështon vetëm nëse e mbyll vetë.';

  @override
  String get g48Searching => 'Duke kërkuar…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'Vizato mure, pastaj ekzekuto $algorithm.';
  }

  @override
  String get g48NoRouteRemove =>
      'S\'ka rrugë — hiq një mur ose krijo rastësisht.';

  @override
  String get g48NoRoute => 'S\'ka rrugë drejt synimit.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm pa $count qeliza më pak se $other.';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm pa $count qeliza më shumë se $other.';
  }

  @override
  String get g48Same => 'Të dy panë të njëjtin numër qelizash.';

  @override
  String g48Found(Object steps, Object cells) {
    return 'Rruga u gjet me $steps hapa, pasi u panë $cells qeliza.';
  }

  @override
  String get g48LookedAt => 'Të parë';

  @override
  String get g48Route => 'Rruga';

  @override
  String get g48BestAStar => 'Rekord A*';

  @override
  String g48Run(Object algorithm) {
    return 'Nis $algorithm';
  }

  @override
  String get g48Random => 'Rastësi';

  @override
  String get g48Clear => 'Pastro';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm pa $cells qeliza, rruga $steps hapa';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: $cells qeliza · $steps hapa';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'Rrjetë, $walls mure. U kërkuan $cells qeliza.';
  }

  @override
  String get g48NoRouteShown => 'S\'shfaqet rrugë.';

  @override
  String g48RouteOf(Object steps) {
    return 'Rrugë me $steps hapa.';
  }

  @override
  String get g48BfsDesc => 'Eksploron njëlloj në çdo drejtim.';

  @override
  String get g48AStarDesc => 'Synon qëllimin me largësinë Manhattan.';

  @override
  String get g49Objective =>
      'Lidh çdo ishull me ura që secili të ketë saktësisht numrin e vet dhe të gjithë ishujt të formojnë një grup.';

  @override
  String get g49Rule1 =>
      'Prek një ishull, pastaj një tjetër, për të ndërtuar urë mes tyre.';

  @override
  String get g49Rule2 =>
      'Prek sërish të njëjtin çift për urë të dyfishtë dhe edhe një herë për ta fshirë.';

  @override
  String get g49Rule3 =>
      'Urat shkojnë drejt horizontalisht ose vertikalisht — kurrë diagonalisht.';

  @override
  String get g49Rule4 => 'Urat nuk kryqëzohen dhe nuk kalojnë mbi ishull.';

  @override
  String get g49Rule5 =>
      'Ishulli është gati kur numri i urave përputhet me numrin e tij.';

  @override
  String get g49Tip1 =>
      'Ishulli me 8 duhet të ketë dy ura në të katër drejtimet, ndaj vizatoji ato të parat.';

  @override
  String get g49Tip2 =>
      'Një 1 pranë një 1-shi s\'mund të lidhet kurrë — do ta ndante çiftin nga të tjerët.';

  @override
  String get g49Tip3 =>
      'Nuk mjafton të plotësosh çdo numër: të gjithë ishujt duhet të lidhen në një grup.';

  @override
  String get g49Building => 'Po ndërtohet enigma…';

  @override
  String get g49Connected => 'Çdo ishull u lidh.';

  @override
  String g49NeedsMore(Object count) {
    return 'Prek një ishull tjetër — këtij i duhen edhe $count.';
  }

  @override
  String get g49IslandDone =>
      'Ky ishull është gati. Prek një tjetër për ta lidhur gjetkë.';

  @override
  String get g49NotConnected =>
      'Numrat u plotësuan, por ishujt nuk janë të gjithë të lidhur.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ishujve u duhen ende ura.',
      one: '$count ishulli i duhen ende ura.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'Fshi urat';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'Ishulli në rreshtin $row, kolonën $col, duhen $needed, ka $built';
  }

  @override
  String get g49Done => 'gati';

  @override
  String get g50Objective =>
      'Mbush çdo qelizë bosh me 0 ose 1 pa shkelur rregulla.';

  @override
  String get g50Rule1 =>
      'Prek një qelizë për ta ndërruar: bosh, 0, 1, sërish bosh.';

  @override
  String get g50Rule2 =>
      'Tre shifra të njëjta s\'mund të jenë ngjitur, as horizontalisht as vertikalisht.';

  @override
  String get g50Rule3 => 'Çdo rresht dhe kolonë ka po aq 0 sa 1.';

  @override
  String get g50Rule4 => 'Dy rreshta s\'mund të jenë identikë, as dy kolona.';

  @override
  String get g50Rule5 =>
      'Shifrat e dhëna janë të hijezuara dhe nuk ndryshojnë.';

  @override
  String get g50Tip1 =>
      'Çifti 0 0 detyron 1 në të dy anët — kjo është lëvizja që kërkohet e para.';

  @override
  String get g50Tip2 =>
      'Boshllëku mes dy shifrave të njëjta, 1 _ 1, merr shifrën tjetër.';

  @override
  String get g50Tip3 =>
      'Kur rreshti ka të gjitha 1-shat, çdo qelizë tjetër është 0.';

  @override
  String get g50AllRules => 'Çdo rregull u plotësua.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count qeliza shkelin një rregull.',
      one: '$count qelizë shkel një rregull.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'Rrjeta është plot, por diçka s\'shkon.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mbeten $count qeliza për t\'u mbushur.',
      one: 'Mbetet $count qelizë për t\'u mbushur.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'Fshih gabimet';

  @override
  String get commonShowMistakes => 'Shfaq gabimet';

  @override
  String get commonClearEntries => 'Fshi ato që shkrova';

  @override
  String get commonRevealCell => 'Zbulo një qelizë';

  @override
  String get commonBreaksRule => 'shkel një rregull';

  @override
  String get g51Objective =>
      'Gjej cila shtëpi ka secilën vlerë të çdo kategorie — pastaj përgjigju pyetjes.';

  @override
  String get g51Rule1 =>
      'Shtëpitë janë në rresht, të numëruara nga 1 nga e majta.';

  @override
  String get g51Rule2 =>
      'Klasikja është enigma e famshme me pesë shtëpi. Lehtë, Mesme dhe Vështirë japin çdo herë enigmë të re me 3, 4 ose 5 shtëpi.';

  @override
  String get g51Rule3 =>
      'Çdo vlerë shfaqet në saktësisht një shtëpi, ndaj asnjë vlerë s\'përsëritet në rresht.';

  @override
  String get g51Rule4 =>
      'Prek një qelizë për të ndërruar vlerat e asaj kategorie.';

  @override
  String get g51Rule5 =>
      'Të dhënat mjaftojnë për të caktuar vetëm një renditje.';

  @override
  String get g51Tip1 =>
      '“Norvegjezi jeton në shtëpinë e parë” dhe “shtëpia në mes pi qumësht” caktojnë secila një qelizë — fillo aty.';

  @override
  String get g51Tip2 =>
      '“Pranë” do të thotë nga secila anë; “menjëherë në të majtë” jo.';

  @override
  String get g51Tip3 =>
      'Lista e të dhënave është gjithmonë një prekje larg dhe thekson ato që rrjeta jote i kundërshton.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count të dhëna kundërshtohen.',
      one: '$count e dhënë kundërshtohet.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice =>
      'Një vlerë përdoret dy herë në të njëjtin rresht.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mbeten $count qeliza për t\'u gjetur.',
      one: 'Mbetet $count qelizë për t\'u gjetur.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'Enigma';

  @override
  String get g51ClassicOption => 'Klasike (5 shtëpi)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level ($houses shtëpi, e re çdo herë)';
  }

  @override
  String get g51ClearGrid => 'Zbraz rrjetën';

  @override
  String get g51StopChecking => 'Ndalo kontrollin';

  @override
  String get g51CheckWork => 'Kontrollo punën time';

  @override
  String get g51StartOver => 'Nga fillimi';

  @override
  String get g51NewRiddle => 'Enigmë e re';

  @override
  String get g51ClassicLine => 'Enigma klasike · 5 shtëpi';

  @override
  String g51SizeLine(Object level, Object houses) {
    return 'Enigma $level · $houses shtëpi';
  }

  @override
  String get g51Grid => 'Rrjeta';

  @override
  String get g51Clues => 'Të dhëna';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'E dhëna $number. $clue';
  }

  @override
  String get g51Contradicts => 'Rrjeta jote e kundërshton këtë.';

  @override
  String g51House(Object number) {
    return 'Shtëpia $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, shtëpia $house';
  }

  @override
  String get g51UsedTwice => 'përdorur dy herë';

  @override
  String get g51Wrong => 'gabim';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return '$who jeton në shtëpinë $house.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$a është $b.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return '$a jeton drejtpërdrejt në të majtë të $b.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return '$a jeton pranë $b.';
  }

  @override
  String g51Question(Object who) {
    return 'Kush është $who?';
  }

  @override
  String get g51ClassicQuestion => 'Kush e ka peshkun?';

  @override
  String get g51Classic1 => 'Britaniku jeton në shtëpinë e kuqe.';

  @override
  String get g51Classic2 => 'Suedezi mban qen.';

  @override
  String get g51Classic3 => 'Danezi pi çaj.';

  @override
  String get g51Classic4 =>
      'Shtëpia jeshile është menjëherë në të majtë të së bardhës.';

  @override
  String get g51Classic5 => 'Pronari i shtëpisë jeshile pi kafe.';

  @override
  String get g51Classic6 => 'Ai që pi Marlboro mban zogj.';

  @override
  String get g51Classic7 => 'Pronari i shtëpisë së verdhë pi Dunhill.';

  @override
  String get g51Classic8 => 'Burri në shtëpinë e mesit pi qumësht.';

  @override
  String get g51Classic9 => 'Norvegjezi jeton në shtëpinë e parë.';

  @override
  String get g51Classic10 => 'Ai që pi Blend jeton pranë pronarit të maces.';

  @override
  String get g51Classic11 => 'Ai që mban kuaj jeton pranë atij që pi Dunhill.';

  @override
  String get g51Classic12 => 'Ai që pi BlueMaster pi birrë.';

  @override
  String get g51Classic13 => 'Gjermani pi Prince.';

  @override
  String get g51Classic14 => 'Norvegjezi jeton pranë shtëpisë blu.';

  @override
  String get g51Classic15 => 'Ai që pi Blend ka një fqinj që pi ujë.';

  @override
  String get g51CatNationality => 'Kombësia';

  @override
  String get g51CatColour => 'Ngjyra';

  @override
  String get g51CatPet => 'Kafsha';

  @override
  String get g51CatDrink => 'Pija';

  @override
  String get g51CatHobby => 'Hobi';

  @override
  String get g51CatSmoke => 'Cigaret';

  @override
  String get g51VBrit => 'Britanik';

  @override
  String get g51VSwede => 'Suedez';

  @override
  String get g51VDane => 'Danez';

  @override
  String get g51VNorwegian => 'Norvegjez';

  @override
  String get g51VGerman => 'Gjerman';

  @override
  String get g51VItalian => 'Italian';

  @override
  String get g51VRed => 'E kuqe';

  @override
  String get g51VGreen => 'Jeshile';

  @override
  String get g51VWhite => 'E bardhë';

  @override
  String get g51VYellow => 'E verdhë';

  @override
  String get g51VBlue => 'Blu';

  @override
  String get g51VOrange => 'Portokalli';

  @override
  String get g51VDog => 'Qen';

  @override
  String get g51VCat => 'Mace';

  @override
  String get g51VBird => 'Zog';

  @override
  String get g51VHorse => 'Kalë';

  @override
  String get g51VFish => 'Peshk';

  @override
  String get g51VRabbit => 'Lepur';

  @override
  String get g51VTea => 'Çaj';

  @override
  String get g51VCoffee => 'Kafe';

  @override
  String get g51VMilk => 'Qumësht';

  @override
  String get g51VJuice => 'Lëng';

  @override
  String get g51VWater => 'Ujë';

  @override
  String get g51VCocoa => 'Kakao';

  @override
  String get g51VBeer => 'Birrë';

  @override
  String get g51VChess => 'Shah';

  @override
  String get g51VPainting => 'Pikturë';

  @override
  String get g51VGardening => 'Kopshtari';

  @override
  String get g51VCycling => 'Çiklizëm';

  @override
  String get g51VMusic => 'Muzikë';

  @override
  String get g51VReading => 'Lexim';

  @override
  String get g51PBrit => 'britaniku';

  @override
  String get g51PSwede => 'suedezi';

  @override
  String get g51PDane => 'danezi';

  @override
  String get g51PNorwegian => 'norvegjezi';

  @override
  String get g51PGerman => 'gjermani';

  @override
  String get g51PItalian => 'italiani';

  @override
  String get g51PRed => 'personi në shtëpinë e kuqe';

  @override
  String get g51PGreen => 'personi në shtëpinë jeshile';

  @override
  String get g51PWhite => 'personi në shtëpinë e bardhë';

  @override
  String get g51PYellow => 'personi në shtëpinë e verdhë';

  @override
  String get g51PBlue => 'personi në shtëpinë blu';

  @override
  String get g51POrange => 'personi në shtëpinë portokalli';

  @override
  String get g51PDog => 'pronari i qenit';

  @override
  String get g51PCat => 'pronari i maces';

  @override
  String get g51PBird => 'pronari i zogut';

  @override
  String get g51PHorse => 'pronari i kalit';

  @override
  String get g51PFish => 'pronari i peshkut';

  @override
  String get g51PRabbit => 'pronari i lepurit';

  @override
  String get g51PTea => 'pirësi i çajit';

  @override
  String get g51PCoffee => 'pirësi i kafesë';

  @override
  String get g51PMilk => 'pirësi i qumështit';

  @override
  String get g51PJuice => 'pirësi i lëngut';

  @override
  String get g51PWater => 'pirësi i ujit';

  @override
  String get g51PCocoa => 'pirësi i kakaos';

  @override
  String get g51PChess => 'shahisti';

  @override
  String get g51PPainting => 'piktori';

  @override
  String get g51PGardening => 'kopshtari';

  @override
  String get g51PCycling => 'çiklisti';

  @override
  String get g51PMusic => 'muzikanti';

  @override
  String get g51PReading => 'lexuesi';

  @override
  String get commonClearCell => 'Zbraz qelizën';

  @override
  String get commonPickCellFirst => 'zgjidh fillimisht një qelizë';

  @override
  String get commonRepeated => 'dyfish';

  @override
  String commonNumberButton(Object number) {
    return 'Numri $number';
  }

  @override
  String commonNumberCell(Object number) {
    return 'numri $number';
  }

  @override
  String get g52Objective =>
      'Vendos dy yje në çdo rresht, çdo kolonë dhe çdo zonë të kufizuar.';

  @override
  String get g52Rule1 =>
      'Prek një qelizë një herë për yll, sërish për ta përjashtuar, sërish për ta fshirë.';

  @override
  String get g52Rule2 => 'Dy yje s\'mund të preken — as diagonalisht.';

  @override
  String get g52Rule3 =>
      'Çdo rresht, kolonë dhe zonë merr saktësisht dy yje, jo më shumë.';

  @override
  String get g52Rule4 =>
      'Pikat janë vetëm shënimet e tua; nuk ndikojnë te rregullat.';

  @override
  String get g52Tip1 =>
      'Zona e ngjeshur në dy rreshta duhet t\'i përdorë të dy, ndaj qelizat e tjera të tyre përjashtohen.';

  @override
  String get g52Tip2 =>
      'Kur rreshti ka dy yje, përjashto pjesën tjetër — zakonisht zgjidh një zonë fqinje.';

  @override
  String get g52Tip3 =>
      'Ylli përjashton tetë qelizat përreth, deduksioni më i fortë në fushë.';

  @override
  String get g52AllStars => 'Çdo rresht, kolonë dhe zonë ka dy yje.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yje shkelin një rregull.',
      one: '$count yll shkel një rregull.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong => 'Yjet janë vendosur, por diçka s\'shkon.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mbeten $count yje për t\'u vendosur.',
      one: 'Mbetet $count yll për t\'u vendosur.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'Fshi shenjat e mia';

  @override
  String get g52Stars => 'Yje';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, $count yje',
      one: '$size×$size, $count yll',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'Zbulo një yll';

  @override
  String g52Region(Object region) {
    return 'zona $region';
  }

  @override
  String get g52Star => 'yll';

  @override
  String get g52RuledOut => 'përjashtuar';

  @override
  String get g53Objective =>
      'Mbush çdo termometër që numri pranë çdo rreshti dhe kolone të përputhet me qelizat me merkur.';

  @override
  String get g53Rule1 =>
      'Merkuri ngjitet nga fundi i rrumbullakët dhe nuk lë boshllëk.';

  @override
  String get g53Rule2 =>
      'Prek një qelizë për ta mbushur deri aty; preke sërish për ta zbrazur poshtë saj.';

  @override
  String get g53Rule3 =>
      'Termometri mund të mbetet bosh, plot deri në majë ose diku në mes.';

  @override
  String get g53Rule4 => 'Çdo qelizë i përket saktësisht një termometri.';

  @override
  String get g53Tip1 =>
      'Rreshti me numër të barabartë me gjerësinë duhet të jetë plot, që cakton fundin e çdo termometri që e pret.';

  @override
  String get g53Tip2 =>
      'Numri zero zbraz çdo fund në atë vijë — dhe fundi që s\'mbushet do të thotë se as sipër tij s\'mbushet.';

  @override
  String get g53Tip3 =>
      'Puno nga fundi: merkuri duhet të arrijë një qelizë para se të mbushet ajo më tej.';

  @override
  String get g53AllMatch => 'Çdo rresht dhe kolonë përputhet.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vija kanë tepër merkur.',
      one: '$count vijë ka tepër merkur.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vija ende s\'përputhen.',
      one: '$count vijë ende s\'përputhet.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'Zbraz çdo termometër';

  @override
  String get g53LinesLeft => 'Vija të mbetura';

  @override
  String get g53FillOne => 'Mbush një termometër';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'Kolona $column kërkon $needed, ka $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'Rreshti $row kërkon $needed, ka $has';
  }

  @override
  String g53Thermometer(Object number) {
    return 'termometri $number';
  }

  @override
  String get g53Bulb => 'fundi';

  @override
  String get g53Tip => 'maja';

  @override
  String get g53Middle => 'mesi';

  @override
  String get g53Filled => 'mbushur';

  @override
  String get g54Rule2 =>
      'Tre shifra të njëjta s\'mund të jenë bashkë, as horizontalisht as vertikalisht.';

  @override
  String get g54Rule5 =>
      'Shifrat e hijezuara janë të dhëna dhe nuk ndryshojnë.';

  @override
  String get g54Tip1 => 'Çifti 1 1 detyron 0 në të dy anët — kërkoji të parat.';

  @override
  String get g54Tip2 =>
      'Boshllëku mes dy shifrave të njëjta, 0 _ 0, merr shifrën tjetër.';

  @override
  String get g54Tip3 =>
      'Të gjithë marrin të njëjtën enigmë ditore, ndaj ajo e zgjidhur mbetet e zgjidhur deri nesër.';

  @override
  String get g54DailyDone => 'Enigma e sotme u zgjidh. Nesër vjen e reja.';

  @override
  String get g54Today => 'Sot';

  @override
  String get g54Daily => 'Ditore';

  @override
  String get g54Practice => 'Stërvitje';

  @override
  String g54DailyNumber(Object day) {
    return 'Ditore #$day';
  }

  @override
  String get g55Objective =>
      'Mbush rrjetën me lartësi ndërtesash që çdo numër anësor të përputhet me ndërtesat e dukshme nga ajo anë.';

  @override
  String get g55Rule1 =>
      'Çdo rresht dhe kolonë përdor një herë çdo lartësi nga 1 te madhësia e rrjetës.';

  @override
  String get g55Rule2 =>
      'Ndërtesa duket nëse para saj s\'ka diçka më të lartë.';

  @override
  String get g55Rule3 =>
      'Prek një qelizë, pastaj lartësinë. Prek sërish të njëjtën për ta fshirë.';

  @override
  String get g55Rule4 =>
      'Numrat jashtë rrjetës numërojnë ndërtesat e dukshme duke parë brenda.';

  @override
  String get g55Tip1 =>
      'Numri 1 do të thotë se ndërtesa më e lartë është pikërisht në atë anë.';

  @override
  String get g55Tip2 =>
      'Numri i barabartë me madhësinë e rrjetës do të thotë se vija rritet rregullisht: 1, 2, 3, e kështu me radhë.';

  @override
  String get g55Tip3 =>
      'Numri 2 në 4×4 e përjashton ndërtesën më të lartë nga dy qelizat më afër asaj ane.';

  @override
  String get g55AllClues => 'Çdo numër përputhet.';

  @override
  String get g55HeightRepeated =>
      'Një lartësi përsëritet në rresht ose kolonë.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vija s\'përputhen me numrat e tyre.',
      one: '$count vijë s\'përputhet me numrin e saj.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'Zgjidh lartësinë për këtë qelizë.';

  @override
  String g55HeightButton(Object height) {
    return 'Lartësia $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'lartësia $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'Numri lart $number: $clue të dukshme, tani $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'Numri poshtë $number: $clue të dukshme, tani $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'Numri majtas $number: $clue të dukshme, tani $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'Numri djathtas $number: $clue të dukshme, tani $visible';
  }

  @override
  String get g55NoMatch => 's\'përputhet';

  @override
  String get g56Objective =>
      'Mbush rrjetën që çdo rresht dhe kolonë të përdorë çdo vlerë një herë dhe çdo shenjë pabarazie të vlejë.';

  @override
  String get g56Rule1 =>
      'Rreshti ose kolona e rrjetës N×N përdor çdo vlerë nga 1 te N një herë.';

  @override
  String get g56Rule2 => 'Shenjat mes qelizave tregojnë nga vlera më e vogël.';

  @override
  String get g56Rule3 =>
      'Prek një qelizë, pastaj vlerën. Prek sërish të njëjtën për ta fshirë.';

  @override
  String get g56Rule4 =>
      'Vetëm disa qeliza janë të dhëna — shenjat mbajnë shumicën e enigmës.';

  @override
  String get g56Tip1 =>
      'Zinxhiri i shenjave në të njëjtin drejtim cakton gjithë vargun: në 5×5, a < b < c < d < e mund të jetë vetëm 1 2 3 4 5.';

  @override
  String get g56Tip2 =>
      'Qeliza në anën e madhe s\'mund të jetë kurrë 1 dhe ajo në anën e vogël kurrë N.';

  @override
  String get g56Tip3 =>
      'Çdo shenjë nevojitet — nëse mund ta shpërfillësh një, diku ke gabuar.';

  @override
  String get g56AllSigns => 'Çdo shenjë vlen.';

  @override
  String get g56ValueRepeated => 'Një vlerë përsëritet në rresht ose kolonë.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shenja kundërshtohen.',
      one: '$count shenjë kundërshtohet.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'Zgjidh vlerën për këtë qelizë.';

  @override
  String g56ValueButton(Object value) {
    return 'Vlera $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'vlera $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'Shenja mes rreshtit $row1 kolonës $col1 dhe rreshtit $row2 kolonës $col2: e para është më e vogël';
  }

  @override
  String get g56Contradicted => 'kundërshtohet';

  @override
  String get g57Objective =>
      'Mbush rrjetën me numrat nga 1 e lart që çdo numër të prekë tjetrin.';

  @override
  String get g57Rule1 =>
      'Prekja përfshin diagonalet, ndaj një numër ka deri tetë fqinjë.';

  @override
  String get g57Rule2 =>
      'Çdo qelizë përdoret saktësisht një herë dhe çdo numër shfaqet një herë.';

  @override
  String get g57Rule3 =>
      'Prek një qelizë, pastaj një numër. Prek sërish të njëjtin për ta fshirë.';

  @override
  String get g57Rule4 => 'Numri i parë dhe i fundit jepen gjithmonë.';

  @override
  String get g57Tip1 =>
      'Puno nga një numër i dhënë — fqinjët e tij janë vendet e vetme për numrin tjetër.';

  @override
  String get g57Tip2 =>
      'Kur dy numra të dhënë janë pak larg, numëro qelizat mes tyre: hendeku duhet mbushur saktësisht.';

  @override
  String get g57Tip3 =>
      'Qeliza në qoshe ka vetëm tre fqinjë, ndaj zinxhiri zakonisht kalon drejt përmes saj.';

  @override
  String get g57ChainDone => 'Zinxhiri shkon deri në fund.';

  @override
  String get g57NumberTwice => 'Një numër përdoret më shumë se një herë.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count numra nuk prekin tjetrin.',
      one: '$count numër nuk prek tjetrin.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'Zgjidh numrin për këtë qelizë.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mbeten $count qeliza — tjetri është $next.',
      one: 'Mbetet $count qelizë — tjetri është $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'vendosur tashmë';

  @override
  String get g57NextNeeded => 'i nevojshëm tani';

  @override
  String get g57NotTouchingNext => 'nuk prek pasardhësin';

  @override
  String get g58Objective =>
      'Mbush rrjetën me numrat nga 1 e lart që çdo numër të jetë pranë atij pas tij.';

  @override
  String get g58Rule1 =>
      'Pranë do të thotë vetëm horizontalisht ose vertikalisht — diagonalet s\'vlejnë.';

  @override
  String get g58Tip1 =>
      'Me vetëm katër drejtime, qeliza në qoshe ka dy fqinjë — zinxhiri duhet të kthehet aty.';

  @override
  String get g58Tip2 =>
      'Dy numra të dhënë që ndryshojnë me dy kanë saktësisht një qelizë mes, që duhet t\'i prekë të dy.';

  @override
  String get g58Tip3 =>
      'Ky është Hidato pa diagonale, ndaj çdo hap është shumë më i detyruar.';

  @override
  String get g59Objective =>
      'Mbush rrjetën që çdo rresht dhe kolonë të ketë çdo shifër një herë dhe çdo kafaz të arrijë synimin.';

  @override
  String get g59Rule1 => 'Prek një qelizë, pastaj një shifër për ta vendosur.';

  @override
  String get g59Rule2 =>
      'Kafazi është grupi me kontur të trashë; etiketa lexohet me veprimin para, si +12 ose ×24.';

  @override
  String get g59Rule3 => 'Zbritja dhe pjesëtimi funksionojnë në cilëndo radhë.';

  @override
  String get g59Rule4 => 'Kafazi me vetëm numër mban pikërisht atë shifër.';

  @override
  String get g59Tip1 =>
      'Kafazi me dy qeliza dhe prodhim të madh zakonisht ka vetëm një çift që përshtatet.';

  @override
  String get g59Tip2 =>
      'Fillo ku kryqëzohen një kafaz dhe një rresht pothuajse plot — kafazi ngushton shifrën dhe rreshti përjashton të tjerat.';

  @override
  String get g59Tip3 =>
      'Calcudoku është e njëjta enigmë si Kafazet e numrave, me veprimin të shkruar para.';

  @override
  String get g60Objective =>
      'Mbush çdo zonë me numrat nga 1 te madhësia e saj, që dy qeliza që preken të mos kenë të njëjtin numër.';

  @override
  String get g60Rule1 =>
      'Zona me tri qeliza mban 1, 2 dhe 3 — secilin saktësisht një herë.';

  @override
  String get g60Rule2 =>
      'Prekja përfshin diagonalet, ndaj një numër ka deri tetë fqinjë ku s\'mund të përsëritet.';

  @override
  String get g60Rule4 =>
      'Numrat e dhënë shkruhen të theksuar dhe nuk ndryshojnë.';

  @override
  String get g60Tip1 =>
      'Fillo me zonat më të vogla. Zona me dy qeliza ka vetëm dy renditje.';

  @override
  String get g60Tip2 =>
      '1 përjashton 1 te të tetë qelizat përreth, çka shpesh zgjidh menjëherë një zonë fqinje.';

  @override
  String get g60Tip3 =>
      'Kur një zonë e madhe mbështjell një të vogël, e vogla zakonisht zgjidhet e para.';

  @override
  String get g60AllRegions => 'Çdo zonë është mbushur saktë.';

  @override
  String get g60RepeatedInRegion => 'Një numër përsëritet brenda zonës.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çifte qelizash që preken ndajnë një numër.',
      one: '$count çift qelizash që preken ndajnë një numër.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'Ajo zonë mban 1 deri $highest — zgjidh një.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mbeten $count qeliza.',
      one: 'Mbetet $count qelizë.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'tepër i madh për këtë zonë';

  @override
  String g60Region(Object region, Object size) {
    return 'zona $region me $size qeliza';
  }

  @override
  String get g61Objective =>
      'Ndaje rrjetën në zona, një rreth çdo pike, që çdo zonë të duket njësoj pas gjysmë rrotullimi rreth pikës.';

  @override
  String get g61Rule1 =>
      'Çdo qelizë i përket saktësisht një zone dhe çdo zonë ka saktësisht një pikë.';

  @override
  String get g61Rule2 =>
      'Zona duhet të mos ndryshojë pas rrotullimit 180° rreth pikës së vet.';

  @override
  String get g61Rule3 =>
      'Zona duhet të jetë e lidhur — qelizat që preken vetëm në qoshe nuk janë të lidhura.';

  @override
  String get g61Rule4 =>
      'Prek një qelizë për t\'ia dhënë galaktikës më të afërt që mund ta marrë. Prek sërish për të tjerat; mbaje të shtypur për ta pastruar.';

  @override
  String get g61Tip1 =>
      'Çdo prekje merr qelizën dhe pasqyrimin e saj njëherësh, ndaj vendos gjithmonë një çift simetrik.';

  @override
  String get g61Tip2 =>
      'Fillo nga qoshet dhe anët. Qeliza pranë skajit mund t\'i përkasë vetëm pikës pranë të njëjtit skaj, ndaj shpesh ka vetëm një zgjedhje.';

  @override
  String get g61Tip3 =>
      'Pika në mes të qelizës mund ta zotërojë vetëm atë; pika mbi brinjë ose qoshe zotëron gjithmonë të paktën dy ose katër.';

  @override
  String get g61AllWhole => 'Çdo galaktikë është e plotë dhe simetrike.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count galaktika nuk janë të lidhura.',
      one: '$count galaktikë nuk është e lidhur.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count qeliza s\'kanë pasqyrim në galaktikën e tyre.',
      one: '$count qelizë s\'ka pasqyrim në galaktikën e saj.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => 'Çdo qelizë është marrë — kontrollo format.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Mbeten $count qeliza për t\'u marrë. Po mbushet galaktika $galaxy.',
      one: 'Mbetet $count qelizë për t\'u marrë. Po mbushet galaktika $galaxy.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'Fshi ndarjet e mia';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count galaktika',
      one: '$size×$size · $count galaktikë',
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
  String get g61Unclaimed => 'e lirë';

  @override
  String get g61Dot => 'pikë';

  @override
  String g61OutOfReach(Object number) {
    return 'jashtë mundësive të galaktikës $number';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mundësi',
      one: '$count mundësi',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'Ngjyros çdo qelizë të çelët ose të errët që çdo ngjyrë të formojë një zonë të lidhur dhe asnjë katror 2×2 të mos jetë me një ngjyrë.';

  @override
  String get g62Rule1 =>
      'E lidhur do të thotë brinjë me brinjë — prekja në qoshe s\'vlen.';

  @override
  String get g62Rule2 => 'Çdo qelizë merr njërën ngjyrë; asnjë s\'mbetet bosh.';

  @override
  String get g62Rule3 =>
      'Prek një qelizë për ta ndërruar: bosh, e çelët, e errët, bosh.';

  @override
  String get g62Rule4 => 'Qelizat e dhëna janë shënuar dhe nuk ndryshojnë.';

  @override
  String get g62Tip1 =>
      'Kërko qelizën ku njëra ngjyrë do të bënte bllok 2×2. Atëherë ngjyra tjetër është e detyruar.';

  @override
  String get g62Tip2 =>
      'Një ngjyrë s\'mund të mbyllet. Nëse një qelizë do ta ndante zonën, duhet të jetë ngjyra tjetër.';

  @override
  String get g62Tip3 =>
      'Qoshet janë nisje e mirë: qoshja dhe dy fqinjët shpesh zgjidhin njëri-tjetrin.';

  @override
  String get g62AllWhole => 'Të dy zonat janë të plota, pa bllok 2×2.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count katrorë 2×2 janë me një ngjyrë.',
      one: '$count katror 2×2 është me një ngjyrë.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit => 'Zona e çelët është në më shumë se një copë.';

  @override
  String get g62DarkSplit => 'Zona e errët është në më shumë se një copë.';

  @override
  String get g62BothSplit => 'Të dy zonat janë në më shumë se një copë.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mbeten $count qeliza për t\'u ngjyrosur.',
      one: 'Mbetet $count qelizë për t\'u ngjyrosur.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'Fshi ngjyrat e mia';

  @override
  String get g62Light => 'e çelët';

  @override
  String get g62Dark => 'e errët';

  @override
  String get g62InBlock => 'në katror 2 me 2 me një ngjyrë';

  @override
  String get g63Objective =>
      'Një grup i plotë domino është shtrirë me faqe lart, por vijat mes tyre mungojnë. Çifto qelizat fqinje për të gjetur çdo domino.';

  @override
  String get g63Rule1 => 'Çdo domino mbulon dy qeliza me brinjë të përbashkët.';

  @override
  String get g63Rule2 =>
      'Çdo domino e grupit shfaqet saktësisht një herë, ndaj dy çifte s\'mund të lexohen njësoj.';

  @override
  String get g63Rule3 => 'Çdo qelizë i përket saktësisht një domine.';

  @override
  String get g63Rule4 =>
      'Prek një qelizë dhe pastaj fqinjen për t\'i çiftuar; prek dy herë qelizën e çiftuar për ta ndarë.';

  @override
  String get g63Tip1 =>
      'Fillo me çiftin e numrave që shfaqet vetëm një herë në rrjetë — ajo domino ka vetëm një vend.';

  @override
  String get g63Tip2 =>
      'Lista poshtë tregon cilat domino të mbeten. Ia vlen të shohësh numrin që shfaqet në pak vende.';

  @override
  String get g63Tip3 =>
      'Qeliza në qoshe ka vetëm dy fqinje, ndaj shpesh zgjidhet herët.';

  @override
  String get g63AllFound => 'Çdo domino është gjetur.';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'Ke përdorur $dominoes më shumë se një herë.';
  }

  @override
  String get g63TapNeighbour => 'Tani prek një qelizë fqinje.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mbeten $count domino për t\'u gjetur.',
      one: 'Mbetet $count domino për t\'u gjetur.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'Fshi çiftet e mia';

  @override
  String g63Set(Object range) {
    return 'Grupi $range';
  }

  @override
  String get g63RevealDomino => 'Zbulo një domino';

  @override
  String g63Domino(Object low, Object high) {
    return 'Domino $low $high';
  }

  @override
  String get g63ToFind => 'për t\'u gjetur';

  @override
  String get g63Found => 'gjetur';

  @override
  String get g63Paired => 'e çiftuar';

  @override
  String get g63Unpaired => 'e paçiftuar';

  @override
  String get g63Duplicate => 'domino e dyfishtë';

  @override
  String get g64Objective =>
      'Vizato një lak të mbyllur përmes rrathëve. Laku kalon mes qelizave fqinje, s\'kryqëzon veten dhe s\'ka nevojë të vizitojë çdo qelizë.';

  @override
  String get g64Rule1 =>
      'Rrethi i bardhë: laku kalon drejt përmes tij dhe duhet të kthehet në të paktën njërën nga qelizat anësore.';

  @override
  String get g64Rule2 =>
      'Rrethi i zi: laku kthehet te rrethi dhe duhet të shkojë drejt përmes të dy qelizave anësore.';

  @override
  String get g64Rule3 =>
      'Prek mes dy qelizave fqinje për të vizatuar ose fshirë atë segment.';

  @override
  String get g64Rule4 => 'Çdo rreth duhet të jetë mbi lak.';

  @override
  String get g64Tip1 =>
      'Rrethi i zi në anë të rrjetës ka vetëm një mënyrë kthimi, ndaj fillo aty.';

  @override
  String get g64Tip2 =>
      'Dy rrathë të bardhë krah për krah duhet të shkojnë drejt, ndaj laku kalon drejt nëpër të dy dhe kthehet menjëherë pas tyre.';

  @override
  String get g64Tip3 =>
      'Rrethi i zi ka nevojë për dy qeliza drejt në çdo anë, ndaj s\'mund të jetë pranë skajit në drejtimin ku shkon.';

  @override
  String get g64AllDone => 'Një lak dhe çdo rreth u respektua.';

  @override
  String get g64TapBetween =>
      'Prek mes dy qelizave për të vizatuar një segment.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count qeliza kanë më shumë se dy segmente.',
      one: '$count qelizë ka më shumë se dy segmente.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skaje të lira — laku duhet mbyllur.',
      one: '$count skaj i lirë — laku duhet mbyllur.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rrathë s\'janë plotësuar.',
      one: '$count rreth s\'është plotësuar.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'U vizatuan $count segmente.',
      one: 'U vizatua $count segment.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'Fshi lakun tim';

  @override
  String get g64Circles => 'Rrathë';

  @override
  String get g64RevealSegment => 'Zbulo një segment';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'Segmenti mes rreshtit $row1 kolonës $col1 dhe rreshtit $row2 kolonës $col2';
  }

  @override
  String get g64Drawn => 'vizatuar';

  @override
  String get g65Objective =>
      'Hijezo disa qeliza që çdo qoshe me numër të ketë saktësisht aq qeliza të hijezuara përreth dhe të pahijezuarat të mbeten të lidhura.';

  @override
  String get g65Rule1 =>
      'Numri ndodhet në qoshe, jo në qelizë, dhe numëron qelizat përreth saj — katër brenda rrjetës, dy në anë, një në qoshe të rrjetës.';

  @override
  String get g65Rule2 =>
      'Qelizat e pahijezuara formojnë përroin, që duhet të jetë një copë: brinjë me brinjë, kurrë vetëm në qoshe.';

  @override
  String get g65Rule3 =>
      'Prek një qelizë për ta ndërruar: bosh, e hijezuar, e pastër, bosh.';

  @override
  String get g65Rule4 =>
      'Shënimi i qelizës si e pastër është shënim për ty, dhe përroi gjykohet sipas tyre.';

  @override
  String get g65Tip1 =>
      '0 zgjidh njëherësh çdo qelizë përreth, dhe 4 po ashtu.';

  @override
  String get g65Tip2 =>
      'Qoshja e rrjetës prek një qelizë, ndaj numri i saj është përgjigjja për atë qelizë.';

  @override
  String get g65Tip3 =>
      'Kujdes diagonalen e hijezuar: dy qeliza që takohen vetëm në qoshe nuk e lidhin përroin, ndaj diagonalja e ndan.';

  @override
  String get g65AllDone => 'Çdo qoshe përputhet dhe përroi është i plotë.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count qoshe s\'mund të plotësohen më.',
      one: '$count qoshe s\'mund të plotësohet më.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'Përroi është në më shumë se një copë.';

  @override
  String get g65AllDecided => 'Çdo qelizë është vendosur — kontrollo qoshet.';

  @override
  String get g65ClearShading => 'Fshi hijezimin tim';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'Qoshja $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => 's\'mund të plotësohet';

  @override
  String get g65Clear => 'e pastër';

  @override
  String get g65BesideBroken => 'pranë një qosheje që s\'mund të plotësohet';

  @override
  String get commonTurn => 'Rrotullo';

  @override
  String get commonFlip => 'Pasqyro';

  @override
  String get commonPickPieceFirst => 'Zgjidh fillimisht një copë.';

  @override
  String get commonPieceNoFit => 'Ajo copë nuk nxë aty.';

  @override
  String commonPiece(Object name) {
    return 'Copa $name';
  }

  @override
  String get commonInTray => 'në tabaka';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'në fushë, rreshti $row, kolona $col';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'rrotullimi $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return 'U vendosën $placed nga $total copë.';
  }

  @override
  String get g66Objective =>
      'Hijezo një drejtkëndësh rreth çdo numri, aq të madh sa thotë numri, duke e lënë ujin e pahijezuar një copë.';

  @override
  String get g66Rule1 =>
      'Çdo bllok i hijezuar është drejtkëndësh me saktësisht një numër dhe sipërfaqja e tij është sa ai numër.';

  @override
  String get g66Rule2 =>
      'Dy drejtkëndëshë të hijezuar nuk preken kurrë, as në qoshe.';

  @override
  String get g66Rule3 =>
      'Qelizat e pahijezuara duhet të lidhen të gjitha, brinjë me brinjë.';

  @override
  String get g66Rule4 =>
      'Asnjë bllok 2×2 s\'mund të jetë tërësisht i pahijezuar.';

  @override
  String get g66Rule5 =>
      'Prek një qelizë për ta ndërruar: bosh, ujë, e hijezuar, bosh.';

  @override
  String get g66Tip1 =>
      '1 është drejtkëndëshi i vet, ndaj çdo qelizë përreth është ujë.';

  @override
  String get g66Tip2 =>
      'Rregulli pa 2×2 bën punën: çdo 2×2 ujë do të thotë se një drejtkëndësh duhet të hyjë atje.';

  @override
  String get g66Tip3 =>
      'Numri pranë anës ka më pak forma — 6 një qelizë nga ana mund të jetë vetëm 2×3.';

  @override
  String get g66AllDone => 'Çdo drejtkëndësh nxë dhe uji është i plotë.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blloqe 2×2 janë të gjitha ujë.',
      one: '$count bllok 2×2 është i gjithi ujë.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'Një bllok i hijezuar s\'është drejtkëndësh.';

  @override
  String get g66WrongNumber =>
      'Një bllok i hijezuar s\'përputhet me numrin e tij.';

  @override
  String get g66CornerTouch => 'Dy blloqe të hijezuar takohen në qoshe.';

  @override
  String get g66WaterSplit => 'Uji është në më shumë se një copë.';

  @override
  String get g66AllDecided =>
      'Çdo qelizë është vendosur — kontrollo drejtkëndëshat.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mbeten $count qeliza për t\'u vendosur.',
      one: 'Mbetet $count qelizë për t\'u vendosur.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'ujë';

  @override
  String get g67Objective =>
      'Vendos trekëndësha të zinj në qelizat e bardha që çdo zonë e bardhë e mbetur të jetë drejtkëndësh — i drejtë ose i pjerrët 45°.';

  @override
  String get g67Rule1 =>
      'Trekëndëshi mbush gjysmën e qelizës, e prerë nga qoshja në qoshe. Më së shumti një për qelizë.';

  @override
  String get g67Rule2 =>
      'Numri mbi mur të zi numëron trekëndëshat në qelizat drejtpërdrejt pranë.';

  @override
  String get g67Rule3 =>
      'Prek pranë qoshes së qelizës për të vënë trekëndësh aty; prek sërish për ta hequr.';

  @override
  String get g67Rule4 =>
      'Prek mesin e qelizës për ta shënuar me pikë, shënim se aty s\'shkon trekëndësh.';

  @override
  String get g67Tip1 =>
      '0 do të thotë se çdo qelizë pranë mbetet tërësisht e bardhë.';

  @override
  String get g67Tip2 =>
      'Drejtkëndëshat e pjerrët ndërtohen me trekëndësha rreth gjithë skajit — katër bëjnë rombin më të vogël.';

  @override
  String get g67Tip3 =>
      'Qoshja e bardhë s\'mund të jetë kurrë e mprehtë: nëse zona do mbaronte me pykë 45°, diçka pranë s\'shkon.';

  @override
  String get g67AllDone => 'Çdo zonë e bardhë është drejtkëndësh.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count numra s\'mund të arrihen më.',
      one: '$count numër s\'mund të arrihet më.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle =>
      'Një zonë e bardhë s\'mund të jetë më drejtkëndësh.';

  @override
  String get g67TapCorner => 'Prek qoshen e qelizës për të vënë trekëndësh.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'U vendosën $count trekëndësha.',
      one: 'U vendos $count trekëndësh.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'Fshi trekëndëshat e mi';

  @override
  String get g67Triangles => 'Trekëndësha';

  @override
  String g67WallNumbered(Object number) {
    return 'mur me numrin $number';
  }

  @override
  String get g67CannotMeet => 's\'mund të arrihet';

  @override
  String get commonSatisfied => 'plotësuar';

  @override
  String get g67TriNE => 'trekëndësh në qoshen verilindore';

  @override
  String get g67TriSE => 'trekëndësh në qoshen juglindore';

  @override
  String get g67TriSW => 'trekëndësh në qoshen jugperëndimore';

  @override
  String get g67TriNW => 'trekëndësh në qoshen veriperëndimore';

  @override
  String get g67Dotted => 'me pikë';

  @override
  String get g67BreaksRectangle => 'prish një drejtkëndësh';

  @override
  String get g68Objective =>
      'Vendos copat në fushë dhe pastro vija sa më gjatë që mundesh.';

  @override
  String get g68Rule1 =>
      'Tërhiq një copë nga tabakaja në fushë. Ose prek një copë, pastaj vendin ku shkon mesi i saj.';

  @override
  String get g68Rule2 =>
      'Rreshti ose kolona me çdo katror të mbushur pastrohet menjëherë.';

  @override
  String get g68Rule3 =>
      'Copat s\'rrotullohen. Tri të reja vijnë kur vendosen të tria.';

  @override
  String get g68Rule4 => 'Loja mbaron kur asnjë copë e mbetur s\'nxë.';

  @override
  String get g68Rule5 =>
      'Çdo katror i vendosur vlen 1. Vijat vlejnë 10, dhe disa njëherësh më shumë: 30 për dy, 60 për tri.';

  @override
  String get g68Tip1 =>
      'Lër vend për katrorin e madh 3×3 dhe vijën e drejtë me pesë — duan më shumë hapësirë.';

  @override
  String get g68Tip2 =>
      'Pastrimi i një rreshti dhe kolone bashkë numërohet si dy vija.';

  @override
  String get g68NoRoom => 'S\'ka më vend për asnjë copë.';

  @override
  String get g68TapMiddle => 'Prek ku shkon mesi i copës.';

  @override
  String get g68DragHint =>
      'Tërhiq një copë në fushë, ose preke dhe pastaj një katror.';

  @override
  String get g68Lines => 'Vija';

  @override
  String get g68NoRoomBanner => 'S\'ka më vend';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rezultati përfundimtar: $score · $count vija',
      one: 'Rezultati përfundimtar: $score · $count vijë',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'mbushur';

  @override
  String g68PieceOf(Object number) {
    return 'Copa $number nga 3';
  }

  @override
  String get g68Placed => 'vendosur';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count katrorë',
      one: '$count katror',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return '$width e gjerë dhe $height e lartë';
  }

  @override
  String get g68FitsNowhere => 'nuk nxë askund';

  @override
  String get g69Objective =>
      'Mbush saktësisht siluetën e errët me të shtatë copat: dy trekëndësha të mëdhenj, një mesatar, dy të vegjël, një katror dhe një paralelogram.';

  @override
  String get g69Rule1 =>
      'Tërhiq një copë nga tabakaja në fushë, ose preke dhe pastaj fushën.';

  @override
  String get g69Rule2 =>
      'Tërhiq një copë në fushë për ta lëvizur. Preke për ta zgjedhur.';

  @override
  String get g69Rule3 =>
      'Rrotullo copën e zgjedhur çerek rrotullimi, pasqyroje ose ktheje në tabaka me butonat poshtë fushës.';

  @override
  String get g69Rule4 =>
      'Copat s\'mund të mbivendosen ose të dalin jashtë. Çdo renditje që mbush formën vlen.';

  @override
  String get g69Tip1 =>
      'Vendos fillimisht dy trekëndëshat e mëdhenj — caktojnë shumicën e formës.';

  @override
  String get g69Tip2 => 'Vetëm paralelogrami ndryshon kur pasqyrohet.';

  @override
  String get g69Tip3 =>
      'Figura vizatohet e rrotulluar 45° nga pamja e zakonshme, ndaj katrori klasik qëndron mbi qoshe.';

  @override
  String get g69Filled => 'Silueta u mbush.';

  @override
  String get g69Overlap => 'Dy copa mbivendosen.';

  @override
  String get g69Spill => 'Një copë del jashtë formës.';

  @override
  String get g69DragHint => 'Tërhiq një copë mbi siluetë.';

  @override
  String get g69BackToTray => 'Kthe në tabaka';

  @override
  String g69Board(Object name, Object covered) {
    return 'Fusha, silueta $name, $covered nga 32 pjesë të mbuluara';
  }

  @override
  String get g69PieceLarge => 'trekëndësh i madh';

  @override
  String get g69PieceMedium => 'trekëndësh mesatar';

  @override
  String get g69PieceSmall => 'trekëndësh i vogël';

  @override
  String get g69PieceSquare => 'katror';

  @override
  String get g69PieceParallelogram => 'paralelogram';

  @override
  String get g69Square => 'Katror';

  @override
  String get g69Rectangle => 'Drejtkëndësh';

  @override
  String get g69Triangle => 'Trekëndësh';

  @override
  String get g69Parallelogram => 'Paralelogram';

  @override
  String get g69Trapezoid => 'Trapez';

  @override
  String get g69House => 'Shtëpi';

  @override
  String get g69Arrow => 'Shigjetë';

  @override
  String get g69Hexagon => 'Gjashtëkëndësh';

  @override
  String get g69Sailboat => 'Varkë me vela';

  @override
  String get g69Tent => 'Tendë';

  @override
  String get g69Steps => 'Shkallë';

  @override
  String get g69Bridge => 'Urë';

  @override
  String get g69LetterT => 'Shkronja T';

  @override
  String get g69Boot => 'Çizme';

  @override
  String get g69Rocket => 'Raketë';

  @override
  String get g69Hourglass => 'Orë rëre';

  @override
  String get g69Lamp => 'Llambë';

  @override
  String get g69Chevron => 'Kënd';

  @override
  String get g69Signpost => 'Tabelë rrugore';

  @override
  String get g69Turtle => 'Breshkë';

  @override
  String get g70Objective =>
      'Vendos të dymbëdhjetë pentominot në drejtkëndësh, pa boshllëqe dhe pa mbivendosje.';

  @override
  String get g70Rule1 =>
      'Zgjidh një copë nga tabakaja. Rrotulloje ose pasqyroje me butonat, pastaj tërhiqe në fushë ose prek ku shkon mesi.';

  @override
  String get g70Rule2 => 'Prek një copë në fushë për ta marrë sërish.';

  @override
  String get g70Rule3 =>
      'Çdo fushë ka saktësisht 60 katrorë — dymbëdhjetë copë me nga pesë.';

  @override
  String get g70Rule4 =>
      'Ora nis me copën e parë. Koha më e mirë ruhet për çdo fushë.';

  @override
  String get g70Tip1 =>
      'Mbush fillimisht qoshet dhe anët; X dhe U janë të sikletshme aty.';

  @override
  String get g70Tip2 =>
      'Një boshllëk i mbyllur që s\'është shumëfish i pesës s\'mbushet kurrë — ndihma të tregon kur copat s\'mund të përfundohen.';

  @override
  String get g70Tip3 => '3×20 ka vetëm dy zgjidhje. 6×10 ka 2,339.';

  @override
  String get g70NoAnswer =>
      'Këto copë s\'mund të rrinë të gjitha — asnjë zgjidhje s\'i mban.';

  @override
  String get commonHintTimeout => 'Nuk u gjet ndihmë në kohë. Provo sërish.';

  @override
  String get g70AllFit => 'Të dymbëdhjetë copat nxënë.';

  @override
  String get g70TurnHint =>
      'Rrotulloje ose pasqyroje, pastaj tërhiqe ose prek ku shkon.';

  @override
  String commonLevelNumber(Object number) {
    return 'Niveli $number';
  }

  @override
  String get commonLevelPrevious => 'Niveli i mëparshëm';

  @override
  String get commonLevelNext => 'Niveli tjetër';

  @override
  String get commonRestartDeal => 'Rifillo këtë ndarje';

  @override
  String get commonPar => 'Par';

  @override
  String commonParIs(Object par) {
    return 'Par është $par.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'Zgjidhje e përsosur — par është $par.';
  }

  @override
  String get commonColorTeal => 'Bruz';

  @override
  String get commonColorIndigo => 'Indigo';

  @override
  String get commonColorBrown => 'Kafe';

  @override
  String get commonColorSilver => 'Argjend';

  @override
  String get g71Objective =>
      'Hidh derisa çdo epruvetë të ketë një ngjyrë të vetme.';

  @override
  String get g71Rule1 =>
      'Prek një epruvetë, pastaj ku të hedhësh. Hidhet ngjyra e sipërme, sa të nxërë.';

  @override
  String get g71Rule2 =>
      'Mund të hedhësh mbi të njëjtën ngjyrë ose në epruvetë bosh.';

  @override
  String get g71Rule3 => 'Zhbëj e kthen lëvizjen. Çdo ndarje mund të zgjidhet.';

  @override
  String get g71Tip1 => 'Mbaj një epruvetë rezervë bosh sa më gjatë.';

  @override
  String get g71Tip2 =>
      'Nëse ngec, ndihma tregon nëse pozicioni ende zgjidhet.';

  @override
  String get g71BallNoFit => 'Ai top s\'mund të shkojë aty.';

  @override
  String get g71PourNoFit => 'Kjo s\'mund të hidhet aty.';

  @override
  String get g71DeadEnd => 'Ky pozicion s\'zgjidhet — zhbëj disa lëvizje.';

  @override
  String get g71AllSorted => 'Çdo epruvetë është renditur.';

  @override
  String get g71NoMoves => 'S\'ka lëvizje — zhbëj ose rifillo.';

  @override
  String get g71TapBallTarget => 'Tani prek ku shkon topi i sipërm.';

  @override
  String get g71TapPourTarget => 'Tani prek ku të hedhësh.';

  @override
  String get g71TapTube =>
      'Prek një epruvetë, pastaj ku të shkojë ngjyra e sipërme.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'U rendit me $count lëvizje',
      one: 'U rendit me $count lëvizje',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return 'Epruveta $number nga $count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'nga fundi lart: $colours';
  }

  @override
  String get g71Complete => 'gati';

  @override
  String get g72Objective =>
      'Hidh derisa çdo epruvetë të ketë një ngjyrë të vetme, nivel pas niveli.';

  @override
  String get g72Rule3 =>
      'Çdo nivel është enigmë e caktuar — gjashtë ngjyra në fillim, dymbëdhjetë në fund. Të gjitha zgjidhen.';

  @override
  String get g72Tip1 =>
      'Mbush herët një epruvetë me një ngjyrë: liron vend për të tjerat.';

  @override
  String get g72Tip2 =>
      'Përdor ndihmën për të kontrolluar nëse pozicioni ende zgjidhet.';

  @override
  String get g73Objective =>
      'Lëviz topat derisa çdo epruvetë të ketë një ngjyrë të vetme.';

  @override
  String get g73Rule1 =>
      'Prek një epruvetë, pastaj ku shkon topi i sipërm. Lëviz një top njëherësh.';

  @override
  String get g73Rule2 =>
      'Topi mund të shkojë mbi top të së njëjtës ngjyrë ose në epruvetë bosh.';

  @override
  String get g73Tip1 =>
      'Të lëvizësh një top njëherësh do më shumë lëvizje se të hedhësh — planifiko radhën para se të mbushësh rezervën.';

  @override
  String get g74Objective =>
      'Kërce me kunja derisa të mbetet një — në vrimën e mesit.';

  @override
  String get g74Rule1 =>
      'Prek një kunj, pastaj një vrimë bosh dy hapa larg, lart, poshtë, majtas ose djathtas. Kunji i kërcyer hiqet.';

  @override
  String get g74Rule2 =>
      'Loja mbaron kur s\'ka kërcim. Një kunj në mes është fund i përsosur; sa më pak kunja, aq më mirë.';

  @override
  String get g74Rule3 => 'Zhbëj e kthen kërcimin.';

  @override
  String get g74Tip1 => 'Pastro krahët e kryqit para mesit.';

  @override
  String get g74Tip2 =>
      'Kunjat e mbetur në qoshe të krahut s\'arrihen më kurrë.';

  @override
  String get g74NoJump => 'Ai kunj s\'ka kërcim.';

  @override
  String get g74BadJump => 'Kunji kërcen mbi një fqinj në vrimë bosh.';

  @override
  String get g74DeadEnd => 'Ky pozicion s\'përfundohet — zhbëj disa kërcime.';

  @override
  String get g74HintTimeout =>
      'Nuk u gjet ndihmë në kohë. Zhbëj dhe provo sërish.';

  @override
  String get g74Solved => 'Mbeti një kunj, në vrimën e fundit.';

  @override
  String get g74NotOnFinish => 'Mbeti një kunj — por jo në vrimën e fundit.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'S\'ka kërcime. Mbeten $count kunja.',
      one: 'S\'ka kërcime. Mbetet $count kunj.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole => 'Prek një vrimë të theksuar për të kërcyer atje.';

  @override
  String get g74TapPeg => 'Prek një kunj, pastaj vrimën ku kërcen.';

  @override
  String get g74Pegs => 'Kunja';

  @override
  String get g74Jumps => 'Kërcime';

  @override
  String g74LeftCount(Object count) {
    return 'Mbeten $count';
  }

  @override
  String get g74SolvedBang => 'Zgjidhur!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mbeten $count kunja',
      one: 'Mbetet $count kunj',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'Kunji i fundit qëndron në vrimën e fundit.';

  @override
  String get g74UndoTryAnother => 'Zhbëj dhe provo ndryshe.';

  @override
  String get g74NextPattern => 'Modeli tjetër';

  @override
  String get g74PatternPrevious => 'Modeli i mëparshëm';

  @override
  String get g74PatternNext => 'Modeli tjetër';

  @override
  String get g74Peg => 'kunj';

  @override
  String get g74FinishHole => 'vrima e fundit';

  @override
  String get g74CanLand => 'mund të ulet këtu';

  @override
  String get g75Objective =>
      'Pastro çdo model deri në një kunj, në mes të diamantit.';

  @override
  String get g75Rule2 =>
      'Çdo nivel nis nga një model tjetër. Vrima me rreth në mes është ku duhet të mbetet kunji i fundit.';

  @override
  String get g75Rule3 => 'Zhbëj e kthen kërcimin. Çdo model mund të zgjidhet.';

  @override
  String get g75Tip1 =>
      'Puno nga jashtë brenda: kunjat larg mesit kanë më shumë nevojë për ndihmë për t\'u kthyer.';

  @override
  String get g75Tip2 =>
      'Ndihma tregon edhe kur pozicioni s\'mund të përfundohet më.';

  @override
  String get g75Cross => 'Kryq';

  @override
  String get g75LowCross => 'Kryq i ulët';

  @override
  String get g75LongCross => 'Kryq i gjatë';

  @override
  String get g75Plus => 'Plus';

  @override
  String get g75Tee => 'Forma T';

  @override
  String get g75Arrow => 'Shigjetë';

  @override
  String get g75Fountain => 'Shatërvan';

  @override
  String get g75Ring => 'Unazë';

  @override
  String get g75Pyramid => 'Piramidë';

  @override
  String get g75Hourglass => 'Orë rëre';

  @override
  String get g75Window => 'Dritare';

  @override
  String get g75Diamond => 'Diamant';

  @override
  String get g75Square => 'Katror';

  @override
  String get g76Objective =>
      'Largo makinat e tjera që makina e kuqe të dalë nga dalja në të djathtë.';

  @override
  String get g76Rule1 =>
      'Makinat rrëshqasin vetëm përpara e mbrapa, në korsinë e vet.';

  @override
  String get g76Rule2 =>
      'Tërhiq një makinë ose preke dhe pastaj një katror në korsinë e saj.';

  @override
  String get g76Rule3 =>
      'Një lëvizje është një rrëshqitje, sado e gjatë. Par është minimumi i lëvizjeve të nivelit.';

  @override
  String get g76Tip1 =>
      'Puno mbrapsht: çfarë duhet të lëvizë para se të lëvizë makina që bllokon të kuqen?';

  @override
  String get g76Tip2 =>
      'Ndihma jep gjithmonë lëvizjen e parë të zgjidhjes më të shkurtër.';

  @override
  String get g76CarBlocked =>
      'Ajo makinë është bllokuar përpara. Ktheje mbrapsht ose hap rrugën.';

  @override
  String get g76BlockNoSlide => 'Ai bllok s\'rrëshqet aty.';

  @override
  String get g76WayOut => 'Rruga është e lirë!';

  @override
  String get g76LotEmpty => 'Parkingu u zbraz!';

  @override
  String get g76DragCar =>
      'Tërhiq një makinë në korsi, ose preke dhe pastaj një katror.';

  @override
  String get g76DragBlock =>
      'Tërhiq një bllok në korsi, ose preke dhe pastaj një katror.';

  @override
  String get g76TapLane => 'Prek një katror në korsi për ta rrëshqitur aty.';

  @override
  String g76TapCar(Object count) {
    return 'Prek një makinë për ta çuar përpara, ose tërhiqe. $count mbeten.';
  }

  @override
  String get g76FacingRight => 'me drejtim djathtas';

  @override
  String get g76FacingLeft => 'me drejtim majtas';

  @override
  String get g76FacingDown => 'me drejtim poshtë';

  @override
  String get g76FacingUp => 'me drejtim lart';

  @override
  String get g76LyingAcross => 'horizontale';

  @override
  String get g76StandingUp => 'vertikale';

  @override
  String g76Target(Object letter) {
    return 'Synimi $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'Mjeti $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'nga rreshti $row1, kolona $col1 te rreshti $row2, kolona $col2';
  }

  @override
  String get g77Objective =>
      'Rrëshqit blloqet e drunjta derisa blloku i kuq të dalë nga hapja djathtas.';

  @override
  String get g77Rule1 =>
      'Blloqet e gjata rrëshqasin majtas-djathtas; të lartat lart-poshtë.';

  @override
  String get g77Rule2 =>
      'Tërhiq një bllok ose preke dhe pastaj një katror në korsi.';

  @override
  String get g77Rule3 =>
      'Një lëvizje është një rrëshqitje, sado e gjatë. Par është minimumi i lëvizjeve të nivelit.';

  @override
  String get g77Tip1 =>
      'Gjej bllokun në rrugën e të kuqit, pastaj pyet çfarë e bllokon atë.';

  @override
  String get g77Tip2 =>
      'Tridhjetë nivele, nga dy lëvizje deri në njëzet e pesë.';

  @override
  String get g78Objective => 'Nxirr çdo makinë nga parkingu.';

  @override
  String get g78Rule1 =>
      'Makina del përpara — nga drejtimi i fenerëve — kur s\'ka gjë deri në skaj.';

  @override
  String get g78Rule2 =>
      'Prek një makinë për ta çuar përpara sa të mundet, jashtë nëse rruga është e lirë. Tërhiqe për ta kthyer mbrapsht ose lëvizur në korsi.';

  @override
  String get g78Rule3 =>
      'Një lëvizje është një ngasje ose rrëshqitje. Par është minimumi i lëvizjeve të nivelit.';

  @override
  String get g78Tip1 =>
      'Makina e bllokuar përpara mund të duhet të kthehet mbrapsht që të kalojë një makinë tërthore.';

  @override
  String get g78Tip2 =>
      'Makinat me korsi bosh përpara mund të shkojnë gjithmonë të parat.';

  @override
  String get g79Objective =>
      'Vendos e rrotullo copat që çdo çift anësh që preken të përputhet, me anët e sheshta rreth jashtë.';

  @override
  String get g79Rule1 =>
      'Prek një copë për ta rrotulluar një çerek në drejtim orar.';

  @override
  String get g79Rule2 =>
      'Tërhiq një copë mbi tjetrën për t\'i ndërruar — ose mbaje të shtypur, pastaj prek ku shkon.';

  @override
  String get g79Rule3 =>
      'Anët përputhen kur kanë të njëjtën ngjyrë dhe simbol.';

  @override
  String get g79Tip1 => 'Copat me dy anë të sheshta janë qoshe; me një, anë.';

  @override
  String get g79Tip2 => 'Ndërto fillimisht kornizën, pastaj puno nga brenda.';

  @override
  String get g79RedCircle => 'rreth i kuq';

  @override
  String get g79BlueTriangle => 'trekëndësh blu';

  @override
  String get g79YellowSquare => 'katror i verdhë';

  @override
  String get g79GreenDiamond => 'romb jeshil';

  @override
  String get g79Flat => 'rrafsh';

  @override
  String get g79AllMatch => 'Çdo anë përputhet.';

  @override
  String get g79TapWhere => 'Prek ku duhet të shkojë kjo copë.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anë s\'përputhen.',
      one: '$count anë s\'përputhet.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anë me formë janë në kornizë.',
      one: '$count anë me formë është në kornizë.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'Prek për rrotullim, tërhiq për ndërrim.';

  @override
  String get g79HideMismatches => 'Fshih mospërputhjet';

  @override
  String get g79ShowMismatches => 'Shfaq mospërputhjet';

  @override
  String get g79PlacePiece => 'Vendos një copë';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'copë me veri $north, lindje $east, jug $south, perëndim $west';
  }

  @override
  String get g79PickedUp => 'e marrë';

  @override
  String get g80Objective =>
      'Vendos pasqyra që lazeri të kalojë nëpër çdo synim.';

  @override
  String get g80Rule1 =>
      'Prek një katror bosh për të vënë pasqyrë; prek sërish për ta kthyer dhe të tretën herë për ta hequr.';

  @override
  String get g80Rule2 =>
      'Çdo nivel jep saktësisht aq pasqyra sa nevojiten — jo më shumë.';

  @override
  String get g80Rule3 =>
      'Muret e ndalin rrezen. Pasqyrat gri janë fikse. Synimet e lënë të kalojë.';

  @override
  String get g80Tip1 => 'Ndiq rrezen mbrapsht nga synimi i fundit.';

  @override
  String get g80Tip2 => 'Një pasqyrë fikse mund të të kursejë një tënden.';

  @override
  String get g80NoMirrors => 'S\'ka më pasqyra — lëviz një që ke vënë.';

  @override
  String get g80AllLit => 'Çdo synim është i ndezur.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: '$lit nga $all synime të ndezura.',
      one: '$lit nga $all synim i ndezur.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'Pasqyra';

  @override
  String get g80Lit => 'Ndezur';

  @override
  String get g80Target => 'synim';

  @override
  String get g80TargetLit => 'ndezur';

  @override
  String get g80YourMirror => 'pasqyra jote';

  @override
  String get g80FixedMirror => 'pasqyrë fikse';

  @override
  String get commonRestartPuzzle => 'Fillo sërish këtë enigmë';

  @override
  String commonRowNumber(Object number) {
    return 'Rreshti $number';
  }

  @override
  String get commonColorAmber => 'Qelibar';

  @override
  String get g81Objective =>
      'Gjej pasqyrat e fshehura në kuti me sa më pak lazerë.';

  @override
  String get g81Rule1 =>
      'Prek një portë në skaj për të gjuajtur lazer. Vendi ku hyri dhe ku doli shënohen me të njëjtin numër.';

  @override
  String get g81Rule2 =>
      'Prek një katror për të shënuar pasqyrë: / pastaj \\ pastaj asgjë.';

  @override
  String get g81Rule3 =>
      'Shtyp Kontrollo kur mendon se i gjete. Ke të drejtë kur çdo lazer del nga kutia jote si nga e vërteta. Kontrolli i gabuar kushton 5.';

  @override
  String get g81Tip1 =>
      'Lazeri që del përballë vendit ku hyri s\'kaloi asnjë pasqyrë.';

  @override
  String get g81Tip2 =>
      'Rezultati është lazerët e gjuajtur plus kontrollet e gabuara — sa më pak, aq më mirë.';

  @override
  String get g81Top => 'lart';

  @override
  String get g81Right => 'djathtas';

  @override
  String get g81Bottom => 'poshtë';

  @override
  String get g81Left => 'majtas';

  @override
  String get g81AlreadyFired =>
      'U gjuajt tashmë — ai lazer të tregoi gjithçka.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ende jo: $count lazerë do të dilnin ndryshe. Kushtoi $cost.',
      one: 'Ende jo: $count lazer do të dilte ndryshe. Kushtoi $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'I gjete.';

  @override
  String get g81TapPort => 'Prek një portë në skaj për të gjuajtur lazer.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return '$marked nga $total pasqyra të shënuara.';
  }

  @override
  String get g81RestartBox => 'Fillo sërish këtë kuti';

  @override
  String get g81Lasers => 'Lazerë';

  @override
  String g81FoundScore(Object score) {
    return 'U gjetën me rezultat $score';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lazerë',
      one: '$count lazer',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontrolle të gabuara',
      one: '$count kontroll i gabuar',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'Kuti e re';

  @override
  String get commonCheck => 'Kontrollo';

  @override
  String get g81ShowMirror => 'Shfaq një pasqyrë';

  @override
  String g81Port(Object side, Object number) {
    return 'Porta $side $number';
  }

  @override
  String get g81Fire => 'gjuaj';

  @override
  String g81Shot(Object label) {
    return 'gjuajtja $label';
  }

  @override
  String get g81Mirror => 'pasqyrë';

  @override
  String get g81Marked => 'shënuar';

  @override
  String get g82Objective =>
      'Fshi numra që të mbeturit në çdo rresht e kolonë të japin numrin pranë — pa shifër dy herë në rresht ose kolonë.';

  @override
  String get g82Rule1 =>
      'Prek një numër për ta fshirë; prek sërish për ta kthyer.';

  @override
  String get g82Rule2 =>
      'Mbaje të shtypur një numër për ta rrethuar si një që e mban me siguri.';

  @override
  String get g82Rule3 =>
      'Numri djathtas është synimi i rreshtit; ai poshtë, i kolonës. Çdo enigmë ka saktësisht një zgjidhje.';

  @override
  String get g82Tip1 =>
      'Dy shifra të njëjta në rresht: të paktën njëra duhet hequr.';

  @override
  String get g82Tip2 =>
      'Rreshti ku numrat japin tashmë synimin i mban të gjithë.';

  @override
  String get g82AllMet => 'Çdo shumë u arrit, pa përsëritje.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count numra përsëriten në një rresht ose kolonë të plotë.',
      one: '$count numër përsëritet në një rresht ose kolonë të plotë.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return '$met nga $total shuma të arritura.';
  }

  @override
  String get g82HideRepeats => 'Fshih përsëritjet';

  @override
  String get g82ShowRepeats => 'Shfaq përsëritjet';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, synimi $target, tani $sum';
  }

  @override
  String get g82CrossedOut => 'fshirë';

  @override
  String get g82Circled => 'rrethuar';

  @override
  String get g82RepeatsLine => 'përsëritet në vijë të plotë';

  @override
  String get g83Objective =>
      'Mbush rrjetën që çdo rresht, kolonë dhe zonë e kufizuar të ketë çdo shifër një herë.';

  @override
  String get g83Rule1 =>
      'Zonat janë të çrregullta: secila ka kontur të trashë dhe aq katrorë sa gjerësia e rrjetës.';

  @override
  String get g83Rule2 =>
      'Prek një katror, pastaj një shifër. Shifrat që shkelin rregull bëhen të kuqe.';

  @override
  String get g83Rule3 => 'Çdo enigmë ka saktësisht një zgjidhje.';

  @override
  String get g83Tip1 =>
      'Zonat që dalin në rresht ose kolonë mund ta detyrojnë shifrën në pjesën e rreshtit jashtë tyre.';

  @override
  String get g83ClearDigits => 'Fshi shifrat e mia';

  @override
  String get g83Empty => 'Bosh';

  @override
  String get g83Dealing => 'Po krijohet enigma…';

  @override
  String g83InCage(Object count, Object sum) {
    return 'në kafaz me $count qeliza me shumë $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return 'rreth i një shigjete me $count';
  }

  @override
  String get g83OnArrow => 'mbi shigjetë';

  @override
  String get g84Objective =>
      'Mbush rrjetën që çdo rresht, kolonë dhe kuti të ketë çdo shifër një herë — dhe shifrat në çdo shigjetë të japin shifrën në rreth.';

  @override
  String get g84Rule1 =>
      'Shigjeta nis te një rreth. Katrorët përgjatë saj japin shifrën e rrethit; mund të përsëriten nëse s\'janë në të njëjtin rresht, kolonë ose kuti.';

  @override
  String get g84Tip1 =>
      'Rrethi është gjithmonë më i madh se çdo shifër e vetme në shigjetën e vet.';

  @override
  String get g84Tip2 =>
      'Shigjeta me dy katrorë në rrjetë 1–9 s\'mund të ketë kurrë rreth 1 ose 2.';

  @override
  String get g85Objective =>
      'Mbush rrjetën që çdo rresht, kolonë dhe kuti të ketë çdo shifër një herë — dhe shifrat në çdo kafaz me vija të japin numrin e vogël në qoshe.';

  @override
  String get g85Rule1 => 'Asnjë shifër s\'përsëritet brenda kafazit.';

  @override
  String get g85Rule3 =>
      'Çdo enigmë ka saktësisht një zgjidhje, shpesh pa shifra të dhëna.';

  @override
  String get g85Tip1 =>
      'Çdo rresht, kolonë dhe kuti jep të njëjtën shumë: 21 në 6×6, 45 në 9×9.';

  @override
  String get g85Tip2 => 'Kafazi me dy katrorë me shumë 3 mban vetëm 1 dhe 2.';

  @override
  String get g86Objective =>
      'Vendos N dama në fushë N×N që asnjë dy të mos ndajnë rresht, kolonë ose diagonale — pastaj gjej të gjitha mënyrat e tjera.';

  @override
  String get g86Rule1 =>
      'Prek një katror për të vënë damë; prek sërish për ta hequr.';

  @override
  String get g86Rule2 =>
      'Damat që sulmojnë njëra-tjetrën bëhen të kuqe. Katrorët e hijezuar janë nën sulm.';

  @override
  String get g86Rule3 =>
      'Çdo madhësi ka numër të caktuar zgjidhjesh: 2 në 4×4, 92 në 8×8. Çdo zgjidhje e gjetur ruhet.';

  @override
  String get g86Tip1 =>
      'Një damë për rresht dhe për kolonë — fillo nga rreshti i sipërm dhe zbrit.';

  @override
  String get g86Tip2 => 'Dama në qoshe bllokon një diagonale të tërë.';

  @override
  String get g86HintSolved => 'U zgjidh me ndihmë — s\'shtohet në koleksion.';

  @override
  String get g86FoundBefore =>
      'Këtë e ke gjetur më parë. Zbraz fushën dhe provo tjetër.';

  @override
  String get g86NoAnswer => 'Asnjë zgjidhje s\'i mban këto dama — hiq një.';

  @override
  String get g86NoAttack => 'Asnjë damë s\'sulmon tjetrën.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dama janë nën sulm.',
      one: '$count damë është nën sulm.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mbeten $count dama për t\'u vendosur.',
      one: 'Mbetet $count damë për t\'u vendosur.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'Fshih katrorët e sulmuar';

  @override
  String get g86ShowAttacked => 'Shfaq katrorët e sulmuar';

  @override
  String get g86Queens => 'Dama';

  @override
  String get g86NewAnswer => 'Zgjidhje e re!';

  @override
  String g86AllFound(Object total, Object size) {
    return 'I ke gjetur të $total për $size×$size.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return '$found nga $total të gjetura për $size×$size.';
  }

  @override
  String get g86FindAnother => 'Gjej tjetër';

  @override
  String get g86Clear => 'Zbraz';

  @override
  String get g86Queen => 'damë';

  @override
  String get g86UnderAttackState => 'nën sulm';

  @override
  String get g86Attacked => 'sulmuar';

  @override
  String get g87Objective =>
      'Lëviz kalin që të bjerë në çdo katror të fushës saktësisht një herë.';

  @override
  String get g87Rule1 =>
      'Prek një katror për të vënë kalin aty në nisje. Në 5×5 vetëm katrorët e shënuar mund të nisin udhëtim.';

  @override
  String get g87Rule2 =>
      'Pastaj prek një katror të theksuar: kali lëviz dy katrorë në një drejtim dhe një në tjetrin.';

  @override
  String get g87Rule3 =>
      'Zhbëj e kthen lëvizjen. Numri tregon kur u vizitua çdo katror.';

  @override
  String get g87Tip1 =>
      'Vizito fillimisht katrorët me pak dalje — qoshet dhe anët.';

  @override
  String get g87Tip2 =>
      'Të shkosh gjithmonë te katrori me më pak lëvizje të mëtejshme pothuajse gjithmonë gjen udhëtim.';

  @override
  String get g87NoStart =>
      'Aty s\'nis dot udhëtim — zgjidh një katror të shënuar.';

  @override
  String get g87BadMove =>
      'Kali lëviz dy katrorë në një drejtim dhe një në tjetrin, te një katror i pavizituar.';

  @override
  String get g87TapMarked => 'Prek një katror të shënuar për të nisur.';

  @override
  String get g87NoTourQuick =>
      'S\'u gjet shpejt udhëtim nga këtu — provo të zhbësh.';

  @override
  String get g87NoTourFinish =>
      'Nga këtu s\'përfundon dot udhëtimi — zhbëj disa lëvizje.';

  @override
  String get g87AllVisited => 'U vizitua çdo katror!';

  @override
  String get g87TapPlace => 'Prek një katror për të vendosur kalin.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'S\'ka lëvizje pas $count katrorësh — zhbëj dhe provo ndryshe.',
      one: 'S\'ka lëvizje pas $count katrori — zhbëj dhe provo ndryshe.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mbeten $count katrorë.',
      one: 'Mbetet $count katror.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'Vizituar';

  @override
  String get g87FullTour => 'Udhëtim i plotë!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ngecje pas $count katrorësh',
      one: 'Ngecje pas $count katrori',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'Të $count katrorët, secili një herë.';
  }

  @override
  String get g87UndoAnother => 'Zhbëj për të gjetur rrugë tjetër.';

  @override
  String g87Knight(Object move) {
    return 'kali, lëvizja $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'vizituar në lëvizjen $move';
  }

  @override
  String get g87NotVisited => 'i pavizituar';

  @override
  String get g87CanJump => 'kali mund të kërcejë këtu';

  @override
  String get g87CanStart => 'këtu mund të nisë udhëtimi';

  @override
  String get g88Objective =>
      'Ngjyros çdo vend që dy vende me kufi të përbashkët të mos kenë të njëjtën ngjyrë.';

  @override
  String get g88Rule1 =>
      'Zgjidh një ngjyrë poshtë, pastaj prek një vend për ta mbushur. Preke sërish me të njëjtën ngjyrë ose përdor gomën për ta fshirë.';

  @override
  String get g88Rule2 =>
      'Vendet që takohen vetëm në një pikë nuk kanë kufi të përbashkët.';

  @override
  String get g88Rule3 =>
      'Vendet me pikë erdhën të ngjyrosura dhe s\'ndryshojnë. Ato lejojnë saktësisht një zgjidhje.';

  @override
  String get g88Rule4 =>
      'Kufiri mes dy vendeve me të njëjtën ngjyrë bëhet i kuq.';

  @override
  String get g88Tip1 =>
      'Kërko vendin, fqinjët e të cilit tregojnë tashmë tri ngjyra: ai duhet të marrë të katërtën.';

  @override
  String get g88Tip2 =>
      'Çdo ngjyrë ka shenjën e vet, ndaj dallohen edhe pa i parë.';

  @override
  String g88ColouredIn(Object time) {
    return 'U ngjyros për $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vende',
      one: '$count vend',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'Hartë e re';

  @override
  String get g88AllColoured => 'Çdo vend u ngjyros!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vende përplasen me fqinjin.',
      one: '$count vend përplaset me fqinjin.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'Zgjidh ngjyrën, pastaj prek një vend.';

  @override
  String g88Paint(Object colour) {
    return 'Ngjyros $colour';
  }

  @override
  String get g88Eraser => 'Goma';

  @override
  String g88Country(Object number) {
    return 'Vendi $number';
  }

  @override
  String get g88Uncoloured => 'i pangjyrosur';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'kufizohet me $count vende',
      one: 'kufizohet me $count vend',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'e njëjtë ngjyrë me fqinjin';

  @override
  String get g89Objective =>
      'Kalo mbi çdo vijë saktësisht një herë pa ngritur stilolapsin.';

  @override
  String get g89Rule1 =>
      'Prek një pikë për të ulur stilolapsin, pastaj tërhiq përgjatë vijave — ose prek një pas një pikat me rreth.';

  @override
  String get g89Rule2 =>
      'Vija vizatohet vetëm një herë. Zhbëj e heq vijën e fundit.';

  @override
  String get g89Rule3 =>
      'Nëse vijat e mbetura s\'mund të vizatohen më të gjitha, të njoftohet menjëherë.';

  @override
  String get g89Tip1 =>
      'Numëro vijat në çdo pikë. Nëse dy pika kanë numër tek, fillo nga njëra — vizatimi mbaron te tjetra.';

  @override
  String get g89Tip2 =>
      'Mos kalo vijën që është e vetmja rrugë mbrapsht te vijat e pavizatuara.';

  @override
  String get g89AllDrawn => 'U vizatua çdo vijë!';

  @override
  String get g89TouchDot => 'Prek një pikë për të ulur stilolapsin.';

  @override
  String get g89Stuck => 'S\'ka vijë nga kjo pikë — zhbëj.';

  @override
  String get g89CannotFinish =>
      'Vijat e mbetura s\'mund të vizatohen të gjitha — zhbëj.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mbeten $count vija.',
      one: 'Mbetet $count vijë.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'Fillo sërish këtë vizatim';

  @override
  String get g89Lines => 'Vija';

  @override
  String g89DrawnIn(Object time) {
    return 'U vizatua për $time';
  }

  @override
  String get g89NewDrawing => 'Vizatim i ri';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vija',
      one: '$count vijë',
    );
    return '$_temp0';
  }

  @override
  String commonDot(Object number) {
    return 'Pika $number';
  }

  @override
  String g89LinesLeftOf(num total, Object left) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Mbeten $left nga $total vija',
      one: 'Mbetet $left nga $total vijë',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'stilolapsi këtu';

  @override
  String get g89CanDraw => 'mund të vizatosh te';

  @override
  String get g90Objective =>
      'Gjej treshe derisa të mbarojë pirgu, sa më shpejt.';

  @override
  String get g90Rule1 =>
      'Çdo letër ka katër veti: numrin e shenjave, ngjyrën, formën dhe mbushjen.';

  @override
  String get g90Rule2 =>
      'Tri letra janë treshe kur çdo veti është njëlloj te të tria ose ndryshe te të tria.';

  @override
  String get g90Rule3 =>
      'Prek tri letra. Treshja hiqet dhe zëvendësohet; nëse jo, të tregohet cila veti e prish.';

  @override
  String get g90Rule4 => 'Kur s\'ka treshe në tavolinë, ndahen edhe tri letra.';

  @override
  String get g90Tip1 =>
      'Çdo dy letra kanë saktësisht një letër që i plotëson. Zgjidh dy, gjej të tretën dhe kërkoje.';

  @override
  String get g90Tip2 =>
      'Ndihma zgjedh dy letra të një treshe, por koha nuk regjistrohet.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rrathë',
      one: '$count rreth',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trekëndësha',
      one: '$count trekëndësh',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count katrorë',
      one: '$count katror',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'blu';

  @override
  String get g90Amber => 'qelibar';

  @override
  String get g90Pink => 'rozë';

  @override
  String get g90Solid => 'i mbushur';

  @override
  String get g90Striped => 'me vija';

  @override
  String get g90Outlined => 'vetëm kontur';

  @override
  String get g90FeatCount => 'numri';

  @override
  String get g90FeatColour => 'ngjyra';

  @override
  String get g90FeatShape => 'forma';

  @override
  String get g90FeatFill => 'mbushja';

  @override
  String g90NotTriple(Object features) {
    return 'S\'është treshe — as të gjitha njësoj, as të gjitha ndryshe: $features.';
  }

  @override
  String get g90Triple => 'Treshe!';

  @override
  String get g90CardsAdded =>
      'S\'kishte treshe në tavolinë — u shtuan 3 letra.';

  @override
  String get g90HintPicked =>
      'Dy letra të një treshe janë zgjedhur — gjej të tretën.';

  @override
  String g90DeckCleared(Object time) {
    return 'Pirgu u pastrua për $time';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count treshe',
      one: '$count treshe',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gabime',
      one: '$count gabim',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'Pirgu: $deck  ·  Gabime: $misses';
  }

  @override
  String get g90TapThree => 'Prek tri letra që formojnë treshe.';

  @override
  String g90Card(Object number) {
    return 'Letra $number';
  }

  @override
  String get commonPicked => 'zgjedhur';

  @override
  String get g93Objective =>
      'Gjej rregullin pas pesë numrave dhe jep të gjashtin.';

  @override
  String get g93Rule1 =>
      'Shkruaj përgjigjen me tastierë dhe shtyp Kontrollo. Ke dy prova.';

  @override
  String get g93Rule2 =>
      'Çdo pyetje ka saktësisht një përgjigje nga 50 llojet e vargjeve që njeh loja; rregulli shfaqet pastaj.';

  @override
  String get g93Rule3 =>
      'Përgjigjet e sakta radhazi krijojnë seri. Gabimi, dorëzimi ose kapërcimi e mbyll; përgjigjja e saktë pas ndihme e ruan, por s\'e rrit.';

  @override
  String get g93Tip1 =>
      'Shiko hendekët mes numrave. Nëse ndryshojnë, shiko hendekët mes hendekëve.';

  @override
  String get g93Tip2 =>
      'Nëse numrat rriten shumë shpejt, provo të pjesëtosh secilin me atë para tij.';

  @override
  String get g93Tip3 => 'Ndihma t\'i tregon hendekët.';

  @override
  String g93NotValue(Object value) {
    return 'Jo $value — edhe një provë.';
  }

  @override
  String get g93Tries => 'Prova';

  @override
  String g93SeqLabel(Object terms) {
    return 'Vargu $terms, pastaj çfarë?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'Përgjigjja jote $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'Hendekët: $gaps';
  }

  @override
  String get g93NextSequence => 'Vargu tjetër';

  @override
  String get g93GiveUp => 'Dorëzohu';

  @override
  String get g93RightHint => 'Saktë — me ndihmë.';

  @override
  String g93AnswerIs(Object answer) {
    return 'Përgjigjja është $answer.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'Shto $a çdo herë.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'Zbrit $a çdo herë.';
  }

  @override
  String get g93SeqDoubleEach => 'Dyfisho çdo herë.';

  @override
  String get g93SeqTriple => 'Shumëzo me 3 çdo herë.';

  @override
  String get g93SeqTimesTen => 'Shumëzo me 10 çdo herë.';

  @override
  String get g93SeqHalve => 'Përgjysmo çdo herë.';

  @override
  String get g93SeqSquares => 'Katrorë: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'Shto $a, pastaj $b, me radhë.';
  }

  @override
  String get g93SeqEachTwice => 'Çdo numër dy herë, duke u rritur.';

  @override
  String get g93SeqTriangles => 'Numra trekëndorë: shto një më shumë çdo herë.';

  @override
  String get g93SeqCubes => 'Kube: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'Mblidh dy numrat e mëparshëm.';

  @override
  String get g93SeqTimesFour => 'Shumëzo me 4 çdo herë.';

  @override
  String get g93SeqTimesFive => 'Shumëzo me 5 çdo herë.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return 'Shto $a, pastaj $b, pastaj $c: hapi rritet me 1.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return 'Shto $a, pastaj $b, pastaj $c: hapi rritet me $k.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'Katrorët plus $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'Katrorët minus 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'Dyfisho, pastaj shto $a.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'Dyfisho, pastaj zbrit $a.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return 'Shumëzo me 3, pastaj zbrit $a.';
  }

  @override
  String get g93SeqPrimes => 'Numra të thjeshtë.';

  @override
  String get g93SeqOblong =>
      'n × (n + 1): 1 × 2, 2 × 3, 3 × 4, e kështu me radhë.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return 'Shto $a, pastaj $b, pastaj $c: hapi dyfishohet.';
  }

  @override
  String get g93SeqOddSquares => 'Katrorët e numrave tek.';

  @override
  String get g93SeqSquaresDown => 'Katrorë, duke zbritur.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'Shto $a, pastaj zbrit $b, me radhë.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'Dy vargje me radhë: njëri shton $a, tjetri shton $b.';
  }

  @override
  String get g93SeqPowersMinusOne =>
      'Një më pak se 2, 4, 8, 16, e kështu me radhë.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'Dyfisho, pastaj shto $a, me radhë.';
  }

  @override
  String get g93SeqTimesOneMore =>
      'Shumëzo me 2, pastaj 3, pastaj 4, e kështu me radhë.';

  @override
  String get g93SeqAddThreeBefore => 'Mblidh tre numrat e mëparshëm.';

  @override
  String get g93SeqDoubleAddBefore =>
      'Dyfisho numrin e fundit dhe shto atë para tij.';

  @override
  String get g93SeqStepsSquares =>
      'Shto 1, pastaj 4, pastaj 9, pastaj 16: katrorë.';

  @override
  String get g93SeqStepsPrimes =>
      'Shto 2, pastaj 3, pastaj 5, pastaj 7: numra të thjeshtë.';

  @override
  String get g93SeqTetrahedral =>
      'Shto me radhë numrat trekëndorë 1, 3, 6, 10 …';

  @override
  String get g93SeqCubesPlusOne => 'Kubet plus 1.';

  @override
  String get g93SeqCentredSquares =>
      'Shto 4, pastaj 8, pastaj 12: hapi rritet me 4.';

  @override
  String get g93SeqPowersPlusN => '2ⁿ + n: fuqia e dyshit plus pozicioni.';

  @override
  String get g93SeqCollatz =>
      'Përgjysmo numrin çift; tekun shumëzoje me 3 dhe shto 1.';

  @override
  String get g93SeqAddDigits => 'Shtoji numrit shifrat e veta.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'Shkruaj edhe një $a në fund.';
  }

  @override
  String get g93SeqNextDigit => 'Shkruaj shifrën tjetër në fund.';

  @override
  String get g93SeqTimesMinusTwo => 'Shumëzo me −2 çdo herë.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return 'Zbrit $a, pastaj $b, pastaj $c: një më shumë çdo herë.';
  }

  @override
  String get g93SeqDivideThree => 'Pjesëto me 3 çdo herë.';

  @override
  String get g93SeqTimesTwoThree => 'Shumëzo me 2, pastaj me 3, me radhë.';

  @override
  String get g93SeqPrimeSquares => 'Katrorët e numrave të thjeshtë.';

  @override
  String get g93SeqSumBefore =>
      'Çdo numër është shuma e të gjithë numrave para tij.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'Shto $a, pastaj dyfisho, me radhë.';
  }

  @override
  String get commonOpAdd => 'Mbledhje';

  @override
  String get commonOpSubtract => 'Zbritje';

  @override
  String get commonOpMultiply => 'Shumëzim';

  @override
  String get commonOpDivide => 'Pjesëtim';

  @override
  String commonPlace(Object number) {
    return 'Vendos $number';
  }

  @override
  String get commonUsed => 'përdorur';

  @override
  String commonMadeFrom(Object expression) {
    return 'e bërë nga $expression';
  }

  @override
  String get commonRound => 'Raundi';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pikë',
      one: '$count pikë',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'Raundi tjetër';

  @override
  String get commonRight => 'Saktë!';

  @override
  String get commonMinus => 'Minus';

  @override
  String get commonLives => 'Jetë';

  @override
  String get commonOutOfLives => 'S\'ka më jetë';

  @override
  String commonRightCount(Object count) {
    return '$count të sakta';
  }

  @override
  String get commonNewRun => 'Seri e re';

  @override
  String get commonYourPick => 'zgjedhja jote';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekonda',
      one: '$count sekondë',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'Përdor të katër numrat, secilin një herë, me + − × ÷ për të bërë 24.';

  @override
  String get g91Rule1 =>
      'Prek një numër, një veprim, pastaj një numër tjetër: të dy bëhen rezultati, në vendin e të dytit.';

  @override
  String get g91Rule2 =>
      'Vazhdo derisa të mbetet një numër. Nëse është 24, fiton.';

  @override
  String get g91Rule3 => 'Pjesëtimi është i saktë — thyesat si 8/3 ruhen.';

  @override
  String get g91Rule4 => 'Zhbëj e kthen një hap. Çdo ndarje mund të zgjidhet.';

  @override
  String get g91Rule5 =>
      'Zgjidh ndarje radhazi për seri. Ndihma, përgjigjja ose kapërcimi e mbyll serinë.';

  @override
  String get g91Tip1 =>
      'Kërko dy numra që japin 24 — 3 dhe 8, 4 dhe 6, 2 dhe 12 — dhe provo të ndërtosh njërin nga të tjerët.';

  @override
  String get g91Tip2 =>
      'Ndarjet e vështira duan një thyesë gjatë rrugës ose kanë shumë pak zgjidhje.';

  @override
  String get g91DivZero => 'S\'mund të pjesëtohet me zero.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'Kjo jep $value, jo 24 — zhbëj dhe provo sërish.';
  }

  @override
  String get g91NoLonger => 'Nga këta s\'bëhet më 24 — zhbëj.';

  @override
  String g91NextStep(Object step) {
    return 'Hapi tjetër: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression — me ndihmë';
  }

  @override
  String get g91NextDeal => 'Ndarja tjetër';

  @override
  String get g91OneAnswer => 'Një zgjidhje';

  @override
  String get g91TapNumber => 'Prek një numër.';

  @override
  String get g91NowOperation => 'Tani një veprim — ose numër tjetër.';

  @override
  String get g91NowSecond => 'Tani numri i dytë.';

  @override
  String get g91Answer => 'Zgjidhja';

  @override
  String get g92Objective =>
      'Kombino gjashtë numra me + − × ÷ për t\'iu afruar sa më shumë synimit.';

  @override
  String get g92Rule2 =>
      'Çdo hap duhet të japë numër të plotë mbi zero. S\'ka nevojë t\'i përdorësh të gjithë.';

  @override
  String get g92Rule3 =>
      'Godit synimin dhe raundi mbaron. Përndryshe shtyp Gati: llogaritet numri yt më i afërt.';

  @override
  String get g92Rule4 =>
      'Saktë vlen 10, brenda 5 vlen 7, brenda 10 vlen 5. Loja ka pesë raunde; çdo synim arrihet saktësisht.';

  @override
  String get g92Tip1 =>
      'Afrohu te synimi me numrat e mëdhenj, pastaj rregullo dallimin me të vegjlit.';

  @override
  String get g92Tip2 =>
      'Shumëzimi me një numër të vogël dhe shtimi ose zbritja e një tjetri është rruga e zakonshme.';

  @override
  String get g92SubOrder =>
      'Zbrit të voglin nga i madhi — rezultati mbetet mbi zero.';

  @override
  String get g92NotExact => 'Kjo s\'pjesëtohet saktësisht.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'Saktë! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'Më i afërti: $value, $off larg. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'Një mënyrë: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'Raundet: $scores (nga $max)';
  }

  @override
  String get g92Dealing => 'Po ndahet…';

  @override
  String g92TargetLabel(Object target) {
    return 'Synimi $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'Më i afërti deri tani: $value ($off larg).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gati — $count pikë',
      one: 'Gati — $count pikë',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective => 'Gjej atë nga pesë që nuk i përket grupit.';

  @override
  String get g94Rule1 =>
      'Katër kanë diçka të përbashkët — formë, ngjyrë, lloj numri, grup fjalësh. Prek të pestin.';

  @override
  String get g94Rule2 =>
      'Çdo raund ka saktësisht një përgjigje; arsyeja shfaqet pasi zgjedh.';

  @override
  String get g94Rule3 =>
      'Një seri ka 100 raunde me 3 jetë. Zgjedhja e gabuar kushton një jetë.';

  @override
  String get g94Rule4 =>
      'Raundet vështirësohen: format ndryshojnë më shumë, numrat ndjekin rregulla më të holla dhe fjalët vijnë nga grupe më të afërta.';

  @override
  String get g94Tip1 =>
      'Kontrollo çdo veti me radhë: te format, forma, ngjyra, mbushja dhe madhësia.';

  @override
  String get g94Tip2 =>
      'Te numrat, provo çift e tek, shumëfisha, katrorë dhe numra të thjeshtë.';

  @override
  String g94AllRounds(Object count) {
    return 'Të gjitha $count raundet!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'S\'ka më jetë në raundin $round';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return 'Raundi $round nga $total: cili nuk i përket?';
  }

  @override
  String get g94TapOdd => 'Prek atë që s\'përket.';

  @override
  String g94RightReason(Object reason) {
    return 'Saktë! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'Jo ai. $reason';
  }

  @override
  String g94Item(Object number) {
    return 'Elementi $number';
  }

  @override
  String get g94TheOdd => 'ai që s\'përket';

  @override
  String get g95Objective =>
      'Shiko modelin e vizatuar mbi pika, pastaj vizatoje sërish.';

  @override
  String get g95Rule1 => 'Modeli vizatohet vijë pas vije, pastaj fshihet.';

  @override
  String get g95Rule2 =>
      'Vizatoje me një rrëshqitje — ose prek pikat me radhë. Vija që kalon mbi pikë të papërdorur e përfshin atë, si te kyçja e telefonit.';

  @override
  String get g95Rule3 =>
      'Ngri gishtin për kontroll. Modelet nisin me 4 pika dhe rriten me një çdo dy përgjigje të sakta, deri në 9.';

  @override
  String get g95Rule4 =>
      'Ke 3 jetë. Modeli i gabuar kushton një dhe shfaq të saktin.';

  @override
  String get g95Tip1 =>
      'Thuaje formën me vete: “poshtë, anash, lart në diagonale”.';

  @override
  String get g95Tip2 => 'Shiko ku fillon — pika e parë ka rreth.';

  @override
  String get g95Watch => 'Shiko…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tani vizatoje — $count pika.',
      one: 'Tani vizatoje — $count pikë.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return '$drawn nga $total pika.';
  }

  @override
  String get g95NotQuite => 'Jo tamam — modeli i saktë është në jeshile.';

  @override
  String get g95ClearDrawing => 'Fshi vizatimin tim';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modele të sakta',
      one: '$count model i saktë',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return 'model me $count pika';
  }

  @override
  String get g95NextPattern => 'Modeli tjetër';

  @override
  String g95Drawn(Object order) {
    return 'vizatuar $order';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'modeli $order';
  }

  @override
  String get g96Objective =>
      'Gjej mundësinë që është forma e rrotulluar — jo e pasqyruar.';

  @override
  String get g96Rule1 =>
      'Njëra mundësi është forma e rrotulluar çerek, gjysmë ose tre çerekë. Të tjerat janë pasqyrimi ose formë me një katror të zhvendosur.';

  @override
  String g96Rule2(Object seconds) {
    return 'Çdo raund ka $seconds sekonda. Zgjedhja e saktë jep 10 pikë plus një për çdo sekondë të mbetur.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'Një seri ka $rounds raunde; format rriten me kalimin.';
  }

  @override
  String get g96Tip1 => 'Zgjidh një skaj të formës dhe ndiqe përreth.';

  @override
  String get g96Tip2 =>
      'Pasqyrimi s\'mund të përputhet kurrë me rrotullim — shiko në cilën anë është fryrja.';

  @override
  String get g96QuarterCw => 'çerek rrotullimi orar';

  @override
  String get g96HalfTurn => 'gjysmë rrotullimi';

  @override
  String get g96QuarterCcw => 'çerek rrotullimi antiorar';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'Koha mbaroi! Mundësia $option ishte $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'Saktë — $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'Jo ajo. Mundësia $option ishte $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return '$right nga $total të sakta';
  }

  @override
  String g96Shape(Object shape) {
    return 'Forma: $shape';
  }

  @override
  String get g96Which => 'Cila është e rrotulluar, jo pasqyruar?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Koha e mbetur, $count sekonda',
      one: 'Koha e mbetur, $count sekondë',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'Mundësia $number';
  }

  @override
  String get g96TheTurned => 'forma e rrotulluar';

  @override
  String get g97Objective =>
      'Prek emrin e ngjyrës me të cilën është shkruar fjala — jo vetë fjalën.';

  @override
  String get g97Rule1 => 'BLU e shkruar me bojë të kuqe: prek E KUQE.';

  @override
  String get g97Rule2 =>
      'Ndonjëherë fjala përputhet me bojën, ndaj s\'mund ta shmangësh thjesht.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'Ke $seconds sekonda. Çdo gabim kushton $penalty prej tyre dhe mbyll serinë.';
  }

  @override
  String get g97Rule4 =>
      'Në fund shikon efektin tënd Stroop: sa më gjatë të deshën kur fjala dhe boja s\'përputheshin.';

  @override
  String get g97Tip1 => 'Shiko ngjyrën, jo shkronjat — mjegullo pak shikimin.';

  @override
  String get g97Tip2 =>
      'Saktësia ka rëndësi: një gabim kushton më shumë kohë se një përgjigje me kujdes.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes gabime, seria më e mirë $streak.',
      one: '$mistakes gabim, seria më e mirë $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'Fjalët e papërputhura të ngadalësuan me $ms ms';
  }

  @override
  String g97Faster(Object ms) {
    return 'Ishe $ms ms më i shpejtë te fjalët e papërputhura';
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
  String get g97NameInk => 'Thuaj ngjyrën e BOJËS,\njo fjalën.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'Fjala $word, ngjyra e bojës: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'Saktë — seria $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'Gabim — −${penalty}s';
  }

  @override
  String get g98Objective => 'Prek sapo paneli të bëhet jeshil.';

  @override
  String get g98Rule1 =>
      'Prek panelin për të nisur. Prit ndërsa është i errët — pritja është e rastit.';

  @override
  String get g98Rule2 => 'Kur bëhet jeshil, prek sa më shpejt.';

  @override
  String g98Rule3(Object ms) {
    return 'Prekja para jeshiles ose brenda $ms ms (më shpejt se reagimi i kujtdo, pra hamendje) është nisje e gabuar: raundi përsëritet.';
  }

  @override
  String get g98Rule4 => 'Dhjetë raunde; rezultati është mesatarja.';

  @override
  String get g98Tip1 => 'Mbaje gishtin pak mbi panel.';

  @override
  String get g98Tip2 => 'Shiko panelin, jo gishtin.';

  @override
  String get g98TapToStart => 'Prek për të nisur';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count raunde',
      one: '$count raund',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'PREK!';

  @override
  String get g98WaitGreen => 'Prit jeshilen…';

  @override
  String g98RoundOf(Object round, Object total) {
    return 'Raundi $round nga $total';
  }

  @override
  String get g98TooSoon => 'Tepër herët!';

  @override
  String g98TryAgain(Object round) {
    return 'Prek për të provuar sërish raundin $round';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms ms';
  }

  @override
  String g98TapForRound(Object round) {
    return 'Prek për raundin $round';
  }

  @override
  String g98AverageOf(Object count) {
    return 'Mesatarja e $count';
  }

  @override
  String get g98AvgMs => 'Mes. ms';

  @override
  String get g98BestMs => 'Rekord ms';

  @override
  String g98AverageMs(Object ms) {
    return 'Mesatarja $ms ms';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'Më i shpejti $fastest ms, më i ngadalti $slowest ms';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nisje të gabuara',
      one: '$count nisje e gabuar',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective => 'Rrokullis topin te synimi pa rënë në vrimë.';

  @override
  String get g100Rule1 =>
      'Rrëshqit, përdor shigjetat ose tastet e shigjetave për të anuar fushën. Topi rrokulliset derisa ta ndalë muri.';

  @override
  String get g100Rule2 =>
      'Kur kalon mbi synim, topi bie brenda: niveli u kalua.';

  @override
  String get g100Rule3 =>
      'Kur kalon mbi vrimë, bie edhe aty — dhe kthehet në fillim.';

  @override
  String g100Rule4(Object levels) {
    return 'Çdo nivel tregon par, minimumin e lëvizjeve. Kalo një nivel për të hapur tjetrin; janë $levels.';
  }

  @override
  String get g100Tip1 =>
      'Mendo mbrapsht: cilat mure mund ta ndalin topin në vijë me synimin?';

  @override
  String get g100Tip2 =>
      'Ndihma tregon lëvizjen e parë të rrugës më të shkurtër nga ku është topi.';

  @override
  String get g100IntoHole => 'Në vrimë — kthim në fillim.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Niveli $level me $moves lëvizje',
      one: 'Niveli $level me $moves lëvizje',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'Ky është par!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'Niveli $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vrima',
      one: '$count vrimë',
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
    return 'Topi në rreshtin $ballRow, kolonën $ballCol; synimi në rreshtin $goalRow, kolonën $goalCol';
  }

  @override
  String g100Try(Object direction) {
    return 'Provo $direction.';
  }

  @override
  String get g100Swipe => 'Rrëshqit për të anuar fushën.';

  @override
  String g100Tilt(Object direction) {
    return 'Ano $direction';
  }

  @override
  String get g94OthersCircles => 'Të tjerët janë të gjithë rrathë.';

  @override
  String get g94OthersTriangles => 'Të tjerët janë të gjithë trekëndësha.';

  @override
  String get g94OthersSquares => 'Të tjerët janë të gjithë katrorë.';

  @override
  String get g94OthersPentagons => 'Të tjerët janë të gjithë pesëkëndësha.';

  @override
  String get g94OthersStars => 'Të tjerët janë të gjithë yje.';

  @override
  String get g94OthersBlue => 'Të tjerët janë të gjithë blu.';

  @override
  String get g94OthersAmber => 'Të tjerët janë ngjyrë qelibari.';

  @override
  String get g94OthersGreen => 'Të tjerët janë të gjithë jeshilë.';

  @override
  String get g94OthersRed => 'Të tjerët janë të gjithë të kuq.';

  @override
  String get g94OthersSolid => 'Të tjerët janë të mbushur.';

  @override
  String get g94OthersOutlined => 'Të tjerët janë vetëm me kontur.';

  @override
  String get g94OthersLarge => 'Të tjerët janë të mëdhenj.';

  @override
  String get g94OthersSmall => 'Të tjerët janë të vegjël.';

  @override
  String get g94OthersEven => 'Të tjerët janë numra çift.';

  @override
  String get g94OthersOdd => 'Të tjerët janë numra tek.';

  @override
  String g94OthersMultiple(Object n) {
    return 'Të tjerët janë shumëfisha të $n.';
  }

  @override
  String get g94OthersTwoDigit => 'Të tjerët janë të gjithë numra dyshifrorë.';

  @override
  String get g94OthersSquareNumbers =>
      'Të tjerët janë të gjithë katrorë numrash.';

  @override
  String get g94OthersPrime => 'Të tjerët janë të gjithë numra të thjeshtë.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'Te të tjerët shuma e shifrave është $n.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'Të tjerat janë fruta — $word nuk është.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'Të tjerat janë perime — $word nuk është.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'Të tjerat janë ngjyra — $word nuk është.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'Të tjerët janë gjitarë — $word nuk është.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'Të tjerët janë zogj — $word nuk është.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'Të tjerët janë peshq — $word nuk është.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'Të tjerët janë planetë — $word nuk është.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'Të tjerët janë metale — $word nuk është.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'Të tjerat janë vegla muzikore — $word nuk është.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'Të tjerat janë ditë të javës — $word nuk është.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'Të tjerët janë muaj — $word nuk është.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'Të tjerat janë pjesë të trupit — $word nuk është.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'Të tjerat janë mobilie — $word nuk është.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'Të tjerat janë vegla pune — $word nuk është.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'Të tjerat janë mjete transporti — $word nuk është.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'Të tjerat janë pemë — $word nuk është.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'Të tjerat janë sporte — $word nuk është.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'Të tjerat janë dukuri moti — $word nuk është.';
  }

  @override
  String g94ShapeDescription(
    Object size,
    Object fill,
    Object colour,
    Object shape,
  ) {
    return '$shape $size $colour $fill';
  }

  @override
  String get g94Circle => 'rreth';

  @override
  String get g94Triangle => 'trekëndësh';

  @override
  String get g94Square => 'katror';

  @override
  String get g94Pentagon => 'pesëkëndësh';

  @override
  String get g94Star => 'yll';

  @override
  String get g94DescBlue => 'blu';

  @override
  String get g94DescAmber => 'qelibar';

  @override
  String get g94DescGreen => 'jeshil';

  @override
  String get g94DescRed => 'i kuq';

  @override
  String get g94DescSolid => 'i mbushur';

  @override
  String get g94DescOutlined => 'vetëm kontur';

  @override
  String get g94DescLarge => 'i madh';

  @override
  String get g94DescSmall => 'i vogël';

  @override
  String get g99Objective =>
      'Çdo shkronjë e një proverbi anglisht është ndërruar me një tjetër. Gjej cila është cila.';

  @override
  String get g99Rule1 =>
      'Çdo shkronjë qëndron për një tjetër, njësoj kudo, dhe kurrë për veten.';

  @override
  String get g99Rule2 =>
      'Prek një shkronjë në enigmë, pastaj shkronjën që mendon se përfaqëson. Të gjitha kopjet ndryshojnë bashkë.';

  @override
  String get g99Rule3 =>
      'Shkronjat jeshile janë të dhëna dhe nuk ndryshojnë. Shkronja e përdorur dy herë bëhet e kuqe.';

  @override
  String get g99Rule4 => 'Zgjidhe pa ndihma për të vendosur rekord kohe.';

  @override
  String get g99Tip1 =>
      'Fjalët me një shkronjë janë A ose I. THE është fjala më e shpeshtë me tri shkronja.';

  @override
  String get g99Tip2 =>
      'Shkronja që shfaqet më shpesh është zakonisht E, T ose A.';

  @override
  String get g99ClearLetters => 'Fshi shkronjat e mia';

  @override
  String g99CrackedIn(Object time) {
    return 'U zbërthye për $time';
  }

  @override
  String get g99NewCipher => 'Shifër e re';

  @override
  String get g99AllPlacedWrong =>
      'Çdo shkronjë është vendosur, por disa janë gabim.';

  @override
  String get g99RedTwice => 'Shkronja e kuqe përdoret për dy të ndryshme.';

  @override
  String get g99TapLetter => 'Prek një shkronjë në enigmë.';

  @override
  String g99PickFor(Object letter) {
    return 'Tani zgjidh çfarë përfaqëson $letter.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'Shifra $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'lexohet $letter';
  }

  @override
  String get g99Unknown => 'e panjohur';

  @override
  String get g99Clue => 'e dhënë';

  @override
  String get g99UsedTwice => 'përdorur dy herë';

  @override
  String get g21Objective =>
      'Mbush çdo katror të bardhë që përgjigjet horizontale e vertikale të përputhen me përkufizimet.';

  @override
  String get g21Rule1 =>
      'Prek një katror për ta zgjedhur; preke sërish për të kaluar horizontal/vertikal.';

  @override
  String get g21Rule2 => 'Shkruaj me tastierën poshtë.';

  @override
  String get g21Rule3 => 'Përkufizimi i theksuar është ai që po zgjidh.';

  @override
  String get g21Rule4 => 'Kontrolli shënon me të kuqe shkronjat e gabuara.';

  @override
  String get g21Tip1 =>
      'Fillo me përgjigjet për të cilat je i sigurt; kryqëzimet bëjnë pjesën tjetër.';

  @override
  String get g21Tip2 =>
      'Një shkronjë e kryqëzuar e sigurt përjashton shumicën e mundësive.';

  @override
  String get g21ChoosePuzzle => 'Zgjidh enigmën';

  @override
  String get g21CheckLetters => 'Kontrollo shkronjat';

  @override
  String get g21RevealAnswer => 'Zbulo këtë përgjigje';

  @override
  String g21PuzzleComplete(Object name) {
    return '“$name” u plotësua';
  }

  @override
  String get g21Across => 'Horizontal';

  @override
  String get g21Down => 'Vertikal';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction — $clue';
  }

  @override
  String get g21Blocked => 'bllokuar';

  @override
  String g21ClueNumber(Object number) {
    return 'përkufizimi $number';
  }

  @override
  String get g21Wrong => 'gabim';

  @override
  String g21Key(Object letter) {
    return 'Tasti $letter';
  }

  @override
  String get settingsRate => 'Vlerëso Gamez';

  @override
  String get settingsRateSubtitle => 'Lër një vlerësim ose koment në dyqan.';

  @override
  String get storeCouldNotOpen => 'Faqja e dyqanit nuk u hap tani.';

  @override
  String get updateTitle => 'Ka përditësim';

  @override
  String get updateBody =>
      'Doli një version i ri i Gamez. Rezultatet dhe përparimi mbeten siç janë.';

  @override
  String get updateNow => 'Përditëso tani';

  @override
  String get updateLater => 'Më vonë';

  @override
  String get updateRequiredTitle => 'Duhet përditësim';

  @override
  String get updateRequiredBody =>
      'Ky version i Gamez nuk mbështetet më. Përditësoje për të vazhduar lojën. Rezultatet dhe përparimi mbeten siç janë.';
}
