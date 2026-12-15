// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Gamez';

  @override
  String get homeTagline =>
      '100 Logikspiele. Such dir eins aus und knack deinen Rekord!';

  @override
  String get homeSearchHint => 'Spiele suchen…';

  @override
  String get homeNoResults => 'Keine Spiele gefunden.';

  @override
  String get homeCategoryAll => 'Alle';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsSectionLook => 'Aussehen';

  @override
  String get settingsColors => 'Farben';

  @override
  String get paletteNamePow => 'Pow';

  @override
  String get paletteNameJungle => 'Dschungel';

  @override
  String get paletteNamePopArt => 'Pop-Art';

  @override
  String get settingsTheme => 'Design';

  @override
  String get settingsThemeLight => 'Hell';

  @override
  String get settingsThemeDark => 'Dunkel';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsTextSize => 'Textgröße';

  @override
  String get settingsTextSizeStandard => 'Standard';

  @override
  String get settingsTextSizeLarge => 'Groß';

  @override
  String get settingsTextSizeLarger => 'Größer';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsLanguageDevice => 'Gerätesprache';

  @override
  String get settingsSectionSound => 'Ton & Vibration';

  @override
  String get settingsSounds => 'Töne';

  @override
  String get settingsSoundsSubtitle =>
      'Comic-Soundeffekte bei Zügen, Siegen und Fehlern.';

  @override
  String get settingsVibration => 'Vibration';

  @override
  String get settingsVibrationSubtitle =>
      'Ein leichtes Summen bei Zügen, Siegen und Fehlern.';

  @override
  String get settingsMotion => 'Bewegung';

  @override
  String get settingsMotionOff =>
      'Animationen sind aus, wie in der Einstellung „Bewegung reduzieren“ deines Geräts.';

  @override
  String get settingsMotionOn =>
      'Spiele sind animiert. Aktiviere „Bewegung reduzieren“ in den Geräteeinstellungen, um Animationen auszuschalten.';

  @override
  String get settingsSectionSupport => 'Hilfe & Info';

  @override
  String get settingsAbout => 'Über';

  @override
  String get settingsLicenses => 'Lizenzen';

  @override
  String get settingsAboutBlurb => '100 Logikspiele, gezeichnet wie ein Comic.';

  @override
  String get feedbackProblemTitle => 'Problem melden';

  @override
  String get feedbackIdeaTitle => 'Funktion vorschlagen';

  @override
  String get feedbackOtherTitle => 'Feedback senden';

  @override
  String get feedbackProblemSubtitle =>
      'Etwas ist kaputt, falsch oder verwirrend';

  @override
  String get feedbackIdeaSubtitle =>
      'Eine Idee, die Gamez noch mehr Spaß macht';

  @override
  String get feedbackOtherSubtitle => 'Alles andere, was du uns sagen möchtest';

  @override
  String get feedbackProblemChip => 'Problem';

  @override
  String get feedbackIdeaChip => 'Idee';

  @override
  String get feedbackOtherChip => 'Feedback';

  @override
  String get feedbackCouldNotOpen =>
      'Die Website ließ sich nicht öffnen. Kopiere deine Nachricht und füge sie stattdessen auf ikompoz.com/contact ein.';

  @override
  String get feedbackCopiedPasteIt =>
      'Kopiert. Füge es auf ikompoz.com/contact ein.';

  @override
  String get feedbackCopyMessage => 'Nachricht kopieren';

  @override
  String get feedbackContinue => 'Weiter auf ikompoz.com';

  @override
  String get feedbackProblemIntro =>
      'Erzähl uns, was schiefgelaufen ist. Wir lesen jede Meldung, und eine klare Beschreibung bringt die Lösung schneller.';

  @override
  String get feedbackIdeaIntro =>
      'Was würde Gamez für dich besser machen? Wir lesen jede Idee, ob neues Spiel, neues Level oder kleine Änderung.';

  @override
  String get feedbackOtherIntro =>
      'Etwas, das dir gefällt, etwas, das dir nicht gefällt, etwas, das du anders haben möchtest. Wir lesen jede Nachricht.';

  @override
  String get feedbackProblemHint =>
      'Welches Spiel hast du gespielt, was ist passiert und was hast du erwartet?';

  @override
  String get feedbackIdeaHint =>
      'Was würdest du gern spielen oder tun, was heute noch nicht geht?';

  @override
  String get feedbackOtherHint => 'Deine Nachricht';

  @override
  String feedbackMinLength(int count) {
    return 'Schreib mindestens $count Zeichen.';
  }

  @override
  String get feedbackPrivacyNote =>
      'Deine Nachricht öffnet sich auf unserer Website, wo du Namen und E-Mail-Adresse angibst, damit wir antworten können. Bitte schreib keine persönlichen Daten in die Nachricht selbst.';

  @override
  String get feedbackIncludeDetails => 'Technische Details mitsenden';

  @override
  String get feedbackIncludeDetailsSubtitle =>
      'Hilft uns, die Ursache schneller zu finden. Nichts davon identifiziert dich.';

  @override
  String get feedbackHideDetails => 'Details ausblenden';

  @override
  String get feedbackSeeDetails => 'Ansehen, was gesendet wird';

  @override
  String get feedbackProblemThanks =>
      'Deine Meldung ist auf unserer Website eingetragen. Gib dort Namen und E-Mail ein und tippe auf Senden. Wir lesen jede und beheben, was wir können, so schnell wie möglich.';

  @override
  String get feedbackIdeaThanks =>
      'Deine Idee ist auf unserer Website eingetragen. Gib dort Namen und E-Mail ein und tippe auf Senden. Jeder Vorschlag wird gelesen und bei der Planung berücksichtigt.';

  @override
  String get feedbackOtherThanks =>
      'Deine Nachricht ist auf unserer Website eingetragen. Gib dort Namen und E-Mail ein und tippe auf Senden – wir lesen jede.';

  @override
  String get feedbackAlmostThere => 'Fast geschafft';

  @override
  String get feedbackYourReference => 'Deine Referenz';

  @override
  String get feedbackReferenceNote =>
      'Sie steht im Betreff. Gib sie an, wenn du uns zu dieser Nachricht schreibst.';

  @override
  String get commonCopy => 'Kopieren';

  @override
  String get commonCopied => 'Kopiert';

  @override
  String get commonDone => 'Fertig';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonNewGame => 'Neues Spiel';

  @override
  String get gameRestartTitle => 'Neues Spiel starten?';

  @override
  String get gameRestartBody => 'Dein aktueller Fortschritt geht verloren.';

  @override
  String get gameHowToPlay => 'So wird gespielt';

  @override
  String get gameNewGameTooltip => 'Neues Spiel';

  @override
  String get gameNewPersonalBest => 'Neuer persönlicher Rekord!';

  @override
  String get howToPlayObjective => 'Ziel';

  @override
  String get howToPlayTips => 'Tipps';

  @override
  String get game01Name => '2048';

  @override
  String get game02Name => 'Sudoku';

  @override
  String get game03Name => 'Minensuche';

  @override
  String get game04Name => 'Schlange';

  @override
  String get game05Name => 'Tetris';

  @override
  String get game06Name => '15-Puzzle';

  @override
  String get game07Name => 'Vier in einer Reihe';

  @override
  String get game08Name => 'Nonogramm';

  @override
  String get game09Name => 'Wordle';

  @override
  String get game10Name => 'Lichter aus';

  @override
  String get game11Name => 'Mastermind';

  @override
  String get game12Name => 'Farbflut';

  @override
  String get game13Name => 'Farbflüsse';

  @override
  String get game14Name => 'Sokoban';

  @override
  String get game15Name => 'Rohre';

  @override
  String get game16Name => 'Simon sagt';

  @override
  String get game17Name => 'Paare finden';

  @override
  String get game18Name => 'Schiffe versenken';

  @override
  String get game19Name => 'Galgenmännchen';

  @override
  String get game20Name => 'Wortsuche';

  @override
  String get game21Name => 'Mini-Kreuzworträtsel';

  @override
  String get game22Name => '8-Puzzle';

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
  String get game28Name => 'Zelte';

  @override
  String get game29Name => 'Nonogramm-Schnitte';

  @override
  String get game30Name => 'KenKen';

  @override
  String get game31Name => 'Buchstabenrechnen';

  @override
  String get game32Name => 'Magisches Quadrat';

  @override
  String get game33Name => 'Logikgatter';

  @override
  String get game34Name => 'Nim';

  @override
  String get game35Name => 'Käsekästchen';

  @override
  String get game36Name => 'Tic-Tac-Toe';

  @override
  String get game37Name => 'Gomoku';

  @override
  String get game38Name => 'Reversi';

  @override
  String get game39Name => 'Schachaufgaben';

  @override
  String get game40Name => 'Dame';

  @override
  String get game41Name => 'Mahjong-Solitär';

  @override
  String get game42Name => 'Klondike-Solitär';

  @override
  String get game43Name => 'FreeCell';

  @override
  String get game44Name => 'Spider-Solitär';

  @override
  String get game45Name => 'Mancala';

  @override
  String get game46Name => 'Türme von Hanoi';

  @override
  String get game47Name => 'Labyrinth';

  @override
  String get game48Name => 'Kürzester Weg';

  @override
  String get game49Name => 'Brücken';

  @override
  String get game50Name => 'Binärrätsel';

  @override
  String get game51Name => 'Einsteinrätsel';

  @override
  String get game52Name => 'Sternenschlacht';

  @override
  String get game53Name => 'Thermometer';

  @override
  String get game54Name => 'Binairo';

  @override
  String get game55Name => 'Wolkenkratzer';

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
  String get game61Name => 'Galaxien';

  @override
  String get game62Name => 'Yin-Yang';

  @override
  String get game63Name => 'Dominosa';

  @override
  String get game64Name => 'Masyu';

  @override
  String get game65Name => 'Bach';

  @override
  String get game66Name => 'Mochikoro';

  @override
  String get game67Name => 'Shakashaka';

  @override
  String get game68Name => 'Blockpuzzle';

  @override
  String get game69Name => 'Tangram';

  @override
  String get game70Name => 'Pentomino-Puzzle';

  @override
  String get game71Name => 'Farben sortieren';

  @override
  String get game72Name => 'Wasser sortieren';

  @override
  String get game73Name => 'Bälle sortieren';

  @override
  String get game74Name => 'Steckhalma';

  @override
  String get game75Name => 'Hi-Q';

  @override
  String get game76Name => 'Stoßzeit';

  @override
  String get game77Name => 'Befrei mich';

  @override
  String get game78Name => 'Parkplatz-Chaos';

  @override
  String get game79Name => 'Logik-Puzzle';

  @override
  String get game80Name => 'Spiegellabyrinth';

  @override
  String get game81Name => 'Laserbox';

  @override
  String get game82Name => 'Zahlenkreuz';

  @override
  String get game83Name => 'Puzzle-Sudoku';

  @override
  String get game84Name => 'Pfeil-Sudoku';

  @override
  String get game85Name => 'Killer-Sudoku';

  @override
  String get game86Name => 'N-Damen';

  @override
  String get game87Name => 'Springerproblem';

  @override
  String get game88Name => 'Landkarte färben';

  @override
  String get game89Name => 'Euler-Weg';

  @override
  String get game90Name => 'Dreier';

  @override
  String get game91Name => '24-Spiel';

  @override
  String get game92Name => 'Zielzahl';

  @override
  String get game93Name => 'Folgen raten';

  @override
  String get game94Name => 'Was passt nicht?';

  @override
  String get game95Name => 'Entsperrmuster';

  @override
  String get game96Name => 'Mentale Rotation';

  @override
  String get game97Name => 'Stroop-Challenge';

  @override
  String get game98Name => 'Reaktionszeit';

  @override
  String get game99Name => 'Geheimschrift knacken';

  @override
  String get game100Name => 'Rutschlabyrinth';

  @override
  String get categoryArcade => 'Arcade';

  @override
  String get categoryCard => 'Karten';

  @override
  String get categoryChess => 'Schach';

  @override
  String get categoryCognitive => 'Kognition';

  @override
  String get categoryDeduction => 'Deduktion';

  @override
  String get categoryFitting => 'Einpassen';

  @override
  String get categoryGraph => 'Graphen';

  @override
  String get categoryJumping => 'Springen';

  @override
  String get categoryLogic => 'Logik';

  @override
  String get categoryMatching => 'Paare';

  @override
  String get categoryMath => 'Mathe';

  @override
  String get categoryMemory => 'Gedächtnis';

  @override
  String get categoryNavigation => 'Navigation';

  @override
  String get categoryNumber => 'Zahlen';

  @override
  String get categoryOptics => 'Optik';

  @override
  String get categoryPath => 'Wege';

  @override
  String get categoryPattern => 'Muster';

  @override
  String get categoryPuzzle => 'Rätsel';

  @override
  String get categoryRotation => 'Drehen';

  @override
  String get categorySliding => 'Schieben';

  @override
  String get categorySorting => 'Sortieren';

  @override
  String get categorySpatial => 'Räumlich';

  @override
  String get categoryStrategy => 'Strategie';

  @override
  String get categoryToggle => 'Schalter';

  @override
  String get categoryTwoPlayer => 'Zwei Spieler';

  @override
  String get categoryWord => 'Wörter';

  @override
  String get game01Description => 'Verbinde Kacheln bis zur 2048.';

  @override
  String get game02Description =>
      'Trage 1–9 ohne Wiederholung in Zeile, Spalte und Block ein.';

  @override
  String get game03Description => 'Decke Felder auf und markiere Minen.';

  @override
  String get game04Description =>
      'Fressen, wachsen, nicht in dich selbst beißen.';

  @override
  String get game05Description => 'Staple fallende Teile und räume Reihen ab.';

  @override
  String get game06Description =>
      'Schiebe die Steine 1–15 in die richtige Reihenfolge.';

  @override
  String get game07Description => 'Wirf Steine ein und bilde eine Viererreihe.';

  @override
  String get game08Description =>
      'Fülle Felder nach den Zahlen an Zeilen und Spalten.';

  @override
  String get game09Description =>
      'Errate das Wort mit 5 Buchstaben in 6 Versuchen.';

  @override
  String get game10Description => 'Schalte die Lichter, bis alle aus sind.';

  @override
  String get game11Description => 'Knacke den geheimen Code aus 4 Farben.';

  @override
  String get game12Description => 'Erobere das ganze Feld durch Farbwahl.';

  @override
  String get game13Description =>
      'Verbinde gleichfarbige Punkte und fülle alle Felder.';

  @override
  String get game14Description => 'Schiebe die Kisten auf die Zielfelder.';

  @override
  String get game15Description =>
      'Drehe die Rohrstücke, bis Quelle und Abfluss verbunden sind.';

  @override
  String get game16Description => 'Wiederhole eine immer längere Farbfolge.';

  @override
  String get game17Description => 'Decke Karten auf und finde die Paare.';

  @override
  String get game18Description => 'Versenke die feindliche Flotte.';

  @override
  String get game19Description =>
      'Errate das Wort, bevor das Galgenmännchen fertig ist.';

  @override
  String get game20Description =>
      'Finde versteckte Wörter im Buchstabengitter.';

  @override
  String get game21Description => 'Löse ein 5×5-Kreuzworträtsel.';

  @override
  String get game22Description =>
      'Schiebe 8 Steine in die richtige Reihenfolge.';

  @override
  String get game23Description =>
      'Setze Ziffern so, dass jede Reihe ihre Summe ergibt.';

  @override
  String get game24Description =>
      'Schwärze Felder, bis keine Zahl doppelt ist.';

  @override
  String get game25Description => 'Teile das Gitter in Inseln und Meer.';

  @override
  String get game26Description =>
      'Zeichne eine einzige geschlossene Schleife passend zu den Zahlen.';

  @override
  String get game27Description =>
      'Setze Lampen, bis jedes weiße Feld beleuchtet ist.';

  @override
  String get game28Description =>
      'Stelle Zelte neben Bäume, ohne dass sie sich berühren.';

  @override
  String get game29Description =>
      'Setze eine Form aus 3 Streifenrätseln zusammen.';

  @override
  String get game30Description =>
      'Fülle das Gitter passend zur Rechnung jedes Käfigs.';

  @override
  String get game31Description =>
      'Finde heraus, welche Ziffer jeder Buchstabe ist.';

  @override
  String get game32Description =>
      'Ordne die Zahlen so, dass jede Linie dieselbe Summe hat.';

  @override
  String get game33Description =>
      'Verfolge Bits durch AND-, OR- und NOT-Gatter.';

  @override
  String get game34Description => 'Nimm geschickt Steine weg, um zu gewinnen.';

  @override
  String get game35Description => 'Schließe Kästchen, um Punkte zu holen.';

  @override
  String get game36Description => 'Bilde eine Dreierreihe.';

  @override
  String get game37Description =>
      'Wer zuerst 5 in einer Reihe hat, gewinnt – auf 15×15.';

  @override
  String get game38Description =>
      'Drehe gegnerische Steine und beherrsche das Brett.';

  @override
  String get game39Description => 'Löse Matt-in-1- und Matt-in-2-Aufgaben.';

  @override
  String get game40Description => 'Schlage alle gegnerischen Steine.';

  @override
  String get game41Description => 'Entferne freie, gleiche Steinpaare.';

  @override
  String get game42Description =>
      'Baue vier Ablagen nach Farbe vom Ass bis zum König.';

  @override
  String get game43Description =>
      'Räume alle Karten mit vier freien Zellen ab.';

  @override
  String get game44Description =>
      'Bilde vollständige Folgen einer Farbe und lege sie ab.';

  @override
  String get game45Description => 'Säe Steine aus und fülle dein Lager.';

  @override
  String get game46Description =>
      'Versetze den Scheibenturm auf einen anderen Stab.';

  @override
  String get game47Description =>
      'Finde den Weg durch ein zufällig erzeugtes Labyrinth.';

  @override
  String get game48Description =>
      'Sieh zu, wie BFS und A* den kürzesten Weg finden.';

  @override
  String get game49Description =>
      'Verbinde Inseln mit der richtigen Zahl an Brücken.';

  @override
  String get game50Description =>
      'Fülle Nullen und Einsen – ausgeglichen und ohne Doppel.';

  @override
  String get game51Description =>
      'Finde anhand der Hinweise heraus, wem der Fisch gehört.';

  @override
  String get game52Description =>
      'Setze 2 Sterne pro Zeile, Spalte und Gebiet.';

  @override
  String get game53Description =>
      'Fülle Thermometer passend zu den Zahlen an Zeilen und Spalten.';

  @override
  String get game54Description =>
      'Binärrätsel auf 6×6 mit Gleichgewichtsregeln.';

  @override
  String get game55Description =>
      'Setze Höhen passend zu den sichtbaren Gebäuden am Rand.';

  @override
  String get game56Description =>
      'Fülle Ziffern passend zu den Größer-kleiner-Zeichen.';

  @override
  String get game57Description =>
      'Setze aufeinanderfolgende Zahlen nebeneinander, auch diagonal.';

  @override
  String get game58Description =>
      'Setze aufeinanderfolgende Zahlen waagrecht oder senkrecht nebeneinander.';

  @override
  String get game59Description => 'Käfig-Rechnungen ohne doppelte Ziffern.';

  @override
  String get game60Description =>
      'Fülle Gebiete mit 1–N, gleiche Ziffern nie nebeneinander.';

  @override
  String get game61Description =>
      'Bilde drehsymmetrische Gebiete um die Punkte.';

  @override
  String get game62Description =>
      'Färbe Felder schwarz oder weiß; jede Farbe bleibt zusammenhängend.';

  @override
  String get game63Description => 'Finde heraus, wie die Dominosteine liegen.';

  @override
  String get game64Description =>
      'Zeichne eine Schleife nach den Regeln der weißen und schwarzen Kreise.';

  @override
  String get game65Description =>
      'Schwärze Felder, damit Wasser fließt; die Eckzahlen geben vor, wie viele.';

  @override
  String get game66Description =>
      'Bilde rechteckige Inseln mit je einer Größenzahl.';

  @override
  String get game67Description =>
      'Setze Dreiecke so, dass weiße Rechtecke entstehen.';

  @override
  String get game68Description =>
      'Ziehe Blöcke auf das 10×10-Feld und fülle Reihen.';

  @override
  String get game69Description =>
      'Lege die 7 Teile so, dass sie eine Silhouette füllen.';

  @override
  String get game70Description => 'Packe alle 12 Pentominos in ein Rechteck.';

  @override
  String get game71Description =>
      'Gieße um, bis jedes Röhrchen nur eine Farbe hat.';

  @override
  String get game72Description =>
      'Sortiere Röhrchen mit 4 Schichten farbiger Flüssigkeit.';

  @override
  String get game73Description =>
      'Verschiebe Bälle, bis jedes Röhrchen eine Farbe hat.';

  @override
  String get game74Description =>
      'Überspringe Stifte, bis nur einer in der Mitte bleibt.';

  @override
  String get game75Description =>
      'Steckhalma-Variante auf rautenförmigem Brett.';

  @override
  String get game76Description =>
      'Schiebe Autos, um das rote Auto aus dem Stau zu holen.';

  @override
  String get game77Description =>
      'Schiebe Blöcke, bis das Ausgangsteil frei ist.';

  @override
  String get game78Description => 'Fahre die Autos aus dem Parkplatz.';

  @override
  String get game79Description =>
      'Drehe die Teile, bis alle Kanten zusammenpassen.';

  @override
  String get game80Description =>
      'Setze Spiegel, um den Laser auf die Ziele zu lenken.';

  @override
  String get game81Description =>
      'Schließe aus Ein- und Austritt des Lasers auf versteckte Spiegel.';

  @override
  String get game82Description =>
      'Streiche Zahlen, bis Zeilen und Spalten ohne Doppel ihre Summe ergeben.';

  @override
  String get game83Description => 'Sudoku mit unregelmäßig geformten Gebieten.';

  @override
  String get game84Description =>
      'Sudoku, bei dem die Ziffern eines Pfeils seinen Kreis ergeben.';

  @override
  String get game85Description => 'Sudoku mit Summen in Käfigen.';

  @override
  String get game86Description =>
      'Stelle N Damen so, dass keine eine andere schlägt.';

  @override
  String get game87Description =>
      'Besuche mit dem Springer jedes Feld genau einmal.';

  @override
  String get game88Description =>
      'Färbe eine Karte mit 4 Farben, Nachbarn nie gleich.';

  @override
  String get game89Description =>
      'Fahre alle Linien genau einmal nach, ohne abzusetzen.';

  @override
  String get game90Description =>
      'Finde 3 Karten, deren Merkmale jeweils alle gleich oder alle verschieden sind.';

  @override
  String get game91Description =>
      'Bilde aus 4 Zahlen mit Grundrechenarten die 24.';

  @override
  String get game92Description =>
      'Kombiniere 6 Zahlen zu einer dreistelligen Zielzahl.';

  @override
  String get game93Description => 'Errate die nächste Zahl einer Folge.';

  @override
  String get game94Description => 'Tippe auf das, was nicht dazugehört.';

  @override
  String get game95Description =>
      'Merke dir ein Muster im Punktraster und zeichne es nach.';

  @override
  String get game96Description => 'Erkenne die richtig gedrehte Form.';

  @override
  String get game97Description =>
      'Tippe die Schriftfarbe an, nicht das, was das Wort sagt.';

  @override
  String get game98Description =>
      'Tippe so schnell wie möglich auf das Aufblinken.';

  @override
  String get game99Description => 'Entschlüssle Sätze in Geheimschrift.';

  @override
  String get game100Description =>
      'Rolle mit Wischgesten eine Kugel durchs Labyrinth.';

  @override
  String get commonScore => 'Punkte';

  @override
  String get commonBest => 'Rekord';

  @override
  String get commonKeepPlaying => 'Weiterspielen';

  @override
  String get commonNoMovesLeft => 'Keine Züge mehr';

  @override
  String commonFinalScore(Object score) {
    return 'Endstand: $score';
  }

  @override
  String get commonBoardSize => 'Spielfeldgröße';

  @override
  String get commonDifficulty => 'Schwierigkeit';

  @override
  String get commonEasy => 'Leicht';

  @override
  String get commonMedium => 'Mittel';

  @override
  String get commonHard => 'Schwer';

  @override
  String get commonTime => 'Zeit';

  @override
  String get commonMoves => 'Züge';

  @override
  String get commonLevel => 'Level';

  @override
  String get commonPause => 'Pause';

  @override
  String get commonPlay => 'Spielen';

  @override
  String get commonStart => 'Start';

  @override
  String get commonGameOver => 'Spiel vorbei';

  @override
  String get commonYouWin => 'Du hast gewonnen!';

  @override
  String get commonDrawBoardFull => 'Unentschieden – das Brett ist voll';

  @override
  String commonCellAt(Object col, Object row) {
    return 'Zeile $row, Spalte $col';
  }

  @override
  String commonCellState(Object cell, Object state) {
    return '$cell, $state';
  }

  @override
  String get commonEmpty => 'leer';

  @override
  String commonSolvedInTime(Object time) {
    return 'Gelöst in $time';
  }

  @override
  String commonSolvedInMoves(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gelöst in $count Zügen',
      one: 'Gelöst in $count Zug',
    );
    return '$_temp0';
  }

  @override
  String get commonShowHint => 'Tipp anzeigen';

  @override
  String get commonRetryPuzzle => 'Dieses Rätsel neu versuchen';

  @override
  String get commonErase => 'Löschen';

  @override
  String get commonDelete => 'Löschen';

  @override
  String get commonYou => 'Du';

  @override
  String get commonAi => 'KI';

  @override
  String get commonAiDifficulty => 'KI-Stärke';

  @override
  String get commonAiThinking => 'Die KI denkt nach…';

  @override
  String get commonTapNewGame =>
      'Tippe auf „Neues Spiel“, um noch mal zu spielen.';

  @override
  String get commonMistakes => 'Fehler';

  @override
  String get commonSolved => 'Gelöst';

  @override
  String get commonStreak => 'Serie';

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
    return '$size×$size – leichter';
  }

  @override
  String commonGridSizeHarder(Object size) {
    return '$size×$size – schwerer';
  }

  @override
  String get g01Objective => 'Verbinde Kacheln, bis eine 2048 wert ist.';

  @override
  String get g01Rule1 =>
      'Wische (oder nutze die Pfeiltasten), um alle Kacheln in eine Richtung zu schieben.';

  @override
  String get g01Rule2 =>
      'Zwei Kacheln mit derselben Zahl verschmelzen zu einer mit doppeltem Wert.';

  @override
  String get g01Rule3 =>
      'Nach jedem Zug, der das Feld verändert, erscheint eine neue 2 oder 4.';

  @override
  String get g01Rule4 =>
      'Das Spiel endet, wenn das Feld voll ist und nichts mehr verschmelzen kann.';

  @override
  String get g01Tip1 =>
      'Halte deine größte Kachel in einer Ecke und baue eine Reihe zu ihr hin.';

  @override
  String get g01Tip2 =>
      'Wische nicht in die Richtung, die deine größte Kachel wegbewegt.';

  @override
  String g01Reached(Object tile) {
    return 'Du hast $tile erreicht!';
  }

  @override
  String get g01KeepGoing => 'Spiel weiter für mehr Punkte.';

  @override
  String g01Board(Object size, Object target) {
    return '$size×$size bis $target';
  }

  @override
  String g01BoardHarder(Object size, Object target) {
    return '$size×$size bis $target – schwerer';
  }

  @override
  String g01BoardRoomier(Object size, Object target) {
    return '$size×$size bis $target – mehr Platz';
  }

  @override
  String get g01Footer => 'Wische, um die Kacheln zu schieben.';

  @override
  String get g02Objective =>
      'Fülle jedes leere Feld so, dass jede Zeile, Spalte und jeder 3×3-Block die Ziffern 1 bis 9 genau einmal enthält.';

  @override
  String get g02Rule1 =>
      'Tippe auf ein Feld und dann auf eine Ziffer, um es zu füllen.';

  @override
  String get g02Rule2 =>
      'Tippe dieselbe Ziffer erneut an – oder die Löschtaste –, um ein Feld zu leeren.';

  @override
  String get g02Rule3 =>
      'Die vorgegebenen Zahlen sind fett und lassen sich nicht ändern.';

  @override
  String get g02Rule4 =>
      'Doppelte Ziffern werden markiert, damit Fehler leicht auffallen.';

  @override
  String get g02Tip1 =>
      'Suche Zeilen, Spalten oder Blöcke, in denen schon acht Ziffern stehen.';

  @override
  String get g02Tip2 =>
      'Wenn du feststeckst, nimm einen Tipp – er füllt ein Feld richtig aus.';

  @override
  String get g02RevealCell => 'Ein Feld aufdecken';

  @override
  String g02CellsLeft(Object count) {
    return '$count übrig';
  }

  @override
  String g02HintsUsed(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tipps genutzt – löse ohne Tipps für einen Rekord.',
      one: '$count Tipp genutzt – löse ohne Tipps für einen Rekord.',
    );
    return '$_temp0';
  }

  @override
  String get g03Objective =>
      'Decke jedes Feld auf, unter dem keine Mine liegt.';

  @override
  String get g03Rule1 =>
      'Tippe auf ein Feld, um es aufzudecken. Der erste Tipp ist immer sicher.';

  @override
  String get g03Rule2 =>
      'Eine Zahl zeigt, wie viele Minen an dieses Feld grenzen.';

  @override
  String get g03Rule3 =>
      'Halte ein Feld gedrückt, um eine vermutete Mine zu markieren.';

  @override
  String get g03Rule4 =>
      'Tippe auf eine aufgedeckte Zahl, deren Minen alle markiert sind, um den Rest aufzudecken.';

  @override
  String get g03Rule5 => 'Deckst du eine Mine auf, ist die Runde vorbei.';

  @override
  String get g03Tip1 =>
      'Fang in der Mitte an – der erste Tipp deckt immer einen ganzen Bereich auf.';

  @override
  String get g03Tip2 =>
      'Eine „1“, die genau ein verdecktes Feld berührt, heißt: Dort liegt eine Mine.';

  @override
  String g03ClearedIn(Object time) {
    return 'Geräumt in $time';
  }

  @override
  String get g03HitMine => 'Du hast eine Mine erwischt';

  @override
  String get g03MinesShown => 'Die übrigen Minen sind rot markiert.';

  @override
  String get g03Mines => 'Minen';

  @override
  String get g03Reveal => 'Aufdecken';

  @override
  String get g03Flag => 'Markieren';

  @override
  String get g03Flagged => 'markiert';

  @override
  String get g03Hidden => 'verdeckt';

  @override
  String get g03Mine => 'Mine';

  @override
  String get g04Objective => 'Friss so viel wie möglich, ohne zu crashen.';

  @override
  String get g04Rule1 =>
      'Wische oder nutze die Pfeiltasten, um die Schlange zu lenken.';

  @override
  String get g04Rule2 =>
      'Jedes Futter bringt 10 Punkte und macht die Schlange länger.';

  @override
  String get g04Rule3 => 'Die Schlange wird schneller, je länger sie wird.';

  @override
  String get g04Rule4 => 'Wer eine Wand oder sich selbst trifft, verliert.';

  @override
  String get g04Tip1 =>
      'Du kannst gefahrlos deinem Schwanz folgen – er weicht rechtzeitig aus.';

  @override
  String get g04Tip2 => 'Bleib anfangs am Rand und halte die Mitte frei.';

  @override
  String get g04Perfect => 'Perfekte Runde – du hast das Feld gefüllt!';

  @override
  String g04LengthScore(Object length, Object score) {
    return 'Länge $length · Punkte $score';
  }

  @override
  String get g04Length => 'Länge';

  @override
  String get g04FooterRunning => 'Wische zum Lenken.';

  @override
  String get g04FooterIdle => 'Wische oder tippe auf Spielen, um zu beginnen.';

  @override
  String get g05Objective =>
      'Räume so viele Reihen wie möglich ab, bevor der Stapel oben ankommt.';

  @override
  String get g05Rule1 =>
      'Wische nach links oder rechts, um das Teil zu bewegen; tippe zum Drehen.';

  @override
  String get g05Rule2 =>
      'Wische nach unten, um das Teil sofort fallen zu lassen.';

  @override
  String get g05Rule3 =>
      'Fülle eine ganze Reihe, um sie abzuräumen und zu punkten.';

  @override
  String get g05Rule4 => 'Mehrere Reihen auf einmal bringen viel mehr Punkte.';

  @override
  String get g05Rule5 =>
      'Alle zehn Reihen steigt das Level, und die Teile fallen schneller.';

  @override
  String get g05Tip1 => 'Der blasse Umriss zeigt, wo das Teil landet.';

  @override
  String get g05Tip2 =>
      'Leg ein Teil zurück, das noch nicht passt, und hol es später wieder.';

  @override
  String get g05Tip3 =>
      'Halte eine Spalte frei, damit ein langes Teil vier Reihen auf einmal abräumt.';

  @override
  String get g05Lines => 'Reihen';

  @override
  String get g05ToppedOut => 'Der Stapel ist oben angekommen';

  @override
  String g05LinesLevel(Object level, Object lines) {
    return 'Reihen: $lines · Level: $level';
  }

  @override
  String get g05FieldRunning =>
      'Spielfeld. Tippen zum Drehen, wischen zum Bewegen oder Fallenlassen.';

  @override
  String get g05FieldIdle => 'Spielfeld. Tippe zum Starten.';

  @override
  String get g05Hold => 'Halten';

  @override
  String get g05Next => 'Nächstes';

  @override
  String g05SlotEmpty(Object slot) {
    return '$slot: leer';
  }

  @override
  String g05SlotPiece(Object piece, Object slot) {
    return '$slot: $piece-Teil';
  }

  @override
  String get g05MoveLeft => 'Nach links';

  @override
  String get g05Rotate => 'Drehen';

  @override
  String get g05HardDrop => 'Sofort fallen lassen';

  @override
  String get g05MoveRight => 'Nach rechts';

  @override
  String get g06Objective =>
      'Schiebe die Steine, bis sie von 1 bis 15 laufen und die Lücke am Ende ist.';

  @override
  String get g06Rule1 =>
      'Tippe auf einen Stein in derselben Zeile oder Spalte wie die Lücke.';

  @override
  String get g06Rule2 =>
      'Die ganze Reihe zwischen Stein und Lücke rutscht auf einmal.';

  @override
  String get g06Rule3 => 'Steine am richtigen Platz sind hervorgehoben.';

  @override
  String get g06Tip1 =>
      'Löse zuerst die oberste Zeile, dann die linke Spalte, und arbeite dich nach innen.';

  @override
  String get g06Tip2 => 'Jedes ausgeteilte Brett ist garantiert lösbar.';

  @override
  String get g06Placed => 'Am Platz';

  @override
  String get g06Footer =>
      'Tippe auf einen erhabenen Stein, um ihn zu schieben.';

  @override
  String g06Tile(Object col, Object row, Object value) {
    return 'Stein $value, Zeile $row, Spalte $col';
  }

  @override
  String g06TileMovable(Object col, Object row, Object value) {
    return 'Stein $value, Zeile $row, Spalte $col, verschiebbar';
  }

  @override
  String get g07Objective =>
      'Bring vier deiner Steine in eine Reihe, bevor die KI es schafft.';

  @override
  String get g07Rule1 =>
      'Tippe auf eine Spalte, um einen Stein hineinzuwerfen.';

  @override
  String get g07Rule2 => 'Die Steine stapeln sich von unten nach oben.';

  @override
  String get g07Rule3 =>
      'Vier in einer Reihe gewinnen – waagrecht, senkrecht oder diagonal.';

  @override
  String get g07Rule4 =>
      'Ist das Brett voll ohne Viererreihe, ist es unentschieden.';

  @override
  String get g07Tip1 =>
      'Die mittlere Spalte gehört zu den meisten Gewinnreihen.';

  @override
  String get g07Tip2 =>
      'Achte auf einen Zug, der dir zwei Drohungen gleichzeitig verschafft.';

  @override
  String get g07FourInRow => 'Vier in einer Reihe.';

  @override
  String get g07AiWins => 'Die KI gewinnt';

  @override
  String get g07TryCentre => 'Probier nächstes Mal die mittlere Spalte.';

  @override
  String get g07YourTurn =>
      'Du bist dran – tippe auf eine Spalte, um einen Stein einzuwerfen.';

  @override
  String g07ColumnDrop(Object col) {
    return 'Spalte $col, tippen zum Einwerfen';
  }

  @override
  String g07ColumnFull(Object col) {
    return 'Spalte $col, voll';
  }

  @override
  String get g08Objective =>
      'Fülle die Felder, die das versteckte Bild ergeben.';

  @override
  String get g08Rule1 =>
      'Die Zahlen neben Zeilen und Spalten nennen der Reihe nach die Blöcke gefüllter Felder.';

  @override
  String get g08Rule2 =>
      'Der Hinweis „3 1“ heißt: drei gefüllt, mindestens eine Lücke, dann eins gefüllt.';

  @override
  String get g08Rule3 =>
      'Tippe auf ein Feld, um es zu füllen; tippe erneut, um es zu leeren.';

  @override
  String get g08Rule4 => 'Markiere im Kreuzmodus Felder, die sicher leer sind.';

  @override
  String get g08Rule5 =>
      'Ein Hinweis wird blass, sobald die Reihe ihn erfüllt.';

  @override
  String get g08Tip1 =>
      'Fang mit den längsten Hinweisen an – sie haben die wenigsten Möglichkeiten.';

  @override
  String get g08Tip2 => 'Jedes Rätsel ist logisch lösbar; Raten ist nie nötig.';

  @override
  String get g08ClearMarks => 'Markierungen löschen';

  @override
  String get g08Left => 'Übrig';

  @override
  String get g08Complete => 'Bild fertig!';

  @override
  String get g08NoMistakes => 'Ohne einen einzigen Fehler gelöst.';

  @override
  String g08MistakesAlongTheWay(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fehler unterwegs.',
      one: '$count Fehler unterwegs.',
    );
    return '$_temp0';
  }

  @override
  String get g08Fill => 'Füllen';

  @override
  String get g08Cross => 'Kreuz';

  @override
  String get g08Filled => 'gefüllt';

  @override
  String get g08Crossed => 'durchgestrichen';

  @override
  String get g09Objective =>
      'Errate das versteckte Wort mit fünf Buchstaben in sechs Versuchen.';

  @override
  String get g09Rule1 => 'Tippe ein Wort mit fünf Buchstaben und drücke Enter.';

  @override
  String get g09Rule2 =>
      'Grün heißt: Der Buchstabe stimmt und steht an der richtigen Stelle.';

  @override
  String get g09Rule3 =>
      'Gelb heißt: Der Buchstabe kommt vor, aber an anderer Stelle.';

  @override
  String get g09Rule4 => 'Grau heißt: Der Buchstabe kommt gar nicht vor.';

  @override
  String get g09Rule5 =>
      'Die Tastatur färbt sich, sobald du mehr über die Buchstaben weißt.';

  @override
  String get g09Rule6 =>
      'Schwerer Modus (die Flamme, vor dem ersten Versuch): Jeder gezeigte Hinweis muss genutzt werden – grüne Buchstaben bleiben, gelbe müssen vorkommen.';

  @override
  String get g09Tip1 =>
      'Beginne mit einem Wort voller Vokale und häufiger Konsonanten.';

  @override
  String get g09Tip2 =>
      'Ein doppelter Buchstabe wird nur so oft markiert, wie er im Lösungswort vorkommt.';

  @override
  String get g09HardOn =>
      'Schwerer Modus: Gezeigte Hinweise müssen genutzt werden';

  @override
  String get g09HardOff => 'Schwerer Modus aus';

  @override
  String get g09TooShort => 'Zu wenige Buchstaben';

  @override
  String get g09NotAWord => 'Nicht in der Wortliste';

  @override
  String get g09RoundOver => 'Die Runde ist vorbei';

  @override
  String get g09UseHints => 'Nutze die Hinweise';

  @override
  String g09MustPlace(Object letter, Object position) {
    return 'Buchstabe $position muss $letter sein.';
  }

  @override
  String g09MustContain(Object letter) {
    return 'Das Wort muss $letter enthalten.';
  }

  @override
  String g09SolvedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gelöst in $count Versuchen',
      one: 'Gelöst in $count Versuch',
    );
    return '$_temp0';
  }

  @override
  String g09StreakValue(Object count) {
    return 'Serie: $count';
  }

  @override
  String get g09NextWord => 'Nächstes Wort';

  @override
  String g09WordWas(Object word) {
    return 'Das Wort war $word';
  }

  @override
  String get g09StreakReset => 'Deine Serie ist zurückgesetzt.';

  @override
  String get g09TryAnother => 'Nächstes probieren';

  @override
  String get g09HardModeOnTooltip => 'Schwerer Modus ist an';

  @override
  String get g09HardModeTooltip => 'Schwerer Modus (vor dem ersten Versuch)';

  @override
  String get g09Tries => 'Versuche';

  @override
  String get g09Correct => 'richtig';

  @override
  String get g09WrongPlace => 'falsche Stelle';

  @override
  String get g09NotInWord => 'nicht im Wort';

  @override
  String get g09NotSubmitted => 'nicht abgeschickt';

  @override
  String get g09Enter => 'ENTER';

  @override
  String get g10Objective => 'Schalte alle Lichter aus.';

  @override
  String get g10Rule1 =>
      'Ein Tipp schaltet ein Licht und seine vier Nachbarn um.';

  @override
  String get g10Rule2 => 'Diagonale Nachbarn bleiben unverändert.';

  @override
  String get g10Rule3 => 'Zweimal dieselbe Lampe drücken hebt sich auf.';

  @override
  String get g10Rule4 => 'Jedes Rätsel ist lösbar.';

  @override
  String get g10Tip1 =>
      'Arbeite dich nach unten: Mach die oberste Zeile aus und nutze dann die darunter.';

  @override
  String get g10Tip2 =>
      'Die Reihenfolge ist egal – nur welche Lichter du drückst und wie oft.';

  @override
  String get g10Lit => 'An';

  @override
  String g10AllOut(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle Lichter aus in $count Zügen',
      one: 'Alle Lichter aus in $count Zug',
    );
    return '$_temp0';
  }

  @override
  String get g10Footer =>
      'Tippe auf ein Licht, um es und seine Nachbarn umzuschalten.';

  @override
  String get g10On => 'an';

  @override
  String get g10Off => 'aus';
}
