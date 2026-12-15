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
  String commonCellAt(Object row, Object col) {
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
  String commonLevelWithSize(Object level, Object rows, Object cols) {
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
  String g05LinesLevel(Object lines, Object level) {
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
  String g05SlotPiece(Object slot, Object piece) {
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
  String g06Tile(Object value, Object row, Object col) {
    return 'Stein $value, Zeile $row, Spalte $col';
  }

  @override
  String g06TileMovable(Object value, Object row, Object col) {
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
  String g09MustPlace(Object position, Object letter) {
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

  @override
  String get commonColorBlue => 'Blau';

  @override
  String get commonColorYellow => 'Gelb';

  @override
  String get commonColorGreen => 'Grün';

  @override
  String get commonColorRed => 'Rot';

  @override
  String get commonColorPurple => 'Lila';

  @override
  String get commonColorCyan => 'Türkis';

  @override
  String get commonColorPink => 'Rosa';

  @override
  String get commonColorOrange => 'Orange';

  @override
  String get commonColorLime => 'Hellgrün';

  @override
  String get commonColorNavy => 'Marineblau';

  @override
  String get commonNormal => 'Normal';

  @override
  String get commonUndo => 'Rückgängig';

  @override
  String get commonRestart => 'Neu starten';

  @override
  String get commonNewPuzzle => 'Neues Rätsel';

  @override
  String get commonNextPuzzle => 'Nächstes Rätsel';

  @override
  String get commonNextLevel => 'Nächstes Level';

  @override
  String get commonPlayAgain => 'Nochmal spielen';

  @override
  String get commonChooseLevel => 'Level wählen';

  @override
  String get commonPairs => 'Paare';

  @override
  String get commonFound => 'Gefunden';

  @override
  String get commonWins => 'Siege';

  @override
  String commonBestTime(Object time) {
    return 'Bestzeit: $time';
  }

  @override
  String get commonOutOfMoves => 'Keine Züge mehr';

  @override
  String get commonDirUp => 'oben';

  @override
  String get commonDirDown => 'unten';

  @override
  String get commonDirLeft => 'links';

  @override
  String get commonDirRight => 'rechts';

  @override
  String get g11Objective =>
      'Knacke den geheimen Vier-Farben-Code in höchstens zehn Versuchen.';

  @override
  String get g11Rule1 =>
      'Tippe auf ein Feld, um es zu wählen, dann auf eine Farbe, um sie zu setzen.';

  @override
  String get g11Rule2 => 'Sende ab, sobald alle vier Felder belegt sind.';

  @override
  String get g11Rule3 =>
      'Ein gefüllter Stift bedeutet: richtige Farbe am richtigen Platz.';

  @override
  String get g11Rule4 =>
      'Ein hohler Stift bedeutet: richtige Farbe am falschen Platz.';

  @override
  String get g11Rule5 =>
      'Die Lage der Stifte verrät nicht, welches Feld gemeint ist.';

  @override
  String get g11Tip1 =>
      'Finde zuerst heraus, welche Farben überhaupt vorkommen, dann platziere sie.';

  @override
  String get g11Tip2 =>
      'Ein Tipp setzt einen Versuch ein, der zu allem passt, was du schon weißt.';

  @override
  String g11LevelOption(Object level, Object colors) {
    return '$level · $colors Farben';
  }

  @override
  String get g11SuggestGuess => 'Versuch vorschlagen';

  @override
  String get g11Tries => 'Versuche';

  @override
  String g11Cracked(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Geknackt mit $count Versuchen',
      one: 'Geknackt mit $count Versuch',
    );
    return '$_temp0';
  }

  @override
  String get g11OutOfGuesses => 'Keine Versuche mehr';

  @override
  String g11CodeWas(Object code) {
    return 'Der Code war $code.';
  }

  @override
  String get g11EmptySlot => 'Leeres Feld';

  @override
  String get g11FilledSlot => 'Belegtes Feld';

  @override
  String g11Feedback(Object exact, Object misplaced) {
    return '$exact genau, $misplaced versetzt';
  }

  @override
  String get g11Submit => 'Versuch abschicken';

  @override
  String get g12Objective =>
      'Färbe das ganze Feld in einer Farbe, bevor dir die Züge ausgehen.';

  @override
  String get g12Rule1 => 'Dein Gebiet beginnt in der oberen linken Ecke.';

  @override
  String get g12Rule2 => 'Wähle eine Farbe, um dein ganzes Gebiet umzufärben.';

  @override
  String get g12Rule3 =>
      'Angrenzende Felder dieser Farbe werden Teil deines Gebiets.';

  @override
  String get g12Rule4 =>
      'Felder hängen nur oben, unten, links und rechts zusammen – nie diagonal.';

  @override
  String get g12Tip1 =>
      'Jedes Farbfeld zeigt, wie viele Felder es dir bringen würde.';

  @override
  String get g12Tip2 =>
      'Der größte Sofortgewinn ist nicht immer der beste Zug auf lange Sicht.';

  @override
  String get g12PlayBestMove => 'Besten Zug spielen';

  @override
  String get g12Claimed => 'Erobert';

  @override
  String g12Flooded(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Geflutet in $count Zügen',
      one: 'Geflutet in $count Zug',
    );
    return '$_temp0';
  }

  @override
  String g12ToSpare(Object count) {
    return '$count übrig.';
  }

  @override
  String g12ClaimedPercent(Object percent) {
    return '$percent % erobert.';
  }

  @override
  String get g12CurrentColour => 'Aktuelle Farbe';

  @override
  String g12Gains(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bringt $count Felder',
      one: 'Bringt $count Feld',
    );
    return '$_temp0';
  }

  @override
  String get g13Objective =>
      'Verbinde jedes Paar gleicher Punkte und fülle jedes Feld.';

  @override
  String get g13Rule1 =>
      'Ziehe von einem Punkt zu seinem Partner, um eine Leitung zu zeichnen.';

  @override
  String get g13Rule2 =>
      'Leitungen dürfen sich nicht kreuzen – wer über eine andere zieht, kürzt sie.';

  @override
  String get g13Rule3 =>
      'Ziehe auf einer Leitung zurück, um einen Teil zurückzunehmen.';

  @override
  String get g13Rule4 =>
      'Gelöst ist das Rätsel erst, wenn jedes Feld bedeckt ist.';

  @override
  String get g13Tip1 =>
      'Beginne mit Punkten in Ecken und an Rändern – dort gibt es weniger Wege.';

  @override
  String get g13Tip2 =>
      'Kann nur eine Farbe ein Feld erreichen, muss diese Farbe es nutzen.';

  @override
  String get g13ClearAll => 'Alle Leitungen löschen';

  @override
  String get g13Filled => 'Gefüllt';

  @override
  String get g13Won => 'Alle Leitungen verbunden';

  @override
  String g13WonDetail(Object count) {
    return 'Feld mit $count Farben gefüllt.';
  }

  @override
  String get g13Hint => 'Ziehe von einem Punkt zu seinem Partner.';

  @override
  String get g14Objective => 'Schiebe jede Kiste auf ein markiertes Zielfeld.';

  @override
  String get g14Rule1 => 'Wische oder nutze die Pfeiltasten, um zu laufen.';

  @override
  String get g14Rule2 =>
      'Läufst du gegen eine Kiste, schiebst du sie ein Feld weiter.';

  @override
  String get g14Rule3 =>
      'Du kannst nur schieben, nie ziehen, und immer nur eine Kiste.';

  @override
  String get g14Rule4 =>
      'Eine Kiste mit Wänden an zwei angrenzenden Seiten bewegt sich nie wieder.';

  @override
  String get g14Tip1 =>
      'Kisten in einer Ecke stecken fest; das Spiel warnt dich.';

  @override
  String get g14Tip2 => 'Nimm Züge ruhig zurück – vorausplanen schlägt Raten.';

  @override
  String g14Complete(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Level geschafft in $count Zügen',
      one: 'Level geschafft in $count Zug',
    );
    return '$_temp0';
  }

  @override
  String g14Pushes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-mal geschoben.',
      one: '$count-mal geschoben.',
    );
    return '$_temp0';
  }

  @override
  String get g14Stuck => 'Eine Kiste steckt in einer Ecke fest';

  @override
  String get g14StuckDetail => 'Nimm Züge zurück oder starte das Level neu.';

  @override
  String get g14Boxes => 'Kisten';

  @override
  String get g14Done => 'Geschafft';

  @override
  String get g14Wall => 'Wand';

  @override
  String get g14You => 'du';

  @override
  String get g14YouOnGoal => 'du, auf einem Ziel';

  @override
  String get g14Box => 'Kiste';

  @override
  String get g14BoxOnGoal => 'Kiste, auf einem Ziel';

  @override
  String get g14Goal => 'Ziel';

  @override
  String get g14Floor => 'Boden';

  @override
  String get g14LevelFirstSteps => 'Erste Schritte';

  @override
  String get g14LevelTwoBoxes => 'Zwei Kisten';

  @override
  String get g14LevelCornerStore => 'Eckladen';

  @override
  String get g14LevelSideBySide => 'Seite an Seite';

  @override
  String get g14LevelCorridor => 'Der Korridor';

  @override
  String get g14LevelCrossing => 'Die Kreuzung';

  @override
  String get g14LevelThreeInARow => 'Drei in einer Reihe';

  @override
  String get g14LevelAroundTheBlock => 'Um den Block';

  @override
  String get g14LevelPantry => 'Die Speisekammer';

  @override
  String get g14LevelZigZag => 'Zickzack';

  @override
  String get g14LevelFourCorners => 'Vier Ecken';

  @override
  String get g14LevelWarehouse => 'Das Lagerhaus';

  @override
  String get g15Objective =>
      'Drehe die Rohre, bis jedes Teil mit der Quelle verbunden ist.';

  @override
  String get g15Rule1 =>
      'Tippe auf ein Teil, um es eine Vierteldrehung im Uhrzeigersinn zu drehen.';

  @override
  String get g15Rule2 => 'Das Wasser fließt aus der oberen linken Ecke.';

  @override
  String get g15Rule3 => 'Gefüllte Rohre leuchten, trockene bleiben blass.';

  @override
  String get g15Rule4 =>
      'Gelöst ist das Rätsel, wenn jedes Teil Wasser hat und kein Rohr offen bleibt.';

  @override
  String get g15Tip1 =>
      'Arbeite dich von der Quelle nach außen – ein Teil mit Wasser steht fest.';

  @override
  String get g15Tip2 =>
      'Eck- und Randteile haben weniger mögliche Ausrichtungen.';

  @override
  String get g15FixTile => 'Ein Teil richten';

  @override
  String get g15Turns => 'Drehungen';

  @override
  String get g15Fed => 'Versorgt';

  @override
  String g15Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Netz fertig nach $count Drehungen',
      one: 'Netz fertig nach $count Drehung',
    );
    return '$_temp0';
  }

  @override
  String get g15Hint => 'Tippe auf ein Teil, um es zu drehen.';

  @override
  String g15Tile(Object sides, Object state) {
    return 'offen nach $sides, $state';
  }

  @override
  String g15SourceTile(Object sides, Object state) {
    return 'Quelle, offen nach $sides, $state';
  }

  @override
  String get g15Flowing => 'mit Wasser';

  @override
  String get g15Dry => 'trocken';

  @override
  String get g16Objective =>
      'Wiederhole die Farbfolge. Sie wird jede Runde um eins länger.';

  @override
  String get g16Rule1 => 'Sieh zu, wie die Felder nacheinander aufleuchten.';

  @override
  String get g16Rule2 => 'Tippe sie in derselben Reihenfolge an.';

  @override
  String get g16Rule3 => 'Ein falsches Feld beendet die Runde.';

  @override
  String get g16Rule4 => 'Alle fünf Runden wird die Folge schneller.';

  @override
  String get g16Tip1 =>
      'Sprich die Farben laut aus – Klang merkt man sich leichter als Bilder.';

  @override
  String get g16Tip2 =>
      'Teile lange Folgen in Paare, statt eine Liste auswendig zu lernen.';

  @override
  String get g16PressStart => 'Drücke Start, um zu spielen';

  @override
  String get g16Watch => 'Sieh dir die Folge an …';

  @override
  String g16YourTurn(Object count) {
    return 'Du bist dran – noch $count';
  }

  @override
  String g16Reached(Object level) {
    return 'Du hast Level $level erreicht';
  }

  @override
  String g16Lit(Object color) {
    return '$color, leuchtet';
  }

  @override
  String get g17Objective =>
      'Finde alle Paare mit so wenigen Zügen wie möglich.';

  @override
  String get g17Rule1 => 'Tippe auf eine Karte, um sie aufzudecken.';

  @override
  String get g17Rule2 =>
      'Decke zwei Karten auf: Passen sie, bleiben sie offen.';

  @override
  String get g17Rule3 => 'Passen sie nicht, werden beide wieder umgedreht.';

  @override
  String get g17Rule4 => 'Ein Zug ist ein aufgedecktes Kartenpaar.';

  @override
  String get g17Tip1 =>
      'Arbeite Ecke für Ecke – Positionen merkt man sich leichter als Symbole.';

  @override
  String get g17Tip2 =>
      'Benenne bei jeder neuen Karte, was sie zeigt und wo sie liegt.';

  @override
  String g17Won(num count, Object time) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle Paare in $count Zügen · $time',
      one: 'Alle Paare in $count Zug · $time',
    );
    return '$_temp0';
  }

  @override
  String get g17NewDeal => 'Neu austeilen';

  @override
  String get g17Hint => 'Tippe zwei Karten an, um ein Paar zu finden.';

  @override
  String get g17Matched => 'gefunden';

  @override
  String get g17FaceUp => 'aufgedeckt';

  @override
  String get g17FaceDown => 'verdeckt';

  @override
  String g17Card(Object number, Object state) {
    return 'Karte $number, $state';
  }

  @override
  String g17CardSymbol(Object number, Object state, Object symbol) {
    return 'Karte $number, $state, Symbol $symbol';
  }

  @override
  String get g18Objective =>
      'Versenke alle fünf feindlichen Schiffe, bevor der Computer deine versenkt.';

  @override
  String get g18Rule1 =>
      'Tippe auf ein Feld im feindlichen Gebiet, um zu feuern.';

  @override
  String get g18Rule2 =>
      'Ein rotes Feld ist ein Treffer, ein blasser Punkt ein Fehlschuss.';

  @override
  String get g18Rule3 => 'Die Schiffe sind 5, 4, 3, 3 und 2 Felder lang.';

  @override
  String get g18Rule4 =>
      'Der Computer schießt nach jedem deiner Schüsse zurück. Wähle im Menü, wie gut er zielt: Leicht schießt zufällig, Normal sucht rund um einen Treffer, Schwer zielt dorthin, wo deine Schiffe noch sein können.';

  @override
  String get g18Tip1 =>
      'Suche das Feld in einem diagonalen Gitter ab – davor kann sich kein Schiff verstecken.';

  @override
  String get g18Tip2 =>
      'Nach einem Treffer folge Zeile und Spalte, um den Rest zu finden.';

  @override
  String get g18FirstShot => 'Gib deinen ersten Schuss ab.';

  @override
  String get g18YouSank => 'Du hast ein feindliches Schiff versenkt!';

  @override
  String get g18Hit => 'Volltreffer!';

  @override
  String get g18Miss => 'Daneben.';

  @override
  String g18TheySank(Object event) {
    return '$event Eins deiner Schiffe wurde versenkt.';
  }

  @override
  String get g18Opponent => 'Gegner';

  @override
  String get g18AiEasy => 'Leicht – schießt zufällig';

  @override
  String get g18AiNormal => 'Normal – sucht nach einem Treffer';

  @override
  String get g18AiHard => 'Schwer – zielt, wo Schiffe passen';

  @override
  String get g18Shots => 'Schüsse';

  @override
  String get g18Enemy => 'Gegner';

  @override
  String get g18Yours => 'Deine';

  @override
  String g18Won(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Feindliche Flotte mit $count Schüssen zerstört',
      one: 'Feindliche Flotte mit $count Schuss zerstört',
    );
    return '$_temp0';
  }

  @override
  String get g18Lost => 'Deine Flotte wurde versenkt';

  @override
  String get g18NewBattle => 'Neue Schlacht';

  @override
  String get g18EnemyWaters => 'Feindliche Gewässer';

  @override
  String get g18TapToFire => 'Tippen zum Feuern';

  @override
  String get g18YourFleet => 'Deine Flotte';

  @override
  String get g18IncomingFire => 'Feindbeschuss';

  @override
  String get g18HitCell => 'Treffer';

  @override
  String g18HitSunk(Object ship) {
    return 'Treffer, $ship versenkt';
  }

  @override
  String get g18MissCell => 'Fehlschuss';

  @override
  String get g18Unknown => 'unbekannt';

  @override
  String get g18Carrier => 'Flugzeugträger';

  @override
  String get g18Battleship => 'Schlachtschiff';

  @override
  String get g18Cruiser => 'Kreuzer';

  @override
  String get g18Submarine => 'U-Boot';

  @override
  String get g18Destroyer => 'Zerstörer';

  @override
  String get g19Objective =>
      'Errate das versteckte Wort Buchstabe für Buchstabe.';

  @override
  String get g19Rule1 => 'Tippe auf einen Buchstaben, um ihn zu raten.';

  @override
  String get g19Rule2 =>
      'Richtige Buchstaben werden überall aufgedeckt, wo sie vorkommen.';

  @override
  String get g19Rule3 =>
      'Jeder falsche Buchstabe zeichnet ein weiteres Teil der Figur.';

  @override
  String get g19Rule4 => 'Nach sechs Fehlversuchen ist die Runde verloren.';

  @override
  String get g19Tip1 =>
      'Fang mit Vokalen an – jedes Wort hat mindestens einen.';

  @override
  String get g19Tip2 =>
      'Die Kategorie ist ein echter Hinweis; nutze sie, um einzugrenzen.';

  @override
  String get g19WordLength => 'Wortlänge';

  @override
  String get g19AnyLength => 'Beliebige Länge';

  @override
  String get g19Easy => 'Leicht – 8 Buchstaben oder mehr';

  @override
  String get g19Medium => 'Mittel – 7 Buchstaben';

  @override
  String get g19Hard => 'Schwer – 6 Buchstaben oder weniger';

  @override
  String get g19Lives => 'Leben';

  @override
  String g19YouGot(Object word) {
    return 'Du hast „$word“ erraten';
  }

  @override
  String g19WordWas(Object word) {
    return 'Das Wort war „$word“';
  }

  @override
  String get g19NextWord => 'Nächstes Wort';

  @override
  String g19WordLabel(Object letters) {
    return 'Wort: $letters';
  }

  @override
  String get g19Blank => 'leer';

  @override
  String get g19NotTried => 'nicht geraten';

  @override
  String get g19Correct => 'richtig';

  @override
  String get g19Wrong => 'falsch';

  @override
  String g19WrongGuesses(Object count, Object max) {
    return '$count von $max Fehlversuchen';
  }

  @override
  String get g19TopicAnimals => 'Tiere';

  @override
  String get g19TopicFood => 'Essen & Trinken';

  @override
  String get g19TopicPlaces => 'Orte';

  @override
  String get g19TopicScience => 'Wissenschaft';

  @override
  String get g19TopicSport => 'Sport & Spiele';

  @override
  String get g19TopicArt => 'Musik & Kunst';

  @override
  String get g19TopicEveryday => 'Alltag';

  @override
  String get g20Objective =>
      'Finde alle versteckten Wörter im Buchstabengitter.';

  @override
  String get g20Rule1 =>
      'Wörter verlaufen in jede Richtung, auch rückwärts und diagonal – außer auf Leicht, dort nur von links nach rechts oder nach unten.';

  @override
  String get g20Rule2 =>
      'Wähle im Menü Leicht (10×10), Normal (12×12) oder Schwer (14×14).';

  @override
  String get g20Rule3 =>
      'Ziehe vom ersten bis zum letzten Buchstaben, um ein Wort zu markieren.';

  @override
  String get g20Rule4 =>
      'Gefundene Wörter werden markiert und auf der Liste abgehakt.';

  @override
  String get g20Rule5 =>
      'Das Rätsel ist gelöst, wenn alle Wörter gefunden sind.';

  @override
  String get g20Tip1 =>
      'Suche zuerst nach seltenen Buchstaben – sie grenzen schnell ein.';

  @override
  String get g20Tip2 =>
      'Prüfe die Diagonalen; sie übersieht man am leichtesten.';

  @override
  String g20LevelOption(Object level, Object size, Object count) {
    return '$level – $size×$size, $count Wörter';
  }

  @override
  String g20LevelOptionForwards(Object level, Object size, Object count) {
    return '$level – $size×$size, $count Wörter, nur vorwärts';
  }

  @override
  String g20Won(Object time) {
    return 'Alle Wörter gefunden in $time';
  }

  @override
  String g20LetterFound(Object letter) {
    return '$letter, gefunden';
  }

  @override
  String get commonConflict => 'Konflikt';

  @override
  String commonDigit(Object digit) {
    return 'Ziffer $digit';
  }

  @override
  String get commonNewBoard => 'Neues Brett';

  @override
  String get commonNeeded => 'Benötigt';

  @override
  String get commonFilled => 'Gefüllt';

  @override
  String get commonUndecided => 'offen';

  @override
  String get commonCrossed => 'gekreuzt';

  @override
  String get commonTarget => 'Ziel';

  @override
  String get g22Objective =>
      'Schiebe die Plättchen, bis sie 1 bis 8 zeigen und die Lücke zuletzt kommt.';

  @override
  String get g22Rule1 =>
      'Tippe auf ein Plättchen neben der Lücke, um es hineinzuschieben.';

  @override
  String get g22Rule2 =>
      'Weiter entfernte Plättchen in derselben Zeile oder Spalte rutschen mit.';

  @override
  String get g22Rule3 => 'Jede Aufgabe ist garantiert lösbar.';

  @override
  String get g22Tip1 =>
      'Erledige zuerst die obere Zeile, dann die linke Spalte – der Rest ist ein 2×2-Rätsel.';

  @override
  String get g22Tip2 =>
      'Das Ziel zeigt die geringste mögliche Zugzahl ab deinem Startbrett.';

  @override
  String get g22Perfect =>
      'Perfekt – mit der geringsten möglichen Zugzahl gelöst';

  @override
  String g22Solved(num count, Object best) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gelöst in $count Zügen (möglich waren $best)',
      one: 'Gelöst in $count Zug (möglich waren $best)',
    );
    return '$_temp0';
  }

  @override
  String get g22Hint => 'Tippe auf ein Plättchen neben der Lücke.';

  @override
  String get g22Gap => 'Lücke';

  @override
  String g22Tile(Object value, Object row, Object col) {
    return 'Plättchen $value, Zeile $row, Spalte $col';
  }

  @override
  String get g22InPlace => 'am Platz';

  @override
  String get g22CanMove => 'verschiebbar';

  @override
  String get g23Objective =>
      'Fülle jedes weiße Feld mit 1–9, sodass jede Folge ihre Vorgabe ergibt.';

  @override
  String get g23Rule1 =>
      'Die Zahl über der Diagonale ist die Summe der Folge rechts davon.';

  @override
  String get g23Rule2 =>
      'Die Zahl unter der Diagonale ist die Summe der Folge darunter.';

  @override
  String get g23Rule3 =>
      'Innerhalb einer Folge darf sich keine Ziffer wiederholen.';

  @override
  String get g23Rule4 => 'Tippe auf ein Feld, dann auf eine Ziffer.';

  @override
  String get g23Tip1 =>
      'Kurze Folgen mit extremen Summen sind der Einstieg: 3 auf zwei Feldern geht nur mit 1 und 2.';

  @override
  String get g23Tip2 =>
      'Ein Feld in zwei Folgen ist doppelt eingeschränkt – fang dort an.';

  @override
  String get g23Reveal => 'Lösung zeigen';

  @override
  String get g23Boards => 'Bretter';

  @override
  String get g23Won => 'Alle Folgen gehen auf';

  @override
  String get g23Block => 'Sperrfeld';

  @override
  String g23Clue(Object parts) {
    return 'Vorgabe: $parts';
  }

  @override
  String g23ClueDown(Object sum) {
    return 'senkrecht $sum';
  }

  @override
  String g23ClueAcross(Object sum) {
    return 'waagerecht $sum';
  }

  @override
  String get g24Objective =>
      'Schattiere Felder, bis sich keine Zahl in Zeile oder Spalte wiederholt.';

  @override
  String get g24Rule1 =>
      'Einmal tippen schattiert, nochmal kreist ein, nochmal leert.';

  @override
  String get g24Rule2 => 'Zwei schattierte Felder dürfen keine Kante teilen.';

  @override
  String get g24Rule3 =>
      'Alle unschattierten Felder müssen ein zusammenhängendes Gebiet bleiben.';

  @override
  String get g24Rule4 => 'Nur eine wiederholte Zahl lohnt das Schattieren.';

  @override
  String get g24Tip1 =>
      'Drei gleiche Zahlen in einer Reihe: Die mittlere bleibt.';

  @override
  String get g24Tip2 =>
      'Einkreisen ist eine Notiz für dich – nutze es für Felder, die sicher bleiben.';

  @override
  String get g24Repeats =>
      'Eine Zahl wiederholt sich noch in einer Zeile oder Spalte.';

  @override
  String get g24Touching => 'Zwei schattierte Felder berühren sich.';

  @override
  String get g24NotRepeat => 'Ein schattiertes Feld war keine Wiederholung.';

  @override
  String get g24Split =>
      'Die unschattierten Felder sind in getrennte Gebiete zerfallen.';

  @override
  String get g24ShadeOne => 'Ein Feld schattieren';

  @override
  String get g24Shaded => 'Schattiert';

  @override
  String get g24Won => 'Keine Zeile und Spalte hat Doppelte';

  @override
  String get g24Hint => 'Tippe auf ein Feld, um es zu schattieren.';

  @override
  String get g24ShadedState => 'schattiert';

  @override
  String get g24CircledState => 'eingekreist';

  @override
  String get g25Objective =>
      'Male das Gitter so aus, dass jede Zahl auf einer Insel dieser Größe liegt und der Rest ein zusammenhängendes Meer ist.';

  @override
  String get g25Rule1 =>
      'Tippe auf ein Feld zum Wechseln: leer → Meer → Insel → leer.';

  @override
  String get g25Rule2 =>
      'Jede Insel enthält genau eine Zahl, gleich ihrer Größe.';

  @override
  String get g25Rule3 => 'Inseln berühren sich nie an einer Kante.';

  @override
  String get g25Rule4 => 'Das Meer ist ein Stück und enthält keinen 2×2-Block.';

  @override
  String get g25Tip1 =>
      'Ein Feld zwischen zwei Zahlen muss Meer sein – es kann nicht zu beiden gehören.';

  @override
  String get g25Tip2 =>
      'Fang mit den Einsen an: Jeder Nachbar einer 1 ist Meer.';

  @override
  String get g25Pool => 'Ein 2×2-Block ist ganz Meer.';

  @override
  String get g25SeaSplit => 'Das Meer ist in getrennte Teile zerfallen.';

  @override
  String get g25BadIsland => 'Eine Insel hat die falsche Größe.';

  @override
  String g25Undecided(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Felder sind noch offen.',
      one: '$count Feld ist noch offen.',
    );
    return '$_temp0';
  }

  @override
  String get g25PaintOne => 'Ein Feld bemalen';

  @override
  String get g25Sea => 'Meer';

  @override
  String get g25Left => 'Offen';

  @override
  String get g25Won => 'Alle Inseln haben die richtige Größe';

  @override
  String g25IslandOf(Object size) {
    return 'Insel aus $size';
  }

  @override
  String get g25SeaState => 'Meer';

  @override
  String get g25IslandState => 'Insel';

  @override
  String get g26Objective =>
      'Zeichne eine einzige geschlossene Schleife entlang der Punkte.';

  @override
  String get g26Rule1 =>
      'Tippe zwischen zwei Punkte zum Wechseln: nichts → Linie → Kreuz → nichts.';

  @override
  String get g26Rule2 =>
      'Eine Zahl sagt, wie viele der vier Seiten dieses Feldes die Schleife nutzt.';

  @override
  String get g26Rule3 => 'Die Schleife verzweigt sich nie und kreuzt sich nie.';

  @override
  String get g26Rule4 =>
      'Alle Linien müssen eine Schleife bilden, nicht mehrere.';

  @override
  String get g26Tip1 =>
      'Eine 0 heißt: keine Seite wird genutzt – kreuze sofort alle vier an.';

  @override
  String get g26Tip2 =>
      'Kreuze sind so nützlich wie Linien: Eine ausgeschlossene Kante grenzt den Rest ein.';

  @override
  String get g26Start => 'Tippe zwischen zwei Punkte, um eine Linie zu ziehen.';

  @override
  String get g26Branch => 'Ein Punkt hat mehr als zwei Linien.';

  @override
  String get g26WrongClue => 'Eine Zahl passt nicht zu ihren Seiten.';

  @override
  String get g26LooseEnd => 'Die Linie hat ein loses Ende.';

  @override
  String get g26TwoLoops => 'Es gibt mehr als eine Schleife.';

  @override
  String get g26DrawOne => 'Eine Linie zeichnen';

  @override
  String get g26Lines => 'Linien';

  @override
  String get g26Won => 'Eine saubere Schleife';

  @override
  String g26EdgeAcross(Object row, Object col, Object state) {
    return 'Waagerechte Kante ab Zeile $row, Spalte $col, $state';
  }

  @override
  String g26EdgeDown(Object row, Object col, Object state) {
    return 'Senkrechte Kante ab Zeile $row, Spalte $col, $state';
  }

  @override
  String get g26Blank => 'leer';

  @override
  String get g26Line => 'Linie';

  @override
  String get g27Objective =>
      'Beleuchte jedes weiße Feld, ohne dass sich zwei Lampen anstrahlen.';

  @override
  String get g27Rule1 =>
      'Tippe auf ein weißes Feld zum Wechseln: leer → Lampe → Kreuz → leer.';

  @override
  String get g27Rule2 =>
      'Eine Lampe erhellt ihr Feld und strahlt in Zeile und Spalte, bis eine Wand sie stoppt.';

  @override
  String get g27Rule3 => 'Keine Lampe darf eine andere anstrahlen.';

  @override
  String get g27Rule4 =>
      'Eine Wand mit Zahl muss genau so viele Lampen berühren.';

  @override
  String get g27Tip1 =>
      'Eine 0 schließt alle vier Nachbarfelder aus – kreuze sie sofort an.';

  @override
  String get g27Tip2 =>
      'Eine 4 füllt alle vier; eine 3 in einer Ecke ist fast genauso eindeutig.';

  @override
  String get g27SeeEachOther => 'Zwei Lampen strahlen sich an.';

  @override
  String get g27WrongClue => 'Eine Wand mit Zahl hat die falsche Lampenzahl.';

  @override
  String g27Dark(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Felder sind noch dunkel.',
      one: '$count Feld ist noch dunkel.',
    );
    return '$_temp0';
  }

  @override
  String get g27PlaceOne => 'Eine Lampe setzen';

  @override
  String get g27Bulbs => 'Lampen';

  @override
  String get g27DarkPill => 'Dunkel';

  @override
  String get g27Won => 'Jedes Feld ist hell';

  @override
  String get g27Wall => 'Wand';

  @override
  String g27WallNeeding(Object count) {
    return 'Wand mit $count';
  }

  @override
  String get g27Lit => 'hell';

  @override
  String get g27DarkState => 'dunkel';

  @override
  String get g27Bulb => 'Lampe';

  @override
  String get g28Objective =>
      'Stelle neben jeden Baum ein Zelt, passend zu den Zeilen- und Spaltenzahlen.';

  @override
  String get g28Rule1 =>
      'Tippe auf ein Feld zum Wechseln: leer → Zelt → Gras → leer.';

  @override
  String get g28Rule2 =>
      'Jedes Zelt gehört zu einem Baum direkt darüber, darunter, links oder rechts.';

  @override
  String get g28Rule3 =>
      'Zwei Zelte dürfen sich nicht berühren, auch nicht an einer Ecke.';

  @override
  String get g28Rule4 =>
      'Die Zahlen sagen, wie viele Zelte in diese Zeile oder Spalte gehören.';

  @override
  String get g28Tip1 =>
      'Eine Zeile oder Spalte mit 0 kann sofort mit Gras gefüllt werden.';

  @override
  String get g28Tip2 =>
      'Ein Baum mit nur einem freien Nachbarn erzwingt dort ein Zelt.';

  @override
  String get g28Touching => 'Zwei Zelte berühren sich.';

  @override
  String get g28NoPairing => 'Die Zelte passen nicht paarweise zu den Bäumen.';

  @override
  String get g28WrongCount => 'Eine Zeilen- oder Spaltenzahl stimmt nicht.';

  @override
  String g28Left(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Zelte aufzustellen.',
      one: 'Noch $count Zelt aufzustellen.',
    );
    return '$_temp0';
  }

  @override
  String get g28PitchOne => 'Ein Zelt aufstellen';

  @override
  String get g28Tents => 'Zelte';

  @override
  String get g28Trees => 'Bäume';

  @override
  String get g28Won => 'Jeder Baum hat sein Zelt';

  @override
  String g28ColumnNeeds(num count, Object column) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Spalte $column braucht $count Zelte',
      one: 'Spalte $column braucht $count Zelt',
    );
    return '$_temp0';
  }

  @override
  String g28RowNeeds(num count, Object row) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zeile $row braucht $count Zelte',
      one: 'Zeile $row braucht $count Zelt',
    );
    return '$_temp0';
  }

  @override
  String get g28Tree => 'Baum';

  @override
  String get g28Tent => 'Zelt';

  @override
  String get g28Grass => 'Gras';

  @override
  String get g29Objective =>
      'Fülle die Felder so, dass jede Zeile und Spalte zu ihrer Vorgabe passt.';

  @override
  String get g29Rule1 =>
      'Tippe auf ein Feld zum Wechseln: unbekannt → gefüllt → weggeschnitzt → unbekannt.';

  @override
  String get g29Rule2 =>
      'Eine Vorgabe nennt der Reihe nach die Längen der gefüllten Blöcke dieser Linie.';

  @override
  String get g29Rule3 =>
      'Blöcke sind durch mindestens ein weggeschnitztes Feld getrennt.';

  @override
  String get g29Rule4 =>
      'Die Form ist gefunden, wenn jede Zeile und Spalte stimmt.';

  @override
  String get g29Tip1 => 'Eine Vorgabe so lang wie die Linie füllt sie ganz.';

  @override
  String get g29Tip2 =>
      'Ein Feld wegzuschnitzen hilft genauso wie Füllen – es trennt die Blöcke.';

  @override
  String get g29SettleOne => 'Ein Feld festlegen';

  @override
  String get g29Lines => 'Linien';

  @override
  String get g29Won => 'Die Form stimmt';

  @override
  String get g29NewShape => 'Neue Form';

  @override
  String g29ToMatch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Linien passen nicht.',
      one: 'Noch $count Linie passt nicht.',
    );
    return '$_temp0';
  }

  @override
  String g29ColumnClue(Object column, Object runs) {
    return 'Spalte $column, Vorgabe $runs';
  }

  @override
  String g29RowClue(Object row, Object runs) {
    return 'Zeile $row, Vorgabe $runs';
  }

  @override
  String get g29Zero => 'null';

  @override
  String get g29FilledState => 'gefüllt';

  @override
  String get g29Carved => 'weggeschnitzt';

  @override
  String get g30Objective =>
      'Fülle das Gitter so, dass jede Zeile und Spalte jede Ziffer einmal enthält und jeder Käfig sein Ziel trifft.';

  @override
  String get g30Rule1 => 'Tippe auf ein Feld, dann auf eine Ziffer.';

  @override
  String get g30Rule2 =>
      'Ein Käfig ist die fett umrandete Gruppe; seine Angabe nennt Ziel und Rechenart.';

  @override
  String get g30Rule3 => 'Subtraktion und Division gehen in beide Richtungen.';

  @override
  String get g30Rule4 =>
      'Ein Käfig mit nur einer Zahl enthält genau diese Ziffer.';

  @override
  String get g30Tip1 =>
      'Käfige mit einem Feld sind geschenkt – fülle sie zuerst.';

  @override
  String get g30Tip2 =>
      'Ein Zwei-Felder-Käfig mit großem Produkt hat meist wenige Möglichkeiten.';

  @override
  String get g30FillOne => 'Ein Feld füllen';

  @override
  String get g30Cages => 'Käfige';

  @override
  String get g30Won => 'Alle Käfige gehen auf';

  @override
  String g30Holds(Object target) {
    return 'Dieses Feld enthält $target.';
  }

  @override
  String g30Makes(Object target, Object count) {
    return 'Dieser Käfig ergibt $target aus $count Feldern.';
  }

  @override
  String g30CageAnchor(Object label) {
    return 'Käfig $label';
  }

  @override
  String get commonCpu => 'CPU';

  @override
  String get commonComputerWins => 'Der Computer gewinnt.';

  @override
  String get commonComputerThinking => 'Der Computer denkt nach…';

  @override
  String get commonDraw => 'Unentschieden.';

  @override
  String get commonYourTurnBlack => 'Du bist dran – du spielst Schwarz.';

  @override
  String get commonWinningLine => 'Gewinnreihe';

  @override
  String get commonSelected => 'ausgewählt';

  @override
  String get commonCanMoveHere => 'hierhin ziehbar';

  @override
  String get commonPuzzle => 'Rätsel';

  @override
  String get g31Objective =>
      'Finde heraus, für welche Ziffer jeder Buchstabe steht, damit die Summe stimmt.';

  @override
  String get g31Rule1 =>
      'Tippe auf einen Buchstaben und dann auf eine Ziffer, um sie zuzuweisen.';

  @override
  String get g31Rule2 => 'Jeder Buchstabe bekommt eine andere Ziffer.';

  @override
  String get g31Rule3 => 'Kein Wort darf mit null beginnen.';

  @override
  String get g31Rule4 => 'Das Rätsel ist gelöst, wenn die Addition stimmt.';

  @override
  String get g31Tip1 =>
      'Der erste Buchstabe eines längeren Ergebnisses ist fast immer 1.';

  @override
  String get g31Tip2 =>
      'Beginne mit der rechten Spalte – dort kommt kein Übertrag an.';

  @override
  String get g31ChoosePuzzle => 'Rätsel wählen';

  @override
  String get g31RevealLetter => 'Einen Buchstaben aufdecken';

  @override
  String get g31Letters => 'Buchstaben';

  @override
  String g31Solved(Object puzzle) {
    return '$puzzle – gelöst';
  }

  @override
  String g31PuzzleLabel(Object puzzle) {
    return 'Rätsel: $puzzle';
  }

  @override
  String get g31AssignAll =>
      'Weise jedem Buchstaben eine Ziffer zu, um die Summe zu prüfen.';

  @override
  String g31Correct(Object total) {
    return '$total – richtig';
  }

  @override
  String g31Wrong(Object total, Object target) {
    return '$total, aber das Ergebnis lautet $target';
  }

  @override
  String g31Letter(Object letter) {
    return 'Buchstabe $letter';
  }

  @override
  String get g31Unassigned => 'nicht zugewiesen';

  @override
  String get g31InUse => 'vergeben';

  @override
  String get g32Objective =>
      'Ordne die Zahlen so an, dass jede Zeile, jede Spalte und beide Diagonalen dieselbe Summe ergeben.';

  @override
  String get g32Rule1 =>
      'Tippe auf ein Feld und dann auf eine Zahl, um sie einzusetzen.';

  @override
  String get g32Rule2 => 'Jede Zahl wird genau einmal verwendet.';

  @override
  String get g32Rule3 =>
      'Dunkle Felder sind vorgegeben und lassen sich nicht ändern.';

  @override
  String get g32Rule4 =>
      'Eine Zahl, die schon auf dem Brett steht, wandert, wenn du sie erneut setzt.';

  @override
  String get g32Tip1 =>
      'Im 3×3 steht in der Mitte immer die mittlere Zahl, die 5.';

  @override
  String get g32Tip2 =>
      'Eine volle Linie mit falscher Summe wird rot angezeigt.';

  @override
  String g32LevelOption(Object rows, Object cols, Object total) {
    return '$rows×$cols · Summe $total';
  }

  @override
  String get g32FillOne => 'Ein Feld ausfüllen';

  @override
  String get g32Placed => 'Gesetzt';

  @override
  String get g32Lines => 'Linien';

  @override
  String g32Won(Object total) {
    return 'Jede Linie ergibt $total';
  }

  @override
  String g32MustSum(Object total) {
    return 'Jede Linie muss $total ergeben.';
  }

  @override
  String get g32Given => 'vorgegeben';

  @override
  String get g32LineWrong => 'Linie falsch';

  @override
  String g32Number(Object number) {
    return 'Zahl $number';
  }

  @override
  String get g32PlacedState => 'gesetzt';

  @override
  String get g33Objective =>
      'Finde heraus, was die Schaltung bei den vorgegebenen Eingängen ausgibt.';

  @override
  String get g33Rule1 =>
      'Jede Runde gibt die Eingangsbits vor. Verfolge sie durch die Gatter.';

  @override
  String get g33Rule2 => 'Sag dann die Ausgabe voraus: tippe auf 0 oder 1.';

  @override
  String get g33Rule3 =>
      'Sobald du antwortest, leuchten die Leitungen auf und zeigen, was wirklich passiert ist.';

  @override
  String g33Rule4(Object count) {
    return 'Richtige Antworten in Folge ergeben eine Serie. Nach den $count handgemachten Schaltungen kommt Zufallsschaltung: jede Runde eine neue.';
  }

  @override
  String get g33Tip1 =>
      'Arbeite von oben nach unten und notiere jede Leitung unterwegs.';

  @override
  String get g33Tip2 =>
      'NAND und NOR sind einfach AND und OR mit umgedrehtem Ergebnis.';

  @override
  String get g33ChooseCircuit => 'Schaltung wählen';

  @override
  String get g33RandomOption => 'Zufallsschaltung (jede Runde neu)';

  @override
  String get g33RandomCircuit => 'Zufallsschaltung';

  @override
  String g33HalfAdder(Object formula) {
    return 'Halbaddierer-Übertrag: $formula';
  }

  @override
  String get g33Majority => 'Mehrheit: zwei oder mehr Eingänge sind 1';

  @override
  String g33Correct(Object value) {
    return 'Richtig – die Ausgabe ist $value';
  }

  @override
  String g33WrongOutput(Object value, Object guess) {
    return 'Die Ausgabe ist $value, nicht $guess';
  }

  @override
  String get g33NextCircuit => 'Nächste Schaltung';

  @override
  String g33Depth(num count, Object depth) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tiefe $depth · $count Gatter',
      one: 'Tiefe $depth · $count Gatter',
    );
    return '$_temp0';
  }

  @override
  String get g33Another => 'Andere Schaltung';

  @override
  String get g33NewInputs => 'Neue Eingänge, gleiche Schaltung';

  @override
  String g33Input(Object name, Object value) {
    return 'Eingang $name, $value';
  }

  @override
  String g33Step(Object wire, Object gate, Object inputs) {
    return '$wire: $gate von $inputs';
  }

  @override
  String g33TwoInputs(Object a, Object b) {
    return '$a und $b';
  }

  @override
  String get g33Question => 'Was gibt die Schaltung aus?';

  @override
  String g33Answer(Object value) {
    return 'Antwort $value';
  }

  @override
  String get g33HintAnd => 'Die Ausgabe ist nur 1, wenn beide Eingänge 1 sind.';

  @override
  String get g33HintOr =>
      'Die Ausgabe ist 1, wenn mindestens ein Eingang 1 ist.';

  @override
  String get g33HintNot =>
      'Die Ausgabe ist das Gegenteil von A. B ist nicht angeschlossen.';

  @override
  String get g33HintXor =>
      'Die Ausgabe ist 1, wenn die Eingänge verschieden sind.';

  @override
  String get g33HintNand =>
      'Die Ausgabe ist nur 0, wenn beide Eingänge 1 sind.';

  @override
  String get g33HintAndOr =>
      'Verknüpfe die ersten beiden mit AND, dann das Ergebnis mit C per OR.';

  @override
  String get g33HintAndBOrC =>
      'Verknüpfe die letzten beiden mit OR, dann das Ergebnis mit A per AND.';

  @override
  String get g33HintNotXor => 'Kehre zuerst A um, dann XOR mit B.';

  @override
  String get g33HintXorNotC =>
      'A und B müssen verschieden sein, und C muss 0 sein.';

  @override
  String get g33HintNor => 'NOR ist nur 1, wenn beide Eingänge 0 sind.';

  @override
  String get g33HintHalfAdder => 'A muss 1 sein und genau einer von B oder C.';

  @override
  String get g33HintMajority =>
      'Die Ausgabe ist 1, wenn mindestens zwei der drei Eingänge 1 sind.';

  @override
  String get g33HintRandom =>
      'Arbeite Gatter für Gatter und notiere jede Leitung.';

  @override
  String get g34Objective =>
      'Nimm Objekte von den Haufen. Was das letzte bedeutet, legt die gewählte Regel fest.';

  @override
  String get g34Rule1 =>
      'Nimm in deinem Zug beliebig viele Objekte von einem einzigen Haufen.';

  @override
  String get g34Rule2 => 'Du musst mindestens eins nehmen.';

  @override
  String get g34Rule3 =>
      'Der Computer spielt perfektes Nim – er lässt keinen Sieg aus.';

  @override
  String get g34Rule4 =>
      'Wechsle im Menü zwischen „Letzter gewinnt“ und „Letzter verliert“.';

  @override
  String get g34Tip1 =>
      'Eine Stellung ist für dich verloren, wenn das XOR aller Haufen null ist.';

  @override
  String get g34Tip2 =>
      'Hinterlasse dem Computer lieber eine ausgeglichene Stellung, statt gierig zu nehmen.';

  @override
  String g34TakeFrom(Object pile) {
    return 'Nimm von Haufen $pile.';
  }

  @override
  String g34ComputerTook(Object count, Object pile) {
    return 'Der Computer nahm $count von Haufen $pile.';
  }

  @override
  String get g34TapPile => 'Tippe auf einen Haufen, um davon zu nehmen.';

  @override
  String get g34ScoringRule => 'Gewinnregel';

  @override
  String get g34Left => 'Übrig';

  @override
  String get g34WonBanner => 'Du hast einen perfekten Spieler besiegt';

  @override
  String get g34LostNormal => 'Der Computer nahm das letzte Objekt';

  @override
  String get g34LostMisere => 'Dir blieb das letzte Objekt';

  @override
  String g34Pile(num count, Object pile) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Haufen $pile, $count Objekte',
      one: 'Haufen $pile, $count Objekt',
    );
    return '$_temp0';
  }

  @override
  String g34Take(Object count) {
    return '$count nehmen';
  }

  @override
  String get g34RuleNormal => 'Letzter gewinnt';

  @override
  String get g34RuleNormalDesc => 'Nimm das letzte Objekt, um zu gewinnen.';

  @override
  String get g34RuleMisere => 'Letzter verliert';

  @override
  String get g34RuleMisereDesc =>
      'Wer das letzte Objekt nehmen muss, verliert.';

  @override
  String get g35Objective => 'Schließe mehr Kästchen als der Computer.';

  @override
  String get g35Rule1 =>
      'Tippe zwischen zwei Punkte, um die Linie zu ziehen, die deinem Finger am nächsten ist.';

  @override
  String get g35Rule2 =>
      'Wer die vierte Seite eines Kästchens schließt, bekommt es – und ist noch einmal dran.';

  @override
  String get g35Rule3 => 'Das Spiel endet, wenn alle Linien gezogen sind.';

  @override
  String get g35Rule4 => 'Wer die meisten Kästchen hat, gewinnt.';

  @override
  String get g35Tip1 =>
      'Zieh nicht die dritte Seite eines Kästchens: Damit schenkst du es her.';

  @override
  String get g35Tip2 =>
      'Gegen Ende verschenkt das Öffnen der kürzesten Kette die wenigsten Kästchen.';

  @override
  String get g35YourTurn => 'Du bist dran – tippe zwischen zwei Punkte.';

  @override
  String g35Level(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gleichstand mit je $count Kästchen',
      one: 'Gleichstand mit je $count Kästchen',
    );
    return '$_temp0';
  }

  @override
  String g35EdgeAcross(Object row, Object col) {
    return 'Waagerechte Linie ab Zeile $row, Spalte $col';
  }

  @override
  String g35EdgeDown(Object row, Object col) {
    return 'Senkrechte Linie ab Zeile $row, Spalte $col';
  }

  @override
  String get g35Drawn => 'gezogen';

  @override
  String get g35Open => 'offen';

  @override
  String get g36Objective =>
      'Bring deine Zeichen vor dem Computer in eine Reihe.';

  @override
  String get g36Rule1 => 'Du bist X und beginnst immer.';

  @override
  String get g36Rule2 =>
      'Tippe auf ein leeres Feld, um dein Zeichen zu setzen.';

  @override
  String get g36Rule3 =>
      'Klassisch braucht drei in einer Reihe; Gomoku vier auf einem 5×5-Brett.';

  @override
  String get g36Rule4 =>
      'Eine Reihe darf waagerecht, senkrecht oder diagonal verlaufen.';

  @override
  String get g36Tip1 =>
      'Auf 3×3 spielt der Computer perfekt – mehr als ein Unentschieden ist nicht drin.';

  @override
  String get g36Tip2 =>
      'Auf 3×3 ist die Mitte als erster Zug die stärkste Eröffnung.';

  @override
  String get g36YourTurn => 'Du bist dran – du bist X.';

  @override
  String get g36Variant => 'Variante';

  @override
  String get g36WinDrawLoss => 'S/U/N';

  @override
  String get g36DrawBanner => 'Niemand konnte eine Reihe erzwingen';

  @override
  String get g36Won => 'Du warst zuerst dran';

  @override
  String get g36Lost => 'Der Computer war zuerst dran';

  @override
  String get g36Gomoku => 'Gomoku 5×5';

  @override
  String get g37Objective =>
      'Bring fünf deiner Steine vor dem Computer in eine Reihe.';

  @override
  String get g37Rule1 => 'Du spielst Schwarz (●) und beginnst immer.';

  @override
  String get g37Rule2 =>
      'Tippe auf einen Schnittpunkt, um einen Stein zu setzen.';

  @override
  String get g37Rule3 =>
      'Die Fünferreihe darf waagerecht, senkrecht oder diagonal verlaufen.';

  @override
  String get g37Rule4 => 'Steine werden nie geschlagen oder entfernt.';

  @override
  String get g37Tip1 =>
      'Eine offene Drei – drei Steine mit Platz an beiden Enden – wird zu einer unaufhaltsamen Vier, wenn man sie ignoriert.';

  @override
  String get g37Tip2 =>
      'Achte auf beide Enden jeder Reihe; eine beidseitig blockierte Reihe erreicht nie fünf.';

  @override
  String get g37Tip3 =>
      'Rückgängig nimmt deinen Zug und die Antwort des Computers zusammen zurück.';

  @override
  String get g37Full => 'Das Brett ist voll – unentschieden.';

  @override
  String get g37WinLoss => 'S/N';

  @override
  String get g37DrawBanner => 'Keiner schaffte fünf';

  @override
  String get g37Won => 'Fünf in einer Reihe';

  @override
  String get g37Lost => 'Der Computer hatte zuerst fünf';

  @override
  String get g37BlackStone => 'schwarzer Stein';

  @override
  String get g37WhiteStone => 'weißer Stein';

  @override
  String get g38Objective =>
      'Beende das Spiel mit mehr Steinen auf dem Brett als der Computer.';

  @override
  String get g38Rule1 => 'Du spielst Schwarz (●) und beginnst immer.';

  @override
  String get g38Rule2 =>
      'Ein Zug muss eine Reihe gegnerischer Steine zwischen dem gesetzten und einem eigenen Stein einschließen.';

  @override
  String get g38Rule3 =>
      'Jeder eingeschlossene Stein wechselt zu deiner Farbe, in alle Richtungen zugleich.';

  @override
  String get g38Rule4 =>
      'Ohne legalen Zug musst du passen, und die andere Seite ist wieder dran.';

  @override
  String get g38Rule5 => 'Das Spiel endet, wenn keine Seite mehr ziehen kann.';

  @override
  String get g38Tip1 =>
      'Ecken lassen sich nie zurückdrehen – sie sind die stärksten Felder des Bretts.';

  @override
  String get g38Tip2 =>
      'Meide die Felder neben einer leeren Ecke; sie verschenken sie meist.';

  @override
  String get g38Tip3 =>
      'Eine große frühe Führung ist eine Falle. Weniger Steine im Mittelspiel bedeuten oft mehr Möglichkeiten später.';

  @override
  String g38DrawEach(Object count) {
    return 'Unentschieden – je $count.';
  }

  @override
  String g38YouWin(Object you, Object cpu) {
    return 'Du gewinnst $you:$cpu.';
  }

  @override
  String g38ComputerWins(Object cpu, Object you) {
    return 'Der Computer gewinnt $cpu:$you.';
  }

  @override
  String get g38Passed =>
      'Der Computer hatte keinen Zug – du bist wieder dran.';

  @override
  String get g38DrawBanner => 'Das Brett ist genau geteilt';

  @override
  String get g38Won => 'Du hast mehr Steine';

  @override
  String get g38Lost => 'Der Computer hat mehr Steine';

  @override
  String get g38BlackDisc => 'schwarzer Stein';

  @override
  String get g38WhiteDisc => 'weißer Stein';

  @override
  String get g38Playable => 'spielbar';

  @override
  String get g39Objective =>
      'Finde den Zug, der Matt erzwingt. Weiß zieht immer zuerst.';

  @override
  String get g39Rule1 =>
      'Tippe auf eine deiner Figuren und dann auf ihr Zielfeld.';

  @override
  String get g39Rule2 =>
      'Die Felder, die sie regelgerecht erreichen kann, werden markiert.';

  @override
  String get g39Rule3 =>
      'Ein Matt in 1 braucht einen Zug; ein Matt in 2 einen zweiten nach der Antwort von Schwarz.';

  @override
  String get g39Rule4 =>
      'Jeder Zug, der wirklich mattsetzt, zählt – nicht nur eine gespeicherte Lösung.';

  @override
  String get g39Tip1 =>
      'Suche zuerst nach Schachgeboten und frage dann, welches der König nicht beantworten kann.';

  @override
  String get g39Tip2 =>
      'Ein König ohne Fluchtfelder wird oft mattgesetzt, weil ihn seine eigenen Figuren einsperren.';

  @override
  String get g39Tip3 =>
      '„Lösung zeigen“ spielt die Lösung vor, wenn du sie lieber sehen willst.';

  @override
  String get g39Solved => 'Schachmatt – gut gespielt.';

  @override
  String get g39FinishIt => 'Jetzt mach es fertig.';

  @override
  String g39Replied(Object move) {
    return 'Schwarz antwortete $move. Jetzt mach es fertig.';
  }

  @override
  String get g39Wrong => 'Das war es nicht – versuch es noch einmal.';

  @override
  String get g39Puzzles => 'Rätsel';

  @override
  String g39AllOption(Object count) {
    return 'Alle Rätsel ($count)';
  }

  @override
  String g39MateIn1Option(Object count) {
    return 'Matt in einem Zug ($count)';
  }

  @override
  String g39MateIn2Option(Object count) {
    return 'Matt in zwei Zügen – schwerer ($count)';
  }

  @override
  String get g39Reveal => 'Lösung zeigen';

  @override
  String get g39MateIn1 => 'Matt in einem Zug';

  @override
  String get g39MateIn2 => 'Matt in zwei Zügen';

  @override
  String get g39Previous => 'Vorheriges Rätsel';

  @override
  String get g39Next => 'Nächstes Rätsel';

  @override
  String g39Title1(Object piece) {
    return 'Matt in 1 – $piece';
  }

  @override
  String g39Title2(Object piece) {
    return 'Matt in 2 – $piece';
  }

  @override
  String g39Hint1(Object piece, Object square) {
    return 'Schlüsselfigur: $piece auf $square. Einer ihrer Züge entscheidet sofort.';
  }

  @override
  String g39Hint2(Object piece, Object square) {
    return 'Schlüsselfigur: $piece auf $square. Beginne mit ihr – jede schwarze Antwort läuft ins Matt.';
  }

  @override
  String get g39King => 'König';

  @override
  String get g39Queen => 'Dame';

  @override
  String get g39Rook => 'Turm';

  @override
  String get g39Bishop => 'Läufer';

  @override
  String get g39Knight => 'Springer';

  @override
  String get g39Pawn => 'Bauer';

  @override
  String get g39WhiteKing => 'weißer König';

  @override
  String get g39WhiteQueen => 'weiße Dame';

  @override
  String get g39WhiteRook => 'weißer Turm';

  @override
  String get g39WhiteBishop => 'weißer Läufer';

  @override
  String get g39WhiteKnight => 'weißer Springer';

  @override
  String get g39WhitePawn => 'weißer Bauer';

  @override
  String get g39BlackKing => 'schwarzer König';

  @override
  String get g39BlackQueen => 'schwarze Dame';

  @override
  String get g39BlackRook => 'schwarzer Turm';

  @override
  String get g39BlackBishop => 'schwarzer Läufer';

  @override
  String get g39BlackKnight => 'schwarzer Springer';

  @override
  String get g39BlackPawn => 'schwarzer Bauer';

  @override
  String get g40Objective =>
      'Schlage alle Steine des Computers oder lass ihm keinen Zug.';

  @override
  String get g40Rule1 => 'Du spielst Rot und beginnst, das Brett hinauf.';

  @override
  String get g40Rule2 =>
      'Steine ziehen ein Feld diagonal auf ein dunkles Feld.';

  @override
  String get g40Rule3 =>
      'Überspringe einen benachbarten gegnerischen Stein, um ihn zu schlagen.';

  @override
  String get g40Rule4 =>
      'Schlagen ist Pflicht – gibt es einen Sprung, musst du ihn machen.';

  @override
  String get g40Rule5 =>
      'Ein Sprung, der weitergehen kann, muss im selben Zug weitergehen.';

  @override
  String get g40Rule6 =>
      'Wer die gegnerische Grundreihe erreicht, wird zur Dame, und eine Dame zieht in beide Richtungen.';

  @override
  String get g40Tip1 =>
      'Weil Schlagen Pflicht ist, kann ein Opfer den Computer dorthin locken, wo er nicht hinwollte.';

  @override
  String get g40Tip2 =>
      'Wer seine Grundreihe hält, verhindert, dass der Computer Damen bekommt.';

  @override
  String get g40Tip3 =>
      'Ohne Schlagen oder Steinzug in 80 Zügen endet das Spiel unentschieden.';

  @override
  String get g40DrawStatus => 'Unentschieden – schon lange kein Fortschritt.';

  @override
  String get g40KeepJumping => 'Spring weiter – du musst.';

  @override
  String get g40MustCapture => 'Du musst schlagen.';

  @override
  String get g40YourTurn => 'Du bist dran – du spielst Rot.';

  @override
  String get g40DrawBanner => 'Keine Seite kam voran';

  @override
  String get g40Won => 'Du hast das Brett leergeräumt';

  @override
  String get g40Lost => 'Der Computer hat das Brett leergeräumt';

  @override
  String get g40RedPiece => 'roter Stein';

  @override
  String get g40RedKing => 'rote Dame';

  @override
  String get g40BlackPiece => 'schwarzer Stein';

  @override
  String get g40BlackKing => 'schwarze Dame';

  @override
  String get g40Movable => 'ziehbar';
}
