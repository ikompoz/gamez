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
  String get game05Name => 'Fallende Blöcke';

  @override
  String get game06Name => '15-Puzzle';

  @override
  String get game07Name => 'Vier in einer Reihe';

  @override
  String get game08Name => 'Nonogramm';

  @override
  String get game09Name => 'Worträtsel';

  @override
  String get game10Name => 'Lichter aus';

  @override
  String get game11Name => 'Codeknacker';

  @override
  String get game12Name => 'Farbflut';

  @override
  String get game13Name => 'Farbflüsse';

  @override
  String get game14Name => 'Sokoban';

  @override
  String get game15Name => 'Rohre';

  @override
  String get game16Name => 'Farbecho';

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
  String get game30Name => 'Rechenkäfige';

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
  String get game75Name => 'Rauten-Solitär';

  @override
  String get game76Name => 'Stoßzeit';

  @override
  String get game77Name => 'Blockflucht';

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
  String get commonShaded => 'schattiert';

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
  String get commonBlank => 'leer';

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
  String get commonWall => 'Wand';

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
  String get commonPlaced => 'Gesetzt';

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
  String get commonPuzzlePrevious => 'Vorheriges Rätsel';

  @override
  String get commonPuzzleNext => 'Nächstes Rätsel';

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

  @override
  String commonColumn(Object column) {
    return 'Spalte $column';
  }

  @override
  String commonColumnCard(Object column, Object position) {
    return 'Spalte $column, Karte $position';
  }

  @override
  String get commonFaceDown => 'verdeckt';

  @override
  String commonFoundation(Object suit) {
    return 'Ablage $suit';
  }

  @override
  String commonCardName(Object rank, Object suit) {
    return '$suit $rank';
  }

  @override
  String get commonRankAce => 'Ass';

  @override
  String get commonRankJack => 'Bube';

  @override
  String get commonRankQueen => 'Dame';

  @override
  String get commonRankKing => 'König';

  @override
  String get commonSuitSpades => 'Pik';

  @override
  String get commonSuitHearts => 'Herz';

  @override
  String get commonSuitDiamonds => 'Karo';

  @override
  String get commonSuitClubs => 'Kreuz';

  @override
  String get commonHome => 'Abgelegt';

  @override
  String get commonNewDeal => 'Neu geben';

  @override
  String get commonAllFoundations => 'Alle vier Ablagen sind vollständig.';

  @override
  String get commonTapDestination => 'Tippe auf das Ziel der Karte.';

  @override
  String get commonHint => 'Tipp';

  @override
  String get commonOpponent => 'Gegner';

  @override
  String commonPlayingLevel(Object level) {
    return 'Stufe: $level';
  }

  @override
  String get commonNotRecordedHint =>
      'Nicht gewertet – du hast einen Tipp genutzt';

  @override
  String get commonLeft => 'Übrig';

  @override
  String get commonGiven => 'vorgegeben';

  @override
  String get commonPlayable => 'spielbar';

  @override
  String get g41Objective =>
      'Räume alle 144 Steine ab, indem du gleiche Paare nimmst.';

  @override
  String get g41Rule1 =>
      'Ein Stein ist frei, wenn nichts auf ihm liegt und seine linke oder rechte Seite frei ist.';

  @override
  String get g41Rule2 =>
      'Tippe auf zwei freie gleiche Steine, um sie zu nehmen.';

  @override
  String get g41Rule3 =>
      'Jede Blume passt zu jeder anderen Blume, jede Jahreszeit zu jeder Jahreszeit.';

  @override
  String get g41Rule4 =>
      'Wenn nichts mehr geht, mischt „Mischen“ die übrigen Steine neu.';

  @override
  String get g41Tip1 =>
      'Jedes Spiel ist lösbar, aber nicht jeder erlaubte Zug führt zum Sieg.';

  @override
  String get g41Tip2 =>
      'Nimm zuerst Steine von oben und von den Enden – sie geben am meisten frei.';

  @override
  String get g41Tip3 =>
      'Rückgängig hilft, wenn du feststeckst; ein Tipp zeigt ein Paar, das noch zum Ziel führt.';

  @override
  String get g41Cleared => 'Brett abgeräumt.';

  @override
  String get g41NoMovesUndo =>
      'Keine Züge mehr – rückgängig machen oder mischen.';

  @override
  String get g41NoMovesShuffle =>
      'Keine Züge mehr – misch, um weiterzuspielen.';

  @override
  String g41TilesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Steine.',
      one: 'Noch $count Stein.',
    );
    return '$_temp0';
  }

  @override
  String get g41Shuffle => 'Mischen';

  @override
  String get g41Shuffles => 'Gemischt';

  @override
  String get g41NoShuffle => 'Ohne Mischen abgeräumt';

  @override
  String g41ClearedShuffles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Abgeräumt mit $count-mal Mischen',
      one: 'Abgeräumt mit $count-mal Mischen',
    );
    return '$_temp0';
  }

  @override
  String g41Tile(Object slot) {
    return 'Stein $slot';
  }

  @override
  String get g41Free => 'frei';

  @override
  String get g41Blocked => 'blockiert';

  @override
  String get g41Hinted => 'empfohlen';

  @override
  String g41Circles(Object number) {
    return 'Kreise $number';
  }

  @override
  String g41Bamboo(Object number) {
    return 'Bambus $number';
  }

  @override
  String g41Characters(Object number) {
    return 'Zeichen $number';
  }

  @override
  String get g41WindEast => 'Ostwind';

  @override
  String get g41WindSouth => 'Südwind';

  @override
  String get g41WindWest => 'Westwind';

  @override
  String get g41WindNorth => 'Nordwind';

  @override
  String get g41DragonRed => 'Roter Drache';

  @override
  String get g41DragonGreen => 'Grüner Drache';

  @override
  String get g41DragonWhite => 'Weißer Drache';

  @override
  String g41Flower(Object number) {
    return 'Blume $number';
  }

  @override
  String g41Season(Object number) {
    return 'Jahreszeit $number';
  }

  @override
  String get g42Objective =>
      'Baue alle vier Ablagen vom Ass bis zum König auf.';

  @override
  String get g42Rule1 =>
      'Tippe auf eine Karte, um sie aufzunehmen, dann auf ihr Ziel. Rückgängig nimmt einen Zug zurück und zählt selbst als Zug.';

  @override
  String get g42Rule2 =>
      'Auf dem Tableau werden Karten absteigend in wechselnden Farben gelegt.';

  @override
  String get g42Rule3 => 'Nur ein König darf eine leere Spalte beginnen.';

  @override
  String get g42Rule4 =>
      'Eine Kartenfolge bewegt sich nur gemeinsam, wenn sie schon geordnet ist.';

  @override
  String get g42Rule5 =>
      'Tippe auf den Stapel, um eine Karte aufzudecken – oder drei auf einmal, von denen nur die oberste spielbar ist, wenn du im Menü „Drei ziehen“ wählst. Ist der Stapel leer, wird er neu verwendet.';

  @override
  String get g42Tip1 =>
      'Decke verdeckte Karten früh auf – eine verschüttete Spalte ist Ballast.';

  @override
  String get g42Tip2 =>
      'Eine Karte zu früh abzulegen, kann eine andere festsetzen, die sie gebraucht hätte. Du kannst sie jederzeit zurückholen.';

  @override
  String get g42Tip3 =>
      'Sobald alle Karten offen liegen, übernimmt „Fertigstellen“.';

  @override
  String get g42EveryCardUp => 'Alle Karten liegen offen – bring es zu Ende.';

  @override
  String g42HomeCount(Object count) {
    return '$count von 52 abgelegt.';
  }

  @override
  String get g42Draw => 'Ziehen';

  @override
  String get g42DrawOne => 'Eine Karte ziehen';

  @override
  String get g42DrawThree => 'Drei ziehen – schwerer';

  @override
  String get g42Finish => 'Fertigstellen';

  @override
  String get g42StockRecycle => 'Stapel leer, tippen zum Neuverwenden';

  @override
  String g42Stock(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Stapel, $count Karten',
      one: 'Stapel, $count Karte',
    );
    return '$_temp0';
  }

  @override
  String get g42Waste => 'Ablagestapel';

  @override
  String get g43Objective =>
      'Baue alle vier Ablagen vom Ass bis zum König auf.';

  @override
  String get g43Rule1 =>
      'Alle Karten liegen von Anfang an offen – nichts ist verborgen.';

  @override
  String get g43Rule2 =>
      'Rückgängig nimmt einen Zug zurück und zählt selbst als Zug.';

  @override
  String get g43Rule3 =>
      'Auf dem Tableau werden Karten absteigend in wechselnden Farben gelegt.';

  @override
  String get g43Rule4 => 'Jede Karte darf eine leere Spalte beginnen.';

  @override
  String get g43Rule5 => 'Eine freie Zelle hält eine Karte.';

  @override
  String get g43Rule6 =>
      'Eine Folge bewegt sich nur, wenn die freien Zellen sie Karte für Karte tragen könnten.';

  @override
  String get g43Tip1 =>
      'Das Zuglimit ist (freie Zellen + 1) × 2 je leerer Spalte – freie Zellen sind also das, was überhaupt Züge erlaubt.';

  @override
  String get g43Tip2 =>
      'Eine Spalte zu leeren ist mehr wert, als es aussieht – es verdoppelt, was du verschieben kannst.';

  @override
  String get g43Tip3 =>
      'Fast jedes Spiel ist gewinnbar – eine Sackgasse ist meist ein falscher Zug, kein Pech.';

  @override
  String get g43NoMoves => 'Keine Züge mehr – neu geben.';

  @override
  String g43Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du hältst $count Karten – tippe auf ein Ziel.',
      one: 'Du hältst $count Karte – tippe auf ein Ziel.',
    );
    return '$_temp0';
  }

  @override
  String g43CanMove(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du kannst $count Karten auf einmal bewegen.',
      one: 'Du kannst $count Karte auf einmal bewegen.',
    );
    return '$_temp0';
  }

  @override
  String g43FreeCell(Object number) {
    return 'Freie Zelle $number';
  }

  @override
  String get g44Objective =>
      'Bilde acht Folgen vom König bis zum Ass. Jede fertige Folge verlässt das Brett.';

  @override
  String get g44Rule1 =>
      'Lege eine Karte auf eine, die genau einen Rang höher ist – eine 7 auf eine 8.';

  @override
  String get g44Rule2 =>
      'Eine absteigende Folge bewegt sich als Einheit, wenn nichts auf ihr liegt.';

  @override
  String get g44Rule3 => 'Jede Karte darf eine leere Spalte beginnen.';

  @override
  String get g44Rule4 =>
      'Geben legt auf jede Spalte eine Karte, aber nur, wenn keine Spalte leer ist.';

  @override
  String get g44Rule5 => 'Wird eine verdeckte Karte frei, wird sie umgedreht.';

  @override
  String get g44Tip1 =>
      'Leere eine Spalte, wann immer es geht – nur dort kann ein König hin.';

  @override
  String get g44Tip2 =>
      'Prüfe vor dem Geben, ob jede Spalte die kommende Karte gebrauchen kann; ein nutzloses Geben ist schwer aufzuholen.';

  @override
  String get g44Tip3 =>
      'Rückgängig ist bis zum letzten Geben unbegrenzt, Ausprobieren kostet also nichts.';

  @override
  String get g44AllRuns => 'Alle acht Folgen sind fertig.';

  @override
  String get g44HoldingOne => 'Du hältst eine Karte – tippe auf ihr Ziel.';

  @override
  String g44Holding(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du hältst $count Karten – tippe auf ihr Ziel.',
      one: 'Du hältst $count Karte – tippe auf ihr Ziel.',
    );
    return '$_temp0';
  }

  @override
  String get g44Stuck => 'Keine Züge mehr und nichts rückgängig zu machen.';

  @override
  String get g44FillEmpty => 'Fülle die leere Spalte vor dem Geben.';

  @override
  String get g44NoMoves =>
      'Keine Züge mehr – rückgängig machen oder neu geben.';

  @override
  String g44DealsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count-mal geben',
      one: 'Noch $count-mal geben',
    );
    return '$_temp0';
  }

  @override
  String g44FaceDownCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Karten verdeckt.',
      one: '$count Karte verdeckt.',
    );
    return '$_temp0';
  }

  @override
  String get g44Runs => 'Folgen';

  @override
  String g44RunsCompleted(Object done, Object total) {
    return '$done von $total Folgen fertig';
  }

  @override
  String g44Deal(Object count) {
    return 'Geben ($count)';
  }

  @override
  String get g44CanDrop => 'hier ablegbar';

  @override
  String get g45Objective =>
      'Beende das Spiel mit mehr Steinen im Speicher als dein Gegner.';

  @override
  String get g45Rule1 =>
      'Tippe auf eine deiner sechs Mulden, um ihre Steine aufzunehmen.';

  @override
  String get g45Rule2 =>
      'Die Steine werden einzeln gegen den Uhrzeigersinn verteilt, in deinen Speicher, aber nie in den des Gegners.';

  @override
  String get g45Rule3 =>
      'Landet der letzte Stein in deinem Speicher, bist du noch einmal dran.';

  @override
  String get g45Rule4 =>
      'Landet er in einer leeren Mulde auf deiner Seite, gewinnst du ihn und alles aus der gegenüberliegenden Mulde.';

  @override
  String get g45Rule5 =>
      'Hat eine Seite keine Steine mehr, behält die andere den Rest.';

  @override
  String get g45Tip1 =>
      'Freie Züge lassen sich verketten – suche eine Mulde, deren Steine genau im Speicher enden, und dann gleich die nächste.';

  @override
  String get g45Tip2 =>
      'Eine leere Mulde auf deiner Seite ist eine Falle, die auf einen Fang wartet.';

  @override
  String get g45Tip3 =>
      'Achte darauf, was dein Zug gegenüber den leeren Mulden des Gegners stehen lässt.';

  @override
  String g45YouWin(Object you, Object opponent) {
    return 'Du gewinnst $you:$opponent.';
  }

  @override
  String g45OpponentWins(Object opponent, Object you) {
    return 'Der Gegner gewinnt $opponent:$you.';
  }

  @override
  String g45Draw(Object count) {
    return 'Unentschieden mit je $count.';
  }

  @override
  String get g45Thinking => 'Der Gegner denkt nach…';

  @override
  String g45Captured(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Steine gewonnen.',
      one: '$count Stein gewonnen.',
    );
    return '$_temp0';
  }

  @override
  String get g45FreeTurn => 'Freier Zug – noch einmal.';

  @override
  String get g45OpponentFreeTurn => 'Der Gegner hat einen freien Zug.';

  @override
  String get g45YourTurn => 'Du bist dran – tippe auf eine deiner Mulden.';

  @override
  String g45OpponentPit(Object number) {
    return 'Gegnerische Mulde $number';
  }

  @override
  String g45YourPit(Object number) {
    return 'Deine Mulde $number';
  }

  @override
  String g45Stones(num count, Object place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$place, $count Steine',
      one: '$place, $count Stein',
    );
    return '$_temp0';
  }

  @override
  String get g45YourStore => 'Dein Speicher';

  @override
  String get g45OpponentStore => 'Speicher des Gegners';

  @override
  String get g46Objective => 'Bring den ganzen Stapel auf einen anderen Stab.';

  @override
  String get g46Rule1 =>
      'Tippe auf einen Stab, um die oberste Scheibe zu heben, dann auf ihr Ziel.';

  @override
  String get g46Rule2 => 'Es bewegt sich immer nur eine Scheibe.';

  @override
  String get g46Rule3 => 'Eine Scheibe darf nie auf einer kleineren liegen.';

  @override
  String get g46Rule4 =>
      'Es zählt, auf einem der beiden anderen Stäbe fertig zu werden.';

  @override
  String get g46Tip1 =>
      'N Scheiben brauchen mindestens 2^N − 1 Züge: 7 für drei, 63 für sechs.';

  @override
  String get g46Tip2 =>
      'Um N Scheiben zu bewegen, musst du erst N−1 aus dem Weg räumen – das ganze Rätsel in einem Satz.';

  @override
  String get g46Tip3 =>
      'Rückgängig ist gratis – es zieht den Zug auch von deiner Zählung ab.';

  @override
  String g46SolvedPerfect(Object count) {
    return 'Gelöst in $count – so wenig wie möglich.';
  }

  @override
  String g46SolvedWasted(Object moves, Object wasted) {
    return 'Gelöst in $moves, $wasted mehr als nötig.';
  }

  @override
  String g46TryDisc(Object disc, Object from, Object to) {
    return 'Versuch Scheibe $disc: $from → $to.';
  }

  @override
  String get g46TapPeg => 'Tippe auf einen Stab, um sie abzulegen.';

  @override
  String g46MovesLeft(Object count) {
    return 'Von hier aus mindestens $count Züge.';
  }

  @override
  String get g46BestPossible => 'Bestwert';

  @override
  String g46PerfectBanner(Object count) {
    return 'Perfekt – $count Züge';
  }

  @override
  String g46FewestFor(Object count) {
    return 'So wenig wie möglich bei $count Scheiben';
  }

  @override
  String g46FewestIs(Object count) {
    return '$count ist das Minimum';
  }

  @override
  String get g46Discs => 'Scheiben';

  @override
  String g46Peg(Object name) {
    return 'Stab $name';
  }

  @override
  String g46PegDiscs(Object list) {
    return 'Scheiben $list';
  }

  @override
  String get g46HintTarget => 'Tipp-Ziel';

  @override
  String get g47Objective =>
      'Laufe von der Ecke oben links zum Stern unten rechts.';

  @override
  String get g47Rule1 =>
      'Wische über das Labyrinth oder nutze die Pfeiltasten, um ein Feld weiterzugehen.';

  @override
  String get g47Rule2 =>
      'Wände blockieren – du kannst nur durch eine Öffnung gehen.';

  @override
  String get g47Rule3 =>
      'Jedes Labyrinth hat zwischen zwei Feldern genau einen Weg.';

  @override
  String get g47Rule4 =>
      'Auch Schritte zurück zählen, ein falscher Weg kostet also doppelt.';

  @override
  String get g47Tip1 =>
      'Der Tipp zeigt den nächsten Schritt auf dem kürzesten Weg von deinem Standort aus, nicht vom Start.';

  @override
  String get g47Tip2 => 'Ein Lauf mit Tipp wird nicht als Bestwert gezählt.';

  @override
  String get g47Tip3 =>
      'Wer einer Wand auf einer Seite folgt, findet immer aus einem perfekten Labyrinth – selten auf dem kürzesten Weg.';

  @override
  String g47SolvedPerfect(Object count) {
    return 'Gelöst in $count Schritten – so wenig wie möglich.';
  }

  @override
  String g47SolvedOptimal(Object steps, Object optimal) {
    return 'Gelöst in $steps Schritten – $optimal wären möglich gewesen.';
  }

  @override
  String get g47RouteShown => 'Der Weg wird angezeigt.';

  @override
  String get g47KeepGoing => 'Weiter so.';

  @override
  String g47TryMoving(Object direction) {
    return 'Versuch es nach $direction.';
  }

  @override
  String g47StepsLeft(Object count) {
    return 'Von hier aus mindestens $count Schritte.';
  }

  @override
  String get g47BackToStart => 'Zurück zum Start';

  @override
  String get g47Steps => 'Schritte';

  @override
  String get g47Shortest => 'Kürzester';

  @override
  String g47PerfectBanner(Object count) {
    return 'Perfekter Weg – $count Schritte';
  }

  @override
  String g47SolvedBanner(Object count) {
    return 'Gelöst in $count Schritten';
  }

  @override
  String g47ShortestWas(Object count) {
    return 'Der kürzeste Weg hatte $count Schritte';
  }

  @override
  String get g47NewMaze => 'Neues Labyrinth';

  @override
  String g47Semantics(Object size, Object row, Object col, Object steps) {
    return 'Labyrinth, $size mal $size. Du bist in Zeile $row, Spalte $col. $steps Schritte bis zum Ziel.';
  }

  @override
  String get g47Solve => 'Lösen';

  @override
  String g47Move(Object direction) {
    return 'Nach $direction';
  }

  @override
  String get g47Blocked => 'blockiert';

  @override
  String get g48Objective =>
      'Sieh zu, wie zwei Suchalgorithmen den kürzesten Weg durch dasselbe Gitter finden – und wie verschieden sie arbeiten.';

  @override
  String get g48Rule1 =>
      'Zieh über das Gitter, um Wände zu zeichnen, oder tippe auf eine, um sie zu entfernen.';

  @override
  String get g48Rule2 => 'Die grüne Ecke ist der Start, die rote das Ziel.';

  @override
  String get g48Rule3 =>
      'Die Breitensuche breitet sich gleichmäßig in alle Richtungen aus.';

  @override
  String get g48Rule4 =>
      'A* nutzt die verbleibende Entfernung als Wegweiser und steuert so aufs Ziel zu.';

  @override
  String get g48Rule5 =>
      'Beide liefern immer einen kürzesten Weg – der Unterschied ist, wie viel Arbeit sie dafür brauchen.';

  @override
  String get g48Tip1 =>
      'Lass beide auf einem Gitter laufen, um den Unterschied zu sehen: A* prüft meist kaum mehr als halb so viele Felder.';

  @override
  String get g48Tip2 =>
      'Mauere einen Gang zu, und A* verliert seinen Vorteil – die Schätzung hilft nur, wenn die direkte Linie ungefähr stimmt.';

  @override
  String get g48Tip3 =>
      'Zufällige Gitter lassen immer einen Weg offen – eine Suche scheitert nur, wenn du ihn selbst schließt.';

  @override
  String get g48Searching => 'Suche läuft…';

  @override
  String g48DrawWalls(Object algorithm) {
    return 'Zeichne Wände und starte dann $algorithm.';
  }

  @override
  String get g48NoRouteRemove =>
      'Kein Weg – entferne eine Wand oder würfle neu.';

  @override
  String get g48NoRoute => 'Kein Weg zum Ziel.';

  @override
  String g48Fewer(Object algorithm, Object count, Object other) {
    return '$algorithm prüfte $count Felder weniger als $other.';
  }

  @override
  String g48More(Object algorithm, Object count, Object other) {
    return '$algorithm prüfte $count Felder mehr als $other.';
  }

  @override
  String get g48Same => 'Beide prüften gleich viele Felder.';

  @override
  String g48Found(Object steps, Object cells) {
    return 'Weg mit $steps Schritten gefunden, nach $cells geprüften Feldern.';
  }

  @override
  String get g48LookedAt => 'Geprüft';

  @override
  String get g48Route => 'Weg';

  @override
  String get g48BestAStar => 'Bestwert A*';

  @override
  String g48Run(Object algorithm) {
    return '$algorithm starten';
  }

  @override
  String get g48Random => 'Zufall';

  @override
  String get g48Clear => 'Leeren';

  @override
  String g48Summary(Object algorithm, Object cells, Object steps) {
    return '$algorithm prüfte $cells Felder, Weg $steps Schritte';
  }

  @override
  String g48Line(Object algorithm, Object cells, Object steps) {
    return '$algorithm: $cells Felder · $steps Schritte';
  }

  @override
  String g48Grid(Object walls, Object cells) {
    return 'Gitter, $walls Wände. $cells Felder durchsucht.';
  }

  @override
  String get g48NoRouteShown => 'Kein Weg angezeigt.';

  @override
  String g48RouteOf(Object steps) {
    return 'Weg mit $steps Schritten.';
  }

  @override
  String get g48BfsDesc => 'Sucht gleichmäßig in alle Richtungen.';

  @override
  String get g48AStarDesc => 'Steuert mit der Manhattan-Distanz aufs Ziel zu.';

  @override
  String get g49Objective =>
      'Verbinde die Inseln mit Brücken, sodass jede genau ihre Zahl hat und alle eine Gruppe bilden.';

  @override
  String get g49Rule1 =>
      'Tippe auf eine Insel und dann auf eine andere, um eine Brücke zu bauen.';

  @override
  String get g49Rule2 =>
      'Tippe dasselbe Paar erneut für eine Doppelbrücke und noch einmal zum Entfernen.';

  @override
  String get g49Rule3 =>
      'Brücken verlaufen waagerecht oder senkrecht – nie diagonal.';

  @override
  String get g49Rule4 =>
      'Brücken dürfen sich nicht kreuzen oder über eine Insel führen.';

  @override
  String get g49Rule5 =>
      'Eine Insel ist fertig, wenn ihre Brückenzahl ihrer Zahl entspricht.';

  @override
  String get g49Tip1 =>
      'Eine Insel mit 8 braucht in alle vier Richtungen zwei Brücken – die kannst du immer gefahrlos zuerst zeichnen.';

  @override
  String get g49Tip2 =>
      'Eine 1 neben einer 1 darf nie verbunden werden – sonst wäre das Paar vom Rest abgeschnitten.';

  @override
  String get g49Tip3 =>
      'Alle Zahlen zu erfüllen reicht nicht: Die Inseln müssen eine einzige Gruppe bilden.';

  @override
  String get g49Building => 'Rätsel wird gebaut…';

  @override
  String get g49Connected => 'Alle Inseln verbunden.';

  @override
  String g49NeedsMore(Object count) {
    return 'Tippe auf eine andere Insel – diese braucht noch $count.';
  }

  @override
  String get g49IslandDone =>
      'Diese Insel ist fertig. Tippe auf eine andere, um woanders zu verbinden.';

  @override
  String get g49NotConnected =>
      'Alle Zahlen erfüllt, aber nicht alle Inseln verbunden.';

  @override
  String g49IslandsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Inseln brauchen noch Brücken.',
      one: '$count Insel braucht noch Brücken.',
    );
    return '$_temp0';
  }

  @override
  String get g49ClearBridges => 'Brücken entfernen';

  @override
  String g49Island(Object row, Object col, Object needed, Object built) {
    return 'Insel in Zeile $row Spalte $col, braucht $needed, hat $built';
  }

  @override
  String get g49Done => 'fertig';

  @override
  String get g50Objective =>
      'Fülle jedes leere Feld mit 0 oder 1, ohne eine Regel zu brechen.';

  @override
  String get g50Rule1 =>
      'Tippe auf ein Feld zum Wechseln: leer, 0, 1, wieder leer.';

  @override
  String get g50Rule2 =>
      'Keine drei gleichen Ziffern dürfen nebeneinander stehen, waagerecht oder senkrecht.';

  @override
  String get g50Rule3 =>
      'Jede Zeile und jede Spalte hat gleich viele Nullen wie Einsen.';

  @override
  String get g50Rule4 =>
      'Keine zwei Zeilen und keine zwei Spalten dürfen gleich sein.';

  @override
  String get g50Rule5 =>
      'Vorgegebene Ziffern sind schattiert und lassen sich nicht ändern.';

  @override
  String get g50Tip1 =>
      'Ein Paar wie 0 0 erzwingt auf beiden Seiten eine 1 – danach solltest du zuerst suchen.';

  @override
  String get g50Tip2 =>
      'Eine Lücke zwischen zwei gleichen Ziffern, 1 _ 1, bekommt die andere Ziffer.';

  @override
  String get g50Tip3 =>
      'Hat eine Zeile schon alle Einsen, sind die übrigen Felder Nullen.';

  @override
  String get g50AllRules => 'Alle Regeln erfüllt.';

  @override
  String g50Breaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Felder brechen eine Regel.',
      one: '$count Feld bricht eine Regel.',
    );
    return '$_temp0';
  }

  @override
  String get g50FullWrong => 'Das Gitter ist voll, aber etwas stimmt nicht.';

  @override
  String commonCellsLeftToFill(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Felder auszufüllen.',
      one: 'Noch $count Feld auszufüllen.',
    );
    return '$_temp0';
  }

  @override
  String get commonHideMistakes => 'Fehler ausblenden';

  @override
  String get commonShowMistakes => 'Fehler anzeigen';

  @override
  String get commonClearEntries => 'Meine Eingaben löschen';

  @override
  String get commonRevealCell => 'Ein Feld aufdecken';

  @override
  String get commonBreaksRule => 'bricht eine Regel';

  @override
  String get g51Objective =>
      'Finde heraus, welches Haus welchen Wert jeder Kategorie hat – und beantworte dann die Frage.';

  @override
  String get g51Rule1 =>
      'Die Häuser stehen in einer Reihe, von links ab 1 nummeriert.';

  @override
  String get g51Rule2 =>
      'Klassisch ist das berühmte Rätsel mit fünf Häusern. Leicht, Mittel und Schwer stellen jedes Mal ein neues Rätsel mit 3, 4 oder 5 Häusern.';

  @override
  String get g51Rule3 =>
      'Jeder Wert kommt in genau einem Haus vor, daher wiederholt sich kein Wert in einer Zeile des Gitters.';

  @override
  String get g51Rule4 =>
      'Tippe auf ein Feld, um die Werte dieser Kategorie durchzugehen.';

  @override
  String get g51Rule5 =>
      'Die Hinweise reichen aus, um genau eine Anordnung festzulegen.';

  @override
  String get g51Tip1 =>
      '„Der Norweger wohnt im ersten Haus“ und „im mittleren Haus wird Milch getrunken“ legen jeweils sofort ein Feld fest – fang dort an.';

  @override
  String get g51Tip2 =>
      '„Neben“ heißt auf einer der beiden Seiten, „direkt links“ nicht.';

  @override
  String get g51Tip3 =>
      'Die Hinweisliste ist immer einen Tipp entfernt und hebt die hervor, denen dein Gitter gerade widerspricht.';

  @override
  String g51Solved(Object question, Object answer) {
    return '$question $answer.';
  }

  @override
  String g51CluesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Hinweise werden verletzt.',
      one: '$count Hinweis wird verletzt.',
    );
    return '$_temp0';
  }

  @override
  String get g51ValueTwice => 'Ein Wert steht zweimal in derselben Zeile.';

  @override
  String g51CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Felder herauszufinden.',
      one: 'Noch $count Feld herauszufinden.',
    );
    return '$_temp0';
  }

  @override
  String get g51RiddleMenu => 'Rätsel';

  @override
  String get g51ClassicOption => 'Klassisch (5 Häuser)';

  @override
  String g51SizeOption(Object level, Object houses) {
    return '$level ($houses Häuser, jedes Mal neu)';
  }

  @override
  String get g51ClearGrid => 'Gitter leeren';

  @override
  String get g51StopChecking => 'Prüfen beenden';

  @override
  String get g51CheckWork => 'Meine Lösung prüfen';

  @override
  String get g51StartOver => 'Neu beginnen';

  @override
  String get g51NewRiddle => 'Neues Rätsel';

  @override
  String get g51ClassicLine => 'Klassisches Rätsel · 5 Häuser';

  @override
  String g51SizeLine(Object level, Object houses) {
    return 'Rätsel $level · $houses Häuser';
  }

  @override
  String get g51Grid => 'Gitter';

  @override
  String get g51Clues => 'Hinweise';

  @override
  String g51ClueLabel(Object number, Object clue) {
    return 'Hinweis $number. $clue';
  }

  @override
  String get g51Contradicts => 'Dein Gitter widerspricht diesem Hinweis.';

  @override
  String g51House(Object number) {
    return 'Haus $number';
  }

  @override
  String g51CellLabel(Object category, Object house) {
    return '$category, Haus $house';
  }

  @override
  String get g51UsedTwice => 'doppelt verwendet';

  @override
  String get g51Wrong => 'falsch';

  @override
  String g51ClueAtHouse(Object who, Object house) {
    return '$who wohnt in Haus $house.';
  }

  @override
  String g51ClueSame(Object a, Object b) {
    return '$a ist $b.';
  }

  @override
  String g51ClueLeftOf(Object a, Object b) {
    return '$a und $b sind direkte Nachbarn, $a wohnt links.';
  }

  @override
  String g51ClueNextTo(Object a, Object b) {
    return '$a und $b wohnen direkt nebeneinander.';
  }

  @override
  String g51Question(Object who) {
    return 'Wer ist $who?';
  }

  @override
  String get g51ClassicQuestion => 'Wem gehört der Fisch?';

  @override
  String get g51Classic1 => 'Der Brite wohnt im roten Haus.';

  @override
  String get g51Classic2 => 'Der Schwede hält Hunde.';

  @override
  String get g51Classic3 => 'Der Däne trinkt Tee.';

  @override
  String get g51Classic4 =>
      'Das grüne Haus steht direkt links vom weißen Haus.';

  @override
  String get g51Classic5 => 'Der Besitzer des grünen Hauses trinkt Kaffee.';

  @override
  String get g51Classic6 => 'Wer Marlboro raucht, hält Vögel.';

  @override
  String get g51Classic7 => 'Der Bewohner des gelben Hauses raucht Dunhill.';

  @override
  String get g51Classic8 => 'Der Mann im mittleren Haus trinkt Milch.';

  @override
  String get g51Classic9 => 'Der Norweger wohnt im ersten Haus.';

  @override
  String get g51Classic10 => 'Der Blend-Raucher wohnt neben dem Katzenhalter.';

  @override
  String get g51Classic11 =>
      'Der Pferdehalter wohnt neben dem Dunhill-Raucher.';

  @override
  String get g51Classic12 => 'Der BlueMaster-Raucher trinkt Bier.';

  @override
  String get g51Classic13 => 'Der Deutsche raucht Prince.';

  @override
  String get g51Classic14 => 'Der Norweger wohnt neben dem blauen Haus.';

  @override
  String get g51Classic15 =>
      'Der Blend-Raucher hat einen Nachbarn, der Wasser trinkt.';

  @override
  String get g51CatNationality => 'Nationalität';

  @override
  String get g51CatColour => 'Farbe';

  @override
  String get g51CatPet => 'Haustier';

  @override
  String get g51CatDrink => 'Getränk';

  @override
  String get g51CatHobby => 'Hobby';

  @override
  String get g51CatSmoke => 'Zigarette';

  @override
  String get g51VBrit => 'Brite';

  @override
  String get g51VSwede => 'Schwede';

  @override
  String get g51VDane => 'Däne';

  @override
  String get g51VNorwegian => 'Norweger';

  @override
  String get g51VGerman => 'Deutscher';

  @override
  String get g51VItalian => 'Italiener';

  @override
  String get g51VRed => 'Rot';

  @override
  String get g51VGreen => 'Grün';

  @override
  String get g51VWhite => 'Weiß';

  @override
  String get g51VYellow => 'Gelb';

  @override
  String get g51VBlue => 'Blau';

  @override
  String get g51VOrange => 'Orange';

  @override
  String get g51VDog => 'Hund';

  @override
  String get g51VCat => 'Katze';

  @override
  String get g51VBird => 'Vogel';

  @override
  String get g51VHorse => 'Pferd';

  @override
  String get g51VFish => 'Fisch';

  @override
  String get g51VRabbit => 'Kaninchen';

  @override
  String get g51VTea => 'Tee';

  @override
  String get g51VCoffee => 'Kaffee';

  @override
  String get g51VMilk => 'Milch';

  @override
  String get g51VJuice => 'Saft';

  @override
  String get g51VWater => 'Wasser';

  @override
  String get g51VCocoa => 'Kakao';

  @override
  String get g51VBeer => 'Bier';

  @override
  String get g51VChess => 'Schach';

  @override
  String get g51VPainting => 'Malen';

  @override
  String get g51VGardening => 'Gärtnern';

  @override
  String get g51VCycling => 'Radfahren';

  @override
  String get g51VMusic => 'Musik';

  @override
  String get g51VReading => 'Lesen';

  @override
  String get g51PBrit => 'der Brite';

  @override
  String get g51PSwede => 'der Schwede';

  @override
  String get g51PDane => 'der Däne';

  @override
  String get g51PNorwegian => 'der Norweger';

  @override
  String get g51PGerman => 'der Deutsche';

  @override
  String get g51PItalian => 'der Italiener';

  @override
  String get g51PRed => 'die Person im roten Haus';

  @override
  String get g51PGreen => 'die Person im grünen Haus';

  @override
  String get g51PWhite => 'die Person im weißen Haus';

  @override
  String get g51PYellow => 'die Person im gelben Haus';

  @override
  String get g51PBlue => 'die Person im blauen Haus';

  @override
  String get g51POrange => 'die Person im orangen Haus';

  @override
  String get g51PDog => 'der Hundebesitzer';

  @override
  String get g51PCat => 'der Katzenbesitzer';

  @override
  String get g51PBird => 'der Vogelbesitzer';

  @override
  String get g51PHorse => 'der Pferdebesitzer';

  @override
  String get g51PFish => 'der Fischbesitzer';

  @override
  String get g51PRabbit => 'der Kaninchenbesitzer';

  @override
  String get g51PTea => 'der Teetrinker';

  @override
  String get g51PCoffee => 'der Kaffeetrinker';

  @override
  String get g51PMilk => 'der Milchtrinker';

  @override
  String get g51PJuice => 'der Safttrinker';

  @override
  String get g51PWater => 'der Wassertrinker';

  @override
  String get g51PCocoa => 'der Kakaotrinker';

  @override
  String get g51PChess => 'der Schachspieler';

  @override
  String get g51PPainting => 'der Maler';

  @override
  String get g51PGardening => 'der Gärtner';

  @override
  String get g51PCycling => 'der Radfahrer';

  @override
  String get g51PMusic => 'der Musiker';

  @override
  String get g51PReading => 'der Leser';

  @override
  String get commonClearCell => 'Feld leeren';

  @override
  String get commonPickCellFirst => 'wähle zuerst ein Feld';

  @override
  String get commonRepeated => 'doppelt';

  @override
  String commonNumberButton(Object number) {
    return 'Zahl $number';
  }

  @override
  String commonNumberCell(Object number) {
    return 'Zahl $number';
  }

  @override
  String get g52Objective =>
      'Setze zwei Sterne in jede Zeile, jede Spalte und jede umrandete Region.';

  @override
  String get g52Rule1 =>
      'Tippe einmal für einen Stern, nochmal, um das Feld auszuschließen, und nochmal, um es zu leeren.';

  @override
  String get g52Rule2 =>
      'Zwei Sterne dürfen sich nicht berühren – auch nicht diagonal.';

  @override
  String get g52Rule3 =>
      'Jede Zeile, Spalte und Region bekommt genau zwei Sterne, nicht mehr.';

  @override
  String get g52Rule4 =>
      'Die Punkte sind nur deine Notizen; sie ändern nichts an den Regeln.';

  @override
  String get g52Tip1 =>
      'Eine Region, die nur zwei Zeilen belegt, braucht beide – also sind alle anderen Felder dieser Zeilen ausgeschlossen.';

  @override
  String get g52Tip2 =>
      'Hat eine Zeile ihre zwei Sterne, schließ den Rest aus – das klärt meist eine Nachbarregion.';

  @override
  String get g52Tip3 =>
      'Ein Stern schließt alle acht Felder um sich herum aus – die stärkste Einzelfolgerung auf dem Brett.';

  @override
  String get g52AllStars => 'Jede Zeile, Spalte und Region hat zwei Sterne.';

  @override
  String g52StarsBreaking(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sterne brechen eine Regel.',
      one: '$count Stern bricht eine Regel.',
    );
    return '$_temp0';
  }

  @override
  String get g52AllPlacedWrong =>
      'Alle Sterne gesetzt, aber etwas stimmt nicht.';

  @override
  String g52StarsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Sterne zu setzen.',
      one: 'Noch $count Stern zu setzen.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearMarks => 'Meine Markierungen löschen';

  @override
  String get g52Stars => 'Sterne';

  @override
  String g52Summary(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size, $count Sterne',
      one: '$size×$size, $count Stern',
    );
    return '$_temp0';
  }

  @override
  String get g52RevealStar => 'Einen Stern aufdecken';

  @override
  String g52Region(Object region) {
    return 'Region $region';
  }

  @override
  String get g52Star => 'Stern';

  @override
  String get g52RuledOut => 'ausgeschlossen';

  @override
  String get g53Objective =>
      'Fülle die Thermometer so, dass die Zahl neben jeder Zeile und Spalte angibt, wie viele ihrer Felder Quecksilber enthalten.';

  @override
  String get g53Rule1 =>
      'Quecksilber steigt vom runden Kolben aus und lässt nie eine Lücke.';

  @override
  String get g53Rule2 =>
      'Tippe auf ein Feld, um bis dorthin zu füllen; tippe erneut, um bis darunter abzulassen.';

  @override
  String get g53Rule3 =>
      'Ein Thermometer darf leer, ganz voll oder irgendwo dazwischen sein.';

  @override
  String get g53Rule4 => 'Jedes Feld gehört zu genau einem Thermometer.';

  @override
  String get g53Tip1 =>
      'Eine Zeile, deren Zahl ihrer Breite entspricht, ist ganz voll – das legt den unteren Teil jedes kreuzenden Thermometers fest.';

  @override
  String get g53Tip2 =>
      'Eine Null leert jeden Kolben in dieser Linie – und ein Kolben, der leer bleiben muss, lässt auch darüber nichts zu.';

  @override
  String get g53Tip3 =>
      'Arbeite von den Kolben aus: Das Quecksilber muss ein Feld erreichen, bevor etwas dahinter voll werden kann.';

  @override
  String get g53AllMatch => 'Alle Zeilen und Spalten stimmen.';

  @override
  String g53TooMuch(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Linien haben zu viel Quecksilber.',
      one: '$count Linie hat zu viel Quecksilber.',
    );
    return '$_temp0';
  }

  @override
  String g53NotMatching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Linien stimmen noch nicht.',
      one: '$count Linie stimmt noch nicht.',
    );
    return '$_temp0';
  }

  @override
  String get g53DrainAll => 'Alle Thermometer leeren';

  @override
  String get g53LinesLeft => 'Offene Linien';

  @override
  String get g53FillOne => 'Ein Thermometer füllen';

  @override
  String g53ColumnClue(Object column, Object needed, Object has) {
    return 'Spalte $column braucht $needed, hat $has';
  }

  @override
  String g53RowClue(Object row, Object needed, Object has) {
    return 'Zeile $row braucht $needed, hat $has';
  }

  @override
  String g53Thermometer(Object number) {
    return 'Thermometer $number';
  }

  @override
  String get g53Bulb => 'Kolben';

  @override
  String get g53Tip => 'Spitze';

  @override
  String get g53Middle => 'Mitte';

  @override
  String get g53Filled => 'gefüllt';

  @override
  String get g54Rule2 =>
      'Drei gleiche Ziffern dürfen nicht nebeneinander stehen, weder waagerecht noch senkrecht.';

  @override
  String get g54Rule5 =>
      'Schattierte Ziffern sind vorgegeben und unveränderlich.';

  @override
  String get g54Tip1 =>
      'Ein Paar wie 1 1 erzwingt auf beiden Seiten eine 0 – such zuerst danach.';

  @override
  String get g54Tip2 =>
      'Eine Lücke zwischen gleichen Ziffern, 0 _ 0, bekommt die andere Ziffer.';

  @override
  String get g54Tip3 =>
      'Alle bekommen dasselbe Tagesrätsel, ein gelöstes bleibt also bis morgen gelöst.';

  @override
  String get g54DailyDone =>
      'Das heutige Rätsel ist gelöst. Morgen gibt es ein neues.';

  @override
  String get g54Today => 'Heute';

  @override
  String get g54Daily => 'Täglich';

  @override
  String get g54Practice => 'Übung';

  @override
  String g54DailyNumber(Object day) {
    return 'Tagesrätsel Nr. $day';
  }

  @override
  String get g55Objective =>
      'Fülle das Gitter mit Gebäudehöhen, sodass jede Randzahl angibt, wie viele Gebäude von dieser Seite sichtbar sind.';

  @override
  String get g55Rule1 =>
      'Jede Zeile und Spalte enthält jede Höhe von 1 bis zur Gittergröße genau einmal.';

  @override
  String get g55Rule2 =>
      'Ein Gebäude ist sichtbar, wenn kein höheres davor steht.';

  @override
  String get g55Rule3 =>
      'Tippe auf ein Feld, dann auf eine Höhe. Tippe dieselbe Höhe erneut, um sie zu löschen.';

  @override
  String get g55Rule4 =>
      'Die Zahlen außen zählen die sichtbaren Gebäude mit Blick ins Gitter.';

  @override
  String get g55Tip1 =>
      'Eine 1 heißt: Das höchste Gebäude steht direkt an diesem Rand.';

  @override
  String get g55Tip2 =>
      'Eine Zahl gleich der Gittergröße heißt, die Linie steigt gleichmäßig: 1, 2, 3 und so weiter.';

  @override
  String get g55Tip3 =>
      'Eine 2 auf einem 4×4 schließt das höchste Gebäude in den zwei Feldern am nächsten zu diesem Rand aus.';

  @override
  String get g55AllClues => 'Alle Hinweise stimmen.';

  @override
  String get g55HeightRepeated =>
      'Eine Höhe kommt in einer Zeile oder Spalte doppelt vor.';

  @override
  String g55LinesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Linien passen nicht zu ihren Hinweisen.',
      one: '$count Linie passt nicht zu ihrem Hinweis.',
    );
    return '$_temp0';
  }

  @override
  String get g55ChooseHeight => 'Wähle eine Höhe für dieses Feld.';

  @override
  String g55HeightButton(Object height) {
    return 'Höhe $height';
  }

  @override
  String g55HeightCell(Object height) {
    return 'Höhe $height';
  }

  @override
  String g55ClueTop(Object number, Object clue, Object visible) {
    return 'Hinweis oben $number: $clue sichtbar, derzeit $visible';
  }

  @override
  String g55ClueBottom(Object number, Object clue, Object visible) {
    return 'Hinweis unten $number: $clue sichtbar, derzeit $visible';
  }

  @override
  String g55ClueLeft(Object number, Object clue, Object visible) {
    return 'Hinweis links $number: $clue sichtbar, derzeit $visible';
  }

  @override
  String g55ClueRight(Object number, Object clue, Object visible) {
    return 'Hinweis rechts $number: $clue sichtbar, derzeit $visible';
  }

  @override
  String get g55NoMatch => 'stimmt nicht';

  @override
  String get g56Objective =>
      'Fülle das Gitter so, dass jede Zeile und Spalte jeden Wert einmal enthält und jedes Ungleichheitszeichen zwischen zwei Feldern stimmt.';

  @override
  String get g56Rule1 =>
      'Eine Zeile oder Spalte eines N×N-Gitters enthält jeden Wert von 1 bis N genau einmal.';

  @override
  String get g56Rule2 =>
      'Die Zeichen zwischen den Feldern zeigen auf den kleineren Wert.';

  @override
  String get g56Rule3 =>
      'Tippe auf ein Feld, dann auf einen Wert. Tippe denselben Wert erneut, um ihn zu löschen.';

  @override
  String get g56Rule4 =>
      'Nur wenige Felder sind vorgegeben – die Zeichen tragen den Großteil des Rätsels.';

  @override
  String get g56Tip1 =>
      'Eine Kette gleich gerichteter Zeichen legt die ganze Reihe fest: Auf einem 5×5 kann a < b < c < d < e nur 1 2 3 4 5 sein.';

  @override
  String get g56Tip2 =>
      'Ein Feld auf der großen Seite eines Zeichens ist nie 1, eins auf der kleinen Seite nie N.';

  @override
  String get g56Tip3 =>
      'Jedes Zeichen wird gebraucht – kannst du eines ignorieren, hast du dich irgendwo vertan.';

  @override
  String get g56AllSigns => 'Alle Zeichen stimmen.';

  @override
  String get g56ValueRepeated =>
      'Ein Wert kommt in einer Zeile oder Spalte doppelt vor.';

  @override
  String g56SignsBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zeichen werden verletzt.',
      one: '$count Zeichen wird verletzt.',
    );
    return '$_temp0';
  }

  @override
  String get g56ChooseValue => 'Wähle einen Wert für dieses Feld.';

  @override
  String g56ValueButton(Object value) {
    return 'Wert $value';
  }

  @override
  String g56ValueCell(Object value) {
    return 'Wert $value';
  }

  @override
  String g56Sign(Object row1, Object col1, Object row2, Object col2) {
    return 'Zeichen zwischen Zeile $row1 Spalte $col1 und Zeile $row2 Spalte $col2: das erste ist kleiner';
  }

  @override
  String get g56Contradicted => 'verletzt';

  @override
  String get g57Objective =>
      'Fülle das Gitter mit den Zahlen ab 1, sodass jede Zahl die nächste berührt.';

  @override
  String get g57Rule1 =>
      'Berühren gilt auch diagonal, eine Zahl hat also bis zu acht Nachbarn.';

  @override
  String get g57Rule2 =>
      'Jedes Feld wird genau einmal benutzt, und jede Zahl kommt einmal vor.';

  @override
  String get g57Rule3 =>
      'Tippe auf ein Feld, dann auf eine Zahl. Tippe dieselbe Zahl erneut, um sie zu löschen.';

  @override
  String get g57Rule4 => 'Die erste und die letzte Zahl sind immer vorgegeben.';

  @override
  String get g57Tip1 =>
      'Arbeite dich von einer vorgegebenen Zahl nach außen – nur ihre Nachbarn kommen für die nächste Zahl infrage.';

  @override
  String get g57Tip2 =>
      'Liegen zwei Vorgaben nah beieinander, zähle die Felder dazwischen: Die Lücke muss genau überbrückt werden.';

  @override
  String get g57Tip3 =>
      'Ein Eckfeld hat nur drei Nachbarn, die Kette muss meist direkt hindurch.';

  @override
  String get g57ChainDone => 'Die Kette läuft vollständig durch.';

  @override
  String get g57NumberTwice => 'Eine Zahl wird mehr als einmal verwendet.';

  @override
  String g57NotTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zahlen berühren die nächste nicht.',
      one: '$count Zahl berührt die nächste nicht.',
    );
    return '$_temp0';
  }

  @override
  String get g57ChooseNumber => 'Wähle eine Zahl für dieses Feld.';

  @override
  String g57LeftNext(num count, Object next) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Felder – als Nächstes kommt $next.',
      one: 'Noch $count Feld – als Nächstes kommt $next.',
    );
    return '$_temp0';
  }

  @override
  String get g57AlreadyPlaced => 'schon gesetzt';

  @override
  String get g57NextNeeded => 'als Nächstes gebraucht';

  @override
  String get g57NotTouchingNext => 'berührt die nächste nicht';

  @override
  String get g58Objective =>
      'Fülle das Gitter mit den Zahlen ab 1, sodass jede Zahl neben ihrer Nachfolgerin steht.';

  @override
  String get g58Rule1 =>
      'Neben heißt nur waagerecht oder senkrecht – Diagonalen zählen nicht.';

  @override
  String get g58Tip1 =>
      'Mit nur vier Richtungen hat ein Eckfeld zwei Nachbarn – die Kette muss dort abbiegen.';

  @override
  String get g58Tip2 =>
      'Zwei Vorgaben mit Abstand zwei haben genau ein Feld dazwischen, das beide berühren muss.';

  @override
  String get g58Tip3 =>
      'Das ist Hidato ohne Diagonalen, wodurch jeder Schritt viel zwingender wird.';

  @override
  String get g59Objective =>
      'Fülle das Gitter so, dass jede Zeile und Spalte jede Ziffer einmal enthält und jeder Käfig sein Ziel erreicht.';

  @override
  String get g59Rule1 =>
      'Tippe auf ein Feld und dann auf eine Ziffer, um sie zu setzen.';

  @override
  String get g59Rule2 =>
      'Ein Käfig ist die fett umrandete Gruppe; seine Beschriftung nennt zuerst den Operator, etwa +12 oder ×24.';

  @override
  String get g59Rule3 => 'Subtraktion und Division gelten in beide Richtungen.';

  @override
  String get g59Rule4 =>
      'Ein Käfig mit einer bloßen Zahl enthält genau diese Ziffer.';

  @override
  String get g59Tip1 =>
      'Ein Zwei-Felder-Käfig mit großem Produkt hat meist nur ein passendes Paar.';

  @override
  String get g59Tip2 =>
      'Beginne, wo sich ein Käfig und eine fast volle Zeile kreuzen – der Käfig grenzt die Ziffer ein, die Zeile schließt den Rest aus.';

  @override
  String get g59Tip3 =>
      'Calcudoku ist dasselbe Rätsel wie Rechenkäfige, nur steht der Operator vorn.';

  @override
  String get g60Objective =>
      'Fülle jede Region mit den Zahlen von 1 bis zu ihrer Größe, sodass keine zwei sich berührenden Felder dieselbe Zahl haben.';

  @override
  String get g60Rule1 =>
      'Eine Region aus drei Feldern enthält 1, 2 und 3 – jede genau einmal.';

  @override
  String get g60Rule2 =>
      'Berühren gilt auch diagonal, eine Zahl hat also bis zu acht Nachbarn, in denen sie nicht wiederkehren darf.';

  @override
  String get g60Rule4 =>
      'Vorgegebene Zahlen sind fett gedruckt und unveränderlich.';

  @override
  String get g60Tip1 =>
      'Beginne mit den kleinsten Regionen. Eine Region aus zwei Feldern hat nur zwei Anordnungen.';

  @override
  String get g60Tip2 =>
      'Eine 1 schließt die 1 in allen acht Feldern ringsum aus, was oft sofort eine Nachbarregion klärt.';

  @override
  String get g60Tip3 =>
      'Wo eine große Region eine kleine umschließt, löst sich meist die kleine zuerst.';

  @override
  String get g60AllRegions => 'Alle Regionen sind richtig gefüllt.';

  @override
  String get g60RepeatedInRegion =>
      'Eine Zahl kommt in einer Region doppelt vor.';

  @override
  String g60PairsTouching(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Paare benachbarter Felder haben dieselbe Zahl.',
      one: '$count Paar benachbarter Felder hat dieselbe Zahl.',
    );
    return '$_temp0';
  }

  @override
  String g60RegionHolds(Object highest) {
    return 'Diese Region enthält 1 bis $highest – wähle eine Zahl.';
  }

  @override
  String g60CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Felder.',
      one: 'Noch $count Feld.',
    );
    return '$_temp0';
  }

  @override
  String get g60TooLarge => 'zu groß für diese Region';

  @override
  String g60Region(Object region, Object size) {
    return 'Region $region mit $size Feldern';
  }

  @override
  String get g61Objective =>
      'Teile das ganze Gitter in Regionen, eine um jeden Punkt, sodass jede Region nach einer halben Drehung um ihren Punkt gleich aussieht.';

  @override
  String get g61Rule1 =>
      'Jedes Feld gehört zu genau einer Region, und jede Region enthält genau einen Punkt.';

  @override
  String get g61Rule2 =>
      'Eine Region muss bei einer Drehung um 180° um ihren Punkt unverändert bleiben.';

  @override
  String get g61Rule3 =>
      'Eine Region muss zusammenhängen – Felder, die sich nur an einer Ecke berühren, sind nicht verbunden.';

  @override
  String get g61Rule4 =>
      'Tippe auf ein Feld, um es der nächsten passenden Galaxie zu geben. Tippe erneut, um die anderen durchzugehen, und halte gedrückt, um es zu leeren.';

  @override
  String get g61Tip1 =>
      'Jeder Tipp beansprucht das Feld und sein Spiegelbild zugleich, du setzt also immer ein symmetrisches Paar.';

  @override
  String get g61Tip2 =>
      'Beginne an Ecken und Rändern. Ein Feld am Rand kann nur zu einem Punkt nahe demselben Rand gehören, oft gibt es nur eine Wahl.';

  @override
  String get g61Tip3 =>
      'Ein Punkt in der Feldmitte kann nur dieses Feld besitzen; einer auf einer Kante oder Ecke besitzt immer mindestens zwei oder vier.';

  @override
  String get g61AllWhole => 'Jede Galaxie ist vollständig und symmetrisch.';

  @override
  String g61NotJoined(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Galaxien hängen nicht zusammen.',
      one: '$count Galaxie hängt nicht zusammen.',
    );
    return '$_temp0';
  }

  @override
  String g61NoMirror(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Felder haben kein Spiegelbild in ihrer Galaxie.',
      one: '$count Feld hat kein Spiegelbild in seiner Galaxie.',
    );
    return '$_temp0';
  }

  @override
  String get g61AllClaimed => 'Alle Felder sind vergeben – prüfe die Formen.';

  @override
  String g61LeftClaim(num count, Object galaxy) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Felder zu vergeben. Fülle Galaxie $galaxy.',
      one: 'Noch $count Feld zu vergeben. Fülle Galaxie $galaxy.',
    );
    return '$_temp0';
  }

  @override
  String get g61ClearClaims => 'Meine Zuordnungen löschen';

  @override
  String g61Detail(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$size×$size · $count Galaxien',
      one: '$size×$size · $count Galaxie',
    );
    return '$_temp0';
  }

  @override
  String g61Galaxy(Object number) {
    return 'Galaxie $number';
  }

  @override
  String g61GalaxyCell(Object number) {
    return 'Galaxie $number';
  }

  @override
  String get g61Unclaimed => 'frei';

  @override
  String get g61Dot => 'Punkt';

  @override
  String g61OutOfReach(Object number) {
    return 'für Galaxie $number unerreichbar';
  }

  @override
  String g61Options(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Möglichkeiten',
      one: '$count Möglichkeit',
    );
    return '$_temp0';
  }

  @override
  String get g62Objective =>
      'Färbe jedes Feld hell oder dunkel, sodass jede Farbe eine zusammenhängende Region bildet und kein 2×2-Quadrat einfarbig ist.';

  @override
  String get g62Rule1 =>
      'Zusammenhängend heißt Kante an Kante – eine Berührung an der Ecke zählt nicht.';

  @override
  String get g62Rule2 =>
      'Jedes Feld bekommt die eine oder andere Farbe; keines bleibt leer.';

  @override
  String get g62Rule3 =>
      'Tippe auf ein Feld zum Durchschalten: leer, hell, dunkel, leer.';

  @override
  String get g62Rule4 => 'Vorgegebene Felder sind markiert und unveränderlich.';

  @override
  String get g62Tip1 =>
      'Such ein Feld, bei dem eine Farbe einen 2×2-Block ergäbe. Dann ist die andere Farbe erzwungen.';

  @override
  String get g62Tip2 =>
      'Eine Farbe darf nicht abgeschnitten werden. Würde ein Feld eine Region teilen, muss es die andere Farbe haben.';

  @override
  String get g62Tip3 =>
      'Ecken sind ein guter Anfang: Eine Ecke und ihre zwei Nachbarn klären sich oft gegenseitig.';

  @override
  String get g62AllWhole =>
      'Beide Regionen sind zusammenhängend, ohne 2×2-Block.';

  @override
  String g62Blocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 2×2-Quadrate sind einfarbig.',
      one: '$count 2×2-Quadrat ist einfarbig.',
    );
    return '$_temp0';
  }

  @override
  String get g62LightSplit =>
      'Die helle Region ist in mehrere Teile zerfallen.';

  @override
  String get g62DarkSplit =>
      'Die dunkle Region ist in mehrere Teile zerfallen.';

  @override
  String get g62BothSplit => 'Beide Regionen sind in mehrere Teile zerfallen.';

  @override
  String g62CellsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Felder zu färben.',
      one: 'Noch $count Feld zu färben.',
    );
    return '$_temp0';
  }

  @override
  String get commonClearColours => 'Meine Farben löschen';

  @override
  String get g62Light => 'hell';

  @override
  String get g62Dark => 'dunkel';

  @override
  String get g62InBlock => 'in einem einfarbigen 2×2-Quadrat';

  @override
  String get g63Objective =>
      'Ein vollständiges Dominospiel liegt offen aus, aber die Linien zwischen den Steinen fehlen. Paare benachbarte Felder, um jeden Stein zu finden.';

  @override
  String get g63Rule1 =>
      'Jeder Stein bedeckt zwei Felder mit gemeinsamer Kante.';

  @override
  String get g63Rule2 =>
      'Jeder Stein des Spiels kommt genau einmal vor, also dürfen keine zwei Paare gleich lauten.';

  @override
  String get g63Rule3 => 'Jedes Feld gehört zu genau einem Stein.';

  @override
  String get g63Rule4 =>
      'Tippe ein Feld und dann einen Nachbarn an, um sie zu paaren; tippe ein gepaartes Feld zweimal, um das Paar zu lösen.';

  @override
  String get g63Tip1 =>
      'Beginne mit einem Zahlenpaar, das im ganzen Gitter nur einmal vorkommt – dieser Stein hat nur einen möglichen Platz.';

  @override
  String get g63Tip2 =>
      'Die Liste unten zeigt, welche Steine noch fehlen. Eine Zahl, die selten vorkommt, ist einen Blick wert.';

  @override
  String get g63Tip3 =>
      'Ein Eckfeld hat nur zwei Nachbarn und ist daher oft früh geklärt.';

  @override
  String get g63AllFound => 'Alle Steine sind gefunden.';

  @override
  String g63UsedTwice(Object dominoes) {
    return 'Du hast $dominoes mehr als einmal verwendet.';
  }

  @override
  String get g63TapNeighbour => 'Tippe jetzt ein Nachbarfeld an.';

  @override
  String g63StillToFind(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Steine zu finden.',
      one: 'Noch $count Stein zu finden.',
    );
    return '$_temp0';
  }

  @override
  String get g63ClearPairings => 'Meine Paare löschen';

  @override
  String g63Set(Object range) {
    return 'Das Spiel $range';
  }

  @override
  String get g63RevealDomino => 'Einen Stein aufdecken';

  @override
  String g63Domino(Object low, Object high) {
    return 'Stein $low $high';
  }

  @override
  String get g63ToFind => 'noch zu finden';

  @override
  String get g63Found => 'gefunden';

  @override
  String get g63Paired => 'gepaart';

  @override
  String get g63Unpaired => 'ungepaart';

  @override
  String get g63Duplicate => 'doppelter Stein';

  @override
  String get g64Objective =>
      'Zeichne eine geschlossene Schleife durch die Kreise. Sie verläuft zwischen Nachbarfeldern, kreuzt sich nie und muss nicht jedes Feld besuchen.';

  @override
  String get g64Rule1 =>
      'Weißer Kreis: Die Schleife läuft gerade hindurch und muss in mindestens einem der Felder davor oder danach abbiegen.';

  @override
  String get g64Rule2 =>
      'Schwarzer Kreis: Die Schleife biegt am Kreis ab und muss durch beide anschließenden Felder gerade laufen.';

  @override
  String get g64Rule3 =>
      'Tippe zwischen zwei Nachbarfelder, um dieses Stück zu zeichnen oder zu löschen.';

  @override
  String get g64Rule4 => 'Jeder Kreis muss auf der Schleife liegen.';

  @override
  String get g64Tip1 =>
      'Ein schwarzer Kreis am Rand kann nur in eine Richtung abbiegen, also fang dort an.';

  @override
  String get g64Tip2 =>
      'Zwei weiße Kreise nebeneinander laufen beide gerade, die Schleife geht also gerade hindurch und muss direkt danach abbiegen.';

  @override
  String get g64Tip3 =>
      'Ein schwarzer Kreis braucht auf jeder Seite zwei freie Felder, er liegt also nie direkt am Rand in Laufrichtung.';

  @override
  String get g64AllDone => 'Eine Schleife, und alle Kreise sind erfüllt.';

  @override
  String get g64TapBetween =>
      'Tippe zwischen zwei Felder, um ein Stück zu zeichnen.';

  @override
  String g64Branches(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Felder haben mehr als zwei Stücke.',
      one: '$count Feld hat mehr als zwei Stücke.',
    );
    return '$_temp0';
  }

  @override
  String g64LooseEnds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offene Enden – die Schleife muss sich schließen.',
      one: '$count offenes Ende – die Schleife muss sich schließen.',
    );
    return '$_temp0';
  }

  @override
  String g64CirclesBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kreise sind nicht erfüllt.',
      one: '$count Kreis ist nicht erfüllt.',
    );
    return '$_temp0';
  }

  @override
  String g64SegmentsDrawn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Stücke gezeichnet.',
      one: '$count Stück gezeichnet.',
    );
    return '$_temp0';
  }

  @override
  String get g64EraseLoop => 'Meine Schleife löschen';

  @override
  String get g64Circles => 'Kreise';

  @override
  String get g64RevealSegment => 'Ein Stück aufdecken';

  @override
  String g64Segment(Object row1, Object col1, Object row2, Object col2) {
    return 'Stück zwischen Zeile $row1 Spalte $col1 und Zeile $row2 Spalte $col2';
  }

  @override
  String get g64Drawn => 'gezeichnet';

  @override
  String get g65Objective =>
      'Schattiere Felder so, dass jede nummerierte Ecke genau so viele schattierte Felder berührt, und alle unschattierten Felder zusammenhängen.';

  @override
  String get g65Rule1 =>
      'Eine Zahl steht auf einer Ecke, nicht in einem Feld, und zählt die Felder um diese Ecke – vier im Inneren, zwei am Rand, eines in einer Gitterecke.';

  @override
  String get g65Rule2 =>
      'Die unschattierten Felder bilden den Bach, und er muss zusammenhängen: Kante an Kante, nie nur über eine Ecke.';

  @override
  String get g65Rule3 =>
      'Tippe auf ein Feld zum Durchschalten: leer, schattiert, frei, leer.';

  @override
  String get g65Rule4 =>
      'Ein Feld als frei zu markieren ist eine Notiz für dich, und der Bach wird danach bewertet.';

  @override
  String get g65Tip1 =>
      'Eine 0 klärt alle Felder ringsum auf einmal, eine 4 ebenso.';

  @override
  String get g65Tip2 =>
      'Eine Gitterecke berührt nur ein Feld, ihre Zahl ist also direkt die Antwort für dieses Feld.';

  @override
  String get g65Tip3 =>
      'Achte auf schattierte Diagonalen: Zwei Felder, die sich nur an der Ecke berühren, verbinden den Bach nicht – eine Diagonale teilt ihn.';

  @override
  String get g65AllDone => 'Alle Ecken stimmen, und der Bach hängt zusammen.';

  @override
  String g65CornersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ecken sind nicht mehr erfüllbar.',
      one: '$count Ecke ist nicht mehr erfüllbar.',
    );
    return '$_temp0';
  }

  @override
  String get g65Split => 'Der Bach ist in mehrere Teile zerfallen.';

  @override
  String get g65AllDecided => 'Alle Felder sind entschieden – prüfe die Ecken.';

  @override
  String get g65ClearShading => 'Meine Schattierung löschen';

  @override
  String g65Corner(Object row, Object col, Object value) {
    return 'Ecke $row, $col: $value';
  }

  @override
  String get g65CannotSatisfy => 'nicht erfüllbar';

  @override
  String get g65Clear => 'frei';

  @override
  String get g65BesideBroken => 'neben einer nicht erfüllbaren Ecke';

  @override
  String get commonTurn => 'Drehen';

  @override
  String get commonFlip => 'Spiegeln';

  @override
  String get commonPickPieceFirst => 'Wähle zuerst ein Teil.';

  @override
  String get commonPieceNoFit => 'Das Teil passt dort nicht hin.';

  @override
  String commonPiece(Object name) {
    return 'Teil $name';
  }

  @override
  String get commonInTray => 'in der Ablage';

  @override
  String commonOnBoardAt(Object row, Object col) {
    return 'auf dem Brett in Zeile $row Spalte $col';
  }

  @override
  String commonTurnNumber(Object turn) {
    return 'Drehung $turn';
  }

  @override
  String commonPiecesPlaced(Object placed, Object total) {
    return '$placed von $total Teilen gelegt.';
  }

  @override
  String get g66Objective =>
      'Schattiere um jede Zahl ein Rechteck, so groß wie die Zahl, und lass das unschattierte Wasser zusammenhängend.';

  @override
  String get g66Rule1 =>
      'Jeder schattierte Block ist ein Rechteck mit genau einer Zahl, und seine Fläche ist gleich dieser Zahl.';

  @override
  String get g66Rule2 =>
      'Zwei schattierte Rechtecke berühren sich nie, nicht einmal an einer Ecke.';

  @override
  String get g66Rule3 =>
      'Alle unschattierten Felder müssen zusammenhängen, Kante an Kante.';

  @override
  String get g66Rule4 => 'Kein 2×2-Block darf ganz unschattiert sein.';

  @override
  String get g66Rule5 =>
      'Tippe auf ein Feld zum Durchschalten: leer, Wasser, schattiert, leer.';

  @override
  String get g66Tip1 =>
      'Eine 1 ist ihr eigenes Rechteck, also ist jedes Feld ringsum Wasser.';

  @override
  String get g66Tip2 =>
      'Die 2×2-Regel leistet die meiste Arbeit: Jedes 2×2 aus Wasser heißt, dass ein Rechteck hineinreichen muss.';

  @override
  String get g66Tip3 =>
      'Eine Zahl nahe am Rand hat weniger mögliche Formen – eine 6 ein Feld vom Rand kann nur 2×3 sein.';

  @override
  String get g66AllDone =>
      'Alle Rechtecke passen, und das Wasser hängt zusammen.';

  @override
  String g66WaterBlocks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 2×2-Blöcke sind ganz Wasser.',
      one: '$count 2×2-Block ist ganz Wasser.',
    );
    return '$_temp0';
  }

  @override
  String get g66NotRectangle => 'Ein schattierter Block ist kein Rechteck.';

  @override
  String get g66WrongNumber =>
      'Ein schattierter Block passt nicht zu seiner Zahl.';

  @override
  String get g66CornerTouch =>
      'Zwei schattierte Blöcke berühren sich an einer Ecke.';

  @override
  String get g66WaterSplit => 'Das Wasser ist in mehrere Teile zerfallen.';

  @override
  String get g66AllDecided =>
      'Alle Felder sind entschieden – prüfe die Rechtecke.';

  @override
  String commonCellsLeftToDecide(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Felder zu entscheiden.',
      one: 'Noch $count Feld zu entscheiden.',
    );
    return '$_temp0';
  }

  @override
  String get g66Water => 'Wasser';

  @override
  String get g67Objective =>
      'Setze schwarze Dreiecke in die weißen Felder, sodass jede übrige weiße Fläche ein Rechteck ist – aufrecht oder um 45° gedreht.';

  @override
  String get g67Rule1 =>
      'Ein Dreieck füllt ein halbes Feld, von Ecke zu Ecke geteilt. Höchstens eines pro Feld.';

  @override
  String get g67Rule2 =>
      'Eine Zahl auf einer schwarzen Wand zählt die Dreiecke in den direkt angrenzenden Feldern.';

  @override
  String get g67Rule3 =>
      'Tippe nahe einer Feldecke, um dort ein Dreieck zu setzen; tippe dieselbe Ecke erneut, um es zu entfernen.';

  @override
  String get g67Rule4 =>
      'Tippe in die Feldmitte, um einen Punkt zu setzen – eine Notiz, dass dort kein Dreieck hinkommt.';

  @override
  String get g67Tip1 =>
      'Eine 0 heißt, dass alle Felder daneben ganz weiß bleiben.';

  @override
  String get g67Tip2 =>
      'Gedrehte Rechtecke sind rundum von Dreiecken eingefasst – vier ergeben die kleinste Raute.';

  @override
  String get g67Tip3 =>
      'Eine weiße Ecke ist nie spitz: Liefe eine Fläche in einem 45°-Keil aus, stimmt in der Nähe etwas nicht.';

  @override
  String get g67AllDone => 'Jede weiße Fläche ist ein Rechteck.';

  @override
  String g67NumbersBroken(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zahlen sind nicht mehr erfüllbar.',
      one: '$count Zahl ist nicht mehr erfüllbar.',
    );
    return '$_temp0';
  }

  @override
  String get g67NotRectangle =>
      'Eine weiße Fläche kann kein Rechteck mehr werden.';

  @override
  String get g67TapCorner =>
      'Tippe eine Feldecke an, um ein Dreieck zu setzen.';

  @override
  String g67TrianglesPlaced(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dreiecke gesetzt.',
      one: '$count Dreieck gesetzt.',
    );
    return '$_temp0';
  }

  @override
  String get g67ClearTriangles => 'Meine Dreiecke löschen';

  @override
  String get g67Triangles => 'Dreiecke';

  @override
  String g67WallNumbered(Object number) {
    return 'Wand mit der Zahl $number';
  }

  @override
  String get g67CannotMeet => 'nicht erfüllbar';

  @override
  String get commonSatisfied => 'erfüllt';

  @override
  String get g67TriNE => 'Dreieck in der Nordostecke';

  @override
  String get g67TriSE => 'Dreieck in der Südostecke';

  @override
  String get g67TriSW => 'Dreieck in der Südwestecke';

  @override
  String get g67TriNW => 'Dreieck in der Nordwestecke';

  @override
  String get g67Dotted => 'mit Punkt';

  @override
  String get g67BreaksRectangle => 'verletzt ein Rechteck';

  @override
  String get g68Objective =>
      'Lege Teile aufs Brett und räume Linien ab, so lange du kannst.';

  @override
  String get g68Rule1 =>
      'Ziehe ein Teil aus der Ablage aufs Brett. Oder tippe ein Teil an und dann dorthin, wo seine Mitte hin soll.';

  @override
  String get g68Rule2 => 'Eine volle Zeile oder Spalte wird sofort abgeräumt.';

  @override
  String get g68Rule3 =>
      'Teile lassen sich nicht drehen. Sind alle drei gelegt, kommen drei neue.';

  @override
  String get g68Rule4 =>
      'Das Spiel endet, wenn keines der übrigen Teile mehr passt.';

  @override
  String get g68Rule5 =>
      'Jedes gelegte Feld zählt 1. Linien zählen 10, mehrere auf einmal mehr: 30 für zwei, 60 für drei.';

  @override
  String get g68Tip1 =>
      'Lass Platz für das große 3×3-Quadrat und die gerade Fünf – sie brauchen am meisten Raum.';

  @override
  String get g68Tip2 =>
      'Eine Zeile und eine Spalte zugleich zählen als zwei Linien.';

  @override
  String get g68NoRoom => 'Für kein Teil ist mehr Platz.';

  @override
  String get g68TapMiddle => 'Tippe dorthin, wo die Mitte des Teils hin soll.';

  @override
  String get g68DragHint =>
      'Ziehe ein Teil aufs Brett oder tippe es und dann ein Feld an.';

  @override
  String get g68Lines => 'Linien';

  @override
  String get g68NoRoomBanner => 'Kein Platz mehr';

  @override
  String g68FinalScore(num count, Object score) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Endstand: $score · $count Linien',
      one: 'Endstand: $score · $count Linie',
    );
    return '$_temp0';
  }

  @override
  String get g68Filled => 'belegt';

  @override
  String g68PieceOf(Object number) {
    return 'Teil $number von 3';
  }

  @override
  String get g68Placed => 'gelegt';

  @override
  String g68Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Felder',
      one: '$count Feld',
    );
    return '$_temp0';
  }

  @override
  String g68Size(Object width, Object height) {
    return '$width breit, $height hoch';
  }

  @override
  String get g68FitsNowhere => 'passt nirgends';

  @override
  String get g69Objective =>
      'Fülle die dunkle Silhouette genau mit allen sieben Teilen: zwei großen Dreiecken, einem mittleren, zwei kleinen, einem Quadrat und einem Parallelogramm.';

  @override
  String get g69Rule1 =>
      'Ziehe ein Teil aus der Ablage aufs Brett, oder tippe es an und dann das Brett.';

  @override
  String get g69Rule2 =>
      'Ziehe ein Teil auf dem Brett, um es zu verschieben. Tippe es an, um es auszuwählen.';

  @override
  String get g69Rule3 =>
      'Mit den Knöpfen unter dem Brett drehst du das gewählte Teil um eine Vierteldrehung, spiegelst es oder legst es zurück in die Ablage.';

  @override
  String get g69Rule4 =>
      'Teile dürfen sich nicht überlappen oder herausragen. Jede Anordnung, die die Form füllt, zählt.';

  @override
  String get g69Tip1 =>
      'Lege zuerst die zwei großen Dreiecke – sie bestimmen den Großteil der Form.';

  @override
  String get g69Tip2 => 'Nur das Parallelogramm ändert sich beim Spiegeln.';

  @override
  String get g69Tip3 =>
      'Die Figur ist gegenüber dem üblichen Bild um 45° gedreht, das klassische Quadrat steht also auf der Spitze.';

  @override
  String get g69Filled => 'Die Silhouette ist gefüllt.';

  @override
  String get g69Overlap => 'Zwei Teile überlappen sich.';

  @override
  String get g69Spill => 'Ein Teil ragt aus der Form heraus.';

  @override
  String get g69DragHint => 'Ziehe ein Teil auf die Silhouette.';

  @override
  String get g69BackToTray => 'Zurück in die Ablage';

  @override
  String g69Board(Object name, Object covered) {
    return 'Brett, Silhouette $name, $covered von 32 Teilen bedeckt';
  }

  @override
  String get g69PieceLarge => 'großes Dreieck';

  @override
  String get g69PieceMedium => 'mittleres Dreieck';

  @override
  String get g69PieceSmall => 'kleines Dreieck';

  @override
  String get g69PieceSquare => 'Quadrat';

  @override
  String get g69PieceParallelogram => 'Parallelogramm';

  @override
  String get g69Square => 'Quadrat';

  @override
  String get g69Rectangle => 'Rechteck';

  @override
  String get g69Triangle => 'Dreieck';

  @override
  String get g69Parallelogram => 'Parallelogramm';

  @override
  String get g69Trapezoid => 'Trapez';

  @override
  String get g69House => 'Haus';

  @override
  String get g69Arrow => 'Pfeil';

  @override
  String get g69Hexagon => 'Sechseck';

  @override
  String get g69Sailboat => 'Segelboot';

  @override
  String get g69Tent => 'Zelt';

  @override
  String get g69Steps => 'Stufen';

  @override
  String get g69Bridge => 'Brücke';

  @override
  String get g69LetterT => 'Buchstabe T';

  @override
  String get g69Boot => 'Stiefel';

  @override
  String get g69Rocket => 'Rakete';

  @override
  String get g69Hourglass => 'Sanduhr';

  @override
  String get g69Lamp => 'Lampe';

  @override
  String get g69Chevron => 'Winkel';

  @override
  String get g69Signpost => 'Wegweiser';

  @override
  String get g69Turtle => 'Schildkröte';

  @override
  String get g70Objective =>
      'Lege alle zwölf Pentominos in das Rechteck, ohne Lücken und ohne Überlappung.';

  @override
  String get g70Rule1 =>
      'Wähle ein Teil aus der Ablage. Drehe oder spiegle es mit den Knöpfen, dann ziehe es aufs Brett oder tippe dorthin, wo seine Mitte hin soll.';

  @override
  String get g70Rule2 =>
      'Tippe ein Teil auf dem Brett an, um es wieder aufzunehmen.';

  @override
  String get g70Rule3 =>
      'Jedes Brett hat genau 60 Felder – zwölf Teile zu je fünf.';

  @override
  String get g70Rule4 =>
      'Die Uhr startet mit deinem ersten Teil. Deine Bestzeit wird für jedes Brett gespeichert.';

  @override
  String get g70Tip1 =>
      'Fülle zuerst Ecken und Ränder; das X und das U passen dort schlecht.';

  @override
  String get g70Tip2 =>
      'Eine eingeschlossene Lücke, deren Größe kein Vielfaches von fünf ist, lässt sich nie füllen – der Hinweis sagt dir, wenn deine Teile keine Lösung mehr zulassen.';

  @override
  String get g70Tip3 => '3×20 hat nur zwei Lösungen. 6×10 hat 2339.';

  @override
  String get g70NoAnswer =>
      'Diese Teile können nicht alle bleiben – keine Lösung behält sie.';

  @override
  String get commonHintTimeout =>
      'Kein Hinweis rechtzeitig gefunden. Versuch es noch einmal.';

  @override
  String get g70AllFit => 'Alle zwölf Teile passen.';

  @override
  String get g70TurnHint =>
      'Drehe oder spiegle es, dann ziehe es hinein oder tippe dorthin, wo es hin soll.';

  @override
  String commonLevelNumber(Object number) {
    return 'Level $number';
  }

  @override
  String get commonLevelPrevious => 'Vorheriges Level';

  @override
  String get commonLevelNext => 'Nächstes Level';

  @override
  String get commonRestartDeal => 'Diese Runde neu beginnen';

  @override
  String get commonPar => 'Par';

  @override
  String commonParIs(Object par) {
    return 'Par ist $par.';
  }

  @override
  String commonPerfectPar(Object par) {
    return 'Perfekt gelöst – Par ist $par.';
  }

  @override
  String get commonColorTeal => 'Petrol';

  @override
  String get commonColorIndigo => 'Indigo';

  @override
  String get commonColorBrown => 'Braun';

  @override
  String get commonColorSilver => 'Silber';

  @override
  String get g71Objective =>
      'Gieße um, bis jedes Röhrchen nur eine Farbe enthält.';

  @override
  String get g71Rule1 =>
      'Tippe ein Röhrchen an, dann das Ziel. Die oberste Farbe fließt hinüber, so viel hineinpasst.';

  @override
  String get g71Rule2 =>
      'Du kannst auf dieselbe Farbe oder in ein leeres Röhrchen gießen.';

  @override
  String get g71Rule3 =>
      'Rückgängig nimmt einen Zug zurück. Jede Runde ist lösbar.';

  @override
  String get g71Tip1 => 'Halte so lange wie möglich ein Röhrchen leer.';

  @override
  String get g71Tip2 =>
      'Steckst du fest, sagt dir der Hinweis, ob die Stellung noch lösbar ist.';

  @override
  String get g71BallNoFit => 'Die Kugel kann dort nicht hin.';

  @override
  String get g71PourNoFit => 'Das lässt sich dort nicht hineingießen.';

  @override
  String get g71DeadEnd =>
      'Diese Stellung ist nicht lösbar – nimm ein paar Züge zurück.';

  @override
  String get g71AllSorted => 'Alle Röhrchen sind sortiert.';

  @override
  String get g71NoMoves => 'Keine Züge mehr – nimm zurück oder starte neu.';

  @override
  String get g71TapBallTarget =>
      'Tippe jetzt dorthin, wo die oberste Kugel hin soll.';

  @override
  String get g71TapPourTarget => 'Tippe jetzt das Ziel an.';

  @override
  String get g71TapTube =>
      'Tippe ein Röhrchen an, dann das, in das seine oberste Farbe soll.';

  @override
  String g71SortedIn(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sortiert in $count Zügen',
      one: 'Sortiert in $count Zug',
    );
    return '$_temp0';
  }

  @override
  String g71Tube(Object number, Object count) {
    return 'Röhrchen $number von $count';
  }

  @override
  String g71BottomToTop(Object colours) {
    return 'von unten nach oben: $colours';
  }

  @override
  String get g71Complete => 'fertig';

  @override
  String get g72Objective =>
      'Gieße um, bis jedes Röhrchen nur eine Farbe enthält – Level für Level.';

  @override
  String get g72Rule3 =>
      'Jedes Level ist ein festes Rätsel – anfangs sechs Farben, am Ende zwölf. Jedes ist lösbar.';

  @override
  String get g72Tip1 =>
      'Fülle früh ein Röhrchen mit einer Farbe: Das schafft Platz für den Rest.';

  @override
  String get g72Tip2 =>
      'Nutze den Hinweis, um zu prüfen, ob eine Stellung noch lösbar ist.';

  @override
  String get g73Objective =>
      'Verschiebe die Kugeln, bis jedes Röhrchen nur eine Farbe enthält.';

  @override
  String get g73Rule1 =>
      'Tippe ein Röhrchen an, dann das Ziel seiner obersten Kugel. Es bewegt sich immer nur eine Kugel.';

  @override
  String get g73Rule2 =>
      'Eine Kugel darf auf eine gleichfarbige Kugel oder in ein leeres Röhrchen.';

  @override
  String get g73Tip1 =>
      'Kugel für Kugel braucht mehr Züge als Gießen – plane die Reihenfolge, bevor du ein freies Röhrchen füllst.';

  @override
  String get g74Objective =>
      'Überspringe Stifte, bis einer übrig ist – im mittleren Loch.';

  @override
  String get g74Rule1 =>
      'Tippe einen Stift an, dann ein leeres Loch zwei Schritte entfernt, nach oben, unten, links oder rechts. Der übersprungene Stift wird entfernt.';

  @override
  String get g74Rule2 =>
      'Das Spiel endet, wenn kein Sprung mehr geht. Ein Stift in der Mitte ist das perfekte Ende; je weniger übrig, desto besser.';

  @override
  String get g74Rule3 => 'Rückgängig nimmt einen Sprung zurück.';

  @override
  String get g74Tip1 => 'Räume die Arme des Kreuzes vor der Mitte.';

  @override
  String get g74Tip2 =>
      'Stifte, die in einer Ecke eines Arms stranden, sind nie wieder erreichbar.';

  @override
  String get g74NoJump => 'Dieser Stift kann nicht springen.';

  @override
  String get g74BadJump =>
      'Ein Stift springt über einen Nachbarn in ein leeres Loch.';

  @override
  String get g74DeadEnd =>
      'Diese Stellung ist nicht zu Ende zu bringen – nimm ein paar Sprünge zurück.';

  @override
  String get g74HintTimeout =>
      'Von hier aus kein Hinweis rechtzeitig gefunden. Nimm zurück und versuch es noch einmal.';

  @override
  String get g74Solved => 'Ein Stift übrig, auf dem Zielloch.';

  @override
  String get g74NotOnFinish => 'Ein Stift übrig – aber nicht auf dem Zielloch.';

  @override
  String g74Stuck(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Keine Sprünge mehr. $count Stifte bleiben.',
      one: 'Keine Sprünge mehr. $count Stift bleibt.',
    );
    return '$_temp0';
  }

  @override
  String get g74TapHole =>
      'Tippe ein markiertes Loch an, um dorthin zu springen.';

  @override
  String get g74TapPeg =>
      'Tippe einen Stift an, dann das Loch, in das er springt.';

  @override
  String get g74Pegs => 'Stifte';

  @override
  String get g74Jumps => 'Sprünge';

  @override
  String g74LeftCount(Object count) {
    return '$count übrig';
  }

  @override
  String get g74SolvedBang => 'Gelöst!';

  @override
  String g74PegsLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Stifte übrig',
      one: '$count Stift übrig',
    );
    return '$_temp0';
  }

  @override
  String get g74LastPegFinish => 'Der letzte Stift steht auf dem Zielloch.';

  @override
  String get g74UndoTryAnother => 'Nimm zurück und versuch einen anderen Weg.';

  @override
  String get g74NextPattern => 'Nächstes Muster';

  @override
  String get g74PatternPrevious => 'Vorheriges Muster';

  @override
  String get g74PatternNext => 'Nächstes Muster';

  @override
  String get g74Peg => 'Stift';

  @override
  String get g74FinishHole => 'Zielloch';

  @override
  String get g74CanLand => 'hier kann man landen';

  @override
  String get g75Objective =>
      'Räume jedes Muster bis auf einen Stift ab, in der Mitte der Raute.';

  @override
  String get g75Rule2 =>
      'Jedes Level beginnt mit einem anderen Muster. Im umrandeten Loch in der Mitte muss der letzte Stift stehen.';

  @override
  String get g75Rule3 =>
      'Rückgängig nimmt einen Sprung zurück. Jedes Muster ist lösbar.';

  @override
  String get g75Tip1 =>
      'Arbeite von außen nach innen: Stifte weit von der Mitte brauchen die meiste Hilfe zurück.';

  @override
  String get g75Tip2 =>
      'Der Hinweis sagt dir auch, wenn eine Stellung nicht mehr zu Ende zu bringen ist.';

  @override
  String get g75Cross => 'Kreuz';

  @override
  String get g75LowCross => 'Tiefes Kreuz';

  @override
  String get g75LongCross => 'Langes Kreuz';

  @override
  String get g75Plus => 'Plus';

  @override
  String get g75Tee => 'T-Form';

  @override
  String get g75Arrow => 'Pfeil';

  @override
  String get g75Fountain => 'Brunnen';

  @override
  String get g75Ring => 'Ring';

  @override
  String get g75Pyramid => 'Pyramide';

  @override
  String get g75Hourglass => 'Sanduhr';

  @override
  String get g75Window => 'Fenster';

  @override
  String get g75Diamond => 'Raute';

  @override
  String get g75Square => 'Quadrat';

  @override
  String get g76Objective =>
      'Schiebe die anderen Autos aus dem Weg, damit das rote Auto rechts durch die Ausfahrt fahren kann.';

  @override
  String get g76Rule1 =>
      'Autos fahren nur vor und zurück, auf ihrer eigenen Spur.';

  @override
  String get g76Rule2 =>
      'Ziehe ein Auto, um es zu verschieben, oder tippe es und dann ein Feld in seiner Spur an.';

  @override
  String get g76Rule3 =>
      'Ein Zug ist ein Verschieben, egal wie weit. Par ist die geringste Zugzahl für das Level.';

  @override
  String get g76Tip1 =>
      'Denk rückwärts: Was muss sich bewegen, bevor das Auto, das das rote blockiert, wegkann?';

  @override
  String get g76Tip2 =>
      'Der Hinweis gibt immer den ersten Zug einer kürzesten Lösung.';

  @override
  String get g76CarBlocked =>
      'Das Auto ist vorne blockiert. Setz es zurück oder mach den Weg frei.';

  @override
  String get g76BlockNoSlide => 'Der Block kann dort nicht hingleiten.';

  @override
  String get g76WayOut => 'Der Weg nach draußen ist frei!';

  @override
  String get g76LotEmpty => 'Der Parkplatz ist leer!';

  @override
  String get g76DragCar =>
      'Ziehe ein Auto entlang seiner Spur oder tippe es und dann ein Feld an.';

  @override
  String get g76DragBlock =>
      'Ziehe einen Block entlang seiner Bahn oder tippe ihn und dann ein Feld an.';

  @override
  String get g76TapLane =>
      'Tippe ein Feld in seiner Spur an, um es dorthin zu schieben.';

  @override
  String g76TapCar(Object count) {
    return 'Tippe ein Auto an, damit es vorwärts fährt, oder ziehe es. Noch $count.';
  }

  @override
  String get g76FacingRight => 'nach rechts gerichtet';

  @override
  String get g76FacingLeft => 'nach links gerichtet';

  @override
  String get g76FacingDown => 'nach unten gerichtet';

  @override
  String get g76FacingUp => 'nach oben gerichtet';

  @override
  String get g76LyingAcross => 'waagerecht';

  @override
  String get g76StandingUp => 'senkrecht';

  @override
  String g76Target(Object letter) {
    return 'Ziel $letter';
  }

  @override
  String g76Vehicle(Object letter) {
    return 'Fahrzeug $letter';
  }

  @override
  String g76FromTo(Object row1, Object col1, Object row2, Object col2) {
    return 'von Zeile $row1 Spalte $col1 bis Zeile $row2 Spalte $col2';
  }

  @override
  String get g77Objective =>
      'Verschiebe die Holzblöcke, bis der rote Block rechts durch die Lücke hinausgleiten kann.';

  @override
  String get g77Rule1 =>
      'Liegende Blöcke gleiten nach links und rechts, stehende nach oben und unten.';

  @override
  String get g77Rule2 =>
      'Ziehe einen Block, um ihn zu verschieben, oder tippe ihn und dann ein Feld in seiner Bahn an.';

  @override
  String get g77Rule3 =>
      'Ein Zug ist ein Verschieben, egal wie weit. Par ist die geringste Zugzahl für ein Level.';

  @override
  String get g77Tip1 =>
      'Finde den Block, der dem roten im Weg ist, und frag dann, was diesen blockiert.';

  @override
  String get g77Tip2 => 'Dreißig Level, von zwei bis fünfundzwanzig Zügen.';

  @override
  String get g78Objective => 'Hol alle Autos vom Parkplatz.';

  @override
  String get g78Rule1 =>
      'Ein Auto fährt vorwärts hinaus – in Scheinwerferrichtung –, sobald bis zum Rand nichts im Weg ist.';

  @override
  String get g78Rule2 =>
      'Tippe ein Auto an, damit es so weit wie möglich vorfährt – hinaus, wenn der Weg frei ist. Ziehe es, um zurückzusetzen oder es in seiner Spur zu verschieben.';

  @override
  String get g78Rule3 =>
      'Ein Zug ist ein Fahren oder ein Verschieben. Par ist die geringste Zugzahl für ein Level.';

  @override
  String get g78Tip1 =>
      'Ein vorne blockiertes Auto muss vielleicht zurücksetzen, um ein kreuzendes Auto durchzulassen.';

  @override
  String get g78Tip2 =>
      'Autos, die auf eine freie Spur zeigen, können immer zuerst fahren.';

  @override
  String get g79Objective =>
      'Lege und drehe die Teile so, dass jedes Paar sich berührender Kanten passt und die glatten Kanten ringsum außen liegen.';

  @override
  String get g79Rule1 =>
      'Tippe ein Teil an, um es eine Vierteldrehung im Uhrzeigersinn zu drehen.';

  @override
  String get g79Rule2 =>
      'Ziehe ein Teil auf ein anderes, um sie zu tauschen – oder halte eines gedrückt und tippe dann auf sein Ziel.';

  @override
  String get g79Rule3 => 'Kanten passen, wenn Farbe und Symbol gleich sind.';

  @override
  String get g79Tip1 =>
      'Teile mit zwei glatten Kanten sind Ecken, mit einer Randstücke.';

  @override
  String get g79Tip2 => 'Baue zuerst den Rand, dann arbeite nach innen.';

  @override
  String get g79RedCircle => 'roter Kreis';

  @override
  String get g79BlueTriangle => 'blaues Dreieck';

  @override
  String get g79YellowSquare => 'gelbes Quadrat';

  @override
  String get g79GreenDiamond => 'grüne Raute';

  @override
  String get g79Flat => 'glatt';

  @override
  String get g79AllMatch => 'Alle Kanten passen.';

  @override
  String get g79TapWhere => 'Tippe dorthin, wo dieses Teil hin soll.';

  @override
  String g79EdgesWrong(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kanten passen nicht.',
      one: '$count Kante passt nicht.',
    );
    return '$_temp0';
  }

  @override
  String g79RoughBorder(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geformte Kanten liegen am Rand.',
      one: '$count geformte Kante liegt am Rand.',
    );
    return '$_temp0';
  }

  @override
  String get g79TapTurn => 'Tippen zum Drehen, Ziehen zum Tauschen.';

  @override
  String get g79HideMismatches => 'Fehlpassungen ausblenden';

  @override
  String get g79ShowMismatches => 'Fehlpassungen zeigen';

  @override
  String get g79PlacePiece => 'Ein Teil legen';

  @override
  String g79PieceEdges(Object north, Object east, Object south, Object west) {
    return 'Teil mit Norden $north, Osten $east, Süden $south, Westen $west';
  }

  @override
  String get g79PickedUp => 'aufgenommen';

  @override
  String get g80Objective =>
      'Stelle Spiegel so, dass der Laser jedes Ziel durchquert.';

  @override
  String get g80Rule1 =>
      'Tippe ein leeres Feld an, um einen Spiegel zu setzen; erneut zum Drehen, ein drittes Mal zum Entfernen.';

  @override
  String get g80Rule2 =>
      'Jedes Level gibt genau so viele Spiegel, wie es braucht – nicht mehr.';

  @override
  String get g80Rule3 =>
      'Wände stoppen den Strahl. Graue Spiegel sind fest. Ziele lassen ihn durch.';

  @override
  String get g80Tip1 => 'Verfolge den Strahl rückwärts vom letzten Ziel.';

  @override
  String get g80Tip2 => 'Ein fester Spiegel kann dir einen eigenen sparen.';

  @override
  String get g80NoMirrors =>
      'Keine Spiegel mehr – versetze einen, den du gesetzt hast.';

  @override
  String get g80AllLit => 'Alle Ziele leuchten.';

  @override
  String g80TargetsLit(num all, Object lit) {
    String _temp0 = intl.Intl.pluralLogic(
      all,
      locale: localeName,
      other: '$lit von $all Zielen leuchten.',
      one: '$lit von $all Ziel leuchtet.',
    );
    return '$_temp0';
  }

  @override
  String get g80Mirrors => 'Spiegel';

  @override
  String get g80Lit => 'Leuchten';

  @override
  String get g80Target => 'Ziel';

  @override
  String get g80TargetLit => 'leuchtet';

  @override
  String get g80YourMirror => 'dein Spiegel';

  @override
  String get g80FixedMirror => 'fester Spiegel';

  @override
  String get commonRestartPuzzle => 'Dieses Rätsel neu beginnen';

  @override
  String commonRowNumber(Object number) {
    return 'Zeile $number';
  }

  @override
  String get commonColorAmber => 'Bernstein';

  @override
  String get g81Objective =>
      'Finde die in der Kiste versteckten Spiegel mit so wenigen Lasern wie möglich.';

  @override
  String get g81Rule1 =>
      'Tippe einen Anschluss am Rand an, um einen Laser hineinzuschießen. Ein- und Austritt bekommen dieselbe Zahl.';

  @override
  String get g81Rule2 =>
      'Tippe ein Feld an, um dort einen Spiegel zu markieren: / dann \\ dann nichts.';

  @override
  String get g81Rule3 =>
      'Drücke Prüfen, wenn du glaubst, sie zu haben. Du liegst richtig, wenn jeder Laser aus deiner Kiste genauso herauskäme wie aus der echten. Eine falsche Prüfung kostet 5.';

  @override
  String get g81Tip1 =>
      'Ein Laser, der gegenüber seinem Eintritt austritt, traf keinen Spiegel.';

  @override
  String get g81Tip2 =>
      'Die Punktzahl sind abgefeuerte Laser plus falsche Prüfungen – weniger ist besser.';

  @override
  String get g81Top => 'oben';

  @override
  String get g81Right => 'rechts';

  @override
  String get g81Bottom => 'unten';

  @override
  String get g81Left => 'links';

  @override
  String get g81AlreadyFired =>
      'Schon abgefeuert – dieser Laser hat dir alles verraten.';

  @override
  String g81NotYet(num count, Object cost) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch nicht: $count Laser kämen anders heraus. Das kostet $cost.',
      one: 'Noch nicht: $count Laser käme anders heraus. Das kostet $cost.',
    );
    return '$_temp0';
  }

  @override
  String get g81FoundThem => 'Du hast sie gefunden.';

  @override
  String get g81TapPort =>
      'Tippe einen Anschluss am Rand an, um einen Laser abzufeuern.';

  @override
  String g81MirrorsMarked(Object marked, Object total) {
    return '$marked von $total Spiegeln markiert.';
  }

  @override
  String get g81RestartBox => 'Diese Kiste neu beginnen';

  @override
  String get g81Lasers => 'Laser';

  @override
  String g81FoundScore(Object score) {
    return 'Gefunden mit $score Punkten';
  }

  @override
  String g81LasersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Laser',
      one: '$count Laser',
    );
    return '$_temp0';
  }

  @override
  String g81WrongChecks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count falsche Prüfungen',
      one: '$count falsche Prüfung',
    );
    return '$_temp0';
  }

  @override
  String get g81NewBox => 'Neue Kiste';

  @override
  String get commonCheck => 'Prüfen';

  @override
  String get g81ShowMirror => 'Einen Spiegel zeigen';

  @override
  String g81Port(Object side, Object number) {
    return 'Anschluss $side $number';
  }

  @override
  String get g81Fire => 'abfeuern';

  @override
  String g81Shot(Object label) {
    return 'Schuss $label';
  }

  @override
  String get g81Mirror => 'Spiegel';

  @override
  String get g81Marked => 'markiert';

  @override
  String get g82Objective =>
      'Streiche Zahlen, sodass die übrigen in jeder Zeile und Spalte die Zahl daneben ergeben – ohne doppelte Ziffer in Zeile oder Spalte.';

  @override
  String get g82Rule1 =>
      'Tippe eine Zahl an, um sie zu streichen; erneut, um sie zurückzuholen.';

  @override
  String get g82Rule2 =>
      'Halte eine Zahl gedrückt, um sie als sicher bleibend einzukreisen.';

  @override
  String get g82Rule3 =>
      'Die Zahl rechts ist das Ziel der Zeile, die darunter das der Spalte. Jedes Rätsel hat genau eine Lösung.';

  @override
  String get g82Tip1 =>
      'Zwei gleiche Ziffern in einer Zeile: Mindestens eine muss weg.';

  @override
  String get g82Tip2 =>
      'Eine Zeile, deren Zahlen schon ihre Vorgabe ergeben, behält alle.';

  @override
  String get g82AllMet => 'Alle Summen stimmen, ohne Wiederholung.';

  @override
  String g82Repeats(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Zahlen wiederholen sich in einer fertigen Zeile oder Spalte.',
      one: '$count Zahl wiederholt sich in einer fertigen Zeile oder Spalte.',
    );
    return '$_temp0';
  }

  @override
  String g82SumsMet(Object met, Object total) {
    return '$met von $total Summen stimmen.';
  }

  @override
  String get g82HideRepeats => 'Wiederholungen ausblenden';

  @override
  String get g82ShowRepeats => 'Wiederholungen zeigen';

  @override
  String g82Clue(Object what, Object target, Object sum) {
    return '$what, Ziel $target, jetzt $sum';
  }

  @override
  String get g82CrossedOut => 'gestrichen';

  @override
  String get g82Circled => 'eingekreist';

  @override
  String get g82RepeatsLine => 'wiederholt sich in einer fertigen Reihe';

  @override
  String get g83Objective =>
      'Fülle das Gitter so, dass jede Zeile, jede Spalte und jede umrandete Region jede Ziffer einmal enthält.';

  @override
  String get g83Rule1 =>
      'Die Regionen sind unregelmäßig: Jede ist fett umrandet und hat so viele Felder, wie das Gitter breit ist.';

  @override
  String get g83Rule2 =>
      'Tippe ein Feld an, dann eine Ziffer. Ziffern, die eine Regel brechen, werden rot.';

  @override
  String get g83Rule3 => 'Jedes Rätsel hat genau eine Lösung.';

  @override
  String get g83Tip1 =>
      'Regionen, die in eine Zeile oder Spalte hineinragen, können eine Ziffer auf den Teil außerhalb festlegen.';

  @override
  String get g83ClearDigits => 'Meine Ziffern löschen';

  @override
  String get g83Empty => 'Leer';

  @override
  String get g83Dealing => 'Rätsel wird erstellt…';

  @override
  String g83InCage(Object count, Object sum) {
    return 'in einem Käfig aus $count mit Summe $sum';
  }

  @override
  String g83ArrowCircle(Object count) {
    return 'Kreis eines Pfeils aus $count';
  }

  @override
  String get g83OnArrow => 'auf einem Pfeil';

  @override
  String get g84Objective =>
      'Fülle das Gitter so, dass jede Zeile, Spalte und Box jede Ziffer einmal enthält – und die Ziffern entlang jedes Pfeils die Ziffer im Kreis ergeben.';

  @override
  String get g84Rule1 =>
      'Ein Pfeil beginnt an einem Kreis. Die Felder entlang des Schafts ergeben die Ziffer im Kreis; sie dürfen sich wiederholen, wenn sie nicht in derselben Zeile, Spalte oder Box liegen.';

  @override
  String get g84Tip1 =>
      'Ein Kreis ist immer größer als jede einzelne Ziffer auf seinem Pfeil.';

  @override
  String get g84Tip2 =>
      'Ein Pfeil aus zwei Feldern auf einem 1–9-Gitter hat nie einen Kreis mit 1 oder 2.';

  @override
  String get g85Objective =>
      'Fülle das Gitter so, dass jede Zeile, Spalte und Box jede Ziffer einmal enthält – und die Ziffern in jedem gestrichelten Käfig die kleine Zahl in seiner Ecke ergeben.';

  @override
  String get g85Rule1 => 'In einem Käfig wiederholt sich keine Ziffer.';

  @override
  String get g85Rule3 =>
      'Jedes Rätsel hat genau eine Lösung, oft ganz ohne vorgegebene Ziffern.';

  @override
  String get g85Tip1 =>
      'Jede Zeile, Spalte und Box ergibt dieselbe Summe: 21 bei 6×6, 45 bei 9×9.';

  @override
  String get g85Tip2 =>
      'Ein Käfig aus zwei Feldern mit 3 kann nur 1 und 2 enthalten.';

  @override
  String get g86Objective =>
      'Stelle N Damen so auf ein N×N-Brett, dass keine zwei eine Zeile, Spalte oder Diagonale teilen – und finde dann alle anderen Lösungen.';

  @override
  String get g86Rule1 =>
      'Tippe ein Feld an, um eine Dame zu setzen; erneut, um sie zu entfernen.';

  @override
  String get g86Rule2 =>
      'Damen, die sich angreifen, werden rot. Schattierte Felder stehen unter Angriff.';

  @override
  String get g86Rule3 =>
      'Jede Größe hat eine feste Zahl von Lösungen: 2 bei 4×4, 92 bei 8×8. Jede gefundene Lösung wird gespeichert.';

  @override
  String get g86Tip1 =>
      'Eine Dame pro Zeile und Spalte – fange oben an und arbeite dich nach unten.';

  @override
  String get g86Tip2 => 'Eine Dame in der Ecke blockiert eine ganze Diagonale.';

  @override
  String get g86HintSolved =>
      'Mit Tipp gelöst – nicht in deine Sammlung aufgenommen.';

  @override
  String get g86FoundBefore =>
      'Diese hast du schon gefunden. Leere das Brett und versuche eine andere.';

  @override
  String get g86NoAnswer => 'Keine Lösung behält diese Damen – nimm eine weg.';

  @override
  String get g86NoAttack => 'Keine Dame greift eine andere an.';

  @override
  String g86UnderAttack(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Damen werden angegriffen.',
      one: '$count Dame wird angegriffen.',
    );
    return '$_temp0';
  }

  @override
  String g86LeftToPlace(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Damen zu setzen.',
      one: 'Noch $count Dame zu setzen.',
    );
    return '$_temp0';
  }

  @override
  String get g86HideAttacked => 'Angegriffene Felder ausblenden';

  @override
  String get g86ShowAttacked => 'Angegriffene Felder zeigen';

  @override
  String get g86Queens => 'Damen';

  @override
  String get g86NewAnswer => 'Eine neue Lösung!';

  @override
  String g86AllFound(Object total, Object size) {
    return 'Du hast alle $total für $size×$size gefunden.';
  }

  @override
  String g86FoundOf(Object found, Object total, Object size) {
    return '$found von $total für $size×$size gefunden.';
  }

  @override
  String get g86FindAnother => 'Weitere finden';

  @override
  String get g86Clear => 'Leeren';

  @override
  String get g86Queen => 'Dame';

  @override
  String get g86UnderAttackState => 'angegriffen';

  @override
  String get g86Attacked => 'bedroht';

  @override
  String get g87Objective =>
      'Bewege den Springer so, dass er jedes Feld des Bretts genau einmal betritt.';

  @override
  String get g87Rule1 =>
      'Tippe ein Feld an, um den Springer dort hinzustellen. Auf 5×5 können nur die markierten Felder eine Tour beginnen.';

  @override
  String get g87Rule2 =>
      'Tippe dann ein hervorgehobenes Feld an: Ein Springer zieht zwei Felder in eine Richtung und eins in die andere.';

  @override
  String get g87Rule3 =>
      'Rückgängig nimmt einen Zug zurück. Eine Zahl zeigt, wann jedes Feld besucht wurde.';

  @override
  String get g87Tip1 =>
      'Besuche zuerst Felder mit wenigen Ausgängen – Ecken und Ränder.';

  @override
  String get g87Tip2 =>
      'Wer immer auf das Feld mit den wenigsten Folgezügen zieht, findet fast immer eine Tour.';

  @override
  String get g87NoStart =>
      'Von dort kann keine Tour beginnen – wähle ein markiertes Feld.';

  @override
  String get g87BadMove =>
      'Ein Springer zieht zwei Felder in eine Richtung und eins in die andere, auf ein noch nicht besuchtes Feld.';

  @override
  String get g87TapMarked => 'Tippe zum Start ein markiertes Feld an.';

  @override
  String get g87NoTourQuick =>
      'Von hier keine Tour schnell gefunden – versuche, Züge zurückzunehmen.';

  @override
  String get g87NoTourFinish =>
      'Von hier lässt sich keine Tour beenden – nimm einige Züge zurück.';

  @override
  String get g87AllVisited => 'Jedes Feld besucht!';

  @override
  String get g87TapPlace => 'Tippe ein Feld an, um den Springer zu setzen.';

  @override
  String g87StuckAfter(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Keine Züge mehr nach $count Feldern – nimm zurück und versuche einen anderen Weg.',
      one:
          'Keine Züge mehr nach $count Feld – nimm zurück und versuche einen anderen Weg.',
    );
    return '$_temp0';
  }

  @override
  String g87SquaresLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Felder.',
      one: 'Noch $count Feld.',
    );
    return '$_temp0';
  }

  @override
  String get g87Visited => 'Besucht';

  @override
  String get g87FullTour => 'Eine komplette Tour!';

  @override
  String g87StuckBanner(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Festgefahren nach $count Feldern',
      one: 'Festgefahren nach $count Feld',
    );
    return '$_temp0';
  }

  @override
  String g87AllSquares(Object count) {
    return 'Alle $count Felder, jedes einmal.';
  }

  @override
  String get g87UndoAnother =>
      'Nimm Züge zurück, um einen anderen Weg zu finden.';

  @override
  String g87Knight(Object move) {
    return 'Springer, Zug $move';
  }

  @override
  String g87VisitedOn(Object move) {
    return 'besucht in Zug $move';
  }

  @override
  String get g87NotVisited => 'nicht besucht';

  @override
  String get g87CanJump => 'Springer kann hierher springen';

  @override
  String get g87CanStart => 'hier kann eine Tour beginnen';

  @override
  String get g88Objective =>
      'Färbe jedes Land so, dass keine zwei Länder mit gemeinsamer Grenze dieselbe Farbe haben.';

  @override
  String get g88Rule1 =>
      'Wähle unten eine Farbe und tippe ein Land an, um es zu füllen. Tippe es mit derselben Farbe erneut an oder nimm den Radierer, um es zu leeren.';

  @override
  String get g88Rule2 =>
      'Länder, die sich nur an einer Ecke treffen, haben keine gemeinsame Grenze.';

  @override
  String get g88Rule3 =>
      'Länder mit Punkt sind vorgefärbt und lassen sich nicht ändern. Sie lassen genau eine Lösung zu.';

  @override
  String get g88Rule4 =>
      'Eine Grenze zwischen zwei gleichfarbigen Ländern wird rot.';

  @override
  String get g88Tip1 =>
      'Suche ein Land, dessen Nachbarn schon drei Farben zeigen: Es muss die vierte bekommen.';

  @override
  String get g88Tip2 =>
      'Jede Farbe hat ein eigenes Zeichen, sodass man sie auch ohne Farbsehen unterscheiden kann.';

  @override
  String g88ColouredIn(Object time) {
    return 'Gefärbt in $time';
  }

  @override
  String g88Countries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Länder',
      one: '$count Land',
    );
    return '$_temp0';
  }

  @override
  String get g88NewMap => 'Neue Karte';

  @override
  String get g88AllColoured => 'Jedes Land gefärbt!';

  @override
  String g88Clashes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Länder haben dieselbe Farbe wie ein Nachbar.',
      one: '$count Land hat dieselbe Farbe wie ein Nachbar.',
    );
    return '$_temp0';
  }

  @override
  String get g88PickColour => 'Wähle eine Farbe und tippe ein Land an.';

  @override
  String g88Paint(Object colour) {
    return 'Mit $colour malen';
  }

  @override
  String get g88Eraser => 'Radierer';

  @override
  String g88Country(Object number) {
    return 'Land $number';
  }

  @override
  String get g88Uncoloured => 'ungefärbt';

  @override
  String g88Borders(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'grenzt an $count Länder',
      one: 'grenzt an $count Land',
    );
    return '$_temp0';
  }

  @override
  String get g88Clash => 'gleiche Farbe wie ein Nachbar';

  @override
  String get g89Objective =>
      'Fahre jede Linie genau einmal nach, ohne den Stift abzusetzen.';

  @override
  String get g89Rule1 =>
      'Berühre einen Punkt, um den Stift aufzusetzen, und ziehe dann die Linien entlang – oder tippe einen umrandeten Punkt nach dem anderen an.';

  @override
  String get g89Rule2 =>
      'Jede Linie lässt sich nur einmal zeichnen. Rückgängig nimmt die letzte Linie zurück.';

  @override
  String get g89Rule3 =>
      'Wenn sich die übrigen Linien nicht mehr alle zeichnen lassen, erfährst du es sofort.';

  @override
  String get g89Tip1 =>
      'Zähle die Linien an jedem Punkt. Haben zwei Punkte eine ungerade Zahl, beginne an einem davon – die Zeichnung endet am anderen.';

  @override
  String get g89Tip2 =>
      'Vermeide eine Linie, die der einzige Weg zurück zu noch nicht gezeichneten Linien ist.';

  @override
  String get g89AllDrawn => 'Alle Linien gezeichnet!';

  @override
  String get g89TouchDot => 'Berühre einen Punkt, um den Stift aufzusetzen.';

  @override
  String get g89Stuck =>
      'Von diesem Punkt geht keine Linie mehr ab – nimm zurück.';

  @override
  String get g89CannotFinish =>
      'Die übrigen Linien lassen sich nicht mehr alle zeichnen – nimm zurück.';

  @override
  String g89LinesLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Linien.',
      one: 'Noch $count Linie.',
    );
    return '$_temp0';
  }

  @override
  String get g89RestartDrawing => 'Diese Zeichnung neu beginnen';

  @override
  String get g89Lines => 'Linien';

  @override
  String g89DrawnIn(Object time) {
    return 'Gezeichnet in $time';
  }

  @override
  String get g89NewDrawing => 'Neue Zeichnung';

  @override
  String g89LinesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Linien',
      one: '$count Linie',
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
      other: '$left von $total Linien übrig',
      one: '$left von $total Linie übrig',
    );
    return '$_temp0';
  }

  @override
  String get g89PenHere => 'Stift hier';

  @override
  String get g89CanDraw => 'hierhin zeichenbar';

  @override
  String get g90Objective =>
      'Finde Tripel, bis der Stapel leer ist – so schnell du kannst.';

  @override
  String get g90Rule1 =>
      'Jede Karte hat vier Merkmale: wie viele Zeichen, ihre Farbe, ihre Form und ihre Füllung.';

  @override
  String get g90Rule2 =>
      'Drei Karten sind ein Tripel, wenn jedes Merkmal auf allen dreien gleich oder auf allen dreien verschieden ist.';

  @override
  String get g90Rule3 =>
      'Tippe drei Karten an. Ein Tripel wird entfernt und ersetzt; sonst erfährst du, welches Merkmal es bricht.';

  @override
  String get g90Rule4 =>
      'Liegt kein Tripel auf dem Tisch, werden drei weitere Karten ausgeteilt.';

  @override
  String get g90Tip1 =>
      'Zu zwei beliebigen Karten gibt es genau eine, die sie ergänzt. Wähle zwei, überlege die dritte und suche sie.';

  @override
  String get g90Tip2 =>
      'Ein Tipp wählt zwei Karten eines Tripels, aber die Zeit wird dann nicht gewertet.';

  @override
  String g90Circles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Kreise',
      one: '$count Kreis',
    );
    return '$_temp0';
  }

  @override
  String g90Triangles(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dreiecke',
      one: '$count Dreieck',
    );
    return '$_temp0';
  }

  @override
  String g90Squares(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Quadrate',
      one: '$count Quadrat',
    );
    return '$_temp0';
  }

  @override
  String get g90Blue => 'blau';

  @override
  String get g90Amber => 'bernsteinfarben';

  @override
  String get g90Pink => 'rosa';

  @override
  String get g90Solid => 'gefüllt';

  @override
  String get g90Striped => 'gestreift';

  @override
  String get g90Outlined => 'nur Umriss';

  @override
  String get g90FeatCount => 'Anzahl';

  @override
  String get g90FeatColour => 'Farbe';

  @override
  String get g90FeatShape => 'Form';

  @override
  String get g90FeatFill => 'Füllung';

  @override
  String g90NotTriple(Object features) {
    return 'Kein Tripel – weder alle gleich noch alle verschieden: $features.';
  }

  @override
  String get g90Triple => 'Tripel!';

  @override
  String get g90CardsAdded => 'Kein Tripel auf dem Tisch – 3 Karten dazu.';

  @override
  String get g90HintPicked =>
      'Zwei Karten eines Tripels sind gewählt – finde die dritte.';

  @override
  String g90DeckCleared(Object time) {
    return 'Stapel geschafft in $time';
  }

  @override
  String g90TriplesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tripel',
      one: '$count Tripel',
    );
    return '$_temp0';
  }

  @override
  String g90MissesCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fehlgriffe',
      one: '$count Fehlgriff',
    );
    return '$_temp0';
  }

  @override
  String g90DeckLine(Object deck, Object misses) {
    return 'Stapel: $deck  ·  Fehlgriffe: $misses';
  }

  @override
  String get g90TapThree => 'Tippe drei Karten an, die ein Tripel bilden.';

  @override
  String g90Card(Object number) {
    return 'Karte $number';
  }

  @override
  String get commonPicked => 'gewählt';

  @override
  String get g93Objective =>
      'Finde die Regel hinter fünf Zahlen und nenne die sechste.';

  @override
  String get g93Rule1 =>
      'Tippe deine Antwort auf dem Ziffernblock ein und drücke Prüfen. Du hast zwei Versuche.';

  @override
  String get g93Rule2 =>
      'Jede Frage hat genau eine Antwort unter den 50 Folgenarten, die das Spiel kennt; die Regel wird danach gezeigt.';

  @override
  String get g93Rule3 =>
      'Richtige Antworten nacheinander bilden eine Serie. Eine falsche Antwort, Aufgeben oder Überspringen beendet sie; eine richtige Antwort nach einem Tipp hält sie, erhöht sie aber nicht.';

  @override
  String get g93Tip1 =>
      'Sieh dir die Abstände zwischen den Zahlen an. Ändern sie sich, sieh dir die Abstände zwischen den Abständen an.';

  @override
  String get g93Tip2 =>
      'Wachsen die Zahlen sehr schnell, teile jede durch die vorige.';

  @override
  String get g93Tip3 => 'Der Tipp zeigt dir die Abstände.';

  @override
  String g93NotValue(Object value) {
    return 'Nicht $value – noch ein Versuch.';
  }

  @override
  String get g93Tries => 'Versuche';

  @override
  String g93SeqLabel(Object terms) {
    return 'Folge $terms, und dann?';
  }

  @override
  String g93YourAnswer(Object answer) {
    return 'Deine Antwort $answer';
  }

  @override
  String g93Gaps(Object gaps) {
    return 'Abstände: $gaps';
  }

  @override
  String get g93NextSequence => 'Nächste Folge';

  @override
  String get g93GiveUp => 'Aufgeben';

  @override
  String get g93RightHint => 'Richtig – mit Tipp.';

  @override
  String g93AnswerIs(Object answer) {
    return 'Die Antwort ist $answer.';
  }

  @override
  String g93SeqAdd(Object a) {
    return 'Jedes Mal $a dazu.';
  }

  @override
  String g93SeqTakeAway(Object a) {
    return 'Jedes Mal $a weg.';
  }

  @override
  String get g93SeqDoubleEach => 'Jedes Mal verdoppeln.';

  @override
  String get g93SeqTriple => 'Jedes Mal mal 3.';

  @override
  String get g93SeqTimesTen => 'Jedes Mal mal 10.';

  @override
  String get g93SeqHalve => 'Jedes Mal halbieren.';

  @override
  String get g93SeqSquares => 'Quadratzahlen: n × n.';

  @override
  String g93SeqTwoSteps(Object a, Object b) {
    return 'Abwechselnd $a und $b dazu.';
  }

  @override
  String get g93SeqEachTwice => 'Jede Zahl zweimal, aufwärts gezählt.';

  @override
  String get g93SeqTriangles => 'Dreieckszahlen: jedes Mal eins mehr dazu.';

  @override
  String get g93SeqCubes => 'Kubikzahlen: n × n × n.';

  @override
  String get g93SeqAddTwoBefore => 'Addiere die zwei Zahlen davor.';

  @override
  String get g93SeqTimesFour => 'Jedes Mal mal 4.';

  @override
  String get g93SeqTimesFive => 'Jedes Mal mal 5.';

  @override
  String g93SeqStepGrowsOne(Object a, Object b, Object c) {
    return '$a dazu, dann $b, dann $c: Der Schritt wächst um 1.';
  }

  @override
  String g93SeqStepGrowsMore(Object a, Object b, Object c, Object k) {
    return '$a dazu, dann $b, dann $c: Der Schritt wächst um $k.';
  }

  @override
  String g93SeqSquaresPlus(Object a) {
    return 'Quadratzahlen plus $a.';
  }

  @override
  String get g93SeqSquaresMinusOne => 'Quadratzahlen minus 1.';

  @override
  String g93SeqDoubleAdd(Object a) {
    return 'Verdoppeln, dann $a dazu.';
  }

  @override
  String g93SeqDoubleTakeAway(Object a) {
    return 'Verdoppeln, dann $a weg.';
  }

  @override
  String g93SeqTripleTakeAway(Object a) {
    return 'Mal 3, dann $a weg.';
  }

  @override
  String get g93SeqPrimes => 'Primzahlen.';

  @override
  String get g93SeqOblong => 'n × (n + 1): 1 × 2, 2 × 3, 3 × 4 und so weiter.';

  @override
  String g93SeqStepDoubles(Object a, Object b, Object c) {
    return '$a dazu, dann $b, dann $c: Der Schritt verdoppelt sich.';
  }

  @override
  String get g93SeqOddSquares => 'Quadrate ungerader Zahlen.';

  @override
  String get g93SeqSquaresDown => 'Quadratzahlen, abwärts gezählt.';

  @override
  String g93SeqUpDown(Object a, Object b) {
    return 'Abwechselnd $a dazu und $b weg.';
  }

  @override
  String g93SeqTwoSequences(Object a, Object b) {
    return 'Zwei Folgen wechseln sich ab: Die eine addiert $a, die andere $b.';
  }

  @override
  String get g93SeqPowersMinusOne =>
      'Eins weniger als 2, 4, 8, 16 und so weiter.';

  @override
  String g93SeqDoubleAddTurn(Object a) {
    return 'Abwechselnd verdoppeln und $a dazu.';
  }

  @override
  String get g93SeqTimesOneMore =>
      'Mal 2, dann mal 3, dann mal 4 und so weiter.';

  @override
  String get g93SeqAddThreeBefore => 'Addiere die drei Zahlen davor.';

  @override
  String get g93SeqDoubleAddBefore =>
      'Verdopple die letzte Zahl und addiere die davor.';

  @override
  String get g93SeqStepsSquares =>
      '1 dazu, dann 4, dann 9, dann 16: Quadratzahlen.';

  @override
  String get g93SeqStepsPrimes => '2 dazu, dann 3, dann 5, dann 7: Primzahlen.';

  @override
  String get g93SeqTetrahedral =>
      'Addiere nacheinander die Dreieckszahlen 1, 3, 6, 10 …';

  @override
  String get g93SeqCubesPlusOne => 'Kubikzahlen plus 1.';

  @override
  String get g93SeqCentredSquares =>
      '4 dazu, dann 8, dann 12: Der Schritt wächst um 4.';

  @override
  String get g93SeqPowersPlusN => '2ⁿ + n: eine Zweierpotenz plus ihre Stelle.';

  @override
  String get g93SeqCollatz => 'Gerade Zahl halbieren; ungerade mal 3 plus 1.';

  @override
  String get g93SeqAddDigits => 'Addiere zur Zahl ihre eigenen Ziffern.';

  @override
  String g93SeqOneMoreDigit(Object a) {
    return 'Hänge noch eine $a an.';
  }

  @override
  String get g93SeqNextDigit => 'Hänge die nächste Ziffer an.';

  @override
  String get g93SeqTimesMinusTwo => 'Jedes Mal mal −2.';

  @override
  String g93SeqTakeAwayMore(Object a, Object b, Object c) {
    return '$a weg, dann $b, dann $c: jedes Mal eins mehr.';
  }

  @override
  String get g93SeqDivideThree => 'Jedes Mal durch 3.';

  @override
  String get g93SeqTimesTwoThree => 'Abwechselnd mal 2 und mal 3.';

  @override
  String get g93SeqPrimeSquares => 'Quadrate von Primzahlen.';

  @override
  String get g93SeqSumBefore => 'Jede Zahl ist die Summe aller Zahlen davor.';

  @override
  String g93SeqAddDouble(Object a) {
    return 'Abwechselnd $a dazu und verdoppeln.';
  }

  @override
  String get commonOpAdd => 'Addieren';

  @override
  String get commonOpSubtract => 'Subtrahieren';

  @override
  String get commonOpMultiply => 'Multiplizieren';

  @override
  String get commonOpDivide => 'Dividieren';

  @override
  String commonPlace(Object number) {
    return 'Platz $number';
  }

  @override
  String get commonUsed => 'verbraucht';

  @override
  String commonMadeFrom(Object expression) {
    return 'aus $expression';
  }

  @override
  String get commonRound => 'Runde';

  @override
  String commonPoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Punkte',
      one: '$count Punkt',
    );
    return '$_temp0';
  }

  @override
  String get commonNextRound => 'Nächste Runde';

  @override
  String get commonRight => 'Richtig!';

  @override
  String get commonMinus => 'Minus';

  @override
  String get commonLives => 'Leben';

  @override
  String get commonOutOfLives => 'Keine Leben mehr';

  @override
  String commonRightCount(Object count) {
    return '$count richtig';
  }

  @override
  String get commonNewRun => 'Neuer Lauf';

  @override
  String get commonYourPick => 'deine Wahl';

  @override
  String commonSecondsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sekunden',
      one: '$count Sekunde',
    );
    return '$_temp0';
  }

  @override
  String get g91Objective =>
      'Nutze alle vier Zahlen je einmal mit + − × ÷, um 24 zu erhalten.';

  @override
  String get g91Rule1 =>
      'Tippe eine Zahl, eine Rechenart, dann eine weitere Zahl an: Beide werden zu ihrem Ergebnis, an der Stelle der zweiten.';

  @override
  String get g91Rule2 =>
      'Mach weiter, bis eine Zahl übrig ist. Ist sie 24, gewinnst du.';

  @override
  String get g91Rule3 =>
      'Division ist exakt – Brüche wie 8/3 bleiben erhalten.';

  @override
  String get g91Rule4 =>
      'Rückgängig nimmt einen Schritt zurück. Jede Aufgabe ist lösbar.';

  @override
  String get g91Rule5 =>
      'Löse Aufgaben nacheinander für eine Serie. Ein Tipp, die Lösung oder Überspringen beendet sie.';

  @override
  String get g91Tip1 =>
      'Suche zwei Zahlen, die zusammen 24 ergeben – 3 und 8, 4 und 6, 2 und 12 – und baue eine aus dem Rest.';

  @override
  String get g91Tip2 =>
      'Schwere Aufgaben brauchen unterwegs einen Bruch oder haben sehr wenige Lösungen.';

  @override
  String get g91DivZero => 'Durch null kann man nicht teilen.';

  @override
  String g91NotTwentyFour(Object value) {
    return 'Das ergibt $value, nicht 24 – nimm zurück und versuche es erneut.';
  }

  @override
  String get g91NoLonger =>
      'Daraus lässt sich 24 nicht mehr bilden – nimm zurück.';

  @override
  String g91NextStep(Object step) {
    return 'Nächster Schritt: $step';
  }

  @override
  String g91WithHelp(Object expression) {
    return '$expression – mit Hilfe';
  }

  @override
  String get g91NextDeal => 'Nächste Aufgabe';

  @override
  String get g91OneAnswer => 'Eine Lösung';

  @override
  String get g91TapNumber => 'Tippe eine Zahl an.';

  @override
  String get g91NowOperation => 'Jetzt eine Rechenart – oder eine andere Zahl.';

  @override
  String get g91NowSecond => 'Jetzt die zweite Zahl.';

  @override
  String get g91Answer => 'Lösung';

  @override
  String get g92Objective =>
      'Kombiniere sechs Zahlen mit + − × ÷, um möglichst nah ans Ziel zu kommen.';

  @override
  String get g92Rule2 =>
      'Jeder Schritt muss eine ganze Zahl über null ergeben. Nicht jede Zahl muss verwendet werden.';

  @override
  String get g92Rule3 =>
      'Triffst du das Ziel, endet die Runde. Sonst drücke Fertig: Deine nächste Zahl zählt.';

  @override
  String get g92Rule4 =>
      'Exakt gibt 10, bis 5 daneben 7, bis 10 daneben 5. Ein Spiel hat fünf Runden; jedes Ziel ist exakt erreichbar.';

  @override
  String get g92Tip1 =>
      'Komm zuerst mit den großen Zahlen nah ans Ziel und gleiche den Rest mit den kleinen aus.';

  @override
  String get g92Tip2 =>
      'Mit einer kleinen Zahl malnehmen und eine andere addieren oder abziehen ist der übliche Weg.';

  @override
  String get g92SubOrder =>
      'Zieh die kleinere von der größeren ab – Ergebnisse bleiben über null.';

  @override
  String get g92NotExact => 'Das geht nicht glatt auf.';

  @override
  String g92Exact(Object expression, Object target) {
    return 'Exakt! $expression = $target. +10';
  }

  @override
  String g92ClosestPts(Object value, Object off, Object points) {
    return 'Am nächsten: $value, $off daneben. +$points';
  }

  @override
  String g92OneWay(Object answer, Object target) {
    return 'Ein Weg: $answer = $target';
  }

  @override
  String g92RoundsDetail(Object scores, Object max) {
    return 'Runden: $scores (von $max)';
  }

  @override
  String get g92Dealing => 'Wird ausgeteilt…';

  @override
  String g92TargetLabel(Object target) {
    return 'Ziel $target';
  }

  @override
  String g92ClosestSoFar(Object value, Object off) {
    return 'Bisher am nächsten: $value ($off daneben).';
  }

  @override
  String g92DonePoints(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fertig – $count Punkte',
      one: 'Fertig – $count Punkt',
    );
    return '$_temp0';
  }

  @override
  String get g94Objective => 'Finde das eine von fünf, das nicht dazugehört.';

  @override
  String get g94Rule1 =>
      'Vier haben etwas gemeinsam – eine Form, eine Farbe, eine Art Zahl, eine Wortgruppe. Tippe das fünfte an.';

  @override
  String get g94Rule2 =>
      'Jede Runde hat genau eine Antwort; der Grund erscheint nach deiner Wahl.';

  @override
  String get g94Rule3 =>
      'Ein Lauf hat 100 Runden und 3 Leben. Eine falsche Wahl kostet ein Leben.';

  @override
  String get g94Rule4 =>
      'Die Runden werden schwerer: Formen unterscheiden sich mehr, Zahlen folgen feineren Regeln, Wörter stammen aus näheren Gruppen.';

  @override
  String get g94Tip1 =>
      'Prüfe jedes Merkmal nacheinander: bei Formen Form, Farbe, Füllung und Größe.';

  @override
  String get g94Tip2 =>
      'Bei Zahlen: gerade und ungerade, Vielfache, Quadrate und Primzahlen.';

  @override
  String g94AllRounds(Object count) {
    return 'Alle $count Runden!';
  }

  @override
  String g94OutOfLivesAt(Object round) {
    return 'Keine Leben mehr in Runde $round';
  }

  @override
  String g94RoundOf(Object round, Object total) {
    return 'Runde $round von $total: Was gehört nicht dazu?';
  }

  @override
  String get g94TapOdd => 'Tippe auf das, was nicht dazugehört.';

  @override
  String g94RightReason(Object reason) {
    return 'Richtig! $reason';
  }

  @override
  String g94WrongReason(Object reason) {
    return 'Nicht dieses. $reason';
  }

  @override
  String g94Item(Object number) {
    return 'Element $number';
  }

  @override
  String get g94TheOdd => 'gehört nicht dazu';

  @override
  String get g95Objective =>
      'Sieh dir ein Muster auf den Punkten an und zeichne es dann nach.';

  @override
  String get g95Rule1 =>
      'Das Muster wird Linie für Linie gezeichnet und dann verborgen.';

  @override
  String get g95Rule2 =>
      'Zeichne es in einem Zug – oder tippe die Punkte der Reihe nach an. Eine Linie über einen unbenutzten Punkt nimmt ihn mit, wie bei der Handysperre.';

  @override
  String get g95Rule3 =>
      'Heb den Finger zum Prüfen. Muster beginnen mit 4 Punkten und wachsen alle zwei richtigen Antworten um einen, bis 9.';

  @override
  String get g95Rule4 =>
      'Du hast 3 Leben. Ein falsches Muster kostet eines und zeigt das richtige.';

  @override
  String get g95Tip1 =>
      'Sag dir die Form vor: „runter, rüber, die Diagonale hoch\".';

  @override
  String get g95Tip2 => 'Achte auf den Anfang – der erste Punkt ist umringt.';

  @override
  String get g95Watch => 'Schau zu…';

  @override
  String g95DrawNow(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jetzt zeichnen – $count Punkte.',
      one: 'Jetzt zeichnen – $count Punkt.',
    );
    return '$_temp0';
  }

  @override
  String g95DotsOf(Object drawn, Object total) {
    return '$drawn von $total Punkten.';
  }

  @override
  String get g95NotQuite => 'Nicht ganz – das richtige Muster ist grün.';

  @override
  String get g95ClearDrawing => 'Meine Zeichnung löschen';

  @override
  String g95PatternsRight(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Muster richtig',
      one: '$count Muster richtig',
    );
    return '$_temp0';
  }

  @override
  String g95DotPattern(Object count) {
    return 'Muster mit $count Punkten';
  }

  @override
  String get g95NextPattern => 'Nächstes Muster';

  @override
  String g95Drawn(Object order) {
    return 'gezeichnet als $order.';
  }

  @override
  String g95PatternOrder(Object order) {
    return 'Muster $order.';
  }

  @override
  String get g96Objective =>
      'Finde die Option, die die Form gedreht zeigt – nicht gespiegelt.';

  @override
  String get g96Rule1 =>
      'Eine Option ist die Form um ein Viertel, halb oder drei Viertel gedreht. Die anderen sind ihr Spiegelbild oder eine Form mit einem verschobenen Feld.';

  @override
  String g96Rule2(Object seconds) {
    return 'Jede Runde hat $seconds Sekunden. Eine richtige Wahl gibt 10 plus einen Punkt pro verbleibender Sekunde.';
  }

  @override
  String g96Rule3(Object rounds) {
    return 'Ein Lauf hat $rounds Runden; die Formen wachsen dabei.';
  }

  @override
  String get g96Tip1 => 'Wähle ein Ende der Form und verfolge es beim Drehen.';

  @override
  String get g96Tip2 =>
      'Ein Spiegelbild lässt sich nie passend drehen – achte darauf, auf welcher Seite die Ausbuchtung ist.';

  @override
  String get g96QuarterCw => 'eine Vierteldrehung im Uhrzeigersinn';

  @override
  String get g96HalfTurn => 'eine halbe Drehung';

  @override
  String get g96QuarterCcw => 'eine Vierteldrehung gegen den Uhrzeigersinn';

  @override
  String g96TimeUp(Object option, Object turn) {
    return 'Zeit um! Option $option war $turn.';
  }

  @override
  String g96RightTurn(Object turn, Object points) {
    return 'Richtig – $turn. +$points';
  }

  @override
  String g96NotThat(Object option, Object turn) {
    return 'Nicht diese. Option $option war $turn.';
  }

  @override
  String g96RightOf(Object right, Object total) {
    return '$right von $total richtig';
  }

  @override
  String g96Shape(Object shape) {
    return 'Form: $shape';
  }

  @override
  String get g96Which => 'Welche ist gedreht, nicht gespiegelt?';

  @override
  String g96TimeLeft(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restzeit: $count Sekunden',
      one: 'Restzeit: $count Sekunde',
    );
    return '$_temp0';
  }

  @override
  String g96Option(Object number) {
    return 'Option $number';
  }

  @override
  String get g96TheTurned => 'die gedrehte Form';

  @override
  String get g97Objective =>
      'Tippe den Namen der Farbe an, in der das Wort gedruckt ist – nicht das Wort selbst.';

  @override
  String get g97Rule1 => 'BLAU in roter Tinte: Tippe ROT.';

  @override
  String get g97Rule2 =>
      'Manchmal passt das Wort zur Tinte, du kannst es also nicht einfach meiden.';

  @override
  String g97Rule3(Object seconds, Object penalty) {
    return 'Du hast $seconds Sekunden. Jede falsche Antwort kostet $penalty davon und beendet deine Serie.';
  }

  @override
  String get g97Rule4 =>
      'Am Ende siehst du deinen eigenen Stroop-Effekt: wie viel länger du brauchtest, wenn Wort und Tinte nicht passten.';

  @override
  String get g97Tip1 =>
      'Achte auf die Farbe, nicht die Buchstaben – blick leicht unscharf.';

  @override
  String get g97Tip2 =>
      'Genauigkeit zählt: Ein Fehler kostet mehr Zeit als eine sorgfältige Antwort.';

  @override
  String g97Summary(num mistakes, Object streak) {
    String _temp0 = intl.Intl.pluralLogic(
      mistakes,
      locale: localeName,
      other: '$mistakes Fehler, beste Serie $streak.',
      one: '$mistakes Fehler, beste Serie $streak.',
    );
    return '$_temp0';
  }

  @override
  String g97Slowed(Object ms) {
    return 'Unpassende Wörter haben dich um $ms ms gebremst';
  }

  @override
  String g97Faster(Object ms) {
    return 'Bei unpassenden Wörtern warst du $ms ms schneller';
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
  String get g97NameInk => 'Nenne die TINTENFARBE,\nnicht das Wort.';

  @override
  String g97WordInInk(Object word, Object ink) {
    return 'Das Wort $word, Tintenfarbe: $ink';
  }

  @override
  String g97RightStreak(Object streak) {
    return 'Richtig – Serie $streak';
  }

  @override
  String g97WrongPenalty(Object penalty) {
    return 'Falsch – −$penalty s';
  }

  @override
  String get g98Objective => 'Tippe, sobald die Fläche grün wird.';

  @override
  String get g98Rule1 =>
      'Tippe zum Start auf die Fläche. Warte, solange sie dunkel ist – die Wartezeit ist zufällig.';

  @override
  String get g98Rule2 => 'Wird sie grün, tippe so schnell du kannst.';

  @override
  String g98Rule3(Object ms) {
    return 'Tippen vor Grün oder innerhalb von $ms ms danach (schneller, als jemand reagieren kann, also geraten) ist ein Fehlstart: Die Runde wird wiederholt.';
  }

  @override
  String get g98Rule4 => 'Zehn Runden; dein Ergebnis ist der Durchschnitt.';

  @override
  String get g98Tip1 => 'Halte einen Finger knapp über der Fläche.';

  @override
  String get g98Tip2 => 'Sieh auf die Fläche, nicht auf den Finger.';

  @override
  String get g98TapToStart => 'Zum Starten tippen';

  @override
  String g98RoundsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Runden',
      one: '$count Runde',
    );
    return '$_temp0';
  }

  @override
  String get g98Tap => 'TIPPEN!';

  @override
  String get g98WaitGreen => 'Warte auf Grün…';

  @override
  String g98RoundOf(Object round, Object total) {
    return 'Runde $round von $total';
  }

  @override
  String get g98TooSoon => 'Zu früh!';

  @override
  String g98TryAgain(Object round) {
    return 'Tippe, um Runde $round zu wiederholen';
  }

  @override
  String g98Ms(Object ms) {
    return '$ms ms';
  }

  @override
  String g98TapForRound(Object round) {
    return 'Tippe für Runde $round';
  }

  @override
  String g98AverageOf(Object count) {
    return 'Durchschnitt aus $count';
  }

  @override
  String get g98AvgMs => 'Ø ms';

  @override
  String get g98BestMs => 'Bestwert ms';

  @override
  String g98AverageMs(Object ms) {
    return 'Durchschnitt $ms ms';
  }

  @override
  String g98FastSlow(Object fastest, Object slowest) {
    return 'Schnellste $fastest ms, langsamste $slowest ms';
  }

  @override
  String g98FalseStarts(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fehlstarts',
      one: '$count Fehlstart',
    );
    return '$_temp0';
  }

  @override
  String get g100Objective =>
      'Roll die Kugel ins Ziel, ohne in ein Loch zu fallen.';

  @override
  String get g100Rule1 =>
      'Wische, nutze die Pfeile oder die Pfeiltasten, um das Brett zu kippen. Die Kugel rollt, bis eine Wand sie stoppt.';

  @override
  String get g100Rule2 =>
      'Rollt die Kugel übers Ziel, fällt sie hinein: Level geschafft.';

  @override
  String get g100Rule3 =>
      'Rollt sie über ein Loch, fällt sie auch hinein – und es geht zurück zum Start.';

  @override
  String g100Rule4(Object levels) {
    return 'Jedes Level zeigt sein Par, die wenigsten möglichen Züge. Schaffe ein Level, um das nächste zu öffnen; es gibt $levels.';
  }

  @override
  String get g100Tip1 =>
      'Denk rückwärts: Welche Wände könnten die Kugel auf einer Linie mit dem Ziel stoppen?';

  @override
  String get g100Tip2 =>
      'Der Tipp zeigt den ersten Zug eines kürzesten Wegs von der Kugel aus.';

  @override
  String get g100IntoHole => 'Ins Loch – zurück zum Start.';

  @override
  String g100LevelIn(num moves, Object level) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Level $level in $moves Zügen',
      one: 'Level $level in $moves Zug',
    );
    return '$_temp0';
  }

  @override
  String get g100ThatIsPar => 'Das ist Par!';

  @override
  String g100LevelInfo(Object level, Object total, Object size) {
    return 'Level $level/$total · $size×$size';
  }

  @override
  String g100Holes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Löcher',
      one: '$count Loch',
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
    return 'Kugel in Zeile $ballRow, Spalte $ballCol; Ziel in Zeile $goalRow, Spalte $goalCol';
  }

  @override
  String g100Try(Object direction) {
    return 'Versuch es nach $direction.';
  }

  @override
  String get g100Swipe => 'Wische, um das Brett zu kippen.';

  @override
  String g100Tilt(Object direction) {
    return 'Nach $direction kippen';
  }

  @override
  String get g94OthersCircles => 'Alle anderen sind Kreise.';

  @override
  String get g94OthersTriangles => 'Alle anderen sind Dreiecke.';

  @override
  String get g94OthersSquares => 'Alle anderen sind Quadrate.';

  @override
  String get g94OthersPentagons => 'Alle anderen sind Fünfecke.';

  @override
  String get g94OthersStars => 'Alle anderen sind Sterne.';

  @override
  String get g94OthersBlue => 'Alle anderen sind blau.';

  @override
  String get g94OthersAmber => 'Alle anderen sind bernsteinfarben.';

  @override
  String get g94OthersGreen => 'Alle anderen sind grün.';

  @override
  String get g94OthersRed => 'Alle anderen sind rot.';

  @override
  String get g94OthersSolid => 'Alle anderen sind ausgefüllt.';

  @override
  String get g94OthersOutlined => 'Alle anderen sind nur umrandet.';

  @override
  String get g94OthersLarge => 'Alle anderen sind groß.';

  @override
  String get g94OthersSmall => 'Alle anderen sind klein.';

  @override
  String get g94OthersEven => 'Alle anderen sind gerade.';

  @override
  String get g94OthersOdd => 'Alle anderen sind ungerade.';

  @override
  String g94OthersMultiple(Object n) {
    return 'Alle anderen sind Vielfache von $n.';
  }

  @override
  String get g94OthersTwoDigit => 'Alle anderen sind zweistellig.';

  @override
  String get g94OthersSquareNumbers => 'Alle anderen sind Quadratzahlen.';

  @override
  String get g94OthersPrime => 'Alle anderen sind Primzahlen.';

  @override
  String g94OthersDigitSum(Object n) {
    return 'Bei allen anderen ist die Quersumme $n.';
  }

  @override
  String g94WordsFruits(Object word) {
    return 'Die anderen vier sind Obstsorten – $word nicht.';
  }

  @override
  String g94WordsVegetables(Object word) {
    return 'Die anderen vier sind Gemüsesorten – $word nicht.';
  }

  @override
  String g94WordsColours(Object word) {
    return 'Die anderen vier sind Farben – $word nicht.';
  }

  @override
  String g94WordsMammals(Object word) {
    return 'Die anderen vier sind Säugetiere – $word nicht.';
  }

  @override
  String g94WordsBirds(Object word) {
    return 'Die anderen vier sind Vögel – $word nicht.';
  }

  @override
  String g94WordsFish(Object word) {
    return 'Die anderen vier sind Fische – $word nicht.';
  }

  @override
  String g94WordsPlanets(Object word) {
    return 'Die anderen vier sind Planeten – $word nicht.';
  }

  @override
  String g94WordsMetals(Object word) {
    return 'Die anderen vier sind Metalle – $word nicht.';
  }

  @override
  String g94WordsInstruments(Object word) {
    return 'Die anderen vier sind Musikinstrumente – $word nicht.';
  }

  @override
  String g94WordsDays(Object word) {
    return 'Die anderen vier sind Wochentage – $word nicht.';
  }

  @override
  String g94WordsMonths(Object word) {
    return 'Die anderen vier sind Monate – $word nicht.';
  }

  @override
  String g94WordsBody(Object word) {
    return 'Die anderen vier sind Körperteile – $word nicht.';
  }

  @override
  String g94WordsFurniture(Object word) {
    return 'Die anderen vier sind Möbelstücke – $word nicht.';
  }

  @override
  String g94WordsTools(Object word) {
    return 'Die anderen vier sind Werkzeuge – $word nicht.';
  }

  @override
  String g94WordsVehicles(Object word) {
    return 'Die anderen vier sind Fahrzeuge – $word nicht.';
  }

  @override
  String g94WordsTrees(Object word) {
    return 'Die anderen vier sind Bäume – $word nicht.';
  }

  @override
  String g94WordsSports(Object word) {
    return 'Die anderen vier sind Sportarten – $word nicht.';
  }

  @override
  String g94WordsWeather(Object word) {
    return 'Die anderen vier sind Wettererscheinungen – $word nicht.';
  }

  @override
  String g94ShapeDescription(
    Object size,
    Object fill,
    Object colour,
    Object shape,
  ) {
    return '$shape, $colour, $fill, $size';
  }

  @override
  String get g94Circle => 'Kreis';

  @override
  String get g94Triangle => 'Dreieck';

  @override
  String get g94Square => 'Quadrat';

  @override
  String get g94Pentagon => 'Fünfeck';

  @override
  String get g94Star => 'Stern';

  @override
  String get g94DescBlue => 'blau';

  @override
  String get g94DescAmber => 'bernsteinfarben';

  @override
  String get g94DescGreen => 'grün';

  @override
  String get g94DescRed => 'rot';

  @override
  String get g94DescSolid => 'ausgefüllt';

  @override
  String get g94DescOutlined => 'nur Umriss';

  @override
  String get g94DescLarge => 'groß';

  @override
  String get g94DescSmall => 'klein';

  @override
  String get g99Objective =>
      'Jeder Buchstabe eines Sprichworts wurde gegen einen anderen getauscht. Finde heraus, welcher welcher ist.';

  @override
  String get g99Rule1 =>
      'Jeder Buchstabe steht für genau einen anderen, überall derselbe, und nie für sich selbst.';

  @override
  String get g99Rule2 =>
      'Tippe auf einen Buchstaben im Rätsel und dann auf den, für den er deiner Meinung nach steht. Alle gleichen Buchstaben ändern sich mit.';

  @override
  String get g99Rule3 =>
      'Grüne Buchstaben sind Hinweise und lassen sich nicht ändern. Ein Buchstabe, den du zweimal vergeben hast, wird rot.';

  @override
  String get g99Rule4 => 'Löse es ohne Tipps, um eine Bestzeit aufzustellen.';

  @override
  String get g99Tip1 => 'DER, DIE, DAS und UND sind häufige kurze Wörter.';

  @override
  String get g99Tip2 => 'Der häufigste Buchstabe ist meist E, danach N oder I.';

  @override
  String get g99ClearLetters => 'Meine Buchstaben löschen';

  @override
  String g99CrackedIn(Object time) {
    return 'Geknackt in $time';
  }

  @override
  String get g99NewCipher => 'Neue Geheimschrift';

  @override
  String get g99AllPlacedWrong =>
      'Alle Buchstaben sind gesetzt, aber einige sind falsch.';

  @override
  String get g99RedTwice =>
      'Ein roter Buchstabe wird für zwei verschiedene verwendet.';

  @override
  String get g99TapLetter => 'Tippe auf einen Buchstaben im Rätsel.';

  @override
  String g99PickFor(Object letter) {
    return 'Wähle jetzt, wofür $letter steht.';
  }

  @override
  String g99Cipher(Object letter) {
    return 'Geheimbuchstabe $letter';
  }

  @override
  String g99Reads(Object letter) {
    return 'steht für $letter';
  }

  @override
  String get g99Unknown => 'unbekannt';

  @override
  String get g99Clue => 'Hinweis';

  @override
  String get g99UsedTwice => 'doppelt verwendet';

  @override
  String get g21Objective =>
      'Fülle jedes weiße Feld so, dass die waagerechten und senkrechten Lösungen zu ihren Hinweisen passen.';

  @override
  String get g21Rule1 =>
      'Tippe auf ein Feld, um es zu wählen; tippe erneut, um zwischen waagerecht und senkrecht zu wechseln.';

  @override
  String get g21Rule2 => 'Tippe mit der Tastatur unten.';

  @override
  String get g21Rule3 =>
      'Der hervorgehobene Hinweis ist der, den du gerade löst.';

  @override
  String get g21Rule4 => 'Prüfen markiert falsche Buchstaben rot.';

  @override
  String get g21Tip1 =>
      'Beginne mit den Lösungen, bei denen du sicher bist; die Kreuzungen erledigen den Rest.';

  @override
  String get g21Tip2 =>
      'Ein sicherer Kreuzungsbuchstabe schließt die meisten Möglichkeiten aus.';

  @override
  String get g21ChoosePuzzle => 'Rätsel wählen';

  @override
  String get g21CheckLetters => 'Buchstaben prüfen';

  @override
  String get g21RevealAnswer => 'Diese Lösung zeigen';

  @override
  String g21PuzzleComplete(Object name) {
    return '„$name“ gelöst';
  }

  @override
  String get g21Across => 'Waagerecht';

  @override
  String get g21Down => 'Senkrecht';

  @override
  String g21ClueLine(Object number, Object direction, Object clue) {
    return '$number $direction: $clue';
  }

  @override
  String get g21Blocked => 'gesperrt';

  @override
  String g21ClueNumber(Object number) {
    return 'Hinweis $number';
  }

  @override
  String get g21Wrong => 'falsch';

  @override
  String g21Key(Object letter) {
    return 'Taste $letter';
  }

  @override
  String get settingsRate => 'Gamez bewerten';

  @override
  String get settingsRateSubtitle =>
      'Hinterlasse eine Bewertung oder Rezension im Store.';

  @override
  String get storeCouldNotOpen =>
      'Die Store-Seite ließ sich gerade nicht öffnen.';

  @override
  String get updateTitle => 'Update verfügbar';

  @override
  String get updateBody =>
      'Eine neue Version von Gamez ist da. Deine Ergebnisse und dein Fortschritt bleiben erhalten.';

  @override
  String get updateNow => 'Jetzt aktualisieren';

  @override
  String get updateLater => 'Später';

  @override
  String get updateRequiredTitle => 'Update erforderlich';

  @override
  String get updateRequiredBody =>
      'Diese Version von Gamez wird nicht mehr unterstützt. Aktualisiere sie, um weiterzuspielen. Deine Ergebnisse und dein Fortschritt bleiben erhalten.';
}
