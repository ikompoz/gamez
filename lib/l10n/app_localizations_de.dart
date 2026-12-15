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
}
